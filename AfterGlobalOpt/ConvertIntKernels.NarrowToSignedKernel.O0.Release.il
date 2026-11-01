; stage: AfterGlobalOpt  opt: O0
; module: NarrowToSignedKernel  [intptr: i64]

%view.i64 = view i64
%struct.0 = type { %view.i64, i64, i8 }

define void @NarrowToSignedKernel(i32 %p0, %struct.0 %p1, i16 %p2, i32 %p3) {
entry:
  %0 = alloca %struct.0, i32 1
  store %struct.0 %p1, ptr %0
  %1 = trunc i32 %p3 to i8
  %2 = sext i8 %1 to i32
  %3 = icmp slt i32 %2, 0
  %4 = trunc i16 %p2 to i8
  %5 = sext i8 %4 to i32
  %6 = sdiv i32 %5, 3
  %7 = sext i32 %6 to i64
  %8 = trunc i16 %p2 to i8
  %9 = sext i8 %8 to i32
  %10 = zext i32 %9 to i64
  %11 = add i64 %7, %10
  br i1 %3, label %bb2, label %bb1

bb1:
  br label %bb3

bb2:
  br label %bb3

bb3:
  %12 = phi i32 [ 0, %bb1 ], [ 1, %bb2 ]
  %13 = call %view.i64 @get_BaseView(ptr<%struct.0> addrspace(local) %0)
  %14 = call i32 @ComputeLinearIndex(ptr<%struct.0> addrspace(local) %0, i32 %p0)
  %15 = getelementptr i64, ptr %13, i32 %14
  %16 = sext i32 %12 to i64
  %17 = add i64 %11, %16
  store i64 %17, ptr %15
  ret void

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
  %0 = alloca i32, i32 1
  store i32 %p1, ptr %0
  %1 = call i32 @get_X(ptr<i32> addrspace(local) %0)
  ret i32 %1

}

define i32 @get_X(ptr<i32> addrspace(local) %p0) {
entry:
  %0 = load i32, ptr %p0
  ret i32 %0

}

define i32 @ToIntIndex(ptr<i64> addrspace(local) %p0) {
entry:
  %0 = load i64, ptr %p0
  %1 = load i64, ptr %p0
  %2 = trunc i64 %1 to i32
  ret i32 %2

}

define i64 @get_Extent(ptr<%struct.0> addrspace(local) %p0) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 1
  %1 = load i64, ptr %0
  ret i64 %1

}

define %view.i64 @get_BaseView(ptr<%struct.0> addrspace(local) %p0) {
entry:
  %0 = getelementptr inbounds %struct.0, ptr %p0, i32 0, i32 0
  %1 = load %view.i64, ptr %0
  ret %view.i64 %1

}

