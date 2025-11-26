; ModuleID = '/home/harris/workspace/knn/Debug/_sds/vhls/calcDistancesHW/solution/.autopilot/db/a.o.2.bc'
target datalayout = "e-p:32:32:32-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:32:64-f32:32:32-f64:32:64-v64:64:64-v128:128:128-a0:0:64-f80:32:32-n8:16:32-S128"
target triple = "i386-unknown-linux-gnu"

@calcDistancesHW_str = internal unnamed_addr constant [16 x i8] c"calcDistancesHW\00"
@p_str9 = private unnamed_addr constant [12 x i8] c"WRITE_DISTS\00", align 1
@p_str7 = private unnamed_addr constant [14 x i8] c"COMPUTE_DISTS\00", align 1
@p_str6 = private unnamed_addr constant [15 x i8] c"LOAD_MOVIE_TMP\00", align 1
@p_str4 = private unnamed_addr constant [17 x i8] c"LOAD_DATA_HW_TMP\00", align 1
@p_str1 = private unnamed_addr constant [8 x i8] c"ap_fifo\00", align 1
@p_str = private unnamed_addr constant [1 x i8] zeroinitializer, align 1

declare float @llvm.sqrt.f32(float) nounwind readonly

declare i6 @llvm.part.select.i6(i6, i32, i32) nounwind readnone

declare void @llvm.dbg.value(metadata, i64, metadata) nounwind readnone

declare void @llvm.dbg.declare(metadata, metadata) nounwind readnone

