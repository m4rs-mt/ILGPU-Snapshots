; stage: AfterGlobalOpt  opt: O2
; module: UIntAsIntWideningKernel  [intptr: i64]

%view.i64 = view i64
%struct.0 = type { %view.i64, i64, i8 }

define void @UIntAsIntWideningKernel(i32 %p0, %struct.0 %p1, i64 %p2, float %p3) {
entry:
  %0 = extractvalue %struct.0 %p1, 0
  %1 = getelementptr i64, ptr %0, i32 %p0
  %2 = trunc i64 %p2 to i32
  %3 = sext i32 %2 to i64
  %4 = mul i64 %3, 3
  %5 = trunc i64 %p2 to i32
  %6 = zext i32 %5 to i64
  %7 = mul i64 %6, 5
  %8 = add i64 %4, %7
  %9 = fptoui float %p3 to i32
  %10 = sext i32 %9 to i64
  %11 = add i64 %8, %10
  store i64 %11, ptr %1
  ret void

}

