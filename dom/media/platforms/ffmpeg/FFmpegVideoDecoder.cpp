/* -*- Mode: C++; tab-width: 2; indent-tabs-mode: nil; c-basic-offset: 2 -*- */
/* This Source Code Form is subject to the terms of the Mozilla Public
 * License, v. 2.0. If a copy of the MPL was not distributed with this
 * file, You can obtain one at http://mozilla.org/MPL/2.0/. */

#include "mozilla/TaskQueue.h"

#include "nsThreadUtils.h"
#include "ImageContainer.h"

#include "MediaInfo.h"
#include "VPXDecoder.h"
#include "MP4Decoder.h"
#include "mozilla/layers/KnowsCompositor.h"
#include "mozilla/CheckedInt.h"

#include "FFmpegVideoDecoder.h"
#include "FFmpegLog.h"
#include "MediaPrefs.h"
#include "mozilla/PodOperations.h"
#include "prsystem.h" // for PR_GetNumberOfProcessors
#include "libyuv/convert.h"
#include <string.h>

#include "libavutil/pixfmt.h"
#if LIBAVCODEC_VERSION_MAJOR < 54
#define AVPixelFormat PixelFormat
#define AV_PIX_FMT_YUV420P PIX_FMT_YUV420P
#define AV_PIX_FMT_YUVJ420P PIX_FMT_YUVJ420P
#define AV_PIX_FMT_YUV444P PIX_FMT_YUV444P
#define AV_PIX_FMT_GBRP PIX_FMT_GBRP
#define AV_PIX_FMT_NONE PIX_FMT_NONE
#endif

typedef mozilla::layers::Image Image;
typedef mozilla::layers::PlanarYCbCrImage PlanarYCbCrImage;

