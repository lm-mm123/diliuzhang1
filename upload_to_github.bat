@echo off
chcp 65001 > nul
color 0A
title 🚀 第6章交互式可视化 - GitHub上传工具

echo.
echo ╔══════════════════════════════════════════════════════════════╗
echo ║         📊 第6章交互式数据可视化 - GitHub上传工具             ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

:: 检查是否已初始化Git仓库
if not exist ".git" (
    echo 🔄 正在初始化Git仓库...
    git init
    echo ✅ Git仓库初始化完成
    echo.
)

:: 设置Git用户信息（如果未设置）
git config user.name > nul 2>&1
if errorlevel 1 (
    echo ⚠️  需要设置Git用户信息
    set /p username="请输入您的GitHub用户名: "
    set /p email="请输入您的邮箱: "
    git config user.name "%username%"
    git config user.email "%email%"
    echo ✅ Git用户信息设置完成
    echo.
)

:: 检查远程仓库
git remote -v | findstr "origin" > nul 2>&1
if errorlevel 1 (
    echo 🔗 需要添加GitHub远程仓库
    echo 请先在GitHub上创建新仓库，然后提供仓库URL
    echo 仓库名建议: chapter6-interactive-visualization
    set /p repo_url="请输入GitHub仓库URL: "
    git remote add origin %repo_url%
    echo ✅ 远程仓库添加完成
    echo.
)

:: 显示当前状态
echo 📋 当前文件状态:
git status --short
echo.

:: 添加所有文件
echo 📦 正在添加文件到暂存区...
git add .
echo ✅ 文件已添加到暂存区
echo.

:: 显示准备提交的文件
echo 📄 准备提交的文件:
git status --cached --short
echo.

:: 获取提交信息
set commit_msg="📊 添加第6章交互式数据可视化平台"
set /p user_input="是否使用默认提交信息? [Y/n]: "
if /i "%user_input%"=="n" (
    set /p commit_msg="请输入提交信息: "
)

:: 提交文件
echo 💬 正在提交文件...
git commit -m %commit_msg%
if errorlevel 1 (
    echo ❌ 提交失败，可能没有文件需要提交
    pause
    exit /b 1
)
echo ✅ 文件提交完成
echo.

:: 推送到GitHub
echo 🚀 正在推送到GitHub...
git push -u origin main
if errorlevel 1 (
    echo ❌ 推送失败，请检查网络连接和仓库权限
    echo 💡 可能的解决方案:
    echo    1. 检查网络连接
    echo    2. 确认GitHub仓库URL正确
    echo    3. 检查是否有推送权限
    echo    4. 尝试手动执行: git push -u origin main
    pause
    exit /b 1
)
echo ✅ 推送到GitHub成功！
echo.

echo ╔══════════════════════════════════════════════════════════════╗
echo ║                      🎉 上传完成！                          ║
echo ╚══════════════════════════════════════════════════════════════╝
echo.

:: 显示GitHub Pages设置说明
echo 📖 下一步 - 启用GitHub Pages:
echo    1. 访问您的GitHub仓库
echo    2. 点击 Settings 选项卡
echo    3. 在左侧菜单中找到 Pages
echo    4. Source 选择 "Deploy from a branch"
echo    5. Branch 选择 "main" 和 "/ (root)"
echo    6. 点击 Save
echo    7. 等待几分钟后，您的网站将可以访问
echo.

:: 询问是否打开GitHub仓库
set /p open_repo="是否现在打开GitHub仓库? [Y/n]: "
if /i not "%open_repo%"=="n" (
    git remote get-url origin > repo_url.txt
    set /p repo_url=<repo_url.txt
    start "" "%repo_url%"
    del repo_url.txt
)

:: 询问是否预览本地文件
set /p preview_local="是否预览本地文件? [Y/n]: "
if /i not "%preview_local%"=="n" (
    start "" "chapter6_interactive_visualization.html"
)

echo.
echo 📊 项目文件已成功上传到GitHub！
echo 💡 记得启用GitHub Pages来在线展示您的项目
echo.
pause