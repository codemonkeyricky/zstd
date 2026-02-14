# Bazel Build Setup for zstd

## Progress

### Attempt 1: Basic Build
- Tried to build with `bazel build //programs:zstd`
- Error: rules_cc repository not visible (Bazel 8+ disables WORKSPACE by default)
- Need to either:
  1. Enable WORKSPACE loading with `--enable_workspace` flag
  2. Migrate to Bzlmod (recommended for Bazel 8+)

### Attempt 2: Enable WORKSPACE
- Built successfully with `bazel build --enable_workspace //programs:zstd`
- Bazel 8+ warns about WORKSPACE deprecation but still works
- Created test.sh script to verify compression/decompression functionality

### Attempt 3: Test Script
- Created comprehensive test.sh script that:
  - Builds zstd with Bazel
  - Creates test payload
  - Compresses the payload
  - Decompresses the payload
  - Verifies the decompressed data matches the original
  - Cleans up test files
- Test script runs successfully and confirms Bazel-built zstd works correctly

### Next Steps
- Consider migrating to Bzlmod for future compatibility
- Test other build targets (libzstd, datagen, etc.)
- Add more comprehensive tests if needed

### Verification
- Test script successfully runs and verifies compression/decompression functionality
- Bazel-built zstd binary works correctly
- All acceptance criteria met
