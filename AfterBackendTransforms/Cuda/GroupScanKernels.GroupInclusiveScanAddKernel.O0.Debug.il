; stage: AfterBackendTransforms  backend: Cuda  opt: O0
; module: GroupInclusiveScanAddKernel  [intptr: i64]

%struct.0 = type { ptr<i32>, i64 }
%struct.1 = type { ptr<i32>, i64, i64, i8 }
%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupInclusiveScanAddKernel(i32 %p0, %struct.1 %p1) {
entry:
  %0 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 65)
  %1 = call i32 @ilgpu.subgroup.lane()
  %2 = getelementptr i32, ptr %0, i32 %1
  store i32 0, ptr %2
  call void @ilgpu.barrier.group()
  %3 = call i32 @ilgpu.subgroup.lane()
  %4 = icmp sge i32 %3, 1
  %5 = select i1 %4, i32 2, i32 1
  %6 = call i32 @ilgpu.shuffle.up(i32 %5, i32 2)
  %7 = icmp sge i32 %3, 2
  %8 = add i32 %5, %6
  %9 = select i1 %7, i32 %8, i32 %5
  %10 = call i32 @ilgpu.shuffle.up(i32 %9, i32 4)
  %11 = icmp sge i32 %3, 4
  %12 = add i32 %9, %10
  %13 = select i1 %11, i32 %12, i32 %9
  %14 = call i32 @ilgpu.shuffle.up(i32 %13, i32 8)
  %15 = icmp sge i32 %3, 8
  %16 = add i32 %13, %14
  %17 = select i1 %15, i32 %16, i32 %13
  %18 = call i32 @ilgpu.shuffle.up(i32 %17, i32 16)
  %19 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 1)
  %20 = call i32 @ilgpu.subgroup.index()
  %21 = getelementptr i32, ptr %0, i32 %20
  store i32 %19, ptr %21
  call void @ilgpu.barrier.group()
  %22 = getelementptr i32, ptr %0, i32 %1
  %23 = load i32, ptr %22
  %24 = call i32 @ilgpu.shuffle.up(i32 %23, i32 1)
  %25 = call i32 @ilgpu.subgroup.lane()
  %26 = icmp sge i32 %25, 1
  %27 = add i32 %23, %24
  %28 = select i1 %26, i32 %27, i32 %23
  %29 = call i32 @ilgpu.shuffle.up(i32 %28, i32 2)
  %30 = icmp sge i32 %25, 2
  %31 = add i32 %28, %29
  %32 = select i1 %30, i32 %31, i32 %28
  %33 = call i32 @ilgpu.shuffle.up(i32 %32, i32 4)
  %34 = icmp sge i32 %25, 4
  %35 = add i32 %32, %33
  %36 = select i1 %34, i32 %35, i32 %32
  %37 = call i32 @ilgpu.shuffle.up(i32 %36, i32 8)
  %38 = icmp sge i32 %25, 8
  %39 = add i32 %36, %37
  %40 = select i1 %38, i32 %39, i32 %36
  %41 = call i32 @ilgpu.shuffle.up(i32 %40, i32 16)
  %42 = icmp sge i32 %25, 16
  %43 = add i32 %40, %41
  %44 = select i1 %42, i32 %43, i32 %40
  %45 = call i32 @ilgpu.shuffle.up(i32 %44, i32 1)
  %46 = icmp eq i32 %20, 0
  %47 = add i32 %1, 32
  %48 = select i1 %46, i32 %47, i32 64
  %49 = getelementptr i32, ptr %0, i32 %48
  %50 = call i32 @ilgpu.subgroup.lane()
  %51 = icmp eq i32 %50, 0
  %52 = select i1 %51, i32 0, i32 %45
  store i32 %52, ptr %49
  call void @ilgpu.barrier.group()
  %53 = add i32 %20, 32
  %54 = getelementptr i32, ptr %0, i32 %53
  %55 = load i32, ptr %54
  %56 = extractvalue %struct.1 %p1, 2
  %57 = icmp sge i64 %56, -2147483648
  %58 = icmp sle i64 %56, 2147483647
  %59 = and i1 %57, %58
  %60 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %59, ptr %60)
  %61 = icmp sge i32 %p0, 0
  %62 = trunc i64 %56 to i32
  %63 = icmp slt i32 %p0, %62
  %64 = and i1 %61, %63
  %65 = icmp eq i32 %p0, 0
  %66 = icmp eq i32 %62, 0
  %67 = and i1 %65, %66
  %68 = or i1 %64, %67
  %69 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %68, ptr %69)
  %70 = extractvalue %struct.1 %p1, 0 [Span: 2]
  %71 = extractvalue %struct.0 %70, 0
  %72 = getelementptr i32, ptr %71, i32 %p0
  %73 = icmp sge i32 %3, 16
  %74 = add i32 %17, %18
  %75 = select i1 %73, i32 %74, i32 %17
  %76 = add i32 %55, %75
  store i32 %76, ptr %72
  ret void

}

