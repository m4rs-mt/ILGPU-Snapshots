; stage: AfterGlobalOpt  opt: O1
; module: SharedClosureNestedScopesKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }
%struct.1 = type { i32, ptr<i32> }

@g0 = internal global %struct.1 zeroinitializer ; local
@g1 = internal global i32 zeroinitializer ; local

define void @SharedClosureNestedScopesKernel(i32 %p0, %struct.0 %p1, i32 %p2) {
entry:
  %0 = call ptr<i32> addrspace(local) @ilgpu.gc_init(@g1)
  %1 = shl i32 %p2, 1
  store i32 %1, ptr %0
  %2 = icmp slt i32 %p0, 0
  %3 = addrspacecast ptr %0 to ptr<i32>
  %4 = add i32 %p0, 1
  %5 = extractvalue %struct.0 %p1, 0
  %6 = getelementptr i32, ptr %5, i32 %p0
  br i1 %2, label %bb2, label %bb1

bb1:
  %7 = call ptr<%struct.1> addrspace(local) @ilgpu.gc_init(@g0)
  %8 = getelementptr inbounds %struct.1, ptr %7, i32 0, i32 1
  store ptr<i32> %3, ptr %8
  %9 = getelementptr inbounds %struct.1, ptr %7, i32 0, i32 0
  store i32 %4, ptr %9
  %10 = getelementptr inbounds %struct.1, ptr %7, i32 0, i32 1
  %11 = load ptr<i32>, ptr %10
  %12 = load i32, ptr %11
  %13 = getelementptr inbounds %struct.1, ptr %7, i32 0, i32 0
  %14 = load i32, ptr %13
  %15 = getelementptr inbounds %struct.1, ptr %7, i32 0, i32 0
  %16 = load i32, ptr %15
  %17 = getelementptr inbounds %struct.1, ptr %7, i32 0, i32 1
  %18 = load ptr<i32>, ptr %17
  %19 = load i32, ptr %18
  %20 = add i32 %p0, %12
  %21 = mul i32 %20, 100
  %22 = mul i32 %p0, %14
  %23 = add i32 %21, %22
  %24 = mul i32 %23, 100
  %25 = add i32 %p0, %16
  %26 = add i32 %25, %19
  %27 = add i32 %24, %26
  store i32 %27, ptr %6
  br label %bb2

bb2:
  ret void

}

