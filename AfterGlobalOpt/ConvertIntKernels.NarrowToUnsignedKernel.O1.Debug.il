; stage: AfterGlobalOpt  opt: O1
; module: NarrowToUnsignedKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @NarrowToUnsignedKernel(i32 %p0, %struct.0 %p1, i8 %p2, i16 %p3) {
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
  %15 = getelementptr i32, ptr %14, i32 %p0
  %16 = zext i8 %p2 to i32
  %17 = icmp sgt i32 %16, 100
  %18 = select i1 %17, i32 1, i32 0
  %19 = zext i16 %p3 to i32
  %20 = sdiv i32 %19, 3
  %21 = add i32 %18, %20
  %22 = add i32 %21, 40100
  store i32 %22, ptr %15
  ret void

}

