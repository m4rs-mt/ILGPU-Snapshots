; stage: AfterGlobalOpt  opt: O1
; module: SubViewKernel  [intptr: i64]

%view.i32 = view i32
%struct.0 = type { %view.i32, i64, i8 }

define void @SubViewKernel(i32 %p0, %struct.0 %p1, %struct.0 %p2, i32 %p3) {
entry:
  %0 = extractvalue %struct.0 %p1, 1
  %1 = icmp sge i64 %0, -2147483648
  %2 = icmp sle i64 %0, 2147483647
  %3 = and i1 %1, %2
  %4 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %3, ptr %4)
  %5 = icmp sge i32 %p3, 0
  %6 = extractvalue %struct.0 %p1, 1
  %7 = trunc i64 %6 to i32
  %8 = icmp sle i32 %p3, %7
  %9 = and i1 %5, %8
  %10 = call ptr @ilgpu.string("Index_X_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %9, ptr %10)
  %11 = trunc i64 %0 to i32
  %12 = sub i32 %11, %p3
  %13 = icmp sge i32 %12, 0
  %14 = extractvalue %struct.0 %p1, 1
  %15 = trunc i64 %14 to i32
  %16 = sub i32 %15, %p3
  %17 = icmp sle i32 %12, %16
  %18 = icmp eq i32 %p3, 0
  %19 = icmp eq i32 %12, 0
  %20 = and i1 %18, %19
  %21 = or i1 %17, %20
  %22 = and i1 %13, %21
  %23 = call ptr @ilgpu.string("Extent_X_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %22, ptr %23)
  %24 = extractvalue %struct.0 %p1, 1
  %25 = icmp sge i64 %24, -2147483648
  %26 = icmp sle i64 %24, 2147483647
  %27 = and i1 %25, %26
  %28 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %27, ptr %28)
  %29 = icmp sge i32 %p3, 0
  %30 = trunc i64 %24 to i32
  %31 = icmp slt i32 %p3, %30
  %32 = and i1 %29, %31
  %33 = icmp eq i32 %p3, 0
  %34 = icmp eq i32 %30, 0
  %35 = and i1 %33, %34
  %36 = or i1 %32, %35
  %37 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %36, ptr %37)
  %38 = sext i32 %12 to i64
  %39 = icmp sge i64 %38, -2147483648
  %40 = icmp sle i64 %38, 2147483647
  %41 = and i1 %39, %40
  %42 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %41, ptr %42)
  %43 = icmp sge i32 %p0, %12
  %44 = extractvalue %struct.0 %p2, 1
  %45 = icmp sge i64 %44, -2147483648
  %46 = icmp sle i64 %44, 2147483647
  %47 = and i1 %45, %46
  %48 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %49 = icmp sge i32 %p0, 0
  %50 = trunc i64 %44 to i32
  %51 = icmp slt i32 %p0, %50
  %52 = and i1 %49, %51
  %53 = icmp eq i32 %p0, 0
  %54 = icmp eq i32 %50, 0
  %55 = and i1 %53, %54
  %56 = or i1 %52, %55
  %57 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %58 = icmp sge i64 %38, -2147483648
  %59 = icmp sle i64 %38, 2147483647
  %60 = and i1 %58, %59
  %61 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %62 = icmp sge i32 %p0, 0
  %63 = icmp slt i32 %p0, %12
  %64 = and i1 %62, %63
  %65 = icmp eq i32 %p0, 0
  %66 = icmp eq i32 %12, 0
  %67 = and i1 %65, %66
  %68 = or i1 %64, %67
  %69 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %70 = extractvalue %struct.0 %p1, 0
  %71 = call %view.i32 @ilgpu.view.sub(%view.i32 %70, i64 %p3, i64 %12)
  %72 = getelementptr i32, ptr %71, i32 %p0
  %73 = extractvalue %struct.0 %p2, 0
  %74 = getelementptr i32, ptr %73, i32 %p0
  %75 = extractvalue %struct.0 %p2, 1
  %76 = icmp sge i64 %75, -2147483648
  %77 = icmp sle i64 %75, 2147483647
  %78 = and i1 %76, %77
  %79 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %80 = icmp sge i32 %p0, 0
  %81 = trunc i64 %75 to i32
  %82 = icmp slt i32 %p0, %81
  %83 = and i1 %80, %82
  %84 = icmp eq i32 %p0, 0
  %85 = icmp eq i32 %81, 0
  %86 = and i1 %84, %85
  %87 = or i1 %83, %86
  %88 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %89 = extractvalue %struct.0 %p2, 0
  %90 = getelementptr i32, ptr %89, i32 %p0
  br i1 %43, label %bb2, label %bb1

bb1:
  call void @ilgpu.debug.assert(i1 %47, ptr %48)
  call void @ilgpu.debug.assert(i1 %56, ptr %57)
  call void @ilgpu.debug.assert(i1 %60, ptr %61)
  call void @ilgpu.debug.assert(i1 %68, ptr %69)
  %91 = load i32, ptr %72
  store i32 %91, ptr %74
  br label %bb3

bb2:
  call void @ilgpu.debug.assert(i1 %78, ptr %79)
  call void @ilgpu.debug.assert(i1 %87, ptr %88)
  store i32 -1, ptr %90
  br label %bb3

bb3:
  ret void

}

