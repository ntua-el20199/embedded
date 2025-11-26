proc start_step { step } {
  set stopFile ".stop.rst"
  if {[file isfile .stop.rst]} {
    puts ""
    puts "*** Halting run - EA reset detected ***"
    puts ""
    puts ""
    return -code error
  }
  set beginFile ".$step.begin.rst"
  set platform "$::tcl_platform(platform)"
  set user "$::tcl_platform(user)"
  set pid [pid]
  set host ""
  if { [string equal $platform unix] } {
    if { [info exist ::env(HOSTNAME)] } {
      set host $::env(HOSTNAME)
    }
  } else {
    if { [info exist ::env(COMPUTERNAME)] } {
      set host $::env(COMPUTERNAME)
    }
  }
  set ch [open $beginFile w]
  puts $ch "<?xml version=\"1.0\"?>"
  puts $ch "<ProcessHandle Version=\"1\" Minor=\"0\">"
  puts $ch "    <Process Command=\".planAhead.\" Owner=\"$user\" Host=\"$host\" Pid=\"$pid\">"
  puts $ch "    </Process>"
  puts $ch "</ProcessHandle>"
  close $ch
}

proc end_step { step } {
  set endFile ".$step.end.rst"
  set ch [open $endFile w]
  close $ch
}

proc step_failed { step } {
  set endFile ".$step.error.rst"
  set ch [open $endFile w]
  close $ch
}

set_msg_config -id {HDL 9-1061} -limit 100000
set_msg_config -id {HDL 9-1654} -limit 100000
set_msg_config  -ruleid {1}  -id {[Pfi 67-13]}  -new_severity {INFO} 

