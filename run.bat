@echo off
setlocal

pushd "%~dp0"

echo Checking root dependencies...
if not exist node_modules (
  echo Installing root dependencies...
  npm i
)

echo Building library...
call npm run build
if errorlevel 1 (
  echo Build failed. Exiting.
  popd
  exit /b 1
)

echo Checking playground dependencies...
if not exist playground\node_modules (
  pushd playground
  echo Installing playground dependencies...
  npm i
  popd
)

echo Starting playground dev server...
pushd playground
call npm run dev
popd

popd
endlocal


