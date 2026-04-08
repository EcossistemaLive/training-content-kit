@echo off
setlocal

echo.
echo ============================================================
echo  Training Content Kit - Push para GitHub
echo ============================================================
echo.

cd /d "%~dp0"

echo [1/6] Limpando .git anterior (se existir)...
if exist ".git" rd /s /q ".git" 2>nul
echo     .git removido com sucesso.

echo [2/6] Lendo token do .env...
for /f "usebackq tokens=1,2 delims==" %%A in ("%~dp0..\..\.env") do (
    if "%%A"=="GITHUB_TOKEN" set "GITHUB_TOKEN=%%B"
)

if "%GITHUB_TOKEN%"=="" (
    echo [ERRO] Token nao encontrado ou .env nao acessivel.
    pause
    exit /b 1
)
echo     Token detectado com sucesso.

echo [3/6] Verificando conta GitHub...
for /f "tokens=2 delims=:" %%V in ('curl -s -H "Authorization: token %GITHUB_TOKEN%" https://api.github.com/user ^| findstr /i "\"login\":"') do set "GITHUB_USER=%%V"

set "GITHUB_USER=%GITHUB_USER:"=%"
set "GITHUB_USER=%GITHUB_USER: =%"
set "GITHUB_USER=%GITHUB_USER:,=%"
set "GITHUB_USER=%GITHUB_USER:}=%"

if "%GITHUB_USER%"=="" (
    echo     Nao foi possivel obter usuario automaticamente.
    set /p GITHUB_USER="Username (ex: EcossistemaLive): "
)
echo     Usuario: %GITHUB_USER%

echo [4/6] Criando repositorio training-content-kit no GitHub...
curl -s -X POST ^
     -H "Authorization: token %GITHUB_TOKEN%" ^
     -H "Content-Type: application/json" ^
     -d "{\"name\":\"training-content-kit\",\"description\":\"Squad AIOS para POPs, treinamentos e onboardings - brand agnostico\",\"private\":false,\"auto_init\":false}" ^
     https://api.github.com/user/repos >nul 2>&1
echo     Repositorio criado (ou ja existia).

echo [5/6] Inicializando git e fazendo commit...
git init -b main
git config user.email "cleber.ihs@gmail.com"
git config user.name "Cleber Donato"
git add .
git commit -m "feat: initial commit - Training Content Kit v1.0.0"

echo [6/6] Fazendo push para GitHub...
git remote add origin "https://%GITHUB_TOKEN%@github.com/%GITHUB_USER%/training-content-kit.git"
git push -u origin main

if %ERRORLEVEL% EQU 0 (
    echo.
    echo ============================================================
    echo  SUCESSO!
    echo  https://github.com/%GITHUB_USER%/training-content-kit
    echo ============================================================
) else (
    echo.
    echo [ERRO] Push falhou. Possiveis causas:
    echo   1. Token expirado - gere um novo em github.com/settings/tokens
    echo   2. Username errado - confirme em github.com (clique no perfil)
    echo   3. Repositorio ja existe com commits - tente "git push -f origin main"
)

echo.
pause
