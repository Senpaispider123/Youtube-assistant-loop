#!/bin/sh
APP_HOME=$( cd "${0%/*}" && pwd -P )
exec java -jar "$APP_HOME/gradle/wrapper/gradle-wrapper.jar" "$@"
