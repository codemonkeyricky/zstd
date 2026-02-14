load("@rules_cc//cc:defs.bzl", "cc_library")

load("@rules_cc//cc:defs.bzl", "cc_library")

# libzstd - the core compression library
cc_library(
    name = "libzstd",
    srcs = glob([
        "lib/**/*.c",
        "lib/**/*.S",
    ]),
    hdrs = glob([
        "lib/**/*.h",
    ]),
    includes = ["lib"],
    visibility = ["//visibility:public"],
)
