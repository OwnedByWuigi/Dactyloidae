@echo off
setlocal

pushd "%~dp0"
if errorlevel 1 exit /b 1

set "SRC=CompositorD3D11.hlsl"
set "DEST=CompositorD3D11Shaders.h"
set "TEMPFILE=tmpShaderHeader"
set "FXC_FLAGS="
if defined DEBUG set "FXC_FLAGS=/Zi /Fd shaders.pdb"

where fxc.exe >nul 2>&1
if errorlevel 1 (
  echo FXC was not found on PATH. Add the Windows SDK x64 tools directory and try again.
  popd
  exit /b 1
)

if exist "%DEST%" del /q "%DEST%"
if errorlevel 1 goto :error
>"%DEST%" echo struct ShaderBytes { const void* mData; size_t mLength; };
if errorlevel 1 goto :error

for %%S in (LayerQuadVS LayerQuadMaskVS LayerQuadBlendVS LayerQuadBlendMaskVS) do (
  fxc.exe /nologo %FXC_FLAGS% /Tvs_4_0_level_9_3 "%SRC%" /E%%S /Vn%%S /Fh"%TEMPFILE%"
  if errorlevel 1 goto :error
  >>"%TEMPFILE%" echo ShaderBytes s%%S = { %%S, sizeof(%%S) };
  type "%TEMPFILE%" >> "%DEST%"
  if errorlevel 1 goto :error
)

for %%S in (SolidColorShader RGBShader RGBAShader ComponentAlphaShader YCbCrShader SolidColorShaderMask RGBShaderMask RGBAShaderMask YCbCrShaderMask ComponentAlphaShaderMask BlendShader) do (
  fxc.exe /nologo %FXC_FLAGS% /Tps_4_0_level_9_3 "%SRC%" /E%%S /Vn%%S /Fh"%TEMPFILE%"
  if errorlevel 1 goto :error
  >>"%TEMPFILE%" echo ShaderBytes s%%S = { %%S, sizeof(%%S) };
  type "%TEMPFILE%" >> "%DEST%"
  if errorlevel 1 goto :error
)

del /q "%TEMPFILE%" 2>nul
popd
exit /b 0

:error
echo Shader generation failed. See the FXC output above.
del /q "%TEMPFILE%" 2>nul
popd
exit /b 1
