@echo off
setlocal EnableDelayedExpansion

:: 1. 强制切换到当前目录
cd /d "%~dp0"

echo =======================================================
echo          Generate .in Files Only (Gen Only)
echo =======================================================

:: --- 读取 Config ---
if not exist "config.txt" (
    echo [Error] 找不到 config.txt
    pause
    exit /b
)

set line_count=0
for /f "usebackq delims=" %%A in ("config.txt") do (
    set /a line_count+=1
    :: 标程的名字这里不需要用到，保持读取结构对齐
    if !line_count! EQU 2 set GEN_NAME=%%A
    if !line_count! EQU 3 set START_IDX=%%A
    if !line_count! EQU 4 set TOTAL_NUM=%%A
)

:: 去除空格
set GEN_NAME=!GEN_NAME: =!
set START_IDX=!START_IDX: =!
set TOTAL_NUM=!TOTAL_NUM: =!

:: 计算结束序号
set /a END_IDX=!START_IDX! + !TOTAL_NUM! - 1

echo [Config]
echo   Generator : !GEN_NAME!
echo   Range     : !START_IDX! to !END_IDX!
echo.

:: --- 检查并创建 data 文件夹 ---
if not exist "data" (
    echo [Info] "data" 文件夹不存在，正在创建...
    md "data"
)

:: 2. 编译生成器 (不需要编译标程)
echo.
echo [Compiling Generator...]

if exist _gen.exe del _gen.exe

g++ "!GEN_NAME!" -o _gen.exe -O2 -std=c++14
if errorlevel 1 (
    echo [Error] 生成器编译失败！
    pause
    exit /b
)

echo [Success] 生成器编译完成.

:: 3. 循环生成 in 文件
echo.
echo [Generating .in files to 'data' folder...]

for /L %%i in (!START_IDX!, 1, !END_IDX!) do (
    
    :: 运行生成器输出到 data\xx.in
    _gen.exe %%i > "data\%%i.in"
    
    :: 检查是否生成成功
    if not exist "data\%%i.in" (
        echo   - [FATAL] 第 %%i 组数据生成失败！
    ) else (
        echo   - [SUCCESS] Created: data\%%i.in
    )
    
)

echo.
echo =======================================================
echo          输入文件生成完成 (ALL DONE)
echo =======================================================

:: 清理过程文件
del _gen.exe

pause
