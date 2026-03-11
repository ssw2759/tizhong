@echo off
chcp 65001
cls
echo ========================================================
echo           体重记录 App - 一键打包工具
echo ========================================================
echo.

REM 检查是否在项目根目录
if not exist "android" (
    echo [错误] 未找到 android 文件夹！
    echo 请确保此脚本位于项目根目录 E:\1\tizhong\tizhong
    pause
    exit /b 1
)

echo [1/4] 正在复制网页文件到 Android 项目...
if not exist "android\app\src\main\assets\public" (
    mkdir "android\app\src\main\assets\public"
)

REM 复制文件
copy /Y "index.html" "android\app\src\main\assets\public\" >nul 2>&1
copy /Y "manifest.json" "android\app\src\main\assets\public\" >nul 2>&1
copy /Y "sw.js" "android\app\src\main\assets\public\" >nul 2>&1

echo [2/4] 正在构建 APK（首次构建可能需要几分钟）...
cd android

REM 运行 Gradle 构建
call gradlew.bat assembleDebug

if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [错误] 构建失败！
    echo 请检查网络连接或 Gradle 配置。
    pause
    exit /b 1
)

echo [3/4] 构建成功！
echo.

REM 复制 APK 到项目根目录
copy /Y "app\build\outputs\apk\debug\app-debug.apk" "..\体重记录_v1.0.0.apk" >nul 2>&1

echo [4/4] 完成！
echo ========================================================
echo  APK 文件已生成：
echo  E:\1\tizhong\tizhong\体重记录_v1.0.0.apk
echo ========================================================
echo.
echo 安装步骤：
echo 1. 将 APK 文件传输到华为 nova8 手机
echo 2. 在手机设置中开启"允许安装外部来源应用"
echo 3. 关闭纯净模式（如果开启）
echo 4. 点击 APK 文件安装
echo.
pause
