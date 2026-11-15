; stage: AfterBackendTransforms  backend: ROCm  opt: O2
; module: SharedClosureTwoLambdasKernel  [intptr: i64]

%struct.0 = type { ptr<i32> addrspace(global), i64, i64, i8 }

define void @SharedClosureTwoLambdasKernel(i32 %p0, %struct.0 %p1, i32 %p2) {
entry:
  %0 = extractvalue %struct.0 %p1, 0
  %1 = getelementptr i32, ptr %0, i32 %p0
  %2 = add i32 %p0, %p2
  %3 = mul i32 %2, 100
  %4 = mul i32 %p0, %p2
  %5 = add i32 %3, %4
  store i32 %5, ptr %1
  ret void

}

