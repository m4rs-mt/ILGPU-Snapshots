; stage: AfterBackendTransforms  backend: OpenCL  opt: O0
; module: AlignToKernel  [intptr: i64]

define void @AlignToKernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4, ptr<i64> %p5, i64 %p6, i64 %p7, i8 %p8) {
entry:
  %0 = icmp sge i64 %p7, -2147483648
  %1 = icmp sle i64 %p7, 2147483647
  %2 = and i1 %0, %1
  %3 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %2, ptr %3)
  %4 = shl i32 %p0, 1
  %5 = icmp sge i32 %4, 0
  %6 = trunc i64 %p7 to i32
  %7 = icmp slt i32 %4, %6
  %8 = and i1 %5, %7
  %9 = icmp eq i32 %4, 0
  %10 = icmp eq i32 %6, 0
  %11 = and i1 %9, %10
  %12 = or i1 %8, %11
  %13 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %12, ptr %13)
  %14 = getelementptr i64, ptr %p5, i32 %4
  %15 = getelementptr i32, ptr %p1, i32 1
  %16 = ptrtoint ptr %15 to i64
  %17 = and i64 %16, 15
  %18 = icmp eq i64 %17, 0
  %19 = sub i64 16, %17
  %20 = select i1 %18, i64 0, i64 %19
  %21 = sdiv i64 %20, 4
  %22 = call i64 @llvm.smin.i64(i64 %21, i64 8)
  store i64 %22, ptr %14
  %23 = icmp sge i64 %p7, -2147483648
  %24 = icmp sle i64 %p7, 2147483647
  %25 = and i1 %23, %24
  %26 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %25, ptr %26)
  %27 = shl i32 %p0, 1
  %28 = add i32 %27, 1
  %29 = icmp sge i32 %28, 0
  %30 = trunc i64 %p7 to i32
  %31 = icmp slt i32 %28, %30
  %32 = and i1 %29, %31
  %33 = icmp eq i32 %28, 0
  %34 = icmp eq i32 %30, 0
  %35 = and i1 %33, %34
  %36 = or i1 %32, %35
  %37 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %36, ptr %37)
  %38 = getelementptr i64, ptr %p5, i32 %28
  %39 = sub i64 8, %22
  store i64 %39, ptr %38
  %40 = icmp ne i32 %p0, 0
  %41 = icmp sgt i64 %39, 0
  %42 = getelementptr i32, ptr %15, i64 %22
  br i1 %40, label %bb2, label %bb1

bb1:
  br label %bb3

bb2:
  br label %bb3

bb3:
  %43 = phi i1 [ %41, %bb1 ], [ false, %bb2 ]
  %44 = xor i1 %43, -1
  br i1 %44, label %bb5, label %bb4

bb4:
  store i32 1, ptr %42
  br label %bb5

bb5:
  ret void

}

