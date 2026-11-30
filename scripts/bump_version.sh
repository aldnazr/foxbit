#!/usr/bin/env bash
set -e
VERSION=$1
BUILD=$(( $(grep '^version:' pubspec.yaml | sed 's/.*+//' | tr -d '\r') + 1 ))
sed -i.bak "s/^version: .*/version: ${VERSION}+${BUILD}/" pubspec.yaml
rm pubspec.yaml.bak