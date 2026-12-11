; module: Vector4ClampKernel  [intptr: i64]

%view.float = view float
%struct.0 = type { %view.float, i64, i8 }
%struct.1 = type { float, float, float, float }

define void @Vector4ClampKernel(i32 %p0, %struct.0 %p1, %struct.1 %p2, %struct.1 %p3, %struct.1 %p4) {
entry:
  %0 = alloca %struct.0, i32 1
  store %struct.0 %p1, ptr %0
  %1 = addrspacecast ptr %0 to ptr<%struct.0>
  br label %bb1

bb1:
  %2 = call %struct.1 @Clamp(%struct.1 %p2, %struct.1 %p3, %struct.1 %p4)
  %3 = call ptr<float> @get_Item(ptr<%struct.0> %1, i32 %p0)
  %4 = extractvalue %struct.1 %2, 0
  %5 = extractvalue %struct.1 %2, 1
  %6 = fadd float %4, %5
  %7 = extractvalue %struct.1 %2, 2
  %8 = fadd float %6, %7
  %9 = extractvalue %struct.1 %2, 3
  %10 = fadd float %8, %9
  store float %10, ptr %3
  ret void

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

define %struct.1 @Clamp(%struct.1 %p0, %struct.1 %p1, %struct.1 %p2) {
entry:
  br label %bb1

bb1:
  %0 = call %struct.1 @Max(%struct.1 %p0, %struct.1 %p1)
  %1 = call %struct.1 @Min(%struct.1 %0, %struct.1 %p2)
  ret %struct.1 %1

}

define %struct.1 @Min(%struct.1 %p0, %struct.1 %p1) {
entry:
  %0 = alloca %struct.1, i32 1
  store %struct.1 null, ptr %0
  %1 = addrspacecast ptr %0 to ptr<%struct.1>
  %2 = extractvalue %struct.1 %p0, 0
  %3 = extractvalue %struct.1 %p1, 0
  %4 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 0
  %5 = addrspacecast ptr %4 to ptr<float>
  %6 = extractvalue %struct.1 %p0, 1
  %7 = extractvalue %struct.1 %p1, 1
  %8 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 1
  %9 = addrspacecast ptr %8 to ptr<float>
  %10 = extractvalue %struct.1 %p0, 2
  %11 = extractvalue %struct.1 %p1, 2
  %12 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 2
  %13 = addrspacecast ptr %12 to ptr<float>
  %14 = extractvalue %struct.1 %p0, 3
  %15 = extractvalue %struct.1 %p1, 3
  %16 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 3
  %17 = addrspacecast ptr %16 to ptr<float>
  br label %bb1

bb1:
  store %struct.1 null, ptr %1
  %18 = call float @Min(float %2, float %3)
  store float %18, ptr %5
  %19 = call float @Min(float %6, float %7)
  store float %19, ptr %9
  %20 = call float @Min(float %10, float %11)
  store float %20, ptr %13
  %21 = call float @Min(float %14, float %15)
  store float %21, ptr %17
  %22 = load %struct.1, ptr %1
  br label %bb2

bb2:
  ret %struct.1 %22

}

define float @Min(float %p0, float %p1) {
entry:
  %0 = fcmp olt float %p0, %p1
  %1 = fcmp uno float %p0, %p0
  %2 = or i1 %0, %1
  %3 = fcmp oeq float %p0, %p1
  br label %bb1

bb1:
  %4 = call i1 @IsNegative(float %p0)
  %5 = and i1 %3, %4
  %6 = or i1 %2, %5
  br i1 %6, label %bb3, label %bb2

bb2:
  br label %bb4

bb3:
  br label %bb4

bb4:
  %7 = phi float [ %p1, %bb2 ], [ %p0, %bb3 ]
  br label %bb5

bb5:
  ret float %7

}

define %struct.1 @Max(%struct.1 %p0, %struct.1 %p1) {
entry:
  %0 = alloca %struct.1, i32 1
  store %struct.1 null, ptr %0
  %1 = addrspacecast ptr %0 to ptr<%struct.1>
  %2 = extractvalue %struct.1 %p0, 0
  %3 = extractvalue %struct.1 %p1, 0
  %4 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 0
  %5 = addrspacecast ptr %4 to ptr<float>
  %6 = extractvalue %struct.1 %p0, 1
  %7 = extractvalue %struct.1 %p1, 1
  %8 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 1
  %9 = addrspacecast ptr %8 to ptr<float>
  %10 = extractvalue %struct.1 %p0, 2
  %11 = extractvalue %struct.1 %p1, 2
  %12 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 2
  %13 = addrspacecast ptr %12 to ptr<float>
  %14 = extractvalue %struct.1 %p0, 3
  %15 = extractvalue %struct.1 %p1, 3
  %16 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 3
  %17 = addrspacecast ptr %16 to ptr<float>
  br label %bb1

bb1:
  store %struct.1 null, ptr %1
  %18 = call float @Max(float %2, float %3)
  store float %18, ptr %5
  %19 = call float @Max(float %6, float %7)
  store float %19, ptr %9
  %20 = call float @Max(float %10, float %11)
  store float %20, ptr %13
  %21 = call float @Max(float %14, float %15)
  store float %21, ptr %17
  %22 = load %struct.1, ptr %1
  br label %bb2

bb2:
  ret %struct.1 %22

}

define float @Max(float %p0, float %p1) {
entry:
  %0 = fcmp ogt float %p0, %p1
  %1 = fcmp uno float %p0, %p0
  %2 = or i1 %0, %1
  %3 = fcmp oeq float %p0, %p1
  br label %bb1

bb1:
  %4 = call i1 @IsNegative(float %p1)
  %5 = and i1 %3, %4
  %6 = or i1 %2, %5
  br i1 %6, label %bb3, label %bb2

bb2:
  br label %bb4

bb3:
  br label %bb4

bb4:
  %7 = phi float [ %p1, %bb2 ], [ %p0, %bb3 ]
  br label %bb5

bb5:
  ret float %7

}

define i1 @IsNegative(float %p0) {
entry:
  %0 = bitcast float %p0 to i32
  %1 = and i32 %0, -2147483648
  %2 = icmp ugt i32 %1, 0
  br label %bb1

bb1:
  ret i1 %2

}

