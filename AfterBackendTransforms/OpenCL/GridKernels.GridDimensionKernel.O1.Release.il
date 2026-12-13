; stage: AfterBackendTransforms  backend: OpenCL  opt: O1
; module: GridDimensionKernel  [intptr: i64]

define void @GridDimensionKernel(i32 %p0, ptr<i64> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4) {
entry:
  %0 = getelementptr i64, ptr %p1, i32 %p0
  %1 = call i64 @ilgpu.grid.dim()
  store i64 %1, ptr %0
  ret void

}

