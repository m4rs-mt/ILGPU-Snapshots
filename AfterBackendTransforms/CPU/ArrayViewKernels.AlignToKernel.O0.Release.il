; stage: AfterBackendTransforms  backend: CPU  opt: O0
; module: AlignToKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }
%view.i64 = view i64
%struct.1 = type { %view.i64, i64, i8 }

define void @AlignToKernel(i32 %p0, %struct.0 %p1, %struct.1 %p2) {
entry:
  %0 = extractvalue %struct.1 %p2, 0
  %1 = shl i32 %p0, 1
  %2 = getelementptr i64, ptr %0, i32 %1
  %3 = extractvalue %struct.0 %p1, 0
  %4 = call %view.i32 @ilgpu.view.sub(%view.i32 %3, i64 1, i64 8)
  %5 = getelementptr i32, ptr %4, i64 0
  %6 = ptrtoint ptr %5 to i64
  %7 = and i64 %6, 15
  %8 = icmp eq i64 %7, 0
  %9 = sub i64 16, %7
  %10 = select i1 %8, i64 0, i64 %9
  %11 = sdiv i64 %10, 4
  %12 = call i64 @ilgpu.view.length(%view.i32 %4)
  %13 = call i64 @llvm.smin.i64(i64 %11, i64 %12)
  %14 = call %view.i32 @ilgpu.view.sub(%view.i32 %4, i64 0, i64 %13)
  %15 = call i64 @ilgpu.view.length(%view.i32 %14)
  store i64 %15, ptr %2
  %16 = extractvalue %struct.1 %p2, 0
  %17 = shl i32 %p0, 1
  %18 = add i32 %17, 1
  %19 = getelementptr i64, ptr %16, i32 %18
  %20 = sub i64 %12, %13
  %21 = call %view.i32 @ilgpu.view.sub(%view.i32 %4, i64 %13, i64 %20)
  %22 = call i64 @ilgpu.view.length(%view.i32 %21)
  store i64 %22, ptr %19
  %23 = icmp ne i32 %p0, 0
  %24 = call i64 @ilgpu.view.length(%view.i32 %21)
  %25 = icmp sgt i64 %24, 0
  %26 = getelementptr i32, ptr %21, i32 0
  br i1 %23, label %bb2, label %bb1

bb1:
  br label %bb3

bb2:
  br label %bb3

bb3:
  %27 = phi i1 [ %25, %bb1 ], [ false, %bb2 ]
  %28 = xor i1 %27, -1
  br i1 %28, label %bb5, label %bb4

bb4:
  store i32 1, ptr %26
  br label %bb5

bb5:
  ret void

}

