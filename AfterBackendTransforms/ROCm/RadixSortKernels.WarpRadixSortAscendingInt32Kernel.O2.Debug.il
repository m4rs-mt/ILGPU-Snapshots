; stage: AfterBackendTransforms  backend: ROCm  opt: O2
; module: WarpRadixSortAscendingInt32Kernel  [intptr: i64]

%struct.0 = type { ptr<i32> addrspace(global), i64, i64, i8 }
%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @WarpRadixSortAscendingInt32Kernel(i32 %p0, %struct.0 %p1) {
entry:
  %0 = extractvalue %struct.0 %p1, 2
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
  %14 = extractvalue %struct.0 %p1, 0
  %15 = getelementptr i32, ptr %14, i32 %p0
  %16 = load i32, ptr %15
  %17 = xor i32 %16, -2147483648
  %18 = and i32 %17, 3
  %19 = icmp eq i32 %18, 0
  %20 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %19)
  %21 = call i32 @ilgpu.predicate_barrier(i1 %19)
  %22 = icmp eq i32 %18, 1
  %23 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %22)
  %24 = call i32 @ilgpu.predicate_barrier(i1 %22)
  %25 = icmp eq i32 %18, 2
  %26 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %25)
  %27 = call i32 @ilgpu.predicate_barrier(i1 %25)
  %28 = call i32 @ilgpu.group.dim()
  %29 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 %28)
  %30 = call i32 @ilgpu.subgroup.index()
  %31 = shl i32 %30, 5
  %32 = icmp eq i32 %18, 3
  %33 = add i32 %21, %24
  %34 = add i32 %33, %27
  %35 = call i32 @ilgpu.subgroup.lane()
  %36 = add i32 %20, %23
  %37 = add i32 %36, %26
  %38 = sub i32 %35, %37
  %39 = add i32 %34, %38
  %40 = add i32 %33, %26
  %41 = add i32 %21, %23
  %42 = select i1 %22, i32 %41, i32 %20
  %43 = select i1 %25, i32 %40, i32 %42
  %44 = select i1 %32, i32 %39, i32 %43
  %45 = add i32 %31, %44
  %46 = getelementptr i32, ptr %29, i32 %45
  store i32 %16, ptr %46
  call void @ilgpu.barrier.warp()
  %47 = add i32 %31, %35
  %48 = getelementptr i32, ptr %29, i32 %47
  %49 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %50 = xor i32 %49, -2147483648
  %51 = ashr i32 %50, 2
  %52 = and i32 %51, 3
  %53 = icmp eq i32 %52, 0
  %54 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %53)
  %55 = call i32 @ilgpu.predicate_barrier(i1 %53)
  %56 = icmp eq i32 %52, 1
  %57 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %56)
  %58 = call i32 @ilgpu.predicate_barrier(i1 %56)
  %59 = icmp eq i32 %52, 2
  %60 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %59)
  %61 = call i32 @ilgpu.predicate_barrier(i1 %59)
  %62 = icmp eq i32 %52, 3
  %63 = add i32 %55, %58
  %64 = add i32 %63, %61
  %65 = add i32 %54, %57
  %66 = add i32 %65, %60
  %67 = sub i32 %35, %66
  %68 = add i32 %64, %67
  %69 = add i32 %63, %60
  %70 = add i32 %55, %57
  %71 = select i1 %56, i32 %70, i32 %54
  %72 = select i1 %59, i32 %69, i32 %71
  %73 = select i1 %62, i32 %68, i32 %72
  %74 = add i32 %31, %73
  %75 = getelementptr i32, ptr %29, i32 %74
  store i32 %49, ptr %75
  call void @ilgpu.barrier.warp()
  %76 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %77 = xor i32 %76, -2147483648
  %78 = ashr i32 %77, 4
  %79 = and i32 %78, 3
  %80 = icmp eq i32 %79, 0
  %81 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %80)
  %82 = call i32 @ilgpu.predicate_barrier(i1 %80)
  %83 = icmp eq i32 %79, 1
  %84 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %83)
  %85 = call i32 @ilgpu.predicate_barrier(i1 %83)
  %86 = icmp eq i32 %79, 2
  %87 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %86)
  %88 = call i32 @ilgpu.predicate_barrier(i1 %86)
  %89 = icmp eq i32 %79, 3
  %90 = add i32 %82, %85
  %91 = add i32 %90, %88
  %92 = add i32 %81, %84
  %93 = add i32 %92, %87
  %94 = sub i32 %35, %93
  %95 = add i32 %91, %94
  %96 = add i32 %90, %87
  %97 = add i32 %82, %84
  %98 = select i1 %83, i32 %97, i32 %81
  %99 = select i1 %86, i32 %96, i32 %98
  %100 = select i1 %89, i32 %95, i32 %99
  %101 = add i32 %31, %100
  %102 = getelementptr i32, ptr %29, i32 %101
  store i32 %76, ptr %102
  call void @ilgpu.barrier.warp()
  %103 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %104 = xor i32 %103, -2147483648
  %105 = ashr i32 %104, 6
  %106 = and i32 %105, 3
  %107 = icmp eq i32 %106, 0
  %108 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %107)
  %109 = call i32 @ilgpu.predicate_barrier(i1 %107)
  %110 = icmp eq i32 %106, 1
  %111 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %110)
  %112 = call i32 @ilgpu.predicate_barrier(i1 %110)
  %113 = icmp eq i32 %106, 2
  %114 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %113)
  %115 = call i32 @ilgpu.predicate_barrier(i1 %113)
  %116 = icmp eq i32 %106, 3
  %117 = add i32 %109, %112
  %118 = add i32 %117, %115
  %119 = add i32 %108, %111
  %120 = add i32 %119, %114
  %121 = sub i32 %35, %120
  %122 = add i32 %118, %121
  %123 = add i32 %117, %114
  %124 = add i32 %109, %111
  %125 = select i1 %110, i32 %124, i32 %108
  %126 = select i1 %113, i32 %123, i32 %125
  %127 = select i1 %116, i32 %122, i32 %126
  %128 = add i32 %31, %127
  %129 = getelementptr i32, ptr %29, i32 %128
  store i32 %103, ptr %129
  call void @ilgpu.barrier.warp()
  %130 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %131 = xor i32 %130, -2147483648
  %132 = ashr i32 %131, 8
  %133 = and i32 %132, 3
  %134 = icmp eq i32 %133, 0
  %135 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %134)
  %136 = call i32 @ilgpu.predicate_barrier(i1 %134)
  %137 = icmp eq i32 %133, 1
  %138 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %137)
  %139 = call i32 @ilgpu.predicate_barrier(i1 %137)
  %140 = icmp eq i32 %133, 2
  %141 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %140)
  %142 = call i32 @ilgpu.predicate_barrier(i1 %140)
  %143 = icmp eq i32 %133, 3
  %144 = add i32 %136, %139
  %145 = add i32 %144, %142
  %146 = add i32 %135, %138
  %147 = add i32 %146, %141
  %148 = sub i32 %35, %147
  %149 = add i32 %145, %148
  %150 = add i32 %144, %141
  %151 = add i32 %136, %138
  %152 = select i1 %137, i32 %151, i32 %135
  %153 = select i1 %140, i32 %150, i32 %152
  %154 = select i1 %143, i32 %149, i32 %153
  %155 = add i32 %31, %154
  %156 = getelementptr i32, ptr %29, i32 %155
  store i32 %130, ptr %156
  call void @ilgpu.barrier.warp()
  %157 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %158 = xor i32 %157, -2147483648
  %159 = ashr i32 %158, 10
  %160 = and i32 %159, 3
  %161 = icmp eq i32 %160, 0
  %162 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %161)
  %163 = call i32 @ilgpu.predicate_barrier(i1 %161)
  %164 = icmp eq i32 %160, 1
  %165 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %164)
  %166 = call i32 @ilgpu.predicate_barrier(i1 %164)
  %167 = icmp eq i32 %160, 2
  %168 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %167)
  %169 = call i32 @ilgpu.predicate_barrier(i1 %167)
  %170 = icmp eq i32 %160, 3
  %171 = add i32 %163, %166
  %172 = add i32 %171, %169
  %173 = add i32 %162, %165
  %174 = add i32 %173, %168
  %175 = sub i32 %35, %174
  %176 = add i32 %172, %175
  %177 = add i32 %171, %168
  %178 = add i32 %163, %165
  %179 = select i1 %164, i32 %178, i32 %162
  %180 = select i1 %167, i32 %177, i32 %179
  %181 = select i1 %170, i32 %176, i32 %180
  %182 = add i32 %31, %181
  %183 = getelementptr i32, ptr %29, i32 %182
  store i32 %157, ptr %183
  call void @ilgpu.barrier.warp()
  %184 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %185 = xor i32 %184, -2147483648
  %186 = ashr i32 %185, 12
  %187 = and i32 %186, 3
  %188 = icmp eq i32 %187, 0
  %189 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %188)
  %190 = call i32 @ilgpu.predicate_barrier(i1 %188)
  %191 = icmp eq i32 %187, 1
  %192 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %191)
  %193 = call i32 @ilgpu.predicate_barrier(i1 %191)
  %194 = icmp eq i32 %187, 2
  %195 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %194)
  %196 = call i32 @ilgpu.predicate_barrier(i1 %194)
  %197 = icmp eq i32 %187, 3
  %198 = add i32 %190, %193
  %199 = add i32 %198, %196
  %200 = add i32 %189, %192
  %201 = add i32 %200, %195
  %202 = sub i32 %35, %201
  %203 = add i32 %199, %202
  %204 = add i32 %198, %195
  %205 = add i32 %190, %192
  %206 = select i1 %191, i32 %205, i32 %189
  %207 = select i1 %194, i32 %204, i32 %206
  %208 = select i1 %197, i32 %203, i32 %207
  %209 = add i32 %31, %208
  %210 = getelementptr i32, ptr %29, i32 %209
  store i32 %184, ptr %210
  call void @ilgpu.barrier.warp()
  %211 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %212 = xor i32 %211, -2147483648
  %213 = ashr i32 %212, 14
  %214 = and i32 %213, 3
  %215 = icmp eq i32 %214, 0
  %216 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %215)
  %217 = call i32 @ilgpu.predicate_barrier(i1 %215)
  %218 = icmp eq i32 %214, 1
  %219 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %218)
  %220 = call i32 @ilgpu.predicate_barrier(i1 %218)
  %221 = icmp eq i32 %214, 2
  %222 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %221)
  %223 = call i32 @ilgpu.predicate_barrier(i1 %221)
  %224 = icmp eq i32 %214, 3
  %225 = add i32 %217, %220
  %226 = add i32 %225, %223
  %227 = add i32 %216, %219
  %228 = add i32 %227, %222
  %229 = sub i32 %35, %228
  %230 = add i32 %226, %229
  %231 = add i32 %225, %222
  %232 = add i32 %217, %219
  %233 = select i1 %218, i32 %232, i32 %216
  %234 = select i1 %221, i32 %231, i32 %233
  %235 = select i1 %224, i32 %230, i32 %234
  %236 = add i32 %31, %235
  %237 = getelementptr i32, ptr %29, i32 %236
  store i32 %211, ptr %237
  call void @ilgpu.barrier.warp()
  %238 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %239 = xor i32 %238, -2147483648
  %240 = ashr i32 %239, 16
  %241 = and i32 %240, 3
  %242 = icmp eq i32 %241, 0
  %243 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %242)
  %244 = call i32 @ilgpu.predicate_barrier(i1 %242)
  %245 = icmp eq i32 %241, 1
  %246 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %245)
  %247 = call i32 @ilgpu.predicate_barrier(i1 %245)
  %248 = icmp eq i32 %241, 2
  %249 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %248)
  %250 = call i32 @ilgpu.predicate_barrier(i1 %248)
  %251 = icmp eq i32 %241, 3
  %252 = add i32 %244, %247
  %253 = add i32 %252, %250
  %254 = add i32 %243, %246
  %255 = add i32 %254, %249
  %256 = sub i32 %35, %255
  %257 = add i32 %253, %256
  %258 = add i32 %252, %249
  %259 = add i32 %244, %246
  %260 = select i1 %245, i32 %259, i32 %243
  %261 = select i1 %248, i32 %258, i32 %260
  %262 = select i1 %251, i32 %257, i32 %261
  %263 = add i32 %31, %262
  %264 = getelementptr i32, ptr %29, i32 %263
  store i32 %238, ptr %264
  call void @ilgpu.barrier.warp()
  %265 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %266 = xor i32 %265, -2147483648
  %267 = ashr i32 %266, 18
  %268 = and i32 %267, 3
  %269 = icmp eq i32 %268, 0
  %270 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %269)
  %271 = call i32 @ilgpu.predicate_barrier(i1 %269)
  %272 = icmp eq i32 %268, 1
  %273 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %272)
  %274 = call i32 @ilgpu.predicate_barrier(i1 %272)
  %275 = icmp eq i32 %268, 2
  %276 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %275)
  %277 = call i32 @ilgpu.predicate_barrier(i1 %275)
  %278 = icmp eq i32 %268, 3
  %279 = add i32 %271, %274
  %280 = add i32 %279, %277
  %281 = add i32 %270, %273
  %282 = add i32 %281, %276
  %283 = sub i32 %35, %282
  %284 = add i32 %280, %283
  %285 = add i32 %279, %276
  %286 = add i32 %271, %273
  %287 = select i1 %272, i32 %286, i32 %270
  %288 = select i1 %275, i32 %285, i32 %287
  %289 = select i1 %278, i32 %284, i32 %288
  %290 = add i32 %31, %289
  %291 = getelementptr i32, ptr %29, i32 %290
  store i32 %265, ptr %291
  call void @ilgpu.barrier.warp()
  %292 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %293 = xor i32 %292, -2147483648
  %294 = ashr i32 %293, 20
  %295 = and i32 %294, 3
  %296 = icmp eq i32 %295, 0
  %297 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %296)
  %298 = call i32 @ilgpu.predicate_barrier(i1 %296)
  %299 = icmp eq i32 %295, 1
  %300 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %299)
  %301 = call i32 @ilgpu.predicate_barrier(i1 %299)
  %302 = icmp eq i32 %295, 2
  %303 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %302)
  %304 = call i32 @ilgpu.predicate_barrier(i1 %302)
  %305 = icmp eq i32 %295, 3
  %306 = add i32 %298, %301
  %307 = add i32 %306, %304
  %308 = add i32 %297, %300
  %309 = add i32 %308, %303
  %310 = sub i32 %35, %309
  %311 = add i32 %307, %310
  %312 = add i32 %306, %303
  %313 = add i32 %298, %300
  %314 = select i1 %299, i32 %313, i32 %297
  %315 = select i1 %302, i32 %312, i32 %314
  %316 = select i1 %305, i32 %311, i32 %315
  %317 = add i32 %31, %316
  %318 = getelementptr i32, ptr %29, i32 %317
  store i32 %292, ptr %318
  call void @ilgpu.barrier.warp()
  %319 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %320 = xor i32 %319, -2147483648
  %321 = ashr i32 %320, 22
  %322 = and i32 %321, 3
  %323 = icmp eq i32 %322, 0
  %324 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %323)
  %325 = call i32 @ilgpu.predicate_barrier(i1 %323)
  %326 = icmp eq i32 %322, 1
  %327 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %326)
  %328 = call i32 @ilgpu.predicate_barrier(i1 %326)
  %329 = icmp eq i32 %322, 2
  %330 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %329)
  %331 = call i32 @ilgpu.predicate_barrier(i1 %329)
  %332 = icmp eq i32 %322, 3
  %333 = add i32 %325, %328
  %334 = add i32 %333, %331
  %335 = add i32 %324, %327
  %336 = add i32 %335, %330
  %337 = sub i32 %35, %336
  %338 = add i32 %334, %337
  %339 = add i32 %333, %330
  %340 = add i32 %325, %327
  %341 = select i1 %326, i32 %340, i32 %324
  %342 = select i1 %329, i32 %339, i32 %341
  %343 = select i1 %332, i32 %338, i32 %342
  %344 = add i32 %31, %343
  %345 = getelementptr i32, ptr %29, i32 %344
  store i32 %319, ptr %345
  call void @ilgpu.barrier.warp()
  %346 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %347 = xor i32 %346, -2147483648
  %348 = ashr i32 %347, 24
  %349 = and i32 %348, 3
  %350 = icmp eq i32 %349, 0
  %351 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %350)
  %352 = call i32 @ilgpu.predicate_barrier(i1 %350)
  %353 = icmp eq i32 %349, 1
  %354 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %353)
  %355 = call i32 @ilgpu.predicate_barrier(i1 %353)
  %356 = icmp eq i32 %349, 2
  %357 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %356)
  %358 = call i32 @ilgpu.predicate_barrier(i1 %356)
  %359 = icmp eq i32 %349, 3
  %360 = add i32 %352, %355
  %361 = add i32 %360, %358
  %362 = add i32 %351, %354
  %363 = add i32 %362, %357
  %364 = sub i32 %35, %363
  %365 = add i32 %361, %364
  %366 = add i32 %360, %357
  %367 = add i32 %352, %354
  %368 = select i1 %353, i32 %367, i32 %351
  %369 = select i1 %356, i32 %366, i32 %368
  %370 = select i1 %359, i32 %365, i32 %369
  %371 = add i32 %31, %370
  %372 = getelementptr i32, ptr %29, i32 %371
  store i32 %346, ptr %372
  call void @ilgpu.barrier.warp()
  %373 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %374 = xor i32 %373, -2147483648
  %375 = ashr i32 %374, 26
  %376 = and i32 %375, 3
  %377 = icmp eq i32 %376, 0
  %378 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %377)
  %379 = call i32 @ilgpu.predicate_barrier(i1 %377)
  %380 = icmp eq i32 %376, 1
  %381 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %380)
  %382 = call i32 @ilgpu.predicate_barrier(i1 %380)
  %383 = icmp eq i32 %376, 2
  %384 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %383)
  %385 = call i32 @ilgpu.predicate_barrier(i1 %383)
  %386 = icmp eq i32 %376, 3
  %387 = add i32 %379, %382
  %388 = add i32 %387, %385
  %389 = add i32 %378, %381
  %390 = add i32 %389, %384
  %391 = sub i32 %35, %390
  %392 = add i32 %388, %391
  %393 = add i32 %387, %384
  %394 = add i32 %379, %381
  %395 = select i1 %380, i32 %394, i32 %378
  %396 = select i1 %383, i32 %393, i32 %395
  %397 = select i1 %386, i32 %392, i32 %396
  %398 = add i32 %31, %397
  %399 = getelementptr i32, ptr %29, i32 %398
  store i32 %373, ptr %399
  call void @ilgpu.barrier.warp()
  %400 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %401 = xor i32 %400, -2147483648
  %402 = ashr i32 %401, 28
  %403 = and i32 %402, 3
  %404 = icmp eq i32 %403, 0
  %405 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %404)
  %406 = call i32 @ilgpu.predicate_barrier(i1 %404)
  %407 = icmp eq i32 %403, 1
  %408 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %407)
  %409 = call i32 @ilgpu.predicate_barrier(i1 %407)
  %410 = icmp eq i32 %403, 2
  %411 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %410)
  %412 = call i32 @ilgpu.predicate_barrier(i1 %410)
  %413 = icmp eq i32 %403, 3
  %414 = add i32 %406, %409
  %415 = add i32 %414, %412
  %416 = add i32 %405, %408
  %417 = add i32 %416, %411
  %418 = sub i32 %35, %417
  %419 = add i32 %415, %418
  %420 = add i32 %414, %411
  %421 = add i32 %406, %408
  %422 = select i1 %407, i32 %421, i32 %405
  %423 = select i1 %410, i32 %420, i32 %422
  %424 = select i1 %413, i32 %419, i32 %423
  %425 = add i32 %31, %424
  %426 = getelementptr i32, ptr %29, i32 %425
  store i32 %400, ptr %426
  call void @ilgpu.barrier.warp()
  %427 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %428 = xor i32 %427, -2147483648
  %429 = ashr i32 %428, 30
  %430 = and i32 %429, 3
  %431 = icmp eq i32 %430, 0
  %432 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %431)
  %433 = call i32 @ilgpu.predicate_barrier(i1 %431)
  %434 = icmp eq i32 %430, 1
  %435 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %434)
  %436 = call i32 @ilgpu.predicate_barrier(i1 %434)
  %437 = icmp eq i32 %430, 2
  %438 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %437)
  %439 = call i32 @ilgpu.predicate_barrier(i1 %437)
  %440 = icmp eq i32 %430, 3
  %441 = add i32 %433, %436
  %442 = add i32 %441, %439
  %443 = add i32 %432, %435
  %444 = add i32 %443, %438
  %445 = sub i32 %35, %444
  %446 = add i32 %442, %445
  %447 = add i32 %441, %438
  %448 = add i32 %433, %435
  %449 = select i1 %434, i32 %448, i32 %432
  %450 = select i1 %437, i32 %447, i32 %449
  %451 = select i1 %440, i32 %446, i32 %450
  %452 = add i32 %31, %451
  %453 = getelementptr i32, ptr %29, i32 %452
  store i32 %427, ptr %453
  call void @ilgpu.barrier.warp()
  %454 = load i32, ptr %48
  call void @ilgpu.barrier.warp()
  %455 = extractvalue %struct.0 %p1, 2
  %456 = icmp sge i64 %455, -2147483648
  %457 = icmp sle i64 %455, 2147483647
  %458 = and i1 %456, %457
  %459 = call ptr @ilgpu.string("32_bit_index_out_of_range")
  call void @ilgpu.debug.assert(i1 %458, ptr %459)
  %460 = icmp sge i32 %p0, 0
  %461 = trunc i64 %455 to i32
  %462 = icmp slt i32 %p0, %461
  %463 = and i1 %460, %462
  %464 = icmp eq i32 %p0, 0
  %465 = icmp eq i32 %461, 0
  %466 = and i1 %464, %465
  %467 = or i1 %463, %466
  %468 = call ptr @ilgpu.string("X_index_out_of_bounds")
  call void @ilgpu.debug.assert(i1 %467, ptr %468)
  %469 = extractvalue %struct.0 %p1, 0
  %470 = getelementptr i32, ptr %469, i32 %p0
  store i32 %454, ptr %470
  ret void

}

