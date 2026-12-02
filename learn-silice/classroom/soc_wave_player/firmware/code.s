
code.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	00010137          	lui	sp,0x10
       4:	00000097          	auipc	ra,0x0
       8:	1a0080e7          	jalr	416(ra) # 1a4 <main>
       c:	00000317          	auipc	t1,0x0
      10:	00830067          	jr	8(t1) # 14 <exit>

00000014 <exit>:
      14:	00000000          	.word	0x00000000
      18:	00008067          	ret

0000001c <cat>:
      1c:	00064783          	lbu	a5,0(a2)
      20:	00b57463          	bgeu	a0,a1,28 <cat+0xc>
      24:	00079663          	bnez	a5,30 <cat+0x14>
      28:	00050023          	sb	zero,0(a0)
      2c:	00008067          	ret
      30:	00150513          	addi	a0,a0,1
      34:	00160613          	addi	a2,a2,1
      38:	fef50fa3          	sb	a5,-1(a0)
      3c:	fe1ff06f          	j	1c <cat>

00000040 <make_path>:
      40:	fe010113          	addi	sp,sp,-32 # ffe0 <_files+0x6d28>
      44:	00912a23          	sw	s1,20(sp)
      48:	00060493          	mv	s1,a2
      4c:	00005637          	lui	a2,0x5
      50:	00812c23          	sw	s0,24(sp)
      54:	b0460613          	addi	a2,a2,-1276 # 4b04 <LEDS+0x4>
      58:	00058413          	mv	s0,a1
      5c:	02f50593          	addi	a1,a0,47
      60:	00112e23          	sw	ra,28(sp)
      64:	00b12623          	sw	a1,12(sp)
      68:	00000097          	auipc	ra,0x0
      6c:	fb4080e7          	jalr	-76(ra) # 1c <cat>
      70:	00c12583          	lw	a1,12(sp)
      74:	00040613          	mv	a2,s0
      78:	00000097          	auipc	ra,0x0
      7c:	fa4080e7          	jalr	-92(ra) # 1c <cat>
      80:	01812403          	lw	s0,24(sp)
      84:	00c12583          	lw	a1,12(sp)
      88:	01c12083          	lw	ra,28(sp)
      8c:	00048613          	mv	a2,s1
      90:	01412483          	lw	s1,20(sp)
      94:	02010113          	addi	sp,sp,32
      98:	00000317          	auipc	t1,0x0
      9c:	f8430067          	jr	-124(t1) # 1c <cat>

000000a0 <make_title>:
      a0:	00000793          	li	a5,0
      a4:	00f58733          	add	a4,a1,a5
      a8:	00074683          	lbu	a3,0(a4)
      ac:	04069263          	bnez	a3,f0 <make_title+0x50>
      b0:	00400693          	li	a3,4
      b4:	00f6da63          	bge	a3,a5,c8 <make_title+0x28>
      b8:	ffc74683          	lbu	a3,-4(a4)
      bc:	02e00713          	li	a4,46
      c0:	00e69463          	bne	a3,a4,c8 <make_title+0x28>
      c4:	ffc78793          	addi	a5,a5,-4
      c8:	00f65463          	bge	a2,a5,d0 <make_title+0x30>
      cc:	00060793          	mv	a5,a2
      d0:	00000713          	li	a4,0
      d4:	05f00813          	li	a6,95
      d8:	02e79063          	bne	a5,a4,f8 <make_title+0x58>
      dc:	02000793          	li	a5,32
      e0:	02c74c63          	blt	a4,a2,118 <make_title+0x78>
      e4:	00c50533          	add	a0,a0,a2
      e8:	00050023          	sb	zero,0(a0)
      ec:	00008067          	ret
      f0:	00178793          	addi	a5,a5,1
      f4:	fb1ff06f          	j	a4 <make_title+0x4>
      f8:	00e586b3          	add	a3,a1,a4
      fc:	0006c683          	lbu	a3,0(a3)
     100:	01069463          	bne	a3,a6,108 <make_title+0x68>
     104:	02000693          	li	a3,32
     108:	00e508b3          	add	a7,a0,a4
     10c:	00d88023          	sb	a3,0(a7)
     110:	00170713          	addi	a4,a4,1
     114:	fc5ff06f          	j	d8 <make_title+0x38>
     118:	00e506b3          	add	a3,a0,a4
     11c:	00f68023          	sb	a5,0(a3)
     120:	00170713          	addi	a4,a4,1
     124:	fbdff06f          	j	e0 <make_title+0x40>

00000128 <clear_audio>:
     128:	fe010113          	addi	sp,sp,-32
     12c:	000057b7          	lui	a5,0x5
     130:	00812c23          	sw	s0,24(sp)
     134:	aec7a403          	lw	s0,-1300(a5) # 4aec <AUDIO>
     138:	00112e23          	sw	ra,28(sp)
     13c:	00912a23          	sw	s1,20(sp)
     140:	00042703          	lw	a4,0(s0)
     144:	01212823          	sw	s2,16(sp)
     148:	01312623          	sw	s3,12(sp)
     14c:	00042783          	lw	a5,0(s0)
     150:	fef70ee3          	beq	a4,a5,14c <clear_audio+0x24>
     154:	00200493          	li	s1,2
     158:	00100993          	li	s3,1
     15c:	00042903          	lw	s2,0(s0)
     160:	20000613          	li	a2,512
     164:	00000593          	li	a1,0
     168:	00090513          	mv	a0,s2
     16c:	00001097          	auipc	ra,0x1
     170:	240080e7          	jalr	576(ra) # 13ac <memset>
     174:	00042783          	lw	a5,0(s0)
     178:	fef90ee3          	beq	s2,a5,174 <clear_audio+0x4c>
     17c:	03349063          	bne	s1,s3,19c <clear_audio+0x74>
     180:	01c12083          	lw	ra,28(sp)
     184:	01812403          	lw	s0,24(sp)
     188:	01412483          	lw	s1,20(sp)
     18c:	01012903          	lw	s2,16(sp)
     190:	00c12983          	lw	s3,12(sp)
     194:	02010113          	addi	sp,sp,32
     198:	00008067          	ret
     19c:	00100493          	li	s1,1
     1a0:	fbdff06f          	j	15c <clear_audio+0x34>

000001a4 <main>:
     1a4:	f6010113          	addi	sp,sp,-160
     1a8:	000057b7          	lui	a5,0x5
     1ac:	09412423          	sw	s4,136(sp)
     1b0:	b007aa03          	lw	s4,-1280(a5) # 4b00 <LEDS>
     1b4:	08112e23          	sw	ra,156(sp)
     1b8:	08812c23          	sw	s0,152(sp)
     1bc:	08912a23          	sw	s1,148(sp)
     1c0:	09212823          	sw	s2,144(sp)
     1c4:	09312623          	sw	s3,140(sp)
     1c8:	09512223          	sw	s5,132(sp)
     1cc:	09612023          	sw	s6,128(sp)
     1d0:	07712e23          	sw	s7,124(sp)
     1d4:	07812c23          	sw	s8,120(sp)
     1d8:	07912a23          	sw	s9,116(sp)
     1dc:	07a12823          	sw	s10,112(sp)
     1e0:	07b12623          	sw	s11,108(sp)
     1e4:	000017b7          	lui	a5,0x1
     1e8:	00005737          	lui	a4,0x5
     1ec:	6dc78793          	addi	a5,a5,1756 # 16dc <display_putchar>
     1f0:	000a2023          	sw	zero,0(s4)
     1f4:	e2f72a23          	sw	a5,-460(a4) # 4e34 <f_putchar>
     1f8:	00001097          	auipc	ra,0x1
     1fc:	370080e7          	jalr	880(ra) # 1568 <oled_init>
     200:	00001097          	auipc	ra,0x1
     204:	374080e7          	jalr	884(ra) # 1574 <oled_fullscreen>
     208:	00000513          	li	a0,0
     20c:	00001097          	auipc	ra,0x1
     210:	400080e7          	jalr	1024(ra) # 160c <oled_clear>
     214:	00001097          	auipc	ra,0x1
     218:	494080e7          	jalr	1172(ra) # 16a8 <display_framebuffer>
     21c:	00004637          	lui	a2,0x4
     220:	00000593          	li	a1,0
     224:	00001097          	auipc	ra,0x1
     228:	188080e7          	jalr	392(ra) # 13ac <memset>
     22c:	00000593          	li	a1,0
     230:	00000513          	li	a0,0
     234:	00001097          	auipc	ra,0x1
     238:	480080e7          	jalr	1152(ra) # 16b4 <display_set_cursor>
     23c:	00000593          	li	a1,0
     240:	0ff00513          	li	a0,255
     244:	00001097          	auipc	ra,0x1
     248:	484080e7          	jalr	1156(ra) # 16c8 <display_set_front_back_color>
     24c:	00005537          	lui	a0,0x5
     250:	b0850513          	addi	a0,a0,-1272 # 4b08 <LEDS+0x8>
     254:	00001097          	auipc	ra,0x1
     258:	7ac080e7          	jalr	1964(ra) # 1a00 <printf>
     25c:	000014b7          	lui	s1,0x1
     260:	00001437          	lui	s0,0x1
     264:	00001097          	auipc	ra,0x1
     268:	5a4080e7          	jalr	1444(ra) # 1808 <display_refresh>
     26c:	2f048493          	addi	s1,s1,752 # 12f0 <sdcard_writesector>
     270:	00001097          	auipc	ra,0x1
     274:	e64080e7          	jalr	-412(ra) # 10d4 <sdcard_init>
     278:	29c40413          	addi	s0,s0,668 # 129c <sdcard_readsector>
     27c:	00002097          	auipc	ra,0x2
     280:	d8c080e7          	jalr	-628(ra) # 2008 <fl_init>
     284:	00048593          	mv	a1,s1
     288:	00040513          	mv	a0,s0
     28c:	00003097          	auipc	ra,0x3
     290:	b78080e7          	jalr	-1160(ra) # 2e04 <fl_attach_media>
     294:	fe0518e3          	bnez	a0,284 <main+0xe0>
     298:	00005537          	lui	a0,0x5
     29c:	b1450513          	addi	a0,a0,-1260 # 4b14 <LEDS+0x14>
     2a0:	00001097          	auipc	ra,0x1
     2a4:	760080e7          	jalr	1888(ra) # 1a00 <printf>
     2a8:	00001097          	auipc	ra,0x1
     2ac:	560080e7          	jalr	1376(ra) # 1808 <display_refresh>
     2b0:	000057b7          	lui	a5,0x5
     2b4:	af07a983          	lw	s3,-1296(a5) # 4af0 <BUTTONS>
     2b8:	000057b7          	lui	a5,0x5
     2bc:	b1c78793          	addi	a5,a5,-1252 # 4b1c <LEDS+0x1c>
     2c0:	00f12223          	sw	a5,4(sp)
     2c4:	000057b7          	lui	a5,0x5
     2c8:	aec7aa83          	lw	s5,-1300(a5) # 4aec <AUDIO>
     2cc:	00000413          	li	s0,0
     2d0:	0009a483          	lw	s1,0(s3)
     2d4:	00001097          	auipc	ra,0x1
     2d8:	3d4080e7          	jalr	980(ra) # 16a8 <display_framebuffer>
     2dc:	00004637          	lui	a2,0x4
     2e0:	00000593          	li	a1,0
     2e4:	00005c37          	lui	s8,0x5
     2e8:	00005cb7          	lui	s9,0x5
     2ec:	0784f493          	andi	s1,s1,120
     2f0:	00001097          	auipc	ra,0x1
     2f4:	0bc080e7          	jalr	188(ra) # 13ac <memset>
     2f8:	00000913          	li	s2,0
     2fc:	00000b13          	li	s6,0
     300:	00400b93          	li	s7,4
     304:	be8c0c13          	addi	s8,s8,-1048 # 4be8 <tracks>
     308:	b38c8c93          	addi	s9,s9,-1224 # 4b38 <LEDS+0x38>
     30c:	01645463          	bge	s0,s6,314 <main+0x170>
     310:	00040b13          	mv	s6,s0
     314:	00bb0793          	addi	a5,s6,11
     318:	0087d463          	bge	a5,s0,320 <main+0x17c>
     31c:	ff540b13          	addi	s6,s0,-11
     320:	00000593          	li	a1,0
     324:	00000513          	li	a0,0
     328:	00001097          	auipc	ra,0x1
     32c:	38c080e7          	jalr	908(ra) # 16b4 <display_set_cursor>
     330:	07f90513          	addi	a0,s2,127
     334:	00090593          	mv	a1,s2
     338:	0ff57513          	zext.b	a0,a0
     33c:	00001097          	auipc	ra,0x1
     340:	38c080e7          	jalr	908(ra) # 16c8 <display_set_front_back_color>
     344:	00412503          	lw	a0,4(sp)
     348:	00790913          	addi	s2,s2,7
     34c:	0ff97913          	zext.b	s2,s2
     350:	00001097          	auipc	ra,0x1
     354:	6b0080e7          	jalr	1712(ra) # 1a00 <printf>
     358:	000b0d13          	mv	s10,s6
     35c:	05abd063          	bge	s7,s10,39c <main+0x1f8>
     360:	00001097          	auipc	ra,0x1
     364:	4a8080e7          	jalr	1192(ra) # 1808 <display_refresh>
     368:	0009a703          	lw	a4,0(s3)
     36c:	fff4c793          	not	a5,s1
     370:	07877713          	andi	a4,a4,120
     374:	00e7f7b3          	and	a5,a5,a4
     378:	0087f693          	andi	a3,a5,8
     37c:	06069c63          	bnez	a3,3f4 <main+0x250>
     380:	0107f693          	andi	a3,a5,16
     384:	08068863          	beqz	a3,414 <main+0x270>
     388:	fff40413          	addi	s0,s0,-1
     38c:	08044263          	bltz	s0,410 <main+0x26c>
     390:	088bd263          	bge	s7,s0,414 <main+0x270>
     394:	00000413          	li	s0,0
     398:	07c0006f          	j	414 <main+0x270>
     39c:	003d1793          	slli	a5,s10,0x3
     3a0:	018787b3          	add	a5,a5,s8
     3a4:	0007a583          	lw	a1,0(a5)
     3a8:	01500613          	li	a2,21
     3ac:	03010513          	addi	a0,sp,48
     3b0:	00000097          	auipc	ra,0x0
     3b4:	cf0080e7          	jalr	-784(ra) # a0 <make_title>
     3b8:	03a41863          	bne	s0,s10,3e8 <main+0x244>
     3bc:	0ff00593          	li	a1,255
     3c0:	00000513          	li	a0,0
     3c4:	00001097          	auipc	ra,0x1
     3c8:	304080e7          	jalr	772(ra) # 16c8 <display_set_front_back_color>
     3cc:	000d0593          	mv	a1,s10
     3d0:	03010613          	addi	a2,sp,48
     3d4:	000c8513          	mv	a0,s9
     3d8:	00001097          	auipc	ra,0x1
     3dc:	628080e7          	jalr	1576(ra) # 1a00 <printf>
     3e0:	001d0d13          	addi	s10,s10,1
     3e4:	f79ff06f          	j	35c <main+0x1b8>
     3e8:	00000593          	li	a1,0
     3ec:	0ff00513          	li	a0,255
     3f0:	fd5ff06f          	j	3c4 <main+0x220>
     3f4:	00140413          	addi	s0,s0,1
     3f8:	00044863          	bltz	s0,408 <main+0x264>
     3fc:	f88bd2e3          	bge	s7,s0,380 <main+0x1dc>
     400:	00000413          	li	s0,0
     404:	f7dff06f          	j	380 <main+0x1dc>
     408:	00400413          	li	s0,4
     40c:	f75ff06f          	j	380 <main+0x1dc>
     410:	00400413          	li	s0,4
     414:	0407f793          	andi	a5,a5,64
     418:	2c079a63          	bnez	a5,6ec <main+0x548>
     41c:	00070493          	mv	s1,a4
     420:	eedff06f          	j	30c <main+0x168>
     424:	08049063          	bnez	s1,4a4 <main+0x300>
     428:	00100413          	li	s0,1
     42c:	00078913          	mv	s2,a5
     430:	0740006f          	j	4a4 <main+0x300>
     434:	00000913          	li	s2,0
     438:	06c0006f          	j	4a4 <main+0x300>
     43c:	00005637          	lui	a2,0x5
     440:	0007a583          	lw	a1,0(a5)
     444:	b4060613          	addi	a2,a2,-1216 # 4b40 <LEDS+0x40>
     448:	0880006f          	j	4d0 <main+0x32c>
     44c:	00005537          	lui	a0,0x5
     450:	b5450513          	addi	a0,a0,-1196 # 4b54 <LEDS+0x54>
     454:	00001097          	auipc	ra,0x1
     458:	5ac080e7          	jalr	1452(ra) # 1a00 <printf>
     45c:	00001097          	auipc	ra,0x1
     460:	3ac080e7          	jalr	940(ra) # 1808 <display_refresh>
     464:	0009a783          	lw	a5,0(s3)
     468:	0787f793          	andi	a5,a5,120
     46c:	fe079ce3          	bnez	a5,464 <main+0x2c0>
     470:	0009a783          	lw	a5,0(s3)
     474:	0787f793          	andi	a5,a5,120
     478:	fe078ce3          	beqz	a5,470 <main+0x2cc>
     47c:	fff00913          	li	s2,-1
     480:	00048413          	mv	s0,s1
     484:	00090493          	mv	s1,s2
     488:	e404c4e3          	bltz	s1,2d0 <main+0x12c>
     48c:	00148413          	addi	s0,s1,1
     490:	00400793          	li	a5,4
     494:	fff48913          	addi	s2,s1,-1
     498:	f887d6e3          	bge	a5,s0,424 <main+0x280>
     49c:	00000413          	li	s0,0
     4a0:	f927cae3          	blt	a5,s2,434 <main+0x290>
     4a4:	00005b37          	lui	s6,0x5
     4a8:	00000097          	auipc	ra,0x0
     4ac:	c80080e7          	jalr	-896(ra) # 128 <clear_audio>
     4b0:	be8b0b13          	addi	s6,s6,-1048 # 4be8 <tracks>
     4b4:	00349b93          	slli	s7,s1,0x3
     4b8:	017b07b3          	add	a5,s6,s7
     4bc:	0047a583          	lw	a1,4(a5)
     4c0:	000a2023          	sw	zero,0(s4)
     4c4:	f6058ce3          	beqz	a1,43c <main+0x298>
     4c8:	00005637          	lui	a2,0x5
     4cc:	be460613          	addi	a2,a2,-1052 # 4be4 <LEDS+0xe4>
     4d0:	03010513          	addi	a0,sp,48
     4d4:	017b0b33          	add	s6,s6,s7
     4d8:	00000097          	auipc	ra,0x0
     4dc:	b68080e7          	jalr	-1176(ra) # 40 <make_path>
     4e0:	000b2b83          	lw	s7,0(s6)
     4e4:	01700613          	li	a2,23
     4e8:	01410513          	addi	a0,sp,20
     4ec:	000b8593          	mv	a1,s7
     4f0:	00000097          	auipc	ra,0x0
     4f4:	bb0080e7          	jalr	-1104(ra) # a0 <make_title>
     4f8:	00001097          	auipc	ra,0x1
     4fc:	1b0080e7          	jalr	432(ra) # 16a8 <display_framebuffer>
     500:	00005b37          	lui	s6,0x5
     504:	00050c13          	mv	s8,a0
     508:	b48b0593          	addi	a1,s6,-1208 # 4b48 <LEDS+0x48>
     50c:	03010513          	addi	a0,sp,48
     510:	00004097          	auipc	ra,0x4
     514:	1cc080e7          	jalr	460(ra) # 46dc <fl_fopen>
     518:	00050c93          	mv	s9,a0
     51c:	02050a63          	beqz	a0,550 <main+0x3ac>
     520:	00050693          	mv	a3,a0
     524:	00004637          	lui	a2,0x4
     528:	00100593          	li	a1,1
     52c:	000c0513          	mv	a0,s8
     530:	00004097          	auipc	ra,0x4
     534:	ba8080e7          	jalr	-1112(ra) # 40d8 <fl_fread>
     538:	00050d13          	mv	s10,a0
     53c:	000c8513          	mv	a0,s9
     540:	00004097          	auipc	ra,0x4
     544:	abc080e7          	jalr	-1348(ra) # 3ffc <fl_fclose>
     548:	000047b7          	lui	a5,0x4
     54c:	02fd0263          	beq	s10,a5,570 <main+0x3cc>
     550:	00000793          	li	a5,0
     554:	000046b7          	lui	a3,0x4
     558:	4077d713          	srai	a4,a5,0x7
     55c:	00fc0633          	add	a2,s8,a5
     560:	00171713          	slli	a4,a4,0x1
     564:	00e60023          	sb	a4,0(a2) # 4000 <fl_fclose+0x4>
     568:	00178793          	addi	a5,a5,1 # 4001 <fl_fclose+0x5>
     56c:	fed796e3          	bne	a5,a3,558 <main+0x3b4>
     570:	00000593          	li	a1,0
     574:	00000513          	li	a0,0
     578:	00001097          	auipc	ra,0x1
     57c:	13c080e7          	jalr	316(ra) # 16b4 <display_set_cursor>
     580:	00000593          	li	a1,0
     584:	0ff00513          	li	a0,255
     588:	00001097          	auipc	ra,0x1
     58c:	140080e7          	jalr	320(ra) # 16c8 <display_set_front_back_color>
     590:	00005537          	lui	a0,0x5
     594:	01410593          	addi	a1,sp,20
     598:	b4c50513          	addi	a0,a0,-1204 # 4b4c <LEDS+0x4c>
     59c:	00001097          	auipc	ra,0x1
     5a0:	464080e7          	jalr	1124(ra) # 1a00 <printf>
     5a4:	00005637          	lui	a2,0x5
     5a8:	be460613          	addi	a2,a2,-1052 # 4be4 <LEDS+0xe4>
     5ac:	000b8593          	mv	a1,s7
     5b0:	03010513          	addi	a0,sp,48
     5b4:	00000097          	auipc	ra,0x0
     5b8:	a8c080e7          	jalr	-1396(ra) # 40 <make_path>
     5bc:	b48b0593          	addi	a1,s6,-1208
     5c0:	03010513          	addi	a0,sp,48
     5c4:	00004097          	auipc	ra,0x4
     5c8:	118080e7          	jalr	280(ra) # 46dc <fl_fopen>
     5cc:	00a12023          	sw	a0,0(sp)
     5d0:	e6050ee3          	beqz	a0,44c <main+0x2a8>
     5d4:	00001097          	auipc	ra,0x1
     5d8:	234080e7          	jalr	564(ra) # 1808 <display_refresh>
     5dc:	0009a783          	lw	a5,0(s3)
     5e0:	00100d13          	li	s10,1
     5e4:	00000d93          	li	s11,0
     5e8:	0787f793          	andi	a5,a5,120
     5ec:	00000693          	li	a3,0
     5f0:	000d0b93          	mv	s7,s10
     5f4:	1ff00c13          	li	s8,511
     5f8:	01800c93          	li	s9,24
     5fc:	0009ab03          	lw	s6,0(s3)
     600:	fff7c793          	not	a5,a5
     604:	078b7b13          	andi	s6,s6,120
     608:	0167f7b3          	and	a5,a5,s6
     60c:	0207f713          	andi	a4,a5,32
     610:	0c071a63          	bnez	a4,6e4 <main+0x540>
     614:	0087f713          	andi	a4,a5,8
     618:	06071863          	bnez	a4,688 <main+0x4e4>
     61c:	0107f713          	andi	a4,a5,16
     620:	06071663          	bnez	a4,68c <main+0x4e8>
     624:	02078863          	beqz	a5,654 <main+0x4b0>
     628:	03768863          	beq	a3,s7,658 <main+0x4b4>
     62c:	00000097          	auipc	ra,0x0
     630:	afc080e7          	jalr	-1284(ra) # 128 <clear_audio>
     634:	019a2023          	sw	s9,0(s4)
     638:	000aa703          	lw	a4,0(s5)
     63c:	000aa783          	lw	a5,0(s5)
     640:	fef70ee3          	beq	a4,a5,63c <main+0x498>
     644:	00100713          	li	a4,1
     648:	000b0793          	mv	a5,s6
     64c:	00070693          	mv	a3,a4
     650:	fadff06f          	j	5fc <main+0x458>
     654:	fe0692e3          	bnez	a3,638 <main+0x494>
     658:	000aa783          	lw	a5,0(s5)
     65c:	00012683          	lw	a3,0(sp)
     660:	20000613          	li	a2,512
     664:	00078513          	mv	a0,a5
     668:	00100593          	li	a1,1
     66c:	00e12623          	sw	a4,12(sp)
     670:	00f12423          	sw	a5,8(sp)
     674:	00004097          	auipc	ra,0x4
     678:	a64080e7          	jalr	-1436(ra) # 40d8 <fl_fread>
     67c:	00812783          	lw	a5,8(sp)
     680:	00c12703          	lw	a4,12(sp)
     684:	02ac4263          	blt	s8,a0,6a8 <main+0x504>
     688:	00040913          	mv	s2,s0
     68c:	00012503          	lw	a0,0(sp)
     690:	00004097          	auipc	ra,0x4
     694:	96c080e7          	jalr	-1684(ra) # 3ffc <fl_fclose>
     698:	00000097          	auipc	ra,0x0
     69c:	a90080e7          	jalr	-1392(ra) # 128 <clear_audio>
     6a0:	000a2023          	sw	zero,0(s4)
     6a4:	dddff06f          	j	480 <main+0x2dc>
     6a8:	000aa683          	lw	a3,0(s5)
     6ac:	fed78ee3          	beq	a5,a3,6a8 <main+0x504>
     6b0:	f80d0793          	addi	a5,s10,-128
     6b4:	fffd0693          	addi	a3,s10,-1
     6b8:	0016b693          	seqz	a3,a3
     6bc:	0017b793          	seqz	a5,a5
     6c0:	00d7e7b3          	or	a5,a5,a3
     6c4:	00fdc6b3          	xor	a3,s11,a5
     6c8:	00fd8a63          	beq	s11,a5,6dc <main+0x538>
     6cc:	001d1d13          	slli	s10,s10,0x1
     6d0:	01aa2023          	sw	s10,0(s4)
     6d4:	00068d93          	mv	s11,a3
     6d8:	f71ff06f          	j	648 <main+0x4a4>
     6dc:	401d5d13          	srai	s10,s10,0x1
     6e0:	ff1ff06f          	j	6d0 <main+0x52c>
     6e4:	fff00913          	li	s2,-1
     6e8:	fa5ff06f          	j	68c <main+0x4e8>
     6ec:	00040493          	mv	s1,s0
     6f0:	d99ff06f          	j	488 <main+0x2e4>

000006f4 <sdcard_ponder>:
     6f4:	fe010113          	addi	sp,sp,-32
     6f8:	00112e23          	sw	ra,28(sp)
     6fc:	00812c23          	sw	s0,24(sp)
     700:	02010413          	addi	s0,sp,32
     704:	fe042623          	sw	zero,-20(s0)
     708:	fe042423          	sw	zero,-24(s0)
     70c:	0380006f          	j	744 <sdcard_ponder+0x50>
     710:	000057b7          	lui	a5,0x5
     714:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     718:	fec42703          	lw	a4,-20(s0)
     71c:	00676713          	ori	a4,a4,6
     720:	00e7a023          	sw	a4,0(a5)
     724:	00100713          	li	a4,1
     728:	fec42783          	lw	a5,-20(s0)
     72c:	40f707b3          	sub	a5,a4,a5
     730:	fef42623          	sw	a5,-20(s0)
     734:	00000013          	nop
     738:	fe842783          	lw	a5,-24(s0)
     73c:	00178793          	addi	a5,a5,1
     740:	fef42423          	sw	a5,-24(s0)
     744:	fe842703          	lw	a4,-24(s0)
     748:	00f00793          	li	a5,15
     74c:	fce7d2e3          	bge	a5,a4,710 <sdcard_ponder+0x1c>
     750:	00000013          	nop
     754:	00000013          	nop
     758:	01c12083          	lw	ra,28(sp)
     75c:	01812403          	lw	s0,24(sp)
     760:	02010113          	addi	sp,sp,32
     764:	00008067          	ret

00000768 <sdcard_send>:
     768:	fd010113          	addi	sp,sp,-48
     76c:	02112623          	sw	ra,44(sp)
     770:	02812423          	sw	s0,40(sp)
     774:	03010413          	addi	s0,sp,48
     778:	fca42e23          	sw	a0,-36(s0)
     77c:	fe042623          	sw	zero,-20(s0)
     780:	fe042423          	sw	zero,-24(s0)
     784:	fdc42783          	lw	a5,-36(s0)
     788:	fef42223          	sw	a5,-28(s0)
     78c:	fe442783          	lw	a5,-28(s0)
     790:	4077d793          	srai	a5,a5,0x7
     794:	0017f793          	andi	a5,a5,1
     798:	fef42423          	sw	a5,-24(s0)
     79c:	fec42783          	lw	a5,-20(s0)
     7a0:	fe442703          	lw	a4,-28(s0)
     7a4:	00f717b3          	sll	a5,a4,a5
     7a8:	fef42223          	sw	a5,-28(s0)
     7ac:	fe842783          	lw	a5,-24(s0)
     7b0:	00179693          	slli	a3,a5,0x1
     7b4:	000057b7          	lui	a5,0x5
     7b8:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     7bc:	fec42703          	lw	a4,-20(s0)
     7c0:	00e6e733          	or	a4,a3,a4
     7c4:	00e7a023          	sw	a4,0(a5)
     7c8:	00100713          	li	a4,1
     7cc:	fec42783          	lw	a5,-20(s0)
     7d0:	40f707b3          	sub	a5,a4,a5
     7d4:	fef42623          	sw	a5,-20(s0)
     7d8:	fe442783          	lw	a5,-28(s0)
     7dc:	4077d793          	srai	a5,a5,0x7
     7e0:	0017f793          	andi	a5,a5,1
     7e4:	fef42423          	sw	a5,-24(s0)
     7e8:	fec42783          	lw	a5,-20(s0)
     7ec:	fe442703          	lw	a4,-28(s0)
     7f0:	00f717b3          	sll	a5,a4,a5
     7f4:	fef42223          	sw	a5,-28(s0)
     7f8:	fe842783          	lw	a5,-24(s0)
     7fc:	00179693          	slli	a3,a5,0x1
     800:	000057b7          	lui	a5,0x5
     804:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     808:	fec42703          	lw	a4,-20(s0)
     80c:	00e6e733          	or	a4,a3,a4
     810:	00e7a023          	sw	a4,0(a5)
     814:	00100713          	li	a4,1
     818:	fec42783          	lw	a5,-20(s0)
     81c:	40f707b3          	sub	a5,a4,a5
     820:	fef42623          	sw	a5,-20(s0)
     824:	fe442783          	lw	a5,-28(s0)
     828:	4077d793          	srai	a5,a5,0x7
     82c:	0017f793          	andi	a5,a5,1
     830:	fef42423          	sw	a5,-24(s0)
     834:	fec42783          	lw	a5,-20(s0)
     838:	fe442703          	lw	a4,-28(s0)
     83c:	00f717b3          	sll	a5,a4,a5
     840:	fef42223          	sw	a5,-28(s0)
     844:	fe842783          	lw	a5,-24(s0)
     848:	00179693          	slli	a3,a5,0x1
     84c:	000057b7          	lui	a5,0x5
     850:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     854:	fec42703          	lw	a4,-20(s0)
     858:	00e6e733          	or	a4,a3,a4
     85c:	00e7a023          	sw	a4,0(a5)
     860:	00100713          	li	a4,1
     864:	fec42783          	lw	a5,-20(s0)
     868:	40f707b3          	sub	a5,a4,a5
     86c:	fef42623          	sw	a5,-20(s0)
     870:	fe442783          	lw	a5,-28(s0)
     874:	4077d793          	srai	a5,a5,0x7
     878:	0017f793          	andi	a5,a5,1
     87c:	fef42423          	sw	a5,-24(s0)
     880:	fec42783          	lw	a5,-20(s0)
     884:	fe442703          	lw	a4,-28(s0)
     888:	00f717b3          	sll	a5,a4,a5
     88c:	fef42223          	sw	a5,-28(s0)
     890:	fe842783          	lw	a5,-24(s0)
     894:	00179693          	slli	a3,a5,0x1
     898:	000057b7          	lui	a5,0x5
     89c:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     8a0:	fec42703          	lw	a4,-20(s0)
     8a4:	00e6e733          	or	a4,a3,a4
     8a8:	00e7a023          	sw	a4,0(a5)
     8ac:	00100713          	li	a4,1
     8b0:	fec42783          	lw	a5,-20(s0)
     8b4:	40f707b3          	sub	a5,a4,a5
     8b8:	fef42623          	sw	a5,-20(s0)
     8bc:	fe442783          	lw	a5,-28(s0)
     8c0:	4077d793          	srai	a5,a5,0x7
     8c4:	0017f793          	andi	a5,a5,1
     8c8:	fef42423          	sw	a5,-24(s0)
     8cc:	fec42783          	lw	a5,-20(s0)
     8d0:	fe442703          	lw	a4,-28(s0)
     8d4:	00f717b3          	sll	a5,a4,a5
     8d8:	fef42223          	sw	a5,-28(s0)
     8dc:	fe842783          	lw	a5,-24(s0)
     8e0:	00179693          	slli	a3,a5,0x1
     8e4:	000057b7          	lui	a5,0x5
     8e8:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     8ec:	fec42703          	lw	a4,-20(s0)
     8f0:	00e6e733          	or	a4,a3,a4
     8f4:	00e7a023          	sw	a4,0(a5)
     8f8:	00100713          	li	a4,1
     8fc:	fec42783          	lw	a5,-20(s0)
     900:	40f707b3          	sub	a5,a4,a5
     904:	fef42623          	sw	a5,-20(s0)
     908:	fe442783          	lw	a5,-28(s0)
     90c:	4077d793          	srai	a5,a5,0x7
     910:	0017f793          	andi	a5,a5,1
     914:	fef42423          	sw	a5,-24(s0)
     918:	fec42783          	lw	a5,-20(s0)
     91c:	fe442703          	lw	a4,-28(s0)
     920:	00f717b3          	sll	a5,a4,a5
     924:	fef42223          	sw	a5,-28(s0)
     928:	fe842783          	lw	a5,-24(s0)
     92c:	00179693          	slli	a3,a5,0x1
     930:	000057b7          	lui	a5,0x5
     934:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     938:	fec42703          	lw	a4,-20(s0)
     93c:	00e6e733          	or	a4,a3,a4
     940:	00e7a023          	sw	a4,0(a5)
     944:	00100713          	li	a4,1
     948:	fec42783          	lw	a5,-20(s0)
     94c:	40f707b3          	sub	a5,a4,a5
     950:	fef42623          	sw	a5,-20(s0)
     954:	fe442783          	lw	a5,-28(s0)
     958:	4077d793          	srai	a5,a5,0x7
     95c:	0017f793          	andi	a5,a5,1
     960:	fef42423          	sw	a5,-24(s0)
     964:	fec42783          	lw	a5,-20(s0)
     968:	fe442703          	lw	a4,-28(s0)
     96c:	00f717b3          	sll	a5,a4,a5
     970:	fef42223          	sw	a5,-28(s0)
     974:	fe842783          	lw	a5,-24(s0)
     978:	00179693          	slli	a3,a5,0x1
     97c:	000057b7          	lui	a5,0x5
     980:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     984:	fec42703          	lw	a4,-20(s0)
     988:	00e6e733          	or	a4,a3,a4
     98c:	00e7a023          	sw	a4,0(a5)
     990:	00100713          	li	a4,1
     994:	fec42783          	lw	a5,-20(s0)
     998:	40f707b3          	sub	a5,a4,a5
     99c:	fef42623          	sw	a5,-20(s0)
     9a0:	fe442783          	lw	a5,-28(s0)
     9a4:	4077d793          	srai	a5,a5,0x7
     9a8:	0017f793          	andi	a5,a5,1
     9ac:	fef42423          	sw	a5,-24(s0)
     9b0:	fec42783          	lw	a5,-20(s0)
     9b4:	fe442703          	lw	a4,-28(s0)
     9b8:	00f717b3          	sll	a5,a4,a5
     9bc:	fef42223          	sw	a5,-28(s0)
     9c0:	fe842783          	lw	a5,-24(s0)
     9c4:	00179693          	slli	a3,a5,0x1
     9c8:	000057b7          	lui	a5,0x5
     9cc:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     9d0:	fec42703          	lw	a4,-20(s0)
     9d4:	00e6e733          	or	a4,a3,a4
     9d8:	00e7a023          	sw	a4,0(a5)
     9dc:	00100713          	li	a4,1
     9e0:	fec42783          	lw	a5,-20(s0)
     9e4:	40f707b3          	sub	a5,a4,a5
     9e8:	fef42623          	sw	a5,-20(s0)
     9ec:	fe442783          	lw	a5,-28(s0)
     9f0:	4077d793          	srai	a5,a5,0x7
     9f4:	0017f793          	andi	a5,a5,1
     9f8:	fef42423          	sw	a5,-24(s0)
     9fc:	fec42783          	lw	a5,-20(s0)
     a00:	fe442703          	lw	a4,-28(s0)
     a04:	00f717b3          	sll	a5,a4,a5
     a08:	fef42223          	sw	a5,-28(s0)
     a0c:	fe842783          	lw	a5,-24(s0)
     a10:	00179693          	slli	a3,a5,0x1
     a14:	000057b7          	lui	a5,0x5
     a18:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     a1c:	fec42703          	lw	a4,-20(s0)
     a20:	00e6e733          	or	a4,a3,a4
     a24:	00e7a023          	sw	a4,0(a5)
     a28:	00100713          	li	a4,1
     a2c:	fec42783          	lw	a5,-20(s0)
     a30:	40f707b3          	sub	a5,a4,a5
     a34:	fef42623          	sw	a5,-20(s0)
     a38:	fe442783          	lw	a5,-28(s0)
     a3c:	4077d793          	srai	a5,a5,0x7
     a40:	0017f793          	andi	a5,a5,1
     a44:	fef42423          	sw	a5,-24(s0)
     a48:	fec42783          	lw	a5,-20(s0)
     a4c:	fe442703          	lw	a4,-28(s0)
     a50:	00f717b3          	sll	a5,a4,a5
     a54:	fef42223          	sw	a5,-28(s0)
     a58:	fe842783          	lw	a5,-24(s0)
     a5c:	00179693          	slli	a3,a5,0x1
     a60:	000057b7          	lui	a5,0x5
     a64:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     a68:	fec42703          	lw	a4,-20(s0)
     a6c:	00e6e733          	or	a4,a3,a4
     a70:	00e7a023          	sw	a4,0(a5)
     a74:	00100713          	li	a4,1
     a78:	fec42783          	lw	a5,-20(s0)
     a7c:	40f707b3          	sub	a5,a4,a5
     a80:	fef42623          	sw	a5,-20(s0)
     a84:	fe442783          	lw	a5,-28(s0)
     a88:	4077d793          	srai	a5,a5,0x7
     a8c:	0017f793          	andi	a5,a5,1
     a90:	fef42423          	sw	a5,-24(s0)
     a94:	fec42783          	lw	a5,-20(s0)
     a98:	fe442703          	lw	a4,-28(s0)
     a9c:	00f717b3          	sll	a5,a4,a5
     aa0:	fef42223          	sw	a5,-28(s0)
     aa4:	fe842783          	lw	a5,-24(s0)
     aa8:	00179693          	slli	a3,a5,0x1
     aac:	000057b7          	lui	a5,0x5
     ab0:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     ab4:	fec42703          	lw	a4,-20(s0)
     ab8:	00e6e733          	or	a4,a3,a4
     abc:	00e7a023          	sw	a4,0(a5)
     ac0:	00100713          	li	a4,1
     ac4:	fec42783          	lw	a5,-20(s0)
     ac8:	40f707b3          	sub	a5,a4,a5
     acc:	fef42623          	sw	a5,-20(s0)
     ad0:	fe442783          	lw	a5,-28(s0)
     ad4:	4077d793          	srai	a5,a5,0x7
     ad8:	0017f793          	andi	a5,a5,1
     adc:	fef42423          	sw	a5,-24(s0)
     ae0:	fec42783          	lw	a5,-20(s0)
     ae4:	fe442703          	lw	a4,-28(s0)
     ae8:	00f717b3          	sll	a5,a4,a5
     aec:	fef42223          	sw	a5,-28(s0)
     af0:	fe842783          	lw	a5,-24(s0)
     af4:	00179693          	slli	a3,a5,0x1
     af8:	000057b7          	lui	a5,0x5
     afc:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     b00:	fec42703          	lw	a4,-20(s0)
     b04:	00e6e733          	or	a4,a3,a4
     b08:	00e7a023          	sw	a4,0(a5)
     b0c:	00100713          	li	a4,1
     b10:	fec42783          	lw	a5,-20(s0)
     b14:	40f707b3          	sub	a5,a4,a5
     b18:	fef42623          	sw	a5,-20(s0)
     b1c:	fe442783          	lw	a5,-28(s0)
     b20:	4077d793          	srai	a5,a5,0x7
     b24:	0017f793          	andi	a5,a5,1
     b28:	fef42423          	sw	a5,-24(s0)
     b2c:	fec42783          	lw	a5,-20(s0)
     b30:	fe442703          	lw	a4,-28(s0)
     b34:	00f717b3          	sll	a5,a4,a5
     b38:	fef42223          	sw	a5,-28(s0)
     b3c:	fe842783          	lw	a5,-24(s0)
     b40:	00179693          	slli	a3,a5,0x1
     b44:	000057b7          	lui	a5,0x5
     b48:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     b4c:	fec42703          	lw	a4,-20(s0)
     b50:	00e6e733          	or	a4,a3,a4
     b54:	00e7a023          	sw	a4,0(a5)
     b58:	00100713          	li	a4,1
     b5c:	fec42783          	lw	a5,-20(s0)
     b60:	40f707b3          	sub	a5,a4,a5
     b64:	fef42623          	sw	a5,-20(s0)
     b68:	fe442783          	lw	a5,-28(s0)
     b6c:	4077d793          	srai	a5,a5,0x7
     b70:	0017f793          	andi	a5,a5,1
     b74:	fef42423          	sw	a5,-24(s0)
     b78:	fec42783          	lw	a5,-20(s0)
     b7c:	fe442703          	lw	a4,-28(s0)
     b80:	00f717b3          	sll	a5,a4,a5
     b84:	fef42223          	sw	a5,-28(s0)
     b88:	fe842783          	lw	a5,-24(s0)
     b8c:	00179693          	slli	a3,a5,0x1
     b90:	000057b7          	lui	a5,0x5
     b94:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     b98:	fec42703          	lw	a4,-20(s0)
     b9c:	00e6e733          	or	a4,a3,a4
     ba0:	00e7a023          	sw	a4,0(a5)
     ba4:	00100713          	li	a4,1
     ba8:	fec42783          	lw	a5,-20(s0)
     bac:	40f707b3          	sub	a5,a4,a5
     bb0:	fef42623          	sw	a5,-20(s0)
     bb4:	fe442783          	lw	a5,-28(s0)
     bb8:	4077d793          	srai	a5,a5,0x7
     bbc:	0017f793          	andi	a5,a5,1
     bc0:	fef42423          	sw	a5,-24(s0)
     bc4:	fec42783          	lw	a5,-20(s0)
     bc8:	fe442703          	lw	a4,-28(s0)
     bcc:	00f717b3          	sll	a5,a4,a5
     bd0:	fef42223          	sw	a5,-28(s0)
     bd4:	fe842783          	lw	a5,-24(s0)
     bd8:	00179693          	slli	a3,a5,0x1
     bdc:	000057b7          	lui	a5,0x5
     be0:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     be4:	fec42703          	lw	a4,-20(s0)
     be8:	00e6e733          	or	a4,a3,a4
     bec:	00e7a023          	sw	a4,0(a5)
     bf0:	00100713          	li	a4,1
     bf4:	fec42783          	lw	a5,-20(s0)
     bf8:	40f707b3          	sub	a5,a4,a5
     bfc:	fef42623          	sw	a5,-20(s0)
     c00:	fe442783          	lw	a5,-28(s0)
     c04:	4077d793          	srai	a5,a5,0x7
     c08:	0017f793          	andi	a5,a5,1
     c0c:	fef42423          	sw	a5,-24(s0)
     c10:	fec42783          	lw	a5,-20(s0)
     c14:	fe442703          	lw	a4,-28(s0)
     c18:	00f717b3          	sll	a5,a4,a5
     c1c:	fef42223          	sw	a5,-28(s0)
     c20:	fe842783          	lw	a5,-24(s0)
     c24:	00179693          	slli	a3,a5,0x1
     c28:	000057b7          	lui	a5,0x5
     c2c:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     c30:	fec42703          	lw	a4,-20(s0)
     c34:	00e6e733          	or	a4,a3,a4
     c38:	00e7a023          	sw	a4,0(a5)
     c3c:	00100713          	li	a4,1
     c40:	fec42783          	lw	a5,-20(s0)
     c44:	40f707b3          	sub	a5,a4,a5
     c48:	fef42623          	sw	a5,-20(s0)
     c4c:	000057b7          	lui	a5,0x5
     c50:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     c54:	00200713          	li	a4,2
     c58:	00e7a023          	sw	a4,0(a5)
     c5c:	000057b7          	lui	a5,0x5
     c60:	e247a783          	lw	a5,-476(a5) # 4e24 <sdcard_while_loading_callback>
     c64:	000780e7          	jalr	a5
     c68:	00000013          	nop
     c6c:	02c12083          	lw	ra,44(sp)
     c70:	02812403          	lw	s0,40(sp)
     c74:	03010113          	addi	sp,sp,48
     c78:	00008067          	ret

