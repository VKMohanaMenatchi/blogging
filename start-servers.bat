@echo off
echo Starting BlogHub Application...
echo.

echo Starting Backend Server...
start "Backend Server" cmd /k "cd springapp && mvnw.cmd spring-boot:run"

echo Waiting for backend to start...
timeout /t 10 /nobreak > nul

echo Starting Frontend Server...
start "Frontend Server" cmd /k "cd reactapp && npm start"

echo.
echo Both servers are starting...
echo Backend: http://localhost:9090
echo Frontend: http://localhost:3001
echo H2 Console: http://localhost:9090/h2-console
echo.
echo Press any key to exit...
pause > nul