; stage: AfterGlobalOpt  opt: O1
; module: NarrowToSignedKernel  [intptr: i64]

%view.i64 = view i64
%struct.0 = type { %view.i64, i64, i8 }

define void @NarrowToSignedKernel(i32 %p0, %struct.0 %p1, i16 %p2, i32 %p3) {
entry:
  %0 = extractvalue %struct.0 %p1, 0
  %1 = getelementptr i64, ptr %0, i32 %p0
  %2 = trunc i16 %p2 to i8
  %3 = sext i8 %2 to i32
  %4 = sdiv i32 %3, 3
  %5 = sext i32 %4 to i64
  %6 = trunc i16 %p2 to i8
  %7 = sext i8 %6 to i32
  %8 = zext i32 %7 to i64
  %9 = add i64 %5, %8
  %10 = trunc i32 %p3 to i8
  %11 = sext i8 %10 to i32
  %12 = icmp slt i32 %11, 0
  %13 = select i1 %12, i32 1, i32 0
  %14 = sext i32 %13 to i64
  %15 = add i64 %9, %14
  store i64 %15, ptr %1
  ret void

}

