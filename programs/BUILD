load("@rules_cc//cc:defs.bzl", "cc_binary", "cc_library")

# zstd CLI tool
cc_library(
    name = "zstd_programs",
    srcs = [
        "zstdcli.c",
        "fileio.c",
        "fileio_asyncio.c",
        "util.c",
        "benchzstd.c",
        "benchfn.c",
        "timefn.c",
        "datagen.c",
        "lorem.c",
        "dibio.c",
        "zstdcli_trace.c",
    ],
    hdrs = glob([
        "*.h",
    ]),
    deps = [
        "//:libzstd",
    ],
)

cc_binary(
    name = "zstd",
    srcs = [],
    deps = [
        ":zstd_programs",
    ],
)

# datagen utility
cc_binary(
    name = "datagen",
    srcs = ["datagen.c"],
    deps = ["//:libzstd"],
)
