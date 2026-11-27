; stage: AfterBackendTransforms  backend: Cuda  opt: O1
; module: WarpRadixSortAscendingInt32Kernel  [intptr: i64]

%struct.0 = type { ptr<i32> addrspace(global), i64, i64, i8 }
%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @WarpRadixSortAscendingInt32Kernel(i32 %p0, %struct.0 %p1) {
entry:
  %0 = extractvalue %struct.0 %p1, 0
  %1 = getelementptr i32, ptr %0, i32 %p0
  %2 = load i32, ptr %1
  %3 = xor i32 %2, -2147483648
  %4 = and i32 %3, 3
  %5 = icmp eq i32 %4, 0
  %6 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %5)
  %7 = call i32 @ilgpu.predicate_barrier(i1 %5)
  %8 = icmp eq i32 %4, 1
  %9 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %8)
  %10 = call i32 @ilgpu.predicate_barrier(i1 %8)
  %11 = icmp eq i32 %4, 2
  %12 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %11)
  %13 = call i32 @ilgpu.predicate_barrier(i1 %11)
  %14 = call i32 @ilgpu.group.dim()
  %15 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 %14)
  %16 = call i32 @ilgpu.subgroup.index()
  %17 = shl i32 %16, 5
  %18 = icmp eq i32 %4, 3
  %19 = add i32 %7, %10
  %20 = add i32 %19, %13
  %21 = call i32 @ilgpu.subgroup.lane()
  %22 = add i32 %6, %9
  %23 = add i32 %22, %12
  %24 = sub i32 %21, %23
  %25 = add i32 %20, %24
  %26 = add i32 %19, %12
  %27 = add i32 %7, %9
  %28 = select i1 %8, i32 %27, i32 %6
  %29 = select i1 %11, i32 %26, i32 %28
  %30 = select i1 %18, i32 %25, i32 %29
  %31 = add i32 %17, %30
  %32 = getelementptr i32, ptr %15, i32 %31
  store i32 %2, ptr %32
  call void @ilgpu.barrier.warp()
  %33 = add i32 %17, %21
  %34 = getelementptr i32, ptr %15, i32 %33
  %35 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %36 = xor i32 %35, -2147483648
  %37 = ashr i32 %36, 2
  %38 = and i32 %37, 3
  %39 = icmp eq i32 %38, 0
  %40 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %39)
  %41 = call i32 @ilgpu.predicate_barrier(i1 %39)
  %42 = icmp eq i32 %38, 1
  %43 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %42)
  %44 = call i32 @ilgpu.predicate_barrier(i1 %42)
  %45 = icmp eq i32 %38, 2
  %46 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %45)
  %47 = call i32 @ilgpu.predicate_barrier(i1 %45)
  %48 = icmp eq i32 %38, 3
  %49 = add i32 %41, %44
  %50 = add i32 %49, %47
  %51 = add i32 %40, %43
  %52 = add i32 %51, %46
  %53 = sub i32 %21, %52
  %54 = add i32 %50, %53
  %55 = add i32 %49, %46
  %56 = add i32 %41, %43
  %57 = select i1 %42, i32 %56, i32 %40
  %58 = select i1 %45, i32 %55, i32 %57
  %59 = select i1 %48, i32 %54, i32 %58
  %60 = add i32 %17, %59
  %61 = getelementptr i32, ptr %15, i32 %60
  store i32 %35, ptr %61
  call void @ilgpu.barrier.warp()
  %62 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %63 = xor i32 %62, -2147483648
  %64 = ashr i32 %63, 4
  %65 = and i32 %64, 3
  %66 = icmp eq i32 %65, 0
  %67 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %66)
  %68 = call i32 @ilgpu.predicate_barrier(i1 %66)
  %69 = icmp eq i32 %65, 1
  %70 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %69)
  %71 = call i32 @ilgpu.predicate_barrier(i1 %69)
  %72 = icmp eq i32 %65, 2
  %73 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %72)
  %74 = call i32 @ilgpu.predicate_barrier(i1 %72)
  %75 = icmp eq i32 %65, 3
  %76 = add i32 %68, %71
  %77 = add i32 %76, %74
  %78 = add i32 %67, %70
  %79 = add i32 %78, %73
  %80 = sub i32 %21, %79
  %81 = add i32 %77, %80
  %82 = add i32 %76, %73
  %83 = add i32 %68, %70
  %84 = select i1 %69, i32 %83, i32 %67
  %85 = select i1 %72, i32 %82, i32 %84
  %86 = select i1 %75, i32 %81, i32 %85
  %87 = add i32 %17, %86
  %88 = getelementptr i32, ptr %15, i32 %87
  store i32 %62, ptr %88
  call void @ilgpu.barrier.warp()
  %89 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %90 = xor i32 %89, -2147483648
  %91 = ashr i32 %90, 6
  %92 = and i32 %91, 3
  %93 = icmp eq i32 %92, 0
  %94 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %93)
  %95 = call i32 @ilgpu.predicate_barrier(i1 %93)
  %96 = icmp eq i32 %92, 1
  %97 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %96)
  %98 = call i32 @ilgpu.predicate_barrier(i1 %96)
  %99 = icmp eq i32 %92, 2
  %100 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %99)
  %101 = call i32 @ilgpu.predicate_barrier(i1 %99)
  %102 = icmp eq i32 %92, 3
  %103 = add i32 %95, %98
  %104 = add i32 %103, %101
  %105 = add i32 %94, %97
  %106 = add i32 %105, %100
  %107 = sub i32 %21, %106
  %108 = add i32 %104, %107
  %109 = add i32 %103, %100
  %110 = add i32 %95, %97
  %111 = select i1 %96, i32 %110, i32 %94
  %112 = select i1 %99, i32 %109, i32 %111
  %113 = select i1 %102, i32 %108, i32 %112
  %114 = add i32 %17, %113
  %115 = getelementptr i32, ptr %15, i32 %114
  store i32 %89, ptr %115
  call void @ilgpu.barrier.warp()
  %116 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %117 = xor i32 %116, -2147483648
  %118 = ashr i32 %117, 8
  %119 = and i32 %118, 3
  %120 = icmp eq i32 %119, 0
  %121 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %120)
  %122 = call i32 @ilgpu.predicate_barrier(i1 %120)
  %123 = icmp eq i32 %119, 1
  %124 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %123)
  %125 = call i32 @ilgpu.predicate_barrier(i1 %123)
  %126 = icmp eq i32 %119, 2
  %127 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %126)
  %128 = call i32 @ilgpu.predicate_barrier(i1 %126)
  %129 = icmp eq i32 %119, 3
  %130 = add i32 %122, %125
  %131 = add i32 %130, %128
  %132 = add i32 %121, %124
  %133 = add i32 %132, %127
  %134 = sub i32 %21, %133
  %135 = add i32 %131, %134
  %136 = add i32 %130, %127
  %137 = add i32 %122, %124
  %138 = select i1 %123, i32 %137, i32 %121
  %139 = select i1 %126, i32 %136, i32 %138
  %140 = select i1 %129, i32 %135, i32 %139
  %141 = add i32 %17, %140
  %142 = getelementptr i32, ptr %15, i32 %141
  store i32 %116, ptr %142
  call void @ilgpu.barrier.warp()
  %143 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %144 = xor i32 %143, -2147483648
  %145 = ashr i32 %144, 10
  %146 = and i32 %145, 3
  %147 = icmp eq i32 %146, 0
  %148 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %147)
  %149 = call i32 @ilgpu.predicate_barrier(i1 %147)
  %150 = icmp eq i32 %146, 1
  %151 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %150)
  %152 = call i32 @ilgpu.predicate_barrier(i1 %150)
  %153 = icmp eq i32 %146, 2
  %154 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %153)
  %155 = call i32 @ilgpu.predicate_barrier(i1 %153)
  %156 = icmp eq i32 %146, 3
  %157 = add i32 %149, %152
  %158 = add i32 %157, %155
  %159 = add i32 %148, %151
  %160 = add i32 %159, %154
  %161 = sub i32 %21, %160
  %162 = add i32 %158, %161
  %163 = add i32 %157, %154
  %164 = add i32 %149, %151
  %165 = select i1 %150, i32 %164, i32 %148
  %166 = select i1 %153, i32 %163, i32 %165
  %167 = select i1 %156, i32 %162, i32 %166
  %168 = add i32 %17, %167
  %169 = getelementptr i32, ptr %15, i32 %168
  store i32 %143, ptr %169
  call void @ilgpu.barrier.warp()
  %170 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %171 = xor i32 %170, -2147483648
  %172 = ashr i32 %171, 12
  %173 = and i32 %172, 3
  %174 = icmp eq i32 %173, 0
  %175 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %174)
  %176 = call i32 @ilgpu.predicate_barrier(i1 %174)
  %177 = icmp eq i32 %173, 1
  %178 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %177)
  %179 = call i32 @ilgpu.predicate_barrier(i1 %177)
  %180 = icmp eq i32 %173, 2
  %181 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %180)
  %182 = call i32 @ilgpu.predicate_barrier(i1 %180)
  %183 = icmp eq i32 %173, 3
  %184 = add i32 %176, %179
  %185 = add i32 %184, %182
  %186 = add i32 %175, %178
  %187 = add i32 %186, %181
  %188 = sub i32 %21, %187
  %189 = add i32 %185, %188
  %190 = add i32 %184, %181
  %191 = add i32 %176, %178
  %192 = select i1 %177, i32 %191, i32 %175
  %193 = select i1 %180, i32 %190, i32 %192
  %194 = select i1 %183, i32 %189, i32 %193
  %195 = add i32 %17, %194
  %196 = getelementptr i32, ptr %15, i32 %195
  store i32 %170, ptr %196
  call void @ilgpu.barrier.warp()
  %197 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %198 = xor i32 %197, -2147483648
  %199 = ashr i32 %198, 14
  %200 = and i32 %199, 3
  %201 = icmp eq i32 %200, 0
  %202 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %201)
  %203 = call i32 @ilgpu.predicate_barrier(i1 %201)
  %204 = icmp eq i32 %200, 1
  %205 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %204)
  %206 = call i32 @ilgpu.predicate_barrier(i1 %204)
  %207 = icmp eq i32 %200, 2
  %208 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %207)
  %209 = call i32 @ilgpu.predicate_barrier(i1 %207)
  %210 = icmp eq i32 %200, 3
  %211 = add i32 %203, %206
  %212 = add i32 %211, %209
  %213 = add i32 %202, %205
  %214 = add i32 %213, %208
  %215 = sub i32 %21, %214
  %216 = add i32 %212, %215
  %217 = add i32 %211, %208
  %218 = add i32 %203, %205
  %219 = select i1 %204, i32 %218, i32 %202
  %220 = select i1 %207, i32 %217, i32 %219
  %221 = select i1 %210, i32 %216, i32 %220
  %222 = add i32 %17, %221
  %223 = getelementptr i32, ptr %15, i32 %222
  store i32 %197, ptr %223
  call void @ilgpu.barrier.warp()
  %224 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %225 = xor i32 %224, -2147483648
  %226 = ashr i32 %225, 16
  %227 = and i32 %226, 3
  %228 = icmp eq i32 %227, 0
  %229 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %228)
  %230 = call i32 @ilgpu.predicate_barrier(i1 %228)
  %231 = icmp eq i32 %227, 1
  %232 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %231)
  %233 = call i32 @ilgpu.predicate_barrier(i1 %231)
  %234 = icmp eq i32 %227, 2
  %235 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %234)
  %236 = call i32 @ilgpu.predicate_barrier(i1 %234)
  %237 = icmp eq i32 %227, 3
  %238 = add i32 %230, %233
  %239 = add i32 %238, %236
  %240 = add i32 %229, %232
  %241 = add i32 %240, %235
  %242 = sub i32 %21, %241
  %243 = add i32 %239, %242
  %244 = add i32 %238, %235
  %245 = add i32 %230, %232
  %246 = select i1 %231, i32 %245, i32 %229
  %247 = select i1 %234, i32 %244, i32 %246
  %248 = select i1 %237, i32 %243, i32 %247
  %249 = add i32 %17, %248
  %250 = getelementptr i32, ptr %15, i32 %249
  store i32 %224, ptr %250
  call void @ilgpu.barrier.warp()
  %251 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %252 = xor i32 %251, -2147483648
  %253 = ashr i32 %252, 18
  %254 = and i32 %253, 3
  %255 = icmp eq i32 %254, 0
  %256 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %255)
  %257 = call i32 @ilgpu.predicate_barrier(i1 %255)
  %258 = icmp eq i32 %254, 1
  %259 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %258)
  %260 = call i32 @ilgpu.predicate_barrier(i1 %258)
  %261 = icmp eq i32 %254, 2
  %262 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %261)
  %263 = call i32 @ilgpu.predicate_barrier(i1 %261)
  %264 = icmp eq i32 %254, 3
  %265 = add i32 %257, %260
  %266 = add i32 %265, %263
  %267 = add i32 %256, %259
  %268 = add i32 %267, %262
  %269 = sub i32 %21, %268
  %270 = add i32 %266, %269
  %271 = add i32 %265, %262
  %272 = add i32 %257, %259
  %273 = select i1 %258, i32 %272, i32 %256
  %274 = select i1 %261, i32 %271, i32 %273
  %275 = select i1 %264, i32 %270, i32 %274
  %276 = add i32 %17, %275
  %277 = getelementptr i32, ptr %15, i32 %276
  store i32 %251, ptr %277
  call void @ilgpu.barrier.warp()
  %278 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %279 = xor i32 %278, -2147483648
  %280 = ashr i32 %279, 20
  %281 = and i32 %280, 3
  %282 = icmp eq i32 %281, 0
  %283 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %282)
  %284 = call i32 @ilgpu.predicate_barrier(i1 %282)
  %285 = icmp eq i32 %281, 1
  %286 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %285)
  %287 = call i32 @ilgpu.predicate_barrier(i1 %285)
  %288 = icmp eq i32 %281, 2
  %289 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %288)
  %290 = call i32 @ilgpu.predicate_barrier(i1 %288)
  %291 = icmp eq i32 %281, 3
  %292 = add i32 %284, %287
  %293 = add i32 %292, %290
  %294 = add i32 %283, %286
  %295 = add i32 %294, %289
  %296 = sub i32 %21, %295
  %297 = add i32 %293, %296
  %298 = add i32 %292, %289
  %299 = add i32 %284, %286
  %300 = select i1 %285, i32 %299, i32 %283
  %301 = select i1 %288, i32 %298, i32 %300
  %302 = select i1 %291, i32 %297, i32 %301
  %303 = add i32 %17, %302
  %304 = getelementptr i32, ptr %15, i32 %303
  store i32 %278, ptr %304
  call void @ilgpu.barrier.warp()
  %305 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %306 = xor i32 %305, -2147483648
  %307 = ashr i32 %306, 22
  %308 = and i32 %307, 3
  %309 = icmp eq i32 %308, 0
  %310 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %309)
  %311 = call i32 @ilgpu.predicate_barrier(i1 %309)
  %312 = icmp eq i32 %308, 1
  %313 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %312)
  %314 = call i32 @ilgpu.predicate_barrier(i1 %312)
  %315 = icmp eq i32 %308, 2
  %316 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %315)
  %317 = call i32 @ilgpu.predicate_barrier(i1 %315)
  %318 = icmp eq i32 %308, 3
  %319 = add i32 %311, %314
  %320 = add i32 %319, %317
  %321 = add i32 %310, %313
  %322 = add i32 %321, %316
  %323 = sub i32 %21, %322
  %324 = add i32 %320, %323
  %325 = add i32 %319, %316
  %326 = add i32 %311, %313
  %327 = select i1 %312, i32 %326, i32 %310
  %328 = select i1 %315, i32 %325, i32 %327
  %329 = select i1 %318, i32 %324, i32 %328
  %330 = add i32 %17, %329
  %331 = getelementptr i32, ptr %15, i32 %330
  store i32 %305, ptr %331
  call void @ilgpu.barrier.warp()
  %332 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %333 = xor i32 %332, -2147483648
  %334 = ashr i32 %333, 24
  %335 = and i32 %334, 3
  %336 = icmp eq i32 %335, 0
  %337 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %336)
  %338 = call i32 @ilgpu.predicate_barrier(i1 %336)
  %339 = icmp eq i32 %335, 1
  %340 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %339)
  %341 = call i32 @ilgpu.predicate_barrier(i1 %339)
  %342 = icmp eq i32 %335, 2
  %343 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %342)
  %344 = call i32 @ilgpu.predicate_barrier(i1 %342)
  %345 = icmp eq i32 %335, 3
  %346 = add i32 %338, %341
  %347 = add i32 %346, %344
  %348 = add i32 %337, %340
  %349 = add i32 %348, %343
  %350 = sub i32 %21, %349
  %351 = add i32 %347, %350
  %352 = add i32 %346, %343
  %353 = add i32 %338, %340
  %354 = select i1 %339, i32 %353, i32 %337
  %355 = select i1 %342, i32 %352, i32 %354
  %356 = select i1 %345, i32 %351, i32 %355
  %357 = add i32 %17, %356
  %358 = getelementptr i32, ptr %15, i32 %357
  store i32 %332, ptr %358
  call void @ilgpu.barrier.warp()
  %359 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %360 = xor i32 %359, -2147483648
  %361 = ashr i32 %360, 26
  %362 = and i32 %361, 3
  %363 = icmp eq i32 %362, 0
  %364 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %363)
  %365 = call i32 @ilgpu.predicate_barrier(i1 %363)
  %366 = icmp eq i32 %362, 1
  %367 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %366)
  %368 = call i32 @ilgpu.predicate_barrier(i1 %366)
  %369 = icmp eq i32 %362, 2
  %370 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %369)
  %371 = call i32 @ilgpu.predicate_barrier(i1 %369)
  %372 = icmp eq i32 %362, 3
  %373 = add i32 %365, %368
  %374 = add i32 %373, %371
  %375 = add i32 %364, %367
  %376 = add i32 %375, %370
  %377 = sub i32 %21, %376
  %378 = add i32 %374, %377
  %379 = add i32 %373, %370
  %380 = add i32 %365, %367
  %381 = select i1 %366, i32 %380, i32 %364
  %382 = select i1 %369, i32 %379, i32 %381
  %383 = select i1 %372, i32 %378, i32 %382
  %384 = add i32 %17, %383
  %385 = getelementptr i32, ptr %15, i32 %384
  store i32 %359, ptr %385
  call void @ilgpu.barrier.warp()
  %386 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %387 = xor i32 %386, -2147483648
  %388 = ashr i32 %387, 28
  %389 = and i32 %388, 3
  %390 = icmp eq i32 %389, 0
  %391 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %390)
  %392 = call i32 @ilgpu.predicate_barrier(i1 %390)
  %393 = icmp eq i32 %389, 1
  %394 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %393)
  %395 = call i32 @ilgpu.predicate_barrier(i1 %393)
  %396 = icmp eq i32 %389, 2
  %397 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %396)
  %398 = call i32 @ilgpu.predicate_barrier(i1 %396)
  %399 = icmp eq i32 %389, 3
  %400 = add i32 %392, %395
  %401 = add i32 %400, %398
  %402 = add i32 %391, %394
  %403 = add i32 %402, %397
  %404 = sub i32 %21, %403
  %405 = add i32 %401, %404
  %406 = add i32 %400, %397
  %407 = add i32 %392, %394
  %408 = select i1 %393, i32 %407, i32 %391
  %409 = select i1 %396, i32 %406, i32 %408
  %410 = select i1 %399, i32 %405, i32 %409
  %411 = add i32 %17, %410
  %412 = getelementptr i32, ptr %15, i32 %411
  store i32 %386, ptr %412
  call void @ilgpu.barrier.warp()
  %413 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %414 = xor i32 %413, -2147483648
  %415 = ashr i32 %414, 30
  %416 = and i32 %415, 3
  %417 = icmp eq i32 %416, 0
  %418 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %417)
  %419 = call i32 @ilgpu.predicate_barrier(i1 %417)
  %420 = icmp eq i32 %416, 1
  %421 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %420)
  %422 = call i32 @ilgpu.predicate_barrier(i1 %420)
  %423 = icmp eq i32 %416, 2
  %424 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %423)
  %425 = call i32 @ilgpu.predicate_barrier(i1 %423)
  %426 = icmp eq i32 %416, 3
  %427 = add i32 %419, %422
  %428 = add i32 %427, %425
  %429 = add i32 %418, %421
  %430 = add i32 %429, %424
  %431 = sub i32 %21, %430
  %432 = add i32 %428, %431
  %433 = add i32 %427, %424
  %434 = add i32 %419, %421
  %435 = select i1 %420, i32 %434, i32 %418
  %436 = select i1 %423, i32 %433, i32 %435
  %437 = select i1 %426, i32 %432, i32 %436
  %438 = add i32 %17, %437
  %439 = getelementptr i32, ptr %15, i32 %438
  store i32 %413, ptr %439
  call void @ilgpu.barrier.warp()
  %440 = load i32, ptr %34
  call void @ilgpu.barrier.warp()
  %441 = extractvalue %struct.0 %p1, 0
  %442 = getelementptr i32, ptr %441, i32 %p0
  store i32 %440, ptr %442
  ret void

}

