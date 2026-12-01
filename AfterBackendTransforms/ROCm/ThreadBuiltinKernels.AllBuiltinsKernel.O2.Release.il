; stage: AfterBackendTransforms  backend: ROCm  opt: O2
; module: AllBuiltinsKernel  [intptr: i64]

%struct.0 = type { ptr<i32> addrspace(global), i64, i64, i8 }

define void @AllBuiltinsKernel(i32 %p0, %struct.0 %p1) {
entry:
  %0 = call i32 @ComputeGlobalIndex()
  %1 = extractvalue %struct.0 %p1, 0
  %2 = getelementptr i32, ptr %1, i32 %p0
  store i32 %0, ptr %2
  ret void

}

define i32 @ComputeGlobalIndex() {
entry:
  %0 = call i64 @ilgpu.grid.index()
  %1 = trunc i64 %0 to i32
  %2 = call i32 @ilgpu.group.dim()
  %3 = mul i32 %1, %2
  %4 = call i32 @ilgpu.group.index()
  %5 = add i32 %3, %4
  %6 = call i64 @ilgpu.grid.dim()
  %7 = trunc i64 %6 to i32
  %8 = mul i32 %7, %2
  %9 = icmp slt i32 %5, %8
  %10 = sub i32 %8, 1
  %11 = select i1 %9, i32 %5, i32 %10
  ret i32 %11

}

