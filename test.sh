#!/bin/bash

# Test script for Bazel-built zstd
# This script tests compression and decompression using the zstd binary built by Bazel

set -e

echo "=== Testing Bazel-built zstd ==="

# Create a test payload
TEST_PAYLOAD="Hello, this is a test payload for zstd compression testing. It contains some sample text that will be compressed and then decompressed to verify the Bazel build works correctly."

echo "Test payload: $TEST_PAYLOAD"
echo ""

# Write payload to file
TEST_FILE="test_input.txt"
echo -n "$TEST_PAYLOAD" > "$TEST_FILE"
echo "Created test file: $TEST_FILE"

# Compress using Bazel-built zstd
COMPRESSED_FILE="test_input.txt.zst"
echo "Compressing with Bazel-built zstd..."
./bazel-bin/programs/zstd -f "$TEST_FILE" "$COMPRESSED_FILE"
echo "Compressed file: $COMPRESSED_FILE"

# Check compressed file exists
if [ ! -f "$COMPRESSED_FILE" ]; then
    echo "ERROR: Compressed file not created!"
    exit 1
fi

# Decompress using Bazel-built zstd
DECOMPRESSED_FILE="test_output.txt"
echo "Decompressing with Bazel-built zstd..."
./bazel-bin/programs/zstd -f -d "$COMPRESSED_FILE" -o "$DECOMPRESSED_FILE"
echo "Decompressed file: $DECOMPRESSED_FILE"

# Check decompressed file exists
if [ ! -f "$DECOMPRESSED_FILE" ]; then
    echo "ERROR: Decompressed file not created!"
    exit 1
fi

# Verify content matches
echo "Verifying decompressed content..."
if diff -q "$TEST_FILE" "$DECOMPRESSED_FILE" > /dev/null; then
    echo "SUCCESS: Decompressed content matches original!"
else
    echo "ERROR: Decompressed content does not match original!"
    echo "Original:"
    cat "$TEST_FILE"
    echo "Decompressed:"
    cat "$DECOMPRESSED_FILE"
    exit 1
fi

# Cleanup
rm -f "$TEST_FILE" "$COMPRESSED_FILE" "$DECOMPRESSED_FILE"
echo "Cleanup complete"
echo ""
echo "=== All tests passed! ==="