define void @calcDistancesHW(float* %data_hw, float* %dists_hw) nounwind {
  call void (...)* @_ssdm_op_SpecBitsMap(float* %data_hw) nounwind, !map !7
  call void (...)* @_ssdm_op_SpecBitsMap(float* %dists_hw) nounwind, !map !13
  call void (...)* @_ssdm_op_SpecTopModule([16 x i8]* @calcDistancesHW_str) nounwind
  %data_hw_tmp_0 = alloca [8192 x float], align 4
  %data_hw_tmp_1 = alloca [8192 x float], align 4
  %data_hw_tmp_2 = alloca [8192 x float], align 4
  %data_hw_tmp_3 = alloca [8192 x float], align 4
  %dists_hw_tmp = alloca [1024 x float], align 4
  call void (...)* @_ssdm_op_SpecLatency(i32 1, i32 65535, [1 x i8]* @p_str) nounwind
  call void (...)* @_ssdm_op_SpecInterface(float* %data_hw, [8 x i8]* @p_str1, i32 0, i32 0, [1 x i8]* @p_str, i32 0, i32 0, [1 x i8]* @p_str, [1 x i8]* @p_str, [1 x i8]* @p_str, i32 0, i32 0, i32 0, i32 0, [1 x i8]* @p_str, [1 x i8]* @p_str) nounwind
  call void (...)* @_ssdm_op_SpecInterface(float* %dists_hw, [8 x i8]* @p_str1, i32 0, i32 0, [1 x i8]* @p_str, i32 0, i32 0, [1 x i8]* @p_str, [1 x i8]* @p_str, [1 x i8]* @p_str, i32 0, i32 0, i32 0, i32 0, [1 x i8]* @p_str, [1 x i8]* @p_str) nounwind
  br label %1

; <label>:1                                       ; preds = %2, %0
  %i = phi i11 [ 0, %0 ], [ %i_2, %2 ]
  %exitcond5 = icmp eq i11 %i, -1024
  %i_2 = add i11 %i, 1
  br i1 %exitcond5, label %.preheader7.preheader, label %2

.preheader7.preheader:                            ; preds = %1
  %movie_tmp_31 = alloca float
  %movie_tmp_31_1 = alloca float
  %movie_tmp_31_2 = alloca float
  %movie_tmp_31_3 = alloca float
  %movie_tmp_31_4 = alloca float
  %movie_tmp_31_5 = alloca float
  %movie_tmp_31_6 = alloca float
  %movie_tmp_31_7 = alloca float
  %movie_tmp_31_8 = alloca float
  %movie_tmp_31_9 = alloca float
  %movie_tmp_31_10 = alloca float
  %movie_tmp_31_11 = alloca float
  %movie_tmp_31_12 = alloca float
  %movie_tmp_31_13 = alloca float
  %movie_tmp_31_14 = alloca float
  %movie_tmp_31_15 = alloca float
  %movie_tmp_31_16 = alloca float
  %movie_tmp_31_17 = alloca float
  %movie_tmp_31_18 = alloca float
  %movie_tmp_31_19 = alloca float
  %movie_tmp_31_20 = alloca float
  %movie_tmp_31_21 = alloca float
  %movie_tmp_31_22 = alloca float
  %movie_tmp_31_23 = alloca float
  %movie_tmp_31_24 = alloca float
  %movie_tmp_31_25 = alloca float
  %movie_tmp_31_26 = alloca float
  %movie_tmp_31_27 = alloca float
  %movie_tmp_31_28 = alloca float
  %movie_tmp_31_29 = alloca float
  %movie_tmp_31_30 = alloca float
  %movie_tmp_31_31 = alloca float
  br label %.preheader7

; <label>:2                                       ; preds = %1
  %tmp_5 = call i14 @_ssdm_op_BitConcatenate.i14.i11.i3(i11 %i, i3 0)
  %tmp_7 = zext i14 %tmp_5 to i32
  %data_hw_tmp_0_addr = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_7
  %tmp_9 = or i14 %tmp_5, 1
  %tmp_s = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_9)
  %data_hw_tmp_0_addr_1 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_s
  %tmp_10 = or i14 %tmp_5, 2
  %tmp_11 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_10)
  %data_hw_tmp_0_addr_2 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_11
  %tmp_12 = or i14 %tmp_5, 3
  %tmp_13 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_12)
  %data_hw_tmp_0_addr_3 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_13
  %tmp_14 = or i14 %tmp_5, 4
  %tmp_15 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_14)
  %data_hw_tmp_0_addr_4 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_15
  %tmp_16 = or i14 %tmp_5, 5
  %tmp_17 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_16)
  %data_hw_tmp_0_addr_5 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_17
  %tmp_18 = or i14 %tmp_5, 6
  %tmp_19 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_18)
  %data_hw_tmp_0_addr_6 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_19
  %tmp_20 = or i14 %tmp_5, 7
  %tmp_21 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_20)
  %data_hw_tmp_0_addr_7 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_21
  %data_hw_tmp_1_addr = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_7
  %data_hw_tmp_1_addr_1 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_s
  %data_hw_tmp_1_addr_2 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_11
  %data_hw_tmp_1_addr_3 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_13
  %data_hw_tmp_1_addr_4 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_15
  %data_hw_tmp_1_addr_5 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_17
  %data_hw_tmp_1_addr_6 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_19
  %data_hw_tmp_1_addr_7 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_21
  %data_hw_tmp_2_addr = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_7
  %data_hw_tmp_2_addr_1 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_s
  %data_hw_tmp_2_addr_2 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_11
  %data_hw_tmp_2_addr_3 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_13
  %data_hw_tmp_2_addr_4 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_15
  %data_hw_tmp_2_addr_5 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_17
  %data_hw_tmp_2_addr_6 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_19
  %data_hw_tmp_2_addr_7 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_21
  %data_hw_tmp_3_addr = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_7
  %data_hw_tmp_3_addr_1 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_s
  %data_hw_tmp_3_addr_2 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_11
  %data_hw_tmp_3_addr_3 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_13
  %data_hw_tmp_3_addr_4 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_15
  %data_hw_tmp_3_addr_5 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_17
  %data_hw_tmp_3_addr_6 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_19
  %data_hw_tmp_3_addr_7 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_21
  %empty = call i32 (...)* @_ssdm_op_SpecLoopTripCount(i64 1024, i64 1024, i64 1024) nounwind
  call void (...)* @_ssdm_op_SpecLoopName([17 x i8]* @p_str4) nounwind
  %tmp_1 = call i32 (...)* @_ssdm_op_SpecRegionBegin([17 x i8]* @p_str4) nounwind
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, [1 x i8]* @p_str) nounwind
  %data_hw_read = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read, float* %data_hw_tmp_0_addr, align 4
  %data_hw_read_1 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_1, float* %data_hw_tmp_1_addr, align 4
  %data_hw_read_2 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_2, float* %data_hw_tmp_2_addr, align 4
  %data_hw_read_3 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_3, float* %data_hw_tmp_3_addr, align 4
  %data_hw_read_4 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_4, float* %data_hw_tmp_0_addr_1, align 4
  %data_hw_read_5 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_5, float* %data_hw_tmp_1_addr_1, align 4
  %data_hw_read_6 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_6, float* %data_hw_tmp_2_addr_1, align 4
  %data_hw_read_7 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_7, float* %data_hw_tmp_3_addr_1, align 4
  %data_hw_read_8 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_8, float* %data_hw_tmp_0_addr_2, align 4
  %data_hw_read_9 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_9, float* %data_hw_tmp_1_addr_2, align 4
  %data_hw_read_10 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_10, float* %data_hw_tmp_2_addr_2, align 4
  %data_hw_read_11 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_11, float* %data_hw_tmp_3_addr_2, align 4
  %data_hw_read_12 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_12, float* %data_hw_tmp_0_addr_3, align 4
  %data_hw_read_13 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_13, float* %data_hw_tmp_1_addr_3, align 4
  %data_hw_read_14 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_14, float* %data_hw_tmp_2_addr_3, align 4
  %data_hw_read_15 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_15, float* %data_hw_tmp_3_addr_3, align 4
  %data_hw_read_16 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_16, float* %data_hw_tmp_0_addr_4, align 4
  %data_hw_read_17 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_17, float* %data_hw_tmp_1_addr_4, align 4
  %data_hw_read_18 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_18, float* %data_hw_tmp_2_addr_4, align 4
  %data_hw_read_19 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_19, float* %data_hw_tmp_3_addr_4, align 4
  %data_hw_read_20 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_20, float* %data_hw_tmp_0_addr_5, align 4
  %data_hw_read_21 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_21, float* %data_hw_tmp_1_addr_5, align 4
  %data_hw_read_22 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_22, float* %data_hw_tmp_2_addr_5, align 4
  %data_hw_read_23 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_23, float* %data_hw_tmp_3_addr_5, align 4
  %data_hw_read_24 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_24, float* %data_hw_tmp_0_addr_6, align 4
  %data_hw_read_25 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_25, float* %data_hw_tmp_1_addr_6, align 4
  %data_hw_read_26 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_26, float* %data_hw_tmp_2_addr_6, align 4
  %data_hw_read_27 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_27, float* %data_hw_tmp_3_addr_6, align 4
  %data_hw_read_28 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_28, float* %data_hw_tmp_0_addr_7, align 4
  %data_hw_read_29 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_29, float* %data_hw_tmp_1_addr_7, align 4
  %data_hw_read_30 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_30, float* %data_hw_tmp_2_addr_7, align 4
  %data_hw_read_31 = call float @_ssdm_op_Read.ap_fifo.floatP(float* %data_hw) nounwind
  store float %data_hw_read_31, float* %data_hw_tmp_3_addr_7, align 4
  %empty_6 = call i32 (...)* @_ssdm_op_SpecRegionEnd([17 x i8]* @p_str4, i32 %tmp_1) nounwind
  br label %1

