#!/bin/sh
set -eu
VERSION=$(python3 -c 'import json; print(json.load(open("config.json"))["appVersion"])')
echo "==== APP2 MOCK GRADLE ===="
echo "Version received: $VERSION"
mkdir -p build/libs
echo "app2 artifact version $VERSION" > "build/libs/app2-$VERSION.txt"
echo "app2 Gradle build SUCCESS"
