; module: Matrix3x2CreateRotationKernel  [intptr: i64]

%view.float = view float
%struct.0 = type { %view.float, i64, i8 }
%struct.1 = type { float, float, float, float, float, float }

define void @Matrix3x2CreateRotationKernel(i32 %p0, %struct.0 %p1, float %p2) {
entry:
  %0 = alloca %struct.0, i32 1
  store %struct.0 %p1, ptr %0
  %1 = alloca %struct.1, i32 1
  store %struct.1 null, ptr %1
  %2 = addrspacecast ptr %0 to ptr<%struct.0>
  %3 = addrspacecast ptr %1 to ptr<%struct.1>
  br label %bb1

bb1:
  %4 = call %struct.1 @CreateRotation(float %p2)
  store %struct.1 %4, ptr %1
  %5 = call ptr<float> @get_Item(ptr<%struct.0> %2, i32 %p0)
  %6 = call float @Sum(ptr<%struct.1> %3)
  store float %6, ptr %5
  ret void

}

define float @Sum(ptr<%struct.1> %p0) {
entry:
  %0 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 0
  %1 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 1
  %2 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 2
  %3 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 3
  %4 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 4
  %5 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 5
  br label %bb1

bb1:
  %6 = load float, ptr %0
  %7 = load float, ptr %1
  %8 = load float, ptr %2
  %9 = load float, ptr %3
  %10 = load float, ptr %4
  %11 = load float, ptr %5
  %12 = fadd float %6, %7
  %13 = fadd float %12, %8
  %14 = fadd float %13, %9
  %15 = fadd float %14, %10
  %16 = fadd float %15, %11
  ret float %16

}

define ptr<float> @get_Item(ptr<%struct.0> %p0, i32 %p1) {
entry:
  %0 = alloca %view.float, i32 1
  store %view.float null, ptr %0
  %1 = addrspacecast ptr %0 to ptr<%view.float>
  br label %bb1

bb1:
  %2 = call %view.float @get_BaseView(ptr<%struct.0> %p0)
  store %view.float %2, ptr %0
  %3 = call i32 @ComputeLinearIndex(ptr<%struct.0> %p0, i32 %p1)
  %4 = load %view.float, ptr %1
  %5 = getelementptr float, ptr %4, i32 %3
  ret ptr<float> %5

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

define i32 @get_X(ptr<i32> %p0) {
entry:
  br label %bb1

bb1:
  %0 = load i32, ptr %p0
  ret i32 %0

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

define %view.float @get_BaseView(ptr<%struct.0> %p0) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 0
  br label %bb1

bb1:
  %1 = load %view.float, ptr %0
  ret %view.float %1

}

define %struct.1 @CreateRotation(float %p0) {
entry:
  %0 = alloca %struct.1, i32 1
  store %struct.1 null, ptr %0
  %1 = call float @ilgpu.ieee_rem.float(float %p0, float 6.28318548)
  %2 = fcmp ule float %1, -1.74532943E-05
  %3 = fcmp olt float %1, 1.74532943E-05
  br label %bb1

bb1:
  br i1 %2, label %bb3, label %bb2

bb2:
  br label %bb4

bb3:
  br label %bb4

bb4:
  %4 = phi i1 [ %3, %bb2 ], [ false, %bb3 ]
  %5 = phi float [ %1, %bb2 ], [ %1, %bb3 ]
  %6 = phi ptr<%struct.1> addrspace(local) [ %0, %bb2 ], [ %0, %bb3 ]
  %7 = xor i1 %4, -1
  %8 = fcmp ule float %5, 1.57077897
  %9 = fcmp olt float %5, 1.57081378
  br i1 %7, label %bb6, label %bb5

bb5:
  br label %bb22

bb6:
  br i1 %8, label %bb8, label %bb7

bb7:
  br label %bb9

bb8:
  br label %bb9

bb9:
  %10 = phi i1 [ %9, %bb7 ], [ false, %bb8 ]
  %11 = phi float [ %5, %bb7 ], [ %5, %bb8 ]
  %12 = phi ptr<%struct.1> addrspace(local) [ %6, %bb7 ], [ %6, %bb8 ]
  %13 = xor i1 %10, -1
  %14 = fcmp olt float %11, -3.14157534
  %15 = fcmp ogt float %11, 3.14157534
  br i1 %13, label %bb11, label %bb10

bb10:
  br label %bb22

bb11:
  br i1 %14, label %bb13, label %bb12

bb12:
  br label %bb14

bb13:
  br label %bb14

bb14:
  %16 = phi i1 [ %15, %bb12 ], [ true, %bb13 ]
  %17 = phi float [ %11, %bb12 ], [ %11, %bb13 ]
  %18 = phi ptr<%struct.1> addrspace(local) [ %12, %bb12 ], [ %12, %bb13 ]
  %19 = xor i1 %16, -1
  %20 = fcmp ule float %17, -1.57081378
  %21 = fcmp olt float %17, -1.57077897
  br i1 %19, label %bb16, label %bb15

bb15:
  br label %bb22

bb16:
  br i1 %20, label %bb18, label %bb17

bb17:
  br label %bb19

bb18:
  br label %bb19

bb19:
  %22 = phi i1 [ %21, %bb17 ], [ false, %bb18 ]
  %23 = phi float [ %17, %bb17 ], [ %17, %bb18 ]
  %24 = phi ptr<%struct.1> addrspace(local) [ %18, %bb17 ], [ %18, %bb18 ]
  %25 = xor i1 %22, -1
  %26 = call float @llvm.cos.float(float %23)
  %27 = call float @llvm.sin.float(float %23)
  br i1 %25, label %bb21, label %bb20

bb20:
  br label %bb22

bb21:
  br label %bb22

bb22:
  %28 = phi ptr<%struct.1> addrspace(local) [ %6, %bb5 ], [ %12, %bb10 ], [ %18, %bb15 ], [ %24, %bb20 ], [ %24, %bb21 ]
  %29 = phi float [ 1.0, %bb5 ], [ 0.0, %bb10 ], [ -1.0, %bb15 ], [ 0.0, %bb20 ], [ %26, %bb21 ]
  %30 = phi float [ 0.0, %bb5 ], [ 1.0, %bb10 ], [ 0.0, %bb15 ], [ -1.0, %bb20 ], [ %27, %bb21 ]
  %31 = addrspacecast ptr %28 to ptr<%struct.1>
  store %struct.1 null, ptr %31
  %32 = getelementptr inbounds %struct.1, ptr %28, i32 0, i32 0
  %33 = addrspacecast ptr %32 to ptr<float>
  store float %29, ptr %33
  %34 = getelementptr inbounds %struct.1, ptr %28, i32 0, i32 1
  %35 = addrspacecast ptr %34 to ptr<float>
  store float %30, ptr %35
  %36 = getelementptr inbounds %struct.1, ptr %28, i32 0, i32 2
  %37 = addrspacecast ptr %36 to ptr<float>
  %38 = fneg float %30
  store float %38, ptr %37
  %39 = getelementptr inbounds %struct.1, ptr %28, i32 0, i32 3
  %40 = addrspacecast ptr %39 to ptr<float>
  store float %29, ptr %40
  %41 = load %struct.1, ptr %31
  br label %bb23

bb23:
  ret %struct.1 %41

}

