; stage: AfterBackendTransforms  backend: ROCm  opt: O0
; module: AlignToKernel  [intptr: i64]

%struct.0 = type { ptr<i32> addrspace(global), i64, i64, i8 }
%struct.1 = type { ptr<i64>, i64 }
%struct.2 = type { ptr<i64>, i64, i64, i8 }

define void @AlignToKernel(i32 %p0, %struct.0 %p1, %struct.2 %p2) {
entry:
  %0 = extractvalue %struct.2 %p2, 0 [Span: 2]
  %1 = extractvalue %struct.1 %0, 0
  %2 = shl i32 %p0, 1
  %3 = getelementptr i64, ptr %1, i32 %2
  %4 = extractvalue %struct.0 %p1, 0
  %5 = getelementptr i32, ptr %4, i32 1
  %6 = ptrtoint ptr %5 to i64
  %7 = and i64 %6, 15
  %8 = icmp eq i64 %7, 0
  %9 = sub i64 16, %7
  %10 = select i1 %8, i64 0, i64 %9
  %11 = sdiv i64 %10, 4
  %12 = call i64 @llvm.smin.i64(i64 %11, i64 8)
  store i64 %12, ptr %3
  %13 = extractvalue %struct.2 %p2, 0 [Span: 2]
  %14 = extractvalue %struct.1 %13, 0
  %15 = shl i32 %p0, 1
  %16 = add i32 %15, 1
  %17 = getelementptr i64, ptr %14, i32 %16
  %18 = sub i64 8, %12
  store i64 %18, ptr %17
  %19 = icmp ne i32 %p0, 0
  %20 = icmp sgt i64 %18, 0
  %21 = getelementptr i32, ptr %5, i64 %12
  br i1 %19, label %bb2, label %bb1

bb1:
  br label %bb3

bb2:
  br label %bb3

bb3:
  %22 = phi i1 [ %20, %bb1 ], [ false, %bb2 ]
  %23 = xor i1 %22, -1
  br i1 %23, label %bb5, label %bb4

bb4:
  store i32 1, ptr %21
  br label %bb5

bb5:
  ret void

}

