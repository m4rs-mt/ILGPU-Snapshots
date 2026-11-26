; stage: AfterBackendTransforms  backend: Cuda  opt: O1
; module: WarpReduceAddKernel  [intptr: i64]

%struct.0 = type { ptr<i32> addrspace(global), i64, i64, i8 }

define void @WarpReduceAddKernel(i32 %p0, %struct.0 %p1) {
entry:
  %0 = call i32 @ilgpu.warp.reduce.Reduce.Add(i32 1)
  %1 = extractvalue %struct.0 %p1, 0
  %2 = getelementptr i32, ptr %1, i32 %p0
  store i32 %0, ptr %2
  ret void

}

