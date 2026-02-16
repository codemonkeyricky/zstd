workspace(name = "zstd")

# Load rules_cc
load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")

http_archive(
    name = "rules_cc",
    sha256 = "73785ab8e27c35590837b4b9e0f214227b6f6e7d3c59794ceb437d8615856b8c",
    strip_prefix = "rules_cc-0.0.17",
    urls = ["https://github.com/bazelbuild/rules_cc/releases/download/0.0.17/rules_cc-0.0.17.tar.gz"],
)

# External dependencies
local_repository(
    name = "zlib",
    path = "/usr",
)

local_repository(
    name = "lzma",
    path = "/usr",
)

local_repository(
    name = "lz4",
    path = "/usr",
)

# Or use rules from Bazel Central Registry
# load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
# 
# http_archive(
#     name = "zlib",
#     sha256 = "c3e5e9fdd5004dcb542feda5ee4f0ff0744628baf8ed2dd5d66f8ca1197cb1a1",
#     strip_prefix = "zlib-1.2.13",
#     urls = ["https://zlib.net/zlib-1.2.13.tar.gz"],
# )
# 
# http_archive(
#     name = "lzma",
#     sha256 = "251d211bb73cc4d0f6b44d3267b87b62021269b60596454c561748656f24e03c",
#     strip_prefix = "xz-5.2.6",
#     urls = ["https://github.com/tukaani-project/xz/releases/download/v5.2.6/xz-5.2.6.tar.gz"],
# )
# 
# http_archive(
#     name = "lz4",
#     sha256 = "94b150b2775f9b1b3d1b8e3c0c3ebf9c23e855446856633e521374c7a0c965a8",
#     strip_prefix = "lz4-1.9.4",
#     urls = ["https://github.com/lz4/lz4/archive/v1.9.4.tar.gz"],
# )
