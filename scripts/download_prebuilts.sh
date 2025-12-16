#!/bin/bash
set -e

# Default download logic
TAG="latest"
if [ "$#" -ge 1 ]; then
    TAG=$1
fi

echo "Downloading prebuilt libraries for tag: $TAG"

# Function to get latest release tag
get_latest_release() {
  curl --silent "https://api.github.com/repos/netdur/llama_cpp_dart/releases/latest" | \
  grep '"tag_name":' | \
  sed -E 's/.*"([^"]+)".*/\1/'
}

if [ "$TAG" == "latest" ]; then
    TAG=$(get_latest_release)
    echo "Latest tag resolved to: $TAG"
fi

BASE_URL="https://github.com/netdur/llama_cpp_dart/releases/download/$TAG"

# Create directories
mkdir -p android/llamalib/src/main/jniLibs
mkdir -p linux/prebuilt
mkdir -p windows/prebuilt

# Android
echo "Downloading Android AAR..."
# The AAR name is dynamic (llamalib-release.aar usually), but let's assume the user picks the first aar from release or we know the name.
# The previous script was using android-aar, which was the artifact name, but the file inside is llamalib-release.aar.
# GitHub release download needs exact filename.
# We can try to guess or list. But "android-aar" is not the filename.
# Let's assume it is llamalib-release.aar because that is what gradle produces.

curl -L -o llamalib-release.aar "$BASE_URL/llamalib-release.aar" || echo "Failed to download llamalib-release.aar"
if [ -f llamalib-release.aar ]; then
    # Extract AAR to get jniLibs
    unzip -q llamalib-release.aar -d temp_aar
    if [ -d "temp_aar/jni" ]; then
        cp -r temp_aar/jni/* android/llamalib/src/main/jniLibs/
        echo "Android libs installed to android/llamalib/src/main/jniLibs/"
    fi
    rm -rf temp_aar llamalib-release.aar
fi

# Linux
echo "Downloading Linux .so..."
curl -L -o linux/prebuilt/libllama_cpp_dart.so "$BASE_URL/libllama_cpp_dart.so" || echo "Failed to download linux lib"

# Windows
echo "Downloading Windows .dll..."
curl -L -o windows/prebuilt/llama_cpp_dart.dll "$BASE_URL/llama_cpp_dart.dll" || echo "Failed to download windows dll"

# macOS/iOS
echo "Downloading Llama.xcframework..."
curl -L -o Llama.xcframework.zip "$BASE_URL/Llama.xcframework.zip" || echo "Failed to download xcframework"
if [ -f Llama.xcframework.zip ]; then
    unzip -q Llama.xcframework.zip
    cp -r Llama.xcframework ios/
    cp -r Llama.xcframework macos/
    rm -rf Llama.xcframework Llama.xcframework.zip
    echo "Llama.xcframework installed to ios/ and macos/"
fi

echo "Done."