start_step init_design
set ACTIVE_STEP init_design
set rc [catch {
  create_msg_db init_design.pb
  set_property design_mode GateLvl [current_fileset]
  set_param project.singleFileAddWarning.threshold 0
  set_property webtalk.parent_dir /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.cache/wt [current_project]
  set_property parent.project_path /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.xpr [current_project]
  set_property ip_repo_paths {
  /home/harris/workspace/knn/Debug/_sds/iprepo/repo
  /opt/Xilinx/SDx/2016.4/data/ip/xilinx
  /opt/Xilinx/SDx/2016.4/data/cache/xilinx
} [current_project]
  set_property ip_output_repo /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.cache/ip [current_project]
  set_property ip_cache_permissions {read write} [current_project]
  set_property XPM_LIBRARIES {XPM_CDC XPM_FIFO XPM_MEMORY} [current_project]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.runs/synth_1/zybo_wrapper.dcp
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_ps7_0/zybo_ps7_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_ps7_0/zybo_ps7_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_0_0/zybo_proc_sys_reset_0_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_0_0/zybo_proc_sys_reset_0_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_1_0/zybo_proc_sys_reset_1_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_1_0/zybo_proc_sys_reset_1_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_2_0/zybo_proc_sys_reset_2_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_2_0/zybo_proc_sys_reset_2_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_3_0/zybo_proc_sys_reset_3_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_3_0/zybo_proc_sys_reset_3_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_xlconcat_0/zybo_xlconcat_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_xlconcat_0/zybo_xlconcat_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_dm_0_0/zybo_dm_0_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_dm_0_0/zybo_dm_0_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_dm_1_0/zybo_dm_1_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_dm_1_0/zybo_dm_1_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_calcDistancesHW_1_0/zybo_calcDistancesHW_1_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_calcDistancesHW_1_0/zybo_calcDistancesHW_1_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_calcDistancesHW_1_if_0/zybo_calcDistancesHW_1_if_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_calcDistancesHW_1_if_0/zybo_calcDistancesHW_1_if_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_xbar_0/zybo_xbar_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_xbar_0/zybo_xbar_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_xbar_1/zybo_xbar_1.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_xbar_1/zybo_xbar_1.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_ps7_irq_const_0/zybo_ps7_irq_const_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_ps7_irq_const_0/zybo_ps7_irq_const_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_acp_axcache_0xE_0/zybo_acp_axcache_0xE_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_acp_axcache_0xE_0/zybo_acp_axcache_0xE_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_s00_regslice_0/zybo_s00_regslice_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_s00_regslice_0/zybo_s00_regslice_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_s00_data_fifo_0/zybo_s00_data_fifo_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_s00_data_fifo_0/zybo_s00_data_fifo_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_m00_regslice_0/zybo_m00_regslice_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_m00_regslice_0/zybo_m00_regslice_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_m01_regslice_0/zybo_m01_regslice_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_m01_regslice_0/zybo_m01_regslice_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_m02_regslice_0/zybo_m02_regslice_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_m02_regslice_0/zybo_m02_regslice_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_s00_regslice_1/zybo_s00_regslice_1.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_s00_regslice_1/zybo_s00_regslice_1.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_s00_data_fifo_1/zybo_s00_data_fifo_1.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_s00_data_fifo_1/zybo_s00_data_fifo_1.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_s01_regslice_0/zybo_s01_regslice_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_s01_regslice_0/zybo_s01_regslice_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_s01_data_fifo_0/zybo_s01_data_fifo_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_s01_data_fifo_0/zybo_s01_data_fifo_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_m00_data_fifo_0/zybo_m00_data_fifo_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_m00_data_fifo_0/zybo_m00_data_fifo_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_m00_regslice_1/zybo_m00_regslice_1.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_m00_regslice_1/zybo_m00_regslice_1.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_auto_pc_0/zybo_auto_pc_0.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_auto_pc_0/zybo_auto_pc_0.dcp]
  add_files -quiet /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_auto_pc_1/zybo_auto_pc_1.dcp
  set_property netlist_only true [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_auto_pc_1/zybo_auto_pc_1.dcp]
  read_xdc -ref zybo_ps7_0 -cells inst /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_ps7_0/zybo_ps7_0.xdc
  set_property processing_order EARLY [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_ps7_0/zybo_ps7_0.xdc]
  read_xdc -prop_thru_buffers -ref zybo_proc_sys_reset_0_0 -cells U0 /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_0_0/zybo_proc_sys_reset_0_0_board.xdc
  set_property processing_order EARLY [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_0_0/zybo_proc_sys_reset_0_0_board.xdc]
  read_xdc -ref zybo_proc_sys_reset_0_0 -cells U0 /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_0_0/zybo_proc_sys_reset_0_0.xdc
  set_property processing_order EARLY [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_0_0/zybo_proc_sys_reset_0_0.xdc]
  read_xdc -prop_thru_buffers -ref zybo_proc_sys_reset_1_0 -cells U0 /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_1_0/zybo_proc_sys_reset_1_0_board.xdc
  set_property processing_order EARLY [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_1_0/zybo_proc_sys_reset_1_0_board.xdc]
  read_xdc -ref zybo_proc_sys_reset_1_0 -cells U0 /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_1_0/zybo_proc_sys_reset_1_0.xdc
  set_property processing_order EARLY [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_1_0/zybo_proc_sys_reset_1_0.xdc]
  read_xdc -prop_thru_buffers -ref zybo_proc_sys_reset_2_0 -cells U0 /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_2_0/zybo_proc_sys_reset_2_0_board.xdc
  set_property processing_order EARLY [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_2_0/zybo_proc_sys_reset_2_0_board.xdc]
  read_xdc -ref zybo_proc_sys_reset_2_0 -cells U0 /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_2_0/zybo_proc_sys_reset_2_0.xdc
  set_property processing_order EARLY [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_2_0/zybo_proc_sys_reset_2_0.xdc]
  read_xdc -prop_thru_buffers -ref zybo_proc_sys_reset_3_0 -cells U0 /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_3_0/zybo_proc_sys_reset_3_0_board.xdc
  set_property processing_order EARLY [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_3_0/zybo_proc_sys_reset_3_0_board.xdc]
  read_xdc -ref zybo_proc_sys_reset_3_0 -cells U0 /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_3_0/zybo_proc_sys_reset_3_0.xdc
  set_property processing_order EARLY [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_proc_sys_reset_3_0/zybo_proc_sys_reset_3_0.xdc]
  read_xdc -ref zybo_dm_0_0 -cells U0 /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_dm_0_0/zybo_dm_0_0.xdc
  set_property processing_order EARLY [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_dm_0_0/zybo_dm_0_0.xdc]
  read_xdc -ref zybo_dm_1_0 -cells U0 /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_dm_1_0/zybo_dm_1_0.xdc
  set_property processing_order EARLY [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_dm_1_0/zybo_dm_1_0.xdc]
  read_xdc -ref zybo_dm_0_0 -cells U0 /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_dm_0_0/zybo_dm_0_0_clocks.xdc
  set_property processing_order LATE [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_dm_0_0/zybo_dm_0_0_clocks.xdc]
  read_xdc -ref zybo_dm_1_0 -cells U0 /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_dm_1_0/zybo_dm_1_0_clocks.xdc
  set_property processing_order LATE [get_files /home/harris/workspace/knn/Debug/_sds/p0/ipi/zybo.srcs/sources_1/bd/zybo/ip/zybo_dm_1_0/zybo_dm_1_0_clocks.xdc]
  link_design -top zybo_wrapper -part xc7z010clg400-2
  write_hwdef -file zybo_wrapper.hwdef
  close_msg_db -file init_design.pb
} RESULT]
if {$rc} {
  step_failed init_design
  return -code error $RESULT
} else {
  end_step init_design
  unset ACTIVE_STEP 
}

