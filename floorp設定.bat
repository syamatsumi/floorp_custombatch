@echo off
:: 対象のブラウザのプロファイルディレクトリを指定。
:: (%userprofile%\AppData\Roaming\から探す)
set TARGET_BROWSER=%APPDATA%\Floorp

:: コピー元の設定ファイルが入ったフォルダを指定。
:: （このバッチと同じディレクトリの「files」フォルダなら"%~dp0files"）
set SOURCE_DIR=%~dp0files

:: 設定ここまで。


:: プロファイルデータの場所を指定
set TARGET_PROFILE=%TARGET_BROWSER%\profiles.ini

:: profiles.ini からプロファイルパスを取得
for /f "tokens=*" %%i in ('powershell -NoProfile -Command ^
    "(Get-Content -Path '%TARGET_PROFILE%' | Select-String -Pattern '^Path=Profiles/').Line -replace '^Path=Profiles/', ''"') do set PROFILE_PATH=%%i

:: コピー先ディレクトリ
set DEST_DIR=%TARGET_BROWSER%\Profiles\%PROFILE_PATH%


:: コピー対象のディレクトリ確認
echo コピー元のディレクトリ：%SOURCE_DIR%
echo コピー先のディレクトリ: %DEST_DIR%
echo 問題がある場合はこのままウィンドウを閉じること
pause
echo 指定のフォルダで上書きします。
pause

:: 必要なファイルをコピー
robocopy "%SOURCE_DIR%" "%DEST_DIR%" /E /COPY:DAT /XJ /FFT

:: 終了メッセージ
echo コピー完了
pause