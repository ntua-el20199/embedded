; ModuleID = '/home/harris/workspace/knn/Debug/_sds/vhls/calcDistancesHW/solution/.autopilot/db/a.o.2.bc'
target datalayout = "e-p:32:32:32-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:32:64-f32:32:32-f64:32:64-v64:64:64-v128:128:128-a0:0:64-f80:32:32-n8:16:32-S128"
target triple = "i386-unknown-linux-gnu"

@calcDistancesHW.str = internal unnamed_addr constant [16 x i8] c"calcDistancesHW\00" ; [#uses=1 type=[16 x i8]*]
@.str9 = private unnamed_addr constant [12 x i8] c"WRITE_DISTS\00", align 1 ; [#uses=3 type=[12 x i8]*]
@.str7 = private unnamed_addr constant [14 x i8] c"COMPUTE_DISTS\00", align 1 ; [#uses=3 type=[14 x i8]*]
@.str6 = private unnamed_addr constant [15 x i8] c"LOAD_MOVIE_TMP\00", align 1 ; [#uses=3 type=[15 x i8]*]
@.str4 = private unnamed_addr constant [17 x i8] c"LOAD_DATA_HW_TMP\00", align 1 ; [#uses=3 type=[17 x i8]*]
@.str1 = private unnamed_addr constant [8 x i8] c"ap_fifo\00", align 1 ; [#uses=2 type=[8 x i8]*]
@.str = private unnamed_addr constant [1 x i8] zeroinitializer, align 1 ; [#uses=17 type=[1 x i8]*]

; [#uses=1]
declare float @llvm.sqrt.f32(float) nounwind readonly

; [#uses=38]
declare void @llvm.dbg.value(metadata, i64, metadata) nounwind readnone

; [#uses=5]
declare void @llvm.dbg.declare(metadata, metadata) nounwind readnone

; [#uses=0]
define void @calcDistancesHW(float* %data_hw, float* %dists_hw) nounwind {
  call void (...)* @_ssdm_op_SpecBitsMap(float* %data_hw) nounwind, !map !25
  call void (...)* @_ssdm_op_SpecBitsMap(float* %dists_hw) nounwind, !map !31
  call void (...)* @_ssdm_op_SpecTopModule([16 x i8]* @calcDistancesHW.str) nounwind
  %"data_hw_tmp[0]" = alloca [1024 x [8 x float]], align 4 ; [#uses=17 type=[1024 x [8 x float]]*]
  %"data_hw_tmp[1]" = alloca [1024 x [8 x float]], align 4 ; [#uses=17 type=[1024 x [8 x float]]*]
  %"data_hw_tmp[2]" = alloca [1024 x [8 x float]], align 4 ; [#uses=17 type=[1024 x [8 x float]]*]
  %"data_hw_tmp[3]" = alloca [1024 x [8 x float]], align 4 ; [#uses=17 type=[1024 x [8 x float]]*]
  %dists_hw_tmp = alloca [1024 x float], align 4  ; [#uses=2 type=[1024 x float]*]
  call void @llvm.dbg.value(metadata !{float* %data_hw}, i64 0, metadata !35), !dbg !36 ; [debug line = 4:29] [debug variable = data_hw]
  call void @llvm.dbg.value(metadata !{float* %dists_hw}, i64 0, metadata !37), !dbg !38 ; [debug line = 4:45] [debug variable = dists_hw]
  call void (...)* @_ssdm_op_SpecLatency(i32 1, i32 65535, [1 x i8]* @.str) nounwind, !dbg !39 ; [debug line = 6:1]
  call void (...)* @_ssdm_op_SpecInterface(float* %data_hw, [8 x i8]* @.str1, i32 0, i32 0, [1 x i8]* @.str, i32 0, i32 0, [1 x i8]* @.str, [1 x i8]* @.str, [1 x i8]* @.str, i32 0, i32 0, i32 0, i32 0, [1 x i8]* @.str, [1 x i8]* @.str) nounwind, !dbg !39 ; [debug line = 6:1]
  call void (...)* @_ssdm_op_SpecInterface(float* %dists_hw, [8 x i8]* @.str1, i32 0, i32 0, [1 x i8]* @.str, i32 0, i32 0, [1 x i8]* @.str, [1 x i8]* @.str, [1 x i8]* @.str, i32 0, i32 0, i32 0, i32 0, [1 x i8]* @.str, [1 x i8]* @.str) nounwind, !dbg !39 ; [debug line = 6:1]
  call void @llvm.dbg.declare(metadata !{[1024 x [8 x float]]* %"data_hw_tmp[0]"}, metadata !41), !dbg !48 ; [debug line = 6:11] [debug variable = data_hw_tmp[0]]
  call void @llvm.dbg.declare(metadata !{[1024 x [8 x float]]* %"data_hw_tmp[1]"}, metadata !49), !dbg !48 ; [debug line = 6:11] [debug variable = data_hw_tmp[1]]
  call void @llvm.dbg.declare(metadata !{[1024 x [8 x float]]* %"data_hw_tmp[2]"}, metadata !50), !dbg !48 ; [debug line = 6:11] [debug variable = data_hw_tmp[2]]
  call void @llvm.dbg.declare(metadata !{[1024 x [8 x float]]* %"data_hw_tmp[3]"}, metadata !51), !dbg !48 ; [debug line = 6:11] [debug variable = data_hw_tmp[3]]
  call void @llvm.dbg.declare(metadata !{[1024 x float]* %dists_hw_tmp}, metadata !52), !dbg !55 ; [debug line = 8:11] [debug variable = dists_hw_tmp]
  br label %1, !dbg !56                           ; [debug line = 15:19]

; <label>:1                                       ; preds = %3, %0
  %i = phi i11 [ 0, %0 ], [ %i.2, %3 ]            ; [#uses=4 type=i11]
  %i.cast5 = zext i11 %i to i32, !dbg !56         ; [#uses=32 type=i32] [debug line = 15:19]
  %i.cast4 = zext i11 %i to i15, !dbg !56         ; [#uses=1 type=i15] [debug line = 15:19]
  %exitcond5 = icmp eq i11 %i, -1024, !dbg !56    ; [#uses=1 type=i1] [debug line = 15:19]
  %2 = call i32 (...)* @_ssdm_op_SpecLoopTripCount(i64 1024, i64 1024, i64 1024) nounwind ; [#uses=0 type=i32]
  br i1 %exitcond5, label %.preheader7.preheader, label %3, !dbg !56 ; [debug line = 15:19]

.preheader7.preheader:                            ; preds = %1
  br label %.preheader7, !dbg !58                 ; [debug line = 24:19]

; <label>:3                                       ; preds = %1
  call void (...)* @_ssdm_op_SpecLoopName([17 x i8]* @.str4) nounwind, !dbg !60 ; [debug line = 15:37]
  %tmp.1 = call i32 (...)* @_ssdm_op_SpecRegionBegin([17 x i8]* @.str4) nounwind, !dbg !60 ; [#uses=1 type=i32] [debug line = 15:37]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, [1 x i8]* @.str) nounwind, !dbg !62 ; [debug line = 16:1]
  %tmp = shl i15 %i.cast4, 5, !dbg !63            ; [#uses=32 type=i15] [debug line = 19:2]
  %tmp.cast = zext i15 %tmp to i32, !dbg !63      ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr = getelementptr inbounds float* %data_hw, i32 %tmp.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load = load float* %data_hw.addr, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[0].addr" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i.cast5, i32 0 ; [#uses=1 type=float*]
  store float %data_hw.load, float* %"data_hw_tmp[0].addr", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3. = or i15 %tmp, 1, !dbg !63              ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3..cast = zext i15 %tmp.3. to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.1 = getelementptr inbounds float* %data_hw, i32 %tmp.3..cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.1 = load float* %data_hw.addr.1, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[1].addr" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i.cast5, i32 0 ; [#uses=1 type=float*]
  store float %data_hw.load.1, float* %"data_hw_tmp[1].addr", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.1 = or i15 %tmp, 2, !dbg !63             ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.1.cast = zext i15 %tmp.3.1 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.2 = getelementptr inbounds float* %data_hw, i32 %tmp.3.1.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.2 = load float* %data_hw.addr.2, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[2].addr" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i.cast5, i32 0 ; [#uses=1 type=float*]
  store float %data_hw.load.2, float* %"data_hw_tmp[2].addr", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.2 = or i15 %tmp, 3, !dbg !63             ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.2.cast = zext i15 %tmp.3.2 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.3 = getelementptr inbounds float* %data_hw, i32 %tmp.3.2.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.3 = load float* %data_hw.addr.3, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[3].addr" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i.cast5, i32 0 ; [#uses=1 type=float*]
  store float %data_hw.load.3, float* %"data_hw_tmp[3].addr", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.3 = or i15 %tmp, 4, !dbg !63             ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.3.cast = zext i15 %tmp.3.3 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.4 = getelementptr inbounds float* %data_hw, i32 %tmp.3.3.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.4 = load float* %data_hw.addr.4, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[0].addr.1" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i.cast5, i32 1 ; [#uses=1 type=float*]
  store float %data_hw.load.4, float* %"data_hw_tmp[0].addr.1", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.4 = or i15 %tmp, 5, !dbg !63             ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.4.cast = zext i15 %tmp.3.4 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.5 = getelementptr inbounds float* %data_hw, i32 %tmp.3.4.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.5 = load float* %data_hw.addr.5, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[1].addr.1" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i.cast5, i32 1 ; [#uses=1 type=float*]
  store float %data_hw.load.5, float* %"data_hw_tmp[1].addr.1", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.5 = or i15 %tmp, 6, !dbg !63             ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.5.cast = zext i15 %tmp.3.5 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.6 = getelementptr inbounds float* %data_hw, i32 %tmp.3.5.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.6 = load float* %data_hw.addr.6, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[2].addr.1" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i.cast5, i32 1 ; [#uses=1 type=float*]
  store float %data_hw.load.6, float* %"data_hw_tmp[2].addr.1", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.6 = or i15 %tmp, 7, !dbg !63             ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.6.cast = zext i15 %tmp.3.6 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.7 = getelementptr inbounds float* %data_hw, i32 %tmp.3.6.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.7 = load float* %data_hw.addr.7, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[3].addr.1" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i.cast5, i32 1 ; [#uses=1 type=float*]
  store float %data_hw.load.7, float* %"data_hw_tmp[3].addr.1", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.7 = or i15 %tmp, 8, !dbg !63             ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.7.cast = zext i15 %tmp.3.7 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.8 = getelementptr inbounds float* %data_hw, i32 %tmp.3.7.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.8 = load float* %data_hw.addr.8, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[0].addr.2" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i.cast5, i32 2 ; [#uses=1 type=float*]
  store float %data_hw.load.8, float* %"data_hw_tmp[0].addr.2", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.8 = or i15 %tmp, 9, !dbg !63             ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.8.cast = zext i15 %tmp.3.8 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.9 = getelementptr inbounds float* %data_hw, i32 %tmp.3.8.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.9 = load float* %data_hw.addr.9, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[1].addr.2" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i.cast5, i32 2 ; [#uses=1 type=float*]
  store float %data_hw.load.9, float* %"data_hw_tmp[1].addr.2", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.9 = or i15 %tmp, 10, !dbg !63            ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.9.cast = zext i15 %tmp.3.9 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.10 = getelementptr inbounds float* %data_hw, i32 %tmp.3.9.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.10 = load float* %data_hw.addr.10, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[2].addr.2" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i.cast5, i32 2 ; [#uses=1 type=float*]
  store float %data_hw.load.10, float* %"data_hw_tmp[2].addr.2", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.10 = or i15 %tmp, 11, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.10.cast = zext i15 %tmp.3.10 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.11 = getelementptr inbounds float* %data_hw, i32 %tmp.3.10.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.11 = load float* %data_hw.addr.11, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[3].addr.2" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i.cast5, i32 2 ; [#uses=1 type=float*]
  store float %data_hw.load.11, float* %"data_hw_tmp[3].addr.2", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.11 = or i15 %tmp, 12, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.11.cast = zext i15 %tmp.3.11 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.12 = getelementptr inbounds float* %data_hw, i32 %tmp.3.11.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.12 = load float* %data_hw.addr.12, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[0].addr.3" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i.cast5, i32 3 ; [#uses=1 type=float*]
  store float %data_hw.load.12, float* %"data_hw_tmp[0].addr.3", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.12 = or i15 %tmp, 13, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.12.cast = zext i15 %tmp.3.12 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.13 = getelementptr inbounds float* %data_hw, i32 %tmp.3.12.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.13 = load float* %data_hw.addr.13, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[1].addr.3" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i.cast5, i32 3 ; [#uses=1 type=float*]
  store float %data_hw.load.13, float* %"data_hw_tmp[1].addr.3", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.13 = or i15 %tmp, 14, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.13.cast = zext i15 %tmp.3.13 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.14 = getelementptr inbounds float* %data_hw, i32 %tmp.3.13.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.14 = load float* %data_hw.addr.14, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[2].addr.3" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i.cast5, i32 3 ; [#uses=1 type=float*]
  store float %data_hw.load.14, float* %"data_hw_tmp[2].addr.3", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.14 = or i15 %tmp, 15, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.14.cast = zext i15 %tmp.3.14 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.15 = getelementptr inbounds float* %data_hw, i32 %tmp.3.14.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.15 = load float* %data_hw.addr.15, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[3].addr.3" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i.cast5, i32 3 ; [#uses=1 type=float*]
  store float %data_hw.load.15, float* %"data_hw_tmp[3].addr.3", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.15 = or i15 %tmp, 16, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.15.cast = zext i15 %tmp.3.15 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.16 = getelementptr inbounds float* %data_hw, i32 %tmp.3.15.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.16 = load float* %data_hw.addr.16, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[0].addr.4" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i.cast5, i32 4 ; [#uses=1 type=float*]
  store float %data_hw.load.16, float* %"data_hw_tmp[0].addr.4", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.16 = or i15 %tmp, 17, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.16.cast = zext i15 %tmp.3.16 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.17 = getelementptr inbounds float* %data_hw, i32 %tmp.3.16.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.17 = load float* %data_hw.addr.17, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[1].addr.4" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i.cast5, i32 4 ; [#uses=1 type=float*]
  store float %data_hw.load.17, float* %"data_hw_tmp[1].addr.4", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.17 = or i15 %tmp, 18, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.17.cast = zext i15 %tmp.3.17 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.18 = getelementptr inbounds float* %data_hw, i32 %tmp.3.17.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.18 = load float* %data_hw.addr.18, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[2].addr.4" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i.cast5, i32 4 ; [#uses=1 type=float*]
  store float %data_hw.load.18, float* %"data_hw_tmp[2].addr.4", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.18 = or i15 %tmp, 19, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.18.cast = zext i15 %tmp.3.18 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.19 = getelementptr inbounds float* %data_hw, i32 %tmp.3.18.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.19 = load float* %data_hw.addr.19, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[3].addr.4" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i.cast5, i32 4 ; [#uses=1 type=float*]
  store float %data_hw.load.19, float* %"data_hw_tmp[3].addr.4", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.19 = or i15 %tmp, 20, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.19.cast = zext i15 %tmp.3.19 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.20 = getelementptr inbounds float* %data_hw, i32 %tmp.3.19.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.20 = load float* %data_hw.addr.20, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[0].addr.5" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i.cast5, i32 5 ; [#uses=1 type=float*]
  store float %data_hw.load.20, float* %"data_hw_tmp[0].addr.5", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.20 = or i15 %tmp, 21, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.20.cast = zext i15 %tmp.3.20 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.21 = getelementptr inbounds float* %data_hw, i32 %tmp.3.20.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.21 = load float* %data_hw.addr.21, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[1].addr.5" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i.cast5, i32 5 ; [#uses=1 type=float*]
  store float %data_hw.load.21, float* %"data_hw_tmp[1].addr.5", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.21 = or i15 %tmp, 22, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.21.cast = zext i15 %tmp.3.21 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.22 = getelementptr inbounds float* %data_hw, i32 %tmp.3.21.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.22 = load float* %data_hw.addr.22, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[2].addr.5" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i.cast5, i32 5 ; [#uses=1 type=float*]
  store float %data_hw.load.22, float* %"data_hw_tmp[2].addr.5", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.22 = or i15 %tmp, 23, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.22.cast = zext i15 %tmp.3.22 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.23 = getelementptr inbounds float* %data_hw, i32 %tmp.3.22.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.23 = load float* %data_hw.addr.23, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[3].addr.5" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i.cast5, i32 5 ; [#uses=1 type=float*]
  store float %data_hw.load.23, float* %"data_hw_tmp[3].addr.5", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.23 = or i15 %tmp, 24, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.23.cast = zext i15 %tmp.3.23 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.24 = getelementptr inbounds float* %data_hw, i32 %tmp.3.23.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.24 = load float* %data_hw.addr.24, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[0].addr.6" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i.cast5, i32 6 ; [#uses=1 type=float*]
  store float %data_hw.load.24, float* %"data_hw_tmp[0].addr.6", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.24 = or i15 %tmp, 25, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.24.cast = zext i15 %tmp.3.24 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.25 = getelementptr inbounds float* %data_hw, i32 %tmp.3.24.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.25 = load float* %data_hw.addr.25, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[1].addr.6" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i.cast5, i32 6 ; [#uses=1 type=float*]
  store float %data_hw.load.25, float* %"data_hw_tmp[1].addr.6", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.25 = or i15 %tmp, 26, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.25.cast = zext i15 %tmp.3.25 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.26 = getelementptr inbounds float* %data_hw, i32 %tmp.3.25.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.26 = load float* %data_hw.addr.26, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[2].addr.6" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i.cast5, i32 6 ; [#uses=1 type=float*]
  store float %data_hw.load.26, float* %"data_hw_tmp[2].addr.6", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.26 = or i15 %tmp, 27, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.26.cast = zext i15 %tmp.3.26 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.27 = getelementptr inbounds float* %data_hw, i32 %tmp.3.26.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.27 = load float* %data_hw.addr.27, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[3].addr.6" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i.cast5, i32 6 ; [#uses=1 type=float*]
  store float %data_hw.load.27, float* %"data_hw_tmp[3].addr.6", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.27 = or i15 %tmp, 28, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.27.cast = zext i15 %tmp.3.27 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.28 = getelementptr inbounds float* %data_hw, i32 %tmp.3.27.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.28 = load float* %data_hw.addr.28, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[0].addr.7" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i.cast5, i32 7 ; [#uses=1 type=float*]
  store float %data_hw.load.28, float* %"data_hw_tmp[0].addr.7", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.28 = or i15 %tmp, 29, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.28.cast = zext i15 %tmp.3.28 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.29 = getelementptr inbounds float* %data_hw, i32 %tmp.3.28.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.29 = load float* %data_hw.addr.29, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[1].addr.7" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i.cast5, i32 7 ; [#uses=1 type=float*]
  store float %data_hw.load.29, float* %"data_hw_tmp[1].addr.7", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.29 = or i15 %tmp, 30, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.29.cast = zext i15 %tmp.3.29 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.30 = getelementptr inbounds float* %data_hw, i32 %tmp.3.29.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.30 = load float* %data_hw.addr.30, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[2].addr.7" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i.cast5, i32 7 ; [#uses=1 type=float*]
  store float %data_hw.load.30, float* %"data_hw_tmp[2].addr.7", align 4, !dbg !63 ; [debug line = 19:2]
  %tmp.3.30 = or i15 %tmp, 31, !dbg !63           ; [#uses=1 type=i15] [debug line = 19:2]
  %tmp.3.30.cast = zext i15 %tmp.3.30 to i32, !dbg !63 ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr.31 = getelementptr inbounds float* %data_hw, i32 %tmp.3.30.cast, !dbg !63 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load.31 = load float* %data_hw.addr.31, align 4, !dbg !63 ; [#uses=1 type=float] [debug line = 19:2]
  %"data_hw_tmp[3].addr.7" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i.cast5, i32 7 ; [#uses=1 type=float*]
  store float %data_hw.load.31, float* %"data_hw_tmp[3].addr.7", align 4, !dbg !63 ; [debug line = 19:2]
  %4 = call i32 (...)* @_ssdm_op_SpecRegionEnd([17 x i8]* @.str4, i32 %tmp.1) nounwind, !dbg !66 ; [#uses=0 type=i32] [debug line = 21:5]
  %i.2 = add i11 %i, 1, !dbg !67                  ; [#uses=1 type=i11] [debug line = 15:31]
  call void @llvm.dbg.value(metadata !{i11 %i.2}, i64 0, metadata !68), !dbg !67 ; [debug line = 15:31] [debug variable = i]
  br label %1, !dbg !67                           ; [debug line = 15:31]

.preheader7:                                      ; preds = %branch0, %.preheader7.preheader
  %movie_tmp.31. = phi float [ %movie_tmp.31.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.30. = phi float [ %movie_tmp.30.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.29. = phi float [ %movie_tmp.29.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.28. = phi float [ %movie_tmp.28.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.27. = phi float [ %movie_tmp.27.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.26. = phi float [ %movie_tmp.26.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.25. = phi float [ %movie_tmp.25.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.24. = phi float [ %movie_tmp.24.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.23. = phi float [ %movie_tmp.23.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.22. = phi float [ %movie_tmp.22.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.21. = phi float [ %movie_tmp.21.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.20. = phi float [ %movie_tmp.20.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.19. = phi float [ %movie_tmp.19.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.18. = phi float [ %movie_tmp.18.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.17. = phi float [ %movie_tmp.17.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.16. = phi float [ %movie_tmp.16.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.15. = phi float [ %movie_tmp.15.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.14. = phi float [ %movie_tmp.14.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.13. = phi float [ %movie_tmp.13.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.12. = phi float [ %movie_tmp.12.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.11. = phi float [ %movie_tmp.11.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.10. = phi float [ %movie_tmp.10.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.9. = phi float [ %movie_tmp.9.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.8. = phi float [ %movie_tmp.8.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.7. = phi float [ %movie_tmp.7.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.6. = phi float [ %movie_tmp.6.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.5. = phi float [ %movie_tmp.5.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.4. = phi float [ %movie_tmp.4.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.3. = phi float [ %movie_tmp.3.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.2. = phi float [ %movie_tmp.2.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.1. = phi float [ %movie_tmp.1.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %movie_tmp.0. = phi float [ %movie_tmp.0.1, %branch0 ], [ undef, %.preheader7.preheader ] ; [#uses=32 type=float]
  %i1 = phi i6 [ %i.1, %branch0 ], [ 0, %.preheader7.preheader ] ; [#uses=5 type=i6]
  %exitcond3 = icmp eq i6 %i1, -32, !dbg !58      ; [#uses=1 type=i1] [debug line = 24:19]
  %5 = call i32 (...)* @_ssdm_op_SpecLoopTripCount(i64 32, i64 32, i64 32) nounwind ; [#uses=0 type=i32]
  br i1 %exitcond3, label %.preheader6.preheader, label %6, !dbg !58 ; [debug line = 24:19]

.preheader6.preheader:                            ; preds = %.preheader7
  %movie_tmp.0..lcssa = phi float [ %movie_tmp.0., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.1..lcssa = phi float [ %movie_tmp.1., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.2..lcssa = phi float [ %movie_tmp.2., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.3..lcssa = phi float [ %movie_tmp.3., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.4..lcssa = phi float [ %movie_tmp.4., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.5..lcssa = phi float [ %movie_tmp.5., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.6..lcssa = phi float [ %movie_tmp.6., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.7..lcssa = phi float [ %movie_tmp.7., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.8..lcssa = phi float [ %movie_tmp.8., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.9..lcssa = phi float [ %movie_tmp.9., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.10..lcssa = phi float [ %movie_tmp.10., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.11..lcssa = phi float [ %movie_tmp.11., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.12..lcssa = phi float [ %movie_tmp.12., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.13..lcssa = phi float [ %movie_tmp.13., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.14..lcssa = phi float [ %movie_tmp.14., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.15..lcssa = phi float [ %movie_tmp.15., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.16..lcssa = phi float [ %movie_tmp.16., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.17..lcssa = phi float [ %movie_tmp.17., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.18..lcssa = phi float [ %movie_tmp.18., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.19..lcssa = phi float [ %movie_tmp.19., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.20..lcssa = phi float [ %movie_tmp.20., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.21..lcssa = phi float [ %movie_tmp.21., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.22..lcssa = phi float [ %movie_tmp.22., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.23..lcssa = phi float [ %movie_tmp.23., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.24..lcssa = phi float [ %movie_tmp.24., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.25..lcssa = phi float [ %movie_tmp.25., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.26..lcssa = phi float [ %movie_tmp.26., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.27..lcssa = phi float [ %movie_tmp.27., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.28..lcssa = phi float [ %movie_tmp.28., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.29..lcssa = phi float [ %movie_tmp.29., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.30..lcssa = phi float [ %movie_tmp.30., %.preheader7 ] ; [#uses=1 type=float]
  %movie_tmp.31..lcssa = phi float [ %movie_tmp.31., %.preheader7 ] ; [#uses=1 type=float]
  br label %.preheader6, !dbg !69                 ; [debug line = 30:19]

; <label>:6                                       ; preds = %.preheader7
  call void (...)* @_ssdm_op_SpecLoopName([15 x i8]* @.str6) nounwind, !dbg !71 ; [debug line = 24:35]
  %tmp.2 = call i32 (...)* @_ssdm_op_SpecRegionBegin([15 x i8]* @.str6) nounwind, !dbg !71 ; [#uses=1 type=i32] [debug line = 24:35]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, [1 x i8]* @.str) nounwind, !dbg !73 ; [debug line = 25:1]
  %arrayNo = trunc i6 %i1 to i2                   ; [#uses=1 type=i2]
  %newIndex = lshr i6 %i1, 2                      ; [#uses=1 type=i6]
  %newIndex.cast = zext i6 %newIndex to i32       ; [#uses=4 type=i32]
  %"data_hw_tmp[0].addr.16" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 0, i32 %newIndex.cast ; [#uses=1 type=float*]
  %"data_hw_tmp[0].load.8" = load float* %"data_hw_tmp[0].addr.16", align 4 ; [#uses=1 type=float]
  %"data_hw_tmp[1].addr.16" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 0, i32 %newIndex.cast ; [#uses=1 type=float*]
  %"data_hw_tmp[1].load.8" = load float* %"data_hw_tmp[1].addr.16", align 4 ; [#uses=1 type=float]
  %"data_hw_tmp[2].addr.16" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 0, i32 %newIndex.cast ; [#uses=1 type=float*]
  %"data_hw_tmp[2].load.8" = load float* %"data_hw_tmp[2].addr.16", align 4 ; [#uses=1 type=float]
  %"data_hw_tmp[3].addr.16" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 0, i32 %newIndex.cast ; [#uses=1 type=float*]
  %"data_hw_tmp[3].load.8" = load float* %"data_hw_tmp[3].addr.16", align 4 ; [#uses=1 type=float]
  %"movie_tmp[0]" = call float @_ssdm_op_Mux.ap_auto.4float.i2(float %"data_hw_tmp[0].load.8", float %"data_hw_tmp[1].load.8", float %"data_hw_tmp[2].load.8", float %"data_hw_tmp[3].load.8", i2 %arrayNo) nounwind ; [#uses=32 type=float]
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !74), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[0]]
  %i1.t = trunc i6 %i1 to i5                      ; [#uses=1 type=i5]
  switch i5 %i1.t, label %branch31 [
    i5 0, label %branch0
    i5 1, label %branch1
    i5 2, label %branch2
    i5 3, label %branch3
    i5 4, label %branch4
    i5 5, label %branch5
    i5 6, label %branch6
    i5 7, label %branch7
    i5 8, label %branch8
    i5 9, label %branch9
    i5 10, label %branch10
    i5 11, label %branch11
    i5 12, label %branch12
    i5 13, label %branch13
    i5 14, label %branch14
    i5 15, label %branch15
    i5 -16, label %branch16
    i5 -15, label %branch17
    i5 -14, label %branch18
    i5 -13, label %branch19
    i5 -12, label %branch20
    i5 -11, label %branch21
    i5 -10, label %branch22
    i5 -9, label %branch23
    i5 -8, label %branch24
    i5 -7, label %branch25
    i5 -6, label %branch26
    i5 -5, label %branch27
    i5 -4, label %branch28
    i5 -3, label %branch29
    i5 -2, label %branch30
  ], !dbg !78                                     ; [debug line = 26:2]

branch0:                                          ; preds = %branch31, %branch30, %branch29, %branch28, %branch27, %branch26, %branch25, %branch24, %branch23, %branch22, %branch21, %branch20, %branch19, %branch18, %branch17, %branch16, %branch15, %branch14, %branch13, %branch12, %branch11, %branch10, %branch9, %branch8, %branch7, %branch6, %branch5, %branch4, %branch3, %branch2, %branch1, %6
  %movie_tmp.31.1 = phi float [ %"movie_tmp[0]", %branch31 ], [ %movie_tmp.31., %branch30 ], [ %movie_tmp.31., %branch29 ], [ %movie_tmp.31., %branch28 ], [ %movie_tmp.31., %branch27 ], [ %movie_tmp.31., %branch26 ], [ %movie_tmp.31., %branch25 ], [ %movie_tmp.31., %branch24 ], [ %movie_tmp.31., %branch23 ], [ %movie_tmp.31., %branch22 ], [ %movie_tmp.31., %branch21 ], [ %movie_tmp.31., %branch20 ], [ %movie_tmp.31., %branch19 ], [ %movie_tmp.31., %branch18 ], [ %movie_tmp.31., %branch17 ], [ %movie_tmp.31., %branch16 ], [ %movie_tmp.31., %branch15 ], [ %movie_tmp.31., %branch14 ], [ %movie_tmp.31., %branch13 ], [ %movie_tmp.31., %branch12 ], [ %movie_tmp.31., %branch11 ], [ %movie_tmp.31., %branch10 ], [ %movie_tmp.31., %branch9 ], [ %movie_tmp.31., %branch8 ], [ %movie_tmp.31., %branch7 ], [ %movie_tmp.31., %branch6 ], [ %movie_tmp.31., %branch5 ], [ %movie_tmp.31., %branch4 ], [ %movie_tmp.31., %branch3 ], [ %movie_tmp.31., %branch2 ], [ %movie_tmp.31., %branch1 ], [ %movie_tmp.31., %6 ] ; [#uses=1 type=float]
  %movie_tmp.30.1 = phi float [ %movie_tmp.30., %branch31 ], [ %"movie_tmp[0]", %branch30 ], [ %movie_tmp.30., %branch29 ], [ %movie_tmp.30., %branch28 ], [ %movie_tmp.30., %branch27 ], [ %movie_tmp.30., %branch26 ], [ %movie_tmp.30., %branch25 ], [ %movie_tmp.30., %branch24 ], [ %movie_tmp.30., %branch23 ], [ %movie_tmp.30., %branch22 ], [ %movie_tmp.30., %branch21 ], [ %movie_tmp.30., %branch20 ], [ %movie_tmp.30., %branch19 ], [ %movie_tmp.30., %branch18 ], [ %movie_tmp.30., %branch17 ], [ %movie_tmp.30., %branch16 ], [ %movie_tmp.30., %branch15 ], [ %movie_tmp.30., %branch14 ], [ %movie_tmp.30., %branch13 ], [ %movie_tmp.30., %branch12 ], [ %movie_tmp.30., %branch11 ], [ %movie_tmp.30., %branch10 ], [ %movie_tmp.30., %branch9 ], [ %movie_tmp.30., %branch8 ], [ %movie_tmp.30., %branch7 ], [ %movie_tmp.30., %branch6 ], [ %movie_tmp.30., %branch5 ], [ %movie_tmp.30., %branch4 ], [ %movie_tmp.30., %branch3 ], [ %movie_tmp.30., %branch2 ], [ %movie_tmp.30., %branch1 ], [ %movie_tmp.30., %6 ] ; [#uses=1 type=float]
  %movie_tmp.29.1 = phi float [ %movie_tmp.29., %branch31 ], [ %movie_tmp.29., %branch30 ], [ %"movie_tmp[0]", %branch29 ], [ %movie_tmp.29., %branch28 ], [ %movie_tmp.29., %branch27 ], [ %movie_tmp.29., %branch26 ], [ %movie_tmp.29., %branch25 ], [ %movie_tmp.29., %branch24 ], [ %movie_tmp.29., %branch23 ], [ %movie_tmp.29., %branch22 ], [ %movie_tmp.29., %branch21 ], [ %movie_tmp.29., %branch20 ], [ %movie_tmp.29., %branch19 ], [ %movie_tmp.29., %branch18 ], [ %movie_tmp.29., %branch17 ], [ %movie_tmp.29., %branch16 ], [ %movie_tmp.29., %branch15 ], [ %movie_tmp.29., %branch14 ], [ %movie_tmp.29., %branch13 ], [ %movie_tmp.29., %branch12 ], [ %movie_tmp.29., %branch11 ], [ %movie_tmp.29., %branch10 ], [ %movie_tmp.29., %branch9 ], [ %movie_tmp.29., %branch8 ], [ %movie_tmp.29., %branch7 ], [ %movie_tmp.29., %branch6 ], [ %movie_tmp.29., %branch5 ], [ %movie_tmp.29., %branch4 ], [ %movie_tmp.29., %branch3 ], [ %movie_tmp.29., %branch2 ], [ %movie_tmp.29., %branch1 ], [ %movie_tmp.29., %6 ] ; [#uses=1 type=float]
  %movie_tmp.28.1 = phi float [ %movie_tmp.28., %branch31 ], [ %movie_tmp.28., %branch30 ], [ %movie_tmp.28., %branch29 ], [ %"movie_tmp[0]", %branch28 ], [ %movie_tmp.28., %branch27 ], [ %movie_tmp.28., %branch26 ], [ %movie_tmp.28., %branch25 ], [ %movie_tmp.28., %branch24 ], [ %movie_tmp.28., %branch23 ], [ %movie_tmp.28., %branch22 ], [ %movie_tmp.28., %branch21 ], [ %movie_tmp.28., %branch20 ], [ %movie_tmp.28., %branch19 ], [ %movie_tmp.28., %branch18 ], [ %movie_tmp.28., %branch17 ], [ %movie_tmp.28., %branch16 ], [ %movie_tmp.28., %branch15 ], [ %movie_tmp.28., %branch14 ], [ %movie_tmp.28., %branch13 ], [ %movie_tmp.28., %branch12 ], [ %movie_tmp.28., %branch11 ], [ %movie_tmp.28., %branch10 ], [ %movie_tmp.28., %branch9 ], [ %movie_tmp.28., %branch8 ], [ %movie_tmp.28., %branch7 ], [ %movie_tmp.28., %branch6 ], [ %movie_tmp.28., %branch5 ], [ %movie_tmp.28., %branch4 ], [ %movie_tmp.28., %branch3 ], [ %movie_tmp.28., %branch2 ], [ %movie_tmp.28., %branch1 ], [ %movie_tmp.28., %6 ] ; [#uses=1 type=float]
  %movie_tmp.27.1 = phi float [ %movie_tmp.27., %branch31 ], [ %movie_tmp.27., %branch30 ], [ %movie_tmp.27., %branch29 ], [ %movie_tmp.27., %branch28 ], [ %"movie_tmp[0]", %branch27 ], [ %movie_tmp.27., %branch26 ], [ %movie_tmp.27., %branch25 ], [ %movie_tmp.27., %branch24 ], [ %movie_tmp.27., %branch23 ], [ %movie_tmp.27., %branch22 ], [ %movie_tmp.27., %branch21 ], [ %movie_tmp.27., %branch20 ], [ %movie_tmp.27., %branch19 ], [ %movie_tmp.27., %branch18 ], [ %movie_tmp.27., %branch17 ], [ %movie_tmp.27., %branch16 ], [ %movie_tmp.27., %branch15 ], [ %movie_tmp.27., %branch14 ], [ %movie_tmp.27., %branch13 ], [ %movie_tmp.27., %branch12 ], [ %movie_tmp.27., %branch11 ], [ %movie_tmp.27., %branch10 ], [ %movie_tmp.27., %branch9 ], [ %movie_tmp.27., %branch8 ], [ %movie_tmp.27., %branch7 ], [ %movie_tmp.27., %branch6 ], [ %movie_tmp.27., %branch5 ], [ %movie_tmp.27., %branch4 ], [ %movie_tmp.27., %branch3 ], [ %movie_tmp.27., %branch2 ], [ %movie_tmp.27., %branch1 ], [ %movie_tmp.27., %6 ] ; [#uses=1 type=float]
  %movie_tmp.26.1 = phi float [ %movie_tmp.26., %branch31 ], [ %movie_tmp.26., %branch30 ], [ %movie_tmp.26., %branch29 ], [ %movie_tmp.26., %branch28 ], [ %movie_tmp.26., %branch27 ], [ %"movie_tmp[0]", %branch26 ], [ %movie_tmp.26., %branch25 ], [ %movie_tmp.26., %branch24 ], [ %movie_tmp.26., %branch23 ], [ %movie_tmp.26., %branch22 ], [ %movie_tmp.26., %branch21 ], [ %movie_tmp.26., %branch20 ], [ %movie_tmp.26., %branch19 ], [ %movie_tmp.26., %branch18 ], [ %movie_tmp.26., %branch17 ], [ %movie_tmp.26., %branch16 ], [ %movie_tmp.26., %branch15 ], [ %movie_tmp.26., %branch14 ], [ %movie_tmp.26., %branch13 ], [ %movie_tmp.26., %branch12 ], [ %movie_tmp.26., %branch11 ], [ %movie_tmp.26., %branch10 ], [ %movie_tmp.26., %branch9 ], [ %movie_tmp.26., %branch8 ], [ %movie_tmp.26., %branch7 ], [ %movie_tmp.26., %branch6 ], [ %movie_tmp.26., %branch5 ], [ %movie_tmp.26., %branch4 ], [ %movie_tmp.26., %branch3 ], [ %movie_tmp.26., %branch2 ], [ %movie_tmp.26., %branch1 ], [ %movie_tmp.26., %6 ] ; [#uses=1 type=float]
  %movie_tmp.25.1 = phi float [ %movie_tmp.25., %branch31 ], [ %movie_tmp.25., %branch30 ], [ %movie_tmp.25., %branch29 ], [ %movie_tmp.25., %branch28 ], [ %movie_tmp.25., %branch27 ], [ %movie_tmp.25., %branch26 ], [ %"movie_tmp[0]", %branch25 ], [ %movie_tmp.25., %branch24 ], [ %movie_tmp.25., %branch23 ], [ %movie_tmp.25., %branch22 ], [ %movie_tmp.25., %branch21 ], [ %movie_tmp.25., %branch20 ], [ %movie_tmp.25., %branch19 ], [ %movie_tmp.25., %branch18 ], [ %movie_tmp.25., %branch17 ], [ %movie_tmp.25., %branch16 ], [ %movie_tmp.25., %branch15 ], [ %movie_tmp.25., %branch14 ], [ %movie_tmp.25., %branch13 ], [ %movie_tmp.25., %branch12 ], [ %movie_tmp.25., %branch11 ], [ %movie_tmp.25., %branch10 ], [ %movie_tmp.25., %branch9 ], [ %movie_tmp.25., %branch8 ], [ %movie_tmp.25., %branch7 ], [ %movie_tmp.25., %branch6 ], [ %movie_tmp.25., %branch5 ], [ %movie_tmp.25., %branch4 ], [ %movie_tmp.25., %branch3 ], [ %movie_tmp.25., %branch2 ], [ %movie_tmp.25., %branch1 ], [ %movie_tmp.25., %6 ] ; [#uses=1 type=float]
  %movie_tmp.24.1 = phi float [ %movie_tmp.24., %branch31 ], [ %movie_tmp.24., %branch30 ], [ %movie_tmp.24., %branch29 ], [ %movie_tmp.24., %branch28 ], [ %movie_tmp.24., %branch27 ], [ %movie_tmp.24., %branch26 ], [ %movie_tmp.24., %branch25 ], [ %"movie_tmp[0]", %branch24 ], [ %movie_tmp.24., %branch23 ], [ %movie_tmp.24., %branch22 ], [ %movie_tmp.24., %branch21 ], [ %movie_tmp.24., %branch20 ], [ %movie_tmp.24., %branch19 ], [ %movie_tmp.24., %branch18 ], [ %movie_tmp.24., %branch17 ], [ %movie_tmp.24., %branch16 ], [ %movie_tmp.24., %branch15 ], [ %movie_tmp.24., %branch14 ], [ %movie_tmp.24., %branch13 ], [ %movie_tmp.24., %branch12 ], [ %movie_tmp.24., %branch11 ], [ %movie_tmp.24., %branch10 ], [ %movie_tmp.24., %branch9 ], [ %movie_tmp.24., %branch8 ], [ %movie_tmp.24., %branch7 ], [ %movie_tmp.24., %branch6 ], [ %movie_tmp.24., %branch5 ], [ %movie_tmp.24., %branch4 ], [ %movie_tmp.24., %branch3 ], [ %movie_tmp.24., %branch2 ], [ %movie_tmp.24., %branch1 ], [ %movie_tmp.24., %6 ] ; [#uses=1 type=float]
  %movie_tmp.23.1 = phi float [ %movie_tmp.23., %branch31 ], [ %movie_tmp.23., %branch30 ], [ %movie_tmp.23., %branch29 ], [ %movie_tmp.23., %branch28 ], [ %movie_tmp.23., %branch27 ], [ %movie_tmp.23., %branch26 ], [ %movie_tmp.23., %branch25 ], [ %movie_tmp.23., %branch24 ], [ %"movie_tmp[0]", %branch23 ], [ %movie_tmp.23., %branch22 ], [ %movie_tmp.23., %branch21 ], [ %movie_tmp.23., %branch20 ], [ %movie_tmp.23., %branch19 ], [ %movie_tmp.23., %branch18 ], [ %movie_tmp.23., %branch17 ], [ %movie_tmp.23., %branch16 ], [ %movie_tmp.23., %branch15 ], [ %movie_tmp.23., %branch14 ], [ %movie_tmp.23., %branch13 ], [ %movie_tmp.23., %branch12 ], [ %movie_tmp.23., %branch11 ], [ %movie_tmp.23., %branch10 ], [ %movie_tmp.23., %branch9 ], [ %movie_tmp.23., %branch8 ], [ %movie_tmp.23., %branch7 ], [ %movie_tmp.23., %branch6 ], [ %movie_tmp.23., %branch5 ], [ %movie_tmp.23., %branch4 ], [ %movie_tmp.23., %branch3 ], [ %movie_tmp.23., %branch2 ], [ %movie_tmp.23., %branch1 ], [ %movie_tmp.23., %6 ] ; [#uses=1 type=float]
  %movie_tmp.22.1 = phi float [ %movie_tmp.22., %branch31 ], [ %movie_tmp.22., %branch30 ], [ %movie_tmp.22., %branch29 ], [ %movie_tmp.22., %branch28 ], [ %movie_tmp.22., %branch27 ], [ %movie_tmp.22., %branch26 ], [ %movie_tmp.22., %branch25 ], [ %movie_tmp.22., %branch24 ], [ %movie_tmp.22., %branch23 ], [ %"movie_tmp[0]", %branch22 ], [ %movie_tmp.22., %branch21 ], [ %movie_tmp.22., %branch20 ], [ %movie_tmp.22., %branch19 ], [ %movie_tmp.22., %branch18 ], [ %movie_tmp.22., %branch17 ], [ %movie_tmp.22., %branch16 ], [ %movie_tmp.22., %branch15 ], [ %movie_tmp.22., %branch14 ], [ %movie_tmp.22., %branch13 ], [ %movie_tmp.22., %branch12 ], [ %movie_tmp.22., %branch11 ], [ %movie_tmp.22., %branch10 ], [ %movie_tmp.22., %branch9 ], [ %movie_tmp.22., %branch8 ], [ %movie_tmp.22., %branch7 ], [ %movie_tmp.22., %branch6 ], [ %movie_tmp.22., %branch5 ], [ %movie_tmp.22., %branch4 ], [ %movie_tmp.22., %branch3 ], [ %movie_tmp.22., %branch2 ], [ %movie_tmp.22., %branch1 ], [ %movie_tmp.22., %6 ] ; [#uses=1 type=float]
  %movie_tmp.21.1 = phi float [ %movie_tmp.21., %branch31 ], [ %movie_tmp.21., %branch30 ], [ %movie_tmp.21., %branch29 ], [ %movie_tmp.21., %branch28 ], [ %movie_tmp.21., %branch27 ], [ %movie_tmp.21., %branch26 ], [ %movie_tmp.21., %branch25 ], [ %movie_tmp.21., %branch24 ], [ %movie_tmp.21., %branch23 ], [ %movie_tmp.21., %branch22 ], [ %"movie_tmp[0]", %branch21 ], [ %movie_tmp.21., %branch20 ], [ %movie_tmp.21., %branch19 ], [ %movie_tmp.21., %branch18 ], [ %movie_tmp.21., %branch17 ], [ %movie_tmp.21., %branch16 ], [ %movie_tmp.21., %branch15 ], [ %movie_tmp.21., %branch14 ], [ %movie_tmp.21., %branch13 ], [ %movie_tmp.21., %branch12 ], [ %movie_tmp.21., %branch11 ], [ %movie_tmp.21., %branch10 ], [ %movie_tmp.21., %branch9 ], [ %movie_tmp.21., %branch8 ], [ %movie_tmp.21., %branch7 ], [ %movie_tmp.21., %branch6 ], [ %movie_tmp.21., %branch5 ], [ %movie_tmp.21., %branch4 ], [ %movie_tmp.21., %branch3 ], [ %movie_tmp.21., %branch2 ], [ %movie_tmp.21., %branch1 ], [ %movie_tmp.21., %6 ] ; [#uses=1 type=float]
  %movie_tmp.20.1 = phi float [ %movie_tmp.20., %branch31 ], [ %movie_tmp.20., %branch30 ], [ %movie_tmp.20., %branch29 ], [ %movie_tmp.20., %branch28 ], [ %movie_tmp.20., %branch27 ], [ %movie_tmp.20., %branch26 ], [ %movie_tmp.20., %branch25 ], [ %movie_tmp.20., %branch24 ], [ %movie_tmp.20., %branch23 ], [ %movie_tmp.20., %branch22 ], [ %movie_tmp.20., %branch21 ], [ %"movie_tmp[0]", %branch20 ], [ %movie_tmp.20., %branch19 ], [ %movie_tmp.20., %branch18 ], [ %movie_tmp.20., %branch17 ], [ %movie_tmp.20., %branch16 ], [ %movie_tmp.20., %branch15 ], [ %movie_tmp.20., %branch14 ], [ %movie_tmp.20., %branch13 ], [ %movie_tmp.20., %branch12 ], [ %movie_tmp.20., %branch11 ], [ %movie_tmp.20., %branch10 ], [ %movie_tmp.20., %branch9 ], [ %movie_tmp.20., %branch8 ], [ %movie_tmp.20., %branch7 ], [ %movie_tmp.20., %branch6 ], [ %movie_tmp.20., %branch5 ], [ %movie_tmp.20., %branch4 ], [ %movie_tmp.20., %branch3 ], [ %movie_tmp.20., %branch2 ], [ %movie_tmp.20., %branch1 ], [ %movie_tmp.20., %6 ] ; [#uses=1 type=float]
  %movie_tmp.19.1 = phi float [ %movie_tmp.19., %branch31 ], [ %movie_tmp.19., %branch30 ], [ %movie_tmp.19., %branch29 ], [ %movie_tmp.19., %branch28 ], [ %movie_tmp.19., %branch27 ], [ %movie_tmp.19., %branch26 ], [ %movie_tmp.19., %branch25 ], [ %movie_tmp.19., %branch24 ], [ %movie_tmp.19., %branch23 ], [ %movie_tmp.19., %branch22 ], [ %movie_tmp.19., %branch21 ], [ %movie_tmp.19., %branch20 ], [ %"movie_tmp[0]", %branch19 ], [ %movie_tmp.19., %branch18 ], [ %movie_tmp.19., %branch17 ], [ %movie_tmp.19., %branch16 ], [ %movie_tmp.19., %branch15 ], [ %movie_tmp.19., %branch14 ], [ %movie_tmp.19., %branch13 ], [ %movie_tmp.19., %branch12 ], [ %movie_tmp.19., %branch11 ], [ %movie_tmp.19., %branch10 ], [ %movie_tmp.19., %branch9 ], [ %movie_tmp.19., %branch8 ], [ %movie_tmp.19., %branch7 ], [ %movie_tmp.19., %branch6 ], [ %movie_tmp.19., %branch5 ], [ %movie_tmp.19., %branch4 ], [ %movie_tmp.19., %branch3 ], [ %movie_tmp.19., %branch2 ], [ %movie_tmp.19., %branch1 ], [ %movie_tmp.19., %6 ] ; [#uses=1 type=float]
  %movie_tmp.18.1 = phi float [ %movie_tmp.18., %branch31 ], [ %movie_tmp.18., %branch30 ], [ %movie_tmp.18., %branch29 ], [ %movie_tmp.18., %branch28 ], [ %movie_tmp.18., %branch27 ], [ %movie_tmp.18., %branch26 ], [ %movie_tmp.18., %branch25 ], [ %movie_tmp.18., %branch24 ], [ %movie_tmp.18., %branch23 ], [ %movie_tmp.18., %branch22 ], [ %movie_tmp.18., %branch21 ], [ %movie_tmp.18., %branch20 ], [ %movie_tmp.18., %branch19 ], [ %"movie_tmp[0]", %branch18 ], [ %movie_tmp.18., %branch17 ], [ %movie_tmp.18., %branch16 ], [ %movie_tmp.18., %branch15 ], [ %movie_tmp.18., %branch14 ], [ %movie_tmp.18., %branch13 ], [ %movie_tmp.18., %branch12 ], [ %movie_tmp.18., %branch11 ], [ %movie_tmp.18., %branch10 ], [ %movie_tmp.18., %branch9 ], [ %movie_tmp.18., %branch8 ], [ %movie_tmp.18., %branch7 ], [ %movie_tmp.18., %branch6 ], [ %movie_tmp.18., %branch5 ], [ %movie_tmp.18., %branch4 ], [ %movie_tmp.18., %branch3 ], [ %movie_tmp.18., %branch2 ], [ %movie_tmp.18., %branch1 ], [ %movie_tmp.18., %6 ] ; [#uses=1 type=float]
  %movie_tmp.17.1 = phi float [ %movie_tmp.17., %branch31 ], [ %movie_tmp.17., %branch30 ], [ %movie_tmp.17., %branch29 ], [ %movie_tmp.17., %branch28 ], [ %movie_tmp.17., %branch27 ], [ %movie_tmp.17., %branch26 ], [ %movie_tmp.17., %branch25 ], [ %movie_tmp.17., %branch24 ], [ %movie_tmp.17., %branch23 ], [ %movie_tmp.17., %branch22 ], [ %movie_tmp.17., %branch21 ], [ %movie_tmp.17., %branch20 ], [ %movie_tmp.17., %branch19 ], [ %movie_tmp.17., %branch18 ], [ %"movie_tmp[0]", %branch17 ], [ %movie_tmp.17., %branch16 ], [ %movie_tmp.17., %branch15 ], [ %movie_tmp.17., %branch14 ], [ %movie_tmp.17., %branch13 ], [ %movie_tmp.17., %branch12 ], [ %movie_tmp.17., %branch11 ], [ %movie_tmp.17., %branch10 ], [ %movie_tmp.17., %branch9 ], [ %movie_tmp.17., %branch8 ], [ %movie_tmp.17., %branch7 ], [ %movie_tmp.17., %branch6 ], [ %movie_tmp.17., %branch5 ], [ %movie_tmp.17., %branch4 ], [ %movie_tmp.17., %branch3 ], [ %movie_tmp.17., %branch2 ], [ %movie_tmp.17., %branch1 ], [ %movie_tmp.17., %6 ] ; [#uses=1 type=float]
  %movie_tmp.16.1 = phi float [ %movie_tmp.16., %branch31 ], [ %movie_tmp.16., %branch30 ], [ %movie_tmp.16., %branch29 ], [ %movie_tmp.16., %branch28 ], [ %movie_tmp.16., %branch27 ], [ %movie_tmp.16., %branch26 ], [ %movie_tmp.16., %branch25 ], [ %movie_tmp.16., %branch24 ], [ %movie_tmp.16., %branch23 ], [ %movie_tmp.16., %branch22 ], [ %movie_tmp.16., %branch21 ], [ %movie_tmp.16., %branch20 ], [ %movie_tmp.16., %branch19 ], [ %movie_tmp.16., %branch18 ], [ %movie_tmp.16., %branch17 ], [ %"movie_tmp[0]", %branch16 ], [ %movie_tmp.16., %branch15 ], [ %movie_tmp.16., %branch14 ], [ %movie_tmp.16., %branch13 ], [ %movie_tmp.16., %branch12 ], [ %movie_tmp.16., %branch11 ], [ %movie_tmp.16., %branch10 ], [ %movie_tmp.16., %branch9 ], [ %movie_tmp.16., %branch8 ], [ %movie_tmp.16., %branch7 ], [ %movie_tmp.16., %branch6 ], [ %movie_tmp.16., %branch5 ], [ %movie_tmp.16., %branch4 ], [ %movie_tmp.16., %branch3 ], [ %movie_tmp.16., %branch2 ], [ %movie_tmp.16., %branch1 ], [ %movie_tmp.16., %6 ] ; [#uses=1 type=float]
  %movie_tmp.15.1 = phi float [ %movie_tmp.15., %branch31 ], [ %movie_tmp.15., %branch30 ], [ %movie_tmp.15., %branch29 ], [ %movie_tmp.15., %branch28 ], [ %movie_tmp.15., %branch27 ], [ %movie_tmp.15., %branch26 ], [ %movie_tmp.15., %branch25 ], [ %movie_tmp.15., %branch24 ], [ %movie_tmp.15., %branch23 ], [ %movie_tmp.15., %branch22 ], [ %movie_tmp.15., %branch21 ], [ %movie_tmp.15., %branch20 ], [ %movie_tmp.15., %branch19 ], [ %movie_tmp.15., %branch18 ], [ %movie_tmp.15., %branch17 ], [ %movie_tmp.15., %branch16 ], [ %"movie_tmp[0]", %branch15 ], [ %movie_tmp.15., %branch14 ], [ %movie_tmp.15., %branch13 ], [ %movie_tmp.15., %branch12 ], [ %movie_tmp.15., %branch11 ], [ %movie_tmp.15., %branch10 ], [ %movie_tmp.15., %branch9 ], [ %movie_tmp.15., %branch8 ], [ %movie_tmp.15., %branch7 ], [ %movie_tmp.15., %branch6 ], [ %movie_tmp.15., %branch5 ], [ %movie_tmp.15., %branch4 ], [ %movie_tmp.15., %branch3 ], [ %movie_tmp.15., %branch2 ], [ %movie_tmp.15., %branch1 ], [ %movie_tmp.15., %6 ] ; [#uses=1 type=float]
  %movie_tmp.14.1 = phi float [ %movie_tmp.14., %branch31 ], [ %movie_tmp.14., %branch30 ], [ %movie_tmp.14., %branch29 ], [ %movie_tmp.14., %branch28 ], [ %movie_tmp.14., %branch27 ], [ %movie_tmp.14., %branch26 ], [ %movie_tmp.14., %branch25 ], [ %movie_tmp.14., %branch24 ], [ %movie_tmp.14., %branch23 ], [ %movie_tmp.14., %branch22 ], [ %movie_tmp.14., %branch21 ], [ %movie_tmp.14., %branch20 ], [ %movie_tmp.14., %branch19 ], [ %movie_tmp.14., %branch18 ], [ %movie_tmp.14., %branch17 ], [ %movie_tmp.14., %branch16 ], [ %movie_tmp.14., %branch15 ], [ %"movie_tmp[0]", %branch14 ], [ %movie_tmp.14., %branch13 ], [ %movie_tmp.14., %branch12 ], [ %movie_tmp.14., %branch11 ], [ %movie_tmp.14., %branch10 ], [ %movie_tmp.14., %branch9 ], [ %movie_tmp.14., %branch8 ], [ %movie_tmp.14., %branch7 ], [ %movie_tmp.14., %branch6 ], [ %movie_tmp.14., %branch5 ], [ %movie_tmp.14., %branch4 ], [ %movie_tmp.14., %branch3 ], [ %movie_tmp.14., %branch2 ], [ %movie_tmp.14., %branch1 ], [ %movie_tmp.14., %6 ] ; [#uses=1 type=float]
  %movie_tmp.13.1 = phi float [ %movie_tmp.13., %branch31 ], [ %movie_tmp.13., %branch30 ], [ %movie_tmp.13., %branch29 ], [ %movie_tmp.13., %branch28 ], [ %movie_tmp.13., %branch27 ], [ %movie_tmp.13., %branch26 ], [ %movie_tmp.13., %branch25 ], [ %movie_tmp.13., %branch24 ], [ %movie_tmp.13., %branch23 ], [ %movie_tmp.13., %branch22 ], [ %movie_tmp.13., %branch21 ], [ %movie_tmp.13., %branch20 ], [ %movie_tmp.13., %branch19 ], [ %movie_tmp.13., %branch18 ], [ %movie_tmp.13., %branch17 ], [ %movie_tmp.13., %branch16 ], [ %movie_tmp.13., %branch15 ], [ %movie_tmp.13., %branch14 ], [ %"movie_tmp[0]", %branch13 ], [ %movie_tmp.13., %branch12 ], [ %movie_tmp.13., %branch11 ], [ %movie_tmp.13., %branch10 ], [ %movie_tmp.13., %branch9 ], [ %movie_tmp.13., %branch8 ], [ %movie_tmp.13., %branch7 ], [ %movie_tmp.13., %branch6 ], [ %movie_tmp.13., %branch5 ], [ %movie_tmp.13., %branch4 ], [ %movie_tmp.13., %branch3 ], [ %movie_tmp.13., %branch2 ], [ %movie_tmp.13., %branch1 ], [ %movie_tmp.13., %6 ] ; [#uses=1 type=float]
  %movie_tmp.12.1 = phi float [ %movie_tmp.12., %branch31 ], [ %movie_tmp.12., %branch30 ], [ %movie_tmp.12., %branch29 ], [ %movie_tmp.12., %branch28 ], [ %movie_tmp.12., %branch27 ], [ %movie_tmp.12., %branch26 ], [ %movie_tmp.12., %branch25 ], [ %movie_tmp.12., %branch24 ], [ %movie_tmp.12., %branch23 ], [ %movie_tmp.12., %branch22 ], [ %movie_tmp.12., %branch21 ], [ %movie_tmp.12., %branch20 ], [ %movie_tmp.12., %branch19 ], [ %movie_tmp.12., %branch18 ], [ %movie_tmp.12., %branch17 ], [ %movie_tmp.12., %branch16 ], [ %movie_tmp.12., %branch15 ], [ %movie_tmp.12., %branch14 ], [ %movie_tmp.12., %branch13 ], [ %"movie_tmp[0]", %branch12 ], [ %movie_tmp.12., %branch11 ], [ %movie_tmp.12., %branch10 ], [ %movie_tmp.12., %branch9 ], [ %movie_tmp.12., %branch8 ], [ %movie_tmp.12., %branch7 ], [ %movie_tmp.12., %branch6 ], [ %movie_tmp.12., %branch5 ], [ %movie_tmp.12., %branch4 ], [ %movie_tmp.12., %branch3 ], [ %movie_tmp.12., %branch2 ], [ %movie_tmp.12., %branch1 ], [ %movie_tmp.12., %6 ] ; [#uses=1 type=float]
  %movie_tmp.11.1 = phi float [ %movie_tmp.11., %branch31 ], [ %movie_tmp.11., %branch30 ], [ %movie_tmp.11., %branch29 ], [ %movie_tmp.11., %branch28 ], [ %movie_tmp.11., %branch27 ], [ %movie_tmp.11., %branch26 ], [ %movie_tmp.11., %branch25 ], [ %movie_tmp.11., %branch24 ], [ %movie_tmp.11., %branch23 ], [ %movie_tmp.11., %branch22 ], [ %movie_tmp.11., %branch21 ], [ %movie_tmp.11., %branch20 ], [ %movie_tmp.11., %branch19 ], [ %movie_tmp.11., %branch18 ], [ %movie_tmp.11., %branch17 ], [ %movie_tmp.11., %branch16 ], [ %movie_tmp.11., %branch15 ], [ %movie_tmp.11., %branch14 ], [ %movie_tmp.11., %branch13 ], [ %movie_tmp.11., %branch12 ], [ %"movie_tmp[0]", %branch11 ], [ %movie_tmp.11., %branch10 ], [ %movie_tmp.11., %branch9 ], [ %movie_tmp.11., %branch8 ], [ %movie_tmp.11., %branch7 ], [ %movie_tmp.11., %branch6 ], [ %movie_tmp.11., %branch5 ], [ %movie_tmp.11., %branch4 ], [ %movie_tmp.11., %branch3 ], [ %movie_tmp.11., %branch2 ], [ %movie_tmp.11., %branch1 ], [ %movie_tmp.11., %6 ] ; [#uses=1 type=float]
  %movie_tmp.10.1 = phi float [ %movie_tmp.10., %branch31 ], [ %movie_tmp.10., %branch30 ], [ %movie_tmp.10., %branch29 ], [ %movie_tmp.10., %branch28 ], [ %movie_tmp.10., %branch27 ], [ %movie_tmp.10., %branch26 ], [ %movie_tmp.10., %branch25 ], [ %movie_tmp.10., %branch24 ], [ %movie_tmp.10., %branch23 ], [ %movie_tmp.10., %branch22 ], [ %movie_tmp.10., %branch21 ], [ %movie_tmp.10., %branch20 ], [ %movie_tmp.10., %branch19 ], [ %movie_tmp.10., %branch18 ], [ %movie_tmp.10., %branch17 ], [ %movie_tmp.10., %branch16 ], [ %movie_tmp.10., %branch15 ], [ %movie_tmp.10., %branch14 ], [ %movie_tmp.10., %branch13 ], [ %movie_tmp.10., %branch12 ], [ %movie_tmp.10., %branch11 ], [ %"movie_tmp[0]", %branch10 ], [ %movie_tmp.10., %branch9 ], [ %movie_tmp.10., %branch8 ], [ %movie_tmp.10., %branch7 ], [ %movie_tmp.10., %branch6 ], [ %movie_tmp.10., %branch5 ], [ %movie_tmp.10., %branch4 ], [ %movie_tmp.10., %branch3 ], [ %movie_tmp.10., %branch2 ], [ %movie_tmp.10., %branch1 ], [ %movie_tmp.10., %6 ] ; [#uses=1 type=float]
  %movie_tmp.9.1 = phi float [ %movie_tmp.9., %branch31 ], [ %movie_tmp.9., %branch30 ], [ %movie_tmp.9., %branch29 ], [ %movie_tmp.9., %branch28 ], [ %movie_tmp.9., %branch27 ], [ %movie_tmp.9., %branch26 ], [ %movie_tmp.9., %branch25 ], [ %movie_tmp.9., %branch24 ], [ %movie_tmp.9., %branch23 ], [ %movie_tmp.9., %branch22 ], [ %movie_tmp.9., %branch21 ], [ %movie_tmp.9., %branch20 ], [ %movie_tmp.9., %branch19 ], [ %movie_tmp.9., %branch18 ], [ %movie_tmp.9., %branch17 ], [ %movie_tmp.9., %branch16 ], [ %movie_tmp.9., %branch15 ], [ %movie_tmp.9., %branch14 ], [ %movie_tmp.9., %branch13 ], [ %movie_tmp.9., %branch12 ], [ %movie_tmp.9., %branch11 ], [ %movie_tmp.9., %branch10 ], [ %"movie_tmp[0]", %branch9 ], [ %movie_tmp.9., %branch8 ], [ %movie_tmp.9., %branch7 ], [ %movie_tmp.9., %branch6 ], [ %movie_tmp.9., %branch5 ], [ %movie_tmp.9., %branch4 ], [ %movie_tmp.9., %branch3 ], [ %movie_tmp.9., %branch2 ], [ %movie_tmp.9., %branch1 ], [ %movie_tmp.9., %6 ] ; [#uses=1 type=float]
  %movie_tmp.8.1 = phi float [ %movie_tmp.8., %branch31 ], [ %movie_tmp.8., %branch30 ], [ %movie_tmp.8., %branch29 ], [ %movie_tmp.8., %branch28 ], [ %movie_tmp.8., %branch27 ], [ %movie_tmp.8., %branch26 ], [ %movie_tmp.8., %branch25 ], [ %movie_tmp.8., %branch24 ], [ %movie_tmp.8., %branch23 ], [ %movie_tmp.8., %branch22 ], [ %movie_tmp.8., %branch21 ], [ %movie_tmp.8., %branch20 ], [ %movie_tmp.8., %branch19 ], [ %movie_tmp.8., %branch18 ], [ %movie_tmp.8., %branch17 ], [ %movie_tmp.8., %branch16 ], [ %movie_tmp.8., %branch15 ], [ %movie_tmp.8., %branch14 ], [ %movie_tmp.8., %branch13 ], [ %movie_tmp.8., %branch12 ], [ %movie_tmp.8., %branch11 ], [ %movie_tmp.8., %branch10 ], [ %movie_tmp.8., %branch9 ], [ %"movie_tmp[0]", %branch8 ], [ %movie_tmp.8., %branch7 ], [ %movie_tmp.8., %branch6 ], [ %movie_tmp.8., %branch5 ], [ %movie_tmp.8., %branch4 ], [ %movie_tmp.8., %branch3 ], [ %movie_tmp.8., %branch2 ], [ %movie_tmp.8., %branch1 ], [ %movie_tmp.8., %6 ] ; [#uses=1 type=float]
  %movie_tmp.7.1 = phi float [ %movie_tmp.7., %branch31 ], [ %movie_tmp.7., %branch30 ], [ %movie_tmp.7., %branch29 ], [ %movie_tmp.7., %branch28 ], [ %movie_tmp.7., %branch27 ], [ %movie_tmp.7., %branch26 ], [ %movie_tmp.7., %branch25 ], [ %movie_tmp.7., %branch24 ], [ %movie_tmp.7., %branch23 ], [ %movie_tmp.7., %branch22 ], [ %movie_tmp.7., %branch21 ], [ %movie_tmp.7., %branch20 ], [ %movie_tmp.7., %branch19 ], [ %movie_tmp.7., %branch18 ], [ %movie_tmp.7., %branch17 ], [ %movie_tmp.7., %branch16 ], [ %movie_tmp.7., %branch15 ], [ %movie_tmp.7., %branch14 ], [ %movie_tmp.7., %branch13 ], [ %movie_tmp.7., %branch12 ], [ %movie_tmp.7., %branch11 ], [ %movie_tmp.7., %branch10 ], [ %movie_tmp.7., %branch9 ], [ %movie_tmp.7., %branch8 ], [ %"movie_tmp[0]", %branch7 ], [ %movie_tmp.7., %branch6 ], [ %movie_tmp.7., %branch5 ], [ %movie_tmp.7., %branch4 ], [ %movie_tmp.7., %branch3 ], [ %movie_tmp.7., %branch2 ], [ %movie_tmp.7., %branch1 ], [ %movie_tmp.7., %6 ] ; [#uses=1 type=float]
  %movie_tmp.6.1 = phi float [ %movie_tmp.6., %branch31 ], [ %movie_tmp.6., %branch30 ], [ %movie_tmp.6., %branch29 ], [ %movie_tmp.6., %branch28 ], [ %movie_tmp.6., %branch27 ], [ %movie_tmp.6., %branch26 ], [ %movie_tmp.6., %branch25 ], [ %movie_tmp.6., %branch24 ], [ %movie_tmp.6., %branch23 ], [ %movie_tmp.6., %branch22 ], [ %movie_tmp.6., %branch21 ], [ %movie_tmp.6., %branch20 ], [ %movie_tmp.6., %branch19 ], [ %movie_tmp.6., %branch18 ], [ %movie_tmp.6., %branch17 ], [ %movie_tmp.6., %branch16 ], [ %movie_tmp.6., %branch15 ], [ %movie_tmp.6., %branch14 ], [ %movie_tmp.6., %branch13 ], [ %movie_tmp.6., %branch12 ], [ %movie_tmp.6., %branch11 ], [ %movie_tmp.6., %branch10 ], [ %movie_tmp.6., %branch9 ], [ %movie_tmp.6., %branch8 ], [ %movie_tmp.6., %branch7 ], [ %"movie_tmp[0]", %branch6 ], [ %movie_tmp.6., %branch5 ], [ %movie_tmp.6., %branch4 ], [ %movie_tmp.6., %branch3 ], [ %movie_tmp.6., %branch2 ], [ %movie_tmp.6., %branch1 ], [ %movie_tmp.6., %6 ] ; [#uses=1 type=float]
  %movie_tmp.5.1 = phi float [ %movie_tmp.5., %branch31 ], [ %movie_tmp.5., %branch30 ], [ %movie_tmp.5., %branch29 ], [ %movie_tmp.5., %branch28 ], [ %movie_tmp.5., %branch27 ], [ %movie_tmp.5., %branch26 ], [ %movie_tmp.5., %branch25 ], [ %movie_tmp.5., %branch24 ], [ %movie_tmp.5., %branch23 ], [ %movie_tmp.5., %branch22 ], [ %movie_tmp.5., %branch21 ], [ %movie_tmp.5., %branch20 ], [ %movie_tmp.5., %branch19 ], [ %movie_tmp.5., %branch18 ], [ %movie_tmp.5., %branch17 ], [ %movie_tmp.5., %branch16 ], [ %movie_tmp.5., %branch15 ], [ %movie_tmp.5., %branch14 ], [ %movie_tmp.5., %branch13 ], [ %movie_tmp.5., %branch12 ], [ %movie_tmp.5., %branch11 ], [ %movie_tmp.5., %branch10 ], [ %movie_tmp.5., %branch9 ], [ %movie_tmp.5., %branch8 ], [ %movie_tmp.5., %branch7 ], [ %movie_tmp.5., %branch6 ], [ %"movie_tmp[0]", %branch5 ], [ %movie_tmp.5., %branch4 ], [ %movie_tmp.5., %branch3 ], [ %movie_tmp.5., %branch2 ], [ %movie_tmp.5., %branch1 ], [ %movie_tmp.5., %6 ] ; [#uses=1 type=float]
  %movie_tmp.4.1 = phi float [ %movie_tmp.4., %branch31 ], [ %movie_tmp.4., %branch30 ], [ %movie_tmp.4., %branch29 ], [ %movie_tmp.4., %branch28 ], [ %movie_tmp.4., %branch27 ], [ %movie_tmp.4., %branch26 ], [ %movie_tmp.4., %branch25 ], [ %movie_tmp.4., %branch24 ], [ %movie_tmp.4., %branch23 ], [ %movie_tmp.4., %branch22 ], [ %movie_tmp.4., %branch21 ], [ %movie_tmp.4., %branch20 ], [ %movie_tmp.4., %branch19 ], [ %movie_tmp.4., %branch18 ], [ %movie_tmp.4., %branch17 ], [ %movie_tmp.4., %branch16 ], [ %movie_tmp.4., %branch15 ], [ %movie_tmp.4., %branch14 ], [ %movie_tmp.4., %branch13 ], [ %movie_tmp.4., %branch12 ], [ %movie_tmp.4., %branch11 ], [ %movie_tmp.4., %branch10 ], [ %movie_tmp.4., %branch9 ], [ %movie_tmp.4., %branch8 ], [ %movie_tmp.4., %branch7 ], [ %movie_tmp.4., %branch6 ], [ %movie_tmp.4., %branch5 ], [ %"movie_tmp[0]", %branch4 ], [ %movie_tmp.4., %branch3 ], [ %movie_tmp.4., %branch2 ], [ %movie_tmp.4., %branch1 ], [ %movie_tmp.4., %6 ] ; [#uses=1 type=float]
  %movie_tmp.3.1 = phi float [ %movie_tmp.3., %branch31 ], [ %movie_tmp.3., %branch30 ], [ %movie_tmp.3., %branch29 ], [ %movie_tmp.3., %branch28 ], [ %movie_tmp.3., %branch27 ], [ %movie_tmp.3., %branch26 ], [ %movie_tmp.3., %branch25 ], [ %movie_tmp.3., %branch24 ], [ %movie_tmp.3., %branch23 ], [ %movie_tmp.3., %branch22 ], [ %movie_tmp.3., %branch21 ], [ %movie_tmp.3., %branch20 ], [ %movie_tmp.3., %branch19 ], [ %movie_tmp.3., %branch18 ], [ %movie_tmp.3., %branch17 ], [ %movie_tmp.3., %branch16 ], [ %movie_tmp.3., %branch15 ], [ %movie_tmp.3., %branch14 ], [ %movie_tmp.3., %branch13 ], [ %movie_tmp.3., %branch12 ], [ %movie_tmp.3., %branch11 ], [ %movie_tmp.3., %branch10 ], [ %movie_tmp.3., %branch9 ], [ %movie_tmp.3., %branch8 ], [ %movie_tmp.3., %branch7 ], [ %movie_tmp.3., %branch6 ], [ %movie_tmp.3., %branch5 ], [ %movie_tmp.3., %branch4 ], [ %"movie_tmp[0]", %branch3 ], [ %movie_tmp.3., %branch2 ], [ %movie_tmp.3., %branch1 ], [ %movie_tmp.3., %6 ] ; [#uses=1 type=float]
  %movie_tmp.2.1 = phi float [ %movie_tmp.2., %branch31 ], [ %movie_tmp.2., %branch30 ], [ %movie_tmp.2., %branch29 ], [ %movie_tmp.2., %branch28 ], [ %movie_tmp.2., %branch27 ], [ %movie_tmp.2., %branch26 ], [ %movie_tmp.2., %branch25 ], [ %movie_tmp.2., %branch24 ], [ %movie_tmp.2., %branch23 ], [ %movie_tmp.2., %branch22 ], [ %movie_tmp.2., %branch21 ], [ %movie_tmp.2., %branch20 ], [ %movie_tmp.2., %branch19 ], [ %movie_tmp.2., %branch18 ], [ %movie_tmp.2., %branch17 ], [ %movie_tmp.2., %branch16 ], [ %movie_tmp.2., %branch15 ], [ %movie_tmp.2., %branch14 ], [ %movie_tmp.2., %branch13 ], [ %movie_tmp.2., %branch12 ], [ %movie_tmp.2., %branch11 ], [ %movie_tmp.2., %branch10 ], [ %movie_tmp.2., %branch9 ], [ %movie_tmp.2., %branch8 ], [ %movie_tmp.2., %branch7 ], [ %movie_tmp.2., %branch6 ], [ %movie_tmp.2., %branch5 ], [ %movie_tmp.2., %branch4 ], [ %movie_tmp.2., %branch3 ], [ %"movie_tmp[0]", %branch2 ], [ %movie_tmp.2., %branch1 ], [ %movie_tmp.2., %6 ] ; [#uses=1 type=float]
  %movie_tmp.1.1 = phi float [ %movie_tmp.1., %branch31 ], [ %movie_tmp.1., %branch30 ], [ %movie_tmp.1., %branch29 ], [ %movie_tmp.1., %branch28 ], [ %movie_tmp.1., %branch27 ], [ %movie_tmp.1., %branch26 ], [ %movie_tmp.1., %branch25 ], [ %movie_tmp.1., %branch24 ], [ %movie_tmp.1., %branch23 ], [ %movie_tmp.1., %branch22 ], [ %movie_tmp.1., %branch21 ], [ %movie_tmp.1., %branch20 ], [ %movie_tmp.1., %branch19 ], [ %movie_tmp.1., %branch18 ], [ %movie_tmp.1., %branch17 ], [ %movie_tmp.1., %branch16 ], [ %movie_tmp.1., %branch15 ], [ %movie_tmp.1., %branch14 ], [ %movie_tmp.1., %branch13 ], [ %movie_tmp.1., %branch12 ], [ %movie_tmp.1., %branch11 ], [ %movie_tmp.1., %branch10 ], [ %movie_tmp.1., %branch9 ], [ %movie_tmp.1., %branch8 ], [ %movie_tmp.1., %branch7 ], [ %movie_tmp.1., %branch6 ], [ %movie_tmp.1., %branch5 ], [ %movie_tmp.1., %branch4 ], [ %movie_tmp.1., %branch3 ], [ %movie_tmp.1., %branch2 ], [ %"movie_tmp[0]", %branch1 ], [ %movie_tmp.1., %6 ] ; [#uses=1 type=float]
  %movie_tmp.0.1 = phi float [ %movie_tmp.0., %branch31 ], [ %movie_tmp.0., %branch30 ], [ %movie_tmp.0., %branch29 ], [ %movie_tmp.0., %branch28 ], [ %movie_tmp.0., %branch27 ], [ %movie_tmp.0., %branch26 ], [ %movie_tmp.0., %branch25 ], [ %movie_tmp.0., %branch24 ], [ %movie_tmp.0., %branch23 ], [ %movie_tmp.0., %branch22 ], [ %movie_tmp.0., %branch21 ], [ %movie_tmp.0., %branch20 ], [ %movie_tmp.0., %branch19 ], [ %movie_tmp.0., %branch18 ], [ %movie_tmp.0., %branch17 ], [ %movie_tmp.0., %branch16 ], [ %movie_tmp.0., %branch15 ], [ %movie_tmp.0., %branch14 ], [ %movie_tmp.0., %branch13 ], [ %movie_tmp.0., %branch12 ], [ %movie_tmp.0., %branch11 ], [ %movie_tmp.0., %branch10 ], [ %movie_tmp.0., %branch9 ], [ %movie_tmp.0., %branch8 ], [ %movie_tmp.0., %branch7 ], [ %movie_tmp.0., %branch6 ], [ %movie_tmp.0., %branch5 ], [ %movie_tmp.0., %branch4 ], [ %movie_tmp.0., %branch3 ], [ %movie_tmp.0., %branch2 ], [ %movie_tmp.0., %branch1 ], [ %"movie_tmp[0]", %6 ] ; [#uses=1 type=float]
  %7 = call i32 (...)* @_ssdm_op_SpecRegionEnd([15 x i8]* @.str6, i32 %tmp.2) nounwind, !dbg !79 ; [#uses=0 type=i32] [debug line = 27:5]
  %i.1 = add i6 %i1, 1, !dbg !80                  ; [#uses=1 type=i6] [debug line = 24:29]
  call void @llvm.dbg.value(metadata !{i6 %i.1}, i64 0, metadata !81), !dbg !80 ; [debug line = 24:29] [debug variable = i]
  br label %.preheader7, !dbg !80                 ; [debug line = 24:29]

.preheader6:                                      ; preds = %9, %.preheader6.preheader
  %i2 = phi i11 [ %i.4, %9 ], [ 0, %.preheader6.preheader ] ; [#uses=3 type=i11]
  %i2.cast2 = zext i11 %i2 to i32, !dbg !69       ; [#uses=33 type=i32] [debug line = 30:19]
  %exitcond2 = icmp eq i11 %i2, -1024, !dbg !69   ; [#uses=1 type=i1] [debug line = 30:19]
  %8 = call i32 (...)* @_ssdm_op_SpecLoopTripCount(i64 1024, i64 1024, i64 1024) nounwind ; [#uses=0 type=i32]
  br i1 %exitcond2, label %.preheader.preheader, label %9, !dbg !69 ; [debug line = 30:19]

.preheader.preheader:                             ; preds = %.preheader6
  br label %.preheader, !dbg !82                  ; [debug line = 45:19]

; <label>:9                                       ; preds = %.preheader6
  call void (...)* @_ssdm_op_SpecLoopName([14 x i8]* @.str7) nounwind, !dbg !84 ; [debug line = 30:37]
  %tmp.3 = call i32 (...)* @_ssdm_op_SpecRegionBegin([14 x i8]* @.str7) nounwind, !dbg !84 ; [#uses=1 type=i32] [debug line = 30:37]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, [1 x i8]* @.str) nounwind, !dbg !86 ; [debug line = 31:1]
  %"data_hw_tmp[0].addr.8" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i2.cast2, i32 0 ; [#uses=1 type=float*]
  %"data_hw_tmp[0].load" = load float* %"data_hw_tmp[0].addr.8", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff = fsub float %"data_hw_tmp[0].load", %movie_tmp.0..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8 = fmul float %diff, %diff, !dbg !90      ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1 = fadd float %tmp.8, 0.000000e+00, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[1].addr.8" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i2.cast2, i32 0 ; [#uses=1 type=float*]
  %"data_hw_tmp[1].load" = load float* %"data_hw_tmp[1].addr.8", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.1 = fsub float %"data_hw_tmp[1].load", %movie_tmp.1..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.1 = fmul float %diff.1, %diff.1, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.1 = fadd float %sum.1, %tmp.8.1, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[2].addr.8" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i2.cast2, i32 0 ; [#uses=1 type=float*]
  %"data_hw_tmp[2].load" = load float* %"data_hw_tmp[2].addr.8", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.2 = fsub float %"data_hw_tmp[2].load", %movie_tmp.2..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.2 = fmul float %diff.2, %diff.2, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.2 = fadd float %sum.1.1, %tmp.8.2, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[3].addr.8" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i2.cast2, i32 0 ; [#uses=1 type=float*]
  %"data_hw_tmp[3].load" = load float* %"data_hw_tmp[3].addr.8", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.3 = fsub float %"data_hw_tmp[3].load", %movie_tmp.3..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.3 = fmul float %diff.3, %diff.3, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.3 = fadd float %sum.1.2, %tmp.8.3, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[0].addr.9" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i2.cast2, i32 1 ; [#uses=1 type=float*]
  %"data_hw_tmp[0].load.1" = load float* %"data_hw_tmp[0].addr.9", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.4 = fsub float %"data_hw_tmp[0].load.1", %movie_tmp.4..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.4 = fmul float %diff.4, %diff.4, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.4 = fadd float %sum.1.3, %tmp.8.4, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[1].addr.9" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i2.cast2, i32 1 ; [#uses=1 type=float*]
  %"data_hw_tmp[1].load.1" = load float* %"data_hw_tmp[1].addr.9", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.5 = fsub float %"data_hw_tmp[1].load.1", %movie_tmp.5..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.5 = fmul float %diff.5, %diff.5, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.5 = fadd float %sum.1.4, %tmp.8.5, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[2].addr.9" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i2.cast2, i32 1 ; [#uses=1 type=float*]
  %"data_hw_tmp[2].load.1" = load float* %"data_hw_tmp[2].addr.9", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.6 = fsub float %"data_hw_tmp[2].load.1", %movie_tmp.6..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.6 = fmul float %diff.6, %diff.6, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.6 = fadd float %sum.1.5, %tmp.8.6, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[3].addr.9" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i2.cast2, i32 1 ; [#uses=1 type=float*]
  %"data_hw_tmp[3].load.1" = load float* %"data_hw_tmp[3].addr.9", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.7 = fsub float %"data_hw_tmp[3].load.1", %movie_tmp.7..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.7 = fmul float %diff.7, %diff.7, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.7 = fadd float %sum.1.6, %tmp.8.7, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[0].addr.10" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i2.cast2, i32 2 ; [#uses=1 type=float*]
  %"data_hw_tmp[0].load.2" = load float* %"data_hw_tmp[0].addr.10", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.8 = fsub float %"data_hw_tmp[0].load.2", %movie_tmp.8..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.8 = fmul float %diff.8, %diff.8, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.8 = fadd float %sum.1.7, %tmp.8.8, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[1].addr.10" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i2.cast2, i32 2 ; [#uses=1 type=float*]
  %"data_hw_tmp[1].load.2" = load float* %"data_hw_tmp[1].addr.10", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.9 = fsub float %"data_hw_tmp[1].load.2", %movie_tmp.9..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.9 = fmul float %diff.9, %diff.9, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.9 = fadd float %sum.1.8, %tmp.8.9, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[2].addr.10" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i2.cast2, i32 2 ; [#uses=1 type=float*]
  %"data_hw_tmp[2].load.2" = load float* %"data_hw_tmp[2].addr.10", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff. = fsub float %"data_hw_tmp[2].load.2", %movie_tmp.10..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8. = fmul float %diff., %diff., !dbg !90   ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1. = fadd float %sum.1.9, %tmp.8., !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[3].addr.10" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i2.cast2, i32 2 ; [#uses=1 type=float*]
  %"data_hw_tmp[3].load.2" = load float* %"data_hw_tmp[3].addr.10", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.10 = fsub float %"data_hw_tmp[3].load.2", %movie_tmp.11..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.10 = fmul float %diff.10, %diff.10, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.10 = fadd float %sum.1., %tmp.8.10, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[0].addr.11" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i2.cast2, i32 3 ; [#uses=1 type=float*]
  %"data_hw_tmp[0].load.3" = load float* %"data_hw_tmp[0].addr.11", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.11 = fsub float %"data_hw_tmp[0].load.3", %movie_tmp.12..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.11 = fmul float %diff.11, %diff.11, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.11 = fadd float %sum.1.10, %tmp.8.11, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[1].addr.11" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i2.cast2, i32 3 ; [#uses=1 type=float*]
  %"data_hw_tmp[1].load.3" = load float* %"data_hw_tmp[1].addr.11", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.12 = fsub float %"data_hw_tmp[1].load.3", %movie_tmp.13..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.12 = fmul float %diff.12, %diff.12, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.12 = fadd float %sum.1.11, %tmp.8.12, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[2].addr.11" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i2.cast2, i32 3 ; [#uses=1 type=float*]
  %"data_hw_tmp[2].load.3" = load float* %"data_hw_tmp[2].addr.11", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.13 = fsub float %"data_hw_tmp[2].load.3", %movie_tmp.14..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.13 = fmul float %diff.13, %diff.13, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.13 = fadd float %sum.1.12, %tmp.8.13, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[3].addr.11" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i2.cast2, i32 3 ; [#uses=1 type=float*]
  %"data_hw_tmp[3].load.3" = load float* %"data_hw_tmp[3].addr.11", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.14 = fsub float %"data_hw_tmp[3].load.3", %movie_tmp.15..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.14 = fmul float %diff.14, %diff.14, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.14 = fadd float %sum.1.13, %tmp.8.14, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[0].addr.12" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i2.cast2, i32 4 ; [#uses=1 type=float*]
  %"data_hw_tmp[0].load.4" = load float* %"data_hw_tmp[0].addr.12", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.15 = fsub float %"data_hw_tmp[0].load.4", %movie_tmp.16..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.15 = fmul float %diff.15, %diff.15, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.15 = fadd float %sum.1.14, %tmp.8.15, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[1].addr.12" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i2.cast2, i32 4 ; [#uses=1 type=float*]
  %"data_hw_tmp[1].load.4" = load float* %"data_hw_tmp[1].addr.12", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.16 = fsub float %"data_hw_tmp[1].load.4", %movie_tmp.17..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.16 = fmul float %diff.16, %diff.16, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.16 = fadd float %sum.1.15, %tmp.8.16, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[2].addr.12" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i2.cast2, i32 4 ; [#uses=1 type=float*]
  %"data_hw_tmp[2].load.4" = load float* %"data_hw_tmp[2].addr.12", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.17 = fsub float %"data_hw_tmp[2].load.4", %movie_tmp.18..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.17 = fmul float %diff.17, %diff.17, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.17 = fadd float %sum.1.16, %tmp.8.17, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[3].addr.12" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i2.cast2, i32 4 ; [#uses=1 type=float*]
  %"data_hw_tmp[3].load.4" = load float* %"data_hw_tmp[3].addr.12", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.18 = fsub float %"data_hw_tmp[3].load.4", %movie_tmp.19..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.18 = fmul float %diff.18, %diff.18, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.18 = fadd float %sum.1.17, %tmp.8.18, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[0].addr.13" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i2.cast2, i32 5 ; [#uses=1 type=float*]
  %"data_hw_tmp[0].load.5" = load float* %"data_hw_tmp[0].addr.13", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.19 = fsub float %"data_hw_tmp[0].load.5", %movie_tmp.20..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.19 = fmul float %diff.19, %diff.19, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.19 = fadd float %sum.1.18, %tmp.8.19, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[1].addr.13" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i2.cast2, i32 5 ; [#uses=1 type=float*]
  %"data_hw_tmp[1].load.5" = load float* %"data_hw_tmp[1].addr.13", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.20 = fsub float %"data_hw_tmp[1].load.5", %movie_tmp.21..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.20 = fmul float %diff.20, %diff.20, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.20 = fadd float %sum.1.19, %tmp.8.20, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[2].addr.13" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i2.cast2, i32 5 ; [#uses=1 type=float*]
  %"data_hw_tmp[2].load.5" = load float* %"data_hw_tmp[2].addr.13", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.21 = fsub float %"data_hw_tmp[2].load.5", %movie_tmp.22..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.21 = fmul float %diff.21, %diff.21, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.21 = fadd float %sum.1.20, %tmp.8.21, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[3].addr.13" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i2.cast2, i32 5 ; [#uses=1 type=float*]
  %"data_hw_tmp[3].load.5" = load float* %"data_hw_tmp[3].addr.13", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.22 = fsub float %"data_hw_tmp[3].load.5", %movie_tmp.23..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.22 = fmul float %diff.22, %diff.22, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.22 = fadd float %sum.1.21, %tmp.8.22, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[0].addr.14" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i2.cast2, i32 6 ; [#uses=1 type=float*]
  %"data_hw_tmp[0].load.6" = load float* %"data_hw_tmp[0].addr.14", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.23 = fsub float %"data_hw_tmp[0].load.6", %movie_tmp.24..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.23 = fmul float %diff.23, %diff.23, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.23 = fadd float %sum.1.22, %tmp.8.23, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[1].addr.14" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i2.cast2, i32 6 ; [#uses=1 type=float*]
  %"data_hw_tmp[1].load.6" = load float* %"data_hw_tmp[1].addr.14", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.24 = fsub float %"data_hw_tmp[1].load.6", %movie_tmp.25..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.24 = fmul float %diff.24, %diff.24, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.24 = fadd float %sum.1.23, %tmp.8.24, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[2].addr.14" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i2.cast2, i32 6 ; [#uses=1 type=float*]
  %"data_hw_tmp[2].load.6" = load float* %"data_hw_tmp[2].addr.14", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.25 = fsub float %"data_hw_tmp[2].load.6", %movie_tmp.26..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.25 = fmul float %diff.25, %diff.25, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.25 = fadd float %sum.1.24, %tmp.8.25, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[3].addr.14" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i2.cast2, i32 6 ; [#uses=1 type=float*]
  %"data_hw_tmp[3].load.6" = load float* %"data_hw_tmp[3].addr.14", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.26 = fsub float %"data_hw_tmp[3].load.6", %movie_tmp.27..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.26 = fmul float %diff.26, %diff.26, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.26 = fadd float %sum.1.25, %tmp.8.26, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[0].addr.15" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[0]", i32 0, i32 %i2.cast2, i32 7 ; [#uses=1 type=float*]
  %"data_hw_tmp[0].load.7" = load float* %"data_hw_tmp[0].addr.15", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.27 = fsub float %"data_hw_tmp[0].load.7", %movie_tmp.28..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.27 = fmul float %diff.27, %diff.27, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.27 = fadd float %sum.1.26, %tmp.8.27, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[1].addr.15" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[1]", i32 0, i32 %i2.cast2, i32 7 ; [#uses=1 type=float*]
  %"data_hw_tmp[1].load.7" = load float* %"data_hw_tmp[1].addr.15", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.28 = fsub float %"data_hw_tmp[1].load.7", %movie_tmp.29..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.28 = fmul float %diff.28, %diff.28, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.28 = fadd float %sum.1.27, %tmp.8.28, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[2].addr.15" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[2]", i32 0, i32 %i2.cast2, i32 7 ; [#uses=1 type=float*]
  %"data_hw_tmp[2].load.7" = load float* %"data_hw_tmp[2].addr.15", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.29 = fsub float %"data_hw_tmp[2].load.7", %movie_tmp.30..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.29 = fmul float %diff.29, %diff.29, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.29 = fadd float %sum.1.28, %tmp.8.29, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %"data_hw_tmp[3].addr.15" = getelementptr [1024 x [8 x float]]* %"data_hw_tmp[3]", i32 0, i32 %i2.cast2, i32 7 ; [#uses=1 type=float*]
  %"data_hw_tmp[3].load.7" = load float* %"data_hw_tmp[3].addr.15", align 4, !dbg !87 ; [#uses=1 type=float] [debug line = 37:47]
  %diff.30 = fsub float %"data_hw_tmp[3].load.7", %movie_tmp.31..lcssa, !dbg !87 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp.8.30 = fmul float %diff.30, %diff.30, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1.30 = fadd float %sum.1.29, %tmp.8.30, !dbg !90 ; [#uses=1 type=float] [debug line = 38:13]
  %tmp.6 = call float @llvm.sqrt.f32(float %sum.1.30), !dbg !91 ; [#uses=1 type=float] [debug line = 40:27]
  %dists_hw_tmp.addr.1 = getelementptr inbounds [1024 x float]* %dists_hw_tmp, i32 0, i32 %i2.cast2, !dbg !91 ; [#uses=1 type=float*] [debug line = 40:27]
  store float %tmp.6, float* %dists_hw_tmp.addr.1, align 4, !dbg !91 ; [debug line = 40:27]
  %10 = call i32 (...)* @_ssdm_op_SpecRegionEnd([14 x i8]* @.str7, i32 %tmp.3) nounwind, !dbg !92 ; [#uses=0 type=i32] [debug line = 41:5]
  %i.4 = add i11 %i2, 1, !dbg !93                 ; [#uses=1 type=i11] [debug line = 30:31]
  call void @llvm.dbg.value(metadata !{i11 %i.4}, i64 0, metadata !94), !dbg !93 ; [debug line = 30:31] [debug variable = i]
  br label %.preheader6, !dbg !93                 ; [debug line = 30:31]

.preheader:                                       ; preds = %12, %.preheader.preheader
  %i4 = phi i11 [ %i.3, %12 ], [ 0, %.preheader.preheader ] ; [#uses=3 type=i11]
  %i4.cast1 = zext i11 %i4 to i32, !dbg !82       ; [#uses=2 type=i32] [debug line = 45:19]
  %exitcond = icmp eq i11 %i4, -1024, !dbg !82    ; [#uses=1 type=i1] [debug line = 45:19]
  %11 = call i32 (...)* @_ssdm_op_SpecLoopTripCount(i64 1024, i64 1024, i64 1024) nounwind ; [#uses=0 type=i32]
  br i1 %exitcond, label %14, label %12, !dbg !82 ; [debug line = 45:19]

; <label>:12                                      ; preds = %.preheader
  call void (...)* @_ssdm_op_SpecLoopName([12 x i8]* @.str9) nounwind, !dbg !95 ; [debug line = 45:37]
  %tmp.4 = call i32 (...)* @_ssdm_op_SpecRegionBegin([12 x i8]* @.str9) nounwind, !dbg !95 ; [#uses=1 type=i32] [debug line = 45:37]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, [1 x i8]* @.str) nounwind, !dbg !97 ; [debug line = 46:1]
  %dists_hw_tmp.addr = getelementptr inbounds [1024 x float]* %dists_hw_tmp, i32 0, i32 %i4.cast1, !dbg !98 ; [#uses=1 type=float*] [debug line = 47:2]
  %dists_hw_tmp.load = load float* %dists_hw_tmp.addr, align 4, !dbg !98 ; [#uses=1 type=float] [debug line = 47:2]
  %dists_hw.addr = getelementptr inbounds float* %dists_hw, i32 %i4.cast1, !dbg !98 ; [#uses=1 type=float*] [debug line = 47:2]
  store float %dists_hw_tmp.load, float* %dists_hw.addr, align 4, !dbg !98 ; [debug line = 47:2]
  %13 = call i32 (...)* @_ssdm_op_SpecRegionEnd([12 x i8]* @.str9, i32 %tmp.4) nounwind, !dbg !99 ; [#uses=0 type=i32] [debug line = 48:5]
  %i.3 = add i11 %i4, 1, !dbg !100                ; [#uses=1 type=i11] [debug line = 45:31]
  call void @llvm.dbg.value(metadata !{i11 %i.3}, i64 0, metadata !101), !dbg !100 ; [debug line = 45:31] [debug variable = i]
  br label %.preheader, !dbg !100                 ; [debug line = 45:31]

; <label>:14                                      ; preds = %.preheader
  ret void, !dbg !102                             ; [debug line = 49:1]

branch1:                                          ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !103), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[1]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch2:                                          ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !104), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[2]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch3:                                          ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !105), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[3]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch4:                                          ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !106), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[4]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch5:                                          ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !107), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[5]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch6:                                          ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !108), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[6]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch7:                                          ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !109), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[7]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch8:                                          ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !110), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[8]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch9:                                          ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !111), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[9]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch10:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !112), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[10]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch11:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !113), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[11]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch12:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !114), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[12]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch13:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !115), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[13]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch14:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !116), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[14]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch15:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !117), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[15]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch16:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !118), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[16]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch17:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !119), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[17]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch18:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !120), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[18]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch19:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !121), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[19]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch20:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !122), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[20]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch21:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !123), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[21]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch22:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !124), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[22]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch23:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !125), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[23]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch24:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !126), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[24]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch25:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !127), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[25]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch26:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !128), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[26]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch27:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !129), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[27]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch28:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !130), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[28]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch29:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !131), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[29]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch30:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !132), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[30]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]

branch31:                                         ; preds = %6
  call void @llvm.dbg.value(metadata !{float %"movie_tmp[0]"}, i64 0, metadata !133), !dbg !78 ; [debug line = 26:2] [debug variable = movie_tmp[31]]
  br label %branch0, !dbg !78                     ; [debug line = 26:2]
}

; [#uses=1]
declare void @_ssdm_op_SpecTopModule(...)

; [#uses=4]
declare i32 @_ssdm_op_SpecRegionEnd(...)

; [#uses=4]
declare i32 @_ssdm_op_SpecRegionBegin(...)

; [#uses=4]
declare void @_ssdm_op_SpecPipeline(...) nounwind

; [#uses=4]
declare i32 @_ssdm_op_SpecLoopTripCount(...)

; [#uses=4]
declare void @_ssdm_op_SpecLoopName(...) nounwind

; [#uses=1]
declare void @_ssdm_op_SpecLatency(...) nounwind

; [#uses=2]
declare void @_ssdm_op_SpecInterface(...) nounwind

; [#uses=2]
declare void @_ssdm_op_SpecBitsMap(...)

; [#uses=1]
declare float @_ssdm_op_Mux.ap_auto.4float.i2(float, float, float, float, i2)

!llvm.dbg.cu = !{!0}
!opencl.kernels = !{!18}
!hls.encrypted.func = !{}
!llvm.map.gv = !{}

!0 = metadata !{i32 786449, i32 0, i32 4, metadata !"/home/harris/workspace/knn/Debug/_sds/vhls/calcDistancesHW/solution/.autopilot/db/calcDist.pragma.2.cpp", metadata !"/home/harris/workspace/knn/Debug/_sds/vhls", metadata !"clang version 3.1 ", i1 true, i1 false, metadata !"", i32 0, metadata !1, metadata !1, metadata !3, metadata !13} ; [ DW_TAG_compile_unit ]
!1 = metadata !{metadata !2}
!2 = metadata !{i32 0}
!3 = metadata !{metadata !4}
!4 = metadata !{metadata !5}
!5 = metadata !{i32 786478, i32 0, metadata !6, metadata !"calcDistancesHW", metadata !"calcDistancesHW", metadata !"_Z15calcDistancesHWPfS_", metadata !6, i32 4, metadata !7, i1 false, i1 true, i32 0, i32 0, null, i32 256, i1 false, void (float*, float*)* @calcDistancesHW, null, null, metadata !11, i32 5} ; [ DW_TAG_subprogram ]
!6 = metadata !{i32 786473, metadata !"/home/harris/workspace/knn/src/calcDist.cpp", metadata !"/home/harris/workspace/knn/Debug/_sds/vhls", null} ; [ DW_TAG_file_type ]
!7 = metadata !{i32 786453, i32 0, metadata !"", i32 0, i32 0, i64 0, i64 0, i64 0, i32 0, null, metadata !8, i32 0, i32 0} ; [ DW_TAG_subroutine_type ]
!8 = metadata !{null, metadata !9, metadata !9}
!9 = metadata !{i32 786447, null, metadata !"", null, i32 0, i64 32, i64 32, i64 0, i32 0, metadata !10} ; [ DW_TAG_pointer_type ]
!10 = metadata !{i32 786468, null, metadata !"float", null, i32 0, i64 32, i64 32, i64 0, i32 0, i32 4} ; [ DW_TAG_base_type ]
!11 = metadata !{metadata !12}
!12 = metadata !{i32 786468}                      ; [ DW_TAG_base_type ]
!13 = metadata !{metadata !14}
!14 = metadata !{metadata !15}
!15 = metadata !{i32 786484, i32 0, null, metadata !"signgam", metadata !"signgam", metadata !"", metadata !16, i32 823, metadata !17, i32 0, i32 1, null} ; [ DW_TAG_variable ]
!16 = metadata !{i32 786473, metadata !"/usr/include/math.h", metadata !"/home/harris/workspace/knn/Debug/_sds/vhls", null} ; [ DW_TAG_file_type ]
!17 = metadata !{i32 786468, null, metadata !"int", null, i32 0, i64 32, i64 32, i64 0, i32 0, i32 5} ; [ DW_TAG_base_type ]
!18 = metadata !{void (float*, float*)* @calcDistancesHW, metadata !19, metadata !20, metadata !21, metadata !22, metadata !23, metadata !24}
!19 = metadata !{metadata !"kernel_arg_addr_space", i32 1, i32 1}
!20 = metadata !{metadata !"kernel_arg_access_qual", metadata !"none", metadata !"none"}
!21 = metadata !{metadata !"kernel_arg_type", metadata !"float*", metadata !"float*"}
!22 = metadata !{metadata !"kernel_arg_type_qual", metadata !"", metadata !""}
!23 = metadata !{metadata !"kernel_arg_name", metadata !"data_hw", metadata !"dists_hw"}
!24 = metadata !{metadata !"reqd_work_group_size", i32 1, i32 1, i32 1}
!25 = metadata !{metadata !26}
!26 = metadata !{i32 0, i32 31, metadata !27}
!27 = metadata !{metadata !28}
!28 = metadata !{metadata !"data_hw", metadata !29, metadata !"float", i32 0, i32 31}
!29 = metadata !{metadata !30}
!30 = metadata !{i32 0, i32 0, i32 1}
!31 = metadata !{metadata !32}
!32 = metadata !{i32 0, i32 31, metadata !33}
!33 = metadata !{metadata !34}
!34 = metadata !{metadata !"dists_hw", metadata !29, metadata !"float", i32 0, i32 31}
!35 = metadata !{i32 786689, metadata !5, metadata !"data_hw", metadata !6, i32 16777220, metadata !9, i32 0, i32 0} ; [ DW_TAG_arg_variable ]
!36 = metadata !{i32 4, i32 29, metadata !5, null}
!37 = metadata !{i32 786689, metadata !5, metadata !"dists_hw", metadata !6, i32 33554436, metadata !9, i32 0, i32 0} ; [ DW_TAG_arg_variable ]
!38 = metadata !{i32 4, i32 45, metadata !5, null}
!39 = metadata !{i32 6, i32 1, metadata !40, null}
!40 = metadata !{i32 786443, metadata !5, i32 5, i32 1, metadata !6, i32 0} ; [ DW_TAG_lexical_block ]
!41 = metadata !{i32 790529, metadata !42, metadata !"data_hw_tmp[0]", null, i32 6, metadata !47, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!42 = metadata !{i32 786688, metadata !40, metadata !"data_hw_tmp", metadata !6, i32 6, metadata !43, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!43 = metadata !{i32 786433, null, metadata !"", null, i32 0, i64 1048576, i64 32, i32 0, i32 0, metadata !10, metadata !44, i32 0, i32 0} ; [ DW_TAG_array_type ]
!44 = metadata !{metadata !45, metadata !46}
!45 = metadata !{i32 786465, i64 0, i64 1023}     ; [ DW_TAG_subrange_type ]
!46 = metadata !{i32 786465, i64 0, i64 31}       ; [ DW_TAG_subrange_type ]
!47 = metadata !{i32 786433, null, metadata !"", null, i32 0, i64 262144, i64 32, i32 0, i32 0, metadata !10, metadata !44, i32 0, i32 0} ; [ DW_TAG_array_type ]
!48 = metadata !{i32 6, i32 11, metadata !40, null}
!49 = metadata !{i32 790529, metadata !42, metadata !"data_hw_tmp[1]", null, i32 6, metadata !47, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!50 = metadata !{i32 790529, metadata !42, metadata !"data_hw_tmp[2]", null, i32 6, metadata !47, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!51 = metadata !{i32 790529, metadata !42, metadata !"data_hw_tmp[3]", null, i32 6, metadata !47, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!52 = metadata !{i32 786688, metadata !40, metadata !"dists_hw_tmp", metadata !6, i32 8, metadata !53, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!53 = metadata !{i32 786433, null, metadata !"", null, i32 0, i64 32768, i64 32, i32 0, i32 0, metadata !10, metadata !54, i32 0, i32 0} ; [ DW_TAG_array_type ]
!54 = metadata !{metadata !45}
!55 = metadata !{i32 8, i32 11, metadata !40, null}
!56 = metadata !{i32 15, i32 19, metadata !57, null}
!57 = metadata !{i32 786443, metadata !40, i32 15, i32 5, metadata !6, i32 1} ; [ DW_TAG_lexical_block ]
!58 = metadata !{i32 24, i32 19, metadata !59, null}
!59 = metadata !{i32 786443, metadata !40, i32 24, i32 5, metadata !6, i32 5} ; [ DW_TAG_lexical_block ]
!60 = metadata !{i32 15, i32 37, metadata !61, null}
!61 = metadata !{i32 786443, metadata !57, i32 15, i32 36, metadata !6, i32 2} ; [ DW_TAG_lexical_block ]
!62 = metadata !{i32 16, i32 1, metadata !61, null}
!63 = metadata !{i32 19, i32 2, metadata !64, null}
!64 = metadata !{i32 786443, metadata !65, i32 17, i32 31, metadata !6, i32 4} ; [ DW_TAG_lexical_block ]
!65 = metadata !{i32 786443, metadata !61, i32 17, i32 2, metadata !6, i32 3} ; [ DW_TAG_lexical_block ]
!66 = metadata !{i32 21, i32 5, metadata !61, null}
!67 = metadata !{i32 15, i32 31, metadata !57, null}
!68 = metadata !{i32 786688, metadata !57, metadata !"i", metadata !6, i32 15, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!69 = metadata !{i32 30, i32 19, metadata !70, null}
!70 = metadata !{i32 786443, metadata !40, i32 30, i32 5, metadata !6, i32 7} ; [ DW_TAG_lexical_block ]
!71 = metadata !{i32 24, i32 35, metadata !72, null}
!72 = metadata !{i32 786443, metadata !59, i32 24, i32 34, metadata !6, i32 6} ; [ DW_TAG_lexical_block ]
!73 = metadata !{i32 25, i32 1, metadata !72, null}
!74 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[0]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!75 = metadata !{i32 786688, metadata !40, metadata !"movie_tmp", metadata !6, i32 7, metadata !76, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!76 = metadata !{i32 786433, null, metadata !"", null, i32 0, i64 1024, i64 32, i32 0, i32 0, metadata !10, metadata !77, i32 0, i32 0} ; [ DW_TAG_array_type ]
!77 = metadata !{metadata !46}
!78 = metadata !{i32 26, i32 2, metadata !72, null}
!79 = metadata !{i32 27, i32 5, metadata !72, null}
!80 = metadata !{i32 24, i32 29, metadata !59, null}
!81 = metadata !{i32 786688, metadata !59, metadata !"i", metadata !6, i32 24, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!82 = metadata !{i32 45, i32 19, metadata !83, null}
!83 = metadata !{i32 786443, metadata !40, i32 45, i32 5, metadata !6, i32 11} ; [ DW_TAG_lexical_block ]
!84 = metadata !{i32 30, i32 37, metadata !85, null}
!85 = metadata !{i32 786443, metadata !70, i32 30, i32 36, metadata !6, i32 8} ; [ DW_TAG_lexical_block ]
!86 = metadata !{i32 31, i32 1, metadata !85, null}
!87 = metadata !{i32 37, i32 47, metadata !88, null}
!88 = metadata !{i32 786443, metadata !89, i32 34, i32 38, metadata !6, i32 10} ; [ DW_TAG_lexical_block ]
!89 = metadata !{i32 786443, metadata !85, i32 34, i32 9, metadata !6, i32 9} ; [ DW_TAG_lexical_block ]
!90 = metadata !{i32 38, i32 13, metadata !88, null}
!91 = metadata !{i32 40, i32 27, metadata !85, null}
!92 = metadata !{i32 41, i32 5, metadata !85, null}
!93 = metadata !{i32 30, i32 31, metadata !70, null}
!94 = metadata !{i32 786688, metadata !70, metadata !"i", metadata !6, i32 30, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!95 = metadata !{i32 45, i32 37, metadata !96, null}
!96 = metadata !{i32 786443, metadata !83, i32 45, i32 36, metadata !6, i32 12} ; [ DW_TAG_lexical_block ]
!97 = metadata !{i32 46, i32 1, metadata !96, null}
!98 = metadata !{i32 47, i32 2, metadata !96, null}
!99 = metadata !{i32 48, i32 5, metadata !96, null}
!100 = metadata !{i32 45, i32 31, metadata !83, null}
!101 = metadata !{i32 786688, metadata !83, metadata !"i", metadata !6, i32 45, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!102 = metadata !{i32 49, i32 1, metadata !40, null}
!103 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[1]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!104 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[2]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!105 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[3]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!106 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[4]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!107 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[5]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!108 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[6]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!109 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[7]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!110 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[8]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!111 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[9]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!112 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[10]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!113 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[11]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!114 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[12]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!115 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[13]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!116 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[14]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!117 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[15]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!118 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[16]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!119 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[17]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!120 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[18]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!121 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[19]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!122 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[20]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!123 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[21]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!124 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[22]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!125 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[23]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!126 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[24]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!127 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[25]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!128 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[26]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!129 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[27]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!130 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[28]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!131 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[29]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!132 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[30]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!133 = metadata !{i32 790529, metadata !75, metadata !"movie_tmp[31]", null, i32 7, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
