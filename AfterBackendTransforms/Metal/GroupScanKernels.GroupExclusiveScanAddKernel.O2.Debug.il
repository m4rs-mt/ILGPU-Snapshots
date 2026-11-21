; stage: AfterBackendTransforms  backend: Metal  opt: O2
; module: GroupExclusiveScanAddKernel  [intptr: i64]

%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupExclusiveScanAddKernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4) {
entry:
  %0 = call i32 @ilgpu.warp.scan.Exclusive.Add(i32 1)
  %1 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 1)
  %2 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 65)
  %3 = call i32 @ilgpu.subgroup.index()
  %4 = getelementptr i32, ptr %2, i32 %3
  store i32 %1, ptr %4
  call void @ilgpu.barrier.group()
  %5 = call i32 @ilgpu.subgroup.lane()
  %6 = getelementptr i32, ptr %2, i32 %5
  %7 = load i32, ptr %6
  %8 = call i32 @ilgpu.group.threads()
  %9 = add i32 %8, 32
  %10 = sub i32 %9, 1
  %11 = sdiv i32 %10, 32
  %12 = icmp slt i32 %5, %11
  %13 = select i1 %12, i32 %7, i32 0
  %14 = call i32 @ilgpu.warp.scan.Exclusive.Add(i32 %13)
  %15 = icmp eq i32 %3, 0
  %16 = add i32 %5, 32
  %17 = select i1 %15, i32 %16, i32 64
  %18 = getelementptr i32, ptr %2, i32 %17
  store i32 %14, ptr %18
  call void @ilgpu.barrier.group()
  %19 = add i32 %3, 32
  %20 = getelementptr i32, ptr %2, i32 %19
  %21 = load i32, ptr %20
  %22 = icmp sge i64 %p3, -2147483648
  %23 = icmp sle i64 %p3, 2147483647
  %24 = and i1 %22, %23
  %25 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %24, ptr %25)
  %26 = icmp sge i32 %p0, 0
  %27 = trunc i64 %p3 to i32
  %28 = icmp slt i32 %p0, %27
  %29 = and i1 %26, %28
  %30 = icmp eq i32 %p0, 0
  %31 = icmp eq i32 %27, 0
  %32 = and i1 %30, %31
  %33 = or i1 %29, %32
  %34 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %33, ptr %34)
  %35 = getelementptr i32, ptr %p1, i32 %p0
  %36 = add i32 %21, %0
  store i32 %36, ptr %35
  ret void

}

