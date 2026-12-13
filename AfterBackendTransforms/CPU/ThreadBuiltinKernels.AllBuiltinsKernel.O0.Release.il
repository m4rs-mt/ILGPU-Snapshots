; stage: AfterBackendTransforms  backend: CPU  opt: O0
; module: AllBuiltinsKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @AllBuiltinsKernel(i32 %p0, %struct.0 %p1) {
entry:
  %0 = call i32 @ilgpu.group.index()
  %1 = call i64 @ilgpu.grid.index()
  %2 = call i32 @ilgpu.group.dim()
  %3 = call i64 @ilgpu.grid.dim()
  %4 = call i32 @ComputeGlobalIndex(i32 %0, i64 %1, i32 %2, i64 %3)
  %5 = extractvalue %struct.0 %p1, 0
  %6 = getelementptr i32, ptr %5, i32 %p0
  store i32 %4, ptr %6
  ret void

}

define i32 @ComputeGlobalIndex(i32 %p0, i64 %p1, i32 %p2, i64 %p3) {
entry:
  %0 = trunc i64 %p1 to i32
  %1 = mul i32 %0, %p2
  %2 = add i32 %1, %p0
  %3 = trunc i64 %p3 to i32
  %4 = mul i32 %3, %p2
  %5 = icmp slt i32 %2, %4
  %6 = sub i32 %4, 1
  br i1 %5, label %bb2, label %bb1

bb1:
  br label %bb3

bb2:
  br label %bb3

bb3:
  %7 = phi i32 [ %6, %bb1 ], [ %2, %bb2 ]
  ret i32 %7

}

