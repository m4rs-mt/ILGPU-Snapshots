; stage: AfterBackendTransforms  backend: OpenCL  opt: O0
; module: AlignToKernel  [intptr: i64]

define void @AlignToKernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4, ptr<i64> %p5, i64 %p6, i64 %p7, i8 %p8) {
entry:
  %0 = shl i32 %p0, 1
  %1 = getelementptr i64, ptr %p5, i32 %0
  %2 = getelementptr i32, ptr %p1, i32 1
  %3 = ptrtoint ptr %2 to i64
  %4 = and i64 %3, 15
  %5 = icmp eq i64 %4, 0
  %6 = sub i64 16, %4
  %7 = select i1 %5, i64 0, i64 %6
  %8 = sdiv i64 %7, 4
  %9 = call i64 @llvm.smin.i64(i64 %8, i64 8)
  store i64 %9, ptr %1
  %10 = shl i32 %p0, 1
  %11 = add i32 %10, 1
  %12 = getelementptr i64, ptr %p5, i32 %11
  %13 = sub i64 8, %9
  store i64 %13, ptr %12
  %14 = icmp ne i32 %p0, 0
  %15 = icmp sgt i64 %13, 0
  %16 = getelementptr i32, ptr %2, i64 %9
  br i1 %14, label %bb2, label %bb1

bb1:
  br label %bb3

bb2:
  br label %bb3

bb3:
  %17 = phi i1 [ %15, %bb1 ], [ false, %bb2 ]
  %18 = xor i1 %17, -1
  br i1 %18, label %bb5, label %bb4

bb4:
  store i32 1, ptr %16
  br label %bb5

bb5:
  ret void

}

