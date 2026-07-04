# cocoapods

## Installation

```sh
./build.sh
```

## Usage

Generic CocoaPods projects:

```sh
alias pod='docker run --rm -it -v "$PWD:/app" cocoapods pod'
```

Expo / React Native projects that keep `node_modules` one level above `ios/`:

```sh
alias pod='docker run --rm -it -v "$(pwd)/..:/app" -w /app/ios cocoapods pod'
```

Note: Expo / React Native `pod install` may still require macOS Xcode tools such
as `xcodebuild`. Docker Desktop Linux containers cannot provide Xcode, so run the
full install on the macOS host or macOS CI when the Podfile invokes Xcode.

## For more information

https://cocoapods.org
