; stage: AfterBackendTransforms  backend: Metal  opt: O1
; module: GroupAllReduceAddKernel  [intptr: i64]

%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @GroupAllReduceAddKernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4) {
entry:
  %0 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 65)
  %1 = call i32 @ilgpu.subgroup.lane()
  %2 = getelementptr i32, ptr %0, i32 %1
  store i32 0, ptr %2
  call void @ilgpu.barrier.group()
  %3 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 1)
  %4 = call i32 @ilgpu.subgroup.index()
  %5 = getelementptr i32, ptr %0, i32 %4
  store i32 %3, ptr %5
  call void @ilgpu.barrier.group()
  %6 = getelementptr i32, ptr %0, i32 %1
  %7 = load i32, ptr %6
  %8 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 %7)
  %9 = icmp eq i32 %4, 0
  %10 = select i1 %9, i32 32, i32 64
  %11 = getelementptr i32, ptr %0, i32 %10
  store i32 %8, ptr %11
  call void @ilgpu.barrier.group()
  %12 = getelementptr i32, ptr %0, i32 32
  %13 = load i32, ptr %12
  call void @ilgpu.barrier.group()
  %14 = getelementptr i32, ptr %p1, i32 %p0
  store i32 %13, ptr %14
  ret void

}

