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

call :makeShaderVS LayerQuadVS || goto :error
call :makeShaderPS SolidColorShader || goto :error
call :makeShaderPS RGBShader || goto :error
call :makeShaderPS RGBAShader || goto :error
call :makeShaderPS ComponentAlphaShader || goto :error
call :makeShaderPS YCbCrShader || goto :error
call :makeShaderVS LayerQuadMaskVS || goto :error
call :makeShaderPS SolidColorShaderMask || goto :error
call :makeShaderPS RGBShaderMask || goto :error
call :makeShaderPS RGBAShaderMask || goto :error
call :makeShaderPS YCbCrShaderMask || goto :error
call :makeShaderPS ComponentAlphaShaderMask || goto :error
call :makeShaderVS LayerQuadBlendVS || goto :error
call :makeShaderVS LayerQuadBlendMaskVS || goto :error
call :makeShaderPS BlendShader || goto :error

del /q "%TEMPFILE%" 2>nul
popd
exit /b 0

:makeShaderVS
fxc.exe /nologo %FXC_FLAGS% /Tvs_4_0_level_9_3 "%SRC%" /E%1 /Vn%1 /Fh"%TEMPFILE%"
if errorlevel 1 exit /b 1
>>"%TEMPFILE%" echo ShaderBytes s%1 = { %1, sizeof(%1) };
type "%TEMPFILE%" >> "%DEST%"
if errorlevel 1 exit /b 1
exit /b 0

:makeShaderPS
fxc.exe /nologo %FXC_FLAGS% /Tps_4_0_level_9_3 "%SRC%" /E%1 /Vn%1 /Fh"%TEMPFILE%"
if errorlevel 1 exit /b 1
>>"%TEMPFILE%" echo ShaderBytes s%1 = { %1, sizeof(%1) };
type "%TEMPFILE%" >> "%DEST%"
if errorlevel 1 exit /b 1
exit /b 0

:error
echo Shader generation failed. See the FXC output above.
del /q "%TEMPFILE%" 2>nul
popd
exit /b 1
