; ModuleID = '/home/harris/workspace/knn/Debug/_sds/vhls/calcDistancesHW/solution/.autopilot/db/a.o.3.bc'
target datalayout = "e-p:32:32:32-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:32:64-f32:32:32-f64:32:64-v64:64:64-v128:128:128-a0:0:64-f80:32:32-n8:16:32-S128"
target triple = "i386-unknown-linux-gnu"

@calcDistancesHW_str = internal unnamed_addr constant [16 x i8] c"calcDistancesHW\00" ; [#uses=1 type=[16 x i8]*]
@p_str9 = private unnamed_addr constant [12 x i8] c"WRITE_DISTS\00", align 1 ; [#uses=3 type=[12 x i8]*]
@p_str7 = private unnamed_addr constant [14 x i8] c"COMPUTE_DISTS\00", align 1 ; [#uses=3 type=[14 x i8]*]
@p_str6 = private unnamed_addr constant [15 x i8] c"LOAD_MOVIE_TMP\00", align 1 ; [#uses=3 type=[15 x i8]*]
@p_str4 = private unnamed_addr constant [17 x i8] c"LOAD_DATA_HW_TMP\00", align 1 ; [#uses=3 type=[17 x i8]*]
@p_str1 = private unnamed_addr constant [8 x i8] c"ap_fifo\00", align 1 ; [#uses=2 type=[8 x i8]*]
@p_str = private unnamed_addr constant [1 x i8] zeroinitializer, align 1 ; [#uses=17 type=[1 x i8]*]

; [#uses=1]
declare float @llvm.sqrt.f32(float) nounwind readonly

; [#uses=1]
declare i6 @llvm.part.select.i6(i6, i32, i32) nounwind readnone

; [#uses=38]
declare void @llvm.dbg.value(metadata, i64, metadata) nounwind readnone

; [#uses=37]
declare void @llvm.dbg.declare(metadata, metadata) nounwind readnone

; [#uses=0]
define void @calcDistancesHW(float* %data_hw, float* %dists_hw) nounwind {
  call void (...)* @_ssdm_op_SpecBitsMap(float* %data_hw) nounwind, !map !7
  call void (...)* @_ssdm_op_SpecBitsMap(float* %dists_hw) nounwind, !map !13
  call void (...)* @_ssdm_op_SpecTopModule([16 x i8]* @calcDistancesHW_str) nounwind
  %data_hw_tmp_0 = alloca [8192 x float], align 4 ; [#uses=17 type=[8192 x float]*]
  %data_hw_tmp_1 = alloca [8192 x float], align 4 ; [#uses=17 type=[8192 x float]*]
  %data_hw_tmp_2 = alloca [8192 x float], align 4 ; [#uses=17 type=[8192 x float]*]
  %data_hw_tmp_3 = alloca [8192 x float], align 4 ; [#uses=17 type=[8192 x float]*]
  %dists_hw_tmp = alloca [1024 x float], align 4  ; [#uses=2 type=[1024 x float]*]
  call void @llvm.dbg.value(metadata !{float* %data_hw}, i64 0, metadata !17), !dbg !26 ; [debug line = 4:29] [debug variable = data_hw]
  call void @llvm.dbg.value(metadata !{float* %dists_hw}, i64 0, metadata !27), !dbg !28 ; [debug line = 4:45] [debug variable = dists_hw]
  call void (...)* @_ssdm_op_SpecLatency(i32 1, i32 65535, [1 x i8]* @p_str) nounwind, !dbg !29 ; [debug line = 6:1]
  call void (...)* @_ssdm_op_SpecInterface(float* %data_hw, [8 x i8]* @p_str1, i32 0, i32 0, [1 x i8]* @p_str, i32 0, i32 0, [1 x i8]* @p_str, [1 x i8]* @p_str, [1 x i8]* @p_str, i32 0, i32 0, i32 0, i32 0, [1 x i8]* @p_str, [1 x i8]* @p_str) nounwind, !dbg !29 ; [debug line = 6:1]
  call void (...)* @_ssdm_op_SpecInterface(float* %dists_hw, [8 x i8]* @p_str1, i32 0, i32 0, [1 x i8]* @p_str, i32 0, i32 0, [1 x i8]* @p_str, [1 x i8]* @p_str, [1 x i8]* @p_str, i32 0, i32 0, i32 0, i32 0, [1 x i8]* @p_str, [1 x i8]* @p_str) nounwind, !dbg !29 ; [debug line = 6:1]
  call void @llvm.dbg.declare(metadata !{[8192 x float]* %data_hw_tmp_0}, metadata !31), !dbg !38 ; [debug line = 6:11] [debug variable = data_hw_tmp[0]]
  call void @llvm.dbg.declare(metadata !{[8192 x float]* %data_hw_tmp_1}, metadata !39), !dbg !38 ; [debug line = 6:11] [debug variable = data_hw_tmp[1]]
  call void @llvm.dbg.declare(metadata !{[8192 x float]* %data_hw_tmp_2}, metadata !40), !dbg !38 ; [debug line = 6:11] [debug variable = data_hw_tmp[2]]
  call void @llvm.dbg.declare(metadata !{[8192 x float]* %data_hw_tmp_3}, metadata !41), !dbg !38 ; [debug line = 6:11] [debug variable = data_hw_tmp[3]]
  call void @llvm.dbg.declare(metadata !{[1024 x float]* %dists_hw_tmp}, metadata !42), !dbg !45 ; [debug line = 8:11] [debug variable = dists_hw_tmp]
  br label %1, !dbg !46                           ; [debug line = 15:19]

; <label>:1                                       ; preds = %2, %0
  %i = phi i11 [ 0, %0 ], [ %i_2, %2 ]            ; [#uses=3 type=i11]
  %exitcond5 = icmp eq i11 %i, -1024, !dbg !46    ; [#uses=1 type=i1] [debug line = 15:19]
  %i_2 = add i11 %i, 1, !dbg !48                  ; [#uses=1 type=i11] [debug line = 15:31]
  br i1 %exitcond5, label %.preheader7.preheader, label %2, !dbg !46 ; [debug line = 15:19]

.preheader7.preheader:                            ; preds = %1
  %movie_tmp_31 = alloca float                    ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_1 = alloca float                  ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_1}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_2 = alloca float                  ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_2}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_3 = alloca float                  ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_3}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_4 = alloca float                  ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_4}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_5 = alloca float                  ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_5}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_6 = alloca float                  ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_6}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_7 = alloca float                  ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_7}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_8 = alloca float                  ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_8}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_9 = alloca float                  ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_9}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_10 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_10}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_11 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_11}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_12 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_12}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_13 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_13}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_14 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_14}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_15 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_15}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_16 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_16}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_17 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_17}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_18 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_18}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_19 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_19}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_20 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_20}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_21 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_21}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_22 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_22}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_23 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_23}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_24 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_24}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_25 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_25}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_26 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_26}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_27 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_27}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_28 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_28}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_29 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_29}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_30 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_30}, metadata !49) ; [debug variable = movie_tmp[31]]
  %movie_tmp_31_31 = alloca float                 ; [#uses=2 type=float*]
  call void @llvm.dbg.declare(metadata !{float* %movie_tmp_31_31}, metadata !49) ; [debug variable = movie_tmp[31]]
  br label %.preheader7, !dbg !53                 ; [debug line = 24:19]

; <label>:2                                       ; preds = %1
  %tmp_5 = call i14 @_ssdm_op_BitConcatenate.i14.i11.i3(i11 %i, i3 0) ; [#uses=8 type=i14]
  %tmp_7 = zext i14 %tmp_5 to i32                 ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_7 ; [#uses=1 type=float*]
  %tmp_9 = or i14 %tmp_5, 1                       ; [#uses=1 type=i14]
  %tmp_s = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_9) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_1 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_s ; [#uses=1 type=float*]
  %tmp_10 = or i14 %tmp_5, 2                      ; [#uses=1 type=i14]
  %tmp_11 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_10) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_2 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_11 ; [#uses=1 type=float*]
  %tmp_12 = or i14 %tmp_5, 3                      ; [#uses=1 type=i14]
  %tmp_13 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_12) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_3 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_13 ; [#uses=1 type=float*]
  %tmp_14 = or i14 %tmp_5, 4                      ; [#uses=1 type=i14]
  %tmp_15 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_14) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_4 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_15 ; [#uses=1 type=float*]
  %tmp_16 = or i14 %tmp_5, 5                      ; [#uses=1 type=i14]
  %tmp_17 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_16) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_5 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_17 ; [#uses=1 type=float*]
  %tmp_18 = or i14 %tmp_5, 6                      ; [#uses=1 type=i14]
  %tmp_19 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_18) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_6 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_19 ; [#uses=1 type=float*]
  %tmp_20 = or i14 %tmp_5, 7                      ; [#uses=1 type=i14]
  %tmp_21 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_20) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_7 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_21 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_7 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_1 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_s ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_2 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_11 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_3 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_13 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_4 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_15 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_5 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_17 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_6 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_19 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_7 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_21 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_7 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_1 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_s ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_2 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_11 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_3 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_13 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_4 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_15 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_5 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_17 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_6 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_19 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_7 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_21 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_7 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_1 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_s ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_2 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_11 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_3 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_13 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_4 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_15 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_5 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_17 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_6 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_19 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_7 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_21 ; [#uses=1 type=float*]
  %empty = call i32 (...)* @_ssdm_op_SpecLoopTripCount(i64 1024, i64 1024, i64 1024) nounwind ; [#uses=0 type=i32]
  call void (...)* @_ssdm_op_SpecLoopName([17 x i8]* @p_str4) nounwind, !dbg !55 ; [debug line = 15:37]
  %tmp_1 = call i32 (...)* @_ssdm_op_SpecRegionBegin([17 x i8]* @p_str4) nounwind, !dbg !55 ; [#uses=1 type=i32] [debug line = 15:37]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, [1 x i8]* @p_str) nounwind, !dbg !57 ; [debug line = 16:1]
  %data_hw_read = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read, float* %data_hw_tmp_0_addr, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_1 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_1, float* %data_hw_tmp_1_addr, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_2 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_2, float* %data_hw_tmp_2_addr, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_3 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_3, float* %data_hw_tmp_3_addr, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_4 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_4, float* %data_hw_tmp_0_addr_1, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_5 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_5, float* %data_hw_tmp_1_addr_1, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_6 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_6, float* %data_hw_tmp_2_addr_1, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_7 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_7, float* %data_hw_tmp_3_addr_1, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_8 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_8, float* %data_hw_tmp_0_addr_2, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_9 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_9, float* %data_hw_tmp_1_addr_2, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_10 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_10, float* %data_hw_tmp_2_addr_2, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_11 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_11, float* %data_hw_tmp_3_addr_2, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_12 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_12, float* %data_hw_tmp_0_addr_3, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_13 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_13, float* %data_hw_tmp_1_addr_3, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_14 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_14, float* %data_hw_tmp_2_addr_3, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_15 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_15, float* %data_hw_tmp_3_addr_3, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_16 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_16, float* %data_hw_tmp_0_addr_4, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_17 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_17, float* %data_hw_tmp_1_addr_4, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_18 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_18, float* %data_hw_tmp_2_addr_4, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_19 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_19, float* %data_hw_tmp_3_addr_4, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_20 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_20, float* %data_hw_tmp_0_addr_5, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_21 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_21, float* %data_hw_tmp_1_addr_5, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_22 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_22, float* %data_hw_tmp_2_addr_5, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_23 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_23, float* %data_hw_tmp_3_addr_5, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_24 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_24, float* %data_hw_tmp_0_addr_6, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_25 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_25, float* %data_hw_tmp_1_addr_6, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_26 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_26, float* %data_hw_tmp_2_addr_6, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_27 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_27, float* %data_hw_tmp_3_addr_6, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_28 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_28, float* %data_hw_tmp_0_addr_7, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_29 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_29, float* %data_hw_tmp_1_addr_7, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_30 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_30, float* %data_hw_tmp_2_addr_7, align 4, !dbg !58 ; [debug line = 19:2]
  %data_hw_read_31 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind, !dbg !58 ; [#uses=1 type=float] [debug line = 19:2]
  store float %data_hw_read_31, float* %data_hw_tmp_3_addr_7, align 4, !dbg !58 ; [debug line = 19:2]
  %empty_6 = call i32 (...)* @_ssdm_op_SpecRegionEnd([17 x i8]* @p_str4, i32 %tmp_1) nounwind, !dbg !61 ; [#uses=0 type=i32] [debug line = 21:5]
  call void @llvm.dbg.value(metadata !{i11 %i_2}, i64 0, metadata !62), !dbg !48 ; [debug line = 15:31] [debug variable = i]
  br label %1, !dbg !48                           ; [debug line = 15:31]

.preheader7:                                      ; preds = %branch0, %.preheader7.preheader
  %i1 = phi i6 [ %i_1, %branch0 ], [ 0, %.preheader7.preheader ] ; [#uses=5 type=i6]
  %exitcond3 = icmp eq i6 %i1, -32, !dbg !53      ; [#uses=1 type=i1] [debug line = 24:19]
  %i_1 = add i6 %i1, 1, !dbg !64                  ; [#uses=1 type=i6] [debug line = 24:29]
  br i1 %exitcond3, label %.preheader6.preheader, label %3, !dbg !53 ; [debug line = 24:19]

.preheader6.preheader:                            ; preds = %.preheader7
  br label %.preheader6, !dbg !65                 ; [debug line = 30:19]

; <label>:3                                       ; preds = %.preheader7
  %empty_7 = call i32 (...)* @_ssdm_op_SpecLoopTripCount(i64 32, i64 32, i64 32) nounwind ; [#uses=0 type=i32]
  call void (...)* @_ssdm_op_SpecLoopName([15 x i8]* @p_str6) nounwind, !dbg !67 ; [debug line = 24:35]
  %tmp_2 = call i32 (...)* @_ssdm_op_SpecRegionBegin([15 x i8]* @p_str6) nounwind, !dbg !67 ; [#uses=1 type=i32] [debug line = 24:35]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, [1 x i8]* @p_str) nounwind, !dbg !69 ; [debug line = 25:1]
  %tmp = trunc i6 %i1 to i2                       ; [#uses=1 type=i2]
  %newIndex = call i4 @_ssdm_op_PartSelect.i4.i6.i32.i32(i6 %i1, i32 2, i32 5) ; [#uses=1 type=i4]
  %newIndex_cast = zext i4 %newIndex to i32       ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_16 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %newIndex_cast ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_16 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %newIndex_cast ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_16 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %newIndex_cast ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_16 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %newIndex_cast ; [#uses=1 type=float*]
  %data_hw_tmp_0_load_8 = load float* %data_hw_tmp_0_addr_16, align 4 ; [#uses=1 type=float]
  %data_hw_tmp_1_load_8 = load float* %data_hw_tmp_1_addr_16, align 4 ; [#uses=1 type=float]
  %data_hw_tmp_2_load_8 = load float* %data_hw_tmp_2_addr_16, align 4 ; [#uses=1 type=float]
  %data_hw_tmp_3_load_8 = load float* %data_hw_tmp_3_addr_16, align 4 ; [#uses=1 type=float]
  %movie_tmp_0 = call float @_ssdm_op_Mux.ap_auto.4float.i2(float %data_hw_tmp_0_load_8, float %data_hw_tmp_1_load_8, float %data_hw_tmp_2_load_8, float %data_hw_tmp_3_load_8, i2 %tmp) nounwind ; [#uses=32 type=float]
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !70), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[0]]
  %tmp_22 = trunc i6 %i1 to i5                    ; [#uses=1 type=i5]
  switch i5 %tmp_22, label %branch31 [
    i5 0, label %branch0.pre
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
  ], !dbg !71                                     ; [debug line = 26:2]

branch0.pre:                                      ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31, !dbg !71 ; [debug line = 26:2]
  br label %branch0

branch0:                                          ; preds = %branch31, %branch30, %branch29, %branch28, %branch27, %branch26, %branch25, %branch24, %branch23, %branch22, %branch21, %branch20, %branch19, %branch18, %branch17, %branch16, %branch15, %branch14, %branch13, %branch12, %branch11, %branch10, %branch9, %branch8, %branch7, %branch6, %branch5, %branch4, %branch3, %branch2, %branch1, %branch0.pre
  %empty_8 = call i32 (...)* @_ssdm_op_SpecRegionEnd([15 x i8]* @p_str6, i32 %tmp_2) nounwind, !dbg !72 ; [#uses=0 type=i32] [debug line = 27:5]
  call void @llvm.dbg.value(metadata !{i6 %i_1}, i64 0, metadata !73), !dbg !64 ; [debug line = 24:29] [debug variable = i]
  br label %.preheader7, !dbg !64                 ; [debug line = 24:29]

.preheader6:                                      ; preds = %4, %.preheader6.preheader
  %i2 = phi i11 [ %i_4, %4 ], [ 0, %.preheader6.preheader ] ; [#uses=4 type=i11]
  %exitcond2 = icmp eq i11 %i2, -1024, !dbg !65   ; [#uses=1 type=i1] [debug line = 30:19]
  %i_4 = add i11 %i2, 1, !dbg !74                 ; [#uses=1 type=i11] [debug line = 30:31]
  br i1 %exitcond2, label %.preheader.preheader, label %4, !dbg !65 ; [debug line = 30:19]

.preheader.preheader:                             ; preds = %.preheader6
  br label %.preheader, !dbg !75                  ; [debug line = 45:19]

; <label>:4                                       ; preds = %.preheader6
  %movie_tmp_31_load = load float* %movie_tmp_31, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_1_load = load float* %movie_tmp_31_1, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_2_load = load float* %movie_tmp_31_2, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_3_load = load float* %movie_tmp_31_3, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_4_load = load float* %movie_tmp_31_4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_5_load = load float* %movie_tmp_31_5, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_6_load = load float* %movie_tmp_31_6, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_7_load = load float* %movie_tmp_31_7, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_8_load = load float* %movie_tmp_31_8, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_9_load = load float* %movie_tmp_31_9, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_10_loa = load float* %movie_tmp_31_10, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_11_loa = load float* %movie_tmp_31_11, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_12_loa = load float* %movie_tmp_31_12, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_13_loa = load float* %movie_tmp_31_13, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_14_loa = load float* %movie_tmp_31_14, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_15_loa = load float* %movie_tmp_31_15, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_16_loa = load float* %movie_tmp_31_16, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_17_loa = load float* %movie_tmp_31_17, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_18_loa = load float* %movie_tmp_31_18, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_19_loa = load float* %movie_tmp_31_19, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_20_loa = load float* %movie_tmp_31_20, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_21_loa = load float* %movie_tmp_31_21, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_22_loa = load float* %movie_tmp_31_22, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_23_loa = load float* %movie_tmp_31_23, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_24_loa = load float* %movie_tmp_31_24, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_25_loa = load float* %movie_tmp_31_25, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_26_loa = load float* %movie_tmp_31_26, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_27_loa = load float* %movie_tmp_31_27, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_28_loa = load float* %movie_tmp_31_28, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_29_loa = load float* %movie_tmp_31_29, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_30_loa = load float* %movie_tmp_31_30, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %movie_tmp_31_31_loa = load float* %movie_tmp_31_31, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %i2_cast2 = zext i11 %i2 to i32, !dbg !65       ; [#uses=1 type=i32] [debug line = 30:19]
  %tmp_23 = call i14 @_ssdm_op_BitConcatenate.i14.i11.i3(i11 %i2, i3 0) ; [#uses=8 type=i14]
  %tmp_24 = zext i14 %tmp_23 to i32               ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_8 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_24 ; [#uses=1 type=float*]
  %tmp_25 = or i14 %tmp_23, 1                     ; [#uses=1 type=i14]
  %tmp_26 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_25) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_9 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_26 ; [#uses=1 type=float*]
  %tmp_27 = or i14 %tmp_23, 2                     ; [#uses=1 type=i14]
  %tmp_28 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_27) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_10 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_28 ; [#uses=1 type=float*]
  %tmp_29 = or i14 %tmp_23, 3                     ; [#uses=1 type=i14]
  %tmp_30 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_29) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_11 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_30 ; [#uses=1 type=float*]
  %tmp_31 = or i14 %tmp_23, 4                     ; [#uses=1 type=i14]
  %tmp_32 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_31) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_12 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_32 ; [#uses=1 type=float*]
  %tmp_33 = or i14 %tmp_23, 5                     ; [#uses=1 type=i14]
  %tmp_34 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_33) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_13 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_34 ; [#uses=1 type=float*]
  %tmp_35 = or i14 %tmp_23, 6                     ; [#uses=1 type=i14]
  %tmp_36 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_35) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_14 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_36 ; [#uses=1 type=float*]
  %tmp_37 = or i14 %tmp_23, 7                     ; [#uses=1 type=i14]
  %tmp_38 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_37) ; [#uses=4 type=i32]
  %data_hw_tmp_0_addr_15 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_38 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_8 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_24 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_9 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_26 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_10 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_28 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_11 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_30 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_12 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_32 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_13 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_34 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_14 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_36 ; [#uses=1 type=float*]
  %data_hw_tmp_1_addr_15 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_38 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_8 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_24 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_9 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_26 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_10 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_28 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_11 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_30 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_12 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_32 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_13 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_34 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_14 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_36 ; [#uses=1 type=float*]
  %data_hw_tmp_2_addr_15 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_38 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_8 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_24 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_9 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_26 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_10 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_28 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_11 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_30 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_12 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_32 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_13 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_34 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_14 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_36 ; [#uses=1 type=float*]
  %data_hw_tmp_3_addr_15 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_38 ; [#uses=1 type=float*]
  %empty_9 = call i32 (...)* @_ssdm_op_SpecLoopTripCount(i64 1024, i64 1024, i64 1024) nounwind ; [#uses=0 type=i32]
  call void (...)* @_ssdm_op_SpecLoopName([14 x i8]* @p_str7) nounwind, !dbg !81 ; [debug line = 30:37]
  %tmp_3 = call i32 (...)* @_ssdm_op_SpecRegionBegin([14 x i8]* @p_str7) nounwind, !dbg !81 ; [#uses=1 type=i32] [debug line = 30:37]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, [1 x i8]* @p_str) nounwind, !dbg !82 ; [debug line = 31:1]
  %data_hw_tmp_0_load = load float* %data_hw_tmp_0_addr_8, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff = fsub float %data_hw_tmp_0_load, %movie_tmp_31_load, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8 = fmul float %diff, %diff, !dbg !83      ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1 = fadd float %tmp_8, 0.000000e+00, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_1_load = load float* %data_hw_tmp_1_addr_8, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_1 = fsub float %data_hw_tmp_1_load, %movie_tmp_31_1_load, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_1 = fmul float %diff_1, %diff_1, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_1 = fadd float %sum_1, %tmp_8_1, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_2_load = load float* %data_hw_tmp_2_addr_8, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_2 = fsub float %data_hw_tmp_2_load, %movie_tmp_31_2_load, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_2 = fmul float %diff_2, %diff_2, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_2 = fadd float %sum_1_1, %tmp_8_2, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_3_load = load float* %data_hw_tmp_3_addr_8, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_3 = fsub float %data_hw_tmp_3_load, %movie_tmp_31_3_load, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_3 = fmul float %diff_3, %diff_3, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_3 = fadd float %sum_1_2, %tmp_8_3, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_0_load_1 = load float* %data_hw_tmp_0_addr_9, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_4 = fsub float %data_hw_tmp_0_load_1, %movie_tmp_31_4_load, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_4 = fmul float %diff_4, %diff_4, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_4 = fadd float %sum_1_3, %tmp_8_4, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_1_load_1 = load float* %data_hw_tmp_1_addr_9, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_5 = fsub float %data_hw_tmp_1_load_1, %movie_tmp_31_5_load, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_5 = fmul float %diff_5, %diff_5, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_5 = fadd float %sum_1_4, %tmp_8_5, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_2_load_1 = load float* %data_hw_tmp_2_addr_9, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_6 = fsub float %data_hw_tmp_2_load_1, %movie_tmp_31_6_load, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_6 = fmul float %diff_6, %diff_6, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_6 = fadd float %sum_1_5, %tmp_8_6, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_3_load_1 = load float* %data_hw_tmp_3_addr_9, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_7 = fsub float %data_hw_tmp_3_load_1, %movie_tmp_31_7_load, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_7 = fmul float %diff_7, %diff_7, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_7 = fadd float %sum_1_6, %tmp_8_7, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_0_load_2 = load float* %data_hw_tmp_0_addr_10, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_8 = fsub float %data_hw_tmp_0_load_2, %movie_tmp_31_8_load, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_8 = fmul float %diff_8, %diff_8, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_8 = fadd float %sum_1_7, %tmp_8_8, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_1_load_2 = load float* %data_hw_tmp_1_addr_10, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_9 = fsub float %data_hw_tmp_1_load_2, %movie_tmp_31_9_load, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_9 = fmul float %diff_9, %diff_9, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_9 = fadd float %sum_1_8, %tmp_8_9, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_2_load_2 = load float* %data_hw_tmp_2_addr_10, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_s = fsub float %data_hw_tmp_2_load_2, %movie_tmp_31_10_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_s = fmul float %diff_s, %diff_s, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_s = fadd float %sum_1_9, %tmp_8_s, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_3_load_2 = load float* %data_hw_tmp_3_addr_10, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_10 = fsub float %data_hw_tmp_3_load_2, %movie_tmp_31_11_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_10 = fmul float %diff_10, %diff_10, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_10 = fadd float %sum_1_s, %tmp_8_10, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_0_load_3 = load float* %data_hw_tmp_0_addr_11, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_11 = fsub float %data_hw_tmp_0_load_3, %movie_tmp_31_12_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_11 = fmul float %diff_11, %diff_11, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_11 = fadd float %sum_1_10, %tmp_8_11, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_1_load_3 = load float* %data_hw_tmp_1_addr_11, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_12 = fsub float %data_hw_tmp_1_load_3, %movie_tmp_31_13_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_12 = fmul float %diff_12, %diff_12, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_12 = fadd float %sum_1_11, %tmp_8_12, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_2_load_3 = load float* %data_hw_tmp_2_addr_11, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_13 = fsub float %data_hw_tmp_2_load_3, %movie_tmp_31_14_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_13 = fmul float %diff_13, %diff_13, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_13 = fadd float %sum_1_12, %tmp_8_13, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_3_load_3 = load float* %data_hw_tmp_3_addr_11, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_14 = fsub float %data_hw_tmp_3_load_3, %movie_tmp_31_15_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_14 = fmul float %diff_14, %diff_14, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_14 = fadd float %sum_1_13, %tmp_8_14, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_0_load_4 = load float* %data_hw_tmp_0_addr_12, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_15 = fsub float %data_hw_tmp_0_load_4, %movie_tmp_31_16_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_15 = fmul float %diff_15, %diff_15, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_15 = fadd float %sum_1_14, %tmp_8_15, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_1_load_4 = load float* %data_hw_tmp_1_addr_12, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_16 = fsub float %data_hw_tmp_1_load_4, %movie_tmp_31_17_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_16 = fmul float %diff_16, %diff_16, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_16 = fadd float %sum_1_15, %tmp_8_16, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_2_load_4 = load float* %data_hw_tmp_2_addr_12, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_17 = fsub float %data_hw_tmp_2_load_4, %movie_tmp_31_18_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_17 = fmul float %diff_17, %diff_17, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_17 = fadd float %sum_1_16, %tmp_8_17, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_3_load_4 = load float* %data_hw_tmp_3_addr_12, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_18 = fsub float %data_hw_tmp_3_load_4, %movie_tmp_31_19_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_18 = fmul float %diff_18, %diff_18, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_18 = fadd float %sum_1_17, %tmp_8_18, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_0_load_5 = load float* %data_hw_tmp_0_addr_13, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_19 = fsub float %data_hw_tmp_0_load_5, %movie_tmp_31_20_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_19 = fmul float %diff_19, %diff_19, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_19 = fadd float %sum_1_18, %tmp_8_19, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_1_load_5 = load float* %data_hw_tmp_1_addr_13, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_20 = fsub float %data_hw_tmp_1_load_5, %movie_tmp_31_21_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_20 = fmul float %diff_20, %diff_20, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_20 = fadd float %sum_1_19, %tmp_8_20, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_2_load_5 = load float* %data_hw_tmp_2_addr_13, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_21 = fsub float %data_hw_tmp_2_load_5, %movie_tmp_31_22_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_21 = fmul float %diff_21, %diff_21, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_21 = fadd float %sum_1_20, %tmp_8_21, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_3_load_5 = load float* %data_hw_tmp_3_addr_13, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_22 = fsub float %data_hw_tmp_3_load_5, %movie_tmp_31_23_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_22 = fmul float %diff_22, %diff_22, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_22 = fadd float %sum_1_21, %tmp_8_22, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_0_load_6 = load float* %data_hw_tmp_0_addr_14, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_23 = fsub float %data_hw_tmp_0_load_6, %movie_tmp_31_24_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_23 = fmul float %diff_23, %diff_23, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_23 = fadd float %sum_1_22, %tmp_8_23, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_1_load_6 = load float* %data_hw_tmp_1_addr_14, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_24 = fsub float %data_hw_tmp_1_load_6, %movie_tmp_31_25_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_24 = fmul float %diff_24, %diff_24, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_24 = fadd float %sum_1_23, %tmp_8_24, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_2_load_6 = load float* %data_hw_tmp_2_addr_14, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_25 = fsub float %data_hw_tmp_2_load_6, %movie_tmp_31_26_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_25 = fmul float %diff_25, %diff_25, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_25 = fadd float %sum_1_24, %tmp_8_25, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_3_load_6 = load float* %data_hw_tmp_3_addr_14, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_26 = fsub float %data_hw_tmp_3_load_6, %movie_tmp_31_27_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_26 = fmul float %diff_26, %diff_26, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_26 = fadd float %sum_1_25, %tmp_8_26, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_0_load_7 = load float* %data_hw_tmp_0_addr_15, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_27 = fsub float %data_hw_tmp_0_load_7, %movie_tmp_31_28_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_27 = fmul float %diff_27, %diff_27, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_27 = fadd float %sum_1_26, %tmp_8_27, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_1_load_7 = load float* %data_hw_tmp_1_addr_15, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_28 = fsub float %data_hw_tmp_1_load_7, %movie_tmp_31_29_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_28 = fmul float %diff_28, %diff_28, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_28 = fadd float %sum_1_27, %tmp_8_28, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_2_load_7 = load float* %data_hw_tmp_2_addr_15, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_29 = fsub float %data_hw_tmp_2_load_7, %movie_tmp_31_30_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_29 = fmul float %diff_29, %diff_29, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_29 = fadd float %sum_1_28, %tmp_8_29, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %data_hw_tmp_3_load_7 = load float* %data_hw_tmp_3_addr_15, align 4, !dbg !77 ; [#uses=1 type=float] [debug line = 37:47]
  %diff_30 = fsub float %data_hw_tmp_3_load_7, %movie_tmp_31_31_loa, !dbg !77 ; [#uses=2 type=float] [debug line = 37:47]
  %tmp_8_30 = fmul float %diff_30, %diff_30, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %sum_1_30 = fadd float %sum_1_29, %tmp_8_30, !dbg !83 ; [#uses=1 type=float] [debug line = 38:13]
  %tmp_6 = call float @llvm.sqrt.f32(float %sum_1_30), !dbg !84 ; [#uses=1 type=float] [debug line = 40:27]
  %dists_hw_tmp_addr_1 = getelementptr inbounds [1024 x float]* %dists_hw_tmp, i32 0, i32 %i2_cast2, !dbg !84 ; [#uses=1 type=float*] [debug line = 40:27]
  store float %tmp_6, float* %dists_hw_tmp_addr_1, align 4, !dbg !84 ; [debug line = 40:27]
  %empty_10 = call i32 (...)* @_ssdm_op_SpecRegionEnd([14 x i8]* @p_str7, i32 %tmp_3) nounwind, !dbg !85 ; [#uses=0 type=i32] [debug line = 41:5]
  call void @llvm.dbg.value(metadata !{i11 %i_4}, i64 0, metadata !86), !dbg !74 ; [debug line = 30:31] [debug variable = i]
  br label %.preheader6, !dbg !74                 ; [debug line = 30:31]

.preheader:                                       ; preds = %5, %.preheader.preheader
  %i4 = phi i11 [ %i_3, %5 ], [ 0, %.preheader.preheader ] ; [#uses=3 type=i11]
  %exitcond = icmp eq i11 %i4, -1024, !dbg !75    ; [#uses=1 type=i1] [debug line = 45:19]
  %i_3 = add i11 %i4, 1, !dbg !87                 ; [#uses=1 type=i11] [debug line = 45:31]
  br i1 %exitcond, label %6, label %5, !dbg !75   ; [debug line = 45:19]

; <label>:5                                       ; preds = %.preheader
  %i4_cast1 = zext i11 %i4 to i32, !dbg !75       ; [#uses=1 type=i32] [debug line = 45:19]
  %empty_11 = call i32 (...)* @_ssdm_op_SpecLoopTripCount(i64 1024, i64 1024, i64 1024) nounwind ; [#uses=0 type=i32]
  call void (...)* @_ssdm_op_SpecLoopName([12 x i8]* @p_str9) nounwind, !dbg !88 ; [debug line = 45:37]
  %tmp_4 = call i32 (...)* @_ssdm_op_SpecRegionBegin([12 x i8]* @p_str9) nounwind, !dbg !88 ; [#uses=1 type=i32] [debug line = 45:37]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, [1 x i8]* @p_str) nounwind, !dbg !90 ; [debug line = 46:1]
  %dists_hw_tmp_addr = getelementptr inbounds [1024 x float]* %dists_hw_tmp, i32 0, i32 %i4_cast1, !dbg !91 ; [#uses=1 type=float*] [debug line = 47:2]
  %dists_hw_tmp_load = load float* %dists_hw_tmp_addr, align 4, !dbg !91 ; [#uses=1 type=float] [debug line = 47:2]
  call void @_ssdm_op_Write.ap_fifo.floatP(float* %dists_hw, float %dists_hw_tmp_load) nounwind, !dbg !91 ; [debug line = 47:2]
  %empty_12 = call i32 (...)* @_ssdm_op_SpecRegionEnd([12 x i8]* @p_str9, i32 %tmp_4) nounwind, !dbg !92 ; [#uses=0 type=i32] [debug line = 48:5]
  call void @llvm.dbg.value(metadata !{i11 %i_3}, i64 0, metadata !93), !dbg !87 ; [debug line = 45:31] [debug variable = i]
  br label %.preheader, !dbg !87                  ; [debug line = 45:31]

; <label>:6                                       ; preds = %.preheader
  ret void, !dbg !94                              ; [debug line = 49:1]

branch1:                                          ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !95), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[1]]
  store float %movie_tmp_0, float* %movie_tmp_31_1, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch2:                                          ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !96), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[2]]
  store float %movie_tmp_0, float* %movie_tmp_31_2, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch3:                                          ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !97), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[3]]
  store float %movie_tmp_0, float* %movie_tmp_31_3, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch4:                                          ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !98), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[4]]
  store float %movie_tmp_0, float* %movie_tmp_31_4, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch5:                                          ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !99), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[5]]
  store float %movie_tmp_0, float* %movie_tmp_31_5, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch6:                                          ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !100), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[6]]
  store float %movie_tmp_0, float* %movie_tmp_31_6, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch7:                                          ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !101), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[7]]
  store float %movie_tmp_0, float* %movie_tmp_31_7, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch8:                                          ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !102), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[8]]
  store float %movie_tmp_0, float* %movie_tmp_31_8, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch9:                                          ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !103), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[9]]
  store float %movie_tmp_0, float* %movie_tmp_31_9, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch10:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !104), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[10]]
  store float %movie_tmp_0, float* %movie_tmp_31_10, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch11:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !105), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[11]]
  store float %movie_tmp_0, float* %movie_tmp_31_11, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch12:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !106), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[12]]
  store float %movie_tmp_0, float* %movie_tmp_31_12, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch13:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !107), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[13]]
  store float %movie_tmp_0, float* %movie_tmp_31_13, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch14:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !108), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[14]]
  store float %movie_tmp_0, float* %movie_tmp_31_14, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch15:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !109), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[15]]
  store float %movie_tmp_0, float* %movie_tmp_31_15, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch16:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !110), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[16]]
  store float %movie_tmp_0, float* %movie_tmp_31_16, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch17:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !111), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[17]]
  store float %movie_tmp_0, float* %movie_tmp_31_17, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch18:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !112), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[18]]
  store float %movie_tmp_0, float* %movie_tmp_31_18, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch19:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !113), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[19]]
  store float %movie_tmp_0, float* %movie_tmp_31_19, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch20:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !114), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[20]]
  store float %movie_tmp_0, float* %movie_tmp_31_20, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch21:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !115), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[21]]
  store float %movie_tmp_0, float* %movie_tmp_31_21, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch22:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !116), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[22]]
  store float %movie_tmp_0, float* %movie_tmp_31_22, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch23:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !117), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[23]]
  store float %movie_tmp_0, float* %movie_tmp_31_23, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch24:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !118), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[24]]
  store float %movie_tmp_0, float* %movie_tmp_31_24, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch25:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !119), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[25]]
  store float %movie_tmp_0, float* %movie_tmp_31_25, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch26:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !120), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[26]]
  store float %movie_tmp_0, float* %movie_tmp_31_26, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch27:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !121), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[27]]
  store float %movie_tmp_0, float* %movie_tmp_31_27, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch28:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !122), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[28]]
  store float %movie_tmp_0, float* %movie_tmp_31_28, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch29:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !123), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[29]]
  store float %movie_tmp_0, float* %movie_tmp_31_29, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch30:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !124), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[30]]
  store float %movie_tmp_0, float* %movie_tmp_31_30, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]