00000c7c <sdcard_read>:
     c7c:	fc010113          	addi	sp,sp,-64
     c80:	02112e23          	sw	ra,60(sp)
     c84:	02812c23          	sw	s0,56(sp)
     c88:	04010413          	addi	s0,sp,64
     c8c:	00050793          	mv	a5,a0
     c90:	00058713          	mv	a4,a1
     c94:	fcf407a3          	sb	a5,-49(s0)
     c98:	00070793          	mv	a5,a4
     c9c:	fcf40723          	sb	a5,-50(s0)
     ca0:	fce44783          	lbu	a5,-50(s0)
     ca4:	fef42223          	sw	a5,-28(s0)
     ca8:	fcf44783          	lbu	a5,-49(s0)
     cac:	fef42023          	sw	a5,-32(s0)
     cb0:	fe042623          	sw	zero,-20(s0)
     cb4:	0ff00793          	li	a5,255
     cb8:	fef42423          	sw	a5,-24(s0)
     cbc:	0600006f          	j	d1c <sdcard_read+0xa0>
     cc0:	000057b7          	lui	a5,0x5
     cc4:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     cc8:	00300713          	li	a4,3
     ccc:	00e7a023          	sw	a4,0(a5)
     cd0:	fec42783          	lw	a5,-20(s0)
     cd4:	00178793          	addi	a5,a5,1
     cd8:	fef42623          	sw	a5,-20(s0)
     cdc:	000057b7          	lui	a5,0x5
     ce0:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     ce4:	00200713          	li	a4,2
     ce8:	00e7a023          	sw	a4,0(a5)
     cec:	000057b7          	lui	a5,0x5
     cf0:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
     cf4:	0007a783          	lw	a5,0(a5)
     cf8:	fcf42e23          	sw	a5,-36(s0)
     cfc:	fe842783          	lw	a5,-24(s0)
     d00:	00179793          	slli	a5,a5,0x1
     d04:	fdc42703          	lw	a4,-36(s0)
     d08:	00f767b3          	or	a5,a4,a5
     d0c:	fef42423          	sw	a5,-24(s0)
     d10:	000057b7          	lui	a5,0x5
     d14:	e247a783          	lw	a5,-476(a5) # 4e24 <sdcard_while_loading_callback>
     d18:	000780e7          	jalr	a5
     d1c:	fe442783          	lw	a5,-28(s0)
     d20:	00078e63          	beqz	a5,d3c <sdcard_read+0xc0>
     d24:	fe042783          	lw	a5,-32(s0)
     d28:	fff78793          	addi	a5,a5,-1
     d2c:	fe842703          	lw	a4,-24(s0)
     d30:	40f757b3          	sra	a5,a4,a5
     d34:	0017f793          	andi	a5,a5,1
     d38:	f80794e3          	bnez	a5,cc0 <sdcard_read+0x44>
     d3c:	fe442783          	lw	a5,-28(s0)
     d40:	00079863          	bnez	a5,d50 <sdcard_read+0xd4>
     d44:	fec42703          	lw	a4,-20(s0)
     d48:	fe042783          	lw	a5,-32(s0)
     d4c:	f6f74ae3          	blt	a4,a5,cc0 <sdcard_read+0x44>
     d50:	fe842783          	lw	a5,-24(s0)
     d54:	0ff7f793          	zext.b	a5,a5
     d58:	00078513          	mv	a0,a5
     d5c:	03c12083          	lw	ra,60(sp)
     d60:	03812403          	lw	s0,56(sp)
     d64:	04010113          	addi	sp,sp,64
     d68:	00008067          	ret

00000d6c <sdcard_get>:
     d6c:	fd010113          	addi	sp,sp,-48
     d70:	02112623          	sw	ra,44(sp)
     d74:	02812423          	sw	s0,40(sp)
     d78:	03010413          	addi	s0,sp,48
     d7c:	00050793          	mv	a5,a0
     d80:	00058713          	mv	a4,a1
     d84:	fcf40fa3          	sb	a5,-33(s0)
     d88:	00070793          	mv	a5,a4
     d8c:	fcf40f23          	sb	a5,-34(s0)
     d90:	00000097          	auipc	ra,0x0
     d94:	4e4080e7          	jalr	1252(ra) # 1274 <sdcard_select>
     d98:	fde44703          	lbu	a4,-34(s0)
     d9c:	fdf44783          	lbu	a5,-33(s0)
     da0:	00070593          	mv	a1,a4
     da4:	00078513          	mv	a0,a5
     da8:	00000097          	auipc	ra,0x0
     dac:	ed4080e7          	jalr	-300(ra) # c7c <sdcard_read>
     db0:	00050793          	mv	a5,a0
     db4:	fef407a3          	sb	a5,-17(s0)
     db8:	00100793          	li	a5,1
     dbc:	fef42423          	sw	a5,-24(s0)
     dc0:	0280006f          	j	de8 <sdcard_get+0x7c>
     dc4:	00000593          	li	a1,0
     dc8:	00800513          	li	a0,8
     dcc:	00000097          	auipc	ra,0x0
     dd0:	eb0080e7          	jalr	-336(ra) # c7c <sdcard_read>
     dd4:	00050793          	mv	a5,a0
     dd8:	fef407a3          	sb	a5,-17(s0)
     ddc:	fe842783          	lw	a5,-24(s0)
     de0:	00178793          	addi	a5,a5,1
     de4:	fef42423          	sw	a5,-24(s0)
     de8:	fdf44783          	lbu	a5,-33(s0)
     dec:	0037d793          	srli	a5,a5,0x3
     df0:	0ff7f793          	zext.b	a5,a5
     df4:	00078713          	mv	a4,a5
     df8:	fe842783          	lw	a5,-24(s0)
     dfc:	fce7c4e3          	blt	a5,a4,dc4 <sdcard_get+0x58>
     e00:	00000097          	auipc	ra,0x0
     e04:	488080e7          	jalr	1160(ra) # 1288 <sdcard_unselect>
     e08:	fef44783          	lbu	a5,-17(s0)
     e0c:	00078513          	mv	a0,a5
     e10:	02c12083          	lw	ra,44(sp)
     e14:	02812403          	lw	s0,40(sp)
     e18:	03010113          	addi	sp,sp,48
     e1c:	00008067          	ret

00000e20 <sdcard_cmd>:
     e20:	fd010113          	addi	sp,sp,-48
     e24:	02112623          	sw	ra,44(sp)
     e28:	02812423          	sw	s0,40(sp)
     e2c:	03010413          	addi	s0,sp,48
     e30:	fca42e23          	sw	a0,-36(s0)
     e34:	00000097          	auipc	ra,0x0
     e38:	440080e7          	jalr	1088(ra) # 1274 <sdcard_select>
     e3c:	fe042623          	sw	zero,-20(s0)
     e40:	02c0006f          	j	e6c <sdcard_cmd+0x4c>
     e44:	fec42783          	lw	a5,-20(s0)
     e48:	fdc42703          	lw	a4,-36(s0)
     e4c:	00f707b3          	add	a5,a4,a5
     e50:	0007c783          	lbu	a5,0(a5)
     e54:	00078513          	mv	a0,a5
     e58:	00000097          	auipc	ra,0x0
     e5c:	910080e7          	jalr	-1776(ra) # 768 <sdcard_send>
     e60:	fec42783          	lw	a5,-20(s0)
     e64:	00178793          	addi	a5,a5,1
     e68:	fef42623          	sw	a5,-20(s0)
     e6c:	fec42703          	lw	a4,-20(s0)
     e70:	00500793          	li	a5,5
     e74:	fce7d8e3          	bge	a5,a4,e44 <sdcard_cmd+0x24>
     e78:	00000097          	auipc	ra,0x0
     e7c:	410080e7          	jalr	1040(ra) # 1288 <sdcard_unselect>
     e80:	00000013          	nop
     e84:	02c12083          	lw	ra,44(sp)
     e88:	02812403          	lw	s0,40(sp)
     e8c:	03010113          	addi	sp,sp,48
     e90:	00008067          	ret

00000e94 <sdcard_start_sector>:
     e94:	fe010113          	addi	sp,sp,-32
     e98:	00112e23          	sw	ra,28(sp)
     e9c:	00812c23          	sw	s0,24(sp)
     ea0:	02010413          	addi	s0,sp,32
     ea4:	fea42623          	sw	a0,-20(s0)
     ea8:	00000097          	auipc	ra,0x0
     eac:	3cc080e7          	jalr	972(ra) # 1274 <sdcard_select>
     eb0:	05100793          	li	a5,81
     eb4:	00078513          	mv	a0,a5
     eb8:	00000097          	auipc	ra,0x0
     ebc:	8b0080e7          	jalr	-1872(ra) # 768 <sdcard_send>
     ec0:	fec42783          	lw	a5,-20(s0)
     ec4:	0187d793          	srli	a5,a5,0x18
     ec8:	00078513          	mv	a0,a5
     ecc:	00000097          	auipc	ra,0x0
     ed0:	89c080e7          	jalr	-1892(ra) # 768 <sdcard_send>
     ed4:	fec42783          	lw	a5,-20(s0)
     ed8:	4107d793          	srai	a5,a5,0x10
     edc:	0ff7f793          	zext.b	a5,a5
     ee0:	00078513          	mv	a0,a5
     ee4:	00000097          	auipc	ra,0x0
     ee8:	884080e7          	jalr	-1916(ra) # 768 <sdcard_send>
     eec:	fec42783          	lw	a5,-20(s0)
     ef0:	4087d793          	srai	a5,a5,0x8
     ef4:	0ff7f793          	zext.b	a5,a5
     ef8:	00078513          	mv	a0,a5
     efc:	00000097          	auipc	ra,0x0
     f00:	86c080e7          	jalr	-1940(ra) # 768 <sdcard_send>
     f04:	fec42783          	lw	a5,-20(s0)
     f08:	0ff7f793          	zext.b	a5,a5
     f0c:	00078513          	mv	a0,a5
     f10:	00000097          	auipc	ra,0x0
     f14:	858080e7          	jalr	-1960(ra) # 768 <sdcard_send>
     f18:	05500793          	li	a5,85
     f1c:	00078513          	mv	a0,a5
     f20:	00000097          	auipc	ra,0x0
     f24:	848080e7          	jalr	-1976(ra) # 768 <sdcard_send>
     f28:	00000097          	auipc	ra,0x0
     f2c:	360080e7          	jalr	864(ra) # 1288 <sdcard_unselect>
     f30:	fffff097          	auipc	ra,0xfffff
     f34:	7c4080e7          	jalr	1988(ra) # 6f4 <sdcard_ponder>
     f38:	00100593          	li	a1,1
     f3c:	00800513          	li	a0,8
     f40:	00000097          	auipc	ra,0x0
     f44:	e2c080e7          	jalr	-468(ra) # d6c <sdcard_get>
     f48:	00050793          	mv	a5,a0
     f4c:	00078513          	mv	a0,a5
     f50:	01c12083          	lw	ra,28(sp)
     f54:	01812403          	lw	s0,24(sp)
     f58:	02010113          	addi	sp,sp,32
     f5c:	00008067          	ret

00000f60 <sdcard_read_sector>:
     f60:	fd010113          	addi	sp,sp,-48
     f64:	02112623          	sw	ra,44(sp)
     f68:	02812423          	sw	s0,40(sp)
     f6c:	03010413          	addi	s0,sp,48
     f70:	fca42e23          	sw	a0,-36(s0)
     f74:	fcb42c23          	sw	a1,-40(s0)
     f78:	fdc42503          	lw	a0,-36(s0)
     f7c:	00000097          	auipc	ra,0x0
     f80:	f18080e7          	jalr	-232(ra) # e94 <sdcard_start_sector>
     f84:	00050793          	mv	a5,a0
     f88:	fef405a3          	sb	a5,-21(s0)
     f8c:	feb44783          	lbu	a5,-21(s0)
     f90:	00078663          	beqz	a5,f9c <sdcard_read_sector+0x3c>
     f94:	fd842783          	lw	a5,-40(s0)
     f98:	08c0006f          	j	1024 <sdcard_read_sector+0xc4>
     f9c:	00100593          	li	a1,1
     fa0:	00100513          	li	a0,1
     fa4:	00000097          	auipc	ra,0x0
     fa8:	dc8080e7          	jalr	-568(ra) # d6c <sdcard_get>
     fac:	fe042623          	sw	zero,-20(s0)
     fb0:	03c0006f          	j	fec <sdcard_read_sector+0x8c>
     fb4:	00000593          	li	a1,0
     fb8:	00800513          	li	a0,8
     fbc:	00000097          	auipc	ra,0x0
     fc0:	db0080e7          	jalr	-592(ra) # d6c <sdcard_get>
     fc4:	00050793          	mv	a5,a0
     fc8:	fef401a3          	sb	a5,-29(s0)
     fcc:	fd842783          	lw	a5,-40(s0)
     fd0:	00178713          	addi	a4,a5,1
     fd4:	fce42c23          	sw	a4,-40(s0)
     fd8:	fe344703          	lbu	a4,-29(s0)
     fdc:	00e78023          	sb	a4,0(a5)
     fe0:	fec42783          	lw	a5,-20(s0)
     fe4:	00178793          	addi	a5,a5,1
     fe8:	fef42623          	sw	a5,-20(s0)
     fec:	fec42703          	lw	a4,-20(s0)
     ff0:	1ff00793          	li	a5,511
     ff4:	fce7d0e3          	bge	a5,a4,fb4 <sdcard_read_sector+0x54>
     ff8:	00000593          	li	a1,0
     ffc:	01000513          	li	a0,16
    1000:	00000097          	auipc	ra,0x0
    1004:	d6c080e7          	jalr	-660(ra) # d6c <sdcard_get>
    1008:	00050793          	mv	a5,a0
    100c:	fef42223          	sw	a5,-28(s0)
    1010:	00000097          	auipc	ra,0x0
    1014:	278080e7          	jalr	632(ra) # 1288 <sdcard_unselect>
    1018:	fffff097          	auipc	ra,0xfffff
    101c:	6dc080e7          	jalr	1756(ra) # 6f4 <sdcard_ponder>
    1020:	fd842783          	lw	a5,-40(s0)
    1024:	00078513          	mv	a0,a5
    1028:	02c12083          	lw	ra,44(sp)
    102c:	02812403          	lw	s0,40(sp)
    1030:	03010113          	addi	sp,sp,48
    1034:	00008067          	ret

00001038 <sdcard_preinit>:
    1038:	fe010113          	addi	sp,sp,-32
    103c:	00112e23          	sw	ra,28(sp)
    1040:	00812c23          	sw	s0,24(sp)
    1044:	02010413          	addi	s0,sp,32
    1048:	000057b7          	lui	a5,0x5
    104c:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
    1050:	00600713          	li	a4,6
    1054:	00e7a023          	sw	a4,0(a5)
    1058:	013137b7          	lui	a5,0x1313
    105c:	d0078513          	addi	a0,a5,-768 # 1312d00 <__stacktop+0x1302d00>
    1060:	00000097          	auipc	ra,0x0
    1064:	1fc080e7          	jalr	508(ra) # 125c <pause>
    1068:	fe042623          	sw	zero,-20(s0)
    106c:	fe042423          	sw	zero,-24(s0)
    1070:	0340006f          	j	10a4 <sdcard_preinit+0x6c>
    1074:	000057b7          	lui	a5,0x5
    1078:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
    107c:	fec42703          	lw	a4,-20(s0)
    1080:	00676713          	ori	a4,a4,6
    1084:	00e7a023          	sw	a4,0(a5)
    1088:	00100713          	li	a4,1
    108c:	fec42783          	lw	a5,-20(s0)
    1090:	40f707b3          	sub	a5,a4,a5
    1094:	fef42623          	sw	a5,-20(s0)
    1098:	fe842783          	lw	a5,-24(s0)
    109c:	00178793          	addi	a5,a5,1
    10a0:	fef42423          	sw	a5,-24(s0)
    10a4:	fe842703          	lw	a4,-24(s0)
    10a8:	09f00793          	li	a5,159
    10ac:	fce7d4e3          	bge	a5,a4,1074 <sdcard_preinit+0x3c>
    10b0:	000057b7          	lui	a5,0x5
    10b4:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
    10b8:	00600713          	li	a4,6
    10bc:	00e7a023          	sw	a4,0(a5)
    10c0:	00000013          	nop
    10c4:	01c12083          	lw	ra,28(sp)
    10c8:	01812403          	lw	s0,24(sp)
    10cc:	02010113          	addi	sp,sp,32
    10d0:	00008067          	ret

000010d4 <sdcard_init>:
    10d4:	fe010113          	addi	sp,sp,-32
    10d8:	00112e23          	sw	ra,28(sp)
    10dc:	00812c23          	sw	s0,24(sp)
    10e0:	02010413          	addi	s0,sp,32
    10e4:	000057b7          	lui	a5,0x5
    10e8:	00001737          	lui	a4,0x1
    10ec:	27070713          	addi	a4,a4,624 # 1270 <sdcard_idle>
    10f0:	e2e7a223          	sw	a4,-476(a5) # 4e24 <sdcard_while_loading_callback>
    10f4:	00000097          	auipc	ra,0x0
    10f8:	f44080e7          	jalr	-188(ra) # 1038 <sdcard_preinit>
    10fc:	000057b7          	lui	a5,0x5
    1100:	ae478513          	addi	a0,a5,-1308 # 4ae4 <cmd0>
    1104:	00000097          	auipc	ra,0x0
    1108:	d1c080e7          	jalr	-740(ra) # e20 <sdcard_cmd>
    110c:	00100593          	li	a1,1
    1110:	00800513          	li	a0,8
    1114:	00000097          	auipc	ra,0x0
    1118:	c58080e7          	jalr	-936(ra) # d6c <sdcard_get>
    111c:	00050793          	mv	a5,a0
    1120:	fef407a3          	sb	a5,-17(s0)
    1124:	fffff097          	auipc	ra,0xfffff
    1128:	5d0080e7          	jalr	1488(ra) # 6f4 <sdcard_ponder>
    112c:	fef44703          	lbu	a4,-17(s0)
    1130:	0ff00793          	li	a5,255
    1134:	00f71c63          	bne	a4,a5,114c <sdcard_init+0x78>
    1138:	013137b7          	lui	a5,0x1313
    113c:	d0078513          	addi	a0,a5,-768 # 1312d00 <__stacktop+0x1302d00>
    1140:	00000097          	auipc	ra,0x0
    1144:	11c080e7          	jalr	284(ra) # 125c <pause>
    1148:	fadff06f          	j	10f4 <sdcard_init+0x20>
    114c:	00000013          	nop
    1150:	000057b7          	lui	a5,0x5
    1154:	adc78513          	addi	a0,a5,-1316 # 4adc <cmd8>
    1158:	00000097          	auipc	ra,0x0
    115c:	cc8080e7          	jalr	-824(ra) # e20 <sdcard_cmd>
    1160:	00100593          	li	a1,1
    1164:	02800513          	li	a0,40
    1168:	00000097          	auipc	ra,0x0
    116c:	c04080e7          	jalr	-1020(ra) # d6c <sdcard_get>
    1170:	00050793          	mv	a5,a0
    1174:	fef407a3          	sb	a5,-17(s0)
    1178:	fffff097          	auipc	ra,0xfffff
    117c:	57c080e7          	jalr	1404(ra) # 6f4 <sdcard_ponder>
    1180:	000057b7          	lui	a5,0x5
    1184:	ad478513          	addi	a0,a5,-1324 # 4ad4 <cmd55>
    1188:	00000097          	auipc	ra,0x0
    118c:	c98080e7          	jalr	-872(ra) # e20 <sdcard_cmd>
    1190:	00100593          	li	a1,1
    1194:	00800513          	li	a0,8
    1198:	00000097          	auipc	ra,0x0
    119c:	bd4080e7          	jalr	-1068(ra) # d6c <sdcard_get>
    11a0:	00050793          	mv	a5,a0
    11a4:	fef407a3          	sb	a5,-17(s0)
    11a8:	fffff097          	auipc	ra,0xfffff
    11ac:	54c080e7          	jalr	1356(ra) # 6f4 <sdcard_ponder>
    11b0:	000057b7          	lui	a5,0x5
    11b4:	acc78513          	addi	a0,a5,-1332 # 4acc <acmd41>
    11b8:	00000097          	auipc	ra,0x0
    11bc:	c68080e7          	jalr	-920(ra) # e20 <sdcard_cmd>
    11c0:	00100593          	li	a1,1
    11c4:	00800513          	li	a0,8
    11c8:	00000097          	auipc	ra,0x0
    11cc:	ba4080e7          	jalr	-1116(ra) # d6c <sdcard_get>
    11d0:	00050793          	mv	a5,a0
    11d4:	fef407a3          	sb	a5,-17(s0)
    11d8:	fffff097          	auipc	ra,0xfffff
    11dc:	51c080e7          	jalr	1308(ra) # 6f4 <sdcard_ponder>
    11e0:	fef44783          	lbu	a5,-17(s0)
    11e4:	02078863          	beqz	a5,1214 <sdcard_init+0x140>
    11e8:	00000097          	auipc	ra,0x0
    11ec:	0a0080e7          	jalr	160(ra) # 1288 <sdcard_unselect>
    11f0:	fffff097          	auipc	ra,0xfffff
    11f4:	504080e7          	jalr	1284(ra) # 6f4 <sdcard_ponder>
    11f8:	001e87b7          	lui	a5,0x1e8
    11fc:	48078513          	addi	a0,a5,1152 # 1e8480 <__stacktop+0x1d8480>
    1200:	00000097          	auipc	ra,0x0
    1204:	05c080e7          	jalr	92(ra) # 125c <pause>
    1208:	00000097          	auipc	ra,0x0
    120c:	06c080e7          	jalr	108(ra) # 1274 <sdcard_select>
    1210:	f71ff06f          	j	1180 <sdcard_init+0xac>
    1214:	00000013          	nop
    1218:	000057b7          	lui	a5,0x5
    121c:	ac478513          	addi	a0,a5,-1340 # 4ac4 <cmd16>
    1220:	00000097          	auipc	ra,0x0
    1224:	c00080e7          	jalr	-1024(ra) # e20 <sdcard_cmd>
    1228:	00100593          	li	a1,1
    122c:	00800513          	li	a0,8
    1230:	00000097          	auipc	ra,0x0
    1234:	b3c080e7          	jalr	-1220(ra) # d6c <sdcard_get>
    1238:	00050793          	mv	a5,a0
    123c:	fef407a3          	sb	a5,-17(s0)
    1240:	fffff097          	auipc	ra,0xfffff
    1244:	4b4080e7          	jalr	1204(ra) # 6f4 <sdcard_ponder>
    1248:	00000013          	nop
    124c:	01c12083          	lw	ra,28(sp)
    1250:	01812403          	lw	s0,24(sp)
    1254:	02010113          	addi	sp,sp,32
    1258:	00008067          	ret

0000125c <pause>:
    125c:	c0002773          	rdcycle	a4
    1260:	c00027f3          	rdcycle	a5
    1264:	40e787b3          	sub	a5,a5,a4
    1268:	fea7ece3          	bltu	a5,a0,1260 <pause+0x4>
    126c:	00008067          	ret

00001270 <sdcard_idle>:
    1270:	00008067          	ret

00001274 <sdcard_select>:
    1274:	000057b7          	lui	a5,0x5
    1278:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
    127c:	00200713          	li	a4,2
    1280:	00e7a023          	sw	a4,0(a5)
    1284:	00008067          	ret

00001288 <sdcard_unselect>:
    1288:	000057b7          	lui	a5,0x5
    128c:	af47a783          	lw	a5,-1292(a5) # 4af4 <SDCARD>
    1290:	00600713          	li	a4,6
    1294:	00e7a023          	sw	a4,0(a5)
    1298:	00008067          	ret

0000129c <sdcard_readsector>:
    129c:	04060663          	beqz	a2,12e8 <sdcard_readsector+0x4c>
    12a0:	ff010113          	addi	sp,sp,-16
    12a4:	00912423          	sw	s1,8(sp)
    12a8:	01212223          	sw	s2,4(sp)
    12ac:	00112623          	sw	ra,12(sp)
    12b0:	00050493          	mv	s1,a0
    12b4:	00a60933          	add	s2,a2,a0
    12b8:	00048513          	mv	a0,s1
    12bc:	00000097          	auipc	ra,0x0
    12c0:	ca4080e7          	jalr	-860(ra) # f60 <sdcard_read_sector>
    12c4:	00148493          	addi	s1,s1,1
    12c8:	00050593          	mv	a1,a0
    12cc:	ff2496e3          	bne	s1,s2,12b8 <sdcard_readsector+0x1c>
    12d0:	00c12083          	lw	ra,12(sp)
    12d4:	00812483          	lw	s1,8(sp)
    12d8:	00412903          	lw	s2,4(sp)
    12dc:	00100513          	li	a0,1
    12e0:	01010113          	addi	sp,sp,16
    12e4:	00008067          	ret
    12e8:	00000513          	li	a0,0
    12ec:	00008067          	ret

000012f0 <sdcard_writesector>:
    12f0:	00000513          	li	a0,0
    12f4:	00008067          	ret

000012f8 <__divsi3>:
    12f8:	06054063          	bltz	a0,1358 <__umodsi3+0x10>
    12fc:	0605c663          	bltz	a1,1368 <__umodsi3+0x20>

00001300 <__udivsi3>:
    1300:	00058613          	mv	a2,a1
    1304:	00050593          	mv	a1,a0
    1308:	fff00513          	li	a0,-1
    130c:	02060c63          	beqz	a2,1344 <__udivsi3+0x44>
    1310:	00100693          	li	a3,1
    1314:	00b67a63          	bgeu	a2,a1,1328 <__udivsi3+0x28>
    1318:	00c05863          	blez	a2,1328 <__udivsi3+0x28>
    131c:	00161613          	slli	a2,a2,0x1
    1320:	00169693          	slli	a3,a3,0x1
    1324:	feb66ae3          	bltu	a2,a1,1318 <__udivsi3+0x18>
    1328:	00000513          	li	a0,0
    132c:	00c5e663          	bltu	a1,a2,1338 <__udivsi3+0x38>
    1330:	40c585b3          	sub	a1,a1,a2
    1334:	00d56533          	or	a0,a0,a3
    1338:	0016d693          	srli	a3,a3,0x1
    133c:	00165613          	srli	a2,a2,0x1
    1340:	fe0696e3          	bnez	a3,132c <__udivsi3+0x2c>
    1344:	00008067          	ret

00001348 <__umodsi3>:
    1348:	00008293          	mv	t0,ra
    134c:	fb5ff0ef          	jal	1300 <__udivsi3>
    1350:	00058513          	mv	a0,a1
    1354:	00028067          	jr	t0
    1358:	40a00533          	neg	a0,a0
    135c:	0005d863          	bgez	a1,136c <__umodsi3+0x24>
    1360:	40b005b3          	neg	a1,a1
    1364:	f95ff06f          	j	12f8 <__divsi3>
    1368:	40b005b3          	neg	a1,a1
    136c:	00008293          	mv	t0,ra
    1370:	f89ff0ef          	jal	12f8 <__divsi3>
    1374:	40a00533          	neg	a0,a0
    1378:	00028067          	jr	t0

0000137c <__modsi3>:
    137c:	00008293          	mv	t0,ra
    1380:	0005ca63          	bltz	a1,1394 <__modsi3+0x18>
    1384:	00054c63          	bltz	a0,139c <__modsi3+0x20>
    1388:	f79ff0ef          	jal	1300 <__udivsi3>
    138c:	00058513          	mv	a0,a1
    1390:	00028067          	jr	t0
    1394:	40b005b3          	neg	a1,a1
    1398:	fe0558e3          	bgez	a0,1388 <__modsi3+0xc>
    139c:	40a00533          	neg	a0,a0
    13a0:	f61ff0ef          	jal	1300 <__udivsi3>
    13a4:	40b00533          	neg	a0,a1
    13a8:	00028067          	jr	t0

000013ac <memset>:
    13ac:	00c50633          	add	a2,a0,a2
    13b0:	00050793          	mv	a5,a0
    13b4:	00c79463          	bne	a5,a2,13bc <memset+0x10>
    13b8:	00008067          	ret
    13bc:	00178793          	addi	a5,a5,1
    13c0:	feb78fa3          	sb	a1,-1(a5)
    13c4:	ff1ff06f          	j	13b4 <memset+0x8>

000013c8 <memcpy>:
    13c8:	00000793          	li	a5,0
    13cc:	00c79463          	bne	a5,a2,13d4 <memcpy+0xc>
    13d0:	00008067          	ret
    13d4:	00f58733          	add	a4,a1,a5
    13d8:	00074683          	lbu	a3,0(a4)
    13dc:	00f50733          	add	a4,a0,a5
    13e0:	00178793          	addi	a5,a5,1
    13e4:	00d70023          	sb	a3,0(a4)
    13e8:	fe5ff06f          	j	13cc <memcpy+0x4>

