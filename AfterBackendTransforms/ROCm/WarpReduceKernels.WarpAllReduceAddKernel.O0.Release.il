; stage: AfterBackendTransforms  backend: ROCm  opt: O0
; module: WarpAllReduceAddKernel  [intptr: i64]

%struct.0 = type { ptr<i32>, i64 }
%struct.1 = type { ptr<i32>, i64, i64, i8 }

define void @WarpAllReduceAddKernel(i32 %p0, %struct.1 %p1) {
entry:
  %0 = add i32 %p0, 1
  %1 = call i32 @ilgpu.warp.reduce.AllReduce.Add(i32 %0)
  %2 = extractvalue %struct.1 %p1, 0 [Span: 2]
  %3 = extractvalue %struct.0 %2, 0
  %4 = getelementptr i32, ptr %3, i32 %p0
  store i32 %1, ptr %4
  ret void

}