.preheader7:                                      ; preds = %.preheader7.preheader, %branch0
  %i1 = phi i6 [ %i_1, %branch0 ], [ 0, %.preheader7.preheader ]
  %exitcond3 = icmp eq i6 %i1, -32
  %i_1 = add i6 %i1, 1
  br i1 %exitcond3, label %.preheader6.preheader, label %3

.preheader6.preheader:                            ; preds = %.preheader7
  br label %.preheader6

; <label>:3                                       ; preds = %.preheader7
  %empty_7 = call i32 (...)* @_ssdm_op_SpecLoopTripCount(i64 32, i64 32, i64 32) nounwind
  call void (...)* @_ssdm_op_SpecLoopName([15 x i8]* @p_str6) nounwind
  %tmp_2 = call i32 (...)* @_ssdm_op_SpecRegionBegin([15 x i8]* @p_str6) nounwind
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, [1 x i8]* @p_str) nounwind
  %tmp = trunc i6 %i1 to i2
  %newIndex = call i4 @_ssdm_op_PartSelect.i4.i6.i32.i32(i6 %i1, i32 2, i32 5)
  %newIndex_cast = zext i4 %newIndex to i32
  %data_hw_tmp_0_addr_16 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %newIndex_cast
  %data_hw_tmp_1_addr_16 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %newIndex_cast
  %data_hw_tmp_2_addr_16 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %newIndex_cast
  %data_hw_tmp_3_addr_16 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %newIndex_cast
  %data_hw_tmp_0_load_8 = load float* %data_hw_tmp_0_addr_16, align 4
  %data_hw_tmp_1_load_8 = load float* %data_hw_tmp_1_addr_16, align 4
  %data_hw_tmp_2_load_8 = load float* %data_hw_tmp_2_addr_16, align 4
  %data_hw_tmp_3_load_8 = load float* %data_hw_tmp_3_addr_16, align 4
  %movie_tmp_0 = call float @_ssdm_op_Mux.ap_auto.4float.i2(float %data_hw_tmp_0_load_8, float %data_hw_tmp_1_load_8, float %data_hw_tmp_2_load_8, float %data_hw_tmp_3_load_8, i2 %tmp) nounwind
  %tmp_22 = trunc i6 %i1 to i5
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
  ]

branch0.pre:                                      ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31
  br label %branch0

branch0:                                          ; preds = %branch0.pre, %branch31, %branch30, %branch29, %branch28, %branch27, %branch26, %branch25, %branch24, %branch23, %branch22, %branch21, %branch20, %branch19, %branch18, %branch17, %branch16, %branch15, %branch14, %branch13, %branch12, %branch11, %branch10, %branch9, %branch8, %branch7, %branch6, %branch5, %branch4, %branch3, %branch2, %branch1
  %empty_8 = call i32 (...)* @_ssdm_op_SpecRegionEnd([15 x i8]* @p_str6, i32 %tmp_2) nounwind
  br label %.preheader7

