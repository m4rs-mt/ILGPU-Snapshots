; stage: AfterBackendTransforms  backend: OpenCL  opt: O2
; module: GroupAllReduceAddKernel  [intptr: i64]

%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupAllReduceAddKernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4) {
entry:
  %0 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 33)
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
  %10 = add i32 %1, 16
  %11 = select i1 %9, i32 %10, i32 32
  %12 = getelementptr i32, ptr %0, i32 %11
  store i32 %8, ptr %12
  call void @ilgpu.barrier.group()
  %13 = add i32 %4, 16
  %14 = getelementptr i32, ptr %0, i32 %13
  %15 = load i32, ptr %14
  call void @ilgpu.barrier.group()
  %16 = icmp sge i64 %p3, -2147483648
  %17 = icmp sle i64 %p3, 2147483647
  %18 = and i1 %16, %17
  %19 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %18, ptr %19)
  %20 = icmp sge i32 %p0, 0
  %21 = trunc i64 %p3 to i32
  %22 = icmp slt i32 %p0, %21
  %23 = and i1 %20, %22
  %24 = icmp eq i32 %p0, 0
  %25 = icmp eq i32 %21, 0
  %26 = and i1 %24, %25
  %27 = or i1 %23, %26
  %28 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %27, ptr %28)
  %29 = getelementptr i32, ptr %p1, i32 %p0
  store i32 %15, ptr %29
  ret void

}

