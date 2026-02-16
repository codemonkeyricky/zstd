#!/bin/bash
set -e

echo "Building zstd with Bazel..."
bazel build //programs:zstd

ZSTD_BIN="bazel-bin/programs/zstd"

echo "Testing compression and decompression..."

# Create a test file with some content
echo "This is a test file for zstd compression." > test_input.txt

# Compress the file
echo "Compressing test_input.txt..."
$ZSTD_BIN test_input.txt -o test_input.txt.zst

# Check if compressed file exists
if [ ! -f "test_input.txt.zst" ]; then
    echo "ERROR: Compressed file was not created!"
    exit 1
fi

echo "Compressed file size: $(wc -c < test_input.txt.zst) bytes"
echo "Original file size: $(wc -c < test_input.txt) bytes"

# Decompress the file
echo "Decompressing test_input.txt.zst..."
$ZSTD_BIN -d test_input.txt.zst -o test_output.txt

# Check if decompressed file exists
if [ ! -f "test_output.txt" ]; then
    echo "ERROR: Decompressed file was not created!"
    exit 1
fi

# Verify the content matches
echo "Verifying decompressed content..."
if diff test_input.txt test_output.txt > /dev/null; then
    echo "SUCCESS: Decompressed content matches original!"
else
    echo "ERROR: Decompressed content does not match original!"
    exit 1
fi

# Clean up
rm -f test_input.txt test_input.txt.zst test_output.txt

echo "All tests passed!"
