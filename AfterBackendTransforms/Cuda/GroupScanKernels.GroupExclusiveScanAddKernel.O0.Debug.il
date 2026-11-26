; stage: AfterBackendTransforms  backend: Cuda  opt: O0
; module: GroupExclusiveScanAddKernel  [intptr: i64]

%struct.0 = type { ptr<i32>, i64 }
%struct.1 = type { ptr<i32>, i64, i64, i8 }
%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupExclusiveScanAddKernel(i32 %p0, %struct.1 %p1) {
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
  %19 = icmp sge i32 %3, 16
  %20 = add i32 %17, %18
  %21 = select i1 %19, i32 %20, i32 %17
  %22 = call i32 @ilgpu.shuffle.up(i32 %21, i32 1)
  %23 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 1)
  %24 = call i32 @ilgpu.subgroup.index()
  %25 = getelementptr i32, ptr %0, i32 %24
  store i32 %23, ptr %25
  call void @ilgpu.barrier.group()
  %26 = getelementptr i32, ptr %0, i32 %1
  %27 = load i32, ptr %26
  %28 = call i32 @ilgpu.shuffle.up(i32 %27, i32 1)
  %29 = call i32 @ilgpu.subgroup.lane()
  %30 = icmp sge i32 %29, 1
  %31 = add i32 %27, %28
  %32 = select i1 %30, i32 %31, i32 %27
  %33 = call i32 @ilgpu.shuffle.up(i32 %32, i32 2)
  %34 = icmp sge i32 %29, 2
  %35 = add i32 %32, %33
  %36 = select i1 %34, i32 %35, i32 %32
  %37 = call i32 @ilgpu.shuffle.up(i32 %36, i32 4)
  %38 = icmp sge i32 %29, 4
  %39 = add i32 %36, %37
  %40 = select i1 %38, i32 %39, i32 %36
  %41 = call i32 @ilgpu.shuffle.up(i32 %40, i32 8)
  %42 = icmp sge i32 %29, 8
  %43 = add i32 %40, %41
  %44 = select i1 %42, i32 %43, i32 %40
  %45 = call i32 @ilgpu.shuffle.up(i32 %44, i32 16)
  %46 = icmp sge i32 %29, 16
  %47 = add i32 %44, %45
  %48 = select i1 %46, i32 %47, i32 %44
  %49 = call i32 @ilgpu.shuffle.up(i32 %48, i32 1)
  %50 = icmp eq i32 %24, 0
  %51 = add i32 %1, 32
  %52 = select i1 %50, i32 %51, i32 64
  %53 = getelementptr i32, ptr %0, i32 %52
  %54 = call i32 @ilgpu.subgroup.lane()
  %55 = icmp eq i32 %54, 0
  %56 = select i1 %55, i32 0, i32 %49
  store i32 %56, ptr %53
  call void @ilgpu.barrier.group()
  %57 = add i32 %24, 32
  %58 = getelementptr i32, ptr %0, i32 %57
  %59 = load i32, ptr %58
  %60 = extractvalue %struct.1 %p1, 2
  %61 = icmp sge i64 %60, -2147483648
  %62 = icmp sle i64 %60, 2147483647
  %63 = and i1 %61, %62
  %64 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %63, ptr %64)
  %65 = icmp sge i32 %p0, 0
  %66 = trunc i64 %60 to i32
  %67 = icmp slt i32 %p0, %66
  %68 = and i1 %65, %67
  %69 = icmp eq i32 %p0, 0
  %70 = icmp eq i32 %66, 0
  %71 = and i1 %69, %70
  %72 = or i1 %68, %71
  %73 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %72, ptr %73)
  %74 = extractvalue %struct.1 %p1, 0 [Span: 2]
  %75 = extractvalue %struct.0 %74, 0
  %76 = getelementptr i32, ptr %75, i32 %p0
  %77 = call i32 @ilgpu.subgroup.lane()
  %78 = icmp eq i32 %77, 0
  %79 = select i1 %78, i32 0, i32 %22
  %80 = add i32 %59, %79
  store i32 %80, ptr %76
  ret void

}