.preheader6:                                      ; preds = %.preheader6.preheader, %4
  %i2 = phi i11 [ %i_4, %4 ], [ 0, %.preheader6.preheader ]
  %exitcond2 = icmp eq i11 %i2, -1024
  %i_4 = add i11 %i2, 1
  br i1 %exitcond2, label %.preheader.preheader, label %4

.preheader.preheader:                             ; preds = %.preheader6
  br label %.preheader

; <label>:4                                       ; preds = %.preheader6
  %movie_tmp_31_load = load float* %movie_tmp_31
  %movie_tmp_31_1_load = load float* %movie_tmp_31_1
  %movie_tmp_31_2_load = load float* %movie_tmp_31_2
  %movie_tmp_31_3_load = load float* %movie_tmp_31_3
  %movie_tmp_31_4_load = load float* %movie_tmp_31_4
  %movie_tmp_31_5_load = load float* %movie_tmp_31_5
  %movie_tmp_31_6_load = load float* %movie_tmp_31_6
  %movie_tmp_31_7_load = load float* %movie_tmp_31_7
  %movie_tmp_31_8_load = load float* %movie_tmp_31_8
  %movie_tmp_31_9_load = load float* %movie_tmp_31_9
  %movie_tmp_31_10_loa = load float* %movie_tmp_31_10
  %movie_tmp_31_11_loa = load float* %movie_tmp_31_11
  %movie_tmp_31_12_loa = load float* %movie_tmp_31_12
  %movie_tmp_31_13_loa = load float* %movie_tmp_31_13
  %movie_tmp_31_14_loa = load float* %movie_tmp_31_14
  %movie_tmp_31_15_loa = load float* %movie_tmp_31_15
  %movie_tmp_31_16_loa = load float* %movie_tmp_31_16
  %movie_tmp_31_17_loa = load float* %movie_tmp_31_17
  %movie_tmp_31_18_loa = load float* %movie_tmp_31_18
  %movie_tmp_31_19_loa = load float* %movie_tmp_31_19
  %movie_tmp_31_20_loa = load float* %movie_tmp_31_20
  %movie_tmp_31_21_loa = load float* %movie_tmp_31_21
  %movie_tmp_31_22_loa = load float* %movie_tmp_31_22
  %movie_tmp_31_23_loa = load float* %movie_tmp_31_23
  %movie_tmp_31_24_loa = load float* %movie_tmp_31_24
  %movie_tmp_31_25_loa = load float* %movie_tmp_31_25
  %movie_tmp_31_26_loa = load float* %movie_tmp_31_26
  %movie_tmp_31_27_loa = load float* %movie_tmp_31_27
  %movie_tmp_31_28_loa = load float* %movie_tmp_31_28
  %movie_tmp_31_29_loa = load float* %movie_tmp_31_29
  %movie_tmp_31_30_loa = load float* %movie_tmp_31_30
  %movie_tmp_31_31_loa = load float* %movie_tmp_31_31
  %i2_cast2 = zext i11 %i2 to i32
  %tmp_23 = call i14 @_ssdm_op_BitConcatenate.i14.i11.i3(i11 %i2, i3 0)
  %tmp_24 = zext i14 %tmp_23 to i32
  %data_hw_tmp_0_addr_8 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_24
  %tmp_25 = or i14 %tmp_23, 1
  %tmp_26 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_25)
  %data_hw_tmp_0_addr_9 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_26
  %tmp_27 = or i14 %tmp_23, 2
  %tmp_28 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_27)
  %data_hw_tmp_0_addr_10 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_28
  %tmp_29 = or i14 %tmp_23, 3
  %tmp_30 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_29)
  %data_hw_tmp_0_addr_11 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_30
  %tmp_31 = or i14 %tmp_23, 4
  %tmp_32 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_31)
  %data_hw_tmp_0_addr_12 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_32
  %tmp_33 = or i14 %tmp_23, 5
  %tmp_34 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_33)
  %data_hw_tmp_0_addr_13 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_34
  %tmp_35 = or i14 %tmp_23, 6
  %tmp_36 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_35)
  %data_hw_tmp_0_addr_14 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_36
  %tmp_37 = or i14 %tmp_23, 7
  %tmp_38 = call i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18 0, i14 %tmp_37)
  %data_hw_tmp_0_addr_15 = getelementptr [8192 x float]* %data_hw_tmp_0, i32 0, i32 %tmp_38
  %data_hw_tmp_1_addr_8 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_24
  %data_hw_tmp_1_addr_9 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_26
  %data_hw_tmp_1_addr_10 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_28
  %data_hw_tmp_1_addr_11 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_30
  %data_hw_tmp_1_addr_12 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_32
  %data_hw_tmp_1_addr_13 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_34
  %data_hw_tmp_1_addr_14 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_36
  %data_hw_tmp_1_addr_15 = getelementptr [8192 x float]* %data_hw_tmp_1, i32 0, i32 %tmp_38
  %data_hw_tmp_2_addr_8 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_24
  %data_hw_tmp_2_addr_9 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_26
  %data_hw_tmp_2_addr_10 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_28
  %data_hw_tmp_2_addr_11 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_30
  %data_hw_tmp_2_addr_12 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_32
  %data_hw_tmp_2_addr_13 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_34
  %data_hw_tmp_2_addr_14 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_36
  %data_hw_tmp_2_addr_15 = getelementptr [8192 x float]* %data_hw_tmp_2, i32 0, i32 %tmp_38
  %data_hw_tmp_3_addr_8 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_24
  %data_hw_tmp_3_addr_9 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_26
  %data_hw_tmp_3_addr_10 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_28
  %data_hw_tmp_3_addr_11 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_30
  %data_hw_tmp_3_addr_12 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_32
  %data_hw_tmp_3_addr_13 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_34
  %data_hw_tmp_3_addr_14 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_36
  %data_hw_tmp_3_addr_15 = getelementptr [8192 x float]* %data_hw_tmp_3, i32 0, i32 %tmp_38
  %empty_9 = call i32 (...)* @_ssdm_op_SpecLoopTripCount(i64 1024, i64 1024, i64 1024) nounwind
  call void (...)* @_ssdm_op_SpecLoopName([14 x i8]* @p_str7) nounwind
  %tmp_3 = call i32 (...)* @_ssdm_op_SpecRegionBegin([14 x i8]* @p_str7) nounwind
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, [1 x i8]* @p_str) nounwind
  %data_hw_tmp_0_load = load float* %data_hw_tmp_0_addr_8, align 4
  %diff = fsub float %data_hw_tmp_0_load, %movie_tmp_31_load
  %tmp_8 = fmul float %diff, %diff
  %sum_1 = fadd float %tmp_8, 0.000000e+00
  %data_hw_tmp_1_load = load float* %data_hw_tmp_1_addr_8, align 4
  %diff_1 = fsub float %data_hw_tmp_1_load, %movie_tmp_31_1_load
  %tmp_8_1 = fmul float %diff_1, %diff_1
  %sum_1_1 = fadd float %sum_1, %tmp_8_1
  %data_hw_tmp_2_load = load float* %data_hw_tmp_2_addr_8, align 4
  %diff_2 = fsub float %data_hw_tmp_2_load, %movie_tmp_31_2_load
  %tmp_8_2 = fmul float %diff_2, %diff_2
  %sum_1_2 = fadd float %sum_1_1, %tmp_8_2
  %data_hw_tmp_3_load = load float* %data_hw_tmp_3_addr_8, align 4
  %diff_3 = fsub float %data_hw_tmp_3_load, %movie_tmp_31_3_load
  %tmp_8_3 = fmul float %diff_3, %diff_3
  %sum_1_3 = fadd float %sum_1_2, %tmp_8_3
  %data_hw_tmp_0_load_1 = load float* %data_hw_tmp_0_addr_9, align 4
  %diff_4 = fsub float %data_hw_tmp_0_load_1, %movie_tmp_31_4_load
  %tmp_8_4 = fmul float %diff_4, %diff_4
  %sum_1_4 = fadd float %sum_1_3, %tmp_8_4
  %data_hw_tmp_1_load_1 = load float* %data_hw_tmp_1_addr_9, align 4
  %diff_5 = fsub float %data_hw_tmp_1_load_1, %movie_tmp_31_5_load
  %tmp_8_5 = fmul float %diff_5, %diff_5
  %sum_1_5 = fadd float %sum_1_4, %tmp_8_5
  %data_hw_tmp_2_load_1 = load float* %data_hw_tmp_2_addr_9, align 4
  %diff_6 = fsub float %data_hw_tmp_2_load_1, %movie_tmp_31_6_load
  %tmp_8_6 = fmul float %diff_6, %diff_6
  %sum_1_6 = fadd float %sum_1_5, %tmp_8_6
  %data_hw_tmp_3_load_1 = load float* %data_hw_tmp_3_addr_9, align 4
  %diff_7 = fsub float %data_hw_tmp_3_load_1, %movie_tmp_31_7_load
  %tmp_8_7 = fmul float %diff_7, %diff_7
  %sum_1_7 = fadd float %sum_1_6, %tmp_8_7
  %data_hw_tmp_0_load_2 = load float* %data_hw_tmp_0_addr_10, align 4
  %diff_8 = fsub float %data_hw_tmp_0_load_2, %movie_tmp_31_8_load
  %tmp_8_8 = fmul float %diff_8, %diff_8
  %sum_1_8 = fadd float %sum_1_7, %tmp_8_8
  %data_hw_tmp_1_load_2 = load float* %data_hw_tmp_1_addr_10, align 4
  %diff_9 = fsub float %data_hw_tmp_1_load_2, %movie_tmp_31_9_load
  %tmp_8_9 = fmul float %diff_9, %diff_9
  %sum_1_9 = fadd float %sum_1_8, %tmp_8_9
  %data_hw_tmp_2_load_2 = load float* %data_hw_tmp_2_addr_10, align 4
  %diff_s = fsub float %data_hw_tmp_2_load_2, %movie_tmp_31_10_loa
  %tmp_8_s = fmul float %diff_s, %diff_s
  %sum_1_s = fadd float %sum_1_9, %tmp_8_s
  %data_hw_tmp_3_load_2 = load float* %data_hw_tmp_3_addr_10, align 4
  %diff_10 = fsub float %data_hw_tmp_3_load_2, %movie_tmp_31_11_loa
  %tmp_8_10 = fmul float %diff_10, %diff_10
  %sum_1_10 = fadd float %sum_1_s, %tmp_8_10
  %data_hw_tmp_0_load_3 = load float* %data_hw_tmp_0_addr_11, align 4
  %diff_11 = fsub float %data_hw_tmp_0_load_3, %movie_tmp_31_12_loa
  %tmp_8_11 = fmul float %diff_11, %diff_11
  %sum_1_11 = fadd float %sum_1_10, %tmp_8_11
  %data_hw_tmp_1_load_3 = load float* %data_hw_tmp_1_addr_11, align 4
  %diff_12 = fsub float %data_hw_tmp_1_load_3, %movie_tmp_31_13_loa
  %tmp_8_12 = fmul float %diff_12, %diff_12
  %sum_1_12 = fadd float %sum_1_11, %tmp_8_12
  %data_hw_tmp_2_load_3 = load float* %data_hw_tmp_2_addr_11, align 4
  %diff_13 = fsub float %data_hw_tmp_2_load_3, %movie_tmp_31_14_loa
  %tmp_8_13 = fmul float %diff_13, %diff_13
  %sum_1_13 = fadd float %sum_1_12, %tmp_8_13
  %data_hw_tmp_3_load_3 = load float* %data_hw_tmp_3_addr_11, align 4
  %diff_14 = fsub float %data_hw_tmp_3_load_3, %movie_tmp_31_15_loa
  %tmp_8_14 = fmul float %diff_14, %diff_14
  %sum_1_14 = fadd float %sum_1_13, %tmp_8_14
  %data_hw_tmp_0_load_4 = load float* %data_hw_tmp_0_addr_12, align 4
  %diff_15 = fsub float %data_hw_tmp_0_load_4, %movie_tmp_31_16_loa
  %tmp_8_15 = fmul float %diff_15, %diff_15
  %sum_1_15 = fadd float %sum_1_14, %tmp_8_15
  %data_hw_tmp_1_load_4 = load float* %data_hw_tmp_1_addr_12, align 4
  %diff_16 = fsub float %data_hw_tmp_1_load_4, %movie_tmp_31_17_loa
  %tmp_8_16 = fmul float %diff_16, %diff_16
  %sum_1_16 = fadd float %sum_1_15, %tmp_8_16
  %data_hw_tmp_2_load_4 = load float* %data_hw_tmp_2_addr_12, align 4
  %diff_17 = fsub float %data_hw_tmp_2_load_4, %movie_tmp_31_18_loa
  %tmp_8_17 = fmul float %diff_17, %diff_17
  %sum_1_17 = fadd float %sum_1_16, %tmp_8_17
  %data_hw_tmp_3_load_4 = load float* %data_hw_tmp_3_addr_12, align 4
  %diff_18 = fsub float %data_hw_tmp_3_load_4, %movie_tmp_31_19_loa
  %tmp_8_18 = fmul float %diff_18, %diff_18
  %sum_1_18 = fadd float %sum_1_17, %tmp_8_18
  %data_hw_tmp_0_load_5 = load float* %data_hw_tmp_0_addr_13, align 4
  %diff_19 = fsub float %data_hw_tmp_0_load_5, %movie_tmp_31_20_loa
  %tmp_8_19 = fmul float %diff_19, %diff_19
  %sum_1_19 = fadd float %sum_1_18, %tmp_8_19
  %data_hw_tmp_1_load_5 = load float* %data_hw_tmp_1_addr_13, align 4
  %diff_20 = fsub float %data_hw_tmp_1_load_5, %movie_tmp_31_21_loa
  %tmp_8_20 = fmul float %diff_20, %diff_20
  %sum_1_20 = fadd float %sum_1_19, %tmp_8_20
  %data_hw_tmp_2_load_5 = load float* %data_hw_tmp_2_addr_13, align 4
  %diff_21 = fsub float %data_hw_tmp_2_load_5, %movie_tmp_31_22_loa
  %tmp_8_21 = fmul float %diff_21, %diff_21
  %sum_1_21 = fadd float %sum_1_20, %tmp_8_21
  %data_hw_tmp_3_load_5 = load float* %data_hw_tmp_3_addr_13, align 4
  %diff_22 = fsub float %data_hw_tmp_3_load_5, %movie_tmp_31_23_loa
  %tmp_8_22 = fmul float %diff_22, %diff_22
  %sum_1_22 = fadd float %sum_1_21, %tmp_8_22
  %data_hw_tmp_0_load_6 = load float* %data_hw_tmp_0_addr_14, align 4
  %diff_23 = fsub float %data_hw_tmp_0_load_6, %movie_tmp_31_24_loa
  %tmp_8_23 = fmul float %diff_23, %diff_23
  %sum_1_23 = fadd float %sum_1_22, %tmp_8_23
  %data_hw_tmp_1_load_6 = load float* %data_hw_tmp_1_addr_14, align 4
  %diff_24 = fsub float %data_hw_tmp_1_load_6, %movie_tmp_31_25_loa
  %tmp_8_24 = fmul float %diff_24, %diff_24
  %sum_1_24 = fadd float %sum_1_23, %tmp_8_24
  %data_hw_tmp_2_load_6 = load float* %data_hw_tmp_2_addr_14, align 4
  %diff_25 = fsub float %data_hw_tmp_2_load_6, %movie_tmp_31_26_loa
  %tmp_8_25 = fmul float %diff_25, %diff_25
  %sum_1_25 = fadd float %sum_1_24, %tmp_8_25
  %data_hw_tmp_3_load_6 = load float* %data_hw_tmp_3_addr_14, align 4
  %diff_26 = fsub float %data_hw_tmp_3_load_6, %movie_tmp_31_27_loa
  %tmp_8_26 = fmul float %diff_26, %diff_26
  %sum_1_26 = fadd float %sum_1_25, %tmp_8_26
  %data_hw_tmp_0_load_7 = load float* %data_hw_tmp_0_addr_15, align 4
  %diff_27 = fsub float %data_hw_tmp_0_load_7, %movie_tmp_31_28_loa
  %tmp_8_27 = fmul float %diff_27, %diff_27
  %sum_1_27 = fadd float %sum_1_26, %tmp_8_27
  %data_hw_tmp_1_load_7 = load float* %data_hw_tmp_1_addr_15, align 4
  %diff_28 = fsub float %data_hw_tmp_1_load_7, %movie_tmp_31_29_loa
  %tmp_8_28 = fmul float %diff_28, %diff_28
  %sum_1_28 = fadd float %sum_1_27, %tmp_8_28
  %data_hw_tmp_2_load_7 = load float* %data_hw_tmp_2_addr_15, align 4
  %diff_29 = fsub float %data_hw_tmp_2_load_7, %movie_tmp_31_30_loa
  %tmp_8_29 = fmul float %diff_29, %diff_29
  %sum_1_29 = fadd float %sum_1_28, %tmp_8_29
  %data_hw_tmp_3_load_7 = load float* %data_hw_tmp_3_addr_15, align 4
  %diff_30 = fsub float %data_hw_tmp_3_load_7, %movie_tmp_31_31_loa
  %tmp_8_30 = fmul float %diff_30, %diff_30
  %sum_1_30 = fadd float %sum_1_29, %tmp_8_30
  %tmp_6 = call float @llvm.sqrt.f32(float %sum_1_30)
  %dists_hw_tmp_addr_1 = getelementptr inbounds [1024 x float]* %dists_hw_tmp, i32 0, i32 %i2_cast2
  store float %tmp_6, float* %dists_hw_tmp_addr_1, align 4
  %empty_10 = call i32 (...)* @_ssdm_op_SpecRegionEnd([14 x i8]* @p_str7, i32 %tmp_3) nounwind
  br label %.preheader6

