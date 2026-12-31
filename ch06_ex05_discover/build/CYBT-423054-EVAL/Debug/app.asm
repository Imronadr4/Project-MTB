
C:/Users/andriansyah/Documents/Lev3/Type2/ch06_ex05_discover/build/CYBT-423054-EVAL/Debug/app.elf:     file format elf32-littlearm


Disassembly of section .text:

00212eec <application_start_internal>:
  212eec:	b510      	push	{r4, lr}
  212eee:	4b03      	ldr	r3, [pc, #12]	@ (212efc <application_start_internal+0x10>)
  212ef0:	4798      	blx	r3
  212ef2:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  212ef6:	4b02      	ldr	r3, [pc, #8]	@ (212f00 <application_start_internal+0x14>)
  212ef8:	4718      	bx	r3
  212efa:	bf00      	nop
  212efc:	00213799 	.word	0x00213799
  212f00:	00213315 	.word	0x00213315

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
  212f94:	002136f1 	.word	0x002136f1
  212f98:	00033c81 	.word	0x00033c81
  212f9c:	00213e58 	.word	0x00213e58
  212fa0:	0006d13d 	.word	0x0006d13d
  212fa4:	00213e7e 	.word	0x00213e7e
  212fa8:	002134e5 	.word	0x002134e5
  212fac:	00039a41 	.word	0x00039a41
  212fb0:	00039a67 	.word	0x00039a67
  212fb4:	000399fd 	.word	0x000399fd
  212fb8:	00213ea5 	.word	0x00213ea5
  212fbc:	00213ec7 	.word	0x00213ec7
  212fc0:	00212fd5 	.word	0x00212fd5
  212fc4:	0006d6a9 	.word	0x0006d6a9
  212fc8:	00213ee9 	.word	0x00213ee9
  212fcc:	00213efd 	.word	0x00213efd
  212fd0:	00213f13 	.word	0x00213f13

00212fd4 <app_bt_gatt_callback>:
  212fd4:	e92d 43f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
  212fd8:	460c      	mov	r4, r1
  212fda:	2100      	movs	r1, #0
  212fdc:	4603      	mov	r3, r0
  212fde:	460e      	mov	r6, r1
  212fe0:	2803      	cmp	r0, #3
  212fe2:	f200 8110 	bhi.w	213206 <app_bt_gatt_callback+0x232>
  212fe6:	e8df f010 	tbh	[pc, r0, lsl #1]
  212fea:	0004      	.short	0x0004
  212fec:	005d002c 	.word	0x005d002c
  212ff0:	00e9      	.short	0x00e9
  212ff2:	68a5      	ldr	r5, [r4, #8]
  212ff4:	f8d4 8000 	ldr.w	r8, [r4]
  212ff8:	f8b4 9006 	ldrh.w	r9, [r4, #6]
  212ffc:	4f85      	ldr	r7, [pc, #532]	@ (213214 <app_bt_gatt_callback+0x240>)
  212ffe:	4e86      	ldr	r6, [pc, #536]	@ (213218 <app_bt_gatt_callback+0x244>)
  213000:	b19d      	cbz	r5, 21302a <app_bt_gatt_callback+0x56>
  213002:	2100      	movs	r1, #0
  213004:	4a85      	ldr	r2, [pc, #532]	@ (21321c <app_bt_gatt_callback+0x248>)
  213006:	f8cd 9000 	str.w	r9, [sp]
  21300a:	4643      	mov	r3, r8
  21300c:	4608      	mov	r0, r1
  21300e:	47b8      	blx	r7
  213010:	88e3      	ldrh	r3, [r4, #6]
  213012:	8033      	strh	r3, [r6, #0]
  213014:	2300      	movs	r3, #0
  213016:	9300      	str	r3, [sp, #0]
  213018:	7921      	ldrb	r1, [r4, #4]
  21301a:	6820      	ldr	r0, [r4, #0]
  21301c:	4c80      	ldr	r4, [pc, #512]	@ (213220 <app_bt_gatt_callback+0x24c>)
  21301e:	2202      	movs	r2, #2
  213020:	47a0      	blx	r4
  213022:	2000      	movs	r0, #0
  213024:	b003      	add	sp, #12
  213026:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
  21302a:	4b7e      	ldr	r3, [pc, #504]	@ (213224 <app_bt_gatt_callback+0x250>)
  21302c:	89a0      	ldrh	r0, [r4, #12]
  21302e:	4798      	blx	r3
  213030:	4a7d      	ldr	r2, [pc, #500]	@ (213228 <app_bt_gatt_callback+0x254>)
  213032:	e9cd 9000 	strd	r9, r0, [sp]
  213036:	4643      	mov	r3, r8
  213038:	4629      	mov	r1, r5
  21303a:	4628      	mov	r0, r5
  21303c:	47b8      	blx	r7
  21303e:	8035      	strh	r5, [r6, #0]
  213040:	e7ef      	b.n	213022 <app_bt_gatt_callback+0x4e>
  213042:	78e3      	ldrb	r3, [r4, #3]
  213044:	4d73      	ldr	r5, [pc, #460]	@ (213214 <app_bt_gatt_callback+0x240>)
  213046:	b123      	cbz	r3, 213052 <app_bt_gatt_callback+0x7e>
  213048:	f103 0273 	add.w	r2, r3, #115	@ 0x73
  21304c:	b2d2      	uxtb	r2, r2
  21304e:	2a01      	cmp	r2, #1
  213050:	d822      	bhi.n	213098 <app_bt_gatt_callback+0xc4>
  213052:	2100      	movs	r1, #0
  213054:	4a75      	ldr	r2, [pc, #468]	@ (21322c <app_bt_gatt_callback+0x258>)
  213056:	4608      	mov	r0, r1
  213058:	47a8      	blx	r5
  21305a:	78a3      	ldrb	r3, [r4, #2]
  21305c:	2b02      	cmp	r3, #2
  21305e:	d10f      	bne.n	213080 <app_bt_gatt_callback+0xac>
  213060:	4e6d      	ldr	r6, [pc, #436]	@ (213218 <app_bt_gatt_callback+0x244>)
  213062:	88a2      	ldrh	r2, [r4, #4]
  213064:	88f3      	ldrh	r3, [r6, #6]
  213066:	429a      	cmp	r2, r3
  213068:	d1db      	bne.n	213022 <app_bt_gatt_callback+0x4e>
  21306a:	68e1      	ldr	r1, [r4, #12]
  21306c:	4b70      	ldr	r3, [pc, #448]	@ (213230 <app_bt_gatt_callback+0x25c>)
  21306e:	2201      	movs	r2, #1
  213070:	f106 000a 	add.w	r0, r6, #10
  213074:	4798      	blx	r3
  213076:	2100      	movs	r1, #0
  213078:	8973      	ldrh	r3, [r6, #10]
  21307a:	4a6e      	ldr	r2, [pc, #440]	@ (213234 <app_bt_gatt_callback+0x260>)
  21307c:	4608      	mov	r0, r1
  21307e:	47a8      	blx	r5
  213080:	78a3      	ldrb	r3, [r4, #2]
  213082:	2b06      	cmp	r3, #6
  213084:	d1cd      	bne.n	213022 <app_bt_gatt_callback+0x4e>
  213086:	2100      	movs	r1, #0
  213088:	4a6b      	ldr	r2, [pc, #428]	@ (213238 <app_bt_gatt_callback+0x264>)
  21308a:	4608      	mov	r0, r1
  21308c:	47a8      	blx	r5
  21308e:	88e1      	ldrh	r1, [r4, #6]
  213090:	68e0      	ldr	r0, [r4, #12]
  213092:	4b6a      	ldr	r3, [pc, #424]	@ (21323c <app_bt_gatt_callback+0x268>)
  213094:	4798      	blx	r3
  213096:	e7c4      	b.n	213022 <app_bt_gatt_callback+0x4e>
  213098:	2100      	movs	r1, #0
  21309a:	4a69      	ldr	r2, [pc, #420]	@ (213240 <app_bt_gatt_callback+0x26c>)
  21309c:	4608      	mov	r0, r1
  21309e:	47a8      	blx	r5
  2130a0:	2085      	movs	r0, #133	@ 0x85
  2130a2:	e7bf      	b.n	213024 <app_bt_gatt_callback+0x50>
  2130a4:	78a3      	ldrb	r3, [r4, #2]
  2130a6:	2b02      	cmp	r3, #2
  2130a8:	d10a      	bne.n	2130c0 <app_bt_gatt_callback+0xec>
  2130aa:	4966      	ldr	r1, [pc, #408]	@ (213244 <app_bt_gatt_callback+0x270>)
  2130ac:	8b62      	ldrh	r2, [r4, #26]
  2130ae:	8b23      	ldrh	r3, [r4, #24]
  2130b0:	804a      	strh	r2, [r1, #2]
  2130b2:	800b      	strh	r3, [r1, #0]
  2130b4:	2100      	movs	r1, #0
  2130b6:	9200      	str	r2, [sp, #0]
  2130b8:	4d56      	ldr	r5, [pc, #344]	@ (213214 <app_bt_gatt_callback+0x240>)
  2130ba:	4a63      	ldr	r2, [pc, #396]	@ (213248 <app_bt_gatt_callback+0x274>)
  2130bc:	4608      	mov	r0, r1
  2130be:	47a8      	blx	r5
  2130c0:	78a3      	ldrb	r3, [r4, #2]
  2130c2:	2b04      	cmp	r3, #4
  2130c4:	d149      	bne.n	21315a <app_bt_gatt_callback+0x186>
  2130c6:	4d54      	ldr	r5, [pc, #336]	@ (213218 <app_bt_gatt_callback+0x244>)
  2130c8:	485e      	ldr	r0, [pc, #376]	@ (213244 <app_bt_gatt_callback+0x270>)
  2130ca:	68ea      	ldr	r2, [r5, #12]
  2130cc:	8923      	ldrh	r3, [r4, #8]
  2130ce:	88e1      	ldrh	r1, [r4, #6]
  2130d0:	8840      	ldrh	r0, [r0, #2]
  2130d2:	4e50      	ldr	r6, [pc, #320]	@ (213214 <app_bt_gatt_callback+0x240>)
  2130d4:	eb05 02c2 	add.w	r2, r5, r2, lsl #3
  2130d8:	8213      	strh	r3, [r2, #16]
  2130da:	8291      	strh	r1, [r2, #20]
  2130dc:	8250      	strh	r0, [r2, #18]
  2130de:	89a2      	ldrh	r2, [r4, #12]
  2130e0:	e9cd 1200 	strd	r1, r2, [sp]
  2130e4:	2100      	movs	r1, #0
  2130e6:	4a59      	ldr	r2, [pc, #356]	@ (21324c <app_bt_gatt_callback+0x278>)
  2130e8:	4608      	mov	r0, r1
  2130ea:	47b0      	blx	r6
  2130ec:	68eb      	ldr	r3, [r5, #12]
  2130ee:	b123      	cbz	r3, 2130fa <app_bt_gatt_callback+0x126>
  2130f0:	eb05 02c3 	add.w	r2, r5, r3, lsl #3
  2130f4:	8a51      	ldrh	r1, [r2, #18]
  2130f6:	3901      	subs	r1, #1
  2130f8:	8151      	strh	r1, [r2, #10]
  2130fa:	3301      	adds	r3, #1
  2130fc:	2b09      	cmp	r3, #9
  2130fe:	60eb      	str	r3, [r5, #12]
  213100:	d903      	bls.n	21310a <app_bt_gatt_callback+0x136>
  213102:	2100      	movs	r1, #0
  213104:	4a52      	ldr	r2, [pc, #328]	@ (213250 <app_bt_gatt_callback+0x27c>)
  213106:	4608      	mov	r0, r1
  213108:	47b0      	blx	r6
  21310a:	f104 0810 	add.w	r8, r4, #16
  21310e:	4851      	ldr	r0, [pc, #324]	@ (213254 <app_bt_gatt_callback+0x280>)
  213110:	4f51      	ldr	r7, [pc, #324]	@ (213258 <app_bt_gatt_callback+0x284>)
  213112:	2210      	movs	r2, #16
  213114:	4641      	mov	r1, r8
  213116:	47b8      	blx	r7
  213118:	b918      	cbnz	r0, 213122 <app_bt_gatt_callback+0x14e>
  21311a:	8923      	ldrh	r3, [r4, #8]
  21311c:	806b      	strh	r3, [r5, #2]
  21311e:	88e3      	ldrh	r3, [r4, #6]
  213120:	80eb      	strh	r3, [r5, #6]
  213122:	484e      	ldr	r0, [pc, #312]	@ (21325c <app_bt_gatt_callback+0x288>)
  213124:	2210      	movs	r2, #16
  213126:	4641      	mov	r1, r8
  213128:	47b8      	blx	r7
  21312a:	b928      	cbnz	r0, 213138 <app_bt_gatt_callback+0x164>
  21312c:	8923      	ldrh	r3, [r4, #8]
  21312e:	f8a5 3060 	strh.w	r3, [r5, #96]	@ 0x60
  213132:	88e3      	ldrh	r3, [r4, #6]
  213134:	f8a5 3064 	strh.w	r3, [r5, #100]	@ 0x64
  213138:	2100      	movs	r1, #0
  21313a:	4a49      	ldr	r2, [pc, #292]	@ (213260 <app_bt_gatt_callback+0x28c>)
  21313c:	4608      	mov	r0, r1
  21313e:	47b0      	blx	r6
  213140:	f06f 070e 	mvn.w	r7, #14
  213144:	f104 050f 	add.w	r5, r4, #15
  213148:	1b3f      	subs	r7, r7, r4
  21314a:	89a2      	ldrh	r2, [r4, #12]
  21314c:	197b      	adds	r3, r7, r5
  21314e:	4293      	cmp	r3, r2
  213150:	db26      	blt.n	2131a0 <app_bt_gatt_callback+0x1cc>
  213152:	2100      	movs	r1, #0
  213154:	4a43      	ldr	r2, [pc, #268]	@ (213264 <app_bt_gatt_callback+0x290>)
  213156:	4608      	mov	r0, r1
  213158:	47b0      	blx	r6
  21315a:	78a3      	ldrb	r3, [r4, #2]
  21315c:	2b05      	cmp	r3, #5
  21315e:	f47f af60 	bne.w	213022 <app_bt_gatt_callback+0x4e>
  213162:	88a3      	ldrh	r3, [r4, #4]
  213164:	9300      	str	r3, [sp, #0]
  213166:	2100      	movs	r1, #0
  213168:	8b23      	ldrh	r3, [r4, #24]
  21316a:	4a3f      	ldr	r2, [pc, #252]	@ (213268 <app_bt_gatt_callback+0x294>)
  21316c:	4d29      	ldr	r5, [pc, #164]	@ (213214 <app_bt_gatt_callback+0x240>)
  21316e:	4608      	mov	r0, r1
  213170:	47a8      	blx	r5
  213172:	f06f 0706 	mvn.w	r7, #6
  213176:	1de6      	adds	r6, r4, #7
  213178:	1b3f      	subs	r7, r7, r4
  21317a:	88a2      	ldrh	r2, [r4, #4]
  21317c:	19bb      	adds	r3, r7, r6
  21317e:	429a      	cmp	r2, r3
  213180:	dc15      	bgt.n	2131ae <app_bt_gatt_callback+0x1da>
  213182:	2100      	movs	r1, #0
  213184:	4a37      	ldr	r2, [pc, #220]	@ (213264 <app_bt_gatt_callback+0x290>)
  213186:	4608      	mov	r0, r1
  213188:	47a8      	blx	r5
  21318a:	8922      	ldrh	r2, [r4, #8]
  21318c:	f642 1302 	movw	r3, #10498	@ 0x2902
  213190:	429a      	cmp	r2, r3
  213192:	f47f af46 	bne.w	213022 <app_bt_gatt_callback+0x4e>
  213196:	4b20      	ldr	r3, [pc, #128]	@ (213218 <app_bt_gatt_callback+0x244>)
  213198:	8b22      	ldrh	r2, [r4, #24]
  21319a:	f8a3 2066 	strh.w	r2, [r3, #102]	@ 0x66
  21319e:	e740      	b.n	213022 <app_bt_gatt_callback+0x4e>
  2131a0:	2100      	movs	r1, #0
  2131a2:	f815 3f01 	ldrb.w	r3, [r5, #1]!
  2131a6:	4a31      	ldr	r2, [pc, #196]	@ (21326c <app_bt_gatt_callback+0x298>)
  2131a8:	4608      	mov	r0, r1
  2131aa:	47b0      	blx	r6
  2131ac:	e7cd      	b.n	21314a <app_bt_gatt_callback+0x176>
  2131ae:	2100      	movs	r1, #0
  2131b0:	f816 3f01 	ldrb.w	r3, [r6, #1]!
  2131b4:	4a2d      	ldr	r2, [pc, #180]	@ (21326c <app_bt_gatt_callback+0x298>)
  2131b6:	4608      	mov	r0, r1
  2131b8:	47a8      	blx	r5
  2131ba:	e7de      	b.n	21317a <app_bt_gatt_callback+0x1a6>
  2131bc:	78a3      	ldrb	r3, [r4, #2]
  2131be:	2b04      	cmp	r3, #4
  2131c0:	f47f af2f 	bne.w	213022 <app_bt_gatt_callback+0x4e>
  2131c4:	4a14      	ldr	r2, [pc, #80]	@ (213218 <app_bt_gatt_callback+0x244>)
  2131c6:	68d0      	ldr	r0, [r2, #12]
  2131c8:	f8b2 c002 	ldrh.w	ip, [r2, #2]
  2131cc:	f8b2 e060 	ldrh.w	lr, [r2, #96]	@ 0x60
  2131d0:	f102 0310 	add.w	r3, r2, #16
  2131d4:	eb03 04c0 	add.w	r4, r3, r0, lsl #3
  2131d8:	2000      	movs	r0, #0
  2131da:	4605      	mov	r5, r0
  2131dc:	42a3      	cmp	r3, r4
  2131de:	d107      	bne.n	2131f0 <app_bt_gatt_callback+0x21c>
  2131e0:	b108      	cbz	r0, 2131e6 <app_bt_gatt_callback+0x212>
  2131e2:	f8a2 6062 	strh.w	r6, [r2, #98]	@ 0x62
  2131e6:	2d00      	cmp	r5, #0
  2131e8:	f43f af1b 	beq.w	213022 <app_bt_gatt_callback+0x4e>
  2131ec:	8091      	strh	r1, [r2, #4]
  2131ee:	e718      	b.n	213022 <app_bt_gatt_callback+0x4e>
  2131f0:	881f      	ldrh	r7, [r3, #0]
  2131f2:	4567      	cmp	r7, ip
  2131f4:	bf04      	itt	eq
  2131f6:	8859      	ldrheq	r1, [r3, #2]
  2131f8:	2501      	moveq	r5, #1
  2131fa:	4577      	cmp	r7, lr
  2131fc:	bf04      	itt	eq
  2131fe:	885e      	ldrheq	r6, [r3, #2]
  213200:	2001      	moveq	r0, #1
  213202:	3308      	adds	r3, #8
  213204:	e7ea      	b.n	2131dc <app_bt_gatt_callback+0x208>
  213206:	2100      	movs	r1, #0
  213208:	9000      	str	r0, [sp, #0]
  21320a:	4a19      	ldr	r2, [pc, #100]	@ (213270 <app_bt_gatt_callback+0x29c>)
  21320c:	4c01      	ldr	r4, [pc, #4]	@ (213214 <app_bt_gatt_callback+0x240>)
  21320e:	4608      	mov	r0, r1
  213210:	47a0      	blx	r4
  213212:	e706      	b.n	213022 <app_bt_gatt_callback+0x4e>
  213214:	00033c81 	.word	0x00033c81
  213218:	00214d64 	.word	0x00214d64
  21321c:	00213f28 	.word	0x00213f28
  213220:	0006d1c5 	.word	0x0006d1c5
  213224:	00213709 	.word	0x00213709
  213228:	00213f54 	.word	0x00213f54
  21322c:	00213f94 	.word	0x00213f94
  213230:	0009d55b 	.word	0x0009d55b
  213234:	00213fbc 	.word	0x00213fbc
  213238:	00213fcf 	.word	0x00213fcf
  21323c:	00037a87 	.word	0x00037a87
  213240:	00213fe4 	.word	0x00213fe4
  213244:	00214d58 	.word	0x00214d58
  213248:	0021400c 	.word	0x0021400c
  21324c:	00214031 	.word	0x00214031
  213250:	0021405c 	.word	0x0021405c
  213254:	002138c4 	.word	0x002138c4
  213258:	000a3fdf 	.word	0x000a3fdf
  21325c:	002138d4 	.word	0x002138d4
  213260:	002140a7 	.word	0x002140a7
  213264:	00214143 	.word	0x00214143
  213268:	002140b3 	.word	0x002140b3
  21326c:	002140ad 	.word	0x002140ad
  213270:	002140d7 	.word	0x002140d7

00213274 <scanCallback>:
  213274:	b570      	push	{r4, r5, r6, lr}
  213276:	b08a      	sub	sp, #40	@ 0x28
  213278:	4b1c      	ldr	r3, [pc, #112]	@ (2132ec <scanCallback+0x78>)
  21327a:	4605      	mov	r5, r0
  21327c:	f10d 020b 	add.w	r2, sp, #11
  213280:	4608      	mov	r0, r1
  213282:	2109      	movs	r1, #9
  213284:	4798      	blx	r3
  213286:	4606      	mov	r6, r0
  213288:	2800      	cmp	r0, #0
  21328a:	d02c      	beq.n	2132e6 <scanCallback+0x72>
  21328c:	4818      	ldr	r0, [pc, #96]	@ (2132f0 <scanCallback+0x7c>)
  21328e:	4b19      	ldr	r3, [pc, #100]	@ (2132f4 <scanCallback+0x80>)
  213290:	f89d 400b 	ldrb.w	r4, [sp, #11]
  213294:	4798      	blx	r3
  213296:	4284      	cmp	r4, r0
  213298:	d125      	bne.n	2132e6 <scanCallback+0x72>
  21329a:	f89d 200b 	ldrb.w	r2, [sp, #11]
  21329e:	4814      	ldr	r0, [pc, #80]	@ (2132f0 <scanCallback+0x7c>)
  2132a0:	4b15      	ldr	r3, [pc, #84]	@ (2132f8 <scanCallback+0x84>)
  2132a2:	4631      	mov	r1, r6
  2132a4:	4798      	blx	r3
  2132a6:	4604      	mov	r4, r0
  2132a8:	b9e8      	cbnz	r0, 2132e6 <scanCallback+0x72>
  2132aa:	4631      	mov	r1, r6
  2132ac:	f89d 200b 	ldrb.w	r2, [sp, #11]
  2132b0:	4b12      	ldr	r3, [pc, #72]	@ (2132fc <scanCallback+0x88>)
  2132b2:	4e13      	ldr	r6, [pc, #76]	@ (213300 <scanCallback+0x8c>)
  2132b4:	a803      	add	r0, sp, #12
  2132b6:	4798      	blx	r3
  2132b8:	f89d 300b 	ldrb.w	r3, [sp, #11]
  2132bc:	4a11      	ldr	r2, [pc, #68]	@ (213304 <scanCallback+0x90>)
  2132be:	3328      	adds	r3, #40	@ 0x28
  2132c0:	446b      	add	r3, sp
  2132c2:	4621      	mov	r1, r4
  2132c4:	f803 4c1c 	strb.w	r4, [r3, #-28]
  2132c8:	4620      	mov	r0, r4
  2132ca:	9500      	str	r5, [sp, #0]
  2132cc:	ab03      	add	r3, sp, #12
  2132ce:	47b0      	blx	r6
  2132d0:	79a9      	ldrb	r1, [r5, #6]
  2132d2:	2301      	movs	r3, #1
  2132d4:	2202      	movs	r2, #2
  2132d6:	4628      	mov	r0, r5
  2132d8:	4d0b      	ldr	r5, [pc, #44]	@ (213308 <scanCallback+0x94>)
  2132da:	47a8      	blx	r5
  2132dc:	4a0b      	ldr	r2, [pc, #44]	@ (21330c <scanCallback+0x98>)
  2132de:	4b0c      	ldr	r3, [pc, #48]	@ (213310 <scanCallback+0x9c>)
  2132e0:	2101      	movs	r1, #1
  2132e2:	4620      	mov	r0, r4
  2132e4:	4798      	blx	r3
  2132e6:	b00a      	add	sp, #40	@ 0x28
  2132e8:	bd70      	pop	{r4, r5, r6, pc}
  2132ea:	bf00      	nop
  2132ec:	000fb0fd 	.word	0x000fb0fd
  2132f0:	002140f9 	.word	0x002140f9
  2132f4:	000566c1 	.word	0x000566c1
  2132f8:	000a3fdf 	.word	0x000a3fdf
  2132fc:	0009d55b 	.word	0x0009d55b
  213300:	00033c81 	.word	0x00033c81
  213304:	00214105 	.word	0x00214105
  213308:	0006d6c5 	.word	0x0006d6c5
  21330c:	00213275 	.word	0x00213275
  213310:	000fb077 	.word	0x000fb077

00213314 <application_start>:
  213314:	b510      	push	{r4, lr}
  213316:	4b07      	ldr	r3, [pc, #28]	@ (213334 <application_start+0x20>)
  213318:	2004      	movs	r0, #4
  21331a:	4798      	blx	r3
  21331c:	2100      	movs	r1, #0
  21331e:	4a06      	ldr	r2, [pc, #24]	@ (213338 <application_start+0x24>)
  213320:	4b06      	ldr	r3, [pc, #24]	@ (21333c <application_start+0x28>)
  213322:	4608      	mov	r0, r1
  213324:	4798      	blx	r3
  213326:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  21332a:	4a05      	ldr	r2, [pc, #20]	@ (213340 <application_start+0x2c>)
  21332c:	4905      	ldr	r1, [pc, #20]	@ (213344 <application_start+0x30>)
  21332e:	4806      	ldr	r0, [pc, #24]	@ (213348 <application_start+0x34>)
  213330:	4b06      	ldr	r3, [pc, #24]	@ (21334c <application_start+0x38>)
  213332:	4718      	bx	r3
  213334:	00037a25 	.word	0x00037a25
  213338:	0021412f 	.word	0x0021412f
  21333c:	00033c81 	.word	0x00033c81
  213340:	002138f4 	.word	0x002138f4
  213344:	00213904 	.word	0x00213904
  213348:	00212f05 	.word	0x00212f05
  21334c:	00277899 	.word	0x00277899

00213350 <writeAttribute>:
  213350:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  213354:	f8dd a024 	ldr.w	sl, [sp, #36]	@ 0x24
  213358:	f8bd 7020 	ldrh.w	r7, [sp, #32]
  21335c:	460e      	mov	r6, r1
  21335e:	4691      	mov	r9, r2
  213360:	4698      	mov	r8, r3
  213362:	4605      	mov	r5, r0
  213364:	b308      	cbz	r0, 2133aa <writeAttribute+0x5a>
  213366:	b301      	cbz	r1, 2133aa <writeAttribute+0x5a>
  213368:	1df8      	adds	r0, r7, #7
  21336a:	4b11      	ldr	r3, [pc, #68]	@ (2133b0 <writeAttribute+0x60>)
  21336c:	b280      	uxth	r0, r0
  21336e:	4798      	blx	r3
  213370:	4604      	mov	r4, r0
  213372:	b1d0      	cbz	r0, 2133aa <writeAttribute+0x5a>
  213374:	8006      	strh	r6, [r0, #0]
  213376:	f8a0 9002 	strh.w	r9, [r0, #2]
  21337a:	8087      	strh	r7, [r0, #4]
  21337c:	f880 8006 	strb.w	r8, [r0, #6]
  213380:	463a      	mov	r2, r7
  213382:	4651      	mov	r1, sl
  213384:	4b0b      	ldr	r3, [pc, #44]	@ (2133b4 <writeAttribute+0x64>)
  213386:	3007      	adds	r0, #7
  213388:	4798      	blx	r3
  21338a:	4622      	mov	r2, r4
  21338c:	4b0a      	ldr	r3, [pc, #40]	@ (2133b8 <writeAttribute+0x68>)
  21338e:	2102      	movs	r1, #2
  213390:	4628      	mov	r0, r5
  213392:	4798      	blx	r3
  213394:	2100      	movs	r1, #0
  213396:	4603      	mov	r3, r0
  213398:	4d08      	ldr	r5, [pc, #32]	@ (2133bc <writeAttribute+0x6c>)
  21339a:	4a09      	ldr	r2, [pc, #36]	@ (2133c0 <writeAttribute+0x70>)
  21339c:	4608      	mov	r0, r1
  21339e:	47a8      	blx	r5
  2133a0:	4620      	mov	r0, r4
  2133a2:	4b08      	ldr	r3, [pc, #32]	@ (2133c4 <writeAttribute+0x74>)
  2133a4:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  2133a8:	4718      	bx	r3
  2133aa:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  2133ae:	bf00      	nop
  2133b0:	0006412d 	.word	0x0006412d
  2133b4:	0009d55b 	.word	0x0009d55b
  2133b8:	000fb487 	.word	0x000fb487
  2133bc:	00033c81 	.word	0x00033c81
  2133c0:	00214146 	.word	0x00214146
  2133c4:	00064131 	.word	0x00064131

002133c8 <startServiceDiscovery>:
  2133c8:	b510      	push	{r4, lr}
  2133ca:	b086      	sub	sp, #24
  2133cc:	4b0d      	ldr	r3, [pc, #52]	@ (213404 <startServiceDiscovery+0x3c>)
  2133ce:	4c0e      	ldr	r4, [pc, #56]	@ (213408 <startServiceDiscovery+0x40>)
  2133d0:	2218      	movs	r2, #24
  2133d2:	2100      	movs	r1, #0
  2133d4:	4668      	mov	r0, sp
  2133d6:	4798      	blx	r3
  2133d8:	4b0c      	ldr	r3, [pc, #48]	@ (21340c <startServiceDiscovery+0x44>)
  2133da:	9305      	str	r3, [sp, #20]
  2133dc:	2210      	movs	r2, #16
  2133de:	490c      	ldr	r1, [pc, #48]	@ (213410 <startServiceDiscovery+0x48>)
  2133e0:	4b0c      	ldr	r3, [pc, #48]	@ (213414 <startServiceDiscovery+0x4c>)
  2133e2:	f8ad 2000 	strh.w	r2, [sp]
  2133e6:	a801      	add	r0, sp, #4
  2133e8:	4798      	blx	r3
  2133ea:	4b0b      	ldr	r3, [pc, #44]	@ (213418 <startServiceDiscovery+0x50>)
  2133ec:	466a      	mov	r2, sp
  2133ee:	8818      	ldrh	r0, [r3, #0]
  2133f0:	4b0a      	ldr	r3, [pc, #40]	@ (21341c <startServiceDiscovery+0x54>)
  2133f2:	2102      	movs	r1, #2
  2133f4:	4798      	blx	r3
  2133f6:	2100      	movs	r1, #0
  2133f8:	4603      	mov	r3, r0
  2133fa:	4a09      	ldr	r2, [pc, #36]	@ (213420 <startServiceDiscovery+0x58>)
  2133fc:	4608      	mov	r0, r1
  2133fe:	47a0      	blx	r4
  213400:	b006      	add	sp, #24
  213402:	bd10      	pop	{r4, pc}
  213404:	0009d55f 	.word	0x0009d55f
  213408:	00033c81 	.word	0x00033c81
  21340c:	ffff0001 	.word	0xffff0001
  213410:	002138e4 	.word	0x002138e4
  213414:	0009d55b 	.word	0x0009d55b
  213418:	00214d64 	.word	0x00214d64
  21341c:	000fb46b 	.word	0x000fb46b
  213420:	00214160 	.word	0x00214160

00213424 <startCharacteristicDiscovery>:
  213424:	b530      	push	{r4, r5, lr}
  213426:	2400      	movs	r4, #0
  213428:	b087      	sub	sp, #28
  21342a:	4d0e      	ldr	r5, [pc, #56]	@ (213464 <startCharacteristicDiscovery+0x40>)
  21342c:	4b0e      	ldr	r3, [pc, #56]	@ (213468 <startCharacteristicDiscovery+0x44>)
  21342e:	60ec      	str	r4, [r5, #12]
  213430:	4621      	mov	r1, r4
  213432:	2218      	movs	r2, #24
  213434:	4668      	mov	r0, sp
  213436:	4798      	blx	r3
  213438:	4a0c      	ldr	r2, [pc, #48]	@ (21346c <startCharacteristicDiscovery+0x48>)
  21343a:	8828      	ldrh	r0, [r5, #0]
  21343c:	8813      	ldrh	r3, [r2, #0]
  21343e:	3301      	adds	r3, #1
  213440:	f8ad 3014 	strh.w	r3, [sp, #20]
  213444:	8853      	ldrh	r3, [r2, #2]
  213446:	f8ad 3016 	strh.w	r3, [sp, #22]
  21344a:	466a      	mov	r2, sp
  21344c:	4b08      	ldr	r3, [pc, #32]	@ (213470 <startCharacteristicDiscovery+0x4c>)
  21344e:	2104      	movs	r1, #4
  213450:	4798      	blx	r3
  213452:	4621      	mov	r1, r4
  213454:	4603      	mov	r3, r0
  213456:	4a07      	ldr	r2, [pc, #28]	@ (213474 <startCharacteristicDiscovery+0x50>)
  213458:	4620      	mov	r0, r4
  21345a:	4c07      	ldr	r4, [pc, #28]	@ (213478 <startCharacteristicDiscovery+0x54>)
  21345c:	47a0      	blx	r4
  21345e:	b007      	add	sp, #28
  213460:	bd30      	pop	{r4, r5, pc}
  213462:	bf00      	nop
  213464:	00214d64 	.word	0x00214d64
  213468:	0009d55f 	.word	0x0009d55f
  21346c:	00214d58 	.word	0x00214d58
  213470:	000fb46b 	.word	0x000fb46b
  213474:	00214181 	.word	0x00214181
  213478:	00033c81 	.word	0x00033c81

0021347c <startDescriptorDiscovery>:
  21347c:	b530      	push	{r4, r5, lr}
  21347e:	4c13      	ldr	r4, [pc, #76]	@ (2134cc <startDescriptorDiscovery+0x50>)
  213480:	4d13      	ldr	r5, [pc, #76]	@ (2134d0 <startDescriptorDiscovery+0x54>)
  213482:	f8b4 3064 	ldrh.w	r3, [r4, #100]	@ 0x64
  213486:	f8b4 2062 	ldrh.w	r2, [r4, #98]	@ 0x62
  21348a:	b089      	sub	sp, #36	@ 0x24
  21348c:	2100      	movs	r1, #0
  21348e:	9200      	str	r2, [sp, #0]
  213490:	3301      	adds	r3, #1
  213492:	4a10      	ldr	r2, [pc, #64]	@ (2134d4 <POST_INIT_SECTION_IN_SRAM>)
  213494:	4608      	mov	r0, r1
  213496:	47a8      	blx	r5
  213498:	4b0f      	ldr	r3, [pc, #60]	@ (2134d8 <POST_INIT_SECTION_IN_SRAM+0x4>)
  21349a:	2218      	movs	r2, #24
  21349c:	2100      	movs	r1, #0
  21349e:	a802      	add	r0, sp, #8
  2134a0:	4798      	blx	r3
  2134a2:	f8b4 3064 	ldrh.w	r3, [r4, #100]	@ 0x64
  2134a6:	8820      	ldrh	r0, [r4, #0]
  2134a8:	3301      	adds	r3, #1
  2134aa:	f8ad 301c 	strh.w	r3, [sp, #28]
  2134ae:	f8b4 3062 	ldrh.w	r3, [r4, #98]	@ 0x62
  2134b2:	f8ad 301e 	strh.w	r3, [sp, #30]
  2134b6:	aa02      	add	r2, sp, #8
  2134b8:	4b08      	ldr	r3, [pc, #32]	@ (2134dc <POST_INIT_SECTION_IN_SRAM+0x8>)
  2134ba:	2105      	movs	r1, #5
  2134bc:	4798      	blx	r3
  2134be:	2100      	movs	r1, #0
  2134c0:	4603      	mov	r3, r0
  2134c2:	4a07      	ldr	r2, [pc, #28]	@ (2134e0 <POST_INIT_SECTION_IN_SRAM+0xc>)
  2134c4:	4608      	mov	r0, r1
  2134c6:	47a8      	blx	r5
  2134c8:	b009      	add	sp, #36	@ 0x24
  2134ca:	bd30      	pop	{r4, r5, pc}
  2134cc:	00214d64 	.word	0x00214d64
  2134d0:	00033c81 	.word	0x00033c81
  2134d4:	0021419d 	.word	0x0021419d
  2134d8:	0009d55f 	.word	0x0009d55f
  2134dc:	000fb46b 	.word	0x000fb46b
  2134e0:	002141c7 	.word	0x002141c7

002134e4 <uart_rx_callback>:
  2134e4:	b51f      	push	{r0, r1, r2, r3, r4, lr}
  2134e6:	4b66      	ldr	r3, [pc, #408]	@ (213680 <uart_rx_callback+0x19c>)
  2134e8:	f10d 000f 	add.w	r0, sp, #15
  2134ec:	4798      	blx	r3
  2134ee:	4b65      	ldr	r3, [pc, #404]	@ (213684 <uart_rx_callback+0x1a0>)
  2134f0:	4798      	blx	r3
  2134f2:	f89d 300f 	ldrb.w	r3, [sp, #15]
  2134f6:	2b77      	cmp	r3, #119	@ 0x77
  2134f8:	d80b      	bhi.n	213512 <uart_rx_callback+0x2e>
  2134fa:	2b63      	cmp	r3, #99	@ 0x63
  2134fc:	d80f      	bhi.n	21351e <uart_rx_callback+0x3a>
  2134fe:	2b4e      	cmp	r3, #78	@ 0x4e
  213500:	f000 80b3 	beq.w	21366a <uart_rx_callback+0x186>
  213504:	f200 8082 	bhi.w	21360c <uart_rx_callback+0x128>
  213508:	2b31      	cmp	r3, #49	@ 0x31
  21350a:	d837      	bhi.n	21357c <uart_rx_callback+0x98>
  21350c:	2b2f      	cmp	r3, #47	@ 0x2f
  21350e:	f200 808f 	bhi.w	213630 <uart_rx_callback+0x14c>
  213512:	2100      	movs	r1, #0
  213514:	4a5c      	ldr	r2, [pc, #368]	@ (213688 <uart_rx_callback+0x1a4>)
  213516:	4b5d      	ldr	r3, [pc, #372]	@ (21368c <uart_rx_callback+0x1a8>)
  213518:	4608      	mov	r0, r1
  21351a:	4798      	blx	r3
  21351c:	e030      	b.n	213580 <uart_rx_callback+0x9c>
  21351e:	3b64      	subs	r3, #100	@ 0x64
  213520:	2b13      	cmp	r3, #19
  213522:	d8f6      	bhi.n	213512 <uart_rx_callback+0x2e>
  213524:	a201      	add	r2, pc, #4	@ (adr r2, 21352c <uart_rx_callback+0x48>)
  213526:	f852 f023 	ldr.w	pc, [r2, r3, lsl #2]
  21352a:	bf00      	nop
  21352c:	00213627 	.word	0x00213627
  213530:	0021367b 	.word	0x0021367b
  213534:	00213513 	.word	0x00213513
  213538:	00213513 	.word	0x00213513
  21353c:	00213513 	.word	0x00213513
  213540:	00213513 	.word	0x00213513
  213544:	00213513 	.word	0x00213513
  213548:	00213513 	.word	0x00213513
  21354c:	00213513 	.word	0x00213513
  213550:	00213513 	.word	0x00213513
  213554:	0021365b 	.word	0x0021365b
  213558:	00213513 	.word	0x00213513
  21355c:	00213513 	.word	0x00213513
  213560:	00213671 	.word	0x00213671
  213564:	0021364f 	.word	0x0021364f
  213568:	00213619 	.word	0x00213619
  21356c:	00213513 	.word	0x00213513
  213570:	00213513 	.word	0x00213513
  213574:	00213513 	.word	0x00213513
  213578:	00213677 	.word	0x00213677
  21357c:	2b3f      	cmp	r3, #63	@ 0x3f
  21357e:	d1c8      	bne.n	213512 <uart_rx_callback+0x2e>
  213580:	2100      	movs	r1, #0
  213582:	4c42      	ldr	r4, [pc, #264]	@ (21368c <uart_rx_callback+0x1a8>)
  213584:	4a42      	ldr	r2, [pc, #264]	@ (213690 <uart_rx_callback+0x1ac>)
  213586:	4608      	mov	r0, r1
  213588:	47a0      	blx	r4
  21358a:	2100      	movs	r1, #0
  21358c:	4a41      	ldr	r2, [pc, #260]	@ (213694 <uart_rx_callback+0x1b0>)
  21358e:	233f      	movs	r3, #63	@ 0x3f
  213590:	4608      	mov	r0, r1
  213592:	47a0      	blx	r4
  213594:	2100      	movs	r1, #0
  213596:	4a40      	ldr	r2, [pc, #256]	@ (213698 <uart_rx_callback+0x1b4>)
  213598:	2373      	movs	r3, #115	@ 0x73
  21359a:	4608      	mov	r0, r1
  21359c:	47a0      	blx	r4
  21359e:	2100      	movs	r1, #0
  2135a0:	4a3e      	ldr	r2, [pc, #248]	@ (21369c <uart_rx_callback+0x1b8>)
  2135a2:	2353      	movs	r3, #83	@ 0x53
  2135a4:	4608      	mov	r0, r1
  2135a6:	47a0      	blx	r4
  2135a8:	2100      	movs	r1, #0
  2135aa:	4a3d      	ldr	r2, [pc, #244]	@ (2136a0 <uart_rx_callback+0x1bc>)
  2135ac:	2364      	movs	r3, #100	@ 0x64
  2135ae:	4608      	mov	r0, r1
  2135b0:	47a0      	blx	r4
  2135b2:	2100      	movs	r1, #0
  2135b4:	4a3b      	ldr	r2, [pc, #236]	@ (2136a4 <uart_rx_callback+0x1c0>)
  2135b6:	2330      	movs	r3, #48	@ 0x30
  2135b8:	4608      	mov	r0, r1
  2135ba:	47a0      	blx	r4
  2135bc:	2100      	movs	r1, #0
  2135be:	4a3a      	ldr	r2, [pc, #232]	@ (2136a8 <uart_rx_callback+0x1c4>)
  2135c0:	2331      	movs	r3, #49	@ 0x31
  2135c2:	4608      	mov	r0, r1
  2135c4:	47a0      	blx	r4
  2135c6:	2100      	movs	r1, #0
  2135c8:	4a38      	ldr	r2, [pc, #224]	@ (2136ac <uart_rx_callback+0x1c8>)
  2135ca:	2372      	movs	r3, #114	@ 0x72
  2135cc:	4608      	mov	r0, r1
  2135ce:	47a0      	blx	r4
  2135d0:	2100      	movs	r1, #0
  2135d2:	4a37      	ldr	r2, [pc, #220]	@ (2136b0 <uart_rx_callback+0x1cc>)
  2135d4:	236e      	movs	r3, #110	@ 0x6e
  2135d6:	4608      	mov	r0, r1
  2135d8:	47a0      	blx	r4
  2135da:	2100      	movs	r1, #0
  2135dc:	4a35      	ldr	r2, [pc, #212]	@ (2136b4 <uart_rx_callback+0x1d0>)
  2135de:	234e      	movs	r3, #78	@ 0x4e
  2135e0:	4608      	mov	r0, r1
  2135e2:	47a0      	blx	r4
  2135e4:	2100      	movs	r1, #0
  2135e6:	4a34      	ldr	r2, [pc, #208]	@ (2136b8 <uart_rx_callback+0x1d4>)
  2135e8:	2371      	movs	r3, #113	@ 0x71
  2135ea:	4608      	mov	r0, r1
  2135ec:	47a0      	blx	r4
  2135ee:	2100      	movs	r1, #0
  2135f0:	4a32      	ldr	r2, [pc, #200]	@ (2136bc <uart_rx_callback+0x1d8>)
  2135f2:	2377      	movs	r3, #119	@ 0x77
  2135f4:	4608      	mov	r0, r1
  2135f6:	47a0      	blx	r4
  2135f8:	2100      	movs	r1, #0
  2135fa:	4a31      	ldr	r2, [pc, #196]	@ (2136c0 <uart_rx_callback+0x1dc>)
  2135fc:	2365      	movs	r3, #101	@ 0x65
  2135fe:	4608      	mov	r0, r1
  213600:	47a0      	blx	r4
  213602:	2100      	movs	r1, #0
  213604:	4a2f      	ldr	r2, [pc, #188]	@ (2136c4 <uart_rx_callback+0x1e0>)
  213606:	4608      	mov	r0, r1
  213608:	47a0      	blx	r4
  21360a:	e00a      	b.n	213622 <uart_rx_callback+0x13e>
  21360c:	2b53      	cmp	r3, #83	@ 0x53
  21360e:	d180      	bne.n	213512 <uart_rx_callback+0x2e>
  213610:	4a2d      	ldr	r2, [pc, #180]	@ (2136c8 <uart_rx_callback+0x1e4>)
  213612:	2101      	movs	r1, #1
  213614:	2000      	movs	r0, #0
  213616:	e002      	b.n	21361e <uart_rx_callback+0x13a>
  213618:	2101      	movs	r1, #1
  21361a:	4a2b      	ldr	r2, [pc, #172]	@ (2136c8 <uart_rx_callback+0x1e4>)
  21361c:	4608      	mov	r0, r1
  21361e:	4b2b      	ldr	r3, [pc, #172]	@ (2136cc <uart_rx_callback+0x1e8>)
  213620:	4798      	blx	r3
  213622:	b004      	add	sp, #16
  213624:	bd10      	pop	{r4, pc}
  213626:	4b2a      	ldr	r3, [pc, #168]	@ (2136d0 <uart_rx_callback+0x1ec>)
  213628:	8818      	ldrh	r0, [r3, #0]
  21362a:	4b2a      	ldr	r3, [pc, #168]	@ (2136d4 <uart_rx_callback+0x1f0>)
  21362c:	4798      	blx	r3
  21362e:	e7f8      	b.n	213622 <uart_rx_callback+0x13e>
  213630:	3b30      	subs	r3, #48	@ 0x30
  213632:	f88d 300c 	strb.w	r3, [sp, #12]
  213636:	ab03      	add	r3, sp, #12
  213638:	9301      	str	r3, [sp, #4]
  21363a:	4825      	ldr	r0, [pc, #148]	@ (2136d0 <uart_rx_callback+0x1ec>)
  21363c:	4c26      	ldr	r4, [pc, #152]	@ (2136d8 <uart_rx_callback+0x1f4>)
  21363e:	2301      	movs	r3, #1
  213640:	9300      	str	r3, [sp, #0]
  213642:	2300      	movs	r3, #0
  213644:	88c1      	ldrh	r1, [r0, #6]
  213646:	8800      	ldrh	r0, [r0, #0]
  213648:	461a      	mov	r2, r3
  21364a:	47a0      	blx	r4
  21364c:	e7e9      	b.n	213622 <uart_rx_callback+0x13e>
  21364e:	4b20      	ldr	r3, [pc, #128]	@ (2136d0 <uart_rx_callback+0x1ec>)
  213650:	88d9      	ldrh	r1, [r3, #6]
  213652:	8818      	ldrh	r0, [r3, #0]
  213654:	4b21      	ldr	r3, [pc, #132]	@ (2136dc <uart_rx_callback+0x1f8>)
  213656:	4798      	blx	r3
  213658:	e7e3      	b.n	213622 <uart_rx_callback+0x13e>
  21365a:	4b1d      	ldr	r3, [pc, #116]	@ (2136d0 <uart_rx_callback+0x1ec>)
  21365c:	2201      	movs	r2, #1
  21365e:	f8b3 1066 	ldrh.w	r1, [r3, #102]	@ 0x66
  213662:	8818      	ldrh	r0, [r3, #0]
  213664:	4b1e      	ldr	r3, [pc, #120]	@ (2136e0 <uart_rx_callback+0x1fc>)
  213666:	4798      	blx	r3
  213668:	e7db      	b.n	213622 <uart_rx_callback+0x13e>
  21366a:	4b19      	ldr	r3, [pc, #100]	@ (2136d0 <uart_rx_callback+0x1ec>)
  21366c:	2200      	movs	r2, #0
  21366e:	e7f6      	b.n	21365e <uart_rx_callback+0x17a>
  213670:	4b1c      	ldr	r3, [pc, #112]	@ (2136e4 <uart_rx_callback+0x200>)
  213672:	4798      	blx	r3
  213674:	e7d5      	b.n	213622 <uart_rx_callback+0x13e>
  213676:	4b1c      	ldr	r3, [pc, #112]	@ (2136e8 <uart_rx_callback+0x204>)
  213678:	e7fb      	b.n	213672 <uart_rx_callback+0x18e>
  21367a:	4b1c      	ldr	r3, [pc, #112]	@ (2136ec <uart_rx_callback+0x208>)
  21367c:	e7f9      	b.n	213672 <uart_rx_callback+0x18e>
  21367e:	bf00      	nop
  213680:	00039a1f 	.word	0x00039a1f
  213684:	00039a57 	.word	0x00039a57
  213688:	002141ee 	.word	0x002141ee
  21368c:	00033c81 	.word	0x00033c81
  213690:	00214205 	.word	0x00214205
  213694:	00214211 	.word	0x00214211
  213698:	0021422b 	.word	0x0021422b
  21369c:	00214240 	.word	0x00214240
  2136a0:	00214254 	.word	0x00214254
  2136a4:	00214265 	.word	0x00214265
  2136a8:	00214273 	.word	0x00214273
  2136ac:	00214280 	.word	0x00214280
  2136b0:	00214294 	.word	0x00214294
  2136b4:	002142b0 	.word	0x002142b0
  2136b8:	002142cd 	.word	0x002142cd
  2136bc:	002142eb 	.word	0x002142eb
  2136c0:	00214311 	.word	0x00214311
  2136c4:	00214143 	.word	0x00214143
  2136c8:	00213275 	.word	0x00213275
  2136cc:	000fb077 	.word	0x000fb077
  2136d0:	00214d64 	.word	0x00214d64
  2136d4:	000fb4b1 	.word	0x000fb4b1
  2136d8:	00213351 	.word	0x00213351
  2136dc:	00213899 	.word	0x00213899
  2136e0:	00213855 	.word	0x00213855
  2136e4:	002133c9 	.word	0x002133c9
  2136e8:	00213425 	.word	0x00213425
  2136ec:	0021347d 	.word	0x0021347d

002136f0 <get_bt_event_name>:
  2136f0:	2820      	cmp	r0, #32
  2136f2:	bf9a      	itte	ls
  2136f4:	4b02      	ldrls	r3, [pc, #8]	@ (213700 <get_bt_event_name+0x10>)
  2136f6:	f853 0020 	ldrls.w	r0, [r3, r0, lsl #2]
  2136fa:	4802      	ldrhi	r0, [pc, #8]	@ (213704 <get_bt_event_name+0x14>)
  2136fc:	4770      	bx	lr
  2136fe:	bf00      	nop
  213700:	0021397c 	.word	0x0021397c
  213704:	00214332 	.word	0x00214332

00213708 <get_bt_gatt_disconn_reason_name>:
  213708:	2816      	cmp	r0, #22
  21370a:	4602      	mov	r2, r0
  21370c:	d01b      	beq.n	213746 <get_bt_gatt_disconn_reason_name+0x3e>
  21370e:	d80f      	bhi.n	213730 <get_bt_gatt_disconn_reason_name+0x28>
  213710:	2808      	cmp	r0, #8
  213712:	d01a      	beq.n	21374a <get_bt_gatt_disconn_reason_name+0x42>
  213714:	d806      	bhi.n	213724 <get_bt_gatt_disconn_reason_name+0x1c>
  213716:	b1d0      	cbz	r0, 21374e <get_bt_gatt_disconn_reason_name+0x46>
  213718:	4b10      	ldr	r3, [pc, #64]	@ (21375c <get_bt_gatt_disconn_reason_name+0x54>)
  21371a:	4811      	ldr	r0, [pc, #68]	@ (213760 <get_bt_gatt_disconn_reason_name+0x58>)
  21371c:	2a01      	cmp	r2, #1
  21371e:	bf18      	it	ne
  213720:	4618      	movne	r0, r3
  213722:	4770      	bx	lr
  213724:	4b0d      	ldr	r3, [pc, #52]	@ (21375c <get_bt_gatt_disconn_reason_name+0x54>)
  213726:	480f      	ldr	r0, [pc, #60]	@ (213764 <get_bt_gatt_disconn_reason_name+0x5c>)
  213728:	2a13      	cmp	r2, #19
  21372a:	bf18      	it	ne
  21372c:	4618      	movne	r0, r3
  21372e:	4770      	bx	lr
  213730:	283e      	cmp	r0, #62	@ 0x3e
  213732:	d00e      	beq.n	213752 <get_bt_gatt_disconn_reason_name+0x4a>
  213734:	f5b0 7f80 	cmp.w	r0, #256	@ 0x100
  213738:	d00d      	beq.n	213756 <get_bt_gatt_disconn_reason_name+0x4e>
  21373a:	4b08      	ldr	r3, [pc, #32]	@ (21375c <get_bt_gatt_disconn_reason_name+0x54>)
  21373c:	480a      	ldr	r0, [pc, #40]	@ (213768 <get_bt_gatt_disconn_reason_name+0x60>)
  21373e:	2a22      	cmp	r2, #34	@ 0x22
  213740:	bf18      	it	ne
  213742:	4618      	movne	r0, r3
  213744:	4770      	bx	lr
  213746:	4809      	ldr	r0, [pc, #36]	@ (21376c <get_bt_gatt_disconn_reason_name+0x64>)
  213748:	4770      	bx	lr
  21374a:	4809      	ldr	r0, [pc, #36]	@ (213770 <get_bt_gatt_disconn_reason_name+0x68>)
  21374c:	4770      	bx	lr
  21374e:	4809      	ldr	r0, [pc, #36]	@ (213774 <get_bt_gatt_disconn_reason_name+0x6c>)
  213750:	4770      	bx	lr
  213752:	4809      	ldr	r0, [pc, #36]	@ (213778 <get_bt_gatt_disconn_reason_name+0x70>)
  213754:	4770      	bx	lr
  213756:	4809      	ldr	r0, [pc, #36]	@ (21377c <get_bt_gatt_disconn_reason_name+0x74>)
  213758:	4770      	bx	lr
  21375a:	bf00      	nop
  21375c:	0021440e 	.word	0x0021440e
  213760:	00214369 	.word	0x00214369
  213764:	00214391 	.word	0x00214391
  213768:	002143e7 	.word	0x002143e7
  21376c:	002143af 	.word	0x002143af
  213770:	0021437f 	.word	0x0021437f
  213774:	00214357 	.word	0x00214357
  213778:	002143ce 	.word	0x002143ce
  21377c:	002143fd 	.word	0x002143fd

00213780 <install_libs>:
  213780:	4770      	bx	lr

00213782 <wiced_pre_init>:
  213782:	4770      	bx	lr

00213784 <wiced_platform_default_lpo_init>:
  213784:	4a03      	ldr	r2, [pc, #12]	@ (213794 <wiced_platform_default_lpo_init+0x10>)
  213786:	6813      	ldr	r3, [r2, #0]
  213788:	f023 0301 	bic.w	r3, r3, #1
  21378c:	f043 0306 	orr.w	r3, r3, #6
  213790:	6013      	str	r3, [r2, #0]
  213792:	4770      	bx	lr
  213794:	0028067c 	.word	0x0028067c

00213798 <wiced_platform_init>:
  213798:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  21379a:	4b23      	ldr	r3, [pc, #140]	@ (213828 <wiced_platform_init+0x90>)
  21379c:	4c23      	ldr	r4, [pc, #140]	@ (21382c <wiced_platform_init+0x94>)
  21379e:	4e24      	ldr	r6, [pc, #144]	@ (213830 <wiced_platform_init+0x98>)
  2137a0:	4f24      	ldr	r7, [pc, #144]	@ (213834 <wiced_platform_init+0x9c>)
  2137a2:	4798      	blx	r3
  2137a4:	2500      	movs	r5, #0
  2137a6:	6833      	ldr	r3, [r6, #0]
  2137a8:	42ab      	cmp	r3, r5
  2137aa:	f104 0402 	add.w	r4, r4, #2
  2137ae:	d81b      	bhi.n	2137e8 <wiced_platform_init+0x50>
  2137b0:	4c21      	ldr	r4, [pc, #132]	@ (213838 <wiced_platform_init+0xa0>)
  2137b2:	4e22      	ldr	r6, [pc, #136]	@ (21383c <wiced_platform_init+0xa4>)
  2137b4:	4f22      	ldr	r7, [pc, #136]	@ (213840 <wiced_platform_init+0xa8>)
  2137b6:	2500      	movs	r5, #0
  2137b8:	6833      	ldr	r3, [r6, #0]
  2137ba:	42ab      	cmp	r3, r5
  2137bc:	f104 040c 	add.w	r4, r4, #12
  2137c0:	d819      	bhi.n	2137f6 <wiced_platform_init+0x5e>
  2137c2:	4c20      	ldr	r4, [pc, #128]	@ (213844 <wiced_platform_init+0xac>)
  2137c4:	4e20      	ldr	r6, [pc, #128]	@ (213848 <wiced_platform_init+0xb0>)
  2137c6:	4f1e      	ldr	r7, [pc, #120]	@ (213840 <wiced_platform_init+0xa8>)
  2137c8:	2500      	movs	r5, #0
  2137ca:	6833      	ldr	r3, [r6, #0]
  2137cc:	42ab      	cmp	r3, r5
  2137ce:	f104 0410 	add.w	r4, r4, #16
  2137d2:	d818      	bhi.n	213806 <wiced_platform_init+0x6e>
  2137d4:	4c1d      	ldr	r4, [pc, #116]	@ (21384c <wiced_platform_init+0xb4>)
  2137d6:	4e1e      	ldr	r6, [pc, #120]	@ (213850 <wiced_platform_init+0xb8>)
  2137d8:	4f19      	ldr	r7, [pc, #100]	@ (213840 <wiced_platform_init+0xa8>)
  2137da:	2500      	movs	r5, #0
  2137dc:	6833      	ldr	r3, [r6, #0]
  2137de:	42ab      	cmp	r3, r5
  2137e0:	f104 040c 	add.w	r4, r4, #12
  2137e4:	d817      	bhi.n	213816 <wiced_platform_init+0x7e>
  2137e6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2137e8:	f814 1c01 	ldrb.w	r1, [r4, #-1]
  2137ec:	f814 0c02 	ldrb.w	r0, [r4, #-2]
  2137f0:	47b8      	blx	r7
  2137f2:	3501      	adds	r5, #1
  2137f4:	e7d7      	b.n	2137a6 <wiced_platform_init+0xe>
  2137f6:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  2137fa:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  2137fe:	7818      	ldrb	r0, [r3, #0]
  213800:	47b8      	blx	r7
  213802:	3501      	adds	r5, #1
  213804:	e7d8      	b.n	2137b8 <wiced_platform_init+0x20>
  213806:	f854 3c10 	ldr.w	r3, [r4, #-16]
  21380a:	e954 1203 	ldrd	r1, r2, [r4, #-12]
  21380e:	7818      	ldrb	r0, [r3, #0]
  213810:	47b8      	blx	r7
  213812:	3501      	adds	r5, #1
  213814:	e7d9      	b.n	2137ca <wiced_platform_init+0x32>
  213816:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  21381a:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  21381e:	7818      	ldrb	r0, [r3, #0]
  213820:	47b8      	blx	r7
  213822:	3501      	adds	r5, #1
  213824:	e7da      	b.n	2137dc <wiced_platform_init+0x44>
  213826:	bf00      	nop
  213828:	00054c95 	.word	0x00054c95
  21382c:	00213e50 	.word	0x00213e50
  213830:	00213e4c 	.word	0x00213e4c
  213834:	00054bc3 	.word	0x00054bc3
  213838:	00213e40 	.word	0x00213e40
  21383c:	00213e3c 	.word	0x00213e3c
  213840:	000549b1 	.word	0x000549b1
  213844:	00213e2c 	.word	0x00213e2c
  213848:	00213e28 	.word	0x00213e28
  21384c:	00213e28 	.word	0x00213e28
  213850:	00213e24 	.word	0x00213e24

00213854 <wiced_bt_util_set_gatt_client_config_descriptor>:
  213854:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
  213856:	4605      	mov	r5, r0
  213858:	460e      	mov	r6, r1
  21385a:	4614      	mov	r4, r2
  21385c:	4b0c      	ldr	r3, [pc, #48]	@ (213890 <wiced_bt_util_set_gatt_client_config_descriptor+0x3c>)
  21385e:	2209      	movs	r2, #9
  213860:	2100      	movs	r1, #0
  213862:	a801      	add	r0, sp, #4
  213864:	4798      	blx	r3
  213866:	2300      	movs	r3, #0
  213868:	f8ad 3006 	strh.w	r3, [sp, #6]
  21386c:	2102      	movs	r1, #2
  21386e:	f88d 300a 	strb.w	r3, [sp, #10]
  213872:	f88d 400b 	strb.w	r4, [sp, #11]
  213876:	4b07      	ldr	r3, [pc, #28]	@ (213894 <wiced_bt_util_set_gatt_client_config_descriptor+0x40>)
  213878:	f8ad 6004 	strh.w	r6, [sp, #4]
  21387c:	0a24      	lsrs	r4, r4, #8
  21387e:	aa01      	add	r2, sp, #4
  213880:	4628      	mov	r0, r5
  213882:	f8ad 1008 	strh.w	r1, [sp, #8]
  213886:	f88d 400c 	strb.w	r4, [sp, #12]
  21388a:	4798      	blx	r3
  21388c:	b004      	add	sp, #16
  21388e:	bd70      	pop	{r4, r5, r6, pc}
  213890:	0009d55f 	.word	0x0009d55f
  213894:	000fb487 	.word	0x000fb487

00213898 <wiced_bt_util_send_gatt_read_by_handle>:
  213898:	b530      	push	{r4, r5, lr}
  21389a:	b089      	sub	sp, #36	@ 0x24
  21389c:	4604      	mov	r4, r0
  21389e:	460d      	mov	r5, r1
  2138a0:	4b06      	ldr	r3, [pc, #24]	@ (2138bc <wiced_bt_util_send_gatt_read_by_handle+0x24>)
  2138a2:	221c      	movs	r2, #28
  2138a4:	2100      	movs	r1, #0
  2138a6:	a801      	add	r0, sp, #4
  2138a8:	4798      	blx	r3
  2138aa:	4b05      	ldr	r3, [pc, #20]	@ (2138c0 <wiced_bt_util_send_gatt_read_by_handle+0x28>)
  2138ac:	f8ad 5006 	strh.w	r5, [sp, #6]
  2138b0:	aa01      	add	r2, sp, #4
  2138b2:	2102      	movs	r1, #2
  2138b4:	4620      	mov	r0, r4
  2138b6:	4798      	blx	r3
  2138b8:	b009      	add	sp, #36	@ 0x24
  2138ba:	bd30      	pop	{r4, r5, pc}
  2138bc:	0009d55f 	.word	0x0009d55f
  2138c0:	000fb479 	.word	0x000fb479

Disassembly of section .setup:

00214dcc <spar_crt_setup>:
  214dcc:	4911      	ldr	r1, [pc, #68]	@ (214e14 <spar_crt_setup+0x48>)
  214dce:	4b12      	ldr	r3, [pc, #72]	@ (214e18 <spar_crt_setup+0x4c>)
  214dd0:	428b      	cmp	r3, r1
  214dd2:	b510      	push	{r4, lr}
  214dd4:	d003      	beq.n	214dde <spar_crt_setup+0x12>
  214dd6:	4618      	mov	r0, r3
  214dd8:	4a10      	ldr	r2, [pc, #64]	@ (214e1c <spar_crt_setup+0x50>)
  214dda:	4b11      	ldr	r3, [pc, #68]	@ (214e20 <spar_crt_setup+0x54>)
  214ddc:	4798      	blx	r3
  214dde:	4a11      	ldr	r2, [pc, #68]	@ (214e24 <spar_crt_setup+0x58>)
  214de0:	4b11      	ldr	r3, [pc, #68]	@ (214e28 <spar_crt_setup+0x5c>)
  214de2:	4812      	ldr	r0, [pc, #72]	@ (214e2c <spar_crt_setup+0x60>)
  214de4:	2100      	movs	r1, #0
  214de6:	4798      	blx	r3
  214de8:	4b11      	ldr	r3, [pc, #68]	@ (214e30 <spar_crt_setup+0x64>)
  214dea:	4a12      	ldr	r2, [pc, #72]	@ (214e34 <spar_crt_setup+0x68>)
  214dec:	f023 030f 	bic.w	r3, r3, #15
  214df0:	6013      	str	r3, [r2, #0]
  214df2:	4b11      	ldr	r3, [pc, #68]	@ (214e38 <spar_crt_setup+0x6c>)
  214df4:	4798      	blx	r3
  214df6:	b910      	cbnz	r0, 214dfe <spar_crt_setup+0x32>
  214df8:	4b10      	ldr	r3, [pc, #64]	@ (214e3c <spar_crt_setup+0x70>)
  214dfa:	4a11      	ldr	r2, [pc, #68]	@ (214e40 <spar_crt_setup+0x74>)
  214dfc:	601a      	str	r2, [r3, #0]
  214dfe:	4b11      	ldr	r3, [pc, #68]	@ (214e44 <spar_crt_setup+0x78>)
  214e00:	4798      	blx	r3
  214e02:	4b11      	ldr	r3, [pc, #68]	@ (214e48 <spar_crt_setup+0x7c>)
  214e04:	4798      	blx	r3
  214e06:	4b11      	ldr	r3, [pc, #68]	@ (214e4c <spar_crt_setup+0x80>)
  214e08:	4a11      	ldr	r2, [pc, #68]	@ (214e50 <spar_crt_setup+0x84>)
  214e0a:	601a      	str	r2, [r3, #0]
  214e0c:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  214e10:	4b10      	ldr	r3, [pc, #64]	@ (214e54 <spar_crt_setup+0x88>)
  214e12:	4718      	bx	r3
  214e14:	00214d58 	.word	0x00214d58
  214e18:	00214d58 	.word	0x00214d58
  214e1c:	0000000c 	.word	0x0000000c
  214e20:	000130a5 	.word	0x000130a5
  214e24:	00000068 	.word	0x00000068
  214e28:	000130b5 	.word	0x000130b5
  214e2c:	00214d64 	.word	0x00214d64
  214e30:	00214dec 	.word	0x00214dec
  214e34:	00200c6c 	.word	0x00200c6c
  214e38:	000fc1e1 	.word	0x000fc1e1
  214e3c:	00280684 	.word	0x00280684
  214e40:	002837c0 	.word	0x002837c0
  214e44:	00213781 	.word	0x00213781
  214e48:	00213783 	.word	0x00213783
  214e4c:	002024f4 	.word	0x002024f4
  214e50:	00212eed 	.word	0x00212eed
  214e54:	00213785 	.word	0x00213785
