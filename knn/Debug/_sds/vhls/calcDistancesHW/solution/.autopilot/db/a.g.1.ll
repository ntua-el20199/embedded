; ModuleID = '/home/harris/workspace/knn/Debug/_sds/vhls/calcDistancesHW/solution/.autopilot/db/a.g.1.bc'
target datalayout = "e-p:32:32:32-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:32:64-f32:32:32-f64:32:64-v64:64:64-v128:128:128-a0:0:64-f80:32:32-n8:16:32-S128"
target triple = "i386-unknown-linux-gnu"

@calcDistancesHW.str = internal unnamed_addr constant [16 x i8] c"calcDistancesHW\00" ; [#uses=1 type=[16 x i8]*]
@.str9 = private unnamed_addr constant [12 x i8] c"WRITE_DISTS\00", align 1 ; [#uses=1 type=[12 x i8]*]
@.str8 = private unnamed_addr constant [12 x i8] c"hls_label_0\00", align 1 ; [#uses=1 type=[12 x i8]*]
@.str7 = private unnamed_addr constant [14 x i8] c"COMPUTE_DISTS\00", align 1 ; [#uses=1 type=[14 x i8]*]
@.str6 = private unnamed_addr constant [15 x i8] c"LOAD_MOVIE_TMP\00", align 1 ; [#uses=1 type=[15 x i8]*]
@.str5 = private unnamed_addr constant [12 x i8] c"hls_label_1\00", align 1 ; [#uses=1 type=[12 x i8]*]
@.str4 = private unnamed_addr constant [17 x i8] c"LOAD_DATA_HW_TMP\00", align 1 ; [#uses=1 type=[17 x i8]*]
@.str3 = private unnamed_addr constant [7 x i8] c"CYCLIC\00", align 1 ; [#uses=1 type=[7 x i8]*]
@.str2 = private unnamed_addr constant [9 x i8] c"COMPLETE\00", align 1 ; [#uses=1 type=[9 x i8]*]
@.str1 = private unnamed_addr constant [8 x i8] c"ap_fifo\00", align 1 ; [#uses=1 type=[8 x i8]*]
@.str = private unnamed_addr constant [1 x i8] zeroinitializer, align 1 ; [#uses=1 type=[1 x i8]*]

; [#uses=1]
declare float @llvm.sqrt.f32(float) nounwind readonly

; [#uses=10]
declare void @llvm.dbg.value(metadata, i64, metadata) nounwind readnone

; [#uses=3]
declare void @llvm.dbg.declare(metadata, metadata) nounwind readnone

; [#uses=0]
define void @calcDistancesHW(float* %data_hw, float* %dists_hw) nounwind {
  call void (...)* @_ssdm_op_SpecTopModule([16 x i8]* @calcDistancesHW.str) nounwind
  %data_hw_tmp = alloca [1024 x [32 x float]], align 4 ; [#uses=4 type=[1024 x [32 x float]]*]
  %movie_tmp = alloca [32 x float], align 4       ; [#uses=3 type=[32 x float]*]
  %dists_hw_tmp = alloca [1024 x float], align 4  ; [#uses=2 type=[1024 x float]*]
  call void @llvm.dbg.value(metadata !{float* %data_hw}, i64 0, metadata !25), !dbg !26 ; [debug line = 4:29] [debug variable = data_hw]
  call void @llvm.dbg.value(metadata !{float* %dists_hw}, i64 0, metadata !27), !dbg !28 ; [debug line = 4:45] [debug variable = dists_hw]
  call void (...)* @_ssdm_op_SpecLatency(i32 1, i32 65535, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !29 ; [debug line = 6:1]
  call void (...)* @_ssdm_op_SpecInterface(float* %data_hw, i8* getelementptr inbounds ([8 x i8]* @.str1, i32 0, i32 0), i32 0, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i32 0, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i32 0, i32 0, i32 0, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !29 ; [debug line = 6:1]
  call void (...)* @_ssdm_op_SpecInterface(float* %dists_hw, i8* getelementptr inbounds ([8 x i8]* @.str1, i32 0, i32 0), i32 0, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i32 0, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i32 0, i32 0, i32 0, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !29 ; [debug line = 6:1]
  call void @llvm.dbg.declare(metadata !{[1024 x [32 x float]]* %data_hw_tmp}, metadata !31), !dbg !36 ; [debug line = 6:11] [debug variable = data_hw_tmp]
  call void @llvm.dbg.declare(metadata !{[32 x float]* %movie_tmp}, metadata !37), !dbg !40 ; [debug line = 7:11] [debug variable = movie_tmp]
  call void @llvm.dbg.declare(metadata !{[1024 x float]* %dists_hw_tmp}, metadata !41), !dbg !44 ; [debug line = 8:11] [debug variable = dists_hw_tmp]
  %movie_tmp.addr = getelementptr inbounds [32 x float]* %movie_tmp, i32 0, i32 0, !dbg !45 ; [#uses=1 type=float*] [debug line = 11:1]
  call void (...)* @_ssdm_SpecArrayPartition(float* %movie_tmp.addr, i32 1, i8* getelementptr inbounds ([9 x i8]* @.str2, i32 0, i32 0), i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !45 ; [debug line = 11:1]
  %data_hw_tmp.addr = getelementptr inbounds [1024 x [32 x float]]* %data_hw_tmp, i32 0, i32 0, !dbg !46 ; [#uses=1 type=[32 x float]*] [debug line = 12:1]
  call void (...)* @_ssdm_SpecArrayPartition([32 x float]* %data_hw_tmp.addr, i32 2, i8* getelementptr inbounds ([7 x i8]* @.str3, i32 0, i32 0), i32 4, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !46 ; [debug line = 12:1]
  br label %1, !dbg !47                           ; [debug line = 15:19]

; <label>:1                                       ; preds = %5, %0
  %i = phi i32 [ 0, %0 ], [ %i.2, %5 ]            ; [#uses=4 type=i32]
  %exitcond5 = icmp eq i32 %i, 1024, !dbg !47     ; [#uses=1 type=i1] [debug line = 15:19]
  br i1 %exitcond5, label %.preheader7.preheader, label %2, !dbg !47 ; [debug line = 15:19]

.preheader7.preheader:                            ; preds = %1
  br label %.preheader7, !dbg !49                 ; [debug line = 24:19]

; <label>:2                                       ; preds = %1
  call void (...)* @_ssdm_op_SpecLoopName(i8* getelementptr inbounds ([17 x i8]* @.str4, i32 0, i32 0)) nounwind, !dbg !51 ; [debug line = 15:37]
  %rbegin8 = call i32 (...)* @_ssdm_op_SpecRegionBegin(i8* getelementptr inbounds ([17 x i8]* @.str4, i32 0, i32 0)) nounwind, !dbg !51 ; [#uses=1 type=i32] [debug line = 15:37]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !53 ; [debug line = 16:1]
  %tmp = mul i32 %i, 32, !dbg !54                 ; [#uses=1 type=i32] [debug line = 19:2]
  br label %3, !dbg !57                           ; [debug line = 17:16]

; <label>:3                                       ; preds = %4, %2
  %j = phi i32 [ 0, %2 ], [ %j.1, %4 ]            ; [#uses=4 type=i32]
  %exitcond4 = icmp eq i32 %j, 32, !dbg !57       ; [#uses=1 type=i1] [debug line = 17:16]
  br i1 %exitcond4, label %5, label %4, !dbg !57  ; [debug line = 17:16]

; <label>:4                                       ; preds = %3
  %rbegin2 = call i32 (...)* @_ssdm_op_SpecRegionBegin(i8* getelementptr inbounds ([12 x i8]* @.str5, i32 0, i32 0)) nounwind, !dbg !58 ; [#uses=1 type=i32] [debug line = 17:32]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !59 ; [debug line = 18:1]
  %tmp.3 = add nsw i32 %j, %tmp, !dbg !54         ; [#uses=1 type=i32] [debug line = 19:2]
  %data_hw.addr = getelementptr inbounds float* %data_hw, i32 %tmp.3, !dbg !54 ; [#uses=1 type=float*] [debug line = 19:2]
  %data_hw.load = load float* %data_hw.addr, align 4, !dbg !54 ; [#uses=2 type=float] [debug line = 19:2]
  call void (...)* @_ssdm_SpecKeepArrayLoad(float %data_hw.load) nounwind
  %data_hw_tmp.addr.2 = getelementptr inbounds [1024 x [32 x float]]* %data_hw_tmp, i32 0, i32 %i, i32 %j, !dbg !54 ; [#uses=1 type=float*] [debug line = 19:2]
  store float %data_hw.load, float* %data_hw_tmp.addr.2, align 4, !dbg !54 ; [debug line = 19:2]
  %rend17 = call i32 (...)* @_ssdm_op_SpecRegionEnd(i8* getelementptr inbounds ([12 x i8]* @.str5, i32 0, i32 0), i32 %rbegin2) nounwind, !dbg !60 ; [#uses=0 type=i32] [debug line = 20:9]
  %j.1 = add nsw i32 %j, 1, !dbg !61              ; [#uses=1 type=i32] [debug line = 17:26]
  call void @llvm.dbg.value(metadata !{i32 %j.1}, i64 0, metadata !62), !dbg !61 ; [debug line = 17:26] [debug variable = j]
  br label %3, !dbg !61                           ; [debug line = 17:26]

; <label>:5                                       ; preds = %3
  %rend9 = call i32 (...)* @_ssdm_op_SpecRegionEnd(i8* getelementptr inbounds ([17 x i8]* @.str4, i32 0, i32 0), i32 %rbegin8) nounwind, !dbg !63 ; [#uses=0 type=i32] [debug line = 21:5]
  %i.2 = add nsw i32 %i, 1, !dbg !64              ; [#uses=1 type=i32] [debug line = 15:31]
  call void @llvm.dbg.value(metadata !{i32 %i.2}, i64 0, metadata !65), !dbg !64 ; [debug line = 15:31] [debug variable = i]
  br label %1, !dbg !64                           ; [debug line = 15:31]

.preheader7:                                      ; preds = %6, %.preheader7.preheader
  %i1 = phi i32 [ %i.1, %6 ], [ 0, %.preheader7.preheader ] ; [#uses=4 type=i32]
  %exitcond3 = icmp eq i32 %i1, 32, !dbg !49      ; [#uses=1 type=i1] [debug line = 24:19]
  br i1 %exitcond3, label %.preheader6.preheader, label %6, !dbg !49 ; [debug line = 24:19]

.preheader6.preheader:                            ; preds = %.preheader7
  br label %.preheader6, !dbg !66                 ; [debug line = 30:19]

; <label>:6                                       ; preds = %.preheader7
  call void (...)* @_ssdm_op_SpecLoopName(i8* getelementptr inbounds ([15 x i8]* @.str6, i32 0, i32 0)) nounwind, !dbg !68 ; [debug line = 24:35]
  %rbegin1 = call i32 (...)* @_ssdm_op_SpecRegionBegin(i8* getelementptr inbounds ([15 x i8]* @.str6, i32 0, i32 0)) nounwind, !dbg !68 ; [#uses=1 type=i32] [debug line = 24:35]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !70 ; [debug line = 25:1]
  %data_hw_tmp.addr.1 = getelementptr inbounds [1024 x [32 x float]]* %data_hw_tmp, i32 0, i32 0, i32 %i1, !dbg !71 ; [#uses=1 type=float*] [debug line = 26:2]
  %data_hw_tmp.load = load float* %data_hw_tmp.addr.1, align 4, !dbg !71 ; [#uses=2 type=float] [debug line = 26:2]
  call void (...)* @_ssdm_SpecKeepArrayLoad(float %data_hw_tmp.load) nounwind
  %movie_tmp.addr.1 = getelementptr inbounds [32 x float]* %movie_tmp, i32 0, i32 %i1, !dbg !71 ; [#uses=1 type=float*] [debug line = 26:2]
  store float %data_hw_tmp.load, float* %movie_tmp.addr.1, align 4, !dbg !71 ; [debug line = 26:2]
  %rend11 = call i32 (...)* @_ssdm_op_SpecRegionEnd(i8* getelementptr inbounds ([15 x i8]* @.str6, i32 0, i32 0), i32 %rbegin1) nounwind, !dbg !72 ; [#uses=0 type=i32] [debug line = 27:5]
  %i.1 = add nsw i32 %i1, 1, !dbg !73             ; [#uses=1 type=i32] [debug line = 24:29]
  call void @llvm.dbg.value(metadata !{i32 %i.1}, i64 0, metadata !74), !dbg !73 ; [debug line = 24:29] [debug variable = i]
  br label %.preheader7, !dbg !73                 ; [debug line = 24:29]

.preheader6:                                      ; preds = %10, %.preheader6.preheader
  %i2 = phi i32 [ %i.4, %10 ], [ 0, %.preheader6.preheader ] ; [#uses=4 type=i32]
  %exitcond2 = icmp eq i32 %i2, 1024, !dbg !66    ; [#uses=1 type=i1] [debug line = 30:19]
  br i1 %exitcond2, label %.preheader.preheader, label %7, !dbg !66 ; [debug line = 30:19]

.preheader.preheader:                             ; preds = %.preheader6
  br label %.preheader, !dbg !75                  ; [debug line = 45:19]

; <label>:7                                       ; preds = %.preheader6
  call void (...)* @_ssdm_op_SpecLoopName(i8* getelementptr inbounds ([14 x i8]* @.str7, i32 0, i32 0)) nounwind, !dbg !77 ; [debug line = 30:37]
  %rbegin = call i32 (...)* @_ssdm_op_SpecRegionBegin(i8* getelementptr inbounds ([14 x i8]* @.str7, i32 0, i32 0)) nounwind, !dbg !77 ; [#uses=1 type=i32] [debug line = 30:37]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !79 ; [debug line = 31:1]
  br label %8, !dbg !80                           ; [debug line = 34:23]

; <label>:8                                       ; preds = %9, %7
  %sum = phi float [ 0.000000e+00, %7 ], [ %sum.1, %9 ] ; [#uses=2 type=float]
  %j3 = phi i32 [ 0, %7 ], [ %j.2, %9 ]           ; [#uses=4 type=i32]
  %exitcond1 = icmp eq i32 %j3, 32, !dbg !80      ; [#uses=1 type=i1] [debug line = 34:23]
  br i1 %exitcond1, label %10, label %9, !dbg !80 ; [debug line = 34:23]

; <label>:9                                       ; preds = %8
  %rbegin4 = call i32 (...)* @_ssdm_op_SpecRegionBegin(i8* getelementptr inbounds ([12 x i8]* @.str8, i32 0, i32 0)) nounwind, !dbg !82 ; [#uses=1 type=i32] [debug line = 34:39]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !84 ; [debug line = 35:1]
  call void (...)* @_ssdm_Unroll(i32 1, i32 0, i32 4, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !85 ; [debug line = 36:1]
  %data_hw_tmp.addr.3 = getelementptr inbounds [1024 x [32 x float]]* %data_hw_tmp, i32 0, i32 %i2, i32 %j3, !dbg !86 ; [#uses=1 type=float*] [debug line = 37:47]
  %data_hw_tmp.load.1 = load float* %data_hw_tmp.addr.3, align 4, !dbg !86 ; [#uses=2 type=float] [debug line = 37:47]
  call void (...)* @_ssdm_SpecKeepArrayLoad(float %data_hw_tmp.load.1) nounwind
  %movie_tmp.addr.2 = getelementptr inbounds [32 x float]* %movie_tmp, i32 0, i32 %j3, !dbg !86 ; [#uses=1 type=float*] [debug line = 37:47]
  %movie_tmp.load = load float* %movie_tmp.addr.2, align 4, !dbg !86 ; [#uses=2 type=float] [debug line = 37:47]
  call void (...)* @_ssdm_SpecKeepArrayLoad(float %movie_tmp.load) nounwind
  %diff = fsub float %data_hw_tmp.load.1, %movie_tmp.load, !dbg !86 ; [#uses=2 type=float] [debug line = 37:47]
  call void @llvm.dbg.value(metadata !{float %diff}, i64 0, metadata !87), !dbg !86 ; [debug line = 37:47] [debug variable = diff]
  %tmp.8 = fmul float %diff, %diff, !dbg !88      ; [#uses=1 type=float] [debug line = 38:13]
  %sum.1 = fadd float %sum, %tmp.8, !dbg !88      ; [#uses=1 type=float] [debug line = 38:13]
  call void @llvm.dbg.value(metadata !{float %sum.1}, i64 0, metadata !89), !dbg !88 ; [debug line = 38:13] [debug variable = sum]
  %rend15 = call i32 (...)* @_ssdm_op_SpecRegionEnd(i8* getelementptr inbounds ([12 x i8]* @.str8, i32 0, i32 0), i32 %rbegin4) nounwind, !dbg !90 ; [#uses=0 type=i32] [debug line = 39:9]
  %j.2 = add nsw i32 %j3, 1, !dbg !91             ; [#uses=1 type=i32] [debug line = 34:33]
  call void @llvm.dbg.value(metadata !{i32 %j.2}, i64 0, metadata !92), !dbg !91 ; [debug line = 34:33] [debug variable = j]
  br label %8, !dbg !91                           ; [debug line = 34:33]

; <label>:10                                      ; preds = %8
  %sum.0.lcssa = phi float [ %sum, %8 ]           ; [#uses=1 type=float]
  %tmp.6 = call float @llvm.sqrt.f32(float %sum.0.lcssa), !dbg !93 ; [#uses=1 type=float] [debug line = 40:27]
  %dists_hw_tmp.addr.1 = getelementptr inbounds [1024 x float]* %dists_hw_tmp, i32 0, i32 %i2, !dbg !93 ; [#uses=1 type=float*] [debug line = 40:27]
  store float %tmp.6, float* %dists_hw_tmp.addr.1, align 4, !dbg !93 ; [debug line = 40:27]
  %rend = call i32 (...)* @_ssdm_op_SpecRegionEnd(i8* getelementptr inbounds ([14 x i8]* @.str7, i32 0, i32 0), i32 %rbegin) nounwind, !dbg !94 ; [#uses=0 type=i32] [debug line = 41:5]
  %i.4 = add nsw i32 %i2, 1, !dbg !95             ; [#uses=1 type=i32] [debug line = 30:31]
  call void @llvm.dbg.value(metadata !{i32 %i.4}, i64 0, metadata !96), !dbg !95 ; [debug line = 30:31] [debug variable = i]
  br label %.preheader6, !dbg !95                 ; [debug line = 30:31]

.preheader:                                       ; preds = %11, %.preheader.preheader
  %i4 = phi i32 [ %i.3, %11 ], [ 0, %.preheader.preheader ] ; [#uses=4 type=i32]
  %exitcond = icmp eq i32 %i4, 1024, !dbg !75     ; [#uses=1 type=i1] [debug line = 45:19]
  br i1 %exitcond, label %12, label %11, !dbg !75 ; [debug line = 45:19]

; <label>:11                                      ; preds = %.preheader
  call void (...)* @_ssdm_op_SpecLoopName(i8* getelementptr inbounds ([12 x i8]* @.str9, i32 0, i32 0)) nounwind, !dbg !97 ; [debug line = 45:37]
  %rbegin3 = call i32 (...)* @_ssdm_op_SpecRegionBegin(i8* getelementptr inbounds ([12 x i8]* @.str9, i32 0, i32 0)) nounwind, !dbg !97 ; [#uses=1 type=i32] [debug line = 45:37]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !99 ; [debug line = 46:1]
  %dists_hw_tmp.addr = getelementptr inbounds [1024 x float]* %dists_hw_tmp, i32 0, i32 %i4, !dbg !100 ; [#uses=1 type=float*] [debug line = 47:2]
  %dists_hw_tmp.load = load float* %dists_hw_tmp.addr, align 4, !dbg !100 ; [#uses=2 type=float] [debug line = 47:2]
  call void (...)* @_ssdm_SpecKeepArrayLoad(float %dists_hw_tmp.load) nounwind
  %dists_hw.addr = getelementptr inbounds float* %dists_hw, i32 %i4, !dbg !100 ; [#uses=1 type=float*] [debug line = 47:2]
  store float %dists_hw_tmp.load, float* %dists_hw.addr, align 4, !dbg !100 ; [debug line = 47:2]
  %rend13 = call i32 (...)* @_ssdm_op_SpecRegionEnd(i8* getelementptr inbounds ([12 x i8]* @.str9, i32 0, i32 0), i32 %rbegin3) nounwind, !dbg !101 ; [#uses=0 type=i32] [debug line = 48:5]
  %i.3 = add nsw i32 %i4, 1, !dbg !102            ; [#uses=1 type=i32] [debug line = 45:31]
  call void @llvm.dbg.value(metadata !{i32 %i.3}, i64 0, metadata !103), !dbg !102 ; [debug line = 45:31] [debug variable = i]
  br label %.preheader, !dbg !102                 ; [debug line = 45:31]

; <label>:12                                      ; preds = %.preheader
  ret void, !dbg !104                             ; [debug line = 49:1]
}

; [#uses=1]
declare void @_ssdm_op_SpecTopModule(...)

; [#uses=6]
declare i32 @_ssdm_op_SpecRegionEnd(...)

; [#uses=6]
declare i32 @_ssdm_op_SpecRegionBegin(...)

; [#uses=6]
declare void @_ssdm_op_SpecPipeline(...) nounwind

; [#uses=4]
declare void @_ssdm_op_SpecLoopName(...) nounwind

; [#uses=1]
declare void @_ssdm_op_SpecLatency(...) nounwind

; [#uses=2]
declare void @_ssdm_op_SpecInterface(...) nounwind

; [#uses=1]
declare void @_ssdm_Unroll(...) nounwind

; [#uses=5]
declare void @_ssdm_SpecKeepArrayLoad(...)

; [#uses=2]
declare void @_ssdm_SpecArrayPartition(...) nounwind

!llvm.dbg.cu = !{!0}
!opencl.kernels = !{!18}
!hls.encrypted.func = !{}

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
!25 = metadata !{i32 786689, metadata !5, metadata !"data_hw", metadata !6, i32 16777220, metadata !9, i32 0, i32 0} ; [ DW_TAG_arg_variable ]
!26 = metadata !{i32 4, i32 29, metadata !5, null}
!27 = metadata !{i32 786689, metadata !5, metadata !"dists_hw", metadata !6, i32 33554436, metadata !9, i32 0, i32 0} ; [ DW_TAG_arg_variable ]
!28 = metadata !{i32 4, i32 45, metadata !5, null}
!29 = metadata !{i32 6, i32 1, metadata !30, null}
!30 = metadata !{i32 786443, metadata !5, i32 5, i32 1, metadata !6, i32 0} ; [ DW_TAG_lexical_block ]
!31 = metadata !{i32 786688, metadata !30, metadata !"data_hw_tmp", metadata !6, i32 6, metadata !32, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!32 = metadata !{i32 786433, null, metadata !"", null, i32 0, i64 1048576, i64 32, i32 0, i32 0, metadata !10, metadata !33, i32 0, i32 0} ; [ DW_TAG_array_type ]
!33 = metadata !{metadata !34, metadata !35}
!34 = metadata !{i32 786465, i64 0, i64 1023}     ; [ DW_TAG_subrange_type ]
!35 = metadata !{i32 786465, i64 0, i64 31}       ; [ DW_TAG_subrange_type ]
!36 = metadata !{i32 6, i32 11, metadata !30, null}
!37 = metadata !{i32 786688, metadata !30, metadata !"movie_tmp", metadata !6, i32 7, metadata !38, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!38 = metadata !{i32 786433, null, metadata !"", null, i32 0, i64 1024, i64 32, i32 0, i32 0, metadata !10, metadata !39, i32 0, i32 0} ; [ DW_TAG_array_type ]
!39 = metadata !{metadata !35}
!40 = metadata !{i32 7, i32 11, metadata !30, null}
!41 = metadata !{i32 786688, metadata !30, metadata !"dists_hw_tmp", metadata !6, i32 8, metadata !42, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!42 = metadata !{i32 786433, null, metadata !"", null, i32 0, i64 32768, i64 32, i32 0, i32 0, metadata !10, metadata !43, i32 0, i32 0} ; [ DW_TAG_array_type ]
!43 = metadata !{metadata !34}
!44 = metadata !{i32 8, i32 11, metadata !30, null}
!45 = metadata !{i32 11, i32 1, metadata !30, null}
!46 = metadata !{i32 12, i32 1, metadata !30, null}
!47 = metadata !{i32 15, i32 19, metadata !48, null}
!48 = metadata !{i32 786443, metadata !30, i32 15, i32 5, metadata !6, i32 1} ; [ DW_TAG_lexical_block ]
!49 = metadata !{i32 24, i32 19, metadata !50, null}
!50 = metadata !{i32 786443, metadata !30, i32 24, i32 5, metadata !6, i32 5} ; [ DW_TAG_lexical_block ]
!51 = metadata !{i32 15, i32 37, metadata !52, null}
!52 = metadata !{i32 786443, metadata !48, i32 15, i32 36, metadata !6, i32 2} ; [ DW_TAG_lexical_block ]
!53 = metadata !{i32 16, i32 1, metadata !52, null}
!54 = metadata !{i32 19, i32 2, metadata !55, null}
!55 = metadata !{i32 786443, metadata !56, i32 17, i32 31, metadata !6, i32 4} ; [ DW_TAG_lexical_block ]
!56 = metadata !{i32 786443, metadata !52, i32 17, i32 2, metadata !6, i32 3} ; [ DW_TAG_lexical_block ]
!57 = metadata !{i32 17, i32 16, metadata !56, null}
!58 = metadata !{i32 17, i32 32, metadata !55, null}
!59 = metadata !{i32 18, i32 1, metadata !55, null}
!60 = metadata !{i32 20, i32 9, metadata !55, null}
!61 = metadata !{i32 17, i32 26, metadata !56, null}
!62 = metadata !{i32 786688, metadata !56, metadata !"j", metadata !6, i32 17, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!63 = metadata !{i32 21, i32 5, metadata !52, null}
!64 = metadata !{i32 15, i32 31, metadata !48, null}
!65 = metadata !{i32 786688, metadata !48, metadata !"i", metadata !6, i32 15, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!66 = metadata !{i32 30, i32 19, metadata !67, null}
!67 = metadata !{i32 786443, metadata !30, i32 30, i32 5, metadata !6, i32 7} ; [ DW_TAG_lexical_block ]
!68 = metadata !{i32 24, i32 35, metadata !69, null}
!69 = metadata !{i32 786443, metadata !50, i32 24, i32 34, metadata !6, i32 6} ; [ DW_TAG_lexical_block ]
!70 = metadata !{i32 25, i32 1, metadata !69, null}
!71 = metadata !{i32 26, i32 2, metadata !69, null}
!72 = metadata !{i32 27, i32 5, metadata !69, null}
!73 = metadata !{i32 24, i32 29, metadata !50, null}
!74 = metadata !{i32 786688, metadata !50, metadata !"i", metadata !6, i32 24, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!75 = metadata !{i32 45, i32 19, metadata !76, null}
!76 = metadata !{i32 786443, metadata !30, i32 45, i32 5, metadata !6, i32 11} ; [ DW_TAG_lexical_block ]
!77 = metadata !{i32 30, i32 37, metadata !78, null}
!78 = metadata !{i32 786443, metadata !67, i32 30, i32 36, metadata !6, i32 8} ; [ DW_TAG_lexical_block ]
!79 = metadata !{i32 31, i32 1, metadata !78, null}
!80 = metadata !{i32 34, i32 23, metadata !81, null}
!81 = metadata !{i32 786443, metadata !78, i32 34, i32 9, metadata !6, i32 9} ; [ DW_TAG_lexical_block ]
!82 = metadata !{i32 34, i32 39, metadata !83, null}
!83 = metadata !{i32 786443, metadata !81, i32 34, i32 38, metadata !6, i32 10} ; [ DW_TAG_lexical_block ]
!84 = metadata !{i32 35, i32 1, metadata !83, null}
!85 = metadata !{i32 36, i32 1, metadata !83, null}
!86 = metadata !{i32 37, i32 47, metadata !83, null}
!87 = metadata !{i32 786688, metadata !83, metadata !"diff", metadata !6, i32 37, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!88 = metadata !{i32 38, i32 13, metadata !83, null}
!89 = metadata !{i32 786688, metadata !78, metadata !"sum", metadata !6, i32 32, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!90 = metadata !{i32 39, i32 9, metadata !83, null}
!91 = metadata !{i32 34, i32 33, metadata !81, null}
!92 = metadata !{i32 786688, metadata !81, metadata !"j", metadata !6, i32 34, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!93 = metadata !{i32 40, i32 27, metadata !78, null}
!94 = metadata !{i32 41, i32 5, metadata !78, null}
!95 = metadata !{i32 30, i32 31, metadata !67, null}
!96 = metadata !{i32 786688, metadata !67, metadata !"i", metadata !6, i32 30, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!97 = metadata !{i32 45, i32 37, metadata !98, null}
!98 = metadata !{i32 786443, metadata !76, i32 45, i32 36, metadata !6, i32 12} ; [ DW_TAG_lexical_block ]
!99 = metadata !{i32 46, i32 1, metadata !98, null}
!100 = metadata !{i32 47, i32 2, metadata !98, null}
!101 = metadata !{i32 48, i32 5, metadata !98, null}
!102 = metadata !{i32 45, i32 31, metadata !76, null}
!103 = metadata !{i32 786688, metadata !76, metadata !"i", metadata !6, i32 45, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!104 = metadata !{i32 49, i32 1, metadata !30, null}
