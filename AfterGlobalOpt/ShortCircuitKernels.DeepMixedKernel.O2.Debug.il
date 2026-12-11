; stage: AfterGlobalOpt  opt: O2
; module: DeepMixedKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @DeepMixedKernel(i32 %p0, %struct.0 %p1, i32 %p2, i32 %p3, i32 %p4, i32 %p5, i32 %p6) {
entry:
  %0 = icmp sgt i32 %p2, 0
  %1 = icmp sgt i32 %p3, 0
  %2 = and i1 %0, %1
  %3 = icmp sle i32 %p3, 0
  %4 = and i1 %0, %3
  %5 = icmp sgt i32 %p4, 0
  %6 = and i1 %4, %5
  %7 = or i1 %2, %6
  %8 = icmp sle i32 %p2, 0
  %9 = or i1 %8, %1
  %10 = or i1 %9, %5
  %11 = and i1 %0, %10
  %12 = icmp sgt i32 %p5, 0
  %13 = or i1 %11, %12
  %14 = icmp sgt i32 %p6, 0
  %15 = and i1 %13, %14
  %16 = select i1 %15, i32 1, i32 0
  %17 = select i1 %7, i32 1, i32 %16
  %18 = icmp eq i32 %17, 0
  %19 = extractvalue %struct.0 %p1, 1
  %20 = icmp sge i64 %19, -2147483648
  %21 = icmp sle i64 %19, 2147483647
  %22 = and i1 %20, %21
  %23 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %24 = icmp sge i32 %p0, 0
  %25 = trunc i64 %19 to i32
  %26 = icmp slt i32 %p0, %25
  %27 = and i1 %24, %26
  %28 = icmp eq i32 %p0, 0
  %29 = icmp eq i32 %25, 0
  %30 = and i1 %28, %29
  %31 = or i1 %27, %30
  %32 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %33 = extractvalue %struct.0 %p1, 0
  %34 = getelementptr i32, ptr %33, i32 %p0
  %35 = extractvalue %struct.0 %p1, 1
  %36 = icmp sge i64 %35, -2147483648
  %37 = icmp sle i64 %35, 2147483647
  %38 = and i1 %36, %37
  %39 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %40 = icmp sge i32 %p0, 0
  %41 = trunc i64 %35 to i32
  %42 = icmp slt i32 %p0, %41
  %43 = and i1 %40, %42
  %44 = icmp eq i32 %p0, 0
  %45 = icmp eq i32 %41, 0
  %46 = and i1 %44, %45
  %47 = or i1 %43, %46
  %48 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %49 = extractvalue %struct.0 %p1, 0
  %50 = getelementptr i32, ptr %49, i32 %p0
  br i1 %18, label %bb2, label %bb1

bb1:
  call void @ilgpu.debug.assert(i1 %22, ptr %23)
  call void @ilgpu.debug.assert(i1 %31, ptr %32)
  store i32 1, ptr %34
  br label %bb3

bb2:
  call void @ilgpu.debug.assert(i1 %38, ptr %39)
  call void @ilgpu.debug.assert(i1 %47, ptr %48)
  store i32 0, ptr %50
  br label %bb3

bb3:
  ret void

}

