; module: AlignToKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }
%view.i64 = view i64
%struct.1 = type { %view.i64, i64, i8 }
%struct.2 = type { %view.i32, %view.i32 }

define void @AlignToKernel(i32 %p0, %struct.0 %p1, %struct.1 %p2) {
entry:
  %0 = alloca %struct.0, i32 1
  store %struct.0 %p1, ptr %0
  %1 = alloca %struct.1, i32 1
  store %struct.1 %p2, ptr %1
  %2 = alloca %view.i32, i32 1
  store %view.i32 null, ptr %2
  %3 = alloca %view.i32, i32 1
  store %view.i32 null, ptr %3
  %4 = alloca %view.i32, i32 1
  store %view.i32 null, ptr %4
  %5 = addrspacecast ptr %0 to ptr<%struct.0>
  %6 = addrspacecast ptr %4 to ptr<%view.i32>
  %7 = addrspacecast ptr %1 to ptr<%struct.1>
  %8 = addrspacecast ptr %2 to ptr<%view.i32>
  %9 = addrspacecast ptr %3 to ptr<%view.i32>
  %10 = addrspacecast ptr %3 to ptr<%view.i32>
  br label %bb1

bb1:
  %11 = call %view.i32 @get_BaseView(ptr<%struct.0> %5)
  store %view.i32 %11, ptr %4
  %12 = load %view.i32, ptr %6
  %13 = call %view.i32 @ilgpu.view.sub(%view.i32 %12, i64 1, i64 8)
  %14 = call %struct.2 @AlignTo(%view.i32 %13, i32 16)
  %15 = extractvalue %struct.2 %14, 0
  store %view.i32 %15, ptr %2
  %16 = extractvalue %struct.2 %14, 1
  store %view.i32 %16, ptr %3
  %17 = call i32 @op_Implicit(i32 2)
  %18 = call i32 @op_Multiply(i32 %p0, i32 %17)
  %19 = call ptr<i64> @get_Item(ptr<%struct.1> %7, i32 %18)
  %20 = load %view.i32, ptr %8
  %21 = call i64 @ilgpu.view.length(%view.i32 %20)
  store i64 %21, ptr %19
  %22 = call i32 @op_Implicit(i32 2)
  %23 = call i32 @op_Multiply(i32 %p0, i32 %22)
  %24 = call i32 @op_Implicit(i32 1)
  %25 = call i32 @op_Addition(i32 %23, i32 %24)
  %26 = call ptr<i64> @get_Item(ptr<%struct.1> %7, i32 %25)
  %27 = load %view.i32, ptr %9
  %28 = call i64 @ilgpu.view.length(%view.i32 %27)
  store i64 %28, ptr %26
  %29 = call i32 @op_Implicit(i32 0)
  %30 = call i1 @op_Equality(i32 %p0, i32 %29)
  %31 = xor i1 %30, -1
  br i1 %31, label %bb3, label %bb2

bb2:
  %32 = load %view.i32, ptr %10
  %33 = call i64 @ilgpu.view.length(%view.i32 %32)
  %34 = icmp sgt i64 %33, 0
  br label %bb4

bb3:
  br label %bb4

bb4:
  %35 = phi i1 [ %34, %bb2 ], [ false, %bb3 ]
  %36 = phi ptr<%view.i32> addrspace(local) [ %3, %bb2 ], [ %3, %bb3 ]
  %37 = xor i1 %35, -1
  %38 = addrspacecast ptr %36 to ptr<%view.i32>
  br i1 %37, label %bb6, label %bb5

bb5:
  %39 = load %view.i32, ptr %38
  %40 = getelementptr i32, ptr %39, i32 0
  store i32 1, ptr %40
  br label %bb6

bb6:
  ret void

}

define i1 @op_Equality(i32 %p0, i32 %p1) {
entry:
  %0 = alloca i32, i32 1
  store i32 %p0, ptr %0
  %1 = alloca i32, i32 1
  store i32 %p1, ptr %1
  %2 = addrspacecast ptr %0 to ptr<i32>
  %3 = addrspacecast ptr %1 to ptr<i32>
  br label %bb1

bb1:
  %4 = call i32 @get_X(ptr<i32> %2)
  %5 = call i32 @get_X(ptr<i32> %3)
  %6 = icmp eq i32 %4, %5
  ret i1 %6

}

define i32 @op_Addition(i32 %p0, i32 %p1) {
entry:
  %0 = alloca i32, i32 1
  store i32 %p0, ptr %0
  %1 = alloca i32, i32 1
  store i32 %p1, ptr %1
  %2 = alloca i32, i32 1
  %3 = addrspacecast ptr %0 to ptr<i32>
  %4 = addrspacecast ptr %1 to ptr<i32>
  %5 = addrspacecast ptr %2 to ptr<i32>
  br label %bb1

bb1:
  %6 = call i32 @get_X(ptr<i32> %3)
  %7 = call i32 @get_X(ptr<i32> %4)
  store i32 0, ptr %5
  %8 = add i32 %6, %7
  call void @.ctor(ptr<i32> %5, i32 %8)
  %9 = load i32, ptr %5
  ret i32 %9

}

define ptr<i64> @get_Item(ptr<%struct.1> %p0, i32 %p1) {
entry:
  %0 = alloca %view.i64, i32 1
  store %view.i64 null, ptr %0
  %1 = addrspacecast ptr %0 to ptr<%view.i64>
  br label %bb1

bb1:
  %2 = call %view.i64 @get_BaseView(ptr<%struct.1> %p0)
  store %view.i64 %2, ptr %0
  %3 = call i32 @ComputeLinearIndex(ptr<%struct.1> %p0, i32 %p1)
  %4 = load %view.i64, ptr %1
  %5 = getelementptr i64, ptr %4, i32 %3
  ret ptr<i64> %5

}

