@echo off
set services=api-gateway auth-service user-profile-service profile-photo-service

echo ========================================
echo   BUILDING ALL MICROSERVICES
echo ========================================

for %%s in (%services%) do (
    echo.
    echo --- Building %%s ---
    cd %%s
    call mvnw.cmd clean package -DskipTests
    if %ERRORLEVEL% neq 0 (
        echo [ERROR] Build failed for %%s
        exit /b %ERRORLEVEL%
    )
    cd ..
)

echo.
echo ========================================
echo   ALL BUILDS SUCCESSFUL!
echo ========================================
pause