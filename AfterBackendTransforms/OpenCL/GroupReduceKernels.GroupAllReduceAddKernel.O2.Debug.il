; stage: AfterBackendTransforms  backend: OpenCL  opt: O2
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
  %28 = add i32 %1, 64
  %29 = select i1 %27, i32 %28, i32 128
  %30 = getelementptr i32, ptr %0, i32 %29
  store i32 %26, ptr %30
  %31 = add i32 %1, 80
  %32 = select i1 %27, i32 %31, i32 128
  %33 = getelementptr i32, ptr %0, i32 %32
  store i32 %26, ptr %33
  %34 = add i32 %1, 96
  %35 = select i1 %27, i32 %34, i32 128
  %36 = getelementptr i32, ptr %0, i32 %35
  store i32 %26, ptr %36
  %37 = add i32 %1, 112
  %38 = select i1 %27, i32 %37, i32 128
  %39 = getelementptr i32, ptr %0, i32 %38
  store i32 %26, ptr %39
  call void @ilgpu.barrier.group()
  %40 = add i32 %10, 64
  %41 = getelementptr i32, ptr %0, i32 %40
  %42 = load i32, ptr %41
  call void @ilgpu.barrier.group()
  %43 = icmp sge i64 %p3, -2147483648
  %44 = icmp sle i64 %p3, 2147483647
  %45 = and i1 %43, %44
  %46 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %45, ptr %46)
  %47 = icmp sge i32 %p0, 0
  %48 = trunc i64 %p3 to i32
  %49 = icmp slt i32 %p0, %48
  %50 = and i1 %47, %49
  %51 = icmp eq i32 %p0, 0
  %52 = icmp eq i32 %48, 0
  %53 = and i1 %51, %52
  %54 = or i1 %50, %53
  %55 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %54, ptr %55)
  %56 = getelementptr i32, ptr %p1, i32 %p0
  store i32 %42, ptr %56
  ret void

}