.preheader:                                       ; preds = %.preheader.preheader, %5
  %i4 = phi i11 [ %i_3, %5 ], [ 0, %.preheader.preheader ]
  %exitcond = icmp eq i11 %i4, -1024
  %i_3 = add i11 %i4, 1
  br i1 %exitcond, label %6, label %5

; <label>:5                                       ; preds = %.preheader
  %i4_cast1 = zext i11 %i4 to i32
  %empty_11 = call i32 (...)* @_ssdm_op_SpecLoopTripCount(i64 1024, i64 1024, i64 1024) nounwind
  call void (...)* @_ssdm_op_SpecLoopName([12 x i8]* @p_str9) nounwind
  %tmp_4 = call i32 (...)* @_ssdm_op_SpecRegionBegin([12 x i8]* @p_str9) nounwind
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, [1 x i8]* @p_str) nounwind
  %dists_hw_tmp_addr = getelementptr inbounds [1024 x float]* %dists_hw_tmp, i32 0, i32 %i4_cast1
  %dists_hw_tmp_load = load float* %dists_hw_tmp_addr, align 4
  call void @_ssdm_op_Write.ap_fifo.floatP(float* %dists_hw, float %dists_hw_tmp_load) nounwind
  %empty_12 = call i32 (...)* @_ssdm_op_SpecRegionEnd([12 x i8]* @p_str9, i32 %tmp_4) nounwind
  br label %.preheader

