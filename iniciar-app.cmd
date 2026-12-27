@echo off
setlocal
cd /d "%~dp0"

set "NODE=C:\Users\Henry\.dsh\dsh-runtimes\dsh-primary-runtime\dependencies\node\bin\node.exe"
if not exist "%NODE%" (
  where node >nul 2>nul
  if errorlevel 1 (
    echo No se encontro Node.js.
    echo Instala Node.js 22.5 o superior y ejecuta pnpm install una vez.
    pause
    exit /b 1
  )
  set "NODE=node"
)

if not exist "node_modules\tsx\dist\cli.mjs" (
  echo Faltan las dependencias del proyecto.
  echo Ejecuta una vez en esta carpeta: pnpm install
  pause
  exit /b 1
)

powershell -NoProfile -Command "try { $r = Invoke-WebRequest -UseBasicParsing -Uri 'http://127.0.0.1:8787/api/health' -TimeoutSec 2; if ($r.StatusCode -eq 200) { exit 0 } else { exit 1 } } catch { exit 1 }" >nul 2>nul
if not errorlevel 1 (
  echo El servidor ya esta activo en http://127.0.0.1:8787
  echo Abriendo la aplicacion en el navegador...
  if not defined MUEBLES_NO_BROWSER start "" "http://127.0.0.1:8787"
  pause
  exit /b 0
)

if not exist "apps\web\dist\index.html" (
  echo Compilando el frontend por primera vez...
  pushd "apps\web"
  if exist "node_modules\vite\bin\vite.js" (
    "%NODE%" "node_modules\vite\bin\vite.js" build
  ) else (
    "%NODE%" "..\..\node_modules\vite\bin\vite.js" build
  )
  if errorlevel 1 (
    popd
    echo No se pudo compilar el frontend.
    pause
    exit /b 1
  )
  popd
)

echo Iniciando la aplicacion en http://127.0.0.1:8787 ...
echo Deja esta ventana abierta. Para detener la aplicacion pulsa Ctrl+C o cierra la ventana.
"%NODE%" "node_modules\tsx\dist\cli.mjs" "apps\api\src\server.ts"
echo.
echo El servidor se detuvo. Si fue un error, revisa el mensaje de arriba.
pause
