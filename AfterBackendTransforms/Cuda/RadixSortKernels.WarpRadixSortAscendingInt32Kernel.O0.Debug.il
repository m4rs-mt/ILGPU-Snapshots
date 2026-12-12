; stage: AfterBackendTransforms  backend: Cuda  opt: O0
; module: WarpRadixSortAscendingInt32Kernel  [intptr: i64]

%struct.0 = type { ptr<i32>, i64 }
%struct.1 = type { ptr<i32>, i64, i64, i8 }
%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @WarpRadixSortAscendingInt32Kernel(i32 %p0, %struct.1 %p1) {
entry:
  %0 = extractvalue %struct.1 %p1, 2
  %1 = icmp sge i64 %0, -2147483648
  %2 = icmp sle i64 %0, 2147483647
  %3 = and i1 %1, %2
  %4 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %3, ptr %4)
  %5 = icmp sge i32 %p0, 0
  %6 = trunc i64 %0 to i32
  %7 = icmp slt i32 %p0, %6
  %8 = and i1 %5, %7
  %9 = icmp eq i32 %p0, 0
  %10 = icmp eq i32 %6, 0
  %11 = and i1 %9, %10
  %12 = or i1 %8, %11
  %13 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %12, ptr %13)
  %14 = extractvalue %struct.1 %p1, 0 [Span: 2]
  %15 = extractvalue %struct.0 %14, 0
  %16 = getelementptr i32, ptr %15, i32 %p0
  %17 = load i32, ptr %16
  %18 = xor i32 %17, -2147483648
  %19 = and i32 %18, 3
  %20 = icmp eq i32 %19, 0
  %21 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %20)
  %22 = call i32 @ilgpu.predicate_barrier(i1 %20)
  %23 = icmp eq i32 %19, 1
  %24 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %23)
  %25 = call i32 @ilgpu.predicate_barrier(i1 %23)
  %26 = icmp eq i32 %19, 2
  %27 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %26)
  %28 = call i32 @ilgpu.predicate_barrier(i1 %26)
  %29 = call i32 @ilgpu.group.dim()
  %30 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 %29)
  %31 = call i32 @ilgpu.subgroup.index()
  %32 = shl i32 %31, 5
  %33 = icmp eq i32 %19, 3
  %34 = add i32 %22, %25
  %35 = add i32 %34, %28
  %36 = call i32 @ilgpu.subgroup.lane()
  %37 = add i32 %21, %24
  %38 = add i32 %37, %27
  %39 = sub i32 %36, %38
  %40 = add i32 %35, %39
  %41 = add i32 %34, %27
  %42 = add i32 %22, %24
  %43 = select i1 %23, i32 %42, i32 %21
  %44 = select i1 %26, i32 %41, i32 %43
  %45 = select i1 %33, i32 %40, i32 %44
  %46 = add i32 %32, %45
  %47 = getelementptr i32, ptr %30, i32 %46
  store i32 %17, ptr %47
  call void @ilgpu.barrier.warp()
  %48 = add i32 %32, %36
  %49 = getelementptr i32, ptr %30, i32 %48
  %50 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %51 = xor i32 %50, -2147483648
  %52 = ashr i32 %51, 2
  %53 = and i32 %52, 3
  %54 = icmp eq i32 %53, 0
  %55 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %54)
  %56 = call i32 @ilgpu.predicate_barrier(i1 %54)
  %57 = icmp eq i32 %53, 1
  %58 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %57)
  %59 = call i32 @ilgpu.predicate_barrier(i1 %57)
  %60 = icmp eq i32 %53, 2
  %61 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %60)
  %62 = call i32 @ilgpu.predicate_barrier(i1 %60)
  %63 = icmp eq i32 %53, 3
  %64 = add i32 %56, %59
  %65 = add i32 %64, %62
  %66 = add i32 %55, %58
  %67 = add i32 %66, %61
  %68 = sub i32 %36, %67
  %69 = add i32 %65, %68
  %70 = add i32 %64, %61
  %71 = add i32 %56, %58
  %72 = select i1 %57, i32 %71, i32 %55
  %73 = select i1 %60, i32 %70, i32 %72
  %74 = select i1 %63, i32 %69, i32 %73
  %75 = add i32 %32, %74
  %76 = getelementptr i32, ptr %30, i32 %75
  store i32 %50, ptr %76
  call void @ilgpu.barrier.warp()
  %77 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %78 = xor i32 %77, -2147483648
  %79 = ashr i32 %78, 4
  %80 = and i32 %79, 3
  %81 = icmp eq i32 %80, 0
  %82 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %81)
  %83 = call i32 @ilgpu.predicate_barrier(i1 %81)
  %84 = icmp eq i32 %80, 1
  %85 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %84)
  %86 = call i32 @ilgpu.predicate_barrier(i1 %84)
  %87 = icmp eq i32 %80, 2
  %88 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %87)
  %89 = call i32 @ilgpu.predicate_barrier(i1 %87)
  %90 = icmp eq i32 %80, 3
  %91 = add i32 %83, %86
  %92 = add i32 %91, %89
  %93 = add i32 %82, %85
  %94 = add i32 %93, %88
  %95 = sub i32 %36, %94
  %96 = add i32 %92, %95
  %97 = add i32 %91, %88
  %98 = add i32 %83, %85
  %99 = select i1 %84, i32 %98, i32 %82
  %100 = select i1 %87, i32 %97, i32 %99
  %101 = select i1 %90, i32 %96, i32 %100
  %102 = add i32 %32, %101
  %103 = getelementptr i32, ptr %30, i32 %102
  store i32 %77, ptr %103
  call void @ilgpu.barrier.warp()
  %104 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %105 = xor i32 %104, -2147483648
  %106 = ashr i32 %105, 6
  %107 = and i32 %106, 3
  %108 = icmp eq i32 %107, 0
  %109 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %108)
  %110 = call i32 @ilgpu.predicate_barrier(i1 %108)
  %111 = icmp eq i32 %107, 1
  %112 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %111)
  %113 = call i32 @ilgpu.predicate_barrier(i1 %111)
  %114 = icmp eq i32 %107, 2
  %115 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %114)
  %116 = call i32 @ilgpu.predicate_barrier(i1 %114)
  %117 = icmp eq i32 %107, 3
  %118 = add i32 %110, %113
  %119 = add i32 %118, %116
  %120 = add i32 %109, %112
  %121 = add i32 %120, %115
  %122 = sub i32 %36, %121
  %123 = add i32 %119, %122
  %124 = add i32 %118, %115
  %125 = add i32 %110, %112
  %126 = select i1 %111, i32 %125, i32 %109
  %127 = select i1 %114, i32 %124, i32 %126
  %128 = select i1 %117, i32 %123, i32 %127
  %129 = add i32 %32, %128
  %130 = getelementptr i32, ptr %30, i32 %129
  store i32 %104, ptr %130
  call void @ilgpu.barrier.warp()
  %131 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %132 = xor i32 %131, -2147483648
  %133 = ashr i32 %132, 8
  %134 = and i32 %133, 3
  %135 = icmp eq i32 %134, 0
  %136 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %135)
  %137 = call i32 @ilgpu.predicate_barrier(i1 %135)
  %138 = icmp eq i32 %134, 1
  %139 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %138)
  %140 = call i32 @ilgpu.predicate_barrier(i1 %138)
  %141 = icmp eq i32 %134, 2
  %142 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %141)
  %143 = call i32 @ilgpu.predicate_barrier(i1 %141)
  %144 = icmp eq i32 %134, 3
  %145 = add i32 %137, %140
  %146 = add i32 %145, %143
  %147 = add i32 %136, %139
  %148 = add i32 %147, %142
  %149 = sub i32 %36, %148
  %150 = add i32 %146, %149
  %151 = add i32 %145, %142
  %152 = add i32 %137, %139
  %153 = select i1 %138, i32 %152, i32 %136
  %154 = select i1 %141, i32 %151, i32 %153
  %155 = select i1 %144, i32 %150, i32 %154
  %156 = add i32 %32, %155
  %157 = getelementptr i32, ptr %30, i32 %156
  store i32 %131, ptr %157
  call void @ilgpu.barrier.warp()
  %158 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %159 = xor i32 %158, -2147483648
  %160 = ashr i32 %159, 10
  %161 = and i32 %160, 3
  %162 = icmp eq i32 %161, 0
  %163 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %162)
  %164 = call i32 @ilgpu.predicate_barrier(i1 %162)
  %165 = icmp eq i32 %161, 1
  %166 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %165)
  %167 = call i32 @ilgpu.predicate_barrier(i1 %165)
  %168 = icmp eq i32 %161, 2
  %169 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %168)
  %170 = call i32 @ilgpu.predicate_barrier(i1 %168)
  %171 = icmp eq i32 %161, 3
  %172 = add i32 %164, %167
  %173 = add i32 %172, %170
  %174 = add i32 %163, %166
  %175 = add i32 %174, %169
  %176 = sub i32 %36, %175
  %177 = add i32 %173, %176
  %178 = add i32 %172, %169
  %179 = add i32 %164, %166
  %180 = select i1 %165, i32 %179, i32 %163
  %181 = select i1 %168, i32 %178, i32 %180
  %182 = select i1 %171, i32 %177, i32 %181
  %183 = add i32 %32, %182
  %184 = getelementptr i32, ptr %30, i32 %183
  store i32 %158, ptr %184
  call void @ilgpu.barrier.warp()
  %185 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %186 = xor i32 %185, -2147483648
  %187 = ashr i32 %186, 12
  %188 = and i32 %187, 3
  %189 = icmp eq i32 %188, 0
  %190 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %189)
  %191 = call i32 @ilgpu.predicate_barrier(i1 %189)
  %192 = icmp eq i32 %188, 1
  %193 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %192)
  %194 = call i32 @ilgpu.predicate_barrier(i1 %192)
  %195 = icmp eq i32 %188, 2
  %196 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %195)
  %197 = call i32 @ilgpu.predicate_barrier(i1 %195)
  %198 = icmp eq i32 %188, 3
  %199 = add i32 %191, %194
  %200 = add i32 %199, %197
  %201 = add i32 %190, %193
  %202 = add i32 %201, %196
  %203 = sub i32 %36, %202
  %204 = add i32 %200, %203
  %205 = add i32 %199, %196
  %206 = add i32 %191, %193
  %207 = select i1 %192, i32 %206, i32 %190
  %208 = select i1 %195, i32 %205, i32 %207
  %209 = select i1 %198, i32 %204, i32 %208
  %210 = add i32 %32, %209
  %211 = getelementptr i32, ptr %30, i32 %210
  store i32 %185, ptr %211
  call void @ilgpu.barrier.warp()
  %212 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %213 = xor i32 %212, -2147483648
  %214 = ashr i32 %213, 14
  %215 = and i32 %214, 3
  %216 = icmp eq i32 %215, 0
  %217 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %216)
  %218 = call i32 @ilgpu.predicate_barrier(i1 %216)
  %219 = icmp eq i32 %215, 1
  %220 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %219)
  %221 = call i32 @ilgpu.predicate_barrier(i1 %219)
  %222 = icmp eq i32 %215, 2
  %223 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %222)
  %224 = call i32 @ilgpu.predicate_barrier(i1 %222)
  %225 = icmp eq i32 %215, 3
  %226 = add i32 %218, %221
  %227 = add i32 %226, %224
  %228 = add i32 %217, %220
  %229 = add i32 %228, %223
  %230 = sub i32 %36, %229
  %231 = add i32 %227, %230
  %232 = add i32 %226, %223
  %233 = add i32 %218, %220
  %234 = select i1 %219, i32 %233, i32 %217
  %235 = select i1 %222, i32 %232, i32 %234
  %236 = select i1 %225, i32 %231, i32 %235
  %237 = add i32 %32, %236
  %238 = getelementptr i32, ptr %30, i32 %237
  store i32 %212, ptr %238
  call void @ilgpu.barrier.warp()
  %239 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %240 = xor i32 %239, -2147483648
  %241 = ashr i32 %240, 16
  %242 = and i32 %241, 3
  %243 = icmp eq i32 %242, 0
  %244 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %243)
  %245 = call i32 @ilgpu.predicate_barrier(i1 %243)
  %246 = icmp eq i32 %242, 1
  %247 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %246)
  %248 = call i32 @ilgpu.predicate_barrier(i1 %246)
  %249 = icmp eq i32 %242, 2
  %250 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %249)
  %251 = call i32 @ilgpu.predicate_barrier(i1 %249)
  %252 = icmp eq i32 %242, 3
  %253 = add i32 %245, %248
  %254 = add i32 %253, %251
  %255 = add i32 %244, %247
  %256 = add i32 %255, %250
  %257 = sub i32 %36, %256
  %258 = add i32 %254, %257
  %259 = add i32 %253, %250
  %260 = add i32 %245, %247
  %261 = select i1 %246, i32 %260, i32 %244
  %262 = select i1 %249, i32 %259, i32 %261
  %263 = select i1 %252, i32 %258, i32 %262
  %264 = add i32 %32, %263
  %265 = getelementptr i32, ptr %30, i32 %264
  store i32 %239, ptr %265
  call void @ilgpu.barrier.warp()
  %266 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %267 = xor i32 %266, -2147483648
  %268 = ashr i32 %267, 18
  %269 = and i32 %268, 3
  %270 = icmp eq i32 %269, 0
  %271 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %270)
  %272 = call i32 @ilgpu.predicate_barrier(i1 %270)
  %273 = icmp eq i32 %269, 1
  %274 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %273)
  %275 = call i32 @ilgpu.predicate_barrier(i1 %273)
  %276 = icmp eq i32 %269, 2
  %277 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %276)
  %278 = call i32 @ilgpu.predicate_barrier(i1 %276)
  %279 = icmp eq i32 %269, 3
  %280 = add i32 %272, %275
  %281 = add i32 %280, %278
  %282 = add i32 %271, %274
  %283 = add i32 %282, %277
  %284 = sub i32 %36, %283
  %285 = add i32 %281, %284
  %286 = add i32 %280, %277
  %287 = add i32 %272, %274
  %288 = select i1 %273, i32 %287, i32 %271
  %289 = select i1 %276, i32 %286, i32 %288
  %290 = select i1 %279, i32 %285, i32 %289
  %291 = add i32 %32, %290
  %292 = getelementptr i32, ptr %30, i32 %291
  store i32 %266, ptr %292
  call void @ilgpu.barrier.warp()
  %293 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %294 = xor i32 %293, -2147483648
  %295 = ashr i32 %294, 20
  %296 = and i32 %295, 3
  %297 = icmp eq i32 %296, 0
  %298 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %297)
  %299 = call i32 @ilgpu.predicate_barrier(i1 %297)
  %300 = icmp eq i32 %296, 1
  %301 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %300)
  %302 = call i32 @ilgpu.predicate_barrier(i1 %300)
  %303 = icmp eq i32 %296, 2
  %304 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %303)
  %305 = call i32 @ilgpu.predicate_barrier(i1 %303)
  %306 = icmp eq i32 %296, 3
  %307 = add i32 %299, %302
  %308 = add i32 %307, %305
  %309 = add i32 %298, %301
  %310 = add i32 %309, %304
  %311 = sub i32 %36, %310
  %312 = add i32 %308, %311
  %313 = add i32 %307, %304
  %314 = add i32 %299, %301
  %315 = select i1 %300, i32 %314, i32 %298
  %316 = select i1 %303, i32 %313, i32 %315
  %317 = select i1 %306, i32 %312, i32 %316
  %318 = add i32 %32, %317
  %319 = getelementptr i32, ptr %30, i32 %318
  store i32 %293, ptr %319
  call void @ilgpu.barrier.warp()
  %320 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %321 = xor i32 %320, -2147483648
  %322 = ashr i32 %321, 22
  %323 = and i32 %322, 3
  %324 = icmp eq i32 %323, 0
  %325 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %324)
  %326 = call i32 @ilgpu.predicate_barrier(i1 %324)
  %327 = icmp eq i32 %323, 1
  %328 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %327)
  %329 = call i32 @ilgpu.predicate_barrier(i1 %327)
  %330 = icmp eq i32 %323, 2
  %331 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %330)
  %332 = call i32 @ilgpu.predicate_barrier(i1 %330)
  %333 = icmp eq i32 %323, 3
  %334 = add i32 %326, %329
  %335 = add i32 %334, %332
  %336 = add i32 %325, %328
  %337 = add i32 %336, %331
  %338 = sub i32 %36, %337
  %339 = add i32 %335, %338
  %340 = add i32 %334, %331
  %341 = add i32 %326, %328
  %342 = select i1 %327, i32 %341, i32 %325
  %343 = select i1 %330, i32 %340, i32 %342
  %344 = select i1 %333, i32 %339, i32 %343
  %345 = add i32 %32, %344
  %346 = getelementptr i32, ptr %30, i32 %345
  store i32 %320, ptr %346
  call void @ilgpu.barrier.warp()
  %347 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %348 = xor i32 %347, -2147483648
  %349 = ashr i32 %348, 24
  %350 = and i32 %349, 3
  %351 = icmp eq i32 %350, 0
  %352 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %351)
  %353 = call i32 @ilgpu.predicate_barrier(i1 %351)
  %354 = icmp eq i32 %350, 1
  %355 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %354)
  %356 = call i32 @ilgpu.predicate_barrier(i1 %354)
  %357 = icmp eq i32 %350, 2
  %358 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %357)
  %359 = call i32 @ilgpu.predicate_barrier(i1 %357)
  %360 = icmp eq i32 %350, 3
  %361 = add i32 %353, %356
  %362 = add i32 %361, %359
  %363 = add i32 %352, %355
  %364 = add i32 %363, %358
  %365 = sub i32 %36, %364
  %366 = add i32 %362, %365
  %367 = add i32 %361, %358
  %368 = add i32 %353, %355
  %369 = select i1 %354, i32 %368, i32 %352
  %370 = select i1 %357, i32 %367, i32 %369
  %371 = select i1 %360, i32 %366, i32 %370
  %372 = add i32 %32, %371
  %373 = getelementptr i32, ptr %30, i32 %372
  store i32 %347, ptr %373
  call void @ilgpu.barrier.warp()
  %374 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %375 = xor i32 %374, -2147483648
  %376 = ashr i32 %375, 26
  %377 = and i32 %376, 3
  %378 = icmp eq i32 %377, 0
  %379 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %378)
  %380 = call i32 @ilgpu.predicate_barrier(i1 %378)
  %381 = icmp eq i32 %377, 1
  %382 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %381)
  %383 = call i32 @ilgpu.predicate_barrier(i1 %381)
  %384 = icmp eq i32 %377, 2
  %385 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %384)
  %386 = call i32 @ilgpu.predicate_barrier(i1 %384)
  %387 = icmp eq i32 %377, 3
  %388 = add i32 %380, %383
  %389 = add i32 %388, %386
  %390 = add i32 %379, %382
  %391 = add i32 %390, %385
  %392 = sub i32 %36, %391
  %393 = add i32 %389, %392
  %394 = add i32 %388, %385
  %395 = add i32 %380, %382
  %396 = select i1 %381, i32 %395, i32 %379
  %397 = select i1 %384, i32 %394, i32 %396
  %398 = select i1 %387, i32 %393, i32 %397
  %399 = add i32 %32, %398
  %400 = getelementptr i32, ptr %30, i32 %399
  store i32 %374, ptr %400
  call void @ilgpu.barrier.warp()
  %401 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %402 = xor i32 %401, -2147483648
  %403 = ashr i32 %402, 28
  %404 = and i32 %403, 3
  %405 = icmp eq i32 %404, 0
  %406 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %405)
  %407 = call i32 @ilgpu.predicate_barrier(i1 %405)
  %408 = icmp eq i32 %404, 1
  %409 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %408)
  %410 = call i32 @ilgpu.predicate_barrier(i1 %408)
  %411 = icmp eq i32 %404, 2
  %412 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %411)
  %413 = call i32 @ilgpu.predicate_barrier(i1 %411)
  %414 = icmp eq i32 %404, 3
  %415 = add i32 %407, %410
  %416 = add i32 %415, %413
  %417 = add i32 %406, %409
  %418 = add i32 %417, %412
  %419 = sub i32 %36, %418
  %420 = add i32 %416, %419
  %421 = add i32 %415, %412
  %422 = add i32 %407, %409
  %423 = select i1 %408, i32 %422, i32 %406
  %424 = select i1 %411, i32 %421, i32 %423
  %425 = select i1 %414, i32 %420, i32 %424
  %426 = add i32 %32, %425
  %427 = getelementptr i32, ptr %30, i32 %426
  store i32 %401, ptr %427
  call void @ilgpu.barrier.warp()
  %428 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %429 = xor i32 %428, -2147483648
  %430 = ashr i32 %429, 30
  %431 = and i32 %430, 3
  %432 = icmp eq i32 %431, 0
  %433 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %432)
  %434 = call i32 @ilgpu.predicate_barrier(i1 %432)
  %435 = icmp eq i32 %431, 1
  %436 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %435)
  %437 = call i32 @ilgpu.predicate_barrier(i1 %435)
  %438 = icmp eq i32 %431, 2
  %439 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %438)
  %440 = call i32 @ilgpu.predicate_barrier(i1 %438)
  %441 = icmp eq i32 %431, 3
  %442 = add i32 %434, %437
  %443 = add i32 %442, %440
  %444 = add i32 %433, %436
  %445 = add i32 %444, %439
  %446 = sub i32 %36, %445
  %447 = add i32 %443, %446
  %448 = add i32 %442, %439
  %449 = add i32 %434, %436
  %450 = select i1 %435, i32 %449, i32 %433
  %451 = select i1 %438, i32 %448, i32 %450
  %452 = select i1 %441, i32 %447, i32 %451
  %453 = add i32 %32, %452
  %454 = getelementptr i32, ptr %30, i32 %453
  store i32 %428, ptr %454
  call void @ilgpu.barrier.warp()
  %455 = load i32, ptr %49
  call void @ilgpu.barrier.warp()
  %456 = extractvalue %struct.1 %p1, 2
  %457 = icmp sge i64 %456, -2147483648
  %458 = icmp sle i64 %456, 2147483647
  %459 = and i1 %457, %458
  %460 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %459, ptr %460)
  %461 = icmp sge i32 %p0, 0
  %462 = trunc i64 %456 to i32
  %463 = icmp slt i32 %p0, %462
  %464 = and i1 %461, %463
  %465 = icmp eq i32 %p0, 0
  %466 = icmp eq i32 %462, 0
  %467 = and i1 %465, %466
  %468 = or i1 %464, %467
  %469 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %468, ptr %469)
  %470 = extractvalue %struct.1 %p1, 0 [Span: 2]
  %471 = extractvalue %struct.0 %470, 0
  %472 = getelementptr i32, ptr %471, i32 %p0
  store i32 %455, ptr %472
  ret void

}

