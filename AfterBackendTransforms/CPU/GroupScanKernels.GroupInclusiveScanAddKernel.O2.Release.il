; stage: AfterBackendTransforms  backend: CPU  opt: O2
; module: GroupInclusiveScanAddKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @GroupInclusiveScanAddKernel(i32 %p0, %struct.0 %p1) {
entry:
  %0 = call i32 @ilgpu.warp.scan.Inclusive.Add(i32 1)
  call void @ilgpu.barrier.group()
  %1 = extractvalue %struct.0 %p1, 0
  %2 = getelementptr i32, ptr %1, i32 %p0
  store i32 %0, ptr %2
  ret void

}

