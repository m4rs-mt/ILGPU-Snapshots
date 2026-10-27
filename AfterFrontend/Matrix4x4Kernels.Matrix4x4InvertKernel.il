; module: Matrix4x4InvertKernel  [intptr: i64]

%view.float = view float
%struct.0 = type { %view.float, i64, i8 }
%struct.1 = type { float, float, float, float, float, float, float, float, float, float, float, float, float, float, float, float }

define void @Matrix4x4InvertKernel(i32 %p0, %struct.0 %p1, %struct.1 %p2) {
entry:
  %0 = alloca %struct.0, i32 1
  store %struct.0 %p1, ptr %0
  %1 = alloca %struct.1, i32 1
  store %struct.1 null, ptr %1
  %2 = addrspacecast ptr %1 to ptr<%struct.1>
  %3 = addrspacecast ptr %0 to ptr<%struct.0>
  %4 = addrspacecast ptr %1 to ptr<%struct.1>
  %5 = addrspacecast ptr %0 to ptr<%struct.0>
  br label %bb1

bb1:
  %6 = call i1 @Invert(%struct.1 %p2, ptr<%struct.1> %2)
  %7 = xor i1 %6, -1
  br i1 %7, label %bb3, label %bb2

bb2:
  %8 = call ptr<float> @get_Item(ptr<%struct.0> %3, i32 %p0)
  %9 = call float @Sum(ptr<%struct.1> %4)
  store float %9, ptr %8
  br label %bb4

bb3:
  %10 = call ptr<float> @get_Item(ptr<%struct.0> %5, i32 %p0)
  store float -1.0, ptr %10
  br label %bb4

bb4:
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
  %6 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 6
  %7 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 7
  %8 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 8
  %9 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 9
  %10 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 10
  %11 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 11
  %12 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 12
  %13 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 13
  %14 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 14
  %15 = getelementptr inbounds %struct.1, ptr %p0, i32 0, i32 15
  br label %bb1

bb1:
  %16 = load float, ptr %0
  %17 = load float, ptr %1
  %18 = load float, ptr %2
  %19 = load float, ptr %3
  %20 = load float, ptr %4
  %21 = load float, ptr %5
  %22 = load float, ptr %6
  %23 = load float, ptr %7
  %24 = load float, ptr %8
  %25 = load float, ptr %9
  %26 = load float, ptr %10
  %27 = load float, ptr %11
  %28 = load float, ptr %12
  %29 = load float, ptr %13
  %30 = load float, ptr %14
  %31 = load float, ptr %15
  %32 = fadd float %16, %17
  %33 = fadd float %32, %18
  %34 = fadd float %33, %19
  %35 = fadd float %34, %20
  %36 = fadd float %35, %21
  %37 = fadd float %36, %22
  %38 = fadd float %37, %23
  %39 = fadd float %38, %24
  %40 = fadd float %39, %25
  %41 = fadd float %40, %26
  %42 = fadd float %41, %27
  %43 = fadd float %42, %28
  %44 = fadd float %43, %29
  %45 = fadd float %44, %30
  %46 = fadd float %45, %31
  ret float %46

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

define i1 @Invert(%struct.1 %p0, ptr<%struct.1> %p1) {
entry:
  %0 = extractvalue %struct.1 %p0, 0
  %1 = extractvalue %struct.1 %p0, 5
  %2 = extractvalue %struct.1 %p0, 10
  %3 = extractvalue %struct.1 %p0, 15
  %4 = fmul float %2, %3
  %5 = extractvalue %struct.1 %p0, 11
  %6 = extractvalue %struct.1 %p0, 14
  %7 = fmul float %5, %6
  %8 = fsub float %4, %7
  %9 = fmul float %1, %8
  %10 = extractvalue %struct.1 %p0, 6
  %11 = extractvalue %struct.1 %p0, 9
  %12 = fmul float %11, %3
  %13 = extractvalue %struct.1 %p0, 13
  %14 = fmul float %5, %13
  %15 = fsub float %12, %14
  %16 = fmul float %10, %15
  %17 = fsub float %9, %16
  %18 = extractvalue %struct.1 %p0, 7
  %19 = fmul float %11, %6
  %20 = fmul float %2, %13
  %21 = fsub float %19, %20
  %22 = fmul float %18, %21
  %23 = fadd float %17, %22
  %24 = fmul float %0, %23
  %25 = extractvalue %struct.1 %p0, 1
  %26 = extractvalue %struct.1 %p0, 4
  %27 = fmul float %26, %8
  %28 = extractvalue %struct.1 %p0, 8
  %29 = fmul float %28, %3
  %30 = extractvalue %struct.1 %p0, 12
  %31 = fmul float %5, %30
  %32 = fsub float %29, %31
  %33 = fmul float %10, %32
  %34 = fsub float %27, %33
  %35 = fmul float %28, %6
  %36 = fmul float %2, %30
  %37 = fsub float %35, %36
  %38 = fmul float %18, %37
  %39 = fadd float %34, %38
  %40 = fneg float %39
  %41 = fmul float %25, %40
  %42 = fadd float %24, %41
  %43 = extractvalue %struct.1 %p0, 2
  %44 = fmul float %26, %15
  %45 = fmul float %1, %32
  %46 = fsub float %44, %45
  %47 = fmul float %28, %13
  %48 = fmul float %11, %30
  %49 = fsub float %47, %48
  %50 = fmul float %18, %49
  %51 = fadd float %46, %50
  %52 = fmul float %43, %51
  %53 = fadd float %42, %52
  %54 = extractvalue %struct.1 %p0, 3
  %55 = fmul float %26, %21
  %56 = fmul float %1, %37
  %57 = fsub float %55, %56
  %58 = fmul float %10, %49
  %59 = fadd float %57, %58
  %60 = fneg float %59
  %61 = fmul float %54, %60
  %62 = fadd float %53, %61
  %63 = fcmp une float %62, 0.0
  %64 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 0
  %65 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 1
  %66 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 2
  %67 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 3
  %68 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 4
  %69 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 5
  %70 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 6
  %71 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 7
  %72 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 8
  %73 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 9
  %74 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 10
  %75 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 11
  %76 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 12
  %77 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 13
  %78 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 14
  %79 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 15
  %80 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 0
  %81 = fdiv float 1.0, %62
  %82 = fmul float %23, %81
  %83 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 4
  %84 = fmul float %40, %81
  %85 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 8
  %86 = fmul float %51, %81
  %87 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 12
  %88 = fmul float %60, %81
  %89 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 1
  %90 = fmul float %25, %8
  %91 = fmul float %43, %15
  %92 = fsub float %90, %91
  %93 = fmul float %54, %21
  %94 = fadd float %92, %93
  %95 = fneg float %94
  %96 = fmul float %95, %81
  %97 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 5
  %98 = fmul float %0, %8
  %99 = fmul float %43, %32
  %100 = fsub float %98, %99
  %101 = fmul float %54, %37
  %102 = fadd float %100, %101
  %103 = fmul float %102, %81
  %104 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 9
  %105 = fmul float %0, %15
  %106 = fmul float %25, %32
  %107 = fsub float %105, %106
  %108 = fmul float %54, %49
  %109 = fadd float %107, %108
  %110 = fneg float %109
  %111 = fmul float %110, %81
  %112 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 13
  %113 = fmul float %0, %21
  %114 = fmul float %25, %37
  %115 = fsub float %113, %114
  %116 = fmul float %43, %49
  %117 = fadd float %115, %116
  %118 = fmul float %117, %81
  %119 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 2
  %120 = fmul float %10, %3
  %121 = fmul float %18, %6
  %122 = fsub float %120, %121
  %123 = fmul float %25, %122
  %124 = fmul float %1, %3
  %125 = fmul float %18, %13
  %126 = fsub float %124, %125
  %127 = fmul float %43, %126
  %128 = fsub float %123, %127
  %129 = fmul float %1, %6
  %130 = fmul float %10, %13
  %131 = fsub float %129, %130
  %132 = fmul float %54, %131
  %133 = fadd float %128, %132
  %134 = fmul float %133, %81
  %135 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 6
  %136 = fmul float %0, %122
  %137 = fmul float %26, %3
  %138 = fmul float %18, %30
  %139 = fsub float %137, %138
  %140 = fmul float %43, %139
  %141 = fsub float %136, %140
  %142 = fmul float %26, %6
  %143 = fmul float %10, %30
  %144 = fsub float %142, %143
  %145 = fmul float %54, %144
  %146 = fadd float %141, %145
  %147 = fneg float %146
  %148 = fmul float %147, %81
  %149 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 10
  %150 = fmul float %0, %126
  %151 = fmul float %25, %139
  %152 = fsub float %150, %151
  %153 = fmul float %26, %13
  %154 = fmul float %1, %30
  %155 = fsub float %153, %154
  %156 = fmul float %54, %155
  %157 = fadd float %152, %156
  %158 = fmul float %157, %81
  %159 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 14
  %160 = fmul float %0, %131
  %161 = fmul float %25, %144
  %162 = fsub float %160, %161
  %163 = fmul float %43, %155
  %164 = fadd float %162, %163
  %165 = fneg float %164
  %166 = fmul float %165, %81
  %167 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 3
  %168 = fmul float %10, %5
  %169 = fmul float %18, %2
  %170 = fsub float %168, %169
  %171 = fmul float %25, %170
  %172 = fmul float %1, %5
  %173 = fmul float %18, %11
  %174 = fsub float %172, %173
  %175 = fmul float %43, %174
  %176 = fsub float %171, %175
  %177 = fmul float %1, %2
  %178 = fmul float %10, %11
  %179 = fsub float %177, %178
  %180 = fmul float %54, %179
  %181 = fadd float %176, %180
  %182 = fneg float %181
  %183 = fmul float %182, %81
  %184 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 7
  %185 = fmul float %0, %170
  %186 = fmul float %26, %5
  %187 = fmul float %18, %28
  %188 = fsub float %186, %187
  %189 = fmul float %43, %188
  %190 = fsub float %185, %189
  %191 = fmul float %26, %2
  %192 = fmul float %10, %28
  %193 = fsub float %191, %192
  %194 = fmul float %54, %193
  %195 = fadd float %190, %194
  %196 = fmul float %195, %81
  %197 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 11
  %198 = fmul float %0, %174
  %199 = fmul float %25, %188
  %200 = fsub float %198, %199
  %201 = fmul float %26, %11
  %202 = fmul float %1, %28
  %203 = fsub float %201, %202
  %204 = fmul float %54, %203
  %205 = fadd float %200, %204
  %206 = fneg float %205
  %207 = fmul float %206, %81
  %208 = getelementptr inbounds %struct.1, ptr %p1, i32 0, i32 15
  %209 = fmul float %0, %179
  %210 = fmul float %25, %193
  %211 = fsub float %209, %210
  %212 = fmul float %43, %203
  %213 = fadd float %211, %212
  %214 = fmul float %213, %81
  br label %bb1

bb1:
  br i1 %63, label %bb3, label %bb2

bb2:
  store %struct.1 null, ptr %p1
  store float nan, ptr %64
  store float nan, ptr %65
  store float nan, ptr %66
  store float nan, ptr %67
  store float nan, ptr %68
  store float nan, ptr %69
  store float nan, ptr %70
  store float nan, ptr %71
  store float nan, ptr %72
  store float nan, ptr %73
  store float nan, ptr %74
  store float nan, ptr %75
  store float nan, ptr %76
  store float nan, ptr %77
  store float nan, ptr %78
  store float nan, ptr %79
  br label %bb4

bb3:
  store %struct.1 null, ptr %p1
  store float %82, ptr %80
  store float %84, ptr %83
  store float %86, ptr %85
  store float %88, ptr %87
  store float %96, ptr %89
  store float %103, ptr %97
  store float %111, ptr %104
  store float %118, ptr %112
  store float %134, ptr %119
  store float %148, ptr %135
  store float %158, ptr %149
  store float %166, ptr %159
  store float %183, ptr %167
  store float %196, ptr %184
  store float %207, ptr %197
  store float %214, ptr %208
  br label %bb4

bb4:
  %215 = phi i1 [ false, %bb2 ], [ true, %bb3 ]
  ret i1 %215

}

