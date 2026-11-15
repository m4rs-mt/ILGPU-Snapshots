; stage: AfterGlobalOpt  opt: O2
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
  %5 = extractvalue %struct.0 %p1, 1
  %6 = icmp sge i64 %5, -2147483648
  %7 = icmp sle i64 %5, 2147483647
  %8 = and i1 %6, %7
  %9 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %10 = icmp sge i32 %p0, 0
  %11 = trunc i64 %5 to i32
  %12 = icmp slt i32 %p0, %11
  %13 = and i1 %10, %12
  %14 = icmp eq i32 %p0, 0
  %15 = icmp eq i32 %11, 0
  %16 = and i1 %14, %15
  %17 = or i1 %13, %16
  %18 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %19 = extractvalue %struct.0 %p1, 0
  %20 = getelementptr i32, ptr %19, i32 %p0
  br i1 %2, label %bb2, label %bb1

bb1:
  %21 = call ptr<%struct.1> addrspace(local) @ilgpu.gc_init(@g0)
  %22 = getelementptr inbounds %struct.1, ptr %21, i32 0, i32 1
  store ptr<i32> %3, ptr %22
  %23 = getelementptr inbounds %struct.1, ptr %21, i32 0, i32 0
  store i32 %4, ptr %23
  call void @ilgpu.debug.assert(i1 %8, ptr %9)
  call void @ilgpu.debug.assert(i1 %17, ptr %18)
  %24 = getelementptr inbounds %struct.1, ptr %21, i32 0, i32 1
  %25 = load ptr<i32>, ptr %24
  %26 = load i32, ptr %25
  %27 = getelementptr inbounds %struct.1, ptr %21, i32 0, i32 0
  %28 = load i32, ptr %27
  %29 = getelementptr inbounds %struct.1, ptr %21, i32 0, i32 0
  %30 = load i32, ptr %29
  %31 = getelementptr inbounds %struct.1, ptr %21, i32 0, i32 1
  %32 = load ptr<i32>, ptr %31
  %33 = load i32, ptr %32
  %34 = add i32 %p0, %26
  %35 = mul i32 %34, 100
  %36 = mul i32 %p0, %28
  %37 = add i32 %35, %36
  %38 = mul i32 %37, 100
  %39 = add i32 %p0, %30
  %40 = add i32 %39, %33
  %41 = add i32 %38, %40
  store i32 %41, ptr %20
  br label %bb2

bb2:
  ret void

}

