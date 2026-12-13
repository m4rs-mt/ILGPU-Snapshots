; stage: AfterBackendTransforms  backend: ROCm  opt: O0
; module: AlignToKernel  [intptr: i64]

%struct.0 = type { ptr<i32> addrspace(global), i64, i64, i8 }
%struct.1 = type { ptr<i64>, i64 }
%struct.2 = type { ptr<i64>, i64, i64, i8 }

define void @AlignToKernel(i32 %p0, %struct.0 %p1, %struct.2 %p2) {
entry:
  %0 = extractvalue %struct.2 %p2, 2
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
  %15 = extractvalue %struct.2 %p2, 0 [Span: 2]
  %16 = extractvalue %struct.1 %15, 0
  %17 = getelementptr i64, ptr %16, i32 %5
  %18 = extractvalue %struct.0 %p1, 0
  %19 = getelementptr i32, ptr %18, i32 1
  %20 = ptrtoint ptr %19 to i64
  %21 = and i64 %20, 15
  %22 = icmp eq i64 %21, 0
  %23 = sub i64 16, %21
  %24 = select i1 %22, i64 0, i64 %23
  %25 = sdiv i64 %24, 4
  %26 = call i64 @llvm.smin.i64(i64 %25, i64 8)
  store i64 %26, ptr %17
  %27 = extractvalue %struct.2 %p2, 2
  %28 = icmp sge i64 %27, -2147483648
  %29 = icmp sle i64 %27, 2147483647
  %30 = and i1 %28, %29
  %31 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %30, ptr %31)
  %32 = shl i32 %p0, 1
  %33 = add i32 %32, 1
  %34 = icmp sge i32 %33, 0
  %35 = trunc i64 %27 to i32
  %36 = icmp slt i32 %33, %35
  %37 = and i1 %34, %36
  %38 = icmp eq i32 %33, 0
  %39 = icmp eq i32 %35, 0
  %40 = and i1 %38, %39
  %41 = or i1 %37, %40
  %42 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %41, ptr %42)
  %43 = extractvalue %struct.2 %p2, 0 [Span: 2]
  %44 = extractvalue %struct.1 %43, 0
  %45 = getelementptr i64, ptr %44, i32 %33
  %46 = sub i64 8, %26
  store i64 %46, ptr %45
  %47 = icmp ne i32 %p0, 0
  %48 = icmp sgt i64 %46, 0
  %49 = getelementptr i32, ptr %19, i64 %26
  br i1 %47, label %bb2, label %bb1

bb1:
  br label %bb3

bb2:
  br label %bb3

bb3:
  %50 = phi i1 [ %48, %bb1 ], [ false, %bb2 ]
  %51 = xor i1 %50, -1
  br i1 %51, label %bb5, label %bb4

bb4:
  store i32 1, ptr %49
  br label %bb5

bb5:
  ret void

}

