#!/bin/sh
# Stands in for a build: every names/use-*.sh must call only functions names/lib.sh defines.
set -e
. ./names/lib.sh
for f in names/use-*.sh; do . "./$f"; done
