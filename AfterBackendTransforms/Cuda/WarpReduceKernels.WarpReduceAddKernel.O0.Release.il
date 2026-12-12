; stage: AfterBackendTransforms  backend: Cuda  opt: O0
; module: WarpReduceAddKernel  [intptr: i64]

%struct.0 = type { ptr<i32>, i64 }
%struct.1 = type { ptr<i32>, i64, i64, i8 }

define void @WarpReduceAddKernel(i32 %p0, %struct.1 %p1) {
entry:
  %0 = call i32 @ilgpu.warp.reduce.Reduce.Add(i32 1)
  %1 = extractvalue %struct.1 %p1, 0 [Span: 2]
  %2 = extractvalue %struct.0 %1, 0
  %3 = getelementptr i32, ptr %2, i32 %p0
  store i32 %0, ptr %3
  ret void

}

