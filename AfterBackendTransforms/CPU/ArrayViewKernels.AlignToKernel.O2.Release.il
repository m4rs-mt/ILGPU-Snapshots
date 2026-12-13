; stage: AfterBackendTransforms  backend: CPU  opt: O2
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
  %20 = call i64 @ilgpu.view.length(%view.i32 %4)
  %21 = sub i64 %20, %13
  %22 = call %view.i32 @ilgpu.view.sub(%view.i32 %4, i64 %13, i64 %21)
  %23 = call i64 @ilgpu.view.length(%view.i32 %22)
  store i64 %23, ptr %19
  %24 = icmp ne i32 %p0, 0
  %25 = call i64 @ilgpu.view.length(%view.i32 %22)
  %26 = icmp sle i64 %25, 0
  %27 = or i1 %24, %26
  %28 = getelementptr i32, ptr %22, i32 0
  br i1 %27, label %bb2, label %bb1

bb1:
  store i32 1, ptr %28
  br label %bb2

bb2:
  ret void

}

