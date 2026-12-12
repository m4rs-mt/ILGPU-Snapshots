; stage: AfterGlobalOpt  opt: O1
; module: NarrowToSignedKernel  [intptr: i64]

%view.i64 = view i64
%struct.0 = type { %view.i64, i64, i8 }

define void @NarrowToSignedKernel(i32 %p0, %struct.0 %p1, i16 %p2, i32 %p3) {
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
  %14 = extractvalue %struct.0 %p1, 0
  %15 = getelementptr i64, ptr %14, i32 %p0
  %16 = trunc i16 %p2 to i8
  %17 = sext i8 %16 to i32
  %18 = sdiv i32 %17, 3
  %19 = sext i32 %18 to i64
  %20 = trunc i16 %p2 to i8
  %21 = sext i8 %20 to i32
  %22 = zext i32 %21 to i64
  %23 = add i64 %19, %22
  %24 = trunc i32 %p3 to i8
  %25 = sext i8 %24 to i32
  %26 = icmp slt i32 %25, 0
  %27 = select i1 %26, i32 1, i32 0
  %28 = sext i32 %27 to i64
  %29 = add i64 %23, %28
  store i64 %29, ptr %15
  ret void

}

