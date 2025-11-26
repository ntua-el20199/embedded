open_project calcDistancesHW
set_top calcDistancesHW
add_files /home/harris/workspace/knn/src/calcDist.cpp -cflags "-I/home/harris/workspace/knn/src -Wall -O0 -g -fmessage-length=0 -D __SDSCC__ -m32 -I /opt/Xilinx/SDx/2016.4/aarch32-linux/include -I/home/harris/workspace/knn/src -D __SDSVHLS__ -I /home/harris/workspace/knn/Debug -w"
open_solution "solution" -reset
set_part { xc7z010clg400-2 }
# synthesis directives
create_clock -period 10.000000
config_rtl -reset_level low
source /home/harris/workspace/knn/Debug/_sds/vhls/calcDistancesHW.tcl
# end synthesis directives
csynth_design
export_design -acc
exit
