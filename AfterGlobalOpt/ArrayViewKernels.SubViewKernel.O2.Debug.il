; stage: AfterGlobalOpt  opt: O2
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
  %13 = add i32 %p3, %12
  %14 = extractvalue %struct.0 %p1, 1
  %15 = trunc i64 %14 to i32
  %16 = icmp sle i32 %13, %15
  %17 = icmp eq i32 %p3, 0
  %18 = icmp eq i32 %12, 0
  %19 = and i1 %17, %18
  %20 = or i1 %16, %19
  %21 = call ptr @ilgpu.string("Extent_X_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %20, ptr %21)
  %22 = extractvalue %struct.0 %p1, 1
  %23 = icmp sge i64 %22, -2147483648
  %24 = icmp sle i64 %22, 2147483647
  %25 = and i1 %23, %24
  %26 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %25, ptr %26)
  %27 = icmp sge i32 %p3, 0
  %28 = trunc i64 %22 to i32
  %29 = icmp slt i32 %p3, %28
  %30 = and i1 %27, %29
  %31 = icmp eq i32 %p3, 0
  %32 = icmp eq i32 %28, 0
  %33 = and i1 %31, %32
  %34 = or i1 %30, %33
  %35 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %34, ptr %35)
  %36 = sext i32 %12 to i64
  %37 = icmp sge i64 %36, -2147483648
  %38 = icmp sle i64 %36, 2147483647
  %39 = and i1 %37, %38
  %40 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %39, ptr %40)
  %41 = icmp sge i32 %p0, %12
  %42 = extractvalue %struct.0 %p2, 1
  %43 = icmp sge i64 %42, -2147483648
  %44 = icmp sle i64 %42, 2147483647
  %45 = and i1 %43, %44
  %46 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %47 = icmp sge i32 %p0, 0
  %48 = trunc i64 %42 to i32
  %49 = icmp slt i32 %p0, %48
  %50 = and i1 %47, %49
  %51 = icmp eq i32 %p0, 0
  %52 = icmp eq i32 %48, 0
  %53 = and i1 %51, %52
  %54 = or i1 %50, %53
  %55 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %56 = icmp sge i64 %36, -2147483648
  %57 = icmp sle i64 %36, 2147483647
  %58 = and i1 %56, %57
  %59 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %60 = icmp sge i32 %p0, 0
  %61 = icmp slt i32 %p0, %12
  %62 = and i1 %60, %61
  %63 = icmp eq i32 %p0, 0
  %64 = icmp eq i32 %12, 0
  %65 = and i1 %63, %64
  %66 = or i1 %62, %65
  %67 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %68 = extractvalue %struct.0 %p1, 0
  %69 = call %view.i32 @ilgpu.view.sub(%view.i32 %68, i64 %p3, i64 %12)
  %70 = getelementptr i32, ptr %69, i32 %p0
  %71 = extractvalue %struct.0 %p2, 0
  %72 = getelementptr i32, ptr %71, i32 %p0
  %73 = extractvalue %struct.0 %p2, 1
  %74 = icmp sge i64 %73, -2147483648
  %75 = icmp sle i64 %73, 2147483647
  %76 = and i1 %74, %75
  %77 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  %78 = icmp sge i32 %p0, 0
  %79 = trunc i64 %73 to i32
  %80 = icmp slt i32 %p0, %79
  %81 = and i1 %78, %80
  %82 = icmp eq i32 %p0, 0
  %83 = icmp eq i32 %79, 0
  %84 = and i1 %82, %83
  %85 = or i1 %81, %84
  %86 = call ptr @ilgpu.string("X_index_out_of_bounds")
  %87 = extractvalue %struct.0 %p2, 0
  %88 = getelementptr i32, ptr %87, i32 %p0
  br i1 %41, label %bb2, label %bb1

bb1:
  call void @ilgpu.debug.assert(i1 %45, ptr %46)
  call void @ilgpu.debug.assert(i1 %54, ptr %55)
  call void @ilgpu.debug.assert(i1 %58, ptr %59)
  call void @ilgpu.debug.assert(i1 %66, ptr %67)
  %89 = load i32, ptr %70
  store i32 %89, ptr %72
  br label %bb3

bb2:
  call void @ilgpu.debug.assert(i1 %76, ptr %77)
  call void @ilgpu.debug.assert(i1 %85, ptr %86)
  store i32 -1, ptr %88
  br label %bb3

bb3:
  ret void

}

