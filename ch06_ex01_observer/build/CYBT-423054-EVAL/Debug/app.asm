
C:/Users/andriansyah/Documents/Lev3/Type2/ch06_ex01_observer/build/CYBT-423054-EVAL/Debug/app.elf:     file format elf32-littlearm


Disassembly of section .text:

00212eec <application_start_internal>:
  212eec:	b510      	push	{r4, lr}
  212eee:	4b03      	ldr	r3, [pc, #12]	@ (212efc <application_start_internal+0x10>)
  212ef0:	4798      	blx	r3
  212ef2:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  212ef6:	4b02      	ldr	r3, [pc, #8]	@ (212f00 <application_start_internal+0x14>)
  212ef8:	4718      	bx	r3
  212efa:	bf00      	nop
  212efc:	00213169 	.word	0x00213169
  212f00:	00213085 	.word	0x00213085

00212f04 <scanCallback>:
  212f04:	b410      	push	{r4}
  212f06:	4c04      	ldr	r4, [pc, #16]	@ (212f18 <scanCallback+0x14>)
  212f08:	4a04      	ldr	r2, [pc, #16]	@ (212f1c <scanCallback+0x18>)
  212f0a:	2100      	movs	r1, #0
  212f0c:	4603      	mov	r3, r0
  212f0e:	46a4      	mov	ip, r4
  212f10:	4608      	mov	r0, r1
  212f12:	f85d 4b04 	ldr.w	r4, [sp], #4
  212f16:	4760      	bx	ip
  212f18:	00033c81 	.word	0x00033c81
  212f1c:	00213788 	.word	0x00213788

00212f20 <app_bt_management_callback>:
  212f20:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
  212f22:	4b1a      	ldr	r3, [pc, #104]	@ (212f8c <INIT_PATCH_TABLE+0x50>)
  212f24:	4c1a      	ldr	r4, [pc, #104]	@ (212f90 <INIT_PATCH_TABLE+0x54>)
  212f26:	4605      	mov	r5, r0
  212f28:	460e      	mov	r6, r1
  212f2a:	4798      	blx	r3
  212f2c:	2100      	movs	r1, #0
  212f2e:	9000      	str	r0, [sp, #0]
  212f30:	4a18      	ldr	r2, [pc, #96]	@ (212f94 <INIT_PATCH_TABLE+0x58>)
  212f32:	462b      	mov	r3, r5
  212f34:	4608      	mov	r0, r1
  212f36:	47a0      	blx	r4
  212f38:	b125      	cbz	r5, 212f44 <INIT_PATCH_TABLE+0x8>
  212f3a:	2d16      	cmp	r5, #22
  212f3c:	d016      	beq.n	212f6c <INIT_PATCH_TABLE+0x30>
  212f3e:	2000      	movs	r0, #0
  212f40:	b004      	add	sp, #16
  212f42:	bd70      	pop	{r4, r5, r6, pc}
  212f44:	8835      	ldrh	r5, [r6, #0]
  212f46:	2d00      	cmp	r5, #0
  212f48:	d1f9      	bne.n	212f3e <INIT_PATCH_TABLE+0x2>
  212f4a:	a802      	add	r0, sp, #8
  212f4c:	4b12      	ldr	r3, [pc, #72]	@ (212f98 <INIT_PATCH_TABLE+0x5c>)
  212f4e:	4798      	blx	r3
  212f50:	4629      	mov	r1, r5
  212f52:	4a12      	ldr	r2, [pc, #72]	@ (212f9c <INIT_PATCH_TABLE+0x60>)
  212f54:	ab02      	add	r3, sp, #8
  212f56:	4628      	mov	r0, r5
  212f58:	47a0      	blx	r4
  212f5a:	4b11      	ldr	r3, [pc, #68]	@ (212fa0 <INIT_PATCH_TABLE+0x64>)
  212f5c:	4811      	ldr	r0, [pc, #68]	@ (212fa4 <INIT_PATCH_TABLE+0x68>)
  212f5e:	4798      	blx	r3
  212f60:	2101      	movs	r1, #1
  212f62:	4a11      	ldr	r2, [pc, #68]	@ (212fa8 <INIT_PATCH_TABLE+0x6c>)
  212f64:	4b11      	ldr	r3, [pc, #68]	@ (212fac <INIT_PATCH_TABLE+0x70>)
  212f66:	4608      	mov	r0, r1
  212f68:	4798      	blx	r3
  212f6a:	e7e8      	b.n	212f3e <INIT_PATCH_TABLE+0x2>
  212f6c:	7831      	ldrb	r1, [r6, #0]
  212f6e:	2901      	cmp	r1, #1
  212f70:	d007      	beq.n	212f82 <INIT_PATCH_TABLE+0x46>
  212f72:	2902      	cmp	r1, #2
  212f74:	d008      	beq.n	212f88 <INIT_PATCH_TABLE+0x4c>
  212f76:	2900      	cmp	r1, #0
  212f78:	d1e1      	bne.n	212f3e <INIT_PATCH_TABLE+0x2>
  212f7a:	4a0d      	ldr	r2, [pc, #52]	@ (212fb0 <INIT_PATCH_TABLE+0x74>)
  212f7c:	4608      	mov	r0, r1
  212f7e:	47a0      	blx	r4
  212f80:	e7dd      	b.n	212f3e <INIT_PATCH_TABLE+0x2>
  212f82:	4a0c      	ldr	r2, [pc, #48]	@ (212fb4 <INIT_PATCH_TABLE+0x78>)
  212f84:	2100      	movs	r1, #0
  212f86:	e7f9      	b.n	212f7c <INIT_PATCH_TABLE+0x40>
  212f88:	4a0b      	ldr	r2, [pc, #44]	@ (212fb8 <INIT_PATCH_TABLE+0x7c>)
  212f8a:	e7fb      	b.n	212f84 <INIT_PATCH_TABLE+0x48>
  212f8c:	002130c1 	.word	0x002130c1
  212f90:	00033c81 	.word	0x00033c81
  212f94:	00213796 	.word	0x00213796
  212f98:	0006d13d 	.word	0x0006d13d
  212f9c:	002137bc 	.word	0x002137bc
  212fa0:	0006d6a9 	.word	0x0006d6a9
  212fa4:	00212fbd 	.word	0x00212fbd
  212fa8:	00212f05 	.word	0x00212f05
  212fac:	000fb077 	.word	0x000fb077
  212fb0:	002137e3 	.word	0x002137e3
  212fb4:	002137f7 	.word	0x002137f7
  212fb8:	0021380d 	.word	0x0021380d

00212fbc <app_bt_gatt_callback>:
  212fbc:	e92d 47f3 	stmdb	sp!, {r0, r1, r4, r5, r6, r7, r8, r9, sl, lr}
  212fc0:	4e25      	ldr	r6, [pc, #148]	@ (213058 <app_bt_gatt_callback+0x9c>)
  212fc2:	460d      	mov	r5, r1
  212fc4:	4604      	mov	r4, r0
  212fc6:	b140      	cbz	r0, 212fda <app_bt_gatt_callback+0x1e>
  212fc8:	2801      	cmp	r0, #1
  212fca:	d030      	beq.n	21302e <app_bt_gatt_callback+0x72>
  212fcc:	2100      	movs	r1, #0
  212fce:	9000      	str	r0, [sp, #0]
  212fd0:	4603      	mov	r3, r0
  212fd2:	4a22      	ldr	r2, [pc, #136]	@ (21305c <app_bt_gatt_callback+0xa0>)
  212fd4:	4608      	mov	r0, r1
  212fd6:	47b0      	blx	r6
  212fd8:	e015      	b.n	213006 <app_bt_gatt_callback+0x4a>
  212fda:	688f      	ldr	r7, [r1, #8]
  212fdc:	f8d1 9000 	ldr.w	r9, [r1]
  212fe0:	f8b1 a006 	ldrh.w	sl, [r1, #6]
  212fe4:	f8df 8098 	ldr.w	r8, [pc, #152]	@ 213080 <app_bt_gatt_callback+0xc4>
  212fe8:	b17f      	cbz	r7, 21300a <app_bt_gatt_callback+0x4e>
  212fea:	4a1d      	ldr	r2, [pc, #116]	@ (213060 <app_bt_gatt_callback+0xa4>)
  212fec:	f8cd a000 	str.w	sl, [sp]
  212ff0:	464b      	mov	r3, r9
  212ff2:	4601      	mov	r1, r0
  212ff4:	47b0      	blx	r6
  212ff6:	88eb      	ldrh	r3, [r5, #6]
  212ff8:	f8a8 3000 	strh.w	r3, [r8]
  212ffc:	4a19      	ldr	r2, [pc, #100]	@ (213064 <app_bt_gatt_callback+0xa8>)
  212ffe:	4b1a      	ldr	r3, [pc, #104]	@ (213068 <app_bt_gatt_callback+0xac>)
  213000:	2101      	movs	r1, #1
  213002:	4620      	mov	r0, r4
  213004:	4798      	blx	r3
  213006:	2000      	movs	r0, #0
  213008:	e022      	b.n	213050 <app_bt_gatt_callback+0x94>
  21300a:	8988      	ldrh	r0, [r1, #12]
  21300c:	4b17      	ldr	r3, [pc, #92]	@ (21306c <app_bt_gatt_callback+0xb0>)
  21300e:	4798      	blx	r3
  213010:	464b      	mov	r3, r9
  213012:	e9cd a000 	strd	sl, r0, [sp]
  213016:	4639      	mov	r1, r7
  213018:	4a15      	ldr	r2, [pc, #84]	@ (213070 <app_bt_gatt_callback+0xb4>)
  21301a:	4638      	mov	r0, r7
  21301c:	47b0      	blx	r6
  21301e:	4b15      	ldr	r3, [pc, #84]	@ (213074 <app_bt_gatt_callback+0xb8>)
  213020:	f8a8 7000 	strh.w	r7, [r8]
  213024:	463a      	mov	r2, r7
  213026:	4639      	mov	r1, r7
  213028:	2003      	movs	r0, #3
  21302a:	4798      	blx	r3
  21302c:	e7eb      	b.n	213006 <app_bt_gatt_callback+0x4a>
  21302e:	78cb      	ldrb	r3, [r1, #3]
  213030:	b123      	cbz	r3, 21303c <app_bt_gatt_callback+0x80>
  213032:	f103 0273 	add.w	r2, r3, #115	@ 0x73
  213036:	b2d2      	uxtb	r2, r2
  213038:	2a01      	cmp	r2, #1
  21303a:	d804      	bhi.n	213046 <app_bt_gatt_callback+0x8a>
  21303c:	2100      	movs	r1, #0
  21303e:	4a0e      	ldr	r2, [pc, #56]	@ (213078 <app_bt_gatt_callback+0xbc>)
  213040:	4608      	mov	r0, r1
  213042:	47b0      	blx	r6
  213044:	e7df      	b.n	213006 <app_bt_gatt_callback+0x4a>
  213046:	2100      	movs	r1, #0
  213048:	4a0c      	ldr	r2, [pc, #48]	@ (21307c <app_bt_gatt_callback+0xc0>)
  21304a:	4608      	mov	r0, r1
  21304c:	47b0      	blx	r6
  21304e:	2085      	movs	r0, #133	@ 0x85
  213050:	b002      	add	sp, #8
  213052:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  213056:	bf00      	nop
  213058:	00033c81 	.word	0x00033c81
  21305c:	002138de 	.word	0x002138de
  213060:	00213822 	.word	0x00213822
  213064:	00212f05 	.word	0x00212f05
  213068:	000fb077 	.word	0x000fb077
  21306c:	002130d9 	.word	0x002130d9
  213070:	0021384e 	.word	0x0021384e
  213074:	000fafb9 	.word	0x000fafb9
  213078:	0021388e 	.word	0x0021388e
  21307c:	002138b6 	.word	0x002138b6
  213080:	00214348 	.word	0x00214348

00213084 <application_start>:
  213084:	b510      	push	{r4, lr}
  213086:	4b07      	ldr	r3, [pc, #28]	@ (2130a4 <application_start+0x20>)
  213088:	2004      	movs	r0, #4
  21308a:	4798      	blx	r3
  21308c:	2100      	movs	r1, #0
  21308e:	4a06      	ldr	r2, [pc, #24]	@ (2130a8 <application_start+0x24>)
  213090:	4b06      	ldr	r3, [pc, #24]	@ (2130ac <application_start+0x28>)
  213092:	4608      	mov	r0, r1
  213094:	4798      	blx	r3
  213096:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  21309a:	4a05      	ldr	r2, [pc, #20]	@ (2130b0 <application_start+0x2c>)
  21309c:	4905      	ldr	r1, [pc, #20]	@ (2130b4 <application_start+0x30>)
  21309e:	4806      	ldr	r0, [pc, #24]	@ (2130b8 <application_start+0x34>)
  2130a0:	4b06      	ldr	r3, [pc, #24]	@ (2130bc <application_start+0x38>)
  2130a2:	4718      	bx	r3
  2130a4:	00037a25 	.word	0x00037a25
  2130a8:	00213900 	.word	0x00213900
  2130ac:	00033c81 	.word	0x00033c81
  2130b0:	00213224 	.word	0x00213224
  2130b4:	00213234 	.word	0x00213234
  2130b8:	00212f21 	.word	0x00212f21
  2130bc:	00277899 	.word	0x00277899

002130c0 <get_bt_event_name>:
  2130c0:	2820      	cmp	r0, #32
  2130c2:	bf9a      	itte	ls
  2130c4:	4b02      	ldrls	r3, [pc, #8]	@ (2130d0 <get_bt_event_name+0x10>)
  2130c6:	f853 0020 	ldrls.w	r0, [r3, r0, lsl #2]
  2130ca:	4802      	ldrhi	r0, [pc, #8]	@ (2130d4 <get_bt_event_name+0x14>)
  2130cc:	4770      	bx	lr
  2130ce:	bf00      	nop
  2130d0:	002132ac 	.word	0x002132ac
  2130d4:	00213917 	.word	0x00213917

002130d8 <get_bt_gatt_disconn_reason_name>:
  2130d8:	2816      	cmp	r0, #22
  2130da:	4602      	mov	r2, r0
  2130dc:	d01b      	beq.n	213116 <get_bt_gatt_disconn_reason_name+0x3e>
  2130de:	d80f      	bhi.n	213100 <get_bt_gatt_disconn_reason_name+0x28>
  2130e0:	2808      	cmp	r0, #8
  2130e2:	d01a      	beq.n	21311a <get_bt_gatt_disconn_reason_name+0x42>
  2130e4:	d806      	bhi.n	2130f4 <get_bt_gatt_disconn_reason_name+0x1c>
  2130e6:	b1d0      	cbz	r0, 21311e <get_bt_gatt_disconn_reason_name+0x46>
  2130e8:	4b10      	ldr	r3, [pc, #64]	@ (21312c <get_bt_gatt_disconn_reason_name+0x54>)
  2130ea:	4811      	ldr	r0, [pc, #68]	@ (213130 <get_bt_gatt_disconn_reason_name+0x58>)
  2130ec:	2a01      	cmp	r2, #1
  2130ee:	bf18      	it	ne
  2130f0:	4618      	movne	r0, r3
  2130f2:	4770      	bx	lr
  2130f4:	4b0d      	ldr	r3, [pc, #52]	@ (21312c <get_bt_gatt_disconn_reason_name+0x54>)
  2130f6:	480f      	ldr	r0, [pc, #60]	@ (213134 <get_bt_gatt_disconn_reason_name+0x5c>)
  2130f8:	2a13      	cmp	r2, #19
  2130fa:	bf18      	it	ne
  2130fc:	4618      	movne	r0, r3
  2130fe:	4770      	bx	lr
  213100:	283e      	cmp	r0, #62	@ 0x3e
  213102:	d00e      	beq.n	213122 <get_bt_gatt_disconn_reason_name+0x4a>
  213104:	f5b0 7f80 	cmp.w	r0, #256	@ 0x100
  213108:	d00d      	beq.n	213126 <get_bt_gatt_disconn_reason_name+0x4e>
  21310a:	4b08      	ldr	r3, [pc, #32]	@ (21312c <get_bt_gatt_disconn_reason_name+0x54>)
  21310c:	480a      	ldr	r0, [pc, #40]	@ (213138 <get_bt_gatt_disconn_reason_name+0x60>)
  21310e:	2a22      	cmp	r2, #34	@ 0x22
  213110:	bf18      	it	ne
  213112:	4618      	movne	r0, r3
  213114:	4770      	bx	lr
  213116:	4809      	ldr	r0, [pc, #36]	@ (21313c <get_bt_gatt_disconn_reason_name+0x64>)
  213118:	4770      	bx	lr
  21311a:	4809      	ldr	r0, [pc, #36]	@ (213140 <get_bt_gatt_disconn_reason_name+0x68>)
  21311c:	4770      	bx	lr
  21311e:	4809      	ldr	r0, [pc, #36]	@ (213144 <get_bt_gatt_disconn_reason_name+0x6c>)
  213120:	4770      	bx	lr
  213122:	4809      	ldr	r0, [pc, #36]	@ (213148 <get_bt_gatt_disconn_reason_name+0x70>)
  213124:	4770      	bx	lr
  213126:	4809      	ldr	r0, [pc, #36]	@ (21314c <get_bt_gatt_disconn_reason_name+0x74>)
  213128:	4770      	bx	lr
  21312a:	bf00      	nop
  21312c:	002139f3 	.word	0x002139f3
  213130:	0021394e 	.word	0x0021394e
  213134:	00213976 	.word	0x00213976
  213138:	002139cc 	.word	0x002139cc
  21313c:	00213994 	.word	0x00213994
  213140:	00213964 	.word	0x00213964
  213144:	0021393c 	.word	0x0021393c
  213148:	002139b3 	.word	0x002139b3
  21314c:	002139e2 	.word	0x002139e2

00213150 <install_libs>:
  213150:	4770      	bx	lr

00213152 <wiced_pre_init>:
  213152:	4770      	bx	lr

00213154 <wiced_platform_default_lpo_init>:
  213154:	4a03      	ldr	r2, [pc, #12]	@ (213164 <wiced_platform_default_lpo_init+0x10>)
  213156:	6813      	ldr	r3, [r2, #0]
  213158:	f023 0301 	bic.w	r3, r3, #1
  21315c:	f043 0306 	orr.w	r3, r3, #6
  213160:	6013      	str	r3, [r2, #0]
  213162:	4770      	bx	lr
  213164:	0028067c 	.word	0x0028067c

00213168 <wiced_platform_init>:
  213168:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  21316a:	4b23      	ldr	r3, [pc, #140]	@ (2131f8 <wiced_platform_init+0x90>)
  21316c:	4c23      	ldr	r4, [pc, #140]	@ (2131fc <wiced_platform_init+0x94>)
  21316e:	4e24      	ldr	r6, [pc, #144]	@ (213200 <wiced_platform_init+0x98>)
  213170:	4f24      	ldr	r7, [pc, #144]	@ (213204 <wiced_platform_init+0x9c>)
  213172:	4798      	blx	r3
  213174:	2500      	movs	r5, #0
  213176:	6833      	ldr	r3, [r6, #0]
  213178:	42ab      	cmp	r3, r5
  21317a:	f104 0402 	add.w	r4, r4, #2
  21317e:	d81b      	bhi.n	2131b8 <wiced_platform_init+0x50>
  213180:	4c21      	ldr	r4, [pc, #132]	@ (213208 <wiced_platform_init+0xa0>)
  213182:	4e22      	ldr	r6, [pc, #136]	@ (21320c <wiced_platform_init+0xa4>)
  213184:	4f22      	ldr	r7, [pc, #136]	@ (213210 <wiced_platform_init+0xa8>)
  213186:	2500      	movs	r5, #0
  213188:	6833      	ldr	r3, [r6, #0]
  21318a:	42ab      	cmp	r3, r5
  21318c:	f104 040c 	add.w	r4, r4, #12
  213190:	d819      	bhi.n	2131c6 <wiced_platform_init+0x5e>
  213192:	4c20      	ldr	r4, [pc, #128]	@ (213214 <wiced_platform_init+0xac>)
  213194:	4e20      	ldr	r6, [pc, #128]	@ (213218 <wiced_platform_init+0xb0>)
  213196:	4f1e      	ldr	r7, [pc, #120]	@ (213210 <wiced_platform_init+0xa8>)
  213198:	2500      	movs	r5, #0
  21319a:	6833      	ldr	r3, [r6, #0]
  21319c:	42ab      	cmp	r3, r5
  21319e:	f104 0410 	add.w	r4, r4, #16
  2131a2:	d818      	bhi.n	2131d6 <wiced_platform_init+0x6e>
  2131a4:	4c1d      	ldr	r4, [pc, #116]	@ (21321c <wiced_platform_init+0xb4>)
  2131a6:	4e1e      	ldr	r6, [pc, #120]	@ (213220 <wiced_platform_init+0xb8>)
  2131a8:	4f19      	ldr	r7, [pc, #100]	@ (213210 <wiced_platform_init+0xa8>)
  2131aa:	2500      	movs	r5, #0
  2131ac:	6833      	ldr	r3, [r6, #0]
  2131ae:	42ab      	cmp	r3, r5
  2131b0:	f104 040c 	add.w	r4, r4, #12
  2131b4:	d817      	bhi.n	2131e6 <wiced_platform_init+0x7e>
  2131b6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2131b8:	f814 1c01 	ldrb.w	r1, [r4, #-1]
  2131bc:	f814 0c02 	ldrb.w	r0, [r4, #-2]
  2131c0:	47b8      	blx	r7
  2131c2:	3501      	adds	r5, #1
  2131c4:	e7d7      	b.n	213176 <wiced_platform_init+0xe>
  2131c6:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  2131ca:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  2131ce:	7818      	ldrb	r0, [r3, #0]
  2131d0:	47b8      	blx	r7
  2131d2:	3501      	adds	r5, #1
  2131d4:	e7d8      	b.n	213188 <wiced_platform_init+0x20>
  2131d6:	f854 3c10 	ldr.w	r3, [r4, #-16]
  2131da:	e954 1203 	ldrd	r1, r2, [r4, #-12]
  2131de:	7818      	ldrb	r0, [r3, #0]
  2131e0:	47b8      	blx	r7
  2131e2:	3501      	adds	r5, #1
  2131e4:	e7d9      	b.n	21319a <wiced_platform_init+0x32>
  2131e6:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  2131ea:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  2131ee:	7818      	ldrb	r0, [r3, #0]
  2131f0:	47b8      	blx	r7
  2131f2:	3501      	adds	r5, #1
  2131f4:	e7da      	b.n	2131ac <wiced_platform_init+0x44>
  2131f6:	bf00      	nop
  2131f8:	00054c95 	.word	0x00054c95
  2131fc:	00213780 	.word	0x00213780
  213200:	0021377c 	.word	0x0021377c
  213204:	00054bc3 	.word	0x00054bc3
  213208:	00213770 	.word	0x00213770
  21320c:	0021376c 	.word	0x0021376c
  213210:	000549b1 	.word	0x000549b1
  213214:	0021375c 	.word	0x0021375c
  213218:	00213758 	.word	0x00213758
  21321c:	00213758 	.word	0x00213758
  213220:	00213754 	.word	0x00213754

Disassembly of section .setup:

0021434c <spar_crt_setup>:
  21434c:	4911      	ldr	r1, [pc, #68]	@ (214394 <spar_crt_setup+0x48>)
  21434e:	4b12      	ldr	r3, [pc, #72]	@ (214398 <spar_crt_setup+0x4c>)
  214350:	428b      	cmp	r3, r1
  214352:	b510      	push	{r4, lr}
  214354:	d003      	beq.n	21435e <spar_crt_setup+0x12>
  214356:	4618      	mov	r0, r3
  214358:	4a10      	ldr	r2, [pc, #64]	@ (21439c <spar_crt_setup+0x50>)
  21435a:	4b11      	ldr	r3, [pc, #68]	@ (2143a0 <spar_crt_setup+0x54>)
  21435c:	4798      	blx	r3
  21435e:	4a11      	ldr	r2, [pc, #68]	@ (2143a4 <spar_crt_setup+0x58>)
  214360:	4b11      	ldr	r3, [pc, #68]	@ (2143a8 <spar_crt_setup+0x5c>)
  214362:	4812      	ldr	r0, [pc, #72]	@ (2143ac <spar_crt_setup+0x60>)
  214364:	2100      	movs	r1, #0
  214366:	4798      	blx	r3
  214368:	4b11      	ldr	r3, [pc, #68]	@ (2143b0 <spar_crt_setup+0x64>)
  21436a:	4a12      	ldr	r2, [pc, #72]	@ (2143b4 <spar_crt_setup+0x68>)
  21436c:	f023 030f 	bic.w	r3, r3, #15
  214370:	6013      	str	r3, [r2, #0]
  214372:	4b11      	ldr	r3, [pc, #68]	@ (2143b8 <spar_crt_setup+0x6c>)
  214374:	4798      	blx	r3
  214376:	b910      	cbnz	r0, 21437e <spar_crt_setup+0x32>
  214378:	4b10      	ldr	r3, [pc, #64]	@ (2143bc <spar_crt_setup+0x70>)
  21437a:	4a11      	ldr	r2, [pc, #68]	@ (2143c0 <spar_crt_setup+0x74>)
  21437c:	601a      	str	r2, [r3, #0]
  21437e:	4b11      	ldr	r3, [pc, #68]	@ (2143c4 <spar_crt_setup+0x78>)
  214380:	4798      	blx	r3
  214382:	4b11      	ldr	r3, [pc, #68]	@ (2143c8 <spar_crt_setup+0x7c>)
  214384:	4798      	blx	r3
  214386:	4b11      	ldr	r3, [pc, #68]	@ (2143cc <spar_crt_setup+0x80>)
  214388:	4a11      	ldr	r2, [pc, #68]	@ (2143d0 <spar_crt_setup+0x84>)
  21438a:	601a      	str	r2, [r3, #0]
  21438c:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  214390:	4b10      	ldr	r3, [pc, #64]	@ (2143d4 <spar_crt_setup+0x88>)
  214392:	4718      	bx	r3
  214394:	00214340 	.word	0x00214340
  214398:	00214340 	.word	0x00214340
  21439c:	00000008 	.word	0x00000008
  2143a0:	000130a5 	.word	0x000130a5
  2143a4:	00000002 	.word	0x00000002
  2143a8:	000130b5 	.word	0x000130b5
  2143ac:	00214348 	.word	0x00214348
  2143b0:	0021436a 	.word	0x0021436a
  2143b4:	00200c6c 	.word	0x00200c6c
  2143b8:	000fc1e1 	.word	0x000fc1e1
  2143bc:	00280684 	.word	0x00280684
  2143c0:	002837c0 	.word	0x002837c0
  2143c4:	00213151 	.word	0x00213151
  2143c8:	00213153 	.word	0x00213153
  2143cc:	002024f4 	.word	0x002024f4
  2143d0:	00212eed 	.word	0x00212eed
  2143d4:	00213155 	.word	0x00213155