000013ec <strlen>:
    13ec:	00000793          	li	a5,0
    13f0:	00f50733          	add	a4,a0,a5
    13f4:	00074703          	lbu	a4,0(a4)
    13f8:	00071663          	bnez	a4,1404 <strlen+0x18>
    13fc:	00078513          	mv	a0,a5
    1400:	00008067          	ret
    1404:	00178793          	addi	a5,a5,1
    1408:	fe9ff06f          	j	13f0 <strlen+0x4>

0000140c <strncmp>:
    140c:	00000793          	li	a5,0
    1410:	00c79663          	bne	a5,a2,141c <strncmp+0x10>
    1414:	00000513          	li	a0,0
    1418:	00008067          	ret
    141c:	00f50733          	add	a4,a0,a5
    1420:	00074683          	lbu	a3,0(a4)
    1424:	00f58733          	add	a4,a1,a5
    1428:	00074703          	lbu	a4,0(a4)
    142c:	00e6e863          	bltu	a3,a4,143c <strncmp+0x30>
    1430:	00d76a63          	bltu	a4,a3,1444 <strncmp+0x38>
    1434:	00178793          	addi	a5,a5,1
    1438:	fd9ff06f          	j	1410 <strncmp+0x4>
    143c:	fff00513          	li	a0,-1
    1440:	00008067          	ret
    1444:	00100513          	li	a0,1
    1448:	00008067          	ret

0000144c <oled_wait>:
    144c:	00000013          	nop
    1450:	00000013          	nop
    1454:	00000013          	nop
    1458:	00000013          	nop
    145c:	00000013          	nop
    1460:	00000013          	nop
    1464:	00000013          	nop
    1468:	00008067          	ret

0000146c <oled_init_mode>:
    146c:	000057b7          	lui	a5,0x5
    1470:	af87a703          	lw	a4,-1288(a5) # 4af8 <OLED_RST>
    1474:	fe010113          	addi	sp,sp,-32
    1478:	00112e23          	sw	ra,28(sp)
    147c:	00812c23          	sw	s0,24(sp)
    1480:	00072023          	sw	zero,0(a4)
    1484:	00040737          	lui	a4,0x40
    1488:	00000013          	nop
    148c:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
    1490:	fe071ce3          	bnez	a4,1488 <oled_init_mode+0x1c>
    1494:	af87a703          	lw	a4,-1288(a5)
    1498:	00100693          	li	a3,1
    149c:	00d72023          	sw	a3,0(a4)
    14a0:	00040737          	lui	a4,0x40
    14a4:	00000013          	nop
    14a8:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
    14ac:	fe071ce3          	bnez	a4,14a4 <oled_init_mode+0x38>
    14b0:	af87a783          	lw	a5,-1288(a5)
    14b4:	0007a023          	sw	zero,0(a5)
    14b8:	000407b7          	lui	a5,0x40
    14bc:	00000013          	nop
    14c0:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
    14c4:	fe079ce3          	bnez	a5,14bc <oled_init_mode+0x50>
    14c8:	00005737          	lui	a4,0x5
    14cc:	afc72783          	lw	a5,-1284(a4) # 4afc <OLED>
    14d0:	2af00693          	li	a3,687
    14d4:	00d7a023          	sw	a3,0(a5)
    14d8:	000407b7          	lui	a5,0x40
    14dc:	00000013          	nop
    14e0:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
    14e4:	fe079ce3          	bnez	a5,14dc <oled_init_mode+0x70>
    14e8:	afc72403          	lw	s0,-1284(a4)
    14ec:	2a000793          	li	a5,672
    14f0:	00a12623          	sw	a0,12(sp)
    14f4:	00f42023          	sw	a5,0(s0)
    14f8:	00000097          	auipc	ra,0x0
    14fc:	f54080e7          	jalr	-172(ra) # 144c <oled_wait>
    1500:	00c12503          	lw	a0,12(sp)
    1504:	4a000793          	li	a5,1184
    1508:	00050463          	beqz	a0,1510 <oled_init_mode+0xa4>
    150c:	42000793          	li	a5,1056
    1510:	00f42023          	sw	a5,0(s0)
    1514:	00000097          	auipc	ra,0x0
    1518:	f38080e7          	jalr	-200(ra) # 144c <oled_wait>
    151c:	2fd00793          	li	a5,765
    1520:	00f42023          	sw	a5,0(s0)
    1524:	00000097          	auipc	ra,0x0
    1528:	f28080e7          	jalr	-216(ra) # 144c <oled_wait>
    152c:	4b100793          	li	a5,1201
    1530:	00f42023          	sw	a5,0(s0)
    1534:	00000097          	auipc	ra,0x0
    1538:	f18080e7          	jalr	-232(ra) # 144c <oled_wait>
    153c:	2a200793          	li	a5,674
    1540:	00f42023          	sw	a5,0(s0)
    1544:	00000097          	auipc	ra,0x0
    1548:	f08080e7          	jalr	-248(ra) # 144c <oled_wait>
    154c:	40000793          	li	a5,1024
    1550:	00f42023          	sw	a5,0(s0)
    1554:	01812403          	lw	s0,24(sp)
    1558:	01c12083          	lw	ra,28(sp)
    155c:	02010113          	addi	sp,sp,32
    1560:	00000317          	auipc	t1,0x0
    1564:	eec30067          	jr	-276(t1) # 144c <oled_wait>

00001568 <oled_init>:
    1568:	00000513          	li	a0,0
    156c:	00000317          	auipc	t1,0x0
    1570:	f0030067          	jr	-256(t1) # 146c <oled_init_mode>

00001574 <oled_fullscreen>:
    1574:	ff010113          	addi	sp,sp,-16
    1578:	000057b7          	lui	a5,0x5
    157c:	00812423          	sw	s0,8(sp)
    1580:	afc7a403          	lw	s0,-1284(a5) # 4afc <OLED>
    1584:	00112623          	sw	ra,12(sp)
    1588:	00912223          	sw	s1,4(sp)
    158c:	01212023          	sw	s2,0(sp)
    1590:	21500793          	li	a5,533
    1594:	00f42023          	sw	a5,0(s0)
    1598:	40000913          	li	s2,1024
    159c:	00000097          	auipc	ra,0x0
    15a0:	eb0080e7          	jalr	-336(ra) # 144c <oled_wait>
    15a4:	47f00493          	li	s1,1151
    15a8:	01242023          	sw	s2,0(s0)
    15ac:	00000097          	auipc	ra,0x0
    15b0:	ea0080e7          	jalr	-352(ra) # 144c <oled_wait>
    15b4:	00942023          	sw	s1,0(s0)
    15b8:	00000097          	auipc	ra,0x0
    15bc:	e94080e7          	jalr	-364(ra) # 144c <oled_wait>
    15c0:	27500793          	li	a5,629
    15c4:	00f42023          	sw	a5,0(s0)
    15c8:	00000097          	auipc	ra,0x0
    15cc:	e84080e7          	jalr	-380(ra) # 144c <oled_wait>
    15d0:	01242023          	sw	s2,0(s0)
    15d4:	00000097          	auipc	ra,0x0
    15d8:	e78080e7          	jalr	-392(ra) # 144c <oled_wait>
    15dc:	00942023          	sw	s1,0(s0)
    15e0:	00000097          	auipc	ra,0x0
    15e4:	e6c080e7          	jalr	-404(ra) # 144c <oled_wait>
    15e8:	25c00793          	li	a5,604
    15ec:	00f42023          	sw	a5,0(s0)
    15f0:	00812403          	lw	s0,8(sp)
    15f4:	00c12083          	lw	ra,12(sp)
    15f8:	00412483          	lw	s1,4(sp)
    15fc:	00012903          	lw	s2,0(sp)
    1600:	01010113          	addi	sp,sp,16
    1604:	00000317          	auipc	t1,0x0
    1608:	e4830067          	jr	-440(t1) # 144c <oled_wait>

0000160c <oled_clear>:
    160c:	fe010113          	addi	sp,sp,-32
    1610:	000057b7          	lui	a5,0x5
    1614:	01312623          	sw	s3,12(sp)
    1618:	afc7a983          	lw	s3,-1284(a5) # 4afc <OLED>
    161c:	00812c23          	sw	s0,24(sp)
    1620:	01212823          	sw	s2,16(sp)
    1624:	00112e23          	sw	ra,28(sp)
    1628:	00912a23          	sw	s1,20(sp)
    162c:	08000913          	li	s2,128
    1630:	40056413          	ori	s0,a0,1024
    1634:	08000493          	li	s1,128
    1638:	0089a023          	sw	s0,0(s3)
    163c:	00000097          	auipc	ra,0x0
    1640:	e10080e7          	jalr	-496(ra) # 144c <oled_wait>
    1644:	0089a023          	sw	s0,0(s3)
    1648:	00000097          	auipc	ra,0x0
    164c:	e04080e7          	jalr	-508(ra) # 144c <oled_wait>
    1650:	fff48493          	addi	s1,s1,-1
    1654:	0089a023          	sw	s0,0(s3)
    1658:	00000097          	auipc	ra,0x0
    165c:	df4080e7          	jalr	-524(ra) # 144c <oled_wait>
    1660:	fc049ce3          	bnez	s1,1638 <oled_clear+0x2c>
    1664:	fff90913          	addi	s2,s2,-1
    1668:	fc0916e3          	bnez	s2,1634 <oled_clear+0x28>
    166c:	01c12083          	lw	ra,28(sp)
    1670:	01812403          	lw	s0,24(sp)
    1674:	01412483          	lw	s1,20(sp)
    1678:	01012903          	lw	s2,16(sp)
    167c:	00c12983          	lw	s3,12(sp)
    1680:	02010113          	addi	sp,sp,32
    1684:	00008067          	ret

00001688 <oled_wait>:
    1688:	00000013          	nop
    168c:	00000013          	nop
    1690:	00000013          	nop
    1694:	00000013          	nop
    1698:	00000013          	nop
    169c:	00000013          	nop
    16a0:	00000013          	nop
    16a4:	00008067          	ret

000016a8 <display_framebuffer>:
    16a8:	00005537          	lui	a0,0x5
    16ac:	e5050513          	addi	a0,a0,-432 # 4e50 <framebuffer>
    16b0:	00008067          	ret

000016b4 <display_set_cursor>:
    16b4:	000057b7          	lui	a5,0x5
    16b8:	e2a7a823          	sw	a0,-464(a5) # 4e30 <cursor_x>
    16bc:	000057b7          	lui	a5,0x5
    16c0:	e2b7a623          	sw	a1,-468(a5) # 4e2c <cursor_y>
    16c4:	00008067          	ret

000016c8 <display_set_front_back_color>:
    16c8:	000057b7          	lui	a5,0x5
    16cc:	e2a784a3          	sb	a0,-471(a5) # 4e29 <front_color>
    16d0:	000057b7          	lui	a5,0x5
    16d4:	e2b78423          	sb	a1,-472(a5) # 4e28 <back_color>
    16d8:	00008067          	ret

000016dc <display_putchar>:
    16dc:	00a00793          	li	a5,10
    16e0:	00005737          	lui	a4,0x5
    16e4:	02f51663          	bne	a0,a5,1710 <display_putchar+0x34>
    16e8:	e2072823          	sw	zero,-464(a4) # 4e30 <cursor_x>
    16ec:	00005737          	lui	a4,0x5
    16f0:	e2c72783          	lw	a5,-468(a4) # 4e2c <cursor_y>
    16f4:	00878793          	addi	a5,a5,8
    16f8:	e2f72623          	sw	a5,-468(a4)
    16fc:	07f00713          	li	a4,127
    1700:	10f75263          	bge	a4,a5,1804 <display_putchar+0x128>
    1704:	000057b7          	lui	a5,0x5
    1708:	e207a623          	sw	zero,-468(a5) # 4e2c <cursor_y>
    170c:	00008067          	ret
    1710:	01f00793          	li	a5,31
    1714:	0ca7d063          	bge	a5,a0,17d4 <display_putchar+0xf8>
    1718:	000057b7          	lui	a5,0x5
    171c:	e2c7a783          	lw	a5,-468(a5) # 4e2c <cursor_y>
    1720:	07800693          	li	a3,120
    1724:	00800593          	li	a1,8
    1728:	00f6d663          	bge	a3,a5,1734 <display_putchar+0x58>
    172c:	08000593          	li	a1,128
    1730:	40f585b3          	sub	a1,a1,a5
    1734:	e3072683          	lw	a3,-464(a4)
    1738:	07b00613          	li	a2,123
    173c:	00500813          	li	a6,5
    1740:	00d65663          	bge	a2,a3,174c <display_putchar+0x70>
    1744:	08000813          	li	a6,128
    1748:	40d80833          	sub	a6,a6,a3
    174c:	00005637          	lui	a2,0x5
    1750:	e2864283          	lbu	t0,-472(a2) # 4e28 <back_color>
    1754:	00005637          	lui	a2,0x5
    1758:	e2964383          	lbu	t2,-471(a2) # 4e29 <front_color>
    175c:	00005637          	lui	a2,0x5
    1760:	e5060613          	addi	a2,a2,-432 # 4e50 <framebuffer>
    1764:	00c787b3          	add	a5,a5,a2
    1768:	00769693          	slli	a3,a3,0x7
    176c:	00d787b3          	add	a5,a5,a3
    1770:	00005637          	lui	a2,0x5
    1774:	00251693          	slli	a3,a0,0x2
    1778:	c1060613          	addi	a2,a2,-1008 # 4c10 <font>
    177c:	00a686b3          	add	a3,a3,a0
    1780:	00c686b3          	add	a3,a3,a2
    1784:	00100f93          	li	t6,1
    1788:	00000613          	li	a2,0
    178c:	04b65463          	bge	a2,a1,17d4 <display_putchar+0xf8>
    1790:	00cf9f33          	sll	t5,t6,a2
    1794:	00f60333          	add	t1,a2,a5
    1798:	00068893          	mv	a7,a3
    179c:	00000513          	li	a0,0
    17a0:	0280006f          	j	17c8 <display_putchar+0xec>
    17a4:	f608ce03          	lbu	t3,-160(a7)
    17a8:	00038e93          	mv	t4,t2
    17ac:	01ee7e33          	and	t3,t3,t5
    17b0:	000e1463          	bnez	t3,17b8 <display_putchar+0xdc>
    17b4:	00028e93          	mv	t4,t0
    17b8:	01d30023          	sb	t4,0(t1)
    17bc:	00150513          	addi	a0,a0,1
    17c0:	08030313          	addi	t1,t1,128
    17c4:	00188893          	addi	a7,a7,1
    17c8:	fd054ee3          	blt	a0,a6,17a4 <display_putchar+0xc8>
    17cc:	00160613          	addi	a2,a2,1
    17d0:	fbdff06f          	j	178c <display_putchar+0xb0>
    17d4:	e3072783          	lw	a5,-464(a4)
    17d8:	07f00693          	li	a3,127
    17dc:	00578793          	addi	a5,a5,5
    17e0:	00f6c663          	blt	a3,a5,17ec <display_putchar+0x110>
    17e4:	e2f72823          	sw	a5,-464(a4)
    17e8:	00008067          	ret
    17ec:	e2072823          	sw	zero,-464(a4)
    17f0:	00005737          	lui	a4,0x5
    17f4:	e2c72783          	lw	a5,-468(a4) # 4e2c <cursor_y>
    17f8:	00878793          	addi	a5,a5,8
    17fc:	e2f72623          	sw	a5,-468(a4)
    1800:	f0f6c2e3          	blt	a3,a5,1704 <display_putchar+0x28>
    1804:	00008067          	ret

00001808 <display_refresh>:
    1808:	fe010113          	addi	sp,sp,-32
    180c:	000057b7          	lui	a5,0x5
    1810:	01212823          	sw	s2,16(sp)
    1814:	afc7a903          	lw	s2,-1284(a5) # 4afc <OLED>
    1818:	01312623          	sw	s3,12(sp)
    181c:	000059b7          	lui	s3,0x5
    1820:	00912a23          	sw	s1,20(sp)
    1824:	01412423          	sw	s4,8(sp)
    1828:	00112e23          	sw	ra,28(sp)
    182c:	00812c23          	sw	s0,24(sp)
    1830:	00000493          	li	s1,0
    1834:	e5098993          	addi	s3,s3,-432 # 4e50 <framebuffer>
    1838:	00004a37          	lui	s4,0x4
    183c:	013487b3          	add	a5,s1,s3
    1840:	0007c403          	lbu	s0,0(a5)
    1844:	00148493          	addi	s1,s1,1
    1848:	00245413          	srli	s0,s0,0x2
    184c:	40046413          	ori	s0,s0,1024
    1850:	00892023          	sw	s0,0(s2)
    1854:	00000097          	auipc	ra,0x0
    1858:	e34080e7          	jalr	-460(ra) # 1688 <oled_wait>
    185c:	00892023          	sw	s0,0(s2)
    1860:	00000097          	auipc	ra,0x0
    1864:	e28080e7          	jalr	-472(ra) # 1688 <oled_wait>
    1868:	00892023          	sw	s0,0(s2)
    186c:	00000097          	auipc	ra,0x0
    1870:	e1c080e7          	jalr	-484(ra) # 1688 <oled_wait>
    1874:	fd4494e3          	bne	s1,s4,183c <display_refresh+0x34>
    1878:	01c12083          	lw	ra,28(sp)
    187c:	01812403          	lw	s0,24(sp)
    1880:	01412483          	lw	s1,20(sp)
    1884:	01012903          	lw	s2,16(sp)
    1888:	00c12983          	lw	s3,12(sp)
    188c:	00812a03          	lw	s4,8(sp)
    1890:	02010113          	addi	sp,sp,32
    1894:	00008067          	ret

00001898 <print_string>:
    1898:	ff010113          	addi	sp,sp,-16
    189c:	00812423          	sw	s0,8(sp)
    18a0:	00912223          	sw	s1,4(sp)
    18a4:	00112623          	sw	ra,12(sp)
    18a8:	00050413          	mv	s0,a0
    18ac:	000054b7          	lui	s1,0x5
    18b0:	00044503          	lbu	a0,0(s0)
    18b4:	00051c63          	bnez	a0,18cc <print_string+0x34>
    18b8:	00c12083          	lw	ra,12(sp)
    18bc:	00812403          	lw	s0,8(sp)
    18c0:	00412483          	lw	s1,4(sp)
    18c4:	01010113          	addi	sp,sp,16
    18c8:	00008067          	ret
    18cc:	e344a783          	lw	a5,-460(s1) # 4e34 <f_putchar>
    18d0:	00140413          	addi	s0,s0,1
    18d4:	000780e7          	jalr	a5
    18d8:	fd9ff06f          	j	18b0 <print_string+0x18>

000018dc <print_dec>:
    18dc:	ef010113          	addi	sp,sp,-272
    18e0:	10812423          	sw	s0,264(sp)
    18e4:	10912223          	sw	s1,260(sp)
    18e8:	10112623          	sw	ra,268(sp)
    18ec:	11212023          	sw	s2,256(sp)
    18f0:	00050413          	mv	s0,a0
    18f4:	000054b7          	lui	s1,0x5
    18f8:	08045063          	bgez	s0,1978 <print_dec+0x9c>
    18fc:	e344a783          	lw	a5,-460(s1) # 4e34 <f_putchar>
    1900:	02d00513          	li	a0,45
    1904:	40800433          	neg	s0,s0
    1908:	000780e7          	jalr	a5
    190c:	fedff06f          	j	18f8 <print_dec+0x1c>
    1910:	00040513          	mv	a0,s0
    1914:	00a00593          	li	a1,10
    1918:	00000097          	auipc	ra,0x0
    191c:	9e0080e7          	jalr	-1568(ra) # 12f8 <__divsi3>
    1920:	00251793          	slli	a5,a0,0x2
    1924:	00f507b3          	add	a5,a0,a5
    1928:	00179793          	slli	a5,a5,0x1
    192c:	40f40433          	sub	s0,s0,a5
    1930:	00148493          	addi	s1,s1,1
    1934:	fe848fa3          	sb	s0,-1(s1)
    1938:	00050413          	mv	s0,a0
    193c:	fc041ae3          	bnez	s0,1910 <print_dec+0x34>
    1940:	fd2488e3          	beq	s1,s2,1910 <print_dec+0x34>
    1944:	00005437          	lui	s0,0x5
    1948:	fff4c503          	lbu	a0,-1(s1)
    194c:	e3442783          	lw	a5,-460(s0) # 4e34 <f_putchar>
    1950:	fff48493          	addi	s1,s1,-1
    1954:	03050513          	addi	a0,a0,48
    1958:	000780e7          	jalr	a5
    195c:	ff2496e3          	bne	s1,s2,1948 <print_dec+0x6c>
    1960:	10c12083          	lw	ra,268(sp)
    1964:	10812403          	lw	s0,264(sp)
    1968:	10412483          	lw	s1,260(sp)
    196c:	10012903          	lw	s2,256(sp)
    1970:	11010113          	addi	sp,sp,272
    1974:	00008067          	ret
    1978:	00010493          	mv	s1,sp
    197c:	00010913          	mv	s2,sp
    1980:	fbdff06f          	j	193c <print_dec+0x60>

00001984 <print_hex_digits>:
    1984:	fe010113          	addi	sp,sp,-32
    1988:	00812c23          	sw	s0,24(sp)
    198c:	00912a23          	sw	s1,20(sp)
    1990:	fff58413          	addi	s0,a1,-1
    1994:	000054b7          	lui	s1,0x5
    1998:	01212823          	sw	s2,16(sp)
    199c:	01312623          	sw	s3,12(sp)
    19a0:	00112e23          	sw	ra,28(sp)
    19a4:	00050993          	mv	s3,a0
    19a8:	00241413          	slli	s0,s0,0x2
    19ac:	ba048493          	addi	s1,s1,-1120 # 4ba0 <LEDS+0xa0>
    19b0:	00005937          	lui	s2,0x5
    19b4:	02045063          	bgez	s0,19d4 <print_hex_digits+0x50>
    19b8:	01c12083          	lw	ra,28(sp)
    19bc:	01812403          	lw	s0,24(sp)
    19c0:	01412483          	lw	s1,20(sp)
    19c4:	01012903          	lw	s2,16(sp)
    19c8:	00c12983          	lw	s3,12(sp)
    19cc:	02010113          	addi	sp,sp,32
    19d0:	00008067          	ret
    19d4:	0089d7b3          	srl	a5,s3,s0
    19d8:	00f7f793          	andi	a5,a5,15
    19dc:	00f487b3          	add	a5,s1,a5
    19e0:	e3492703          	lw	a4,-460(s2) # 4e34 <f_putchar>
    19e4:	0007c503          	lbu	a0,0(a5)
    19e8:	ffc40413          	addi	s0,s0,-4
    19ec:	000700e7          	jalr	a4
    19f0:	fc5ff06f          	j	19b4 <print_hex_digits+0x30>

000019f4 <print_hex>:
    19f4:	00800593          	li	a1,8
    19f8:	00000317          	auipc	t1,0x0
    19fc:	f8c30067          	jr	-116(t1) # 1984 <print_hex_digits>

00001a00 <printf>:
    1a00:	fb010113          	addi	sp,sp,-80
    1a04:	04f12223          	sw	a5,68(sp)
    1a08:	03410793          	addi	a5,sp,52
    1a0c:	02812423          	sw	s0,40(sp)
    1a10:	02912223          	sw	s1,36(sp)
    1a14:	03212023          	sw	s2,32(sp)
    1a18:	01312e23          	sw	s3,28(sp)
    1a1c:	01412c23          	sw	s4,24(sp)
    1a20:	01512a23          	sw	s5,20(sp)
    1a24:	02112623          	sw	ra,44(sp)
    1a28:	01612823          	sw	s6,16(sp)
    1a2c:	00050413          	mv	s0,a0
    1a30:	02b12a23          	sw	a1,52(sp)
    1a34:	02c12c23          	sw	a2,56(sp)
    1a38:	02d12e23          	sw	a3,60(sp)
    1a3c:	04e12023          	sw	a4,64(sp)
    1a40:	05012423          	sw	a6,72(sp)
    1a44:	05112623          	sw	a7,76(sp)
    1a48:	00f12623          	sw	a5,12(sp)
    1a4c:	02500913          	li	s2,37
    1a50:	000059b7          	lui	s3,0x5
    1a54:	06400493          	li	s1,100
    1a58:	07300a13          	li	s4,115
    1a5c:	06200a93          	li	s5,98
    1a60:	00044503          	lbu	a0,0(s0)
    1a64:	02051663          	bnez	a0,1a90 <printf+0x90>
    1a68:	02c12083          	lw	ra,44(sp)
    1a6c:	02812403          	lw	s0,40(sp)
    1a70:	02412483          	lw	s1,36(sp)
    1a74:	02012903          	lw	s2,32(sp)
    1a78:	01c12983          	lw	s3,28(sp)
    1a7c:	01812a03          	lw	s4,24(sp)
    1a80:	01412a83          	lw	s5,20(sp)
    1a84:	01012b03          	lw	s6,16(sp)
    1a88:	05010113          	addi	sp,sp,80
    1a8c:	00008067          	ret
    1a90:	0d251c63          	bne	a0,s2,1b68 <printf+0x168>
    1a94:	00144503          	lbu	a0,1(s0)
    1a98:	00140b13          	addi	s6,s0,1
    1a9c:	08950863          	beq	a0,s1,1b2c <printf+0x12c>
    1aa0:	02a4e063          	bltu	s1,a0,1ac0 <printf+0xc0>
    1aa4:	07550463          	beq	a0,s5,1b0c <printf+0x10c>
    1aa8:	06300793          	li	a5,99
    1aac:	08f50e63          	beq	a0,a5,1b48 <printf+0x148>
    1ab0:	000057b7          	lui	a5,0x5
    1ab4:	e347a783          	lw	a5,-460(a5) # 4e34 <f_putchar>
    1ab8:	000780e7          	jalr	a5
    1abc:	0440006f          	j	1b00 <printf+0x100>
    1ac0:	03450463          	beq	a0,s4,1ae8 <printf+0xe8>
    1ac4:	07800793          	li	a5,120
    1ac8:	fef514e3          	bne	a0,a5,1ab0 <printf+0xb0>
    1acc:	00c12783          	lw	a5,12(sp)
    1ad0:	0007a503          	lw	a0,0(a5)
    1ad4:	00478713          	addi	a4,a5,4
    1ad8:	00e12623          	sw	a4,12(sp)
    1adc:	00000097          	auipc	ra,0x0
    1ae0:	f18080e7          	jalr	-232(ra) # 19f4 <print_hex>
    1ae4:	01c0006f          	j	1b00 <printf+0x100>
    1ae8:	00c12783          	lw	a5,12(sp)
    1aec:	0007a503          	lw	a0,0(a5)
    1af0:	00478713          	addi	a4,a5,4
    1af4:	00e12623          	sw	a4,12(sp)
    1af8:	00000097          	auipc	ra,0x0
    1afc:	da0080e7          	jalr	-608(ra) # 1898 <print_string>
    1b00:	000b0413          	mv	s0,s6
    1b04:	00140413          	addi	s0,s0,1
    1b08:	f59ff06f          	j	1a60 <printf+0x60>
    1b0c:	00c12783          	lw	a5,12(sp)
    1b10:	00200593          	li	a1,2
    1b14:	0007a503          	lw	a0,0(a5)
    1b18:	00478713          	addi	a4,a5,4
    1b1c:	00e12623          	sw	a4,12(sp)
    1b20:	00000097          	auipc	ra,0x0
    1b24:	e64080e7          	jalr	-412(ra) # 1984 <print_hex_digits>
    1b28:	fd9ff06f          	j	1b00 <printf+0x100>
    1b2c:	00c12783          	lw	a5,12(sp)
    1b30:	0007a503          	lw	a0,0(a5)
    1b34:	00478713          	addi	a4,a5,4
    1b38:	00e12623          	sw	a4,12(sp)
    1b3c:	00000097          	auipc	ra,0x0
    1b40:	da0080e7          	jalr	-608(ra) # 18dc <print_dec>
    1b44:	fbdff06f          	j	1b00 <printf+0x100>
    1b48:	000057b7          	lui	a5,0x5
    1b4c:	e347a703          	lw	a4,-460(a5) # 4e34 <f_putchar>
    1b50:	00c12783          	lw	a5,12(sp)
    1b54:	0007a503          	lw	a0,0(a5)
    1b58:	00478693          	addi	a3,a5,4
    1b5c:	00d12623          	sw	a3,12(sp)
    1b60:	000700e7          	jalr	a4
    1b64:	f9dff06f          	j	1b00 <printf+0x100>
    1b68:	e349a783          	lw	a5,-460(s3) # 4e34 <f_putchar>
    1b6c:	000780e7          	jalr	a5
    1b70:	f95ff06f          	j	1b04 <printf+0x104>

00001b74 <__mulsi3>:
    1b74:	00050793          	mv	a5,a0
    1b78:	00000513          	li	a0,0
    1b7c:	00079463          	bnez	a5,1b84 <__mulsi3+0x10>
    1b80:	00008067          	ret
    1b84:	01f79693          	slli	a3,a5,0x1f
    1b88:	41f6d713          	srai	a4,a3,0x1f
    1b8c:	00b77733          	and	a4,a4,a1
    1b90:	00e50533          	add	a0,a0,a4
    1b94:	0017d793          	srli	a5,a5,0x1
    1b98:	00159593          	slli	a1,a1,0x1
    1b9c:	fe1ff06f          	j	1b7c <__mulsi3+0x8>

00001ba0 <fat_list_insert_last>:
    1ba0:	00452783          	lw	a5,4(a0)
    1ba4:	04079263          	bnez	a5,1be8 <fat_list_insert_last+0x48>
    1ba8:	00052783          	lw	a5,0(a0)
    1bac:	00079c63          	bnez	a5,1bc4 <fat_list_insert_last+0x24>
    1bb0:	00b52023          	sw	a1,0(a0)
    1bb4:	00b52223          	sw	a1,4(a0)
    1bb8:	0005a023          	sw	zero,0(a1)
    1bbc:	0005a223          	sw	zero,4(a1)
    1bc0:	00008067          	ret
    1bc4:	0007a703          	lw	a4,0(a5)
    1bc8:	00f5a223          	sw	a5,4(a1)
    1bcc:	00e5a023          	sw	a4,0(a1)
    1bd0:	00071863          	bnez	a4,1be0 <fat_list_insert_last+0x40>
    1bd4:	00b52023          	sw	a1,0(a0)
    1bd8:	00b7a023          	sw	a1,0(a5)
    1bdc:	00008067          	ret
    1be0:	00b72223          	sw	a1,4(a4)
    1be4:	ff5ff06f          	j	1bd8 <fat_list_insert_last+0x38>
    1be8:	0047a703          	lw	a4,4(a5)
    1bec:	00f5a023          	sw	a5,0(a1)
    1bf0:	00e5a223          	sw	a4,4(a1)
    1bf4:	00071863          	bnez	a4,1c04 <fat_list_insert_last+0x64>
    1bf8:	00b52223          	sw	a1,4(a0)
    1bfc:	00b7a223          	sw	a1,4(a5)
    1c00:	00008067          	ret
    1c04:	00b72023          	sw	a1,0(a4)
    1c08:	ff5ff06f          	j	1bfc <fat_list_insert_last+0x5c>

00001c0c <FileString_StrCmpNoCase>:
    1c0c:	00050e93          	mv	t4,a0
    1c10:	00000793          	li	a5,0
    1c14:	01900e13          	li	t3,25
    1c18:	00c79663          	bne	a5,a2,1c24 <FileString_StrCmpNoCase+0x18>
    1c1c:	00000513          	li	a0,0
    1c20:	00008067          	ret
    1c24:	00fe8733          	add	a4,t4,a5
    1c28:	00074803          	lbu	a6,0(a4)
    1c2c:	00f58733          	add	a4,a1,a5
    1c30:	00074883          	lbu	a7,0(a4)
    1c34:	fbf80713          	addi	a4,a6,-65
    1c38:	0ff77713          	zext.b	a4,a4
    1c3c:	00080693          	mv	a3,a6
    1c40:	00ee6663          	bltu	t3,a4,1c4c <FileString_StrCmpNoCase+0x40>
    1c44:	02080693          	addi	a3,a6,32
    1c48:	0ff6f693          	zext.b	a3,a3
    1c4c:	fbf88313          	addi	t1,a7,-65
    1c50:	0ff37313          	zext.b	t1,t1
    1c54:	00088713          	mv	a4,a7
    1c58:	006e6663          	bltu	t3,t1,1c64 <FileString_StrCmpNoCase+0x58>
    1c5c:	02088713          	addi	a4,a7,32
    1c60:	0ff77713          	zext.b	a4,a4
    1c64:	40e68533          	sub	a0,a3,a4
    1c68:	00e69863          	bne	a3,a4,1c78 <FileString_StrCmpNoCase+0x6c>
    1c6c:	00178793          	addi	a5,a5,1
    1c70:	00088463          	beqz	a7,1c78 <FileString_StrCmpNoCase+0x6c>
    1c74:	fa0812e3          	bnez	a6,1c18 <FileString_StrCmpNoCase+0xc>
    1c78:	00008067          	ret

00001c7c <FileString_GetExtension>:
    1c7c:	00050793          	mv	a5,a0
    1c80:	fff00713          	li	a4,-1
    1c84:	02e00613          	li	a2,46
    1c88:	0007c683          	lbu	a3,0(a5)
    1c8c:	00069663          	bnez	a3,1c98 <FileString_GetExtension+0x1c>
    1c90:	00070513          	mv	a0,a4
    1c94:	00008067          	ret
    1c98:	00c69463          	bne	a3,a2,1ca0 <FileString_GetExtension+0x24>
    1c9c:	40a78733          	sub	a4,a5,a0
    1ca0:	00178793          	addi	a5,a5,1
    1ca4:	fe5ff06f          	j	1c88 <FileString_GetExtension+0xc>

00001ca8 <fatfs_fat_writeback>:
    1ca8:	00059e63          	bnez	a1,1cc4 <fatfs_fat_writeback+0x1c>
    1cac:	00000513          	li	a0,0
    1cb0:	00008067          	ret
    1cb4:	00000513          	li	a0,0
    1cb8:	01c12083          	lw	ra,28(sp)
    1cbc:	02010113          	addi	sp,sp,32
    1cc0:	00008067          	ret
    1cc4:	2045a783          	lw	a5,516(a1)
    1cc8:	04078e63          	beqz	a5,1d24 <fatfs_fat_writeback+0x7c>
    1ccc:	03852683          	lw	a3,56(a0)
    1cd0:	00050793          	mv	a5,a0
    1cd4:	04068663          	beqz	a3,1d20 <fatfs_fat_writeback+0x78>
    1cd8:	0147a703          	lw	a4,20(a5)
    1cdc:	2005a503          	lw	a0,512(a1)
    1ce0:	0207a803          	lw	a6,32(a5)
    1ce4:	00100613          	li	a2,1
    1ce8:	fe010113          	addi	sp,sp,-32
    1cec:	40e607b3          	sub	a5,a2,a4
    1cf0:	00112e23          	sw	ra,28(sp)
    1cf4:	00a787b3          	add	a5,a5,a0
    1cf8:	00f87663          	bgeu	a6,a5,1d04 <fatfs_fat_writeback+0x5c>
    1cfc:	01070733          	add	a4,a4,a6
    1d00:	40a70633          	sub	a2,a4,a0
    1d04:	00b12623          	sw	a1,12(sp)
    1d08:	000680e7          	jalr	a3 # 4000 <fl_fclose+0x4>
    1d0c:	fa0504e3          	beqz	a0,1cb4 <fatfs_fat_writeback+0xc>
    1d10:	00c12583          	lw	a1,12(sp)
    1d14:	00100513          	li	a0,1
    1d18:	2005a223          	sw	zero,516(a1)
    1d1c:	f9dff06f          	j	1cb8 <fatfs_fat_writeback+0x10>
    1d20:	2005a223          	sw	zero,516(a1)
    1d24:	00100513          	li	a0,1
    1d28:	00008067          	ret

