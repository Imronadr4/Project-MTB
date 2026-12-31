
C:/Users/andriansyah/Documents/Lev3/Type2/ch06_ex03_connect/build/CYBT-423054-EVAL/Debug/app.elf:     file format elf32-littlearm


Disassembly of section .text:

00212eec <application_start_internal>:
  212eec:	b510      	push	{r4, lr}
  212eee:	4b03      	ldr	r3, [pc, #12]	@ (212efc <application_start_internal+0x10>)
  212ef0:	4798      	blx	r3
  212ef2:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  212ef6:	4b02      	ldr	r3, [pc, #8]	@ (212f00 <application_start_internal+0x14>)
  212ef8:	4718      	bx	r3
  212efa:	bf00      	nop
  212efc:	002133ed 	.word	0x002133ed
  212f00:	00213145 	.word	0x00213145

00212f04 <app_bt_management_callback>:
  212f04:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
  212f06:	4b23      	ldr	r3, [pc, #140]	@ (212f94 <INIT_PATCH_TABLE+0x58>)
  212f08:	4c23      	ldr	r4, [pc, #140]	@ (212f98 <INIT_PATCH_TABLE+0x5c>)
  212f0a:	4605      	mov	r5, r0
  212f0c:	460e      	mov	r6, r1
  212f0e:	4798      	blx	r3
  212f10:	2100      	movs	r1, #0
  212f12:	9000      	str	r0, [sp, #0]
  212f14:	4a21      	ldr	r2, [pc, #132]	@ (212f9c <INIT_PATCH_TABLE+0x60>)
  212f16:	462b      	mov	r3, r5
  212f18:	4608      	mov	r0, r1
  212f1a:	47a0      	blx	r4
  212f1c:	2d13      	cmp	r5, #19
  212f1e:	d036      	beq.n	212f8e <INIT_PATCH_TABLE+0x52>
  212f20:	2d16      	cmp	r5, #22
  212f22:	d024      	beq.n	212f6e <INIT_PATCH_TABLE+0x32>
  212f24:	bb05      	cbnz	r5, 212f68 <INIT_PATCH_TABLE+0x2c>
  212f26:	8835      	ldrh	r5, [r6, #0]
  212f28:	b9f5      	cbnz	r5, 212f68 <INIT_PATCH_TABLE+0x2c>
  212f2a:	4b1d      	ldr	r3, [pc, #116]	@ (212fa0 <INIT_PATCH_TABLE+0x64>)
  212f2c:	a802      	add	r0, sp, #8
  212f2e:	4798      	blx	r3
  212f30:	4a1c      	ldr	r2, [pc, #112]	@ (212fa4 <INIT_PATCH_TABLE+0x68>)
  212f32:	4629      	mov	r1, r5
  212f34:	ab02      	add	r3, sp, #8
  212f36:	4628      	mov	r0, r5
  212f38:	47a0      	blx	r4
  212f3a:	481b      	ldr	r0, [pc, #108]	@ (212fa8 <INIT_PATCH_TABLE+0x6c>)
  212f3c:	4b1b      	ldr	r3, [pc, #108]	@ (212fac <INIT_PATCH_TABLE+0x70>)
  212f3e:	4798      	blx	r3
  212f40:	2001      	movs	r0, #1
  212f42:	4b1b      	ldr	r3, [pc, #108]	@ (212fb0 <INIT_PATCH_TABLE+0x74>)
  212f44:	4798      	blx	r3
  212f46:	4b1b      	ldr	r3, [pc, #108]	@ (212fb4 <INIT_PATCH_TABLE+0x78>)
  212f48:	4798      	blx	r3
  212f4a:	4a1b      	ldr	r2, [pc, #108]	@ (212fb8 <INIT_PATCH_TABLE+0x7c>)
  212f4c:	4629      	mov	r1, r5
  212f4e:	4628      	mov	r0, r5
  212f50:	47a0      	blx	r4
  212f52:	4a1a      	ldr	r2, [pc, #104]	@ (212fbc <INIT_PATCH_TABLE+0x80>)
  212f54:	4629      	mov	r1, r5
  212f56:	4628      	mov	r0, r5
  212f58:	47a0      	blx	r4
  212f5a:	4a17      	ldr	r2, [pc, #92]	@ (212fb8 <INIT_PATCH_TABLE+0x7c>)
  212f5c:	4629      	mov	r1, r5
  212f5e:	4628      	mov	r0, r5
  212f60:	47a0      	blx	r4
  212f62:	4817      	ldr	r0, [pc, #92]	@ (212fc0 <INIT_PATCH_TABLE+0x84>)
  212f64:	4b17      	ldr	r3, [pc, #92]	@ (212fc4 <INIT_PATCH_TABLE+0x88>)
  212f66:	4798      	blx	r3
  212f68:	2000      	movs	r0, #0
  212f6a:	b004      	add	sp, #16
  212f6c:	bd70      	pop	{r4, r5, r6, pc}
  212f6e:	7831      	ldrb	r1, [r6, #0]
  212f70:	2901      	cmp	r1, #1
  212f72:	d007      	beq.n	212f84 <INIT_PATCH_TABLE+0x48>
  212f74:	2902      	cmp	r1, #2
  212f76:	d008      	beq.n	212f8a <INIT_PATCH_TABLE+0x4e>
  212f78:	2900      	cmp	r1, #0
  212f7a:	d1f5      	bne.n	212f68 <INIT_PATCH_TABLE+0x2c>
  212f7c:	4a12      	ldr	r2, [pc, #72]	@ (212fc8 <INIT_PATCH_TABLE+0x8c>)
  212f7e:	4608      	mov	r0, r1
  212f80:	47a0      	blx	r4
  212f82:	e7f1      	b.n	212f68 <INIT_PATCH_TABLE+0x2c>
  212f84:	4a11      	ldr	r2, [pc, #68]	@ (212fcc <INIT_PATCH_TABLE+0x90>)
  212f86:	2100      	movs	r1, #0
  212f88:	e7f9      	b.n	212f7e <INIT_PATCH_TABLE+0x42>
  212f8a:	4a11      	ldr	r2, [pc, #68]	@ (212fd0 <INIT_PATCH_TABLE+0x94>)
  212f8c:	e7fb      	b.n	212f86 <INIT_PATCH_TABLE+0x4a>
  212f8e:	f641 70ad 	movw	r0, #8109	@ 0x1fad
  212f92:	e7ea      	b.n	212f6a <INIT_PATCH_TABLE+0x2e>
  212f94:	00213345 	.word	0x00213345
  212f98:	00033c81 	.word	0x00033c81
  212f9c:	00213a0c 	.word	0x00213a0c
  212fa0:	0006d13d 	.word	0x0006d13d
  212fa4:	00213a32 	.word	0x00213a32
  212fa8:	002131f9 	.word	0x002131f9
  212fac:	00039a41 	.word	0x00039a41
  212fb0:	00039a67 	.word	0x00039a67
  212fb4:	000399fd 	.word	0x000399fd
  212fb8:	00213a59 	.word	0x00213a59
  212fbc:	00213a7b 	.word	0x00213a7b
  212fc0:	00212fd5 	.word	0x00212fd5
  212fc4:	0006d6a9 	.word	0x0006d6a9
  212fc8:	00213a9d 	.word	0x00213a9d
  212fcc:	00213ab1 	.word	0x00213ab1
  212fd0:	00213ac7 	.word	0x00213ac7

00212fd4 <app_bt_gatt_callback>:
  212fd4:	e92d 43f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
  212fd8:	460c      	mov	r4, r1
  212fda:	4d27      	ldr	r5, [pc, #156]	@ (213078 <app_bt_gatt_callback+0xa4>)
  212fdc:	4601      	mov	r1, r0
  212fde:	b140      	cbz	r0, 212ff2 <app_bt_gatt_callback+0x1e>
  212fe0:	2801      	cmp	r0, #1
  212fe2:	d022      	beq.n	21302a <app_bt_gatt_callback+0x56>
  212fe4:	2100      	movs	r1, #0
  212fe6:	9000      	str	r0, [sp, #0]
  212fe8:	4603      	mov	r3, r0
  212fea:	4a24      	ldr	r2, [pc, #144]	@ (21307c <app_bt_gatt_callback+0xa8>)
  212fec:	4608      	mov	r0, r1
  212fee:	47a8      	blx	r5
  212ff0:	e00d      	b.n	21300e <app_bt_gatt_callback+0x3a>
  212ff2:	68a6      	ldr	r6, [r4, #8]
  212ff4:	f8d4 8000 	ldr.w	r8, [r4]
  212ff8:	f8b4 9006 	ldrh.w	r9, [r4, #6]
  212ffc:	4f20      	ldr	r7, [pc, #128]	@ (213080 <app_bt_gatt_callback+0xac>)
  212ffe:	b146      	cbz	r6, 213012 <app_bt_gatt_callback+0x3e>
  213000:	4643      	mov	r3, r8
  213002:	4a20      	ldr	r2, [pc, #128]	@ (213084 <app_bt_gatt_callback+0xb0>)
  213004:	f8cd 9000 	str.w	r9, [sp]
  213008:	47a8      	blx	r5
  21300a:	88e3      	ldrh	r3, [r4, #6]
  21300c:	803b      	strh	r3, [r7, #0]
  21300e:	2000      	movs	r0, #0
  213010:	e02f      	b.n	213072 <app_bt_gatt_callback+0x9e>
  213012:	4b1d      	ldr	r3, [pc, #116]	@ (213088 <app_bt_gatt_callback+0xb4>)
  213014:	89a0      	ldrh	r0, [r4, #12]
  213016:	4798      	blx	r3
  213018:	4a1c      	ldr	r2, [pc, #112]	@ (21308c <app_bt_gatt_callback+0xb8>)
  21301a:	e9cd 9000 	strd	r9, r0, [sp]
  21301e:	4643      	mov	r3, r8
  213020:	4631      	mov	r1, r6
  213022:	4630      	mov	r0, r6
  213024:	47a8      	blx	r5
  213026:	803e      	strh	r6, [r7, #0]
  213028:	e7f1      	b.n	21300e <app_bt_gatt_callback+0x3a>
  21302a:	78e3      	ldrb	r3, [r4, #3]
  21302c:	b123      	cbz	r3, 213038 <app_bt_gatt_callback+0x64>
  21302e:	f103 0273 	add.w	r2, r3, #115	@ 0x73
  213032:	b2d2      	uxtb	r2, r2
  213034:	2a01      	cmp	r2, #1
  213036:	d817      	bhi.n	213068 <app_bt_gatt_callback+0x94>
  213038:	2100      	movs	r1, #0
  21303a:	4a15      	ldr	r2, [pc, #84]	@ (213090 <app_bt_gatt_callback+0xbc>)
  21303c:	4608      	mov	r0, r1
  21303e:	47a8      	blx	r5
  213040:	78a3      	ldrb	r3, [r4, #2]
  213042:	2b02      	cmp	r3, #2
  213044:	d1e3      	bne.n	21300e <app_bt_gatt_callback+0x3a>
  213046:	4b13      	ldr	r3, [pc, #76]	@ (213094 <app_bt_gatt_callback+0xc0>)
  213048:	88a2      	ldrh	r2, [r4, #4]
  21304a:	881b      	ldrh	r3, [r3, #0]
  21304c:	429a      	cmp	r2, r3
  21304e:	d1de      	bne.n	21300e <app_bt_gatt_callback+0x3a>
  213050:	4e0b      	ldr	r6, [pc, #44]	@ (213080 <app_bt_gatt_callback+0xac>)
  213052:	68e1      	ldr	r1, [r4, #12]
  213054:	4b10      	ldr	r3, [pc, #64]	@ (213098 <app_bt_gatt_callback+0xc4>)
  213056:	2201      	movs	r2, #1
  213058:	1cb0      	adds	r0, r6, #2
  21305a:	4798      	blx	r3
  21305c:	2100      	movs	r1, #0
  21305e:	8873      	ldrh	r3, [r6, #2]
  213060:	4a0e      	ldr	r2, [pc, #56]	@ (21309c <app_bt_gatt_callback+0xc8>)
  213062:	4608      	mov	r0, r1
  213064:	47a8      	blx	r5
  213066:	e7d2      	b.n	21300e <app_bt_gatt_callback+0x3a>
  213068:	2100      	movs	r1, #0
  21306a:	4a0d      	ldr	r2, [pc, #52]	@ (2130a0 <app_bt_gatt_callback+0xcc>)
  21306c:	4608      	mov	r0, r1
  21306e:	47a8      	blx	r5
  213070:	2085      	movs	r0, #133	@ 0x85
  213072:	b003      	add	sp, #12
  213074:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
  213078:	00033c81 	.word	0x00033c81
  21307c:	00213bab 	.word	0x00213bab
  213080:	0021470c 	.word	0x0021470c
  213084:	00213adc 	.word	0x00213adc
  213088:	0021335d 	.word	0x0021335d
  21308c:	00213b08 	.word	0x00213b08
  213090:	00213b48 	.word	0x00213b48
  213094:	00214700 	.word	0x00214700
  213098:	0009d55b 	.word	0x0009d55b
  21309c:	00213b70 	.word	0x00213b70
  2130a0:	00213b83 	.word	0x00213b83

002130a4 <scanCallback>:
  2130a4:	b570      	push	{r4, r5, r6, lr}
  2130a6:	b08a      	sub	sp, #40	@ 0x28
  2130a8:	4b1c      	ldr	r3, [pc, #112]	@ (21311c <scanCallback+0x78>)
  2130aa:	4605      	mov	r5, r0
  2130ac:	f10d 020b 	add.w	r2, sp, #11
  2130b0:	4608      	mov	r0, r1
  2130b2:	2109      	movs	r1, #9
  2130b4:	4798      	blx	r3
  2130b6:	4606      	mov	r6, r0
  2130b8:	2800      	cmp	r0, #0
  2130ba:	d02c      	beq.n	213116 <scanCallback+0x72>
  2130bc:	4818      	ldr	r0, [pc, #96]	@ (213120 <scanCallback+0x7c>)
  2130be:	4b19      	ldr	r3, [pc, #100]	@ (213124 <scanCallback+0x80>)
  2130c0:	f89d 400b 	ldrb.w	r4, [sp, #11]
  2130c4:	4798      	blx	r3
  2130c6:	4284      	cmp	r4, r0
  2130c8:	d125      	bne.n	213116 <scanCallback+0x72>
  2130ca:	f89d 200b 	ldrb.w	r2, [sp, #11]
  2130ce:	4814      	ldr	r0, [pc, #80]	@ (213120 <scanCallback+0x7c>)
  2130d0:	4b15      	ldr	r3, [pc, #84]	@ (213128 <scanCallback+0x84>)
  2130d2:	4631      	mov	r1, r6
  2130d4:	4798      	blx	r3
  2130d6:	4604      	mov	r4, r0
  2130d8:	b9e8      	cbnz	r0, 213116 <scanCallback+0x72>
  2130da:	4631      	mov	r1, r6
  2130dc:	f89d 200b 	ldrb.w	r2, [sp, #11]
  2130e0:	4b12      	ldr	r3, [pc, #72]	@ (21312c <scanCallback+0x88>)
  2130e2:	4e13      	ldr	r6, [pc, #76]	@ (213130 <scanCallback+0x8c>)
  2130e4:	a803      	add	r0, sp, #12
  2130e6:	4798      	blx	r3
  2130e8:	f89d 300b 	ldrb.w	r3, [sp, #11]
  2130ec:	4a11      	ldr	r2, [pc, #68]	@ (213134 <scanCallback+0x90>)
  2130ee:	3328      	adds	r3, #40	@ 0x28
  2130f0:	446b      	add	r3, sp
  2130f2:	4621      	mov	r1, r4
  2130f4:	f803 4c1c 	strb.w	r4, [r3, #-28]
  2130f8:	4620      	mov	r0, r4
  2130fa:	9500      	str	r5, [sp, #0]
  2130fc:	ab03      	add	r3, sp, #12
  2130fe:	47b0      	blx	r6
  213100:	79a9      	ldrb	r1, [r5, #6]
  213102:	2301      	movs	r3, #1
  213104:	2202      	movs	r2, #2
  213106:	4628      	mov	r0, r5
  213108:	4d0b      	ldr	r5, [pc, #44]	@ (213138 <scanCallback+0x94>)
  21310a:	47a8      	blx	r5
  21310c:	4a0b      	ldr	r2, [pc, #44]	@ (21313c <scanCallback+0x98>)
  21310e:	4b0c      	ldr	r3, [pc, #48]	@ (213140 <scanCallback+0x9c>)
  213110:	2101      	movs	r1, #1
  213112:	4620      	mov	r0, r4
  213114:	4798      	blx	r3
  213116:	b00a      	add	sp, #40	@ 0x28
  213118:	bd70      	pop	{r4, r5, r6, pc}
  21311a:	bf00      	nop
  21311c:	000fb0fd 	.word	0x000fb0fd
  213120:	00213bcd 	.word	0x00213bcd
  213124:	000566c1 	.word	0x000566c1
  213128:	000a3fdf 	.word	0x000a3fdf
  21312c:	0009d55b 	.word	0x0009d55b
  213130:	00033c81 	.word	0x00033c81
  213134:	00213bd9 	.word	0x00213bd9
  213138:	0006d6c5 	.word	0x0006d6c5
  21313c:	002130a5 	.word	0x002130a5
  213140:	000fb077 	.word	0x000fb077

00213144 <application_start>:
  213144:	b510      	push	{r4, lr}
  213146:	4b07      	ldr	r3, [pc, #28]	@ (213164 <application_start+0x20>)
  213148:	2004      	movs	r0, #4
  21314a:	4798      	blx	r3
  21314c:	2100      	movs	r1, #0
  21314e:	4a06      	ldr	r2, [pc, #24]	@ (213168 <application_start+0x24>)
  213150:	4b06      	ldr	r3, [pc, #24]	@ (21316c <application_start+0x28>)
  213152:	4608      	mov	r0, r1
  213154:	4798      	blx	r3
  213156:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  21315a:	4a05      	ldr	r2, [pc, #20]	@ (213170 <application_start+0x2c>)
  21315c:	4905      	ldr	r1, [pc, #20]	@ (213174 <application_start+0x30>)
  21315e:	4806      	ldr	r0, [pc, #24]	@ (213178 <application_start+0x34>)
  213160:	4b06      	ldr	r3, [pc, #24]	@ (21317c <application_start+0x38>)
  213162:	4718      	bx	r3
  213164:	00037a25 	.word	0x00037a25
  213168:	00213c03 	.word	0x00213c03
  21316c:	00033c81 	.word	0x00033c81
  213170:	002134a8 	.word	0x002134a8
  213174:	002134b8 	.word	0x002134b8
  213178:	00212f05 	.word	0x00212f05
  21317c:	00277899 	.word	0x00277899

00213180 <writeAttribute>:
  213180:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  213184:	f8dd a024 	ldr.w	sl, [sp, #36]	@ 0x24
  213188:	f8bd 7020 	ldrh.w	r7, [sp, #32]
  21318c:	460e      	mov	r6, r1
  21318e:	4691      	mov	r9, r2
  213190:	4698      	mov	r8, r3
  213192:	4605      	mov	r5, r0
  213194:	b308      	cbz	r0, 2131da <writeAttribute+0x5a>
  213196:	b301      	cbz	r1, 2131da <writeAttribute+0x5a>
  213198:	1df8      	adds	r0, r7, #7
  21319a:	4b11      	ldr	r3, [pc, #68]	@ (2131e0 <writeAttribute+0x60>)
  21319c:	b280      	uxth	r0, r0
  21319e:	4798      	blx	r3
  2131a0:	4604      	mov	r4, r0
  2131a2:	b1d0      	cbz	r0, 2131da <writeAttribute+0x5a>
  2131a4:	8006      	strh	r6, [r0, #0]
  2131a6:	f8a0 9002 	strh.w	r9, [r0, #2]
  2131aa:	8087      	strh	r7, [r0, #4]
  2131ac:	f880 8006 	strb.w	r8, [r0, #6]
  2131b0:	463a      	mov	r2, r7
  2131b2:	4651      	mov	r1, sl
  2131b4:	4b0b      	ldr	r3, [pc, #44]	@ (2131e4 <writeAttribute+0x64>)
  2131b6:	3007      	adds	r0, #7
  2131b8:	4798      	blx	r3
  2131ba:	4622      	mov	r2, r4
  2131bc:	4b0a      	ldr	r3, [pc, #40]	@ (2131e8 <writeAttribute+0x68>)
  2131be:	2102      	movs	r1, #2
  2131c0:	4628      	mov	r0, r5
  2131c2:	4798      	blx	r3
  2131c4:	2100      	movs	r1, #0
  2131c6:	4603      	mov	r3, r0
  2131c8:	4d08      	ldr	r5, [pc, #32]	@ (2131ec <writeAttribute+0x6c>)
  2131ca:	4a09      	ldr	r2, [pc, #36]	@ (2131f0 <writeAttribute+0x70>)
  2131cc:	4608      	mov	r0, r1
  2131ce:	47a8      	blx	r5
  2131d0:	4620      	mov	r0, r4
  2131d2:	4b08      	ldr	r3, [pc, #32]	@ (2131f4 <writeAttribute+0x74>)
  2131d4:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  2131d8:	4718      	bx	r3
  2131da:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  2131de:	bf00      	nop
  2131e0:	0006412d 	.word	0x0006412d
  2131e4:	0009d55b 	.word	0x0009d55b
  2131e8:	000fb487 	.word	0x000fb487
  2131ec:	00033c81 	.word	0x00033c81
  2131f0:	00213c1a 	.word	0x00213c1a
  2131f4:	00064131 	.word	0x00064131

002131f8 <uart_rx_callback>:
  2131f8:	b510      	push	{r4, lr}
  2131fa:	b08a      	sub	sp, #40	@ 0x28
  2131fc:	4b3c      	ldr	r3, [pc, #240]	@ (2132f0 <uart_rx_callback+0xf8>)
  2131fe:	f10d 000b 	add.w	r0, sp, #11
  213202:	4798      	blx	r3
  213204:	4b3b      	ldr	r3, [pc, #236]	@ (2132f4 <uart_rx_callback+0xfc>)
  213206:	4798      	blx	r3
  213208:	f89d 300b 	ldrb.w	r3, [sp, #11]
  21320c:	2b64      	cmp	r3, #100	@ 0x64
  21320e:	d04a      	beq.n	2132a6 <uart_rx_callback+0xae>
  213210:	d83e      	bhi.n	213290 <uart_rx_callback+0x98>
  213212:	2b3f      	cmp	r3, #63	@ 0x3f
  213214:	d009      	beq.n	21322a <uart_rx_callback+0x32>
  213216:	d835      	bhi.n	213284 <uart_rx_callback+0x8c>
  213218:	3b30      	subs	r3, #48	@ 0x30
  21321a:	b2db      	uxtb	r3, r3
  21321c:	2b01      	cmp	r3, #1
  21321e:	d947      	bls.n	2132b0 <uart_rx_callback+0xb8>
  213220:	2100      	movs	r1, #0
  213222:	4a35      	ldr	r2, [pc, #212]	@ (2132f8 <uart_rx_callback+0x100>)
  213224:	4b35      	ldr	r3, [pc, #212]	@ (2132fc <uart_rx_callback+0x104>)
  213226:	4608      	mov	r0, r1
  213228:	4798      	blx	r3
  21322a:	2100      	movs	r1, #0
  21322c:	4c33      	ldr	r4, [pc, #204]	@ (2132fc <uart_rx_callback+0x104>)
  21322e:	4a34      	ldr	r2, [pc, #208]	@ (213300 <uart_rx_callback+0x108>)
  213230:	4608      	mov	r0, r1
  213232:	47a0      	blx	r4
  213234:	2100      	movs	r1, #0
  213236:	4a33      	ldr	r2, [pc, #204]	@ (213304 <uart_rx_callback+0x10c>)
  213238:	233f      	movs	r3, #63	@ 0x3f
  21323a:	4608      	mov	r0, r1
  21323c:	47a0      	blx	r4
  21323e:	2100      	movs	r1, #0
  213240:	4a31      	ldr	r2, [pc, #196]	@ (213308 <uart_rx_callback+0x110>)
  213242:	2373      	movs	r3, #115	@ 0x73
  213244:	4608      	mov	r0, r1
  213246:	47a0      	blx	r4
  213248:	2100      	movs	r1, #0
  21324a:	4a30      	ldr	r2, [pc, #192]	@ (21330c <uart_rx_callback+0x114>)
  21324c:	2353      	movs	r3, #83	@ 0x53
  21324e:	4608      	mov	r0, r1
  213250:	47a0      	blx	r4
  213252:	2100      	movs	r1, #0
  213254:	4a2e      	ldr	r2, [pc, #184]	@ (213310 <uart_rx_callback+0x118>)
  213256:	2364      	movs	r3, #100	@ 0x64
  213258:	4608      	mov	r0, r1
  21325a:	47a0      	blx	r4
  21325c:	2100      	movs	r1, #0
  21325e:	4a2d      	ldr	r2, [pc, #180]	@ (213314 <uart_rx_callback+0x11c>)
  213260:	2330      	movs	r3, #48	@ 0x30
  213262:	4608      	mov	r0, r1
  213264:	47a0      	blx	r4
  213266:	2100      	movs	r1, #0
  213268:	4a2b      	ldr	r2, [pc, #172]	@ (213318 <uart_rx_callback+0x120>)
  21326a:	2331      	movs	r3, #49	@ 0x31
  21326c:	4608      	mov	r0, r1
  21326e:	47a0      	blx	r4
  213270:	2100      	movs	r1, #0
  213272:	4a2a      	ldr	r2, [pc, #168]	@ (21331c <uart_rx_callback+0x124>)
  213274:	2372      	movs	r3, #114	@ 0x72
  213276:	4608      	mov	r0, r1
  213278:	47a0      	blx	r4
  21327a:	2100      	movs	r1, #0
  21327c:	4a28      	ldr	r2, [pc, #160]	@ (213320 <uart_rx_callback+0x128>)
  21327e:	4608      	mov	r0, r1
  213280:	47a0      	blx	r4
  213282:	e00e      	b.n	2132a2 <uart_rx_callback+0xaa>
  213284:	2b53      	cmp	r3, #83	@ 0x53
  213286:	d1cb      	bne.n	213220 <uart_rx_callback+0x28>
  213288:	4a26      	ldr	r2, [pc, #152]	@ (213324 <uart_rx_callback+0x12c>)
  21328a:	2101      	movs	r1, #1
  21328c:	2000      	movs	r0, #0
  21328e:	e006      	b.n	21329e <uart_rx_callback+0xa6>
  213290:	2b72      	cmp	r3, #114	@ 0x72
  213292:	d01c      	beq.n	2132ce <uart_rx_callback+0xd6>
  213294:	2b73      	cmp	r3, #115	@ 0x73
  213296:	d1c3      	bne.n	213220 <uart_rx_callback+0x28>
  213298:	2101      	movs	r1, #1
  21329a:	4a22      	ldr	r2, [pc, #136]	@ (213324 <uart_rx_callback+0x12c>)
  21329c:	4608      	mov	r0, r1
  21329e:	4b22      	ldr	r3, [pc, #136]	@ (213328 <uart_rx_callback+0x130>)
  2132a0:	4798      	blx	r3
  2132a2:	b00a      	add	sp, #40	@ 0x28
  2132a4:	bd10      	pop	{r4, pc}
  2132a6:	4b21      	ldr	r3, [pc, #132]	@ (21332c <uart_rx_callback+0x134>)
  2132a8:	8818      	ldrh	r0, [r3, #0]
  2132aa:	4b21      	ldr	r3, [pc, #132]	@ (213330 <uart_rx_callback+0x138>)
  2132ac:	4798      	blx	r3
  2132ae:	e7f8      	b.n	2132a2 <uart_rx_callback+0xaa>
  2132b0:	f88d 300c 	strb.w	r3, [sp, #12]
  2132b4:	ab03      	add	r3, sp, #12
  2132b6:	9301      	str	r3, [sp, #4]
  2132b8:	491e      	ldr	r1, [pc, #120]	@ (213334 <uart_rx_callback+0x13c>)
  2132ba:	481c      	ldr	r0, [pc, #112]	@ (21332c <uart_rx_callback+0x134>)
  2132bc:	4c1e      	ldr	r4, [pc, #120]	@ (213338 <uart_rx_callback+0x140>)
  2132be:	2301      	movs	r3, #1
  2132c0:	9300      	str	r3, [sp, #0]
  2132c2:	2300      	movs	r3, #0
  2132c4:	8809      	ldrh	r1, [r1, #0]
  2132c6:	8800      	ldrh	r0, [r0, #0]
  2132c8:	461a      	mov	r2, r3
  2132ca:	47a0      	blx	r4
  2132cc:	e7e9      	b.n	2132a2 <uart_rx_callback+0xaa>
  2132ce:	4b1b      	ldr	r3, [pc, #108]	@ (21333c <uart_rx_callback+0x144>)
  2132d0:	221c      	movs	r2, #28
  2132d2:	2100      	movs	r1, #0
  2132d4:	a803      	add	r0, sp, #12
  2132d6:	4798      	blx	r3
  2132d8:	4b16      	ldr	r3, [pc, #88]	@ (213334 <uart_rx_callback+0x13c>)
  2132da:	881b      	ldrh	r3, [r3, #0]
  2132dc:	f8ad 300e 	strh.w	r3, [sp, #14]
  2132e0:	4b12      	ldr	r3, [pc, #72]	@ (21332c <uart_rx_callback+0x134>)
  2132e2:	aa03      	add	r2, sp, #12
  2132e4:	8818      	ldrh	r0, [r3, #0]
  2132e6:	4b16      	ldr	r3, [pc, #88]	@ (213340 <uart_rx_callback+0x148>)
  2132e8:	2102      	movs	r1, #2
  2132ea:	4798      	blx	r3
  2132ec:	e7d9      	b.n	2132a2 <uart_rx_callback+0xaa>
  2132ee:	bf00      	nop
  2132f0:	00039a1f 	.word	0x00039a1f
  2132f4:	00039a57 	.word	0x00039a57
  2132f8:	00213c34 	.word	0x00213c34
  2132fc:	00033c81 	.word	0x00033c81
  213300:	00213c4b 	.word	0x00213c4b
  213304:	00213c57 	.word	0x00213c57
  213308:	00213c71 	.word	0x00213c71
  21330c:	00213c86 	.word	0x00213c86
  213310:	00213c9a 	.word	0x00213c9a
  213314:	00213cab 	.word	0x00213cab
  213318:	00213cb9 	.word	0x00213cb9
  21331c:	00213cc6 	.word	0x00213cc6
  213320:	00213c17 	.word	0x00213c17
  213324:	002130a5 	.word	0x002130a5
  213328:	000fb077 	.word	0x000fb077
  21332c:	0021470c 	.word	0x0021470c
  213330:	000fb4b1 	.word	0x000fb4b1
  213334:	00214700 	.word	0x00214700
  213338:	00213181 	.word	0x00213181
  21333c:	000130b5 	.word	0x000130b5
  213340:	000fb479 	.word	0x000fb479

00213344 <get_bt_event_name>:
  213344:	2820      	cmp	r0, #32
  213346:	bf9a      	itte	ls
  213348:	4b02      	ldrls	r3, [pc, #8]	@ (213354 <get_bt_event_name+0x10>)
  21334a:	f853 0020 	ldrls.w	r0, [r3, r0, lsl #2]
  21334e:	4802      	ldrhi	r0, [pc, #8]	@ (213358 <get_bt_event_name+0x14>)
  213350:	4770      	bx	lr
  213352:	bf00      	nop
  213354:	00213530 	.word	0x00213530
  213358:	00213cda 	.word	0x00213cda

0021335c <get_bt_gatt_disconn_reason_name>:
  21335c:	2816      	cmp	r0, #22
  21335e:	4602      	mov	r2, r0
  213360:	d01b      	beq.n	21339a <get_bt_gatt_disconn_reason_name+0x3e>
  213362:	d80f      	bhi.n	213384 <get_bt_gatt_disconn_reason_name+0x28>
  213364:	2808      	cmp	r0, #8
  213366:	d01a      	beq.n	21339e <get_bt_gatt_disconn_reason_name+0x42>
  213368:	d806      	bhi.n	213378 <get_bt_gatt_disconn_reason_name+0x1c>
  21336a:	b1d0      	cbz	r0, 2133a2 <get_bt_gatt_disconn_reason_name+0x46>
  21336c:	4b10      	ldr	r3, [pc, #64]	@ (2133b0 <get_bt_gatt_disconn_reason_name+0x54>)
  21336e:	4811      	ldr	r0, [pc, #68]	@ (2133b4 <get_bt_gatt_disconn_reason_name+0x58>)
  213370:	2a01      	cmp	r2, #1
  213372:	bf18      	it	ne
  213374:	4618      	movne	r0, r3
  213376:	4770      	bx	lr
  213378:	4b0d      	ldr	r3, [pc, #52]	@ (2133b0 <get_bt_gatt_disconn_reason_name+0x54>)
  21337a:	480f      	ldr	r0, [pc, #60]	@ (2133b8 <get_bt_gatt_disconn_reason_name+0x5c>)
  21337c:	2a13      	cmp	r2, #19
  21337e:	bf18      	it	ne
  213380:	4618      	movne	r0, r3
  213382:	4770      	bx	lr
  213384:	283e      	cmp	r0, #62	@ 0x3e
  213386:	d00e      	beq.n	2133a6 <get_bt_gatt_disconn_reason_name+0x4a>
  213388:	f5b0 7f80 	cmp.w	r0, #256	@ 0x100
  21338c:	d00d      	beq.n	2133aa <get_bt_gatt_disconn_reason_name+0x4e>
  21338e:	4b08      	ldr	r3, [pc, #32]	@ (2133b0 <get_bt_gatt_disconn_reason_name+0x54>)
  213390:	480a      	ldr	r0, [pc, #40]	@ (2133bc <get_bt_gatt_disconn_reason_name+0x60>)
  213392:	2a22      	cmp	r2, #34	@ 0x22
  213394:	bf18      	it	ne
  213396:	4618      	movne	r0, r3
  213398:	4770      	bx	lr
  21339a:	4809      	ldr	r0, [pc, #36]	@ (2133c0 <get_bt_gatt_disconn_reason_name+0x64>)
  21339c:	4770      	bx	lr
  21339e:	4809      	ldr	r0, [pc, #36]	@ (2133c4 <get_bt_gatt_disconn_reason_name+0x68>)
  2133a0:	4770      	bx	lr
  2133a2:	4809      	ldr	r0, [pc, #36]	@ (2133c8 <get_bt_gatt_disconn_reason_name+0x6c>)
  2133a4:	4770      	bx	lr
  2133a6:	4809      	ldr	r0, [pc, #36]	@ (2133cc <get_bt_gatt_disconn_reason_name+0x70>)
  2133a8:	4770      	bx	lr
  2133aa:	4809      	ldr	r0, [pc, #36]	@ (2133d0 <get_bt_gatt_disconn_reason_name+0x74>)
  2133ac:	4770      	bx	lr
  2133ae:	bf00      	nop
  2133b0:	00213db6 	.word	0x00213db6
  2133b4:	00213d11 	.word	0x00213d11
  2133b8:	00213d39 	.word	0x00213d39
  2133bc:	00213d8f 	.word	0x00213d8f
  2133c0:	00213d57 	.word	0x00213d57
  2133c4:	00213d27 	.word	0x00213d27
  2133c8:	00213cff 	.word	0x00213cff
  2133cc:	00213d76 	.word	0x00213d76
  2133d0:	00213da5 	.word	0x00213da5

002133d4 <install_libs>:
  2133d4:	4770      	bx	lr

002133d6 <wiced_pre_init>:
  2133d6:	4770      	bx	lr

002133d8 <wiced_platform_default_lpo_init>:
  2133d8:	4a03      	ldr	r2, [pc, #12]	@ (2133e8 <wiced_platform_default_lpo_init+0x10>)
  2133da:	6813      	ldr	r3, [r2, #0]
  2133dc:	f023 0301 	bic.w	r3, r3, #1
  2133e0:	f043 0306 	orr.w	r3, r3, #6
  2133e4:	6013      	str	r3, [r2, #0]
  2133e6:	4770      	bx	lr
  2133e8:	0028067c 	.word	0x0028067c

002133ec <wiced_platform_init>:
  2133ec:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2133ee:	4b23      	ldr	r3, [pc, #140]	@ (21347c <wiced_platform_init+0x90>)
  2133f0:	4c23      	ldr	r4, [pc, #140]	@ (213480 <wiced_platform_init+0x94>)
  2133f2:	4e24      	ldr	r6, [pc, #144]	@ (213484 <wiced_platform_init+0x98>)
  2133f4:	4f24      	ldr	r7, [pc, #144]	@ (213488 <wiced_platform_init+0x9c>)
  2133f6:	4798      	blx	r3
  2133f8:	2500      	movs	r5, #0
  2133fa:	6833      	ldr	r3, [r6, #0]
  2133fc:	42ab      	cmp	r3, r5
  2133fe:	f104 0402 	add.w	r4, r4, #2
  213402:	d81b      	bhi.n	21343c <wiced_platform_init+0x50>
  213404:	4c21      	ldr	r4, [pc, #132]	@ (21348c <wiced_platform_init+0xa0>)
  213406:	4e22      	ldr	r6, [pc, #136]	@ (213490 <wiced_platform_init+0xa4>)
  213408:	4f22      	ldr	r7, [pc, #136]	@ (213494 <wiced_platform_init+0xa8>)
  21340a:	2500      	movs	r5, #0
  21340c:	6833      	ldr	r3, [r6, #0]
  21340e:	42ab      	cmp	r3, r5
  213410:	f104 040c 	add.w	r4, r4, #12
  213414:	d819      	bhi.n	21344a <wiced_platform_init+0x5e>
  213416:	4c20      	ldr	r4, [pc, #128]	@ (213498 <wiced_platform_init+0xac>)
  213418:	4e20      	ldr	r6, [pc, #128]	@ (21349c <wiced_platform_init+0xb0>)
  21341a:	4f1e      	ldr	r7, [pc, #120]	@ (213494 <wiced_platform_init+0xa8>)
  21341c:	2500      	movs	r5, #0
  21341e:	6833      	ldr	r3, [r6, #0]
  213420:	42ab      	cmp	r3, r5
  213422:	f104 0410 	add.w	r4, r4, #16
  213426:	d818      	bhi.n	21345a <wiced_platform_init+0x6e>
  213428:	4c1d      	ldr	r4, [pc, #116]	@ (2134a0 <wiced_platform_init+0xb4>)
  21342a:	4e1e      	ldr	r6, [pc, #120]	@ (2134a4 <wiced_platform_init+0xb8>)
  21342c:	4f19      	ldr	r7, [pc, #100]	@ (213494 <wiced_platform_init+0xa8>)
  21342e:	2500      	movs	r5, #0
  213430:	6833      	ldr	r3, [r6, #0]
  213432:	42ab      	cmp	r3, r5
  213434:	f104 040c 	add.w	r4, r4, #12
  213438:	d817      	bhi.n	21346a <wiced_platform_init+0x7e>
  21343a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  21343c:	f814 1c01 	ldrb.w	r1, [r4, #-1]
  213440:	f814 0c02 	ldrb.w	r0, [r4, #-2]
  213444:	47b8      	blx	r7
  213446:	3501      	adds	r5, #1
  213448:	e7d7      	b.n	2133fa <wiced_platform_init+0xe>
  21344a:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  21344e:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  213452:	7818      	ldrb	r0, [r3, #0]
  213454:	47b8      	blx	r7
  213456:	3501      	adds	r5, #1
  213458:	e7d8      	b.n	21340c <wiced_platform_init+0x20>
  21345a:	f854 3c10 	ldr.w	r3, [r4, #-16]
  21345e:	e954 1203 	ldrd	r1, r2, [r4, #-12]
  213462:	7818      	ldrb	r0, [r3, #0]
  213464:	47b8      	blx	r7
  213466:	3501      	adds	r5, #1
  213468:	e7d9      	b.n	21341e <wiced_platform_init+0x32>
  21346a:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  21346e:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  213472:	7818      	ldrb	r0, [r3, #0]
  213474:	47b8      	blx	r7
  213476:	3501      	adds	r5, #1
  213478:	e7da      	b.n	213430 <wiced_platform_init+0x44>
  21347a:	bf00      	nop
  21347c:	00054c95 	.word	0x00054c95
  213480:	00213a04 	.word	0x00213a04
  213484:	00213a00 	.word	0x00213a00
  213488:	00054bc3 	.word	0x00054bc3
  21348c:	002139f4 	.word	0x002139f4
  213490:	002139f0 	.word	0x002139f0
  213494:	000549b1 	.word	0x000549b1
  213498:	002139e0 	.word	0x002139e0
  21349c:	002139dc 	.word	0x002139dc
  2134a0:	002139dc 	.word	0x002139dc
  2134a4:	002139d8 	.word	0x002139d8

Disassembly of section .setup:

00214710 <spar_crt_setup>:
  214710:	4911      	ldr	r1, [pc, #68]	@ (214758 <spar_crt_setup+0x48>)
  214712:	4b12      	ldr	r3, [pc, #72]	@ (21475c <spar_crt_setup+0x4c>)
  214714:	428b      	cmp	r3, r1
  214716:	b510      	push	{r4, lr}
  214718:	d003      	beq.n	214722 <spar_crt_setup+0x12>
  21471a:	4618      	mov	r0, r3
  21471c:	4a10      	ldr	r2, [pc, #64]	@ (214760 <spar_crt_setup+0x50>)
  21471e:	4b11      	ldr	r3, [pc, #68]	@ (214764 <spar_crt_setup+0x54>)
  214720:	4798      	blx	r3
  214722:	4a11      	ldr	r2, [pc, #68]	@ (214768 <spar_crt_setup+0x58>)
  214724:	4b11      	ldr	r3, [pc, #68]	@ (21476c <spar_crt_setup+0x5c>)
  214726:	4812      	ldr	r0, [pc, #72]	@ (214770 <spar_crt_setup+0x60>)
  214728:	2100      	movs	r1, #0
  21472a:	4798      	blx	r3
  21472c:	4b11      	ldr	r3, [pc, #68]	@ (214774 <spar_crt_setup+0x64>)
  21472e:	4a12      	ldr	r2, [pc, #72]	@ (214778 <spar_crt_setup+0x68>)
  214730:	f023 030f 	bic.w	r3, r3, #15
  214734:	6013      	str	r3, [r2, #0]
  214736:	4b11      	ldr	r3, [pc, #68]	@ (21477c <spar_crt_setup+0x6c>)
  214738:	4798      	blx	r3
  21473a:	b910      	cbnz	r0, 214742 <spar_crt_setup+0x32>
  21473c:	4b10      	ldr	r3, [pc, #64]	@ (214780 <spar_crt_setup+0x70>)
  21473e:	4a11      	ldr	r2, [pc, #68]	@ (214784 <spar_crt_setup+0x74>)
  214740:	601a      	str	r2, [r3, #0]
  214742:	4b11      	ldr	r3, [pc, #68]	@ (214788 <spar_crt_setup+0x78>)
  214744:	4798      	blx	r3
  214746:	4b11      	ldr	r3, [pc, #68]	@ (21478c <spar_crt_setup+0x7c>)
  214748:	4798      	blx	r3
  21474a:	4b11      	ldr	r3, [pc, #68]	@ (214790 <spar_crt_setup+0x80>)
  21474c:	4a11      	ldr	r2, [pc, #68]	@ (214794 <spar_crt_setup+0x84>)
  21474e:	601a      	str	r2, [r3, #0]
  214750:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  214754:	4b10      	ldr	r3, [pc, #64]	@ (214798 <spar_crt_setup+0x88>)
  214756:	4718      	bx	r3
  214758:	00214700 	.word	0x00214700
  21475c:	00214700 	.word	0x00214700
  214760:	0000000a 	.word	0x0000000a
  214764:	000130a5 	.word	0x000130a5
  214768:	00000004 	.word	0x00000004
  21476c:	000130b5 	.word	0x000130b5
  214770:	0021470c 	.word	0x0021470c
  214774:	00214730 	.word	0x00214730
  214778:	00200c6c 	.word	0x00200c6c
  21477c:	000fc1e1 	.word	0x000fc1e1
  214780:	00280684 	.word	0x00280684
  214784:	002837c0 	.word	0x002837c0
  214788:	002133d5 	.word	0x002133d5
  21478c:	002133d7 	.word	0x002133d7
  214790:	002024f4 	.word	0x002024f4
  214794:	00212eed 	.word	0x00212eed
  214798:	002133d9 	.word	0x002133d9
