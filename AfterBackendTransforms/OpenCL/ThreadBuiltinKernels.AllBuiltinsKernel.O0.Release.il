; stage: AfterBackendTransforms  backend: OpenCL  opt: O0
; module: AllBuiltinsKernel  [intptr: i64]

define void @AllBuiltinsKernel(i32 %p0, ptr<i32> %p1, i64 %p2, i64 %p3, i8 %p4) {
entry:
  %0 = call i32 @ComputeGlobalIndex()
  %1 = getelementptr i32, ptr %p1, i32 %p0
  store i32 %0, ptr %1
  ret void

}

define i32 @ComputeGlobalIndex() {
entry:
  %0 = call i64 @ilgpu.grid.index()
  %1 = trunc i64 %0 to i32
  %2 = call i32 @ilgpu.group.dim()
  %3 = mul i32 %1, %2
  %4 = call i32 @ilgpu.group.index()
  %5 = add i32 %3, %4
  %6 = call i64 @ilgpu.grid.dim()
  %7 = trunc i64 %6 to i32
  %8 = mul i32 %7, %2
  %9 = icmp slt i32 %5, %8
  %10 = sub i32 %8, 1
  br i1 %9, label %bb2, label %bb1

bb1:
  br label %bb3

bb2:
  br label %bb3

bb3:
  %11 = phi i32 [ %10, %bb1 ], [ %5, %bb2 ]
  ret i32 %11

}

