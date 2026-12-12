; module: SharedClosureNestedScopesKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }
%struct.1 = type { i32, ptr<i32> }

@g0 = internal global i32 zeroinitializer ; local
@g1 = internal global %struct.1 zeroinitializer ; local

define void @SharedClosureNestedScopesKernel(i32 %p0, %struct.0 %p1, i32 %p2) {
entry:
  %0 = alloca i32, i32 1
  store i32 %p0, ptr %0
  %1 = alloca %struct.0, i32 1
  store %struct.0 %p1, ptr %1
  %2 = shl i32 %p2, 1
  %3 = addrspacecast ptr %0 to ptr<i32>
  %4 = addrspacecast ptr %0 to ptr<i32>
  %5 = addrspacecast ptr %1 to ptr<%struct.0>
  br label %bb1

bb1:
  %6 = call ptr<i32> addrspace(local) @ilgpu.gc_init(@g0)
  %7 = addrspacecast ptr %6 to ptr<i32>
  call void @.ctor(ptr<i32> %7)
  store i32 %2, ptr %7
  %8 = call i32 @get_X(ptr<i32> %3)
  %9 = icmp slt i32 %8, 0
  br i1 %9, label %bb3, label %bb2

bb2:
  %10 = call ptr<%struct.1> addrspace(local) @ilgpu.gc_init(@g1)
  %11 = addrspacecast ptr %10 to ptr<%struct.1>
  call void @.ctor(ptr<%struct.1> %11)
  %12 = getelementptr inbounds %struct.1, ptr %11, i32 0, i32 1
  store ptr<i32> %7, ptr %12
  %13 = call i32 @get_X(ptr<i32> %4)
  %14 = getelementptr inbounds %struct.1, ptr %11, i32 0, i32 0
  %15 = add i32 %13, 1
  store i32 %15, ptr %14
  %16 = load i32, ptr %4
  %17 = call ptr<i32> @get_Item(ptr<%struct.0> %5, i32 %16)
  %18 = getelementptr inbounds %struct.1, ptr %11, i32 0, i32 1
  %19 = load ptr<i32>, ptr %18
  %20 = call i32 @get_X(ptr<i32> %4)
  %21 = bitcast ptr %19 to ptr ; i32 -> i64
  %22 = bitcast ptr %11 to ptr ; %struct.1 -> i64
  %23 = bitcast ptr %11 to ptr ; %struct.1 -> i64
  %24 = call i32 @Apply3(ptr<i64> %21, ptr<i64> %22, ptr<i64> %23, i32 %20)
  store i32 %24, ptr %17
  br label %bb3

bb3:
  ret void

}

define i32 @Apply3(ptr<i64> %p0, ptr<i64> %p1, ptr<i64> %p2, i32 %p3) {
entry:
  %0 = bitcast ptr %p0 to ptr ; i64 -> i32
  %1 = bitcast ptr %p1 to ptr ; i64 -> %struct.1
  %2 = bitcast ptr %p2 to ptr ; i64 -> %struct.1
  br label %bb1

bb1:
  %3 = call i32 @_SharedClosureNestedScopesKernel_b__0(ptr<i32> %0, i32 %p3)
  %4 = call i32 @_SharedClosureNestedScopesKernel_b__1(ptr<%struct.1> %1, i32 %p3)
  %5 = call i32 @_SharedClosureNestedScopesKernel_b__2(ptr<%struct.1> %2, i32 %p3)
  %6 = mul i32 %3, 100
  %7 = add i32 %6, %4
  %8 = mul i32 %7, 100
  %9 = add i32 %8, %5
  ret i32 %9

}

define i32 @_SharedClosureNestedScopesKernel_b__2(ptr<%struct.1> %p0, i32 %p1) {
entry:
  %0 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 0
  %1 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 1
  br label %bb1

bb1:
  %2 = load i32, ptr %0
  %3 = load ptr<i32>, ptr %1
  %4 = load i32, ptr %3
  %5 = add i32 %p1, %2
  %6 = add i32 %5, %4
  ret i32 %6

}

define i32 @_SharedClosureNestedScopesKernel_b__1(ptr<%struct.1> %p0, i32 %p1) {
entry:
  %0 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 0
  br label %bb1

bb1:
  %1 = load i32, ptr %0
  %2 = mul i32 %p1, %1
  ret i32 %2

}

define i32 @_SharedClosureNestedScopesKernel_b__0(ptr<i32> %p0, i32 %p1) {
entry:
  br label %bb1

bb1:
  %0 = load i32, ptr %p0
  %1 = add i32 %p1, %0
  ret i32 %1

}

define ptr<i32> @get_Item(ptr<%struct.0> %p0, i32 %p1) {
entry:
  %0 = alloca %view.i32, i32 1
  store %view.i32 null, ptr %0
  %1 = addrspacecast ptr %0 to ptr<%view.i32>
  br label %bb1

bb1:
  %2 = call %view.i32 @get_BaseView(ptr<%struct.0> %p0)
  store %view.i32 %2, ptr %0
  %3 = call i32 @ComputeLinearIndex(ptr<%struct.0> %p0, i32 %p1)
  %4 = load %view.i32, ptr %1
  %5 = getelementptr i32, ptr %4, i32 %3
  ret ptr<i32> %5

}

