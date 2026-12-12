; stage: AfterBackendTransforms  backend: CPU  opt: O0
; module: GroupExclusiveScanAddKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupExclusiveScanAddKernel(i32 %p0, %struct.0 %p1) {
entry:
  %0 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 17)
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
  %11 = add i32 %1, 8
  %12 = select i1 %10, i32 %11, i32 16
  %13 = getelementptr i32, ptr %0, i32 %12
  store i32 %9, ptr %13
  call void @ilgpu.barrier.group()
  %14 = add i32 %5, 8
  %15 = getelementptr i32, ptr %0, i32 %14
  %16 = load i32, ptr %15
  call void @ilgpu.barrier.group()
  %17 = extractvalue %struct.0 %p1, 1
  %18 = icmp sge i64 %17, -2147483648
  %19 = icmp sle i64 %17, 2147483647
  %20 = and i1 %18, %19
  %21 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %20, ptr %21)
  %22 = icmp sge i32 %p0, 0
  %23 = trunc i64 %17 to i32
  %24 = icmp slt i32 %p0, %23
  %25 = and i1 %22, %24
  %26 = icmp eq i32 %p0, 0
  %27 = icmp eq i32 %23, 0
  %28 = and i1 %26, %27
  %29 = or i1 %25, %28
  %30 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %29, ptr %30)
  %31 = extractvalue %struct.0 %p1, 0
  %32 = getelementptr i32, ptr %31, i32 %p0
  %33 = add i32 %16, %3
  store i32 %33, ptr %32
  ret void

}

