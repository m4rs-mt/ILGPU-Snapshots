; stage: AfterGlobalOpt  opt: O2
; module: UIntAsIntWideningKernel  [intptr: i64]

%view.i64 = view i64
%struct.0 = type { %view.i64, i64, i8 }

define void @UIntAsIntWideningKernel(i32 %p0, %struct.0 %p1, i64 %p2, float %p3) {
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
  %16 = trunc i64 %p2 to i32
  %17 = sext i32 %16 to i64
  %18 = mul i64 %17, 3
  %19 = trunc i64 %p2 to i32
  %20 = zext i32 %19 to i64
  %21 = mul i64 %20, 5
  %22 = add i64 %18, %21
  %23 = fptoui float %p3 to i32
  %24 = sext i32 %23 to i64
  %25 = add i64 %22, %24
  store i64 %25, ptr %15
  ret void

}

