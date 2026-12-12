; stage: AfterBackendTransforms  backend: OpenCL  opt: O1
; module: WarpRadixSortAscendingInt32Kernel  [intptr: i64]

%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @WarpRadixSortAscendingInt32Kernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4) {
entry:
  %0 = icmp sge i64 %p3, -2147483648
  %1 = icmp sle i64 %p3, 2147483647
  %2 = and i1 %0, %1
  %3 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %2, ptr %3)
  %4 = icmp sge i32 %p0, 0
  %5 = trunc i64 %p3 to i32
  %6 = icmp slt i32 %p0, %5
  %7 = and i1 %4, %6
  %8 = icmp eq i32 %p0, 0
  %9 = icmp eq i32 %5, 0
  %10 = and i1 %8, %9
  %11 = or i1 %7, %10
  %12 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %11, ptr %12)
  %13 = getelementptr i32, ptr %p1, i32 %p0
  %14 = load i32, ptr %13
  %15 = xor i32 %14, -2147483648
  %16 = and i32 %15, 3
  %17 = icmp eq i32 %16, 0
  %18 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %17)
  %19 = call i32 @ilgpu.predicate_barrier(i1 %17)
  %20 = icmp eq i32 %16, 1
  %21 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %20)
  %22 = call i32 @ilgpu.predicate_barrier(i1 %20)
  %23 = icmp eq i32 %16, 2
  %24 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %23)
  %25 = call i32 @ilgpu.predicate_barrier(i1 %23)
  %26 = call i32 @ilgpu.group.dim()
  %27 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 %26)
  %28 = call i32 @ilgpu.subgroup.index()
  %29 = shl i32 %28, 4
  %30 = icmp eq i32 %16, 3
  %31 = add i32 %19, %22
  %32 = add i32 %31, %25
  %33 = call i32 @ilgpu.subgroup.lane()
  %34 = add i32 %18, %21
  %35 = add i32 %34, %24
  %36 = sub i32 %33, %35
  %37 = add i32 %32, %36
  %38 = add i32 %31, %24
  %39 = add i32 %19, %21
  %40 = select i1 %20, i32 %39, i32 %18
  %41 = select i1 %23, i32 %38, i32 %40
  %42 = select i1 %30, i32 %37, i32 %41
  %43 = add i32 %29, %42
  %44 = getelementptr i32, ptr %27, i32 %43
  store i32 %14, ptr %44
  call void @ilgpu.barrier.warp()
  %45 = add i32 %29, %33
  %46 = getelementptr i32, ptr %27, i32 %45
  %47 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %48 = xor i32 %47, -2147483648
  %49 = ashr i32 %48, 2
  %50 = and i32 %49, 3
  %51 = icmp eq i32 %50, 0
  %52 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %51)
  %53 = call i32 @ilgpu.predicate_barrier(i1 %51)
  %54 = icmp eq i32 %50, 1
  %55 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %54)
  %56 = call i32 @ilgpu.predicate_barrier(i1 %54)
  %57 = icmp eq i32 %50, 2
  %58 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %57)
  %59 = call i32 @ilgpu.predicate_barrier(i1 %57)
  %60 = icmp eq i32 %50, 3
  %61 = add i32 %53, %56
  %62 = add i32 %61, %59
  %63 = add i32 %52, %55
  %64 = add i32 %63, %58
  %65 = sub i32 %33, %64
  %66 = add i32 %62, %65
  %67 = add i32 %61, %58
  %68 = add i32 %53, %55
  %69 = select i1 %54, i32 %68, i32 %52
  %70 = select i1 %57, i32 %67, i32 %69
  %71 = select i1 %60, i32 %66, i32 %70
  %72 = add i32 %29, %71
  %73 = getelementptr i32, ptr %27, i32 %72
  store i32 %47, ptr %73
  call void @ilgpu.barrier.warp()
  %74 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %75 = xor i32 %74, -2147483648
  %76 = ashr i32 %75, 4
  %77 = and i32 %76, 3
  %78 = icmp eq i32 %77, 0
  %79 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %78)
  %80 = call i32 @ilgpu.predicate_barrier(i1 %78)
  %81 = icmp eq i32 %77, 1
  %82 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %81)
  %83 = call i32 @ilgpu.predicate_barrier(i1 %81)
  %84 = icmp eq i32 %77, 2
  %85 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %84)
  %86 = call i32 @ilgpu.predicate_barrier(i1 %84)
  %87 = icmp eq i32 %77, 3
  %88 = add i32 %80, %83
  %89 = add i32 %88, %86
  %90 = add i32 %79, %82
  %91 = add i32 %90, %85
  %92 = sub i32 %33, %91
  %93 = add i32 %89, %92
  %94 = add i32 %88, %85
  %95 = add i32 %80, %82
  %96 = select i1 %81, i32 %95, i32 %79
  %97 = select i1 %84, i32 %94, i32 %96
  %98 = select i1 %87, i32 %93, i32 %97
  %99 = add i32 %29, %98
  %100 = getelementptr i32, ptr %27, i32 %99
  store i32 %74, ptr %100
  call void @ilgpu.barrier.warp()
  %101 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %102 = xor i32 %101, -2147483648
  %103 = ashr i32 %102, 6
  %104 = and i32 %103, 3
  %105 = icmp eq i32 %104, 0
  %106 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %105)
  %107 = call i32 @ilgpu.predicate_barrier(i1 %105)
  %108 = icmp eq i32 %104, 1
  %109 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %108)
  %110 = call i32 @ilgpu.predicate_barrier(i1 %108)
  %111 = icmp eq i32 %104, 2
  %112 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %111)
  %113 = call i32 @ilgpu.predicate_barrier(i1 %111)
  %114 = icmp eq i32 %104, 3
  %115 = add i32 %107, %110
  %116 = add i32 %115, %113
  %117 = add i32 %106, %109
  %118 = add i32 %117, %112
  %119 = sub i32 %33, %118
  %120 = add i32 %116, %119
  %121 = add i32 %115, %112
  %122 = add i32 %107, %109
  %123 = select i1 %108, i32 %122, i32 %106
  %124 = select i1 %111, i32 %121, i32 %123
  %125 = select i1 %114, i32 %120, i32 %124
  %126 = add i32 %29, %125
  %127 = getelementptr i32, ptr %27, i32 %126
  store i32 %101, ptr %127
  call void @ilgpu.barrier.warp()
  %128 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %129 = xor i32 %128, -2147483648
  %130 = ashr i32 %129, 8
  %131 = and i32 %130, 3
  %132 = icmp eq i32 %131, 0
  %133 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %132)
  %134 = call i32 @ilgpu.predicate_barrier(i1 %132)
  %135 = icmp eq i32 %131, 1
  %136 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %135)
  %137 = call i32 @ilgpu.predicate_barrier(i1 %135)
  %138 = icmp eq i32 %131, 2
  %139 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %138)
  %140 = call i32 @ilgpu.predicate_barrier(i1 %138)
  %141 = icmp eq i32 %131, 3
  %142 = add i32 %134, %137
  %143 = add i32 %142, %140
  %144 = add i32 %133, %136
  %145 = add i32 %144, %139
  %146 = sub i32 %33, %145
  %147 = add i32 %143, %146
  %148 = add i32 %142, %139
  %149 = add i32 %134, %136
  %150 = select i1 %135, i32 %149, i32 %133
  %151 = select i1 %138, i32 %148, i32 %150
  %152 = select i1 %141, i32 %147, i32 %151
  %153 = add i32 %29, %152
  %154 = getelementptr i32, ptr %27, i32 %153
  store i32 %128, ptr %154
  call void @ilgpu.barrier.warp()
  %155 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %156 = xor i32 %155, -2147483648
  %157 = ashr i32 %156, 10
  %158 = and i32 %157, 3
  %159 = icmp eq i32 %158, 0
  %160 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %159)
  %161 = call i32 @ilgpu.predicate_barrier(i1 %159)
  %162 = icmp eq i32 %158, 1
  %163 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %162)
  %164 = call i32 @ilgpu.predicate_barrier(i1 %162)
  %165 = icmp eq i32 %158, 2
  %166 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %165)
  %167 = call i32 @ilgpu.predicate_barrier(i1 %165)
  %168 = icmp eq i32 %158, 3
  %169 = add i32 %161, %164
  %170 = add i32 %169, %167
  %171 = add i32 %160, %163
  %172 = add i32 %171, %166
  %173 = sub i32 %33, %172
  %174 = add i32 %170, %173
  %175 = add i32 %169, %166
  %176 = add i32 %161, %163
  %177 = select i1 %162, i32 %176, i32 %160
  %178 = select i1 %165, i32 %175, i32 %177
  %179 = select i1 %168, i32 %174, i32 %178
  %180 = add i32 %29, %179
  %181 = getelementptr i32, ptr %27, i32 %180
  store i32 %155, ptr %181
  call void @ilgpu.barrier.warp()
  %182 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %183 = xor i32 %182, -2147483648
  %184 = ashr i32 %183, 12
  %185 = and i32 %184, 3
  %186 = icmp eq i32 %185, 0
  %187 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %186)
  %188 = call i32 @ilgpu.predicate_barrier(i1 %186)
  %189 = icmp eq i32 %185, 1
  %190 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %189)
  %191 = call i32 @ilgpu.predicate_barrier(i1 %189)
  %192 = icmp eq i32 %185, 2
  %193 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %192)
  %194 = call i32 @ilgpu.predicate_barrier(i1 %192)
  %195 = icmp eq i32 %185, 3
  %196 = add i32 %188, %191
  %197 = add i32 %196, %194
  %198 = add i32 %187, %190
  %199 = add i32 %198, %193
  %200 = sub i32 %33, %199
  %201 = add i32 %197, %200
  %202 = add i32 %196, %193
  %203 = add i32 %188, %190
  %204 = select i1 %189, i32 %203, i32 %187
  %205 = select i1 %192, i32 %202, i32 %204
  %206 = select i1 %195, i32 %201, i32 %205
  %207 = add i32 %29, %206
  %208 = getelementptr i32, ptr %27, i32 %207
  store i32 %182, ptr %208
  call void @ilgpu.barrier.warp()
  %209 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %210 = xor i32 %209, -2147483648
  %211 = ashr i32 %210, 14
  %212 = and i32 %211, 3
  %213 = icmp eq i32 %212, 0
  %214 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %213)
  %215 = call i32 @ilgpu.predicate_barrier(i1 %213)
  %216 = icmp eq i32 %212, 1
  %217 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %216)
  %218 = call i32 @ilgpu.predicate_barrier(i1 %216)
  %219 = icmp eq i32 %212, 2
  %220 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %219)
  %221 = call i32 @ilgpu.predicate_barrier(i1 %219)
  %222 = icmp eq i32 %212, 3
  %223 = add i32 %215, %218
  %224 = add i32 %223, %221
  %225 = add i32 %214, %217
  %226 = add i32 %225, %220
  %227 = sub i32 %33, %226
  %228 = add i32 %224, %227
  %229 = add i32 %223, %220
  %230 = add i32 %215, %217
  %231 = select i1 %216, i32 %230, i32 %214
  %232 = select i1 %219, i32 %229, i32 %231
  %233 = select i1 %222, i32 %228, i32 %232
  %234 = add i32 %29, %233
  %235 = getelementptr i32, ptr %27, i32 %234
  store i32 %209, ptr %235
  call void @ilgpu.barrier.warp()
  %236 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %237 = xor i32 %236, -2147483648
  %238 = ashr i32 %237, 16
  %239 = and i32 %238, 3
  %240 = icmp eq i32 %239, 0
  %241 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %240)
  %242 = call i32 @ilgpu.predicate_barrier(i1 %240)
  %243 = icmp eq i32 %239, 1
  %244 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %243)
  %245 = call i32 @ilgpu.predicate_barrier(i1 %243)
  %246 = icmp eq i32 %239, 2
  %247 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %246)
  %248 = call i32 @ilgpu.predicate_barrier(i1 %246)
  %249 = icmp eq i32 %239, 3
  %250 = add i32 %242, %245
  %251 = add i32 %250, %248
  %252 = add i32 %241, %244
  %253 = add i32 %252, %247
  %254 = sub i32 %33, %253
  %255 = add i32 %251, %254
  %256 = add i32 %250, %247
  %257 = add i32 %242, %244
  %258 = select i1 %243, i32 %257, i32 %241
  %259 = select i1 %246, i32 %256, i32 %258
  %260 = select i1 %249, i32 %255, i32 %259
  %261 = add i32 %29, %260
  %262 = getelementptr i32, ptr %27, i32 %261
  store i32 %236, ptr %262
  call void @ilgpu.barrier.warp()
  %263 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %264 = xor i32 %263, -2147483648
  %265 = ashr i32 %264, 18
  %266 = and i32 %265, 3
  %267 = icmp eq i32 %266, 0
  %268 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %267)
  %269 = call i32 @ilgpu.predicate_barrier(i1 %267)
  %270 = icmp eq i32 %266, 1
  %271 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %270)
  %272 = call i32 @ilgpu.predicate_barrier(i1 %270)
  %273 = icmp eq i32 %266, 2
  %274 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %273)
  %275 = call i32 @ilgpu.predicate_barrier(i1 %273)
  %276 = icmp eq i32 %266, 3
  %277 = add i32 %269, %272
  %278 = add i32 %277, %275
  %279 = add i32 %268, %271
  %280 = add i32 %279, %274
  %281 = sub i32 %33, %280
  %282 = add i32 %278, %281
  %283 = add i32 %277, %274
  %284 = add i32 %269, %271
  %285 = select i1 %270, i32 %284, i32 %268
  %286 = select i1 %273, i32 %283, i32 %285
  %287 = select i1 %276, i32 %282, i32 %286
  %288 = add i32 %29, %287
  %289 = getelementptr i32, ptr %27, i32 %288
  store i32 %263, ptr %289
  call void @ilgpu.barrier.warp()
  %290 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %291 = xor i32 %290, -2147483648
  %292 = ashr i32 %291, 20
  %293 = and i32 %292, 3
  %294 = icmp eq i32 %293, 0
  %295 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %294)
  %296 = call i32 @ilgpu.predicate_barrier(i1 %294)
  %297 = icmp eq i32 %293, 1
  %298 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %297)
  %299 = call i32 @ilgpu.predicate_barrier(i1 %297)
  %300 = icmp eq i32 %293, 2
  %301 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %300)
  %302 = call i32 @ilgpu.predicate_barrier(i1 %300)
  %303 = icmp eq i32 %293, 3
  %304 = add i32 %296, %299
  %305 = add i32 %304, %302
  %306 = add i32 %295, %298
  %307 = add i32 %306, %301
  %308 = sub i32 %33, %307
  %309 = add i32 %305, %308
  %310 = add i32 %304, %301
  %311 = add i32 %296, %298
  %312 = select i1 %297, i32 %311, i32 %295
  %313 = select i1 %300, i32 %310, i32 %312
  %314 = select i1 %303, i32 %309, i32 %313
  %315 = add i32 %29, %314
  %316 = getelementptr i32, ptr %27, i32 %315
  store i32 %290, ptr %316
  call void @ilgpu.barrier.warp()
  %317 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %318 = xor i32 %317, -2147483648
  %319 = ashr i32 %318, 22
  %320 = and i32 %319, 3
  %321 = icmp eq i32 %320, 0
  %322 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %321)
  %323 = call i32 @ilgpu.predicate_barrier(i1 %321)
  %324 = icmp eq i32 %320, 1
  %325 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %324)
  %326 = call i32 @ilgpu.predicate_barrier(i1 %324)
  %327 = icmp eq i32 %320, 2
  %328 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %327)
  %329 = call i32 @ilgpu.predicate_barrier(i1 %327)
  %330 = icmp eq i32 %320, 3
  %331 = add i32 %323, %326
  %332 = add i32 %331, %329
  %333 = add i32 %322, %325
  %334 = add i32 %333, %328
  %335 = sub i32 %33, %334
  %336 = add i32 %332, %335
  %337 = add i32 %331, %328
  %338 = add i32 %323, %325
  %339 = select i1 %324, i32 %338, i32 %322
  %340 = select i1 %327, i32 %337, i32 %339
  %341 = select i1 %330, i32 %336, i32 %340
  %342 = add i32 %29, %341
  %343 = getelementptr i32, ptr %27, i32 %342
  store i32 %317, ptr %343
  call void @ilgpu.barrier.warp()
  %344 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %345 = xor i32 %344, -2147483648
  %346 = ashr i32 %345, 24
  %347 = and i32 %346, 3
  %348 = icmp eq i32 %347, 0
  %349 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %348)
  %350 = call i32 @ilgpu.predicate_barrier(i1 %348)
  %351 = icmp eq i32 %347, 1
  %352 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %351)
  %353 = call i32 @ilgpu.predicate_barrier(i1 %351)
  %354 = icmp eq i32 %347, 2
  %355 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %354)
  %356 = call i32 @ilgpu.predicate_barrier(i1 %354)
  %357 = icmp eq i32 %347, 3
  %358 = add i32 %350, %353
  %359 = add i32 %358, %356
  %360 = add i32 %349, %352
  %361 = add i32 %360, %355
  %362 = sub i32 %33, %361
  %363 = add i32 %359, %362
  %364 = add i32 %358, %355
  %365 = add i32 %350, %352
  %366 = select i1 %351, i32 %365, i32 %349
  %367 = select i1 %354, i32 %364, i32 %366
  %368 = select i1 %357, i32 %363, i32 %367
  %369 = add i32 %29, %368
  %370 = getelementptr i32, ptr %27, i32 %369
  store i32 %344, ptr %370
  call void @ilgpu.barrier.warp()
  %371 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %372 = xor i32 %371, -2147483648
  %373 = ashr i32 %372, 26
  %374 = and i32 %373, 3
  %375 = icmp eq i32 %374, 0
  %376 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %375)
  %377 = call i32 @ilgpu.predicate_barrier(i1 %375)
  %378 = icmp eq i32 %374, 1
  %379 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %378)
  %380 = call i32 @ilgpu.predicate_barrier(i1 %378)
  %381 = icmp eq i32 %374, 2
  %382 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %381)
  %383 = call i32 @ilgpu.predicate_barrier(i1 %381)
  %384 = icmp eq i32 %374, 3
  %385 = add i32 %377, %380
  %386 = add i32 %385, %383
  %387 = add i32 %376, %379
  %388 = add i32 %387, %382
  %389 = sub i32 %33, %388
  %390 = add i32 %386, %389
  %391 = add i32 %385, %382
  %392 = add i32 %377, %379
  %393 = select i1 %378, i32 %392, i32 %376
  %394 = select i1 %381, i32 %391, i32 %393
  %395 = select i1 %384, i32 %390, i32 %394
  %396 = add i32 %29, %395
  %397 = getelementptr i32, ptr %27, i32 %396
  store i32 %371, ptr %397
  call void @ilgpu.barrier.warp()
  %398 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %399 = xor i32 %398, -2147483648
  %400 = ashr i32 %399, 28
  %401 = and i32 %400, 3
  %402 = icmp eq i32 %401, 0
  %403 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %402)
  %404 = call i32 @ilgpu.predicate_barrier(i1 %402)
  %405 = icmp eq i32 %401, 1
  %406 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %405)
  %407 = call i32 @ilgpu.predicate_barrier(i1 %405)
  %408 = icmp eq i32 %401, 2
  %409 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %408)
  %410 = call i32 @ilgpu.predicate_barrier(i1 %408)
  %411 = icmp eq i32 %401, 3
  %412 = add i32 %404, %407
  %413 = add i32 %412, %410
  %414 = add i32 %403, %406
  %415 = add i32 %414, %409
  %416 = sub i32 %33, %415
  %417 = add i32 %413, %416
  %418 = add i32 %412, %409
  %419 = add i32 %404, %406
  %420 = select i1 %405, i32 %419, i32 %403
  %421 = select i1 %408, i32 %418, i32 %420
  %422 = select i1 %411, i32 %417, i32 %421
  %423 = add i32 %29, %422
  %424 = getelementptr i32, ptr %27, i32 %423
  store i32 %398, ptr %424
  call void @ilgpu.barrier.warp()
  %425 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %426 = xor i32 %425, -2147483648
  %427 = ashr i32 %426, 30
  %428 = and i32 %427, 3
  %429 = icmp eq i32 %428, 0
  %430 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %429)
  %431 = call i32 @ilgpu.predicate_barrier(i1 %429)
  %432 = icmp eq i32 %428, 1
  %433 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %432)
  %434 = call i32 @ilgpu.predicate_barrier(i1 %432)
  %435 = icmp eq i32 %428, 2
  %436 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %435)
  %437 = call i32 @ilgpu.predicate_barrier(i1 %435)
  %438 = icmp eq i32 %428, 3
  %439 = add i32 %431, %434
  %440 = add i32 %439, %437
  %441 = add i32 %430, %433
  %442 = add i32 %441, %436
  %443 = sub i32 %33, %442
  %444 = add i32 %440, %443
  %445 = add i32 %439, %436
  %446 = add i32 %431, %433
  %447 = select i1 %432, i32 %446, i32 %430
  %448 = select i1 %435, i32 %445, i32 %447
  %449 = select i1 %438, i32 %444, i32 %448
  %450 = add i32 %29, %449
  %451 = getelementptr i32, ptr %27, i32 %450
  store i32 %425, ptr %451
  call void @ilgpu.barrier.warp()
  %452 = load i32, ptr %46
  call void @ilgpu.barrier.warp()
  %453 = icmp sge i64 %p3, -2147483648
  %454 = icmp sle i64 %p3, 2147483647
  %455 = and i1 %453, %454
  %456 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %455, ptr %456)
  %457 = icmp sge i32 %p0, 0
  %458 = trunc i64 %p3 to i32
  %459 = icmp slt i32 %p0, %458
  %460 = and i1 %457, %459
  %461 = icmp eq i32 %p0, 0
  %462 = icmp eq i32 %458, 0
  %463 = and i1 %461, %462
  %464 = or i1 %460, %463
  %465 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %464, ptr %465)
  %466 = getelementptr i32, ptr %p1, i32 %p0
  store i32 %452, ptr %466
  ret void

}

