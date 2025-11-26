; ModuleID = '/home/harris/workspace/knn/Debug/_sds/vhls/calcDistancesHW/solution/.autopilot/db/a.g.bc'
target datalayout = "e-p:32:32:32-i1:8:8-i8:8:8-i16:16:16-i32:32:32-i64:32:64-f32:32:32-f64:32:64-v64:64:64-v128:128:128-a0:0:64-f80:32:32-n8:16:32-S128"
target triple = "i386-unknown-linux-gnu"

@.str = private unnamed_addr constant [1 x i8] zeroinitializer, align 1 ; [#uses=1 type=[1 x i8]*]
@.str1 = private unnamed_addr constant [8 x i8] c"ap_fifo\00", align 1 ; [#uses=1 type=[8 x i8]*]
@.str2 = private unnamed_addr constant [9 x i8] c"COMPLETE\00", align 1 ; [#uses=1 type=[9 x i8]*]
@.str3 = private unnamed_addr constant [7 x i8] c"CYCLIC\00", align 1 ; [#uses=1 type=[7 x i8]*]
@.str4 = private unnamed_addr constant [17 x i8] c"LOAD_DATA_HW_TMP\00", align 1 ; [#uses=1 type=[17 x i8]*]
@.str5 = private unnamed_addr constant [12 x i8] c"hls_label_1\00", align 1 ; [#uses=1 type=[12 x i8]*]
@.str6 = private unnamed_addr constant [15 x i8] c"LOAD_MOVIE_TMP\00", align 1 ; [#uses=1 type=[15 x i8]*]
@.str7 = private unnamed_addr constant [14 x i8] c"COMPUTE_DISTS\00", align 1 ; [#uses=1 type=[14 x i8]*]
@.str8 = private unnamed_addr constant [12 x i8] c"hls_label_0\00", align 1 ; [#uses=1 type=[12 x i8]*]
@.str9 = private unnamed_addr constant [12 x i8] c"WRITE_DISTS\00", align 1 ; [#uses=1 type=[12 x i8]*]
@signgam = external global i32                    ; [#uses=0 type=i32*]

; [#uses=0]
define void @_Z15calcDistancesHWPfS_(float* %data_hw, float* %dists_hw) nounwind {
  %1 = alloca float*, align 4                     ; [#uses=3 type=float**]
  %2 = alloca float*, align 4                     ; [#uses=3 type=float**]
  %data_hw_tmp = alloca [1024 x [32 x float]], align 4 ; [#uses=4 type=[1024 x [32 x float]]*]
  %movie_tmp = alloca [32 x float], align 4       ; [#uses=3 type=[32 x float]*]
  %dists_hw_tmp = alloca [1024 x float], align 4  ; [#uses=2 type=[1024 x float]*]
  %i = alloca i32, align 4                        ; [#uses=6 type=i32*]
  %j = alloca i32, align 4                        ; [#uses=6 type=i32*]
  %i1 = alloca i32, align 4                       ; [#uses=6 type=i32*]
  %i2 = alloca i32, align 4                       ; [#uses=6 type=i32*]
  %sum = alloca float, align 4                    ; [#uses=4 type=float*]
  %j3 = alloca i32, align 4                       ; [#uses=6 type=i32*]
  %diff = alloca float, align 4                   ; [#uses=3 type=float*]
  %i4 = alloca i32, align 4                       ; [#uses=6 type=i32*]
  store float* %data_hw, float** %1, align 4
  call void @llvm.dbg.declare(metadata !{float** %1}, metadata !25), !dbg !26 ; [debug line = 4:29] [debug variable = data_hw]
  store float* %dists_hw, float** %2, align 4
  call void @llvm.dbg.declare(metadata !{float** %2}, metadata !27), !dbg !28 ; [debug line = 4:45] [debug variable = dists_hw]
  call void (...)* @_ssdm_op_SpecLatency(i32 1, i32 65535, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !29 ; [debug line = 6:1]
  %3 = load float** %1, align 4, !dbg !29         ; [#uses=1 type=float*] [debug line = 6:1]
  call void (...)* @_ssdm_op_SpecInterface(float* %3, i8* getelementptr inbounds ([8 x i8]* @.str1, i32 0, i32 0), i32 0, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i32 0, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i32 0, i32 0, i32 0, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !29 ; [debug line = 6:1]
  %4 = load float** %2, align 4, !dbg !29         ; [#uses=1 type=float*] [debug line = 6:1]
  call void (...)* @_ssdm_op_SpecInterface(float* %4, i8* getelementptr inbounds ([8 x i8]* @.str1, i32 0, i32 0), i32 0, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i32 0, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i32 0, i32 0, i32 0, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0), i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !29 ; [debug line = 6:1]
  call void @llvm.dbg.declare(metadata !{[1024 x [32 x float]]* %data_hw_tmp}, metadata !31), !dbg !36 ; [debug line = 6:11] [debug variable = data_hw_tmp]
  call void @llvm.dbg.declare(metadata !{[32 x float]* %movie_tmp}, metadata !37), !dbg !40 ; [debug line = 7:11] [debug variable = movie_tmp]
  call void @llvm.dbg.declare(metadata !{[1024 x float]* %dists_hw_tmp}, metadata !41), !dbg !44 ; [debug line = 8:11] [debug variable = dists_hw_tmp]
  %5 = getelementptr inbounds [32 x float]* %movie_tmp, i32 0, i32 0, !dbg !45 ; [#uses=1 type=float*] [debug line = 11:1]
  call void (...)* @_ssdm_SpecArrayPartition(float* %5, i32 1, i8* getelementptr inbounds ([9 x i8]* @.str2, i32 0, i32 0), i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !45 ; [debug line = 11:1]
  %6 = getelementptr inbounds [1024 x [32 x float]]* %data_hw_tmp, i32 0, i32 0, !dbg !46 ; [#uses=1 type=[32 x float]*] [debug line = 12:1]
  call void (...)* @_ssdm_SpecArrayPartition([32 x float]* %6, i32 2, i8* getelementptr inbounds ([7 x i8]* @.str3, i32 0, i32 0), i32 4, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !46 ; [debug line = 12:1]
  br label %7, !dbg !46                           ; [debug line = 12:1]

; <label>:7                                       ; preds = %0
  call void @llvm.dbg.declare(metadata !{i32* %i}, metadata !47), !dbg !49 ; [debug line = 15:14] [debug variable = i]
  store i32 0, i32* %i, align 4, !dbg !50         ; [debug line = 15:19]
  br label %8, !dbg !50                           ; [debug line = 15:19]

; <label>:8                                       ; preds = %31, %7
  %9 = load i32* %i, align 4, !dbg !50            ; [#uses=1 type=i32] [debug line = 15:19]
  %10 = icmp slt i32 %9, 1024, !dbg !50           ; [#uses=1 type=i1] [debug line = 15:19]
  br i1 %10, label %11, label %34, !dbg !50       ; [debug line = 15:19]

; <label>:11                                      ; preds = %8
  call void (...)* @_ssdm_op_SpecLoopName(i8* getelementptr inbounds ([17 x i8]* @.str4, i32 0, i32 0)) nounwind, !dbg !51 ; [debug line = 15:37]
  call void (...)* @_ssdm_RegionBegin(i8* getelementptr inbounds ([17 x i8]* @.str4, i32 0, i32 0)) nounwind, !dbg !51 ; [debug line = 15:37]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !53 ; [debug line = 16:1]
  call void @llvm.dbg.declare(metadata !{i32* %j}, metadata !54), !dbg !56 ; [debug line = 17:11] [debug variable = j]
  store i32 0, i32* %j, align 4, !dbg !57         ; [debug line = 17:16]
  br label %12, !dbg !57                          ; [debug line = 17:16]

; <label>:12                                      ; preds = %27, %11
  %13 = load i32* %j, align 4, !dbg !57           ; [#uses=1 type=i32] [debug line = 17:16]
  %14 = icmp slt i32 %13, 32, !dbg !57            ; [#uses=1 type=i1] [debug line = 17:16]
  br i1 %14, label %15, label %30, !dbg !57       ; [debug line = 17:16]

; <label>:15                                      ; preds = %12
  call void (...)* @_ssdm_RegionBegin(i8* getelementptr inbounds ([12 x i8]* @.str5, i32 0, i32 0)) nounwind, !dbg !58 ; [debug line = 17:32]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !60 ; [debug line = 18:1]
  %16 = load i32* %i, align 4, !dbg !61           ; [#uses=1 type=i32] [debug line = 19:2]
  %17 = mul nsw i32 %16, 32, !dbg !61             ; [#uses=1 type=i32] [debug line = 19:2]
  %18 = load i32* %j, align 4, !dbg !61           ; [#uses=1 type=i32] [debug line = 19:2]
  %19 = add nsw i32 %17, %18, !dbg !61            ; [#uses=1 type=i32] [debug line = 19:2]
  %20 = load float** %1, align 4, !dbg !61        ; [#uses=1 type=float*] [debug line = 19:2]
  %21 = getelementptr inbounds float* %20, i32 %19, !dbg !61 ; [#uses=1 type=float*] [debug line = 19:2]
  %22 = load float* %21, align 4, !dbg !61        ; [#uses=1 type=float] [debug line = 19:2]
  %23 = load i32* %j, align 4, !dbg !61           ; [#uses=1 type=i32] [debug line = 19:2]
  %24 = load i32* %i, align 4, !dbg !61           ; [#uses=1 type=i32] [debug line = 19:2]
  %25 = getelementptr inbounds [1024 x [32 x float]]* %data_hw_tmp, i32 0, i32 %24, !dbg !61 ; [#uses=1 type=[32 x float]*] [debug line = 19:2]
  %26 = getelementptr inbounds [32 x float]* %25, i32 0, i32 %23, !dbg !61 ; [#uses=1 type=float*] [debug line = 19:2]
  store float %22, float* %26, align 4, !dbg !61  ; [debug line = 19:2]
  call void (...)* @_ssdm_RegionEnd(i8* getelementptr inbounds ([12 x i8]* @.str5, i32 0, i32 0)) nounwind, !dbg !62 ; [debug line = 20:9]
  br label %27, !dbg !62                          ; [debug line = 20:9]

; <label>:27                                      ; preds = %15
  %28 = load i32* %j, align 4, !dbg !63           ; [#uses=1 type=i32] [debug line = 17:26]
  %29 = add nsw i32 %28, 1, !dbg !63              ; [#uses=1 type=i32] [debug line = 17:26]
  store i32 %29, i32* %j, align 4, !dbg !63       ; [debug line = 17:26]
  br label %12, !dbg !63                          ; [debug line = 17:26]

; <label>:30                                      ; preds = %12
  call void (...)* @_ssdm_RegionEnd(i8* getelementptr inbounds ([17 x i8]* @.str4, i32 0, i32 0)) nounwind, !dbg !64 ; [debug line = 21:5]
  br label %31, !dbg !64                          ; [debug line = 21:5]

; <label>:31                                      ; preds = %30
  %32 = load i32* %i, align 4, !dbg !65           ; [#uses=1 type=i32] [debug line = 15:31]
  %33 = add nsw i32 %32, 1, !dbg !65              ; [#uses=1 type=i32] [debug line = 15:31]
  store i32 %33, i32* %i, align 4, !dbg !65       ; [debug line = 15:31]
  br label %8, !dbg !65                           ; [debug line = 15:31]

; <label>:34                                      ; preds = %8
  br label %35, !dbg !66                          ; [debug line = 21:5]

; <label>:35                                      ; preds = %34
  call void @llvm.dbg.declare(metadata !{i32* %i1}, metadata !67), !dbg !69 ; [debug line = 24:14] [debug variable = i]
  store i32 0, i32* %i1, align 4, !dbg !70        ; [debug line = 24:19]
  br label %36, !dbg !70                          ; [debug line = 24:19]

; <label>:36                                      ; preds = %46, %35
  %37 = load i32* %i1, align 4, !dbg !70          ; [#uses=1 type=i32] [debug line = 24:19]
  %38 = icmp slt i32 %37, 32, !dbg !70            ; [#uses=1 type=i1] [debug line = 24:19]
  br i1 %38, label %39, label %49, !dbg !70       ; [debug line = 24:19]

; <label>:39                                      ; preds = %36
  call void (...)* @_ssdm_op_SpecLoopName(i8* getelementptr inbounds ([15 x i8]* @.str6, i32 0, i32 0)) nounwind, !dbg !71 ; [debug line = 24:35]
  call void (...)* @_ssdm_RegionBegin(i8* getelementptr inbounds ([15 x i8]* @.str6, i32 0, i32 0)) nounwind, !dbg !71 ; [debug line = 24:35]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !73 ; [debug line = 25:1]
  %40 = load i32* %i1, align 4, !dbg !74          ; [#uses=1 type=i32] [debug line = 26:2]
  %41 = getelementptr inbounds [1024 x [32 x float]]* %data_hw_tmp, i32 0, i32 0, !dbg !74 ; [#uses=1 type=[32 x float]*] [debug line = 26:2]
  %42 = getelementptr inbounds [32 x float]* %41, i32 0, i32 %40, !dbg !74 ; [#uses=1 type=float*] [debug line = 26:2]
  %43 = load float* %42, align 4, !dbg !74        ; [#uses=1 type=float] [debug line = 26:2]
  %44 = load i32* %i1, align 4, !dbg !74          ; [#uses=1 type=i32] [debug line = 26:2]
  %45 = getelementptr inbounds [32 x float]* %movie_tmp, i32 0, i32 %44, !dbg !74 ; [#uses=1 type=float*] [debug line = 26:2]
  store float %43, float* %45, align 4, !dbg !74  ; [debug line = 26:2]
  call void (...)* @_ssdm_RegionEnd(i8* getelementptr inbounds ([15 x i8]* @.str6, i32 0, i32 0)) nounwind, !dbg !75 ; [debug line = 27:5]
  br label %46, !dbg !75                          ; [debug line = 27:5]

; <label>:46                                      ; preds = %39
  %47 = load i32* %i1, align 4, !dbg !76          ; [#uses=1 type=i32] [debug line = 24:29]
  %48 = add nsw i32 %47, 1, !dbg !76              ; [#uses=1 type=i32] [debug line = 24:29]
  store i32 %48, i32* %i1, align 4, !dbg !76      ; [debug line = 24:29]
  br label %36, !dbg !76                          ; [debug line = 24:29]

; <label>:49                                      ; preds = %36
  br label %50, !dbg !77                          ; [debug line = 27:5]

; <label>:50                                      ; preds = %49
  call void @llvm.dbg.declare(metadata !{i32* %i2}, metadata !78), !dbg !80 ; [debug line = 30:14] [debug variable = i]
  store i32 0, i32* %i2, align 4, !dbg !81        ; [debug line = 30:19]
  br label %51, !dbg !81                          ; [debug line = 30:19]

; <label>:51                                      ; preds = %81, %50
  %52 = load i32* %i2, align 4, !dbg !81          ; [#uses=1 type=i32] [debug line = 30:19]
  %53 = icmp slt i32 %52, 1024, !dbg !81          ; [#uses=1 type=i1] [debug line = 30:19]
  br i1 %53, label %54, label %84, !dbg !81       ; [debug line = 30:19]

; <label>:54                                      ; preds = %51
  call void (...)* @_ssdm_op_SpecLoopName(i8* getelementptr inbounds ([14 x i8]* @.str7, i32 0, i32 0)) nounwind, !dbg !82 ; [debug line = 30:37]
  call void (...)* @_ssdm_RegionBegin(i8* getelementptr inbounds ([14 x i8]* @.str7, i32 0, i32 0)) nounwind, !dbg !82 ; [debug line = 30:37]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !84 ; [debug line = 31:1]
  call void @llvm.dbg.declare(metadata !{float* %sum}, metadata !85), !dbg !86 ; [debug line = 32:8] [debug variable = sum]
  store float 0.000000e+00, float* %sum, align 4, !dbg !87 ; [debug line = 32:18]
  call void @llvm.dbg.declare(metadata !{i32* %j3}, metadata !88), !dbg !90 ; [debug line = 34:18] [debug variable = j]
  store i32 0, i32* %j3, align 4, !dbg !91        ; [debug line = 34:23]
  br label %55, !dbg !91                          ; [debug line = 34:23]

; <label>:55                                      ; preds = %73, %54
  %56 = load i32* %j3, align 4, !dbg !91          ; [#uses=1 type=i32] [debug line = 34:23]
  %57 = icmp slt i32 %56, 32, !dbg !91            ; [#uses=1 type=i1] [debug line = 34:23]
  br i1 %57, label %58, label %76, !dbg !91       ; [debug line = 34:23]

; <label>:58                                      ; preds = %55
  call void (...)* @_ssdm_RegionBegin(i8* getelementptr inbounds ([12 x i8]* @.str8, i32 0, i32 0)) nounwind, !dbg !92 ; [debug line = 34:39]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !94 ; [debug line = 35:1]
  call void (...)* @_ssdm_Unroll(i32 1, i32 0, i32 4, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !95 ; [debug line = 36:1]
  call void @llvm.dbg.declare(metadata !{float* %diff}, metadata !96), !dbg !97 ; [debug line = 37:8] [debug variable = diff]
  %59 = load i32* %j3, align 4, !dbg !98          ; [#uses=1 type=i32] [debug line = 37:47]
  %60 = load i32* %i2, align 4, !dbg !98          ; [#uses=1 type=i32] [debug line = 37:47]
  %61 = getelementptr inbounds [1024 x [32 x float]]* %data_hw_tmp, i32 0, i32 %60, !dbg !98 ; [#uses=1 type=[32 x float]*] [debug line = 37:47]
  %62 = getelementptr inbounds [32 x float]* %61, i32 0, i32 %59, !dbg !98 ; [#uses=1 type=float*] [debug line = 37:47]
  %63 = load float* %62, align 4, !dbg !98        ; [#uses=1 type=float] [debug line = 37:47]
  %64 = load i32* %j3, align 4, !dbg !98          ; [#uses=1 type=i32] [debug line = 37:47]
  %65 = getelementptr inbounds [32 x float]* %movie_tmp, i32 0, i32 %64, !dbg !98 ; [#uses=1 type=float*] [debug line = 37:47]
  %66 = load float* %65, align 4, !dbg !98        ; [#uses=1 type=float] [debug line = 37:47]
  %67 = fsub float %63, %66, !dbg !98             ; [#uses=1 type=float] [debug line = 37:47]
  store float %67, float* %diff, align 4, !dbg !98 ; [debug line = 37:47]
  %68 = load float* %diff, align 4, !dbg !99      ; [#uses=1 type=float] [debug line = 38:13]
  %69 = load float* %diff, align 4, !dbg !99      ; [#uses=1 type=float] [debug line = 38:13]
  %70 = fmul float %68, %69, !dbg !99             ; [#uses=1 type=float] [debug line = 38:13]
  %71 = load float* %sum, align 4, !dbg !99       ; [#uses=1 type=float] [debug line = 38:13]
  %72 = fadd float %71, %70, !dbg !99             ; [#uses=1 type=float] [debug line = 38:13]
  store float %72, float* %sum, align 4, !dbg !99 ; [debug line = 38:13]
  call void (...)* @_ssdm_RegionEnd(i8* getelementptr inbounds ([12 x i8]* @.str8, i32 0, i32 0)) nounwind, !dbg !100 ; [debug line = 39:9]
  br label %73, !dbg !100                         ; [debug line = 39:9]

; <label>:73                                      ; preds = %58
  %74 = load i32* %j3, align 4, !dbg !101         ; [#uses=1 type=i32] [debug line = 34:33]
  %75 = add nsw i32 %74, 1, !dbg !101             ; [#uses=1 type=i32] [debug line = 34:33]
  store i32 %75, i32* %j3, align 4, !dbg !101     ; [debug line = 34:33]
  br label %55, !dbg !101                         ; [debug line = 34:33]

; <label>:76                                      ; preds = %55
  %77 = load float* %sum, align 4, !dbg !102      ; [#uses=1 type=float] [debug line = 40:27]
  %78 = call float @sqrtf(float %77) nounwind readnone, !dbg !102 ; [#uses=1 type=float] [debug line = 40:27]
  %79 = load i32* %i2, align 4, !dbg !102         ; [#uses=1 type=i32] [debug line = 40:27]
  %80 = getelementptr inbounds [1024 x float]* %dists_hw_tmp, i32 0, i32 %79, !dbg !102 ; [#uses=1 type=float*] [debug line = 40:27]
  store float %78, float* %80, align 4, !dbg !102 ; [debug line = 40:27]
  call void (...)* @_ssdm_RegionEnd(i8* getelementptr inbounds ([14 x i8]* @.str7, i32 0, i32 0)) nounwind, !dbg !103 ; [debug line = 41:5]
  br label %81, !dbg !103                         ; [debug line = 41:5]

; <label>:81                                      ; preds = %76
  %82 = load i32* %i2, align 4, !dbg !104         ; [#uses=1 type=i32] [debug line = 30:31]
  %83 = add nsw i32 %82, 1, !dbg !104             ; [#uses=1 type=i32] [debug line = 30:31]
  store i32 %83, i32* %i2, align 4, !dbg !104     ; [debug line = 30:31]
  br label %51, !dbg !104                         ; [debug line = 30:31]

; <label>:84                                      ; preds = %51
  br label %85, !dbg !105                         ; [debug line = 41:5]

; <label>:85                                      ; preds = %84
  call void @llvm.dbg.declare(metadata !{i32* %i4}, metadata !106), !dbg !108 ; [debug line = 45:14] [debug variable = i]
  store i32 0, i32* %i4, align 4, !dbg !109       ; [debug line = 45:19]
  br label %86, !dbg !109                         ; [debug line = 45:19]

; <label>:86                                      ; preds = %96, %85
  %87 = load i32* %i4, align 4, !dbg !109         ; [#uses=1 type=i32] [debug line = 45:19]
  %88 = icmp slt i32 %87, 1024, !dbg !109         ; [#uses=1 type=i1] [debug line = 45:19]
  br i1 %88, label %89, label %99, !dbg !109      ; [debug line = 45:19]

; <label>:89                                      ; preds = %86
  call void (...)* @_ssdm_op_SpecLoopName(i8* getelementptr inbounds ([12 x i8]* @.str9, i32 0, i32 0)) nounwind, !dbg !110 ; [debug line = 45:37]
  call void (...)* @_ssdm_RegionBegin(i8* getelementptr inbounds ([12 x i8]* @.str9, i32 0, i32 0)) nounwind, !dbg !110 ; [debug line = 45:37]
  call void (...)* @_ssdm_op_SpecPipeline(i32 1, i32 1, i32 1, i32 0, i8* getelementptr inbounds ([1 x i8]* @.str, i32 0, i32 0)) nounwind, !dbg !112 ; [debug line = 46:1]
  %90 = load i32* %i4, align 4, !dbg !113         ; [#uses=1 type=i32] [debug line = 47:2]
  %91 = getelementptr inbounds [1024 x float]* %dists_hw_tmp, i32 0, i32 %90, !dbg !113 ; [#uses=1 type=float*] [debug line = 47:2]
  %92 = load float* %91, align 4, !dbg !113       ; [#uses=1 type=float] [debug line = 47:2]
  %93 = load i32* %i4, align 4, !dbg !113         ; [#uses=1 type=i32] [debug line = 47:2]
  %94 = load float** %2, align 4, !dbg !113       ; [#uses=1 type=float*] [debug line = 47:2]
  %95 = getelementptr inbounds float* %94, i32 %93, !dbg !113 ; [#uses=1 type=float*] [debug line = 47:2]
  store float %92, float* %95, align 4, !dbg !113 ; [debug line = 47:2]
  call void (...)* @_ssdm_RegionEnd(i8* getelementptr inbounds ([12 x i8]* @.str9, i32 0, i32 0)) nounwind, !dbg !114 ; [debug line = 48:5]
  br label %96, !dbg !114                         ; [debug line = 48:5]

; <label>:96                                      ; preds = %89
  %97 = load i32* %i4, align 4, !dbg !115         ; [#uses=1 type=i32] [debug line = 45:31]
  %98 = add nsw i32 %97, 1, !dbg !115             ; [#uses=1 type=i32] [debug line = 45:31]
  store i32 %98, i32* %i4, align 4, !dbg !115     ; [debug line = 45:31]
  br label %86, !dbg !115                         ; [debug line = 45:31]

; <label>:99                                      ; preds = %86
  ret void, !dbg !116                             ; [debug line = 49:1]
}

; [#uses=13]
declare void @llvm.dbg.declare(metadata, metadata) nounwind readnone

; [#uses=1]
declare void @_ssdm_op_SpecLatency(...) nounwind

; [#uses=2]
declare void @_ssdm_op_SpecInterface(...) nounwind

; [#uses=2]
declare void @_ssdm_SpecArrayPartition(...) nounwind

; [#uses=4]
declare void @_ssdm_op_SpecLoopName(...) nounwind

; [#uses=6]
declare void @_ssdm_RegionBegin(...) nounwind

; [#uses=6]
declare void @_ssdm_op_SpecPipeline(...) nounwind

; [#uses=6]
declare void @_ssdm_RegionEnd(...) nounwind

; [#uses=1]
declare void @_ssdm_Unroll(...) nounwind

; [#uses=1]
declare float @sqrtf(float) nounwind readnone

!llvm.dbg.cu = !{!0}
!opencl.kernels = !{!18}
!hls.encrypted.func = !{}

!0 = metadata !{i32 786449, i32 0, i32 4, metadata !"/home/harris/workspace/knn/Debug/_sds/vhls/calcDistancesHW/solution/.autopilot/db/calcDist.pragma.2.cpp", metadata !"/home/harris/workspace/knn/Debug/_sds/vhls", metadata !"clang version 3.1 ", i1 true, i1 false, metadata !"", i32 0, metadata !1, metadata !1, metadata !3, metadata !13} ; [ DW_TAG_compile_unit ]
!1 = metadata !{metadata !2}
!2 = metadata !{i32 0}
!3 = metadata !{metadata !4}
!4 = metadata !{metadata !5}
!5 = metadata !{i32 786478, i32 0, metadata !6, metadata !"calcDistancesHW", metadata !"calcDistancesHW", metadata !"_Z15calcDistancesHWPfS_", metadata !6, i32 4, metadata !7, i1 false, i1 true, i32 0, i32 0, null, i32 256, i1 false, void (float*, float*)* @_Z15calcDistancesHWPfS_, null, null, metadata !11, i32 5} ; [ DW_TAG_subprogram ]
!6 = metadata !{i32 786473, metadata !"/home/harris/workspace/knn/src/calcDist.cpp", metadata !"/home/harris/workspace/knn/Debug/_sds/vhls", null} ; [ DW_TAG_file_type ]
!7 = metadata !{i32 786453, i32 0, metadata !"", i32 0, i32 0, i64 0, i64 0, i64 0, i32 0, null, metadata !8, i32 0, i32 0} ; [ DW_TAG_subroutine_type ]
!8 = metadata !{null, metadata !9, metadata !9}
!9 = metadata !{i32 786447, null, metadata !"", null, i32 0, i64 32, i64 32, i64 0, i32 0, metadata !10} ; [ DW_TAG_pointer_type ]
!10 = metadata !{i32 786468, null, metadata !"float", null, i32 0, i64 32, i64 32, i64 0, i32 0, i32 4} ; [ DW_TAG_base_type ]
!11 = metadata !{metadata !12}
!12 = metadata !{i32 786468}                      ; [ DW_TAG_base_type ]
!13 = metadata !{metadata !14}
!14 = metadata !{metadata !15}
!15 = metadata !{i32 786484, i32 0, null, metadata !"signgam", metadata !"signgam", metadata !"", metadata !16, i32 823, metadata !17, i32 0, i32 1, i32* @signgam} ; [ DW_TAG_variable ]
!16 = metadata !{i32 786473, metadata !"/usr/include/math.h", metadata !"/home/harris/workspace/knn/Debug/_sds/vhls", null} ; [ DW_TAG_file_type ]
!17 = metadata !{i32 786468, null, metadata !"int", null, i32 0, i64 32, i64 32, i64 0, i32 0, i32 5} ; [ DW_TAG_base_type ]
!18 = metadata !{void (float*, float*)* @_Z15calcDistancesHWPfS_, metadata !19, metadata !20, metadata !21, metadata !22, metadata !23, metadata !24}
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
!47 = metadata !{i32 786688, metadata !48, metadata !"i", metadata !6, i32 15, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!48 = metadata !{i32 786443, metadata !30, i32 15, i32 5, metadata !6, i32 1} ; [ DW_TAG_lexical_block ]
!49 = metadata !{i32 15, i32 14, metadata !48, null}
!50 = metadata !{i32 15, i32 19, metadata !48, null}
!51 = metadata !{i32 15, i32 37, metadata !52, null}
!52 = metadata !{i32 786443, metadata !48, i32 15, i32 36, metadata !6, i32 2} ; [ DW_TAG_lexical_block ]
!53 = metadata !{i32 16, i32 1, metadata !52, null}
!54 = metadata !{i32 786688, metadata !55, metadata !"j", metadata !6, i32 17, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!55 = metadata !{i32 786443, metadata !52, i32 17, i32 2, metadata !6, i32 3} ; [ DW_TAG_lexical_block ]
!56 = metadata !{i32 17, i32 11, metadata !55, null}
!57 = metadata !{i32 17, i32 16, metadata !55, null}
!58 = metadata !{i32 17, i32 32, metadata !59, null}
!59 = metadata !{i32 786443, metadata !55, i32 17, i32 31, metadata !6, i32 4} ; [ DW_TAG_lexical_block ]
!60 = metadata !{i32 18, i32 1, metadata !59, null}
!61 = metadata !{i32 19, i32 2, metadata !59, null}
!62 = metadata !{i32 20, i32 9, metadata !59, null}
!63 = metadata !{i32 17, i32 26, metadata !55, null}
!64 = metadata !{i32 21, i32 5, metadata !52, null}
!65 = metadata !{i32 15, i32 31, metadata !48, null}
!66 = metadata !{i32 21, i32 5, metadata !48, null}
!67 = metadata !{i32 786688, metadata !68, metadata !"i", metadata !6, i32 24, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!68 = metadata !{i32 786443, metadata !30, i32 24, i32 5, metadata !6, i32 5} ; [ DW_TAG_lexical_block ]
!69 = metadata !{i32 24, i32 14, metadata !68, null}
!70 = metadata !{i32 24, i32 19, metadata !68, null}
!71 = metadata !{i32 24, i32 35, metadata !72, null}
!72 = metadata !{i32 786443, metadata !68, i32 24, i32 34, metadata !6, i32 6} ; [ DW_TAG_lexical_block ]
!73 = metadata !{i32 25, i32 1, metadata !72, null}
!74 = metadata !{i32 26, i32 2, metadata !72, null}
!75 = metadata !{i32 27, i32 5, metadata !72, null}
!76 = metadata !{i32 24, i32 29, metadata !68, null}
!77 = metadata !{i32 27, i32 5, metadata !68, null}
!78 = metadata !{i32 786688, metadata !79, metadata !"i", metadata !6, i32 30, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!79 = metadata !{i32 786443, metadata !30, i32 30, i32 5, metadata !6, i32 7} ; [ DW_TAG_lexical_block ]
!80 = metadata !{i32 30, i32 14, metadata !79, null}
!81 = metadata !{i32 30, i32 19, metadata !79, null}
!82 = metadata !{i32 30, i32 37, metadata !83, null}
!83 = metadata !{i32 786443, metadata !79, i32 30, i32 36, metadata !6, i32 8} ; [ DW_TAG_lexical_block ]
!84 = metadata !{i32 31, i32 1, metadata !83, null}
!85 = metadata !{i32 786688, metadata !83, metadata !"sum", metadata !6, i32 32, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!86 = metadata !{i32 32, i32 8, metadata !83, null}
!87 = metadata !{i32 32, i32 18, metadata !83, null}
!88 = metadata !{i32 786688, metadata !89, metadata !"j", metadata !6, i32 34, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!89 = metadata !{i32 786443, metadata !83, i32 34, i32 9, metadata !6, i32 9} ; [ DW_TAG_lexical_block ]
!90 = metadata !{i32 34, i32 18, metadata !89, null}
!91 = metadata !{i32 34, i32 23, metadata !89, null}
!92 = metadata !{i32 34, i32 39, metadata !93, null}
!93 = metadata !{i32 786443, metadata !89, i32 34, i32 38, metadata !6, i32 10} ; [ DW_TAG_lexical_block ]
!94 = metadata !{i32 35, i32 1, metadata !93, null}
!95 = metadata !{i32 36, i32 1, metadata !93, null}
!96 = metadata !{i32 786688, metadata !93, metadata !"diff", metadata !6, i32 37, metadata !10, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!97 = metadata !{i32 37, i32 8, metadata !93, null}
!98 = metadata !{i32 37, i32 47, metadata !93, null}
!99 = metadata !{i32 38, i32 13, metadata !93, null}
!100 = metadata !{i32 39, i32 9, metadata !93, null}
!101 = metadata !{i32 34, i32 33, metadata !89, null}
!102 = metadata !{i32 40, i32 27, metadata !83, null}
!103 = metadata !{i32 41, i32 5, metadata !83, null}
!104 = metadata !{i32 30, i32 31, metadata !79, null}
!105 = metadata !{i32 41, i32 5, metadata !79, null}
!106 = metadata !{i32 786688, metadata !107, metadata !"i", metadata !6, i32 45, metadata !17, i32 0, i32 0} ; [ DW_TAG_auto_variable ]
!107 = metadata !{i32 786443, metadata !30, i32 45, i32 5, metadata !6, i32 11} ; [ DW_TAG_lexical_block ]
!108 = metadata !{i32 45, i32 14, metadata !107, null}
!109 = metadata !{i32 45, i32 19, metadata !107, null}
!110 = metadata !{i32 45, i32 37, metadata !111, null}
!111 = metadata !{i32 786443, metadata !107, i32 45, i32 36, metadata !6, i32 12} ; [ DW_TAG_lexical_block ]
!112 = metadata !{i32 46, i32 1, metadata !111, null}
!113 = metadata !{i32 47, i32 2, metadata !111, null}
!114 = metadata !{i32 48, i32 5, metadata !111, null}
!115 = metadata !{i32 45, i32 31, metadata !107, null}
!116 = metadata !{i32 49, i32 1, metadata !30, null}
