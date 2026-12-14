#!/bin/sh
set -eu
cd "$(dirname "$0")"
make -C ../aftercut test
make -s -C ../aftercut demo > ../aftercut/build/trace.csv
diff -u examples/bench.csv ../aftercut/build/trace.csv
make test
make -s report INPUT=../aftercut/build/trace.csv
