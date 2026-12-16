@echo off
setlocal EnableDelayedExpansion

@REM path to rime/rime-cantonese (https://github.com/rime/rime-cantonese)
set J6P3_PATH=../rime-cantonese
set RIME=%APPDATA%/Rime

if not exist %J6P3_PATH% (
    set "CWD=%CD%"
    for %%I in ("%J6P3_PATH%") do set "base=%%~dpI"
    mkdir !base!
    cd /d !base!
    git clone https://github.com/rime/rime-cantonese.git
    cd /d !CWD!
)

python scripts/cvt-jyut6ping3-rytphings.py --jyut6ping3-dir "%J6P3_PATH%" --dict-files jyut6ping3.chars.dict.yaml
copy *.yaml %RIME% /Y
