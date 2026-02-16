load("@rules_cc//cc:defs.bzl", "cc_library", "cc_proto_library")

cc_library(
    name = "zstd",
    hdrs = ["zstd.h"],
    visibility = ["//visibility:public"],
    deps = [
        ":common",
        ":compress",
        ":decompress",
        ":deprecated",
    ],
)

cc_library(
    name = "entropy",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "common/fse.h",
        "common/huf.h",
    ]) + [
        "compress/hist.h",
        "compress/clevels.h",
    ],
    srcs = [
        "common/entropy_common.c",
        "common/fse_decompress.c",
        "compress/fse_compress.c",
        "compress/huf_compress.c",
        "decompress/huf_decompress.c",
        "decompress/huf_decompress_amd64.S",
    ],
    copts = ["-I.", "-Icommon", "-Icompress", "-Idecompress"],
    includes = ["common", "compress", "decompress"],
    deps = [
        ":debug",
        ":bitstream",
        ":compiler",
        ":errors",
        ":mem",
        ":zstd_common",
    ],
)

cc_library(
    name = "decompress",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "decompress/*.h",
    ]),
    srcs = glob(["decompress/zstd*.c"]),
    copts = ["-I.", "-Idecompress", "-Icommon", "-Icompress", "-IdictBuilder"],
    includes = ["decompress"],
    deps = [
        ":common",
        ":legacy",
        ":common_headers",
    ],
)

cc_library(
    name = "deprecated",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "deprecated/*.h",
    ]),
    srcs = glob(["deprecated/*.c"]),
    include_prefix = "lib",
    copts = ["-I.", "-Ideprecated", "-Icommon"],
    deps = [":common"],
)

cc_library(
    name = "legacy",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "legacy/*.h",
    ]),
    srcs = glob(["legacy/*.c"]),
    include_prefix = "lib",
    copts = [
        "-DZSTD_LEGACY_SUPPORT=0",
        "-I.",
        "-Ilegacy",
        "-Icommon",
    ],
    deps = [":common", ":errors"],
)

cc_library(
    name = "zdict",
    visibility = ["//visibility:public"],
    hdrs = ["zdict.h"] + glob([
        "dictBuilder/*.h",
    ]) + glob([
        "compress/zstd*.h",
    ]),
    srcs = [
        "dictBuilder/cover.c",
        "dictBuilder/fastcover.c",
        "dictBuilder/zdict.c",
        "dictBuilder/divsufsort.c",
    ],
    copts = ["-I.", "-IdictBuilder", "-Icompress"],
    includes = ["dictBuilder", "compress"],
    deps = [":common"],
)

cc_library(
    name = "compiler",
    visibility = ["//visibility:public"],
    hdrs = [
        "common/compiler.h",
        "common/portability_macros.h",
        "common/platform.h",
    ],
    include_prefix = "lib",
)

cc_library(
    name = "cpu",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "common/cpu.h",
    ]),
)
cc_library(
    name = "compress",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "compress/zstd*.h",
        "compress/hist.h",
        "compress/clevels.h",
    ]),
    srcs = glob(["compress/zstd*.c", "compress/hist.c"]),
    include_prefix = "lib",
    copts = ["-I.", "-Icompress", "-Icommon"],
    deps = [":errors", ":pool", ":common_headers"],
)

cc_library(
    name = "entropy2",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "common/fse.h",
        "common/huf.h",
    ]),
    srcs = [
        "common/entropy_common.c",
        "common/fse_decompress.c",
        "compress/fse_compress.c",
        "compress/huf_compress.c",
        "decompress/huf_decompress.c",
    ],
    include_prefix = "lib",
    copts = ["-I.", "-Icommon", "-Icompress", "-Idecompress"],
    deps = [
        ":debug",
        ":bitstream",
        ":compiler",
        ":errors",
        ":mem",
        ":common_headers",
        ":compress",
    ],
)

cc_library(
    name = "mem",
    visibility = ["//visibility:public"],
    hdrs = [
        "common/mem.h",
    ],
    include_prefix = "lib",
)

cc_library(
    name = "pool",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "common/pool.h",
    ]),
    srcs = ["common/pool.c"],
    include_prefix = "lib",
    copts = ["-I.", "-Icommon"],
    deps = [
        ":threading",
        ":zstd_common",
    ],
)

cc_library(
    name = "threading",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "common/threading.h",
    ]),
    srcs = ["common/threading.c"],
    include_prefix = "lib",
    copts = [
        "-DZSTD_MULTITHREAD",
        "-I.",
        "-Icommon",
    ],
    linkopts = [
        "-pthread",
    ],
    deps = [":debug"],
)

cc_library(
    name = "xxhash",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "common/xxhash.h",
    ]),
    srcs = ["common/xxhash.c"],
    include_prefix = "lib",
    copts = [
        "-DXXH_NAMESPACE=ZSTD_",
        "-I.",
        "-Icommon",
    ],
)

cc_library(
    name = "bitstream",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "common/bits.h",
        "common/bitstream.h",
    ]),
    include_prefix = "lib",
)

cc_library(
    name = "zstd_deps",
    visibility = ["//visibility:public"],
    hdrs = ["common/zstd_deps.h"],
    include_prefix = "lib",
)

cc_library(
    name = "zstd_common",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "zstd.h",
        "common/zstd_internal.h",
        "common/allocations.h",
        "common/zstd_trace.h",
    ]),
    srcs = ["common/zstd_common.c"],
    include_prefix = "lib",
    copts = ["-I.", "-Icommon", "-Icompress", "-Idecompress"],
    includes = ["common"],
    deps = [
        ":compiler",
        ":mem",
        ":errors",
        ":zstd_deps",
        ":cpu",
        ":common_headers",
    ],
)

cc_library(
    name = "errors",
    visibility = ["//visibility:public"],
    hdrs = ["zstd_errors.h", "common/error_private.h"],
    srcs = ["common/error_private.c"],
    include_prefix = "lib",
    copts = ["-I.", "-Icommon"],
    deps = [":compiler", ":debug", ":zstd_deps"],
)

cc_library(
    name = "debug",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "common/debug.h",
    ]),
    srcs = ["common/debug.c"],
    include_prefix = "lib",
    copts = ["-I."],
    deps = [":compiler"],
)

cc_library(
    name = "common_headers",
    visibility = ["//visibility:public"],
    hdrs = glob([
        "common/*.h",
    ]),
    include_prefix = "lib",
)

cc_library(
    name = "common",
    deps = [
        ":debug",
        ":compiler",
        ":cpu",
        ":errors",
        ":mem",
        ":pool",
        ":threading",
        ":xxhash",
        ":zstd_common",
    ],
)
