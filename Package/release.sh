#!/bin/bash
set -e

TargetFramework=$1
ProjectName=$2
PackageVersion=$3

if [ -z "$ProjectName" ]; then
    echo "Project name is required." >&2
    exit 1
fi
rm -f -- "$ProjectName".*.nupkg

nuget pack "$ProjectName.nuspec" -Version "$PackageVersion" -Properties "targetframework=$TargetFramework;projectname=$ProjectName"
cp -f "$ProjectName.$PackageVersion.nupkg" "../../oqtane.framework/Oqtane.Server/Packages/"