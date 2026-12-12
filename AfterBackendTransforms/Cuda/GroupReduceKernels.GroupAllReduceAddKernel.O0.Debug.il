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
  %17 = select i1 %16, i32 32, i32 64
  %18 = getelementptr i32, ptr %0, i32 %17
  %19 = add i32 %14, %15
  store i32 %19, ptr %18
  call void @ilgpu.barrier.group()
  %20 = getelementptr i32, ptr %0, i32 32
  %21 = load i32, ptr %20
  call void @ilgpu.barrier.group()
  %22 = extractvalue %struct.1 %p1, 2
  %23 = icmp sge i64 %22, -2147483648
  %24 = icmp sle i64 %22, 2147483647
  %25 = and i1 %23, %24
  %26 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %25, ptr %26)
  %27 = icmp sge i32 %p0, 0
  %28 = trunc i64 %22 to i32
  %29 = icmp slt i32 %p0, %28
  %30 = and i1 %27, %29
  %31 = icmp eq i32 %p0, 0
  %32 = icmp eq i32 %28, 0
  %33 = and i1 %31, %32
  %34 = or i1 %30, %33
  %35 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %34, ptr %35)
  %36 = extractvalue %struct.1 %p1, 0 [Span: 2]
  %37 = extractvalue %struct.0 %36, 0
  %38 = getelementptr i32, ptr %37, i32 %p0
  store i32 %21, ptr %38
  ret void

}

