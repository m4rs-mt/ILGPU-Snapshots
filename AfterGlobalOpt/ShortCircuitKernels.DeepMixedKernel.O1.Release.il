; stage: AfterGlobalOpt  opt: O1
; module: DeepMixedKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @DeepMixedKernel(i32 %p0, %struct.0 %p1, i32 %p2, i32 %p3, i32 %p4, i32 %p5, i32 %p6) {
entry:
  %0 = icmp sgt i32 %p2, 0
  %1 = icmp sgt i32 %p3, 0
  %2 = and i1 %0, %1
  %3 = icmp sle i32 %p3, 0
  %4 = and i1 %0, %3
  %5 = icmp sgt i32 %p4, 0
  %6 = and i1 %4, %5
  %7 = or i1 %2, %6
  %8 = icmp sle i32 %p2, 0
  %9 = or i1 %8, %1
  %10 = or i1 %9, %5
  %11 = and i1 %0, %10
  %12 = icmp sgt i32 %p5, 0
  %13 = or i1 %11, %12
  %14 = icmp sgt i32 %p6, 0
  %15 = and i1 %13, %14
  %16 = select i1 %15, i32 1, i32 0
  %17 = select i1 %7, i32 1, i32 %16
  %18 = icmp eq i32 %17, 0
  %19 = extractvalue %struct.0 %p1, 0
  %20 = getelementptr i32, ptr %19, i32 %p0
  %21 = extractvalue %struct.0 %p1, 0
  %22 = getelementptr i32, ptr %21, i32 %p0
  br i1 %18, label %bb2, label %bb1

bb1:
  store i32 1, ptr %20
  br label %bb3

bb2:
  store i32 0, ptr %22
  br label %bb3

bb3:
  ret void

}