; <label>:6                                       ; preds = %.preheader
  ret void

branch1:                                          ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_1
  br label %branch0

branch2:                                          ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_2
  br label %branch0

branch3:                                          ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_3
  br label %branch0

branch4:                                          ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_4
  br label %branch0

branch5:                                          ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_5
  br label %branch0

branch6:                                          ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_6
  br label %branch0

branch7:                                          ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_7
  br label %branch0

branch8:                                          ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_8
  br label %branch0

branch9:                                          ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_9
  br label %branch0

branch10:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_10
  br label %branch0

branch11:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_11
  br label %branch0

branch12:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_12
  br label %branch0

branch13:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_13
  br label %branch0

branch14:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_14
  br label %branch0

branch15:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_15
  br label %branch0

branch16:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_16
  br label %branch0

branch17:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_17
  br label %branch0

branch18:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_18
  br label %branch0

branch19:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_19
  br label %branch0

branch20:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_20
  br label %branch0

branch21:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_21
  br label %branch0

branch22:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_22
  br label %branch0

branch23:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_23
  br label %branch0

branch24:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_24
  br label %branch0

branch25:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_25
  br label %branch0

branch26:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_26
  br label %branch0

branch27:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_27
  br label %branch0

branch28:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_28
  br label %branch0

branch29:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_29
  br label %branch0

