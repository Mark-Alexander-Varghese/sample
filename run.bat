@echo off
echo Starting Malware Detector...
echo.
echo Compiling Java files...
javac -d target\classes src\main\java\com\malwaredetector\*.java

if %ERRORLEVEL% neq 0 (
    echo Compilation failed!
    pause
    exit /b 1
)

echo.
echo Starting web server...
echo Open your browser and go to: http://localhost:8080
echo.
echo Press Ctrl+C to stop the server
echo.

java -cp target\classes com.malwaredetector.WebServer

pause
