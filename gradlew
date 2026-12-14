#!/bin/sh
set -e
if [ ! -f "gradle/wrapper/gradle-wrapper.jar" ]; then
  curl -sL "https://services.gradle.org/distributions/gradle-8.5-bin.zip" -o /tmp/gradle.zip
  unzip -q /tmp/gradle.zip -d /tmp
  GRADLE=/tmp/gradle-8.5/bin/gradle
else
  GRADLE="./gradlew"
fi
$GRADLE "$@"