branch30:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_30
  br label %branch0

branch31:                                         ; preds = %3
  store float %movie_tmp_0, float* %movie_tmp_31_31
  br label %branch0
}

define weak void @_ssdm_op_Write.ap_fifo.floatP(float*, float) {
entry:
  %empty = call float @_autotb_FifoWrite_float(float* %0, float %1)
  ret void
}

define weak void @_ssdm_op_SpecTopModule(...) {
entry:
  ret void
}

define weak i32 @_ssdm_op_SpecRegionEnd(...) {
entry:
  ret i32 0
}

define weak i32 @_ssdm_op_SpecRegionBegin(...) {
entry:
  ret i32 0
}

define weak void @_ssdm_op_SpecPipeline(...) nounwind {
entry:
  ret void
}

define weak i32 @_ssdm_op_SpecLoopTripCount(...) {
entry:
  ret i32 0
}

define weak void @_ssdm_op_SpecLoopName(...) nounwind {
entry:
  ret void
}

define weak void @_ssdm_op_SpecLatency(...) nounwind {
entry:
  ret void
}

define weak void @_ssdm_op_SpecInterface(...) nounwind {
entry:
  ret void
}

define weak void @_ssdm_op_SpecBitsMap(...) {
entry:
  ret void
}

define weak float @_ssdm_op_Read.ap_fifo.floatP(float*) {
entry:
  %empty = call float @_autotb_FifoRead_float(float* %0)
  ret float %empty
}

