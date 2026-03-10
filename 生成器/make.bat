@echo off
setlocal EnableDelayedExpansion

:: 1. 强制切换到当前目录
cd /d "%~dp0"

echo =======================================================
echo          Data Generator (Clean Version)
echo =======================================================

:: --- 读取 Config (保持之前的防弹逻辑) ---
if not exist "config.txt" (
    echo [Error] 找不到 config.txt
    pause
    exit /b
)

set line_count=0
for /f "usebackq delims=" %%A in ("config.txt") do (
    set /a line_count+=1
    if !line_count! EQU 1 set SOL_NAME=%%A
    if !line_count! EQU 2 set GEN_NAME=%%A
    if !line_count! EQU 3 set START_IDX=%%A
    if !line_count! EQU 4 set TOTAL_NUM=%%A
)

:: 去除空格
set SOL_NAME=!SOL_NAME: =!
set GEN_NAME=!GEN_NAME: =!
set START_IDX=!START_IDX: =!
set TOTAL_NUM=!TOTAL_NUM: =!

:: 计算结束序号
set /a END_IDX=!START_IDX! + !TOTAL_NUM! - 1

echo [Config]
echo   Solution  : !SOL_NAME!
echo   Generator : !GEN_NAME!
echo   Target    : "data" folder
echo   Range     : !START_IDX! to !END_IDX!
echo.

:: --- 【新增】管理 data 文件夹 ---
if not exist "data" (
    echo [Info] "data" 文件夹不存在，正在创建...
    md "data"
) else (
    echo [Info] "data" 文件夹已存在，将写入该目录。
)

:: 2. 编译
echo.
echo [Compiling...]

if exist _sol.exe del _sol.exe
if exist _gen.exe del _gen.exe

g++ "!SOL_NAME!" -o _sol.exe -O2 -std=c++14
if errorlevel 1 (
    echo [Error] 标程编译失败！
    pause
    exit /b
)

g++ "!GEN_NAME!" -o _gen.exe -O2 -std=c++14
if errorlevel 1 (
    echo [Error] 生成器编译失败！
    pause
    exit /b
)

echo [Success] 编译完成.

:: 3. 循环生成 (输出到 data 文件夹)
echo.
echo [Generating to 'data' folder...]

for /L %%i in (!START_IDX!, 1, !END_IDX!) do (
    
    :: --- 生成器输出到 data\xx.in ---
    _gen.exe %%i > "data\%%i.in"
    
    :: 检查是否生成成功
    if not exist "data\%%i.in" (
        echo [FATAL] 第 %%i 组数据生成失败！
        pause
        exit /b
    )

    :: --- 标程读取 data\xx.in 并输出到 data\xx.out ---
    _sol.exe < "data\%%i.in" > "data\%%i.out"
    
    echo   - Saved: data\%%i.in / data\%%i.out
)

echo.
echo =======================================================
echo          全部完成 (ALL DONE)
echo =======================================================

:: 清理过程文件 (只删exe，保留data里的数据)
del _sol.exe
del _gen.exe

pause
