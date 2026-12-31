@echo off
chcp 936 >nul 2>nul
setlocal enableextensions
title 最终棱镜光标 - 一键安装
set "SRC=%~dp0"
set "DST=%LOCALAPPDATA%\PrismCursors"
echo.
echo   最终棱镜 泰拉瑞亚彩虹光标 - 一键安装
echo   =========================================
echo.
echo   本安装会同步“当前主题”里的光标设置，并启用开机自动修复，
echo   重启、关机后不会变回默认白色光标。
echo.
if not exist "%DST%" md "%DST%" >nul 2>nul

echo [1/4] 复制光标文件 ...
if not exist "%SRC%\01_正常选择.cur" goto missing
if not exist "%SRC%\02_帮助选择.cur" goto missing
if not exist "%SRC%\03_后台运行.ani" goto missing
if not exist "%SRC%\04_忙.ani" goto missing
if not exist "%SRC%\05_精确定位.cur" goto missing
if not exist "%SRC%\06_文本选择.cur" goto missing
if not exist "%SRC%\07_手写.cur" goto missing
if not exist "%SRC%\08_不可用.cur" goto missing
if not exist "%SRC%\09_垂直调整大小.cur" goto missing
if not exist "%SRC%\10_水平调整大小.cur" goto missing
if not exist "%SRC%\11_对角线调整大小1.cur" goto missing
if not exist "%SRC%\12_对角线调整大小2.cur" goto missing
if not exist "%SRC%\13_移动.cur" goto missing
if not exist "%SRC%\14_链接选择.ani" goto missing
for %%F in ("01_正常选择.cur" "02_帮助选择.cur" "03_后台运行.ani" "04_忙.ani" "05_精确定位.cur" "06_文本选择.cur" "07_手写.cur" "08_不可用.cur" "09_垂直调整大小.cur" "10_水平调整大小.cur" "11_对角线调整大小1.cur" "12_对角线调整大小2.cur" "13_移动.cur" "14_链接选择.ani") do copy /y "%SRC%%%~F" "%DST%\" >nul
for %%F in ("备选_01_帮助选择1.ani" "备选_01_帮助选择2.cur" "备选_01_后台运行1.ani" "备选_01_后台运行2.ani" "备选_01_正常选择1.ani" "备选_01_正常选择2.cur" "备选_03_后台运行.cur" "备选_04_忙1.ani" "备选_04_忙2.ani") do if exist "%SRC%%%~F" copy /y "%SRC%%%~F" "%DST%\" >nul

echo [2/4] 写入当前用户的光标设置 ...
reg add "HKCU\Control Panel\Cursors" /v "Scheme Source" /t REG_DWORD /d 2 /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /ve /t REG_SZ /d "最终棱镜" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "Arrow" /t REG_EXPAND_SZ /d "%DST%\01_正常选择.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "Help" /t REG_EXPAND_SZ /d "%DST%\02_帮助选择.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "AppStarting" /t REG_EXPAND_SZ /d "%DST%\03_后台运行.ani" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "Wait" /t REG_EXPAND_SZ /d "%DST%\04_忙.ani" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "Crosshair" /t REG_EXPAND_SZ /d "%DST%\05_精确定位.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "IBeam" /t REG_EXPAND_SZ /d "%DST%\06_文本选择.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "NWPen" /t REG_EXPAND_SZ /d "%DST%\07_手写.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "No" /t REG_EXPAND_SZ /d "%DST%\08_不可用.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "SizeNS" /t REG_EXPAND_SZ /d "%DST%\09_垂直调整大小.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "SizeWE" /t REG_EXPAND_SZ /d "%DST%\10_水平调整大小.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "SizeNWSE" /t REG_EXPAND_SZ /d "%DST%\11_对角线调整大小1.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "SizeNESW" /t REG_EXPAND_SZ /d "%DST%\12_对角线调整大小2.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "SizeAll" /t REG_EXPAND_SZ /d "%DST%\13_移动.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "Hand" /t REG_EXPAND_SZ /d "%DST%\14_链接选择.ani" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "Pin" /t REG_EXPAND_SZ /d "%%SystemRoot%%\cursors\aero_pin.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "Person" /t REG_EXPAND_SZ /d "%%SystemRoot%%\cursors\aero_person.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors" /v "UpArrow" /t REG_EXPAND_SZ /d "%%SystemRoot%%\cursors\aero_up.cur" /f >nul 2>nul
reg add "HKCU\Control Panel\Cursors\Schemes" /v "最终棱镜" /t REG_EXPAND_SZ /d "%DST%\01_正常选择.cur,%DST%\02_帮助选择.cur,%DST%\03_后台运行.ani,%DST%\04_忙.ani,%DST%\05_精确定位.cur,%DST%\06_文本选择.cur,%DST%\07_手写.cur,%DST%\08_不可用.cur,%DST%\09_垂直调整大小.cur,%DST%\10_水平调整大小.cur,%DST%\11_对角线调整大小1.cur,%DST%\12_对角线调整大小2.cur,%DST%\13_移动.cur,%DST%\14_链接选择.ani,%%SystemRoot%%\cursors\aero_pin.cur,%%SystemRoot%%\cursors\aero_person.cur,%%SystemRoot%%\cursors\aero_up.cur" /f >nul 2>nul

