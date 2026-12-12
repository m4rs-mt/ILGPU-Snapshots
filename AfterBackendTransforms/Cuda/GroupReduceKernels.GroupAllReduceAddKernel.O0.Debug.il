; stage: AfterBackendTransforms  backend: Cuda  opt: O0
; module: GroupAllReduceAddKernel  [intptr: i64]

%struct.0 = type { ptr<i32>, i64 }
%struct.1 = type { ptr<i32>, i64, i64, i8 }
%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupAllReduceAddKernel(i32 %p0, %struct.1 %p1) {
entry:
  %0 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 65)
  %1 = call i32 @ilgpu.subgroup.lane()
  %2 = getelementptr i32, ptr %0, i32 %1
  store i32 0, ptr %2
  call void @ilgpu.barrier.group()
  %3 = call i32 @ilgpu.subgroup.index()
  %4 = getelementptr i32, ptr %0, i32 %3
  store i32 32, ptr %4
  call void @ilgpu.barrier.group()
  %5 = getelementptr i32, ptr %0, i32 %1
  %6 = load i32, ptr %5
  %7 = call i32 @ilgpu.shuffle.bfly(i32 %6, i32 16)
  %8 = add i32 %6, %7
  %9 = call i32 @ilgpu.shuffle.bfly(i32 %8, i32 8)
  %10 = add i32 %8, %9
  %11 = call i32 @ilgpu.shuffle.bfly(i32 %10, i32 4)
  %12 = add i32 %10, %11
  %13 = call i32 @ilgpu.shuffle.bfly(i32 %12, i32 2)
  %14 = add i32 %12, %13
  %15 = call i32 @ilgpu.shuffle.bfly(i32 %14, i32 1)
  %16 = icmp eq i32 %3, 0
  %17 = add i32 %1, 32
  %18 = select i1 %16, i32 %17, i32 64
  %19 = getelementptr i32, ptr %0, i32 %18
  %20 = add i32 %14, %15
  store i32 %20, ptr %19
  call void @ilgpu.barrier.group()
  %21 = add i32 %3, 32
  %22 = getelementptr i32, ptr %0, i32 %21
  %23 = load i32, ptr %22
  call void @ilgpu.barrier.group()
  %24 = extractvalue %struct.1 %p1, 2
  %25 = icmp sge i64 %24, -2147483648
  %26 = icmp sle i64 %24, 2147483647
  %27 = and i1 %25, %26
  %28 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %27, ptr %28)
  %29 = icmp sge i32 %p0, 0
  %30 = trunc i64 %24 to i32
  %31 = icmp slt i32 %p0, %30
  %32 = and i1 %29, %31
  %33 = icmp eq i32 %p0, 0
  %34 = icmp eq i32 %30, 0
  %35 = and i1 %33, %34
  %36 = or i1 %32, %35
  %37 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %36, ptr %37)
  %38 = extractvalue %struct.1 %p1, 0 [Span: 2]
  %39 = extractvalue %struct.0 %38, 0
  %40 = getelementptr i32, ptr %39, i32 %p0
  store i32 %23, ptr %40
  ret void

}

