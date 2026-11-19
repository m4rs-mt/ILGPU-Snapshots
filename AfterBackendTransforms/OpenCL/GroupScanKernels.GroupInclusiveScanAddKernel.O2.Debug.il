; stage: AfterBackendTransforms  backend: OpenCL  opt: O2
; module: GroupInclusiveScanAddKernel  [intptr: i64]

%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupInclusiveScanAddKernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4) {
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
  %9 = call i32 @ilgpu.warp.scan.Inclusive.Add(i32 1)
  %10 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 1)
  %11 = call i32 @ilgpu.subgroup.index()
  %12 = getelementptr i32, ptr %0, i32 %11
  store i32 %10, ptr %12
  call void @ilgpu.barrier.group()
  %13 = getelementptr i32, ptr %0, i32 %1
  %14 = load i32, ptr %13
  %15 = add i32 %1, 16
  %16 = getelementptr i32, ptr %0, i32 %15
  %17 = load i32, ptr %16
  %18 = add i32 %1, 32
  %19 = getelementptr i32, ptr %0, i32 %18
  %20 = load i32, ptr %19
  %21 = add i32 %1, 48
  %22 = getelementptr i32, ptr %0, i32 %21
  %23 = load i32, ptr %22
  %24 = call i32 @ilgpu.warp.scan.Exclusive.Add(i32 %14)
  %25 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 %14)
  %26 = call i32 @ilgpu.warp.scan.Exclusive.Add(i32 %17)
  %27 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 %17)
  %28 = call i32 @ilgpu.warp.scan.Exclusive.Add(i32 %20)
  %29 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 %20)
  %30 = call i32 @ilgpu.warp.scan.Exclusive.Add(i32 %23)
  %31 = icmp eq i32 %11, 0
  %32 = add i32 %1, 64
  %33 = select i1 %31, i32 %32, i32 128
  %34 = getelementptr i32, ptr %0, i32 %33
  store i32 %24, ptr %34
  %35 = add i32 %1, 80
  %36 = select i1 %31, i32 %35, i32 128
  %37 = getelementptr i32, ptr %0, i32 %36
  %38 = add i32 %25, %26
  store i32 %38, ptr %37
  %39 = add i32 %1, 96
  %40 = select i1 %31, i32 %39, i32 128
  %41 = getelementptr i32, ptr %0, i32 %40
  %42 = add i32 %25, %27
  %43 = add i32 %42, %28
  store i32 %43, ptr %41
  %44 = add i32 %1, 112
  %45 = select i1 %31, i32 %44, i32 128
  %46 = getelementptr i32, ptr %0, i32 %45
  %47 = add i32 %42, %29
  %48 = add i32 %47, %30
  store i32 %48, ptr %46
  call void @ilgpu.barrier.group()
  %49 = add i32 %11, 64
  %50 = getelementptr i32, ptr %0, i32 %49
  %51 = load i32, ptr %50
  call void @ilgpu.barrier.group()
  %52 = icmp sge i64 %p3, -2147483648
  %53 = icmp sle i64 %p3, 2147483647
  %54 = and i1 %52, %53
  %55 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %54, ptr %55)
  %56 = icmp sge i32 %p0, 0
  %57 = trunc i64 %p3 to i32
  %58 = icmp slt i32 %p0, %57
  %59 = and i1 %56, %58
  %60 = icmp eq i32 %p0, 0
  %61 = icmp eq i32 %57, 0
  %62 = and i1 %60, %61
  %63 = or i1 %59, %62
  %64 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %63, ptr %64)
  %65 = getelementptr i32, ptr %p1, i32 %p0
  %66 = add i32 %51, %9
  store i32 %66, ptr %65
  ret void

}

