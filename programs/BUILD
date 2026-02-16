load("@rules_cc//cc:defs.bzl", "cc_binary", "cc_library")

cc_binary(
    name = "zstd",
    srcs = [
        "zstdcli.c",
        "zstdcli_trace.c",
        "fileio.c",
        "fileio_asyncio.c",
        "dibio.c",
        "benchfn.c",
        "benchzstd.c",
        "timefn.c",
        "util.c",
        "lorem.c",
        "lorem.h",
    ],
    deps = [
        ":datagen",
        ":util",
        "//lib:zstd",
        "//lib:zdict",
        "//lib:mem",
        "//lib:xxhash",
        "//lib:entropy",
    ],
    copts = [
        "-DZSTD_GZCOMPRESS",
        "-DZSTD_GZDECOMPRESS",
        "-DZSTD_LZMACOMPRESS",
        "-DZSTD_LZMADECOMPRES",
        "-DZSTD_LZ4COMPRESS",
        "-DZSTD_LZ4DECOMPRES",
    ],
    linkopts = [
        "-lz",
        "-llzma",
        "-llz4",
    ],
)

cc_library(
    name = "datagen",
    visibility = ["//visibility:public"],
    hdrs = ["datagen.h", "platform.h", "benchfn.h", "benchzstd.h", "timefn.h"],
    srcs = ["datagen.c"],
    include_prefix = "programs",
    deps = ["//lib:mem", "//lib:compiler", "//lib:debug", "//lib:zstd_common"],
)

cc_library(
    name = "util",
    visibility = ["//visibility:public"],
    hdrs = ["util.h", "platform.h", "fileio_asyncio.h", "fileio_common.h", "fileio_types.h", "zstdcli_trace.h", "fileio.h", "dibio.h"],
    include_prefix = "programs",
    deps = ["//lib:mem"],
)
