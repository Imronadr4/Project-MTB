
C:/Users/andriansyah/Documents/Lev3/Type2/ch06_ex04_connect_notify/build/CYBT-423054-EVAL/Debug/app.elf:     file format elf32-littlearm


Disassembly of section .text:

00212eec <application_start_internal>:
  212eec:	b510      	push	{r4, lr}
  212eee:	4b03      	ldr	r3, [pc, #12]	@ (212efc <application_start_internal+0x10>)
  212ef0:	4798      	blx	r3
  212ef2:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  212ef6:	4b02      	ldr	r3, [pc, #8]	@ (212f00 <application_start_internal+0x14>)
  212ef8:	4718      	bx	r3
  212efa:	bf00      	nop
  212efc:	0021344d 	.word	0x0021344d
  212f00:	0021317d 	.word	0x0021317d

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
  212f94:	002133a5 	.word	0x002133a5
  212f98:	00033c81 	.word	0x00033c81
  212f9c:	00213adc 	.word	0x00213adc
  212fa0:	0006d13d 	.word	0x0006d13d
  212fa4:	00213b02 	.word	0x00213b02
  212fa8:	00213231 	.word	0x00213231
  212fac:	00039a41 	.word	0x00039a41
  212fb0:	00039a67 	.word	0x00039a67
  212fb4:	000399fd 	.word	0x000399fd
  212fb8:	00213b29 	.word	0x00213b29
  212fbc:	00213b4b 	.word	0x00213b4b
  212fc0:	00212fd5 	.word	0x00212fd5
  212fc4:	0006d6a9 	.word	0x0006d6a9
  212fc8:	00213b6d 	.word	0x00213b6d
  212fcc:	00213b81 	.word	0x00213b81
  212fd0:	00213b97 	.word	0x00213b97

00212fd4 <app_bt_gatt_callback>:
  212fd4:	e92d 47f3 	stmdb	sp!, {r0, r1, r4, r5, r6, r7, r8, r9, sl, lr}
  212fd8:	4e32      	ldr	r6, [pc, #200]	@ (2130a4 <app_bt_gatt_callback+0xd0>)
  212fda:	460c      	mov	r4, r1
  212fdc:	4605      	mov	r5, r0
  212fde:	b140      	cbz	r0, 212ff2 <app_bt_gatt_callback+0x1e>
  212fe0:	2801      	cmp	r0, #1
  212fe2:	d02d      	beq.n	213040 <app_bt_gatt_callback+0x6c>
  212fe4:	2100      	movs	r1, #0
  212fe6:	9000      	str	r0, [sp, #0]
  212fe8:	4603      	mov	r3, r0
  212fea:	4a2f      	ldr	r2, [pc, #188]	@ (2130a8 <app_bt_gatt_callback+0xd4>)
  212fec:	4608      	mov	r0, r1
  212fee:	47b0      	blx	r6
  212ff0:	e017      	b.n	213022 <app_bt_gatt_callback+0x4e>
  212ff2:	688f      	ldr	r7, [r1, #8]
  212ff4:	f8d1 9000 	ldr.w	r9, [r1]
  212ff8:	f8b1 a006 	ldrh.w	sl, [r1, #6]
  212ffc:	f8df 80c4 	ldr.w	r8, [pc, #196]	@ 2130c4 <app_bt_gatt_callback+0xf0>
  213000:	b18f      	cbz	r7, 213026 <app_bt_gatt_callback+0x52>
  213002:	4a2a      	ldr	r2, [pc, #168]	@ (2130ac <app_bt_gatt_callback+0xd8>)
  213004:	f8cd a000 	str.w	sl, [sp]
  213008:	464b      	mov	r3, r9
  21300a:	4601      	mov	r1, r0
  21300c:	47b0      	blx	r6
  21300e:	88e3      	ldrh	r3, [r4, #6]
  213010:	f8a8 3000 	strh.w	r3, [r8]
  213014:	9500      	str	r5, [sp, #0]
  213016:	7921      	ldrb	r1, [r4, #4]
  213018:	6820      	ldr	r0, [r4, #0]
  21301a:	4c25      	ldr	r4, [pc, #148]	@ (2130b0 <app_bt_gatt_callback+0xdc>)
  21301c:	462b      	mov	r3, r5
  21301e:	2202      	movs	r2, #2
  213020:	47a0      	blx	r4
  213022:	2000      	movs	r0, #0
  213024:	e03b      	b.n	21309e <app_bt_gatt_callback+0xca>
  213026:	8988      	ldrh	r0, [r1, #12]
  213028:	4b22      	ldr	r3, [pc, #136]	@ (2130b4 <app_bt_gatt_callback+0xe0>)
  21302a:	4798      	blx	r3
  21302c:	4a22      	ldr	r2, [pc, #136]	@ (2130b8 <app_bt_gatt_callback+0xe4>)
  21302e:	e9cd a000 	strd	sl, r0, [sp]
  213032:	464b      	mov	r3, r9
  213034:	4639      	mov	r1, r7
  213036:	4638      	mov	r0, r7
  213038:	47b0      	blx	r6
  21303a:	f8a8 7000 	strh.w	r7, [r8]
  21303e:	e7f0      	b.n	213022 <app_bt_gatt_callback+0x4e>
  213040:	78cb      	ldrb	r3, [r1, #3]
  213042:	b123      	cbz	r3, 21304e <app_bt_gatt_callback+0x7a>
  213044:	f103 0273 	add.w	r2, r3, #115	@ 0x73
  213048:	b2d2      	uxtb	r2, r2
  21304a:	2a01      	cmp	r2, #1
  21304c:	d822      	bhi.n	213094 <app_bt_gatt_callback+0xc0>
  21304e:	2100      	movs	r1, #0
  213050:	4a1a      	ldr	r2, [pc, #104]	@ (2130bc <app_bt_gatt_callback+0xe8>)
  213052:	4608      	mov	r0, r1
  213054:	47b0      	blx	r6
  213056:	78a3      	ldrb	r3, [r4, #2]
  213058:	2b02      	cmp	r3, #2
  21305a:	d10f      	bne.n	21307c <app_bt_gatt_callback+0xa8>
  21305c:	4b18      	ldr	r3, [pc, #96]	@ (2130c0 <app_bt_gatt_callback+0xec>)
  21305e:	88a2      	ldrh	r2, [r4, #4]
  213060:	881b      	ldrh	r3, [r3, #0]
  213062:	429a      	cmp	r2, r3
  213064:	d1dd      	bne.n	213022 <app_bt_gatt_callback+0x4e>
  213066:	4d17      	ldr	r5, [pc, #92]	@ (2130c4 <app_bt_gatt_callback+0xf0>)
  213068:	68e1      	ldr	r1, [r4, #12]
  21306a:	4b17      	ldr	r3, [pc, #92]	@ (2130c8 <app_bt_gatt_callback+0xf4>)
  21306c:	2201      	movs	r2, #1
  21306e:	1ca8      	adds	r0, r5, #2
  213070:	4798      	blx	r3
  213072:	2100      	movs	r1, #0
  213074:	886b      	ldrh	r3, [r5, #2]
  213076:	4a15      	ldr	r2, [pc, #84]	@ (2130cc <app_bt_gatt_callback+0xf8>)
  213078:	4608      	mov	r0, r1
  21307a:	47b0      	blx	r6
  21307c:	78a3      	ldrb	r3, [r4, #2]
  21307e:	2b06      	cmp	r3, #6
  213080:	d1cf      	bne.n	213022 <app_bt_gatt_callback+0x4e>
  213082:	2100      	movs	r1, #0
  213084:	4a12      	ldr	r2, [pc, #72]	@ (2130d0 <app_bt_gatt_callback+0xfc>)
  213086:	4608      	mov	r0, r1
  213088:	47b0      	blx	r6
  21308a:	88e1      	ldrh	r1, [r4, #6]
  21308c:	68e0      	ldr	r0, [r4, #12]
  21308e:	4b11      	ldr	r3, [pc, #68]	@ (2130d4 <app_bt_gatt_callback+0x100>)
  213090:	4798      	blx	r3
  213092:	e7c6      	b.n	213022 <app_bt_gatt_callback+0x4e>
  213094:	2100      	movs	r1, #0
  213096:	4a10      	ldr	r2, [pc, #64]	@ (2130d8 <app_bt_gatt_callback+0x104>)
  213098:	4608      	mov	r0, r1
  21309a:	47b0      	blx	r6
  21309c:	2085      	movs	r0, #133	@ 0x85
  21309e:	b002      	add	sp, #8
  2130a0:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  2130a4:	00033c81 	.word	0x00033c81
  2130a8:	00213c90 	.word	0x00213c90
  2130ac:	00213bac 	.word	0x00213bac
  2130b0:	0006d1c5 	.word	0x0006d1c5
  2130b4:	002133bd 	.word	0x002133bd
  2130b8:	00213bd8 	.word	0x00213bd8
  2130bc:	00213c18 	.word	0x00213c18
  2130c0:	00214820 	.word	0x00214820
  2130c4:	0021482c 	.word	0x0021482c
  2130c8:	0009d55b 	.word	0x0009d55b
  2130cc:	00213c40 	.word	0x00213c40
  2130d0:	00213c53 	.word	0x00213c53
  2130d4:	00037a87 	.word	0x00037a87
  2130d8:	00213c68 	.word	0x00213c68

002130dc <scanCallback>:
  2130dc:	b570      	push	{r4, r5, r6, lr}
  2130de:	b08a      	sub	sp, #40	@ 0x28
  2130e0:	4b1c      	ldr	r3, [pc, #112]	@ (213154 <scanCallback+0x78>)
  2130e2:	4605      	mov	r5, r0
  2130e4:	f10d 020b 	add.w	r2, sp, #11
  2130e8:	4608      	mov	r0, r1
  2130ea:	2109      	movs	r1, #9
  2130ec:	4798      	blx	r3
  2130ee:	4606      	mov	r6, r0
  2130f0:	2800      	cmp	r0, #0
  2130f2:	d02c      	beq.n	21314e <scanCallback+0x72>
  2130f4:	4818      	ldr	r0, [pc, #96]	@ (213158 <scanCallback+0x7c>)
  2130f6:	4b19      	ldr	r3, [pc, #100]	@ (21315c <scanCallback+0x80>)
  2130f8:	f89d 400b 	ldrb.w	r4, [sp, #11]
  2130fc:	4798      	blx	r3
  2130fe:	4284      	cmp	r4, r0
  213100:	d125      	bne.n	21314e <scanCallback+0x72>
  213102:	f89d 200b 	ldrb.w	r2, [sp, #11]
  213106:	4814      	ldr	r0, [pc, #80]	@ (213158 <scanCallback+0x7c>)
  213108:	4b15      	ldr	r3, [pc, #84]	@ (213160 <scanCallback+0x84>)
  21310a:	4631      	mov	r1, r6
  21310c:	4798      	blx	r3
  21310e:	4604      	mov	r4, r0
  213110:	b9e8      	cbnz	r0, 21314e <scanCallback+0x72>
  213112:	4631      	mov	r1, r6
  213114:	f89d 200b 	ldrb.w	r2, [sp, #11]
  213118:	4b12      	ldr	r3, [pc, #72]	@ (213164 <scanCallback+0x88>)
  21311a:	4e13      	ldr	r6, [pc, #76]	@ (213168 <scanCallback+0x8c>)
  21311c:	a803      	add	r0, sp, #12
  21311e:	4798      	blx	r3
  213120:	f89d 300b 	ldrb.w	r3, [sp, #11]
  213124:	4a11      	ldr	r2, [pc, #68]	@ (21316c <scanCallback+0x90>)
  213126:	3328      	adds	r3, #40	@ 0x28
  213128:	446b      	add	r3, sp
  21312a:	4621      	mov	r1, r4
  21312c:	f803 4c1c 	strb.w	r4, [r3, #-28]
  213130:	4620      	mov	r0, r4
  213132:	9500      	str	r5, [sp, #0]
  213134:	ab03      	add	r3, sp, #12
  213136:	47b0      	blx	r6
  213138:	79a9      	ldrb	r1, [r5, #6]
  21313a:	2301      	movs	r3, #1
  21313c:	2202      	movs	r2, #2
  21313e:	4628      	mov	r0, r5
  213140:	4d0b      	ldr	r5, [pc, #44]	@ (213170 <scanCallback+0x94>)
  213142:	47a8      	blx	r5
  213144:	4a0b      	ldr	r2, [pc, #44]	@ (213174 <scanCallback+0x98>)
  213146:	4b0c      	ldr	r3, [pc, #48]	@ (213178 <scanCallback+0x9c>)
  213148:	2101      	movs	r1, #1
  21314a:	4620      	mov	r0, r4
  21314c:	4798      	blx	r3
  21314e:	b00a      	add	sp, #40	@ 0x28
  213150:	bd70      	pop	{r4, r5, r6, pc}
  213152:	bf00      	nop
  213154:	000fb0fd 	.word	0x000fb0fd
  213158:	00213cb2 	.word	0x00213cb2
  21315c:	000566c1 	.word	0x000566c1
  213160:	000a3fdf 	.word	0x000a3fdf
  213164:	0009d55b 	.word	0x0009d55b
  213168:	00033c81 	.word	0x00033c81
  21316c:	00213cbe 	.word	0x00213cbe
  213170:	0006d6c5 	.word	0x0006d6c5
  213174:	002130dd 	.word	0x002130dd
  213178:	000fb077 	.word	0x000fb077

0021317c <application_start>:
  21317c:	b510      	push	{r4, lr}
  21317e:	4b07      	ldr	r3, [pc, #28]	@ (21319c <application_start+0x20>)
  213180:	2004      	movs	r0, #4
  213182:	4798      	blx	r3
  213184:	2100      	movs	r1, #0
  213186:	4a06      	ldr	r2, [pc, #24]	@ (2131a0 <application_start+0x24>)
  213188:	4b06      	ldr	r3, [pc, #24]	@ (2131a4 <application_start+0x28>)
  21318a:	4608      	mov	r0, r1
  21318c:	4798      	blx	r3
  21318e:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  213192:	4a05      	ldr	r2, [pc, #20]	@ (2131a8 <application_start+0x2c>)
  213194:	4905      	ldr	r1, [pc, #20]	@ (2131ac <application_start+0x30>)
  213196:	4806      	ldr	r0, [pc, #24]	@ (2131b0 <application_start+0x34>)
  213198:	4b06      	ldr	r3, [pc, #24]	@ (2131b4 <application_start+0x38>)
  21319a:	4718      	bx	r3
  21319c:	00037a25 	.word	0x00037a25
  2131a0:	00213ce8 	.word	0x00213ce8
  2131a4:	00033c81 	.word	0x00033c81
  2131a8:	00213578 	.word	0x00213578
  2131ac:	00213588 	.word	0x00213588
  2131b0:	00212f05 	.word	0x00212f05
  2131b4:	00277899 	.word	0x00277899

002131b8 <writeAttribute>:
  2131b8:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  2131bc:	f8dd a024 	ldr.w	sl, [sp, #36]	@ 0x24
  2131c0:	f8bd 7020 	ldrh.w	r7, [sp, #32]
  2131c4:	460e      	mov	r6, r1
  2131c6:	4691      	mov	r9, r2
  2131c8:	4698      	mov	r8, r3
  2131ca:	4605      	mov	r5, r0
  2131cc:	b308      	cbz	r0, 213212 <writeAttribute+0x5a>
  2131ce:	b301      	cbz	r1, 213212 <writeAttribute+0x5a>
  2131d0:	1df8      	adds	r0, r7, #7
  2131d2:	4b11      	ldr	r3, [pc, #68]	@ (213218 <writeAttribute+0x60>)
  2131d4:	b280      	uxth	r0, r0
  2131d6:	4798      	blx	r3
  2131d8:	4604      	mov	r4, r0
  2131da:	b1d0      	cbz	r0, 213212 <writeAttribute+0x5a>
  2131dc:	8006      	strh	r6, [r0, #0]
  2131de:	f8a0 9002 	strh.w	r9, [r0, #2]
  2131e2:	8087      	strh	r7, [r0, #4]
  2131e4:	f880 8006 	strb.w	r8, [r0, #6]
  2131e8:	463a      	mov	r2, r7
  2131ea:	4651      	mov	r1, sl
  2131ec:	4b0b      	ldr	r3, [pc, #44]	@ (21321c <writeAttribute+0x64>)
  2131ee:	3007      	adds	r0, #7
  2131f0:	4798      	blx	r3
  2131f2:	4622      	mov	r2, r4
  2131f4:	4b0a      	ldr	r3, [pc, #40]	@ (213220 <writeAttribute+0x68>)
  2131f6:	2102      	movs	r1, #2
  2131f8:	4628      	mov	r0, r5
  2131fa:	4798      	blx	r3
  2131fc:	2100      	movs	r1, #0
  2131fe:	4603      	mov	r3, r0
  213200:	4d08      	ldr	r5, [pc, #32]	@ (213224 <writeAttribute+0x6c>)
  213202:	4a09      	ldr	r2, [pc, #36]	@ (213228 <writeAttribute+0x70>)
  213204:	4608      	mov	r0, r1
  213206:	47a8      	blx	r5
  213208:	4620      	mov	r0, r4
  21320a:	4b08      	ldr	r3, [pc, #32]	@ (21322c <writeAttribute+0x74>)
  21320c:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  213210:	4718      	bx	r3
  213212:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  213216:	bf00      	nop
  213218:	0006412d 	.word	0x0006412d
  21321c:	0009d55b 	.word	0x0009d55b
  213220:	000fb487 	.word	0x000fb487
  213224:	00033c81 	.word	0x00033c81
  213228:	00213cff 	.word	0x00213cff
  21322c:	00064131 	.word	0x00064131

00213230 <uart_rx_callback>:
  213230:	b51f      	push	{r0, r1, r2, r3, r4, lr}
  213232:	4b45      	ldr	r3, [pc, #276]	@ (213348 <uart_rx_callback+0x118>)
  213234:	f10d 000f 	add.w	r0, sp, #15
  213238:	4798      	blx	r3
  21323a:	4b44      	ldr	r3, [pc, #272]	@ (21334c <uart_rx_callback+0x11c>)
  21323c:	4798      	blx	r3
  21323e:	f89d 300f 	ldrb.w	r3, [sp, #15]
  213242:	2b64      	cmp	r3, #100	@ 0x64
  213244:	d061      	beq.n	21330a <uart_rx_callback+0xda>
  213246:	d84b      	bhi.n	2132e0 <uart_rx_callback+0xb0>
  213248:	2b4e      	cmp	r3, #78	@ 0x4e
  21324a:	d07a      	beq.n	213342 <uart_rx_callback+0x112>
  21324c:	d842      	bhi.n	2132d4 <uart_rx_callback+0xa4>
  21324e:	2b31      	cmp	r3, #49	@ 0x31
  213250:	d807      	bhi.n	213262 <uart_rx_callback+0x32>
  213252:	2b2f      	cmp	r3, #47	@ 0x2f
  213254:	d85e      	bhi.n	213314 <uart_rx_callback+0xe4>
  213256:	2100      	movs	r1, #0
  213258:	4a3d      	ldr	r2, [pc, #244]	@ (213350 <uart_rx_callback+0x120>)
  21325a:	4b3e      	ldr	r3, [pc, #248]	@ (213354 <uart_rx_callback+0x124>)
  21325c:	4608      	mov	r0, r1
  21325e:	4798      	blx	r3
  213260:	e001      	b.n	213266 <uart_rx_callback+0x36>
  213262:	2b3f      	cmp	r3, #63	@ 0x3f
  213264:	d1f7      	bne.n	213256 <uart_rx_callback+0x26>
  213266:	2100      	movs	r1, #0
  213268:	4c3a      	ldr	r4, [pc, #232]	@ (213354 <uart_rx_callback+0x124>)
  21326a:	4a3b      	ldr	r2, [pc, #236]	@ (213358 <uart_rx_callback+0x128>)
  21326c:	4608      	mov	r0, r1
  21326e:	47a0      	blx	r4
  213270:	2100      	movs	r1, #0
  213272:	4a3a      	ldr	r2, [pc, #232]	@ (21335c <uart_rx_callback+0x12c>)
  213274:	233f      	movs	r3, #63	@ 0x3f
  213276:	4608      	mov	r0, r1
  213278:	47a0      	blx	r4
  21327a:	2100      	movs	r1, #0
  21327c:	4a38      	ldr	r2, [pc, #224]	@ (213360 <uart_rx_callback+0x130>)
  21327e:	2373      	movs	r3, #115	@ 0x73
  213280:	4608      	mov	r0, r1
  213282:	47a0      	blx	r4
  213284:	2100      	movs	r1, #0
  213286:	4a37      	ldr	r2, [pc, #220]	@ (213364 <uart_rx_callback+0x134>)
  213288:	2353      	movs	r3, #83	@ 0x53
  21328a:	4608      	mov	r0, r1
  21328c:	47a0      	blx	r4
  21328e:	2100      	movs	r1, #0
  213290:	4a35      	ldr	r2, [pc, #212]	@ (213368 <uart_rx_callback+0x138>)
  213292:	2364      	movs	r3, #100	@ 0x64
  213294:	4608      	mov	r0, r1
  213296:	47a0      	blx	r4
  213298:	2100      	movs	r1, #0
  21329a:	4a34      	ldr	r2, [pc, #208]	@ (21336c <uart_rx_callback+0x13c>)
  21329c:	2330      	movs	r3, #48	@ 0x30
  21329e:	4608      	mov	r0, r1
  2132a0:	47a0      	blx	r4
  2132a2:	2100      	movs	r1, #0
  2132a4:	4a32      	ldr	r2, [pc, #200]	@ (213370 <uart_rx_callback+0x140>)
  2132a6:	2331      	movs	r3, #49	@ 0x31
  2132a8:	4608      	mov	r0, r1
  2132aa:	47a0      	blx	r4
  2132ac:	2100      	movs	r1, #0
  2132ae:	4a31      	ldr	r2, [pc, #196]	@ (213374 <uart_rx_callback+0x144>)
  2132b0:	2372      	movs	r3, #114	@ 0x72
  2132b2:	4608      	mov	r0, r1
  2132b4:	47a0      	blx	r4
  2132b6:	2100      	movs	r1, #0
  2132b8:	4a2f      	ldr	r2, [pc, #188]	@ (213378 <uart_rx_callback+0x148>)
  2132ba:	236e      	movs	r3, #110	@ 0x6e
  2132bc:	4608      	mov	r0, r1
  2132be:	47a0      	blx	r4
  2132c0:	2100      	movs	r1, #0
  2132c2:	4a2e      	ldr	r2, [pc, #184]	@ (21337c <uart_rx_callback+0x14c>)
  2132c4:	234e      	movs	r3, #78	@ 0x4e
  2132c6:	4608      	mov	r0, r1
  2132c8:	47a0      	blx	r4
  2132ca:	2100      	movs	r1, #0
  2132cc:	4a2c      	ldr	r2, [pc, #176]	@ (213380 <uart_rx_callback+0x150>)
  2132ce:	4608      	mov	r0, r1
  2132d0:	47a0      	blx	r4
  2132d2:	e018      	b.n	213306 <uart_rx_callback+0xd6>
  2132d4:	2b53      	cmp	r3, #83	@ 0x53
  2132d6:	d1be      	bne.n	213256 <uart_rx_callback+0x26>
  2132d8:	4a2a      	ldr	r2, [pc, #168]	@ (213384 <uart_rx_callback+0x154>)
  2132da:	2101      	movs	r1, #1
  2132dc:	2000      	movs	r0, #0
  2132de:	e010      	b.n	213302 <uart_rx_callback+0xd2>
  2132e0:	2b72      	cmp	r3, #114	@ 0x72
  2132e2:	d027      	beq.n	213334 <uart_rx_callback+0x104>
  2132e4:	2b73      	cmp	r3, #115	@ 0x73
  2132e6:	d009      	beq.n	2132fc <uart_rx_callback+0xcc>
  2132e8:	2b6e      	cmp	r3, #110	@ 0x6e
  2132ea:	d1b4      	bne.n	213256 <uart_rx_callback+0x26>
  2132ec:	2201      	movs	r2, #1
  2132ee:	4b26      	ldr	r3, [pc, #152]	@ (213388 <uart_rx_callback+0x158>)
  2132f0:	8859      	ldrh	r1, [r3, #2]
  2132f2:	4b26      	ldr	r3, [pc, #152]	@ (21338c <uart_rx_callback+0x15c>)
  2132f4:	8818      	ldrh	r0, [r3, #0]
  2132f6:	4b26      	ldr	r3, [pc, #152]	@ (213390 <uart_rx_callback+0x160>)
  2132f8:	4798      	blx	r3
  2132fa:	e004      	b.n	213306 <uart_rx_callback+0xd6>
  2132fc:	2101      	movs	r1, #1
  2132fe:	4a21      	ldr	r2, [pc, #132]	@ (213384 <uart_rx_callback+0x154>)
  213300:	4608      	mov	r0, r1
  213302:	4b24      	ldr	r3, [pc, #144]	@ (213394 <uart_rx_callback+0x164>)
  213304:	4798      	blx	r3
  213306:	b004      	add	sp, #16
  213308:	bd10      	pop	{r4, pc}
  21330a:	4b20      	ldr	r3, [pc, #128]	@ (21338c <uart_rx_callback+0x15c>)
  21330c:	8818      	ldrh	r0, [r3, #0]
  21330e:	4b22      	ldr	r3, [pc, #136]	@ (213398 <uart_rx_callback+0x168>)
  213310:	4798      	blx	r3
  213312:	e7f8      	b.n	213306 <uart_rx_callback+0xd6>
  213314:	3b30      	subs	r3, #48	@ 0x30
  213316:	f88d 300c 	strb.w	r3, [sp, #12]
  21331a:	ab03      	add	r3, sp, #12
  21331c:	9301      	str	r3, [sp, #4]
  21331e:	491a      	ldr	r1, [pc, #104]	@ (213388 <uart_rx_callback+0x158>)
  213320:	481a      	ldr	r0, [pc, #104]	@ (21338c <uart_rx_callback+0x15c>)
  213322:	4c1e      	ldr	r4, [pc, #120]	@ (21339c <uart_rx_callback+0x16c>)
  213324:	2301      	movs	r3, #1
  213326:	9300      	str	r3, [sp, #0]
  213328:	2300      	movs	r3, #0
  21332a:	8809      	ldrh	r1, [r1, #0]
  21332c:	8800      	ldrh	r0, [r0, #0]
  21332e:	461a      	mov	r2, r3
  213330:	47a0      	blx	r4
  213332:	e7e8      	b.n	213306 <uart_rx_callback+0xd6>
  213334:	4b14      	ldr	r3, [pc, #80]	@ (213388 <uart_rx_callback+0x158>)
  213336:	8819      	ldrh	r1, [r3, #0]
  213338:	4b14      	ldr	r3, [pc, #80]	@ (21338c <uart_rx_callback+0x15c>)
  21333a:	8818      	ldrh	r0, [r3, #0]
  21333c:	4b18      	ldr	r3, [pc, #96]	@ (2133a0 <uart_rx_callback+0x170>)
  21333e:	4798      	blx	r3
  213340:	e7e1      	b.n	213306 <uart_rx_callback+0xd6>
  213342:	2200      	movs	r2, #0
  213344:	e7d3      	b.n	2132ee <uart_rx_callback+0xbe>
  213346:	bf00      	nop
  213348:	00039a1f 	.word	0x00039a1f
  21334c:	00039a57 	.word	0x00039a57
  213350:	00213d19 	.word	0x00213d19
  213354:	00033c81 	.word	0x00033c81
  213358:	00213d30 	.word	0x00213d30
  21335c:	00213d3c 	.word	0x00213d3c
  213360:	00213d56 	.word	0x00213d56
  213364:	00213d6b 	.word	0x00213d6b
  213368:	00213d7f 	.word	0x00213d7f
  21336c:	00213d90 	.word	0x00213d90
  213370:	00213d9e 	.word	0x00213d9e
  213374:	00213dab 	.word	0x00213dab
  213378:	00213dbf 	.word	0x00213dbf
  21337c:	00213ddb 	.word	0x00213ddb
  213380:	00213cfc 	.word	0x00213cfc
  213384:	002130dd 	.word	0x002130dd
  213388:	00214820 	.word	0x00214820
  21338c:	0021482c 	.word	0x0021482c
  213390:	00213509 	.word	0x00213509
  213394:	000fb077 	.word	0x000fb077
  213398:	000fb4b1 	.word	0x000fb4b1
  21339c:	002131b9 	.word	0x002131b9
  2133a0:	0021354d 	.word	0x0021354d

002133a4 <get_bt_event_name>:
  2133a4:	2820      	cmp	r0, #32
  2133a6:	bf9a      	itte	ls
  2133a8:	4b02      	ldrls	r3, [pc, #8]	@ (2133b4 <get_bt_event_name+0x10>)
  2133aa:	f853 0020 	ldrls.w	r0, [r3, r0, lsl #2]
  2133ae:	4802      	ldrhi	r0, [pc, #8]	@ (2133b8 <get_bt_event_name+0x14>)
  2133b0:	4770      	bx	lr
  2133b2:	bf00      	nop
  2133b4:	00213600 	.word	0x00213600
  2133b8:	00213df8 	.word	0x00213df8

002133bc <get_bt_gatt_disconn_reason_name>:
  2133bc:	2816      	cmp	r0, #22
  2133be:	4602      	mov	r2, r0
  2133c0:	d01b      	beq.n	2133fa <get_bt_gatt_disconn_reason_name+0x3e>
  2133c2:	d80f      	bhi.n	2133e4 <get_bt_gatt_disconn_reason_name+0x28>
  2133c4:	2808      	cmp	r0, #8
  2133c6:	d01a      	beq.n	2133fe <get_bt_gatt_disconn_reason_name+0x42>
  2133c8:	d806      	bhi.n	2133d8 <get_bt_gatt_disconn_reason_name+0x1c>
  2133ca:	b1d0      	cbz	r0, 213402 <get_bt_gatt_disconn_reason_name+0x46>
  2133cc:	4b10      	ldr	r3, [pc, #64]	@ (213410 <get_bt_gatt_disconn_reason_name+0x54>)
  2133ce:	4811      	ldr	r0, [pc, #68]	@ (213414 <get_bt_gatt_disconn_reason_name+0x58>)
  2133d0:	2a01      	cmp	r2, #1
  2133d2:	bf18      	it	ne
  2133d4:	4618      	movne	r0, r3
  2133d6:	4770      	bx	lr
  2133d8:	4b0d      	ldr	r3, [pc, #52]	@ (213410 <get_bt_gatt_disconn_reason_name+0x54>)
  2133da:	480f      	ldr	r0, [pc, #60]	@ (213418 <get_bt_gatt_disconn_reason_name+0x5c>)
  2133dc:	2a13      	cmp	r2, #19
  2133de:	bf18      	it	ne
  2133e0:	4618      	movne	r0, r3
  2133e2:	4770      	bx	lr
  2133e4:	283e      	cmp	r0, #62	@ 0x3e
  2133e6:	d00e      	beq.n	213406 <get_bt_gatt_disconn_reason_name+0x4a>
  2133e8:	f5b0 7f80 	cmp.w	r0, #256	@ 0x100
  2133ec:	d00d      	beq.n	21340a <get_bt_gatt_disconn_reason_name+0x4e>
  2133ee:	4b08      	ldr	r3, [pc, #32]	@ (213410 <get_bt_gatt_disconn_reason_name+0x54>)
  2133f0:	480a      	ldr	r0, [pc, #40]	@ (21341c <get_bt_gatt_disconn_reason_name+0x60>)
  2133f2:	2a22      	cmp	r2, #34	@ 0x22
  2133f4:	bf18      	it	ne
  2133f6:	4618      	movne	r0, r3
  2133f8:	4770      	bx	lr
  2133fa:	4809      	ldr	r0, [pc, #36]	@ (213420 <get_bt_gatt_disconn_reason_name+0x64>)
  2133fc:	4770      	bx	lr
  2133fe:	4809      	ldr	r0, [pc, #36]	@ (213424 <get_bt_gatt_disconn_reason_name+0x68>)
  213400:	4770      	bx	lr
  213402:	4809      	ldr	r0, [pc, #36]	@ (213428 <get_bt_gatt_disconn_reason_name+0x6c>)
  213404:	4770      	bx	lr
  213406:	4809      	ldr	r0, [pc, #36]	@ (21342c <get_bt_gatt_disconn_reason_name+0x70>)
  213408:	4770      	bx	lr
  21340a:	4809      	ldr	r0, [pc, #36]	@ (213430 <get_bt_gatt_disconn_reason_name+0x74>)
  21340c:	4770      	bx	lr
  21340e:	bf00      	nop
  213410:	00213ed4 	.word	0x00213ed4
  213414:	00213e2f 	.word	0x00213e2f
  213418:	00213e57 	.word	0x00213e57
  21341c:	00213ead 	.word	0x00213ead
  213420:	00213e75 	.word	0x00213e75
  213424:	00213e45 	.word	0x00213e45
  213428:	00213e1d 	.word	0x00213e1d
  21342c:	00213e94 	.word	0x00213e94
  213430:	00213ec3 	.word	0x00213ec3

00213434 <install_libs>:
  213434:	4770      	bx	lr

00213436 <wiced_pre_init>:
  213436:	4770      	bx	lr

00213438 <wiced_platform_default_lpo_init>:
  213438:	4a03      	ldr	r2, [pc, #12]	@ (213448 <wiced_platform_default_lpo_init+0x10>)
  21343a:	6813      	ldr	r3, [r2, #0]
  21343c:	f023 0301 	bic.w	r3, r3, #1
  213440:	f043 0306 	orr.w	r3, r3, #6
  213444:	6013      	str	r3, [r2, #0]
  213446:	4770      	bx	lr
  213448:	0028067c 	.word	0x0028067c

0021344c <wiced_platform_init>:
  21344c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  21344e:	4b23      	ldr	r3, [pc, #140]	@ (2134dc <POST_INIT_SECTION_IN_SRAM+0x8>)
  213450:	4c23      	ldr	r4, [pc, #140]	@ (2134e0 <POST_INIT_SECTION_IN_SRAM+0xc>)
  213452:	4e24      	ldr	r6, [pc, #144]	@ (2134e4 <POST_INIT_SECTION_IN_SRAM+0x10>)
  213454:	4f24      	ldr	r7, [pc, #144]	@ (2134e8 <POST_INIT_SECTION_IN_SRAM+0x14>)
  213456:	4798      	blx	r3
  213458:	2500      	movs	r5, #0
  21345a:	6833      	ldr	r3, [r6, #0]
  21345c:	42ab      	cmp	r3, r5
  21345e:	f104 0402 	add.w	r4, r4, #2
  213462:	d81b      	bhi.n	21349c <wiced_platform_init+0x50>
  213464:	4c21      	ldr	r4, [pc, #132]	@ (2134ec <POST_INIT_SECTION_IN_SRAM+0x18>)
  213466:	4e22      	ldr	r6, [pc, #136]	@ (2134f0 <POST_INIT_SECTION_IN_SRAM+0x1c>)
  213468:	4f22      	ldr	r7, [pc, #136]	@ (2134f4 <POST_INIT_SECTION_IN_SRAM+0x20>)
  21346a:	2500      	movs	r5, #0
  21346c:	6833      	ldr	r3, [r6, #0]
  21346e:	42ab      	cmp	r3, r5
  213470:	f104 040c 	add.w	r4, r4, #12
  213474:	d819      	bhi.n	2134aa <wiced_platform_init+0x5e>
  213476:	4c20      	ldr	r4, [pc, #128]	@ (2134f8 <POST_INIT_SECTION_IN_SRAM+0x24>)
  213478:	4e20      	ldr	r6, [pc, #128]	@ (2134fc <POST_INIT_SECTION_IN_SRAM+0x28>)
  21347a:	4f1e      	ldr	r7, [pc, #120]	@ (2134f4 <POST_INIT_SECTION_IN_SRAM+0x20>)
  21347c:	2500      	movs	r5, #0
  21347e:	6833      	ldr	r3, [r6, #0]
  213480:	42ab      	cmp	r3, r5
  213482:	f104 0410 	add.w	r4, r4, #16
  213486:	d818      	bhi.n	2134ba <wiced_platform_init+0x6e>
  213488:	4c1d      	ldr	r4, [pc, #116]	@ (213500 <POST_INIT_SECTION_IN_SRAM+0x2c>)
  21348a:	4e1e      	ldr	r6, [pc, #120]	@ (213504 <POST_INIT_SECTION_IN_SRAM+0x30>)
  21348c:	4f19      	ldr	r7, [pc, #100]	@ (2134f4 <POST_INIT_SECTION_IN_SRAM+0x20>)
  21348e:	2500      	movs	r5, #0
  213490:	6833      	ldr	r3, [r6, #0]
  213492:	42ab      	cmp	r3, r5
  213494:	f104 040c 	add.w	r4, r4, #12
  213498:	d817      	bhi.n	2134ca <wiced_platform_init+0x7e>
  21349a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  21349c:	f814 1c01 	ldrb.w	r1, [r4, #-1]
  2134a0:	f814 0c02 	ldrb.w	r0, [r4, #-2]
  2134a4:	47b8      	blx	r7
  2134a6:	3501      	adds	r5, #1
  2134a8:	e7d7      	b.n	21345a <wiced_platform_init+0xe>
  2134aa:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  2134ae:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  2134b2:	7818      	ldrb	r0, [r3, #0]
  2134b4:	47b8      	blx	r7
  2134b6:	3501      	adds	r5, #1
  2134b8:	e7d8      	b.n	21346c <wiced_platform_init+0x20>
  2134ba:	f854 3c10 	ldr.w	r3, [r4, #-16]
  2134be:	e954 1203 	ldrd	r1, r2, [r4, #-12]
  2134c2:	7818      	ldrb	r0, [r3, #0]
  2134c4:	47b8      	blx	r7
  2134c6:	3501      	adds	r5, #1
  2134c8:	e7d9      	b.n	21347e <wiced_platform_init+0x32>
  2134ca:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  2134ce:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  2134d2:	7818      	ldrb	r0, [r3, #0]
  2134d4:	47b8      	blx	r7
  2134d6:	3501      	adds	r5, #1
  2134d8:	e7da      	b.n	213490 <wiced_platform_init+0x44>
  2134da:	bf00      	nop
  2134dc:	00054c95 	.word	0x00054c95
  2134e0:	00213ad4 	.word	0x00213ad4
  2134e4:	00213ad0 	.word	0x00213ad0
  2134e8:	00054bc3 	.word	0x00054bc3
  2134ec:	00213ac4 	.word	0x00213ac4
  2134f0:	00213ac0 	.word	0x00213ac0
  2134f4:	000549b1 	.word	0x000549b1
  2134f8:	00213ab0 	.word	0x00213ab0
  2134fc:	00213aac 	.word	0x00213aac
  213500:	00213aac 	.word	0x00213aac
  213504:	00213aa8 	.word	0x00213aa8

00213508 <wiced_bt_util_set_gatt_client_config_descriptor>:
  213508:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
  21350a:	4605      	mov	r5, r0
  21350c:	460e      	mov	r6, r1
  21350e:	4614      	mov	r4, r2
  213510:	4b0c      	ldr	r3, [pc, #48]	@ (213544 <wiced_bt_util_set_gatt_client_config_descriptor+0x3c>)
  213512:	2209      	movs	r2, #9
  213514:	2100      	movs	r1, #0
  213516:	a801      	add	r0, sp, #4
  213518:	4798      	blx	r3
  21351a:	2300      	movs	r3, #0
  21351c:	f8ad 3006 	strh.w	r3, [sp, #6]
  213520:	2102      	movs	r1, #2
  213522:	f88d 300a 	strb.w	r3, [sp, #10]
  213526:	f88d 400b 	strb.w	r4, [sp, #11]
  21352a:	4b07      	ldr	r3, [pc, #28]	@ (213548 <wiced_bt_util_set_gatt_client_config_descriptor+0x40>)
  21352c:	f8ad 6004 	strh.w	r6, [sp, #4]
  213530:	0a24      	lsrs	r4, r4, #8
  213532:	aa01      	add	r2, sp, #4
  213534:	4628      	mov	r0, r5
  213536:	f8ad 1008 	strh.w	r1, [sp, #8]
  21353a:	f88d 400c 	strb.w	r4, [sp, #12]
  21353e:	4798      	blx	r3
  213540:	b004      	add	sp, #16
  213542:	bd70      	pop	{r4, r5, r6, pc}
  213544:	0009d55f 	.word	0x0009d55f
  213548:	000fb487 	.word	0x000fb487

0021354c <wiced_bt_util_send_gatt_read_by_handle>:
  21354c:	b530      	push	{r4, r5, lr}
  21354e:	b089      	sub	sp, #36	@ 0x24
  213550:	4604      	mov	r4, r0
  213552:	460d      	mov	r5, r1
  213554:	4b06      	ldr	r3, [pc, #24]	@ (213570 <wiced_bt_util_send_gatt_read_by_handle+0x24>)
  213556:	221c      	movs	r2, #28
  213558:	2100      	movs	r1, #0
  21355a:	a801      	add	r0, sp, #4
  21355c:	4798      	blx	r3
  21355e:	4b05      	ldr	r3, [pc, #20]	@ (213574 <wiced_bt_util_send_gatt_read_by_handle+0x28>)
  213560:	f8ad 5006 	strh.w	r5, [sp, #6]
  213564:	aa01      	add	r2, sp, #4
  213566:	2102      	movs	r1, #2
  213568:	4620      	mov	r0, r4
  21356a:	4798      	blx	r3
  21356c:	b009      	add	sp, #36	@ 0x24
  21356e:	bd30      	pop	{r4, r5, pc}
  213570:	0009d55f 	.word	0x0009d55f
  213574:	000fb479 	.word	0x000fb479

Disassembly of section .setup:

00214830 <spar_crt_setup>:
  214830:	4911      	ldr	r1, [pc, #68]	@ (214878 <spar_crt_setup+0x48>)
  214832:	4b12      	ldr	r3, [pc, #72]	@ (21487c <spar_crt_setup+0x4c>)
  214834:	428b      	cmp	r3, r1
  214836:	b510      	push	{r4, lr}
  214838:	d003      	beq.n	214842 <spar_crt_setup+0x12>
  21483a:	4618      	mov	r0, r3
  21483c:	4a10      	ldr	r2, [pc, #64]	@ (214880 <spar_crt_setup+0x50>)
  21483e:	4b11      	ldr	r3, [pc, #68]	@ (214884 <spar_crt_setup+0x54>)
  214840:	4798      	blx	r3
  214842:	4a11      	ldr	r2, [pc, #68]	@ (214888 <spar_crt_setup+0x58>)
  214844:	4b11      	ldr	r3, [pc, #68]	@ (21488c <spar_crt_setup+0x5c>)
  214846:	4812      	ldr	r0, [pc, #72]	@ (214890 <spar_crt_setup+0x60>)
  214848:	2100      	movs	r1, #0
  21484a:	4798      	blx	r3
  21484c:	4b11      	ldr	r3, [pc, #68]	@ (214894 <spar_crt_setup+0x64>)
  21484e:	4a12      	ldr	r2, [pc, #72]	@ (214898 <spar_crt_setup+0x68>)
  214850:	f023 030f 	bic.w	r3, r3, #15
  214854:	6013      	str	r3, [r2, #0]
  214856:	4b11      	ldr	r3, [pc, #68]	@ (21489c <spar_crt_setup+0x6c>)
  214858:	4798      	blx	r3
  21485a:	b910      	cbnz	r0, 214862 <spar_crt_setup+0x32>
  21485c:	4b10      	ldr	r3, [pc, #64]	@ (2148a0 <spar_crt_setup+0x70>)
  21485e:	4a11      	ldr	r2, [pc, #68]	@ (2148a4 <spar_crt_setup+0x74>)
  214860:	601a      	str	r2, [r3, #0]
  214862:	4b11      	ldr	r3, [pc, #68]	@ (2148a8 <spar_crt_setup+0x78>)
  214864:	4798      	blx	r3
  214866:	4b11      	ldr	r3, [pc, #68]	@ (2148ac <spar_crt_setup+0x7c>)
  214868:	4798      	blx	r3
  21486a:	4b11      	ldr	r3, [pc, #68]	@ (2148b0 <spar_crt_setup+0x80>)
  21486c:	4a11      	ldr	r2, [pc, #68]	@ (2148b4 <spar_crt_setup+0x84>)
  21486e:	601a      	str	r2, [r3, #0]
  214870:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  214874:	4b10      	ldr	r3, [pc, #64]	@ (2148b8 <spar_crt_setup+0x88>)
  214876:	4718      	bx	r3
  214878:	00214820 	.word	0x00214820
  21487c:	00214820 	.word	0x00214820
  214880:	0000000c 	.word	0x0000000c
  214884:	000130a5 	.word	0x000130a5
  214888:	00000004 	.word	0x00000004
  21488c:	000130b5 	.word	0x000130b5
  214890:	0021482c 	.word	0x0021482c
  214894:	00214850 	.word	0x00214850
  214898:	00200c6c 	.word	0x00200c6c
  21489c:	000fc1e1 	.word	0x000fc1e1
  2148a0:	00280684 	.word	0x00280684
  2148a4:	002837c0 	.word	0x002837c0
  2148a8:	00213435 	.word	0x00213435
  2148ac:	00213437 	.word	0x00213437
  2148b0:	002024f4 	.word	0x002024f4
  2148b4:	00212eed 	.word	0x00212eed
  2148b8:	00213439 	.word	0x00213439
