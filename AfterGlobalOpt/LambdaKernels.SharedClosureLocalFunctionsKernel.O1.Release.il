; stage: AfterGlobalOpt  opt: O1
; module: SharedClosureLocalFunctionsKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

@g0 = internal global i32 zeroinitializer ; local

define void @SharedClosureLocalFunctionsKernel(i32 %p0, %struct.0 %p1, i32 %p2) {
entry:
  %0 = call ptr<i32> addrspace(local) @ilgpu.gc_init(@g0)
  store i32 %p2, ptr %0
  %1 = load i32, ptr %0
  %2 = load i32, ptr %0
  %3 = load i32, ptr %0
  %4 = extractvalue %struct.0 %p1, 0
  %5 = getelementptr i32, ptr %4, i32 %p0
  %6 = add i32 %p0, %1
  %7 = mul i32 %6, 100
  %8 = mul i32 %p0, %2
  %9 = add i32 %7, %8
  %10 = mul i32 %9, 100
  %11 = sub i32 %p0, %3
  %12 = add i32 %11, 10
  %13 = add i32 %10, %12
  store i32 %13, ptr %5
  ret void

}

