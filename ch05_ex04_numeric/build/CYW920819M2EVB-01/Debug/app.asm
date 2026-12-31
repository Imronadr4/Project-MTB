
C:/Users/andriansyah/Documents/Lev3/Type2/ch05_ex04_numeric/build/CYW920819M2EVB-01/Debug/app.elf:     file format elf32-littlearm


Disassembly of section .app_xip_area:

00501480 <application_start_internal>:
  501480:	b510      	push	{r4, lr}
  501482:	4b04      	ldr	r3, [pc, #16]	@ (501494 <application_start_internal+0x14>)
  501484:	4798      	blx	r3
  501486:	4b04      	ldr	r3, [pc, #16]	@ (501498 <application_start_internal+0x18>)
  501488:	4798      	blx	r3
  50148a:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  50148e:	4b03      	ldr	r3, [pc, #12]	@ (50149c <application_start_internal+0x1c>)
  501490:	4718      	bx	r3
  501492:	bf00      	nop
  501494:	00508489 	.word	0x00508489
  501498:	00270acd 	.word	0x00270acd
  50149c:	00507561 	.word	0x00507561

005014a0 <lite_host_process_a2dp_addin>:
  5014a0:	d002      	beq.n	5014a8 <lite_host_process_a2dp_addin+0x8>
  5014a2:	4631      	mov	r1, r6
  5014a4:	f742 b23c 	b.w	43920 <A96816680+0x139>
  5014a8:	e92d 0fff 	stmdb	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp}
  5014ac:	4628      	mov	r0, r5
  5014ae:	f000 fb27 	bl	501b00 <lite_host_process_a2dp_patch>
  5014b2:	e8bd 0fff 	ldmia.w	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp}
  5014b6:	f742 b242 	b.w	4393e <A96816680+0x157>
	...

005014bc <_advTaskProgHW_asm>:
  5014bc:	f894 204a 	ldrb.w	r2, [r4, #74]	@ 0x4a
  5014c0:	b11a      	cbz	r2, 5014ca <_advTaskProgHW_asm+0xe>
  5014c2:	f894 2052 	ldrb.w	r2, [r4, #82]	@ 0x52
  5014c6:	f72c b12d 	b.w	2d724 <Af3812200+0x15b>
  5014ca:	f000 fb83 	bl	501bd4 <_advTaskProgHW_patch>
  5014ce:	f72c b12d 	b.w	2d72c <Af3812200+0x163>

005014d2 <_advTaskParseConnReq_asm>:
  5014d2:	b40c      	push	{r2, r3}
  5014d4:	4620      	mov	r0, r4
  5014d6:	f000 fb82 	bl	501bde <_advTaskParseConnReq_pkt_param_validate_patch>
  5014da:	b110      	cbz	r0, 5014e2 <_advTaskParseConnReq_asm+0x10>
  5014dc:	bc0c      	pop	{r2, r3}
  5014de:	f72c b212 	b.w	2d906 <Ad7271400+0x2f>
  5014e2:	bc0c      	pop	{r2, r3}
  5014e4:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

005014e8 <_connTaskRxDone_addin2>:
  5014e8:	b40f      	push	{r0, r1, r2, r3}
  5014ea:	4620      	mov	r0, r4
  5014ec:	4629      	mov	r1, r5
  5014ee:	f000 fbd4 	bl	501c9a <check_and_report_phy_update_event>
  5014f2:	bc0f      	pop	{r0, r1, r2, r3}
  5014f4:	f015 0f04 	tst.w	r5, #4
  5014f8:	d00c      	beq.n	501514 <_connTaskRxDone_addin2+0x2c>
  5014fa:	b40f      	push	{r0, r1, r2, r3}
  5014fc:	4620      	mov	r0, r4
  5014fe:	4629      	mov	r1, r5
  501500:	f000 fb9c 	bl	501c3c <bcsulp_connIsRcvdPktValid>
  501504:	2801      	cmp	r0, #1
  501506:	bc0f      	pop	{r0, r1, r2, r3}
  501508:	d104      	bne.n	501514 <_connTaskRxDone_addin2+0x2c>
  50150a:	7ba0      	ldrb	r0, [r4, #14]
  50150c:	f779 f5f8 	bl	7b100 <Ad42b1000>
  501510:	f770 b19b 	b.w	7184a <A8183a000+0x227>
  501514:	f770 b200 	b.w	71918 <A8183a000+0x2f5>

00501518 <_connTaskCheckPHYUpdate_asm>:
  501518:	6be0      	ldr	r0, [r4, #60]	@ 0x3c
  50151a:	f040 6000 	orr.w	r0, r0, #134217728	@ 0x8000000
  50151e:	63e0      	str	r0, [r4, #60]	@ 0x3c
  501520:	2013      	movs	r0, #19
  501522:	f78a f193 	bl	8b84c <A2b420800+0x8ae>
  501526:	f770 b724 	b.w	72372 <Ac8ee9400+0x7f>

0050152a <_connTaskRxDone_addin>:
  50152a:	f015 0f02 	tst.w	r5, #2
  50152e:	f881 0044 	strb.w	r0, [r1, #68]	@ 0x44
  501532:	b402      	push	{r1}
  501534:	4620      	mov	r0, r4
  501536:	4629      	mov	r1, r5
  501538:	f000 fbbf 	bl	501cba <_connTaskRxDone_patch>
  50153c:	bc02      	pop	{r1}
  50153e:	6d20      	ldr	r0, [r4, #80]	@ 0x50
  501540:	f770 b1f1 	b.w	71926 <A8183a000+0x303>

00501544 <_connTaskSwitch_asm>:
  501544:	4604      	mov	r4, r0
  501546:	b109      	cbz	r1, 50154c <_connTaskSwitch_asm+0x8>
  501548:	f771 b07a 	b.w	72640 <Af45ca200+0x5>
  50154c:	b40f      	push	{r0, r1, r2, r3}
  50154e:	f000 fbcb 	bl	501ce8 <_connTaskSwitch_patch>
  501552:	2801      	cmp	r0, #1
  501554:	d002      	beq.n	50155c <_connTaskSwitch_asm+0x18>
  501556:	bc0f      	pop	{r0, r1, r2, r3}
  501558:	f771 b08d 	b.w	72676 <Af45ca200+0x3b>
  50155c:	bc0f      	pop	{r0, r1, r2, r3}
  50155e:	f771 b102 	b.w	72766 <Af45ca200+0x12b>

00501562 <_connTaskTxDone_asm>:
  501562:	f884 013a 	strb.w	r0, [r4, #314]	@ 0x13a
  501566:	b403      	push	{r0, r1}
  501568:	4620      	mov	r0, r4
  50156a:	f000 fbd6 	bl	501d1a <_connTaskTxDone_patch>
  50156e:	bc03      	pop	{r0, r1}
  501570:	f771 b15a 	b.w	72828 <A1290be00+0xbf>

00501574 <_connTaskSlotInt_asm>:
  501574:	b40e      	push	{r1, r2, r3}
  501576:	4621      	mov	r1, r4
  501578:	f000 fbda 	bl	501d30 <_connTaskSlotInt_patch>
  50157c:	b118      	cbz	r0, 501586 <_connTaskSlotInt_asm+0x12>
  50157e:	bc0e      	pop	{r1, r2, r3}
  501580:	4620      	mov	r0, r4
  501582:	f770 b30f 	b.w	71ba4 <Ac8afe300+0x27>
  501586:	bc0e      	pop	{r1, r2, r3}
  501588:	f770 b334 	b.w	71bf4 <Ac8afe300+0x77>

0050158c <bcsulp_allAboutBandwidth_asm>:
  50158c:	f04f 0201 	mov.w	r2, #1
  501590:	f001 fe9c 	bl	5032cc <bcs_taskGetSlotLimit_new>
  501594:	f762 b17e 	b.w	63894 <Aec65ce00+0x33>

00501598 <bcsulp_updateInitAddr_asm>:
  501598:	e8bd 4ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50159c:	f000 bbda 	b.w	501d54 <bcsulp_updateInitAddr_patch>

005015a0 <_dhmulp_getTxLcp_addin>:
  5015a0:	4620      	mov	r0, r4
  5015a2:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  5015a6:	f000 bc5f 	b.w	501e68 <_dhmulp_getTxLcp_addin_patch>
	...

005015ac <lculp_connStartAutoControlProcedure_asm>:
  5015ac:	f410 5f80 	tst.w	r0, #4096	@ 0x1000
  5015b0:	d001      	beq.n	5015b6 <lculp_connStartAutoControlProcedure_asm+0xa>
  5015b2:	f7b7 b5fe 	b.w	b91b2 <Afe992c00+0x11>
  5015b6:	bd70      	pop	{r4, r5, r6, pc}

005015b8 <lculp_connStop_addin>:
  5015b8:	b140      	cbz	r0, 5015cc <lculp_connStop_addin+0x14>
  5015ba:	f104 005c 	add.w	r0, r4, #92	@ 0x5c
  5015be:	f7b2 f18a 	bl	b38d6 <Acd038e00>
  5015c2:	b908      	cbnz	r0, 5015c8 <lculp_connStop_addin+0x10>
  5015c4:	f8d4 017c 	ldr.w	r0, [r4, #380]	@ 0x17c
  5015c8:	f7b7 b66f 	b.w	b92aa <Ac657ae00+0x71>
  5015cc:	f7b7 b672 	b.w	b92b4 <Ac657ae00+0x7b>

005015d0 <lmulp_isRemotePHYValid_asm>:
  5015d0:	f000 bcfc 	b.w	501fcc <lmulp_isRemotePHYValid_patch>

005015d4 <lmulp_handlePHYUpdateProcedure_asm>:
  5015d4:	a802      	add	r0, sp, #8
  5015d6:	f000 fcf9 	bl	501fcc <lmulp_isRemotePHYValid_patch>
  5015da:	b118      	cbz	r0, 5015e4 <lmulp_handlePHYUpdateProcedure_asm+0x10>
  5015dc:	4601      	mov	r1, r0
  5015de:	2217      	movs	r2, #23
  5015e0:	f7a3 b116 	b.w	a4810 <A98354c00+0x131>
  5015e4:	f7a3 b11c 	b.w	a4820 <A98354c00+0x141>

005015e8 <lmulp_handleRxLcp_asm>:
  5015e8:	b40f      	push	{r0, r1, r2, r3}
  5015ea:	4630      	mov	r0, r6
  5015ec:	4649      	mov	r1, r9
  5015ee:	463a      	mov	r2, r7
  5015f0:	4623      	mov	r3, r4
  5015f2:	f000 fd71 	bl	5020d8 <lmulp_handleRxLcp_patch>
  5015f6:	2801      	cmp	r0, #1
  5015f8:	bc0f      	pop	{r0, r1, r2, r3}
  5015fa:	d103      	bne.n	501604 <lmulp_handleRxLcp_asm+0x1c>
  5015fc:	f7bc f106 	bl	bd80c <A5faef000>
  501600:	f798 b306 	b.w	99c10 <A2e362000+0x55>
  501604:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}

00501608 <smulp_processLTK_addin>:
  501608:	b002      	add	sp, #8
  50160a:	4620      	mov	r0, r4
  50160c:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  501610:	f799 b0d0 	b.w	9a7b4 <A9d30d800+0x44c>

00501614 <smulp_handleFlushRxData_addin>:
  501614:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  501618:	f000 be38 	b.w	50228c <smulp_handleFlushRxData_patch>

0050161c <ulp_getRand_asm>:
  50161c:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  501620:	f000 bec0 	b.w	5023a4 <ulp_getRand_patch>

00501624 <gci_hw_set_mode_addin>:
  501624:	f8c0 11bc 	str.w	r1, [r0, #444]	@ 0x1bc
  501628:	f000 fec6 	bl	5023b8 <gci_hw_set_mode_patch>
  50162c:	f73e b7c6 	b.w	405bc <A9d7c6300+0xe1>

00501630 <afhcc_scheduleScan_asm>:
  501630:	e8bd 4ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  501634:	f000 bf24 	b.w	502480 <afhcc_scheduleScan_patch>

00501638 <_ape_action_procStartEncryptReq_asm>:
  501638:	2900      	cmp	r1, #0
  50163a:	bf0d      	iteet	eq
  50163c:	f504 738c 	addeq.w	r3, r4, #280	@ 0x118
  501640:	ab06      	addne	r3, sp, #24
  501642:	f105 0068 	addne.w	r0, r5, #104	@ 0x68
  501646:	f104 0068 	addeq.w	r0, r4, #104	@ 0x68
  50164a:	4a0c      	ldr	r2, [pc, #48]	@ (50167c <_ape_action_procStartEncryptReq_asm+0x44>)
  50164c:	f104 0128 	add.w	r1, r4, #40	@ 0x28
  501650:	e00b      	b.n	50166a <_ape_action_procStartEncryptReq_asm+0x32>
  501652:	2900      	cmp	r1, #0
  501654:	bf15      	itete	ne
  501656:	ab06      	addne	r3, sp, #24
  501658:	f504 738c 	addeq.w	r3, r4, #280	@ 0x118
  50165c:	f105 0068 	addne.w	r0, r5, #104	@ 0x68
  501660:	f104 0068 	addeq.w	r0, r4, #104	@ 0x68
  501664:	f104 0228 	add.w	r2, r4, #40	@ 0x28
  501668:	4904      	ldr	r1, [pc, #16]	@ (50167c <_ape_action_procStartEncryptReq_asm+0x44>)
  50166a:	f7b9 f40a 	bl	bae82 <Acc7bb880+0x442>
  50166e:	f894 00a7 	ldrb.w	r0, [r4, #167]	@ 0xa7
  501672:	a902      	add	r1, sp, #8
  501674:	f000 ff90 	bl	502598 <_ape_action_prockeySize>
  501678:	f7ad b01f 	b.w	ae6ba <A9a527c00+0xbb>
  50167c:	00200f1c 	.word	0x00200f1c

00501680 <_ape_action_txStartEncryptReq_asm>:
  501680:	d00c      	beq.n	50169c <_ape_action_txStartEncryptReq_asm+0x1c>
  501682:	2900      	cmp	r1, #0
  501684:	bf0d      	iteet	eq
  501686:	f504 738c 	addeq.w	r3, r4, #280	@ 0x118
  50168a:	ab06      	addne	r3, sp, #24
  50168c:	f105 0068 	addne.w	r0, r5, #104	@ 0x68
  501690:	f104 0068 	addeq.w	r0, r4, #104	@ 0x68
  501694:	4a0c      	ldr	r2, [pc, #48]	@ (5016c8 <_ape_action_txStartEncryptReq_asm+0x48>)
  501696:	f104 0128 	add.w	r1, r4, #40	@ 0x28
  50169a:	e00b      	b.n	5016b4 <_ape_action_txStartEncryptReq_asm+0x34>
  50169c:	2900      	cmp	r1, #0
  50169e:	bf15      	itete	ne
  5016a0:	ab06      	addne	r3, sp, #24
  5016a2:	f504 738c 	addeq.w	r3, r4, #280	@ 0x118
  5016a6:	f105 0068 	addne.w	r0, r5, #104	@ 0x68
  5016aa:	f104 0068 	addeq.w	r0, r4, #104	@ 0x68
  5016ae:	f104 0228 	add.w	r2, r4, #40	@ 0x28
  5016b2:	4905      	ldr	r1, [pc, #20]	@ (5016c8 <_ape_action_txStartEncryptReq_asm+0x48>)
  5016b4:	f7b9 f3e5 	bl	bae82 <Acc7bb880+0x442>
  5016b8:	f894 00a7 	ldrb.w	r0, [r4, #167]	@ 0xa7
  5016bc:	a902      	add	r1, sp, #8
  5016be:	f000 ff6b 	bl	502598 <_ape_action_prockeySize>
  5016c2:	f7ac b751 	b.w	ae568 <A5b8eb400+0xcd>
  5016c6:	0000      	.short	0x0000
  5016c8:	00200f1c 	.word	0x00200f1c

005016cc <lm_HandleLmpLocalPairSresSent_addin>:
  5016cc:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  5016d0:	f001 b88b 	b.w	5027ea <lm_HandleLmpLocalPairSresSent_patch>

005016d4 <lm_HandleLmpAuRandPdu_asm_addin1>:
  5016d4:	e8bd 5ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  5016d8:	f50f b8ca 	b.w	210870 <lm_HandleLmpAuRandPdu_patch>

005016dc <_ble_hostSetDevicePhyPreference_addin>:
  5016dc:	4603      	mov	r3, r0
  5016de:	2d03      	cmp	r5, #3
  5016e0:	bf9f      	itttt	ls
  5016e2:	f894 c001 	ldrbls.w	ip, [r4, #1]
  5016e6:	f1bc 0f03 	cmpls.w	ip, #3
  5016ea:	78a4      	ldrbls	r4, [r4, #2]
  5016ec:	2c03      	cmpls	r4, #3
  5016ee:	d801      	bhi.n	5016f4 <_ble_hostSetDevicePhyPreference_addin+0x18>
  5016f0:	f7a4 b173 	b.w	a59da <A0aa36400+0x29>
  5016f4:	f7a4 b198 	b.w	a5a28 <A0aa36400+0x77>

005016f8 <bthci_cmd_ble_setPHY_asm>:
  5016f8:	8830      	ldrh	r0, [r6, #0]
  5016fa:	2d17      	cmp	r5, #23
  5016fc:	d108      	bne.n	501710 <bthci_cmd_ble_setPHY_asm+0x18>
  5016fe:	2100      	movs	r1, #0
  501700:	f710 f093 	bl	1182a <Aa7408c00>
  501704:	2100      	movs	r1, #0
  501706:	4620      	mov	r0, r4
  501708:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  50170c:	f7a2 b6d9 	b.w	a44c2 <Aed150b00>
  501710:	4629      	mov	r1, r5
  501712:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  501716:	f710 b088 	b.w	1182a <Aa7408c00>

0050171a <bthci_cmd_ble_HandleCreate_Connection_addin>:
  50171a:	d001      	beq.n	501720 <bthci_cmd_ble_HandleCreate_Connection_addin+0x6>
  50171c:	f7a3 b3ea 	b.w	a4ef4 <Abd205280+0xcd>
  501720:	f7a3 b461 	b.w	a4fe6 <Abd205280+0x1bf>

00501724 <bthci_cmd_info_HandleRead_Buffer_Size_asm>:
  501724:	200a      	movs	r0, #10
  501726:	f8a4 000b 	strh.w	r0, [r4, #11]
  50172a:	bd10      	pop	{r4, pc}

0050172c <bthci_cmd_lc_CreateEnhancedSynchronousConnection_asm>:
  50172c:	d008      	beq.n	501740 <bthci_cmd_lc_CreateEnhancedSynchronousConnection_asm+0x14>
  50172e:	b40f      	push	{r0, r1, r2, r3}
  501730:	4650      	mov	r0, sl
  501732:	f001 fad7 	bl	502ce4 <bthci_cmd_lc_CreateEnhancedSynchronousConnection_coding_format_transparent>
  501736:	2812      	cmp	r0, #18
  501738:	d005      	beq.n	501746 <bthci_cmd_lc_CreateEnhancedSynchronousConnection_asm+0x1a>
  50173a:	bc0f      	pop	{r0, r1, r2, r3}
  50173c:	f72d b682 	b.w	2f444 <A30ac2200+0x117>
  501740:	78b0      	ldrb	r0, [r6, #2]
  501742:	f72d b67b 	b.w	2f43c <A30ac2200+0x10f>
  501746:	bc0f      	pop	{r0, r1, r2, r3}
  501748:	f72d b6bb 	b.w	2f4c2 <A30ac2200+0x195>

0050174c <DHM_BasebandRx_asm>:
  50174c:	f715 b622 	b.w	17394 <A6e998c00+0x18d>

00501750 <lc_checkScanEnable_addin>:
  501750:	f50f fa40 	bl	210bd4 <lc_checkScanEnable_patch>
  501754:	b118      	cbz	r0, 50175e <lc_checkScanEnable_addin+0xe>
  501756:	f897 10cb 	ldrb.w	r1, [r7, #203]	@ 0xcb
  50175a:	f790 b14b 	b.w	919f4 <A7e600e00+0x135>
  50175e:	f790 b14f 	b.w	91a00 <A7e600e00+0x141>
	...

00501764 <lm_handleCmd_asm>:
  501764:	b40f      	push	{r0, r1, r2, r3}
  501766:	f001 fd5b 	bl	503220 <lm_handleCmd_addin>
  50176a:	bc0f      	pop	{r0, r1, r2, r3}
  50176c:	f729 b0f8 	b.w	2a960 <A9ab09600+0x71>

00501770 <rm_getLmpVersion_asm>:
  501770:	8840      	ldrh	r0, [r0, #2]
  501772:	f410 6f00 	tst.w	r0, #2048	@ 0x800
  501776:	bf1c      	itt	ne
  501778:	200d      	movne	r0, #13
  50177a:	4770      	bxne	lr
  50177c:	f410 7f80 	tst.w	r0, #256	@ 0x100
  501780:	f773 b541 	b.w	75206 <A6e5cdc00+0x8>

00501784 <rm_getHciVersion_asm>:
  501784:	f410 6f00 	tst.w	r0, #2048	@ 0x800
  501788:	bf1c      	itt	ne
  50178a:	200d      	movne	r0, #13
  50178c:	4770      	bxne	lr
  50178e:	f410 7f80 	tst.w	r0, #256	@ 0x100
  501792:	f773 b50d 	b.w	751b0 <A61a6ca00+0x8>

00501796 <rm_resetGlue>:
  501796:	4803      	ldr	r0, [pc, #12]	@ (5017a4 <rm_resetGlue+0xe>)
  501798:	f773 f30e 	bl	74db8 <A4b677800+0x545>
  50179c:	f001 fd7a 	bl	503294 <rm_resetAddin>
  5017a0:	f773 b3f5 	b.w	74f8e <A0cc7d400+0x16f>
  5017a4:	000f680c 	.word	0x000f680c

005017a8 <_lrmmsm_getLocalMaxSlot_asm>:
  5017a8:	d101      	bne.n	5017ae <_lrmmsm_getLocalMaxSlot_asm+0x6>
  5017aa:	4803      	ldr	r0, [pc, #12]	@ (5017b8 <_lrmmsm_getLocalMaxSlot_asm+0x10>)
  5017ac:	b110      	cbz	r0, 5017b4 <_lrmmsm_getLocalMaxSlot_asm+0xc>
  5017ae:	6820      	ldr	r0, [r4, #0]
  5017b0:	f7b3 b282 	b.w	b4cb8 <A1b155b00+0x15>
  5017b4:	f7b3 b295 	b.w	b4ce2 <A1b155b00+0x3f>
  5017b8:	00205d11 	.word	0x00205d11

005017bc <_initTaskRxDone_addin>:
  5017bc:	f7b0 b2ef 	b.w	b1d9e <A275c7c00+0x61>

005017c0 <hciulp_checkConnParam_asm>:
  5017c0:	4281      	cmp	r1, r0
  5017c2:	e9dd c401 	ldrd	ip, r4, [sp, #4]
  5017c6:	bf28      	it	cs
  5017c8:	2806      	cmpcs	r0, #6
  5017ca:	d301      	bcc.n	5017d0 <hciulp_checkConnParam_asm+0x10>
  5017cc:	f7aa b5f1 	b.w	ac3b2 <A1f5c2200+0xb>
  5017d0:	f7aa b605 	b.w	ac3de <A1f5c2200+0x37>

005017d4 <lmulp_handleLmTimerExpired_asm>:
  5017d4:	f79d b155 	b.w	9ea82 <A95d2ebe8+0x39>

005017d8 <_inqTaskSlotInt_addin>:
  5017d8:	6ee0      	ldr	r0, [r4, #108]	@ 0x6c
  5017da:	2800      	cmp	r0, #0
  5017dc:	bf08      	it	eq
  5017de:	bd10      	popeq	{r4, pc}
  5017e0:	4620      	mov	r0, r4
  5017e2:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  5017e6:	f002 b93f 	b.w	503a68 <_inqTaskSlotInt_patch>

005017ea <_inqTaskDelete_addin>:
  5017ea:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  5017ee:	f002 b967 	b.w	503ac0 <_inqTaskDelete_patch>

005017f2 <_inqTaskStateChange_asm>:
  5017f2:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  5017f6:	f002 b981 	b.w	503afc <_inqTaskStateChange_patch>
	...

005017fc <_mblmTaskStateChange_asm>:
  5017fc:	4620      	mov	r0, r4
  5017fe:	f002 f9af 	bl	503b60 <_mblmTaskStateChange_patch>
  501802:	bd70      	pop	{r4, r5, r6, pc}

00501804 <_pageTaskSlotInt_addin>:
  501804:	2800      	cmp	r0, #0
  501806:	bf08      	it	eq
  501808:	bd10      	popeq	{r4, pc}
  50180a:	4620      	mov	r0, r4
  50180c:	f002 f9fa 	bl	503c04 <_pageTaskSlotInt_patch>
  501810:	f7b5 b2cd 	b.w	b6dae <A433d2800+0x9f>

00501814 <_pageTaskStateChange_addin>:
  501814:	6aa0      	ldr	r0, [r4, #40]	@ 0x28
  501816:	f779 f06d 	bl	7a8f4 <A33927c00>
  50181a:	62a0      	str	r0, [r4, #40]	@ 0x28
  50181c:	4620      	mov	r0, r4
  50181e:	f002 fa13 	bl	503c48 <_pageTaskStateChange_patch>
  501822:	f7b5 b2e9 	b.w	b6df8 <A3b0ba000+0x2f>

00501826 <_pageTaskDeRegisterClockWatch_addin>:
  501826:	f002 ba24 	b.w	503c72 <_pageTaskDeRegisterClockWatch_patch>
	...

0050182c <_pageScanTaskFsmDone_asm>:
  50182c:	2800      	cmp	r0, #0
  50182e:	f046 87ab 	bne.w	508788 <___veneer>
  501832:	f756 b767 	b.w	58704 <A907f2400+0xcf>
  501836:	f756 b76e 	b.w	58716 <A907f2400+0xe1>
	...

0050183c <_escoTaskRxDonePacketCheck_addin>:
  50183c:	680d      	ldr	r5, [r1, #0]
  50183e:	4628      	mov	r0, r5
  501840:	f002 fa34 	bl	503cac <_escoTaskRxDonePacketCheck_patch>
  501844:	4605      	mov	r5, r0
  501846:	f8df 9008 	ldr.w	r9, [pc, #8]	@ 501850 <_escoTaskRxDonePacketCheck_addin+0x14>
  50184a:	f741 b0b2 	b.w	429b2 <A8ba5f280+0x8f>
  50184e:	0000      	.short	0x0000
  501850:	00207554 	.word	0x00207554

00501854 <bt_Reset_asm>:
  501854:	4620      	mov	r0, r4
  501856:	f773 f2e2 	bl	74e1e <Abbd40000+0x20>
  50185a:	f002 fa33 	bl	503cc4 <bt_Reset_patch>
  50185e:	f71b f727 	bl	1d6b0 <A3c0f2200+0x127>
  501862:	f716 b6f6 	b.w	18652 <Afcbab800+0x7b>
	...

00501868 <bthci_cmd_cbb_HandleSet_External_Frame_Configuration_asm>:
  501868:	f002 fa32 	bl	503cd0 <bthci_cmd_cbb_HandleSet_External_Frame_Configuration_replace>
  50186c:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  501870:	f712 b6b2 	b.w	145d8 <Adbdb8000+0x65>

00501874 <bthci_event_SendConnectionlessBroadcastChannelMapChangeEvent_asm>:
  501874:	f002 fa88 	bl	503d88 <bthci_event_SendConnectionlessBroadcastChannelMapChangeEvent_patch>
  501878:	bd10      	pop	{r4, pc}
	...

0050187c <lm_HandleLmpReceivedPdu_addin>:
  50187c:	e8bd 40f0 	ldmia.w	sp!, {r4, r5, r6, r7, lr}
  501880:	f002 bc94 	b.w	5041ac <lm_HandleLmpReceivedPdu_patch>

00501884 <lm_SendLmpVersionReq_addin>:
  501884:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  501888:	f002 bd99 	b.w	5043be <lm_SendLmpVersionReq_patch>

0050188c <bcs_aclTaskCheckKeyRefreshAndPing_asm>:
  50188c:	bf08      	it	eq
  50188e:	e8bd 87f0 	ldmiaeq.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  501892:	f717 b3e8 	b.w	19066 <A907ead00+0x23>

00501896 <bcs_aclTaskSetEncryption_asm>:
  501896:	6563      	str	r3, [r4, #84]	@ 0x54
  501898:	64a3      	str	r3, [r4, #72]	@ 0x48
  50189a:	64e3      	str	r3, [r4, #76]	@ 0x4c
  50189c:	b40f      	push	{r0, r1, r2, r3}
  50189e:	7ba0      	ldrb	r0, [r4, #14]
  5018a0:	f779 f41c 	bl	7b0dc <A1a63b580+0xa>
  5018a4:	65a0      	str	r0, [r4, #88]	@ 0x58
  5018a6:	bc0f      	pop	{r0, r1, r2, r3}
  5018a8:	f884 1064 	strb.w	r1, [r4, #100]	@ 0x64
  5018ac:	f717 b271 	b.w	18d92 <A11962600+0xc1>

005018b0 <_aclTaskRxDone_asm>:
  5018b0:	f718 b720 	b.w	1a6f4 <A27214800+0x1a1>

005018b4 <_aclTaskFsmSetup_asm>:
  5018b4:	f002 fda4 	bl	504400 <_aclTaskFsmSetup_patch>
  5018b8:	f8a4 800c 	strh.w	r8, [r4, #12]
  5018bc:	f717 b5e8 	b.w	19490 <A8874ce00+0x4b>

005018c0 <lm_sam_HandleLmpSamSwitchAcceptedPdu_asm>:
  5018c0:	f002 bed6 	b.w	504670 <lm_sam_HandleLmpSamSwitchAcceptedPdu_patch>

005018c4 <lm_sam_ResetAll_asm>:
  5018c4:	71e6      	strb	r6, [r4, #7]
  5018c6:	f002 ff1d 	bl	504704 <lm_sam_ResetAll_patch>
  5018ca:	bd70      	pop	{r4, r5, r6, pc}

005018cc <_sco_handleScoLinkReqPdu_addin>:
  5018cc:	e8bd 40f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, lr}
  5018d0:	f003 b85c 	b.w	50498c <_sco_handleScoLinkReqPdu_patch>

005018d4 <_sco_procPeerAdd_addin>:
  5018d4:	9801      	ldr	r0, [sp, #4]
  5018d6:	f8b0 10d0 	ldrh.w	r1, [r0, #208]	@ 0xd0
  5018da:	f411 4f80 	tst.w	r1, #16384	@ 0x4000
  5018de:	d106      	bne.n	5018ee <_sco_procPeerAdd_addin+0x1a>
  5018e0:	f76d f48e 	bl	6f200 <A434d8e00+0x60f>
  5018e4:	b140      	cbz	r0, 5018f8 <_sco_procPeerAdd_addin+0x24>
  5018e6:	9901      	ldr	r1, [sp, #4]
  5018e8:	4620      	mov	r0, r4
  5018ea:	f003 f940 	bl	504b6e <check_for_auto_connection_and_set_sco_cmd_type>
  5018ee:	9901      	ldr	r1, [sp, #4]
  5018f0:	f8d1 00e4 	ldr.w	r0, [r1, #228]	@ 0xe4
  5018f4:	f71d b480 	b.w	1f1f8 <A34deff00+0x55>
  5018f8:	f71d b487 	b.w	1f20a <A34deff00+0x67>

005018fc <__tx_NMIHandler_addin>:
  5018fc:	b403      	push	{r0, r1}
  5018fe:	4808      	ldr	r0, [pc, #32]	@ (501920 <__tx_NMIHandler_addin+0x24>)
  501900:	6801      	ldr	r1, [r0, #0]
  501902:	f421 7100 	bic.w	r1, r1, #512	@ 0x200
  501906:	6001      	str	r1, [r0, #0]
  501908:	f640 30dc 	movw	r0, #3036	@ 0xbdc
  50190c:	f2c0 0020 	movt	r0, #32
  501910:	6801      	ldr	r1, [r0, #0]
  501912:	f021 0107 	bic.w	r1, r1, #7
  501916:	1d89      	adds	r1, r1, #6
  501918:	6001      	str	r1, [r0, #0]
  50191a:	bc03      	pop	{r0, r1}
  50191c:	f6fe b428 	b.w	170 <A230a0600+0x3>
  501920:	00338148 	.word	0x00338148

00501924 <clock_ForHowLongIsSleepAllowed_addin>:
  501924:	f24f 5313 	movw	r3, #62739	@ 0xf513
  501928:	f2c0 0307 	movt	r3, #7
  50192c:	6861      	ldr	r1, [r4, #4]
  50192e:	4299      	cmp	r1, r3
  501930:	d003      	beq.n	50193a <clock_ForHowLongIsSleepAllowed_addin+0x16>
  501932:	69e5      	ldr	r5, [r4, #28]
  501934:	1bd6      	subs	r6, r2, r7
  501936:	f77d b589 	b.w	7f44c <A9b9d7200+0x29>
  50193a:	f77d b57f 	b.w	7f43c <A9b9d7200+0x19>
	...

00501940 <FillinFunctionInfo_addin>:
  501940:	6093      	str	r3, [r2, #8]
  501942:	60d3      	str	r3, [r2, #12]
  501944:	6113      	str	r3, [r2, #16]
  501946:	b40f      	push	{r0, r1, r2, r3}
  501948:	f003 fa60 	bl	504e0c <FillinFunctionInfo_patch>
  50194c:	b910      	cbnz	r0, 501954 <FillinFunctionInfo_addin+0x14>
  50194e:	bc0f      	pop	{r0, r1, r2, r3}
  501950:	f7a9 b4dd 	b.w	ab30e <A4422f6d0+0x15>
  501954:	bc0f      	pop	{r0, r1, r2, r3}
  501956:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}

0050195a <Assign_GPIO_Function_addin>:
  50195a:	2c1a      	cmp	r4, #26
  50195c:	d106      	bne.n	50196c <Assign_GPIO_Function_addin+0x12>
  50195e:	f8d1 3200 	ldr.w	r3, [r1, #512]	@ 0x200
  501962:	f643 12f0 	movw	r2, #14832	@ 0x39f0
  501966:	4013      	ands	r3, r2
  501968:	4390      	bics	r0, r2
  50196a:	4318      	orrs	r0, r3
  50196c:	f8c1 0200 	str.w	r0, [r1, #512]	@ 0x200
  501970:	f7a9 b75a 	b.w	ab828 <Ad1f44480+0x73>

00501974 <i2c_master_Write_addin>:
  501974:	f77d f1a1 	bl	7ecba <_tx_v7m_set_int>
  501978:	2003      	movs	r0, #3
  50197a:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
	...

00501980 <mia_getKeepstate0_addin>:
  501980:	f248 1038 	movw	r0, #33080	@ 0x8138
  501984:	f2c0 0033 	movt	r0, #51	@ 0x33
  501988:	6800      	ldr	r0, [r0, #0]
  50198a:	f704 b5b1 	b.w	64f0 <A998ec000+0x3>
	...

00501990 <_rbg_fill_rng_cache_addin>:
  501990:	f003 fa96 	bl	504ec0 <_rbg_fill_rng_cache_patch>
  501994:	f7b0 b584 	b.w	b24a0 <A47dae400+0x45>

00501998 <rtc_getRTCTime_addin>:
  501998:	e8bd 41fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, lr}
  50199c:	f003 baca 	b.w	504f34 <rtc_getRTCTime_patch>

005019a0 <sfi_init_addin>:
  5019a0:	616c      	str	r4, [r5, #20]
  5019a2:	f716 b1ea 	b.w	17d7a <A43917c00+0x21>
	...

005019a8 <pmu_epds_cleanTimedSleep_addin>:
  5019a8:	6001      	str	r1, [r0, #0]
  5019aa:	b500      	push	{lr}
  5019ac:	f003 fb54 	bl	505058 <pmu_epds_cleanTimedSleep_patch>
  5019b0:	bd00      	pop	{pc}
	...

005019b4 <pmu_pds_SleepAllowed_addin>:
  5019b4:	d307      	bcc.n	5019c6 <pmu_pds_SleepAllowed_addin+0x12>
  5019b6:	f246 610c 	movw	r1, #26124	@ 0x660c
  5019ba:	f2c0 0120 	movt	r1, #32
  5019be:	880b      	ldrh	r3, [r1, #0]
  5019c0:	1ad1      	subs	r1, r2, r3
  5019c2:	f700 b74f 	b.w	2864 <A6a734800+0x1f>
  5019c6:	f700 b74f 	b.w	2868 <A6a734800+0x23>
	...

005019cc <pmu_sds_TransitToSDS_addin>:
  5019cc:	f70b f698 	bl	d700 <Aea2ae600+0x81>
  5019d0:	f248 20dc 	movw	r0, #33500	@ 0x82dc
  5019d4:	f2c0 0033 	movt	r0, #51	@ 0x33
  5019d8:	6801      	ldr	r1, [r0, #0]
  5019da:	f041 0101 	orr.w	r1, r1, #1
  5019de:	6001      	str	r1, [r0, #0]
  5019e0:	f70b b694 	b.w	d70c <A95c7ac00+0x9>

005019e4 <pmu_sleep_CheckSleepLimitsAndConfigureSleep_addin_>:
  5019e4:	1c41      	adds	r1, r0, #1
  5019e6:	d100      	bne.n	5019ea <pmu_sleep_CheckSleepLimitsAndConfigureSleep_addin_+0x6>
  5019e8:	2500      	movs	r5, #0
  5019ea:	4428      	add	r0, r5
  5019ec:	f708 f536 	bl	a45c <memset+0x371b>
  5019f0:	f701 b4c3 	b.w	337a <A0951d400+0xdf>

005019f4 <_pmu_sleep_CheckSleepLimitsAndConfigureSleep_addin_XTAL_ON>:
  5019f4:	2801      	cmp	r0, #1
  5019f6:	d901      	bls.n	5019fc <_pmu_sleep_CheckSleepLimitsAndConfigureSleep_addin_XTAL_ON+0x8>
  5019f8:	f701 b460 	b.w	32bc <A0951d400+0x21>
  5019fc:	4668      	mov	r0, sp
  5019fe:	4649      	mov	r1, r9
  501a00:	f003 fb48 	bl	505094 <_pmu_sleep_CheckSleepLimitsAndConfigureSleep_patch_XTAL_ON>
  501a04:	2800      	cmp	r0, #0
  501a06:	d002      	beq.n	501a0e <_pmu_sleep_CheckSleepLimitsAndConfigureSleep_addin_XTAL_ON+0x1a>
  501a08:	2506      	movs	r5, #6
  501a0a:	f701 b4b7 	b.w	337c <A0951d400+0xe1>
  501a0e:	f701 b47f 	b.w	3310 <A0951d400+0x75>

00501a12 <pmu_sleep_AttemptSleep_addin>:
  501a12:	4638      	mov	r0, r7
  501a14:	f003 fb55 	bl	5050c2 <pmu_sleep_AttemptSleep_patch>
  501a18:	f701 f4f3 	bl	3402 <A0951d400+0x167>
  501a1c:	f701 b67b 	b.w	3716 <Ac78a8400+0x63>

00501a20 <watchdog_HardResetHelper_addin>:
  501a20:	f003 bb56 	b.w	5050d0 <watchdog_HardResetHelper_patch>

00501a24 <L2CA_SendFixedChnlData_asm>:
  501a24:	6800      	ldr	r0, [r0, #0]
  501a26:	f8d0 10d8 	ldr.w	r1, [r0, #216]	@ 0xd8
  501a2a:	b159      	cbz	r1, 501a44 <L2CA_SendFixedChnlData_asm+0x20>
  501a2c:	e92d 01ff 	stmdb	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8}
  501a30:	4640      	mov	r0, r8
  501a32:	f003 fb6d 	bl	505110 <L2CA_SendFixedChnlData_patch>
  501a36:	b118      	cbz	r0, 501a40 <L2CA_SendFixedChnlData_asm+0x1c>
  501a38:	e8bd 01ff 	ldmia.w	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8}
  501a3c:	f730 b080 	b.w	31b40 <A95340c00+0x8d>
  501a40:	e8bd 01ff 	ldmia.w	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8}
  501a44:	f730 b081 	b.w	31b4a <A95340c00+0x97>

00501a48 <l2c_link_check_send_pkts_addin>:
  501a48:	e8bd 47ff 	ldmia.w	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, lr}
  501a4c:	f003 bc1a 	b.w	505284 <l2c_link_check_send_pkts_patch>

00501a50 <l2cap_link_flush_tx_complete_pending_table_addin>:
  501a50:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  501a54:	f003 bcee 	b.w	505434 <l2cap_link_flush_tx_complete_pending_table_patch>

00501a58 <l2cap_link_chk_pkt_start_asm>:
  501a58:	d00a      	beq.n	501a70 <l2cap_link_chk_pkt_start_asm+0x18>
  501a5a:	e92d 0fff 	stmdb	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp}
  501a5e:	4631      	mov	r1, r6
  501a60:	f003 fd25 	bl	5054ae <l2cap_link_chk_pkt_start_patch>
  501a64:	d006      	beq.n	501a74 <l2cap_link_chk_pkt_start_asm+0x1c>
  501a66:	e8bd 0fff 	ldmia.w	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp}
  501a6a:	1d30      	adds	r0, r6, #4
  501a6c:	f734 b7c8 	b.w	36a00 <Acb8e0c00+0x35>
  501a70:	f734 b7d4 	b.w	36a1c <Acb8e0c00+0x51>
  501a74:	e8bd 0fff 	ldmia.w	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp}
  501a78:	f735 b00a 	b.w	36a90 <Acb8e0c00+0xc5>

00501a7c <l2cu_release_lcb_asm>:
  501a7c:	4620      	mov	r0, r4
  501a7e:	f003 fd9e 	bl	5055be <l2cu_release_lcb_patch>
  501a82:	4620      	mov	r0, r4
  501a84:	f767 b10c 	b.w	68ca0 <A78415e00+0x8b>

00501a88 <l2cu_find_ccb_by_cid_addin>:
  501a88:	4620      	mov	r0, r4
  501a8a:	e8bd 4030 	ldmia.w	sp!, {r4, r5, lr}
  501a8e:	f003 bda6 	b.w	5055de <l2cu_find_ccb_by_cid_patch>

00501a92 <l2cu_send_peer_info_rsp_addin>:
  501a92:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  501a96:	f003 bdbe 	b.w	505616 <l2cu_send_peer_info_rsp_patch>
	...

00501a9c <PORT_CloseInd_addin>:
  501a9c:	4630      	mov	r0, r6
  501a9e:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  501aa2:	f003 be8f 	b.w	5057c4 <PORT_CloseInd_patch>

00501aa6 <PORT_Read_addin>:
  501aa6:	7e80      	ldrb	r0, [r0, #26]
  501aa8:	f000 00ef 	and.w	r0, r0, #239	@ 0xef
  501aac:	b108      	cbz	r0, 501ab2 <PORT_Read_addin+0xc>
  501aae:	200b      	movs	r0, #11
  501ab0:	bd38      	pop	{r3, r4, r5, pc}
  501ab2:	f704 b303 	b.w	60bc <PORT_Read+0x17>
	...

00501ab8 <avrc_msg_cback_addin>:
  501ab8:	b403      	push	{r0, r1}
  501aba:	980c      	ldr	r0, [sp, #48]	@ 0x30
  501abc:	88c1      	ldrh	r1, [r0, #6]
  501abe:	2902      	cmp	r1, #2
  501ac0:	d105      	bne.n	501ace <avrc_msg_cback_addin+0x16>
  501ac2:	bc03      	pop	{r0, r1}
  501ac4:	9804      	ldr	r0, [sp, #16]
  501ac6:	2800      	cmp	r0, #0
  501ac8:	d004      	beq.n	501ad4 <avrc_msg_cback_addin+0x1c>
  501aca:	f7ca b10d 	b.w	cbce8 <A86018c00+0x2d9>
  501ace:	bc03      	pop	{r0, r1}
  501ad0:	f7ca b10a 	b.w	cbce8 <A86018c00+0x2d9>
  501ad4:	f7c9 b7b3 	b.w	cba3e <A86018c00+0x2f>

00501ad8 <btm_ble_update_resolving_list_addin>:
  501ad8:	f003 ffbb 	bl	505a52 <btm_ble_update_resolving_list_patch>
  501adc:	460d      	mov	r5, r1
  501ade:	f729 b434 	b.w	2b34a <Afc513000+0x7>
	...

00501ae4 <wiced_rtos_init_queue_addin>:
  501ae4:	b118      	cbz	r0, 501aee <wiced_rtos_init_queue_addin+0xa>
  501ae6:	62a5      	str	r5, [r4, #40]	@ 0x28
  501ae8:	6326      	str	r6, [r4, #48]	@ 0x30
  501aea:	f7d1 b4d9 	b.w	d34a0 <wiced_rtos_init_queue+0x1f>
  501aee:	2028      	movs	r0, #40	@ 0x28
  501af0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
	...

00501af4 <btuarth4_Init_addin>:
  501af4:	f004 fe54 	bl	5067a0 <is_use_rts_cts_flow_control>
  501af8:	4603      	mov	r3, r0
  501afa:	460e      	mov	r6, r1
  501afc:	f70d b402 	b.w	f304 <A69f38e00+0x23>

00501b00 <lite_host_process_a2dp_patch>:
  501b00:	4910      	ldr	r1, [pc, #64]	@ (501b44 <lite_host_get_samplerate+0x36>)
  501b02:	eb01 1040 	add.w	r0, r1, r0, lsl #5
  501b06:	8981      	ldrh	r1, [r0, #12]
  501b08:	1c49      	adds	r1, r1, #1
  501b0a:	8181      	strh	r1, [r0, #12]
  501b0c:	4770      	bx	lr

00501b0e <lite_host_get_samplerate>:
  501b0e:	4a0d      	ldr	r2, [pc, #52]	@ (501b44 <lite_host_get_samplerate+0x36>)
  501b10:	f64a 4044 	movw	r0, #44100	@ 0xac44
  501b14:	f892 1076 	ldrb.w	r1, [r2, #118]	@ 0x76
  501b18:	b109      	cbz	r1, 501b1e <lite_host_get_samplerate+0x10>
  501b1a:	2901      	cmp	r1, #1
  501b1c:	d10a      	bne.n	501b34 <lite_host_get_samplerate+0x26>
  501b1e:	f892 1079 	ldrb.w	r1, [r2, #121]	@ 0x79
  501b22:	b141      	cbz	r1, 501b36 <lite_host_get_samplerate+0x28>
  501b24:	2901      	cmp	r1, #1
  501b26:	d009      	beq.n	501b3c <lite_host_get_samplerate+0x2e>
  501b28:	2902      	cmp	r1, #2
  501b2a:	d003      	beq.n	501b34 <lite_host_get_samplerate+0x26>
  501b2c:	2903      	cmp	r1, #3
  501b2e:	d101      	bne.n	501b34 <lite_host_get_samplerate+0x26>
  501b30:	f64b 3080 	movw	r0, #48000	@ 0xbb80
  501b34:	4770      	bx	lr
  501b36:	f44f 507a 	mov.w	r0, #16000	@ 0x3e80
  501b3a:	4770      	bx	lr
  501b3c:	f44f 40fa 	mov.w	r0, #32000	@ 0x7d00
  501b40:	4770      	bx	lr
  501b42:	0000      	.short	0x0000
  501b44:	0020e220 	.word	0x0020e220

00501b48 <g_r_rc_cal_xtal_params_patch_init>:
  501b48:	4903      	ldr	r1, [pc, #12]	@ (501b58 <g_r_rc_cal_xtal_params_patch_init+0x10>)
  501b4a:	4802      	ldr	r0, [pc, #8]	@ (501b54 <g_r_rc_cal_xtal_params_patch_init+0xc>)
  501b4c:	f8c1 00a0 	str.w	r0, [r1, #160]	@ 0xa0
  501b50:	4770      	bx	lr
  501b52:	0000      	.short	0x0000
  501b54:	0809d9b9 	.word	0x0809d9b9
  501b58:	002045a0 	.word	0x002045a0

00501b5c <micro_bcsModeIsAllowed_patch_vf>:
  501b5c:	b570      	push	{r4, r5, r6, lr}
  501b5e:	4605      	mov	r5, r0
  501b60:	f7a0 f35f 	bl	a2222 <Ac5aaf400>
  501b64:	2400      	movs	r4, #0
  501b66:	b938      	cbnz	r0, 501b78 <micro_bcsModeIsAllowed_patch_vf+0x1c>
  501b68:	4816      	ldr	r0, [pc, #88]	@ (501bc4 <micro_bcs_patch_init+0xa>)
  501b6a:	f890 003b 	ldrb.w	r0, [r0, #59]	@ 0x3b
  501b6e:	07c0      	lsls	r0, r0, #31
  501b70:	d102      	bne.n	501b78 <micro_bcsModeIsAllowed_patch_vf+0x1c>
  501b72:	f7b0 f3ed 	bl	b2350 <A6ba53a00>
  501b76:	b108      	cbz	r0, 501b7c <micro_bcsModeIsAllowed_patch_vf+0x20>
  501b78:	602c      	str	r4, [r5, #0]
  501b7a:	e010      	b.n	501b9e <micro_bcsModeIsAllowed_patch_vf+0x42>
  501b7c:	4e12      	ldr	r6, [pc, #72]	@ (501bc8 <micro_bcs_patch_init+0xe>)
  501b7e:	60b4      	str	r4, [r6, #8]
  501b80:	4c12      	ldr	r4, [pc, #72]	@ (501bcc <micro_bcs_patch_init+0x12>)
  501b82:	6820      	ldr	r0, [r4, #0]
  501b84:	f440 7080 	orr.w	r0, r0, #256	@ 0x100
  501b88:	6020      	str	r0, [r4, #0]
  501b8a:	f77c f59b 	bl	7e6c4 <Adb6be000>
  501b8e:	6028      	str	r0, [r5, #0]
  501b90:	6820      	ldr	r0, [r4, #0]
  501b92:	f420 7080 	bic.w	r0, r0, #256	@ 0x100
  501b96:	6020      	str	r0, [r4, #0]
  501b98:	f2af 003f 	subw	r0, pc, #63	@ 0x3f
  501b9c:	60b0      	str	r0, [r6, #8]
  501b9e:	2001      	movs	r0, #1
  501ba0:	bd70      	pop	{r4, r5, r6, pc}

00501ba2 <pmu_sds_patch_init>:
  501ba2:	f2af 0047 	subw	r0, pc, #71	@ 0x47
  501ba6:	4908      	ldr	r1, [pc, #32]	@ (501bc8 <micro_bcs_patch_init+0xe>)
  501ba8:	6088      	str	r0, [r1, #8]
  501baa:	4770      	bx	lr

00501bac <micro_bcsNormalModeTransitionInit_patch_vf>:
  501bac:	b510      	push	{r4, lr}
  501bae:	f77c f319 	bl	7e1e4 <Adbb66600>
  501bb2:	4907      	ldr	r1, [pc, #28]	@ (501bd0 <micro_bcs_patch_init+0x16>)
  501bb4:	7008      	strb	r0, [r1, #0]
  501bb6:	2000      	movs	r0, #0
  501bb8:	bd10      	pop	{r4, pc}

00501bba <micro_bcs_patch_init>:
  501bba:	f2af 000f 	subw	r0, pc, #15
  501bbe:	4902      	ldr	r1, [pc, #8]	@ (501bc8 <micro_bcs_patch_init+0xe>)
  501bc0:	6008      	str	r0, [r1, #0]
  501bc2:	4770      	bx	lr
  501bc4:	00201040 	.word	0x00201040
  501bc8:	00207d08 	.word	0x00207d08
  501bcc:	00200bdc 	.word	0x00200bdc
  501bd0:	002100b8 	.word	0x002100b8

00501bd4 <_advTaskProgHW_patch>:
  501bd4:	4817      	ldr	r0, [pc, #92]	@ (501c34 <_advTaskParseConnReq_pkt_param_validate_patch+0x56>)
  501bd6:	4918      	ldr	r1, [pc, #96]	@ (501c38 <_advTaskParseConnReq_pkt_param_validate_patch+0x5a>)
  501bd8:	8a00      	ldrh	r0, [r0, #16]
  501bda:	6008      	str	r0, [r1, #0]
  501bdc:	4770      	bx	lr

00501bde <_advTaskParseConnReq_pkt_param_validate_patch>:
  501bde:	88c1      	ldrh	r1, [r0, #6]
  501be0:	f640 437b 	movw	r3, #3195	@ 0xc7b
  501be4:	1f8a      	subs	r2, r1, #6
  501be6:	429a      	cmp	r2, r3
  501be8:	d220      	bcs.n	501c2c <_advTaskParseConnReq_pkt_param_validate_patch+0x4e>
  501bea:	8903      	ldrh	r3, [r0, #8]
  501bec:	f5b3 7ffa 	cmp.w	r3, #500	@ 0x1f4
  501bf0:	d21c      	bcs.n	501c2c <_advTaskParseConnReq_pkt_param_validate_patch+0x4e>
  501bf2:	8942      	ldrh	r2, [r0, #10]
  501bf4:	2a0a      	cmp	r2, #10
  501bf6:	d319      	bcc.n	501c2c <_advTaskParseConnReq_pkt_param_validate_patch+0x4e>
  501bf8:	f5b2 6f48 	cmp.w	r2, #3200	@ 0xc80
  501bfc:	d816      	bhi.n	501c2c <_advTaskParseConnReq_pkt_param_validate_patch+0x4e>
  501bfe:	1c5b      	adds	r3, r3, #1
  501c00:	434b      	muls	r3, r1
  501c02:	ebb3 0f82 	cmp.w	r3, r2, lsl #2
  501c06:	da11      	bge.n	501c2c <_advTaskParseConnReq_pkt_param_validate_patch+0x4e>
  501c08:	78c2      	ldrb	r2, [r0, #3]
  501c0a:	b17a      	cbz	r2, 501c2c <_advTaskParseConnReq_pkt_param_validate_patch+0x4e>
  501c0c:	1e4b      	subs	r3, r1, #1
  501c0e:	2b08      	cmp	r3, #8
  501c10:	dd00      	ble.n	501c14 <_advTaskParseConnReq_pkt_param_validate_patch+0x36>
  501c12:	2308      	movs	r3, #8
  501c14:	429a      	cmp	r2, r3
  501c16:	dc09      	bgt.n	501c2c <_advTaskParseConnReq_pkt_param_validate_patch+0x4e>
  501c18:	8882      	ldrh	r2, [r0, #4]
  501c1a:	428a      	cmp	r2, r1
  501c1c:	d806      	bhi.n	501c2c <_advTaskParseConnReq_pkt_param_validate_patch+0x4e>
  501c1e:	7c40      	ldrb	r0, [r0, #17]
  501c20:	f3c0 0004 	ubfx	r0, r0, #0, #5
  501c24:	2805      	cmp	r0, #5
  501c26:	d301      	bcc.n	501c2c <_advTaskParseConnReq_pkt_param_validate_patch+0x4e>
  501c28:	2810      	cmp	r0, #16
  501c2a:	d901      	bls.n	501c30 <_advTaskParseConnReq_pkt_param_validate_patch+0x52>
  501c2c:	2000      	movs	r0, #0
  501c2e:	4770      	bx	lr
  501c30:	2001      	movs	r0, #1
  501c32:	4770      	bx	lr
  501c34:	002014e0 	.word	0x002014e0
  501c38:	00318304 	.word	0x00318304

00501c3c <bcsulp_connIsRcvdPktValid>:
  501c3c:	b570      	push	{r4, r5, r6, lr}
  501c3e:	4606      	mov	r6, r0
  501c40:	4842      	ldr	r0, [pc, #264]	@ (501d4c <_connTaskSlotInt_patch+0x1c>)
  501c42:	6805      	ldr	r5, [r0, #0]
  501c44:	2100      	movs	r1, #0
  501c46:	4628      	mov	r0, r5
  501c48:	f761 f29e 	bl	63188 <A2b610400>
  501c4c:	4604      	mov	r4, r0
  501c4e:	f005 0003 	and.w	r0, r5, #3
  501c52:	2801      	cmp	r0, #1
  501c54:	d013      	beq.n	501c7e <bcsulp_connIsRcvdPktValid+0x42>
  501c56:	b134      	cbz	r4, 501c66 <bcsulp_connIsRcvdPktValid+0x2a>
  501c58:	f896 00e0 	ldrb.w	r0, [r6, #224]	@ 0xe0
  501c5c:	0780      	lsls	r0, r0, #30
  501c5e:	d502      	bpl.n	501c66 <bcsulp_connIsRcvdPktValid+0x2a>
  501c60:	2c04      	cmp	r4, #4
  501c62:	d318      	bcc.n	501c96 <bcsulp_connIsRcvdPktValid+0x5a>
  501c64:	1f24      	subs	r4, r4, #4
  501c66:	43e8      	mvns	r0, r5
  501c68:	0780      	lsls	r0, r0, #30
  501c6a:	d00a      	beq.n	501c82 <bcsulp_connIsRcvdPktValid+0x46>
  501c6c:	6d30      	ldr	r0, [r6, #80]	@ 0x50
  501c6e:	2101      	movs	r1, #1
  501c70:	f761 f5d1 	bl	63816 <A61b58400>
  501c74:	42a0      	cmp	r0, r4
  501c76:	d30e      	bcc.n	501c96 <bcsulp_connIsRcvdPktValid+0x5a>
  501c78:	07a8      	lsls	r0, r5, #30
  501c7a:	d006      	beq.n	501c8a <bcsulp_connIsRcvdPktValid+0x4e>
  501c7c:	e009      	b.n	501c92 <bcsulp_connIsRcvdPktValid+0x56>
  501c7e:	b144      	cbz	r4, 501c92 <bcsulp_connIsRcvdPktValid+0x56>
  501c80:	e7ea      	b.n	501c58 <bcsulp_connIsRcvdPktValid+0x1c>
  501c82:	2cfb      	cmp	r4, #251	@ 0xfb
  501c84:	d807      	bhi.n	501c96 <bcsulp_connIsRcvdPktValid+0x5a>
  501c86:	b134      	cbz	r4, 501c96 <bcsulp_connIsRcvdPktValid+0x5a>
  501c88:	e7f6      	b.n	501c78 <bcsulp_connIsRcvdPktValid+0x3c>
  501c8a:	4630      	mov	r0, r6
  501c8c:	f790 f741 	bl	92b12 <A4b43fa00>
  501c90:	b108      	cbz	r0, 501c96 <bcsulp_connIsRcvdPktValid+0x5a>
  501c92:	2001      	movs	r0, #1
  501c94:	bd70      	pop	{r4, r5, r6, pc}
  501c96:	2000      	movs	r0, #0
  501c98:	bd70      	pop	{r4, r5, r6, pc}

00501c9a <check_and_report_phy_update_event>:
  501c9a:	0789      	lsls	r1, r1, #30
  501c9c:	d50c      	bpl.n	501cb8 <check_and_report_phy_update_event+0x1e>
  501c9e:	6d01      	ldr	r1, [r0, #80]	@ 0x50
  501ca0:	6bca      	ldr	r2, [r1, #60]	@ 0x3c
  501ca2:	0113      	lsls	r3, r2, #4
  501ca4:	d508      	bpl.n	501cb8 <check_and_report_phy_update_event+0x1e>
  501ca6:	f022 6200 	bic.w	r2, r2, #134217728	@ 0x8000000
  501caa:	63ca      	str	r2, [r1, #60]	@ 0x3c
  501cac:	6d00      	ldr	r0, [r0, #80]	@ 0x50
  501cae:	f890 10de 	ldrb.w	r1, [r0, #222]	@ 0xde
  501cb2:	2013      	movs	r0, #19
  501cb4:	f789 b5ca 	b.w	8b84c <A2b420800+0x8ae>
  501cb8:	4770      	bx	lr

00501cba <_connTaskRxDone_patch>:
  501cba:	f8b0 208c 	ldrh.w	r2, [r0, #140]	@ 0x8c
  501cbe:	0792      	lsls	r2, r2, #30
  501cc0:	d111      	bne.n	501ce6 <_connTaskRxDone_patch+0x2c>
  501cc2:	0749      	lsls	r1, r1, #29
  501cc4:	d50f      	bpl.n	501ce6 <_connTaskRxDone_patch+0x2c>
  501cc6:	f8b0 10a4 	ldrh.w	r1, [r0, #164]	@ 0xa4
  501cca:	f081 0104 	eor.w	r1, r1, #4
  501cce:	f8a0 10a4 	strh.w	r1, [r0, #164]	@ 0xa4
  501cd2:	481f      	ldr	r0, [pc, #124]	@ (501d50 <_connTaskSlotInt_patch+0x20>)
  501cd4:	0749      	lsls	r1, r1, #29
  501cd6:	6801      	ldr	r1, [r0, #0]
  501cd8:	d502      	bpl.n	501ce0 <_connTaskRxDone_patch+0x26>
  501cda:	f041 1104 	orr.w	r1, r1, #262148	@ 0x40004
  501cde:	e001      	b.n	501ce4 <_connTaskRxDone_patch+0x2a>
  501ce0:	f021 1104 	bic.w	r1, r1, #262148	@ 0x40004
  501ce4:	6001      	str	r1, [r0, #0]
  501ce6:	4770      	bx	lr

00501ce8 <_connTaskSwitch_patch>:
  501ce8:	b510      	push	{r4, lr}
  501cea:	4604      	mov	r4, r0
  501cec:	f890 0081 	ldrb.w	r0, [r0, #129]	@ 0x81
  501cf0:	2801      	cmp	r0, #1
  501cf2:	d001      	beq.n	501cf8 <_connTaskSwitch_patch+0x10>
  501cf4:	2802      	cmp	r0, #2
  501cf6:	d10e      	bne.n	501d16 <_connTaskSwitch_patch+0x2e>
  501cf8:	f8d4 10a8 	ldr.w	r1, [r4, #168]	@ 0xa8
  501cfc:	69e0      	ldr	r0, [r4, #28]
  501cfe:	f779 f18c 	bl	7b01a <Ac2af2800>
  501d02:	4601      	mov	r1, r0
  501d04:	f8b4 00a2 	ldrh.w	r0, [r4, #162]	@ 0xa2
  501d08:	b128      	cbz	r0, 501d16 <_connTaskSwitch_patch+0x2e>
  501d0a:	4288      	cmp	r0, r1
  501d0c:	d803      	bhi.n	501d16 <_connTaskSwitch_patch+0x2e>
  501d0e:	f779 f385 	bl	7b41c <A5208d900>
  501d12:	2001      	movs	r0, #1
  501d14:	bd10      	pop	{r4, pc}
  501d16:	2000      	movs	r0, #0
  501d18:	bd10      	pop	{r4, pc}

00501d1a <_connTaskTxDone_patch>:
  501d1a:	f890 114e 	ldrb.w	r1, [r0, #334]	@ 0x14e
  501d1e:	07c9      	lsls	r1, r1, #31
  501d20:	d005      	beq.n	501d2e <_connTaskTxDone_patch+0x14>
  501d22:	6d00      	ldr	r0, [r0, #80]	@ 0x50
  501d24:	2101      	movs	r1, #1
  501d26:	f890 00de 	ldrb.w	r0, [r0, #222]	@ 0xde
  501d2a:	f76f b399 	b.w	71460 <A8b8f4a00>
  501d2e:	4770      	bx	lr

00501d30 <_connTaskSlotInt_patch>:
  501d30:	f891 208b 	ldrb.w	r2, [r1, #139]	@ 0x8b
  501d34:	0792      	lsls	r2, r2, #30
  501d36:	d406      	bmi.n	501d46 <_connTaskSlotInt_patch+0x16>
  501d38:	6d09      	ldr	r1, [r1, #80]	@ 0x50
  501d3a:	f8b1 1056 	ldrh.w	r1, [r1, #86]	@ 0x56
  501d3e:	4281      	cmp	r1, r0
  501d40:	dc01      	bgt.n	501d46 <_connTaskSlotInt_patch+0x16>
  501d42:	2001      	movs	r0, #1
  501d44:	4770      	bx	lr
  501d46:	2000      	movs	r0, #0
  501d48:	4770      	bx	lr
  501d4a:	0000      	.short	0x0000
  501d4c:	00318b98 	.word	0x00318b98
  501d50:	00318b68 	.word	0x00318b68

00501d54 <bcsulp_updateInitAddr_patch>:
  501d54:	e92d 5fff 	stmdb	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  501d58:	f44f 1846 	mov.w	r8, #3244032	@ 0x318000
  501d5c:	4681      	mov	r9, r0
  501d5e:	6f0d      	ldr	r5, [r1, #112]	@ 0x70
  501d60:	f8d8 0340 	ldr.w	r0, [r8, #832]	@ 0x340
  501d64:	4692      	mov	sl, r2
  501d66:	469b      	mov	fp, r3
  501d68:	2701      	movs	r7, #1
  501d6a:	f000 0601 	and.w	r6, r0, #1
  501d6e:	f891 002e 	ldrb.w	r0, [r1, #46]	@ 0x2e
  501d72:	2801      	cmp	r0, #1
  501d74:	d002      	beq.n	501d7c <bcsulp_updateInitAddr_patch+0x28>
  501d76:	6be8      	ldr	r0, [r5, #60]	@ 0x3c
  501d78:	0140      	lsls	r0, r0, #5
  501d7a:	d56a      	bpl.n	501e52 <bcsulp_updateInitAddr_patch+0xfe>
  501d7c:	f895 4063 	ldrb.w	r4, [r5, #99]	@ 0x63
  501d80:	f7b1 f4ee 	bl	b3760 <A19674400>
  501d84:	2800      	cmp	r0, #0
  501d86:	d064      	beq.n	501e52 <bcsulp_updateInitAddr_patch+0xfe>
  501d88:	4651      	mov	r1, sl
  501d8a:	4658      	mov	r0, fp
  501d8c:	f761 f3f5 	bl	6357a <Aaa30c400>
  501d90:	b130      	cbz	r0, 501da0 <bcsulp_updateInitAddr_patch+0x4c>
  501d92:	f7b1 f4d7 	bl	b3744 <A77f5ac00>
  501d96:	b118      	cbz	r0, 501da0 <bcsulp_updateInitAddr_patch+0x4c>
  501d98:	4658      	mov	r0, fp
  501d9a:	f7b1 f59c 	bl	b38d6 <Acd038e00>
  501d9e:	e003      	b.n	501da8 <bcsulp_updateInitAddr_patch+0x54>
  501da0:	4659      	mov	r1, fp
  501da2:	4650      	mov	r0, sl
  501da4:	f7b1 f5d0 	bl	b3948 <Aa2b2ec40>
  501da8:	f8c5 017c 	str.w	r0, [r5, #380]	@ 0x17c
  501dac:	2c02      	cmp	r4, #2
  501dae:	d001      	beq.n	501db4 <bcsulp_updateInitAddr_patch+0x60>
  501db0:	2c03      	cmp	r4, #3
  501db2:	d107      	bne.n	501dc4 <bcsulp_updateInitAddr_patch+0x70>
  501db4:	b120      	cbz	r0, 501dc0 <bcsulp_updateInitAddr_patch+0x6c>
  501db6:	f890 102f 	ldrb.w	r1, [r0, #47]	@ 0x2f
  501dba:	b109      	cbz	r1, 501dc0 <bcsulp_updateInitAddr_patch+0x6c>
  501dbc:	3030      	adds	r0, #48	@ 0x30
  501dbe:	e005      	b.n	501dcc <bcsulp_updateInitAddr_patch+0x78>
  501dc0:	f004 0401 	and.w	r4, r4, #1
  501dc4:	4621      	mov	r1, r4
  501dc6:	2000      	movs	r0, #0
  501dc8:	f77a f5ea 	bl	7c9a0 <Aa2b6bc00>
  501dcc:	4a25      	ldr	r2, [pc, #148]	@ (501e64 <bcsulp_updateInitAddr_patch+0x110>)
  501dce:	6801      	ldr	r1, [r0, #0]
  501dd0:	6011      	str	r1, [r2, #0]
  501dd2:	1d11      	adds	r1, r2, #4
  501dd4:	8880      	ldrh	r0, [r0, #4]
  501dd6:	6008      	str	r0, [r1, #0]
  501dd8:	4822      	ldr	r0, [pc, #136]	@ (501e64 <bcsulp_updateInitAddr_patch+0x110>)
  501dda:	4922      	ldr	r1, [pc, #136]	@ (501e64 <bcsulp_updateInitAddr_patch+0x110>)
  501ddc:	3848      	subs	r0, #72	@ 0x48
  501dde:	392c      	subs	r1, #44	@ 0x2c
  501de0:	b17c      	cbz	r4, 501e02 <bcsulp_updateInitAddr_patch+0xae>
  501de2:	6802      	ldr	r2, [r0, #0]
  501de4:	b136      	cbz	r6, 501df4 <bcsulp_updateInitAddr_patch+0xa0>
  501de6:	f442 0280 	orr.w	r2, r2, #4194304	@ 0x400000
  501dea:	6002      	str	r2, [r0, #0]
  501dec:	6808      	ldr	r0, [r1, #0]
  501dee:	f440 4080 	orr.w	r0, r0, #16384	@ 0x4000
  501df2:	e015      	b.n	501e20 <bcsulp_updateInitAddr_patch+0xcc>
  501df4:	f042 0240 	orr.w	r2, r2, #64	@ 0x40
  501df8:	6002      	str	r2, [r0, #0]
  501dfa:	6808      	ldr	r0, [r1, #0]
  501dfc:	f040 0040 	orr.w	r0, r0, #64	@ 0x40
  501e00:	e00e      	b.n	501e20 <bcsulp_updateInitAddr_patch+0xcc>
  501e02:	6802      	ldr	r2, [r0, #0]
  501e04:	b136      	cbz	r6, 501e14 <bcsulp_updateInitAddr_patch+0xc0>
  501e06:	f422 0280 	bic.w	r2, r2, #4194304	@ 0x400000
  501e0a:	6002      	str	r2, [r0, #0]
  501e0c:	6808      	ldr	r0, [r1, #0]
  501e0e:	f420 4080 	bic.w	r0, r0, #16384	@ 0x4000
  501e12:	e005      	b.n	501e20 <bcsulp_updateInitAddr_patch+0xcc>
  501e14:	f022 0240 	bic.w	r2, r2, #64	@ 0x40
  501e18:	6002      	str	r2, [r0, #0]
  501e1a:	6808      	ldr	r0, [r1, #0]
  501e1c:	f020 0040 	bic.w	r0, r0, #64	@ 0x40
  501e20:	6008      	str	r0, [r1, #0]
  501e22:	f8d8 1270 	ldr.w	r1, [r8, #624]	@ 0x270
  501e26:	9100      	str	r1, [sp, #0]
  501e28:	f8d8 0274 	ldr.w	r0, [r8, #628]	@ 0x274
  501e2c:	9001      	str	r0, [sp, #4]
  501e2e:	f899 000e 	ldrb.w	r0, [r9, #14]
  501e32:	a902      	add	r1, sp, #8
  501e34:	f779 f159 	bl	7b0ea <Aa0bd2a00>
  501e38:	4669      	mov	r1, sp
  501e3a:	a802      	add	r0, sp, #8
  501e3c:	f779 f130 	bl	7b0a0 <Aca2d5000>
  501e40:	3008      	adds	r0, #8
  501e42:	288c      	cmp	r0, #140	@ 0x8c
  501e44:	d305      	bcc.n	501e52 <bcsulp_updateInitAddr_patch+0xfe>
  501e46:	f779 f531 	bl	7b8ac <Ae0797000>
  501e4a:	2000      	movs	r0, #0
  501e4c:	f7aa f6f5 	bl	acc3a <A06621618>
  501e50:	2700      	movs	r7, #0
  501e52:	6be8      	ldr	r0, [r5, #60]	@ 0x3c
  501e54:	f020 6080 	bic.w	r0, r0, #67108864	@ 0x4000000
  501e58:	63e8      	str	r0, [r5, #60]	@ 0x3c
  501e5a:	b004      	add	sp, #16
  501e5c:	4638      	mov	r0, r7
  501e5e:	e8bd 9ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
  501e62:	0000      	.short	0x0000
  501e64:	00318bb0 	.word	0x00318bb0

00501e68 <_dhmulp_getTxLcp_addin_patch>:
  501e68:	e92d 41fc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, lr}
  501e6c:	4606      	mov	r6, r0
  501e6e:	7c40      	ldrb	r0, [r0, #17]
  501e70:	4680      	mov	r8, r0
  501e72:	f77a f386 	bl	7c582 <Aae30ea80>
  501e76:	4605      	mov	r5, r0
  501e78:	4640      	mov	r0, r8
  501e7a:	f784 f023 	bl	85ec4 <A0733e800>
  501e7e:	0007      	movs	r7, r0
  501e80:	d045      	beq.n	501f0e <_dhmulp_getTxLcp_addin_patch+0xa6>
  501e82:	f107 0008 	add.w	r0, r7, #8
  501e86:	f77a f19e 	bl	7c1c6 <slist_get>
  501e8a:	0004      	movs	r4, r0
  501e8c:	d104      	bne.n	501e98 <_dhmulp_getTxLcp_addin_patch+0x30>
  501e8e:	f107 000c 	add.w	r0, r7, #12
  501e92:	f77a f198 	bl	7c1c6 <slist_get>
  501e96:	4604      	mov	r4, r0
  501e98:	6034      	str	r4, [r6, #0]
  501e9a:	2003      	movs	r0, #3
  501e9c:	7430      	strb	r0, [r6, #16]
  501e9e:	7b20      	ldrb	r0, [r4, #12]
  501ea0:	60f0      	str	r0, [r6, #12]
  501ea2:	f104 0014 	add.w	r0, r4, #20
  501ea6:	60b0      	str	r0, [r6, #8]
  501ea8:	6070      	str	r0, [r6, #4]
  501eaa:	6861      	ldr	r1, [r4, #4]
  501eac:	4607      	mov	r7, r0
  501eae:	b109      	cbz	r1, 501eb4 <_dhmulp_getTxLcp_addin_patch+0x4c>
  501eb0:	4628      	mov	r0, r5
  501eb2:	4788      	blx	r1
  501eb4:	4620      	mov	r0, r4
  501eb6:	f7bb f4a9 	bl	bd80c <A5faef000>
  501eba:	2800      	cmp	r0, #0
  501ebc:	d027      	beq.n	501f0e <_dhmulp_getTxLcp_addin_patch+0xa6>
  501ebe:	68c0      	ldr	r0, [r0, #12]
  501ec0:	0780      	lsls	r0, r0, #30
  501ec2:	d524      	bpl.n	501f0e <_dhmulp_getTxLcp_addin_patch+0xa6>
  501ec4:	f895 00dd 	ldrb.w	r0, [r5, #221]	@ 0xdd
  501ec8:	783c      	ldrb	r4, [r7, #0]
  501eca:	2801      	cmp	r0, #1
  501ecc:	d101      	bne.n	501ed2 <_dhmulp_getTxLcp_addin_patch+0x6a>
  501ece:	2c06      	cmp	r4, #6
  501ed0:	d01d      	beq.n	501f0e <_dhmulp_getTxLcp_addin_patch+0xa6>
  501ed2:	2120      	movs	r1, #32
  501ed4:	4640      	mov	r0, r8
  501ed6:	f79c f584 	bl	9e9e2 <A5ac3a800>
  501eda:	f895 00dd 	ldrb.w	r0, [r5, #221]	@ 0xdd
  501ede:	2801      	cmp	r0, #1
  501ee0:	d115      	bne.n	501f0e <_dhmulp_getTxLcp_addin_patch+0xa6>
  501ee2:	2c05      	cmp	r4, #5
  501ee4:	d113      	bne.n	501f0e <_dhmulp_getTxLcp_addin_patch+0xa6>
  501ee6:	2000      	movs	r0, #0
  501ee8:	e9cd 0000 	strd	r0, r0, [sp]
  501eec:	2200      	movs	r2, #0
  501eee:	f895 00de 	ldrb.w	r0, [r5, #222]	@ 0xde
  501ef2:	4613      	mov	r3, r2
  501ef4:	f762 f0bd 	bl	64072 <Ac5920500>
  501ef8:	6be8      	ldr	r0, [r5, #60]	@ 0x3c
  501efa:	2102      	movs	r1, #2
  501efc:	f040 0004 	orr.w	r0, r0, #4
  501f00:	63e8      	str	r0, [r5, #60]	@ 0x3c
  501f02:	f895 00de 	ldrb.w	r0, [r5, #222]	@ 0xde
  501f06:	e8bd 41fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, lr}
  501f0a:	f762 b098 	b.w	6403e <A2c2f0200>
  501f0e:	e8bd 81fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, pc}
	...

00501f14 <lculp_handleBcsulpReport_patch>:
  501f14:	b570      	push	{r4, r5, r6, lr}
  501f16:	4606      	mov	r6, r0
  501f18:	7905      	ldrb	r5, [r0, #4]
  501f1a:	8840      	ldrh	r0, [r0, #2]
  501f1c:	f77a f331 	bl	7c582 <Aae30ea80>
  501f20:	0004      	movs	r4, r0
  501f22:	d02a      	beq.n	501f7a <lculp_handleBcsulpReport_patch+0x66>
  501f24:	2d0f      	cmp	r5, #15
  501f26:	d006      	beq.n	501f36 <lculp_handleBcsulpReport_patch+0x22>
  501f28:	2d11      	cmp	r5, #17
  501f2a:	d00c      	beq.n	501f46 <lculp_handleBcsulpReport_patch+0x32>
  501f2c:	4630      	mov	r0, r6
  501f2e:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  501f32:	f789 b66d 	b.w	8bc10 <A133c9000>
  501f36:	6be0      	ldr	r0, [r4, #60]	@ 0x3c
  501f38:	02c0      	lsls	r0, r0, #11
  501f3a:	d51e      	bpl.n	501f7a <lculp_handleBcsulpReport_patch+0x66>
  501f3c:	6ca0      	ldr	r0, [r4, #72]	@ 0x48
  501f3e:	f440 7000 	orr.w	r0, r0, #512	@ 0x200
  501f42:	64a0      	str	r0, [r4, #72]	@ 0x48
  501f44:	e00e      	b.n	501f64 <lculp_handleBcsulpReport_patch+0x50>
  501f46:	4820      	ldr	r0, [pc, #128]	@ (501fc8 <_lculp_endPHYUpdateProcedure+0x4c>)
  501f48:	7800      	ldrb	r0, [r0, #0]
  501f4a:	06c0      	lsls	r0, r0, #27
  501f4c:	d515      	bpl.n	501f7a <lculp_handleBcsulpReport_patch+0x66>
  501f4e:	6c60      	ldr	r0, [r4, #68]	@ 0x44
  501f50:	0580      	lsls	r0, r0, #22
  501f52:	d50c      	bpl.n	501f6e <lculp_handleBcsulpReport_patch+0x5a>
  501f54:	f894 00de 	ldrb.w	r0, [r4, #222]	@ 0xde
  501f58:	f79c f531 	bl	9e9be <A840f6400>
  501f5c:	6c60      	ldr	r0, [r4, #68]	@ 0x44
  501f5e:	f420 7000 	bic.w	r0, r0, #512	@ 0x200
  501f62:	6460      	str	r0, [r4, #68]	@ 0x44
  501f64:	4620      	mov	r0, r4
  501f66:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  501f6a:	f789 b47d 	b.w	8b868 <A93c18c00>
  501f6e:	6ca0      	ldr	r0, [r4, #72]	@ 0x48
  501f70:	0581      	lsls	r1, r0, #22
  501f72:	d502      	bpl.n	501f7a <lculp_handleBcsulpReport_patch+0x66>
  501f74:	f420 7000 	bic.w	r0, r0, #512	@ 0x200
  501f78:	64a0      	str	r0, [r4, #72]	@ 0x48
  501f7a:	bd70      	pop	{r4, r5, r6, pc}

00501f7c <_lculp_endPHYUpdateProcedure>:
  501f7c:	b570      	push	{r4, r5, r6, lr}
  501f7e:	4604      	mov	r4, r0
  501f80:	460e      	mov	r6, r1
  501f82:	461d      	mov	r5, r3
  501f84:	b11a      	cbz	r2, 501f8e <_lculp_endPHYUpdateProcedure+0x12>
  501f86:	f894 00de 	ldrb.w	r0, [r4, #222]	@ 0xde
  501f8a:	f79c f518 	bl	9e9be <A840f6400>
  501f8e:	2000      	movs	r0, #0
  501f90:	f884 0186 	strb.w	r0, [r4, #390]	@ 0x186
  501f94:	6be0      	ldr	r0, [r4, #60]	@ 0x3c
  501f96:	0301      	lsls	r1, r0, #12
  501f98:	d402      	bmi.n	501fa0 <_lculp_endPHYUpdateProcedure+0x24>
  501f9a:	b15e      	cbz	r6, 501fb4 <_lculp_endPHYUpdateProcedure+0x38>
  501f9c:	0101      	lsls	r1, r0, #4
  501f9e:	d409      	bmi.n	501fb4 <_lculp_endPHYUpdateProcedure+0x38>
  501fa0:	f420 2000 	bic.w	r0, r0, #524288	@ 0x80000
  501fa4:	63e0      	str	r0, [r4, #60]	@ 0x3c
  501fa6:	2d17      	cmp	r5, #23
  501fa8:	d100      	bne.n	501fac <_lculp_endPHYUpdateProcedure+0x30>
  501faa:	2500      	movs	r5, #0
  501fac:	4629      	mov	r1, r5
  501fae:	4620      	mov	r0, r4
  501fb0:	f7a2 f287 	bl	a44c2 <Aed150b00>
  501fb4:	6c60      	ldr	r0, [r4, #68]	@ 0x44
  501fb6:	f420 5000 	bic.w	r0, r0, #8192	@ 0x2000
  501fba:	6460      	str	r0, [r4, #68]	@ 0x44
  501fbc:	4620      	mov	r0, r4
  501fbe:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  501fc2:	f789 b451 	b.w	8b868 <A93c18c00>
  501fc6:	0000      	.short	0x0000
  501fc8:	002014e0 	.word	0x002014e0

00501fcc <lmulp_isRemotePHYValid_patch>:
  501fcc:	b510      	push	{r4, lr}
  501fce:	4603      	mov	r3, r0
  501fd0:	780a      	ldrb	r2, [r1, #0]
  501fd2:	2000      	movs	r0, #0
  501fd4:	b10a      	cbz	r2, 501fda <lmulp_isRemotePHYValid_patch+0xe>
  501fd6:	784c      	ldrb	r4, [r1, #1]
  501fd8:	b904      	cbnz	r4, 501fdc <lmulp_isRemotePHYValid_patch+0x10>
  501fda:	201e      	movs	r0, #30
  501fdc:	f002 0203 	and.w	r2, r2, #3
  501fe0:	701a      	strb	r2, [r3, #0]
  501fe2:	7849      	ldrb	r1, [r1, #1]
  501fe4:	f001 0103 	and.w	r1, r1, #3
  501fe8:	7059      	strb	r1, [r3, #1]
  501fea:	bd10      	pop	{r4, pc}

00501fec <lmulp_handlePHYUpdateProcedure_patch>:
  501fec:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  501ff0:	4604      	mov	r4, r0
  501ff2:	2500      	movs	r5, #0
  501ff4:	f890 0186 	ldrb.w	r0, [r0, #390]	@ 0x186
  501ff8:	462f      	mov	r7, r5
  501ffa:	2802      	cmp	r0, #2
  501ffc:	d153      	bne.n	5020a6 <lmulp_handlePHYUpdateProcedure_patch+0xba>
  501ffe:	2701      	movs	r7, #1
  502000:	2a18      	cmp	r2, #24
  502002:	d008      	beq.n	502016 <lmulp_handlePHYUpdateProcedure_patch+0x2a>
  502004:	2a16      	cmp	r2, #22
  502006:	d035      	beq.n	502074 <lmulp_handlePHYUpdateProcedure_patch+0x88>
  502008:	2a0d      	cmp	r2, #13
  50200a:	d03b      	beq.n	502084 <lmulp_handlePHYUpdateProcedure_patch+0x98>
  50200c:	2a11      	cmp	r2, #17
  50200e:	d03b      	beq.n	502088 <lmulp_handlePHYUpdateProcedure_patch+0x9c>
  502010:	2a07      	cmp	r2, #7
  502012:	d041      	beq.n	502098 <lmulp_handlePHYUpdateProcedure_patch+0xac>
  502014:	e047      	b.n	5020a6 <lmulp_handlePHYUpdateProcedure_patch+0xba>
  502016:	f101 0614 	add.w	r6, r1, #20
  50201a:	f894 00de 	ldrb.w	r0, [r4, #222]	@ 0xde
  50201e:	f79c f4ce 	bl	9e9be <A840f6400>
  502022:	7870      	ldrb	r0, [r6, #1]
  502024:	b150      	cbz	r0, 50203c <lmulp_handlePHYUpdateProcedure_patch+0x50>
  502026:	2803      	cmp	r0, #3
  502028:	d006      	beq.n	502038 <lmulp_handlePHYUpdateProcedure_patch+0x4c>
  50202a:	78b1      	ldrb	r1, [r6, #2]
  50202c:	2903      	cmp	r1, #3
  50202e:	d003      	beq.n	502038 <lmulp_handlePHYUpdateProcedure_patch+0x4c>
  502030:	2804      	cmp	r0, #4
  502032:	d201      	bcs.n	502038 <lmulp_handlePHYUpdateProcedure_patch+0x4c>
  502034:	2904      	cmp	r1, #4
  502036:	d305      	bcc.n	502044 <lmulp_handlePHYUpdateProcedure_patch+0x58>
  502038:	2520      	movs	r5, #32
  50203a:	e02e      	b.n	50209a <lmulp_handlePHYUpdateProcedure_patch+0xae>
  50203c:	78b1      	ldrb	r1, [r6, #2]
  50203e:	2900      	cmp	r1, #0
  502040:	d1f3      	bne.n	50202a <lmulp_handlePHYUpdateProcedure_patch+0x3e>
  502042:	e02a      	b.n	50209a <lmulp_handlePHYUpdateProcedure_patch+0xae>
  502044:	f8b6 1003 	ldrh.w	r1, [r6, #3]
  502048:	f894 00de 	ldrb.w	r0, [r4, #222]	@ 0xde
  50204c:	f797 f5fd 	bl	99c4a <A5231aa00>
  502050:	b140      	cbz	r0, 502064 <lmulp_handlePHYUpdateProcedure_patch+0x78>
  502052:	f894 00de 	ldrb.w	r0, [r4, #222]	@ 0xde
  502056:	4631      	mov	r1, r6
  502058:	f770 f544 	bl	72ae4 <A4b8bd900>
  50205c:	2002      	movs	r0, #2
  50205e:	f884 0186 	strb.w	r0, [r4, #390]	@ 0x186
  502062:	e020      	b.n	5020a6 <lmulp_handlePHYUpdateProcedure_patch+0xba>
  502064:	2028      	movs	r0, #40	@ 0x28
  502066:	f804 0fcf 	strb.w	r0, [r4, #207]!
  50206a:	2101      	movs	r1, #1
  50206c:	7be0      	ldrb	r0, [r4, #15]
  50206e:	f76f f1f7 	bl	71460 <A8b8f4a00>
  502072:	e018      	b.n	5020a6 <lmulp_handlePHYUpdateProcedure_patch+0xba>
  502074:	f894 00de 	ldrb.w	r0, [r4, #222]	@ 0xde
  502078:	f504 72c0 	add.w	r2, r4, #384	@ 0x180
  50207c:	2117      	movs	r1, #23
  50207e:	f7a2 f312 	bl	a46a6 <A42e0f400>
  502082:	e010      	b.n	5020a6 <lmulp_handlePHYUpdateProcedure_patch+0xba>
  502084:	7d4d      	ldrb	r5, [r1, #21]
  502086:	e000      	b.n	50208a <lmulp_handlePHYUpdateProcedure_patch+0x9e>
  502088:	7d8d      	ldrb	r5, [r1, #22]
  50208a:	2d23      	cmp	r5, #35	@ 0x23
  50208c:	d105      	bne.n	50209a <lmulp_handlePHYUpdateProcedure_patch+0xae>
  50208e:	2123      	movs	r1, #35	@ 0x23
  502090:	4620      	mov	r0, r4
  502092:	f7a2 f216 	bl	a44c2 <Aed150b00>
  502096:	e006      	b.n	5020a6 <lmulp_handlePHYUpdateProcedure_patch+0xba>
  502098:	251a      	movs	r5, #26
  50209a:	462b      	mov	r3, r5
  50209c:	2201      	movs	r2, #1
  50209e:	2100      	movs	r1, #0
  5020a0:	4620      	mov	r0, r4
  5020a2:	f789 f4c5 	bl	8ba30 <A69411400>
  5020a6:	4638      	mov	r0, r7
  5020a8:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

005020ac <lmulp_lcp_GetLcpInfo_patch>:
  5020ac:	4601      	mov	r1, r0
  5020ae:	2000      	movs	r0, #0
  5020b0:	7d09      	ldrb	r1, [r1, #20]
  5020b2:	2913      	cmp	r1, #19
  5020b4:	d003      	beq.n	5020be <lmulp_lcp_GetLcpInfo_patch+0x12>
  5020b6:	2907      	cmp	r1, #7
  5020b8:	d100      	bne.n	5020bc <lmulp_lcp_GetLcpInfo_patch+0x10>
  5020ba:	4805      	ldr	r0, [pc, #20]	@ (5020d0 <lmulp_lcp_GetLcpInfo_patch_init+0xc>)
  5020bc:	4770      	bx	lr
  5020be:	4804      	ldr	r0, [pc, #16]	@ (5020d0 <lmulp_lcp_GetLcpInfo_patch_init+0xc>)
  5020c0:	3810      	subs	r0, #16
  5020c2:	4770      	bx	lr

005020c4 <lmulp_lcp_GetLcpInfo_patch_init>:
  5020c4:	f2af 001b 	subw	r0, pc, #27
  5020c8:	4902      	ldr	r1, [pc, #8]	@ (5020d4 <lmulp_lcp_GetLcpInfo_patch_init+0x10>)
  5020ca:	f8c1 0188 	str.w	r0, [r1, #392]	@ 0x188
  5020ce:	4770      	bx	lr
  5020d0:	00508df4 	.word	0x00508df4
  5020d4:	00207fa4 	.word	0x00207fa4

005020d8 <lmulp_handleRxLcp_patch>:
  5020d8:	b510      	push	{r4, lr}
  5020da:	461c      	mov	r4, r3
  5020dc:	281f      	cmp	r0, #31
  5020de:	d21b      	bcs.n	502118 <lmulp_handleRxLcp_patch+0x40>
  5020e0:	4b1c      	ldr	r3, [pc, #112]	@ (502154 <lmulp_handleRxLcpPingRsp_patch+0x8>)
  5020e2:	5c1b      	ldrb	r3, [r3, r0]
  5020e4:	428b      	cmp	r3, r1
  5020e6:	d117      	bne.n	502118 <lmulp_handleRxLcp_patch+0x40>
  5020e8:	f892 10dd 	ldrb.w	r1, [r2, #221]	@ 0xdd
  5020ec:	b169      	cbz	r1, 50210a <lmulp_handleRxLcp_patch+0x32>
  5020ee:	280e      	cmp	r0, #14
  5020f0:	d012      	beq.n	502118 <lmulp_handleRxLcp_patch+0x40>
  5020f2:	2810      	cmp	r0, #16
  5020f4:	d010      	beq.n	502118 <lmulp_handleRxLcp_patch+0x40>
  5020f6:	2817      	cmp	r0, #23
  5020f8:	d00e      	beq.n	502118 <lmulp_handleRxLcp_patch+0x40>
  5020fa:	2819      	cmp	r0, #25
  5020fc:	d00c      	beq.n	502118 <lmulp_handleRxLcp_patch+0x40>
  5020fe:	281d      	cmp	r0, #29
  502100:	d00a      	beq.n	502118 <lmulp_handleRxLcp_patch+0x40>
  502102:	281e      	cmp	r0, #30
  502104:	d008      	beq.n	502118 <lmulp_handleRxLcp_patch+0x40>
  502106:	2001      	movs	r0, #1
  502108:	bd10      	pop	{r4, pc}
  50210a:	b128      	cbz	r0, 502118 <lmulp_handleRxLcp_patch+0x40>
  50210c:	2801      	cmp	r0, #1
  50210e:	d003      	beq.n	502118 <lmulp_handleRxLcp_patch+0x40>
  502110:	2818      	cmp	r0, #24
  502112:	d001      	beq.n	502118 <lmulp_handleRxLcp_patch+0x40>
  502114:	2808      	cmp	r0, #8
  502116:	d1f2      	bne.n	5020fe <lmulp_handleRxLcp_patch+0x26>
  502118:	4601      	mov	r1, r0
  50211a:	4610      	mov	r0, r2
  50211c:	f797 f540 	bl	99ba0 <A36e19000>
  502120:	6860      	ldr	r0, [r4, #4]
  502122:	2100      	movs	r1, #0
  502124:	f797 f4b5 	bl	99a92 <Aeae65400>
  502128:	2000      	movs	r0, #0
  50212a:	bd10      	pop	{r4, pc}

0050212c <lmulp_handleRxLcpUnknownRsp_patch>:
  50212c:	b570      	push	{r4, r5, r6, lr}
  50212e:	4605      	mov	r5, r0
  502130:	7d48      	ldrb	r0, [r1, #21]
  502132:	460c      	mov	r4, r1
  502134:	2812      	cmp	r0, #18
  502136:	d103      	bne.n	502140 <lmulp_handleRxLcpUnknownRsp_patch+0x14>
  502138:	f895 00de 	ldrb.w	r0, [r5, #222]	@ 0xde
  50213c:	f79c f43f 	bl	9e9be <A840f6400>
  502140:	4621      	mov	r1, r4
  502142:	4628      	mov	r0, r5
  502144:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  502148:	f798 b070 	b.w	9a22c <A17253800>

0050214c <lmulp_handleRxLcpPingRsp_patch>:
  50214c:	f890 00de 	ldrb.w	r0, [r0, #222]	@ 0xde
  502150:	f79c b435 	b.w	9e9be <A840f6400>
  502154:	00508e04 	.word	0x00508e04

00502158 <rm_checkAndMoveLEConnectionsToAON_patch>:
  502158:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  50215c:	4840      	ldr	r0, [pc, #256]	@ (502260 <rm_checkAndMoveLEConnectionsToAON_patch+0x108>)
  50215e:	4941      	ldr	r1, [pc, #260]	@ (502264 <rm_checkAndMoveLEConnectionsToAON_patch+0x10c>)
  502160:	7e40      	ldrb	r0, [r0, #25]
  502162:	7809      	ldrb	r1, [r1, #0]
  502164:	4288      	cmp	r0, r1
  502166:	d902      	bls.n	50216e <rm_checkAndMoveLEConnectionsToAON_patch+0x16>
  502168:	2000      	movs	r0, #0
  50216a:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  50216e:	4d3e      	ldr	r5, [pc, #248]	@ (502268 <rm_checkAndMoveLEConnectionsToAON_patch+0x110>)
  502170:	6be8      	ldr	r0, [r5, #60]	@ 0x3c
  502172:	07c0      	lsls	r0, r0, #31
  502174:	d001      	beq.n	50217a <rm_checkAndMoveLEConnectionsToAON_patch+0x22>
  502176:	2001      	movs	r0, #1
  502178:	e7f7      	b.n	50216a <rm_checkAndMoveLEConnectionsToAON_patch+0x12>
  50217a:	f77c f59a 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  50217e:	4681      	mov	r9, r0
  502180:	483b      	ldr	r0, [pc, #236]	@ (502270 <rm_checkAndMoveLEConnectionsToAON_patch+0x118>)
  502182:	f8df 80e8 	ldr.w	r8, [pc, #232]	@ 50226c <rm_checkAndMoveLEConnectionsToAON_patch+0x114>
  502186:	2400      	movs	r4, #0
  502188:	7802      	ldrb	r2, [r0, #0]
  50218a:	f8d8 0000 	ldr.w	r0, [r8]
  50218e:	e060      	b.n	502252 <rm_checkAndMoveLEConnectionsToAON_patch+0xfa>
  502190:	eb00 0184 	add.w	r1, r0, r4, lsl #2
  502194:	6809      	ldr	r1, [r1, #0]
  502196:	b3e1      	cbz	r1, 502212 <rm_checkAndMoveLEConnectionsToAON_patch+0xba>
  502198:	42a9      	cmp	r1, r5
  50219a:	d059      	beq.n	502250 <rm_checkAndMoveLEConnectionsToAON_patch+0xf8>
  50219c:	eb00 0084 	add.w	r0, r0, r4, lsl #2
  5021a0:	6806      	ldr	r6, [r0, #0]
  5021a2:	8f48      	ldrh	r0, [r1, #58]	@ 0x3a
  5021a4:	f506 76d0 	add.w	r6, r6, #416	@ 0x1a0
  5021a8:	2801      	cmp	r0, #1
  5021aa:	d154      	bne.n	502256 <rm_checkAndMoveLEConnectionsToAON_patch+0xfe>
  5021ac:	f8d1 03a8 	ldr.w	r0, [r1, #936]	@ 0x3a8
  5021b0:	bb80      	cbnz	r0, 502214 <rm_checkAndMoveLEConnectionsToAON_patch+0xbc>
  5021b2:	1d30      	adds	r0, r6, #4
  5021b4:	f74f f51c 	bl	51bf0 <A79d4d200>
  5021b8:	f8d8 0000 	ldr.w	r0, [r8]
  5021bc:	f44f 7a72 	mov.w	sl, #968	@ 0x3c8
  5021c0:	eb00 0784 	add.w	r7, r0, r4, lsl #2
  5021c4:	4652      	mov	r2, sl
  5021c6:	6839      	ldr	r1, [r7, #0]
  5021c8:	4827      	ldr	r0, [pc, #156]	@ (502268 <rm_checkAndMoveLEConnectionsToAON_patch+0x110>)
  5021ca:	f752 f25c 	bl	54686 <__aeabi_memcpy>
  5021ce:	7c30      	ldrb	r0, [r6, #16]
  5021d0:	2816      	cmp	r0, #22
  5021d2:	d110      	bne.n	5021f6 <rm_checkAndMoveLEConnectionsToAON_patch+0x9e>
  5021d4:	4827      	ldr	r0, [pc, #156]	@ (502274 <rm_checkAndMoveLEConnectionsToAON_patch+0x11c>)
  5021d6:	f8d6 30e4 	ldr.w	r3, [r6, #228]	@ 0xe4
  5021da:	f1a0 02e4 	sub.w	r2, r0, #228	@ 0xe4
  5021de:	36ec      	adds	r6, #236	@ 0xec
  5021e0:	f102 01ec 	add.w	r1, r2, #236	@ 0xec
  5021e4:	f502 7282 	add.w	r2, r2, #260	@ 0x104
  5021e8:	42b3      	cmp	r3, r6
  5021ea:	d102      	bne.n	5021f2 <rm_checkAndMoveLEConnectionsToAON_patch+0x9a>
  5021ec:	e9c0 1200 	strd	r1, r2, [r0]
  5021f0:	e001      	b.n	5021f6 <rm_checkAndMoveLEConnectionsToAON_patch+0x9e>
  5021f2:	e9c0 2100 	strd	r2, r1, [r0]
  5021f6:	6838      	ldr	r0, [r7, #0]
  5021f8:	f8d0 03a8 	ldr.w	r0, [r0, #936]	@ 0x3a8
  5021fc:	b910      	cbnz	r0, 502204 <rm_checkAndMoveLEConnectionsToAON_patch+0xac>
  5021fe:	481e      	ldr	r0, [pc, #120]	@ (502278 <rm_checkAndMoveLEConnectionsToAON_patch+0x120>)
  502200:	f8c5 03ac 	str.w	r0, [r5, #940]	@ 0x3ac
  502204:	4646      	mov	r6, r8
  502206:	6838      	ldr	r0, [r7, #0]
  502208:	4651      	mov	r1, sl
  50220a:	f77d f6cd 	bl	7ffa8 <__aeabi_memclr>
  50220e:	6830      	ldr	r0, [r6, #0]
  502210:	e001      	b.n	502216 <rm_checkAndMoveLEConnectionsToAON_patch+0xbe>
  502212:	e01d      	b.n	502250 <rm_checkAndMoveLEConnectionsToAON_patch+0xf8>
  502214:	e01f      	b.n	502256 <rm_checkAndMoveLEConnectionsToAON_patch+0xfe>
  502216:	eb00 0084 	add.w	r0, r0, r4, lsl #2
  50221a:	6005      	str	r5, [r0, #0]
  50221c:	f8c5 51f0 	str.w	r5, [r5, #496]	@ 0x1f0
  502220:	6800      	ldr	r0, [r0, #0]
  502222:	f500 70d0 	add.w	r0, r0, #416	@ 0x1a0
  502226:	7d41      	ldrb	r1, [r0, #21]
  502228:	2903      	cmp	r1, #3
  50222a:	d006      	beq.n	50223a <rm_checkAndMoveLEConnectionsToAON_patch+0xe2>
  50222c:	2901      	cmp	r1, #1
  50222e:	d006      	beq.n	50223e <rm_checkAndMoveLEConnectionsToAON_patch+0xe6>
  502230:	2902      	cmp	r1, #2
  502232:	d009      	beq.n	502248 <rm_checkAndMoveLEConnectionsToAON_patch+0xf0>
  502234:	2904      	cmp	r1, #4
  502236:	d009      	beq.n	50224c <rm_checkAndMoveLEConnectionsToAON_patch+0xf4>
  502238:	e00d      	b.n	502256 <rm_checkAndMoveLEConnectionsToAON_patch+0xfe>
  50223a:	4910      	ldr	r1, [pc, #64]	@ (50227c <rm_checkAndMoveLEConnectionsToAON_patch+0x124>)
  50223c:	e000      	b.n	502240 <rm_checkAndMoveLEConnectionsToAON_patch+0xe8>
  50223e:	4910      	ldr	r1, [pc, #64]	@ (502280 <rm_checkAndMoveLEConnectionsToAON_patch+0x128>)
  502240:	1d00      	adds	r0, r0, #4
  502242:	f74f f4cc 	bl	51bde <Ab1201200>
  502246:	e006      	b.n	502256 <rm_checkAndMoveLEConnectionsToAON_patch+0xfe>
  502248:	490e      	ldr	r1, [pc, #56]	@ (502284 <rm_checkAndMoveLEConnectionsToAON_patch+0x12c>)
  50224a:	e7f9      	b.n	502240 <rm_checkAndMoveLEConnectionsToAON_patch+0xe8>
  50224c:	490e      	ldr	r1, [pc, #56]	@ (502288 <rm_checkAndMoveLEConnectionsToAON_patch+0x130>)
  50224e:	e7f7      	b.n	502240 <rm_checkAndMoveLEConnectionsToAON_patch+0xe8>
  502250:	1c64      	adds	r4, r4, #1
  502252:	4294      	cmp	r4, r2
  502254:	db9c      	blt.n	502190 <rm_checkAndMoveLEConnectionsToAON_patch+0x38>
  502256:	4648      	mov	r0, r9
  502258:	f77c f52f 	bl	7ecba <_tx_v7m_set_int>
  50225c:	e78b      	b.n	502176 <rm_checkAndMoveLEConnectionsToAON_patch+0x1e>
  50225e:	0000      	.short	0x0000
  502260:	002014a0 	.word	0x002014a0
  502264:	00205c90 	.word	0x00205c90
  502268:	002016f8 	.word	0x002016f8
  50226c:	00201494 	.word	0x00201494
  502270:	00201492 	.word	0x00201492
  502274:	0020197c 	.word	0x0020197c
  502278:	00201aa0 	.word	0x00201aa0
  50227c:	00200e00 	.word	0x00200e00
  502280:	00200df0 	.word	0x00200df0
  502284:	00200df8 	.word	0x00200df8
  502288:	00200e08 	.word	0x00200e08

0050228c <smulp_handleFlushRxData_patch>:
  50228c:	b510      	push	{r4, lr}
  50228e:	f77a f178 	bl	7c582 <Aae30ea80>
  502292:	4604      	mov	r4, r0
  502294:	f890 00dd 	ldrb.w	r0, [r0, #221]	@ 0xdd
  502298:	b110      	cbz	r0, 5022a0 <smulp_handleFlushRxData_patch+0x14>
  50229a:	2801      	cmp	r0, #1
  50229c:	d017      	beq.n	5022ce <smulp_handleFlushRxData_patch+0x42>
  50229e:	e023      	b.n	5022e8 <smulp_handleFlushRxData_patch+0x5c>
  5022a0:	6be0      	ldr	r0, [r4, #60]	@ 0x3c
  5022a2:	0700      	lsls	r0, r0, #28
  5022a4:	f894 00c8 	ldrb.w	r0, [r4, #200]	@ 0xc8
  5022a8:	d406      	bmi.n	5022b8 <smulp_handleFlushRxData_patch+0x2c>
  5022aa:	2803      	cmp	r0, #3
  5022ac:	d012      	beq.n	5022d4 <smulp_handleFlushRxData_patch+0x48>
  5022ae:	2812      	cmp	r0, #18
  5022b0:	d010      	beq.n	5022d4 <smulp_handleFlushRxData_patch+0x48>
  5022b2:	2805      	cmp	r0, #5
  5022b4:	d00e      	beq.n	5022d4 <smulp_handleFlushRxData_patch+0x48>
  5022b6:	e017      	b.n	5022e8 <smulp_handleFlushRxData_patch+0x5c>
  5022b8:	280f      	cmp	r0, #15
  5022ba:	d00b      	beq.n	5022d4 <smulp_handleFlushRxData_patch+0x48>
  5022bc:	2802      	cmp	r0, #2
  5022be:	d009      	beq.n	5022d4 <smulp_handleFlushRxData_patch+0x48>
  5022c0:	2804      	cmp	r0, #4
  5022c2:	d007      	beq.n	5022d4 <smulp_handleFlushRxData_patch+0x48>
  5022c4:	2813      	cmp	r0, #19
  5022c6:	d005      	beq.n	5022d4 <smulp_handleFlushRxData_patch+0x48>
  5022c8:	2806      	cmp	r0, #6
  5022ca:	d003      	beq.n	5022d4 <smulp_handleFlushRxData_patch+0x48>
  5022cc:	e00c      	b.n	5022e8 <smulp_handleFlushRxData_patch+0x5c>
  5022ce:	6c60      	ldr	r0, [r4, #68]	@ 0x44
  5022d0:	0740      	lsls	r0, r0, #29
  5022d2:	d509      	bpl.n	5022e8 <smulp_handleFlushRxData_patch+0x5c>
  5022d4:	223d      	movs	r2, #61	@ 0x3d
  5022d6:	4611      	mov	r1, r2
  5022d8:	4620      	mov	r0, r4
  5022da:	f798 f045 	bl	9a368 <A9d30d800>
  5022de:	2000      	movs	r0, #0
  5022e0:	f884 00c8 	strb.w	r0, [r4, #200]	@ 0xc8
  5022e4:	2001      	movs	r0, #1
  5022e6:	bd10      	pop	{r4, pc}
  5022e8:	2000      	movs	r0, #0
  5022ea:	bd10      	pop	{r4, pc}

005022ec <_testulp_Start>:
  5022ec:	b570      	push	{r4, r5, r6, lr}
  5022ee:	4604      	mov	r4, r0
  5022f0:	f774 f431 	bl	76b56 <bcs_pmuWaitForBtClock>
  5022f4:	4e22      	ldr	r6, [pc, #136]	@ (502380 <_testulp_Start+0x94>)
  5022f6:	2000      	movs	r0, #0
  5022f8:	f44f 1546 	mov.w	r5, #3244032	@ 0x318000
  5022fc:	7430      	strb	r0, [r6, #16]
  5022fe:	4821      	ldr	r0, [pc, #132]	@ (502384 <_testulp_Start+0x98>)
  502300:	6801      	ldr	r1, [r0, #0]
  502302:	b911      	cbnz	r1, 50230a <_testulp_Start+0x1e>
  502304:	f8d5 1094 	ldr.w	r1, [r5, #148]	@ 0x94
  502308:	6001      	str	r1, [r0, #0]
  50230a:	20be      	movs	r0, #190	@ 0xbe
  50230c:	f8c5 0094 	str.w	r0, [r5, #148]	@ 0x94
  502310:	2000      	movs	r0, #0
  502312:	f742 f2d1 	bl	448b8 <Ad8abd400>
  502316:	481c      	ldr	r0, [pc, #112]	@ (502388 <_testulp_Start+0x9c>)
  502318:	6901      	ldr	r1, [r0, #16]
  50231a:	f041 0101 	orr.w	r1, r1, #1
  50231e:	6101      	str	r1, [r0, #16]
  502320:	6801      	ldr	r1, [r0, #0]
  502322:	f041 0101 	orr.w	r1, r1, #1
  502326:	6001      	str	r1, [r0, #0]
  502328:	79a0      	ldrb	r0, [r4, #6]
  50232a:	b1c0      	cbz	r0, 50235e <_testulp_Start+0x72>
  50232c:	7c60      	ldrb	r0, [r4, #17]
  50232e:	2801      	cmp	r0, #1
  502330:	d000      	beq.n	502334 <_testulp_Start+0x48>
  502332:	2000      	movs	r0, #0
  502334:	f757 f4b6 	bl	59ca4 <Adb5a9400>
  502338:	79b2      	ldrb	r2, [r6, #6]
  50233a:	4914      	ldr	r1, [pc, #80]	@ (50238c <_testulp_Start+0xa0>)
  50233c:	f44f 0082 	mov.w	r0, #4259840	@ 0x410000
  502340:	b1ba      	cbz	r2, 502372 <_testulp_Start+0x86>
  502342:	4a13      	ldr	r2, [pc, #76]	@ (502390 <_testulp_Start+0xa4>)
  502344:	6812      	ldr	r2, [r2, #0]
  502346:	f8c0 2150 	str.w	r2, [r0, #336]	@ 0x150
  50234a:	4812      	ldr	r0, [pc, #72]	@ (502394 <_testulp_Start+0xa8>)
  50234c:	6800      	ldr	r0, [r0, #0]
  50234e:	6008      	str	r0, [r1, #0]
  502350:	480b      	ldr	r0, [pc, #44]	@ (502380 <_testulp_Start+0x94>)
  502352:	f7bb f067 	bl	bd424 <A44705800>
  502356:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  50235a:	f774 b1f2 	b.w	76742 <bcs_pmuReleaseBtClock>
  50235e:	7922      	ldrb	r2, [r4, #4]
  502360:	7961      	ldrb	r1, [r4, #5]
  502362:	6820      	ldr	r0, [r4, #0]
  502364:	f7bb f4ef 	bl	bdd46 <A504c2000>
  502368:	480b      	ldr	r0, [pc, #44]	@ (502398 <_testulp_Start+0xac>)
  50236a:	8a80      	ldrh	r0, [r0, #20]
  50236c:	f8c5 0304 	str.w	r0, [r5, #772]	@ 0x304
  502370:	e7e2      	b.n	502338 <_testulp_Start+0x4c>
  502372:	4a0a      	ldr	r2, [pc, #40]	@ (50239c <_testulp_Start+0xb0>)
  502374:	6812      	ldr	r2, [r2, #0]
  502376:	f8c0 2150 	str.w	r2, [r0, #336]	@ 0x150
  50237a:	4809      	ldr	r0, [pc, #36]	@ (5023a0 <_testulp_Start+0xb4>)
  50237c:	e7e6      	b.n	50234c <_testulp_Start+0x60>
  50237e:	0000      	.short	0x0000
  502380:	0020f124 	.word	0x0020f124
  502384:	00207538 	.word	0x00207538
  502388:	00650160 	.word	0x00650160
  50238c:	004104e0 	.word	0x004104e0
  502390:	0020f7b4 	.word	0x0020f7b4
  502394:	0020f7bc 	.word	0x0020f7bc
  502398:	002014e0 	.word	0x002014e0
  50239c:	0020f7b8 	.word	0x0020f7b8
  5023a0:	0020f7c0 	.word	0x0020f7c0

005023a4 <ulp_getRand_patch>:
  5023a4:	b510      	push	{r4, lr}
  5023a6:	f7b0 f099 	bl	b24dc <wiced_hal_get_pseudo_rand_number>
  5023aa:	4902      	ldr	r1, [pc, #8]	@ (5023b4 <ulp_getRand_patch+0x10>)
  5023ac:	6008      	str	r0, [r1, #0]
  5023ae:	f020 4000 	bic.w	r0, r0, #2147483648	@ 0x80000000
  5023b2:	bd10      	pop	{r4, pc}
  5023b4:	00202950 	.word	0x00202950

005023b8 <gci_hw_set_mode_patch>:
  5023b8:	b570      	push	{r4, r5, r6, lr}
  5023ba:	4823      	ldr	r0, [pc, #140]	@ (502448 <bcs_coex_gci_patch_init+0xa>)
  5023bc:	7800      	ldrb	r0, [r0, #0]
  5023be:	2804      	cmp	r0, #4
  5023c0:	d337      	bcc.n	502432 <gci_hw_set_mode_patch+0x7a>
  5023c2:	4a22      	ldr	r2, [pc, #136]	@ (50244c <bcs_coex_gci_patch_init+0xe>)
  5023c4:	f44f 00ca 	mov.w	r0, #6619136	@ 0x650000
  5023c8:	7811      	ldrb	r1, [r2, #0]
  5023ca:	088b      	lsrs	r3, r1, #2
  5023cc:	6403      	str	r3, [r0, #64]	@ 0x40
  5023ce:	6c44      	ldr	r4, [r0, #68]	@ 0x44
  5023d0:	078b      	lsls	r3, r1, #30
  5023d2:	0edb      	lsrs	r3, r3, #27
  5023d4:	25ff      	movs	r5, #255	@ 0xff
  5023d6:	fa05 f603 	lsl.w	r6, r5, r3
  5023da:	43b4      	bics	r4, r6
  5023dc:	2611      	movs	r6, #17
  5023de:	409e      	lsls	r6, r3
  5023e0:	4326      	orrs	r6, r4
  5023e2:	6446      	str	r6, [r0, #68]	@ 0x44
  5023e4:	2600      	movs	r6, #0
  5023e6:	6406      	str	r6, [r0, #64]	@ 0x40
  5023e8:	4b19      	ldr	r3, [pc, #100]	@ (502450 <bcs_coex_gci_patch_init+0x12>)
  5023ea:	781c      	ldrb	r4, [r3, #0]
  5023ec:	ea44 1101 	orr.w	r1, r4, r1, lsl #4
  5023f0:	f8c0 1218 	str.w	r1, [r0, #536]	@ 0x218
  5023f4:	7851      	ldrb	r1, [r2, #1]
  5023f6:	088a      	lsrs	r2, r1, #2
  5023f8:	6402      	str	r2, [r0, #64]	@ 0x40
  5023fa:	6c43      	ldr	r3, [r0, #68]	@ 0x44
  5023fc:	078a      	lsls	r2, r1, #30
  5023fe:	0ed2      	lsrs	r2, r2, #27
  502400:	4095      	lsls	r5, r2
  502402:	43ab      	bics	r3, r5
  502404:	2502      	movs	r5, #2
  502406:	4095      	lsls	r5, r2
  502408:	431d      	orrs	r5, r3
  50240a:	6445      	str	r5, [r0, #68]	@ 0x44
  50240c:	6406      	str	r6, [r0, #64]	@ 0x40
  50240e:	ea44 1101 	orr.w	r1, r4, r1, lsl #4
  502412:	f441 3180 	orr.w	r1, r1, #65536	@ 0x10000
  502416:	f8c0 121c 	str.w	r1, [r0, #540]	@ 0x21c
  50241a:	f04f 1101 	mov.w	r1, #65537	@ 0x10001
  50241e:	f8c0 1220 	str.w	r1, [r0, #544]	@ 0x220
  502422:	2101      	movs	r1, #1
  502424:	f8c0 1224 	str.w	r1, [r0, #548]	@ 0x224
  502428:	480a      	ldr	r0, [pc, #40]	@ (502454 <bcs_coex_gci_patch_init+0x16>)
  50242a:	6801      	ldr	r1, [r0, #0]
  50242c:	f441 5100 	orr.w	r1, r1, #8192	@ 0x2000
  502430:	6001      	str	r1, [r0, #0]
  502432:	bd70      	pop	{r4, r5, r6, pc}

00502434 <_ecsi_gci_Init_patch>:
  502434:	4909      	ldr	r1, [pc, #36]	@ (50245c <bcs_coex_gci_patch_init+0x1e>)
  502436:	4808      	ldr	r0, [pc, #32]	@ (502458 <bcs_coex_gci_patch_init+0x1a>)
  502438:	6008      	str	r0, [r1, #0]
  50243a:	f73e b1bc 	b.w	407b6 <A5d811200>

0050243e <bcs_coex_gci_patch_init>:
  50243e:	f2af 000b 	subw	r0, pc, #11
  502442:	4907      	ldr	r1, [pc, #28]	@ (502460 <bcs_coex_gci_patch_init+0x22>)
  502444:	6008      	str	r0, [r1, #0]
  502446:	4770      	bx	lr
  502448:	00206956 	.word	0x00206956
  50244c:	002100b9 	.word	0x002100b9
  502450:	00206953 	.word	0x00206953
  502454:	00320234 	.word	0x00320234
  502458:	02dc6c00 	.word	0x02dc6c00
  50245c:	00206994 	.word	0x00206994
  502460:	002069cc 	.word	0x002069cc

00502464 <rfp_patch_init>:
  502464:	4904      	ldr	r1, [pc, #16]	@ (502478 <rfp_IqCalCfg+0x6>)
  502466:	2000      	movs	r0, #0
  502468:	6008      	str	r0, [r1, #0]
  50246a:	4770      	bx	lr

0050246c <rfp_TssiCalCfg>:
  50246c:	4903      	ldr	r1, [pc, #12]	@ (50247c <rfp_IqCalCfg+0xa>)
  50246e:	6008      	str	r0, [r1, #0]
  502470:	4770      	bx	lr

00502472 <rfp_IqCalCfg>:
  502472:	4902      	ldr	r1, [pc, #8]	@ (50247c <rfp_IqCalCfg+0xa>)
  502474:	6048      	str	r0, [r1, #4]
  502476:	4770      	bx	lr
  502478:	00205030 	.word	0x00205030
  50247c:	00204b24 	.word	0x00204b24

00502480 <afhcc_scheduleScan_patch>:
  502480:	e92d 47fc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, r9, sl, lr}
  502484:	f890 7039 	ldrb.w	r7, [r0, #57]	@ 0x39
  502488:	4605      	mov	r5, r0
  50248a:	f100 061c 	add.w	r6, r0, #28
  50248e:	1cb8      	adds	r0, r7, #2
  502490:	b2c0      	uxtb	r0, r0
  502492:	f040 0180 	orr.w	r1, r0, #128	@ 0x80
  502496:	2400      	movs	r4, #0
  502498:	483a      	ldr	r0, [pc, #232]	@ (502584 <afhcc_scheduleScan_patch+0x104>)
  50249a:	f7a8 f6df 	bl	ab25c <A525c2800>
  50249e:	7ba8      	ldrb	r0, [r5, #14]
  5024a0:	4669      	mov	r1, sp
  5024a2:	f778 f622 	bl	7b0ea <Aa0bd2a00>
  5024a6:	9800      	ldr	r0, [sp, #0]
  5024a8:	f8df 80dc 	ldr.w	r8, [pc, #220]	@ 502588 <afhcc_scheduleScan_patch+0x108>
  5024ac:	f010 0003 	ands.w	r0, r0, #3
  5024b0:	d006      	beq.n	5024c0 <afhcc_scheduleScan_patch+0x40>
  5024b2:	2801      	cmp	r0, #1
  5024b4:	d01b      	beq.n	5024ee <afhcc_scheduleScan_patch+0x6e>
  5024b6:	2802      	cmp	r0, #2
  5024b8:	d01c      	beq.n	5024f4 <afhcc_scheduleScan_patch+0x74>
  5024ba:	2803      	cmp	r0, #3
  5024bc:	d10c      	bne.n	5024d8 <afhcc_scheduleScan_patch+0x58>
  5024be:	e01c      	b.n	5024fa <afhcc_scheduleScan_patch+0x7a>
  5024c0:	9801      	ldr	r0, [sp, #4]
  5024c2:	6aa9      	ldr	r1, [r5, #40]	@ 0x28
  5024c4:	4288      	cmp	r0, r1
  5024c6:	9800      	ldr	r0, [sp, #0]
  5024c8:	d91b      	bls.n	502502 <afhcc_scheduleScan_patch+0x82>
  5024ca:	2102      	movs	r1, #2
  5024cc:	f778 f212 	bl	7a8f4 <A33927c00>
  5024d0:	6030      	str	r0, [r6, #0]
  5024d2:	f8b8 0000 	ldrh.w	r0, [r8]
  5024d6:	6070      	str	r0, [r6, #4]
  5024d8:	f895 003a 	ldrb.w	r0, [r5, #58]	@ 0x3a
  5024dc:	f8df 90ac 	ldr.w	r9, [pc, #172]	@ 50258c <afhcc_scheduleScan_patch+0x10c>
  5024e0:	b190      	cbz	r0, 502508 <afhcc_scheduleScan_patch+0x88>
  5024e2:	f899 1002 	ldrb.w	r1, [r9, #2]
  5024e6:	4668      	mov	r0, sp
  5024e8:	f778 f2ca 	bl	7aa80 <A08d8f400>
  5024ec:	e03b      	b.n	502566 <afhcc_scheduleScan_patch+0xe6>
  5024ee:	2101      	movs	r1, #1
  5024f0:	9800      	ldr	r0, [sp, #0]
  5024f2:	e7eb      	b.n	5024cc <afhcc_scheduleScan_patch+0x4c>
  5024f4:	2102      	movs	r1, #2
  5024f6:	9800      	ldr	r0, [sp, #0]
  5024f8:	e001      	b.n	5024fe <afhcc_scheduleScan_patch+0x7e>
  5024fa:	2101      	movs	r1, #1
  5024fc:	9800      	ldr	r0, [sp, #0]
  5024fe:	f778 f1f9 	bl	7a8f4 <A33927c00>
  502502:	6030      	str	r0, [r6, #0]
  502504:	6aa8      	ldr	r0, [r5, #40]	@ 0x28
  502506:	e7e6      	b.n	5024d6 <afhcc_scheduleScan_patch+0x56>
  502508:	f899 1002 	ldrb.w	r1, [r9, #2]
  50250c:	f899 0003 	ldrb.w	r0, [r9, #3]
  502510:	4401      	add	r1, r0
  502512:	e7e8      	b.n	5024e6 <afhcc_scheduleScan_patch+0x66>
  502514:	1c78      	adds	r0, r7, #1
  502516:	f105 012c 	add.w	r1, r5, #44	@ 0x2c
  50251a:	b2c0      	uxtb	r0, r0
  50251c:	f78c f04f 	bl	8e5be <Abf7e2c40>
  502520:	4680      	mov	r8, r0
  502522:	e9dd 1000 	ldrd	r1, r0, [sp]
  502526:	ea40 2041 	orr.w	r0, r0, r1, lsl #9
  50252a:	4919      	ldr	r1, [pc, #100]	@ (502590 <afhcc_scheduleScan_patch+0x110>)
  50252c:	eb01 0184 	add.w	r1, r1, r4, lsl #2
  502530:	6788      	str	r0, [r1, #120]	@ 0x78
  502532:	4918      	ldr	r1, [pc, #96]	@ (502594 <afhcc_scheduleScan_patch+0x114>)
  502534:	02e0      	lsls	r0, r4, #11
  502536:	6008      	str	r0, [r1, #0]
  502538:	f1b8 0f4f 	cmp.w	r8, #79	@ 0x4f
  50253c:	d209      	bcs.n	502552 <afhcc_scheduleScan_patch+0xd2>
  50253e:	f108 0002 	add.w	r0, r8, #2
  502542:	ea40 20c4 	orr.w	r0, r0, r4, lsl #11
  502546:	f248 1180 	movw	r1, #33152	@ 0x8180
  50254a:	4308      	orrs	r0, r1
  50254c:	4911      	ldr	r1, [pc, #68]	@ (502594 <afhcc_scheduleScan_patch+0x114>)
  50254e:	1d09      	adds	r1, r1, #4
  502550:	6008      	str	r0, [r1, #0]
  502552:	1928      	adds	r0, r5, r4
  502554:	1c64      	adds	r4, r4, #1
  502556:	f880 703e 	strb.w	r7, [r0, #62]	@ 0x3e
  50255a:	f899 1002 	ldrb.w	r1, [r9, #2]
  50255e:	4668      	mov	r0, sp
  502560:	f778 f28e 	bl	7aa80 <A08d8f400>
  502564:	4647      	mov	r7, r8
  502566:	4669      	mov	r1, sp
  502568:	4630      	mov	r0, r6
  50256a:	f778 f4b7 	bl	7aedc <A4aecec00>
  50256e:	2801      	cmp	r0, #1
  502570:	d103      	bne.n	50257a <afhcc_scheduleScan_patch+0xfa>
  502572:	2f4f      	cmp	r7, #79	@ 0x4f
  502574:	d201      	bcs.n	50257a <afhcc_scheduleScan_patch+0xfa>
  502576:	2c04      	cmp	r4, #4
  502578:	d3cc      	bcc.n	502514 <afhcc_scheduleScan_patch+0x94>
  50257a:	f885 4042 	strb.w	r4, [r5, #66]	@ 0x42
  50257e:	4620      	mov	r0, r4
  502580:	e8bd 87fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, r9, sl, pc}
  502584:	00600104 	.word	0x00600104
  502588:	00200de0 	.word	0x00200de0
  50258c:	00201b72 	.word	0x00201b72
  502590:	0031e000 	.word	0x0031e000
  502594:	0031e900 	.word	0x0031e900

00502598 <_ape_action_prockeySize>:
  502598:	460a      	mov	r2, r1
  50259a:	1fc1      	subs	r1, r0, #7
  50259c:	2908      	cmp	r1, #8
  50259e:	d805      	bhi.n	5025ac <_ape_action_prockeySize+0x14>
  5025a0:	f1c0 0010 	rsb	r0, r0, #16
  5025a4:	b2c1      	uxtb	r1, r0
  5025a6:	4610      	mov	r0, r2
  5025a8:	f77d b4fe 	b.w	7ffa8 <__aeabi_memclr>
  5025ac:	4770      	bx	lr

005025ae <lm_HandleLmpPauseEncryptionAESReq_patch>:
  5025ae:	b570      	push	{r4, r5, r6, lr}
  5025b0:	4604      	mov	r4, r0
  5025b2:	f773 f54f 	bl	76054 <A20040800>
  5025b6:	2800      	cmp	r0, #0
  5025b8:	d054      	beq.n	502664 <lm_HandleLmpPauseEncryptionAESReq_patch+0xb6>
  5025ba:	f894 0057 	ldrb.w	r0, [r4, #87]	@ 0x57
  5025be:	4dfa      	ldr	r5, [pc, #1000]	@ (5029a8 <__ape_action_procCombKey+0x60>)
  5025c0:	0741      	lsls	r1, r0, #29
  5025c2:	d501      	bpl.n	5025c8 <lm_HandleLmpPauseEncryptionAESReq_patch+0x1a>
  5025c4:	0700      	lsls	r0, r0, #28
  5025c6:	d40d      	bmi.n	5025e4 <lm_HandleLmpPauseEncryptionAESReq_patch+0x36>
  5025c8:	4620      	mov	r0, r4
  5025ca:	f001 fde1 	bl	504190 <lm_LmpPDUNotAllowedPdu>
  5025ce:	6868      	ldr	r0, [r5, #4]
  5025d0:	2324      	movs	r3, #36	@ 0x24
  5025d2:	2142      	movs	r1, #66	@ 0x42
  5025d4:	7b00      	ldrb	r0, [r0, #12]
  5025d6:	f3c0 0200 	ubfx	r2, r0, #0, #1
  5025da:	4620      	mov	r0, r4
  5025dc:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  5025e0:	f770 b43d 	b.w	72e5e <A74b62e00>
  5025e4:	6868      	ldr	r0, [r5, #4]
  5025e6:	69e1      	ldr	r1, [r4, #28]
  5025e8:	7b00      	ldrb	r0, [r0, #12]
  5025ea:	f3c1 31c0 	ubfx	r1, r1, #15, #1
  5025ee:	f3c0 0000 	ubfx	r0, r0, #0, #1
  5025f2:	4288      	cmp	r0, r1
  5025f4:	d008      	beq.n	502608 <lm_HandleLmpPauseEncryptionAESReq_patch+0x5a>
  5025f6:	4620      	mov	r0, r4
  5025f8:	f714 f431 	bl	16e5e <A1bccb400>
  5025fc:	f894 00a3 	ldrb.w	r0, [r4, #163]	@ 0xa3
  502600:	f040 0008 	orr.w	r0, r0, #8
  502604:	f884 00a3 	strb.w	r0, [r4, #163]	@ 0xa3
  502608:	6869      	ldr	r1, [r5, #4]
  50260a:	2210      	movs	r2, #16
  50260c:	310d      	adds	r1, #13
  50260e:	f504 7090 	add.w	r0, r4, #288	@ 0x120
  502612:	f752 f038 	bl	54686 <__aeabi_memcpy>
  502616:	69e0      	ldr	r0, [r4, #28]
  502618:	0401      	lsls	r1, r0, #16
  50261a:	d403      	bmi.n	502624 <lm_HandleLmpPauseEncryptionAESReq_patch+0x76>
  50261c:	4620      	mov	r0, r4
  50261e:	f7ad f44a 	bl	afeb6 <A7368ec00>
  502622:	e005      	b.n	502630 <lm_HandleLmpPauseEncryptionAESReq_patch+0x82>
  502624:	f340 31c0 	sbfx	r1, r0, #15, #1
  502628:	1c49      	adds	r1, r1, #1
  50262a:	4620      	mov	r0, r4
  50262c:	f7ac f1a6 	bl	ae97c <Af4900000>
  502630:	4620      	mov	r0, r4
  502632:	f773 f415 	bl	75e60 <Ae8695000>
  502636:	2800      	cmp	r0, #0
  502638:	d013      	beq.n	502662 <lm_HandleLmpPauseEncryptionAESReq_patch+0xb4>
  50263a:	6868      	ldr	r0, [r5, #4]
  50263c:	69e1      	ldr	r1, [r4, #28]
  50263e:	7b00      	ldrb	r0, [r0, #12]
  502640:	f3c1 31c0 	ubfx	r1, r1, #15, #1
  502644:	f3c0 0000 	ubfx	r0, r0, #0, #1
  502648:	4288      	cmp	r0, r1
  50264a:	d00a      	beq.n	502662 <lm_HandleLmpPauseEncryptionAESReq_patch+0xb4>
  50264c:	f8b4 00e6 	ldrh.w	r0, [r4, #230]	@ 0xe6
  502650:	f3c0 01c3 	ubfx	r1, r0, #3, #4
  502654:	2902      	cmp	r1, #2
  502656:	d004      	beq.n	502662 <lm_HandleLmpPauseEncryptionAESReq_patch+0xb4>
  502658:	f020 0078 	bic.w	r0, r0, #120	@ 0x78
  50265c:	3020      	adds	r0, #32
  50265e:	f8a4 00e6 	strh.w	r0, [r4, #230]	@ 0xe6
  502662:	bd70      	pop	{r4, r5, r6, pc}
  502664:	4620      	mov	r0, r4
  502666:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  50266a:	f770 b439 	b.w	72ee0 <A88372e00>

0050266e <lm_HandleLmpEncryptModeReqPdu_patch>:
  50266e:	b510      	push	{r4, lr}
  502670:	4604      	mov	r4, r0
  502672:	f773 f3f5 	bl	75e60 <Ae8695000>
  502676:	0001      	movs	r1, r0
  502678:	48cb      	ldr	r0, [pc, #812]	@ (5029a8 <__ape_action_procCombKey+0x60>)
  50267a:	d002      	beq.n	502682 <lm_HandleLmpEncryptModeReqPdu_patch+0x14>
  50267c:	6841      	ldr	r1, [r0, #4]
  50267e:	7b49      	ldrb	r1, [r1, #13]
  502680:	b159      	cbz	r1, 50269a <lm_HandleLmpEncryptModeReqPdu_patch+0x2c>
  502682:	f894 10a3 	ldrb.w	r1, [r4, #163]	@ 0xa3
  502686:	06c9      	lsls	r1, r1, #27
  502688:	d402      	bmi.n	502690 <lm_HandleLmpEncryptModeReqPdu_patch+0x22>
  50268a:	6841      	ldr	r1, [r0, #4]
  50268c:	7b48      	ldrb	r0, [r1, #13]
  50268e:	b150      	cbz	r0, 5026a6 <lm_HandleLmpEncryptModeReqPdu_patch+0x38>
  502690:	4620      	mov	r0, r4
  502692:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  502696:	f7ad b430 	b.w	afefa <A6ecdf000>
  50269a:	69e0      	ldr	r0, [r4, #28]
  50269c:	f340 32c0 	sbfx	r2, r0, #15, #1
  5026a0:	1c52      	adds	r2, r2, #1
  5026a2:	2325      	movs	r3, #37	@ 0x25
  5026a4:	e003      	b.n	5026ae <lm_HandleLmpEncryptModeReqPdu_patch+0x40>
  5026a6:	7b08      	ldrb	r0, [r1, #12]
  5026a8:	2324      	movs	r3, #36	@ 0x24
  5026aa:	f3c0 0200 	ubfx	r2, r0, #0, #1
  5026ae:	4620      	mov	r0, r4
  5026b0:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  5026b4:	210f      	movs	r1, #15
  5026b6:	f770 b3d2 	b.w	72e5e <A74b62e00>

005026ba <lm_HandleLmpPauseEncryptionReq_patch>:
  5026ba:	b510      	push	{r4, lr}
  5026bc:	4604      	mov	r4, r0
  5026be:	f773 f4c9 	bl	76054 <A20040800>
  5026c2:	b188      	cbz	r0, 5026e8 <lm_HandleLmpPauseEncryptionReq_patch+0x2e>
  5026c4:	f894 1057 	ldrb.w	r1, [r4, #87]	@ 0x57
  5026c8:	0748      	lsls	r0, r1, #29
  5026ca:	d40d      	bmi.n	5026e8 <lm_HandleLmpPauseEncryptionReq_patch+0x2e>
  5026cc:	0708      	lsls	r0, r1, #28
  5026ce:	d40b      	bmi.n	5026e8 <lm_HandleLmpPauseEncryptionReq_patch+0x2e>
  5026d0:	48b5      	ldr	r0, [pc, #724]	@ (5029a8 <__ape_action_procCombKey+0x60>)
  5026d2:	2324      	movs	r3, #36	@ 0x24
  5026d4:	2197      	movs	r1, #151	@ 0x97
  5026d6:	6840      	ldr	r0, [r0, #4]
  5026d8:	7b00      	ldrb	r0, [r0, #12]
  5026da:	f3c0 0200 	ubfx	r2, r0, #0, #1
  5026de:	4620      	mov	r0, r4
  5026e0:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  5026e4:	f770 b3bb 	b.w	72e5e <A74b62e00>
  5026e8:	4620      	mov	r0, r4
  5026ea:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  5026ee:	f7ae b12d 	b.w	b094c <A4c3dd1c0>

005026f2 <__ape_action_procSres>:
  5026f2:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
  5026f4:	4604      	mov	r4, r0
  5026f6:	f890 0057 	ldrb.w	r0, [r0, #87]	@ 0x57
  5026fa:	2500      	movs	r5, #0
  5026fc:	460e      	mov	r6, r1
  5026fe:	06c0      	lsls	r0, r0, #27
  502700:	d501      	bpl.n	502706 <__ape_action_procSres+0x14>
  502702:	48aa      	ldr	r0, [pc, #680]	@ (5029ac <__ape_action_procCombKey+0x64>)
  502704:	e001      	b.n	50270a <__ape_action_procSres+0x18>
  502706:	f104 0068 	add.w	r0, r4, #104	@ 0x68
  50270a:	466b      	mov	r3, sp
  50270c:	f104 0228 	add.w	r2, r4, #40	@ 0x28
  502710:	f104 0178 	add.w	r1, r4, #120	@ 0x78
  502714:	f7b8 f188 	bl	baa28 <A8c0b04c0>
  502718:	9800      	ldr	r0, [sp, #0]
  50271a:	f8c4 0088 	str.w	r0, [r4, #136]	@ 0x88
  50271e:	42b0      	cmp	r0, r6
  502720:	d131      	bne.n	502786 <__ape_action_procSres+0x94>
  502722:	f894 0057 	ldrb.w	r0, [r4, #87]	@ 0x57
  502726:	06c0      	lsls	r0, r0, #27
  502728:	d408      	bmi.n	50273c <__ape_action_procSres+0x4a>
  50272a:	9801      	ldr	r0, [sp, #4]
  50272c:	f8c4 008c 	str.w	r0, [r4, #140]	@ 0x8c
  502730:	9802      	ldr	r0, [sp, #8]
  502732:	f8c4 0090 	str.w	r0, [r4, #144]	@ 0x90
  502736:	9803      	ldr	r0, [sp, #12]
  502738:	f8c4 0094 	str.w	r0, [r4, #148]	@ 0x94
  50273c:	f814 0fa3 	ldrb.w	r0, [r4, #163]!
  502740:	f040 0002 	orr.w	r0, r0, #2
  502744:	7020      	strb	r0, [r4, #0]
  502746:	78a0      	ldrb	r0, [r4, #2]
  502748:	f1a4 04a3 	sub.w	r4, r4, #163	@ 0xa3
  50274c:	280d      	cmp	r0, #13
  50274e:	d105      	bne.n	50275c <__ape_action_procSres+0x6a>
  502750:	f894 013b 	ldrb.w	r0, [r4, #315]	@ 0x13b
  502754:	b110      	cbz	r0, 50275c <__ape_action_procSres+0x6a>
  502756:	4620      	mov	r0, r4
  502758:	f70f f446 	bl	11fe8 <Ac6f1d480>
  50275c:	69e0      	ldr	r0, [r4, #28]
  50275e:	0081      	lsls	r1, r0, #2
  502760:	d530      	bpl.n	5027c4 <__ape_action_procSres+0xd2>
  502762:	f894 10a4 	ldrb.w	r1, [r4, #164]	@ 0xa4
  502766:	2904      	cmp	r1, #4
  502768:	d03e      	beq.n	5027e8 <__ape_action_procSres+0xf6>
  50276a:	f3c0 00c4 	ubfx	r0, r0, #3, #5
  50276e:	2808      	cmp	r0, #8
  502770:	f04f 0100 	mov.w	r1, #0
  502774:	4620      	mov	r0, r4
  502776:	d202      	bcs.n	50277e <__ape_action_procSres+0x8c>
  502778:	f7b1 f7a0 	bl	b46bc <Ab6b5e380>
  50277c:	e022      	b.n	5027c4 <__ape_action_procSres+0xd2>
  50277e:	f70f f2a2 	bl	11cc6 <A7bc66c00>
  502782:	2501      	movs	r5, #1
  502784:	e01e      	b.n	5027c4 <__ape_action_procSres+0xd2>
  502786:	4620      	mov	r0, r4
  502788:	f7ac f749 	bl	af61e <A94f58800>
  50278c:	2000      	movs	r0, #0
  50278e:	f884 013b 	strb.w	r0, [r4, #315]	@ 0x13b
  502792:	69e0      	ldr	r0, [r4, #28]
  502794:	f3c0 01c4 	ubfx	r1, r0, #3, #5
  502798:	2908      	cmp	r1, #8
  50279a:	d301      	bcc.n	5027a0 <__ape_action_procSres+0xae>
  50279c:	0041      	lsls	r1, r0, #1
  50279e:	d504      	bpl.n	5027aa <__ape_action_procSres+0xb8>
  5027a0:	2105      	movs	r1, #5
  5027a2:	4620      	mov	r0, r4
  5027a4:	f7b1 f78a 	bl	b46bc <Ab6b5e380>
  5027a8:	e009      	b.n	5027be <__ape_action_procSres+0xcc>
  5027aa:	4981      	ldr	r1, [pc, #516]	@ (5029b0 <__ape_action_procCombKey+0x68>)
  5027ac:	6809      	ldr	r1, [r1, #0]
  5027ae:	07c9      	lsls	r1, r1, #31
  5027b0:	d001      	beq.n	5027b6 <__ape_action_procSres+0xc4>
  5027b2:	0080      	lsls	r0, r0, #2
  5027b4:	d503      	bpl.n	5027be <__ape_action_procSres+0xcc>
  5027b6:	2105      	movs	r1, #5
  5027b8:	4620      	mov	r0, r4
  5027ba:	f70f f284 	bl	11cc6 <A7bc66c00>
  5027be:	2005      	movs	r0, #5
  5027c0:	f884 00a2 	strb.w	r0, [r4, #162]	@ 0xa2
  5027c4:	69e0      	ldr	r0, [r4, #28]
  5027c6:	4978      	ldr	r1, [pc, #480]	@ (5029a8 <__ape_action_procCombKey+0x60>)
  5027c8:	f020 5000 	bic.w	r0, r0, #536870912	@ 0x20000000
  5027cc:	61e0      	str	r0, [r4, #28]
  5027ce:	6849      	ldr	r1, [r1, #4]
  5027d0:	f3c0 30c0 	ubfx	r0, r0, #15, #1
  5027d4:	7b09      	ldrb	r1, [r1, #12]
  5027d6:	f3c1 0100 	ubfx	r1, r1, #0, #1
  5027da:	4048      	eors	r0, r1
  5027dc:	f080 0201 	eor.w	r2, r0, #1
  5027e0:	4629      	mov	r1, r5
  5027e2:	4620      	mov	r0, r4
  5027e4:	f7ac f185 	bl	aeaf2 <A6dfdcc00>
  5027e8:	bd7f      	pop	{r0, r1, r2, r3, r4, r5, r6, pc}

005027ea <lm_HandleLmpLocalPairSresSent_patch>:
  5027ea:	b570      	push	{r4, r5, r6, lr}
  5027ec:	6844      	ldr	r4, [r0, #4]
  5027ee:	2500      	movs	r5, #0
  5027f0:	2601      	movs	r6, #1
  5027f2:	4620      	mov	r0, r4
  5027f4:	f773 f334 	bl	75e60 <Ae8695000>
  5027f8:	b3b0      	cbz	r0, 502868 <lm_HandleLmpLocalPairSresSent_patch+0x7e>
  5027fa:	f894 0132 	ldrb.w	r0, [r4, #306]	@ 0x132
  5027fe:	b178      	cbz	r0, 502820 <lm_HandleLmpLocalPairSresSent_patch+0x36>
  502800:	f894 013b 	ldrb.w	r0, [r4, #315]	@ 0x13b
  502804:	b110      	cbz	r0, 50280c <lm_HandleLmpLocalPairSresSent_patch+0x22>
  502806:	4620      	mov	r0, r4
  502808:	f70f f3ee 	bl	11fe8 <Ac6f1d480>
  50280c:	69e0      	ldr	r0, [r4, #28]
  50280e:	f3c0 01c4 	ubfx	r1, r0, #3, #5
  502812:	2908      	cmp	r1, #8
  502814:	d21c      	bcs.n	502850 <lm_HandleLmpLocalPairSresSent_patch+0x66>
  502816:	2100      	movs	r1, #0
  502818:	4620      	mov	r0, r4
  50281a:	f7b1 f74f 	bl	b46bc <Ab6b5e380>
  50281e:	e01e      	b.n	50285e <lm_HandleLmpLocalPairSresSent_patch+0x74>
  502820:	69e0      	ldr	r0, [r4, #28]
  502822:	f3c0 01c4 	ubfx	r1, r0, #3, #5
  502826:	2908      	cmp	r1, #8
  502828:	d205      	bcs.n	502836 <lm_HandleLmpLocalPairSresSent_patch+0x4c>
  50282a:	4620      	mov	r0, r4
  50282c:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  502830:	2105      	movs	r1, #5
  502832:	f7b1 b743 	b.w	b46bc <Ab6b5e380>
  502836:	0080      	lsls	r0, r0, #2
  502838:	d503      	bpl.n	502842 <lm_HandleLmpLocalPairSresSent_patch+0x58>
  50283a:	2105      	movs	r1, #5
  50283c:	4620      	mov	r0, r4
  50283e:	f70f f242 	bl	11cc6 <A7bc66c00>
  502842:	4620      	mov	r0, r4
  502844:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  502848:	2205      	movs	r2, #5
  50284a:	4611      	mov	r1, r2
  50284c:	f7ab b4d8 	b.w	ae200 <Ac06c8200>
  502850:	0080      	lsls	r0, r0, #2
  502852:	d504      	bpl.n	50285e <lm_HandleLmpLocalPairSresSent_patch+0x74>
  502854:	2100      	movs	r1, #0
  502856:	4620      	mov	r0, r4
  502858:	f70f f235 	bl	11cc6 <A7bc66c00>
  50285c:	2501      	movs	r5, #1
  50285e:	f894 00a4 	ldrb.w	r0, [r4, #164]	@ 0xa4
  502862:	b110      	cbz	r0, 50286a <lm_HandleLmpLocalPairSresSent_patch+0x80>
  502864:	2601      	movs	r6, #1
  502866:	e001      	b.n	50286c <lm_HandleLmpLocalPairSresSent_patch+0x82>
  502868:	e009      	b.n	50287e <lm_HandleLmpLocalPairSresSent_patch+0x94>
  50286a:	2600      	movs	r6, #0
  50286c:	2101      	movs	r1, #1
  50286e:	4620      	mov	r0, r4
  502870:	f7ac f216 	bl	aeca0 <Ac1083420>
  502874:	2100      	movs	r1, #0
  502876:	4620      	mov	r0, r4
  502878:	f7ac f212 	bl	aeca0 <Ac1083420>
  50287c:	e016      	b.n	5028ac <lm_HandleLmpLocalPairSresSent_patch+0xc2>
  50287e:	f894 013b 	ldrb.w	r0, [r4, #315]	@ 0x13b
  502882:	b198      	cbz	r0, 5028ac <lm_HandleLmpLocalPairSresSent_patch+0xc2>
  502884:	4620      	mov	r0, r4
  502886:	f70f f3af 	bl	11fe8 <Ac6f1d480>
  50288a:	69e0      	ldr	r0, [r4, #28]
  50288c:	f3c0 01c4 	ubfx	r1, r0, #3, #5
  502890:	2908      	cmp	r1, #8
  502892:	d204      	bcs.n	50289e <lm_HandleLmpLocalPairSresSent_patch+0xb4>
  502894:	2100      	movs	r1, #0
  502896:	4620      	mov	r0, r4
  502898:	f7b1 f710 	bl	b46bc <Ab6b5e380>
  50289c:	e006      	b.n	5028ac <lm_HandleLmpLocalPairSresSent_patch+0xc2>
  50289e:	0080      	lsls	r0, r0, #2
  5028a0:	d504      	bpl.n	5028ac <lm_HandleLmpLocalPairSresSent_patch+0xc2>
  5028a2:	2100      	movs	r1, #0
  5028a4:	4620      	mov	r0, r4
  5028a6:	f70f f20e 	bl	11cc6 <A7bc66c00>
  5028aa:	2501      	movs	r5, #1
  5028ac:	69e0      	ldr	r0, [r4, #28]
  5028ae:	f020 5000 	bic.w	r0, r0, #536870912	@ 0x20000000
  5028b2:	61e0      	str	r0, [r4, #28]
  5028b4:	8ca1      	ldrh	r1, [r4, #36]	@ 0x24
  5028b6:	00c0      	lsls	r0, r0, #3
  5028b8:	f021 0104 	bic.w	r1, r1, #4
  5028bc:	84a1      	strh	r1, [r4, #36]	@ 0x24
  5028be:	d50d      	bpl.n	5028dc <lm_HandleLmpLocalPairSresSent_patch+0xf2>
  5028c0:	4620      	mov	r0, r4
  5028c2:	f773 f3c7 	bl	76054 <A20040800>
  5028c6:	b120      	cbz	r0, 5028d2 <lm_HandleLmpLocalPairSresSent_patch+0xe8>
  5028c8:	2102      	movs	r1, #2
  5028ca:	4620      	mov	r0, r4
  5028cc:	f7ac f0a4 	bl	aea18 <Aa32e3800>
  5028d0:	e004      	b.n	5028dc <lm_HandleLmpLocalPairSresSent_patch+0xf2>
  5028d2:	f894 10a2 	ldrb.w	r1, [r4, #162]	@ 0xa2
  5028d6:	4620      	mov	r0, r4
  5028d8:	f70f f293 	bl	11e02 <A84096800>
  5028dc:	69e0      	ldr	r0, [r4, #28]
  5028de:	0040      	lsls	r0, r0, #1
  5028e0:	d513      	bpl.n	50290a <lm_HandleLmpLocalPairSresSent_patch+0x120>
  5028e2:	2201      	movs	r2, #1
  5028e4:	2100      	movs	r1, #0
  5028e6:	4620      	mov	r0, r4
  5028e8:	f70f f2a3 	bl	11e32 <Ad0287800>
  5028ec:	f894 00a3 	ldrb.w	r0, [r4, #163]	@ 0xa3
  5028f0:	06c0      	lsls	r0, r0, #27
  5028f2:	d50a      	bpl.n	50290a <lm_HandleLmpLocalPairSresSent_patch+0x120>
  5028f4:	b14e      	cbz	r6, 50290a <lm_HandleLmpLocalPairSresSent_patch+0x120>
  5028f6:	f894 0057 	ldrb.w	r0, [r4, #87]	@ 0x57
  5028fa:	2100      	movs	r1, #0
  5028fc:	f040 0020 	orr.w	r0, r0, #32
  502900:	f884 0057 	strb.w	r0, [r4, #87]	@ 0x57
  502904:	4620      	mov	r0, r4
  502906:	f7ac f4dd 	bl	af2c4 <A242afb00>
  50290a:	2000      	movs	r0, #0
  50290c:	f884 00a4 	strb.w	r0, [r4, #164]	@ 0xa4
  502910:	4620      	mov	r0, r4
  502912:	f773 f2a5 	bl	75e60 <Ae8695000>
  502916:	b1a8      	cbz	r0, 502944 <lm_HandleLmpLocalPairSresSent_patch+0x15a>
  502918:	4620      	mov	r0, r4
  50291a:	f773 f39b 	bl	76054 <A20040800>
  50291e:	b150      	cbz	r0, 502936 <lm_HandleLmpLocalPairSresSent_patch+0x14c>
  502920:	f894 0057 	ldrb.w	r0, [r4, #87]	@ 0x57
  502924:	0740      	lsls	r0, r0, #29
  502926:	d506      	bpl.n	502936 <lm_HandleLmpLocalPairSresSent_patch+0x14c>
  502928:	f8b4 00e6 	ldrh.w	r0, [r4, #230]	@ 0xe6
  50292c:	f020 0078 	bic.w	r0, r0, #120	@ 0x78
  502930:	3010      	adds	r0, #16
  502932:	f8a4 00e6 	strh.w	r0, [r4, #230]	@ 0xe6
  502936:	4632      	mov	r2, r6
  502938:	4629      	mov	r1, r5
  50293a:	4620      	mov	r0, r4
  50293c:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  502940:	f7ac b0d7 	b.w	aeaf2 <A6dfdcc00>
  502944:	2201      	movs	r2, #1
  502946:	e7f7      	b.n	502938 <lm_HandleLmpLocalPairSresSent_patch+0x14e>

00502948 <__ape_action_procCombKey>:
  502948:	b5f0      	push	{r4, r5, r6, r7, lr}
  50294a:	4917      	ldr	r1, [pc, #92]	@ (5029a8 <__ape_action_procCombKey+0x60>)
  50294c:	4604      	mov	r4, r0
  50294e:	b089      	sub	sp, #36	@ 0x24
  502950:	4e16      	ldr	r6, [pc, #88]	@ (5029ac <__ape_action_procCombKey+0x64>)
  502952:	684a      	ldr	r2, [r1, #4]
  502954:	2000      	movs	r0, #0
  502956:	466b      	mov	r3, sp
  502958:	f104 0568 	add.w	r5, r4, #104	@ 0x68
  50295c:	f100 010d 	add.w	r1, r0, #13
  502960:	5c57      	ldrb	r7, [r2, r1]
  502962:	f894 1057 	ldrb.w	r1, [r4, #87]	@ 0x57
  502966:	06c9      	lsls	r1, r1, #27
  502968:	d501      	bpl.n	50296e <__ape_action_procCombKey+0x26>
  50296a:	4631      	mov	r1, r6
  50296c:	e000      	b.n	502970 <__ape_action_procCombKey+0x28>
  50296e:	4629      	mov	r1, r5
  502970:	5c09      	ldrb	r1, [r1, r0]
  502972:	404f      	eors	r7, r1
  502974:	541f      	strb	r7, [r3, r0]
  502976:	1c40      	adds	r0, r0, #1
  502978:	2810      	cmp	r0, #16
  50297a:	d3ef      	bcc.n	50295c <__ape_action_procCombKey+0x14>
  50297c:	aa04      	add	r2, sp, #16
  50297e:	f104 0128 	add.w	r1, r4, #40	@ 0x28
  502982:	4618      	mov	r0, r3
  502984:	f7b8 f05c 	bl	baa40 <Acc7bb880>
  502988:	2000      	movs	r0, #0
  50298a:	aa04      	add	r2, sp, #16
  50298c:	eb04 0100 	add.w	r1, r4, r0
  502990:	f891 3078 	ldrb.w	r3, [r1, #120]	@ 0x78
  502994:	5c11      	ldrb	r1, [r2, r0]
  502996:	ea83 0301 	eor.w	r3, r3, r1
  50299a:	f894 1057 	ldrb.w	r1, [r4, #87]	@ 0x57
  50299e:	06c9      	lsls	r1, r1, #27
  5029a0:	d508      	bpl.n	5029b4 <__ape_action_procCombKey+0x6c>
  5029a2:	4631      	mov	r1, r6
  5029a4:	e007      	b.n	5029b6 <__ape_action_procCombKey+0x6e>
  5029a6:	0000      	.short	0x0000
  5029a8:	0020c8e4 	.word	0x0020c8e4
  5029ac:	002010a8 	.word	0x002010a8
  5029b0:	00201bc4 	.word	0x00201bc4
  5029b4:	4629      	mov	r1, r5
  5029b6:	540b      	strb	r3, [r1, r0]
  5029b8:	1c40      	adds	r0, r0, #1
  5029ba:	2810      	cmp	r0, #16
  5029bc:	d3e6      	bcc.n	50298c <__ape_action_procCombKey+0x44>
  5029be:	4818      	ldr	r0, [pc, #96]	@ (502a20 <_lm_HandleLmpUnitKeyPdu+0x12>)
  5029c0:	f8b0 00fe 	ldrh.w	r0, [r0, #254]	@ 0xfe
  5029c4:	0740      	lsls	r0, r0, #29
  5029c6:	d509      	bpl.n	5029dc <__ape_action_procCombKey+0x94>
  5029c8:	f8b4 00e6 	ldrh.w	r0, [r4, #230]	@ 0xe6
  5029cc:	0500      	lsls	r0, r0, #20
  5029ce:	d403      	bmi.n	5029d8 <__ape_action_procCombKey+0x90>
  5029d0:	4620      	mov	r0, r4
  5029d2:	f773 f245 	bl	75e60 <Ae8695000>
  5029d6:	b108      	cbz	r0, 5029dc <__ape_action_procCombKey+0x94>
  5029d8:	2016      	movs	r0, #22
  5029da:	e000      	b.n	5029de <__ape_action_procCombKey+0x96>
  5029dc:	2010      	movs	r0, #16
  5029de:	f884 013b 	strb.w	r0, [r4, #315]	@ 0x13b
  5029e2:	4620      	mov	r0, r4
  5029e4:	f773 f23c 	bl	75e60 <Ae8695000>
  5029e8:	2800      	cmp	r0, #0
  5029ea:	d00e      	beq.n	502a0a <__ape_action_procCombKey+0xc2>
  5029ec:	4620      	mov	r0, r4
  5029ee:	f773 f331 	bl	76054 <A20040800>
  5029f2:	2800      	cmp	r0, #0
  5029f4:	d009      	beq.n	502a0a <__ape_action_procCombKey+0xc2>
  5029f6:	f894 0057 	ldrb.w	r0, [r4, #87]	@ 0x57
  5029fa:	0740      	lsls	r0, r0, #29
  5029fc:	d505      	bpl.n	502a0a <__ape_action_procCombKey+0xc2>
  5029fe:	f834 0fe6 	ldrh.w	r0, [r4, #230]!
  502a02:	f020 0078 	bic.w	r0, r0, #120	@ 0x78
  502a06:	3010      	adds	r0, #16
  502a08:	8020      	strh	r0, [r4, #0]
  502a0a:	b009      	add	sp, #36	@ 0x24
  502a0c:	bdf0      	pop	{r4, r5, r6, r7, pc}

00502a0e <_lm_HandleLmpUnitKeyPdu>:
  502a0e:	4905      	ldr	r1, [pc, #20]	@ (502a24 <_lm_HandleLmpUnitKeyPdu+0x16>)
  502a10:	6849      	ldr	r1, [r1, #4]
  502a12:	7b0a      	ldrb	r2, [r1, #12]
  502a14:	0851      	lsrs	r1, r2, #1
  502a16:	f3c2 0200 	ubfx	r2, r2, #0, #1
  502a1a:	2329      	movs	r3, #41	@ 0x29
  502a1c:	f770 b21f 	b.w	72e5e <A74b62e00>
  502a20:	00201040 	.word	0x00201040
  502a24:	0020c8e4 	.word	0x0020c8e4

00502a28 <ape_isLocalPublicKey>:
  502a28:	b510      	push	{r4, lr}
  502a2a:	4604      	mov	r4, r0
  502a2c:	4874      	ldr	r0, [pc, #464]	@ (502c00 <_ape_validate_key+0x2a>)
  502a2e:	6800      	ldr	r0, [r0, #0]
  502a30:	f773 f216 	bl	75e60 <Ae8695000>
  502a34:	0001      	movs	r1, r0
  502a36:	4873      	ldr	r0, [pc, #460]	@ (502c04 <_ape_validate_key+0x2e>)
  502a38:	f8b0 00fe 	ldrh.w	r0, [r0, #254]	@ 0xfe
  502a3c:	ea4f 7000 	mov.w	r0, r0, lsl #28
  502a40:	d007      	beq.n	502a52 <ape_isLocalPublicKey+0x2a>
  502a42:	2800      	cmp	r0, #0
  502a44:	da01      	bge.n	502a4a <ape_isLocalPublicKey+0x22>
  502a46:	4970      	ldr	r1, [pc, #448]	@ (502c08 <_ape_validate_key+0x32>)
  502a48:	e000      	b.n	502a4c <ape_isLocalPublicKey+0x24>
  502a4a:	4970      	ldr	r1, [pc, #448]	@ (502c0c <_ape_validate_key+0x36>)
  502a4c:	3148      	adds	r1, #72	@ 0x48
  502a4e:	2220      	movs	r2, #32
  502a50:	e005      	b.n	502a5e <ape_isLocalPublicKey+0x36>
  502a52:	2800      	cmp	r0, #0
  502a54:	da01      	bge.n	502a5a <ape_isLocalPublicKey+0x32>
  502a56:	496c      	ldr	r1, [pc, #432]	@ (502c08 <_ape_validate_key+0x32>)
  502a58:	e000      	b.n	502a5c <ape_isLocalPublicKey+0x34>
  502a5a:	496c      	ldr	r1, [pc, #432]	@ (502c0c <_ape_validate_key+0x36>)
  502a5c:	2218      	movs	r2, #24
  502a5e:	4620      	mov	r0, r4
  502a60:	f77b f232 	bl	7dec8 <memcmp>
  502a64:	b108      	cbz	r0, 502a6a <ape_isLocalPublicKey+0x42>
  502a66:	2000      	movs	r0, #0
  502a68:	bd10      	pop	{r4, pc}
  502a6a:	2001      	movs	r0, #1
  502a6c:	bd10      	pop	{r4, pc}

00502a6e <ape_validate_key_192>:
  502a6e:	b570      	push	{r4, r5, r6, lr}
  502a70:	b098      	sub	sp, #96	@ 0x60
  502a72:	4604      	mov	r4, r0
  502a74:	f100 0518 	add.w	r5, r0, #24
  502a78:	2106      	movs	r1, #6
  502a7a:	a80c      	add	r0, sp, #48	@ 0x30
  502a7c:	f765 f19e 	bl	67dbc <MP_Init>
  502a80:	2206      	movs	r2, #6
  502a82:	4621      	mov	r1, r4
  502a84:	a80c      	add	r0, sp, #48	@ 0x30
  502a86:	f765 f1b8 	bl	67dfa <MP_CMP>
  502a8a:	1c40      	adds	r0, r0, #1
  502a8c:	d144      	bne.n	502b18 <ape_validate_key_192+0xaa>
  502a8e:	4960      	ldr	r1, [pc, #384]	@ (502c10 <_ape_validate_key+0x3a>)
  502a90:	2206      	movs	r2, #6
  502a92:	460e      	mov	r6, r1
  502a94:	4620      	mov	r0, r4
  502a96:	f765 f1b0 	bl	67dfa <MP_CMP>
  502a9a:	1c40      	adds	r0, r0, #1
  502a9c:	d13c      	bne.n	502b18 <ape_validate_key_192+0xaa>
  502a9e:	2206      	movs	r2, #6
  502aa0:	4629      	mov	r1, r5
  502aa2:	a80c      	add	r0, sp, #48	@ 0x30
  502aa4:	f765 f1a9 	bl	67dfa <MP_CMP>
  502aa8:	1c40      	adds	r0, r0, #1
  502aaa:	d135      	bne.n	502b18 <ape_validate_key_192+0xaa>
  502aac:	2206      	movs	r2, #6
  502aae:	4631      	mov	r1, r6
  502ab0:	4628      	mov	r0, r5
  502ab2:	f765 f1a2 	bl	67dfa <MP_CMP>
  502ab6:	1c40      	adds	r0, r0, #1
  502ab8:	d12e      	bne.n	502b18 <ape_validate_key_192+0xaa>
  502aba:	2206      	movs	r2, #6
  502abc:	4629      	mov	r1, r5
  502abe:	a812      	add	r0, sp, #72	@ 0x48
  502ac0:	f765 f21d 	bl	67efe <MP_MersennsSquaMod>
  502ac4:	2206      	movs	r2, #6
  502ac6:	4621      	mov	r1, r4
  502ac8:	a806      	add	r0, sp, #24
  502aca:	f765 f218 	bl	67efe <MP_MersennsSquaMod>
  502ace:	a906      	add	r1, sp, #24
  502ad0:	2306      	movs	r3, #6
  502ad2:	4622      	mov	r2, r4
  502ad4:	4608      	mov	r0, r1
  502ad6:	f765 f209 	bl	67eec <MP_MersennsMultMod>
  502ada:	4622      	mov	r2, r4
  502adc:	2306      	movs	r3, #6
  502ade:	4611      	mov	r1, r2
  502ae0:	4668      	mov	r0, sp
  502ae2:	f765 f215 	bl	67f10 <MP_AddMod>
  502ae6:	4669      	mov	r1, sp
  502ae8:	2306      	movs	r3, #6
  502aea:	4622      	mov	r2, r4
  502aec:	4608      	mov	r0, r1
  502aee:	f765 f20f 	bl	67f10 <MP_AddMod>
  502af2:	4947      	ldr	r1, [pc, #284]	@ (502c10 <_ape_validate_key+0x3a>)
  502af4:	466a      	mov	r2, sp
  502af6:	2306      	movs	r3, #6
  502af8:	3924      	subs	r1, #36	@ 0x24
  502afa:	4610      	mov	r0, r2
  502afc:	f765 f211 	bl	67f22 <MP_SubMod>
  502b00:	466a      	mov	r2, sp
  502b02:	2306      	movs	r3, #6
  502b04:	a906      	add	r1, sp, #24
  502b06:	4610      	mov	r0, r2
  502b08:	f765 f202 	bl	67f10 <MP_AddMod>
  502b0c:	2206      	movs	r2, #6
  502b0e:	4669      	mov	r1, sp
  502b10:	a812      	add	r0, sp, #72	@ 0x48
  502b12:	f765 f172 	bl	67dfa <MP_CMP>
  502b16:	b110      	cbz	r0, 502b1e <ape_validate_key_192+0xb0>
  502b18:	2000      	movs	r0, #0
  502b1a:	b018      	add	sp, #96	@ 0x60
  502b1c:	bd70      	pop	{r4, r5, r6, pc}
  502b1e:	2001      	movs	r0, #1
  502b20:	e7fb      	b.n	502b1a <ape_validate_key_192+0xac>

00502b22 <ape_validate_key_256>:
  502b22:	b570      	push	{r4, r5, r6, lr}
  502b24:	b0a0      	sub	sp, #128	@ 0x80
  502b26:	4604      	mov	r4, r0
  502b28:	f100 0520 	add.w	r5, r0, #32
  502b2c:	2108      	movs	r1, #8
  502b2e:	a810      	add	r0, sp, #64	@ 0x40
  502b30:	f765 f144 	bl	67dbc <MP_Init>
  502b34:	2208      	movs	r2, #8
  502b36:	4621      	mov	r1, r4
  502b38:	a810      	add	r0, sp, #64	@ 0x40
  502b3a:	f765 f15e 	bl	67dfa <MP_CMP>
  502b3e:	1c40      	adds	r0, r0, #1
  502b40:	d144      	bne.n	502bcc <ape_validate_key_256+0xaa>
  502b42:	4934      	ldr	r1, [pc, #208]	@ (502c14 <_ape_validate_key+0x3e>)
  502b44:	2208      	movs	r2, #8
  502b46:	460e      	mov	r6, r1
  502b48:	4620      	mov	r0, r4
  502b4a:	f765 f156 	bl	67dfa <MP_CMP>
  502b4e:	1c40      	adds	r0, r0, #1
  502b50:	d13c      	bne.n	502bcc <ape_validate_key_256+0xaa>
  502b52:	2208      	movs	r2, #8
  502b54:	4629      	mov	r1, r5
  502b56:	a810      	add	r0, sp, #64	@ 0x40
  502b58:	f765 f14f 	bl	67dfa <MP_CMP>
  502b5c:	1c40      	adds	r0, r0, #1
  502b5e:	d135      	bne.n	502bcc <ape_validate_key_256+0xaa>
  502b60:	2208      	movs	r2, #8
  502b62:	4631      	mov	r1, r6
  502b64:	4628      	mov	r0, r5
  502b66:	f765 f148 	bl	67dfa <MP_CMP>
  502b6a:	1c40      	adds	r0, r0, #1
  502b6c:	d12e      	bne.n	502bcc <ape_validate_key_256+0xaa>
  502b6e:	2208      	movs	r2, #8
  502b70:	4629      	mov	r1, r5
  502b72:	a818      	add	r0, sp, #96	@ 0x60
  502b74:	f765 f1c3 	bl	67efe <MP_MersennsSquaMod>
  502b78:	2208      	movs	r2, #8
  502b7a:	4621      	mov	r1, r4
  502b7c:	a808      	add	r0, sp, #32
  502b7e:	f765 f1be 	bl	67efe <MP_MersennsSquaMod>
  502b82:	a908      	add	r1, sp, #32
  502b84:	2308      	movs	r3, #8
  502b86:	4622      	mov	r2, r4
  502b88:	4608      	mov	r0, r1
  502b8a:	f765 f1af 	bl	67eec <MP_MersennsMultMod>
  502b8e:	4622      	mov	r2, r4
  502b90:	2308      	movs	r3, #8
  502b92:	4611      	mov	r1, r2
  502b94:	4668      	mov	r0, sp
  502b96:	f765 f1bb 	bl	67f10 <MP_AddMod>
  502b9a:	4669      	mov	r1, sp
  502b9c:	2308      	movs	r3, #8
  502b9e:	4622      	mov	r2, r4
  502ba0:	4608      	mov	r0, r1
  502ba2:	f765 f1b5 	bl	67f10 <MP_AddMod>
  502ba6:	491b      	ldr	r1, [pc, #108]	@ (502c14 <_ape_validate_key+0x3e>)
  502ba8:	466a      	mov	r2, sp
  502baa:	2308      	movs	r3, #8
  502bac:	3924      	subs	r1, #36	@ 0x24
  502bae:	4610      	mov	r0, r2
  502bb0:	f765 f1b7 	bl	67f22 <MP_SubMod>
  502bb4:	466a      	mov	r2, sp
  502bb6:	2308      	movs	r3, #8
  502bb8:	a908      	add	r1, sp, #32
  502bba:	4610      	mov	r0, r2
  502bbc:	f765 f1a8 	bl	67f10 <MP_AddMod>
  502bc0:	2208      	movs	r2, #8
  502bc2:	4669      	mov	r1, sp
  502bc4:	a818      	add	r0, sp, #96	@ 0x60
  502bc6:	f765 f118 	bl	67dfa <MP_CMP>
  502bca:	b110      	cbz	r0, 502bd2 <ape_validate_key_256+0xb0>
  502bcc:	2000      	movs	r0, #0
  502bce:	b020      	add	sp, #128	@ 0x80
  502bd0:	bd70      	pop	{r4, r5, r6, pc}
  502bd2:	2001      	movs	r0, #1
  502bd4:	e7fb      	b.n	502bce <ape_validate_key_256+0xac>

00502bd6 <_ape_validate_key>:
  502bd6:	b510      	push	{r4, lr}
  502bd8:	4c09      	ldr	r4, [pc, #36]	@ (502c00 <_ape_validate_key+0x2a>)
  502bda:	1d20      	adds	r0, r4, #4
  502bdc:	f7ff ff24 	bl	502a28 <ape_isLocalPublicKey>
  502be0:	b108      	cbz	r0, 502be6 <_ape_validate_key+0x10>
  502be2:	2000      	movs	r0, #0
  502be4:	bd10      	pop	{r4, pc}
  502be6:	6820      	ldr	r0, [r4, #0]
  502be8:	f773 f13a 	bl	75e60 <Ae8695000>
  502bec:	2800      	cmp	r0, #0
  502bee:	f104 0004 	add.w	r0, r4, #4
  502bf2:	d002      	beq.n	502bfa <_ape_validate_key+0x24>
  502bf4:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  502bf8:	e793      	b.n	502b22 <ape_validate_key_256>
  502bfa:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  502bfe:	e736      	b.n	502a6e <ape_validate_key_192>
  502c00:	0020d910 	.word	0x0020d910
  502c04:	00201040 	.word	0x00201040
  502c08:	000f7168 	.word	0x000f7168
  502c0c:	0020d9e0 	.word	0x0020d9e0
  502c10:	0020d788 	.word	0x0020d788
  502c14:	0020d86c 	.word	0x0020d86c

00502c18 <bthci_cmd_ble_readAdvTxPower>:
  502c18:	b538      	push	{r3, r4, r5, lr}
  502c1a:	4614      	mov	r4, r2
  502c1c:	1d92      	adds	r2, r2, #6
  502c1e:	4669      	mov	r1, sp
  502c20:	f06f 007e 	mvn.w	r0, #126	@ 0x7e
  502c24:	f7b0 f1a4 	bl	b2f70 <A3cca7e00>
  502c28:	1de2      	adds	r2, r4, #7
  502c2a:	4669      	mov	r1, sp
  502c2c:	207e      	movs	r0, #126	@ 0x7e
  502c2e:	f7b0 f19f 	bl	b2f70 <A3cca7e00>
  502c32:	bd38      	pop	{r3, r4, r5, pc}

00502c34 <bthci_cmd_ble_HandleGenerateDHKey_patch>:
  502c34:	b530      	push	{r4, r5, lr}
  502c36:	f100 0409 	add.w	r4, r0, #9
  502c3a:	2500      	movs	r5, #0
  502c3c:	b089      	sub	sp, #36	@ 0x24
  502c3e:	f8b0 0009 	ldrh.w	r0, [r0, #9]
  502c42:	4629      	mov	r1, r5
  502c44:	f70e f5f1 	bl	1182a <Aa7408c00>
  502c48:	1ce0      	adds	r0, r4, #3
  502c4a:	f7ff ff6a 	bl	502b22 <ape_validate_key_256>
  502c4e:	b130      	cbz	r0, 502c5e <bthci_cmd_ble_HandleGenerateDHKey_patch+0x2a>
  502c50:	2308      	movs	r3, #8
  502c52:	466a      	mov	r2, sp
  502c54:	1ce1      	adds	r1, r4, #3
  502c56:	4808      	ldr	r0, [pc, #32]	@ (502c78 <bthci_cmd_ble_HandleGenerateDHKey_patch+0x44>)
  502c58:	f7b8 f20a 	bl	bb070 <A99a81200>
  502c5c:	e005      	b.n	502c6a <bthci_cmd_ble_HandleGenerateDHKey_patch+0x36>
  502c5e:	22ff      	movs	r2, #255	@ 0xff
  502c60:	2120      	movs	r1, #32
  502c62:	4668      	mov	r0, sp
  502c64:	f798 f3e1 	bl	9b42a <Aa9987800>
  502c68:	2512      	movs	r5, #18
  502c6a:	4669      	mov	r1, sp
  502c6c:	4628      	mov	r0, r5
  502c6e:	f7a1 f3eb 	bl	a4448 <A3f6e4800>
  502c72:	b009      	add	sp, #36	@ 0x24
  502c74:	bd30      	pop	{r4, r5, pc}
  502c76:	0000      	.short	0x0000
  502c78:	0020e1ac 	.word	0x0020e1ac

00502c7c <bthci_cmd_info_HandleRead_Local_Supported_Commands_New>:
  502c7c:	b510      	push	{r4, lr}
  502c7e:	1d94      	adds	r4, r2, #6
  502c80:	f724 f32c 	bl	272dc <A01406400>
  502c84:	2008      	movs	r0, #8
  502c86:	f884 0029 	strb.w	r0, [r4, #41]	@ 0x29
  502c8a:	79a0      	ldrb	r0, [r4, #6]
  502c8c:	f020 00e0 	bic.w	r0, r0, #224	@ 0xe0
  502c90:	71a0      	strb	r0, [r4, #6]
  502c92:	7aa0      	ldrb	r0, [r4, #10]
  502c94:	f020 0018 	bic.w	r0, r0, #24
  502c98:	72a0      	strb	r0, [r4, #10]
  502c9a:	2080      	movs	r0, #128	@ 0x80
  502c9c:	f884 0026 	strb.w	r0, [r4, #38]	@ 0x26
  502ca0:	bd10      	pop	{r4, pc}

00502ca2 <dhm_sco_apipe_len_patch_init>:
  502ca2:	480d      	ldr	r0, [pc, #52]	@ (502cd8 <bthci_cmd_info_HandleRead_Local_Version_Information_new+0x26>)
  502ca4:	210c      	movs	r1, #12
  502ca6:	7041      	strb	r1, [r0, #1]
  502ca8:	7001      	strb	r1, [r0, #0]
  502caa:	2103      	movs	r1, #3
  502cac:	7081      	strb	r1, [r0, #2]
  502cae:	70c1      	strb	r1, [r0, #3]
  502cb0:	4770      	bx	lr

00502cb2 <bthci_cmd_info_HandleRead_Local_Version_Information_new>:
  502cb2:	b570      	push	{r4, r5, r6, lr}
  502cb4:	4614      	mov	r4, r2
  502cb6:	f772 f277 	bl	751a8 <A61a6ca00>
  502cba:	4d08      	ldr	r5, [pc, #32]	@ (502cdc <bthci_cmd_info_HandleRead_Local_Version_Information_new+0x2a>)
  502cbc:	71a0      	strb	r0, [r4, #6]
  502cbe:	8b68      	ldrh	r0, [r5, #26]
  502cc0:	f8a4 0007 	strh.w	r0, [r4, #7]
  502cc4:	f772 f29b 	bl	751fe <A6e5cdc00>
  502cc8:	7260      	strb	r0, [r4, #9]
  502cca:	4805      	ldr	r0, [pc, #20]	@ (502ce0 <bthci_cmd_info_HandleRead_Local_Version_Information_new+0x2e>)
  502ccc:	8800      	ldrh	r0, [r0, #0]
  502cce:	8160      	strh	r0, [r4, #10]
  502cd0:	8b28      	ldrh	r0, [r5, #24]
  502cd2:	81a0      	strh	r0, [r4, #12]
  502cd4:	bd70      	pop	{r4, r5, r6, pc}
  502cd6:	0000      	.short	0x0000
  502cd8:	0020739e 	.word	0x0020739e
  502cdc:	00200f24 	.word	0x00200f24
  502ce0:	002111cc 	.word	0x002111cc

00502ce4 <bthci_cmd_lc_CreateEnhancedSynchronousConnection_coding_format_transparent>:
  502ce4:	1d40      	adds	r0, r0, #5
  502ce6:	7a01      	ldrb	r1, [r0, #8]
  502ce8:	2903      	cmp	r1, #3
  502cea:	d10b      	bne.n	502d04 <bthci_cmd_lc_CreateEnhancedSynchronousConnection_coding_format_transparent+0x20>
  502cec:	4aff      	ldr	r2, [pc, #1020]	@ (5030ec <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2e8>)
  502cee:	f8d0 1016 	ldr.w	r1, [r0, #22]
  502cf2:	7890      	ldrb	r0, [r2, #2]
  502cf4:	f5b1 5f7a 	cmp.w	r1, #16000	@ 0x3e80
  502cf8:	f020 00c0 	bic.w	r0, r0, #192	@ 0xc0
  502cfc:	d004      	beq.n	502d08 <bthci_cmd_lc_CreateEnhancedSynchronousConnection_coding_format_transparent+0x24>
  502cfe:	f5b1 5ffa 	cmp.w	r1, #8000	@ 0x1f40
  502d02:	d002      	beq.n	502d0a <bthci_cmd_lc_CreateEnhancedSynchronousConnection_coding_format_transparent+0x26>
  502d04:	2012      	movs	r0, #18
  502d06:	4770      	bx	lr
  502d08:	3040      	adds	r0, #64	@ 0x40
  502d0a:	7090      	strb	r0, [r2, #2]
  502d0c:	2000      	movs	r0, #0
  502d0e:	4770      	bx	lr

00502d10 <bthci_cmd_lc_HandleSetup_Synchronous_Connection_patch>:
  502d10:	b538      	push	{r3, r4, r5, lr}
  502d12:	f100 0409 	add.w	r4, r0, #9
  502d16:	2000      	movs	r0, #0
  502d18:	9000      	str	r0, [sp, #0]
  502d1a:	8a60      	ldrh	r0, [r4, #18]
  502d1c:	7c61      	ldrb	r1, [r4, #17]
  502d1e:	f5a0 427f 	sub.w	r2, r0, #65280	@ 0xff00
  502d22:	3aff      	subs	r2, #255	@ 0xff
  502d24:	d100      	bne.n	502d28 <bthci_cmd_lc_HandleSetup_Synchronous_Connection_patch+0x18>
  502d26:	203f      	movs	r0, #63	@ 0x3f
  502d28:	f480 7070 	eor.w	r0, r0, #960	@ 0x3c0
  502d2c:	2901      	cmp	r1, #1
  502d2e:	d001      	beq.n	502d34 <bthci_cmd_lc_HandleSetup_Synchronous_Connection_patch+0x24>
  502d30:	2902      	cmp	r1, #2
  502d32:	d102      	bne.n	502d3a <bthci_cmd_lc_HandleSetup_Synchronous_Connection_patch+0x2a>
  502d34:	f410 7f7e 	tst.w	r0, #1016	@ 0x3f8
  502d38:	d011      	beq.n	502d5e <bthci_cmd_lc_HandleSetup_Synchronous_Connection_patch+0x4e>
  502d3a:	466a      	mov	r2, sp
  502d3c:	2100      	movs	r1, #0
  502d3e:	4620      	mov	r0, r4
  502d40:	f72b f39d 	bl	2e47e <Ac0388800>
  502d44:	4605      	mov	r5, r0
  502d46:	8820      	ldrh	r0, [r4, #0]
  502d48:	4629      	mov	r1, r5
  502d4a:	f70e f56e 	bl	1182a <Aa7408c00>
  502d4e:	2d00      	cmp	r5, #0
  502d50:	d104      	bne.n	502d5c <bthci_cmd_lc_HandleSetup_Synchronous_Connection_patch+0x4c>
  502d52:	4ae7      	ldr	r2, [pc, #924]	@ (5030f0 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2ec>)
  502d54:	4621      	mov	r1, r4
  502d56:	9800      	ldr	r0, [sp, #0]
  502d58:	f79b f525 	bl	9e7a6 <Ac2a31e00>
  502d5c:	bd38      	pop	{r3, r4, r5, pc}
  502d5e:	2512      	movs	r5, #18
  502d60:	e7f1      	b.n	502d46 <bthci_cmd_lc_HandleSetup_Synchronous_Connection_patch+0x36>

00502d62 <bthci_cmd_lc_HandleEnhanced_Setup_Synchronous_Connection_patch>:
  502d62:	b538      	push	{r3, r4, r5, lr}
  502d64:	f100 0409 	add.w	r4, r0, #9
  502d68:	2000      	movs	r0, #0
  502d6a:	9000      	str	r0, [sp, #0]
  502d6c:	f8b4 003b 	ldrh.w	r0, [r4, #59]	@ 0x3b
  502d70:	f894 103d 	ldrb.w	r1, [r4, #61]	@ 0x3d
  502d74:	f5a0 427f 	sub.w	r2, r0, #65280	@ 0xff00
  502d78:	3aff      	subs	r2, #255	@ 0xff
  502d7a:	d100      	bne.n	502d7e <bthci_cmd_lc_HandleEnhanced_Setup_Synchronous_Connection_patch+0x1c>
  502d7c:	203f      	movs	r0, #63	@ 0x3f
  502d7e:	f480 7070 	eor.w	r0, r0, #960	@ 0x3c0
  502d82:	2901      	cmp	r1, #1
  502d84:	d001      	beq.n	502d8a <bthci_cmd_lc_HandleEnhanced_Setup_Synchronous_Connection_patch+0x28>
  502d86:	2902      	cmp	r1, #2
  502d88:	d102      	bne.n	502d90 <bthci_cmd_lc_HandleEnhanced_Setup_Synchronous_Connection_patch+0x2e>
  502d8a:	f410 7f7e 	tst.w	r0, #1016	@ 0x3f8
  502d8e:	d010      	beq.n	502db2 <bthci_cmd_lc_HandleEnhanced_Setup_Synchronous_Connection_patch+0x50>
  502d90:	4669      	mov	r1, sp
  502d92:	4620      	mov	r0, r4
  502d94:	f72c f2ca 	bl	2f32c <A47964800+0x86>
  502d98:	4605      	mov	r5, r0
  502d9a:	8820      	ldrh	r0, [r4, #0]
  502d9c:	4629      	mov	r1, r5
  502d9e:	f70e f544 	bl	1182a <Aa7408c00>
  502da2:	2d00      	cmp	r5, #0
  502da4:	d104      	bne.n	502db0 <bthci_cmd_lc_HandleEnhanced_Setup_Synchronous_Connection_patch+0x4e>
  502da6:	4ad3      	ldr	r2, [pc, #844]	@ (5030f4 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2f0>)
  502da8:	4621      	mov	r1, r4
  502daa:	9800      	ldr	r0, [sp, #0]
  502dac:	f79b f4fb 	bl	9e7a6 <Ac2a31e00>
  502db0:	bd38      	pop	{r3, r4, r5, pc}
  502db2:	2512      	movs	r5, #18
  502db4:	e7f1      	b.n	502d9a <bthci_cmd_lc_HandleEnhanced_Setup_Synchronous_Connection_patch+0x38>

00502db6 <bthci_cmd_lc_HandleMaster_Link_Key_patch>:
  502db6:	b570      	push	{r4, r5, r6, lr}
  502db8:	7b04      	ldrb	r4, [r0, #12]
  502dba:	2500      	movs	r5, #0
  502dbc:	f100 0609 	add.w	r6, r0, #9
  502dc0:	2c01      	cmp	r4, #1
  502dc2:	d803      	bhi.n	502dcc <bthci_cmd_lc_HandleMaster_Link_Key_patch+0x16>
  502dc4:	2001      	movs	r0, #1
  502dc6:	f772 f5af 	bl	75928 <Aa9d89200>
  502dca:	b900      	cbnz	r0, 502dce <bthci_cmd_lc_HandleMaster_Link_Key_patch+0x18>
  502dcc:	2512      	movs	r5, #18
  502dce:	2c01      	cmp	r4, #1
  502dd0:	d103      	bne.n	502dda <bthci_cmd_lc_HandleMaster_Link_Key_patch+0x24>
  502dd2:	f773 f159 	bl	76088 <Ae5af3000>
  502dd6:	b100      	cbz	r0, 502dda <bthci_cmd_lc_HandleMaster_Link_Key_patch+0x24>
  502dd8:	250c      	movs	r5, #12
  502dda:	48c7      	ldr	r0, [pc, #796]	@ (5030f8 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2f4>)
  502ddc:	f890 10ff 	ldrb.w	r1, [r0, #255]	@ 0xff
  502de0:	42a1      	cmp	r1, r4
  502de2:	d101      	bne.n	502de8 <bthci_cmd_lc_HandleMaster_Link_Key_patch+0x32>
  502de4:	250c      	movs	r5, #12
  502de6:	e001      	b.n	502dec <bthci_cmd_lc_HandleMaster_Link_Key_patch+0x36>
  502de8:	f880 40ff 	strb.w	r4, [r0, #255]	@ 0xff
  502dec:	8830      	ldrh	r0, [r6, #0]
  502dee:	4629      	mov	r1, r5
  502df0:	f70e f51b 	bl	1182a <Aa7408c00>
  502df4:	2d00      	cmp	r5, #0
  502df6:	d104      	bne.n	502e02 <bthci_cmd_lc_HandleMaster_Link_Key_patch+0x4c>
  502df8:	4620      	mov	r0, r4
  502dfa:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  502dfe:	f7ac b1c9 	b.w	af194 <Ab1133400>
  502e02:	bd70      	pop	{r4, r5, r6, pc}

00502e04 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection>:
  502e04:	e92d 4ff1 	stmdb	sp!, {r0, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  502e08:	b084      	sub	sp, #16
  502e0a:	9c04      	ldr	r4, [sp, #16]
  502e0c:	9804      	ldr	r0, [sp, #16]
  502e0e:	3409      	adds	r4, #9
  502e10:	1cc0      	adds	r0, r0, #3
  502e12:	f8b4 b034 	ldrh.w	fp, [r4, #52]	@ 0x34
  502e16:	f894 9038 	ldrb.w	r9, [r4, #56]	@ 0x38
  502e1a:	f772 f241 	bl	752a0 <A65304400>
  502e1e:	6a05      	ldr	r5, [r0, #32]
  502e20:	b170      	cbz	r0, 502e40 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x3c>
  502e22:	f1a9 0103 	sub.w	r1, r9, #3
  502e26:	29fc      	cmp	r1, #252	@ 0xfc
  502e28:	d32b      	bcc.n	502e82 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x7e>
  502e2a:	f1bb 0f04 	cmp.w	fp, #4
  502e2e:	d328      	bcc.n	502e82 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x7e>
  502e30:	f8b5 10d0 	ldrh.w	r1, [r5, #208]	@ 0xd0
  502e34:	0449      	lsls	r1, r1, #17
  502e36:	d405      	bmi.n	502e44 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x40>
  502e38:	8ee1      	ldrh	r1, [r4, #54]	@ 0x36
  502e3a:	0749      	lsls	r1, r1, #29
  502e3c:	d002      	beq.n	502e44 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x40>
  502e3e:	e009      	b.n	502e54 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x50>
  502e40:	2002      	movs	r0, #2
  502e42:	e01f      	b.n	502e84 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x80>
  502e44:	6822      	ldr	r2, [r4, #0]
  502e46:	6861      	ldr	r1, [r4, #4]
  502e48:	428a      	cmp	r2, r1
  502e4a:	d003      	beq.n	502e54 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x50>
  502e4c:	b10a      	cbz	r2, 502e52 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x4e>
  502e4e:	b9c1      	cbnz	r1, 502e82 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x7e>
  502e50:	e000      	b.n	502e54 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x50>
  502e52:	b1b1      	cbz	r1, 502e82 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x7e>
  502e54:	7a21      	ldrb	r1, [r4, #8]
  502e56:	7b62      	ldrb	r2, [r4, #13]
  502e58:	4291      	cmp	r1, r2
  502e5a:	d112      	bne.n	502e82 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x7e>
  502e5c:	8a61      	ldrh	r1, [r4, #18]
  502e5e:	b181      	cbz	r1, 502e82 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x7e>
  502e60:	8aa1      	ldrh	r1, [r4, #20]
  502e62:	b171      	cbz	r1, 502e82 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x7e>
  502e64:	f8d4 2016 	ldr.w	r2, [r4, #22]
  502e68:	f8d4 101a 	ldr.w	r1, [r4, #26]
  502e6c:	428a      	cmp	r2, r1
  502e6e:	d003      	beq.n	502e78 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x74>
  502e70:	b10a      	cbz	r2, 502e76 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x72>
  502e72:	b931      	cbnz	r1, 502e82 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x7e>
  502e74:	e000      	b.n	502e78 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x74>
  502e76:	b121      	cbz	r1, 502e82 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x7e>
  502e78:	7fa1      	ldrb	r1, [r4, #30]
  502e7a:	f894 2023 	ldrb.w	r2, [r4, #35]	@ 0x23
  502e7e:	4291      	cmp	r1, r2
  502e80:	d002      	beq.n	502e88 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x84>
  502e82:	2012      	movs	r0, #18
  502e84:	4682      	mov	sl, r0
  502e86:	e1c1      	b.n	50320c <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x408>
  502e88:	8ee1      	ldrh	r1, [r4, #54]	@ 0x36
  502e8a:	f5a1 427f 	sub.w	r2, r1, #65280	@ 0xff00
  502e8e:	3aff      	subs	r2, #255	@ 0xff
  502e90:	d101      	bne.n	502e96 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x92>
  502e92:	213f      	movs	r1, #63	@ 0x3f
  502e94:	86e1      	strh	r1, [r4, #54]	@ 0x36
  502e96:	8ee1      	ldrh	r1, [r4, #54]	@ 0x36
  502e98:	466a      	mov	r2, sp
  502e9a:	f481 7370 	eor.w	r3, r1, #960	@ 0x3c0
  502e9e:	f100 0134 	add.w	r1, r0, #52	@ 0x34
  502ea2:	86e3      	strh	r3, [r4, #54]	@ 0x36
  502ea4:	4618      	mov	r0, r3
  502ea6:	f720 f3a3 	bl	235f0 <Ab664b400>
  502eaa:	f000 0aff 	and.w	sl, r0, #255	@ 0xff
  502eae:	9800      	ldr	r0, [sp, #0]
  502eb0:	86e0      	strh	r0, [r4, #54]	@ 0x36
  502eb2:	4620      	mov	r0, r4
  502eb4:	f72c f1f7 	bl	2f2a6 <A47964800>
  502eb8:	4601      	mov	r1, r0
  502eba:	4a8f      	ldr	r2, [pc, #572]	@ (5030f8 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2f4>)
  502ebc:	b280      	uxth	r0, r0
  502ebe:	9002      	str	r0, [sp, #8]
  502ec0:	f8a2 0060 	strh.w	r0, [r2, #96]	@ 0x60
  502ec4:	f8b5 20d0 	ldrh.w	r2, [r5, #208]	@ 0xd0
  502ec8:	f360 020b 	bfi	r2, r0, #0, #12
  502ecc:	f8a5 20d0 	strh.w	r2, [r5, #208]	@ 0xd0
  502ed0:	b38d      	cbz	r5, 502f36 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x132>
  502ed2:	0788      	lsls	r0, r1, #30
  502ed4:	0f41      	lsrs	r1, r0, #29
  502ed6:	20d2      	movs	r0, #210	@ 0xd2
  502ed8:	40c8      	lsrs	r0, r1
  502eda:	f895 10c3 	ldrb.w	r1, [r5, #195]	@ 0xc3
  502ede:	f000 0003 	and.w	r0, r0, #3
  502ee2:	4288      	cmp	r0, r1
  502ee4:	d17c      	bne.n	502fe0 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x1dc>
  502ee6:	f894 0030 	ldrb.w	r0, [r4, #48]	@ 0x30
  502eea:	28ff      	cmp	r0, #255	@ 0xff
  502eec:	d103      	bne.n	502ef6 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0xf2>
  502eee:	4882      	ldr	r0, [pc, #520]	@ (5030f8 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2f4>)
  502ef0:	f890 0038 	ldrb.w	r0, [r0, #56]	@ 0x38
  502ef4:	b9f8      	cbnz	r0, 502f36 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x132>
  502ef6:	7fa0      	ldrb	r0, [r4, #30]
  502ef8:	2802      	cmp	r0, #2
  502efa:	d105      	bne.n	502f08 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x104>
  502efc:	7a21      	ldrb	r1, [r4, #8]
  502efe:	2902      	cmp	r1, #2
  502f00:	d102      	bne.n	502f08 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x104>
  502f02:	497e      	ldr	r1, [pc, #504]	@ (5030fc <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2f8>)
  502f04:	223c      	movs	r2, #60	@ 0x3c
  502f06:	700a      	strb	r2, [r1, #0]
  502f08:	4e78      	ldr	r6, [pc, #480]	@ (5030ec <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2e8>)
  502f0a:	78b1      	ldrb	r1, [r6, #2]
  502f0c:	f3c1 01c2 	ubfx	r1, r1, #3, #3
  502f10:	9101      	str	r1, [sp, #4]
  502f12:	7a21      	ldrb	r1, [r4, #8]
  502f14:	2905      	cmp	r1, #5
  502f16:	d104      	bne.n	502f22 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x11e>
  502f18:	8d21      	ldrh	r1, [r4, #40]	@ 0x28
  502f1a:	2910      	cmp	r1, #16
  502f1c:	d101      	bne.n	502f22 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x11e>
  502f1e:	2804      	cmp	r0, #4
  502f20:	d00a      	beq.n	502f38 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x134>
  502f22:	2100      	movs	r1, #0
  502f24:	4608      	mov	r0, r1
  502f26:	f752 f571 	bl	55a0c <A17d7f600>
  502f2a:	f8d4 0016 	ldr.w	r0, [r4, #22]
  502f2e:	b130      	cbz	r0, 502f3e <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x13a>
  502f30:	f8d4 0016 	ldr.w	r0, [r4, #22]
  502f34:	e007      	b.n	502f46 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x142>
  502f36:	e053      	b.n	502fe0 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x1dc>
  502f38:	2100      	movs	r1, #0
  502f3a:	2001      	movs	r0, #1
  502f3c:	e7f3      	b.n	502f26 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x122>
  502f3e:	f8d4 001a 	ldr.w	r0, [r4, #26]
  502f42:	f8c4 0016 	str.w	r0, [r4, #22]
  502f46:	8d21      	ldrh	r1, [r4, #40]	@ 0x28
  502f48:	f44f 28fa 	mov.w	r8, #512000	@ 0x7d000
  502f4c:	08c9      	lsrs	r1, r1, #3
  502f4e:	fbb0 f0f1 	udiv	r0, r0, r1
  502f52:	f5b0 5ffa 	cmp.w	r0, #8000	@ 0x1f40
  502f56:	d006      	beq.n	502f66 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x162>
  502f58:	f5b0 5f7a 	cmp.w	r0, #16000	@ 0x3e80
  502f5c:	d00f      	beq.n	502f7e <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x17a>
  502f5e:	f5b0 6f7a 	cmp.w	r0, #4000	@ 0xfa0
  502f62:	d018      	beq.n	502f96 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x192>
  502f64:	e03c      	b.n	502fe0 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x1dc>
  502f66:	78b0      	ldrb	r0, [r6, #2]
  502f68:	f44f 317a 	mov.w	r1, #256000	@ 0x3e800
  502f6c:	f020 00c0 	bic.w	r0, r0, #192	@ 0xc0
  502f70:	70b0      	strb	r0, [r6, #2]
  502f72:	7830      	ldrb	r0, [r6, #0]
  502f74:	f020 0038 	bic.w	r0, r0, #56	@ 0x38
  502f78:	3008      	adds	r0, #8
  502f7a:	7030      	strb	r0, [r6, #0]
  502f7c:	e016      	b.n	502fac <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x1a8>
  502f7e:	78b0      	ldrb	r0, [r6, #2]
  502f80:	4641      	mov	r1, r8
  502f82:	f020 00c0 	bic.w	r0, r0, #192	@ 0xc0
  502f86:	3040      	adds	r0, #64	@ 0x40
  502f88:	70b0      	strb	r0, [r6, #2]
  502f8a:	7830      	ldrb	r0, [r6, #0]
  502f8c:	f020 0038 	bic.w	r0, r0, #56	@ 0x38
  502f90:	3010      	adds	r0, #16
  502f92:	7030      	strb	r0, [r6, #0]
  502f94:	e00a      	b.n	502fac <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x1a8>
  502f96:	78b0      	ldrb	r0, [r6, #2]
  502f98:	f44f 31fa 	mov.w	r1, #128000	@ 0x1f400
  502f9c:	f020 00c0 	bic.w	r0, r0, #192	@ 0xc0
  502fa0:	3080      	adds	r0, #128	@ 0x80
  502fa2:	70b0      	strb	r0, [r6, #2]
  502fa4:	7830      	ldrb	r0, [r6, #0]
  502fa6:	f020 0038 	bic.w	r0, r0, #56	@ 0x38
  502faa:	7030      	strb	r0, [r6, #0]
  502fac:	f894 7030 	ldrb.w	r7, [r4, #48]	@ 0x30
  502fb0:	4853      	ldr	r0, [pc, #332]	@ (503100 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2fc>)
  502fb2:	2f01      	cmp	r7, #1
  502fb4:	d018      	beq.n	502fe8 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x1e4>
  502fb6:	2200      	movs	r2, #0
  502fb8:	2f04      	cmp	r7, #4
  502fba:	d019      	beq.n	502ff0 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x1ec>
  502fbc:	2f06      	cmp	r7, #6
  502fbe:	d021      	beq.n	503004 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x200>
  502fc0:	2301      	movs	r3, #1
  502fc2:	2f08      	cmp	r7, #8
  502fc4:	d029      	beq.n	50301a <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x216>
  502fc6:	2f0a      	cmp	r7, #10
  502fc8:	d033      	beq.n	503032 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x22e>
  502fca:	2f03      	cmp	r7, #3
  502fcc:	d03f      	beq.n	50304e <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x24a>
  502fce:	2f05      	cmp	r7, #5
  502fd0:	d042      	beq.n	503058 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x254>
  502fd2:	2f07      	cmp	r7, #7
  502fd4:	d04a      	beq.n	50306c <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x268>
  502fd6:	2f09      	cmp	r7, #9
  502fd8:	d054      	beq.n	503084 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x280>
  502fda:	2f0b      	cmp	r7, #11
  502fdc:	d05c      	beq.n	503098 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x294>
  502fde:	b3af      	cbz	r7, 50304c <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x248>
  502fe0:	2012      	movs	r0, #18
  502fe2:	b005      	add	sp, #20
  502fe4:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
  502fe8:	78b2      	ldrb	r2, [r6, #2]
  502fea:	f022 0238 	bic.w	r2, r2, #56	@ 0x38
  502fee:	e063      	b.n	5030b8 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2b4>
  502ff0:	78b1      	ldrb	r1, [r6, #2]
  502ff2:	7833      	ldrb	r3, [r6, #0]
  502ff4:	f021 0138 	bic.w	r1, r1, #56	@ 0x38
  502ff8:	f043 0302 	orr.w	r3, r3, #2
  502ffc:	7033      	strb	r3, [r6, #0]
  502ffe:	f041 0104 	orr.w	r1, r1, #4
  503002:	e006      	b.n	503012 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x20e>
  503004:	7833      	ldrb	r3, [r6, #0]
  503006:	78b1      	ldrb	r1, [r6, #2]
  503008:	f023 0302 	bic.w	r3, r3, #2
  50300c:	7033      	strb	r3, [r6, #0]
  50300e:	f021 013c 	bic.w	r1, r1, #60	@ 0x3c
  503012:	70b1      	strb	r1, [r6, #2]
  503014:	70f2      	strb	r2, [r6, #3]
  503016:	7002      	strb	r2, [r0, #0]
  503018:	e07e      	b.n	503118 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x314>
  50301a:	78b7      	ldrb	r7, [r6, #2]
  50301c:	f896 c000 	ldrb.w	ip, [r6]
  503020:	f027 0738 	bic.w	r7, r7, #56	@ 0x38
  503024:	f04c 0c02 	orr.w	ip, ip, #2
  503028:	f886 c000 	strb.w	ip, [r6]
  50302c:	f047 0704 	orr.w	r7, r7, #4
  503030:	e008      	b.n	503044 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x240>
  503032:	f896 c000 	ldrb.w	ip, [r6]
  503036:	78b7      	ldrb	r7, [r6, #2]
  503038:	f02c 0c02 	bic.w	ip, ip, #2
  50303c:	f886 c000 	strb.w	ip, [r6]
  503040:	f027 073c 	bic.w	r7, r7, #60	@ 0x3c
  503044:	70b7      	strb	r7, [r6, #2]
  503046:	70f2      	strb	r2, [r6, #3]
  503048:	7003      	strb	r3, [r0, #0]
  50304a:	e039      	b.n	5030c0 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2bc>
  50304c:	e030      	b.n	5030b0 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2ac>
  50304e:	78b2      	ldrb	r2, [r6, #2]
  503050:	f022 0238 	bic.w	r2, r2, #56	@ 0x38
  503054:	3218      	adds	r2, #24
  503056:	e02f      	b.n	5030b8 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2b4>
  503058:	78b1      	ldrb	r1, [r6, #2]
  50305a:	f021 0738 	bic.w	r7, r1, #56	@ 0x38
  50305e:	7831      	ldrb	r1, [r6, #0]
  503060:	f041 0102 	orr.w	r1, r1, #2
  503064:	7031      	strb	r1, [r6, #0]
  503066:	f047 0104 	orr.w	r1, r7, #4
  50306a:	e008      	b.n	50307e <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x27a>
  50306c:	78b1      	ldrb	r1, [r6, #2]
  50306e:	f021 0738 	bic.w	r7, r1, #56	@ 0x38
  503072:	7831      	ldrb	r1, [r6, #0]
  503074:	f021 0102 	bic.w	r1, r1, #2
  503078:	7031      	strb	r1, [r6, #0]
  50307a:	f027 0104 	bic.w	r1, r7, #4
  50307e:	70b1      	strb	r1, [r6, #2]
  503080:	70f3      	strb	r3, [r6, #3]
  503082:	e7c8      	b.n	503016 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x212>
  503084:	78b2      	ldrb	r2, [r6, #2]
  503086:	f022 0738 	bic.w	r7, r2, #56	@ 0x38
  50308a:	7832      	ldrb	r2, [r6, #0]
  50308c:	f042 0202 	orr.w	r2, r2, #2
  503090:	7032      	strb	r2, [r6, #0]
  503092:	f047 0204 	orr.w	r2, r7, #4
  503096:	e008      	b.n	5030aa <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x2a6>
  503098:	78b2      	ldrb	r2, [r6, #2]
  50309a:	f022 0738 	bic.w	r7, r2, #56	@ 0x38
  50309e:	7832      	ldrb	r2, [r6, #0]
  5030a0:	f022 0202 	bic.w	r2, r2, #2
  5030a4:	7032      	strb	r2, [r6, #0]
  5030a6:	f027 0204 	bic.w	r2, r7, #4
  5030aa:	70b2      	strb	r2, [r6, #2]
  5030ac:	70f3      	strb	r3, [r6, #3]
  5030ae:	e7cb      	b.n	503048 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x244>
  5030b0:	78b2      	ldrb	r2, [r6, #2]
  5030b2:	f022 0238 	bic.w	r2, r2, #56	@ 0x38
  5030b6:	3208      	adds	r2, #8
  5030b8:	70b2      	strb	r2, [r6, #2]
  5030ba:	7800      	ldrb	r0, [r0, #0]
  5030bc:	2801      	cmp	r0, #1
  5030be:	d12b      	bne.n	503118 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x314>
  5030c0:	4a10      	ldr	r2, [pc, #64]	@ (503104 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x300>)
  5030c2:	78f0      	ldrb	r0, [r6, #3]
  5030c4:	4541      	cmp	r1, r8
  5030c6:	7813      	ldrb	r3, [r2, #0]
  5030c8:	7897      	ldrb	r7, [r2, #2]
  5030ca:	f360 0341 	bfi	r3, r0, #1, #1
  5030ce:	7830      	ldrb	r0, [r6, #0]
  5030d0:	f3c0 0040 	ubfx	r0, r0, #1, #1
  5030d4:	f360 0382 	bfi	r3, r0, #2, #1
  5030d8:	f360 1745 	bfi	r7, r0, #5, #1
  5030dc:	7097      	strb	r7, [r2, #2]
  5030de:	f360 13c7 	bfi	r3, r0, #7, #1
  5030e2:	7013      	strb	r3, [r2, #0]
  5030e4:	f8b2 0001 	ldrh.w	r0, [r2, #1]
  5030e8:	e00e      	b.n	503108 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x304>
  5030ea:	0000      	.short	0x0000
  5030ec:	00205d3e 	.word	0x00205d3e
  5030f0:	0001b0d7 	.word	0x0001b0d7
  5030f4:	0001b1c7 	.word	0x0001b1c7
  5030f8:	00201040 	.word	0x00201040
  5030fc:	00206a90 	.word	0x00206a90
  503100:	00207234 	.word	0x00207234
  503104:	00207220 	.word	0x00207220
  503108:	f420 60f8 	bic.w	r0, r0, #1984	@ 0x7c0
  50310c:	d101      	bne.n	503112 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x30e>
  50310e:	3040      	adds	r0, #64	@ 0x40
  503110:	e000      	b.n	503114 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x310>
  503112:	30c0      	adds	r0, #192	@ 0xc0
  503114:	f8a2 0001 	strh.w	r0, [r2, #1]
  503118:	483d      	ldr	r0, [pc, #244]	@ (503210 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x40c>)
  50311a:	7800      	ldrb	r0, [r0, #0]
  50311c:	bb78      	cbnz	r0, 50317e <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x37a>
  50311e:	78b0      	ldrb	r0, [r6, #2]
  503120:	f3c0 01c2 	ubfx	r1, r0, #3, #3
  503124:	9801      	ldr	r0, [sp, #4]
  503126:	4281      	cmp	r1, r0
  503128:	d029      	beq.n	50317e <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x37a>
  50312a:	2700      	movs	r7, #0
  50312c:	ebc7 00c7 	rsb	r0, r7, r7, lsl #3
  503130:	eb00 0140 	add.w	r1, r0, r0, lsl #1
  503134:	4837      	ldr	r0, [pc, #220]	@ (503214 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x410>)
  503136:	eb00 1601 	add.w	r6, r0, r1, lsl #4
  50313a:	f8b6 00d0 	ldrh.w	r0, [r6, #208]	@ 0xd0
  50313e:	04c0      	lsls	r0, r0, #19
  503140:	d51a      	bpl.n	503178 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x374>
  503142:	f8d6 00e4 	ldr.w	r0, [r6, #228]	@ 0xe4
  503146:	f3c0 2004 	ubfx	r0, r0, #8, #5
  50314a:	2807      	cmp	r0, #7
  50314c:	d314      	bcc.n	503178 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x374>
  50314e:	f77b f5b0 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  503152:	4680      	mov	r8, r0
  503154:	4630      	mov	r0, r6
  503156:	f758 f044 	bl	5b1e2 <A1df5e400>
  50315a:	482f      	ldr	r0, [pc, #188]	@ (503218 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x414>)
  50315c:	f8b0 1060 	ldrh.w	r1, [r0, #96]	@ 0x60
  503160:	f8b6 00d0 	ldrh.w	r0, [r6, #208]	@ 0xd0
  503164:	f361 000b 	bfi	r0, r1, #0, #12
  503168:	f8a6 00d0 	strh.w	r0, [r6, #208]	@ 0xd0
  50316c:	4630      	mov	r0, r6
  50316e:	f757 f66e 	bl	5ae4e <A2fca0000>
  503172:	4640      	mov	r0, r8
  503174:	f77b f5a1 	bl	7ecba <_tx_v7m_set_int>
  503178:	1c7f      	adds	r7, r7, #1
  50317a:	2f03      	cmp	r7, #3
  50317c:	d3d6      	bcc.n	50312c <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x328>
  50317e:	f8b5 00d0 	ldrh.w	r0, [r5, #208]	@ 0xd0
  503182:	9902      	ldr	r1, [sp, #8]
  503184:	f361 000b 	bfi	r0, r1, #0, #12
  503188:	4924      	ldr	r1, [pc, #144]	@ (50321c <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x418>)
  50318a:	f8a5 00d0 	strh.w	r0, [r5, #208]	@ 0xd0
  50318e:	f8d1 114c 	ldr.w	r1, [r1, #332]	@ 0x14c
  503192:	b119      	cbz	r1, 50319c <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x398>
  503194:	9804      	ldr	r0, [sp, #16]
  503196:	4788      	blx	r1
  503198:	b2c0      	uxtb	r0, r0
  50319a:	e722      	b.n	502fe2 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x1de>
  50319c:	0440      	lsls	r0, r0, #17
  50319e:	6820      	ldr	r0, [r4, #0]
  5031a0:	d428      	bmi.n	5031f4 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x3f0>
  5031a2:	1c40      	adds	r0, r0, #1
  5031a4:	d102      	bne.n	5031ac <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x3a8>
  5031a6:	f44f 50fa 	mov.w	r0, #8000	@ 0x1f40
  5031aa:	6020      	str	r0, [r4, #0]
  5031ac:	6860      	ldr	r0, [r4, #4]
  5031ae:	1c40      	adds	r0, r0, #1
  5031b0:	d102      	bne.n	5031b8 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x3b4>
  5031b2:	f44f 50fa 	mov.w	r0, #8000	@ 0x1f40
  5031b6:	6060      	str	r0, [r4, #4]
  5031b8:	f8d5 00e4 	ldr.w	r0, [r5, #228]	@ 0xe4
  5031bc:	f44f 51fa 	mov.w	r1, #8000	@ 0x1f40
  5031c0:	f420 0000 	bic.w	r0, r0, #8388608	@ 0x800000
  5031c4:	f040 4000 	orr.w	r0, r0, #2147483648	@ 0x80000000
  5031c8:	f8c5 00e4 	str.w	r0, [r5, #228]	@ 0xe4
  5031cc:	6820      	ldr	r0, [r4, #0]
  5031ce:	4288      	cmp	r0, r1
  5031d0:	d005      	beq.n	5031de <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x3da>
  5031d2:	6860      	ldr	r0, [r4, #4]
  5031d4:	4288      	cmp	r0, r1
  5031d6:	d002      	beq.n	5031de <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x3da>
  5031d8:	8ee0      	ldrh	r0, [r4, #54]	@ 0x36
  5031da:	0740      	lsls	r0, r0, #29
  5031dc:	d003      	beq.n	5031e6 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x3e2>
  5031de:	8ee0      	ldrh	r0, [r4, #54]	@ 0x36
  5031e0:	f8c5 00d8 	str.w	r0, [r5, #216]	@ 0xd8
  5031e4:	e012      	b.n	50320c <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x408>
  5031e6:	2100      	movs	r1, #0
  5031e8:	2412      	movs	r4, #18
  5031ea:	4608      	mov	r0, r1
  5031ec:	f752 f40e 	bl	55a0c <A17d7f600>
  5031f0:	4620      	mov	r0, r4
  5031f2:	e6f6      	b.n	502fe2 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x1de>
  5031f4:	f8c5 0104 	str.w	r0, [r5, #260]	@ 0x104
  5031f8:	6860      	ldr	r0, [r4, #4]
  5031fa:	f8c5 0108 	str.w	r0, [r5, #264]	@ 0x108
  5031fe:	f8a5 b10c 	strh.w	fp, [r5, #268]	@ 0x10c
  503202:	f885 9110 	strb.w	r9, [r5, #272]	@ 0x110
  503206:	8ee0      	ldrh	r0, [r4, #54]	@ 0x36
  503208:	f8a5 010e 	strh.w	r0, [r5, #270]	@ 0x10e
  50320c:	4650      	mov	r0, sl
  50320e:	e6e8      	b.n	502fe2 <_bthci_cmd_lc_AcceptEnhancedSynchronousConnection+0x1de>
  503210:	00205d42 	.word	0x00205d42
  503214:	0020d1c8 	.word	0x0020d1c8
  503218:	00201040 	.word	0x00201040
  50321c:	00207fa4 	.word	0x00207fa4

00503220 <lm_handleCmd_addin>:
  503220:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  503224:	4604      	mov	r4, r0
  503226:	4e16      	ldr	r6, [pc, #88]	@ (503280 <lm_handleCmd_addin+0x60>)
  503228:	4d16      	ldr	r5, [pc, #88]	@ (503284 <lm_handleCmd_addin+0x64>)
  50322a:	4f17      	ldr	r7, [pc, #92]	@ (503288 <lm_handleCmd_addin+0x68>)
  50322c:	e024      	b.n	503278 <lm_handleCmd_addin+0x58>
  50322e:	4817      	ldr	r0, [pc, #92]	@ (50328c <lm_handleCmd_addin+0x6c>)
  503230:	f752 f642 	bl	55eb8 <A8e091400>
  503234:	bb00      	cbnz	r0, 503278 <lm_handleCmd_addin+0x58>
  503236:	4913      	ldr	r1, [pc, #76]	@ (503284 <lm_handleCmd_addin+0x64>)
  503238:	4814      	ldr	r0, [pc, #80]	@ (50328c <lm_handleCmd_addin+0x6c>)
  50323a:	f752 f587 	bl	55d4c <A75aef400>
  50323e:	8828      	ldrh	r0, [r5, #0]
  503240:	eb06 0080 	add.w	r0, r6, r0, lsl #2
  503244:	6800      	ldr	r0, [r0, #0]
  503246:	b918      	cbnz	r0, 503250 <lm_handleCmd_addin+0x30>
  503248:	4911      	ldr	r1, [pc, #68]	@ (503290 <lm_handleCmd_addin+0x70>)
  50324a:	2010      	movs	r0, #16
  50324c:	f77c f025 	bl	7f29a <Aa57c5e00>
  503250:	8828      	ldrh	r0, [r5, #0]
  503252:	28ff      	cmp	r0, #255	@ 0xff
  503254:	d20c      	bcs.n	503270 <lm_handleCmd_addin+0x50>
  503256:	280b      	cmp	r0, #11
  503258:	d006      	beq.n	503268 <lm_handleCmd_addin+0x48>
  50325a:	f727 f325 	bl	2a8a8 <A99d5d800>
  50325e:	8828      	ldrh	r0, [r5, #0]
  503260:	eb06 0080 	add.w	r0, r6, r0, lsl #2
  503264:	6801      	ldr	r1, [r0, #0]
  503266:	e005      	b.n	503274 <lm_handleCmd_addin+0x54>
  503268:	4806      	ldr	r0, [pc, #24]	@ (503284 <lm_handleCmd_addin+0x64>)
  50326a:	f7fe fe53 	bl	501f14 <lculp_handleBcsulpReport_patch>
  50326e:	e003      	b.n	503278 <lm_handleCmd_addin+0x58>
  503270:	6839      	ldr	r1, [r7, #0]
  503272:	b109      	cbz	r1, 503278 <lm_handleCmd_addin+0x58>
  503274:	4803      	ldr	r0, [pc, #12]	@ (503284 <lm_handleCmd_addin+0x64>)
  503276:	4788      	blx	r1
  503278:	1e64      	subs	r4, r4, #1
  50327a:	d2d8      	bcs.n	50322e <lm_handleCmd_addin+0xe>
  50327c:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  503280:	000f69fc 	.word	0x000f69fc
  503284:	0020c8e4 	.word	0x0020c8e4
  503288:	002100bc 	.word	0x002100bc
  50328c:	0020c88c 	.word	0x0020c88c
  503290:	81000004 	.word	0x81000004

00503294 <rm_resetAddin>:
  503294:	490a      	ldr	r1, [pc, #40]	@ (5032c0 <rm_resetAddin+0x2c>)
  503296:	2007      	movs	r0, #7
  503298:	f881 014a 	strb.w	r0, [r1, #330]	@ 0x14a
  50329c:	4809      	ldr	r0, [pc, #36]	@ (5032c4 <rm_resetAddin+0x30>)
  50329e:	7802      	ldrb	r2, [r0, #0]
  5032a0:	2001      	movs	r0, #1
  5032a2:	4090      	lsls	r0, r2
  5032a4:	1e40      	subs	r0, r0, #1
  5032a6:	f64f 72c0 	movw	r2, #65472	@ 0xffc0
  5032aa:	4010      	ands	r0, r2
  5032ac:	f8a1 0064 	strh.w	r0, [r1, #100]	@ 0x64
  5032b0:	2000      	movs	r0, #0
  5032b2:	f881 00ff 	strb.w	r0, [r1, #255]	@ 0xff
  5032b6:	4904      	ldr	r1, [pc, #16]	@ (5032c8 <rm_resetAddin+0x34>)
  5032b8:	6008      	str	r0, [r1, #0]
  5032ba:	8088      	strh	r0, [r1, #4]
  5032bc:	4770      	bx	lr
  5032be:	0000      	.short	0x0000
  5032c0:	00201040 	.word	0x00201040
  5032c4:	00205c2d 	.word	0x00205c2d
  5032c8:	00201498 	.word	0x00201498

005032cc <bcs_taskGetSlotLimit_new>:
  5032cc:	e92d 4ff7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5032d0:	f8df 81f0 	ldr.w	r8, [pc, #496]	@ 5034c4 <bcs_taskGetSlotLimit_new+0x1f8>
  5032d4:	4604      	mov	r4, r0
  5032d6:	f8df a1f0 	ldr.w	sl, [pc, #496]	@ 5034c8 <bcs_taskGetSlotLimit_new+0x1fc>
  5032da:	f8d8 0000 	ldr.w	r0, [r8]
  5032de:	4693      	mov	fp, r2
  5032e0:	42a0      	cmp	r0, r4
  5032e2:	d125      	bne.n	503330 <bcs_taskGetSlotLimit_new+0x64>
  5032e4:	4f79      	ldr	r7, [pc, #484]	@ (5034cc <bcs_taskGetSlotLimit_new+0x200>)
  5032e6:	683e      	ldr	r6, [r7, #0]
  5032e8:	e020      	b.n	50332c <bcs_taskGetSlotLimit_new+0x60>
  5032ea:	1f35      	subs	r5, r6, #4
  5032ec:	42a5      	cmp	r5, r4
  5032ee:	d01c      	beq.n	50332a <bcs_taskGetSlotLimit_new+0x5e>
  5032f0:	4628      	mov	r0, r5
  5032f2:	f776 f5d4 	bl	79e9e <Aade77a00>
  5032f6:	b918      	cbnz	r0, 503300 <bcs_taskGetSlotLimit_new+0x34>
  5032f8:	4628      	mov	r0, r5
  5032fa:	f776 f5c9 	bl	79e90 <A081dce00>
  5032fe:	b1a0      	cbz	r0, 50332a <bcs_taskGetSlotLimit_new+0x5e>
  503300:	f1bb 0f01 	cmp.w	fp, #1
  503304:	d103      	bne.n	50330e <bcs_taskGetSlotLimit_new+0x42>
  503306:	7ca8      	ldrb	r0, [r5, #18]
  503308:	7ca1      	ldrb	r1, [r4, #18]
  50330a:	4288      	cmp	r0, r1
  50330c:	d207      	bcs.n	50331e <bcs_taskGetSlotLimit_new+0x52>
  50330e:	7ca8      	ldrb	r0, [r5, #18]
  503310:	7ca1      	ldrb	r1, [r4, #18]
  503312:	4288      	cmp	r0, r1
  503314:	d909      	bls.n	50332a <bcs_taskGetSlotLimit_new+0x5e>
  503316:	f89a 1000 	ldrb.w	r1, [sl]
  50331a:	4288      	cmp	r0, r1
  50331c:	d305      	bcc.n	50332a <bcs_taskGetSlotLimit_new+0x5e>
  50331e:	9801      	ldr	r0, [sp, #4]
  503320:	b100      	cbz	r0, 503324 <bcs_taskGetSlotLimit_new+0x58>
  503322:	6005      	str	r5, [r0, #0]
  503324:	2001      	movs	r0, #1
  503326:	e8bd 8ffe 	ldmia.w	sp!, {r1, r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50332a:	6836      	ldr	r6, [r6, #0]
  50332c:	42be      	cmp	r6, r7
  50332e:	d1dc      	bne.n	5032ea <bcs_taskGetSlotLimit_new+0x1e>
  503330:	2600      	movs	r6, #0
  503332:	f8d8 0000 	ldr.w	r0, [r8]
  503336:	f04f 35ff 	mov.w	r5, #4294967295
  50333a:	46b1      	mov	r9, r6
  50333c:	4647      	mov	r7, r8
  50333e:	b1f8      	cbz	r0, 503380 <bcs_taskGetSlotLimit_new+0xb4>
  503340:	7cc1      	ldrb	r1, [r0, #19]
  503342:	2903      	cmp	r1, #3
  503344:	d11c      	bne.n	503380 <bcs_taskGetSlotLimit_new+0xb4>
  503346:	f776 f5a1 	bl	79e8c <A313bb400>
  50334a:	2803      	cmp	r0, #3
  50334c:	d008      	beq.n	503360 <bcs_taskGetSlotLimit_new+0x94>
  50334e:	6838      	ldr	r0, [r7, #0]
  503350:	7ca1      	ldrb	r1, [r4, #18]
  503352:	7c80      	ldrb	r0, [r0, #18]
  503354:	4288      	cmp	r0, r1
  503356:	d313      	bcc.n	503380 <bcs_taskGetSlotLimit_new+0xb4>
  503358:	f89a 1000 	ldrb.w	r1, [sl]
  50335c:	4288      	cmp	r0, r1
  50335e:	d30f      	bcc.n	503380 <bcs_taskGetSlotLimit_new+0xb4>
  503360:	683f      	ldr	r7, [r7, #0]
  503362:	4638      	mov	r0, r7
  503364:	f775 f26c 	bl	78840 <A02b05a00>
  503368:	42a8      	cmp	r0, r5
  50336a:	d305      	bcc.n	503378 <bcs_taskGetSlotLimit_new+0xac>
  50336c:	42a8      	cmp	r0, r5
  50336e:	d107      	bne.n	503380 <bcs_taskGetSlotLimit_new+0xb4>
  503370:	7cb9      	ldrb	r1, [r7, #18]
  503372:	7cb2      	ldrb	r2, [r6, #18]
  503374:	4291      	cmp	r1, r2
  503376:	d903      	bls.n	503380 <bcs_taskGetSlotLimit_new+0xb4>
  503378:	4605      	mov	r5, r0
  50337a:	463e      	mov	r6, r7
  50337c:	f04f 0901 	mov.w	r9, #1
  503380:	4853      	ldr	r0, [pc, #332]	@ (5034d0 <bcs_taskGetSlotLimit_new+0x204>)
  503382:	f8d0 8000 	ldr.w	r8, [r0]
  503386:	e02c      	b.n	5033e2 <bcs_taskGetSlotLimit_new+0x116>
  503388:	f898 000f 	ldrb.w	r0, [r8, #15]
  50338c:	f1a8 0704 	sub.w	r7, r8, #4
  503390:	2803      	cmp	r0, #3
  503392:	d124      	bne.n	5033de <bcs_taskGetSlotLimit_new+0x112>
  503394:	7d38      	ldrb	r0, [r7, #20]
  503396:	280d      	cmp	r0, #13
  503398:	d121      	bne.n	5033de <bcs_taskGetSlotLimit_new+0x112>
  50339a:	4638      	mov	r0, r7
  50339c:	f776 f576 	bl	79e8c <A313bb400>
  5033a0:	2803      	cmp	r0, #3
  5033a2:	d00e      	beq.n	5033c2 <bcs_taskGetSlotLimit_new+0xf6>
  5033a4:	f1bb 0f01 	cmp.w	fp, #1
  5033a8:	d103      	bne.n	5033b2 <bcs_taskGetSlotLimit_new+0xe6>
  5033aa:	7cb8      	ldrb	r0, [r7, #18]
  5033ac:	7ca1      	ldrb	r1, [r4, #18]
  5033ae:	4288      	cmp	r0, r1
  5033b0:	d207      	bcs.n	5033c2 <bcs_taskGetSlotLimit_new+0xf6>
  5033b2:	7cb8      	ldrb	r0, [r7, #18]
  5033b4:	7ca1      	ldrb	r1, [r4, #18]
  5033b6:	4288      	cmp	r0, r1
  5033b8:	d911      	bls.n	5033de <bcs_taskGetSlotLimit_new+0x112>
  5033ba:	f89a 1000 	ldrb.w	r1, [sl]
  5033be:	4288      	cmp	r0, r1
  5033c0:	d30d      	bcc.n	5033de <bcs_taskGetSlotLimit_new+0x112>
  5033c2:	4638      	mov	r0, r7
  5033c4:	f775 f23c 	bl	78840 <A02b05a00>
  5033c8:	42a8      	cmp	r0, r5
  5033ca:	d304      	bcc.n	5033d6 <bcs_taskGetSlotLimit_new+0x10a>
  5033cc:	d107      	bne.n	5033de <bcs_taskGetSlotLimit_new+0x112>
  5033ce:	7cb9      	ldrb	r1, [r7, #18]
  5033d0:	7cb2      	ldrb	r2, [r6, #18]
  5033d2:	4291      	cmp	r1, r2
  5033d4:	d903      	bls.n	5033de <bcs_taskGetSlotLimit_new+0x112>
  5033d6:	4605      	mov	r5, r0
  5033d8:	463e      	mov	r6, r7
  5033da:	f04f 0901 	mov.w	r9, #1
  5033de:	f8d8 8000 	ldr.w	r8, [r8]
  5033e2:	493b      	ldr	r1, [pc, #236]	@ (5034d0 <bcs_taskGetSlotLimit_new+0x204>)
  5033e4:	4588      	cmp	r8, r1
  5033e6:	d1cf      	bne.n	503388 <bcs_taskGetSlotLimit_new+0xbc>
  5033e8:	483a      	ldr	r0, [pc, #232]	@ (5034d4 <bcs_taskGetSlotLimit_new+0x208>)
  5033ea:	6807      	ldr	r7, [r0, #0]
  5033ec:	e018      	b.n	503420 <bcs_taskGetSlotLimit_new+0x154>
  5033ee:	7bb9      	ldrb	r1, [r7, #14]
  5033f0:	7ca2      	ldrb	r2, [r4, #18]
  5033f2:	1f38      	subs	r0, r7, #4
  5033f4:	4291      	cmp	r1, r2
  5033f6:	d912      	bls.n	50341e <bcs_taskGetSlotLimit_new+0x152>
  5033f8:	4a33      	ldr	r2, [pc, #204]	@ (5034c8 <bcs_taskGetSlotLimit_new+0x1fc>)
  5033fa:	7812      	ldrb	r2, [r2, #0]
  5033fc:	4291      	cmp	r1, r2
  5033fe:	d30e      	bcc.n	50341e <bcs_taskGetSlotLimit_new+0x152>
  503400:	4680      	mov	r8, r0
  503402:	f773 f5e7 	bl	76fd4 <Ae3f79000>
  503406:	42a8      	cmp	r0, r5
  503408:	d305      	bcc.n	503416 <bcs_taskGetSlotLimit_new+0x14a>
  50340a:	d108      	bne.n	50341e <bcs_taskGetSlotLimit_new+0x152>
  50340c:	f898 1012 	ldrb.w	r1, [r8, #18]
  503410:	7cb2      	ldrb	r2, [r6, #18]
  503412:	4291      	cmp	r1, r2
  503414:	d903      	bls.n	50341e <bcs_taskGetSlotLimit_new+0x152>
  503416:	4605      	mov	r5, r0
  503418:	4646      	mov	r6, r8
  50341a:	f04f 0900 	mov.w	r9, #0
  50341e:	683f      	ldr	r7, [r7, #0]
  503420:	482c      	ldr	r0, [pc, #176]	@ (5034d4 <bcs_taskGetSlotLimit_new+0x208>)
  503422:	4287      	cmp	r7, r0
  503424:	d1e3      	bne.n	5033ee <bcs_taskGetSlotLimit_new+0x122>
  503426:	482c      	ldr	r0, [pc, #176]	@ (5034d8 <bcs_taskGetSlotLimit_new+0x20c>)
  503428:	f04f 0800 	mov.w	r8, #0
  50342c:	6807      	ldr	r7, [r0, #0]
  50342e:	e024      	b.n	50347a <bcs_taskGetSlotLimit_new+0x1ae>
  503430:	1f38      	subs	r0, r7, #4
  503432:	f108 0801 	add.w	r8, r8, #1
  503436:	f1bb 0f01 	cmp.w	fp, #1
  50343a:	d103      	bne.n	503444 <bcs_taskGetSlotLimit_new+0x178>
  50343c:	7c81      	ldrb	r1, [r0, #18]
  50343e:	7ca2      	ldrb	r2, [r4, #18]
  503440:	4291      	cmp	r1, r2
  503442:	d207      	bcs.n	503454 <bcs_taskGetSlotLimit_new+0x188>
  503444:	7c81      	ldrb	r1, [r0, #18]
  503446:	7ca2      	ldrb	r2, [r4, #18]
  503448:	4291      	cmp	r1, r2
  50344a:	d912      	bls.n	503472 <bcs_taskGetSlotLimit_new+0x1a6>
  50344c:	4a1e      	ldr	r2, [pc, #120]	@ (5034c8 <bcs_taskGetSlotLimit_new+0x1fc>)
  50344e:	7812      	ldrb	r2, [r2, #0]
  503450:	4291      	cmp	r1, r2
  503452:	d30e      	bcc.n	503472 <bcs_taskGetSlotLimit_new+0x1a6>
  503454:	4682      	mov	sl, r0
  503456:	f773 f5bd 	bl	76fd4 <Ae3f79000>
  50345a:	42a8      	cmp	r0, r5
  50345c:	d305      	bcc.n	50346a <bcs_taskGetSlotLimit_new+0x19e>
  50345e:	d108      	bne.n	503472 <bcs_taskGetSlotLimit_new+0x1a6>
  503460:	f89a 1012 	ldrb.w	r1, [sl, #18]
  503464:	7cb2      	ldrb	r2, [r6, #18]
  503466:	4291      	cmp	r1, r2
  503468:	d903      	bls.n	503472 <bcs_taskGetSlotLimit_new+0x1a6>
  50346a:	4605      	mov	r5, r0
  50346c:	4656      	mov	r6, sl
  50346e:	f04f 0900 	mov.w	r9, #0
  503472:	f1b8 0f03 	cmp.w	r8, #3
  503476:	d203      	bcs.n	503480 <bcs_taskGetSlotLimit_new+0x1b4>
  503478:	683f      	ldr	r7, [r7, #0]
  50347a:	4817      	ldr	r0, [pc, #92]	@ (5034d8 <bcs_taskGetSlotLimit_new+0x20c>)
  50347c:	4287      	cmp	r7, r0
  50347e:	d1d7      	bne.n	503430 <bcs_taskGetSlotLimit_new+0x164>
  503480:	1c68      	adds	r0, r5, #1
  503482:	d003      	beq.n	50348c <bcs_taskGetSlotLimit_new+0x1c0>
  503484:	2d18      	cmp	r5, #24
  503486:	d305      	bcc.n	503494 <bcs_taskGetSlotLimit_new+0x1c8>
  503488:	1e68      	subs	r0, r5, #1
  50348a:	e00d      	b.n	5034a8 <bcs_taskGetSlotLimit_new+0x1dc>
  50348c:	f64f 70ff 	movw	r0, #65535	@ 0xffff
  503490:	2600      	movs	r6, #0
  503492:	e009      	b.n	5034a8 <bcs_taskGetSlotLimit_new+0x1dc>
  503494:	f1b9 0f00 	cmp.w	r9, #0
  503498:	4631      	mov	r1, r6
  50349a:	4620      	mov	r0, r4
  50349c:	d002      	beq.n	5034a4 <bcs_taskGetSlotLimit_new+0x1d8>
  50349e:	f775 f291 	bl	789c4 <A1e1b6f00>
  5034a2:	e001      	b.n	5034a8 <bcs_taskGetSlotLimit_new+0x1dc>
  5034a4:	f775 f1db 	bl	7885e <A6d83dc80>
  5034a8:	89a1      	ldrh	r1, [r4, #12]
  5034aa:	b121      	cbz	r1, 5034b6 <bcs_taskGetSlotLimit_new+0x1ea>
  5034ac:	4281      	cmp	r1, r0
  5034ae:	d201      	bcs.n	5034b4 <bcs_taskGetSlotLimit_new+0x1e8>
  5034b0:	1a40      	subs	r0, r0, r1
  5034b2:	e000      	b.n	5034b6 <bcs_taskGetSlotLimit_new+0x1ea>
  5034b4:	2000      	movs	r0, #0
  5034b6:	9901      	ldr	r1, [sp, #4]
  5034b8:	2900      	cmp	r1, #0
  5034ba:	f43f af34 	beq.w	503326 <bcs_taskGetSlotLimit_new+0x5a>
  5034be:	600e      	str	r6, [r1, #0]
  5034c0:	e731      	b.n	503326 <bcs_taskGetSlotLimit_new+0x5a>
  5034c2:	0000      	.short	0x0000
  5034c4:	00200e10 	.word	0x00200e10
  5034c8:	00200dd0 	.word	0x00200dd0
  5034cc:	00200e00 	.word	0x00200e00
  5034d0:	00200e08 	.word	0x00200e08
  5034d4:	00200df8 	.word	0x00200df8
  5034d8:	00200df0 	.word	0x00200df0

005034dc <__initTaskSetupInitAdrAndPeerAdr>:
  5034dc:	e92d 5ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  5034e0:	6f06      	ldr	r6, [r0, #112]	@ 0x70
  5034e2:	4682      	mov	sl, r0
  5034e4:	f106 085c 	add.w	r8, r6, #92	@ 0x5c
  5034e8:	f896 4063 	ldrb.w	r4, [r6, #99]	@ 0x63
  5034ec:	f896 9062 	ldrb.w	r9, [r6, #98]	@ 0x62
  5034f0:	4621      	mov	r1, r4
  5034f2:	2000      	movs	r0, #0
  5034f4:	f779 f254 	bl	7c9a0 <Aa2b6bc00>
  5034f8:	4607      	mov	r7, r0
  5034fa:	4838      	ldr	r0, [pc, #224]	@ (5035dc <__initTaskSetupInitAdrAndPeerAdr+0x100>)
  5034fc:	6800      	ldr	r0, [r0, #0]
  5034fe:	f010 0b01 	ands.w	fp, r0, #1
  503502:	d006      	beq.n	503512 <__initTaskSetupInitAdrAndPeerAdr+0x36>
  503504:	4836      	ldr	r0, [pc, #216]	@ (5035e0 <__initTaskSetupInitAdrAndPeerAdr+0x104>)
  503506:	6802      	ldr	r2, [r0, #0]
  503508:	f8da 1040 	ldr.w	r1, [sl, #64]	@ 0x40
  50350c:	ea42 4101 	orr.w	r1, r2, r1, lsl #16
  503510:	6001      	str	r1, [r0, #0]
  503512:	f8d6 517c 	ldr.w	r5, [r6, #380]	@ 0x17c
  503516:	b38d      	cbz	r5, 50357c <__initTaskSetupInitAdrAndPeerAdr+0xa0>
  503518:	f895 002e 	ldrb.w	r0, [r5, #46]	@ 0x2e
  50351c:	2802      	cmp	r0, #2
  50351e:	d106      	bne.n	50352e <__initTaskSetupInitAdrAndPeerAdr+0x52>
  503520:	f7b0 f110 	bl	b3744 <A77f5ac00>
  503524:	b118      	cbz	r0, 50352e <__initTaskSetupInitAdrAndPeerAdr+0x52>
  503526:	f105 0828 	add.w	r8, r5, #40	@ 0x28
  50352a:	2001      	movs	r0, #1
  50352c:	e001      	b.n	503532 <__initTaskSetupInitAdrAndPeerAdr+0x56>
  50352e:	f009 0001 	and.w	r0, r9, #1
  503532:	4681      	mov	r9, r0
  503534:	2c02      	cmp	r4, #2
  503536:	d008      	beq.n	50354a <__initTaskSetupInitAdrAndPeerAdr+0x6e>
  503538:	2c03      	cmp	r4, #3
  50353a:	d006      	beq.n	50354a <__initTaskSetupInitAdrAndPeerAdr+0x6e>
  50353c:	6bf0      	ldr	r0, [r6, #60]	@ 0x3c
  50353e:	0140      	lsls	r0, r0, #5
  503540:	d50f      	bpl.n	503562 <__initTaskSetupInitAdrAndPeerAdr+0x86>
  503542:	f895 002f 	ldrb.w	r0, [r5, #47]	@ 0x2f
  503546:	b948      	cbnz	r0, 50355c <__initTaskSetupInitAdrAndPeerAdr+0x80>
  503548:	e00b      	b.n	503562 <__initTaskSetupInitAdrAndPeerAdr+0x86>
  50354a:	f895 002f 	ldrb.w	r0, [r5, #47]	@ 0x2f
  50354e:	b110      	cbz	r0, 503556 <__initTaskSetupInitAdrAndPeerAdr+0x7a>
  503550:	6bf0      	ldr	r0, [r6, #60]	@ 0x3c
  503552:	0140      	lsls	r0, r0, #5
  503554:	d502      	bpl.n	50355c <__initTaskSetupInitAdrAndPeerAdr+0x80>
  503556:	f004 0401 	and.w	r4, r4, #1
  50355a:	e002      	b.n	503562 <__initTaskSetupInitAdrAndPeerAdr+0x86>
  50355c:	f105 0730 	add.w	r7, r5, #48	@ 0x30
  503560:	2401      	movs	r4, #1
  503562:	491f      	ldr	r1, [pc, #124]	@ (5035e0 <__initTaskSetupInitAdrAndPeerAdr+0x104>)
  503564:	6838      	ldr	r0, [r7, #0]
  503566:	3148      	adds	r1, #72	@ 0x48
  503568:	6008      	str	r0, [r1, #0]
  50356a:	1d09      	adds	r1, r1, #4
  50356c:	88b8      	ldrh	r0, [r7, #4]
  50356e:	6008      	str	r0, [r1, #0]
  503570:	f8da 0040 	ldr.w	r0, [sl, #64]	@ 0x40
  503574:	b134      	cbz	r4, 503584 <__initTaskSetupInitAdrAndPeerAdr+0xa8>
  503576:	f040 0440 	orr.w	r4, r0, #64	@ 0x40
  50357a:	e005      	b.n	503588 <__initTaskSetupInitAdrAndPeerAdr+0xac>
  50357c:	e7ff      	b.n	50357e <__initTaskSetupInitAdrAndPeerAdr+0xa2>
  50357e:	f009 0901 	and.w	r9, r9, #1
  503582:	e7e8      	b.n	503556 <__initTaskSetupInitAdrAndPeerAdr+0x7a>
  503584:	f020 0440 	bic.w	r4, r0, #64	@ 0x40
  503588:	f7b8 f0df 	bl	bb74a <Af0f5e400>
  50358c:	0780      	lsls	r0, r0, #30
  50358e:	d40e      	bmi.n	5035ae <__initTaskSetupInitAdrAndPeerAdr+0xd2>
  503590:	4813      	ldr	r0, [pc, #76]	@ (5035e0 <__initTaskSetupInitAdrAndPeerAdr+0x104>)
  503592:	f8d8 1000 	ldr.w	r1, [r8]
  503596:	300c      	adds	r0, #12
  503598:	6001      	str	r1, [r0, #0]
  50359a:	4911      	ldr	r1, [pc, #68]	@ (5035e0 <__initTaskSetupInitAdrAndPeerAdr+0x104>)
  50359c:	f8b8 0004 	ldrh.w	r0, [r8, #4]
  5035a0:	3110      	adds	r1, #16
  5035a2:	6008      	str	r0, [r1, #0]
  5035a4:	f1b9 0f01 	cmp.w	r9, #1
  5035a8:	d014      	beq.n	5035d4 <__initTaskSetupInitAdrAndPeerAdr+0xf8>
  5035aa:	f024 0480 	bic.w	r4, r4, #128	@ 0x80
  5035ae:	f1bb 0f00 	cmp.w	fp, #0
  5035b2:	d00b      	beq.n	5035cc <__initTaskSetupInitAdrAndPeerAdr+0xf0>
  5035b4:	480a      	ldr	r0, [pc, #40]	@ (5035e0 <__initTaskSetupInitAdrAndPeerAdr+0x104>)
  5035b6:	301c      	adds	r0, #28
  5035b8:	6801      	ldr	r1, [r0, #0]
  5035ba:	b2e2      	uxtb	r2, r4
  5035bc:	ea41 2102 	orr.w	r1, r1, r2, lsl #8
  5035c0:	6001      	str	r1, [r0, #0]
  5035c2:	4907      	ldr	r1, [pc, #28]	@ (5035e0 <__initTaskSetupInitAdrAndPeerAdr+0x104>)
  5035c4:	4620      	mov	r0, r4
  5035c6:	680c      	ldr	r4, [r1, #0]
  5035c8:	f360 441f 	bfi	r4, r0, #16, #16
  5035cc:	4804      	ldr	r0, [pc, #16]	@ (5035e0 <__initTaskSetupInitAdrAndPeerAdr+0x104>)
  5035ce:	6004      	str	r4, [r0, #0]
  5035d0:	e8bd 9ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
  5035d4:	f044 0480 	orr.w	r4, r4, #128	@ 0x80
  5035d8:	e7e9      	b.n	5035ae <__initTaskSetupInitAdrAndPeerAdr+0xd2>
  5035da:	0000      	.short	0x0000
  5035dc:	00318340 	.word	0x00318340
  5035e0:	00318b68 	.word	0x00318b68

005035e4 <_lculp_advStart>:
  5035e4:	b570      	push	{r4, r5, r6, lr}
  5035e6:	4c0e      	ldr	r4, [pc, #56]	@ (503620 <_lculp_advStart+0x3c>)
  5035e8:	6820      	ldr	r0, [r4, #0]
  5035ea:	f7a9 f14c 	bl	ac886 <Aacf84c00>
  5035ee:	2500      	movs	r5, #0
  5035f0:	2802      	cmp	r0, #2
  5035f2:	d00c      	beq.n	50360e <_lculp_advStart+0x2a>
  5035f4:	6820      	ldr	r0, [r4, #0]
  5035f6:	f7a9 f146 	bl	ac886 <Aacf84c00>
  5035fa:	2803      	cmp	r0, #3
  5035fc:	d007      	beq.n	50360e <_lculp_advStart+0x2a>
  5035fe:	6820      	ldr	r0, [r4, #0]
  503600:	6145      	str	r5, [r0, #20]
  503602:	f729 f3e6 	bl	2cdd2 <A81baf800>
  503606:	6820      	ldr	r0, [r4, #0]
  503608:	f880 5021 	strb.w	r5, [r0, #33]	@ 0x21
  50360c:	bd70      	pop	{r4, r5, r6, pc}
  50360e:	6821      	ldr	r1, [r4, #0]
  503610:	7b88      	ldrb	r0, [r1, #14]
  503612:	3108      	adds	r1, #8
  503614:	f7b0 f198 	bl	b3948 <Aa2b2ec40>
  503618:	6821      	ldr	r1, [r4, #0]
  50361a:	6148      	str	r0, [r1, #20]
  50361c:	e7f1      	b.n	503602 <_lculp_advStart+0x1e>
  50361e:	0000      	.short	0x0000
  503620:	00202928 	.word	0x00202928

00503624 <lmulp_dple_stMach_crank_patch>:
  503624:	e92d 5ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  503628:	4689      	mov	r9, r1
  50362a:	49d2      	ldr	r1, [pc, #840]	@ (503974 <lmulp_dple_stMach_procEngaged_patch+0x17c>)
  50362c:	4cd5      	ldr	r4, [pc, #852]	@ (503984 <lmulp_dple_stMach_procEngaged_patch+0x18c>)
  50362e:	461d      	mov	r5, r3
  503630:	780f      	ldrb	r7, [r1, #0]
  503632:	49d2      	ldr	r1, [pc, #840]	@ (50397c <lmulp_dple_stMach_procEngaged_patch+0x184>)
  503634:	f8b4 c000 	ldrh.w	ip, [r4]
  503638:	4cd3      	ldr	r4, [pc, #844]	@ (503988 <lmulp_dple_stMach_procEngaged_patch+0x190>)
  50363a:	880b      	ldrh	r3, [r1, #0]
  50363c:	49d0      	ldr	r1, [pc, #832]	@ (503980 <lmulp_dple_stMach_procEngaged_patch+0x188>)
  50363e:	8826      	ldrh	r6, [r4, #0]
  503640:	f8df a334 	ldr.w	sl, [pc, #820]	@ 503978 <lmulp_dple_stMach_procEngaged_patch+0x180>
  503644:	880c      	ldrh	r4, [r1, #0]
  503646:	f04f 0801 	mov.w	r8, #1
  50364a:	280d      	cmp	r0, #13
  50364c:	d025      	beq.n	50369a <lmulp_dple_stMach_crank_patch+0x76>
  50364e:	dc06      	bgt.n	50365e <lmulp_dple_stMach_crank_patch+0x3a>
  503650:	2802      	cmp	r0, #2
  503652:	d02e      	beq.n	5036b2 <lmulp_dple_stMach_crank_patch+0x8e>
  503654:	2803      	cmp	r0, #3
  503656:	d040      	beq.n	5036da <lmulp_dple_stMach_crank_patch+0xb6>
  503658:	2806      	cmp	r0, #6
  50365a:	d104      	bne.n	503666 <lmulp_dple_stMach_crank_patch+0x42>
  50365c:	e01a      	b.n	503694 <lmulp_dple_stMach_crank_patch+0x70>
  50365e:	2810      	cmp	r0, #16
  503660:	d03b      	beq.n	5036da <lmulp_dple_stMach_crank_patch+0xb6>
  503662:	2811      	cmp	r0, #17
  503664:	d025      	beq.n	5036b2 <lmulp_dple_stMach_crank_patch+0x8e>
  503666:	f1b9 0f00 	cmp.w	r9, #0
  50366a:	d074      	beq.n	503756 <lmulp_dple_stMach_crank_patch+0x132>
  50366c:	06b9      	lsls	r1, r7, #26
  50366e:	d573      	bpl.n	503758 <lmulp_dple_stMach_crank_patch+0x134>
  503670:	f899 1150 	ldrb.w	r1, [r9, #336]	@ 0x150
  503674:	f509 7aa8 	add.w	sl, r9, #336	@ 0x150
  503678:	f04f 0b0c 	mov.w	fp, #12
  50367c:	2906      	cmp	r1, #6
  50367e:	d260      	bcs.n	503742 <lmulp_dple_stMach_crank_patch+0x11e>
  503680:	f8df 8308 	ldr.w	r8, [pc, #776]	@ 50398c <lmulp_dple_stMach_procEngaged_patch+0x194>
  503684:	f858 7021 	ldr.w	r7, [r8, r1, lsl #2]
  503688:	b3f7      	cbz	r7, 503708 <lmulp_dple_stMach_crank_patch+0xe4>
  50368a:	2801      	cmp	r0, #1
  50368c:	d057      	beq.n	50373e <lmulp_dple_stMach_crank_patch+0x11a>
  50368e:	280f      	cmp	r0, #15
  503690:	d055      	beq.n	50373e <lmulp_dple_stMach_crank_patch+0x11a>
  503692:	e059      	b.n	503748 <lmulp_dple_stMach_crank_patch+0x124>
  503694:	f7a3 f3b2 	bl	a6dfc <A2db08800>
  503698:	e09c      	b.n	5037d4 <lmulp_dple_stMach_crank_patch+0x1b0>
  50369a:	06b8      	lsls	r0, r7, #26
  50369c:	d54c      	bpl.n	503738 <lmulp_dple_stMach_crank_patch+0x114>
  50369e:	48bc      	ldr	r0, [pc, #752]	@ (503990 <lmulp_dple_stMach_procEngaged_patch+0x198>)
  5036a0:	80d4      	strh	r4, [r2, #6]
  5036a2:	8116      	strh	r6, [r2, #8]
  5036a4:	8880      	ldrh	r0, [r0, #4]
  5036a6:	42a0      	cmp	r0, r4
  5036a8:	d200      	bcs.n	5036ac <lmulp_dple_stMach_crank_patch+0x88>
  5036aa:	4604      	mov	r4, r0
  5036ac:	8154      	strh	r4, [r2, #10]
  5036ae:	8196      	strh	r6, [r2, #12]
  5036b0:	e090      	b.n	5037d4 <lmulp_dple_stMach_crank_patch+0x1b0>
  5036b2:	06b9      	lsls	r1, r7, #26
  5036b4:	d540      	bpl.n	503738 <lmulp_dple_stMach_crank_patch+0x114>
  5036b6:	2811      	cmp	r0, #17
  5036b8:	d00d      	beq.n	5036d6 <lmulp_dple_stMach_crank_patch+0xb2>
  5036ba:	2000      	movs	r0, #0
  5036bc:	f8ba 302c 	ldrh.w	r3, [sl, #44]	@ 0x2c
  5036c0:	8013      	strh	r3, [r2, #0]
  5036c2:	f8ba 302e 	ldrh.w	r3, [sl, #46]	@ 0x2e
  5036c6:	4651      	mov	r1, sl
  5036c8:	8053      	strh	r3, [r2, #2]
  5036ca:	b3a0      	cbz	r0, 503736 <lmulp_dple_stMach_crank_patch+0x112>
  5036cc:	8e08      	ldrh	r0, [r1, #48]	@ 0x30
  5036ce:	8090      	strh	r0, [r2, #4]
  5036d0:	8e48      	ldrh	r0, [r1, #50]	@ 0x32
  5036d2:	80d0      	strh	r0, [r2, #6]
  5036d4:	e07e      	b.n	5037d4 <lmulp_dple_stMach_crank_patch+0x1b0>
  5036d6:	2001      	movs	r0, #1
  5036d8:	e7f0      	b.n	5036bc <lmulp_dple_stMach_crank_patch+0x98>
  5036da:	06b9      	lsls	r1, r7, #26
  5036dc:	d52c      	bpl.n	503738 <lmulp_dple_stMach_crank_patch+0x114>
  5036de:	2810      	cmp	r0, #16
  5036e0:	d01b      	beq.n	50371a <lmulp_dple_stMach_crank_patch+0xf6>
  5036e2:	2700      	movs	r7, #0
  5036e4:	8816      	ldrh	r6, [r2, #0]
  5036e6:	429e      	cmp	r6, r3
  5036e8:	d315      	bcc.n	503716 <lmulp_dple_stMach_crank_patch+0xf2>
  5036ea:	42a6      	cmp	r6, r4
  5036ec:	d813      	bhi.n	503716 <lmulp_dple_stMach_crank_patch+0xf2>
  5036ee:	8851      	ldrh	r1, [r2, #2]
  5036f0:	4561      	cmp	r1, ip
  5036f2:	d310      	bcc.n	503716 <lmulp_dple_stMach_crank_patch+0xf2>
  5036f4:	48a7      	ldr	r0, [pc, #668]	@ (503994 <lmulp_dple_stMach_procEngaged_patch+0x19c>)
  5036f6:	8800      	ldrh	r0, [r0, #0]
  5036f8:	4281      	cmp	r1, r0
  5036fa:	d80c      	bhi.n	503716 <lmulp_dple_stMach_crank_patch+0xf2>
  5036fc:	b17f      	cbz	r7, 50371e <lmulp_dple_stMach_crank_patch+0xfa>
  5036fe:	8891      	ldrh	r1, [r2, #4]
  503700:	4299      	cmp	r1, r3
  503702:	d308      	bcc.n	503716 <lmulp_dple_stMach_crank_patch+0xf2>
  503704:	42a1      	cmp	r1, r4
  503706:	e000      	b.n	50370a <lmulp_dple_stMach_crank_patch+0xe6>
  503708:	e01b      	b.n	503742 <lmulp_dple_stMach_crank_patch+0x11e>
  50370a:	d804      	bhi.n	503716 <lmulp_dple_stMach_crank_patch+0xf2>
  50370c:	88d1      	ldrh	r1, [r2, #6]
  50370e:	4561      	cmp	r1, ip
  503710:	d301      	bcc.n	503716 <lmulp_dple_stMach_crank_patch+0xf2>
  503712:	4281      	cmp	r1, r0
  503714:	d903      	bls.n	50371e <lmulp_dple_stMach_crank_patch+0xfa>
  503716:	2012      	movs	r0, #18
  503718:	e05b      	b.n	5037d2 <lmulp_dple_stMach_crank_patch+0x1ae>
  50371a:	2701      	movs	r7, #1
  50371c:	e7e2      	b.n	5036e4 <lmulp_dple_stMach_crank_patch+0xc0>
  50371e:	f8aa 602c 	strh.w	r6, [sl, #44]	@ 0x2c
  503722:	8851      	ldrh	r1, [r2, #2]
  503724:	4650      	mov	r0, sl
  503726:	f8aa 102e 	strh.w	r1, [sl, #46]	@ 0x2e
  50372a:	b127      	cbz	r7, 503736 <lmulp_dple_stMach_crank_patch+0x112>
  50372c:	8891      	ldrh	r1, [r2, #4]
  50372e:	8601      	strh	r1, [r0, #48]	@ 0x30
  503730:	88d1      	ldrh	r1, [r2, #6]
  503732:	f8aa 1032 	strh.w	r1, [sl, #50]	@ 0x32
  503736:	e04d      	b.n	5037d4 <lmulp_dple_stMach_crank_patch+0x1b0>
  503738:	f8c5 8000 	str.w	r8, [r5]
  50373c:	e04a      	b.n	5037d4 <lmulp_dple_stMach_crank_patch+0x1b0>
  50373e:	2901      	cmp	r1, #1
  503740:	d002      	beq.n	503748 <lmulp_dple_stMach_crank_patch+0x124>
  503742:	f8c5 b000 	str.w	fp, [r5]
  503746:	e045      	b.n	5037d4 <lmulp_dple_stMach_crank_patch+0x1b0>
  503748:	2809      	cmp	r0, #9
  50374a:	d006      	beq.n	50375a <lmulp_dple_stMach_crank_patch+0x136>
  50374c:	2804      	cmp	r0, #4
  50374e:	d008      	beq.n	503762 <lmulp_dple_stMach_crank_patch+0x13e>
  503750:	2805      	cmp	r0, #5
  503752:	d006      	beq.n	503762 <lmulp_dple_stMach_crank_patch+0x13e>
  503754:	e037      	b.n	5037c6 <lmulp_dple_stMach_crank_patch+0x1a2>
  503756:	e04d      	b.n	5037f4 <lmulp_dple_stMach_crank_patch+0x1d0>
  503758:	e03f      	b.n	5037da <lmulp_dple_stMach_crank_patch+0x1b6>
  50375a:	2100      	movs	r1, #0
  50375c:	f88a 1000 	strb.w	r1, [sl]
  503760:	e038      	b.n	5037d4 <lmulp_dple_stMach_crank_patch+0x1b0>
  503762:	f8b2 7015 	ldrh.w	r7, [r2, #21]
  503766:	f102 0114 	add.w	r1, r2, #20
  50376a:	429f      	cmp	r7, r3
  50376c:	d800      	bhi.n	503770 <lmulp_dple_stMach_crank_patch+0x14c>
  50376e:	461f      	mov	r7, r3
  503770:	f8a1 7001 	strh.w	r7, [r1, #1]
  503774:	42a7      	cmp	r7, r4
  503776:	d300      	bcc.n	50377a <lmulp_dple_stMach_crank_patch+0x156>
  503778:	4627      	mov	r7, r4
  50377a:	f8a1 7001 	strh.w	r7, [r1, #1]
  50377e:	f8b1 7003 	ldrh.w	r7, [r1, #3]
  503782:	4567      	cmp	r7, ip
  503784:	d800      	bhi.n	503788 <lmulp_dple_stMach_crank_patch+0x164>
  503786:	4667      	mov	r7, ip
  503788:	f8a1 7003 	strh.w	r7, [r1, #3]
  50378c:	42b7      	cmp	r7, r6
  50378e:	d300      	bcc.n	503792 <lmulp_dple_stMach_crank_patch+0x16e>
  503790:	4637      	mov	r7, r6
  503792:	f8a1 7003 	strh.w	r7, [r1, #3]
  503796:	f8b1 7005 	ldrh.w	r7, [r1, #5]
  50379a:	429f      	cmp	r7, r3
  50379c:	d900      	bls.n	5037a0 <lmulp_dple_stMach_crank_patch+0x17c>
  50379e:	463b      	mov	r3, r7
  5037a0:	f8a1 3005 	strh.w	r3, [r1, #5]
  5037a4:	42a3      	cmp	r3, r4
  5037a6:	d200      	bcs.n	5037aa <lmulp_dple_stMach_crank_patch+0x186>
  5037a8:	461c      	mov	r4, r3
  5037aa:	f8a1 4005 	strh.w	r4, [r1, #5]
  5037ae:	f8b1 3007 	ldrh.w	r3, [r1, #7]
  5037b2:	4563      	cmp	r3, ip
  5037b4:	d900      	bls.n	5037b8 <lmulp_dple_stMach_crank_patch+0x194>
  5037b6:	469c      	mov	ip, r3
  5037b8:	f8a1 c007 	strh.w	ip, [r1, #7]
  5037bc:	45b4      	cmp	ip, r6
  5037be:	d200      	bcs.n	5037c2 <lmulp_dple_stMach_crank_patch+0x19e>
  5037c0:	4666      	mov	r6, ip
  5037c2:	f8a1 6007 	strh.w	r6, [r1, #7]
  5037c6:	f89a 1000 	ldrb.w	r1, [sl]
  5037ca:	f858 3021 	ldr.w	r3, [r8, r1, lsl #2]
  5037ce:	4649      	mov	r1, r9
  5037d0:	4798      	blx	r3
  5037d2:	6028      	str	r0, [r5, #0]
  5037d4:	2001      	movs	r0, #1
  5037d6:	e8bd 9ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
  5037da:	2804      	cmp	r0, #4
  5037dc:	d002      	beq.n	5037e4 <lmulp_dple_stMach_crank_patch+0x1c0>
  5037de:	2805      	cmp	r0, #5
  5037e0:	d002      	beq.n	5037e8 <lmulp_dple_stMach_crank_patch+0x1c4>
  5037e2:	e005      	b.n	5037f0 <lmulp_dple_stMach_crank_patch+0x1cc>
  5037e4:	2114      	movs	r1, #20
  5037e6:	e000      	b.n	5037ea <lmulp_dple_stMach_crank_patch+0x1c6>
  5037e8:	2115      	movs	r1, #21
  5037ea:	4648      	mov	r0, r9
  5037ec:	f796 f1d8 	bl	99ba0 <A36e19000>
  5037f0:	2011      	movs	r0, #17
  5037f2:	e7ee      	b.n	5037d2 <lmulp_dple_stMach_crank_patch+0x1ae>
  5037f4:	2002      	movs	r0, #2
  5037f6:	e7ec      	b.n	5037d2 <lmulp_dple_stMach_crank_patch+0x1ae>

005037f8 <lmulp_dple_stMach_procEngaged_patch>:
  5037f8:	e92d 5ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  5037fc:	4607      	mov	r7, r0
  5037fe:	4866      	ldr	r0, [pc, #408]	@ (503998 <lmulp_dple_stMach_procEngaged_patch+0x1a0>)
  503800:	460d      	mov	r5, r1
  503802:	2600      	movs	r6, #0
  503804:	f8d0 a000 	ldr.w	sl, [r0]
  503808:	485c      	ldr	r0, [pc, #368]	@ (50397c <lmulp_dple_stMach_procEngaged_patch+0x184>)
  50380a:	4611      	mov	r1, r2
  50380c:	f505 74a8 	add.w	r4, r5, #336	@ 0x150
  503810:	8803      	ldrh	r3, [r0, #0]
  503812:	485c      	ldr	r0, [pc, #368]	@ (503984 <lmulp_dple_stMach_procEngaged_patch+0x18c>)
  503814:	2f0e      	cmp	r7, #14
  503816:	8800      	ldrh	r0, [r0, #0]
  503818:	d076      	beq.n	503908 <lmulp_dple_stMach_procEngaged_patch+0x110>
  50381a:	dc06      	bgt.n	50382a <lmulp_dple_stMach_procEngaged_patch+0x32>
  50381c:	2f01      	cmp	r7, #1
  50381e:	d027      	beq.n	503870 <lmulp_dple_stMach_procEngaged_patch+0x78>
  503820:	2f04      	cmp	r7, #4
  503822:	d072      	beq.n	50390a <lmulp_dple_stMach_procEngaged_patch+0x112>
  503824:	2f08      	cmp	r7, #8
  503826:	d122      	bne.n	50386e <lmulp_dple_stMach_procEngaged_patch+0x76>
  503828:	e00a      	b.n	503840 <lmulp_dple_stMach_procEngaged_patch+0x48>
  50382a:	2f0f      	cmp	r7, #15
  50382c:	d020      	beq.n	503870 <lmulp_dple_stMach_procEngaged_patch+0x78>
  50382e:	2f12      	cmp	r7, #18
  503830:	d11d      	bne.n	50386e <lmulp_dple_stMach_procEngaged_patch+0x76>
  503832:	7861      	ldrb	r1, [r4, #1]
  503834:	0789      	lsls	r1, r1, #30
  503836:	d51a      	bpl.n	50386e <lmulp_dple_stMach_procEngaged_patch+0x76>
  503838:	f895 10bc 	ldrb.w	r1, [r5, #188]	@ 0xbc
  50383c:	0689      	lsls	r1, r1, #26
  50383e:	d516      	bpl.n	50386e <lmulp_dple_stMach_procEngaged_patch+0x76>
  503840:	7861      	ldrb	r1, [r4, #1]
  503842:	07c9      	lsls	r1, r1, #31
  503844:	d117      	bne.n	503876 <lmulp_dple_stMach_procEngaged_patch+0x7e>
  503846:	89a1      	ldrh	r1, [r4, #12]
  503848:	4299      	cmp	r1, r3
  50384a:	d108      	bne.n	50385e <lmulp_dple_stMach_procEngaged_patch+0x66>
  50384c:	8a21      	ldrh	r1, [r4, #16]
  50384e:	4299      	cmp	r1, r3
  503850:	d105      	bne.n	50385e <lmulp_dple_stMach_procEngaged_patch+0x66>
  503852:	89e1      	ldrh	r1, [r4, #14]
  503854:	4281      	cmp	r1, r0
  503856:	d102      	bne.n	50385e <lmulp_dple_stMach_procEngaged_patch+0x66>
  503858:	8a61      	ldrh	r1, [r4, #18]
  50385a:	4281      	cmp	r1, r0
  50385c:	d001      	beq.n	503862 <lmulp_dple_stMach_procEngaged_patch+0x6a>
  50385e:	2002      	movs	r0, #2
  503860:	e07d      	b.n	50395e <lmulp_dple_stMach_procEngaged_patch+0x166>
  503862:	ea5f 400a 	movs.w	r0, sl, lsl #16
  503866:	d502      	bpl.n	50386e <lmulp_dple_stMach_procEngaged_patch+0x76>
  503868:	4628      	mov	r0, r5
  50386a:	f7a0 f607 	bl	a447c <A3dcaed80>
  50386e:	e07e      	b.n	50396e <lmulp_dple_stMach_procEngaged_patch+0x176>
  503870:	7862      	ldrb	r2, [r4, #1]
  503872:	07d2      	lsls	r2, r2, #31
  503874:	d001      	beq.n	50387a <lmulp_dple_stMach_procEngaged_patch+0x82>
  503876:	261a      	movs	r6, #26
  503878:	e079      	b.n	50396e <lmulp_dple_stMach_procEngaged_patch+0x176>
  50387a:	2f0f      	cmp	r7, #15
  50387c:	d021      	beq.n	5038c2 <lmulp_dple_stMach_procEngaged_patch+0xca>
  50387e:	2200      	movs	r2, #0
  503880:	f8b1 c002 	ldrh.w	ip, [r1, #2]
  503884:	4691      	mov	r9, r2
  503886:	459c      	cmp	ip, r3
  503888:	d319      	bcc.n	5038be <lmulp_dple_stMach_procEngaged_patch+0xc6>
  50388a:	4f3d      	ldr	r7, [pc, #244]	@ (503980 <lmulp_dple_stMach_procEngaged_patch+0x188>)
  50388c:	f8b7 b000 	ldrh.w	fp, [r7]
  503890:	45dc      	cmp	ip, fp
  503892:	d814      	bhi.n	5038be <lmulp_dple_stMach_procEngaged_patch+0xc6>
  503894:	f8b1 8004 	ldrh.w	r8, [r1, #4]
  503898:	4580      	cmp	r8, r0
  50389a:	d310      	bcc.n	5038be <lmulp_dple_stMach_procEngaged_patch+0xc6>
  50389c:	4f3d      	ldr	r7, [pc, #244]	@ (503994 <lmulp_dple_stMach_procEngaged_patch+0x19c>)
  50389e:	883f      	ldrh	r7, [r7, #0]
  5038a0:	45b8      	cmp	r8, r7
  5038a2:	d80c      	bhi.n	5038be <lmulp_dple_stMach_procEngaged_patch+0xc6>
  5038a4:	f1b9 0f00 	cmp.w	r9, #0
  5038a8:	d00d      	beq.n	5038c6 <lmulp_dple_stMach_procEngaged_patch+0xce>
  5038aa:	88ca      	ldrh	r2, [r1, #6]
  5038ac:	429a      	cmp	r2, r3
  5038ae:	d306      	bcc.n	5038be <lmulp_dple_stMach_procEngaged_patch+0xc6>
  5038b0:	455a      	cmp	r2, fp
  5038b2:	d804      	bhi.n	5038be <lmulp_dple_stMach_procEngaged_patch+0xc6>
  5038b4:	890a      	ldrh	r2, [r1, #8]
  5038b6:	4282      	cmp	r2, r0
  5038b8:	d301      	bcc.n	5038be <lmulp_dple_stMach_procEngaged_patch+0xc6>
  5038ba:	42ba      	cmp	r2, r7
  5038bc:	d903      	bls.n	5038c6 <lmulp_dple_stMach_procEngaged_patch+0xce>
  5038be:	2612      	movs	r6, #18
  5038c0:	e055      	b.n	50396e <lmulp_dple_stMach_procEngaged_patch+0x176>
  5038c2:	2201      	movs	r2, #1
  5038c4:	e7dc      	b.n	503880 <lmulp_dple_stMach_procEngaged_patch+0x88>
  5038c6:	ea5f 320a 	movs.w	r2, sl, lsl #12
  5038ca:	d412      	bmi.n	5038f2 <lmulp_dple_stMach_procEngaged_patch+0xfa>
  5038cc:	89a2      	ldrh	r2, [r4, #12]
  5038ce:	4562      	cmp	r2, ip
  5038d0:	d10f      	bne.n	5038f2 <lmulp_dple_stMach_procEngaged_patch+0xfa>
  5038d2:	89e2      	ldrh	r2, [r4, #14]
  5038d4:	4542      	cmp	r2, r8
  5038d6:	d10c      	bne.n	5038f2 <lmulp_dple_stMach_procEngaged_patch+0xfa>
  5038d8:	f1b9 0f00 	cmp.w	r9, #0
  5038dc:	d007      	beq.n	5038ee <lmulp_dple_stMach_procEngaged_patch+0xf6>
  5038de:	8a22      	ldrh	r2, [r4, #16]
  5038e0:	88cb      	ldrh	r3, [r1, #6]
  5038e2:	429a      	cmp	r2, r3
  5038e4:	d105      	bne.n	5038f2 <lmulp_dple_stMach_procEngaged_patch+0xfa>
  5038e6:	8a62      	ldrh	r2, [r4, #18]
  5038e8:	890b      	ldrh	r3, [r1, #8]
  5038ea:	429a      	cmp	r2, r3
  5038ec:	d101      	bne.n	5038f2 <lmulp_dple_stMach_procEngaged_patch+0xfa>
  5038ee:	2617      	movs	r6, #23
  5038f0:	e03d      	b.n	50396e <lmulp_dple_stMach_procEngaged_patch+0x176>
  5038f2:	f8a4 c004 	strh.w	ip, [r4, #4]
  5038f6:	888a      	ldrh	r2, [r1, #4]
  5038f8:	80e2      	strh	r2, [r4, #6]
  5038fa:	f1b9 0f00 	cmp.w	r9, #0
  5038fe:	d005      	beq.n	50390c <lmulp_dple_stMach_procEngaged_patch+0x114>
  503900:	88ca      	ldrh	r2, [r1, #6]
  503902:	8122      	strh	r2, [r4, #8]
  503904:	8909      	ldrh	r1, [r1, #8]
  503906:	e004      	b.n	503912 <lmulp_dple_stMach_procEngaged_patch+0x11a>
  503908:	e025      	b.n	503956 <lmulp_dple_stMach_procEngaged_patch+0x15e>
  50390a:	e018      	b.n	50393e <lmulp_dple_stMach_procEngaged_patch+0x146>
  50390c:	8d21      	ldrh	r1, [r4, #40]	@ 0x28
  50390e:	8121      	strh	r1, [r4, #8]
  503910:	8d61      	ldrh	r1, [r4, #42]	@ 0x2a
  503912:	8161      	strh	r1, [r4, #10]
  503914:	f895 10bc 	ldrb.w	r1, [r5, #188]	@ 0xbc
  503918:	0689      	lsls	r1, r1, #26
  50391a:	d50c      	bpl.n	503936 <lmulp_dple_stMach_procEngaged_patch+0x13e>
  50391c:	88e0      	ldrh	r0, [r4, #6]
  50391e:	f640 0148 	movw	r1, #2120	@ 0x848
  503922:	4288      	cmp	r0, r1
  503924:	d300      	bcc.n	503928 <lmulp_dple_stMach_procEngaged_patch+0x130>
  503926:	4608      	mov	r0, r1
  503928:	80e0      	strh	r0, [r4, #6]
  50392a:	8960      	ldrh	r0, [r4, #10]
  50392c:	4288      	cmp	r0, r1
  50392e:	d300      	bcc.n	503932 <lmulp_dple_stMach_procEngaged_patch+0x13a>
  503930:	4608      	mov	r0, r1
  503932:	8160      	strh	r0, [r4, #10]
  503934:	e001      	b.n	50393a <lmulp_dple_stMach_procEngaged_patch+0x142>
  503936:	8160      	strh	r0, [r4, #10]
  503938:	80e0      	strh	r0, [r4, #6]
  50393a:	2003      	movs	r0, #3
  50393c:	e00f      	b.n	50395e <lmulp_dple_stMach_procEngaged_patch+0x166>
  50393e:	f102 0114 	add.w	r1, r2, #20
  503942:	2201      	movs	r2, #1
  503944:	4628      	mov	r0, r5
  503946:	f792 f474 	bl	96232 <A6967d800>
  50394a:	b980      	cbnz	r0, 50396e <lmulp_dple_stMach_procEngaged_patch+0x176>
  50394c:	2115      	movs	r1, #21
  50394e:	4628      	mov	r0, r5
  503950:	f792 f44a 	bl	961e8 <A0a482000>
  503954:	e00b      	b.n	50396e <lmulp_dple_stMach_procEngaged_patch+0x176>
  503956:	7860      	ldrb	r0, [r4, #1]
  503958:	07c0      	lsls	r0, r0, #31
  50395a:	d108      	bne.n	50396e <lmulp_dple_stMach_procEngaged_patch+0x176>
  50395c:	2005      	movs	r0, #5
  50395e:	7020      	strb	r0, [r4, #0]
  503960:	6ca8      	ldr	r0, [r5, #72]	@ 0x48
  503962:	f440 5080 	orr.w	r0, r0, #4096	@ 0x1000
  503966:	64a8      	str	r0, [r5, #72]	@ 0x48
  503968:	4628      	mov	r0, r5
  50396a:	f787 f77d 	bl	8b868 <A93c18c00>
  50396e:	4630      	mov	r0, r6
  503970:	e731      	b.n	5037d6 <lmulp_dple_stMach_crank_patch+0x1b2>
  503972:	0000      	.short	0x0000
  503974:	002014e0 	.word	0x002014e0
  503978:	0020e0ba 	.word	0x0020e0ba
  50397c:	00206d42 	.word	0x00206d42
  503980:	00206d40 	.word	0x00206d40
  503984:	00206d46 	.word	0x00206d46
  503988:	00206d44 	.word	0x00206d44
  50398c:	00206d28 	.word	0x00206d28
  503990:	00205cf1 	.word	0x00205cf1
  503994:	002100c0 	.word	0x002100c0
  503998:	00202908 	.word	0x00202908

0050399c <_ulp_dple_getEffeMaxRxOctets>:
  50399c:	b57c      	push	{r2, r3, r4, r5, r6, lr}
  50399e:	4604      	mov	r4, r0
  5039a0:	2550      	movs	r5, #80	@ 0x50
  5039a2:	262c      	movs	r6, #44	@ 0x2c
  5039a4:	4669      	mov	r1, sp
  5039a6:	f7a3 f243 	bl	a6e30 <Ad7ff1700>
  5039aa:	6be0      	ldr	r0, [r4, #60]	@ 0x3c
  5039ac:	0740      	lsls	r0, r0, #29
  5039ae:	d501      	bpl.n	5039b4 <_ulp_dple_getEffeMaxRxOctets+0x18>
  5039b0:	2570      	movs	r5, #112	@ 0x70
  5039b2:	263c      	movs	r6, #60	@ 0x3c
  5039b4:	4620      	mov	r0, r4
  5039b6:	f7a9 f260 	bl	ace7a <A34b59600>
  5039ba:	b168      	cbz	r0, 5039d8 <_ulp_dple_getEffeMaxRxOctets+0x3c>
  5039bc:	6be0      	ldr	r0, [r4, #60]	@ 0x3c
  5039be:	f3c0 4041 	ubfx	r0, r0, #17, #2
  5039c2:	2801      	cmp	r0, #1
  5039c4:	d001      	beq.n	5039ca <_ulp_dple_getEffeMaxRxOctets+0x2e>
  5039c6:	2802      	cmp	r0, #2
  5039c8:	d106      	bne.n	5039d8 <_ulp_dple_getEffeMaxRxOctets+0x3c>
  5039ca:	f894 0185 	ldrb.w	r0, [r4, #389]	@ 0x185
  5039ce:	2802      	cmp	r0, #2
  5039d0:	d102      	bne.n	5039d8 <_ulp_dple_getEffeMaxRxOctets+0x3c>
  5039d2:	f894 0186 	ldrb.w	r0, [r4, #390]	@ 0x186
  5039d6:	b148      	cbz	r0, 5039ec <_ulp_dple_getEffeMaxRxOctets+0x50>
  5039d8:	f8bd 1006 	ldrh.w	r1, [sp, #6]
  5039dc:	f8bd 0004 	ldrh.w	r0, [sp, #4]
  5039e0:	1b49      	subs	r1, r1, r5
  5039e2:	ebb0 0fe1 	cmp.w	r0, r1, asr #3
  5039e6:	db00      	blt.n	5039ea <_ulp_dple_getEffeMaxRxOctets+0x4e>
  5039e8:	10c8      	asrs	r0, r1, #3
  5039ea:	bd7c      	pop	{r2, r3, r4, r5, r6, pc}
  5039ec:	f8bd 1006 	ldrh.w	r1, [sp, #6]
  5039f0:	f8bd 0004 	ldrh.w	r0, [sp, #4]
  5039f4:	1b89      	subs	r1, r1, r6
  5039f6:	ebb0 0fa1 	cmp.w	r0, r1, asr #2
  5039fa:	dbf6      	blt.n	5039ea <_ulp_dple_getEffeMaxRxOctets+0x4e>
  5039fc:	1088      	asrs	r0, r1, #2
  5039fe:	bd7c      	pop	{r2, r3, r4, r5, r6, pc}

00503a00 <_ulp_rl_setRpaResEnable>:
  503a00:	b570      	push	{r4, r5, r6, lr}
  503a02:	4e17      	ldr	r6, [pc, #92]	@ (503a60 <ulp_rl_rpaGenStMach_crank_patch+0x20>)
  503a04:	4604      	mov	r4, r0
  503a06:	2500      	movs	r5, #0
  503a08:	6830      	ldr	r0, [r6, #0]
  503a0a:	b130      	cbz	r0, 503a1a <_ulp_rl_setRpaResEnable+0x1a>
  503a0c:	2c02      	cmp	r4, #2
  503a0e:	d301      	bcc.n	503a14 <_ulp_rl_setRpaResEnable+0x14>
  503a10:	2512      	movs	r5, #18
  503a12:	e013      	b.n	503a3c <_ulp_rl_setRpaResEnable+0x3c>
  503a14:	f7af f748 	bl	b38a8 <A852ca400>
  503a18:	b108      	cbz	r0, 503a1e <_ulp_rl_setRpaResEnable+0x1e>
  503a1a:	250c      	movs	r5, #12
  503a1c:	e00e      	b.n	503a3c <_ulp_rl_setRpaResEnable+0x3c>
  503a1e:	6830      	ldr	r0, [r6, #0]
  503a20:	7801      	ldrb	r1, [r0, #0]
  503a22:	42a1      	cmp	r1, r4
  503a24:	d00a      	beq.n	503a3c <_ulp_rl_setRpaResEnable+0x3c>
  503a26:	7004      	strb	r4, [r0, #0]
  503a28:	b114      	cbz	r4, 503a30 <_ulp_rl_setRpaResEnable+0x30>
  503a2a:	f7b0 f471 	bl	b4310 <A14770400>
  503a2e:	e005      	b.n	503a3c <_ulp_rl_setRpaResEnable+0x3c>
  503a30:	f7b0 f44a 	bl	b42c8 <A1e7e6e80>
  503a34:	490b      	ldr	r1, [pc, #44]	@ (503a64 <ulp_rl_rpaGenStMach_crank_patch+0x24>)
  503a36:	2001      	movs	r0, #1
  503a38:	f881 00a0 	strb.w	r0, [r1, #160]	@ 0xa0
  503a3c:	4628      	mov	r0, r5
  503a3e:	bd70      	pop	{r4, r5, r6, pc}

00503a40 <ulp_rl_rpaGenStMach_crank_patch>:
  503a40:	b570      	push	{r4, r5, r6, lr}
  503a42:	2400      	movs	r4, #0
  503a44:	460e      	mov	r6, r1
  503a46:	4615      	mov	r5, r2
  503a48:	2801      	cmp	r0, #1
  503a4a:	d107      	bne.n	503a5c <ulp_rl_rpaGenStMach_crank_patch+0x1c>
  503a4c:	f7af f688 	bl	b3760 <A19674400>
  503a50:	b120      	cbz	r0, 503a5c <ulp_rl_rpaGenStMach_crank_patch+0x1c>
  503a52:	4630      	mov	r0, r6
  503a54:	f7b0 f240 	bl	b3ed8 <A92858400>
  503a58:	6028      	str	r0, [r5, #0]
  503a5a:	2401      	movs	r4, #1
  503a5c:	4620      	mov	r0, r4
  503a5e:	bd70      	pop	{r4, r5, r6, pc}
  503a60:	00206d88 	.word	0x00206d88
  503a64:	00201ac4 	.word	0x00201ac4

00503a68 <_inqTaskSlotInt_patch>:
  503a68:	b57c      	push	{r2, r3, r4, r5, r6, lr}
  503a6a:	4604      	mov	r4, r0
  503a6c:	4838      	ldr	r0, [pc, #224]	@ (503b50 <_inqTaskStateChange_patch+0x54>)
  503a6e:	6900      	ldr	r0, [r0, #16]
  503a70:	0500      	lsls	r0, r0, #20
  503a72:	d51a      	bpl.n	503aaa <_inqTaskSlotInt_patch+0x42>
  503a74:	4837      	ldr	r0, [pc, #220]	@ (503b54 <_inqTaskStateChange_patch+0x58>)
  503a76:	7800      	ldrb	r0, [r0, #0]
  503a78:	b1b8      	cbz	r0, 503aaa <_inqTaskSlotInt_patch+0x42>
  503a7a:	f777 f321 	bl	7b0c0 <Abfc505c0>
  503a7e:	4d36      	ldr	r5, [pc, #216]	@ (503b58 <_inqTaskStateChange_patch+0x5c>)
  503a80:	6869      	ldr	r1, [r5, #4]
  503a82:	f777 f2bc 	bl	7affe <A28027c00>
  503a86:	2800      	cmp	r0, #0
  503a88:	dd0f      	ble.n	503aaa <_inqTaskSlotInt_patch+0x42>
  503a8a:	f8b4 0070 	ldrh.w	r0, [r4, #112]	@ 0x70
  503a8e:	0141      	lsls	r1, r0, #5
  503a90:	6868      	ldr	r0, [r5, #4]
  503a92:	f776 f72f 	bl	7a8f4 <A33927c00>
  503a96:	6068      	str	r0, [r5, #4]
  503a98:	4830      	ldr	r0, [pc, #192]	@ (503b5c <_inqTaskStateChange_patch+0x60>)
  503a9a:	4669      	mov	r1, sp
  503a9c:	6800      	ldr	r0, [r0, #0]
  503a9e:	9000      	str	r0, [sp, #0]
  503aa0:	2000      	movs	r0, #0
  503aa2:	9001      	str	r0, [sp, #4]
  503aa4:	7ba0      	ldrb	r0, [r4, #14]
  503aa6:	f777 f08e 	bl	7abc6 <A4cb65a00>
  503aaa:	f777 f309 	bl	7b0c0 <Abfc505c0>
  503aae:	6de1      	ldr	r1, [r4, #92]	@ 0x5c
  503ab0:	f777 f2a5 	bl	7affe <A28027c00>
  503ab4:	2800      	cmp	r0, #0
  503ab6:	dd02      	ble.n	503abe <_inqTaskSlotInt_patch+0x56>
  503ab8:	4620      	mov	r0, r4
  503aba:	f776 f12b 	bl	79d14 <A79a14300>
  503abe:	bd7c      	pop	{r2, r3, r4, r5, r6, pc}

00503ac0 <_inqTaskDelete_patch>:
  503ac0:	b510      	push	{r4, lr}
  503ac2:	4604      	mov	r4, r0
  503ac4:	21ff      	movs	r1, #255	@ 0xff
  503ac6:	2007      	movs	r0, #7
  503ac8:	f78d f636 	bl	91738 <A9d615b40>
  503acc:	f79e f6d6 	bl	a287c <Abb7c1700>
  503ad0:	6da0      	ldr	r0, [r4, #88]	@ 0x58
  503ad2:	b168      	cbz	r0, 503af0 <_inqTaskDelete_patch+0x30>
  503ad4:	f104 0058 	add.w	r0, r4, #88	@ 0x58
  503ad8:	f776 f41e 	bl	7a318 <A04260800>
  503adc:	481c      	ldr	r0, [pc, #112]	@ (503b50 <_inqTaskStateChange_patch+0x54>)
  503ade:	6900      	ldr	r0, [r0, #16]
  503ae0:	0500      	lsls	r0, r0, #20
  503ae2:	d505      	bpl.n	503af0 <_inqTaskDelete_patch+0x30>
  503ae4:	481b      	ldr	r0, [pc, #108]	@ (503b54 <_inqTaskStateChange_patch+0x58>)
  503ae6:	7800      	ldrb	r0, [r0, #0]
  503ae8:	b110      	cbz	r0, 503af0 <_inqTaskDelete_patch+0x30>
  503aea:	481b      	ldr	r0, [pc, #108]	@ (503b58 <_inqTaskStateChange_patch+0x5c>)
  503aec:	f776 f414 	bl	7a318 <A04260800>
  503af0:	4620      	mov	r0, r4
  503af2:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  503af6:	2180      	movs	r1, #128	@ 0x80
  503af8:	f77c b256 	b.w	7ffa8 <__aeabi_memclr>

00503afc <_inqTaskStateChange_patch>:
  503afc:	b510      	push	{r4, lr}
  503afe:	4604      	mov	r4, r0
  503b00:	f776 f1c6 	bl	79e90 <A081dce00>
  503b04:	2800      	cmp	r0, #0
  503b06:	d022      	beq.n	503b4e <_inqTaskStateChange_patch+0x52>
  503b08:	f44f 1146 	mov.w	r1, #3244032	@ 0x318000
  503b0c:	2000      	movs	r0, #0
  503b0e:	6588      	str	r0, [r1, #88]	@ 0x58
  503b10:	6ee0      	ldr	r0, [r4, #108]	@ 0x6c
  503b12:	2800      	cmp	r0, #0
  503b14:	d01b      	beq.n	503b4e <_inqTaskStateChange_patch+0x52>
  503b16:	f104 0058 	add.w	r0, r4, #88	@ 0x58
  503b1a:	f776 f400 	bl	7a31e <A87a0a100>
  503b1e:	6ee1      	ldr	r1, [r4, #108]	@ 0x6c
  503b20:	6de0      	ldr	r0, [r4, #92]	@ 0x5c
  503b22:	f776 f6e7 	bl	7a8f4 <A33927c00>
  503b26:	65e0      	str	r0, [r4, #92]	@ 0x5c
  503b28:	4809      	ldr	r0, [pc, #36]	@ (503b50 <_inqTaskStateChange_patch+0x54>)
  503b2a:	6900      	ldr	r0, [r0, #16]
  503b2c:	0500      	lsls	r0, r0, #20
  503b2e:	d50e      	bpl.n	503b4e <_inqTaskStateChange_patch+0x52>
  503b30:	4808      	ldr	r0, [pc, #32]	@ (503b54 <_inqTaskStateChange_patch+0x58>)
  503b32:	7800      	ldrb	r0, [r0, #0]
  503b34:	2800      	cmp	r0, #0
  503b36:	d00a      	beq.n	503b4e <_inqTaskStateChange_patch+0x52>
  503b38:	4807      	ldr	r0, [pc, #28]	@ (503b58 <_inqTaskStateChange_patch+0x5c>)
  503b3a:	f776 f3f0 	bl	7a31e <A87a0a100>
  503b3e:	f8b4 0070 	ldrh.w	r0, [r4, #112]	@ 0x70
  503b42:	4c05      	ldr	r4, [pc, #20]	@ (503b58 <_inqTaskStateChange_patch+0x5c>)
  503b44:	0181      	lsls	r1, r0, #6
  503b46:	6860      	ldr	r0, [r4, #4]
  503b48:	f776 f6d4 	bl	7a8f4 <A33927c00>
  503b4c:	6060      	str	r0, [r4, #4]
  503b4e:	bd10      	pop	{r4, pc}
  503b50:	00200f24 	.word	0x00200f24
  503b54:	002100dc 	.word	0x002100dc
  503b58:	002112ac 	.word	0x002112ac
  503b5c:	002100c4 	.word	0x002100c4

00503b60 <_mblmTaskStateChange_patch>:
  503b60:	b510      	push	{r4, lr}
  503b62:	4604      	mov	r4, r0
  503b64:	7b80      	ldrb	r0, [r0, #14]
  503b66:	f777 f2cb 	bl	7b100 <Ad42b1000>
  503b6a:	4924      	ldr	r1, [pc, #144]	@ (503bfc <_MblmClbTaskReschedule+0x88>)
  503b6c:	62a0      	str	r0, [r4, #40]	@ 0x28
  503b6e:	2000      	movs	r0, #0
  503b70:	6008      	str	r0, [r1, #0]
  503b72:	bd10      	pop	{r4, pc}

00503b74 <_MblmClbTaskReschedule>:
  503b74:	b570      	push	{r4, r5, r6, lr}
  503b76:	4e21      	ldr	r6, [pc, #132]	@ (503bfc <_MblmClbTaskReschedule+0x88>)
  503b78:	4604      	mov	r4, r0
  503b7a:	6831      	ldr	r1, [r6, #0]
  503b7c:	b129      	cbz	r1, 503b8a <_MblmClbTaskReschedule+0x16>
  503b7e:	2911      	cmp	r1, #17
  503b80:	d203      	bcs.n	503b8a <_MblmClbTaskReschedule+0x16>
  503b82:	69e0      	ldr	r0, [r4, #28]
  503b84:	f777 f249 	bl	7b01a <Ac2af2800>
  503b88:	61e0      	str	r0, [r4, #28]
  503b8a:	f894 005c 	ldrb.w	r0, [r4, #92]	@ 0x5c
  503b8e:	2801      	cmp	r0, #1
  503b90:	d023      	beq.n	503bda <_MblmClbTaskReschedule+0x66>
  503b92:	f7ae f4e6 	bl	b2562 <Ad33bd000>
  503b96:	491a      	ldr	r1, [pc, #104]	@ (503c00 <_MblmClbTaskReschedule+0x8c>)
  503b98:	fbb0 f0f1 	udiv	r0, r0, r1
  503b9c:	f44f 717a 	mov.w	r1, #1000	@ 0x3e8
  503ba0:	4348      	muls	r0, r1
  503ba2:	f240 2171 	movw	r1, #625	@ 0x271
  503ba6:	fbb0 f5f1 	udiv	r5, r0, r1
  503baa:	8c60      	ldrh	r0, [r4, #34]	@ 0x22
  503bac:	4428      	add	r0, r5
  503bae:	f020 0101 	bic.w	r1, r0, #1
  503bb2:	69e0      	ldr	r0, [r4, #28]
  503bb4:	f776 f760 	bl	7aa78 <Afed64c00>
  503bb8:	61e0      	str	r0, [r4, #28]
  503bba:	8c60      	ldrh	r0, [r4, #34]	@ 0x22
  503bbc:	1941      	adds	r1, r0, r5
  503bbe:	f021 0101 	bic.w	r1, r1, #1
  503bc2:	1a08      	subs	r0, r1, r0
  503bc4:	6030      	str	r0, [r6, #0]
  503bc6:	2002      	movs	r0, #2
  503bc8:	74e0      	strb	r0, [r4, #19]
  503bca:	2001      	movs	r0, #1
  503bcc:	f884 0025 	strb.w	r0, [r4, #37]	@ 0x25
  503bd0:	4620      	mov	r0, r4
  503bd2:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  503bd6:	f776 b48a 	b.w	7a4ee <Ad2eee600>
  503bda:	f7ae f4c2 	bl	b2562 <Ad33bd000>
  503bde:	2103      	movs	r1, #3
  503be0:	fbb0 f2f1 	udiv	r2, r0, r1
  503be4:	fb01 0012 	mls	r0, r1, r2, r0
  503be8:	0045      	lsls	r5, r0, #1
  503bea:	8c60      	ldrh	r0, [r4, #34]	@ 0x22
  503bec:	1941      	adds	r1, r0, r5
  503bee:	69e0      	ldr	r0, [r4, #28]
  503bf0:	f776 f742 	bl	7aa78 <Afed64c00>
  503bf4:	61e0      	str	r0, [r4, #28]
  503bf6:	6035      	str	r5, [r6, #0]
  503bf8:	e7e5      	b.n	503bc6 <_MblmClbTaskReschedule+0x52>
  503bfa:	0000      	.short	0x0000
  503bfc:	002100c8 	.word	0x002100c8
  503c00:	1745d175 	.word	0x1745d175

00503c04 <_pageTaskSlotInt_patch>:
  503c04:	b57c      	push	{r2, r3, r4, r5, r6, lr}
  503c06:	4604      	mov	r4, r0
  503c08:	4824      	ldr	r0, [pc, #144]	@ (503c9c <_pageTaskDeRegisterClockWatch_patch+0x2a>)
  503c0a:	6900      	ldr	r0, [r0, #16]
  503c0c:	0500      	lsls	r0, r0, #20
  503c0e:	d51a      	bpl.n	503c46 <_pageTaskSlotInt_patch+0x42>
  503c10:	4823      	ldr	r0, [pc, #140]	@ (503ca0 <_pageTaskDeRegisterClockWatch_patch+0x2e>)
  503c12:	7800      	ldrb	r0, [r0, #0]
  503c14:	2800      	cmp	r0, #0
  503c16:	d016      	beq.n	503c46 <_pageTaskSlotInt_patch+0x42>
  503c18:	f777 f252 	bl	7b0c0 <Abfc505c0>
  503c1c:	4d21      	ldr	r5, [pc, #132]	@ (503ca4 <_pageTaskDeRegisterClockWatch_patch+0x32>)
  503c1e:	6869      	ldr	r1, [r5, #4]
  503c20:	f777 f1ed 	bl	7affe <A28027c00>
  503c24:	2800      	cmp	r0, #0
  503c26:	dd0e      	ble.n	503c46 <_pageTaskSlotInt_patch+0x42>
  503c28:	8f20      	ldrh	r0, [r4, #56]	@ 0x38
  503c2a:	0141      	lsls	r1, r0, #5
  503c2c:	6868      	ldr	r0, [r5, #4]
  503c2e:	f776 f661 	bl	7a8f4 <A33927c00>
  503c32:	6068      	str	r0, [r5, #4]
  503c34:	481c      	ldr	r0, [pc, #112]	@ (503ca8 <_pageTaskDeRegisterClockWatch_patch+0x36>)
  503c36:	4669      	mov	r1, sp
  503c38:	6800      	ldr	r0, [r0, #0]
  503c3a:	9000      	str	r0, [sp, #0]
  503c3c:	2000      	movs	r0, #0
  503c3e:	9001      	str	r0, [sp, #4]
  503c40:	7ba0      	ldrb	r0, [r4, #14]
  503c42:	f776 f7c0 	bl	7abc6 <A4cb65a00>
  503c46:	bd7c      	pop	{r2, r3, r4, r5, r6, pc}

00503c48 <_pageTaskStateChange_patch>:
  503c48:	b510      	push	{r4, lr}
  503c4a:	4604      	mov	r4, r0
  503c4c:	4813      	ldr	r0, [pc, #76]	@ (503c9c <_pageTaskDeRegisterClockWatch_patch+0x2a>)
  503c4e:	6900      	ldr	r0, [r0, #16]
  503c50:	0500      	lsls	r0, r0, #20
  503c52:	d50d      	bpl.n	503c70 <_pageTaskStateChange_patch+0x28>
  503c54:	4812      	ldr	r0, [pc, #72]	@ (503ca0 <_pageTaskDeRegisterClockWatch_patch+0x2e>)
  503c56:	7800      	ldrb	r0, [r0, #0]
  503c58:	2800      	cmp	r0, #0
  503c5a:	d009      	beq.n	503c70 <_pageTaskStateChange_patch+0x28>
  503c5c:	4811      	ldr	r0, [pc, #68]	@ (503ca4 <_pageTaskDeRegisterClockWatch_patch+0x32>)
  503c5e:	f776 f35e 	bl	7a31e <A87a0a100>
  503c62:	8f20      	ldrh	r0, [r4, #56]	@ 0x38
  503c64:	4c0f      	ldr	r4, [pc, #60]	@ (503ca4 <_pageTaskDeRegisterClockWatch_patch+0x32>)
  503c66:	0181      	lsls	r1, r0, #6
  503c68:	6860      	ldr	r0, [r4, #4]
  503c6a:	f776 f643 	bl	7a8f4 <A33927c00>
  503c6e:	6060      	str	r0, [r4, #4]
  503c70:	bd10      	pop	{r4, pc}

00503c72 <_pageTaskDeRegisterClockWatch_patch>:
  503c72:	b510      	push	{r4, lr}
  503c74:	6a41      	ldr	r1, [r0, #36]	@ 0x24
  503c76:	2900      	cmp	r1, #0
  503c78:	d00f      	beq.n	503c9a <_pageTaskDeRegisterClockWatch_patch+0x28>
  503c7a:	3024      	adds	r0, #36	@ 0x24
  503c7c:	f776 f34c 	bl	7a318 <A04260800>
  503c80:	4806      	ldr	r0, [pc, #24]	@ (503c9c <_pageTaskDeRegisterClockWatch_patch+0x2a>)
  503c82:	6900      	ldr	r0, [r0, #16]
  503c84:	0500      	lsls	r0, r0, #20
  503c86:	d508      	bpl.n	503c9a <_pageTaskDeRegisterClockWatch_patch+0x28>
  503c88:	4805      	ldr	r0, [pc, #20]	@ (503ca0 <_pageTaskDeRegisterClockWatch_patch+0x2e>)
  503c8a:	7800      	ldrb	r0, [r0, #0]
  503c8c:	2800      	cmp	r0, #0
  503c8e:	d004      	beq.n	503c9a <_pageTaskDeRegisterClockWatch_patch+0x28>
  503c90:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  503c94:	4803      	ldr	r0, [pc, #12]	@ (503ca4 <_pageTaskDeRegisterClockWatch_patch+0x32>)
  503c96:	f776 b33f 	b.w	7a318 <A04260800>
  503c9a:	bd10      	pop	{r4, pc}
  503c9c:	00200f24 	.word	0x00200f24
  503ca0:	002100dc 	.word	0x002100dc
  503ca4:	002112b8 	.word	0x002112b8
  503ca8:	002100cc 	.word	0x002100cc

00503cac <_escoTaskRxDonePacketCheck_patch>:
  503cac:	0341      	lsls	r1, r0, #13
  503cae:	d405      	bmi.n	503cbc <_escoTaskRxDonePacketCheck_patch+0x10>
  503cb0:	4903      	ldr	r1, [pc, #12]	@ (503cc0 <_escoTaskRxDonePacketCheck_patch+0x14>)
  503cb2:	6809      	ldr	r1, [r1, #0]
  503cb4:	0c09      	lsrs	r1, r1, #16
  503cb6:	d101      	bne.n	503cbc <_escoTaskRxDonePacketCheck_patch+0x10>
  503cb8:	f440 2080 	orr.w	r0, r0, #262144	@ 0x40000
  503cbc:	4770      	bx	lr
  503cbe:	0000      	.short	0x0000
  503cc0:	003189dc 	.word	0x003189dc

00503cc4 <bt_Reset_patch>:
  503cc4:	4901      	ldr	r1, [pc, #4]	@ (503ccc <bt_Reset_patch+0x8>)
  503cc6:	2000      	movs	r0, #0
  503cc8:	7008      	strb	r0, [r1, #0]
  503cca:	4770      	bx	lr
  503ccc:	002100dc 	.word	0x002100dc

00503cd0 <bthci_cmd_cbb_HandleSet_External_Frame_Configuration_replace>:
  503cd0:	4927      	ldr	r1, [pc, #156]	@ (503d70 <bthci_cmd_cbb_HandleHost_Buffer_Size_patch+0x32>)
  503cd2:	2001      	movs	r0, #1
  503cd4:	7008      	strb	r0, [r1, #0]
  503cd6:	4770      	bx	lr

00503cd8 <bthci_cmd_cbb_HandleRead_LE_Host_Support_patch>:
  503cd8:	4826      	ldr	r0, [pc, #152]	@ (503d74 <bthci_cmd_cbb_HandleHost_Buffer_Size_patch+0x36>)
  503cda:	6880      	ldr	r0, [r0, #8]
  503cdc:	f3c0 0040 	ubfx	r0, r0, #1, #1
  503ce0:	7190      	strb	r0, [r2, #6]
  503ce2:	2000      	movs	r0, #0
  503ce4:	71d0      	strb	r0, [r2, #7]
  503ce6:	4770      	bx	lr

00503ce8 <bthci_cmd_cbb_HandleWrite_LE_Host_Support_patch>:
  503ce8:	b570      	push	{r4, r5, r6, lr}
  503cea:	4614      	mov	r4, r2
  503cec:	f100 0509 	add.w	r5, r0, #9
  503cf0:	f772 f29f 	bl	76232 <A88b78140>
  503cf4:	b128      	cbz	r0, 503d02 <bthci_cmd_cbb_HandleWrite_LE_Host_Support_patch+0x1a>
  503cf6:	4820      	ldr	r0, [pc, #128]	@ (503d78 <bthci_cmd_cbb_HandleHost_Buffer_Size_patch+0x3a>)
  503cf8:	7e40      	ldrb	r0, [r0, #25]
  503cfa:	b110      	cbz	r0, 503d02 <bthci_cmd_cbb_HandleWrite_LE_Host_Support_patch+0x1a>
  503cfc:	200c      	movs	r0, #12
  503cfe:	7160      	strb	r0, [r4, #5]
  503d00:	bd70      	pop	{r4, r5, r6, pc}
  503d02:	78e9      	ldrb	r1, [r5, #3]
  503d04:	481b      	ldr	r0, [pc, #108]	@ (503d74 <bthci_cmd_cbb_HandleHost_Buffer_Size_patch+0x36>)
  503d06:	2901      	cmp	r1, #1
  503d08:	6881      	ldr	r1, [r0, #8]
  503d0a:	d005      	beq.n	503d18 <bthci_cmd_cbb_HandleWrite_LE_Host_Support_patch+0x30>
  503d0c:	f021 0102 	bic.w	r1, r1, #2
  503d10:	2400      	movs	r4, #0
  503d12:	4d1a      	ldr	r5, [pc, #104]	@ (503d7c <bthci_cmd_cbb_HandleHost_Buffer_Size_patch+0x3e>)
  503d14:	6081      	str	r1, [r0, #8]
  503d16:	e00e      	b.n	503d36 <bthci_cmd_cbb_HandleWrite_LE_Host_Support_patch+0x4e>
  503d18:	f041 0102 	orr.w	r1, r1, #2
  503d1c:	e7f8      	b.n	503d10 <bthci_cmd_cbb_HandleWrite_LE_Host_Support_patch+0x28>
  503d1e:	1c60      	adds	r0, r4, #1
  503d20:	f771 f06d 	bl	74dfe <Abbd40000>
  503d24:	b128      	cbz	r0, 503d32 <bthci_cmd_cbb_HandleWrite_LE_Host_Support_patch+0x4a>
  503d26:	69c1      	ldr	r1, [r0, #28]
  503d28:	02ca      	lsls	r2, r1, #11
  503d2a:	d502      	bpl.n	503d32 <bthci_cmd_cbb_HandleWrite_LE_Host_Support_patch+0x4a>
  503d2c:	f021 7180 	bic.w	r1, r1, #16777216	@ 0x1000000
  503d30:	61c1      	str	r1, [r0, #28]
  503d32:	1c64      	adds	r4, r4, #1
  503d34:	b2e4      	uxtb	r4, r4
  503d36:	7828      	ldrb	r0, [r5, #0]
  503d38:	4284      	cmp	r4, r0
  503d3a:	d3f0      	bcc.n	503d1e <bthci_cmd_cbb_HandleWrite_LE_Host_Support_patch+0x36>
  503d3c:	bd70      	pop	{r4, r5, r6, pc}

00503d3e <bthci_cmd_cbb_HandleHost_Buffer_Size_patch>:
  503d3e:	b530      	push	{r4, r5, lr}
  503d40:	3009      	adds	r0, #9
  503d42:	f8b0 5003 	ldrh.w	r5, [r0, #3]
  503d46:	7943      	ldrb	r3, [r0, #5]
  503d48:	88c4      	ldrh	r4, [r0, #6]
  503d4a:	8901      	ldrh	r1, [r0, #8]
  503d4c:	b103      	cbz	r3, 503d50 <bthci_cmd_cbb_HandleHost_Buffer_Size_patch+0x12>
  503d4e:	b929      	cbnz	r1, 503d5c <bthci_cmd_cbb_HandleHost_Buffer_Size_patch+0x1e>
  503d50:	480b      	ldr	r0, [pc, #44]	@ (503d80 <bthci_cmd_cbb_HandleHost_Buffer_Size_patch+0x42>)
  503d52:	7880      	ldrb	r0, [r0, #2]
  503d54:	f3c0 00c2 	ubfx	r0, r0, #3, #3
  503d58:	2801      	cmp	r0, #1
  503d5a:	d006      	beq.n	503d6a <bthci_cmd_cbb_HandleHost_Buffer_Size_patch+0x2c>
  503d5c:	4809      	ldr	r0, [pc, #36]	@ (503d84 <bthci_cmd_cbb_HandleHost_Buffer_Size_patch+0x46>)
  503d5e:	8005      	strh	r5, [r0, #0]
  503d60:	7183      	strb	r3, [r0, #6]
  503d62:	70c4      	strb	r4, [r0, #3]
  503d64:	7101      	strb	r1, [r0, #4]
  503d66:	7084      	strb	r4, [r0, #2]
  503d68:	bd30      	pop	{r4, r5, pc}
  503d6a:	2012      	movs	r0, #18
  503d6c:	7150      	strb	r0, [r2, #5]
  503d6e:	bd30      	pop	{r4, r5, pc}
  503d70:	002100dc 	.word	0x002100dc
  503d74:	00200f24 	.word	0x00200f24
  503d78:	002014a0 	.word	0x002014a0
  503d7c:	00200f10 	.word	0x00200f10
  503d80:	00205d3e 	.word	0x00205d3e
  503d84:	0020105c 	.word	0x0020105c

00503d88 <bthci_event_SendConnectionlessBroadcastChannelMapChangeEvent_patch>:
  503d88:	b510      	push	{r4, lr}
  503d8a:	4604      	mov	r4, r0
  503d8c:	220a      	movs	r2, #10
  503d8e:	2155      	movs	r1, #85	@ 0x55
  503d90:	200c      	movs	r0, #12
  503d92:	f70d f51a 	bl	117ca <Afcc05b80>
  503d96:	4601      	mov	r1, r0
  503d98:	3008      	adds	r0, #8
  503d9a:	6822      	ldr	r2, [r4, #0]
  503d9c:	f8c0 2002 	str.w	r2, [r0, #2]
  503da0:	6862      	ldr	r2, [r4, #4]
  503da2:	f8c0 2006 	str.w	r2, [r0, #6]
  503da6:	8922      	ldrh	r2, [r4, #8]
  503da8:	8142      	strh	r2, [r0, #10]
  503daa:	7882      	ldrb	r2, [r0, #2]
  503dac:	f022 0201 	bic.w	r2, r2, #1
  503db0:	7082      	strb	r2, [r0, #2]
  503db2:	7942      	ldrb	r2, [r0, #5]
  503db4:	f022 0201 	bic.w	r2, r2, #1
  503db8:	7142      	strb	r2, [r0, #5]
  503dba:	7ac2      	ldrb	r2, [r0, #11]
  503dbc:	f022 0240 	bic.w	r2, r2, #64	@ 0x40
  503dc0:	72c2      	strb	r2, [r0, #11]
  503dc2:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  503dc6:	4608      	mov	r0, r1
  503dc8:	f70d b3d1 	b.w	1156e <Add9a5c00>

00503dcc <dhmsco_linkUp_replace>:
  503dcc:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  503dd0:	b087      	sub	sp, #28
  503dd2:	4604      	mov	r4, r0
  503dd4:	f711 f639 	bl	15a4a <bttransport_GetType>
  503dd8:	4607      	mov	r7, r0
  503dda:	f8d4 00e4 	ldr.w	r0, [r4, #228]	@ 0xe4
  503dde:	49d3      	ldr	r1, [pc, #844]	@ (50412c <dhmsco_linkUp_replace+0x360>)
  503de0:	f3c0 4681 	ubfx	r6, r0, #18, #2
  503de4:	eb06 0086 	add.w	r0, r6, r6, lsl #2
  503de8:	eb01 01c0 	add.w	r1, r1, r0, lsl #3
  503dec:	9106      	str	r1, [sp, #24]
  503dee:	49d0      	ldr	r1, [pc, #832]	@ (504130 <dhmsco_linkUp_replace+0x364>)
  503df0:	f04f 0801 	mov.w	r8, #1
  503df4:	eb01 01c0 	add.w	r1, r1, r0, lsl #3
  503df8:	9101      	str	r1, [sp, #4]
  503dfa:	49ce      	ldr	r1, [pc, #824]	@ (504134 <dhmsco_linkUp_replace+0x368>)
  503dfc:	f104 095c 	add.w	r9, r4, #92	@ 0x5c
  503e00:	eb01 01c0 	add.w	r1, r1, r0, lsl #3
  503e04:	9102      	str	r1, [sp, #8]
  503e06:	49cc      	ldr	r1, [pc, #816]	@ (504138 <dhmsco_linkUp_replace+0x36c>)
  503e08:	1d25      	adds	r5, r4, #4
  503e0a:	eb01 00c0 	add.w	r0, r1, r0, lsl #3
  503e0e:	9003      	str	r0, [sp, #12]
  503e10:	4620      	mov	r0, r4
  503e12:	f730 f1bd 	bl	34190 <Ac6d70800>
  503e16:	f8d4 00e4 	ldr.w	r0, [r4, #228]	@ 0xe4
  503e1a:	f8df b320 	ldr.w	fp, [pc, #800]	@ 50413c <dhmsco_linkUp_replace+0x370>
  503e1e:	0201      	lsls	r1, r0, #8
  503e20:	d507      	bpl.n	503e32 <dhmsco_linkUp_replace+0x66>
  503e22:	f8bb 2060 	ldrh.w	r2, [fp, #96]	@ 0x60
  503e26:	f8b4 10d0 	ldrh.w	r1, [r4, #208]	@ 0xd0
  503e2a:	f362 010b 	bfi	r1, r2, #0, #12
  503e2e:	f8a4 10d0 	strh.w	r1, [r4, #208]	@ 0xd0
  503e32:	f8b4 10d0 	ldrh.w	r1, [r4, #208]	@ 0xd0
  503e36:	f3c1 0a0b 	ubfx	sl, r1, #0, #12
  503e3a:	ea6f 010a 	mvn.w	r1, sl
  503e3e:	0789      	lsls	r1, r1, #30
  503e40:	d004      	beq.n	503e4c <dhmsco_linkUp_replace+0x80>
  503e42:	ea5f 618a 	movs.w	r1, sl, lsl #26
  503e46:	d501      	bpl.n	503e4c <dhmsco_linkUp_replace+0x80>
  503e48:	f04f 0802 	mov.w	r8, #2
  503e4c:	49bc      	ldr	r1, [pc, #752]	@ (504140 <dhmsco_linkUp_replace+0x374>)
  503e4e:	7889      	ldrb	r1, [r1, #2]
  503e50:	f3c1 01c2 	ubfx	r1, r1, #3, #3
  503e54:	f361 601a 	bfi	r0, r1, #24, #3
  503e58:	f8c4 00e4 	str.w	r0, [r4, #228]	@ 0xe4
  503e5c:	f8d4 00e0 	ldr.w	r0, [r4, #224]	@ 0xe0
  503e60:	b118      	cbz	r0, 503e6a <dhmsco_linkUp_replace+0x9e>
  503e62:	65e0      	str	r0, [r4, #92]	@ 0x5c
  503e64:	2000      	movs	r0, #0
  503e66:	f8c4 00e0 	str.w	r0, [r4, #224]	@ 0xe0
  503e6a:	b2f0      	uxtb	r0, r6
  503e6c:	f717 f37d 	bl	1b56a <A95534800>
  503e70:	4630      	mov	r0, r6
  503e72:	f7b1 f1e5 	bl	b5240 <Aab6da800>
  503e76:	f8d9 002c 	ldr.w	r0, [r9, #44]	@ 0x2c
  503e7a:	4631      	mov	r1, r6
  503e7c:	f000 0001 	and.w	r0, r0, #1
  503e80:	9004      	str	r0, [sp, #16]
  503e82:	6aa8      	ldr	r0, [r5, #40]	@ 0x28
  503e84:	f000 0001 	and.w	r0, r0, #1
  503e88:	9005      	str	r0, [sp, #20]
  503e8a:	4650      	mov	r0, sl
  503e8c:	f757 f466 	bl	5b75c <A1d52cd00>
  503e90:	f8d4 00e4 	ldr.w	r0, [r4, #228]	@ 0xe4
  503e94:	f010 6fe0 	tst.w	r0, #117440512	@ 0x7000000
  503e98:	d10c      	bne.n	503eb4 <dhmsco_linkUp_replace+0xe8>
  503e9a:	f89b 0038 	ldrb.w	r0, [fp, #56]	@ 0x38
  503e9e:	280a      	cmp	r0, #10
  503ea0:	d002      	beq.n	503ea8 <dhmsco_linkUp_replace+0xdc>
  503ea2:	4630      	mov	r0, r6
  503ea4:	f782 f6a9 	bl	86bfa <Ac36f2800>
  503ea8:	f8d4 00e4 	ldr.w	r0, [r4, #228]	@ 0xe4
  503eac:	f440 1000 	orr.w	r0, r0, #2097152	@ 0x200000
  503eb0:	f8c4 00e4 	str.w	r0, [r4, #228]	@ 0xe4
  503eb4:	48a3      	ldr	r0, [pc, #652]	@ (504144 <dhmsco_linkUp_replace+0x378>)
  503eb6:	49a4      	ldr	r1, [pc, #656]	@ (504148 <dhmsco_linkUp_replace+0x37c>)
  503eb8:	6800      	ldr	r0, [r0, #0]
  503eba:	6008      	str	r0, [r1, #0]
  503ebc:	f894 00c3 	ldrb.w	r0, [r4, #195]	@ 0xc3
  503ec0:	2803      	cmp	r0, #3
  503ec2:	d108      	bne.n	503ed6 <dhmsco_linkUp_replace+0x10a>
  503ec4:	f751 f5d6 	bl	55a74 <Ad7a9be00>
  503ec8:	b128      	cbz	r0, 503ed6 <dhmsco_linkUp_replace+0x10a>
  503eca:	4630      	mov	r0, r6
  503ecc:	f751 f17a 	bl	551c4 <Ab356d440>
  503ed0:	4630      	mov	r0, r6
  503ed2:	f751 f031 	bl	54f38 <Ab4d6c880>
  503ed6:	f751 f5cd 	bl	55a74 <Ad7a9be00>
  503eda:	b130      	cbz	r0, 503eea <dhmsco_linkUp_replace+0x11e>
  503edc:	2f01      	cmp	r7, #1
  503ede:	d001      	beq.n	503ee4 <dhmsco_linkUp_replace+0x118>
  503ee0:	2f02      	cmp	r7, #2
  503ee2:	d102      	bne.n	503eea <dhmsco_linkUp_replace+0x11e>
  503ee4:	4999      	ldr	r1, [pc, #612]	@ (50414c <dhmsco_linkUp_replace+0x380>)
  503ee6:	20f0      	movs	r0, #240	@ 0xf0
  503ee8:	7008      	strb	r0, [r1, #0]
  503eea:	2300      	movs	r3, #0
  503eec:	4632      	mov	r2, r6
  503eee:	4619      	mov	r1, r3
  503ef0:	9806      	ldr	r0, [sp, #24]
  503ef2:	f748 f40f 	bl	4c714 <Aa8eca000>
  503ef6:	2f01      	cmp	r7, #1
  503ef8:	d005      	beq.n	503f06 <dhmsco_linkUp_replace+0x13a>
  503efa:	2f02      	cmp	r7, #2
  503efc:	d003      	beq.n	503f06 <dhmsco_linkUp_replace+0x13a>
  503efe:	2f06      	cmp	r7, #6
  503f00:	d001      	beq.n	503f06 <dhmsco_linkUp_replace+0x13a>
  503f02:	2f07      	cmp	r7, #7
  503f04:	d104      	bne.n	503f10 <dhmsco_linkUp_replace+0x144>
  503f06:	f751 f5b5 	bl	55a74 <Ad7a9be00>
  503f0a:	b108      	cbz	r0, 503f10 <dhmsco_linkUp_replace+0x144>
  503f0c:	2300      	movs	r3, #0
  503f0e:	e003      	b.n	503f18 <dhmsco_linkUp_replace+0x14c>
  503f10:	f8d4 00e4 	ldr.w	r0, [r4, #228]	@ 0xe4
  503f14:	f3c0 7340 	ubfx	r3, r0, #29, #1
  503f18:	4632      	mov	r2, r6
  503f1a:	2101      	movs	r1, #1
  503f1c:	9801      	ldr	r0, [sp, #4]
  503f1e:	f748 f3f9 	bl	4c714 <Aa8eca000>
  503f22:	4630      	mov	r0, r6
  503f24:	f751 f060 	bl	54fe8 <Ad0180e00>
  503f28:	f104 04d0 	add.w	r4, r4, #208	@ 0xd0
  503f2c:	6960      	ldr	r0, [r4, #20]
  503f2e:	f3c0 6102 	ubfx	r1, r0, #24, #3
  503f32:	9806      	ldr	r0, [sp, #24]
  503f34:	f748 f4ff 	bl	4c936 <A36d44800>
  503f38:	6960      	ldr	r0, [r4, #20]
  503f3a:	f3c0 6102 	ubfx	r1, r0, #24, #3
  503f3e:	9801      	ldr	r0, [sp, #4]
  503f40:	f748 f4f9 	bl	4c936 <A36d44800>
  503f44:	6960      	ldr	r0, [r4, #20]
  503f46:	4632      	mov	r2, r6
  503f48:	f3c0 7340 	ubfx	r3, r0, #29, #1
  503f4c:	2100      	movs	r1, #0
  503f4e:	9802      	ldr	r0, [sp, #8]
  503f50:	f757 f260 	bl	5b414 <A6410c600>
  503f54:	8820      	ldrh	r0, [r4, #0]
  503f56:	f3c0 010b 	ubfx	r1, r0, #0, #12
  503f5a:	9802      	ldr	r0, [sp, #8]
  503f5c:	f757 f26d 	bl	5b43a <A456c2800>
  503f60:	2300      	movs	r3, #0
  503f62:	4632      	mov	r2, r6
  503f64:	2101      	movs	r1, #1
  503f66:	9803      	ldr	r0, [sp, #12]
  503f68:	f757 f254 	bl	5b414 <A6410c600>
  503f6c:	8820      	ldrh	r0, [r4, #0]
  503f6e:	f3c0 010b 	ubfx	r1, r0, #0, #12
  503f72:	9803      	ldr	r0, [sp, #12]
  503f74:	f757 f261 	bl	5b43a <A456c2800>
  503f78:	79e0      	ldrb	r0, [r4, #7]
  503f7a:	f1a4 04d0 	sub.w	r4, r4, #208	@ 0xd0
  503f7e:	f770 f73e 	bl	74dfe <Abbd40000>
  503f82:	f89b 1038 	ldrb.w	r1, [fp, #56]	@ 0x38
  503f86:	2902      	cmp	r1, #2
  503f88:	d003      	beq.n	503f92 <dhmsco_linkUp_replace+0x1c6>
  503f8a:	f890 0133 	ldrb.w	r0, [r0, #307]	@ 0x133
  503f8e:	0780      	lsls	r0, r0, #30
  503f90:	d52c      	bpl.n	503fec <dhmsco_linkUp_replace+0x220>
  503f92:	f8b4 70ba 	ldrh.w	r7, [r4, #186]	@ 0xba
  503f96:	2100      	movs	r1, #0
  503f98:	fb07 f708 	mul.w	r7, r7, r8
  503f9c:	4620      	mov	r0, r4
  503f9e:	f730 f0db 	bl	34158 <A004253c0>
  503fa2:	4603      	mov	r3, r0
  503fa4:	9700      	str	r7, [sp, #0]
  503fa6:	682a      	ldr	r2, [r5, #0]
  503fa8:	2102      	movs	r1, #2
  503faa:	4628      	mov	r0, r5
  503fac:	f74f f476 	bl	5389c <A5be3a7a0>
  503fb0:	e9dd 1202 	ldrd	r1, r2, [sp, #8]
  503fb4:	4628      	mov	r0, r5
  503fb6:	f74f f4db 	bl	53970 <A9bebcc00>
  503fba:	9802      	ldr	r0, [sp, #8]
  503fbc:	f757 f23f 	bl	5b43e <Aea46c200>
  503fc0:	4601      	mov	r1, r0
  503fc2:	4628      	mov	r0, r5
  503fc4:	f750 f2fe 	bl	545c4 <A6fd48000>
  503fc8:	2101      	movs	r1, #1
  503fca:	4620      	mov	r0, r4
  503fcc:	f730 f0c4 	bl	34158 <A004253c0>
  503fd0:	4603      	mov	r3, r0
  503fd2:	9700      	str	r7, [sp, #0]
  503fd4:	4648      	mov	r0, r9
  503fd6:	f8d9 2000 	ldr.w	r2, [r9]
  503fda:	2101      	movs	r1, #1
  503fdc:	f74f f45e 	bl	5389c <A5be3a7a0>
  503fe0:	4648      	mov	r0, r9
  503fe2:	9a01      	ldr	r2, [sp, #4]
  503fe4:	9906      	ldr	r1, [sp, #24]
  503fe6:	f74f f4c3 	bl	53970 <A9bebcc00>
  503fea:	e06b      	b.n	5040c4 <dhmsco_linkUp_replace+0x2f8>
  503fec:	f8b4 70ba 	ldrh.w	r7, [r4, #186]	@ 0xba
  503ff0:	2100      	movs	r1, #0
  503ff2:	fb07 f708 	mul.w	r7, r7, r8
  503ff6:	4620      	mov	r0, r4
  503ff8:	f730 f0ae 	bl	34158 <A004253c0>
  503ffc:	4603      	mov	r3, r0
  503ffe:	9700      	str	r7, [sp, #0]
  504000:	682a      	ldr	r2, [r5, #0]
  504002:	2102      	movs	r1, #2
  504004:	4628      	mov	r0, r5
  504006:	f74f f449 	bl	5389c <A5be3a7a0>
  50400a:	f894 00c3 	ldrb.w	r0, [r4, #195]	@ 0xc3
  50400e:	2803      	cmp	r0, #3
  504010:	d109      	bne.n	504026 <dhmsco_linkUp_replace+0x25a>
  504012:	f751 f52f 	bl	55a74 <Ad7a9be00>
  504016:	b130      	cbz	r0, 504026 <dhmsco_linkUp_replace+0x25a>
  504018:	4630      	mov	r0, r6
  50401a:	f750 f52b 	bl	54a74 <Ad910a400>
  50401e:	4602      	mov	r2, r0
  504020:	4628      	mov	r0, r5
  504022:	9902      	ldr	r1, [sp, #8]
  504024:	e002      	b.n	50402c <dhmsco_linkUp_replace+0x260>
  504026:	e9dd 2101 	ldrd	r2, r1, [sp, #4]
  50402a:	4628      	mov	r0, r5
  50402c:	f74f f4a0 	bl	53970 <A9bebcc00>
  504030:	9802      	ldr	r0, [sp, #8]
  504032:	f757 f204 	bl	5b43e <Aea46c200>
  504036:	4601      	mov	r1, r0
  504038:	4628      	mov	r0, r5
  50403a:	f750 f2c3 	bl	545c4 <A6fd48000>
  50403e:	4844      	ldr	r0, [pc, #272]	@ (504150 <dhmsco_linkUp_replace+0x384>)
  504040:	f890 11d9 	ldrb.w	r1, [r0, #473]	@ 0x1d9
  504044:	2001      	movs	r0, #1
  504046:	40b0      	lsls	r0, r6
  504048:	4201      	tst	r1, r0
  50404a:	d105      	bne.n	504058 <dhmsco_linkUp_replace+0x28c>
  50404c:	f8b4 20ba 	ldrh.w	r2, [r4, #186]	@ 0xba
  504050:	4631      	mov	r1, r6
  504052:	9802      	ldr	r0, [sp, #8]
  504054:	f756 f37c 	bl	5a750 <A4854f600>
  504058:	9805      	ldr	r0, [sp, #20]
  50405a:	b138      	cbz	r0, 50406c <dhmsco_linkUp_replace+0x2a0>
  50405c:	6b28      	ldr	r0, [r5, #48]	@ 0x30
  50405e:	f88d 0000 	strb.w	r0, [sp]
  504062:	2201      	movs	r2, #1
  504064:	4669      	mov	r1, sp
  504066:	4628      	mov	r0, r5
  504068:	f750 f22e 	bl	544c8 <A7f9da800>
  50406c:	f8b4 70b8 	ldrh.w	r7, [r4, #184]	@ 0xb8
  504070:	2101      	movs	r1, #1
  504072:	fb07 f708 	mul.w	r7, r7, r8
  504076:	4620      	mov	r0, r4
  504078:	f730 f06e 	bl	34158 <A004253c0>
  50407c:	4603      	mov	r3, r0
  50407e:	9700      	str	r7, [sp, #0]
  504080:	4648      	mov	r0, r9
  504082:	f8d9 2000 	ldr.w	r2, [r9]
  504086:	2101      	movs	r1, #1
  504088:	f74f f408 	bl	5389c <A5be3a7a0>
  50408c:	f894 00c3 	ldrb.w	r0, [r4, #195]	@ 0xc3
  504090:	2803      	cmp	r0, #3
  504092:	d108      	bne.n	5040a6 <dhmsco_linkUp_replace+0x2da>
  504094:	f751 f4ee 	bl	55a74 <Ad7a9be00>
  504098:	b128      	cbz	r0, 5040a6 <dhmsco_linkUp_replace+0x2da>
  50409a:	4630      	mov	r0, r6
  50409c:	f750 f4ed 	bl	54a7a <A1eba6800>
  5040a0:	4601      	mov	r1, r0
  5040a2:	9a03      	ldr	r2, [sp, #12]
  5040a4:	e001      	b.n	5040aa <dhmsco_linkUp_replace+0x2de>
  5040a6:	9a03      	ldr	r2, [sp, #12]
  5040a8:	9906      	ldr	r1, [sp, #24]
  5040aa:	4648      	mov	r0, r9
  5040ac:	f74f f460 	bl	53970 <A9bebcc00>
  5040b0:	9804      	ldr	r0, [sp, #16]
  5040b2:	b138      	cbz	r0, 5040c4 <dhmsco_linkUp_replace+0x2f8>
  5040b4:	6b28      	ldr	r0, [r5, #48]	@ 0x30
  5040b6:	f88d 0000 	strb.w	r0, [sp]
  5040ba:	2201      	movs	r2, #1
  5040bc:	4669      	mov	r1, sp
  5040be:	4648      	mov	r0, r9
  5040c0:	f74f f7e2 	bl	54088 <A54dd0800>
  5040c4:	4823      	ldr	r0, [pc, #140]	@ (504154 <dhmsco_linkUp_replace+0x388>)
  5040c6:	6800      	ldr	r0, [r0, #0]
  5040c8:	b318      	cbz	r0, 504112 <dhmsco_linkUp_replace+0x346>
  5040ca:	f751 f4d3 	bl	55a74 <Ad7a9be00>
  5040ce:	b300      	cbz	r0, 504112 <dhmsco_linkUp_replace+0x346>
  5040d0:	f8df 8084 	ldr.w	r8, [pc, #132]	@ 504158 <dhmsco_linkUp_replace+0x38c>
  5040d4:	2700      	movs	r7, #0
  5040d6:	f858 0026 	ldr.w	r0, [r8, r6, lsl #2]
  5040da:	b948      	cbnz	r0, 5040f0 <dhmsco_linkUp_replace+0x324>
  5040dc:	f895 0053 	ldrb.w	r0, [r5, #83]	@ 0x53
  5040e0:	211a      	movs	r1, #26
  5040e2:	fb10 f001 	smulbb	r0, r0, r1
  5040e6:	f73f f71c 	bl	43f22 <A85132000>
  5040ea:	f848 0026 	str.w	r0, [r8, r6, lsl #2]
  5040ee:	b180      	cbz	r0, 504112 <dhmsco_linkUp_replace+0x346>
  5040f0:	f855 0f10 	ldr.w	r0, [r5, #16]!
  5040f4:	4643      	mov	r3, r8
  5040f6:	e00a      	b.n	50410e <dhmsco_linkUp_replace+0x342>
  5040f8:	f853 1026 	ldr.w	r1, [r3, r6, lsl #2]
  5040fc:	eb07 0287 	add.w	r2, r7, r7, lsl #2
  504100:	eb02 02c7 	add.w	r2, r2, r7, lsl #3
  504104:	eb01 0142 	add.w	r1, r1, r2, lsl #1
  504108:	60c1      	str	r1, [r0, #12]
  50410a:	6800      	ldr	r0, [r0, #0]
  50410c:	1c7f      	adds	r7, r7, #1
  50410e:	42a8      	cmp	r0, r5
  504110:	d1f2      	bne.n	5040f8 <dhmsco_linkUp_replace+0x32c>
  504112:	4620      	mov	r0, r4
  504114:	f756 f5c2 	bl	5ac9c <A334f3800>
  504118:	f8b4 10d2 	ldrh.w	r1, [r4, #210]	@ 0xd2
  50411c:	4630      	mov	r0, r6
  50411e:	f748 f4ba 	bl	4ca96 <A92129000>
  504122:	b007      	add	sp, #28
  504124:	2001      	movs	r0, #1
  504126:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50412a:	0000      	.short	0x0000
  50412c:	0020d0c0 	.word	0x0020d0c0
  504130:	0020d138 	.word	0x0020d138
  504134:	0020edb8 	.word	0x0020edb8
  504138:	0020ee30 	.word	0x0020ee30
  50413c:	00201040 	.word	0x00201040
  504140:	00205d3e 	.word	0x00205d3e
  504144:	002073a8 	.word	0x002073a8
  504148:	002073a4 	.word	0x002073a4
  50414c:	00206a90 	.word	0x00206a90
  504150:	0020f260 	.word	0x0020f260
  504154:	00207618 	.word	0x00207618
  504158:	0020f48c 	.word	0x0020f48c

0050415c <lm_getLmpInfoType_hook>:
  50415c:	4602      	mov	r2, r0
  50415e:	2000      	movs	r0, #0
  504160:	7811      	ldrb	r1, [r2, #0]
  504162:	0849      	lsrs	r1, r1, #1
  504164:	297f      	cmp	r1, #127	@ 0x7f
  504166:	d007      	beq.n	504178 <lm_getLmpInfoType_hook+0x1c>
  504168:	290f      	cmp	r1, #15
  50416a:	d00b      	beq.n	504184 <lm_getLmpInfoType_hook+0x28>
  50416c:	2942      	cmp	r1, #66	@ 0x42
  50416e:	d00c      	beq.n	50418a <lm_getLmpInfoType_hook+0x2e>
  504170:	2904      	cmp	r1, #4
  504172:	d100      	bne.n	504176 <lm_getLmpInfoType_hook+0x1a>
  504174:	4864      	ldr	r0, [pc, #400]	@ (504308 <lm_HandleLmpNotAcceptedPdu_patch+0x6a>)
  504176:	4770      	bx	lr
  504178:	7851      	ldrb	r1, [r2, #1]
  50417a:	2917      	cmp	r1, #23
  50417c:	d1fb      	bne.n	504176 <lm_getLmpInfoType_hook+0x1a>
  50417e:	4862      	ldr	r0, [pc, #392]	@ (504308 <lm_HandleLmpNotAcceptedPdu_patch+0x6a>)
  504180:	3810      	subs	r0, #16
  504182:	4770      	bx	lr
  504184:	4860      	ldr	r0, [pc, #384]	@ (504308 <lm_HandleLmpNotAcceptedPdu_patch+0x6a>)
  504186:	3818      	subs	r0, #24
  504188:	4770      	bx	lr
  50418a:	485f      	ldr	r0, [pc, #380]	@ (504308 <lm_HandleLmpNotAcceptedPdu_patch+0x6a>)
  50418c:	3808      	subs	r0, #8
  50418e:	4770      	bx	lr

00504190 <lm_LmpPDUNotAllowedPdu>:
  504190:	495e      	ldr	r1, [pc, #376]	@ (50430c <lm_HandleLmpNotAcceptedPdu_patch+0x6e>)
  504192:	684b      	ldr	r3, [r1, #4]
  504194:	7b1a      	ldrb	r2, [r3, #12]
  504196:	0851      	lsrs	r1, r2, #1
  504198:	297f      	cmp	r1, #127	@ 0x7f
  50419a:	d102      	bne.n	5041a2 <lm_LmpPDUNotAllowedPdu+0x12>
  50419c:	7b59      	ldrb	r1, [r3, #13]
  50419e:	f041 0180 	orr.w	r1, r1, #128	@ 0x80
  5041a2:	f3c2 0200 	ubfx	r2, r2, #0, #1
  5041a6:	2324      	movs	r3, #36	@ 0x24
  5041a8:	f76e b659 	b.w	72e5e <A74b62e00>

005041ac <lm_HandleLmpReceivedPdu_patch>:
  5041ac:	e92d 41fc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, lr}
  5041b0:	4f56      	ldr	r7, [pc, #344]	@ (50430c <lm_HandleLmpNotAcceptedPdu_patch+0x6e>)
  5041b2:	8840      	ldrh	r0, [r0, #2]
  5041b4:	6879      	ldr	r1, [r7, #4]
  5041b6:	7b09      	ldrb	r1, [r1, #12]
  5041b8:	084e      	lsrs	r6, r1, #1
  5041ba:	f770 f620 	bl	74dfe <Abbd40000>
  5041be:	4604      	mov	r4, r0
  5041c0:	6878      	ldr	r0, [r7, #4]
  5041c2:	7b42      	ldrb	r2, [r0, #13]
  5041c4:	b946      	cbnz	r6, 5041d8 <lm_HandleLmpReceivedPdu_patch+0x2c>
  5041c6:	8e21      	ldrh	r1, [r4, #48]	@ 0x30
  5041c8:	290f      	cmp	r1, #15
  5041ca:	d025      	beq.n	504218 <lm_HandleLmpReceivedPdu_patch+0x6c>
  5041cc:	f5a1 7380 	sub.w	r3, r1, #256	@ 0x100
  5041d0:	3b31      	subs	r3, #49	@ 0x31
  5041d2:	d021      	beq.n	504218 <lm_HandleLmpReceivedPdu_patch+0x6c>
  5041d4:	2a04      	cmp	r2, #4
  5041d6:	d01f      	beq.n	504218 <lm_HandleLmpReceivedPdu_patch+0x6c>
  5041d8:	300c      	adds	r0, #12
  5041da:	f76e f6a2 	bl	72f22 <A4e647800>
  5041de:	0005      	movs	r5, r0
  5041e0:	d03e      	beq.n	504260 <lm_HandleLmpReceivedPdu_patch+0xb4>
  5041e2:	f894 00f3 	ldrb.w	r0, [r4, #243]	@ 0xf3
  5041e6:	0700      	lsls	r0, r0, #28
  5041e8:	d50b      	bpl.n	504202 <lm_HandleLmpReceivedPdu_patch+0x56>
  5041ea:	79e8      	ldrb	r0, [r5, #7]
  5041ec:	07c0      	lsls	r0, r0, #31
  5041ee:	d008      	beq.n	504202 <lm_HandleLmpReceivedPdu_patch+0x56>
  5041f0:	6820      	ldr	r0, [r4, #0]
  5041f2:	f736 f2f6 	bl	3a7e2 <A2d056c00>
  5041f6:	f894 00f3 	ldrb.w	r0, [r4, #243]	@ 0xf3
  5041fa:	f020 0008 	bic.w	r0, r0, #8
  5041fe:	f884 00f3 	strb.w	r0, [r4, #243]	@ 0xf3
  504202:	4629      	mov	r1, r5
  504204:	4620      	mov	r0, r4
  504206:	f76e f6c4 	bl	72f92 <A832b1800>
  50420a:	0003      	movs	r3, r0
  50420c:	d008      	beq.n	504220 <lm_HandleLmpReceivedPdu_patch+0x74>
  50420e:	2b23      	cmp	r3, #35	@ 0x23
  504210:	d010      	beq.n	504234 <lm_HandleLmpReceivedPdu_patch+0x88>
  504212:	2b2a      	cmp	r3, #42	@ 0x2a
  504214:	d00e      	beq.n	504234 <lm_HandleLmpReceivedPdu_patch+0x88>
  504216:	e024      	b.n	504262 <lm_HandleLmpReceivedPdu_patch+0xb6>
  504218:	300c      	adds	r0, #12
  50421a:	f7ac f5b1 	bl	b0d80 <A79ede600>
  50421e:	e7de      	b.n	5041de <lm_HandleLmpReceivedPdu_patch+0x32>
  504220:	483b      	ldr	r0, [pc, #236]	@ (504310 <lm_HandleLmpNotAcceptedPdu_patch+0x72>)
  504222:	6801      	ldr	r1, [r0, #0]
  504224:	b111      	cbz	r1, 50422c <lm_HandleLmpReceivedPdu_patch+0x80>
  504226:	4620      	mov	r0, r4
  504228:	4788      	blx	r1
  50422a:	bb40      	cbnz	r0, 50427e <lm_HandleLmpReceivedPdu_patch+0xd2>
  50422c:	6829      	ldr	r1, [r5, #0]
  50422e:	4620      	mov	r0, r4
  504230:	4788      	blx	r1
  504232:	e024      	b.n	50427e <lm_HandleLmpReceivedPdu_patch+0xd2>
  504234:	69e0      	ldr	r0, [r4, #28]
  504236:	0400      	lsls	r0, r0, #16
  504238:	d513      	bpl.n	504262 <lm_HandleLmpReceivedPdu_patch+0xb6>
  50423a:	7ba0      	ldrb	r0, [r4, #14]
  50423c:	2802      	cmp	r0, #2
  50423e:	d010      	beq.n	504262 <lm_HandleLmpReceivedPdu_patch+0xb6>
  504240:	2000      	movs	r0, #0
  504242:	f8ad 0000 	strh.w	r0, [sp]
  504246:	2005      	movs	r0, #5
  504248:	f88d 0002 	strb.w	r0, [sp, #2]
  50424c:	6878      	ldr	r0, [r7, #4]
  50424e:	9001      	str	r0, [sp, #4]
  504250:	2300      	movs	r3, #0
  504252:	4a30      	ldr	r2, [pc, #192]	@ (504314 <lm_HandleLmpNotAcceptedPdu_patch+0x76>)
  504254:	4669      	mov	r1, sp
  504256:	4620      	mov	r0, r4
  504258:	f79a f2c1 	bl	9e7de <Afbe9f200>
  50425c:	e8bd 81fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, pc}
  504260:	2319      	movs	r3, #25
  504262:	2e7f      	cmp	r6, #127	@ 0x7f
  504264:	d103      	bne.n	50426e <lm_HandleLmpReceivedPdu_patch+0xc2>
  504266:	6878      	ldr	r0, [r7, #4]
  504268:	7b40      	ldrb	r0, [r0, #13]
  50426a:	f040 0680 	orr.w	r6, r0, #128	@ 0x80
  50426e:	6878      	ldr	r0, [r7, #4]
  504270:	4631      	mov	r1, r6
  504272:	7b00      	ldrb	r0, [r0, #12]
  504274:	f3c0 0200 	ubfx	r2, r0, #0, #1
  504278:	4620      	mov	r0, r4
  50427a:	f76e f5f0 	bl	72e5e <A74b62e00>
  50427e:	6878      	ldr	r0, [r7, #4]
  504280:	b002      	add	sp, #8
  504282:	4621      	mov	r1, r4
  504284:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  504288:	238f      	movs	r3, #143	@ 0x8f
  50428a:	2200      	movs	r2, #0
  50428c:	f796 b7d3 	b.w	9b236 <A890390a8>

00504290 <lm_HandleNotAcceptedKeyTypeChangePdu>:
  504290:	2a0e      	cmp	r2, #14
  504292:	d002      	beq.n	50429a <lm_HandleNotAcceptedKeyTypeChangePdu+0xa>
  504294:	2200      	movs	r2, #0
  504296:	f70d b5cc 	b.w	11e32 <Ad0287800>
  50429a:	2201      	movs	r2, #1
  50429c:	e7fb      	b.n	504296 <lm_HandleNotAcceptedKeyTypeChangePdu+0x6>

0050429e <lm_HandleLmpNotAcceptedPdu_patch>:
  50429e:	b570      	push	{r4, r5, r6, lr}
  5042a0:	4d1a      	ldr	r5, [pc, #104]	@ (50430c <lm_HandleLmpNotAcceptedPdu_patch+0x6e>)
  5042a2:	4604      	mov	r4, r0
  5042a4:	6868      	ldr	r0, [r5, #4]
  5042a6:	7b40      	ldrb	r0, [r0, #13]
  5042a8:	280e      	cmp	r0, #14
  5042aa:	d006      	beq.n	5042ba <lm_HandleLmpNotAcceptedPdu_patch+0x1c>
  5042ac:	2832      	cmp	r0, #50	@ 0x32
  5042ae:	d004      	beq.n	5042ba <lm_HandleLmpNotAcceptedPdu_patch+0x1c>
  5042b0:	4620      	mov	r0, r4
  5042b2:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  5042b6:	f76f b016 	b.w	732e6 <A7ce5f400>
  5042ba:	2100      	movs	r1, #0
  5042bc:	f76e f570 	bl	72da0 <A00665400>
  5042c0:	b190      	cbz	r0, 5042e8 <lm_HandleLmpNotAcceptedPdu_patch+0x4a>
  5042c2:	79c0      	ldrb	r0, [r0, #7]
  5042c4:	f010 0f78 	tst.w	r0, #120	@ 0x78
  5042c8:	d00e      	beq.n	5042e8 <lm_HandleLmpNotAcceptedPdu_patch+0x4a>
  5042ca:	6869      	ldr	r1, [r5, #4]
  5042cc:	69e2      	ldr	r2, [r4, #28]
  5042ce:	7b09      	ldrb	r1, [r1, #12]
  5042d0:	f3c2 32c0 	ubfx	r2, r2, #15, #1
  5042d4:	f3c1 0100 	ubfx	r1, r1, #0, #1
  5042d8:	4051      	eors	r1, r2
  5042da:	f3c0 02c3 	ubfx	r2, r0, #3, #4
  5042de:	f081 0101 	eor.w	r1, r1, #1
  5042e2:	4620      	mov	r0, r4
  5042e4:	f79a f2df 	bl	9e8a6 <Ad9e52000>
  5042e8:	6868      	ldr	r0, [r5, #4]
  5042ea:	7b41      	ldrb	r1, [r0, #13]
  5042ec:	290e      	cmp	r1, #14
  5042ee:	d007      	beq.n	504300 <lm_HandleLmpNotAcceptedPdu_patch+0x62>
  5042f0:	2932      	cmp	r1, #50	@ 0x32
  5042f2:	d108      	bne.n	504306 <lm_HandleLmpNotAcceptedPdu_patch+0x68>
  5042f4:	7b81      	ldrb	r1, [r0, #14]
  5042f6:	2232      	movs	r2, #50	@ 0x32
  5042f8:	4620      	mov	r0, r4
  5042fa:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  5042fe:	e7c7      	b.n	504290 <lm_HandleNotAcceptedKeyTypeChangePdu>
  504300:	7b81      	ldrb	r1, [r0, #14]
  504302:	220e      	movs	r2, #14
  504304:	e7f8      	b.n	5042f8 <lm_HandleLmpNotAcceptedPdu_patch+0x5a>
  504306:	bd70      	pop	{r4, r5, r6, pc}
  504308:	00508e3c 	.word	0x00508e3c
  50430c:	0020c8e4 	.word	0x0020c8e4
  504310:	002067a8 	.word	0x002067a8
  504314:	00073165 	.word	0x00073165

00504318 <_lm_SendLmpNameReq>:
  504318:	b570      	push	{r4, r5, r6, lr}
  50431a:	4604      	mov	r4, r0
  50431c:	460e      	mov	r6, r1
  50431e:	f76e f54e 	bl	72dbe <Aabb4c400>
  504322:	69e1      	ldr	r1, [r4, #28]
  504324:	4605      	mov	r5, r0
  504326:	f3c1 31c0 	ubfx	r1, r1, #15, #1
  50432a:	f101 0102 	add.w	r1, r1, #2
  50432e:	f800 1f0c 	strb.w	r1, [r0, #12]!
  504332:	7046      	strb	r6, [r0, #1]
  504334:	f894 00f7 	ldrb.w	r0, [r4, #247]	@ 0xf7
  504338:	07c0      	lsls	r0, r0, #31
  50433a:	d00d      	beq.n	504358 <_lm_SendLmpNameReq+0x40>
  50433c:	69e0      	ldr	r0, [r4, #28]
  50433e:	01c0      	lsls	r0, r0, #7
  504340:	d50a      	bpl.n	504358 <_lm_SendLmpNameReq+0x40>
  504342:	f104 013c 	add.w	r1, r4, #60	@ 0x3c
  504346:	4620      	mov	r0, r4
  504348:	f70d f4e6 	bl	11d18 <A2f4afc00>
  50434c:	f894 00f7 	ldrb.w	r0, [r4, #247]	@ 0xf7
  504350:	f020 0001 	bic.w	r0, r0, #1
  504354:	f884 00f7 	strb.w	r0, [r4, #247]	@ 0xf7
  504358:	4629      	mov	r1, r5
  50435a:	4620      	mov	r0, r4
  50435c:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  504360:	f712 b50a 	b.w	16d78 <A16954400>

00504364 <_lm_HandleLmpVersionReqPdu>:
  504364:	b570      	push	{r4, r5, r6, lr}
  504366:	4604      	mov	r4, r0
  504368:	f76e f529 	bl	72dbe <Aabb4c400>
  50436c:	4606      	mov	r6, r0
  50436e:	f100 050c 	add.w	r5, r0, #12
  504372:	4820      	ldr	r0, [pc, #128]	@ (5043f4 <lm_SendLmpVersionReq_patch+0x36>)
  504374:	6841      	ldr	r1, [r0, #4]
  504376:	7b09      	ldrb	r1, [r1, #12]
  504378:	f3c1 0100 	ubfx	r1, r1, #0, #1
  50437c:	f041 014c 	orr.w	r1, r1, #76	@ 0x4c
  504380:	7029      	strb	r1, [r5, #0]
  504382:	6841      	ldr	r1, [r0, #4]
  504384:	7b49      	ldrb	r1, [r1, #13]
  504386:	73e1      	strb	r1, [r4, #15]
  504388:	6840      	ldr	r0, [r0, #4]
  50438a:	89c1      	ldrh	r1, [r0, #14]
  50438c:	8621      	strh	r1, [r4, #48]	@ 0x30
  50438e:	8a00      	ldrh	r0, [r0, #16]
  504390:	8660      	strh	r0, [r4, #50]	@ 0x32
  504392:	69e0      	ldr	r0, [r4, #28]
  504394:	f040 7000 	orr.w	r0, r0, #33554432	@ 0x2000000
  504398:	61e0      	str	r0, [r4, #28]
  50439a:	f770 f730 	bl	751fe <A6e5cdc00>
  50439e:	7068      	strb	r0, [r5, #1]
  5043a0:	4815      	ldr	r0, [pc, #84]	@ (5043f8 <lm_SendLmpVersionReq_patch+0x3a>)
  5043a2:	8800      	ldrh	r0, [r0, #0]
  5043a4:	8068      	strh	r0, [r5, #2]
  5043a6:	4815      	ldr	r0, [pc, #84]	@ (5043fc <lm_SendLmpVersionReq_patch+0x3e>)
  5043a8:	8b00      	ldrh	r0, [r0, #24]
  5043aa:	80a8      	strh	r0, [r5, #4]
  5043ac:	4620      	mov	r0, r4
  5043ae:	f7a3 f535 	bl	a7e1c <A3a736e00>
  5043b2:	4631      	mov	r1, r6
  5043b4:	4620      	mov	r0, r4
  5043b6:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  5043ba:	f712 b4dd 	b.w	16d78 <A16954400>

005043be <lm_SendLmpVersionReq_patch>:
  5043be:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  5043c2:	4607      	mov	r7, r0
  5043c4:	460e      	mov	r6, r1
  5043c6:	f76e f4fa 	bl	72dbe <Aabb4c400>
  5043ca:	4605      	mov	r5, r0
  5043cc:	f100 040c 	add.w	r4, r0, #12
  5043d0:	f046 004a 	orr.w	r0, r6, #74	@ 0x4a
  5043d4:	7020      	strb	r0, [r4, #0]
  5043d6:	f770 f712 	bl	751fe <A6e5cdc00>
  5043da:	7060      	strb	r0, [r4, #1]
  5043dc:	4806      	ldr	r0, [pc, #24]	@ (5043f8 <lm_SendLmpVersionReq_patch+0x3a>)
  5043de:	4629      	mov	r1, r5
  5043e0:	8800      	ldrh	r0, [r0, #0]
  5043e2:	8060      	strh	r0, [r4, #2]
  5043e4:	4805      	ldr	r0, [pc, #20]	@ (5043fc <lm_SendLmpVersionReq_patch+0x3e>)
  5043e6:	8b00      	ldrh	r0, [r0, #24]
  5043e8:	80a0      	strh	r0, [r4, #4]
  5043ea:	4638      	mov	r0, r7
  5043ec:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  5043f0:	f712 b4c2 	b.w	16d78 <A16954400>
  5043f4:	0020c8e4 	.word	0x0020c8e4
  5043f8:	002111cc 	.word	0x002111cc
  5043fc:	00200f24 	.word	0x00200f24

00504400 <_aclTaskFsmSetup_patch>:
  504400:	4857      	ldr	r0, [pc, #348]	@ (504560 <__aclTaskSetPriority+0x10c>)
  504402:	7cc0      	ldrb	r0, [r0, #19]
  504404:	06c0      	lsls	r0, r0, #27
  504406:	d502      	bpl.n	50440e <_aclTaskFsmSetup_patch+0xe>
  504408:	4956      	ldr	r1, [pc, #344]	@ (504564 <__aclTaskSetPriority+0x110>)
  50440a:	2001      	movs	r0, #1
  50440c:	6008      	str	r0, [r1, #0]
  50440e:	4770      	bx	lr

00504410 <_aclTaskLimitPriority>:
  504410:	b570      	push	{r4, r5, r6, lr}
  504412:	4d55      	ldr	r5, [pc, #340]	@ (504568 <__aclTaskSetPriority+0x114>)
  504414:	4604      	mov	r4, r0
  504416:	6828      	ldr	r0, [r5, #0]
  504418:	f890 00a4 	ldrb.w	r0, [r0, #164]	@ 0xa4
  50441c:	f770 f4ef 	bl	74dfe <Abbd40000>
  504420:	6829      	ldr	r1, [r5, #0]
  504422:	b1a9      	cbz	r1, 504450 <_aclTaskLimitPriority+0x40>
  504424:	f891 1119 	ldrb.w	r1, [r1, #281]	@ 0x119
  504428:	b991      	cbnz	r1, 504450 <_aclTaskLimitPriority+0x40>
  50442a:	69c0      	ldr	r0, [r0, #28]
  50442c:	0400      	lsls	r0, r0, #16
  50442e:	d50f      	bpl.n	504450 <_aclTaskLimitPriority+0x40>
  504430:	f73d f2a1 	bl	41976 <A1dc09800>
  504434:	b160      	cbz	r0, 504450 <_aclTaskLimitPriority+0x40>
  504436:	4d4d      	ldr	r5, [pc, #308]	@ (50456c <__aclTaskSetPriority+0x118>)
  504438:	7929      	ldrb	r1, [r5, #4]
  50443a:	42a1      	cmp	r1, r4
  50443c:	d808      	bhi.n	504450 <_aclTaskLimitPriority+0x40>
  50443e:	f74f f015 	bl	5346c <A2be28000>
  504442:	b120      	cbz	r0, 50444e <_aclTaskLimitPriority+0x3e>
  504444:	f754 f012 	bl	5846c <Acba30400>
  504448:	b108      	cbz	r0, 50444e <_aclTaskLimitPriority+0x3e>
  50444a:	792c      	ldrb	r4, [r5, #4]
  50444c:	e000      	b.n	504450 <_aclTaskLimitPriority+0x40>
  50444e:	78ec      	ldrb	r4, [r5, #3]
  504450:	4620      	mov	r0, r4
  504452:	bd70      	pop	{r4, r5, r6, pc}

00504454 <__aclTaskSetPriority>:
  504454:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  504458:	4c43      	ldr	r4, [pc, #268]	@ (504568 <__aclTaskSetPriority+0x114>)
  50445a:	f04f 0800 	mov.w	r8, #0
  50445e:	6821      	ldr	r1, [r4, #0]
  504460:	68a0      	ldr	r0, [r4, #8]
  504462:	4281      	cmp	r1, r0
  504464:	d004      	beq.n	504470 <__aclTaskSetPriority+0x1c>
  504466:	f884 803d 	strb.w	r8, [r4, #61]	@ 0x3d
  50446a:	f884 803e 	strb.w	r8, [r4, #62]	@ 0x3e
  50446e:	60a1      	str	r1, [r4, #8]
  504470:	4a3d      	ldr	r2, [pc, #244]	@ (504568 <__aclTaskSetPriority+0x114>)
  504472:	f891 0119 	ldrb.w	r0, [r1, #281]	@ 0x119
  504476:	f8df 90f4 	ldr.w	r9, [pc, #244]	@ 50456c <__aclTaskSetPriority+0x118>
  50447a:	6812      	ldr	r2, [r2, #0]
  50447c:	f892 2111 	ldrb.w	r2, [r2, #273]	@ 0x111
  504480:	b380      	cbz	r0, 5044e4 <__aclTaskSetPriority+0x90>
  504482:	483b      	ldr	r0, [pc, #236]	@ (504570 <__aclTaskSetPriority+0x11c>)
  504484:	4b3c      	ldr	r3, [pc, #240]	@ (504578 <__aclTaskSetPriority+0x124>)
  504486:	4d3d      	ldr	r5, [pc, #244]	@ (50457c <__aclTaskSetPriority+0x128>)
  504488:	7807      	ldrb	r7, [r0, #0]
  50448a:	483a      	ldr	r0, [pc, #232]	@ (504574 <__aclTaskSetPriority+0x120>)
  50448c:	f894 603d 	ldrb.w	r6, [r4, #61]	@ 0x3d
  504490:	681b      	ldr	r3, [r3, #0]
  504492:	6800      	ldr	r0, [r0, #0]
  504494:	682d      	ldr	r5, [r5, #0]
  504496:	42be      	cmp	r6, r7
  504498:	d214      	bcs.n	5044c4 <__aclTaskSetPriority+0x70>
  50449a:	b96a      	cbnz	r2, 5044b8 <__aclTaskSetPriority+0x64>
  50449c:	f8d1 70f0 	ldr.w	r7, [r1, #240]	@ 0xf0
  5044a0:	4207      	tst	r7, r0
  5044a2:	d004      	beq.n	5044ae <__aclTaskSetPriority+0x5a>
  5044a4:	f891 c090 	ldrb.w	ip, [r1, #144]	@ 0x90
  5044a8:	ea5f 6c0c 	movs.w	ip, ip, lsl #24
  5044ac:	d404      	bmi.n	5044b8 <__aclTaskSetPriority+0x64>
  5044ae:	ea43 0c05 	orr.w	ip, r3, r5
  5044b2:	ea17 0f0c 	tst.w	r7, ip
  5044b6:	d005      	beq.n	5044c4 <__aclTaskSetPriority+0x70>
  5044b8:	1c76      	adds	r6, r6, #1
  5044ba:	f884 603d 	strb.w	r6, [r4, #61]	@ 0x3d
  5044be:	f899 5002 	ldrb.w	r5, [r9, #2]
  5044c2:	e015      	b.n	5044f0 <__aclTaskSetPriority+0x9c>
  5044c4:	f8d1 60f0 	ldr.w	r6, [r1, #240]	@ 0xf0
  5044c8:	4318      	orrs	r0, r3
  5044ca:	4328      	orrs	r0, r5
  5044cc:	4206      	tst	r6, r0
  5044ce:	d009      	beq.n	5044e4 <__aclTaskSetPriority+0x90>
  5044d0:	f894 003e 	ldrb.w	r0, [r4, #62]	@ 0x3e
  5044d4:	4b2a      	ldr	r3, [pc, #168]	@ (504580 <__aclTaskSetPriority+0x12c>)
  5044d6:	1c40      	adds	r0, r0, #1
  5044d8:	b2c0      	uxtb	r0, r0
  5044da:	f884 003e 	strb.w	r0, [r4, #62]	@ 0x3e
  5044de:	781b      	ldrb	r3, [r3, #0]
  5044e0:	4298      	cmp	r0, r3
  5044e2:	d303      	bcc.n	5044ec <__aclTaskSetPriority+0x98>
  5044e4:	f884 803d 	strb.w	r8, [r4, #61]	@ 0x3d
  5044e8:	f884 803e 	strb.w	r8, [r4, #62]	@ 0x3e
  5044ec:	f899 5001 	ldrb.w	r5, [r9, #1]
  5044f0:	b122      	cbz	r2, 5044fc <__aclTaskSetPriority+0xa8>
  5044f2:	f819 0002 	ldrb.w	r0, [r9, r2]
  5044f6:	42a8      	cmp	r0, r5
  5044f8:	d900      	bls.n	5044fc <__aclTaskSetPriority+0xa8>
  5044fa:	4605      	mov	r5, r0
  5044fc:	f8d1 00e8 	ldr.w	r0, [r1, #232]	@ 0xe8
  504500:	1c40      	adds	r0, r0, #1
  504502:	d015      	beq.n	504530 <__aclTaskSetPriority+0xdc>
  504504:	7b88      	ldrb	r0, [r1, #14]
  504506:	f776 f5fb 	bl	7b100 <Ad42b1000>
  50450a:	6821      	ldr	r1, [r4, #0]
  50450c:	f8d1 10e8 	ldr.w	r1, [r1, #232]	@ 0xe8
  504510:	f776 f589 	bl	7b026 <Ad1eba400>
  504514:	2800      	cmp	r0, #0
  504516:	db05      	blt.n	504524 <__aclTaskSetPriority+0xd0>
  504518:	6821      	ldr	r1, [r4, #0]
  50451a:	f04f 30ff 	mov.w	r0, #4294967295
  50451e:	f8c1 00e8 	str.w	r0, [r1, #232]	@ 0xe8
  504522:	e005      	b.n	504530 <__aclTaskSetPriority+0xdc>
  504524:	6820      	ldr	r0, [r4, #0]
  504526:	f890 012b 	ldrb.w	r0, [r0, #299]	@ 0x12b
  50452a:	42a8      	cmp	r0, r5
  50452c:	d900      	bls.n	504530 <__aclTaskSetPriority+0xdc>
  50452e:	4605      	mov	r5, r0
  504530:	2d47      	cmp	r5, #71	@ 0x47
  504532:	d109      	bne.n	504548 <__aclTaskSetPriority+0xf4>
  504534:	4813      	ldr	r0, [pc, #76]	@ (504584 <__aclTaskSetPriority+0x130>)
  504536:	7800      	ldrb	r0, [r0, #0]
  504538:	b130      	cbz	r0, 504548 <__aclTaskSetPriority+0xf4>
  50453a:	6820      	ldr	r0, [r4, #0]
  50453c:	f890 00a4 	ldrb.w	r0, [r0, #164]	@ 0xa4
  504540:	f713 f2f4 	bl	17b2c <A6d685300>
  504544:	b100      	cbz	r0, 504548 <__aclTaskSetPriority+0xf4>
  504546:	2511      	movs	r5, #17
  504548:	4628      	mov	r0, r5
  50454a:	f7ff ff61 	bl	504410 <_aclTaskLimitPriority>
  50454e:	6821      	ldr	r1, [r4, #0]
  504550:	7488      	strb	r0, [r1, #18]
  504552:	480d      	ldr	r0, [pc, #52]	@ (504588 <__aclTaskSetPriority+0x134>)
  504554:	7800      	ldrb	r0, [r0, #0]
  504556:	f884 003c 	strb.w	r0, [r4, #60]	@ 0x3c
  50455a:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  50455e:	0000      	.short	0x0000
  504560:	00201040 	.word	0x00201040
  504564:	003192b0 	.word	0x003192b0
  504568:	0020250c 	.word	0x0020250c
  50456c:	002024d0 	.word	0x002024d0
  504570:	00206803 	.word	0x00206803
  504574:	002026c0 	.word	0x002026c0
  504578:	00202ce4 	.word	0x00202ce4
  50457c:	002024cc 	.word	0x002024cc
  504580:	00206804 	.word	0x00206804
  504584:	00206805 	.word	0x00206805
  504588:	002024c5 	.word	0x002024c5

0050458c <_lm_sam_HandleLmpSamDefineMapAcceptedPdu>:
  50458c:	b570      	push	{r4, r5, r6, lr}
  50458e:	0005      	movs	r5, r0
  504590:	d014      	beq.n	5045bc <_lm_sam_HandleLmpSamDefineMapAcceptedPdu+0x30>
  504592:	48f5      	ldr	r0, [pc, #980]	@ (504968 <_lm_sam_ProcessSam+0x162>)
  504594:	7800      	ldrb	r0, [r0, #0]
  504596:	2800      	cmp	r0, #0
  504598:	d010      	beq.n	5045bc <_lm_sam_HandleLmpSamDefineMapAcceptedPdu+0x30>
  50459a:	6828      	ldr	r0, [r5, #0]
  50459c:	f794 f11d 	bl	987da <Adce78e80>
  5045a0:	0004      	movs	r4, r0
  5045a2:	d00b      	beq.n	5045bc <_lm_sam_HandleLmpSamDefineMapAcceptedPdu+0x30>
  5045a4:	7a20      	ldrb	r0, [r4, #8]
  5045a6:	2804      	cmp	r0, #4
  5045a8:	d108      	bne.n	5045bc <_lm_sam_HandleLmpSamDefineMapAcceptedPdu+0x30>
  5045aa:	48f0      	ldr	r0, [pc, #960]	@ (50496c <_lm_sam_ProcessSam+0x166>)
  5045ac:	6800      	ldr	r0, [r0, #0]
  5045ae:	f890 1039 	ldrb.w	r1, [r0, #57]	@ 0x39
  5045b2:	4628      	mov	r0, r5
  5045b4:	f794 f1d9 	bl	9896a <Aaa1d2400>
  5045b8:	2005      	movs	r0, #5
  5045ba:	7220      	strb	r0, [r4, #8]
  5045bc:	bd70      	pop	{r4, r5, r6, pc}

005045be <lm_sam_InitiateSamNegotiations_Process>:
  5045be:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  5045c2:	b08e      	sub	sp, #56	@ 0x38
  5045c4:	ea5f 0800 	movs.w	r8, r0
  5045c8:	d02d      	beq.n	504626 <lm_sam_InitiateSamNegotiations_Process+0x68>
  5045ca:	f8d8 0000 	ldr.w	r0, [r8]
  5045ce:	f794 f104 	bl	987da <Adce78e80>
  5045d2:	4605      	mov	r5, r0
  5045d4:	f77a f36d 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  5045d8:	4fe5      	ldr	r7, [pc, #916]	@ (504970 <_lm_sam_ProcessSam+0x16a>)
  5045da:	78b9      	ldrb	r1, [r7, #2]
  5045dc:	2901      	cmp	r1, #1
  5045de:	d024      	beq.n	50462a <lm_sam_InitiateSamNegotiations_Process+0x6c>
  5045e0:	78fb      	ldrb	r3, [r7, #3]
  5045e2:	b313      	cbz	r3, 50462a <lm_sam_InitiateSamNegotiations_Process+0x6c>
  5045e4:	7839      	ldrb	r1, [r7, #0]
  5045e6:	1d3a      	adds	r2, r7, #4
  5045e8:	1e5b      	subs	r3, r3, #1
  5045ea:	5c54      	ldrb	r4, [r2, r1]
  5045ec:	1c49      	adds	r1, r1, #1
  5045ee:	b2c9      	uxtb	r1, r1
  5045f0:	2206      	movs	r2, #6
  5045f2:	fbb1 f6f2 	udiv	r6, r1, r2
  5045f6:	fb02 1116 	mls	r1, r2, r6, r1
  5045fa:	7039      	strb	r1, [r7, #0]
  5045fc:	70fb      	strb	r3, [r7, #3]
  5045fe:	2601      	movs	r6, #1
  504600:	70be      	strb	r6, [r7, #2]
  504602:	f77a f35a 	bl	7ecba <_tx_v7m_set_int>
  504606:	48d9      	ldr	r0, [pc, #868]	@ (50496c <_lm_sam_ProcessSam+0x166>)
  504608:	6807      	ldr	r7, [r0, #0]
  50460a:	f887 4039 	strb.w	r4, [r7, #57]	@ 0x39
  50460e:	7a28      	ldrb	r0, [r5, #8]
  504610:	b170      	cbz	r0, 504630 <lm_sam_InitiateSamNegotiations_Process+0x72>
  504612:	4621      	mov	r1, r4
  504614:	4640      	mov	r0, r8
  504616:	f794 f285 	bl	98b24 <A2e7b7200>
  50461a:	2004      	movs	r0, #4
  50461c:	7228      	strb	r0, [r5, #8]
  50461e:	2001      	movs	r0, #1
  504620:	b00e      	add	sp, #56	@ 0x38
  504622:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  504626:	2000      	movs	r0, #0
  504628:	e7fa      	b.n	504620 <lm_sam_InitiateSamNegotiations_Process+0x62>
  50462a:	f77a f346 	bl	7ecba <_tx_v7m_set_int>
  50462e:	e7fa      	b.n	504626 <lm_sam_InitiateSamNegotiations_Process+0x68>
  504630:	2138      	movs	r1, #56	@ 0x38
  504632:	4668      	mov	r0, sp
  504634:	f77a f347 	bl	7ecc6 <A94053a00>
  504638:	eb04 00c4 	add.w	r0, r4, r4, lsl #3
  50463c:	eb00 0040 	add.w	r0, r0, r0, lsl #1
  504640:	eb07 0040 	add.w	r0, r7, r0, lsl #1
  504644:	f880 603d 	strb.w	r6, [r0, #61]	@ 0x3d
  504648:	4668      	mov	r0, sp
  50464a:	f794 f1c1 	bl	989d0 <Afa049d00>
  50464e:	4640      	mov	r0, r8
  504650:	f794 f152 	bl	988f8 <A3d6a1400>
  504654:	e7e3      	b.n	50461e <lm_sam_InitiateSamNegotiations_Process+0x60>

00504656 <lm_sam_InitiateSamNegotiations_QueueEmpty>:
  504656:	b510      	push	{r4, lr}
  504658:	f77a f32b 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  50465c:	49c4      	ldr	r1, [pc, #784]	@ (504970 <_lm_sam_ProcessSam+0x16a>)
  50465e:	78c9      	ldrb	r1, [r1, #3]
  504660:	b121      	cbz	r1, 50466c <lm_sam_InitiateSamNegotiations_QueueEmpty+0x16>
  504662:	2400      	movs	r4, #0
  504664:	f77a f329 	bl	7ecba <_tx_v7m_set_int>
  504668:	4620      	mov	r0, r4
  50466a:	bd10      	pop	{r4, pc}
  50466c:	2401      	movs	r4, #1
  50466e:	e7f9      	b.n	504664 <lm_sam_InitiateSamNegotiations_QueueEmpty+0xe>

00504670 <lm_sam_HandleLmpSamSwitchAcceptedPdu_patch>:
  504670:	b570      	push	{r4, r5, r6, lr}
  504672:	4605      	mov	r5, r0
  504674:	f77a f31d 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  504678:	4abd      	ldr	r2, [pc, #756]	@ (504970 <_lm_sam_ProcessSam+0x16a>)
  50467a:	2100      	movs	r1, #0
  50467c:	7091      	strb	r1, [r2, #2]
  50467e:	f77a f31c 	bl	7ecba <_tx_v7m_set_int>
  504682:	2d00      	cmp	r5, #0
  504684:	d024      	beq.n	5046d0 <lm_sam_HandleLmpSamSwitchAcceptedPdu_patch+0x60>
  504686:	48b8      	ldr	r0, [pc, #736]	@ (504968 <_lm_sam_ProcessSam+0x162>)
  504688:	7800      	ldrb	r0, [r0, #0]
  50468a:	2800      	cmp	r0, #0
  50468c:	d020      	beq.n	5046d0 <lm_sam_HandleLmpSamSwitchAcceptedPdu_patch+0x60>
  50468e:	6828      	ldr	r0, [r5, #0]
  504690:	f794 f0a3 	bl	987da <Adce78e80>
  504694:	0004      	movs	r4, r0
  504696:	d01b      	beq.n	5046d0 <lm_sam_HandleLmpSamSwitchAcceptedPdu_patch+0x60>
  504698:	f7ff ffdd 	bl	504656 <lm_sam_InitiateSamNegotiations_QueueEmpty>
  50469c:	2801      	cmp	r0, #1
  50469e:	d006      	beq.n	5046ae <lm_sam_HandleLmpSamSwitchAcceptedPdu_patch+0x3e>
  5046a0:	4628      	mov	r0, r5
  5046a2:	f794 f456 	bl	98f52 <A08a15600>
  5046a6:	4628      	mov	r0, r5
  5046a8:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  5046ac:	e787      	b.n	5045be <lm_sam_InitiateSamNegotiations_Process>
  5046ae:	7a20      	ldrb	r0, [r4, #8]
  5046b0:	2805      	cmp	r0, #5
  5046b2:	d003      	beq.n	5046bc <lm_sam_HandleLmpSamSwitchAcceptedPdu_patch+0x4c>
  5046b4:	48af      	ldr	r0, [pc, #700]	@ (504974 <_lm_sam_ProcessSam+0x16e>)
  5046b6:	7800      	ldrb	r0, [r0, #0]
  5046b8:	2801      	cmp	r0, #1
  5046ba:	d109      	bne.n	5046d0 <lm_sam_HandleLmpSamSwitchAcceptedPdu_patch+0x60>
  5046bc:	6821      	ldr	r1, [r4, #0]
  5046be:	2201      	movs	r2, #1
  5046c0:	4628      	mov	r0, r5
  5046c2:	f797 f1ee 	bl	9baa2 <A72864400>
  5046c6:	2006      	movs	r0, #6
  5046c8:	7220      	strb	r0, [r4, #8]
  5046ca:	2001      	movs	r0, #1
  5046cc:	7260      	strb	r0, [r4, #9]
  5046ce:	75a0      	strb	r0, [r4, #22]
  5046d0:	bd70      	pop	{r4, r5, r6, pc}

005046d2 <lm_sam_insertSamNegotiationQueue>:
  5046d2:	b570      	push	{r4, r5, r6, lr}
  5046d4:	4604      	mov	r4, r0
  5046d6:	f77a f2ec 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  5046da:	4da5      	ldr	r5, [pc, #660]	@ (504970 <_lm_sam_ProcessSam+0x16a>)
  5046dc:	78e9      	ldrb	r1, [r5, #3]
  5046de:	2906      	cmp	r1, #6
  5046e0:	d20c      	bcs.n	5046fc <lm_sam_insertSamNegotiationQueue+0x2a>
  5046e2:	786a      	ldrb	r2, [r5, #1]
  5046e4:	1d2b      	adds	r3, r5, #4
  5046e6:	549c      	strb	r4, [r3, r2]
  5046e8:	1c52      	adds	r2, r2, #1
  5046ea:	2306      	movs	r3, #6
  5046ec:	b2d2      	uxtb	r2, r2
  5046ee:	fbb2 f4f3 	udiv	r4, r2, r3
  5046f2:	fb03 2214 	mls	r2, r3, r4, r2
  5046f6:	706a      	strb	r2, [r5, #1]
  5046f8:	1c49      	adds	r1, r1, #1
  5046fa:	70e9      	strb	r1, [r5, #3]
  5046fc:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  504700:	f77a b2db 	b.w	7ecba <_tx_v7m_set_int>

00504704 <lm_sam_ResetAll_patch>:
  504704:	499a      	ldr	r1, [pc, #616]	@ (504970 <_lm_sam_ProcessSam+0x16a>)
  504706:	2000      	movs	r0, #0
  504708:	7008      	strb	r0, [r1, #0]
  50470a:	7048      	strb	r0, [r1, #1]
  50470c:	70c8      	strb	r0, [r1, #3]
  50470e:	7088      	strb	r0, [r1, #2]
  504710:	6048      	str	r0, [r1, #4]
  504712:	8108      	strh	r0, [r1, #8]
  504714:	4770      	bx	lr

00504716 <_lm_sam_HandleLmpSamSwitch>:
  504716:	e92d 43f8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
  50471a:	4f97      	ldr	r7, [pc, #604]	@ (504978 <_lm_sam_ProcessSam+0x172>)
  50471c:	0005      	movs	r5, r0
  50471e:	6878      	ldr	r0, [r7, #4]
  504720:	7b86      	ldrb	r6, [r0, #14]
  504722:	d04b      	beq.n	5047bc <_lm_sam_HandleLmpSamSwitch+0xa6>
  504724:	4890      	ldr	r0, [pc, #576]	@ (504968 <_lm_sam_ProcessSam+0x162>)
  504726:	7800      	ldrb	r0, [r0, #0]
  504728:	b148      	cbz	r0, 50473e <_lm_sam_HandleLmpSamSwitch+0x28>
  50472a:	6828      	ldr	r0, [r5, #0]
  50472c:	f794 f055 	bl	987da <Adce78e80>
  504730:	0004      	movs	r4, r0
  504732:	d043      	beq.n	5047bc <_lm_sam_HandleLmpSamSwitch+0xa6>
  504734:	2e02      	cmp	r6, #2
  504736:	d908      	bls.n	50474a <_lm_sam_HandleLmpSamSwitch+0x34>
  504738:	2eff      	cmp	r6, #255	@ 0xff
  50473a:	d142      	bne.n	5047c2 <_lm_sam_HandleLmpSamSwitch+0xac>
  50473c:	e00e      	b.n	50475c <_lm_sam_HandleLmpSamSwitch+0x46>
  50473e:	69e8      	ldr	r0, [r5, #28]
  504740:	f340 32c0 	sbfx	r2, r0, #15, #1
  504744:	1c52      	adds	r2, r2, #1
  504746:	2319      	movs	r3, #25
  504748:	e040      	b.n	5047cc <_lm_sam_HandleLmpSamSwitch+0xb6>
  50474a:	eb06 00c6 	add.w	r0, r6, r6, lsl #3
  50474e:	eb00 0040 	add.w	r0, r0, r0, lsl #1
  504752:	eb04 0040 	add.w	r0, r4, r0, lsl #1
  504756:	f890 0050 	ldrb.w	r0, [r0, #80]	@ 0x50
  50475a:	b388      	cbz	r0, 5047c0 <_lm_sam_HandleLmpSamSwitch+0xaa>
  50475c:	73a6      	strb	r6, [r4, #14]
  50475e:	6878      	ldr	r0, [r7, #4]
  504760:	f04f 0800 	mov.w	r8, #0
  504764:	f04f 0901 	mov.w	r9, #1
  504768:	7bc1      	ldrb	r1, [r0, #15]
  50476a:	7421      	strb	r1, [r4, #16]
  50476c:	2eff      	cmp	r6, #255	@ 0xff
  50476e:	d034      	beq.n	5047da <_lm_sam_HandleLmpSamSwitch+0xc4>
  504770:	7c01      	ldrb	r1, [r0, #16]
  504772:	eb06 00c6 	add.w	r0, r6, r6, lsl #3
  504776:	eb00 0040 	add.w	r0, r0, r0, lsl #1
  50477a:	eb04 0040 	add.w	r0, r4, r0, lsl #1
  50477e:	2200      	movs	r2, #0
  504780:	f880 1053 	strb.w	r1, [r0, #83]	@ 0x53
  504784:	6878      	ldr	r0, [r7, #4]
  504786:	f8d0 0011 	ldr.w	r0, [r0, #17]
  50478a:	6060      	str	r0, [r4, #4]
  50478c:	6878      	ldr	r0, [r7, #4]
  50478e:	f8d0 1011 	ldr.w	r1, [r0, #17]
  504792:	4628      	mov	r0, r5
  504794:	f797 f185 	bl	9baa2 <A72864400>
  504798:	f884 900a 	strb.w	r9, [r4, #10]
  50479c:	f8cd 8000 	str.w	r8, [sp]
  5047a0:	69e8      	ldr	r0, [r5, #28]
  5047a2:	2300      	movs	r3, #0
  5047a4:	f340 32c0 	sbfx	r2, r0, #15, #1
  5047a8:	1c52      	adds	r2, r2, #1
  5047aa:	21a5      	movs	r1, #165	@ 0xa5
  5047ac:	4628      	mov	r0, r5
  5047ae:	f76e f310 	bl	72dd2 <Acee1a540>
  5047b2:	7ba0      	ldrb	r0, [r4, #14]
  5047b4:	28ff      	cmp	r0, #255	@ 0xff
  5047b6:	d021      	beq.n	5047fc <_lm_sam_HandleLmpSamSwitch+0xe6>
  5047b8:	f884 9016 	strb.w	r9, [r4, #22]
  5047bc:	e8bd 83f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, pc}
  5047c0:	e7ff      	b.n	5047c2 <_lm_sam_HandleLmpSamSwitch+0xac>
  5047c2:	69e8      	ldr	r0, [r5, #28]
  5047c4:	f340 32c0 	sbfx	r2, r0, #15, #1
  5047c8:	1c52      	adds	r2, r2, #1
  5047ca:	231e      	movs	r3, #30
  5047cc:	b001      	add	sp, #4
  5047ce:	4628      	mov	r0, r5
  5047d0:	e8bd 43f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, lr}
  5047d4:	21a5      	movs	r1, #165	@ 0xa5
  5047d6:	f76e b342 	b.w	72e5e <A74b62e00>
  5047da:	f77a f26a 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  5047de:	4606      	mov	r6, r0
  5047e0:	2200      	movs	r2, #0
  5047e2:	6828      	ldr	r0, [r5, #0]
  5047e4:	4611      	mov	r1, r2
  5047e6:	f716 f3b8 	bl	1af5a <A79606800>
  5047ea:	4630      	mov	r0, r6
  5047ec:	f77a f265 	bl	7ecba <_tx_v7m_set_int>
  5047f0:	f884 800a 	strb.w	r8, [r4, #10]
  5047f4:	20ff      	movs	r0, #255	@ 0xff
  5047f6:	7360      	strb	r0, [r4, #13]
  5047f8:	73a0      	strb	r0, [r4, #14]
  5047fa:	e7cf      	b.n	50479c <_lm_sam_HandleLmpSamSwitch+0x86>
  5047fc:	4628      	mov	r0, r5
  5047fe:	e8bd 43f8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, lr}
  504802:	f794 b3a6 	b.w	98f52 <A08a15600>

00504806 <_lm_sam_ProcessSam>:
  504806:	e92d 5ffc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  50480a:	4857      	ldr	r0, [pc, #348]	@ (504968 <_lm_sam_ProcessSam+0x162>)
  50480c:	7800      	ldrb	r0, [r0, #0]
  50480e:	2800      	cmp	r0, #0
  504810:	d07d      	beq.n	50490e <_lm_sam_ProcessSam+0x108>
  504812:	4c5a      	ldr	r4, [pc, #360]	@ (50497c <_lm_sam_ProcessSam+0x176>)
  504814:	2600      	movs	r6, #0
  504816:	7820      	ldrb	r0, [r4, #0]
  504818:	2801      	cmp	r0, #1
  50481a:	d104      	bne.n	504826 <_lm_sam_ProcessSam+0x20>
  50481c:	f794 f1fc 	bl	98c18 <A41f6d800>
  504820:	f794 f1d4 	bl	98bcc <A99015600>
  504824:	7026      	strb	r6, [r4, #0]
  504826:	4c56      	ldr	r4, [pc, #344]	@ (504980 <_lm_sam_ProcessSam+0x17a>)
  504828:	7820      	ldrb	r0, [r4, #0]
  50482a:	b110      	cbz	r0, 504832 <_lm_sam_ProcessSam+0x2c>
  50482c:	f794 f1a2 	bl	98b74 <A3ba6a400>
  504830:	7026      	strb	r6, [r4, #0]
  504832:	2500      	movs	r5, #0
  504834:	f04f 0a01 	mov.w	sl, #1
  504838:	f04f 08ff 	mov.w	r8, #255	@ 0xff
  50483c:	f8df 912c 	ldr.w	r9, [pc, #300]	@ 50496c <_lm_sam_ProcessSam+0x166>
  504840:	f04f 0b04 	mov.w	fp, #4
  504844:	e088      	b.n	504958 <_lm_sam_ProcessSam+0x152>
  504846:	1c68      	adds	r0, r5, #1
  504848:	9000      	str	r0, [sp, #0]
  50484a:	f770 f2d8 	bl	74dfe <Abbd40000>
  50484e:	494d      	ldr	r1, [pc, #308]	@ (504984 <_lm_sam_ProcessSam+0x17e>)
  504850:	4607      	mov	r7, r0
  504852:	eb05 0045 	add.w	r0, r5, r5, lsl #1
  504856:	6809      	ldr	r1, [r1, #0]
  504858:	ebc0 1085 	rsb	r0, r0, r5, lsl #6
  50485c:	eb01 0480 	add.w	r4, r1, r0, lsl #2
  504860:	7d20      	ldrb	r0, [r4, #20]
  504862:	b128      	cbz	r0, 504870 <_lm_sam_ProcessSam+0x6a>
  504864:	7da0      	ldrb	r0, [r4, #22]
  504866:	b118      	cbz	r0, 504870 <_lm_sam_ProcessSam+0x6a>
  504868:	75a6      	strb	r6, [r4, #22]
  50486a:	4638      	mov	r0, r7
  50486c:	f794 f371 	bl	98f52 <A08a15600>
  504870:	7d60      	ldrb	r0, [r4, #21]
  504872:	b198      	cbz	r0, 50489c <_lm_sam_ProcessSam+0x96>
  504874:	7da0      	ldrb	r0, [r4, #22]
  504876:	b118      	cbz	r0, 504880 <_lm_sam_ProcessSam+0x7a>
  504878:	75a6      	strb	r6, [r4, #22]
  50487a:	4638      	mov	r0, r7
  50487c:	f794 f369 	bl	98f52 <A08a15600>
  504880:	f884 a008 	strb.w	sl, [r4, #8]
  504884:	7266      	strb	r6, [r4, #9]
  504886:	f884 800b 	strb.w	r8, [r4, #11]
  50488a:	f884 800c 	strb.w	r8, [r4, #12]
  50488e:	72a6      	strb	r6, [r4, #10]
  504890:	f884 800d 	strb.w	r8, [r4, #13]
  504894:	f884 800e 	strb.w	r8, [r4, #14]
  504898:	75e6      	strb	r6, [r4, #23]
  50489a:	7566      	strb	r6, [r4, #21]
  50489c:	b30f      	cbz	r7, 5048e2 <_lm_sam_ProcessSam+0xdc>
  50489e:	7a20      	ldrb	r0, [r4, #8]
  5048a0:	b1f8      	cbz	r0, 5048e2 <_lm_sam_ProcessSam+0xdc>
  5048a2:	2801      	cmp	r0, #1
  5048a4:	d057      	beq.n	504956 <_lm_sam_ProcessSam+0x150>
  5048a6:	2802      	cmp	r0, #2
  5048a8:	d002      	beq.n	5048b0 <_lm_sam_ProcessSam+0xaa>
  5048aa:	2807      	cmp	r0, #7
  5048ac:	d153      	bne.n	504956 <_lm_sam_ProcessSam+0x150>
  5048ae:	e019      	b.n	5048e4 <_lm_sam_ProcessSam+0xde>
  5048b0:	f8d9 0000 	ldr.w	r0, [r9]
  5048b4:	f890 1039 	ldrb.w	r1, [r0, #57]	@ 0x39
  5048b8:	eb01 02c1 	add.w	r2, r1, r1, lsl #3
  5048bc:	eb02 0242 	add.w	r2, r2, r2, lsl #1
  5048c0:	eb00 0042 	add.w	r0, r0, r2, lsl #1
  5048c4:	f890 003d 	ldrb.w	r0, [r0, #61]	@ 0x3d
  5048c8:	b130      	cbz	r0, 5048d8 <_lm_sam_ProcessSam+0xd2>
  5048ca:	2101      	movs	r1, #1
  5048cc:	4638      	mov	r0, r7
  5048ce:	f794 f109 	bl	98ae4 <Aa855ec00>
  5048d2:	2003      	movs	r0, #3
  5048d4:	7220      	strb	r0, [r4, #8]
  5048d6:	e03e      	b.n	504956 <_lm_sam_ProcessSam+0x150>
  5048d8:	4638      	mov	r0, r7
  5048da:	f794 f123 	bl	98b24 <A2e7b7200>
  5048de:	f884 b008 	strb.w	fp, [r4, #8]
  5048e2:	e038      	b.n	504956 <_lm_sam_ProcessSam+0x150>
  5048e4:	7c60      	ldrb	r0, [r4, #17]
  5048e6:	b1c8      	cbz	r0, 50491c <_lm_sam_ProcessSam+0x116>
  5048e8:	21ff      	movs	r1, #255	@ 0xff
  5048ea:	4638      	mov	r0, r7
  5048ec:	f794 f03d 	bl	9896a <Aaa1d2400>
  5048f0:	f77a f1df 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  5048f4:	9001      	str	r0, [sp, #4]
  5048f6:	6838      	ldr	r0, [r7, #0]
  5048f8:	2200      	movs	r2, #0
  5048fa:	2101      	movs	r1, #1
  5048fc:	f716 f32d 	bl	1af5a <A79606800>
  504900:	9801      	ldr	r0, [sp, #4]
  504902:	f77a f1da 	bl	7ecba <_tx_v7m_set_int>
  504906:	f884 a008 	strb.w	sl, [r4, #8]
  50490a:	7266      	strb	r6, [r4, #9]
  50490c:	e000      	b.n	504910 <_lm_sam_ProcessSam+0x10a>
  50490e:	e028      	b.n	504962 <_lm_sam_ProcessSam+0x15c>
  504910:	f884 800b 	strb.w	r8, [r4, #11]
  504914:	f884 800c 	strb.w	r8, [r4, #12]
  504918:	7466      	strb	r6, [r4, #17]
  50491a:	e016      	b.n	50494a <_lm_sam_ProcessSam+0x144>
  50491c:	7ca0      	ldrb	r0, [r4, #18]
  50491e:	b168      	cbz	r0, 50493c <_lm_sam_ProcessSam+0x136>
  504920:	f8d9 0000 	ldr.w	r0, [r9]
  504924:	f890 1039 	ldrb.w	r1, [r0, #57]	@ 0x39
  504928:	7ae0      	ldrb	r0, [r4, #11]
  50492a:	4281      	cmp	r1, r0
  50492c:	d00d      	beq.n	50494a <_lm_sam_ProcessSam+0x144>
  50492e:	4638      	mov	r0, r7
  504930:	f794 f0f8 	bl	98b24 <A2e7b7200>
  504934:	f884 b008 	strb.w	fp, [r4, #8]
  504938:	74a6      	strb	r6, [r4, #18]
  50493a:	e006      	b.n	50494a <_lm_sam_ProcessSam+0x144>
  50493c:	7ce0      	ldrb	r0, [r4, #19]
  50493e:	b120      	cbz	r0, 50494a <_lm_sam_ProcessSam+0x144>
  504940:	2101      	movs	r1, #1
  504942:	4638      	mov	r0, r7
  504944:	f794 f0ce 	bl	98ae4 <Aa855ec00>
  504948:	74e6      	strb	r6, [r4, #19]
  50494a:	7d20      	ldrb	r0, [r4, #20]
  50494c:	b118      	cbz	r0, 504956 <_lm_sam_ProcessSam+0x150>
  50494e:	9800      	ldr	r0, [sp, #0]
  504950:	f797 f0f7 	bl	9bb42 <A95194400>
  504954:	7526      	strb	r6, [r4, #20]
  504956:	1c6d      	adds	r5, r5, #1
  504958:	480b      	ldr	r0, [pc, #44]	@ (504988 <_lm_sam_ProcessSam+0x182>)
  50495a:	7800      	ldrb	r0, [r0, #0]
  50495c:	4285      	cmp	r5, r0
  50495e:	f4ff af72 	bcc.w	504846 <_lm_sam_ProcessSam+0x40>
  504962:	e8bd 9ffc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
  504966:	0000      	.short	0x0000
  504968:	00206818 	.word	0x00206818
  50496c:	00206824 	.word	0x00206824
  504970:	002100d0 	.word	0x002100d0
  504974:	00206819 	.word	0x00206819
  504978:	0020c8e4 	.word	0x0020c8e4
  50497c:	0020681d 	.word	0x0020681d
  504980:	0020681e 	.word	0x0020681e
  504984:	00206820 	.word	0x00206820
  504988:	00200f10 	.word	0x00200f10

0050498c <_sco_handleScoLinkReqPdu_patch>:
  50498c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  50498e:	4604      	mov	r4, r0
  504990:	4881      	ldr	r0, [pc, #516]	@ (504b98 <check_for_auto_connection_and_set_sco_cmd_type+0x2a>)
  504992:	460e      	mov	r6, r1
  504994:	4611      	mov	r1, r2
  504996:	4b81      	ldr	r3, [pc, #516]	@ (504b9c <check_for_auto_connection_and_set_sco_cmd_type+0x2e>)
  504998:	6802      	ldr	r2, [r0, #0]
  50499a:	4d81      	ldr	r5, [pc, #516]	@ (504ba0 <check_for_auto_connection_and_set_sco_cmd_type+0x32>)
  50499c:	421a      	tst	r2, r3
  50499e:	d104      	bne.n	5049aa <_sco_handleScoLinkReqPdu_patch+0x1e>
  5049a0:	6840      	ldr	r0, [r0, #4]
  5049a2:	f24e 0203 	movw	r2, #57347	@ 0xe003
  5049a6:	4210      	tst	r0, r2
  5049a8:	d008      	beq.n	5049bc <_sco_handleScoLinkReqPdu_patch+0x30>
  5049aa:	487e      	ldr	r0, [pc, #504]	@ (504ba4 <check_for_auto_connection_and_set_sco_cmd_type+0x36>)
  5049ac:	6800      	ldr	r0, [r0, #0]
  5049ae:	06c0      	lsls	r0, r0, #27
  5049b0:	d517      	bpl.n	5049e2 <_sco_handleScoLinkReqPdu_patch+0x56>
  5049b2:	6868      	ldr	r0, [r5, #4]
  5049b4:	7c00      	ldrb	r0, [r0, #16]
  5049b6:	2802      	cmp	r0, #2
  5049b8:	d002      	beq.n	5049c0 <_sco_handleScoLinkReqPdu_patch+0x34>
  5049ba:	e012      	b.n	5049e2 <_sco_handleScoLinkReqPdu_patch+0x56>
  5049bc:	221a      	movs	r2, #26
  5049be:	e039      	b.n	504a34 <_sco_handleScoLinkReqPdu_patch+0xa8>
  5049c0:	6b60      	ldr	r0, [r4, #52]	@ 0x34
  5049c2:	f410 5f40 	tst.w	r0, #12288	@ 0x3000
  5049c6:	d10a      	bne.n	5049de <_sco_handleScoLinkReqPdu_patch+0x52>
  5049c8:	6ba0      	ldr	r0, [r4, #56]	@ 0x38
  5049ca:	07c2      	lsls	r2, r0, #31
  5049cc:	d107      	bne.n	5049de <_sco_handleScoLinkReqPdu_patch+0x52>
  5049ce:	0782      	lsls	r2, r0, #30
  5049d0:	d405      	bmi.n	5049de <_sco_handleScoLinkReqPdu_patch+0x52>
  5049d2:	0482      	lsls	r2, r0, #18
  5049d4:	d403      	bmi.n	5049de <_sco_handleScoLinkReqPdu_patch+0x52>
  5049d6:	0442      	lsls	r2, r0, #17
  5049d8:	d401      	bmi.n	5049de <_sco_handleScoLinkReqPdu_patch+0x52>
  5049da:	0400      	lsls	r0, r0, #16
  5049dc:	d501      	bpl.n	5049e2 <_sco_handleScoLinkReqPdu_patch+0x56>
  5049de:	220d      	movs	r2, #13
  5049e0:	e028      	b.n	504a34 <_sco_handleScoLinkReqPdu_patch+0xa8>
  5049e2:	b93e      	cbnz	r6, 5049f4 <_sco_handleScoLinkReqPdu_patch+0x68>
  5049e4:	f894 0057 	ldrb.w	r0, [r4, #87]	@ 0x57
  5049e8:	0702      	lsls	r2, r0, #28
  5049ea:	d503      	bpl.n	5049f4 <_sco_handleScoLinkReqPdu_patch+0x68>
  5049ec:	0740      	lsls	r0, r0, #29
  5049ee:	d501      	bpl.n	5049f4 <_sco_handleScoLinkReqPdu_patch+0x68>
  5049f0:	220e      	movs	r2, #14
  5049f2:	e01f      	b.n	504a34 <_sco_handleScoLinkReqPdu_patch+0xa8>
  5049f4:	69e0      	ldr	r0, [r4, #28]
  5049f6:	0400      	lsls	r0, r0, #16
  5049f8:	d424      	bmi.n	504a44 <_sco_handleScoLinkReqPdu_patch+0xb8>
  5049fa:	b171      	cbz	r1, 504a1a <_sco_handleScoLinkReqPdu_patch+0x8e>
  5049fc:	4620      	mov	r0, r4
  5049fe:	f72f f127 	bl	33c50 <A6b7eb400>
  504a02:	9000      	str	r0, [sp, #0]
  504a04:	b1a8      	cbz	r0, 504a32 <_sco_handleScoLinkReqPdu_patch+0xa6>
  504a06:	6a21      	ldr	r1, [r4, #32]
  504a08:	b109      	cbz	r1, 504a0e <_sco_handleScoLinkReqPdu_patch+0x82>
  504a0a:	4281      	cmp	r1, r0
  504a0c:	d103      	bne.n	504a16 <_sco_handleScoLinkReqPdu_patch+0x8a>
  504a0e:	f8d0 00e4 	ldr.w	r0, [r0, #228]	@ 0xe4
  504a12:	0240      	lsls	r0, r0, #9
  504a14:	d523      	bpl.n	504a5e <_sco_handleScoLinkReqPdu_patch+0xd2>
  504a16:	2223      	movs	r2, #35	@ 0x23
  504a18:	e00c      	b.n	504a34 <_sco_handleScoLinkReqPdu_patch+0xa8>
  504a1a:	6a20      	ldr	r0, [r4, #32]
  504a1c:	2800      	cmp	r0, #0
  504a1e:	d1fa      	bne.n	504a16 <_sco_handleScoLinkReqPdu_patch+0x8a>
  504a20:	4632      	mov	r2, r6
  504a22:	4669      	mov	r1, sp
  504a24:	4620      	mov	r0, r4
  504a26:	f72f f287 	bl	33f38 <Afcf1a800>
  504a2a:	4602      	mov	r2, r0
  504a2c:	9800      	ldr	r0, [sp, #0]
  504a2e:	b108      	cbz	r0, 504a34 <_sco_handleScoLinkReqPdu_patch+0xa8>
  504a30:	e015      	b.n	504a5e <_sco_handleScoLinkReqPdu_patch+0xd2>
  504a32:	221e      	movs	r2, #30
  504a34:	6868      	ldr	r0, [r5, #4]
  504a36:	212b      	movs	r1, #43	@ 0x2b
  504a38:	7b00      	ldrb	r0, [r0, #12]
  504a3a:	ebb1 0f50 	cmp.w	r1, r0, lsr #1
  504a3e:	d03a      	beq.n	504ab6 <_sco_handleScoLinkReqPdu_patch+0x12a>
  504a40:	2101      	movs	r1, #1
  504a42:	e039      	b.n	504ab8 <_sco_handleScoLinkReqPdu_patch+0x12c>
  504a44:	4620      	mov	r0, r4
  504a46:	f72f f103 	bl	33c50 <A6b7eb400>
  504a4a:	9000      	str	r0, [sp, #0]
  504a4c:	b178      	cbz	r0, 504a6e <_sco_handleScoLinkReqPdu_patch+0xe2>
  504a4e:	6a21      	ldr	r1, [r4, #32]
  504a50:	b129      	cbz	r1, 504a5e <_sco_handleScoLinkReqPdu_patch+0xd2>
  504a52:	4281      	cmp	r1, r0
  504a54:	d003      	beq.n	504a5e <_sco_handleScoLinkReqPdu_patch+0xd2>
  504a56:	2223      	movs	r2, #35	@ 0x23
  504a58:	4620      	mov	r0, r4
  504a5a:	f71a f593 	bl	1f584 <Aee7de000>
  504a5e:	9900      	ldr	r1, [sp, #0]
  504a60:	f8d1 00e4 	ldr.w	r0, [r1, #228]	@ 0xe4
  504a64:	f3c0 2004 	ubfx	r0, r0, #8, #5
  504a68:	2807      	cmp	r0, #7
  504a6a:	d005      	beq.n	504a78 <_sco_handleScoLinkReqPdu_patch+0xec>
  504a6c:	e010      	b.n	504a90 <_sco_handleScoLinkReqPdu_patch+0x104>
  504a6e:	6a20      	ldr	r0, [r4, #32]
  504a70:	9000      	str	r0, [sp, #0]
  504a72:	2800      	cmp	r0, #0
  504a74:	d0d4      	beq.n	504a20 <_sco_handleScoLinkReqPdu_patch+0x94>
  504a76:	e7f2      	b.n	504a5e <_sco_handleScoLinkReqPdu_patch+0xd2>
  504a78:	f8d1 20b8 	ldr.w	r2, [r1, #184]	@ 0xb8
  504a7c:	f8c1 20c4 	str.w	r2, [r1, #196]	@ 0xc4
  504a80:	f8d1 20bc 	ldr.w	r2, [r1, #188]	@ 0xbc
  504a84:	f8c1 20c8 	str.w	r2, [r1, #200]	@ 0xc8
  504a88:	f8d1 00c0 	ldr.w	r0, [r1, #192]	@ 0xc0
  504a8c:	f8c1 00cc 	str.w	r0, [r1, #204]	@ 0xcc
  504a90:	f8b1 00d0 	ldrh.w	r0, [r1, #208]	@ 0xd0
  504a94:	0440      	lsls	r0, r0, #17
  504a96:	d506      	bpl.n	504aa6 <_sco_handleScoLinkReqPdu_patch+0x11a>
  504a98:	686a      	ldr	r2, [r5, #4]
  504a9a:	7cd0      	ldrb	r0, [r2, #19]
  504a9c:	07c3      	lsls	r3, r0, #31
  504a9e:	d001      	beq.n	504aa4 <_sco_handleScoLinkReqPdu_patch+0x118>
  504aa0:	f000 00fe 	and.w	r0, r0, #254	@ 0xfe
  504aa4:	74d0      	strb	r0, [r2, #19]
  504aa6:	4620      	mov	r0, r4
  504aa8:	f719 f788 	bl	1e9bc <A12345900>
  504aac:	2108      	movs	r1, #8
  504aae:	9800      	ldr	r0, [sp, #0]
  504ab0:	f71a f42d 	bl	1f30e <A768aaf00>
  504ab4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  504ab6:	2100      	movs	r1, #0
  504ab8:	4620      	mov	r0, r4
  504aba:	f719 f356 	bl	1e16a <Ac21c4600>
  504abe:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}

00504ac0 <__sco_procRejectAdd>:
  504ac0:	b530      	push	{r4, r5, lr}
  504ac2:	680c      	ldr	r4, [r1, #0]
  504ac4:	b085      	sub	sp, #20
  504ac6:	4605      	mov	r5, r0
  504ac8:	bbc2      	cbnz	r2, 504b3c <__sco_procRejectAdd+0x7c>
  504aca:	f8b4 10d0 	ldrh.w	r1, [r4, #208]	@ 0xd0
  504ace:	0488      	lsls	r0, r1, #18
  504ad0:	d535      	bpl.n	504b3e <__sco_procRejectAdd+0x7e>
  504ad2:	0448      	lsls	r0, r1, #17
  504ad4:	d502      	bpl.n	504adc <__sco_procRejectAdd+0x1c>
  504ad6:	f8b4 010e 	ldrh.w	r0, [r4, #270]	@ 0x10e
  504ada:	e001      	b.n	504ae0 <__sco_procRejectAdd+0x20>
  504adc:	f8d4 00d8 	ldr.w	r0, [r4, #216]	@ 0xd8
  504ae0:	f010 0007 	ands.w	r0, r0, #7
  504ae4:	d02b      	beq.n	504b3e <__sco_procRejectAdd+0x7e>
  504ae6:	0449      	lsls	r1, r1, #17
  504ae8:	d429      	bmi.n	504b3e <__sco_procRejectAdd+0x7e>
  504aea:	f44f 6185 	mov.w	r1, #1064	@ 0x428
  504aee:	f8ad 1000 	strh.w	r1, [sp]
  504af2:	2111      	movs	r1, #17
  504af4:	f88d 1002 	strb.w	r1, [sp, #2]
  504af8:	f8ad 0012 	strh.w	r0, [sp, #18]
  504afc:	f8b5 0064 	ldrh.w	r0, [r5, #100]	@ 0x64
  504b00:	f8ad 0003 	strh.w	r0, [sp, #3]
  504b04:	2000      	movs	r0, #0
  504b06:	f88d 0011 	strb.w	r0, [sp, #17]
  504b0a:	f8b4 00d0 	ldrh.w	r0, [r4, #208]	@ 0xd0
  504b0e:	4621      	mov	r1, r4
  504b10:	f3c0 000b 	ubfx	r0, r0, #0, #12
  504b14:	f8ad 000f 	strh.w	r0, [sp, #15]
  504b18:	f44f 50fa 	mov.w	r0, #8000	@ 0x1f40
  504b1c:	f8cd 0005 	str.w	r0, [sp, #5]
  504b20:	f8cd 0009 	str.w	r0, [sp, #9]
  504b24:	4628      	mov	r0, r5
  504b26:	f719 f0e2 	bl	1dcee <A7070c400>
  504b2a:	4620      	mov	r0, r4
  504b2c:	f72f f05d 	bl	33bea <A851d2000>
  504b30:	4a1d      	ldr	r2, [pc, #116]	@ (504ba8 <check_for_auto_connection_and_set_sco_cmd_type+0x3a>)
  504b32:	4669      	mov	r1, sp
  504b34:	4628      	mov	r0, r5
  504b36:	f799 f636 	bl	9e7a6 <Ac2a31e00>
  504b3a:	e015      	b.n	504b68 <__sco_procRejectAdd+0xa8>
  504b3c:	e7ff      	b.n	504b3e <__sco_procRejectAdd+0x7e>
  504b3e:	f8d4 00e4 	ldr.w	r0, [r4, #228]	@ 0xe4
  504b42:	0601      	lsls	r1, r0, #24
  504b44:	d509      	bpl.n	504b5a <__sco_procRejectAdd+0x9a>
  504b46:	f895 20a2 	ldrb.w	r2, [r5, #162]	@ 0xa2
  504b4a:	2aff      	cmp	r2, #255	@ 0xff
  504b4c:	d005      	beq.n	504b5a <__sco_procRejectAdd+0x9a>
  504b4e:	f3c0 53c0 	ubfx	r3, r0, #23, #1
  504b52:	4621      	mov	r1, r4
  504b54:	4628      	mov	r0, r5
  504b56:	f70d f35a 	bl	1220e <Ac2e46000>
  504b5a:	4621      	mov	r1, r4
  504b5c:	4628      	mov	r0, r5
  504b5e:	f719 f0c6 	bl	1dcee <A7070c400>
  504b62:	4620      	mov	r0, r4
  504b64:	f72f f041 	bl	33bea <A851d2000>
  504b68:	b005      	add	sp, #20
  504b6a:	2010      	movs	r0, #16
  504b6c:	bd30      	pop	{r4, r5, pc}

00504b6e <check_for_auto_connection_and_set_sco_cmd_type>:
  504b6e:	b53e      	push	{r1, r2, r3, r4, r5, lr}
  504b70:	460c      	mov	r4, r1
  504b72:	2100      	movs	r1, #0
  504b74:	9100      	str	r1, [sp, #0]
  504b76:	ab02      	add	r3, sp, #8
  504b78:	aa01      	add	r2, sp, #4
  504b7a:	4669      	mov	r1, sp
  504b7c:	3028      	adds	r0, #40	@ 0x28
  504b7e:	f74d f2ac 	bl	520da <Aac656c00>
  504b82:	2800      	cmp	r0, #0
  504b84:	d007      	beq.n	504b96 <check_for_auto_connection_and_set_sco_cmd_type+0x28>
  504b86:	9801      	ldr	r0, [sp, #4]
  504b88:	2800      	cmp	r0, #0
  504b8a:	d004      	beq.n	504b96 <check_for_auto_connection_and_set_sco_cmd_type+0x28>
  504b8c:	f854 0fe4 	ldr.w	r0, [r4, #228]!
  504b90:	f440 0000 	orr.w	r0, r0, #8388608	@ 0x800000
  504b94:	6020      	str	r0, [r4, #0]
  504b96:	bd3e      	pop	{r1, r2, r3, r4, r5, pc}
  504b98:	00200f24 	.word	0x00200f24
  504b9c:	8009f800 	.word	0x8009f800
  504ba0:	0020c8e4 	.word	0x0020c8e4
  504ba4:	002027c8 	.word	0x002027c8
  504ba8:	0001b0d7 	.word	0x0001b0d7

00504bac <_bcs_SlotCbFunctions>:
  504bac:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  504bb0:	f776 f449 	bl	7b446 <Af226e000>
  504bb4:	4606      	mov	r6, r0
  504bb6:	f776 f28c 	bl	7b0d2 <A1a63b580>
  504bba:	4f17      	ldr	r7, [pc, #92]	@ (504c18 <_bcs_SlotCbFunctions+0x6c>)
  504bbc:	4680      	mov	r8, r0
  504bbe:	683c      	ldr	r4, [r7, #0]
  504bc0:	42bc      	cmp	r4, r7
  504bc2:	6825      	ldr	r5, [r4, #0]
  504bc4:	bf08      	it	eq
  504bc6:	e8bd 81f0 	ldmiaeq.w	sp!, {r4, r5, r6, r7, r8, pc}
  504bca:	8aa0      	ldrh	r0, [r4, #20]
  504bcc:	b188      	cbz	r0, 504bf2 <_bcs_SlotCbFunctions+0x46>
  504bce:	b156      	cbz	r6, 504be6 <_bcs_SlotCbFunctions+0x3a>
  504bd0:	2101      	movs	r1, #1
  504bd2:	4640      	mov	r0, r8
  504bd4:	f775 f750 	bl	7aa78 <Afed64c00>
  504bd8:	6922      	ldr	r2, [r4, #16]
  504bda:	4601      	mov	r1, r0
  504bdc:	4610      	mov	r0, r2
  504bde:	f776 f222 	bl	7b026 <Ad1eba400>
  504be2:	2800      	cmp	r0, #0
  504be4:	dd05      	ble.n	504bf2 <_bcs_SlotCbFunctions+0x46>
  504be6:	6920      	ldr	r0, [r4, #16]
  504be8:	4641      	mov	r1, r8
  504bea:	f776 f21c 	bl	7b026 <Ad1eba400>
  504bee:	2800      	cmp	r0, #0
  504bf0:	dc0c      	bgt.n	504c0c <_bcs_SlotCbFunctions+0x60>
  504bf2:	68a1      	ldr	r1, [r4, #8]
  504bf4:	2900      	cmp	r1, #0
  504bf6:	bf08      	it	eq
  504bf8:	e8bd 81f0 	ldmiaeq.w	sp!, {r4, r5, r6, r7, r8, pc}
  504bfc:	4620      	mov	r0, r4
  504bfe:	4788      	blx	r1
  504c00:	8aa1      	ldrh	r1, [r4, #20]
  504c02:	b119      	cbz	r1, 504c0c <_bcs_SlotCbFunctions+0x60>
  504c04:	4640      	mov	r0, r8
  504c06:	f775 f737 	bl	7aa78 <Afed64c00>
  504c0a:	6120      	str	r0, [r4, #16]
  504c0c:	462c      	mov	r4, r5
  504c0e:	682d      	ldr	r5, [r5, #0]
  504c10:	42bc      	cmp	r4, r7
  504c12:	d1da      	bne.n	504bca <_bcs_SlotCbFunctions+0x1e>
  504c14:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  504c18:	00200da8 	.word	0x00200da8

00504c1c <switch_pll_reset_signal_to_be_driven_by_crystal>:
  504c1c:	4808      	ldr	r0, [pc, #32]	@ (504c40 <set_SBC_default_max_audio_bitpool_patch_init+0x8>)
  504c1e:	6801      	ldr	r1, [r0, #0]
  504c20:	f041 7100 	orr.w	r1, r1, #33554432	@ 0x2000000
  504c24:	6001      	str	r1, [r0, #0]
  504c26:	4770      	bx	lr

00504c28 <speed_up_xtal_32k_warm_up_time_patch>:
  504c28:	4906      	ldr	r1, [pc, #24]	@ (504c44 <set_SBC_default_max_audio_bitpool_patch_init+0xc>)
  504c2a:	2003      	movs	r0, #3
  504c2c:	6008      	str	r0, [r1, #0]
  504c2e:	4770      	bx	lr

00504c30 <set_default_pause_clock_value_to_4MHz_patch>:
  504c30:	4905      	ldr	r1, [pc, #20]	@ (504c48 <set_SBC_default_max_audio_bitpool_patch_init+0x10>)
  504c32:	2002      	movs	r0, #2
  504c34:	7008      	strb	r0, [r1, #0]
  504c36:	4770      	bx	lr

00504c38 <set_SBC_default_max_audio_bitpool_patch_init>:
  504c38:	4904      	ldr	r1, [pc, #16]	@ (504c4c <set_SBC_default_max_audio_bitpool_patch_init+0x14>)
  504c3a:	2035      	movs	r0, #53	@ 0x35
  504c3c:	7008      	strb	r0, [r1, #0]
  504c3e:	4770      	bx	lr
  504c40:	00321528 	.word	0x00321528
  504c44:	003382e0 	.word	0x003382e0
  504c48:	0020596c 	.word	0x0020596c
  504c4c:	00206202 	.word	0x00206202

00504c50 <postConfig_patch_OCF>:
  504c50:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  504c54:	2500      	movs	r5, #0
  504c56:	4c2f      	ldr	r4, [pc, #188]	@ (504d14 <postConfig_patch_OCF_init+0xa>)
  504c58:	f44f 114e 	mov.w	r1, #3375104	@ 0x338000
  504c5c:	2801      	cmp	r0, #1
  504c5e:	d002      	beq.n	504c66 <postConfig_patch_OCF+0x16>
  504c60:	2804      	cmp	r0, #4
  504c62:	d00c      	beq.n	504c7e <postConfig_patch_OCF+0x2e>
  504c64:	e04b      	b.n	504cfe <postConfig_patch_OCF+0xae>
  504c66:	f501 71a0 	add.w	r1, r1, #320	@ 0x140
  504c6a:	6808      	ldr	r0, [r1, #0]
  504c6c:	f420 407f 	bic.w	r0, r0, #65280	@ 0xff00
  504c70:	6008      	str	r0, [r1, #0]
  504c72:	604d      	str	r5, [r1, #4]
  504c74:	4928      	ldr	r1, [pc, #160]	@ (504d18 <postConfig_patch_OCF_init+0xe>)
  504c76:	f240 5014 	movw	r0, #1300	@ 0x514
  504c7a:	6008      	str	r0, [r1, #0]
  504c7c:	e03f      	b.n	504cfe <postConfig_patch_OCF+0xae>
  504c7e:	4827      	ldr	r0, [pc, #156]	@ (504d1c <postConfig_patch_OCF_init+0x12>)
  504c80:	f501 7137 	add.w	r1, r1, #732	@ 0x2dc
  504c84:	6802      	ldr	r2, [r0, #0]
  504c86:	f042 0208 	orr.w	r2, r2, #8
  504c8a:	6002      	str	r2, [r0, #0]
  504c8c:	4824      	ldr	r0, [pc, #144]	@ (504d20 <postConfig_patch_OCF_init+0x16>)
  504c8e:	4a25      	ldr	r2, [pc, #148]	@ (504d24 <postConfig_patch_OCF_init+0x1a>)
  504c90:	7005      	strb	r5, [r0, #0]
  504c92:	2002      	movs	r0, #2
  504c94:	7010      	strb	r0, [r2, #0]
  504c96:	4824      	ldr	r0, [pc, #144]	@ (504d28 <postConfig_patch_OCF_init+0x1e>)
  504c98:	7882      	ldrb	r2, [r0, #2]
  504c9a:	f042 0201 	orr.w	r2, r2, #1
  504c9e:	7082      	strb	r2, [r0, #2]
  504ca0:	227f      	movs	r2, #127	@ 0x7f
  504ca2:	7002      	strb	r2, [r0, #0]
  504ca4:	2208      	movs	r2, #8
  504ca6:	70c2      	strb	r2, [r0, #3]
  504ca8:	4a21      	ldr	r2, [pc, #132]	@ (504d30 <postConfig_patch_OCF_init+0x26>)
  504caa:	4820      	ldr	r0, [pc, #128]	@ (504d2c <postConfig_patch_OCF_init+0x22>)
  504cac:	6010      	str	r0, [r2, #0]
  504cae:	4a21      	ldr	r2, [pc, #132]	@ (504d34 <postConfig_patch_OCF_init+0x2a>)
  504cb0:	8810      	ldrh	r0, [r2, #0]
  504cb2:	f440 6030 	orr.w	r0, r0, #2816	@ 0xb00
  504cb6:	8010      	strh	r0, [r2, #0]
  504cb8:	6920      	ldr	r0, [r4, #16]
  504cba:	4a20      	ldr	r2, [pc, #128]	@ (504d3c <postConfig_patch_OCF_init+0x32>)
  504cbc:	f020 0040 	bic.w	r0, r0, #64	@ 0x40
  504cc0:	6120      	str	r0, [r4, #16]
  504cc2:	481d      	ldr	r0, [pc, #116]	@ (504d38 <postConfig_patch_OCF_init+0x2e>)
  504cc4:	6090      	str	r0, [r2, #8]
  504cc6:	6808      	ldr	r0, [r1, #0]
  504cc8:	f040 0004 	orr.w	r0, r0, #4
  504ccc:	6008      	str	r0, [r1, #0]
  504cce:	6808      	ldr	r0, [r1, #0]
  504cd0:	f020 0001 	bic.w	r0, r0, #1
  504cd4:	6008      	str	r0, [r1, #0]
  504cd6:	481a      	ldr	r0, [pc, #104]	@ (504d40 <postConfig_patch_OCF_init+0x36>)
  504cd8:	4e1a      	ldr	r6, [pc, #104]	@ (504d44 <postConfig_patch_OCF_init+0x3a>)
  504cda:	f04f 0701 	mov.w	r7, #1
  504cde:	6007      	str	r7, [r0, #0]
  504ce0:	68b0      	ldr	r0, [r6, #8]
  504ce2:	b100      	cbz	r0, 504ce6 <postConfig_patch_OCF+0x96>
  504ce4:	4780      	blx	r0
  504ce6:	f002 fa26 	bl	507136 <bcs_isr_fn_replace_init>
  504cea:	4817      	ldr	r0, [pc, #92]	@ (504d48 <postConfig_patch_OCF_init+0x3e>)
  504cec:	7007      	strb	r7, [r0, #0]
  504cee:	f001 f81f 	bl	505d30 <ef_boot_check_refresh_sm_rows_1_and_3>
  504cf2:	4816      	ldr	r0, [pc, #88]	@ (504d4c <postConfig_patch_OCF_init+0x42>)
  504cf4:	6872      	ldr	r2, [r6, #4]
  504cf6:	6801      	ldr	r1, [r0, #0]
  504cf8:	4391      	bics	r1, r2
  504cfa:	6001      	str	r1, [r0, #0]
  504cfc:	7035      	strb	r5, [r6, #0]
  504cfe:	6820      	ldr	r0, [r4, #0]
  504d00:	f420 3000 	bic.w	r0, r0, #131072	@ 0x20000
  504d04:	6020      	str	r0, [r4, #0]
  504d06:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

00504d0a <postConfig_patch_OCF_init>:
  504d0a:	f2af 00bb 	subw	r0, pc, #187	@ 0xbb
  504d0e:	4910      	ldr	r1, [pc, #64]	@ (504d50 <postConfig_patch_OCF_init+0x46>)
  504d10:	6008      	str	r0, [r1, #0]
  504d12:	4770      	bx	lr
  504d14:	00200f24 	.word	0x00200f24
  504d18:	00200ba4 	.word	0x00200ba4
  504d1c:	00201bc4 	.word	0x00201bc4
  504d20:	00201be0 	.word	0x00201be0
  504d24:	002028d4 	.word	0x002028d4
  504d28:	002014e0 	.word	0x002014e0
  504d2c:	005071c1 	.word	0x005071c1
  504d30:	002067a8 	.word	0x002067a8
  504d34:	00200f12 	.word	0x00200f12
  504d38:	00507171 	.word	0x00507171
  504d3c:	00207e68 	.word	0x00207e68
  504d40:	00206ad8 	.word	0x00206ad8
  504d44:	002100dc 	.word	0x002100dc
  504d48:	00201c3f 	.word	0x00201c3f
  504d4c:	002075a8 	.word	0x002075a8
  504d50:	0020f7a4 	.word	0x0020f7a4

00504d54 <_gpio_init_forSlimboot>:
  504d54:	b570      	push	{r4, r5, r6, lr}
  504d56:	4d2b      	ldr	r5, [pc, #172]	@ (504e04 <_gpio_setPinOutput+0x5e>)
  504d58:	2400      	movs	r4, #0
  504d5a:	eb04 0084 	add.w	r0, r4, r4, lsl #2
  504d5e:	5c29      	ldrb	r1, [r5, r0]
  504d60:	b141      	cbz	r1, 504d74 <_gpio_init_forSlimboot+0x20>
  504d62:	4428      	add	r0, r5
  504d64:	7903      	ldrb	r3, [r0, #4]
  504d66:	8842      	ldrh	r2, [r0, #2]
  504d68:	7840      	ldrb	r0, [r0, #1]
  504d6a:	f000 010f 	and.w	r1, r0, #15
  504d6e:	0900      	lsrs	r0, r0, #4
  504d70:	f6ff f2e8 	bl	4344 <Af04c7000>
  504d74:	1c64      	adds	r4, r4, #1
  504d76:	b2e4      	uxtb	r4, r4
  504d78:	2c08      	cmp	r4, #8
  504d7a:	d3ee      	bcc.n	504d5a <_gpio_init_forSlimboot+0x6>
  504d7c:	f710 f665 	bl	15a4a <bttransport_GetType>
  504d80:	2801      	cmp	r0, #1
  504d82:	d10f      	bne.n	504da4 <_gpio_init_forSlimboot+0x50>
  504d84:	f44f 1048 	mov.w	r0, #3276800	@ 0x320000
  504d88:	6e81      	ldr	r1, [r0, #104]	@ 0x68
  504d8a:	f421 417f 	bic.w	r1, r1, #65280	@ 0xff00
  504d8e:	6681      	str	r1, [r0, #104]	@ 0x68
  504d90:	481d      	ldr	r0, [pc, #116]	@ (504e08 <_gpio_setPinOutput+0x62>)
  504d92:	6801      	ldr	r1, [r0, #0]
  504d94:	f041 0102 	orr.w	r1, r1, #2
  504d98:	6001      	str	r1, [r0, #0]
  504d9a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  504d9e:	2000      	movs	r0, #0
  504da0:	f710 b7c9 	b.w	15d36 <A783bb000>
  504da4:	bd70      	pop	{r4, r5, r6, pc}

00504da6 <_gpio_setPinOutput>:
  504da6:	b570      	push	{r4, r5, r6, lr}
  504da8:	4614      	mov	r4, r2
  504daa:	4606      	mov	r6, r0
  504dac:	460d      	mov	r5, r1
  504dae:	f6ff f29e 	bl	42ee <A832ec000>
  504db2:	2800      	cmp	r0, #0
  504db4:	d020      	beq.n	504df8 <_gpio_setPinOutput+0x52>
  504db6:	4630      	mov	r0, r6
  504db8:	f6ff f287 	bl	42ca <gpio_getPortOutput>
  504dbc:	2101      	movs	r1, #1
  504dbe:	40a9      	lsls	r1, r5
  504dc0:	4388      	bics	r0, r1
  504dc2:	f004 0101 	and.w	r1, r4, #1
  504dc6:	40a9      	lsls	r1, r5
  504dc8:	4308      	orrs	r0, r1
  504dca:	b281      	uxth	r1, r0
  504dcc:	4630      	mov	r0, r6
  504dce:	f6ff f286 	bl	42de <gpio_setPortOutput>
  504dd2:	490c      	ldr	r1, [pc, #48]	@ (504e04 <_gpio_setPinOutput+0x5e>)
  504dd4:	2300      	movs	r3, #0
  504dd6:	eb05 1206 	add.w	r2, r5, r6, lsl #4
  504dda:	eb03 0083 	add.w	r0, r3, r3, lsl #2
  504dde:	5c0d      	ldrb	r5, [r1, r0]
  504de0:	b15d      	cbz	r5, 504dfa <_gpio_setPinOutput+0x54>
  504de2:	4408      	add	r0, r1
  504de4:	8845      	ldrh	r5, [r0, #2]
  504de6:	046d      	lsls	r5, r5, #17
  504de8:	d507      	bpl.n	504dfa <_gpio_setPinOutput+0x54>
  504dea:	7840      	ldrb	r0, [r0, #1]
  504dec:	4290      	cmp	r0, r2
  504dee:	d104      	bne.n	504dfa <_gpio_setPinOutput+0x54>
  504df0:	eb03 0083 	add.w	r0, r3, r3, lsl #2
  504df4:	4408      	add	r0, r1
  504df6:	7104      	strb	r4, [r0, #4]
  504df8:	bd70      	pop	{r4, r5, r6, pc}
  504dfa:	1c5b      	adds	r3, r3, #1
  504dfc:	b2db      	uxtb	r3, r3
  504dfe:	2b08      	cmp	r3, #8
  504e00:	d3eb      	bcc.n	504dda <_gpio_setPinOutput+0x34>
  504e02:	bd70      	pop	{r4, r5, r6, pc}
  504e04:	00200bfc 	.word	0x00200bfc
  504e08:	0032c400 	.word	0x0032c400

00504e0c <FillinFunctionInfo_patch>:
  504e0c:	b570      	push	{r4, r5, r6, lr}
  504e0e:	2001      	movs	r0, #1
  504e10:	2600      	movs	r6, #0
  504e12:	4b17      	ldr	r3, [pc, #92]	@ (504e70 <FillinFunctionInfo_patch+0x64>)
  504e14:	0204      	lsls	r4, r0, #8
  504e16:	4d17      	ldr	r5, [pc, #92]	@ (504e74 <FillinFunctionInfo_patch+0x68>)
  504e18:	6156      	str	r6, [r2, #20]
  504e1a:	2908      	cmp	r1, #8
  504e1c:	d01f      	beq.n	504e5e <FillinFunctionInfo_patch+0x52>
  504e1e:	dc04      	bgt.n	504e2a <FillinFunctionInfo_patch+0x1e>
  504e20:	2905      	cmp	r1, #5
  504e22:	d00f      	beq.n	504e44 <FillinFunctionInfo_patch+0x38>
  504e24:	2907      	cmp	r1, #7
  504e26:	d104      	bne.n	504e32 <FillinFunctionInfo_patch+0x26>
  504e28:	e014      	b.n	504e54 <FillinFunctionInfo_patch+0x48>
  504e2a:	2920      	cmp	r1, #32
  504e2c:	d006      	beq.n	504e3c <FillinFunctionInfo_patch+0x30>
  504e2e:	2937      	cmp	r1, #55	@ 0x37
  504e30:	d001      	beq.n	504e36 <FillinFunctionInfo_patch+0x2a>
  504e32:	2000      	movs	r0, #0
  504e34:	bd70      	pop	{r4, r5, r6, pc}
  504e36:	f44f 7171 	mov.w	r1, #964	@ 0x3c4
  504e3a:	e001      	b.n	504e40 <FillinFunctionInfo_patch+0x34>
  504e3c:	f240 41ec 	movw	r1, #1260	@ 0x4ec
  504e40:	8051      	strh	r1, [r2, #2]
  504e42:	bd70      	pop	{r4, r5, r6, pc}
  504e44:	490b      	ldr	r1, [pc, #44]	@ (504e74 <FillinFunctionInfo_patch+0x68>)
  504e46:	390c      	subs	r1, #12
  504e48:	6051      	str	r1, [r2, #4]
  504e4a:	2110      	movs	r1, #16
  504e4c:	7051      	strb	r1, [r2, #1]
  504e4e:	f240 5104 	movw	r1, #1284	@ 0x504
  504e52:	e009      	b.n	504e68 <FillinFunctionInfo_patch+0x5c>
  504e54:	6055      	str	r5, [r2, #4]
  504e56:	7056      	strb	r6, [r2, #1]
  504e58:	f240 5124 	movw	r1, #1316	@ 0x524
  504e5c:	e004      	b.n	504e68 <FillinFunctionInfo_patch+0x5c>
  504e5e:	6055      	str	r5, [r2, #4]
  504e60:	2108      	movs	r1, #8
  504e62:	7051      	strb	r1, [r2, #1]
  504e64:	f240 5134 	movw	r1, #1332	@ 0x534
  504e68:	8051      	strh	r1, [r2, #2]
  504e6a:	6093      	str	r3, [r2, #8]
  504e6c:	60d4      	str	r4, [r2, #12]
  504e6e:	bd70      	pop	{r4, r5, r6, pc}
  504e70:	0033801c 	.word	0x0033801c
  504e74:	003383b0 	.word	0x003383b0

00504e78 <hid_off_sleep_patch_init>:
  504e78:	480e      	ldr	r0, [pc, #56]	@ (504eb4 <_mia_isResetReasonTimedWake+0x18>)
  504e7a:	6801      	ldr	r1, [r0, #0]
  504e7c:	f421 4180 	bic.w	r1, r1, #16384	@ 0x4000
  504e80:	6001      	str	r1, [r0, #0]
  504e82:	f04f 0100 	mov.w	r1, #0
  504e86:	f8c0 1144 	str.w	r1, [r0, #324]	@ 0x144
  504e8a:	4770      	bx	lr

00504e8c <_mia_isResetReasonPor>:
  504e8c:	480a      	ldr	r0, [pc, #40]	@ (504eb8 <_mia_isResetReasonTimedWake+0x1c>)
  504e8e:	6800      	ldr	r0, [r0, #0]
  504e90:	0440      	lsls	r0, r0, #17
  504e92:	d001      	beq.n	504e98 <_mia_isResetReasonPor+0xc>
  504e94:	2000      	movs	r0, #0
  504e96:	4770      	bx	lr
  504e98:	2001      	movs	r0, #1
  504e9a:	4770      	bx	lr

00504e9c <_mia_isResetReasonTimedWake>:
  504e9c:	b510      	push	{r4, lr}
  504e9e:	f701 f329 	bl	64f4 <mia_isResetReasonPor>
  504ea2:	b920      	cbnz	r0, 504eae <_mia_isResetReasonTimedWake+0x12>
  504ea4:	4805      	ldr	r0, [pc, #20]	@ (504ebc <_mia_isResetReasonTimedWake+0x20>)
  504ea6:	7800      	ldrb	r0, [r0, #0]
  504ea8:	b108      	cbz	r0, 504eae <_mia_isResetReasonTimedWake+0x12>
  504eaa:	2001      	movs	r0, #1
  504eac:	bd10      	pop	{r4, pc}
  504eae:	2000      	movs	r0, #0
  504eb0:	bd10      	pop	{r4, pc}
  504eb2:	0000      	.short	0x0000
  504eb4:	0033815c 	.word	0x0033815c
  504eb8:	00338158 	.word	0x00338158
  504ebc:	0020fa28 	.word	0x0020fa28

00504ec0 <_rbg_fill_rng_cache_patch>:
  504ec0:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  504ec4:	4816      	ldr	r0, [pc, #88]	@ (504f20 <_rbg_fill_rng_cache_patch+0x60>)
  504ec6:	6800      	ldr	r0, [r0, #0]
  504ec8:	4916      	ldr	r1, [pc, #88]	@ (504f24 <_rbg_fill_rng_cache_patch+0x64>)
  504eca:	4c17      	ldr	r4, [pc, #92]	@ (504f28 <_rbg_fill_rng_cache_patch+0x68>)
  504ecc:	4d17      	ldr	r5, [pc, #92]	@ (504f2c <_rbg_fill_rng_cache_patch+0x6c>)
  504ece:	4e18      	ldr	r6, [pc, #96]	@ (504f30 <_rbg_fill_rng_cache_patch+0x70>)
  504ed0:	4288      	cmp	r0, r1
  504ed2:	d016      	beq.n	504f02 <_rbg_fill_rng_cache_patch+0x42>
  504ed4:	e01f      	b.n	504f16 <_rbg_fill_rng_cache_patch+0x56>
  504ed6:	4f12      	ldr	r7, [pc, #72]	@ (504f20 <_rbg_fill_rng_cache_patch+0x60>)
  504ed8:	8830      	ldrh	r0, [r6, #0]
  504eda:	2240      	movs	r2, #64	@ 0x40
  504edc:	682b      	ldr	r3, [r5, #0]
  504ede:	1d3f      	adds	r7, r7, #4
  504ee0:	6839      	ldr	r1, [r7, #0]
  504ee2:	f844 1020 	str.w	r1, [r4, r0, lsl #2]
  504ee6:	4299      	cmp	r1, r3
  504ee8:	d101      	bne.n	504eee <_rbg_fill_rng_cache_patch+0x2e>
  504eea:	1e52      	subs	r2, r2, #1
  504eec:	d2f8      	bcs.n	504ee0 <_rbg_fill_rng_cache_patch+0x20>
  504eee:	f854 1020 	ldr.w	r1, [r4, r0, lsl #2]
  504ef2:	4299      	cmp	r1, r3
  504ef4:	d009      	beq.n	504f0a <_rbg_fill_rng_cache_patch+0x4a>
  504ef6:	1c40      	adds	r0, r0, #1
  504ef8:	6029      	str	r1, [r5, #0]
  504efa:	2820      	cmp	r0, #32
  504efc:	d300      	bcc.n	504f00 <_rbg_fill_rng_cache_patch+0x40>
  504efe:	2000      	movs	r0, #0
  504f00:	8030      	strh	r0, [r6, #0]
  504f02:	f7ad f29b 	bl	b243c <A94f39400>
  504f06:	281f      	cmp	r0, #31
  504f08:	d1e5      	bne.n	504ed6 <_rbg_fill_rng_cache_patch+0x16>
  504f0a:	4905      	ldr	r1, [pc, #20]	@ (504f20 <_rbg_fill_rng_cache_patch+0x60>)
  504f0c:	2000      	movs	r0, #0
  504f0e:	1f09      	subs	r1, r1, #4
  504f10:	6008      	str	r0, [r1, #0]
  504f12:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  504f16:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  504f1a:	f7ad b28b 	b.w	b2434 <Ad5cd0840>
  504f1e:	0000      	.short	0x0000
  504f20:	00352604 	.word	0x00352604
  504f24:	200fffff 	.word	0x200fffff
  504f28:	00200cf8 	.word	0x00200cf8
  504f2c:	002100e8 	.word	0x002100e8
  504f30:	00200cf4 	.word	0x00200cf4

00504f34 <rtc_getRTCTime_patch>:
  504f34:	e92d 41fc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, lr}
  504f38:	4607      	mov	r7, r0
  504f3a:	4668      	mov	r0, sp
  504f3c:	f708 f258 	bl	d3f0 <A968d3c00>
  504f40:	4e28      	ldr	r6, [pc, #160]	@ (504fe4 <rtc_getRTCTime_patch+0xb0>)
  504f42:	e9dd 2400 	ldrd	r2, r4, [sp]
  504f46:	6830      	ldr	r0, [r6, #0]
  504f48:	6881      	ldr	r1, [r0, #8]
  504f4a:	68c0      	ldr	r0, [r0, #12]
  504f4c:	1a55      	subs	r5, r2, r1
  504f4e:	eb64 0400 	sbc.w	r4, r4, r0
  504f52:	f717 f26f 	bl	1c434 <A021c7800>
  504f56:	2802      	cmp	r0, #2
  504f58:	d011      	beq.n	504f7e <rtc_getRTCTime_patch+0x4a>
  504f5a:	4823      	ldr	r0, [pc, #140]	@ (504fe8 <rtc_getRTCTime_patch+0xb4>)
  504f5c:	6801      	ldr	r1, [r0, #0]
  504f5e:	b311      	cbz	r1, 504fa6 <rtc_getRTCTime_patch+0x72>
  504f60:	fba5 0301 	umull	r0, r3, r5, r1
  504f64:	fb04 3101 	mla	r1, r4, r1, r3
  504f68:	2200      	movs	r2, #0
  504f6a:	fb05 1102 	mla	r1, r5, r2, r1
  504f6e:	4a1f      	ldr	r2, [pc, #124]	@ (504fec <rtc_getRTCTime_patch+0xb8>)
  504f70:	4b1f      	ldr	r3, [pc, #124]	@ (504ff0 <rtc_getRTCTime_patch+0xbc>)
  504f72:	7812      	ldrb	r2, [r2, #0]
  504f74:	781b      	ldrb	r3, [r3, #0]
  504f76:	fb12 f203 	smulbb	r2, r2, r3
  504f7a:	17d3      	asrs	r3, r2, #31
  504f7c:	e020      	b.n	504fc0 <rtc_getRTCTime_patch+0x8c>
  504f7e:	f717 f265 	bl	1c44c <Ab516a400>
  504f82:	2164      	movs	r1, #100	@ 0x64
  504f84:	4348      	muls	r0, r1
  504f86:	fba0 1305 	umull	r1, r3, r0, r5
  504f8a:	2200      	movs	r2, #0
  504f8c:	fb02 3205 	mla	r2, r2, r5, r3
  504f90:	fb00 2404 	mla	r4, r0, r4, r2
  504f94:	460d      	mov	r5, r1
  504f96:	f77a f58c 	bl	7fab2 <A295a2440>
  504f9a:	210a      	movs	r1, #10
  504f9c:	fbb0 f2f1 	udiv	r2, r0, r1
  504fa0:	2300      	movs	r3, #0
  504fa2:	4628      	mov	r0, r5
  504fa4:	e00b      	b.n	504fbe <rtc_getRTCTime_patch+0x8a>
  504fa6:	f640 30ec 	movw	r0, #3052	@ 0xbec
  504faa:	fba5 1300 	umull	r1, r3, r5, r0
  504fae:	fb04 3000 	mla	r0, r4, r0, r3
  504fb2:	2200      	movs	r2, #0
  504fb4:	fb05 0402 	mla	r4, r5, r2, r0
  504fb8:	2264      	movs	r2, #100	@ 0x64
  504fba:	2300      	movs	r3, #0
  504fbc:	4608      	mov	r0, r1
  504fbe:	4621      	mov	r1, r4
  504fc0:	f796 f1bc 	bl	9b33c <__aeabi_uldivmod>
  504fc4:	4a0b      	ldr	r2, [pc, #44]	@ (504ff4 <rtc_getRTCTime_patch+0xc0>)
  504fc6:	2300      	movs	r3, #0
  504fc8:	1880      	adds	r0, r0, r2
  504fca:	f141 0100 	adc.w	r1, r1, #0
  504fce:	0052      	lsls	r2, r2, #1
  504fd0:	f796 f1b4 	bl	9b33c <__aeabi_uldivmod>
  504fd4:	6831      	ldr	r1, [r6, #0]
  504fd6:	6809      	ldr	r1, [r1, #0]
  504fd8:	4408      	add	r0, r1
  504fda:	4639      	mov	r1, r7
  504fdc:	f708 f2b7 	bl	d54e <A12befe00>
  504fe0:	e8bd 81fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, pc}
  504fe4:	002058ec 	.word	0x002058ec
  504fe8:	00200bc4 	.word	0x00200bc4
  504fec:	00200bba 	.word	0x00200bba
  504ff0:	00200bb8 	.word	0x00200bb8
  504ff4:	0007a120 	.word	0x0007a120

00504ff8 <_pmu_epds_SleepAllowed>:
  504ff8:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  504ffc:	4604      	mov	r4, r0
  504ffe:	460d      	mov	r5, r1
  505000:	f71c f1d5 	bl	213ae <A53d32c00>
  505004:	2806      	cmp	r0, #6
  505006:	d005      	beq.n	505014 <_pmu_epds_SleepAllowed+0x1c>
  505008:	2000      	movs	r0, #0
  50500a:	491b      	ldr	r1, [pc, #108]	@ (505078 <pmu_epds_patch_init+0xa>)
  50500c:	b120      	cbz	r0, 505018 <_pmu_epds_SleepAllowed+0x20>
  50500e:	8808      	ldrh	r0, [r1, #0]
  505010:	0086      	lsls	r6, r0, #2
  505012:	e002      	b.n	50501a <_pmu_epds_SleepAllowed+0x22>
  505014:	2001      	movs	r0, #1
  505016:	e7f8      	b.n	50500a <_pmu_epds_SleepAllowed+0x12>
  505018:	880e      	ldrh	r6, [r1, #0]
  50501a:	4818      	ldr	r0, [pc, #96]	@ (50507c <pmu_epds_patch_init+0xe>)
  50501c:	2100      	movs	r1, #0
  50501e:	8807      	ldrh	r7, [r0, #0]
  505020:	4817      	ldr	r0, [pc, #92]	@ (505080 <pmu_epds_patch_init+0x12>)
  505022:	6800      	ldr	r0, [r0, #0]
  505024:	30c8      	adds	r0, #200	@ 0xc8
  505026:	f71c f0e9 	bl	211fc <A7528bf00>
  50502a:	4601      	mov	r1, r0
  50502c:	4815      	ldr	r0, [pc, #84]	@ (505084 <pmu_epds_patch_init+0x16>)
  50502e:	6800      	ldr	r0, [r0, #0]
  505030:	0380      	lsls	r0, r0, #14
  505032:	d50c      	bpl.n	50504e <_pmu_epds_SleepAllowed+0x56>
  505034:	6820      	ldr	r0, [r4, #0]
  505036:	42b0      	cmp	r0, r6
  505038:	d909      	bls.n	50504e <_pmu_epds_SleepAllowed+0x56>
  50503a:	187a      	adds	r2, r7, r1
  50503c:	4290      	cmp	r0, r2
  50503e:	d906      	bls.n	50504e <_pmu_epds_SleepAllowed+0x56>
  505040:	1c42      	adds	r2, r0, #1
  505042:	d001      	beq.n	505048 <_pmu_epds_SleepAllowed+0x50>
  505044:	1a40      	subs	r0, r0, r1
  505046:	6020      	str	r0, [r4, #0]
  505048:	2001      	movs	r0, #1
  50504a:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  50504e:	7828      	ldrb	r0, [r5, #0]
  505050:	1e40      	subs	r0, r0, #1
  505052:	7028      	strb	r0, [r5, #0]
  505054:	2000      	movs	r0, #0
  505056:	e7f8      	b.n	50504a <_pmu_epds_SleepAllowed+0x52>

00505058 <pmu_epds_cleanTimedSleep_patch>:
  505058:	480b      	ldr	r0, [pc, #44]	@ (505088 <pmu_epds_patch_init+0x1a>)
  50505a:	6ac1      	ldr	r1, [r0, #44]	@ 0x2c
  50505c:	f244 6203 	movw	r2, #17923	@ 0x4603
  505060:	ea21 0102 	bic.w	r1, r1, r2
  505064:	62c1      	str	r1, [r0, #44]	@ 0x2c
  505066:	f04f 0104 	mov.w	r1, #4
  50506a:	6001      	str	r1, [r0, #0]
  50506c:	4770      	bx	lr

0050506e <pmu_epds_patch_init>:
  50506e:	4908      	ldr	r1, [pc, #32]	@ (505090 <pmu_epds_patch_init+0x22>)
  505070:	4806      	ldr	r0, [pc, #24]	@ (50508c <pmu_epds_patch_init+0x1e>)
  505072:	6008      	str	r0, [r1, #0]
  505074:	4770      	bx	lr
  505076:	0000      	.short	0x0000
  505078:	00200c80 	.word	0x00200c80
  50507c:	00200c42 	.word	0x00200c42
  505080:	002100ec 	.word	0x002100ec
  505084:	00200ba0 	.word	0x00200ba0
  505088:	0033812c 	.word	0x0033812c
  50508c:	00210f15 	.word	0x00210f15
  505090:	00200c94 	.word	0x00200c94

00505094 <_pmu_sleep_CheckSleepLimitsAndConfigureSleep_patch_XTAL_ON>:
  505094:	b570      	push	{r4, r5, r6, lr}
  505096:	4604      	mov	r4, r0
  505098:	460d      	mov	r5, r1
  50509a:	f71c f188 	bl	213ae <A53d32c00>
  50509e:	4601      	mov	r1, r0
  5050a0:	4809      	ldr	r0, [pc, #36]	@ (5050c8 <pmu_sleep_AttemptSleep_patch+0x6>)
  5050a2:	2906      	cmp	r1, #6
  5050a4:	d006      	beq.n	5050b4 <_pmu_sleep_CheckSleepLimitsAndConfigureSleep_patch_XTAL_ON+0x20>
  5050a6:	7802      	ldrb	r2, [r0, #0]
  5050a8:	6823      	ldr	r3, [r4, #0]
  5050aa:	18a9      	adds	r1, r5, r2
  5050ac:	428b      	cmp	r3, r1
  5050ae:	d804      	bhi.n	5050ba <_pmu_sleep_CheckSleepLimitsAndConfigureSleep_patch_XTAL_ON+0x26>
  5050b0:	2000      	movs	r0, #0
  5050b2:	bd70      	pop	{r4, r5, r6, pc}
  5050b4:	7800      	ldrb	r0, [r0, #0]
  5050b6:	0082      	lsls	r2, r0, #2
  5050b8:	e7f6      	b.n	5050a8 <_pmu_sleep_CheckSleepLimitsAndConfigureSleep_patch_XTAL_ON+0x14>
  5050ba:	1a58      	subs	r0, r3, r1
  5050bc:	6020      	str	r0, [r4, #0]
  5050be:	2001      	movs	r0, #1
  5050c0:	bd70      	pop	{r4, r5, r6, pc}

005050c2 <pmu_sleep_AttemptSleep_patch>:
  5050c2:	4902      	ldr	r1, [pc, #8]	@ (5050cc <pmu_sleep_AttemptSleep_patch+0xa>)
  5050c4:	7008      	strb	r0, [r1, #0]
  5050c6:	4770      	bx	lr
  5050c8:	00205b3d 	.word	0x00205b3d
  5050cc:	002100f0 	.word	0x002100f0

005050d0 <watchdog_HardResetHelper_patch>:
  5050d0:	b508      	push	{r3, lr}
  5050d2:	480c      	ldr	r0, [pc, #48]	@ (505104 <watchdog_HardResetHelper_patch+0x34>)
  5050d4:	9000      	str	r0, [sp, #0]
  5050d6:	22ff      	movs	r2, #255	@ 0xff
  5050d8:	4669      	mov	r1, sp
  5050da:	f44f 70bc 	mov.w	r0, #376	@ 0x178
  5050de:	f707 f6ec 	bl	ceba <A39566400>
  5050e2:	4809      	ldr	r0, [pc, #36]	@ (505108 <watchdog_HardResetHelper_patch+0x38>)
  5050e4:	6801      	ldr	r1, [r0, #0]
  5050e6:	f421 7100 	bic.w	r1, r1, #512	@ 0x200
  5050ea:	6001      	str	r1, [r0, #0]
  5050ec:	4807      	ldr	r0, [pc, #28]	@ (50510c <watchdog_HardResetHelper_patch+0x3c>)
  5050ee:	f04f 0100 	mov.w	r1, #0
  5050f2:	6081      	str	r1, [r0, #8]
  5050f4:	f04f 0280 	mov.w	r2, #128	@ 0x80
  5050f8:	6002      	str	r2, [r0, #0]
  5050fa:	60c1      	str	r1, [r0, #12]
  5050fc:	f04f 0103 	mov.w	r1, #3
  505100:	6081      	str	r1, [r0, #8]
  505102:	e7fe      	b.n	505102 <watchdog_HardResetHelper_patch+0x32>
  505104:	e7fee7fe 	.word	0xe7fee7fe
  505108:	00338148 	.word	0x00338148
  50510c:	00329000 	.word	0x00329000

00505110 <L2CA_SendFixedChnlData_patch>:
  505110:	b510      	push	{r4, lr}
  505112:	f000 fcb5 	bl	505a80 <GKI_get_buf_pool_id>
  505116:	4604      	mov	r4, r0
  505118:	2802      	cmp	r0, #2
  50511a:	d008      	beq.n	50512e <L2CA_SendFixedChnlData_patch+0x1e>
  50511c:	f778 f54b 	bl	7dbb6 <A7dc46000>
  505120:	285a      	cmp	r0, #90	@ 0x5a
  505122:	d204      	bcs.n	50512e <L2CA_SendFixedChnlData_patch+0x1e>
  505124:	4620      	mov	r0, r4
  505126:	f778 f531 	bl	7db8c <GKI_poolfreecount>
  50512a:	2802      	cmp	r0, #2
  50512c:	d201      	bcs.n	505132 <L2CA_SendFixedChnlData_patch+0x22>
  50512e:	2001      	movs	r0, #1
  505130:	bd10      	pop	{r4, pc}
  505132:	2000      	movs	r0, #0
  505134:	bd10      	pop	{r4, pc}

00505136 <wiced_bt_acl_pool_congestion_config>:
  505136:	f1a0 0132 	sub.w	r1, r0, #50	@ 0x32
  50513a:	2928      	cmp	r1, #40	@ 0x28
  50513c:	d803      	bhi.n	505146 <wiced_bt_acl_pool_congestion_config+0x10>
  50513e:	494e      	ldr	r1, [pc, #312]	@ (505278 <_l2cu_check_channel_congestion+0x12e>)
  505140:	8008      	strh	r0, [r1, #0]
  505142:	2001      	movs	r0, #1
  505144:	4770      	bx	lr
  505146:	2000      	movs	r0, #0
  505148:	4770      	bx	lr

0050514a <_l2cu_check_channel_congestion>:
  50514a:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  50514e:	4604      	mov	r4, r0
  505150:	2002      	movs	r0, #2
  505152:	f778 f530 	bl	7dbb6 <A7dc46000>
  505156:	4f48      	ldr	r7, [pc, #288]	@ (505278 <_l2cu_check_channel_congestion+0x12e>)
  505158:	4680      	mov	r8, r0
  50515a:	8838      	ldrh	r0, [r7, #0]
  50515c:	b950      	cbnz	r0, 505174 <_l2cu_check_channel_congestion+0x2a>
  50515e:	2002      	movs	r0, #2
  505160:	f778 f50b 	bl	7db7a <GKI_poolcount>
  505164:	280a      	cmp	r0, #10
  505166:	d801      	bhi.n	50516c <_l2cu_check_channel_congestion+0x22>
  505168:	2046      	movs	r0, #70	@ 0x46
  50516a:	e002      	b.n	505172 <_l2cu_check_channel_congestion+0x28>
  50516c:	2814      	cmp	r0, #20
  50516e:	d821      	bhi.n	5051b4 <_l2cu_check_channel_congestion+0x6a>
  505170:	2050      	movs	r0, #80	@ 0x50
  505172:	8038      	strh	r0, [r7, #0]
  505174:	f8d4 00d8 	ldr.w	r0, [r4, #216]	@ 0xd8
  505178:	4d40      	ldr	r5, [pc, #256]	@ (50527c <_l2cu_check_channel_congestion+0x132>)
  50517a:	f8df 9104 	ldr.w	r9, [pc, #260]	@ 505280 <_l2cu_check_channel_congestion+0x136>
  50517e:	2601      	movs	r6, #1
  505180:	f04f 0a0c 	mov.w	sl, #12
  505184:	b3c0      	cbz	r0, 5051f8 <_l2cu_check_channel_congestion+0xae>
  505186:	8839      	ldrh	r1, [r7, #0]
  505188:	390a      	subs	r1, #10
  50518a:	4588      	cmp	r8, r1
  50518c:	db03      	blt.n	505196 <_l2cu_check_channel_congestion+0x4c>
  50518e:	f8b4 00d4 	ldrh.w	r0, [r4, #212]	@ 0xd4
  505192:	2800      	cmp	r0, #0
  505194:	d12e      	bne.n	5051f4 <_l2cu_check_channel_congestion+0xaa>
  505196:	2700      	movs	r7, #0
  505198:	f8c4 70d8 	str.w	r7, [r4, #216]	@ 0xd8
  50519c:	6b20      	ldr	r0, [r4, #48]	@ 0x30
  50519e:	b158      	cbz	r0, 5051b8 <_l2cu_check_channel_congestion+0x6e>
  5051a0:	6980      	ldr	r0, [r0, #24]
  5051a2:	b148      	cbz	r0, 5051b8 <_l2cu_check_channel_congestion+0x6e>
  5051a4:	60ee      	str	r6, [r5, #12]
  5051a6:	6b22      	ldr	r2, [r4, #48]	@ 0x30
  5051a8:	8aa1      	ldrh	r1, [r4, #20]
  5051aa:	6e50      	ldr	r0, [r2, #100]	@ 0x64
  5051ac:	6993      	ldr	r3, [r2, #24]
  5051ae:	2200      	movs	r2, #0
  5051b0:	4798      	blx	r3
  5051b2:	e01e      	b.n	5051f2 <_l2cu_check_channel_congestion+0xa8>
  5051b4:	205a      	movs	r0, #90	@ 0x5a
  5051b6:	e7dc      	b.n	505172 <_l2cu_check_channel_congestion+0x28>
  5051b8:	f8d9 1000 	ldr.w	r1, [r9]
  5051bc:	2000      	movs	r0, #0
  5051be:	f891 106b 	ldrb.w	r1, [r1, #107]	@ 0x6b
  5051c2:	1cc9      	adds	r1, r1, #3
  5051c4:	e01b      	b.n	5051fe <_l2cu_check_channel_congestion+0xb4>
  5051c6:	6922      	ldr	r2, [r4, #16]
  5051c8:	f8d2 2088 	ldr.w	r2, [r2, #136]	@ 0x88
  5051cc:	eb02 0280 	add.w	r2, r2, r0, lsl #2
  5051d0:	6812      	ldr	r2, [r2, #0]
  5051d2:	42a2      	cmp	r2, r4
  5051d4:	d111      	bne.n	5051fa <_l2cu_check_channel_congestion+0xb0>
  5051d6:	ebc0 02c0 	rsb	r2, r0, r0, lsl #3
  5051da:	6f29      	ldr	r1, [r5, #112]	@ 0x70
  5051dc:	eb0a 0082 	add.w	r0, sl, r2, lsl #2
  5051e0:	4408      	add	r0, r1
  5051e2:	6802      	ldr	r2, [r0, #0]
  5051e4:	2a00      	cmp	r2, #0
  5051e6:	d005      	beq.n	5051f4 <_l2cu_check_channel_congestion+0xaa>
  5051e8:	60ee      	str	r6, [r5, #12]
  5051ea:	6920      	ldr	r0, [r4, #16]
  5051ec:	3048      	adds	r0, #72	@ 0x48
  5051ee:	2100      	movs	r1, #0
  5051f0:	4790      	blx	r2
  5051f2:	60ef      	str	r7, [r5, #12]
  5051f4:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  5051f8:	e004      	b.n	505204 <_l2cu_check_channel_congestion+0xba>
  5051fa:	1c40      	adds	r0, r0, #1
  5051fc:	b2c0      	uxtb	r0, r0
  5051fe:	4281      	cmp	r1, r0
  505200:	d8e1      	bhi.n	5051c6 <_l2cu_check_channel_congestion+0x7c>
  505202:	e7f7      	b.n	5051f4 <_l2cu_check_channel_congestion+0xaa>
  505204:	2002      	movs	r0, #2
  505206:	f778 f4d6 	bl	7dbb6 <A7dc46000>
  50520a:	8839      	ldrh	r1, [r7, #0]
  50520c:	4288      	cmp	r0, r1
  50520e:	d3f1      	bcc.n	5051f4 <_l2cu_check_channel_congestion+0xaa>
  505210:	f8b4 00d4 	ldrh.w	r0, [r4, #212]	@ 0xd4
  505214:	2800      	cmp	r0, #0
  505216:	d0ed      	beq.n	5051f4 <_l2cu_check_channel_congestion+0xaa>
  505218:	f8c4 60d8 	str.w	r6, [r4, #216]	@ 0xd8
  50521c:	6b20      	ldr	r0, [r4, #48]	@ 0x30
  50521e:	b138      	cbz	r0, 505230 <_l2cu_check_channel_congestion+0xe6>
  505220:	6983      	ldr	r3, [r0, #24]
  505222:	b12b      	cbz	r3, 505230 <_l2cu_check_channel_congestion+0xe6>
  505224:	8aa1      	ldrh	r1, [r4, #20]
  505226:	6e40      	ldr	r0, [r0, #100]	@ 0x64
  505228:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  50522c:	2201      	movs	r2, #1
  50522e:	4718      	bx	r3
  505230:	f8d9 1000 	ldr.w	r1, [r9]
  505234:	2000      	movs	r0, #0
  505236:	f891 106b 	ldrb.w	r1, [r1, #107]	@ 0x6b
  50523a:	1cc9      	adds	r1, r1, #3
  50523c:	e018      	b.n	505270 <_l2cu_check_channel_congestion+0x126>
  50523e:	6922      	ldr	r2, [r4, #16]
  505240:	f8d2 2088 	ldr.w	r2, [r2, #136]	@ 0x88
  505244:	eb02 0280 	add.w	r2, r2, r0, lsl #2
  505248:	6812      	ldr	r2, [r2, #0]
  50524a:	42a2      	cmp	r2, r4
  50524c:	d10e      	bne.n	50526c <_l2cu_check_channel_congestion+0x122>
  50524e:	ebc0 02c0 	rsb	r2, r0, r0, lsl #3
  505252:	6f29      	ldr	r1, [r5, #112]	@ 0x70
  505254:	eb0a 0082 	add.w	r0, sl, r2, lsl #2
  505258:	4408      	add	r0, r1
  50525a:	6802      	ldr	r2, [r0, #0]
  50525c:	2a00      	cmp	r2, #0
  50525e:	d0c9      	beq.n	5051f4 <_l2cu_check_channel_congestion+0xaa>
  505260:	6920      	ldr	r0, [r4, #16]
  505262:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  505266:	3048      	adds	r0, #72	@ 0x48
  505268:	2101      	movs	r1, #1
  50526a:	4710      	bx	r2
  50526c:	1c40      	adds	r0, r0, #1
  50526e:	b2c0      	uxtb	r0, r0
  505270:	4281      	cmp	r1, r0
  505272:	d8e4      	bhi.n	50523e <_l2cu_check_channel_congestion+0xf4>
  505274:	e7be      	b.n	5051f4 <_l2cu_check_channel_congestion+0xaa>
  505276:	0000      	.short	0x0000
  505278:	002100f2 	.word	0x002100f2
  50527c:	00209368 	.word	0x00209368
  505280:	00205f34 	.word	0x00205f34

00505284 <l2c_link_check_send_pkts_patch>:
  505284:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  505288:	f8df b24c 	ldr.w	fp, [pc, #588]	@ 5054d8 <l2cap_link_chk_pkt_start_patch+0x2a>
  50528c:	b087      	sub	sp, #28
  50528e:	0004      	movs	r4, r0
  505290:	f04f 0800 	mov.w	r8, #0
  505294:	f8db 0000 	ldr.w	r0, [fp]
  505298:	f8df a240 	ldr.w	sl, [pc, #576]	@ 5054dc <l2cap_link_chk_pkt_start_patch+0x2e>
  50529c:	4689      	mov	r9, r1
  50529e:	4615      	mov	r5, r2
  5052a0:	4647      	mov	r7, r8
  5052a2:	4646      	mov	r6, r8
  5052a4:	9005      	str	r0, [sp, #20]
  5052a6:	d018      	beq.n	5052da <l2c_link_check_send_pkts_patch+0x56>
  5052a8:	f8da 20a4 	ldr.w	r2, [sl, #164]	@ 0xa4
  5052ac:	b1aa      	cbz	r2, 5052da <l2c_link_check_send_pkts_patch+0x56>
  5052ae:	6ca0      	ldr	r0, [r4, #72]	@ 0x48
  5052b0:	9000      	str	r0, [sp, #0]
  5052b2:	f8b4 004c 	ldrh.w	r0, [r4, #76]	@ 0x4c
  5052b6:	f8ad 0004 	strh.w	r0, [sp, #4]
  5052ba:	f894 004e 	ldrb.w	r0, [r4, #78]	@ 0x4e
  5052be:	f88d 0006 	strb.w	r0, [sp, #6]
  5052c2:	7920      	ldrb	r0, [r4, #4]
  5052c4:	f88d 0007 	strb.w	r0, [sp, #7]
  5052c8:	8c20      	ldrh	r0, [r4, #32]
  5052ca:	f8ad 0008 	strh.w	r0, [sp, #8]
  5052ce:	4669      	mov	r1, sp
  5052d0:	200e      	movs	r0, #14
  5052d2:	9503      	str	r5, [sp, #12]
  5052d4:	4790      	blx	r2
  5052d6:	2801      	cmp	r0, #1
  5052d8:	d035      	beq.n	505346 <l2c_link_check_send_pkts_patch+0xc2>
  5052da:	f104 0070 	add.w	r0, r4, #112	@ 0x70
  5052de:	9004      	str	r0, [sp, #16]
  5052e0:	b18d      	cbz	r5, 505306 <l2c_link_check_send_pkts_patch+0x82>
  5052e2:	b184      	cbz	r4, 505306 <l2c_link_check_send_pkts_patch+0x82>
  5052e4:	f1b9 0f00 	cmp.w	r9, #0
  5052e8:	d005      	beq.n	5052f6 <l2c_link_check_send_pkts_patch+0x72>
  5052ea:	f8b9 0014 	ldrh.w	r0, [r9, #20]
  5052ee:	8028      	strh	r0, [r5, #0]
  5052f0:	f04f 0801 	mov.w	r8, #1
  5052f4:	e001      	b.n	5052fa <l2c_link_check_send_pkts_patch+0x76>
  5052f6:	20ff      	movs	r0, #255	@ 0xff
  5052f8:	8028      	strh	r0, [r5, #0]
  5052fa:	2000      	movs	r0, #0
  5052fc:	80e8      	strh	r0, [r5, #6]
  5052fe:	4629      	mov	r1, r5
  505300:	9804      	ldr	r0, [sp, #16]
  505302:	f778 f4fc 	bl	7dcfe <GKI_enqueue>
  505306:	4976      	ldr	r1, [pc, #472]	@ (5054e0 <l2cap_link_chk_pkt_start_patch+0x32>)
  505308:	68c8      	ldr	r0, [r1, #12]
  50530a:	2800      	cmp	r0, #0
  50530c:	d11b      	bne.n	505346 <l2c_link_check_send_pkts_patch+0xc2>
  50530e:	f1b8 0f00 	cmp.w	r8, #0
  505312:	d01b      	beq.n	50534c <l2c_link_check_send_pkts_patch+0xc8>
  505314:	f894 008e 	ldrb.w	r0, [r4, #142]	@ 0x8e
  505318:	2802      	cmp	r0, #2
  50531a:	d002      	beq.n	505322 <l2c_link_check_send_pkts_patch+0x9e>
  50531c:	2801      	cmp	r0, #1
  50531e:	d003      	beq.n	505328 <l2c_link_check_send_pkts_patch+0xa4>
  505320:	e005      	b.n	50532e <l2c_link_check_send_pkts_patch+0xaa>
  505322:	f8b1 0086 	ldrh.w	r0, [r1, #134]	@ 0x86
  505326:	e000      	b.n	50532a <l2c_link_check_send_pkts_patch+0xa6>
  505328:	8848      	ldrh	r0, [r1, #2]
  50532a:	2800      	cmp	r0, #0
  50532c:	d00b      	beq.n	505346 <l2c_link_check_send_pkts_patch+0xc2>
  50532e:	6de0      	ldr	r0, [r4, #92]	@ 0x5c
  505330:	2800      	cmp	r0, #0
  505332:	d108      	bne.n	505346 <l2c_link_check_send_pkts_patch+0xc2>
  505334:	9804      	ldr	r0, [sp, #16]
  505336:	f778 f539 	bl	7ddac <GKI_dequeue>
  50533a:	2800      	cmp	r0, #0
  50533c:	d003      	beq.n	505346 <l2c_link_check_send_pkts_patch+0xc2>
  50533e:	4601      	mov	r1, r0
  505340:	4620      	mov	r0, r4
  505342:	f731 f068 	bl	36416 <A4ae85000>
  505346:	b007      	add	sp, #28
  505348:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50534c:	f8db 0000 	ldr.w	r0, [fp]
  505350:	4688      	mov	r8, r1
  505352:	6909      	ldr	r1, [r1, #16]
  505354:	ebc0 1000 	rsb	r0, r0, r0, lsl #4
  505358:	eb00 0040 	add.w	r0, r0, r0, lsl #1
  50535c:	eb01 0480 	add.w	r4, r1, r0, lsl #2
  505360:	e052      	b.n	505408 <l2c_link_check_send_pkts_patch+0x184>
  505362:	f894 008e 	ldrb.w	r0, [r4, #142]	@ 0x8e
  505366:	2802      	cmp	r0, #2
  505368:	d002      	beq.n	505370 <l2c_link_check_send_pkts_patch+0xec>
  50536a:	2801      	cmp	r0, #1
  50536c:	d003      	beq.n	505376 <l2c_link_check_send_pkts_patch+0xf2>
  50536e:	e005      	b.n	50537c <l2c_link_check_send_pkts_patch+0xf8>
  505370:	f8b8 0086 	ldrh.w	r0, [r8, #134]	@ 0x86
  505374:	e001      	b.n	50537a <l2c_link_check_send_pkts_patch+0xf6>
  505376:	f8b8 0002 	ldrh.w	r0, [r8, #2]
  50537a:	b3e8      	cbz	r0, 5053f8 <l2c_link_check_send_pkts_patch+0x174>
  50537c:	f8d8 508c 	ldr.w	r5, [r8, #140]	@ 0x8c
  505380:	b1c5      	cbz	r5, 5053b4 <l2c_link_check_send_pkts_patch+0x130>
  505382:	6928      	ldr	r0, [r5, #16]
  505384:	6dc0      	ldr	r0, [r0, #92]	@ 0x5c
  505386:	b9a8      	cbnz	r0, 5053b4 <l2c_link_check_send_pkts_patch+0x130>
  505388:	f8b5 00d4 	ldrh.w	r0, [r5, #212]	@ 0xd4
  50538c:	b190      	cbz	r0, 5053b4 <l2c_link_check_send_pkts_patch+0x130>
  50538e:	f105 00cc 	add.w	r0, r5, #204	@ 0xcc
  505392:	f778 f50b 	bl	7ddac <GKI_dequeue>
  505396:	ea5f 0900 	movs.w	r9, r0
  50539a:	d00b      	beq.n	5053b4 <l2c_link_check_send_pkts_patch+0x130>
  50539c:	4628      	mov	r0, r5
  50539e:	f764 f5a3 	bl	69ee8 <A640488e0>
  5053a2:	4629      	mov	r1, r5
  5053a4:	4648      	mov	r0, r9
  5053a6:	f763 f7d0 	bl	6934a <A99981600>
  5053aa:	6928      	ldr	r0, [r5, #16]
  5053ac:	4649      	mov	r1, r9
  5053ae:	f731 f032 	bl	36416 <A4ae85000>
  5053b2:	e029      	b.n	505408 <l2c_link_check_send_pkts_patch+0x184>
  5053b4:	6820      	ldr	r0, [r4, #0]
  5053b6:	b1a0      	cbz	r0, 5053e2 <l2c_link_check_send_pkts_patch+0x15e>
  5053b8:	6de0      	ldr	r0, [r4, #92]	@ 0x5c
  5053ba:	b990      	cbnz	r0, 5053e2 <l2c_link_check_send_pkts_patch+0x15e>
  5053bc:	7920      	ldrb	r0, [r4, #4]
  5053be:	2804      	cmp	r0, #4
  5053c0:	d10f      	bne.n	5053e2 <l2c_link_check_send_pkts_patch+0x15e>
  5053c2:	f104 0070 	add.w	r0, r4, #112	@ 0x70
  5053c6:	f778 f4f1 	bl	7ddac <GKI_dequeue>
  5053ca:	b128      	cbz	r0, 5053d8 <l2c_link_check_send_pkts_patch+0x154>
  5053cc:	4601      	mov	r1, r0
  5053ce:	4620      	mov	r0, r4
  5053d0:	f731 f021 	bl	36416 <A4ae85000>
  5053d4:	2701      	movs	r7, #1
  5053d6:	e017      	b.n	505408 <l2c_link_check_send_pkts_patch+0x184>
  5053d8:	4620      	mov	r0, r4
  5053da:	f764 f5fe 	bl	69fda <A52e4dc00>
  5053de:	2800      	cmp	r0, #0
  5053e0:	d1f4      	bne.n	5053cc <l2c_link_check_send_pkts_patch+0x148>
  5053e2:	f8db 0000 	ldr.w	r0, [fp]
  5053e6:	1c76      	adds	r6, r6, #1
  5053e8:	1c40      	adds	r0, r0, #1
  5053ea:	f8cb 0000 	str.w	r0, [fp]
  5053ee:	f89a 20ad 	ldrb.w	r2, [sl, #173]	@ 0xad
  5053f2:	4282      	cmp	r2, r0
  5053f4:	d107      	bne.n	505406 <l2c_link_check_send_pkts_patch+0x182>
  5053f6:	e000      	b.n	5053fa <l2c_link_check_send_pkts_patch+0x176>
  5053f8:	e00a      	b.n	505410 <l2c_link_check_send_pkts_patch+0x18c>
  5053fa:	2000      	movs	r0, #0
  5053fc:	f8cb 0000 	str.w	r0, [fp]
  505400:	f8d8 4010 	ldr.w	r4, [r8, #16]
  505404:	e000      	b.n	505408 <l2c_link_check_send_pkts_patch+0x184>
  505406:	34b4      	adds	r4, #180	@ 0xb4
  505408:	f89a 00ad 	ldrb.w	r0, [sl, #173]	@ 0xad
  50540c:	42b0      	cmp	r0, r6
  50540e:	dca8      	bgt.n	505362 <l2c_link_check_send_pkts_patch+0xde>
  505410:	2f00      	cmp	r7, #0
  505412:	d098      	beq.n	505346 <l2c_link_check_send_pkts_patch+0xc2>
  505414:	9a05      	ldr	r2, [sp, #20]
  505416:	f8db 0000 	ldr.w	r0, [fp]
  50541a:	4659      	mov	r1, fp
  50541c:	4282      	cmp	r2, r0
  50541e:	d192      	bne.n	505346 <l2c_link_check_send_pkts_patch+0xc2>
  505420:	1c40      	adds	r0, r0, #1
  505422:	6008      	str	r0, [r1, #0]
  505424:	f89a 20ad 	ldrb.w	r2, [sl, #173]	@ 0xad
  505428:	4282      	cmp	r2, r0
  50542a:	d18c      	bne.n	505346 <l2c_link_check_send_pkts_patch+0xc2>
  50542c:	2000      	movs	r0, #0
  50542e:	f8cb 0000 	str.w	r0, [fp]
  505432:	e788      	b.n	505346 <l2c_link_check_send_pkts_patch+0xc2>

00505434 <l2cap_link_flush_tx_complete_pending_table_patch>:
  505434:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  505438:	4e29      	ldr	r6, [pc, #164]	@ (5054e0 <l2cap_link_chk_pkt_start_patch+0x32>)
  50543a:	4680      	mov	r8, r0
  50543c:	6931      	ldr	r1, [r6, #16]
  50543e:	1a40      	subs	r0, r0, r1
  505440:	21b4      	movs	r1, #180	@ 0xb4
  505442:	fbb0 f0f1 	udiv	r0, r0, r1
  505446:	b2c7      	uxtb	r7, r0
  505448:	2400      	movs	r4, #0
  50544a:	e02a      	b.n	5054a2 <l2cap_link_flush_tx_complete_pending_table_patch+0x6e>
  50544c:	eb04 0544 	add.w	r5, r4, r4, lsl #1
  505450:	f8d6 0090 	ldr.w	r0, [r6, #144]	@ 0x90
  505454:	1c69      	adds	r1, r5, #1
  505456:	5c41      	ldrb	r1, [r0, r1]
  505458:	42b9      	cmp	r1, r7
  50545a:	d120      	bne.n	50549e <l2cap_link_flush_tx_complete_pending_table_patch+0x6a>
  50545c:	5d41      	ldrb	r1, [r0, r5]
  50545e:	29ff      	cmp	r1, #255	@ 0xff
  505460:	d017      	beq.n	505492 <l2cap_link_flush_tx_complete_pending_table_patch+0x5e>
  505462:	4640      	mov	r0, r8
  505464:	f764 f511 	bl	69e8a <A8bda4e00>
  505468:	b118      	cbz	r0, 505472 <l2cap_link_flush_tx_complete_pending_table_patch+0x3e>
  50546a:	2200      	movs	r2, #0
  50546c:	2123      	movs	r1, #35	@ 0x23
  50546e:	f740 f3c0 	bl	45bf2 <A56447c00>
  505472:	f896 2094 	ldrb.w	r2, [r6, #148]	@ 0x94
  505476:	1e50      	subs	r0, r2, #1
  505478:	42a0      	cmp	r0, r4
  50547a:	dd0a      	ble.n	505492 <l2cap_link_flush_tx_complete_pending_table_patch+0x5e>
  50547c:	f8d6 0090 	ldr.w	r0, [r6, #144]	@ 0x90
  505480:	1ce9      	adds	r1, r5, #3
  505482:	1b12      	subs	r2, r2, r4
  505484:	4401      	add	r1, r0
  505486:	1e52      	subs	r2, r2, #1
  505488:	4428      	add	r0, r5
  50548a:	eb02 0242 	add.w	r2, r2, r2, lsl #1
  50548e:	f74f f0fa 	bl	54686 <__aeabi_memcpy>
  505492:	f896 0094 	ldrb.w	r0, [r6, #148]	@ 0x94
  505496:	1e40      	subs	r0, r0, #1
  505498:	f886 0094 	strb.w	r0, [r6, #148]	@ 0x94
  50549c:	e001      	b.n	5054a2 <l2cap_link_flush_tx_complete_pending_table_patch+0x6e>
  50549e:	1c64      	adds	r4, r4, #1
  5054a0:	b2e4      	uxtb	r4, r4
  5054a2:	f896 0094 	ldrb.w	r0, [r6, #148]	@ 0x94
  5054a6:	42a0      	cmp	r0, r4
  5054a8:	d8d0      	bhi.n	50544c <l2cap_link_flush_tx_complete_pending_table_patch+0x18>
  5054aa:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

005054ae <l2cap_link_chk_pkt_start_patch>:
  5054ae:	b570      	push	{r4, r5, r6, lr}
  5054b0:	460c      	mov	r4, r1
  5054b2:	0005      	movs	r5, r0
  5054b4:	d006      	beq.n	5054c4 <l2cap_link_chk_pkt_start_patch+0x16>
  5054b6:	f778 f2db 	bl	7da70 <GKI_get_buf_size>
  5054ba:	340c      	adds	r4, #12
  5054bc:	42a0      	cmp	r0, r4
  5054be:	d301      	bcc.n	5054c4 <l2cap_link_chk_pkt_start_patch+0x16>
  5054c0:	2001      	movs	r0, #1
  5054c2:	bd70      	pop	{r4, r5, r6, pc}
  5054c4:	4628      	mov	r0, r5
  5054c6:	f778 f2f5 	bl	7dab4 <GKI_freebuf>
  5054ca:	a106      	add	r1, pc, #24	@ (adr r1, 5054e4 <l2cap_link_chk_pkt_start_patch+0x36>)
  5054cc:	f64f 70f7 	movw	r0, #65527	@ 0xfff7
  5054d0:	f706 f4f8 	bl	bec4 <Aaf2ccf80>
  5054d4:	2000      	movs	r0, #0
  5054d6:	bd70      	pop	{r4, r5, r6, pc}
  5054d8:	002100f4 	.word	0x002100f4
  5054dc:	0020c0d8 	.word	0x0020c0d8
  5054e0:	00209368 	.word	0x00209368
  5054e4:	6163326c 	.word	0x6163326c
  5054e8:	696c5f70 	.word	0x696c5f70
  5054ec:	635f6b6e 	.word	0x635f6b6e
  5054f0:	705f6b68 	.word	0x705f6b68
  5054f4:	735f746b 	.word	0x735f746b
  5054f8:	74726174 	.word	0x74726174
  5054fc:	7264203a 	.word	0x7264203a
  505500:	6970706f 	.word	0x6970706f
  505504:	6820676e 	.word	0x6820676e
  505508:	70206963 	.word	0x70206963
  50550c:	656b6361 	.word	0x656b6361
  505510:	00000074 	.word	0x00000074

00505514 <_l2cu_process_fixed_disc_cback>:
  505514:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  505518:	4605      	mov	r5, r0
  50551a:	f890 607c 	ldrb.w	r6, [r0, #124]	@ 0x7c
  50551e:	f890 008e 	ldrb.w	r0, [r0, #142]	@ 0x8e
  505522:	f04f 0a00 	mov.w	sl, #0
  505526:	2802      	cmp	r0, #2
  505528:	d101      	bne.n	50552e <_l2cu_process_fixed_disc_cback+0x1a>
  50552a:	f885 a07c 	strb.w	sl, [r5, #124]	@ 0x7c
  50552e:	f105 0048 	add.w	r0, r5, #72	@ 0x48
  505532:	2400      	movs	r4, #0
  505534:	f8df 81a4 	ldr.w	r8, [pc, #420]	@ 5056dc <l2cu_send_peer_info_rsp_patch+0xc6>
  505538:	f04f 0904 	mov.w	r9, #4
  50553c:	f8df b1a0 	ldr.w	fp, [pc, #416]	@ 5056e0 <l2cu_send_peer_info_rsp_patch+0xca>
  505540:	9000      	str	r0, [sp, #0]
  505542:	e033      	b.n	5055ac <_l2cu_process_fixed_disc_cback+0x98>
  505544:	f8d5 0088 	ldr.w	r0, [r5, #136]	@ 0x88
  505548:	eb00 0184 	add.w	r1, r0, r4, lsl #2
  50554c:	6808      	ldr	r0, [r1, #0]
  50554e:	b1a0      	cbz	r0, 50557a <_l2cu_process_fixed_disc_cback+0x66>
  505550:	6aea      	ldr	r2, [r5, #44]	@ 0x2c
  505552:	4290      	cmp	r0, r2
  505554:	d029      	beq.n	5055aa <_l2cu_process_fixed_disc_cback+0x96>
  505556:	ebc4 07c4 	rsb	r7, r4, r4, lsl #3
  50555a:	f8d8 2070 	ldr.w	r2, [r8, #112]	@ 0x70
  50555e:	eb09 0787 	add.w	r7, r9, r7, lsl #2
  505562:	443a      	add	r2, r7
  505564:	6812      	ldr	r2, [r2, #0]
  505566:	b302      	cbz	r2, 5055aa <_l2cu_process_fixed_disc_cback+0x96>
  505568:	f8c1 a000 	str.w	sl, [r1]
  50556c:	f763 f300 	bl	68b70 <Adf051e00>
  505570:	f8d8 0070 	ldr.w	r0, [r8, #112]	@ 0x70
  505574:	4438      	add	r0, r7
  505576:	6807      	ldr	r7, [r0, #0]
  505578:	e010      	b.n	50559c <_l2cu_process_fixed_disc_cback+0x88>
  50557a:	1d21      	adds	r1, r4, #4
  50557c:	2001      	movs	r0, #1
  50557e:	4088      	lsls	r0, r1
  505580:	4230      	tst	r0, r6
  505582:	d102      	bne.n	50558a <_l2cu_process_fixed_disc_cback+0x76>
  505584:	ea56 0004 	orrs.w	r0, r6, r4
  505588:	d10f      	bne.n	5055aa <_l2cu_process_fixed_disc_cback+0x96>
  50558a:	ebc4 02c4 	rsb	r2, r4, r4, lsl #3
  50558e:	f8d8 1070 	ldr.w	r1, [r8, #112]	@ 0x70
  505592:	eb09 0082 	add.w	r0, r9, r2, lsl #2
  505596:	4408      	add	r0, r1
  505598:	6807      	ldr	r7, [r0, #0]
  50559a:	b137      	cbz	r7, 5055aa <_l2cu_process_fixed_disc_cback+0x96>
  50559c:	f895 308e 	ldrb.w	r3, [r5, #142]	@ 0x8e
  5055a0:	f8b5 208c 	ldrh.w	r2, [r5, #140]	@ 0x8c
  5055a4:	2100      	movs	r1, #0
  5055a6:	9800      	ldr	r0, [sp, #0]
  5055a8:	47b8      	blx	r7
  5055aa:	1c64      	adds	r4, r4, #1
  5055ac:	f8db 0000 	ldr.w	r0, [fp]
  5055b0:	f890 006b 	ldrb.w	r0, [r0, #107]	@ 0x6b
  5055b4:	1cc0      	adds	r0, r0, #3
  5055b6:	42a0      	cmp	r0, r4
  5055b8:	dcc4      	bgt.n	505544 <_l2cu_process_fixed_disc_cback+0x30>
  5055ba:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

005055be <l2cu_release_lcb_patch>:
  5055be:	b510      	push	{r4, lr}
  5055c0:	f890 108e 	ldrb.w	r1, [r0, #142]	@ 0x8e
  5055c4:	2902      	cmp	r1, #2
  5055c6:	d109      	bne.n	5055dc <l2cu_release_lcb_patch+0x1e>
  5055c8:	4944      	ldr	r1, [pc, #272]	@ (5056dc <l2cu_send_peer_info_rsp_patch+0xc6>)
  5055ca:	2206      	movs	r2, #6
  5055cc:	3180      	adds	r1, #128	@ 0x80
  5055ce:	3048      	adds	r0, #72	@ 0x48
  5055d0:	f778 f47a 	bl	7dec8 <memcmp>
  5055d4:	2800      	cmp	r0, #0
  5055d6:	d101      	bne.n	5055dc <l2cu_release_lcb_patch+0x1e>
  5055d8:	4940      	ldr	r1, [pc, #256]	@ (5056dc <l2cu_send_peer_info_rsp_patch+0xc6>)
  5055da:	67c8      	str	r0, [r1, #124]	@ 0x7c
  5055dc:	bd10      	pop	{r4, pc}

005055de <l2cu_find_ccb_by_cid_patch>:
  5055de:	4b41      	ldr	r3, [pc, #260]	@ (5056e4 <l2cu_send_peer_info_rsp_patch+0xce>)
  5055e0:	b510      	push	{r4, lr}
  5055e2:	4602      	mov	r2, r0
  5055e4:	f893 30ae 	ldrb.w	r3, [r3, #174]	@ 0xae
  5055e8:	f1a1 0040 	sub.w	r0, r1, #64	@ 0x40
  5055ec:	4283      	cmp	r3, r0
  5055ee:	dd10      	ble.n	505612 <l2cu_find_ccb_by_cid_patch+0x34>
  5055f0:	4b3a      	ldr	r3, [pc, #232]	@ (5056dc <l2cu_send_peer_info_rsp_patch+0xc6>)
  5055f2:	ebc0 1440 	rsb	r4, r0, r0, lsl #5
  5055f6:	eb04 1080 	add.w	r0, r4, r0, lsl #6
  5055fa:	695b      	ldr	r3, [r3, #20]
  5055fc:	eb03 0080 	add.w	r0, r3, r0, lsl #2
  505600:	6803      	ldr	r3, [r0, #0]
  505602:	b133      	cbz	r3, 505612 <l2cu_find_ccb_by_cid_patch+0x34>
  505604:	b112      	cbz	r2, 50560c <l2cu_find_ccb_by_cid_patch+0x2e>
  505606:	6903      	ldr	r3, [r0, #16]
  505608:	4293      	cmp	r3, r2
  50560a:	d102      	bne.n	505612 <l2cu_find_ccb_by_cid_patch+0x34>
  50560c:	8a82      	ldrh	r2, [r0, #20]
  50560e:	428a      	cmp	r2, r1
  505610:	d000      	beq.n	505614 <l2cu_find_ccb_by_cid_patch+0x36>
  505612:	2000      	movs	r0, #0
  505614:	bd10      	pop	{r4, pc}

00505616 <l2cu_send_peer_info_rsp_patch>:
  505616:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  50561a:	460b      	mov	r3, r1
  50561c:	2104      	movs	r1, #4
  50561e:	4615      	mov	r5, r2
  505620:	4680      	mov	r8, r0
  505622:	2a02      	cmp	r2, #2
  505624:	d004      	beq.n	505630 <l2cu_send_peer_info_rsp_patch+0x1a>
  505626:	2d03      	cmp	r5, #3
  505628:	d004      	beq.n	505634 <l2cu_send_peer_info_rsp_patch+0x1e>
  50562a:	2d01      	cmp	r5, #1
  50562c:	d004      	beq.n	505638 <l2cu_send_peer_info_rsp_patch+0x22>
  50562e:	e004      	b.n	50563a <l2cu_send_peer_info_rsp_patch+0x24>
  505630:	2108      	movs	r1, #8
  505632:	e002      	b.n	50563a <l2cu_send_peer_info_rsp_patch+0x24>
  505634:	210c      	movs	r1, #12
  505636:	e000      	b.n	50563a <l2cu_send_peer_info_rsp_patch+0x24>
  505638:	2106      	movs	r1, #6
  50563a:	220b      	movs	r2, #11
  50563c:	f763 f372 	bl	68d24 <A2f17e600>
  505640:	0002      	movs	r2, r0
  505642:	d049      	beq.n	5056d8 <l2cu_send_peer_info_rsp_patch+0xc2>
  505644:	2000      	movs	r0, #0
  505646:	8295      	strh	r5, [r2, #20]
  505648:	f102 0316 	add.w	r3, r2, #22
  50564c:	2d02      	cmp	r5, #2
  50564e:	d00b      	beq.n	505668 <l2cu_send_peer_info_rsp_patch+0x52>
  505650:	2401      	movs	r4, #1
  505652:	2d03      	cmp	r5, #3
  505654:	d011      	beq.n	50567a <l2cu_send_peer_info_rsp_patch+0x64>
  505656:	2d01      	cmp	r5, #1
  505658:	d036      	beq.n	5056c8 <l2cu_send_peer_info_rsp_patch+0xb2>
  50565a:	801c      	strh	r4, [r3, #0]
  50565c:	4640      	mov	r0, r8
  50565e:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  505662:	2100      	movs	r1, #0
  505664:	f730 b759 	b.w	3651a <A69f26c00>
  505668:	f823 0b02 	strh.w	r0, [r3], #2
  50566c:	f898 108e 	ldrb.w	r1, [r8, #142]	@ 0x8e
  505670:	2902      	cmp	r1, #2
  505672:	d000      	beq.n	505676 <l2cu_send_peer_info_rsp_patch+0x60>
  505674:	20a8      	movs	r0, #168	@ 0xa8
  505676:	6018      	str	r0, [r3, #0]
  505678:	e7f0      	b.n	50565c <l2cu_send_peer_info_rsp_patch+0x46>
  50567a:	f823 0b02 	strh.w	r0, [r3], #2
  50567e:	2100      	movs	r1, #0
  505680:	6018      	str	r0, [r3, #0]
  505682:	6058      	str	r0, [r3, #4]
  505684:	2002      	movs	r0, #2
  505686:	7018      	strb	r0, [r3, #0]
  505688:	2004      	movs	r0, #4
  50568a:	f8df c050 	ldr.w	ip, [pc, #80]	@ 5056dc <l2cu_send_peer_info_rsp_patch+0xc6>
  50568e:	4f14      	ldr	r7, [pc, #80]	@ (5056e0 <l2cu_send_peer_info_rsp_patch+0xca>)
  505690:	e00f      	b.n	5056b2 <l2cu_send_peer_info_rsp_patch+0x9c>
  505692:	ebc1 06c1 	rsb	r6, r1, r1, lsl #3
  505696:	f8dc 5070 	ldr.w	r5, [ip, #112]	@ 0x70
  50569a:	eb00 0686 	add.w	r6, r0, r6, lsl #2
  50569e:	4435      	add	r5, r6
  5056a0:	682d      	ldr	r5, [r5, #0]
  5056a2:	b12d      	cbz	r5, 5056b0 <l2cu_send_peer_info_rsp_patch+0x9a>
  5056a4:	781d      	ldrb	r5, [r3, #0]
  5056a6:	1d0e      	adds	r6, r1, #4
  5056a8:	fa04 f606 	lsl.w	r6, r4, r6
  5056ac:	4335      	orrs	r5, r6
  5056ae:	701d      	strb	r5, [r3, #0]
  5056b0:	1c49      	adds	r1, r1, #1
  5056b2:	683d      	ldr	r5, [r7, #0]
  5056b4:	f895 506b 	ldrb.w	r5, [r5, #107]	@ 0x6b
  5056b8:	1ced      	adds	r5, r5, #3
  5056ba:	428d      	cmp	r5, r1
  5056bc:	dce9      	bgt.n	505692 <l2cu_send_peer_info_rsp_patch+0x7c>
  5056be:	7818      	ldrb	r0, [r3, #0]
  5056c0:	f000 008e 	and.w	r0, r0, #142	@ 0x8e
  5056c4:	7018      	strb	r0, [r3, #0]
  5056c6:	e7c9      	b.n	50565c <l2cu_send_peer_info_rsp_patch+0x46>
  5056c8:	f823 0b02 	strh.w	r0, [r3], #2
  5056cc:	4806      	ldr	r0, [pc, #24]	@ (5056e8 <l2cu_send_peer_info_rsp_patch+0xd2>)
  5056ce:	6800      	ldr	r0, [r0, #0]
  5056d0:	8900      	ldrh	r0, [r0, #8]
  5056d2:	3810      	subs	r0, #16
  5056d4:	8018      	strh	r0, [r3, #0]
  5056d6:	e7c1      	b.n	50565c <l2cu_send_peer_info_rsp_patch+0x46>
  5056d8:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  5056dc:	00209368 	.word	0x00209368
  5056e0:	00205f34 	.word	0x00205f34
  5056e4:	0020c0d8 	.word	0x0020c0d8
  5056e8:	00205f38 	.word	0x00205f38

005056ec <mpaf_remove_pending_msg>:
  5056ec:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  5056f0:	2500      	movs	r5, #0
  5056f2:	4606      	mov	r6, r0
  5056f4:	4689      	mov	r9, r1
  5056f6:	46a8      	mov	r8, r5
  5056f8:	f779 f2db 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  5056fc:	4607      	mov	r7, r0
  5056fe:	69f4      	ldr	r4, [r6, #28]
  505700:	f24a 0005 	movw	r0, #40965	@ 0xa005
  505704:	e007      	b.n	505716 <mpaf_remove_pending_msg+0x2a>
  505706:	6861      	ldr	r1, [r4, #4]
  505708:	4281      	cmp	r1, r0
  50570a:	d102      	bne.n	505712 <mpaf_remove_pending_msg+0x26>
  50570c:	68e2      	ldr	r2, [r4, #12]
  50570e:	454a      	cmp	r2, r9
  505710:	d006      	beq.n	505720 <mpaf_remove_pending_msg+0x34>
  505712:	4625      	mov	r5, r4
  505714:	6824      	ldr	r4, [r4, #0]
  505716:	2c00      	cmp	r4, #0
  505718:	d1f5      	bne.n	505706 <mpaf_remove_pending_msg+0x1a>
  50571a:	f1b8 0f00 	cmp.w	r8, #0
  50571e:	d014      	beq.n	50574a <mpaf_remove_pending_msg+0x5e>
  505720:	6820      	ldr	r0, [r4, #0]
  505722:	b1bd      	cbz	r5, 505754 <mpaf_remove_pending_msg+0x68>
  505724:	6028      	str	r0, [r5, #0]
  505726:	6a30      	ldr	r0, [r6, #32]
  505728:	42a0      	cmp	r0, r4
  50572a:	d100      	bne.n	50572e <mpaf_remove_pending_msg+0x42>
  50572c:	6235      	str	r5, [r6, #32]
  50572e:	f04f 31ff 	mov.w	r1, #4294967295
  505732:	f106 0024 	add.w	r0, r6, #36	@ 0x24
  505736:	f779 f2a9 	bl	7ec8c <A129d9000>
  50573a:	4638      	mov	r0, r7
  50573c:	f779 f2bd 	bl	7ecba <_tx_v7m_set_int>
  505740:	4620      	mov	r0, r4
  505742:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  505746:	f6fc b4c5 	b.w	20d4 <A254bdf00>
  50574a:	4638      	mov	r0, r7
  50574c:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  505750:	f779 b2b3 	b.w	7ecba <_tx_v7m_set_int>
  505754:	61f0      	str	r0, [r6, #28]
  505756:	e7e6      	b.n	505726 <mpaf_remove_pending_msg+0x3a>

00505758 <_mpaf_timer_stop>:
  505758:	b510      	push	{r4, lr}
  50575a:	4604      	mov	r4, r0
  50575c:	f77a f175 	bl	7fa4a <osapi_deactivateTimer>
  505760:	f894 0021 	ldrb.w	r0, [r4, #33]	@ 0x21
  505764:	2800      	cmp	r0, #0
  505766:	d006      	beq.n	505776 <_mpaf_timer_stop+0x1e>
  505768:	4621      	mov	r1, r4
  50576a:	4812      	ldr	r0, [pc, #72]	@ (5057b4 <_mpaf_execute_timer_cback+0x3c>)
  50576c:	f7ff ffbe 	bl	5056ec <mpaf_remove_pending_msg>
  505770:	2000      	movs	r0, #0
  505772:	f884 0021 	strb.w	r0, [r4, #33]	@ 0x21
  505776:	bd10      	pop	{r4, pc}

00505778 <_mpaf_execute_timer_cback>:
  505778:	b510      	push	{r4, lr}
  50577a:	0004      	movs	r4, r0
  50577c:	d001      	beq.n	505782 <_mpaf_execute_timer_cback+0xa>
  50577e:	6a60      	ldr	r0, [r4, #36]	@ 0x24
  505780:	b918      	cbnz	r0, 50578a <_mpaf_execute_timer_cback+0x12>
  505782:	490d      	ldr	r1, [pc, #52]	@ (5057b8 <_mpaf_execute_timer_cback+0x40>)
  505784:	2010      	movs	r0, #16
  505786:	f779 f588 	bl	7f29a <Aa57c5e00>
  50578a:	f779 f292 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  50578e:	2200      	movs	r2, #0
  505790:	f884 2021 	strb.w	r2, [r4, #33]	@ 0x21
  505794:	f779 f291 	bl	7ecba <_tx_v7m_set_int>
  505798:	4908      	ldr	r1, [pc, #32]	@ (5057bc <_mpaf_execute_timer_cback+0x44>)
  50579a:	428c      	cmp	r4, r1
  50579c:	d002      	beq.n	5057a4 <_mpaf_execute_timer_cback+0x2c>
  50579e:	4908      	ldr	r1, [pc, #32]	@ (5057c0 <_mpaf_execute_timer_cback+0x48>)
  5057a0:	428c      	cmp	r4, r1
  5057a2:	d101      	bne.n	5057a8 <_mpaf_execute_timer_cback+0x30>
  5057a4:	6920      	ldr	r0, [r4, #16]
  5057a6:	e000      	b.n	5057aa <_mpaf_execute_timer_cback+0x32>
  5057a8:	6b60      	ldr	r0, [r4, #52]	@ 0x34
  5057aa:	6a61      	ldr	r1, [r4, #36]	@ 0x24
  5057ac:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  5057b0:	4708      	bx	r1
  5057b2:	0000      	.short	0x0000
  5057b4:	0020c07c 	.word	0x0020c07c
  5057b8:	81000204 	.word	0x81000204
  5057bc:	0020f600 	.word	0x0020f600
  5057c0:	0020f630 	.word	0x0020f630

005057c4 <PORT_CloseInd_patch>:
  5057c4:	b4f0      	push	{r4, r5, r6, r7}
  5057c6:	f8df c04c 	ldr.w	ip, [pc, #76]	@ 505814 <PORT_CloseInd_patch+0x50>
  5057ca:	2200      	movs	r2, #0
  5057cc:	2502      	movs	r5, #2
  5057ce:	f8dc 3080 	ldr.w	r3, [ip, #128]	@ 0x80
  5057d2:	e018      	b.n	505806 <PORT_CloseInd_patch+0x42>
  5057d4:	f813 1012 	ldrb.w	r1, [r3, r2, lsl #1]
  5057d8:	f8b0 6068 	ldrh.w	r6, [r0, #104]	@ 0x68
  5057dc:	42b1      	cmp	r1, r6
  5057de:	d110      	bne.n	505802 <PORT_CloseInd_patch+0x3e>
  5057e0:	4611      	mov	r1, r2
  5057e2:	1e64      	subs	r4, r4, #1
  5057e4:	e008      	b.n	5057f8 <PORT_CloseInd_patch+0x34>
  5057e6:	eb05 0741 	add.w	r7, r5, r1, lsl #1
  5057ea:	eb03 0641 	add.w	r6, r3, r1, lsl #1
  5057ee:	441f      	add	r7, r3
  5057f0:	1c49      	adds	r1, r1, #1
  5057f2:	883f      	ldrh	r7, [r7, #0]
  5057f4:	8037      	strh	r7, [r6, #0]
  5057f6:	b289      	uxth	r1, r1
  5057f8:	428c      	cmp	r4, r1
  5057fa:	dcf4      	bgt.n	5057e6 <PORT_CloseInd_patch+0x22>
  5057fc:	f8ac 4086 	strh.w	r4, [ip, #134]	@ 0x86
  505800:	e001      	b.n	505806 <PORT_CloseInd_patch+0x42>
  505802:	1c52      	adds	r2, r2, #1
  505804:	b292      	uxth	r2, r2
  505806:	f8bc 4086 	ldrh.w	r4, [ip, #134]	@ 0x86
  50580a:	4294      	cmp	r4, r2
  50580c:	d8e2      	bhi.n	5057d4 <PORT_CloseInd_patch+0x10>
  50580e:	bcf0      	pop	{r4, r5, r6, r7}
  505810:	f71b b754 	b.w	216bc <Aa001d600>
  505814:	0020940c 	.word	0x0020940c

00505818 <GATT_check_congestion>:
  505818:	b570      	push	{r4, r5, r6, lr}
  50581a:	0a00      	lsrs	r0, r0, #8
  50581c:	f761 f453 	bl	670c6 <A8443a400>
  505820:	4604      	mov	r4, r0
  505822:	2004      	movs	r0, #4
  505824:	f72c f09a 	bl	3195c <A9ff15800>
  505828:	4605      	mov	r5, r0
  50582a:	b184      	cbz	r4, 50584e <GATT_check_congestion+0x36>
  50582c:	2102      	movs	r1, #2
  50582e:	f104 000d 	add.w	r0, r4, #13
  505832:	f763 f0a1 	bl	68978 <A6b717c00>
  505836:	b150      	cbz	r0, 50584e <GATT_check_congestion+0x36>
  505838:	f8d0 0088 	ldr.w	r0, [r0, #136]	@ 0x88
  50583c:	eb00 0085 	add.w	r0, r0, r5, lsl #2
  505840:	6800      	ldr	r0, [r0, #0]
  505842:	f8d0 00d8 	ldr.w	r0, [r0, #216]	@ 0xd8
  505846:	2800      	cmp	r0, #0
  505848:	d000      	beq.n	50584c <GATT_check_congestion+0x34>
  50584a:	208f      	movs	r0, #143	@ 0x8f
  50584c:	bd70      	pop	{r4, r5, r6, pc}
  50584e:	2087      	movs	r0, #135	@ 0x87
  505850:	bd70      	pop	{r4, r5, r6, pc}

00505852 <_wiced_bt_gatt_send_write>:
  505852:	b570      	push	{r4, r5, r6, lr}
  505854:	460c      	mov	r4, r1
  505856:	1e40      	subs	r0, r0, #1
  505858:	b2c0      	uxtb	r0, r0
  50585a:	2102      	movs	r1, #2
  50585c:	eb01 2600 	add.w	r6, r1, r0, lsl #8
  505860:	4615      	mov	r5, r2
  505862:	4630      	mov	r0, r6
  505864:	f7ff ffd8 	bl	505818 <GATT_check_congestion>
  505868:	2800      	cmp	r0, #0
  50586a:	d106      	bne.n	50587a <_wiced_bt_gatt_send_write+0x28>
  50586c:	462a      	mov	r2, r5
  50586e:	4621      	mov	r1, r4
  505870:	4630      	mov	r0, r6
  505872:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  505876:	f74a b262 	b.w	4fd3e <Ae69aa800>
  50587a:	bd70      	pop	{r4, r5, r6, pc}

0050587c <btm_ble_update_static_address>:
  50587c:	b570      	push	{r4, r5, r6, lr}
  50587e:	4605      	mov	r5, r0
  505880:	f735 f244 	bl	3ad0c <Afe42d780>
  505884:	4604      	mov	r4, r0
  505886:	4628      	mov	r0, r5
  505888:	f722 f317 	bl	27eba <A5da7b400>
  50588c:	2c00      	cmp	r4, #0
  50588e:	d00e      	beq.n	5058ae <btm_ble_update_static_address+0x32>
  505890:	2800      	cmp	r0, #0
  505892:	d00c      	beq.n	5058ae <btm_ble_update_static_address+0x32>
  505894:	f8d0 100d 	ldr.w	r1, [r0, #13]
  505898:	f8c4 108a 	str.w	r1, [r4, #138]	@ 0x8a
  50589c:	f8b0 0011 	ldrh.w	r0, [r0, #17]
  5058a0:	f8a4 008e 	strh.w	r0, [r4, #142]	@ 0x8e
  5058a4:	f814 0f99 	ldrb.w	r0, [r4, #153]!
  5058a8:	f040 0002 	orr.w	r0, r0, #2
  5058ac:	7020      	strb	r0, [r4, #0]
  5058ae:	bd70      	pop	{r4, r5, r6, pc}

005058b0 <wiced_bt_gatt_internal_cback>:
  5058b0:	b570      	push	{r4, r5, r6, lr}
  5058b2:	0005      	movs	r5, r0
  5058b4:	460c      	mov	r4, r1
  5058b6:	d104      	bne.n	5058c2 <wiced_bt_gatt_internal_cback+0x12>
  5058b8:	68a0      	ldr	r0, [r4, #8]
  5058ba:	b110      	cbz	r0, 5058c2 <wiced_bt_gatt_internal_cback+0x12>
  5058bc:	6820      	ldr	r0, [r4, #0]
  5058be:	f7ff ffdd 	bl	50587c <btm_ble_update_static_address>
  5058c2:	4621      	mov	r1, r4
  5058c4:	4628      	mov	r0, r5
  5058c6:	f77d f377 	bl	82fb8 <wiced_bt_gatt_cback>
  5058ca:	4606      	mov	r6, r0
  5058cc:	b91d      	cbnz	r5, 5058d6 <wiced_bt_gatt_internal_cback+0x26>
  5058ce:	68a0      	ldr	r0, [r4, #8]
  5058d0:	b108      	cbz	r0, 5058d6 <wiced_bt_gatt_internal_cback+0x26>
  5058d2:	f721 f29d 	bl	26e10 <wiced_app_event_serialization_handler>
  5058d6:	4630      	mov	r0, r6
  5058d8:	bd70      	pop	{r4, r5, r6, pc}

005058da <wiced_bt_gatt_register>:
  5058da:	4903      	ldr	r1, [pc, #12]	@ (5058e8 <wiced_bt_gatt_register+0xe>)
  5058dc:	6008      	str	r0, [r1, #0]
  5058de:	f2af 002f 	subw	r0, pc, #47	@ 0x2f
  5058e2:	f74a b309 	b.w	4fef8 <A770de400>
  5058e6:	0000      	.short	0x0000
  5058e8:	0020619c 	.word	0x0020619c

005058ec <avct_l2c_br_connected_cback_patch>:
  5058ec:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  5058f0:	460d      	mov	r5, r1
  5058f2:	4616      	mov	r6, r2
  5058f4:	461f      	mov	r7, r3
  5058f6:	4608      	mov	r0, r1
  5058f8:	f7c9 f2f3 	bl	ceee2 <A95e3e500>
  5058fc:	0004      	movs	r4, r0
  5058fe:	d015      	beq.n	50592c <avct_l2c_br_connected_cback_patch+0x40>
  505900:	f7c9 f614 	bl	cf52c <A8028b800>
  505904:	6829      	ldr	r1, [r5, #0]
  505906:	f8c0 1011 	str.w	r1, [r0, #17]
  50590a:	88a9      	ldrh	r1, [r5, #4]
  50590c:	f8a0 1015 	strh.w	r1, [r0, #21]
  505910:	7981      	ldrb	r1, [r0, #6]
  505912:	b909      	cbnz	r1, 505918 <avct_l2c_br_connected_cback_patch+0x2c>
  505914:	79a1      	ldrb	r1, [r4, #6]
  505916:	7181      	strb	r1, [r0, #6]
  505918:	8086      	strh	r6, [r0, #4]
  50591a:	8007      	strh	r7, [r0, #0]
  50591c:	2102      	movs	r1, #2
  50591e:	7201      	strb	r1, [r0, #8]
  505920:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  505924:	2200      	movs	r2, #0
  505926:	2104      	movs	r1, #4
  505928:	f7c9 b2bf 	b.w	ceeaa <A261ccc00>
  50592c:	4630      	mov	r0, r6
  50592e:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  505932:	f72b b590 	b.w	31456 <A19e2e600>

00505936 <avct_l2c_br_appl_hook_init>:
  505936:	480b      	ldr	r0, [pc, #44]	@ (505964 <avct_l2c_br_appl_hook_init+0x2e>)
  505938:	2108      	movs	r1, #8
  50593a:	7681      	strb	r1, [r0, #26]
  50593c:	2103      	movs	r1, #3
  50593e:	7701      	strb	r1, [r0, #28]
  505940:	210a      	movs	r1, #10
  505942:	7741      	strb	r1, [r0, #29]
  505944:	2114      	movs	r1, #20
  505946:	7781      	strb	r1, [r0, #30]
  505948:	f44f 61fa 	mov.w	r1, #2000	@ 0x7d0
  50594c:	8401      	strh	r1, [r0, #32]
  50594e:	f642 61e0 	movw	r1, #12000	@ 0x2ee0
  505952:	8441      	strh	r1, [r0, #34]	@ 0x22
  505954:	2100      	movs	r1, #0
  505956:	8481      	strh	r1, [r0, #36]	@ 0x24
  505958:	f2af 016f 	subw	r1, pc, #111	@ 0x6f
  50595c:	f840 1c24 	str.w	r1, [r0, #-36]
  505960:	4770      	bx	lr
  505962:	0000      	.short	0x0000
  505964:	00206008 	.word	0x00206008

00505968 <_avdt_scb_hdl_setconfig_cmd>:
  505968:	e92d 41fc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, lr}
  50596c:	4605      	mov	r5, r0
  50596e:	f8d0 0178 	ldr.w	r0, [r0, #376]	@ 0x178
  505972:	460c      	mov	r4, r1
  505974:	b120      	cbz	r0, 505980 <_avdt_scb_hdl_setconfig_cmd+0x18>
  505976:	4628      	mov	r0, r5
  505978:	e8bd 41fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, lr}
  50597c:	f7cb b31b 	b.w	d0fb6 <A4d41620e>
  505980:	68a6      	ldr	r6, [r4, #8]
  505982:	78a8      	ldrb	r0, [r5, #2]
  505984:	78b1      	ldrb	r1, [r6, #2]
  505986:	4288      	cmp	r0, r1
  505988:	d12a      	bne.n	5059e0 <_avdt_scb_hdl_setconfig_cmd+0x78>
  50598a:	2001      	movs	r0, #1
  50598c:	f8c5 0178 	str.w	r0, [r5, #376]	@ 0x178
  505990:	7960      	ldrb	r0, [r4, #5]
  505992:	f7cb f0aa 	bl	d0aea <Ace162000>
  505996:	f8c5 016c 	str.w	r0, [r5, #364]	@ 0x16c
  50599a:	7b20      	ldrb	r0, [r4, #12]
  50599c:	f885 0185 	strb.w	r0, [r5, #389]	@ 0x185
  5059a0:	f105 00e4 	add.w	r0, r5, #228	@ 0xe4
  5059a4:	226c      	movs	r2, #108	@ 0x6c
  5059a6:	4631      	mov	r1, r6
  5059a8:	4607      	mov	r7, r0
  5059aa:	f74e f66c 	bl	54686 <__aeabi_memcpy>
  5059ae:	f8d5 016c 	ldr.w	r0, [r5, #364]	@ 0x16c
  5059b2:	2200      	movs	r2, #0
  5059b4:	210e      	movs	r1, #14
  5059b6:	f7cb f0a7 	bl	d0b08 <A2100a320>
  5059ba:	60a7      	str	r7, [r4, #8]
  5059bc:	4628      	mov	r0, r5
  5059be:	f74b f14b 	bl	50c58 <A7a6d7000>
  5059c2:	4601      	mov	r1, r0
  5059c4:	2010      	movs	r0, #16
  5059c6:	e9cd 4000 	strd	r4, r0, [sp]
  5059ca:	f8d5 216c 	ldr.w	r2, [r5, #364]	@ 0x16c
  5059ce:	b102      	cbz	r2, 5059d2 <_avdt_scb_hdl_setconfig_cmd+0x6a>
  5059d0:	1d52      	adds	r2, r2, #5
  5059d2:	6ee8      	ldr	r0, [r5, #108]	@ 0x6c
  5059d4:	2304      	movs	r3, #4
  5059d6:	f721 f243 	bl	26e60 <wiced_serialize_avdt_app_callback>
  5059da:	60a6      	str	r6, [r4, #8]
  5059dc:	e8bd 81fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, pc}
  5059e0:	2029      	movs	r0, #41	@ 0x29
  5059e2:	7020      	strb	r0, [r4, #0]
  5059e4:	2000      	movs	r0, #0
  5059e6:	7060      	strb	r0, [r4, #1]
  5059e8:	7960      	ldrb	r0, [r4, #5]
  5059ea:	f7cb f07e 	bl	d0aea <Ace162000>
  5059ee:	7921      	ldrb	r1, [r4, #4]
  5059f0:	b002      	add	sp, #8
  5059f2:	4622      	mov	r2, r4
  5059f4:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  5059f8:	f7cc b33a 	b.w	d2070 <Ac4a01f00>

005059fc <_avdt_scb_hdl_reconfig_cmd>:
  5059fc:	e92d 41fc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, lr}
  505a00:	4605      	mov	r5, r0
  505a02:	f8b0 0076 	ldrh.w	r0, [r0, #118]	@ 0x76
  505a06:	460c      	mov	r4, r1
  505a08:	0780      	lsls	r0, r0, #30
  505a0a:	d50b      	bpl.n	505a24 <_avdt_scb_hdl_reconfig_cmd+0x28>
  505a0c:	2019      	movs	r0, #25
  505a0e:	7020      	strb	r0, [r4, #0]
  505a10:	2000      	movs	r0, #0
  505a12:	7060      	strb	r0, [r4, #1]
  505a14:	b002      	add	sp, #8
  505a16:	4628      	mov	r0, r5
  505a18:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  505a1c:	460a      	mov	r2, r1
  505a1e:	210f      	movs	r1, #15
  505a20:	f74b b094 	b.w	50b4c <Ac06c4000>
  505a24:	68a1      	ldr	r1, [r4, #8]
  505a26:	f105 00e4 	add.w	r0, r5, #228	@ 0xe4
  505a2a:	460e      	mov	r6, r1
  505a2c:	226c      	movs	r2, #108	@ 0x6c
  505a2e:	4607      	mov	r7, r0
  505a30:	f74e f629 	bl	54686 <__aeabi_memcpy>
  505a34:	60a7      	str	r7, [r4, #8]
  505a36:	4628      	mov	r0, r5
  505a38:	f74b f10e 	bl	50c58 <A7a6d7000>
  505a3c:	4601      	mov	r1, r0
  505a3e:	200c      	movs	r0, #12
  505a40:	e9cd 4000 	strd	r4, r0, [sp]
  505a44:	6ee8      	ldr	r0, [r5, #108]	@ 0x6c
  505a46:	230c      	movs	r3, #12
  505a48:	2200      	movs	r2, #0
  505a4a:	f721 f209 	bl	26e60 <wiced_serialize_avdt_app_callback>
  505a4e:	60a6      	str	r6, [r4, #8]
  505a50:	e7c4      	b.n	5059dc <_avdt_scb_hdl_setconfig_cmd+0x74>

00505a52 <btm_ble_update_resolving_list_patch>:
  505a52:	b53e      	push	{r1, r2, r3, r4, r5, lr}
  505a54:	4605      	mov	r5, r0
  505a56:	f735 f159 	bl	3ad0c <Afe42d780>
  505a5a:	0004      	movs	r4, r0
  505a5c:	d10d      	bne.n	505a7a <btm_ble_update_resolving_list_patch+0x28>
  505a5e:	2100      	movs	r1, #0
  505a60:	9100      	str	r1, [sp, #0]
  505a62:	9101      	str	r1, [sp, #4]
  505a64:	aa02      	add	r2, sp, #8
  505a66:	4669      	mov	r1, sp
  505a68:	4628      	mov	r0, r5
  505a6a:	f77d f1db 	bl	82e24 <wiced_bt_dev_get_identity_address>
  505a6e:	2801      	cmp	r0, #1
  505a70:	d103      	bne.n	505a7a <btm_ble_update_resolving_list_patch+0x28>
  505a72:	4668      	mov	r0, sp
  505a74:	f735 f279 	bl	3af6a <A07bb1ba0>
  505a78:	4604      	mov	r4, r0
  505a7a:	4620      	mov	r0, r4
  505a7c:	bd3e      	pop	{r1, r2, r3, r4, r5, pc}
	...

00505a80 <GKI_get_buf_pool_id>:
  505a80:	b510      	push	{r4, lr}
  505a82:	4604      	mov	r4, r0
  505a84:	3808      	subs	r0, #8
  505a86:	7901      	ldrb	r1, [r0, #4]
  505a88:	4807      	ldr	r0, [pc, #28]	@ (505aa8 <GKI_get_buf_pool_id+0x28>)
  505a8a:	f777 f7cd 	bl	7da28 <A469d2400>
  505a8e:	07e1      	lsls	r1, r4, #31
  505a90:	d108      	bne.n	505aa4 <GKI_get_buf_pool_id+0x24>
  505a92:	2800      	cmp	r0, #0
  505a94:	d005      	beq.n	505aa2 <GKI_get_buf_pool_id+0x22>
  505a96:	6901      	ldr	r1, [r0, #16]
  505a98:	4a04      	ldr	r2, [pc, #16]	@ (505aac <GKI_get_buf_pool_id+0x2c>)
  505a9a:	4291      	cmp	r1, r2
  505a9c:	d102      	bne.n	505aa4 <GKI_get_buf_pool_id+0x24>
  505a9e:	f890 0022 	ldrb.w	r0, [r0, #34]	@ 0x22
  505aa2:	bd10      	pop	{r4, pc}
  505aa4:	2000      	movs	r0, #0
  505aa6:	bd10      	pop	{r4, pc}
  505aa8:	00208428 	.word	0x00208428
  505aac:	deadbeef 	.word	0xdeadbeef

00505ab0 <wiced_lite_host_configure_exit_hook>:
  505ab0:	b510      	push	{r4, lr}
  505ab2:	4c0f      	ldr	r4, [pc, #60]	@ (505af0 <wiced_lite_host_configure_exit_hook_init+0x12>)
  505ab4:	f8d4 0094 	ldr.w	r0, [r4, #148]	@ 0x94
  505ab8:	2800      	cmp	r0, #0
  505aba:	d10f      	bne.n	505adc <wiced_lite_host_configure_exit_hook+0x2c>
  505abc:	f7fc f827 	bl	501b0e <lite_host_get_samplerate>
  505ac0:	f104 0444 	add.w	r4, r4, #68	@ 0x44
  505ac4:	88a1      	ldrh	r1, [r4, #4]
  505ac6:	f73e f083 	bl	43bd0 <A85caaa00>
  505aca:	490b      	ldr	r1, [pc, #44]	@ (505af8 <wiced_lite_host_configure_exit_hook_init+0x1a>)
  505acc:	4809      	ldr	r0, [pc, #36]	@ (505af4 <wiced_lite_host_configure_exit_hook_init+0x16>)
  505ace:	6088      	str	r0, [r1, #8]
  505ad0:	490a      	ldr	r1, [pc, #40]	@ (505afc <wiced_lite_host_configure_exit_hook_init+0x1e>)
  505ad2:	f04f 30ff 	mov.w	r0, #4294967295
  505ad6:	6008      	str	r0, [r1, #0]
  505ad8:	2002      	movs	r0, #2
  505ada:	7020      	strb	r0, [r4, #0]
  505adc:	bd10      	pop	{r4, pc}

00505ade <wiced_lite_host_configure_exit_hook_init>:
  505ade:	4908      	ldr	r1, [pc, #32]	@ (505b00 <wiced_lite_host_configure_exit_hook_init+0x22>)
  505ae0:	2001      	movs	r0, #1
  505ae2:	7008      	strb	r0, [r1, #0]
  505ae4:	f2af 0037 	subw	r0, pc, #55	@ 0x37
  505ae8:	4906      	ldr	r1, [pc, #24]	@ (505b04 <wiced_lite_host_configure_exit_hook_init+0x26>)
  505aea:	60c8      	str	r0, [r1, #12]
  505aec:	4770      	bx	lr
  505aee:	0000      	.short	0x0000
  505af0:	0020e220 	.word	0x0020e220
  505af4:	0020ff41 	.word	0x0020ff41
  505af8:	0020e308 	.word	0x0020e308
  505afc:	002100b4 	.word	0x002100b4
  505b00:	00206200 	.word	0x00206200
  505b04:	00209a08 	.word	0x00209a08

00505b08 <wiced_memory_pre_init>:
  505b08:	7801      	ldrb	r1, [r0, #0]
  505b0a:	29ff      	cmp	r1, #255	@ 0xff
  505b0c:	d003      	beq.n	505b16 <wiced_memory_pre_init+0xe>
  505b0e:	2908      	cmp	r1, #8
  505b10:	d801      	bhi.n	505b16 <wiced_memory_pre_init+0xe>
  505b12:	4a0f      	ldr	r2, [pc, #60]	@ (505b50 <wiced_memory_pre_init+0x48>)
  505b14:	7011      	strb	r1, [r2, #0]
  505b16:	7841      	ldrb	r1, [r0, #1]
  505b18:	29ff      	cmp	r1, #255	@ 0xff
  505b1a:	d003      	beq.n	505b24 <wiced_memory_pre_init+0x1c>
  505b1c:	2904      	cmp	r1, #4
  505b1e:	d801      	bhi.n	505b24 <wiced_memory_pre_init+0x1c>
  505b20:	4a0c      	ldr	r2, [pc, #48]	@ (505b54 <wiced_memory_pre_init+0x4c>)
  505b22:	7011      	strb	r1, [r2, #0]
  505b24:	7881      	ldrb	r1, [r0, #2]
  505b26:	29ff      	cmp	r1, #255	@ 0xff
  505b28:	d003      	beq.n	505b32 <wiced_memory_pre_init+0x2a>
  505b2a:	2914      	cmp	r1, #20
  505b2c:	d801      	bhi.n	505b32 <wiced_memory_pre_init+0x2a>
  505b2e:	4a0a      	ldr	r2, [pc, #40]	@ (505b58 <wiced_memory_pre_init+0x50>)
  505b30:	7011      	strb	r1, [r2, #0]
  505b32:	78c1      	ldrb	r1, [r0, #3]
  505b34:	29ff      	cmp	r1, #255	@ 0xff
  505b36:	d003      	beq.n	505b40 <wiced_memory_pre_init+0x38>
  505b38:	2914      	cmp	r1, #20
  505b3a:	d801      	bhi.n	505b40 <wiced_memory_pre_init+0x38>
  505b3c:	4a07      	ldr	r2, [pc, #28]	@ (505b5c <wiced_memory_pre_init+0x54>)
  505b3e:	8011      	strh	r1, [r2, #0]
  505b40:	7900      	ldrb	r0, [r0, #4]
  505b42:	28ff      	cmp	r0, #255	@ 0xff
  505b44:	d003      	beq.n	505b4e <wiced_memory_pre_init+0x46>
  505b46:	2810      	cmp	r0, #16
  505b48:	d801      	bhi.n	505b4e <wiced_memory_pre_init+0x46>
  505b4a:	4905      	ldr	r1, [pc, #20]	@ (505b60 <wiced_memory_pre_init+0x58>)
  505b4c:	7008      	strb	r0, [r1, #0]
  505b4e:	4770      	bx	lr
  505b50:	00201492 	.word	0x00201492
  505b54:	00201be2 	.word	0x00201be2
  505b58:	00206d84 	.word	0x00206d84
  505b5c:	00207514 	.word	0x00207514
  505b60:	00201490 	.word	0x00201490

00505b64 <_wiced_postSleepCB>:
  505b64:	b570      	push	{r4, r5, r6, lr}
  505b66:	4604      	mov	r4, r0
  505b68:	4827      	ldr	r0, [pc, #156]	@ (505c08 <wiced_sleep_hid_off_wake_reason+0x1a>)
  505b6a:	7800      	ldrb	r0, [r0, #0]
  505b6c:	0180      	lsls	r0, r0, #6
  505b6e:	f7ce f034 	bl	d3bda <A5ff26100>
  505b72:	2007      	movs	r0, #7
  505b74:	f4fd fafe 	bl	203174 <patch_lib_isEnabled>
  505b78:	4d24      	ldr	r5, [pc, #144]	@ (505c0c <wiced_sleep_hid_off_wake_reason+0x1e>)
  505b7a:	b110      	cbz	r0, 505b82 <_wiced_postSleepCB+0x1e>
  505b7c:	6829      	ldr	r1, [r5, #0]
  505b7e:	b101      	cbz	r1, 505b82 <_wiced_postSleepCB+0x1e>
  505b80:	4788      	blx	r1
  505b82:	f000 fd5e 	bl	506642 <wiced_hal_puart_restore>
  505b86:	6869      	ldr	r1, [r5, #4]
  505b88:	2900      	cmp	r1, #0
  505b8a:	d007      	beq.n	505b9c <_wiced_postSleepCB+0x38>
  505b8c:	2c04      	cmp	r4, #4
  505b8e:	d901      	bls.n	505b94 <_wiced_postSleepCB+0x30>
  505b90:	2001      	movs	r0, #1
  505b92:	e000      	b.n	505b96 <_wiced_postSleepCB+0x32>
  505b94:	2000      	movs	r0, #0
  505b96:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  505b9a:	4708      	bx	r1
  505b9c:	bd70      	pop	{r4, r5, r6, pc}

00505b9e <wiced_sleep_configure>:
  505b9e:	b510      	push	{r4, lr}
  505ba0:	2129      	movs	r1, #41	@ 0x29
  505ba2:	b1e8      	cbz	r0, 505be0 <wiced_sleep_configure+0x42>
  505ba4:	6882      	ldr	r2, [r0, #8]
  505ba6:	b1da      	cbz	r2, 505be0 <wiced_sleep_configure+0x42>
  505ba8:	4a19      	ldr	r2, [pc, #100]	@ (505c10 <wiced_sleep_hid_off_wake_reason+0x22>)
  505baa:	6813      	ldr	r3, [r2, #0]
  505bac:	f443 7380 	orr.w	r3, r3, #256	@ 0x100
  505bb0:	6013      	str	r3, [r2, #0]
  505bb2:	4b16      	ldr	r3, [pc, #88]	@ (505c0c <wiced_sleep_hid_off_wake_reason+0x1e>)
  505bb4:	68c2      	ldr	r2, [r0, #12]
  505bb6:	605a      	str	r2, [r3, #4]
  505bb8:	4a16      	ldr	r2, [pc, #88]	@ (505c14 <wiced_sleep_hid_off_wake_reason+0x26>)
  505bba:	6813      	ldr	r3, [r2, #0]
  505bbc:	f023 0308 	bic.w	r3, r3, #8
  505bc0:	6013      	str	r3, [r2, #0]
  505bc2:	4b15      	ldr	r3, [pc, #84]	@ (505c18 <wiced_sleep_hid_off_wake_reason+0x2a>)
  505bc4:	f04f 0201 	mov.w	r2, #1
  505bc8:	701a      	strb	r2, [r3, #0]
  505bca:	7802      	ldrb	r2, [r0, #0]
  505bcc:	b112      	cbz	r2, 505bd4 <wiced_sleep_configure+0x36>
  505bce:	2a01      	cmp	r2, #1
  505bd0:	d003      	beq.n	505bda <wiced_sleep_configure+0x3c>
  505bd2:	e005      	b.n	505be0 <wiced_sleep_configure+0x42>
  505bd4:	f7ce f07f 	bl	d3cd6 <wiced_sleep_util_configure_for_hid_off_mode_sleep>
  505bd8:	e001      	b.n	505bde <wiced_sleep_configure+0x40>
  505bda:	f7ce f03e 	bl	d3c5a <wiced_sleep_util_configure_for_uart_mode_sleep>
  505bde:	4601      	mov	r1, r0
  505be0:	4608      	mov	r0, r1
  505be2:	bd10      	pop	{r4, pc}

00505be4 <wiced_sleep_enter_hid_off>:
  505be4:	b510      	push	{r4, lr}
  505be6:	f700 f6bb 	bl	6960 <A97df7800>
  505bea:	2035      	movs	r0, #53	@ 0x35
  505bec:	bd10      	pop	{r4, pc}

00505bee <wiced_sleep_hid_off_wake_reason>:
  505bee:	b510      	push	{r4, lr}
  505bf0:	f77d f4f2 	bl	835d8 <wiced_hal_mia_is_reset_reason_por>
  505bf4:	b108      	cbz	r0, 505bfa <wiced_sleep_hid_off_wake_reason+0xc>
  505bf6:	2000      	movs	r0, #0
  505bf8:	bd10      	pop	{r4, pc}
  505bfa:	f000 fcb9 	bl	506570 <wiced_hal_mia_is_reset_reason_hid_timeout>
  505bfe:	b108      	cbz	r0, 505c04 <wiced_sleep_hid_off_wake_reason+0x16>
  505c00:	2001      	movs	r0, #1
  505c02:	bd10      	pop	{r4, pc}
  505c04:	2002      	movs	r0, #2
  505c06:	bd10      	pop	{r4, pc}
  505c08:	00206238 	.word	0x00206238
  505c0c:	002100f8 	.word	0x002100f8
  505c10:	00338148 	.word	0x00338148
  505c14:	00201bc4 	.word	0x00201bc4
  505c18:	00201be0 	.word	0x00201be0

00505c1c <_wiced_init_timer>:
  505c1c:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  505c20:	4604      	mov	r4, r0
  505c22:	6880      	ldr	r0, [r0, #8]
  505c24:	4688      	mov	r8, r1
  505c26:	4616      	mov	r6, r2
  505c28:	461f      	mov	r7, r3
  505c2a:	0740      	lsls	r0, r0, #29
  505c2c:	d50b      	bpl.n	505c46 <_wiced_init_timer+0x2a>
  505c2e:	2100      	movs	r1, #0
  505c30:	4623      	mov	r3, r4
  505c32:	4a10      	ldr	r2, [pc, #64]	@ (505c74 <_wiced_init_timer+0x58>)
  505c34:	4608      	mov	r0, r1
  505c36:	f7cd f30f 	bl	d3258 <wiced_printf>
  505c3a:	490f      	ldr	r1, [pc, #60]	@ (505c78 <_wiced_init_timer+0x5c>)
  505c3c:	2018      	movs	r0, #24
  505c3e:	f779 f323 	bl	7f288 <Aa319b800>
  505c42:	f7cd f37a 	bl	d333a <wdog_generate_hw_reset>
  505c46:	b194      	cbz	r4, 505c6e <_wiced_init_timer+0x52>
  505c48:	f1b8 0f00 	cmp.w	r8, #0
  505c4c:	d00f      	beq.n	505c6e <_wiced_init_timer+0x52>
  505c4e:	f104 0530 	add.w	r5, r4, #48	@ 0x30
  505c52:	4638      	mov	r0, r7
  505c54:	702f      	strb	r7, [r5, #0]
  505c56:	f700 f3ef 	bl	6438 <Ab2396000>
  505c5a:	4602      	mov	r2, r0
  505c5c:	4633      	mov	r3, r6
  505c5e:	4641      	mov	r1, r8
  505c60:	4620      	mov	r0, r4
  505c62:	f777 f2d8 	bl	7d216 <Aa70de200>
  505c66:	606e      	str	r6, [r5, #4]
  505c68:	2000      	movs	r0, #0
  505c6a:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  505c6e:	2029      	movs	r0, #41	@ 0x29
  505c70:	e7fb      	b.n	505c6a <_wiced_init_timer+0x4e>
  505c72:	0000      	.short	0x0000
  505c74:	00508e44 	.word	0x00508e44
  505c78:	81000304 	.word	0x81000304

00505c7c <ef_ecc_vs_delete_with_bcs_pause>:
  505c7c:	b570      	push	{r4, r5, r6, lr}
  505c7e:	4605      	mov	r5, r0
  505c80:	2001      	movs	r0, #1
  505c82:	f000 f8e0 	bl	505e46 <lm_bcsPauseOrUnpauseAndWait>
  505c86:	f750 f1a0 	bl	55fca <OSTASK_DisablePreemption>
  505c8a:	f779 f012 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  505c8e:	4604      	mov	r4, r0
  505c90:	4628      	mov	r0, r5
  505c92:	f706 f76a 	bl	cb6a <A6531ec00>
  505c96:	4605      	mov	r5, r0
  505c98:	4620      	mov	r0, r4
  505c9a:	f779 f00e 	bl	7ecba <_tx_v7m_set_int>
  505c9e:	f750 f196 	bl	55fce <OSTASK_RestorePreemption>
  505ca2:	2000      	movs	r0, #0
  505ca4:	f000 f8cf 	bl	505e46 <lm_bcsPauseOrUnpauseAndWait>
  505ca8:	4628      	mov	r0, r5
  505caa:	bd70      	pop	{r4, r5, r6, pc}

00505cac <ef_ecc_vs_write_with_bcs_pause>:
  505cac:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  505cb0:	4605      	mov	r5, r0
  505cb2:	000c      	movs	r4, r1
  505cb4:	4616      	mov	r6, r2
  505cb6:	d002      	beq.n	505cbe <ef_ecc_vs_write_with_bcs_pause+0x12>
  505cb8:	f5b4 7ffa 	cmp.w	r4, #500	@ 0x1f4
  505cbc:	d902      	bls.n	505cc4 <ef_ecc_vs_write_with_bcs_pause+0x18>
  505cbe:	2000      	movs	r0, #0
  505cc0:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  505cc4:	2001      	movs	r0, #1
  505cc6:	f000 f8be 	bl	505e46 <lm_bcsPauseOrUnpauseAndWait>
  505cca:	f750 f17e 	bl	55fca <OSTASK_DisablePreemption>
  505cce:	f778 f7f0 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  505cd2:	4607      	mov	r7, r0
  505cd4:	23ff      	movs	r3, #255	@ 0xff
  505cd6:	4632      	mov	r2, r6
  505cd8:	4621      	mov	r1, r4
  505cda:	4628      	mov	r0, r5
  505cdc:	f706 f63d 	bl	c95a <Ac8390300>
  505ce0:	4604      	mov	r4, r0
  505ce2:	4638      	mov	r0, r7
  505ce4:	f778 f7e9 	bl	7ecba <_tx_v7m_set_int>
  505ce8:	f750 f171 	bl	55fce <OSTASK_RestorePreemption>
  505cec:	2000      	movs	r0, #0
  505cee:	f000 f8aa 	bl	505e46 <lm_bcsPauseOrUnpauseAndWait>
  505cf2:	4620      	mov	r0, r4
  505cf4:	e7e4      	b.n	505cc0 <ef_ecc_vs_write_with_bcs_pause+0x14>

00505cf6 <ef_check_sm_row_four_byte_pattern>:
  505cf6:	b5f0      	push	{r4, r5, r6, r7, lr}
  505cf8:	4601      	mov	r1, r0
  505cfa:	f44f 02a8 	mov.w	r2, #5505024	@ 0x540000
  505cfe:	eb02 2441 	add.w	r4, r2, r1, lsl #9
  505d02:	2001      	movs	r0, #1
  505d04:	2100      	movs	r1, #0
  505d06:	0247      	lsls	r7, r0, #9
  505d08:	1863      	adds	r3, r4, r1
  505d0a:	5c62      	ldrb	r2, [r4, r1]
  505d0c:	785d      	ldrb	r5, [r3, #1]
  505d0e:	789e      	ldrb	r6, [r3, #2]
  505d10:	43ed      	mvns	r5, r5
  505d12:	78db      	ldrb	r3, [r3, #3]
  505d14:	b2ed      	uxtb	r5, r5
  505d16:	4295      	cmp	r5, r2
  505d18:	d105      	bne.n	505d26 <ef_check_sm_row_four_byte_pattern+0x30>
  505d1a:	42b2      	cmp	r2, r6
  505d1c:	d103      	bne.n	505d26 <ef_check_sm_row_four_byte_pattern+0x30>
  505d1e:	43db      	mvns	r3, r3
  505d20:	b2db      	uxtb	r3, r3
  505d22:	4293      	cmp	r3, r2
  505d24:	d000      	beq.n	505d28 <ef_check_sm_row_four_byte_pattern+0x32>
  505d26:	2000      	movs	r0, #0
  505d28:	1d09      	adds	r1, r1, #4
  505d2a:	42b9      	cmp	r1, r7
  505d2c:	d3ec      	bcc.n	505d08 <ef_check_sm_row_four_byte_pattern+0x12>
  505d2e:	bdf0      	pop	{r4, r5, r6, r7, pc}

00505d30 <ef_boot_check_refresh_sm_rows_1_and_3>:
  505d30:	b570      	push	{r4, r5, r6, lr}
  505d32:	b09c      	sub	sp, #112	@ 0x70
  505d34:	f73e f4be 	bl	446b4 <A8f6abc00>
  505d38:	2801      	cmp	r0, #1
  505d3a:	d10c      	bne.n	505d56 <ef_boot_check_refresh_sm_rows_1_and_3+0x26>
  505d3c:	f7ff ffdb 	bl	505cf6 <ef_check_sm_row_four_byte_pattern>
  505d40:	4d2b      	ldr	r5, [pc, #172]	@ (505df0 <ef_boot_check_refresh_sm_rows_1_and_3+0xc0>)
  505d42:	f44f 7400 	mov.w	r4, #512	@ 0x200
  505d46:	b160      	cbz	r0, 505d62 <ef_boot_check_refresh_sm_rows_1_and_3+0x32>
  505d48:	4622      	mov	r2, r4
  505d4a:	4629      	mov	r1, r5
  505d4c:	4829      	ldr	r0, [pc, #164]	@ (505df4 <ef_boot_check_refresh_sm_rows_1_and_3+0xc4>)
  505d4e:	f778 f0bb 	bl	7dec8 <memcmp>
  505d52:	2800      	cmp	r0, #0
  505d54:	d04a      	beq.n	505dec <ef_boot_check_refresh_sm_rows_1_and_3+0xbc>
  505d56:	b01c      	add	sp, #112	@ 0x70
  505d58:	2000      	movs	r0, #0
  505d5a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  505d5e:	f73e b477 	b.w	44650 <A34da0600>
  505d62:	2003      	movs	r0, #3
  505d64:	f7ff ffc7 	bl	505cf6 <ef_check_sm_row_four_byte_pattern>
  505d68:	2801      	cmp	r0, #1
  505d6a:	d13f      	bne.n	505dec <ef_boot_check_refresh_sm_rows_1_and_3+0xbc>
  505d6c:	f73e f173 	bl	44056 <A930a0000>
  505d70:	2801      	cmp	r0, #1
  505d72:	d134      	bne.n	505dde <ef_boot_check_refresh_sm_rows_1_and_3+0xae>
  505d74:	f73e f15a 	bl	4402c <Adcf47000>
  505d78:	2801      	cmp	r0, #1
  505d7a:	d130      	bne.n	505dde <ef_boot_check_refresh_sm_rows_1_and_3+0xae>
  505d7c:	4626      	mov	r6, r4
  505d7e:	4622      	mov	r2, r4
  505d80:	4c1d      	ldr	r4, [pc, #116]	@ (505df8 <ef_boot_check_refresh_sm_rows_1_and_3+0xc8>)
  505d82:	4629      	mov	r1, r5
  505d84:	6820      	ldr	r0, [r4, #0]
  505d86:	f74e f47e 	bl	54686 <__aeabi_memcpy>
  505d8a:	4629      	mov	r1, r5
  505d8c:	4d1b      	ldr	r5, [pc, #108]	@ (505dfc <ef_boot_check_refresh_sm_rows_1_and_3+0xcc>)
  505d8e:	4632      	mov	r2, r6
  505d90:	6828      	ldr	r0, [r5, #0]
  505d92:	f74e f478 	bl	54686 <__aeabi_memcpy>
  505d96:	2000      	movs	r0, #0
  505d98:	2101      	movs	r1, #1
  505d9a:	e9cd 0104 	strd	r0, r1, [sp, #16]
  505d9e:	900a      	str	r0, [sp, #40]	@ 0x28
  505da0:	6820      	ldr	r0, [r4, #0]
  505da2:	9008      	str	r0, [sp, #32]
  505da4:	4816      	ldr	r0, [pc, #88]	@ (505e00 <ef_boot_check_refresh_sm_rows_1_and_3+0xd0>)
  505da6:	9003      	str	r0, [sp, #12]
  505da8:	f779 f686 	bl	7fab8 <A8da3dc00>
  505dac:	f44f 717a 	mov.w	r1, #1000	@ 0x3e8
  505db0:	fbb0 f0f1 	udiv	r0, r0, r1
  505db4:	6821      	ldr	r1, [r4, #0]
  505db6:	4c13      	ldr	r4, [pc, #76]	@ (505e04 <ef_boot_check_refresh_sm_rows_1_and_3+0xd4>)
  505db8:	f8c1 0148 	str.w	r0, [r1, #328]	@ 0x148
  505dbc:	6820      	ldr	r0, [r4, #0]
  505dbe:	1c40      	adds	r0, r0, #1
  505dc0:	6020      	str	r0, [r4, #0]
  505dc2:	4668      	mov	r0, sp
  505dc4:	f745 f213 	bl	4b1ee <A9e760c00>
  505dc8:	6828      	ldr	r0, [r5, #0]
  505dca:	9009      	str	r0, [sp, #36]	@ 0x24
  505dcc:	6820      	ldr	r0, [r4, #0]
  505dce:	1c40      	adds	r0, r0, #1
  505dd0:	6020      	str	r0, [r4, #0]
  505dd2:	4668      	mov	r0, sp
  505dd4:	f745 f214 	bl	4b200 <A00e81a00>
  505dd8:	2000      	movs	r0, #0
  505dda:	f73e f439 	bl	44650 <A34da0600>
  505dde:	f73e f163 	bl	440a8 <Aa1d94400>
  505de2:	b01c      	add	sp, #112	@ 0x70
  505de4:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  505de8:	f73e b15e 	b.w	440a8 <Aa1d94400>
  505dec:	b01c      	add	sp, #112	@ 0x70
  505dee:	bd70      	pop	{r4, r5, r6, pc}
  505df0:	00540600 	.word	0x00540600
  505df4:	00540200 	.word	0x00540200
  505df8:	002058a8 	.word	0x002058a8
  505dfc:	002058b0 	.word	0x002058b0
  505e00:	80000001 	.word	0x80000001
  505e04:	00206380 	.word	0x00206380

00505e08 <bcs_pauseCreateMsqQueue>:
  505e08:	b510      	push	{r4, lr}
  505e0a:	4817      	ldr	r0, [pc, #92]	@ (505e68 <lm_bcsPauseOrUnpauseAndWait+0x22>)
  505e0c:	f71b f630 	bl	21a70 <A59cb1c00>
  505e10:	4816      	ldr	r0, [pc, #88]	@ (505e6c <lm_bcsPauseOrUnpauseAndWait+0x26>)
  505e12:	2100      	movs	r1, #0
  505e14:	6001      	str	r1, [r0, #0]
  505e16:	6041      	str	r1, [r0, #4]
  505e18:	bd10      	pop	{r4, pc}

00505e1a <lm_deferredActionBcsPause>:
  505e1a:	b510      	push	{r4, lr}
  505e1c:	f795 f45a 	bl	9b6d4 <A514ee400>
  505e20:	4912      	ldr	r1, [pc, #72]	@ (505e6c <lm_bcsPauseOrUnpauseAndWait+0x26>)
  505e22:	2001      	movs	r0, #1
  505e24:	6048      	str	r0, [r1, #4]
  505e26:	4810      	ldr	r0, [pc, #64]	@ (505e68 <lm_bcsPauseOrUnpauseAndWait+0x22>)
  505e28:	f71b f62b 	bl	21a82 <Ae6f5ec00>
  505e2c:	2000      	movs	r0, #0
  505e2e:	bd10      	pop	{r4, pc}

00505e30 <lm_deferredActionBcsResume>:
  505e30:	b510      	push	{r4, lr}
  505e32:	f795 f470 	bl	9b716 <Aca9d0600>
  505e36:	490d      	ldr	r1, [pc, #52]	@ (505e6c <lm_bcsPauseOrUnpauseAndWait+0x26>)
  505e38:	2000      	movs	r0, #0
  505e3a:	6048      	str	r0, [r1, #4]
  505e3c:	480a      	ldr	r0, [pc, #40]	@ (505e68 <lm_bcsPauseOrUnpauseAndWait+0x22>)
  505e3e:	f71b f620 	bl	21a82 <Ae6f5ec00>
  505e42:	2000      	movs	r0, #0
  505e44:	bd10      	pop	{r4, pc}

00505e46 <lm_bcsPauseOrUnpauseAndWait>:
  505e46:	b510      	push	{r4, lr}
  505e48:	2801      	cmp	r0, #1
  505e4a:	f04f 0100 	mov.w	r1, #0
  505e4e:	d008      	beq.n	505e62 <lm_bcsPauseOrUnpauseAndWait+0x1c>
  505e50:	f2af 0023 	subw	r0, pc, #35	@ 0x23
  505e54:	f798 f240 	bl	9e2d8 <A65a07900>
  505e58:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  505e5c:	4802      	ldr	r0, [pc, #8]	@ (505e68 <lm_bcsPauseOrUnpauseAndWait+0x22>)
  505e5e:	f71b b6b7 	b.w	21bd0 <A455bb800>
  505e62:	f2af 0049 	subw	r0, pc, #73	@ 0x49
  505e66:	e7f5      	b.n	505e54 <lm_bcsPauseOrUnpauseAndWait+0xe>
  505e68:	002112c4 	.word	0x002112c4
  505e6c:	00210100 	.word	0x00210100

00505e70 <blurtooth_management_cback>:
  505e70:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  505e74:	4604      	mov	r4, r0
  505e76:	4876      	ldr	r0, [pc, #472]	@ (506050 <_wiced_stack_event_handler_cback+0x94>)
  505e78:	460f      	mov	r7, r1
  505e7a:	4615      	mov	r5, r2
  505e7c:	7801      	ldrb	r1, [r0, #0]
  505e7e:	461e      	mov	r6, r3
  505e80:	b919      	cbnz	r1, 505e8a <blurtooth_management_cback+0x1a>
  505e82:	2101      	movs	r1, #1
  505e84:	7001      	strb	r1, [r0, #0]
  505e86:	f000 fa09 	bl	50629c <smp_update_data_ind_cb>
  505e8a:	b14e      	cbz	r6, 505ea0 <blurtooth_management_cback+0x30>
  505e8c:	2c04      	cmp	r4, #4
  505e8e:	d10d      	bne.n	505eac <blurtooth_management_cback+0x3c>
  505e90:	4638      	mov	r0, r7
  505e92:	f000 f924 	bl	5060de <btm_br_check_if_updatable>
  505e96:	b148      	cbz	r0, 505eac <blurtooth_management_cback+0x3c>
  505e98:	f641 70ae 	movw	r0, #8110	@ 0x1fae
  505e9c:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  505ea0:	2c0a      	cmp	r4, #10
  505ea2:	d103      	bne.n	505eac <blurtooth_management_cback+0x3c>
  505ea4:	b915      	cbnz	r5, 505eac <blurtooth_management_cback+0x3c>
  505ea6:	4638      	mov	r0, r7
  505ea8:	f000 f9fe 	bl	5062a8 <SMP_SetSMPIoCaps>
  505eac:	2000      	movs	r0, #0
  505eae:	e7f5      	b.n	505e9c <blurtooth_management_cback+0x2c>

00505eb0 <wiced_trans_send_indication_hook>:
  505eb0:	2800      	cmp	r0, #0
  505eb2:	d10d      	bne.n	505ed0 <wiced_trans_send_indication_hook+0x20>
  505eb4:	4867      	ldr	r0, [pc, #412]	@ (506054 <_wiced_stack_event_handler_cback+0x98>)
  505eb6:	6800      	ldr	r0, [r0, #0]
  505eb8:	0640      	lsls	r0, r0, #25
  505eba:	d409      	bmi.n	505ed0 <wiced_trans_send_indication_hook+0x20>
  505ebc:	f44f 1048 	mov.w	r0, #3276800	@ 0x320000
  505ec0:	6fc1      	ldr	r1, [r0, #124]	@ 0x7c
  505ec2:	f021 0102 	bic.w	r1, r1, #2
  505ec6:	67c1      	str	r1, [r0, #124]	@ 0x7c
  505ec8:	6fc1      	ldr	r1, [r0, #124]	@ 0x7c
  505eca:	f041 0104 	orr.w	r1, r1, #4
  505ece:	67c1      	str	r1, [r0, #124]	@ 0x7c
  505ed0:	4770      	bx	lr

00505ed2 <wiced_trans_send_indication_hook_init>:
  505ed2:	f2af 0023 	subw	r0, pc, #35	@ 0x23
  505ed6:	4960      	ldr	r1, [pc, #384]	@ (506058 <_wiced_stack_event_handler_cback+0x9c>)
  505ed8:	6408      	str	r0, [r1, #64]	@ 0x40
  505eda:	4770      	bx	lr

00505edc <wiced_set_cts_pull_down>:
  505edc:	f44f 1048 	mov.w	r0, #3276800	@ 0x320000
  505ee0:	6fc1      	ldr	r1, [r0, #124]	@ 0x7c
  505ee2:	f021 0102 	bic.w	r1, r1, #2
  505ee6:	67c1      	str	r1, [r0, #124]	@ 0x7c
  505ee8:	6fc1      	ldr	r1, [r0, #124]	@ 0x7c
  505eea:	f041 0104 	orr.w	r1, r1, #4
  505eee:	67c1      	str	r1, [r0, #124]	@ 0x7c
  505ef0:	4770      	bx	lr

00505ef2 <wiced_set_hci_uart_cts_rts_flow_control>:
  505ef2:	495a      	ldr	r1, [pc, #360]	@ (50605c <_wiced_stack_event_handler_cback+0xa0>)
  505ef4:	2800      	cmp	r0, #0
  505ef6:	6008      	str	r0, [r1, #0]
  505ef8:	d100      	bne.n	505efc <wiced_set_hci_uart_cts_rts_flow_control+0xa>
  505efa:	e7ef      	b.n	505edc <wiced_set_cts_pull_down>
  505efc:	4770      	bx	lr

00505efe <_wiced_bt_csa_getTimeToSleep>:
  505efe:	b570      	push	{r4, r5, r6, lr}
  505f00:	4857      	ldr	r0, [pc, #348]	@ (506060 <_wiced_stack_event_handler_cback+0xa4>)
  505f02:	f04f 34ff 	mov.w	r4, #4294967295
  505f06:	0865      	lsrs	r5, r4, #1
  505f08:	6800      	ldr	r0, [r0, #0]
  505f0a:	b120      	cbz	r0, 505f16 <_wiced_bt_csa_getTimeToSleep+0x18>
  505f0c:	4780      	blx	r0
  505f0e:	1c41      	adds	r1, r0, #1
  505f10:	d001      	beq.n	505f16 <_wiced_bt_csa_getTimeToSleep+0x18>
  505f12:	2100      	movs	r1, #0
  505f14:	bd70      	pop	{r4, r5, r6, pc}
  505f16:	4620      	mov	r0, r4
  505f18:	4629      	mov	r1, r5
  505f1a:	bd70      	pop	{r4, r5, r6, pc}

00505f1c <wiced_bt_app_register_blurtooth_cb>:
  505f1c:	494c      	ldr	r1, [pc, #304]	@ (506050 <_wiced_stack_event_handler_cback+0x94>)
  505f1e:	6048      	str	r0, [r1, #4]
  505f20:	4770      	bx	lr

00505f22 <ulp_rl_defaultPrivacyMode_patch_init>:
  505f22:	4850      	ldr	r0, [pc, #320]	@ (506064 <_wiced_stack_event_handler_cback+0xa8>)
  505f24:	6800      	ldr	r0, [r0, #0]
  505f26:	2800      	cmp	r0, #0
  505f28:	d002      	beq.n	505f30 <ulp_rl_defaultPrivacyMode_patch_init+0xe>
  505f2a:	494f      	ldr	r1, [pc, #316]	@ (506068 <_wiced_stack_event_handler_cback+0xac>)
  505f2c:	2001      	movs	r0, #1
  505f2e:	7008      	strb	r0, [r1, #0]
  505f30:	4770      	bx	lr

00505f32 <btm_register_br_channel>:
  505f32:	b500      	push	{lr}
  505f34:	b087      	sub	sp, #28
  505f36:	211c      	movs	r1, #28
  505f38:	4668      	mov	r0, sp
  505f3a:	f778 f6c4 	bl	7ecc6 <A94053a00>
  505f3e:	484b      	ldr	r0, [pc, #300]	@ (50606c <_wiced_stack_event_handler_cback+0xb0>)
  505f40:	9005      	str	r0, [sp, #20]
  505f42:	2000      	movs	r0, #0
  505f44:	9003      	str	r0, [sp, #12]
  505f46:	203c      	movs	r0, #60	@ 0x3c
  505f48:	f8ad 0010 	strh.w	r0, [sp, #16]
  505f4c:	4848      	ldr	r0, [pc, #288]	@ (506070 <_wiced_stack_event_handler_cback+0xb4>)
  505f4e:	9001      	str	r0, [sp, #4]
  505f50:	4848      	ldr	r0, [pc, #288]	@ (506074 <_wiced_stack_event_handler_cback+0xb8>)
  505f52:	9002      	str	r0, [sp, #8]
  505f54:	2200      	movs	r2, #0
  505f56:	4669      	mov	r1, sp
  505f58:	2007      	movs	r0, #7
  505f5a:	f72b f4c2 	bl	318e2 <Abfd0c400>
  505f5e:	b007      	add	sp, #28
  505f60:	bd00      	pop	{pc}

00505f62 <wiced_post_stack_init_cback_patch>:
  505f62:	b510      	push	{r4, lr}
  505f64:	f7ff ffe5 	bl	505f32 <btm_register_br_channel>
  505f68:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  505f6c:	f739 b0e7 	b.w	3f13e <wiced_post_stack_init_cback>

00505f70 <wiced_bt_stack_init>:
  505f70:	b538      	push	{r3, r4, r5, lr}
  505f72:	460c      	mov	r4, r1
  505f74:	4940      	ldr	r1, [pc, #256]	@ (506078 <_wiced_stack_event_handler_cback+0xbc>)
  505f76:	6008      	str	r0, [r1, #0]
  505f78:	4611      	mov	r1, r2
  505f7a:	4620      	mov	r0, r4
  505f7c:	f77c f39a 	bl	826b4 <A8d67ac00>
  505f80:	f705 f77e 	bl	be80 <Aad166a00>
  505f84:	4a3d      	ldr	r2, [pc, #244]	@ (50607c <_wiced_stack_event_handler_cback+0xc0>)
  505f86:	f2af 0125 	subw	r1, pc, #37	@ 0x25
  505f8a:	483d      	ldr	r0, [pc, #244]	@ (506080 <_wiced_stack_event_handler_cback+0xc4>)
  505f8c:	f777 f394 	bl	7d6b8 <A8c043c00>
  505f90:	4935      	ldr	r1, [pc, #212]	@ (506068 <_wiced_stack_event_handler_cback+0xac>)
  505f92:	2001      	movs	r0, #1
  505f94:	7008      	strb	r0, [r1, #0]
  505f96:	f700 f2ad 	bl	64f4 <mia_isResetReasonPor>
  505f9a:	b168      	cbz	r0, 505fb8 <wiced_bt_stack_init+0x48>
  505f9c:	20fd      	movs	r0, #253	@ 0xfd
  505f9e:	f8ad 0000 	strh.w	r0, [sp]
  505fa2:	f894 0075 	ldrb.w	r0, [r4, #117]	@ 0x75
  505fa6:	f88d 0002 	strb.w	r0, [sp, #2]
  505faa:	2300      	movs	r3, #0
  505fac:	466a      	mov	r2, sp
  505fae:	2103      	movs	r1, #3
  505fb0:	f64f 4026 	movw	r0, #64550	@ 0xfc26
  505fb4:	f71e f32a 	bl	2460c <Ad858b800>
  505fb8:	2000      	movs	r0, #0
  505fba:	bd38      	pop	{r3, r4, r5, pc}

00505fbc <_wiced_stack_event_handler_cback>:
  505fbc:	e92d 41fc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, lr}
  505fc0:	4606      	mov	r6, r0
  505fc2:	f700 f297 	bl	64f4 <mia_isResetReasonPor>
  505fc6:	bbd0      	cbnz	r0, 50603e <_wiced_stack_event_handler_cback+0x82>
  505fc8:	b3ce      	cbz	r6, 50603e <_wiced_stack_event_handler_cback+0x82>
  505fca:	7830      	ldrb	r0, [r6, #0]
  505fcc:	2805      	cmp	r0, #5
  505fce:	d136      	bne.n	50603e <_wiced_stack_event_handler_cback+0x82>
  505fd0:	f8b6 7003 	ldrh.w	r7, [r6, #3]
  505fd4:	2400      	movs	r4, #0
  505fd6:	4638      	mov	r0, r7
  505fd8:	f726 f63e 	bl	2cc58 <A195be600>
  505fdc:	4669      	mov	r1, sp
  505fde:	4638      	mov	r0, r7
  505fe0:	f722 f5b8 	bl	28b54 <A27684500>
  505fe4:	f8df 809c 	ldr.w	r8, [pc, #156]	@ 506084 <_wiced_stack_event_handler_cback+0xc8>
  505fe8:	e024      	b.n	506034 <_wiced_stack_event_handler_cback+0x78>
  505fea:	4827      	ldr	r0, [pc, #156]	@ (506088 <_wiced_stack_event_handler_cback+0xcc>)
  505fec:	eb04 0184 	add.w	r1, r4, r4, lsl #2
  505ff0:	eb01 1184 	add.w	r1, r1, r4, lsl #6
  505ff4:	f8d0 0678 	ldr.w	r0, [r0, #1656]	@ 0x678
  505ff8:	227e      	movs	r2, #126	@ 0x7e
  505ffa:	eb02 0181 	add.w	r1, r2, r1, lsl #2
  505ffe:	4408      	add	r0, r1
  506000:	8800      	ldrh	r0, [r0, #0]
  506002:	42b8      	cmp	r0, r7
  506004:	d114      	bne.n	506030 <_wiced_stack_event_handler_cback+0x74>
  506006:	4821      	ldr	r0, [pc, #132]	@ (50608c <_wiced_stack_event_handler_cback+0xd0>)
  506008:	f777 f71d 	bl	7de46 <Ae4358800>
  50600c:	e00e      	b.n	50602c <_wiced_stack_event_handler_cback+0x70>
  50600e:	6829      	ldr	r1, [r5, #0]
  506010:	2206      	movs	r2, #6
  506012:	4668      	mov	r0, sp
  506014:	f777 f758 	bl	7dec8 <memcmp>
  506018:	b928      	cbnz	r0, 506026 <_wiced_stack_event_handler_cback+0x6a>
  50601a:	4629      	mov	r1, r5
  50601c:	481b      	ldr	r0, [pc, #108]	@ (50608c <_wiced_stack_event_handler_cback+0xd0>)
  50601e:	f777 f6e4 	bl	7ddea <A3c754c00>
  506022:	f777 f547 	bl	7dab4 <GKI_freebuf>
  506026:	4628      	mov	r0, r5
  506028:	f777 f711 	bl	7de4e <A2cd6e200>
  50602c:	0005      	movs	r5, r0
  50602e:	d1ee      	bne.n	50600e <_wiced_stack_event_handler_cback+0x52>
  506030:	1c64      	adds	r4, r4, #1
  506032:	b2e4      	uxtb	r4, r4
  506034:	f8d8 0000 	ldr.w	r0, [r8]
  506038:	7a00      	ldrb	r0, [r0, #8]
  50603a:	42a0      	cmp	r0, r4
  50603c:	d8d5      	bhi.n	505fea <_wiced_stack_event_handler_cback+0x2e>
  50603e:	4814      	ldr	r0, [pc, #80]	@ (506090 <_wiced_stack_event_handler_cback+0xd4>)
  506040:	6801      	ldr	r1, [r0, #0]
  506042:	b109      	cbz	r1, 506048 <_wiced_stack_event_handler_cback+0x8c>
  506044:	4630      	mov	r0, r6
  506046:	4788      	blx	r1
  506048:	2003      	movs	r0, #3
  50604a:	e8bd 81fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, pc}
  50604e:	0000      	.short	0x0000
  506050:	00210270 	.word	0x00210270
  506054:	00360420 	.word	0x00360420
  506058:	00209a08 	.word	0x00209a08
  50605c:	00210280 	.word	0x00210280
  506060:	0020624c 	.word	0x0020624c
  506064:	00205e3e 	.word	0x00205e3e
  506068:	00206d87 	.word	0x00206d87
  50606c:	00039511 	.word	0x00039511
  506070:	000396d5 	.word	0x000396d5
  506074:	0003972b 	.word	0x0003972b
  506078:	00206264 	.word	0x00206264
  50607c:	0003f155 	.word	0x0003f155
  506080:	00210fdd 	.word	0x00210fdd
  506084:	00205f34 	.word	0x00205f34
  506088:	00208538 	.word	0x00208538
  50608c:	00209d38 	.word	0x00209d38
  506090:	00206250 	.word	0x00206250

00506094 <btm_request_keys_from_app>:
  506094:	b530      	push	{r4, r5, lr}
  506096:	b0a3      	sub	sp, #140	@ 0x8c
  506098:	4604      	mov	r4, r0
  50609a:	460d      	mov	r5, r1
  50609c:	2188      	movs	r1, #136	@ 0x88
  50609e:	4668      	mov	r0, sp
  5060a0:	f778 f611 	bl	7ecc6 <A94053a00>
  5060a4:	6820      	ldr	r0, [r4, #0]
  5060a6:	9000      	str	r0, [sp, #0]
  5060a8:	88a0      	ldrh	r0, [r4, #4]
  5060aa:	f8ad 0004 	strh.w	r0, [sp, #4]
  5060ae:	4822      	ldr	r0, [pc, #136]	@ (506138 <btm_br_check_if_updatable+0x5a>)
  5060b0:	4669      	mov	r1, sp
  5060b2:	f8d0 25dc 	ldr.w	r2, [r0, #1500]	@ 0x5dc
  5060b6:	2013      	movs	r0, #19
  5060b8:	4790      	blx	r2
  5060ba:	0004      	movs	r4, r0
  5060bc:	d008      	beq.n	5060d0 <btm_request_keys_from_app+0x3c>
  5060be:	2182      	movs	r1, #130	@ 0x82
  5060c0:	4628      	mov	r0, r5
  5060c2:	f779 f771 	bl	7ffa8 <__aeabi_memclr>
  5060c6:	20ff      	movs	r0, #255	@ 0xff
  5060c8:	7028      	strb	r0, [r5, #0]
  5060ca:	b023      	add	sp, #140	@ 0x8c
  5060cc:	4620      	mov	r0, r4
  5060ce:	bd30      	pop	{r4, r5, pc}
  5060d0:	2282      	movs	r2, #130	@ 0x82
  5060d2:	f10d 0106 	add.w	r1, sp, #6
  5060d6:	4628      	mov	r0, r5
  5060d8:	f74e f2d5 	bl	54686 <__aeabi_memcpy>
  5060dc:	e7f5      	b.n	5060ca <btm_request_keys_from_app+0x36>

005060de <btm_br_check_if_updatable>:
  5060de:	b510      	push	{r4, lr}
  5060e0:	b0a2      	sub	sp, #136	@ 0x88
  5060e2:	f734 f613 	bl	3ad0c <Afe42d780>
  5060e6:	0004      	movs	r4, r0
  5060e8:	d009      	beq.n	5060fe <btm_br_check_if_updatable+0x20>
  5060ea:	4669      	mov	r1, sp
  5060ec:	f104 000e 	add.w	r0, r4, #14
  5060f0:	f7ff ffd0 	bl	506094 <btm_request_keys_from_app>
  5060f4:	0001      	movs	r1, r0
  5060f6:	f89d 0000 	ldrb.w	r0, [sp]
  5060fa:	d118      	bne.n	50612e <btm_br_check_if_updatable+0x50>
  5060fc:	e003      	b.n	506106 <btm_br_check_if_updatable+0x28>
  5060fe:	f641 70aa 	movw	r0, #8106	@ 0x1faa
  506102:	b022      	add	sp, #136	@ 0x88
  506104:	bd10      	pop	{r4, pc}
  506106:	28ff      	cmp	r0, #255	@ 0xff
  506108:	d011      	beq.n	50612e <btm_br_check_if_updatable+0x50>
  50610a:	2805      	cmp	r0, #5
  50610c:	d001      	beq.n	506112 <btm_br_check_if_updatable+0x34>
  50610e:	2808      	cmp	r0, #8
  506110:	d10d      	bne.n	50612e <btm_br_check_if_updatable+0x50>
  506112:	f894 005d 	ldrb.w	r0, [r4, #93]	@ 0x5d
  506116:	2803      	cmp	r0, #3
  506118:	d80b      	bhi.n	506132 <btm_br_check_if_updatable+0x54>
  50611a:	4907      	ldr	r1, [pc, #28]	@ (506138 <btm_br_check_if_updatable+0x5a>)
  50611c:	f891 1379 	ldrb.w	r1, [r1, #889]	@ 0x379
  506120:	2903      	cmp	r1, #3
  506122:	d806      	bhi.n	506132 <btm_br_check_if_updatable+0x54>
  506124:	4a05      	ldr	r2, [pc, #20]	@ (50613c <btm_br_check_if_updatable+0x5e>)
  506126:	eb02 0080 	add.w	r0, r2, r0, lsl #2
  50612a:	5c08      	ldrb	r0, [r1, r0]
  50612c:	b108      	cbz	r0, 506132 <btm_br_check_if_updatable+0x54>
  50612e:	2000      	movs	r0, #0
  506130:	e7e7      	b.n	506102 <btm_br_check_if_updatable+0x24>
  506132:	f641 70ae 	movw	r0, #8110	@ 0x1fae
  506136:	e7e4      	b.n	506102 <btm_br_check_if_updatable+0x24>
  506138:	00208538 	.word	0x00208538
  50613c:	00508e87 	.word	0x00508e87

00506140 <smp_validate_proc_pair_cmd>:
  506140:	b570      	push	{r4, r5, r6, lr}
  506142:	460e      	mov	r6, r1
  506144:	b0a2      	sub	sp, #136	@ 0x88
  506146:	4605      	mov	r5, r0
  506148:	4614      	mov	r4, r2
  50614a:	4669      	mov	r1, sp
  50614c:	4630      	mov	r0, r6
  50614e:	f7ff ffa1 	bl	506094 <btm_request_keys_from_app>
  506152:	0001      	movs	r1, r0
  506154:	f04f 0000 	mov.w	r0, #0
  506158:	f88d 0084 	strb.w	r0, [sp, #132]	@ 0x84
  50615c:	7820      	ldrb	r0, [r4, #0]
  50615e:	78a2      	ldrb	r2, [r4, #2]
  506160:	78e3      	ldrb	r3, [r4, #3]
  506162:	d130      	bne.n	5061c6 <smp_validate_proc_pair_cmd+0x86>
  506164:	f89d 1076 	ldrb.w	r1, [sp, #118]	@ 0x76
  506168:	2904      	cmp	r1, #4
  50616a:	d12c      	bne.n	5061c6 <smp_validate_proc_pair_cmd+0x86>
  50616c:	2805      	cmp	r0, #5
  50616e:	d218      	bcs.n	5061a2 <smp_validate_proc_pair_cmd+0x62>
  506170:	f895 1271 	ldrb.w	r1, [r5, #625]	@ 0x271
  506174:	2905      	cmp	r1, #5
  506176:	d214      	bcs.n	5061a2 <smp_validate_proc_pair_cmd+0x62>
  506178:	0712      	lsls	r2, r2, #28
  50617a:	d507      	bpl.n	50618c <smp_validate_proc_pair_cmd+0x4c>
  50617c:	f895 2275 	ldrb.w	r2, [r5, #629]	@ 0x275
  506180:	0712      	lsls	r2, r2, #28
  506182:	d503      	bpl.n	50618c <smp_validate_proc_pair_cmd+0x4c>
  506184:	eb00 0080 	add.w	r0, r0, r0, lsl #2
  506188:	4a5f      	ldr	r2, [pc, #380]	@ (506308 <SMP_SetSMPIoCaps+0x60>)
  50618a:	e003      	b.n	506194 <smp_validate_proc_pair_cmd+0x54>
  50618c:	4a5e      	ldr	r2, [pc, #376]	@ (506308 <SMP_SetSMPIoCaps+0x60>)
  50618e:	eb00 0080 	add.w	r0, r0, r0, lsl #2
  506192:	3219      	adds	r2, #25
  506194:	4410      	add	r0, r2
  506196:	5c08      	ldrb	r0, [r1, r0]
  506198:	b118      	cbz	r0, 5061a2 <smp_validate_proc_pair_cmd+0x62>
  50619a:	f89d 0077 	ldrb.w	r0, [sp, #119]	@ 0x77
  50619e:	4298      	cmp	r0, r3
  5061a0:	d911      	bls.n	5061c6 <smp_validate_proc_pair_cmd+0x86>
  5061a2:	6830      	ldr	r0, [r6, #0]
  5061a4:	f8c5 001d 	str.w	r0, [r5, #29]
  5061a8:	88b0      	ldrh	r0, [r6, #4]
  5061aa:	f8a5 0021 	strh.w	r0, [r5, #33]	@ 0x21
  5061ae:	200a      	movs	r0, #10
  5061b0:	f88d 0084 	strb.w	r0, [sp, #132]	@ 0x84
  5061b4:	aa21      	add	r2, sp, #132	@ 0x84
  5061b6:	2117      	movs	r1, #23
  5061b8:	4628      	mov	r0, r5
  5061ba:	f73f f7fd 	bl	461b8 <Adbf93c00>
  5061be:	f89d 0084 	ldrb.w	r0, [sp, #132]	@ 0x84
  5061c2:	b022      	add	sp, #136	@ 0x88
  5061c4:	bd70      	pop	{r4, r5, r6, pc}
  5061c6:	2000      	movs	r0, #0
  5061c8:	e7fb      	b.n	5061c2 <smp_validate_proc_pair_cmd+0x82>

005061ca <smp_data_ind_patch>:
  5061ca:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  5061ce:	460e      	mov	r6, r1
  5061d0:	4680      	mov	r8, r0
  5061d2:	8889      	ldrh	r1, [r1, #4]
  5061d4:	f106 0008 	add.w	r0, r6, #8
  5061d8:	4c4c      	ldr	r4, [pc, #304]	@ (50630c <SMP_SetSMPIoCaps+0x64>)
  5061da:	180d      	adds	r5, r1, r0
  5061dc:	b092      	sub	sp, #72	@ 0x48
  5061de:	f815 7b01 	ldrb.w	r7, [r5], #1
  5061e2:	f884 72f4 	strb.w	r7, [r4, #756]	@ 0x2f4
  5061e6:	8870      	ldrh	r0, [r6, #2]
  5061e8:	f884 02f5 	strb.w	r0, [r4, #757]	@ 0x2f5
  5061ec:	1e78      	subs	r0, r7, #1
  5061ee:	280e      	cmp	r0, #14
  5061f0:	d20a      	bcs.n	506208 <smp_data_ind_patch+0x3e>
  5061f2:	4620      	mov	r0, r4
  5061f4:	f733 f54b 	bl	39c8e <A8d823c00>
  5061f8:	b130      	cbz	r0, 506208 <smp_data_ind_patch+0x3e>
  5061fa:	2f01      	cmp	r7, #1
  5061fc:	d011      	beq.n	506222 <smp_data_ind_patch+0x58>
  5061fe:	2f02      	cmp	r7, #2
  506200:	d00f      	beq.n	506222 <smp_data_ind_patch+0x58>
  506202:	2f0c      	cmp	r7, #12
  506204:	d021      	beq.n	50624a <smp_data_ind_patch+0x80>
  506206:	e037      	b.n	506278 <smp_data_ind_patch+0xae>
  506208:	200a      	movs	r0, #10
  50620a:	f88d 0000 	strb.w	r0, [sp]
  50620e:	f8d8 1000 	ldr.w	r1, [r8]
  506212:	f8c4 101d 	str.w	r1, [r4, #29]
  506216:	f8b8 0004 	ldrh.w	r0, [r8, #4]
  50621a:	f8a4 0021 	strh.w	r0, [r4, #33]	@ 0x21
  50621e:	466a      	mov	r2, sp
  506220:	e035      	b.n	50628e <smp_data_ind_patch+0xc4>
  506222:	f894 0023 	ldrb.w	r0, [r4, #35]	@ 0x23
  506226:	b930      	cbnz	r0, 506236 <smp_data_ind_patch+0x6c>
  506228:	2f01      	cmp	r7, #1
  50622a:	d104      	bne.n	506236 <smp_data_ind_patch+0x6c>
  50622c:	4640      	mov	r0, r8
  50622e:	f737 f657 	bl	3dee0 <Ae964e280>
  506232:	f884 004b 	strb.w	r0, [r4, #75]	@ 0x4b
  506236:	462a      	mov	r2, r5
  506238:	4641      	mov	r1, r8
  50623a:	4620      	mov	r0, r4
  50623c:	f7ff ff80 	bl	506140 <smp_validate_proc_pair_cmd>
  506240:	2800      	cmp	r0, #0
  506242:	d128      	bne.n	506296 <smp_data_ind_patch+0xcc>
  506244:	4932      	ldr	r1, [pc, #200]	@ (506310 <SMP_SetSMPIoCaps+0x68>)
  506246:	7008      	strb	r0, [r1, #0]
  506248:	e016      	b.n	506278 <smp_data_ind_patch+0xae>
  50624a:	f8b4 004c 	ldrh.w	r0, [r4, #76]	@ 0x4c
  50624e:	05c0      	lsls	r0, r0, #23
  506250:	d512      	bpl.n	506278 <smp_data_ind_patch+0xae>
  506252:	2140      	movs	r1, #64	@ 0x40
  506254:	4668      	mov	r0, sp
  506256:	f778 f536 	bl	7ecc6 <A94053a00>
  50625a:	2300      	movs	r3, #0
  50625c:	4668      	mov	r0, sp
  50625e:	f815 1b01 	ldrb.w	r1, [r5], #1
  506262:	54c1      	strb	r1, [r0, r3]
  506264:	1c5b      	adds	r3, r3, #1
  506266:	2b20      	cmp	r3, #32
  506268:	dbf9      	blt.n	50625e <smp_data_ind_patch+0x94>
  50626a:	4601      	mov	r1, r0
  50626c:	2220      	movs	r2, #32
  50626e:	f504 709a 	add.w	r0, r4, #308	@ 0x134
  506272:	f777 f629 	bl	7dec8 <memcmp>
  506276:	b130      	cbz	r0, 506286 <smp_data_ind_patch+0xbc>
  506278:	b012      	add	sp, #72	@ 0x48
  50627a:	4631      	mov	r1, r6
  50627c:	4640      	mov	r0, r8
  50627e:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  506282:	f733 b169 	b.w	39558 <Ae456e600>
  506286:	200b      	movs	r0, #11
  506288:	f88d 0040 	strb.w	r0, [sp, #64]	@ 0x40
  50628c:	aa10      	add	r2, sp, #64	@ 0x40
  50628e:	2117      	movs	r1, #23
  506290:	4620      	mov	r0, r4
  506292:	f73f f791 	bl	461b8 <Adbf93c00>
  506296:	b012      	add	sp, #72	@ 0x48
  506298:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

0050629c <smp_update_data_ind_cb>:
  50629c:	f2af 00d5 	subw	r0, pc, #213	@ 0xd5
  5062a0:	491c      	ldr	r1, [pc, #112]	@ (506314 <SMP_SetSMPIoCaps+0x6c>)
  5062a2:	6f09      	ldr	r1, [r1, #112]	@ 0x70
  5062a4:	6408      	str	r0, [r1, #64]	@ 0x40
  5062a6:	4770      	bx	lr

005062a8 <SMP_SetSMPIoCaps>:
  5062a8:	b57c      	push	{r2, r3, r4, r5, r6, lr}
  5062aa:	4c18      	ldr	r4, [pc, #96]	@ (50630c <SMP_SetSMPIoCaps+0x64>)
  5062ac:	4605      	mov	r5, r0
  5062ae:	4601      	mov	r1, r0
  5062b0:	2206      	movs	r2, #6
  5062b2:	f104 001d 	add.w	r0, r4, #29
  5062b6:	f777 f607 	bl	7dec8 <memcmp>
  5062ba:	b938      	cbnz	r0, 5062cc <SMP_SetSMPIoCaps+0x24>
  5062bc:	f204 2471 	addw	r4, r4, #625	@ 0x271
  5062c0:	7a28      	ldrb	r0, [r5, #8]
  5062c2:	7120      	strb	r0, [r4, #4]
  5062c4:	79a8      	ldrb	r0, [r5, #6]
  5062c6:	7020      	strb	r0, [r4, #0]
  5062c8:	79e8      	ldrb	r0, [r5, #7]
  5062ca:	70a0      	strb	r0, [r4, #2]
  5062cc:	4810      	ldr	r0, [pc, #64]	@ (506310 <SMP_SetSMPIoCaps+0x68>)
  5062ce:	7800      	ldrb	r0, [r0, #0]
  5062d0:	2800      	cmp	r0, #0
  5062d2:	d018      	beq.n	506306 <SMP_SetSMPIoCaps+0x5e>
  5062d4:	4810      	ldr	r0, [pc, #64]	@ (506318 <SMP_SetSMPIoCaps+0x70>)
  5062d6:	f04f 0600 	mov.w	r6, #0
  5062da:	6006      	str	r6, [r0, #0]
  5062dc:	4628      	mov	r0, r5
  5062de:	f734 f515 	bl	3ad0c <Afe42d780>
  5062e2:	0004      	movs	r4, r0
  5062e4:	d00f      	beq.n	506306 <SMP_SetSMPIoCaps+0x5e>
  5062e6:	9600      	str	r6, [sp, #0]
  5062e8:	2206      	movs	r2, #6
  5062ea:	4669      	mov	r1, sp
  5062ec:	f104 0082 	add.w	r0, r4, #130	@ 0x82
  5062f0:	9601      	str	r6, [sp, #4]
  5062f2:	f777 f5e9 	bl	7dec8 <memcmp>
  5062f6:	2800      	cmp	r0, #0
  5062f8:	d105      	bne.n	506306 <SMP_SetSMPIoCaps+0x5e>
  5062fa:	6828      	ldr	r0, [r5, #0]
  5062fc:	f8c4 0082 	str.w	r0, [r4, #130]	@ 0x82
  506300:	88a8      	ldrh	r0, [r5, #4]
  506302:	f8a4 0086 	strh.w	r0, [r4, #134]	@ 0x86
  506306:	bd7c      	pop	{r2, r3, r4, r5, r6, pc}
  506308:	00508e97 	.word	0x00508e97
  50630c:	0020960c 	.word	0x0020960c
  506310:	00210271 	.word	0x00210271
  506314:	00209368 	.word	0x00209368
  506318:	00206254 	.word	0x00206254

0050631c <wiced_hal_gpio_select_function_hook_init>:
  50631c:	4902      	ldr	r1, [pc, #8]	@ (506328 <wiced_hal_gpio_select_function_hook_init+0xc>)
  50631e:	4801      	ldr	r0, [pc, #4]	@ (506324 <wiced_hal_gpio_select_function_hook_init+0x8>)
  506320:	6608      	str	r0, [r1, #96]	@ 0x60
  506322:	4770      	bx	lr
  506324:	00506459 	.word	0x00506459
  506328:	00209a08 	.word	0x00209a08

0050632c <_gpio_configurePin>:
  50632c:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  506330:	4614      	mov	r4, r2
  506332:	461f      	mov	r7, r3
  506334:	4606      	mov	r6, r0
  506336:	460d      	mov	r5, r1
  506338:	f6fd f7d9 	bl	42ee <A832ec000>
  50633c:	2800      	cmp	r0, #0
  50633e:	d068      	beq.n	506412 <_gpio_configurePin+0xe6>
  506340:	4872      	ldr	r0, [pc, #456]	@ (50650c <wiced_hal_unassign_gpio_function+0xa>)
  506342:	eb05 1206 	add.w	r2, r5, r6, lsl #4
  506346:	eb00 0082 	add.w	r0, r0, r2, lsl #2
  50634a:	0461      	lsls	r1, r4, #17
  50634c:	6801      	ldr	r1, [r0, #0]
  50634e:	d50a      	bpl.n	506366 <_gpio_configurePin+0x3a>
  506350:	f041 0108 	orr.w	r1, r1, #8
  506354:	6001      	str	r1, [r0, #0]
  506356:	463a      	mov	r2, r7
  506358:	4629      	mov	r1, r5
  50635a:	4630      	mov	r0, r6
  50635c:	f6fd f7da 	bl	4314 <A5f7f2500>
  506360:	f424 4480 	bic.w	r4, r4, #16384	@ 0x4000
  506364:	e002      	b.n	50636c <_gpio_configurePin+0x40>
  506366:	f021 0108 	bic.w	r1, r1, #8
  50636a:	6001      	str	r1, [r0, #0]
  50636c:	ea55 0006 	orrs.w	r0, r5, r6
  506370:	f44f 174e 	mov.w	r7, #3375104	@ 0x338000
  506374:	d106      	bne.n	506384 <_gpio_configurePin+0x58>
  506376:	f8d7 0200 	ldr.w	r0, [r7, #512]	@ 0x200
  50637a:	f424 7480 	bic.w	r4, r4, #256	@ 0x100
  50637e:	f400 7080 	and.w	r0, r0, #256	@ 0x100
  506382:	4304      	orrs	r4, r0
  506384:	eb05 1006 	add.w	r0, r5, r6, lsl #4
  506388:	f44f 124e 	mov.w	r2, #3375104	@ 0x338000
  50638c:	eb02 0080 	add.w	r0, r2, r0, lsl #2
  506390:	0721      	lsls	r1, r4, #28
  506392:	4680      	mov	r8, r0
  506394:	f643 19f0 	movw	r9, #14832	@ 0x39f0
  506398:	d511      	bpl.n	5063be <_gpio_configurePin+0x92>
  50639a:	2e01      	cmp	r6, #1
  50639c:	d101      	bne.n	5063a2 <_gpio_configurePin+0x76>
  50639e:	2d0a      	cmp	r5, #10
  5063a0:	d012      	beq.n	5063c8 <_gpio_configurePin+0x9c>
  5063a2:	f024 0108 	bic.w	r1, r4, #8
  5063a6:	f8a0 1200 	strh.w	r1, [r0, #512]	@ 0x200
  5063aa:	f8d7 02d8 	ldr.w	r0, [r7, #728]	@ 0x2d8
  5063ae:	0680      	lsls	r0, r0, #26
  5063b0:	d405      	bmi.n	5063be <_gpio_configurePin+0x92>
  5063b2:	2001      	movs	r0, #1
  5063b4:	40a8      	lsls	r0, r5
  5063b6:	b281      	uxth	r1, r0
  5063b8:	4630      	mov	r0, r6
  5063ba:	f6fd f77b 	bl	42b4 <gpio_clearPortInterruptStatus>
  5063be:	f24c 610f 	movw	r1, #50703	@ 0xc60f
  5063c2:	2e01      	cmp	r6, #1
  5063c4:	d00b      	beq.n	5063de <_gpio_configurePin+0xb2>
  5063c6:	e00c      	b.n	5063e2 <_gpio_configurePin+0xb6>
  5063c8:	f8b7 1268 	ldrh.w	r1, [r7, #616]	@ 0x268
  5063cc:	f24c 6007 	movw	r0, #50695	@ 0xc607
  5063d0:	ea01 0109 	and.w	r1, r1, r9
  5063d4:	4020      	ands	r0, r4
  5063d6:	4308      	orrs	r0, r1
  5063d8:	f8a7 0268 	strh.w	r0, [r7, #616]	@ 0x268
  5063dc:	e7e5      	b.n	5063aa <_gpio_configurePin+0x7e>
  5063de:	2d0a      	cmp	r5, #10
  5063e0:	d019      	beq.n	506416 <_gpio_configurePin+0xea>
  5063e2:	f8a8 4200 	strh.w	r4, [r8, #512]	@ 0x200
  5063e6:	2e01      	cmp	r6, #1
  5063e8:	d113      	bne.n	506412 <_gpio_configurePin+0xe6>
  5063ea:	2d0a      	cmp	r5, #10
  5063ec:	d005      	beq.n	5063fa <_gpio_configurePin+0xce>
  5063ee:	2d0b      	cmp	r5, #11
  5063f0:	d003      	beq.n	5063fa <_gpio_configurePin+0xce>
  5063f2:	2d0c      	cmp	r5, #12
  5063f4:	d001      	beq.n	5063fa <_gpio_configurePin+0xce>
  5063f6:	2d0d      	cmp	r5, #13
  5063f8:	d10b      	bne.n	506412 <_gpio_configurePin+0xe6>
  5063fa:	0460      	lsls	r0, r4, #17
  5063fc:	d509      	bpl.n	506412 <_gpio_configurePin+0xe6>
  5063fe:	0520      	lsls	r0, r4, #20
  506400:	d407      	bmi.n	506412 <_gpio_configurePin+0xe6>
  506402:	f444 6000 	orr.w	r0, r4, #2048	@ 0x800
  506406:	2d0a      	cmp	r5, #10
  506408:	d00f      	beq.n	50642a <_gpio_configurePin+0xfe>
  50640a:	eb07 0185 	add.w	r1, r7, r5, lsl #2
  50640e:	f8a1 0240 	strh.w	r0, [r1, #576]	@ 0x240
  506412:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  506416:	f8b7 2268 	ldrh.w	r2, [r7, #616]	@ 0x268
  50641a:	ea04 0001 	and.w	r0, r4, r1
  50641e:	ea02 0209 	and.w	r2, r2, r9
  506422:	4310      	orrs	r0, r2
  506424:	f8a7 0268 	strh.w	r0, [r7, #616]	@ 0x268
  506428:	e7e7      	b.n	5063fa <_gpio_configurePin+0xce>
  50642a:	f8b7 2268 	ldrh.w	r2, [r7, #616]	@ 0x268
  50642e:	4008      	ands	r0, r1
  506430:	ea02 0209 	and.w	r2, r2, r9
  506434:	4310      	orrs	r0, r2
  506436:	f8a7 0268 	strh.w	r0, [r7, #616]	@ 0x268
  50643a:	e7ea      	b.n	506412 <_gpio_configurePin+0xe6>

0050643c <wiced_hal_gpio_select_txpu>:
  50643c:	4a33      	ldr	r2, [pc, #204]	@ (50650c <wiced_hal_unassign_gpio_function+0xa>)
  50643e:	f240 418c 	movw	r1, #1164	@ 0x48c
  506442:	f842 1020 	str.w	r1, [r2, r0, lsl #2]
  506446:	f44f 124e 	mov.w	r2, #3375104	@ 0x338000
  50644a:	eb02 0080 	add.w	r0, r2, r0, lsl #2
  50644e:	f44f 61c0 	mov.w	r1, #1536	@ 0x600
  506452:	f8c0 1200 	str.w	r1, [r0, #512]	@ 0x200
  506456:	4770      	bx	lr

00506458 <wiced_hal_gpio_select_function_hook>:
  506458:	b570      	push	{r4, r5, r6, lr}
  50645a:	4606      	mov	r6, r0
  50645c:	2000      	movs	r0, #0
  50645e:	460c      	mov	r4, r1
  506460:	4615      	mov	r5, r2
  506462:	7010      	strb	r0, [r2, #0]
  506464:	2e27      	cmp	r6, #39	@ 0x27
  506466:	d900      	bls.n	50646a <wiced_hal_gpio_select_function_hook+0x12>
  506468:	bd70      	pop	{r4, r5, r6, pc}
  50646a:	4630      	mov	r0, r6
  50646c:	f7a5 f21a 	bl	ab8a4 <A953af400>
  506470:	0001      	movs	r1, r0
  506472:	d002      	beq.n	50647a <wiced_hal_gpio_select_function_hook+0x22>
  506474:	4630      	mov	r0, r6
  506476:	f7a5 f1dd 	bl	ab834 <A7f37f800>
  50647a:	2001      	movs	r0, #1
  50647c:	2c5b      	cmp	r4, #91	@ 0x5b
  50647e:	d03a      	beq.n	5064f6 <wiced_hal_gpio_select_function_hook+0x9e>
  506480:	dc0b      	bgt.n	50649a <wiced_hal_gpio_select_function_hook+0x42>
  506482:	2c58      	cmp	r4, #88	@ 0x58
  506484:	d037      	beq.n	5064f6 <wiced_hal_gpio_select_function_hook+0x9e>
  506486:	dc03      	bgt.n	506490 <wiced_hal_gpio_select_function_hook+0x38>
  506488:	b364      	cbz	r4, 5064e4 <wiced_hal_gpio_select_function_hook+0x8c>
  50648a:	2c57      	cmp	r4, #87	@ 0x57
  50648c:	d122      	bne.n	5064d4 <wiced_hal_gpio_select_function_hook+0x7c>
  50648e:	e032      	b.n	5064f6 <wiced_hal_gpio_select_function_hook+0x9e>
  506490:	2c59      	cmp	r4, #89	@ 0x59
  506492:	d030      	beq.n	5064f6 <wiced_hal_gpio_select_function_hook+0x9e>
  506494:	2c5a      	cmp	r4, #90	@ 0x5a
  506496:	d11d      	bne.n	5064d4 <wiced_hal_gpio_select_function_hook+0x7c>
  506498:	e02d      	b.n	5064f6 <wiced_hal_gpio_select_function_hook+0x9e>
  50649a:	f44f 1148 	mov.w	r1, #3276800	@ 0x320000
  50649e:	2c81      	cmp	r4, #129	@ 0x81
  5064a0:	d01b      	beq.n	5064da <wiced_hal_gpio_select_function_hook+0x82>
  5064a2:	dc04      	bgt.n	5064ae <wiced_hal_gpio_select_function_hook+0x56>
  5064a4:	2c5c      	cmp	r4, #92	@ 0x5c
  5064a6:	d026      	beq.n	5064f6 <wiced_hal_gpio_select_function_hook+0x9e>
  5064a8:	2c80      	cmp	r4, #128	@ 0x80
  5064aa:	d113      	bne.n	5064d4 <wiced_hal_gpio_select_function_hook+0x7c>
  5064ac:	e00c      	b.n	5064c8 <wiced_hal_gpio_select_function_hook+0x70>
  5064ae:	2c82      	cmp	r4, #130	@ 0x82
  5064b0:	d005      	beq.n	5064be <wiced_hal_gpio_select_function_hook+0x66>
  5064b2:	2c83      	cmp	r4, #131	@ 0x83
  5064b4:	d10e      	bne.n	5064d4 <wiced_hal_gpio_select_function_hook+0x7c>
  5064b6:	4630      	mov	r0, r6
  5064b8:	f7ff ffc0 	bl	50643c <wiced_hal_gpio_select_txpu>
  5064bc:	e00b      	b.n	5064d6 <wiced_hal_gpio_select_function_hook+0x7e>
  5064be:	f8d1 2218 	ldr.w	r2, [r1, #536]	@ 0x218
  5064c2:	f422 5200 	bic.w	r2, r2, #8192	@ 0x2000
  5064c6:	e003      	b.n	5064d0 <wiced_hal_gpio_select_function_hook+0x78>
  5064c8:	f8d1 2218 	ldr.w	r2, [r1, #536]	@ 0x218
  5064cc:	f422 4200 	bic.w	r2, r2, #32768	@ 0x8000
  5064d0:	f8c1 2218 	str.w	r2, [r1, #536]	@ 0x218
  5064d4:	7028      	strb	r0, [r5, #0]
  5064d6:	2001      	movs	r0, #1
  5064d8:	bd70      	pop	{r4, r5, r6, pc}
  5064da:	f8d1 2218 	ldr.w	r2, [r1, #536]	@ 0x218
  5064de:	f422 4280 	bic.w	r2, r2, #16384	@ 0x4000
  5064e2:	e7f5      	b.n	5064d0 <wiced_hal_gpio_select_function_hook+0x78>
  5064e4:	4621      	mov	r1, r4
  5064e6:	4630      	mov	r0, r6
  5064e8:	f7a5 f1e3 	bl	ab8b2 <Aa3512000>
  5064ec:	4907      	ldr	r1, [pc, #28]	@ (50650c <wiced_hal_unassign_gpio_function+0xa>)
  5064ee:	2004      	movs	r0, #4
  5064f0:	f841 0026 	str.w	r0, [r1, r6, lsl #2]
  5064f4:	e7ef      	b.n	5064d6 <wiced_hal_gpio_select_function_hook+0x7e>
  5064f6:	3c57      	subs	r4, #87	@ 0x57
  5064f8:	b2e1      	uxtb	r1, r4
  5064fa:	4630      	mov	r0, r6
  5064fc:	f000 f92a 	bl	506754 <wiced_hal_pwm_configure_pin>
  506500:	e7e9      	b.n	5064d6 <wiced_hal_gpio_select_function_hook+0x7e>

00506502 <wiced_hal_unassign_gpio_function>:
  506502:	b2c9      	uxtb	r1, r1
  506504:	b2c0      	uxtb	r0, r0
  506506:	f7a5 b195 	b.w	ab834 <A7f37f800>
  50650a:	0000      	.short	0x0000
  50650c:	00338400 	.word	0x00338400

00506510 <wiced_hal_i2c_combined_read>:
  506510:	b538      	push	{r3, r4, r5, lr}
  506512:	b2db      	uxtb	r3, r3
  506514:	9c04      	ldr	r4, [sp, #16]
  506516:	9400      	str	r4, [sp, #0]
  506518:	f7dd f67d 	bl	e4216 <A298b1400>
  50651c:	bd38      	pop	{r3, r4, r5, pc}

0050651e <_i2cm_setTransactionSpeed>:
  50651e:	4813      	ldr	r0, [pc, #76]	@ (50656c <wiced_hal_i2c_get_speed+0xa>)
  506520:	f44f 1159 	mov.w	r1, #3555328	@ 0x364000
  506524:	8800      	ldrh	r0, [r0, #0]
  506526:	b2c2      	uxtb	r2, r0
  506528:	604a      	str	r2, [r1, #4]
  50652a:	f3c0 0247 	ubfx	r2, r0, #1, #8
  50652e:	60ca      	str	r2, [r1, #12]
  506530:	0a02      	lsrs	r2, r0, #8
  506532:	608a      	str	r2, [r1, #8]
  506534:	0a40      	lsrs	r0, r0, #9
  506536:	6108      	str	r0, [r1, #16]
  506538:	4770      	bx	lr

0050653a <wiced_hal_i2c_init>:
  50653a:	b510      	push	{r4, lr}
  50653c:	f7dd f618 	bl	e4170 <A52053800>
  506540:	490a      	ldr	r1, [pc, #40]	@ (50656c <wiced_hal_i2c_get_speed+0xa>)
  506542:	20f0      	movs	r0, #240	@ 0xf0
  506544:	8008      	strh	r0, [r1, #0]
  506546:	bd10      	pop	{r4, pc}

00506548 <wiced_hal_i2c_set_speed>:
  506548:	4908      	ldr	r1, [pc, #32]	@ (50656c <wiced_hal_i2c_get_speed+0xa>)
  50654a:	f5b0 5f00 	cmp.w	r0, #8192	@ 0x2000
  50654e:	8008      	strh	r0, [r1, #0]
  506550:	d302      	bcc.n	506558 <wiced_hal_i2c_set_speed+0x10>
  506552:	f641 72ff 	movw	r2, #8191	@ 0x1fff
  506556:	800a      	strh	r2, [r1, #0]
  506558:	280a      	cmp	r0, #10
  50655a:	d201      	bcs.n	506560 <wiced_hal_i2c_set_speed+0x18>
  50655c:	200a      	movs	r0, #10
  50655e:	8008      	strh	r0, [r1, #0]
  506560:	e7dd      	b.n	50651e <_i2cm_setTransactionSpeed>

00506562 <wiced_hal_i2c_get_speed>:
  506562:	4802      	ldr	r0, [pc, #8]	@ (50656c <wiced_hal_i2c_get_speed+0xa>)
  506564:	8800      	ldrh	r0, [r0, #0]
  506566:	b2c0      	uxtb	r0, r0
  506568:	4770      	bx	lr
  50656a:	0000      	.short	0x0000
  50656c:	00210278 	.word	0x00210278

00506570 <wiced_hal_mia_is_reset_reason_hid_timeout>:
  506570:	f700 b254 	b.w	6a1c <A2922f400>

00506574 <wiced_hal_mia_notificationRegisterKeyscan>:
  506574:	f700 b056 	b.w	6624 <Abc2215e0>

00506578 <wiced_hal_mia_notificationRegisterQuad>:
  506578:	f700 b05a 	b.w	6630 <A12777400>

0050657c <wiced_hal_mia_pollHardware>:
  50657c:	f700 b036 	b.w	65ec <A37c4a080>

00506580 <_wiced_hal_pspi_init>:
  506580:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  506584:	1e04      	subs	r4, r0, #0
  506586:	e9dd b80d 	ldrd	fp, r8, [sp, #52]	@ 0x34
  50658a:	f8dd 9030 	ldr.w	r9, [sp, #48]	@ 0x30
  50658e:	460d      	mov	r5, r1
  506590:	4616      	mov	r6, r2
  506592:	461f      	mov	r7, r3
  506594:	d002      	beq.n	50659c <_wiced_hal_pspi_init+0x1c>
  506596:	f04f 0001 	mov.w	r0, #1
  50659a:	e001      	b.n	5065a0 <_wiced_hal_pspi_init+0x20>
  50659c:	f04f 0000 	mov.w	r0, #0
  5065a0:	4682      	mov	sl, r0
  5065a2:	d10b      	bne.n	5065bc <_wiced_hal_pspi_init+0x3c>
  5065a4:	4820      	ldr	r0, [pc, #128]	@ (506628 <_wiced_hal_pspi_init+0xa8>)
  5065a6:	2101      	movs	r1, #1
  5065a8:	6081      	str	r1, [r0, #8]
  5065aa:	6802      	ldr	r2, [r0, #0]
  5065ac:	f022 0203 	bic.w	r2, r2, #3
  5065b0:	6002      	str	r2, [r0, #0]
  5065b2:	6802      	ldr	r2, [r0, #0]
  5065b4:	f042 0202 	orr.w	r2, r2, #2
  5065b8:	6002      	str	r2, [r0, #0]
  5065ba:	6041      	str	r1, [r0, #4]
  5065bc:	f6ff f7a1 	bl	6502 <A714b7800>
  5065c0:	481a      	ldr	r0, [pc, #104]	@ (50662c <_wiced_hal_pspi_init+0xac>)
  5065c2:	b114      	cbz	r4, 5065ca <_wiced_hal_pspi_init+0x4a>
  5065c4:	2c01      	cmp	r4, #1
  5065c6:	d009      	beq.n	5065dc <_wiced_hal_pspi_init+0x5c>
  5065c8:	e013      	b.n	5065f2 <_wiced_hal_pspi_init+0x72>
  5065ca:	7005      	strb	r5, [r0, #0]
  5065cc:	f8a0 6001 	strh.w	r6, [r0, #1]
  5065d0:	f8c0 7003 	str.w	r7, [r0, #3]
  5065d4:	4650      	mov	r0, sl
  5065d6:	f784 f05f 	bl	8a698 <Ae6976400>
  5065da:	e00a      	b.n	5065f2 <_wiced_hal_pspi_init+0x72>
  5065dc:	4914      	ldr	r1, [pc, #80]	@ (506630 <_wiced_hal_pspi_init+0xb0>)
  5065de:	700d      	strb	r5, [r1, #0]
  5065e0:	4914      	ldr	r1, [pc, #80]	@ (506634 <_wiced_hal_pspi_init+0xb4>)
  5065e2:	800e      	strh	r6, [r1, #0]
  5065e4:	f8c0 7007 	str.w	r7, [r0, #7]
  5065e8:	4650      	mov	r0, sl
  5065ea:	f784 f055 	bl	8a698 <Ae6976400>
  5065ee:	f784 f34b 	bl	8ac88 <A08d4b800>
  5065f2:	2d01      	cmp	r5, #1
  5065f4:	d10b      	bne.n	50660e <_wiced_hal_pspi_init+0x8e>
  5065f6:	f1b9 0f00 	cmp.w	r9, #0
  5065fa:	d012      	beq.n	506622 <_wiced_hal_pspi_init+0xa2>
  5065fc:	2300      	movs	r3, #0
  5065fe:	f008 010f 	and.w	r1, r8, #15
  506602:	ea4f 1018 	mov.w	r0, r8, lsr #4
  506606:	f44f 428c 	mov.w	r2, #17920	@ 0x4600
  50660a:	f6fd f69b 	bl	4344 <Af04c7000>
  50660e:	f8cd b000 	str.w	fp, [sp]
  506612:	e9dd 120a 	ldrd	r1, r2, [sp, #40]	@ 0x28
  506616:	464b      	mov	r3, r9
  506618:	4650      	mov	r0, sl
  50661a:	f784 f090 	bl	8a73e <A9c8efe00>
  50661e:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  506622:	2301      	movs	r3, #1
  506624:	e7eb      	b.n	5065fe <_wiced_hal_pspi_init+0x7e>
  506626:	0000      	.short	0x0000
  506628:	003200b4 	.word	0x003200b4
  50662c:	002065a4 	.word	0x002065a4
  506630:	00206594 	.word	0x00206594
  506634:	00206596 	.word	0x00206596

00506638 <wiced_hal_puart_set_watermark_level>:
  506638:	4933      	ldr	r1, [pc, #204]	@ (506708 <wiced_hal_puart_configuration+0x52>)
  50663a:	6008      	str	r0, [r1, #0]
  50663c:	4933      	ldr	r1, [pc, #204]	@ (50670c <wiced_hal_puart_configuration+0x56>)
  50663e:	6008      	str	r0, [r1, #0]
  506640:	4770      	bx	lr

00506642 <wiced_hal_puart_restore>:
  506642:	b570      	push	{r4, r5, r6, lr}
  506644:	2020      	movs	r0, #32
  506646:	f7a5 f121 	bl	ab88c <A56543c00>
  50664a:	4605      	mov	r5, r0
  50664c:	2021      	movs	r0, #33	@ 0x21
  50664e:	f7a5 f11d 	bl	ab88c <A56543c00>
  506652:	4604      	mov	r4, r0
  506654:	2d28      	cmp	r5, #40	@ 0x28
  506656:	d101      	bne.n	50665c <wiced_hal_puart_restore+0x1a>
  506658:	2c28      	cmp	r4, #40	@ 0x28
  50665a:	d02b      	beq.n	5066b4 <wiced_hal_puart_restore+0x72>
  50665c:	f7b9 f2f0 	bl	bfc40 <A40847000>
  506660:	f7cd f1b3 	bl	d39ca <wiced_hal_puart_flow_off>
  506664:	f7cd f1bb 	bl	d39de <wiced_hal_puart_enable_tx>
  506668:	2d28      	cmp	r5, #40	@ 0x28
  50666a:	d007      	beq.n	50667c <wiced_hal_puart_restore+0x3a>
  50666c:	2120      	movs	r1, #32
  50666e:	4628      	mov	r0, r5
  506670:	f7a5 f0e0 	bl	ab834 <A7f37f800>
  506674:	2120      	movs	r1, #32
  506676:	4628      	mov	r0, r5
  506678:	f7a5 f11b 	bl	ab8b2 <Aa3512000>
  50667c:	2c28      	cmp	r4, #40	@ 0x28
  50667e:	d007      	beq.n	506690 <wiced_hal_puart_restore+0x4e>
  506680:	2121      	movs	r1, #33	@ 0x21
  506682:	4620      	mov	r0, r4
  506684:	f7a5 f0d6 	bl	ab834 <A7f37f800>
  506688:	2121      	movs	r1, #33	@ 0x21
  50668a:	4620      	mov	r0, r4
  50668c:	f7a5 f111 	bl	ab8b2 <Aa3512000>
  506690:	481f      	ldr	r0, [pc, #124]	@ (506710 <wiced_hal_puart_configuration+0x5a>)
  506692:	6800      	ldr	r0, [r0, #0]
  506694:	b108      	cbz	r0, 50669a <wiced_hal_puart_restore+0x58>
  506696:	f7b9 f319 	bl	bfccc <A5a033800>
  50669a:	481e      	ldr	r0, [pc, #120]	@ (506714 <wiced_hal_puart_configuration+0x5e>)
  50669c:	2100      	movs	r1, #0
  50669e:	6802      	ldr	r2, [r0, #0]
  5066a0:	4608      	mov	r0, r1
  5066a2:	f7b9 f28c 	bl	bfbbe <A843bd000>
  5066a6:	4818      	ldr	r0, [pc, #96]	@ (506708 <wiced_hal_puart_configuration+0x52>)
  5066a8:	6800      	ldr	r0, [r0, #0]
  5066aa:	2800      	cmp	r0, #0
  5066ac:	d002      	beq.n	5066b4 <wiced_hal_puart_restore+0x72>
  5066ae:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  5066b2:	e7c1      	b.n	506638 <wiced_hal_puart_set_watermark_level>
  5066b4:	bd70      	pop	{r4, r5, r6, pc}

005066b6 <wiced_hal_puart_configuration>:
  5066b6:	b570      	push	{r4, r5, r6, lr}
  5066b8:	460c      	mov	r4, r1
  5066ba:	4917      	ldr	r1, [pc, #92]	@ (506718 <wiced_hal_puart_configuration+0x62>)
  5066bc:	0015      	movs	r5, r2
  5066be:	d103      	bne.n	5066c8 <wiced_hal_puart_configuration+0x12>
  5066c0:	4288      	cmp	r0, r1
  5066c2:	d901      	bls.n	5066c8 <wiced_hal_puart_configuration+0x12>
  5066c4:	2000      	movs	r0, #0
  5066c6:	bd70      	pop	{r4, r5, r6, pc}
  5066c8:	4602      	mov	r2, r0
  5066ca:	2100      	movs	r1, #0
  5066cc:	4608      	mov	r0, r1
  5066ce:	f7b9 f276 	bl	bfbbe <A843bd000>
  5066d2:	4912      	ldr	r1, [pc, #72]	@ (50671c <wiced_hal_puart_configuration+0x66>)
  5066d4:	f8d1 021c 	ldr.w	r0, [r1, #540]	@ 0x21c
  5066d8:	f000 00fe 	and.w	r0, r0, #254	@ 0xfe
  5066dc:	4328      	orrs	r0, r5
  5066de:	b144      	cbz	r4, 5066f2 <wiced_hal_puart_configuration+0x3c>
  5066e0:	2c01      	cmp	r4, #1
  5066e2:	d002      	beq.n	5066ea <wiced_hal_puart_configuration+0x34>
  5066e4:	2c02      	cmp	r4, #2
  5066e6:	d10a      	bne.n	5066fe <wiced_hal_puart_configuration+0x48>
  5066e8:	e007      	b.n	5066fa <wiced_hal_puart_configuration+0x44>
  5066ea:	b2c0      	uxtb	r0, r0
  5066ec:	f040 0006 	orr.w	r0, r0, #6
  5066f0:	e005      	b.n	5066fe <wiced_hal_puart_configuration+0x48>
  5066f2:	f000 00f9 	and.w	r0, r0, #249	@ 0xf9
  5066f6:	1c80      	adds	r0, r0, #2
  5066f8:	e001      	b.n	5066fe <wiced_hal_puart_configuration+0x48>
  5066fa:	f000 00f9 	and.w	r0, r0, #249	@ 0xf9
  5066fe:	f8c1 021c 	str.w	r0, [r1, #540]	@ 0x21c
  506702:	2001      	movs	r0, #1
  506704:	bd70      	pop	{r4, r5, r6, pc}
  506706:	0000      	.short	0x0000
  506708:	0021027c 	.word	0x0021027c
  50670c:	0035222c 	.word	0x0035222c
  506710:	002064b8 	.word	0x002064b8
  506714:	002064c4 	.word	0x002064c4
  506718:	00299d68 	.word	0x00299d68
  50671c:	00352000 	.word	0x00352000

00506720 <wiced_hal_pwm_start>:
  506720:	b538      	push	{r3, r4, r5, lr}
  506722:	9c04      	ldr	r4, [sp, #16]
  506724:	b124      	cbz	r4, 506730 <wiced_hal_pwm_start+0x10>
  506726:	2400      	movs	r4, #0
  506728:	9400      	str	r4, [sp, #0]
  50672a:	f7bb f16f 	bl	c1a0c <Ab2ba5f00>
  50672e:	bd38      	pop	{r3, r4, r5, pc}
  506730:	2401      	movs	r4, #1
  506732:	e7f9      	b.n	506728 <wiced_hal_pwm_start+0x8>

00506734 <wiced_hal_pwm_change_values>:
  506734:	f7bb b13d 	b.w	c19b2 <A5117fe00>

00506738 <wiced_hal_pwm_get_toggle_count>:
  506738:	f7bb b1de 	b.w	c1af8 <Ab1de3300>

0050673c <wiced_hal_pwm_get_init_value>:
  50673c:	f7bb b1ea 	b.w	c1b14 <A726acc00>

00506740 <wiced_hal_pwm_disable>:
  506740:	4601      	mov	r1, r0
  506742:	2001      	movs	r0, #1
  506744:	4088      	lsls	r0, r1
  506746:	f7bb b0f7 	b.w	c1938 <A5af2bb00>

0050674a <wiced_hal_pwm_enable>:
  50674a:	4601      	mov	r1, r0
  50674c:	2001      	movs	r0, #1
  50674e:	4088      	lsls	r0, r1
  506750:	f7bb b0b0 	b.w	c18b4 <A1163a800>

00506754 <wiced_hal_pwm_configure_pin>:
  506754:	4a0f      	ldr	r2, [pc, #60]	@ (506794 <wiced_hal_pwm_get_params+0x22>)
  506756:	eb02 0080 	add.w	r0, r2, r0, lsl #2
  50675a:	6802      	ldr	r2, [r0, #0]
  50675c:	f422 627f 	bic.w	r2, r2, #4080	@ 0xff0
  506760:	6002      	str	r2, [r0, #0]
  506762:	6802      	ldr	r2, [r0, #0]
  506764:	f240 3317 	movw	r3, #791	@ 0x317
  506768:	eb03 1101 	add.w	r1, r3, r1, lsl #4
  50676c:	430a      	orrs	r2, r1
  50676e:	6002      	str	r2, [r0, #0]
  506770:	4770      	bx	lr

00506772 <wiced_hal_pwm_get_params>:
  506772:	b510      	push	{r4, lr}
  506774:	2964      	cmp	r1, #100	@ 0x64
  506776:	d80b      	bhi.n	506790 <wiced_hal_pwm_get_params+0x1e>
  506778:	fbb0 f0f2 	udiv	r0, r0, r2
  50677c:	f64f 72ff 	movw	r2, #65535	@ 0xffff
  506780:	1a14      	subs	r4, r2, r0
  506782:	4348      	muls	r0, r1
  506784:	2164      	movs	r1, #100	@ 0x64
  506786:	fbb0 f0f1 	udiv	r0, r0, r1
  50678a:	601c      	str	r4, [r3, #0]
  50678c:	1a10      	subs	r0, r2, r0
  50678e:	6058      	str	r0, [r3, #4]
  506790:	bd10      	pop	{r4, pc}
  506792:	0000      	.short	0x0000
  506794:	00338400 	.word	0x00338400

00506798 <hci_uart_rts_cts_flow_control_init>:
  506798:	4903      	ldr	r1, [pc, #12]	@ (5067a8 <is_use_rts_cts_flow_control+0x8>)
  50679a:	2001      	movs	r0, #1
  50679c:	6008      	str	r0, [r1, #0]
  50679e:	4770      	bx	lr

005067a0 <is_use_rts_cts_flow_control>:
  5067a0:	4801      	ldr	r0, [pc, #4]	@ (5067a8 <is_use_rts_cts_flow_control+0x8>)
  5067a2:	6800      	ldr	r0, [r0, #0]
  5067a4:	4770      	bx	lr
  5067a6:	0000      	.short	0x0000
  5067a8:	00210280 	.word	0x00210280

005067ac <bthci_cmd_vs_EnterHidOffMode>:
  5067ac:	b510      	push	{r4, lr}
  5067ae:	f100 0409 	add.w	r4, r0, #9
  5067b2:	f8b0 0009 	ldrh.w	r0, [r0, #9]
  5067b6:	2100      	movs	r1, #0
  5067b8:	f70a f7f1 	bl	1179e <A571acc00>
  5067bc:	f640 30b8 	movw	r0, #3000	@ 0xbb8
  5067c0:	f778 f76c 	bl	7f69c <A1946b200>
  5067c4:	f8d4 0003 	ldr.w	r0, [r4, #3]
  5067c8:	f44f 717a 	mov.w	r1, #1000	@ 0x3e8
  5067cc:	fbb0 f0f1 	udiv	r0, r0, r1
  5067d0:	2200      	movs	r2, #0
  5067d2:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  5067d6:	2128      	movs	r1, #40	@ 0x28
  5067d8:	f700 b0c2 	b.w	6960 <A97df7800>

005067dc <bthci_cmd_GetLibraryCommandHandler>:
  5067dc:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  5067e0:	2500      	movs	r5, #0
  5067e2:	460c      	mov	r4, r1
  5067e4:	600d      	str	r5, [r1, #0]
  5067e6:	4e6a      	ldr	r6, [pc, #424]	@ (506990 <bthci_cmd_GetLibraryCommandHandler+0x1b4>)
  5067e8:	2706      	movs	r7, #6
  5067ea:	496a      	ldr	r1, [pc, #424]	@ (506994 <bthci_cmd_GetLibraryCommandHandler+0x1b8>)
  5067ec:	2b05      	cmp	r3, #5
  5067ee:	d072      	beq.n	5068d6 <bthci_cmd_GetLibraryCommandHandler+0xfa>
  5067f0:	dc06      	bgt.n	506800 <bthci_cmd_GetLibraryCommandHandler+0x24>
  5067f2:	2b01      	cmp	r3, #1
  5067f4:	d068      	beq.n	5068c8 <bthci_cmd_GetLibraryCommandHandler+0xec>
  5067f6:	2b03      	cmp	r3, #3
  5067f8:	d07d      	beq.n	5068f6 <bthci_cmd_GetLibraryCommandHandler+0x11a>
  5067fa:	2b04      	cmp	r3, #4
  5067fc:	d12f      	bne.n	50685e <bthci_cmd_GetLibraryCommandHandler+0x82>
  5067fe:	e047      	b.n	506890 <bthci_cmd_GetLibraryCommandHandler+0xb4>
  506800:	2b06      	cmp	r3, #6
  506802:	d06a      	beq.n	5068da <bthci_cmd_GetLibraryCommandHandler+0xfe>
  506804:	2b08      	cmp	r3, #8
  506806:	d052      	beq.n	5068ae <bthci_cmd_GetLibraryCommandHandler+0xd2>
  506808:	2b3f      	cmp	r3, #63	@ 0x3f
  50680a:	d128      	bne.n	50685e <bthci_cmd_GetLibraryCommandHandler+0x82>
  50680c:	f5a2 7580 	sub.w	r5, r2, #256	@ 0x100
  506810:	3ddd      	subs	r5, #221	@ 0xdd
  506812:	d103      	bne.n	50681c <bthci_cmd_GetLibraryCommandHandler+0x40>
  506814:	6ecd      	ldr	r5, [r1, #108]	@ 0x6c
  506816:	6025      	str	r5, [r4, #0]
  506818:	6f0d      	ldr	r5, [r1, #112]	@ 0x70
  50681a:	6065      	str	r5, [r4, #4]
  50681c:	4d5d      	ldr	r5, [pc, #372]	@ (506994 <bthci_cmd_GetLibraryCommandHandler+0x1b8>)
  50681e:	3580      	adds	r5, #128	@ 0x80
  506820:	f5b2 7fec 	cmp.w	r2, #472	@ 0x1d8
  506824:	d01c      	beq.n	506860 <bthci_cmd_GetLibraryCommandHandler+0x84>
  506826:	f5a2 7680 	sub.w	r6, r2, #256	@ 0x100
  50682a:	3ec9      	subs	r6, #201	@ 0xc9
  50682c:	d103      	bne.n	506836 <bthci_cmd_GetLibraryCommandHandler+0x5a>
  50682e:	686e      	ldr	r6, [r5, #4]
  506830:	6026      	str	r6, [r4, #0]
  506832:	68ae      	ldr	r6, [r5, #8]
  506834:	6066      	str	r6, [r4, #4]
  506836:	2a10      	cmp	r2, #16
  506838:	d016      	beq.n	506868 <bthci_cmd_GetLibraryCommandHandler+0x8c>
  50683a:	f5b2 7fee 	cmp.w	r2, #476	@ 0x1dc
  50683e:	d017      	beq.n	506870 <bthci_cmd_GetLibraryCommandHandler+0x94>
  506840:	2a16      	cmp	r2, #22
  506842:	d019      	beq.n	506878 <bthci_cmd_GetLibraryCommandHandler+0x9c>
  506844:	2a26      	cmp	r2, #38	@ 0x26
  506846:	d01b      	beq.n	506880 <bthci_cmd_GetLibraryCommandHandler+0xa4>
  506848:	f5a2 7580 	sub.w	r5, r2, #256	@ 0x100
  50684c:	3dd9      	subs	r5, #217	@ 0xd9
  50684e:	d103      	bne.n	506858 <bthci_cmd_GetLibraryCommandHandler+0x7c>
  506850:	6ccd      	ldr	r5, [r1, #76]	@ 0x4c
  506852:	6025      	str	r5, [r4, #0]
  506854:	6d0d      	ldr	r5, [r1, #80]	@ 0x50
  506856:	6065      	str	r5, [r4, #4]
  506858:	f5b2 7fed 	cmp.w	r2, #474	@ 0x1da
  50685c:	d014      	beq.n	506888 <bthci_cmd_GetLibraryCommandHandler+0xac>
  50685e:	e08d      	b.n	50697c <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  506860:	68ee      	ldr	r6, [r5, #12]
  506862:	6026      	str	r6, [r4, #0]
  506864:	692d      	ldr	r5, [r5, #16]
  506866:	e073      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506868:	696e      	ldr	r6, [r5, #20]
  50686a:	6026      	str	r6, [r4, #0]
  50686c:	69ad      	ldr	r5, [r5, #24]
  50686e:	e06f      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506870:	6b4d      	ldr	r5, [r1, #52]	@ 0x34
  506872:	6025      	str	r5, [r4, #0]
  506874:	6b8d      	ldr	r5, [r1, #56]	@ 0x38
  506876:	e06b      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506878:	6bcd      	ldr	r5, [r1, #60]	@ 0x3c
  50687a:	6025      	str	r5, [r4, #0]
  50687c:	6c0d      	ldr	r5, [r1, #64]	@ 0x40
  50687e:	e067      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506880:	6c4d      	ldr	r5, [r1, #68]	@ 0x44
  506882:	6025      	str	r5, [r4, #0]
  506884:	6c8d      	ldr	r5, [r1, #72]	@ 0x48
  506886:	e063      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506888:	6d4d      	ldr	r5, [r1, #84]	@ 0x54
  50688a:	6025      	str	r5, [r4, #0]
  50688c:	6d8d      	ldr	r5, [r1, #88]	@ 0x58
  50688e:	e05f      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506890:	2a01      	cmp	r2, #1
  506892:	d004      	beq.n	50689e <bthci_cmd_GetLibraryCommandHandler+0xc2>
  506894:	2a02      	cmp	r2, #2
  506896:	d006      	beq.n	5068a6 <bthci_cmd_GetLibraryCommandHandler+0xca>
  506898:	2a0a      	cmp	r2, #10
  50689a:	d06c      	beq.n	506976 <bthci_cmd_GetLibraryCommandHandler+0x19a>
  50689c:	e06e      	b.n	50697c <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  50689e:	694d      	ldr	r5, [r1, #20]
  5068a0:	6025      	str	r5, [r4, #0]
  5068a2:	698d      	ldr	r5, [r1, #24]
  5068a4:	e054      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  5068a6:	684d      	ldr	r5, [r1, #4]
  5068a8:	6025      	str	r5, [r4, #0]
  5068aa:	688d      	ldr	r5, [r1, #8]
  5068ac:	e050      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  5068ae:	2a4b      	cmp	r2, #75	@ 0x4b
  5068b0:	d002      	beq.n	5068b8 <bthci_cmd_GetLibraryCommandHandler+0xdc>
  5068b2:	2a26      	cmp	r2, #38	@ 0x26
  5068b4:	d004      	beq.n	5068c0 <bthci_cmd_GetLibraryCommandHandler+0xe4>
  5068b6:	e061      	b.n	50697c <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  5068b8:	6e4d      	ldr	r5, [r1, #100]	@ 0x64
  5068ba:	6025      	str	r5, [r4, #0]
  5068bc:	6e8d      	ldr	r5, [r1, #104]	@ 0x68
  5068be:	e047      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  5068c0:	68cd      	ldr	r5, [r1, #12]
  5068c2:	6025      	str	r5, [r4, #0]
  5068c4:	690d      	ldr	r5, [r1, #16]
  5068c6:	e043      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  5068c8:	2a28      	cmp	r2, #40	@ 0x28
  5068ca:	d007      	beq.n	5068dc <bthci_cmd_GetLibraryCommandHandler+0x100>
  5068cc:	2a3d      	cmp	r2, #61	@ 0x3d
  5068ce:	d009      	beq.n	5068e4 <bthci_cmd_GetLibraryCommandHandler+0x108>
  5068d0:	2a17      	cmp	r2, #23
  5068d2:	d00c      	beq.n	5068ee <bthci_cmd_GetLibraryCommandHandler+0x112>
  5068d4:	e052      	b.n	50697c <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  5068d6:	e041      	b.n	50695c <bthci_cmd_GetLibraryCommandHandler+0x180>
  5068d8:	e00d      	b.n	5068f6 <bthci_cmd_GetLibraryCommandHandler+0x11a>
  5068da:	e046      	b.n	50696a <bthci_cmd_GetLibraryCommandHandler+0x18e>
  5068dc:	6f4d      	ldr	r5, [r1, #116]	@ 0x74
  5068de:	6025      	str	r5, [r4, #0]
  5068e0:	6f8d      	ldr	r5, [r1, #120]	@ 0x78
  5068e2:	e035      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  5068e4:	6fcd      	ldr	r5, [r1, #124]	@ 0x7c
  5068e6:	6025      	str	r5, [r4, #0]
  5068e8:	f8d1 5080 	ldr.w	r5, [r1, #128]	@ 0x80
  5068ec:	e030      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  5068ee:	6dcd      	ldr	r5, [r1, #92]	@ 0x5c
  5068f0:	6025      	str	r5, [r4, #0]
  5068f2:	6e0d      	ldr	r5, [r1, #96]	@ 0x60
  5068f4:	e02c      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  5068f6:	2a61      	cmp	r2, #97	@ 0x61
  5068f8:	d019      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  5068fa:	2a62      	cmp	r2, #98	@ 0x62
  5068fc:	d017      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  5068fe:	2a64      	cmp	r2, #100	@ 0x64
  506900:	d015      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  506902:	2a65      	cmp	r2, #101	@ 0x65
  506904:	d013      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  506906:	2a66      	cmp	r2, #102	@ 0x66
  506908:	d011      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  50690a:	2a67      	cmp	r2, #103	@ 0x67
  50690c:	d00f      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  50690e:	2a69      	cmp	r2, #105	@ 0x69
  506910:	d00d      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  506912:	2a6a      	cmp	r2, #106	@ 0x6a
  506914:	d00b      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  506916:	2a6b      	cmp	r2, #107	@ 0x6b
  506918:	d009      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  50691a:	2a0d      	cmp	r2, #13
  50691c:	d007      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  50691e:	2a11      	cmp	r2, #17
  506920:	d005      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  506922:	2a12      	cmp	r2, #18
  506924:	d003      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  506926:	2a2e      	cmp	r2, #46	@ 0x2e
  506928:	d001      	beq.n	50692e <bthci_cmd_GetLibraryCommandHandler+0x152>
  50692a:	2a2f      	cmp	r2, #47	@ 0x2f
  50692c:	d102      	bne.n	506934 <bthci_cmd_GetLibraryCommandHandler+0x158>
  50692e:	6026      	str	r6, [r4, #0]
  506930:	80e7      	strh	r7, [r4, #6]
  506932:	80a5      	strh	r5, [r4, #4]
  506934:	2a6c      	cmp	r2, #108	@ 0x6c
  506936:	d004      	beq.n	506942 <bthci_cmd_GetLibraryCommandHandler+0x166>
  506938:	2a6d      	cmp	r2, #109	@ 0x6d
  50693a:	d006      	beq.n	50694a <bthci_cmd_GetLibraryCommandHandler+0x16e>
  50693c:	2a33      	cmp	r2, #51	@ 0x33
  50693e:	d009      	beq.n	506954 <bthci_cmd_GetLibraryCommandHandler+0x178>
  506940:	e01c      	b.n	50697c <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  506942:	69cd      	ldr	r5, [r1, #28]
  506944:	6025      	str	r5, [r4, #0]
  506946:	6a0d      	ldr	r5, [r1, #32]
  506948:	e002      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  50694a:	6a4d      	ldr	r5, [r1, #36]	@ 0x24
  50694c:	6025      	str	r5, [r4, #0]
  50694e:	6a8d      	ldr	r5, [r1, #40]	@ 0x28
  506950:	6065      	str	r5, [r4, #4]
  506952:	e013      	b.n	50697c <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  506954:	6acd      	ldr	r5, [r1, #44]	@ 0x2c
  506956:	6025      	str	r5, [r4, #0]
  506958:	6b0d      	ldr	r5, [r1, #48]	@ 0x30
  50695a:	e7f9      	b.n	506950 <bthci_cmd_GetLibraryCommandHandler+0x174>
  50695c:	2a09      	cmp	r2, #9
  50695e:	d00a      	beq.n	506976 <bthci_cmd_GetLibraryCommandHandler+0x19a>
  506960:	2a0a      	cmp	r2, #10
  506962:	d008      	beq.n	506976 <bthci_cmd_GetLibraryCommandHandler+0x19a>
  506964:	2a0b      	cmp	r2, #11
  506966:	d006      	beq.n	506976 <bthci_cmd_GetLibraryCommandHandler+0x19a>
  506968:	e008      	b.n	50697c <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  50696a:	2a07      	cmp	r2, #7
  50696c:	d003      	beq.n	506976 <bthci_cmd_GetLibraryCommandHandler+0x19a>
  50696e:	2a08      	cmp	r2, #8
  506970:	d001      	beq.n	506976 <bthci_cmd_GetLibraryCommandHandler+0x19a>
  506972:	2a09      	cmp	r2, #9
  506974:	d102      	bne.n	50697c <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  506976:	6026      	str	r6, [r4, #0]
  506978:	80e7      	strh	r7, [r4, #6]
  50697a:	80a5      	strh	r5, [r4, #4]
  50697c:	680d      	ldr	r5, [r1, #0]
  50697e:	b125      	cbz	r5, 50698a <bthci_cmd_GetLibraryCommandHandler+0x1ae>
  506980:	4621      	mov	r1, r4
  506982:	47a8      	blx	r5
  506984:	6020      	str	r0, [r4, #0]
  506986:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  50698a:	6820      	ldr	r0, [r4, #0]
  50698c:	e7fb      	b.n	506986 <bthci_cmd_GetLibraryCommandHandler+0x1aa>
  50698e:	0000      	.short	0x0000
  506990:	0000e273 	.word	0x0000e273
  506994:	00210284 	.word	0x00210284

00506998 <bthci_cmd_vs_HandlePEPSMetaCommand_patch>:
  506998:	2101      	movs	r1, #1
  50699a:	7151      	strb	r1, [r2, #5]
  50699c:	2105      	movs	r1, #5
  50699e:	7051      	strb	r1, [r2, #1]
  5069a0:	7b00      	ldrb	r0, [r0, #12]
  5069a2:	7190      	strb	r0, [r2, #6]
  5069a4:	4770      	bx	lr
	...

005069a8 <bthci_cmd_vs_WriteTxPowerTable_patch>:
  5069a8:	b510      	push	{r4, lr}
  5069aa:	f990 100d 	ldrsb.w	r1, [r0, #13]
  5069ae:	4614      	mov	r4, r2
  5069b0:	7b00      	ldrb	r0, [r0, #12]
  5069b2:	f000 f9d5 	bl	506d60 <lm_Write_TxPwrTable>
  5069b6:	71a0      	strb	r0, [r4, #6]
  5069b8:	2000      	movs	r0, #0
  5069ba:	7160      	strb	r0, [r4, #5]
  5069bc:	bd10      	pop	{r4, pc}

005069be <bthci_cmd_vs_FactoryCommitBdAddr_patch>:
  5069be:	e92d 41fc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, lr}
  5069c2:	4614      	mov	r4, r2
  5069c4:	2500      	movs	r5, #0
  5069c6:	4606      	mov	r6, r0
  5069c8:	f8ad 5004 	strh.w	r5, [sp, #4]
  5069cc:	f100 0209 	add.w	r2, r0, #9
  5069d0:	7ac0      	ldrb	r0, [r0, #11]
  5069d2:	460f      	mov	r7, r1
  5069d4:	2807      	cmp	r0, #7
  5069d6:	d001      	beq.n	5069dc <bthci_cmd_vs_FactoryCommitBdAddr_patch+0x1e>
  5069d8:	2817      	cmp	r0, #23
  5069da:	d110      	bne.n	5069fe <bthci_cmd_vs_FactoryCommitBdAddr_patch+0x40>
  5069dc:	7a50      	ldrb	r0, [r2, #9]
  5069de:	b970      	cbnz	r0, 5069fe <bthci_cmd_vs_FactoryCommitBdAddr_patch+0x40>
  5069e0:	a901      	add	r1, sp, #4
  5069e2:	9100      	str	r1, [sp, #0]
  5069e4:	f44f 7040 	mov.w	r0, #768	@ 0x300
  5069e8:	2306      	movs	r3, #6
  5069ea:	1cd2      	adds	r2, r2, #3
  5069ec:	2100      	movs	r1, #0
  5069ee:	f000 fa6b 	bl	506ec8 <config_FactoryCommit_patch>
  5069f2:	b138      	cbz	r0, 506a04 <bthci_cmd_vs_FactoryCommitBdAddr_patch+0x46>
  5069f4:	4622      	mov	r2, r4
  5069f6:	4639      	mov	r1, r7
  5069f8:	4630      	mov	r0, r6
  5069fa:	f798 f7e0 	bl	9f9be <Afa017a00>
  5069fe:	7165      	strb	r5, [r4, #5]
  506a00:	e8bd 81fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, pc}
  506a04:	2011      	movs	r0, #17
  506a06:	7160      	strb	r0, [r4, #5]
  506a08:	e7fa      	b.n	506a00 <bthci_cmd_vs_FactoryCommitBdAddr_patch+0x42>

00506a0a <bthci_cmd_vs_SetEncryptionKeySizePatch>:
  506a0a:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  506a0e:	4dcc      	ldr	r5, [pc, #816]	@ (506d40 <bthci_cmd_vs_SetSleepMode_Patch+0x28>)
  506a10:	f100 0709 	add.w	r7, r0, #9
  506a14:	2600      	movs	r6, #0
  506a16:	f8b5 0064 	ldrh.w	r0, [r5, #100]	@ 0x64
  506a1a:	f8b7 1003 	ldrh.w	r1, [r7, #3]
  506a1e:	4614      	mov	r4, r2
  506a20:	4288      	cmp	r0, r1
  506a22:	d102      	bne.n	506a2a <bthci_cmd_vs_SetEncryptionKeySizePatch+0x20>
  506a24:	7156      	strb	r6, [r2, #5]
  506a26:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  506a2a:	2000      	movs	r0, #0
  506a2c:	f76e f7fa 	bl	75a24 <Aee6e0a80>
  506a30:	b108      	cbz	r0, 506a36 <bthci_cmd_vs_SetEncryptionKeySizePatch+0x2c>
  506a32:	200c      	movs	r0, #12
  506a34:	e00d      	b.n	506a52 <bthci_cmd_vs_SetEncryptionKeySizePatch+0x48>
  506a36:	f8b7 0003 	ldrh.w	r0, [r7, #3]
  506a3a:	fab0 f180 	clz	r1, r0
  506a3e:	f1c1 0220 	rsb	r2, r1, #32
  506a42:	fa90 f1a0 	rbit	r1, r0
  506a46:	fab1 f181 	clz	r1, r1
  506a4a:	1c49      	adds	r1, r1, #1
  506a4c:	2907      	cmp	r1, #7
  506a4e:	d202      	bcs.n	506a56 <bthci_cmd_vs_SetEncryptionKeySizePatch+0x4c>
  506a50:	2012      	movs	r0, #18
  506a52:	7160      	strb	r0, [r4, #5]
  506a54:	e7e7      	b.n	506a26 <bthci_cmd_vs_SetEncryptionKeySizePatch+0x1c>
  506a56:	f8a5 0064 	strh.w	r0, [r5, #100]	@ 0x64
  506a5a:	f885 214b 	strb.w	r2, [r5, #331]	@ 0x14b
  506a5e:	f885 114a 	strb.w	r1, [r5, #330]	@ 0x14a
  506a62:	7166      	strb	r6, [r4, #5]
  506a64:	e7df      	b.n	506a26 <bthci_cmd_vs_SetEncryptionKeySizePatch+0x1c>

00506a66 <bthci_cmd_vs_SetTransmitPowerPatch>:
  506a66:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  506a6a:	f100 0509 	add.w	r5, r0, #9
  506a6e:	4617      	mov	r7, r2
  506a70:	8980      	ldrh	r0, [r0, #12]
  506a72:	2105      	movs	r1, #5
  506a74:	f76e f4e4 	bl	75440 <A185d4400>
  506a78:	4606      	mov	r6, r0
  506a7a:	f8b5 0003 	ldrh.w	r0, [r5, #3]
  506a7e:	f775 f61a 	bl	7c6b6 <rmulp_getBaseConnFromHciConnhandle>
  506a82:	4680      	mov	r8, r0
  506a84:	f995 4005 	ldrsb.w	r4, [r5, #5]
  506a88:	f7ac f0d3 	bl	b2c32 <Ab9e92300>
  506a8c:	4603      	mov	r3, r0
  506a8e:	48ad      	ldr	r0, [pc, #692]	@ (506d44 <bthci_cmd_vs_SetSleepMode_Patch+0x2c>)
  506a90:	2100      	movs	r1, #0
  506a92:	b98e      	cbnz	r6, 506ab8 <bthci_cmd_vs_SetTransmitPowerPatch+0x52>
  506a94:	f1b8 0f00 	cmp.w	r8, #0
  506a98:	d10e      	bne.n	506ab8 <bthci_cmd_vs_SetTransmitPowerPatch+0x52>
  506a9a:	f8b5 1003 	ldrh.w	r1, [r5, #3]
  506a9e:	29fd      	cmp	r1, #253	@ 0xfd
  506aa0:	d005      	beq.n	506aae <bthci_cmd_vs_SetTransmitPowerPatch+0x48>
  506aa2:	29fe      	cmp	r1, #254	@ 0xfe
  506aa4:	d005      	beq.n	506ab2 <bthci_cmd_vs_SetTransmitPowerPatch+0x4c>
  506aa6:	29ff      	cmp	r1, #255	@ 0xff
  506aa8:	d005      	beq.n	506ab6 <bthci_cmd_vs_SetTransmitPowerPatch+0x50>
  506aaa:	2002      	movs	r0, #2
  506aac:	e013      	b.n	506ad6 <bthci_cmd_vs_SetTransmitPowerPatch+0x70>
  506aae:	2103      	movs	r1, #3
  506ab0:	e002      	b.n	506ab8 <bthci_cmd_vs_SetTransmitPowerPatch+0x52>
  506ab2:	2101      	movs	r1, #1
  506ab4:	e000      	b.n	506ab8 <bthci_cmd_vs_SetTransmitPowerPatch+0x52>
  506ab6:	2102      	movs	r1, #2
  506ab8:	4aa1      	ldr	r2, [pc, #644]	@ (506d40 <bthci_cmd_vs_SetSleepMode_Patch+0x28>)
  506aba:	7cd2      	ldrb	r2, [r2, #19]
  506abc:	0712      	lsls	r2, r2, #28
  506abe:	d501      	bpl.n	506ac4 <bthci_cmd_vs_SetTransmitPowerPatch+0x5e>
  506ac0:	2011      	movs	r0, #17
  506ac2:	e008      	b.n	506ad6 <bthci_cmd_vs_SetTransmitPowerPatch+0x70>
  506ac4:	f990 2000 	ldrsb.w	r2, [r0]
  506ac8:	42a2      	cmp	r2, r4
  506aca:	db03      	blt.n	506ad4 <bthci_cmd_vs_SetTransmitPowerPatch+0x6e>
  506acc:	f990 200e 	ldrsb.w	r2, [r0, #14]
  506ad0:	42a2      	cmp	r2, r4
  506ad2:	dd02      	ble.n	506ada <bthci_cmd_vs_SetTransmitPowerPatch+0x74>
  506ad4:	2030      	movs	r0, #48	@ 0x30
  506ad6:	7178      	strb	r0, [r7, #5]
  506ad8:	e7a5      	b.n	506a26 <bthci_cmd_vs_SetEncryptionKeySizePatch+0x1c>
  506ada:	4d9b      	ldr	r5, [pc, #620]	@ (506d48 <bthci_cmd_vs_SetSleepMode_Patch+0x30>)
  506adc:	782a      	ldrb	r2, [r5, #0]
  506ade:	b142      	cbz	r2, 506af2 <bthci_cmd_vs_SetTransmitPowerPatch+0x8c>
  506ae0:	786a      	ldrb	r2, [r5, #1]
  506ae2:	78af      	ldrb	r7, [r5, #2]
  506ae4:	eb00 0242 	add.w	r2, r0, r2, lsl #1
  506ae8:	7017      	strb	r7, [r2, #0]
  506aea:	78ef      	ldrb	r7, [r5, #3]
  506aec:	7057      	strb	r7, [r2, #1]
  506aee:	2200      	movs	r2, #0
  506af0:	e004      	b.n	506afc <bthci_cmd_vs_SetTransmitPowerPatch+0x96>
  506af2:	2201      	movs	r2, #1
  506af4:	702a      	strb	r2, [r5, #0]
  506af6:	e7fa      	b.n	506aee <bthci_cmd_vs_SetTransmitPowerPatch+0x88>
  506af8:	1c52      	adds	r2, r2, #1
  506afa:	b2d2      	uxtb	r2, r2
  506afc:	eb00 0742 	add.w	r7, r0, r2, lsl #1
  506b00:	f997 7000 	ldrsb.w	r7, [r7]
  506b04:	42a7      	cmp	r7, r4
  506b06:	db01      	blt.n	506b0c <bthci_cmd_vs_SetTransmitPowerPatch+0xa6>
  506b08:	429a      	cmp	r2, r3
  506b0a:	d3f5      	bcc.n	506af8 <bthci_cmd_vs_SetTransmitPowerPatch+0x92>
  506b0c:	b10a      	cbz	r2, 506b12 <bthci_cmd_vs_SetTransmitPowerPatch+0xac>
  506b0e:	1e52      	subs	r2, r2, #1
  506b10:	b2d2      	uxtb	r2, r2
  506b12:	eb00 0042 	add.w	r0, r0, r2, lsl #1
  506b16:	706a      	strb	r2, [r5, #1]
  506b18:	f990 3000 	ldrsb.w	r3, [r0]
  506b1c:	70ab      	strb	r3, [r5, #2]
  506b1e:	f890 c001 	ldrb.w	ip, [r0, #1]
  506b22:	f885 c003 	strb.w	ip, [r5, #3]
  506b26:	2903      	cmp	r1, #3
  506b28:	d014      	beq.n	506b54 <bthci_cmd_vs_SetTransmitPowerPatch+0xee>
  506b2a:	78c5      	ldrb	r5, [r0, #3]
  506b2c:	1ae7      	subs	r7, r4, r3
  506b2e:	eba5 050c 	sub.w	r5, r5, ip
  506b32:	437d      	muls	r5, r7
  506b34:	f990 7002 	ldrsb.w	r7, [r0, #2]
  506b38:	7004      	strb	r4, [r0, #0]
  506b3a:	1afb      	subs	r3, r7, r3
  506b3c:	fb95 f3f3 	sdiv	r3, r5, r3
  506b40:	4463      	add	r3, ip
  506b42:	7043      	strb	r3, [r0, #1]
  506b44:	b18e      	cbz	r6, 506b6a <bthci_cmd_vs_SetTransmitPowerPatch+0x104>
  506b46:	f886 20a0 	strb.w	r2, [r6, #160]	@ 0xa0
  506b4a:	6830      	ldr	r0, [r6, #0]
  506b4c:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  506b50:	f7ac b048 	b.w	b2be4 <Adcd1d200>
  506b54:	4c7d      	ldr	r4, [pc, #500]	@ (506d4c <bthci_cmd_vs_SetSleepMode_Patch+0x34>)
  506b56:	4618      	mov	r0, r3
  506b58:	76a3      	strb	r3, [r4, #26]
  506b5a:	f7ac f246 	bl	b2fea <lm_GetPowerRegValue>
  506b5e:	497c      	ldr	r1, [pc, #496]	@ (506d50 <bthci_cmd_vs_SetSleepMode_Patch+0x38>)
  506b60:	6809      	ldr	r1, [r1, #0]
  506b62:	f360 210f 	bfi	r1, r0, #8, #8
  506b66:	8261      	strh	r1, [r4, #18]
  506b68:	e75d      	b.n	506a26 <bthci_cmd_vs_SetEncryptionKeySizePatch+0x1c>
  506b6a:	4640      	mov	r0, r8
  506b6c:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  506b70:	f776 b038 	b.w	7cbe4 <A2e7e0c00>

00506b74 <SetHclkValue>:
  506b74:	b510      	push	{r4, lr}
  506b76:	0001      	movs	r1, r0
  506b78:	f04f 0000 	mov.w	r0, #0
  506b7c:	d007      	beq.n	506b8e <SetHclkValue+0x1a>
  506b7e:	2901      	cmp	r1, #1
  506b80:	d104      	bne.n	506b8c <SetHclkValue+0x18>
  506b82:	2109      	movs	r1, #9
  506b84:	2002      	movs	r0, #2
  506b86:	f779 f0bf 	bl	7fd08 <clock_Request>
  506b8a:	b2c0      	uxtb	r0, r0
  506b8c:	bd10      	pop	{r4, pc}
  506b8e:	2108      	movs	r1, #8
  506b90:	e7f8      	b.n	506b84 <SetHclkValue+0x10>

00506b92 <SetPauseClockValue>:
  506b92:	b510      	push	{r4, lr}
  506b94:	2400      	movs	r4, #0
  506b96:	1e80      	subs	r0, r0, #2
  506b98:	2808      	cmp	r0, #8
  506b9a:	d221      	bcs.n	506be0 <SetPauseClockValue+0x4e>
  506b9c:	e8df f000 	tbb	[pc, r0]
  506ba0:	0d0b0604 	.word	0x0d0b0604
  506ba4:	1513110f 	.word	0x1513110f
  506ba8:	2002      	movs	r0, #2
  506baa:	e000      	b.n	506bae <SetPauseClockValue+0x1c>
  506bac:	2003      	movs	r0, #3
  506bae:	f778 f7d0 	bl	7fb52 <Af2ef9a00>
  506bb2:	b2c4      	uxtb	r4, r0
  506bb4:	e014      	b.n	506be0 <SetPauseClockValue+0x4e>
  506bb6:	2004      	movs	r0, #4
  506bb8:	e7f9      	b.n	506bae <SetPauseClockValue+0x1c>
  506bba:	2005      	movs	r0, #5
  506bbc:	e7f7      	b.n	506bae <SetPauseClockValue+0x1c>
  506bbe:	2006      	movs	r0, #6
  506bc0:	e7f5      	b.n	506bae <SetPauseClockValue+0x1c>
  506bc2:	2007      	movs	r0, #7
  506bc4:	e7f3      	b.n	506bae <SetPauseClockValue+0x1c>
  506bc6:	2008      	movs	r0, #8
  506bc8:	e7f1      	b.n	506bae <SetPauseClockValue+0x1c>
  506bca:	2009      	movs	r0, #9
  506bcc:	f778 f7db 	bl	7fb86 <A59867000>
  506bd0:	f44f 1148 	mov.w	r1, #3276800	@ 0x320000
  506bd4:	f44f 40e0 	mov.w	r0, #28672	@ 0x7000
  506bd8:	6008      	str	r0, [r1, #0]
  506bda:	2009      	movs	r0, #9
  506bdc:	f778 f7d3 	bl	7fb86 <A59867000>
  506be0:	4620      	mov	r0, r4
  506be2:	bd10      	pop	{r4, pc}

00506be4 <ResetPauseClockBypassMask>:
  506be4:	b510      	push	{r4, lr}
  506be6:	f44f 1448 	mov.w	r4, #3276800	@ 0x320000
  506bea:	6820      	ldr	r0, [r4, #0]
  506bec:	2002      	movs	r0, #2
  506bee:	f7ff ffd0 	bl	506b92 <SetPauseClockValue>
  506bf2:	2800      	cmp	r0, #0
  506bf4:	d00e      	beq.n	506c14 <ResetPauseClockBypassMask+0x30>
  506bf6:	6820      	ldr	r0, [r4, #0]
  506bf8:	f645 71ff 	movw	r1, #24575	@ 0x5fff
  506bfc:	4008      	ands	r0, r1
  506bfe:	6020      	str	r0, [r4, #0]
  506c00:	6820      	ldr	r0, [r4, #0]
  506c02:	f440 6000 	orr.w	r0, r0, #2048	@ 0x800
  506c06:	6020      	str	r0, [r4, #0]
  506c08:	2000      	movs	r0, #0
  506c0a:	f7ff ffb3 	bl	506b74 <SetHclkValue>
  506c0e:	2800      	cmp	r0, #0
  506c10:	d000      	beq.n	506c14 <ResetPauseClockBypassMask+0x30>
  506c12:	2001      	movs	r0, #1
  506c14:	bd10      	pop	{r4, pc}

00506c16 <bthci_cmd_vs_SetCoreClockValue>:
  506c16:	b570      	push	{r4, r5, r6, lr}
  506c18:	f100 0409 	add.w	r4, r0, #9
  506c1c:	7b40      	ldrb	r0, [r0, #13]
  506c1e:	2600      	movs	r6, #0
  506c20:	4615      	mov	r5, r2
  506c22:	2809      	cmp	r0, #9
  506c24:	d00b      	beq.n	506c3e <bthci_cmd_vs_SetCoreClockValue+0x28>
  506c26:	f7ff ffdd 	bl	506be4 <ResetPauseClockBypassMask>
  506c2a:	b1a0      	cbz	r0, 506c56 <bthci_cmd_vs_SetCoreClockValue+0x40>
  506c2c:	7920      	ldrb	r0, [r4, #4]
  506c2e:	f7ff ffb0 	bl	506b92 <SetPauseClockValue>
  506c32:	b180      	cbz	r0, 506c56 <bthci_cmd_vs_SetCoreClockValue+0x40>
  506c34:	78e0      	ldrb	r0, [r4, #3]
  506c36:	f7ff ff9d 	bl	506b74 <SetHclkValue>
  506c3a:	b950      	cbnz	r0, 506c52 <bthci_cmd_vs_SetCoreClockValue+0x3c>
  506c3c:	e00b      	b.n	506c56 <bthci_cmd_vs_SetCoreClockValue+0x40>
  506c3e:	2001      	movs	r0, #1
  506c40:	f7ff ff98 	bl	506b74 <SetHclkValue>
  506c44:	2800      	cmp	r0, #0
  506c46:	d005      	beq.n	506c54 <bthci_cmd_vs_SetCoreClockValue+0x3e>
  506c48:	7920      	ldrb	r0, [r4, #4]
  506c4a:	f7ff ffa2 	bl	506b92 <SetPauseClockValue>
  506c4e:	2800      	cmp	r0, #0
  506c50:	d000      	beq.n	506c54 <bthci_cmd_vs_SetCoreClockValue+0x3e>
  506c52:	716e      	strb	r6, [r5, #5]
  506c54:	bd70      	pop	{r4, r5, r6, pc}
  506c56:	2012      	movs	r0, #18
  506c58:	7168      	strb	r0, [r5, #5]
  506c5a:	bd70      	pop	{r4, r5, r6, pc}

00506c5c <bthci_cmd_vs_GetCoreClockValue>:
  506c5c:	b570      	push	{r4, r5, r6, lr}
  506c5e:	f44f 1648 	mov.w	r6, #3276800	@ 0x320000
  506c62:	4614      	mov	r4, r2
  506c64:	6830      	ldr	r0, [r6, #0]
  506c66:	6831      	ldr	r1, [r6, #0]
  506c68:	f3c0 3003 	ubfx	r0, r0, #12, #4
  506c6c:	f3c1 1503 	ubfx	r5, r1, #4, #4
  506c70:	b108      	cbz	r0, 506c76 <bthci_cmd_vs_GetCoreClockValue+0x1a>
  506c72:	200b      	movs	r0, #11
  506c74:	e001      	b.n	506c7a <bthci_cmd_vs_GetCoreClockValue+0x1e>
  506c76:	f779 f0d0 	bl	7fe1a <A1ca23000>
  506c7a:	71a0      	strb	r0, [r4, #6]
  506c7c:	6830      	ldr	r0, [r6, #0]
  506c7e:	f5b0 4fe0 	cmp.w	r0, #28672	@ 0x7000
  506c82:	d007      	beq.n	506c94 <bthci_cmd_vs_GetCoreClockValue+0x38>
  506c84:	2d07      	cmp	r5, #7
  506c86:	d215      	bcs.n	506cb4 <bthci_cmd_vs_GetCoreClockValue+0x58>
  506c88:	e8df f005 	tbb	[pc, r5]
  506c8c:	0c0e1012 	.word	0x0c0e1012
  506c90:	0006080a 	.word	0x0006080a
  506c94:	2009      	movs	r0, #9
  506c96:	e00c      	b.n	506cb2 <bthci_cmd_vs_GetCoreClockValue+0x56>
  506c98:	2002      	movs	r0, #2
  506c9a:	e00a      	b.n	506cb2 <bthci_cmd_vs_GetCoreClockValue+0x56>
  506c9c:	2003      	movs	r0, #3
  506c9e:	e008      	b.n	506cb2 <bthci_cmd_vs_GetCoreClockValue+0x56>
  506ca0:	2004      	movs	r0, #4
  506ca2:	e006      	b.n	506cb2 <bthci_cmd_vs_GetCoreClockValue+0x56>
  506ca4:	2005      	movs	r0, #5
  506ca6:	e004      	b.n	506cb2 <bthci_cmd_vs_GetCoreClockValue+0x56>
  506ca8:	2006      	movs	r0, #6
  506caa:	e002      	b.n	506cb2 <bthci_cmd_vs_GetCoreClockValue+0x56>
  506cac:	2007      	movs	r0, #7
  506cae:	e000      	b.n	506cb2 <bthci_cmd_vs_GetCoreClockValue+0x56>
  506cb0:	2008      	movs	r0, #8
  506cb2:	71e0      	strb	r0, [r4, #7]
  506cb4:	2000      	movs	r0, #0
  506cb6:	7160      	strb	r0, [r4, #5]
  506cb8:	bd70      	pop	{r4, r5, r6, pc}

00506cba <getConnPtr>:
  506cba:	b570      	push	{r4, r5, r6, lr}
  506cbc:	2000      	movs	r0, #0
  506cbe:	4604      	mov	r4, r0
  506cc0:	4d24      	ldr	r5, [pc, #144]	@ (506d54 <bthci_cmd_vs_SetSleepMode_Patch+0x3c>)
  506cc2:	e012      	b.n	506cea <getConnPtr+0x30>
  506cc4:	1c60      	adds	r0, r4, #1
  506cc6:	f76e f09a 	bl	74dfe <Abbd40000>
  506cca:	b160      	cbz	r0, 506ce6 <getConnPtr+0x2c>
  506ccc:	69c1      	ldr	r1, [r0, #28]
  506cce:	02ca      	lsls	r2, r1, #11
  506cd0:	d509      	bpl.n	506ce6 <getConnPtr+0x2c>
  506cd2:	f3c1 01c4 	ubfx	r1, r1, #3, #5
  506cd6:	2902      	cmp	r1, #2
  506cd8:	d305      	bcc.n	506ce6 <getConnPtr+0x2c>
  506cda:	290c      	cmp	r1, #12
  506cdc:	d003      	beq.n	506ce6 <getConnPtr+0x2c>
  506cde:	f890 10f5 	ldrb.w	r1, [r0, #245]	@ 0xf5
  506ce2:	2901      	cmp	r1, #1
  506ce4:	d104      	bne.n	506cf0 <getConnPtr+0x36>
  506ce6:	1c64      	adds	r4, r4, #1
  506ce8:	b2e4      	uxtb	r4, r4
  506cea:	7829      	ldrb	r1, [r5, #0]
  506cec:	428c      	cmp	r4, r1
  506cee:	d3e9      	bcc.n	506cc4 <getConnPtr+0xa>
  506cf0:	bd70      	pop	{r4, r5, r6, pc}

00506cf2 <bthci_cmd_vs_InitiateSamNegotiations>:
  506cf2:	b570      	push	{r4, r5, r6, lr}
  506cf4:	4615      	mov	r5, r2
  506cf6:	f100 0409 	add.w	r4, r0, #9
  506cfa:	f7ff ffde 	bl	506cba <getConnPtr>
  506cfe:	4606      	mov	r6, r0
  506d00:	6800      	ldr	r0, [r0, #0]
  506d02:	f791 f56a 	bl	987da <Adce78e80>
  506d06:	78e0      	ldrb	r0, [r4, #3]
  506d08:	f7fd fce3 	bl	5046d2 <lm_sam_insertSamNegotiationQueue>
  506d0c:	4630      	mov	r0, r6
  506d0e:	f7fd fc56 	bl	5045be <lm_sam_InitiateSamNegotiations_Process>
  506d12:	2000      	movs	r0, #0
  506d14:	7168      	strb	r0, [r5, #5]
  506d16:	bd70      	pop	{r4, r5, r6, pc}

00506d18 <bthci_cmd_vs_SetSleepMode_Patch>:
  506d18:	b4f0      	push	{r4, r5, r6, r7}
  506d1a:	4c0f      	ldr	r4, [pc, #60]	@ (506d58 <bthci_cmd_vs_SetSleepMode_Patch+0x40>)
  506d1c:	7b06      	ldrb	r6, [r0, #12]
  506d1e:	4d0f      	ldr	r5, [pc, #60]	@ (506d5c <bthci_cmd_vs_SetSleepMode_Patch+0x44>)
  506d20:	6823      	ldr	r3, [r4, #0]
  506d22:	b13e      	cbz	r6, 506d34 <bthci_cmd_vs_SetSleepMode_Patch+0x1c>
  506d24:	f023 0308 	bic.w	r3, r3, #8
  506d28:	6023      	str	r3, [r4, #0]
  506d2a:	2301      	movs	r3, #1
  506d2c:	702b      	strb	r3, [r5, #0]
  506d2e:	bcf0      	pop	{r4, r5, r6, r7}
  506d30:	f799 b0ca 	b.w	9fec8 <A54075800>
  506d34:	f043 0308 	orr.w	r3, r3, #8
  506d38:	6023      	str	r3, [r4, #0]
  506d3a:	2300      	movs	r3, #0
  506d3c:	e7f6      	b.n	506d2c <bthci_cmd_vs_SetSleepMode_Patch+0x14>
  506d3e:	0000      	.short	0x0000
  506d40:	00201040 	.word	0x00201040
  506d44:	00200b6c 	.word	0x00200b6c
  506d48:	00210320 	.word	0x00210320
  506d4c:	002014e0 	.word	0x002014e0
  506d50:	00318304 	.word	0x00318304
  506d54:	00200f10 	.word	0x00200f10
  506d58:	00201bc4 	.word	0x00201bc4
  506d5c:	00201be0 	.word	0x00201be0

00506d60 <lm_Write_TxPwrTable>:
  506d60:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  506d64:	f44f 03c8 	mov.w	r3, #6553600	@ 0x640000
  506d68:	2200      	movs	r2, #0
  506d6a:	6d9b      	ldr	r3, [r3, #88]	@ 0x58
  506d6c:	4616      	mov	r6, r2
  506d6e:	f3c3 17c0 	ubfx	r7, r3, #7, #1
  506d72:	b130      	cbz	r0, 506d82 <lm_Write_TxPwrTable+0x22>
  506d74:	b10f      	cbz	r7, 506d7a <lm_Write_TxPwrTable+0x1a>
  506d76:	4c50      	ldr	r4, [pc, #320]	@ (506eb8 <lm_Write_TxPwrTable+0x158>)
  506d78:	e001      	b.n	506d7e <lm_Write_TxPwrTable+0x1e>
  506d7a:	4c4f      	ldr	r4, [pc, #316]	@ (506eb8 <lm_Write_TxPwrTable+0x158>)
  506d7c:	3c34      	subs	r4, #52	@ 0x34
  506d7e:	2306      	movs	r3, #6
  506d80:	e008      	b.n	506d94 <lm_Write_TxPwrTable+0x34>
  506d82:	b11f      	cbz	r7, 506d8c <lm_Write_TxPwrTable+0x2c>
  506d84:	4c4c      	ldr	r4, [pc, #304]	@ (506eb8 <lm_Write_TxPwrTable+0x158>)
  506d86:	2205      	movs	r2, #5
  506d88:	3c28      	subs	r4, #40	@ 0x28
  506d8a:	e002      	b.n	506d92 <lm_Write_TxPwrTable+0x32>
  506d8c:	4c4a      	ldr	r4, [pc, #296]	@ (506eb8 <lm_Write_TxPwrTable+0x158>)
  506d8e:	2204      	movs	r2, #4
  506d90:	3c5c      	subs	r4, #92	@ 0x5c
  506d92:	2314      	movs	r3, #20
  506d94:	f994 c000 	ldrsb.w	ip, [r4]
  506d98:	2500      	movs	r5, #0
  506d9a:	458c      	cmp	ip, r1
  506d9c:	dd34      	ble.n	506e08 <lm_Write_TxPwrTable+0xa8>
  506d9e:	b938      	cbnz	r0, 506db0 <lm_Write_TxPwrTable+0x50>
  506da0:	eb04 0c42 	add.w	ip, r4, r2, lsl #1
  506da4:	f99c c000 	ldrsb.w	ip, [ip]
  506da8:	458c      	cmp	ip, r1
  506daa:	db01      	blt.n	506db0 <lm_Write_TxPwrTable+0x50>
  506dac:	4615      	mov	r5, r2
  506dae:	e02b      	b.n	506e08 <lm_Write_TxPwrTable+0xa8>
  506db0:	eb04 0243 	add.w	r2, r4, r3, lsl #1
  506db4:	f912 2c02 	ldrsb.w	r2, [r2, #-2]
  506db8:	428a      	cmp	r2, r1
  506dba:	db02      	blt.n	506dc2 <lm_Write_TxPwrTable+0x62>
  506dbc:	1e5b      	subs	r3, r3, #1
  506dbe:	b2dd      	uxtb	r5, r3
  506dc0:	e022      	b.n	506e08 <lm_Write_TxPwrTable+0xa8>
  506dc2:	2201      	movs	r2, #1
  506dc4:	e011      	b.n	506dea <lm_Write_TxPwrTable+0x8a>
  506dc6:	eb04 0842 	add.w	r8, r4, r2, lsl #1
  506dca:	f998 c000 	ldrsb.w	ip, [r8]
  506dce:	458c      	cmp	ip, r1
  506dd0:	d101      	bne.n	506dd6 <lm_Write_TxPwrTable+0x76>
  506dd2:	4615      	mov	r5, r2
  506dd4:	e00b      	b.n	506dee <lm_Write_TxPwrTable+0x8e>
  506dd6:	dd06      	ble.n	506de6 <lm_Write_TxPwrTable+0x86>
  506dd8:	f998 c002 	ldrsb.w	ip, [r8, #2]
  506ddc:	458c      	cmp	ip, r1
  506dde:	da02      	bge.n	506de6 <lm_Write_TxPwrTable+0x86>
  506de0:	4615      	mov	r5, r2
  506de2:	2601      	movs	r6, #1
  506de4:	e004      	b.n	506df0 <lm_Write_TxPwrTable+0x90>
  506de6:	1c52      	adds	r2, r2, #1
  506de8:	b2d2      	uxtb	r2, r2
  506dea:	429a      	cmp	r2, r3
  506dec:	d3eb      	bcc.n	506dc6 <lm_Write_TxPwrTable+0x66>
  506dee:	b15e      	cbz	r6, 506e08 <lm_Write_TxPwrTable+0xa8>
  506df0:	eb04 0145 	add.w	r1, r4, r5, lsl #1
  506df4:	f991 2000 	ldrsb.w	r2, [r1]
  506df8:	f991 1002 	ldrsb.w	r1, [r1, #2]
  506dfc:	4411      	add	r1, r2
  506dfe:	eb01 71d1 	add.w	r1, r1, r1, lsr #31
  506e02:	1049      	asrs	r1, r1, #1
  506e04:	b249      	sxtb	r1, r1
  506e06:	e003      	b.n	506e10 <lm_Write_TxPwrTable+0xb0>
  506e08:	eb04 0145 	add.w	r1, r4, r5, lsl #1
  506e0c:	f991 1000 	ldrsb.w	r1, [r1]
  506e10:	2800      	cmp	r0, #0
  506e12:	4688      	mov	r8, r1
  506e14:	eb04 0045 	add.w	r0, r4, r5, lsl #1
  506e18:	d003      	beq.n	506e22 <lm_Write_TxPwrTable+0xc2>
  506e1a:	4928      	ldr	r1, [pc, #160]	@ (506ebc <lm_Write_TxPwrTable+0x15c>)
  506e1c:	7840      	ldrb	r0, [r0, #1]
  506e1e:	6008      	str	r0, [r1, #0]
  506e20:	e047      	b.n	506eb2 <lm_Write_TxPwrTable+0x152>
  506e22:	4927      	ldr	r1, [pc, #156]	@ (506ec0 <lm_Write_TxPwrTable+0x160>)
  506e24:	f990 0000 	ldrsb.w	r0, [r0]
  506e28:	f8df 9098 	ldr.w	r9, [pc, #152]	@ 506ec4 <lm_Write_TxPwrTable+0x164>
  506e2c:	7989      	ldrb	r1, [r1, #6]
  506e2e:	4288      	cmp	r0, r1
  506e30:	dd01      	ble.n	506e36 <lm_Write_TxPwrTable+0xd6>
  506e32:	2101      	movs	r1, #1
  506e34:	e000      	b.n	506e38 <lm_Write_TxPwrTable+0xd8>
  506e36:	2100      	movs	r1, #0
  506e38:	f889 1001 	strb.w	r1, [r9, #1]
  506e3c:	f73a f326 	bl	4148c <Ae9048e00>
  506e40:	464a      	mov	r2, r9
  506e42:	f889 0000 	strb.w	r0, [r9]
  506e46:	b10f      	cbz	r7, 506e4c <lm_Write_TxPwrTable+0xec>
  506e48:	2004      	movs	r0, #4
  506e4a:	e000      	b.n	506e4e <lm_Write_TxPwrTable+0xee>
  506e4c:	2008      	movs	r0, #8
  506e4e:	70d0      	strb	r0, [r2, #3]
  506e50:	f8df c064 	ldr.w	ip, [pc, #100]	@ 506eb8 <lm_Write_TxPwrTable+0x158>
  506e54:	7090      	strb	r0, [r2, #2]
  506e56:	2000      	movs	r0, #0
  506e58:	f10c 0c0c 	add.w	ip, ip, #12
  506e5c:	e026      	b.n	506eac <lm_Write_TxPwrTable+0x14c>
  506e5e:	eb05 0140 	add.w	r1, r5, r0, lsl #1
  506e62:	b1a6      	cbz	r6, 506e8e <lm_Write_TxPwrTable+0x12e>
  506e64:	eb04 0141 	add.w	r1, r4, r1, lsl #1
  506e68:	f991 3000 	ldrsb.w	r3, [r1]
  506e6c:	f991 7002 	ldrsb.w	r7, [r1, #2]
  506e70:	443b      	add	r3, r7
  506e72:	eb03 73d3 	add.w	r3, r3, r3, lsr #31
  506e76:	eb02 0740 	add.w	r7, r2, r0, lsl #1
  506e7a:	105b      	asrs	r3, r3, #1
  506e7c:	753b      	strb	r3, [r7, #20]
  506e7e:	713b      	strb	r3, [r7, #4]
  506e80:	7578      	strb	r0, [r7, #21]
  506e82:	7178      	strb	r0, [r7, #5]
  506e84:	784b      	ldrb	r3, [r1, #1]
  506e86:	78c9      	ldrb	r1, [r1, #3]
  506e88:	4419      	add	r1, r3
  506e8a:	0849      	lsrs	r1, r1, #1
  506e8c:	e009      	b.n	506ea2 <lm_Write_TxPwrTable+0x142>
  506e8e:	eb04 0341 	add.w	r3, r4, r1, lsl #1
  506e92:	eb02 0740 	add.w	r7, r2, r0, lsl #1
  506e96:	7819      	ldrb	r1, [r3, #0]
  506e98:	7539      	strb	r1, [r7, #20]
  506e9a:	7139      	strb	r1, [r7, #4]
  506e9c:	7578      	strb	r0, [r7, #21]
  506e9e:	7178      	strb	r0, [r7, #5]
  506ea0:	7859      	ldrb	r1, [r3, #1]
  506ea2:	f85c 3020 	ldr.w	r3, [ip, r0, lsl #2]
  506ea6:	6019      	str	r1, [r3, #0]
  506ea8:	1c40      	adds	r0, r0, #1
  506eaa:	b2c0      	uxtb	r0, r0
  506eac:	7891      	ldrb	r1, [r2, #2]
  506eae:	4281      	cmp	r1, r0
  506eb0:	d8d5      	bhi.n	506e5e <lm_Write_TxPwrTable+0xfe>
  506eb2:	4640      	mov	r0, r8
  506eb4:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  506eb8:	00210380 	.word	0x00210380
  506ebc:	0060019c 	.word	0x0060019c
  506ec0:	00201bd7 	.word	0x00201bd7
  506ec4:	00200b68 	.word	0x00200b68

00506ec8 <config_FactoryCommit_patch>:
  506ec8:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  506ecc:	2510      	movs	r5, #16
  506ece:	b085      	sub	sp, #20
  506ed0:	2400      	movs	r4, #0
  506ed2:	4606      	mov	r6, r0
  506ed4:	4691      	mov	r9, r2
  506ed6:	469b      	mov	fp, r3
  506ed8:	46a0      	mov	r8, r4
  506eda:	f10d 0a0c 	add.w	sl, sp, #12
  506ede:	ab01      	add	r3, sp, #4
  506ee0:	aa02      	add	r2, sp, #8
  506ee2:	2100      	movs	r1, #0
  506ee4:	4628      	mov	r0, r5
  506ee6:	f8cd a000 	str.w	sl, [sp]
  506eea:	f741 f128 	bl	4813e <Af22de800>
  506eee:	4607      	mov	r7, r0
  506ef0:	9802      	ldr	r0, [sp, #8]
  506ef2:	b910      	cbnz	r0, 506efa <config_FactoryCommit_patch+0x32>
  506ef4:	9901      	ldr	r1, [sp, #4]
  506ef6:	29fe      	cmp	r1, #254	@ 0xfe
  506ef8:	d069      	beq.n	506fce <config_FactoryCommit_patch+0x106>
  506efa:	9901      	ldr	r1, [sp, #4]
  506efc:	f741 f099 	bl	48032 <A3eff6400>
  506f00:	b1b0      	cbz	r0, 506f30 <config_FactoryCommit_patch+0x68>
  506f02:	9901      	ldr	r1, [sp, #4]
  506f04:	b2f0      	uxtb	r0, r6
  506f06:	4288      	cmp	r0, r1
  506f08:	d167      	bne.n	506fda <config_FactoryCommit_patch+0x112>
  506f0a:	9802      	ldr	r0, [sp, #8]
  506f0c:	ebb0 2f16 	cmp.w	r0, r6, lsr #8
  506f10:	d163      	bne.n	506fda <config_FactoryCommit_patch+0x112>
  506f12:	9903      	ldr	r1, [sp, #12]
  506f14:	f04f 0801 	mov.w	r8, #1
  506f18:	4559      	cmp	r1, fp
  506f1a:	d913      	bls.n	506f44 <config_FactoryCommit_patch+0x7c>
  506f1c:	4931      	ldr	r1, [pc, #196]	@ (506fe4 <config_FactoryCommit_patch+0x11c>)
  506f1e:	2018      	movs	r0, #24
  506f20:	f778 f1b2 	bl	7f288 <Aa319b800>
  506f24:	f44f 3100 	mov.w	r1, #131072	@ 0x20000
  506f28:	2012      	movs	r0, #18
  506f2a:	f6fa f4da 	bl	18e2 <A2b27b400>
  506f2e:	e031      	b.n	506f94 <config_FactoryCommit_patch+0xcc>
  506f30:	492d      	ldr	r1, [pc, #180]	@ (506fe8 <config_FactoryCommit_patch+0x120>)
  506f32:	2018      	movs	r0, #24
  506f34:	f778 f1a8 	bl	7f288 <Aa319b800>
  506f38:	f44f 3180 	mov.w	r1, #65536	@ 0x10000
  506f3c:	2012      	movs	r0, #18
  506f3e:	f6fa f4d0 	bl	18e2 <A2b27b400>
  506f42:	e7cc      	b.n	506ede <config_FactoryCommit_patch+0x16>
  506f44:	2304      	movs	r3, #4
  506f46:	aa04      	add	r2, sp, #16
  506f48:	2100      	movs	r1, #0
  506f4a:	4828      	ldr	r0, [pc, #160]	@ (506fec <config_FactoryCommit_patch+0x124>)
  506f4c:	f740 f6c0 	bl	47cd0 <Aba666b00>
  506f50:	2000      	movs	r0, #0
  506f52:	aa04      	add	r2, sp, #16
  506f54:	00c3      	lsls	r3, r0, #3
  506f56:	5c11      	ldrb	r1, [r2, r0]
  506f58:	4099      	lsls	r1, r3
  506f5a:	4321      	orrs	r1, r4
  506f5c:	1c40      	adds	r0, r0, #1
  506f5e:	460c      	mov	r4, r1
  506f60:	2804      	cmp	r0, #4
  506f62:	d3f7      	bcc.n	506f54 <config_FactoryCommit_patch+0x8c>
  506f64:	f004 0003 	and.w	r0, r4, #3
  506f68:	f1c0 0004 	rsb	r0, r0, #4
  506f6c:	4408      	add	r0, r1
  506f6e:	3010      	adds	r0, #16
  506f70:	4682      	mov	sl, r0
  506f72:	2100      	movs	r1, #0
  506f74:	f704 f297 	bl	b4a6 <A4bfe3400>
  506f78:	0004      	movs	r4, r0
  506f7a:	d00b      	beq.n	506f94 <config_FactoryCommit_patch+0xcc>
  506f7c:	4602      	mov	r2, r0
  506f7e:	f44f 06a0 	mov.w	r6, #5242880	@ 0x500000
  506f82:	4653      	mov	r3, sl
  506f84:	2100      	movs	r1, #0
  506f86:	4630      	mov	r0, r6
  506f88:	f740 f6a2 	bl	47cd0 <Aba666b00>
  506f8c:	19e8      	adds	r0, r5, r7
  506f8e:	4601      	mov	r1, r0
  506f90:	1d82      	adds	r2, r0, #6
  506f92:	e00b      	b.n	506fac <config_FactoryCommit_patch+0xe4>
  506f94:	2000      	movs	r0, #0
  506f96:	b005      	add	sp, #20
  506f98:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
  506f9c:	5c63      	ldrb	r3, [r4, r1]
  506f9e:	2bff      	cmp	r3, #255	@ 0xff
  506fa0:	d117      	bne.n	506fd2 <config_FactoryCommit_patch+0x10a>
  506fa2:	1a0d      	subs	r5, r1, r0
  506fa4:	f819 3005 	ldrb.w	r3, [r9, r5]
  506fa8:	5463      	strb	r3, [r4, r1]
  506faa:	1c49      	adds	r1, r1, #1
  506fac:	428a      	cmp	r2, r1
  506fae:	d8f5      	bhi.n	506f9c <config_FactoryCommit_patch+0xd4>
  506fb0:	f44f 7100 	mov.w	r1, #512	@ 0x200
  506fb4:	4630      	mov	r0, r6
  506fb6:	f741 f3a0 	bl	486fa <A10dbb400>
  506fba:	b150      	cbz	r0, 506fd2 <config_FactoryCommit_patch+0x10a>
  506fbc:	4653      	mov	r3, sl
  506fbe:	4622      	mov	r2, r4
  506fc0:	2100      	movs	r1, #0
  506fc2:	4630      	mov	r0, r6
  506fc4:	f740 f79b 	bl	47efe <A4d4d5800>
  506fc8:	4620      	mov	r0, r4
  506fca:	f703 f79b 	bl	af04 <Ae29e8bd0>
  506fce:	4640      	mov	r0, r8
  506fd0:	e7e1      	b.n	506f96 <config_FactoryCommit_patch+0xce>
  506fd2:	4620      	mov	r0, r4
  506fd4:	f703 f796 	bl	af04 <Ae29e8bd0>
  506fd8:	e7dc      	b.n	506f94 <config_FactoryCommit_patch+0xcc>
  506fda:	9903      	ldr	r1, [sp, #12]
  506fdc:	19e8      	adds	r0, r5, r7
  506fde:	1845      	adds	r5, r0, r1
  506fe0:	e77d      	b.n	506ede <config_FactoryCommit_patch+0x16>
  506fe2:	0000      	.short	0x0000
  506fe4:	81000504 	.word	0x81000504
  506fe8:	81000404 	.word	0x81000404
  506fec:	0050000c 	.word	0x0050000c

00506ff0 <bcs_isrRxDoneInt_patch>:
  506ff0:	b570      	push	{r4, r5, r6, lr}
  506ff2:	4e55      	ldr	r6, [pc, #340]	@ (507148 <bcs_isr_fn_replace_init+0x12>)
  506ff4:	2400      	movs	r4, #0
  506ff6:	7830      	ldrb	r0, [r6, #0]
  506ff8:	b110      	cbz	r0, 507000 <bcs_isrRxDoneInt_patch+0x10>
  506ffa:	f778 f387 	bl	7f70c <clock_SystemTimeMicroseconds32_nolock>
  506ffe:	4604      	mov	r4, r0
  507000:	4852      	ldr	r0, [pc, #328]	@ (50714c <bcs_isr_fn_replace_init+0x16>)
  507002:	7800      	ldrb	r0, [r0, #0]
  507004:	b938      	cbnz	r0, 507016 <bcs_isrRxDoneInt_patch+0x26>
  507006:	4852      	ldr	r0, [pc, #328]	@ (507150 <bcs_isr_fn_replace_init+0x1a>)
  507008:	4952      	ldr	r1, [pc, #328]	@ (507154 <bcs_isr_fn_replace_init+0x1e>)
  50700a:	6800      	ldr	r0, [r0, #0]
  50700c:	6008      	str	r0, [r1, #0]
  50700e:	4852      	ldr	r0, [pc, #328]	@ (507158 <bcs_isr_fn_replace_init+0x22>)
  507010:	4952      	ldr	r1, [pc, #328]	@ (50715c <bcs_isr_fn_replace_init+0x26>)
  507012:	6800      	ldr	r0, [r0, #0]
  507014:	6008      	str	r0, [r1, #0]
  507016:	f7ba f5ab 	bl	c1b70 <A826a9a00>
  50701a:	4d51      	ldr	r5, [pc, #324]	@ (507160 <bcs_isr_fn_replace_init+0x2a>)
  50701c:	b140      	cbz	r0, 507030 <bcs_isrRxDoneInt_patch+0x40>
  50701e:	6828      	ldr	r0, [r5, #0]
  507020:	b130      	cbz	r0, 507030 <bcs_isrRxDoneInt_patch+0x40>
  507022:	7bc0      	ldrb	r0, [r0, #15]
  507024:	b110      	cbz	r0, 50702c <bcs_isrRxDoneInt_patch+0x3c>
  507026:	f774 f667 	bl	7bcf8 <A92787600>
  50702a:	b108      	cbz	r0, 507030 <bcs_isrRxDoneInt_patch+0x40>
  50702c:	6868      	ldr	r0, [r5, #4]
  50702e:	b120      	cbz	r0, 50703a <bcs_isrRxDoneInt_patch+0x4a>
  507030:	f895 0039 	ldrb.w	r0, [r5, #57]	@ 0x39
  507034:	2803      	cmp	r0, #3
  507036:	d013      	beq.n	507060 <bcs_isrRxDoneInt_patch+0x70>
  507038:	e015      	b.n	507066 <bcs_isrRxDoneInt_patch+0x76>
  50703a:	6828      	ldr	r0, [r5, #0]
  50703c:	6801      	ldr	r1, [r0, #0]
  50703e:	6989      	ldr	r1, [r1, #24]
  507040:	b101      	cbz	r1, 507044 <bcs_isrRxDoneInt_patch+0x54>
  507042:	4788      	blx	r1
  507044:	6828      	ldr	r0, [r5, #0]
  507046:	f783 f778 	bl	8af3a <A1a302c60>
  50704a:	6828      	ldr	r0, [r5, #0]
  50704c:	f773 f125 	bl	7a29a <Ae15a3c00>
  507050:	b158      	cbz	r0, 50706a <bcs_isrRxDoneInt_patch+0x7a>
  507052:	6828      	ldr	r0, [r5, #0]
  507054:	f7ba f5cb 	bl	c1bee <A4f698600>
  507058:	f7ba f5dc 	bl	c1c14 <A93652400>
  50705c:	b938      	cbnz	r0, 50706e <bcs_isrRxDoneInt_patch+0x7e>
  50705e:	e004      	b.n	50706a <bcs_isrRxDoneInt_patch+0x7a>
  507060:	f774 f77e 	bl	7bf60 <A66a03600>
  507064:	b168      	cbz	r0, 507082 <bcs_isrRxDoneInt_patch+0x92>
  507066:	f770 f60b 	bl	77c80 <Acee92000>
  50706a:	f770 f4bd 	bl	779e8 <A68d12c00>
  50706e:	7830      	ldrb	r0, [r6, #0]
  507070:	b128      	cbz	r0, 50707e <bcs_isrRxDoneInt_patch+0x8e>
  507072:	f778 f34b 	bl	7f70c <clock_SystemTimeMicroseconds32_nolock>
  507076:	1b01      	subs	r1, r0, r4
  507078:	2001      	movs	r0, #1
  50707a:	f744 f118 	bl	4b2ae <A75395c00>
  50707e:	2001      	movs	r0, #1
  507080:	bd70      	pop	{r4, r5, r6, pc}
  507082:	f770 f7fe 	bl	78082 <A95376700>
  507086:	f770 f5fb 	bl	77c80 <Acee92000>
  50708a:	2001      	movs	r0, #1
  50708c:	f770 f690 	bl	77db0 <A50d2fc00>
  507090:	e7eb      	b.n	50706a <bcs_isrRxDoneInt_patch+0x7a>

00507092 <bcs_isrTxDoneInt_patch>:
  507092:	b570      	push	{r4, r5, r6, lr}
  507094:	4e2c      	ldr	r6, [pc, #176]	@ (507148 <bcs_isr_fn_replace_init+0x12>)
  507096:	2400      	movs	r4, #0
  507098:	7830      	ldrb	r0, [r6, #0]
  50709a:	b110      	cbz	r0, 5070a2 <bcs_isrTxDoneInt_patch+0x10>
  50709c:	f778 f336 	bl	7f70c <clock_SystemTimeMicroseconds32_nolock>
  5070a0:	4604      	mov	r4, r0
  5070a2:	482a      	ldr	r0, [pc, #168]	@ (50714c <bcs_isr_fn_replace_init+0x16>)
  5070a4:	7800      	ldrb	r0, [r0, #0]
  5070a6:	b938      	cbnz	r0, 5070b8 <bcs_isrTxDoneInt_patch+0x26>
  5070a8:	482e      	ldr	r0, [pc, #184]	@ (507164 <bcs_isr_fn_replace_init+0x2e>)
  5070aa:	492a      	ldr	r1, [pc, #168]	@ (507154 <bcs_isr_fn_replace_init+0x1e>)
  5070ac:	6800      	ldr	r0, [r0, #0]
  5070ae:	6008      	str	r0, [r1, #0]
  5070b0:	482d      	ldr	r0, [pc, #180]	@ (507168 <bcs_isr_fn_replace_init+0x32>)
  5070b2:	492a      	ldr	r1, [pc, #168]	@ (50715c <bcs_isr_fn_replace_init+0x26>)
  5070b4:	6800      	ldr	r0, [r0, #0]
  5070b6:	6008      	str	r0, [r1, #0]
  5070b8:	f7ba f55a 	bl	c1b70 <A826a9a00>
  5070bc:	4d28      	ldr	r5, [pc, #160]	@ (507160 <bcs_isr_fn_replace_init+0x2a>)
  5070be:	b148      	cbz	r0, 5070d4 <bcs_isrTxDoneInt_patch+0x42>
  5070c0:	6828      	ldr	r0, [r5, #0]
  5070c2:	b138      	cbz	r0, 5070d4 <bcs_isrTxDoneInt_patch+0x42>
  5070c4:	7bc0      	ldrb	r0, [r0, #15]
  5070c6:	2801      	cmp	r0, #1
  5070c8:	d002      	beq.n	5070d0 <bcs_isrTxDoneInt_patch+0x3e>
  5070ca:	f774 f615 	bl	7bcf8 <A92787600>
  5070ce:	b108      	cbz	r0, 5070d4 <bcs_isrTxDoneInt_patch+0x42>
  5070d0:	6868      	ldr	r0, [r5, #4]
  5070d2:	b120      	cbz	r0, 5070de <bcs_isrTxDoneInt_patch+0x4c>
  5070d4:	f895 0039 	ldrb.w	r0, [r5, #57]	@ 0x39
  5070d8:	2803      	cmp	r0, #3
  5070da:	d013      	beq.n	507104 <bcs_isrTxDoneInt_patch+0x72>
  5070dc:	e015      	b.n	50710a <bcs_isrTxDoneInt_patch+0x78>
  5070de:	6828      	ldr	r0, [r5, #0]
  5070e0:	6801      	ldr	r1, [r0, #0]
  5070e2:	69c9      	ldr	r1, [r1, #28]
  5070e4:	b101      	cbz	r1, 5070e8 <bcs_isrTxDoneInt_patch+0x56>
  5070e6:	4788      	blx	r1
  5070e8:	6828      	ldr	r0, [r5, #0]
  5070ea:	f783 f758 	bl	8af9e <A2b420800>
  5070ee:	6828      	ldr	r0, [r5, #0]
  5070f0:	f773 f0d3 	bl	7a29a <Ae15a3c00>
  5070f4:	b158      	cbz	r0, 50710e <bcs_isrTxDoneInt_patch+0x7c>
  5070f6:	6828      	ldr	r0, [r5, #0]
  5070f8:	f7ba f579 	bl	c1bee <A4f698600>
  5070fc:	f7ba f58a 	bl	c1c14 <A93652400>
  507100:	b938      	cbnz	r0, 507112 <bcs_isrTxDoneInt_patch+0x80>
  507102:	e004      	b.n	50710e <bcs_isrTxDoneInt_patch+0x7c>
  507104:	f774 f72c 	bl	7bf60 <A66a03600>
  507108:	b168      	cbz	r0, 507126 <bcs_isrTxDoneInt_patch+0x94>
  50710a:	f770 f57f 	bl	77c0c <A1db1e000>
  50710e:	f770 f46b 	bl	779e8 <A68d12c00>
  507112:	7830      	ldrb	r0, [r6, #0]
  507114:	b128      	cbz	r0, 507122 <bcs_isrTxDoneInt_patch+0x90>
  507116:	f778 f2f9 	bl	7f70c <clock_SystemTimeMicroseconds32_nolock>
  50711a:	1b01      	subs	r1, r0, r4
  50711c:	2002      	movs	r0, #2
  50711e:	f744 f0c6 	bl	4b2ae <A75395c00>
  507122:	2001      	movs	r0, #1
  507124:	bd70      	pop	{r4, r5, r6, pc}
  507126:	f770 f7ac 	bl	78082 <A95376700>
  50712a:	f770 f56f 	bl	77c0c <A1db1e000>
  50712e:	2001      	movs	r0, #1
  507130:	f770 f63e 	bl	77db0 <A50d2fc00>
  507134:	e7eb      	b.n	50710e <bcs_isrTxDoneInt_patch+0x7c>

00507136 <bcs_isr_fn_replace_init>:
  507136:	f2af 1147 	subw	r1, pc, #327	@ 0x147
  50713a:	480c      	ldr	r0, [pc, #48]	@ (50716c <bcs_isr_fn_replace_init+0x36>)
  50713c:	6001      	str	r1, [r0, #0]
  50713e:	f2af 01ad 	subw	r1, pc, #173	@ 0xad
  507142:	6081      	str	r1, [r0, #8]
  507144:	4770      	bx	lr
  507146:	0000      	.short	0x0000
  507148:	00201e6d 	.word	0x00201e6d
  50714c:	00207478 	.word	0x00207478
  507150:	0020f7b8 	.word	0x0020f7b8
  507154:	00410150 	.word	0x00410150
  507158:	0020f7c0 	.word	0x0020f7c0
  50715c:	004104e0 	.word	0x004104e0
  507160:	00200e10 	.word	0x00200e10
  507164:	0020f7b4 	.word	0x0020f7b4
  507168:	0020f7bc 	.word	0x0020f7bc
  50716c:	0020805c 	.word	0x0020805c

00507170 <_rfm_postSleep_patch>:
  507170:	b510      	push	{r4, lr}
  507172:	4604      	mov	r4, r0
  507174:	2804      	cmp	r0, #4
  507176:	d311      	bcc.n	50719c <_rfm_postSleep_patch+0x2c>
  507178:	f76f f4ed 	bl	76b56 <bcs_pmuWaitForBtClock>
  50717c:	f509 ff12 	bl	210fa4 <rfm_ProgramPllRamValues>
  507180:	2c05      	cmp	r4, #5
  507182:	d001      	beq.n	507188 <_rfm_postSleep_patch+0x18>
  507184:	f719 f561 	bl	20c4a <A857af000>
  507188:	f719 f533 	bl	20bf2 <A9c280200>
  50718c:	f719 f5b1 	bl	20cf2 <A23a5c400>
  507190:	f71e f67e 	bl	25e90 <A73f83400>
  507194:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  507198:	f76f b2d3 	b.w	76742 <bcs_pmuReleaseBtClock>
  50719c:	bd10      	pop	{r4, pc}
	...

005071a0 <tca_patch_init>:
  5071a0:	4904      	ldr	r1, [pc, #16]	@ (5071b4 <tca_patch_init+0x14>)
  5071a2:	4803      	ldr	r0, [pc, #12]	@ (5071b0 <tca_patch_init+0x10>)
  5071a4:	6048      	str	r0, [r1, #4]
  5071a6:	4905      	ldr	r1, [pc, #20]	@ (5071bc <tca_patch_init+0x1c>)
  5071a8:	4803      	ldr	r0, [pc, #12]	@ (5071b8 <tca_patch_init+0x18>)
  5071aa:	6008      	str	r0, [r1, #0]
  5071ac:	4770      	bx	lr
  5071ae:	0000      	.short	0x0000
  5071b0:	002110b1 	.word	0x002110b1
  5071b4:	00205de8 	.word	0x00205de8
  5071b8:	002111a4 	.word	0x002111a4
  5071bc:	00205694 	.word	0x00205694

005071c0 <LMPMsgPatchFilter>:
  5071c0:	b510      	push	{r4, lr}
  5071c2:	4604      	mov	r4, r0
  5071c4:	480d      	ldr	r0, [pc, #52]	@ (5071fc <LMPMsgPatchFilter+0x3c>)
  5071c6:	6840      	ldr	r0, [r0, #4]
  5071c8:	7b02      	ldrb	r2, [r0, #12]
  5071ca:	2000      	movs	r0, #0
  5071cc:	0851      	lsrs	r1, r2, #1
  5071ce:	297f      	cmp	r1, #127	@ 0x7f
  5071d0:	d013      	beq.n	5071fa <LMPMsgPatchFilter+0x3a>
  5071d2:	2911      	cmp	r1, #17
  5071d4:	d111      	bne.n	5071fa <LMPMsgPatchFilter+0x3a>
  5071d6:	f894 0057 	ldrb.w	r0, [r4, #87]	@ 0x57
  5071da:	0741      	lsls	r1, r0, #29
  5071dc:	d405      	bmi.n	5071ea <LMPMsgPatchFilter+0x2a>
  5071de:	0700      	lsls	r0, r0, #28
  5071e0:	d403      	bmi.n	5071ea <LMPMsgPatchFilter+0x2a>
  5071e2:	4620      	mov	r0, r4
  5071e4:	f7a8 f798 	bl	b0118 <A800b4000>
  5071e8:	e006      	b.n	5071f8 <LMPMsgPatchFilter+0x38>
  5071ea:	f3c2 0200 	ubfx	r2, r2, #0, #1
  5071ee:	2324      	movs	r3, #36	@ 0x24
  5071f0:	2111      	movs	r1, #17
  5071f2:	4620      	mov	r0, r4
  5071f4:	f76b f633 	bl	72e5e <A74b62e00>
  5071f8:	2001      	movs	r0, #1
  5071fa:	bd10      	pop	{r4, pc}
  5071fc:	0020c8e4 	.word	0x0020c8e4

00507200 <app_hci_trace_cback>:
  507200:	b410      	push	{r4}
  507202:	4c04      	ldr	r4, [pc, #16]	@ (507214 <app_hci_trace_cback+0x14>)
  507204:	4613      	mov	r3, r2
  507206:	46a4      	mov	ip, r4
  507208:	460a      	mov	r2, r1
  50720a:	bc10      	pop	{r4}
  50720c:	4601      	mov	r1, r0
  50720e:	2000      	movs	r0, #0
  507210:	4760      	bx	ip
  507212:	bf00      	nop
  507214:	0003a2fb 	.word	0x0003a2fb

00507218 <print_array>:
  507218:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  50721c:	4d0c      	ldr	r5, [pc, #48]	@ (507250 <print_array+0x38>)
  50721e:	4607      	mov	r7, r0
  507220:	460e      	mov	r6, r1
  507222:	2400      	movs	r4, #0
  507224:	f014 010f 	ands.w	r1, r4, #15
  507228:	d102      	bne.n	507230 <print_array+0x18>
  50722a:	4a0a      	ldr	r2, [pc, #40]	@ (507254 <print_array+0x3c>)
  50722c:	4608      	mov	r0, r1
  50722e:	47a8      	blx	r5
  507230:	2100      	movs	r1, #0
  507232:	5d3b      	ldrb	r3, [r7, r4]
  507234:	4a08      	ldr	r2, [pc, #32]	@ (507258 <print_array+0x40>)
  507236:	4608      	mov	r0, r1
  507238:	3401      	adds	r4, #1
  50723a:	47a8      	blx	r5
  50723c:	42b4      	cmp	r4, r6
  50723e:	d1f1      	bne.n	507224 <print_array+0xc>
  507240:	2100      	movs	r1, #0
  507242:	462b      	mov	r3, r5
  507244:	4a03      	ldr	r2, [pc, #12]	@ (507254 <print_array+0x3c>)
  507246:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  50724a:	4608      	mov	r0, r1
  50724c:	4718      	bx	r3
  50724e:	bf00      	nop
  507250:	000d3259 	.word	0x000d3259
  507254:	00509269 	.word	0x00509269
  507258:	00508ec9 	.word	0x00508ec9

0050725c <app_gatt_callback>:
  50725c:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
  507260:	460c      	mov	r4, r1
  507262:	b085      	sub	sp, #20
  507264:	4601      	mov	r1, r0
  507266:	b128      	cbz	r0, 507274 <app_gatt_callback+0x18>
  507268:	2804      	cmp	r0, #4
  50726a:	d024      	beq.n	5072b6 <app_gatt_callback+0x5a>
  50726c:	2000      	movs	r0, #0
  50726e:	b005      	add	sp, #20
  507270:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
  507274:	68a5      	ldr	r5, [r4, #8]
  507276:	f8d4 8000 	ldr.w	r8, [r4]
  50727a:	f8b4 9006 	ldrh.w	r9, [r4, #6]
  50727e:	4f4f      	ldr	r7, [pc, #316]	@ (5073bc <app_gatt_callback+0x160>)
  507280:	4e4f      	ldr	r6, [pc, #316]	@ (5073c0 <app_gatt_callback+0x164>)
  507282:	b13d      	cbz	r5, 507294 <app_gatt_callback+0x38>
  507284:	4643      	mov	r3, r8
  507286:	4a4f      	ldr	r2, [pc, #316]	@ (5073c4 <app_gatt_callback+0x168>)
  507288:	f8cd 9000 	str.w	r9, [sp]
  50728c:	47b8      	blx	r7
  50728e:	88e3      	ldrh	r3, [r4, #6]
  507290:	8033      	strh	r3, [r6, #0]
  507292:	e7eb      	b.n	50726c <app_gatt_callback+0x10>
  507294:	89a0      	ldrh	r0, [r4, #12]
  507296:	4b4c      	ldr	r3, [pc, #304]	@ (5073c8 <app_gatt_callback+0x16c>)
  507298:	4798      	blx	r3
  50729a:	4643      	mov	r3, r8
  50729c:	e9cd 9000 	strd	r9, r0, [sp]
  5072a0:	4629      	mov	r1, r5
  5072a2:	4a4a      	ldr	r2, [pc, #296]	@ (5073cc <app_gatt_callback+0x170>)
  5072a4:	4628      	mov	r0, r5
  5072a6:	47b8      	blx	r7
  5072a8:	4b49      	ldr	r3, [pc, #292]	@ (5073d0 <app_gatt_callback+0x174>)
  5072aa:	8035      	strh	r5, [r6, #0]
  5072ac:	462a      	mov	r2, r5
  5072ae:	4629      	mov	r1, r5
  5072b0:	2003      	movs	r0, #3
  5072b2:	4798      	blx	r3
  5072b4:	e7da      	b.n	50726c <app_gatt_callback+0x10>
  5072b6:	78a0      	ldrb	r0, [r4, #2]
  5072b8:	2801      	cmp	r0, #1
  5072ba:	d00b      	beq.n	5072d4 <app_gatt_callback+0x78>
  5072bc:	2802      	cmp	r0, #2
  5072be:	d1d5      	bne.n	50726c <app_gatt_callback+0x10>
  5072c0:	4b44      	ldr	r3, [pc, #272]	@ (5073d4 <app_gatt_callback+0x178>)
  5072c2:	88a5      	ldrh	r5, [r4, #4]
  5072c4:	4a44      	ldr	r2, [pc, #272]	@ (5073d8 <app_gatt_callback+0x17c>)
  5072c6:	881e      	ldrh	r6, [r3, #0]
  5072c8:	270c      	movs	r7, #12
  5072ca:	2300      	movs	r3, #0
  5072cc:	42b3      	cmp	r3, r6
  5072ce:	db31      	blt.n	507334 <app_gatt_callback+0xd8>
  5072d0:	2001      	movs	r0, #1
  5072d2:	e7cc      	b.n	50726e <app_gatt_callback+0x12>
  5072d4:	4b3f      	ldr	r3, [pc, #252]	@ (5073d4 <app_gatt_callback+0x178>)
  5072d6:	88a5      	ldrh	r5, [r4, #4]
  5072d8:	4a3f      	ldr	r2, [pc, #252]	@ (5073d8 <app_gatt_callback+0x17c>)
  5072da:	881f      	ldrh	r7, [r3, #0]
  5072dc:	f04f 0c0c 	mov.w	ip, #12
  5072e0:	2300      	movs	r3, #0
  5072e2:	42bb      	cmp	r3, r7
  5072e4:	dac3      	bge.n	50726e <app_gatt_callback+0x12>
  5072e6:	fb0c f603 	mul.w	r6, ip, r3
  5072ea:	18b1      	adds	r1, r6, r2
  5072ec:	5b96      	ldrh	r6, [r2, r6]
  5072ee:	42ae      	cmp	r6, r5
  5072f0:	d11e      	bne.n	507330 <app_gatt_callback+0xd4>
  5072f2:	88e3      	ldrh	r3, [r4, #6]
  5072f4:	888a      	ldrh	r2, [r1, #4]
  5072f6:	4293      	cmp	r3, r2
  5072f8:	d25c      	bcs.n	5073b4 <app_gatt_callback+0x158>
  5072fa:	e9d4 4003 	ldrd	r4, r0, [r4, #12]
  5072fe:	8826      	ldrh	r6, [r4, #0]
  507300:	6889      	ldr	r1, [r1, #8]
  507302:	1ad2      	subs	r2, r2, r3
  507304:	42b2      	cmp	r2, r6
  507306:	bfa8      	it	ge
  507308:	4632      	movge	r2, r6
  50730a:	4419      	add	r1, r3
  50730c:	8022      	strh	r2, [r4, #0]
  50730e:	4b33      	ldr	r3, [pc, #204]	@ (5073dc <app_gatt_callback+0x180>)
  507310:	4798      	blx	r3
  507312:	2d09      	cmp	r5, #9
  507314:	d1aa      	bne.n	50726c <app_gatt_callback+0x10>
  507316:	4b32      	ldr	r3, [pc, #200]	@ (5073e0 <app_gatt_callback+0x184>)
  507318:	4932      	ldr	r1, [pc, #200]	@ (5073e4 <app_gatt_callback+0x188>)
  50731a:	781a      	ldrb	r2, [r3, #0]
  50731c:	4b32      	ldr	r3, [pc, #200]	@ (5073e8 <app_gatt_callback+0x18c>)
  50731e:	2a00      	cmp	r2, #0
  507320:	bf08      	it	eq
  507322:	460b      	moveq	r3, r1
  507324:	4a31      	ldr	r2, [pc, #196]	@ (5073ec <app_gatt_callback+0x190>)
  507326:	4c25      	ldr	r4, [pc, #148]	@ (5073bc <app_gatt_callback+0x160>)
  507328:	2100      	movs	r1, #0
  50732a:	4608      	mov	r0, r1
  50732c:	47a0      	blx	r4
  50732e:	e79d      	b.n	50726c <app_gatt_callback+0x10>
  507330:	3301      	adds	r3, #1
  507332:	e7d6      	b.n	5072e2 <app_gatt_callback+0x86>
  507334:	fb07 f103 	mul.w	r1, r7, r3
  507338:	1888      	adds	r0, r1, r2
  50733a:	5a51      	ldrh	r1, [r2, r1]
  50733c:	42a9      	cmp	r1, r5
  50733e:	d137      	bne.n	5073b0 <app_gatt_callback+0x154>
  507340:	89e2      	ldrh	r2, [r4, #14]
  507342:	8843      	ldrh	r3, [r0, #2]
  507344:	4293      	cmp	r3, r2
  507346:	d337      	bcc.n	5073b8 <app_gatt_callback+0x15c>
  507348:	6924      	ldr	r4, [r4, #16]
  50734a:	4b24      	ldr	r3, [pc, #144]	@ (5073dc <app_gatt_callback+0x180>)
  50734c:	8082      	strh	r2, [r0, #4]
  50734e:	4621      	mov	r1, r4
  507350:	6880      	ldr	r0, [r0, #8]
  507352:	4798      	blx	r3
  507354:	2d09      	cmp	r5, #9
  507356:	d01b      	beq.n	507390 <app_gatt_callback+0x134>
  507358:	2d0c      	cmp	r5, #12
  50735a:	d187      	bne.n	50726c <app_gatt_callback+0x10>
  50735c:	7862      	ldrb	r2, [r4, #1]
  50735e:	7823      	ldrb	r3, [r4, #0]
  507360:	4d16      	ldr	r5, [pc, #88]	@ (5073bc <app_gatt_callback+0x160>)
  507362:	9200      	str	r2, [sp, #0]
  507364:	2100      	movs	r1, #0
  507366:	4a22      	ldr	r2, [pc, #136]	@ (5073f0 <app_gatt_callback+0x194>)
  507368:	4608      	mov	r0, r1
  50736a:	47a8      	blx	r5
  50736c:	4a14      	ldr	r2, [pc, #80]	@ (5073c0 <app_gatt_callback+0x164>)
  50736e:	7823      	ldrb	r3, [r4, #0]
  507370:	7093      	strb	r3, [r2, #2]
  507372:	7863      	ldrb	r3, [r4, #1]
  507374:	70d3      	strb	r3, [r2, #3]
  507376:	4c1f      	ldr	r4, [pc, #124]	@ (5073f4 <app_gatt_callback+0x198>)
  507378:	f10d 030e 	add.w	r3, sp, #14
  50737c:	3202      	adds	r2, #2
  50737e:	218a      	movs	r1, #138	@ 0x8a
  507380:	f44f 7000 	mov.w	r0, #512	@ 0x200
  507384:	47a0      	blx	r4
  507386:	2100      	movs	r1, #0
  507388:	4a1b      	ldr	r2, [pc, #108]	@ (5073f8 <app_gatt_callback+0x19c>)
  50738a:	4608      	mov	r0, r1
  50738c:	47a8      	blx	r5
  50738e:	e76d      	b.n	50726c <app_gatt_callback+0x10>
  507390:	4c13      	ldr	r4, [pc, #76]	@ (5073e0 <app_gatt_callback+0x184>)
  507392:	4b1a      	ldr	r3, [pc, #104]	@ (5073fc <app_gatt_callback+0x1a0>)
  507394:	7821      	ldrb	r1, [r4, #0]
  507396:	fab1 f181 	clz	r1, r1
  50739a:	0949      	lsrs	r1, r1, #5
  50739c:	201c      	movs	r0, #28
  50739e:	4798      	blx	r3
  5073a0:	7822      	ldrb	r2, [r4, #0]
  5073a2:	4b11      	ldr	r3, [pc, #68]	@ (5073e8 <app_gatt_callback+0x18c>)
  5073a4:	490f      	ldr	r1, [pc, #60]	@ (5073e4 <app_gatt_callback+0x188>)
  5073a6:	2a00      	cmp	r2, #0
  5073a8:	bf08      	it	eq
  5073aa:	460b      	moveq	r3, r1
  5073ac:	4a14      	ldr	r2, [pc, #80]	@ (507400 <app_gatt_callback+0x1a4>)
  5073ae:	e7ba      	b.n	507326 <app_gatt_callback+0xca>
  5073b0:	3301      	adds	r3, #1
  5073b2:	e78b      	b.n	5072cc <app_gatt_callback+0x70>
  5073b4:	2007      	movs	r0, #7
  5073b6:	e75a      	b.n	50726e <app_gatt_callback+0x12>
  5073b8:	200d      	movs	r0, #13
  5073ba:	e758      	b.n	50726e <app_gatt_callback+0x12>
  5073bc:	000d3259 	.word	0x000d3259
  5073c0:	002111d6 	.word	0x002111d6
  5073c4:	00508ecf 	.word	0x00508ecf
  5073c8:	00507a85 	.word	0x00507a85
  5073cc:	00508efb 	.word	0x00508efb
  5073d0:	0008a13d 	.word	0x0008a13d
  5073d4:	005087a2 	.word	0x005087a2
  5073d8:	00210060 	.word	0x00210060
  5073dc:	00006d31 	.word	0x00006d31
  5073e0:	002111d3 	.word	0x002111d3
  5073e4:	005098d1 	.word	0x005098d1
  5073e8:	00509543 	.word	0x00509543
  5073ec:	00508f3b 	.word	0x00508f3b
  5073f0:	00508f59 	.word	0x00508f59
  5073f4:	0008a597 	.word	0x0008a597
  5073f8:	00508f7b 	.word	0x00508f7b
  5073fc:	000833a3 	.word	0x000833a3
  507400:	00508f47 	.word	0x00508f47

00507404 <button_cback>:
  507404:	b570      	push	{r4, r5, r6, lr}
  507406:	4c0e      	ldr	r4, [pc, #56]	@ (507440 <button_cback+0x3c>)
  507408:	4d0e      	ldr	r5, [pc, #56]	@ (507444 <button_cback+0x40>)
  50740a:	7823      	ldrb	r3, [r4, #0]
  50740c:	3301      	adds	r3, #1
  50740e:	b2db      	uxtb	r3, r3
  507410:	7023      	strb	r3, [r4, #0]
  507412:	882a      	ldrh	r2, [r5, #0]
  507414:	b17a      	cbz	r2, 507436 <button_cback+0x32>
  507416:	4a0c      	ldr	r2, [pc, #48]	@ (507448 <button_cback+0x44>)
  507418:	7812      	ldrb	r2, [r2, #0]
  50741a:	07d2      	lsls	r2, r2, #31
  50741c:	d50b      	bpl.n	507436 <button_cback+0x32>
  50741e:	2100      	movs	r1, #0
  507420:	4a0a      	ldr	r2, [pc, #40]	@ (50744c <button_cback+0x48>)
  507422:	4e0b      	ldr	r6, [pc, #44]	@ (507450 <button_cback+0x4c>)
  507424:	4608      	mov	r0, r1
  507426:	47b0      	blx	r6
  507428:	4a0a      	ldr	r2, [pc, #40]	@ (507454 <button_cback+0x50>)
  50742a:	8828      	ldrh	r0, [r5, #0]
  50742c:	8812      	ldrh	r2, [r2, #0]
  50742e:	4623      	mov	r3, r4
  507430:	210b      	movs	r1, #11
  507432:	4c09      	ldr	r4, [pc, #36]	@ (507458 <button_cback+0x54>)
  507434:	47a0      	blx	r4
  507436:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  50743a:	4b08      	ldr	r3, [pc, #32]	@ (50745c <button_cback+0x58>)
  50743c:	2000      	movs	r0, #0
  50743e:	4718      	bx	r3
  507440:	002111d2 	.word	0x002111d2
  507444:	002111d6 	.word	0x002111d6
  507448:	002111d0 	.word	0x002111d0
  50744c:	00508f98 	.word	0x00508f98
  507450:	000d3259 	.word	0x000d3259
  507454:	0050879a 	.word	0x0050879a
  507458:	000d2993 	.word	0x000d2993
  50745c:	00083375 	.word	0x00083375

00507460 <rx_cback>:
  507460:	b573      	push	{r0, r1, r4, r5, r6, lr}
  507462:	4b2c      	ldr	r3, [pc, #176]	@ (507514 <rx_cback+0xb4>)
  507464:	4d2c      	ldr	r5, [pc, #176]	@ (507518 <rx_cback+0xb8>)
  507466:	f10d 0005 	add.w	r0, sp, #5
  50746a:	4798      	blx	r3
  50746c:	4b2b      	ldr	r3, [pc, #172]	@ (50751c <rx_cback+0xbc>)
  50746e:	4798      	blx	r3
  507470:	f89d 3005 	ldrb.w	r3, [sp, #5]
  507474:	2b6e      	cmp	r3, #110	@ 0x6e
  507476:	d043      	beq.n	507500 <rx_cback+0xa0>
  507478:	2b79      	cmp	r3, #121	@ 0x79
  50747a:	d038      	beq.n	5074ee <rx_cback+0x8e>
  50747c:	2b65      	cmp	r3, #101	@ 0x65
  50747e:	d147      	bne.n	507510 <rx_cback+0xb0>
  507480:	4e27      	ldr	r6, [pc, #156]	@ (507520 <rx_cback+0xc0>)
  507482:	8834      	ldrh	r4, [r6, #0]
  507484:	2c00      	cmp	r4, #0
  507486:	d12d      	bne.n	5074e4 <rx_cback+0x84>
  507488:	4b26      	ldr	r3, [pc, #152]	@ (507524 <rx_cback+0xc4>)
  50748a:	f886 408c 	strb.w	r4, [r6, #140]	@ 0x8c
  50748e:	1d30      	adds	r0, r6, #4
  507490:	4798      	blx	r3
  507492:	4a25      	ldr	r2, [pc, #148]	@ (507528 <rx_cback+0xc8>)
  507494:	4621      	mov	r1, r4
  507496:	1d33      	adds	r3, r6, #4
  507498:	4620      	mov	r0, r4
  50749a:	47a8      	blx	r5
  50749c:	4b23      	ldr	r3, [pc, #140]	@ (50752c <rx_cback+0xcc>)
  50749e:	1d30      	adds	r0, r6, #4
  5074a0:	4798      	blx	r3
  5074a2:	4a23      	ldr	r2, [pc, #140]	@ (507530 <rx_cback+0xd0>)
  5074a4:	4621      	mov	r1, r4
  5074a6:	4620      	mov	r0, r4
  5074a8:	47a8      	blx	r5
  5074aa:	228a      	movs	r2, #138	@ 0x8a
  5074ac:	4b21      	ldr	r3, [pc, #132]	@ (507534 <rx_cback+0xd4>)
  5074ae:	4621      	mov	r1, r4
  5074b0:	1cb0      	adds	r0, r6, #2
  5074b2:	4798      	blx	r3
  5074b4:	4b20      	ldr	r3, [pc, #128]	@ (507538 <rx_cback+0xd8>)
  5074b6:	f10d 0106 	add.w	r1, sp, #6
  5074ba:	f44f 7000 	mov.w	r0, #512	@ 0x200
  5074be:	4798      	blx	r3
  5074c0:	4b1e      	ldr	r3, [pc, #120]	@ (50753c <rx_cback+0xdc>)
  5074c2:	4798      	blx	r3
  5074c4:	4602      	mov	r2, r0
  5074c6:	b928      	cbnz	r0, 5074d4 <rx_cback+0x74>
  5074c8:	4601      	mov	r1, r0
  5074ca:	4b1d      	ldr	r3, [pc, #116]	@ (507540 <rx_cback+0xe0>)
  5074cc:	2003      	movs	r0, #3
  5074ce:	4798      	blx	r3
  5074d0:	b002      	add	sp, #8
  5074d2:	bd70      	pop	{r4, r5, r6, pc}
  5074d4:	4b1b      	ldr	r3, [pc, #108]	@ (507544 <rx_cback+0xe4>)
  5074d6:	f64f 4218 	movw	r2, #64536	@ 0xfc18
  5074da:	f64f 610b 	movw	r1, #65035	@ 0xfe0b
  5074de:	4620      	mov	r0, r4
  5074e0:	4798      	blx	r3
  5074e2:	e7f5      	b.n	5074d0 <rx_cback+0x70>
  5074e4:	4a18      	ldr	r2, [pc, #96]	@ (507548 <rx_cback+0xe8>)
  5074e6:	2100      	movs	r1, #0
  5074e8:	4608      	mov	r0, r1
  5074ea:	47a8      	blx	r5
  5074ec:	e7f0      	b.n	5074d0 <rx_cback+0x70>
  5074ee:	2100      	movs	r1, #0
  5074f0:	4608      	mov	r0, r1
  5074f2:	4a16      	ldr	r2, [pc, #88]	@ (50754c <rx_cback+0xec>)
  5074f4:	47a8      	blx	r5
  5074f6:	4916      	ldr	r1, [pc, #88]	@ (507550 <rx_cback+0xf0>)
  5074f8:	2000      	movs	r0, #0
  5074fa:	4b16      	ldr	r3, [pc, #88]	@ (507554 <rx_cback+0xf4>)
  5074fc:	4798      	blx	r3
  5074fe:	e7e7      	b.n	5074d0 <rx_cback+0x70>
  507500:	2100      	movs	r1, #0
  507502:	4608      	mov	r0, r1
  507504:	4a14      	ldr	r2, [pc, #80]	@ (507558 <rx_cback+0xf8>)
  507506:	47a8      	blx	r5
  507508:	4911      	ldr	r1, [pc, #68]	@ (507550 <rx_cback+0xf0>)
  50750a:	f641 70ad 	movw	r0, #8109	@ 0x1fad
  50750e:	e7f4      	b.n	5074fa <rx_cback+0x9a>
  507510:	4a12      	ldr	r2, [pc, #72]	@ (50755c <rx_cback+0xfc>)
  507512:	e7e8      	b.n	5074e6 <rx_cback+0x86>
  507514:	000d39d7 	.word	0x000d39d7
  507518:	000d3259 	.word	0x000d3259
  50751c:	000d3a0f 	.word	0x000d3a0f
  507520:	002111d6 	.word	0x002111d6
  507524:	00082d05 	.word	0x00082d05
  507528:	00508fc3 	.word	0x00508fc3
  50752c:	0008a2dd 	.word	0x0008a2dd
  507530:	00508fed 	.word	0x00508fed
  507534:	00006d41 	.word	0x00006d41
  507538:	0008a5cd 	.word	0x0008a5cd
  50753c:	0008a189 	.word	0x0008a189
  507540:	0008a13d 	.word	0x0008a13d
  507544:	00506735 	.word	0x00506735
  507548:	0050901f 	.word	0x0050901f
  50754c:	0050905b 	.word	0x0050905b
  507550:	00211263 	.word	0x00211263
  507554:	00082c45 	.word	0x00082c45
  507558:	00509073 	.word	0x00509073
  50755c:	0050908b 	.word	0x0050908b

00507560 <application_start>:
  507560:	b510      	push	{r4, lr}
  507562:	4b0a      	ldr	r3, [pc, #40]	@ (50758c <application_start+0x2c>)
  507564:	480a      	ldr	r0, [pc, #40]	@ (507590 <application_start+0x30>)
  507566:	4798      	blx	r3
  507568:	480a      	ldr	r0, [pc, #40]	@ (507594 <application_start+0x34>)
  50756a:	4b0b      	ldr	r3, [pc, #44]	@ (507598 <application_start+0x38>)
  50756c:	4798      	blx	r3
  50756e:	4b0b      	ldr	r3, [pc, #44]	@ (50759c <application_start+0x3c>)
  507570:	2004      	movs	r0, #4
  507572:	4798      	blx	r3
  507574:	2100      	movs	r1, #0
  507576:	4a0a      	ldr	r2, [pc, #40]	@ (5075a0 <application_start+0x40>)
  507578:	4b0a      	ldr	r3, [pc, #40]	@ (5075a4 <application_start+0x44>)
  50757a:	4608      	mov	r0, r1
  50757c:	4798      	blx	r3
  50757e:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  507582:	4a09      	ldr	r2, [pc, #36]	@ (5075a8 <application_start+0x48>)
  507584:	4909      	ldr	r1, [pc, #36]	@ (5075ac <application_start+0x4c>)
  507586:	480a      	ldr	r0, [pc, #40]	@ (5075b0 <application_start+0x50>)
  507588:	4b0a      	ldr	r3, [pc, #40]	@ (5075b4 <application_start+0x54>)
  50758a:	4718      	bx	r3
  50758c:	0003a0f9 	.word	0x0003a0f9
  507590:	00508850 	.word	0x00508850
  507594:	00507201 	.word	0x00507201
  507598:	00082d6b 	.word	0x00082d6b
  50759c:	000d2dc5 	.word	0x000d2dc5
  5075a0:	0050909b 	.word	0x0050909b
  5075a4:	000d3259 	.word	0x000d3259
  5075a8:	00508878 	.word	0x00508878
  5075ac:	00508888 	.word	0x00508888
  5075b0:	005075f9 	.word	0x005075f9
  5075b4:	00505f71 	.word	0x00505f71

005075b8 <app_set_advertisement_data>:
  5075b8:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
  5075ba:	2306      	movs	r3, #6
  5075bc:	f88d 3007 	strb.w	r3, [sp, #7]
  5075c0:	f10d 0307 	add.w	r3, sp, #7
  5075c4:	9302      	str	r3, [sp, #8]
  5075c6:	f04f 1301 	mov.w	r3, #65537	@ 0x10001
  5075ca:	9303      	str	r3, [sp, #12]
  5075cc:	f44f 2310 	mov.w	r3, #589824	@ 0x90000
  5075d0:	9305      	str	r3, [sp, #20]
  5075d2:	4b06      	ldr	r3, [pc, #24]	@ (5075ec <app_set_advertisement_data+0x34>)
  5075d4:	881b      	ldrh	r3, [r3, #0]
  5075d6:	f8ad 3014 	strh.w	r3, [sp, #20]
  5075da:	4b05      	ldr	r3, [pc, #20]	@ (5075f0 <app_set_advertisement_data+0x38>)
  5075dc:	9304      	str	r3, [sp, #16]
  5075de:	a902      	add	r1, sp, #8
  5075e0:	4b04      	ldr	r3, [pc, #16]	@ (5075f4 <app_set_advertisement_data+0x3c>)
  5075e2:	2002      	movs	r0, #2
  5075e4:	4798      	blx	r3
  5075e6:	b007      	add	sp, #28
  5075e8:	f85d fb04 	ldr.w	pc, [sp], #4
  5075ec:	005087a0 	.word	0x005087a0
  5075f0:	0021009c 	.word	0x0021009c
  5075f4:	0008a19d 	.word	0x0008a19d

005075f8 <app_bt_management_callback>:
  5075f8:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  5075fc:	4b97      	ldr	r3, [pc, #604]	@ (50785c <app_bt_management_callback+0x264>)
  5075fe:	4c98      	ldr	r4, [pc, #608]	@ (507860 <app_bt_management_callback+0x268>)
  507600:	b086      	sub	sp, #24
  507602:	4606      	mov	r6, r0
  507604:	460d      	mov	r5, r1
  507606:	4798      	blx	r3
  507608:	2100      	movs	r1, #0
  50760a:	9000      	str	r0, [sp, #0]
  50760c:	4a95      	ldr	r2, [pc, #596]	@ (507864 <app_bt_management_callback+0x26c>)
  50760e:	4633      	mov	r3, r6
  507610:	4608      	mov	r0, r1
  507612:	47a0      	blx	r4
  507614:	2e17      	cmp	r6, #23
  507616:	f200 808a 	bhi.w	50772e <app_bt_management_callback+0x136>
  50761a:	e8df f016 	tbh	[pc, r6, lsl #1]
  50761e:	0018      	.short	0x0018
  507620:	00880088 	.word	0x00880088
  507624:	00910088 	.word	0x00910088
  507628:	008800a8 	.word	0x008800a8
  50762c:	00880088 	.word	0x00880088
  507630:	00b60088 	.word	0x00b60088
  507634:	00c300bb 	.word	0x00c300bb
  507638:	008800cf 	.word	0x008800cf
  50763c:	00880088 	.word	0x00880088
  507640:	00de0088 	.word	0x00de0088
  507644:	010b00fc 	.word	0x010b00fc
  507648:	0088018b 	.word	0x0088018b
  50764c:	01ab      	.short	0x01ab
  50764e:	882d      	ldrh	r5, [r5, #0]
  507650:	2d00      	cmp	r5, #0
  507652:	d16c      	bne.n	50772e <app_bt_management_callback+0x136>
  507654:	4b84      	ldr	r3, [pc, #528]	@ (507868 <app_bt_management_callback+0x270>)
  507656:	4e85      	ldr	r6, [pc, #532]	@ (50786c <app_bt_management_callback+0x274>)
  507658:	4f85      	ldr	r7, [pc, #532]	@ (507870 <app_bt_management_callback+0x278>)
  50765a:	a804      	add	r0, sp, #16
  50765c:	4798      	blx	r3
  50765e:	4a85      	ldr	r2, [pc, #532]	@ (507874 <app_bt_management_callback+0x27c>)
  507660:	ab04      	add	r3, sp, #16
  507662:	4629      	mov	r1, r5
  507664:	4628      	mov	r0, r5
  507666:	47a0      	blx	r4
  507668:	4b83      	ldr	r3, [pc, #524]	@ (507878 <app_bt_management_callback+0x280>)
  50766a:	228a      	movs	r2, #138	@ 0x8a
  50766c:	4629      	mov	r1, r5
  50766e:	1cb0      	adds	r0, r6, #2
  507670:	4798      	blx	r3
  507672:	f10d 030e 	add.w	r3, sp, #14
  507676:	1cb2      	adds	r2, r6, #2
  507678:	218a      	movs	r1, #138	@ 0x8a
  50767a:	f44f 7000 	mov.w	r0, #512	@ 0x200
  50767e:	47b8      	blx	r7
  507680:	f8bd 700e 	ldrh.w	r7, [sp, #14]
  507684:	2f00      	cmp	r7, #0
  507686:	d156      	bne.n	507736 <app_bt_management_callback+0x13e>
  507688:	4b7c      	ldr	r3, [pc, #496]	@ (50787c <app_bt_management_callback+0x284>)
  50768a:	1d30      	adds	r0, r6, #4
  50768c:	4798      	blx	r3
  50768e:	4a7c      	ldr	r2, [pc, #496]	@ (507880 <app_bt_management_callback+0x288>)
  507690:	4639      	mov	r1, r7
  507692:	4638      	mov	r0, r7
  507694:	47a0      	blx	r4
  507696:	2301      	movs	r3, #1
  507698:	f886 308c 	strb.w	r3, [r6, #140]	@ 0x8c
  50769c:	2100      	movs	r1, #0
  50769e:	4a79      	ldr	r2, [pc, #484]	@ (507884 <app_bt_management_callback+0x28c>)
  5076a0:	4d79      	ldr	r5, [pc, #484]	@ (507888 <app_bt_management_callback+0x290>)
  5076a2:	4608      	mov	r0, r1
  5076a4:	47a0      	blx	r4
  5076a6:	4879      	ldr	r0, [pc, #484]	@ (50788c <app_bt_management_callback+0x294>)
  5076a8:	2106      	movs	r1, #6
  5076aa:	47a8      	blx	r5
  5076ac:	2100      	movs	r1, #0
  5076ae:	4a78      	ldr	r2, [pc, #480]	@ (507890 <app_bt_management_callback+0x298>)
  5076b0:	4608      	mov	r0, r1
  5076b2:	47a0      	blx	r4
  5076b4:	4877      	ldr	r0, [pc, #476]	@ (507894 <app_bt_management_callback+0x29c>)
  5076b6:	2102      	movs	r1, #2
  5076b8:	47a8      	blx	r5
  5076ba:	2100      	movs	r1, #0
  5076bc:	4a76      	ldr	r2, [pc, #472]	@ (507898 <app_bt_management_callback+0x2a0>)
  5076be:	4608      	mov	r0, r1
  5076c0:	47a0      	blx	r4
  5076c2:	2188      	movs	r1, #136	@ 0x88
  5076c4:	4871      	ldr	r0, [pc, #452]	@ (50788c <app_bt_management_callback+0x294>)
  5076c6:	47a8      	blx	r5
  5076c8:	4b74      	ldr	r3, [pc, #464]	@ (50789c <app_bt_management_callback+0x2a4>)
  5076ca:	4875      	ldr	r0, [pc, #468]	@ (5078a0 <app_bt_management_callback+0x2a8>)
  5076cc:	4d75      	ldr	r5, [pc, #468]	@ (5078a4 <app_bt_management_callback+0x2ac>)
  5076ce:	4798      	blx	r3
  5076d0:	4b75      	ldr	r3, [pc, #468]	@ (5078a8 <app_bt_management_callback+0x2b0>)
  5076d2:	4876      	ldr	r0, [pc, #472]	@ (5078ac <app_bt_management_callback+0x2b4>)
  5076d4:	8819      	ldrh	r1, [r3, #0]
  5076d6:	4b76      	ldr	r3, [pc, #472]	@ (5078b0 <app_bt_management_callback+0x2b8>)
  5076d8:	2400      	movs	r4, #0
  5076da:	4798      	blx	r3
  5076dc:	4b75      	ldr	r3, [pc, #468]	@ (5078b4 <app_bt_management_callback+0x2bc>)
  5076de:	2100      	movs	r1, #0
  5076e0:	2001      	movs	r0, #1
  5076e2:	4798      	blx	r3
  5076e4:	f64f 620b 	movw	r2, #65035	@ 0xfe0b
  5076e8:	2101      	movs	r1, #1
  5076ea:	f64f 4318 	movw	r3, #64536	@ 0xfc18
  5076ee:	9400      	str	r4, [sp, #0]
  5076f0:	4620      	mov	r0, r4
  5076f2:	47a8      	blx	r5
  5076f4:	4b70      	ldr	r3, [pc, #448]	@ (5078b8 <app_bt_management_callback+0x2c0>)
  5076f6:	4620      	mov	r0, r4
  5076f8:	4798      	blx	r3
  5076fa:	4870      	ldr	r0, [pc, #448]	@ (5078bc <app_bt_management_callback+0x2c4>)
  5076fc:	4b70      	ldr	r3, [pc, #448]	@ (5078c0 <app_bt_management_callback+0x2c8>)
  5076fe:	4798      	blx	r3
  507700:	2001      	movs	r0, #1
  507702:	4b70      	ldr	r3, [pc, #448]	@ (5078c4 <app_bt_management_callback+0x2cc>)
  507704:	4798      	blx	r3
  507706:	4b70      	ldr	r3, [pc, #448]	@ (5078c8 <app_bt_management_callback+0x2d0>)
  507708:	4798      	blx	r3
  50770a:	4b70      	ldr	r3, [pc, #448]	@ (5078cc <app_bt_management_callback+0x2d4>)
  50770c:	2201      	movs	r2, #1
  50770e:	f240 410b 	movw	r1, #1035	@ 0x40b
  507712:	4620      	mov	r0, r4
  507714:	4798      	blx	r3
  507716:	496e      	ldr	r1, [pc, #440]	@ (5078d0 <app_bt_management_callback+0x2d8>)
  507718:	4b6e      	ldr	r3, [pc, #440]	@ (5078d4 <app_bt_management_callback+0x2dc>)
  50771a:	4622      	mov	r2, r4
  50771c:	4620      	mov	r0, r4
  50771e:	4798      	blx	r3
  507720:	4b6d      	ldr	r3, [pc, #436]	@ (5078d8 <app_bt_management_callback+0x2e0>)
  507722:	4798      	blx	r3
  507724:	4b6d      	ldr	r3, [pc, #436]	@ (5078dc <app_bt_management_callback+0x2e4>)
  507726:	4622      	mov	r2, r4
  507728:	4621      	mov	r1, r4
  50772a:	2003      	movs	r0, #3
  50772c:	4798      	blx	r3
  50772e:	2000      	movs	r0, #0
  507730:	b006      	add	sp, #24
  507732:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  507736:	4a6a      	ldr	r2, [pc, #424]	@ (5078e0 <app_bt_management_callback+0x2e8>)
  507738:	4629      	mov	r1, r5
  50773a:	4628      	mov	r0, r5
  50773c:	47a0      	blx	r4
  50773e:	e7ad      	b.n	50769c <app_bt_management_callback+0xa4>
  507740:	2100      	movs	r1, #0
  507742:	4a68      	ldr	r2, [pc, #416]	@ (5078e4 <app_bt_management_callback+0x2ec>)
  507744:	4608      	mov	r0, r1
  507746:	47a0      	blx	r4
  507748:	2100      	movs	r1, #0
  50774a:	68ab      	ldr	r3, [r5, #8]
  50774c:	4a66      	ldr	r2, [pc, #408]	@ (5078e8 <app_bt_management_callback+0x2f0>)
  50774e:	4608      	mov	r0, r1
  507750:	47a0      	blx	r4
  507752:	2100      	movs	r1, #0
  507754:	4a65      	ldr	r2, [pc, #404]	@ (5078ec <app_bt_management_callback+0x2f4>)
  507756:	4608      	mov	r0, r1
  507758:	47a0      	blx	r4
  50775a:	2100      	movs	r1, #0
  50775c:	4a64      	ldr	r2, [pc, #400]	@ (5078f0 <app_bt_management_callback+0x2f8>)
  50775e:	4608      	mov	r0, r1
  507760:	47a0      	blx	r4
  507762:	4864      	ldr	r0, [pc, #400]	@ (5078f4 <app_bt_management_callback+0x2fc>)
  507764:	2206      	movs	r2, #6
  507766:	4629      	mov	r1, r5
  507768:	4b63      	ldr	r3, [pc, #396]	@ (5078f8 <app_bt_management_callback+0x300>)
  50776a:	4798      	blx	r3
  50776c:	e7df      	b.n	50772e <app_bt_management_callback+0x136>
  50776e:	2100      	movs	r1, #0
  507770:	4a62      	ldr	r2, [pc, #392]	@ (5078fc <app_bt_management_callback+0x304>)
  507772:	4608      	mov	r0, r1
  507774:	47a0      	blx	r4
  507776:	2100      	movs	r1, #0
  507778:	4a61      	ldr	r2, [pc, #388]	@ (507900 <app_bt_management_callback+0x308>)
  50777a:	68ab      	ldr	r3, [r5, #8]
  50777c:	4608      	mov	r0, r1
  50777e:	47a0      	blx	r4
  507780:	4a60      	ldr	r2, [pc, #384]	@ (507904 <app_bt_management_callback+0x30c>)
  507782:	2100      	movs	r1, #0
  507784:	4608      	mov	r0, r1
  507786:	47a0      	blx	r4
  507788:	e7d1      	b.n	50772e <app_bt_management_callback+0x136>
  50778a:	2301      	movs	r3, #1
  50778c:	80eb      	strh	r3, [r5, #6]
  50778e:	4b5e      	ldr	r3, [pc, #376]	@ (507908 <app_bt_management_callback+0x310>)
  507790:	60ab      	str	r3, [r5, #8]
  507792:	e7cc      	b.n	50772e <app_bt_management_callback+0x136>
  507794:	7aab      	ldrb	r3, [r5, #10]
  507796:	2b00      	cmp	r3, #0
  507798:	d13a      	bne.n	507810 <app_bt_management_callback+0x218>
  50779a:	4b34      	ldr	r3, [pc, #208]	@ (50786c <app_bt_management_callback+0x274>)
  50779c:	2201      	movs	r2, #1
  50779e:	f883 208c 	strb.w	r2, [r3, #140]	@ 0x8c
  5077a2:	e7c4      	b.n	50772e <app_bt_management_callback+0x136>
  5077a4:	4b31      	ldr	r3, [pc, #196]	@ (50786c <app_bt_management_callback+0x274>)
  5077a6:	f893 208c 	ldrb.w	r2, [r3, #140]	@ 0x8c
  5077aa:	2a01      	cmp	r2, #1
  5077ac:	d1bf      	bne.n	50772e <app_bt_management_callback+0x136>
  5077ae:	4a57      	ldr	r2, [pc, #348]	@ (50790c <app_bt_management_callback+0x314>)
  5077b0:	7899      	ldrb	r1, [r3, #2]
  5077b2:	7011      	strb	r1, [r2, #0]
  5077b4:	78db      	ldrb	r3, [r3, #3]
  5077b6:	7053      	strb	r3, [r2, #1]
  5077b8:	4a55      	ldr	r2, [pc, #340]	@ (507910 <app_bt_management_callback+0x318>)
  5077ba:	e7e2      	b.n	507782 <app_bt_management_callback+0x18a>
  5077bc:	4b2b      	ldr	r3, [pc, #172]	@ (50786c <app_bt_management_callback+0x274>)
  5077be:	f893 108c 	ldrb.w	r1, [r3, #140]	@ 0x8c
  5077c2:	b919      	cbnz	r1, 5077cc <app_bt_management_callback+0x1d4>
  5077c4:	4b53      	ldr	r3, [pc, #332]	@ (507914 <app_bt_management_callback+0x31c>)
  5077c6:	4628      	mov	r0, r5
  5077c8:	4798      	blx	r3
  5077ca:	e7b0      	b.n	50772e <app_bt_management_callback+0x136>
  5077cc:	2100      	movs	r1, #0
  5077ce:	4a52      	ldr	r2, [pc, #328]	@ (507918 <app_bt_management_callback+0x320>)
  5077d0:	4608      	mov	r0, r1
  5077d2:	47a0      	blx	r4
  5077d4:	f641 70b5 	movw	r0, #8117	@ 0x1fb5
  5077d8:	e7aa      	b.n	507730 <app_bt_management_callback+0x138>
  5077da:	4629      	mov	r1, r5
  5077dc:	4b46      	ldr	r3, [pc, #280]	@ (5078f8 <app_bt_management_callback+0x300>)
  5077de:	482b      	ldr	r0, [pc, #172]	@ (50788c <app_bt_management_callback+0x294>)
  5077e0:	4d4e      	ldr	r5, [pc, #312]	@ (50791c <app_bt_management_callback+0x324>)
  5077e2:	2288      	movs	r2, #136	@ 0x88
  5077e4:	4798      	blx	r3
  5077e6:	218a      	movs	r1, #138	@ 0x8a
  5077e8:	4a2a      	ldr	r2, [pc, #168]	@ (507894 <app_bt_management_callback+0x29c>)
  5077ea:	f10d 030e 	add.w	r3, sp, #14
  5077ee:	f44f 7000 	mov.w	r0, #512	@ 0x200
  5077f2:	47a8      	blx	r5
  5077f4:	f8bd 100e 	ldrh.w	r1, [sp, #14]
  5077f8:	b929      	cbnz	r1, 507806 <app_bt_management_callback+0x20e>
  5077fa:	4b24      	ldr	r3, [pc, #144]	@ (50788c <app_bt_management_callback+0x294>)
  5077fc:	4a48      	ldr	r2, [pc, #288]	@ (507920 <app_bt_management_callback+0x328>)
  5077fe:	9100      	str	r1, [sp, #0]
  507800:	4608      	mov	r0, r1
  507802:	47a0      	blx	r4
  507804:	e793      	b.n	50772e <app_bt_management_callback+0x136>
  507806:	460b      	mov	r3, r1
  507808:	2100      	movs	r1, #0
  50780a:	4a46      	ldr	r2, [pc, #280]	@ (507924 <app_bt_management_callback+0x32c>)
  50780c:	4608      	mov	r0, r1
  50780e:	47a0      	blx	r4
  507810:	f641 70ad 	movw	r0, #8109	@ 0x1fad
  507814:	e78c      	b.n	507730 <app_bt_management_callback+0x138>
  507816:	4e15      	ldr	r6, [pc, #84]	@ (50786c <app_bt_management_callback+0x274>)
  507818:	f896 308c 	ldrb.w	r3, [r6, #140]	@ 0x8c
  50781c:	2b01      	cmp	r3, #1
  50781e:	d1f7      	bne.n	507810 <app_bt_management_callback+0x218>
  507820:	2288      	movs	r2, #136	@ 0x88
  507822:	4b35      	ldr	r3, [pc, #212]	@ (5078f8 <app_bt_management_callback+0x300>)
  507824:	1d31      	adds	r1, r6, #4
  507826:	4628      	mov	r0, r5
  507828:	4798      	blx	r3
  50782a:	4b14      	ldr	r3, [pc, #80]	@ (50787c <app_bt_management_callback+0x284>)
  50782c:	1d30      	adds	r0, r6, #4
  50782e:	4798      	blx	r3
  507830:	4a3d      	ldr	r2, [pc, #244]	@ (507928 <app_bt_management_callback+0x330>)
  507832:	e7a6      	b.n	507782 <app_bt_management_callback+0x18a>
  507834:	4629      	mov	r1, r5
  507836:	4b30      	ldr	r3, [pc, #192]	@ (5078f8 <app_bt_management_callback+0x300>)
  507838:	483c      	ldr	r0, [pc, #240]	@ (50792c <app_bt_management_callback+0x334>)
  50783a:	4d38      	ldr	r5, [pc, #224]	@ (50791c <app_bt_management_callback+0x324>)
  50783c:	2241      	movs	r2, #65	@ 0x41
  50783e:	4798      	blx	r3
  507840:	f10d 030e 	add.w	r3, sp, #14
  507844:	4a39      	ldr	r2, [pc, #228]	@ (50792c <app_bt_management_callback+0x334>)
  507846:	2141      	movs	r1, #65	@ 0x41
  507848:	f240 2001 	movw	r0, #513	@ 0x201
  50784c:	47a8      	blx	r5
  50784e:	f8bd 300e 	ldrh.w	r3, [sp, #14]
  507852:	2b00      	cmp	r3, #0
  507854:	d1d8      	bne.n	507808 <app_bt_management_callback+0x210>
  507856:	4a36      	ldr	r2, [pc, #216]	@ (507930 <app_bt_management_callback+0x338>)
  507858:	e793      	b.n	507782 <app_bt_management_callback+0x18a>
  50785a:	bf00      	nop
  50785c:	00507a51 	.word	0x00507a51
  507860:	000d3259 	.word	0x000d3259
  507864:	005090b2 	.word	0x005090b2
  507868:	00082bad 	.word	0x00082bad
  50786c:	002111d6 	.word	0x002111d6
  507870:	0008a5b3 	.word	0x0008a5b3
  507874:	005090d8 	.word	0x005090d8
  507878:	00006d41 	.word	0x00006d41
  50787c:	0008a2d9 	.word	0x0008a2d9
  507880:	005090ff 	.word	0x005090ff
  507884:	0050916f 	.word	0x0050916f
  507888:	00507219 	.word	0x00507219
  50788c:	002111da 	.word	0x002111da
  507890:	0050917c 	.word	0x0050917c
  507894:	002111d8 	.word	0x002111d8
  507898:	00509183 	.word	0x00509183
  50789c:	005058db 	.word	0x005058db
  5078a0:	0050725d 	.word	0x0050725d
  5078a4:	00506721 	.word	0x00506721
  5078a8:	005087a4 	.word	0x005087a4
  5078ac:	005087a6 	.word	0x005087a6
  5078b0:	000d29c3 	.word	0x000d29c3
  5078b4:	00082ecb 	.word	0x00082ecb
  5078b8:	00506741 	.word	0x00506741
  5078bc:	00507461 	.word	0x00507461
  5078c0:	000d39f9 	.word	0x000d39f9
  5078c4:	00506639 	.word	0x00506639
  5078c8:	000d39b5 	.word	0x000d39b5
  5078cc:	00083271 	.word	0x00083271
  5078d0:	00507405 	.word	0x00507405
  5078d4:	00083321 	.word	0x00083321
  5078d8:	005075b9 	.word	0x005075b9
  5078dc:	0008a13d 	.word	0x0008a13d
  5078e0:	0050914d 	.word	0x0050914d
  5078e4:	0050918f 	.word	0x0050918f
  5078e8:	005091ad 	.word	0x005091ad
  5078ec:	005091c5 	.word	0x005091c5
  5078f0:	005091e5 	.word	0x005091e5
  5078f4:	00211263 	.word	0x00211263
  5078f8:	00006d31 	.word	0x00006d31
  5078fc:	00509225 	.word	0x00509225
  507900:	0050923e 	.word	0x0050923e
  507904:	00509251 	.word	0x00509251
  507908:	0303100d 	.word	0x0303100d
  50790c:	002111d0 	.word	0x002111d0
  507910:	0050926c 	.word	0x0050926c
  507914:	0008a231 	.word	0x0008a231
  507918:	00509287 	.word	0x00509287
  50791c:	0008a597 	.word	0x0008a597
  507920:	005092b7 	.word	0x005092b7
  507924:	005092e6 	.word	0x005092e6
  507928:	005092fe 	.word	0x005092fe
  50792c:	00211269 	.word	0x00211269
  507930:	00509318 	.word	0x00509318
  507934:	4b36      	ldr	r3, [pc, #216]	@ (507a10 <app_bt_management_callback+0x418>)
  507936:	4837      	ldr	r0, [pc, #220]	@ (507a14 <app_bt_management_callback+0x41c>)
  507938:	4e37      	ldr	r6, [pc, #220]	@ (507a18 <app_bt_management_callback+0x420>)
  50793a:	2241      	movs	r2, #65	@ 0x41
  50793c:	2100      	movs	r1, #0
  50793e:	4798      	blx	r3
  507940:	2141      	movs	r1, #65	@ 0x41
  507942:	4a34      	ldr	r2, [pc, #208]	@ (507a14 <app_bt_management_callback+0x41c>)
  507944:	f10d 030e 	add.w	r3, sp, #14
  507948:	f240 2001 	movw	r0, #513	@ 0x201
  50794c:	47b0      	blx	r6
  50794e:	f8bd 100e 	ldrh.w	r1, [sp, #14]
  507952:	b951      	cbnz	r1, 50796a <app_bt_management_callback+0x372>
  507954:	4a31      	ldr	r2, [pc, #196]	@ (507a1c <app_bt_management_callback+0x424>)
  507956:	4608      	mov	r0, r1
  507958:	47a0      	blx	r4
  50795a:	482e      	ldr	r0, [pc, #184]	@ (507a14 <app_bt_management_callback+0x41c>)
  50795c:	4b30      	ldr	r3, [pc, #192]	@ (507a20 <app_bt_management_callback+0x428>)
  50795e:	2141      	movs	r1, #65	@ 0x41
  507960:	4798      	blx	r3
  507962:	492c      	ldr	r1, [pc, #176]	@ (507a14 <app_bt_management_callback+0x41c>)
  507964:	2241      	movs	r2, #65	@ 0x41
  507966:	4628      	mov	r0, r5
  507968:	e6fe      	b.n	507768 <app_bt_management_callback+0x170>
  50796a:	2100      	movs	r1, #0
  50796c:	4a2d      	ldr	r2, [pc, #180]	@ (507a24 <app_bt_management_callback+0x42c>)
  50796e:	4608      	mov	r0, r1
  507970:	47a0      	blx	r4
  507972:	e74d      	b.n	507810 <app_bt_management_callback+0x218>
  507974:	7828      	ldrb	r0, [r5, #0]
  507976:	4b2c      	ldr	r3, [pc, #176]	@ (507a28 <app_bt_management_callback+0x430>)
  507978:	4798      	blx	r3
  50797a:	2100      	movs	r1, #0
  50797c:	4603      	mov	r3, r0
  50797e:	4a2b      	ldr	r2, [pc, #172]	@ (507a2c <app_bt_management_callback+0x434>)
  507980:	4608      	mov	r0, r1
  507982:	47a0      	blx	r4
  507984:	782d      	ldrb	r5, [r5, #0]
  507986:	4b2a      	ldr	r3, [pc, #168]	@ (507a30 <app_bt_management_callback+0x438>)
  507988:	4c2a      	ldr	r4, [pc, #168]	@ (507a34 <app_bt_management_callback+0x43c>)
  50798a:	b9dd      	cbnz	r5, 5079c4 <app_bt_management_callback+0x3cc>
  50798c:	881e      	ldrh	r6, [r3, #0]
  50798e:	4f2a      	ldr	r7, [pc, #168]	@ (507a38 <app_bt_management_callback+0x440>)
  507990:	4b2a      	ldr	r3, [pc, #168]	@ (507a3c <app_bt_management_callback+0x444>)
  507992:	f8df 80ac 	ldr.w	r8, [pc, #172]	@ 507a40 <app_bt_management_callback+0x448>
  507996:	b966      	cbnz	r6, 5079b2 <app_bt_management_callback+0x3ba>
  507998:	4630      	mov	r0, r6
  50799a:	4798      	blx	r3
  50799c:	2001      	movs	r0, #1
  50799e:	47c0      	blx	r8
  5079a0:	4631      	mov	r1, r6
  5079a2:	201d      	movs	r0, #29
  5079a4:	47a0      	blx	r4
  5079a6:	2201      	movs	r2, #1
  5079a8:	f44f 4180 	mov.w	r1, #16384	@ 0x4000
  5079ac:	201d      	movs	r0, #29
  5079ae:	47b8      	blx	r7
  5079b0:	e6bd      	b.n	50772e <app_bt_management_callback+0x136>
  5079b2:	4628      	mov	r0, r5
  5079b4:	4798      	blx	r3
  5079b6:	2001      	movs	r0, #1
  5079b8:	47c0      	blx	r8
  5079ba:	4629      	mov	r1, r5
  5079bc:	201d      	movs	r0, #29
  5079be:	47a0      	blx	r4
  5079c0:	462a      	mov	r2, r5
  5079c2:	e7f1      	b.n	5079a8 <app_bt_management_callback+0x3b0>
  5079c4:	f893 808c 	ldrb.w	r8, [r3, #140]	@ 0x8c
  5079c8:	4f1e      	ldr	r7, [pc, #120]	@ (507a44 <app_bt_management_callback+0x44c>)
  5079ca:	4e1f      	ldr	r6, [pc, #124]	@ (507a48 <app_bt_management_callback+0x450>)
  5079cc:	4d1f      	ldr	r5, [pc, #124]	@ (507a4c <app_bt_management_callback+0x454>)
  5079ce:	f1b8 0f01 	cmp.w	r8, #1
  5079d2:	f04f 0157 	mov.w	r1, #87	@ 0x57
  5079d6:	f04f 001d 	mov.w	r0, #29
  5079da:	d10e      	bne.n	5079fa <app_bt_management_callback+0x402>
  5079dc:	47a0      	blx	r4
  5079de:	4642      	mov	r2, r8
  5079e0:	4641      	mov	r1, r8
  5079e2:	f44f 707a 	mov.w	r0, #1000	@ 0x3e8
  5079e6:	47b8      	blx	r7
  5079e8:	f64f 7238 	movw	r2, #65336	@ 0xff38
  5079ec:	f64f 719b 	movw	r1, #65435	@ 0xff9b
  5079f0:	2000      	movs	r0, #0
  5079f2:	47b0      	blx	r6
  5079f4:	2000      	movs	r0, #0
  5079f6:	47a8      	blx	r5
  5079f8:	e699      	b.n	50772e <app_bt_management_callback+0x136>
  5079fa:	47a0      	blx	r4
  5079fc:	2201      	movs	r2, #1
  5079fe:	4611      	mov	r1, r2
  507a00:	f44f 707a 	mov.w	r0, #1000	@ 0x3e8
  507a04:	47b8      	blx	r7
  507a06:	f64f 4218 	movw	r2, #64536	@ 0xfc18
  507a0a:	f64f 610b 	movw	r1, #65035	@ 0xfe0b
  507a0e:	e7ef      	b.n	5079f0 <app_bt_management_callback+0x3f8>
  507a10:	00006d41 	.word	0x00006d41
  507a14:	00211269 	.word	0x00211269
  507a18:	0008a5b3 	.word	0x0008a5b3
  507a1c:	0050933e 	.word	0x0050933e
  507a20:	00507219 	.word	0x00507219
  507a24:	0050935f 	.word	0x0050935f
  507a28:	00507a69 	.word	0x00507a69
  507a2c:	00509382 	.word	0x00509382
  507a30:	002111d6 	.word	0x002111d6
  507a34:	00083471 	.word	0x00083471
  507a38:	00083271 	.word	0x00083271
  507a3c:	00506741 	.word	0x00506741
  507a40:	000d37f9 	.word	0x000d37f9
  507a44:	000d37f5 	.word	0x000d37f5
  507a48:	00506735 	.word	0x00506735
  507a4c:	0050674b 	.word	0x0050674b

00507a50 <get_bt_event_name>:
  507a50:	2820      	cmp	r0, #32
  507a52:	bf9a      	itte	ls
  507a54:	4b02      	ldrls	r3, [pc, #8]	@ (507a60 <get_bt_event_name+0x10>)
  507a56:	f853 0020 	ldrls.w	r0, [r3, r0, lsl #2]
  507a5a:	4802      	ldrhi	r0, [pc, #8]	@ (507a64 <get_bt_event_name+0x14>)
  507a5c:	4770      	bx	lr
  507a5e:	bf00      	nop
  507a60:	00508900 	.word	0x00508900
  507a64:	005093a3 	.word	0x005093a3

00507a68 <get_bt_advert_mode_name>:
  507a68:	2808      	cmp	r0, #8
  507a6a:	bf9d      	ittte	ls
  507a6c:	4b03      	ldrls	r3, [pc, #12]	@ (507a7c <get_bt_advert_mode_name+0x14>)
  507a6e:	eb03 0380 	addls.w	r3, r3, r0, lsl #2
  507a72:	f8d3 0084 	ldrls.w	r0, [r3, #132]	@ 0x84
  507a76:	4802      	ldrhi	r0, [pc, #8]	@ (507a80 <get_bt_advert_mode_name+0x18>)
  507a78:	4770      	bx	lr
  507a7a:	bf00      	nop
  507a7c:	00508900 	.word	0x00508900
  507a80:	005093b4 	.word	0x005093b4

00507a84 <get_bt_gatt_disconn_reason_name>:
  507a84:	2816      	cmp	r0, #22
  507a86:	4602      	mov	r2, r0
  507a88:	d01b      	beq.n	507ac2 <get_bt_gatt_disconn_reason_name+0x3e>
  507a8a:	d80f      	bhi.n	507aac <get_bt_gatt_disconn_reason_name+0x28>
  507a8c:	2808      	cmp	r0, #8
  507a8e:	d01a      	beq.n	507ac6 <get_bt_gatt_disconn_reason_name+0x42>
  507a90:	d806      	bhi.n	507aa0 <get_bt_gatt_disconn_reason_name+0x1c>
  507a92:	b1d0      	cbz	r0, 507aca <get_bt_gatt_disconn_reason_name+0x46>
  507a94:	4b10      	ldr	r3, [pc, #64]	@ (507ad8 <get_bt_gatt_disconn_reason_name+0x54>)
  507a96:	4811      	ldr	r0, [pc, #68]	@ (507adc <get_bt_gatt_disconn_reason_name+0x58>)
  507a98:	2a01      	cmp	r2, #1
  507a9a:	bf18      	it	ne
  507a9c:	4618      	movne	r0, r3
  507a9e:	4770      	bx	lr
  507aa0:	4b0d      	ldr	r3, [pc, #52]	@ (507ad8 <get_bt_gatt_disconn_reason_name+0x54>)
  507aa2:	480f      	ldr	r0, [pc, #60]	@ (507ae0 <get_bt_gatt_disconn_reason_name+0x5c>)
  507aa4:	2a13      	cmp	r2, #19
  507aa6:	bf18      	it	ne
  507aa8:	4618      	movne	r0, r3
  507aaa:	4770      	bx	lr
  507aac:	283e      	cmp	r0, #62	@ 0x3e
  507aae:	d00e      	beq.n	507ace <get_bt_gatt_disconn_reason_name+0x4a>
  507ab0:	f5b0 7f80 	cmp.w	r0, #256	@ 0x100
  507ab4:	d00d      	beq.n	507ad2 <get_bt_gatt_disconn_reason_name+0x4e>
  507ab6:	4b08      	ldr	r3, [pc, #32]	@ (507ad8 <get_bt_gatt_disconn_reason_name+0x54>)
  507ab8:	480a      	ldr	r0, [pc, #40]	@ (507ae4 <get_bt_gatt_disconn_reason_name+0x60>)
  507aba:	2a22      	cmp	r2, #34	@ 0x22
  507abc:	bf18      	it	ne
  507abe:	4618      	movne	r0, r3
  507ac0:	4770      	bx	lr
  507ac2:	4809      	ldr	r0, [pc, #36]	@ (507ae8 <get_bt_gatt_disconn_reason_name+0x64>)
  507ac4:	4770      	bx	lr
  507ac6:	4809      	ldr	r0, [pc, #36]	@ (507aec <get_bt_gatt_disconn_reason_name+0x68>)
  507ac8:	4770      	bx	lr
  507aca:	4809      	ldr	r0, [pc, #36]	@ (507af0 <get_bt_gatt_disconn_reason_name+0x6c>)
  507acc:	4770      	bx	lr
  507ace:	4809      	ldr	r0, [pc, #36]	@ (507af4 <get_bt_gatt_disconn_reason_name+0x70>)
  507ad0:	4770      	bx	lr
  507ad2:	4809      	ldr	r0, [pc, #36]	@ (507af8 <get_bt_gatt_disconn_reason_name+0x74>)
  507ad4:	4770      	bx	lr
  507ad6:	bf00      	nop
  507ad8:	0050947f 	.word	0x0050947f
  507adc:	005093da 	.word	0x005093da
  507ae0:	00509402 	.word	0x00509402
  507ae4:	00509458 	.word	0x00509458
  507ae8:	00509420 	.word	0x00509420
  507aec:	005093f0 	.word	0x005093f0
  507af0:	005093c8 	.word	0x005093c8
  507af4:	0050943f 	.word	0x0050943f
  507af8:	0050946e 	.word	0x0050946e

00507afc <install_libs>:
  507afc:	b570      	push	{r4, r5, r6, lr}
  507afe:	4bbc      	ldr	r3, [pc, #752]	@ (507df0 <install_libs+0x2f4>)
  507b00:	4cbc      	ldr	r4, [pc, #752]	@ (507df4 <install_libs+0x2f8>)
  507b02:	4dbd      	ldr	r5, [pc, #756]	@ (507df8 <install_libs+0x2fc>)
  507b04:	4798      	blx	r3
  507b06:	4bbd      	ldr	r3, [pc, #756]	@ (507dfc <install_libs+0x300>)
  507b08:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b0c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b10:	47a0      	blx	r4
  507b12:	4bbb      	ldr	r3, [pc, #748]	@ (507e00 <install_libs+0x304>)
  507b14:	4798      	blx	r3
  507b16:	4bbb      	ldr	r3, [pc, #748]	@ (507e04 <install_libs+0x308>)
  507b18:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b1c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b20:	47a0      	blx	r4
  507b22:	4bb9      	ldr	r3, [pc, #740]	@ (507e08 <install_libs+0x30c>)
  507b24:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b28:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b2c:	47a0      	blx	r4
  507b2e:	4bb7      	ldr	r3, [pc, #732]	@ (507e0c <install_libs+0x310>)
  507b30:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b34:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b38:	47a0      	blx	r4
  507b3a:	4bb5      	ldr	r3, [pc, #724]	@ (507e10 <install_libs+0x314>)
  507b3c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b40:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b44:	47a0      	blx	r4
  507b46:	4bb3      	ldr	r3, [pc, #716]	@ (507e14 <install_libs+0x318>)
  507b48:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b4c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b50:	47a0      	blx	r4
  507b52:	4bb1      	ldr	r3, [pc, #708]	@ (507e18 <install_libs+0x31c>)
  507b54:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b58:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b5c:	47a0      	blx	r4
  507b5e:	4baf      	ldr	r3, [pc, #700]	@ (507e1c <install_libs+0x320>)
  507b60:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b64:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b68:	47a0      	blx	r4
  507b6a:	4bad      	ldr	r3, [pc, #692]	@ (507e20 <install_libs+0x324>)
  507b6c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b70:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b74:	47a0      	blx	r4
  507b76:	4bab      	ldr	r3, [pc, #684]	@ (507e24 <install_libs+0x328>)
  507b78:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b7c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b80:	47a0      	blx	r4
  507b82:	4ba9      	ldr	r3, [pc, #676]	@ (507e28 <install_libs+0x32c>)
  507b84:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b88:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b8c:	47a0      	blx	r4
  507b8e:	4ba7      	ldr	r3, [pc, #668]	@ (507e2c <install_libs+0x330>)
  507b90:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b94:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b98:	47a0      	blx	r4
  507b9a:	4ba5      	ldr	r3, [pc, #660]	@ (507e30 <install_libs+0x334>)
  507b9c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ba0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ba4:	47a0      	blx	r4
  507ba6:	4ba3      	ldr	r3, [pc, #652]	@ (507e34 <install_libs+0x338>)
  507ba8:	e9d3 0100 	ldrd	r0, r1, [r3]
  507bac:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507bb0:	47a0      	blx	r4
  507bb2:	4ba1      	ldr	r3, [pc, #644]	@ (507e38 <install_libs+0x33c>)
  507bb4:	e9d3 0100 	ldrd	r0, r1, [r3]
  507bb8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507bbc:	47a0      	blx	r4
  507bbe:	4b9f      	ldr	r3, [pc, #636]	@ (507e3c <install_libs+0x340>)
  507bc0:	e9d3 0100 	ldrd	r0, r1, [r3]
  507bc4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507bc8:	47a0      	blx	r4
  507bca:	4b9d      	ldr	r3, [pc, #628]	@ (507e40 <install_libs+0x344>)
  507bcc:	e9d3 0100 	ldrd	r0, r1, [r3]
  507bd0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507bd4:	47a0      	blx	r4
  507bd6:	4b9b      	ldr	r3, [pc, #620]	@ (507e44 <install_libs+0x348>)
  507bd8:	e9d3 0100 	ldrd	r0, r1, [r3]
  507bdc:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507be0:	47a0      	blx	r4
  507be2:	4b99      	ldr	r3, [pc, #612]	@ (507e48 <install_libs+0x34c>)
  507be4:	e9d3 0100 	ldrd	r0, r1, [r3]
  507be8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507bec:	47a0      	blx	r4
  507bee:	4b97      	ldr	r3, [pc, #604]	@ (507e4c <install_libs+0x350>)
  507bf0:	e9d3 0100 	ldrd	r0, r1, [r3]
  507bf4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507bf8:	47a0      	blx	r4
  507bfa:	4b95      	ldr	r3, [pc, #596]	@ (507e50 <install_libs+0x354>)
  507bfc:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c00:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c04:	47a0      	blx	r4
  507c06:	4b93      	ldr	r3, [pc, #588]	@ (507e54 <install_libs+0x358>)
  507c08:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c0c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c10:	47a0      	blx	r4
  507c12:	4b91      	ldr	r3, [pc, #580]	@ (507e58 <install_libs+0x35c>)
  507c14:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c18:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c1c:	47a0      	blx	r4
  507c1e:	4b8f      	ldr	r3, [pc, #572]	@ (507e5c <install_libs+0x360>)
  507c20:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c24:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c28:	47a0      	blx	r4
  507c2a:	4b8d      	ldr	r3, [pc, #564]	@ (507e60 <install_libs+0x364>)
  507c2c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c30:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c34:	47a0      	blx	r4
  507c36:	4b8b      	ldr	r3, [pc, #556]	@ (507e64 <install_libs+0x368>)
  507c38:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c3c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c40:	47a0      	blx	r4
  507c42:	4b89      	ldr	r3, [pc, #548]	@ (507e68 <install_libs+0x36c>)
  507c44:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c48:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c4c:	47a0      	blx	r4
  507c4e:	4b87      	ldr	r3, [pc, #540]	@ (507e6c <install_libs+0x370>)
  507c50:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c54:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c58:	47a0      	blx	r4
  507c5a:	4b85      	ldr	r3, [pc, #532]	@ (507e70 <install_libs+0x374>)
  507c5c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c60:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c64:	47a0      	blx	r4
  507c66:	4b83      	ldr	r3, [pc, #524]	@ (507e74 <install_libs+0x378>)
  507c68:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c6c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c70:	47a0      	blx	r4
  507c72:	4b81      	ldr	r3, [pc, #516]	@ (507e78 <install_libs+0x37c>)
  507c74:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c78:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c7c:	47a0      	blx	r4
  507c7e:	4b7f      	ldr	r3, [pc, #508]	@ (507e7c <install_libs+0x380>)
  507c80:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c84:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c88:	47a0      	blx	r4
  507c8a:	4b7d      	ldr	r3, [pc, #500]	@ (507e80 <install_libs+0x384>)
  507c8c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c90:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c94:	47a0      	blx	r4
  507c96:	4b7b      	ldr	r3, [pc, #492]	@ (507e84 <install_libs+0x388>)
  507c98:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c9c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ca0:	47a0      	blx	r4
  507ca2:	4b79      	ldr	r3, [pc, #484]	@ (507e88 <install_libs+0x38c>)
  507ca4:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ca8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507cac:	47a0      	blx	r4
  507cae:	4b77      	ldr	r3, [pc, #476]	@ (507e8c <install_libs+0x390>)
  507cb0:	e9d3 0100 	ldrd	r0, r1, [r3]
  507cb4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507cb8:	47a0      	blx	r4
  507cba:	4b75      	ldr	r3, [pc, #468]	@ (507e90 <install_libs+0x394>)
  507cbc:	e9d3 0100 	ldrd	r0, r1, [r3]
  507cc0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507cc4:	47a0      	blx	r4
  507cc6:	4b73      	ldr	r3, [pc, #460]	@ (507e94 <install_libs+0x398>)
  507cc8:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ccc:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507cd0:	47a0      	blx	r4
  507cd2:	4b71      	ldr	r3, [pc, #452]	@ (507e98 <install_libs+0x39c>)
  507cd4:	e9d3 0100 	ldrd	r0, r1, [r3]
  507cd8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507cdc:	47a0      	blx	r4
  507cde:	4b6f      	ldr	r3, [pc, #444]	@ (507e9c <install_libs+0x3a0>)
  507ce0:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ce4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ce8:	47a0      	blx	r4
  507cea:	4b6d      	ldr	r3, [pc, #436]	@ (507ea0 <install_libs+0x3a4>)
  507cec:	e9d3 0100 	ldrd	r0, r1, [r3]
  507cf0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507cf4:	47a0      	blx	r4
  507cf6:	4b6b      	ldr	r3, [pc, #428]	@ (507ea4 <install_libs+0x3a8>)
  507cf8:	e9d3 0100 	ldrd	r0, r1, [r3]
  507cfc:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d00:	47a0      	blx	r4
  507d02:	4b69      	ldr	r3, [pc, #420]	@ (507ea8 <install_libs+0x3ac>)
  507d04:	e9d3 0100 	ldrd	r0, r1, [r3]
  507d08:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d0c:	47a0      	blx	r4
  507d0e:	4b67      	ldr	r3, [pc, #412]	@ (507eac <install_libs+0x3b0>)
  507d10:	e9d3 0100 	ldrd	r0, r1, [r3]
  507d14:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d18:	47a0      	blx	r4
  507d1a:	4b65      	ldr	r3, [pc, #404]	@ (507eb0 <install_libs+0x3b4>)
  507d1c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507d20:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d24:	47a0      	blx	r4
  507d26:	4b63      	ldr	r3, [pc, #396]	@ (507eb4 <install_libs+0x3b8>)
  507d28:	e9d3 0100 	ldrd	r0, r1, [r3]
  507d2c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d30:	47a0      	blx	r4
  507d32:	4b61      	ldr	r3, [pc, #388]	@ (507eb8 <install_libs+0x3bc>)
  507d34:	e9d3 0100 	ldrd	r0, r1, [r3]
  507d38:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d3c:	47a0      	blx	r4
  507d3e:	4b5f      	ldr	r3, [pc, #380]	@ (507ebc <install_libs+0x3c0>)
  507d40:	e9d3 0100 	ldrd	r0, r1, [r3]
  507d44:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d48:	47a0      	blx	r4
  507d4a:	4b5d      	ldr	r3, [pc, #372]	@ (507ec0 <install_libs+0x3c4>)
  507d4c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507d50:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d54:	47a0      	blx	r4
  507d56:	4b5b      	ldr	r3, [pc, #364]	@ (507ec4 <install_libs+0x3c8>)
  507d58:	e9d3 0100 	ldrd	r0, r1, [r3]
  507d5c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d60:	47a0      	blx	r4
  507d62:	4b59      	ldr	r3, [pc, #356]	@ (507ec8 <install_libs+0x3cc>)
  507d64:	4798      	blx	r3
  507d66:	4b59      	ldr	r3, [pc, #356]	@ (507ecc <install_libs+0x3d0>)
  507d68:	4798      	blx	r3
  507d6a:	4b59      	ldr	r3, [pc, #356]	@ (507ed0 <install_libs+0x3d4>)
  507d6c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507d70:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d74:	47a0      	blx	r4
  507d76:	4b57      	ldr	r3, [pc, #348]	@ (507ed4 <install_libs+0x3d8>)
  507d78:	e9d3 0100 	ldrd	r0, r1, [r3]
  507d7c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d80:	47a0      	blx	r4
  507d82:	4b55      	ldr	r3, [pc, #340]	@ (507ed8 <install_libs+0x3dc>)
  507d84:	e9d3 0100 	ldrd	r0, r1, [r3]
  507d88:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d8c:	47a0      	blx	r4
  507d8e:	4b53      	ldr	r3, [pc, #332]	@ (507edc <install_libs+0x3e0>)
  507d90:	e9d3 0100 	ldrd	r0, r1, [r3]
  507d94:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507d98:	47a0      	blx	r4
  507d9a:	4b51      	ldr	r3, [pc, #324]	@ (507ee0 <install_libs+0x3e4>)
  507d9c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507da0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507da4:	47a0      	blx	r4
  507da6:	4b4f      	ldr	r3, [pc, #316]	@ (507ee4 <install_libs+0x3e8>)
  507da8:	e9d3 0100 	ldrd	r0, r1, [r3]
  507dac:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507db0:	47a0      	blx	r4
  507db2:	4b4d      	ldr	r3, [pc, #308]	@ (507ee8 <install_libs+0x3ec>)
  507db4:	e9d3 0100 	ldrd	r0, r1, [r3]
  507db8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507dbc:	47a0      	blx	r4
  507dbe:	4b4b      	ldr	r3, [pc, #300]	@ (507eec <install_libs+0x3f0>)
  507dc0:	e9d3 0100 	ldrd	r0, r1, [r3]
  507dc4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507dc8:	47a0      	blx	r4
  507dca:	4b49      	ldr	r3, [pc, #292]	@ (507ef0 <install_libs+0x3f4>)
  507dcc:	e9d3 0100 	ldrd	r0, r1, [r3]
  507dd0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507dd4:	47a0      	blx	r4
  507dd6:	4b47      	ldr	r3, [pc, #284]	@ (507ef4 <install_libs+0x3f8>)
  507dd8:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ddc:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507de0:	47a8      	blx	r5
  507de2:	4b45      	ldr	r3, [pc, #276]	@ (507ef8 <install_libs+0x3fc>)
  507de4:	e9d3 0100 	ldrd	r0, r1, [r3]
  507de8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507dec:	47a0      	blx	r4
  507dee:	e085      	b.n	507efc <install_libs+0x400>
  507df0:	00508545 	.word	0x00508545
  507df4:	0000cfd1 	.word	0x0000cfd1
  507df8:	0000cff9 	.word	0x0000cff9
  507dfc:	002103b0 	.word	0x002103b0
  507e00:	0050854d 	.word	0x0050854d
  507e04:	002103b8 	.word	0x002103b8
  507e08:	002103c0 	.word	0x002103c0
  507e0c:	002103d0 	.word	0x002103d0
  507e10:	002103c8 	.word	0x002103c8
  507e14:	002103d8 	.word	0x002103d8
  507e18:	002103f0 	.word	0x002103f0
  507e1c:	002103e0 	.word	0x002103e0
  507e20:	002103e8 	.word	0x002103e8
  507e24:	002103f8 	.word	0x002103f8
  507e28:	00210400 	.word	0x00210400
  507e2c:	00210408 	.word	0x00210408
  507e30:	00210410 	.word	0x00210410
  507e34:	00210418 	.word	0x00210418
  507e38:	00210420 	.word	0x00210420
  507e3c:	00210430 	.word	0x00210430
  507e40:	00210428 	.word	0x00210428
  507e44:	00210438 	.word	0x00210438
  507e48:	00210440 	.word	0x00210440
  507e4c:	00210450 	.word	0x00210450
  507e50:	00210448 	.word	0x00210448
  507e54:	00210458 	.word	0x00210458
  507e58:	00210460 	.word	0x00210460
  507e5c:	00210468 	.word	0x00210468
  507e60:	00210470 	.word	0x00210470
  507e64:	00210478 	.word	0x00210478
  507e68:	002104a0 	.word	0x002104a0
  507e6c:	00210490 	.word	0x00210490
  507e70:	002104a8 	.word	0x002104a8
  507e74:	00210480 	.word	0x00210480
  507e78:	00210488 	.word	0x00210488
  507e7c:	002104b0 	.word	0x002104b0
  507e80:	00210498 	.word	0x00210498
  507e84:	002104b8 	.word	0x002104b8
  507e88:	002104c0 	.word	0x002104c0
  507e8c:	002104d0 	.word	0x002104d0
  507e90:	002104c8 	.word	0x002104c8
  507e94:	002104d8 	.word	0x002104d8
  507e98:	002104e8 	.word	0x002104e8
  507e9c:	002104e0 	.word	0x002104e0
  507ea0:	002104f8 	.word	0x002104f8
  507ea4:	002104f0 	.word	0x002104f0
  507ea8:	00210500 	.word	0x00210500
  507eac:	00210508 	.word	0x00210508
  507eb0:	00210510 	.word	0x00210510
  507eb4:	00210518 	.word	0x00210518
  507eb8:	00210528 	.word	0x00210528
  507ebc:	00210520 	.word	0x00210520
  507ec0:	00210530 	.word	0x00210530
  507ec4:	00210538 	.word	0x00210538
  507ec8:	00508631 	.word	0x00508631
  507ecc:	00508651 	.word	0x00508651
  507ed0:	00210670 	.word	0x00210670
  507ed4:	00210678 	.word	0x00210678
  507ed8:	00210680 	.word	0x00210680
  507edc:	00210688 	.word	0x00210688
  507ee0:	00210698 	.word	0x00210698
  507ee4:	00210690 	.word	0x00210690
  507ee8:	002106a8 	.word	0x002106a8
  507eec:	002106a0 	.word	0x002106a0
  507ef0:	002106b0 	.word	0x002106b0
  507ef4:	002106b8 	.word	0x002106b8
  507ef8:	002106c8 	.word	0x002106c8
  507efc:	4bbb      	ldr	r3, [pc, #748]	@ (5081ec <install_libs+0x6f0>)
  507efe:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f02:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f06:	47a0      	blx	r4
  507f08:	4bb9      	ldr	r3, [pc, #740]	@ (5081f0 <install_libs+0x6f4>)
  507f0a:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f0e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f12:	47a0      	blx	r4
  507f14:	4bb7      	ldr	r3, [pc, #732]	@ (5081f4 <install_libs+0x6f8>)
  507f16:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f1a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f1e:	47a0      	blx	r4
  507f20:	4bb5      	ldr	r3, [pc, #724]	@ (5081f8 <install_libs+0x6fc>)
  507f22:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f26:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f2a:	47a0      	blx	r4
  507f2c:	4bb3      	ldr	r3, [pc, #716]	@ (5081fc <install_libs+0x700>)
  507f2e:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f32:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f36:	47a0      	blx	r4
  507f38:	4bb1      	ldr	r3, [pc, #708]	@ (508200 <install_libs+0x704>)
  507f3a:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f3e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f42:	47a0      	blx	r4
  507f44:	4baf      	ldr	r3, [pc, #700]	@ (508204 <install_libs+0x708>)
  507f46:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f4a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f4e:	47a0      	blx	r4
  507f50:	4bad      	ldr	r3, [pc, #692]	@ (508208 <install_libs+0x70c>)
  507f52:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f56:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f5a:	47a0      	blx	r4
  507f5c:	4bab      	ldr	r3, [pc, #684]	@ (50820c <install_libs+0x710>)
  507f5e:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f62:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f66:	47a0      	blx	r4
  507f68:	4ba9      	ldr	r3, [pc, #676]	@ (508210 <install_libs+0x714>)
  507f6a:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f6e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f72:	47a0      	blx	r4
  507f74:	4ba7      	ldr	r3, [pc, #668]	@ (508214 <install_libs+0x718>)
  507f76:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f7a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f7e:	47a0      	blx	r4
  507f80:	4ba5      	ldr	r3, [pc, #660]	@ (508218 <install_libs+0x71c>)
  507f82:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f86:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f8a:	47a0      	blx	r4
  507f8c:	4ba3      	ldr	r3, [pc, #652]	@ (50821c <install_libs+0x720>)
  507f8e:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f92:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f96:	47a0      	blx	r4
  507f98:	4ba1      	ldr	r3, [pc, #644]	@ (508220 <install_libs+0x724>)
  507f9a:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f9e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fa2:	47a0      	blx	r4
  507fa4:	4b9f      	ldr	r3, [pc, #636]	@ (508224 <install_libs+0x728>)
  507fa6:	e9d3 0100 	ldrd	r0, r1, [r3]
  507faa:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fae:	47a0      	blx	r4
  507fb0:	4b9d      	ldr	r3, [pc, #628]	@ (508228 <install_libs+0x72c>)
  507fb2:	e9d3 0100 	ldrd	r0, r1, [r3]
  507fb6:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fba:	47a0      	blx	r4
  507fbc:	4b9b      	ldr	r3, [pc, #620]	@ (50822c <install_libs+0x730>)
  507fbe:	e9d3 0100 	ldrd	r0, r1, [r3]
  507fc2:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fc6:	47a0      	blx	r4
  507fc8:	4b99      	ldr	r3, [pc, #612]	@ (508230 <install_libs+0x734>)
  507fca:	4798      	blx	r3
  507fcc:	4b99      	ldr	r3, [pc, #612]	@ (508234 <install_libs+0x738>)
  507fce:	e9d3 0100 	ldrd	r0, r1, [r3]
  507fd2:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fd6:	47a0      	blx	r4
  507fd8:	4b97      	ldr	r3, [pc, #604]	@ (508238 <install_libs+0x73c>)
  507fda:	e9d3 0100 	ldrd	r0, r1, [r3]
  507fde:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fe2:	47a0      	blx	r4
  507fe4:	4b95      	ldr	r3, [pc, #596]	@ (50823c <install_libs+0x740>)
  507fe6:	e9d3 0100 	ldrd	r0, r1, [r3]
  507fea:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fee:	47a0      	blx	r4
  507ff0:	4b93      	ldr	r3, [pc, #588]	@ (508240 <install_libs+0x744>)
  507ff2:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ff6:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ffa:	47a0      	blx	r4
  507ffc:	4b91      	ldr	r3, [pc, #580]	@ (508244 <install_libs+0x748>)
  507ffe:	e9d3 0100 	ldrd	r0, r1, [r3]
  508002:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508006:	47a0      	blx	r4
  508008:	4b8f      	ldr	r3, [pc, #572]	@ (508248 <install_libs+0x74c>)
  50800a:	e9d3 0100 	ldrd	r0, r1, [r3]
  50800e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508012:	47a0      	blx	r4
  508014:	4b8d      	ldr	r3, [pc, #564]	@ (50824c <install_libs+0x750>)
  508016:	e9d3 0100 	ldrd	r0, r1, [r3]
  50801a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50801e:	47a0      	blx	r4
  508020:	4b8b      	ldr	r3, [pc, #556]	@ (508250 <install_libs+0x754>)
  508022:	e9d3 0100 	ldrd	r0, r1, [r3]
  508026:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50802a:	47a0      	blx	r4
  50802c:	4b89      	ldr	r3, [pc, #548]	@ (508254 <install_libs+0x758>)
  50802e:	e9d3 0100 	ldrd	r0, r1, [r3]
  508032:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508036:	47a0      	blx	r4
  508038:	4b87      	ldr	r3, [pc, #540]	@ (508258 <install_libs+0x75c>)
  50803a:	e9d3 0100 	ldrd	r0, r1, [r3]
  50803e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508042:	47a0      	blx	r4
  508044:	4b85      	ldr	r3, [pc, #532]	@ (50825c <install_libs+0x760>)
  508046:	e9d3 0100 	ldrd	r0, r1, [r3]
  50804a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50804e:	47a0      	blx	r4
  508050:	4b83      	ldr	r3, [pc, #524]	@ (508260 <install_libs+0x764>)
  508052:	e9d3 0100 	ldrd	r0, r1, [r3]
  508056:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50805a:	47a0      	blx	r4
  50805c:	4b81      	ldr	r3, [pc, #516]	@ (508264 <install_libs+0x768>)
  50805e:	e9d3 0100 	ldrd	r0, r1, [r3]
  508062:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508066:	47a0      	blx	r4
  508068:	4b7f      	ldr	r3, [pc, #508]	@ (508268 <install_libs+0x76c>)
  50806a:	e9d3 0100 	ldrd	r0, r1, [r3]
  50806e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508072:	47a0      	blx	r4
  508074:	4b7d      	ldr	r3, [pc, #500]	@ (50826c <install_libs+0x770>)
  508076:	e9d3 0100 	ldrd	r0, r1, [r3]
  50807a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50807e:	47a0      	blx	r4
  508080:	4b7b      	ldr	r3, [pc, #492]	@ (508270 <install_libs+0x774>)
  508082:	e9d3 0100 	ldrd	r0, r1, [r3]
  508086:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50808a:	47a0      	blx	r4
  50808c:	4b79      	ldr	r3, [pc, #484]	@ (508274 <install_libs+0x778>)
  50808e:	e9d3 0100 	ldrd	r0, r1, [r3]
  508092:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508096:	47a0      	blx	r4
  508098:	4b77      	ldr	r3, [pc, #476]	@ (508278 <install_libs+0x77c>)
  50809a:	e9d3 0100 	ldrd	r0, r1, [r3]
  50809e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5080a2:	47a0      	blx	r4
  5080a4:	4b75      	ldr	r3, [pc, #468]	@ (50827c <install_libs+0x780>)
  5080a6:	e9d3 0100 	ldrd	r0, r1, [r3]
  5080aa:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5080ae:	47a0      	blx	r4
  5080b0:	4b73      	ldr	r3, [pc, #460]	@ (508280 <install_libs+0x784>)
  5080b2:	e9d3 0100 	ldrd	r0, r1, [r3]
  5080b6:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5080ba:	47a0      	blx	r4
  5080bc:	4b71      	ldr	r3, [pc, #452]	@ (508284 <install_libs+0x788>)
  5080be:	e9d3 0100 	ldrd	r0, r1, [r3]
  5080c2:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5080c6:	47a0      	blx	r4
  5080c8:	4b6f      	ldr	r3, [pc, #444]	@ (508288 <install_libs+0x78c>)
  5080ca:	e9d3 0100 	ldrd	r0, r1, [r3]
  5080ce:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5080d2:	47a0      	blx	r4
  5080d4:	4b6d      	ldr	r3, [pc, #436]	@ (50828c <install_libs+0x790>)
  5080d6:	e9d3 0100 	ldrd	r0, r1, [r3]
  5080da:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5080de:	47a0      	blx	r4
  5080e0:	4b6b      	ldr	r3, [pc, #428]	@ (508290 <install_libs+0x794>)
  5080e2:	4798      	blx	r3
  5080e4:	4b6b      	ldr	r3, [pc, #428]	@ (508294 <install_libs+0x798>)
  5080e6:	4798      	blx	r3
  5080e8:	4b6b      	ldr	r3, [pc, #428]	@ (508298 <install_libs+0x79c>)
  5080ea:	e9d3 0100 	ldrd	r0, r1, [r3]
  5080ee:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5080f2:	47a0      	blx	r4
  5080f4:	4b69      	ldr	r3, [pc, #420]	@ (50829c <install_libs+0x7a0>)
  5080f6:	e9d3 0100 	ldrd	r0, r1, [r3]
  5080fa:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5080fe:	47a0      	blx	r4
  508100:	4b67      	ldr	r3, [pc, #412]	@ (5082a0 <install_libs+0x7a4>)
  508102:	e9d3 0100 	ldrd	r0, r1, [r3]
  508106:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50810a:	47a8      	blx	r5
  50810c:	4b65      	ldr	r3, [pc, #404]	@ (5082a4 <install_libs+0x7a8>)
  50810e:	4798      	blx	r3
  508110:	4b65      	ldr	r3, [pc, #404]	@ (5082a8 <install_libs+0x7ac>)
  508112:	e9d3 0100 	ldrd	r0, r1, [r3]
  508116:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50811a:	47a0      	blx	r4
  50811c:	4b63      	ldr	r3, [pc, #396]	@ (5082ac <install_libs+0x7b0>)
  50811e:	e9d3 0100 	ldrd	r0, r1, [r3]
  508122:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508126:	47a0      	blx	r4
  508128:	4b61      	ldr	r3, [pc, #388]	@ (5082b0 <install_libs+0x7b4>)
  50812a:	e9d3 0100 	ldrd	r0, r1, [r3]
  50812e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508132:	47a0      	blx	r4
  508134:	4b5f      	ldr	r3, [pc, #380]	@ (5082b4 <install_libs+0x7b8>)
  508136:	e9d3 0100 	ldrd	r0, r1, [r3]
  50813a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50813e:	47a0      	blx	r4
  508140:	4b5d      	ldr	r3, [pc, #372]	@ (5082b8 <install_libs+0x7bc>)
  508142:	4798      	blx	r3
  508144:	4b5d      	ldr	r3, [pc, #372]	@ (5082bc <install_libs+0x7c0>)
  508146:	4798      	blx	r3
  508148:	4b5d      	ldr	r3, [pc, #372]	@ (5082c0 <install_libs+0x7c4>)
  50814a:	e9d3 0100 	ldrd	r0, r1, [r3]
  50814e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508152:	47a0      	blx	r4
  508154:	4b5b      	ldr	r3, [pc, #364]	@ (5082c4 <install_libs+0x7c8>)
  508156:	e9d3 0100 	ldrd	r0, r1, [r3]
  50815a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50815e:	47a0      	blx	r4
  508160:	4b59      	ldr	r3, [pc, #356]	@ (5082c8 <install_libs+0x7cc>)
  508162:	e9d3 0100 	ldrd	r0, r1, [r3]
  508166:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50816a:	47a0      	blx	r4
  50816c:	4b57      	ldr	r3, [pc, #348]	@ (5082cc <install_libs+0x7d0>)
  50816e:	e9d3 0100 	ldrd	r0, r1, [r3]
  508172:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508176:	47a0      	blx	r4
  508178:	4b55      	ldr	r3, [pc, #340]	@ (5082d0 <install_libs+0x7d4>)
  50817a:	e9d3 0100 	ldrd	r0, r1, [r3]
  50817e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508182:	47a0      	blx	r4
  508184:	4b53      	ldr	r3, [pc, #332]	@ (5082d4 <install_libs+0x7d8>)
  508186:	e9d3 0100 	ldrd	r0, r1, [r3]
  50818a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50818e:	47a0      	blx	r4
  508190:	4b51      	ldr	r3, [pc, #324]	@ (5082d8 <install_libs+0x7dc>)
  508192:	e9d3 0100 	ldrd	r0, r1, [r3]
  508196:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50819a:	47a0      	blx	r4
  50819c:	4b4f      	ldr	r3, [pc, #316]	@ (5082dc <install_libs+0x7e0>)
  50819e:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081a2:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5081a6:	47a0      	blx	r4
  5081a8:	4b4d      	ldr	r3, [pc, #308]	@ (5082e0 <install_libs+0x7e4>)
  5081aa:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081ae:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5081b2:	47a0      	blx	r4
  5081b4:	4b4b      	ldr	r3, [pc, #300]	@ (5082e4 <install_libs+0x7e8>)
  5081b6:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081ba:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5081be:	47a0      	blx	r4
  5081c0:	4b49      	ldr	r3, [pc, #292]	@ (5082e8 <install_libs+0x7ec>)
  5081c2:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081c6:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5081ca:	47a0      	blx	r4
  5081cc:	4b47      	ldr	r3, [pc, #284]	@ (5082ec <install_libs+0x7f0>)
  5081ce:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081d2:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5081d6:	47a0      	blx	r4
  5081d8:	4b45      	ldr	r3, [pc, #276]	@ (5082f0 <install_libs+0x7f4>)
  5081da:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081de:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5081e2:	47a0      	blx	r4
  5081e4:	4b43      	ldr	r3, [pc, #268]	@ (5082f4 <install_libs+0x7f8>)
  5081e6:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081ea:	e085      	b.n	5082f8 <install_libs+0x7fc>
  5081ec:	002106d0 	.word	0x002106d0
  5081f0:	002106d8 	.word	0x002106d8
  5081f4:	002106c0 	.word	0x002106c0
  5081f8:	002106e0 	.word	0x002106e0
  5081fc:	002106e8 	.word	0x002106e8
  508200:	002106f0 	.word	0x002106f0
  508204:	00210700 	.word	0x00210700
  508208:	002106f8 	.word	0x002106f8
  50820c:	00210708 	.word	0x00210708
  508210:	00210710 	.word	0x00210710
  508214:	00210718 	.word	0x00210718
  508218:	00210720 	.word	0x00210720
  50821c:	00210728 	.word	0x00210728
  508220:	00210740 	.word	0x00210740
  508224:	00210730 	.word	0x00210730
  508228:	00210738 	.word	0x00210738
  50822c:	00210748 	.word	0x00210748
  508230:	00508669 	.word	0x00508669
  508234:	00210758 	.word	0x00210758
  508238:	00210750 	.word	0x00210750
  50823c:	00210760 	.word	0x00210760
  508240:	00210770 	.word	0x00210770
  508244:	00210768 	.word	0x00210768
  508248:	00210778 	.word	0x00210778
  50824c:	00210788 	.word	0x00210788
  508250:	00210780 	.word	0x00210780
  508254:	00210790 	.word	0x00210790
  508258:	002107a0 	.word	0x002107a0
  50825c:	00210798 	.word	0x00210798
  508260:	002107a8 	.word	0x002107a8
  508264:	002107b0 	.word	0x002107b0
  508268:	002107b8 	.word	0x002107b8
  50826c:	002107c8 	.word	0x002107c8
  508270:	002107c0 	.word	0x002107c0
  508274:	002107d0 	.word	0x002107d0
  508278:	002107d8 	.word	0x002107d8
  50827c:	002107e0 	.word	0x002107e0
  508280:	002107e8 	.word	0x002107e8
  508284:	002107f0 	.word	0x002107f0
  508288:	002107f8 	.word	0x002107f8
  50828c:	00210800 	.word	0x00210800
  508290:	0050867d 	.word	0x0050867d
  508294:	00508691 	.word	0x00508691
  508298:	00210808 	.word	0x00210808
  50829c:	00210810 	.word	0x00210810
  5082a0:	00210818 	.word	0x00210818
  5082a4:	005086a9 	.word	0x005086a9
  5082a8:	00210820 	.word	0x00210820
  5082ac:	00210828 	.word	0x00210828
  5082b0:	00210830 	.word	0x00210830
  5082b4:	00210838 	.word	0x00210838
  5082b8:	005086c5 	.word	0x005086c5
  5082bc:	00508585 	.word	0x00508585
  5082c0:	00210540 	.word	0x00210540
  5082c4:	00210548 	.word	0x00210548
  5082c8:	00210550 	.word	0x00210550
  5082cc:	00210558 	.word	0x00210558
  5082d0:	00210560 	.word	0x00210560
  5082d4:	00210568 	.word	0x00210568
  5082d8:	00210570 	.word	0x00210570
  5082dc:	00210580 	.word	0x00210580
  5082e0:	00210578 	.word	0x00210578
  5082e4:	00210588 	.word	0x00210588
  5082e8:	00210598 	.word	0x00210598
  5082ec:	00210590 	.word	0x00210590
  5082f0:	002105b0 	.word	0x002105b0
  5082f4:	002105a0 	.word	0x002105a0
  5082f8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5082fc:	47a0      	blx	r4
  5082fe:	4b49      	ldr	r3, [pc, #292]	@ (508424 <install_libs+0x928>)
  508300:	e9d3 0100 	ldrd	r0, r1, [r3]
  508304:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508308:	47a0      	blx	r4
  50830a:	4b47      	ldr	r3, [pc, #284]	@ (508428 <install_libs+0x92c>)
  50830c:	e9d3 0100 	ldrd	r0, r1, [r3]
  508310:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508314:	47a0      	blx	r4
  508316:	4b45      	ldr	r3, [pc, #276]	@ (50842c <install_libs+0x930>)
  508318:	e9d3 0100 	ldrd	r0, r1, [r3]
  50831c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508320:	47a0      	blx	r4
  508322:	4b43      	ldr	r3, [pc, #268]	@ (508430 <install_libs+0x934>)
  508324:	e9d3 0100 	ldrd	r0, r1, [r3]
  508328:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50832c:	47a0      	blx	r4
  50832e:	4b41      	ldr	r3, [pc, #260]	@ (508434 <install_libs+0x938>)
  508330:	e9d3 0100 	ldrd	r0, r1, [r3]
  508334:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508338:	47a0      	blx	r4
  50833a:	4b3f      	ldr	r3, [pc, #252]	@ (508438 <install_libs+0x93c>)
  50833c:	e9d3 0100 	ldrd	r0, r1, [r3]
  508340:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508344:	47a0      	blx	r4
  508346:	4b3d      	ldr	r3, [pc, #244]	@ (50843c <install_libs+0x940>)
  508348:	e9d3 0100 	ldrd	r0, r1, [r3]
  50834c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508350:	47a0      	blx	r4
  508352:	4b3b      	ldr	r3, [pc, #236]	@ (508440 <install_libs+0x944>)
  508354:	e9d3 0100 	ldrd	r0, r1, [r3]
  508358:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50835c:	47a0      	blx	r4
  50835e:	4b39      	ldr	r3, [pc, #228]	@ (508444 <install_libs+0x948>)
  508360:	e9d3 0100 	ldrd	r0, r1, [r3]
  508364:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508368:	47a0      	blx	r4
  50836a:	4b37      	ldr	r3, [pc, #220]	@ (508448 <install_libs+0x94c>)
  50836c:	e9d3 0100 	ldrd	r0, r1, [r3]
  508370:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508374:	47a0      	blx	r4
  508376:	4b35      	ldr	r3, [pc, #212]	@ (50844c <install_libs+0x950>)
  508378:	e9d3 0100 	ldrd	r0, r1, [r3]
  50837c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508380:	47a0      	blx	r4
  508382:	4b33      	ldr	r3, [pc, #204]	@ (508450 <install_libs+0x954>)
  508384:	e9d3 0100 	ldrd	r0, r1, [r3]
  508388:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50838c:	47a0      	blx	r4
  50838e:	4b31      	ldr	r3, [pc, #196]	@ (508454 <install_libs+0x958>)
  508390:	e9d3 0100 	ldrd	r0, r1, [r3]
  508394:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508398:	47a0      	blx	r4
  50839a:	4b2f      	ldr	r3, [pc, #188]	@ (508458 <install_libs+0x95c>)
  50839c:	e9d3 0100 	ldrd	r0, r1, [r3]
  5083a0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5083a4:	47a0      	blx	r4
  5083a6:	4b2d      	ldr	r3, [pc, #180]	@ (50845c <install_libs+0x960>)
  5083a8:	e9d3 0100 	ldrd	r0, r1, [r3]
  5083ac:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5083b0:	47a0      	blx	r4
  5083b2:	4b2b      	ldr	r3, [pc, #172]	@ (508460 <install_libs+0x964>)
  5083b4:	e9d3 0100 	ldrd	r0, r1, [r3]
  5083b8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5083bc:	47a0      	blx	r4
  5083be:	4b29      	ldr	r3, [pc, #164]	@ (508464 <install_libs+0x968>)
  5083c0:	e9d3 0100 	ldrd	r0, r1, [r3]
  5083c4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5083c8:	47a0      	blx	r4
  5083ca:	4b27      	ldr	r3, [pc, #156]	@ (508468 <install_libs+0x96c>)
  5083cc:	e9d3 0100 	ldrd	r0, r1, [r3]
  5083d0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5083d4:	47a0      	blx	r4
  5083d6:	4b25      	ldr	r3, [pc, #148]	@ (50846c <install_libs+0x970>)
  5083d8:	e9d3 0100 	ldrd	r0, r1, [r3]
  5083dc:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5083e0:	47a0      	blx	r4
  5083e2:	4b23      	ldr	r3, [pc, #140]	@ (508470 <install_libs+0x974>)
  5083e4:	e9d3 0100 	ldrd	r0, r1, [r3]
  5083e8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5083ec:	47a0      	blx	r4
  5083ee:	4b21      	ldr	r3, [pc, #132]	@ (508474 <install_libs+0x978>)
  5083f0:	e9d3 0100 	ldrd	r0, r1, [r3]
  5083f4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5083f8:	47a0      	blx	r4
  5083fa:	4b1f      	ldr	r3, [pc, #124]	@ (508478 <install_libs+0x97c>)
  5083fc:	e9d3 0100 	ldrd	r0, r1, [r3]
  508400:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508404:	47a0      	blx	r4
  508406:	4b1d      	ldr	r3, [pc, #116]	@ (50847c <install_libs+0x980>)
  508408:	e9d3 0100 	ldrd	r0, r1, [r3]
  50840c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508410:	47a0      	blx	r4
  508412:	4b1b      	ldr	r3, [pc, #108]	@ (508480 <install_libs+0x984>)
  508414:	e9d3 0100 	ldrd	r0, r1, [r3]
  508418:	4623      	mov	r3, r4
  50841a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50841e:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  508422:	4718      	bx	r3
  508424:	002105a8 	.word	0x002105a8
  508428:	002105b8 	.word	0x002105b8
  50842c:	002105c0 	.word	0x002105c0
  508430:	002105c8 	.word	0x002105c8
  508434:	002105d0 	.word	0x002105d0
  508438:	002105d8 	.word	0x002105d8
  50843c:	002105e0 	.word	0x002105e0
  508440:	002105f0 	.word	0x002105f0
  508444:	002105e8 	.word	0x002105e8
  508448:	002105f8 	.word	0x002105f8
  50844c:	00210620 	.word	0x00210620
  508450:	00210618 	.word	0x00210618
  508454:	00210610 	.word	0x00210610
  508458:	00210600 	.word	0x00210600
  50845c:	00210608 	.word	0x00210608
  508460:	00210628 	.word	0x00210628
  508464:	00210640 	.word	0x00210640
  508468:	00210648 	.word	0x00210648
  50846c:	00210630 	.word	0x00210630
  508470:	00210638 	.word	0x00210638
  508474:	00210658 	.word	0x00210658
  508478:	00210650 	.word	0x00210650
  50847c:	00210660 	.word	0x00210660
  508480:	00210668 	.word	0x00210668

00508484 <wiced_pre_init>:
  508484:	4770      	bx	lr
	...

00508488 <wiced_platform_init>:
  508488:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  50848a:	4b23      	ldr	r3, [pc, #140]	@ (508518 <wiced_platform_init+0x90>)
  50848c:	4c23      	ldr	r4, [pc, #140]	@ (50851c <wiced_platform_init+0x94>)
  50848e:	4e24      	ldr	r6, [pc, #144]	@ (508520 <wiced_platform_init+0x98>)
  508490:	4f24      	ldr	r7, [pc, #144]	@ (508524 <wiced_platform_init+0x9c>)
  508492:	4798      	blx	r3
  508494:	2500      	movs	r5, #0
  508496:	6833      	ldr	r3, [r6, #0]
  508498:	42ab      	cmp	r3, r5
  50849a:	f104 0402 	add.w	r4, r4, #2
  50849e:	d81b      	bhi.n	5084d8 <wiced_platform_init+0x50>
  5084a0:	4c21      	ldr	r4, [pc, #132]	@ (508528 <wiced_platform_init+0xa0>)
  5084a2:	4e22      	ldr	r6, [pc, #136]	@ (50852c <wiced_platform_init+0xa4>)
  5084a4:	4f22      	ldr	r7, [pc, #136]	@ (508530 <wiced_platform_init+0xa8>)
  5084a6:	2500      	movs	r5, #0
  5084a8:	6833      	ldr	r3, [r6, #0]
  5084aa:	42ab      	cmp	r3, r5
  5084ac:	f104 040c 	add.w	r4, r4, #12
  5084b0:	d819      	bhi.n	5084e6 <wiced_platform_init+0x5e>
  5084b2:	4c20      	ldr	r4, [pc, #128]	@ (508534 <wiced_platform_init+0xac>)
  5084b4:	4e20      	ldr	r6, [pc, #128]	@ (508538 <wiced_platform_init+0xb0>)
  5084b6:	4f1e      	ldr	r7, [pc, #120]	@ (508530 <wiced_platform_init+0xa8>)
  5084b8:	2500      	movs	r5, #0
  5084ba:	6833      	ldr	r3, [r6, #0]
  5084bc:	42ab      	cmp	r3, r5
  5084be:	f104 0410 	add.w	r4, r4, #16
  5084c2:	d818      	bhi.n	5084f6 <wiced_platform_init+0x6e>
  5084c4:	4c1d      	ldr	r4, [pc, #116]	@ (50853c <wiced_platform_init+0xb4>)
  5084c6:	4e1e      	ldr	r6, [pc, #120]	@ (508540 <wiced_platform_init+0xb8>)
  5084c8:	4f19      	ldr	r7, [pc, #100]	@ (508530 <wiced_platform_init+0xa8>)
  5084ca:	2500      	movs	r5, #0
  5084cc:	6833      	ldr	r3, [r6, #0]
  5084ce:	42ab      	cmp	r3, r5
  5084d0:	f104 040c 	add.w	r4, r4, #12
  5084d4:	d817      	bhi.n	508506 <wiced_platform_init+0x7e>
  5084d6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  5084d8:	f814 1c01 	ldrb.w	r1, [r4, #-1]
  5084dc:	f814 0c02 	ldrb.w	r0, [r4, #-2]
  5084e0:	47b8      	blx	r7
  5084e2:	3501      	adds	r5, #1
  5084e4:	e7d7      	b.n	508496 <wiced_platform_init+0xe>
  5084e6:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  5084ea:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  5084ee:	7818      	ldrb	r0, [r3, #0]
  5084f0:	47b8      	blx	r7
  5084f2:	3501      	adds	r5, #1
  5084f4:	e7d8      	b.n	5084a8 <wiced_platform_init+0x20>
  5084f6:	f854 3c10 	ldr.w	r3, [r4, #-16]
  5084fa:	e954 1203 	ldrd	r1, r2, [r4, #-12]
  5084fe:	7818      	ldrb	r0, [r3, #0]
  508500:	47b8      	blx	r7
  508502:	3501      	adds	r5, #1
  508504:	e7d9      	b.n	5084ba <wiced_platform_init+0x32>
  508506:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  50850a:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  50850e:	7818      	ldrb	r0, [r3, #0]
  508510:	47b8      	blx	r7
  508512:	3501      	adds	r5, #1
  508514:	e7da      	b.n	5084cc <wiced_platform_init+0x44>
  508516:	bf00      	nop
  508518:	000834dd 	.word	0x000834dd
  50851c:	00508dd4 	.word	0x00508dd4
  508520:	00508dd0 	.word	0x00508dd0
  508524:	00083471 	.word	0x00083471
  508528:	00508dd0 	.word	0x00508dd0
  50852c:	00508dcc 	.word	0x00508dcc
  508530:	00083271 	.word	0x00083271
  508534:	00508dbc 	.word	0x00508dbc
  508538:	00508db8 	.word	0x00508db8
  50853c:	00508dac 	.word	0x00508dac
  508540:	00508da8 	.word	0x00508da8

00508544 <adva_lib_init>:
  508544:	201b      	movs	r0, #27
  508546:	f568 b8b7 	b.w	2706b8 <patch_lib_setEnabled>
	...

0050854c <bt_lib_init>:
  50854c:	b510      	push	{r4, lr}
  50854e:	2019      	movs	r0, #25
  508550:	f568 f8b2 	bl	2706b8 <patch_lib_setEnabled>
  508554:	4909      	ldr	r1, [pc, #36]	@ (50857c <bt_lib_init+0x30>)
  508556:	2002      	movs	r0, #2
  508558:	7008      	strb	r0, [r1, #0]
  50855a:	f7fa fba2 	bl	502ca2 <dhm_sco_apipe_len_patch_init>
  50855e:	f7f9 fdb1 	bl	5020c4 <lmulp_lcp_GetLcpInfo_patch_init>
  508562:	4907      	ldr	r1, [pc, #28]	@ (508580 <bt_lib_init+0x34>)
  508564:	201e      	movs	r0, #30
  508566:	7008      	strb	r0, [r1, #0]
  508568:	f7f9 ff69 	bl	50243e <bcs_coex_gci_patch_init>
  50856c:	f7f9 faec 	bl	501b48 <g_r_rc_cal_xtal_params_patch_init>
  508570:	f7f9 ff78 	bl	502464 <rfp_patch_init>
  508574:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  508578:	f7f9 bb13 	b.w	501ba2 <pmu_sds_patch_init>
  50857c:	00201c3e 	.word	0x00201c3e
  508580:	00205c1c 	.word	0x00205c1c

00508584 <certification_lib_init>:
  508584:	b510      	push	{r4, lr}
  508586:	2023      	movs	r0, #35	@ 0x23
  508588:	f568 f896 	bl	2706b8 <patch_lib_setEnabled>
  50858c:	4919      	ldr	r1, [pc, #100]	@ (5085f4 <certification_lib_init+0x70>)
  50858e:	4818      	ldr	r0, [pc, #96]	@ (5085f0 <certification_lib_init+0x6c>)
  508590:	4a1c      	ldr	r2, [pc, #112]	@ (508604 <certification_lib_init+0x80>)
  508592:	6008      	str	r0, [r1, #0]
  508594:	4819      	ldr	r0, [pc, #100]	@ (5085fc <certification_lib_init+0x78>)
  508596:	4918      	ldr	r1, [pc, #96]	@ (5085f8 <certification_lib_init+0x74>)
  508598:	6001      	str	r1, [r0, #0]
  50859a:	4919      	ldr	r1, [pc, #100]	@ (508600 <certification_lib_init+0x7c>)
  50859c:	6051      	str	r1, [r2, #4]
  50859e:	491a      	ldr	r1, [pc, #104]	@ (508608 <certification_lib_init+0x84>)
  5085a0:	6241      	str	r1, [r0, #36]	@ 0x24
  5085a2:	491a      	ldr	r1, [pc, #104]	@ (50860c <certification_lib_init+0x88>)
  5085a4:	880a      	ldrh	r2, [r1, #0]
  5085a6:	f042 0220 	orr.w	r2, r2, #32
  5085aa:	800a      	strh	r2, [r1, #0]
  5085ac:	4918      	ldr	r1, [pc, #96]	@ (508610 <certification_lib_init+0x8c>)
  5085ae:	f840 1c54 	str.w	r1, [r0, #-84]
  5085b2:	4918      	ldr	r1, [pc, #96]	@ (508614 <certification_lib_init+0x90>)
  5085b4:	680a      	ldr	r2, [r1, #0]
  5085b6:	f442 4200 	orr.w	r2, r2, #32768	@ 0x8000
  5085ba:	600a      	str	r2, [r1, #0]
  5085bc:	4916      	ldr	r1, [pc, #88]	@ (508618 <certification_lib_init+0x94>)
  5085be:	64c1      	str	r1, [r0, #76]	@ 0x4c
  5085c0:	4816      	ldr	r0, [pc, #88]	@ (50861c <certification_lib_init+0x98>)
  5085c2:	2160      	movs	r1, #96	@ 0x60
  5085c4:	f241 0210 	movw	r2, #4112	@ 0x1010
  5085c8:	6001      	str	r1, [r0, #0]
  5085ca:	4815      	ldr	r0, [pc, #84]	@ (508620 <certification_lib_init+0x9c>)
  5085cc:	7881      	ldrb	r1, [r0, #2]
  5085ce:	f021 0138 	bic.w	r1, r1, #56	@ 0x38
  5085d2:	3108      	adds	r1, #8
  5085d4:	7081      	strb	r1, [r0, #2]
  5085d6:	4913      	ldr	r1, [pc, #76]	@ (508624 <certification_lib_init+0xa0>)
  5085d8:	2000      	movs	r0, #0
  5085da:	7008      	strb	r0, [r1, #0]
  5085dc:	4812      	ldr	r0, [pc, #72]	@ (508628 <certification_lib_init+0xa4>)
  5085de:	6801      	ldr	r1, [r0, #0]
  5085e0:	4391      	bics	r1, r2
  5085e2:	6001      	str	r1, [r0, #0]
  5085e4:	4911      	ldr	r1, [pc, #68]	@ (50862c <certification_lib_init+0xa8>)
  5085e6:	f64f 70fa 	movw	r0, #65530	@ 0xfffa
  5085ea:	6008      	str	r0, [r1, #0]
  5085ec:	bd10      	pop	{r4, pc}
  5085ee:	0000      	.short	0x0000
  5085f0:	0050415d 	.word	0x0050415d
  5085f4:	002067ac 	.word	0x002067ac
  5085f8:	00503625 	.word	0x00503625
  5085fc:	00208130 	.word	0x00208130
  508600:	005037f9 	.word	0x005037f9
  508604:	00206d28 	.word	0x00206d28
  508608:	00503a41 	.word	0x00503a41
  50860c:	00201bb7 	.word	0x00201bb7
  508610:	00503dcd 	.word	0x00503dcd
  508614:	00201bc4 	.word	0x00201bc4
  508618:	00501fed 	.word	0x00501fed
  50861c:	00200d80 	.word	0x00200d80
  508620:	00205d3e 	.word	0x00205d3e
  508624:	002072bc 	.word	0x002072bc
  508628:	00202908 	.word	0x00202908
  50862c:	00205da8 	.word	0x00205da8

00508630 <common_lib_init>:
  508630:	b510      	push	{r4, lr}
  508632:	2017      	movs	r0, #23
  508634:	f568 f840 	bl	2706b8 <patch_lib_setEnabled>
  508638:	f7fc fb67 	bl	504d0a <postConfig_patch_OCF_init>
  50863c:	f7fc faee 	bl	504c1c <switch_pll_reset_signal_to_be_driven_by_crystal>
  508640:	f7fc faf2 	bl	504c28 <speed_up_xtal_32k_warm_up_time_patch>
  508644:	f7fc faf4 	bl	504c30 <set_default_pause_clock_value_to_4MHz_patch>
  508648:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  50864c:	f7fc baf4 	b.w	504c38 <set_SBC_default_max_audio_bitpool_patch_init>

00508650 <foundation_lib_init>:
  508650:	b510      	push	{r4, lr}
  508652:	2018      	movs	r0, #24
  508654:	f568 f830 	bl	2706b8 <patch_lib_setEnabled>
  508658:	f7fc fd09 	bl	50506e <pmu_epds_patch_init>
  50865c:	f7f9 faa1 	bl	501ba2 <pmu_sds_patch_init>
  508660:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  508664:	f7fc bc08 	b.w	504e78 <hid_off_sleep_patch_init>

00508668 <mpaf_lib_init>:
  508668:	b510      	push	{r4, lr}
  50866a:	201c      	movs	r0, #28
  50866c:	f568 f824 	bl	2706b8 <patch_lib_setEnabled>
  508670:	f7fd f961 	bl	505936 <avct_l2c_br_appl_hook_init>
  508674:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  508678:	f7fd ba31 	b.w	505ade <wiced_lite_host_configure_exit_hook_init>

0050867c <special_hw_lib_init>:
  50867c:	b510      	push	{r4, lr}
  50867e:	201a      	movs	r0, #26
  508680:	f568 f81a 	bl	2706b8 <patch_lib_setEnabled>
  508684:	f7fe fd8c 	bl	5071a0 <tca_patch_init>
  508688:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  50868c:	f508 bc9d 	b.w	210fca <rfm_Radio_patch_init>

00508690 <wiced_blurtooth_lib_init>:
  508690:	b510      	push	{r4, lr}
  508692:	2011      	movs	r0, #17
  508694:	f568 f810 	bl	2706b8 <patch_lib_setEnabled>
  508698:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  50869c:	4801      	ldr	r0, [pc, #4]	@ (5086a4 <wiced_blurtooth_lib_init+0x14>)
  50869e:	f7fd bc3d 	b.w	505f1c <wiced_bt_app_register_blurtooth_cb>
  5086a2:	0000      	.short	0x0000
  5086a4:	00505e71 	.word	0x00505e71

005086a8 <wiced_hal_lib_init>:
  5086a8:	b510      	push	{r4, lr}
  5086aa:	2012      	movs	r0, #18
  5086ac:	f568 f804 	bl	2706b8 <patch_lib_setEnabled>
  5086b0:	f7f9 fa83 	bl	501bba <micro_bcs_patch_init>
  5086b4:	f7fe f870 	bl	506798 <hci_uart_rts_cts_flow_control_init>
  5086b8:	f7fd fc0b 	bl	505ed2 <wiced_trans_send_indication_hook_init>
  5086bc:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  5086c0:	f7fd be2c 	b.w	50631c <wiced_hal_gpio_select_function_hook_init>

005086c4 <wiced_hci_lib_init>:
  5086c4:	b510      	push	{r4, lr}
  5086c6:	200b      	movs	r0, #11
  5086c8:	f567 fff6 	bl	2706b8 <patch_lib_setEnabled>
  5086cc:	4902      	ldr	r1, [pc, #8]	@ (5086d8 <wiced_hci_lib_init+0x14>)
  5086ce:	4801      	ldr	r0, [pc, #4]	@ (5086d4 <wiced_hci_lib_init+0x10>)
  5086d0:	6008      	str	r0, [r1, #0]
  5086d2:	bd10      	pop	{r4, pc}
  5086d4:	005067dd 	.word	0x005067dd
  5086d8:	0020f7a8 	.word	0x0020f7a8

005086dc <spar_crt_setup>:
  5086dc:	b513      	push	{r0, r1, r4, lr}
  5086de:	2307      	movs	r3, #7
  5086e0:	4915      	ldr	r1, [pc, #84]	@ (508738 <spar_crt_setup+0x5c>)
  5086e2:	f88d 3007 	strb.w	r3, [sp, #7]
  5086e6:	4b15      	ldr	r3, [pc, #84]	@ (50873c <spar_crt_setup+0x60>)
  5086e8:	4c15      	ldr	r4, [pc, #84]	@ (508740 <spar_crt_setup+0x64>)
  5086ea:	428b      	cmp	r3, r1
  5086ec:	d002      	beq.n	5086f4 <spar_crt_setup+0x18>
  5086ee:	4a15      	ldr	r2, [pc, #84]	@ (508744 <spar_crt_setup+0x68>)
  5086f0:	4618      	mov	r0, r3
  5086f2:	47a0      	blx	r4
  5086f4:	4a14      	ldr	r2, [pc, #80]	@ (508748 <spar_crt_setup+0x6c>)
  5086f6:	4b15      	ldr	r3, [pc, #84]	@ (50874c <spar_crt_setup+0x70>)
  5086f8:	4815      	ldr	r0, [pc, #84]	@ (508750 <spar_crt_setup+0x74>)
  5086fa:	2100      	movs	r1, #0
  5086fc:	4798      	blx	r3
  5086fe:	4b15      	ldr	r3, [pc, #84]	@ (508754 <spar_crt_setup+0x78>)
  508700:	4a15      	ldr	r2, [pc, #84]	@ (508758 <spar_crt_setup+0x7c>)
  508702:	f023 030f 	bic.w	r3, r3, #15
  508706:	6013      	str	r3, [r2, #0]
  508708:	4b14      	ldr	r3, [pc, #80]	@ (50875c <spar_crt_setup+0x80>)
  50870a:	4798      	blx	r3
  50870c:	b910      	cbnz	r0, 508714 <spar_crt_setup+0x38>
  50870e:	4b14      	ldr	r3, [pc, #80]	@ (508760 <spar_crt_setup+0x84>)
  508710:	4a14      	ldr	r2, [pc, #80]	@ (508764 <spar_crt_setup+0x88>)
  508712:	601a      	str	r2, [r3, #0]
  508714:	2201      	movs	r2, #1
  508716:	f10d 0107 	add.w	r1, sp, #7
  50871a:	4813      	ldr	r0, [pc, #76]	@ (508768 <spar_crt_setup+0x8c>)
  50871c:	47a0      	blx	r4
  50871e:	4b13      	ldr	r3, [pc, #76]	@ (50876c <spar_crt_setup+0x90>)
  508720:	4798      	blx	r3
  508722:	4813      	ldr	r0, [pc, #76]	@ (508770 <spar_crt_setup+0x94>)
  508724:	4b13      	ldr	r3, [pc, #76]	@ (508774 <spar_crt_setup+0x98>)
  508726:	4798      	blx	r3
  508728:	4b13      	ldr	r3, [pc, #76]	@ (508778 <spar_crt_setup+0x9c>)
  50872a:	4798      	blx	r3
  50872c:	4b13      	ldr	r3, [pc, #76]	@ (50877c <spar_crt_setup+0xa0>)
  50872e:	4a14      	ldr	r2, [pc, #80]	@ (508780 <spar_crt_setup+0xa4>)
  508730:	601a      	str	r2, [r3, #0]
  508732:	b002      	add	sp, #8
  508734:	bd10      	pop	{r4, pc}
  508736:	bf00      	nop
  508738:	00210060 	.word	0x00210060
  50873c:	00210060 	.word	0x00210060
  508740:	00006d31 	.word	0x00006d31
  508744:	000007e0 	.word	0x000007e0
  508748:	0000011c 	.word	0x0000011c
  50874c:	00006d41 	.word	0x00006d41
  508750:	002111d0 	.word	0x002111d0
  508754:	0021130c 	.word	0x0021130c
  508758:	00200464 	.word	0x00200464
  50875c:	0007e6a5 	.word	0x0007e6a5
  508760:	00200be4 	.word	0x00200be4
  508764:	002031c0 	.word	0x002031c0
  508768:	00200bae 	.word	0x00200bae
  50876c:	00507afd 	.word	0x00507afd
  508770:	002100ac 	.word	0x002100ac
  508774:	00505b09 	.word	0x00505b09
  508778:	00508485 	.word	0x00508485
  50877c:	00206260 	.word	0x00206260
  508780:	00501481 	.word	0x00501481
  508784:	00000000 	.word	0x00000000

00508788 <___veneer>:
  508788:	4778      	bx	pc
  50878a:	e7fd      	b.n	508788 <___veneer>
  50878c:	e51ff004 			@ <UNDEFINED> instruction: e51ff004
	...

00508798 <app_mysvc_counter_client_char_config_len>:
  508798:	                                         ..

0050879a <app_mysvc_counter_len>:
  50879a:	                                         ..

0050879c <app_mysvc_led_len>:
  50879c:	                                         ..

0050879e <app_gap_appearance_len>:
  50879e:	                                         ..

005087a0 <app_gap_device_name_len>:
  5087a0:	                                         ..

005087a2 <app_gatt_db_ext_attr_tbl_size>:
  5087a2:	                                         ..

005087a4 <gatt_database_len>:
  5087a4:	                                         ..

005087a6 <gatt_database>:
  5087a6:	04020001 18002800 07020002 03022803     .....(.......(..
  5087b6:	032a0000 00020200 0200042a 02280307     ..*.....*.....(.
  5087c6:	2a010005 02020005 00062a01 28000402     ...*.....*.....(
  5087d6:	00071801 28001202 1554c383 893855c7     .......(..T..U8.
  5087e6:	a2464d2b 872b8cab 15020008 090e2803     +MF...+......(..
  5087f6:	e58a6400 f5e81f4c 444abbac 1d49e092     .d..L.....JD..I.
  508806:	8e000998 8a640010 e81f4ce5 4abbacf5     ......d..L.....J
  508816:	49e09244 000a981d 28031502 ec000b12     D..I.......(....
  508826:	bc5c9203 3ba60120 fb286f41 0b26027b     ..\. ..;Ao(.{.&.
  508836:	ec109200 bc5c9203 3ba60120 fb286f41     ......\. ..;Ao(.
  508846:	0c26027b 00025e00                        {.&..^...)

00508850 <transport_cfg>:
  508850:	c2000000 00000001 00000000 00000000     ................
	...

00508878 <wiced_bt_cfg_buf_pools>:
  508878:	000c0040 00060168 00060420 00000420     @...h... ... ...

00508888 <wiced_bt_cfg_settings>:
  508888:	0021009c 00000000 00000003 00120800     ..!.............
  508898:	08000000 00000012 00300060 08000005     ........`.0.....
  5088a8:	00050012 00300060 0800001e 001e0012     ....`.0.........
  5088b8:	00280018 02bc0000 00300007 001e0030     ..(.......0.0...
  5088c8:	04000400 0190000f 00300320 001e0030     ........ .0.0...
  5088d8:	00a000a0 0800001e 00000800 01000200     ................
  5088e8:	02050200 00000000 00000000 00000000     ................
  5088f8:	03840405 00000c00                       ........

00508900 <CSWTCH.1>:
  508900:	005099c3 005099d3 005099e4 00509a04     ..P...P...P...P.
  508910:	00509a18 00509a3a 00509a57 00509a6f     ..P.:.P.W.P.o.P.
  508920:	00509a8d 00509abc 00509aec 00509b18     ..P...P...P...P.
  508930:	00509b31 00509b4b 00509b64 00509b7c     1.P.K.P.d.P.|.P.
  508940:	00509b95 00509bba 00509bda 00509c01     ..P...P...P...P.
  508950:	00509c29 00509c4c 00509c70 00509c8f     ).P.L.P.p.P...P.
  508960:	00509cb0 00509cd4 00509cfb 00509d26     ..P...P...P.&.P.
  508970:	00509d3c 00509d55 00509d74 00509d92     <.P.U.P.t.P...P.
  508980:	00509db2                                ..P.

00508984 <CSWTCH.3>:
  508984:	005098c2 005098d5 005098f2 0050990e     ..P...P...P...P.
  508994:	0050992d 0050994b 00509967 00509982     -.P.K.P.g.P...P.
  5089a4:	005099a3                                ..P.

005089a8 <CSWTCH.6>:
  5089a8:	00509499 005094af 005094cc 005094ea     ..P...P...P...P.
  5089b8:	00509509 00509523 00509546 00509566     ..P.#.P.F.P.f.P.
  5089c8:	00509583 005095a5 005095c2 005095da     ..P...P...P...P.
  5089d8:	005095f1 0050960e 0050962d 00509648     ..P...P.-.P.H.P.
  5089e8:	00509667 00509688 005096a5 005096a5     g.P...P...P...P.
  5089f8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508a08:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508a18:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508a28:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508a38:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508a48:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508a58:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508a68:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508a78:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508a88:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508a98:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508aa8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508ab8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508ac8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508ad8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508ae8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508af8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508b08:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508b18:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508b28:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508b38:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508b48:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508b58:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508b68:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508b78:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508b88:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508b98:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508ba8:	005096b9 005096d4 005096f1 0050970b     ..P...P...P...P.
  508bb8:	00509721 00509734 00509748 00509762     !.P.4.P.H.P.b.P.
  508bc8:	00509782 00509798 005097b0 005097c3     ..P...P...P...P.
  508bd8:	005097dd 005097fb 0050981a 00509836     ..P...P...P.6.P.
  508be8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508bf8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508c08:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508c18:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508c28:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508c38:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508c48:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508c58:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508c68:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508c78:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508c88:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508c98:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508ca8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508cb8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508cc8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508cd8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508ce8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508cf8:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508d08:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508d18:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508d28:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508d38:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508d48:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508d58:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508d68:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508d78:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508d88:	005096a5 005096a5 005096a5 005096a5     ..P...P...P...P.
  508d98:	0050984e 0050986f 00509889 005098a7     N.P.o.P...P...P.

00508da8 <gpio_count>:
  508da8:	00000001                                ....

00508dac <platform_gpio>:
  508dac:	00508dd6 00000000 00000000              ..P.........

00508db8 <button_count>:
  508db8:	00000001                                ....

00508dbc <platform_button>:
  508dbc:	00508dd4 00000400 00000001 00000000     ..P.............

00508dcc <led_count>:
  508dcc:	00000000                                ....

00508dd0 <platform_gpio_pin_count>:
  508dd0:	00000008                                ....

00508dd4 <platform_gpio_pins>:
  508dd4:	00010000 00030002 001d001c 21252020     ............  %!

00508de4 <lmulp_lcpInfoPingRsp_patch>:
	...
  508dec:	0050214d 00000000                       M!P.....

00508df4 <lmulp_lcpInfoUnknownRsp_patch>:
	...
  508dfc:	0050212d 00000000                       -!P.....

00508e04 <LMULP_LcpInfoLengthsTable>:
  508e04:	1702080c 0201010d 01010909 18090206     ................
  508e14:	01010318 03030909 00000305 00000202     ................

00508e24 <gHandleLmpEncryptionModeReqPdu>:
  508e24:	0050266f 11000202                       o&P.....

00508e2c <gHandleLmpPauseEncryptionReq>:
  508e2c:	005026bb 11000202                       .&P.....

00508e34 <gHandleLmpPauseEncryptionAESReq>:
  508e34:	005025af 11000211                       .%P.....

00508e3c <gHandleLmpNotAcceptedPdu>:
  508e3c:	0050429f 06000003 5241570a 474e494e     .BP......WARNING
  508e4c:	61202121 6361206e 65766974 6d697420     !! an active tim
  508e5c:	61207265 64612074 73657264 78302073     er at address 0x
  508e6c:	69207825 65622073 20676e69 6e696572     %x is being rein
  508e7c:	61697469 657a696c                        itialized..

00508e87 <generated_br_key_auth_status_map>:
  508e87:	00010000 00010100 00010101 00000000     ................

00508e97 <generated_le_sc_key_auth_status_map>:
  508e97:	00010000 01010001 01010100 00010001     ................
  508ea7:	00000000 00010101                        .........

00508eb0 <generated_le_key_auth_status_map>:
  508eb0:	00010000 01000001 01010100 00010001     ................
  508ec0:	00000000 00010101 32302501 47002058     .........%02X .G
  508ed0:	20545441 6e6e6f63 20746365 203a6f74     ATT connect to: 
  508ee0:	20414442 202c4225 6e6e6f43 69746365     BDA %B, Connecti
  508ef0:	49206e6f 64252044 47000a0d 20545441     on ID %d...GATT 
  508f00:	63736964 656e6e6f 66207463 3a6d6f72     disconnect from:
  508f10:	41444220 2c422520 6e6f4320 7463656e      BDA %B, Connect
  508f20:	206e6f69 27204449 2c276425 61655220     ion ID '%d', Rea
  508f30:	206e6f73 27732527 4c000a0d 69204445     son '%s'...LED i
  508f40:	73252073 54000a0d 206e7275 20656874     s %s...Turn the 
  508f50:	2044454c 0a0d7325 74655300 676e6974     LED %s...Setting
  508f60:	746f6e20 20796669 25783028 2c783230      notify (0x%02x,
  508f70:	25783020 29783230 09000a0d 74697257      0x%02x)....Writ
  508f80:	43432065 76204443 65756c61 206f7420     e CCCD value to 
  508f90:	4152564e 000a0d4d 646e6553 20676e69     NVRAM...Sending 
  508fa0:	6e756f63 20726574 6e616863 6e206567     counter change n
  508fb0:	6669746f 74616369 206e6f69 29642528     otification (%d)
  508fc0:	52000a0d 766f6d65 6f682065 25207473     ...Remove host %
  508fd0:	72662042 62206d6f 65646e6f 65642064     B from bonded de
  508fe0:	65636976 73696c20 0a0d2074 6d655200     vice list ...Rem
  508ff0:	6465766f 76656420 20656369 6d6f7266     oved device from
  509000:	64646120 73736572 73657220 74756c6f      address resolut
  509010:	206e6f69 61746164 65736162 42000a0d     ion database...B
  509020:	69646e6f 6920676e 726f666e 6974616d     onding informati
  509030:	63206e6f 6f206e61 20796c6e 64206562     on can only be d
  509040:	74656c65 77206465 206e6568 63736964     eleted when disc
  509050:	656e6e6f 64657463 43000a0d 69666e6f     onnected...Confi
  509060:	74616d72 206e6f69 65636361 64657470     rmation accepted
  509070:	43000a0d 69666e6f 74616d72 206e6f69     ...Confirmation 
  509080:	656a6572 64657463 49000a0d 6c61766e     rejected...Inval
  509090:	49206469 7475706e 2a000a0d 202a2a2a     id Input...**** 
  5090a0:	20707041 72617453 2a2a2074 0d202a2a     App Start **** .
  5090b0:	6c42000a 6f746575 2068746f 616e614d     ..Bluetooth Mana
  5090c0:	656d6567 4520746e 746e6576 7830203a     gement Event: 0x
  5090d0:	25207825 000a0d73 61636f4c 6c42206c     %x %s...Local Bl
  5090e0:	6f746575 2068746f 69766544 41206563     uetooth Device A
  5090f0:	65726464 203a7373 5d42255b 09000a0d     ddress: [%B]....
  509100:	646e6f42 20676e69 6f666e69 756f6620     Bonding info fou
  509110:	6920646e 564e206e 2e4d4152 6e694c20     nd in NVRAM. Lin
  509120:	656b206b 64612079 20646564 61206f74     k key added to a
  509130:	65726464 72207373 6c6f7365 6f697475     ddress resolutio
  509140:	6164206e 61626174 0a0d6573 6f4e0900     n database....No
  509150:	6e6f6220 676e6964 666e6920 6f66206f      bonding info fo
  509160:	20646e75 4e206e69 4d415256 52000a0d     und in NVRAM...R
  509170:	746f6d65 44422065 00203a41 44434343     emote BDA: .CCCD
  509180:	4c00203a 206b6e69 7379654b 0d00203a     : .Link Keys: ..
  509190:	2a2a2a0a 2a2a2a2a 2a2a2a2a 2a2a2a2a     .***************
  5091a0:	2a2a2a2a 2a2a2a2a 0a0d2a2a 4e202a00     **********...* N
  5091b0:	52454d55 43204349 2045444f 3025203d     UMERIC CODE = %0
  5091c0:	2a206436 2a0a0d00 2a2a2a2a 2a2a2a2a     6d *...*********
  5091d0:	2a2a2a2a 2a2a2a2a 2a2a2a2a 2a2a2a2a     ****************
  5091e0:	0a0d0a0d 50202a00 73736572 22792220     .....* Press "y"
  5091f0:	20666920 20656874 626d756e 20737265      if the numbers 
  509200:	6374616d 70202c68 73736572 226e2220     match, press "n"
  509210:	20666920 79656874 206f6420 2e746f6e      if they do not.
  509220:	0a0d2a20 2a0a0d00 2a2a2a2a 2a2a2a2a      *.....*********
  509230:	2a2a2a2a 2a2a2a2a 0d2a2a2a 202a000a     ***********...* 
  509240:	53534150 2059454b 3025203d 2a206436     PASSKEY = %06d *
  509250:	2a0a0d00 2a2a2a2a 2a2a2a2a 2a2a2a2a     ...*************
  509260:	2a2a2a2a 0d2a2a2a 000a0d0a 74736552     *******.....Rest
  509270:	6465726f 76617320 43206465 20444343     ored saved CCCD 
  509280:	6f666e69 53000a0d 72756365 20797469     info...Security 
  509290:	75716552 20747365 696e6544 2d206465     Request Denied -
  5092a0:	746f6e20 206e6920 646e6f62 20676e69      not in bonding 
  5092b0:	65646f6d 09000a0d 646e6f42 20676e69     mode....Bonding 
  5092c0:	6f666e69 76617320 74206465 564e206f     info saved to NV
  5092d0:	204d4152 72204225 6c757365 25203a74     RAM %B result: %
  5092e0:	0d0d2064 564e006e 204d4152 74697257     d ..n.NVRAM Writ
  5092f0:	72452065 3a726f72 0d642520 694c000a     e Error: %d...Li
  509300:	6b206b6e 20737965 20657261 69617661     nk keys are avai
  509310:	6c62616c 000a0d65 636f4c09 49206c61     lable....Local I
  509320:	746e6564 20797469 2079654b 65766173     dentity Key save
  509330:	6f742064 52564e20 0d204d41 4909000a     d to NVRAM ....I
  509340:	746e6564 20797469 7379656b 756f6620     dentity keys fou
  509350:	6920646e 564e206e 3a4d4152 09000a0d     nd in NVRAM:....
  509360:	69206f4e 746e6564 20797469 7379656b     No identity keys
  509370:	756f6620 6920646e 564e206e 0d4d4152      found in NVRAM.
  509380:	6441000a 74726576 6d657369 20746e65     ..Advertisement 
  509390:	74617453 68432065 65676e61 7325203a     State Change: %s
  5093a0:	55000a0d 4f4e4b4e 425f4e57 56455f54     ...UNKNOWN_BT_EV
  5093b0:	00544e45 4e4b4e55 5f4e574f 45564441     ENT.UNKNOWN_ADVE
  5093c0:	4d5f5452 0045444f 54544147 4e4f435f     RT_MODE.GATT_CON
  5093d0:	4e555f4e 574f4e4b 4147004e 435f5454     N_UNKNOWN.GATT_C
  5093e0:	5f4e4e4f 5f43324c 4c494146 00455255     ONN_L2C_FAILURE.
  5093f0:	54544147 4e4f435f 49545f4e 554f454d     GATT_CONN_TIMEOU
  509400:	41470054 435f5454 5f4e4e4f 4d524554     T.GATT_CONN_TERM
  509410:	54414e49 45505f45 555f5245 00524553     INATE_PEER_USER.
  509420:	54544147 4e4f435f 45545f4e 4e494d52     GATT_CONN_TERMIN
  509430:	5f455441 41434f4c 4f485f4c 47005453     ATE_LOCAL_HOST.G
  509440:	5f545441 4e4e4f43 4941465f 53455f4c     ATT_CONN_FAIL_ES
  509450:	4c424154 00485349 54544147 4e4f435f     TABLISH.GATT_CON
  509460:	4d4c5f4e 49545f50 554f454d 41470054     N_LMP_TIMEOUT.GA
  509470:	435f5454 5f4e4e4f 434e4143 55004c45     TT_CONN_CANCEL.U
  509480:	4f4e4b4e 445f4e57 4f435349 43454e4e     NKNOWN_DISCONNEC
  509490:	45525f54 4e4f5341 43495700 425f4445     T_REASON.WICED_B
  5094a0:	41475f54 535f5454 45434355 57005353     T_GATT_SUCCESS.W
  5094b0:	44454349 5f54425f 54544147 564e495f     ICED_BT_GATT_INV
  5094c0:	44494c41 4e41485f 00454c44 45434957     ALID_HANDLE.WICE
  5094d0:	54425f44 5441475f 45525f54 4e5f4441     D_BT_GATT_READ_N
  5094e0:	505f544f 494d5245 49570054 5f444543     OT_PERMIT.WICED_
  5094f0:	475f5442 5f545441 54495257 4f4e5f45     BT_GATT_WRITE_NO
  509500:	45505f54 54494d52 43495700 425f4445     T_PERMIT.WICED_B
  509510:	41475f54 495f5454 4c41564e 505f4449     T_GATT_INVALID_P
  509520:	57005544 44454349 5f54425f 54544147     DU.WICED_BT_GATT
  509530:	534e495f 415f4655 45485455 4349544e     _INSUF_AUTHENTIC
  509540:	4f495441 4957004e 5f444543 475f5442     ATION.WICED_BT_G
  509550:	5f545441 5f514552 5f544f4e 50505553     ATT_REQ_NOT_SUPP
  509560:	4554524f 49570044 5f444543 475f5442     ORTED.WICED_BT_G
  509570:	5f545441 41564e49 5f44494c 5346464f     ATT_INVALID_OFFS
  509580:	57005445 44454349 5f54425f 54544147     ET.WICED_BT_GATT
  509590:	534e495f 415f4655 4f485455 415a4952     _INSUF_AUTHORIZA
  5095a0:	4e4f4954 43495700 425f4445 41475f54     TION.WICED_BT_GA
  5095b0:	505f5454 41504552 515f4552 4c55465f     TT_PREPARE_Q_FUL
  5095c0:	4957004c 5f444543 475f5442 5f545441     L.WICED_BT_GATT_
  5095d0:	5f544f4e 4e554f46 49570044 5f444543     NOT_FOUND.WICED_
  5095e0:	475f5442 5f545441 5f544f4e 474e4f4c     BT_GATT_NOT_LONG
  5095f0:	43495700 425f4445 41475f54 495f5454     .WICED_BT_GATT_I
  509600:	4655534e 59454b5f 5a49535f 49570045     NSUF_KEY_SIZE.WI
  509610:	5f444543 475f5442 5f545441 41564e49     CED_BT_GATT_INVA
  509620:	5f44494c 52545441 4e454c5f 43495700     LID_ATTR_LEN.WIC
  509630:	425f4445 41475f54 455f5454 555f5252     ED_BT_GATT_ERR_U
  509640:	4b494c4e 00594c45 45434957 54425f44     NLIKELY.WICED_BT
  509650:	5441475f 4e495f54 5f465553 52434e45     _GATT_INSUF_ENCR
  509660:	49545059 57004e4f 44454349 5f54425f     YPTION.WICED_BT_
  509670:	54544147 534e555f 4f505055 475f5452     GATT_UNSUPPORT_G
  509680:	545f5052 00455059 45434957 54425f44     RP_TYPE.WICED_BT
  509690:	5441475f 4e495f54 5f465553 4f534552     _GATT_INSUF_RESO
  5096a0:	45435255 4b4e5500 4e574f4e 5441475f     URCE.UNKNOWN_GAT
  5096b0:	54535f54 53555441 43495700 425f4445     T_STATUS.WICED_B
  5096c0:	41475f54 4e5f5454 45525f4f 52554f53     T_GATT_NO_RESOUR
  5096d0:	00534543 45434957 54425f44 5441475f     CES.WICED_BT_GAT
  5096e0:	4e495f54 4e524554 455f4c41 524f5252     T_INTERNAL_ERROR
  5096f0:	43495700 425f4445 41475f54 575f5454     .WICED_BT_GATT_W
  509700:	474e4f52 4154535f 57004554 44454349     RONG_STATE.WICED
  509710:	5f54425f 54544147 5f42445f 4c4c5546     _BT_GATT_DB_FULL
  509720:	43495700 425f4445 41475f54 425f5454     .WICED_BT_GATT_B
  509730:	00595355 45434957 54425f44 5441475f     USY.WICED_BT_GAT
  509740:	52455f54 00524f52 45434957 54425f44     T_ERROR.WICED_BT
  509750:	5441475f 4d435f54 54535f44 45545241     _GATT_CMD_STARTE
  509760:	49570044 5f444543 475f5442 5f545441     D.WICED_BT_GATT_
  509770:	454c4c49 5f4c4147 41524150 4554454d     ILLEGAL_PARAMETE
  509780:	49570052 5f444543 475f5442 5f545441     R.WICED_BT_GATT_
  509790:	444e4550 00474e49 45434957 54425f44     PENDING.WICED_BT
  5097a0:	5441475f 55415f54 465f4854 004c4941     _GATT_AUTH_FAIL.
  5097b0:	45434957 54425f44 5441475f 4f4d5f54     WICED_BT_GATT_MO
  5097c0:	57004552 44454349 5f54425f 54544147     RE.WICED_BT_GATT
  5097d0:	564e495f 44494c41 4746435f 43495700     _INVALID_CFG.WIC
  5097e0:	425f4445 41475f54 535f5454 49565245     ED_BT_GATT_SERVI
  5097f0:	535f4543 54524154 57004445 44454349     CE_STARTED.WICED
  509800:	5f54425f 54544147 434e455f 45505952     _BT_GATT_ENCRYPE
  509810:	4f4e5f44 54494d5f 4957004d 5f444543     D_NO_MITM.WICED_
  509820:	475f5442 5f545441 5f544f4e 52434e45     BT_GATT_NOT_ENCR
  509830:	45545059 49570044 5f444543 475f5442     YPTED.WICED_BT_G
  509840:	5f545441 474e4f43 45545345 49570044     ATT_CONGESTED.WI
  509850:	5f444543 475f5442 5f545441 54495257     CED_BT_GATT_WRIT
  509860:	45525f45 45525f51 5443454a 57004445     E_REQ_REJECTED.W
  509870:	44454349 5f54425f 54544147 4343435f     ICED_BT_GATT_CCC
  509880:	4746435f 5252455f 43495700 425f4445     _CFG_ERR.WICED_B
  509890:	41475f54 505f5454 495f4352 52505f4e     T_GATT_PRC_IN_PR
  5098a0:	4552474f 57005353 44454349 5f54425f     OGRESS.WICED_BT_
  5098b0:	54544147 54554f5f 5f464f5f 474e4152     GATT_OUT_OF_RANG
  5098c0:	54420045 4c425f4d 44415f45 54524556     E.BTM_BLE_ADVERT
  5098d0:	46464f5f 4d544200 454c425f 5644415f     _OFF.BTM_BLE_ADV
  5098e0:	5f545245 45524944 44455443 4749485f     ERT_DIRECTED_HIG
  5098f0:	54420048 4c425f4d 44415f45 54524556     H.BTM_BLE_ADVERT
  509900:	5249445f 45544345 4f4c5f44 54420057     _DIRECTED_LOW.BT
  509910:	4c425f4d 44415f45 54524556 444e555f     M_BLE_ADVERT_UND
  509920:	43455249 5f444554 48474948 4d544200     IRECTED_HIGH.BTM
  509930:	454c425f 5644415f 5f545245 49444e55     _BLE_ADVERT_UNDI
  509940:	54434552 4c5f4445 4200574f 425f4d54     RECTED_LOW.BTM_B
  509950:	415f454c 52455644 4f4e5f54 4e4f434e     LE_ADVERT_NONCON
  509960:	49485f4e 42004847 425f4d54 415f454c     N_HIGH.BTM_BLE_A
  509970:	52455644 4f4e5f54 4e4f434e 4f4c5f4e     DVERT_NONCONN_LO
  509980:	54420057 4c425f4d 44415f45 54524556     W.BTM_BLE_ADVERT
  509990:	5349445f 45564f43 4c424152 49485f45     _DISCOVERABLE_HI
  5099a0:	42004847 425f4d54 415f454c 52455644     GH.BTM_BLE_ADVER
  5099b0:	49445f54 564f4353 42415245 4c5f454c     T_DISCOVERABLE_L
  5099c0:	4200574f 455f4d54 4c42414e 455f4445     OW.BTM_ENABLED_E
  5099d0:	42005456 445f4d54 42415349 5f44454c     VT.BTM_DISABLED_
  5099e0:	00545645 5f4d5442 45574f50 414d5f52     EVT.BTM_POWER_MA
  5099f0:	4547414e 544e454d 4154535f 5f535554     NAGEMENT_STATUS_
  509a00:	00545645 5f4d5442 5f4e4950 55514552     EVT.BTM_PIN_REQU
  509a10:	5f545345 00545645 5f4d5442 52455355     EST_EVT.BTM_USER
  509a20:	4e4f435f 4d524946 4f495441 45525f4e     _CONFIRMATION_RE
  509a30:	53455551 56455f54 54420054 41505f4d     QUEST_EVT.BTM_PA
  509a40:	454b5353 4f4e5f59 49464954 49544143     SSKEY_NOTIFICATI
  509a50:	455f4e4f 42005456 505f4d54 4b535341     ON_EVT.BTM_PASSK
  509a60:	525f5945 45555145 455f5453 42005456     EY_REQUEST_EVT.B
  509a70:	4b5f4d54 52505945 5f535345 49544f4e     TM_KEYPRESS_NOTI
  509a80:	41434946 4e4f4954 5456455f 4d544200     FICATION_EVT.BTM
  509a90:	4941505f 474e4952 5f4f495f 41504143     _PAIRING_IO_CAPA
  509aa0:	494c4942 53454954 5f52425f 5f524445     BILITIES_BR_EDR_
  509ab0:	55514552 5f545345 00545645 5f4d5442     REQUEST_EVT.BTM_
  509ac0:	52494150 5f474e49 435f4f49 42415041     PAIRING_IO_CAPAB
  509ad0:	54494c49 5f534549 455f5242 525f5244     ILITIES_BR_EDR_R
  509ae0:	4f505345 5f45534e 00545645 5f4d5442     ESPONSE_EVT.BTM_
  509af0:	52494150 5f474e49 435f4f49 42415041     PAIRING_IO_CAPAB
  509b00:	54494c49 5f534549 5f454c42 55514552     ILITIES_BLE_REQU
  509b10:	5f545345 00545645 5f4d5442 52494150     EST_EVT.BTM_PAIR
  509b20:	5f474e49 504d4f43 4554454c 5456455f     ING_COMPLETE_EVT
  509b30:	4d544200 434e455f 54505952 5f4e4f49     .BTM_ENCRYPTION_
  509b40:	54415453 455f5355 42005456 535f4d54     STATUS_EVT.BTM_S
  509b50:	52554345 5f595449 55514552 5f545345     ECURITY_REQUEST_
  509b60:	00545645 5f4d5442 55434553 59544952     EVT.BTM_SECURITY
  509b70:	4941465f 5f44454c 00545645 5f4d5442     _FAILED_EVT.BTM_
  509b80:	55434553 59544952 4f42415f 44455452     SECURITY_ABORTED
  509b90:	5456455f 4d544200 4145525f 4f4c5f44     _EVT.BTM_READ_LO
  509ba0:	5f4c4143 5f424f4f 41544144 4d4f435f     CAL_OOB_DATA_COM
  509bb0:	54454c50 56455f45 54420054 45525f4d     PLETE_EVT.BTM_RE
  509bc0:	45544f4d 424f4f5f 5441445f 45525f41     MOTE_OOB_DATA_RE
  509bd0:	53455551 56455f54 54420054 41505f4d     QUEST_EVT.BTM_PA
  509be0:	44455249 5645445f 5f454349 4b4e494c     IRED_DEVICE_LINK
  509bf0:	59454b5f 50555f53 45544144 5456455f     _KEYS_UPDATE_EVT
  509c00:	4d544200 4941505f 5f444552 49564544     .BTM_PAIRED_DEVI
  509c10:	4c5f4543 5f4b4e49 5359454b 5145525f     CE_LINK_KEYS_REQ
  509c20:	54534555 5456455f 4d544200 434f4c5f     UEST_EVT.BTM_LOC
  509c30:	495f4c41 544e4544 5f595449 5359454b     AL_IDENTITY_KEYS
  509c40:	4450555f 5f455441 00545645 5f4d5442     _UPDATE_EVT.BTM_
  509c50:	41434f4c 44495f4c 49544e45 4b5f5954     LOCAL_IDENTITY_K
  509c60:	5f535945 55514552 5f545345 00545645     EYS_REQUEST_EVT.
  509c70:	5f4d5442 5f454c42 4e414353 4154535f     BTM_BLE_SCAN_STA
  509c80:	435f4554 474e4148 455f4445 42005456     TE_CHANGED_EVT.B
  509c90:	425f4d54 415f454c 52455644 54535f54     TM_BLE_ADVERT_ST
  509ca0:	5f455441 4e414843 5f444547 00545645     ATE_CHANGED_EVT.
  509cb0:	5f4d5442 5f504d53 4f4d4552 4f5f4554     BTM_SMP_REMOTE_O
  509cc0:	445f424f 5f415441 55514552 5f545345     OB_DATA_REQUEST_
  509cd0:	00545645 5f4d5442 5f504d53 525f4353     EVT.BTM_SMP_SC_R
  509ce0:	544f4d45 4f4f5f45 41445f42 525f4154     EMOTE_OOB_DATA_R
  509cf0:	45555145 455f5453 42005456 535f4d54     EQUEST_EVT.BTM_S
  509d00:	535f504d 4f4c5f43 5f4c4143 5f424f4f     MP_SC_LOCAL_OOB_
  509d10:	41544144 544f4e5f 43494649 4f495441     DATA_NOTIFICATIO
  509d20:	56455f4e 54420054 43535f4d 4f435f4f     N_EVT.BTM_SCO_CO
  509d30:	43454e4e 5f444554 00545645 5f4d5442     NNECTED_EVT.BTM_
  509d40:	5f4f4353 43534944 454e4e4f 44455443     SCO_DISCONNECTED
  509d50:	5456455f 4d544200 4f43535f 4e4f435f     _EVT.BTM_SCO_CON
  509d60:	5443454e 5f4e4f49 55514552 5f545345     NECTION_REQUEST_
  509d70:	00545645 5f4d5442 5f4f4353 4e4e4f43     EVT.BTM_SCO_CONN
  509d80:	49544345 435f4e4f 474e4148 56455f45     ECTION_CHANGE_EV
  509d90:	54420054 4c425f4d 4f435f45 43454e4e     T.BTM_BLE_CONNEC
  509da0:	4e4f4954 5241505f 555f4d41 54414450     TION_PARAM_UPDAT
  509db0:	54420045 4c425f4d 48505f45 50555f59     E.BTM_BLE_PHY_UP
  509dc0:	45544144 5456455f                        DATE_EVT.

Disassembly of section patch_ram_regions:

0020ff40 <lite_host_slot_count_cback_patch>:
  20ff40:	b570      	push	{r4, r5, r6, lr}
  20ff42:	f66f fbcf 	bl	7f6e4 <Ac9939400>
  20ff46:	4b14      	ldr	r3, [pc, #80]	@ (20ff98 <INIT_PATCH_TABLE+0x8>)
  20ff48:	6819      	ldr	r1, [r3, #0]
  20ff4a:	4288      	cmp	r0, r1
  20ff4c:	d901      	bls.n	20ff52 <lite_host_slot_count_cback_patch+0x12>
  20ff4e:	1a41      	subs	r1, r0, r1
  20ff50:	e003      	b.n	20ff5a <lite_host_slot_count_cback_patch+0x1a>
  20ff52:	1c4a      	adds	r2, r1, #1
  20ff54:	d01b      	beq.n	20ff8e <lite_host_slot_count_cback_patch+0x4e>
  20ff56:	43c9      	mvns	r1, r1
  20ff58:	4401      	add	r1, r0
  20ff5a:	4a10      	ldr	r2, [pc, #64]	@ (20ff9c <INIT_PATCH_TABLE+0xc>)
  20ff5c:	e9d2 4500 	ldrd	r4, r5, [r2]
  20ff60:	fb05 4101 	mla	r1, r5, r1, r4
  20ff64:	6011      	str	r1, [r2, #0]
  20ff66:	6018      	str	r0, [r3, #0]
  20ff68:	6890      	ldr	r0, [r2, #8]
  20ff6a:	f1a2 028c 	sub.w	r2, r2, #140	@ 0x8c
  20ff6e:	4288      	cmp	r0, r1
  20ff70:	d810      	bhi.n	20ff94 <INIT_PATCH_TABLE+0x4>
  20ff72:	f102 0248 	add.w	r2, r2, #72	@ 0x48
  20ff76:	1a08      	subs	r0, r1, r0
  20ff78:	6450      	str	r0, [r2, #68]	@ 0x44
  20ff7a:	8811      	ldrh	r1, [r2, #0]
  20ff7c:	6d10      	ldr	r0, [r2, #80]	@ 0x50
  20ff7e:	4408      	add	r0, r1
  20ff80:	6510      	str	r0, [r2, #80]	@ 0x50
  20ff82:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  20ff86:	f44f 4080 	mov.w	r0, #16384	@ 0x4000
  20ff8a:	f633 bfb6 	b.w	43efa <A991c9500>
  20ff8e:	f240 2171 	movw	r1, #625	@ 0x271
  20ff92:	e7e2      	b.n	20ff5a <lite_host_slot_count_cback_patch+0x1a>
  20ff94:	bd70      	pop	{r4, r5, r6, pc}
  20ff96:	0000      	.short	0x0000
  20ff98:	002100b4 	.word	0x002100b4
  20ff9c:	0020e2ac 	.word	0x0020e2ac

0020ffa0 <synch_AtomicByteAdd>:
  20ffa0:	e8d0 2f4f 	ldrexb	r2, [r0]
  20ffa4:	440a      	add	r2, r1
  20ffa6:	e8c0 2f43 	strexb	r3, r2, [r0]
  20ffaa:	2b00      	cmp	r3, #0
  20ffac:	d1f8      	bne.n	20ffa0 <synch_AtomicByteAdd>
  20ffae:	4610      	mov	r0, r2
  20ffb0:	4770      	bx	lr

0020ffb2 <clock_DelayMicrosecondsInternal_addin>:
  20ffb2:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  20ffb6:	f000 b801 	b.w	20ffbc <clock_DelayMicrosecondsInternal_patch>
	...

0020ffbc <clock_DelayMicrosecondsInternal_patch>:
  20ffbc:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  20ffc0:	4f22      	ldr	r7, [pc, #136]	@ (21004c <clock_DelayMicrosecondsInternal_patch+0x90>)
  20ffc2:	4605      	mov	r5, r0
  20ffc4:	460e      	mov	r6, r1
  20ffc6:	68b8      	ldr	r0, [r7, #8]
  20ffc8:	28a3      	cmp	r0, #163	@ 0xa3
  20ffca:	d004      	beq.n	20ffd6 <clock_DelayMicrosecondsInternal_patch+0x1a>
  20ffcc:	4628      	mov	r0, r5
  20ffce:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  20ffd2:	f5f0 bcc8 	b.w	966 <A449a5400>
  20ffd6:	481e      	ldr	r0, [pc, #120]	@ (210050 <clock_DelayMicrosecondsInternal_patch+0x94>)
  20ffd8:	032c      	lsls	r4, r5, #12
  20ffda:	4285      	cmp	r5, r0
  20ffdc:	db03      	blt.n	20ffe6 <clock_DelayMicrosecondsInternal_patch+0x2a>
  20ffde:	491d      	ldr	r1, [pc, #116]	@ (210054 <clock_DelayMicrosecondsInternal_patch+0x98>)
  20ffe0:	2010      	movs	r0, #16
  20ffe2:	f66f f95a 	bl	7f29a <Aa57c5e00>
  20ffe6:	b91e      	cbnz	r6, 20fff0 <clock_DelayMicrosecondsInternal_patch+0x34>
  20ffe8:	2101      	movs	r1, #1
  20ffea:	481b      	ldr	r0, [pc, #108]	@ (210058 <clock_DelayMicrosecondsInternal_patch+0x9c>)
  20ffec:	f7ff ffd8 	bl	20ffa0 <synch_AtomicByteAdd>
  20fff0:	6878      	ldr	r0, [r7, #4]
  20fff2:	f8df c068 	ldr.w	ip, [pc, #104]	@ 21005c <clock_DelayMicrosecondsInternal_patch+0xa0>
  20fff6:	f8dc 2000 	ldr.w	r2, [ip]
  20fffa:	f8dc 1004 	ldr.w	r1, [ip, #4]
  20fffe:	2800      	cmp	r0, #0
  210000:	dd04      	ble.n	21000c <clock_DelayMicrosecondsInternal_patch+0x50>
  210002:	1b41      	subs	r1, r0, r5
  210004:	2932      	cmp	r1, #50	@ 0x32
  210006:	da01      	bge.n	21000c <clock_DelayMicrosecondsInternal_patch+0x50>
  210008:	f1a0 0532 	sub.w	r5, r0, #50	@ 0x32
  21000c:	1b41      	subs	r1, r0, r5
  21000e:	e00b      	b.n	210028 <clock_DelayMicrosecondsInternal_patch+0x6c>
  210010:	687b      	ldr	r3, [r7, #4]
  210012:	4283      	cmp	r3, r0
  210014:	dd06      	ble.n	210024 <clock_DelayMicrosecondsInternal_patch+0x68>
  210016:	6878      	ldr	r0, [r7, #4]
  210018:	f8dc 3000 	ldr.w	r3, [ip]
  21001c:	f8dc 5004 	ldr.w	r5, [ip, #4]
  210020:	1a9b      	subs	r3, r3, r2
  210022:	1859      	adds	r1, r3, r1
  210024:	f1a4 0401 	sub.w	r4, r4, #1
  210028:	687b      	ldr	r3, [r7, #4]
  21002a:	eba3 0301 	sub.w	r3, r3, r1
  21002e:	2b00      	cmp	r3, #0
  210030:	dd01      	ble.n	210036 <clock_DelayMicrosecondsInternal_patch+0x7a>
  210032:	2c00      	cmp	r4, #0
  210034:	d1ec      	bne.n	210010 <clock_DelayMicrosecondsInternal_patch+0x54>
  210036:	2e00      	cmp	r6, #0
  210038:	d105      	bne.n	210046 <clock_DelayMicrosecondsInternal_patch+0x8a>
  21003a:	1e71      	subs	r1, r6, #1
  21003c:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  210040:	4805      	ldr	r0, [pc, #20]	@ (210058 <clock_DelayMicrosecondsInternal_patch+0x9c>)
  210042:	f7ff bfad 	b.w	20ffa0 <synch_AtomicByteAdd>
  210046:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  21004a:	0000      	.short	0x0000
  21004c:	0032a000 	.word	0x0032a000
  210050:	00030d40 	.word	0x00030d40
  210054:	81000104 	.word	0x81000104
  210058:	00205958 	.word	0x00205958
  21005c:	00200c30 	.word	0x00200c30

Disassembly of section overflow_patch_code:

00210840 <tssical_updateTcaTable_addin>:
  210840:	b50f      	push	{r0, r1, r2, r3, lr}
  210842:	f000 f80d 	bl	210860 <tssical_updateTcaTable_patch>
  210846:	b118      	cbz	r0, 210850 <tssical_updateTcaTable_addin+0x10>
  210848:	e8bd 400f 	ldmia.w	sp!, {r0, r1, r2, r3, lr}
  21084c:	f6b2 bc77 	b.w	c313e <A19208600+0x1f8>
  210850:	e8bd 400f 	ldmia.w	sp!, {r0, r1, r2, r3, lr}
  210854:	1930      	adds	r0, r6, r4
  210856:	eb08 0104 	add.w	r1, r8, r4
  21085a:	f6b2 bc6c 	b.w	c3136 <A19208600+0x1f0>
	...

00210860 <tssical_updateTcaTable_patch>:
  210860:	4802      	ldr	r0, [pc, #8]	@ (21086c <tssical_updateTcaTable_patch+0xc>)
  210862:	7800      	ldrb	r0, [r0, #0]
  210864:	f3c0 1080 	ubfx	r0, r0, #6, #1
  210868:	4770      	bx	lr
  21086a:	0000      	.short	0x0000
  21086c:	00204b24 	.word	0x00204b24

00210870 <lm_HandleLmpAuRandPdu_patch>:
  210870:	e92d 5ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  210874:	4604      	mov	r4, r0
  210876:	f04f 0b00 	mov.w	fp, #0
  21087a:	f69e f9ad 	bl	aebd8 <A52e1b000>
  21087e:	b150      	cbz	r0, 210896 <lm_HandleLmpAuRandPdu_patch+0x26>
  210880:	2117      	movs	r1, #23
  210882:	4620      	mov	r0, r4
  210884:	f6a3 ff1a 	bl	b46bc <Ab6b5e380>
  210888:	4620      	mov	r0, r4
  21088a:	e8bd 5ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  21088e:	2202      	movs	r2, #2
  210890:	2100      	movs	r1, #0
  210892:	f68e b808 	b.w	9e8a6 <Ad9e52000>
  210896:	4620      	mov	r0, r4
  210898:	f665 fae2 	bl	75e60 <Ae8695000>
  21089c:	2609      	movs	r6, #9
  21089e:	4d86      	ldr	r5, [pc, #536]	@ (210ab8 <lm_HandleLmpAuRandPdu_patch+0x248>)
  2108a0:	2800      	cmp	r0, #0
  2108a2:	d07d      	beq.n	2109a0 <lm_HandleLmpAuRandPdu_patch+0x130>
  2108a4:	6869      	ldr	r1, [r5, #4]
  2108a6:	69e0      	ldr	r0, [r4, #28]
  2108a8:	7b0a      	ldrb	r2, [r1, #12]
  2108aa:	f3c0 30c0 	ubfx	r0, r0, #15, #1
  2108ae:	f3c2 0200 	ubfx	r2, r2, #0, #1
  2108b2:	4290      	cmp	r0, r2
  2108b4:	d007      	beq.n	2108c6 <lm_HandleLmpAuRandPdu_patch+0x56>
  2108b6:	f894 00a5 	ldrb.w	r0, [r4, #165]	@ 0xa5
  2108ba:	2809      	cmp	r0, #9
  2108bc:	d103      	bne.n	2108c6 <lm_HandleLmpAuRandPdu_patch+0x56>
  2108be:	f894 00a3 	ldrb.w	r0, [r4, #163]	@ 0xa3
  2108c2:	07c0      	lsls	r0, r0, #31
  2108c4:	d066      	beq.n	210994 <lm_HandleLmpAuRandPdu_patch+0x124>
  2108c6:	310d      	adds	r1, #13
  2108c8:	2210      	movs	r2, #16
  2108ca:	f504 7080 	add.w	r0, r4, #256	@ 0x100
  2108ce:	f643 feda 	bl	54686 <__aeabi_memcpy>
  2108d2:	f894 00a5 	ldrb.w	r0, [r4, #165]	@ 0xa5
  2108d6:	271a      	movs	r7, #26
  2108d8:	f04f 081d 	mov.w	r8, #29
  2108dc:	281c      	cmp	r0, #28
  2108de:	d011      	beq.n	210904 <lm_HandleLmpAuRandPdu_patch+0x94>
  2108e0:	f894 00a4 	ldrb.w	r0, [r4, #164]	@ 0xa4
  2108e4:	f04f 0a17 	mov.w	sl, #23
  2108e8:	f04f 0918 	mov.w	r9, #24
  2108ec:	b198      	cbz	r0, 210916 <lm_HandleLmpAuRandPdu_patch+0xa6>
  2108ee:	2802      	cmp	r0, #2
  2108f0:	d00c      	beq.n	21090c <lm_HandleLmpAuRandPdu_patch+0x9c>
  2108f2:	2801      	cmp	r0, #1
  2108f4:	d00f      	beq.n	210916 <lm_HandleLmpAuRandPdu_patch+0xa6>
  2108f6:	2805      	cmp	r0, #5
  2108f8:	d008      	beq.n	21090c <lm_HandleLmpAuRandPdu_patch+0x9c>
  2108fa:	2806      	cmp	r0, #6
  2108fc:	d006      	beq.n	21090c <lm_HandleLmpAuRandPdu_patch+0x9c>
  2108fe:	281b      	cmp	r0, #27
  210900:	d038      	beq.n	210974 <lm_HandleLmpAuRandPdu_patch+0x104>
  210902:	e0b0      	b.n	210a66 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  210904:	6820      	ldr	r0, [r4, #0]
  210906:	f629 ff6c 	bl	3a7e2 <A2d056c00>
  21090a:	e00a      	b.n	210922 <lm_HandleLmpAuRandPdu_patch+0xb2>
  21090c:	6868      	ldr	r0, [r5, #4]
  21090e:	7b00      	ldrb	r0, [r0, #12]
  210910:	f3c0 0200 	ubfx	r2, r0, #0, #1
  210914:	e091      	b.n	210a3a <lm_HandleLmpAuRandPdu_patch+0x1ca>
  210916:	f894 10a3 	ldrb.w	r1, [r4, #163]	@ 0xa3
  21091a:	07c9      	lsls	r1, r1, #31
  21091c:	d00e      	beq.n	21093c <lm_HandleLmpAuRandPdu_patch+0xcc>
  21091e:	281b      	cmp	r0, #27
  210920:	d014      	beq.n	21094c <lm_HandleLmpAuRandPdu_patch+0xdc>
  210922:	6868      	ldr	r0, [r5, #4]
  210924:	7b00      	ldrb	r0, [r0, #12]
  210926:	f3c0 0100 	ubfx	r1, r0, #0, #1
  21092a:	4620      	mov	r0, r4
  21092c:	f69e f927 	bl	aeb7e <Ad60fb600>
  210930:	69e0      	ldr	r0, [r4, #28]
  210932:	0400      	lsls	r0, r0, #16
  210934:	d41b      	bmi.n	21096e <lm_HandleLmpAuRandPdu_patch+0xfe>
  210936:	f884 70a5 	strb.w	r7, [r4, #165]	@ 0xa5
  21093a:	e094      	b.n	210a66 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  21093c:	2801      	cmp	r0, #1
  21093e:	d002      	beq.n	210946 <lm_HandleLmpAuRandPdu_patch+0xd6>
  210940:	4620      	mov	r0, r4
  210942:	f601 fb3e 	bl	11fc2 <Ab1826f00>
  210946:	f884 60a5 	strb.w	r6, [r4, #165]	@ 0xa5
  21094a:	e08c      	b.n	210a66 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  21094c:	69e0      	ldr	r0, [r4, #28]
  21094e:	0400      	lsls	r0, r0, #16
  210950:	d50a      	bpl.n	210968 <lm_HandleLmpAuRandPdu_patch+0xf8>
  210952:	6868      	ldr	r0, [r5, #4]
  210954:	2100      	movs	r1, #0
  210956:	7b00      	ldrb	r0, [r0, #12]
  210958:	f3c0 0200 	ubfx	r2, r0, #0, #1
  21095c:	4620      	mov	r0, r4
  21095e:	f69e f9ef 	bl	aed40 <A103cc300>
  210962:	f884 a0a4 	strb.w	sl, [r4, #164]	@ 0xa4
  210966:	e07e      	b.n	210a66 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  210968:	f884 90a4 	strb.w	r9, [r4, #164]	@ 0xa4
  21096c:	e07b      	b.n	210a66 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  21096e:	f884 80a5 	strb.w	r8, [r4, #165]	@ 0xa5
  210972:	e078      	b.n	210a66 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  210974:	6820      	ldr	r0, [r4, #0]
  210976:	f629 ff34 	bl	3a7e2 <A2d056c00>
  21097a:	69e0      	ldr	r0, [r4, #28]
  21097c:	0400      	lsls	r0, r0, #16
  21097e:	d50c      	bpl.n	21099a <lm_HandleLmpAuRandPdu_patch+0x12a>
  210980:	6868      	ldr	r0, [r5, #4]
  210982:	2100      	movs	r1, #0
  210984:	7b00      	ldrb	r0, [r0, #12]
  210986:	f3c0 0200 	ubfx	r2, r0, #0, #1
  21098a:	4620      	mov	r0, r4
  21098c:	f69e f9d8 	bl	aed40 <A103cc300>
  210990:	f884 a0a4 	strb.w	sl, [r4, #164]	@ 0xa4
  210994:	e8bd 9ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
  210998:	e002      	b.n	2109a0 <lm_HandleLmpAuRandPdu_patch+0x130>
  21099a:	f884 90a4 	strb.w	r9, [r4, #164]	@ 0xa4
  21099e:	e7f9      	b.n	210994 <lm_HandleLmpAuRandPdu_patch+0x124>
  2109a0:	6869      	ldr	r1, [r5, #4]
  2109a2:	69e3      	ldr	r3, [r4, #28]
  2109a4:	f104 0778 	add.w	r7, r4, #120	@ 0x78
  2109a8:	7b0a      	ldrb	r2, [r1, #12]
  2109aa:	f3c3 30c0 	ubfx	r0, r3, #15, #1
  2109ae:	f3c2 0200 	ubfx	r2, r2, #0, #1
  2109b2:	4290      	cmp	r0, r2
  2109b4:	d007      	beq.n	2109c6 <lm_HandleLmpAuRandPdu_patch+0x156>
  2109b6:	f894 00a4 	ldrb.w	r0, [r4, #164]	@ 0xa4
  2109ba:	2801      	cmp	r0, #1
  2109bc:	d008      	beq.n	2109d0 <lm_HandleLmpAuRandPdu_patch+0x160>
  2109be:	f894 00a5 	ldrb.w	r0, [r4, #165]	@ 0xa5
  2109c2:	2809      	cmp	r0, #9
  2109c4:	d00c      	beq.n	2109e0 <lm_HandleLmpAuRandPdu_patch+0x170>
  2109c6:	f894 00a5 	ldrb.w	r0, [r4, #165]	@ 0xa5
  2109ca:	280c      	cmp	r0, #12
  2109cc:	d01e      	beq.n	210a0c <lm_HandleLmpAuRandPdu_patch+0x19c>
  2109ce:	e00b      	b.n	2109e8 <lm_HandleLmpAuRandPdu_patch+0x178>
  2109d0:	310d      	adds	r1, #13
  2109d2:	2210      	movs	r2, #16
  2109d4:	4638      	mov	r0, r7
  2109d6:	f643 fe56 	bl	54686 <__aeabi_memcpy>
  2109da:	f884 60a5 	strb.w	r6, [r4, #165]	@ 0xa5
  2109de:	e7d9      	b.n	210994 <lm_HandleLmpAuRandPdu_patch+0x124>
  2109e0:	f894 00a3 	ldrb.w	r0, [r4, #163]	@ 0xa3
  2109e4:	07c0      	lsls	r0, r0, #31
  2109e6:	d0d5      	beq.n	210994 <lm_HandleLmpAuRandPdu_patch+0x124>
  2109e8:	f894 00a4 	ldrb.w	r0, [r4, #164]	@ 0xa4
  2109ec:	b360      	cbz	r0, 210a48 <lm_HandleLmpAuRandPdu_patch+0x1d8>
  2109ee:	2802      	cmp	r0, #2
  2109f0:	d023      	beq.n	210a3a <lm_HandleLmpAuRandPdu_patch+0x1ca>
  2109f2:	2801      	cmp	r0, #1
  2109f4:	d028      	beq.n	210a48 <lm_HandleLmpAuRandPdu_patch+0x1d8>
  2109f6:	2804      	cmp	r0, #4
  2109f8:	d026      	beq.n	210a48 <lm_HandleLmpAuRandPdu_patch+0x1d8>
  2109fa:	2803      	cmp	r0, #3
  2109fc:	d024      	beq.n	210a48 <lm_HandleLmpAuRandPdu_patch+0x1d8>
  2109fe:	2805      	cmp	r0, #5
  210a00:	d01b      	beq.n	210a3a <lm_HandleLmpAuRandPdu_patch+0x1ca>
  210a02:	2806      	cmp	r0, #6
  210a04:	d019      	beq.n	210a3a <lm_HandleLmpAuRandPdu_patch+0x1ca>
  210a06:	2807      	cmp	r0, #7
  210a08:	d049      	beq.n	210a9e <lm_HandleLmpAuRandPdu_patch+0x22e>
  210a0a:	e02c      	b.n	210a66 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  210a0c:	6820      	ldr	r0, [r4, #0]
  210a0e:	f629 fee8 	bl	3a7e2 <A2d056c00>
  210a12:	69e0      	ldr	r0, [r4, #28]
  210a14:	6869      	ldr	r1, [r5, #4]
  210a16:	f340 32c0 	sbfx	r2, r0, #15, #1
  210a1a:	1c52      	adds	r2, r2, #1
  210a1c:	310d      	adds	r1, #13
  210a1e:	4620      	mov	r0, r4
  210a20:	f69e f98e 	bl	aed40 <A103cc300>
  210a24:	69e0      	ldr	r0, [r4, #28]
  210a26:	f340 31c0 	sbfx	r1, r0, #15, #1
  210a2a:	1c49      	adds	r1, r1, #1
  210a2c:	4620      	mov	r0, r4
  210a2e:	f69e f8a6 	bl	aeb7e <Ad60fb600>
  210a32:	200d      	movs	r0, #13
  210a34:	f884 00a5 	strb.w	r0, [r4, #165]	@ 0xa5
  210a38:	e015      	b.n	210a66 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  210a3a:	4620      	mov	r0, r4
  210a3c:	e8bd 5ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  210a40:	2306      	movs	r3, #6
  210a42:	210b      	movs	r1, #11
  210a44:	f662 ba0b 	b.w	72e5e <A74b62e00>
  210a48:	f894 20a3 	ldrb.w	r2, [r4, #163]	@ 0xa3
  210a4c:	07d2      	lsls	r2, r2, #31
  210a4e:	d01a      	beq.n	210a86 <lm_HandleLmpAuRandPdu_patch+0x216>
  210a50:	f343 32c0 	sbfx	r2, r3, #15, #1
  210a54:	1c52      	adds	r2, r2, #1
  210a56:	310d      	adds	r1, #13
  210a58:	4620      	mov	r0, r4
  210a5a:	f69e f971 	bl	aed40 <A103cc300>
  210a5e:	2100      	movs	r1, #0
  210a60:	4620      	mov	r0, r4
  210a62:	f69e f91d 	bl	aeca0 <Ac1083420>
  210a66:	6869      	ldr	r1, [r5, #4]
  210a68:	69e0      	ldr	r0, [r4, #28]
  210a6a:	7b09      	ldrb	r1, [r1, #12]
  210a6c:	f3c0 30c0 	ubfx	r0, r0, #15, #1
  210a70:	f3c1 0100 	ubfx	r1, r1, #0, #1
  210a74:	4048      	eors	r0, r1
  210a76:	f080 0201 	eor.w	r2, r0, #1
  210a7a:	4659      	mov	r1, fp
  210a7c:	4620      	mov	r0, r4
  210a7e:	e8bd 5ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  210a82:	f69e b836 	b.w	aeaf2 <A6dfdcc00>
  210a86:	2801      	cmp	r0, #1
  210a88:	d002      	beq.n	210a90 <lm_HandleLmpAuRandPdu_patch+0x220>
  210a8a:	4620      	mov	r0, r4
  210a8c:	f601 fa99 	bl	11fc2 <Ab1826f00>
  210a90:	6869      	ldr	r1, [r5, #4]
  210a92:	2210      	movs	r2, #16
  210a94:	310d      	adds	r1, #13
  210a96:	4638      	mov	r0, r7
  210a98:	f643 fdf5 	bl	54686 <__aeabi_memcpy>
  210a9c:	e753      	b.n	210946 <lm_HandleLmpAuRandPdu_patch+0xd6>
  210a9e:	6820      	ldr	r0, [r4, #0]
  210aa0:	f629 fe9f 	bl	3a7e2 <A2d056c00>
  210aa4:	69e0      	ldr	r0, [r4, #28]
  210aa6:	6869      	ldr	r1, [r5, #4]
  210aa8:	f3c0 32c0 	ubfx	r2, r0, #15, #1
  210aac:	4620      	mov	r0, r4
  210aae:	e8bd 5ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  210ab2:	310d      	adds	r1, #13
  210ab4:	f69e b944 	b.w	aed40 <A103cc300>
  210ab8:	0020c8e4 	.word	0x0020c8e4

00210abc <DHM_BasebandRx_asm2>:
  210abc:	2903      	cmp	r1, #3
  210abe:	d108      	bne.n	210ad2 <DHM_BasebandRx_asm2+0x16>
  210ac0:	b403      	push	{r0, r1}
  210ac2:	4628      	mov	r0, r5
  210ac4:	4641      	mov	r1, r8
  210ac6:	4622      	mov	r2, r4
  210ac8:	f000 f812 	bl	210af0 <DHM_BasebandRx_patch2>
  210acc:	bc03      	pop	{r0, r1}
  210ace:	f606 bc74 	b.w	173ba <A6e998c00+0x1b3>
  210ad2:	f606 bbc9 	b.w	17268 <A6e998c00+0x61>

00210ad6 <DHM_SetAclRxPktSlotCb_addin>:
  210ad6:	4628      	mov	r0, r5
  210ad8:	4631      	mov	r1, r6
  210ada:	f000 f83a 	bl	210b52 <DHM_SetAclRxPktSlotCb_patch>
  210ade:	b118      	cbz	r0, 210ae8 <DHM_SetAclRxPktSlotCb_addin+0x12>
  210ae0:	4802      	ldr	r0, [pc, #8]	@ (210aec <DHM_SetAclRxPktSlotCb_addin+0x16>)
  210ae2:	7cc0      	ldrb	r0, [r0, #19]
  210ae4:	f606 bf20 	b.w	17928 <A3ba06200+0x151>
  210ae8:	f606 bf31 	b.w	1794e <A3ba06200+0x177>
  210aec:	00201040 	.word	0x00201040

00210af0 <DHM_BasebandRx_patch2>:
  210af0:	b4f0      	push	{r4, r5, r6, r7}
  210af2:	790c      	ldrb	r4, [r1, #4]
  210af4:	2300      	movs	r3, #0
  210af6:	1d0d      	adds	r5, r1, #4
  210af8:	267f      	movs	r6, #127	@ 0x7f
  210afa:	ebb6 0f54 	cmp.w	r6, r4, lsr #1
  210afe:	d102      	bne.n	210b06 <DHM_BasebandRx_patch2+0x16>
  210b00:	786c      	ldrb	r4, [r5, #1]
  210b02:	2301      	movs	r3, #1
  210b04:	e000      	b.n	210b08 <DHM_BasebandRx_patch2+0x18>
  210b06:	0864      	lsrs	r4, r4, #1
  210b08:	7816      	ldrb	r6, [r2, #0]
  210b0a:	69c7      	ldr	r7, [r0, #28]
  210b0c:	f3c6 0502 	ubfx	r5, r6, #0, #3
  210b10:	f3c7 0702 	ubfx	r7, r7, #0, #3
  210b14:	42bd      	cmp	r5, r7
  210b16:	d103      	bne.n	210b20 <DHM_BasebandRx_patch2+0x30>
  210b18:	2c05      	cmp	r4, #5
  210b1a:	d107      	bne.n	210b2c <DHM_BasebandRx_patch2+0x3c>
  210b1c:	b133      	cbz	r3, 210b2c <DHM_BasebandRx_patch2+0x3c>
  210b1e:	e003      	b.n	210b28 <DHM_BasebandRx_patch2+0x38>
  210b20:	2b00      	cmp	r3, #0
  210b22:	d014      	beq.n	210b4e <DHM_BasebandRx_patch2+0x5e>
  210b24:	2c05      	cmp	r4, #5
  210b26:	d112      	bne.n	210b4e <DHM_BasebandRx_patch2+0x5e>
  210b28:	0773      	lsls	r3, r6, #29
  210b2a:	d110      	bne.n	210b4e <DHM_BasebandRx_patch2+0x5e>
  210b2c:	8852      	ldrh	r2, [r2, #2]
  210b2e:	f641 73f8 	movw	r3, #8184	@ 0x1ff8
  210b32:	421a      	tst	r2, r3
  210b34:	d00b      	beq.n	210b4e <DHM_BasebandRx_patch2+0x5e>
  210b36:	f3c6 03c3 	ubfx	r3, r6, #3, #4
  210b3a:	2b03      	cmp	r3, #3
  210b3c:	d001      	beq.n	210b42 <DHM_BasebandRx_patch2+0x52>
  210b3e:	2b08      	cmp	r3, #8
  210b40:	d105      	bne.n	210b4e <DHM_BasebandRx_patch2+0x5e>
  210b42:	bcf0      	pop	{r4, r5, r6, r7}
  210b44:	f3c2 02c9 	ubfx	r2, r2, #3, #10
  210b48:	b2d2      	uxtb	r2, r2
  210b4a:	f619 be57 	b.w	2a7fc <A48d4a800>
  210b4e:	bcf0      	pop	{r4, r5, r6, r7}
  210b50:	4770      	bx	lr

00210b52 <DHM_SetAclRxPktSlotCb_patch>:
  210b52:	b570      	push	{r4, r5, r6, lr}
  210b54:	4604      	mov	r4, r0
  210b56:	8840      	ldrh	r0, [r0, #2]
  210b58:	460d      	mov	r5, r1
  210b5a:	f3c0 0001 	ubfx	r0, r0, #0, #2
  210b5e:	2803      	cmp	r0, #3
  210b60:	d103      	bne.n	210b6a <DHM_SetAclRxPktSlotCb_patch+0x18>
  210b62:	2020      	movs	r0, #32
  210b64:	f5f1 fbbb 	bl	22de <Acafb7c00>
  210b68:	b108      	cbz	r0, 210b6e <DHM_SetAclRxPktSlotCb_patch+0x1c>
  210b6a:	2001      	movs	r0, #1
  210b6c:	bd70      	pop	{r4, r5, r6, pc}
  210b6e:	7a60      	ldrb	r0, [r4, #9]
  210b70:	f020 0001 	bic.w	r0, r0, #1
  210b74:	7260      	strb	r0, [r4, #9]
  210b76:	4628      	mov	r0, r5
  210b78:	f68e fa2a 	bl	9efd0 <A8ed57800>
  210b7c:	2000      	movs	r0, #0
  210b7e:	bd70      	pop	{r4, r5, r6, pc}

00210b80 <DHM_GetTxLmpListCnt>:
  210b80:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  210b84:	2400      	movs	r4, #0
  210b86:	4626      	mov	r6, r4
  210b88:	4630      	mov	r0, r6
  210b8a:	f665 f90c 	bl	75da6 <Af6f33800>
  210b8e:	0005      	movs	r5, r0
  210b90:	d019      	beq.n	210bc6 <DHM_GetTxLmpListCnt+0x46>
  210b92:	f66e f88e 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  210b96:	4607      	mov	r7, r0
  210b98:	f105 000c 	add.w	r0, r5, #12
  210b9c:	4680      	mov	r8, r0
  210b9e:	f66b fb05 	bl	7c1ac <slist_empty>
  210ba2:	b918      	cbnz	r0, 210bac <DHM_GetTxLmpListCnt+0x2c>
  210ba4:	4640      	mov	r0, r8
  210ba6:	f66b fb18 	bl	7c1da <slist_count>
  210baa:	4404      	add	r4, r0
  210bac:	f105 0008 	add.w	r0, r5, #8
  210bb0:	4605      	mov	r5, r0
  210bb2:	f66b fafb 	bl	7c1ac <slist_empty>
  210bb6:	b918      	cbnz	r0, 210bc0 <DHM_GetTxLmpListCnt+0x40>
  210bb8:	4628      	mov	r0, r5
  210bba:	f66b fb0e 	bl	7c1da <slist_count>
  210bbe:	4404      	add	r4, r0
  210bc0:	4638      	mov	r0, r7
  210bc2:	f66e f87a 	bl	7ecba <_tx_v7m_set_int>
  210bc6:	1c76      	adds	r6, r6, #1
  210bc8:	b2f6      	uxtb	r6, r6
  210bca:	2e0d      	cmp	r6, #13
  210bcc:	d3dc      	bcc.n	210b88 <DHM_GetTxLmpListCnt+0x8>
  210bce:	4620      	mov	r0, r4
  210bd0:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

00210bd4 <lc_checkScanEnable_patch>:
  210bd4:	b510      	push	{r4, lr}
  210bd6:	f7ff ffd3 	bl	210b80 <DHM_GetTxLmpListCnt>
  210bda:	4604      	mov	r4, r0
  210bdc:	2020      	movs	r0, #32
  210bde:	f5f1 fb7e 	bl	22de <Acafb7c00>
  210be2:	b108      	cbz	r0, 210be8 <lc_checkScanEnable_patch+0x14>
  210be4:	2c0a      	cmp	r4, #10
  210be6:	d909      	bls.n	210bfc <lc_checkScanEnable_patch+0x28>
  210be8:	4c05      	ldr	r4, [pc, #20]	@ (210c00 <lc_checkScanEnable_patch+0x2c>)
  210bea:	7ae0      	ldrb	r0, [r4, #11]
  210bec:	f664 fe45 	bl	7587a <A7abb2800>
  210bf0:	f665 f834 	bl	75c5c <Aa6129800>
  210bf4:	20ff      	movs	r0, #255	@ 0xff
  210bf6:	72e0      	strb	r0, [r4, #11]
  210bf8:	2000      	movs	r0, #0
  210bfa:	bd10      	pop	{r4, pc}
  210bfc:	2001      	movs	r0, #1
  210bfe:	bd10      	pop	{r4, pc}
  210c00:	002023f0 	.word	0x002023f0

00210c04 <_lm_GetFilteredRSSI>:
  210c04:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
  210c06:	4605      	mov	r5, r0
  210c08:	4601      	mov	r1, r0
  210c0a:	2000      	movs	r0, #0
  210c0c:	f6ac fb04 	bl	bd218 <A21817000>
  210c10:	4e14      	ldr	r6, [pc, #80]	@ (210c64 <_lm_GetFilteredRSSI+0x60>)
  210c12:	4604      	mov	r4, r0
  210c14:	f996 0000 	ldrsb.w	r0, [r6]
  210c18:	2803      	cmp	r0, #3
  210c1a:	dc1e      	bgt.n	210c5a <_lm_GetFilteredRSSI+0x56>
  210c1c:	4812      	ldr	r0, [pc, #72]	@ (210c68 <_lm_GetFilteredRSSI+0x64>)
  210c1e:	2108      	movs	r1, #8
  210c20:	6a80      	ldr	r0, [r0, #40]	@ 0x28
  210c22:	eb01 0080 	add.w	r0, r1, r0, lsl #2
  210c26:	f5f1 fb5a 	bl	22de <Acafb7c00>
  210c2a:	b1b0      	cbz	r0, 210c5a <_lm_GetFilteredRSSI+0x56>
  210c2c:	7830      	ldrb	r0, [r6, #0]
  210c2e:	1c40      	adds	r0, r0, #1
  210c30:	7030      	strb	r0, [r6, #0]
  210c32:	200c      	movs	r0, #12
  210c34:	f8ad 0000 	strh.w	r0, [sp]
  210c38:	4668      	mov	r0, sp
  210c3a:	9501      	str	r5, [sp, #4]
  210c3c:	f619 fd6a 	bl	2a714 <A4bd3b000>
  210c40:	f6a2 f963 	bl	b2f0a <A6dc08b00>
  210c44:	4a09      	ldr	r2, [pc, #36]	@ (210c6c <_lm_GetFilteredRSSI+0x68>)
  210c46:	4601      	mov	r1, r0
  210c48:	f895 00a4 	ldrb.w	r0, [r5, #164]	@ 0xa4
  210c4c:	6812      	ldr	r2, [r2, #0]
  210c4e:	ebc0 1000 	rsb	r0, r0, r0, lsl #4
  210c52:	eb02 00c0 	add.w	r0, r2, r0, lsl #3
  210c56:	f800 1c74 	strb.w	r1, [r0, #-116]
  210c5a:	f994 0020 	ldrsb.w	r0, [r4, #32]
  210c5e:	b004      	add	sp, #16
  210c60:	bd70      	pop	{r4, r5, r6, pc}
  210c62:	0000      	.short	0x0000
  210c64:	00206ccb 	.word	0x00206ccb
  210c68:	0020c88c 	.word	0x0020c88c
  210c6c:	00206850 	.word	0x00206850

00210c70 <gpio_lhlInterrupt_addin>:
  210c70:	e8bd 47fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, r9, sl, lr}
  210c74:	f000 b800 	b.w	210c78 <gpio_lhlInterrupt_patch>

00210c78 <gpio_lhlInterrupt_patch>:
  210c78:	e92d 47fc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, r9, sl, lr}
  210c7c:	f8df a0b4 	ldr.w	sl, [pc, #180]	@ 210d34 <gpio_lhlInterrupt_patch+0xbc>
  210c80:	2600      	movs	r6, #0
  210c82:	f64f 75ff 	movw	r5, #65535	@ 0xffff
  210c86:	f8da 0000 	ldr.w	r0, [sl]
  210c8a:	46a8      	mov	r8, r5
  210c8c:	2800      	cmp	r0, #0
  210c8e:	d04f      	beq.n	210d30 <gpio_lhlInterrupt_patch+0xb8>
  210c90:	4829      	ldr	r0, [pc, #164]	@ (210d38 <gpio_lhlInterrupt_patch+0xc0>)
  210c92:	7941      	ldrb	r1, [r0, #5]
  210c94:	b131      	cbz	r1, 210ca4 <gpio_lhlInterrupt_patch+0x2c>
  210c96:	7980      	ldrb	r0, [r0, #6]
  210c98:	2501      	movs	r5, #1
  210c9a:	ea4f 1810 	mov.w	r8, r0, lsr #4
  210c9e:	f000 000f 	and.w	r0, r0, #15
  210ca2:	4085      	lsls	r5, r0
  210ca4:	2400      	movs	r4, #0
  210ca6:	46e9      	mov	r9, sp
  210ca8:	b2e0      	uxtb	r0, r4
  210caa:	4607      	mov	r7, r0
  210cac:	f5f3 fc10 	bl	44d0 <gpio_getPortInterruptStatus>
  210cb0:	f829 0014 	strh.w	r0, [r9, r4, lsl #1]
  210cb4:	4601      	mov	r1, r0
  210cb6:	4544      	cmp	r4, r8
  210cb8:	d107      	bne.n	210cca <gpio_lhlInterrupt_patch+0x52>
  210cba:	43a9      	bics	r1, r5
  210cbc:	4638      	mov	r0, r7
  210cbe:	f5f3 faf9 	bl	42b4 <gpio_clearPortInterruptStatus>
  210cc2:	f839 0014 	ldrh.w	r0, [r9, r4, lsl #1]
  210cc6:	43a8      	bics	r0, r5
  210cc8:	e004      	b.n	210cd4 <gpio_lhlInterrupt_patch+0x5c>
  210cca:	4638      	mov	r0, r7
  210ccc:	f5f3 faf2 	bl	42b4 <gpio_clearPortInterruptStatus>
  210cd0:	f839 0014 	ldrh.w	r0, [r9, r4, lsl #1]
  210cd4:	b100      	cbz	r0, 210cd8 <gpio_lhlInterrupt_patch+0x60>
  210cd6:	2601      	movs	r6, #1
  210cd8:	1c64      	adds	r4, r4, #1
  210cda:	2c03      	cmp	r4, #3
  210cdc:	dbe4      	blt.n	210ca8 <gpio_lhlInterrupt_patch+0x30>
  210cde:	2e00      	cmp	r6, #0
  210ce0:	d026      	beq.n	210d30 <gpio_lhlInterrupt_patch+0xb8>
  210ce2:	f8da 7000 	ldr.w	r7, [sl]
  210ce6:	e021      	b.n	210d2c <gpio_lhlInterrupt_patch+0xb4>
  210ce8:	2400      	movs	r4, #0
  210cea:	eb07 0044 	add.w	r0, r7, r4, lsl #1
  210cee:	f839 5014 	ldrh.w	r5, [r9, r4, lsl #1]
  210cf2:	8800      	ldrh	r0, [r0, #0]
  210cf4:	4005      	ands	r5, r0
  210cf6:	d015      	beq.n	210d24 <gpio_lhlInterrupt_patch+0xac>
  210cf8:	2600      	movs	r6, #0
  210cfa:	f004 08ff 	and.w	r8, r4, #255	@ 0xff
  210cfe:	e00f      	b.n	210d20 <gpio_lhlInterrupt_patch+0xa8>
  210d00:	07e8      	lsls	r0, r5, #31
  210d02:	d00b      	beq.n	210d1c <gpio_lhlInterrupt_patch+0xa4>
  210d04:	b2f1      	uxtb	r1, r6
  210d06:	4640      	mov	r0, r8
  210d08:	f5f3 fbc0 	bl	448c <A70310700>
  210d0c:	0700      	lsls	r0, r0, #28
  210d0e:	d505      	bpl.n	210d1c <gpio_lhlInterrupt_patch+0xa4>
  210d10:	ea46 1004 	orr.w	r0, r6, r4, lsl #4
  210d14:	b2c1      	uxtb	r1, r0
  210d16:	68ba      	ldr	r2, [r7, #8]
  210d18:	68f8      	ldr	r0, [r7, #12]
  210d1a:	4790      	blx	r2
  210d1c:	086d      	lsrs	r5, r5, #1
  210d1e:	1c76      	adds	r6, r6, #1
  210d20:	2d00      	cmp	r5, #0
  210d22:	d1ed      	bne.n	210d00 <gpio_lhlInterrupt_patch+0x88>
  210d24:	1c64      	adds	r4, r4, #1
  210d26:	2c03      	cmp	r4, #3
  210d28:	dbdf      	blt.n	210cea <gpio_lhlInterrupt_patch+0x72>
  210d2a:	693f      	ldr	r7, [r7, #16]
  210d2c:	2f00      	cmp	r7, #0
  210d2e:	d1db      	bne.n	210ce8 <gpio_lhlInterrupt_patch+0x70>
  210d30:	e8bd 87fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, r9, sl, pc}
  210d34:	002058e4 	.word	0x002058e4
  210d38:	00200ba8 	.word	0x00200ba8

00210d3c <lhl_interruptHandler_addin>:
  210d3c:	f000 b800 	b.w	210d40 <lhl_interruptHandler_patch>

00210d40 <lhl_interruptHandler_patch>:
  210d40:	480c      	ldr	r0, [pc, #48]	@ (210d74 <lhl_interruptHandler_patch+0x34>)
  210d42:	b510      	push	{r4, lr}
  210d44:	6800      	ldr	r0, [r0, #0]
  210d46:	b130      	cbz	r0, 210d56 <lhl_interruptHandler_patch+0x16>
  210d48:	4780      	blx	r0
  210d4a:	f5f5 fe5d 	bl	6a08 <Ab42e4000>
  210d4e:	b910      	cbnz	r0, 210d56 <lhl_interruptHandler_patch+0x16>
  210d50:	2001      	movs	r0, #1
  210d52:	f5f5 fc77 	bl	6644 <A04e27e00>
  210d56:	2100      	movs	r1, #0
  210d58:	4807      	ldr	r0, [pc, #28]	@ (210d78 <lhl_interruptHandler_patch+0x38>)
  210d5a:	f5f5 fc8f 	bl	667c <A075c8000>
  210d5e:	2800      	cmp	r0, #0
  210d60:	d107      	bne.n	210d72 <lhl_interruptHandler_patch+0x32>
  210d62:	203a      	movs	r0, #58	@ 0x3a
  210d64:	f641 fa3b 	bl	521de <Af758a800>
  210d68:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  210d6c:	203a      	movs	r0, #58	@ 0x3a
  210d6e:	f641 ba99 	b.w	522a4 <Ac282ee00>
  210d72:	bd10      	pop	{r4, pc}
  210d74:	002064a0 	.word	0x002064a0
  210d78:	00006669 	.word	0x00006669

00210d7c <_rbg_init>:
  210d7c:	b570      	push	{r4, r5, r6, lr}
  210d7e:	4809      	ldr	r0, [pc, #36]	@ (210da4 <_rbg_init+0x28>)
  210d80:	6800      	ldr	r0, [r0, #0]
  210d82:	4c09      	ldr	r4, [pc, #36]	@ (210da8 <_rbg_init+0x2c>)
  210d84:	07c0      	lsls	r0, r0, #31
  210d86:	f04f 0501 	mov.w	r5, #1
  210d8a:	d008      	beq.n	210d9e <_rbg_init+0x22>
  210d8c:	f6a1 fb56 	bl	b243c <A94f39400>
  210d90:	4906      	ldr	r1, [pc, #24]	@ (210dac <_rbg_init+0x30>)
  210d92:	8809      	ldrh	r1, [r1, #0]
  210d94:	4288      	cmp	r0, r1
  210d96:	d902      	bls.n	210d9e <_rbg_init+0x22>
  210d98:	2000      	movs	r0, #0
  210d9a:	6020      	str	r0, [r4, #0]
  210d9c:	bd70      	pop	{r4, r5, r6, pc}
  210d9e:	6025      	str	r5, [r4, #0]
  210da0:	bd70      	pop	{r4, r5, r6, pc}
  210da2:	0000      	.short	0x0000
  210da4:	003382d8 	.word	0x003382d8
  210da8:	00352600 	.word	0x00352600
  210dac:	00205b58 	.word	0x00205b58

00210db0 <_sfi_write>:
  210db0:	e92d 47f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, lr}
  210db4:	4853      	ldr	r0, [pc, #332]	@ (210f04 <_sfi_write+0x154>)
  210db6:	b085      	sub	sp, #20
  210db8:	460d      	mov	r5, r1
  210dba:	7800      	ldrb	r0, [r0, #0]
  210dbc:	4616      	mov	r6, r2
  210dbe:	07c0      	lsls	r0, r0, #31
  210dc0:	d009      	beq.n	210dd6 <_sfi_write+0x26>
  210dc2:	b13e      	cbz	r6, 210dd4 <_sfi_write+0x24>
  210dc4:	4850      	ldr	r0, [pc, #320]	@ (210f08 <_sfi_write+0x158>)
  210dc6:	6803      	ldr	r3, [r0, #0]
  210dc8:	b143      	cbz	r3, 210ddc <_sfi_write+0x2c>
  210dca:	9805      	ldr	r0, [sp, #20]
  210dcc:	b008      	add	sp, #32
  210dce:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  210dd2:	4718      	bx	r3
  210dd4:	2000      	movs	r0, #0
  210dd6:	b008      	add	sp, #32
  210dd8:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  210ddc:	2000      	movs	r0, #0
  210dde:	f606 ffe8 	bl	17db2 <A9be6da00>
  210de2:	f8df 9128 	ldr.w	r9, [pc, #296]	@ 210f0c <_sfi_write+0x15c>
  210de6:	4f4a      	ldr	r7, [pc, #296]	@ (210f10 <_sfi_write+0x160>)
  210de8:	f899 0000 	ldrb.w	r0, [r9]
  210dec:	07c0      	lsls	r0, r0, #31
  210dee:	d002      	beq.n	210df6 <_sfi_write+0x46>
  210df0:	f607 f9be 	bl	18170 <Abea8a6c0>
  210df4:	e014      	b.n	210e20 <_sfi_write+0x70>
  210df6:	7838      	ldrb	r0, [r7, #0]
  210df8:	06c0      	lsls	r0, r0, #27
  210dfa:	d502      	bpl.n	210e02 <_sfi_write+0x52>
  210dfc:	f607 f8e1 	bl	17fc2 <A659fac00>
  210e00:	e00e      	b.n	210e20 <_sfi_write+0x70>
  210e02:	f607 f8d1 	bl	17fa8 <A3eb22c00>
  210e06:	f607 f8c1 	bl	17f8c <Aff865000>
  210e0a:	4604      	mov	r4, r0
  210e0c:	e006      	b.n	210e1c <_sfi_write+0x6c>
  210e0e:	f607 f8bd 	bl	17f8c <Aff865000>
  210e12:	4604      	mov	r4, r0
  210e14:	f606 ffa0 	bl	17d58 <A6d685300+0x22c>
  210e18:	f607 f8c6 	bl	17fa8 <A3eb22c00>
  210e1c:	07a0      	lsls	r0, r4, #30
  210e1e:	d5f6      	bpl.n	210e0e <_sfi_write+0x5e>
  210e20:	7838      	ldrb	r0, [r7, #0]
  210e22:	0641      	lsls	r1, r0, #25
  210e24:	d534      	bpl.n	210e90 <_sfi_write+0xe0>
  210e26:	0780      	lsls	r0, r0, #30
  210e28:	d501      	bpl.n	210e2e <_sfi_write+0x7e>
  210e2a:	2480      	movs	r4, #128	@ 0x80
  210e2c:	e001      	b.n	210e32 <_sfi_write+0x82>
  210e2e:	f44f 7480 	mov.w	r4, #256	@ 0x100
  210e32:	20fc      	movs	r0, #252	@ 0xfc
  210e34:	e000      	b.n	210e38 <_sfi_write+0x88>
  210e36:	0864      	lsrs	r4, r4, #1
  210e38:	4284      	cmp	r4, r0
  210e3a:	d8fc      	bhi.n	210e36 <_sfi_write+0x86>
  210e3c:	9805      	ldr	r0, [sp, #20]
  210e3e:	fbb0 f1f4 	udiv	r1, r0, r4
  210e42:	fb04 0011 	mls	r0, r4, r1, r0
  210e46:	1a27      	subs	r7, r4, r0
  210e48:	42b7      	cmp	r7, r6
  210e4a:	d900      	bls.n	210e4e <_sfi_write+0x9e>
  210e4c:	4637      	mov	r7, r6
  210e4e:	1bf0      	subs	r0, r6, r7
  210e50:	fbb0 f8f4 	udiv	r8, r0, r4
  210e54:	fb04 0a18 	mls	sl, r4, r8, r0
  210e58:	463a      	mov	r2, r7
  210e5a:	4629      	mov	r1, r5
  210e5c:	9805      	ldr	r0, [sp, #20]
  210e5e:	f607 f911 	bl	18084 <Af102ec00>
  210e62:	9805      	ldr	r0, [sp, #20]
  210e64:	443d      	add	r5, r7
  210e66:	4438      	add	r0, r7
  210e68:	9005      	str	r0, [sp, #20]
  210e6a:	e008      	b.n	210e7e <_sfi_write+0xce>
  210e6c:	4622      	mov	r2, r4
  210e6e:	4629      	mov	r1, r5
  210e70:	9805      	ldr	r0, [sp, #20]
  210e72:	f607 f907 	bl	18084 <Af102ec00>
  210e76:	9805      	ldr	r0, [sp, #20]
  210e78:	4425      	add	r5, r4
  210e7a:	4420      	add	r0, r4
  210e7c:	9005      	str	r0, [sp, #20]
  210e7e:	f1b8 0801 	subs.w	r8, r8, #1
  210e82:	d2f3      	bcs.n	210e6c <_sfi_write+0xbc>
  210e84:	4652      	mov	r2, sl
  210e86:	4629      	mov	r1, r5
  210e88:	9805      	ldr	r0, [sp, #20]
  210e8a:	f607 f8fb 	bl	18084 <Af102ec00>
  210e8e:	e02f      	b.n	210ef0 <_sfi_write+0x140>
  210e90:	2002      	movs	r0, #2
  210e92:	2400      	movs	r4, #0
  210e94:	f88d 0008 	strb.w	r0, [sp, #8]
  210e98:	2701      	movs	r7, #1
  210e9a:	e025      	b.n	210ee8 <_sfi_write+0x138>
  210e9c:	f607 f884 	bl	17fa8 <A3eb22c00>
  210ea0:	f89d 0016 	ldrb.w	r0, [sp, #22]
  210ea4:	f88d 0009 	strb.w	r0, [sp, #9]
  210ea8:	f89d 0015 	ldrb.w	r0, [sp, #21]
  210eac:	f88d 000a 	strb.w	r0, [sp, #10]
  210eb0:	f89d 0014 	ldrb.w	r0, [sp, #20]
  210eb4:	f88d 000b 	strb.w	r0, [sp, #11]
  210eb8:	f815 0b01 	ldrb.w	r0, [r5], #1
  210ebc:	f88d 000c 	strb.w	r0, [sp, #12]
  210ec0:	9805      	ldr	r0, [sp, #20]
  210ec2:	1c40      	adds	r0, r0, #1
  210ec4:	9005      	str	r0, [sp, #20]
  210ec6:	f607 f861 	bl	17f8c <Aff865000>
  210eca:	0780      	lsls	r0, r0, #30
  210ecc:	d5fb      	bpl.n	210ec6 <_sfi_write+0x116>
  210ece:	2305      	movs	r3, #5
  210ed0:	9700      	str	r7, [sp, #0]
  210ed2:	461a      	mov	r2, r3
  210ed4:	a902      	add	r1, sp, #8
  210ed6:	2001      	movs	r0, #1
  210ed8:	9701      	str	r7, [sp, #4]
  210eda:	f68d feba 	bl	9ec52 <A5cdf10c0>
  210ede:	f607 f855 	bl	17f8c <Aff865000>
  210ee2:	07c0      	lsls	r0, r0, #31
  210ee4:	d1fb      	bne.n	210ede <_sfi_write+0x12e>
  210ee6:	1c64      	adds	r4, r4, #1
  210ee8:	42b4      	cmp	r4, r6
  210eea:	d3d7      	bcc.n	210e9c <_sfi_write+0xec>
  210eec:	f607 f933 	bl	18156 <A09cdc100>
  210ef0:	f899 0000 	ldrb.w	r0, [r9]
  210ef4:	07c0      	lsls	r0, r0, #31
  210ef6:	d001      	beq.n	210efc <_sfi_write+0x14c>
  210ef8:	f607 f92b 	bl	18152 <Ac4a7e600>
  210efc:	f607 f8ed 	bl	180da <A2e364200>
  210f00:	4630      	mov	r0, r6
  210f02:	e768      	b.n	210dd6 <_sfi_write+0x26>
  210f04:	002058cc 	.word	0x002058cc
  210f08:	002058b8 	.word	0x002058b8
  210f0c:	0020587e 	.word	0x0020587e
  210f10:	002058b4 	.word	0x002058b4

00210f14 <pmu_epds_post_epds_wakeup_settings_fix>:
  210f14:	b570      	push	{r4, r5, r6, lr}
  210f16:	bb58      	cbnz	r0, 210f70 <pmu_epds_post_epds_wakeup_settings_fix+0x5c>
  210f18:	4e16      	ldr	r6, [pc, #88]	@ (210f74 <pmu_epds_post_epds_wakeup_settings_fix+0x60>)
  210f1a:	6830      	ldr	r0, [r6, #0]
  210f1c:	02c0      	lsls	r0, r0, #11
  210f1e:	d501      	bpl.n	210f24 <pmu_epds_post_epds_wakeup_settings_fix+0x10>
  210f20:	f5f3 fbb2 	bl	4688 <A62b5ee00>
  210f24:	6830      	ldr	r0, [r6, #0]
  210f26:	f44f 144e 	mov.w	r4, #3375104	@ 0x338000
  210f2a:	0380      	lsls	r0, r0, #14
  210f2c:	d50b      	bpl.n	210f46 <pmu_epds_post_epds_wakeup_settings_fix+0x32>
  210f2e:	4d12      	ldr	r5, [pc, #72]	@ (210f78 <pmu_epds_post_epds_wakeup_settings_fix+0x64>)
  210f30:	68a8      	ldr	r0, [r5, #8]
  210f32:	b140      	cbz	r0, 210f46 <pmu_epds_post_epds_wakeup_settings_fix+0x32>
  210f34:	f5f3 f859 	bl	3fea <A9ba5ac00>
  210f38:	68a8      	ldr	r0, [r5, #8]
  210f3a:	07c0      	lsls	r0, r0, #31
  210f3c:	d003      	beq.n	210f46 <pmu_epds_post_epds_wakeup_settings_fix+0x32>
  210f3e:	6820      	ldr	r0, [r4, #0]
  210f40:	f040 0001 	orr.w	r0, r0, #1
  210f44:	6020      	str	r0, [r4, #0]
  210f46:	6830      	ldr	r0, [r6, #0]
  210f48:	0300      	lsls	r0, r0, #12
  210f4a:	d504      	bpl.n	210f56 <pmu_epds_post_epds_wakeup_settings_fix+0x42>
  210f4c:	2000      	movs	r0, #0
  210f4e:	f5f3 fc6b 	bl	4828 <A7549dc00>
  210f52:	f5f3 fbbb 	bl	46cc <A6227f400>
  210f56:	f8d4 01ac 	ldr.w	r0, [r4, #428]	@ 0x1ac
  210f5a:	b948      	cbnz	r0, 210f70 <pmu_epds_post_epds_wakeup_settings_fix+0x5c>
  210f5c:	4807      	ldr	r0, [pc, #28]	@ (210f7c <pmu_epds_post_epds_wakeup_settings_fix+0x68>)
  210f5e:	7800      	ldrb	r0, [r0, #0]
  210f60:	f66e fdf7 	bl	7fb52 <Af2ef9a00>
  210f64:	4806      	ldr	r0, [pc, #24]	@ (210f80 <pmu_epds_post_epds_wakeup_settings_fix+0x6c>)
  210f66:	6800      	ldr	r0, [r0, #0]
  210f68:	f5fc f966 	bl	d238 <A125a7fe8>
  210f6c:	f5fc f989 	bl	d282 <A5ef17c00>
  210f70:	2000      	movs	r0, #0
  210f72:	bd70      	pop	{r4, r5, r6, pc}
  210f74:	00200bdc 	.word	0x00200bdc
  210f78:	00201c40 	.word	0x00201c40
  210f7c:	0020596c 	.word	0x0020596c
  210f80:	00203168 	.word	0x00203168

00210f84 <pmu_sleep_AttemptDeepSleep_addin>:
  210f84:	b401      	push	{r0}
  210f86:	f04f 0000 	mov.w	r0, #0
  210f8a:	f248 11ac 	movw	r1, #33196	@ 0x81ac
  210f8e:	f2c0 0133 	movt	r1, #51	@ 0x33
  210f92:	6008      	str	r0, [r1, #0]
  210f94:	bc01      	pop	{r0}
  210f96:	f679 f8af 	bl	8a0f8 <Ac36f2800+0x34fe>
  210f9a:	f5fc ffb7 	bl	df0c <A3a9e0e00+0x36>
  210f9e:	f5f2 bb58 	b.w	3652 <Ad0b9bc00+0x24f>
	...

00210fa4 <rfm_ProgramPllRamValues>:
  210fa4:	b510      	push	{r4, lr}
  210fa6:	f44f 02c0 	mov.w	r2, #6291456	@ 0x600000
  210faa:	2000      	movs	r0, #0
  210fac:	f8c2 03c8 	str.w	r0, [r2, #968]	@ 0x3c8
  210fb0:	f8c2 03cc 	str.w	r0, [r2, #972]	@ 0x3cc
  210fb4:	4907      	ldr	r1, [pc, #28]	@ (210fd4 <rfm_Radio_patch_init+0xa>)
  210fb6:	f44f 73b4 	mov.w	r3, #360	@ 0x168
  210fba:	5c0c      	ldrb	r4, [r1, r0]
  210fbc:	f8c2 43d0 	str.w	r4, [r2, #976]	@ 0x3d0
  210fc0:	1c40      	adds	r0, r0, #1
  210fc2:	4298      	cmp	r0, r3
  210fc4:	d3f9      	bcc.n	210fba <rfm_ProgramPllRamValues+0x16>
  210fc6:	bd10      	pop	{r4, pc}

00210fc8 <rfm_RadioInitPost_patch>:
  210fc8:	e7ec      	b.n	210fa4 <rfm_ProgramPllRamValues>

00210fca <rfm_Radio_patch_init>:
  210fca:	f2af 0003 	subw	r0, pc, #3
  210fce:	4902      	ldr	r1, [pc, #8]	@ (210fd8 <rfm_Radio_patch_init+0xe>)
  210fd0:	6008      	str	r0, [r1, #0]
  210fd2:	4770      	bx	lr
  210fd4:	00210108 	.word	0x00210108
  210fd8:	00204698 	.word	0x00204698

00210fdc <wiced_internal_btm_management_cback_patch>:
  210fdc:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
  210fe0:	4d30      	ldr	r5, [pc, #192]	@ (2110a4 <wiced_internal_btm_management_cback_patch+0xc8>)
  210fe2:	b0a5      	sub	sp, #148	@ 0x94
  210fe4:	4681      	mov	r9, r0
  210fe6:	686f      	ldr	r7, [r5, #4]
  210fe8:	460e      	mov	r6, r1
  210fea:	2400      	movs	r4, #0
  210fec:	b127      	cbz	r7, 210ff8 <wiced_internal_btm_management_cback_patch+0x1c>
  210fee:	2301      	movs	r3, #1
  210ff0:	2200      	movs	r2, #0
  210ff2:	47b8      	blx	r7
  210ff4:	0004      	movs	r4, r0
  210ff6:	d10f      	bne.n	211018 <wiced_internal_btm_management_cback_patch+0x3c>
  210ff8:	4648      	mov	r0, r9
  210ffa:	f1b9 0f0b 	cmp.w	r9, #11
  210ffe:	d00e      	beq.n	21101e <wiced_internal_btm_management_cback_patch+0x42>
  211000:	4631      	mov	r1, r6
  211002:	f62d ffbf 	bl	3ef84 <wiced_internal_btm_management_cback>
  211006:	686c      	ldr	r4, [r5, #4]
  211008:	4607      	mov	r7, r0
  21100a:	b124      	cbz	r4, 211016 <wiced_internal_btm_management_cback_patch+0x3a>
  21100c:	4602      	mov	r2, r0
  21100e:	2300      	movs	r3, #0
  211010:	4631      	mov	r1, r6
  211012:	4648      	mov	r0, r9
  211014:	47a0      	blx	r4
  211016:	4638      	mov	r0, r7
  211018:	b025      	add	sp, #148	@ 0x94
  21101a:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
  21101e:	7930      	ldrb	r0, [r6, #4]
  211020:	4f21      	ldr	r7, [pc, #132]	@ (2110a8 <wiced_internal_btm_management_cback_patch+0xcc>)
  211022:	2802      	cmp	r0, #2
  211024:	d135      	bne.n	211092 <wiced_internal_btm_management_cback_patch+0xb6>
  211026:	f8df 8084 	ldr.w	r8, [pc, #132]	@ 2110ac <wiced_internal_btm_management_cback_patch+0xd0>
  21102a:	f8d8 0000 	ldr.w	r0, [r8]
  21102e:	b378      	cbz	r0, 211090 <wiced_internal_btm_management_cback_patch+0xb4>
  211030:	7ab0      	ldrb	r0, [r6, #10]
  211032:	2500      	movs	r5, #0
  211034:	bb48      	cbnz	r0, 21108a <wiced_internal_btm_management_cback_patch+0xae>
  211036:	4668      	mov	r0, sp
  211038:	f62d fed3 	bl	3ede2 <Aa9ef4e00>
  21103c:	f89d 0006 	ldrb.w	r0, [sp, #6]
  211040:	b1a8      	cbz	r0, 21106e <wiced_internal_btm_management_cback_patch+0x92>
  211042:	9522      	str	r5, [sp, #136]	@ 0x88
  211044:	2206      	movs	r2, #6
  211046:	a922      	add	r1, sp, #136	@ 0x88
  211048:	f10d 001a 	add.w	r0, sp, #26
  21104c:	9523      	str	r5, [sp, #140]	@ 0x8c
  21104e:	f66c ff3b 	bl	7dec8 <memcmp>
  211052:	b960      	cbnz	r0, 21106e <wiced_internal_btm_management_cback_patch+0x92>
  211054:	4668      	mov	r0, sp
  211056:	f629 fe59 	bl	3ad0c <Afe42d780>
  21105a:	b140      	cbz	r0, 21106e <wiced_internal_btm_management_cback_patch+0x92>
  21105c:	f8d0 100e 	ldr.w	r1, [r0, #14]
  211060:	f8cd 101a 	str.w	r1, [sp, #26]
  211064:	8a40      	ldrh	r0, [r0, #18]
  211066:	f8ad 001e 	strh.w	r0, [sp, #30]
  21106a:	f88d 5019 	strb.w	r5, [sp, #25]
  21106e:	6838      	ldr	r0, [r7, #0]
  211070:	b158      	cbz	r0, 21108a <wiced_internal_btm_management_cback_patch+0xae>
  211072:	9522      	str	r5, [sp, #136]	@ 0x88
  211074:	2206      	movs	r2, #6
  211076:	a922      	add	r1, sp, #136	@ 0x88
  211078:	4668      	mov	r0, sp
  21107a:	9523      	str	r5, [sp, #140]	@ 0x8c
  21107c:	f66c ff24 	bl	7dec8 <memcmp>
  211080:	b118      	cbz	r0, 21108a <wiced_internal_btm_management_cback_patch+0xae>
  211082:	683a      	ldr	r2, [r7, #0]
  211084:	4669      	mov	r1, sp
  211086:	2012      	movs	r0, #18
  211088:	4790      	blx	r2
  21108a:	f8c8 5000 	str.w	r5, [r8]
  21108e:	e002      	b.n	211096 <wiced_internal_btm_management_cback_patch+0xba>
  211090:	e7ff      	b.n	211092 <wiced_internal_btm_management_cback_patch+0xb6>
  211092:	2001      	movs	r0, #1
  211094:	7068      	strb	r0, [r5, #1]
  211096:	683a      	ldr	r2, [r7, #0]
  211098:	b112      	cbz	r2, 2110a0 <wiced_internal_btm_management_cback_patch+0xc4>
  21109a:	4631      	mov	r1, r6
  21109c:	4648      	mov	r0, r9
  21109e:	4790      	blx	r2
  2110a0:	4620      	mov	r0, r4
  2110a2:	e7b9      	b.n	211018 <wiced_internal_btm_management_cback_patch+0x3c>
  2110a4:	00210270 	.word	0x00210270
  2110a8:	00206264 	.word	0x00206264
  2110ac:	00206254 	.word	0x00206254

002110b0 <tca_taskState1_new>:
  2110b0:	e92d 5ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  2110b4:	f8df 809c 	ldr.w	r8, [pc, #156]	@ 211154 <tca_taskState1_new+0xa4>
  2110b8:	4925      	ldr	r1, [pc, #148]	@ (211150 <tca_taskState1_new+0xa0>)
  2110ba:	4683      	mov	fp, r0
  2110bc:	2500      	movs	r5, #0
  2110be:	f8d8 0000 	ldr.w	r0, [r8]
  2110c2:	6008      	str	r0, [r1, #0]
  2110c4:	462c      	mov	r4, r5
  2110c6:	4f24      	ldr	r7, [pc, #144]	@ (211158 <tca_taskState1_new+0xa8>)
  2110c8:	4e24      	ldr	r6, [pc, #144]	@ (21115c <tca_taskState1_new+0xac>)
  2110ca:	f8df 9094 	ldr.w	r9, [pc, #148]	@ 211160 <tca_taskState1_new+0xb0>
  2110ce:	f64f 7aef 	movw	sl, #65519	@ 0xffef
  2110d2:	e011      	b.n	2110f8 <tca_taskState1_new+0x48>
  2110d4:	f8d9 1000 	ldr.w	r1, [r9]
  2110d8:	ea01 010a 	and.w	r1, r1, sl
  2110dc:	f8c9 1000 	str.w	r1, [r9]
  2110e0:	f8d9 1000 	ldr.w	r1, [r9]
  2110e4:	f041 0110 	orr.w	r1, r1, #16
  2110e8:	f8c9 1000 	str.w	r1, [r9]
  2110ec:	6830      	ldr	r0, [r6, #0]
  2110ee:	68c0      	ldr	r0, [r0, #12]
  2110f0:	4780      	blx	r0
  2110f2:	1c64      	adds	r4, r4, #1
  2110f4:	4405      	add	r5, r0
  2110f6:	b2e4      	uxtb	r4, r4
  2110f8:	6838      	ldr	r0, [r7, #0]
  2110fa:	4284      	cmp	r4, r0
  2110fc:	d3ea      	bcc.n	2110d4 <tca_taskState1_new+0x24>
  2110fe:	fbb5 f0f0 	udiv	r0, r5, r0
  211102:	b2c1      	uxtb	r1, r0
  211104:	4817      	ldr	r0, [pc, #92]	@ (211164 <tca_taskState1_new+0xb4>)
  211106:	f888 1000 	strb.w	r1, [r8]
  21110a:	4644      	mov	r4, r8
  21110c:	7800      	ldrb	r0, [r0, #0]
  21110e:	0680      	lsls	r0, r0, #26
  211110:	d507      	bpl.n	211122 <tca_taskState1_new+0x72>
  211112:	4815      	ldr	r0, [pc, #84]	@ (211168 <tca_taskState1_new+0xb8>)
  211114:	6832      	ldr	r2, [r6, #0]
  211116:	6800      	ldr	r0, [r0, #0]
  211118:	6912      	ldr	r2, [r2, #16]
  21111a:	f3c0 00c0 	ubfx	r0, r0, #3, #1
  21111e:	4790      	blx	r2
  211120:	7020      	strb	r0, [r4, #0]
  211122:	6831      	ldr	r1, [r6, #0]
  211124:	7820      	ldrb	r0, [r4, #0]
  211126:	6949      	ldr	r1, [r1, #20]
  211128:	4788      	blx	r1
  21112a:	4605      	mov	r5, r0
  21112c:	6830      	ldr	r0, [r6, #0]
  21112e:	6981      	ldr	r1, [r0, #24]
  211130:	4788      	blx	r1
  211132:	4628      	mov	r0, r5
  211134:	f6af ff64 	bl	c1000 <A0b55ea00>
  211138:	70a0      	strb	r0, [r4, #2]
  21113a:	f1a0 0132 	sub.w	r1, r0, #50	@ 0x32
  21113e:	7061      	strb	r1, [r4, #1]
  211140:	6831      	ldr	r1, [r6, #0]
  211142:	69c9      	ldr	r1, [r1, #28]
  211144:	4788      	blx	r1
  211146:	2102      	movs	r1, #2
  211148:	f88b 1028 	strb.w	r1, [fp, #40]	@ 0x28
  21114c:	e8bd 9ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
  211150:	00205e06 	.word	0x00205e06
  211154:	00205e02 	.word	0x00205e02
  211158:	002103ac 	.word	0x002103ac
  21115c:	00205694 	.word	0x00205694
  211160:	00600728 	.word	0x00600728
  211164:	00200b64 	.word	0x00200b64
  211168:	00205db0 	.word	0x00205db0

0021116c <tsensor_equationInit_new>:
  21116c:	b510      	push	{r4, lr}
  21116e:	20ff      	movs	r0, #255	@ 0xff
  211170:	f60f ff59 	bl	21026 <A524fb200>
  211174:	4809      	ldr	r0, [pc, #36]	@ (21119c <tsensor_init_new+0x1a>)
  211176:	4908      	ldr	r1, [pc, #32]	@ (211198 <tsensor_init_new+0x16>)
  211178:	6001      	str	r1, [r0, #0]
  21117a:	f640 2198 	movw	r1, #2712	@ 0xa98
  21117e:	6041      	str	r1, [r0, #4]
  211180:	bd10      	pop	{r4, pc}

00211182 <tsensor_init_new>:
  211182:	4807      	ldr	r0, [pc, #28]	@ (2111a0 <tsensor_init_new+0x1e>)
  211184:	2100      	movs	r1, #0
  211186:	6001      	str	r1, [r0, #0]
  211188:	4805      	ldr	r0, [pc, #20]	@ (2111a0 <tsensor_init_new+0x1e>)
  21118a:	3024      	adds	r0, #36	@ 0x24
  21118c:	6001      	str	r1, [r0, #0]
  21118e:	6001      	str	r1, [r0, #0]
  211190:	2106      	movs	r1, #6
  211192:	6001      	str	r1, [r0, #0]
  211194:	4770      	bx	lr
  211196:	0000      	.short	0x0000
  211198:	ffff6000 	.word	0xffff6000
  21119c:	00205660 	.word	0x00205660
  2111a0:	00600704 	.word	0x00600704

002111a4 <g_tsensor_funcTable_new>:
  2111a4:	0021116d 000bf717 00211183 000bf751     m.!.......!.Q...
  2111b4:	000bf775 000bf7b3 000bf7d7 000bf7eb     u...............
  2111c4:	000bf825 000bf7f3                       %.......
