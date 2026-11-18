; stage: AfterBackendTransforms  backend: OpenCL  opt: O1
; module: GroupExclusiveScanAddKernel  [intptr: i64]

%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupExclusiveScanAddKernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4) {
entry:
  %0 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 33)
  %1 = call i32 @ilgpu.subgroup.lane()
  %2 = getelementptr i32, ptr %0, i32 %1
  store i32 0, ptr %2
  call void @ilgpu.barrier.group()
  %3 = call i32 @ilgpu.warp.scan.Exclusive.Add(i32 1)
  %4 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 1)
  %5 = call i32 @ilgpu.subgroup.index()
  %6 = getelementptr i32, ptr %0, i32 %5
  store i32 %4, ptr %6
  call void @ilgpu.barrier.group()
  %7 = getelementptr i32, ptr %0, i32 %1
  %8 = load i32, ptr %7
  %9 = call i32 @ilgpu.warp.scan.Exclusive.Add(i32 %8)
  %10 = icmp eq i32 %5, 0
  %11 = add i32 %1, 16
  %12 = select i1 %10, i32 %11, i32 32
  %13 = getelementptr i32, ptr %0, i32 %12
  store i32 %9, ptr %13
  call void @ilgpu.barrier.group()
  %14 = add i32 %5, 16
  %15 = getelementptr i32, ptr %0, i32 %14
  %16 = load i32, ptr %15
  call void @ilgpu.barrier.group()
  %17 = icmp sge i64 %p3, -2147483648
  %18 = icmp sle i64 %p3, 2147483647
  %19 = and i1 %17, %18
  %20 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %19, ptr %20)
  %21 = icmp sge i32 %p0, 0
  %22 = trunc i64 %p3 to i32
  %23 = icmp slt i32 %p0, %22
  %24 = and i1 %21, %23
  %25 = icmp eq i32 %p0, 0
  %26 = icmp eq i32 %22, 0
  %27 = and i1 %25, %26
  %28 = or i1 %24, %27
  %29 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %28, ptr %29)
  %30 = getelementptr i32, ptr %p1, i32 %p0
  %31 = add i32 %16, %3
  store i32 %31, ptr %30
  ret void

}

