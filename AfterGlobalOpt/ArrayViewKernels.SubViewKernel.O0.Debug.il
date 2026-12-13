; stage: AfterGlobalOpt  opt: O0
; module: SubViewKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @SubViewKernel(i32 %p0, %struct.0 %p1, %struct.0 %p2, i32 %p3) {
entry:
  %0 = alloca %struct.0, i32 1
  store %struct.0 %p1, ptr %0
  %1 = alloca %struct.0, i32 1
  store %struct.0 %p2, ptr %1
  %2 = alloca %struct.0, i32 1
  store %struct.0 null, ptr %2
  %3 = alloca i32, i32 1
  store i32 0, ptr %3
  call void @.ctor(ptr<i32> addrspace(local) %3, i32 %p3)
  %4 = load i32, ptr %3
  %5 = call i64 @get_Length(ptr<%struct.0> addrspace(local) %0)
  call void @AssertIntIndexRange(i64 %5)
  %6 = alloca i32, i32 1
  store i32 0, ptr %6
  %7 = trunc i64 %5 to i32
  %8 = sub i32 %7, %p3
  call void @.ctor(ptr<i32> addrspace(local) %6, i32 %8)
  %9 = load i32, ptr %6
  %10 = alloca i32, i32 1
  store i32 %4, ptr %10
  %11 = alloca i32, i32 1
  store i32 %9, ptr %11
  %12 = alloca i64, i32 1
  store i64 0, ptr %12
  %13 = alloca i8, i32 1
  store i8 0, ptr %13
  %14 = alloca %struct.0, i32 1
  %15 = call i32 @get_X(ptr<i32> addrspace(local) %10)
  %16 = call i32 @get_X(ptr<i32> addrspace(local) %10)
  %17 = call i64 @get_Extent(ptr<%struct.0> addrspace(local) %0)
  store i64 %17, ptr %12
  %18 = call i64 @get_X(ptr<i64> addrspace(local) %12)
  %19 = icmp sge i32 %15, 0
  %20 = trunc i64 %18 to i32
  %21 = icmp sle i32 %16, %20
  %22 = and i1 %19, %21
  %23 = call ptr @ilgpu.string("Index_X_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %22, ptr %23)
  %24 = call i32 @get_X(ptr<i32> addrspace(local) %11)
  %25 = call i32 @get_X(ptr<i32> addrspace(local) %11)
  %26 = call i64 @get_Extent(ptr<%struct.0> addrspace(local) %0)
  store i64 %26, ptr %12
  %27 = call i64 @get_X(ptr<i64> addrspace(local) %12)
  %28 = call i32 @get_X(ptr<i32> addrspace(local) %10)
  %29 = call i32 @get_X(ptr<i32> addrspace(local) %10)
  %30 = call i32 @get_X(ptr<i32> addrspace(local) %11)
  %31 = icmp sge i32 %24, 0
  %32 = trunc i64 %27 to i32
  %33 = sub i32 %32, %28
  %34 = icmp sle i32 %25, %33
  %35 = icmp eq i32 %29, 0
  %36 = icmp eq i32 %30, 0
  %37 = and i1 %35, %36
  %38 = or i1 %34, %37
  %39 = and i1 %31, %38
  %40 = call ptr @ilgpu.string("Extent_X_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %39, ptr %40)
  %41 = load i32, ptr %10
  %42 = call i32 @ComputeLinearIndex(ptr<%struct.0> addrspace(local) %0, i32 %41)
  %43 = call i8 @get_Stride(ptr<%struct.0> addrspace(local) %0)
  store i8 %43, ptr %13
  %44 = load i32, ptr %11
  %45 = addrspacecast ptr %13 to ptr<i8>
  %46 = call i32 @ComputeBufferLength(ptr<i8> %45, i32 %44)
  %47 = call %view.i32 @get_BaseView(ptr<%struct.0> addrspace(local) %0)
  %48 = load i32, ptr %11
  %49 = call i64 @op_Implicit(i32 %48)
  %50 = call i8 @get_Stride(ptr<%struct.0> addrspace(local) %0)
  store %struct.0 null, ptr %14
  %51 = call %view.i32 @ilgpu.view.sub(%view.i32 %47, i64 %42, i64 %46)
  call void @.ctor(ptr<%struct.0> addrspace(local) %14, %view.i32 %51, i64 %49, i8 %50)
  %52 = load %struct.0, ptr %14
  store %struct.0 %52, ptr %2
  %53 = call i64 @get_Length(ptr<%struct.0> addrspace(local) %2)
  call void @AssertIntIndexRange(i64 %53)
  %54 = trunc i64 %53 to i32
  %55 = icmp sge i32 %p0, %54
  br i1 %55, label %bb2, label %bb1

bb1:
  %56 = call %view.i32 @get_BaseView(ptr<%struct.0> addrspace(local) %1)
  %57 = call i32 @ComputeLinearIndex(ptr<%struct.0> addrspace(local) %1, i32 %p0)
  %58 = call %view.i32 @get_BaseView(ptr<%struct.0> addrspace(local) %2)
  %59 = call i32 @ComputeLinearIndex(ptr<%struct.0> addrspace(local) %2, i32 %p0)
  %60 = getelementptr i32, ptr %58, i32 %59
  %61 = load i32, ptr %60
  %62 = getelementptr i32, ptr %56, i32 %57
  store i32 %61, ptr %62
  br label %bb3

bb2:
  %63 = call %view.i32 @get_BaseView(ptr<%struct.0> addrspace(local) %1)
  %64 = call i32 @ComputeLinearIndex(ptr<%struct.0> addrspace(local) %1, i32 %p0)
  %65 = getelementptr i32, ptr %63, i32 %64
  store i32 -1, ptr %65
  br label %bb3

bb3:
  ret void

}

define void @.ctor(ptr<%struct.0> addrspace(local) %p0, %view.i32 %p1, i64 %p2, i8 %p3) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 0
  store %view.i32 %p1, ptr %0
  %1 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 1
  store i64 %p2, ptr %1
  %2 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 2
  store i8 %p3, ptr %2
  ret void

}

define i64 @op_Implicit(i32 %p0) {
entry:
  %0 = alloca i32, i32 1
  store i32 %p0, ptr %0
  %1 = alloca i64, i32 1
  %2 = call i32 @get_X(ptr<i32> addrspace(local) %0)
  store i64 0, ptr %1
  %3 = sext i32 %2 to i64
  call void @.ctor(ptr<i64> addrspace(local) %1, i64 %3)
  %4 = load i64, ptr %1
  ret i64 %4

}

define void @.ctor(ptr<i64> addrspace(local) %p0, i64 %p1) {
entry:
  store i64 %p1, ptr %p0
  ret void

}

define %view.i32 @get_BaseView(ptr<%struct.0> addrspace(local) %p0) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 0
  %1 = load %view.i32, ptr %0
  ret %view.i32 %1

}

