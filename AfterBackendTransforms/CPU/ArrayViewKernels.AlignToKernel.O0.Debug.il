; stage: AfterBackendTransforms  backend: CPU  opt: O0
; module: AlignToKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }
%view.i64 = view i64
%struct.1 = type { %view.i64, i64, i8 }

define void @AlignToKernel(i32 %p0, %struct.0 %p1, %struct.1 %p2) {
entry:
  %0 = extractvalue %struct.1 %p2, 1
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
  %18 = call %view.i32 @ilgpu.view.sub(%view.i32 %17, i64 1, i64 8)
  %19 = getelementptr i32, ptr %18, i64 0
  %20 = ptrtoint ptr %19 to i64
  %21 = and i64 %20, 15
  %22 = icmp eq i64 %21, 0
  %23 = sub i64 16, %21
  %24 = select i1 %22, i64 0, i64 %23
  %25 = sdiv i64 %24, 4
  %26 = call i64 @ilgpu.view.length(%view.i32 %18)
  %27 = call i64 @llvm.smin.i64(i64 %25, i64 %26)
  %28 = call %view.i32 @ilgpu.view.sub(%view.i32 %18, i64 0, i64 %27)
  %29 = call i64 @ilgpu.view.length(%view.i32 %28)
  store i64 %29, ptr %16
  %30 = extractvalue %struct.1 %p2, 1
  %31 = icmp sge i64 %30, -2147483648
  %32 = icmp sle i64 %30, 2147483647
  %33 = and i1 %31, %32
  %34 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %33, ptr %34)
  %35 = shl i32 %p0, 1
  %36 = add i32 %35, 1
  %37 = icmp sge i32 %36, 0
  %38 = trunc i64 %30 to i32
  %39 = icmp slt i32 %36, %38
  %40 = and i1 %37, %39
  %41 = icmp eq i32 %36, 0
  %42 = icmp eq i32 %38, 0
  %43 = and i1 %41, %42
  %44 = or i1 %40, %43
  %45 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %44, ptr %45)
  %46 = extractvalue %struct.1 %p2, 0
  %47 = getelementptr i64, ptr %46, i32 %36
  %48 = call i64 @ilgpu.view.length(%view.i32 %18)
  %49 = sub i64 %48, %27
  %50 = call %view.i32 @ilgpu.view.sub(%view.i32 %18, i64 %27, i64 %49)
  %51 = call i64 @ilgpu.view.length(%view.i32 %50)
  store i64 %51, ptr %47
  %52 = icmp ne i32 %p0, 0
  %53 = call i64 @ilgpu.view.length(%view.i32 %50)
  %54 = icmp sgt i64 %53, 0
  %55 = getelementptr i32, ptr %50, i32 0
  br i1 %52, label %bb2, label %bb1

bb1:
  br label %bb3

bb2:
  br label %bb3

bb3:
  %56 = phi i1 [ %54, %bb1 ], [ false, %bb2 ]
  %57 = xor i1 %56, -1
  br i1 %57, label %bb5, label %bb4

bb4:
  store i32 1, ptr %55
  br label %bb5

bb5:
  ret void

}

