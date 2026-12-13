; stage: AfterBackendTransforms  backend: Cuda  opt: O0
; module: AllBuiltinsKernel  [intptr: i64]

%struct.0 = type { ptr<i32>, i64 }
%struct.1 = type { ptr<i32>, i64, i64, i8 }

define void @AllBuiltinsKernel(i32 %p0, %struct.1 %p1) {
entry:
  %0 = extractvalue %struct.1 %p1, 2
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
  %14 = call i32 @ComputeGlobalIndex()
  %15 = extractvalue %struct.1 %p1, 0 [Span: 2]
  %16 = extractvalue %struct.0 %15, 0
  %17 = getelementptr i32, ptr %16, i32 %p0
  store i32 %14, ptr %17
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

