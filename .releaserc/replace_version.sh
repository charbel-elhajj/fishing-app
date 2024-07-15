#!/bin/bash

semver_version=$1
app_version=$(echo $semver_version | sed 's/-develop./+/g')
cmd=$(printf '.version = "%s"' "$app_version")
yq eval "$cmd" -i pubspec.yaml