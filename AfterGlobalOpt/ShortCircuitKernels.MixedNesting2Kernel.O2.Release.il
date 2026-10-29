; stage: AfterGlobalOpt  opt: O2
; module: MixedNesting2Kernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @MixedNesting2Kernel(i32 %p0, %struct.0 %p1, i32 %p2, i32 %p3, i32 %p4) {
entry:
  %0 = icmp sle i32 %p2, 0
  %1 = icmp sle i32 %p3, 0
  %2 = or i1 %0, %1
  %3 = icmp sle i32 %p4, 0
  %4 = and i1 %2, %3
  %5 = or i1 %0, %4
  %6 = extractvalue %struct.0 %p1, 0
  %7 = getelementptr i32, ptr %6, i32 %p0
  %8 = extractvalue %struct.0 %p1, 0
  %9 = getelementptr i32, ptr %8, i32 %p0
  br i1 %5, label %bb2, label %bb1

bb1:
  store i32 1, ptr %7
  br label %bb3

bb2:
  store i32 0, ptr %9
  br label %bb3

bb3:
  ret void

}

