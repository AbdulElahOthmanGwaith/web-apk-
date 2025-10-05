@echo off
chcp 65001 > nul
echo 🔍 فحص متطلبات تشغيل تطبيق الويب ثلاثي الأبعاد (Windows)
echo ========================================================

:: متغيرات الألوان
set "GREEN=[92m"
set "RED=[91m"
set "YELLOW=[93m"
set "NC=[0m"

echo.
echo 📦 فحص Node.js...
node --version >nul 2>&1
if %errorlevel% == 0 (
    for /f %%i in ('node --version') do set NODE_VERSION=%%i
    echo %GREEN%✅ Node.js مثبت - النسخة: %NODE_VERSION%%NC%
) else (
    echo %RED%❌ Node.js غير مثبت%NC%
    echo ℹ️  قم بتثبيت Node.js من: https://nodejs.org/
)

echo.
echo 📦 فحص NPM...
npm --version >nul 2>&1
if %errorlevel% == 0 (
    for /f %%i in ('npm --version') do set NPM_VERSION=%%i
    echo %GREEN%✅ NPM مثبت - النسخة: %NPM_VERSION%%NC%
) else (
    echo %RED%❌ NPM غير مثبت%NC%
)

echo.
echo 🐳 فحص Docker...
docker --version >nul 2>&1
if %errorlevel% == 0 (
    for /f "tokens=*" %%i in ('docker --version') do set DOCKER_VERSION=%%i
    echo %GREEN%✅ Docker مثبت - !DOCKER_VERSION!%NC%
    
    :: فحص تشغيل Docker
    docker info >nul 2>&1
    if !errorlevel! == 0 (
        echo %GREEN%✅ Docker يعمل بشكل صحيح%NC%
    ) else (
        echo %YELLOW%⚠️  Docker مثبت لكنه لا يعمل. تأكد من تشغيل Docker Desktop%NC%
    )
) else (
    echo %RED%❌ Docker غير مثبت%NC%
    echo ℹ️  تثبيت Docker سيجعل عملية التشغيل أسهل
)

echo.
echo 🐳 فحص Docker Compose...
docker-compose --version >nul 2>&1
if %errorlevel% == 0 (
    for /f "tokens=*" %%i in ('docker-compose --version') do set COMPOSE_VERSION=%%i
    echo %GREEN%✅ Docker Compose مثبت%NC%
) else (
    docker compose version >nul 2>&1
    if !errorlevel! == 0 (
        echo %GREEN%✅ Docker Compose (v2) مثبت%NC%
    ) else (
        echo %RED%❌ Docker Compose غير مثبت%NC%
    )
)

echo.
echo 🌐 فحص المنافذ...
netstat -an | findstr ":3000 " >nul
if %errorlevel% == 0 (
    echo %YELLOW%⚠️  المنفذ 3000 مُستخدم%NC%
) else (
    echo %GREEN%✅ المنفذ 3000 متاح%NC%
)

netstat -an | findstr ":4000 " >nul
if %errorlevel% == 0 (
    echo %YELLOW%⚠️  المنفذ 4000 مُستخدم%NC%
) else (
    echo %GREEN%✅ المنفذ 4000 متاح%NC%
)

echo.
echo 🎯 التوصيات:
echo ==============

:: فحص إذا كان Docker متاح
docker --version >nul 2>&1
if %errorlevel% == 0 (
    docker info >nul 2>&1
    if !errorlevel! == 0 (
        echo %GREEN%✅ يمكنك استخدام Docker لتشغيل التطبيق بسهولة!%NC%
        echo.
        echo الأوامر:
        echo   cd 3d-web-app
        echo   docker-compose up -d
        echo.
        echo بعد ذلك افتح: http://localhost:3000
    ) else (
        echo %YELLOW%⚠️  تأكد من تشغيل Docker Desktop أولاً%NC%
    )
) else (
    node --version >nul 2>&1
    if !errorlevel! == 0 (
        echo %YELLOW%⚠️  يمكنك تشغيل التطبيق يدوياً لكن ستحتاج PostgreSQL و Redis%NC%
        echo.
        echo أو قم بتثبيت Docker Desktop للتشغيل الأسهل:
        echo https://www.docker.com/products/docker-desktop/
    ) else (
        echo %RED%❌ تحتاج لتثبيت Node.js أولاً%NC%
        echo زر: https://nodejs.org/
    )
)

echo.
echo 🛠  أوامر مفيدة لـ Windows:
echo ========================
echo فحص المنافذ المُستخدمة:
echo   netstat -ano ^| findstr :3000
echo   netstat -ano ^| findstr :4000
echo.
echo إيقاف عملية على منفذ معين:
echo   taskkill /F /PID [رقم_العملية]
echo.
echo تشغيل PowerShell كمسؤول:
echo   اضغط Win+X ثم A
echo.

echo انتهى الفحص! 🎉
echo.
pause