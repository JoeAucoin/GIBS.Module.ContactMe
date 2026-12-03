@echo off
set TargetFramework=%1
set ProjectName=%2
set PackageVersion=%3

if not defined ProjectName (
    echo Project name is required. 1>&2
    exit /b 1
)
if exist "%ProjectName%.*.nupkg" del /q "%ProjectName%.*.nupkg"
if exist "%ProjectName%.*.nupkg" (
    echo Failed to delete old packages for %ProjectName%. 1>&2
    exit /b 1
)

"..\..\oqtane.framework\oqtane.package\nuget.exe" pack "%ProjectName%.nuspec" -Version %PackageVersion% -Properties targetframework=%TargetFramework%;projectname=%ProjectName%
if errorlevel 1 exit /b %errorlevel%
XCOPY "%ProjectName%.%PackageVersion%.nupkg" "..\..\oqtane.framework\Oqtane.Server\Packages\" /Y
if errorlevel 1 exit /b %errorlevel%