; stage: AfterBackendTransforms  backend: CPU  opt: O1
; module: GroupAllReduceAddKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupAllReduceAddKernel(i32 %p0, %struct.0 %p1) {
entry:
  %0 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 17)
  %1 = call i32 @ilgpu.subgroup.lane()
  %2 = getelementptr i32, ptr %0, i32 %1
  store i32 0, ptr %2
  call void @ilgpu.barrier.group()
  %3 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 1)
  %4 = call i32 @ilgpu.subgroup.index()
  %5 = getelementptr i32, ptr %0, i32 %4
  store i32 %3, ptr %5
  call void @ilgpu.barrier.group()
  %6 = getelementptr i32, ptr %0, i32 %1
  %7 = load i32, ptr %6
  %8 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 %7)
  %9 = icmp eq i32 %4, 0
  %10 = add i32 %1, 8
  %11 = select i1 %9, i32 %10, i32 16
  %12 = getelementptr i32, ptr %0, i32 %11
  store i32 %8, ptr %12
  call void @ilgpu.barrier.group()
  %13 = add i32 %4, 8
  %14 = getelementptr i32, ptr %0, i32 %13
  %15 = load i32, ptr %14
  call void @ilgpu.barrier.group()
  %16 = extractvalue %struct.0 %p1, 1
  %17 = icmp sge i64 %16, -2147483648
  %18 = icmp sle i64 %16, 2147483647
  %19 = and i1 %17, %18
  %20 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %19, ptr %20)
  %21 = icmp sge i32 %p0, 0
  %22 = trunc i64 %16 to i32
  %23 = icmp slt i32 %p0, %22
  %24 = and i1 %21, %23
  %25 = icmp eq i32 %p0, 0
  %26 = icmp eq i32 %22, 0
  %27 = and i1 %25, %26
  %28 = or i1 %24, %27
  %29 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %28, ptr %29)
  %30 = extractvalue %struct.0 %p1, 0
  %31 = getelementptr i32, ptr %30, i32 %p0
  store i32 %15, ptr %31
  ret void

}

