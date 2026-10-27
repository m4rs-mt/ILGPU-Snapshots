; module: QuaternionCreateFromRotationMatrixKernel  [intptr: i64]

%view.float = view float
%struct.0 = type { %view.float, i64, i8 }
%struct.1 = type { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }
%struct.2 = type { float, float, float, float }

define void @QuaternionCreateFromRotationMatrixKernel(i32 %p0, %struct.0 %p1, %struct.1 %p2) {
entry:
  %0 = alloca %struct.0, i32 1
  store %struct.0 %p1, ptr %0
  %1 = alloca %struct.2, i32 1
  store %struct.2 null, ptr %1
  %2 = addrspacecast ptr %0 to ptr<%struct.0>
  %3 = addrspacecast ptr %1 to ptr<%struct.2>
  br label %bb1

bb1:
  %4 = call ptr<float> @get_Item(ptr<%struct.0> %2, i32 %p0)
  %5 = call %struct.2 @CreateFromRotationMatrix(%struct.1 %p2)
  store %struct.2 %5, ptr %1
  %6 = call float @Sum(ptr<%struct.2> %3)
  store float %6, ptr %4
  ret void

}

define float @Sum(ptr<%struct.2> %p0) {
entry:
  %0 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 0
  %1 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 1
  %2 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 2
  %3 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 3
  br label %bb1

bb1:
  %4 = load float, ptr %0
  %5 = load float, ptr %1
  %6 = load float, ptr %2
  %7 = load float, ptr %3
  %8 = fadd float %4, %5
  %9 = fadd float %8, %6
  %10 = fadd float %9, %7
  ret float %10

}

