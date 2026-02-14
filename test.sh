#!/bin/bash

# Test script for Bazel-built zstd
# This script tests compression and decompression of a simple payload

set -e

echo "=== Testing Bazel-built zstd ==="

# Clean up any existing test files from previous runs
rm -f test_payload.txt test_payload.txt.zst test_payload_decompressed.txt

# Build zstd using Bazel
echo "Building zstd with Bazel..."
bazel build --enable_workspace //programs:zstd

# Get the built zstd binary
ZSTD_BIN="bazel-bin/programs/zstd"

# Create a test payload
TEST_FILE="test_payload.txt"
COMPRESSED_FILE="test_payload.txt.zst"
DECOMPRESSED_FILE="test_payload_decompressed.txt"

echo "Creating test payload..."
echo "This is a test payload for zstd compression and decompression." > "$TEST_FILE"
echo "It contains multiple lines of text to test the compression algorithm." >> "$TEST_FILE"
echo "Line 1: Hello World" >> "$TEST_FILE"
echo "Line 2: Testing zstd compression" >> "$TEST_FILE"
echo "Line 3: Compress and decompress cycle" >> "$TEST_FILE"

# Show original file size
echo ""
echo "Original file size:"
ls -lh "$TEST_FILE"

# Compress the file
echo ""
echo "Compressing file..."
"$ZSTD_BIN" "$TEST_FILE" "$COMPRESSED_FILE" -f

# Show compressed file size
echo "Compressed file size:"
ls -lh "$COMPRESSED_FILE"

# Decompress the file
echo ""
echo "Decompressing file..."
"$ZSTD_BIN" -f -d "$COMPRESSED_FILE" -o "$DECOMPRESSED_FILE"

# Show decompressed file size
echo "Decompressed file size:"
ls -lh "$DECOMPRESSED_FILE"

# Verify the decompressed file matches the original
echo ""
echo "Verifying decompressed file matches original..."
if cmp -s "$TEST_FILE" "$DECOMPRESSED_FILE"; then
    echo "✓ SUCCESS: Files match! Compression and decompression work correctly."
else
    echo "✗ FAILURE: Files do not match!"
    exit 1
fi

# Clean up
echo ""
echo "Cleaning up test files..."
rm -f "$TEST_FILE" "$COMPRESSED_FILE" "$DECOMPRESSED_FILE"

echo ""
echo "=== All tests passed! ==="
