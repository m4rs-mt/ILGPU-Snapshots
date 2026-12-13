; stage: AfterBackendTransforms  backend: Cuda  opt: O2
; module: GridDimensionKernel  [intptr: i64]

%struct.0 = type { ptr<i64> addrspace(global), i64, i64, i8 }

define void @GridDimensionKernel(i32 %p0, %struct.0 %p1) {
entry:
  %0 = extractvalue %struct.0 %p1, 0
  %1 = getelementptr i64, ptr %0, i32 %p0
  %2 = call i64 @ilgpu.grid.dim()
  store i64 %2, ptr %1
  ret void

}

