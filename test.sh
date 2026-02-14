#!/bin/bash

# Create a test file
echo "This is a test file for zstd compression" > test.txt

# Compress the file using Bazel-built zstd
./bazel-bin/programs/zstd test.txt -o test.txt.zst

# Decompress the file
./bazel-bin/programs/zstd -d test.txt.zst -o test.txt.decompressed

# Verify the decompressed file matches the original
if diff test.txt test.txt.decompressed; then
    echo "SUCCESS: Compression and decompression worked correctly!"
    rm test.txt.zst test.txt.decompressed
else
    echo "FAILURE: Files don't match after decompression"
    exit 1
fi

# Clean up
rm test.txt
