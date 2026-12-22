cd /d "%~dp0"
@echo off
chcp 65001 >nul
typst compile --root "全册" --input detail=1 "全册/book/main.typ" "大模型技术深度解析-开卷参考讲义.pdf"
if errorlevel 1 exit /b 1
