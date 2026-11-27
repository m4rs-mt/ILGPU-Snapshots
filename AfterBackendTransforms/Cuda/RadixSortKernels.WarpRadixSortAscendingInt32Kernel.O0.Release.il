; stage: AfterBackendTransforms  backend: Cuda  opt: O0
; module: WarpRadixSortAscendingInt32Kernel  [intptr: i64]

%struct.0 = type { ptr<i32>, i64 }
%struct.1 = type { ptr<i32>, i64, i64, i8 }
%view.i32 = view i32

@g0 = internal global i32 zeroinitializer ; shared

define void @WarpRadixSortAscendingInt32Kernel(i32 %p0, %struct.1 %p1) {
entry:
  %0 = extractvalue %struct.1 %p1, 0 [Span: 2]
  %1 = extractvalue %struct.0 %0, 0
  %2 = getelementptr i32, ptr %1, i32 %p0
  %3 = load i32, ptr %2
  %4 = xor i32 %3, -2147483648
  %5 = and i32 %4, 3
  %6 = icmp eq i32 %5, 0
  %7 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %6)
  %8 = call i32 @ilgpu.predicate_barrier(i1 %6)
  %9 = icmp eq i32 %5, 1
  %10 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %9)
  %11 = call i32 @ilgpu.predicate_barrier(i1 %9)
  %12 = icmp eq i32 %5, 2
  %13 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %12)
  %14 = call i32 @ilgpu.predicate_barrier(i1 %12)
  %15 = call i32 @ilgpu.group.dim()
  %16 = call %view.i32 @ilgpu.view.new(ptr @g0, i64 %15)
  %17 = call i32 @ilgpu.subgroup.index()
  %18 = shl i32 %17, 5
  %19 = icmp eq i32 %5, 3
  %20 = add i32 %8, %11
  %21 = add i32 %20, %14
  %22 = call i32 @ilgpu.subgroup.lane()
  %23 = add i32 %7, %10
  %24 = add i32 %23, %13
  %25 = sub i32 %22, %24
  %26 = add i32 %21, %25
  %27 = add i32 %20, %13
  %28 = add i32 %8, %10
  %29 = select i1 %9, i32 %28, i32 %7
  %30 = select i1 %12, i32 %27, i32 %29
  %31 = select i1 %19, i32 %26, i32 %30
  %32 = add i32 %18, %31
  %33 = getelementptr i32, ptr %16, i32 %32
  store i32 %3, ptr %33
  call void @ilgpu.barrier.warp()
  %34 = add i32 %18, %22
  %35 = getelementptr i32, ptr %16, i32 %34
  %36 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %37 = xor i32 %36, -2147483648
  %38 = ashr i32 %37, 2
  %39 = and i32 %38, 3
  %40 = icmp eq i32 %39, 0
  %41 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %40)
  %42 = call i32 @ilgpu.predicate_barrier(i1 %40)
  %43 = icmp eq i32 %39, 1
  %44 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %43)
  %45 = call i32 @ilgpu.predicate_barrier(i1 %43)
  %46 = icmp eq i32 %39, 2
  %47 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %46)
  %48 = call i32 @ilgpu.predicate_barrier(i1 %46)
  %49 = icmp eq i32 %39, 3
  %50 = add i32 %42, %45
  %51 = add i32 %50, %48
  %52 = add i32 %41, %44
  %53 = add i32 %52, %47
  %54 = sub i32 %22, %53
  %55 = add i32 %51, %54
  %56 = add i32 %50, %47
  %57 = add i32 %42, %44
  %58 = select i1 %43, i32 %57, i32 %41
  %59 = select i1 %46, i32 %56, i32 %58
  %60 = select i1 %49, i32 %55, i32 %59
  %61 = add i32 %18, %60
  %62 = getelementptr i32, ptr %16, i32 %61
  store i32 %36, ptr %62
  call void @ilgpu.barrier.warp()
  %63 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %64 = xor i32 %63, -2147483648
  %65 = ashr i32 %64, 4
  %66 = and i32 %65, 3
  %67 = icmp eq i32 %66, 0
  %68 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %67)
  %69 = call i32 @ilgpu.predicate_barrier(i1 %67)
  %70 = icmp eq i32 %66, 1
  %71 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %70)
  %72 = call i32 @ilgpu.predicate_barrier(i1 %70)
  %73 = icmp eq i32 %66, 2
  %74 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %73)
  %75 = call i32 @ilgpu.predicate_barrier(i1 %73)
  %76 = icmp eq i32 %66, 3
  %77 = add i32 %69, %72
  %78 = add i32 %77, %75
  %79 = add i32 %68, %71
  %80 = add i32 %79, %74
  %81 = sub i32 %22, %80
  %82 = add i32 %78, %81
  %83 = add i32 %77, %74
  %84 = add i32 %69, %71
  %85 = select i1 %70, i32 %84, i32 %68
  %86 = select i1 %73, i32 %83, i32 %85
  %87 = select i1 %76, i32 %82, i32 %86
  %88 = add i32 %18, %87
  %89 = getelementptr i32, ptr %16, i32 %88
  store i32 %63, ptr %89
  call void @ilgpu.barrier.warp()
  %90 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %91 = xor i32 %90, -2147483648
  %92 = ashr i32 %91, 6
  %93 = and i32 %92, 3
  %94 = icmp eq i32 %93, 0
  %95 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %94)
  %96 = call i32 @ilgpu.predicate_barrier(i1 %94)
  %97 = icmp eq i32 %93, 1
  %98 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %97)
  %99 = call i32 @ilgpu.predicate_barrier(i1 %97)
  %100 = icmp eq i32 %93, 2
  %101 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %100)
  %102 = call i32 @ilgpu.predicate_barrier(i1 %100)
  %103 = icmp eq i32 %93, 3
  %104 = add i32 %96, %99
  %105 = add i32 %104, %102
  %106 = add i32 %95, %98
  %107 = add i32 %106, %101
  %108 = sub i32 %22, %107
  %109 = add i32 %105, %108
  %110 = add i32 %104, %101
  %111 = add i32 %96, %98
  %112 = select i1 %97, i32 %111, i32 %95
  %113 = select i1 %100, i32 %110, i32 %112
  %114 = select i1 %103, i32 %109, i32 %113
  %115 = add i32 %18, %114
  %116 = getelementptr i32, ptr %16, i32 %115
  store i32 %90, ptr %116
  call void @ilgpu.barrier.warp()
  %117 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %118 = xor i32 %117, -2147483648
  %119 = ashr i32 %118, 8
  %120 = and i32 %119, 3
  %121 = icmp eq i32 %120, 0
  %122 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %121)
  %123 = call i32 @ilgpu.predicate_barrier(i1 %121)
  %124 = icmp eq i32 %120, 1
  %125 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %124)
  %126 = call i32 @ilgpu.predicate_barrier(i1 %124)
  %127 = icmp eq i32 %120, 2
  %128 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %127)
  %129 = call i32 @ilgpu.predicate_barrier(i1 %127)
  %130 = icmp eq i32 %120, 3
  %131 = add i32 %123, %126
  %132 = add i32 %131, %129
  %133 = add i32 %122, %125
  %134 = add i32 %133, %128
  %135 = sub i32 %22, %134
  %136 = add i32 %132, %135
  %137 = add i32 %131, %128
  %138 = add i32 %123, %125
  %139 = select i1 %124, i32 %138, i32 %122
  %140 = select i1 %127, i32 %137, i32 %139
  %141 = select i1 %130, i32 %136, i32 %140
  %142 = add i32 %18, %141
  %143 = getelementptr i32, ptr %16, i32 %142
  store i32 %117, ptr %143
  call void @ilgpu.barrier.warp()
  %144 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %145 = xor i32 %144, -2147483648
  %146 = ashr i32 %145, 10
  %147 = and i32 %146, 3
  %148 = icmp eq i32 %147, 0
  %149 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %148)
  %150 = call i32 @ilgpu.predicate_barrier(i1 %148)
  %151 = icmp eq i32 %147, 1
  %152 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %151)
  %153 = call i32 @ilgpu.predicate_barrier(i1 %151)
  %154 = icmp eq i32 %147, 2
  %155 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %154)
  %156 = call i32 @ilgpu.predicate_barrier(i1 %154)
  %157 = icmp eq i32 %147, 3
  %158 = add i32 %150, %153
  %159 = add i32 %158, %156
  %160 = add i32 %149, %152
  %161 = add i32 %160, %155
  %162 = sub i32 %22, %161
  %163 = add i32 %159, %162
  %164 = add i32 %158, %155
  %165 = add i32 %150, %152
  %166 = select i1 %151, i32 %165, i32 %149
  %167 = select i1 %154, i32 %164, i32 %166
  %168 = select i1 %157, i32 %163, i32 %167
  %169 = add i32 %18, %168
  %170 = getelementptr i32, ptr %16, i32 %169
  store i32 %144, ptr %170
  call void @ilgpu.barrier.warp()
  %171 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %172 = xor i32 %171, -2147483648
  %173 = ashr i32 %172, 12
  %174 = and i32 %173, 3
  %175 = icmp eq i32 %174, 0
  %176 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %175)
  %177 = call i32 @ilgpu.predicate_barrier(i1 %175)
  %178 = icmp eq i32 %174, 1
  %179 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %178)
  %180 = call i32 @ilgpu.predicate_barrier(i1 %178)
  %181 = icmp eq i32 %174, 2
  %182 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %181)
  %183 = call i32 @ilgpu.predicate_barrier(i1 %181)
  %184 = icmp eq i32 %174, 3
  %185 = add i32 %177, %180
  %186 = add i32 %185, %183
  %187 = add i32 %176, %179
  %188 = add i32 %187, %182
  %189 = sub i32 %22, %188
  %190 = add i32 %186, %189
  %191 = add i32 %185, %182
  %192 = add i32 %177, %179
  %193 = select i1 %178, i32 %192, i32 %176
  %194 = select i1 %181, i32 %191, i32 %193
  %195 = select i1 %184, i32 %190, i32 %194
  %196 = add i32 %18, %195
  %197 = getelementptr i32, ptr %16, i32 %196
  store i32 %171, ptr %197
  call void @ilgpu.barrier.warp()
  %198 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %199 = xor i32 %198, -2147483648
  %200 = ashr i32 %199, 14
  %201 = and i32 %200, 3
  %202 = icmp eq i32 %201, 0
  %203 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %202)
  %204 = call i32 @ilgpu.predicate_barrier(i1 %202)
  %205 = icmp eq i32 %201, 1
  %206 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %205)
  %207 = call i32 @ilgpu.predicate_barrier(i1 %205)
  %208 = icmp eq i32 %201, 2
  %209 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %208)
  %210 = call i32 @ilgpu.predicate_barrier(i1 %208)
  %211 = icmp eq i32 %201, 3
  %212 = add i32 %204, %207
  %213 = add i32 %212, %210
  %214 = add i32 %203, %206
  %215 = add i32 %214, %209
  %216 = sub i32 %22, %215
  %217 = add i32 %213, %216
  %218 = add i32 %212, %209
  %219 = add i32 %204, %206
  %220 = select i1 %205, i32 %219, i32 %203
  %221 = select i1 %208, i32 %218, i32 %220
  %222 = select i1 %211, i32 %217, i32 %221
  %223 = add i32 %18, %222
  %224 = getelementptr i32, ptr %16, i32 %223
  store i32 %198, ptr %224
  call void @ilgpu.barrier.warp()
  %225 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %226 = xor i32 %225, -2147483648
  %227 = ashr i32 %226, 16
  %228 = and i32 %227, 3
  %229 = icmp eq i32 %228, 0
  %230 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %229)
  %231 = call i32 @ilgpu.predicate_barrier(i1 %229)
  %232 = icmp eq i32 %228, 1
  %233 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %232)
  %234 = call i32 @ilgpu.predicate_barrier(i1 %232)
  %235 = icmp eq i32 %228, 2
  %236 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %235)
  %237 = call i32 @ilgpu.predicate_barrier(i1 %235)
  %238 = icmp eq i32 %228, 3
  %239 = add i32 %231, %234
  %240 = add i32 %239, %237
  %241 = add i32 %230, %233
  %242 = add i32 %241, %236
  %243 = sub i32 %22, %242
  %244 = add i32 %240, %243
  %245 = add i32 %239, %236
  %246 = add i32 %231, %233
  %247 = select i1 %232, i32 %246, i32 %230
  %248 = select i1 %235, i32 %245, i32 %247
  %249 = select i1 %238, i32 %244, i32 %248
  %250 = add i32 %18, %249
  %251 = getelementptr i32, ptr %16, i32 %250
  store i32 %225, ptr %251
  call void @ilgpu.barrier.warp()
  %252 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %253 = xor i32 %252, -2147483648
  %254 = ashr i32 %253, 18
  %255 = and i32 %254, 3
  %256 = icmp eq i32 %255, 0
  %257 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %256)
  %258 = call i32 @ilgpu.predicate_barrier(i1 %256)
  %259 = icmp eq i32 %255, 1
  %260 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %259)
  %261 = call i32 @ilgpu.predicate_barrier(i1 %259)
  %262 = icmp eq i32 %255, 2
  %263 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %262)
  %264 = call i32 @ilgpu.predicate_barrier(i1 %262)
  %265 = icmp eq i32 %255, 3
  %266 = add i32 %258, %261
  %267 = add i32 %266, %264
  %268 = add i32 %257, %260
  %269 = add i32 %268, %263
  %270 = sub i32 %22, %269
  %271 = add i32 %267, %270
  %272 = add i32 %266, %263
  %273 = add i32 %258, %260
  %274 = select i1 %259, i32 %273, i32 %257
  %275 = select i1 %262, i32 %272, i32 %274
  %276 = select i1 %265, i32 %271, i32 %275
  %277 = add i32 %18, %276
  %278 = getelementptr i32, ptr %16, i32 %277
  store i32 %252, ptr %278
  call void @ilgpu.barrier.warp()
  %279 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %280 = xor i32 %279, -2147483648
  %281 = ashr i32 %280, 20
  %282 = and i32 %281, 3
  %283 = icmp eq i32 %282, 0
  %284 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %283)
  %285 = call i32 @ilgpu.predicate_barrier(i1 %283)
  %286 = icmp eq i32 %282, 1
  %287 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %286)
  %288 = call i32 @ilgpu.predicate_barrier(i1 %286)
  %289 = icmp eq i32 %282, 2
  %290 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %289)
  %291 = call i32 @ilgpu.predicate_barrier(i1 %289)
  %292 = icmp eq i32 %282, 3
  %293 = add i32 %285, %288
  %294 = add i32 %293, %291
  %295 = add i32 %284, %287
  %296 = add i32 %295, %290
  %297 = sub i32 %22, %296
  %298 = add i32 %294, %297
  %299 = add i32 %293, %290
  %300 = add i32 %285, %287
  %301 = select i1 %286, i32 %300, i32 %284
  %302 = select i1 %289, i32 %299, i32 %301
  %303 = select i1 %292, i32 %298, i32 %302
  %304 = add i32 %18, %303
  %305 = getelementptr i32, ptr %16, i32 %304
  store i32 %279, ptr %305
  call void @ilgpu.barrier.warp()
  %306 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %307 = xor i32 %306, -2147483648
  %308 = ashr i32 %307, 22
  %309 = and i32 %308, 3
  %310 = icmp eq i32 %309, 0
  %311 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %310)
  %312 = call i32 @ilgpu.predicate_barrier(i1 %310)
  %313 = icmp eq i32 %309, 1
  %314 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %313)
  %315 = call i32 @ilgpu.predicate_barrier(i1 %313)
  %316 = icmp eq i32 %309, 2
  %317 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %316)
  %318 = call i32 @ilgpu.predicate_barrier(i1 %316)
  %319 = icmp eq i32 %309, 3
  %320 = add i32 %312, %315
  %321 = add i32 %320, %318
  %322 = add i32 %311, %314
  %323 = add i32 %322, %317
  %324 = sub i32 %22, %323
  %325 = add i32 %321, %324
  %326 = add i32 %320, %317
  %327 = add i32 %312, %314
  %328 = select i1 %313, i32 %327, i32 %311
  %329 = select i1 %316, i32 %326, i32 %328
  %330 = select i1 %319, i32 %325, i32 %329
  %331 = add i32 %18, %330
  %332 = getelementptr i32, ptr %16, i32 %331
  store i32 %306, ptr %332
  call void @ilgpu.barrier.warp()
  %333 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %334 = xor i32 %333, -2147483648
  %335 = ashr i32 %334, 24
  %336 = and i32 %335, 3
  %337 = icmp eq i32 %336, 0
  %338 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %337)
  %339 = call i32 @ilgpu.predicate_barrier(i1 %337)
  %340 = icmp eq i32 %336, 1
  %341 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %340)
  %342 = call i32 @ilgpu.predicate_barrier(i1 %340)
  %343 = icmp eq i32 %336, 2
  %344 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %343)
  %345 = call i32 @ilgpu.predicate_barrier(i1 %343)
  %346 = icmp eq i32 %336, 3
  %347 = add i32 %339, %342
  %348 = add i32 %347, %345
  %349 = add i32 %338, %341
  %350 = add i32 %349, %344
  %351 = sub i32 %22, %350
  %352 = add i32 %348, %351
  %353 = add i32 %347, %344
  %354 = add i32 %339, %341
  %355 = select i1 %340, i32 %354, i32 %338
  %356 = select i1 %343, i32 %353, i32 %355
  %357 = select i1 %346, i32 %352, i32 %356
  %358 = add i32 %18, %357
  %359 = getelementptr i32, ptr %16, i32 %358
  store i32 %333, ptr %359
  call void @ilgpu.barrier.warp()
  %360 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %361 = xor i32 %360, -2147483648
  %362 = ashr i32 %361, 26
  %363 = and i32 %362, 3
  %364 = icmp eq i32 %363, 0
  %365 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %364)
  %366 = call i32 @ilgpu.predicate_barrier(i1 %364)
  %367 = icmp eq i32 %363, 1
  %368 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %367)
  %369 = call i32 @ilgpu.predicate_barrier(i1 %367)
  %370 = icmp eq i32 %363, 2
  %371 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %370)
  %372 = call i32 @ilgpu.predicate_barrier(i1 %370)
  %373 = icmp eq i32 %363, 3
  %374 = add i32 %366, %369
  %375 = add i32 %374, %372
  %376 = add i32 %365, %368
  %377 = add i32 %376, %371
  %378 = sub i32 %22, %377
  %379 = add i32 %375, %378
  %380 = add i32 %374, %371
  %381 = add i32 %366, %368
  %382 = select i1 %367, i32 %381, i32 %365
  %383 = select i1 %370, i32 %380, i32 %382
  %384 = select i1 %373, i32 %379, i32 %383
  %385 = add i32 %18, %384
  %386 = getelementptr i32, ptr %16, i32 %385
  store i32 %360, ptr %386
  call void @ilgpu.barrier.warp()
  %387 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %388 = xor i32 %387, -2147483648
  %389 = ashr i32 %388, 28
  %390 = and i32 %389, 3
  %391 = icmp eq i32 %390, 0
  %392 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %391)
  %393 = call i32 @ilgpu.predicate_barrier(i1 %391)
  %394 = icmp eq i32 %390, 1
  %395 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %394)
  %396 = call i32 @ilgpu.predicate_barrier(i1 %394)
  %397 = icmp eq i32 %390, 2
  %398 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %397)
  %399 = call i32 @ilgpu.predicate_barrier(i1 %397)
  %400 = icmp eq i32 %390, 3
  %401 = add i32 %393, %396
  %402 = add i32 %401, %399
  %403 = add i32 %392, %395
  %404 = add i32 %403, %398
  %405 = sub i32 %22, %404
  %406 = add i32 %402, %405
  %407 = add i32 %401, %398
  %408 = add i32 %393, %395
  %409 = select i1 %394, i32 %408, i32 %392
  %410 = select i1 %397, i32 %407, i32 %409
  %411 = select i1 %400, i32 %406, i32 %410
  %412 = add i32 %18, %411
  %413 = getelementptr i32, ptr %16, i32 %412
  store i32 %387, ptr %413
  call void @ilgpu.barrier.warp()
  %414 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %415 = xor i32 %414, -2147483648
  %416 = ashr i32 %415, 30
  %417 = and i32 %416, 3
  %418 = icmp eq i32 %417, 0
  %419 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %418)
  %420 = call i32 @ilgpu.predicate_barrier(i1 %418)
  %421 = icmp eq i32 %417, 1
  %422 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %421)
  %423 = call i32 @ilgpu.predicate_barrier(i1 %421)
  %424 = icmp eq i32 %417, 2
  %425 = call i32 @ilgpu.predicate_barrier.exclusive_popcount(i1 %424)
  %426 = call i32 @ilgpu.predicate_barrier(i1 %424)
  %427 = icmp eq i32 %417, 3
  %428 = add i32 %420, %423
  %429 = add i32 %428, %426
  %430 = add i32 %419, %422
  %431 = add i32 %430, %425
  %432 = sub i32 %22, %431
  %433 = add i32 %429, %432
  %434 = add i32 %428, %425
  %435 = add i32 %420, %422
  %436 = select i1 %421, i32 %435, i32 %419
  %437 = select i1 %424, i32 %434, i32 %436
  %438 = select i1 %427, i32 %433, i32 %437
  %439 = add i32 %18, %438
  %440 = getelementptr i32, ptr %16, i32 %439
  store i32 %414, ptr %440
  call void @ilgpu.barrier.warp()
  %441 = load i32, ptr %35
  call void @ilgpu.barrier.warp()
  %442 = extractvalue %struct.1 %p1, 0 [Span: 2]
  %443 = extractvalue %struct.0 %442, 0
  %444 = getelementptr i32, ptr %443, i32 %p0
  store i32 %441, ptr %444
  ret void

}

