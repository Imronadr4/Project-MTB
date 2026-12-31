
C:/Users/andriansyah/Documents/Lev3/Type2/ch09_ex01_ota/build/CYW920819M2EVB-01/Debug/app.elf:     file format elf32-littlearm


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
  501494:	00508345 	.word	0x00508345
  501498:	00270acd 	.word	0x00270acd
  50149c:	005076e5 	.word	0x005076e5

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
  5016d8:	f50f b90a 	b.w	2108f0 <lm_HandleLmpAuRandPdu_patch>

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
  501750:	f50f fa80 	bl	210c54 <lc_checkScanEnable_patch>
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
  50182e:	f048 8797 	bne.w	50a760 <___veneer>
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
  5019a2:	f716 b1ea 	b.w	17d7a <A43917c00+0x22>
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
  501af4:	f004 ffa0 	bl	506a38 <is_use_rts_cts_flow_control>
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
  501bd0:	00210138 	.word	0x00210138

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
  5020d0:	0050af28 	.word	0x0050af28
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
  502154:	0050af38 	.word	0x0050af38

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
  50244c:	00210139 	.word	0x00210139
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
  502ce0:	0021124c 	.word	0x0021124c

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
  503288:	0021013c 	.word	0x0021013c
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
  503994:	00210140 	.word	0x00210140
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
  503b54:	0021015c 	.word	0x0021015c
  503b58:	00211538 	.word	0x00211538
  503b5c:	00210144 	.word	0x00210144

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
  503bfc:	00210148 	.word	0x00210148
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
  503ca0:	0021015c 	.word	0x0021015c
  503ca4:	00211544 	.word	0x00211544
  503ca8:	0021014c 	.word	0x0021014c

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
  503ccc:	0021015c 	.word	0x0021015c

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
  503d70:	0021015c 	.word	0x0021015c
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
  504308:	0050af70 	.word	0x0050af70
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
  5043f8:	0021124c 	.word	0x0021124c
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
  504970:	00210150 	.word	0x00210150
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
  504ce6:	f002 fb72 	bl	5073ce <bcs_isr_fn_replace_init>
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
  504d2c:	00507459 	.word	0x00507459
  504d30:	002067a8 	.word	0x002067a8
  504d34:	00200f12 	.word	0x00200f12
  504d38:	00507409 	.word	0x00507409
  504d3c:	00207e68 	.word	0x00207e68
  504d40:	00206ad8 	.word	0x00206ad8
  504d44:	0021015c 	.word	0x0021015c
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
  504f2c:	00210168 	.word	0x00210168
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
  505080:	0021016c 	.word	0x0021016c
  505084:	00200ba0 	.word	0x00200ba0
  505088:	0033812c 	.word	0x0033812c
  50508c:	00210f95 	.word	0x00210f95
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
  5050cc:	00210170 	.word	0x00210170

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
  505278:	00210172 	.word	0x00210172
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
  5054d8:	00210174 	.word	0x00210174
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
  505afc:	00210134 	.word	0x00210134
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
  505b82:	f000 fe98 	bl	5068b6 <wiced_hal_puart_restore>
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
  505bfa:	f000 fdf3 	bl	5067e4 <wiced_hal_mia_is_reset_reason_hid_timeout>
  505bfe:	b108      	cbz	r0, 505c04 <wiced_sleep_hid_off_wake_reason+0x16>
  505c00:	2001      	movs	r0, #1
  505c02:	bd10      	pop	{r4, pc}
  505c04:	2002      	movs	r0, #2
  505c06:	bd10      	pop	{r4, pc}
  505c08:	00206238 	.word	0x00206238
  505c0c:	00210178 	.word	0x00210178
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
  505c74:	0050af78 	.word	0x0050af78
  505c78:	81000304 	.word	0x81000304

00505c7c <ef_ecc_vs_delete_with_bcs_pause>:
  505c7c:	b570      	push	{r4, r5, r6, lr}
  505c7e:	4605      	mov	r5, r0
  505c80:	2001      	movs	r0, #1
  505c82:	f000 fa1a 	bl	5060ba <lm_bcsPauseOrUnpauseAndWait>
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
  505ca4:	f000 fa09 	bl	5060ba <lm_bcsPauseOrUnpauseAndWait>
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
  505cc6:	f000 f9f8 	bl	5060ba <lm_bcsPauseOrUnpauseAndWait>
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
  505cee:	f000 f9e4 	bl	5060ba <lm_bcsPauseOrUnpauseAndWait>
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

00505e08 <wiced_ofu_pet_watchdog>:
  505e08:	f6fb b694 	b.w	1b34 <Ad5fc7000>

00505e0c <wiced_ofu_reset_device>:
  505e0c:	b508      	push	{r3, lr}
  505e0e:	4893      	ldr	r0, [pc, #588]	@ (50605c <wiced_ofu_leave_eflash_write_or_erase+0x16>)
  505e10:	9000      	str	r0, [sp, #0]
  505e12:	22ff      	movs	r2, #255	@ 0xff
  505e14:	4669      	mov	r1, sp
  505e16:	f44f 70bc 	mov.w	r0, #376	@ 0x178
  505e1a:	f707 f04e 	bl	ceba <A39566400>
  505e1e:	f7cd f56e 	bl	d38fe <wiced_hal_wdog_reset_system>
  505e22:	bd08      	pop	{r3, pc}

00505e24 <wiced_ofu_sflash_init>:
  505e24:	b510      	push	{r4, lr}
  505e26:	4604      	mov	r4, r0
  505e28:	f711 f796 	bl	17d58 <A43917c00>
  505e2c:	4620      	mov	r0, r4
  505e2e:	f711 f7ac 	bl	17d8a <A09924680>
  505e32:	4c8b      	ldr	r4, [pc, #556]	@ (506060 <wiced_ofu_leave_eflash_write_or_erase+0x1a>)
  505e34:	2055      	movs	r0, #85	@ 0x55
  505e36:	7020      	strb	r0, [r4, #0]
  505e38:	4620      	mov	r0, r4
  505e3a:	f711 f7e9 	bl	17e10 <A9b3eec00>
  505e3e:	2800      	cmp	r0, #0
  505e40:	d011      	beq.n	505e66 <wiced_ofu_sflash_init+0x42>
  505e42:	7820      	ldrb	r0, [r4, #0]
  505e44:	28c8      	cmp	r0, #200	@ 0xc8
  505e46:	d102      	bne.n	505e4e <wiced_ofu_sflash_init+0x2a>
  505e48:	7860      	ldrb	r0, [r4, #1]
  505e4a:	2864      	cmp	r0, #100	@ 0x64
  505e4c:	d003      	beq.n	505e56 <wiced_ofu_sflash_init+0x32>
  505e4e:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  505e52:	f712 b029 	b.w	17ea8 <A2e09a400>
  505e56:	4983      	ldr	r1, [pc, #524]	@ (506064 <wiced_ofu_leave_eflash_write_or_erase+0x1e>)
  505e58:	20ec      	movs	r0, #236	@ 0xec
  505e5a:	7008      	strb	r0, [r1, #0]
  505e5c:	4882      	ldr	r0, [pc, #520]	@ (506068 <wiced_ofu_leave_eflash_write_or_erase+0x22>)
  505e5e:	7801      	ldrb	r1, [r0, #0]
  505e60:	f041 0101 	orr.w	r1, r1, #1
  505e64:	7001      	strb	r1, [r0, #0]
  505e66:	bd10      	pop	{r4, pc}

00505e68 <wiced_ofu_get_ds1_offset>:
  505e68:	4880      	ldr	r0, [pc, #512]	@ (50606c <wiced_ofu_leave_eflash_write_or_erase+0x26>)
  505e6a:	69c0      	ldr	r0, [r0, #28]
  505e6c:	f5a0 00a0 	sub.w	r0, r0, #5242880	@ 0x500000
  505e70:	4770      	bx	lr

00505e72 <wiced_ofu_set_post_config_callback>:
  505e72:	497f      	ldr	r1, [pc, #508]	@ (506070 <wiced_ofu_leave_eflash_write_or_erase+0x2a>)
  505e74:	6008      	str	r0, [r1, #0]
  505e76:	4770      	bx	lr

00505e78 <wiced_ofu_get_external_storage_context_size>:
  505e78:	f44f 70a2 	mov.w	r0, #324	@ 0x144
  505e7c:	4770      	bx	lr

00505e7e <rand128>:
  505e7e:	b570      	push	{r4, r5, r6, lr}
  505e80:	4604      	mov	r4, r0
  505e82:	2500      	movs	r5, #0
  505e84:	f7ac f36d 	bl	b2562 <Ad33bd000>
  505e88:	1c6d      	adds	r5, r5, #1
  505e8a:	f844 0b04 	str.w	r0, [r4], #4
  505e8e:	2d04      	cmp	r5, #4
  505e90:	dbf8      	blt.n	505e84 <rand128+0x6>
  505e92:	bd70      	pop	{r4, r5, r6, pc}

00505e94 <wiced_ofu_new_external_storage_key>:
  505e94:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  505e98:	460d      	mov	r5, r1
  505e9a:	2601      	movs	r6, #1
  505e9c:	4614      	mov	r4, r2
  505e9e:	f44f 71a2 	mov.w	r1, #324	@ 0x144
  505ea2:	f102 0718 	add.w	r7, r2, #24
  505ea6:	2d02      	cmp	r5, #2
  505ea8:	d005      	beq.n	505eb6 <wiced_ofu_new_external_storage_key+0x22>
  505eaa:	2d01      	cmp	r5, #1
  505eac:	d006      	beq.n	505ebc <wiced_ofu_new_external_storage_key+0x28>
  505eae:	2600      	movs	r6, #0
  505eb0:	4630      	mov	r0, r6
  505eb2:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  505eb6:	f104 0028 	add.w	r0, r4, #40	@ 0x28
  505eba:	e001      	b.n	505ec0 <wiced_ofu_new_external_storage_key+0x2c>
  505ebc:	f104 002c 	add.w	r0, r4, #44	@ 0x2c
  505ec0:	4680      	mov	r8, r0
  505ec2:	4620      	mov	r0, r4
  505ec4:	f77a f070 	bl	7ffa8 <__aeabi_memclr>
  505ec8:	6025      	str	r5, [r4, #0]
  505eca:	4638      	mov	r0, r7
  505ecc:	463c      	mov	r4, r7
  505ece:	f7ff ffd6 	bl	505e7e <rand128>
  505ed2:	2280      	movs	r2, #128	@ 0x80
  505ed4:	4621      	mov	r1, r4
  505ed6:	4640      	mov	r0, r8
  505ed8:	f7d6 f17b 	bl	dc1d2 <A7983b000>
  505edc:	e7e8      	b.n	505eb0 <wiced_ofu_new_external_storage_key+0x1c>

00505ede <wiced_ofu_store_external_storage_key>:
  505ede:	b538      	push	{r3, r4, r5, lr}
  505ee0:	4602      	mov	r2, r0
  505ee2:	f44f 74a2 	mov.w	r4, #324	@ 0x144
  505ee6:	466b      	mov	r3, sp
  505ee8:	4621      	mov	r1, r4
  505eea:	f44f 5048 	mov.w	r0, #12800	@ 0x3200
  505eee:	f784 f352 	bl	8a596 <wiced_hal_write_nvram>
  505ef2:	f8bd 1000 	ldrh.w	r1, [sp]
  505ef6:	b919      	cbnz	r1, 505f00 <wiced_ofu_store_external_storage_key+0x22>
  505ef8:	42a0      	cmp	r0, r4
  505efa:	d101      	bne.n	505f00 <wiced_ofu_store_external_storage_key+0x22>
  505efc:	2001      	movs	r0, #1
  505efe:	bd38      	pop	{r3, r4, r5, pc}
  505f00:	2000      	movs	r0, #0
  505f02:	bd38      	pop	{r3, r4, r5, pc}

00505f04 <wiced_ofu_restore_external_storage_key>:
  505f04:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  505f06:	4604      	mov	r4, r0
  505f08:	485a      	ldr	r0, [pc, #360]	@ (506074 <wiced_ofu_leave_eflash_write_or_erase+0x2e>)
  505f0a:	7800      	ldrb	r0, [r0, #0]
  505f0c:	b908      	cbnz	r0, 505f12 <wiced_ofu_restore_external_storage_key+0xe>
  505f0e:	f705 f316 	bl	b53e <A1b904400>
  505f12:	466b      	mov	r3, sp
  505f14:	4622      	mov	r2, r4
  505f16:	f44f 71a2 	mov.w	r1, #324	@ 0x144
  505f1a:	f44f 5048 	mov.w	r0, #12800	@ 0x3200
  505f1e:	f784 f348 	bl	8a5b2 <wiced_hal_read_nvram>
  505f22:	b2c5      	uxtb	r5, r0
  505f24:	f8bd 0000 	ldrh.w	r0, [sp]
  505f28:	b9e8      	cbnz	r0, 505f66 <wiced_ofu_restore_external_storage_key+0x62>
  505f2a:	6823      	ldr	r3, [r4, #0]
  505f2c:	f44f 718c 	mov.w	r1, #280	@ 0x118
  505f30:	f104 0618 	add.w	r6, r4, #24
  505f34:	2b01      	cmp	r3, #1
  505f36:	d005      	beq.n	505f44 <wiced_ofu_restore_external_storage_key+0x40>
  505f38:	2b02      	cmp	r3, #2
  505f3a:	d005      	beq.n	505f48 <wiced_ofu_restore_external_storage_key+0x44>
  505f3c:	2028      	movs	r0, #40	@ 0x28
  505f3e:	f8ad 0000 	strh.w	r0, [sp]
  505f42:	e010      	b.n	505f66 <wiced_ofu_restore_external_storage_key+0x62>
  505f44:	342c      	adds	r4, #44	@ 0x2c
  505f46:	e000      	b.n	505f4a <wiced_ofu_restore_external_storage_key+0x46>
  505f48:	3428      	adds	r4, #40	@ 0x28
  505f4a:	4620      	mov	r0, r4
  505f4c:	f77a f02c 	bl	7ffa8 <__aeabi_memclr>
  505f50:	2280      	movs	r2, #128	@ 0x80
  505f52:	4631      	mov	r1, r6
  505f54:	4620      	mov	r0, r4
  505f56:	f7d6 f13c 	bl	dc1d2 <A7983b000>
  505f5a:	f8bd 0000 	ldrh.w	r0, [sp]
  505f5e:	b910      	cbnz	r0, 505f66 <wiced_ofu_restore_external_storage_key+0x62>
  505f60:	b10d      	cbz	r5, 505f66 <wiced_ofu_restore_external_storage_key+0x62>
  505f62:	2001      	movs	r0, #1
  505f64:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  505f66:	2000      	movs	r0, #0
  505f68:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}

00505f6a <wiced_ofu_delete_external_storage_key>:
  505f6a:	b508      	push	{r3, lr}
  505f6c:	4669      	mov	r1, sp
  505f6e:	f44f 5048 	mov.w	r0, #12800	@ 0x3200
  505f72:	f784 f32b 	bl	8a5cc <wiced_hal_delete_nvram>
  505f76:	f8bd 0000 	ldrh.w	r0, [sp]
  505f7a:	b108      	cbz	r0, 505f80 <wiced_ofu_delete_external_storage_key+0x16>
  505f7c:	2000      	movs	r0, #0
  505f7e:	bd08      	pop	{r3, pc}
  505f80:	2001      	movs	r0, #1
  505f82:	bd08      	pop	{r3, pc}

00505f84 <wiced_ofu_crypt>:
  505f84:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  505f88:	4690      	mov	r8, r2
  505f8a:	e9dd 520a 	ldrd	r5, r2, [sp, #40]	@ 0x28
  505f8e:	461e      	mov	r6, r3
  505f90:	4691      	mov	r9, r2
  505f92:	f852 3b08 	ldr.w	r3, [r2], #8
  505f96:	2400      	movs	r4, #0
  505f98:	2b01      	cmp	r3, #1
  505f9a:	d002      	beq.n	505fa2 <wiced_ofu_crypt+0x1e>
  505f9c:	2b02      	cmp	r3, #2
  505f9e:	d033      	beq.n	506008 <wiced_ofu_crypt+0x84>
  505fa0:	e040      	b.n	506024 <wiced_ofu_crypt+0xa0>
  505fa2:	f899 4028 	ldrb.w	r4, [r9, #40]	@ 0x28
  505fa6:	f109 0a2c 	add.w	sl, r9, #44	@ 0x2c
  505faa:	4617      	mov	r7, r2
  505fac:	b988      	cbnz	r0, 505fd2 <wiced_ofu_crypt+0x4e>
  505fae:	e025      	b.n	505ffc <wiced_ofu_crypt+0x78>
  505fb0:	b92c      	cbnz	r4, 505fbe <wiced_ofu_crypt+0x3a>
  505fb2:	463b      	mov	r3, r7
  505fb4:	461a      	mov	r2, r3
  505fb6:	2101      	movs	r1, #1
  505fb8:	4650      	mov	r0, sl
  505fba:	f7d6 f260 	bl	dc47e <A1ba2d800>
  505fbe:	5d38      	ldrb	r0, [r7, r4]
  505fc0:	f816 1b01 	ldrb.w	r1, [r6], #1
  505fc4:	4048      	eors	r0, r1
  505fc6:	f805 0b01 	strb.w	r0, [r5], #1
  505fca:	5538      	strb	r0, [r7, r4]
  505fcc:	1c64      	adds	r4, r4, #1
  505fce:	f004 040f 	and.w	r4, r4, #15
  505fd2:	f1b8 0801 	subs.w	r8, r8, #1
  505fd6:	d2eb      	bcs.n	505fb0 <wiced_ofu_crypt+0x2c>
  505fd8:	e013      	b.n	506002 <wiced_ofu_crypt+0x7e>
  505fda:	b92c      	cbnz	r4, 505fe8 <wiced_ofu_crypt+0x64>
  505fdc:	463b      	mov	r3, r7
  505fde:	461a      	mov	r2, r3
  505fe0:	2101      	movs	r1, #1
  505fe2:	4650      	mov	r0, sl
  505fe4:	f7d6 f24b 	bl	dc47e <A1ba2d800>
  505fe8:	f816 0b01 	ldrb.w	r0, [r6], #1
  505fec:	5d39      	ldrb	r1, [r7, r4]
  505fee:	4041      	eors	r1, r0
  505ff0:	f805 1b01 	strb.w	r1, [r5], #1
  505ff4:	5538      	strb	r0, [r7, r4]
  505ff6:	1c64      	adds	r4, r4, #1
  505ff8:	f004 040f 	and.w	r4, r4, #15
  505ffc:	f1b8 0801 	subs.w	r8, r8, #1
  506000:	d2eb      	bcs.n	505fda <wiced_ofu_crypt+0x56>
  506002:	f889 4028 	strb.w	r4, [r9, #40]	@ 0x28
  506006:	e00c      	b.n	506022 <wiced_ofu_crypt+0x9e>
  506008:	2300      	movs	r3, #0
  50600a:	6013      	str	r3, [r2, #0]
  50600c:	6051      	str	r1, [r2, #4]
  50600e:	6093      	str	r3, [r2, #8]
  506010:	60d1      	str	r1, [r2, #12]
  506012:	f109 0028 	add.w	r0, r9, #40	@ 0x28
  506016:	4633      	mov	r3, r6
  506018:	4641      	mov	r1, r8
  50601a:	9500      	str	r5, [sp, #0]
  50601c:	f7d3 f5f1 	bl	d9c02 <A0ef2e200>
  506020:	b900      	cbnz	r0, 506024 <wiced_ofu_crypt+0xa0>
  506022:	2401      	movs	r4, #1
  506024:	4620      	mov	r0, r4
  506026:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

0050602a <wiced_ofu_store_image_length>:
  50602a:	6048      	str	r0, [r1, #4]
  50602c:	4770      	bx	lr

0050602e <wiced_ofu_get_image_length>:
  50602e:	6840      	ldr	r0, [r0, #4]
  506030:	4770      	bx	lr

00506032 <wiced_ofu_enter_eflash_write_or_erase>:
  506032:	b510      	push	{r4, lr}
  506034:	2001      	movs	r0, #1
  506036:	f000 f840 	bl	5060ba <lm_bcsPauseOrUnpauseAndWait>
  50603a:	f74f f7c6 	bl	55fca <OSTASK_DisablePreemption>
  50603e:	490e      	ldr	r1, [pc, #56]	@ (506078 <wiced_ofu_leave_eflash_write_or_erase+0x32>)
  506040:	2001      	movs	r0, #1
  506042:	7008      	strb	r0, [r1, #0]
  506044:	bd10      	pop	{r4, pc}

00506046 <wiced_ofu_leave_eflash_write_or_erase>:
  506046:	490c      	ldr	r1, [pc, #48]	@ (506078 <wiced_ofu_leave_eflash_write_or_erase+0x32>)
  506048:	b510      	push	{r4, lr}
  50604a:	2000      	movs	r0, #0
  50604c:	7008      	strb	r0, [r1, #0]
  50604e:	f74f f7be 	bl	55fce <OSTASK_RestorePreemption>
  506052:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  506056:	2000      	movs	r0, #0
  506058:	f000 b82f 	b.w	5060ba <lm_bcsPauseOrUnpauseAndWait>
  50605c:	e7fee7fe 	.word	0xe7fee7fe
  506060:	00200bf2 	.word	0x00200bf2
  506064:	002058b4 	.word	0x002058b4
  506068:	002058cc 	.word	0x002058cc
  50606c:	0020052c 	.word	0x0020052c
  506070:	0020584c 	.word	0x0020584c
  506074:	00206378 	.word	0x00206378
  506078:	0020057c 	.word	0x0020057c

0050607c <bcs_pauseCreateMsqQueue>:
  50607c:	b510      	push	{r4, lr}
  50607e:	4817      	ldr	r0, [pc, #92]	@ (5060dc <lm_bcsPauseOrUnpauseAndWait+0x22>)
  506080:	f71b f4f6 	bl	21a70 <A59cb1c00>
  506084:	4816      	ldr	r0, [pc, #88]	@ (5060e0 <lm_bcsPauseOrUnpauseAndWait+0x26>)
  506086:	2100      	movs	r1, #0
  506088:	6001      	str	r1, [r0, #0]
  50608a:	6041      	str	r1, [r0, #4]
  50608c:	bd10      	pop	{r4, pc}

0050608e <lm_deferredActionBcsPause>:
  50608e:	b510      	push	{r4, lr}
  506090:	f795 f320 	bl	9b6d4 <A514ee400>
  506094:	4912      	ldr	r1, [pc, #72]	@ (5060e0 <lm_bcsPauseOrUnpauseAndWait+0x26>)
  506096:	2001      	movs	r0, #1
  506098:	6048      	str	r0, [r1, #4]
  50609a:	4810      	ldr	r0, [pc, #64]	@ (5060dc <lm_bcsPauseOrUnpauseAndWait+0x22>)
  50609c:	f71b f4f1 	bl	21a82 <Ae6f5ec00>
  5060a0:	2000      	movs	r0, #0
  5060a2:	bd10      	pop	{r4, pc}

005060a4 <lm_deferredActionBcsResume>:
  5060a4:	b510      	push	{r4, lr}
  5060a6:	f795 f336 	bl	9b716 <Aca9d0600>
  5060aa:	490d      	ldr	r1, [pc, #52]	@ (5060e0 <lm_bcsPauseOrUnpauseAndWait+0x26>)
  5060ac:	2000      	movs	r0, #0
  5060ae:	6048      	str	r0, [r1, #4]
  5060b0:	480a      	ldr	r0, [pc, #40]	@ (5060dc <lm_bcsPauseOrUnpauseAndWait+0x22>)
  5060b2:	f71b f4e6 	bl	21a82 <Ae6f5ec00>
  5060b6:	2000      	movs	r0, #0
  5060b8:	bd10      	pop	{r4, pc}

005060ba <lm_bcsPauseOrUnpauseAndWait>:
  5060ba:	b510      	push	{r4, lr}
  5060bc:	2801      	cmp	r0, #1
  5060be:	f04f 0100 	mov.w	r1, #0
  5060c2:	d008      	beq.n	5060d6 <lm_bcsPauseOrUnpauseAndWait+0x1c>
  5060c4:	f2af 0023 	subw	r0, pc, #35	@ 0x23
  5060c8:	f798 f106 	bl	9e2d8 <A65a07900>
  5060cc:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  5060d0:	4802      	ldr	r0, [pc, #8]	@ (5060dc <lm_bcsPauseOrUnpauseAndWait+0x22>)
  5060d2:	f71b b57d 	b.w	21bd0 <A455bb800>
  5060d6:	f2af 0049 	subw	r0, pc, #73	@ 0x49
  5060da:	e7f5      	b.n	5060c8 <lm_bcsPauseOrUnpauseAndWait+0xe>
  5060dc:	00211550 	.word	0x00211550
  5060e0:	00210180 	.word	0x00210180

005060e4 <blurtooth_management_cback>:
  5060e4:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  5060e8:	4604      	mov	r4, r0
  5060ea:	4876      	ldr	r0, [pc, #472]	@ (5062c4 <_wiced_stack_event_handler_cback+0x94>)
  5060ec:	460f      	mov	r7, r1
  5060ee:	4615      	mov	r5, r2
  5060f0:	7801      	ldrb	r1, [r0, #0]
  5060f2:	461e      	mov	r6, r3
  5060f4:	b919      	cbnz	r1, 5060fe <blurtooth_management_cback+0x1a>
  5060f6:	2101      	movs	r1, #1
  5060f8:	7001      	strb	r1, [r0, #0]
  5060fa:	f000 fa09 	bl	506510 <smp_update_data_ind_cb>
  5060fe:	b14e      	cbz	r6, 506114 <blurtooth_management_cback+0x30>
  506100:	2c04      	cmp	r4, #4
  506102:	d10d      	bne.n	506120 <blurtooth_management_cback+0x3c>
  506104:	4638      	mov	r0, r7
  506106:	f000 f924 	bl	506352 <btm_br_check_if_updatable>
  50610a:	b148      	cbz	r0, 506120 <blurtooth_management_cback+0x3c>
  50610c:	f641 70ae 	movw	r0, #8110	@ 0x1fae
  506110:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  506114:	2c0a      	cmp	r4, #10
  506116:	d103      	bne.n	506120 <blurtooth_management_cback+0x3c>
  506118:	b915      	cbnz	r5, 506120 <blurtooth_management_cback+0x3c>
  50611a:	4638      	mov	r0, r7
  50611c:	f000 f9fe 	bl	50651c <SMP_SetSMPIoCaps>
  506120:	2000      	movs	r0, #0
  506122:	e7f5      	b.n	506110 <blurtooth_management_cback+0x2c>

00506124 <wiced_trans_send_indication_hook>:
  506124:	2800      	cmp	r0, #0
  506126:	d10d      	bne.n	506144 <wiced_trans_send_indication_hook+0x20>
  506128:	4867      	ldr	r0, [pc, #412]	@ (5062c8 <_wiced_stack_event_handler_cback+0x98>)
  50612a:	6800      	ldr	r0, [r0, #0]
  50612c:	0640      	lsls	r0, r0, #25
  50612e:	d409      	bmi.n	506144 <wiced_trans_send_indication_hook+0x20>
  506130:	f44f 1048 	mov.w	r0, #3276800	@ 0x320000
  506134:	6fc1      	ldr	r1, [r0, #124]	@ 0x7c
  506136:	f021 0102 	bic.w	r1, r1, #2
  50613a:	67c1      	str	r1, [r0, #124]	@ 0x7c
  50613c:	6fc1      	ldr	r1, [r0, #124]	@ 0x7c
  50613e:	f041 0104 	orr.w	r1, r1, #4
  506142:	67c1      	str	r1, [r0, #124]	@ 0x7c
  506144:	4770      	bx	lr

00506146 <wiced_trans_send_indication_hook_init>:
  506146:	f2af 0023 	subw	r0, pc, #35	@ 0x23
  50614a:	4960      	ldr	r1, [pc, #384]	@ (5062cc <_wiced_stack_event_handler_cback+0x9c>)
  50614c:	6408      	str	r0, [r1, #64]	@ 0x40
  50614e:	4770      	bx	lr

00506150 <wiced_set_cts_pull_down>:
  506150:	f44f 1048 	mov.w	r0, #3276800	@ 0x320000
  506154:	6fc1      	ldr	r1, [r0, #124]	@ 0x7c
  506156:	f021 0102 	bic.w	r1, r1, #2
  50615a:	67c1      	str	r1, [r0, #124]	@ 0x7c
  50615c:	6fc1      	ldr	r1, [r0, #124]	@ 0x7c
  50615e:	f041 0104 	orr.w	r1, r1, #4
  506162:	67c1      	str	r1, [r0, #124]	@ 0x7c
  506164:	4770      	bx	lr

00506166 <wiced_set_hci_uart_cts_rts_flow_control>:
  506166:	495a      	ldr	r1, [pc, #360]	@ (5062d0 <_wiced_stack_event_handler_cback+0xa0>)
  506168:	2800      	cmp	r0, #0
  50616a:	6008      	str	r0, [r1, #0]
  50616c:	d100      	bne.n	506170 <wiced_set_hci_uart_cts_rts_flow_control+0xa>
  50616e:	e7ef      	b.n	506150 <wiced_set_cts_pull_down>
  506170:	4770      	bx	lr

00506172 <_wiced_bt_csa_getTimeToSleep>:
  506172:	b570      	push	{r4, r5, r6, lr}
  506174:	4857      	ldr	r0, [pc, #348]	@ (5062d4 <_wiced_stack_event_handler_cback+0xa4>)
  506176:	f04f 34ff 	mov.w	r4, #4294967295
  50617a:	0865      	lsrs	r5, r4, #1
  50617c:	6800      	ldr	r0, [r0, #0]
  50617e:	b120      	cbz	r0, 50618a <_wiced_bt_csa_getTimeToSleep+0x18>
  506180:	4780      	blx	r0
  506182:	1c41      	adds	r1, r0, #1
  506184:	d001      	beq.n	50618a <_wiced_bt_csa_getTimeToSleep+0x18>
  506186:	2100      	movs	r1, #0
  506188:	bd70      	pop	{r4, r5, r6, pc}
  50618a:	4620      	mov	r0, r4
  50618c:	4629      	mov	r1, r5
  50618e:	bd70      	pop	{r4, r5, r6, pc}

00506190 <wiced_bt_app_register_blurtooth_cb>:
  506190:	494c      	ldr	r1, [pc, #304]	@ (5062c4 <_wiced_stack_event_handler_cback+0x94>)
  506192:	6048      	str	r0, [r1, #4]
  506194:	4770      	bx	lr

00506196 <ulp_rl_defaultPrivacyMode_patch_init>:
  506196:	4850      	ldr	r0, [pc, #320]	@ (5062d8 <_wiced_stack_event_handler_cback+0xa8>)
  506198:	6800      	ldr	r0, [r0, #0]
  50619a:	2800      	cmp	r0, #0
  50619c:	d002      	beq.n	5061a4 <ulp_rl_defaultPrivacyMode_patch_init+0xe>
  50619e:	494f      	ldr	r1, [pc, #316]	@ (5062dc <_wiced_stack_event_handler_cback+0xac>)
  5061a0:	2001      	movs	r0, #1
  5061a2:	7008      	strb	r0, [r1, #0]
  5061a4:	4770      	bx	lr

005061a6 <btm_register_br_channel>:
  5061a6:	b500      	push	{lr}
  5061a8:	b087      	sub	sp, #28
  5061aa:	211c      	movs	r1, #28
  5061ac:	4668      	mov	r0, sp
  5061ae:	f778 f58a 	bl	7ecc6 <A94053a00>
  5061b2:	484b      	ldr	r0, [pc, #300]	@ (5062e0 <_wiced_stack_event_handler_cback+0xb0>)
  5061b4:	9005      	str	r0, [sp, #20]
  5061b6:	2000      	movs	r0, #0
  5061b8:	9003      	str	r0, [sp, #12]
  5061ba:	203c      	movs	r0, #60	@ 0x3c
  5061bc:	f8ad 0010 	strh.w	r0, [sp, #16]
  5061c0:	4848      	ldr	r0, [pc, #288]	@ (5062e4 <_wiced_stack_event_handler_cback+0xb4>)
  5061c2:	9001      	str	r0, [sp, #4]
  5061c4:	4848      	ldr	r0, [pc, #288]	@ (5062e8 <_wiced_stack_event_handler_cback+0xb8>)
  5061c6:	9002      	str	r0, [sp, #8]
  5061c8:	2200      	movs	r2, #0
  5061ca:	4669      	mov	r1, sp
  5061cc:	2007      	movs	r0, #7
  5061ce:	f72b f388 	bl	318e2 <Abfd0c400>
  5061d2:	b007      	add	sp, #28
  5061d4:	bd00      	pop	{pc}

005061d6 <wiced_post_stack_init_cback_patch>:
  5061d6:	b510      	push	{r4, lr}
  5061d8:	f7ff ffe5 	bl	5061a6 <btm_register_br_channel>
  5061dc:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  5061e0:	f738 b7ad 	b.w	3f13e <wiced_post_stack_init_cback>

005061e4 <wiced_bt_stack_init>:
  5061e4:	b538      	push	{r3, r4, r5, lr}
  5061e6:	460c      	mov	r4, r1
  5061e8:	4940      	ldr	r1, [pc, #256]	@ (5062ec <_wiced_stack_event_handler_cback+0xbc>)
  5061ea:	6008      	str	r0, [r1, #0]
  5061ec:	4611      	mov	r1, r2
  5061ee:	4620      	mov	r0, r4
  5061f0:	f77c f260 	bl	826b4 <A8d67ac00>
  5061f4:	f705 f644 	bl	be80 <Aad166a00>
  5061f8:	4a3d      	ldr	r2, [pc, #244]	@ (5062f0 <_wiced_stack_event_handler_cback+0xc0>)
  5061fa:	f2af 0125 	subw	r1, pc, #37	@ 0x25
  5061fe:	483d      	ldr	r0, [pc, #244]	@ (5062f4 <_wiced_stack_event_handler_cback+0xc4>)
  506200:	f777 f25a 	bl	7d6b8 <A8c043c00>
  506204:	4935      	ldr	r1, [pc, #212]	@ (5062dc <_wiced_stack_event_handler_cback+0xac>)
  506206:	2001      	movs	r0, #1
  506208:	7008      	strb	r0, [r1, #0]
  50620a:	f700 f173 	bl	64f4 <mia_isResetReasonPor>
  50620e:	b168      	cbz	r0, 50622c <wiced_bt_stack_init+0x48>
  506210:	20fd      	movs	r0, #253	@ 0xfd
  506212:	f8ad 0000 	strh.w	r0, [sp]
  506216:	f894 0075 	ldrb.w	r0, [r4, #117]	@ 0x75
  50621a:	f88d 0002 	strb.w	r0, [sp, #2]
  50621e:	2300      	movs	r3, #0
  506220:	466a      	mov	r2, sp
  506222:	2103      	movs	r1, #3
  506224:	f64f 4026 	movw	r0, #64550	@ 0xfc26
  506228:	f71e f1f0 	bl	2460c <Ad858b800>
  50622c:	2000      	movs	r0, #0
  50622e:	bd38      	pop	{r3, r4, r5, pc}

00506230 <_wiced_stack_event_handler_cback>:
  506230:	e92d 41fc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, lr}
  506234:	4606      	mov	r6, r0
  506236:	f700 f15d 	bl	64f4 <mia_isResetReasonPor>
  50623a:	bbd0      	cbnz	r0, 5062b2 <_wiced_stack_event_handler_cback+0x82>
  50623c:	b3ce      	cbz	r6, 5062b2 <_wiced_stack_event_handler_cback+0x82>
  50623e:	7830      	ldrb	r0, [r6, #0]
  506240:	2805      	cmp	r0, #5
  506242:	d136      	bne.n	5062b2 <_wiced_stack_event_handler_cback+0x82>
  506244:	f8b6 7003 	ldrh.w	r7, [r6, #3]
  506248:	2400      	movs	r4, #0
  50624a:	4638      	mov	r0, r7
  50624c:	f726 f504 	bl	2cc58 <A195be600>
  506250:	4669      	mov	r1, sp
  506252:	4638      	mov	r0, r7
  506254:	f722 f47e 	bl	28b54 <A27684500>
  506258:	f8df 809c 	ldr.w	r8, [pc, #156]	@ 5062f8 <_wiced_stack_event_handler_cback+0xc8>
  50625c:	e024      	b.n	5062a8 <_wiced_stack_event_handler_cback+0x78>
  50625e:	4827      	ldr	r0, [pc, #156]	@ (5062fc <_wiced_stack_event_handler_cback+0xcc>)
  506260:	eb04 0184 	add.w	r1, r4, r4, lsl #2
  506264:	eb01 1184 	add.w	r1, r1, r4, lsl #6
  506268:	f8d0 0678 	ldr.w	r0, [r0, #1656]	@ 0x678
  50626c:	227e      	movs	r2, #126	@ 0x7e
  50626e:	eb02 0181 	add.w	r1, r2, r1, lsl #2
  506272:	4408      	add	r0, r1
  506274:	8800      	ldrh	r0, [r0, #0]
  506276:	42b8      	cmp	r0, r7
  506278:	d114      	bne.n	5062a4 <_wiced_stack_event_handler_cback+0x74>
  50627a:	4821      	ldr	r0, [pc, #132]	@ (506300 <_wiced_stack_event_handler_cback+0xd0>)
  50627c:	f777 f5e3 	bl	7de46 <Ae4358800>
  506280:	e00e      	b.n	5062a0 <_wiced_stack_event_handler_cback+0x70>
  506282:	6829      	ldr	r1, [r5, #0]
  506284:	2206      	movs	r2, #6
  506286:	4668      	mov	r0, sp
  506288:	f777 f61e 	bl	7dec8 <memcmp>
  50628c:	b928      	cbnz	r0, 50629a <_wiced_stack_event_handler_cback+0x6a>
  50628e:	4629      	mov	r1, r5
  506290:	481b      	ldr	r0, [pc, #108]	@ (506300 <_wiced_stack_event_handler_cback+0xd0>)
  506292:	f777 f5aa 	bl	7ddea <A3c754c00>
  506296:	f777 f40d 	bl	7dab4 <GKI_freebuf>
  50629a:	4628      	mov	r0, r5
  50629c:	f777 f5d7 	bl	7de4e <A2cd6e200>
  5062a0:	0005      	movs	r5, r0
  5062a2:	d1ee      	bne.n	506282 <_wiced_stack_event_handler_cback+0x52>
  5062a4:	1c64      	adds	r4, r4, #1
  5062a6:	b2e4      	uxtb	r4, r4
  5062a8:	f8d8 0000 	ldr.w	r0, [r8]
  5062ac:	7a00      	ldrb	r0, [r0, #8]
  5062ae:	42a0      	cmp	r0, r4
  5062b0:	d8d5      	bhi.n	50625e <_wiced_stack_event_handler_cback+0x2e>
  5062b2:	4814      	ldr	r0, [pc, #80]	@ (506304 <_wiced_stack_event_handler_cback+0xd4>)
  5062b4:	6801      	ldr	r1, [r0, #0]
  5062b6:	b109      	cbz	r1, 5062bc <_wiced_stack_event_handler_cback+0x8c>
  5062b8:	4630      	mov	r0, r6
  5062ba:	4788      	blx	r1
  5062bc:	2003      	movs	r0, #3
  5062be:	e8bd 81fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, pc}
  5062c2:	0000      	.short	0x0000
  5062c4:	002102f0 	.word	0x002102f0
  5062c8:	00360420 	.word	0x00360420
  5062cc:	00209a08 	.word	0x00209a08
  5062d0:	00210300 	.word	0x00210300
  5062d4:	0020624c 	.word	0x0020624c
  5062d8:	00205e3e 	.word	0x00205e3e
  5062dc:	00206d87 	.word	0x00206d87
  5062e0:	00039511 	.word	0x00039511
  5062e4:	000396d5 	.word	0x000396d5
  5062e8:	0003972b 	.word	0x0003972b
  5062ec:	00206264 	.word	0x00206264
  5062f0:	0003f155 	.word	0x0003f155
  5062f4:	0021105d 	.word	0x0021105d
  5062f8:	00205f34 	.word	0x00205f34
  5062fc:	00208538 	.word	0x00208538
  506300:	00209d38 	.word	0x00209d38
  506304:	00206250 	.word	0x00206250

00506308 <btm_request_keys_from_app>:
  506308:	b530      	push	{r4, r5, lr}
  50630a:	b0a3      	sub	sp, #140	@ 0x8c
  50630c:	4604      	mov	r4, r0
  50630e:	460d      	mov	r5, r1
  506310:	2188      	movs	r1, #136	@ 0x88
  506312:	4668      	mov	r0, sp
  506314:	f778 f4d7 	bl	7ecc6 <A94053a00>
  506318:	6820      	ldr	r0, [r4, #0]
  50631a:	9000      	str	r0, [sp, #0]
  50631c:	88a0      	ldrh	r0, [r4, #4]
  50631e:	f8ad 0004 	strh.w	r0, [sp, #4]
  506322:	4822      	ldr	r0, [pc, #136]	@ (5063ac <btm_br_check_if_updatable+0x5a>)
  506324:	4669      	mov	r1, sp
  506326:	f8d0 25dc 	ldr.w	r2, [r0, #1500]	@ 0x5dc
  50632a:	2013      	movs	r0, #19
  50632c:	4790      	blx	r2
  50632e:	0004      	movs	r4, r0
  506330:	d008      	beq.n	506344 <btm_request_keys_from_app+0x3c>
  506332:	2182      	movs	r1, #130	@ 0x82
  506334:	4628      	mov	r0, r5
  506336:	f779 f637 	bl	7ffa8 <__aeabi_memclr>
  50633a:	20ff      	movs	r0, #255	@ 0xff
  50633c:	7028      	strb	r0, [r5, #0]
  50633e:	b023      	add	sp, #140	@ 0x8c
  506340:	4620      	mov	r0, r4
  506342:	bd30      	pop	{r4, r5, pc}
  506344:	2282      	movs	r2, #130	@ 0x82
  506346:	f10d 0106 	add.w	r1, sp, #6
  50634a:	4628      	mov	r0, r5
  50634c:	f74e f19b 	bl	54686 <__aeabi_memcpy>
  506350:	e7f5      	b.n	50633e <btm_request_keys_from_app+0x36>

00506352 <btm_br_check_if_updatable>:
  506352:	b510      	push	{r4, lr}
  506354:	b0a2      	sub	sp, #136	@ 0x88
  506356:	f734 f4d9 	bl	3ad0c <Afe42d780>
  50635a:	0004      	movs	r4, r0
  50635c:	d009      	beq.n	506372 <btm_br_check_if_updatable+0x20>
  50635e:	4669      	mov	r1, sp
  506360:	f104 000e 	add.w	r0, r4, #14
  506364:	f7ff ffd0 	bl	506308 <btm_request_keys_from_app>
  506368:	0001      	movs	r1, r0
  50636a:	f89d 0000 	ldrb.w	r0, [sp]
  50636e:	d118      	bne.n	5063a2 <btm_br_check_if_updatable+0x50>
  506370:	e003      	b.n	50637a <btm_br_check_if_updatable+0x28>
  506372:	f641 70aa 	movw	r0, #8106	@ 0x1faa
  506376:	b022      	add	sp, #136	@ 0x88
  506378:	bd10      	pop	{r4, pc}
  50637a:	28ff      	cmp	r0, #255	@ 0xff
  50637c:	d011      	beq.n	5063a2 <btm_br_check_if_updatable+0x50>
  50637e:	2805      	cmp	r0, #5
  506380:	d001      	beq.n	506386 <btm_br_check_if_updatable+0x34>
  506382:	2808      	cmp	r0, #8
  506384:	d10d      	bne.n	5063a2 <btm_br_check_if_updatable+0x50>
  506386:	f894 005d 	ldrb.w	r0, [r4, #93]	@ 0x5d
  50638a:	2803      	cmp	r0, #3
  50638c:	d80b      	bhi.n	5063a6 <btm_br_check_if_updatable+0x54>
  50638e:	4907      	ldr	r1, [pc, #28]	@ (5063ac <btm_br_check_if_updatable+0x5a>)
  506390:	f891 1379 	ldrb.w	r1, [r1, #889]	@ 0x379
  506394:	2903      	cmp	r1, #3
  506396:	d806      	bhi.n	5063a6 <btm_br_check_if_updatable+0x54>
  506398:	4a05      	ldr	r2, [pc, #20]	@ (5063b0 <btm_br_check_if_updatable+0x5e>)
  50639a:	eb02 0080 	add.w	r0, r2, r0, lsl #2
  50639e:	5c08      	ldrb	r0, [r1, r0]
  5063a0:	b108      	cbz	r0, 5063a6 <btm_br_check_if_updatable+0x54>
  5063a2:	2000      	movs	r0, #0
  5063a4:	e7e7      	b.n	506376 <btm_br_check_if_updatable+0x24>
  5063a6:	f641 70ae 	movw	r0, #8110	@ 0x1fae
  5063aa:	e7e4      	b.n	506376 <btm_br_check_if_updatable+0x24>
  5063ac:	00208538 	.word	0x00208538
  5063b0:	0050afbb 	.word	0x0050afbb

005063b4 <smp_validate_proc_pair_cmd>:
  5063b4:	b570      	push	{r4, r5, r6, lr}
  5063b6:	460e      	mov	r6, r1
  5063b8:	b0a2      	sub	sp, #136	@ 0x88
  5063ba:	4605      	mov	r5, r0
  5063bc:	4614      	mov	r4, r2
  5063be:	4669      	mov	r1, sp
  5063c0:	4630      	mov	r0, r6
  5063c2:	f7ff ffa1 	bl	506308 <btm_request_keys_from_app>
  5063c6:	0001      	movs	r1, r0
  5063c8:	f04f 0000 	mov.w	r0, #0
  5063cc:	f88d 0084 	strb.w	r0, [sp, #132]	@ 0x84
  5063d0:	7820      	ldrb	r0, [r4, #0]
  5063d2:	78a2      	ldrb	r2, [r4, #2]
  5063d4:	78e3      	ldrb	r3, [r4, #3]
  5063d6:	d130      	bne.n	50643a <smp_validate_proc_pair_cmd+0x86>
  5063d8:	f89d 1076 	ldrb.w	r1, [sp, #118]	@ 0x76
  5063dc:	2904      	cmp	r1, #4
  5063de:	d12c      	bne.n	50643a <smp_validate_proc_pair_cmd+0x86>
  5063e0:	2805      	cmp	r0, #5
  5063e2:	d218      	bcs.n	506416 <smp_validate_proc_pair_cmd+0x62>
  5063e4:	f895 1271 	ldrb.w	r1, [r5, #625]	@ 0x271
  5063e8:	2905      	cmp	r1, #5
  5063ea:	d214      	bcs.n	506416 <smp_validate_proc_pair_cmd+0x62>
  5063ec:	0712      	lsls	r2, r2, #28
  5063ee:	d507      	bpl.n	506400 <smp_validate_proc_pair_cmd+0x4c>
  5063f0:	f895 2275 	ldrb.w	r2, [r5, #629]	@ 0x275
  5063f4:	0712      	lsls	r2, r2, #28
  5063f6:	d503      	bpl.n	506400 <smp_validate_proc_pair_cmd+0x4c>
  5063f8:	eb00 0080 	add.w	r0, r0, r0, lsl #2
  5063fc:	4a5f      	ldr	r2, [pc, #380]	@ (50657c <SMP_SetSMPIoCaps+0x60>)
  5063fe:	e003      	b.n	506408 <smp_validate_proc_pair_cmd+0x54>
  506400:	4a5e      	ldr	r2, [pc, #376]	@ (50657c <SMP_SetSMPIoCaps+0x60>)
  506402:	eb00 0080 	add.w	r0, r0, r0, lsl #2
  506406:	3219      	adds	r2, #25
  506408:	4410      	add	r0, r2
  50640a:	5c08      	ldrb	r0, [r1, r0]
  50640c:	b118      	cbz	r0, 506416 <smp_validate_proc_pair_cmd+0x62>
  50640e:	f89d 0077 	ldrb.w	r0, [sp, #119]	@ 0x77
  506412:	4298      	cmp	r0, r3
  506414:	d911      	bls.n	50643a <smp_validate_proc_pair_cmd+0x86>
  506416:	6830      	ldr	r0, [r6, #0]
  506418:	f8c5 001d 	str.w	r0, [r5, #29]
  50641c:	88b0      	ldrh	r0, [r6, #4]
  50641e:	f8a5 0021 	strh.w	r0, [r5, #33]	@ 0x21
  506422:	200a      	movs	r0, #10
  506424:	f88d 0084 	strb.w	r0, [sp, #132]	@ 0x84
  506428:	aa21      	add	r2, sp, #132	@ 0x84
  50642a:	2117      	movs	r1, #23
  50642c:	4628      	mov	r0, r5
  50642e:	f73f f6c3 	bl	461b8 <Adbf93c00>
  506432:	f89d 0084 	ldrb.w	r0, [sp, #132]	@ 0x84
  506436:	b022      	add	sp, #136	@ 0x88
  506438:	bd70      	pop	{r4, r5, r6, pc}
  50643a:	2000      	movs	r0, #0
  50643c:	e7fb      	b.n	506436 <smp_validate_proc_pair_cmd+0x82>

0050643e <smp_data_ind_patch>:
  50643e:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  506442:	460e      	mov	r6, r1
  506444:	4680      	mov	r8, r0
  506446:	8889      	ldrh	r1, [r1, #4]
  506448:	f106 0008 	add.w	r0, r6, #8
  50644c:	4c4c      	ldr	r4, [pc, #304]	@ (506580 <SMP_SetSMPIoCaps+0x64>)
  50644e:	180d      	adds	r5, r1, r0
  506450:	b092      	sub	sp, #72	@ 0x48
  506452:	f815 7b01 	ldrb.w	r7, [r5], #1
  506456:	f884 72f4 	strb.w	r7, [r4, #756]	@ 0x2f4
  50645a:	8870      	ldrh	r0, [r6, #2]
  50645c:	f884 02f5 	strb.w	r0, [r4, #757]	@ 0x2f5
  506460:	1e78      	subs	r0, r7, #1
  506462:	280e      	cmp	r0, #14
  506464:	d20a      	bcs.n	50647c <smp_data_ind_patch+0x3e>
  506466:	4620      	mov	r0, r4
  506468:	f733 f411 	bl	39c8e <A8d823c00>
  50646c:	b130      	cbz	r0, 50647c <smp_data_ind_patch+0x3e>
  50646e:	2f01      	cmp	r7, #1
  506470:	d011      	beq.n	506496 <smp_data_ind_patch+0x58>
  506472:	2f02      	cmp	r7, #2
  506474:	d00f      	beq.n	506496 <smp_data_ind_patch+0x58>
  506476:	2f0c      	cmp	r7, #12
  506478:	d021      	beq.n	5064be <smp_data_ind_patch+0x80>
  50647a:	e037      	b.n	5064ec <smp_data_ind_patch+0xae>
  50647c:	200a      	movs	r0, #10
  50647e:	f88d 0000 	strb.w	r0, [sp]
  506482:	f8d8 1000 	ldr.w	r1, [r8]
  506486:	f8c4 101d 	str.w	r1, [r4, #29]
  50648a:	f8b8 0004 	ldrh.w	r0, [r8, #4]
  50648e:	f8a4 0021 	strh.w	r0, [r4, #33]	@ 0x21
  506492:	466a      	mov	r2, sp
  506494:	e035      	b.n	506502 <smp_data_ind_patch+0xc4>
  506496:	f894 0023 	ldrb.w	r0, [r4, #35]	@ 0x23
  50649a:	b930      	cbnz	r0, 5064aa <smp_data_ind_patch+0x6c>
  50649c:	2f01      	cmp	r7, #1
  50649e:	d104      	bne.n	5064aa <smp_data_ind_patch+0x6c>
  5064a0:	4640      	mov	r0, r8
  5064a2:	f737 f51d 	bl	3dee0 <Ae964e280>
  5064a6:	f884 004b 	strb.w	r0, [r4, #75]	@ 0x4b
  5064aa:	462a      	mov	r2, r5
  5064ac:	4641      	mov	r1, r8
  5064ae:	4620      	mov	r0, r4
  5064b0:	f7ff ff80 	bl	5063b4 <smp_validate_proc_pair_cmd>
  5064b4:	2800      	cmp	r0, #0
  5064b6:	d128      	bne.n	50650a <smp_data_ind_patch+0xcc>
  5064b8:	4932      	ldr	r1, [pc, #200]	@ (506584 <SMP_SetSMPIoCaps+0x68>)
  5064ba:	7008      	strb	r0, [r1, #0]
  5064bc:	e016      	b.n	5064ec <smp_data_ind_patch+0xae>
  5064be:	f8b4 004c 	ldrh.w	r0, [r4, #76]	@ 0x4c
  5064c2:	05c0      	lsls	r0, r0, #23
  5064c4:	d512      	bpl.n	5064ec <smp_data_ind_patch+0xae>
  5064c6:	2140      	movs	r1, #64	@ 0x40
  5064c8:	4668      	mov	r0, sp
  5064ca:	f778 f3fc 	bl	7ecc6 <A94053a00>
  5064ce:	2300      	movs	r3, #0
  5064d0:	4668      	mov	r0, sp
  5064d2:	f815 1b01 	ldrb.w	r1, [r5], #1
  5064d6:	54c1      	strb	r1, [r0, r3]
  5064d8:	1c5b      	adds	r3, r3, #1
  5064da:	2b20      	cmp	r3, #32
  5064dc:	dbf9      	blt.n	5064d2 <smp_data_ind_patch+0x94>
  5064de:	4601      	mov	r1, r0
  5064e0:	2220      	movs	r2, #32
  5064e2:	f504 709a 	add.w	r0, r4, #308	@ 0x134
  5064e6:	f777 f4ef 	bl	7dec8 <memcmp>
  5064ea:	b130      	cbz	r0, 5064fa <smp_data_ind_patch+0xbc>
  5064ec:	b012      	add	sp, #72	@ 0x48
  5064ee:	4631      	mov	r1, r6
  5064f0:	4640      	mov	r0, r8
  5064f2:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  5064f6:	f733 b02f 	b.w	39558 <Ae456e600>
  5064fa:	200b      	movs	r0, #11
  5064fc:	f88d 0040 	strb.w	r0, [sp, #64]	@ 0x40
  506500:	aa10      	add	r2, sp, #64	@ 0x40
  506502:	2117      	movs	r1, #23
  506504:	4620      	mov	r0, r4
  506506:	f73f f657 	bl	461b8 <Adbf93c00>
  50650a:	b012      	add	sp, #72	@ 0x48
  50650c:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

00506510 <smp_update_data_ind_cb>:
  506510:	f2af 00d5 	subw	r0, pc, #213	@ 0xd5
  506514:	491c      	ldr	r1, [pc, #112]	@ (506588 <SMP_SetSMPIoCaps+0x6c>)
  506516:	6f09      	ldr	r1, [r1, #112]	@ 0x70
  506518:	6408      	str	r0, [r1, #64]	@ 0x40
  50651a:	4770      	bx	lr

0050651c <SMP_SetSMPIoCaps>:
  50651c:	b57c      	push	{r2, r3, r4, r5, r6, lr}
  50651e:	4c18      	ldr	r4, [pc, #96]	@ (506580 <SMP_SetSMPIoCaps+0x64>)
  506520:	4605      	mov	r5, r0
  506522:	4601      	mov	r1, r0
  506524:	2206      	movs	r2, #6
  506526:	f104 001d 	add.w	r0, r4, #29
  50652a:	f777 f4cd 	bl	7dec8 <memcmp>
  50652e:	b938      	cbnz	r0, 506540 <SMP_SetSMPIoCaps+0x24>
  506530:	f204 2471 	addw	r4, r4, #625	@ 0x271
  506534:	7a28      	ldrb	r0, [r5, #8]
  506536:	7120      	strb	r0, [r4, #4]
  506538:	79a8      	ldrb	r0, [r5, #6]
  50653a:	7020      	strb	r0, [r4, #0]
  50653c:	79e8      	ldrb	r0, [r5, #7]
  50653e:	70a0      	strb	r0, [r4, #2]
  506540:	4810      	ldr	r0, [pc, #64]	@ (506584 <SMP_SetSMPIoCaps+0x68>)
  506542:	7800      	ldrb	r0, [r0, #0]
  506544:	2800      	cmp	r0, #0
  506546:	d018      	beq.n	50657a <SMP_SetSMPIoCaps+0x5e>
  506548:	4810      	ldr	r0, [pc, #64]	@ (50658c <SMP_SetSMPIoCaps+0x70>)
  50654a:	f04f 0600 	mov.w	r6, #0
  50654e:	6006      	str	r6, [r0, #0]
  506550:	4628      	mov	r0, r5
  506552:	f734 f3db 	bl	3ad0c <Afe42d780>
  506556:	0004      	movs	r4, r0
  506558:	d00f      	beq.n	50657a <SMP_SetSMPIoCaps+0x5e>
  50655a:	9600      	str	r6, [sp, #0]
  50655c:	2206      	movs	r2, #6
  50655e:	4669      	mov	r1, sp
  506560:	f104 0082 	add.w	r0, r4, #130	@ 0x82
  506564:	9601      	str	r6, [sp, #4]
  506566:	f777 f4af 	bl	7dec8 <memcmp>
  50656a:	2800      	cmp	r0, #0
  50656c:	d105      	bne.n	50657a <SMP_SetSMPIoCaps+0x5e>
  50656e:	6828      	ldr	r0, [r5, #0]
  506570:	f8c4 0082 	str.w	r0, [r4, #130]	@ 0x82
  506574:	88a8      	ldrh	r0, [r5, #4]
  506576:	f8a4 0086 	strh.w	r0, [r4, #134]	@ 0x86
  50657a:	bd7c      	pop	{r2, r3, r4, r5, r6, pc}
  50657c:	0050afcb 	.word	0x0050afcb
  506580:	0020960c 	.word	0x0020960c
  506584:	002102f1 	.word	0x002102f1
  506588:	00209368 	.word	0x00209368
  50658c:	00206254 	.word	0x00206254

00506590 <wiced_hal_gpio_select_function_hook_init>:
  506590:	4902      	ldr	r1, [pc, #8]	@ (50659c <wiced_hal_gpio_select_function_hook_init+0xc>)
  506592:	4801      	ldr	r0, [pc, #4]	@ (506598 <wiced_hal_gpio_select_function_hook_init+0x8>)
  506594:	6608      	str	r0, [r1, #96]	@ 0x60
  506596:	4770      	bx	lr
  506598:	005066cd 	.word	0x005066cd
  50659c:	00209a08 	.word	0x00209a08

005065a0 <_gpio_configurePin>:
  5065a0:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  5065a4:	4614      	mov	r4, r2
  5065a6:	461f      	mov	r7, r3
  5065a8:	4606      	mov	r6, r0
  5065aa:	460d      	mov	r5, r1
  5065ac:	f6fd f69f 	bl	42ee <A832ec000>
  5065b0:	2800      	cmp	r0, #0
  5065b2:	d068      	beq.n	506686 <_gpio_configurePin+0xe6>
  5065b4:	4872      	ldr	r0, [pc, #456]	@ (506780 <wiced_hal_unassign_gpio_function+0xa>)
  5065b6:	eb05 1206 	add.w	r2, r5, r6, lsl #4
  5065ba:	eb00 0082 	add.w	r0, r0, r2, lsl #2
  5065be:	0461      	lsls	r1, r4, #17
  5065c0:	6801      	ldr	r1, [r0, #0]
  5065c2:	d50a      	bpl.n	5065da <_gpio_configurePin+0x3a>
  5065c4:	f041 0108 	orr.w	r1, r1, #8
  5065c8:	6001      	str	r1, [r0, #0]
  5065ca:	463a      	mov	r2, r7
  5065cc:	4629      	mov	r1, r5
  5065ce:	4630      	mov	r0, r6
  5065d0:	f6fd f6a0 	bl	4314 <A5f7f2500>
  5065d4:	f424 4480 	bic.w	r4, r4, #16384	@ 0x4000
  5065d8:	e002      	b.n	5065e0 <_gpio_configurePin+0x40>
  5065da:	f021 0108 	bic.w	r1, r1, #8
  5065de:	6001      	str	r1, [r0, #0]
  5065e0:	ea55 0006 	orrs.w	r0, r5, r6
  5065e4:	f44f 174e 	mov.w	r7, #3375104	@ 0x338000
  5065e8:	d106      	bne.n	5065f8 <_gpio_configurePin+0x58>
  5065ea:	f8d7 0200 	ldr.w	r0, [r7, #512]	@ 0x200
  5065ee:	f424 7480 	bic.w	r4, r4, #256	@ 0x100
  5065f2:	f400 7080 	and.w	r0, r0, #256	@ 0x100
  5065f6:	4304      	orrs	r4, r0
  5065f8:	eb05 1006 	add.w	r0, r5, r6, lsl #4
  5065fc:	f44f 124e 	mov.w	r2, #3375104	@ 0x338000
  506600:	eb02 0080 	add.w	r0, r2, r0, lsl #2
  506604:	0721      	lsls	r1, r4, #28
  506606:	4680      	mov	r8, r0
  506608:	f643 19f0 	movw	r9, #14832	@ 0x39f0
  50660c:	d511      	bpl.n	506632 <_gpio_configurePin+0x92>
  50660e:	2e01      	cmp	r6, #1
  506610:	d101      	bne.n	506616 <_gpio_configurePin+0x76>
  506612:	2d0a      	cmp	r5, #10
  506614:	d012      	beq.n	50663c <_gpio_configurePin+0x9c>
  506616:	f024 0108 	bic.w	r1, r4, #8
  50661a:	f8a0 1200 	strh.w	r1, [r0, #512]	@ 0x200
  50661e:	f8d7 02d8 	ldr.w	r0, [r7, #728]	@ 0x2d8
  506622:	0680      	lsls	r0, r0, #26
  506624:	d405      	bmi.n	506632 <_gpio_configurePin+0x92>
  506626:	2001      	movs	r0, #1
  506628:	40a8      	lsls	r0, r5
  50662a:	b281      	uxth	r1, r0
  50662c:	4630      	mov	r0, r6
  50662e:	f6fd f641 	bl	42b4 <gpio_clearPortInterruptStatus>
  506632:	f24c 610f 	movw	r1, #50703	@ 0xc60f
  506636:	2e01      	cmp	r6, #1
  506638:	d00b      	beq.n	506652 <_gpio_configurePin+0xb2>
  50663a:	e00c      	b.n	506656 <_gpio_configurePin+0xb6>
  50663c:	f8b7 1268 	ldrh.w	r1, [r7, #616]	@ 0x268
  506640:	f24c 6007 	movw	r0, #50695	@ 0xc607
  506644:	ea01 0109 	and.w	r1, r1, r9
  506648:	4020      	ands	r0, r4
  50664a:	4308      	orrs	r0, r1
  50664c:	f8a7 0268 	strh.w	r0, [r7, #616]	@ 0x268
  506650:	e7e5      	b.n	50661e <_gpio_configurePin+0x7e>
  506652:	2d0a      	cmp	r5, #10
  506654:	d019      	beq.n	50668a <_gpio_configurePin+0xea>
  506656:	f8a8 4200 	strh.w	r4, [r8, #512]	@ 0x200
  50665a:	2e01      	cmp	r6, #1
  50665c:	d113      	bne.n	506686 <_gpio_configurePin+0xe6>
  50665e:	2d0a      	cmp	r5, #10
  506660:	d005      	beq.n	50666e <_gpio_configurePin+0xce>
  506662:	2d0b      	cmp	r5, #11
  506664:	d003      	beq.n	50666e <_gpio_configurePin+0xce>
  506666:	2d0c      	cmp	r5, #12
  506668:	d001      	beq.n	50666e <_gpio_configurePin+0xce>
  50666a:	2d0d      	cmp	r5, #13
  50666c:	d10b      	bne.n	506686 <_gpio_configurePin+0xe6>
  50666e:	0460      	lsls	r0, r4, #17
  506670:	d509      	bpl.n	506686 <_gpio_configurePin+0xe6>
  506672:	0520      	lsls	r0, r4, #20
  506674:	d407      	bmi.n	506686 <_gpio_configurePin+0xe6>
  506676:	f444 6000 	orr.w	r0, r4, #2048	@ 0x800
  50667a:	2d0a      	cmp	r5, #10
  50667c:	d00f      	beq.n	50669e <_gpio_configurePin+0xfe>
  50667e:	eb07 0185 	add.w	r1, r7, r5, lsl #2
  506682:	f8a1 0240 	strh.w	r0, [r1, #576]	@ 0x240
  506686:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  50668a:	f8b7 2268 	ldrh.w	r2, [r7, #616]	@ 0x268
  50668e:	ea04 0001 	and.w	r0, r4, r1
  506692:	ea02 0209 	and.w	r2, r2, r9
  506696:	4310      	orrs	r0, r2
  506698:	f8a7 0268 	strh.w	r0, [r7, #616]	@ 0x268
  50669c:	e7e7      	b.n	50666e <_gpio_configurePin+0xce>
  50669e:	f8b7 2268 	ldrh.w	r2, [r7, #616]	@ 0x268
  5066a2:	4008      	ands	r0, r1
  5066a4:	ea02 0209 	and.w	r2, r2, r9
  5066a8:	4310      	orrs	r0, r2
  5066aa:	f8a7 0268 	strh.w	r0, [r7, #616]	@ 0x268
  5066ae:	e7ea      	b.n	506686 <_gpio_configurePin+0xe6>

005066b0 <wiced_hal_gpio_select_txpu>:
  5066b0:	4a33      	ldr	r2, [pc, #204]	@ (506780 <wiced_hal_unassign_gpio_function+0xa>)
  5066b2:	f240 418c 	movw	r1, #1164	@ 0x48c
  5066b6:	f842 1020 	str.w	r1, [r2, r0, lsl #2]
  5066ba:	f44f 124e 	mov.w	r2, #3375104	@ 0x338000
  5066be:	eb02 0080 	add.w	r0, r2, r0, lsl #2
  5066c2:	f44f 61c0 	mov.w	r1, #1536	@ 0x600
  5066c6:	f8c0 1200 	str.w	r1, [r0, #512]	@ 0x200
  5066ca:	4770      	bx	lr

005066cc <wiced_hal_gpio_select_function_hook>:
  5066cc:	b570      	push	{r4, r5, r6, lr}
  5066ce:	4606      	mov	r6, r0
  5066d0:	2000      	movs	r0, #0
  5066d2:	460c      	mov	r4, r1
  5066d4:	4615      	mov	r5, r2
  5066d6:	7010      	strb	r0, [r2, #0]
  5066d8:	2e27      	cmp	r6, #39	@ 0x27
  5066da:	d900      	bls.n	5066de <wiced_hal_gpio_select_function_hook+0x12>
  5066dc:	bd70      	pop	{r4, r5, r6, pc}
  5066de:	4630      	mov	r0, r6
  5066e0:	f7a5 f0e0 	bl	ab8a4 <A953af400>
  5066e4:	0001      	movs	r1, r0
  5066e6:	d002      	beq.n	5066ee <wiced_hal_gpio_select_function_hook+0x22>
  5066e8:	4630      	mov	r0, r6
  5066ea:	f7a5 f0a3 	bl	ab834 <A7f37f800>
  5066ee:	2001      	movs	r0, #1
  5066f0:	2c5b      	cmp	r4, #91	@ 0x5b
  5066f2:	d03a      	beq.n	50676a <wiced_hal_gpio_select_function_hook+0x9e>
  5066f4:	dc0b      	bgt.n	50670e <wiced_hal_gpio_select_function_hook+0x42>
  5066f6:	2c58      	cmp	r4, #88	@ 0x58
  5066f8:	d037      	beq.n	50676a <wiced_hal_gpio_select_function_hook+0x9e>
  5066fa:	dc03      	bgt.n	506704 <wiced_hal_gpio_select_function_hook+0x38>
  5066fc:	b364      	cbz	r4, 506758 <wiced_hal_gpio_select_function_hook+0x8c>
  5066fe:	2c57      	cmp	r4, #87	@ 0x57
  506700:	d122      	bne.n	506748 <wiced_hal_gpio_select_function_hook+0x7c>
  506702:	e032      	b.n	50676a <wiced_hal_gpio_select_function_hook+0x9e>
  506704:	2c59      	cmp	r4, #89	@ 0x59
  506706:	d030      	beq.n	50676a <wiced_hal_gpio_select_function_hook+0x9e>
  506708:	2c5a      	cmp	r4, #90	@ 0x5a
  50670a:	d11d      	bne.n	506748 <wiced_hal_gpio_select_function_hook+0x7c>
  50670c:	e02d      	b.n	50676a <wiced_hal_gpio_select_function_hook+0x9e>
  50670e:	f44f 1148 	mov.w	r1, #3276800	@ 0x320000
  506712:	2c81      	cmp	r4, #129	@ 0x81
  506714:	d01b      	beq.n	50674e <wiced_hal_gpio_select_function_hook+0x82>
  506716:	dc04      	bgt.n	506722 <wiced_hal_gpio_select_function_hook+0x56>
  506718:	2c5c      	cmp	r4, #92	@ 0x5c
  50671a:	d026      	beq.n	50676a <wiced_hal_gpio_select_function_hook+0x9e>
  50671c:	2c80      	cmp	r4, #128	@ 0x80
  50671e:	d113      	bne.n	506748 <wiced_hal_gpio_select_function_hook+0x7c>
  506720:	e00c      	b.n	50673c <wiced_hal_gpio_select_function_hook+0x70>
  506722:	2c82      	cmp	r4, #130	@ 0x82
  506724:	d005      	beq.n	506732 <wiced_hal_gpio_select_function_hook+0x66>
  506726:	2c83      	cmp	r4, #131	@ 0x83
  506728:	d10e      	bne.n	506748 <wiced_hal_gpio_select_function_hook+0x7c>
  50672a:	4630      	mov	r0, r6
  50672c:	f7ff ffc0 	bl	5066b0 <wiced_hal_gpio_select_txpu>
  506730:	e00b      	b.n	50674a <wiced_hal_gpio_select_function_hook+0x7e>
  506732:	f8d1 2218 	ldr.w	r2, [r1, #536]	@ 0x218
  506736:	f422 5200 	bic.w	r2, r2, #8192	@ 0x2000
  50673a:	e003      	b.n	506744 <wiced_hal_gpio_select_function_hook+0x78>
  50673c:	f8d1 2218 	ldr.w	r2, [r1, #536]	@ 0x218
  506740:	f422 4200 	bic.w	r2, r2, #32768	@ 0x8000
  506744:	f8c1 2218 	str.w	r2, [r1, #536]	@ 0x218
  506748:	7028      	strb	r0, [r5, #0]
  50674a:	2001      	movs	r0, #1
  50674c:	bd70      	pop	{r4, r5, r6, pc}
  50674e:	f8d1 2218 	ldr.w	r2, [r1, #536]	@ 0x218
  506752:	f422 4280 	bic.w	r2, r2, #16384	@ 0x4000
  506756:	e7f5      	b.n	506744 <wiced_hal_gpio_select_function_hook+0x78>
  506758:	4621      	mov	r1, r4
  50675a:	4630      	mov	r0, r6
  50675c:	f7a5 f0a9 	bl	ab8b2 <Aa3512000>
  506760:	4907      	ldr	r1, [pc, #28]	@ (506780 <wiced_hal_unassign_gpio_function+0xa>)
  506762:	2004      	movs	r0, #4
  506764:	f841 0026 	str.w	r0, [r1, r6, lsl #2]
  506768:	e7ef      	b.n	50674a <wiced_hal_gpio_select_function_hook+0x7e>
  50676a:	3c57      	subs	r4, #87	@ 0x57
  50676c:	b2e1      	uxtb	r1, r4
  50676e:	4630      	mov	r0, r6
  506770:	f000 f92a 	bl	5069c8 <wiced_hal_pwm_configure_pin>
  506774:	e7e9      	b.n	50674a <wiced_hal_gpio_select_function_hook+0x7e>

00506776 <wiced_hal_unassign_gpio_function>:
  506776:	b2c9      	uxtb	r1, r1
  506778:	b2c0      	uxtb	r0, r0
  50677a:	f7a5 b05b 	b.w	ab834 <A7f37f800>
  50677e:	0000      	.short	0x0000
  506780:	00338400 	.word	0x00338400

00506784 <wiced_hal_i2c_combined_read>:
  506784:	b538      	push	{r3, r4, r5, lr}
  506786:	b2db      	uxtb	r3, r3
  506788:	9c04      	ldr	r4, [sp, #16]
  50678a:	9400      	str	r4, [sp, #0]
  50678c:	f7dd f543 	bl	e4216 <A298b1400>
  506790:	bd38      	pop	{r3, r4, r5, pc}

00506792 <_i2cm_setTransactionSpeed>:
  506792:	4813      	ldr	r0, [pc, #76]	@ (5067e0 <wiced_hal_i2c_get_speed+0xa>)
  506794:	f44f 1159 	mov.w	r1, #3555328	@ 0x364000
  506798:	8800      	ldrh	r0, [r0, #0]
  50679a:	b2c2      	uxtb	r2, r0
  50679c:	604a      	str	r2, [r1, #4]
  50679e:	f3c0 0247 	ubfx	r2, r0, #1, #8
  5067a2:	60ca      	str	r2, [r1, #12]
  5067a4:	0a02      	lsrs	r2, r0, #8
  5067a6:	608a      	str	r2, [r1, #8]
  5067a8:	0a40      	lsrs	r0, r0, #9
  5067aa:	6108      	str	r0, [r1, #16]
  5067ac:	4770      	bx	lr

005067ae <wiced_hal_i2c_init>:
  5067ae:	b510      	push	{r4, lr}
  5067b0:	f7dd f4de 	bl	e4170 <A52053800>
  5067b4:	490a      	ldr	r1, [pc, #40]	@ (5067e0 <wiced_hal_i2c_get_speed+0xa>)
  5067b6:	20f0      	movs	r0, #240	@ 0xf0
  5067b8:	8008      	strh	r0, [r1, #0]
  5067ba:	bd10      	pop	{r4, pc}

005067bc <wiced_hal_i2c_set_speed>:
  5067bc:	4908      	ldr	r1, [pc, #32]	@ (5067e0 <wiced_hal_i2c_get_speed+0xa>)
  5067be:	f5b0 5f00 	cmp.w	r0, #8192	@ 0x2000
  5067c2:	8008      	strh	r0, [r1, #0]
  5067c4:	d302      	bcc.n	5067cc <wiced_hal_i2c_set_speed+0x10>
  5067c6:	f641 72ff 	movw	r2, #8191	@ 0x1fff
  5067ca:	800a      	strh	r2, [r1, #0]
  5067cc:	280a      	cmp	r0, #10
  5067ce:	d201      	bcs.n	5067d4 <wiced_hal_i2c_set_speed+0x18>
  5067d0:	200a      	movs	r0, #10
  5067d2:	8008      	strh	r0, [r1, #0]
  5067d4:	e7dd      	b.n	506792 <_i2cm_setTransactionSpeed>

005067d6 <wiced_hal_i2c_get_speed>:
  5067d6:	4802      	ldr	r0, [pc, #8]	@ (5067e0 <wiced_hal_i2c_get_speed+0xa>)
  5067d8:	8800      	ldrh	r0, [r0, #0]
  5067da:	b2c0      	uxtb	r0, r0
  5067dc:	4770      	bx	lr
  5067de:	0000      	.short	0x0000
  5067e0:	002102f8 	.word	0x002102f8

005067e4 <wiced_hal_mia_is_reset_reason_hid_timeout>:
  5067e4:	f700 b11a 	b.w	6a1c <A2922f400>

005067e8 <wiced_hal_mia_notificationRegisterKeyscan>:
  5067e8:	f6ff b71c 	b.w	6624 <Abc2215e0>

005067ec <wiced_hal_mia_notificationRegisterQuad>:
  5067ec:	f6ff b720 	b.w	6630 <A12777400>

005067f0 <wiced_hal_mia_pollHardware>:
  5067f0:	f6ff b6fc 	b.w	65ec <A37c4a080>

005067f4 <_wiced_hal_pspi_init>:
  5067f4:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5067f8:	1e04      	subs	r4, r0, #0
  5067fa:	e9dd b80d 	ldrd	fp, r8, [sp, #52]	@ 0x34
  5067fe:	f8dd 9030 	ldr.w	r9, [sp, #48]	@ 0x30
  506802:	460d      	mov	r5, r1
  506804:	4616      	mov	r6, r2
  506806:	461f      	mov	r7, r3
  506808:	d002      	beq.n	506810 <_wiced_hal_pspi_init+0x1c>
  50680a:	f04f 0001 	mov.w	r0, #1
  50680e:	e001      	b.n	506814 <_wiced_hal_pspi_init+0x20>
  506810:	f04f 0000 	mov.w	r0, #0
  506814:	4682      	mov	sl, r0
  506816:	d10b      	bne.n	506830 <_wiced_hal_pspi_init+0x3c>
  506818:	4820      	ldr	r0, [pc, #128]	@ (50689c <_wiced_hal_pspi_init+0xa8>)
  50681a:	2101      	movs	r1, #1
  50681c:	6081      	str	r1, [r0, #8]
  50681e:	6802      	ldr	r2, [r0, #0]
  506820:	f022 0203 	bic.w	r2, r2, #3
  506824:	6002      	str	r2, [r0, #0]
  506826:	6802      	ldr	r2, [r0, #0]
  506828:	f042 0202 	orr.w	r2, r2, #2
  50682c:	6002      	str	r2, [r0, #0]
  50682e:	6041      	str	r1, [r0, #4]
  506830:	f6ff f667 	bl	6502 <A714b7800>
  506834:	481a      	ldr	r0, [pc, #104]	@ (5068a0 <_wiced_hal_pspi_init+0xac>)
  506836:	b114      	cbz	r4, 50683e <_wiced_hal_pspi_init+0x4a>
  506838:	2c01      	cmp	r4, #1
  50683a:	d009      	beq.n	506850 <_wiced_hal_pspi_init+0x5c>
  50683c:	e013      	b.n	506866 <_wiced_hal_pspi_init+0x72>
  50683e:	7005      	strb	r5, [r0, #0]
  506840:	f8a0 6001 	strh.w	r6, [r0, #1]
  506844:	f8c0 7003 	str.w	r7, [r0, #3]
  506848:	4650      	mov	r0, sl
  50684a:	f783 f725 	bl	8a698 <Ae6976400>
  50684e:	e00a      	b.n	506866 <_wiced_hal_pspi_init+0x72>
  506850:	4914      	ldr	r1, [pc, #80]	@ (5068a4 <_wiced_hal_pspi_init+0xb0>)
  506852:	700d      	strb	r5, [r1, #0]
  506854:	4914      	ldr	r1, [pc, #80]	@ (5068a8 <_wiced_hal_pspi_init+0xb4>)
  506856:	800e      	strh	r6, [r1, #0]
  506858:	f8c0 7007 	str.w	r7, [r0, #7]
  50685c:	4650      	mov	r0, sl
  50685e:	f783 f71b 	bl	8a698 <Ae6976400>
  506862:	f784 f211 	bl	8ac88 <A08d4b800>
  506866:	2d01      	cmp	r5, #1
  506868:	d10b      	bne.n	506882 <_wiced_hal_pspi_init+0x8e>
  50686a:	f1b9 0f00 	cmp.w	r9, #0
  50686e:	d012      	beq.n	506896 <_wiced_hal_pspi_init+0xa2>
  506870:	2300      	movs	r3, #0
  506872:	f008 010f 	and.w	r1, r8, #15
  506876:	ea4f 1018 	mov.w	r0, r8, lsr #4
  50687a:	f44f 428c 	mov.w	r2, #17920	@ 0x4600
  50687e:	f6fd f561 	bl	4344 <Af04c7000>
  506882:	f8cd b000 	str.w	fp, [sp]
  506886:	e9dd 120a 	ldrd	r1, r2, [sp, #40]	@ 0x28
  50688a:	464b      	mov	r3, r9
  50688c:	4650      	mov	r0, sl
  50688e:	f783 f756 	bl	8a73e <A9c8efe00>
  506892:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
  506896:	2301      	movs	r3, #1
  506898:	e7eb      	b.n	506872 <_wiced_hal_pspi_init+0x7e>
  50689a:	0000      	.short	0x0000
  50689c:	003200b4 	.word	0x003200b4
  5068a0:	002065a4 	.word	0x002065a4
  5068a4:	00206594 	.word	0x00206594
  5068a8:	00206596 	.word	0x00206596

005068ac <wiced_hal_puart_set_watermark_level>:
  5068ac:	4933      	ldr	r1, [pc, #204]	@ (50697c <wiced_hal_puart_configuration+0x52>)
  5068ae:	6008      	str	r0, [r1, #0]
  5068b0:	4933      	ldr	r1, [pc, #204]	@ (506980 <wiced_hal_puart_configuration+0x56>)
  5068b2:	6008      	str	r0, [r1, #0]
  5068b4:	4770      	bx	lr

005068b6 <wiced_hal_puart_restore>:
  5068b6:	b570      	push	{r4, r5, r6, lr}
  5068b8:	2020      	movs	r0, #32
  5068ba:	f7a4 f7e7 	bl	ab88c <A56543c00>
  5068be:	4605      	mov	r5, r0
  5068c0:	2021      	movs	r0, #33	@ 0x21
  5068c2:	f7a4 f7e3 	bl	ab88c <A56543c00>
  5068c6:	4604      	mov	r4, r0
  5068c8:	2d28      	cmp	r5, #40	@ 0x28
  5068ca:	d101      	bne.n	5068d0 <wiced_hal_puart_restore+0x1a>
  5068cc:	2c28      	cmp	r4, #40	@ 0x28
  5068ce:	d02b      	beq.n	506928 <wiced_hal_puart_restore+0x72>
  5068d0:	f7b9 f1b6 	bl	bfc40 <A40847000>
  5068d4:	f7cd f079 	bl	d39ca <wiced_hal_puart_flow_off>
  5068d8:	f7cd f081 	bl	d39de <wiced_hal_puart_enable_tx>
  5068dc:	2d28      	cmp	r5, #40	@ 0x28
  5068de:	d007      	beq.n	5068f0 <wiced_hal_puart_restore+0x3a>
  5068e0:	2120      	movs	r1, #32
  5068e2:	4628      	mov	r0, r5
  5068e4:	f7a4 f7a6 	bl	ab834 <A7f37f800>
  5068e8:	2120      	movs	r1, #32
  5068ea:	4628      	mov	r0, r5
  5068ec:	f7a4 f7e1 	bl	ab8b2 <Aa3512000>
  5068f0:	2c28      	cmp	r4, #40	@ 0x28
  5068f2:	d007      	beq.n	506904 <wiced_hal_puart_restore+0x4e>
  5068f4:	2121      	movs	r1, #33	@ 0x21
  5068f6:	4620      	mov	r0, r4
  5068f8:	f7a4 f79c 	bl	ab834 <A7f37f800>
  5068fc:	2121      	movs	r1, #33	@ 0x21
  5068fe:	4620      	mov	r0, r4
  506900:	f7a4 f7d7 	bl	ab8b2 <Aa3512000>
  506904:	481f      	ldr	r0, [pc, #124]	@ (506984 <wiced_hal_puart_configuration+0x5a>)
  506906:	6800      	ldr	r0, [r0, #0]
  506908:	b108      	cbz	r0, 50690e <wiced_hal_puart_restore+0x58>
  50690a:	f7b9 f1df 	bl	bfccc <A5a033800>
  50690e:	481e      	ldr	r0, [pc, #120]	@ (506988 <wiced_hal_puart_configuration+0x5e>)
  506910:	2100      	movs	r1, #0
  506912:	6802      	ldr	r2, [r0, #0]
  506914:	4608      	mov	r0, r1
  506916:	f7b9 f152 	bl	bfbbe <A843bd000>
  50691a:	4818      	ldr	r0, [pc, #96]	@ (50697c <wiced_hal_puart_configuration+0x52>)
  50691c:	6800      	ldr	r0, [r0, #0]
  50691e:	2800      	cmp	r0, #0
  506920:	d002      	beq.n	506928 <wiced_hal_puart_restore+0x72>
  506922:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  506926:	e7c1      	b.n	5068ac <wiced_hal_puart_set_watermark_level>
  506928:	bd70      	pop	{r4, r5, r6, pc}

0050692a <wiced_hal_puart_configuration>:
  50692a:	b570      	push	{r4, r5, r6, lr}
  50692c:	460c      	mov	r4, r1
  50692e:	4917      	ldr	r1, [pc, #92]	@ (50698c <wiced_hal_puart_configuration+0x62>)
  506930:	0015      	movs	r5, r2
  506932:	d103      	bne.n	50693c <wiced_hal_puart_configuration+0x12>
  506934:	4288      	cmp	r0, r1
  506936:	d901      	bls.n	50693c <wiced_hal_puart_configuration+0x12>
  506938:	2000      	movs	r0, #0
  50693a:	bd70      	pop	{r4, r5, r6, pc}
  50693c:	4602      	mov	r2, r0
  50693e:	2100      	movs	r1, #0
  506940:	4608      	mov	r0, r1
  506942:	f7b9 f13c 	bl	bfbbe <A843bd000>
  506946:	4912      	ldr	r1, [pc, #72]	@ (506990 <wiced_hal_puart_configuration+0x66>)
  506948:	f8d1 021c 	ldr.w	r0, [r1, #540]	@ 0x21c
  50694c:	f000 00fe 	and.w	r0, r0, #254	@ 0xfe
  506950:	4328      	orrs	r0, r5
  506952:	b144      	cbz	r4, 506966 <wiced_hal_puart_configuration+0x3c>
  506954:	2c01      	cmp	r4, #1
  506956:	d002      	beq.n	50695e <wiced_hal_puart_configuration+0x34>
  506958:	2c02      	cmp	r4, #2
  50695a:	d10a      	bne.n	506972 <wiced_hal_puart_configuration+0x48>
  50695c:	e007      	b.n	50696e <wiced_hal_puart_configuration+0x44>
  50695e:	b2c0      	uxtb	r0, r0
  506960:	f040 0006 	orr.w	r0, r0, #6
  506964:	e005      	b.n	506972 <wiced_hal_puart_configuration+0x48>
  506966:	f000 00f9 	and.w	r0, r0, #249	@ 0xf9
  50696a:	1c80      	adds	r0, r0, #2
  50696c:	e001      	b.n	506972 <wiced_hal_puart_configuration+0x48>
  50696e:	f000 00f9 	and.w	r0, r0, #249	@ 0xf9
  506972:	f8c1 021c 	str.w	r0, [r1, #540]	@ 0x21c
  506976:	2001      	movs	r0, #1
  506978:	bd70      	pop	{r4, r5, r6, pc}
  50697a:	0000      	.short	0x0000
  50697c:	002102fc 	.word	0x002102fc
  506980:	0035222c 	.word	0x0035222c
  506984:	002064b8 	.word	0x002064b8
  506988:	002064c4 	.word	0x002064c4
  50698c:	00299d68 	.word	0x00299d68
  506990:	00352000 	.word	0x00352000

00506994 <wiced_hal_pwm_start>:
  506994:	b538      	push	{r3, r4, r5, lr}
  506996:	9c04      	ldr	r4, [sp, #16]
  506998:	b124      	cbz	r4, 5069a4 <wiced_hal_pwm_start+0x10>
  50699a:	2400      	movs	r4, #0
  50699c:	9400      	str	r4, [sp, #0]
  50699e:	f7bb f035 	bl	c1a0c <Ab2ba5f00>
  5069a2:	bd38      	pop	{r3, r4, r5, pc}
  5069a4:	2401      	movs	r4, #1
  5069a6:	e7f9      	b.n	50699c <wiced_hal_pwm_start+0x8>

005069a8 <wiced_hal_pwm_change_values>:
  5069a8:	f7bb b003 	b.w	c19b2 <A5117fe00>

005069ac <wiced_hal_pwm_get_toggle_count>:
  5069ac:	f7bb b0a4 	b.w	c1af8 <Ab1de3300>

005069b0 <wiced_hal_pwm_get_init_value>:
  5069b0:	f7bb b0b0 	b.w	c1b14 <A726acc00>

005069b4 <wiced_hal_pwm_disable>:
  5069b4:	4601      	mov	r1, r0
  5069b6:	2001      	movs	r0, #1
  5069b8:	4088      	lsls	r0, r1
  5069ba:	f7ba b7bd 	b.w	c1938 <A5af2bb00>

005069be <wiced_hal_pwm_enable>:
  5069be:	4601      	mov	r1, r0
  5069c0:	2001      	movs	r0, #1
  5069c2:	4088      	lsls	r0, r1
  5069c4:	f7ba b776 	b.w	c18b4 <A1163a800>

005069c8 <wiced_hal_pwm_configure_pin>:
  5069c8:	4a0f      	ldr	r2, [pc, #60]	@ (506a08 <wiced_hal_pwm_get_params+0x22>)
  5069ca:	eb02 0080 	add.w	r0, r2, r0, lsl #2
  5069ce:	6802      	ldr	r2, [r0, #0]
  5069d0:	f422 627f 	bic.w	r2, r2, #4080	@ 0xff0
  5069d4:	6002      	str	r2, [r0, #0]
  5069d6:	6802      	ldr	r2, [r0, #0]
  5069d8:	f240 3317 	movw	r3, #791	@ 0x317
  5069dc:	eb03 1101 	add.w	r1, r3, r1, lsl #4
  5069e0:	430a      	orrs	r2, r1
  5069e2:	6002      	str	r2, [r0, #0]
  5069e4:	4770      	bx	lr

005069e6 <wiced_hal_pwm_get_params>:
  5069e6:	b510      	push	{r4, lr}
  5069e8:	2964      	cmp	r1, #100	@ 0x64
  5069ea:	d80b      	bhi.n	506a04 <wiced_hal_pwm_get_params+0x1e>
  5069ec:	fbb0 f0f2 	udiv	r0, r0, r2
  5069f0:	f64f 72ff 	movw	r2, #65535	@ 0xffff
  5069f4:	1a14      	subs	r4, r2, r0
  5069f6:	4348      	muls	r0, r1
  5069f8:	2164      	movs	r1, #100	@ 0x64
  5069fa:	fbb0 f0f1 	udiv	r0, r0, r1
  5069fe:	601c      	str	r4, [r3, #0]
  506a00:	1a10      	subs	r0, r2, r0
  506a02:	6058      	str	r0, [r3, #4]
  506a04:	bd10      	pop	{r4, pc}
  506a06:	0000      	.short	0x0000
  506a08:	00338400 	.word	0x00338400

00506a0c <wiced_hal_sflash_init>:
  506a0c:	b510      	push	{r4, lr}
  506a0e:	f711 f1a3 	bl	17d58 <A43917c00>
  506a12:	4806      	ldr	r0, [pc, #24]	@ (506a2c <wiced_hal_sflash_erase+0x4>)
  506a14:	7801      	ldrb	r1, [r0, #0]
  506a16:	f041 0101 	orr.w	r1, r1, #1
  506a1a:	7001      	strb	r1, [r0, #0]
  506a1c:	bd10      	pop	{r4, pc}

00506a1e <wiced_hal_sflash_write>:
  506a1e:	460b      	mov	r3, r1
  506a20:	4611      	mov	r1, r2
  506a22:	461a      	mov	r2, r3
  506a24:	f711 b3a6 	b.w	18174 <A4a639000>

00506a28 <wiced_hal_sflash_erase>:
  506a28:	f711 b47f 	b.w	1832a <Afd7d7800>
  506a2c:	002058cc 	.word	0x002058cc

00506a30 <hci_uart_rts_cts_flow_control_init>:
  506a30:	4903      	ldr	r1, [pc, #12]	@ (506a40 <is_use_rts_cts_flow_control+0x8>)
  506a32:	2001      	movs	r0, #1
  506a34:	6008      	str	r0, [r1, #0]
  506a36:	4770      	bx	lr

00506a38 <is_use_rts_cts_flow_control>:
  506a38:	4801      	ldr	r0, [pc, #4]	@ (506a40 <is_use_rts_cts_flow_control+0x8>)
  506a3a:	6800      	ldr	r0, [r0, #0]
  506a3c:	4770      	bx	lr
  506a3e:	0000      	.short	0x0000
  506a40:	00210300 	.word	0x00210300

00506a44 <bthci_cmd_vs_EnterHidOffMode>:
  506a44:	b510      	push	{r4, lr}
  506a46:	f100 0409 	add.w	r4, r0, #9
  506a4a:	f8b0 0009 	ldrh.w	r0, [r0, #9]
  506a4e:	2100      	movs	r1, #0
  506a50:	f70a f6a5 	bl	1179e <A571acc00>
  506a54:	f640 30b8 	movw	r0, #3000	@ 0xbb8
  506a58:	f778 f620 	bl	7f69c <A1946b200>
  506a5c:	f8d4 0003 	ldr.w	r0, [r4, #3]
  506a60:	f44f 717a 	mov.w	r1, #1000	@ 0x3e8
  506a64:	fbb0 f0f1 	udiv	r0, r0, r1
  506a68:	2200      	movs	r2, #0
  506a6a:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  506a6e:	2128      	movs	r1, #40	@ 0x28
  506a70:	f6ff b776 	b.w	6960 <A97df7800>

00506a74 <bthci_cmd_GetLibraryCommandHandler>:
  506a74:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  506a78:	2500      	movs	r5, #0
  506a7a:	460c      	mov	r4, r1
  506a7c:	600d      	str	r5, [r1, #0]
  506a7e:	4e6a      	ldr	r6, [pc, #424]	@ (506c28 <bthci_cmd_GetLibraryCommandHandler+0x1b4>)
  506a80:	2706      	movs	r7, #6
  506a82:	496a      	ldr	r1, [pc, #424]	@ (506c2c <bthci_cmd_GetLibraryCommandHandler+0x1b8>)
  506a84:	2b05      	cmp	r3, #5
  506a86:	d072      	beq.n	506b6e <bthci_cmd_GetLibraryCommandHandler+0xfa>
  506a88:	dc06      	bgt.n	506a98 <bthci_cmd_GetLibraryCommandHandler+0x24>
  506a8a:	2b01      	cmp	r3, #1
  506a8c:	d068      	beq.n	506b60 <bthci_cmd_GetLibraryCommandHandler+0xec>
  506a8e:	2b03      	cmp	r3, #3
  506a90:	d07d      	beq.n	506b8e <bthci_cmd_GetLibraryCommandHandler+0x11a>
  506a92:	2b04      	cmp	r3, #4
  506a94:	d12f      	bne.n	506af6 <bthci_cmd_GetLibraryCommandHandler+0x82>
  506a96:	e047      	b.n	506b28 <bthci_cmd_GetLibraryCommandHandler+0xb4>
  506a98:	2b06      	cmp	r3, #6
  506a9a:	d06a      	beq.n	506b72 <bthci_cmd_GetLibraryCommandHandler+0xfe>
  506a9c:	2b08      	cmp	r3, #8
  506a9e:	d052      	beq.n	506b46 <bthci_cmd_GetLibraryCommandHandler+0xd2>
  506aa0:	2b3f      	cmp	r3, #63	@ 0x3f
  506aa2:	d128      	bne.n	506af6 <bthci_cmd_GetLibraryCommandHandler+0x82>
  506aa4:	f5a2 7580 	sub.w	r5, r2, #256	@ 0x100
  506aa8:	3ddd      	subs	r5, #221	@ 0xdd
  506aaa:	d103      	bne.n	506ab4 <bthci_cmd_GetLibraryCommandHandler+0x40>
  506aac:	6ecd      	ldr	r5, [r1, #108]	@ 0x6c
  506aae:	6025      	str	r5, [r4, #0]
  506ab0:	6f0d      	ldr	r5, [r1, #112]	@ 0x70
  506ab2:	6065      	str	r5, [r4, #4]
  506ab4:	4d5d      	ldr	r5, [pc, #372]	@ (506c2c <bthci_cmd_GetLibraryCommandHandler+0x1b8>)
  506ab6:	3580      	adds	r5, #128	@ 0x80
  506ab8:	f5b2 7fec 	cmp.w	r2, #472	@ 0x1d8
  506abc:	d01c      	beq.n	506af8 <bthci_cmd_GetLibraryCommandHandler+0x84>
  506abe:	f5a2 7680 	sub.w	r6, r2, #256	@ 0x100
  506ac2:	3ec9      	subs	r6, #201	@ 0xc9
  506ac4:	d103      	bne.n	506ace <bthci_cmd_GetLibraryCommandHandler+0x5a>
  506ac6:	686e      	ldr	r6, [r5, #4]
  506ac8:	6026      	str	r6, [r4, #0]
  506aca:	68ae      	ldr	r6, [r5, #8]
  506acc:	6066      	str	r6, [r4, #4]
  506ace:	2a10      	cmp	r2, #16
  506ad0:	d016      	beq.n	506b00 <bthci_cmd_GetLibraryCommandHandler+0x8c>
  506ad2:	f5b2 7fee 	cmp.w	r2, #476	@ 0x1dc
  506ad6:	d017      	beq.n	506b08 <bthci_cmd_GetLibraryCommandHandler+0x94>
  506ad8:	2a16      	cmp	r2, #22
  506ada:	d019      	beq.n	506b10 <bthci_cmd_GetLibraryCommandHandler+0x9c>
  506adc:	2a26      	cmp	r2, #38	@ 0x26
  506ade:	d01b      	beq.n	506b18 <bthci_cmd_GetLibraryCommandHandler+0xa4>
  506ae0:	f5a2 7580 	sub.w	r5, r2, #256	@ 0x100
  506ae4:	3dd9      	subs	r5, #217	@ 0xd9
  506ae6:	d103      	bne.n	506af0 <bthci_cmd_GetLibraryCommandHandler+0x7c>
  506ae8:	6ccd      	ldr	r5, [r1, #76]	@ 0x4c
  506aea:	6025      	str	r5, [r4, #0]
  506aec:	6d0d      	ldr	r5, [r1, #80]	@ 0x50
  506aee:	6065      	str	r5, [r4, #4]
  506af0:	f5b2 7fed 	cmp.w	r2, #474	@ 0x1da
  506af4:	d014      	beq.n	506b20 <bthci_cmd_GetLibraryCommandHandler+0xac>
  506af6:	e08d      	b.n	506c14 <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  506af8:	68ee      	ldr	r6, [r5, #12]
  506afa:	6026      	str	r6, [r4, #0]
  506afc:	692d      	ldr	r5, [r5, #16]
  506afe:	e073      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b00:	696e      	ldr	r6, [r5, #20]
  506b02:	6026      	str	r6, [r4, #0]
  506b04:	69ad      	ldr	r5, [r5, #24]
  506b06:	e06f      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b08:	6b4d      	ldr	r5, [r1, #52]	@ 0x34
  506b0a:	6025      	str	r5, [r4, #0]
  506b0c:	6b8d      	ldr	r5, [r1, #56]	@ 0x38
  506b0e:	e06b      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b10:	6bcd      	ldr	r5, [r1, #60]	@ 0x3c
  506b12:	6025      	str	r5, [r4, #0]
  506b14:	6c0d      	ldr	r5, [r1, #64]	@ 0x40
  506b16:	e067      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b18:	6c4d      	ldr	r5, [r1, #68]	@ 0x44
  506b1a:	6025      	str	r5, [r4, #0]
  506b1c:	6c8d      	ldr	r5, [r1, #72]	@ 0x48
  506b1e:	e063      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b20:	6d4d      	ldr	r5, [r1, #84]	@ 0x54
  506b22:	6025      	str	r5, [r4, #0]
  506b24:	6d8d      	ldr	r5, [r1, #88]	@ 0x58
  506b26:	e05f      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b28:	2a01      	cmp	r2, #1
  506b2a:	d004      	beq.n	506b36 <bthci_cmd_GetLibraryCommandHandler+0xc2>
  506b2c:	2a02      	cmp	r2, #2
  506b2e:	d006      	beq.n	506b3e <bthci_cmd_GetLibraryCommandHandler+0xca>
  506b30:	2a0a      	cmp	r2, #10
  506b32:	d06c      	beq.n	506c0e <bthci_cmd_GetLibraryCommandHandler+0x19a>
  506b34:	e06e      	b.n	506c14 <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  506b36:	694d      	ldr	r5, [r1, #20]
  506b38:	6025      	str	r5, [r4, #0]
  506b3a:	698d      	ldr	r5, [r1, #24]
  506b3c:	e054      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b3e:	684d      	ldr	r5, [r1, #4]
  506b40:	6025      	str	r5, [r4, #0]
  506b42:	688d      	ldr	r5, [r1, #8]
  506b44:	e050      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b46:	2a4b      	cmp	r2, #75	@ 0x4b
  506b48:	d002      	beq.n	506b50 <bthci_cmd_GetLibraryCommandHandler+0xdc>
  506b4a:	2a26      	cmp	r2, #38	@ 0x26
  506b4c:	d004      	beq.n	506b58 <bthci_cmd_GetLibraryCommandHandler+0xe4>
  506b4e:	e061      	b.n	506c14 <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  506b50:	6e4d      	ldr	r5, [r1, #100]	@ 0x64
  506b52:	6025      	str	r5, [r4, #0]
  506b54:	6e8d      	ldr	r5, [r1, #104]	@ 0x68
  506b56:	e047      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b58:	68cd      	ldr	r5, [r1, #12]
  506b5a:	6025      	str	r5, [r4, #0]
  506b5c:	690d      	ldr	r5, [r1, #16]
  506b5e:	e043      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b60:	2a28      	cmp	r2, #40	@ 0x28
  506b62:	d007      	beq.n	506b74 <bthci_cmd_GetLibraryCommandHandler+0x100>
  506b64:	2a3d      	cmp	r2, #61	@ 0x3d
  506b66:	d009      	beq.n	506b7c <bthci_cmd_GetLibraryCommandHandler+0x108>
  506b68:	2a17      	cmp	r2, #23
  506b6a:	d00c      	beq.n	506b86 <bthci_cmd_GetLibraryCommandHandler+0x112>
  506b6c:	e052      	b.n	506c14 <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  506b6e:	e041      	b.n	506bf4 <bthci_cmd_GetLibraryCommandHandler+0x180>
  506b70:	e00d      	b.n	506b8e <bthci_cmd_GetLibraryCommandHandler+0x11a>
  506b72:	e046      	b.n	506c02 <bthci_cmd_GetLibraryCommandHandler+0x18e>
  506b74:	6f4d      	ldr	r5, [r1, #116]	@ 0x74
  506b76:	6025      	str	r5, [r4, #0]
  506b78:	6f8d      	ldr	r5, [r1, #120]	@ 0x78
  506b7a:	e035      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b7c:	6fcd      	ldr	r5, [r1, #124]	@ 0x7c
  506b7e:	6025      	str	r5, [r4, #0]
  506b80:	f8d1 5080 	ldr.w	r5, [r1, #128]	@ 0x80
  506b84:	e030      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b86:	6dcd      	ldr	r5, [r1, #92]	@ 0x5c
  506b88:	6025      	str	r5, [r4, #0]
  506b8a:	6e0d      	ldr	r5, [r1, #96]	@ 0x60
  506b8c:	e02c      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506b8e:	2a61      	cmp	r2, #97	@ 0x61
  506b90:	d019      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506b92:	2a62      	cmp	r2, #98	@ 0x62
  506b94:	d017      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506b96:	2a64      	cmp	r2, #100	@ 0x64
  506b98:	d015      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506b9a:	2a65      	cmp	r2, #101	@ 0x65
  506b9c:	d013      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506b9e:	2a66      	cmp	r2, #102	@ 0x66
  506ba0:	d011      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506ba2:	2a67      	cmp	r2, #103	@ 0x67
  506ba4:	d00f      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506ba6:	2a69      	cmp	r2, #105	@ 0x69
  506ba8:	d00d      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506baa:	2a6a      	cmp	r2, #106	@ 0x6a
  506bac:	d00b      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506bae:	2a6b      	cmp	r2, #107	@ 0x6b
  506bb0:	d009      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506bb2:	2a0d      	cmp	r2, #13
  506bb4:	d007      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506bb6:	2a11      	cmp	r2, #17
  506bb8:	d005      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506bba:	2a12      	cmp	r2, #18
  506bbc:	d003      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506bbe:	2a2e      	cmp	r2, #46	@ 0x2e
  506bc0:	d001      	beq.n	506bc6 <bthci_cmd_GetLibraryCommandHandler+0x152>
  506bc2:	2a2f      	cmp	r2, #47	@ 0x2f
  506bc4:	d102      	bne.n	506bcc <bthci_cmd_GetLibraryCommandHandler+0x158>
  506bc6:	6026      	str	r6, [r4, #0]
  506bc8:	80e7      	strh	r7, [r4, #6]
  506bca:	80a5      	strh	r5, [r4, #4]
  506bcc:	2a6c      	cmp	r2, #108	@ 0x6c
  506bce:	d004      	beq.n	506bda <bthci_cmd_GetLibraryCommandHandler+0x166>
  506bd0:	2a6d      	cmp	r2, #109	@ 0x6d
  506bd2:	d006      	beq.n	506be2 <bthci_cmd_GetLibraryCommandHandler+0x16e>
  506bd4:	2a33      	cmp	r2, #51	@ 0x33
  506bd6:	d009      	beq.n	506bec <bthci_cmd_GetLibraryCommandHandler+0x178>
  506bd8:	e01c      	b.n	506c14 <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  506bda:	69cd      	ldr	r5, [r1, #28]
  506bdc:	6025      	str	r5, [r4, #0]
  506bde:	6a0d      	ldr	r5, [r1, #32]
  506be0:	e002      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506be2:	6a4d      	ldr	r5, [r1, #36]	@ 0x24
  506be4:	6025      	str	r5, [r4, #0]
  506be6:	6a8d      	ldr	r5, [r1, #40]	@ 0x28
  506be8:	6065      	str	r5, [r4, #4]
  506bea:	e013      	b.n	506c14 <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  506bec:	6acd      	ldr	r5, [r1, #44]	@ 0x2c
  506bee:	6025      	str	r5, [r4, #0]
  506bf0:	6b0d      	ldr	r5, [r1, #48]	@ 0x30
  506bf2:	e7f9      	b.n	506be8 <bthci_cmd_GetLibraryCommandHandler+0x174>
  506bf4:	2a09      	cmp	r2, #9
  506bf6:	d00a      	beq.n	506c0e <bthci_cmd_GetLibraryCommandHandler+0x19a>
  506bf8:	2a0a      	cmp	r2, #10
  506bfa:	d008      	beq.n	506c0e <bthci_cmd_GetLibraryCommandHandler+0x19a>
  506bfc:	2a0b      	cmp	r2, #11
  506bfe:	d006      	beq.n	506c0e <bthci_cmd_GetLibraryCommandHandler+0x19a>
  506c00:	e008      	b.n	506c14 <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  506c02:	2a07      	cmp	r2, #7
  506c04:	d003      	beq.n	506c0e <bthci_cmd_GetLibraryCommandHandler+0x19a>
  506c06:	2a08      	cmp	r2, #8
  506c08:	d001      	beq.n	506c0e <bthci_cmd_GetLibraryCommandHandler+0x19a>
  506c0a:	2a09      	cmp	r2, #9
  506c0c:	d102      	bne.n	506c14 <bthci_cmd_GetLibraryCommandHandler+0x1a0>
  506c0e:	6026      	str	r6, [r4, #0]
  506c10:	80e7      	strh	r7, [r4, #6]
  506c12:	80a5      	strh	r5, [r4, #4]
  506c14:	680d      	ldr	r5, [r1, #0]
  506c16:	b125      	cbz	r5, 506c22 <bthci_cmd_GetLibraryCommandHandler+0x1ae>
  506c18:	4621      	mov	r1, r4
  506c1a:	47a8      	blx	r5
  506c1c:	6020      	str	r0, [r4, #0]
  506c1e:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  506c22:	6820      	ldr	r0, [r4, #0]
  506c24:	e7fb      	b.n	506c1e <bthci_cmd_GetLibraryCommandHandler+0x1aa>
  506c26:	0000      	.short	0x0000
  506c28:	0000e273 	.word	0x0000e273
  506c2c:	00210304 	.word	0x00210304

00506c30 <bthci_cmd_vs_HandlePEPSMetaCommand_patch>:
  506c30:	2101      	movs	r1, #1
  506c32:	7151      	strb	r1, [r2, #5]
  506c34:	2105      	movs	r1, #5
  506c36:	7051      	strb	r1, [r2, #1]
  506c38:	7b00      	ldrb	r0, [r0, #12]
  506c3a:	7190      	strb	r0, [r2, #6]
  506c3c:	4770      	bx	lr
	...

00506c40 <bthci_cmd_vs_WriteTxPowerTable_patch>:
  506c40:	b510      	push	{r4, lr}
  506c42:	f990 100d 	ldrsb.w	r1, [r0, #13]
  506c46:	4614      	mov	r4, r2
  506c48:	7b00      	ldrb	r0, [r0, #12]
  506c4a:	f000 f9d5 	bl	506ff8 <lm_Write_TxPwrTable>
  506c4e:	71a0      	strb	r0, [r4, #6]
  506c50:	2000      	movs	r0, #0
  506c52:	7160      	strb	r0, [r4, #5]
  506c54:	bd10      	pop	{r4, pc}

00506c56 <bthci_cmd_vs_FactoryCommitBdAddr_patch>:
  506c56:	e92d 41fc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, lr}
  506c5a:	4614      	mov	r4, r2
  506c5c:	2500      	movs	r5, #0
  506c5e:	4606      	mov	r6, r0
  506c60:	f8ad 5004 	strh.w	r5, [sp, #4]
  506c64:	f100 0209 	add.w	r2, r0, #9
  506c68:	7ac0      	ldrb	r0, [r0, #11]
  506c6a:	460f      	mov	r7, r1
  506c6c:	2807      	cmp	r0, #7
  506c6e:	d001      	beq.n	506c74 <bthci_cmd_vs_FactoryCommitBdAddr_patch+0x1e>
  506c70:	2817      	cmp	r0, #23
  506c72:	d110      	bne.n	506c96 <bthci_cmd_vs_FactoryCommitBdAddr_patch+0x40>
  506c74:	7a50      	ldrb	r0, [r2, #9]
  506c76:	b970      	cbnz	r0, 506c96 <bthci_cmd_vs_FactoryCommitBdAddr_patch+0x40>
  506c78:	a901      	add	r1, sp, #4
  506c7a:	9100      	str	r1, [sp, #0]
  506c7c:	f44f 7040 	mov.w	r0, #768	@ 0x300
  506c80:	2306      	movs	r3, #6
  506c82:	1cd2      	adds	r2, r2, #3
  506c84:	2100      	movs	r1, #0
  506c86:	f000 fa6b 	bl	507160 <config_FactoryCommit_patch>
  506c8a:	b138      	cbz	r0, 506c9c <bthci_cmd_vs_FactoryCommitBdAddr_patch+0x46>
  506c8c:	4622      	mov	r2, r4
  506c8e:	4639      	mov	r1, r7
  506c90:	4630      	mov	r0, r6
  506c92:	f798 f694 	bl	9f9be <Afa017a00>
  506c96:	7165      	strb	r5, [r4, #5]
  506c98:	e8bd 81fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, pc}
  506c9c:	2011      	movs	r0, #17
  506c9e:	7160      	strb	r0, [r4, #5]
  506ca0:	e7fa      	b.n	506c98 <bthci_cmd_vs_FactoryCommitBdAddr_patch+0x42>

00506ca2 <bthci_cmd_vs_SetEncryptionKeySizePatch>:
  506ca2:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  506ca6:	4dcc      	ldr	r5, [pc, #816]	@ (506fd8 <bthci_cmd_vs_SetSleepMode_Patch+0x28>)
  506ca8:	f100 0709 	add.w	r7, r0, #9
  506cac:	2600      	movs	r6, #0
  506cae:	f8b5 0064 	ldrh.w	r0, [r5, #100]	@ 0x64
  506cb2:	f8b7 1003 	ldrh.w	r1, [r7, #3]
  506cb6:	4614      	mov	r4, r2
  506cb8:	4288      	cmp	r0, r1
  506cba:	d102      	bne.n	506cc2 <bthci_cmd_vs_SetEncryptionKeySizePatch+0x20>
  506cbc:	7156      	strb	r6, [r2, #5]
  506cbe:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  506cc2:	2000      	movs	r0, #0
  506cc4:	f76e f6ae 	bl	75a24 <Aee6e0a80>
  506cc8:	b108      	cbz	r0, 506cce <bthci_cmd_vs_SetEncryptionKeySizePatch+0x2c>
  506cca:	200c      	movs	r0, #12
  506ccc:	e00d      	b.n	506cea <bthci_cmd_vs_SetEncryptionKeySizePatch+0x48>
  506cce:	f8b7 0003 	ldrh.w	r0, [r7, #3]
  506cd2:	fab0 f180 	clz	r1, r0
  506cd6:	f1c1 0220 	rsb	r2, r1, #32
  506cda:	fa90 f1a0 	rbit	r1, r0
  506cde:	fab1 f181 	clz	r1, r1
  506ce2:	1c49      	adds	r1, r1, #1
  506ce4:	2907      	cmp	r1, #7
  506ce6:	d202      	bcs.n	506cee <bthci_cmd_vs_SetEncryptionKeySizePatch+0x4c>
  506ce8:	2012      	movs	r0, #18
  506cea:	7160      	strb	r0, [r4, #5]
  506cec:	e7e7      	b.n	506cbe <bthci_cmd_vs_SetEncryptionKeySizePatch+0x1c>
  506cee:	f8a5 0064 	strh.w	r0, [r5, #100]	@ 0x64
  506cf2:	f885 214b 	strb.w	r2, [r5, #331]	@ 0x14b
  506cf6:	f885 114a 	strb.w	r1, [r5, #330]	@ 0x14a
  506cfa:	7166      	strb	r6, [r4, #5]
  506cfc:	e7df      	b.n	506cbe <bthci_cmd_vs_SetEncryptionKeySizePatch+0x1c>

00506cfe <bthci_cmd_vs_SetTransmitPowerPatch>:
  506cfe:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  506d02:	f100 0509 	add.w	r5, r0, #9
  506d06:	4617      	mov	r7, r2
  506d08:	8980      	ldrh	r0, [r0, #12]
  506d0a:	2105      	movs	r1, #5
  506d0c:	f76e f398 	bl	75440 <A185d4400>
  506d10:	4606      	mov	r6, r0
  506d12:	f8b5 0003 	ldrh.w	r0, [r5, #3]
  506d16:	f775 f4ce 	bl	7c6b6 <rmulp_getBaseConnFromHciConnhandle>
  506d1a:	4680      	mov	r8, r0
  506d1c:	f995 4005 	ldrsb.w	r4, [r5, #5]
  506d20:	f7ab f787 	bl	b2c32 <Ab9e92300>
  506d24:	4603      	mov	r3, r0
  506d26:	48ad      	ldr	r0, [pc, #692]	@ (506fdc <bthci_cmd_vs_SetSleepMode_Patch+0x2c>)
  506d28:	2100      	movs	r1, #0
  506d2a:	b98e      	cbnz	r6, 506d50 <bthci_cmd_vs_SetTransmitPowerPatch+0x52>
  506d2c:	f1b8 0f00 	cmp.w	r8, #0
  506d30:	d10e      	bne.n	506d50 <bthci_cmd_vs_SetTransmitPowerPatch+0x52>
  506d32:	f8b5 1003 	ldrh.w	r1, [r5, #3]
  506d36:	29fd      	cmp	r1, #253	@ 0xfd
  506d38:	d005      	beq.n	506d46 <bthci_cmd_vs_SetTransmitPowerPatch+0x48>
  506d3a:	29fe      	cmp	r1, #254	@ 0xfe
  506d3c:	d005      	beq.n	506d4a <bthci_cmd_vs_SetTransmitPowerPatch+0x4c>
  506d3e:	29ff      	cmp	r1, #255	@ 0xff
  506d40:	d005      	beq.n	506d4e <bthci_cmd_vs_SetTransmitPowerPatch+0x50>
  506d42:	2002      	movs	r0, #2
  506d44:	e013      	b.n	506d6e <bthci_cmd_vs_SetTransmitPowerPatch+0x70>
  506d46:	2103      	movs	r1, #3
  506d48:	e002      	b.n	506d50 <bthci_cmd_vs_SetTransmitPowerPatch+0x52>
  506d4a:	2101      	movs	r1, #1
  506d4c:	e000      	b.n	506d50 <bthci_cmd_vs_SetTransmitPowerPatch+0x52>
  506d4e:	2102      	movs	r1, #2
  506d50:	4aa1      	ldr	r2, [pc, #644]	@ (506fd8 <bthci_cmd_vs_SetSleepMode_Patch+0x28>)
  506d52:	7cd2      	ldrb	r2, [r2, #19]
  506d54:	0712      	lsls	r2, r2, #28
  506d56:	d501      	bpl.n	506d5c <bthci_cmd_vs_SetTransmitPowerPatch+0x5e>
  506d58:	2011      	movs	r0, #17
  506d5a:	e008      	b.n	506d6e <bthci_cmd_vs_SetTransmitPowerPatch+0x70>
  506d5c:	f990 2000 	ldrsb.w	r2, [r0]
  506d60:	42a2      	cmp	r2, r4
  506d62:	db03      	blt.n	506d6c <bthci_cmd_vs_SetTransmitPowerPatch+0x6e>
  506d64:	f990 200e 	ldrsb.w	r2, [r0, #14]
  506d68:	42a2      	cmp	r2, r4
  506d6a:	dd02      	ble.n	506d72 <bthci_cmd_vs_SetTransmitPowerPatch+0x74>
  506d6c:	2030      	movs	r0, #48	@ 0x30
  506d6e:	7178      	strb	r0, [r7, #5]
  506d70:	e7a5      	b.n	506cbe <bthci_cmd_vs_SetEncryptionKeySizePatch+0x1c>
  506d72:	4d9b      	ldr	r5, [pc, #620]	@ (506fe0 <bthci_cmd_vs_SetSleepMode_Patch+0x30>)
  506d74:	782a      	ldrb	r2, [r5, #0]
  506d76:	b142      	cbz	r2, 506d8a <bthci_cmd_vs_SetTransmitPowerPatch+0x8c>
  506d78:	786a      	ldrb	r2, [r5, #1]
  506d7a:	78af      	ldrb	r7, [r5, #2]
  506d7c:	eb00 0242 	add.w	r2, r0, r2, lsl #1
  506d80:	7017      	strb	r7, [r2, #0]
  506d82:	78ef      	ldrb	r7, [r5, #3]
  506d84:	7057      	strb	r7, [r2, #1]
  506d86:	2200      	movs	r2, #0
  506d88:	e004      	b.n	506d94 <bthci_cmd_vs_SetTransmitPowerPatch+0x96>
  506d8a:	2201      	movs	r2, #1
  506d8c:	702a      	strb	r2, [r5, #0]
  506d8e:	e7fa      	b.n	506d86 <bthci_cmd_vs_SetTransmitPowerPatch+0x88>
  506d90:	1c52      	adds	r2, r2, #1
  506d92:	b2d2      	uxtb	r2, r2
  506d94:	eb00 0742 	add.w	r7, r0, r2, lsl #1
  506d98:	f997 7000 	ldrsb.w	r7, [r7]
  506d9c:	42a7      	cmp	r7, r4
  506d9e:	db01      	blt.n	506da4 <bthci_cmd_vs_SetTransmitPowerPatch+0xa6>
  506da0:	429a      	cmp	r2, r3
  506da2:	d3f5      	bcc.n	506d90 <bthci_cmd_vs_SetTransmitPowerPatch+0x92>
  506da4:	b10a      	cbz	r2, 506daa <bthci_cmd_vs_SetTransmitPowerPatch+0xac>
  506da6:	1e52      	subs	r2, r2, #1
  506da8:	b2d2      	uxtb	r2, r2
  506daa:	eb00 0042 	add.w	r0, r0, r2, lsl #1
  506dae:	706a      	strb	r2, [r5, #1]
  506db0:	f990 3000 	ldrsb.w	r3, [r0]
  506db4:	70ab      	strb	r3, [r5, #2]
  506db6:	f890 c001 	ldrb.w	ip, [r0, #1]
  506dba:	f885 c003 	strb.w	ip, [r5, #3]
  506dbe:	2903      	cmp	r1, #3
  506dc0:	d014      	beq.n	506dec <bthci_cmd_vs_SetTransmitPowerPatch+0xee>
  506dc2:	78c5      	ldrb	r5, [r0, #3]
  506dc4:	1ae7      	subs	r7, r4, r3
  506dc6:	eba5 050c 	sub.w	r5, r5, ip
  506dca:	437d      	muls	r5, r7
  506dcc:	f990 7002 	ldrsb.w	r7, [r0, #2]
  506dd0:	7004      	strb	r4, [r0, #0]
  506dd2:	1afb      	subs	r3, r7, r3
  506dd4:	fb95 f3f3 	sdiv	r3, r5, r3
  506dd8:	4463      	add	r3, ip
  506dda:	7043      	strb	r3, [r0, #1]
  506ddc:	b18e      	cbz	r6, 506e02 <bthci_cmd_vs_SetTransmitPowerPatch+0x104>
  506dde:	f886 20a0 	strb.w	r2, [r6, #160]	@ 0xa0
  506de2:	6830      	ldr	r0, [r6, #0]
  506de4:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  506de8:	f7ab b6fc 	b.w	b2be4 <Adcd1d200>
  506dec:	4c7d      	ldr	r4, [pc, #500]	@ (506fe4 <bthci_cmd_vs_SetSleepMode_Patch+0x34>)
  506dee:	4618      	mov	r0, r3
  506df0:	76a3      	strb	r3, [r4, #26]
  506df2:	f7ac f0fa 	bl	b2fea <lm_GetPowerRegValue>
  506df6:	497c      	ldr	r1, [pc, #496]	@ (506fe8 <bthci_cmd_vs_SetSleepMode_Patch+0x38>)
  506df8:	6809      	ldr	r1, [r1, #0]
  506dfa:	f360 210f 	bfi	r1, r0, #8, #8
  506dfe:	8261      	strh	r1, [r4, #18]
  506e00:	e75d      	b.n	506cbe <bthci_cmd_vs_SetEncryptionKeySizePatch+0x1c>
  506e02:	4640      	mov	r0, r8
  506e04:	e8bd 41f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, lr}
  506e08:	f775 b6ec 	b.w	7cbe4 <A2e7e0c00>

00506e0c <SetHclkValue>:
  506e0c:	b510      	push	{r4, lr}
  506e0e:	0001      	movs	r1, r0
  506e10:	f04f 0000 	mov.w	r0, #0
  506e14:	d007      	beq.n	506e26 <SetHclkValue+0x1a>
  506e16:	2901      	cmp	r1, #1
  506e18:	d104      	bne.n	506e24 <SetHclkValue+0x18>
  506e1a:	2109      	movs	r1, #9
  506e1c:	2002      	movs	r0, #2
  506e1e:	f778 f773 	bl	7fd08 <clock_Request>
  506e22:	b2c0      	uxtb	r0, r0
  506e24:	bd10      	pop	{r4, pc}
  506e26:	2108      	movs	r1, #8
  506e28:	e7f8      	b.n	506e1c <SetHclkValue+0x10>

00506e2a <SetPauseClockValue>:
  506e2a:	b510      	push	{r4, lr}
  506e2c:	2400      	movs	r4, #0
  506e2e:	1e80      	subs	r0, r0, #2
  506e30:	2808      	cmp	r0, #8
  506e32:	d221      	bcs.n	506e78 <SetPauseClockValue+0x4e>
  506e34:	e8df f000 	tbb	[pc, r0]
  506e38:	0d0b0604 	.word	0x0d0b0604
  506e3c:	1513110f 	.word	0x1513110f
  506e40:	2002      	movs	r0, #2
  506e42:	e000      	b.n	506e46 <SetPauseClockValue+0x1c>
  506e44:	2003      	movs	r0, #3
  506e46:	f778 f684 	bl	7fb52 <Af2ef9a00>
  506e4a:	b2c4      	uxtb	r4, r0
  506e4c:	e014      	b.n	506e78 <SetPauseClockValue+0x4e>
  506e4e:	2004      	movs	r0, #4
  506e50:	e7f9      	b.n	506e46 <SetPauseClockValue+0x1c>
  506e52:	2005      	movs	r0, #5
  506e54:	e7f7      	b.n	506e46 <SetPauseClockValue+0x1c>
  506e56:	2006      	movs	r0, #6
  506e58:	e7f5      	b.n	506e46 <SetPauseClockValue+0x1c>
  506e5a:	2007      	movs	r0, #7
  506e5c:	e7f3      	b.n	506e46 <SetPauseClockValue+0x1c>
  506e5e:	2008      	movs	r0, #8
  506e60:	e7f1      	b.n	506e46 <SetPauseClockValue+0x1c>
  506e62:	2009      	movs	r0, #9
  506e64:	f778 f68f 	bl	7fb86 <A59867000>
  506e68:	f44f 1148 	mov.w	r1, #3276800	@ 0x320000
  506e6c:	f44f 40e0 	mov.w	r0, #28672	@ 0x7000
  506e70:	6008      	str	r0, [r1, #0]
  506e72:	2009      	movs	r0, #9
  506e74:	f778 f687 	bl	7fb86 <A59867000>
  506e78:	4620      	mov	r0, r4
  506e7a:	bd10      	pop	{r4, pc}

00506e7c <ResetPauseClockBypassMask>:
  506e7c:	b510      	push	{r4, lr}
  506e7e:	f44f 1448 	mov.w	r4, #3276800	@ 0x320000
  506e82:	6820      	ldr	r0, [r4, #0]
  506e84:	2002      	movs	r0, #2
  506e86:	f7ff ffd0 	bl	506e2a <SetPauseClockValue>
  506e8a:	2800      	cmp	r0, #0
  506e8c:	d00e      	beq.n	506eac <ResetPauseClockBypassMask+0x30>
  506e8e:	6820      	ldr	r0, [r4, #0]
  506e90:	f645 71ff 	movw	r1, #24575	@ 0x5fff
  506e94:	4008      	ands	r0, r1
  506e96:	6020      	str	r0, [r4, #0]
  506e98:	6820      	ldr	r0, [r4, #0]
  506e9a:	f440 6000 	orr.w	r0, r0, #2048	@ 0x800
  506e9e:	6020      	str	r0, [r4, #0]
  506ea0:	2000      	movs	r0, #0
  506ea2:	f7ff ffb3 	bl	506e0c <SetHclkValue>
  506ea6:	2800      	cmp	r0, #0
  506ea8:	d000      	beq.n	506eac <ResetPauseClockBypassMask+0x30>
  506eaa:	2001      	movs	r0, #1
  506eac:	bd10      	pop	{r4, pc}

00506eae <bthci_cmd_vs_SetCoreClockValue>:
  506eae:	b570      	push	{r4, r5, r6, lr}
  506eb0:	f100 0409 	add.w	r4, r0, #9
  506eb4:	7b40      	ldrb	r0, [r0, #13]
  506eb6:	2600      	movs	r6, #0
  506eb8:	4615      	mov	r5, r2
  506eba:	2809      	cmp	r0, #9
  506ebc:	d00b      	beq.n	506ed6 <bthci_cmd_vs_SetCoreClockValue+0x28>
  506ebe:	f7ff ffdd 	bl	506e7c <ResetPauseClockBypassMask>
  506ec2:	b1a0      	cbz	r0, 506eee <bthci_cmd_vs_SetCoreClockValue+0x40>
  506ec4:	7920      	ldrb	r0, [r4, #4]
  506ec6:	f7ff ffb0 	bl	506e2a <SetPauseClockValue>
  506eca:	b180      	cbz	r0, 506eee <bthci_cmd_vs_SetCoreClockValue+0x40>
  506ecc:	78e0      	ldrb	r0, [r4, #3]
  506ece:	f7ff ff9d 	bl	506e0c <SetHclkValue>
  506ed2:	b950      	cbnz	r0, 506eea <bthci_cmd_vs_SetCoreClockValue+0x3c>
  506ed4:	e00b      	b.n	506eee <bthci_cmd_vs_SetCoreClockValue+0x40>
  506ed6:	2001      	movs	r0, #1
  506ed8:	f7ff ff98 	bl	506e0c <SetHclkValue>
  506edc:	2800      	cmp	r0, #0
  506ede:	d005      	beq.n	506eec <bthci_cmd_vs_SetCoreClockValue+0x3e>
  506ee0:	7920      	ldrb	r0, [r4, #4]
  506ee2:	f7ff ffa2 	bl	506e2a <SetPauseClockValue>
  506ee6:	2800      	cmp	r0, #0
  506ee8:	d000      	beq.n	506eec <bthci_cmd_vs_SetCoreClockValue+0x3e>
  506eea:	716e      	strb	r6, [r5, #5]
  506eec:	bd70      	pop	{r4, r5, r6, pc}
  506eee:	2012      	movs	r0, #18
  506ef0:	7168      	strb	r0, [r5, #5]
  506ef2:	bd70      	pop	{r4, r5, r6, pc}

00506ef4 <bthci_cmd_vs_GetCoreClockValue>:
  506ef4:	b570      	push	{r4, r5, r6, lr}
  506ef6:	f44f 1648 	mov.w	r6, #3276800	@ 0x320000
  506efa:	4614      	mov	r4, r2
  506efc:	6830      	ldr	r0, [r6, #0]
  506efe:	6831      	ldr	r1, [r6, #0]
  506f00:	f3c0 3003 	ubfx	r0, r0, #12, #4
  506f04:	f3c1 1503 	ubfx	r5, r1, #4, #4
  506f08:	b108      	cbz	r0, 506f0e <bthci_cmd_vs_GetCoreClockValue+0x1a>
  506f0a:	200b      	movs	r0, #11
  506f0c:	e001      	b.n	506f12 <bthci_cmd_vs_GetCoreClockValue+0x1e>
  506f0e:	f778 f784 	bl	7fe1a <A1ca23000>
  506f12:	71a0      	strb	r0, [r4, #6]
  506f14:	6830      	ldr	r0, [r6, #0]
  506f16:	f5b0 4fe0 	cmp.w	r0, #28672	@ 0x7000
  506f1a:	d007      	beq.n	506f2c <bthci_cmd_vs_GetCoreClockValue+0x38>
  506f1c:	2d07      	cmp	r5, #7
  506f1e:	d215      	bcs.n	506f4c <bthci_cmd_vs_GetCoreClockValue+0x58>
  506f20:	e8df f005 	tbb	[pc, r5]
  506f24:	0c0e1012 	.word	0x0c0e1012
  506f28:	0006080a 	.word	0x0006080a
  506f2c:	2009      	movs	r0, #9
  506f2e:	e00c      	b.n	506f4a <bthci_cmd_vs_GetCoreClockValue+0x56>
  506f30:	2002      	movs	r0, #2
  506f32:	e00a      	b.n	506f4a <bthci_cmd_vs_GetCoreClockValue+0x56>
  506f34:	2003      	movs	r0, #3
  506f36:	e008      	b.n	506f4a <bthci_cmd_vs_GetCoreClockValue+0x56>
  506f38:	2004      	movs	r0, #4
  506f3a:	e006      	b.n	506f4a <bthci_cmd_vs_GetCoreClockValue+0x56>
  506f3c:	2005      	movs	r0, #5
  506f3e:	e004      	b.n	506f4a <bthci_cmd_vs_GetCoreClockValue+0x56>
  506f40:	2006      	movs	r0, #6
  506f42:	e002      	b.n	506f4a <bthci_cmd_vs_GetCoreClockValue+0x56>
  506f44:	2007      	movs	r0, #7
  506f46:	e000      	b.n	506f4a <bthci_cmd_vs_GetCoreClockValue+0x56>
  506f48:	2008      	movs	r0, #8
  506f4a:	71e0      	strb	r0, [r4, #7]
  506f4c:	2000      	movs	r0, #0
  506f4e:	7160      	strb	r0, [r4, #5]
  506f50:	bd70      	pop	{r4, r5, r6, pc}

00506f52 <getConnPtr>:
  506f52:	b570      	push	{r4, r5, r6, lr}
  506f54:	2000      	movs	r0, #0
  506f56:	4604      	mov	r4, r0
  506f58:	4d24      	ldr	r5, [pc, #144]	@ (506fec <bthci_cmd_vs_SetSleepMode_Patch+0x3c>)
  506f5a:	e012      	b.n	506f82 <getConnPtr+0x30>
  506f5c:	1c60      	adds	r0, r4, #1
  506f5e:	f76d f74e 	bl	74dfe <Abbd40000>
  506f62:	b160      	cbz	r0, 506f7e <getConnPtr+0x2c>
  506f64:	69c1      	ldr	r1, [r0, #28]
  506f66:	02ca      	lsls	r2, r1, #11
  506f68:	d509      	bpl.n	506f7e <getConnPtr+0x2c>
  506f6a:	f3c1 01c4 	ubfx	r1, r1, #3, #5
  506f6e:	2902      	cmp	r1, #2
  506f70:	d305      	bcc.n	506f7e <getConnPtr+0x2c>
  506f72:	290c      	cmp	r1, #12
  506f74:	d003      	beq.n	506f7e <getConnPtr+0x2c>
  506f76:	f890 10f5 	ldrb.w	r1, [r0, #245]	@ 0xf5
  506f7a:	2901      	cmp	r1, #1
  506f7c:	d104      	bne.n	506f88 <getConnPtr+0x36>
  506f7e:	1c64      	adds	r4, r4, #1
  506f80:	b2e4      	uxtb	r4, r4
  506f82:	7829      	ldrb	r1, [r5, #0]
  506f84:	428c      	cmp	r4, r1
  506f86:	d3e9      	bcc.n	506f5c <getConnPtr+0xa>
  506f88:	bd70      	pop	{r4, r5, r6, pc}

00506f8a <bthci_cmd_vs_InitiateSamNegotiations>:
  506f8a:	b570      	push	{r4, r5, r6, lr}
  506f8c:	4615      	mov	r5, r2
  506f8e:	f100 0409 	add.w	r4, r0, #9
  506f92:	f7ff ffde 	bl	506f52 <getConnPtr>
  506f96:	4606      	mov	r6, r0
  506f98:	6800      	ldr	r0, [r0, #0]
  506f9a:	f791 f41e 	bl	987da <Adce78e80>
  506f9e:	78e0      	ldrb	r0, [r4, #3]
  506fa0:	f7fd fb97 	bl	5046d2 <lm_sam_insertSamNegotiationQueue>
  506fa4:	4630      	mov	r0, r6
  506fa6:	f7fd fb0a 	bl	5045be <lm_sam_InitiateSamNegotiations_Process>
  506faa:	2000      	movs	r0, #0
  506fac:	7168      	strb	r0, [r5, #5]
  506fae:	bd70      	pop	{r4, r5, r6, pc}

00506fb0 <bthci_cmd_vs_SetSleepMode_Patch>:
  506fb0:	b4f0      	push	{r4, r5, r6, r7}
  506fb2:	4c0f      	ldr	r4, [pc, #60]	@ (506ff0 <bthci_cmd_vs_SetSleepMode_Patch+0x40>)
  506fb4:	7b06      	ldrb	r6, [r0, #12]
  506fb6:	4d0f      	ldr	r5, [pc, #60]	@ (506ff4 <bthci_cmd_vs_SetSleepMode_Patch+0x44>)
  506fb8:	6823      	ldr	r3, [r4, #0]
  506fba:	b13e      	cbz	r6, 506fcc <bthci_cmd_vs_SetSleepMode_Patch+0x1c>
  506fbc:	f023 0308 	bic.w	r3, r3, #8
  506fc0:	6023      	str	r3, [r4, #0]
  506fc2:	2301      	movs	r3, #1
  506fc4:	702b      	strb	r3, [r5, #0]
  506fc6:	bcf0      	pop	{r4, r5, r6, r7}
  506fc8:	f798 b77e 	b.w	9fec8 <A54075800>
  506fcc:	f043 0308 	orr.w	r3, r3, #8
  506fd0:	6023      	str	r3, [r4, #0]
  506fd2:	2300      	movs	r3, #0
  506fd4:	e7f6      	b.n	506fc4 <bthci_cmd_vs_SetSleepMode_Patch+0x14>
  506fd6:	0000      	.short	0x0000
  506fd8:	00201040 	.word	0x00201040
  506fdc:	00200b6c 	.word	0x00200b6c
  506fe0:	002103a0 	.word	0x002103a0
  506fe4:	002014e0 	.word	0x002014e0
  506fe8:	00318304 	.word	0x00318304
  506fec:	00200f10 	.word	0x00200f10
  506ff0:	00201bc4 	.word	0x00201bc4
  506ff4:	00201be0 	.word	0x00201be0

00506ff8 <lm_Write_TxPwrTable>:
  506ff8:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  506ffc:	f44f 03c8 	mov.w	r3, #6553600	@ 0x640000
  507000:	2200      	movs	r2, #0
  507002:	6d9b      	ldr	r3, [r3, #88]	@ 0x58
  507004:	4616      	mov	r6, r2
  507006:	f3c3 17c0 	ubfx	r7, r3, #7, #1
  50700a:	b130      	cbz	r0, 50701a <lm_Write_TxPwrTable+0x22>
  50700c:	b10f      	cbz	r7, 507012 <lm_Write_TxPwrTable+0x1a>
  50700e:	4c50      	ldr	r4, [pc, #320]	@ (507150 <lm_Write_TxPwrTable+0x158>)
  507010:	e001      	b.n	507016 <lm_Write_TxPwrTable+0x1e>
  507012:	4c4f      	ldr	r4, [pc, #316]	@ (507150 <lm_Write_TxPwrTable+0x158>)
  507014:	3c34      	subs	r4, #52	@ 0x34
  507016:	2306      	movs	r3, #6
  507018:	e008      	b.n	50702c <lm_Write_TxPwrTable+0x34>
  50701a:	b11f      	cbz	r7, 507024 <lm_Write_TxPwrTable+0x2c>
  50701c:	4c4c      	ldr	r4, [pc, #304]	@ (507150 <lm_Write_TxPwrTable+0x158>)
  50701e:	2205      	movs	r2, #5
  507020:	3c28      	subs	r4, #40	@ 0x28
  507022:	e002      	b.n	50702a <lm_Write_TxPwrTable+0x32>
  507024:	4c4a      	ldr	r4, [pc, #296]	@ (507150 <lm_Write_TxPwrTable+0x158>)
  507026:	2204      	movs	r2, #4
  507028:	3c5c      	subs	r4, #92	@ 0x5c
  50702a:	2314      	movs	r3, #20
  50702c:	f994 c000 	ldrsb.w	ip, [r4]
  507030:	2500      	movs	r5, #0
  507032:	458c      	cmp	ip, r1
  507034:	dd34      	ble.n	5070a0 <lm_Write_TxPwrTable+0xa8>
  507036:	b938      	cbnz	r0, 507048 <lm_Write_TxPwrTable+0x50>
  507038:	eb04 0c42 	add.w	ip, r4, r2, lsl #1
  50703c:	f99c c000 	ldrsb.w	ip, [ip]
  507040:	458c      	cmp	ip, r1
  507042:	db01      	blt.n	507048 <lm_Write_TxPwrTable+0x50>
  507044:	4615      	mov	r5, r2
  507046:	e02b      	b.n	5070a0 <lm_Write_TxPwrTable+0xa8>
  507048:	eb04 0243 	add.w	r2, r4, r3, lsl #1
  50704c:	f912 2c02 	ldrsb.w	r2, [r2, #-2]
  507050:	428a      	cmp	r2, r1
  507052:	db02      	blt.n	50705a <lm_Write_TxPwrTable+0x62>
  507054:	1e5b      	subs	r3, r3, #1
  507056:	b2dd      	uxtb	r5, r3
  507058:	e022      	b.n	5070a0 <lm_Write_TxPwrTable+0xa8>
  50705a:	2201      	movs	r2, #1
  50705c:	e011      	b.n	507082 <lm_Write_TxPwrTable+0x8a>
  50705e:	eb04 0842 	add.w	r8, r4, r2, lsl #1
  507062:	f998 c000 	ldrsb.w	ip, [r8]
  507066:	458c      	cmp	ip, r1
  507068:	d101      	bne.n	50706e <lm_Write_TxPwrTable+0x76>
  50706a:	4615      	mov	r5, r2
  50706c:	e00b      	b.n	507086 <lm_Write_TxPwrTable+0x8e>
  50706e:	dd06      	ble.n	50707e <lm_Write_TxPwrTable+0x86>
  507070:	f998 c002 	ldrsb.w	ip, [r8, #2]
  507074:	458c      	cmp	ip, r1
  507076:	da02      	bge.n	50707e <lm_Write_TxPwrTable+0x86>
  507078:	4615      	mov	r5, r2
  50707a:	2601      	movs	r6, #1
  50707c:	e004      	b.n	507088 <lm_Write_TxPwrTable+0x90>
  50707e:	1c52      	adds	r2, r2, #1
  507080:	b2d2      	uxtb	r2, r2
  507082:	429a      	cmp	r2, r3
  507084:	d3eb      	bcc.n	50705e <lm_Write_TxPwrTable+0x66>
  507086:	b15e      	cbz	r6, 5070a0 <lm_Write_TxPwrTable+0xa8>
  507088:	eb04 0145 	add.w	r1, r4, r5, lsl #1
  50708c:	f991 2000 	ldrsb.w	r2, [r1]
  507090:	f991 1002 	ldrsb.w	r1, [r1, #2]
  507094:	4411      	add	r1, r2
  507096:	eb01 71d1 	add.w	r1, r1, r1, lsr #31
  50709a:	1049      	asrs	r1, r1, #1
  50709c:	b249      	sxtb	r1, r1
  50709e:	e003      	b.n	5070a8 <lm_Write_TxPwrTable+0xb0>
  5070a0:	eb04 0145 	add.w	r1, r4, r5, lsl #1
  5070a4:	f991 1000 	ldrsb.w	r1, [r1]
  5070a8:	2800      	cmp	r0, #0
  5070aa:	4688      	mov	r8, r1
  5070ac:	eb04 0045 	add.w	r0, r4, r5, lsl #1
  5070b0:	d003      	beq.n	5070ba <lm_Write_TxPwrTable+0xc2>
  5070b2:	4928      	ldr	r1, [pc, #160]	@ (507154 <lm_Write_TxPwrTable+0x15c>)
  5070b4:	7840      	ldrb	r0, [r0, #1]
  5070b6:	6008      	str	r0, [r1, #0]
  5070b8:	e047      	b.n	50714a <lm_Write_TxPwrTable+0x152>
  5070ba:	4927      	ldr	r1, [pc, #156]	@ (507158 <lm_Write_TxPwrTable+0x160>)
  5070bc:	f990 0000 	ldrsb.w	r0, [r0]
  5070c0:	f8df 9098 	ldr.w	r9, [pc, #152]	@ 50715c <lm_Write_TxPwrTable+0x164>
  5070c4:	7989      	ldrb	r1, [r1, #6]
  5070c6:	4288      	cmp	r0, r1
  5070c8:	dd01      	ble.n	5070ce <lm_Write_TxPwrTable+0xd6>
  5070ca:	2101      	movs	r1, #1
  5070cc:	e000      	b.n	5070d0 <lm_Write_TxPwrTable+0xd8>
  5070ce:	2100      	movs	r1, #0
  5070d0:	f889 1001 	strb.w	r1, [r9, #1]
  5070d4:	f73a f1da 	bl	4148c <Ae9048e00>
  5070d8:	464a      	mov	r2, r9
  5070da:	f889 0000 	strb.w	r0, [r9]
  5070de:	b10f      	cbz	r7, 5070e4 <lm_Write_TxPwrTable+0xec>
  5070e0:	2004      	movs	r0, #4
  5070e2:	e000      	b.n	5070e6 <lm_Write_TxPwrTable+0xee>
  5070e4:	2008      	movs	r0, #8
  5070e6:	70d0      	strb	r0, [r2, #3]
  5070e8:	f8df c064 	ldr.w	ip, [pc, #100]	@ 507150 <lm_Write_TxPwrTable+0x158>
  5070ec:	7090      	strb	r0, [r2, #2]
  5070ee:	2000      	movs	r0, #0
  5070f0:	f10c 0c0c 	add.w	ip, ip, #12
  5070f4:	e026      	b.n	507144 <lm_Write_TxPwrTable+0x14c>
  5070f6:	eb05 0140 	add.w	r1, r5, r0, lsl #1
  5070fa:	b1a6      	cbz	r6, 507126 <lm_Write_TxPwrTable+0x12e>
  5070fc:	eb04 0141 	add.w	r1, r4, r1, lsl #1
  507100:	f991 3000 	ldrsb.w	r3, [r1]
  507104:	f991 7002 	ldrsb.w	r7, [r1, #2]
  507108:	443b      	add	r3, r7
  50710a:	eb03 73d3 	add.w	r3, r3, r3, lsr #31
  50710e:	eb02 0740 	add.w	r7, r2, r0, lsl #1
  507112:	105b      	asrs	r3, r3, #1
  507114:	753b      	strb	r3, [r7, #20]
  507116:	713b      	strb	r3, [r7, #4]
  507118:	7578      	strb	r0, [r7, #21]
  50711a:	7178      	strb	r0, [r7, #5]
  50711c:	784b      	ldrb	r3, [r1, #1]
  50711e:	78c9      	ldrb	r1, [r1, #3]
  507120:	4419      	add	r1, r3
  507122:	0849      	lsrs	r1, r1, #1
  507124:	e009      	b.n	50713a <lm_Write_TxPwrTable+0x142>
  507126:	eb04 0341 	add.w	r3, r4, r1, lsl #1
  50712a:	eb02 0740 	add.w	r7, r2, r0, lsl #1
  50712e:	7819      	ldrb	r1, [r3, #0]
  507130:	7539      	strb	r1, [r7, #20]
  507132:	7139      	strb	r1, [r7, #4]
  507134:	7578      	strb	r0, [r7, #21]
  507136:	7178      	strb	r0, [r7, #5]
  507138:	7859      	ldrb	r1, [r3, #1]
  50713a:	f85c 3020 	ldr.w	r3, [ip, r0, lsl #2]
  50713e:	6019      	str	r1, [r3, #0]
  507140:	1c40      	adds	r0, r0, #1
  507142:	b2c0      	uxtb	r0, r0
  507144:	7891      	ldrb	r1, [r2, #2]
  507146:	4281      	cmp	r1, r0
  507148:	d8d5      	bhi.n	5070f6 <lm_Write_TxPwrTable+0xfe>
  50714a:	4640      	mov	r0, r8
  50714c:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  507150:	00210400 	.word	0x00210400
  507154:	0060019c 	.word	0x0060019c
  507158:	00201bd7 	.word	0x00201bd7
  50715c:	00200b68 	.word	0x00200b68

00507160 <config_FactoryCommit_patch>:
  507160:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  507164:	2510      	movs	r5, #16
  507166:	b085      	sub	sp, #20
  507168:	2400      	movs	r4, #0
  50716a:	4606      	mov	r6, r0
  50716c:	4691      	mov	r9, r2
  50716e:	469b      	mov	fp, r3
  507170:	46a0      	mov	r8, r4
  507172:	f10d 0a0c 	add.w	sl, sp, #12
  507176:	ab01      	add	r3, sp, #4
  507178:	aa02      	add	r2, sp, #8
  50717a:	2100      	movs	r1, #0
  50717c:	4628      	mov	r0, r5
  50717e:	f8cd a000 	str.w	sl, [sp]
  507182:	f740 f7dc 	bl	4813e <Af22de800>
  507186:	4607      	mov	r7, r0
  507188:	9802      	ldr	r0, [sp, #8]
  50718a:	b910      	cbnz	r0, 507192 <config_FactoryCommit_patch+0x32>
  50718c:	9901      	ldr	r1, [sp, #4]
  50718e:	29fe      	cmp	r1, #254	@ 0xfe
  507190:	d069      	beq.n	507266 <config_FactoryCommit_patch+0x106>
  507192:	9901      	ldr	r1, [sp, #4]
  507194:	f740 f74d 	bl	48032 <A3eff6400>
  507198:	b1b0      	cbz	r0, 5071c8 <config_FactoryCommit_patch+0x68>
  50719a:	9901      	ldr	r1, [sp, #4]
  50719c:	b2f0      	uxtb	r0, r6
  50719e:	4288      	cmp	r0, r1
  5071a0:	d167      	bne.n	507272 <config_FactoryCommit_patch+0x112>
  5071a2:	9802      	ldr	r0, [sp, #8]
  5071a4:	ebb0 2f16 	cmp.w	r0, r6, lsr #8
  5071a8:	d163      	bne.n	507272 <config_FactoryCommit_patch+0x112>
  5071aa:	9903      	ldr	r1, [sp, #12]
  5071ac:	f04f 0801 	mov.w	r8, #1
  5071b0:	4559      	cmp	r1, fp
  5071b2:	d913      	bls.n	5071dc <config_FactoryCommit_patch+0x7c>
  5071b4:	4931      	ldr	r1, [pc, #196]	@ (50727c <config_FactoryCommit_patch+0x11c>)
  5071b6:	2018      	movs	r0, #24
  5071b8:	f778 f066 	bl	7f288 <Aa319b800>
  5071bc:	f44f 3100 	mov.w	r1, #131072	@ 0x20000
  5071c0:	2012      	movs	r0, #18
  5071c2:	f6fa f38e 	bl	18e2 <A2b27b400>
  5071c6:	e031      	b.n	50722c <config_FactoryCommit_patch+0xcc>
  5071c8:	492d      	ldr	r1, [pc, #180]	@ (507280 <config_FactoryCommit_patch+0x120>)
  5071ca:	2018      	movs	r0, #24
  5071cc:	f778 f05c 	bl	7f288 <Aa319b800>
  5071d0:	f44f 3180 	mov.w	r1, #65536	@ 0x10000
  5071d4:	2012      	movs	r0, #18
  5071d6:	f6fa f384 	bl	18e2 <A2b27b400>
  5071da:	e7cc      	b.n	507176 <config_FactoryCommit_patch+0x16>
  5071dc:	2304      	movs	r3, #4
  5071de:	aa04      	add	r2, sp, #16
  5071e0:	2100      	movs	r1, #0
  5071e2:	4828      	ldr	r0, [pc, #160]	@ (507284 <config_FactoryCommit_patch+0x124>)
  5071e4:	f740 f574 	bl	47cd0 <Aba666b00>
  5071e8:	2000      	movs	r0, #0
  5071ea:	aa04      	add	r2, sp, #16
  5071ec:	00c3      	lsls	r3, r0, #3
  5071ee:	5c11      	ldrb	r1, [r2, r0]
  5071f0:	4099      	lsls	r1, r3
  5071f2:	4321      	orrs	r1, r4
  5071f4:	1c40      	adds	r0, r0, #1
  5071f6:	460c      	mov	r4, r1
  5071f8:	2804      	cmp	r0, #4
  5071fa:	d3f7      	bcc.n	5071ec <config_FactoryCommit_patch+0x8c>
  5071fc:	f004 0003 	and.w	r0, r4, #3
  507200:	f1c0 0004 	rsb	r0, r0, #4
  507204:	4408      	add	r0, r1
  507206:	3010      	adds	r0, #16
  507208:	4682      	mov	sl, r0
  50720a:	2100      	movs	r1, #0
  50720c:	f704 f14b 	bl	b4a6 <A4bfe3400>
  507210:	0004      	movs	r4, r0
  507212:	d00b      	beq.n	50722c <config_FactoryCommit_patch+0xcc>
  507214:	4602      	mov	r2, r0
  507216:	f44f 06a0 	mov.w	r6, #5242880	@ 0x500000
  50721a:	4653      	mov	r3, sl
  50721c:	2100      	movs	r1, #0
  50721e:	4630      	mov	r0, r6
  507220:	f740 f556 	bl	47cd0 <Aba666b00>
  507224:	19e8      	adds	r0, r5, r7
  507226:	4601      	mov	r1, r0
  507228:	1d82      	adds	r2, r0, #6
  50722a:	e00b      	b.n	507244 <config_FactoryCommit_patch+0xe4>
  50722c:	2000      	movs	r0, #0
  50722e:	b005      	add	sp, #20
  507230:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
  507234:	5c63      	ldrb	r3, [r4, r1]
  507236:	2bff      	cmp	r3, #255	@ 0xff
  507238:	d117      	bne.n	50726a <config_FactoryCommit_patch+0x10a>
  50723a:	1a0d      	subs	r5, r1, r0
  50723c:	f819 3005 	ldrb.w	r3, [r9, r5]
  507240:	5463      	strb	r3, [r4, r1]
  507242:	1c49      	adds	r1, r1, #1
  507244:	428a      	cmp	r2, r1
  507246:	d8f5      	bhi.n	507234 <config_FactoryCommit_patch+0xd4>
  507248:	f44f 7100 	mov.w	r1, #512	@ 0x200
  50724c:	4630      	mov	r0, r6
  50724e:	f741 f254 	bl	486fa <A10dbb400>
  507252:	b150      	cbz	r0, 50726a <config_FactoryCommit_patch+0x10a>
  507254:	4653      	mov	r3, sl
  507256:	4622      	mov	r2, r4
  507258:	2100      	movs	r1, #0
  50725a:	4630      	mov	r0, r6
  50725c:	f740 f64f 	bl	47efe <A4d4d5800>
  507260:	4620      	mov	r0, r4
  507262:	f703 f64f 	bl	af04 <Ae29e8bd0>
  507266:	4640      	mov	r0, r8
  507268:	e7e1      	b.n	50722e <config_FactoryCommit_patch+0xce>
  50726a:	4620      	mov	r0, r4
  50726c:	f703 f64a 	bl	af04 <Ae29e8bd0>
  507270:	e7dc      	b.n	50722c <config_FactoryCommit_patch+0xcc>
  507272:	9903      	ldr	r1, [sp, #12]
  507274:	19e8      	adds	r0, r5, r7
  507276:	1845      	adds	r5, r0, r1
  507278:	e77d      	b.n	507176 <config_FactoryCommit_patch+0x16>
  50727a:	0000      	.short	0x0000
  50727c:	81000504 	.word	0x81000504
  507280:	81000404 	.word	0x81000404
  507284:	0050000c 	.word	0x0050000c

00507288 <bcs_isrRxDoneInt_patch>:
  507288:	b570      	push	{r4, r5, r6, lr}
  50728a:	4e55      	ldr	r6, [pc, #340]	@ (5073e0 <bcs_isr_fn_replace_init+0x12>)
  50728c:	2400      	movs	r4, #0
  50728e:	7830      	ldrb	r0, [r6, #0]
  507290:	b110      	cbz	r0, 507298 <bcs_isrRxDoneInt_patch+0x10>
  507292:	f778 f23b 	bl	7f70c <clock_SystemTimeMicroseconds32_nolock>
  507296:	4604      	mov	r4, r0
  507298:	4852      	ldr	r0, [pc, #328]	@ (5073e4 <bcs_isr_fn_replace_init+0x16>)
  50729a:	7800      	ldrb	r0, [r0, #0]
  50729c:	b938      	cbnz	r0, 5072ae <bcs_isrRxDoneInt_patch+0x26>
  50729e:	4852      	ldr	r0, [pc, #328]	@ (5073e8 <bcs_isr_fn_replace_init+0x1a>)
  5072a0:	4952      	ldr	r1, [pc, #328]	@ (5073ec <bcs_isr_fn_replace_init+0x1e>)
  5072a2:	6800      	ldr	r0, [r0, #0]
  5072a4:	6008      	str	r0, [r1, #0]
  5072a6:	4852      	ldr	r0, [pc, #328]	@ (5073f0 <bcs_isr_fn_replace_init+0x22>)
  5072a8:	4952      	ldr	r1, [pc, #328]	@ (5073f4 <bcs_isr_fn_replace_init+0x26>)
  5072aa:	6800      	ldr	r0, [r0, #0]
  5072ac:	6008      	str	r0, [r1, #0]
  5072ae:	f7ba f45f 	bl	c1b70 <A826a9a00>
  5072b2:	4d51      	ldr	r5, [pc, #324]	@ (5073f8 <bcs_isr_fn_replace_init+0x2a>)
  5072b4:	b140      	cbz	r0, 5072c8 <bcs_isrRxDoneInt_patch+0x40>
  5072b6:	6828      	ldr	r0, [r5, #0]
  5072b8:	b130      	cbz	r0, 5072c8 <bcs_isrRxDoneInt_patch+0x40>
  5072ba:	7bc0      	ldrb	r0, [r0, #15]
  5072bc:	b110      	cbz	r0, 5072c4 <bcs_isrRxDoneInt_patch+0x3c>
  5072be:	f774 f51b 	bl	7bcf8 <A92787600>
  5072c2:	b108      	cbz	r0, 5072c8 <bcs_isrRxDoneInt_patch+0x40>
  5072c4:	6868      	ldr	r0, [r5, #4]
  5072c6:	b120      	cbz	r0, 5072d2 <bcs_isrRxDoneInt_patch+0x4a>
  5072c8:	f895 0039 	ldrb.w	r0, [r5, #57]	@ 0x39
  5072cc:	2803      	cmp	r0, #3
  5072ce:	d013      	beq.n	5072f8 <bcs_isrRxDoneInt_patch+0x70>
  5072d0:	e015      	b.n	5072fe <bcs_isrRxDoneInt_patch+0x76>
  5072d2:	6828      	ldr	r0, [r5, #0]
  5072d4:	6801      	ldr	r1, [r0, #0]
  5072d6:	6989      	ldr	r1, [r1, #24]
  5072d8:	b101      	cbz	r1, 5072dc <bcs_isrRxDoneInt_patch+0x54>
  5072da:	4788      	blx	r1
  5072dc:	6828      	ldr	r0, [r5, #0]
  5072de:	f783 f62c 	bl	8af3a <A1a302c60>
  5072e2:	6828      	ldr	r0, [r5, #0]
  5072e4:	f772 f7d9 	bl	7a29a <Ae15a3c00>
  5072e8:	b158      	cbz	r0, 507302 <bcs_isrRxDoneInt_patch+0x7a>
  5072ea:	6828      	ldr	r0, [r5, #0]
  5072ec:	f7ba f47f 	bl	c1bee <A4f698600>
  5072f0:	f7ba f490 	bl	c1c14 <A93652400>
  5072f4:	b938      	cbnz	r0, 507306 <bcs_isrRxDoneInt_patch+0x7e>
  5072f6:	e004      	b.n	507302 <bcs_isrRxDoneInt_patch+0x7a>
  5072f8:	f774 f632 	bl	7bf60 <A66a03600>
  5072fc:	b168      	cbz	r0, 50731a <bcs_isrRxDoneInt_patch+0x92>
  5072fe:	f770 f4bf 	bl	77c80 <Acee92000>
  507302:	f770 f371 	bl	779e8 <A68d12c00>
  507306:	7830      	ldrb	r0, [r6, #0]
  507308:	b128      	cbz	r0, 507316 <bcs_isrRxDoneInt_patch+0x8e>
  50730a:	f778 f1ff 	bl	7f70c <clock_SystemTimeMicroseconds32_nolock>
  50730e:	1b01      	subs	r1, r0, r4
  507310:	2001      	movs	r0, #1
  507312:	f743 f7cc 	bl	4b2ae <A75395c00>
  507316:	2001      	movs	r0, #1
  507318:	bd70      	pop	{r4, r5, r6, pc}
  50731a:	f770 f6b2 	bl	78082 <A95376700>
  50731e:	f770 f4af 	bl	77c80 <Acee92000>
  507322:	2001      	movs	r0, #1
  507324:	f770 f544 	bl	77db0 <A50d2fc00>
  507328:	e7eb      	b.n	507302 <bcs_isrRxDoneInt_patch+0x7a>

0050732a <bcs_isrTxDoneInt_patch>:
  50732a:	b570      	push	{r4, r5, r6, lr}
  50732c:	4e2c      	ldr	r6, [pc, #176]	@ (5073e0 <bcs_isr_fn_replace_init+0x12>)
  50732e:	2400      	movs	r4, #0
  507330:	7830      	ldrb	r0, [r6, #0]
  507332:	b110      	cbz	r0, 50733a <bcs_isrTxDoneInt_patch+0x10>
  507334:	f778 f1ea 	bl	7f70c <clock_SystemTimeMicroseconds32_nolock>
  507338:	4604      	mov	r4, r0
  50733a:	482a      	ldr	r0, [pc, #168]	@ (5073e4 <bcs_isr_fn_replace_init+0x16>)
  50733c:	7800      	ldrb	r0, [r0, #0]
  50733e:	b938      	cbnz	r0, 507350 <bcs_isrTxDoneInt_patch+0x26>
  507340:	482e      	ldr	r0, [pc, #184]	@ (5073fc <bcs_isr_fn_replace_init+0x2e>)
  507342:	492a      	ldr	r1, [pc, #168]	@ (5073ec <bcs_isr_fn_replace_init+0x1e>)
  507344:	6800      	ldr	r0, [r0, #0]
  507346:	6008      	str	r0, [r1, #0]
  507348:	482d      	ldr	r0, [pc, #180]	@ (507400 <bcs_isr_fn_replace_init+0x32>)
  50734a:	492a      	ldr	r1, [pc, #168]	@ (5073f4 <bcs_isr_fn_replace_init+0x26>)
  50734c:	6800      	ldr	r0, [r0, #0]
  50734e:	6008      	str	r0, [r1, #0]
  507350:	f7ba f40e 	bl	c1b70 <A826a9a00>
  507354:	4d28      	ldr	r5, [pc, #160]	@ (5073f8 <bcs_isr_fn_replace_init+0x2a>)
  507356:	b148      	cbz	r0, 50736c <bcs_isrTxDoneInt_patch+0x42>
  507358:	6828      	ldr	r0, [r5, #0]
  50735a:	b138      	cbz	r0, 50736c <bcs_isrTxDoneInt_patch+0x42>
  50735c:	7bc0      	ldrb	r0, [r0, #15]
  50735e:	2801      	cmp	r0, #1
  507360:	d002      	beq.n	507368 <bcs_isrTxDoneInt_patch+0x3e>
  507362:	f774 f4c9 	bl	7bcf8 <A92787600>
  507366:	b108      	cbz	r0, 50736c <bcs_isrTxDoneInt_patch+0x42>
  507368:	6868      	ldr	r0, [r5, #4]
  50736a:	b120      	cbz	r0, 507376 <bcs_isrTxDoneInt_patch+0x4c>
  50736c:	f895 0039 	ldrb.w	r0, [r5, #57]	@ 0x39
  507370:	2803      	cmp	r0, #3
  507372:	d013      	beq.n	50739c <bcs_isrTxDoneInt_patch+0x72>
  507374:	e015      	b.n	5073a2 <bcs_isrTxDoneInt_patch+0x78>
  507376:	6828      	ldr	r0, [r5, #0]
  507378:	6801      	ldr	r1, [r0, #0]
  50737a:	69c9      	ldr	r1, [r1, #28]
  50737c:	b101      	cbz	r1, 507380 <bcs_isrTxDoneInt_patch+0x56>
  50737e:	4788      	blx	r1
  507380:	6828      	ldr	r0, [r5, #0]
  507382:	f783 f60c 	bl	8af9e <A2b420800>
  507386:	6828      	ldr	r0, [r5, #0]
  507388:	f772 f787 	bl	7a29a <Ae15a3c00>
  50738c:	b158      	cbz	r0, 5073a6 <bcs_isrTxDoneInt_patch+0x7c>
  50738e:	6828      	ldr	r0, [r5, #0]
  507390:	f7ba f42d 	bl	c1bee <A4f698600>
  507394:	f7ba f43e 	bl	c1c14 <A93652400>
  507398:	b938      	cbnz	r0, 5073aa <bcs_isrTxDoneInt_patch+0x80>
  50739a:	e004      	b.n	5073a6 <bcs_isrTxDoneInt_patch+0x7c>
  50739c:	f774 f5e0 	bl	7bf60 <A66a03600>
  5073a0:	b168      	cbz	r0, 5073be <bcs_isrTxDoneInt_patch+0x94>
  5073a2:	f770 f433 	bl	77c0c <A1db1e000>
  5073a6:	f770 f31f 	bl	779e8 <A68d12c00>
  5073aa:	7830      	ldrb	r0, [r6, #0]
  5073ac:	b128      	cbz	r0, 5073ba <bcs_isrTxDoneInt_patch+0x90>
  5073ae:	f778 f1ad 	bl	7f70c <clock_SystemTimeMicroseconds32_nolock>
  5073b2:	1b01      	subs	r1, r0, r4
  5073b4:	2002      	movs	r0, #2
  5073b6:	f743 f77a 	bl	4b2ae <A75395c00>
  5073ba:	2001      	movs	r0, #1
  5073bc:	bd70      	pop	{r4, r5, r6, pc}
  5073be:	f770 f660 	bl	78082 <A95376700>
  5073c2:	f770 f423 	bl	77c0c <A1db1e000>
  5073c6:	2001      	movs	r0, #1
  5073c8:	f770 f4f2 	bl	77db0 <A50d2fc00>
  5073cc:	e7eb      	b.n	5073a6 <bcs_isrTxDoneInt_patch+0x7c>

005073ce <bcs_isr_fn_replace_init>:
  5073ce:	f2af 1147 	subw	r1, pc, #327	@ 0x147
  5073d2:	480c      	ldr	r0, [pc, #48]	@ (507404 <bcs_isr_fn_replace_init+0x36>)
  5073d4:	6001      	str	r1, [r0, #0]
  5073d6:	f2af 01ad 	subw	r1, pc, #173	@ 0xad
  5073da:	6081      	str	r1, [r0, #8]
  5073dc:	4770      	bx	lr
  5073de:	0000      	.short	0x0000
  5073e0:	00201e6d 	.word	0x00201e6d
  5073e4:	00207478 	.word	0x00207478
  5073e8:	0020f7b8 	.word	0x0020f7b8
  5073ec:	00410150 	.word	0x00410150
  5073f0:	0020f7c0 	.word	0x0020f7c0
  5073f4:	004104e0 	.word	0x004104e0
  5073f8:	00200e10 	.word	0x00200e10
  5073fc:	0020f7b4 	.word	0x0020f7b4
  507400:	0020f7bc 	.word	0x0020f7bc
  507404:	0020805c 	.word	0x0020805c

00507408 <_rfm_postSleep_patch>:
  507408:	b510      	push	{r4, lr}
  50740a:	4604      	mov	r4, r0
  50740c:	2804      	cmp	r0, #4
  50740e:	d311      	bcc.n	507434 <_rfm_postSleep_patch+0x2c>
  507410:	f76f f3a1 	bl	76b56 <bcs_pmuWaitForBtClock>
  507414:	f509 fe06 	bl	211024 <rfm_ProgramPllRamValues>
  507418:	2c05      	cmp	r4, #5
  50741a:	d001      	beq.n	507420 <_rfm_postSleep_patch+0x18>
  50741c:	f719 f415 	bl	20c4a <A857af000>
  507420:	f719 f3e7 	bl	20bf2 <A9c280200>
  507424:	f719 f465 	bl	20cf2 <A23a5c400>
  507428:	f71e f532 	bl	25e90 <A73f83400>
  50742c:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  507430:	f76f b187 	b.w	76742 <bcs_pmuReleaseBtClock>
  507434:	bd10      	pop	{r4, pc}
	...

00507438 <tca_patch_init>:
  507438:	4904      	ldr	r1, [pc, #16]	@ (50744c <tca_patch_init+0x14>)
  50743a:	4803      	ldr	r0, [pc, #12]	@ (507448 <tca_patch_init+0x10>)
  50743c:	6048      	str	r0, [r1, #4]
  50743e:	4905      	ldr	r1, [pc, #20]	@ (507454 <tca_patch_init+0x1c>)
  507440:	4803      	ldr	r0, [pc, #12]	@ (507450 <tca_patch_init+0x18>)
  507442:	6008      	str	r0, [r1, #0]
  507444:	4770      	bx	lr
  507446:	0000      	.short	0x0000
  507448:	00211131 	.word	0x00211131
  50744c:	00205de8 	.word	0x00205de8
  507450:	00211224 	.word	0x00211224
  507454:	00205694 	.word	0x00205694

00507458 <LMPMsgPatchFilter>:
  507458:	b510      	push	{r4, lr}
  50745a:	4604      	mov	r4, r0
  50745c:	480d      	ldr	r0, [pc, #52]	@ (507494 <LMPMsgPatchFilter+0x3c>)
  50745e:	6840      	ldr	r0, [r0, #4]
  507460:	7b02      	ldrb	r2, [r0, #12]
  507462:	2000      	movs	r0, #0
  507464:	0851      	lsrs	r1, r2, #1
  507466:	297f      	cmp	r1, #127	@ 0x7f
  507468:	d013      	beq.n	507492 <LMPMsgPatchFilter+0x3a>
  50746a:	2911      	cmp	r1, #17
  50746c:	d111      	bne.n	507492 <LMPMsgPatchFilter+0x3a>
  50746e:	f894 0057 	ldrb.w	r0, [r4, #87]	@ 0x57
  507472:	0741      	lsls	r1, r0, #29
  507474:	d405      	bmi.n	507482 <LMPMsgPatchFilter+0x2a>
  507476:	0700      	lsls	r0, r0, #28
  507478:	d403      	bmi.n	507482 <LMPMsgPatchFilter+0x2a>
  50747a:	4620      	mov	r0, r4
  50747c:	f7a8 f64c 	bl	b0118 <A800b4000>
  507480:	e006      	b.n	507490 <LMPMsgPatchFilter+0x38>
  507482:	f3c2 0200 	ubfx	r2, r2, #0, #1
  507486:	2324      	movs	r3, #36	@ 0x24
  507488:	2111      	movs	r1, #17
  50748a:	4620      	mov	r0, r4
  50748c:	f76b f4e7 	bl	72e5e <A74b62e00>
  507490:	2001      	movs	r0, #1
  507492:	bd10      	pop	{r4, pc}
  507494:	0020c8e4 	.word	0x0020c8e4

00507498 <app_gatt_callback>:
  507498:	e92d 43f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
  50749c:	460c      	mov	r4, r1
  50749e:	4601      	mov	r1, r0
  5074a0:	b128      	cbz	r0, 5074ae <app_gatt_callback+0x16>
  5074a2:	2804      	cmp	r0, #4
  5074a4:	d027      	beq.n	5074f6 <app_gatt_callback+0x5e>
  5074a6:	2000      	movs	r0, #0
  5074a8:	b003      	add	sp, #12
  5074aa:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
  5074ae:	68a5      	ldr	r5, [r4, #8]
  5074b0:	f8d4 8000 	ldr.w	r8, [r4]
  5074b4:	f8b4 9006 	ldrh.w	r9, [r4, #6]
  5074b8:	4f5e      	ldr	r7, [pc, #376]	@ (507634 <app_gatt_callback+0x19c>)
  5074ba:	4e5f      	ldr	r6, [pc, #380]	@ (507638 <app_gatt_callback+0x1a0>)
  5074bc:	b155      	cbz	r5, 5074d4 <app_gatt_callback+0x3c>
  5074be:	4643      	mov	r3, r8
  5074c0:	4a5e      	ldr	r2, [pc, #376]	@ (50763c <app_gatt_callback+0x1a4>)
  5074c2:	f8cd 9000 	str.w	r9, [sp]
  5074c6:	47b8      	blx	r7
  5074c8:	88e3      	ldrh	r3, [r4, #6]
  5074ca:	8033      	strh	r3, [r6, #0]
  5074cc:	4b5c      	ldr	r3, [pc, #368]	@ (507640 <app_gatt_callback+0x1a8>)
  5074ce:	4620      	mov	r0, r4
  5074d0:	4798      	blx	r3
  5074d2:	e7e8      	b.n	5074a6 <app_gatt_callback+0xe>
  5074d4:	89a0      	ldrh	r0, [r4, #12]
  5074d6:	4b5b      	ldr	r3, [pc, #364]	@ (507644 <app_gatt_callback+0x1ac>)
  5074d8:	4798      	blx	r3
  5074da:	4643      	mov	r3, r8
  5074dc:	e9cd 9000 	strd	r9, r0, [sp]
  5074e0:	4629      	mov	r1, r5
  5074e2:	4a59      	ldr	r2, [pc, #356]	@ (507648 <app_gatt_callback+0x1b0>)
  5074e4:	4628      	mov	r0, r5
  5074e6:	47b8      	blx	r7
  5074e8:	4b58      	ldr	r3, [pc, #352]	@ (50764c <app_gatt_callback+0x1b4>)
  5074ea:	8035      	strh	r5, [r6, #0]
  5074ec:	462a      	mov	r2, r5
  5074ee:	4629      	mov	r1, r5
  5074f0:	2003      	movs	r0, #3
  5074f2:	4798      	blx	r3
  5074f4:	e7ea      	b.n	5074cc <app_gatt_callback+0x34>
  5074f6:	78a0      	ldrb	r0, [r4, #2]
  5074f8:	2803      	cmp	r0, #3
  5074fa:	d811      	bhi.n	507520 <app_gatt_callback+0x88>
  5074fc:	2801      	cmp	r0, #1
  5074fe:	d84d      	bhi.n	50759c <app_gatt_callback+0x104>
  507500:	d1d1      	bne.n	5074a6 <app_gatt_callback+0xe>
  507502:	88a5      	ldrh	r5, [r4, #4]
  507504:	f105 437f 	add.w	r3, r5, #4278190080	@ 0xff000000
  507508:	f103 13ff 	add.w	r3, r3, #16711935	@ 0xff00ff
  50750c:	2b06      	cmp	r3, #6
  50750e:	d816      	bhi.n	50753e <app_gatt_callback+0xa6>
  507510:	4621      	mov	r1, r4
  507512:	4b4f      	ldr	r3, [pc, #316]	@ (507650 <app_gatt_callback+0x1b8>)
  507514:	f831 0b04 	ldrh.w	r0, [r1], #4
  507518:	b003      	add	sp, #12
  50751a:	e8bd 43f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, lr}
  50751e:	4718      	bx	r3
  507520:	2806      	cmp	r0, #6
  507522:	d1c0      	bne.n	5074a6 <app_gatt_callback+0xe>
  507524:	88a1      	ldrh	r1, [r4, #4]
  507526:	f101 437f 	add.w	r3, r1, #4278190080	@ 0xff000000
  50752a:	f103 13ff 	add.w	r3, r3, #16711935	@ 0xff00ff
  50752e:	2b06      	cmp	r3, #6
  507530:	d8b9      	bhi.n	5074a6 <app_gatt_callback+0xe>
  507532:	8820      	ldrh	r0, [r4, #0]
  507534:	4b47      	ldr	r3, [pc, #284]	@ (507654 <app_gatt_callback+0x1bc>)
  507536:	b003      	add	sp, #12
  507538:	e8bd 43f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, lr}
  50753c:	4718      	bx	r3
  50753e:	4b46      	ldr	r3, [pc, #280]	@ (507658 <app_gatt_callback+0x1c0>)
  507540:	4a46      	ldr	r2, [pc, #280]	@ (50765c <app_gatt_callback+0x1c4>)
  507542:	881f      	ldrh	r7, [r3, #0]
  507544:	f04f 0c0c 	mov.w	ip, #12
  507548:	2300      	movs	r3, #0
  50754a:	42bb      	cmp	r3, r7
  50754c:	daac      	bge.n	5074a8 <app_gatt_callback+0x10>
  50754e:	fb0c f603 	mul.w	r6, ip, r3
  507552:	18b1      	adds	r1, r6, r2
  507554:	5b96      	ldrh	r6, [r2, r6]
  507556:	42ae      	cmp	r6, r5
  507558:	d11e      	bne.n	507598 <app_gatt_callback+0x100>
  50755a:	88e3      	ldrh	r3, [r4, #6]
  50755c:	888a      	ldrh	r2, [r1, #4]
  50755e:	4293      	cmp	r3, r2
  507560:	d264      	bcs.n	50762c <app_gatt_callback+0x194>
  507562:	e9d4 4003 	ldrd	r4, r0, [r4, #12]
  507566:	8826      	ldrh	r6, [r4, #0]
  507568:	6889      	ldr	r1, [r1, #8]
  50756a:	1ad2      	subs	r2, r2, r3
  50756c:	42b2      	cmp	r2, r6
  50756e:	bfa8      	it	ge
  507570:	4632      	movge	r2, r6
  507572:	4419      	add	r1, r3
  507574:	8022      	strh	r2, [r4, #0]
  507576:	4b3a      	ldr	r3, [pc, #232]	@ (507660 <app_gatt_callback+0x1c8>)
  507578:	4798      	blx	r3
  50757a:	2d09      	cmp	r5, #9
  50757c:	d193      	bne.n	5074a6 <app_gatt_callback+0xe>
  50757e:	4b39      	ldr	r3, [pc, #228]	@ (507664 <app_gatt_callback+0x1cc>)
  507580:	4939      	ldr	r1, [pc, #228]	@ (507668 <app_gatt_callback+0x1d0>)
  507582:	781a      	ldrb	r2, [r3, #0]
  507584:	4b39      	ldr	r3, [pc, #228]	@ (50766c <app_gatt_callback+0x1d4>)
  507586:	2a00      	cmp	r2, #0
  507588:	bf08      	it	eq
  50758a:	460b      	moveq	r3, r1
  50758c:	4a38      	ldr	r2, [pc, #224]	@ (507670 <app_gatt_callback+0x1d8>)
  50758e:	4c29      	ldr	r4, [pc, #164]	@ (507634 <app_gatt_callback+0x19c>)
  507590:	2100      	movs	r1, #0
  507592:	4608      	mov	r0, r1
  507594:	47a0      	blx	r4
  507596:	e786      	b.n	5074a6 <app_gatt_callback+0xe>
  507598:	3301      	adds	r3, #1
  50759a:	e7d6      	b.n	50754a <app_gatt_callback+0xb2>
  50759c:	88a5      	ldrh	r5, [r4, #4]
  50759e:	f105 437f 	add.w	r3, r5, #4278190080	@ 0xff000000
  5075a2:	f103 13ff 	add.w	r3, r3, #16711935	@ 0xff00ff
  5075a6:	2b06      	cmp	r3, #6
  5075a8:	d807      	bhi.n	5075ba <app_gatt_callback+0x122>
  5075aa:	4b32      	ldr	r3, [pc, #200]	@ (507674 <app_gatt_callback+0x1dc>)
  5075ac:	2000      	movs	r0, #0
  5075ae:	4798      	blx	r3
  5075b0:	4621      	mov	r1, r4
  5075b2:	4b31      	ldr	r3, [pc, #196]	@ (507678 <app_gatt_callback+0x1e0>)
  5075b4:	f831 0b04 	ldrh.w	r0, [r1], #4
  5075b8:	e7ae      	b.n	507518 <app_gatt_callback+0x80>
  5075ba:	4b27      	ldr	r3, [pc, #156]	@ (507658 <app_gatt_callback+0x1c0>)
  5075bc:	4a27      	ldr	r2, [pc, #156]	@ (50765c <app_gatt_callback+0x1c4>)
  5075be:	881e      	ldrh	r6, [r3, #0]
  5075c0:	270c      	movs	r7, #12
  5075c2:	2300      	movs	r3, #0
  5075c4:	42b3      	cmp	r3, r6
  5075c6:	db01      	blt.n	5075cc <app_gatt_callback+0x134>
  5075c8:	2001      	movs	r0, #1
  5075ca:	e76d      	b.n	5074a8 <app_gatt_callback+0x10>
  5075cc:	fb07 f103 	mul.w	r1, r7, r3
  5075d0:	1888      	adds	r0, r1, r2
  5075d2:	5a51      	ldrh	r1, [r2, r1]
  5075d4:	42a9      	cmp	r1, r5
  5075d6:	d127      	bne.n	507628 <app_gatt_callback+0x190>
  5075d8:	89e2      	ldrh	r2, [r4, #14]
  5075da:	8843      	ldrh	r3, [r0, #2]
  5075dc:	4293      	cmp	r3, r2
  5075de:	d327      	bcc.n	507630 <app_gatt_callback+0x198>
  5075e0:	6924      	ldr	r4, [r4, #16]
  5075e2:	4b1f      	ldr	r3, [pc, #124]	@ (507660 <app_gatt_callback+0x1c8>)
  5075e4:	8082      	strh	r2, [r0, #4]
  5075e6:	4621      	mov	r1, r4
  5075e8:	6880      	ldr	r0, [r0, #8]
  5075ea:	4798      	blx	r3
  5075ec:	2d09      	cmp	r5, #9
  5075ee:	d00b      	beq.n	507608 <app_gatt_callback+0x170>
  5075f0:	2d0c      	cmp	r5, #12
  5075f2:	f47f af58 	bne.w	5074a6 <app_gatt_callback+0xe>
  5075f6:	7862      	ldrb	r2, [r4, #1]
  5075f8:	7823      	ldrb	r3, [r4, #0]
  5075fa:	9200      	str	r2, [sp, #0]
  5075fc:	2100      	movs	r1, #0
  5075fe:	4a1f      	ldr	r2, [pc, #124]	@ (50767c <app_gatt_callback+0x1e4>)
  507600:	4c0c      	ldr	r4, [pc, #48]	@ (507634 <app_gatt_callback+0x19c>)
  507602:	4608      	mov	r0, r1
  507604:	47a0      	blx	r4
  507606:	e74e      	b.n	5074a6 <app_gatt_callback+0xe>
  507608:	4c16      	ldr	r4, [pc, #88]	@ (507664 <app_gatt_callback+0x1cc>)
  50760a:	4b1d      	ldr	r3, [pc, #116]	@ (507680 <app_gatt_callback+0x1e8>)
  50760c:	7821      	ldrb	r1, [r4, #0]
  50760e:	fab1 f181 	clz	r1, r1
  507612:	0949      	lsrs	r1, r1, #5
  507614:	201c      	movs	r0, #28
  507616:	4798      	blx	r3
  507618:	7822      	ldrb	r2, [r4, #0]
  50761a:	4b14      	ldr	r3, [pc, #80]	@ (50766c <app_gatt_callback+0x1d4>)
  50761c:	4912      	ldr	r1, [pc, #72]	@ (507668 <app_gatt_callback+0x1d0>)
  50761e:	2a00      	cmp	r2, #0
  507620:	bf08      	it	eq
  507622:	460b      	moveq	r3, r1
  507624:	4a17      	ldr	r2, [pc, #92]	@ (507684 <app_gatt_callback+0x1ec>)
  507626:	e7b2      	b.n	50758e <app_gatt_callback+0xf6>
  507628:	3301      	adds	r3, #1
  50762a:	e7cb      	b.n	5075c4 <app_gatt_callback+0x12c>
  50762c:	2007      	movs	r0, #7
  50762e:	e73b      	b.n	5074a8 <app_gatt_callback+0x10>
  507630:	200d      	movs	r0, #13
  507632:	e739      	b.n	5074a8 <app_gatt_callback+0x10>
  507634:	000d3259 	.word	0x000d3259
  507638:	0021125a 	.word	0x0021125a
  50763c:	0050affd 	.word	0x0050affd
  507640:	0050993d 	.word	0x0050993d
  507644:	00507941 	.word	0x00507941
  507648:	0050b029 	.word	0x0050b029
  50764c:	0008a13d 	.word	0x0008a13d
  507650:	005093cd 	.word	0x005093cd
  507654:	0050941d 	.word	0x0050941d
  507658:	0050a780 	.word	0x0050a780
  50765c:	00210060 	.word	0x00210060
  507660:	00006d31 	.word	0x00006d31
  507664:	00211257 	.word	0x00211257
  507668:	0050b687 	.word	0x0050b687
  50766c:	0050b2f9 	.word	0x0050b2f9
  507670:	0050b069 	.word	0x0050b069
  507674:	000d2dc5 	.word	0x000d2dc5
  507678:	005098b1 	.word	0x005098b1
  50767c:	0050b087 	.word	0x0050b087
  507680:	000833a3 	.word	0x000833a3
  507684:	0050b075 	.word	0x0050b075

00507688 <button_cback>:
  507688:	b570      	push	{r4, r5, r6, lr}
  50768a:	4c0e      	ldr	r4, [pc, #56]	@ (5076c4 <button_cback+0x3c>)
  50768c:	4d0e      	ldr	r5, [pc, #56]	@ (5076c8 <button_cback+0x40>)
  50768e:	7823      	ldrb	r3, [r4, #0]
  507690:	3b01      	subs	r3, #1
  507692:	b2db      	uxtb	r3, r3
  507694:	7023      	strb	r3, [r4, #0]
  507696:	882a      	ldrh	r2, [r5, #0]
  507698:	b17a      	cbz	r2, 5076ba <button_cback+0x32>
  50769a:	4a0c      	ldr	r2, [pc, #48]	@ (5076cc <button_cback+0x44>)
  50769c:	7812      	ldrb	r2, [r2, #0]
  50769e:	07d2      	lsls	r2, r2, #31
  5076a0:	d50b      	bpl.n	5076ba <button_cback+0x32>
  5076a2:	2100      	movs	r1, #0
  5076a4:	4a0a      	ldr	r2, [pc, #40]	@ (5076d0 <button_cback+0x48>)
  5076a6:	4e0b      	ldr	r6, [pc, #44]	@ (5076d4 <button_cback+0x4c>)
  5076a8:	4608      	mov	r0, r1
  5076aa:	47b0      	blx	r6
  5076ac:	4a0a      	ldr	r2, [pc, #40]	@ (5076d8 <button_cback+0x50>)
  5076ae:	8828      	ldrh	r0, [r5, #0]
  5076b0:	8812      	ldrh	r2, [r2, #0]
  5076b2:	4623      	mov	r3, r4
  5076b4:	210b      	movs	r1, #11
  5076b6:	4c09      	ldr	r4, [pc, #36]	@ (5076dc <button_cback+0x54>)
  5076b8:	47a0      	blx	r4
  5076ba:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  5076be:	4b08      	ldr	r3, [pc, #32]	@ (5076e0 <button_cback+0x58>)
  5076c0:	2000      	movs	r0, #0
  5076c2:	4718      	bx	r3
  5076c4:	00211256 	.word	0x00211256
  5076c8:	0021125a 	.word	0x0021125a
  5076cc:	00211254 	.word	0x00211254
  5076d0:	0050b0a9 	.word	0x0050b0a9
  5076d4:	000d3259 	.word	0x000d3259
  5076d8:	0050a778 	.word	0x0050a778
  5076dc:	000d2993 	.word	0x000d2993
  5076e0:	00083375 	.word	0x00083375

005076e4 <application_start>:
  5076e4:	b510      	push	{r4, lr}
  5076e6:	4b07      	ldr	r3, [pc, #28]	@ (507704 <application_start+0x20>)
  5076e8:	2004      	movs	r0, #4
  5076ea:	4798      	blx	r3
  5076ec:	2100      	movs	r1, #0
  5076ee:	4a06      	ldr	r2, [pc, #24]	@ (507708 <application_start+0x24>)
  5076f0:	4b06      	ldr	r3, [pc, #24]	@ (50770c <application_start+0x28>)
  5076f2:	4608      	mov	r0, r1
  5076f4:	4798      	blx	r3
  5076f6:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  5076fa:	4a05      	ldr	r2, [pc, #20]	@ (507710 <application_start+0x2c>)
  5076fc:	4905      	ldr	r1, [pc, #20]	@ (507714 <application_start+0x30>)
  5076fe:	4806      	ldr	r0, [pc, #24]	@ (507718 <application_start+0x34>)
  507700:	4b06      	ldr	r3, [pc, #24]	@ (50771c <application_start+0x38>)
  507702:	4718      	bx	r3
  507704:	000d2dc5 	.word	0x000d2dc5
  507708:	0050b0d4 	.word	0x0050b0d4
  50770c:	000d3259 	.word	0x000d3259
  507710:	0050a8e0 	.word	0x0050a8e0
  507714:	0050a8f0 	.word	0x0050a8f0
  507718:	00507761 	.word	0x00507761
  50771c:	005061e5 	.word	0x005061e5

00507720 <app_set_advertisement_data>:
  507720:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
  507722:	2306      	movs	r3, #6
  507724:	f88d 3007 	strb.w	r3, [sp, #7]
  507728:	f10d 0307 	add.w	r3, sp, #7
  50772c:	9302      	str	r3, [sp, #8]
  50772e:	f04f 1301 	mov.w	r3, #65537	@ 0x10001
  507732:	9303      	str	r3, [sp, #12]
  507734:	f44f 2310 	mov.w	r3, #589824	@ 0x90000
  507738:	9305      	str	r3, [sp, #20]
  50773a:	4b06      	ldr	r3, [pc, #24]	@ (507754 <app_set_advertisement_data+0x34>)
  50773c:	881b      	ldrh	r3, [r3, #0]
  50773e:	f8ad 3014 	strh.w	r3, [sp, #20]
  507742:	4b05      	ldr	r3, [pc, #20]	@ (507758 <app_set_advertisement_data+0x38>)
  507744:	9304      	str	r3, [sp, #16]
  507746:	a902      	add	r1, sp, #8
  507748:	4b04      	ldr	r3, [pc, #16]	@ (50775c <app_set_advertisement_data+0x3c>)
  50774a:	2002      	movs	r0, #2
  50774c:	4798      	blx	r3
  50774e:	b007      	add	sp, #28
  507750:	f85d fb04 	ldr.w	pc, [sp], #4
  507754:	0050a77e 	.word	0x0050a77e
  507758:	002100c0 	.word	0x002100c0
  50775c:	0008a19d 	.word	0x0008a19d

00507760 <app_bt_management_callback>:
  507760:	e92d 41ff 	stmdb	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
  507764:	4b4d      	ldr	r3, [pc, #308]	@ (50789c <app_bt_management_callback+0x13c>)
  507766:	4e4e      	ldr	r6, [pc, #312]	@ (5078a0 <app_bt_management_callback+0x140>)
  507768:	4604      	mov	r4, r0
  50776a:	460d      	mov	r5, r1
  50776c:	4798      	blx	r3
  50776e:	2100      	movs	r1, #0
  507770:	9000      	str	r0, [sp, #0]
  507772:	4a4c      	ldr	r2, [pc, #304]	@ (5078a4 <app_bt_management_callback+0x144>)
  507774:	4623      	mov	r3, r4
  507776:	4608      	mov	r0, r1
  507778:	47b0      	blx	r6
  50777a:	b174      	cbz	r4, 50779a <app_bt_management_callback+0x3a>
  50777c:	3c0a      	subs	r4, #10
  50777e:	b2e3      	uxtb	r3, r4
  507780:	2b0d      	cmp	r3, #13
  507782:	d844      	bhi.n	50780e <app_bt_management_callback+0xae>
  507784:	2c0d      	cmp	r4, #13
  507786:	d842      	bhi.n	50780e <app_bt_management_callback+0xae>
  507788:	e8df f004 	tbb	[pc, r4]
  50778c:	4a414145 	.word	0x4a414145
  507790:	41414141 	.word	0x41414141
  507794:	84418441 	.word	0x84418441
  507798:	4f41      	.short	0x4f41
  50779a:	882c      	ldrh	r4, [r5, #0]
  50779c:	2c00      	cmp	r4, #0
  50779e:	d136      	bne.n	50780e <app_bt_management_callback+0xae>
  5077a0:	4b41      	ldr	r3, [pc, #260]	@ (5078a8 <app_bt_management_callback+0x148>)
  5077a2:	4d42      	ldr	r5, [pc, #264]	@ (5078ac <app_bt_management_callback+0x14c>)
  5077a4:	a802      	add	r0, sp, #8
  5077a6:	4798      	blx	r3
  5077a8:	4a41      	ldr	r2, [pc, #260]	@ (5078b0 <app_bt_management_callback+0x150>)
  5077aa:	4621      	mov	r1, r4
  5077ac:	ab02      	add	r3, sp, #8
  5077ae:	4620      	mov	r0, r4
  5077b0:	47b0      	blx	r6
  5077b2:	4b40      	ldr	r3, [pc, #256]	@ (5078b4 <app_bt_management_callback+0x154>)
  5077b4:	4840      	ldr	r0, [pc, #256]	@ (5078b8 <app_bt_management_callback+0x158>)
  5077b6:	4798      	blx	r3
  5077b8:	4b40      	ldr	r3, [pc, #256]	@ (5078bc <app_bt_management_callback+0x15c>)
  5077ba:	4841      	ldr	r0, [pc, #260]	@ (5078c0 <app_bt_management_callback+0x160>)
  5077bc:	8819      	ldrh	r1, [r3, #0]
  5077be:	4b41      	ldr	r3, [pc, #260]	@ (5078c4 <app_bt_management_callback+0x164>)
  5077c0:	4798      	blx	r3
  5077c2:	4622      	mov	r2, r4
  5077c4:	4b40      	ldr	r3, [pc, #256]	@ (5078c8 <app_bt_management_callback+0x168>)
  5077c6:	4621      	mov	r1, r4
  5077c8:	4620      	mov	r0, r4
  5077ca:	4798      	blx	r3
  5077cc:	4b3f      	ldr	r3, [pc, #252]	@ (5078cc <app_bt_management_callback+0x16c>)
  5077ce:	4621      	mov	r1, r4
  5077d0:	2001      	movs	r0, #1
  5077d2:	4798      	blx	r3
  5077d4:	f64f 620b 	movw	r2, #65035	@ 0xfe0b
  5077d8:	2101      	movs	r1, #1
  5077da:	f64f 4318 	movw	r3, #64536	@ 0xfc18
  5077de:	9400      	str	r4, [sp, #0]
  5077e0:	4620      	mov	r0, r4
  5077e2:	47a8      	blx	r5
  5077e4:	4b3a      	ldr	r3, [pc, #232]	@ (5078d0 <app_bt_management_callback+0x170>)
  5077e6:	4620      	mov	r0, r4
  5077e8:	4798      	blx	r3
  5077ea:	4b3a      	ldr	r3, [pc, #232]	@ (5078d4 <app_bt_management_callback+0x174>)
  5077ec:	2201      	movs	r2, #1
  5077ee:	f240 410b 	movw	r1, #1035	@ 0x40b
  5077f2:	4620      	mov	r0, r4
  5077f4:	4798      	blx	r3
  5077f6:	4938      	ldr	r1, [pc, #224]	@ (5078d8 <app_bt_management_callback+0x178>)
  5077f8:	4b38      	ldr	r3, [pc, #224]	@ (5078dc <app_bt_management_callback+0x17c>)
  5077fa:	4622      	mov	r2, r4
  5077fc:	4620      	mov	r0, r4
  5077fe:	4798      	blx	r3
  507800:	4b37      	ldr	r3, [pc, #220]	@ (5078e0 <app_bt_management_callback+0x180>)
  507802:	4798      	blx	r3
  507804:	4b37      	ldr	r3, [pc, #220]	@ (5078e4 <app_bt_management_callback+0x184>)
  507806:	4622      	mov	r2, r4
  507808:	4621      	mov	r1, r4
  50780a:	2003      	movs	r0, #3
  50780c:	4798      	blx	r3
  50780e:	2000      	movs	r0, #0
  507810:	b004      	add	sp, #16
  507812:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  507816:	2303      	movs	r3, #3
  507818:	80eb      	strh	r3, [r5, #6]
  50781a:	4b33      	ldr	r3, [pc, #204]	@ (5078e8 <app_bt_management_callback+0x188>)
  50781c:	60ab      	str	r3, [r5, #8]
  50781e:	e7f6      	b.n	50780e <app_bt_management_callback+0xae>
  507820:	4b32      	ldr	r3, [pc, #200]	@ (5078ec <app_bt_management_callback+0x18c>)
  507822:	2100      	movs	r1, #0
  507824:	4628      	mov	r0, r5
  507826:	4798      	blx	r3
  507828:	e7f1      	b.n	50780e <app_bt_management_callback+0xae>
  50782a:	7828      	ldrb	r0, [r5, #0]
  50782c:	4b30      	ldr	r3, [pc, #192]	@ (5078f0 <app_bt_management_callback+0x190>)
  50782e:	4798      	blx	r3
  507830:	2100      	movs	r1, #0
  507832:	4603      	mov	r3, r0
  507834:	4a2f      	ldr	r2, [pc, #188]	@ (5078f4 <app_bt_management_callback+0x194>)
  507836:	4608      	mov	r0, r1
  507838:	47b0      	blx	r6
  50783a:	782c      	ldrb	r4, [r5, #0]
  50783c:	4d2e      	ldr	r5, [pc, #184]	@ (5078f8 <app_bt_management_callback+0x198>)
  50783e:	b9e4      	cbnz	r4, 50787a <app_bt_management_callback+0x11a>
  507840:	4b2e      	ldr	r3, [pc, #184]	@ (5078fc <app_bt_management_callback+0x19c>)
  507842:	4f24      	ldr	r7, [pc, #144]	@ (5078d4 <app_bt_management_callback+0x174>)
  507844:	881e      	ldrh	r6, [r3, #0]
  507846:	f8df 80b8 	ldr.w	r8, [pc, #184]	@ 507900 <app_bt_management_callback+0x1a0>
  50784a:	4b21      	ldr	r3, [pc, #132]	@ (5078d0 <app_bt_management_callback+0x170>)
  50784c:	b966      	cbnz	r6, 507868 <app_bt_management_callback+0x108>
  50784e:	4630      	mov	r0, r6
  507850:	4798      	blx	r3
  507852:	2001      	movs	r0, #1
  507854:	47c0      	blx	r8
  507856:	4631      	mov	r1, r6
  507858:	201d      	movs	r0, #29
  50785a:	47a8      	blx	r5
  50785c:	2201      	movs	r2, #1
  50785e:	f44f 4180 	mov.w	r1, #16384	@ 0x4000
  507862:	201d      	movs	r0, #29
  507864:	47b8      	blx	r7
  507866:	e7d2      	b.n	50780e <app_bt_management_callback+0xae>
  507868:	4620      	mov	r0, r4
  50786a:	4798      	blx	r3
  50786c:	2001      	movs	r0, #1
  50786e:	47c0      	blx	r8
  507870:	4621      	mov	r1, r4
  507872:	201d      	movs	r0, #29
  507874:	47a8      	blx	r5
  507876:	4622      	mov	r2, r4
  507878:	e7f1      	b.n	50785e <app_bt_management_callback+0xfe>
  50787a:	2157      	movs	r1, #87	@ 0x57
  50787c:	201d      	movs	r0, #29
  50787e:	47a8      	blx	r5
  507880:	2201      	movs	r2, #1
  507882:	4b20      	ldr	r3, [pc, #128]	@ (507904 <app_bt_management_callback+0x1a4>)
  507884:	4611      	mov	r1, r2
  507886:	f44f 707a 	mov.w	r0, #1000	@ 0x3e8
  50788a:	4798      	blx	r3
  50788c:	4b1e      	ldr	r3, [pc, #120]	@ (507908 <app_bt_management_callback+0x1a8>)
  50788e:	2000      	movs	r0, #0
  507890:	4798      	blx	r3
  507892:	e7bc      	b.n	50780e <app_bt_management_callback+0xae>
  507894:	f641 70ad 	movw	r0, #8109	@ 0x1fad
  507898:	e7ba      	b.n	507810 <app_bt_management_callback+0xb0>
  50789a:	bf00      	nop
  50789c:	0050790d 	.word	0x0050790d
  5078a0:	000d3259 	.word	0x000d3259
  5078a4:	0050b0eb 	.word	0x0050b0eb
  5078a8:	00082bad 	.word	0x00082bad
  5078ac:	00506995 	.word	0x00506995
  5078b0:	0050b111 	.word	0x0050b111
  5078b4:	005058db 	.word	0x005058db
  5078b8:	00507499 	.word	0x00507499
  5078bc:	0050a782 	.word	0x0050a782
  5078c0:	0050a784 	.word	0x0050a784
  5078c4:	000d29c3 	.word	0x000d29c3
  5078c8:	00509965 	.word	0x00509965
  5078cc:	00082ecb 	.word	0x00082ecb
  5078d0:	005069b5 	.word	0x005069b5
  5078d4:	00083271 	.word	0x00083271
  5078d8:	00507689 	.word	0x00507689
  5078dc:	00083321 	.word	0x00083321
  5078e0:	00507721 	.word	0x00507721
  5078e4:	0008a13d 	.word	0x0008a13d
  5078e8:	0303100d 	.word	0x0303100d
  5078ec:	0008a231 	.word	0x0008a231
  5078f0:	00507925 	.word	0x00507925
  5078f4:	0050b138 	.word	0x0050b138
  5078f8:	00083471 	.word	0x00083471
  5078fc:	0021125a 	.word	0x0021125a
  507900:	000d37f9 	.word	0x000d37f9
  507904:	000d37f5 	.word	0x000d37f5
  507908:	005069bf 	.word	0x005069bf

0050790c <get_bt_event_name>:
  50790c:	2820      	cmp	r0, #32
  50790e:	bf9a      	itte	ls
  507910:	4b02      	ldrls	r3, [pc, #8]	@ (50791c <get_bt_event_name+0x10>)
  507912:	f853 0020 	ldrls.w	r0, [r3, r0, lsl #2]
  507916:	4802      	ldrhi	r0, [pc, #8]	@ (507920 <get_bt_event_name+0x14>)
  507918:	4770      	bx	lr
  50791a:	bf00      	nop
  50791c:	0050a968 	.word	0x0050a968
  507920:	0050b159 	.word	0x0050b159

00507924 <get_bt_advert_mode_name>:
  507924:	2808      	cmp	r0, #8
  507926:	bf9d      	ittte	ls
  507928:	4b03      	ldrls	r3, [pc, #12]	@ (507938 <get_bt_advert_mode_name+0x14>)
  50792a:	eb03 0380 	addls.w	r3, r3, r0, lsl #2
  50792e:	f8d3 0084 	ldrls.w	r0, [r3, #132]	@ 0x84
  507932:	4802      	ldrhi	r0, [pc, #8]	@ (50793c <get_bt_advert_mode_name+0x18>)
  507934:	4770      	bx	lr
  507936:	bf00      	nop
  507938:	0050a968 	.word	0x0050a968
  50793c:	0050b16a 	.word	0x0050b16a

00507940 <get_bt_gatt_disconn_reason_name>:
  507940:	2816      	cmp	r0, #22
  507942:	4602      	mov	r2, r0
  507944:	d01b      	beq.n	50797e <get_bt_gatt_disconn_reason_name+0x3e>
  507946:	d80f      	bhi.n	507968 <get_bt_gatt_disconn_reason_name+0x28>
  507948:	2808      	cmp	r0, #8
  50794a:	d01a      	beq.n	507982 <get_bt_gatt_disconn_reason_name+0x42>
  50794c:	d806      	bhi.n	50795c <get_bt_gatt_disconn_reason_name+0x1c>
  50794e:	b1d0      	cbz	r0, 507986 <get_bt_gatt_disconn_reason_name+0x46>
  507950:	4b10      	ldr	r3, [pc, #64]	@ (507994 <get_bt_gatt_disconn_reason_name+0x54>)
  507952:	4811      	ldr	r0, [pc, #68]	@ (507998 <get_bt_gatt_disconn_reason_name+0x58>)
  507954:	2a01      	cmp	r2, #1
  507956:	bf18      	it	ne
  507958:	4618      	movne	r0, r3
  50795a:	4770      	bx	lr
  50795c:	4b0d      	ldr	r3, [pc, #52]	@ (507994 <get_bt_gatt_disconn_reason_name+0x54>)
  50795e:	480f      	ldr	r0, [pc, #60]	@ (50799c <get_bt_gatt_disconn_reason_name+0x5c>)
  507960:	2a13      	cmp	r2, #19
  507962:	bf18      	it	ne
  507964:	4618      	movne	r0, r3
  507966:	4770      	bx	lr
  507968:	283e      	cmp	r0, #62	@ 0x3e
  50796a:	d00e      	beq.n	50798a <get_bt_gatt_disconn_reason_name+0x4a>
  50796c:	f5b0 7f80 	cmp.w	r0, #256	@ 0x100
  507970:	d00d      	beq.n	50798e <get_bt_gatt_disconn_reason_name+0x4e>
  507972:	4b08      	ldr	r3, [pc, #32]	@ (507994 <get_bt_gatt_disconn_reason_name+0x54>)
  507974:	480a      	ldr	r0, [pc, #40]	@ (5079a0 <get_bt_gatt_disconn_reason_name+0x60>)
  507976:	2a22      	cmp	r2, #34	@ 0x22
  507978:	bf18      	it	ne
  50797a:	4618      	movne	r0, r3
  50797c:	4770      	bx	lr
  50797e:	4809      	ldr	r0, [pc, #36]	@ (5079a4 <get_bt_gatt_disconn_reason_name+0x64>)
  507980:	4770      	bx	lr
  507982:	4809      	ldr	r0, [pc, #36]	@ (5079a8 <get_bt_gatt_disconn_reason_name+0x68>)
  507984:	4770      	bx	lr
  507986:	4809      	ldr	r0, [pc, #36]	@ (5079ac <get_bt_gatt_disconn_reason_name+0x6c>)
  507988:	4770      	bx	lr
  50798a:	4809      	ldr	r0, [pc, #36]	@ (5079b0 <get_bt_gatt_disconn_reason_name+0x70>)
  50798c:	4770      	bx	lr
  50798e:	4809      	ldr	r0, [pc, #36]	@ (5079b4 <get_bt_gatt_disconn_reason_name+0x74>)
  507990:	4770      	bx	lr
  507992:	bf00      	nop
  507994:	0050b235 	.word	0x0050b235
  507998:	0050b190 	.word	0x0050b190
  50799c:	0050b1b8 	.word	0x0050b1b8
  5079a0:	0050b20e 	.word	0x0050b20e
  5079a4:	0050b1d6 	.word	0x0050b1d6
  5079a8:	0050b1a6 	.word	0x0050b1a6
  5079ac:	0050b17e 	.word	0x0050b17e
  5079b0:	0050b1f5 	.word	0x0050b1f5
  5079b4:	0050b224 	.word	0x0050b224

005079b8 <install_libs>:
  5079b8:	b570      	push	{r4, r5, r6, lr}
  5079ba:	4bbc      	ldr	r3, [pc, #752]	@ (507cac <install_libs+0x2f4>)
  5079bc:	4cbc      	ldr	r4, [pc, #752]	@ (507cb0 <install_libs+0x2f8>)
  5079be:	4dbd      	ldr	r5, [pc, #756]	@ (507cb4 <install_libs+0x2fc>)
  5079c0:	4798      	blx	r3
  5079c2:	4bbd      	ldr	r3, [pc, #756]	@ (507cb8 <install_libs+0x300>)
  5079c4:	e9d3 0100 	ldrd	r0, r1, [r3]
  5079c8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5079cc:	47a0      	blx	r4
  5079ce:	4bbb      	ldr	r3, [pc, #748]	@ (507cbc <install_libs+0x304>)
  5079d0:	4798      	blx	r3
  5079d2:	4bbb      	ldr	r3, [pc, #748]	@ (507cc0 <install_libs+0x308>)
  5079d4:	e9d3 0100 	ldrd	r0, r1, [r3]
  5079d8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5079dc:	47a0      	blx	r4
  5079de:	4bb9      	ldr	r3, [pc, #740]	@ (507cc4 <install_libs+0x30c>)
  5079e0:	e9d3 0100 	ldrd	r0, r1, [r3]
  5079e4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5079e8:	47a0      	blx	r4
  5079ea:	4bb7      	ldr	r3, [pc, #732]	@ (507cc8 <install_libs+0x310>)
  5079ec:	e9d3 0100 	ldrd	r0, r1, [r3]
  5079f0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5079f4:	47a0      	blx	r4
  5079f6:	4bb5      	ldr	r3, [pc, #724]	@ (507ccc <install_libs+0x314>)
  5079f8:	e9d3 0100 	ldrd	r0, r1, [r3]
  5079fc:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a00:	47a0      	blx	r4
  507a02:	4bb3      	ldr	r3, [pc, #716]	@ (507cd0 <install_libs+0x318>)
  507a04:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a08:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a0c:	47a0      	blx	r4
  507a0e:	4bb1      	ldr	r3, [pc, #708]	@ (507cd4 <install_libs+0x31c>)
  507a10:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a14:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a18:	47a0      	blx	r4
  507a1a:	4baf      	ldr	r3, [pc, #700]	@ (507cd8 <install_libs+0x320>)
  507a1c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a20:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a24:	47a0      	blx	r4
  507a26:	4bad      	ldr	r3, [pc, #692]	@ (507cdc <install_libs+0x324>)
  507a28:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a2c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a30:	47a0      	blx	r4
  507a32:	4bab      	ldr	r3, [pc, #684]	@ (507ce0 <install_libs+0x328>)
  507a34:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a38:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a3c:	47a0      	blx	r4
  507a3e:	4ba9      	ldr	r3, [pc, #676]	@ (507ce4 <install_libs+0x32c>)
  507a40:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a44:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a48:	47a0      	blx	r4
  507a4a:	4ba7      	ldr	r3, [pc, #668]	@ (507ce8 <install_libs+0x330>)
  507a4c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a50:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a54:	47a0      	blx	r4
  507a56:	4ba5      	ldr	r3, [pc, #660]	@ (507cec <install_libs+0x334>)
  507a58:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a5c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a60:	47a0      	blx	r4
  507a62:	4ba3      	ldr	r3, [pc, #652]	@ (507cf0 <install_libs+0x338>)
  507a64:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a68:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a6c:	47a0      	blx	r4
  507a6e:	4ba1      	ldr	r3, [pc, #644]	@ (507cf4 <install_libs+0x33c>)
  507a70:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a74:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a78:	47a0      	blx	r4
  507a7a:	4b9f      	ldr	r3, [pc, #636]	@ (507cf8 <install_libs+0x340>)
  507a7c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a80:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a84:	47a0      	blx	r4
  507a86:	4b9d      	ldr	r3, [pc, #628]	@ (507cfc <install_libs+0x344>)
  507a88:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a8c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a90:	47a0      	blx	r4
  507a92:	4b9b      	ldr	r3, [pc, #620]	@ (507d00 <install_libs+0x348>)
  507a94:	e9d3 0100 	ldrd	r0, r1, [r3]
  507a98:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507a9c:	47a0      	blx	r4
  507a9e:	4b99      	ldr	r3, [pc, #612]	@ (507d04 <install_libs+0x34c>)
  507aa0:	e9d3 0100 	ldrd	r0, r1, [r3]
  507aa4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507aa8:	47a0      	blx	r4
  507aaa:	4b97      	ldr	r3, [pc, #604]	@ (507d08 <install_libs+0x350>)
  507aac:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ab0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ab4:	47a0      	blx	r4
  507ab6:	4b95      	ldr	r3, [pc, #596]	@ (507d0c <install_libs+0x354>)
  507ab8:	e9d3 0100 	ldrd	r0, r1, [r3]
  507abc:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ac0:	47a0      	blx	r4
  507ac2:	4b93      	ldr	r3, [pc, #588]	@ (507d10 <install_libs+0x358>)
  507ac4:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ac8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507acc:	47a0      	blx	r4
  507ace:	4b91      	ldr	r3, [pc, #580]	@ (507d14 <install_libs+0x35c>)
  507ad0:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ad4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ad8:	47a0      	blx	r4
  507ada:	4b8f      	ldr	r3, [pc, #572]	@ (507d18 <install_libs+0x360>)
  507adc:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ae0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ae4:	47a0      	blx	r4
  507ae6:	4b8d      	ldr	r3, [pc, #564]	@ (507d1c <install_libs+0x364>)
  507ae8:	e9d3 0100 	ldrd	r0, r1, [r3]
  507aec:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507af0:	47a0      	blx	r4
  507af2:	4b8b      	ldr	r3, [pc, #556]	@ (507d20 <install_libs+0x368>)
  507af4:	e9d3 0100 	ldrd	r0, r1, [r3]
  507af8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507afc:	47a0      	blx	r4
  507afe:	4b89      	ldr	r3, [pc, #548]	@ (507d24 <install_libs+0x36c>)
  507b00:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b04:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b08:	47a0      	blx	r4
  507b0a:	4b87      	ldr	r3, [pc, #540]	@ (507d28 <install_libs+0x370>)
  507b0c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b10:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b14:	47a0      	blx	r4
  507b16:	4b85      	ldr	r3, [pc, #532]	@ (507d2c <install_libs+0x374>)
  507b18:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b1c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b20:	47a0      	blx	r4
  507b22:	4b83      	ldr	r3, [pc, #524]	@ (507d30 <install_libs+0x378>)
  507b24:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b28:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b2c:	47a0      	blx	r4
  507b2e:	4b81      	ldr	r3, [pc, #516]	@ (507d34 <install_libs+0x37c>)
  507b30:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b34:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b38:	47a0      	blx	r4
  507b3a:	4b7f      	ldr	r3, [pc, #508]	@ (507d38 <install_libs+0x380>)
  507b3c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b40:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b44:	47a0      	blx	r4
  507b46:	4b7d      	ldr	r3, [pc, #500]	@ (507d3c <install_libs+0x384>)
  507b48:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b4c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b50:	47a0      	blx	r4
  507b52:	4b7b      	ldr	r3, [pc, #492]	@ (507d40 <install_libs+0x388>)
  507b54:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b58:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b5c:	47a0      	blx	r4
  507b5e:	4b79      	ldr	r3, [pc, #484]	@ (507d44 <install_libs+0x38c>)
  507b60:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b64:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b68:	47a0      	blx	r4
  507b6a:	4b77      	ldr	r3, [pc, #476]	@ (507d48 <install_libs+0x390>)
  507b6c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b70:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b74:	47a0      	blx	r4
  507b76:	4b75      	ldr	r3, [pc, #468]	@ (507d4c <install_libs+0x394>)
  507b78:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b7c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b80:	47a0      	blx	r4
  507b82:	4b73      	ldr	r3, [pc, #460]	@ (507d50 <install_libs+0x398>)
  507b84:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b88:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b8c:	47a0      	blx	r4
  507b8e:	4b71      	ldr	r3, [pc, #452]	@ (507d54 <install_libs+0x39c>)
  507b90:	e9d3 0100 	ldrd	r0, r1, [r3]
  507b94:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507b98:	47a0      	blx	r4
  507b9a:	4b6f      	ldr	r3, [pc, #444]	@ (507d58 <install_libs+0x3a0>)
  507b9c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ba0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ba4:	47a0      	blx	r4
  507ba6:	4b6d      	ldr	r3, [pc, #436]	@ (507d5c <install_libs+0x3a4>)
  507ba8:	e9d3 0100 	ldrd	r0, r1, [r3]
  507bac:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507bb0:	47a0      	blx	r4
  507bb2:	4b6b      	ldr	r3, [pc, #428]	@ (507d60 <install_libs+0x3a8>)
  507bb4:	e9d3 0100 	ldrd	r0, r1, [r3]
  507bb8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507bbc:	47a0      	blx	r4
  507bbe:	4b69      	ldr	r3, [pc, #420]	@ (507d64 <install_libs+0x3ac>)
  507bc0:	e9d3 0100 	ldrd	r0, r1, [r3]
  507bc4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507bc8:	47a0      	blx	r4
  507bca:	4b67      	ldr	r3, [pc, #412]	@ (507d68 <install_libs+0x3b0>)
  507bcc:	e9d3 0100 	ldrd	r0, r1, [r3]
  507bd0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507bd4:	47a0      	blx	r4
  507bd6:	4b65      	ldr	r3, [pc, #404]	@ (507d6c <install_libs+0x3b4>)
  507bd8:	e9d3 0100 	ldrd	r0, r1, [r3]
  507bdc:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507be0:	47a0      	blx	r4
  507be2:	4b63      	ldr	r3, [pc, #396]	@ (507d70 <install_libs+0x3b8>)
  507be4:	e9d3 0100 	ldrd	r0, r1, [r3]
  507be8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507bec:	47a0      	blx	r4
  507bee:	4b61      	ldr	r3, [pc, #388]	@ (507d74 <install_libs+0x3bc>)
  507bf0:	e9d3 0100 	ldrd	r0, r1, [r3]
  507bf4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507bf8:	47a0      	blx	r4
  507bfa:	4b5f      	ldr	r3, [pc, #380]	@ (507d78 <install_libs+0x3c0>)
  507bfc:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c00:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c04:	47a0      	blx	r4
  507c06:	4b5d      	ldr	r3, [pc, #372]	@ (507d7c <install_libs+0x3c4>)
  507c08:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c0c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c10:	47a0      	blx	r4
  507c12:	4b5b      	ldr	r3, [pc, #364]	@ (507d80 <install_libs+0x3c8>)
  507c14:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c18:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c1c:	47a0      	blx	r4
  507c1e:	4b59      	ldr	r3, [pc, #356]	@ (507d84 <install_libs+0x3cc>)
  507c20:	4798      	blx	r3
  507c22:	4b59      	ldr	r3, [pc, #356]	@ (507d88 <install_libs+0x3d0>)
  507c24:	4798      	blx	r3
  507c26:	4b59      	ldr	r3, [pc, #356]	@ (507d8c <install_libs+0x3d4>)
  507c28:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c2c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c30:	47a0      	blx	r4
  507c32:	4b57      	ldr	r3, [pc, #348]	@ (507d90 <install_libs+0x3d8>)
  507c34:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c38:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c3c:	47a0      	blx	r4
  507c3e:	4b55      	ldr	r3, [pc, #340]	@ (507d94 <install_libs+0x3dc>)
  507c40:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c44:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c48:	47a0      	blx	r4
  507c4a:	4b53      	ldr	r3, [pc, #332]	@ (507d98 <install_libs+0x3e0>)
  507c4c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c50:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c54:	47a0      	blx	r4
  507c56:	4b51      	ldr	r3, [pc, #324]	@ (507d9c <install_libs+0x3e4>)
  507c58:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c5c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c60:	47a0      	blx	r4
  507c62:	4b4f      	ldr	r3, [pc, #316]	@ (507da0 <install_libs+0x3e8>)
  507c64:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c68:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c6c:	47a0      	blx	r4
  507c6e:	4b4d      	ldr	r3, [pc, #308]	@ (507da4 <install_libs+0x3ec>)
  507c70:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c74:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c78:	47a0      	blx	r4
  507c7a:	4b4b      	ldr	r3, [pc, #300]	@ (507da8 <install_libs+0x3f0>)
  507c7c:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c80:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c84:	47a0      	blx	r4
  507c86:	4b49      	ldr	r3, [pc, #292]	@ (507dac <install_libs+0x3f4>)
  507c88:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c8c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c90:	47a0      	blx	r4
  507c92:	4b47      	ldr	r3, [pc, #284]	@ (507db0 <install_libs+0x3f8>)
  507c94:	e9d3 0100 	ldrd	r0, r1, [r3]
  507c98:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507c9c:	47a8      	blx	r5
  507c9e:	4b45      	ldr	r3, [pc, #276]	@ (507db4 <install_libs+0x3fc>)
  507ca0:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ca4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ca8:	47a0      	blx	r4
  507caa:	e085      	b.n	507db8 <install_libs+0x400>
  507cac:	0050a51d 	.word	0x0050a51d
  507cb0:	0000cfd1 	.word	0x0000cfd1
  507cb4:	0000cff9 	.word	0x0000cff9
  507cb8:	00210430 	.word	0x00210430
  507cbc:	0050a525 	.word	0x0050a525
  507cc0:	00210438 	.word	0x00210438
  507cc4:	00210440 	.word	0x00210440
  507cc8:	00210450 	.word	0x00210450
  507ccc:	00210448 	.word	0x00210448
  507cd0:	00210458 	.word	0x00210458
  507cd4:	00210470 	.word	0x00210470
  507cd8:	00210460 	.word	0x00210460
  507cdc:	00210468 	.word	0x00210468
  507ce0:	00210478 	.word	0x00210478
  507ce4:	00210480 	.word	0x00210480
  507ce8:	00210488 	.word	0x00210488
  507cec:	00210490 	.word	0x00210490
  507cf0:	00210498 	.word	0x00210498
  507cf4:	002104a0 	.word	0x002104a0
  507cf8:	002104b0 	.word	0x002104b0
  507cfc:	002104a8 	.word	0x002104a8
  507d00:	002104b8 	.word	0x002104b8
  507d04:	002104c0 	.word	0x002104c0
  507d08:	002104d0 	.word	0x002104d0
  507d0c:	002104c8 	.word	0x002104c8
  507d10:	002104d8 	.word	0x002104d8
  507d14:	002104e0 	.word	0x002104e0
  507d18:	002104e8 	.word	0x002104e8
  507d1c:	002104f0 	.word	0x002104f0
  507d20:	002104f8 	.word	0x002104f8
  507d24:	00210520 	.word	0x00210520
  507d28:	00210510 	.word	0x00210510
  507d2c:	00210528 	.word	0x00210528
  507d30:	00210500 	.word	0x00210500
  507d34:	00210508 	.word	0x00210508
  507d38:	00210530 	.word	0x00210530
  507d3c:	00210518 	.word	0x00210518
  507d40:	00210538 	.word	0x00210538
  507d44:	00210540 	.word	0x00210540
  507d48:	00210550 	.word	0x00210550
  507d4c:	00210548 	.word	0x00210548
  507d50:	00210558 	.word	0x00210558
  507d54:	00210568 	.word	0x00210568
  507d58:	00210560 	.word	0x00210560
  507d5c:	00210578 	.word	0x00210578
  507d60:	00210570 	.word	0x00210570
  507d64:	00210580 	.word	0x00210580
  507d68:	00210588 	.word	0x00210588
  507d6c:	00210590 	.word	0x00210590
  507d70:	00210598 	.word	0x00210598
  507d74:	002105a8 	.word	0x002105a8
  507d78:	002105a0 	.word	0x002105a0
  507d7c:	002105b0 	.word	0x002105b0
  507d80:	002105b8 	.word	0x002105b8
  507d84:	0050a609 	.word	0x0050a609
  507d88:	0050a629 	.word	0x0050a629
  507d8c:	002106f0 	.word	0x002106f0
  507d90:	002106f8 	.word	0x002106f8
  507d94:	00210700 	.word	0x00210700
  507d98:	00210708 	.word	0x00210708
  507d9c:	00210718 	.word	0x00210718
  507da0:	00210710 	.word	0x00210710
  507da4:	00210728 	.word	0x00210728
  507da8:	00210720 	.word	0x00210720
  507dac:	00210730 	.word	0x00210730
  507db0:	00210738 	.word	0x00210738
  507db4:	00210748 	.word	0x00210748
  507db8:	4bbb      	ldr	r3, [pc, #748]	@ (5080a8 <install_libs+0x6f0>)
  507dba:	e9d3 0100 	ldrd	r0, r1, [r3]
  507dbe:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507dc2:	47a0      	blx	r4
  507dc4:	4bb9      	ldr	r3, [pc, #740]	@ (5080ac <install_libs+0x6f4>)
  507dc6:	e9d3 0100 	ldrd	r0, r1, [r3]
  507dca:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507dce:	47a0      	blx	r4
  507dd0:	4bb7      	ldr	r3, [pc, #732]	@ (5080b0 <install_libs+0x6f8>)
  507dd2:	e9d3 0100 	ldrd	r0, r1, [r3]
  507dd6:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507dda:	47a0      	blx	r4
  507ddc:	4bb5      	ldr	r3, [pc, #724]	@ (5080b4 <install_libs+0x6fc>)
  507dde:	e9d3 0100 	ldrd	r0, r1, [r3]
  507de2:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507de6:	47a0      	blx	r4
  507de8:	4bb3      	ldr	r3, [pc, #716]	@ (5080b8 <install_libs+0x700>)
  507dea:	e9d3 0100 	ldrd	r0, r1, [r3]
  507dee:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507df2:	47a0      	blx	r4
  507df4:	4bb1      	ldr	r3, [pc, #708]	@ (5080bc <install_libs+0x704>)
  507df6:	e9d3 0100 	ldrd	r0, r1, [r3]
  507dfa:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507dfe:	47a0      	blx	r4
  507e00:	4baf      	ldr	r3, [pc, #700]	@ (5080c0 <install_libs+0x708>)
  507e02:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e06:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e0a:	47a0      	blx	r4
  507e0c:	4bad      	ldr	r3, [pc, #692]	@ (5080c4 <install_libs+0x70c>)
  507e0e:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e12:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e16:	47a0      	blx	r4
  507e18:	4bab      	ldr	r3, [pc, #684]	@ (5080c8 <install_libs+0x710>)
  507e1a:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e1e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e22:	47a0      	blx	r4
  507e24:	4ba9      	ldr	r3, [pc, #676]	@ (5080cc <install_libs+0x714>)
  507e26:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e2a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e2e:	47a0      	blx	r4
  507e30:	4ba7      	ldr	r3, [pc, #668]	@ (5080d0 <install_libs+0x718>)
  507e32:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e36:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e3a:	47a0      	blx	r4
  507e3c:	4ba5      	ldr	r3, [pc, #660]	@ (5080d4 <install_libs+0x71c>)
  507e3e:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e42:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e46:	47a0      	blx	r4
  507e48:	4ba3      	ldr	r3, [pc, #652]	@ (5080d8 <install_libs+0x720>)
  507e4a:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e4e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e52:	47a0      	blx	r4
  507e54:	4ba1      	ldr	r3, [pc, #644]	@ (5080dc <install_libs+0x724>)
  507e56:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e5a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e5e:	47a0      	blx	r4
  507e60:	4b9f      	ldr	r3, [pc, #636]	@ (5080e0 <install_libs+0x728>)
  507e62:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e66:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e6a:	47a0      	blx	r4
  507e6c:	4b9d      	ldr	r3, [pc, #628]	@ (5080e4 <install_libs+0x72c>)
  507e6e:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e72:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e76:	47a0      	blx	r4
  507e78:	4b9b      	ldr	r3, [pc, #620]	@ (5080e8 <install_libs+0x730>)
  507e7a:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e7e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e82:	47a0      	blx	r4
  507e84:	4b99      	ldr	r3, [pc, #612]	@ (5080ec <install_libs+0x734>)
  507e86:	4798      	blx	r3
  507e88:	4b99      	ldr	r3, [pc, #612]	@ (5080f0 <install_libs+0x738>)
  507e8a:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e8e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e92:	47a0      	blx	r4
  507e94:	4b97      	ldr	r3, [pc, #604]	@ (5080f4 <install_libs+0x73c>)
  507e96:	e9d3 0100 	ldrd	r0, r1, [r3]
  507e9a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507e9e:	47a0      	blx	r4
  507ea0:	4b95      	ldr	r3, [pc, #596]	@ (5080f8 <install_libs+0x740>)
  507ea2:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ea6:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507eaa:	47a0      	blx	r4
  507eac:	4b93      	ldr	r3, [pc, #588]	@ (5080fc <install_libs+0x744>)
  507eae:	e9d3 0100 	ldrd	r0, r1, [r3]
  507eb2:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507eb6:	47a0      	blx	r4
  507eb8:	4b91      	ldr	r3, [pc, #580]	@ (508100 <install_libs+0x748>)
  507eba:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ebe:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ec2:	47a0      	blx	r4
  507ec4:	4b8f      	ldr	r3, [pc, #572]	@ (508104 <install_libs+0x74c>)
  507ec6:	e9d3 0100 	ldrd	r0, r1, [r3]
  507eca:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ece:	47a0      	blx	r4
  507ed0:	4b8d      	ldr	r3, [pc, #564]	@ (508108 <install_libs+0x750>)
  507ed2:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ed6:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507eda:	47a0      	blx	r4
  507edc:	4b8b      	ldr	r3, [pc, #556]	@ (50810c <install_libs+0x754>)
  507ede:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ee2:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ee6:	47a0      	blx	r4
  507ee8:	4b89      	ldr	r3, [pc, #548]	@ (508110 <install_libs+0x758>)
  507eea:	e9d3 0100 	ldrd	r0, r1, [r3]
  507eee:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ef2:	47a0      	blx	r4
  507ef4:	4b87      	ldr	r3, [pc, #540]	@ (508114 <install_libs+0x75c>)
  507ef6:	e9d3 0100 	ldrd	r0, r1, [r3]
  507efa:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507efe:	47a0      	blx	r4
  507f00:	4b85      	ldr	r3, [pc, #532]	@ (508118 <install_libs+0x760>)
  507f02:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f06:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f0a:	47a0      	blx	r4
  507f0c:	4b83      	ldr	r3, [pc, #524]	@ (50811c <install_libs+0x764>)
  507f0e:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f12:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f16:	47a0      	blx	r4
  507f18:	4b81      	ldr	r3, [pc, #516]	@ (508120 <install_libs+0x768>)
  507f1a:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f1e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f22:	47a0      	blx	r4
  507f24:	4b7f      	ldr	r3, [pc, #508]	@ (508124 <install_libs+0x76c>)
  507f26:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f2a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f2e:	47a0      	blx	r4
  507f30:	4b7d      	ldr	r3, [pc, #500]	@ (508128 <install_libs+0x770>)
  507f32:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f36:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f3a:	47a0      	blx	r4
  507f3c:	4b7b      	ldr	r3, [pc, #492]	@ (50812c <install_libs+0x774>)
  507f3e:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f42:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f46:	47a0      	blx	r4
  507f48:	4b79      	ldr	r3, [pc, #484]	@ (508130 <install_libs+0x778>)
  507f4a:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f4e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f52:	47a0      	blx	r4
  507f54:	4b77      	ldr	r3, [pc, #476]	@ (508134 <install_libs+0x77c>)
  507f56:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f5a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f5e:	47a0      	blx	r4
  507f60:	4b75      	ldr	r3, [pc, #468]	@ (508138 <install_libs+0x780>)
  507f62:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f66:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f6a:	47a0      	blx	r4
  507f6c:	4b73      	ldr	r3, [pc, #460]	@ (50813c <install_libs+0x784>)
  507f6e:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f72:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f76:	47a0      	blx	r4
  507f78:	4b71      	ldr	r3, [pc, #452]	@ (508140 <install_libs+0x788>)
  507f7a:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f7e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f82:	47a0      	blx	r4
  507f84:	4b6f      	ldr	r3, [pc, #444]	@ (508144 <install_libs+0x78c>)
  507f86:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f8a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f8e:	47a0      	blx	r4
  507f90:	4b6d      	ldr	r3, [pc, #436]	@ (508148 <install_libs+0x790>)
  507f92:	e9d3 0100 	ldrd	r0, r1, [r3]
  507f96:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507f9a:	47a0      	blx	r4
  507f9c:	4b6b      	ldr	r3, [pc, #428]	@ (50814c <install_libs+0x794>)
  507f9e:	4798      	blx	r3
  507fa0:	4b6b      	ldr	r3, [pc, #428]	@ (508150 <install_libs+0x798>)
  507fa2:	4798      	blx	r3
  507fa4:	4b6b      	ldr	r3, [pc, #428]	@ (508154 <install_libs+0x79c>)
  507fa6:	e9d3 0100 	ldrd	r0, r1, [r3]
  507faa:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fae:	47a0      	blx	r4
  507fb0:	4b69      	ldr	r3, [pc, #420]	@ (508158 <install_libs+0x7a0>)
  507fb2:	e9d3 0100 	ldrd	r0, r1, [r3]
  507fb6:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fba:	47a0      	blx	r4
  507fbc:	4b67      	ldr	r3, [pc, #412]	@ (50815c <install_libs+0x7a4>)
  507fbe:	e9d3 0100 	ldrd	r0, r1, [r3]
  507fc2:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fc6:	47a8      	blx	r5
  507fc8:	4b65      	ldr	r3, [pc, #404]	@ (508160 <install_libs+0x7a8>)
  507fca:	4798      	blx	r3
  507fcc:	4b65      	ldr	r3, [pc, #404]	@ (508164 <install_libs+0x7ac>)
  507fce:	e9d3 0100 	ldrd	r0, r1, [r3]
  507fd2:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fd6:	47a0      	blx	r4
  507fd8:	4b63      	ldr	r3, [pc, #396]	@ (508168 <install_libs+0x7b0>)
  507fda:	e9d3 0100 	ldrd	r0, r1, [r3]
  507fde:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fe2:	47a0      	blx	r4
  507fe4:	4b61      	ldr	r3, [pc, #388]	@ (50816c <install_libs+0x7b4>)
  507fe6:	e9d3 0100 	ldrd	r0, r1, [r3]
  507fea:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507fee:	47a0      	blx	r4
  507ff0:	4b5f      	ldr	r3, [pc, #380]	@ (508170 <install_libs+0x7b8>)
  507ff2:	e9d3 0100 	ldrd	r0, r1, [r3]
  507ff6:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  507ffa:	47a0      	blx	r4
  507ffc:	4b5d      	ldr	r3, [pc, #372]	@ (508174 <install_libs+0x7bc>)
  507ffe:	4798      	blx	r3
  508000:	4b5d      	ldr	r3, [pc, #372]	@ (508178 <install_libs+0x7c0>)
  508002:	4798      	blx	r3
  508004:	4b5d      	ldr	r3, [pc, #372]	@ (50817c <install_libs+0x7c4>)
  508006:	e9d3 0100 	ldrd	r0, r1, [r3]
  50800a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50800e:	47a0      	blx	r4
  508010:	4b5b      	ldr	r3, [pc, #364]	@ (508180 <install_libs+0x7c8>)
  508012:	e9d3 0100 	ldrd	r0, r1, [r3]
  508016:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50801a:	47a0      	blx	r4
  50801c:	4b59      	ldr	r3, [pc, #356]	@ (508184 <install_libs+0x7cc>)
  50801e:	e9d3 0100 	ldrd	r0, r1, [r3]
  508022:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508026:	47a0      	blx	r4
  508028:	4b57      	ldr	r3, [pc, #348]	@ (508188 <install_libs+0x7d0>)
  50802a:	e9d3 0100 	ldrd	r0, r1, [r3]
  50802e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508032:	47a0      	blx	r4
  508034:	4b55      	ldr	r3, [pc, #340]	@ (50818c <install_libs+0x7d4>)
  508036:	e9d3 0100 	ldrd	r0, r1, [r3]
  50803a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50803e:	47a0      	blx	r4
  508040:	4b53      	ldr	r3, [pc, #332]	@ (508190 <install_libs+0x7d8>)
  508042:	e9d3 0100 	ldrd	r0, r1, [r3]
  508046:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50804a:	47a0      	blx	r4
  50804c:	4b51      	ldr	r3, [pc, #324]	@ (508194 <install_libs+0x7dc>)
  50804e:	e9d3 0100 	ldrd	r0, r1, [r3]
  508052:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508056:	47a0      	blx	r4
  508058:	4b4f      	ldr	r3, [pc, #316]	@ (508198 <install_libs+0x7e0>)
  50805a:	e9d3 0100 	ldrd	r0, r1, [r3]
  50805e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508062:	47a0      	blx	r4
  508064:	4b4d      	ldr	r3, [pc, #308]	@ (50819c <install_libs+0x7e4>)
  508066:	e9d3 0100 	ldrd	r0, r1, [r3]
  50806a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50806e:	47a0      	blx	r4
  508070:	4b4b      	ldr	r3, [pc, #300]	@ (5081a0 <install_libs+0x7e8>)
  508072:	e9d3 0100 	ldrd	r0, r1, [r3]
  508076:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50807a:	47a0      	blx	r4
  50807c:	4b49      	ldr	r3, [pc, #292]	@ (5081a4 <install_libs+0x7ec>)
  50807e:	e9d3 0100 	ldrd	r0, r1, [r3]
  508082:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508086:	47a0      	blx	r4
  508088:	4b47      	ldr	r3, [pc, #284]	@ (5081a8 <install_libs+0x7f0>)
  50808a:	e9d3 0100 	ldrd	r0, r1, [r3]
  50808e:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508092:	47a0      	blx	r4
  508094:	4b45      	ldr	r3, [pc, #276]	@ (5081ac <install_libs+0x7f4>)
  508096:	e9d3 0100 	ldrd	r0, r1, [r3]
  50809a:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50809e:	47a0      	blx	r4
  5080a0:	4b43      	ldr	r3, [pc, #268]	@ (5081b0 <install_libs+0x7f8>)
  5080a2:	e9d3 0100 	ldrd	r0, r1, [r3]
  5080a6:	e085      	b.n	5081b4 <install_libs+0x7fc>
  5080a8:	00210750 	.word	0x00210750
  5080ac:	00210758 	.word	0x00210758
  5080b0:	00210740 	.word	0x00210740
  5080b4:	00210760 	.word	0x00210760
  5080b8:	00210768 	.word	0x00210768
  5080bc:	00210770 	.word	0x00210770
  5080c0:	00210780 	.word	0x00210780
  5080c4:	00210778 	.word	0x00210778
  5080c8:	00210788 	.word	0x00210788
  5080cc:	00210790 	.word	0x00210790
  5080d0:	00210798 	.word	0x00210798
  5080d4:	002107a0 	.word	0x002107a0
  5080d8:	002107a8 	.word	0x002107a8
  5080dc:	002107c0 	.word	0x002107c0
  5080e0:	002107b0 	.word	0x002107b0
  5080e4:	002107b8 	.word	0x002107b8
  5080e8:	002107c8 	.word	0x002107c8
  5080ec:	0050a641 	.word	0x0050a641
  5080f0:	002107d8 	.word	0x002107d8
  5080f4:	002107d0 	.word	0x002107d0
  5080f8:	002107e0 	.word	0x002107e0
  5080fc:	002107f0 	.word	0x002107f0
  508100:	002107e8 	.word	0x002107e8
  508104:	002107f8 	.word	0x002107f8
  508108:	00210808 	.word	0x00210808
  50810c:	00210800 	.word	0x00210800
  508110:	00210810 	.word	0x00210810
  508114:	00210820 	.word	0x00210820
  508118:	00210818 	.word	0x00210818
  50811c:	00210828 	.word	0x00210828
  508120:	00210830 	.word	0x00210830
  508124:	00210838 	.word	0x00210838
  508128:	00210848 	.word	0x00210848
  50812c:	00210840 	.word	0x00210840
  508130:	00210850 	.word	0x00210850
  508134:	00210858 	.word	0x00210858
  508138:	00210860 	.word	0x00210860
  50813c:	00210868 	.word	0x00210868
  508140:	00210870 	.word	0x00210870
  508144:	00210878 	.word	0x00210878
  508148:	00210880 	.word	0x00210880
  50814c:	0050a655 	.word	0x0050a655
  508150:	0050a669 	.word	0x0050a669
  508154:	00210888 	.word	0x00210888
  508158:	00210890 	.word	0x00210890
  50815c:	00210898 	.word	0x00210898
  508160:	0050a681 	.word	0x0050a681
  508164:	002108a0 	.word	0x002108a0
  508168:	002108a8 	.word	0x002108a8
  50816c:	002108b0 	.word	0x002108b0
  508170:	002108b8 	.word	0x002108b8
  508174:	0050a69d 	.word	0x0050a69d
  508178:	0050a55d 	.word	0x0050a55d
  50817c:	002105c0 	.word	0x002105c0
  508180:	002105c8 	.word	0x002105c8
  508184:	002105d0 	.word	0x002105d0
  508188:	002105d8 	.word	0x002105d8
  50818c:	002105e0 	.word	0x002105e0
  508190:	002105e8 	.word	0x002105e8
  508194:	002105f0 	.word	0x002105f0
  508198:	00210600 	.word	0x00210600
  50819c:	002105f8 	.word	0x002105f8
  5081a0:	00210608 	.word	0x00210608
  5081a4:	00210618 	.word	0x00210618
  5081a8:	00210610 	.word	0x00210610
  5081ac:	00210630 	.word	0x00210630
  5081b0:	00210620 	.word	0x00210620
  5081b4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5081b8:	47a0      	blx	r4
  5081ba:	4b49      	ldr	r3, [pc, #292]	@ (5082e0 <install_libs+0x928>)
  5081bc:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081c0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5081c4:	47a0      	blx	r4
  5081c6:	4b47      	ldr	r3, [pc, #284]	@ (5082e4 <install_libs+0x92c>)
  5081c8:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081cc:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5081d0:	47a0      	blx	r4
  5081d2:	4b45      	ldr	r3, [pc, #276]	@ (5082e8 <install_libs+0x930>)
  5081d4:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081d8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5081dc:	47a0      	blx	r4
  5081de:	4b43      	ldr	r3, [pc, #268]	@ (5082ec <install_libs+0x934>)
  5081e0:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081e4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5081e8:	47a0      	blx	r4
  5081ea:	4b41      	ldr	r3, [pc, #260]	@ (5082f0 <install_libs+0x938>)
  5081ec:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081f0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5081f4:	47a0      	blx	r4
  5081f6:	4b3f      	ldr	r3, [pc, #252]	@ (5082f4 <install_libs+0x93c>)
  5081f8:	e9d3 0100 	ldrd	r0, r1, [r3]
  5081fc:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508200:	47a0      	blx	r4
  508202:	4b3d      	ldr	r3, [pc, #244]	@ (5082f8 <install_libs+0x940>)
  508204:	e9d3 0100 	ldrd	r0, r1, [r3]
  508208:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50820c:	47a0      	blx	r4
  50820e:	4b3b      	ldr	r3, [pc, #236]	@ (5082fc <install_libs+0x944>)
  508210:	e9d3 0100 	ldrd	r0, r1, [r3]
  508214:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508218:	47a0      	blx	r4
  50821a:	4b39      	ldr	r3, [pc, #228]	@ (508300 <install_libs+0x948>)
  50821c:	e9d3 0100 	ldrd	r0, r1, [r3]
  508220:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508224:	47a0      	blx	r4
  508226:	4b37      	ldr	r3, [pc, #220]	@ (508304 <install_libs+0x94c>)
  508228:	e9d3 0100 	ldrd	r0, r1, [r3]
  50822c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508230:	47a0      	blx	r4
  508232:	4b35      	ldr	r3, [pc, #212]	@ (508308 <install_libs+0x950>)
  508234:	e9d3 0100 	ldrd	r0, r1, [r3]
  508238:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50823c:	47a0      	blx	r4
  50823e:	4b33      	ldr	r3, [pc, #204]	@ (50830c <install_libs+0x954>)
  508240:	e9d3 0100 	ldrd	r0, r1, [r3]
  508244:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508248:	47a0      	blx	r4
  50824a:	4b31      	ldr	r3, [pc, #196]	@ (508310 <install_libs+0x958>)
  50824c:	e9d3 0100 	ldrd	r0, r1, [r3]
  508250:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508254:	47a0      	blx	r4
  508256:	4b2f      	ldr	r3, [pc, #188]	@ (508314 <install_libs+0x95c>)
  508258:	e9d3 0100 	ldrd	r0, r1, [r3]
  50825c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508260:	47a0      	blx	r4
  508262:	4b2d      	ldr	r3, [pc, #180]	@ (508318 <install_libs+0x960>)
  508264:	e9d3 0100 	ldrd	r0, r1, [r3]
  508268:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50826c:	47a0      	blx	r4
  50826e:	4b2b      	ldr	r3, [pc, #172]	@ (50831c <install_libs+0x964>)
  508270:	e9d3 0100 	ldrd	r0, r1, [r3]
  508274:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508278:	47a0      	blx	r4
  50827a:	4b29      	ldr	r3, [pc, #164]	@ (508320 <install_libs+0x968>)
  50827c:	e9d3 0100 	ldrd	r0, r1, [r3]
  508280:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508284:	47a0      	blx	r4
  508286:	4b27      	ldr	r3, [pc, #156]	@ (508324 <install_libs+0x96c>)
  508288:	e9d3 0100 	ldrd	r0, r1, [r3]
  50828c:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  508290:	47a0      	blx	r4
  508292:	4b25      	ldr	r3, [pc, #148]	@ (508328 <install_libs+0x970>)
  508294:	e9d3 0100 	ldrd	r0, r1, [r3]
  508298:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  50829c:	47a0      	blx	r4
  50829e:	4b23      	ldr	r3, [pc, #140]	@ (50832c <install_libs+0x974>)
  5082a0:	e9d3 0100 	ldrd	r0, r1, [r3]
  5082a4:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5082a8:	47a0      	blx	r4
  5082aa:	4b21      	ldr	r3, [pc, #132]	@ (508330 <install_libs+0x978>)
  5082ac:	e9d3 0100 	ldrd	r0, r1, [r3]
  5082b0:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5082b4:	47a0      	blx	r4
  5082b6:	4b1f      	ldr	r3, [pc, #124]	@ (508334 <install_libs+0x97c>)
  5082b8:	e9d3 0100 	ldrd	r0, r1, [r3]
  5082bc:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5082c0:	47a0      	blx	r4
  5082c2:	4b1d      	ldr	r3, [pc, #116]	@ (508338 <install_libs+0x980>)
  5082c4:	e9d3 0100 	ldrd	r0, r1, [r3]
  5082c8:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5082cc:	47a0      	blx	r4
  5082ce:	4b1b      	ldr	r3, [pc, #108]	@ (50833c <install_libs+0x984>)
  5082d0:	e9d3 0100 	ldrd	r0, r1, [r3]
  5082d4:	4623      	mov	r3, r4
  5082d6:	f020 407f 	bic.w	r0, r0, #4278190080	@ 0xff000000
  5082da:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  5082de:	4718      	bx	r3
  5082e0:	00210628 	.word	0x00210628
  5082e4:	00210638 	.word	0x00210638
  5082e8:	00210640 	.word	0x00210640
  5082ec:	00210648 	.word	0x00210648
  5082f0:	00210650 	.word	0x00210650
  5082f4:	00210658 	.word	0x00210658
  5082f8:	00210660 	.word	0x00210660
  5082fc:	00210670 	.word	0x00210670
  508300:	00210668 	.word	0x00210668
  508304:	00210678 	.word	0x00210678
  508308:	002106a0 	.word	0x002106a0
  50830c:	00210698 	.word	0x00210698
  508310:	00210690 	.word	0x00210690
  508314:	00210680 	.word	0x00210680
  508318:	00210688 	.word	0x00210688
  50831c:	002106a8 	.word	0x002106a8
  508320:	002106c0 	.word	0x002106c0
  508324:	002106c8 	.word	0x002106c8
  508328:	002106b0 	.word	0x002106b0
  50832c:	002106b8 	.word	0x002106b8
  508330:	002106d8 	.word	0x002106d8
  508334:	002106d0 	.word	0x002106d0
  508338:	002106e0 	.word	0x002106e0
  50833c:	002106e8 	.word	0x002106e8

00508340 <wiced_pre_init>:
  508340:	4770      	bx	lr
	...

00508344 <wiced_platform_init>:
  508344:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  508346:	4b23      	ldr	r3, [pc, #140]	@ (5083d4 <wiced_platform_init+0x90>)
  508348:	4c23      	ldr	r4, [pc, #140]	@ (5083d8 <wiced_platform_init+0x94>)
  50834a:	4e24      	ldr	r6, [pc, #144]	@ (5083dc <wiced_platform_init+0x98>)
  50834c:	4f24      	ldr	r7, [pc, #144]	@ (5083e0 <wiced_platform_init+0x9c>)
  50834e:	4798      	blx	r3
  508350:	2500      	movs	r5, #0
  508352:	6833      	ldr	r3, [r6, #0]
  508354:	42ab      	cmp	r3, r5
  508356:	f104 0402 	add.w	r4, r4, #2
  50835a:	d81b      	bhi.n	508394 <wiced_platform_init+0x50>
  50835c:	4c21      	ldr	r4, [pc, #132]	@ (5083e4 <wiced_platform_init+0xa0>)
  50835e:	4e22      	ldr	r6, [pc, #136]	@ (5083e8 <wiced_platform_init+0xa4>)
  508360:	4f22      	ldr	r7, [pc, #136]	@ (5083ec <wiced_platform_init+0xa8>)
  508362:	2500      	movs	r5, #0
  508364:	6833      	ldr	r3, [r6, #0]
  508366:	42ab      	cmp	r3, r5
  508368:	f104 040c 	add.w	r4, r4, #12
  50836c:	d819      	bhi.n	5083a2 <wiced_platform_init+0x5e>
  50836e:	4c20      	ldr	r4, [pc, #128]	@ (5083f0 <wiced_platform_init+0xac>)
  508370:	4e20      	ldr	r6, [pc, #128]	@ (5083f4 <wiced_platform_init+0xb0>)
  508372:	4f1e      	ldr	r7, [pc, #120]	@ (5083ec <wiced_platform_init+0xa8>)
  508374:	2500      	movs	r5, #0
  508376:	6833      	ldr	r3, [r6, #0]
  508378:	42ab      	cmp	r3, r5
  50837a:	f104 0410 	add.w	r4, r4, #16
  50837e:	d818      	bhi.n	5083b2 <wiced_platform_init+0x6e>
  508380:	4c1d      	ldr	r4, [pc, #116]	@ (5083f8 <wiced_platform_init+0xb4>)
  508382:	4e1e      	ldr	r6, [pc, #120]	@ (5083fc <wiced_platform_init+0xb8>)
  508384:	4f19      	ldr	r7, [pc, #100]	@ (5083ec <wiced_platform_init+0xa8>)
  508386:	2500      	movs	r5, #0
  508388:	6833      	ldr	r3, [r6, #0]
  50838a:	42ab      	cmp	r3, r5
  50838c:	f104 040c 	add.w	r4, r4, #12
  508390:	d817      	bhi.n	5083c2 <wiced_platform_init+0x7e>
  508392:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  508394:	f814 1c01 	ldrb.w	r1, [r4, #-1]
  508398:	f814 0c02 	ldrb.w	r0, [r4, #-2]
  50839c:	47b8      	blx	r7
  50839e:	3501      	adds	r5, #1
  5083a0:	e7d7      	b.n	508352 <wiced_platform_init+0xe>
  5083a2:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  5083a6:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  5083aa:	7818      	ldrb	r0, [r3, #0]
  5083ac:	47b8      	blx	r7
  5083ae:	3501      	adds	r5, #1
  5083b0:	e7d8      	b.n	508364 <wiced_platform_init+0x20>
  5083b2:	f854 3c10 	ldr.w	r3, [r4, #-16]
  5083b6:	e954 1203 	ldrd	r1, r2, [r4, #-12]
  5083ba:	7818      	ldrb	r0, [r3, #0]
  5083bc:	47b8      	blx	r7
  5083be:	3501      	adds	r5, #1
  5083c0:	e7d9      	b.n	508376 <wiced_platform_init+0x32>
  5083c2:	f854 3c0c 	ldr.w	r3, [r4, #-12]
  5083c6:	e954 1202 	ldrd	r1, r2, [r4, #-8]
  5083ca:	7818      	ldrb	r0, [r3, #0]
  5083cc:	47b8      	blx	r7
  5083ce:	3501      	adds	r5, #1
  5083d0:	e7da      	b.n	508388 <wiced_platform_init+0x44>
  5083d2:	bf00      	nop
  5083d4:	000834dd 	.word	0x000834dd
  5083d8:	0050a8d4 	.word	0x0050a8d4
  5083dc:	0050a8d0 	.word	0x0050a8d0
  5083e0:	00083471 	.word	0x00083471
  5083e4:	0050a8d0 	.word	0x0050a8d0
  5083e8:	0050a8cc 	.word	0x0050a8cc
  5083ec:	00083271 	.word	0x00083271
  5083f0:	0050a8bc 	.word	0x0050a8bc
  5083f4:	0050a8b8 	.word	0x0050a8b8
  5083f8:	0050a8ac 	.word	0x0050a8ac
  5083fc:	0050a8a8 	.word	0x0050a8a8

00508400 <wiced_firmware_upgrade_init>:
  508400:	b573      	push	{r0, r1, r4, r5, r6, lr}
  508402:	460e      	mov	r6, r1
  508404:	4d17      	ldr	r5, [pc, #92]	@ (508464 <wiced_firmware_upgrade_init+0x64>)
  508406:	4601      	mov	r1, r0
  508408:	b920      	cbnz	r0, 508414 <wiced_firmware_upgrade_init+0x14>
  50840a:	4a17      	ldr	r2, [pc, #92]	@ (508468 <wiced_firmware_upgrade_init+0x68>)
  50840c:	47a8      	blx	r5
  50840e:	2000      	movs	r0, #0
  508410:	b002      	add	sp, #8
  508412:	bd70      	pop	{r4, r5, r6, pc}
  508414:	4c15      	ldr	r4, [pc, #84]	@ (50846c <wiced_firmware_upgrade_init+0x6c>)
  508416:	4b16      	ldr	r3, [pc, #88]	@ (508470 <wiced_firmware_upgrade_init+0x70>)
  508418:	2224      	movs	r2, #36	@ 0x24
  50841a:	4620      	mov	r0, r4
  50841c:	4798      	blx	r3
  50841e:	4b15      	ldr	r3, [pc, #84]	@ (508474 <wiced_firmware_upgrade_init+0x74>)
  508420:	6a9a      	ldr	r2, [r3, #40]	@ 0x28
  508422:	9201      	str	r2, [sp, #4]
  508424:	6a5a      	ldr	r2, [r3, #36]	@ 0x24
  508426:	9200      	str	r2, [sp, #0]
  508428:	2100      	movs	r1, #0
  50842a:	691b      	ldr	r3, [r3, #16]
  50842c:	4a12      	ldr	r2, [pc, #72]	@ (508478 <wiced_firmware_upgrade_init+0x78>)
  50842e:	4608      	mov	r0, r1
  508430:	47a8      	blx	r5
  508432:	4b12      	ldr	r3, [pc, #72]	@ (50847c <wiced_firmware_upgrade_init+0x7c>)
  508434:	4812      	ldr	r0, [pc, #72]	@ (508480 <wiced_firmware_upgrade_init+0x80>)
  508436:	6266      	str	r6, [r4, #36]	@ 0x24
  508438:	4798      	blx	r3
  50843a:	6aa3      	ldr	r3, [r4, #40]	@ 0x28
  50843c:	b963      	cbnz	r3, 508458 <wiced_firmware_upgrade_init+0x58>
  50843e:	4b11      	ldr	r3, [pc, #68]	@ (508484 <wiced_firmware_upgrade_init+0x84>)
  508440:	4798      	blx	r3
  508442:	4b11      	ldr	r3, [pc, #68]	@ (508488 <wiced_firmware_upgrade_init+0x88>)
  508444:	62e0      	str	r0, [r4, #44]	@ 0x2c
  508446:	b280      	uxth	r0, r0
  508448:	4798      	blx	r3
  50844a:	4601      	mov	r1, r0
  50844c:	62a0      	str	r0, [r4, #40]	@ 0x28
  50844e:	b918      	cbnz	r0, 508458 <wiced_firmware_upgrade_init+0x58>
  508450:	6ae3      	ldr	r3, [r4, #44]	@ 0x2c
  508452:	4a0e      	ldr	r2, [pc, #56]	@ (50848c <wiced_firmware_upgrade_init+0x8c>)
  508454:	47a8      	blx	r5
  508456:	e7da      	b.n	50840e <wiced_firmware_upgrade_init+0xe>
  508458:	2300      	movs	r3, #0
  50845a:	64a3      	str	r3, [r4, #72]	@ 0x48
  50845c:	6563      	str	r3, [r4, #84]	@ 0x54
  50845e:	2001      	movs	r0, #1
  508460:	e7d6      	b.n	508410 <wiced_firmware_upgrade_init+0x10>
  508462:	bf00      	nop
  508464:	000d3259 	.word	0x000d3259
  508468:	0050bb7f 	.word	0x0050bb7f
  50846c:	0021125c 	.word	0x0021125c
  508470:	00006d31 	.word	0x00006d31
  508474:	0020052c 	.word	0x0020052c
  508478:	0050bbbe 	.word	0x0050bbbe
  50847c:	00505e25 	.word	0x00505e25
  508480:	00b71b00 	.word	0x00b71b00
  508484:	00505e79 	.word	0x00505e79
  508488:	00050d61 	.word	0x00050d61
  50848c:	0050bbda 	.word	0x0050bbda

00508490 <wiced_firmware_upgrade_init_nv_locations>:
  508490:	4b0e      	ldr	r3, [pc, #56]	@ (5084cc <wiced_firmware_upgrade_init_nv_locations+0x3c>)
  508492:	4a0f      	ldr	r2, [pc, #60]	@ (5084d0 <wiced_firmware_upgrade_init_nv_locations+0x40>)
  508494:	691b      	ldr	r3, [r3, #16]
  508496:	b513      	push	{r0, r1, r4, lr}
  508498:	6851      	ldr	r1, [r2, #4]
  50849a:	428b      	cmp	r3, r1
  50849c:	d00c      	beq.n	5084b8 <wiced_firmware_upgrade_init_nv_locations+0x28>
  50849e:	68d0      	ldr	r0, [r2, #12]
  5084a0:	4283      	cmp	r3, r0
  5084a2:	d009      	beq.n	5084b8 <wiced_firmware_upgrade_init_nv_locations+0x28>
  5084a4:	e9cd 1000 	strd	r1, r0, [sp]
  5084a8:	2100      	movs	r1, #0
  5084aa:	4a0a      	ldr	r2, [pc, #40]	@ (5084d4 <wiced_firmware_upgrade_init_nv_locations+0x44>)
  5084ac:	4c0a      	ldr	r4, [pc, #40]	@ (5084d8 <wiced_firmware_upgrade_init_nv_locations+0x48>)
  5084ae:	4608      	mov	r0, r1
  5084b0:	47a0      	blx	r4
  5084b2:	2000      	movs	r0, #0
  5084b4:	b002      	add	sp, #8
  5084b6:	bd10      	pop	{r4, pc}
  5084b8:	2300      	movs	r3, #0
  5084ba:	2001      	movs	r0, #1
  5084bc:	6311      	str	r1, [r2, #48]	@ 0x30
  5084be:	6891      	ldr	r1, [r2, #8]
  5084c0:	63d0      	str	r0, [r2, #60]	@ 0x3c
  5084c2:	e9c2 3310 	strd	r3, r3, [r2, #64]	@ 0x40
  5084c6:	6353      	str	r3, [r2, #52]	@ 0x34
  5084c8:	6391      	str	r1, [r2, #56]	@ 0x38
  5084ca:	e7f3      	b.n	5084b4 <wiced_firmware_upgrade_init_nv_locations+0x24>
  5084cc:	0020052c 	.word	0x0020052c
  5084d0:	0021125c 	.word	0x0021125c
  5084d4:	0050bc05 	.word	0x0050bc05
  5084d8:	000d3259 	.word	0x000d3259

005084dc <wiced_bt_get_nv_sector_size>:
  5084dc:	4b05      	ldr	r3, [pc, #20]	@ (5084f4 <wiced_bt_get_nv_sector_size+0x18>)
  5084de:	6bd8      	ldr	r0, [r3, #60]	@ 0x3c
  5084e0:	b120      	cbz	r0, 5084ec <wiced_bt_get_nv_sector_size+0x10>
  5084e2:	1e43      	subs	r3, r0, #1
  5084e4:	4258      	negs	r0, r3
  5084e6:	4158      	adcs	r0, r3
  5084e8:	0300      	lsls	r0, r0, #12
  5084ea:	4770      	bx	lr
  5084ec:	f44f 7000 	mov.w	r0, #512	@ 0x200
  5084f0:	4770      	bx	lr
  5084f2:	bf00      	nop
  5084f4:	0021125c 	.word	0x0021125c

005084f8 <firmware_upgrade_random_write_erase_check>:
  5084f8:	b538      	push	{r3, r4, r5, lr}
  5084fa:	4b0e      	ldr	r3, [pc, #56]	@ (508534 <firmware_upgrade_random_write_erase_check+0x3c>)
  5084fc:	4602      	mov	r2, r0
  5084fe:	4798      	blx	r3
  508500:	b1a8      	cbz	r0, 50852e <firmware_upgrade_random_write_erase_check+0x36>
  508502:	490d      	ldr	r1, [pc, #52]	@ (508538 <firmware_upgrade_random_write_erase_check+0x40>)
  508504:	6d4b      	ldr	r3, [r1, #84]	@ 0x54
  508506:	b19b      	cbz	r3, 508530 <firmware_upgrade_random_write_erase_check+0x38>
  508508:	6d0c      	ldr	r4, [r1, #80]	@ 0x50
  50850a:	4294      	cmp	r4, r2
  50850c:	d310      	bcc.n	508530 <firmware_upgrade_random_write_erase_check+0x38>
  50850e:	6cc9      	ldr	r1, [r1, #76]	@ 0x4c
  508510:	1a52      	subs	r2, r2, r1
  508512:	fbb2 f2f0 	udiv	r2, r2, r0
  508516:	f002 0407 	and.w	r4, r2, #7
  50851a:	08d2      	lsrs	r2, r2, #3
  50851c:	2001      	movs	r0, #1
  50851e:	5c99      	ldrb	r1, [r3, r2]
  508520:	fa00 f404 	lsl.w	r4, r0, r4
  508524:	420c      	tst	r4, r1
  508526:	b2e5      	uxtb	r5, r4
  508528:	d102      	bne.n	508530 <firmware_upgrade_random_write_erase_check+0x38>
  50852a:	4329      	orrs	r1, r5
  50852c:	5499      	strb	r1, [r3, r2]
  50852e:	bd38      	pop	{r3, r4, r5, pc}
  508530:	2000      	movs	r0, #0
  508532:	e7fc      	b.n	50852e <firmware_upgrade_random_write_erase_check+0x36>
  508534:	005084dd 	.word	0x005084dd
  508538:	0021125c 	.word	0x0021125c

0050853c <firmware_upgrade_switch_eflash_active_ds>:
  50853c:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  508540:	4b26      	ldr	r3, [pc, #152]	@ (5085dc <firmware_upgrade_switch_eflash_active_ds+0xa0>)
  508542:	f44f 7000 	mov.w	r0, #512	@ 0x200
  508546:	4798      	blx	r3
  508548:	4604      	mov	r4, r0
  50854a:	2800      	cmp	r0, #0
  50854c:	d038      	beq.n	5085c0 <firmware_upgrade_switch_eflash_active_ds+0x84>
  50854e:	4d24      	ldr	r5, [pc, #144]	@ (5085e0 <firmware_upgrade_switch_eflash_active_ds+0xa4>)
  508550:	f8df 9090 	ldr.w	r9, [pc, #144]	@ 5085e4 <firmware_upgrade_switch_eflash_active_ds+0xa8>
  508554:	6b68      	ldr	r0, [r5, #52]	@ 0x34
  508556:	f8df 8090 	ldr.w	r8, [pc, #144]	@ 5085e8 <firmware_upgrade_switch_eflash_active_ds+0xac>
  50855a:	4f24      	ldr	r7, [pc, #144]	@ (5085ec <firmware_upgrade_switch_eflash_active_ds+0xb0>)
  50855c:	4e24      	ldr	r6, [pc, #144]	@ (5085f0 <firmware_upgrade_switch_eflash_active_ds+0xb4>)
  50855e:	f44f 7200 	mov.w	r2, #512	@ 0x200
  508562:	4621      	mov	r1, r4
  508564:	f5a0 00a0 	sub.w	r0, r0, #5242880	@ 0x500000
  508568:	47c8      	blx	r9
  50856a:	4b22      	ldr	r3, [pc, #136]	@ (5085f4 <firmware_upgrade_switch_eflash_active_ds+0xb8>)
  50856c:	2204      	movs	r2, #4
  50856e:	f105 0140 	add.w	r1, r5, #64	@ 0x40
  508572:	4620      	mov	r0, r4
  508574:	4798      	blx	r3
  508576:	f8d5 a040 	ldr.w	sl, [r5, #64]	@ 0x40
  50857a:	47c0      	blx	r8
  50857c:	6b68      	ldr	r0, [r5, #52]	@ 0x34
  50857e:	f44f 7100 	mov.w	r1, #512	@ 0x200
  508582:	f5a0 00a0 	sub.w	r0, r0, #5242880	@ 0x500000
  508586:	47b8      	blx	r7
  508588:	6b68      	ldr	r0, [r5, #52]	@ 0x34
  50858a:	4b1b      	ldr	r3, [pc, #108]	@ (5085f8 <firmware_upgrade_switch_eflash_active_ds+0xbc>)
  50858c:	f44f 7200 	mov.w	r2, #512	@ 0x200
  508590:	4621      	mov	r1, r4
  508592:	f5a0 00a0 	sub.w	r0, r0, #5242880	@ 0x500000
  508596:	4798      	blx	r3
  508598:	47b0      	blx	r6
  50859a:	4b18      	ldr	r3, [pc, #96]	@ (5085fc <firmware_upgrade_switch_eflash_active_ds+0xc0>)
  50859c:	f44f 7200 	mov.w	r2, #512	@ 0x200
  5085a0:	2100      	movs	r1, #0
  5085a2:	4620      	mov	r0, r4
  5085a4:	4798      	blx	r3
  5085a6:	6b68      	ldr	r0, [r5, #52]	@ 0x34
  5085a8:	f44f 7200 	mov.w	r2, #512	@ 0x200
  5085ac:	4621      	mov	r1, r4
  5085ae:	f5a0 00a0 	sub.w	r0, r0, #5242880	@ 0x500000
  5085b2:	47c8      	blx	r9
  5085b4:	6823      	ldr	r3, [r4, #0]
  5085b6:	4553      	cmp	r3, sl
  5085b8:	4620      	mov	r0, r4
  5085ba:	4b11      	ldr	r3, [pc, #68]	@ (508600 <firmware_upgrade_switch_eflash_active_ds+0xc4>)
  5085bc:	d003      	beq.n	5085c6 <firmware_upgrade_switch_eflash_active_ds+0x8a>
  5085be:	4798      	blx	r3
  5085c0:	2000      	movs	r0, #0
  5085c2:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  5085c6:	4798      	blx	r3
  5085c8:	47c0      	blx	r8
  5085ca:	6b28      	ldr	r0, [r5, #48]	@ 0x30
  5085cc:	f44f 7100 	mov.w	r1, #512	@ 0x200
  5085d0:	f5a0 00a0 	sub.w	r0, r0, #5242880	@ 0x500000
  5085d4:	47b8      	blx	r7
  5085d6:	47b0      	blx	r6
  5085d8:	2001      	movs	r0, #1
  5085da:	e7f2      	b.n	5085c2 <firmware_upgrade_switch_eflash_active_ds+0x86>
  5085dc:	00050d61 	.word	0x00050d61
  5085e0:	0021125c 	.word	0x0021125c
  5085e4:	000d3a4b 	.word	0x000d3a4b
  5085e8:	00506033 	.word	0x00506033
  5085ec:	000d3a6f 	.word	0x000d3a6f
  5085f0:	00506047 	.word	0x00506047
  5085f4:	00006d31 	.word	0x00006d31
  5085f8:	000d3a5d 	.word	0x000d3a5d
  5085fc:	00006d41 	.word	0x00006d41
  508600:	00050d65 	.word	0x00050d65

00508604 <wiced_get_current_app_id_and_version>:
  508604:	b508      	push	{r3, lr}
  508606:	4b06      	ldr	r3, [pc, #24]	@ (508620 <wiced_get_current_app_id_and_version+0x1c>)
  508608:	4601      	mov	r1, r0
  50860a:	6b1b      	ldr	r3, [r3, #48]	@ 0x30
  50860c:	4805      	ldr	r0, [pc, #20]	@ (508624 <wiced_get_current_app_id_and_version+0x20>)
  50860e:	2204      	movs	r2, #4
  508610:	4418      	add	r0, r3
  508612:	4b05      	ldr	r3, [pc, #20]	@ (508628 <wiced_get_current_app_id_and_version+0x24>)
  508614:	4798      	blx	r3
  508616:	fab0 f080 	clz	r0, r0
  50861a:	0940      	lsrs	r0, r0, #5
  50861c:	bd08      	pop	{r3, pc}
  50861e:	bf00      	nop
  508620:	0021125c 	.word	0x0021125c
  508624:	ffb00008 	.word	0xffb00008
  508628:	000d3a4b 	.word	0x000d3a4b

0050862c <firmware_upgrade_switch_sflash_active_ds>:
  50862c:	2100      	movs	r1, #0
  50862e:	b570      	push	{r4, r5, r6, lr}
  508630:	4a1a      	ldr	r2, [pc, #104]	@ (50869c <firmware_upgrade_switch_sflash_active_ds+0x70>)
  508632:	4e1b      	ldr	r6, [pc, #108]	@ (5086a0 <firmware_upgrade_switch_sflash_active_ds+0x74>)
  508634:	4608      	mov	r0, r1
  508636:	47b0      	blx	r6
  508638:	4b1a      	ldr	r3, [pc, #104]	@ (5086a4 <firmware_upgrade_switch_sflash_active_ds+0x78>)
  50863a:	f44f 7000 	mov.w	r0, #512	@ 0x200
  50863e:	4798      	blx	r3
  508640:	4604      	mov	r4, r0
  508642:	b350      	cbz	r0, 50869a <firmware_upgrade_switch_sflash_active_ds+0x6e>
  508644:	4d18      	ldr	r5, [pc, #96]	@ (5086a8 <firmware_upgrade_switch_sflash_active_ds+0x7c>)
  508646:	4a19      	ldr	r2, [pc, #100]	@ (5086ac <firmware_upgrade_switch_sflash_active_ds+0x80>)
  508648:	2100      	movs	r1, #0
  50864a:	4608      	mov	r0, r1
  50864c:	47b0      	blx	r6
  50864e:	6b28      	ldr	r0, [r5, #48]	@ 0x30
  508650:	4b17      	ldr	r3, [pc, #92]	@ (5086b0 <firmware_upgrade_switch_sflash_active_ds+0x84>)
  508652:	f44f 7200 	mov.w	r2, #512	@ 0x200
  508656:	4621      	mov	r1, r4
  508658:	f5a0 00a0 	sub.w	r0, r0, #5242880	@ 0x500000
  50865c:	4798      	blx	r3
  50865e:	4b15      	ldr	r3, [pc, #84]	@ (5086b4 <firmware_upgrade_switch_sflash_active_ds+0x88>)
  508660:	2204      	movs	r2, #4
  508662:	f105 0144 	add.w	r1, r5, #68	@ 0x44
  508666:	4620      	mov	r0, r4
  508668:	4798      	blx	r3
  50866a:	2100      	movs	r1, #0
  50866c:	4a12      	ldr	r2, [pc, #72]	@ (5086b8 <firmware_upgrade_switch_sflash_active_ds+0x8c>)
  50866e:	4608      	mov	r0, r1
  508670:	47b0      	blx	r6
  508672:	4b12      	ldr	r3, [pc, #72]	@ (5086bc <firmware_upgrade_switch_sflash_active_ds+0x90>)
  508674:	4798      	blx	r3
  508676:	6b28      	ldr	r0, [r5, #48]	@ 0x30
  508678:	4b11      	ldr	r3, [pc, #68]	@ (5086c0 <firmware_upgrade_switch_sflash_active_ds+0x94>)
  50867a:	f44f 7100 	mov.w	r1, #512	@ 0x200
  50867e:	f5a0 00a0 	sub.w	r0, r0, #5242880	@ 0x500000
  508682:	4798      	blx	r3
  508684:	6b28      	ldr	r0, [r5, #48]	@ 0x30
  508686:	4b0f      	ldr	r3, [pc, #60]	@ (5086c4 <firmware_upgrade_switch_sflash_active_ds+0x98>)
  508688:	f44f 7200 	mov.w	r2, #512	@ 0x200
  50868c:	4621      	mov	r1, r4
  50868e:	f5a0 00a0 	sub.w	r0, r0, #5242880	@ 0x500000
  508692:	4798      	blx	r3
  508694:	4b0c      	ldr	r3, [pc, #48]	@ (5086c8 <firmware_upgrade_switch_sflash_active_ds+0x9c>)
  508696:	4798      	blx	r3
  508698:	2001      	movs	r0, #1
  50869a:	bd70      	pop	{r4, r5, r6, pc}
  50869c:	0050bc41 	.word	0x0050bc41
  5086a0:	000d3259 	.word	0x000d3259
  5086a4:	00050d61 	.word	0x00050d61
  5086a8:	0021125c 	.word	0x0021125c
  5086ac:	0050bc6b 	.word	0x0050bc6b
  5086b0:	000d3a4b 	.word	0x000d3a4b
  5086b4:	00006d31 	.word	0x00006d31
  5086b8:	0050bc89 	.word	0x0050bc89
  5086bc:	00506033 	.word	0x00506033
  5086c0:	000d3a6f 	.word	0x000d3a6f
  5086c4:	000d3a5d 	.word	0x000d3a5d
  5086c8:	00506047 	.word	0x00506047

005086cc <firmware_upgrade_switch_active_ds>:
  5086cc:	4b05      	ldr	r3, [pc, #20]	@ (5086e4 <firmware_upgrade_switch_active_ds+0x18>)
  5086ce:	6bdb      	ldr	r3, [r3, #60]	@ 0x3c
  5086d0:	b90b      	cbnz	r3, 5086d6 <firmware_upgrade_switch_active_ds+0xa>
  5086d2:	4b05      	ldr	r3, [pc, #20]	@ (5086e8 <firmware_upgrade_switch_active_ds+0x1c>)
  5086d4:	4718      	bx	r3
  5086d6:	2b01      	cmp	r3, #1
  5086d8:	d101      	bne.n	5086de <firmware_upgrade_switch_active_ds+0x12>
  5086da:	4b04      	ldr	r3, [pc, #16]	@ (5086ec <firmware_upgrade_switch_active_ds+0x20>)
  5086dc:	e7fa      	b.n	5086d4 <firmware_upgrade_switch_active_ds+0x8>
  5086de:	2000      	movs	r0, #0
  5086e0:	4770      	bx	lr
  5086e2:	bf00      	nop
  5086e4:	0021125c 	.word	0x0021125c
  5086e8:	0050853d 	.word	0x0050853d
  5086ec:	0050862d 	.word	0x0050862d

005086f0 <wiced_firmware_upgrade_finish>:
  5086f0:	b570      	push	{r4, r5, r6, lr}
  5086f2:	4b0c      	ldr	r3, [pc, #48]	@ (508724 <wiced_firmware_upgrade_finish+0x34>)
  5086f4:	4d0c      	ldr	r5, [pc, #48]	@ (508728 <wiced_firmware_upgrade_finish+0x38>)
  5086f6:	4798      	blx	r3
  5086f8:	4604      	mov	r4, r0
  5086fa:	b930      	cbnz	r0, 50870a <wiced_firmware_upgrade_finish+0x1a>
  5086fc:	4a0b      	ldr	r2, [pc, #44]	@ (50872c <wiced_firmware_upgrade_finish+0x3c>)
  5086fe:	4601      	mov	r1, r0
  508700:	47a8      	blx	r5
  508702:	4a0b      	ldr	r2, [pc, #44]	@ (508730 <wiced_firmware_upgrade_finish+0x40>)
  508704:	4621      	mov	r1, r4
  508706:	4620      	mov	r0, r4
  508708:	47a8      	blx	r5
  50870a:	2100      	movs	r1, #0
  50870c:	4a09      	ldr	r2, [pc, #36]	@ (508734 <wiced_firmware_upgrade_finish+0x44>)
  50870e:	4608      	mov	r0, r1
  508710:	47a8      	blx	r5
  508712:	2100      	movs	r1, #0
  508714:	4a08      	ldr	r2, [pc, #32]	@ (508738 <wiced_firmware_upgrade_finish+0x48>)
  508716:	4608      	mov	r0, r1
  508718:	47a8      	blx	r5
  50871a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  50871e:	4b07      	ldr	r3, [pc, #28]	@ (50873c <wiced_firmware_upgrade_finish+0x4c>)
  508720:	4718      	bx	r3
  508722:	bf00      	nop
  508724:	005086cd 	.word	0x005086cd
  508728:	000d3259 	.word	0x000d3259
  50872c:	0050bcae 	.word	0x0050bcae
  508730:	0050bcc7 	.word	0x0050bcc7
  508734:	0050bce6 	.word	0x0050bce6
  508738:	0050bcfc 	.word	0x0050bcfc
  50873c:	00505e0d 	.word	0x00505e0d

00508740 <fw_upgrade_erase_sector>:
  508740:	b573      	push	{r0, r1, r4, r5, r6, lr}
  508742:	4b0c      	ldr	r3, [pc, #48]	@ (508774 <fw_upgrade_erase_sector+0x34>)
  508744:	4d0c      	ldr	r5, [pc, #48]	@ (508778 <fw_upgrade_erase_sector+0x38>)
  508746:	4604      	mov	r4, r0
  508748:	4798      	blx	r3
  50874a:	f44f 5680 	mov.w	r6, #4096	@ 0x1000
  50874e:	2100      	movs	r1, #0
  508750:	4a0a      	ldr	r2, [pc, #40]	@ (50877c <fw_upgrade_erase_sector+0x3c>)
  508752:	9001      	str	r0, [sp, #4]
  508754:	4623      	mov	r3, r4
  508756:	9600      	str	r6, [sp, #0]
  508758:	4608      	mov	r0, r1
  50875a:	47a8      	blx	r5
  50875c:	4631      	mov	r1, r6
  50875e:	4620      	mov	r0, r4
  508760:	4b07      	ldr	r3, [pc, #28]	@ (508780 <fw_upgrade_erase_sector+0x40>)
  508762:	4798      	blx	r3
  508764:	2100      	movs	r1, #0
  508766:	4a07      	ldr	r2, [pc, #28]	@ (508784 <fw_upgrade_erase_sector+0x44>)
  508768:	4608      	mov	r0, r1
  50876a:	462b      	mov	r3, r5
  50876c:	b002      	add	sp, #8
  50876e:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  508772:	4718      	bx	r3
  508774:	0007f70d 	.word	0x0007f70d
  508778:	000d3259 	.word	0x000d3259
  50877c:	0050bd0e 	.word	0x0050bd0e
  508780:	00506a29 	.word	0x00506a29
  508784:	0050bd39 	.word	0x0050bd39

00508788 <fw_upgrade_read_mem>:
  508788:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
  50878a:	460e      	mov	r6, r1
  50878c:	2100      	movs	r1, #0
  50878e:	4614      	mov	r4, r2
  508790:	4603      	mov	r3, r0
  508792:	4605      	mov	r5, r0
  508794:	9200      	str	r2, [sp, #0]
  508796:	4608      	mov	r0, r1
  508798:	4a08      	ldr	r2, [pc, #32]	@ (5087bc <fw_upgrade_read_mem+0x34>)
  50879a:	4f09      	ldr	r7, [pc, #36]	@ (5087c0 <fw_upgrade_read_mem+0x38>)
  50879c:	47b8      	blx	r7
  50879e:	4b09      	ldr	r3, [pc, #36]	@ (5087c4 <fw_upgrade_read_mem+0x3c>)
  5087a0:	4632      	mov	r2, r6
  5087a2:	4621      	mov	r1, r4
  5087a4:	4628      	mov	r0, r5
  5087a6:	4798      	blx	r3
  5087a8:	42a0      	cmp	r0, r4
  5087aa:	d004      	beq.n	5087b6 <fw_upgrade_read_mem+0x2e>
  5087ac:	2100      	movs	r1, #0
  5087ae:	4a06      	ldr	r2, [pc, #24]	@ (5087c8 <fw_upgrade_read_mem+0x40>)
  5087b0:	4608      	mov	r0, r1
  5087b2:	47b8      	blx	r7
  5087b4:	2400      	movs	r4, #0
  5087b6:	4620      	mov	r0, r4
  5087b8:	b003      	add	sp, #12
  5087ba:	bdf0      	pop	{r4, r5, r6, r7, pc}
  5087bc:	0050bd46 	.word	0x0050bd46
  5087c0:	000d3259 	.word	0x000d3259
  5087c4:	000d3815 	.word	0x000d3815
  5087c8:	0050bd62 	.word	0x0050bd62

005087cc <wiced_firmware_upgrade_retrieve_from_nv>:
  5087cc:	e92d 43f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, lr}
  5087d0:	4e26      	ldr	r6, [pc, #152]	@ (50886c <wiced_firmware_upgrade_retrieve_from_nv+0xa0>)
  5087d2:	6bf5      	ldr	r5, [r6, #60]	@ 0x3c
  5087d4:	460f      	mov	r7, r1
  5087d6:	4690      	mov	r8, r2
  5087d8:	b9ed      	cbnz	r5, 508816 <wiced_firmware_upgrade_retrieve_from_nv+0x4a>
  5087da:	6b73      	ldr	r3, [r6, #52]	@ 0x34
  5087dc:	18c4      	adds	r4, r0, r3
  5087de:	f5a4 09a0 	sub.w	r9, r4, #5242880	@ 0x500000
  5087e2:	4b23      	ldr	r3, [pc, #140]	@ (508870 <wiced_firmware_upgrade_retrieve_from_nv+0xa4>)
  5087e4:	4648      	mov	r0, r9
  5087e6:	4798      	blx	r3
  5087e8:	b968      	cbnz	r0, 508806 <wiced_firmware_upgrade_retrieve_from_nv+0x3a>
  5087ea:	6b73      	ldr	r3, [r6, #52]	@ 0x34
  5087ec:	429c      	cmp	r4, r3
  5087ee:	d105      	bne.n	5087fc <wiced_firmware_upgrade_retrieve_from_nv+0x30>
  5087f0:	4b20      	ldr	r3, [pc, #128]	@ (508874 <wiced_firmware_upgrade_retrieve_from_nv+0xa8>)
  5087f2:	2204      	movs	r2, #4
  5087f4:	f106 0140 	add.w	r1, r6, #64	@ 0x40
  5087f8:	4638      	mov	r0, r7
  5087fa:	4798      	blx	r3
  5087fc:	4645      	mov	r5, r8
  5087fe:	4628      	mov	r0, r5
  508800:	b003      	add	sp, #12
  508802:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
  508806:	4a1c      	ldr	r2, [pc, #112]	@ (508878 <wiced_firmware_upgrade_retrieve_from_nv+0xac>)
  508808:	4c1c      	ldr	r4, [pc, #112]	@ (50887c <wiced_firmware_upgrade_retrieve_from_nv+0xb0>)
  50880a:	464b      	mov	r3, r9
  50880c:	4629      	mov	r1, r5
  50880e:	4628      	mov	r0, r5
  508810:	47a0      	blx	r4
  508812:	2500      	movs	r5, #0
  508814:	e7f3      	b.n	5087fe <wiced_firmware_upgrade_retrieve_from_nv+0x32>
  508816:	2d01      	cmp	r5, #1
  508818:	d1fb      	bne.n	508812 <wiced_firmware_upgrade_retrieve_from_nv+0x46>
  50881a:	6b73      	ldr	r3, [r6, #52]	@ 0x34
  50881c:	181c      	adds	r4, r3, r0
  50881e:	42a3      	cmp	r3, r4
  508820:	d102      	bne.n	508828 <wiced_firmware_upgrade_retrieve_from_nv+0x5c>
  508822:	6ab0      	ldr	r0, [r6, #40]	@ 0x28
  508824:	4b16      	ldr	r3, [pc, #88]	@ (508880 <wiced_firmware_upgrade_retrieve_from_nv+0xb4>)
  508826:	4798      	blx	r3
  508828:	f3c4 0908 	ubfx	r9, r4, #0, #9
  50882c:	f1b9 0f00 	cmp.w	r9, #0
  508830:	d005      	beq.n	50883e <wiced_firmware_upgrade_retrieve_from_nv+0x72>
  508832:	4a14      	ldr	r2, [pc, #80]	@ (508884 <wiced_firmware_upgrade_retrieve_from_nv+0xb8>)
  508834:	4b11      	ldr	r3, [pc, #68]	@ (50887c <wiced_firmware_upgrade_retrieve_from_nv+0xb0>)
  508836:	2100      	movs	r1, #0
  508838:	4608      	mov	r0, r1
  50883a:	4798      	blx	r3
  50883c:	e7e9      	b.n	508812 <wiced_firmware_upgrade_retrieve_from_nv+0x46>
  50883e:	f5b8 7f00 	cmp.w	r8, #512	@ 0x200
  508842:	d901      	bls.n	508848 <wiced_firmware_upgrade_retrieve_from_nv+0x7c>
  508844:	4a10      	ldr	r2, [pc, #64]	@ (508888 <wiced_firmware_upgrade_retrieve_from_nv+0xbc>)
  508846:	e7f5      	b.n	508834 <wiced_firmware_upgrade_retrieve_from_nv+0x68>
  508848:	4b10      	ldr	r3, [pc, #64]	@ (50888c <wiced_firmware_upgrade_retrieve_from_nv+0xc0>)
  50884a:	4642      	mov	r2, r8
  50884c:	4639      	mov	r1, r7
  50884e:	4620      	mov	r0, r4
  508850:	4798      	blx	r3
  508852:	4580      	cmp	r8, r0
  508854:	4605      	mov	r5, r0
  508856:	d1d2      	bne.n	5087fe <wiced_firmware_upgrade_retrieve_from_nv+0x32>
  508858:	6ab3      	ldr	r3, [r6, #40]	@ 0x28
  50885a:	4602      	mov	r2, r0
  50885c:	e9cd 7300 	strd	r7, r3, [sp]
  508860:	4621      	mov	r1, r4
  508862:	463b      	mov	r3, r7
  508864:	4c0a      	ldr	r4, [pc, #40]	@ (508890 <wiced_firmware_upgrade_retrieve_from_nv+0xc4>)
  508866:	4648      	mov	r0, r9
  508868:	47a0      	blx	r4
  50886a:	e7c8      	b.n	5087fe <wiced_firmware_upgrade_retrieve_from_nv+0x32>
  50886c:	0021125c 	.word	0x0021125c
  508870:	000d3a4b 	.word	0x000d3a4b
  508874:	00006d31 	.word	0x00006d31
  508878:	0050bd76 	.word	0x0050bd76
  50887c:	000d3259 	.word	0x000d3259
  508880:	00505f05 	.word	0x00505f05
  508884:	0050bd90 	.word	0x0050bd90
  508888:	0050bdc4 	.word	0x0050bdc4
  50888c:	00508789 	.word	0x00508789
  508890:	00505f85 	.word	0x00505f85

00508894 <fw_upgrade_write_mem>:
  508894:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
  508896:	460e      	mov	r6, r1
  508898:	2100      	movs	r1, #0
  50889a:	4f0a      	ldr	r7, [pc, #40]	@ (5088c4 <fw_upgrade_write_mem+0x30>)
  50889c:	9200      	str	r2, [sp, #0]
  50889e:	4604      	mov	r4, r0
  5088a0:	4615      	mov	r5, r2
  5088a2:	4603      	mov	r3, r0
  5088a4:	4a08      	ldr	r2, [pc, #32]	@ (5088c8 <fw_upgrade_write_mem+0x34>)
  5088a6:	4608      	mov	r0, r1
  5088a8:	47b8      	blx	r7
  5088aa:	4b08      	ldr	r3, [pc, #32]	@ (5088cc <fw_upgrade_write_mem+0x38>)
  5088ac:	4632      	mov	r2, r6
  5088ae:	4629      	mov	r1, r5
  5088b0:	4620      	mov	r0, r4
  5088b2:	4798      	blx	r3
  5088b4:	2100      	movs	r1, #0
  5088b6:	4604      	mov	r4, r0
  5088b8:	4a05      	ldr	r2, [pc, #20]	@ (5088d0 <fw_upgrade_write_mem+0x3c>)
  5088ba:	4608      	mov	r0, r1
  5088bc:	47b8      	blx	r7
  5088be:	4620      	mov	r0, r4
  5088c0:	b003      	add	sp, #12
  5088c2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  5088c4:	000d3259 	.word	0x000d3259
  5088c8:	0050bdf8 	.word	0x0050bdf8
  5088cc:	00506a1f 	.word	0x00506a1f
  5088d0:	0050bd39 	.word	0x0050bd39

005088d4 <wiced_firmware_upgrade_store_to_nv>:
  5088d4:	e92d 47f3 	stmdb	sp!, {r0, r1, r4, r5, r6, r7, r8, r9, sl, lr}
  5088d8:	4d4c      	ldr	r5, [pc, #304]	@ (508a0c <wiced_firmware_upgrade_store_to_nv+0x138>)
  5088da:	6bef      	ldr	r7, [r5, #60]	@ 0x3c
  5088dc:	4604      	mov	r4, r0
  5088de:	460e      	mov	r6, r1
  5088e0:	4690      	mov	r8, r2
  5088e2:	2f00      	cmp	r7, #0
  5088e4:	d14b      	bne.n	50897e <wiced_firmware_upgrade_store_to_nv+0xaa>
  5088e6:	6cab      	ldr	r3, [r5, #72]	@ 0x48
  5088e8:	f8df a124 	ldr.w	sl, [pc, #292]	@ 508a10 <wiced_firmware_upgrade_store_to_nv+0x13c>
  5088ec:	f8df 9124 	ldr.w	r9, [pc, #292]	@ 508a14 <wiced_firmware_upgrade_store_to_nv+0x140>
  5088f0:	2b00      	cmp	r3, #0
  5088f2:	d02f      	beq.n	508954 <wiced_firmware_upgrade_store_to_nv+0x80>
  5088f4:	4b48      	ldr	r3, [pc, #288]	@ (508a18 <wiced_firmware_upgrade_store_to_nv+0x144>)
  5088f6:	4798      	blx	r3
  5088f8:	b168      	cbz	r0, 508916 <wiced_firmware_upgrade_store_to_nv+0x42>
  5088fa:	47d0      	blx	sl
  5088fc:	6b68      	ldr	r0, [r5, #52]	@ 0x34
  5088fe:	f424 73ff 	bic.w	r3, r4, #510	@ 0x1fe
  508902:	f5a0 00a0 	sub.w	r0, r0, #5242880	@ 0x500000
  508906:	f023 0301 	bic.w	r3, r3, #1
  50890a:	f44f 7100 	mov.w	r1, #512	@ 0x200
  50890e:	4418      	add	r0, r3
  508910:	4b42      	ldr	r3, [pc, #264]	@ (508a1c <wiced_firmware_upgrade_store_to_nv+0x148>)
  508912:	4798      	blx	r3
  508914:	47c8      	blx	r9
  508916:	b94c      	cbnz	r4, 50892c <wiced_firmware_upgrade_store_to_nv+0x58>
  508918:	4b41      	ldr	r3, [pc, #260]	@ (508a20 <wiced_firmware_upgrade_store_to_nv+0x14c>)
  50891a:	4842      	ldr	r0, [pc, #264]	@ (508a24 <wiced_firmware_upgrade_store_to_nv+0x150>)
  50891c:	2204      	movs	r2, #4
  50891e:	4631      	mov	r1, r6
  508920:	4798      	blx	r3
  508922:	23ff      	movs	r3, #255	@ 0xff
  508924:	7033      	strb	r3, [r6, #0]
  508926:	7073      	strb	r3, [r6, #1]
  508928:	70b3      	strb	r3, [r6, #2]
  50892a:	70f3      	strb	r3, [r6, #3]
  50892c:	6b6b      	ldr	r3, [r5, #52]	@ 0x34
  50892e:	f5a3 03a0 	sub.w	r3, r3, #5242880	@ 0x500000
  508932:	441c      	add	r4, r3
  508934:	47d0      	blx	sl
  508936:	4b3c      	ldr	r3, [pc, #240]	@ (508a28 <wiced_firmware_upgrade_store_to_nv+0x154>)
  508938:	4642      	mov	r2, r8
  50893a:	4631      	mov	r1, r6
  50893c:	4620      	mov	r0, r4
  50893e:	4798      	blx	r3
  508940:	b9a0      	cbnz	r0, 50896c <wiced_firmware_upgrade_store_to_nv+0x98>
  508942:	6c6b      	ldr	r3, [r5, #68]	@ 0x44
  508944:	4443      	add	r3, r8
  508946:	646b      	str	r3, [r5, #68]	@ 0x44
  508948:	4647      	mov	r7, r8
  50894a:	47c8      	blx	r9
  50894c:	4638      	mov	r0, r7
  50894e:	b002      	add	sp, #8
  508950:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  508954:	f3c0 0308 	ubfx	r3, r0, #0, #9
  508958:	2b00      	cmp	r3, #0
  50895a:	d1e7      	bne.n	50892c <wiced_firmware_upgrade_store_to_nv+0x58>
  50895c:	47d0      	blx	sl
  50895e:	6b68      	ldr	r0, [r5, #52]	@ 0x34
  508960:	f5a0 00a0 	sub.w	r0, r0, #5242880	@ 0x500000
  508964:	f44f 7100 	mov.w	r1, #512	@ 0x200
  508968:	4420      	add	r0, r4
  50896a:	e7d1      	b.n	508910 <wiced_firmware_upgrade_store_to_nv+0x3c>
  50896c:	2100      	movs	r1, #0
  50896e:	4623      	mov	r3, r4
  508970:	4a2e      	ldr	r2, [pc, #184]	@ (508a2c <wiced_firmware_upgrade_store_to_nv+0x158>)
  508972:	4c2f      	ldr	r4, [pc, #188]	@ (508a30 <wiced_firmware_upgrade_store_to_nv+0x15c>)
  508974:	f8cd 8000 	str.w	r8, [sp]
  508978:	4608      	mov	r0, r1
  50897a:	47a0      	blx	r4
  50897c:	e7e5      	b.n	50894a <wiced_firmware_upgrade_store_to_nv+0x76>
  50897e:	2f01      	cmp	r7, #1
  508980:	d113      	bne.n	5089aa <wiced_firmware_upgrade_store_to_nv+0xd6>
  508982:	6b6b      	ldr	r3, [r5, #52]	@ 0x34
  508984:	441c      	add	r4, r3
  508986:	42a3      	cmp	r3, r4
  508988:	d107      	bne.n	50899a <wiced_firmware_upgrade_store_to_nv+0xc6>
  50898a:	4b2a      	ldr	r3, [pc, #168]	@ (508a34 <wiced_firmware_upgrade_store_to_nv+0x160>)
  50898c:	6aaa      	ldr	r2, [r5, #40]	@ 0x28
  50898e:	2102      	movs	r1, #2
  508990:	4638      	mov	r0, r7
  508992:	4798      	blx	r3
  508994:	6aa8      	ldr	r0, [r5, #40]	@ 0x28
  508996:	4b28      	ldr	r3, [pc, #160]	@ (508a38 <wiced_firmware_upgrade_store_to_nv+0x164>)
  508998:	4798      	blx	r3
  50899a:	f3c4 0108 	ubfx	r1, r4, #0, #9
  50899e:	b131      	cbz	r1, 5089ae <wiced_firmware_upgrade_store_to_nv+0xda>
  5089a0:	4a26      	ldr	r2, [pc, #152]	@ (508a3c <wiced_firmware_upgrade_store_to_nv+0x168>)
  5089a2:	2100      	movs	r1, #0
  5089a4:	4608      	mov	r0, r1
  5089a6:	4b22      	ldr	r3, [pc, #136]	@ (508a30 <wiced_firmware_upgrade_store_to_nv+0x15c>)
  5089a8:	4798      	blx	r3
  5089aa:	2700      	movs	r7, #0
  5089ac:	e7ce      	b.n	50894c <wiced_firmware_upgrade_store_to_nv+0x78>
  5089ae:	f5b8 7f00 	cmp.w	r8, #512	@ 0x200
  5089b2:	d901      	bls.n	5089b8 <wiced_firmware_upgrade_store_to_nv+0xe4>
  5089b4:	4a22      	ldr	r2, [pc, #136]	@ (508a40 <wiced_firmware_upgrade_store_to_nv+0x16c>)
  5089b6:	e7f5      	b.n	5089a4 <wiced_firmware_upgrade_store_to_nv+0xd0>
  5089b8:	6aab      	ldr	r3, [r5, #40]	@ 0x28
  5089ba:	4f22      	ldr	r7, [pc, #136]	@ (508a44 <wiced_firmware_upgrade_store_to_nv+0x170>)
  5089bc:	e9cd 6300 	strd	r6, r3, [sp]
  5089c0:	4621      	mov	r1, r4
  5089c2:	4633      	mov	r3, r6
  5089c4:	4642      	mov	r2, r8
  5089c6:	2001      	movs	r0, #1
  5089c8:	47b8      	blx	r7
  5089ca:	4601      	mov	r1, r0
  5089cc:	b908      	cbnz	r0, 5089d2 <wiced_firmware_upgrade_store_to_nv+0xfe>
  5089ce:	4a1e      	ldr	r2, [pc, #120]	@ (508a48 <wiced_firmware_upgrade_store_to_nv+0x174>)
  5089d0:	e7e9      	b.n	5089a6 <wiced_firmware_upgrade_store_to_nv+0xd2>
  5089d2:	6cab      	ldr	r3, [r5, #72]	@ 0x48
  5089d4:	b19b      	cbz	r3, 5089fe <wiced_firmware_upgrade_store_to_nv+0x12a>
  5089d6:	4b10      	ldr	r3, [pc, #64]	@ (508a18 <wiced_firmware_upgrade_store_to_nv+0x144>)
  5089d8:	4620      	mov	r0, r4
  5089da:	4798      	blx	r3
  5089dc:	b128      	cbz	r0, 5089ea <wiced_firmware_upgrade_store_to_nv+0x116>
  5089de:	f424 607f 	bic.w	r0, r4, #4080	@ 0xff0
  5089e2:	f020 000f 	bic.w	r0, r0, #15
  5089e6:	4b19      	ldr	r3, [pc, #100]	@ (508a4c <wiced_firmware_upgrade_store_to_nv+0x178>)
  5089e8:	4798      	blx	r3
  5089ea:	4b19      	ldr	r3, [pc, #100]	@ (508a50 <wiced_firmware_upgrade_store_to_nv+0x17c>)
  5089ec:	4642      	mov	r2, r8
  5089ee:	4631      	mov	r1, r6
  5089f0:	4620      	mov	r0, r4
  5089f2:	4798      	blx	r3
  5089f4:	6c6b      	ldr	r3, [r5, #68]	@ 0x44
  5089f6:	4403      	add	r3, r0
  5089f8:	4607      	mov	r7, r0
  5089fa:	646b      	str	r3, [r5, #68]	@ 0x44
  5089fc:	e7a6      	b.n	50894c <wiced_firmware_upgrade_store_to_nv+0x78>
  5089fe:	f3c4 030b 	ubfx	r3, r4, #0, #12
  508a02:	2b00      	cmp	r3, #0
  508a04:	d1f1      	bne.n	5089ea <wiced_firmware_upgrade_store_to_nv+0x116>
  508a06:	4620      	mov	r0, r4
  508a08:	e7ed      	b.n	5089e6 <wiced_firmware_upgrade_store_to_nv+0x112>
  508a0a:	bf00      	nop
  508a0c:	0021125c 	.word	0x0021125c
  508a10:	00506033 	.word	0x00506033
  508a14:	00506047 	.word	0x00506047
  508a18:	005084f9 	.word	0x005084f9
  508a1c:	000d3a6f 	.word	0x000d3a6f
  508a20:	00006d31 	.word	0x00006d31
  508a24:	0021129c 	.word	0x0021129c
  508a28:	000d3a5d 	.word	0x000d3a5d
  508a2c:	0050be13 	.word	0x0050be13
  508a30:	000d3259 	.word	0x000d3259
  508a34:	00505e95 	.word	0x00505e95
  508a38:	00505edf 	.word	0x00505edf
  508a3c:	0050be33 	.word	0x0050be33
  508a40:	0050be68 	.word	0x0050be68
  508a44:	00505f85 	.word	0x00505f85
  508a48:	0050be9d 	.word	0x0050be9d
  508a4c:	00508741 	.word	0x00508741
  508a50:	00508895 	.word	0x00508895

00508a54 <ECC_Add_>:
  508a54:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  508a58:	4e53      	ldr	r6, [pc, #332]	@ (508ba8 <ECC_Add_+0x154>)
  508a5a:	b087      	sub	sp, #28
  508a5c:	4607      	mov	r7, r0
  508a5e:	2020      	movs	r0, #32
  508a60:	461c      	mov	r4, r3
  508a62:	e9cd 1202 	strd	r1, r2, [sp, #8]
  508a66:	47b0      	blx	r6
  508a68:	4605      	mov	r5, r0
  508a6a:	2020      	movs	r0, #32
  508a6c:	47b0      	blx	r6
  508a6e:	4682      	mov	sl, r0
  508a70:	2020      	movs	r0, #32
  508a72:	47b0      	blx	r6
  508a74:	4683      	mov	fp, r0
  508a76:	2020      	movs	r0, #32
  508a78:	47b0      	blx	r6
  508a7a:	9b02      	ldr	r3, [sp, #8]
  508a7c:	3340      	adds	r3, #64	@ 0x40
  508a7e:	4606      	mov	r6, r0
  508a80:	9301      	str	r3, [sp, #4]
  508a82:	4618      	mov	r0, r3
  508a84:	4621      	mov	r1, r4
  508a86:	4b49      	ldr	r3, [pc, #292]	@ (508bac <ECC_Add_+0x158>)
  508a88:	4798      	blx	r3
  508a8a:	b120      	cbz	r0, 508a96 <ECC_Add_+0x42>
  508a8c:	9903      	ldr	r1, [sp, #12]
  508a8e:	4b48      	ldr	r3, [pc, #288]	@ (508bb0 <ECC_Add_+0x15c>)
  508a90:	4638      	mov	r0, r7
  508a92:	4798      	blx	r3
  508a94:	e037      	b.n	508b06 <ECC_Add_+0xb2>
  508a96:	9b02      	ldr	r3, [sp, #8]
  508a98:	9901      	ldr	r1, [sp, #4]
  508a9a:	f8df 8118 	ldr.w	r8, [pc, #280]	@ 508bb4 <ECC_Add_+0x160>
  508a9e:	f8df 9118 	ldr.w	r9, [pc, #280]	@ 508bb8 <ECC_Add_+0x164>
  508aa2:	3320      	adds	r3, #32
  508aa4:	9304      	str	r3, [sp, #16]
  508aa6:	f107 0340 	add.w	r3, r7, #64	@ 0x40
  508aaa:	9305      	str	r3, [sp, #20]
  508aac:	4622      	mov	r2, r4
  508aae:	4b43      	ldr	r3, [pc, #268]	@ (508bbc <ECC_Add_+0x168>)
  508ab0:	4628      	mov	r0, r5
  508ab2:	4798      	blx	r3
  508ab4:	9901      	ldr	r1, [sp, #4]
  508ab6:	4623      	mov	r3, r4
  508ab8:	462a      	mov	r2, r5
  508aba:	4650      	mov	r0, sl
  508abc:	47c0      	blx	r8
  508abe:	9903      	ldr	r1, [sp, #12]
  508ac0:	4623      	mov	r3, r4
  508ac2:	462a      	mov	r2, r5
  508ac4:	4628      	mov	r0, r5
  508ac6:	47c0      	blx	r8
  508ac8:	9903      	ldr	r1, [sp, #12]
  508aca:	4623      	mov	r3, r4
  508acc:	4652      	mov	r2, sl
  508ace:	3120      	adds	r1, #32
  508ad0:	4650      	mov	r0, sl
  508ad2:	47c0      	blx	r8
  508ad4:	9a02      	ldr	r2, [sp, #8]
  508ad6:	4623      	mov	r3, r4
  508ad8:	4629      	mov	r1, r5
  508ada:	4628      	mov	r0, r5
  508adc:	47c8      	blx	r9
  508ade:	4623      	mov	r3, r4
  508ae0:	4651      	mov	r1, sl
  508ae2:	4650      	mov	r0, sl
  508ae4:	9a04      	ldr	r2, [sp, #16]
  508ae6:	47c8      	blx	r9
  508ae8:	4b30      	ldr	r3, [pc, #192]	@ (508bac <ECC_Add_+0x158>)
  508aea:	4621      	mov	r1, r4
  508aec:	4628      	mov	r0, r5
  508aee:	4798      	blx	r3
  508af0:	b1d0      	cbz	r0, 508b28 <ECC_Add_+0xd4>
  508af2:	4b2e      	ldr	r3, [pc, #184]	@ (508bac <ECC_Add_+0x158>)
  508af4:	4621      	mov	r1, r4
  508af6:	4650      	mov	r0, sl
  508af8:	4798      	blx	r3
  508afa:	b188      	cbz	r0, 508b20 <ECC_Add_+0xcc>
  508afc:	9903      	ldr	r1, [sp, #12]
  508afe:	4b30      	ldr	r3, [pc, #192]	@ (508bc0 <ECC_Add_+0x16c>)
  508b00:	4622      	mov	r2, r4
  508b02:	4638      	mov	r0, r7
  508b04:	4798      	blx	r3
  508b06:	4c2f      	ldr	r4, [pc, #188]	@ (508bc4 <ECC_Add_+0x170>)
  508b08:	4628      	mov	r0, r5
  508b0a:	47a0      	blx	r4
  508b0c:	4650      	mov	r0, sl
  508b0e:	47a0      	blx	r4
  508b10:	4658      	mov	r0, fp
  508b12:	47a0      	blx	r4
  508b14:	4630      	mov	r0, r6
  508b16:	4623      	mov	r3, r4
  508b18:	b007      	add	sp, #28
  508b1a:	e8bd 4ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  508b1e:	4718      	bx	r3
  508b20:	9805      	ldr	r0, [sp, #20]
  508b22:	4b29      	ldr	r3, [pc, #164]	@ (508bc8 <ECC_Add_+0x174>)
  508b24:	4621      	mov	r1, r4
  508b26:	e7b4      	b.n	508a92 <ECC_Add_+0x3e>
  508b28:	9901      	ldr	r1, [sp, #4]
  508b2a:	4623      	mov	r3, r4
  508b2c:	462a      	mov	r2, r5
  508b2e:	f107 0040 	add.w	r0, r7, #64	@ 0x40
  508b32:	47c0      	blx	r8
  508b34:	4622      	mov	r2, r4
  508b36:	4629      	mov	r1, r5
  508b38:	4630      	mov	r0, r6
  508b3a:	4b20      	ldr	r3, [pc, #128]	@ (508bbc <ECC_Add_+0x168>)
  508b3c:	4798      	blx	r3
  508b3e:	4623      	mov	r3, r4
  508b40:	462a      	mov	r2, r5
  508b42:	4631      	mov	r1, r6
  508b44:	4658      	mov	r0, fp
  508b46:	47c0      	blx	r8
  508b48:	9a02      	ldr	r2, [sp, #8]
  508b4a:	4623      	mov	r3, r4
  508b4c:	4631      	mov	r1, r6
  508b4e:	4630      	mov	r0, r6
  508b50:	47c0      	blx	r8
  508b52:	4622      	mov	r2, r4
  508b54:	4631      	mov	r1, r6
  508b56:	4628      	mov	r0, r5
  508b58:	4b1c      	ldr	r3, [pc, #112]	@ (508bcc <ECC_Add_+0x178>)
  508b5a:	4798      	blx	r3
  508b5c:	4622      	mov	r2, r4
  508b5e:	4651      	mov	r1, sl
  508b60:	4638      	mov	r0, r7
  508b62:	4b16      	ldr	r3, [pc, #88]	@ (508bbc <ECC_Add_+0x168>)
  508b64:	4798      	blx	r3
  508b66:	4623      	mov	r3, r4
  508b68:	462a      	mov	r2, r5
  508b6a:	4639      	mov	r1, r7
  508b6c:	4638      	mov	r0, r7
  508b6e:	47c8      	blx	r9
  508b70:	4623      	mov	r3, r4
  508b72:	465a      	mov	r2, fp
  508b74:	4639      	mov	r1, r7
  508b76:	4638      	mov	r0, r7
  508b78:	47c8      	blx	r9
  508b7a:	4623      	mov	r3, r4
  508b7c:	463a      	mov	r2, r7
  508b7e:	4631      	mov	r1, r6
  508b80:	4630      	mov	r0, r6
  508b82:	47c8      	blx	r9
  508b84:	4623      	mov	r3, r4
  508b86:	4652      	mov	r2, sl
  508b88:	4631      	mov	r1, r6
  508b8a:	4630      	mov	r0, r6
  508b8c:	47c0      	blx	r8
  508b8e:	9a04      	ldr	r2, [sp, #16]
  508b90:	4623      	mov	r3, r4
  508b92:	4659      	mov	r1, fp
  508b94:	4658      	mov	r0, fp
  508b96:	47c0      	blx	r8
  508b98:	4623      	mov	r3, r4
  508b9a:	465a      	mov	r2, fp
  508b9c:	4631      	mov	r1, r6
  508b9e:	f107 0020 	add.w	r0, r7, #32
  508ba2:	47c8      	blx	r9
  508ba4:	e7af      	b.n	508b06 <ECC_Add_+0xb2>
  508ba6:	bf00      	nop
  508ba8:	00050d61 	.word	0x00050d61
  508bac:	00067e2f 	.word	0x00067e2f
  508bb0:	000b6edf 	.word	0x000b6edf
  508bb4:	00067eed 	.word	0x00067eed
  508bb8:	00067f23 	.word	0x00067f23
  508bbc:	00067eff 	.word	0x00067eff
  508bc0:	000b6ee5 	.word	0x000b6ee5
  508bc4:	00050d65 	.word	0x00050d65
  508bc8:	00067dbd 	.word	0x00067dbd
  508bcc:	00067ec9 	.word	0x00067ec9

00508bd0 <MP_Mult>:
  508bd0:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  508bd4:	461d      	mov	r5, r3
  508bd6:	4607      	mov	r7, r0
  508bd8:	4691      	mov	r9, r2
  508bda:	4688      	mov	r8, r1
  508bdc:	4619      	mov	r1, r3
  508bde:	4b13      	ldr	r3, [pc, #76]	@ (508c2c <MP_Mult+0x5c>)
  508be0:	4798      	blx	r3
  508be2:	2600      	movs	r6, #0
  508be4:	eb07 0c85 	add.w	ip, r7, r5, lsl #2
  508be8:	eb09 0e85 	add.w	lr, r9, r5, lsl #2
  508bec:	42ae      	cmp	r6, r5
  508bee:	d101      	bne.n	508bf4 <MP_Mult+0x24>
  508bf0:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  508bf4:	eb07 0086 	add.w	r0, r7, r6, lsl #2
  508bf8:	4649      	mov	r1, r9
  508bfa:	2400      	movs	r4, #0
  508bfc:	f851 2b04 	ldr.w	r2, [r1], #4
  508c00:	f858 3026 	ldr.w	r3, [r8, r6, lsl #2]
  508c04:	fb02 fa03 	mul.w	sl, r2, r3
  508c08:	fba2 2303 	umull	r2, r3, r2, r3
  508c0c:	6802      	ldr	r2, [r0, #0]
  508c0e:	eb1a 0404 	adds.w	r4, sl, r4
  508c12:	f143 0300 	adc.w	r3, r3, #0
  508c16:	1912      	adds	r2, r2, r4
  508c18:	f143 0400 	adc.w	r4, r3, #0
  508c1c:	458e      	cmp	lr, r1
  508c1e:	f840 2b04 	str.w	r2, [r0], #4
  508c22:	d1eb      	bne.n	508bfc <MP_Mult+0x2c>
  508c24:	f84c 4b04 	str.w	r4, [ip], #4
  508c28:	3601      	adds	r6, #1
  508c2a:	e7df      	b.n	508bec <MP_Mult+0x1c>
  508c2c:	00067dbd 	.word	0x00067dbd

00508c30 <MP_LAdd>:
  508c30:	b5f0      	push	{r4, r5, r6, r7, lr}
  508c32:	4607      	mov	r7, r0
  508c34:	2000      	movs	r0, #0
  508c36:	005b      	lsls	r3, r3, #1
  508c38:	4604      	mov	r4, r0
  508c3a:	42a3      	cmp	r3, r4
  508c3c:	d800      	bhi.n	508c40 <MP_LAdd+0x10>
  508c3e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  508c40:	f851 5024 	ldr.w	r5, [r1, r4, lsl #2]
  508c44:	f852 6024 	ldr.w	r6, [r2, r4, lsl #2]
  508c48:	182d      	adds	r5, r5, r0
  508c4a:	bf2c      	ite	cs
  508c4c:	2001      	movcs	r0, #1
  508c4e:	2000      	movcc	r0, #0
  508c50:	1976      	adds	r6, r6, r5
  508c52:	f847 6024 	str.w	r6, [r7, r4, lsl #2]
  508c56:	bf28      	it	cs
  508c58:	f040 0001 	orrcs.w	r0, r0, #1
  508c5c:	3401      	adds	r4, #1
  508c5e:	e7ec      	b.n	508c3a <MP_LAdd+0xa>

00508c60 <MP_MontReduction>:
  508c60:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  508c64:	4d26      	ldr	r5, [pc, #152]	@ (508d00 <MP_MontReduction+0xa0>)
  508c66:	4604      	mov	r4, r0
  508c68:	2040      	movs	r0, #64	@ 0x40
  508c6a:	4688      	mov	r8, r1
  508c6c:	4616      	mov	r6, r2
  508c6e:	47a8      	blx	r5
  508c70:	4607      	mov	r7, r0
  508c72:	2040      	movs	r0, #64	@ 0x40
  508c74:	47a8      	blx	r5
  508c76:	4605      	mov	r5, r0
  508c78:	b107      	cbz	r7, 508c7c <MP_MontReduction+0x1c>
  508c7a:	b930      	cbnz	r0, 508c8a <MP_MontReduction+0x2a>
  508c7c:	2100      	movs	r1, #0
  508c7e:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  508c82:	4a20      	ldr	r2, [pc, #128]	@ (508d04 <MP_MontReduction+0xa4>)
  508c84:	4b20      	ldr	r3, [pc, #128]	@ (508d08 <MP_MontReduction+0xa8>)
  508c86:	4608      	mov	r0, r1
  508c88:	4718      	bx	r3
  508c8a:	4641      	mov	r1, r8
  508c8c:	f8df 907c 	ldr.w	r9, [pc, #124]	@ 508d0c <MP_MontReduction+0xac>
  508c90:	f8df a07c 	ldr.w	sl, [pc, #124]	@ 508d10 <MP_MontReduction+0xb0>
  508c94:	2220      	movs	r2, #32
  508c96:	4620      	mov	r0, r4
  508c98:	47c8      	blx	r9
  508c9a:	4633      	mov	r3, r6
  508c9c:	4a1d      	ldr	r2, [pc, #116]	@ (508d14 <MP_MontReduction+0xb4>)
  508c9e:	4621      	mov	r1, r4
  508ca0:	4628      	mov	r0, r5
  508ca2:	47d0      	blx	sl
  508ca4:	2220      	movs	r2, #32
  508ca6:	4629      	mov	r1, r5
  508ca8:	4620      	mov	r0, r4
  508caa:	47c8      	blx	r9
  508cac:	4a1a      	ldr	r2, [pc, #104]	@ (508d18 <MP_MontReduction+0xb8>)
  508cae:	4633      	mov	r3, r6
  508cb0:	4621      	mov	r1, r4
  508cb2:	4628      	mov	r0, r5
  508cb4:	47d0      	blx	sl
  508cb6:	4641      	mov	r1, r8
  508cb8:	462a      	mov	r2, r5
  508cba:	f8df 8060 	ldr.w	r8, [pc, #96]	@ 508d1c <MP_MontReduction+0xbc>
  508cbe:	4633      	mov	r3, r6
  508cc0:	4638      	mov	r0, r7
  508cc2:	47c0      	blx	r8
  508cc4:	2220      	movs	r2, #32
  508cc6:	4680      	mov	r8, r0
  508cc8:	18b9      	adds	r1, r7, r2
  508cca:	4620      	mov	r0, r4
  508ccc:	47c8      	blx	r9
  508cce:	f1b8 0f00 	cmp.w	r8, #0
  508cd2:	d00d      	beq.n	508cf0 <MP_MontReduction+0x90>
  508cd4:	4621      	mov	r1, r4
  508cd6:	4620      	mov	r0, r4
  508cd8:	4a0f      	ldr	r2, [pc, #60]	@ (508d18 <MP_MontReduction+0xb8>)
  508cda:	4c11      	ldr	r4, [pc, #68]	@ (508d20 <MP_MontReduction+0xc0>)
  508cdc:	4633      	mov	r3, r6
  508cde:	47a0      	blx	r4
  508ce0:	4c10      	ldr	r4, [pc, #64]	@ (508d24 <MP_MontReduction+0xc4>)
  508ce2:	4638      	mov	r0, r7
  508ce4:	47a0      	blx	r4
  508ce6:	4628      	mov	r0, r5
  508ce8:	4623      	mov	r3, r4
  508cea:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  508cee:	4718      	bx	r3
  508cf0:	4909      	ldr	r1, [pc, #36]	@ (508d18 <MP_MontReduction+0xb8>)
  508cf2:	4b0d      	ldr	r3, [pc, #52]	@ (508d28 <MP_MontReduction+0xc8>)
  508cf4:	4632      	mov	r2, r6
  508cf6:	4620      	mov	r0, r4
  508cf8:	4798      	blx	r3
  508cfa:	2800      	cmp	r0, #0
  508cfc:	dcea      	bgt.n	508cd4 <MP_MontReduction+0x74>
  508cfe:	e7ef      	b.n	508ce0 <MP_MontReduction+0x80>
  508d00:	00050d61 	.word	0x00050d61
  508d04:	0050beb1 	.word	0x0050beb1
  508d08:	000d3259 	.word	0x000d3259
  508d0c:	00006d31 	.word	0x00006d31
  508d10:	00508bd1 	.word	0x00508bd1
  508d14:	002100d4 	.word	0x002100d4
  508d18:	002100f4 	.word	0x002100f4
  508d1c:	00508c31 	.word	0x00508c31
  508d20:	00067eaf 	.word	0x00067eaf
  508d24:	00050d65 	.word	0x00050d65
  508d28:	00067dfb 	.word	0x00067dfb

00508d2c <MP_InvMod_>:
  508d2c:	e92d 4ff7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, fp, lr}
  508d30:	4c5f      	ldr	r4, [pc, #380]	@ (508eb0 <MP_InvMod_+0x184>)
  508d32:	9000      	str	r0, [sp, #0]
  508d34:	2020      	movs	r0, #32
  508d36:	4688      	mov	r8, r1
  508d38:	4691      	mov	r9, r2
  508d3a:	461d      	mov	r5, r3
  508d3c:	47a0      	blx	r4
  508d3e:	4607      	mov	r7, r0
  508d40:	2024      	movs	r0, #36	@ 0x24
  508d42:	47a0      	blx	r4
  508d44:	4606      	mov	r6, r0
  508d46:	2024      	movs	r0, #36	@ 0x24
  508d48:	47a0      	blx	r4
  508d4a:	4604      	mov	r4, r0
  508d4c:	b10f      	cbz	r7, 508d52 <MP_InvMod_+0x26>
  508d4e:	b106      	cbz	r6, 508d52 <MP_InvMod_+0x26>
  508d50:	b938      	cbnz	r0, 508d62 <MP_InvMod_+0x36>
  508d52:	2100      	movs	r1, #0
  508d54:	4a57      	ldr	r2, [pc, #348]	@ (508eb4 <MP_InvMod_+0x188>)
  508d56:	4b58      	ldr	r3, [pc, #352]	@ (508eb8 <MP_InvMod_+0x18c>)
  508d58:	4608      	mov	r0, r1
  508d5a:	b003      	add	sp, #12
  508d5c:	e8bd 4ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  508d60:	4718      	bx	r3
  508d62:	f8df a158 	ldr.w	sl, [pc, #344]	@ 508ebc <MP_InvMod_+0x190>
  508d66:	f8df b158 	ldr.w	fp, [pc, #344]	@ 508ec0 <MP_InvMod_+0x194>
  508d6a:	462a      	mov	r2, r5
  508d6c:	4649      	mov	r1, r9
  508d6e:	4638      	mov	r0, r7
  508d70:	47d0      	blx	sl
  508d72:	4629      	mov	r1, r5
  508d74:	4630      	mov	r0, r6
  508d76:	47d8      	blx	fp
  508d78:	4629      	mov	r1, r5
  508d7a:	4620      	mov	r0, r4
  508d7c:	47d8      	blx	fp
  508d7e:	2301      	movs	r3, #1
  508d80:	f8cd a004 	str.w	sl, [sp, #4]
  508d84:	f8df a13c 	ldr.w	sl, [pc, #316]	@ 508ec4 <MP_InvMod_+0x198>
  508d88:	6033      	str	r3, [r6, #0]
  508d8a:	4b4f      	ldr	r3, [pc, #316]	@ (508ec8 <MP_InvMod_+0x19c>)
  508d8c:	4629      	mov	r1, r5
  508d8e:	4640      	mov	r0, r8
  508d90:	4798      	blx	r3
  508d92:	2800      	cmp	r0, #0
  508d94:	d16d      	bne.n	508e72 <MP_InvMod_+0x146>
  508d96:	f8df b134 	ldr.w	fp, [pc, #308]	@ 508ecc <MP_InvMod_+0x1a0>
  508d9a:	e00a      	b.n	508db2 <MP_InvMod_+0x86>
  508d9c:	4640      	mov	r0, r8
  508d9e:	462a      	mov	r2, r5
  508da0:	4641      	mov	r1, r8
  508da2:	47d0      	blx	sl
  508da4:	6833      	ldr	r3, [r6, #0]
  508da6:	07d8      	lsls	r0, r3, #31
  508da8:	d429      	bmi.n	508dfe <MP_InvMod_+0xd2>
  508daa:	462a      	mov	r2, r5
  508dac:	4631      	mov	r1, r6
  508dae:	4630      	mov	r0, r6
  508db0:	47d0      	blx	sl
  508db2:	f8d8 3000 	ldr.w	r3, [r8]
  508db6:	07d9      	lsls	r1, r3, #31
  508db8:	d5f0      	bpl.n	508d9c <MP_InvMod_+0x70>
  508dba:	f8df b110 	ldr.w	fp, [pc, #272]	@ 508ecc <MP_InvMod_+0x1a0>
  508dbe:	683b      	ldr	r3, [r7, #0]
  508dc0:	07db      	lsls	r3, r3, #31
  508dc2:	462a      	mov	r2, r5
  508dc4:	4639      	mov	r1, r7
  508dc6:	d52a      	bpl.n	508e1e <MP_InvMod_+0xf2>
  508dc8:	4b41      	ldr	r3, [pc, #260]	@ (508ed0 <MP_InvMod_+0x1a4>)
  508dca:	f8df b108 	ldr.w	fp, [pc, #264]	@ 508ed4 <MP_InvMod_+0x1a8>
  508dce:	4640      	mov	r0, r8
  508dd0:	4798      	blx	r3
  508dd2:	2800      	cmp	r0, #0
  508dd4:	462b      	mov	r3, r5
  508dd6:	db3c      	blt.n	508e52 <MP_InvMod_+0x126>
  508dd8:	463a      	mov	r2, r7
  508dda:	4641      	mov	r1, r8
  508ddc:	4640      	mov	r0, r8
  508dde:	47d8      	blx	fp
  508de0:	462b      	mov	r3, r5
  508de2:	4622      	mov	r2, r4
  508de4:	4631      	mov	r1, r6
  508de6:	4630      	mov	r0, r6
  508de8:	47d8      	blx	fp
  508dea:	2800      	cmp	r0, #0
  508dec:	d0cd      	beq.n	508d8a <MP_InvMod_+0x5e>
  508dee:	462b      	mov	r3, r5
  508df0:	464a      	mov	r2, r9
  508df2:	4631      	mov	r1, r6
  508df4:	4630      	mov	r0, r6
  508df6:	f8df b0d4 	ldr.w	fp, [pc, #212]	@ 508ecc <MP_InvMod_+0x1a0>
  508dfa:	47d8      	blx	fp
  508dfc:	e7c5      	b.n	508d8a <MP_InvMod_+0x5e>
  508dfe:	462b      	mov	r3, r5
  508e00:	464a      	mov	r2, r9
  508e02:	4631      	mov	r1, r6
  508e04:	4630      	mov	r0, r6
  508e06:	47d8      	blx	fp
  508e08:	462a      	mov	r2, r5
  508e0a:	6230      	str	r0, [r6, #32]
  508e0c:	4631      	mov	r1, r6
  508e0e:	4630      	mov	r0, r6
  508e10:	47d0      	blx	sl
  508e12:	e9d6 3207 	ldrd	r3, r2, [r6, #28]
  508e16:	ea43 73c2 	orr.w	r3, r3, r2, lsl #31
  508e1a:	61f3      	str	r3, [r6, #28]
  508e1c:	e7c9      	b.n	508db2 <MP_InvMod_+0x86>
  508e1e:	4638      	mov	r0, r7
  508e20:	47d0      	blx	sl
  508e22:	6823      	ldr	r3, [r4, #0]
  508e24:	07da      	lsls	r2, r3, #31
  508e26:	d404      	bmi.n	508e32 <MP_InvMod_+0x106>
  508e28:	462a      	mov	r2, r5
  508e2a:	4621      	mov	r1, r4
  508e2c:	4620      	mov	r0, r4
  508e2e:	47d0      	blx	sl
  508e30:	e7c5      	b.n	508dbe <MP_InvMod_+0x92>
  508e32:	462b      	mov	r3, r5
  508e34:	464a      	mov	r2, r9
  508e36:	4621      	mov	r1, r4
  508e38:	4620      	mov	r0, r4
  508e3a:	47d8      	blx	fp
  508e3c:	462a      	mov	r2, r5
  508e3e:	6220      	str	r0, [r4, #32]
  508e40:	4621      	mov	r1, r4
  508e42:	4620      	mov	r0, r4
  508e44:	47d0      	blx	sl
  508e46:	e9d4 3207 	ldrd	r3, r2, [r4, #28]
  508e4a:	ea43 73c2 	orr.w	r3, r3, r2, lsl #31
  508e4e:	61e3      	str	r3, [r4, #28]
  508e50:	e7b5      	b.n	508dbe <MP_InvMod_+0x92>
  508e52:	4642      	mov	r2, r8
  508e54:	4639      	mov	r1, r7
  508e56:	4638      	mov	r0, r7
  508e58:	47d8      	blx	fp
  508e5a:	462b      	mov	r3, r5
  508e5c:	4632      	mov	r2, r6
  508e5e:	4621      	mov	r1, r4
  508e60:	4620      	mov	r0, r4
  508e62:	47d8      	blx	fp
  508e64:	2800      	cmp	r0, #0
  508e66:	d090      	beq.n	508d8a <MP_InvMod_+0x5e>
  508e68:	462b      	mov	r3, r5
  508e6a:	464a      	mov	r2, r9
  508e6c:	4621      	mov	r1, r4
  508e6e:	4620      	mov	r0, r4
  508e70:	e7c1      	b.n	508df6 <MP_InvMod_+0xca>
  508e72:	4b17      	ldr	r3, [pc, #92]	@ (508ed0 <MP_InvMod_+0x1a4>)
  508e74:	462a      	mov	r2, r5
  508e76:	4649      	mov	r1, r9
  508e78:	4620      	mov	r0, r4
  508e7a:	4798      	blx	r3
  508e7c:	2800      	cmp	r0, #0
  508e7e:	db10      	blt.n	508ea2 <MP_InvMod_+0x176>
  508e80:	462b      	mov	r3, r5
  508e82:	9800      	ldr	r0, [sp, #0]
  508e84:	4d13      	ldr	r5, [pc, #76]	@ (508ed4 <MP_InvMod_+0x1a8>)
  508e86:	464a      	mov	r2, r9
  508e88:	4621      	mov	r1, r4
  508e8a:	47a8      	blx	r5
  508e8c:	4d12      	ldr	r5, [pc, #72]	@ (508ed8 <MP_InvMod_+0x1ac>)
  508e8e:	4638      	mov	r0, r7
  508e90:	47a8      	blx	r5
  508e92:	4630      	mov	r0, r6
  508e94:	47a8      	blx	r5
  508e96:	4620      	mov	r0, r4
  508e98:	462b      	mov	r3, r5
  508e9a:	b003      	add	sp, #12
  508e9c:	e8bd 4ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  508ea0:	4718      	bx	r3
  508ea2:	e9dd 0300 	ldrd	r0, r3, [sp]
  508ea6:	462a      	mov	r2, r5
  508ea8:	4621      	mov	r1, r4
  508eaa:	4798      	blx	r3
  508eac:	e7ee      	b.n	508e8c <MP_InvMod_+0x160>
  508eae:	bf00      	nop
  508eb0:	00050d61 	.word	0x00050d61
  508eb4:	0050beb1 	.word	0x0050beb1
  508eb8:	000d3259 	.word	0x000d3259
  508ebc:	00067dd7 	.word	0x00067dd7
  508ec0:	00067dbd 	.word	0x00067dbd
  508ec4:	00067edb 	.word	0x00067edb
  508ec8:	00067e2f 	.word	0x00067e2f
  508ecc:	00067e95 	.word	0x00067e95
  508ed0:	00067dfb 	.word	0x00067dfb
  508ed4:	00067eaf 	.word	0x00067eaf
  508ed8:	00050d65 	.word	0x00050d65

00508edc <MP_MultMont>:
  508edc:	b570      	push	{r4, r5, r6, lr}
  508ede:	b090      	sub	sp, #64	@ 0x40
  508ee0:	461d      	mov	r5, r3
  508ee2:	4604      	mov	r4, r0
  508ee4:	4e04      	ldr	r6, [pc, #16]	@ (508ef8 <MP_MultMont+0x1c>)
  508ee6:	4668      	mov	r0, sp
  508ee8:	47b0      	blx	r6
  508eea:	4b04      	ldr	r3, [pc, #16]	@ (508efc <MP_MultMont+0x20>)
  508eec:	462a      	mov	r2, r5
  508eee:	4669      	mov	r1, sp
  508ef0:	4620      	mov	r0, r4
  508ef2:	4798      	blx	r3
  508ef4:	b010      	add	sp, #64	@ 0x40
  508ef6:	bd70      	pop	{r4, r5, r6, pc}
  508ef8:	00508bd1 	.word	0x00508bd1
  508efc:	00508c61 	.word	0x00508c61

00508f00 <ecdsa_verify_>:
  508f00:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  508f04:	b095      	sub	sp, #84	@ 0x54
  508f06:	4b98      	ldr	r3, [pc, #608]	@ (509168 <ecdsa_verify_+0x268>)
  508f08:	9203      	str	r2, [sp, #12]
  508f0a:	460d      	mov	r5, r1
  508f0c:	2240      	movs	r2, #64	@ 0x40
  508f0e:	2100      	movs	r1, #0
  508f10:	4682      	mov	sl, r0
  508f12:	a804      	add	r0, sp, #16
  508f14:	4798      	blx	r3
  508f16:	4629      	mov	r1, r5
  508f18:	4b94      	ldr	r3, [pc, #592]	@ (50916c <ecdsa_verify_+0x26c>)
  508f1a:	2240      	movs	r2, #64	@ 0x40
  508f1c:	a804      	add	r0, sp, #16
  508f1e:	4798      	blx	r3
  508f20:	4601      	mov	r1, r0
  508f22:	b940      	cbnz	r0, 508f36 <ecdsa_verify_+0x36>
  508f24:	4a92      	ldr	r2, [pc, #584]	@ (509170 <ecdsa_verify_+0x270>)
  508f26:	4b93      	ldr	r3, [pc, #588]	@ (509174 <ecdsa_verify_+0x274>)
  508f28:	4798      	blx	r3
  508f2a:	f04f 0a00 	mov.w	sl, #0
  508f2e:	4650      	mov	r0, sl
  508f30:	b015      	add	sp, #84	@ 0x54
  508f32:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
  508f36:	f8df b240 	ldr.w	fp, [pc, #576]	@ 509178 <ecdsa_verify_+0x278>
  508f3a:	2060      	movs	r0, #96	@ 0x60
  508f3c:	47d8      	blx	fp
  508f3e:	4607      	mov	r7, r0
  508f40:	2060      	movs	r0, #96	@ 0x60
  508f42:	47d8      	blx	fp
  508f44:	9001      	str	r0, [sp, #4]
  508f46:	2020      	movs	r0, #32
  508f48:	47d8      	blx	fp
  508f4a:	9000      	str	r0, [sp, #0]
  508f4c:	2020      	movs	r0, #32
  508f4e:	47d8      	blx	fp
  508f50:	4606      	mov	r6, r0
  508f52:	2020      	movs	r0, #32
  508f54:	47d8      	blx	fp
  508f56:	9002      	str	r0, [sp, #8]
  508f58:	2020      	movs	r0, #32
  508f5a:	47d8      	blx	fp
  508f5c:	4681      	mov	r9, r0
  508f5e:	2020      	movs	r0, #32
  508f60:	47d8      	blx	fp
  508f62:	4680      	mov	r8, r0
  508f64:	2020      	movs	r0, #32
  508f66:	47d8      	blx	fp
  508f68:	4604      	mov	r4, r0
  508f6a:	2020      	movs	r0, #32
  508f6c:	47d8      	blx	fp
  508f6e:	4683      	mov	fp, r0
  508f70:	b197      	cbz	r7, 508f98 <ecdsa_verify_+0x98>
  508f72:	9b01      	ldr	r3, [sp, #4]
  508f74:	b16b      	cbz	r3, 508f92 <ecdsa_verify_+0x92>
  508f76:	9b00      	ldr	r3, [sp, #0]
  508f78:	b15b      	cbz	r3, 508f92 <ecdsa_verify_+0x92>
  508f7a:	b156      	cbz	r6, 508f92 <ecdsa_verify_+0x92>
  508f7c:	9b02      	ldr	r3, [sp, #8]
  508f7e:	b143      	cbz	r3, 508f92 <ecdsa_verify_+0x92>
  508f80:	f1b9 0f00 	cmp.w	r9, #0
  508f84:	d005      	beq.n	508f92 <ecdsa_verify_+0x92>
  508f86:	f1b8 0f00 	cmp.w	r8, #0
  508f8a:	d002      	beq.n	508f92 <ecdsa_verify_+0x92>
  508f8c:	b10c      	cbz	r4, 508f92 <ecdsa_verify_+0x92>
  508f8e:	2800      	cmp	r0, #0
  508f90:	d12f      	bne.n	508ff2 <ecdsa_verify_+0xf2>
  508f92:	4b7a      	ldr	r3, [pc, #488]	@ (50917c <ecdsa_verify_+0x27c>)
  508f94:	4638      	mov	r0, r7
  508f96:	4798      	blx	r3
  508f98:	9b01      	ldr	r3, [sp, #4]
  508f9a:	b113      	cbz	r3, 508fa2 <ecdsa_verify_+0xa2>
  508f9c:	4618      	mov	r0, r3
  508f9e:	4b77      	ldr	r3, [pc, #476]	@ (50917c <ecdsa_verify_+0x27c>)
  508fa0:	4798      	blx	r3
  508fa2:	9b00      	ldr	r3, [sp, #0]
  508fa4:	b113      	cbz	r3, 508fac <ecdsa_verify_+0xac>
  508fa6:	4618      	mov	r0, r3
  508fa8:	4b74      	ldr	r3, [pc, #464]	@ (50917c <ecdsa_verify_+0x27c>)
  508faa:	4798      	blx	r3
  508fac:	b116      	cbz	r6, 508fb4 <ecdsa_verify_+0xb4>
  508fae:	4b73      	ldr	r3, [pc, #460]	@ (50917c <ecdsa_verify_+0x27c>)
  508fb0:	4630      	mov	r0, r6
  508fb2:	4798      	blx	r3
  508fb4:	9b02      	ldr	r3, [sp, #8]
  508fb6:	b113      	cbz	r3, 508fbe <ecdsa_verify_+0xbe>
  508fb8:	4618      	mov	r0, r3
  508fba:	4b70      	ldr	r3, [pc, #448]	@ (50917c <ecdsa_verify_+0x27c>)
  508fbc:	4798      	blx	r3
  508fbe:	f1b9 0f00 	cmp.w	r9, #0
  508fc2:	d002      	beq.n	508fca <ecdsa_verify_+0xca>
  508fc4:	4b6d      	ldr	r3, [pc, #436]	@ (50917c <ecdsa_verify_+0x27c>)
  508fc6:	4648      	mov	r0, r9
  508fc8:	4798      	blx	r3
  508fca:	f1b8 0f00 	cmp.w	r8, #0
  508fce:	d002      	beq.n	508fd6 <ecdsa_verify_+0xd6>
  508fd0:	4b6a      	ldr	r3, [pc, #424]	@ (50917c <ecdsa_verify_+0x27c>)
  508fd2:	4640      	mov	r0, r8
  508fd4:	4798      	blx	r3
  508fd6:	b114      	cbz	r4, 508fde <ecdsa_verify_+0xde>
  508fd8:	4b68      	ldr	r3, [pc, #416]	@ (50917c <ecdsa_verify_+0x27c>)
  508fda:	4620      	mov	r0, r4
  508fdc:	4798      	blx	r3
  508fde:	f1bb 0f00 	cmp.w	fp, #0
  508fe2:	d002      	beq.n	508fea <ecdsa_verify_+0xea>
  508fe4:	4b65      	ldr	r3, [pc, #404]	@ (50917c <ecdsa_verify_+0x27c>)
  508fe6:	4658      	mov	r0, fp
  508fe8:	4798      	blx	r3
  508fea:	2100      	movs	r1, #0
  508fec:	4a64      	ldr	r2, [pc, #400]	@ (509180 <ecdsa_verify_+0x280>)
  508fee:	4608      	mov	r0, r1
  508ff0:	e799      	b.n	508f26 <ecdsa_verify_+0x26>
  508ff2:	9b00      	ldr	r3, [sp, #0]
  508ff4:	f103 0220 	add.w	r2, r3, #32
  508ff8:	9b02      	ldr	r3, [sp, #8]
  508ffa:	f106 0120 	add.w	r1, r6, #32
  508ffe:	f103 0c20 	add.w	ip, r3, #32
  509002:	f89a 0001 	ldrb.w	r0, [sl, #1]
  509006:	f89a 3000 	ldrb.w	r3, [sl]
  50900a:	0400      	lsls	r0, r0, #16
  50900c:	ea40 6003 	orr.w	r0, r0, r3, lsl #24
  509010:	f89a 3003 	ldrb.w	r3, [sl, #3]
  509014:	4303      	orrs	r3, r0
  509016:	f89a 0002 	ldrb.w	r0, [sl, #2]
  50901a:	ea43 2300 	orr.w	r3, r3, r0, lsl #8
  50901e:	f842 3d04 	str.w	r3, [r2, #-4]!
  509022:	7868      	ldrb	r0, [r5, #1]
  509024:	782b      	ldrb	r3, [r5, #0]
  509026:	0400      	lsls	r0, r0, #16
  509028:	ea40 6003 	orr.w	r0, r0, r3, lsl #24
  50902c:	78eb      	ldrb	r3, [r5, #3]
  50902e:	4303      	orrs	r3, r0
  509030:	78a8      	ldrb	r0, [r5, #2]
  509032:	ea43 2300 	orr.w	r3, r3, r0, lsl #8
  509036:	f841 3d04 	str.w	r3, [r1, #-4]!
  50903a:	f895 0021 	ldrb.w	r0, [r5, #33]	@ 0x21
  50903e:	f895 3020 	ldrb.w	r3, [r5, #32]
  509042:	0400      	lsls	r0, r0, #16
  509044:	ea40 6003 	orr.w	r0, r0, r3, lsl #24
  509048:	f895 3023 	ldrb.w	r3, [r5, #35]	@ 0x23
  50904c:	4303      	orrs	r3, r0
  50904e:	f895 0022 	ldrb.w	r0, [r5, #34]	@ 0x22
  509052:	ea43 2300 	orr.w	r3, r3, r0, lsl #8
  509056:	f84c 3d04 	str.w	r3, [ip, #-4]!
  50905a:	9b00      	ldr	r3, [sp, #0]
  50905c:	4293      	cmp	r3, r2
  50905e:	f10a 0a04 	add.w	sl, sl, #4
  509062:	f105 0504 	add.w	r5, r5, #4
  509066:	d1cc      	bne.n	509002 <ecdsa_verify_+0x102>
  509068:	4a46      	ldr	r2, [pc, #280]	@ (509184 <ecdsa_verify_+0x284>)
  50906a:	9902      	ldr	r1, [sp, #8]
  50906c:	f8df a118 	ldr.w	sl, [pc, #280]	@ 509188 <ecdsa_verify_+0x288>
  509070:	4d46      	ldr	r5, [pc, #280]	@ (50918c <ecdsa_verify_+0x28c>)
  509072:	2308      	movs	r3, #8
  509074:	4620      	mov	r0, r4
  509076:	47d0      	blx	sl
  509078:	4a45      	ldr	r2, [pc, #276]	@ (509190 <ecdsa_verify_+0x290>)
  50907a:	2308      	movs	r3, #8
  50907c:	4621      	mov	r1, r4
  50907e:	4658      	mov	r0, fp
  509080:	47a8      	blx	r5
  509082:	4a43      	ldr	r2, [pc, #268]	@ (509190 <ecdsa_verify_+0x290>)
  509084:	9900      	ldr	r1, [sp, #0]
  509086:	2308      	movs	r3, #8
  509088:	4620      	mov	r0, r4
  50908a:	47a8      	blx	r5
  50908c:	2308      	movs	r3, #8
  50908e:	465a      	mov	r2, fp
  509090:	4621      	mov	r1, r4
  509092:	4648      	mov	r0, r9
  509094:	47a8      	blx	r5
  509096:	4a3e      	ldr	r2, [pc, #248]	@ (509190 <ecdsa_verify_+0x290>)
  509098:	2308      	movs	r3, #8
  50909a:	4631      	mov	r1, r6
  50909c:	4620      	mov	r0, r4
  50909e:	47a8      	blx	r5
  5090a0:	465a      	mov	r2, fp
  5090a2:	2308      	movs	r3, #8
  5090a4:	4621      	mov	r1, r4
  5090a6:	4640      	mov	r0, r8
  5090a8:	47a8      	blx	r5
  5090aa:	4b3a      	ldr	r3, [pc, #232]	@ (509194 <ecdsa_verify_+0x294>)
  5090ac:	2108      	movs	r1, #8
  5090ae:	4620      	mov	r0, r4
  5090b0:	4798      	blx	r3
  5090b2:	2301      	movs	r3, #1
  5090b4:	6023      	str	r3, [r4, #0]
  5090b6:	4622      	mov	r2, r4
  5090b8:	2308      	movs	r3, #8
  5090ba:	4649      	mov	r1, r9
  5090bc:	4648      	mov	r0, r9
  5090be:	47a8      	blx	r5
  5090c0:	2308      	movs	r3, #8
  5090c2:	4622      	mov	r2, r4
  5090c4:	4641      	mov	r1, r8
  5090c6:	4640      	mov	r0, r8
  5090c8:	47a8      	blx	r5
  5090ca:	9b03      	ldr	r3, [sp, #12]
  5090cc:	b313      	cbz	r3, 509114 <ecdsa_verify_+0x214>
  5090ce:	4d32      	ldr	r5, [pc, #200]	@ (509198 <ecdsa_verify_+0x298>)
  5090d0:	4932      	ldr	r1, [pc, #200]	@ (50919c <ecdsa_verify_+0x29c>)
  5090d2:	2308      	movs	r3, #8
  5090d4:	464a      	mov	r2, r9
  5090d6:	4638      	mov	r0, r7
  5090d8:	47a8      	blx	r5
  5090da:	9903      	ldr	r1, [sp, #12]
  5090dc:	9801      	ldr	r0, [sp, #4]
  5090de:	2308      	movs	r3, #8
  5090e0:	4642      	mov	r2, r8
  5090e2:	47a8      	blx	r5
  5090e4:	9a01      	ldr	r2, [sp, #4]
  5090e6:	4d2e      	ldr	r5, [pc, #184]	@ (5091a0 <ecdsa_verify_+0x2a0>)
  5090e8:	2308      	movs	r3, #8
  5090ea:	4639      	mov	r1, r7
  5090ec:	4638      	mov	r0, r7
  5090ee:	47a8      	blx	r5
  5090f0:	f107 0540 	add.w	r5, r7, #64	@ 0x40
  5090f4:	4629      	mov	r1, r5
  5090f6:	4a2b      	ldr	r2, [pc, #172]	@ (5091a4 <ecdsa_verify_+0x2a4>)
  5090f8:	2308      	movs	r3, #8
  5090fa:	4620      	mov	r0, r4
  5090fc:	47d0      	blx	sl
  5090fe:	4628      	mov	r0, r5
  509100:	4b29      	ldr	r3, [pc, #164]	@ (5091a8 <ecdsa_verify_+0x2a8>)
  509102:	2208      	movs	r2, #8
  509104:	4621      	mov	r1, r4
  509106:	4798      	blx	r3
  509108:	462a      	mov	r2, r5
  50910a:	2308      	movs	r3, #8
  50910c:	4d27      	ldr	r5, [pc, #156]	@ (5091ac <ecdsa_verify_+0x2ac>)
  50910e:	4639      	mov	r1, r7
  509110:	4638      	mov	r0, r7
  509112:	47a8      	blx	r5
  509114:	4923      	ldr	r1, [pc, #140]	@ (5091a4 <ecdsa_verify_+0x2a4>)
  509116:	4b26      	ldr	r3, [pc, #152]	@ (5091b0 <ecdsa_verify_+0x2b0>)
  509118:	2208      	movs	r2, #8
  50911a:	4630      	mov	r0, r6
  50911c:	4798      	blx	r3
  50911e:	2800      	cmp	r0, #0
  509120:	db05      	blt.n	50912e <ecdsa_verify_+0x22e>
  509122:	4a20      	ldr	r2, [pc, #128]	@ (5091a4 <ecdsa_verify_+0x2a4>)
  509124:	4d23      	ldr	r5, [pc, #140]	@ (5091b4 <ecdsa_verify_+0x2b4>)
  509126:	2308      	movs	r3, #8
  509128:	4631      	mov	r1, r6
  50912a:	4630      	mov	r0, r6
  50912c:	47a8      	blx	r5
  50912e:	4b0f      	ldr	r3, [pc, #60]	@ (50916c <ecdsa_verify_+0x26c>)
  509130:	4d12      	ldr	r5, [pc, #72]	@ (50917c <ecdsa_verify_+0x27c>)
  509132:	2220      	movs	r2, #32
  509134:	4639      	mov	r1, r7
  509136:	4630      	mov	r0, r6
  509138:	4798      	blx	r3
  50913a:	fab0 fa80 	clz	sl, r0
  50913e:	4638      	mov	r0, r7
  509140:	47a8      	blx	r5
  509142:	9801      	ldr	r0, [sp, #4]
  509144:	47a8      	blx	r5
  509146:	9800      	ldr	r0, [sp, #0]
  509148:	47a8      	blx	r5
  50914a:	4630      	mov	r0, r6
  50914c:	47a8      	blx	r5
  50914e:	9802      	ldr	r0, [sp, #8]
  509150:	47a8      	blx	r5
  509152:	4648      	mov	r0, r9
  509154:	47a8      	blx	r5
  509156:	4640      	mov	r0, r8
  509158:	47a8      	blx	r5
  50915a:	4620      	mov	r0, r4
  50915c:	47a8      	blx	r5
  50915e:	4658      	mov	r0, fp
  509160:	ea4f 1a5a 	mov.w	sl, sl, lsr #5
  509164:	47a8      	blx	r5
  509166:	e6e2      	b.n	508f2e <ecdsa_verify_+0x2e>
  509168:	00006d41 	.word	0x00006d41
  50916c:	0007dec9 	.word	0x0007dec9
  509170:	0050beb9 	.word	0x0050beb9
  509174:	000d3259 	.word	0x000d3259
  509178:	00050d61 	.word	0x00050d61
  50917c:	00050d65 	.word	0x00050d65
  509180:	0050beb1 	.word	0x0050beb1
  509184:	002100f4 	.word	0x002100f4
  509188:	00508d2d 	.word	0x00508d2d
  50918c:	00508edd 	.word	0x00508edd
  509190:	00210114 	.word	0x00210114
  509194:	00067dbd 	.word	0x00067dbd
  509198:	000b7259 	.word	0x000b7259
  50919c:	0020d8ac 	.word	0x0020d8ac
  5091a0:	00508a55 	.word	0x00508a55
  5091a4:	0020d86c 	.word	0x0020d86c
  5091a8:	00067eff 	.word	0x00067eff
  5091ac:	00067eed 	.word	0x00067eed
  5091b0:	00067dfb 	.word	0x00067dfb
  5091b4:	00067eaf 	.word	0x00067eaf

005091b8 <ota_fw_upgrade_reset_timeout>:
  5091b8:	b570      	push	{r4, r5, r6, lr}
  5091ba:	4c0d      	ldr	r4, [pc, #52]	@ (5091f0 <ota_fw_upgrade_reset_timeout+0x38>)
  5091bc:	89a0      	ldrh	r0, [r4, #12]
  5091be:	b198      	cbz	r0, 5091e8 <ota_fw_upgrade_reset_timeout+0x30>
  5091c0:	4b0c      	ldr	r3, [pc, #48]	@ (5091f4 <ota_fw_upgrade_reset_timeout+0x3c>)
  5091c2:	4d0d      	ldr	r5, [pc, #52]	@ (5091f8 <ota_fw_upgrade_reset_timeout+0x40>)
  5091c4:	4798      	blx	r3
  5091c6:	4b0d      	ldr	r3, [pc, #52]	@ (5091fc <ota_fw_upgrade_reset_timeout+0x44>)
  5091c8:	f104 002c 	add.w	r0, r4, #44	@ 0x2c
  5091cc:	4798      	blx	r3
  5091ce:	490c      	ldr	r1, [pc, #48]	@ (509200 <ota_fw_upgrade_reset_timeout+0x48>)
  5091d0:	2301      	movs	r3, #1
  5091d2:	f104 002c 	add.w	r0, r4, #44	@ 0x2c
  5091d6:	2200      	movs	r2, #0
  5091d8:	47a8      	blx	r5
  5091da:	f104 002c 	add.w	r0, r4, #44	@ 0x2c
  5091de:	4b09      	ldr	r3, [pc, #36]	@ (509204 <ota_fw_upgrade_reset_timeout+0x4c>)
  5091e0:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  5091e4:	2101      	movs	r1, #1
  5091e6:	4718      	bx	r3
  5091e8:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  5091ec:	4b06      	ldr	r3, [pc, #24]	@ (509208 <ota_fw_upgrade_reset_timeout+0x50>)
  5091ee:	4718      	bx	r3
  5091f0:	002112c0 	.word	0x002112c0
  5091f4:	000d2a1b 	.word	0x000d2a1b
  5091f8:	00006451 	.word	0x00006451
  5091fc:	000064d9 	.word	0x000064d9
  509200:	005091b9 	.word	0x005091b9
  509204:	0000647b 	.word	0x0000647b
  509208:	005086f1 	.word	0x005086f1

0050920c <ota_fw_upgrade_send_notification.constprop.0>:
  50920c:	4a17      	ldr	r2, [pc, #92]	@ (50926c <ota_fw_upgrade_send_notification.constprop.0+0x60>)
  50920e:	8812      	ldrh	r2, [r2, #0]
  509210:	b573      	push	{r0, r1, r4, r5, r6, lr}
  509212:	f012 0601 	ands.w	r6, r2, #1
  509216:	460b      	mov	r3, r1
  509218:	d014      	beq.n	509244 <ota_fw_upgrade_send_notification.constprop.0+0x38>
  50921a:	4a15      	ldr	r2, [pc, #84]	@ (509270 <ota_fw_upgrade_send_notification.constprop.0+0x64>)
  50921c:	6815      	ldr	r5, [r2, #0]
  50921e:	b145      	cbz	r5, 509232 <ota_fw_upgrade_send_notification.constprop.0+0x26>
  509220:	2301      	movs	r3, #1
  509222:	9100      	str	r1, [sp, #0]
  509224:	f64f 7202 	movw	r2, #65282	@ 0xff02
  509228:	4601      	mov	r1, r0
  50922a:	4618      	mov	r0, r3
  50922c:	47a8      	blx	r5
  50922e:	b002      	add	sp, #8
  509230:	bd70      	pop	{r4, r5, r6, pc}
  509232:	4c10      	ldr	r4, [pc, #64]	@ (509274 <ota_fw_upgrade_send_notification.constprop.0+0x68>)
  509234:	2201      	movs	r2, #1
  509236:	f64f 7102 	movw	r1, #65282	@ 0xff02
  50923a:	46a4      	mov	ip, r4
  50923c:	b002      	add	sp, #8
  50923e:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
  509242:	4760      	bx	ip
  509244:	0792      	lsls	r2, r2, #30
  509246:	d50e      	bpl.n	509266 <ota_fw_upgrade_send_notification.constprop.0+0x5a>
  509248:	4a09      	ldr	r2, [pc, #36]	@ (509270 <ota_fw_upgrade_send_notification.constprop.0+0x64>)
  50924a:	6815      	ldr	r5, [r2, #0]
  50924c:	b135      	cbz	r5, 50925c <ota_fw_upgrade_send_notification.constprop.0+0x50>
  50924e:	9100      	str	r1, [sp, #0]
  509250:	2301      	movs	r3, #1
  509252:	4601      	mov	r1, r0
  509254:	f64f 7202 	movw	r2, #65282	@ 0xff02
  509258:	4630      	mov	r0, r6
  50925a:	e7e7      	b.n	50922c <ota_fw_upgrade_send_notification.constprop.0+0x20>
  50925c:	4c06      	ldr	r4, [pc, #24]	@ (509278 <ota_fw_upgrade_send_notification.constprop.0+0x6c>)
  50925e:	2201      	movs	r2, #1
  509260:	f64f 7102 	movw	r1, #65282	@ 0xff02
  509264:	e7e9      	b.n	50923a <ota_fw_upgrade_send_notification.constprop.0+0x2e>
  509266:	2085      	movs	r0, #133	@ 0x85
  509268:	e7e1      	b.n	50922e <ota_fw_upgrade_send_notification.constprop.0+0x22>
  50926a:	bf00      	nop
  50926c:	002112b8 	.word	0x002112b8
  509270:	00211534 	.word	0x00211534
  509274:	000d2993 	.word	0x000d2993
  509278:	000d2981 	.word	0x000d2981

0050927c <perform_verification>:
  50927c:	e92d 41ff 	stmdb	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
  509280:	4c41      	ldr	r4, [pc, #260]	@ (509388 <perform_verification+0x10c>)
  509282:	4e42      	ldr	r6, [pc, #264]	@ (50938c <perform_verification+0x110>)
  509284:	89a5      	ldrh	r5, [r4, #12]
  509286:	2300      	movs	r3, #0
  509288:	f88d 300e 	strb.w	r3, [sp, #14]
  50928c:	f8d4 3264 	ldr.w	r3, [r4, #612]	@ 0x264
  509290:	bb33      	cbnz	r3, 5092e0 <perform_verification+0x64>
  509292:	bb18      	cbnz	r0, 5092dc <perform_verification+0x60>
  509294:	4b3e      	ldr	r3, [pc, #248]	@ (509390 <perform_verification+0x114>)
  509296:	4798      	blx	r3
  509298:	4601      	mov	r1, r0
  50929a:	bb08      	cbnz	r0, 5092e0 <perform_verification+0x64>
  50929c:	4a3d      	ldr	r2, [pc, #244]	@ (509394 <perform_verification+0x118>)
  50929e:	47b0      	blx	r6
  5092a0:	2305      	movs	r3, #5
  5092a2:	6023      	str	r3, [r4, #0]
  5092a4:	2303      	movs	r3, #3
  5092a6:	f88d 300e 	strb.w	r3, [sp, #14]
  5092aa:	f10d 010e 	add.w	r1, sp, #14
  5092ae:	4b3a      	ldr	r3, [pc, #232]	@ (509398 <perform_verification+0x11c>)
  5092b0:	4628      	mov	r0, r5
  5092b2:	4798      	blx	r3
  5092b4:	4b39      	ldr	r3, [pc, #228]	@ (50939c <perform_verification+0x120>)
  5092b6:	681b      	ldr	r3, [r3, #0]
  5092b8:	b10b      	cbz	r3, 5092be <perform_verification+0x42>
  5092ba:	2002      	movs	r0, #2
  5092bc:	4798      	blx	r3
  5092be:	f8d4 3264 	ldr.w	r3, [r4, #612]	@ 0x264
  5092c2:	2b00      	cmp	r3, #0
  5092c4:	d02f      	beq.n	509326 <perform_verification+0xaa>
  5092c6:	f8d4 3268 	ldr.w	r3, [r4, #616]	@ 0x268
  5092ca:	b363      	cbz	r3, 509326 <perform_verification+0xaa>
  5092cc:	2201      	movs	r2, #1
  5092ce:	f88d 200f 	strb.w	r2, [sp, #15]
  5092d2:	f10d 010f 	add.w	r1, sp, #15
  5092d6:	2003      	movs	r0, #3
  5092d8:	4798      	blx	r3
  5092da:	e024      	b.n	509326 <perform_verification+0xaa>
  5092dc:	4b30      	ldr	r3, [pc, #192]	@ (5093a0 <perform_verification+0x124>)
  5092de:	e7da      	b.n	509296 <perform_verification+0x1a>
  5092e0:	2100      	movs	r1, #0
  5092e2:	4a30      	ldr	r2, [pc, #192]	@ (5093a4 <perform_verification+0x128>)
  5092e4:	4f30      	ldr	r7, [pc, #192]	@ (5093a8 <perform_verification+0x12c>)
  5092e6:	4608      	mov	r0, r1
  5092e8:	47b0      	blx	r6
  5092ea:	2303      	movs	r3, #3
  5092ec:	6023      	str	r3, [r4, #0]
  5092ee:	883b      	ldrh	r3, [r7, #0]
  5092f0:	079a      	lsls	r2, r3, #30
  5092f2:	d407      	bmi.n	509304 <perform_verification+0x88>
  5092f4:	883b      	ldrh	r3, [r7, #0]
  5092f6:	07db      	lsls	r3, r3, #31
  5092f8:	d421      	bmi.n	50933e <perform_verification+0xc2>
  5092fa:	2100      	movs	r1, #0
  5092fc:	4a2b      	ldr	r2, [pc, #172]	@ (5093ac <perform_verification+0x130>)
  5092fe:	4608      	mov	r0, r1
  509300:	47b0      	blx	r6
  509302:	e010      	b.n	509326 <perform_verification+0xaa>
  509304:	4b2a      	ldr	r3, [pc, #168]	@ (5093b0 <perform_verification+0x134>)
  509306:	f8d3 8000 	ldr.w	r8, [r3]
  50930a:	f10d 030e 	add.w	r3, sp, #14
  50930e:	f1b8 0f00 	cmp.w	r8, #0
  509312:	d00c      	beq.n	50932e <perform_verification+0xb2>
  509314:	9300      	str	r3, [sp, #0]
  509316:	f64f 7202 	movw	r2, #65282	@ 0xff02
  50931a:	2301      	movs	r3, #1
  50931c:	4629      	mov	r1, r5
  50931e:	2000      	movs	r0, #0
  509320:	47c0      	blx	r8
  509322:	2800      	cmp	r0, #0
  509324:	d1e6      	bne.n	5092f4 <perform_verification+0x78>
  509326:	2001      	movs	r0, #1
  509328:	b004      	add	sp, #16
  50932a:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  50932e:	f8df 8084 	ldr.w	r8, [pc, #132]	@ 5093b4 <perform_verification+0x138>
  509332:	2201      	movs	r2, #1
  509334:	f64f 7102 	movw	r1, #65282	@ 0xff02
  509338:	4628      	mov	r0, r5
  50933a:	47c0      	blx	r8
  50933c:	e7f1      	b.n	509322 <perform_verification+0xa6>
  50933e:	4b16      	ldr	r3, [pc, #88]	@ (509398 <perform_verification+0x11c>)
  509340:	f10d 010e 	add.w	r1, sp, #14
  509344:	4628      	mov	r0, r5
  509346:	4798      	blx	r3
  509348:	2800      	cmp	r0, #0
  50934a:	d1d6      	bne.n	5092fa <perform_verification+0x7e>
  50934c:	4b13      	ldr	r3, [pc, #76]	@ (50939c <perform_verification+0x120>)
  50934e:	681b      	ldr	r3, [r3, #0]
  509350:	b10b      	cbz	r3, 509356 <perform_verification+0xda>
  509352:	2003      	movs	r0, #3
  509354:	4798      	blx	r3
  509356:	f8d4 3264 	ldr.w	r3, [r4, #612]	@ 0x264
  50935a:	b13b      	cbz	r3, 50936c <perform_verification+0xf0>
  50935c:	2300      	movs	r3, #0
  50935e:	f88d 300f 	strb.w	r3, [sp, #15]
  509362:	f8d4 3268 	ldr.w	r3, [r4, #616]	@ 0x268
  509366:	2b00      	cmp	r3, #0
  509368:	d1b3      	bne.n	5092d2 <perform_verification+0x56>
  50936a:	e7dc      	b.n	509326 <perform_verification+0xaa>
  50936c:	4b12      	ldr	r3, [pc, #72]	@ (5093b8 <perform_verification+0x13c>)
  50936e:	4813      	ldr	r0, [pc, #76]	@ (5093bc <perform_verification+0x140>)
  509370:	4c13      	ldr	r4, [pc, #76]	@ (5093c0 <perform_verification+0x144>)
  509372:	4798      	blx	r3
  509374:	4913      	ldr	r1, [pc, #76]	@ (5093c4 <perform_verification+0x148>)
  509376:	4811      	ldr	r0, [pc, #68]	@ (5093bc <perform_verification+0x140>)
  509378:	2301      	movs	r3, #1
  50937a:	462a      	mov	r2, r5
  50937c:	47a0      	blx	r4
  50937e:	4b12      	ldr	r3, [pc, #72]	@ (5093c8 <perform_verification+0x14c>)
  509380:	480e      	ldr	r0, [pc, #56]	@ (5093bc <perform_verification+0x140>)
  509382:	2101      	movs	r1, #1
  509384:	4798      	blx	r3
  509386:	e7ce      	b.n	509326 <perform_verification+0xaa>
  509388:	002112c0 	.word	0x002112c0
  50938c:	000d3259 	.word	0x000d3259
  509390:	00509a0d 	.word	0x00509a0d
  509394:	0050bed4 	.word	0x0050bed4
  509398:	0050920d 	.word	0x0050920d
  50939c:	00211530 	.word	0x00211530
  5093a0:	00509b15 	.word	0x00509b15
  5093a4:	0050bee3 	.word	0x0050bee3
  5093a8:	002112b8 	.word	0x002112b8
  5093ac:	0050bef3 	.word	0x0050bef3
  5093b0:	00211534 	.word	0x00211534
  5093b4:	000d2981 	.word	0x000d2981
  5093b8:	000064d9 	.word	0x000064d9
  5093bc:	002112ec 	.word	0x002112ec
  5093c0:	00006451 	.word	0x00006451
  5093c4:	005091b9 	.word	0x005091b9
  5093c8:	0000647b 	.word	0x0000647b

005093cc <wiced_ota_fw_upgrade_read_handler>:
  5093cc:	880a      	ldrh	r2, [r1, #0]
  5093ce:	f64f 7303 	movw	r3, #65283	@ 0xff03
  5093d2:	429a      	cmp	r2, r3
  5093d4:	b510      	push	{r4, lr}
  5093d6:	d119      	bne.n	50940c <wiced_ota_fw_upgrade_read_handler+0x40>
  5093d8:	884a      	ldrh	r2, [r1, #2]
  5093da:	2a01      	cmp	r2, #1
  5093dc:	d818      	bhi.n	509410 <wiced_ota_fw_upgrade_read_handler+0x44>
  5093de:	688b      	ldr	r3, [r1, #8]
  5093e0:	881b      	ldrh	r3, [r3, #0]
  5093e2:	2b01      	cmp	r3, #1
  5093e4:	d916      	bls.n	509414 <wiced_ota_fw_upgrade_read_handler+0x48>
  5093e6:	480c      	ldr	r0, [pc, #48]	@ (509418 <wiced_ota_fw_upgrade_read_handler+0x4c>)
  5093e8:	68cc      	ldr	r4, [r1, #12]
  5093ea:	8803      	ldrh	r3, [r0, #0]
  5093ec:	2a01      	cmp	r2, #1
  5093ee:	d105      	bne.n	5093fc <wiced_ota_fw_upgrade_read_handler+0x30>
  5093f0:	0a1b      	lsrs	r3, r3, #8
  5093f2:	7023      	strb	r3, [r4, #0]
  5093f4:	688b      	ldr	r3, [r1, #8]
  5093f6:	801a      	strh	r2, [r3, #0]
  5093f8:	2000      	movs	r0, #0
  5093fa:	bd10      	pop	{r4, pc}
  5093fc:	7023      	strb	r3, [r4, #0]
  5093fe:	8803      	ldrh	r3, [r0, #0]
  509400:	68ca      	ldr	r2, [r1, #12]
  509402:	0a1b      	lsrs	r3, r3, #8
  509404:	7053      	strb	r3, [r2, #1]
  509406:	688b      	ldr	r3, [r1, #8]
  509408:	2202      	movs	r2, #2
  50940a:	e7f4      	b.n	5093f6 <wiced_ota_fw_upgrade_read_handler+0x2a>
  50940c:	2001      	movs	r0, #1
  50940e:	e7f4      	b.n	5093fa <wiced_ota_fw_upgrade_read_handler+0x2e>
  509410:	2007      	movs	r0, #7
  509412:	e7f2      	b.n	5093fa <wiced_ota_fw_upgrade_read_handler+0x2e>
  509414:	200d      	movs	r0, #13
  509416:	e7f0      	b.n	5093fa <wiced_ota_fw_upgrade_read_handler+0x2e>
  509418:	002112b8 	.word	0x002112b8

0050941c <wiced_ota_fw_upgrade_indication_cfm_handler>:
  50941c:	b5f0      	push	{r4, r5, r6, r7, lr}
  50941e:	4d1f      	ldr	r5, [pc, #124]	@ (50949c <wiced_ota_fw_upgrade_indication_cfm_handler+0x80>)
  509420:	4a1f      	ldr	r2, [pc, #124]	@ (5094a0 <wiced_ota_fw_upgrade_indication_cfm_handler+0x84>)
  509422:	682b      	ldr	r3, [r5, #0]
  509424:	4f1f      	ldr	r7, [pc, #124]	@ (5094a4 <wiced_ota_fw_upgrade_indication_cfm_handler+0x88>)
  509426:	460e      	mov	r6, r1
  509428:	2100      	movs	r1, #0
  50942a:	b085      	sub	sp, #20
  50942c:	4604      	mov	r4, r0
  50942e:	4608      	mov	r0, r1
  509430:	47b8      	blx	r7
  509432:	2100      	movs	r1, #0
  509434:	4623      	mov	r3, r4
  509436:	4a1c      	ldr	r2, [pc, #112]	@ (5094a8 <wiced_ota_fw_upgrade_indication_cfm_handler+0x8c>)
  509438:	9600      	str	r6, [sp, #0]
  50943a:	4608      	mov	r0, r1
  50943c:	47b8      	blx	r7
  50943e:	f64f 7302 	movw	r3, #65282	@ 0xff02
  509442:	429e      	cmp	r6, r3
  509444:	d127      	bne.n	509496 <wiced_ota_fw_upgrade_indication_cfm_handler+0x7a>
  509446:	6828      	ldr	r0, [r5, #0]
  509448:	2803      	cmp	r0, #3
  50944a:	d110      	bne.n	50946e <wiced_ota_fw_upgrade_indication_cfm_handler+0x52>
  50944c:	4b17      	ldr	r3, [pc, #92]	@ (5094ac <wiced_ota_fw_upgrade_indication_cfm_handler+0x90>)
  50944e:	681b      	ldr	r3, [r3, #0]
  509450:	b103      	cbz	r3, 509454 <wiced_ota_fw_upgrade_indication_cfm_handler+0x38>
  509452:	4798      	blx	r3
  509454:	f8d5 3264 	ldr.w	r3, [r5, #612]	@ 0x264
  509458:	b163      	cbz	r3, 509474 <wiced_ota_fw_upgrade_indication_cfm_handler+0x58>
  50945a:	f8d5 3268 	ldr.w	r3, [r5, #616]	@ 0x268
  50945e:	b14b      	cbz	r3, 509474 <wiced_ota_fw_upgrade_indication_cfm_handler+0x58>
  509460:	2200      	movs	r2, #0
  509462:	f10d 010f 	add.w	r1, sp, #15
  509466:	2003      	movs	r0, #3
  509468:	f88d 200f 	strb.w	r2, [sp, #15]
  50946c:	4798      	blx	r3
  50946e:	2000      	movs	r0, #0
  509470:	b005      	add	sp, #20
  509472:	bdf0      	pop	{r4, r5, r6, r7, pc}
  509474:	4b0e      	ldr	r3, [pc, #56]	@ (5094b0 <wiced_ota_fw_upgrade_indication_cfm_handler+0x94>)
  509476:	4620      	mov	r0, r4
  509478:	4798      	blx	r3
  50947a:	4b0e      	ldr	r3, [pc, #56]	@ (5094b4 <wiced_ota_fw_upgrade_indication_cfm_handler+0x98>)
  50947c:	480e      	ldr	r0, [pc, #56]	@ (5094b8 <wiced_ota_fw_upgrade_indication_cfm_handler+0x9c>)
  50947e:	4c0f      	ldr	r4, [pc, #60]	@ (5094bc <wiced_ota_fw_upgrade_indication_cfm_handler+0xa0>)
  509480:	4798      	blx	r3
  509482:	490f      	ldr	r1, [pc, #60]	@ (5094c0 <wiced_ota_fw_upgrade_indication_cfm_handler+0xa4>)
  509484:	480c      	ldr	r0, [pc, #48]	@ (5094b8 <wiced_ota_fw_upgrade_indication_cfm_handler+0x9c>)
  509486:	2301      	movs	r3, #1
  509488:	2200      	movs	r2, #0
  50948a:	47a0      	blx	r4
  50948c:	4b0d      	ldr	r3, [pc, #52]	@ (5094c4 <wiced_ota_fw_upgrade_indication_cfm_handler+0xa8>)
  50948e:	480a      	ldr	r0, [pc, #40]	@ (5094b8 <wiced_ota_fw_upgrade_indication_cfm_handler+0x9c>)
  509490:	2101      	movs	r1, #1
  509492:	4798      	blx	r3
  509494:	e7eb      	b.n	50946e <wiced_ota_fw_upgrade_indication_cfm_handler+0x52>
  509496:	2001      	movs	r0, #1
  509498:	e7ea      	b.n	509470 <wiced_ota_fw_upgrade_indication_cfm_handler+0x54>
  50949a:	bf00      	nop
  50949c:	002112c0 	.word	0x002112c0
  5094a0:	0050bf0d 	.word	0x0050bf0d
  5094a4:	000d3259 	.word	0x000d3259
  5094a8:	0050bf44 	.word	0x0050bf44
  5094ac:	00211530 	.word	0x00211530
  5094b0:	000d2a1b 	.word	0x000d2a1b
  5094b4:	000064d9 	.word	0x000064d9
  5094b8:	002112ec 	.word	0x002112ec
  5094bc:	00006451 	.word	0x00006451
  5094c0:	005091b9 	.word	0x005091b9
  5094c4:	0000647b 	.word	0x0000647b

005094c8 <ota_fw_upgrade_handle_command>:
  5094c8:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5094cc:	4c7a      	ldr	r4, [pc, #488]	@ (5096b8 <ota_fw_upgrade_handle_command+0x1f0>)
  5094ce:	f891 8000 	ldrb.w	r8, [r1]
  5094d2:	6823      	ldr	r3, [r4, #0]
  5094d4:	4d79      	ldr	r5, [pc, #484]	@ (5096bc <ota_fw_upgrade_handle_command+0x1f4>)
  5094d6:	b085      	sub	sp, #20
  5094d8:	2700      	movs	r7, #0
  5094da:	9300      	str	r3, [sp, #0]
  5094dc:	4606      	mov	r6, r0
  5094de:	4689      	mov	r9, r1
  5094e0:	4692      	mov	sl, r2
  5094e2:	4643      	mov	r3, r8
  5094e4:	4a76      	ldr	r2, [pc, #472]	@ (5096c0 <ota_fw_upgrade_handle_command+0x1f8>)
  5094e6:	f88d 700e 	strb.w	r7, [sp, #14]
  5094ea:	4639      	mov	r1, r7
  5094ec:	4638      	mov	r0, r7
  5094ee:	47a8      	blx	r5
  5094f0:	f1b8 0f01 	cmp.w	r8, #1
  5094f4:	d121      	bne.n	50953a <ota_fw_upgrade_handle_command+0x72>
  5094f6:	2206      	movs	r2, #6
  5094f8:	23c8      	movs	r3, #200	@ 0xc8
  5094fa:	4611      	mov	r1, r2
  5094fc:	9300      	str	r3, [sp, #0]
  5094fe:	4d71      	ldr	r5, [pc, #452]	@ (5096c4 <ota_fw_upgrade_handle_command+0x1fc>)
  509500:	463b      	mov	r3, r7
  509502:	1d20      	adds	r0, r4, #4
  509504:	47a8      	blx	r5
  509506:	4b70      	ldr	r3, [pc, #448]	@ (5096c8 <ota_fw_upgrade_handle_command+0x200>)
  509508:	f8c4 8000 	str.w	r8, [r4]
  50950c:	f10d 010e 	add.w	r1, sp, #14
  509510:	4630      	mov	r0, r6
  509512:	4798      	blx	r3
  509514:	4b6d      	ldr	r3, [pc, #436]	@ (5096cc <ota_fw_upgrade_handle_command+0x204>)
  509516:	681b      	ldr	r3, [r3, #0]
  509518:	b10b      	cbz	r3, 50951e <ota_fw_upgrade_handle_command+0x56>
  50951a:	4640      	mov	r0, r8
  50951c:	4798      	blx	r3
  50951e:	f8d4 3264 	ldr.w	r3, [r4, #612]	@ 0x264
  509522:	2b00      	cmp	r3, #0
  509524:	f000 8087 	beq.w	509636 <ota_fw_upgrade_handle_command+0x16e>
  509528:	f8d4 3268 	ldr.w	r3, [r4, #616]	@ 0x268
  50952c:	2b00      	cmp	r3, #0
  50952e:	f000 8082 	beq.w	509636 <ota_fw_upgrade_handle_command+0x16e>
  509532:	2100      	movs	r1, #0
  509534:	2001      	movs	r0, #1
  509536:	4798      	blx	r3
  509538:	e07d      	b.n	509636 <ota_fw_upgrade_handle_command+0x16e>
  50953a:	f1b8 0f07 	cmp.w	r8, #7
  50953e:	d11c      	bne.n	50957a <ota_fw_upgrade_handle_command+0xb2>
  509540:	2305      	movs	r3, #5
  509542:	6023      	str	r3, [r4, #0]
  509544:	f10d 010e 	add.w	r1, sp, #14
  509548:	4b5f      	ldr	r3, [pc, #380]	@ (5096c8 <ota_fw_upgrade_handle_command+0x200>)
  50954a:	4630      	mov	r0, r6
  50954c:	4798      	blx	r3
  50954e:	4b5f      	ldr	r3, [pc, #380]	@ (5096cc <ota_fw_upgrade_handle_command+0x204>)
  509550:	681b      	ldr	r3, [r3, #0]
  509552:	b10b      	cbz	r3, 509558 <ota_fw_upgrade_handle_command+0x90>
  509554:	2002      	movs	r0, #2
  509556:	4798      	blx	r3
  509558:	f8d4 3264 	ldr.w	r3, [r4, #612]	@ 0x264
  50955c:	b14b      	cbz	r3, 509572 <ota_fw_upgrade_handle_command+0xaa>
  50955e:	f8d4 3268 	ldr.w	r3, [r4, #616]	@ 0x268
  509562:	b133      	cbz	r3, 509572 <ota_fw_upgrade_handle_command+0xaa>
  509564:	2201      	movs	r2, #1
  509566:	f88d 200f 	strb.w	r2, [sp, #15]
  50956a:	f10d 010f 	add.w	r1, sp, #15
  50956e:	2003      	movs	r0, #3
  509570:	4798      	blx	r3
  509572:	2000      	movs	r0, #0
  509574:	b005      	add	sp, #20
  509576:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
  50957a:	f8d4 b000 	ldr.w	fp, [r4]
  50957e:	f1bb 0f01 	cmp.w	fp, #1
  509582:	d016      	beq.n	5095b2 <ota_fw_upgrade_handle_command+0xea>
  509584:	f1bb 0f02 	cmp.w	fp, #2
  509588:	d057      	beq.n	50963a <ota_fw_upgrade_handle_command+0x172>
  50958a:	f1bb 0f00 	cmp.w	fp, #0
  50958e:	d052      	beq.n	509636 <ota_fw_upgrade_handle_command+0x16e>
  509590:	2100      	movs	r1, #0
  509592:	4a4f      	ldr	r2, [pc, #316]	@ (5096d0 <ota_fw_upgrade_handle_command+0x208>)
  509594:	2302      	movs	r3, #2
  509596:	4608      	mov	r0, r1
  509598:	f88d 300e 	strb.w	r3, [sp, #14]
  50959c:	47a8      	blx	r5
  50959e:	f10d 010e 	add.w	r1, sp, #14
  5095a2:	4b49      	ldr	r3, [pc, #292]	@ (5096c8 <ota_fw_upgrade_handle_command+0x200>)
  5095a4:	4630      	mov	r0, r6
  5095a6:	4798      	blx	r3
  5095a8:	2100      	movs	r1, #0
  5095aa:	4a4a      	ldr	r2, [pc, #296]	@ (5096d4 <ota_fw_upgrade_handle_command+0x20c>)
  5095ac:	4608      	mov	r0, r1
  5095ae:	47a8      	blx	r5
  5095b0:	e7df      	b.n	509572 <ota_fw_upgrade_handle_command+0xaa>
  5095b2:	f1b8 0f02 	cmp.w	r8, #2
  5095b6:	d1eb      	bne.n	509590 <ota_fw_upgrade_handle_command+0xc8>
  5095b8:	f1ba 0f04 	cmp.w	sl, #4
  5095bc:	dc05      	bgt.n	5095ca <ota_fw_upgrade_handle_command+0x102>
  5095be:	4a46      	ldr	r2, [pc, #280]	@ (5096d8 <ota_fw_upgrade_handle_command+0x210>)
  5095c0:	4653      	mov	r3, sl
  5095c2:	4639      	mov	r1, r7
  5095c4:	4638      	mov	r0, r7
  5095c6:	47a8      	blx	r5
  5095c8:	e7d3      	b.n	509572 <ota_fw_upgrade_handle_command+0xaa>
  5095ca:	f8d4 7264 	ldr.w	r7, [r4, #612]	@ 0x264
  5095ce:	f8df 80f8 	ldr.w	r8, [pc, #248]	@ 5096c8 <ota_fw_upgrade_handle_command+0x200>
  5095d2:	b9af      	cbnz	r7, 509600 <ota_fw_upgrade_handle_command+0x138>
  5095d4:	4639      	mov	r1, r7
  5095d6:	4a41      	ldr	r2, [pc, #260]	@ (5096dc <ota_fw_upgrade_handle_command+0x214>)
  5095d8:	4638      	mov	r0, r7
  5095da:	47a8      	blx	r5
  5095dc:	4b40      	ldr	r3, [pc, #256]	@ (5096e0 <ota_fw_upgrade_handle_command+0x218>)
  5095de:	4798      	blx	r3
  5095e0:	4601      	mov	r1, r0
  5095e2:	b948      	cbnz	r0, 5095f8 <ota_fw_upgrade_handle_command+0x130>
  5095e4:	4a3f      	ldr	r2, [pc, #252]	@ (5096e4 <ota_fw_upgrade_handle_command+0x21c>)
  5095e6:	47a8      	blx	r5
  5095e8:	2304      	movs	r3, #4
  5095ea:	f10d 010e 	add.w	r1, sp, #14
  5095ee:	4630      	mov	r0, r6
  5095f0:	f88d 300e 	strb.w	r3, [sp, #14]
  5095f4:	47c0      	blx	r8
  5095f6:	e7bc      	b.n	509572 <ota_fw_upgrade_handle_command+0xaa>
  5095f8:	4a3b      	ldr	r2, [pc, #236]	@ (5096e8 <ota_fw_upgrade_handle_command+0x220>)
  5095fa:	4639      	mov	r1, r7
  5095fc:	4638      	mov	r0, r7
  5095fe:	47a8      	blx	r5
  509600:	f04f 32ff 	mov.w	r2, #4294967295
  509604:	6262      	str	r2, [r4, #36]	@ 0x24
  509606:	4a39      	ldr	r2, [pc, #228]	@ (5096ec <ota_fw_upgrade_handle_command+0x224>)
  509608:	2302      	movs	r3, #2
  50960a:	6812      	ldr	r2, [r2, #0]
  50960c:	6023      	str	r3, [r4, #0]
  50960e:	2300      	movs	r3, #0
  509610:	e9c4 3306 	strd	r3, r3, [r4, #24]
  509614:	8223      	strh	r3, [r4, #16]
  509616:	b90a      	cbnz	r2, 50961c <ota_fw_upgrade_handle_command+0x154>
  509618:	f8d9 3001 	ldr.w	r3, [r9, #1]
  50961c:	6163      	str	r3, [r4, #20]
  50961e:	f8d9 3001 	ldr.w	r3, [r9, #1]
  509622:	9300      	str	r3, [sp, #0]
  509624:	2100      	movs	r1, #0
  509626:	4608      	mov	r0, r1
  509628:	4a31      	ldr	r2, [pc, #196]	@ (5096f0 <ota_fw_upgrade_handle_command+0x228>)
  50962a:	2302      	movs	r3, #2
  50962c:	47a8      	blx	r5
  50962e:	f10d 010e 	add.w	r1, sp, #14
  509632:	4630      	mov	r0, r6
  509634:	47c0      	blx	r8
  509636:	2001      	movs	r0, #1
  509638:	e79c      	b.n	509574 <ota_fw_upgrade_handle_command+0xac>
  50963a:	f1b8 0f03 	cmp.w	r8, #3
  50963e:	d1a7      	bne.n	509590 <ota_fw_upgrade_handle_command+0xc8>
  509640:	f1ba 0f04 	cmp.w	sl, #4
  509644:	dc02      	bgt.n	50964c <ota_fw_upgrade_handle_command+0x184>
  509646:	4a2b      	ldr	r2, [pc, #172]	@ (5096f4 <ota_fw_upgrade_handle_command+0x22c>)
  509648:	4653      	mov	r3, sl
  50964a:	e7ba      	b.n	5095c2 <ota_fw_upgrade_handle_command+0xfa>
  50964c:	6962      	ldr	r2, [r4, #20]
  50964e:	69e3      	ldr	r3, [r4, #28]
  509650:	429a      	cmp	r2, r3
  509652:	d021      	beq.n	509698 <ota_fw_upgrade_handle_command+0x1d0>
  509654:	9200      	str	r2, [sp, #0]
  509656:	4639      	mov	r1, r7
  509658:	4a27      	ldr	r2, [pc, #156]	@ (5096f8 <ota_fw_upgrade_handle_command+0x230>)
  50965a:	4638      	mov	r0, r7
  50965c:	47a8      	blx	r5
  50965e:	2305      	movs	r3, #5
  509660:	6023      	str	r3, [r4, #0]
  509662:	f10d 010e 	add.w	r1, sp, #14
  509666:	4b18      	ldr	r3, [pc, #96]	@ (5096c8 <ota_fw_upgrade_handle_command+0x200>)
  509668:	f88d 800e 	strb.w	r8, [sp, #14]
  50966c:	4630      	mov	r0, r6
  50966e:	4798      	blx	r3
  509670:	4b16      	ldr	r3, [pc, #88]	@ (5096cc <ota_fw_upgrade_handle_command+0x204>)
  509672:	681b      	ldr	r3, [r3, #0]
  509674:	b10b      	cbz	r3, 50967a <ota_fw_upgrade_handle_command+0x1b2>
  509676:	4658      	mov	r0, fp
  509678:	4798      	blx	r3
  50967a:	f8d4 3264 	ldr.w	r3, [r4, #612]	@ 0x264
  50967e:	2b00      	cmp	r3, #0
  509680:	d0d9      	beq.n	509636 <ota_fw_upgrade_handle_command+0x16e>
  509682:	f8d4 3268 	ldr.w	r3, [r4, #616]	@ 0x268
  509686:	2b00      	cmp	r3, #0
  509688:	d0d5      	beq.n	509636 <ota_fw_upgrade_handle_command+0x16e>
  50968a:	2201      	movs	r2, #1
  50968c:	f88d 200f 	strb.w	r2, [sp, #15]
  509690:	f10d 010f 	add.w	r1, sp, #15
  509694:	2003      	movs	r0, #3
  509696:	e74e      	b.n	509536 <ota_fw_upgrade_handle_command+0x6e>
  509698:	4b14      	ldr	r3, [pc, #80]	@ (5096ec <ota_fw_upgrade_handle_command+0x224>)
  50969a:	4e18      	ldr	r6, [pc, #96]	@ (5096fc <ota_fw_upgrade_handle_command+0x234>)
  50969c:	6819      	ldr	r1, [r3, #0]
  50969e:	b929      	cbnz	r1, 5096ac <ota_fw_upgrade_handle_command+0x1e4>
  5096a0:	f8d9 3001 	ldr.w	r3, [r9, #1]
  5096a4:	6223      	str	r3, [r4, #32]
  5096a6:	4816      	ldr	r0, [pc, #88]	@ (509700 <ota_fw_upgrade_handle_command+0x238>)
  5096a8:	47b0      	blx	r6
  5096aa:	e7c4      	b.n	509636 <ota_fw_upgrade_handle_command+0x16e>
  5096ac:	4639      	mov	r1, r7
  5096ae:	4a15      	ldr	r2, [pc, #84]	@ (509704 <ota_fw_upgrade_handle_command+0x23c>)
  5096b0:	4638      	mov	r0, r7
  5096b2:	47a8      	blx	r5
  5096b4:	2101      	movs	r1, #1
  5096b6:	e7f6      	b.n	5096a6 <ota_fw_upgrade_handle_command+0x1de>
  5096b8:	002112c0 	.word	0x002112c0
  5096bc:	000d3259 	.word	0x000d3259
  5096c0:	0050bf81 	.word	0x0050bf81
  5096c4:	000d2ce1 	.word	0x000d2ce1
  5096c8:	0050920d 	.word	0x0050920d
  5096cc:	00211530 	.word	0x00211530
  5096d0:	0050c074 	.word	0x0050c074
  5096d4:	0050c0aa 	.word	0x0050c0aa
  5096d8:	0050bf9d 	.word	0x0050bf9d
  5096dc:	0050bfd3 	.word	0x0050bfd3
  5096e0:	00508491 	.word	0x00508491
  5096e4:	0050bfb4 	.word	0x0050bfb4
  5096e8:	0050bfce 	.word	0x0050bfce
  5096ec:	0021152c 	.word	0x0021152c
  5096f0:	0050c005 	.word	0x0050c005
  5096f4:	0050c01d 	.word	0x0050c01d
  5096f8:	0050c031 	.word	0x0050c031
  5096fc:	00026de3 	.word	0x00026de3
  509700:	0050927d 	.word	0x0050927d
  509704:	0050c056 	.word	0x0050c056

00509708 <ota_fw_upgrade_handle_data>:
  509708:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  50970c:	4c56      	ldr	r4, [pc, #344]	@ (509868 <ota_fw_upgrade_handle_data+0x160>)
  50970e:	6823      	ldr	r3, [r4, #0]
  509710:	2b02      	cmp	r3, #2
  509712:	b089      	sub	sp, #36	@ 0x24
  509714:	460d      	mov	r5, r1
  509716:	4616      	mov	r6, r2
  509718:	d118      	bne.n	50974c <ota_fw_upgrade_handle_data+0x44>
  50971a:	2100      	movs	r1, #0
  50971c:	4a53      	ldr	r2, [pc, #332]	@ (50986c <ota_fw_upgrade_handle_data+0x164>)
  50971e:	4f54      	ldr	r7, [pc, #336]	@ (509870 <ota_fw_upgrade_handle_data+0x168>)
  509720:	4608      	mov	r0, r1
  509722:	47b8      	blx	r7
  509724:	4b53      	ldr	r3, [pc, #332]	@ (509874 <ota_fw_upgrade_handle_data+0x16c>)
  509726:	681b      	ldr	r3, [r3, #0]
  509728:	2b00      	cmp	r3, #0
  50972a:	d042      	beq.n	5097b2 <ota_fw_upgrade_handle_data+0xaa>
  50972c:	f8d4 9014 	ldr.w	r9, [r4, #20]
  509730:	f1b9 0f00 	cmp.w	r9, #0
  509734:	d134      	bne.n	5097a0 <ota_fw_upgrade_handle_data+0x98>
  509736:	4950      	ldr	r1, [pc, #320]	@ (509878 <ota_fw_upgrade_handle_data+0x170>)
  509738:	4b50      	ldr	r3, [pc, #320]	@ (50987c <ota_fw_upgrade_handle_data+0x174>)
  50973a:	2208      	movs	r2, #8
  50973c:	4628      	mov	r0, r5
  50973e:	4798      	blx	r3
  509740:	4680      	mov	r8, r0
  509742:	b138      	cbz	r0, 509754 <ota_fw_upgrade_handle_data+0x4c>
  509744:	4a4e      	ldr	r2, [pc, #312]	@ (509880 <ota_fw_upgrade_handle_data+0x178>)
  509746:	4649      	mov	r1, r9
  509748:	4648      	mov	r0, r9
  50974a:	47b8      	blx	r7
  50974c:	2000      	movs	r0, #0
  50974e:	b009      	add	sp, #36	@ 0x24
  509750:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
  509754:	7aeb      	ldrb	r3, [r5, #11]
  509756:	9301      	str	r3, [sp, #4]
  509758:	7aab      	ldrb	r3, [r5, #10]
  50975a:	9300      	str	r3, [sp, #0]
  50975c:	4601      	mov	r1, r0
  50975e:	892b      	ldrh	r3, [r5, #8]
  509760:	4a48      	ldr	r2, [pc, #288]	@ (509884 <ota_fw_upgrade_handle_data+0x17c>)
  509762:	47b8      	blx	r7
  509764:	4b48      	ldr	r3, [pc, #288]	@ (509888 <ota_fw_upgrade_handle_data+0x180>)
  509766:	a804      	add	r0, sp, #16
  509768:	4798      	blx	r3
  50976a:	4601      	mov	r1, r0
  50976c:	b908      	cbnz	r0, 509772 <ota_fw_upgrade_handle_data+0x6a>
  50976e:	4a47      	ldr	r2, [pc, #284]	@ (50988c <ota_fw_upgrade_handle_data+0x184>)
  509770:	e7eb      	b.n	50974a <ota_fw_upgrade_handle_data+0x42>
  509772:	892b      	ldrh	r3, [r5, #8]
  509774:	f8bd 2010 	ldrh.w	r2, [sp, #16]
  509778:	4293      	cmp	r3, r2
  50977a:	d006      	beq.n	50978a <ota_fw_upgrade_handle_data+0x82>
  50977c:	b12a      	cbz	r2, 50978a <ota_fw_upgrade_handle_data+0x82>
  50977e:	9200      	str	r2, [sp, #0]
  509780:	4a43      	ldr	r2, [pc, #268]	@ (509890 <ota_fw_upgrade_handle_data+0x188>)
  509782:	2100      	movs	r1, #0
  509784:	4608      	mov	r0, r1
  509786:	47b8      	blx	r7
  509788:	e7e0      	b.n	50974c <ota_fw_upgrade_handle_data+0x44>
  50978a:	7aab      	ldrb	r3, [r5, #10]
  50978c:	f89d 2012 	ldrb.w	r2, [sp, #18]
  509790:	4293      	cmp	r3, r2
  509792:	d202      	bcs.n	50979a <ota_fw_upgrade_handle_data+0x92>
  509794:	9200      	str	r2, [sp, #0]
  509796:	4a3f      	ldr	r2, [pc, #252]	@ (509894 <ota_fw_upgrade_handle_data+0x18c>)
  509798:	e7f3      	b.n	509782 <ota_fw_upgrade_handle_data+0x7a>
  50979a:	68eb      	ldr	r3, [r5, #12]
  50979c:	3350      	adds	r3, #80	@ 0x50
  50979e:	6163      	str	r3, [r4, #20]
  5097a0:	f8df a0f4 	ldr.w	sl, [pc, #244]	@ 509898 <ota_fw_upgrade_handle_data+0x190>
  5097a4:	f8df 90f4 	ldr.w	r9, [pc, #244]	@ 50989c <ota_fw_upgrade_handle_data+0x194>
  5097a8:	f8df b0f4 	ldr.w	fp, [pc, #244]	@ 5098a0 <ota_fw_upgrade_handle_data+0x198>
  5097ac:	b946      	cbnz	r6, 5097c0 <ota_fw_upgrade_handle_data+0xb8>
  5097ae:	2001      	movs	r0, #1
  5097b0:	e7cd      	b.n	50974e <ota_fw_upgrade_handle_data+0x46>
  5097b2:	6a60      	ldr	r0, [r4, #36]	@ 0x24
  5097b4:	4b3b      	ldr	r3, [pc, #236]	@ (5098a4 <ota_fw_upgrade_handle_data+0x19c>)
  5097b6:	b2b2      	uxth	r2, r6
  5097b8:	4629      	mov	r1, r5
  5097ba:	4798      	blx	r3
  5097bc:	6260      	str	r0, [r4, #36]	@ 0x24
  5097be:	e7ef      	b.n	5097a0 <ota_fw_upgrade_handle_data+0x98>
  5097c0:	69a0      	ldr	r0, [r4, #24]
  5097c2:	69e1      	ldr	r1, [r4, #28]
  5097c4:	1983      	adds	r3, r0, r6
  5097c6:	f5b3 7f00 	cmp.w	r3, #512	@ 0x200
  5097ca:	bfac      	ite	ge
  5097cc:	f5c0 7800 	rsbge	r8, r0, #512	@ 0x200
  5097d0:	46b0      	movlt	r8, r6
  5097d2:	6963      	ldr	r3, [r4, #20]
  5097d4:	1842      	adds	r2, r0, r1
  5097d6:	4442      	add	r2, r8
  5097d8:	429a      	cmp	r2, r3
  5097da:	dd07      	ble.n	5097ec <ota_fw_upgrade_handle_data+0xe4>
  5097dc:	9100      	str	r1, [sp, #0]
  5097de:	2100      	movs	r1, #0
  5097e0:	e9cd 0601 	strd	r0, r6, [sp, #4]
  5097e4:	4a30      	ldr	r2, [pc, #192]	@ (5098a8 <ota_fw_upgrade_handle_data+0x1a0>)
  5097e6:	4608      	mov	r0, r1
  5097e8:	47b8      	blx	r7
  5097ea:	e7af      	b.n	50974c <ota_fw_upgrade_handle_data+0x44>
  5097ec:	3064      	adds	r0, #100	@ 0x64
  5097ee:	4642      	mov	r2, r8
  5097f0:	4629      	mov	r1, r5
  5097f2:	4420      	add	r0, r4
  5097f4:	47d0      	blx	sl
  5097f6:	69a2      	ldr	r2, [r4, #24]
  5097f8:	69e0      	ldr	r0, [r4, #28]
  5097fa:	4442      	add	r2, r8
  5097fc:	f5b2 7f00 	cmp.w	r2, #512	@ 0x200
  509800:	61a2      	str	r2, [r4, #24]
  509802:	d003      	beq.n	50980c <ota_fw_upgrade_handle_data+0x104>
  509804:	6961      	ldr	r1, [r4, #20]
  509806:	1813      	adds	r3, r2, r0
  509808:	428b      	cmp	r3, r1
  50980a:	d118      	bne.n	50983e <ota_fw_upgrade_handle_data+0x136>
  50980c:	f8d4 3264 	ldr.w	r3, [r4, #612]	@ 0x264
  509810:	b1cb      	cbz	r3, 509846 <ota_fw_upgrade_handle_data+0x13e>
  509812:	f8d4 3268 	ldr.w	r3, [r4, #616]	@ 0x268
  509816:	b1b3      	cbz	r3, 509846 <ota_fw_upgrade_handle_data+0x13e>
  509818:	e9cd 0205 	strd	r0, r2, [sp, #20]
  50981c:	f8cd 901c 	str.w	r9, [sp, #28]
  509820:	a905      	add	r1, sp, #20
  509822:	2002      	movs	r0, #2
  509824:	4798      	blx	r3
  509826:	e9d4 2306 	ldrd	r2, r3, [r4, #24]
  50982a:	4413      	add	r3, r2
  50982c:	2200      	movs	r2, #0
  50982e:	61a2      	str	r2, [r4, #24]
  509830:	6962      	ldr	r2, [r4, #20]
  509832:	61e3      	str	r3, [r4, #28]
  509834:	4293      	cmp	r3, r2
  509836:	bf02      	ittt	eq
  509838:	6a63      	ldreq	r3, [r4, #36]	@ 0x24
  50983a:	43db      	mvneq	r3, r3
  50983c:	6263      	streq	r3, [r4, #36]	@ 0x24
  50983e:	eba6 0608 	sub.w	r6, r6, r8
  509842:	4445      	add	r5, r8
  509844:	e7b2      	b.n	5097ac <ota_fw_upgrade_handle_data+0xa4>
  509846:	3203      	adds	r2, #3
  509848:	f022 0203 	bic.w	r2, r2, #3
  50984c:	4649      	mov	r1, r9
  50984e:	47d8      	blx	fp
  509850:	69a2      	ldr	r2, [r4, #24]
  509852:	3203      	adds	r2, #3
  509854:	f022 0203 	bic.w	r2, r2, #3
  509858:	4282      	cmp	r2, r0
  50985a:	4603      	mov	r3, r0
  50985c:	d0e3      	beq.n	509826 <ota_fw_upgrade_handle_data+0x11e>
  50985e:	2100      	movs	r1, #0
  509860:	4a12      	ldr	r2, [pc, #72]	@ (5098ac <ota_fw_upgrade_handle_data+0x1a4>)
  509862:	4608      	mov	r0, r1
  509864:	47b8      	blx	r7
  509866:	e7de      	b.n	509826 <ota_fw_upgrade_handle_data+0x11e>
  509868:	002112c0 	.word	0x002112c0
  50986c:	0050c0ce 	.word	0x0050c0ce
  509870:	000d3259 	.word	0x000d3259
  509874:	0021152c 	.word	0x0021152c
  509878:	0050ae10 	.word	0x0050ae10
  50987c:	0007dec9 	.word	0x0007dec9
  509880:	0050c0ea 	.word	0x0050c0ea
  509884:	0050c0fa 	.word	0x0050c0fa
  509888:	00508605 	.word	0x00508605
  50988c:	0050c123 	.word	0x0050c123
  509890:	0050c14e 	.word	0x0050c14e
  509894:	0050c181 	.word	0x0050c181
  509898:	00006d31 	.word	0x00006d31
  50989c:	00211324 	.word	0x00211324
  5098a0:	005088d5 	.word	0x005088d5
  5098a4:	0003f211 	.word	0x0003f211
  5098a8:	0050c1b2 	.word	0x0050c1b2
  5098ac:	0050c1fe 	.word	0x0050c1fe

005098b0 <wiced_ota_fw_upgrade_write_handler>:
  5098b0:	880b      	ldrh	r3, [r1, #0]
  5098b2:	f64f 7203 	movw	r2, #65283	@ 0xff03
  5098b6:	4293      	cmp	r3, r2
  5098b8:	b510      	push	{r4, lr}
  5098ba:	d014      	beq.n	5098e6 <wiced_ota_fw_upgrade_write_handler+0x36>
  5098bc:	f64f 7205 	movw	r2, #65285	@ 0xff05
  5098c0:	4293      	cmp	r3, r2
  5098c2:	d01f      	beq.n	509904 <wiced_ota_fw_upgrade_write_handler+0x54>
  5098c4:	f64f 7202 	movw	r2, #65282	@ 0xff02
  5098c8:	4293      	cmp	r3, r2
  5098ca:	d127      	bne.n	50991c <wiced_ota_fw_upgrade_write_handler+0x6c>
  5098cc:	894a      	ldrh	r2, [r1, #10]
  5098ce:	4b14      	ldr	r3, [pc, #80]	@ (509920 <wiced_ota_fw_upgrade_write_handler+0x70>)
  5098d0:	68c9      	ldr	r1, [r1, #12]
  5098d2:	4798      	blx	r3
  5098d4:	4601      	mov	r1, r0
  5098d6:	b108      	cbz	r0, 5098dc <wiced_ota_fw_upgrade_write_handler+0x2c>
  5098d8:	2000      	movs	r0, #0
  5098da:	bd10      	pop	{r4, pc}
  5098dc:	4a11      	ldr	r2, [pc, #68]	@ (509924 <wiced_ota_fw_upgrade_write_handler+0x74>)
  5098de:	4b12      	ldr	r3, [pc, #72]	@ (509928 <wiced_ota_fw_upgrade_write_handler+0x78>)
  5098e0:	4798      	blx	r3
  5098e2:	2085      	movs	r0, #133	@ 0x85
  5098e4:	e7f9      	b.n	5098da <wiced_ota_fw_upgrade_write_handler+0x2a>
  5098e6:	894b      	ldrh	r3, [r1, #10]
  5098e8:	2b02      	cmp	r3, #2
  5098ea:	d006      	beq.n	5098fa <wiced_ota_fw_upgrade_write_handler+0x4a>
  5098ec:	2100      	movs	r1, #0
  5098ee:	4a0f      	ldr	r2, [pc, #60]	@ (50992c <wiced_ota_fw_upgrade_write_handler+0x7c>)
  5098f0:	4c0d      	ldr	r4, [pc, #52]	@ (509928 <wiced_ota_fw_upgrade_write_handler+0x78>)
  5098f2:	4608      	mov	r0, r1
  5098f4:	47a0      	blx	r4
  5098f6:	200d      	movs	r0, #13
  5098f8:	e7ef      	b.n	5098da <wiced_ota_fw_upgrade_write_handler+0x2a>
  5098fa:	68cb      	ldr	r3, [r1, #12]
  5098fc:	881a      	ldrh	r2, [r3, #0]
  5098fe:	4b0c      	ldr	r3, [pc, #48]	@ (509930 <wiced_ota_fw_upgrade_write_handler+0x80>)
  509900:	801a      	strh	r2, [r3, #0]
  509902:	e7e9      	b.n	5098d8 <wiced_ota_fw_upgrade_write_handler+0x28>
  509904:	894a      	ldrh	r2, [r1, #10]
  509906:	4b0b      	ldr	r3, [pc, #44]	@ (509934 <wiced_ota_fw_upgrade_write_handler+0x84>)
  509908:	68c9      	ldr	r1, [r1, #12]
  50990a:	4798      	blx	r3
  50990c:	4601      	mov	r1, r0
  50990e:	2800      	cmp	r0, #0
  509910:	d1e2      	bne.n	5098d8 <wiced_ota_fw_upgrade_write_handler+0x28>
  509912:	4a09      	ldr	r2, [pc, #36]	@ (509938 <wiced_ota_fw_upgrade_write_handler+0x88>)
  509914:	4b04      	ldr	r3, [pc, #16]	@ (509928 <wiced_ota_fw_upgrade_write_handler+0x78>)
  509916:	4798      	blx	r3
  509918:	2081      	movs	r0, #129	@ 0x81
  50991a:	e7de      	b.n	5098da <wiced_ota_fw_upgrade_write_handler+0x2a>
  50991c:	2001      	movs	r0, #1
  50991e:	e7dc      	b.n	5098da <wiced_ota_fw_upgrade_write_handler+0x2a>
  509920:	005094c9 	.word	0x005094c9
  509924:	0050c219 	.word	0x0050c219
  509928:	000d3259 	.word	0x000d3259
  50992c:	0050c235 	.word	0x0050c235
  509930:	002112b8 	.word	0x002112b8
  509934:	00509709 	.word	0x00509709
  509938:	0050c255 	.word	0x0050c255

0050993c <wiced_ota_fw_upgrade_connection_status_event>:
  50993c:	4b07      	ldr	r3, [pc, #28]	@ (50995c <wiced_ota_fw_upgrade_connection_status_event+0x20>)
  50993e:	2200      	movs	r2, #0
  509940:	605a      	str	r2, [r3, #4]
  509942:	6882      	ldr	r2, [r0, #8]
  509944:	b13a      	cbz	r2, 509956 <wiced_ota_fw_upgrade_connection_status_event+0x1a>
  509946:	88c2      	ldrh	r2, [r0, #6]
  509948:	821a      	strh	r2, [r3, #16]
  50994a:	6801      	ldr	r1, [r0, #0]
  50994c:	2206      	movs	r2, #6
  50994e:	f103 0008 	add.w	r0, r3, #8
  509952:	4b03      	ldr	r3, [pc, #12]	@ (509960 <wiced_ota_fw_upgrade_connection_status_event+0x24>)
  509954:	4718      	bx	r3
  509956:	821a      	strh	r2, [r3, #16]
  509958:	4770      	bx	lr
  50995a:	bf00      	nop
  50995c:	002112bc 	.word	0x002112bc
  509960:	00006d31 	.word	0x00006d31

00509964 <wiced_ota_fw_upgrade_init>:
  509964:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  509968:	4d20      	ldr	r5, [pc, #128]	@ (5099ec <wiced_ota_fw_upgrade_init+0x88>)
  50996a:	4e21      	ldr	r6, [pc, #132]	@ (5099f0 <wiced_ota_fw_upgrade_init+0x8c>)
  50996c:	b08c      	sub	sp, #48	@ 0x30
  50996e:	f44f 03a0 	mov.w	r3, #5242880	@ 0x500000
  509972:	f8c5 0270 	str.w	r0, [r5, #624]	@ 0x270
  509976:	481f      	ldr	r0, [pc, #124]	@ (5099f4 <wiced_ota_fw_upgrade_init+0x90>)
  509978:	9303      	str	r3, [sp, #12]
  50997a:	4688      	mov	r8, r1
  50997c:	f503 6380 	add.w	r3, r3, #1024	@ 0x400
  509980:	f44f 3177 	mov.w	r1, #252928	@ 0x3dc00
  509984:	4617      	mov	r7, r2
  509986:	f44f 5280 	mov.w	r2, #4096	@ 0x1000
  50998a:	e9cd 1005 	strd	r1, r0, [sp, #20]
  50998e:	9308      	str	r3, [sp, #32]
  509990:	9100      	str	r1, [sp, #0]
  509992:	4413      	add	r3, r2
  509994:	2100      	movs	r1, #0
  509996:	e9cd 320a 	strd	r3, r2, [sp, #40]	@ 0x28
  50999a:	9209      	str	r2, [sp, #36]	@ 0x24
  50999c:	9207      	str	r2, [sp, #28]
  50999e:	4608      	mov	r0, r1
  5099a0:	4a15      	ldr	r2, [pc, #84]	@ (5099f8 <wiced_ota_fw_upgrade_init+0x94>)
  5099a2:	9304      	str	r3, [sp, #16]
  5099a4:	47b0      	blx	r6
  5099a6:	9b07      	ldr	r3, [sp, #28]
  5099a8:	4a14      	ldr	r2, [pc, #80]	@ (5099fc <wiced_ota_fw_upgrade_init+0x98>)
  5099aa:	9300      	str	r3, [sp, #0]
  5099ac:	2100      	movs	r1, #0
  5099ae:	9b06      	ldr	r3, [sp, #24]
  5099b0:	4608      	mov	r0, r1
  5099b2:	47b0      	blx	r6
  5099b4:	4b12      	ldr	r3, [pc, #72]	@ (509a00 <wiced_ota_fw_upgrade_init+0x9c>)
  5099b6:	f44f 2180 	mov.w	r1, #262144	@ 0x40000
  5099ba:	a803      	add	r0, sp, #12
  5099bc:	4798      	blx	r3
  5099be:	4604      	mov	r4, r0
  5099c0:	b950      	cbnz	r0, 5099d8 <wiced_ota_fw_upgrade_init+0x74>
  5099c2:	4a10      	ldr	r2, [pc, #64]	@ (509a04 <wiced_ota_fw_upgrade_init+0xa0>)
  5099c4:	4601      	mov	r1, r0
  5099c6:	47b0      	blx	r6
  5099c8:	4a0f      	ldr	r2, [pc, #60]	@ (509a08 <wiced_ota_fw_upgrade_init+0xa4>)
  5099ca:	4621      	mov	r1, r4
  5099cc:	4620      	mov	r0, r4
  5099ce:	47b0      	blx	r6
  5099d0:	4620      	mov	r0, r4
  5099d2:	b00c      	add	sp, #48	@ 0x30
  5099d4:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  5099d8:	2300      	movs	r3, #0
  5099da:	2401      	movs	r4, #1
  5099dc:	e9c5 879d 	strd	r8, r7, [r5, #628]	@ 0x274
  5099e0:	e9c5 4300 	strd	r4, r3, [r5]
  5099e4:	f885 302c 	strb.w	r3, [r5, #44]	@ 0x2c
  5099e8:	e7f2      	b.n	5099d0 <wiced_ota_fw_upgrade_init+0x6c>
  5099ea:	bf00      	nop
  5099ec:	002112bc 	.word	0x002112bc
  5099f0:	000d3259 	.word	0x000d3259
  5099f4:	0053f000 	.word	0x0053f000
  5099f8:	0050c26e 	.word	0x0050c26e
  5099fc:	0050c286 	.word	0x0050c286
  509a00:	00508401 	.word	0x00508401
  509a04:	0050c29e 	.word	0x0050c29e
  509a08:	0050c2eb 	.word	0x0050c2eb

00509a0c <ota_fw_upgrade_verify>:
  509a0c:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
  509a10:	4e1b      	ldr	r6, [pc, #108]	@ (509a80 <ota_fw_upgrade_verify+0x74>)
  509a12:	f8d6 3274 	ldr.w	r3, [r6, #628]	@ 0x274
  509a16:	f5ad 7d03 	sub.w	sp, sp, #524	@ 0x20c
  509a1a:	b10b      	cbz	r3, 509a20 <ota_fw_upgrade_verify+0x14>
  509a1c:	2004      	movs	r0, #4
  509a1e:	4798      	blx	r3
  509a20:	f8df 9060 	ldr.w	r9, [pc, #96]	@ 509a84 <ota_fw_upgrade_verify+0x78>
  509a24:	f8df 8060 	ldr.w	r8, [pc, #96]	@ 509a88 <ota_fw_upgrade_verify+0x7c>
  509a28:	f04f 34ff 	mov.w	r4, #4294967295
  509a2c:	2000      	movs	r0, #0
  509a2e:	69b5      	ldr	r5, [r6, #24]
  509a30:	4285      	cmp	r5, r0
  509a32:	d812      	bhi.n	509a5a <ota_fw_upgrade_verify+0x4e>
  509a34:	6a73      	ldr	r3, [r6, #36]	@ 0x24
  509a36:	9301      	str	r3, [sp, #4]
  509a38:	6ab3      	ldr	r3, [r6, #40]	@ 0x28
  509a3a:	9300      	str	r3, [sp, #0]
  509a3c:	43e4      	mvns	r4, r4
  509a3e:	2100      	movs	r1, #0
  509a40:	4623      	mov	r3, r4
  509a42:	4a12      	ldr	r2, [pc, #72]	@ (509a8c <ota_fw_upgrade_verify+0x80>)
  509a44:	4d12      	ldr	r5, [pc, #72]	@ (509a90 <ota_fw_upgrade_verify+0x84>)
  509a46:	4608      	mov	r0, r1
  509a48:	47a8      	blx	r5
  509a4a:	6a70      	ldr	r0, [r6, #36]	@ 0x24
  509a4c:	1b03      	subs	r3, r0, r4
  509a4e:	4258      	negs	r0, r3
  509a50:	4158      	adcs	r0, r3
  509a52:	f50d 7d03 	add.w	sp, sp, #524	@ 0x20c
  509a56:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
  509a5a:	f500 7700 	add.w	r7, r0, #512	@ 0x200
  509a5e:	42af      	cmp	r7, r5
  509a60:	bf2c      	ite	cs
  509a62:	1a2d      	subcs	r5, r5, r0
  509a64:	f44f 7500 	movcc.w	r5, #512	@ 0x200
  509a68:	1cea      	adds	r2, r5, #3
  509a6a:	f022 0203 	bic.w	r2, r2, #3
  509a6e:	a902      	add	r1, sp, #8
  509a70:	47c8      	blx	r9
  509a72:	4620      	mov	r0, r4
  509a74:	b2aa      	uxth	r2, r5
  509a76:	a902      	add	r1, sp, #8
  509a78:	47c0      	blx	r8
  509a7a:	4604      	mov	r4, r0
  509a7c:	4638      	mov	r0, r7
  509a7e:	e7d6      	b.n	509a2e <ota_fw_upgrade_verify+0x22>
  509a80:	002112bc 	.word	0x002112bc
  509a84:	005087cd 	.word	0x005087cd
  509a88:	0003f211 	.word	0x0003f211
  509a8c:	0050c326 	.word	0x0050c326
  509a90:	000d3259 	.word	0x000d3259

00509a94 <dump_hex>:
  509a94:	b5f0      	push	{r4, r5, r6, r7, lr}
  509a96:	4604      	mov	r4, r0
  509a98:	b09b      	sub	sp, #108	@ 0x6c
  509a9a:	460d      	mov	r5, r1
  509a9c:	b361      	cbz	r1, 509af8 <dump_hex+0x64>
  509a9e:	4f1a      	ldr	r7, [pc, #104]	@ (509b08 <dump_hex+0x74>)
  509aa0:	4e1a      	ldr	r6, [pc, #104]	@ (509b0c <dump_hex+0x78>)
  509aa2:	2264      	movs	r2, #100	@ 0x64
  509aa4:	2100      	movs	r1, #0
  509aa6:	a801      	add	r0, sp, #4
  509aa8:	47b8      	blx	r7
  509aaa:	4620      	mov	r0, r4
  509aac:	aa01      	add	r2, sp, #4
  509aae:	2400      	movs	r4, #0
  509ab0:	f04f 0e20 	mov.w	lr, #32
  509ab4:	f810 cb01 	ldrb.w	ip, [r0], #1
  509ab8:	f882 e002 	strb.w	lr, [r2, #2]
  509abc:	f00c 030f 	and.w	r3, ip, #15
  509ac0:	ea4f 111c 	mov.w	r1, ip, lsr #4
  509ac4:	f1bc 0f9f 	cmp.w	ip, #159	@ 0x9f
  509ac8:	bf94      	ite	ls
  509aca:	3130      	addls	r1, #48	@ 0x30
  509acc:	3137      	addhi	r1, #55	@ 0x37
  509ace:	3401      	adds	r4, #1
  509ad0:	2b09      	cmp	r3, #9
  509ad2:	bf94      	ite	ls
  509ad4:	3330      	addls	r3, #48	@ 0x30
  509ad6:	3337      	addhi	r3, #55	@ 0x37
  509ad8:	42a5      	cmp	r5, r4
  509ada:	7011      	strb	r1, [r2, #0]
  509adc:	7053      	strb	r3, [r2, #1]
  509ade:	d00b      	beq.n	509af8 <dump_hex+0x64>
  509ae0:	2c20      	cmp	r4, #32
  509ae2:	f102 0203 	add.w	r2, r2, #3
  509ae6:	d1e5      	bne.n	509ab4 <dump_hex+0x20>
  509ae8:	2100      	movs	r1, #0
  509aea:	4604      	mov	r4, r0
  509aec:	4a08      	ldr	r2, [pc, #32]	@ (509b10 <dump_hex+0x7c>)
  509aee:	ab01      	add	r3, sp, #4
  509af0:	4608      	mov	r0, r1
  509af2:	3d20      	subs	r5, #32
  509af4:	47b0      	blx	r6
  509af6:	e7d4      	b.n	509aa2 <dump_hex+0xe>
  509af8:	2100      	movs	r1, #0
  509afa:	4a05      	ldr	r2, [pc, #20]	@ (509b10 <dump_hex+0x7c>)
  509afc:	4c03      	ldr	r4, [pc, #12]	@ (509b0c <dump_hex+0x78>)
  509afe:	ab01      	add	r3, sp, #4
  509b00:	4608      	mov	r0, r1
  509b02:	47a0      	blx	r4
  509b04:	b01b      	add	sp, #108	@ 0x6c
  509b06:	bdf0      	pop	{r4, r5, r6, r7, pc}
  509b08:	00006d41 	.word	0x00006d41
  509b0c:	000d3259 	.word	0x000d3259
  509b10:	0050c3ac 	.word	0x0050c3ac

00509b14 <ota_sec_fw_upgrade_verify>:
  509b14:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  509b18:	f5ad 7d2f 	sub.w	sp, sp, #700	@ 0x2bc
  509b1c:	af02      	add	r7, sp, #8
  509b1e:	f8df 80ec 	ldr.w	r8, [pc, #236]	@ 509c0c <ota_sec_fw_upgrade_verify+0xf8>
  509b22:	4b3b      	ldr	r3, [pc, #236]	@ (509c10 <ota_sec_fw_upgrade_verify+0xfc>)
  509b24:	f8d8 6018 	ldr.w	r6, [r8, #24]
  509b28:	2244      	movs	r2, #68	@ 0x44
  509b2a:	2100      	movs	r1, #0
  509b2c:	4638      	mov	r0, r7
  509b2e:	4798      	blx	r3
  509b30:	4b38      	ldr	r3, [pc, #224]	@ (509c14 <ota_sec_fw_upgrade_verify+0x100>)
  509b32:	a813      	add	r0, sp, #76	@ 0x4c
  509b34:	4798      	blx	r3
  509b36:	4b38      	ldr	r3, [pc, #224]	@ (509c18 <ota_sec_fw_upgrade_verify+0x104>)
  509b38:	2100      	movs	r1, #0
  509b3a:	a813      	add	r0, sp, #76	@ 0x4c
  509b3c:	4798      	blx	r3
  509b3e:	f1c6 0a40 	rsb	sl, r6, #64	@ 0x40
  509b42:	2400      	movs	r4, #0
  509b44:	44ba      	add	sl, r7
  509b46:	42b4      	cmp	r4, r6
  509b48:	d32e      	bcc.n	509ba8 <ota_sec_fw_upgrade_verify+0x94>
  509b4a:	4b34      	ldr	r3, [pc, #208]	@ (509c1c <ota_sec_fw_upgrade_verify+0x108>)
  509b4c:	4d34      	ldr	r5, [pc, #208]	@ (509c20 <ota_sec_fw_upgrade_verify+0x10c>)
  509b4e:	4c35      	ldr	r4, [pc, #212]	@ (509c24 <ota_sec_fw_upgrade_verify+0x110>)
  509b50:	a92e      	add	r1, sp, #184	@ 0xb8
  509b52:	a813      	add	r0, sp, #76	@ 0x4c
  509b54:	4798      	blx	r3
  509b56:	2100      	movs	r1, #0
  509b58:	4a33      	ldr	r2, [pc, #204]	@ (509c28 <ota_sec_fw_upgrade_verify+0x114>)
  509b5a:	4608      	mov	r0, r1
  509b5c:	47a8      	blx	r5
  509b5e:	a82e      	add	r0, sp, #184	@ 0xb8
  509b60:	2120      	movs	r1, #32
  509b62:	47a0      	blx	r4
  509b64:	2100      	movs	r1, #0
  509b66:	f8d8 3270 	ldr.w	r3, [r8, #624]	@ 0x270
  509b6a:	4a30      	ldr	r2, [pc, #192]	@ (509c2c <ota_sec_fw_upgrade_verify+0x118>)
  509b6c:	4608      	mov	r0, r1
  509b6e:	47a8      	blx	r5
  509b70:	f8d8 0270 	ldr.w	r0, [r8, #624]	@ 0x270
  509b74:	2160      	movs	r1, #96	@ 0x60
  509b76:	47a0      	blx	r4
  509b78:	2100      	movs	r1, #0
  509b7a:	4a2d      	ldr	r2, [pc, #180]	@ (509c30 <ota_sec_fw_upgrade_verify+0x11c>)
  509b7c:	4608      	mov	r0, r1
  509b7e:	47a8      	blx	r5
  509b80:	4638      	mov	r0, r7
  509b82:	2140      	movs	r1, #64	@ 0x40
  509b84:	47a0      	blx	r4
  509b86:	f8d8 2270 	ldr.w	r2, [r8, #624]	@ 0x270
  509b8a:	4b2a      	ldr	r3, [pc, #168]	@ (509c34 <ota_sec_fw_upgrade_verify+0x120>)
  509b8c:	4639      	mov	r1, r7
  509b8e:	a82e      	add	r0, sp, #184	@ 0xb8
  509b90:	4798      	blx	r3
  509b92:	2100      	movs	r1, #0
  509b94:	b2c4      	uxtb	r4, r0
  509b96:	4a28      	ldr	r2, [pc, #160]	@ (509c38 <ota_sec_fw_upgrade_verify+0x124>)
  509b98:	4623      	mov	r3, r4
  509b9a:	4608      	mov	r0, r1
  509b9c:	47a8      	blx	r5
  509b9e:	4620      	mov	r0, r4
  509ba0:	f50d 7d2f 	add.w	sp, sp, #700	@ 0x2bc
  509ba4:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
  509ba8:	f504 7b00 	add.w	fp, r4, #512	@ 0x200
  509bac:	45b3      	cmp	fp, r6
  509bae:	bf2c      	ite	cs
  509bb0:	1b35      	subcs	r5, r6, r4
  509bb2:	f44f 7500 	movcc.w	r5, #512	@ 0x200
  509bb6:	f105 0903 	add.w	r9, r5, #3
  509bba:	f029 0903 	bic.w	r9, r9, #3
  509bbe:	4b1f      	ldr	r3, [pc, #124]	@ (509c3c <ota_sec_fw_upgrade_verify+0x128>)
  509bc0:	464a      	mov	r2, r9
  509bc2:	a92e      	add	r1, sp, #184	@ 0xb8
  509bc4:	4620      	mov	r0, r4
  509bc6:	4798      	blx	r3
  509bc8:	4581      	cmp	r9, r0
  509bca:	d00d      	beq.n	509be8 <ota_sec_fw_upgrade_verify+0xd4>
  509bcc:	2100      	movs	r1, #0
  509bce:	4623      	mov	r3, r4
  509bd0:	4a1b      	ldr	r2, [pc, #108]	@ (509c40 <ota_sec_fw_upgrade_verify+0x12c>)
  509bd2:	4c13      	ldr	r4, [pc, #76]	@ (509c20 <ota_sec_fw_upgrade_verify+0x10c>)
  509bd4:	9500      	str	r5, [sp, #0]
  509bd6:	4608      	mov	r0, r1
  509bd8:	47a0      	blx	r4
  509bda:	4b1a      	ldr	r3, [pc, #104]	@ (509c44 <ota_sec_fw_upgrade_verify+0x130>)
  509bdc:	462a      	mov	r2, r5
  509bde:	a92e      	add	r1, sp, #184	@ 0xb8
  509be0:	a813      	add	r0, sp, #76	@ 0x4c
  509be2:	4798      	blx	r3
  509be4:	465c      	mov	r4, fp
  509be6:	e7ae      	b.n	509b46 <ota_sec_fw_upgrade_verify+0x32>
  509be8:	1962      	adds	r2, r4, r5
  509bea:	f1a6 0140 	sub.w	r1, r6, #64	@ 0x40
  509bee:	428a      	cmp	r2, r1
  509bf0:	d3f3      	bcc.n	509bda <ota_sec_fw_upgrade_verify+0xc6>
  509bf2:	ab2e      	add	r3, sp, #184	@ 0xb8
  509bf4:	2500      	movs	r5, #0
  509bf6:	42a2      	cmp	r2, r4
  509bf8:	d9ef      	bls.n	509bda <ota_sec_fw_upgrade_verify+0xc6>
  509bfa:	42a1      	cmp	r1, r4
  509bfc:	bf9a      	itte	ls
  509bfe:	7818      	ldrbls	r0, [r3, #0]
  509c00:	f80a 0004 	strbls.w	r0, [sl, r4]
  509c04:	3501      	addhi	r5, #1
  509c06:	3401      	adds	r4, #1
  509c08:	3301      	adds	r3, #1
  509c0a:	e7f4      	b.n	509bf6 <ota_sec_fw_upgrade_verify+0xe2>
  509c0c:	002112bc 	.word	0x002112bc
  509c10:	00006d41 	.word	0x00006d41
  509c14:	00509c49 	.word	0x00509c49
  509c18:	00509c55 	.word	0x00509c55
  509c1c:	0050a415 	.word	0x0050a415
  509c20:	000d3259 	.word	0x000d3259
  509c24:	00509a95 	.word	0x00509a95
  509c28:	0050c3d2 	.word	0x0050c3d2
  509c2c:	0050c3d9 	.word	0x0050c3d9
  509c30:	0050c3e8 	.word	0x0050c3e8
  509c34:	00508f01 	.word	0x00508f01
  509c38:	0050c3f4 	.word	0x0050c3f4
  509c3c:	005087cd 	.word	0x005087cd
  509c40:	0050c3b0 	.word	0x0050c3b0
  509c44:	0050a389 	.word	0x0050a389

00509c48 <mbedtls_sha256_init>:
  509c48:	4b01      	ldr	r3, [pc, #4]	@ (509c50 <mbedtls_sha256_init+0x8>)
  509c4a:	226c      	movs	r2, #108	@ 0x6c
  509c4c:	2100      	movs	r1, #0
  509c4e:	4718      	bx	r3
  509c50:	00006d41 	.word	0x00006d41

00509c54 <mbedtls_sha256_starts_ret>:
  509c54:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  509c58:	4603      	mov	r3, r0
  509c5a:	b1c1      	cbz	r1, 509c8e <mbedtls_sha256_starts_ret+0x3a>
  509c5c:	f8df 8048 	ldr.w	r8, [pc, #72]	@ 509ca8 <mbedtls_sha256_starts_ret+0x54>
  509c60:	f8df e048 	ldr.w	lr, [pc, #72]	@ 509cac <mbedtls_sha256_starts_ret+0x58>
  509c64:	f8df c048 	ldr.w	ip, [pc, #72]	@ 509cb0 <mbedtls_sha256_starts_ret+0x5c>
  509c68:	4f12      	ldr	r7, [pc, #72]	@ (509cb4 <mbedtls_sha256_starts_ret+0x60>)
  509c6a:	4e13      	ldr	r6, [pc, #76]	@ (509cb8 <mbedtls_sha256_starts_ret+0x64>)
  509c6c:	4d13      	ldr	r5, [pc, #76]	@ (509cbc <mbedtls_sha256_starts_ret+0x68>)
  509c6e:	4c14      	ldr	r4, [pc, #80]	@ (509cc0 <mbedtls_sha256_starts_ret+0x6c>)
  509c70:	4a14      	ldr	r2, [pc, #80]	@ (509cc4 <mbedtls_sha256_starts_ret+0x70>)
  509c72:	6699      	str	r1, [r3, #104]	@ 0x68
  509c74:	2000      	movs	r0, #0
  509c76:	e9c3 0000 	strd	r0, r0, [r3]
  509c7a:	e9c3 8e02 	strd	r8, lr, [r3, #8]
  509c7e:	e9c3 c704 	strd	ip, r7, [r3, #16]
  509c82:	e9c3 6506 	strd	r6, r5, [r3, #24]
  509c86:	e9c3 4208 	strd	r4, r2, [r3, #32]
  509c8a:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  509c8e:	f8df 8038 	ldr.w	r8, [pc, #56]	@ 509cc8 <mbedtls_sha256_starts_ret+0x74>
  509c92:	f8df e038 	ldr.w	lr, [pc, #56]	@ 509ccc <mbedtls_sha256_starts_ret+0x78>
  509c96:	f8df c038 	ldr.w	ip, [pc, #56]	@ 509cd0 <mbedtls_sha256_starts_ret+0x7c>
  509c9a:	4f0e      	ldr	r7, [pc, #56]	@ (509cd4 <mbedtls_sha256_starts_ret+0x80>)
  509c9c:	4e0e      	ldr	r6, [pc, #56]	@ (509cd8 <mbedtls_sha256_starts_ret+0x84>)
  509c9e:	4d0f      	ldr	r5, [pc, #60]	@ (509cdc <mbedtls_sha256_starts_ret+0x88>)
  509ca0:	4c0f      	ldr	r4, [pc, #60]	@ (509ce0 <mbedtls_sha256_starts_ret+0x8c>)
  509ca2:	4a10      	ldr	r2, [pc, #64]	@ (509ce4 <mbedtls_sha256_starts_ret+0x90>)
  509ca4:	e7e5      	b.n	509c72 <mbedtls_sha256_starts_ret+0x1e>
  509ca6:	bf00      	nop
  509ca8:	c1059ed8 	.word	0xc1059ed8
  509cac:	367cd507 	.word	0x367cd507
  509cb0:	3070dd17 	.word	0x3070dd17
  509cb4:	f70e5939 	.word	0xf70e5939
  509cb8:	ffc00b31 	.word	0xffc00b31
  509cbc:	68581511 	.word	0x68581511
  509cc0:	64f98fa7 	.word	0x64f98fa7
  509cc4:	befa4fa4 	.word	0xbefa4fa4
  509cc8:	6a09e667 	.word	0x6a09e667
  509ccc:	bb67ae85 	.word	0xbb67ae85
  509cd0:	3c6ef372 	.word	0x3c6ef372
  509cd4:	a54ff53a 	.word	0xa54ff53a
  509cd8:	510e527f 	.word	0x510e527f
  509cdc:	9b05688c 	.word	0x9b05688c
  509ce0:	1f83d9ab 	.word	0x1f83d9ab
  509ce4:	5be0cd19 	.word	0x5be0cd19

00509ce8 <mbedtls_internal_sha256_process>:
  509ce8:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
  509cec:	b0d1      	sub	sp, #324	@ 0x144
  509cee:	1d03      	adds	r3, r0, #4
  509cf0:	9305      	str	r3, [sp, #20]
  509cf2:	ab08      	add	r3, sp, #32
  509cf4:	9301      	str	r3, [sp, #4]
  509cf6:	f100 0324 	add.w	r3, r0, #36	@ 0x24
  509cfa:	9306      	str	r3, [sp, #24]
  509cfc:	9a01      	ldr	r2, [sp, #4]
  509cfe:	9b05      	ldr	r3, [sp, #20]
  509d00:	f853 0f04 	ldr.w	r0, [r3, #4]!
  509d04:	f842 0b04 	str.w	r0, [r2], #4
  509d08:	9806      	ldr	r0, [sp, #24]
  509d0a:	4298      	cmp	r0, r3
  509d0c:	d1f8      	bne.n	509d00 <mbedtls_internal_sha256_process+0x18>
  509d0e:	f10d 0940 	add.w	r9, sp, #64	@ 0x40
  509d12:	f101 0040 	add.w	r0, r1, #64	@ 0x40
  509d16:	464a      	mov	r2, r9
  509d18:	784b      	ldrb	r3, [r1, #1]
  509d1a:	780c      	ldrb	r4, [r1, #0]
  509d1c:	041b      	lsls	r3, r3, #16
  509d1e:	ea43 6304 	orr.w	r3, r3, r4, lsl #24
  509d22:	78cc      	ldrb	r4, [r1, #3]
  509d24:	4323      	orrs	r3, r4
  509d26:	788c      	ldrb	r4, [r1, #2]
  509d28:	3104      	adds	r1, #4
  509d2a:	ea43 2304 	orr.w	r3, r3, r4, lsl #8
  509d2e:	4288      	cmp	r0, r1
  509d30:	f842 3b04 	str.w	r3, [r2], #4
  509d34:	d1f0      	bne.n	509d18 <mbedtls_internal_sha256_process+0x30>
  509d36:	9b01      	ldr	r3, [sp, #4]
  509d38:	9a01      	ldr	r2, [sp, #4]
  509d3a:	9901      	ldr	r1, [sp, #4]
  509d3c:	4897      	ldr	r0, [pc, #604]	@ (509f9c <mbedtls_internal_sha256_process+0x2b4>)
  509d3e:	f8d3 c01c 	ldr.w	ip, [r3, #28]
  509d42:	f8d3 8010 	ldr.w	r8, [r3, #16]
  509d46:	6892      	ldr	r2, [r2, #8]
  509d48:	68c9      	ldr	r1, [r1, #12]
  509d4a:	9002      	str	r0, [sp, #8]
  509d4c:	e9d3 6b05 	ldrd	r6, fp, [r3, #20]
  509d50:	e9d3 7300 	ldrd	r7, r3, [r3]
  509d54:	46ca      	mov	sl, r9
  509d56:	4686      	mov	lr, r0
  509d58:	f8de 0000 	ldr.w	r0, [lr]
  509d5c:	f8da 4000 	ldr.w	r4, [sl]
  509d60:	ea4f 25f8 	mov.w	r5, r8, ror #11
  509d64:	ea85 15b8 	eor.w	r5, r5, r8, ror #6
  509d68:	4420      	add	r0, r4
  509d6a:	ea8b 0406 	eor.w	r4, fp, r6
  509d6e:	ea85 6578 	eor.w	r5, r5, r8, ror #25
  509d72:	ea04 0408 	and.w	r4, r4, r8
  509d76:	ea84 040b 	eor.w	r4, r4, fp
  509d7a:	4428      	add	r0, r5
  509d7c:	4420      	add	r0, r4
  509d7e:	4460      	add	r0, ip
  509d80:	ea4f 3c77 	mov.w	ip, r7, ror #13
  509d84:	ea8c 0cb7 	eor.w	ip, ip, r7, ror #2
  509d88:	ea8c 5cb7 	eor.w	ip, ip, r7, ror #22
  509d8c:	4401      	add	r1, r0
  509d8e:	4484      	add	ip, r0
  509d90:	ea47 0003 	orr.w	r0, r7, r3
  509d94:	ea07 0403 	and.w	r4, r7, r3
  509d98:	4010      	ands	r0, r2
  509d9a:	4320      	orrs	r0, r4
  509d9c:	4484      	add	ip, r0
  509d9e:	f8da 4004 	ldr.w	r4, [sl, #4]
  509da2:	f8de 0004 	ldr.w	r0, [lr, #4]
  509da6:	4420      	add	r0, r4
  509da8:	ea88 0406 	eor.w	r4, r8, r6
  509dac:	400c      	ands	r4, r1
  509dae:	4074      	eors	r4, r6
  509db0:	4458      	add	r0, fp
  509db2:	4420      	add	r0, r4
  509db4:	ea4f 24f1 	mov.w	r4, r1, ror #11
  509db8:	ea84 14b1 	eor.w	r4, r4, r1, ror #6
  509dbc:	ea4f 357c 	mov.w	r5, ip, ror #13
  509dc0:	ea84 6471 	eor.w	r4, r4, r1, ror #25
  509dc4:	ea85 05bc 	eor.w	r5, r5, ip, ror #2
  509dc8:	4420      	add	r0, r4
  509dca:	ea85 55bc 	eor.w	r5, r5, ip, ror #22
  509dce:	4402      	add	r2, r0
  509dd0:	4405      	add	r5, r0
  509dd2:	ea4c 0007 	orr.w	r0, ip, r7
  509dd6:	ea0c 0407 	and.w	r4, ip, r7
  509dda:	4018      	ands	r0, r3
  509ddc:	4320      	orrs	r0, r4
  509dde:	4405      	add	r5, r0
  509de0:	f8da 4008 	ldr.w	r4, [sl, #8]
  509de4:	f8de 0008 	ldr.w	r0, [lr, #8]
  509de8:	4420      	add	r0, r4
  509dea:	ea81 0408 	eor.w	r4, r1, r8
  509dee:	4014      	ands	r4, r2
  509df0:	ea84 0408 	eor.w	r4, r4, r8
  509df4:	4430      	add	r0, r6
  509df6:	4420      	add	r0, r4
  509df8:	ea4f 24f2 	mov.w	r4, r2, ror #11
  509dfc:	ea84 14b2 	eor.w	r4, r4, r2, ror #6
  509e00:	ea84 6472 	eor.w	r4, r4, r2, ror #25
  509e04:	4420      	add	r0, r4
  509e06:	ea4f 3475 	mov.w	r4, r5, ror #13
  509e0a:	ea84 04b5 	eor.w	r4, r4, r5, ror #2
  509e0e:	ea84 54b5 	eor.w	r4, r4, r5, ror #22
  509e12:	4403      	add	r3, r0
  509e14:	4404      	add	r4, r0
  509e16:	ea4c 0005 	orr.w	r0, ip, r5
  509e1a:	ea0c 0605 	and.w	r6, ip, r5
  509e1e:	4038      	ands	r0, r7
  509e20:	4330      	orrs	r0, r6
  509e22:	4404      	add	r4, r0
  509e24:	f8da 600c 	ldr.w	r6, [sl, #12]
  509e28:	f8de 000c 	ldr.w	r0, [lr, #12]
  509e2c:	4406      	add	r6, r0
  509e2e:	4446      	add	r6, r8
  509e30:	ea81 0802 	eor.w	r8, r1, r2
  509e34:	ea08 0803 	and.w	r8, r8, r3
  509e38:	ea4f 20f3 	mov.w	r0, r3, ror #11
  509e3c:	ea88 0801 	eor.w	r8, r8, r1
  509e40:	ea80 10b3 	eor.w	r0, r0, r3, ror #6
  509e44:	ea80 6073 	eor.w	r0, r0, r3, ror #25
  509e48:	4446      	add	r6, r8
  509e4a:	4406      	add	r6, r0
  509e4c:	ea4f 3074 	mov.w	r0, r4, ror #13
  509e50:	ea80 00b4 	eor.w	r0, r0, r4, ror #2
  509e54:	ea80 50b4 	eor.w	r0, r0, r4, ror #22
  509e58:	eb07 0806 	add.w	r8, r7, r6
  509e5c:	4430      	add	r0, r6
  509e5e:	ea45 0604 	orr.w	r6, r5, r4
  509e62:	ea05 0704 	and.w	r7, r5, r4
  509e66:	ea06 060c 	and.w	r6, r6, ip
  509e6a:	433e      	orrs	r6, r7
  509e6c:	4430      	add	r0, r6
  509e6e:	f8da 7010 	ldr.w	r7, [sl, #16]
  509e72:	f8de 6010 	ldr.w	r6, [lr, #16]
  509e76:	443e      	add	r6, r7
  509e78:	440e      	add	r6, r1
  509e7a:	ea82 0103 	eor.w	r1, r2, r3
  509e7e:	ea01 0108 	and.w	r1, r1, r8
  509e82:	4051      	eors	r1, r2
  509e84:	440e      	add	r6, r1
  509e86:	ea4f 21f8 	mov.w	r1, r8, ror #11
  509e8a:	ea81 11b8 	eor.w	r1, r1, r8, ror #6
  509e8e:	ea81 6178 	eor.w	r1, r1, r8, ror #25
  509e92:	440e      	add	r6, r1
  509e94:	ea4f 3170 	mov.w	r1, r0, ror #13
  509e98:	ea81 01b0 	eor.w	r1, r1, r0, ror #2
  509e9c:	ea81 51b0 	eor.w	r1, r1, r0, ror #22
  509ea0:	44b4      	add	ip, r6
  509ea2:	4431      	add	r1, r6
  509ea4:	ea44 0600 	orr.w	r6, r4, r0
  509ea8:	ea04 0700 	and.w	r7, r4, r0
  509eac:	402e      	ands	r6, r5
  509eae:	433e      	orrs	r6, r7
  509eb0:	4431      	add	r1, r6
  509eb2:	f8da 7014 	ldr.w	r7, [sl, #20]
  509eb6:	f8de 6014 	ldr.w	r6, [lr, #20]
  509eba:	443e      	add	r6, r7
  509ebc:	4416      	add	r6, r2
  509ebe:	ea83 0208 	eor.w	r2, r3, r8
  509ec2:	ea02 020c 	and.w	r2, r2, ip
  509ec6:	405a      	eors	r2, r3
  509ec8:	4416      	add	r6, r2
  509eca:	ea4f 22fc 	mov.w	r2, ip, ror #11
  509ece:	ea82 12bc 	eor.w	r2, r2, ip, ror #6
  509ed2:	ea82 627c 	eor.w	r2, r2, ip, ror #25
  509ed6:	4416      	add	r6, r2
  509ed8:	ea4f 3271 	mov.w	r2, r1, ror #13
  509edc:	ea82 02b1 	eor.w	r2, r2, r1, ror #2
  509ee0:	eb05 0b06 	add.w	fp, r5, r6
  509ee4:	ea82 52b1 	eor.w	r2, r2, r1, ror #22
  509ee8:	ea40 0501 	orr.w	r5, r0, r1
  509eec:	4432      	add	r2, r6
  509eee:	4025      	ands	r5, r4
  509ef0:	ea00 0601 	and.w	r6, r0, r1
  509ef4:	4335      	orrs	r5, r6
  509ef6:	442a      	add	r2, r5
  509ef8:	f8da 6018 	ldr.w	r6, [sl, #24]
  509efc:	f8de 5018 	ldr.w	r5, [lr, #24]
  509f00:	4435      	add	r5, r6
  509f02:	441d      	add	r5, r3
  509f04:	ea88 030c 	eor.w	r3, r8, ip
  509f08:	ea03 030b 	and.w	r3, r3, fp
  509f0c:	ea83 0308 	eor.w	r3, r3, r8
  509f10:	441d      	add	r5, r3
  509f12:	ea4f 23fb 	mov.w	r3, fp, ror #11
  509f16:	ea83 13bb 	eor.w	r3, r3, fp, ror #6
  509f1a:	ea83 637b 	eor.w	r3, r3, fp, ror #25
  509f1e:	441d      	add	r5, r3
  509f20:	ea4f 3372 	mov.w	r3, r2, ror #13
  509f24:	ea83 03b2 	eor.w	r3, r3, r2, ror #2
  509f28:	1966      	adds	r6, r4, r5
  509f2a:	ea83 53b2 	eor.w	r3, r3, r2, ror #22
  509f2e:	ea41 0402 	orr.w	r4, r1, r2
  509f32:	442b      	add	r3, r5
  509f34:	4004      	ands	r4, r0
  509f36:	ea01 0502 	and.w	r5, r1, r2
  509f3a:	432c      	orrs	r4, r5
  509f3c:	4423      	add	r3, r4
  509f3e:	f8da 501c 	ldr.w	r5, [sl, #28]
  509f42:	f8de 401c 	ldr.w	r4, [lr, #28]
  509f46:	442c      	add	r4, r5
  509f48:	ea8c 050b 	eor.w	r5, ip, fp
  509f4c:	4035      	ands	r5, r6
  509f4e:	4444      	add	r4, r8
  509f50:	ea85 050c 	eor.w	r5, r5, ip
  509f54:	442c      	add	r4, r5
  509f56:	ea4f 25f6 	mov.w	r5, r6, ror #11
  509f5a:	ea85 15b6 	eor.w	r5, r5, r6, ror #6
  509f5e:	ea85 6576 	eor.w	r5, r5, r6, ror #25
  509f62:	442c      	add	r4, r5
  509f64:	eb00 0804 	add.w	r8, r0, r4
  509f68:	ea4f 3073 	mov.w	r0, r3, ror #13
  509f6c:	ea80 00b3 	eor.w	r0, r0, r3, ror #2
  509f70:	ea80 50b3 	eor.w	r0, r0, r3, ror #22
  509f74:	4420      	add	r0, r4
  509f76:	ea42 0403 	orr.w	r4, r2, r3
  509f7a:	400c      	ands	r4, r1
  509f7c:	ea02 0503 	and.w	r5, r2, r3
  509f80:	432c      	orrs	r4, r5
  509f82:	1907      	adds	r7, r0, r4
  509f84:	4806      	ldr	r0, [pc, #24]	@ (509fa0 <mbedtls_internal_sha256_process+0x2b8>)
  509f86:	f10e 0e20 	add.w	lr, lr, #32
  509f8a:	4570      	cmp	r0, lr
  509f8c:	f10a 0a20 	add.w	sl, sl, #32
  509f90:	f47f aee2 	bne.w	509d58 <mbedtls_internal_sha256_process+0x70>
  509f94:	f109 00c0 	add.w	r0, r9, #192	@ 0xc0
  509f98:	9007      	str	r0, [sp, #28]
  509f9a:	e003      	b.n	509fa4 <mbedtls_internal_sha256_process+0x2bc>
  509f9c:	0050ae18 	.word	0x0050ae18
  509fa0:	0050ae58 	.word	0x0050ae58
  509fa4:	f8d9 0038 	ldr.w	r0, [r9, #56]	@ 0x38
  509fa8:	f8d9 5004 	ldr.w	r5, [r9, #4]
  509fac:	f8d9 4000 	ldr.w	r4, [r9]
  509fb0:	ea4f 4ef0 	mov.w	lr, r0, ror #19
  509fb4:	ea8e 4e70 	eor.w	lr, lr, r0, ror #17
  509fb8:	ea8e 2e90 	eor.w	lr, lr, r0, lsr #10
  509fbc:	f8d9 0024 	ldr.w	r0, [r9, #36]	@ 0x24
  509fc0:	4420      	add	r0, r4
  509fc2:	ea4f 44b5 	mov.w	r4, r5, ror #18
  509fc6:	ea84 14f5 	eor.w	r4, r4, r5, ror #7
  509fca:	ea84 04d5 	eor.w	r4, r4, r5, lsr #3
  509fce:	4470      	add	r0, lr
  509fd0:	4420      	add	r0, r4
  509fd2:	9004      	str	r0, [sp, #16]
  509fd4:	ea8b 0406 	eor.w	r4, fp, r6
  509fd8:	ea4f 20f8 	mov.w	r0, r8, ror #11
  509fdc:	ea80 10b8 	eor.w	r0, r0, r8, ror #6
  509fe0:	ea04 0408 	and.w	r4, r4, r8
  509fe4:	ea80 6078 	eor.w	r0, r0, r8, ror #25
  509fe8:	ea84 040b 	eor.w	r4, r4, fp
  509fec:	4404      	add	r4, r0
  509fee:	9802      	ldr	r0, [sp, #8]
  509ff0:	6c00      	ldr	r0, [r0, #64]	@ 0x40
  509ff2:	4404      	add	r4, r0
  509ff4:	9804      	ldr	r0, [sp, #16]
  509ff6:	f8c9 0040 	str.w	r0, [r9, #64]	@ 0x40
  509ffa:	4404      	add	r4, r0
  509ffc:	4464      	add	r4, ip
  509ffe:	eb01 0a04 	add.w	sl, r1, r4
  50a002:	ea4f 3077 	mov.w	r0, r7, ror #13
  50a006:	ea47 0103 	orr.w	r1, r7, r3
  50a00a:	ea07 0c03 	and.w	ip, r7, r3
  50a00e:	ea80 00b7 	eor.w	r0, r0, r7, ror #2
  50a012:	4011      	ands	r1, r2
  50a014:	ea41 010c 	orr.w	r1, r1, ip
  50a018:	ea80 50b7 	eor.w	r0, r0, r7, ror #22
  50a01c:	4408      	add	r0, r1
  50a01e:	f8d9 103c 	ldr.w	r1, [r9, #60]	@ 0x3c
  50a022:	ea4f 4cf1 	mov.w	ip, r1, ror #19
  50a026:	ea8c 4c71 	eor.w	ip, ip, r1, ror #17
  50a02a:	4420      	add	r0, r4
  50a02c:	ea8c 2c91 	eor.w	ip, ip, r1, lsr #10
  50a030:	f8d9 4008 	ldr.w	r4, [r9, #8]
  50a034:	f8d9 1028 	ldr.w	r1, [r9, #40]	@ 0x28
  50a038:	440d      	add	r5, r1
  50a03a:	ea4f 41b4 	mov.w	r1, r4, ror #18
  50a03e:	ea81 11f4 	eor.w	r1, r1, r4, ror #7
  50a042:	ea81 01d4 	eor.w	r1, r1, r4, lsr #3
  50a046:	4465      	add	r5, ip
  50a048:	440d      	add	r5, r1
  50a04a:	9902      	ldr	r1, [sp, #8]
  50a04c:	f8c9 5044 	str.w	r5, [r9, #68]	@ 0x44
  50a050:	6c49      	ldr	r1, [r1, #68]	@ 0x44
  50a052:	ea88 0c06 	eor.w	ip, r8, r6
  50a056:	ea0c 0c0a 	and.w	ip, ip, sl
  50a05a:	4459      	add	r1, fp
  50a05c:	4429      	add	r1, r5
  50a05e:	ea8c 0c06 	eor.w	ip, ip, r6
  50a062:	448c      	add	ip, r1
  50a064:	ea4f 21fa 	mov.w	r1, sl, ror #11
  50a068:	ea81 11ba 	eor.w	r1, r1, sl, ror #6
  50a06c:	ea81 617a 	eor.w	r1, r1, sl, ror #25
  50a070:	4461      	add	r1, ip
  50a072:	eb02 0b01 	add.w	fp, r2, r1
  50a076:	ea47 0c00 	orr.w	ip, r7, r0
  50a07a:	ea4f 3270 	mov.w	r2, r0, ror #13
  50a07e:	ea07 0e00 	and.w	lr, r7, r0
  50a082:	ea82 02b0 	eor.w	r2, r2, r0, ror #2
  50a086:	ea0c 0c03 	and.w	ip, ip, r3
  50a08a:	ea4c 0c0e 	orr.w	ip, ip, lr
  50a08e:	ea82 52b0 	eor.w	r2, r2, r0, ror #22
  50a092:	4462      	add	r2, ip
  50a094:	440a      	add	r2, r1
  50a096:	9904      	ldr	r1, [sp, #16]
  50a098:	f8d9 c00c 	ldr.w	ip, [r9, #12]
  50a09c:	ea4f 4ef1 	mov.w	lr, r1, ror #19
  50a0a0:	ea8e 4e71 	eor.w	lr, lr, r1, ror #17
  50a0a4:	ea8e 2e91 	eor.w	lr, lr, r1, lsr #10
  50a0a8:	f8d9 102c 	ldr.w	r1, [r9, #44]	@ 0x2c
  50a0ac:	440c      	add	r4, r1
  50a0ae:	ea4f 41bc 	mov.w	r1, ip, ror #18
  50a0b2:	ea81 11fc 	eor.w	r1, r1, ip, ror #7
  50a0b6:	ea81 01dc 	eor.w	r1, r1, ip, lsr #3
  50a0ba:	44a6      	add	lr, r4
  50a0bc:	448e      	add	lr, r1
  50a0be:	9902      	ldr	r1, [sp, #8]
  50a0c0:	f8c9 e048 	str.w	lr, [r9, #72]	@ 0x48
  50a0c4:	6c89      	ldr	r1, [r1, #72]	@ 0x48
  50a0c6:	ea88 040a 	eor.w	r4, r8, sl
  50a0ca:	ea04 040b 	and.w	r4, r4, fp
  50a0ce:	4431      	add	r1, r6
  50a0d0:	4471      	add	r1, lr
  50a0d2:	ea84 0408 	eor.w	r4, r4, r8
  50a0d6:	440c      	add	r4, r1
  50a0d8:	ea4f 21fb 	mov.w	r1, fp, ror #11
  50a0dc:	ea81 11bb 	eor.w	r1, r1, fp, ror #6
  50a0e0:	ea81 617b 	eor.w	r1, r1, fp, ror #25
  50a0e4:	4421      	add	r1, r4
  50a0e6:	440b      	add	r3, r1
  50a0e8:	9303      	str	r3, [sp, #12]
  50a0ea:	ea40 0402 	orr.w	r4, r0, r2
  50a0ee:	ea4f 3372 	mov.w	r3, r2, ror #13
  50a0f2:	ea00 0602 	and.w	r6, r0, r2
  50a0f6:	ea83 03b2 	eor.w	r3, r3, r2, ror #2
  50a0fa:	403c      	ands	r4, r7
  50a0fc:	4334      	orrs	r4, r6
  50a0fe:	ea83 53b2 	eor.w	r3, r3, r2, ror #22
  50a102:	4423      	add	r3, r4
  50a104:	440b      	add	r3, r1
  50a106:	f8d9 6010 	ldr.w	r6, [r9, #16]
  50a10a:	f8d9 1030 	ldr.w	r1, [r9, #48]	@ 0x30
  50a10e:	ea4f 44f5 	mov.w	r4, r5, ror #19
  50a112:	ea84 4475 	eor.w	r4, r4, r5, ror #17
  50a116:	ea84 2495 	eor.w	r4, r4, r5, lsr #10
  50a11a:	eb0c 0501 	add.w	r5, ip, r1
  50a11e:	ea4f 41b6 	mov.w	r1, r6, ror #18
  50a122:	ea81 11f6 	eor.w	r1, r1, r6, ror #7
  50a126:	ea81 01d6 	eor.w	r1, r1, r6, lsr #3
  50a12a:	4425      	add	r5, r4
  50a12c:	440d      	add	r5, r1
  50a12e:	9903      	ldr	r1, [sp, #12]
  50a130:	f8dd c00c 	ldr.w	ip, [sp, #12]
  50a134:	f8c9 504c 	str.w	r5, [r9, #76]	@ 0x4c
  50a138:	ea8a 040b 	eor.w	r4, sl, fp
  50a13c:	400c      	ands	r4, r1
  50a13e:	9902      	ldr	r1, [sp, #8]
  50a140:	6cc9      	ldr	r1, [r1, #76]	@ 0x4c
  50a142:	4441      	add	r1, r8
  50a144:	4429      	add	r1, r5
  50a146:	ea84 040a 	eor.w	r4, r4, sl
  50a14a:	440c      	add	r4, r1
  50a14c:	9903      	ldr	r1, [sp, #12]
  50a14e:	ea4f 21f1 	mov.w	r1, r1, ror #11
  50a152:	ea81 11bc 	eor.w	r1, r1, ip, ror #6
  50a156:	ea81 617c 	eor.w	r1, r1, ip, ror #25
  50a15a:	4421      	add	r1, r4
  50a15c:	eb07 0801 	add.w	r8, r7, r1
  50a160:	ea4f 3473 	mov.w	r4, r3, ror #13
  50a164:	ea42 0703 	orr.w	r7, r2, r3
  50a168:	ea02 0c03 	and.w	ip, r2, r3
  50a16c:	ea84 04b3 	eor.w	r4, r4, r3, ror #2
  50a170:	4007      	ands	r7, r0
  50a172:	ea47 070c 	orr.w	r7, r7, ip
  50a176:	ea84 54b3 	eor.w	r4, r4, r3, ror #22
  50a17a:	443c      	add	r4, r7
  50a17c:	440c      	add	r4, r1
  50a17e:	f8d9 7014 	ldr.w	r7, [r9, #20]
  50a182:	f8d9 1034 	ldr.w	r1, [r9, #52]	@ 0x34
  50a186:	ea4f 4cfe 	mov.w	ip, lr, ror #19
  50a18a:	ea8c 4c7e 	eor.w	ip, ip, lr, ror #17
  50a18e:	440e      	add	r6, r1
  50a190:	ea4f 41b7 	mov.w	r1, r7, ror #18
  50a194:	ea8c 2c9e 	eor.w	ip, ip, lr, lsr #10
  50a198:	ea81 11f7 	eor.w	r1, r1, r7, ror #7
  50a19c:	ea81 01d7 	eor.w	r1, r1, r7, lsr #3
  50a1a0:	4466      	add	r6, ip
  50a1a2:	440e      	add	r6, r1
  50a1a4:	9903      	ldr	r1, [sp, #12]
  50a1a6:	f8c9 6050 	str.w	r6, [r9, #80]	@ 0x50
  50a1aa:	ea8b 0c01 	eor.w	ip, fp, r1
  50a1ae:	9902      	ldr	r1, [sp, #8]
  50a1b0:	6d09      	ldr	r1, [r1, #80]	@ 0x50
  50a1b2:	ea0c 0c08 	and.w	ip, ip, r8
  50a1b6:	4431      	add	r1, r6
  50a1b8:	ea4f 2ef8 	mov.w	lr, r8, ror #11
  50a1bc:	ea8c 0c0b 	eor.w	ip, ip, fp
  50a1c0:	4451      	add	r1, sl
  50a1c2:	ea8e 1eb8 	eor.w	lr, lr, r8, ror #6
  50a1c6:	4461      	add	r1, ip
  50a1c8:	ea8e 6e78 	eor.w	lr, lr, r8, ror #25
  50a1cc:	448e      	add	lr, r1
  50a1ce:	eb00 0c0e 	add.w	ip, r0, lr
  50a1d2:	ea4f 3174 	mov.w	r1, r4, ror #13
  50a1d6:	ea43 0004 	orr.w	r0, r3, r4
  50a1da:	ea03 0a04 	and.w	sl, r3, r4
  50a1de:	ea81 01b4 	eor.w	r1, r1, r4, ror #2
  50a1e2:	4010      	ands	r0, r2
  50a1e4:	ea40 000a 	orr.w	r0, r0, sl
  50a1e8:	ea81 51b4 	eor.w	r1, r1, r4, ror #22
  50a1ec:	4401      	add	r1, r0
  50a1ee:	ea4f 40f5 	mov.w	r0, r5, ror #19
  50a1f2:	ea80 4075 	eor.w	r0, r0, r5, ror #17
  50a1f6:	ea80 2095 	eor.w	r0, r0, r5, lsr #10
  50a1fa:	f8d9 5038 	ldr.w	r5, [r9, #56]	@ 0x38
  50a1fe:	4471      	add	r1, lr
  50a200:	f8d9 e018 	ldr.w	lr, [r9, #24]
  50a204:	443d      	add	r5, r7
  50a206:	4405      	add	r5, r0
  50a208:	ea4f 40be 	mov.w	r0, lr, ror #18
  50a20c:	ea80 10fe 	eor.w	r0, r0, lr, ror #7
  50a210:	ea80 00de 	eor.w	r0, r0, lr, lsr #3
  50a214:	4405      	add	r5, r0
  50a216:	9803      	ldr	r0, [sp, #12]
  50a218:	f8c9 5054 	str.w	r5, [r9, #84]	@ 0x54
  50a21c:	ea80 0708 	eor.w	r7, r0, r8
  50a220:	ea07 070c 	and.w	r7, r7, ip
  50a224:	4047      	eors	r7, r0
  50a226:	9802      	ldr	r0, [sp, #8]
  50a228:	6d40      	ldr	r0, [r0, #84]	@ 0x54
  50a22a:	4428      	add	r0, r5
  50a22c:	4458      	add	r0, fp
  50a22e:	4407      	add	r7, r0
  50a230:	ea4f 20fc 	mov.w	r0, ip, ror #11
  50a234:	ea80 10bc 	eor.w	r0, r0, ip, ror #6
  50a238:	ea80 607c 	eor.w	r0, r0, ip, ror #25
  50a23c:	4438      	add	r0, r7
  50a23e:	eb02 0b00 	add.w	fp, r2, r0
  50a242:	ea44 0701 	orr.w	r7, r4, r1
  50a246:	ea4f 3271 	mov.w	r2, r1, ror #13
  50a24a:	ea04 0a01 	and.w	sl, r4, r1
  50a24e:	401f      	ands	r7, r3
  50a250:	ea82 02b1 	eor.w	r2, r2, r1, ror #2
  50a254:	ea47 070a 	orr.w	r7, r7, sl
  50a258:	ea82 52b1 	eor.w	r2, r2, r1, ror #22
  50a25c:	443a      	add	r2, r7
  50a25e:	4402      	add	r2, r0
  50a260:	ea4f 40f6 	mov.w	r0, r6, ror #19
  50a264:	ea80 4076 	eor.w	r0, r0, r6, ror #17
  50a268:	ea80 2096 	eor.w	r0, r0, r6, lsr #10
  50a26c:	f8d9 603c 	ldr.w	r6, [r9, #60]	@ 0x3c
  50a270:	f8d9 701c 	ldr.w	r7, [r9, #28]
  50a274:	f8dd a00c 	ldr.w	sl, [sp, #12]
  50a278:	4476      	add	r6, lr
  50a27a:	4406      	add	r6, r0
  50a27c:	ea4f 40b7 	mov.w	r0, r7, ror #18
  50a280:	ea80 10f7 	eor.w	r0, r0, r7, ror #7
  50a284:	ea80 00d7 	eor.w	r0, r0, r7, lsr #3
  50a288:	4406      	add	r6, r0
  50a28a:	9802      	ldr	r0, [sp, #8]
  50a28c:	f8c9 6058 	str.w	r6, [r9, #88]	@ 0x58
  50a290:	6d80      	ldr	r0, [r0, #88]	@ 0x58
  50a292:	ea88 0e0c 	eor.w	lr, r8, ip
  50a296:	4430      	add	r0, r6
  50a298:	ea0e 0e0b 	and.w	lr, lr, fp
  50a29c:	ea4f 26fb 	mov.w	r6, fp, ror #11
  50a2a0:	ea8e 0e08 	eor.w	lr, lr, r8
  50a2a4:	4450      	add	r0, sl
  50a2a6:	ea86 16bb 	eor.w	r6, r6, fp, ror #6
  50a2aa:	4470      	add	r0, lr
  50a2ac:	ea86 667b 	eor.w	r6, r6, fp, ror #25
  50a2b0:	4430      	add	r0, r6
  50a2b2:	181e      	adds	r6, r3, r0
  50a2b4:	ea41 0e02 	orr.w	lr, r1, r2
  50a2b8:	ea4f 3372 	mov.w	r3, r2, ror #13
  50a2bc:	ea0e 0e04 	and.w	lr, lr, r4
  50a2c0:	ea83 03b2 	eor.w	r3, r3, r2, ror #2
  50a2c4:	ea01 0a02 	and.w	sl, r1, r2
  50a2c8:	ea4e 0e0a 	orr.w	lr, lr, sl
  50a2cc:	ea83 53b2 	eor.w	r3, r3, r2, ror #22
  50a2d0:	4473      	add	r3, lr
  50a2d2:	4403      	add	r3, r0
  50a2d4:	ea4f 40f5 	mov.w	r0, r5, ror #19
  50a2d8:	ea80 4075 	eor.w	r0, r0, r5, ror #17
  50a2dc:	ea80 2095 	eor.w	r0, r0, r5, lsr #10
  50a2e0:	9d04      	ldr	r5, [sp, #16]
  50a2e2:	f8d9 e020 	ldr.w	lr, [r9, #32]
  50a2e6:	443d      	add	r5, r7
  50a2e8:	4405      	add	r5, r0
  50a2ea:	ea4f 40be 	mov.w	r0, lr, ror #18
  50a2ee:	ea80 10fe 	eor.w	r0, r0, lr, ror #7
  50a2f2:	ea80 00de 	eor.w	r0, r0, lr, lsr #3
  50a2f6:	4405      	add	r5, r0
  50a2f8:	9802      	ldr	r0, [sp, #8]
  50a2fa:	f8c9 505c 	str.w	r5, [r9, #92]	@ 0x5c
  50a2fe:	6dc0      	ldr	r0, [r0, #92]	@ 0x5c
  50a300:	ea8c 070b 	eor.w	r7, ip, fp
  50a304:	4428      	add	r0, r5
  50a306:	4037      	ands	r7, r6
  50a308:	ea4f 25f6 	mov.w	r5, r6, ror #11
  50a30c:	ea87 070c 	eor.w	r7, r7, ip
  50a310:	4440      	add	r0, r8
  50a312:	ea85 15b6 	eor.w	r5, r5, r6, ror #6
  50a316:	4438      	add	r0, r7
  50a318:	ea85 6576 	eor.w	r5, r5, r6, ror #25
  50a31c:	4428      	add	r0, r5
  50a31e:	eb04 0800 	add.w	r8, r4, r0
  50a322:	ea42 0503 	orr.w	r5, r2, r3
  50a326:	ea4f 3473 	mov.w	r4, r3, ror #13
  50a32a:	ea02 0703 	and.w	r7, r2, r3
  50a32e:	ea84 04b3 	eor.w	r4, r4, r3, ror #2
  50a332:	400d      	ands	r5, r1
  50a334:	433d      	orrs	r5, r7
  50a336:	ea84 54b3 	eor.w	r4, r4, r3, ror #22
  50a33a:	442c      	add	r4, r5
  50a33c:	1827      	adds	r7, r4, r0
  50a33e:	9802      	ldr	r0, [sp, #8]
  50a340:	3020      	adds	r0, #32
  50a342:	9002      	str	r0, [sp, #8]
  50a344:	9807      	ldr	r0, [sp, #28]
  50a346:	f109 0920 	add.w	r9, r9, #32
  50a34a:	4548      	cmp	r0, r9
  50a34c:	f47f ae2a 	bne.w	509fa4 <mbedtls_internal_sha256_process+0x2bc>
  50a350:	f8cd c03c 	str.w	ip, [sp, #60]	@ 0x3c
  50a354:	910b      	str	r1, [sp, #44]	@ 0x2c
  50a356:	f8cd b038 	str.w	fp, [sp, #56]	@ 0x38
  50a35a:	920a      	str	r2, [sp, #40]	@ 0x28
  50a35c:	960d      	str	r6, [sp, #52]	@ 0x34
  50a35e:	9309      	str	r3, [sp, #36]	@ 0x24
  50a360:	f8cd 8030 	str.w	r8, [sp, #48]	@ 0x30
  50a364:	9708      	str	r7, [sp, #32]
  50a366:	9b01      	ldr	r3, [sp, #4]
  50a368:	9905      	ldr	r1, [sp, #20]
  50a36a:	f853 2b04 	ldr.w	r2, [r3], #4
  50a36e:	9301      	str	r3, [sp, #4]
  50a370:	f851 3f04 	ldr.w	r3, [r1, #4]!
  50a374:	9105      	str	r1, [sp, #20]
  50a376:	4413      	add	r3, r2
  50a378:	600b      	str	r3, [r1, #0]
  50a37a:	9b06      	ldr	r3, [sp, #24]
  50a37c:	428b      	cmp	r3, r1
  50a37e:	d1f2      	bne.n	50a366 <mbedtls_internal_sha256_process+0x67e>
  50a380:	2000      	movs	r0, #0
  50a382:	b051      	add	sp, #324	@ 0x144
  50a384:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}

0050a388 <mbedtls_sha256_update_ret>:
  50a388:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  50a38c:	4605      	mov	r5, r0
  50a38e:	460e      	mov	r6, r1
  50a390:	4614      	mov	r4, r2
  50a392:	2a00      	cmp	r2, #0
  50a394:	d037      	beq.n	50a406 <mbedtls_sha256_update_ret+0x7e>
  50a396:	6803      	ldr	r3, [r0, #0]
  50a398:	f003 073f 	and.w	r7, r3, #63	@ 0x3f
  50a39c:	18d3      	adds	r3, r2, r3
  50a39e:	6003      	str	r3, [r0, #0]
  50a3a0:	bf22      	ittt	cs
  50a3a2:	6843      	ldrcs	r3, [r0, #4]
  50a3a4:	3301      	addcs	r3, #1
  50a3a6:	6043      	strcs	r3, [r0, #4]
  50a3a8:	b197      	cbz	r7, 50a3d0 <mbedtls_sha256_update_ret+0x48>
  50a3aa:	f1c7 0940 	rsb	r9, r7, #64	@ 0x40
  50a3ae:	454a      	cmp	r2, r9
  50a3b0:	d30e      	bcc.n	50a3d0 <mbedtls_sha256_update_ret+0x48>
  50a3b2:	f100 0828 	add.w	r8, r0, #40	@ 0x28
  50a3b6:	4b15      	ldr	r3, [pc, #84]	@ (50a40c <mbedtls_sha256_update_ret+0x84>)
  50a3b8:	464a      	mov	r2, r9
  50a3ba:	eb08 0007 	add.w	r0, r8, r7
  50a3be:	4798      	blx	r3
  50a3c0:	4b13      	ldr	r3, [pc, #76]	@ (50a410 <mbedtls_sha256_update_ret+0x88>)
  50a3c2:	4641      	mov	r1, r8
  50a3c4:	4628      	mov	r0, r5
  50a3c6:	4798      	blx	r3
  50a3c8:	443c      	add	r4, r7
  50a3ca:	444e      	add	r6, r9
  50a3cc:	3c40      	subs	r4, #64	@ 0x40
  50a3ce:	2700      	movs	r7, #0
  50a3d0:	f8df a03c 	ldr.w	sl, [pc, #60]	@ 50a410 <mbedtls_sha256_update_ret+0x88>
  50a3d4:	46a0      	mov	r8, r4
  50a3d6:	eb04 0906 	add.w	r9, r4, r6
  50a3da:	e003      	b.n	50a3e4 <mbedtls_sha256_update_ret+0x5c>
  50a3dc:	4628      	mov	r0, r5
  50a3de:	47d0      	blx	sl
  50a3e0:	f1a8 0840 	sub.w	r8, r8, #64	@ 0x40
  50a3e4:	f1b8 0f3f 	cmp.w	r8, #63	@ 0x3f
  50a3e8:	eba9 0108 	sub.w	r1, r9, r8
  50a3ec:	d8f6      	bhi.n	50a3dc <mbedtls_sha256_update_ret+0x54>
  50a3ee:	09a1      	lsrs	r1, r4, #6
  50a3f0:	f06f 033f 	mvn.w	r3, #63	@ 0x3f
  50a3f4:	4359      	muls	r1, r3
  50a3f6:	1862      	adds	r2, r4, r1
  50a3f8:	d005      	beq.n	50a406 <mbedtls_sha256_update_ret+0x7e>
  50a3fa:	f105 0028 	add.w	r0, r5, #40	@ 0x28
  50a3fe:	4b03      	ldr	r3, [pc, #12]	@ (50a40c <mbedtls_sha256_update_ret+0x84>)
  50a400:	1a71      	subs	r1, r6, r1
  50a402:	4438      	add	r0, r7
  50a404:	4798      	blx	r3
  50a406:	2000      	movs	r0, #0
  50a408:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  50a40c:	00006d31 	.word	0x00006d31
  50a410:	00509ce9 	.word	0x00509ce9

0050a414 <mbedtls_sha256_finish_ret>:
  50a414:	6803      	ldr	r3, [r0, #0]
  50a416:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  50a41a:	f003 033f 	and.w	r3, r3, #63	@ 0x3f
  50a41e:	4604      	mov	r4, r0
  50a420:	1c58      	adds	r0, r3, #1
  50a422:	4423      	add	r3, r4
  50a424:	2280      	movs	r2, #128	@ 0x80
  50a426:	2838      	cmp	r0, #56	@ 0x38
  50a428:	f8df 80e8 	ldr.w	r8, [pc, #232]	@ 50a514 <mbedtls_sha256_finish_ret+0x100>
  50a42c:	4f3a      	ldr	r7, [pc, #232]	@ (50a518 <mbedtls_sha256_finish_ret+0x104>)
  50a42e:	f883 2028 	strb.w	r2, [r3, #40]	@ 0x28
  50a432:	460d      	mov	r5, r1
  50a434:	f104 0628 	add.w	r6, r4, #40	@ 0x28
  50a438:	d860      	bhi.n	50a4fc <mbedtls_sha256_finish_ret+0xe8>
  50a43a:	f1c0 0238 	rsb	r2, r0, #56	@ 0x38
  50a43e:	2100      	movs	r1, #0
  50a440:	4430      	add	r0, r6
  50a442:	47c0      	blx	r8
  50a444:	e9d4 3100 	ldrd	r3, r1, [r4]
  50a448:	0f5a      	lsrs	r2, r3, #29
  50a44a:	ea42 02c1 	orr.w	r2, r2, r1, lsl #3
  50a44e:	00db      	lsls	r3, r3, #3
  50a450:	ba1b      	rev	r3, r3
  50a452:	ba12      	rev	r2, r2
  50a454:	6663      	str	r3, [r4, #100]	@ 0x64
  50a456:	6622      	str	r2, [r4, #96]	@ 0x60
  50a458:	4631      	mov	r1, r6
  50a45a:	4620      	mov	r0, r4
  50a45c:	47b8      	blx	r7
  50a45e:	7ae3      	ldrb	r3, [r4, #11]
  50a460:	702b      	strb	r3, [r5, #0]
  50a462:	8963      	ldrh	r3, [r4, #10]
  50a464:	706b      	strb	r3, [r5, #1]
  50a466:	68a3      	ldr	r3, [r4, #8]
  50a468:	0a1b      	lsrs	r3, r3, #8
  50a46a:	70ab      	strb	r3, [r5, #2]
  50a46c:	68a3      	ldr	r3, [r4, #8]
  50a46e:	70eb      	strb	r3, [r5, #3]
  50a470:	7be3      	ldrb	r3, [r4, #15]
  50a472:	712b      	strb	r3, [r5, #4]
  50a474:	89e3      	ldrh	r3, [r4, #14]
  50a476:	716b      	strb	r3, [r5, #5]
  50a478:	68e3      	ldr	r3, [r4, #12]
  50a47a:	0a1b      	lsrs	r3, r3, #8
  50a47c:	71ab      	strb	r3, [r5, #6]
  50a47e:	68e3      	ldr	r3, [r4, #12]
  50a480:	71eb      	strb	r3, [r5, #7]
  50a482:	7ce3      	ldrb	r3, [r4, #19]
  50a484:	722b      	strb	r3, [r5, #8]
  50a486:	8a63      	ldrh	r3, [r4, #18]
  50a488:	726b      	strb	r3, [r5, #9]
  50a48a:	6923      	ldr	r3, [r4, #16]
  50a48c:	0a1b      	lsrs	r3, r3, #8
  50a48e:	72ab      	strb	r3, [r5, #10]
  50a490:	6923      	ldr	r3, [r4, #16]
  50a492:	72eb      	strb	r3, [r5, #11]
  50a494:	7de3      	ldrb	r3, [r4, #23]
  50a496:	732b      	strb	r3, [r5, #12]
  50a498:	8ae3      	ldrh	r3, [r4, #22]
  50a49a:	736b      	strb	r3, [r5, #13]
  50a49c:	6963      	ldr	r3, [r4, #20]
  50a49e:	0a1b      	lsrs	r3, r3, #8
  50a4a0:	73ab      	strb	r3, [r5, #14]
  50a4a2:	6963      	ldr	r3, [r4, #20]
  50a4a4:	73eb      	strb	r3, [r5, #15]
  50a4a6:	7ee3      	ldrb	r3, [r4, #27]
  50a4a8:	742b      	strb	r3, [r5, #16]
  50a4aa:	8b63      	ldrh	r3, [r4, #26]
  50a4ac:	746b      	strb	r3, [r5, #17]
  50a4ae:	69a3      	ldr	r3, [r4, #24]
  50a4b0:	0a1b      	lsrs	r3, r3, #8
  50a4b2:	74ab      	strb	r3, [r5, #18]
  50a4b4:	69a3      	ldr	r3, [r4, #24]
  50a4b6:	74eb      	strb	r3, [r5, #19]
  50a4b8:	7fe3      	ldrb	r3, [r4, #31]
  50a4ba:	752b      	strb	r3, [r5, #20]
  50a4bc:	8be3      	ldrh	r3, [r4, #30]
  50a4be:	756b      	strb	r3, [r5, #21]
  50a4c0:	69e3      	ldr	r3, [r4, #28]
  50a4c2:	0a1b      	lsrs	r3, r3, #8
  50a4c4:	75ab      	strb	r3, [r5, #22]
  50a4c6:	69e3      	ldr	r3, [r4, #28]
  50a4c8:	75eb      	strb	r3, [r5, #23]
  50a4ca:	f894 3023 	ldrb.w	r3, [r4, #35]	@ 0x23
  50a4ce:	762b      	strb	r3, [r5, #24]
  50a4d0:	8c63      	ldrh	r3, [r4, #34]	@ 0x22
  50a4d2:	766b      	strb	r3, [r5, #25]
  50a4d4:	6a23      	ldr	r3, [r4, #32]
  50a4d6:	0a1b      	lsrs	r3, r3, #8
  50a4d8:	76ab      	strb	r3, [r5, #26]
  50a4da:	6a23      	ldr	r3, [r4, #32]
  50a4dc:	76eb      	strb	r3, [r5, #27]
  50a4de:	6ea3      	ldr	r3, [r4, #104]	@ 0x68
  50a4e0:	b94b      	cbnz	r3, 50a4f6 <mbedtls_sha256_finish_ret+0xe2>
  50a4e2:	f894 3027 	ldrb.w	r3, [r4, #39]	@ 0x27
  50a4e6:	772b      	strb	r3, [r5, #28]
  50a4e8:	8ce3      	ldrh	r3, [r4, #38]	@ 0x26
  50a4ea:	776b      	strb	r3, [r5, #29]
  50a4ec:	6a63      	ldr	r3, [r4, #36]	@ 0x24
  50a4ee:	0a1b      	lsrs	r3, r3, #8
  50a4f0:	77ab      	strb	r3, [r5, #30]
  50a4f2:	6a63      	ldr	r3, [r4, #36]	@ 0x24
  50a4f4:	77eb      	strb	r3, [r5, #31]
  50a4f6:	2000      	movs	r0, #0
  50a4f8:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}
  50a4fc:	f1c0 0240 	rsb	r2, r0, #64	@ 0x40
  50a500:	2100      	movs	r1, #0
  50a502:	4430      	add	r0, r6
  50a504:	47c0      	blx	r8
  50a506:	4631      	mov	r1, r6
  50a508:	4620      	mov	r0, r4
  50a50a:	47b8      	blx	r7
  50a50c:	2238      	movs	r2, #56	@ 0x38
  50a50e:	2100      	movs	r1, #0
  50a510:	4630      	mov	r0, r6
  50a512:	e796      	b.n	50a442 <mbedtls_sha256_finish_ret+0x2e>
  50a514:	00006d41 	.word	0x00006d41
  50a518:	00509ce9 	.word	0x00509ce9

0050a51c <adva_lib_init>:
  50a51c:	201b      	movs	r0, #27
  50a51e:	f566 b8cb 	b.w	2706b8 <patch_lib_setEnabled>
	...

0050a524 <bt_lib_init>:
  50a524:	b510      	push	{r4, lr}
  50a526:	2019      	movs	r0, #25
  50a528:	f566 f8c6 	bl	2706b8 <patch_lib_setEnabled>
  50a52c:	4909      	ldr	r1, [pc, #36]	@ (50a554 <bt_lib_init+0x30>)
  50a52e:	2002      	movs	r0, #2
  50a530:	7008      	strb	r0, [r1, #0]
  50a532:	f7f8 fbb6 	bl	502ca2 <dhm_sco_apipe_len_patch_init>
  50a536:	f7f7 fdc5 	bl	5020c4 <lmulp_lcp_GetLcpInfo_patch_init>
  50a53a:	4907      	ldr	r1, [pc, #28]	@ (50a558 <bt_lib_init+0x34>)
  50a53c:	201e      	movs	r0, #30
  50a53e:	7008      	strb	r0, [r1, #0]
  50a540:	f7f7 ff7d 	bl	50243e <bcs_coex_gci_patch_init>
  50a544:	f7f7 fb00 	bl	501b48 <g_r_rc_cal_xtal_params_patch_init>
  50a548:	f7f7 ff8c 	bl	502464 <rfp_patch_init>
  50a54c:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  50a550:	f7f7 bb27 	b.w	501ba2 <pmu_sds_patch_init>
  50a554:	00201c3e 	.word	0x00201c3e
  50a558:	00205c1c 	.word	0x00205c1c

0050a55c <certification_lib_init>:
  50a55c:	b510      	push	{r4, lr}
  50a55e:	2023      	movs	r0, #35	@ 0x23
  50a560:	f566 f8aa 	bl	2706b8 <patch_lib_setEnabled>
  50a564:	4919      	ldr	r1, [pc, #100]	@ (50a5cc <certification_lib_init+0x70>)
  50a566:	4818      	ldr	r0, [pc, #96]	@ (50a5c8 <certification_lib_init+0x6c>)
  50a568:	4a1c      	ldr	r2, [pc, #112]	@ (50a5dc <certification_lib_init+0x80>)
  50a56a:	6008      	str	r0, [r1, #0]
  50a56c:	4819      	ldr	r0, [pc, #100]	@ (50a5d4 <certification_lib_init+0x78>)
  50a56e:	4918      	ldr	r1, [pc, #96]	@ (50a5d0 <certification_lib_init+0x74>)
  50a570:	6001      	str	r1, [r0, #0]
  50a572:	4919      	ldr	r1, [pc, #100]	@ (50a5d8 <certification_lib_init+0x7c>)
  50a574:	6051      	str	r1, [r2, #4]
  50a576:	491a      	ldr	r1, [pc, #104]	@ (50a5e0 <certification_lib_init+0x84>)
  50a578:	6241      	str	r1, [r0, #36]	@ 0x24
  50a57a:	491a      	ldr	r1, [pc, #104]	@ (50a5e4 <certification_lib_init+0x88>)
  50a57c:	880a      	ldrh	r2, [r1, #0]
  50a57e:	f042 0220 	orr.w	r2, r2, #32
  50a582:	800a      	strh	r2, [r1, #0]
  50a584:	4918      	ldr	r1, [pc, #96]	@ (50a5e8 <certification_lib_init+0x8c>)
  50a586:	f840 1c54 	str.w	r1, [r0, #-84]
  50a58a:	4918      	ldr	r1, [pc, #96]	@ (50a5ec <certification_lib_init+0x90>)
  50a58c:	680a      	ldr	r2, [r1, #0]
  50a58e:	f442 4200 	orr.w	r2, r2, #32768	@ 0x8000
  50a592:	600a      	str	r2, [r1, #0]
  50a594:	4916      	ldr	r1, [pc, #88]	@ (50a5f0 <certification_lib_init+0x94>)
  50a596:	64c1      	str	r1, [r0, #76]	@ 0x4c
  50a598:	4816      	ldr	r0, [pc, #88]	@ (50a5f4 <certification_lib_init+0x98>)
  50a59a:	2160      	movs	r1, #96	@ 0x60
  50a59c:	f241 0210 	movw	r2, #4112	@ 0x1010
  50a5a0:	6001      	str	r1, [r0, #0]
  50a5a2:	4815      	ldr	r0, [pc, #84]	@ (50a5f8 <certification_lib_init+0x9c>)
  50a5a4:	7881      	ldrb	r1, [r0, #2]
  50a5a6:	f021 0138 	bic.w	r1, r1, #56	@ 0x38
  50a5aa:	3108      	adds	r1, #8
  50a5ac:	7081      	strb	r1, [r0, #2]
  50a5ae:	4913      	ldr	r1, [pc, #76]	@ (50a5fc <certification_lib_init+0xa0>)
  50a5b0:	2000      	movs	r0, #0
  50a5b2:	7008      	strb	r0, [r1, #0]
  50a5b4:	4812      	ldr	r0, [pc, #72]	@ (50a600 <certification_lib_init+0xa4>)
  50a5b6:	6801      	ldr	r1, [r0, #0]
  50a5b8:	4391      	bics	r1, r2
  50a5ba:	6001      	str	r1, [r0, #0]
  50a5bc:	4911      	ldr	r1, [pc, #68]	@ (50a604 <certification_lib_init+0xa8>)
  50a5be:	f64f 70fa 	movw	r0, #65530	@ 0xfffa
  50a5c2:	6008      	str	r0, [r1, #0]
  50a5c4:	bd10      	pop	{r4, pc}
  50a5c6:	0000      	.short	0x0000
  50a5c8:	0050415d 	.word	0x0050415d
  50a5cc:	002067ac 	.word	0x002067ac
  50a5d0:	00503625 	.word	0x00503625
  50a5d4:	00208130 	.word	0x00208130
  50a5d8:	005037f9 	.word	0x005037f9
  50a5dc:	00206d28 	.word	0x00206d28
  50a5e0:	00503a41 	.word	0x00503a41
  50a5e4:	00201bb7 	.word	0x00201bb7
  50a5e8:	00503dcd 	.word	0x00503dcd
  50a5ec:	00201bc4 	.word	0x00201bc4
  50a5f0:	00501fed 	.word	0x00501fed
  50a5f4:	00200d80 	.word	0x00200d80
  50a5f8:	00205d3e 	.word	0x00205d3e
  50a5fc:	002072bc 	.word	0x002072bc
  50a600:	00202908 	.word	0x00202908
  50a604:	00205da8 	.word	0x00205da8

0050a608 <common_lib_init>:
  50a608:	b510      	push	{r4, lr}
  50a60a:	2017      	movs	r0, #23
  50a60c:	f566 f854 	bl	2706b8 <patch_lib_setEnabled>
  50a610:	f7fa fb7b 	bl	504d0a <postConfig_patch_OCF_init>
  50a614:	f7fa fb02 	bl	504c1c <switch_pll_reset_signal_to_be_driven_by_crystal>
  50a618:	f7fa fb06 	bl	504c28 <speed_up_xtal_32k_warm_up_time_patch>
  50a61c:	f7fa fb08 	bl	504c30 <set_default_pause_clock_value_to_4MHz_patch>
  50a620:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  50a624:	f7fa bb08 	b.w	504c38 <set_SBC_default_max_audio_bitpool_patch_init>

0050a628 <foundation_lib_init>:
  50a628:	b510      	push	{r4, lr}
  50a62a:	2018      	movs	r0, #24
  50a62c:	f566 f844 	bl	2706b8 <patch_lib_setEnabled>
  50a630:	f7fa fd1d 	bl	50506e <pmu_epds_patch_init>
  50a634:	f7f7 fab5 	bl	501ba2 <pmu_sds_patch_init>
  50a638:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  50a63c:	f7fa bc1c 	b.w	504e78 <hid_off_sleep_patch_init>

0050a640 <mpaf_lib_init>:
  50a640:	b510      	push	{r4, lr}
  50a642:	201c      	movs	r0, #28
  50a644:	f566 f838 	bl	2706b8 <patch_lib_setEnabled>
  50a648:	f7fb f975 	bl	505936 <avct_l2c_br_appl_hook_init>
  50a64c:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  50a650:	f7fb ba45 	b.w	505ade <wiced_lite_host_configure_exit_hook_init>

0050a654 <special_hw_lib_init>:
  50a654:	b510      	push	{r4, lr}
  50a656:	201a      	movs	r0, #26
  50a658:	f566 f82e 	bl	2706b8 <patch_lib_setEnabled>
  50a65c:	f7fc feec 	bl	507438 <tca_patch_init>
  50a660:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  50a664:	f506 bcf1 	b.w	21104a <rfm_Radio_patch_init>

0050a668 <wiced_blurtooth_lib_init>:
  50a668:	b510      	push	{r4, lr}
  50a66a:	2011      	movs	r0, #17
  50a66c:	f566 f824 	bl	2706b8 <patch_lib_setEnabled>
  50a670:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  50a674:	4801      	ldr	r0, [pc, #4]	@ (50a67c <wiced_blurtooth_lib_init+0x14>)
  50a676:	f7fb bd8b 	b.w	506190 <wiced_bt_app_register_blurtooth_cb>
  50a67a:	0000      	.short	0x0000
  50a67c:	005060e5 	.word	0x005060e5

0050a680 <wiced_hal_lib_init>:
  50a680:	b510      	push	{r4, lr}
  50a682:	2012      	movs	r0, #18
  50a684:	f566 f818 	bl	2706b8 <patch_lib_setEnabled>
  50a688:	f7f7 fa97 	bl	501bba <micro_bcs_patch_init>
  50a68c:	f7fc f9d0 	bl	506a30 <hci_uart_rts_cts_flow_control_init>
  50a690:	f7fb fd59 	bl	506146 <wiced_trans_send_indication_hook_init>
  50a694:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  50a698:	f7fb bf7a 	b.w	506590 <wiced_hal_gpio_select_function_hook_init>

0050a69c <wiced_hci_lib_init>:
  50a69c:	b510      	push	{r4, lr}
  50a69e:	200b      	movs	r0, #11
  50a6a0:	f566 f80a 	bl	2706b8 <patch_lib_setEnabled>
  50a6a4:	4902      	ldr	r1, [pc, #8]	@ (50a6b0 <wiced_hci_lib_init+0x14>)
  50a6a6:	4801      	ldr	r0, [pc, #4]	@ (50a6ac <wiced_hci_lib_init+0x10>)
  50a6a8:	6008      	str	r0, [r1, #0]
  50a6aa:	bd10      	pop	{r4, pc}
  50a6ac:	00506a75 	.word	0x00506a75
  50a6b0:	0020f7a8 	.word	0x0020f7a8

0050a6b4 <spar_crt_setup>:
  50a6b4:	b513      	push	{r0, r1, r4, lr}
  50a6b6:	2307      	movs	r3, #7
  50a6b8:	4915      	ldr	r1, [pc, #84]	@ (50a710 <spar_crt_setup+0x5c>)
  50a6ba:	f88d 3007 	strb.w	r3, [sp, #7]
  50a6be:	4b15      	ldr	r3, [pc, #84]	@ (50a714 <spar_crt_setup+0x60>)
  50a6c0:	4c15      	ldr	r4, [pc, #84]	@ (50a718 <spar_crt_setup+0x64>)
  50a6c2:	428b      	cmp	r3, r1
  50a6c4:	d002      	beq.n	50a6cc <spar_crt_setup+0x18>
  50a6c6:	4a15      	ldr	r2, [pc, #84]	@ (50a71c <spar_crt_setup+0x68>)
  50a6c8:	4618      	mov	r0, r3
  50a6ca:	47a0      	blx	r4
  50a6cc:	4a14      	ldr	r2, [pc, #80]	@ (50a720 <spar_crt_setup+0x6c>)
  50a6ce:	4b15      	ldr	r3, [pc, #84]	@ (50a724 <spar_crt_setup+0x70>)
  50a6d0:	4815      	ldr	r0, [pc, #84]	@ (50a728 <spar_crt_setup+0x74>)
  50a6d2:	2100      	movs	r1, #0
  50a6d4:	4798      	blx	r3
  50a6d6:	4b15      	ldr	r3, [pc, #84]	@ (50a72c <spar_crt_setup+0x78>)
  50a6d8:	4a15      	ldr	r2, [pc, #84]	@ (50a730 <spar_crt_setup+0x7c>)
  50a6da:	f023 030f 	bic.w	r3, r3, #15
  50a6de:	6013      	str	r3, [r2, #0]
  50a6e0:	4b14      	ldr	r3, [pc, #80]	@ (50a734 <spar_crt_setup+0x80>)
  50a6e2:	4798      	blx	r3
  50a6e4:	b910      	cbnz	r0, 50a6ec <spar_crt_setup+0x38>
  50a6e6:	4b14      	ldr	r3, [pc, #80]	@ (50a738 <spar_crt_setup+0x84>)
  50a6e8:	4a14      	ldr	r2, [pc, #80]	@ (50a73c <spar_crt_setup+0x88>)
  50a6ea:	601a      	str	r2, [r3, #0]
  50a6ec:	2201      	movs	r2, #1
  50a6ee:	f10d 0107 	add.w	r1, sp, #7
  50a6f2:	4813      	ldr	r0, [pc, #76]	@ (50a740 <spar_crt_setup+0x8c>)
  50a6f4:	47a0      	blx	r4
  50a6f6:	4b13      	ldr	r3, [pc, #76]	@ (50a744 <spar_crt_setup+0x90>)
  50a6f8:	4798      	blx	r3
  50a6fa:	4813      	ldr	r0, [pc, #76]	@ (50a748 <spar_crt_setup+0x94>)
  50a6fc:	4b13      	ldr	r3, [pc, #76]	@ (50a74c <spar_crt_setup+0x98>)
  50a6fe:	4798      	blx	r3
  50a700:	4b13      	ldr	r3, [pc, #76]	@ (50a750 <spar_crt_setup+0x9c>)
  50a702:	4798      	blx	r3
  50a704:	4b13      	ldr	r3, [pc, #76]	@ (50a754 <spar_crt_setup+0xa0>)
  50a706:	4a14      	ldr	r2, [pc, #80]	@ (50a758 <spar_crt_setup+0xa4>)
  50a708:	601a      	str	r2, [r3, #0]
  50a70a:	b002      	add	sp, #8
  50a70c:	bd10      	pop	{r4, pc}
  50a70e:	bf00      	nop
  50a710:	00210060 	.word	0x00210060
  50a714:	00210060 	.word	0x00210060
  50a718:	00006d31 	.word	0x00006d31
  50a71c:	00000860 	.word	0x00000860
  50a720:	00000328 	.word	0x00000328
  50a724:	00006d41 	.word	0x00006d41
  50a728:	00211250 	.word	0x00211250
  50a72c:	00211598 	.word	0x00211598
  50a730:	00200464 	.word	0x00200464
  50a734:	0007e6a5 	.word	0x0007e6a5
  50a738:	00200be4 	.word	0x00200be4
  50a73c:	002031c0 	.word	0x002031c0
  50a740:	00200bae 	.word	0x00200bae
  50a744:	005079b9 	.word	0x005079b9
  50a748:	002100cc 	.word	0x002100cc
  50a74c:	00505b09 	.word	0x00505b09
  50a750:	00508341 	.word	0x00508341
  50a754:	00206260 	.word	0x00206260
  50a758:	00501481 	.word	0x00501481
  50a75c:	00000000 	.word	0x00000000

0050a760 <___veneer>:
  50a760:	4778      	bx	pc
  50a762:	e7fd      	b.n	50a760 <___veneer>
  50a764:	e51ff004 			@ <UNDEFINED> instruction: e51ff004
	...

0050a770 <app_ota_fw_upgrade_service_data_len>:
	...

0050a772 <app_ota_fw_upgrade_service_control_point_client_char_config_len>:
  50a772:	                                         ..

0050a774 <app_ota_fw_upgrade_service_control_point_len>:
	...

0050a776 <app_mysvc_counter_client_char_config_len>:
  50a776:	                                         ..

0050a778 <app_mysvc_counter_len>:
  50a778:	                                         ..

0050a77a <app_mysvc_led_len>:
  50a77a:	                                         ..

0050a77c <app_gap_appearance_len>:
  50a77c:	                                         ..

0050a77e <app_gap_device_name_len>:
  50a77e:	                                         ..

0050a780 <app_gatt_db_ext_attr_tbl_size>:
  50a780:	                                         ..

0050a782 <gatt_database_len>:
  50a782:	                                         #.

0050a784 <gatt_database>:
  50a784:	04020001 18002800 07020002 03022803     .....(.......(..
  50a794:	032a0000 00020200 0200042a 02280307     ..*.....*.....(.
  50a7a4:	2a010005 02020005 00062a01 28000402     ...*.....*.....(
  50a7b4:	00071801 28001202 1554c383 893855c7     .......(..T..U8.
  50a7c4:	a2464d2b 872b8cab 15020008 090e2803     +MF...+......(..
  50a7d4:	e58a6400 f5e81f4c 444abbac 1d49e092     .d..L.....JD..I.
  50a7e4:	8e000998 8a640010 e81f4ce5 4abbacf5     ......d..L.....J
  50a7f4:	49e09244 000a981d 28031502 ec000b12     D..I.......(....
  50a804:	bc5c9203 3ba60120 fb286f41 0b26027b     ..\. ..;Ao(.{.&.
  50a814:	ec109200 bc5c9203 3ba60120 fb286f41     ......\. ..;Ao(.
  50a824:	0c26027b 00025e00 ff002902 28001202     {.&..^...).....(
  50a834:	38a1381f 863582ad 5c1343a0 ae5d1e47     .8.8..5..C.\G.].
  50a844:	1502ff01 02382803 6c661bff 8e570a08     .....(8...fl..W.
  50a854:	a74e9983 dd50bff7 89ff02a3 661b0010     ..N...P........f
  50a864:	570a086c 4e99838e 50bff7a7 ff03a3dd     l..W...N...P....
  50a874:	0200020a 02ff0429 08280315 fe26ff05     ....).....(...&.
  50a884:	2409e72e 4091b74f 6c7ad961 ff05a2e8     ...$O..@a.zl....
  50a894:	26001089 09e72efe 91b74f24 7ad96140     ...&....$O..@a.z
  50a8a4:	00a2e86c                                l...

0050a8a8 <gpio_count>:
  50a8a8:	00000001                                ....

0050a8ac <platform_gpio>:
  50a8ac:	0050a8d6 00000000 00000000              ..P.........

0050a8b8 <button_count>:
  50a8b8:	00000001                                ....

0050a8bc <platform_button>:
  50a8bc:	0050a8d4 00000400 00000001 00000000     ..P.............

0050a8cc <led_count>:
  50a8cc:	00000000                                ....

0050a8d0 <platform_gpio_pin_count>:
  50a8d0:	00000006                                ....

0050a8d4 <platform_gpio_pins>:
  50a8d4:	00010000 001d001c 21252020              ........  %!

0050a8e0 <wiced_bt_cfg_buf_pools>:
  50a8e0:	000c0040 00060168 00060420 00000420     @...h... ... ...

0050a8f0 <wiced_bt_cfg_settings>:
  50a8f0:	002100c0 00000000 00000003 00120800     ..!.............
  50a900:	08000000 00000012 00300060 08000005     ........`.0.....
  50a910:	00050012 00300060 0800001e 001e0012     ....`.0.........
  50a920:	00280018 02bc0000 00300007 001e0030     ..(.......0.0...
  50a930:	04000400 0190000f 00300320 001e0030     ........ .0.0...
  50a940:	00a000a0 0800001e 00000800 01000200     ................
  50a950:	02050200 00000000 00000000 00000000     ................
  50a960:	03840405 00000c00                       ........

0050a968 <CSWTCH.1>:
  50a968:	0050b779 0050b789 0050b79a 0050b7ba     y.P...P...P...P.
  50a978:	0050b7ce 0050b7f0 0050b80d 0050b825     ..P...P...P.%.P.
  50a988:	0050b843 0050b872 0050b8a2 0050b8ce     C.P.r.P...P...P.
  50a998:	0050b8e7 0050b901 0050b91a 0050b932     ..P...P...P.2.P.
  50a9a8:	0050b94b 0050b970 0050b990 0050b9b7     K.P.p.P...P...P.
  50a9b8:	0050b9df 0050ba02 0050ba26 0050ba45     ..P...P.&.P.E.P.
  50a9c8:	0050ba66 0050ba8a 0050bab1 0050badc     f.P...P...P...P.
  50a9d8:	0050baf2 0050bb0b 0050bb2a 0050bb48     ..P...P.*.P.H.P.
  50a9e8:	0050bb68                                h.P.

0050a9ec <CSWTCH.3>:
  50a9ec:	0050b678 0050b68b 0050b6a8 0050b6c4     x.P...P...P...P.
  50a9fc:	0050b6e3 0050b701 0050b71d 0050b738     ..P...P...P.8.P.
  50aa0c:	0050b759                                Y.P.

0050aa10 <CSWTCH.6>:
  50aa10:	0050b24f 0050b265 0050b282 0050b2a0     O.P.e.P...P...P.
  50aa20:	0050b2bf 0050b2d9 0050b2fc 0050b31c     ..P...P...P...P.
  50aa30:	0050b339 0050b35b 0050b378 0050b390     9.P.[.P.x.P...P.
  50aa40:	0050b3a7 0050b3c4 0050b3e3 0050b3fe     ..P...P...P...P.
  50aa50:	0050b41d 0050b43e 0050b45b 0050b45b     ..P.>.P.[.P.[.P.
  50aa60:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50aa70:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50aa80:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50aa90:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50aaa0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50aab0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50aac0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50aad0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50aae0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50aaf0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ab00:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ab10:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ab20:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ab30:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ab40:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ab50:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ab60:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ab70:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ab80:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ab90:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50aba0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50abb0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50abc0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50abd0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50abe0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50abf0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ac00:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ac10:	0050b46f 0050b48a 0050b4a7 0050b4c1     o.P...P...P...P.
  50ac20:	0050b4d7 0050b4ea 0050b4fe 0050b518     ..P...P...P...P.
  50ac30:	0050b538 0050b54e 0050b566 0050b579     8.P.N.P.f.P.y.P.
  50ac40:	0050b593 0050b5b1 0050b5d0 0050b5ec     ..P...P...P...P.
  50ac50:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ac60:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ac70:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ac80:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ac90:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50aca0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50acb0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50acc0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50acd0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ace0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50acf0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ad00:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ad10:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ad20:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ad30:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ad40:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ad50:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ad60:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ad70:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ad80:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ad90:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ada0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50adb0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50adc0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50add0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ade0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50adf0:	0050b45b 0050b45b 0050b45b 0050b45b     [.P.[.P.[.P.[.P.
  50ae00:	0050b604 0050b625 0050b63f 0050b65d     ..P.%.P.?.P.].P.

0050ae10 <ds_image_prefix>:
  50ae10:	4d435242 44676663                       BRCMcfgD

0050ae18 <K>:
  50ae18:	428a2f98 71374491 b5c0fbcf e9b5dba5     ./.B.D7q........
  50ae28:	3956c25b 59f111f1 923f82a4 ab1c5ed5     [.V9...Y..?..^..
  50ae38:	d807aa98 12835b01 243185be 550c7dc3     .....[....1$.}.U
  50ae48:	72be5d74 80deb1fe 9bdc06a7 c19bf174     t].r........t...
  50ae58:	e49b69c1 efbe4786 0fc19dc6 240ca1cc     .i...G.........$
  50ae68:	2de92c6f 4a7484aa 5cb0a9dc 76f988da     o,.-..tJ...\...v
  50ae78:	983e5152 a831c66d b00327c8 bf597fc7     RQ>.m.1..'....Y.
  50ae88:	c6e00bf3 d5a79147 06ca6351 14292967     ....G...Qc..g)).
  50ae98:	27b70a85 2e1b2138 4d2c6dfc 53380d13     ...'8!...m,M..8S
  50aea8:	650a7354 766a0abb 81c2c92e 92722c85     Ts.e..jv.....,r.
  50aeb8:	a2bfe8a1 a81a664b c24b8b70 c76c51a3     ....Kf..p.K..Ql.
  50aec8:	d192e819 d6990624 f40e3585 106aa070     ....$....5..p.j.
  50aed8:	19a4c116 1e376c08 2748774c 34b0bcb5     .....l7.LwH'...4
  50aee8:	391c0cb3 4ed8aa4a 5b9cca4f 682e6ff3     ...9J..NO..[.o.h
  50aef8:	748f82ee 78a5636f 84c87814 8cc70208     ...toc.x.x......
  50af08:	90befffa a4506ceb bef9a3f7 c67178f2     .....lP......xq.

0050af18 <lmulp_lcpInfoPingRsp_patch>:
	...
  50af20:	0050214d 00000000                       M!P.....

0050af28 <lmulp_lcpInfoUnknownRsp_patch>:
	...
  50af30:	0050212d 00000000                       -!P.....

0050af38 <LMULP_LcpInfoLengthsTable>:
  50af38:	1702080c 0201010d 01010909 18090206     ................
  50af48:	01010318 03030909 00000305 00000202     ................

0050af58 <gHandleLmpEncryptionModeReqPdu>:
  50af58:	0050266f 11000202                       o&P.....

0050af60 <gHandleLmpPauseEncryptionReq>:
  50af60:	005026bb 11000202                       .&P.....

0050af68 <gHandleLmpPauseEncryptionAESReq>:
  50af68:	005025af 11000211                       .%P.....

0050af70 <gHandleLmpNotAcceptedPdu>:
  50af70:	0050429f 06000003 5241570a 474e494e     .BP......WARNING
  50af80:	61202121 6361206e 65766974 6d697420     !! an active tim
  50af90:	61207265 64612074 73657264 78302073     er at address 0x
  50afa0:	69207825 65622073 20676e69 6e696572     %x is being rein
  50afb0:	61697469 657a696c                        itialized..

0050afbb <generated_br_key_auth_status_map>:
  50afbb:	00010000 00010100 00010101 00000000     ................

0050afcb <generated_le_sc_key_auth_status_map>:
  50afcb:	00010000 01010001 01010100 00010001     ................
  50afdb:	00000000 00010101                        .........

0050afe4 <generated_le_key_auth_status_map>:
  50afe4:	00010000 01000001 01010100 00010001     ................
  50aff4:	00000000 00010101 54414701 6f632054     .........GATT co
  50b004:	63656e6e 6f742074 4442203a 42252041     nnect to: BDA %B
  50b014:	6f43202c 63656e6e 6e6f6974 20444920     , Connection ID 
  50b024:	0a0d6425 54414700 69642054 6e6f6373     %d...GATT discon
  50b034:	7463656e 6f726620 42203a6d 25204144     nect from: BDA %
  50b044:	43202c42 656e6e6f 6f697463 4449206e     B, Connection ID
  50b054:	64252720 52202c27 6f736165 2527206e      '%d', Reason '%
  50b064:	0a0d2773 44454c00 20736920 0a0d7325     s'...LED is %s..
  50b074:	72755400 6874206e 454c2065 73252044     .Turn the LED %s
  50b084:	53000a0d 69747465 6e20676e 6669746f     ...Setting notif
  50b094:	30282079 32302578 30202c78 32302578     y (0x%02x, 0x%02
  50b0a4:	0a0d2978 6e655300 676e6964 756f6320     x)...Sending cou
  50b0b4:	7265746e 61686320 2065676e 69746f6e     nter change noti
  50b0c4:	61636966 6e6f6974 64252820 000a0d29     fication (%d)...
  50b0d4:	2a2a2a2a 70704120 61745320 2a207472     **** App Start *
  50b0e4:	202a2a2a 42000a0d 7465756c 68746f6f     *** ...Bluetooth
  50b0f4:	6e614d20 6d656761 20746e65 6e657645      Management Even
  50b104:	30203a74 20782578 0a0d7325 636f4c00     t: 0x%x %s...Loc
  50b114:	42206c61 7465756c 68746f6f 76654420     al Bluetooth Dev
  50b124:	20656369 72646441 3a737365 42255b20     ice Address: [%B
  50b134:	000a0d5d 65766441 73697472 6e656d65     ]...Advertisemen
  50b144:	74532074 20657461 6e616843 203a6567     t State Change: 
  50b154:	0a0d7325 4b4e5500 4e574f4e 5f54425f     %s...UNKNOWN_BT_
  50b164:	4e455645 4e550054 574f4e4b 44415f4e     EVENT.UNKNOWN_AD
  50b174:	54524556 444f4d5f 41470045 435f5454     VERT_MODE.GATT_C
  50b184:	5f4e4e4f 4e4b4e55 004e574f 54544147     ONN_UNKNOWN.GATT
  50b194:	4e4f435f 324c5f4e 41465f43 52554c49     _CONN_L2C_FAILUR
  50b1a4:	41470045 435f5454 5f4e4e4f 454d4954     E.GATT_CONN_TIME
  50b1b4:	0054554f 54544147 4e4f435f 45545f4e     OUT.GATT_CONN_TE
  50b1c4:	4e494d52 5f455441 52454550 4553555f     RMINATE_PEER_USE
  50b1d4:	41470052 435f5454 5f4e4e4f 4d524554     R.GATT_CONN_TERM
  50b1e4:	54414e49 4f4c5f45 5f4c4143 54534f48     INATE_LOCAL_HOST
  50b1f4:	54414700 4f435f54 465f4e4e 5f4c4941     .GATT_CONN_FAIL_
  50b204:	41545345 53494c42 41470048 435f5454     ESTABLISH.GATT_C
  50b214:	5f4e4e4f 5f504d4c 454d4954 0054554f     ONN_LMP_TIMEOUT.
  50b224:	54544147 4e4f435f 41435f4e 4c45434e     GATT_CONN_CANCEL
  50b234:	4b4e5500 4e574f4e 5349445f 4e4e4f43     .UNKNOWN_DISCONN
  50b244:	5f544345 53414552 57004e4f 44454349     ECT_REASON.WICED
  50b254:	5f54425f 54544147 4355535f 53534543     _BT_GATT_SUCCESS
  50b264:	43495700 425f4445 41475f54 495f5454     .WICED_BT_GATT_I
  50b274:	4c41564e 485f4449 4c444e41 49570045     NVALID_HANDLE.WI
  50b284:	5f444543 475f5442 5f545441 44414552     CED_BT_GATT_READ
  50b294:	544f4e5f 5245505f 0054494d 45434957     _NOT_PERMIT.WICE
  50b2a4:	54425f44 5441475f 52575f54 5f455449     D_BT_GATT_WRITE_
  50b2b4:	5f544f4e 4d524550 57005449 44454349     NOT_PERMIT.WICED
  50b2c4:	5f54425f 54544147 564e495f 44494c41     _BT_GATT_INVALID
  50b2d4:	5544505f 43495700 425f4445 41475f54     _PDU.WICED_BT_GA
  50b2e4:	495f5454 4655534e 5455415f 544e4548     TT_INSUF_AUTHENT
  50b2f4:	54414349 004e4f49 45434957 54425f44     ICATION.WICED_BT
  50b304:	5441475f 45525f54 4f4e5f51 55535f54     _GATT_REQ_NOT_SU
  50b314:	524f5050 00444554 45434957 54425f44     PPORTED.WICED_BT
  50b324:	5441475f 4e495f54 494c4156 464f5f44     _GATT_INVALID_OF
  50b334:	54455346 43495700 425f4445 41475f54     FSET.WICED_BT_GA
  50b344:	495f5454 4655534e 5455415f 49524f48     TT_INSUF_AUTHORI
  50b354:	4954415a 57004e4f 44454349 5f54425f     ZATION.WICED_BT_
  50b364:	54544147 4552505f 45524150 465f515f     GATT_PREPARE_Q_F
  50b374:	004c4c55 45434957 54425f44 5441475f     ULL.WICED_BT_GAT
  50b384:	4f4e5f54 4f465f54 00444e55 45434957     T_NOT_FOUND.WICE
  50b394:	54425f44 5441475f 4f4e5f54 4f4c5f54     D_BT_GATT_NOT_LO
  50b3a4:	5700474e 44454349 5f54425f 54544147     NG.WICED_BT_GATT
  50b3b4:	534e495f 4b5f4655 535f5945 00455a49     _INSUF_KEY_SIZE.
  50b3c4:	45434957 54425f44 5441475f 4e495f54     WICED_BT_GATT_IN
  50b3d4:	494c4156 54415f44 4c5f5254 57004e45     VALID_ATTR_LEN.W
  50b3e4:	44454349 5f54425f 54544147 5252455f     ICED_BT_GATT_ERR
  50b3f4:	4c4e555f 4c454b49 49570059 5f444543     _UNLIKELY.WICED_
  50b404:	475f5442 5f545441 55534e49 4e455f46     BT_GATT_INSUF_EN
  50b414:	50595243 4e4f4954 43495700 425f4445     CRYPTION.WICED_B
  50b424:	41475f54 555f5454 5055534e 54524f50     T_GATT_UNSUPPORT
  50b434:	5052475f 5059545f 49570045 5f444543     _GRP_TYPE.WICED_
  50b444:	475f5442 5f545441 55534e49 45525f46     BT_GATT_INSUF_RE
  50b454:	52554f53 55004543 4f4e4b4e 475f4e57     SOURCE.UNKNOWN_G
  50b464:	5f545441 54415453 57005355 44454349     ATT_STATUS.WICED
  50b474:	5f54425f 54544147 5f4f4e5f 4f534552     _BT_GATT_NO_RESO
  50b484:	45435255 49570053 5f444543 475f5442     URCES.WICED_BT_G
  50b494:	5f545441 45544e49 4c414e52 5252455f     ATT_INTERNAL_ERR
  50b4a4:	5700524f 44454349 5f54425f 54544147     OR.WICED_BT_GATT
  50b4b4:	4f52575f 535f474e 45544154 43495700     _WRONG_STATE.WIC
  50b4c4:	425f4445 41475f54 445f5454 55465f42     ED_BT_GATT_DB_FU
  50b4d4:	57004c4c 44454349 5f54425f 54544147     LL.WICED_BT_GATT
  50b4e4:	5355425f 49570059 5f444543 475f5442     _BUSY.WICED_BT_G
  50b4f4:	5f545441 4f525245 49570052 5f444543     ATT_ERROR.WICED_
  50b504:	475f5442 5f545441 5f444d43 52415453     BT_GATT_CMD_STAR
  50b514:	00444554 45434957 54425f44 5441475f     TED.WICED_BT_GAT
  50b524:	4c495f54 4147454c 41505f4c 454d4152     T_ILLEGAL_PARAME
  50b534:	00524554 45434957 54425f44 5441475f     TER.WICED_BT_GAT
  50b544:	45505f54 4e49444e 49570047 5f444543     T_PENDING.WICED_
  50b554:	475f5442 5f545441 48545541 4941465f     BT_GATT_AUTH_FAI
  50b564:	4957004c 5f444543 475f5442 5f545441     L.WICED_BT_GATT_
  50b574:	45524f4d 43495700 425f4445 41475f54     MORE.WICED_BT_GA
  50b584:	495f5454 4c41564e 435f4449 57004746     TT_INVALID_CFG.W
  50b594:	44454349 5f54425f 54544147 5245535f     ICED_BT_GATT_SER
  50b5a4:	45434956 4154535f 44455452 43495700     VICE_STARTED.WIC
  50b5b4:	425f4445 41475f54 455f5454 5952434e     ED_BT_GATT_ENCRY
  50b5c4:	5f444550 4d5f4f4e 004d5449 45434957     PED_NO_MITM.WICE
  50b5d4:	54425f44 5441475f 4f4e5f54 4e455f54     D_BT_GATT_NOT_EN
  50b5e4:	50595243 00444554 45434957 54425f44     CRYPTED.WICED_BT
  50b5f4:	5441475f 4f435f54 5345474e 00444554     _GATT_CONGESTED.
  50b604:	45434957 54425f44 5441475f 52575f54     WICED_BT_GATT_WR
  50b614:	5f455449 5f514552 454a4552 44455443     ITE_REQ_REJECTED
  50b624:	43495700 425f4445 41475f54 435f5454     .WICED_BT_GATT_C
  50b634:	435f4343 455f4746 57005252 44454349     CC_CFG_ERR.WICED
  50b644:	5f54425f 54544147 4352505f 5f4e495f     _BT_GATT_PRC_IN_
  50b654:	474f5250 53534552 43495700 425f4445     PROGRESS.WICED_B
  50b664:	41475f54 4f5f5454 4f5f5455 41525f46     T_GATT_OUT_OF_RA
  50b674:	0045474e 5f4d5442 5f454c42 45564441     NGE.BTM_BLE_ADVE
  50b684:	4f5f5452 42004646 425f4d54 415f454c     RT_OFF.BTM_BLE_A
  50b694:	52455644 49445f54 54434552 485f4445     DVERT_DIRECTED_H
  50b6a4:	00484749 5f4d5442 5f454c42 45564441     IGH.BTM_BLE_ADVE
  50b6b4:	445f5452 43455249 5f444554 00574f4c     RT_DIRECTED_LOW.
  50b6c4:	5f4d5442 5f454c42 45564441 555f5452     BTM_BLE_ADVERT_U
  50b6d4:	5249444e 45544345 49485f44 42004847     NDIRECTED_HIGH.B
  50b6e4:	425f4d54 415f454c 52455644 4e555f54     TM_BLE_ADVERT_UN
  50b6f4:	45524944 44455443 574f4c5f 4d544200     DIRECTED_LOW.BTM
  50b704:	454c425f 5644415f 5f545245 434e4f4e     _BLE_ADVERT_NONC
  50b714:	5f4e4e4f 48474948 4d544200 454c425f     ONN_HIGH.BTM_BLE
  50b724:	5644415f 5f545245 434e4f4e 5f4e4e4f     _ADVERT_NONCONN_
  50b734:	00574f4c 5f4d5442 5f454c42 45564441     LOW.BTM_BLE_ADVE
  50b744:	445f5452 4f435349 41524556 5f454c42     RT_DISCOVERABLE_
  50b754:	48474948 4d544200 454c425f 5644415f     HIGH.BTM_BLE_ADV
  50b764:	5f545245 43534944 5245564f 454c4241     ERT_DISCOVERABLE
  50b774:	574f4c5f 4d544200 414e455f 44454c42     _LOW.BTM_ENABLED
  50b784:	5456455f 4d544200 5349445f 454c4241     _EVT.BTM_DISABLE
  50b794:	56455f44 54420054 4f505f4d 5f524557     D_EVT.BTM_POWER_
  50b7a4:	414e414d 454d4547 535f544e 55544154     MANAGEMENT_STATU
  50b7b4:	56455f53 54420054 49505f4d 45525f4e     S_EVT.BTM_PIN_RE
  50b7c4:	53455551 56455f54 54420054 53555f4d     QUEST_EVT.BTM_US
  50b7d4:	435f5245 49464e4f 54414d52 5f4e4f49     ER_CONFIRMATION_
  50b7e4:	55514552 5f545345 00545645 5f4d5442     REQUEST_EVT.BTM_
  50b7f4:	53534150 5f59454b 49544f4e 41434946     PASSKEY_NOTIFICA
  50b804:	4e4f4954 5456455f 4d544200 5341505f     TION_EVT.BTM_PAS
  50b814:	59454b53 5145525f 54534555 5456455f     SKEY_REQUEST_EVT
  50b824:	4d544200 59454b5f 53455250 4f4e5f53     .BTM_KEYPRESS_NO
  50b834:	49464954 49544143 455f4e4f 42005456     TIFICATION_EVT.B
  50b844:	505f4d54 49524941 495f474e 41435f4f     TM_PAIRING_IO_CA
  50b854:	49424150 4954494c 425f5345 44455f52     PABILITIES_BR_ED
  50b864:	45525f52 53455551 56455f54 54420054     R_REQUEST_EVT.BT
  50b874:	41505f4d 4e495249 4f495f47 5041435f     M_PAIRING_IO_CAP
  50b884:	4c494241 45495449 52425f53 5244455f     ABILITIES_BR_EDR
  50b894:	5345525f 534e4f50 56455f45 54420054     _RESPONSE_EVT.BT
  50b8a4:	41505f4d 4e495249 4f495f47 5041435f     M_PAIRING_IO_CAP
  50b8b4:	4c494241 45495449 4c425f53 45525f45     ABILITIES_BLE_RE
  50b8c4:	53455551 56455f54 54420054 41505f4d     QUEST_EVT.BTM_PA
  50b8d4:	4e495249 4f435f47 454c504d 455f4554     IRING_COMPLETE_E
  50b8e4:	42005456 455f4d54 5952434e 4f495450     VT.BTM_ENCRYPTIO
  50b8f4:	54535f4e 53555441 5456455f 4d544200     N_STATUS_EVT.BTM
  50b904:	4345535f 54495255 45525f59 53455551     _SECURITY_REQUES
  50b914:	56455f54 54420054 45535f4d 49525543     T_EVT.BTM_SECURI
  50b924:	465f5954 454c4941 56455f44 54420054     TY_FAILED_EVT.BT
  50b934:	45535f4d 49525543 415f5954 54524f42     M_SECURITY_ABORT
  50b944:	455f4445 42005456 525f4d54 5f444145     ED_EVT.BTM_READ_
  50b954:	41434f4c 4f4f5f4c 41445f42 435f4154     LOCAL_OOB_DATA_C
  50b964:	4c504d4f 5f455445 00545645 5f4d5442     OMPLETE_EVT.BTM_
  50b974:	4f4d4552 4f5f4554 445f424f 5f415441     REMOTE_OOB_DATA_
  50b984:	55514552 5f545345 00545645 5f4d5442     REQUEST_EVT.BTM_
  50b994:	52494150 445f4445 43495645 494c5f45     PAIRED_DEVICE_LI
  50b9a4:	4b5f4b4e 5f535945 41445055 455f4554     NK_KEYS_UPDATE_E
  50b9b4:	42005456 505f4d54 45524941 45445f44     VT.BTM_PAIRED_DE
  50b9c4:	45434956 4e494c5f 454b5f4b 525f5359     VICE_LINK_KEYS_R
  50b9d4:	45555145 455f5453 42005456 4c5f4d54     EQUEST_EVT.BTM_L
  50b9e4:	4c41434f 4544495f 5449544e 454b5f59     OCAL_IDENTITY_KE
  50b9f4:	555f5359 54414450 56455f45 54420054     YS_UPDATE_EVT.BT
  50ba04:	4f4c5f4d 5f4c4143 4e454449 59544954     M_LOCAL_IDENTITY
  50ba14:	59454b5f 45525f53 53455551 56455f54     _KEYS_REQUEST_EV
  50ba24:	54420054 4c425f4d 43535f45 535f4e41     T.BTM_BLE_SCAN_S
  50ba34:	45544154 4148435f 4445474e 5456455f     TATE_CHANGED_EVT
  50ba44:	4d544200 454c425f 5644415f 5f545245     .BTM_BLE_ADVERT_
  50ba54:	54415453 48435f45 45474e41 56455f44     STATE_CHANGED_EV
  50ba64:	54420054 4d535f4d 45525f50 45544f4d     T.BTM_SMP_REMOTE
  50ba74:	424f4f5f 5441445f 45525f41 53455551     _OOB_DATA_REQUES
  50ba84:	56455f54 54420054 4d535f4d 43535f50     T_EVT.BTM_SMP_SC
  50ba94:	4d45525f 5f45544f 5f424f4f 41544144     _REMOTE_OOB_DATA
  50baa4:	5145525f 54534555 5456455f 4d544200     _REQUEST_EVT.BTM
  50bab4:	504d535f 5f43535f 41434f4c 4f4f5f4c     _SMP_SC_LOCAL_OO
  50bac4:	41445f42 4e5f4154 4649544f 54414349     B_DATA_NOTIFICAT
  50bad4:	5f4e4f49 00545645 5f4d5442 5f4f4353     ION_EVT.BTM_SCO_
  50bae4:	4e4e4f43 45544345 56455f44 54420054     CONNECTED_EVT.BT
  50baf4:	43535f4d 49445f4f 4e4f4353 5443454e     M_SCO_DISCONNECT
  50bb04:	455f4445 42005456 535f4d54 435f4f43     ED_EVT.BTM_SCO_C
  50bb14:	454e4e4f 4f495443 45525f4e 53455551     ONNECTION_REQUES
  50bb24:	56455f54 54420054 43535f4d 4f435f4f     T_EVT.BTM_SCO_CO
  50bb34:	43454e4e 4e4f4954 4148435f 5f45474e     NNECTION_CHANGE_
  50bb44:	00545645 5f4d5442 5f454c42 4e4e4f43     EVT.BTM_BLE_CONN
  50bb54:	49544345 505f4e4f 4d415241 4450555f     ECTION_PARAM_UPD
  50bb64:	00455441 5f4d5442 5f454c42 5f594850     ATE.BTM_BLE_PHY_
  50bb74:	41445055 455f4554 45005456 726f7272     UPDATE_EVT.Error
  50bb84:	6163202e 6f6e206e 70752074 64617267     . can not upgrad
  50bb94:	50202e65 7361656c 72702065 6469766f     e. Please provid
  50bba4:	564e2065 636f6c20 6f697461 6e61206e     e NV location an
  50bbb4:	656c2064 6874676e 6341000a 65766974     d length..Active
  50bbc4:	3a534420 76207825 253a3173 73762078      DS:%x vs1:%x vs
  50bbd4:	78253a32 6f63000a 20646c75 20746f6e     2:%x..could not 
  50bbe4:	6f6c6c61 65746163 63657320 20657275     allocate secure 
  50bbf4:	746e6f63 20747865 657a6973 0a642520     context size %d.
  50bc04:	74634100 20657669 25205344 73692078     .Active DS %x is
  50bc14:	746f6e20 31534420 2078253a 20646e61      not DS1:%x and 
  50bc24:	20746f6e 3a325344 202e7825 6e6e6143     not DS2:%x. Cann
  50bc34:	7520746f 61726770 0a2e6564 72696600     ot upgrade...fir
  50bc44:	7261776d 70755f65 64617267 77735f65     mware_upgrade_sw
  50bc54:	68637469 6c66735f 5f687361 69746361     itch_sflash_acti
  50bc64:	645f6576 72000a73 69646165 6120676e     ve_ds..reading a
  50bc74:	76697463 53442065 69732031 74616e67     ctive DS1 signat
  50bc84:	0a657275 69727700 676e6974 206f7420     ure..writing to 
  50bc94:	61766e69 6164696c 44206574 73203153     invalidate DS1 s
  50bca4:	616e6769 65727574 6f4e000a 69616620     ignature..No fai
  50bcb4:	6173206c 4f206566 70204154 68637461     l safe OTA patch
  50bcc4:	46000a2e 3a4c4941 6e616320 20746f6e     ...FAIL: cannot 
  50bcd4:	72677075 20656461 6d726966 65726177     upgrade firmware
  50bce4:	5746000a 67707520 65646172 6d6f6320     ..FW upgrade com
  50bcf4:	74656c70 000a6465 6f626572 6e69746f     pleted..rebootin
  50bd04:	6f742067 32534420 7766000a 6770755f     g to DS2..fw_upg
  50bd14:	65646172 6172655f 735f6573 6f746365     rade_erase_secto
  50bd24:	78253a72 6e656c20 2064253a 30207374     r:%x len:%d ts 0
  50bd34:	0a782578 20202000 706d6f63 6574656c     x%x..   complete
  50bd44:	6673000a 6873616c 6165725f 72662064     ..sflash_read fr
  50bd54:	253a6d6f 656c2078 64253a6e 6673000a     om:%x len:%d..sf
  50bd64:	6873616c 6165725f 61662064 64656c69     lash_read failed
  50bd74:	6166000a 64656c69 206f7420 64616572     ..failed to read
  50bd84:	66666f20 3a746573 000a7825 20212121      offset:%x..!!! 
  50bd94:	61766e69 2064696c 64616572 66666f20     invalid read off
  50bda4:	20746573 20726f66 5f55464f 50595243     set for OFU_CRYP
  50bdb4:	59545f54 415f4550 435f5345 000a5254     T_TYPE_AES_CTR..
  50bdc4:	20212121 61766e69 2064696c 64616572     !!! invalid read
  50bdd4:	6e656c20 20687467 20726f66 5f55464f      length for OFU_
  50bde4:	50595243 59545f54 415f4550 435f5345     CRYPT_TYPE_AES_C
  50bdf4:	000a5254 616c6673 775f6873 65746972     TR..sflash_write
  50be04:	3a6f7420 6c207825 253a6e65 77000a64      to:%x len:%d..w
  50be14:	65746972 6166203a 64656c69 66666f20     rite: failed off
  50be24:	3a746573 6c207825 253a6e65 21000a64     set:%x len:%d..!
  50be34:	69202121 6c61766e 77206469 65746972     !! invalid write
  50be44:	66666f20 20746573 20726f66 5f55464f      offset for OFU_
  50be54:	50595243 59545f54 415f4550 435f5345     CRYPT_TYPE_AES_C
  50be64:	000a5254 20212121 61766e69 2064696c     TR..!!! invalid 
  50be74:	74697277 656c2065 6874676e 726f6620     write length for
  50be84:	55464f20 5952435f 545f5450 5f455059      OFU_CRYPT_TYPE_
  50be94:	5f534541 0a525443 21212100 64616220     AES_CTR..!!! bad
  50bea4:	636e6520 74707972 0a6e6f69 206f6e00      encryption..no 
  50beb4:	0a6d656d 72724500 202c726f 6e676973     mem..Error, sign
  50bec4:	72757461 73692065 72657a20 000a736f     ature is zeros..
  50bed4:	69726556 66207966 656c6961 56000a64     Verify failed..V
  50bee4:	66697265 75732079 73656363 66000a73     erify success..f
  50bef4:	656c6961 6f742064 746f6e20 20796669     ailed to notify 
  50bf04:	20656874 0a707061 63697700 6f5f6465     the app..wiced_o
  50bf14:	665f6174 70755f77 64617267 6e695f65     ta_fw_upgrade_in
  50bf24:	61636964 6e6f6974 6d66635f 6e61685f     dication_cfm_han
  50bf34:	72656c64 61747320 253a6574 000a2064     dler state:%d ..
  50bf44:	65636977 746f5f64 77665f61 6770755f     wiced_ota_fw_upg
  50bf54:	65646172 646e695f 74616369 5f6e6f69     rade_indication_
  50bf64:	5f6d6663 646e6168 2c72656c 6e6f6320     cfm_handler, con
  50bf74:	6425206e 6c646820 0a642520 41544f00     n %d hdl %d..OTA
  50bf84:	6e616820 20656c64 3a646d63 73206425      handle cmd:%d s
  50bf94:	65746174 0a64253a 64614200 776f4420     tate:%d..Bad Dow
  50bfa4:	616f6c6e 656c2064 25203a6e 000a2064     nload len: %d ..
  50bfb4:	6c696166 69206465 2074696e 6c20766e     failed init nv l
  50bfc4:	7461636f 736e6f69 6f64000a 6320656e     ocations..done c
  50bfd4:	696c6c61 7720676e 64656369 7269665f     alling wiced_fir
  50bfe4:	7261776d 70755f65 64617267 6e695f65     mware_upgrade_in
  50bff4:	6e5f7469 6f6c5f76 69746163 0a736e6f     it_nv_locations.
  50c004:	61747300 25206574 6f742064 5f6c6174     .state %d total_
  50c014:	206e656c 0a206425 64614200 72655620     len %d ..Bad Ver
  50c024:	20796669 206e656c 0a206425 72655600     ify len %d ..Ver
  50c034:	20796669 6c696166 72206465 69656365     ify failed recei
  50c044:	3a646576 6f206425 6f207475 64252066     ved:%d out of %d
  50c054:	746f000a 65735f61 77665f63 6770755f     ..ota_sec_fw_upg
  50c064:	65646172 7265765f 28796669 000a2029     rade_verify() ..
  50c074:	6c6c6163 20676e69 5f61746f 755f7766     calling ota_fw_u
  50c084:	61726770 735f6564 5f646e65 69746f6e     pgrade_send_noti
  50c094:	61636966 6e6f6974 66656220 2065726f     fication before 
  50c0a4:	74697865 7865000a 6f207469 665f6174     exit..exit ota_f
  50c0b4:	70755f77 64617267 61685f65 656c646e     w_upgrade_handle
  50c0c4:	6d6f635f 646e616d 746f000a 77665f61     _command..ota_fw
  50c0d4:	6770755f 65646172 6e61685f 5f656c64     _upgrade_handle_
  50c0e4:	61746164 6142000a 61642064 73206174     data..Bad data s
  50c0f4:	74726174 6d49000a 20656761 646f7270     tart..Image prod
  50c104:	20746375 30204449 20782578 20646e61     uct ID 0x%x and 
  50c114:	73726576 206e6f69 252e6425 46000a64     version %d.%d..F
  50c124:	656c6961 6f742064 61657220 75632064     ailed to read cu
  50c134:	6e657272 70612074 65762070 6f697372     rrent app versio
  50c144:	6e61206e 64692064 6d49000a 20656761     n and id..Image 
  50c154:	646f7270 20746375 28204449 20297825     product ID (%x) 
  50c164:	73656f64 746f6e20 74616d20 63206863     does not match c
  50c174:	65727275 2820746e 0a297825 616d4900     urrent (%x)..Ima
  50c184:	6d206567 726f6a61 72657620 6e6f6973     ge major version
  50c194:	64252820 73692029 68656220 20646e69      (%d) is behind 
  50c1a4:	72727563 20746e65 29642528 6f54000a     current (%d)..To
  50c1b4:	756d206f 64206863 2e617461 7a697320     o much data. siz
  50c1c4:	666f2065 65687420 616d6920 25206567     e of the image %
  50c1d4:	666f2064 74657366 2c642520 6f6c6220     d offset %d, blo
  50c1e4:	6f206b63 65736666 64252074 6e656c20     ck offset %d len
  50c1f4:	76637220 64252064 7277000a 20657469      rcvd %d..write 
  50c204:	6c696166 202c6465 75746572 64656e72     failed, returned
  50c214:	0a782520 61746f00 6e61685f 5f656c64      %x..ota_handle_
  50c224:	6d6d6f63 20646e61 6c696166 0a2e6465     command failed..
  50c234:	61746f00 696c6320 20746e65 666e6f63     .ota client conf
  50c244:	77206769 676e6f72 6e656c20 0a642520     ig wrong len %d.
  50c254:	61746f00 6e61685f 5f656c64 61746164     .ota_handle_data
  50c264:	69616620 2e64656c 7364000a 78303a31      failed...ds1:0x
  50c274:	78383025 656c202c 78303a6e 78383025     %08x, len:0x%08x
  50c284:	7364000a 78303a32 78383025 656c202c     ..ds2:0x%08x, le
  50c294:	78303a6e 78383025 4157000a 4e494e52     n:0x%08x..WARNIN
  50c2a4:	55203a47 61726770 77206564 206c6c69     G: Upgrade will 
  50c2b4:	6c696166 61202d20 76697463 53442065     fail - active DS
  50c2c4:	20736920 20746f6e 20656e6f 7420666f      is not one of t
  50c2d4:	65206568 63657078 20646574 61636f6c     he expected loca
  50c2e4:	6e6f6974 57000a73 494e5241 203a474e     tions..WARNING: 
  50c2f4:	61656c50 62206573 646c6975 74697720     Please build wit
  50c304:	544f2068 57465f41 4750555f 45444152     h OTA_FW_UPGRADE
  50c314:	6120313d 6420646e 6c6e776f 2064616f     =1 and download 
  50c324:	7473000a 6465726f 63726320 7834253a     ..stored crc:%4x
  50c334:	63657220 65766965 79622064 20736574      received bytes 
  50c344:	3a637263 20783425 76636572 72632064     crc:%4x recvd cr
  50c354:	34253a63 49000a78 6567616d 726f6620     c:%4x..Image for
  50c364:	6f725020 74637564 25783020 614d2078      Product 0x%x Ma
  50c374:	3a726f6a 4d206425 726f6e69 2064253a     jor:%d Minor:%d 
  50c384:	3a6e656c 000a6425 74697277 666f2065     len:%d..write of
  50c394:	74657366 0a78253a 63657200 72635f76     fset:%x..recv_cr
  50c3a4:	3a323363 000a7825 000a7325 6c696166     c32:%x..%s..fail
  50c3b4:	74206465 6572206f 6c206461 3a30636f     ed to read loc0:
  50c3c4:	202c7825 62206425 73657479 6168000a     %x, %d bytes..ha
  50c3d4:	0a3a6873 62757000 5f63696c 3a79656b     sh:..public_key:
  50c3e4:	000a7825 6e676973 72757461 000a3a65     %x..signature:..
  50c3f4:	73646365 65765f61 79666972 64253a5f     ecdsa_verify_:%d
  50c404:	                                         ..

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
  20ff98:	00210134 	.word	0x00210134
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

002108c0 <tssical_updateTcaTable_addin>:
  2108c0:	b50f      	push	{r0, r1, r2, r3, lr}
  2108c2:	f000 f80d 	bl	2108e0 <tssical_updateTcaTable_patch>
  2108c6:	b118      	cbz	r0, 2108d0 <tssical_updateTcaTable_addin+0x10>
  2108c8:	e8bd 400f 	ldmia.w	sp!, {r0, r1, r2, r3, lr}
  2108cc:	f6b2 bc37 	b.w	c313e <A19208600+0x1f8>
  2108d0:	e8bd 400f 	ldmia.w	sp!, {r0, r1, r2, r3, lr}
  2108d4:	1930      	adds	r0, r6, r4
  2108d6:	eb08 0104 	add.w	r1, r8, r4
  2108da:	f6b2 bc2c 	b.w	c3136 <A19208600+0x1f0>
	...

002108e0 <tssical_updateTcaTable_patch>:
  2108e0:	4802      	ldr	r0, [pc, #8]	@ (2108ec <tssical_updateTcaTable_patch+0xc>)
  2108e2:	7800      	ldrb	r0, [r0, #0]
  2108e4:	f3c0 1080 	ubfx	r0, r0, #6, #1
  2108e8:	4770      	bx	lr
  2108ea:	0000      	.short	0x0000
  2108ec:	00204b24 	.word	0x00204b24

002108f0 <lm_HandleLmpAuRandPdu_patch>:
  2108f0:	e92d 5ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  2108f4:	4604      	mov	r4, r0
  2108f6:	f04f 0b00 	mov.w	fp, #0
  2108fa:	f69e f96d 	bl	aebd8 <A52e1b000>
  2108fe:	b150      	cbz	r0, 210916 <lm_HandleLmpAuRandPdu_patch+0x26>
  210900:	2117      	movs	r1, #23
  210902:	4620      	mov	r0, r4
  210904:	f6a3 feda 	bl	b46bc <Ab6b5e380>
  210908:	4620      	mov	r0, r4
  21090a:	e8bd 5ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  21090e:	2202      	movs	r2, #2
  210910:	2100      	movs	r1, #0
  210912:	f68d bfc8 	b.w	9e8a6 <Ad9e52000>
  210916:	4620      	mov	r0, r4
  210918:	f665 faa2 	bl	75e60 <Ae8695000>
  21091c:	2609      	movs	r6, #9
  21091e:	4d86      	ldr	r5, [pc, #536]	@ (210b38 <lm_HandleLmpAuRandPdu_patch+0x248>)
  210920:	2800      	cmp	r0, #0
  210922:	d07d      	beq.n	210a20 <lm_HandleLmpAuRandPdu_patch+0x130>
  210924:	6869      	ldr	r1, [r5, #4]
  210926:	69e0      	ldr	r0, [r4, #28]
  210928:	7b0a      	ldrb	r2, [r1, #12]
  21092a:	f3c0 30c0 	ubfx	r0, r0, #15, #1
  21092e:	f3c2 0200 	ubfx	r2, r2, #0, #1
  210932:	4290      	cmp	r0, r2
  210934:	d007      	beq.n	210946 <lm_HandleLmpAuRandPdu_patch+0x56>
  210936:	f894 00a5 	ldrb.w	r0, [r4, #165]	@ 0xa5
  21093a:	2809      	cmp	r0, #9
  21093c:	d103      	bne.n	210946 <lm_HandleLmpAuRandPdu_patch+0x56>
  21093e:	f894 00a3 	ldrb.w	r0, [r4, #163]	@ 0xa3
  210942:	07c0      	lsls	r0, r0, #31
  210944:	d066      	beq.n	210a14 <lm_HandleLmpAuRandPdu_patch+0x124>
  210946:	310d      	adds	r1, #13
  210948:	2210      	movs	r2, #16
  21094a:	f504 7080 	add.w	r0, r4, #256	@ 0x100
  21094e:	f643 fe9a 	bl	54686 <__aeabi_memcpy>
  210952:	f894 00a5 	ldrb.w	r0, [r4, #165]	@ 0xa5
  210956:	271a      	movs	r7, #26
  210958:	f04f 081d 	mov.w	r8, #29
  21095c:	281c      	cmp	r0, #28
  21095e:	d011      	beq.n	210984 <lm_HandleLmpAuRandPdu_patch+0x94>
  210960:	f894 00a4 	ldrb.w	r0, [r4, #164]	@ 0xa4
  210964:	f04f 0a17 	mov.w	sl, #23
  210968:	f04f 0918 	mov.w	r9, #24
  21096c:	b198      	cbz	r0, 210996 <lm_HandleLmpAuRandPdu_patch+0xa6>
  21096e:	2802      	cmp	r0, #2
  210970:	d00c      	beq.n	21098c <lm_HandleLmpAuRandPdu_patch+0x9c>
  210972:	2801      	cmp	r0, #1
  210974:	d00f      	beq.n	210996 <lm_HandleLmpAuRandPdu_patch+0xa6>
  210976:	2805      	cmp	r0, #5
  210978:	d008      	beq.n	21098c <lm_HandleLmpAuRandPdu_patch+0x9c>
  21097a:	2806      	cmp	r0, #6
  21097c:	d006      	beq.n	21098c <lm_HandleLmpAuRandPdu_patch+0x9c>
  21097e:	281b      	cmp	r0, #27
  210980:	d038      	beq.n	2109f4 <lm_HandleLmpAuRandPdu_patch+0x104>
  210982:	e0b0      	b.n	210ae6 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  210984:	6820      	ldr	r0, [r4, #0]
  210986:	f629 ff2c 	bl	3a7e2 <A2d056c00>
  21098a:	e00a      	b.n	2109a2 <lm_HandleLmpAuRandPdu_patch+0xb2>
  21098c:	6868      	ldr	r0, [r5, #4]
  21098e:	7b00      	ldrb	r0, [r0, #12]
  210990:	f3c0 0200 	ubfx	r2, r0, #0, #1
  210994:	e091      	b.n	210aba <lm_HandleLmpAuRandPdu_patch+0x1ca>
  210996:	f894 10a3 	ldrb.w	r1, [r4, #163]	@ 0xa3
  21099a:	07c9      	lsls	r1, r1, #31
  21099c:	d00e      	beq.n	2109bc <lm_HandleLmpAuRandPdu_patch+0xcc>
  21099e:	281b      	cmp	r0, #27
  2109a0:	d014      	beq.n	2109cc <lm_HandleLmpAuRandPdu_patch+0xdc>
  2109a2:	6868      	ldr	r0, [r5, #4]
  2109a4:	7b00      	ldrb	r0, [r0, #12]
  2109a6:	f3c0 0100 	ubfx	r1, r0, #0, #1
  2109aa:	4620      	mov	r0, r4
  2109ac:	f69e f8e7 	bl	aeb7e <Ad60fb600>
  2109b0:	69e0      	ldr	r0, [r4, #28]
  2109b2:	0400      	lsls	r0, r0, #16
  2109b4:	d41b      	bmi.n	2109ee <lm_HandleLmpAuRandPdu_patch+0xfe>
  2109b6:	f884 70a5 	strb.w	r7, [r4, #165]	@ 0xa5
  2109ba:	e094      	b.n	210ae6 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  2109bc:	2801      	cmp	r0, #1
  2109be:	d002      	beq.n	2109c6 <lm_HandleLmpAuRandPdu_patch+0xd6>
  2109c0:	4620      	mov	r0, r4
  2109c2:	f601 fafe 	bl	11fc2 <Ab1826f00>
  2109c6:	f884 60a5 	strb.w	r6, [r4, #165]	@ 0xa5
  2109ca:	e08c      	b.n	210ae6 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  2109cc:	69e0      	ldr	r0, [r4, #28]
  2109ce:	0400      	lsls	r0, r0, #16
  2109d0:	d50a      	bpl.n	2109e8 <lm_HandleLmpAuRandPdu_patch+0xf8>
  2109d2:	6868      	ldr	r0, [r5, #4]
  2109d4:	2100      	movs	r1, #0
  2109d6:	7b00      	ldrb	r0, [r0, #12]
  2109d8:	f3c0 0200 	ubfx	r2, r0, #0, #1
  2109dc:	4620      	mov	r0, r4
  2109de:	f69e f9af 	bl	aed40 <A103cc300>
  2109e2:	f884 a0a4 	strb.w	sl, [r4, #164]	@ 0xa4
  2109e6:	e07e      	b.n	210ae6 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  2109e8:	f884 90a4 	strb.w	r9, [r4, #164]	@ 0xa4
  2109ec:	e07b      	b.n	210ae6 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  2109ee:	f884 80a5 	strb.w	r8, [r4, #165]	@ 0xa5
  2109f2:	e078      	b.n	210ae6 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  2109f4:	6820      	ldr	r0, [r4, #0]
  2109f6:	f629 fef4 	bl	3a7e2 <A2d056c00>
  2109fa:	69e0      	ldr	r0, [r4, #28]
  2109fc:	0400      	lsls	r0, r0, #16
  2109fe:	d50c      	bpl.n	210a1a <lm_HandleLmpAuRandPdu_patch+0x12a>
  210a00:	6868      	ldr	r0, [r5, #4]
  210a02:	2100      	movs	r1, #0
  210a04:	7b00      	ldrb	r0, [r0, #12]
  210a06:	f3c0 0200 	ubfx	r2, r0, #0, #1
  210a0a:	4620      	mov	r0, r4
  210a0c:	f69e f998 	bl	aed40 <A103cc300>
  210a10:	f884 a0a4 	strb.w	sl, [r4, #164]	@ 0xa4
  210a14:	e8bd 9ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
  210a18:	e002      	b.n	210a20 <lm_HandleLmpAuRandPdu_patch+0x130>
  210a1a:	f884 90a4 	strb.w	r9, [r4, #164]	@ 0xa4
  210a1e:	e7f9      	b.n	210a14 <lm_HandleLmpAuRandPdu_patch+0x124>
  210a20:	6869      	ldr	r1, [r5, #4]
  210a22:	69e3      	ldr	r3, [r4, #28]
  210a24:	f104 0778 	add.w	r7, r4, #120	@ 0x78
  210a28:	7b0a      	ldrb	r2, [r1, #12]
  210a2a:	f3c3 30c0 	ubfx	r0, r3, #15, #1
  210a2e:	f3c2 0200 	ubfx	r2, r2, #0, #1
  210a32:	4290      	cmp	r0, r2
  210a34:	d007      	beq.n	210a46 <lm_HandleLmpAuRandPdu_patch+0x156>
  210a36:	f894 00a4 	ldrb.w	r0, [r4, #164]	@ 0xa4
  210a3a:	2801      	cmp	r0, #1
  210a3c:	d008      	beq.n	210a50 <lm_HandleLmpAuRandPdu_patch+0x160>
  210a3e:	f894 00a5 	ldrb.w	r0, [r4, #165]	@ 0xa5
  210a42:	2809      	cmp	r0, #9
  210a44:	d00c      	beq.n	210a60 <lm_HandleLmpAuRandPdu_patch+0x170>
  210a46:	f894 00a5 	ldrb.w	r0, [r4, #165]	@ 0xa5
  210a4a:	280c      	cmp	r0, #12
  210a4c:	d01e      	beq.n	210a8c <lm_HandleLmpAuRandPdu_patch+0x19c>
  210a4e:	e00b      	b.n	210a68 <lm_HandleLmpAuRandPdu_patch+0x178>
  210a50:	310d      	adds	r1, #13
  210a52:	2210      	movs	r2, #16
  210a54:	4638      	mov	r0, r7
  210a56:	f643 fe16 	bl	54686 <__aeabi_memcpy>
  210a5a:	f884 60a5 	strb.w	r6, [r4, #165]	@ 0xa5
  210a5e:	e7d9      	b.n	210a14 <lm_HandleLmpAuRandPdu_patch+0x124>
  210a60:	f894 00a3 	ldrb.w	r0, [r4, #163]	@ 0xa3
  210a64:	07c0      	lsls	r0, r0, #31
  210a66:	d0d5      	beq.n	210a14 <lm_HandleLmpAuRandPdu_patch+0x124>
  210a68:	f894 00a4 	ldrb.w	r0, [r4, #164]	@ 0xa4
  210a6c:	b360      	cbz	r0, 210ac8 <lm_HandleLmpAuRandPdu_patch+0x1d8>
  210a6e:	2802      	cmp	r0, #2
  210a70:	d023      	beq.n	210aba <lm_HandleLmpAuRandPdu_patch+0x1ca>
  210a72:	2801      	cmp	r0, #1
  210a74:	d028      	beq.n	210ac8 <lm_HandleLmpAuRandPdu_patch+0x1d8>
  210a76:	2804      	cmp	r0, #4
  210a78:	d026      	beq.n	210ac8 <lm_HandleLmpAuRandPdu_patch+0x1d8>
  210a7a:	2803      	cmp	r0, #3
  210a7c:	d024      	beq.n	210ac8 <lm_HandleLmpAuRandPdu_patch+0x1d8>
  210a7e:	2805      	cmp	r0, #5
  210a80:	d01b      	beq.n	210aba <lm_HandleLmpAuRandPdu_patch+0x1ca>
  210a82:	2806      	cmp	r0, #6
  210a84:	d019      	beq.n	210aba <lm_HandleLmpAuRandPdu_patch+0x1ca>
  210a86:	2807      	cmp	r0, #7
  210a88:	d049      	beq.n	210b1e <lm_HandleLmpAuRandPdu_patch+0x22e>
  210a8a:	e02c      	b.n	210ae6 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  210a8c:	6820      	ldr	r0, [r4, #0]
  210a8e:	f629 fea8 	bl	3a7e2 <A2d056c00>
  210a92:	69e0      	ldr	r0, [r4, #28]
  210a94:	6869      	ldr	r1, [r5, #4]
  210a96:	f340 32c0 	sbfx	r2, r0, #15, #1
  210a9a:	1c52      	adds	r2, r2, #1
  210a9c:	310d      	adds	r1, #13
  210a9e:	4620      	mov	r0, r4
  210aa0:	f69e f94e 	bl	aed40 <A103cc300>
  210aa4:	69e0      	ldr	r0, [r4, #28]
  210aa6:	f340 31c0 	sbfx	r1, r0, #15, #1
  210aaa:	1c49      	adds	r1, r1, #1
  210aac:	4620      	mov	r0, r4
  210aae:	f69e f866 	bl	aeb7e <Ad60fb600>
  210ab2:	200d      	movs	r0, #13
  210ab4:	f884 00a5 	strb.w	r0, [r4, #165]	@ 0xa5
  210ab8:	e015      	b.n	210ae6 <lm_HandleLmpAuRandPdu_patch+0x1f6>
  210aba:	4620      	mov	r0, r4
  210abc:	e8bd 5ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  210ac0:	2306      	movs	r3, #6
  210ac2:	210b      	movs	r1, #11
  210ac4:	f662 b9cb 	b.w	72e5e <A74b62e00>
  210ac8:	f894 20a3 	ldrb.w	r2, [r4, #163]	@ 0xa3
  210acc:	07d2      	lsls	r2, r2, #31
  210ace:	d01a      	beq.n	210b06 <lm_HandleLmpAuRandPdu_patch+0x216>
  210ad0:	f343 32c0 	sbfx	r2, r3, #15, #1
  210ad4:	1c52      	adds	r2, r2, #1
  210ad6:	310d      	adds	r1, #13
  210ad8:	4620      	mov	r0, r4
  210ada:	f69e f931 	bl	aed40 <A103cc300>
  210ade:	2100      	movs	r1, #0
  210ae0:	4620      	mov	r0, r4
  210ae2:	f69e f8dd 	bl	aeca0 <Ac1083420>
  210ae6:	6869      	ldr	r1, [r5, #4]
  210ae8:	69e0      	ldr	r0, [r4, #28]
  210aea:	7b09      	ldrb	r1, [r1, #12]
  210aec:	f3c0 30c0 	ubfx	r0, r0, #15, #1
  210af0:	f3c1 0100 	ubfx	r1, r1, #0, #1
  210af4:	4048      	eors	r0, r1
  210af6:	f080 0201 	eor.w	r2, r0, #1
  210afa:	4659      	mov	r1, fp
  210afc:	4620      	mov	r0, r4
  210afe:	e8bd 5ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  210b02:	f69d bff6 	b.w	aeaf2 <A6dfdcc00>
  210b06:	2801      	cmp	r0, #1
  210b08:	d002      	beq.n	210b10 <lm_HandleLmpAuRandPdu_patch+0x220>
  210b0a:	4620      	mov	r0, r4
  210b0c:	f601 fa59 	bl	11fc2 <Ab1826f00>
  210b10:	6869      	ldr	r1, [r5, #4]
  210b12:	2210      	movs	r2, #16
  210b14:	310d      	adds	r1, #13
  210b16:	4638      	mov	r0, r7
  210b18:	f643 fdb5 	bl	54686 <__aeabi_memcpy>
  210b1c:	e753      	b.n	2109c6 <lm_HandleLmpAuRandPdu_patch+0xd6>
  210b1e:	6820      	ldr	r0, [r4, #0]
  210b20:	f629 fe5f 	bl	3a7e2 <A2d056c00>
  210b24:	69e0      	ldr	r0, [r4, #28]
  210b26:	6869      	ldr	r1, [r5, #4]
  210b28:	f3c0 32c0 	ubfx	r2, r0, #15, #1
  210b2c:	4620      	mov	r0, r4
  210b2e:	e8bd 5ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  210b32:	310d      	adds	r1, #13
  210b34:	f69e b904 	b.w	aed40 <A103cc300>
  210b38:	0020c8e4 	.word	0x0020c8e4

00210b3c <DHM_BasebandRx_asm2>:
  210b3c:	2903      	cmp	r1, #3
  210b3e:	d108      	bne.n	210b52 <DHM_BasebandRx_asm2+0x16>
  210b40:	b403      	push	{r0, r1}
  210b42:	4628      	mov	r0, r5
  210b44:	4641      	mov	r1, r8
  210b46:	4622      	mov	r2, r4
  210b48:	f000 f812 	bl	210b70 <DHM_BasebandRx_patch2>
  210b4c:	bc03      	pop	{r0, r1}
  210b4e:	f606 bc34 	b.w	173ba <A6e998c00+0x1b3>
  210b52:	f606 bb89 	b.w	17268 <A6e998c00+0x61>

00210b56 <DHM_SetAclRxPktSlotCb_addin>:
  210b56:	4628      	mov	r0, r5
  210b58:	4631      	mov	r1, r6
  210b5a:	f000 f83a 	bl	210bd2 <DHM_SetAclRxPktSlotCb_patch>
  210b5e:	b118      	cbz	r0, 210b68 <DHM_SetAclRxPktSlotCb_addin+0x12>
  210b60:	4802      	ldr	r0, [pc, #8]	@ (210b6c <DHM_SetAclRxPktSlotCb_addin+0x16>)
  210b62:	7cc0      	ldrb	r0, [r0, #19]
  210b64:	f606 bee0 	b.w	17928 <A3ba06200+0x151>
  210b68:	f606 bef1 	b.w	1794e <A3ba06200+0x177>
  210b6c:	00201040 	.word	0x00201040

00210b70 <DHM_BasebandRx_patch2>:
  210b70:	b4f0      	push	{r4, r5, r6, r7}
  210b72:	790c      	ldrb	r4, [r1, #4]
  210b74:	2300      	movs	r3, #0
  210b76:	1d0d      	adds	r5, r1, #4
  210b78:	267f      	movs	r6, #127	@ 0x7f
  210b7a:	ebb6 0f54 	cmp.w	r6, r4, lsr #1
  210b7e:	d102      	bne.n	210b86 <DHM_BasebandRx_patch2+0x16>
  210b80:	786c      	ldrb	r4, [r5, #1]
  210b82:	2301      	movs	r3, #1
  210b84:	e000      	b.n	210b88 <DHM_BasebandRx_patch2+0x18>
  210b86:	0864      	lsrs	r4, r4, #1
  210b88:	7816      	ldrb	r6, [r2, #0]
  210b8a:	69c7      	ldr	r7, [r0, #28]
  210b8c:	f3c6 0502 	ubfx	r5, r6, #0, #3
  210b90:	f3c7 0702 	ubfx	r7, r7, #0, #3
  210b94:	42bd      	cmp	r5, r7
  210b96:	d103      	bne.n	210ba0 <DHM_BasebandRx_patch2+0x30>
  210b98:	2c05      	cmp	r4, #5
  210b9a:	d107      	bne.n	210bac <DHM_BasebandRx_patch2+0x3c>
  210b9c:	b133      	cbz	r3, 210bac <DHM_BasebandRx_patch2+0x3c>
  210b9e:	e003      	b.n	210ba8 <DHM_BasebandRx_patch2+0x38>
  210ba0:	2b00      	cmp	r3, #0
  210ba2:	d014      	beq.n	210bce <DHM_BasebandRx_patch2+0x5e>
  210ba4:	2c05      	cmp	r4, #5
  210ba6:	d112      	bne.n	210bce <DHM_BasebandRx_patch2+0x5e>
  210ba8:	0773      	lsls	r3, r6, #29
  210baa:	d110      	bne.n	210bce <DHM_BasebandRx_patch2+0x5e>
  210bac:	8852      	ldrh	r2, [r2, #2]
  210bae:	f641 73f8 	movw	r3, #8184	@ 0x1ff8
  210bb2:	421a      	tst	r2, r3
  210bb4:	d00b      	beq.n	210bce <DHM_BasebandRx_patch2+0x5e>
  210bb6:	f3c6 03c3 	ubfx	r3, r6, #3, #4
  210bba:	2b03      	cmp	r3, #3
  210bbc:	d001      	beq.n	210bc2 <DHM_BasebandRx_patch2+0x52>
  210bbe:	2b08      	cmp	r3, #8
  210bc0:	d105      	bne.n	210bce <DHM_BasebandRx_patch2+0x5e>
  210bc2:	bcf0      	pop	{r4, r5, r6, r7}
  210bc4:	f3c2 02c9 	ubfx	r2, r2, #3, #10
  210bc8:	b2d2      	uxtb	r2, r2
  210bca:	f619 be17 	b.w	2a7fc <A48d4a800>
  210bce:	bcf0      	pop	{r4, r5, r6, r7}
  210bd0:	4770      	bx	lr

00210bd2 <DHM_SetAclRxPktSlotCb_patch>:
  210bd2:	b570      	push	{r4, r5, r6, lr}
  210bd4:	4604      	mov	r4, r0
  210bd6:	8840      	ldrh	r0, [r0, #2]
  210bd8:	460d      	mov	r5, r1
  210bda:	f3c0 0001 	ubfx	r0, r0, #0, #2
  210bde:	2803      	cmp	r0, #3
  210be0:	d103      	bne.n	210bea <DHM_SetAclRxPktSlotCb_patch+0x18>
  210be2:	2020      	movs	r0, #32
  210be4:	f5f1 fb7b 	bl	22de <Acafb7c00>
  210be8:	b108      	cbz	r0, 210bee <DHM_SetAclRxPktSlotCb_patch+0x1c>
  210bea:	2001      	movs	r0, #1
  210bec:	bd70      	pop	{r4, r5, r6, pc}
  210bee:	7a60      	ldrb	r0, [r4, #9]
  210bf0:	f020 0001 	bic.w	r0, r0, #1
  210bf4:	7260      	strb	r0, [r4, #9]
  210bf6:	4628      	mov	r0, r5
  210bf8:	f68e f9ea 	bl	9efd0 <A8ed57800>
  210bfc:	2000      	movs	r0, #0
  210bfe:	bd70      	pop	{r4, r5, r6, pc}

00210c00 <DHM_GetTxLmpListCnt>:
  210c00:	e92d 41f0 	stmdb	sp!, {r4, r5, r6, r7, r8, lr}
  210c04:	2400      	movs	r4, #0
  210c06:	4626      	mov	r6, r4
  210c08:	4630      	mov	r0, r6
  210c0a:	f665 f8cc 	bl	75da6 <Af6f33800>
  210c0e:	0005      	movs	r5, r0
  210c10:	d019      	beq.n	210c46 <DHM_GetTxLmpListCnt+0x46>
  210c12:	f66e f84e 	bl	7ecb2 <_tx_v7m_get_and_disable_int>
  210c16:	4607      	mov	r7, r0
  210c18:	f105 000c 	add.w	r0, r5, #12
  210c1c:	4680      	mov	r8, r0
  210c1e:	f66b fac5 	bl	7c1ac <slist_empty>
  210c22:	b918      	cbnz	r0, 210c2c <DHM_GetTxLmpListCnt+0x2c>
  210c24:	4640      	mov	r0, r8
  210c26:	f66b fad8 	bl	7c1da <slist_count>
  210c2a:	4404      	add	r4, r0
  210c2c:	f105 0008 	add.w	r0, r5, #8
  210c30:	4605      	mov	r5, r0
  210c32:	f66b fabb 	bl	7c1ac <slist_empty>
  210c36:	b918      	cbnz	r0, 210c40 <DHM_GetTxLmpListCnt+0x40>
  210c38:	4628      	mov	r0, r5
  210c3a:	f66b face 	bl	7c1da <slist_count>
  210c3e:	4404      	add	r4, r0
  210c40:	4638      	mov	r0, r7
  210c42:	f66e f83a 	bl	7ecba <_tx_v7m_set_int>
  210c46:	1c76      	adds	r6, r6, #1
  210c48:	b2f6      	uxtb	r6, r6
  210c4a:	2e0d      	cmp	r6, #13
  210c4c:	d3dc      	bcc.n	210c08 <DHM_GetTxLmpListCnt+0x8>
  210c4e:	4620      	mov	r0, r4
  210c50:	e8bd 81f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, pc}

00210c54 <lc_checkScanEnable_patch>:
  210c54:	b510      	push	{r4, lr}
  210c56:	f7ff ffd3 	bl	210c00 <DHM_GetTxLmpListCnt>
  210c5a:	4604      	mov	r4, r0
  210c5c:	2020      	movs	r0, #32
  210c5e:	f5f1 fb3e 	bl	22de <Acafb7c00>
  210c62:	b108      	cbz	r0, 210c68 <lc_checkScanEnable_patch+0x14>
  210c64:	2c0a      	cmp	r4, #10
  210c66:	d909      	bls.n	210c7c <lc_checkScanEnable_patch+0x28>
  210c68:	4c05      	ldr	r4, [pc, #20]	@ (210c80 <lc_checkScanEnable_patch+0x2c>)
  210c6a:	7ae0      	ldrb	r0, [r4, #11]
  210c6c:	f664 fe05 	bl	7587a <A7abb2800>
  210c70:	f664 fff4 	bl	75c5c <Aa6129800>
  210c74:	20ff      	movs	r0, #255	@ 0xff
  210c76:	72e0      	strb	r0, [r4, #11]
  210c78:	2000      	movs	r0, #0
  210c7a:	bd10      	pop	{r4, pc}
  210c7c:	2001      	movs	r0, #1
  210c7e:	bd10      	pop	{r4, pc}
  210c80:	002023f0 	.word	0x002023f0

00210c84 <_lm_GetFilteredRSSI>:
  210c84:	b57f      	push	{r0, r1, r2, r3, r4, r5, r6, lr}
  210c86:	4605      	mov	r5, r0
  210c88:	4601      	mov	r1, r0
  210c8a:	2000      	movs	r0, #0
  210c8c:	f6ac fac4 	bl	bd218 <A21817000>
  210c90:	4e14      	ldr	r6, [pc, #80]	@ (210ce4 <_lm_GetFilteredRSSI+0x60>)
  210c92:	4604      	mov	r4, r0
  210c94:	f996 0000 	ldrsb.w	r0, [r6]
  210c98:	2803      	cmp	r0, #3
  210c9a:	dc1e      	bgt.n	210cda <_lm_GetFilteredRSSI+0x56>
  210c9c:	4812      	ldr	r0, [pc, #72]	@ (210ce8 <_lm_GetFilteredRSSI+0x64>)
  210c9e:	2108      	movs	r1, #8
  210ca0:	6a80      	ldr	r0, [r0, #40]	@ 0x28
  210ca2:	eb01 0080 	add.w	r0, r1, r0, lsl #2
  210ca6:	f5f1 fb1a 	bl	22de <Acafb7c00>
  210caa:	b1b0      	cbz	r0, 210cda <_lm_GetFilteredRSSI+0x56>
  210cac:	7830      	ldrb	r0, [r6, #0]
  210cae:	1c40      	adds	r0, r0, #1
  210cb0:	7030      	strb	r0, [r6, #0]
  210cb2:	200c      	movs	r0, #12
  210cb4:	f8ad 0000 	strh.w	r0, [sp]
  210cb8:	4668      	mov	r0, sp
  210cba:	9501      	str	r5, [sp, #4]
  210cbc:	f619 fd2a 	bl	2a714 <A4bd3b000>
  210cc0:	f6a2 f923 	bl	b2f0a <A6dc08b00>
  210cc4:	4a09      	ldr	r2, [pc, #36]	@ (210cec <_lm_GetFilteredRSSI+0x68>)
  210cc6:	4601      	mov	r1, r0
  210cc8:	f895 00a4 	ldrb.w	r0, [r5, #164]	@ 0xa4
  210ccc:	6812      	ldr	r2, [r2, #0]
  210cce:	ebc0 1000 	rsb	r0, r0, r0, lsl #4
  210cd2:	eb02 00c0 	add.w	r0, r2, r0, lsl #3
  210cd6:	f800 1c74 	strb.w	r1, [r0, #-116]
  210cda:	f994 0020 	ldrsb.w	r0, [r4, #32]
  210cde:	b004      	add	sp, #16
  210ce0:	bd70      	pop	{r4, r5, r6, pc}
  210ce2:	0000      	.short	0x0000
  210ce4:	00206ccb 	.word	0x00206ccb
  210ce8:	0020c88c 	.word	0x0020c88c
  210cec:	00206850 	.word	0x00206850

00210cf0 <gpio_lhlInterrupt_addin>:
  210cf0:	e8bd 47fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, r9, sl, lr}
  210cf4:	f000 b800 	b.w	210cf8 <gpio_lhlInterrupt_patch>

00210cf8 <gpio_lhlInterrupt_patch>:
  210cf8:	e92d 47fc 	stmdb	sp!, {r2, r3, r4, r5, r6, r7, r8, r9, sl, lr}
  210cfc:	f8df a0b4 	ldr.w	sl, [pc, #180]	@ 210db4 <gpio_lhlInterrupt_patch+0xbc>
  210d00:	2600      	movs	r6, #0
  210d02:	f64f 75ff 	movw	r5, #65535	@ 0xffff
  210d06:	f8da 0000 	ldr.w	r0, [sl]
  210d0a:	46a8      	mov	r8, r5
  210d0c:	2800      	cmp	r0, #0
  210d0e:	d04f      	beq.n	210db0 <gpio_lhlInterrupt_patch+0xb8>
  210d10:	4829      	ldr	r0, [pc, #164]	@ (210db8 <gpio_lhlInterrupt_patch+0xc0>)
  210d12:	7941      	ldrb	r1, [r0, #5]
  210d14:	b131      	cbz	r1, 210d24 <gpio_lhlInterrupt_patch+0x2c>
  210d16:	7980      	ldrb	r0, [r0, #6]
  210d18:	2501      	movs	r5, #1
  210d1a:	ea4f 1810 	mov.w	r8, r0, lsr #4
  210d1e:	f000 000f 	and.w	r0, r0, #15
  210d22:	4085      	lsls	r5, r0
  210d24:	2400      	movs	r4, #0
  210d26:	46e9      	mov	r9, sp
  210d28:	b2e0      	uxtb	r0, r4
  210d2a:	4607      	mov	r7, r0
  210d2c:	f5f3 fbd0 	bl	44d0 <gpio_getPortInterruptStatus>
  210d30:	f829 0014 	strh.w	r0, [r9, r4, lsl #1]
  210d34:	4601      	mov	r1, r0
  210d36:	4544      	cmp	r4, r8
  210d38:	d107      	bne.n	210d4a <gpio_lhlInterrupt_patch+0x52>
  210d3a:	43a9      	bics	r1, r5
  210d3c:	4638      	mov	r0, r7
  210d3e:	f5f3 fab9 	bl	42b4 <gpio_clearPortInterruptStatus>
  210d42:	f839 0014 	ldrh.w	r0, [r9, r4, lsl #1]
  210d46:	43a8      	bics	r0, r5
  210d48:	e004      	b.n	210d54 <gpio_lhlInterrupt_patch+0x5c>
  210d4a:	4638      	mov	r0, r7
  210d4c:	f5f3 fab2 	bl	42b4 <gpio_clearPortInterruptStatus>
  210d50:	f839 0014 	ldrh.w	r0, [r9, r4, lsl #1]
  210d54:	b100      	cbz	r0, 210d58 <gpio_lhlInterrupt_patch+0x60>
  210d56:	2601      	movs	r6, #1
  210d58:	1c64      	adds	r4, r4, #1
  210d5a:	2c03      	cmp	r4, #3
  210d5c:	dbe4      	blt.n	210d28 <gpio_lhlInterrupt_patch+0x30>
  210d5e:	2e00      	cmp	r6, #0
  210d60:	d026      	beq.n	210db0 <gpio_lhlInterrupt_patch+0xb8>
  210d62:	f8da 7000 	ldr.w	r7, [sl]
  210d66:	e021      	b.n	210dac <gpio_lhlInterrupt_patch+0xb4>
  210d68:	2400      	movs	r4, #0
  210d6a:	eb07 0044 	add.w	r0, r7, r4, lsl #1
  210d6e:	f839 5014 	ldrh.w	r5, [r9, r4, lsl #1]
  210d72:	8800      	ldrh	r0, [r0, #0]
  210d74:	4005      	ands	r5, r0
  210d76:	d015      	beq.n	210da4 <gpio_lhlInterrupt_patch+0xac>
  210d78:	2600      	movs	r6, #0
  210d7a:	f004 08ff 	and.w	r8, r4, #255	@ 0xff
  210d7e:	e00f      	b.n	210da0 <gpio_lhlInterrupt_patch+0xa8>
  210d80:	07e8      	lsls	r0, r5, #31
  210d82:	d00b      	beq.n	210d9c <gpio_lhlInterrupt_patch+0xa4>
  210d84:	b2f1      	uxtb	r1, r6
  210d86:	4640      	mov	r0, r8
  210d88:	f5f3 fb80 	bl	448c <A70310700>
  210d8c:	0700      	lsls	r0, r0, #28
  210d8e:	d505      	bpl.n	210d9c <gpio_lhlInterrupt_patch+0xa4>
  210d90:	ea46 1004 	orr.w	r0, r6, r4, lsl #4
  210d94:	b2c1      	uxtb	r1, r0
  210d96:	68ba      	ldr	r2, [r7, #8]
  210d98:	68f8      	ldr	r0, [r7, #12]
  210d9a:	4790      	blx	r2
  210d9c:	086d      	lsrs	r5, r5, #1
  210d9e:	1c76      	adds	r6, r6, #1
  210da0:	2d00      	cmp	r5, #0
  210da2:	d1ed      	bne.n	210d80 <gpio_lhlInterrupt_patch+0x88>
  210da4:	1c64      	adds	r4, r4, #1
  210da6:	2c03      	cmp	r4, #3
  210da8:	dbdf      	blt.n	210d6a <gpio_lhlInterrupt_patch+0x72>
  210daa:	693f      	ldr	r7, [r7, #16]
  210dac:	2f00      	cmp	r7, #0
  210dae:	d1db      	bne.n	210d68 <gpio_lhlInterrupt_patch+0x70>
  210db0:	e8bd 87fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, r9, sl, pc}
  210db4:	002058e4 	.word	0x002058e4
  210db8:	00200ba8 	.word	0x00200ba8

00210dbc <lhl_interruptHandler_addin>:
  210dbc:	f000 b800 	b.w	210dc0 <lhl_interruptHandler_patch>

00210dc0 <lhl_interruptHandler_patch>:
  210dc0:	480c      	ldr	r0, [pc, #48]	@ (210df4 <lhl_interruptHandler_patch+0x34>)
  210dc2:	b510      	push	{r4, lr}
  210dc4:	6800      	ldr	r0, [r0, #0]
  210dc6:	b130      	cbz	r0, 210dd6 <lhl_interruptHandler_patch+0x16>
  210dc8:	4780      	blx	r0
  210dca:	f5f5 fe1d 	bl	6a08 <Ab42e4000>
  210dce:	b910      	cbnz	r0, 210dd6 <lhl_interruptHandler_patch+0x16>
  210dd0:	2001      	movs	r0, #1
  210dd2:	f5f5 fc37 	bl	6644 <A04e27e00>
  210dd6:	2100      	movs	r1, #0
  210dd8:	4807      	ldr	r0, [pc, #28]	@ (210df8 <lhl_interruptHandler_patch+0x38>)
  210dda:	f5f5 fc4f 	bl	667c <A075c8000>
  210dde:	2800      	cmp	r0, #0
  210de0:	d107      	bne.n	210df2 <lhl_interruptHandler_patch+0x32>
  210de2:	203a      	movs	r0, #58	@ 0x3a
  210de4:	f641 f9fb 	bl	521de <Af758a800>
  210de8:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
  210dec:	203a      	movs	r0, #58	@ 0x3a
  210dee:	f641 ba59 	b.w	522a4 <Ac282ee00>
  210df2:	bd10      	pop	{r4, pc}
  210df4:	002064a0 	.word	0x002064a0
  210df8:	00006669 	.word	0x00006669

00210dfc <_rbg_init>:
  210dfc:	b570      	push	{r4, r5, r6, lr}
  210dfe:	4809      	ldr	r0, [pc, #36]	@ (210e24 <_rbg_init+0x28>)
  210e00:	6800      	ldr	r0, [r0, #0]
  210e02:	4c09      	ldr	r4, [pc, #36]	@ (210e28 <_rbg_init+0x2c>)
  210e04:	07c0      	lsls	r0, r0, #31
  210e06:	f04f 0501 	mov.w	r5, #1
  210e0a:	d008      	beq.n	210e1e <_rbg_init+0x22>
  210e0c:	f6a1 fb16 	bl	b243c <A94f39400>
  210e10:	4906      	ldr	r1, [pc, #24]	@ (210e2c <_rbg_init+0x30>)
  210e12:	8809      	ldrh	r1, [r1, #0]
  210e14:	4288      	cmp	r0, r1
  210e16:	d902      	bls.n	210e1e <_rbg_init+0x22>
  210e18:	2000      	movs	r0, #0
  210e1a:	6020      	str	r0, [r4, #0]
  210e1c:	bd70      	pop	{r4, r5, r6, pc}
  210e1e:	6025      	str	r5, [r4, #0]
  210e20:	bd70      	pop	{r4, r5, r6, pc}
  210e22:	0000      	.short	0x0000
  210e24:	003382d8 	.word	0x003382d8
  210e28:	00352600 	.word	0x00352600
  210e2c:	00205b58 	.word	0x00205b58

00210e30 <_sfi_write>:
  210e30:	e92d 47f7 	stmdb	sp!, {r0, r1, r2, r4, r5, r6, r7, r8, r9, sl, lr}
  210e34:	4853      	ldr	r0, [pc, #332]	@ (210f84 <_sfi_write+0x154>)
  210e36:	b085      	sub	sp, #20
  210e38:	460d      	mov	r5, r1
  210e3a:	7800      	ldrb	r0, [r0, #0]
  210e3c:	4616      	mov	r6, r2
  210e3e:	07c0      	lsls	r0, r0, #31
  210e40:	d009      	beq.n	210e56 <_sfi_write+0x26>
  210e42:	b13e      	cbz	r6, 210e54 <_sfi_write+0x24>
  210e44:	4850      	ldr	r0, [pc, #320]	@ (210f88 <_sfi_write+0x158>)
  210e46:	6803      	ldr	r3, [r0, #0]
  210e48:	b143      	cbz	r3, 210e5c <_sfi_write+0x2c>
  210e4a:	9805      	ldr	r0, [sp, #20]
  210e4c:	b008      	add	sp, #32
  210e4e:	e8bd 47f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
  210e52:	4718      	bx	r3
  210e54:	2000      	movs	r0, #0
  210e56:	b008      	add	sp, #32
  210e58:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
  210e5c:	2000      	movs	r0, #0
  210e5e:	f606 ffa8 	bl	17db2 <A9be6da00>
  210e62:	f8df 9128 	ldr.w	r9, [pc, #296]	@ 210f8c <_sfi_write+0x15c>
  210e66:	4f4a      	ldr	r7, [pc, #296]	@ (210f90 <_sfi_write+0x160>)
  210e68:	f899 0000 	ldrb.w	r0, [r9]
  210e6c:	07c0      	lsls	r0, r0, #31
  210e6e:	d002      	beq.n	210e76 <_sfi_write+0x46>
  210e70:	f607 f97e 	bl	18170 <Abea8a6c0>
  210e74:	e014      	b.n	210ea0 <_sfi_write+0x70>
  210e76:	7838      	ldrb	r0, [r7, #0]
  210e78:	06c0      	lsls	r0, r0, #27
  210e7a:	d502      	bpl.n	210e82 <_sfi_write+0x52>
  210e7c:	f607 f8a1 	bl	17fc2 <A659fac00>
  210e80:	e00e      	b.n	210ea0 <_sfi_write+0x70>
  210e82:	f607 f891 	bl	17fa8 <A3eb22c00>
  210e86:	f607 f881 	bl	17f8c <Aff865000>
  210e8a:	4604      	mov	r4, r0
  210e8c:	e006      	b.n	210e9c <_sfi_write+0x6c>
  210e8e:	f607 f87d 	bl	17f8c <Aff865000>
  210e92:	4604      	mov	r4, r0
  210e94:	f606 ff60 	bl	17d58 <A43917c00>
  210e98:	f607 f886 	bl	17fa8 <A3eb22c00>
  210e9c:	07a0      	lsls	r0, r4, #30
  210e9e:	d5f6      	bpl.n	210e8e <_sfi_write+0x5e>
  210ea0:	7838      	ldrb	r0, [r7, #0]
  210ea2:	0641      	lsls	r1, r0, #25
  210ea4:	d534      	bpl.n	210f10 <_sfi_write+0xe0>
  210ea6:	0780      	lsls	r0, r0, #30
  210ea8:	d501      	bpl.n	210eae <_sfi_write+0x7e>
  210eaa:	2480      	movs	r4, #128	@ 0x80
  210eac:	e001      	b.n	210eb2 <_sfi_write+0x82>
  210eae:	f44f 7480 	mov.w	r4, #256	@ 0x100
  210eb2:	20fc      	movs	r0, #252	@ 0xfc
  210eb4:	e000      	b.n	210eb8 <_sfi_write+0x88>
  210eb6:	0864      	lsrs	r4, r4, #1
  210eb8:	4284      	cmp	r4, r0
  210eba:	d8fc      	bhi.n	210eb6 <_sfi_write+0x86>
  210ebc:	9805      	ldr	r0, [sp, #20]
  210ebe:	fbb0 f1f4 	udiv	r1, r0, r4
  210ec2:	fb04 0011 	mls	r0, r4, r1, r0
  210ec6:	1a27      	subs	r7, r4, r0
  210ec8:	42b7      	cmp	r7, r6
  210eca:	d900      	bls.n	210ece <_sfi_write+0x9e>
  210ecc:	4637      	mov	r7, r6
  210ece:	1bf0      	subs	r0, r6, r7
  210ed0:	fbb0 f8f4 	udiv	r8, r0, r4
  210ed4:	fb04 0a18 	mls	sl, r4, r8, r0
  210ed8:	463a      	mov	r2, r7
  210eda:	4629      	mov	r1, r5
  210edc:	9805      	ldr	r0, [sp, #20]
  210ede:	f607 f8d1 	bl	18084 <Af102ec00>
  210ee2:	9805      	ldr	r0, [sp, #20]
  210ee4:	443d      	add	r5, r7
  210ee6:	4438      	add	r0, r7
  210ee8:	9005      	str	r0, [sp, #20]
  210eea:	e008      	b.n	210efe <_sfi_write+0xce>
  210eec:	4622      	mov	r2, r4
  210eee:	4629      	mov	r1, r5
  210ef0:	9805      	ldr	r0, [sp, #20]
  210ef2:	f607 f8c7 	bl	18084 <Af102ec00>
  210ef6:	9805      	ldr	r0, [sp, #20]
  210ef8:	4425      	add	r5, r4
  210efa:	4420      	add	r0, r4
  210efc:	9005      	str	r0, [sp, #20]
  210efe:	f1b8 0801 	subs.w	r8, r8, #1
  210f02:	d2f3      	bcs.n	210eec <_sfi_write+0xbc>
  210f04:	4652      	mov	r2, sl
  210f06:	4629      	mov	r1, r5
  210f08:	9805      	ldr	r0, [sp, #20]
  210f0a:	f607 f8bb 	bl	18084 <Af102ec00>
  210f0e:	e02f      	b.n	210f70 <_sfi_write+0x140>
  210f10:	2002      	movs	r0, #2
  210f12:	2400      	movs	r4, #0
  210f14:	f88d 0008 	strb.w	r0, [sp, #8]
  210f18:	2701      	movs	r7, #1
  210f1a:	e025      	b.n	210f68 <_sfi_write+0x138>
  210f1c:	f607 f844 	bl	17fa8 <A3eb22c00>
  210f20:	f89d 0016 	ldrb.w	r0, [sp, #22]
  210f24:	f88d 0009 	strb.w	r0, [sp, #9]
  210f28:	f89d 0015 	ldrb.w	r0, [sp, #21]
  210f2c:	f88d 000a 	strb.w	r0, [sp, #10]
  210f30:	f89d 0014 	ldrb.w	r0, [sp, #20]
  210f34:	f88d 000b 	strb.w	r0, [sp, #11]
  210f38:	f815 0b01 	ldrb.w	r0, [r5], #1
  210f3c:	f88d 000c 	strb.w	r0, [sp, #12]
  210f40:	9805      	ldr	r0, [sp, #20]
  210f42:	1c40      	adds	r0, r0, #1
  210f44:	9005      	str	r0, [sp, #20]
  210f46:	f607 f821 	bl	17f8c <Aff865000>
  210f4a:	0780      	lsls	r0, r0, #30
  210f4c:	d5fb      	bpl.n	210f46 <_sfi_write+0x116>
  210f4e:	2305      	movs	r3, #5
  210f50:	9700      	str	r7, [sp, #0]
  210f52:	461a      	mov	r2, r3
  210f54:	a902      	add	r1, sp, #8
  210f56:	2001      	movs	r0, #1
  210f58:	9701      	str	r7, [sp, #4]
  210f5a:	f68d fe7a 	bl	9ec52 <A5cdf10c0>
  210f5e:	f607 f815 	bl	17f8c <Aff865000>
  210f62:	07c0      	lsls	r0, r0, #31
  210f64:	d1fb      	bne.n	210f5e <_sfi_write+0x12e>
  210f66:	1c64      	adds	r4, r4, #1
  210f68:	42b4      	cmp	r4, r6
  210f6a:	d3d7      	bcc.n	210f1c <_sfi_write+0xec>
  210f6c:	f607 f8f3 	bl	18156 <A09cdc100>
  210f70:	f899 0000 	ldrb.w	r0, [r9]
  210f74:	07c0      	lsls	r0, r0, #31
  210f76:	d001      	beq.n	210f7c <_sfi_write+0x14c>
  210f78:	f607 f8eb 	bl	18152 <Ac4a7e600>
  210f7c:	f607 f8ad 	bl	180da <A2e364200>
  210f80:	4630      	mov	r0, r6
  210f82:	e768      	b.n	210e56 <_sfi_write+0x26>
  210f84:	002058cc 	.word	0x002058cc
  210f88:	002058b8 	.word	0x002058b8
  210f8c:	0020587e 	.word	0x0020587e
  210f90:	002058b4 	.word	0x002058b4

00210f94 <pmu_epds_post_epds_wakeup_settings_fix>:
  210f94:	b570      	push	{r4, r5, r6, lr}
  210f96:	bb58      	cbnz	r0, 210ff0 <pmu_epds_post_epds_wakeup_settings_fix+0x5c>
  210f98:	4e16      	ldr	r6, [pc, #88]	@ (210ff4 <pmu_epds_post_epds_wakeup_settings_fix+0x60>)
  210f9a:	6830      	ldr	r0, [r6, #0]
  210f9c:	02c0      	lsls	r0, r0, #11
  210f9e:	d501      	bpl.n	210fa4 <pmu_epds_post_epds_wakeup_settings_fix+0x10>
  210fa0:	f5f3 fb72 	bl	4688 <A62b5ee00>
  210fa4:	6830      	ldr	r0, [r6, #0]
  210fa6:	f44f 144e 	mov.w	r4, #3375104	@ 0x338000
  210faa:	0380      	lsls	r0, r0, #14
  210fac:	d50b      	bpl.n	210fc6 <pmu_epds_post_epds_wakeup_settings_fix+0x32>
  210fae:	4d12      	ldr	r5, [pc, #72]	@ (210ff8 <pmu_epds_post_epds_wakeup_settings_fix+0x64>)
  210fb0:	68a8      	ldr	r0, [r5, #8]
  210fb2:	b140      	cbz	r0, 210fc6 <pmu_epds_post_epds_wakeup_settings_fix+0x32>
  210fb4:	f5f3 f819 	bl	3fea <A9ba5ac00>
  210fb8:	68a8      	ldr	r0, [r5, #8]
  210fba:	07c0      	lsls	r0, r0, #31
  210fbc:	d003      	beq.n	210fc6 <pmu_epds_post_epds_wakeup_settings_fix+0x32>
  210fbe:	6820      	ldr	r0, [r4, #0]
  210fc0:	f040 0001 	orr.w	r0, r0, #1
  210fc4:	6020      	str	r0, [r4, #0]
  210fc6:	6830      	ldr	r0, [r6, #0]
  210fc8:	0300      	lsls	r0, r0, #12
  210fca:	d504      	bpl.n	210fd6 <pmu_epds_post_epds_wakeup_settings_fix+0x42>
  210fcc:	2000      	movs	r0, #0
  210fce:	f5f3 fc2b 	bl	4828 <A7549dc00>
  210fd2:	f5f3 fb7b 	bl	46cc <A6227f400>
  210fd6:	f8d4 01ac 	ldr.w	r0, [r4, #428]	@ 0x1ac
  210fda:	b948      	cbnz	r0, 210ff0 <pmu_epds_post_epds_wakeup_settings_fix+0x5c>
  210fdc:	4807      	ldr	r0, [pc, #28]	@ (210ffc <pmu_epds_post_epds_wakeup_settings_fix+0x68>)
  210fde:	7800      	ldrb	r0, [r0, #0]
  210fe0:	f66e fdb7 	bl	7fb52 <Af2ef9a00>
  210fe4:	4806      	ldr	r0, [pc, #24]	@ (211000 <pmu_epds_post_epds_wakeup_settings_fix+0x6c>)
  210fe6:	6800      	ldr	r0, [r0, #0]
  210fe8:	f5fc f926 	bl	d238 <A125a7fe8>
  210fec:	f5fc f949 	bl	d282 <A5ef17c00>
  210ff0:	2000      	movs	r0, #0
  210ff2:	bd70      	pop	{r4, r5, r6, pc}
  210ff4:	00200bdc 	.word	0x00200bdc
  210ff8:	00201c40 	.word	0x00201c40
  210ffc:	0020596c 	.word	0x0020596c
  211000:	00203168 	.word	0x00203168

00211004 <pmu_sleep_AttemptDeepSleep_addin>:
  211004:	b401      	push	{r0}
  211006:	f04f 0000 	mov.w	r0, #0
  21100a:	f248 11ac 	movw	r1, #33196	@ 0x81ac
  21100e:	f2c0 0133 	movt	r1, #51	@ 0x33
  211012:	6008      	str	r0, [r1, #0]
  211014:	bc01      	pop	{r0}
  211016:	f679 f86f 	bl	8a0f8 <Ac36f2800+0x34fe>
  21101a:	f5fc ff77 	bl	df0c <A3a9e0e00+0x36>
  21101e:	f5f2 bb18 	b.w	3652 <Ad0b9bc00+0x24f>
	...

00211024 <rfm_ProgramPllRamValues>:
  211024:	b510      	push	{r4, lr}
  211026:	f44f 02c0 	mov.w	r2, #6291456	@ 0x600000
  21102a:	2000      	movs	r0, #0
  21102c:	f8c2 03c8 	str.w	r0, [r2, #968]	@ 0x3c8
  211030:	f8c2 03cc 	str.w	r0, [r2, #972]	@ 0x3cc
  211034:	4907      	ldr	r1, [pc, #28]	@ (211054 <rfm_Radio_patch_init+0xa>)
  211036:	f44f 73b4 	mov.w	r3, #360	@ 0x168
  21103a:	5c0c      	ldrb	r4, [r1, r0]
  21103c:	f8c2 43d0 	str.w	r4, [r2, #976]	@ 0x3d0
  211040:	1c40      	adds	r0, r0, #1
  211042:	4298      	cmp	r0, r3
  211044:	d3f9      	bcc.n	21103a <rfm_ProgramPllRamValues+0x16>
  211046:	bd10      	pop	{r4, pc}

00211048 <rfm_RadioInitPost_patch>:
  211048:	e7ec      	b.n	211024 <rfm_ProgramPllRamValues>

0021104a <rfm_Radio_patch_init>:
  21104a:	f2af 0003 	subw	r0, pc, #3
  21104e:	4902      	ldr	r1, [pc, #8]	@ (211058 <rfm_Radio_patch_init+0xe>)
  211050:	6008      	str	r0, [r1, #0]
  211052:	4770      	bx	lr
  211054:	00210188 	.word	0x00210188
  211058:	00204698 	.word	0x00204698

0021105c <wiced_internal_btm_management_cback_patch>:
  21105c:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
  211060:	4d30      	ldr	r5, [pc, #192]	@ (211124 <wiced_internal_btm_management_cback_patch+0xc8>)
  211062:	b0a5      	sub	sp, #148	@ 0x94
  211064:	4681      	mov	r9, r0
  211066:	686f      	ldr	r7, [r5, #4]
  211068:	460e      	mov	r6, r1
  21106a:	2400      	movs	r4, #0
  21106c:	b127      	cbz	r7, 211078 <wiced_internal_btm_management_cback_patch+0x1c>
  21106e:	2301      	movs	r3, #1
  211070:	2200      	movs	r2, #0
  211072:	47b8      	blx	r7
  211074:	0004      	movs	r4, r0
  211076:	d10f      	bne.n	211098 <wiced_internal_btm_management_cback_patch+0x3c>
  211078:	4648      	mov	r0, r9
  21107a:	f1b9 0f0b 	cmp.w	r9, #11
  21107e:	d00e      	beq.n	21109e <wiced_internal_btm_management_cback_patch+0x42>
  211080:	4631      	mov	r1, r6
  211082:	f62d ff7f 	bl	3ef84 <wiced_internal_btm_management_cback>
  211086:	686c      	ldr	r4, [r5, #4]
  211088:	4607      	mov	r7, r0
  21108a:	b124      	cbz	r4, 211096 <wiced_internal_btm_management_cback_patch+0x3a>
  21108c:	4602      	mov	r2, r0
  21108e:	2300      	movs	r3, #0
  211090:	4631      	mov	r1, r6
  211092:	4648      	mov	r0, r9
  211094:	47a0      	blx	r4
  211096:	4638      	mov	r0, r7
  211098:	b025      	add	sp, #148	@ 0x94
  21109a:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
  21109e:	7930      	ldrb	r0, [r6, #4]
  2110a0:	4f21      	ldr	r7, [pc, #132]	@ (211128 <wiced_internal_btm_management_cback_patch+0xcc>)
  2110a2:	2802      	cmp	r0, #2
  2110a4:	d135      	bne.n	211112 <wiced_internal_btm_management_cback_patch+0xb6>
  2110a6:	f8df 8084 	ldr.w	r8, [pc, #132]	@ 21112c <wiced_internal_btm_management_cback_patch+0xd0>
  2110aa:	f8d8 0000 	ldr.w	r0, [r8]
  2110ae:	b378      	cbz	r0, 211110 <wiced_internal_btm_management_cback_patch+0xb4>
  2110b0:	7ab0      	ldrb	r0, [r6, #10]
  2110b2:	2500      	movs	r5, #0
  2110b4:	bb48      	cbnz	r0, 21110a <wiced_internal_btm_management_cback_patch+0xae>
  2110b6:	4668      	mov	r0, sp
  2110b8:	f62d fe93 	bl	3ede2 <Aa9ef4e00>
  2110bc:	f89d 0006 	ldrb.w	r0, [sp, #6]
  2110c0:	b1a8      	cbz	r0, 2110ee <wiced_internal_btm_management_cback_patch+0x92>
  2110c2:	9522      	str	r5, [sp, #136]	@ 0x88
  2110c4:	2206      	movs	r2, #6
  2110c6:	a922      	add	r1, sp, #136	@ 0x88
  2110c8:	f10d 001a 	add.w	r0, sp, #26
  2110cc:	9523      	str	r5, [sp, #140]	@ 0x8c
  2110ce:	f66c fefb 	bl	7dec8 <memcmp>
  2110d2:	b960      	cbnz	r0, 2110ee <wiced_internal_btm_management_cback_patch+0x92>
  2110d4:	4668      	mov	r0, sp
  2110d6:	f629 fe19 	bl	3ad0c <Afe42d780>
  2110da:	b140      	cbz	r0, 2110ee <wiced_internal_btm_management_cback_patch+0x92>
  2110dc:	f8d0 100e 	ldr.w	r1, [r0, #14]
  2110e0:	f8cd 101a 	str.w	r1, [sp, #26]
  2110e4:	8a40      	ldrh	r0, [r0, #18]
  2110e6:	f8ad 001e 	strh.w	r0, [sp, #30]
  2110ea:	f88d 5019 	strb.w	r5, [sp, #25]
  2110ee:	6838      	ldr	r0, [r7, #0]
  2110f0:	b158      	cbz	r0, 21110a <wiced_internal_btm_management_cback_patch+0xae>
  2110f2:	9522      	str	r5, [sp, #136]	@ 0x88
  2110f4:	2206      	movs	r2, #6
  2110f6:	a922      	add	r1, sp, #136	@ 0x88
  2110f8:	4668      	mov	r0, sp
  2110fa:	9523      	str	r5, [sp, #140]	@ 0x8c
  2110fc:	f66c fee4 	bl	7dec8 <memcmp>
  211100:	b118      	cbz	r0, 21110a <wiced_internal_btm_management_cback_patch+0xae>
  211102:	683a      	ldr	r2, [r7, #0]
  211104:	4669      	mov	r1, sp
  211106:	2012      	movs	r0, #18
  211108:	4790      	blx	r2
  21110a:	f8c8 5000 	str.w	r5, [r8]
  21110e:	e002      	b.n	211116 <wiced_internal_btm_management_cback_patch+0xba>
  211110:	e7ff      	b.n	211112 <wiced_internal_btm_management_cback_patch+0xb6>
  211112:	2001      	movs	r0, #1
  211114:	7068      	strb	r0, [r5, #1]
  211116:	683a      	ldr	r2, [r7, #0]
  211118:	b112      	cbz	r2, 211120 <wiced_internal_btm_management_cback_patch+0xc4>
  21111a:	4631      	mov	r1, r6
  21111c:	4648      	mov	r0, r9
  21111e:	4790      	blx	r2
  211120:	4620      	mov	r0, r4
  211122:	e7b9      	b.n	211098 <wiced_internal_btm_management_cback_patch+0x3c>
  211124:	002102f0 	.word	0x002102f0
  211128:	00206264 	.word	0x00206264
  21112c:	00206254 	.word	0x00206254

00211130 <tca_taskState1_new>:
  211130:	e92d 5ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, lr}
  211134:	f8df 809c 	ldr.w	r8, [pc, #156]	@ 2111d4 <tca_taskState1_new+0xa4>
  211138:	4925      	ldr	r1, [pc, #148]	@ (2111d0 <tca_taskState1_new+0xa0>)
  21113a:	4683      	mov	fp, r0
  21113c:	2500      	movs	r5, #0
  21113e:	f8d8 0000 	ldr.w	r0, [r8]
  211142:	6008      	str	r0, [r1, #0]
  211144:	462c      	mov	r4, r5
  211146:	4f24      	ldr	r7, [pc, #144]	@ (2111d8 <tca_taskState1_new+0xa8>)
  211148:	4e24      	ldr	r6, [pc, #144]	@ (2111dc <tca_taskState1_new+0xac>)
  21114a:	f8df 9094 	ldr.w	r9, [pc, #148]	@ 2111e0 <tca_taskState1_new+0xb0>
  21114e:	f64f 7aef 	movw	sl, #65519	@ 0xffef
  211152:	e011      	b.n	211178 <tca_taskState1_new+0x48>
  211154:	f8d9 1000 	ldr.w	r1, [r9]
  211158:	ea01 010a 	and.w	r1, r1, sl
  21115c:	f8c9 1000 	str.w	r1, [r9]
  211160:	f8d9 1000 	ldr.w	r1, [r9]
  211164:	f041 0110 	orr.w	r1, r1, #16
  211168:	f8c9 1000 	str.w	r1, [r9]
  21116c:	6830      	ldr	r0, [r6, #0]
  21116e:	68c0      	ldr	r0, [r0, #12]
  211170:	4780      	blx	r0
  211172:	1c64      	adds	r4, r4, #1
  211174:	4405      	add	r5, r0
  211176:	b2e4      	uxtb	r4, r4
  211178:	6838      	ldr	r0, [r7, #0]
  21117a:	4284      	cmp	r4, r0
  21117c:	d3ea      	bcc.n	211154 <tca_taskState1_new+0x24>
  21117e:	fbb5 f0f0 	udiv	r0, r5, r0
  211182:	b2c1      	uxtb	r1, r0
  211184:	4817      	ldr	r0, [pc, #92]	@ (2111e4 <tca_taskState1_new+0xb4>)
  211186:	f888 1000 	strb.w	r1, [r8]
  21118a:	4644      	mov	r4, r8
  21118c:	7800      	ldrb	r0, [r0, #0]
  21118e:	0680      	lsls	r0, r0, #26
  211190:	d507      	bpl.n	2111a2 <tca_taskState1_new+0x72>
  211192:	4815      	ldr	r0, [pc, #84]	@ (2111e8 <tca_taskState1_new+0xb8>)
  211194:	6832      	ldr	r2, [r6, #0]
  211196:	6800      	ldr	r0, [r0, #0]
  211198:	6912      	ldr	r2, [r2, #16]
  21119a:	f3c0 00c0 	ubfx	r0, r0, #3, #1
  21119e:	4790      	blx	r2
  2111a0:	7020      	strb	r0, [r4, #0]
  2111a2:	6831      	ldr	r1, [r6, #0]
  2111a4:	7820      	ldrb	r0, [r4, #0]
  2111a6:	6949      	ldr	r1, [r1, #20]
  2111a8:	4788      	blx	r1
  2111aa:	4605      	mov	r5, r0
  2111ac:	6830      	ldr	r0, [r6, #0]
  2111ae:	6981      	ldr	r1, [r0, #24]
  2111b0:	4788      	blx	r1
  2111b2:	4628      	mov	r0, r5
  2111b4:	f6af ff24 	bl	c1000 <A0b55ea00>
  2111b8:	70a0      	strb	r0, [r4, #2]
  2111ba:	f1a0 0132 	sub.w	r1, r0, #50	@ 0x32
  2111be:	7061      	strb	r1, [r4, #1]
  2111c0:	6831      	ldr	r1, [r6, #0]
  2111c2:	69c9      	ldr	r1, [r1, #28]
  2111c4:	4788      	blx	r1
  2111c6:	2102      	movs	r1, #2
  2111c8:	f88b 1028 	strb.w	r1, [fp, #40]	@ 0x28
  2111cc:	e8bd 9ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, ip, pc}
  2111d0:	00205e06 	.word	0x00205e06
  2111d4:	00205e02 	.word	0x00205e02
  2111d8:	0021042c 	.word	0x0021042c
  2111dc:	00205694 	.word	0x00205694
  2111e0:	00600728 	.word	0x00600728
  2111e4:	00200b64 	.word	0x00200b64
  2111e8:	00205db0 	.word	0x00205db0

002111ec <tsensor_equationInit_new>:
  2111ec:	b510      	push	{r4, lr}
  2111ee:	20ff      	movs	r0, #255	@ 0xff
  2111f0:	f60f ff19 	bl	21026 <A524fb200>
  2111f4:	4809      	ldr	r0, [pc, #36]	@ (21121c <tsensor_init_new+0x1a>)
  2111f6:	4908      	ldr	r1, [pc, #32]	@ (211218 <tsensor_init_new+0x16>)
  2111f8:	6001      	str	r1, [r0, #0]
  2111fa:	f640 2198 	movw	r1, #2712	@ 0xa98
  2111fe:	6041      	str	r1, [r0, #4]
  211200:	bd10      	pop	{r4, pc}

00211202 <tsensor_init_new>:
  211202:	4807      	ldr	r0, [pc, #28]	@ (211220 <tsensor_init_new+0x1e>)
  211204:	2100      	movs	r1, #0
  211206:	6001      	str	r1, [r0, #0]
  211208:	4805      	ldr	r0, [pc, #20]	@ (211220 <tsensor_init_new+0x1e>)
  21120a:	3024      	adds	r0, #36	@ 0x24
  21120c:	6001      	str	r1, [r0, #0]
  21120e:	6001      	str	r1, [r0, #0]
  211210:	2106      	movs	r1, #6
  211212:	6001      	str	r1, [r0, #0]
  211214:	4770      	bx	lr
  211216:	0000      	.short	0x0000
  211218:	ffff6000 	.word	0xffff6000
  21121c:	00205660 	.word	0x00205660
  211220:	00600704 	.word	0x00600704

00211224 <g_tsensor_funcTable_new>:
  211224:	002111ed 000bf717 00211203 000bf751     ..!.......!.Q...
  211234:	000bf775 000bf7b3 000bf7d7 000bf7eb     u...............
  211244:	000bf825 000bf7f3                       %.......
