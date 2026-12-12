; stage: AfterGlobalOpt  opt: O1
; module: NarrowToUnsignedKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @NarrowToUnsignedKernel(i32 %p0, %struct.0 %p1, i8 %p2, i16 %p3) {
entry:
  %0 = extractvalue %struct.0 %p1, 0
  %1 = getelementptr i32, ptr %0, i32 %p0
  %2 = zext i8 %p2 to i32
  %3 = icmp sgt i32 %2, 100
  %4 = select i1 %3, i32 1, i32 0
  %5 = zext i16 %p3 to i32
  %6 = sdiv i32 %5, 3
  %7 = add i32 %4, %6
  %8 = add i32 %7, 40100
  store i32 %8, ptr %1
  ret void

}