00001d2c <fatfs_fat_read_sector>:
    1d2c:	fe010113          	addi	sp,sp,-32
    1d30:	01212823          	sw	s2,16(sp)
    1d34:	25452903          	lw	s2,596(a0)
    1d38:	00812c23          	sw	s0,24(sp)
    1d3c:	00112e23          	sw	ra,28(sp)
    1d40:	00912a23          	sw	s1,20(sp)
    1d44:	01312623          	sw	s3,12(sp)
    1d48:	00000413          	li	s0,0
    1d4c:	04091463          	bnez	s2,1d94 <fatfs_fat_read_sector+0x68>
    1d50:	25452783          	lw	a5,596(a0)
    1d54:	00058493          	mv	s1,a1
    1d58:	00050993          	mv	s3,a0
    1d5c:	20f42623          	sw	a5,524(s0)
    1d60:	20442783          	lw	a5,516(s0)
    1d64:	24852a23          	sw	s0,596(a0)
    1d68:	08079863          	bnez	a5,1df8 <fatfs_fat_read_sector+0xcc>
    1d6c:	0349a783          	lw	a5,52(s3)
    1d70:	20942023          	sw	s1,512(s0)
    1d74:	00100613          	li	a2,1
    1d78:	00040593          	mv	a1,s0
    1d7c:	00048513          	mv	a0,s1
    1d80:	000780e7          	jalr	a5
    1d84:	08051463          	bnez	a0,1e0c <fatfs_fat_read_sector+0xe0>
    1d88:	fff00793          	li	a5,-1
    1d8c:	20f42023          	sw	a5,512(s0)
    1d90:	0480006f          	j	1dd8 <fatfs_fat_read_sector+0xac>
    1d94:	20092783          	lw	a5,512(s2)
    1d98:	00f5e663          	bltu	a1,a5,1da4 <fatfs_fat_read_sector+0x78>
    1d9c:	00178713          	addi	a4,a5,1
    1da0:	02e5e463          	bltu	a1,a4,1dc8 <fatfs_fat_read_sector+0x9c>
    1da4:	20c92783          	lw	a5,524(s2)
    1da8:	00079663          	bnez	a5,1db4 <fatfs_fat_read_sector+0x88>
    1dac:	00040a63          	beqz	s0,1dc0 <fatfs_fat_read_sector+0x94>
    1db0:	20042623          	sw	zero,524(s0)
    1db4:	00090413          	mv	s0,s2
    1db8:	20c92903          	lw	s2,524(s2)
    1dbc:	f91ff06f          	j	1d4c <fatfs_fat_read_sector+0x20>
    1dc0:	24052a23          	sw	zero,596(a0)
    1dc4:	ff1ff06f          	j	1db4 <fatfs_fat_read_sector+0x88>
    1dc8:	40f585b3          	sub	a1,a1,a5
    1dcc:	00959593          	slli	a1,a1,0x9
    1dd0:	00b905b3          	add	a1,s2,a1
    1dd4:	20b92423          	sw	a1,520(s2)
    1dd8:	01c12083          	lw	ra,28(sp)
    1ddc:	01812403          	lw	s0,24(sp)
    1de0:	01412483          	lw	s1,20(sp)
    1de4:	00c12983          	lw	s3,12(sp)
    1de8:	00090513          	mv	a0,s2
    1dec:	01012903          	lw	s2,16(sp)
    1df0:	02010113          	addi	sp,sp,32
    1df4:	00008067          	ret
    1df8:	00040593          	mv	a1,s0
    1dfc:	00000097          	auipc	ra,0x0
    1e00:	eac080e7          	jalr	-340(ra) # 1ca8 <fatfs_fat_writeback>
    1e04:	f60514e3          	bnez	a0,1d6c <fatfs_fat_read_sector+0x40>
    1e08:	fd1ff06f          	j	1dd8 <fatfs_fat_read_sector+0xac>
    1e0c:	20842423          	sw	s0,520(s0)
    1e10:	00040913          	mv	s2,s0
    1e14:	fc5ff06f          	j	1dd8 <fatfs_fat_read_sector+0xac>

00001e18 <_allocate_file>:
    1e18:	000057b7          	lui	a5,0x5
    1e1c:	e3878793          	addi	a5,a5,-456 # 4e38 <_free_file_list>
    1e20:	0007a583          	lw	a1,0(a5)
    1e24:	06058263          	beqz	a1,1e88 <_allocate_file+0x70>
    1e28:	0005a703          	lw	a4,0(a1)
    1e2c:	fe010113          	addi	sp,sp,-32
    1e30:	00112e23          	sw	ra,28(sp)
    1e34:	0045a683          	lw	a3,4(a1)
    1e38:	04071063          	bnez	a4,1e78 <_allocate_file+0x60>
    1e3c:	00d7a023          	sw	a3,0(a5)
    1e40:	0045a683          	lw	a3,4(a1)
    1e44:	02069e63          	bnez	a3,1e80 <_allocate_file+0x68>
    1e48:	00e7a223          	sw	a4,4(a5)
    1e4c:	00005537          	lui	a0,0x5
    1e50:	e4050513          	addi	a0,a0,-448 # 4e40 <_open_file_list>
    1e54:	00b12623          	sw	a1,12(sp)
    1e58:	00000097          	auipc	ra,0x0
    1e5c:	d48080e7          	jalr	-696(ra) # 1ba0 <fat_list_insert_last>
    1e60:	00c12583          	lw	a1,12(sp)
    1e64:	01c12083          	lw	ra,28(sp)
    1e68:	bc458593          	addi	a1,a1,-1084
    1e6c:	00058513          	mv	a0,a1
    1e70:	02010113          	addi	sp,sp,32
    1e74:	00008067          	ret
    1e78:	00d72223          	sw	a3,4(a4)
    1e7c:	fc5ff06f          	j	1e40 <_allocate_file+0x28>
    1e80:	00e6a023          	sw	a4,0(a3)
    1e84:	fc9ff06f          	j	1e4c <_allocate_file+0x34>
    1e88:	00058513          	mv	a0,a1
    1e8c:	00008067          	ret

00001e90 <_free_file>:
    1e90:	43c52783          	lw	a5,1084(a0)
    1e94:	44052703          	lw	a4,1088(a0)
    1e98:	43c50593          	addi	a1,a0,1084
    1e9c:	02079663          	bnez	a5,1ec8 <_free_file+0x38>
    1ea0:	000056b7          	lui	a3,0x5
    1ea4:	e4e6a023          	sw	a4,-448(a3) # 4e40 <_open_file_list>
    1ea8:	44052703          	lw	a4,1088(a0)
    1eac:	02071263          	bnez	a4,1ed0 <_free_file+0x40>
    1eb0:	00005737          	lui	a4,0x5
    1eb4:	e4f72223          	sw	a5,-444(a4) # 4e44 <_open_file_list+0x4>
    1eb8:	00005537          	lui	a0,0x5
    1ebc:	e3850513          	addi	a0,a0,-456 # 4e38 <_free_file_list>
    1ec0:	00000317          	auipc	t1,0x0
    1ec4:	ce030067          	jr	-800(t1) # 1ba0 <fat_list_insert_last>
    1ec8:	00e7a223          	sw	a4,4(a5)
    1ecc:	fddff06f          	j	1ea8 <_free_file+0x18>
    1ed0:	00f72023          	sw	a5,0(a4)
    1ed4:	fe5ff06f          	j	1eb8 <_free_file+0x28>

00001ed8 <fatfs_lba_of_cluster>:
    1ed8:	ff010113          	addi	sp,sp,-16
    1edc:	00812423          	sw	s0,8(sp)
    1ee0:	00112623          	sw	ra,12(sp)
    1ee4:	00050413          	mv	s0,a0
    1ee8:	ffe58513          	addi	a0,a1,-2
    1eec:	00044583          	lbu	a1,0(s0)
    1ef0:	00000097          	auipc	ra,0x0
    1ef4:	c84080e7          	jalr	-892(ra) # 1b74 <__mulsi3>
    1ef8:	00442783          	lw	a5,4(s0)
    1efc:	00f50533          	add	a0,a0,a5
    1f00:	03042783          	lw	a5,48(s0)
    1f04:	00079863          	bnez	a5,1f14 <fatfs_lba_of_cluster+0x3c>
    1f08:	02845783          	lhu	a5,40(s0)
    1f0c:	4047d793          	srai	a5,a5,0x4
    1f10:	00f50533          	add	a0,a0,a5
    1f14:	00c12083          	lw	ra,12(sp)
    1f18:	00812403          	lw	s0,8(sp)
    1f1c:	01010113          	addi	sp,sp,16
    1f20:	00008067          	ret

00001f24 <fatfs_sector_read>:
    1f24:	03452783          	lw	a5,52(a0)
    1f28:	00058713          	mv	a4,a1
    1f2c:	00070513          	mv	a0,a4
    1f30:	00060593          	mv	a1,a2
    1f34:	00068613          	mv	a2,a3
    1f38:	00078067          	jr	a5

00001f3c <fatfs_sector_write>:
    1f3c:	03852783          	lw	a5,56(a0)
    1f40:	00058713          	mv	a4,a1
    1f44:	00070513          	mv	a0,a4
    1f48:	00060593          	mv	a1,a2
    1f4c:	00068613          	mv	a2,a3
    1f50:	00078067          	jr	a5

00001f54 <fatfs_write_sector>:
    1f54:	03852703          	lw	a4,56(a0)
    1f58:	0a070463          	beqz	a4,2000 <fatfs_write_sector+0xac>
    1f5c:	03052883          	lw	a7,48(a0)
    1f60:	00050793          	mv	a5,a0
    1f64:	0115e833          	or	a6,a1,a7
    1f68:	02081e63          	bnez	a6,1fa4 <fatfs_write_sector+0x50>
    1f6c:	01052583          	lw	a1,16(a0)
    1f70:	08b67863          	bgeu	a2,a1,2000 <fatfs_write_sector+0xac>
    1f74:	01c52503          	lw	a0,28(a0)
    1f78:	00c7a583          	lw	a1,12(a5)
    1f7c:	00b50533          	add	a0,a0,a1
    1f80:	00c50533          	add	a0,a0,a2
    1f84:	00068863          	beqz	a3,1f94 <fatfs_write_sector+0x40>
    1f88:	00100613          	li	a2,1
    1f8c:	00068593          	mv	a1,a3
    1f90:	00070067          	jr	a4
    1f94:	24a7a223          	sw	a0,580(a5)
    1f98:	00100613          	li	a2,1
    1f9c:	04478593          	addi	a1,a5,68
    1fa0:	ff1ff06f          	j	1f90 <fatfs_write_sector+0x3c>
    1fa4:	fe010113          	addi	sp,sp,-32
    1fa8:	00e12623          	sw	a4,12(sp)
    1fac:	00d12423          	sw	a3,8(sp)
    1fb0:	00c12223          	sw	a2,4(sp)
    1fb4:	00112e23          	sw	ra,28(sp)
    1fb8:	00a12023          	sw	a0,0(sp)
    1fbc:	00000097          	auipc	ra,0x0
    1fc0:	f1c080e7          	jalr	-228(ra) # 1ed8 <fatfs_lba_of_cluster>
    1fc4:	00412603          	lw	a2,4(sp)
    1fc8:	00812683          	lw	a3,8(sp)
    1fcc:	00012783          	lw	a5,0(sp)
    1fd0:	00c12703          	lw	a4,12(sp)
    1fd4:	00a60533          	add	a0,a2,a0
    1fd8:	00068c63          	beqz	a3,1ff0 <fatfs_write_sector+0x9c>
    1fdc:	00100613          	li	a2,1
    1fe0:	00068593          	mv	a1,a3
    1fe4:	01c12083          	lw	ra,28(sp)
    1fe8:	02010113          	addi	sp,sp,32
    1fec:	fa5ff06f          	j	1f90 <fatfs_write_sector+0x3c>
    1ff0:	24a7a223          	sw	a0,580(a5)
    1ff4:	00100613          	li	a2,1
    1ff8:	04478593          	addi	a1,a5,68
    1ffc:	fe9ff06f          	j	1fe4 <fatfs_write_sector+0x90>
    2000:	00000513          	li	a0,0
    2004:	00008067          	ret

00002008 <fl_init>:
    2008:	ff010113          	addi	sp,sp,-16
    200c:	00005537          	lui	a0,0x5
    2010:	000057b7          	lui	a5,0x5
    2014:	000095b7          	lui	a1,0x9
    2018:	00112623          	sw	ra,12(sp)
    201c:	e3850513          	addi	a0,a0,-456 # 4e38 <_free_file_list>
    2020:	e4078793          	addi	a5,a5,-448 # 4e40 <_open_file_list>
    2024:	6f458593          	addi	a1,a1,1780 # 96f4 <_files+0x43c>
    2028:	00052223          	sw	zero,4(a0)
    202c:	00052023          	sw	zero,0(a0)
    2030:	0007a223          	sw	zero,4(a5)
    2034:	0007a023          	sw	zero,0(a5)
    2038:	00000097          	auipc	ra,0x0
    203c:	b68080e7          	jalr	-1176(ra) # 1ba0 <fat_list_insert_last>
    2040:	000057b7          	lui	a5,0x5
    2044:	0000a5b7          	lui	a1,0xa
    2048:	e3878513          	addi	a0,a5,-456 # 4e38 <_free_file_list>
    204c:	b3858593          	addi	a1,a1,-1224 # 9b38 <_files+0x880>
    2050:	00000097          	auipc	ra,0x0
    2054:	b50080e7          	jalr	-1200(ra) # 1ba0 <fat_list_insert_last>
    2058:	00c12083          	lw	ra,12(sp)
    205c:	000057b7          	lui	a5,0x5
    2060:	00100713          	li	a4,1
    2064:	e4e7a623          	sw	a4,-436(a5) # 4e4c <_filelib_init>
    2068:	01010113          	addi	sp,sp,16
    206c:	00008067          	ret

00002070 <fatfs_lfn_cache_entry>:
    2070:	0005c783          	lbu	a5,0(a1)
    2074:	01300693          	li	a3,19
    2078:	01f7f793          	andi	a5,a5,31
    207c:	fff78713          	addi	a4,a5,-1
    2080:	0ff77613          	zext.b	a2,a4
    2084:	0ac6ea63          	bltu	a3,a2,2138 <fatfs_lfn_cache_entry+0xc8>
    2088:	10554683          	lbu	a3,261(a0)
    208c:	00069463          	bnez	a3,2094 <fatfs_lfn_cache_entry+0x24>
    2090:	10f502a3          	sb	a5,261(a0)
    2094:	00171793          	slli	a5,a4,0x1
    2098:	00e787b3          	add	a5,a5,a4
    209c:	0015c683          	lbu	a3,1(a1)
    20a0:	00279793          	slli	a5,a5,0x2
    20a4:	00e787b3          	add	a5,a5,a4
    20a8:	00f50533          	add	a0,a0,a5
    20ac:	00d50023          	sb	a3,0(a0)
    20b0:	0035c783          	lbu	a5,3(a1)
    20b4:	0ff00713          	li	a4,255
    20b8:	02000693          	li	a3,32
    20bc:	00f500a3          	sb	a5,1(a0)
    20c0:	0055c783          	lbu	a5,5(a1)
    20c4:	00f50123          	sb	a5,2(a0)
    20c8:	0075c783          	lbu	a5,7(a1)
    20cc:	00f501a3          	sb	a5,3(a0)
    20d0:	0095c783          	lbu	a5,9(a1)
    20d4:	00f50223          	sb	a5,4(a0)
    20d8:	00e5c783          	lbu	a5,14(a1)
    20dc:	00f502a3          	sb	a5,5(a0)
    20e0:	0105c783          	lbu	a5,16(a1)
    20e4:	00f50323          	sb	a5,6(a0)
    20e8:	0125c783          	lbu	a5,18(a1)
    20ec:	00f503a3          	sb	a5,7(a0)
    20f0:	0145c783          	lbu	a5,20(a1)
    20f4:	00f50423          	sb	a5,8(a0)
    20f8:	0165c783          	lbu	a5,22(a1)
    20fc:	00f504a3          	sb	a5,9(a0)
    2100:	0185c783          	lbu	a5,24(a1)
    2104:	00f50523          	sb	a5,10(a0)
    2108:	01c5c783          	lbu	a5,28(a1)
    210c:	00f505a3          	sb	a5,11(a0)
    2110:	01e5c783          	lbu	a5,30(a1)
    2114:	00f50623          	sb	a5,12(a0)
    2118:	00d00793          	li	a5,13
    211c:	00054603          	lbu	a2,0(a0)
    2120:	00e61463          	bne	a2,a4,2128 <fatfs_lfn_cache_entry+0xb8>
    2124:	00d50023          	sb	a3,0(a0)
    2128:	fff78793          	addi	a5,a5,-1
    212c:	0ff7f793          	zext.b	a5,a5
    2130:	00150513          	addi	a0,a0,1
    2134:	fe0794e3          	bnez	a5,211c <fatfs_lfn_cache_entry+0xac>
    2138:	00008067          	ret

0000213c <fatfs_lfn_cache_get>:
    213c:	10554703          	lbu	a4,261(a0)
    2140:	01400793          	li	a5,20
    2144:	00f71663          	bne	a4,a5,2150 <fatfs_lfn_cache_get+0x14>
    2148:	10050223          	sb	zero,260(a0)
    214c:	00008067          	ret
    2150:	02070063          	beqz	a4,2170 <fatfs_lfn_cache_get+0x34>
    2154:	00171793          	slli	a5,a4,0x1
    2158:	00e787b3          	add	a5,a5,a4
    215c:	00279793          	slli	a5,a5,0x2
    2160:	00e787b3          	add	a5,a5,a4
    2164:	00f507b3          	add	a5,a0,a5
    2168:	00078023          	sb	zero,0(a5)
    216c:	00008067          	ret
    2170:	00050023          	sb	zero,0(a0)
    2174:	00008067          	ret

00002178 <fatfs_entry_lfn_text>:
    2178:	00b54503          	lbu	a0,11(a0)
    217c:	00f57513          	andi	a0,a0,15
    2180:	ff150513          	addi	a0,a0,-15
    2184:	00153513          	seqz	a0,a0
    2188:	00008067          	ret

0000218c <fatfs_entry_lfn_invalid>:
    218c:	00054783          	lbu	a5,0(a0)
    2190:	f1b78713          	addi	a4,a5,-229
    2194:	02070263          	beqz	a4,21b8 <fatfs_entry_lfn_invalid+0x2c>
    2198:	02078063          	beqz	a5,21b8 <fatfs_entry_lfn_invalid+0x2c>
    219c:	00b54783          	lbu	a5,11(a0)
    21a0:	00800713          	li	a4,8
    21a4:	00100513          	li	a0,1
    21a8:	00e78a63          	beq	a5,a4,21bc <fatfs_entry_lfn_invalid+0x30>
    21ac:	0067f793          	andi	a5,a5,6
    21b0:	00f03533          	snez	a0,a5
    21b4:	00008067          	ret
    21b8:	00100513          	li	a0,1
    21bc:	00008067          	ret

000021c0 <fatfs_entry_lfn_exists>:
    21c0:	00b5c783          	lbu	a5,11(a1)
    21c4:	00f00713          	li	a4,15
    21c8:	04e78063          	beq	a5,a4,2208 <fatfs_entry_lfn_exists+0x48>
    21cc:	0005c683          	lbu	a3,0(a1)
    21d0:	f1b68713          	addi	a4,a3,-229
    21d4:	00e03733          	snez	a4,a4
    21d8:	00d036b3          	snez	a3,a3
    21dc:	00d77733          	and	a4,a4,a3
    21e0:	02070463          	beqz	a4,2208 <fatfs_entry_lfn_exists+0x48>
    21e4:	ff878713          	addi	a4,a5,-8
    21e8:	02070063          	beqz	a4,2208 <fatfs_entry_lfn_exists+0x48>
    21ec:	0067f713          	andi	a4,a5,6
    21f0:	00000793          	li	a5,0
    21f4:	00071663          	bnez	a4,2200 <fatfs_entry_lfn_exists+0x40>
    21f8:	10554783          	lbu	a5,261(a0)
    21fc:	00f037b3          	snez	a5,a5
    2200:	00078513          	mv	a0,a5
    2204:	00008067          	ret
    2208:	00000793          	li	a5,0
    220c:	ff5ff06f          	j	2200 <fatfs_entry_lfn_exists+0x40>

00002210 <fatfs_entry_sfn_only>:
    2210:	00b54783          	lbu	a5,11(a0)
    2214:	00f00713          	li	a4,15
    2218:	02e78863          	beq	a5,a4,2248 <fatfs_entry_sfn_only+0x38>
    221c:	00054683          	lbu	a3,0(a0)
    2220:	f1b68713          	addi	a4,a3,-229
    2224:	00e03733          	snez	a4,a4
    2228:	00d036b3          	snez	a3,a3
    222c:	00d77733          	and	a4,a4,a3
    2230:	00070c63          	beqz	a4,2248 <fatfs_entry_sfn_only+0x38>
    2234:	ff878713          	addi	a4,a5,-8
    2238:	00070863          	beqz	a4,2248 <fatfs_entry_sfn_only+0x38>
    223c:	0067f513          	andi	a0,a5,6
    2240:	00153513          	seqz	a0,a0
    2244:	00008067          	ret
    2248:	00000513          	li	a0,0
    224c:	00008067          	ret

00002250 <fatfs_lfn_entries_required>:
    2250:	ff010113          	addi	sp,sp,-16
    2254:	00112623          	sw	ra,12(sp)
    2258:	fffff097          	auipc	ra,0xfffff
    225c:	194080e7          	jalr	404(ra) # 13ec <strlen>
    2260:	00050a63          	beqz	a0,2274 <fatfs_lfn_entries_required+0x24>
    2264:	00d00593          	li	a1,13
    2268:	00c50513          	addi	a0,a0,12
    226c:	fffff097          	auipc	ra,0xfffff
    2270:	08c080e7          	jalr	140(ra) # 12f8 <__divsi3>
    2274:	00c12083          	lw	ra,12(sp)
    2278:	01010113          	addi	sp,sp,16
    227c:	00008067          	ret

00002280 <fatfs_filename_to_lfn>:
    2280:	f9010113          	addi	sp,sp,-112
    2284:	06812423          	sw	s0,104(sp)
    2288:	00058413          	mv	s0,a1
    228c:	000055b7          	lui	a1,0x5
    2290:	df058593          	addi	a1,a1,-528 # 4df0 <font+0x1e0>
    2294:	06912223          	sw	s1,100(sp)
    2298:	05312e23          	sw	s3,92(sp)
    229c:	00060493          	mv	s1,a2
    22a0:	00050993          	mv	s3,a0
    22a4:	03400613          	li	a2,52
    22a8:	01c10513          	addi	a0,sp,28
    22ac:	00d12623          	sw	a3,12(sp)
    22b0:	06112623          	sw	ra,108(sp)
    22b4:	07212023          	sw	s2,96(sp)
    22b8:	05412c23          	sw	s4,88(sp)
    22bc:	fffff097          	auipc	ra,0xfffff
    22c0:	10c080e7          	jalr	268(ra) # 13c8 <memcpy>
    22c4:	00098513          	mv	a0,s3
    22c8:	fffff097          	auipc	ra,0xfffff
    22cc:	124080e7          	jalr	292(ra) # 13ec <strlen>
    22d0:	00050913          	mv	s2,a0
    22d4:	00098513          	mv	a0,s3
    22d8:	00000097          	auipc	ra,0x0
    22dc:	f78080e7          	jalr	-136(ra) # 2250 <fatfs_lfn_entries_required>
    22e0:	00050a13          	mv	s4,a0
    22e4:	02000613          	li	a2,32
    22e8:	00000593          	li	a1,0
    22ec:	00040513          	mv	a0,s0
    22f0:	fffff097          	auipc	ra,0xfffff
    22f4:	0bc080e7          	jalr	188(ra) # 13ac <memset>
    22f8:	fffa0713          	addi	a4,s4,-1 # 3fff <fl_fclose+0x3>
    22fc:	00c12683          	lw	a3,12(sp)
    2300:	00148793          	addi	a5,s1,1
    2304:	00971463          	bne	a4,s1,230c <fatfs_filename_to_lfn+0x8c>
    2308:	0407e793          	ori	a5,a5,64
    230c:	00149613          	slli	a2,s1,0x1
    2310:	00960633          	add	a2,a2,s1
    2314:	00f40023          	sb	a5,0(s0)
    2318:	00261613          	slli	a2,a2,0x2
    231c:	00f00793          	li	a5,15
    2320:	00f405a3          	sb	a5,11(s0)
    2324:	00d406a3          	sb	a3,13(s0)
    2328:	01c10793          	addi	a5,sp,28
    232c:	00960633          	add	a2,a2,s1
    2330:	fff00693          	li	a3,-1
    2334:	0007a703          	lw	a4,0(a5)
    2338:	00e40733          	add	a4,s0,a4
    233c:	05265063          	bge	a2,s2,237c <fatfs_filename_to_lfn+0xfc>
    2340:	00c985b3          	add	a1,s3,a2
    2344:	0005c583          	lbu	a1,0(a1)
    2348:	00b70023          	sb	a1,0(a4)
    234c:	00478793          	addi	a5,a5,4
    2350:	05010713          	addi	a4,sp,80
    2354:	00160613          	addi	a2,a2,1
    2358:	fce79ee3          	bne	a5,a4,2334 <fatfs_filename_to_lfn+0xb4>
    235c:	06c12083          	lw	ra,108(sp)
    2360:	06812403          	lw	s0,104(sp)
    2364:	06412483          	lw	s1,100(sp)
    2368:	06012903          	lw	s2,96(sp)
    236c:	05c12983          	lw	s3,92(sp)
    2370:	05812a03          	lw	s4,88(sp)
    2374:	07010113          	addi	sp,sp,112
    2378:	00008067          	ret
    237c:	01261663          	bne	a2,s2,2388 <fatfs_filename_to_lfn+0x108>
    2380:	00070023          	sb	zero,0(a4)
    2384:	fc9ff06f          	j	234c <fatfs_filename_to_lfn+0xcc>
    2388:	00d70023          	sb	a3,0(a4)
    238c:	00d700a3          	sb	a3,1(a4)
    2390:	fbdff06f          	j	234c <fatfs_filename_to_lfn+0xcc>

00002394 <fatfs_sfn_create_entry>:
    2394:	00000793          	li	a5,0
    2398:	00b00813          	li	a6,11
    239c:	00f508b3          	add	a7,a0,a5
    23a0:	0008c303          	lbu	t1,0(a7)
    23a4:	00f688b3          	add	a7,a3,a5
    23a8:	00178793          	addi	a5,a5,1
    23ac:	00688023          	sb	t1,0(a7)
    23b0:	ff0796e3          	bne	a5,a6,239c <fatfs_sfn_create_entry+0x8>
    23b4:	00e03733          	snez	a4,a4
    23b8:	40e00733          	neg	a4,a4
    23bc:	02000793          	li	a5,32
    23c0:	ff077713          	andi	a4,a4,-16
    23c4:	00f70733          	add	a4,a4,a5
    23c8:	00f68823          	sb	a5,16(a3)
    23cc:	00f68923          	sb	a5,18(a3)
    23d0:	00f68c23          	sb	a5,24(a3)
    23d4:	01065793          	srli	a5,a2,0x10
    23d8:	00f68a23          	sb	a5,20(a3)
    23dc:	01865793          	srli	a5,a2,0x18
    23e0:	00f68aa3          	sb	a5,21(a3)
    23e4:	0085d793          	srli	a5,a1,0x8
    23e8:	00c68d23          	sb	a2,26(a3)
    23ec:	00b68e23          	sb	a1,28(a3)
    23f0:	00865613          	srli	a2,a2,0x8
    23f4:	00f68ea3          	sb	a5,29(a3)
    23f8:	0105d793          	srli	a5,a1,0x10
    23fc:	0185d593          	srli	a1,a1,0x18
    2400:	000686a3          	sb	zero,13(a3)
    2404:	00068723          	sb	zero,14(a3)
    2408:	000687a3          	sb	zero,15(a3)
    240c:	000688a3          	sb	zero,17(a3)
    2410:	000689a3          	sb	zero,19(a3)
    2414:	00068b23          	sb	zero,22(a3)
    2418:	00068ba3          	sb	zero,23(a3)
    241c:	00068ca3          	sb	zero,25(a3)
    2420:	00e685a3          	sb	a4,11(a3)
    2424:	00068623          	sb	zero,12(a3)
    2428:	00c68da3          	sb	a2,27(a3)
    242c:	00f68f23          	sb	a5,30(a3)
    2430:	00b68fa3          	sb	a1,31(a3)
    2434:	00008067          	ret

00002438 <fatfs_lfn_create_sfn>:
    2438:	fd010113          	addi	sp,sp,-48
    243c:	02912223          	sw	s1,36(sp)
    2440:	00050493          	mv	s1,a0
    2444:	00058513          	mv	a0,a1
    2448:	02812423          	sw	s0,40(sp)
    244c:	01312e23          	sw	s3,28(sp)
    2450:	00058413          	mv	s0,a1
    2454:	02112623          	sw	ra,44(sp)
    2458:	03212023          	sw	s2,32(sp)
    245c:	fffff097          	auipc	ra,0xfffff
    2460:	f90080e7          	jalr	-112(ra) # 13ec <strlen>
    2464:	00044783          	lbu	a5,0(s0)
    2468:	02e00993          	li	s3,46
    246c:	15378063          	beq	a5,s3,25ac <fatfs_lfn_create_sfn+0x174>
    2470:	00b00613          	li	a2,11
    2474:	02000593          	li	a1,32
    2478:	00050913          	mv	s2,a0
    247c:	00048513          	mv	a0,s1
    2480:	fffff097          	auipc	ra,0xfffff
    2484:	f2c080e7          	jalr	-212(ra) # 13ac <memset>
    2488:	00300613          	li	a2,3
    248c:	02000593          	li	a1,32
    2490:	00c10513          	addi	a0,sp,12
    2494:	fffff097          	auipc	ra,0xfffff
    2498:	f18080e7          	jalr	-232(ra) # 13ac <memset>
    249c:	fff00793          	li	a5,-1
    24a0:	00000713          	li	a4,0
    24a4:	0d274263          	blt	a4,s2,2568 <fatfs_lfn_create_sfn+0x130>
    24a8:	fff00713          	li	a4,-1
    24ac:	0ee78863          	beq	a5,a4,259c <fatfs_lfn_create_sfn+0x164>
    24b0:	00178713          	addi	a4,a5,1
    24b4:	00c10693          	addi	a3,sp,12
    24b8:	00478613          	addi	a2,a5,4
    24bc:	0ce61263          	bne	a2,a4,2580 <fatfs_lfn_create_sfn+0x148>
    24c0:	00000613          	li	a2,0
    24c4:	00000693          	li	a3,0
    24c8:	01900813          	li	a6,25
    24cc:	00800893          	li	a7,8
    24d0:	02f6de63          	bge	a3,a5,250c <fatfs_lfn_create_sfn+0xd4>
    24d4:	00d40733          	add	a4,s0,a3
    24d8:	00074703          	lbu	a4,0(a4)
    24dc:	fe070513          	addi	a0,a4,-32
    24e0:	0c050263          	beqz	a0,25a4 <fatfs_lfn_create_sfn+0x16c>
    24e4:	fd270593          	addi	a1,a4,-46
    24e8:	0a058e63          	beqz	a1,25a4 <fatfs_lfn_create_sfn+0x16c>
    24ec:	f9f70593          	addi	a1,a4,-97
    24f0:	0ff5f593          	zext.b	a1,a1
    24f4:	00c48333          	add	t1,s1,a2
    24f8:	00160613          	addi	a2,a2,1
    24fc:	00b86463          	bltu	a6,a1,2504 <fatfs_lfn_create_sfn+0xcc>
    2500:	0ff57713          	zext.b	a4,a0
    2504:	00e30023          	sb	a4,0(t1)
    2508:	09161e63          	bne	a2,a7,25a4 <fatfs_lfn_create_sfn+0x16c>
    250c:	00c10793          	addi	a5,sp,12
    2510:	00800693          	li	a3,8
    2514:	01900513          	li	a0,25
    2518:	00b00593          	li	a1,11
    251c:	0007c703          	lbu	a4,0(a5)
    2520:	f9f70613          	addi	a2,a4,-97
    2524:	0ff67613          	zext.b	a2,a2
    2528:	00c56663          	bltu	a0,a2,2534 <fatfs_lfn_create_sfn+0xfc>
    252c:	fe070713          	addi	a4,a4,-32
    2530:	0ff77713          	zext.b	a4,a4
    2534:	00d48633          	add	a2,s1,a3
    2538:	00e60023          	sb	a4,0(a2)
    253c:	00168693          	addi	a3,a3,1
    2540:	00178793          	addi	a5,a5,1
    2544:	fcb69ce3          	bne	a3,a1,251c <fatfs_lfn_create_sfn+0xe4>
    2548:	00100513          	li	a0,1
    254c:	02c12083          	lw	ra,44(sp)
    2550:	02812403          	lw	s0,40(sp)
    2554:	02412483          	lw	s1,36(sp)
    2558:	02012903          	lw	s2,32(sp)
    255c:	01c12983          	lw	s3,28(sp)
    2560:	03010113          	addi	sp,sp,48
    2564:	00008067          	ret
    2568:	00e406b3          	add	a3,s0,a4
    256c:	0006c683          	lbu	a3,0(a3)
    2570:	01369463          	bne	a3,s3,2578 <fatfs_lfn_create_sfn+0x140>
    2574:	00070793          	mv	a5,a4
    2578:	00170713          	addi	a4,a4,1
    257c:	f29ff06f          	j	24a4 <fatfs_lfn_create_sfn+0x6c>
    2580:	01275863          	bge	a4,s2,2590 <fatfs_lfn_create_sfn+0x158>
    2584:	00e405b3          	add	a1,s0,a4
    2588:	0005c583          	lbu	a1,0(a1)
    258c:	00b68023          	sb	a1,0(a3)
    2590:	00170713          	addi	a4,a4,1
    2594:	00168693          	addi	a3,a3,1
    2598:	f25ff06f          	j	24bc <fatfs_lfn_create_sfn+0x84>
    259c:	00090793          	mv	a5,s2
    25a0:	f21ff06f          	j	24c0 <fatfs_lfn_create_sfn+0x88>
    25a4:	00168693          	addi	a3,a3,1
    25a8:	f29ff06f          	j	24d0 <fatfs_lfn_create_sfn+0x98>
    25ac:	00000513          	li	a0,0
    25b0:	f9dff06f          	j	254c <fatfs_lfn_create_sfn+0x114>

000025b4 <fatfs_lfn_generate_tail>:
    25b4:	000187b7          	lui	a5,0x18
    25b8:	69f78793          	addi	a5,a5,1695 # 1869f <__stacktop+0x869f>
    25bc:	16c7e463          	bltu	a5,a2,2724 <fatfs_lfn_generate_tail+0x170>
    25c0:	fa010113          	addi	sp,sp,-96
    25c4:	04812c23          	sw	s0,88(sp)
    25c8:	04912a23          	sw	s1,84(sp)
    25cc:	03712e23          	sw	s7,60(sp)
    25d0:	00060413          	mv	s0,a2
    25d4:	00058b93          	mv	s7,a1
    25d8:	00c00613          	li	a2,12
    25dc:	00000593          	li	a1,0
    25e0:	00050493          	mv	s1,a0
    25e4:	00410513          	addi	a0,sp,4
    25e8:	04112e23          	sw	ra,92(sp)
    25ec:	05312623          	sw	s3,76(sp)
    25f0:	05412423          	sw	s4,72(sp)
    25f4:	05612023          	sw	s6,64(sp)
    25f8:	05212823          	sw	s2,80(sp)
    25fc:	05512223          	sw	s5,68(sp)
    2600:	fffff097          	auipc	ra,0xfffff
    2604:	dac080e7          	jalr	-596(ra) # 13ac <memset>
    2608:	000055b7          	lui	a1,0x5
    260c:	07e00793          	li	a5,126
    2610:	01100613          	li	a2,17
    2614:	ba058593          	addi	a1,a1,-1120 # 4ba0 <LEDS+0xa0>
    2618:	01c10513          	addi	a0,sp,28
    261c:	01010993          	addi	s3,sp,16
    2620:	00f10223          	sb	a5,4(sp)
    2624:	00098a13          	mv	s4,s3
    2628:	fffff097          	auipc	ra,0xfffff
    262c:	da0080e7          	jalr	-608(ra) # 13c8 <memcpy>
    2630:	00900b13          	li	s6,9
    2634:	00a00593          	li	a1,10
    2638:	00040513          	mv	a0,s0
    263c:	fffff097          	auipc	ra,0xfffff
    2640:	d0c080e7          	jalr	-756(ra) # 1348 <__umodsi3>
    2644:	03050793          	addi	a5,a0,48
    2648:	00278533          	add	a0,a5,sp
    264c:	fec54783          	lbu	a5,-20(a0)
    2650:	00098913          	mv	s2,s3
    2654:	00040513          	mv	a0,s0
    2658:	00a00593          	li	a1,10
    265c:	00f98023          	sb	a5,0(s3)
    2660:	00040a93          	mv	s5,s0
    2664:	fffff097          	auipc	ra,0xfffff
    2668:	c9c080e7          	jalr	-868(ra) # 1300 <__udivsi3>
    266c:	00198993          	addi	s3,s3,1
    2670:	00050413          	mv	s0,a0
    2674:	fd5b60e3          	bltu	s6,s5,2634 <fatfs_lfn_generate_tail+0x80>
    2678:	00098023          	sb	zero,0(s3)
    267c:	00410713          	addi	a4,sp,4
    2680:	00090793          	mv	a5,s2
    2684:	0947f663          	bgeu	a5,s4,2710 <fatfs_lfn_generate_tail+0x15c>
    2688:	00f10713          	addi	a4,sp,15
    268c:	00000793          	li	a5,0
    2690:	00e96663          	bltu	s2,a4,269c <fatfs_lfn_generate_tail+0xe8>
    2694:	41490933          	sub	s2,s2,s4
    2698:	00190793          	addi	a5,s2,1
    269c:	03078793          	addi	a5,a5,48
    26a0:	002787b3          	add	a5,a5,sp
    26a4:	000b8593          	mv	a1,s7
    26a8:	fc078aa3          	sb	zero,-43(a5)
    26ac:	00b00613          	li	a2,11
    26b0:	00048513          	mv	a0,s1
    26b4:	fffff097          	auipc	ra,0xfffff
    26b8:	d14080e7          	jalr	-748(ra) # 13c8 <memcpy>
    26bc:	00410513          	addi	a0,sp,4
    26c0:	fffff097          	auipc	ra,0xfffff
    26c4:	d2c080e7          	jalr	-724(ra) # 13ec <strlen>
    26c8:	40a484b3          	sub	s1,s1,a0
    26cc:	00050613          	mv	a2,a0
    26d0:	00410593          	addi	a1,sp,4
    26d4:	00848513          	addi	a0,s1,8
    26d8:	fffff097          	auipc	ra,0xfffff
    26dc:	cf0080e7          	jalr	-784(ra) # 13c8 <memcpy>
    26e0:	05c12083          	lw	ra,92(sp)
    26e4:	05812403          	lw	s0,88(sp)
    26e8:	05412483          	lw	s1,84(sp)
    26ec:	05012903          	lw	s2,80(sp)
    26f0:	04c12983          	lw	s3,76(sp)
    26f4:	04812a03          	lw	s4,72(sp)
    26f8:	04412a83          	lw	s5,68(sp)
    26fc:	04012b03          	lw	s6,64(sp)
    2700:	03c12b83          	lw	s7,60(sp)
    2704:	00100513          	li	a0,1
    2708:	06010113          	addi	sp,sp,96
    270c:	00008067          	ret
    2710:	0007c683          	lbu	a3,0(a5)
    2714:	00170713          	addi	a4,a4,1
    2718:	fff78793          	addi	a5,a5,-1
    271c:	00d70023          	sb	a3,0(a4)
    2720:	f65ff06f          	j	2684 <fatfs_lfn_generate_tail+0xd0>
    2724:	00000513          	li	a0,0
    2728:	00008067          	ret