echo [3/4] 同步当前主题并立即应用 ...
set "B64=%TEMP%\prism_cursors.b64"
echo JEVycm9yQWN0aW9uUHJlZmVyZW5jZT0nQ29udGludWUnCiRkaXI9Sm9pbi1QYXRoICRlbnY6TE9DQUxBUFBEQVRBICdQcmlzbUN1cnNvcnMnCiRzeXM9Sm9pbi1QYXRoICRlbnY6U3lzdGVtUm9vdCAnY3Vyc29ycycKJG1hcD1AKAogJ0Fycm93fDAxX+ato+W4uOmAieaLqS5jdXInLCdIZWxwfDAyX+W4ruWKqemAieaLqS5jdXInLCdBcHBTdGFydGluZ3wwM1/lkI7lj7Dov5DooYwuYW5pJywnV2FpdHwwNF/lv5kuYW5pJywKICdDcm9zc2hhaXJ8MDVf57K+56Gu5a6a5L2NLmN1cicsJ0lCZWFtfDA2X+aWh+acrOmAieaLqS5jdXInLCdOV1BlbnwwN1/miYvlhpkuY3VyJywnTm98MDhf5LiN5Y+v55SoLmN1cicsCiAnU2l6ZU5TfDA5X+WeguebtOiwg+aVtOWkp+Wwjy5jdXInLCdTaXplV0V8MTBf5rC05bmz6LCD5pW05aSn5bCPLmN1cicsJ1NpemVOV1NFfDExX+Wvueinkue6v+iwg+aVtOWkp+WwjzEuY3VyJywKICdTaXplTkVTV3wxMl/lr7nop5Lnur/osIPmlbTlpKflsI8yLmN1cicsJ1NpemVBbGx8MTNf56e75YqoLmN1cicsJ0hhbmR8MTRf6ZO+5o6l6YCJ5oupLmFuaScsCiAnUGlufGFlcm9fcGluLmN1cicsJ1BlcnNvbnxhZXJvX3BlcnNvbi5jdXInLCdVcEFycm93fGFlcm9fdXAuY3VyJykKJHNjcmlwdDpibG9jaz1OZXctT2JqZWN0IFN5c3RlbS5Db2xsZWN0aW9ucy5BcnJheUxpc3QKW3ZvaWRdJHNjcmlwdDpibG9jay5BZGQoJ1tDb250cm9sIFBhbmVsXEN1cnNvcnNdJykKZm9yZWFjaCgkbSBpbiAkbWFwKXsKICAka3Y9JG0uU3BsaXQoJ3wnKQogIGlmKCRrdlsxXS5TdGFydHNXaXRoKCdhZXJvXycpKXsgJHA9Sm9pbi1QYXRoICRzeXMgJGt2WzFdIH0gZWxzZSB7ICRwPUpvaW4tUGF0aCAkZGlyICRrdlsxXSB9CiAgW3ZvaWRdJHNjcmlwdDpibG9jay5BZGQoJGt2WzBdKyc9JyskcCkKfQpbdm9pZF0kc2NyaXB0OmJsb2NrLkFkZCgnRGVmYXVsdFZhbHVlPVByaXNtJykKJHNjcmlwdDppbnM9JGZhbHNlCgpmdW5jdGlvbiBOZXctVGhlbWVUZXh0KFtzdHJpbmddJHQpewogICRsaW5lcz1bcmVnZXhdOjpTcGxpdCgkdCwiKD88PVxuKSIpCiAgJG91dD1OZXctT2JqZWN0IFN5c3RlbS5Db2xsZWN0aW9ucy5BcnJheUxpc3QKICAkc2tpcD0kZmFsc2UKICBmb3JlYWNoKCRsIGluICRsaW5lcyl7CiAgICAkcz0kbC5UcmltRW5kKCJgciIsImBuIikuVHJpbSgpCiAgICBpZigkcy5TdGFydHNXaXRoKCdbJykpewogICAgICAkc2tpcD0kZmFsc2UKICAgICAgaWYoJHMgLWVxICdbQ29udHJvbCBQYW5lbFxDdXJzb3JzXScpewogICAgICAgICRza2lwPSR0cnVlCiAgICAgICAgZm9yZWFjaCgkYiBpbiAkc2NyaXB0OmJsb2NrKXsgW3ZvaWRdJG91dC5BZGQoJGIrImByYG4iKSB9CiAgICAgICAgJHNjcmlwdDppbnM9JHRydWUKICAgICAgICBjb250aW51ZQogICAgICB9CiAgICAgIGlmKCRzIC1lcSAnW0NvbnRyb2wgUGFuZWxcQ3Vyc29ycy5BXScgLW9yICRzIC1lcSAnW0NvbnRyb2wgUGFuZWxcQ3Vyc29ycy5XXScpewogICAgICAgICRza2lwPSR0cnVlCiAgICAgICAgY29udGludWUKICAgICAgfQogICAgfQogICAgaWYoLW5vdCAkc2tpcCl7IFt2b2lkXSRvdXQuQWRkKCRsKSB9CiAgfQogICRyZXM9KC1qb2luICRvdXQpCiAgaWYoLW5vdCAkc2NyaXB0Omlucyl7CiAgICBpZigtbm90ICRyZXMuRW5kc1dpdGgoImBuIikpeyAkcmVzPSRyZXMrImByYG4iIH0KICAgICRyZXM9JHJlcysoLWpvaW4gKCRzY3JpcHQ6YmxvY2sgfCBGb3JFYWNoLU9iamVjdCB7ICRfKyJgcmBuIiB9KSkKICB9CiAgcmV0dXJuICRyZXMKfQoKZnVuY3Rpb24gTmV3LVRoZW1lQnl0ZXMoW3N0cmluZ10kYm9keSxbVGV4dC5FbmNvZGluZ10kYW5zaSxbVGV4dC5FbmNvZGluZ10kbGF0KXsKICAkYmxvY2tCeXRlcz0kYW5zaS5HZXRCeXRlcygoLWpvaW4gKCRzY3JpcHQ6YmxvY2sgfCBGb3JFYWNoLU9iamVjdCB7ICRfKyJgcmBuIiB9KSkpCiAgJG1zPU5ldy1PYmplY3QgU3lzdGVtLklPLk1lbW9yeVN0cmVhbQogICRza2lwPSRmYWxzZQogIGZvcmVhY2goJGxpbmUgaW4gW3JlZ2V4XTo6U3BsaXQoJGJvZHksIig/PD1cbikiKSl7CiAgICAka2VlcD0kdHJ1ZQogICAgJHM9JGxpbmUuVHJpbUVuZCgiYHIiLCJgbiIpLlRyaW0oKQogICAgaWYoJHMuU3RhcnRzV2l0aCgnWycpKXsKICAgICAgJHNraXA9JGZhbHNlCiAgICAgIGlmKCRzIC1lcSAnW0NvbnRyb2wgUGFuZWxcQ3Vyc29yc10nKXsKICAgICAgICAkc2tpcD0kdHJ1ZQogICAgICAgICRrZWVwPSRmYWxzZQogICAgICAgICRtcy5Xcml0ZSgkYmxvY2tC > "%B64%"
echo eXRlcywwLCRibG9ja0J5dGVzLkxlbmd0aCkKICAgICAgICAkc2NyaXB0Omlucz0kdHJ1ZQogICAgICB9IGVsc2VpZigkcyAtZXEgJ1tDb250cm9sIFBhbmVsXEN1cnNvcnMuQV0nIC1vciAkcyAtZXEgJ1tDb250cm9sIFBhbmVsXEN1cnNvcnMuV10nKXsKICAgICAgICAkc2tpcD0kdHJ1ZQogICAgICAgICRrZWVwPSRmYWxzZQogICAgICB9CiAgICB9CiAgICBpZigkc2tpcCl7ICRrZWVwPSRmYWxzZSB9CiAgICBpZigka2VlcCl7ICRsYj0kbGF0LkdldEJ5dGVzKCRsaW5lKTsgJG1zLldyaXRlKCRsYiwwLCRsYi5MZW5ndGgpIH0KICB9CiAgaWYoLW5vdCAkc2NyaXB0Omlucyl7CiAgICAkbmw9JGxhdC5HZXRCeXRlcygiYHJgbiIpOyAkbXMuV3JpdGUoJG5sLDAsJG5sLkxlbmd0aCkKICAgICRtcy5Xcml0ZSgkYmxvY2tCeXRlcywwLCRibG9ja0J5dGVzLkxlbmd0aCkKICB9CiAgJHI9JG1zLlRvQXJyYXkoKQogICRtcy5DbG9zZSgpCiAgcmV0dXJuICwkcgp9CgpmdW5jdGlvbiBUZXN0LVdyaXRhYmxlKFtzdHJpbmddJHApewogIHRyeXsgJGZzPVtJTy5GaWxlXTo6T3BlbigkcCwnT3BlbicsJ1JlYWRXcml0ZScsJ05vbmUnKTsgJGZzLkNsb3NlKCk7IHJldHVybiAkdHJ1ZSB9Y2F0Y2h7IHJldHVybiAkZmFsc2UgfQp9CgpmdW5jdGlvbiBQYXRjaC1UaGVtZUZpbGUoW3N0cmluZ10kcGF0aCl7CiAgdHJ5ewogICAgJGI9W0lPLkZpbGVdOjpSZWFkQWxsQnl0ZXMoJHBhdGgpCiAgICAkdTE2PSRmYWxzZQogICAgJG9mZj0wCiAgICBpZigkYi5MZW5ndGggLWdlIDIgLWFuZCAkYlswXSAtZXEgMHhGRiAtYW5kICRiWzFdIC1lcSAweEZFKXsgJHUxNj0kdHJ1ZTsgJG9mZj0yIH0KICAgIGVsc2VpZigkYi5MZW5ndGggLWdlIDQwMCl7CiAgICAgICR6PTAKICAgICAgZm9yKCRpPTE7JGkgLWx0IDQwMDskaSs9Mil7IGlmKCRiWyRpXSAtZXEgMCl7ICR6KysgfSB9CiAgICAgIGlmKCR6IC1ndCAxNTApeyAkdTE2PSR0cnVlIH0KICAgIH0KICAgIGlmKCR1MTYpewogICAgICAkZW5jPVtUZXh0LkVuY29kaW5nXTo6VW5pY29kZQogICAgICAkbmV3PU5ldy1UaGVtZVRleHQgKCRlbmMuR2V0U3RyaW5nKCRiLCRvZmYsJGIuTGVuZ3RoLSRvZmYpKQogICAgICAkZD0kZW5jLkdldEJ5dGVzKCRuZXcpCiAgICAgICRhbGw9TmV3LU9iamVjdCAnU3lzdGVtLkJ5dGVbXScgKCRvZmYrJGQuTGVuZ3RoKQogICAgICBpZigkb2ZmIC1ndCAwKXsgW0FycmF5XTo6Q29weSgkYiwwLCRhbGwsMCwkb2ZmKSB9CiAgICAgIFtBcnJheV06OkNvcHkoJGQsMCwkYWxsLCRvZmYsJGQuTGVuZ3RoKQogICAgfSBlbHNlIHsKICAgICAgJGhhc0hpZ2g9JGZhbHNlCiAgICAgIGZvcmVhY2goJHggaW4gJGIpeyBpZigkeCAtZ2UgMHg4MCl7ICRoYXNIaWdoPSR0cnVlOyBicmVhayB9IH0KICAgICAgJHVzZVV0Zjg9JGZhbHNlCiAgICAgIGlmKCRoYXNIaWdoKXsKICAgICAgICB0cnl7IFt2b2lkXShOZXctT2JqZWN0IFRleHQuVVRGOEVuY29kaW5nKCRmYWxzZSwkdHJ1ZSkpLkdldFN0cmluZygkYik7ICR1c2VVdGY4PSR0cnVlIH1jYXRjaHsgJHVzZVV0Zjg9JGZhbHNlIH0KICAgICAgfQogICAgICBpZigkdXNlVXRmOCl7ICRhbnNpPU5ldy1PYmplY3QgVGV4dC5VVEY4RW5jb2RpbmcoJGZhbHNlKSB9CiAgICAgIGVsc2UgeyAkYW5zaT1bVGV4dC5FbmNvZGluZ106OkdldEVuY29kaW5nKFtHbG9iYWxpemF0aW9uLkN1bHR1cmVJbmZvXTo6Q3VycmVudEN1bHR1cmUuVGV4dEluZm8uQU5TSUNvZGVQYWdlKSB9CiAgICAgICRsYXQ9W1RleHQuRW5jb2RpbmddOjpHZXRFbmNvZGluZygyODU5MSkKICAgICAgJGFsbD1OZXctVGhlbWVCeXRlcyAoJGxhdC5HZXRTdHJpbmcoJGIpKSAkYW5zaSAkbGF0CiAgICB9CiAgICBbSU8uRmlsZV06OldyaXRlQWxsQnl0ZXMoJHBhdGgsJGFsbCkKICAgIHJldHVybiAkdHJ1ZQogIH1jYXRjaHsgcmV0dXJuICRmYWxzZSB9Cn0KCiR0a2V5PSdIS0NVOlxTb2Z0d2FyZVxNaWNyb3NvZnRcV2luZG93c1xDdXJyZW50VmVyc2lvblxUaGVtZXMnCiR0cD0oR2V0LUl0ZW1Qcm9wZXJ0eSAtUGF0aCAkdGtleSAtTmFtZSBDdXJyZW50VGhlbWUgLUVycm9yQWN0aW9uIFNpbGVudGx5Q29udGludWUpLkN1cnJlbnRUaGVtZQppZigkdHApeyAkdHA9W0Vudmlyb25tZW50XTo6RXhwYW5kRW52aXJvbm1lbnRWYXJpYWJsZXMoJHRwKSB9CiR0YXJnZXQ9JycKJGRvbmU9JGZhbHNlCmlmKCR0cCAtYW5kIChUZXN0LVBhdGggLUxpdGVyYWxQYXRoICR0cCkpewogICR0YXJnZXQ9JHRwCiAgaWYoLW5vdCAoVGVz >> "%B64%"
echo dC1Xcml0YWJsZSAkdGFyZ2V0KSl7CiAgICAkdGRpcj1Kb2luLVBhdGggJGVudjpMT0NBTEFQUERBVEEgJ01pY3Jvc29mdFxXaW5kb3dzXFRoZW1lcycKICAgIGlmKC1ub3QgKFRlc3QtUGF0aCAtTGl0ZXJhbFBhdGggJHRkaXIpKXsgTmV3LUl0ZW0gLUl0ZW1UeXBlIERpcmVjdG9yeSAtUGF0aCAkdGRpciAtRm9yY2UgfCBPdXQtTnVsbCB9CiAgICAkYWx0PUpvaW4tUGF0aCAkdGRpciAnUHJpc20gQ3Vyc29ycy50aGVtZScKICAgIENvcHktSXRlbSAtTGl0ZXJhbFBhdGggJHRwIC1EZXN0aW5hdGlvbiAkYWx0IC1Gb3JjZQogICAgaWYoVGVzdC1Xcml0YWJsZSAkYWx0KXsgJHRhcmdldD0kYWx0IH0KICB9CiAgJGRvbmU9UGF0Y2gtVGhlbWVGaWxlICR0YXJnZXQKICBpZigkZG9uZSAtYW5kICR0YXJnZXQgLW5lICR0cCl7IFNldC1JdGVtUHJvcGVydHkgLVBhdGggJHRrZXkgLU5hbWUgQ3VycmVudFRoZW1lIC1WYWx1ZSAkdGFyZ2V0IC1FcnJvckFjdGlvbiBTaWxlbnRseUNvbnRpbnVlIH0KfQokYmFkPTAKZm9yZWFjaCgkYiBpbiAkc2NyaXB0OmJsb2NrKXsKICBpZigkYi5TdGFydHNXaXRoKCdbJykgLW9yICRiLlN0YXJ0c1dpdGgoJ0RlZmF1bHRWYWx1ZScpKXsgY29udGludWUgfQogICRwcD0kYi5TcGxpdCgnPScsMilbMV0KICBpZigtbm90IChUZXN0LVBhdGggLUxpdGVyYWxQYXRoICRwcCkpeyAkYmFkKysgfQp9CkFkZC1UeXBlIC1UeXBlRGVmaW5pdGlvbiAndXNpbmcgU3lzdGVtO3VzaW5nIFN5c3RlbS5SdW50aW1lLkludGVyb3BTZXJ2aWNlcztwdWJsaWMgY2xhc3MgVTl7W0RsbEltcG9ydCgidXNlcjMyLmRsbCIpXXB1YmxpYyBzdGF0aWMgZXh0ZXJuIGJvb2wgU3lzdGVtUGFyYW1ldGVyc0luZm8odWludCBhLHVpbnQgYixJbnRQdHIgYyx1aW50IGQpO30nClt2b2lkXVtVOV06OlN5c3RlbVBhcmFtZXRlcnNJbmZvKDB4MDA1NywwLFtJbnRQdHJdOjpaZXJvLDIpCmlmKCRkb25lKXsgV3JpdGUtSG9zdCAoJ1szLzNdIOS4u+mimOW3suWQjOatpe+8jOmHjeWQr+WQjuS/neaMgTogJyArICR0YXJnZXQpIH0KZWxzZWlmKCR0cCl7IFdyaXRlLUhvc3QgJ1szLzNdIOS4u+mimOWQjOatpeWksei0pe+8jOS7heazqOWGjOihqOeUn+aViO+8iOmHjeWQr+WQjuWPr+iDveaBouWkjem7mOiupO+8iScgfQplbHNlIHsgV3JpdGUtSG9zdCAnWzMvM10g5pyq5om+5Yiw5b2T5YmN5Li76aKY77yM5LuF5rOo5YaM6KGo55Sf5pWIJyB9CmlmKCRiYWQgLWd0IDApeyBXcml0ZS1Ib3N0ICgnICAgICDorablkYrvvJrmnIkgJyArICRiYWQgKyAnIOS4quWFieagh+aWh+S7tue8uuWksScpIH0K >> "%B64%"

powershell -NoProfile -ExecutionPolicy Bypass -Command "$s=[IO.File]::ReadAllText('%B64%');Invoke-Expression ([Text.Encoding]::UTF8.GetString([Convert]::FromBase64String(($s -replace '\s',''))))"
del "%B64%" >nul 2>nul

echo [4/4] 安装开机自动修复 ...
if exist "%SRC%\修复光标.cmd" (
  call "%SRC%\修复光标.cmd" /install
) else (
  echo   跳过：找不到修复光标.cmd。
)

echo.
echo   完成！光标已立即生效。
echo.
echo   提示：如果在“设置 - 个性化 - 主题”里换了其他主题，
echo         主题会把光标改回去，重新运行本文件即可。
echo.
echo   说明：Windows 11 近期更新有一个已知 Bug，会把“正常选择”等
echo         光标改回系统默认。本安装已启用开机自动修复；
echo         仍出现的话，双击修复光标.cmd 即可。
echo         不需要开机自动修复时，运行取消自动修复.cmd。
echo.
pause
exit /b 0

:missing
echo.
echo   安装失败：光标文件不全。
echo   请确保“一键安装.cmd”和 14 个光标文件放在同一个文件夹里，然后再运行。
echo.
pause
exit /b 1
