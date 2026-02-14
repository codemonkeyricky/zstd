#!/bin/bash
set -e

if [ -z "$1" ]; then
  echo "Usage: $0 <iterations>"
  exit 1
fi

for ((i=1; i<=$1; i++)); do
  bun --cwd ~/dev/opencode dev run '''
Requirement: 
Enable bazel to build zstd

Acceptance Criteria:
- Create test.sh script that compress and decompress a simple payload using bazel built zstd
- Run test.sh and confirm bazel built zstd works as expected

Make sure to: 
1. git commit freqeuntly to snapshot progress
2. Use progress.md between commits to track experiments, intermediary progress, etc
3. Keep progress.md tidy and up-to-date to minimize context pollution.

A run may terminate at any time; In a new run, you can use git history,
progress.md and uncommited changes to orient youself in a new run. Since
progress.md records failed experiments, new session can try other
experiments instead of starting from scratch. 
'''
done