define i32 @ComputeBufferLength(ptr<i8> %p0, i32 %p1) {
entry:
  %0 = alloca i32, i32 1
  store i32 %p1, ptr %0
  %1 = call i32 @get_X(ptr<i32> addrspace(local) %0)
  ret i32 %1

}

define i8 @get_Stride(ptr<%struct.0> addrspace(local) %p0) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 2
  %1 = load i8, ptr %0
  ret i8 %1

}

define i32 @ComputeLinearIndex(ptr<%struct.0> addrspace(local) %p0, i32 %p1) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 2
  %1 = load i8, ptr %0
  %2 = alloca i64, i32 1
  store i64 0, ptr %2
  %3 = call i64 @get_Extent(ptr<%struct.0> addrspace(local) %p0)
  store i64 %3, ptr %2
  %4 = call i32 @ToIntIndex(ptr<i64> addrspace(local) %2)
  %5 = call i32 @ComputeElementIndexChecked(i8 %1, i32 %p1, i32 %4)
  ret i32 %5

}

define i32 @ComputeElementIndexChecked(i8 %p0, i32 %p1, i32 %p2) {
entry:
  %0 = icmp sge i32 %p1, 0
  %1 = icmp slt i32 %p1, %p2
  %2 = and i1 %0, %1
  %3 = icmp eq i32 %p1, 0
  %4 = icmp eq i32 %p2, 0
  %5 = and i1 %3, %4
  %6 = or i1 %2, %5
  %7 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %6, ptr %7)
  %8 = alloca i32, i32 1
  store i32 %p1, ptr %8
  %9 = call i32 @get_X(ptr<i32> addrspace(local) %8)
  ret i32 %9

}

define i32 @ToIntIndex(ptr<i64> addrspace(local) %p0) {
entry:
  %0 = load i64, ptr %p0
  %1 = icmp sge i64 %0, -2147483648
  %2 = icmp sle i64 %0, 2147483647
  %3 = and i1 %1, %2
  %4 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %3, ptr %4)
  %5 = load i64, ptr %p0
  %6 = trunc i64 %5 to i32
  ret i32 %6

}

define i64 @get_X(ptr<i64> addrspace(local) %p0) {
entry:
  %0 = load i64, ptr %p0
  ret i64 %0

}

define i64 @get_Extent(ptr<%struct.0> addrspace(local) %p0) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 1
  %1 = load i64, ptr %0
  ret i64 %1

}

define i32 @get_X(ptr<i32> addrspace(local) %p0) {
entry:
  %0 = load i32, ptr %p0
  ret i32 %0

}

define void @AssertIntIndexRange(i64 %p0) {
entry:
  %0 = icmp sge i64 %p0, -2147483648
  %1 = icmp sle i64 %p0, 2147483647
  %2 = and i1 %0, %1
  %3 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %2, ptr %3)
  ret void

}

define i64 @get_Length(ptr<%struct.0> addrspace(local) %p0) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 2
  %1 = load i8, ptr %0
  %2 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 1
  %3 = load i64, ptr %2
  %4 = call i64 @op_Implicit(i64 %3)
  ret i64 %4

}

define i64 @op_Implicit(i64 %p0) {
entry:
  ret i64 %p0

}

define void @.ctor(ptr<i32> addrspace(local) %p0, i32 %p1) {
entry:
  store i32 %p1, ptr %p0
  ret void

}