declare i5 @_ssdm_op_PartSelect.i5.i6.i32.i32(i6, i32, i32) nounwind readnone

define weak i4 @_ssdm_op_PartSelect.i4.i6.i32.i32(i6, i32, i32) nounwind readnone {
entry:
  %empty = call i6 @llvm.part.select.i6(i6 %0, i32 %1, i32 %2)
  %empty_13 = trunc i6 %empty to i4
  ret i4 %empty_13
}

declare i2 @_ssdm_op_PartSelect.i2.i6.i32.i32(i6, i32, i32) nounwind readnone

define weak float @_ssdm_op_Mux.ap_auto.4float.i2(float, float, float, float, i2) {
entry:
  switch i2 %4, label %case3 [
    i2 0, label %case0
    i2 1, label %case1
    i2 -2, label %case2
  ]

case0:                                            ; preds = %case3, %case2, %case1, %entry
  %merge = phi float [ %0, %entry ], [ %1, %case1 ], [ %2, %case2 ], [ %3, %case3 ]
  ret float %merge

case1:                                            ; preds = %entry
  br label %case0

case2:                                            ; preds = %entry
  br label %case0

case3:                                            ; preds = %entry
  br label %case0
}

define weak i32 @_ssdm_op_BitConcatenate.i32.i18.i14(i18, i14) nounwind readnone {
entry:
  %empty = zext i18 %0 to i32
  %empty_14 = zext i14 %1 to i32
  %empty_15 = shl i32 %empty, 14
  %empty_16 = or i32 %empty_15, %empty_14
  ret i32 %empty_16
}

define weak i14 @_ssdm_op_BitConcatenate.i14.i11.i3(i11, i3) nounwind readnone {
entry:
  %empty = zext i11 %0 to i14
  %empty_17 = zext i3 %1 to i14
  %empty_18 = shl i14 %empty, 3
  %empty_19 = or i14 %empty_18, %empty_17
  ret i14 %empty_19
}

declare float @_autotb_FifoWrite_float(float*, float)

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
