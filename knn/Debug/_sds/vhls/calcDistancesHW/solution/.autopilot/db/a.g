#!/bin/sh
lli=${LLVMINTERP-lli}
exec $lli \
    /home/harris/workspace/knn/Debug/_sds/vhls/calcDistancesHW/solution/.autopilot/db/a.g.bc ${1+"$@"}
