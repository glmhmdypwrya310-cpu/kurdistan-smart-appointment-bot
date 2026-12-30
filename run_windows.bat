@echo off
chcp 65001 > nul
if not exist .venv (
  py -m venv .venv
)
call .venv\Scripts\activate
python -m pip install --upgrade pip
pip install -r requirements.txt
if not exist .env copy .env.example .env
echo.
echo اگر بار اول است، فایل .env را باز کن و توکن‌ها را وارد کن.
echo سپس برنامه اجرا می‌شود.
python -m app.main
pause