0000272c <fatfs_total_path_levels>:
    272c:	fff00793          	li	a5,-1
    2730:	06050263          	beqz	a0,2794 <fatfs_total_path_levels+0x68>
    2734:	00054703          	lbu	a4,0(a0)
    2738:	02f00793          	li	a5,47
    273c:	00f71863          	bne	a4,a5,274c <fatfs_total_path_levels+0x20>
    2740:	00150513          	addi	a0,a0,1
    2744:	00000793          	li	a5,0
    2748:	0400006f          	j	2788 <fatfs_total_path_levels+0x5c>
    274c:	00154703          	lbu	a4,1(a0)
    2750:	03a00793          	li	a5,58
    2754:	00f70a63          	beq	a4,a5,2768 <fatfs_total_path_levels+0x3c>
    2758:	00254683          	lbu	a3,2(a0)
    275c:	05c00713          	li	a4,92
    2760:	fff00793          	li	a5,-1
    2764:	02e69863          	bne	a3,a4,2794 <fatfs_total_path_levels+0x68>
    2768:	00350513          	addi	a0,a0,3
    276c:	05c00713          	li	a4,92
    2770:	fd5ff06f          	j	2744 <fatfs_total_path_levels+0x18>
    2774:	00150513          	addi	a0,a0,1
    2778:	00e68663          	beq	a3,a4,2784 <fatfs_total_path_levels+0x58>
    277c:	00054683          	lbu	a3,0(a0)
    2780:	fe069ae3          	bnez	a3,2774 <fatfs_total_path_levels+0x48>
    2784:	00178793          	addi	a5,a5,1
    2788:	00054683          	lbu	a3,0(a0)
    278c:	fe0698e3          	bnez	a3,277c <fatfs_total_path_levels+0x50>
    2790:	fff78793          	addi	a5,a5,-1
    2794:	00078513          	mv	a0,a5
    2798:	00008067          	ret

0000279c <fatfs_get_substring>:
    279c:	0cd05e63          	blez	a3,2878 <fatfs_get_substring+0xdc>
    27a0:	0c050c63          	beqz	a0,2878 <fatfs_get_substring+0xdc>
    27a4:	fe010113          	addi	sp,sp,-32
    27a8:	00812c23          	sw	s0,24(sp)
    27ac:	00112e23          	sw	ra,28(sp)
    27b0:	00912a23          	sw	s1,20(sp)
    27b4:	00054483          	lbu	s1,0(a0)
    27b8:	02f00793          	li	a5,47
    27bc:	00150413          	addi	s0,a0,1
    27c0:	02f48463          	beq	s1,a5,27e8 <fatfs_get_substring+0x4c>
    27c4:	00154703          	lbu	a4,1(a0)
    27c8:	03a00793          	li	a5,58
    27cc:	00f70a63          	beq	a4,a5,27e0 <fatfs_get_substring+0x44>
    27d0:	00254803          	lbu	a6,2(a0)
    27d4:	05c00713          	li	a4,92
    27d8:	fff00793          	li	a5,-1
    27dc:	04e81c63          	bne	a6,a4,2834 <fatfs_get_substring+0x98>
    27e0:	00350413          	addi	s0,a0,3
    27e4:	05c00493          	li	s1,92
    27e8:	00040513          	mv	a0,s0
    27ec:	00d12623          	sw	a3,12(sp)
    27f0:	00c12423          	sw	a2,8(sp)
    27f4:	00b12223          	sw	a1,4(sp)
    27f8:	fffff097          	auipc	ra,0xfffff
    27fc:	bf4080e7          	jalr	-1036(ra) # 13ec <strlen>
    2800:	00c12683          	lw	a3,12(sp)
    2804:	00412583          	lw	a1,4(sp)
    2808:	00812603          	lw	a2,8(sp)
    280c:	00000713          	li	a4,0
    2810:	00000813          	li	a6,0
    2814:	00000793          	li	a5,0
    2818:	fff68693          	addi	a3,a3,-1
    281c:	00e608b3          	add	a7,a2,a4
    2820:	02a7c663          	blt	a5,a0,284c <fatfs_get_substring+0xb0>
    2824:	00088023          	sb	zero,0(a7)
    2828:	00064783          	lbu	a5,0(a2)
    282c:	0017b793          	seqz	a5,a5
    2830:	40f007b3          	neg	a5,a5
    2834:	01c12083          	lw	ra,28(sp)
    2838:	01812403          	lw	s0,24(sp)
    283c:	01412483          	lw	s1,20(sp)
    2840:	00078513          	mv	a0,a5
    2844:	02010113          	addi	sp,sp,32
    2848:	00008067          	ret
    284c:	00f40333          	add	t1,s0,a5
    2850:	00034303          	lbu	t1,0(t1)
    2854:	00931863          	bne	t1,s1,2864 <fatfs_get_substring+0xc8>
    2858:	00180813          	addi	a6,a6,1
    285c:	00178793          	addi	a5,a5,1
    2860:	fbdff06f          	j	281c <fatfs_get_substring+0x80>
    2864:	feb81ce3          	bne	a6,a1,285c <fatfs_get_substring+0xc0>
    2868:	fed75ae3          	bge	a4,a3,285c <fatfs_get_substring+0xc0>
    286c:	00170713          	addi	a4,a4,1
    2870:	00688023          	sb	t1,0(a7)
    2874:	fe9ff06f          	j	285c <fatfs_get_substring+0xc0>
    2878:	fff00793          	li	a5,-1
    287c:	00078513          	mv	a0,a5
    2880:	00008067          	ret

00002884 <fatfs_split_path>:
    2884:	fd010113          	addi	sp,sp,-48
    2888:	02912223          	sw	s1,36(sp)
    288c:	03212023          	sw	s2,32(sp)
    2890:	01312e23          	sw	s3,28(sp)
    2894:	01412c23          	sw	s4,24(sp)
    2898:	02112623          	sw	ra,44(sp)
    289c:	02812423          	sw	s0,40(sp)
    28a0:	01512a23          	sw	s5,20(sp)
    28a4:	00050993          	mv	s3,a0
    28a8:	00058493          	mv	s1,a1
    28ac:	00060913          	mv	s2,a2
    28b0:	00068a13          	mv	s4,a3
    28b4:	00e12623          	sw	a4,12(sp)
    28b8:	00000097          	auipc	ra,0x0
    28bc:	e74080e7          	jalr	-396(ra) # 272c <fatfs_total_path_levels>
    28c0:	fff00793          	li	a5,-1
    28c4:	02f51863          	bne	a0,a5,28f4 <fatfs_split_path+0x70>
    28c8:	fff00413          	li	s0,-1
    28cc:	02c12083          	lw	ra,44(sp)
    28d0:	00040513          	mv	a0,s0
    28d4:	02812403          	lw	s0,40(sp)
    28d8:	02412483          	lw	s1,36(sp)
    28dc:	02012903          	lw	s2,32(sp)
    28e0:	01c12983          	lw	s3,28(sp)
    28e4:	01812a03          	lw	s4,24(sp)
    28e8:	01412a83          	lw	s5,20(sp)
    28ec:	03010113          	addi	sp,sp,48
    28f0:	00008067          	ret
    28f4:	00c12683          	lw	a3,12(sp)
    28f8:	00050593          	mv	a1,a0
    28fc:	00a12623          	sw	a0,12(sp)
    2900:	000a0613          	mv	a2,s4
    2904:	00098513          	mv	a0,s3
    2908:	00000097          	auipc	ra,0x0
    290c:	e94080e7          	jalr	-364(ra) # 279c <fatfs_get_substring>
    2910:	00050413          	mv	s0,a0
    2914:	fa051ae3          	bnez	a0,28c8 <fatfs_split_path+0x44>
    2918:	00c12583          	lw	a1,12(sp)
    291c:	00059663          	bnez	a1,2928 <fatfs_split_path+0xa4>
    2920:	00048023          	sb	zero,0(s1)
    2924:	fa9ff06f          	j	28cc <fatfs_split_path+0x48>
    2928:	00098513          	mv	a0,s3
    292c:	fffff097          	auipc	ra,0xfffff
    2930:	ac0080e7          	jalr	-1344(ra) # 13ec <strlen>
    2934:	00050a93          	mv	s5,a0
    2938:	000a0513          	mv	a0,s4
    293c:	fffff097          	auipc	ra,0xfffff
    2940:	ab0080e7          	jalr	-1360(ra) # 13ec <strlen>
    2944:	40aa8633          	sub	a2,s5,a0
    2948:	00c95463          	bge	s2,a2,2950 <fatfs_split_path+0xcc>
    294c:	00090613          	mv	a2,s2
    2950:	00048513          	mv	a0,s1
    2954:	00098593          	mv	a1,s3
    2958:	00c12623          	sw	a2,12(sp)
    295c:	fffff097          	auipc	ra,0xfffff
    2960:	a6c080e7          	jalr	-1428(ra) # 13c8 <memcpy>
    2964:	00c12603          	lw	a2,12(sp)
    2968:	00c484b3          	add	s1,s1,a2
    296c:	fe048fa3          	sb	zero,-1(s1)
    2970:	f5dff06f          	j	28cc <fatfs_split_path+0x48>

00002974 <fatfs_compare_names>:
    2974:	fd010113          	addi	sp,sp,-48
    2978:	02112623          	sw	ra,44(sp)
    297c:	03212023          	sw	s2,32(sp)
    2980:	01312e23          	sw	s3,28(sp)
    2984:	01412c23          	sw	s4,24(sp)
    2988:	01512a23          	sw	s5,20(sp)
    298c:	00058a13          	mv	s4,a1
    2990:	02812423          	sw	s0,40(sp)
    2994:	02912223          	sw	s1,36(sp)
    2998:	01612823          	sw	s6,16(sp)
    299c:	01712623          	sw	s7,12(sp)
    29a0:	01812423          	sw	s8,8(sp)
    29a4:	00050a93          	mv	s5,a0
    29a8:	fffff097          	auipc	ra,0xfffff
    29ac:	2d4080e7          	jalr	724(ra) # 1c7c <FileString_GetExtension>
    29b0:	00050993          	mv	s3,a0
    29b4:	000a0513          	mv	a0,s4
    29b8:	fffff097          	auipc	ra,0xfffff
    29bc:	2c4080e7          	jalr	708(ra) # 1c7c <FileString_GetExtension>
    29c0:	fff00793          	li	a5,-1
    29c4:	00050913          	mv	s2,a0
    29c8:	02f99e63          	bne	s3,a5,2a04 <fatfs_compare_names+0x90>
    29cc:	0f350063          	beq	a0,s3,2aac <fatfs_compare_names+0x138>
    29d0:	00000513          	li	a0,0
    29d4:	02c12083          	lw	ra,44(sp)
    29d8:	02812403          	lw	s0,40(sp)
    29dc:	02412483          	lw	s1,36(sp)
    29e0:	02012903          	lw	s2,32(sp)
    29e4:	01c12983          	lw	s3,28(sp)
    29e8:	01812a03          	lw	s4,24(sp)
    29ec:	01412a83          	lw	s5,20(sp)
    29f0:	01012b03          	lw	s6,16(sp)
    29f4:	00c12b83          	lw	s7,12(sp)
    29f8:	00812c03          	lw	s8,8(sp)
    29fc:	03010113          	addi	sp,sp,48
    2a00:	00008067          	ret
    2a04:	fcf506e3          	beq	a0,a5,29d0 <fatfs_compare_names+0x5c>
    2a08:	00198793          	addi	a5,s3,1
    2a0c:	00fa8b33          	add	s6,s5,a5
    2a10:	00050413          	mv	s0,a0
    2a14:	00150793          	addi	a5,a0,1
    2a18:	000b0513          	mv	a0,s6
    2a1c:	00fa0bb3          	add	s7,s4,a5
    2a20:	fffff097          	auipc	ra,0xfffff
    2a24:	9cc080e7          	jalr	-1588(ra) # 13ec <strlen>
    2a28:	00050c13          	mv	s8,a0
    2a2c:	000b8513          	mv	a0,s7
    2a30:	00098493          	mv	s1,s3
    2a34:	fffff097          	auipc	ra,0xfffff
    2a38:	9b8080e7          	jalr	-1608(ra) # 13ec <strlen>
    2a3c:	f8ac1ae3          	bne	s8,a0,29d0 <fatfs_compare_names+0x5c>
    2a40:	000b0513          	mv	a0,s6
    2a44:	fffff097          	auipc	ra,0xfffff
    2a48:	9a8080e7          	jalr	-1624(ra) # 13ec <strlen>
    2a4c:	00050613          	mv	a2,a0
    2a50:	000b8593          	mv	a1,s7
    2a54:	000b0513          	mv	a0,s6
    2a58:	fffff097          	auipc	ra,0xfffff
    2a5c:	1b4080e7          	jalr	436(ra) # 1c0c <FileString_StrCmpNoCase>
    2a60:	f60518e3          	bnez	a0,29d0 <fatfs_compare_names+0x5c>
    2a64:	fff48793          	addi	a5,s1,-1
    2a68:	00fa87b3          	add	a5,s5,a5
    2a6c:	41378733          	sub	a4,a5,s3
    2a70:	02000693          	li	a3,32
    2a74:	06e79263          	bne	a5,a4,2ad8 <fatfs_compare_names+0x164>
    2a78:	fff40793          	addi	a5,s0,-1
    2a7c:	00fa07b3          	add	a5,s4,a5
    2a80:	41278733          	sub	a4,a5,s2
    2a84:	02000693          	li	a3,32
    2a88:	06e79263          	bne	a5,a4,2aec <fatfs_compare_names+0x178>
    2a8c:	f53912e3          	bne	s2,s3,29d0 <fatfs_compare_names+0x5c>
    2a90:	00090613          	mv	a2,s2
    2a94:	000a0593          	mv	a1,s4
    2a98:	000a8513          	mv	a0,s5
    2a9c:	fffff097          	auipc	ra,0xfffff
    2aa0:	170080e7          	jalr	368(ra) # 1c0c <FileString_StrCmpNoCase>
    2aa4:	00153513          	seqz	a0,a0
    2aa8:	f2dff06f          	j	29d4 <fatfs_compare_names+0x60>
    2aac:	000a8513          	mv	a0,s5
    2ab0:	fffff097          	auipc	ra,0xfffff
    2ab4:	93c080e7          	jalr	-1732(ra) # 13ec <strlen>
    2ab8:	00050493          	mv	s1,a0
    2abc:	00050993          	mv	s3,a0
    2ac0:	000a0513          	mv	a0,s4
    2ac4:	fffff097          	auipc	ra,0xfffff
    2ac8:	928080e7          	jalr	-1752(ra) # 13ec <strlen>
    2acc:	00050413          	mv	s0,a0
    2ad0:	00050913          	mv	s2,a0
    2ad4:	f91ff06f          	j	2a64 <fatfs_compare_names+0xf0>
    2ad8:	0007c603          	lbu	a2,0(a5)
    2adc:	f8d61ee3          	bne	a2,a3,2a78 <fatfs_compare_names+0x104>
    2ae0:	415789b3          	sub	s3,a5,s5
    2ae4:	fff78793          	addi	a5,a5,-1
    2ae8:	f8dff06f          	j	2a74 <fatfs_compare_names+0x100>
    2aec:	0007c603          	lbu	a2,0(a5)
    2af0:	f8d61ee3          	bne	a2,a3,2a8c <fatfs_compare_names+0x118>
    2af4:	41478933          	sub	s2,a5,s4
    2af8:	fff78793          	addi	a5,a5,-1
    2afc:	f8dff06f          	j	2a88 <fatfs_compare_names+0x114>

00002b00 <_check_file_open>:
    2b00:	fe010113          	addi	sp,sp,-32
    2b04:	000057b7          	lui	a5,0x5
    2b08:	00812c23          	sw	s0,24(sp)
    2b0c:	e407a403          	lw	s0,-448(a5) # 4e40 <_open_file_list>
    2b10:	00912a23          	sw	s1,20(sp)
    2b14:	00112e23          	sw	ra,28(sp)
    2b18:	01212823          	sw	s2,16(sp)
    2b1c:	01312623          	sw	s3,12(sp)
    2b20:	00050493          	mv	s1,a0
    2b24:	00041663          	bnez	s0,2b30 <_check_file_open+0x30>
    2b28:	00000513          	li	a0,0
    2b2c:	03c0006f          	j	2b68 <_check_file_open+0x68>
    2b30:	bc440793          	addi	a5,s0,-1084
    2b34:	00f49663          	bne	s1,a5,2b40 <_check_file_open+0x40>
    2b38:	00442403          	lw	s0,4(s0)
    2b3c:	fe9ff06f          	j	2b24 <_check_file_open+0x24>
    2b40:	01448593          	addi	a1,s1,20
    2b44:	bd840513          	addi	a0,s0,-1064
    2b48:	00000097          	auipc	ra,0x0
    2b4c:	e2c080e7          	jalr	-468(ra) # 2974 <fatfs_compare_names>
    2b50:	fe0504e3          	beqz	a0,2b38 <_check_file_open+0x38>
    2b54:	11848593          	addi	a1,s1,280
    2b58:	cdc40513          	addi	a0,s0,-804
    2b5c:	00000097          	auipc	ra,0x0
    2b60:	e18080e7          	jalr	-488(ra) # 2974 <fatfs_compare_names>
    2b64:	fc050ae3          	beqz	a0,2b38 <_check_file_open+0x38>
    2b68:	01c12083          	lw	ra,28(sp)
    2b6c:	01812403          	lw	s0,24(sp)
    2b70:	01412483          	lw	s1,20(sp)
    2b74:	01012903          	lw	s2,16(sp)
    2b78:	00c12983          	lw	s3,12(sp)
    2b7c:	02010113          	addi	sp,sp,32
    2b80:	00008067          	ret

00002b84 <fatfs_fat_init>:
    2b84:	ff010113          	addi	sp,sp,-16
    2b88:	00812423          	sw	s0,8(sp)
    2b8c:	00912223          	sw	s1,4(sp)
    2b90:	00112623          	sw	ra,12(sp)
    2b94:	fff00793          	li	a5,-1
    2b98:	25850493          	addi	s1,a0,600
    2b9c:	00050413          	mv	s0,a0
    2ba0:	44f52c23          	sw	a5,1112(a0)
    2ba4:	24052a23          	sw	zero,596(a0)
    2ba8:	44052e23          	sw	zero,1116(a0)
    2bac:	20000613          	li	a2,512
    2bb0:	00048513          	mv	a0,s1
    2bb4:	00000593          	li	a1,0
    2bb8:	ffffe097          	auipc	ra,0xffffe
    2bbc:	7f4080e7          	jalr	2036(ra) # 13ac <memset>
    2bc0:	25442783          	lw	a5,596(s0)
    2bc4:	00c12083          	lw	ra,12(sp)
    2bc8:	24942a23          	sw	s1,596(s0)
    2bcc:	46042023          	sw	zero,1120(s0)
    2bd0:	46f42223          	sw	a5,1124(s0)
    2bd4:	00812403          	lw	s0,8(sp)
    2bd8:	00412483          	lw	s1,4(sp)
    2bdc:	01010113          	addi	sp,sp,16
    2be0:	00008067          	ret

00002be4 <fatfs_init>:
    2be4:	fd010113          	addi	sp,sp,-48
    2be8:	02812423          	sw	s0,40(sp)
    2bec:	02112623          	sw	ra,44(sp)
    2bf0:	02912223          	sw	s1,36(sp)
    2bf4:	03212023          	sw	s2,32(sp)
    2bf8:	01312e23          	sw	s3,28(sp)
    2bfc:	fff00793          	li	a5,-1
    2c00:	24f52223          	sw	a5,580(a0)
    2c04:	24052423          	sw	zero,584(a0)
    2c08:	02052223          	sw	zero,36(a0)
    2c0c:	00050413          	mv	s0,a0
    2c10:	00000097          	auipc	ra,0x0
    2c14:	f74080e7          	jalr	-140(ra) # 2b84 <fatfs_fat_init>
    2c18:	03442783          	lw	a5,52(s0)
    2c1c:	02079463          	bnez	a5,2c44 <fatfs_init+0x60>
    2c20:	fff00713          	li	a4,-1
    2c24:	02c12083          	lw	ra,44(sp)
    2c28:	02812403          	lw	s0,40(sp)
    2c2c:	02412483          	lw	s1,36(sp)
    2c30:	02012903          	lw	s2,32(sp)
    2c34:	01c12983          	lw	s3,28(sp)
    2c38:	00070513          	mv	a0,a4
    2c3c:	03010113          	addi	sp,sp,48
    2c40:	00008067          	ret
    2c44:	04440593          	addi	a1,s0,68
    2c48:	00100613          	li	a2,1
    2c4c:	00000513          	li	a0,0
    2c50:	00b12623          	sw	a1,12(sp)
    2c54:	000780e7          	jalr	a5
    2c58:	fc0504e3          	beqz	a0,2c20 <fatfs_init+0x3c>
    2c5c:	24244703          	lbu	a4,578(s0)
    2c60:	05500793          	li	a5,85
    2c64:	00c12583          	lw	a1,12(sp)
    2c68:	00f70663          	beq	a4,a5,2c74 <fatfs_init+0x90>
    2c6c:	ffd00713          	li	a4,-3
    2c70:	fb5ff06f          	j	2c24 <fatfs_init+0x40>
    2c74:	24344703          	lbu	a4,579(s0)
    2c78:	0aa00793          	li	a5,170
    2c7c:	fef718e3          	bne	a4,a5,2c6c <fatfs_init+0x88>
    2c80:	20644783          	lbu	a5,518(s0)
    2c84:	00600713          	li	a4,6
    2c88:	02f76463          	bltu	a4,a5,2cb0 <fatfs_init+0xcc>
    2c8c:	00400713          	li	a4,4
    2c90:	00f76663          	bltu	a4,a5,2c9c <fatfs_init+0xb8>
    2c94:	00000513          	li	a0,0
    2c98:	02078663          	beqz	a5,2cc4 <fatfs_init+0xe0>
    2c9c:	20c45503          	lhu	a0,524(s0)
    2ca0:	20a45783          	lhu	a5,522(s0)
    2ca4:	01051513          	slli	a0,a0,0x10
    2ca8:	00f56533          	or	a0,a0,a5
    2cac:	0180006f          	j	2cc4 <fatfs_init+0xe0>
    2cb0:	00c00713          	li	a4,12
    2cb4:	12f76663          	bltu	a4,a5,2de0 <fatfs_init+0x1fc>
    2cb8:	00a00713          	li	a4,10
    2cbc:	00000513          	li	a0,0
    2cc0:	fcf76ee3          	bltu	a4,a5,2c9c <fatfs_init+0xb8>
    2cc4:	03442783          	lw	a5,52(s0)
    2cc8:	00a42e23          	sw	a0,28(s0)
    2ccc:	00100613          	li	a2,1
    2cd0:	000780e7          	jalr	a5
    2cd4:	f40506e3          	beqz	a0,2c20 <fatfs_init+0x3c>
    2cd8:	05044783          	lbu	a5,80(s0)
    2cdc:	04f44703          	lbu	a4,79(s0)
    2ce0:	20000693          	li	a3,512
    2ce4:	00879793          	slli	a5,a5,0x8
    2ce8:	00e7e7b3          	or	a5,a5,a4
    2cec:	ffe00713          	li	a4,-2
    2cf0:	f2d79ae3          	bne	a5,a3,2c24 <fatfs_init+0x40>
    2cf4:	05644483          	lbu	s1,86(s0)
    2cf8:	05544783          	lbu	a5,85(s0)
    2cfc:	05144983          	lbu	s3,81(s0)
    2d00:	00849493          	slli	s1,s1,0x8
    2d04:	05a45583          	lhu	a1,90(s0)
    2d08:	00f4e4b3          	or	s1,s1,a5
    2d0c:	01340023          	sb	s3,0(s0)
    2d10:	02941423          	sh	s1,40(s0)
    2d14:	05245903          	lhu	s2,82(s0)
    2d18:	05444503          	lbu	a0,84(s0)
    2d1c:	00059463          	bnez	a1,2d24 <fatfs_init+0x140>
    2d20:	06842583          	lw	a1,104(s0)
    2d24:	07042783          	lw	a5,112(s0)
    2d28:	02b42023          	sw	a1,32(s0)
    2d2c:	00549493          	slli	s1,s1,0x5
    2d30:	00f42423          	sw	a5,8(s0)
    2d34:	07445783          	lhu	a5,116(s0)
    2d38:	1ff48493          	addi	s1,s1,511
    2d3c:	4094d493          	srai	s1,s1,0x9
    2d40:	00f41c23          	sh	a5,24(s0)
    2d44:	fffff097          	auipc	ra,0xfffff
    2d48:	e30080e7          	jalr	-464(ra) # 1b74 <__mulsi3>
    2d4c:	00a907b3          	add	a5,s2,a0
    2d50:	00f42623          	sw	a5,12(s0)
    2d54:	01c42783          	lw	a5,28(s0)
    2d58:	24245703          	lhu	a4,578(s0)
    2d5c:	00942823          	sw	s1,16(s0)
    2d60:	00f907b3          	add	a5,s2,a5
    2d64:	00f42a23          	sw	a5,20(s0)
    2d68:	00f507b3          	add	a5,a0,a5
    2d6c:	00f42223          	sw	a5,4(s0)
    2d70:	0000b7b7          	lui	a5,0xb
    2d74:	a5578793          	addi	a5,a5,-1451 # aa55 <_files+0x179d>
    2d78:	eef71ae3          	bne	a4,a5,2c6c <fatfs_init+0x88>
    2d7c:	05844783          	lbu	a5,88(s0)
    2d80:	05744703          	lbu	a4,87(s0)
    2d84:	00879793          	slli	a5,a5,0x8
    2d88:	00e7e7b3          	or	a5,a5,a4
    2d8c:	00079463          	bnez	a5,2d94 <fatfs_init+0x1b0>
    2d90:	06442783          	lw	a5,100(s0)
    2d94:	ffb00713          	li	a4,-5
    2d98:	e80986e3          	beqz	s3,2c24 <fatfs_init+0x40>
    2d9c:	00990933          	add	s2,s2,s1
    2da0:	00a90533          	add	a0,s2,a0
    2da4:	40a78533          	sub	a0,a5,a0
    2da8:	00098593          	mv	a1,s3
    2dac:	ffffe097          	auipc	ra,0xffffe
    2db0:	554080e7          	jalr	1364(ra) # 1300 <__udivsi3>
    2db4:	000017b7          	lui	a5,0x1
    2db8:	ff478793          	addi	a5,a5,-12 # ff4 <sdcard_read_sector+0x94>
    2dbc:	ffb00713          	li	a4,-5
    2dc0:	e6a7f2e3          	bgeu	a5,a0,2c24 <fatfs_init+0x40>
    2dc4:	000107b7          	lui	a5,0x10
    2dc8:	ff478793          	addi	a5,a5,-12 # fff4 <_files+0x6d3c>
    2dcc:	02a7e663          	bltu	a5,a0,2df8 <fatfs_init+0x214>
    2dd0:	00042423          	sw	zero,8(s0)
    2dd4:	02042823          	sw	zero,48(s0)
    2dd8:	00000713          	li	a4,0
    2ddc:	e49ff06f          	j	2c24 <fatfs_init+0x40>
    2de0:	ff278793          	addi	a5,a5,-14
    2de4:	0ff7f793          	zext.b	a5,a5
    2de8:	00100713          	li	a4,1
    2dec:	00000513          	li	a0,0
    2df0:	eaf776e3          	bgeu	a4,a5,2c9c <fatfs_init+0xb8>
    2df4:	ed1ff06f          	j	2cc4 <fatfs_init+0xe0>
    2df8:	00100793          	li	a5,1
    2dfc:	02f42823          	sw	a5,48(s0)
    2e00:	fd9ff06f          	j	2dd8 <fatfs_init+0x1f4>

00002e04 <fl_attach_media>:
    2e04:	000057b7          	lui	a5,0x5
    2e08:	e4c7a783          	lw	a5,-436(a5) # 4e4c <_filelib_init>
    2e0c:	fe010113          	addi	sp,sp,-32
    2e10:	00812c23          	sw	s0,24(sp)
    2e14:	00112e23          	sw	ra,28(sp)
    2e18:	00050413          	mv	s0,a0
    2e1c:	00079a63          	bnez	a5,2e30 <fl_attach_media+0x2c>
    2e20:	00b12623          	sw	a1,12(sp)
    2e24:	fffff097          	auipc	ra,0xfffff
    2e28:	1e4080e7          	jalr	484(ra) # 2008 <fl_init>
    2e2c:	00c12583          	lw	a1,12(sp)
    2e30:	000097b7          	lui	a5,0x9
    2e34:	e5078513          	addi	a0,a5,-432 # 8e50 <_fs>
    2e38:	02b52c23          	sw	a1,56(a0)
    2e3c:	02852a23          	sw	s0,52(a0)
    2e40:	00000097          	auipc	ra,0x0
    2e44:	da4080e7          	jalr	-604(ra) # 2be4 <fatfs_init>
    2e48:	00050593          	mv	a1,a0
    2e4c:	02050863          	beqz	a0,2e7c <fl_attach_media+0x78>
    2e50:	00a12623          	sw	a0,12(sp)
    2e54:	00005537          	lui	a0,0x5
    2e58:	bb450513          	addi	a0,a0,-1100 # 4bb4 <LEDS+0xb4>
    2e5c:	fffff097          	auipc	ra,0xfffff
    2e60:	ba4080e7          	jalr	-1116(ra) # 1a00 <printf>
    2e64:	00c12583          	lw	a1,12(sp)
    2e68:	01c12083          	lw	ra,28(sp)
    2e6c:	01812403          	lw	s0,24(sp)
    2e70:	00058513          	mv	a0,a1
    2e74:	02010113          	addi	sp,sp,32
    2e78:	00008067          	ret
    2e7c:	000057b7          	lui	a5,0x5
    2e80:	00100713          	li	a4,1
    2e84:	e4e7a423          	sw	a4,-440(a5) # 4e48 <_filelib_valid>
    2e88:	fe1ff06f          	j	2e68 <fl_attach_media+0x64>

00002e8c <fatfs_fat_purge>:
    2e8c:	25452583          	lw	a1,596(a0)
    2e90:	fe010113          	addi	sp,sp,-32
    2e94:	00812c23          	sw	s0,24(sp)
    2e98:	00112e23          	sw	ra,28(sp)
    2e9c:	00050413          	mv	s0,a0
    2ea0:	00059663          	bnez	a1,2eac <fatfs_fat_purge+0x20>
    2ea4:	00100513          	li	a0,1
    2ea8:	02c0006f          	j	2ed4 <fatfs_fat_purge+0x48>
    2eac:	2045a783          	lw	a5,516(a1)
    2eb0:	00079663          	bnez	a5,2ebc <fatfs_fat_purge+0x30>
    2eb4:	20c5a583          	lw	a1,524(a1)
    2eb8:	fe9ff06f          	j	2ea0 <fatfs_fat_purge+0x14>
    2ebc:	00040513          	mv	a0,s0
    2ec0:	00b12623          	sw	a1,12(sp)
    2ec4:	fffff097          	auipc	ra,0xfffff
    2ec8:	de4080e7          	jalr	-540(ra) # 1ca8 <fatfs_fat_writeback>
    2ecc:	00c12583          	lw	a1,12(sp)
    2ed0:	fe0512e3          	bnez	a0,2eb4 <fatfs_fat_purge+0x28>
    2ed4:	01c12083          	lw	ra,28(sp)
    2ed8:	01812403          	lw	s0,24(sp)
    2edc:	02010113          	addi	sp,sp,32
    2ee0:	00008067          	ret

00002ee4 <fatfs_find_next_cluster>:
    2ee4:	ff010113          	addi	sp,sp,-16
    2ee8:	00812423          	sw	s0,8(sp)
    2eec:	01212023          	sw	s2,0(sp)
    2ef0:	00112623          	sw	ra,12(sp)
    2ef4:	00912223          	sw	s1,4(sp)
    2ef8:	00050913          	mv	s2,a0
    2efc:	00200413          	li	s0,2
    2f00:	00058463          	beqz	a1,2f08 <fatfs_find_next_cluster+0x24>
    2f04:	00058413          	mv	s0,a1
    2f08:	03092783          	lw	a5,48(s2)
    2f0c:	00745493          	srli	s1,s0,0x7
    2f10:	00079463          	bnez	a5,2f18 <fatfs_find_next_cluster+0x34>
    2f14:	00845493          	srli	s1,s0,0x8
    2f18:	01492583          	lw	a1,20(s2)
    2f1c:	00090513          	mv	a0,s2
    2f20:	00b485b3          	add	a1,s1,a1
    2f24:	fffff097          	auipc	ra,0xfffff
    2f28:	e08080e7          	jalr	-504(ra) # 1d2c <fatfs_fat_read_sector>
    2f2c:	00050793          	mv	a5,a0
    2f30:	fff00513          	li	a0,-1
    2f34:	04078863          	beqz	a5,2f84 <fatfs_find_next_cluster+0xa0>
    2f38:	03092703          	lw	a4,48(s2)
    2f3c:	2087a783          	lw	a5,520(a5)
    2f40:	04071e63          	bnez	a4,2f9c <fatfs_find_next_cluster+0xb8>
    2f44:	00849493          	slli	s1,s1,0x8
    2f48:	40940433          	sub	s0,s0,s1
    2f4c:	00141413          	slli	s0,s0,0x1
    2f50:	01041413          	slli	s0,s0,0x10
    2f54:	01045413          	srli	s0,s0,0x10
    2f58:	008787b3          	add	a5,a5,s0
    2f5c:	0017c503          	lbu	a0,1(a5)
    2f60:	0007c783          	lbu	a5,0(a5)
    2f64:	00851513          	slli	a0,a0,0x8
    2f68:	00f50533          	add	a0,a0,a5
    2f6c:	ffff07b7          	lui	a5,0xffff0
    2f70:	00878793          	addi	a5,a5,8 # ffff0008 <__stacktop+0xfffe0008>
    2f74:	00f507b3          	add	a5,a0,a5
    2f78:	00700713          	li	a4,7
    2f7c:	00f76463          	bltu	a4,a5,2f84 <fatfs_find_next_cluster+0xa0>
    2f80:	fff00513          	li	a0,-1
    2f84:	00c12083          	lw	ra,12(sp)
    2f88:	00812403          	lw	s0,8(sp)
    2f8c:	00412483          	lw	s1,4(sp)
    2f90:	00012903          	lw	s2,0(sp)
    2f94:	01010113          	addi	sp,sp,16
    2f98:	00008067          	ret
    2f9c:	00749493          	slli	s1,s1,0x7
    2fa0:	40940433          	sub	s0,s0,s1
    2fa4:	00241413          	slli	s0,s0,0x2
    2fa8:	01041413          	slli	s0,s0,0x10
    2fac:	01045413          	srli	s0,s0,0x10
    2fb0:	008787b3          	add	a5,a5,s0
    2fb4:	0037c503          	lbu	a0,3(a5)
    2fb8:	0027c703          	lbu	a4,2(a5)
    2fbc:	01851513          	slli	a0,a0,0x18
    2fc0:	01071713          	slli	a4,a4,0x10
    2fc4:	00e50533          	add	a0,a0,a4
    2fc8:	0007c703          	lbu	a4,0(a5)
    2fcc:	0017c783          	lbu	a5,1(a5)
    2fd0:	00e50533          	add	a0,a0,a4
    2fd4:	00879793          	slli	a5,a5,0x8
    2fd8:	00f50533          	add	a0,a0,a5
    2fdc:	00451513          	slli	a0,a0,0x4
    2fe0:	00455513          	srli	a0,a0,0x4
    2fe4:	f00007b7          	lui	a5,0xf0000
    2fe8:	f89ff06f          	j	2f70 <fatfs_find_next_cluster+0x8c>

