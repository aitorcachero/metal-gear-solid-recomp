@echo off
set "SCRIPT_DIR=%~dp0"
if exist "%SCRIPT_DIR%build-release\Metal_Gear_Solid_Recompiled.exe" (
    cd /d "%SCRIPT_DIR%build-release"
) else if exist "%SCRIPT_DIR%metal-gear-solid-recomp\build-release\Metal_Gear_Solid_Recompiled.exe" (
    cd /d "%SCRIPT_DIR%metal-gear-solid-recomp\build-release"
) else (
    cd /d "%SCRIPT_DIR%"
)
title Metal Gear Solid Recompiled - Modo Panoramico 16:9 4K UHD 60FPS

:: 1. Configurar settings.toml para arranque inmediato en pantalla completa 16:9 si no existe
if not exist "settings.toml" (
(
echo [video]
echo fullscreen = 1
echo aspect_ratio = "16:9"
echo internal_resolution = "1440p"
echo supersample = 1.0
echo geometry_correction = true
echo pgxp_depth_buffer = true
echo perspective_texturing = true
echo post_shader = "shaders/remaster_cinematic.pfx"
echo vsync = "on"
echo.
echo [audio]
echo spu_hq = true
echo.
echo [controller]
echo p1_device = "0300fa675e040000130b000023057801"
echo p1_mode = "analog"
echo p1_deadzone = 3276
echo multitap = false
echo multitap_analog = true
echo deadzone = 3276
echo default_mode = "analog"
echo.
echo [disc]
echo path = "disc/Metal Gear Solid (Spain) (Disc 1).cue"
echo selected = 1
) > "settings.toml"
)

:: 2. Lanzar ejecutable con barra de carga táctica
if exist "Metal_Gear_Solid_Launcher.exe" (
    start "" "Metal_Gear_Solid_Launcher.exe" --play %*
    exit /b
)
if exist "%SCRIPT_DIR%Metal_Gear_Solid_Launcher.exe" (
    start "" "%SCRIPT_DIR%Metal_Gear_Solid_Launcher.exe" --play %*
    exit /b
)
if exist "Metal_Gear_Solid_Recompiled.exe" (
    start "" "Metal_Gear_Solid_Recompiled.exe" --fullscreen --no-launcher %*
    exit /b
)
if exist "MetalGearSolid.exe" (
    start "" "MetalGearSolid.exe" --fullscreen --no-launcher %*
    exit /b
)

echo [ERROR] No se encontro el ejecutable de Metal Gear Solid.
pause
exit /b
