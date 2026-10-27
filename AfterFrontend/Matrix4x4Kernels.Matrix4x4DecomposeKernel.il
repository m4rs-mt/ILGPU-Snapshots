; module: Matrix4x4DecomposeKernel  [intptr: i64]

%view.float = view float
%struct.0 = type { %view.float, i64, i8 }
%struct.1 = type { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }
%struct.2 = type { float, float, float }
%struct.3 = type { float, float, float, float }

define void @Matrix4x4DecomposeKernel(i32 %p0, %struct.0 %p1, %struct.1 %p2) {
entry:
  %0 = alloca %struct.0, i32 1
  store %struct.0 %p1, ptr %0
  %1 = alloca %struct.2, i32 1
  store %struct.2 null, ptr %1
  %2 = alloca %struct.3, i32 1
  store %struct.3 null, ptr %2
  %3 = alloca %struct.2, i32 1
  store %struct.2 null, ptr %3
  %4 = addrspacecast ptr %1 to ptr<%struct.2>
  %5 = addrspacecast ptr %2 to ptr<%struct.3>
  %6 = addrspacecast ptr %3 to ptr<%struct.2>
  %7 = addrspacecast ptr %0 to ptr<%struct.0>
  %8 = addrspacecast ptr %1 to ptr<%struct.2>
  %9 = addrspacecast ptr %2 to ptr<%struct.3>
  %10 = addrspacecast ptr %3 to ptr<%struct.2>
  %11 = addrspacecast ptr %0 to ptr<%struct.0>
  br label %bb1

bb1:
  %12 = call i1 @Decompose(%struct.1 %p2, ptr<%struct.2> %4, ptr<%struct.3> %5, ptr<%struct.2> %6)
  %13 = xor i1 %12, -1
  br i1 %13, label %bb3, label %bb2

bb2:
  %14 = call ptr<float> @get_Item(ptr<%struct.0> %7, i32 %p0)
  %15 = load %struct.2, ptr %8
  %16 = load %struct.2, ptr %8
  %17 = load %struct.2, ptr %8
  %18 = load %struct.3, ptr %9
  %19 = load %struct.3, ptr %9
  %20 = load %struct.3, ptr %9
  %21 = load %struct.3, ptr %9
  %22 = load %struct.2, ptr %10
  %23 = load %struct.2, ptr %10
  %24 = load %struct.2, ptr %10
  %25 = extractvalue %struct.2 %15, 0
  %26 = extractvalue %struct.2 %16, 1
  %27 = fadd float %25, %26
  %28 = extractvalue %struct.2 %17, 2
  %29 = fadd float %27, %28
  %30 = extractvalue %struct.3 %18, 0
  %31 = fadd float %29, %30
  %32 = extractvalue %struct.3 %19, 1
  %33 = fadd float %31, %32
  %34 = extractvalue %struct.3 %20, 2
  %35 = fadd float %33, %34
  %36 = extractvalue %struct.3 %21, 3
  %37 = fadd float %35, %36
  %38 = extractvalue %struct.2 %22, 0
  %39 = fadd float %37, %38
  %40 = extractvalue %struct.2 %23, 1
  %41 = fadd float %39, %40
  %42 = extractvalue %struct.2 %24, 2
  %43 = fadd float %41, %42
  store float %43, ptr %14
  br label %bb4

bb3:
  %44 = call ptr<float> @get_Item(ptr<%struct.0> %11, i32 %p0)
  store float -1.0, ptr %44
  br label %bb4

bb4:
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

define i1 @Decompose(%struct.1 %p0, ptr<%struct.2> %p1, ptr<%struct.3> %p2, ptr<%struct.2> %p3) {
entry:
  %0 = alloca %struct.2, i32 1
  store %struct.2 null, ptr %0
  %1 = alloca %struct.2, i32 1
  store %struct.2 null, ptr %1
  %2 = alloca %struct.2, i32 1
  store %struct.2 null, ptr %2
  %3 = alloca %struct.1, i32 1
  store %struct.1 null, ptr %3
  %4 = alloca %struct.2, i32 1
  %5 = alloca %struct.2, i32 1
  %6 = alloca %struct.2, i32 1
  %7 = alloca %struct.2, i32 1
  %8 = alloca %struct.2, i32 1
  %9 = alloca %struct.2, i32 1
  %10 = alloca %struct.2, i32 1
  %11 = getelementptr inbounds %struct.2, ptr %p3, i32 0, i32 0
  %12 = extractvalue %struct.1 %p0, 12
  %13 = getelementptr inbounds %struct.2, ptr %p3, i32 0, i32 1
  %14 = extractvalue %struct.1 %p0, 13
  %15 = getelementptr inbounds %struct.2, ptr %p3, i32 0, i32 2
  %16 = extractvalue %struct.1 %p0, 14
  %17 = addrspacecast ptr %0 to ptr<%struct.2>
  %18 = extractvalue %struct.1 %p0, 0
  %19 = extractvalue %struct.1 %p0, 1
  %20 = extractvalue %struct.1 %p0, 2
  %21 = addrspacecast ptr %1 to ptr<%struct.2>
  %22 = extractvalue %struct.1 %p0, 4
  %23 = extractvalue %struct.1 %p0, 5
  %24 = extractvalue %struct.1 %p0, 6
  %25 = addrspacecast ptr %2 to ptr<%struct.2>
  %26 = extractvalue %struct.1 %p0, 8
  %27 = extractvalue %struct.1 %p0, 9
  %28 = extractvalue %struct.1 %p0, 10
  %29 = addrspacecast ptr %2 to ptr<%struct.2>
  %30 = addrspacecast ptr %1 to ptr<%struct.2>
  %31 = addrspacecast ptr %0 to ptr<%struct.2>
  %32 = addrspacecast ptr %1 to ptr<%struct.2>
  %33 = addrspacecast ptr %2 to ptr<%struct.2>
  %34 = addrspacecast ptr %0 to ptr<%struct.2>
  %35 = addrspacecast ptr %0 to ptr<%struct.2>
  %36 = addrspacecast ptr %2 to ptr<%struct.2>
  %37 = addrspacecast ptr %2 to ptr<%struct.2>
  %38 = addrspacecast ptr %0 to ptr<%struct.2>
  %39 = addrspacecast ptr %1 to ptr<%struct.2>
  %40 = addrspacecast ptr %0 to ptr<%struct.2>
  %41 = addrspacecast ptr %2 to ptr<%struct.2>
  %42 = addrspacecast ptr %1 to ptr<%struct.2>
  %43 = addrspacecast ptr %1 to ptr<%struct.2>
  %44 = addrspacecast ptr %2 to ptr<%struct.2>
  %45 = addrspacecast ptr %4 to ptr<%struct.2>
  %46 = addrspacecast ptr %5 to ptr<%struct.2>
  %47 = addrspacecast ptr %6 to ptr<%struct.2>
  %48 = addrspacecast ptr %7 to ptr<%struct.2>
  %49 = addrspacecast ptr %8 to ptr<%struct.2>
  %50 = addrspacecast ptr %9 to ptr<%struct.2>
  %51 = addrspacecast ptr %10 to ptr<%struct.2>
  br label %bb1

bb1:
  store %struct.2 null, ptr %p1
  store %struct.3 null, ptr %p2
  store %struct.2 null, ptr %p3
  store float %12, ptr %11
  store float %14, ptr %13
  store float %16, ptr %15
  call void @.ctor(ptr<%struct.2> %17, float %18, float %19, float %20)
  call void @.ctor(ptr<%struct.2> %21, float %22, float %23, float %24)
  call void @.ctor(ptr<%struct.2> %25, float %26, float %27, float %28)
  %52 = call float @Length(ptr<%struct.2> %17)
  %53 = call float @Length(ptr<%struct.2> %21)
  %54 = call float @Length(ptr<%struct.2> %25)
  %55 = fcmp uge float %52, %53
  %56 = fcmp uge float %53, %54
  %57 = fcmp uge float %52, %54
  %58 = fcmp uge float %52, %54
  %59 = fcmp uge float %53, %54
  br i1 %55, label %bb9, label %bb2

bb2:
  br i1 %56, label %bb4, label %bb3

bb3:
  %60 = load %struct.2, ptr %29
  %61 = load %struct.2, ptr %30
  %62 = load %struct.2, ptr %31
  br label %bb8

bb4:
  %63 = load %struct.2, ptr %32
  br i1 %57, label %bb6, label %bb5

bb5:
  %64 = load %struct.2, ptr %33
  %65 = load %struct.2, ptr %34
  br label %bb7

bb6:
  %66 = load %struct.2, ptr %35
  %67 = load %struct.2, ptr %36
  br label %bb7

bb7:
  %68 = phi float [ %53, %bb5 ], [ %53, %bb6 ]
  %69 = phi i32 [ 1, %bb5 ], [ 1, %bb6 ]
  %70 = phi %struct.2 [ %63, %bb5 ], [ %63, %bb6 ]
  %71 = phi float [ %54, %bb5 ], [ %52, %bb6 ]
  %72 = phi %struct.2 [ %64, %bb5 ], [ %66, %bb6 ]
  %73 = phi float [ %52, %bb5 ], [ %54, %bb6 ]
  %74 = phi %struct.2 [ %65, %bb5 ], [ %67, %bb6 ]
  %75 = phi i32 [ 2, %bb5 ], [ 0, %bb6 ]
  %76 = phi ptr<%struct.2> [ %p1, %bb5 ], [ %p1, %bb6 ]
  %77 = phi float [ %52, %bb5 ], [ %52, %bb6 ]
  %78 = phi float [ %53, %bb5 ], [ %53, %bb6 ]
  %79 = phi float [ %54, %bb5 ], [ %54, %bb6 ]
  %80 = phi ptr<%struct.1> addrspace(local) [ %3, %bb5 ], [ %3, %bb6 ]
  %81 = phi ptr<%struct.3> [ %p2, %bb5 ], [ %p2, %bb6 ]
  br label %bb8

bb8:
  %82 = phi float [ %54, %bb3 ], [ %68, %bb7 ]
  %83 = phi i32 [ 2, %bb3 ], [ %69, %bb7 ]
  %84 = phi %struct.2 [ %60, %bb3 ], [ %70, %bb7 ]
  %85 = phi float [ %53, %bb3 ], [ %71, %bb7 ]
  %86 = phi %struct.2 [ %61, %bb3 ], [ %72, %bb7 ]
  %87 = phi float [ %52, %bb3 ], [ %73, %bb7 ]
  %88 = phi %struct.2 [ %62, %bb3 ], [ %74, %bb7 ]
  %89 = phi i32 [ 1, %bb3 ], [ %75, %bb7 ]
  %90 = phi ptr<%struct.2> [ %p1, %bb3 ], [ %76, %bb7 ]
  %91 = phi float [ %52, %bb3 ], [ %77, %bb7 ]
  %92 = phi float [ %53, %bb3 ], [ %78, %bb7 ]
  %93 = phi float [ %54, %bb3 ], [ %79, %bb7 ]
  %94 = phi ptr<%struct.1> addrspace(local) [ %3, %bb3 ], [ %80, %bb7 ]
  %95 = phi ptr<%struct.3> [ %p2, %bb3 ], [ %81, %bb7 ]
  br label %bb16

bb9:
  br i1 %58, label %bb11, label %bb10

bb10:
  %96 = load %struct.2, ptr %37
  %97 = load %struct.2, ptr %38
  %98 = load %struct.2, ptr %39
  br label %bb15

bb11:
  %99 = load %struct.2, ptr %40
  br i1 %59, label %bb13, label %bb12

bb12:
  %100 = load %struct.2, ptr %41
  %101 = load %struct.2, ptr %42
  br label %bb14

bb13:
  %102 = load %struct.2, ptr %43
  %103 = load %struct.2, ptr %44
  br label %bb14

bb14:
  %104 = phi float [ %52, %bb12 ], [ %52, %bb13 ]
  %105 = phi i32 [ 0, %bb12 ], [ 0, %bb13 ]
  %106 = phi %struct.2 [ %99, %bb12 ], [ %99, %bb13 ]
  %107 = phi float [ %54, %bb12 ], [ %53, %bb13 ]
  %108 = phi %struct.2 [ %100, %bb12 ], [ %102, %bb13 ]
  %109 = phi float [ %53, %bb12 ], [ %54, %bb13 ]
  %110 = phi %struct.2 [ %101, %bb12 ], [ %103, %bb13 ]
  %111 = phi i32 [ 2, %bb12 ], [ 1, %bb13 ]
  %112 = phi ptr<%struct.2> [ %p1, %bb12 ], [ %p1, %bb13 ]
  %113 = phi float [ %52, %bb12 ], [ %52, %bb13 ]
  %114 = phi float [ %53, %bb12 ], [ %53, %bb13 ]
  %115 = phi float [ %54, %bb12 ], [ %54, %bb13 ]
  %116 = phi ptr<%struct.1> addrspace(local) [ %3, %bb12 ], [ %3, %bb13 ]
  %117 = phi ptr<%struct.3> [ %p2, %bb12 ], [ %p2, %bb13 ]
  br label %bb15

bb15:
  %118 = phi float [ %54, %bb10 ], [ %104, %bb14 ]
  %119 = phi i32 [ 2, %bb10 ], [ %105, %bb14 ]
  %120 = phi %struct.2 [ %96, %bb10 ], [ %106, %bb14 ]
  %121 = phi float [ %52, %bb10 ], [ %107, %bb14 ]
  %122 = phi %struct.2 [ %97, %bb10 ], [ %108, %bb14 ]
  %123 = phi float [ %53, %bb10 ], [ %109, %bb14 ]
  %124 = phi %struct.2 [ %98, %bb10 ], [ %110, %bb14 ]
  %125 = phi i32 [ 0, %bb10 ], [ %111, %bb14 ]
  %126 = phi ptr<%struct.2> [ %p1, %bb10 ], [ %112, %bb14 ]
  %127 = phi float [ %52, %bb10 ], [ %113, %bb14 ]
  %128 = phi float [ %53, %bb10 ], [ %114, %bb14 ]
  %129 = phi float [ %54, %bb10 ], [ %115, %bb14 ]
  %130 = phi ptr<%struct.1> addrspace(local) [ %3, %bb10 ], [ %116, %bb14 ]
  %131 = phi ptr<%struct.3> [ %p2, %bb10 ], [ %117, %bb14 ]
  br label %bb16

bb16:
  %132 = phi float [ %82, %bb8 ], [ %118, %bb15 ]
  %133 = phi i32 [ %83, %bb8 ], [ %119, %bb15 ]
  %134 = phi %struct.2 [ %84, %bb8 ], [ %120, %bb15 ]
  %135 = phi float [ %85, %bb8 ], [ %121, %bb15 ]
  %136 = phi %struct.2 [ %86, %bb8 ], [ %122, %bb15 ]
  %137 = phi float [ %87, %bb8 ], [ %123, %bb15 ]
  %138 = phi %struct.2 [ %88, %bb8 ], [ %124, %bb15 ]
  %139 = phi i32 [ %89, %bb8 ], [ %125, %bb15 ]
  %140 = phi ptr<%struct.2> [ %90, %bb8 ], [ %126, %bb15 ]
  %141 = phi float [ %91, %bb8 ], [ %127, %bb15 ]
  %142 = phi float [ %92, %bb8 ], [ %128, %bb15 ]
  %143 = phi float [ %93, %bb8 ], [ %129, %bb15 ]
  %144 = phi ptr<%struct.1> addrspace(local) [ %94, %bb8 ], [ %130, %bb15 ]
  %145 = phi ptr<%struct.3> [ %95, %bb8 ], [ %131, %bb15 ]
  %146 = fcmp uge float %132, 9.99999975E-05
  %147 = icmp eq i32 %133, 0
  %148 = icmp eq i32 %133, 1
  br i1 %146, label %bb24, label %bb17

bb17:
  br i1 %147, label %bb22, label %bb18

bb18:
  br i1 %148, label %bb20, label %bb19

bb19:
  store %struct.2 null, ptr %45
  call void @.ctor(ptr<%struct.2> %45, float 0.0, float 0.0, float 1.0)
  %149 = load %struct.2, ptr %45
  br label %bb21

bb20:
  store %struct.2 null, ptr %46
  call void @.ctor(ptr<%struct.2> %46, float 0.0, float 1.0, float 0.0)
  %150 = load %struct.2, ptr %46
  br label %bb21

bb21:
  %151 = phi %struct.2 [ %149, %bb19 ], [ %150, %bb20 ]
  %152 = phi float [ %135, %bb19 ], [ %135, %bb20 ]
  %153 = phi %struct.2 [ %136, %bb19 ], [ %136, %bb20 ]
  %154 = phi float [ %137, %bb19 ], [ %137, %bb20 ]
  %155 = phi %struct.2 [ %138, %bb19 ], [ %138, %bb20 ]
  %156 = phi i32 [ %133, %bb19 ], [ %133, %bb20 ]
  %157 = phi i32 [ %139, %bb19 ], [ %139, %bb20 ]
  %158 = phi ptr<%struct.2> [ %140, %bb19 ], [ %140, %bb20 ]
  %159 = phi float [ %141, %bb19 ], [ %141, %bb20 ]
  %160 = phi float [ %142, %bb19 ], [ %142, %bb20 ]
  %161 = phi float [ %143, %bb19 ], [ %143, %bb20 ]
  %162 = phi ptr<%struct.1> addrspace(local) [ %144, %bb19 ], [ %144, %bb20 ]
  %163 = phi ptr<%struct.3> [ %145, %bb19 ], [ %145, %bb20 ]
  br label %bb23

bb22:
  store %struct.2 null, ptr %47
  call void @.ctor(ptr<%struct.2> %47, float 1.0, float 0.0, float 0.0)
  %164 = load %struct.2, ptr %47
  br label %bb23

bb23:
  %165 = phi %struct.2 [ %151, %bb21 ], [ %164, %bb22 ]
  %166 = phi float [ %152, %bb21 ], [ %135, %bb22 ]
  %167 = phi %struct.2 [ %153, %bb21 ], [ %136, %bb22 ]
  %168 = phi float [ %154, %bb21 ], [ %137, %bb22 ]
  %169 = phi %struct.2 [ %155, %bb21 ], [ %138, %bb22 ]
  %170 = phi i32 [ %156, %bb21 ], [ %133, %bb22 ]
  %171 = phi i32 [ %157, %bb21 ], [ %139, %bb22 ]
  %172 = phi ptr<%struct.2> [ %158, %bb21 ], [ %140, %bb22 ]
  %173 = phi float [ %159, %bb21 ], [ %141, %bb22 ]
  %174 = phi float [ %160, %bb21 ], [ %142, %bb22 ]
  %175 = phi float [ %161, %bb21 ], [ %143, %bb22 ]
  %176 = phi ptr<%struct.1> addrspace(local) [ %162, %bb21 ], [ %144, %bb22 ]
  %177 = phi ptr<%struct.3> [ %163, %bb21 ], [ %145, %bb22 ]
  br label %bb24

bb24:
  %178 = phi %struct.2 [ %134, %bb16 ], [ %165, %bb23 ]
  %179 = phi float [ %135, %bb16 ], [ %166, %bb23 ]
  %180 = phi %struct.2 [ %136, %bb16 ], [ %167, %bb23 ]
  %181 = phi float [ %137, %bb16 ], [ %168, %bb23 ]
  %182 = phi %struct.2 [ %138, %bb16 ], [ %169, %bb23 ]
  %183 = phi i32 [ %133, %bb16 ], [ %170, %bb23 ]
  %184 = phi i32 [ %139, %bb16 ], [ %171, %bb23 ]
  %185 = phi ptr<%struct.2> [ %140, %bb16 ], [ %172, %bb23 ]
  %186 = phi float [ %141, %bb16 ], [ %173, %bb23 ]
  %187 = phi float [ %142, %bb16 ], [ %174, %bb23 ]
  %188 = phi float [ %143, %bb16 ], [ %175, %bb23 ]
  %189 = phi ptr<%struct.1> addrspace(local) [ %144, %bb16 ], [ %176, %bb23 ]
  %190 = phi ptr<%struct.3> [ %145, %bb16 ], [ %177, %bb23 ]
  %191 = call %struct.2 @NormalizeRow(%struct.2 %178)
  %192 = fcmp uge float %179, 9.99999975E-05
  %193 = extractvalue %struct.2 %191, 0
  %194 = call float @llvm.fabs.float(float %193)
  %195 = extractvalue %struct.2 %191, 1
  %196 = call float @llvm.fabs.float(float %195)
  %197 = fcmp uge float %194, %196
  %198 = extractvalue %struct.2 %191, 2
  %199 = call float @llvm.fabs.float(float %198)
  %200 = fcmp olt float %196, %199
  %201 = fcmp olt float %194, %199
  %202 = fcmp olt float %194, %199
  %203 = fcmp olt float %196, %199
  br i1 %192, label %bb37, label %bb25

bb25:
  br i1 %197, label %bb31, label %bb26

bb26:
  br i1 %200, label %bb29, label %bb27

bb27:
  br i1 %201, label %bb29, label %bb28

bb28:
  store %struct.2 null, ptr %48
  call void @.ctor(ptr<%struct.2> %48, float 0.0, float 0.0, float 1.0)
  %204 = load %struct.2, ptr %48
  br label %bb30

bb29:
  %205 = phi %struct.2 [ %191, %bb26 ], [ %191, %bb27 ]
  %206 = phi float [ %181, %bb26 ], [ %181, %bb27 ]
  %207 = phi %struct.2 [ %182, %bb26 ], [ %182, %bb27 ]
  %208 = phi i32 [ %183, %bb26 ], [ %183, %bb27 ]
  %209 = phi i32 [ %184, %bb26 ], [ %184, %bb27 ]
  %210 = phi ptr<%struct.2> [ %185, %bb26 ], [ %185, %bb27 ]
  %211 = phi float [ %186, %bb26 ], [ %186, %bb27 ]
  %212 = phi float [ %187, %bb26 ], [ %187, %bb27 ]
  %213 = phi float [ %188, %bb26 ], [ %188, %bb27 ]
  %214 = phi ptr<%struct.1> addrspace(local) [ %189, %bb26 ], [ %189, %bb27 ]
  %215 = phi ptr<%struct.3> [ %190, %bb26 ], [ %190, %bb27 ]
  store %struct.2 null, ptr %49
  call void @.ctor(ptr<%struct.2> %49, float 1.0, float 0.0, float 0.0)
  %216 = load %struct.2, ptr %49
  br label %bb30

bb30:
  %217 = phi %struct.2 [ %204, %bb28 ], [ %216, %bb29 ]
  %218 = phi %struct.2 [ %191, %bb28 ], [ %205, %bb29 ]
  %219 = phi float [ %181, %bb28 ], [ %206, %bb29 ]
  %220 = phi %struct.2 [ %182, %bb28 ], [ %207, %bb29 ]
  %221 = phi i32 [ %183, %bb28 ], [ %208, %bb29 ]
  %222 = phi i32 [ %184, %bb28 ], [ %209, %bb29 ]
  %223 = phi ptr<%struct.2> [ %185, %bb28 ], [ %210, %bb29 ]
  %224 = phi float [ %186, %bb28 ], [ %211, %bb29 ]
  %225 = phi float [ %187, %bb28 ], [ %212, %bb29 ]
  %226 = phi float [ %188, %bb28 ], [ %213, %bb29 ]
  %227 = phi ptr<%struct.1> addrspace(local) [ %189, %bb28 ], [ %214, %bb29 ]
  %228 = phi ptr<%struct.3> [ %190, %bb28 ], [ %215, %bb29 ]
  br label %bb36

bb31:
  br i1 %202, label %bb34, label %bb32

bb32:
  br i1 %203, label %bb34, label %bb33

bb33:
  store %struct.2 null, ptr %50
  call void @.ctor(ptr<%struct.2> %50, float 0.0, float 0.0, float 1.0)
  %229 = load %struct.2, ptr %50
  br label %bb35

bb34:
  %230 = phi %struct.2 [ %191, %bb31 ], [ %191, %bb32 ]
  %231 = phi float [ %181, %bb31 ], [ %181, %bb32 ]
  %232 = phi %struct.2 [ %182, %bb31 ], [ %182, %bb32 ]
  %233 = phi i32 [ %183, %bb31 ], [ %183, %bb32 ]
  %234 = phi i32 [ %184, %bb31 ], [ %184, %bb32 ]
  %235 = phi ptr<%struct.2> [ %185, %bb31 ], [ %185, %bb32 ]
  %236 = phi float [ %186, %bb31 ], [ %186, %bb32 ]
  %237 = phi float [ %187, %bb31 ], [ %187, %bb32 ]
  %238 = phi float [ %188, %bb31 ], [ %188, %bb32 ]
  %239 = phi ptr<%struct.1> addrspace(local) [ %189, %bb31 ], [ %189, %bb32 ]
  %240 = phi ptr<%struct.3> [ %190, %bb31 ], [ %190, %bb32 ]
  store %struct.2 null, ptr %51
  call void @.ctor(ptr<%struct.2> %51, float 0.0, float 1.0, float 0.0)
  %241 = load %struct.2, ptr %51
  br label %bb35

bb35:
  %242 = phi %struct.2 [ %229, %bb33 ], [ %241, %bb34 ]
  %243 = phi %struct.2 [ %191, %bb33 ], [ %230, %bb34 ]
  %244 = phi float [ %181, %bb33 ], [ %231, %bb34 ]
  %245 = phi %struct.2 [ %182, %bb33 ], [ %232, %bb34 ]
  %246 = phi i32 [ %183, %bb33 ], [ %233, %bb34 ]
  %247 = phi i32 [ %184, %bb33 ], [ %234, %bb34 ]
  %248 = phi ptr<%struct.2> [ %185, %bb33 ], [ %235, %bb34 ]
  %249 = phi float [ %186, %bb33 ], [ %236, %bb34 ]
  %250 = phi float [ %187, %bb33 ], [ %237, %bb34 ]
  %251 = phi float [ %188, %bb33 ], [ %238, %bb34 ]
  %252 = phi ptr<%struct.1> addrspace(local) [ %189, %bb33 ], [ %239, %bb34 ]
  %253 = phi ptr<%struct.3> [ %190, %bb33 ], [ %240, %bb34 ]
  br label %bb36

bb36:
  %254 = phi %struct.2 [ %218, %bb30 ], [ %243, %bb35 ]
  %255 = phi %struct.2 [ %217, %bb30 ], [ %242, %bb35 ]
  %256 = phi float [ %219, %bb30 ], [ %244, %bb35 ]
  %257 = phi %struct.2 [ %220, %bb30 ], [ %245, %bb35 ]
  %258 = phi i32 [ %221, %bb30 ], [ %246, %bb35 ]
  %259 = phi i32 [ %222, %bb30 ], [ %247, %bb35 ]
  %260 = phi ptr<%struct.2> [ %223, %bb30 ], [ %248, %bb35 ]
  %261 = phi float [ %224, %bb30 ], [ %249, %bb35 ]
  %262 = phi float [ %225, %bb30 ], [ %250, %bb35 ]
  %263 = phi float [ %226, %bb30 ], [ %251, %bb35 ]
  %264 = phi ptr<%struct.1> addrspace(local) [ %227, %bb30 ], [ %252, %bb35 ]
  %265 = phi ptr<%struct.3> [ %228, %bb30 ], [ %253, %bb35 ]
  %266 = call %struct.2 @Cross(%struct.2 %254, %struct.2 %255)
  br label %bb37

bb37:
  %267 = phi %struct.2 [ %180, %bb24 ], [ %266, %bb36 ]
  %268 = phi float [ %181, %bb24 ], [ %256, %bb36 ]
  %269 = phi %struct.2 [ %191, %bb24 ], [ %254, %bb36 ]
  %270 = phi %struct.2 [ %182, %bb24 ], [ %257, %bb36 ]
  %271 = phi i32 [ %183, %bb24 ], [ %258, %bb36 ]
  %272 = phi i32 [ %184, %bb24 ], [ %259, %bb36 ]
  %273 = phi ptr<%struct.2> [ %185, %bb24 ], [ %260, %bb36 ]
  %274 = phi float [ %186, %bb24 ], [ %261, %bb36 ]
  %275 = phi float [ %187, %bb24 ], [ %262, %bb36 ]
  %276 = phi float [ %188, %bb24 ], [ %263, %bb36 ]
  %277 = phi ptr<%struct.1> addrspace(local) [ %189, %bb24 ], [ %264, %bb36 ]
  %278 = phi ptr<%struct.3> [ %190, %bb24 ], [ %265, %bb36 ]
  %279 = call %struct.2 @NormalizeRow(%struct.2 %267)
  %280 = fcmp uge float %268, 9.99999975E-05
  br i1 %280, label %bb39, label %bb38

bb38:
  %281 = call %struct.2 @Cross(%struct.2 %269, %struct.2 %279)
  br label %bb39

bb39:
  %282 = phi %struct.2 [ %270, %bb37 ], [ %281, %bb38 ]
  %283 = phi i32 [ %271, %bb37 ], [ %271, %bb38 ]
  %284 = phi i32 [ %272, %bb37 ], [ %272, %bb38 ]
  %285 = phi %struct.2 [ %279, %bb37 ], [ %279, %bb38 ]
  %286 = phi %struct.2 [ %269, %bb37 ], [ %269, %bb38 ]
  %287 = phi ptr<%struct.2> [ %273, %bb37 ], [ %273, %bb38 ]
  %288 = phi float [ %274, %bb37 ], [ %274, %bb38 ]
  %289 = phi float [ %275, %bb37 ], [ %275, %bb38 ]
  %290 = phi float [ %276, %bb37 ], [ %276, %bb38 ]
  %291 = phi ptr<%struct.1> addrspace(local) [ %277, %bb37 ], [ %277, %bb38 ]
  %292 = phi ptr<%struct.3> [ %278, %bb37 ], [ %278, %bb38 ]
  %293 = call %struct.2 @NormalizeRow(%struct.2 %282)
  %294 = icmp eq i32 %283, 0
  %295 = icmp eq i32 %284, 0
  br i1 %294, label %bb44, label %bb40

bb40:
  br i1 %295, label %bb42, label %bb41

bb41:
  br label %bb43

bb42:
  br label %bb43

bb43:
  %296 = phi %struct.2 [ %293, %bb41 ], [ %285, %bb42 ]
  %297 = phi i32 [ %283, %bb41 ], [ %283, %bb42 ]
  %298 = phi i32 [ %284, %bb41 ], [ %284, %bb42 ]
  %299 = phi %struct.2 [ %293, %bb41 ], [ %293, %bb42 ]
  %300 = phi %struct.2 [ %285, %bb41 ], [ %285, %bb42 ]
  %301 = phi %struct.2 [ %286, %bb41 ], [ %286, %bb42 ]
  %302 = phi ptr<%struct.2> [ %287, %bb41 ], [ %287, %bb42 ]
  %303 = phi float [ %288, %bb41 ], [ %288, %bb42 ]
  %304 = phi float [ %289, %bb41 ], [ %289, %bb42 ]
  %305 = phi float [ %290, %bb41 ], [ %290, %bb42 ]
  %306 = phi ptr<%struct.1> addrspace(local) [ %291, %bb41 ], [ %291, %bb42 ]
  %307 = phi ptr<%struct.3> [ %292, %bb41 ], [ %292, %bb42 ]
  br label %bb45

bb44:
  br label %bb45

bb45:
  %308 = phi %struct.2 [ %296, %bb43 ], [ %286, %bb44 ]
  %309 = phi i32 [ %297, %bb43 ], [ %283, %bb44 ]
  %310 = phi i32 [ %298, %bb43 ], [ %284, %bb44 ]
  %311 = phi %struct.2 [ %299, %bb43 ], [ %293, %bb44 ]
  %312 = phi %struct.2 [ %300, %bb43 ], [ %285, %bb44 ]
  %313 = phi %struct.2 [ %301, %bb43 ], [ %286, %bb44 ]
  %314 = phi ptr<%struct.2> [ %302, %bb43 ], [ %287, %bb44 ]
  %315 = phi float [ %303, %bb43 ], [ %288, %bb44 ]
  %316 = phi float [ %304, %bb43 ], [ %289, %bb44 ]
  %317 = phi float [ %305, %bb43 ], [ %290, %bb44 ]
  %318 = phi ptr<%struct.1> addrspace(local) [ %306, %bb43 ], [ %291, %bb44 ]
  %319 = phi ptr<%struct.3> [ %307, %bb43 ], [ %292, %bb44 ]
  %320 = icmp eq i32 %309, 1
  %321 = icmp eq i32 %310, 1
  br i1 %320, label %bb50, label %bb46

bb46:
  br i1 %321, label %bb48, label %bb47

bb47:
  br label %bb49

bb48:
  br label %bb49

bb49:
  %322 = phi %struct.2 [ %311, %bb47 ], [ %312, %bb48 ]
  %323 = phi i32 [ %309, %bb47 ], [ %309, %bb48 ]
  %324 = phi i32 [ %310, %bb47 ], [ %310, %bb48 ]
  %325 = phi %struct.2 [ %311, %bb47 ], [ %311, %bb48 ]
  %326 = phi %struct.2 [ %312, %bb47 ], [ %312, %bb48 ]
  %327 = phi %struct.2 [ %313, %bb47 ], [ %313, %bb48 ]
  %328 = phi %struct.2 [ %308, %bb47 ], [ %308, %bb48 ]
  %329 = phi ptr<%struct.2> [ %314, %bb47 ], [ %314, %bb48 ]
  %330 = phi float [ %315, %bb47 ], [ %315, %bb48 ]
  %331 = phi float [ %316, %bb47 ], [ %316, %bb48 ]
  %332 = phi float [ %317, %bb47 ], [ %317, %bb48 ]
  %333 = phi ptr<%struct.1> addrspace(local) [ %318, %bb47 ], [ %318, %bb48 ]
  %334 = phi ptr<%struct.3> [ %319, %bb47 ], [ %319, %bb48 ]
  br label %bb51

bb50:
  br label %bb51

bb51:
  %335 = phi %struct.2 [ %322, %bb49 ], [ %313, %bb50 ]
  %336 = phi i32 [ %323, %bb49 ], [ %309, %bb50 ]
  %337 = phi i32 [ %324, %bb49 ], [ %310, %bb50 ]
  %338 = phi %struct.2 [ %325, %bb49 ], [ %311, %bb50 ]
  %339 = phi %struct.2 [ %326, %bb49 ], [ %312, %bb50 ]
  %340 = phi %struct.2 [ %327, %bb49 ], [ %313, %bb50 ]
  %341 = phi %struct.2 [ %328, %bb49 ], [ %308, %bb50 ]
  %342 = phi ptr<%struct.2> [ %329, %bb49 ], [ %314, %bb50 ]
  %343 = phi float [ %330, %bb49 ], [ %315, %bb50 ]
  %344 = phi float [ %331, %bb49 ], [ %316, %bb50 ]
  %345 = phi float [ %332, %bb49 ], [ %317, %bb50 ]
  %346 = phi ptr<%struct.1> addrspace(local) [ %333, %bb49 ], [ %318, %bb50 ]
  %347 = phi ptr<%struct.3> [ %334, %bb49 ], [ %319, %bb50 ]
  %348 = icmp eq i32 %336, 2
  %349 = icmp eq i32 %337, 2
  br i1 %348, label %bb56, label %bb52

bb52:
  br i1 %349, label %bb54, label %bb53

bb53:
  br label %bb55

bb54:
  br label %bb55

bb55:
  %350 = phi %struct.2 [ %338, %bb53 ], [ %339, %bb54 ]
  %351 = phi %struct.2 [ %341, %bb53 ], [ %341, %bb54 ]
  %352 = phi %struct.2 [ %335, %bb53 ], [ %335, %bb54 ]
  %353 = phi i32 [ %336, %bb53 ], [ %336, %bb54 ]
  %354 = phi ptr<%struct.2> [ %342, %bb53 ], [ %342, %bb54 ]
  %355 = phi float [ %343, %bb53 ], [ %343, %bb54 ]
  %356 = phi float [ %344, %bb53 ], [ %344, %bb54 ]
  %357 = phi float [ %345, %bb53 ], [ %345, %bb54 ]
  %358 = phi ptr<%struct.1> addrspace(local) [ %346, %bb53 ], [ %346, %bb54 ]
  %359 = phi ptr<%struct.3> [ %347, %bb53 ], [ %347, %bb54 ]
  br label %bb57

bb56:
  br label %bb57

bb57:
  %360 = phi %struct.2 [ %350, %bb55 ], [ %340, %bb56 ]
  %361 = phi %struct.2 [ %351, %bb55 ], [ %341, %bb56 ]
  %362 = phi %struct.2 [ %352, %bb55 ], [ %335, %bb56 ]
  %363 = phi i32 [ %353, %bb55 ], [ %336, %bb56 ]
  %364 = phi ptr<%struct.2> [ %354, %bb55 ], [ %342, %bb56 ]
  %365 = phi float [ %355, %bb55 ], [ %343, %bb56 ]
  %366 = phi float [ %356, %bb55 ], [ %344, %bb56 ]
  %367 = phi float [ %357, %bb55 ], [ %345, %bb56 ]
  %368 = phi ptr<%struct.1> addrspace(local) [ %358, %bb55 ], [ %346, %bb56 ]
  %369 = phi ptr<%struct.3> [ %359, %bb55 ], [ %347, %bb56 ]
  %370 = call %struct.2 @Cross(%struct.2 %362, %struct.2 %360)
  %371 = call float @Dot(%struct.2 %361, %struct.2 %370)
  %372 = fcmp olt float %371, 0.0
  br i1 %372, label %bb59, label %bb58

bb58:
  br label %bb60

bb59:
  br label %bb60

bb60:
  %373 = phi float [ 1.0, %bb58 ], [ -1.0, %bb59 ]
  %374 = phi float [ %371, %bb58 ], [ %371, %bb59 ]
  %375 = phi i32 [ %363, %bb58 ], [ %363, %bb59 ]
  %376 = phi ptr<%struct.2> [ %364, %bb58 ], [ %364, %bb59 ]
  %377 = phi float [ %365, %bb58 ], [ %365, %bb59 ]
  %378 = phi float [ %366, %bb58 ], [ %366, %bb59 ]
  %379 = phi float [ %367, %bb58 ], [ %367, %bb59 ]
  %380 = phi ptr<%struct.1> addrspace(local) [ %368, %bb58 ], [ %368, %bb59 ]
  %381 = phi %struct.2 [ %361, %bb58 ], [ %361, %bb59 ]
  %382 = phi %struct.2 [ %362, %bb58 ], [ %362, %bb59 ]
  %383 = phi %struct.2 [ %360, %bb58 ], [ %360, %bb59 ]
  %384 = phi ptr<%struct.3> [ %369, %bb58 ], [ %369, %bb59 ]
  %385 = icmp eq i32 %375, 0
  %386 = fmul float %374, %373
  br i1 %385, label %bb62, label %bb61

bb61:
  br label %bb63

bb62:
  br label %bb63

bb63:
  %387 = phi float [ 1.0, %bb61 ], [ %373, %bb62 ]
  %388 = phi i32 [ %375, %bb61 ], [ %375, %bb62 ]
  %389 = phi float [ %373, %bb61 ], [ %373, %bb62 ]
  %390 = phi ptr<%struct.2> [ %376, %bb61 ], [ %376, %bb62 ]
  %391 = phi float [ %377, %bb61 ], [ %377, %bb62 ]
  %392 = phi float [ %378, %bb61 ], [ %378, %bb62 ]
  %393 = phi float [ %379, %bb61 ], [ %379, %bb62 ]
  %394 = phi float [ %386, %bb61 ], [ %386, %bb62 ]
  %395 = phi ptr<%struct.1> addrspace(local) [ %380, %bb61 ], [ %380, %bb62 ]
  %396 = phi %struct.2 [ %381, %bb61 ], [ %381, %bb62 ]
  %397 = phi %struct.2 [ %382, %bb61 ], [ %382, %bb62 ]
  %398 = phi %struct.2 [ %383, %bb61 ], [ %383, %bb62 ]
  %399 = phi ptr<%struct.3> [ %384, %bb61 ], [ %384, %bb62 ]
  %400 = icmp eq i32 %388, 1
  br i1 %400, label %bb65, label %bb64

bb64:
  br label %bb66

bb65:
  br label %bb66

bb66:
  %401 = phi float [ 1.0, %bb64 ], [ %389, %bb65 ]
  %402 = phi i32 [ %388, %bb64 ], [ %388, %bb65 ]
  %403 = phi float [ %389, %bb64 ], [ %389, %bb65 ]
  %404 = phi ptr<%struct.2> [ %390, %bb64 ], [ %390, %bb65 ]
  %405 = phi float [ %391, %bb64 ], [ %391, %bb65 ]
  %406 = phi float [ %387, %bb64 ], [ %387, %bb65 ]
  %407 = phi float [ %392, %bb64 ], [ %392, %bb65 ]
  %408 = phi float [ %393, %bb64 ], [ %393, %bb65 ]
  %409 = phi float [ %394, %bb64 ], [ %394, %bb65 ]
  %410 = phi ptr<%struct.1> addrspace(local) [ %395, %bb64 ], [ %395, %bb65 ]
  %411 = phi %struct.2 [ %396, %bb64 ], [ %396, %bb65 ]
  %412 = phi %struct.2 [ %397, %bb64 ], [ %397, %bb65 ]
  %413 = phi %struct.2 [ %398, %bb64 ], [ %398, %bb65 ]
  %414 = phi ptr<%struct.3> [ %399, %bb64 ], [ %399, %bb65 ]
  %415 = icmp eq i32 %402, 2
  br i1 %415, label %bb68, label %bb67

bb67:
  br label %bb69

bb68:
  br label %bb69

bb69:
  %416 = phi float [ 1.0, %bb67 ], [ %403, %bb68 ]
  %417 = phi ptr<%struct.2> [ %404, %bb67 ], [ %404, %bb68 ]
  %418 = phi float [ %405, %bb67 ], [ %405, %bb68 ]
  %419 = phi float [ %406, %bb67 ], [ %406, %bb68 ]
  %420 = phi float [ %407, %bb67 ], [ %407, %bb68 ]
  %421 = phi float [ %401, %bb67 ], [ %401, %bb68 ]
  %422 = phi float [ %408, %bb67 ], [ %408, %bb68 ]
  %423 = phi float [ %409, %bb67 ], [ %409, %bb68 ]
  %424 = phi ptr<%struct.1> addrspace(local) [ %410, %bb67 ], [ %410, %bb68 ]
  %425 = phi %struct.2 [ %411, %bb67 ], [ %411, %bb68 ]
  %426 = phi %struct.2 [ %412, %bb67 ], [ %412, %bb68 ]
  %427 = phi %struct.2 [ %413, %bb67 ], [ %413, %bb68 ]
  %428 = phi ptr<%struct.3> [ %414, %bb67 ], [ %414, %bb68 ]
  %429 = getelementptr inbounds %struct.2, ptr %417, i32 0, i32 0
  %430 = fmul float %418, %419
  store float %430, ptr %429
  %431 = getelementptr inbounds %struct.2, ptr %417, i32 0, i32 1
  %432 = fmul float %420, %421
  store float %432, ptr %431
  %433 = getelementptr inbounds %struct.2, ptr %417, i32 0, i32 2
  %434 = fmul float %422, %416
  store float %434, ptr %433
  %435 = addrspacecast ptr %424 to ptr<%struct.1>
  store %struct.1 null, ptr %435
  %436 = getelementptr inbounds %struct.1, ptr %424, i32 0, i32 0
  %437 = addrspacecast ptr %436 to ptr<float>
  %438 = extractvalue %struct.2 %425, 0
  %439 = fmul float %438, %419
  store float %439, ptr %437
  %440 = getelementptr inbounds %struct.1, ptr %424, i32 0, i32 1
  %441 = addrspacecast ptr %440 to ptr<float>
  %442 = extractvalue %struct.2 %425, 1
  %443 = fmul float %442, %419
  store float %443, ptr %441
  %444 = getelementptr inbounds %struct.1, ptr %424, i32 0, i32 2
  %445 = addrspacecast ptr %444 to ptr<float>
  %446 = extractvalue %struct.2 %425, 2
  %447 = fmul float %446, %419
  store float %447, ptr %445
  %448 = getelementptr inbounds %struct.1, ptr %424, i32 0, i32 4
  %449 = addrspacecast ptr %448 to ptr<float>
  %450 = extractvalue %struct.2 %426, 0
  %451 = fmul float %450, %421
  store float %451, ptr %449
  %452 = getelementptr inbounds %struct.1, ptr %424, i32 0, i32 5
  %453 = addrspacecast ptr %452 to ptr<float>
  %454 = extractvalue %struct.2 %426, 1
  %455 = fmul float %454, %421
  store float %455, ptr %453
  %456 = getelementptr inbounds %struct.1, ptr %424, i32 0, i32 6
  %457 = addrspacecast ptr %456 to ptr<float>
  %458 = extractvalue %struct.2 %426, 2
  %459 = fmul float %458, %421
  store float %459, ptr %457
  %460 = getelementptr inbounds %struct.1, ptr %424, i32 0, i32 8
  %461 = addrspacecast ptr %460 to ptr<float>
  %462 = extractvalue %struct.2 %427, 0
  %463 = fmul float %462, %416
  store float %463, ptr %461
  %464 = getelementptr inbounds %struct.1, ptr %424, i32 0, i32 9
  %465 = addrspacecast ptr %464 to ptr<float>
  %466 = extractvalue %struct.2 %427, 1
  %467 = fmul float %466, %416
  store float %467, ptr %465
  %468 = getelementptr inbounds %struct.1, ptr %424, i32 0, i32 10
  %469 = addrspacecast ptr %468 to ptr<float>
  %470 = extractvalue %struct.2 %427, 2
  %471 = fmul float %470, %416
  store float %471, ptr %469
  %472 = getelementptr inbounds %struct.1, ptr %424, i32 0, i32 15
  %473 = addrspacecast ptr %472 to ptr<float>
  store float 1.0, ptr %473
  %474 = fsub float %423, 1.0
  %475 = fsub float %423, 1.0
  %476 = fmul float %474, %475
  %477 = fcmp ule float %476, 9.99999975E-05
  %478 = addrspacecast ptr %424 to ptr<%struct.1>
  br i1 %477, label %bb71, label %bb70

bb70:
  %479 = call %struct.3 @get_Identity()
  store %struct.3 %479, ptr %428
  br label %bb72

bb71:
  %480 = load %struct.1, ptr %478
  %481 = call %struct.3 @CreateFromRotationMatrix(%struct.1 %480)
  store %struct.3 %481, ptr %428
  br label %bb72

bb72:
  %482 = phi i1 [ false, %bb70 ], [ true, %bb71 ]
  ret i1 %482

}

define %struct.3 @CreateFromRotationMatrix(%struct.1 %p0) {
entry:
  %0 = alloca %struct.3, i32 1
  store %struct.3 null, ptr %0
  %1 = addrspacecast ptr %0 to ptr<%struct.3>
  %2 = extractvalue %struct.1 %p0, 0
  %3 = extractvalue %struct.1 %p0, 5
  %4 = fadd float %2, %3
  %5 = extractvalue %struct.1 %p0, 10
  %6 = fadd float %4, %5
  %7 = fcmp ule float %6, 0.0
  %8 = getelementptr inbounds %struct.3, ptr %0, i32 0, i32 3
  %9 = addrspacecast ptr %8 to ptr<float>
  %10 = fadd float %6, 1.0
  %11 = call float @llvm.sqrt.float(float %10)
  %12 = fmul float %11, 0.5
  %13 = getelementptr inbounds %struct.3, ptr %0, i32 0, i32 0
  %14 = addrspacecast ptr %13 to ptr<float>
  %15 = extractvalue %struct.1 %p0, 6
  %16 = extractvalue %struct.1 %p0, 9
  %17 = fsub float %15, %16
  %18 = fdiv float 0.5, %11
  %19 = fmul float %17, %18
  %20 = getelementptr inbounds %struct.3, ptr %0, i32 0, i32 1
  %21 = addrspacecast ptr %20 to ptr<float>
  %22 = extractvalue %struct.1 %p0, 8
  %23 = extractvalue %struct.1 %p0, 2
  %24 = fsub float %22, %23
  %25 = fmul float %24, %18
  %26 = getelementptr inbounds %struct.3, ptr %0, i32 0, i32 2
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
  store %struct.3 null, ptr %1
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
  %40 = phi ptr<%struct.3> addrspace(local) [ %0, %bb4 ], [ %0, %bb5 ]
  %41 = xor i1 %38, -1
  %42 = getelementptr inbounds %struct.3, ptr %40, i32 0, i32 0
  %43 = addrspacecast ptr %42 to ptr<float>
  %44 = extractvalue %struct.1 %39, 0
  %45 = fadd float %44, 1.0
  %46 = extractvalue %struct.1 %39, 5
  %47 = fsub float %45, %46
  %48 = extractvalue %struct.1 %39, 10
  %49 = fsub float %47, %48
  %50 = call float @llvm.sqrt.float(float %49)
  %51 = fmul float %50, 0.5
  %52 = getelementptr inbounds %struct.3, ptr %40, i32 0, i32 1
  %53 = addrspacecast ptr %52 to ptr<float>
  %54 = extractvalue %struct.1 %39, 1
  %55 = extractvalue %struct.1 %39, 4
  %56 = fadd float %54, %55
  %57 = fdiv float 0.5, %50
  %58 = fmul float %56, %57
  %59 = getelementptr inbounds %struct.3, ptr %40, i32 0, i32 2
  %60 = addrspacecast ptr %59 to ptr<float>
  %61 = extractvalue %struct.1 %39, 2
  %62 = extractvalue %struct.1 %39, 8
  %63 = fadd float %61, %62
  %64 = fmul float %63, %57
  %65 = getelementptr inbounds %struct.3, ptr %40, i32 0, i32 3
  %66 = addrspacecast ptr %65 to ptr<float>
  %67 = extractvalue %struct.1 %39, 6
  %68 = extractvalue %struct.1 %39, 9
  %69 = fsub float %67, %68
  %70 = fmul float %69, %57
  %71 = extractvalue %struct.1 %39, 5
  %72 = extractvalue %struct.1 %39, 10
  %73 = fcmp ule float %71, %72
  %74 = getelementptr inbounds %struct.3, ptr %40, i32 0, i32 0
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
  %88 = getelementptr inbounds %struct.3, ptr %40, i32 0, i32 1
  %89 = addrspacecast ptr %88 to ptr<float>
  %90 = fmul float %85, 0.5
  %91 = getelementptr inbounds %struct.3, ptr %40, i32 0, i32 2
  %92 = addrspacecast ptr %91 to ptr<float>
  %93 = extractvalue %struct.1 %39, 9
  %94 = extractvalue %struct.1 %39, 6
  %95 = fadd float %93, %94
  %96 = fmul float %95, %86
  %97 = getelementptr inbounds %struct.3, ptr %40, i32 0, i32 3
  %98 = addrspacecast ptr %97 to ptr<float>
  %99 = extractvalue %struct.1 %39, 8
  %100 = extractvalue %struct.1 %39, 2
  %101 = fsub float %99, %100
  %102 = fmul float %101, %86
  %103 = getelementptr inbounds %struct.3, ptr %40, i32 0, i32 0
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
  %117 = getelementptr inbounds %struct.3, ptr %40, i32 0, i32 1
  %118 = addrspacecast ptr %117 to ptr<float>
  %119 = extractvalue %struct.1 %39, 9
  %120 = extractvalue %struct.1 %39, 6
  %121 = fadd float %119, %120
  %122 = fmul float %121, %115
  %123 = getelementptr inbounds %struct.3, ptr %40, i32 0, i32 2
  %124 = addrspacecast ptr %123 to ptr<float>
  %125 = fmul float %114, 0.5
  %126 = getelementptr inbounds %struct.3, ptr %40, i32 0, i32 3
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
  %132 = phi ptr<%struct.3> addrspace(local) [ %0, %bb2 ], [ %40, %bb7 ], [ %40, %bb9 ], [ %40, %bb10 ]
  %133 = addrspacecast ptr %132 to ptr<%struct.3>
  %134 = load %struct.3, ptr %133
  br label %bb12

bb12:
  ret %struct.3 %134

}

define %struct.3 @get_Identity() {
entry:
  %0 = alloca %struct.3, i32 1
  store %struct.3 null, ptr %0
  %1 = addrspacecast ptr %0 to ptr<%struct.3>
  %2 = getelementptr inbounds %struct.3, ptr %0, i32 0, i32 3
  %3 = addrspacecast ptr %2 to ptr<float>
  br label %bb1

bb1:
  store %struct.3 null, ptr %1
  store float 1.0, ptr %3
  %4 = load %struct.3, ptr %1
  br label %bb2

bb2:
  ret %struct.3 %4

}

define float @Dot(%struct.2 %p0, %struct.2 %p1) {
entry:
  %0 = extractvalue %struct.2 %p0, 0
  %1 = extractvalue %struct.2 %p1, 0
  %2 = fmul float %0, %1
  %3 = extractvalue %struct.2 %p0, 1
  %4 = extractvalue %struct.2 %p1, 1
  %5 = fmul float %3, %4
  %6 = fadd float %2, %5
  %7 = extractvalue %struct.2 %p0, 2
  %8 = extractvalue %struct.2 %p1, 2
  %9 = fmul float %7, %8
  %10 = fadd float %6, %9
  br label %bb1

bb1:
  ret float %10

}

define %struct.2 @Cross(%struct.2 %p0, %struct.2 %p1) {
entry:
  %0 = alloca %struct.2, i32 1
  store %struct.2 null, ptr %0
  %1 = addrspacecast ptr %0 to ptr<%struct.2>
  %2 = getelementptr inbounds %struct.2, ptr %0, i32 0, i32 0
  %3 = addrspacecast ptr %2 to ptr<float>
  %4 = extractvalue %struct.2 %p0, 1
  %5 = extractvalue %struct.2 %p1, 2
  %6 = fmul float %4, %5
  %7 = extractvalue %struct.2 %p0, 2
  %8 = extractvalue %struct.2 %p1, 1
  %9 = fmul float %7, %8
  %10 = fsub float %6, %9
  %11 = getelementptr inbounds %struct.2, ptr %0, i32 0, i32 1
  %12 = addrspacecast ptr %11 to ptr<float>
  %13 = extractvalue %struct.2 %p0, 2
  %14 = extractvalue %struct.2 %p1, 0
  %15 = fmul float %13, %14
  %16 = extractvalue %struct.2 %p0, 0
  %17 = extractvalue %struct.2 %p1, 2
  %18 = fmul float %16, %17
  %19 = fsub float %15, %18
  %20 = getelementptr inbounds %struct.2, ptr %0, i32 0, i32 2
  %21 = addrspacecast ptr %20 to ptr<float>
  %22 = extractvalue %struct.2 %p0, 0
  %23 = extractvalue %struct.2 %p1, 1
  %24 = fmul float %22, %23
  %25 = extractvalue %struct.2 %p0, 1
  %26 = extractvalue %struct.2 %p1, 0
  %27 = fmul float %25, %26
  %28 = fsub float %24, %27
  br label %bb1

bb1:
  store %struct.2 null, ptr %1
  store float %10, ptr %3
  store float %19, ptr %12
  store float %28, ptr %21
  %29 = load %struct.2, ptr %1
  br label %bb2

bb2:
  ret %struct.2 %29

}

define %struct.2 @NormalizeRow(%struct.2 %p0) {
entry:
  %0 = alloca %struct.2, i32 1
  %1 = addrspacecast ptr %0 to ptr<%struct.2>
  %2 = extractvalue %struct.2 %p0, 0
  %3 = extractvalue %struct.2 %p0, 0
  %4 = extractvalue %struct.2 %p0, 0
  %5 = fmul float %3, %4
  %6 = extractvalue %struct.2 %p0, 1
  %7 = extractvalue %struct.2 %p0, 1
  %8 = fmul float %6, %7
  %9 = fadd float %5, %8
  %10 = extractvalue %struct.2 %p0, 2
  %11 = extractvalue %struct.2 %p0, 2
  %12 = fmul float %10, %11
  %13 = fadd float %9, %12
  %14 = call float @llvm.sqrt.float(float %13)
  %15 = fdiv float %2, %14
  %16 = extractvalue %struct.2 %p0, 1
  %17 = fdiv float %16, %14
  %18 = extractvalue %struct.2 %p0, 2
  %19 = fdiv float %18, %14
  br label %bb1

bb1:
  store %struct.2 null, ptr %1
  call void @.ctor(ptr<%struct.2> %1, float %15, float %17, float %19)
  %20 = load %struct.2, ptr %1
  br label %bb2

bb2:
  ret %struct.2 %20

}

define float @Length(ptr<%struct.2> %p0) {
entry:
  %0 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 0
  %1 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 0
  %2 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 1
  %3 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 1
  %4 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 2
  %5 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 2
  br label %bb1

bb1:
  %6 = load float, ptr %0
  %7 = load float, ptr %1
  %8 = load float, ptr %2
  %9 = load float, ptr %3
  %10 = load float, ptr %4
  %11 = load float, ptr %5
  %12 = fmul float %6, %7
  %13 = fmul float %8, %9
  %14 = fadd float %12, %13
  %15 = fmul float %10, %11
  %16 = fadd float %14, %15
  %17 = call float @llvm.sqrt.float(float %16)
  ret float %17

}

define void @.ctor(ptr<%struct.2> %p0, float %p1, float %p2, float %p3) {
entry:
  %0 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 0
  %1 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 1
  %2 = getelementptr inbounds %struct.2, ptr %p0, i32 0, i32 2
  br label %bb1

bb1:
  store float %p1, ptr %0
  store float %p2, ptr %1
  store float %p3, ptr %2
  ret void

}

