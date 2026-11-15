; stage: AfterBackendTransforms  backend: OpenCL  opt: O1
; module: SharedClosureTwoLambdasKernel  [intptr: i64]

define void @SharedClosureTwoLambdasKernel(i32 %p0, i32 %p1, ptr<i32> addrspace(global) %p2, i64 %p3, i64 %p4, i8 %p5) {
entry:
  %0 = getelementptr i32, ptr %p2, i32 %p0
  %1 = add i32 %p0, %p1
  %2 = mul i32 %1, 100
  %3 = mul i32 %p0, %p1
  %4 = add i32 %2, %3
  store i32 %4, ptr %0
  ret void

}