00002fec <fatfs_sector_reader>:
    2fec:	03052783          	lw	a5,48(a0)
    2ff0:	fe010113          	addi	sp,sp,-32
    2ff4:	00812c23          	sw	s0,24(sp)
    2ff8:	01212823          	sw	s2,16(sp)
    2ffc:	01512223          	sw	s5,4(sp)
    3000:	00112e23          	sw	ra,28(sp)
    3004:	00912a23          	sw	s1,20(sp)
    3008:	01312623          	sw	s3,12(sp)
    300c:	01412423          	sw	s4,8(sp)
    3010:	01612023          	sw	s6,0(sp)
    3014:	00f5e7b3          	or	a5,a1,a5
    3018:	00050413          	mv	s0,a0
    301c:	00060913          	mv	s2,a2
    3020:	00068a93          	mv	s5,a3
    3024:	08079063          	bnez	a5,30a4 <fatfs_sector_reader+0xb8>
    3028:	01052783          	lw	a5,16(a0)
    302c:	02f66863          	bltu	a2,a5,305c <fatfs_sector_reader+0x70>
    3030:	00000513          	li	a0,0
    3034:	01c12083          	lw	ra,28(sp)
    3038:	01812403          	lw	s0,24(sp)
    303c:	01412483          	lw	s1,20(sp)
    3040:	01012903          	lw	s2,16(sp)
    3044:	00c12983          	lw	s3,12(sp)
    3048:	00812a03          	lw	s4,8(sp)
    304c:	00412a83          	lw	s5,4(sp)
    3050:	00012b03          	lw	s6,0(sp)
    3054:	02010113          	addi	sp,sp,32
    3058:	00008067          	ret
    305c:	01c52503          	lw	a0,28(a0)
    3060:	00c42783          	lw	a5,12(s0)
    3064:	00f50533          	add	a0,a0,a5
    3068:	01250533          	add	a0,a0,s2
    306c:	0a0a8663          	beqz	s5,3118 <fatfs_sector_reader+0x12c>
    3070:	03442783          	lw	a5,52(s0)
    3074:	00100613          	li	a2,1
    3078:	000a8593          	mv	a1,s5
    307c:	01812403          	lw	s0,24(sp)
    3080:	01c12083          	lw	ra,28(sp)
    3084:	01412483          	lw	s1,20(sp)
    3088:	01012903          	lw	s2,16(sp)
    308c:	00c12983          	lw	s3,12(sp)
    3090:	00812a03          	lw	s4,8(sp)
    3094:	00412a83          	lw	s5,4(sp)
    3098:	00012b03          	lw	s6,0(sp)
    309c:	02010113          	addi	sp,sp,32
    30a0:	00078067          	jr	a5 # f0000000 <__stacktop+0xefff0000>
    30a4:	00054783          	lbu	a5,0(a0)
    30a8:	00058493          	mv	s1,a1
    30ac:	00060513          	mv	a0,a2
    30b0:	00078593          	mv	a1,a5
    30b4:	00078a13          	mv	s4,a5
    30b8:	ffffe097          	auipc	ra,0xffffe
    30bc:	248080e7          	jalr	584(ra) # 1300 <__udivsi3>
    30c0:	00050b13          	mv	s6,a0
    30c4:	00000993          	li	s3,0
    30c8:	03699a63          	bne	s3,s6,30fc <fatfs_sector_reader+0x110>
    30cc:	fff00793          	li	a5,-1
    30d0:	f6f480e3          	beq	s1,a5,3030 <fatfs_sector_reader+0x44>
    30d4:	000a0593          	mv	a1,s4
    30d8:	00090513          	mv	a0,s2
    30dc:	ffffe097          	auipc	ra,0xffffe
    30e0:	26c080e7          	jalr	620(ra) # 1348 <__umodsi3>
    30e4:	00050913          	mv	s2,a0
    30e8:	00048593          	mv	a1,s1
    30ec:	00040513          	mv	a0,s0
    30f0:	fffff097          	auipc	ra,0xfffff
    30f4:	de8080e7          	jalr	-536(ra) # 1ed8 <fatfs_lba_of_cluster>
    30f8:	f71ff06f          	j	3068 <fatfs_sector_reader+0x7c>
    30fc:	00048593          	mv	a1,s1
    3100:	00040513          	mv	a0,s0
    3104:	00000097          	auipc	ra,0x0
    3108:	de0080e7          	jalr	-544(ra) # 2ee4 <fatfs_find_next_cluster>
    310c:	00050493          	mv	s1,a0
    3110:	00198993          	addi	s3,s3,1
    3114:	fb5ff06f          	j	30c8 <fatfs_sector_reader+0xdc>
    3118:	24442783          	lw	a5,580(s0)
    311c:	00a78c63          	beq	a5,a0,3134 <fatfs_sector_reader+0x148>
    3120:	03442783          	lw	a5,52(s0)
    3124:	24a42223          	sw	a0,580(s0)
    3128:	00100613          	li	a2,1
    312c:	04440593          	addi	a1,s0,68
    3130:	f4dff06f          	j	307c <fatfs_sector_reader+0x90>
    3134:	00100513          	li	a0,1
    3138:	efdff06f          	j	3034 <fatfs_sector_reader+0x48>

0000313c <fatfs_get_file_entry>:
    313c:	eb010113          	addi	sp,sp,-336
    3140:	14812423          	sw	s0,328(sp)
    3144:	14912223          	sw	s1,324(sp)
    3148:	13312e23          	sw	s3,316(sp)
    314c:	13712623          	sw	s7,300(sp)
    3150:	13812423          	sw	s8,296(sp)
    3154:	13912223          	sw	s9,292(sp)
    3158:	14112623          	sw	ra,332(sp)
    315c:	15212023          	sw	s2,320(sp)
    3160:	13412c23          	sw	s4,312(sp)
    3164:	13512a23          	sw	s5,308(sp)
    3168:	13612823          	sw	s6,304(sp)
    316c:	00050993          	mv	s3,a0
    3170:	00058c93          	mv	s9,a1
    3174:	00060b93          	mv	s7,a2
    3178:	00068c13          	mv	s8,a3
    317c:	10010ea3          	sb	zero,285(sp)
    3180:	01810413          	addi	s0,sp,24
    3184:	11c10493          	addi	s1,sp,284
    3188:	00040513          	mv	a0,s0
    318c:	00d00613          	li	a2,13
    3190:	00000593          	li	a1,0
    3194:	00d40413          	addi	s0,s0,13
    3198:	ffffe097          	auipc	ra,0xffffe
    319c:	214080e7          	jalr	532(ra) # 13ac <memset>
    31a0:	fe9414e3          	bne	s0,s1,3188 <fatfs_get_file_entry+0x4c>
    31a4:	00000493          	li	s1,0
    31a8:	24498a13          	addi	s4,s3,580
    31ac:	00810913          	addi	s2,sp,8
    31b0:	00800a93          	li	s5,8
    31b4:	02e00b13          	li	s6,46
    31b8:	00000693          	li	a3,0
    31bc:	00048613          	mv	a2,s1
    31c0:	000c8593          	mv	a1,s9
    31c4:	00098513          	mv	a0,s3
    31c8:	00000097          	auipc	ra,0x0
    31cc:	e24080e7          	jalr	-476(ra) # 2fec <fatfs_sector_reader>
    31d0:	08050c63          	beqz	a0,3268 <fatfs_get_file_entry+0x12c>
    31d4:	00148493          	addi	s1,s1,1
    31d8:	04498413          	addi	s0,s3,68
    31dc:	00040513          	mv	a0,s0
    31e0:	fffff097          	auipc	ra,0xfffff
    31e4:	f98080e7          	jalr	-104(ra) # 2178 <fatfs_entry_lfn_text>
    31e8:	02050063          	beqz	a0,3208 <fatfs_get_file_entry+0xcc>
    31ec:	00040593          	mv	a1,s0
    31f0:	01810513          	addi	a0,sp,24
    31f4:	fffff097          	auipc	ra,0xfffff
    31f8:	e7c080e7          	jalr	-388(ra) # 2070 <fatfs_lfn_cache_entry>
    31fc:	02040413          	addi	s0,s0,32
    3200:	fd441ee3          	bne	s0,s4,31dc <fatfs_get_file_entry+0xa0>
    3204:	fb5ff06f          	j	31b8 <fatfs_get_file_entry+0x7c>
    3208:	00040513          	mv	a0,s0
    320c:	fffff097          	auipc	ra,0xfffff
    3210:	f80080e7          	jalr	-128(ra) # 218c <fatfs_entry_lfn_invalid>
    3214:	00050663          	beqz	a0,3220 <fatfs_get_file_entry+0xe4>
    3218:	10010ea3          	sb	zero,285(sp)
    321c:	fe1ff06f          	j	31fc <fatfs_get_file_entry+0xc0>
    3220:	00040593          	mv	a1,s0
    3224:	01810513          	addi	a0,sp,24
    3228:	fffff097          	auipc	ra,0xfffff
    322c:	f98080e7          	jalr	-104(ra) # 21c0 <fatfs_entry_lfn_exists>
    3230:	06050663          	beqz	a0,329c <fatfs_get_file_entry+0x160>
    3234:	01810513          	addi	a0,sp,24
    3238:	fffff097          	auipc	ra,0xfffff
    323c:	f04080e7          	jalr	-252(ra) # 213c <fatfs_lfn_cache_get>
    3240:	000b8593          	mv	a1,s7
    3244:	fffff097          	auipc	ra,0xfffff
    3248:	730080e7          	jalr	1840(ra) # 2974 <fatfs_compare_names>
    324c:	fc0506e3          	beqz	a0,3218 <fatfs_get_file_entry+0xdc>
    3250:	02000613          	li	a2,32
    3254:	00040593          	mv	a1,s0
    3258:	000c0513          	mv	a0,s8
    325c:	ffffe097          	auipc	ra,0xffffe
    3260:	16c080e7          	jalr	364(ra) # 13c8 <memcpy>
    3264:	00100513          	li	a0,1
    3268:	14c12083          	lw	ra,332(sp)
    326c:	14812403          	lw	s0,328(sp)
    3270:	14412483          	lw	s1,324(sp)
    3274:	14012903          	lw	s2,320(sp)
    3278:	13c12983          	lw	s3,316(sp)
    327c:	13812a03          	lw	s4,312(sp)
    3280:	13412a83          	lw	s5,308(sp)
    3284:	13012b03          	lw	s6,304(sp)
    3288:	12c12b83          	lw	s7,300(sp)
    328c:	12812c03          	lw	s8,296(sp)
    3290:	12412c83          	lw	s9,292(sp)
    3294:	15010113          	addi	sp,sp,336
    3298:	00008067          	ret
    329c:	00040513          	mv	a0,s0
    32a0:	fffff097          	auipc	ra,0xfffff
    32a4:	f70080e7          	jalr	-144(ra) # 2210 <fatfs_entry_sfn_only>
    32a8:	f4050ae3          	beqz	a0,31fc <fatfs_get_file_entry+0xc0>
    32ac:	00d00613          	li	a2,13
    32b0:	00000593          	li	a1,0
    32b4:	00090513          	mv	a0,s2
    32b8:	ffffe097          	auipc	ra,0xffffe
    32bc:	0f4080e7          	jalr	244(ra) # 13ac <memset>
    32c0:	00000793          	li	a5,0
    32c4:	00f406b3          	add	a3,s0,a5
    32c8:	0006c683          	lbu	a3,0(a3)
    32cc:	00f90733          	add	a4,s2,a5
    32d0:	00178793          	addi	a5,a5,1
    32d4:	00d70023          	sb	a3,0(a4)
    32d8:	ff5796e3          	bne	a5,s5,32c4 <fatfs_get_file_entry+0x188>
    32dc:	00844703          	lbu	a4,8(s0)
    32e0:	00944783          	lbu	a5,9(s0)
    32e4:	00a44683          	lbu	a3,10(s0)
    32e8:	00e108a3          	sb	a4,17(sp)
    32ec:	00f10923          	sb	a5,18(sp)
    32f0:	fe070713          	addi	a4,a4,-32
    32f4:	fe078793          	addi	a5,a5,-32
    32f8:	00f037b3          	snez	a5,a5
    32fc:	00e03733          	snez	a4,a4
    3300:	00d109a3          	sb	a3,19(sp)
    3304:	00e7e7b3          	or	a5,a5,a4
    3308:	00079863          	bnez	a5,3318 <fatfs_get_file_entry+0x1dc>
    330c:	fe068693          	addi	a3,a3,-32
    3310:	02000793          	li	a5,32
    3314:	00068a63          	beqz	a3,3328 <fatfs_get_file_entry+0x1ec>
    3318:	00814703          	lbu	a4,8(sp)
    331c:	02e00793          	li	a5,46
    3320:	01671463          	bne	a4,s6,3328 <fatfs_get_file_entry+0x1ec>
    3324:	02000793          	li	a5,32
    3328:	00f10823          	sb	a5,16(sp)
    332c:	000b8593          	mv	a1,s7
    3330:	00090513          	mv	a0,s2
    3334:	f11ff06f          	j	3244 <fatfs_get_file_entry+0x108>

00003338 <_open_directory>:
    3338:	eb010113          	addi	sp,sp,-336
    333c:	15212023          	sw	s2,320(sp)
    3340:	00009937          	lui	s2,0x9
    3344:	e5090913          	addi	s2,s2,-432 # 8e50 <_fs>
    3348:	14812423          	sw	s0,328(sp)
    334c:	00892403          	lw	s0,8(s2)
    3350:	14912223          	sw	s1,324(sp)
    3354:	13312e23          	sw	s3,316(sp)
    3358:	13412c23          	sw	s4,312(sp)
    335c:	13512a23          	sw	s5,308(sp)
    3360:	13612823          	sw	s6,304(sp)
    3364:	14112623          	sw	ra,332(sp)
    3368:	00050a13          	mv	s4,a0
    336c:	00058a93          	mv	s5,a1
    3370:	fffff097          	auipc	ra,0xfffff
    3374:	3bc080e7          	jalr	956(ra) # 272c <fatfs_total_path_levels>
    3378:	00050b13          	mv	s6,a0
    337c:	00000493          	li	s1,0
    3380:	fff00993          	li	s3,-1
    3384:	009b5863          	bge	s6,s1,3394 <_open_directory+0x5c>
    3388:	008aa023          	sw	s0,0(s5)
    338c:	00100513          	li	a0,1
    3390:	0240006f          	j	33b4 <_open_directory+0x7c>
    3394:	10400693          	li	a3,260
    3398:	02c10613          	addi	a2,sp,44
    339c:	00048593          	mv	a1,s1
    33a0:	000a0513          	mv	a0,s4
    33a4:	fffff097          	auipc	ra,0xfffff
    33a8:	3f8080e7          	jalr	1016(ra) # 279c <fatfs_get_substring>
    33ac:	03351863          	bne	a0,s3,33dc <_open_directory+0xa4>
    33b0:	00000513          	li	a0,0
    33b4:	14c12083          	lw	ra,332(sp)
    33b8:	14812403          	lw	s0,328(sp)
    33bc:	14412483          	lw	s1,324(sp)
    33c0:	14012903          	lw	s2,320(sp)
    33c4:	13c12983          	lw	s3,316(sp)
    33c8:	13812a03          	lw	s4,312(sp)
    33cc:	13412a83          	lw	s5,308(sp)
    33d0:	13012b03          	lw	s6,304(sp)
    33d4:	15010113          	addi	sp,sp,336
    33d8:	00008067          	ret
    33dc:	00c10693          	addi	a3,sp,12
    33e0:	02c10613          	addi	a2,sp,44
    33e4:	00040593          	mv	a1,s0
    33e8:	00090513          	mv	a0,s2
    33ec:	00000097          	auipc	ra,0x0
    33f0:	d50080e7          	jalr	-688(ra) # 313c <fatfs_get_file_entry>
    33f4:	fa050ee3          	beqz	a0,33b0 <_open_directory+0x78>
    33f8:	01714783          	lbu	a5,23(sp)
    33fc:	0107f793          	andi	a5,a5,16
    3400:	fa0788e3          	beqz	a5,33b0 <_open_directory+0x78>
    3404:	02015403          	lhu	s0,32(sp)
    3408:	02615783          	lhu	a5,38(sp)
    340c:	00148493          	addi	s1,s1,1
    3410:	01041413          	slli	s0,s0,0x10
    3414:	00f40433          	add	s0,s0,a5
    3418:	f6dff06f          	j	3384 <_open_directory+0x4c>

0000341c <_open_file>:
    341c:	fc010113          	addi	sp,sp,-64
    3420:	03312623          	sw	s3,44(sp)
    3424:	02112e23          	sw	ra,60(sp)
    3428:	02812c23          	sw	s0,56(sp)
    342c:	02912a23          	sw	s1,52(sp)
    3430:	03212823          	sw	s2,48(sp)
    3434:	00050993          	mv	s3,a0
    3438:	fffff097          	auipc	ra,0xfffff
    343c:	9e0080e7          	jalr	-1568(ra) # 1e18 <_allocate_file>
    3440:	06050463          	beqz	a0,34a8 <_open_file+0x8c>
    3444:	01450913          	addi	s2,a0,20
    3448:	00050413          	mv	s0,a0
    344c:	10400613          	li	a2,260
    3450:	00000593          	li	a1,0
    3454:	00090513          	mv	a0,s2
    3458:	ffffe097          	auipc	ra,0xffffe
    345c:	f54080e7          	jalr	-172(ra) # 13ac <memset>
    3460:	11840493          	addi	s1,s0,280
    3464:	10400613          	li	a2,260
    3468:	00000593          	li	a1,0
    346c:	00048513          	mv	a0,s1
    3470:	ffffe097          	auipc	ra,0xffffe
    3474:	f3c080e7          	jalr	-196(ra) # 13ac <memset>
    3478:	10400713          	li	a4,260
    347c:	00048693          	mv	a3,s1
    3480:	00070613          	mv	a2,a4
    3484:	00090593          	mv	a1,s2
    3488:	00098513          	mv	a0,s3
    348c:	fffff097          	auipc	ra,0xfffff
    3490:	3f8080e7          	jalr	1016(ra) # 2884 <fatfs_split_path>
    3494:	fff00793          	li	a5,-1
    3498:	02f51a63          	bne	a0,a5,34cc <_open_file+0xb0>
    349c:	00040513          	mv	a0,s0
    34a0:	fffff097          	auipc	ra,0xfffff
    34a4:	9f0080e7          	jalr	-1552(ra) # 1e90 <_free_file>
    34a8:	00000413          	li	s0,0
    34ac:	03c12083          	lw	ra,60(sp)
    34b0:	00040513          	mv	a0,s0
    34b4:	03812403          	lw	s0,56(sp)
    34b8:	03412483          	lw	s1,52(sp)
    34bc:	03012903          	lw	s2,48(sp)
    34c0:	02c12983          	lw	s3,44(sp)
    34c4:	04010113          	addi	sp,sp,64
    34c8:	00008067          	ret
    34cc:	00040513          	mv	a0,s0
    34d0:	fffff097          	auipc	ra,0xfffff
    34d4:	630080e7          	jalr	1584(ra) # 2b00 <_check_file_open>
    34d8:	fc0512e3          	bnez	a0,349c <_open_file+0x80>
    34dc:	01444783          	lbu	a5,20(s0)
    34e0:	08079c63          	bnez	a5,3578 <_open_file+0x15c>
    34e4:	000097b7          	lui	a5,0x9
    34e8:	e587a783          	lw	a5,-424(a5) # 8e58 <_fs+0x8>
    34ec:	00f42023          	sw	a5,0(s0)
    34f0:	00042583          	lw	a1,0(s0)
    34f4:	00048613          	mv	a2,s1
    34f8:	000094b7          	lui	s1,0x9
    34fc:	00010693          	mv	a3,sp
    3500:	e5048513          	addi	a0,s1,-432 # 8e50 <_fs>
    3504:	00000097          	auipc	ra,0x0
    3508:	c38080e7          	jalr	-968(ra) # 313c <fatfs_get_file_entry>
    350c:	f80508e3          	beqz	a0,349c <_open_file+0x80>
    3510:	00b14783          	lbu	a5,11(sp)
    3514:	0207f793          	andi	a5,a5,32
    3518:	f80782e3          	beqz	a5,349c <_open_file+0x80>
    351c:	00b00613          	li	a2,11
    3520:	00010593          	mv	a1,sp
    3524:	21c40513          	addi	a0,s0,540
    3528:	ffffe097          	auipc	ra,0xffffe
    352c:	ea0080e7          	jalr	-352(ra) # 13c8 <memcpy>
    3530:	01c12783          	lw	a5,28(sp)
    3534:	01a15703          	lhu	a4,26(sp)
    3538:	00042423          	sw	zero,8(s0)
    353c:	00f42623          	sw	a5,12(s0)
    3540:	01415783          	lhu	a5,20(sp)
    3544:	42042a23          	sw	zero,1076(s0)
    3548:	00042823          	sw	zero,16(s0)
    354c:	01079793          	slli	a5,a5,0x10
    3550:	00e787b3          	add	a5,a5,a4
    3554:	00f42223          	sw	a5,4(s0)
    3558:	fff00793          	li	a5,-1
    355c:	42f42823          	sw	a5,1072(s0)
    3560:	22f42423          	sw	a5,552(s0)
    3564:	22f42623          	sw	a5,556(s0)
    3568:	e5048513          	addi	a0,s1,-432
    356c:	00000097          	auipc	ra,0x0
    3570:	920080e7          	jalr	-1760(ra) # 2e8c <fatfs_fat_purge>
    3574:	f39ff06f          	j	34ac <_open_file+0x90>
    3578:	00040593          	mv	a1,s0
    357c:	00090513          	mv	a0,s2
    3580:	00000097          	auipc	ra,0x0
    3584:	db8080e7          	jalr	-584(ra) # 3338 <_open_directory>
    3588:	f60514e3          	bnez	a0,34f0 <_open_file+0xd4>
    358c:	f11ff06f          	j	349c <_open_file+0x80>

00003590 <fatfs_sfn_exists>:
    3590:	fe010113          	addi	sp,sp,-32
    3594:	01212823          	sw	s2,16(sp)
    3598:	01312623          	sw	s3,12(sp)
    359c:	01412423          	sw	s4,8(sp)
    35a0:	01512223          	sw	s5,4(sp)
    35a4:	01612023          	sw	s6,0(sp)
    35a8:	00112e23          	sw	ra,28(sp)
    35ac:	00812c23          	sw	s0,24(sp)
    35b0:	00912a23          	sw	s1,20(sp)
    35b4:	00050993          	mv	s3,a0
    35b8:	00058a93          	mv	s5,a1
    35bc:	00060b13          	mv	s6,a2
    35c0:	00000913          	li	s2,0
    35c4:	24450a13          	addi	s4,a0,580
    35c8:	00000693          	li	a3,0
    35cc:	00090613          	mv	a2,s2
    35d0:	000a8593          	mv	a1,s5
    35d4:	00098513          	mv	a0,s3
    35d8:	00000097          	auipc	ra,0x0
    35dc:	a14080e7          	jalr	-1516(ra) # 2fec <fatfs_sector_reader>
    35e0:	00050413          	mv	s0,a0
    35e4:	06050263          	beqz	a0,3648 <fatfs_sfn_exists+0xb8>
    35e8:	00190913          	addi	s2,s2,1
    35ec:	04498493          	addi	s1,s3,68
    35f0:	00048513          	mv	a0,s1
    35f4:	fffff097          	auipc	ra,0xfffff
    35f8:	b84080e7          	jalr	-1148(ra) # 2178 <fatfs_entry_lfn_text>
    35fc:	00050863          	beqz	a0,360c <fatfs_sfn_exists+0x7c>
    3600:	02048493          	addi	s1,s1,32
    3604:	ff4496e3          	bne	s1,s4,35f0 <fatfs_sfn_exists+0x60>
    3608:	fc1ff06f          	j	35c8 <fatfs_sfn_exists+0x38>
    360c:	00048513          	mv	a0,s1
    3610:	fffff097          	auipc	ra,0xfffff
    3614:	b7c080e7          	jalr	-1156(ra) # 218c <fatfs_entry_lfn_invalid>
    3618:	fe0514e3          	bnez	a0,3600 <fatfs_sfn_exists+0x70>
    361c:	00048513          	mv	a0,s1
    3620:	fffff097          	auipc	ra,0xfffff
    3624:	bf0080e7          	jalr	-1040(ra) # 2210 <fatfs_entry_sfn_only>
    3628:	00050413          	mv	s0,a0
    362c:	fc050ae3          	beqz	a0,3600 <fatfs_sfn_exists+0x70>
    3630:	00b00613          	li	a2,11
    3634:	000b0593          	mv	a1,s6
    3638:	00048513          	mv	a0,s1
    363c:	ffffe097          	auipc	ra,0xffffe
    3640:	dd0080e7          	jalr	-560(ra) # 140c <strncmp>
    3644:	fa051ee3          	bnez	a0,3600 <fatfs_sfn_exists+0x70>
    3648:	01c12083          	lw	ra,28(sp)
    364c:	00040513          	mv	a0,s0
    3650:	01812403          	lw	s0,24(sp)
    3654:	01412483          	lw	s1,20(sp)
    3658:	01012903          	lw	s2,16(sp)
    365c:	00c12983          	lw	s3,12(sp)
    3660:	00812a03          	lw	s4,8(sp)
    3664:	00412a83          	lw	s5,4(sp)
    3668:	00012b03          	lw	s6,0(sp)
    366c:	02010113          	addi	sp,sp,32
    3670:	00008067          	ret

00003674 <fatfs_update_file_length>:
    3674:	03852783          	lw	a5,56(a0)
    3678:	14078e63          	beqz	a5,37d4 <fatfs_update_file_length+0x160>
    367c:	fd010113          	addi	sp,sp,-48
    3680:	02912223          	sw	s1,36(sp)
    3684:	03212023          	sw	s2,32(sp)
    3688:	01312e23          	sw	s3,28(sp)
    368c:	01412c23          	sw	s4,24(sp)
    3690:	01612823          	sw	s6,16(sp)
    3694:	01712623          	sw	s7,12(sp)
    3698:	02112623          	sw	ra,44(sp)
    369c:	02812423          	sw	s0,40(sp)
    36a0:	01512a23          	sw	s5,20(sp)
    36a4:	00068913          	mv	s2,a3
    36a8:	00060b93          	mv	s7,a2
    36ac:	00058b13          	mv	s6,a1
    36b0:	00050493          	mv	s1,a0
    36b4:	00000993          	li	s3,0
    36b8:	24450a13          	addi	s4,a0,580
    36bc:	00000693          	li	a3,0
    36c0:	00098613          	mv	a2,s3
    36c4:	000b0593          	mv	a1,s6
    36c8:	00048513          	mv	a0,s1
    36cc:	00000097          	auipc	ra,0x0
    36d0:	920080e7          	jalr	-1760(ra) # 2fec <fatfs_sector_reader>
    36d4:	0c050863          	beqz	a0,37a4 <fatfs_update_file_length+0x130>
    36d8:	04448413          	addi	s0,s1,68
    36dc:	00198993          	addi	s3,s3,1
    36e0:	00040a93          	mv	s5,s0
    36e4:	00040513          	mv	a0,s0
    36e8:	fffff097          	auipc	ra,0xfffff
    36ec:	a90080e7          	jalr	-1392(ra) # 2178 <fatfs_entry_lfn_text>
    36f0:	0a051463          	bnez	a0,3798 <fatfs_update_file_length+0x124>
    36f4:	00040513          	mv	a0,s0
    36f8:	fffff097          	auipc	ra,0xfffff
    36fc:	a94080e7          	jalr	-1388(ra) # 218c <fatfs_entry_lfn_invalid>
    3700:	08051c63          	bnez	a0,3798 <fatfs_update_file_length+0x124>
    3704:	00040513          	mv	a0,s0
    3708:	fffff097          	auipc	ra,0xfffff
    370c:	b08080e7          	jalr	-1272(ra) # 2210 <fatfs_entry_sfn_only>
    3710:	08050463          	beqz	a0,3798 <fatfs_update_file_length+0x124>
    3714:	00b00613          	li	a2,11
    3718:	000b8593          	mv	a1,s7
    371c:	00040513          	mv	a0,s0
    3720:	ffffe097          	auipc	ra,0xffffe
    3724:	cec080e7          	jalr	-788(ra) # 140c <strncmp>
    3728:	06051863          	bnez	a0,3798 <fatfs_update_file_length+0x124>
    372c:	00895793          	srli	a5,s2,0x8
    3730:	01240e23          	sb	s2,28(s0)
    3734:	00f40ea3          	sb	a5,29(s0)
    3738:	01095793          	srli	a5,s2,0x10
    373c:	01895913          	srli	s2,s2,0x18
    3740:	00f40f23          	sb	a5,30(s0)
    3744:	01240fa3          	sb	s2,31(s0)
    3748:	00040593          	mv	a1,s0
    374c:	02000613          	li	a2,32
    3750:	00040513          	mv	a0,s0
    3754:	ffffe097          	auipc	ra,0xffffe
    3758:	c74080e7          	jalr	-908(ra) # 13c8 <memcpy>
    375c:	02812403          	lw	s0,40(sp)
    3760:	0384a783          	lw	a5,56(s1)
    3764:	2444a503          	lw	a0,580(s1)
    3768:	02c12083          	lw	ra,44(sp)
    376c:	02412483          	lw	s1,36(sp)
    3770:	02012903          	lw	s2,32(sp)
    3774:	01c12983          	lw	s3,28(sp)
    3778:	01812a03          	lw	s4,24(sp)
    377c:	01012b03          	lw	s6,16(sp)
    3780:	00c12b83          	lw	s7,12(sp)
    3784:	000a8593          	mv	a1,s5
    3788:	01412a83          	lw	s5,20(sp)
    378c:	00100613          	li	a2,1
    3790:	03010113          	addi	sp,sp,48
    3794:	00078067          	jr	a5
    3798:	02040413          	addi	s0,s0,32
    379c:	f54414e3          	bne	s0,s4,36e4 <fatfs_update_file_length+0x70>
    37a0:	f1dff06f          	j	36bc <fatfs_update_file_length+0x48>
    37a4:	02c12083          	lw	ra,44(sp)
    37a8:	02812403          	lw	s0,40(sp)
    37ac:	02412483          	lw	s1,36(sp)
    37b0:	02012903          	lw	s2,32(sp)
    37b4:	01c12983          	lw	s3,28(sp)
    37b8:	01812a03          	lw	s4,24(sp)
    37bc:	01412a83          	lw	s5,20(sp)
    37c0:	01012b03          	lw	s6,16(sp)
    37c4:	00c12b83          	lw	s7,12(sp)
    37c8:	00000513          	li	a0,0
    37cc:	03010113          	addi	sp,sp,48
    37d0:	00008067          	ret
    37d4:	00000513          	li	a0,0
    37d8:	00008067          	ret

000037dc <_read_sectors>:
    37dc:	fd010113          	addi	sp,sp,-48
    37e0:	01512a23          	sw	s5,20(sp)
    37e4:	00009ab7          	lui	s5,0x9
    37e8:	01312e23          	sw	s3,28(sp)
    37ec:	e50ac983          	lbu	s3,-432(s5) # 8e50 <_fs>
    37f0:	01612823          	sw	s6,16(sp)
    37f4:	00058b13          	mv	s6,a1
    37f8:	02912223          	sw	s1,36(sp)
    37fc:	00098593          	mv	a1,s3
    3800:	00050493          	mv	s1,a0
    3804:	000b0513          	mv	a0,s6
    3808:	02112623          	sw	ra,44(sp)
    380c:	02812423          	sw	s0,40(sp)
    3810:	01412c23          	sw	s4,24(sp)
    3814:	00068413          	mv	s0,a3
    3818:	01712623          	sw	s7,12(sp)
    381c:	01812423          	sw	s8,8(sp)
    3820:	03212023          	sw	s2,32(sp)
    3824:	00060c13          	mv	s8,a2
    3828:	ffffe097          	auipc	ra,0xffffe
    382c:	ad8080e7          	jalr	-1320(ra) # 1300 <__udivsi3>
    3830:	00050a13          	mv	s4,a0
    3834:	00098593          	mv	a1,s3
    3838:	000b0513          	mv	a0,s6
    383c:	ffffe097          	auipc	ra,0xffffe
    3840:	b0c080e7          	jalr	-1268(ra) # 1348 <__umodsi3>
    3844:	00a407b3          	add	a5,s0,a0
    3848:	00050b93          	mv	s7,a0
    384c:	00f9fe63          	bgeu	s3,a5,3868 <_read_sectors+0x8c>
    3850:	000a0593          	mv	a1,s4
    3854:	00098513          	mv	a0,s3
    3858:	ffffe097          	auipc	ra,0xffffe
    385c:	31c080e7          	jalr	796(ra) # 1b74 <__mulsi3>
    3860:	416987b3          	sub	a5,s3,s6
    3864:	00f50433          	add	s0,a0,a5
    3868:	2284a903          	lw	s2,552(s1)
    386c:	07491863          	bne	s2,s4,38dc <_read_sectors+0x100>
    3870:	22c4a583          	lw	a1,556(s1)
    3874:	fff00793          	li	a5,-1
    3878:	02f58663          	beq	a1,a5,38a4 <_read_sectors+0xc8>
    387c:	e50a8513          	addi	a0,s5,-432
    3880:	ffffe097          	auipc	ra,0xffffe
    3884:	658080e7          	jalr	1624(ra) # 1ed8 <fatfs_lba_of_cluster>
    3888:	017505b3          	add	a1,a0,s7
    388c:	00040693          	mv	a3,s0
    3890:	000c0613          	mv	a2,s8
    3894:	e50a8513          	addi	a0,s5,-432
    3898:	ffffe097          	auipc	ra,0xffffe
    389c:	68c080e7          	jalr	1676(ra) # 1f24 <fatfs_sector_read>
    38a0:	00051463          	bnez	a0,38a8 <_read_sectors+0xcc>
    38a4:	00000413          	li	s0,0
    38a8:	02c12083          	lw	ra,44(sp)
    38ac:	00040513          	mv	a0,s0
    38b0:	02812403          	lw	s0,40(sp)
    38b4:	02412483          	lw	s1,36(sp)
    38b8:	02012903          	lw	s2,32(sp)
    38bc:	01c12983          	lw	s3,28(sp)
    38c0:	01812a03          	lw	s4,24(sp)
    38c4:	01412a83          	lw	s5,20(sp)
    38c8:	01012b03          	lw	s6,16(sp)
    38cc:	00c12b83          	lw	s7,12(sp)
    38d0:	00812c03          	lw	s8,8(sp)
    38d4:	03010113          	addi	sp,sp,48
    38d8:	00008067          	ret
    38dc:	033b6463          	bltu	s6,s3,3904 <_read_sectors+0x128>
    38e0:	00190793          	addi	a5,s2,1
    38e4:	03479063          	bne	a5,s4,3904 <_read_sectors+0x128>
    38e8:	22c4a583          	lw	a1,556(s1)
    38ec:	03496263          	bltu	s2,s4,3910 <_read_sectors+0x134>
    38f0:	fff00793          	li	a5,-1
    38f4:	faf588e3          	beq	a1,a5,38a4 <_read_sectors+0xc8>
    38f8:	22b4a623          	sw	a1,556(s1)
    38fc:	2344a423          	sw	s4,552(s1)
    3900:	f7dff06f          	j	387c <_read_sectors+0xa0>
    3904:	0044a583          	lw	a1,4(s1)
    3908:	00000913          	li	s2,0
    390c:	fe1ff06f          	j	38ec <_read_sectors+0x110>
    3910:	e50a8513          	addi	a0,s5,-432
    3914:	fffff097          	auipc	ra,0xfffff
    3918:	5d0080e7          	jalr	1488(ra) # 2ee4 <fatfs_find_next_cluster>
    391c:	00050593          	mv	a1,a0
    3920:	00190913          	addi	s2,s2,1
    3924:	fc9ff06f          	j	38ec <_read_sectors+0x110>