namespace mozilla
{

/**
 * FFmpeg calls back to this function with a list of pixel formats it supports.
 * We choose a pixel format that we support and return it.
 * We accept planar YUV formats that can be represented by the image pipeline.
 */
static AVPixelFormat
ChoosePixelFormat(AVCodecContext* aCodecContext, const AVPixelFormat* aFormats)
{
  FFMPEG_LOG("Choosing FFmpeg pixel format for video decoding.");
#if LIBAVCODEC_VERSION_MAJOR >= 57
  // Prefer the 10-bit 4:2:0 format whenever the decoder offers it, even when
  // an 8-bit fallback appears earlier in its format list.
  for (const AVPixelFormat* format = aFormats; *format > -1; ++format) {
    if (*format == AV_PIX_FMT_YUV420P10LE) {
      FFMPEG_LOG("Requesting pixel format YUV420P10LE.");
      return AV_PIX_FMT_YUV420P10LE;
    }
  }
#endif
  for (; *aFormats > -1; aFormats++) {
    switch (*aFormats) {
      case AV_PIX_FMT_YUV444P:
        FFMPEG_LOG("Requesting pixel format YUV444P.");
        return AV_PIX_FMT_YUV444P;
      case AV_PIX_FMT_YUV420P:
        FFMPEG_LOG("Requesting pixel format YUV420P.");
        return AV_PIX_FMT_YUV420P;
      case AV_PIX_FMT_YUVJ420P:
        FFMPEG_LOG("Requesting pixel format YUVJ420P.");
        return AV_PIX_FMT_YUVJ420P;
      case AV_PIX_FMT_GBRP:
        FFMPEG_LOG("Requesting pixel format GBRP.");
        return AV_PIX_FMT_GBRP;
      default:
        break;
    }
  }

  NS_WARNING("FFmpeg does not share any supported pixel formats.");
  return AV_PIX_FMT_NONE;
}

FFmpegVideoDecoder<LIBAV_VER>::PtsCorrectionContext::PtsCorrectionContext()
  : mNumFaultyPts(0)
  , mNumFaultyDts(0)
  , mLastPts(INT64_MIN)
  , mLastDts(INT64_MIN)
{
}

int64_t
FFmpegVideoDecoder<LIBAV_VER>::PtsCorrectionContext::GuessCorrectPts(int64_t aPts, int64_t aDts)
{
  int64_t pts = AV_NOPTS_VALUE;

  if (aDts != int64_t(AV_NOPTS_VALUE)) {
    mNumFaultyDts += aDts <= mLastDts;
    mLastDts = aDts;
  }
  if (aPts != int64_t(AV_NOPTS_VALUE)) {
    mNumFaultyPts += aPts <= mLastPts;
    mLastPts = aPts;
  }
  if ((mNumFaultyPts <= mNumFaultyDts || aDts == int64_t(AV_NOPTS_VALUE)) &&
      aPts != int64_t(AV_NOPTS_VALUE)) {
    pts = aPts;
  } else {
    pts = aDts;
  }
  return pts;
}

void
FFmpegVideoDecoder<LIBAV_VER>::PtsCorrectionContext::Reset()
{
  mNumFaultyPts = 0;
  mNumFaultyDts = 0;
  mLastPts = INT64_MIN;
  mLastDts = INT64_MIN;
}

FFmpegVideoDecoder<LIBAV_VER>::FFmpegVideoDecoder(FFmpegLibWrapper* aLib,
  TaskQueue* aTaskQueue, MediaDataDecoderCallback* aCallback,
  const VideoInfo& aConfig,
  KnowsCompositor* aAllocator, ImageContainer* aImageContainer)
  : FFmpegDataDecoder(aLib, aTaskQueue, aCallback, GetCodecId(aConfig.mMimeType))
  , mImageAllocator(aAllocator)
  , mImageContainer(aImageContainer)
  , mInfo(aConfig)
  , mCodecParser(nullptr)
  , mLastInputDts(INT64_MIN)
{
  MOZ_COUNT_CTOR(FFmpegVideoDecoder);
  // Use a new MediaByteBuffer as the object will be modified during initialization.
  mExtraData = new MediaByteBuffer;
  mExtraData->AppendElements(*aConfig.mExtraData);
}

RefPtr<MediaDataDecoder::InitPromise>
FFmpegVideoDecoder<LIBAV_VER>::Init()
{
  if (NS_FAILED(InitDecoder())) {
    return InitPromise::CreateAndReject(NS_ERROR_DOM_MEDIA_FATAL_ERR, __func__);
  }

  return InitPromise::CreateAndResolve(TrackInfo::kVideoTrack, __func__);
}

void
FFmpegVideoDecoder<LIBAV_VER>::InitCodecContext()
{
  mCodecContext->width = mInfo.mImage.width;
  mCodecContext->height = mInfo.mImage.height;

  // We use the same logic as libvpx in determining the number of threads to use
  // so that we end up behaving in the same fashion when using ffmpeg as
  // we would otherwise cause various crashes (see bug 1236167)
  int decode_threads = 1;
  if (mInfo.mDisplay.width >= 2048) {
    decode_threads = 8;
  } else if (mInfo.mDisplay.width >= 1024) {
    decode_threads = 4;
  } else if (mInfo.mDisplay.width >= 320) {
    decode_threads = 2;
  }

  decode_threads = std::min(decode_threads, PR_GetNumberOfProcessors() - 1);
  decode_threads = std::max(decode_threads, 1);
  mCodecContext->thread_count = decode_threads;
  if (decode_threads > 1) {
    mCodecContext->thread_type = FF_THREAD_SLICE | FF_THREAD_FRAME;
  }

  if(MediaPrefs::FFmpegSkipLoopFilter()) {
    // Enable skipping loop filter and allow non spec compliant speedup tricks.
    mCodecContext->flags2 |= 1; //AV_CODEC_FLAG2_FAST - could not inline for unknown reason ^-^'
    mCodecContext->skip_loop_filter = AVDISCARD_ALL;
  }

  // FFmpeg will call back to this to negotiate a video pixel format.
  mCodecContext->get_format = ChoosePixelFormat;

  mCodecParser = mLib->av_parser_init(mCodecID);
  if (mCodecParser) {
    mCodecParser->flags |= PARSER_FLAG_COMPLETE_FRAMES;
  }
}

MediaResult
FFmpegVideoDecoder<LIBAV_VER>::DoDecode(MediaRawData* aSample)
{
  bool gotFrame = false;
  return DoDecode(aSample, &gotFrame);
}

MediaResult
FFmpegVideoDecoder<LIBAV_VER>::DoDecode(MediaRawData* aSample, bool* aGotFrame)
{
  uint8_t* inputData = const_cast<uint8_t*>(aSample->Data());
  size_t inputSize = aSample->Size();

#if LIBAVCODEC_VERSION_MAJOR >= 54 && LIBAVCODEC_VERSION_MAJOR < 58
  if (inputSize && mCodecParser && (mCodecID == AV_CODEC_ID_VP8
#if LIBAVCODEC_VERSION_MAJOR >= 55 && LIBAVCODEC_VERSION_MAJOR < 58
      || mCodecID == AV_CODEC_ID_VP9
#endif
      ))
#endif
#if LIBAVCODEC_VERSION_MAJOR >= 54
  {
    while (inputSize) {
      uint8_t* data = inputData;
      int size = inputSize;
      int len = mLib->av_parser_parse2(mCodecParser, mCodecContext, &data, &size,
                                       inputData, inputSize,
                                       aSample->mTime, aSample->mTimecode,
                                       aSample->mOffset);
      if (size_t(len) > inputSize) {
        return NS_ERROR_DOM_MEDIA_DECODE_ERR;
      }
      inputData += len;
      inputSize -= len;
      if (size) {
        bool gotFrame = false;
        MediaResult rv = DoDecode(aSample, data, size, &gotFrame);
        if (NS_FAILED(rv)) {
          return rv;
        }
        if (gotFrame && aGotFrame) {
          *aGotFrame = true;
        }
      }
    }
    return NS_OK;
  }
#endif
  return DoDecode(aSample, inputData, inputSize, aGotFrame);
}

MediaResult
FFmpegVideoDecoder<LIBAV_VER>::DoDecode(MediaRawData* aSample,
                                        uint8_t* aData, int aSize,
                                        bool* aGotFrame)
{
  AVPacket packet;
  mLib->av_init_packet(&packet);

  packet.data = aData;
  packet.size = aSize;
  packet.dts = mLastInputDts = aSample->mTimecode;
  packet.pts = aSample->mTime;
  packet.flags = aSample->mKeyframe ? AV_PKT_FLAG_KEY : 0;
  packet.pos = aSample->mOffset;

#if LIBAVCODEC_VERSION_MAJOR >= 58
  packet.duration = aSample->mDuration;
  int res = mLib->avcodec_send_packet(mCodecContext, &packet);
  if (res < 0) {
    // In theory, avcodec_send_packet could sent -EAGAIN should its internal
    // buffers be full. In practice this can't happen as we only feed one frame
    // at a time, and we immediately call avcodec_receive_frame right after.
    FFMPEG_LOG("avcodec_send_packet error: %d", res);
    return MediaResult(NS_ERROR_DOM_MEDIA_DECODE_ERR,
                       RESULT_DETAIL("avcodec_send_packet error: %d", res));
  }

  if (aGotFrame) {
    *aGotFrame = false;
  }
  do {
    if (!PrepareFrame()) {
      NS_WARNING("FFmpeg h264 decoder failed to allocate frame.");
      return MediaResult(NS_ERROR_OUT_OF_MEMORY, __func__);
    }
    res = mLib->avcodec_receive_frame(mCodecContext, mFrame);
    if (res == int(AVERROR_EOF)) {
      return NS_ERROR_DOM_MEDIA_END_OF_STREAM;
    }
    if (res == AVERROR(EAGAIN)) {
      return NS_OK;
    }
    if (res < 0) {
      FFMPEG_LOG("avcodec_receive_frame error: %d", res);
      return MediaResult(NS_ERROR_DOM_MEDIA_DECODE_ERR,
                         RESULT_DETAIL("avcodec_receive_frame error: %d", res));
    }
    MediaResult rv = CreateImage(mFrame->pkt_pos, mFrame->pkt_pts,
                                 mFrame->pkt_duration);
    if (NS_FAILED(rv)) {
      return rv;
    }
    if (aGotFrame) {
      *aGotFrame = true;
    }
  } while (true);
#else
  // LibAV provides no API to retrieve the decoded sample's duration.
  // (FFmpeg >= 1.0 provides av_frame_get_pkt_duration)
  // As such we instead use a map using the dts as key that we will retrieve
  // later.
  // The map will have a typical size of 16 entry.
  mDurationMap.Insert(aSample->mTimecode, aSample->mDuration);

  if (!PrepareFrame()) {
    NS_WARNING("FFmpeg h264 decoder failed to allocate frame.");
    return MediaResult(NS_ERROR_OUT_OF_MEMORY, __func__);
  }

  // Required with old version of FFmpeg/LibAV
  mFrame->reordered_opaque = AV_NOPTS_VALUE;

  int decoded;
  int bytesConsumed =
    mLib->avcodec_decode_video2(mCodecContext, mFrame, &decoded, &packet);

  FFMPEG_LOG("DoDecodeFrame:decode_video: rv=%d decoded=%d "
             "(Input: pts(%lld) dts(%lld) Output: pts(%lld) "
             "opaque(%lld) pkt_pts(%lld) pkt_dts(%lld))",
             bytesConsumed, decoded, packet.pts, packet.dts, mFrame->pts,
             mFrame->reordered_opaque, mFrame->pkt_pts, mFrame->pkt_dts);

  if (bytesConsumed < 0) {
    return MediaResult(NS_ERROR_DOM_MEDIA_DECODE_ERR,
                       RESULT_DETAIL("FFmpeg video error:%d", bytesConsumed));
  }

  if (!decoded) {
    if (aGotFrame) {
      *aGotFrame = false;
    }
    return NS_OK;
  }

  // If we've decoded a frame then we need to output it
  int64_t pts = mPtsContext.GuessCorrectPts(mFrame->pkt_pts, mFrame->pkt_dts);
  // Retrieve duration from dts.
  // We use the first entry found matching this dts (this is done to
  // handle damaged file with multiple frames with the same dts)

  int64_t duration;
  if (!mDurationMap.Find(mFrame->pkt_dts, duration)) {
    NS_WARNING("Unable to retrieve duration from map");
    duration = aSample->mDuration;
    // dts are probably incorrectly reported ; so clear the map as we're
    // unlikely to find them in the future anyway. This also guards
    // against the map becoming extremely big.
    mDurationMap.Clear();
  }

  MediaResult rv = CreateImage(aSample->mOffset, pts, duration);
  if (NS_SUCCEEDED(rv) && aGotFrame) {
    *aGotFrame = true;
  }
  return rv;
#endif
}

MediaResult
FFmpegVideoDecoder<LIBAV_VER>::CreateImage(int64_t aOffset, int64_t aPts,
                                           int64_t aDuration)
{
  FFMPEG_LOG("Got one frame output with pts=%lld dts=%lld duration=%lld opaque=%lld",
              aPts, mFrame->pkt_dts, aDuration, mCodecContext->reordered_opaque);

  VideoData::YCbCrBuffer b;
  nsTArray<uint8_t> converted10Bit;
  RefPtr<MediaByteBuffer> native10Bit;
  uint8_t* convertedY = nullptr;
  uint8_t* convertedU = nullptr;
  uint8_t* convertedV = nullptr;
  b.mPlanes[0].mData = mFrame->data[0];
  b.mPlanes[1].mData = mFrame->data[1];
  b.mPlanes[2].mData = mFrame->data[2];

  b.mPlanes[0].mStride = mFrame->linesize[0];
  b.mPlanes[1].mStride = mFrame->linesize[1];
  b.mPlanes[2].mStride = mFrame->linesize[2];

  b.mPlanes[0].mOffset = b.mPlanes[0].mSkip = 0;
  b.mPlanes[1].mOffset = b.mPlanes[1].mSkip = 0;
  b.mPlanes[2].mOffset = b.mPlanes[2].mSkip = 0;

  b.mPlanes[0].mWidth = mFrame->width;
  b.mPlanes[0].mHeight = mFrame->height;
  if (mCodecContext->pix_fmt == AV_PIX_FMT_YUV444P ||
      mCodecContext->pix_fmt == AV_PIX_FMT_GBRP) {
    b.mPlanes[1].mWidth = b.mPlanes[2].mWidth = mFrame->width;
    b.mPlanes[1].mHeight = b.mPlanes[2].mHeight = mFrame->height;
  } else {
    b.mPlanes[1].mWidth = b.mPlanes[2].mWidth = (mFrame->width + 1) >> 1;
    b.mPlanes[1].mHeight = b.mPlanes[2].mHeight = (mFrame->height + 1) >> 1;
  }
  if (mLib->av_frame_get_colorspace) {
    switch (mLib->av_frame_get_colorspace(mFrame)) {
      case AVCOL_SPC_BT709:
        b.mYUVColorSpace = YUVColorSpace::BT709;
        break;
      case AVCOL_SPC_BT2020_NCL:
      case AVCOL_SPC_BT2020_CL:
        b.mYUVColorSpace = YUVColorSpace::BT2020;
        break;
      case AVCOL_SPC_SMPTE170M:
      case AVCOL_SPC_BT470BG:
        b.mYUVColorSpace = YUVColorSpace::BT601;
        break;
      case AVCOL_SPC_RGB:
        b.mYUVColorSpace = YUVColorSpace::IDENTITY;
        break;
      default:
        break;
    }
  }
  if (mLib->av_frame_get_color_range) {
    auto range = mLib->av_frame_get_color_range(mFrame);
    b.mColorRange = range == AVCOL_RANGE_JPEG ? ColorRange::FULL : ColorRange::LIMITED;
  }

#if LIBAV_VER >= 57
  // The image/compositor interfaces currently store 8-bit planar YCbCr.
  // Reduce 10-bit samples to 8-bit for that path while keeping the original
  // HDR color description on VideoData for later HDR-aware output paths.
  if (mFrame->format == AV_PIX_FMT_YUV420P10LE) {
    const uint32_t width = mFrame->width;
    const uint32_t height = mFrame->height;
    const uint32_t chromaWidth = (width + 1) / 2;
    const uint32_t chromaHeight = (height + 1) / 2;
    const CheckedUint32 yStride = CheckedUint32(width) * sizeof(uint16_t);
    const CheckedUint32 chromaStride =
      CheckedUint32(chromaWidth) * sizeof(uint16_t);
    const CheckedUint32 ySize = CheckedUint32(width) * height;
    const CheckedUint32 chromaSize = CheckedUint32(chromaWidth) * chromaHeight;
    const CheckedUint32 totalSize = ySize + chromaSize * 2;
    const CheckedUint32 nativeYSize = yStride * height;
    const CheckedUint32 nativeChromaSize = chromaStride * chromaHeight;
    const CheckedUint32 nativeTotalSize =
      nativeYSize + nativeChromaSize * 2;
    if (!totalSize.isValid() || !nativeTotalSize.isValid() ||
        mFrame->linesize[0] <= 0 || mFrame->linesize[1] <= 0 ||
        mFrame->linesize[2] <= 0 || (mFrame->linesize[0] & 1) ||
        (mFrame->linesize[1] & 1) || (mFrame->linesize[2] & 1) ||
        uint32_t(mFrame->linesize[0]) < yStride.value() ||
        uint32_t(mFrame->linesize[1]) < chromaStride.value() ||
        uint32_t(mFrame->linesize[2]) < chromaStride.value()) {
      return MediaResult(NS_ERROR_DOM_MEDIA_DECODE_ERR,
                         RESULT_DETAIL("Invalid 10-bit video frame layout"));
    }
    native10Bit = new MediaByteBuffer();
    if (!native10Bit->SetLength(nativeTotalSize.value(), fallible)) {
      return MediaResult(NS_ERROR_OUT_OF_MEMORY,
                         RESULT_DETAIL("10-bit sample preservation failed"));
    }
    const uint32_t nativeOffsets[3] = {
      0,
      nativeYSize.value(),
      nativeYSize.value() + nativeChromaSize.value()
    };
    const uint32_t nativeStrides[3] = {
      yStride.value(), chromaStride.value(), chromaStride.value()
    };
    const uint32_t nativeWidths[3] = { width, chromaWidth, chromaWidth };
    const uint32_t nativeHeights[3] = { height, chromaHeight, chromaHeight };
    for (uint32_t plane = 0; plane < 3; ++plane) {
      for (uint32_t row = 0; row < nativeHeights[plane]; ++row) {
        memcpy(native10Bit->Elements() + nativeOffsets[plane] +
                 row * nativeStrides[plane],
               mFrame->data[plane] + row * mFrame->linesize[plane],
               nativeStrides[plane]);
      }
    }
    if (!converted10Bit.SetLength(totalSize.value(), fallible)) {
      return MediaResult(NS_ERROR_OUT_OF_MEMORY,
                         RESULT_DETAIL("10-bit video buffer allocation failed"));
    }
    convertedY = converted10Bit.Elements();
    convertedU = convertedY + ySize.value();
    convertedV = convertedU + chromaSize.value();
    if (libyuv::I010ToI420(
          reinterpret_cast<const uint16_t*>(mFrame->data[0]),
          mFrame->linesize[0] / 2,
          reinterpret_cast<const uint16_t*>(mFrame->data[1]),
          mFrame->linesize[1] / 2,
          reinterpret_cast<const uint16_t*>(mFrame->data[2]),
          mFrame->linesize[2] / 2,
          convertedY, width,
          convertedU, chromaWidth,
          convertedV, chromaWidth,
          width, height) != 0) {
      return MediaResult(NS_ERROR_DOM_MEDIA_DECODE_ERR,
                         RESULT_DETAIL("10-bit YUV conversion failed"));
    }
    b.mPlanes[0].mData = convertedY;
    b.mPlanes[1].mData = convertedU;
    b.mPlanes[2].mData = convertedV;
    b.mPlanes[0].mStride = width;
    b.mPlanes[1].mStride = b.mPlanes[2].mStride = chromaWidth;
    b.mBitDepth = 10;
    b.mHighBitDepthPlanes[0] = native10Bit->Elements();
    b.mHighBitDepthPlanes[1] = native10Bit->Elements() + nativeOffsets[1];
    b.mHighBitDepthPlanes[2] = native10Bit->Elements() + nativeOffsets[2];
    b.mHighBitDepthStrides[0] = nativeStrides[0];
    b.mHighBitDepthStrides[1] = b.mHighBitDepthStrides[2] = nativeStrides[1];
  }
#endif

#if LIBAV_VER >= 57
  b.mColorPrimaries = mFrame->color_primaries;
  b.mTransferCharacteristics = mFrame->color_trc;
  b.mMatrixCoefficients = mFrame->colorspace;
#endif
#if LIBAVCODEC_VERSION_MAJOR >= 58
  AVFrameSideData* masteringSideData = mLib->av_frame_get_side_data
    ? mLib->av_frame_get_side_data(mFrame,
        AV_FRAME_DATA_MASTERING_DISPLAY_METADATA)
    : nullptr;
  if (masteringSideData && masteringSideData->data && masteringSideData->size > 0) {
    b.mMasteringDisplay = masteringSideData->data;
    b.mMasteringDisplaySize = masteringSideData->size;
  }
  AVFrameSideData* contentLightSideData = mLib->av_frame_get_side_data
    ? mLib->av_frame_get_side_data(mFrame,
        AV_FRAME_DATA_CONTENT_LIGHT_LEVEL)
    : nullptr;
  if (contentLightSideData && contentLightSideData->data &&
      contentLightSideData->size > 0) {
    b.mContentLightLevel = contentLightSideData->data;
    b.mContentLightLevelSize = contentLightSideData->size;
  }
#endif

  RefPtr<VideoData> v =
    VideoData::CreateAndCopyData(mInfo,
                                  mImageContainer,
                                  aOffset,
                                  aPts,
                                  aDuration,
                                  b,
                                  !!mFrame->key_frame,
                                  -1,
                                  mInfo.ScaledImageRect(mFrame->width,
                                                        mFrame->height),
                                  mImageAllocator);

  if (!v) {
    return MediaResult(NS_ERROR_OUT_OF_MEMORY,
                       RESULT_DETAIL("image allocation error"));
  }

  // Keep the coded color description with the decoded frame. These values
  // are the CICP/ISO code points used by the container and codec metadata.
#if LIBAV_VER >= 57
  v->mHDRMetadata.mColorPrimaries = mFrame->color_primaries;
  v->mHDRMetadata.mTransferCharacteristics = mFrame->color_trc;
  v->mHDRMetadata.mMatrixCoefficients = mFrame->colorspace;
#endif
#if LIBAV_VER >= 57
  switch (mFrame->format) {
    case AV_PIX_FMT_YUV420P10LE:
    case AV_PIX_FMT_YUV422P10LE:
    case AV_PIX_FMT_YUV444P10LE:
      v->mHDRMetadata.mBitDepth = 10;
      break;
    case AV_PIX_FMT_YUV420P12LE:
    case AV_PIX_FMT_YUV422P12LE:
    case AV_PIX_FMT_YUV444P12LE:
      v->mHDRMetadata.mBitDepth = 12;
      break;
    default:
      v->mHDRMetadata.mBitDepth = 8;
      break;
  }
#endif

#if LIBAVCODEC_VERSION_MAJOR >= 58
  // FFmpeg exposes mastering-display and content-light metadata as typed
  // frame side data. Preserve the payloads here so later rendering stages can
  // consume them without depending on FFmpeg's ABI-specific structs.
  AVFrameSideData* mastering = mLib->av_frame_get_side_data
    ? mLib->av_frame_get_side_data(mFrame,
        AV_FRAME_DATA_MASTERING_DISPLAY_METADATA)
    : nullptr;
  if (mastering && mastering->data && mastering->size > 0) {
    v->mHDRMetadata.mMasteringDisplay.AppendElements(mastering->data,
                                                      mastering->size);
  }
  AVFrameSideData* contentLight = mLib->av_frame_get_side_data
    ? mLib->av_frame_get_side_data(mFrame,
        AV_FRAME_DATA_CONTENT_LIGHT_LEVEL)
    : nullptr;
  if (contentLight && contentLight->data && contentLight->size > 0) {
    v->mHDRMetadata.mContentLightLevel.AppendElements(contentLight->data,
                                                       contentLight->size);
  }
#endif

  mCallback->Output(v);
  return NS_OK;
}

void
FFmpegVideoDecoder<LIBAV_VER>::ProcessDrain()
{
  RefPtr<MediaRawData> empty(new MediaRawData());
  empty->mTimecode = mLastInputDts;
  bool gotFrame = false;
  while (NS_SUCCEEDED(DoDecode(empty, &gotFrame)) && gotFrame);
  mCallback->DrainComplete();
}

void
FFmpegVideoDecoder<LIBAV_VER>::ProcessFlush()
{
  mPtsContext.Reset();
  mDurationMap.Clear();
  FFmpegDataDecoder::ProcessFlush();
}

FFmpegVideoDecoder<LIBAV_VER>::~FFmpegVideoDecoder()
{
  MOZ_COUNT_DTOR(FFmpegVideoDecoder);
  if (mCodecParser) {
    mLib->av_parser_close(mCodecParser);
    mCodecParser = nullptr;
  }
}

AVCodecID
FFmpegVideoDecoder<LIBAV_VER>::GetCodecId(const nsACString& aMimeType)
{
  if (MP4Decoder::IsH264(aMimeType)) {
    return AV_CODEC_ID_H264;
  }

  if (aMimeType.EqualsLiteral("video/x-vnd.on2.vp6")) {
    return AV_CODEC_ID_VP6F;
  }

#if LIBAVCODEC_VERSION_MAJOR >= 54
  if (VPXDecoder::IsVP8(aMimeType)) {
    return AV_CODEC_ID_VP8;
  }
#endif

#if LIBAVCODEC_VERSION_MAJOR >= 55
  if (VPXDecoder::IsVP9(aMimeType)) {
    return AV_CODEC_ID_VP9;
  }
#endif

  return AV_CODEC_ID_NONE;
}

} // namespace mozilla
