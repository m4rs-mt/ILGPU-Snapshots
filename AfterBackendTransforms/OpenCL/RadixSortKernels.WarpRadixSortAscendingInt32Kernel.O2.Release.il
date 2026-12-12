; stage: AfterBackendTransforms  backend: OpenCL  opt: O2
; module: WarpRadixSortAscendingInt32Kernel  [intptr: i64]

%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @WarpRadixSortAscendingInt32Kernel(i32 %p0, ptr<i32> addrspace(global) %p1, i64 %p2, i64 %p3, i8 %p4) {
entry:
  %0 = getelementptr i32, ptr %p1, i32 %p0
  %1 = load i32, ptr %0
  %2 = xor i32 %1, -2147483648
  %3 = and i32 %2, 3
  %4 = icmp eq i32 %3, 0
  %5 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %4)
  %6 = call i32 @ilgpu.predicate_barrier(i1 %4)
  %7 = icmp eq i32 %3, 1
  %8 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %7)
  %9 = call i32 @ilgpu.predicate_barrier(i1 %7)
  %10 = icmp eq i32 %3, 2
  %11 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %10)
  %12 = call i32 @ilgpu.predicate_barrier(i1 %10)
  %13 = call i32 @ilgpu.group.dim()
  %14 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 %13)
  %15 = call i32 @ilgpu.subgroup.index()
  %16 = shl i32 %15, 4
  %17 = icmp eq i32 %3, 3
  %18 = add i32 %6, %9
  %19 = add i32 %18, %12
  %20 = call i32 @ilgpu.subgroup.lane()
  %21 = add i32 %5, %8
  %22 = add i32 %21, %11
  %23 = sub i32 %20, %22
  %24 = add i32 %19, %23
  %25 = add i32 %18, %11
  %26 = add i32 %6, %8
  %27 = select i1 %7, i32 %26, i32 %5
  %28 = select i1 %10, i32 %25, i32 %27
  %29 = select i1 %17, i32 %24, i32 %28
  %30 = add i32 %16, %29
  %31 = getelementptr i32, ptr %14, i32 %30
  store i32 %1, ptr %31
  call void @ilgpu.barrier.warp()
  %32 = add i32 %16, %20
  %33 = getelementptr i32, ptr %14, i32 %32
  %34 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %35 = xor i32 %34, -2147483648
  %36 = ashr i32 %35, 2
  %37 = and i32 %36, 3
  %38 = icmp eq i32 %37, 0
  %39 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %38)
  %40 = call i32 @ilgpu.predicate_barrier(i1 %38)
  %41 = icmp eq i32 %37, 1
  %42 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %41)
  %43 = call i32 @ilgpu.predicate_barrier(i1 %41)
  %44 = icmp eq i32 %37, 2
  %45 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %44)
  %46 = call i32 @ilgpu.predicate_barrier(i1 %44)
  %47 = icmp eq i32 %37, 3
  %48 = add i32 %40, %43
  %49 = add i32 %48, %46
  %50 = add i32 %39, %42
  %51 = add i32 %50, %45
  %52 = sub i32 %20, %51
  %53 = add i32 %49, %52
  %54 = add i32 %48, %45
  %55 = add i32 %40, %42
  %56 = select i1 %41, i32 %55, i32 %39
  %57 = select i1 %44, i32 %54, i32 %56
  %58 = select i1 %47, i32 %53, i32 %57
  %59 = add i32 %16, %58
  %60 = getelementptr i32, ptr %14, i32 %59
  store i32 %34, ptr %60
  call void @ilgpu.barrier.warp()
  %61 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %62 = xor i32 %61, -2147483648
  %63 = ashr i32 %62, 4
  %64 = and i32 %63, 3
  %65 = icmp eq i32 %64, 0
  %66 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %65)
  %67 = call i32 @ilgpu.predicate_barrier(i1 %65)
  %68 = icmp eq i32 %64, 1
  %69 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %68)
  %70 = call i32 @ilgpu.predicate_barrier(i1 %68)
  %71 = icmp eq i32 %64, 2
  %72 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %71)
  %73 = call i32 @ilgpu.predicate_barrier(i1 %71)
  %74 = icmp eq i32 %64, 3
  %75 = add i32 %67, %70
  %76 = add i32 %75, %73
  %77 = add i32 %66, %69
  %78 = add i32 %77, %72
  %79 = sub i32 %20, %78
  %80 = add i32 %76, %79
  %81 = add i32 %75, %72
  %82 = add i32 %67, %69
  %83 = select i1 %68, i32 %82, i32 %66
  %84 = select i1 %71, i32 %81, i32 %83
  %85 = select i1 %74, i32 %80, i32 %84
  %86 = add i32 %16, %85
  %87 = getelementptr i32, ptr %14, i32 %86
  store i32 %61, ptr %87
  call void @ilgpu.barrier.warp()
  %88 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %89 = xor i32 %88, -2147483648
  %90 = ashr i32 %89, 6
  %91 = and i32 %90, 3
  %92 = icmp eq i32 %91, 0
  %93 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %92)
  %94 = call i32 @ilgpu.predicate_barrier(i1 %92)
  %95 = icmp eq i32 %91, 1
  %96 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %95)
  %97 = call i32 @ilgpu.predicate_barrier(i1 %95)
  %98 = icmp eq i32 %91, 2
  %99 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %98)
  %100 = call i32 @ilgpu.predicate_barrier(i1 %98)
  %101 = icmp eq i32 %91, 3
  %102 = add i32 %94, %97
  %103 = add i32 %102, %100
  %104 = add i32 %93, %96
  %105 = add i32 %104, %99
  %106 = sub i32 %20, %105
  %107 = add i32 %103, %106
  %108 = add i32 %102, %99
  %109 = add i32 %94, %96
  %110 = select i1 %95, i32 %109, i32 %93
  %111 = select i1 %98, i32 %108, i32 %110
  %112 = select i1 %101, i32 %107, i32 %111
  %113 = add i32 %16, %112
  %114 = getelementptr i32, ptr %14, i32 %113
  store i32 %88, ptr %114
  call void @ilgpu.barrier.warp()
  %115 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %116 = xor i32 %115, -2147483648
  %117 = ashr i32 %116, 8
  %118 = and i32 %117, 3
  %119 = icmp eq i32 %118, 0
  %120 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %119)
  %121 = call i32 @ilgpu.predicate_barrier(i1 %119)
  %122 = icmp eq i32 %118, 1
  %123 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %122)
  %124 = call i32 @ilgpu.predicate_barrier(i1 %122)
  %125 = icmp eq i32 %118, 2
  %126 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %125)
  %127 = call i32 @ilgpu.predicate_barrier(i1 %125)
  %128 = icmp eq i32 %118, 3
  %129 = add i32 %121, %124
  %130 = add i32 %129, %127
  %131 = add i32 %120, %123
  %132 = add i32 %131, %126
  %133 = sub i32 %20, %132
  %134 = add i32 %130, %133
  %135 = add i32 %129, %126
  %136 = add i32 %121, %123
  %137 = select i1 %122, i32 %136, i32 %120
  %138 = select i1 %125, i32 %135, i32 %137
  %139 = select i1 %128, i32 %134, i32 %138
  %140 = add i32 %16, %139
  %141 = getelementptr i32, ptr %14, i32 %140
  store i32 %115, ptr %141
  call void @ilgpu.barrier.warp()
  %142 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %143 = xor i32 %142, -2147483648
  %144 = ashr i32 %143, 10
  %145 = and i32 %144, 3
  %146 = icmp eq i32 %145, 0
  %147 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %146)
  %148 = call i32 @ilgpu.predicate_barrier(i1 %146)
  %149 = icmp eq i32 %145, 1
  %150 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %149)
  %151 = call i32 @ilgpu.predicate_barrier(i1 %149)
  %152 = icmp eq i32 %145, 2
  %153 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %152)
  %154 = call i32 @ilgpu.predicate_barrier(i1 %152)
  %155 = icmp eq i32 %145, 3
  %156 = add i32 %148, %151
  %157 = add i32 %156, %154
  %158 = add i32 %147, %150
  %159 = add i32 %158, %153
  %160 = sub i32 %20, %159
  %161 = add i32 %157, %160
  %162 = add i32 %156, %153
  %163 = add i32 %148, %150
  %164 = select i1 %149, i32 %163, i32 %147
  %165 = select i1 %152, i32 %162, i32 %164
  %166 = select i1 %155, i32 %161, i32 %165
  %167 = add i32 %16, %166
  %168 = getelementptr i32, ptr %14, i32 %167
  store i32 %142, ptr %168
  call void @ilgpu.barrier.warp()
  %169 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %170 = xor i32 %169, -2147483648
  %171 = ashr i32 %170, 12
  %172 = and i32 %171, 3
  %173 = icmp eq i32 %172, 0
  %174 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %173)
  %175 = call i32 @ilgpu.predicate_barrier(i1 %173)
  %176 = icmp eq i32 %172, 1
  %177 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %176)
  %178 = call i32 @ilgpu.predicate_barrier(i1 %176)
  %179 = icmp eq i32 %172, 2
  %180 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %179)
  %181 = call i32 @ilgpu.predicate_barrier(i1 %179)
  %182 = icmp eq i32 %172, 3
  %183 = add i32 %175, %178
  %184 = add i32 %183, %181
  %185 = add i32 %174, %177
  %186 = add i32 %185, %180
  %187 = sub i32 %20, %186
  %188 = add i32 %184, %187
  %189 = add i32 %183, %180
  %190 = add i32 %175, %177
  %191 = select i1 %176, i32 %190, i32 %174
  %192 = select i1 %179, i32 %189, i32 %191
  %193 = select i1 %182, i32 %188, i32 %192
  %194 = add i32 %16, %193
  %195 = getelementptr i32, ptr %14, i32 %194
  store i32 %169, ptr %195
  call void @ilgpu.barrier.warp()
  %196 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %197 = xor i32 %196, -2147483648
  %198 = ashr i32 %197, 14
  %199 = and i32 %198, 3
  %200 = icmp eq i32 %199, 0
  %201 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %200)
  %202 = call i32 @ilgpu.predicate_barrier(i1 %200)
  %203 = icmp eq i32 %199, 1
  %204 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %203)
  %205 = call i32 @ilgpu.predicate_barrier(i1 %203)
  %206 = icmp eq i32 %199, 2
  %207 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %206)
  %208 = call i32 @ilgpu.predicate_barrier(i1 %206)
  %209 = icmp eq i32 %199, 3
  %210 = add i32 %202, %205
  %211 = add i32 %210, %208
  %212 = add i32 %201, %204
  %213 = add i32 %212, %207
  %214 = sub i32 %20, %213
  %215 = add i32 %211, %214
  %216 = add i32 %210, %207
  %217 = add i32 %202, %204
  %218 = select i1 %203, i32 %217, i32 %201
  %219 = select i1 %206, i32 %216, i32 %218
  %220 = select i1 %209, i32 %215, i32 %219
  %221 = add i32 %16, %220
  %222 = getelementptr i32, ptr %14, i32 %221
  store i32 %196, ptr %222
  call void @ilgpu.barrier.warp()
  %223 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %224 = xor i32 %223, -2147483648
  %225 = ashr i32 %224, 16
  %226 = and i32 %225, 3
  %227 = icmp eq i32 %226, 0
  %228 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %227)
  %229 = call i32 @ilgpu.predicate_barrier(i1 %227)
  %230 = icmp eq i32 %226, 1
  %231 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %230)
  %232 = call i32 @ilgpu.predicate_barrier(i1 %230)
  %233 = icmp eq i32 %226, 2
  %234 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %233)
  %235 = call i32 @ilgpu.predicate_barrier(i1 %233)
  %236 = icmp eq i32 %226, 3
  %237 = add i32 %229, %232
  %238 = add i32 %237, %235
  %239 = add i32 %228, %231
  %240 = add i32 %239, %234
  %241 = sub i32 %20, %240
  %242 = add i32 %238, %241
  %243 = add i32 %237, %234
  %244 = add i32 %229, %231
  %245 = select i1 %230, i32 %244, i32 %228
  %246 = select i1 %233, i32 %243, i32 %245
  %247 = select i1 %236, i32 %242, i32 %246
  %248 = add i32 %16, %247
  %249 = getelementptr i32, ptr %14, i32 %248
  store i32 %223, ptr %249
  call void @ilgpu.barrier.warp()
  %250 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %251 = xor i32 %250, -2147483648
  %252 = ashr i32 %251, 18
  %253 = and i32 %252, 3
  %254 = icmp eq i32 %253, 0
  %255 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %254)
  %256 = call i32 @ilgpu.predicate_barrier(i1 %254)
  %257 = icmp eq i32 %253, 1
  %258 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %257)
  %259 = call i32 @ilgpu.predicate_barrier(i1 %257)
  %260 = icmp eq i32 %253, 2
  %261 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %260)
  %262 = call i32 @ilgpu.predicate_barrier(i1 %260)
  %263 = icmp eq i32 %253, 3
  %264 = add i32 %256, %259
  %265 = add i32 %264, %262
  %266 = add i32 %255, %258
  %267 = add i32 %266, %261
  %268 = sub i32 %20, %267
  %269 = add i32 %265, %268
  %270 = add i32 %264, %261
  %271 = add i32 %256, %258
  %272 = select i1 %257, i32 %271, i32 %255
  %273 = select i1 %260, i32 %270, i32 %272
  %274 = select i1 %263, i32 %269, i32 %273
  %275 = add i32 %16, %274
  %276 = getelementptr i32, ptr %14, i32 %275
  store i32 %250, ptr %276
  call void @ilgpu.barrier.warp()
  %277 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %278 = xor i32 %277, -2147483648
  %279 = ashr i32 %278, 20
  %280 = and i32 %279, 3
  %281 = icmp eq i32 %280, 0
  %282 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %281)
  %283 = call i32 @ilgpu.predicate_barrier(i1 %281)
  %284 = icmp eq i32 %280, 1
  %285 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %284)
  %286 = call i32 @ilgpu.predicate_barrier(i1 %284)
  %287 = icmp eq i32 %280, 2
  %288 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %287)
  %289 = call i32 @ilgpu.predicate_barrier(i1 %287)
  %290 = icmp eq i32 %280, 3
  %291 = add i32 %283, %286
  %292 = add i32 %291, %289
  %293 = add i32 %282, %285
  %294 = add i32 %293, %288
  %295 = sub i32 %20, %294
  %296 = add i32 %292, %295
  %297 = add i32 %291, %288
  %298 = add i32 %283, %285
  %299 = select i1 %284, i32 %298, i32 %282
  %300 = select i1 %287, i32 %297, i32 %299
  %301 = select i1 %290, i32 %296, i32 %300
  %302 = add i32 %16, %301
  %303 = getelementptr i32, ptr %14, i32 %302
  store i32 %277, ptr %303
  call void @ilgpu.barrier.warp()
  %304 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %305 = xor i32 %304, -2147483648
  %306 = ashr i32 %305, 22
  %307 = and i32 %306, 3
  %308 = icmp eq i32 %307, 0
  %309 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %308)
  %310 = call i32 @ilgpu.predicate_barrier(i1 %308)
  %311 = icmp eq i32 %307, 1
  %312 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %311)
  %313 = call i32 @ilgpu.predicate_barrier(i1 %311)
  %314 = icmp eq i32 %307, 2
  %315 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %314)
  %316 = call i32 @ilgpu.predicate_barrier(i1 %314)
  %317 = icmp eq i32 %307, 3
  %318 = add i32 %310, %313
  %319 = add i32 %318, %316
  %320 = add i32 %309, %312
  %321 = add i32 %320, %315
  %322 = sub i32 %20, %321
  %323 = add i32 %319, %322
  %324 = add i32 %318, %315
  %325 = add i32 %310, %312
  %326 = select i1 %311, i32 %325, i32 %309
  %327 = select i1 %314, i32 %324, i32 %326
  %328 = select i1 %317, i32 %323, i32 %327
  %329 = add i32 %16, %328
  %330 = getelementptr i32, ptr %14, i32 %329
  store i32 %304, ptr %330
  call void @ilgpu.barrier.warp()
  %331 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %332 = xor i32 %331, -2147483648
  %333 = ashr i32 %332, 24
  %334 = and i32 %333, 3
  %335 = icmp eq i32 %334, 0
  %336 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %335)
  %337 = call i32 @ilgpu.predicate_barrier(i1 %335)
  %338 = icmp eq i32 %334, 1
  %339 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %338)
  %340 = call i32 @ilgpu.predicate_barrier(i1 %338)
  %341 = icmp eq i32 %334, 2
  %342 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %341)
  %343 = call i32 @ilgpu.predicate_barrier(i1 %341)
  %344 = icmp eq i32 %334, 3
  %345 = add i32 %337, %340
  %346 = add i32 %345, %343
  %347 = add i32 %336, %339
  %348 = add i32 %347, %342
  %349 = sub i32 %20, %348
  %350 = add i32 %346, %349
  %351 = add i32 %345, %342
  %352 = add i32 %337, %339
  %353 = select i1 %338, i32 %352, i32 %336
  %354 = select i1 %341, i32 %351, i32 %353
  %355 = select i1 %344, i32 %350, i32 %354
  %356 = add i32 %16, %355
  %357 = getelementptr i32, ptr %14, i32 %356
  store i32 %331, ptr %357
  call void @ilgpu.barrier.warp()
  %358 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %359 = xor i32 %358, -2147483648
  %360 = ashr i32 %359, 26
  %361 = and i32 %360, 3
  %362 = icmp eq i32 %361, 0
  %363 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %362)
  %364 = call i32 @ilgpu.predicate_barrier(i1 %362)
  %365 = icmp eq i32 %361, 1
  %366 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %365)
  %367 = call i32 @ilgpu.predicate_barrier(i1 %365)
  %368 = icmp eq i32 %361, 2
  %369 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %368)
  %370 = call i32 @ilgpu.predicate_barrier(i1 %368)
  %371 = icmp eq i32 %361, 3
  %372 = add i32 %364, %367
  %373 = add i32 %372, %370
  %374 = add i32 %363, %366
  %375 = add i32 %374, %369
  %376 = sub i32 %20, %375
  %377 = add i32 %373, %376
  %378 = add i32 %372, %369
  %379 = add i32 %364, %366
  %380 = select i1 %365, i32 %379, i32 %363
  %381 = select i1 %368, i32 %378, i32 %380
  %382 = select i1 %371, i32 %377, i32 %381
  %383 = add i32 %16, %382
  %384 = getelementptr i32, ptr %14, i32 %383
  store i32 %358, ptr %384
  call void @ilgpu.barrier.warp()
  %385 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %386 = xor i32 %385, -2147483648
  %387 = ashr i32 %386, 28
  %388 = and i32 %387, 3
  %389 = icmp eq i32 %388, 0
  %390 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %389)
  %391 = call i32 @ilgpu.predicate_barrier(i1 %389)
  %392 = icmp eq i32 %388, 1
  %393 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %392)
  %394 = call i32 @ilgpu.predicate_barrier(i1 %392)
  %395 = icmp eq i32 %388, 2
  %396 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %395)
  %397 = call i32 @ilgpu.predicate_barrier(i1 %395)
  %398 = icmp eq i32 %388, 3
  %399 = add i32 %391, %394
  %400 = add i32 %399, %397
  %401 = add i32 %390, %393
  %402 = add i32 %401, %396
  %403 = sub i32 %20, %402
  %404 = add i32 %400, %403
  %405 = add i32 %399, %396
  %406 = add i32 %391, %393
  %407 = select i1 %392, i32 %406, i32 %390
  %408 = select i1 %395, i32 %405, i32 %407
  %409 = select i1 %398, i32 %404, i32 %408
  %410 = add i32 %16, %409
  %411 = getelementptr i32, ptr %14, i32 %410
  store i32 %385, ptr %411
  call void @ilgpu.barrier.warp()
  %412 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %413 = xor i32 %412, -2147483648
  %414 = ashr i32 %413, 30
  %415 = and i32 %414, 3
  %416 = icmp eq i32 %415, 0
  %417 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %416)
  %418 = call i32 @ilgpu.predicate_barrier(i1 %416)
  %419 = icmp eq i32 %415, 1
  %420 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %419)
  %421 = call i32 @ilgpu.predicate_barrier(i1 %419)
  %422 = icmp eq i32 %415, 2
  %423 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %422)
  %424 = call i32 @ilgpu.predicate_barrier(i1 %422)
  %425 = icmp eq i32 %415, 3
  %426 = add i32 %418, %421
  %427 = add i32 %426, %424
  %428 = add i32 %417, %420
  %429 = add i32 %428, %423
  %430 = sub i32 %20, %429
  %431 = add i32 %427, %430
  %432 = add i32 %426, %423
  %433 = add i32 %418, %420
  %434 = select i1 %419, i32 %433, i32 %417
  %435 = select i1 %422, i32 %432, i32 %434
  %436 = select i1 %425, i32 %431, i32 %435
  %437 = add i32 %16, %436
  %438 = getelementptr i32, ptr %14, i32 %437
  store i32 %412, ptr %438
  call void @ilgpu.barrier.warp()
  %439 = load i32, ptr %33
  call void @ilgpu.barrier.warp()
  %440 = getelementptr i32, ptr %p1, i32 %p0
  store i32 %439, ptr %440
  ret void

}