00003928 <fatfs_set_fs_info_next_free_cluster>:
    3928:	03052783          	lw	a5,48(a0)
    392c:	0a078463          	beqz	a5,39d4 <fatfs_set_fs_info_next_free_cluster+0xac>
    3930:	fe010113          	addi	sp,sp,-32
    3934:	01c52783          	lw	a5,28(a0)
    3938:	00912a23          	sw	s1,20(sp)
    393c:	00058493          	mv	s1,a1
    3940:	01855583          	lhu	a1,24(a0)
    3944:	00812c23          	sw	s0,24(sp)
    3948:	00112e23          	sw	ra,28(sp)
    394c:	00f585b3          	add	a1,a1,a5
    3950:	00050413          	mv	s0,a0
    3954:	ffffe097          	auipc	ra,0xffffe
    3958:	3d8080e7          	jalr	984(ra) # 1d2c <fatfs_fat_read_sector>
    395c:	00050593          	mv	a1,a0
    3960:	06050063          	beqz	a0,39c0 <fatfs_set_fs_info_next_free_cluster+0x98>
    3964:	20852783          	lw	a5,520(a0)
    3968:	0084d713          	srli	a4,s1,0x8
    396c:	00100613          	li	a2,1
    3970:	1e978623          	sb	s1,492(a5)
    3974:	20852783          	lw	a5,520(a0)
    3978:	1ee786a3          	sb	a4,493(a5)
    397c:	20852783          	lw	a5,520(a0)
    3980:	0104d713          	srli	a4,s1,0x10
    3984:	1ee78723          	sb	a4,494(a5)
    3988:	20852783          	lw	a5,520(a0)
    398c:	0184d713          	srli	a4,s1,0x18
    3990:	1ee787a3          	sb	a4,495(a5)
    3994:	03842783          	lw	a5,56(s0)
    3998:	20c52223          	sw	a2,516(a0)
    399c:	02942223          	sw	s1,36(s0)
    39a0:	00078a63          	beqz	a5,39b4 <fatfs_set_fs_info_next_free_cluster+0x8c>
    39a4:	20052503          	lw	a0,512(a0)
    39a8:	00b12623          	sw	a1,12(sp)
    39ac:	000780e7          	jalr	a5
    39b0:	00c12583          	lw	a1,12(sp)
    39b4:	fff00793          	li	a5,-1
    39b8:	20f5a023          	sw	a5,512(a1)
    39bc:	2005a223          	sw	zero,516(a1)
    39c0:	01c12083          	lw	ra,28(sp)
    39c4:	01812403          	lw	s0,24(sp)
    39c8:	01412483          	lw	s1,20(sp)
    39cc:	02010113          	addi	sp,sp,32
    39d0:	00008067          	ret
    39d4:	00008067          	ret

000039d8 <fatfs_find_blank_cluster>:
    39d8:	fd010113          	addi	sp,sp,-48
    39dc:	01312e23          	sw	s3,28(sp)
    39e0:	100009b7          	lui	s3,0x10000
    39e4:	02912223          	sw	s1,36(sp)
    39e8:	03212023          	sw	s2,32(sp)
    39ec:	02112623          	sw	ra,44(sp)
    39f0:	02812423          	sw	s0,40(sp)
    39f4:	00050913          	mv	s2,a0
    39f8:	00058493          	mv	s1,a1
    39fc:	fff98993          	addi	s3,s3,-1 # fffffff <__stacktop+0xffeffff>
    3a00:	03092783          	lw	a5,48(s2)
    3a04:	0074d413          	srli	s0,s1,0x7
    3a08:	00079463          	bnez	a5,3a10 <fatfs_find_blank_cluster+0x38>
    3a0c:	0084d413          	srli	s0,s1,0x8
    3a10:	02092783          	lw	a5,32(s2)
    3a14:	0cf47863          	bgeu	s0,a5,3ae4 <fatfs_find_blank_cluster+0x10c>
    3a18:	01492583          	lw	a1,20(s2)
    3a1c:	00090513          	mv	a0,s2
    3a20:	00c12623          	sw	a2,12(sp)
    3a24:	00b405b3          	add	a1,s0,a1
    3a28:	ffffe097          	auipc	ra,0xffffe
    3a2c:	304080e7          	jalr	772(ra) # 1d2c <fatfs_fat_read_sector>
    3a30:	0a050a63          	beqz	a0,3ae4 <fatfs_find_blank_cluster+0x10c>
    3a34:	03092783          	lw	a5,48(s2)
    3a38:	20852703          	lw	a4,520(a0)
    3a3c:	00c12603          	lw	a2,12(sp)
    3a40:	04079a63          	bnez	a5,3a94 <fatfs_find_blank_cluster+0xbc>
    3a44:	00841413          	slli	s0,s0,0x8
    3a48:	40848433          	sub	s0,s1,s0
    3a4c:	00141413          	slli	s0,s0,0x1
    3a50:	01041413          	slli	s0,s0,0x10
    3a54:	01045413          	srli	s0,s0,0x10
    3a58:	00870733          	add	a4,a4,s0
    3a5c:	00174783          	lbu	a5,1(a4)
    3a60:	00074703          	lbu	a4,0(a4)
    3a64:	00879793          	slli	a5,a5,0x8
    3a68:	00e787b3          	add	a5,a5,a4
    3a6c:	06079863          	bnez	a5,3adc <fatfs_find_blank_cluster+0x104>
    3a70:	00962023          	sw	s1,0(a2)
    3a74:	00100513          	li	a0,1
    3a78:	02c12083          	lw	ra,44(sp)
    3a7c:	02812403          	lw	s0,40(sp)
    3a80:	02412483          	lw	s1,36(sp)
    3a84:	02012903          	lw	s2,32(sp)
    3a88:	01c12983          	lw	s3,28(sp)
    3a8c:	03010113          	addi	sp,sp,48
    3a90:	00008067          	ret
    3a94:	00741413          	slli	s0,s0,0x7
    3a98:	40848433          	sub	s0,s1,s0
    3a9c:	00241413          	slli	s0,s0,0x2
    3aa0:	01041413          	slli	s0,s0,0x10
    3aa4:	01045413          	srli	s0,s0,0x10
    3aa8:	00870733          	add	a4,a4,s0
    3aac:	00374783          	lbu	a5,3(a4)
    3ab0:	00274683          	lbu	a3,2(a4)
    3ab4:	01879793          	slli	a5,a5,0x18
    3ab8:	01069693          	slli	a3,a3,0x10
    3abc:	00d787b3          	add	a5,a5,a3
    3ac0:	00074683          	lbu	a3,0(a4)
    3ac4:	00174703          	lbu	a4,1(a4)
    3ac8:	00d787b3          	add	a5,a5,a3
    3acc:	00871713          	slli	a4,a4,0x8
    3ad0:	00e787b3          	add	a5,a5,a4
    3ad4:	0137f7b3          	and	a5,a5,s3
    3ad8:	f95ff06f          	j	3a6c <fatfs_find_blank_cluster+0x94>
    3adc:	00148493          	addi	s1,s1,1
    3ae0:	f21ff06f          	j	3a00 <fatfs_find_blank_cluster+0x28>
    3ae4:	00000513          	li	a0,0
    3ae8:	f91ff06f          	j	3a78 <fatfs_find_blank_cluster+0xa0>

00003aec <fatfs_fat_set_cluster>:
    3aec:	03052783          	lw	a5,48(a0)
    3af0:	fe010113          	addi	sp,sp,-32
    3af4:	00812c23          	sw	s0,24(sp)
    3af8:	00912a23          	sw	s1,20(sp)
    3afc:	01212823          	sw	s2,16(sp)
    3b00:	00112e23          	sw	ra,28(sp)
    3b04:	00050913          	mv	s2,a0
    3b08:	00058413          	mv	s0,a1
    3b0c:	0085d493          	srli	s1,a1,0x8
    3b10:	00078463          	beqz	a5,3b18 <fatfs_fat_set_cluster+0x2c>
    3b14:	0075d493          	srli	s1,a1,0x7
    3b18:	01492583          	lw	a1,20(s2)
    3b1c:	00090513          	mv	a0,s2
    3b20:	00c12623          	sw	a2,12(sp)
    3b24:	00b485b3          	add	a1,s1,a1
    3b28:	ffffe097          	auipc	ra,0xffffe
    3b2c:	204080e7          	jalr	516(ra) # 1d2c <fatfs_fat_read_sector>
    3b30:	00050793          	mv	a5,a0
    3b34:	00000513          	li	a0,0
    3b38:	04078663          	beqz	a5,3b84 <fatfs_fat_set_cluster+0x98>
    3b3c:	03092683          	lw	a3,48(s2)
    3b40:	2087a703          	lw	a4,520(a5)
    3b44:	00c12603          	lw	a2,12(sp)
    3b48:	04069a63          	bnez	a3,3b9c <fatfs_fat_set_cluster+0xb0>
    3b4c:	00849493          	slli	s1,s1,0x8
    3b50:	40940433          	sub	s0,s0,s1
    3b54:	00141413          	slli	s0,s0,0x1
    3b58:	01041413          	slli	s0,s0,0x10
    3b5c:	01045413          	srli	s0,s0,0x10
    3b60:	00870733          	add	a4,a4,s0
    3b64:	00c70023          	sb	a2,0(a4)
    3b68:	2087a703          	lw	a4,520(a5)
    3b6c:	00865613          	srli	a2,a2,0x8
    3b70:	00870733          	add	a4,a4,s0
    3b74:	00c700a3          	sb	a2,1(a4)
    3b78:	00100713          	li	a4,1
    3b7c:	20e7a223          	sw	a4,516(a5)
    3b80:	00100513          	li	a0,1
    3b84:	01c12083          	lw	ra,28(sp)
    3b88:	01812403          	lw	s0,24(sp)
    3b8c:	01412483          	lw	s1,20(sp)
    3b90:	01012903          	lw	s2,16(sp)
    3b94:	02010113          	addi	sp,sp,32
    3b98:	00008067          	ret
    3b9c:	00749493          	slli	s1,s1,0x7
    3ba0:	40940433          	sub	s0,s0,s1
    3ba4:	00241413          	slli	s0,s0,0x2
    3ba8:	01041413          	slli	s0,s0,0x10
    3bac:	01045413          	srli	s0,s0,0x10
    3bb0:	00870733          	add	a4,a4,s0
    3bb4:	00c70023          	sb	a2,0(a4)
    3bb8:	2087a703          	lw	a4,520(a5)
    3bbc:	00865693          	srli	a3,a2,0x8
    3bc0:	00870733          	add	a4,a4,s0
    3bc4:	00d700a3          	sb	a3,1(a4)
    3bc8:	2087a703          	lw	a4,520(a5)
    3bcc:	01065693          	srli	a3,a2,0x10
    3bd0:	01865613          	srli	a2,a2,0x18
    3bd4:	00870733          	add	a4,a4,s0
    3bd8:	00d70123          	sb	a3,2(a4)
    3bdc:	2087a703          	lw	a4,520(a5)
    3be0:	00870733          	add	a4,a4,s0
    3be4:	00c701a3          	sb	a2,3(a4)
    3be8:	f91ff06f          	j	3b78 <fatfs_fat_set_cluster+0x8c>

00003bec <fatfs_free_cluster_chain>:
    3bec:	fe010113          	addi	sp,sp,-32
    3bf0:	00812c23          	sw	s0,24(sp)
    3bf4:	00912a23          	sw	s1,20(sp)
    3bf8:	00112e23          	sw	ra,28(sp)
    3bfc:	01212823          	sw	s2,16(sp)
    3c00:	00050493          	mv	s1,a0
    3c04:	ffd00413          	li	s0,-3
    3c08:	fff58793          	addi	a5,a1,-1
    3c0c:	02f47063          	bgeu	s0,a5,3c2c <fatfs_free_cluster_chain+0x40>
    3c10:	01c12083          	lw	ra,28(sp)
    3c14:	01812403          	lw	s0,24(sp)
    3c18:	01412483          	lw	s1,20(sp)
    3c1c:	01012903          	lw	s2,16(sp)
    3c20:	00100513          	li	a0,1
    3c24:	02010113          	addi	sp,sp,32
    3c28:	00008067          	ret
    3c2c:	00048513          	mv	a0,s1
    3c30:	00b12623          	sw	a1,12(sp)
    3c34:	fffff097          	auipc	ra,0xfffff
    3c38:	2b0080e7          	jalr	688(ra) # 2ee4 <fatfs_find_next_cluster>
    3c3c:	00c12583          	lw	a1,12(sp)
    3c40:	00050913          	mv	s2,a0
    3c44:	00000613          	li	a2,0
    3c48:	00048513          	mv	a0,s1
    3c4c:	00000097          	auipc	ra,0x0
    3c50:	ea0080e7          	jalr	-352(ra) # 3aec <fatfs_fat_set_cluster>
    3c54:	00090593          	mv	a1,s2
    3c58:	fb1ff06f          	j	3c08 <fatfs_free_cluster_chain+0x1c>

00003c5c <fatfs_fat_add_cluster_to_chain>:
    3c5c:	fd010113          	addi	sp,sp,-48
    3c60:	02912223          	sw	s1,36(sp)
    3c64:	02112623          	sw	ra,44(sp)
    3c68:	02812423          	sw	s0,40(sp)
    3c6c:	03212023          	sw	s2,32(sp)
    3c70:	01312e23          	sw	s3,28(sp)
    3c74:	fff00493          	li	s1,-1
    3c78:	02959263          	bne	a1,s1,3c9c <fatfs_fat_add_cluster_to_chain+0x40>
    3c7c:	00000513          	li	a0,0
    3c80:	02c12083          	lw	ra,44(sp)
    3c84:	02812403          	lw	s0,40(sp)
    3c88:	02412483          	lw	s1,36(sp)
    3c8c:	02012903          	lw	s2,32(sp)
    3c90:	01c12983          	lw	s3,28(sp)
    3c94:	03010113          	addi	sp,sp,48
    3c98:	00008067          	ret
    3c9c:	00050913          	mv	s2,a0
    3ca0:	00058413          	mv	s0,a1
    3ca4:	00060993          	mv	s3,a2
    3ca8:	00040593          	mv	a1,s0
    3cac:	00090513          	mv	a0,s2
    3cb0:	00812623          	sw	s0,12(sp)
    3cb4:	fffff097          	auipc	ra,0xfffff
    3cb8:	230080e7          	jalr	560(ra) # 2ee4 <fatfs_find_next_cluster>
    3cbc:	00050413          	mv	s0,a0
    3cc0:	fa050ee3          	beqz	a0,3c7c <fatfs_fat_add_cluster_to_chain+0x20>
    3cc4:	00c12583          	lw	a1,12(sp)
    3cc8:	fe9510e3          	bne	a0,s1,3ca8 <fatfs_fat_add_cluster_to_chain+0x4c>
    3ccc:	00098613          	mv	a2,s3
    3cd0:	00090513          	mv	a0,s2
    3cd4:	00000097          	auipc	ra,0x0
    3cd8:	e18080e7          	jalr	-488(ra) # 3aec <fatfs_fat_set_cluster>
    3cdc:	00040613          	mv	a2,s0
    3ce0:	00098593          	mv	a1,s3
    3ce4:	00090513          	mv	a0,s2
    3ce8:	00000097          	auipc	ra,0x0
    3cec:	e04080e7          	jalr	-508(ra) # 3aec <fatfs_fat_set_cluster>
    3cf0:	00100513          	li	a0,1
    3cf4:	f8dff06f          	j	3c80 <fatfs_fat_add_cluster_to_chain+0x24>

00003cf8 <fatfs_add_free_space>:
    3cf8:	02452783          	lw	a5,36(a0)
    3cfc:	fd010113          	addi	sp,sp,-48
    3d00:	02812423          	sw	s0,40(sp)
    3d04:	01312e23          	sw	s3,28(sp)
    3d08:	01412c23          	sw	s4,24(sp)
    3d0c:	0005a983          	lw	s3,0(a1)
    3d10:	01512a23          	sw	s5,20(sp)
    3d14:	00058a13          	mv	s4,a1
    3d18:	02112623          	sw	ra,44(sp)
    3d1c:	02912223          	sw	s1,36(sp)
    3d20:	03212023          	sw	s2,32(sp)
    3d24:	fff00593          	li	a1,-1
    3d28:	00050413          	mv	s0,a0
    3d2c:	00060a93          	mv	s5,a2
    3d30:	00b78663          	beq	a5,a1,3d3c <fatfs_add_free_space+0x44>
    3d34:	00000097          	auipc	ra,0x0
    3d38:	bf4080e7          	jalr	-1036(ra) # 3928 <fatfs_set_fs_info_next_free_cluster>
    3d3c:	00000493          	li	s1,0
    3d40:	03549663          	bne	s1,s5,3d6c <fatfs_add_free_space+0x74>
    3d44:	00100513          	li	a0,1
    3d48:	02c12083          	lw	ra,44(sp)
    3d4c:	02812403          	lw	s0,40(sp)
    3d50:	02412483          	lw	s1,36(sp)
    3d54:	02012903          	lw	s2,32(sp)
    3d58:	01c12983          	lw	s3,28(sp)
    3d5c:	01812a03          	lw	s4,24(sp)
    3d60:	01412a83          	lw	s5,20(sp)
    3d64:	03010113          	addi	sp,sp,48
    3d68:	00008067          	ret
    3d6c:	00842583          	lw	a1,8(s0)
    3d70:	00c10613          	addi	a2,sp,12
    3d74:	00040513          	mv	a0,s0
    3d78:	00000097          	auipc	ra,0x0
    3d7c:	c60080e7          	jalr	-928(ra) # 39d8 <fatfs_find_blank_cluster>
    3d80:	fc0504e3          	beqz	a0,3d48 <fatfs_add_free_space+0x50>
    3d84:	00c12903          	lw	s2,12(sp)
    3d88:	00098593          	mv	a1,s3
    3d8c:	00040513          	mv	a0,s0
    3d90:	00090613          	mv	a2,s2
    3d94:	00000097          	auipc	ra,0x0
    3d98:	d58080e7          	jalr	-680(ra) # 3aec <fatfs_fat_set_cluster>
    3d9c:	fff00613          	li	a2,-1
    3da0:	00090593          	mv	a1,s2
    3da4:	00040513          	mv	a0,s0
    3da8:	00000097          	auipc	ra,0x0
    3dac:	d44080e7          	jalr	-700(ra) # 3aec <fatfs_fat_set_cluster>
    3db0:	00049463          	bnez	s1,3db8 <fatfs_add_free_space+0xc0>
    3db4:	012a2023          	sw	s2,0(s4)
    3db8:	00148493          	addi	s1,s1,1
    3dbc:	00090993          	mv	s3,s2
    3dc0:	f81ff06f          	j	3d40 <fatfs_add_free_space+0x48>

00003dc4 <_write_sectors>:
    3dc4:	fb010113          	addi	sp,sp,-80
    3dc8:	03512a23          	sw	s5,52(sp)
    3dcc:	00009ab7          	lui	s5,0x9
    3dd0:	04112623          	sw	ra,76(sp)
    3dd4:	04812423          	sw	s0,72(sp)
    3dd8:	04912223          	sw	s1,68(sp)
    3ddc:	03412c23          	sw	s4,56(sp)
    3de0:	03612823          	sw	s6,48(sp)
    3de4:	03712623          	sw	s7,44(sp)
    3de8:	03812423          	sw	s8,40(sp)
    3dec:	03912223          	sw	s9,36(sp)
    3df0:	03a12023          	sw	s10,32(sp)
    3df4:	05212023          	sw	s2,64(sp)
    3df8:	03312e23          	sw	s3,60(sp)
    3dfc:	e50a8b93          	addi	s7,s5,-432 # 8e50 <_fs>
    3e00:	000bc983          	lbu	s3,0(s7)
    3e04:	00058b13          	mv	s6,a1
    3e08:	fff00793          	li	a5,-1
    3e0c:	00098593          	mv	a1,s3
    3e10:	00050493          	mv	s1,a0
    3e14:	000b0513          	mv	a0,s6
    3e18:	00068c13          	mv	s8,a3
    3e1c:	00f12e23          	sw	a5,28(sp)
    3e20:	00060d13          	mv	s10,a2
    3e24:	ffffd097          	auipc	ra,0xffffd
    3e28:	4dc080e7          	jalr	1244(ra) # 1300 <__udivsi3>
    3e2c:	00050a13          	mv	s4,a0
    3e30:	00098593          	mv	a1,s3
    3e34:	000b0513          	mv	a0,s6
    3e38:	ffffd097          	auipc	ra,0xffffd
    3e3c:	510080e7          	jalr	1296(ra) # 1348 <__umodsi3>
    3e40:	00ac07b3          	add	a5,s8,a0
    3e44:	00050c93          	mv	s9,a0
    3e48:	000c0413          	mv	s0,s8
    3e4c:	00f9fe63          	bgeu	s3,a5,3e68 <_write_sectors+0xa4>
    3e50:	000a0593          	mv	a1,s4
    3e54:	00098513          	mv	a0,s3
    3e58:	ffffe097          	auipc	ra,0xffffe
    3e5c:	d1c080e7          	jalr	-740(ra) # 1b74 <__mulsi3>
    3e60:	416987b3          	sub	a5,s3,s6
    3e64:	00f50433          	add	s0,a0,a5
    3e68:	2284a903          	lw	s2,552(s1)
    3e6c:	03491a63          	bne	s2,s4,3ea0 <_write_sectors+0xdc>
    3e70:	22c4a583          	lw	a1,556(s1)
    3e74:	e50a8513          	addi	a0,s5,-432
    3e78:	ffffe097          	auipc	ra,0xffffe
    3e7c:	060080e7          	jalr	96(ra) # 1ed8 <fatfs_lba_of_cluster>
    3e80:	019505b3          	add	a1,a0,s9
    3e84:	00040693          	mv	a3,s0
    3e88:	000d0613          	mv	a2,s10
    3e8c:	e50a8513          	addi	a0,s5,-432
    3e90:	ffffe097          	auipc	ra,0xffffe
    3e94:	0ac080e7          	jalr	172(ra) # 1f3c <fatfs_sector_write>
    3e98:	04050a63          	beqz	a0,3eec <_write_sectors+0x128>
    3e9c:	0540006f          	j	3ef0 <_write_sectors+0x12c>
    3ea0:	093b6663          	bltu	s6,s3,3f2c <_write_sectors+0x168>
    3ea4:	00190793          	addi	a5,s2,1
    3ea8:	09479263          	bne	a5,s4,3f2c <_write_sectors+0x168>
    3eac:	22c4a583          	lw	a1,556(s1)
    3eb0:	fff00b13          	li	s6,-1
    3eb4:	09496263          	bltu	s2,s4,3f38 <_write_sectors+0x174>
    3eb8:	fff00793          	li	a5,-1
    3ebc:	0af59463          	bne	a1,a5,3f64 <_write_sectors+0x1a0>
    3ec0:	000bc583          	lbu	a1,0(s7)
    3ec4:	fff58513          	addi	a0,a1,-1
    3ec8:	01850533          	add	a0,a0,s8
    3ecc:	ffffd097          	auipc	ra,0xffffd
    3ed0:	434080e7          	jalr	1076(ra) # 1300 <__udivsi3>
    3ed4:	00050613          	mv	a2,a0
    3ed8:	01c10593          	addi	a1,sp,28
    3edc:	000b8513          	mv	a0,s7
    3ee0:	00000097          	auipc	ra,0x0
    3ee4:	e18080e7          	jalr	-488(ra) # 3cf8 <fatfs_add_free_space>
    3ee8:	06051c63          	bnez	a0,3f60 <_write_sectors+0x19c>
    3eec:	00000413          	li	s0,0
    3ef0:	04c12083          	lw	ra,76(sp)
    3ef4:	00040513          	mv	a0,s0
    3ef8:	04812403          	lw	s0,72(sp)
    3efc:	04412483          	lw	s1,68(sp)
    3f00:	04012903          	lw	s2,64(sp)
    3f04:	03c12983          	lw	s3,60(sp)
    3f08:	03812a03          	lw	s4,56(sp)
    3f0c:	03412a83          	lw	s5,52(sp)
    3f10:	03012b03          	lw	s6,48(sp)
    3f14:	02c12b83          	lw	s7,44(sp)
    3f18:	02812c03          	lw	s8,40(sp)
    3f1c:	02412c83          	lw	s9,36(sp)
    3f20:	02012d03          	lw	s10,32(sp)
    3f24:	05010113          	addi	sp,sp,80
    3f28:	00008067          	ret
    3f2c:	0044a583          	lw	a1,4(s1)
    3f30:	00000913          	li	s2,0
    3f34:	f7dff06f          	j	3eb0 <_write_sectors+0xec>
    3f38:	e50a8513          	addi	a0,s5,-432
    3f3c:	00b12623          	sw	a1,12(sp)
    3f40:	fffff097          	auipc	ra,0xfffff
    3f44:	fa4080e7          	jalr	-92(ra) # 2ee4 <fatfs_find_next_cluster>
    3f48:	00c12583          	lw	a1,12(sp)
    3f4c:	00b12e23          	sw	a1,28(sp)
    3f50:	f76508e3          	beq	a0,s6,3ec0 <_write_sectors+0xfc>
    3f54:	00190913          	addi	s2,s2,1
    3f58:	00050593          	mv	a1,a0
    3f5c:	f59ff06f          	j	3eb4 <_write_sectors+0xf0>
    3f60:	01c12583          	lw	a1,28(sp)
    3f64:	22b4a623          	sw	a1,556(s1)
    3f68:	2344a423          	sw	s4,552(s1)
    3f6c:	f09ff06f          	j	3e74 <_write_sectors+0xb0>

00003f70 <fl_fflush>:
    3f70:	000057b7          	lui	a5,0x5
    3f74:	e4c7a783          	lw	a5,-436(a5) # 4e4c <_filelib_init>
    3f78:	ff010113          	addi	sp,sp,-16
    3f7c:	00812423          	sw	s0,8(sp)
    3f80:	00112623          	sw	ra,12(sp)
    3f84:	00912223          	sw	s1,4(sp)
    3f88:	00050413          	mv	s0,a0
    3f8c:	00079663          	bnez	a5,3f98 <fl_fflush+0x28>
    3f90:	ffffe097          	auipc	ra,0xffffe
    3f94:	078080e7          	jalr	120(ra) # 2008 <fl_init>
    3f98:	04040663          	beqz	s0,3fe4 <fl_fflush+0x74>
    3f9c:	000094b7          	lui	s1,0x9
    3fa0:	e5048493          	addi	s1,s1,-432 # 8e50 <_fs>
    3fa4:	03c4a783          	lw	a5,60(s1)
    3fa8:	00078463          	beqz	a5,3fb0 <fl_fflush+0x40>
    3fac:	000780e7          	jalr	a5
    3fb0:	43442783          	lw	a5,1076(s0)
    3fb4:	02078263          	beqz	a5,3fd8 <fl_fflush+0x68>
    3fb8:	43042583          	lw	a1,1072(s0)
    3fbc:	00100693          	li	a3,1
    3fc0:	23040613          	addi	a2,s0,560
    3fc4:	00040513          	mv	a0,s0
    3fc8:	00000097          	auipc	ra,0x0
    3fcc:	dfc080e7          	jalr	-516(ra) # 3dc4 <_write_sectors>
    3fd0:	00050463          	beqz	a0,3fd8 <fl_fflush+0x68>
    3fd4:	42042a23          	sw	zero,1076(s0)
    3fd8:	0404a783          	lw	a5,64(s1)
    3fdc:	00078463          	beqz	a5,3fe4 <fl_fflush+0x74>
    3fe0:	000780e7          	jalr	a5
    3fe4:	00c12083          	lw	ra,12(sp)
    3fe8:	00812403          	lw	s0,8(sp)
    3fec:	00412483          	lw	s1,4(sp)
    3ff0:	00000513          	li	a0,0
    3ff4:	01010113          	addi	sp,sp,16
    3ff8:	00008067          	ret

00003ffc <fl_fclose>:
    3ffc:	000057b7          	lui	a5,0x5
    4000:	e4c7a783          	lw	a5,-436(a5) # 4e4c <_filelib_init>
    4004:	ff010113          	addi	sp,sp,-16
    4008:	00812423          	sw	s0,8(sp)
    400c:	00112623          	sw	ra,12(sp)
    4010:	00912223          	sw	s1,4(sp)
    4014:	01212023          	sw	s2,0(sp)
    4018:	00050413          	mv	s0,a0
    401c:	00079663          	bnez	a5,4028 <fl_fclose+0x2c>
    4020:	ffffe097          	auipc	ra,0xffffe
    4024:	fe8080e7          	jalr	-24(ra) # 2008 <fl_init>
    4028:	08040c63          	beqz	s0,40c0 <fl_fclose+0xc4>
    402c:	000094b7          	lui	s1,0x9
    4030:	e5048913          	addi	s2,s1,-432 # 8e50 <_fs>
    4034:	03c92783          	lw	a5,60(s2)
    4038:	00078463          	beqz	a5,4040 <fl_fclose+0x44>
    403c:	000780e7          	jalr	a5
    4040:	00040513          	mv	a0,s0
    4044:	00000097          	auipc	ra,0x0
    4048:	f2c080e7          	jalr	-212(ra) # 3f70 <fl_fflush>
    404c:	01042783          	lw	a5,16(s0)
    4050:	00078e63          	beqz	a5,406c <fl_fclose+0x70>
    4054:	00c42683          	lw	a3,12(s0)
    4058:	00042583          	lw	a1,0(s0)
    405c:	21c40613          	addi	a2,s0,540
    4060:	e5048513          	addi	a0,s1,-432
    4064:	fffff097          	auipc	ra,0xfffff
    4068:	610080e7          	jalr	1552(ra) # 3674 <fatfs_update_file_length>
    406c:	fff00793          	li	a5,-1
    4070:	42f42823          	sw	a5,1072(s0)
    4074:	00040513          	mv	a0,s0
    4078:	00042423          	sw	zero,8(s0)
    407c:	00042623          	sw	zero,12(s0)
    4080:	00042223          	sw	zero,4(s0)
    4084:	42042a23          	sw	zero,1076(s0)
    4088:	00042823          	sw	zero,16(s0)
    408c:	ffffe097          	auipc	ra,0xffffe
    4090:	e04080e7          	jalr	-508(ra) # 1e90 <_free_file>
    4094:	e5048513          	addi	a0,s1,-432
    4098:	fffff097          	auipc	ra,0xfffff
    409c:	df4080e7          	jalr	-524(ra) # 2e8c <fatfs_fat_purge>
    40a0:	04092783          	lw	a5,64(s2)
    40a4:	00078e63          	beqz	a5,40c0 <fl_fclose+0xc4>
    40a8:	00812403          	lw	s0,8(sp)
    40ac:	00c12083          	lw	ra,12(sp)
    40b0:	00412483          	lw	s1,4(sp)
    40b4:	00012903          	lw	s2,0(sp)
    40b8:	01010113          	addi	sp,sp,16
    40bc:	00078067          	jr	a5
    40c0:	00c12083          	lw	ra,12(sp)
    40c4:	00812403          	lw	s0,8(sp)
    40c8:	00412483          	lw	s1,4(sp)
    40cc:	00012903          	lw	s2,0(sp)
    40d0:	01010113          	addi	sp,sp,16
    40d4:	00008067          	ret

000040d8 <fl_fread>:
    40d8:	000057b7          	lui	a5,0x5
    40dc:	e4c7a783          	lw	a5,-436(a5) # 4e4c <_filelib_init>
    40e0:	fc010113          	addi	sp,sp,-64
    40e4:	02812c23          	sw	s0,56(sp)
    40e8:	03512223          	sw	s5,36(sp)
    40ec:	02112e23          	sw	ra,60(sp)
    40f0:	02912a23          	sw	s1,52(sp)
    40f4:	03212823          	sw	s2,48(sp)
    40f8:	03312623          	sw	s3,44(sp)
    40fc:	03412423          	sw	s4,40(sp)
    4100:	03612023          	sw	s6,32(sp)
    4104:	01712e23          	sw	s7,28(sp)
    4108:	01812c23          	sw	s8,24(sp)
    410c:	01912a23          	sw	s9,20(sp)
    4110:	00050a93          	mv	s5,a0
    4114:	00068413          	mv	s0,a3
    4118:	00058513          	mv	a0,a1
    411c:	00079e63          	bnez	a5,4138 <fl_fread+0x60>
    4120:	00c12623          	sw	a2,12(sp)
    4124:	00b12423          	sw	a1,8(sp)
    4128:	ffffe097          	auipc	ra,0xffffe
    412c:	ee0080e7          	jalr	-288(ra) # 2008 <fl_init>
    4130:	00c12603          	lw	a2,12(sp)
    4134:	00812503          	lw	a0,8(sp)
    4138:	14040e63          	beqz	s0,4294 <fl_fread+0x1bc>
    413c:	140a8c63          	beqz	s5,4294 <fl_fread+0x1bc>
    4140:	43844783          	lbu	a5,1080(s0)
    4144:	fff00493          	li	s1,-1
    4148:	0017f793          	andi	a5,a5,1
    414c:	04078863          	beqz	a5,419c <fl_fread+0xc4>
    4150:	00060593          	mv	a1,a2
    4154:	ffffe097          	auipc	ra,0xffffe
    4158:	a20080e7          	jalr	-1504(ra) # 1b74 <__mulsi3>
    415c:	00050493          	mv	s1,a0
    4160:	02050e63          	beqz	a0,419c <fl_fread+0xc4>
    4164:	00842583          	lw	a1,8(s0)
    4168:	00c42783          	lw	a5,12(s0)
    416c:	12f5f463          	bgeu	a1,a5,4294 <fl_fread+0x1bc>
    4170:	00b50733          	add	a4,a0,a1
    4174:	00e7f463          	bgeu	a5,a4,417c <fl_fread+0xa4>
    4178:	40b784b3          	sub	s1,a5,a1
    417c:	0095da13          	srli	s4,a1,0x9
    4180:	1ff5f913          	andi	s2,a1,511
    4184:	00000993          	li	s3,0
    4188:	23040b13          	addi	s6,s0,560
    418c:	20000b93          	li	s7,512
    4190:	1ff00c13          	li	s8,511
    4194:	0499c063          	blt	s3,s1,41d4 <fl_fread+0xfc>
    4198:	00098493          	mv	s1,s3
    419c:	03c12083          	lw	ra,60(sp)
    41a0:	03812403          	lw	s0,56(sp)
    41a4:	03012903          	lw	s2,48(sp)
    41a8:	02c12983          	lw	s3,44(sp)
    41ac:	02812a03          	lw	s4,40(sp)
    41b0:	02412a83          	lw	s5,36(sp)
    41b4:	02012b03          	lw	s6,32(sp)
    41b8:	01c12b83          	lw	s7,28(sp)
    41bc:	01812c03          	lw	s8,24(sp)
    41c0:	01412c83          	lw	s9,20(sp)
    41c4:	00048513          	mv	a0,s1
    41c8:	03412483          	lw	s1,52(sp)
    41cc:	04010113          	addi	sp,sp,64
    41d0:	00008067          	ret
    41d4:	04091663          	bnez	s2,4220 <fl_fread+0x148>
    41d8:	413486b3          	sub	a3,s1,s3
    41dc:	04dc5263          	bge	s8,a3,4220 <fl_fread+0x148>
    41e0:	4096d693          	srai	a3,a3,0x9
    41e4:	013a8633          	add	a2,s5,s3
    41e8:	000a0593          	mv	a1,s4
    41ec:	00040513          	mv	a0,s0
    41f0:	fffff097          	auipc	ra,0xfffff
    41f4:	5ec080e7          	jalr	1516(ra) # 37dc <_read_sectors>
    41f8:	fa0500e3          	beqz	a0,4198 <fl_fread+0xc0>
    41fc:	00951c93          	slli	s9,a0,0x9
    4200:	000c8613          	mv	a2,s9
    4204:	00aa0a33          	add	s4,s4,a0
    4208:	00842783          	lw	a5,8(s0)
    420c:	00c989b3          	add	s3,s3,a2
    4210:	00000913          	li	s2,0
    4214:	019787b3          	add	a5,a5,s9
    4218:	00f42423          	sw	a5,8(s0)
    421c:	f79ff06f          	j	4194 <fl_fread+0xbc>
    4220:	43042783          	lw	a5,1072(s0)
    4224:	03478e63          	beq	a5,s4,4260 <fl_fread+0x188>
    4228:	43442783          	lw	a5,1076(s0)
    422c:	00078863          	beqz	a5,423c <fl_fread+0x164>
    4230:	00040513          	mv	a0,s0
    4234:	00000097          	auipc	ra,0x0
    4238:	d3c080e7          	jalr	-708(ra) # 3f70 <fl_fflush>
    423c:	00100693          	li	a3,1
    4240:	000b0613          	mv	a2,s6
    4244:	000a0593          	mv	a1,s4
    4248:	00040513          	mv	a0,s0
    424c:	fffff097          	auipc	ra,0xfffff
    4250:	590080e7          	jalr	1424(ra) # 37dc <_read_sectors>
    4254:	f40502e3          	beqz	a0,4198 <fl_fread+0xc0>
    4258:	43442823          	sw	s4,1072(s0)
    425c:	42042a23          	sw	zero,1076(s0)
    4260:	412b87b3          	sub	a5,s7,s2
    4264:	41348633          	sub	a2,s1,s3
    4268:	00c7d463          	bge	a5,a2,4270 <fl_fread+0x198>
    426c:	00078613          	mv	a2,a5
    4270:	012b05b3          	add	a1,s6,s2
    4274:	013a8533          	add	a0,s5,s3
    4278:	00060c93          	mv	s9,a2
    427c:	00c12423          	sw	a2,8(sp)
    4280:	ffffd097          	auipc	ra,0xffffd
    4284:	148080e7          	jalr	328(ra) # 13c8 <memcpy>
    4288:	00812603          	lw	a2,8(sp)
    428c:	001a0a13          	addi	s4,s4,1
    4290:	f79ff06f          	j	4208 <fl_fread+0x130>
    4294:	fff00493          	li	s1,-1
    4298:	f05ff06f          	j	419c <fl_fread+0xc4>

