#!/bin/sh

docker build -t cocoapods .

cat <<EOT
------------------------------------------------------------------------------
The installation is complete.

There are two ways to use Cocoapods:
- Run 'pod' commands directly using the Docker image:
  alias pod='docker run --rm -it -v "$PWD:/app" cocoapods pod'
- For Expo / React Native ios/ directories with node_modules one level above:
  alias pod='docker run --rm -it -v "$(pwd)/..:/app" -w /app/ios cocoapods pod'
- Expo / React Native pod install can still require macOS Xcode tools such as
  xcodebuild, which are not available in Docker Desktop Linux containers.
- Use the Docker image as a base image for your own projects.
------------------------------------------------------------------------------
EOT