define i32 @ComputeLinearIndex(ptr<%struct.1> %p0, i32 %p1) {
entry:
  %0 = alloca i8, i32 1
  store i8 0, ptr %0
  %1 = addrspacecast ptr %0 to ptr<i8>
  br label %bb1

bb1:
  %2 = call i8 @get_Stride(ptr<%struct.1> %p0)
  store i8 %2, ptr %0
  %3 = call i32 @get_IntExtent(ptr<%struct.1> %p0)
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

define i32 @get_IntExtent(ptr<%struct.1> %p0) {
entry:
  %0 = alloca i64, i32 1
  store i64 0, ptr %0
  %1 = addrspacecast ptr %0 to ptr<i64>
  br label %bb1

bb1:
  %2 = call i64 @get_Extent(ptr<%struct.1> %p0)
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

define i64 @get_Extent(ptr<%struct.1> %p0) {
entry:
  %0 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 1
  br label %bb1

bb1:
  %1 = load i64, ptr %0
  ret i64 %1

}

define i8 @get_Stride(ptr<%struct.1> %p0) {
entry:
  %0 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 2
  br label %bb1

bb1:
  %1 = load i8, ptr %0
  ret i8 %1

}

define %view.i64 @get_BaseView(ptr<%struct.1> %p0) {
entry:
  %0 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 0
  br label %bb1

bb1:
  %1 = load %view.i64, ptr %0
  ret %view.i64 %1

}

define i32 @op_Multiply(i32 %p0, i32 %p1) {
entry:
  %0 = alloca i32, i32 1
  store i32 %p0, ptr %0
  %1 = alloca i32, i32 1
  store i32 %p1, ptr %1
  %2 = alloca i32, i32 1
  %3 = addrspacecast ptr %0 to ptr<i32>
  %4 = addrspacecast ptr %1 to ptr<i32>
  %5 = addrspacecast ptr %2 to ptr<i32>
  br label %bb1

bb1:
  %6 = call i32 @get_X(ptr<i32> %3)
  %7 = call i32 @get_X(ptr<i32> %4)
  store i32 0, ptr %5
  %8 = mul i32 %6, %7
  call void @.ctor(ptr<i32> %5, i32 %8)
  %9 = load i32, ptr %5
  ret i32 %9

}

define i32 @get_X(ptr<i32> %p0) {
entry:
  br label %bb1

bb1:
  %0 = load i32, ptr %p0
  ret i32 %0

}

define i32 @op_Implicit(i32 %p0) {
entry:
  %0 = alloca i32, i32 1
  %1 = addrspacecast ptr %0 to ptr<i32>
  br label %bb1

bb1:
  store i32 0, ptr %1
  call void @.ctor(ptr<i32> %1, i32 %p0)
  %2 = load i32, ptr %1
  ret i32 %2

}

define void @.ctor(ptr<i32> %p0, i32 %p1) {
entry:
  br label %bb1

bb1:
  store i32 %p1, ptr %p0
  ret void

}

define %struct.2 @AlignTo(%view.i32 %p0, i32 %p1) {
entry:
  %0 = alloca %view.i32, i32 1
  store %view.i32 %p0, ptr %0
  %1 = addrspacecast ptr %0 to ptr<%view.i32>
  %2 = sext i32 %p1 to i64
  %3 = sub i64 %2, 1
  br label %bb1

bb1:
  call void @VerifyAlignmentInBytes(i32 %p1)
  %4 = load %view.i32, ptr %1
  %5 = getelementptr i32, ptr %4, i64 0
  %6 = ptrtoint ptr %5 to i64
  %7 = and i64 %6, %3
  %8 = icmp eq i64 %7, 0
  %9 = sub i64 %2, %7
  %10 = select i1 %8, i64 0, i64 %9
  %11 = sdiv i64 %10, 4
  %12 = call i64 @ilgpu.view.length(%view.i32 %4)
  %13 = call i64 @llvm.smin.i64(i64 %11, i64 %12)
  %14 = call %view.i32 @ilgpu.view.sub(%view.i32 %4, i64 0, i64 %13)
  %15 = call i64 @ilgpu.view.length(%view.i32 %4)
  %16 = sub i64 %15, %13
  %17 = call %view.i32 @ilgpu.view.sub(%view.i32 %4, i64 %13, i64 %16)
  %18 = { %view.i32 %14, %view.i32 %17 }  ; %struct.2
  br label %bb2

bb2:
  ret %struct.2 %18

}

define void @VerifyAlignmentInBytes(i32 %p0) {
entry:
  %0 = icmp sgt i32 %p0, 0
  %1 = srem i32 %p0, 2
  %2 = icmp eq i32 %1, 0
  %3 = icmp eq i32 %p0, 1
  %4 = or i1 %2, %3
  %5 = and i1 %0, %4
  %6 = call ptr @ilgpu.string("Invalid_alignment_in_bytes")
  br label %bb1

bb1:
  call void @ilgpu.debug.assert(i1 %5, ptr %6)
  ret void

}

define %view.i32 @get_BaseView(ptr<%struct.0> %p0) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 0
  br label %bb1

bb1:
  %1 = load %view.i32, ptr %0
  ret %view.i32 %1

}

