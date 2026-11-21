; stage: AfterBackendTransforms  backend: Metal  opt: O1
; module: GroupAllReduceAddKernel  [intptr: i64]

%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupAllReduceAddKernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4) {
entry:
  %0 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 1)
  %1 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 65)
  %2 = call i32 @ilgpu.subgroup.index()
  %3 = getelementptr i32, ptr %1, i32 %2
  store i32 %0, ptr %3
  call void @ilgpu.barrier.group()
  %4 = call i32 @ilgpu.subgroup.lane()
  %5 = getelementptr i32, ptr %1, i32 %4
  %6 = load i32, ptr %5
  %7 = call i32 @ilgpu.group.threads()
  %8 = add i32 %7, 32
  %9 = sub i32 %8, 1
  %10 = sdiv i32 %9, 32
  %11 = icmp slt i32 %4, %10
  %12 = select i1 %11, i32 %6, i32 0
  %13 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 %12)
  %14 = icmp eq i32 %2, 0
  %15 = select i1 %14, i32 32, i32 64
  %16 = getelementptr i32, ptr %1, i32 %15
  store i32 %13, ptr %16
  call void @ilgpu.barrier.group()
  %17 = getelementptr i32, ptr %1, i32 32
  %18 = load i32, ptr %17
  %19 = getelementptr i32, ptr %p1, i32 %p0
  store i32 %18, ptr %19
  ret void

}

