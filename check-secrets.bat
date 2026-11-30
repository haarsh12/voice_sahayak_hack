@echo off
echo ========================================
echo Checking for Accidentally Committed Secrets
echo ========================================
echo.

set ERRORS=0

echo [1/5] Checking for .env files in Git...
git ls-files | findstr /R "\.env$" > nul
if %ERRORLEVEL% EQU 0 (
    echo ❌ WARNING: .env files found in Git!
    git ls-files | findstr /R "\.env$"
    set /a ERRORS+=1
) else (
    echo ✅ No .env files in Git
)

echo.
echo [2/5] Checking for credential JSON files...
git ls-files | findstr /R "credential.*\.json$" > nul
if %ERRORLEVEL% EQU 0 (
    echo ❌ WARNING: Credential files found in Git!
    git ls-files | findstr /R "credential.*\.json$"
    set /a ERRORS+=1
) else (
    echo ✅ No credential files in Git
)

echo.
echo [3/5] Checking for project-*.json files...
git ls-files | findstr /R "project-.*\.json$" > nul
if %ERRORLEVEL% EQU 0 (
    echo ❌ WARNING: Google Cloud project files found in Git!
    git ls-files | findstr /R "project-.*\.json$"
    set /a ERRORS+=1
) else (
    echo ✅ No Google Cloud project files in Git
)

echo.
echo [4/5] Checking for database files...
git ls-files | findstr /R "\.db$" > nul
if %ERRORLEVEL% EQU 0 (
    echo ❌ WARNING: Database files found in Git!
    git ls-files | findstr /R "\.db$"
    set /a ERRORS+=1
) else (
    echo ✅ No database files in Git
)

echo.
echo [5/5] Checking for JWT secret files...
git ls-files | findstr "sahayak-dev-jwt" > nul
if %ERRORLEVEL% EQU 0 (
    echo ❌ WARNING: JWT secret files found in Git!
    git ls-files | findstr "sahayak-dev-jwt"
    set /a ERRORS+=1
) else (
    echo ✅ No JWT secret files in Git
)

echo.
echo ========================================
if %ERRORS% EQU 0 (
    echo ✅ All checks passed!
    echo No secrets found in Git repository.
) else (
    echo ❌ Found %ERRORS% issue(s)
    echo.
    echo CRITICAL: Secrets detected in Git!
    echo.
    echo Action required:
    echo 1. Remove these files from Git immediately
    echo 2. Rotate all exposed credentials
    echo 3. Update .gitignore
    echo.
    echo To remove from last commit:
    echo   git rm --cached path/to/file
    echo   git commit --amend --no-edit
)
echo ========================================
echo.

pause