0000429c <fatfs_allocate_free_space>:
    429c:	fd010113          	addi	sp,sp,-48
    42a0:	02112623          	sw	ra,44(sp)
    42a4:	02812423          	sw	s0,40(sp)
    42a8:	02912223          	sw	s1,36(sp)
    42ac:	03212023          	sw	s2,32(sp)
    42b0:	01312e23          	sw	s3,28(sp)
    42b4:	01412c23          	sw	s4,24(sp)
    42b8:	01512a23          	sw	s5,20(sp)
    42bc:	02069863          	bnez	a3,42ec <fatfs_allocate_free_space+0x50>
    42c0:	00000413          	li	s0,0
    42c4:	02c12083          	lw	ra,44(sp)
    42c8:	00040513          	mv	a0,s0
    42cc:	02812403          	lw	s0,40(sp)
    42d0:	02412483          	lw	s1,36(sp)
    42d4:	02012903          	lw	s2,32(sp)
    42d8:	01c12983          	lw	s3,28(sp)
    42dc:	01812a03          	lw	s4,24(sp)
    42e0:	01412a83          	lw	s5,20(sp)
    42e4:	03010113          	addi	sp,sp,48
    42e8:	00008067          	ret
    42ec:	02452783          	lw	a5,36(a0)
    42f0:	00058a13          	mv	s4,a1
    42f4:	fff00593          	li	a1,-1
    42f8:	00050493          	mv	s1,a0
    42fc:	00068913          	mv	s2,a3
    4300:	00060993          	mv	s3,a2
    4304:	00b78663          	beq	a5,a1,4310 <fatfs_allocate_free_space+0x74>
    4308:	fffff097          	auipc	ra,0xfffff
    430c:	620080e7          	jalr	1568(ra) # 3928 <fatfs_set_fs_info_next_free_cluster>
    4310:	0004c783          	lbu	a5,0(s1)
    4314:	00090513          	mv	a0,s2
    4318:	00979a93          	slli	s5,a5,0x9
    431c:	000a8593          	mv	a1,s5
    4320:	ffffd097          	auipc	ra,0xffffd
    4324:	fe0080e7          	jalr	-32(ra) # 1300 <__udivsi3>
    4328:	00050413          	mv	s0,a0
    432c:	00050593          	mv	a1,a0
    4330:	000a8513          	mv	a0,s5
    4334:	ffffe097          	auipc	ra,0xffffe
    4338:	840080e7          	jalr	-1984(ra) # 1b74 <__mulsi3>
    433c:	41250533          	sub	a0,a0,s2
    4340:	00a03533          	snez	a0,a0
    4344:	00a40933          	add	s2,s0,a0
    4348:	040a0463          	beqz	s4,4390 <fatfs_allocate_free_space+0xf4>
    434c:	0084a583          	lw	a1,8(s1)
    4350:	00c10613          	addi	a2,sp,12
    4354:	00048513          	mv	a0,s1
    4358:	fffff097          	auipc	ra,0xfffff
    435c:	680080e7          	jalr	1664(ra) # 39d8 <fatfs_find_blank_cluster>
    4360:	00050413          	mv	s0,a0
    4364:	f4050ee3          	beqz	a0,42c0 <fatfs_allocate_free_space+0x24>
    4368:	00100793          	li	a5,1
    436c:	02f91663          	bne	s2,a5,4398 <fatfs_allocate_free_space+0xfc>
    4370:	00c12903          	lw	s2,12(sp)
    4374:	fff00613          	li	a2,-1
    4378:	00048513          	mv	a0,s1
    437c:	00090593          	mv	a1,s2
    4380:	fffff097          	auipc	ra,0xfffff
    4384:	76c080e7          	jalr	1900(ra) # 3aec <fatfs_fat_set_cluster>
    4388:	0129a023          	sw	s2,0(s3)
    438c:	f39ff06f          	j	42c4 <fatfs_allocate_free_space+0x28>
    4390:	0009a783          	lw	a5,0(s3)
    4394:	00f12623          	sw	a5,12(sp)
    4398:	00090613          	mv	a2,s2
    439c:	00c10593          	addi	a1,sp,12
    43a0:	00048513          	mv	a0,s1
    43a4:	00000097          	auipc	ra,0x0
    43a8:	954080e7          	jalr	-1708(ra) # 3cf8 <fatfs_add_free_space>
    43ac:	00050413          	mv	s0,a0
    43b0:	f15ff06f          	j	42c4 <fatfs_allocate_free_space+0x28>

000043b4 <fatfs_add_file_entry>:
    43b4:	03852883          	lw	a7,56(a0)
    43b8:	30088e63          	beqz	a7,46d4 <fatfs_add_file_entry+0x320>
    43bc:	f8010113          	addi	sp,sp,-128
    43c0:	06812c23          	sw	s0,120(sp)
    43c4:	00050413          	mv	s0,a0
    43c8:	00060513          	mv	a0,a2
    43cc:	06912a23          	sw	s1,116(sp)
    43d0:	07512223          	sw	s5,100(sp)
    43d4:	00f12c23          	sw	a5,24(sp)
    43d8:	00e12a23          	sw	a4,20(sp)
    43dc:	06112e23          	sw	ra,124(sp)
    43e0:	07212823          	sw	s2,112(sp)
    43e4:	07312623          	sw	s3,108(sp)
    43e8:	07412423          	sw	s4,104(sp)
    43ec:	07612023          	sw	s6,96(sp)
    43f0:	05712e23          	sw	s7,92(sp)
    43f4:	05812c23          	sw	s8,88(sp)
    43f8:	05912a23          	sw	s9,84(sp)
    43fc:	05a12823          	sw	s10,80(sp)
    4400:	05b12623          	sw	s11,76(sp)
    4404:	01012e23          	sw	a6,28(sp)
    4408:	00068a93          	mv	s5,a3
    440c:	00c12823          	sw	a2,16(sp)
    4410:	00b12423          	sw	a1,8(sp)
    4414:	ffffe097          	auipc	ra,0xffffe
    4418:	e3c080e7          	jalr	-452(ra) # 2250 <fatfs_lfn_entries_required>
    441c:	00150713          	addi	a4,a0,1
    4420:	00100793          	li	a5,1
    4424:	00050493          	mv	s1,a0
    4428:	2ae7f263          	bgeu	a5,a4,46cc <fatfs_add_file_entry+0x318>
    442c:	00000a13          	li	s4,0
    4430:	00000993          	li	s3,0
    4434:	00000913          	li	s2,0
    4438:	00000c93          	li	s9,0
    443c:	00000b13          	li	s6,0
    4440:	01000c13          	li	s8,16
    4444:	00812583          	lw	a1,8(sp)
    4448:	00000693          	li	a3,0
    444c:	000b0613          	mv	a2,s6
    4450:	00040513          	mv	a0,s0
    4454:	000b0b93          	mv	s7,s6
    4458:	fffff097          	auipc	ra,0xfffff
    445c:	b94080e7          	jalr	-1132(ra) # 2fec <fatfs_sector_reader>
    4460:	18050463          	beqz	a0,45e8 <fatfs_add_file_entry+0x234>
    4464:	001b0b13          	addi	s6,s6,1
    4468:	04440793          	addi	a5,s0,68
    446c:	000c8d13          	mv	s10,s9
    4470:	00000d93          	li	s11,0
    4474:	00078513          	mv	a0,a5
    4478:	00f12623          	sw	a5,12(sp)
    447c:	ffffe097          	auipc	ra,0xffffe
    4480:	cfc080e7          	jalr	-772(ra) # 2178 <fatfs_entry_lfn_text>
    4484:	00c12783          	lw	a5,12(sp)
    4488:	00050c93          	mv	s9,a0
    448c:	02050c63          	beqz	a0,44c4 <fatfs_add_file_entry+0x110>
    4490:	020d0463          	beqz	s10,44b8 <fatfs_add_file_entry+0x104>
    4494:	00090c93          	mv	s9,s2
    4498:	000c8913          	mv	s2,s9
    449c:	001d0c93          	addi	s9,s10,1
    44a0:	001d8d93          	addi	s11,s11,1
    44a4:	0ffdfd93          	zext.b	s11,s11
    44a8:	02078793          	addi	a5,a5,32
    44ac:	f98d8ce3          	beq	s11,s8,4444 <fatfs_add_file_entry+0x90>
    44b0:	000c8d13          	mv	s10,s9
    44b4:	fc1ff06f          	j	4474 <fatfs_add_file_entry+0xc0>
    44b8:	000d8a13          	mv	s4,s11
    44bc:	000b8993          	mv	s3,s7
    44c0:	fd9ff06f          	j	4498 <fatfs_add_file_entry+0xe4>
    44c4:	0007c683          	lbu	a3,0(a5)
    44c8:	0e500713          	li	a4,229
    44cc:	10e69863          	bne	a3,a4,45dc <fatfs_add_file_entry+0x228>
    44d0:	000d1863          	bnez	s10,44e0 <fatfs_add_file_entry+0x12c>
    44d4:	000d8a13          	mv	s4,s11
    44d8:	000b8993          	mv	s3,s7
    44dc:	00100913          	li	s2,1
    44e0:	fa9d4ee3          	blt	s10,s1,449c <fatfs_add_file_entry+0xe8>
    44e4:	00ba8693          	addi	a3,s5,11
    44e8:	000a8713          	mv	a4,s5
    44ec:	00000913          	li	s2,0
    44f0:	00074603          	lbu	a2,0(a4)
    44f4:	00195793          	srli	a5,s2,0x1
    44f8:	00791913          	slli	s2,s2,0x7
    44fc:	012787b3          	add	a5,a5,s2
    4500:	00170713          	addi	a4,a4,1
    4504:	00c787b3          	add	a5,a5,a2
    4508:	0ff7f913          	zext.b	s2,a5
    450c:	fed712e3          	bne	a4,a3,44f0 <fatfs_add_file_entry+0x13c>
    4510:	00098b13          	mv	s6,s3
    4514:	00000d13          	li	s10,0
    4518:	01000b93          	li	s7,16
    451c:	00812583          	lw	a1,8(sp)
    4520:	00000693          	li	a3,0
    4524:	000b0613          	mv	a2,s6
    4528:	00040513          	mv	a0,s0
    452c:	fffff097          	auipc	ra,0xfffff
    4530:	ac0080e7          	jalr	-1344(ra) # 2fec <fatfs_sector_reader>
    4534:	18050c63          	beqz	a0,46cc <fatfs_add_file_entry+0x318>
    4538:	04440c93          	addi	s9,s0,68
    453c:	413b0db3          	sub	s11,s6,s3
    4540:	00000793          	li	a5,0
    4544:	00000c13          	li	s8,0
    4548:	01912623          	sw	s9,12(sp)
    454c:	000d1663          	bnez	s10,4558 <fatfs_add_file_entry+0x1a4>
    4550:	154c1863          	bne	s8,s4,46a0 <fatfs_add_file_entry+0x2ec>
    4554:	140d9663          	bnez	s11,46a0 <fatfs_add_file_entry+0x2ec>
    4558:	12049263          	bnez	s1,467c <fatfs_add_file_entry+0x2c8>
    455c:	01c12703          	lw	a4,28(sp)
    4560:	01412603          	lw	a2,20(sp)
    4564:	01812583          	lw	a1,24(sp)
    4568:	02010693          	addi	a3,sp,32
    456c:	000a8513          	mv	a0,s5
    4570:	ffffe097          	auipc	ra,0xffffe
    4574:	e24080e7          	jalr	-476(ra) # 2394 <fatfs_sfn_create_entry>
    4578:	02000613          	li	a2,32
    457c:	00c105b3          	add	a1,sp,a2
    4580:	000c8513          	mv	a0,s9
    4584:	ffffd097          	auipc	ra,0xffffd
    4588:	e44080e7          	jalr	-444(ra) # 13c8 <memcpy>
    458c:	03842783          	lw	a5,56(s0)
    4590:	00c12583          	lw	a1,12(sp)
    4594:	24442503          	lw	a0,580(s0)
    4598:	00100613          	li	a2,1
    459c:	000780e7          	jalr	a5
    45a0:	07c12083          	lw	ra,124(sp)
    45a4:	07812403          	lw	s0,120(sp)
    45a8:	07412483          	lw	s1,116(sp)
    45ac:	07012903          	lw	s2,112(sp)
    45b0:	06c12983          	lw	s3,108(sp)
    45b4:	06812a03          	lw	s4,104(sp)
    45b8:	06412a83          	lw	s5,100(sp)
    45bc:	06012b03          	lw	s6,96(sp)
    45c0:	05c12b83          	lw	s7,92(sp)
    45c4:	05812c03          	lw	s8,88(sp)
    45c8:	05412c83          	lw	s9,84(sp)
    45cc:	05012d03          	lw	s10,80(sp)
    45d0:	04c12d83          	lw	s11,76(sp)
    45d4:	08010113          	addi	sp,sp,128
    45d8:	00008067          	ret
    45dc:	ee068ae3          	beqz	a3,44d0 <fatfs_add_file_entry+0x11c>
    45e0:	00000913          	li	s2,0
    45e4:	ebdff06f          	j	44a0 <fatfs_add_file_entry+0xec>
    45e8:	00842583          	lw	a1,8(s0)
    45ec:	02010613          	addi	a2,sp,32
    45f0:	00040513          	mv	a0,s0
    45f4:	fffff097          	auipc	ra,0xfffff
    45f8:	3e4080e7          	jalr	996(ra) # 39d8 <fatfs_find_blank_cluster>
    45fc:	0c050863          	beqz	a0,46cc <fatfs_add_file_entry+0x318>
    4600:	02012b83          	lw	s7,32(sp)
    4604:	00812583          	lw	a1,8(sp)
    4608:	00040513          	mv	a0,s0
    460c:	000b8613          	mv	a2,s7
    4610:	fffff097          	auipc	ra,0xfffff
    4614:	64c080e7          	jalr	1612(ra) # 3c5c <fatfs_fat_add_cluster_to_chain>
    4618:	0a050a63          	beqz	a0,46cc <fatfs_add_file_entry+0x318>
    461c:	20000613          	li	a2,512
    4620:	00000593          	li	a1,0
    4624:	04440513          	addi	a0,s0,68
    4628:	ffffd097          	auipc	ra,0xffffd
    462c:	d84080e7          	jalr	-636(ra) # 13ac <memset>
    4630:	00000c13          	li	s8,0
    4634:	00044783          	lbu	a5,0(s0)
    4638:	00fc6a63          	bltu	s8,a5,464c <fatfs_add_file_entry+0x298>
    463c:	ea0914e3          	bnez	s2,44e4 <fatfs_add_file_entry+0x130>
    4640:	000b0993          	mv	s3,s6
    4644:	00000a13          	li	s4,0
    4648:	e9dff06f          	j	44e4 <fatfs_add_file_entry+0x130>
    464c:	00000693          	li	a3,0
    4650:	000c0613          	mv	a2,s8
    4654:	000b8593          	mv	a1,s7
    4658:	00040513          	mv	a0,s0
    465c:	ffffe097          	auipc	ra,0xffffe
    4660:	8f8080e7          	jalr	-1800(ra) # 1f54 <fatfs_write_sector>
    4664:	06050463          	beqz	a0,46cc <fatfs_add_file_entry+0x318>
    4668:	001c0c13          	addi	s8,s8,1
    466c:	0ffc7c13          	zext.b	s8,s8
    4670:	fc5ff06f          	j	4634 <fatfs_add_file_entry+0x280>
    4674:	001b0b13          	addi	s6,s6,1
    4678:	ea5ff06f          	j	451c <fatfs_add_file_entry+0x168>
    467c:	01012503          	lw	a0,16(sp)
    4680:	fff48493          	addi	s1,s1,-1
    4684:	00090693          	mv	a3,s2
    4688:	00048613          	mv	a2,s1
    468c:	000c8593          	mv	a1,s9
    4690:	ffffe097          	auipc	ra,0xffffe
    4694:	bf0080e7          	jalr	-1040(ra) # 2280 <fatfs_filename_to_lfn>
    4698:	00100d13          	li	s10,1
    469c:	000d0793          	mv	a5,s10
    46a0:	001c0c13          	addi	s8,s8,1
    46a4:	0ffc7c13          	zext.b	s8,s8
    46a8:	020c8c93          	addi	s9,s9,32
    46ac:	eb7c10e3          	bne	s8,s7,454c <fatfs_add_file_entry+0x198>
    46b0:	fc0782e3          	beqz	a5,4674 <fatfs_add_file_entry+0x2c0>
    46b4:	03842783          	lw	a5,56(s0)
    46b8:	00c12583          	lw	a1,12(sp)
    46bc:	24442503          	lw	a0,580(s0)
    46c0:	00100613          	li	a2,1
    46c4:	000780e7          	jalr	a5
    46c8:	fa0516e3          	bnez	a0,4674 <fatfs_add_file_entry+0x2c0>
    46cc:	00000513          	li	a0,0
    46d0:	ed1ff06f          	j	45a0 <fatfs_add_file_entry+0x1ec>
    46d4:	00000513          	li	a0,0
    46d8:	00008067          	ret

000046dc <fl_fopen>:
    46dc:	000057b7          	lui	a5,0x5
    46e0:	e4c7a783          	lw	a5,-436(a5) # 4e4c <_filelib_init>
    46e4:	fa010113          	addi	sp,sp,-96
    46e8:	05212823          	sw	s2,80(sp)
    46ec:	03a12823          	sw	s10,48(sp)
    46f0:	04112e23          	sw	ra,92(sp)
    46f4:	04812c23          	sw	s0,88(sp)
    46f8:	04912a23          	sw	s1,84(sp)
    46fc:	05312623          	sw	s3,76(sp)
    4700:	05412423          	sw	s4,72(sp)
    4704:	05512223          	sw	s5,68(sp)
    4708:	05612023          	sw	s6,64(sp)
    470c:	03712e23          	sw	s7,60(sp)
    4710:	03812c23          	sw	s8,56(sp)
    4714:	03912a23          	sw	s9,52(sp)
    4718:	00050d13          	mv	s10,a0
    471c:	00058913          	mv	s2,a1
    4720:	00079663          	bnez	a5,472c <fl_fopen+0x50>
    4724:	ffffe097          	auipc	ra,0xffffe
    4728:	8e4080e7          	jalr	-1820(ra) # 2008 <fl_init>
    472c:	000057b7          	lui	a5,0x5
    4730:	e487a783          	lw	a5,-440(a5) # 4e48 <_filelib_valid>
    4734:	00193713          	seqz	a4,s2
    4738:	0017b793          	seqz	a5,a5
    473c:	00e7e7b3          	or	a5,a5,a4
    4740:	36079e63          	bnez	a5,4abc <fl_fopen+0x3e0>
    4744:	360d0c63          	beqz	s10,4abc <fl_fopen+0x3e0>
    4748:	00000493          	li	s1,0
    474c:	00000413          	li	s0,0
    4750:	05700993          	li	s3,87
    4754:	07200a13          	li	s4,114
    4758:	07700b13          	li	s6,119
    475c:	06100b93          	li	s7,97
    4760:	06200c13          	li	s8,98
    4764:	04100a93          	li	s5,65
    4768:	04200c93          	li	s9,66
    476c:	00090513          	mv	a0,s2
    4770:	ffffd097          	auipc	ra,0xffffd
    4774:	c7c080e7          	jalr	-900(ra) # 13ec <strlen>
    4778:	10a44a63          	blt	s0,a0,488c <fl_fopen+0x1b0>
    477c:	000099b7          	lui	s3,0x9
    4780:	e5098a13          	addi	s4,s3,-432 # 8e50 <_fs>
    4784:	038a2783          	lw	a5,56(s4)
    4788:	00079463          	bnez	a5,4790 <fl_fopen+0xb4>
    478c:	fd94f493          	andi	s1,s1,-39
    4790:	03ca2783          	lw	a5,60(s4)
    4794:	00078463          	beqz	a5,479c <fl_fopen+0xc0>
    4798:	000780e7          	jalr	a5
    479c:	0014f793          	andi	a5,s1,1
    47a0:	18079263          	bnez	a5,4924 <fl_fopen+0x248>
    47a4:	0204f793          	andi	a5,s1,32
    47a8:	08078c63          	beqz	a5,4840 <fl_fopen+0x164>
    47ac:	038a2783          	lw	a5,56(s4)
    47b0:	06078a63          	beqz	a5,4824 <fl_fopen+0x148>
    47b4:	ffffd097          	auipc	ra,0xffffd
    47b8:	664080e7          	jalr	1636(ra) # 1e18 <_allocate_file>
    47bc:	00050413          	mv	s0,a0
    47c0:	06050263          	beqz	a0,4824 <fl_fopen+0x148>
    47c4:	01450a93          	addi	s5,a0,20
    47c8:	10400613          	li	a2,260
    47cc:	00000593          	li	a1,0
    47d0:	000a8513          	mv	a0,s5
    47d4:	ffffd097          	auipc	ra,0xffffd
    47d8:	bd8080e7          	jalr	-1064(ra) # 13ac <memset>
    47dc:	11840b13          	addi	s6,s0,280
    47e0:	10400613          	li	a2,260
    47e4:	00000593          	li	a1,0
    47e8:	000b0513          	mv	a0,s6
    47ec:	ffffd097          	auipc	ra,0xffffd
    47f0:	bc0080e7          	jalr	-1088(ra) # 13ac <memset>
    47f4:	10400713          	li	a4,260
    47f8:	000b0693          	mv	a3,s6
    47fc:	00070613          	mv	a2,a4
    4800:	000a8593          	mv	a1,s5
    4804:	000d0513          	mv	a0,s10
    4808:	ffffe097          	auipc	ra,0xffffe
    480c:	07c080e7          	jalr	124(ra) # 2884 <fatfs_split_path>
    4810:	fff00793          	li	a5,-1
    4814:	12f51663          	bne	a0,a5,4940 <fl_fopen+0x264>
    4818:	00040513          	mv	a0,s0
    481c:	ffffd097          	auipc	ra,0xffffd
    4820:	674080e7          	jalr	1652(ra) # 1e90 <_free_file>
    4824:	00000413          	li	s0,0
    4828:	0214f793          	andi	a5,s1,33
    482c:	02000713          	li	a4,32
    4830:	28e79263          	bne	a5,a4,4ab4 <fl_fopen+0x3d8>
    4834:	10041263          	bnez	s0,4938 <fl_fopen+0x25c>
    4838:	0064f793          	andi	a5,s1,6
    483c:	26079463          	bnez	a5,4aa4 <fl_fopen+0x3c8>
    4840:	00000413          	li	s0,0
    4844:	040a2783          	lw	a5,64(s4)
    4848:	00078463          	beqz	a5,4850 <fl_fopen+0x174>
    484c:	000780e7          	jalr	a5
    4850:	05c12083          	lw	ra,92(sp)
    4854:	00040513          	mv	a0,s0
    4858:	05812403          	lw	s0,88(sp)
    485c:	05412483          	lw	s1,84(sp)
    4860:	05012903          	lw	s2,80(sp)
    4864:	04c12983          	lw	s3,76(sp)
    4868:	04812a03          	lw	s4,72(sp)
    486c:	04412a83          	lw	s5,68(sp)
    4870:	04012b03          	lw	s6,64(sp)
    4874:	03c12b83          	lw	s7,60(sp)
    4878:	03812c03          	lw	s8,56(sp)
    487c:	03412c83          	lw	s9,52(sp)
    4880:	03012d03          	lw	s10,48(sp)
    4884:	06010113          	addi	sp,sp,96
    4888:	00008067          	ret
    488c:	008907b3          	add	a5,s2,s0
    4890:	0007c783          	lbu	a5,0(a5)
    4894:	05378863          	beq	a5,s3,48e4 <fl_fopen+0x208>
    4898:	02f9e863          	bltu	s3,a5,48c8 <fl_fopen+0x1ec>
    489c:	05578863          	beq	a5,s5,48ec <fl_fopen+0x210>
    48a0:	00faea63          	bltu	s5,a5,48b4 <fl_fopen+0x1d8>
    48a4:	02b00713          	li	a4,43
    48a8:	04e78663          	beq	a5,a4,48f4 <fl_fopen+0x218>
    48ac:	00140413          	addi	s0,s0,1
    48b0:	ebdff06f          	j	476c <fl_fopen+0x90>
    48b4:	03978263          	beq	a5,s9,48d8 <fl_fopen+0x1fc>
    48b8:	05200713          	li	a4,82
    48bc:	fee798e3          	bne	a5,a4,48ac <fl_fopen+0x1d0>
    48c0:	0014e493          	ori	s1,s1,1
    48c4:	fe9ff06f          	j	48ac <fl_fopen+0x1d0>
    48c8:	ff478ce3          	beq	a5,s4,48c0 <fl_fopen+0x1e4>
    48cc:	00fa6a63          	bltu	s4,a5,48e0 <fl_fopen+0x204>
    48d0:	01778e63          	beq	a5,s7,48ec <fl_fopen+0x210>
    48d4:	fd879ce3          	bne	a5,s8,48ac <fl_fopen+0x1d0>
    48d8:	0084e493          	ori	s1,s1,8
    48dc:	fd1ff06f          	j	48ac <fl_fopen+0x1d0>
    48e0:	fd6796e3          	bne	a5,s6,48ac <fl_fopen+0x1d0>
    48e4:	0324e493          	ori	s1,s1,50
    48e8:	fc5ff06f          	j	48ac <fl_fopen+0x1d0>
    48ec:	0264e493          	ori	s1,s1,38
    48f0:	fbdff06f          	j	48ac <fl_fopen+0x1d0>
    48f4:	0014f793          	andi	a5,s1,1
    48f8:	00078663          	beqz	a5,4904 <fl_fopen+0x228>
    48fc:	0024e493          	ori	s1,s1,2
    4900:	fadff06f          	j	48ac <fl_fopen+0x1d0>
    4904:	0024f793          	andi	a5,s1,2
    4908:	00078663          	beqz	a5,4914 <fl_fopen+0x238>
    490c:	0314e493          	ori	s1,s1,49
    4910:	f9dff06f          	j	48ac <fl_fopen+0x1d0>
    4914:	0044f793          	andi	a5,s1,4
    4918:	f8078ae3          	beqz	a5,48ac <fl_fopen+0x1d0>
    491c:	0274e493          	ori	s1,s1,39
    4920:	f8dff06f          	j	48ac <fl_fopen+0x1d0>
    4924:	000d0513          	mv	a0,s10
    4928:	fffff097          	auipc	ra,0xfffff
    492c:	af4080e7          	jalr	-1292(ra) # 341c <_open_file>
    4930:	00050413          	mv	s0,a0
    4934:	e60508e3          	beqz	a0,47a4 <fl_fopen+0xc8>
    4938:	42940c23          	sb	s1,1080(s0)
    493c:	f09ff06f          	j	4844 <fl_fopen+0x168>
    4940:	00040513          	mv	a0,s0
    4944:	ffffe097          	auipc	ra,0xffffe
    4948:	1bc080e7          	jalr	444(ra) # 2b00 <_check_file_open>
    494c:	00050913          	mv	s2,a0
    4950:	ec0514e3          	bnez	a0,4818 <fl_fopen+0x13c>
    4954:	01444783          	lbu	a5,20(s0)
    4958:	0e079663          	bnez	a5,4a44 <fl_fopen+0x368>
    495c:	008a2783          	lw	a5,8(s4)
    4960:	00f42023          	sw	a5,0(s0)
    4964:	00042583          	lw	a1,0(s0)
    4968:	01010693          	addi	a3,sp,16
    496c:	000b0613          	mv	a2,s6
    4970:	e5098513          	addi	a0,s3,-432
    4974:	ffffe097          	auipc	ra,0xffffe
    4978:	7c8080e7          	jalr	1992(ra) # 313c <fatfs_get_file_entry>
    497c:	00100693          	li	a3,1
    4980:	e8d50ce3          	beq	a0,a3,4818 <fl_fopen+0x13c>
    4984:	00042223          	sw	zero,4(s0)
    4988:	00440613          	addi	a2,s0,4
    498c:	00068593          	mv	a1,a3
    4990:	e5098513          	addi	a0,s3,-432
    4994:	00000097          	auipc	ra,0x0
    4998:	908080e7          	jalr	-1784(ra) # 429c <fatfs_allocate_free_space>
    499c:	e6050ee3          	beqz	a0,4818 <fl_fopen+0x13c>
    49a0:	00002ab7          	lui	s5,0x2
    49a4:	21c40b93          	addi	s7,s0,540
    49a8:	e5098c13          	addi	s8,s3,-432
    49ac:	70fa8a93          	addi	s5,s5,1807 # 270f <fatfs_lfn_generate_tail+0x15b>
    49b0:	000b0593          	mv	a1,s6
    49b4:	00410513          	addi	a0,sp,4
    49b8:	ffffe097          	auipc	ra,0xffffe
    49bc:	a80080e7          	jalr	-1408(ra) # 2438 <fatfs_lfn_create_sfn>
    49c0:	08090e63          	beqz	s2,4a5c <fl_fopen+0x380>
    49c4:	00090613          	mv	a2,s2
    49c8:	00410593          	addi	a1,sp,4
    49cc:	000b8513          	mv	a0,s7
    49d0:	ffffe097          	auipc	ra,0xffffe
    49d4:	be4080e7          	jalr	-1052(ra) # 25b4 <fatfs_lfn_generate_tail>
    49d8:	00042583          	lw	a1,0(s0)
    49dc:	000b8613          	mv	a2,s7
    49e0:	000c0513          	mv	a0,s8
    49e4:	fffff097          	auipc	ra,0xfffff
    49e8:	bac080e7          	jalr	-1108(ra) # 3590 <fatfs_sfn_exists>
    49ec:	00050663          	beqz	a0,49f8 <fl_fopen+0x31c>
    49f0:	00190913          	addi	s2,s2,1
    49f4:	fb591ee3          	bne	s2,s5,49b0 <fl_fopen+0x2d4>
    49f8:	00442703          	lw	a4,4(s0)
    49fc:	000027b7          	lui	a5,0x2
    4a00:	70f78793          	addi	a5,a5,1807 # 270f <fatfs_lfn_generate_tail+0x15b>
    4a04:	00070593          	mv	a1,a4
    4a08:	02f90663          	beq	s2,a5,4a34 <fl_fopen+0x358>
    4a0c:	00042583          	lw	a1,0(s0)
    4a10:	00000813          	li	a6,0
    4a14:	00000793          	li	a5,0
    4a18:	000b8693          	mv	a3,s7
    4a1c:	000b0613          	mv	a2,s6
    4a20:	e5098513          	addi	a0,s3,-432
    4a24:	00000097          	auipc	ra,0x0
    4a28:	990080e7          	jalr	-1648(ra) # 43b4 <fatfs_add_file_entry>
    4a2c:	04051463          	bnez	a0,4a74 <fl_fopen+0x398>
    4a30:	00442583          	lw	a1,4(s0)
    4a34:	e5098513          	addi	a0,s3,-432
    4a38:	fffff097          	auipc	ra,0xfffff
    4a3c:	1b4080e7          	jalr	436(ra) # 3bec <fatfs_free_cluster_chain>
    4a40:	dd9ff06f          	j	4818 <fl_fopen+0x13c>
    4a44:	00040593          	mv	a1,s0
    4a48:	000a8513          	mv	a0,s5
    4a4c:	fffff097          	auipc	ra,0xfffff
    4a50:	8ec080e7          	jalr	-1812(ra) # 3338 <_open_directory>
    4a54:	f00518e3          	bnez	a0,4964 <fl_fopen+0x288>
    4a58:	dc1ff06f          	j	4818 <fl_fopen+0x13c>
    4a5c:	00b00613          	li	a2,11
    4a60:	00410593          	addi	a1,sp,4
    4a64:	000b8513          	mv	a0,s7
    4a68:	ffffd097          	auipc	ra,0xffffd
    4a6c:	960080e7          	jalr	-1696(ra) # 13c8 <memcpy>
    4a70:	f69ff06f          	j	49d8 <fl_fopen+0x2fc>
    4a74:	fff00793          	li	a5,-1
    4a78:	00042623          	sw	zero,12(s0)
    4a7c:	00042423          	sw	zero,8(s0)
    4a80:	42f42823          	sw	a5,1072(s0)
    4a84:	42042a23          	sw	zero,1076(s0)
    4a88:	00042823          	sw	zero,16(s0)
    4a8c:	22f42423          	sw	a5,552(s0)
    4a90:	22f42623          	sw	a5,556(s0)
    4a94:	e5098513          	addi	a0,s3,-432
    4a98:	ffffe097          	auipc	ra,0xffffe
    4a9c:	3f4080e7          	jalr	1012(ra) # 2e8c <fatfs_fat_purge>
    4aa0:	d89ff06f          	j	4828 <fl_fopen+0x14c>
    4aa4:	000d0513          	mv	a0,s10
    4aa8:	fffff097          	auipc	ra,0xfffff
    4aac:	974080e7          	jalr	-1676(ra) # 341c <_open_file>
    4ab0:	00050413          	mv	s0,a0
    4ab4:	e80412e3          	bnez	s0,4938 <fl_fopen+0x25c>
    4ab8:	d89ff06f          	j	4840 <fl_fopen+0x164>
    4abc:	00000413          	li	s0,0
    4ac0:	d91ff06f          	j	4850 <fl_fopen+0x174>

00004ac4 <cmd16>:
    4ac4:	02000050 00001500                       P.......

00004acc <acmd41>:
    4acc:	00004069 00000100                       i@......

00004ad4 <cmd55>:
    4ad4:	00000077 00000100                       w.......

00004adc <cmd8>:
    4adc:	01000048 000087aa                       H.......

00004ae4 <cmd0>:
    4ae4:	00000040 00009500                       @.......

00004aec <AUDIO>:
    4aec:	00018000                                ....

00004af0 <BUTTONS>:
    4af0:	00010100                                ....

00004af4 <SDCARD>:
    4af4:	00010080                                ....

00004af8 <OLED_RST>:
    4af8:	00010010                                ....

00004afc <OLED>:
    4afc:	00010008                                ....

00004b00 <LEDS>:
    4b00:	00010004 0000002f 74696e69 2e2e2e20     ..../...init ...
    4b10:	00000020 656e6f64 00000a2e 20202020      ...done....    
    4b20:	3d3d3d3d 6f73203d 2073676e 3d3d3d3d     ===== songs ====
    4b30:	2020203d 000a0a20 203e6425 000a7325     =    ...%d> %s..
    4b40:	676d692e 00000000 00006272 0a732520     .img....rb.. %s.
    4b50:	00000000 6c696620 6f6e2065 6f662074     .... file not fo
    4b60:	0a646e75 00000000 72746f6c 7761722e     und.....lotr.raw
    4b70:	00000000 72746f6c 616d695f 722e6567     ....lotr_image.r
    4b80:	00007761 6973756d 61722e63 00000077     aw..music.raw...
    4b90:	746f6f74 73656c68 61722e73 00000077     toothless.raw...
    4ba0:	33323130 37363534 42413938 46454443     0123456789ABCDEF
    4bb0:	00000000 5f544146 203a5346 6f727245     ....FAT_FS: Erro
    4bc0:	6f632072 20646c75 20746f6e 64616f6c     r could not load
    4bd0:	54414620 74656420 736c6961 64252820      FAT details (%d
    4be0:	0a0d2129 00000000                       )!......

00004be8 <tracks>:
    4be8:	00004b68 00004b74 00004b84 00004b90     hK..tK...K...K..
	...

00004c10 <font>:
    4c10:	00000000 00002f00 00030000 14000003     ...../..........
    4c20:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
    4c30:	03003415 00000000 0000211e 001e2100     .4.......!...!..
    4c40:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
    4c50:	00080800 00200000 20000000 02040810     ...... .... ....
    4c60:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
    4c70:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
    4c80:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
    4c90:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
    4ca0:	00141400 0a110000 01000004 0007052d     ............-...
    4cb0:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
    4cc0:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
    4cd0:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
    4ce0:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
    4cf0:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
    4d00:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
    4d10:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
    4d20:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
    4d30:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
    4d40:	003f2102 01020000 20000201 00000020     .!?........  ...
    4d50:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
    4d60:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
    4d70:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
    4d80:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
    4d90:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
    4da0:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
    4db0:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
    4dc0:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
    4dd0:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
    4de0:	043f2100 02010000 00000102 00000000     .!?.............
    4df0:	00000001 00000003 00000005 00000007     ................
    4e00:	00000009 0000000e 00000010 00000012     ................
    4e10:	00000014 00000016 00000018 0000001c     ................
    4e20:	0000001e                                ....

00004e24 <sdcard_while_loading_callback>:
    4e24:	00000000                                ....

00004e28 <back_color>:
	...

00004e29 <front_color>:
    4e29:	                                         ...

00004e2c <cursor_y>:
    4e2c:	00000000                                ....

00004e30 <cursor_x>:
    4e30:	00000000                                ....

00004e34 <f_putchar>:
    4e34:	00000000                                ....

00004e38 <_free_file_list>:
	...

00004e40 <_open_file_list>:
	...

00004e48 <_filelib_valid>:
    4e48:	00000000                                ....

00004e4c <_filelib_init>:
    4e4c:	00000000                                ....