branch31:                                         ; preds = %3
  call void @llvm.dbg.value(metadata !{float %movie_tmp_0}, i64 0, metadata !49), !dbg !71 ; [debug line = 26:2] [debug variable = movie_tmp[31]]
  store float %movie_tmp_0, float* %movie_tmp_31_31, !dbg !71 ; [debug line = 26:2]
  br label %branch0, !dbg !71                     ; [debug line = 26:2]
}

; [#uses=1]
define weak void @_ssdm_op_Write.ap_fifo.floatP(float*, float) {
entry:
  %empty = call float @_autotb_FifoWrite_float(float* %0, float %1) ; [#uses=0 type=float]
  ret void
}

; [#uses=1]
define weak void @_ssdm_op_SpecTopModule(...) {
entry:
  ret void
}

; [#uses=4]
define weak i32 @_ssdm_op_SpecRegionEnd(...) {
entry:
  ret i32 0
}

; [#uses=4]
define weak i32 @_ssdm_op_SpecRegionBegin(...) {
entry:
  ret i32 0
}

; [#uses=4]
define weak void @_ssdm_op_SpecPipeline(...) nounwind {
entry:
  ret void
}

; [#uses=4]
define weak i32 @_ssdm_op_SpecLoopTripCount(...) {
entry:
  ret i32 0
}

; [#uses=4]
define weak void @_ssdm_op_SpecLoopName(...) nounwind {
entry:
  ret void
}

; [#uses=1]
define weak void @_ssdm_op_SpecLatency(...) nounwind {
entry:
  ret void
}

; [#uses=2]
define weak void @_ssdm_op_SpecInterface(...) nounwind {
entry:
  ret void
}

; [#uses=2]
define weak void @_ssdm_op_SpecBitsMap(...) {
entry:
  ret void
}

; [#uses=32]
define weak float @_ssdm_op_Read.ap_fifo.floatP(float*) {
entry:
  %empty = call float @_autotb_FifoRead_float(float* %0) ; [#uses=1 type=float]
  ret float %empty
}

; [#uses=0]
declare i5 @_ssdm_op_PartSelect.i5.i6.i32.i32(i6, i32, i32) nounwind readnone

; [#uses=1]
define weak i4 @_ssdm_op_PartSelect.i4.i6.i32.i32(i6, i32, i32) nounwind readnone {
entry:
  %empty = call i6 @llvm.part.select.i6(i6 %0, i32 %1, i32 %2) ; [#uses=1 type=i6]
  %empty_13 = trunc i6 %empty to i4               ; [#uses=1 type=i4]
  ret i4 %empty_13
}

; [#uses=0]
declare i2 @_ssdm_op_PartSelect.i2.i6.i32.i32(i6, i32, i32) nounwind readnone

; [#uses=1]
define weak float @_ssdm_op_Mux.ap_auto.4float.i2(float, float, float, float, i2) {
entry:
  switch i2 %4, label %case3 [
    i2 0, label %case0
    i2 1, label %case1
    i2 -2, label %case2
  ]

case0:                                            ; preds = %case3, %case2, %case1, %entry
  %merge = phi float [ %0, %entry ], [ %1, %case1 ], [ %2, %case2 ], [ %3, %case3 ] ; [#uses=1 type=float]
  ret float %merge

case1:                                            ; preds = %entry
  br label %case0

case2:                                            ; preds = %entry
  br label %case0

case3:                                            ; preds = %entry
  br label %case0
}

; [#uses=14]
define weak i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18, i14) nounwind readnone {
entry:
  %empty = zext i18 %0 to i32                     ; [#uses=1 type=i32]
  %empty_14 = zext i14 %1 to i32                  ; [#uses=1 type=i32]
  %empty_15 = shl i32 %empty, 14                  ; [#uses=1 type=i32]
  %empty_16 = or i32 %empty_15, %empty_14         ; [#uses=1 type=i32]
  ret i32 %empty_16
}

; [#uses=2]
define weak i14 @_ssdm_op_BitConcatenate.i14.i11.i3(i11, i3) nounwind readnone {
entry:
  %empty = zext i11 %0 to i14                     ; [#uses=1 type=i14]
  %empty_17 = zext i3 %1 to i14                   ; [#uses=1 type=i14]
  %empty_18 = shl i14 %empty, 3                   ; [#uses=1 type=i14]
  %empty_19 = or i14 %empty_18, %empty_17         ; [#uses=1 type=i14]
  ret i14 %empty_19
}

; [#uses=1]
declare float @_autotb_FifoWrite_float(float*, float)

; [#uses=1]
declare float @_autotb_FifoRead_float(float*)

!opencl.kernels = !{!0}
!hls.encrypted.func = !{}
!llvm.map.gv = !{}

!0 = metadata !{void (float*, float*)* @calcDistancesHW, metadata !1, metadata !2, metadata !3, metadata !4, metadata !5, metadata !6}
!1 = metadata !{metadata !"kernel_arg_addr_space", i32 1, i32 1}
!2 = metadata !{metadata !"kernel_arg_access_qual", metadata !"none", metadata !"none"}
!3 = metadata !{metadata !"kernel_arg_type", metadata !"float*", metadata !"float*"}
!4 = metadata !{metadata !"kernel_arg_type_qual", metadata !"", metadata !""}
!5 = metadata !{metadata !"kernel_arg_name", metadata !"data_hw", metadata !"dists_hw"}
!6 = metadata !{metadata !"reqd_work_group_size", i32 1, i32 1, i32 1}
!7 = metadata !{metadata !8}
!8 = metadata !{i32 0, i32 31, metadata !9}
!9 = metadata !{metadata !10}
!10 = metadata !{metadata !"data_hw", metadata !11, metadata !"float", i32 0, i32 31}
!11 = metadata !{metadata !12}
!12 = metadata !{i32 0, i32 0, i32 1}
!13 = metadata !{metadata !14}
!14 = metadata !{i32 0, i32 31, metadata !15}
!15 = metadata !{metadata !16}
!16 = metadata !{metadata !"dists_hw", metadata !11, metadata !"float", i32 0, i32 31}
!17 = metadata !{i32 786689, metadata !18, metadata !"data_hw", metadata !19, i32 16777220, metadata !22, i32 0, i32 0} ; [ DW_TAG_arg_variable ]
!18 = metadata !{i32 786478, i32 0, metadata !19, metadata !"calcDistancesHW", metadata !"calcDistancesHW", metadata !"_Z15calcDistancesHWPfS_", metadata !19, i32 4, metadata !20, i1 false, i1 true, i32 0, i32 0, null, i32 256, i1 false, void (float*, float*)* @calcDistancesHW, null, null, metadata !24, i32 5} ; [ DW_TAG_subprogram ]
!19 = metadata !{i32 786473, metadata !"/home/harris/workspace/knn/src/calcDist.cpp", metadata !"/home/harris/workspace/knn/Debug/_sds/vhls", null} ; [ DW_TAG_file_type ]
!20 = metadata !{i32 786453, i32 0, metadata !"", i32 0, i32 0, i64 0, i64 0, i64 0, i32 0, null, metadata !21, i32 0, i32 0} ; [ DW_TAG_subroutine_type ]
!21 = metadata !{null, metadata !22, metadata !22}
!22 = metadata !{i32 786447, null, metadata !"", null, i32 0, i64 32, i64 32, i64 0, i32 0, metadata !23} ; [ DW_TAG_pointer_type ]
!23 = metadata !{i32 786468, null, metadata !"float", null, i32 0, i64 32, i64 32, i64 0, i32 0, i32 4} ; [ DW_TAG_base_type ]
!24 = metadata !{metadata !25}
!25 = metadata !{i32 786468}                      ; [ DW_TAG_base_type ]
!26 = metadata !{i32 4, i32 29, metadata !18, null}
!27 = metadata !{i32 786689, metadata !18, metadata !"dists_hw", metadata !19, i32 33554436, metadata !22, i32 0, i32 0} ; [ DW_TAG_arg_variable ]
!28 = metadata !{i32 4, i32 45, metadata !18, null}
!29 = metadata !{i32 6, i32 1, metadata !30, null}
!30 = metadata !{i32 786443, metadata !18, i32 5, i32 1, metadata !19, i32 0} ; [ DW_TAG_lexical_block ]
!31 = metadata !{i32 790529, metadata !32, metadata !"data_hw_tmp[0]", null, i32 6, metadata !37, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!32 = metadata !{i32 786688, metadata !30, metadata !"data_hw_tmp", metadata !19, i32 6, metadata !33, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!33 = metadata !{i32 786433, null, metadata !"", null, i32 0, i64 1048576, i64 32, i32 0, i32 0, metadata !23, metadata !34, i32 0, i32 0} ; [ DW_TAG_array_type ]
!34 = metadata !{metadata !35, metadata !36}
!35 = metadata !{i32 786465, i64 0, i64 1023}     ; [ DW_TAG_subrange_type ]
!36 = metadata !{i32 786465, i64 0, i64 31}       ; [ DW_TAG_subrange_type ]
!37 = metadata !{i32 786433, null, metadata !"", null, i32 0, i64 262144, i64 32, i32 0, i32 0, metadata !23, metadata !34, i32 0, i32 0} ; [ DW_TAG_array_type ]
!38 = metadata !{i32 6, i32 11, metadata !30, null}
!39 = metadata !{i32 790529, metadata !32, metadata !"data_hw_tmp[1]", null, i32 6, metadata !37, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!40 = metadata !{i32 790529, metadata !32, metadata !"data_hw_tmp[2]", null, i32 6, metadata !37, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!41 = metadata !{i32 790529, metadata !32, metadata !"data_hw_tmp[3]", null, i32 6, metadata !37, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!42 = metadata !{i32 786688, metadata !30, metadata !"dists_hw_tmp", metadata !19, i32 8, metadata !43, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!43 = metadata !{i32 786433, null, metadata !"", null, i32 0, i64 32768, i64 32, i32 0, i32 0, metadata !23, metadata !44, i32 0, i32 0} ; [ DW_TAG_array_type ]
!44 = metadata !{metadata !35}
!45 = metadata !{i32 8, i32 11, metadata !30, null}
!46 = metadata !{i32 15, i32 19, metadata !47, null}
!47 = metadata !{i32 786443, metadata !30, i32 15, i32 5, metadata !19, i32 1} ; [ DW_TAG_lexical_block ]
!48 = metadata !{i32 15, i32 31, metadata !47, null}
!49 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[31]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!50 = metadata !{i32 786688, metadata !30, metadata !"movie_tmp", metadata !19, i32 7, metadata !51, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!51 = metadata !{i32 786433, null, metadata !"", null, i32 0, i64 1024, i64 32, i32 0, i32 0, metadata !23, metadata !52, i32 0, i32 0} ; [ DW_TAG_array_type ]
!52 = metadata !{metadata !36}
!53 = metadata !{i32 24, i32 19, metadata !54, null}
!54 = metadata !{i32 786443, metadata !30, i32 24, i32 5, metadata !19, i32 5} ; [ DW_TAG_lexical_block ]
!55 = metadata !{i32 15, i32 37, metadata !56, null}
!56 = metadata !{i32 786443, metadata !47, i32 15, i32 36, metadata !19, i32 2} ; [ DW_TAG_lexical_block ]
!57 = metadata !{i32 16, i32 1, metadata !56, null}
!58 = metadata !{i32 19, i32 2, metadata !59, null}
!59 = metadata !{i32 786443, metadata !60, i32 17, i32 31, metadata !19, i32 4} ; [ DW_TAG_lexical_block ]
!60 = metadata !{i32 786443, metadata !56, i32 17, i32 2, metadata !19, i32 3} ; [ DW_TAG_lexical_block ]
!61 = metadata !{i32 21, i32 5, metadata !56, null}
!62 = metadata !{i32 786688, metadata !47, metadata !"i", metadata !19, i32 15, metadata !63, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!63 = metadata !{i32 786468, null, metadata !"int", null, i32 0, i64 32, i64 32, i64 0, i32 0, i32 5} ; [ DW_TAG_base_type ]
!64 = metadata !{i32 24, i32 29, metadata !54, null}
!65 = metadata !{i32 30, i32 19, metadata !66, null}
!66 = metadata !{i32 786443, metadata !30, i32 30, i32 5, metadata !19, i32 7} ; [ DW_TAG_lexical_block ]
!67 = metadata !{i32 24, i32 35, metadata !68, null}
!68 = metadata !{i32 786443, metadata !54, i32 24, i32 34, metadata !19, i32 6} ; [ DW_TAG_lexical_block ]
!69 = metadata !{i32 25, i32 1, metadata !68, null}
!70 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[0]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!71 = metadata !{i32 26, i32 2, metadata !68, null}
!72 = metadata !{i32 27, i32 5, metadata !68, null}
!73 = metadata !{i32 786688, metadata !54, metadata !"i", metadata !19, i32 24, metadata !63, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!74 = metadata !{i32 30, i32 31, metadata !66, null}
!75 = metadata !{i32 45, i32 19, metadata !76, null}
!76 = metadata !{i32 786443, metadata !30, i32 45, i32 5, metadata !19, i32 11} ; [ DW_TAG_lexical_block ]
!77 = metadata !{i32 37, i32 47, metadata !78, null}
!78 = metadata !{i32 786443, metadata !79, i32 34, i32 38, metadata !19, i32 10} ; [ DW_TAG_lexical_block ]
!79 = metadata !{i32 786443, metadata !80, i32 34, i32 9, metadata !19, i32 9} ; [ DW_TAG_lexical_block ]
!80 = metadata !{i32 786443, metadata !66, i32 30, i32 36, metadata !19, i32 8} ; [ DW_TAG_lexical_block ]
!81 = metadata !{i32 30, i32 37, metadata !80, null}
!82 = metadata !{i32 31, i32 1, metadata !80, null}
!83 = metadata !{i32 38, i32 13, metadata !78, null}
!84 = metadata !{i32 40, i32 27, metadata !80, null}
!85 = metadata !{i32 41, i32 5, metadata !80, null}
!86 = metadata !{i32 786688, metadata !66, metadata !"i", metadata !19, i32 30, metadata !63, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!87 = metadata !{i32 45, i32 31, metadata !76, null}
!88 = metadata !{i32 45, i32 37, metadata !89, null}
!89 = metadata !{i32 786443, metadata !76, i32 45, i32 36, metadata !19, i32 12} ; [ DW_TAG_lexical_block ]
!90 = metadata !{i32 46, i32 1, metadata !89, null}
!91 = metadata !{i32 47, i32 2, metadata !89, null}
!92 = metadata !{i32 48, i32 5, metadata !89, null}
!93 = metadata !{i32 786688, metadata !76, metadata !"i", metadata !19, i32 45, metadata !63, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!94 = metadata !{i32 49, i32 1, metadata !30, null}
!95 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[1]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!96 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[2]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!97 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[3]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!98 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[4]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!99 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[5]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!100 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[6]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!101 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[7]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!102 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[8]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!103 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[9]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!104 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[10]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!105 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[11]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!106 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[12]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!107 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[13]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!108 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[14]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!109 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[15]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!110 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[16]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!111 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[17]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!112 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[18]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!113 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[19]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!114 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[20]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!115 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[21]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!116 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[22]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!117 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[23]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!118 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[24]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!119 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[25]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!120 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[26]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!121 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[27]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!122 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[28]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!123 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[29]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
!124 = metadata !{i32 790529, metadata !50, metadata !"movie_tmp[30]", null, i32 7, metadata !23, i32 0, i32 0} ; [ DW_TAG_auto_variable_field ]
