; stage: AfterBackendTransforms  backend: OpenCL  opt: O1
; module: GroupAllReduceAddKernel  [intptr: i64]

%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupAllReduceAddKernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4) {
entry:
  %0 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 129)
  %1 = call i32 @ilgpu.subgroup.lane()
  %2 = getelementptr i32, ptr %0, i32 %1
  store i32 0, ptr %2
  %3 = add i32 %1, 16
  %4 = getelementptr i32, ptr %0, i32 %3
  store i32 0, ptr %4
  %5 = add i32 %1, 32
  %6 = getelementptr i32, ptr %0, i32 %5
  store i32 0, ptr %6
  %7 = add i32 %1, 48
  %8 = getelementptr i32, ptr %0, i32 %7
  store i32 0, ptr %8
  call void @ilgpu.barrier.group()
  %9 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 1)
  %10 = call i32 @ilgpu.subgroup.index()
  %11 = getelementptr i32, ptr %0, i32 %10
  store i32 %9, ptr %11
  call void @ilgpu.barrier.group()
  %12 = getelementptr i32, ptr %0, i32 %1
  %13 = load i32, ptr %12
  %14 = add i32 %1, 16
  %15 = getelementptr i32, ptr %0, i32 %14
  %16 = load i32, ptr %15
  %17 = add i32 %1, 32
  %18 = getelementptr i32, ptr %0, i32 %17
  %19 = load i32, ptr %18
  %20 = add i32 %1, 48
  %21 = getelementptr i32, ptr %0, i32 %20
  %22 = load i32, ptr %21
  %23 = add i32 %13, %16
  %24 = add i32 %23, %19
  %25 = add i32 %24, %22
  %26 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 %25)
  %27 = icmp eq i32 %10, 0
  %28 = select i1 %27, i32 64, i32 128
  %29 = getelementptr i32, ptr %0, i32 %28
  store i32 %26, ptr %29
  call void @ilgpu.barrier.group()
  %30 = getelementptr i32, ptr %0, i32 64
  %31 = load i32, ptr %30
  call void @ilgpu.barrier.group()
  %32 = icmp sge i64 %p3, -2147483648
  %33 = icmp sle i64 %p3, 2147483647
  %34 = and i1 %32, %33
  %35 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %34, ptr %35)
  %36 = icmp sge i32 %p0, 0
  %37 = trunc i64 %p3 to i32
  %38 = icmp slt i32 %p0, %37
  %39 = and i1 %36, %38
  %40 = icmp eq i32 %p0, 0
  %41 = icmp eq i32 %37, 0
  %42 = and i1 %40, %41
  %43 = or i1 %39, %42
  %44 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %43, ptr %44)
  %45 = getelementptr i32, ptr %p1, i32 %p0
  store i32 %31, ptr %45
  ret void

}

