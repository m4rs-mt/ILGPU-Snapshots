; stage: AfterBackendTransforms  backend: Cuda  opt: O2
; module: AlignToKernel  [intptr: i64]

%struct.0 = type { ptr<i32> addrspace(global), i64, i64, i8 }
%struct.1 = type { ptr<i64> addrspace(global), i64, i64, i8 }

define void @AlignToKernel(i32 %p0, %struct.0 %p1, %struct.1 %p2) {
entry:
  %0 = extractvalue %struct.1 %p2, 2
  %1 = icmp sge i64 %0, -2147483648
  %2 = icmp sle i64 %0, 2147483647
  %3 = and i1 %1, %2
  %4 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %3, ptr %4)
  %5 = shl i32 %p0, 1
  %6 = icmp sge i32 %5, 0
  %7 = trunc i64 %0 to i32
  %8 = icmp slt i32 %5, %7
  %9 = and i1 %6, %8
  %10 = icmp eq i32 %5, 0
  %11 = icmp eq i32 %7, 0
  %12 = and i1 %10, %11
  %13 = or i1 %9, %12
  %14 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %13, ptr %14)
  %15 = extractvalue %struct.1 %p2, 0
  %16 = getelementptr i64, ptr %15, i32 %5
  %17 = extractvalue %struct.0 %p1, 0
  %18 = getelementptr i32, ptr %17, i32 1
  %19 = ptrtoint ptr %18 to i64
  %20 = and i64 %19, 15
  %21 = icmp eq i64 %20, 0
  %22 = sub i64 16, %20
  %23 = select i1 %21, i64 0, i64 %22
  %24 = sdiv i64 %23, 4
  %25 = call i64 @llvm.smin.i64(i64 %24, i64 8)
  store i64 %25, ptr %16
  %26 = extractvalue %struct.1 %p2, 2
  %27 = icmp sge i64 %26, -2147483648
  %28 = icmp sle i64 %26, 2147483647
  %29 = and i1 %27, %28
  %30 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %29, ptr %30)
  %31 = shl i32 %p0, 1
  %32 = add i32 %31, 1
  %33 = icmp sge i32 %32, 0
  %34 = trunc i64 %26 to i32
  %35 = icmp slt i32 %32, %34
  %36 = and i1 %33, %35
  %37 = icmp eq i32 %32, 0
  %38 = icmp eq i32 %34, 0
  %39 = and i1 %37, %38
  %40 = or i1 %36, %39
  %41 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %40, ptr %41)
  %42 = extractvalue %struct.1 %p2, 0
  %43 = getelementptr i64, ptr %42, i32 %32
  %44 = sub i64 8, %25
  store i64 %44, ptr %43
  %45 = icmp ne i32 %p0, 0
  %46 = icmp sle i64 %44, 0
  %47 = or i1 %45, %46
  %48 = getelementptr i32, ptr %18, i64 %25
  br i1 %47, label %bb2, label %bb1

bb1:
  store i32 1, ptr %48
  br label %bb2

bb2:
  ret void

}