define i32 @ComputeLinearIndex(ptr<%struct.0> %p0, i32 %p1) {
entry:
  %0 = alloca i8, i32 1
  store i8 0, ptr %0
  %1 = addrspacecast ptr %0 to ptr<i8>
  br label %bb1

bb1:
  %2 = call i8 @get_Stride(ptr<%struct.0> %p0)
  store i8 %2, ptr %0
  %3 = call i32 @get_IntExtent(ptr<%struct.0> %p0)
  %4 = call i32 @ComputeElementIndexChecked(ptr<i8> %1, i32 %p1, i32 %3)
  ret i32 %4

}

define i32 @ComputeElementIndexChecked(ptr<i8> %p0, i32 %p1, i32 %p2) {
entry:
  br label %bb1

bb1:
  %0 = load i8, ptr %p0
  %1 = call i32 @ComputeElementIndexChecked(i8 %0, i32 %p1, i32 %p2)
  ret i32 %1

}

define i32 @ComputeElementIndexChecked(i8 %p0, i32 %p1, i32 %p2) {
entry:
  %0 = alloca i32, i32 1
  store i32 %p1, ptr %0
  %1 = alloca i32, i32 1
  store i32 %p2, ptr %1
  %2 = addrspacecast ptr %0 to ptr<i32>
  %3 = addrspacecast ptr %1 to ptr<i32>
  %4 = call ptr @ilgpu.string("X_index_out_of_bounds")
  br label %bb1

bb1:
  %5 = call i32 @get_X(ptr<i32> %2)
  %6 = call i32 @get_X(ptr<i32> %2)
  %7 = call i32 @get_X(ptr<i32> %3)
  %8 = call i32 @get_X(ptr<i32> %2)
  %9 = call i32 @get_X(ptr<i32> %3)
  %10 = icmp sge i32 %5, 0
  %11 = icmp slt i32 %6, %7
  %12 = and i1 %10, %11
  %13 = icmp eq i32 %8, 0
  %14 = icmp eq i32 %9, 0
  %15 = and i1 %13, %14
  %16 = or i1 %12, %15
  call void @ilgpu.debug.assert(i1 %16, ptr %4)
  %17 = load i32, ptr %2
  %18 = call i32 @ComputeElementIndex(i8 %p0, i32 %17)
  br label %bb2

bb2:
  ret i32 %18

}

define i32 @ComputeElementIndex(i8 %p0, i32 %p1) {
entry:
  %0 = alloca i8, i32 1
  store i8 %p0, ptr %0
  %1 = alloca i32, i32 1
  store i32 %p1, ptr %1
  %2 = addrspacecast ptr %1 to ptr<i32>
  br label %bb1

bb1:
  %3 = call i32 @get_X(ptr<i32> %2)
  ret i32 %3

}

define i32 @get_IntExtent(ptr<%struct.0> %p0) {
entry:
  %0 = alloca i64, i32 1
  store i64 0, ptr %0
  %1 = addrspacecast ptr %0 to ptr<i64>
  br label %bb1

bb1:
  %2 = call i64 @get_Extent(ptr<%struct.0> %p0)
  store i64 %2, ptr %0
  %3 = call i32 @ToIntIndex(ptr<i64> %1)
  ret i32 %3

}

define i32 @ToIntIndex(ptr<i64> %p0) {
entry:
  %0 = alloca i32, i32 1
  %1 = addrspacecast ptr %0 to ptr<i32>
  br label %bb1

bb1:
  %2 = call i64 @get_X(ptr<i64> %p0)
  call void @AssertIntIndexRange(i64 %2)
  %3 = call i64 @get_X(ptr<i64> %p0)
  store i32 0, ptr %1
  %4 = trunc i64 %3 to i32
  call void @.ctor(ptr<i32> %1, i32 %4)
  %5 = load i32, ptr %1
  br label %bb2

bb2:
  ret i32 %5

}

define void @.ctor(ptr<i32> %p0, i32 %p1) {
entry:
  br label %bb1

bb1:
  store i32 %p1, ptr %p0
  ret void

}

define void @AssertIntIndexRange(i64 %p0) {
entry:
  %0 = icmp sge i64 %p0, -2147483648
  %1 = icmp sle i64 %p0, 2147483647
  %2 = and i1 %0, %1
  %3 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  br label %bb1

bb1:
  call void @ilgpu.debug.assert(i1 %2, ptr %3)
  ret void

}

define i64 @get_X(ptr<i64> %p0) {
entry:
  br label %bb1

bb1:
  %0 = load i64, ptr %p0
  ret i64 %0

}

define i64 @get_Extent(ptr<%struct.0> %p0) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 1
  br label %bb1

bb1:
  %1 = load i64, ptr %0
  ret i64 %1

}

define i8 @get_Stride(ptr<%struct.0> %p0) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 2
  br label %bb1

bb1:
  %1 = load i8, ptr %0
  ret i8 %1

}

define %view.i32 @get_BaseView(ptr<%struct.0> %p0) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 0
  br label %bb1

bb1:
  %1 = load %view.i32, ptr %0
  ret %view.i32 %1

}

define void @.ctor(ptr<%struct.1> %p0) {
entry:
  br label %bb1

bb1:
  ret void

}

define i32 @get_X(ptr<i32> %p0) {
entry:
  br label %bb1

bb1:
  %0 = load i32, ptr %p0
  ret i32 %0

}

define void @.ctor(ptr<i32> %p0) {
entry:
  br label %bb1

bb1:
  ret void

}

