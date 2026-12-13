; stage: AfterBackendTransforms  backend: CPU  opt: O0
; module: AllBuiltinsKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @AllBuiltinsKernel(i32 %p0, %struct.0 %p1) {
entry:
  %0 = extractvalue %struct.0 %p1, 1
  %1 = icmp sge i64 %0, -2147483648
  %2 = icmp sle i64 %0, 2147483647
  %3 = and i1 %1, %2
  %4 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %3, ptr %4)
  %5 = icmp sge i32 %p0, 0
  %6 = trunc i64 %0 to i32
  %7 = icmp slt i32 %p0, %6
  %8 = and i1 %5, %7
  %9 = icmp eq i32 %p0, 0
  %10 = icmp eq i32 %6, 0
  %11 = and i1 %9, %10
  %12 = or i1 %8, %11
  %13 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %12, ptr %13)
  %14 = call i32 @ilgpu.group.index()
  %15 = call i64 @ilgpu.grid.index()
  %16 = call i32 @ilgpu.group.dim()
  %17 = call i64 @ilgpu.grid.dim()
  %18 = call i32 @ComputeGlobalIndex(i32 %14, i64 %15, i32 %16, i64 %17)
  %19 = extractvalue %struct.0 %p1, 0
  %20 = getelementptr i32, ptr %19, i32 %p0
  store i32 %18, ptr %20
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

