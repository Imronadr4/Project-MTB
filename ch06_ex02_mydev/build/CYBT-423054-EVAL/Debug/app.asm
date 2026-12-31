
C:/Users/andriansyah/Documents/Lev3/Type2/ch06_ex02_mydev/build/CYBT-423054-EVAL/Debug/app.elf:     file format elf32-littlearm


Disassembly of section .text:

00212eec <application_start_internal>:
  212eec:	b510      	push	{r4, lr}
  212eee:	4b03      	ldr	r3, [pc, #12]	@ (212efc <application_start_internal+0x10>)
  212ef0:	4798      	blx	r3
  212ef2:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  212ef6:	4b02      	ldr	r3, [pc, #8]	@ (212f00 <application_start_internal+0x14>)
  212ef8:	4718      	bx	r3
  212efa:	bf00      	nop
  212efc:	002131a1 	.word	0x002131a1
  212f00:	002130bd 	.word	0x002130bd

00212f04 <app_bt_management_callback>:
  212f04:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
  212f06:	4b1a      	ldr	r3, [pc, #104]	@ (212f70 <INIT_PATCH_TABLE+0x34>)
  212f08:	4c1a      	ldr	r4, [pc, #104]	@ (212f74 <INIT_PATCH_TABLE+0x38>)
  212f0a:	4605      	mov	r5, r0
  212f0c:	460e      	mov	r6, r1
  212f0e:	4798      	blx	r3
  212f10:	2100      	movs	r1, #0
  212f12:	9000      	str	r0, [sp, #0]
  212f14:	4a18      	ldr	r2, [pc, #96]	@ (212f78 <INIT_PATCH_TABLE+0x3c>)
  212f16:	462b      	mov	r3, r5
  212f18:	4608      	mov	r0, r1
  212f1a:	47a0      	blx	r4
  212f1c:	b125      	cbz	r5, 212f28 <app_bt_management_callback+0x24>
  212f1e:	2d16      	cmp	r5, #22
  212f20:	d016      	beq.n	212f50 <INIT_PATCH_TABLE+0x14>
  212f22:	2000      	movs	r0, #0
  212f24:	b004      	add	sp, #16
  212f26:	bd70      	pop	{r4, r5, r6, pc}
  212f28:	8835      	ldrh	r5, [r6, #0]
  212f2a:	2d00      	cmp	r5, #0
  212f2c:	d1f9      	bne.n	212f22 <app_bt_management_callback+0x1e>
  212f2e:	a802      	add	r0, sp, #8
  212f30:	4b12      	ldr	r3, [pc, #72]	@ (212f7c <INIT_PATCH_TABLE+0x40>)
  212f32:	4798      	blx	r3
  212f34:	4629      	mov	r1, r5
  212f36:	4a12      	ldr	r2, [pc, #72]	@ (212f80 <INIT_PATCH_TABLE+0x44>)
  212f38:	ab02      	add	r3, sp, #8
  212f3a:	4628      	mov	r0, r5
  212f3c:	47a0      	blx	r4
  212f3e:	4b11      	ldr	r3, [pc, #68]	@ (212f84 <INIT_PATCH_TABLE+0x48>)
  212f40:	4811      	ldr	r0, [pc, #68]	@ (212f88 <INIT_PATCH_TABLE+0x4c>)
  212f42:	4798      	blx	r3
  212f44:	2101      	movs	r1, #1
  212f46:	4a11      	ldr	r2, [pc, #68]	@ (212f8c <INIT_PATCH_TABLE+0x50>)
  212f48:	4b11      	ldr	r3, [pc, #68]	@ (212f90 <INIT_PATCH_TABLE+0x54>)
  212f4a:	4608      	mov	r0, r1
  212f4c:	4798      	blx	r3
  212f4e:	e7e8      	b.n	212f22 <app_bt_management_callback+0x1e>
  212f50:	7831      	ldrb	r1, [r6, #0]
  212f52:	2901      	cmp	r1, #1
  212f54:	d007      	beq.n	212f66 <INIT_PATCH_TABLE+0x2a>
  212f56:	2902      	cmp	r1, #2
  212f58:	d008      	beq.n	212f6c <INIT_PATCH_TABLE+0x30>
  212f5a:	2900      	cmp	r1, #0
  212f5c:	d1e1      	bne.n	212f22 <app_bt_management_callback+0x1e>
  212f5e:	4a0d      	ldr	r2, [pc, #52]	@ (212f94 <INIT_PATCH_TABLE+0x58>)
  212f60:	4608      	mov	r0, r1
  212f62:	47a0      	blx	r4
  212f64:	e7dd      	b.n	212f22 <app_bt_management_callback+0x1e>
  212f66:	4a0c      	ldr	r2, [pc, #48]	@ (212f98 <INIT_PATCH_TABLE+0x5c>)
  212f68:	2100      	movs	r1, #0
  212f6a:	e7f9      	b.n	212f60 <INIT_PATCH_TABLE+0x24>
  212f6c:	4a0b      	ldr	r2, [pc, #44]	@ (212f9c <INIT_PATCH_TABLE+0x60>)
  212f6e:	e7fb      	b.n	212f68 <INIT_PATCH_TABLE+0x2c>
  212f70:	002130f9 	.word	0x002130f9
  212f74:	00033c81 	.word	0x00033c81
  212f78:	002137c0 	.word	0x002137c0
  212f7c:	0006d13d 	.word	0x0006d13d
  212f80:	002137e6 	.word	0x002137e6
  212f84:	0006d6a9 	.word	0x0006d6a9
  212f88:	00212fa1 	.word	0x00212fa1
  212f8c:	00213041 	.word	0x00213041
  212f90:	000fb077 	.word	0x000fb077
  212f94:	0021380d 	.word	0x0021380d
  212f98:	00213821 	.word	0x00213821
  212f9c:	00213837 	.word	0x00213837

00212fa0 <app_bt_gatt_callback>:
  212fa0:	e92d 43f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
  212fa4:	460c      	mov	r4, r1
  212fa6:	4d1e      	ldr	r5, [pc, #120]	@ (213020 <app_bt_gatt_callback+0x80>)
  212fa8:	4601      	mov	r1, r0
  212faa:	b140      	cbz	r0, 212fbe <app_bt_gatt_callback+0x1e>
  212fac:	2801      	cmp	r0, #1
  212fae:	d022      	beq.n	212ff6 <app_bt_gatt_callback+0x56>
  212fb0:	2100      	movs	r1, #0
  212fb2:	9000      	str	r0, [sp, #0]
  212fb4:	4603      	mov	r3, r0
  212fb6:	4a1b      	ldr	r2, [pc, #108]	@ (213024 <app_bt_gatt_callback+0x84>)
  212fb8:	4608      	mov	r0, r1
  212fba:	47a8      	blx	r5
  212fbc:	e00d      	b.n	212fda <app_bt_gatt_callback+0x3a>
  212fbe:	68a6      	ldr	r6, [r4, #8]
  212fc0:	f8d4 8000 	ldr.w	r8, [r4]
  212fc4:	f8b4 9006 	ldrh.w	r9, [r4, #6]
  212fc8:	4f17      	ldr	r7, [pc, #92]	@ (213028 <app_bt_gatt_callback+0x88>)
  212fca:	b146      	cbz	r6, 212fde <app_bt_gatt_callback+0x3e>
  212fcc:	4643      	mov	r3, r8
  212fce:	4a17      	ldr	r2, [pc, #92]	@ (21302c <app_bt_gatt_callback+0x8c>)
  212fd0:	f8cd 9000 	str.w	r9, [sp]
  212fd4:	47a8      	blx	r5
  212fd6:	88e3      	ldrh	r3, [r4, #6]
  212fd8:	803b      	strh	r3, [r7, #0]
  212fda:	2000      	movs	r0, #0
  212fdc:	e01c      	b.n	213018 <app_bt_gatt_callback+0x78>
  212fde:	4b14      	ldr	r3, [pc, #80]	@ (213030 <app_bt_gatt_callback+0x90>)
  212fe0:	89a0      	ldrh	r0, [r4, #12]
  212fe2:	4798      	blx	r3
  212fe4:	4a13      	ldr	r2, [pc, #76]	@ (213034 <app_bt_gatt_callback+0x94>)
  212fe6:	e9cd 9000 	strd	r9, r0, [sp]
  212fea:	4643      	mov	r3, r8
  212fec:	4631      	mov	r1, r6
  212fee:	4630      	mov	r0, r6
  212ff0:	47a8      	blx	r5
  212ff2:	803e      	strh	r6, [r7, #0]
  212ff4:	e7f1      	b.n	212fda <app_bt_gatt_callback+0x3a>
  212ff6:	78e3      	ldrb	r3, [r4, #3]
  212ff8:	b123      	cbz	r3, 213004 <app_bt_gatt_callback+0x64>
  212ffa:	f103 0273 	add.w	r2, r3, #115	@ 0x73
  212ffe:	b2d2      	uxtb	r2, r2
  213000:	2a01      	cmp	r2, #1
  213002:	d804      	bhi.n	21300e <app_bt_gatt_callback+0x6e>
  213004:	2100      	movs	r1, #0
  213006:	4a0c      	ldr	r2, [pc, #48]	@ (213038 <app_bt_gatt_callback+0x98>)
  213008:	4608      	mov	r0, r1
  21300a:	47a8      	blx	r5
  21300c:	e7e5      	b.n	212fda <app_bt_gatt_callback+0x3a>
  21300e:	2100      	movs	r1, #0
  213010:	4a0a      	ldr	r2, [pc, #40]	@ (21303c <app_bt_gatt_callback+0x9c>)
  213012:	4608      	mov	r0, r1
  213014:	47a8      	blx	r5
  213016:	2085      	movs	r0, #133	@ 0x85
  213018:	b003      	add	sp, #12
  21301a:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
  21301e:	bf00      	nop
  213020:	00033c81 	.word	0x00033c81
  213024:	00213908 	.word	0x00213908
  213028:	002143a8 	.word	0x002143a8
  21302c:	0021384c 	.word	0x0021384c
  213030:	00213111 	.word	0x00213111
  213034:	00213878 	.word	0x00213878
  213038:	002138b8 	.word	0x002138b8
  21303c:	002138e0 	.word	0x002138e0

00213040 <scanCallback>:
  213040:	b570      	push	{r4, r5, r6, lr}
  213042:	b08a      	sub	sp, #40	@ 0x28
  213044:	4b16      	ldr	r3, [pc, #88]	@ (2130a0 <scanCallback+0x60>)
  213046:	4606      	mov	r6, r0
  213048:	f10d 020b 	add.w	r2, sp, #11
  21304c:	4608      	mov	r0, r1
  21304e:	2109      	movs	r1, #9
  213050:	4798      	blx	r3
  213052:	4605      	mov	r5, r0
  213054:	b308      	cbz	r0, 21309a <scanCallback+0x5a>
  213056:	4813      	ldr	r0, [pc, #76]	@ (2130a4 <scanCallback+0x64>)
  213058:	4b13      	ldr	r3, [pc, #76]	@ (2130a8 <scanCallback+0x68>)
  21305a:	f89d 400b 	ldrb.w	r4, [sp, #11]
  21305e:	4798      	blx	r3
  213060:	4284      	cmp	r4, r0
  213062:	d11a      	bne.n	21309a <scanCallback+0x5a>
  213064:	f89d 200b 	ldrb.w	r2, [sp, #11]
  213068:	480e      	ldr	r0, [pc, #56]	@ (2130a4 <scanCallback+0x64>)
  21306a:	4b10      	ldr	r3, [pc, #64]	@ (2130ac <scanCallback+0x6c>)
  21306c:	4629      	mov	r1, r5
  21306e:	4798      	blx	r3
  213070:	4604      	mov	r4, r0
  213072:	b990      	cbnz	r0, 21309a <scanCallback+0x5a>
  213074:	f89d 200b 	ldrb.w	r2, [sp, #11]
  213078:	4b0d      	ldr	r3, [pc, #52]	@ (2130b0 <scanCallback+0x70>)
  21307a:	4629      	mov	r1, r5
  21307c:	a803      	add	r0, sp, #12
  21307e:	4798      	blx	r3
  213080:	f89d 300b 	ldrb.w	r3, [sp, #11]
  213084:	4a0b      	ldr	r2, [pc, #44]	@ (2130b4 <scanCallback+0x74>)
  213086:	3328      	adds	r3, #40	@ 0x28
  213088:	446b      	add	r3, sp
  21308a:	4621      	mov	r1, r4
  21308c:	f803 4c1c 	strb.w	r4, [r3, #-28]
  213090:	4620      	mov	r0, r4
  213092:	9600      	str	r6, [sp, #0]
  213094:	4c08      	ldr	r4, [pc, #32]	@ (2130b8 <scanCallback+0x78>)
  213096:	ab03      	add	r3, sp, #12
  213098:	47a0      	blx	r4
  21309a:	b00a      	add	sp, #40	@ 0x28
  21309c:	bd70      	pop	{r4, r5, r6, pc}
  21309e:	bf00      	nop
  2130a0:	000fb0fd 	.word	0x000fb0fd
  2130a4:	0021392a 	.word	0x0021392a
  2130a8:	000566c1 	.word	0x000566c1
  2130ac:	000a3fdf 	.word	0x000a3fdf
  2130b0:	0009d55b 	.word	0x0009d55b
  2130b4:	00213936 	.word	0x00213936
  2130b8:	00033c81 	.word	0x00033c81

002130bc <application_start>:
  2130bc:	b510      	push	{r4, lr}
  2130be:	4b07      	ldr	r3, [pc, #28]	@ (2130dc <application_start+0x20>)
  2130c0:	2004      	movs	r0, #4
  2130c2:	4798      	blx	r3
  2130c4:	2100      	movs	r1, #0
  2130c6:	4a06      	ldr	r2, [pc, #24]	@ (2130e0 <application_start+0x24>)
  2130c8:	4b06      	ldr	r3, [pc, #24]	@ (2130e4 <application_start+0x28>)
  2130ca:	4608      	mov	r0, r1
  2130cc:	4798      	blx	r3
  2130ce:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  2130d2:	4a05      	ldr	r2, [pc, #20]	@ (2130e8 <application_start+0x2c>)
  2130d4:	4905      	ldr	r1, [pc, #20]	@ (2130ec <application_start+0x30>)
  2130d6:	4806      	ldr	r0, [pc, #24]	@ (2130f0 <application_start+0x34>)
  2130d8:	4b06      	ldr	r3, [pc, #24]	@ (2130f4 <application_start+0x38>)
  2130da:	4718      	bx	r3
  2130dc:	00037a25 	.word	0x00037a25
  2130e0:	00213960 	.word	0x00213960
  2130e4:	00033c81 	.word	0x00033c81
  2130e8:	0021325c 	.word	0x0021325c
  2130ec:	0021326c 	.word	0x0021326c
  2130f0:	00212f05 	.word	0x00212f05
  2130f4:	00277899 	.word	0x00277899

002130f8 <get_bt_event_name>:
  2130f8:	2820      	cmp	r0, #32
  2130fa:	bf9a      	itte	ls
  2130fc:	4b02      	ldrls	r3, [pc, #8]	@ (213108 <get_bt_event_name+0x10>)
  2130fe:	f853 0020 	ldrls.w	r0, [r3, r0, lsl #2]
  213102:	4802      	ldrhi	r0, [pc, #8]	@ (21310c <get_bt_event_name+0x14>)
  213104:	4770      	bx	lr
  213106:	bf00      	nop
  213108:	002132e4 	.word	0x002132e4
  21310c:	00213977 	.word	0x00213977

00213110 <get_bt_gatt_disconn_reason_name>:
  213110:	2816      	cmp	r0, #22
  213112:	4602      	mov	r2, r0
  213114:	d01b      	beq.n	21314e <get_bt_gatt_disconn_reason_name+0x3e>
  213116:	d80f      	bhi.n	213138 <get_bt_gatt_disconn_reason_name+0x28>
  213118:	2808      	cmp	r0, #8
  21311a:	d01a      	beq.n	213152 <get_bt_gatt_disconn_reason_name+0x42>
  21311c:	d806      	bhi.n	21312c <get_bt_gatt_disconn_reason_name+0x1c>
  21311e:	b1d0      	cbz	r0, 213156 <get_bt_gatt_disconn_reason_name+0x46>
  213120:	4b10      	ldr	r3, [pc, #64]	@ (213164 <get_bt_gatt_disconn_reason_name+0x54>)
  213122:	4811      	ldr	r0, [pc, #68]	@ (213168 <get_bt_gatt_disconn_reason_name+0x58>)
  213124:	2a01      	cmp	r2, #1
  213126:	bf18      	it	ne
  213128:	4618      	movne	r0, r3
  21312a:	4770      	bx	lr
  21312c:	4b0d      	ldr	r3, [pc, #52]	@ (213164 <get_bt_gatt_disconn_reason_name+0x54>)
  21312e:	480f      	ldr	r0, [pc, #60]	@ (21316c <get_bt_gatt_disconn_reason_name+0x5c>)
  213130:	2a13      	cmp	r2, #19
  213132:	bf18      	it	ne
  213134:	4618      	movne	r0, r3
  213136:	4770      	bx	lr
  213138:	283e      	cmp	r0, #62	@ 0x3e
  21313a:	d00e      	beq.n	21315a <get_bt_gatt_disconn_reason_name+0x4a>
  21313c:	f5b0 7f80 	cmp.w	r0, #256	@ 0x100
  213140:	d00d      	beq.n	21315e <get_bt_gatt_disconn_reason_name+0x4e>
  213142:	4b08      	ldr	r3, [pc, #32]	@ (213164 <get_bt_gatt_disconn_reason_name+0x54>)
  213144:	480a      	ldr	r0, [pc, #40]	@ (213170 <get_bt_gatt_disconn_reason_name+0x60>)
  213146:	2a22      	cmp	r2, #34	@ 0x22
  213148:	bf18      	it	ne
  21314a:	4618      	movne	r0, r3
  21314c:	4770      	bx	lr
  21314e:	4809      	ldr	r0, [pc, #36]	@ (213174 <get_bt_gatt_disconn_reason_name+0x64>)
  213150:	4770      	bx	lr
  213152:	4809      	ldr	r0, [pc, #36]	@ (213178 <get_bt_gatt_disconn_reason_name+0x68>)
  213154:	4770      	bx	lr
  213156:	4809      	ldr	r0, [pc, #36]	@ (21317c <get_bt_gatt_disconn_reason_name+0x6c>)
  213158:	4770      	bx	lr
  21315a:	4809      	ldr	r0, [pc, #36]	@ (213180 <get_bt_gatt_disconn_reason_name+0x70>)
  21315c:	4770      	bx	lr
  21315e:	4809      	ldr	r0, [pc, #36]	@ (213184 <get_bt_gatt_disconn_reason_name+0x74>)
  213160:	4770      	bx	lr
  213162:	bf00      	nop
  213164:	00213a53 	.word	0x00213a53
  213168:	002139ae 	.word	0x002139ae
  21316c:	002139d6 	.word	0x002139d6
  213170:	00213a2c 	.word	0x00213a2c
  213174:	002139f4 	.word	0x002139f4
  213178:	002139c4 	.word	0x002139c4
  21317c:	0021399c 	.word	0x0021399c
  213180:	00213a13 	.word	0x00213a13
  213184:	00213a42 	.word	0x00213a42

00213188 <install_libs>:
  213188:	4770      	bx	lr

0021318a <wiced_pre_init>:
  21318a:	4770      	bx	lr

0021318c <wiced_platform_default_lpo_init>:
  21318c:	4a03      	ldr	r2, [pc, #12]	@ (21319c <wiced_platform_default_lpo_init+0x10>)
  21318e:	6813      	ldr	r3, [r2, #0]
  213190:	f023 0301 	bic.w	r3, r3, #1
  213194:	f043 0306 	orr.w	r3, r3, #6
  213198:	6013      	str	r3, [r2, #0]
  21319a:	4770      	bx	lr
  21319c:	0028067c 	.word	0x0028067c

002131a0 <wiced_platform_init>:
  2131a0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2131a2:	4b23      	ldr	r3, [pc, #140]	@ (213230 <wiced_platform_init+0x90>)
  2131a4:	4c23      	ldr	r4, [pc, #140]	@ (213234 <wiced_platform_init+0x94>)
  2131a6:	4e24      	ldr	r6, [pc, #144]	@ (213238 <wiced_platform_init+0x98>)
  2131a8:	4f24      	ldr	r7, [pc, #144]	@ (21323c <wiced_platform_init+0x9c>)
  2131aa:	4798      	blx	r3
  2131ac:	2500      	movs	r5, #0
  2131ae:	6833      	ldr	r3, [r6, #0]
  2131b0:	42ab      	cmp	r3, r5
  2131b2:	f104 0402 	add.w	r4, r4, #2
  2131b6:	d81b      	bhi.n	2131f0 <wiced_platform_init+0x50>
  2131b8:	4c21      	ldr	r4, [pc, #132]	@ (213240 <wiced_platform_init+0xa0>)
  2131ba:	4e22      	ldr	r6, [pc, #136]	@ (213244 <wiced_platform_init+0xa4>)
  2131bc:	4f22      	ldr	r7, [pc, #136]	@ (213248 <wiced_platform_init+0xa8>)
  2131be:	2500      	movs	r5, #0
  2131c0:	6833      	ldr	r3, [r6, #0]
  2131c2:	42ab      	cmp	r3, r5
  2131c4:	f104 040c 	add.w	r4, r4, #12
  2131c8:	d819      	bhi.n	2131fe <wiced_platform_init+0x5e>
  2131ca:	4c20      	ldr	r4, [pc, #128]	@ (21324c <wiced_platform_init+0xac>)
  2131cc:	4e20      	ldr	r6, [pc, #128]	@ (213250 <wiced_platform_init+0xb0>)
  2131ce:	4f1e      	ldr	r7, [pc, #120]	@ (213248 <wiced_platform_init+0xa8>)
  2131d0:	2500      	movs	r5, #0
  2131d2:	6833      	ldr	r3, [r6, #0]
  2131d4:	42ab      	cmp	r3, r5
  2131d6:	f104 0410 	add.w	r4, r4, #16
  2131da:	d818      	bhi.n	21320e <wiced_platform_init+0x6e>
  2131dc:	4c1d      	ldr	r4, [pc, #116]	@ (213254 <wiced_platform_init+0xb4>)
  2131de:	4e1e      	ldr	r6, [pc, #120]	@ (213258 <wiced_platform_init+0xb8>)
  2131e0:	4f19      	ldr	r7, [pc, #100]	@ (213248 <wiced_platform_init+0xa8>)
  2131e2:	2500      	movs	r5, #0
  2131e4:	6833      	ldr	r3, [r6, #0]
  2131e6:	42ab      	cmp	r3, r5
  2131e8:	f104 040c 	add.w	r4, r4, #12
  2131ec:	d817      	bhi.n	21321e <wiced_platform_init+0x7e>
  2131ee:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2131f0:	f814 1c01 	ldrb.w	r1, [r4, #-1]
  2131f4:	f814 0c02 	ldrb.w	r0, [r4, #-2]
  2131f8:	47b8      	blx	r7
  2131fa:	3501      	adds	r5, #1
  2131fc:	e7d7      	b.n	2131ae <wiced_platform_init+0xe>
  2131fe:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  213202:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  213206:	7818      	ldrb	r0, [r3, #0]
  213208:	47b8      	blx	r7
  21320a:	3501      	adds	r5, #1
  21320c:	e7d8      	b.n	2131c0 <wiced_platform_init+0x20>
  21320e:	f854 3c10 	ldr.w	r3, [r4, #-16]
  213212:	e954 1203 	ldrd	r1, r2, [r4, #-12]
  213216:	7818      	ldrb	r0, [r3, #0]
  213218:	47b8      	blx	r7
  21321a:	3501      	adds	r5, #1
  21321c:	e7d9      	b.n	2131d2 <wiced_platform_init+0x32>
  21321e:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  213222:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  213226:	7818      	ldrb	r0, [r3, #0]
  213228:	47b8      	blx	r7
  21322a:	3501      	adds	r5, #1
  21322c:	e7da      	b.n	2131e4 <wiced_platform_init+0x44>
  21322e:	bf00      	nop
  213230:	00054c95 	.word	0x00054c95
  213234:	002137b8 	.word	0x002137b8
  213238:	002137b4 	.word	0x002137b4
  21323c:	00054bc3 	.word	0x00054bc3
  213240:	002137a8 	.word	0x002137a8
  213244:	002137a4 	.word	0x002137a4
  213248:	000549b1 	.word	0x000549b1
  21324c:	00213794 	.word	0x00213794
  213250:	00213790 	.word	0x00213790
  213254:	00213790 	.word	0x00213790
  213258:	0021378c 	.word	0x0021378c

Disassembly of section .setup:

002143ac <spar_crt_setup>:
  2143ac:	4911      	ldr	r1, [pc, #68]	@ (2143f4 <spar_crt_setup+0x48>)
  2143ae:	4b12      	ldr	r3, [pc, #72]	@ (2143f8 <spar_crt_setup+0x4c>)
  2143b0:	428b      	cmp	r3, r1
  2143b2:	b510      	push	{r4, lr}
  2143b4:	d003      	beq.n	2143be <spar_crt_setup+0x12>
  2143b6:	4618      	mov	r0, r3
  2143b8:	4a10      	ldr	r2, [pc, #64]	@ (2143fc <spar_crt_setup+0x50>)
  2143ba:	4b11      	ldr	r3, [pc, #68]	@ (214400 <spar_crt_setup+0x54>)
  2143bc:	4798      	blx	r3
  2143be:	4a11      	ldr	r2, [pc, #68]	@ (214404 <spar_crt_setup+0x58>)
  2143c0:	4b11      	ldr	r3, [pc, #68]	@ (214408 <spar_crt_setup+0x5c>)
  2143c2:	4812      	ldr	r0, [pc, #72]	@ (21440c <spar_crt_setup+0x60>)
  2143c4:	2100      	movs	r1, #0
  2143c6:	4798      	blx	r3
  2143c8:	4b11      	ldr	r3, [pc, #68]	@ (214410 <spar_crt_setup+0x64>)
  2143ca:	4a12      	ldr	r2, [pc, #72]	@ (214414 <spar_crt_setup+0x68>)
  2143cc:	f023 030f 	bic.w	r3, r3, #15
  2143d0:	6013      	str	r3, [r2, #0]
  2143d2:	4b11      	ldr	r3, [pc, #68]	@ (214418 <spar_crt_setup+0x6c>)
  2143d4:	4798      	blx	r3
  2143d6:	b910      	cbnz	r0, 2143de <spar_crt_setup+0x32>
  2143d8:	4b10      	ldr	r3, [pc, #64]	@ (21441c <spar_crt_setup+0x70>)
  2143da:	4a11      	ldr	r2, [pc, #68]	@ (214420 <spar_crt_setup+0x74>)
  2143dc:	601a      	str	r2, [r3, #0]
  2143de:	4b11      	ldr	r3, [pc, #68]	@ (214424 <spar_crt_setup+0x78>)
  2143e0:	4798      	blx	r3
  2143e2:	4b11      	ldr	r3, [pc, #68]	@ (214428 <spar_crt_setup+0x7c>)
  2143e4:	4798      	blx	r3
  2143e6:	4b11      	ldr	r3, [pc, #68]	@ (21442c <spar_crt_setup+0x80>)
  2143e8:	4a11      	ldr	r2, [pc, #68]	@ (214430 <spar_crt_setup+0x84>)
  2143ea:	601a      	str	r2, [r3, #0]
  2143ec:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  2143f0:	4b10      	ldr	r3, [pc, #64]	@ (214434 <spar_crt_setup+0x88>)
  2143f2:	4718      	bx	r3
  2143f4:	002143a0 	.word	0x002143a0
  2143f8:	002143a0 	.word	0x002143a0
  2143fc:	00000008 	.word	0x00000008
  214400:	000130a5 	.word	0x000130a5
  214404:	00000002 	.word	0x00000002
  214408:	000130b5 	.word	0x000130b5
  21440c:	002143a8 	.word	0x002143a8
  214410:	002143ca 	.word	0x002143ca
  214414:	00200c6c 	.word	0x00200c6c
  214418:	000fc1e1 	.word	0x000fc1e1
  21441c:	00280684 	.word	0x00280684
  214420:	002837c0 	.word	0x002837c0
  214424:	00213189 	.word	0x00213189
  214428:	0021318b 	.word	0x0021318b
  21442c:	002024f4 	.word	0x002024f4
  214430:	00212eed 	.word	0x00212eed
  214434:	0021318d 	.word	0x0021318d