start_step opt_design
set ACTIVE_STEP opt_design
set rc [catch {
  create_msg_db opt_design.pb
  opt_design 
  write_checkpoint -force zybo_wrapper_opt.dcp
  catch { report_drc -file zybo_wrapper_drc_opted.rpt }
  close_msg_db -file opt_design.pb
} RESULT]
if {$rc} {
  step_failed opt_design
  return -code error $RESULT
} else {
  end_step opt_design
  unset ACTIVE_STEP 
}

start_step place_design
set ACTIVE_STEP place_design
set rc [catch {
  create_msg_db place_design.pb
  implement_debug_core 
  place_design 
  write_checkpoint -force zybo_wrapper_placed.dcp
  catch { report_io -file zybo_wrapper_io_placed.rpt }
  catch { report_utilization -file zybo_wrapper_utilization_placed.rpt -pb zybo_wrapper_utilization_placed.pb }
  catch { report_control_sets -verbose -file zybo_wrapper_control_sets_placed.rpt }
  close_msg_db -file place_design.pb
} RESULT]
if {$rc} {
  step_failed place_design
  return -code error $RESULT
} else {
  end_step place_design
  unset ACTIVE_STEP 
}

start_step route_design
set ACTIVE_STEP route_design
set rc [catch {
  create_msg_db route_design.pb
  route_design 
  write_checkpoint -force zybo_wrapper_routed.dcp
  catch { report_drc -file zybo_wrapper_drc_routed.rpt -pb zybo_wrapper_drc_routed.pb -rpx zybo_wrapper_drc_routed.rpx }
  catch { report_methodology -file zybo_wrapper_methodology_drc_routed.rpt -rpx zybo_wrapper_methodology_drc_routed.rpx }
  catch { report_timing_summary -warn_on_violation -max_paths 10 -file zybo_wrapper_timing_summary_routed.rpt -rpx zybo_wrapper_timing_summary_routed.rpx }
  catch { report_power -file zybo_wrapper_power_routed.rpt -pb zybo_wrapper_power_summary_routed.pb -rpx zybo_wrapper_power_routed.rpx }
  catch { report_route_status -file zybo_wrapper_route_status.rpt -pb zybo_wrapper_route_status.pb }
  catch { report_clock_utilization -file zybo_wrapper_clock_utilization_routed.rpt }
  close_msg_db -file route_design.pb
} RESULT]
if {$rc} {
  write_checkpoint -force zybo_wrapper_routed_error.dcp
  step_failed route_design
  return -code error $RESULT
} else {
  end_step route_design
  unset ACTIVE_STEP 
}

start_step write_bitstream
set ACTIVE_STEP write_bitstream
set rc [catch {
  create_msg_db write_bitstream.pb
  set_property XPM_LIBRARIES {XPM_CDC XPM_FIFO XPM_MEMORY} [current_project]
  catch { write_mem_info -force zybo_wrapper.mmi }
  write_bitstream -force -no_partial_bitfile zybo_wrapper.bit 
  catch { write_sysdef -hwdef zybo_wrapper.hwdef -bitfile zybo_wrapper.bit -meminfo zybo_wrapper.mmi -file zybo_wrapper.sysdef }
  catch {write_debug_probes -quiet -force debug_nets}
  close_msg_db -file write_bitstream.pb
} RESULT]
if {$rc} {
  step_failed write_bitstream
  return -code error $RESULT
} else {
  end_step write_bitstream
  unset ACTIVE_STEP 
}

