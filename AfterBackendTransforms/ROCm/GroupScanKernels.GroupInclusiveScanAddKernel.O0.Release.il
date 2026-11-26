; stage: AfterBackendTransforms  backend: ROCm  opt: O0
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
  %3 = call i32 @ilgpu.warp.scan.Inclusive.Add(i32 1)
  %4 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 1)
  %5 = call i32 @ilgpu.subgroup.index()
  %6 = getelementptr i32, ptr %0, i32 %5
  store i32 %4, ptr %6
  call void @ilgpu.barrier.group()
  %7 = getelementptr i32, ptr %0, i32 %1
  %8 = load i32, ptr %7
  %9 = call i32 @ilgpu.warp.scan.Exclusive.Add(i32 %8)
  %10 = icmp eq i32 %5, 0
  %11 = add i32 %1, 32
  %12 = select i1 %10, i32 %11, i32 64
  %13 = getelementptr i32, ptr %0, i32 %12
  store i32 %9, ptr %13
  call void @ilgpu.barrier.group()
  %14 = add i32 %5, 32
  %15 = getelementptr i32, ptr %0, i32 %14
  %16 = load i32, ptr %15
  %17 = extractvalue %struct.1 %p1, 0 [Span: 2]
  %18 = extractvalue %struct.0 %17, 0
  %19 = getelementptr i32, ptr %18, i32 %p0
  %20 = add i32 %16, %3
  store i32 %20, ptr %19
  ret void

}

