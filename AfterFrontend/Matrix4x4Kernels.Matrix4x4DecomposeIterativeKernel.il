; module: Matrix4x4DecomposeIterativeKernel  [intptr: i64]

%view.float = view float
%struct.0 = type { %view.float, i64, i8 }
%struct.1 = type { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }
%struct.2 = type { float, float, float }
%struct.3 = type { float, float, float, float }

define void @Matrix4x4DecomposeIterativeKernel(i32 %p0, %struct.0 %p1, %struct.1 %p2) {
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
  %12 = call i1 @TryDecomposeIterative(%struct.1 %p2, ptr<%struct.2> %4, ptr<%struct.3> %5, ptr<%struct.2> %6, float 9.99999997E-07, i32 16)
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

define i1 @TryDecomposeIterative(%struct.1 %p0, ptr<%struct.2> %p1, ptr<%struct.3> %p2, ptr<%struct.2> %p3, float %p4, i32 %p5) {
entry:
  %0 = alloca %struct.1, i32 1
  store %struct.1 null, ptr %0
  %1 = getelementptr inbounds %struct.2, ptr %p3, i32 0, i32 0
  %2 = extractvalue %struct.1 %p0, 12
  %3 = getelementptr inbounds %struct.2, ptr %p3, i32 0, i32 1
  %4 = extractvalue %struct.1 %p0, 13
  %5 = getelementptr inbounds %struct.2, ptr %p3, i32 0, i32 2
  %6 = extractvalue %struct.1 %p0, 14
  %7 = addrspacecast ptr %0 to ptr<%struct.1>
  %8 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 0
  %9 = addrspacecast ptr %8 to ptr<float>
  %10 = extractvalue %struct.1 %p0, 0
  %11 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 1
  %12 = addrspacecast ptr %11 to ptr<float>
  %13 = extractvalue %struct.1 %p0, 1
  %14 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 2
  %15 = addrspacecast ptr %14 to ptr<float>
  %16 = extractvalue %struct.1 %p0, 2
  %17 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 4
  %18 = addrspacecast ptr %17 to ptr<float>
  %19 = extractvalue %struct.1 %p0, 4
  %20 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 5
  %21 = addrspacecast ptr %20 to ptr<float>
  %22 = extractvalue %struct.1 %p0, 5
  %23 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 6
  %24 = addrspacecast ptr %23 to ptr<float>
  %25 = extractvalue %struct.1 %p0, 6
  %26 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 8
  %27 = addrspacecast ptr %26 to ptr<float>
  %28 = extractvalue %struct.1 %p0, 8
  %29 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 9
  %30 = addrspacecast ptr %29 to ptr<float>
  %31 = extractvalue %struct.1 %p0, 9
  %32 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 10
  %33 = addrspacecast ptr %32 to ptr<float>
  %34 = extractvalue %struct.1 %p0, 10
  %35 = getelementptr inbounds %struct.1, ptr %0, i32 0, i32 15
  %36 = addrspacecast ptr %35 to ptr<float>
  br label %bb1

bb1:
  store %struct.2 null, ptr %p1
  store %struct.3 null, ptr %p2
  store %struct.2 null, ptr %p3
  store float %2, ptr %1
  store float %4, ptr %3
  store float %6, ptr %5
  store %struct.1 null, ptr %7
  store float %10, ptr %9
  store float %13, ptr %12
  store float %16, ptr %15
  store float %19, ptr %18
  store float %22, ptr %21
  store float %25, ptr %24
  store float %28, ptr %27
  store float %31, ptr %30
  store float %34, ptr %33
  store float 1.0, ptr %36
  br label %bb2

bb2:
  %37 = phi i32 [ 0, %bb1 ], [ %44, %bb11 ]
  %38 = phi i32 [ %p5, %bb1 ], [ %38, %bb11 ]
  %39 = phi ptr<%struct.1> addrspace(local) [ %0, %bb1 ], [ %39, %bb11 ]
  %40 = phi float [ %p4, %bb1 ], [ %40, %bb11 ]
  %41 = phi %struct.1 [ %p0, %bb1 ], [ %41, %bb11 ]
  %42 = phi ptr<%struct.2> [ %p1, %bb1 ], [ %42, %bb11 ]
  %43 = phi ptr<%struct.3> [ %p2, %bb1 ], [ %43, %bb11 ]
  %44 = add i32 %37, 1
  %45 = icmp slt i32 %37, %38
  %46 = addrspacecast ptr %39 to ptr<%struct.1>
  %47 = addrspacecast ptr %39 to ptr<%struct.1>
  %48 = getelementptr inbounds %struct.1, ptr %39, i32 0, i32 0
  %49 = addrspacecast ptr %48 to ptr<float>
  %50 = getelementptr inbounds %struct.1, ptr %39, i32 0, i32 1
  %51 = addrspacecast ptr %50 to ptr<float>
  %52 = getelementptr inbounds %struct.1, ptr %39, i32 0, i32 2
  %53 = addrspacecast ptr %52 to ptr<float>
  %54 = getelementptr inbounds %struct.1, ptr %39, i32 0, i32 4
  %55 = addrspacecast ptr %54 to ptr<float>
  %56 = getelementptr inbounds %struct.1, ptr %39, i32 0, i32 5
  %57 = addrspacecast ptr %56 to ptr<float>
  %58 = getelementptr inbounds %struct.1, ptr %39, i32 0, i32 6
  %59 = addrspacecast ptr %58 to ptr<float>
  %60 = getelementptr inbounds %struct.1, ptr %39, i32 0, i32 8
  %61 = addrspacecast ptr %60 to ptr<float>
  %62 = getelementptr inbounds %struct.1, ptr %39, i32 0, i32 9
  %63 = addrspacecast ptr %62 to ptr<float>
  %64 = getelementptr inbounds %struct.1, ptr %39, i32 0, i32 10
  %65 = addrspacecast ptr %64 to ptr<float>
  br i1 %45, label %bb3, label %bb7

bb3:
  %66 = load %struct.1, ptr %46
  %67 = load %struct.1, ptr %46
  %68 = load %struct.1, ptr %46
  %69 = load %struct.1, ptr %46
  %70 = load %struct.1, ptr %46
  %71 = load %struct.1, ptr %46
  %72 = load %struct.1, ptr %46
  %73 = load %struct.1, ptr %46
  %74 = load %struct.1, ptr %46
  %75 = load %struct.1, ptr %46
  %76 = load %struct.1, ptr %46
  %77 = load %struct.1, ptr %46
  %78 = load %struct.1, ptr %46
  %79 = load %struct.1, ptr %46
  %80 = load %struct.1, ptr %46
  %81 = load %struct.1, ptr %46
  %82 = load %struct.1, ptr %46
  %83 = load %struct.1, ptr %46
  %84 = load %struct.1, ptr %46
  %85 = load %struct.1, ptr %46
  %86 = load %struct.1, ptr %46
  %87 = load %struct.1, ptr %46
  %88 = load %struct.1, ptr %46
  %89 = load %struct.1, ptr %46
  %90 = load %struct.1, ptr %46
  %91 = load %struct.1, ptr %46
  %92 = load %struct.1, ptr %46
  %93 = load %struct.1, ptr %46
  %94 = load %struct.1, ptr %46
  %95 = load %struct.1, ptr %46
  %96 = load %struct.1, ptr %46
  %97 = load %struct.1, ptr %46
  %98 = load %struct.1, ptr %46
  %99 = load %struct.1, ptr %46
  %100 = load %struct.1, ptr %46
  %101 = load %struct.1, ptr %46
  %102 = load %struct.1, ptr %46
  %103 = load %struct.1, ptr %46
  %104 = load %struct.1, ptr %46
  %105 = extractvalue %struct.1 %102, 0
  %106 = extractvalue %struct.1 %66, 5
  %107 = extractvalue %struct.1 %67, 10
  %108 = fmul float %106, %107
  %109 = extractvalue %struct.1 %68, 6
  %110 = extractvalue %struct.1 %69, 9
  %111 = fmul float %109, %110
  %112 = fsub float %108, %111
  %113 = fmul float %105, %112
  %114 = extractvalue %struct.1 %103, 1
  %115 = extractvalue %struct.1 %70, 6
  %116 = extractvalue %struct.1 %71, 8
  %117 = fmul float %115, %116
  %118 = extractvalue %struct.1 %72, 4
  %119 = extractvalue %struct.1 %73, 10
  %120 = fmul float %118, %119
  %121 = fsub float %117, %120
  %122 = fmul float %114, %121
  %123 = fadd float %113, %122
  %124 = extractvalue %struct.1 %104, 2
  %125 = extractvalue %struct.1 %74, 4
  %126 = extractvalue %struct.1 %75, 9
  %127 = fmul float %125, %126
  %128 = extractvalue %struct.1 %76, 5
  %129 = extractvalue %struct.1 %77, 8
  %130 = fmul float %128, %129
  %131 = fsub float %127, %130
  %132 = fmul float %124, %131
  %133 = fadd float %123, %132
  %134 = call float @llvm.fabs.float(float %133)
  %135 = fcmp oge float %134, 1E-30
  %136 = fdiv float 1.0, %133
  %137 = fmul float %112, %136
  %138 = fmul float %121, %136
  %139 = fmul float %131, %136
  %140 = extractvalue %struct.1 %78, 2
  %141 = extractvalue %struct.1 %79, 9
  %142 = fmul float %140, %141
  %143 = extractvalue %struct.1 %80, 1
  %144 = extractvalue %struct.1 %81, 10
  %145 = fmul float %143, %144
  %146 = fsub float %142, %145
  %147 = fmul float %146, %136
  %148 = extractvalue %struct.1 %82, 0
  %149 = extractvalue %struct.1 %83, 10
  %150 = fmul float %148, %149
  %151 = extractvalue %struct.1 %84, 2
  %152 = extractvalue %struct.1 %85, 8
  %153 = fmul float %151, %152
  %154 = fsub float %150, %153
  %155 = fmul float %154, %136
  %156 = extractvalue %struct.1 %86, 1
  %157 = extractvalue %struct.1 %87, 8
  %158 = fmul float %156, %157
  %159 = extractvalue %struct.1 %88, 0
  %160 = extractvalue %struct.1 %89, 9
  %161 = fmul float %159, %160
  %162 = fsub float %158, %161
  %163 = fmul float %162, %136
  %164 = extractvalue %struct.1 %90, 1
  %165 = extractvalue %struct.1 %91, 6
  %166 = fmul float %164, %165
  %167 = extractvalue %struct.1 %92, 2
  %168 = extractvalue %struct.1 %93, 5
  %169 = fmul float %167, %168
  %170 = fsub float %166, %169
  %171 = fmul float %170, %136
  %172 = extractvalue %struct.1 %94, 2
  %173 = extractvalue %struct.1 %95, 4
  %174 = fmul float %172, %173
  %175 = extractvalue %struct.1 %96, 0
  %176 = extractvalue %struct.1 %97, 6
  %177 = fmul float %175, %176
  %178 = fsub float %174, %177
  %179 = fmul float %178, %136
  %180 = extractvalue %struct.1 %98, 0
  %181 = extractvalue %struct.1 %99, 5
  %182 = fmul float %180, %181
  %183 = extractvalue %struct.1 %100, 1
  %184 = extractvalue %struct.1 %101, 4
  %185 = fmul float %183, %184
  %186 = fsub float %182, %185
  %187 = fmul float %186, %136
  br i1 %135, label %bb5, label %bb4

bb4:
  br label %bb10

bb5:
  %188 = load %struct.1, ptr %47
  %189 = load %struct.1, ptr %47
  %190 = load %struct.1, ptr %47
  %191 = load %struct.1, ptr %47
  %192 = load %struct.1, ptr %47
  %193 = load %struct.1, ptr %47
  %194 = load %struct.1, ptr %47
  %195 = load %struct.1, ptr %47
  %196 = load %struct.1, ptr %47
  %197 = load %struct.1, ptr %47
  %198 = load %struct.1, ptr %47
  %199 = load %struct.1, ptr %47
  %200 = load %struct.1, ptr %47
  %201 = load %struct.1, ptr %47
  %202 = load %struct.1, ptr %47
  %203 = load %struct.1, ptr %47
  %204 = load %struct.1, ptr %47
  %205 = load %struct.1, ptr %47
  %206 = extractvalue %struct.1 %188, 0
  %207 = fadd float %206, %137
  %208 = fmul float %207, 0.5
  store float %208, ptr %49
  %209 = extractvalue %struct.1 %189, 1
  %210 = fadd float %209, %138
  %211 = fmul float %210, 0.5
  store float %211, ptr %51
  %212 = extractvalue %struct.1 %190, 2
  %213 = fadd float %212, %139
  %214 = fmul float %213, 0.5
  store float %214, ptr %53
  %215 = extractvalue %struct.1 %191, 4
  %216 = fadd float %215, %147
  %217 = fmul float %216, 0.5
  store float %217, ptr %55
  %218 = extractvalue %struct.1 %192, 5
  %219 = fadd float %218, %155
  %220 = fmul float %219, 0.5
  store float %220, ptr %57
  %221 = extractvalue %struct.1 %193, 6
  %222 = fadd float %221, %163
  %223 = fmul float %222, 0.5
  store float %223, ptr %59
  %224 = extractvalue %struct.1 %194, 8
  %225 = fadd float %224, %171
  %226 = fmul float %225, 0.5
  store float %226, ptr %61
  %227 = extractvalue %struct.1 %195, 9
  %228 = fadd float %227, %179
  %229 = fmul float %228, 0.5
  store float %229, ptr %63
  %230 = extractvalue %struct.1 %196, 10
  %231 = fadd float %230, %187
  %232 = fmul float %231, 0.5
  store float %232, ptr %65
  %233 = extractvalue %struct.1 %197, 0
  %234 = fsub float %208, %233
  %235 = call float @llvm.fabs.float(float %234)
  %236 = extractvalue %struct.1 %198, 1
  %237 = fsub float %211, %236
  %238 = call float @llvm.fabs.float(float %237)
  %239 = call float @llvm.maxnum.float(float %235, float %238)
  %240 = extractvalue %struct.1 %199, 2
  %241 = fsub float %214, %240
  %242 = call float @llvm.fabs.float(float %241)
  %243 = call float @llvm.maxnum.float(float %239, float %242)
  %244 = extractvalue %struct.1 %200, 4
  %245 = fsub float %217, %244
  %246 = call float @llvm.fabs.float(float %245)
  %247 = call float @llvm.maxnum.float(float %243, float %246)
  %248 = extractvalue %struct.1 %201, 5
  %249 = fsub float %220, %248
  %250 = call float @llvm.fabs.float(float %249)
  %251 = call float @llvm.maxnum.float(float %247, float %250)
  %252 = extractvalue %struct.1 %202, 6
  %253 = fsub float %223, %252
  %254 = call float @llvm.fabs.float(float %253)
  %255 = call float @llvm.maxnum.float(float %251, float %254)
  %256 = extractvalue %struct.1 %203, 8
  %257 = fsub float %226, %256
  %258 = call float @llvm.fabs.float(float %257)
  %259 = call float @llvm.maxnum.float(float %255, float %258)
  %260 = extractvalue %struct.1 %204, 9
  %261 = fsub float %229, %260
  %262 = call float @llvm.fabs.float(float %261)
  %263 = call float @llvm.maxnum.float(float %259, float %262)
  %264 = extractvalue %struct.1 %205, 10
  %265 = fsub float %232, %264
  %266 = call float @llvm.fabs.float(float %265)
  %267 = call float @llvm.maxnum.float(float %263, float %266)
  %268 = fcmp uge float %267, %40
  br i1 %268, label %bb11, label %bb6

bb6:
  br label %bb7

bb7:
  %269 = phi %struct.1 [ %41, %bb2 ], [ %41, %bb6 ]
  %270 = phi ptr<%struct.1> addrspace(local) [ %39, %bb2 ], [ %39, %bb6 ]
  %271 = phi ptr<%struct.2> [ %42, %bb2 ], [ %42, %bb6 ]
  %272 = phi ptr<%struct.3> [ %43, %bb2 ], [ %43, %bb6 ]
  %273 = addrspacecast ptr %270 to ptr<%struct.1>
  %274 = load %struct.1, ptr %273
  %275 = load %struct.1, ptr %273
  %276 = load %struct.1, ptr %273
  %277 = load %struct.1, ptr %273
  %278 = load %struct.1, ptr %273
  %279 = load %struct.1, ptr %273
  %280 = load %struct.1, ptr %273
  %281 = load %struct.1, ptr %273
  %282 = load %struct.1, ptr %273
  %283 = load %struct.1, ptr %273
  %284 = load %struct.1, ptr %273
  %285 = load %struct.1, ptr %273
  %286 = load %struct.1, ptr %273
  %287 = load %struct.1, ptr %273
  %288 = load %struct.1, ptr %273
  %289 = load %struct.1, ptr %273
  %290 = load %struct.1, ptr %273
  %291 = load %struct.1, ptr %273
  %292 = load %struct.1, ptr %273
  %293 = load %struct.1, ptr %273
  %294 = load %struct.1, ptr %273
  %295 = load %struct.1, ptr %273
  %296 = load %struct.1, ptr %273
  %297 = load %struct.1, ptr %273
  %298 = extractvalue %struct.1 %283, 0
  %299 = extractvalue %struct.1 %284, 5
  %300 = extractvalue %struct.1 %285, 10
  %301 = fmul float %299, %300
  %302 = extractvalue %struct.1 %286, 6
  %303 = extractvalue %struct.1 %287, 9
  %304 = fmul float %302, %303
  %305 = fsub float %301, %304
  %306 = fmul float %298, %305
  %307 = extractvalue %struct.1 %288, 1
  %308 = extractvalue %struct.1 %289, 4
  %309 = extractvalue %struct.1 %290, 10
  %310 = fmul float %308, %309
  %311 = extractvalue %struct.1 %291, 6
  %312 = extractvalue %struct.1 %292, 8
  %313 = fmul float %311, %312
  %314 = fsub float %310, %313
  %315 = fmul float %307, %314
  %316 = fsub float %306, %315
  %317 = extractvalue %struct.1 %293, 2
  %318 = extractvalue %struct.1 %294, 4
  %319 = extractvalue %struct.1 %295, 9
  %320 = fmul float %318, %319
  %321 = extractvalue %struct.1 %296, 5
  %322 = extractvalue %struct.1 %297, 8
  %323 = fmul float %321, %322
  %324 = fsub float %320, %323
  %325 = fmul float %317, %324
  %326 = fadd float %316, %325
  %327 = fcmp uge float %326, 0.0
  %328 = addrspacecast ptr %270 to ptr<%struct.1>
  %329 = getelementptr inbounds %struct.1, ptr %270, i32 0, i32 0
  %330 = addrspacecast ptr %329 to ptr<float>
  %331 = getelementptr inbounds %struct.1, ptr %270, i32 0, i32 1
  %332 = addrspacecast ptr %331 to ptr<float>
  %333 = getelementptr inbounds %struct.1, ptr %270, i32 0, i32 2
  %334 = addrspacecast ptr %333 to ptr<float>
  %335 = extractvalue %struct.1 %269, 0
  %336 = extractvalue %struct.1 %274, 0
  %337 = fmul float %335, %336
  %338 = extractvalue %struct.1 %269, 1
  %339 = extractvalue %struct.1 %275, 1
  %340 = fmul float %338, %339
  %341 = fadd float %337, %340
  %342 = extractvalue %struct.1 %269, 2
  %343 = extractvalue %struct.1 %276, 2
  %344 = fmul float %342, %343
  %345 = fadd float %341, %344
  %346 = fneg float %345
  %347 = extractvalue %struct.1 %269, 4
  %348 = extractvalue %struct.1 %277, 4
  %349 = fmul float %347, %348
  %350 = extractvalue %struct.1 %269, 5
  %351 = extractvalue %struct.1 %278, 5
  %352 = fmul float %350, %351
  %353 = fadd float %349, %352
  %354 = extractvalue %struct.1 %269, 6
  %355 = extractvalue %struct.1 %279, 6
  %356 = fmul float %354, %355
  %357 = fadd float %353, %356
  %358 = extractvalue %struct.1 %269, 8
  %359 = extractvalue %struct.1 %280, 8
  %360 = fmul float %358, %359
  %361 = extractvalue %struct.1 %269, 9
  %362 = extractvalue %struct.1 %281, 9
  %363 = fmul float %361, %362
  %364 = fadd float %360, %363
  %365 = extractvalue %struct.1 %269, 10
  %366 = extractvalue %struct.1 %282, 10
  %367 = fmul float %365, %366
  %368 = fadd float %364, %367
  br i1 %327, label %bb9, label %bb8

bb8:
  %369 = load %struct.1, ptr %328
  %370 = extractvalue %struct.1 %369, 0
  %371 = fneg float %370
  store float %371, ptr %330
  %372 = load %struct.1, ptr %328
  %373 = extractvalue %struct.1 %372, 1
  %374 = fneg float %373
  store float %374, ptr %332
  %375 = load %struct.1, ptr %328
  %376 = extractvalue %struct.1 %375, 2
  %377 = fneg float %376
  store float %377, ptr %334
  br label %bb9

bb9:
  %378 = phi ptr<%struct.2> [ %271, %bb7 ], [ %271, %bb8 ]
  %379 = phi float [ %345, %bb7 ], [ %346, %bb8 ]
  %380 = phi float [ %357, %bb7 ], [ %357, %bb8 ]
  %381 = phi float [ %368, %bb7 ], [ %368, %bb8 ]
  %382 = phi ptr<%struct.3> [ %272, %bb7 ], [ %272, %bb8 ]
  %383 = phi ptr<%struct.1> addrspace(local) [ %270, %bb7 ], [ %270, %bb8 ]
  %384 = getelementptr inbounds %struct.2, ptr %378, i32 0, i32 0
  store float %379, ptr %384
  %385 = getelementptr inbounds %struct.2, ptr %378, i32 0, i32 1
  store float %380, ptr %385
  %386 = getelementptr inbounds %struct.2, ptr %378, i32 0, i32 2
  store float %381, ptr %386
  %387 = addrspacecast ptr %383 to ptr<%struct.1>
  %388 = load %struct.1, ptr %387
  %389 = call %struct.3 @CreateFromRotationMatrix(%struct.1 %388)
  store %struct.3 %389, ptr %382
  br label %bb10

bb10:
  %390 = phi i1 [ false, %bb4 ], [ true, %bb9 ]
  ret i1 %390

bb11:
  br label %bb2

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

