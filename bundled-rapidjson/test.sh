#!/usr/bin/env bash

set -euo pipefail
IFS=$'\n\t'
set -x

IFS='.-' read -ra VERSION_SPLIT <<< "$1"
major_minor_version="${VERSION_SPLIT[0]}.${VERSION_SPLIT[1]}"

rpm -q --provides "dotnet-runtime-${major_minor_version}" | grep -F 'bundled(rapidjson)'

echo "bundled-rapidjson PASS"