define %struct.2 @CreateFromRotationMatrix(%struct.1 %p0) {
entry:
  %0 = alloca %struct.2, i32 1
  store %struct.2 null, ptr %0
  %1 = addrspacecast ptr %0 to ptr<%struct.2>
  %2 = extractvalue %struct.1 %p0, 0
  %3 = extractvalue %struct.1 %p0, 5
  %4 = fadd float %2, %3
  %5 = extractvalue %struct.1 %p0, 10
  %6 = fadd float %4, %5
  %7 = fcmp ule float %6, 0.0
  %8 = getelementptr inbounds %struct.2, ptr %0, i32 0, i32 3
  %9 = addrspacecast ptr %8 to ptr<float>
  %10 = fadd float %6, 1.0
  %11 = call float @llvm.sqrt.float(float %10)
  %12 = fmul float %11, 0.5
  %13 = getelementptr inbounds %struct.2, ptr %0, i32 0, i32 0
  %14 = addrspacecast ptr %13 to ptr<float>
  %15 = extractvalue %struct.1 %p0, 6
  %16 = extractvalue %struct.1 %p0, 9
  %17 = fsub float %15, %16
  %18 = fdiv float 0.5, %11
  %19 = fmul float %17, %18
  %20 = getelementptr inbounds %struct.2, ptr %0, i32 0, i32 1
  %21 = addrspacecast ptr %20 to ptr<float>
  %22 = extractvalue %struct.1 %p0, 8
  %23 = extractvalue %struct.1 %p0, 2
  %24 = fsub float %22, %23
  %25 = fmul float %24, %18
  %26 = getelementptr inbounds %struct.2, ptr %0, i32 0, i32 2
  %27 = addrspacecast ptr %26 to ptr<float>
  %28 = extractvalue %struct.1 %p0, 1
  %29 = extractvalue %struct.1 %p0, 4
  %30 = fsub float %28, %29
  %31 = fmul float %30, %18
  %32 = extractvalue %struct.1 %p0, 0
  %33 = extractvalue %struct.1 %p0, 5
  %34 = fcmp ult float %32, %33
  %35 = extractvalue %struct.1 %p0, 0
  %36 = extractvalue %struct.1 %p0, 10
  %37 = fcmp oge float %35, %36
  br label %bb1

bb1:
  store %struct.2 null, ptr %1
  br i1 %7, label %bb3, label %bb2

bb2:
  store float %12, ptr %9
  store float %19, ptr %14
  store float %25, ptr %21
  store float %31, ptr %27
  br label %bb11

bb3:
  br i1 %34, label %bb5, label %bb4

bb4:
  br label %bb6

bb5:
  br label %bb6

bb6:
  %38 = phi i1 [ %37, %bb4 ], [ false, %bb5 ]
  %39 = phi %struct.1 [ %p0, %bb4 ], [ %p0, %bb5 ]
  %40 = phi ptr<%struct.2> addrspace(local) [ %0, %bb4 ], [ %0, %bb5 ]
  %41 = xor i1 %38, -1
  %42 = getelementptr inbounds %struct.2, ptr %40, i32 0, i32 0
  %43 = addrspacecast ptr %42 to ptr<float>
  %44 = extractvalue %struct.1 %39, 0
  %45 = fadd float %44, 1.0
  %46 = extractvalue %struct.1 %39, 5
  %47 = fsub float %45, %46
  %48 = extractvalue %struct.1 %39, 10
  %49 = fsub float %47, %48
  %50 = call float @llvm.sqrt.float(float %49)
  %51 = fmul float %50, 0.5
  %52 = getelementptr inbounds %struct.2, ptr %40, i32 0, i32 1
  %53 = addrspacecast ptr %52 to ptr<float>
  %54 = extractvalue %struct.1 %39, 1
  %55 = extractvalue %struct.1 %39, 4
  %56 = fadd float %54, %55
  %57 = fdiv float 0.5, %50
  %58 = fmul float %56, %57
  %59 = getelementptr inbounds %struct.2, ptr %40, i32 0, i32 2
  %60 = addrspacecast ptr %59 to ptr<float>
  %61 = extractvalue %struct.1 %39, 2
  %62 = extractvalue %struct.1 %39, 8
  %63 = fadd float %61, %62
  %64 = fmul float %63, %57
  %65 = getelementptr inbounds %struct.2, ptr %40, i32 0, i32 3
  %66 = addrspacecast ptr %65 to ptr<float>
  %67 = extractvalue %struct.1 %39, 6
  %68 = extractvalue %struct.1 %39, 9
  %69 = fsub float %67, %68
  %70 = fmul float %69, %57
  %71 = extractvalue %struct.1 %39, 5
  %72 = extractvalue %struct.1 %39, 10
  %73 = fcmp ule float %71, %72
  %74 = getelementptr inbounds %struct.2, ptr %40, i32 0, i32 0
  %75 = addrspacecast ptr %74 to ptr<float>
  %76 = extractvalue %struct.1 %39, 4
  %77 = extractvalue %struct.1 %39, 1
  %78 = fadd float %76, %77
  %79 = extractvalue %struct.1 %39, 5
  %80 = fadd float %79, 1.0
  %81 = extractvalue %struct.1 %39, 0
  %82 = fsub float %80, %81
  %83 = extractvalue %struct.1 %39, 10
  %84 = fsub float %82, %83
  %85 = call float @llvm.sqrt.float(float %84)
  %86 = fdiv float 0.5, %85
  %87 = fmul float %78, %86
  %88 = getelementptr inbounds %struct.2, ptr %40, i32 0, i32 1
  %89 = addrspacecast ptr %88 to ptr<float>
  %90 = fmul float %85, 0.5
  %91 = getelementptr inbounds %struct.2, ptr %40, i32 0, i32 2
  %92 = addrspacecast ptr %91 to ptr<float>
  %93 = extractvalue %struct.1 %39, 9
  %94 = extractvalue %struct.1 %39, 6
  %95 = fadd float %93, %94
  %96 = fmul float %95, %86
  %97 = getelementptr inbounds %struct.2, ptr %40, i32 0, i32 3
  %98 = addrspacecast ptr %97 to ptr<float>
  %99 = extractvalue %struct.1 %39, 8
  %100 = extractvalue %struct.1 %39, 2
  %101 = fsub float %99, %100
  %102 = fmul float %101, %86
  %103 = getelementptr inbounds %struct.2, ptr %40, i32 0, i32 0
  %104 = addrspacecast ptr %103 to ptr<float>
  %105 = extractvalue %struct.1 %39, 8
  %106 = extractvalue %struct.1 %39, 2
  %107 = fadd float %105, %106
  %108 = extractvalue %struct.1 %39, 10
  %109 = fadd float %108, 1.0
  %110 = extractvalue %struct.1 %39, 0
  %111 = fsub float %109, %110
  %112 = extractvalue %struct.1 %39, 5
  %113 = fsub float %111, %112
  %114 = call float @llvm.sqrt.float(float %113)
  %115 = fdiv float 0.5, %114
  %116 = fmul float %107, %115
  %117 = getelementptr inbounds %struct.2, ptr %40, i32 0, i32 1
  %118 = addrspacecast ptr %117 to ptr<float>
  %119 = extractvalue %struct.1 %39, 9
  %120 = extractvalue %struct.1 %39, 6
  %121 = fadd float %119, %120
  %122 = fmul float %121, %115
  %123 = getelementptr inbounds %struct.2, ptr %40, i32 0, i32 2
  %124 = addrspacecast ptr %123 to ptr<float>
  %125 = fmul float %114, 0.5
  %126 = getelementptr inbounds %struct.2, ptr %40, i32 0, i32 3
  %127 = addrspacecast ptr %126 to ptr<float>
  %128 = extractvalue %struct.1 %39, 1
  %129 = extractvalue %struct.1 %39, 4
  %130 = fsub float %128, %129
  %131 = fmul float %130, %115
  br i1 %41, label %bb8, label %bb7

bb7:
  store float %51, ptr %43
  store float %58, ptr %53
  store float %64, ptr %60
  store float %70, ptr %66
  br label %bb11

bb8:
  br i1 %73, label %bb10, label %bb9

bb9:
  store float %87, ptr %75
  store float %90, ptr %89
  store float %96, ptr %92
  store float %102, ptr %98
  br label %bb11

bb10:
  store float %116, ptr %104
  store float %122, ptr %118
  store float %125, ptr %124
  store float %131, ptr %127
  br label %bb11

bb11:
  %132 = phi ptr<%struct.2> addrspace(local) [ %0, %bb2 ], [ %40, %bb7 ], [ %40, %bb9 ], [ %40, %bb10 ]
  %133 = addrspacecast ptr %132 to ptr<%struct.2>
  %134 = load %struct.2, ptr %133
  br label %bb12

bb12:
  ret %struct.2 %134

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

