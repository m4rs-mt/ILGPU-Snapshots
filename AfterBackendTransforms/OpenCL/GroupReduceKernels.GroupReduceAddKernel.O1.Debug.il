; stage: AfterBackendTransforms  backend: OpenCL  opt: O1
; module: GroupReduceAddKernel  [intptr: i64]

%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupReduceAddKernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4) {
entry:
  %0 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 64)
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
  call void @ilgpu.barrier.group()
  %23 = add i32 %13, %16
  %24 = add i32 %23, %19
  %25 = add i32 %24, %22
  %26 = call i32 @ilgpu.warp.reduce.Reduce.Add(i32 %25)
  %27 = icmp sge i64 %p3, -2147483648
  %28 = icmp sle i64 %p3, 2147483647
  %29 = and i1 %27, %28
  %30 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %29, ptr %30)
  %31 = icmp sge i32 %p0, 0
  %32 = trunc i64 %p3 to i32
  %33 = icmp slt i32 %p0, %32
  %34 = and i1 %31, %33
  %35 = icmp eq i32 %p0, 0
  %36 = icmp eq i32 %32, 0
  %37 = and i1 %35, %36
  %38 = or i1 %34, %37
  %39 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %38, ptr %39)
  %40 = getelementptr i32, ptr %p1, i32 %p0
  store i32 %26, ptr %40
  ret void

}

