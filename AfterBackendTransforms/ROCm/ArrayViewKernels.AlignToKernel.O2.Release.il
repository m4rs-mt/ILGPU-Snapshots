; stage: AfterBackendTransforms  backend: ROCm  opt: O2
; module: AlignToKernel  [intptr: i64]

%struct.0 = type { ptr<i32> addrspace(global), i64, i64, i8 }
%struct.1 = type { ptr<i64> addrspace(global), i64, i64, i8 }

define void @AlignToKernel(i32 %p0, %struct.0 %p1, %struct.1 %p2) {
entry:
  %0 = extractvalue %struct.1 %p2, 0
  %1 = shl i32 %p0, 1
  %2 = getelementptr i64, ptr %0, i32 %1
  %3 = extractvalue %struct.0 %p1, 0
  %4 = getelementptr i32, ptr %3, i32 1
  %5 = ptrtoint ptr %4 to i64
  %6 = and i64 %5, 15
  %7 = icmp eq i64 %6, 0
  %8 = sub i64 16, %6
  %9 = select i1 %7, i64 0, i64 %8
  %10 = sdiv i64 %9, 4
  %11 = call i64 @llvm.smin.i64(i64 %10, i64 8)
  store i64 %11, ptr %2
  %12 = extractvalue %struct.1 %p2, 0
  %13 = shl i32 %p0, 1
  %14 = add i32 %13, 1
  %15 = getelementptr i64, ptr %12, i32 %14
  %16 = sub i64 8, %11
  store i64 %16, ptr %15
  %17 = icmp ne i32 %p0, 0
  %18 = icmp sle i64 %16, 0
  %19 = or i1 %17, %18
  %20 = getelementptr i32, ptr %4, i64 %11
  br i1 %19, label %bb2, label %bb1

bb1:
  store i32 1, ptr %20
  br label %bb2

bb2:
  ret void

}

