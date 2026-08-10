
/workspace/curic_scale++/curic_scale_pp/rgloader/rgloader32.mingw.x64.so:     file format pei-x86-64


Disassembly of section .text:

0000000180001000 <.text>:
   180001000:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   180001004:	8b 44 24 08          	mov    0x8(%rsp),%eax
   180001008:	c3                   	ret
   180001009:	cc                   	int3
   18000100a:	cc                   	int3
   18000100b:	cc                   	int3
   18000100c:	cc                   	int3
   18000100d:	cc                   	int3
   18000100e:	cc                   	int3
   18000100f:	cc                   	int3
   180001010:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001015:	48 83 ec 28          	sub    $0x28,%rsp
   180001019:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000101e:	ff 15 04 e2 00 00    	call   *0xe204(%rip)        # 0x18000f228
   180001024:	48 83 c4 28          	add    $0x28,%rsp
   180001028:	c3                   	ret
   180001029:	cc                   	int3
   18000102a:	cc                   	int3
   18000102b:	cc                   	int3
   18000102c:	cc                   	int3
   18000102d:	cc                   	int3
   18000102e:	cc                   	int3
   18000102f:	cc                   	int3
   180001030:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001035:	48 83 ec 18          	sub    $0x18,%rsp
   180001039:	48 83 7c 24 20 04    	cmpq   $0x4,0x20(%rsp)
   18000103f:	75 09                	jne    0x18000104a
   180001041:	c7 04 24 01 00 00 00 	movl   $0x1,(%rsp)
   180001048:	eb 07                	jmp    0x180001051
   18000104a:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   180001051:	83 3c 24 00          	cmpl   $0x0,(%rsp)
   180001055:	75 0a                	jne    0x180001061
   180001057:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   18000105e:	00 
   18000105f:	eb 08                	jmp    0x180001069
   180001061:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%rsp)
   180001068:	00 
   180001069:	0f b6 44 24 04       	movzbl 0x4(%rsp),%eax
   18000106e:	48 83 c4 18          	add    $0x18,%rsp
   180001072:	c3                   	ret
   180001073:	cc                   	int3
   180001074:	cc                   	int3
   180001075:	cc                   	int3
   180001076:	cc                   	int3
   180001077:	cc                   	int3
   180001078:	cc                   	int3
   180001079:	cc                   	int3
   18000107a:	cc                   	int3
   18000107b:	cc                   	int3
   18000107c:	cc                   	int3
   18000107d:	cc                   	int3
   18000107e:	cc                   	int3
   18000107f:	cc                   	int3
   180001080:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001085:	48 83 ec 18          	sub    $0x18,%rsp
   180001089:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000108e:	48 83 e0 01          	and    $0x1,%rax
   180001092:	48 85 c0             	test   %rax,%rax
   180001095:	75 09                	jne    0x1800010a0
   180001097:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   18000109e:	eb 07                	jmp    0x1800010a7
   1800010a0:	c7 04 24 01 00 00 00 	movl   $0x1,(%rsp)
   1800010a7:	0f b6 04 24          	movzbl (%rsp),%eax
   1800010ab:	48 83 c4 18          	add    $0x18,%rsp
   1800010af:	c3                   	ret
   1800010b0:	cc                   	int3
   1800010b1:	cc                   	int3
   1800010b2:	cc                   	int3
   1800010b3:	cc                   	int3
   1800010b4:	cc                   	int3
   1800010b5:	cc                   	int3
   1800010b6:	cc                   	int3
   1800010b7:	cc                   	int3
   1800010b8:	cc                   	int3
   1800010b9:	cc                   	int3
   1800010ba:	cc                   	int3
   1800010bb:	cc                   	int3
   1800010bc:	cc                   	int3
   1800010bd:	cc                   	int3
   1800010be:	cc                   	int3
   1800010bf:	cc                   	int3
   1800010c0:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800010c5:	48 83 ec 18          	sub    $0x18,%rsp
   1800010c9:	48 c7 44 24 08 ff 00 	movq   $0xff,0x8(%rsp)
   1800010d0:	00 00 
   1800010d2:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
   1800010d7:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800010dc:	48 23 c8             	and    %rax,%rcx
   1800010df:	48 8b c1             	mov    %rcx,%rax
   1800010e2:	48 83 f8 0c          	cmp    $0xc,%rax
   1800010e6:	75 09                	jne    0x1800010f1
   1800010e8:	c7 04 24 01 00 00 00 	movl   $0x1,(%rsp)
   1800010ef:	eb 07                	jmp    0x1800010f8
   1800010f1:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   1800010f8:	83 3c 24 00          	cmpl   $0x0,(%rsp)
   1800010fc:	75 0a                	jne    0x180001108
   1800010fe:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   180001105:	00 
   180001106:	eb 08                	jmp    0x180001110
   180001108:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%rsp)
   18000110f:	00 
   180001110:	0f b6 44 24 04       	movzbl 0x4(%rsp),%eax
   180001115:	48 83 c4 18          	add    $0x18,%rsp
   180001119:	c3                   	ret
   18000111a:	cc                   	int3
   18000111b:	cc                   	int3
   18000111c:	cc                   	int3
   18000111d:	cc                   	int3
   18000111e:	cc                   	int3
   18000111f:	cc                   	int3
   180001120:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001125:	48 83 ec 18          	sub    $0x18,%rsp
   180001129:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000112e:	48 83 e0 07          	and    $0x7,%rax
   180001132:	48 85 c0             	test   %rax,%rax
   180001135:	75 09                	jne    0x180001140
   180001137:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   18000113e:	eb 07                	jmp    0x180001147
   180001140:	c7 04 24 01 00 00 00 	movl   $0x1,(%rsp)
   180001147:	0f b6 04 24          	movzbl (%rsp),%eax
   18000114b:	48 83 c4 18          	add    $0x18,%rsp
   18000114f:	c3                   	ret
   180001150:	cc                   	int3
   180001151:	cc                   	int3
   180001152:	cc                   	int3
   180001153:	cc                   	int3
   180001154:	cc                   	int3
   180001155:	cc                   	int3
   180001156:	cc                   	int3
   180001157:	cc                   	int3
   180001158:	cc                   	int3
   180001159:	cc                   	int3
   18000115a:	cc                   	int3
   18000115b:	cc                   	int3
   18000115c:	cc                   	int3
   18000115d:	cc                   	int3
   18000115e:	cc                   	int3
   18000115f:	cc                   	int3
   180001160:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001165:	48 83 ec 38          	sub    $0x38,%rsp
   180001169:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000116e:	e8 ad ff ff ff       	call   0x180001120
   180001173:	0f b6 c0             	movzbl %al,%eax
   180001176:	85 c0                	test   %eax,%eax
   180001178:	75 12                	jne    0x18000118c
   18000117a:	48 83 7c 24 40 00    	cmpq   $0x0,0x40(%rsp)
   180001180:	74 0a                	je     0x18000118c
   180001182:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   180001189:	00 
   18000118a:	eb 08                	jmp    0x180001194
   18000118c:	c7 44 24 20 01 00 00 	movl   $0x1,0x20(%rsp)
   180001193:	00 
   180001194:	83 7c 24 20 00       	cmpl   $0x0,0x20(%rsp)
   180001199:	75 0a                	jne    0x1800011a5
   18000119b:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%rsp)
   1800011a2:	00 
   1800011a3:	eb 08                	jmp    0x1800011ad
   1800011a5:	c7 44 24 24 01 00 00 	movl   $0x1,0x24(%rsp)
   1800011ac:	00 
   1800011ad:	0f b6 44 24 24       	movzbl 0x24(%rsp),%eax
   1800011b2:	48 83 c4 38          	add    $0x38,%rsp
   1800011b6:	c3                   	ret
   1800011b7:	cc                   	int3
   1800011b8:	cc                   	int3
   1800011b9:	cc                   	int3
   1800011ba:	cc                   	int3
   1800011bb:	cc                   	int3
   1800011bc:	cc                   	int3
   1800011bd:	cc                   	int3
   1800011be:	cc                   	int3
   1800011bf:	cc                   	int3
   1800011c0:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   1800011c4:	48 83 ec 28          	sub    $0x28,%rsp
   1800011c8:	8b 44 24 30          	mov    0x30(%rsp),%eax
   1800011cc:	89 04 24             	mov    %eax,(%rsp)
   1800011cf:	8b 04 24             	mov    (%rsp),%eax
   1800011d2:	8d 44 00 01          	lea    0x1(%rax,%rax,1),%eax
   1800011d6:	89 44 24 04          	mov    %eax,0x4(%rsp)
   1800011da:	8b 44 24 04          	mov    0x4(%rsp),%eax
   1800011de:	89 44 24 08          	mov    %eax,0x8(%rsp)
   1800011e2:	48 63 44 24 08       	movslq 0x8(%rsp),%rax
   1800011e7:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   1800011ec:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   1800011f1:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   1800011f6:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   1800011fb:	48 83 c4 28          	add    $0x28,%rsp
   1800011ff:	c3                   	ret
   180001200:	cc                   	int3
   180001201:	cc                   	int3
   180001202:	cc                   	int3
   180001203:	cc                   	int3
   180001204:	cc                   	int3
   180001205:	cc                   	int3
   180001206:	cc                   	int3
   180001207:	cc                   	int3
   180001208:	cc                   	int3
   180001209:	cc                   	int3
   18000120a:	cc                   	int3
   18000120b:	cc                   	int3
   18000120c:	cc                   	int3
   18000120d:	cc                   	int3
   18000120e:	cc                   	int3
   18000120f:	cc                   	int3
   180001210:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001215:	48 83 ec 28          	sub    $0x28,%rsp
   180001219:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000121e:	48 ff c8             	dec    %rax
   180001221:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
   180001226:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
   18000122b:	48 99                	cqto
   18000122d:	48 2b c2             	sub    %rdx,%rax
   180001230:	48 d1 f8             	sar    %rax
   180001233:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180001238:	8b 44 24 10          	mov    0x10(%rsp),%eax
   18000123c:	89 04 24             	mov    %eax,(%rsp)
   18000123f:	8b 04 24             	mov    (%rsp),%eax
   180001242:	48 83 c4 28          	add    $0x28,%rsp
   180001246:	c3                   	ret
   180001247:	cc                   	int3
   180001248:	cc                   	int3
   180001249:	cc                   	int3
   18000124a:	cc                   	int3
   18000124b:	cc                   	int3
   18000124c:	cc                   	int3
   18000124d:	cc                   	int3
   18000124e:	cc                   	int3
   18000124f:	cc                   	int3
   180001250:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001255:	48 83 ec 28          	sub    $0x28,%rsp
   180001259:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000125e:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
   180001263:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
   180001268:	48 d1 f8             	sar    %rax
   18000126b:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180001270:	8b 44 24 10          	mov    0x10(%rsp),%eax
   180001274:	89 04 24             	mov    %eax,(%rsp)
   180001277:	8b 04 24             	mov    (%rsp),%eax
   18000127a:	48 83 c4 28          	add    $0x28,%rsp
   18000127e:	c3                   	ret
   18000127f:	cc                   	int3
   180001280:	cc                   	int3
   180001281:	cc                   	int3
   180001282:	cc                   	int3
   180001283:	cc                   	int3
   180001284:	cc                   	int3
   180001285:	cc                   	int3
   180001286:	cc                   	int3
   180001287:	cc                   	int3
   180001288:	cc                   	int3
   180001289:	cc                   	int3
   18000128a:	cc                   	int3
   18000128b:	cc                   	int3
   18000128c:	cc                   	int3
   18000128d:	cc                   	int3
   18000128e:	cc                   	int3
   18000128f:	cc                   	int3
   180001290:	b0 01                	mov    $0x1,%al
   180001292:	c3                   	ret
   180001293:	cc                   	int3
   180001294:	cc                   	int3
   180001295:	cc                   	int3
   180001296:	cc                   	int3
   180001297:	cc                   	int3
   180001298:	cc                   	int3
   180001299:	cc                   	int3
   18000129a:	cc                   	int3
   18000129b:	cc                   	int3
   18000129c:	cc                   	int3
   18000129d:	cc                   	int3
   18000129e:	cc                   	int3
   18000129f:	cc                   	int3
   1800012a0:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800012a5:	48 83 ec 28          	sub    $0x28,%rsp
   1800012a9:	e8 e2 ff ff ff       	call   0x180001290
   1800012ae:	0f b6 c0             	movzbl %al,%eax
   1800012b1:	85 c0                	test   %eax,%eax
   1800012b3:	74 0e                	je     0x1800012c3
   1800012b5:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800012ba:	e8 91 ff ff ff       	call   0x180001250
   1800012bf:	eb 0c                	jmp    0x1800012cd
   1800012c1:	eb 0a                	jmp    0x1800012cd
   1800012c3:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800012c8:	e8 43 ff ff ff       	call   0x180001210
   1800012cd:	48 83 c4 28          	add    $0x28,%rsp
   1800012d1:	c3                   	ret
   1800012d2:	cc                   	int3
   1800012d3:	cc                   	int3
   1800012d4:	cc                   	int3
   1800012d5:	cc                   	int3
   1800012d6:	cc                   	int3
   1800012d7:	cc                   	int3
   1800012d8:	cc                   	int3
   1800012d9:	cc                   	int3
   1800012da:	cc                   	int3
   1800012db:	cc                   	int3
   1800012dc:	cc                   	int3
   1800012dd:	cc                   	int3
   1800012de:	cc                   	int3
   1800012df:	cc                   	int3
   1800012e0:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   1800012e4:	48 83 ec 28          	sub    $0x28,%rsp
   1800012e8:	81 7c 24 30 00 00 00 	cmpl   $0x40000000,0x30(%rsp)
   1800012ef:	40 
   1800012f0:	73 0d                	jae    0x1800012ff
   1800012f2:	8b 4c 24 30          	mov    0x30(%rsp),%ecx
   1800012f6:	e8 c5 fe ff ff       	call   0x1800011c0
   1800012fb:	eb 0d                	jmp    0x18000130a
   1800012fd:	eb 0b                	jmp    0x18000130a
   1800012ff:	8b 44 24 30          	mov    0x30(%rsp),%eax
   180001303:	8b c8                	mov    %eax,%ecx
   180001305:	e8 00 c2 00 00       	call   0x18000d50a
   18000130a:	48 83 c4 28          	add    $0x28,%rsp
   18000130e:	c3                   	ret
   18000130f:	cc                   	int3
   180001310:	cc                   	int3
   180001311:	cc                   	int3
   180001312:	cc                   	int3
   180001313:	cc                   	int3
   180001314:	cc                   	int3
   180001315:	cc                   	int3
   180001316:	cc                   	int3
   180001317:	cc                   	int3
   180001318:	cc                   	int3
   180001319:	cc                   	int3
   18000131a:	cc                   	int3
   18000131b:	cc                   	int3
   18000131c:	cc                   	int3
   18000131d:	cc                   	int3
   18000131e:	cc                   	int3
   18000131f:	cc                   	int3
   180001320:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001325:	48 83 ec 18          	sub    $0x18,%rsp
   180001329:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000132e:	48 8b 00             	mov    (%rax),%rax
   180001331:	48 83 e0 1f          	and    $0x1f,%rax
   180001335:	48 89 04 24          	mov    %rax,(%rsp)
   180001339:	8b 04 24             	mov    (%rsp),%eax
   18000133c:	48 83 c4 18          	add    $0x18,%rsp
   180001340:	c3                   	ret
   180001341:	cc                   	int3
   180001342:	cc                   	int3
   180001343:	cc                   	int3
   180001344:	cc                   	int3
   180001345:	cc                   	int3
   180001346:	cc                   	int3
   180001347:	cc                   	int3
   180001348:	cc                   	int3
   180001349:	cc                   	int3
   18000134a:	cc                   	int3
   18000134b:	cc                   	int3
   18000134c:	cc                   	int3
   18000134d:	cc                   	int3
   18000134e:	cc                   	int3
   18000134f:	cc                   	int3
   180001350:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001355:	48 83 ec 28          	sub    $0x28,%rsp
   180001359:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000135e:	e8 fd fd ff ff       	call   0x180001160
   180001363:	0f b6 c0             	movzbl %al,%eax
   180001366:	85 c0                	test   %eax,%eax
   180001368:	75 0e                	jne    0x180001378
   18000136a:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000136f:	e8 ac ff ff ff       	call   0x180001320
   180001374:	eb 7f                	jmp    0x1800013f5
   180001376:	eb 7d                	jmp    0x1800013f5
   180001378:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   18000137e:	75 09                	jne    0x180001389
   180001380:	b8 13 00 00 00       	mov    $0x13,%eax
   180001385:	eb 6e                	jmp    0x1800013f5
   180001387:	eb 6c                	jmp    0x1800013f5
   180001389:	48 83 7c 24 30 04    	cmpq   $0x4,0x30(%rsp)
   18000138f:	75 09                	jne    0x18000139a
   180001391:	b8 11 00 00 00       	mov    $0x11,%eax
   180001396:	eb 5d                	jmp    0x1800013f5
   180001398:	eb 5b                	jmp    0x1800013f5
   18000139a:	48 83 7c 24 30 14    	cmpq   $0x14,0x30(%rsp)
   1800013a0:	75 09                	jne    0x1800013ab
   1800013a2:	b8 12 00 00 00       	mov    $0x12,%eax
   1800013a7:	eb 4c                	jmp    0x1800013f5
   1800013a9:	eb 4a                	jmp    0x1800013f5
   1800013ab:	48 83 7c 24 30 24    	cmpq   $0x24,0x30(%rsp)
   1800013b1:	75 09                	jne    0x1800013bc
   1800013b3:	b8 16 00 00 00       	mov    $0x16,%eax
   1800013b8:	eb 3b                	jmp    0x1800013f5
   1800013ba:	eb 39                	jmp    0x1800013f5
   1800013bc:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800013c1:	e8 ba fc ff ff       	call   0x180001080
   1800013c6:	0f b6 c0             	movzbl %al,%eax
   1800013c9:	85 c0                	test   %eax,%eax
   1800013cb:	74 09                	je     0x1800013d6
   1800013cd:	b8 15 00 00 00       	mov    $0x15,%eax
   1800013d2:	eb 21                	jmp    0x1800013f5
   1800013d4:	eb 1f                	jmp    0x1800013f5
   1800013d6:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800013db:	e8 e0 fc ff ff       	call   0x1800010c0
   1800013e0:	0f b6 c0             	movzbl %al,%eax
   1800013e3:	85 c0                	test   %eax,%eax
   1800013e5:	74 09                	je     0x1800013f0
   1800013e7:	b8 14 00 00 00       	mov    $0x14,%eax
   1800013ec:	eb 07                	jmp    0x1800013f5
   1800013ee:	eb 05                	jmp    0x1800013f5
   1800013f0:	b8 04 00 00 00       	mov    $0x4,%eax
   1800013f5:	48 83 c4 28          	add    $0x28,%rsp
   1800013f9:	c3                   	ret
   1800013fa:	cc                   	int3
   1800013fb:	cc                   	int3
   1800013fc:	cc                   	int3
   1800013fd:	cc                   	int3
   1800013fe:	cc                   	int3
   1800013ff:	cc                   	int3
   180001400:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180001405:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000140a:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
   18000140f:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180001414:	48 8b 00             	mov    (%rax),%rax
   180001417:	48 23 c1             	and    %rcx,%rax
   18000141a:	c3                   	ret
   18000141b:	cc                   	int3
   18000141c:	cc                   	int3
   18000141d:	cc                   	int3
   18000141e:	cc                   	int3
   18000141f:	cc                   	int3
   180001420:	cc                   	int3
   180001421:	cc                   	int3
   180001422:	cc                   	int3
   180001423:	cc                   	int3
   180001424:	cc                   	int3
   180001425:	cc                   	int3
   180001426:	cc                   	int3
   180001427:	cc                   	int3
   180001428:	cc                   	int3
   180001429:	cc                   	int3
   18000142a:	cc                   	int3
   18000142b:	cc                   	int3
   18000142c:	cc                   	int3
   18000142d:	cc                   	int3
   18000142e:	cc                   	int3
   18000142f:	cc                   	int3
   180001430:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180001435:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000143a:	48 83 ec 38          	sub    $0x38,%rsp
   18000143e:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   180001443:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180001448:	e8 b3 ff ff ff       	call   0x180001400
   18000144d:	48 85 c0             	test   %rax,%rax
   180001450:	75 0a                	jne    0x18000145c
   180001452:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   180001459:	00 
   18000145a:	eb 08                	jmp    0x180001464
   18000145c:	c7 44 24 20 01 00 00 	movl   $0x1,0x20(%rsp)
   180001463:	00 
   180001464:	0f b6 44 24 20       	movzbl 0x20(%rsp),%eax
   180001469:	48 83 c4 38          	add    $0x38,%rsp
   18000146d:	c3                   	ret
   18000146e:	cc                   	int3
   18000146f:	cc                   	int3
   180001470:	cc                   	int3
   180001471:	cc                   	int3
   180001472:	cc                   	int3
   180001473:	cc                   	int3
   180001474:	cc                   	int3
   180001475:	cc                   	int3
   180001476:	cc                   	int3
   180001477:	cc                   	int3
   180001478:	cc                   	int3
   180001479:	cc                   	int3
   18000147a:	cc                   	int3
   18000147b:	cc                   	int3
   18000147c:	cc                   	int3
   18000147d:	cc                   	int3
   18000147e:	cc                   	int3
   18000147f:	cc                   	int3
   180001480:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001485:	48 83 ec 18          	sub    $0x18,%rsp
   180001489:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000148e:	8b 40 10             	mov    0x10(%rax),%eax
   180001491:	89 04 24             	mov    %eax,(%rsp)
   180001494:	8b 04 24             	mov    (%rsp),%eax
   180001497:	48 83 c4 18          	add    $0x18,%rsp
   18000149b:	c3                   	ret
   18000149c:	cc                   	int3
   18000149d:	cc                   	int3
   18000149e:	cc                   	int3
   18000149f:	cc                   	int3
   1800014a0:	cc                   	int3
   1800014a1:	cc                   	int3
   1800014a2:	cc                   	int3
   1800014a3:	cc                   	int3
   1800014a4:	cc                   	int3
   1800014a5:	cc                   	int3
   1800014a6:	cc                   	int3
   1800014a7:	cc                   	int3
   1800014a8:	cc                   	int3
   1800014a9:	cc                   	int3
   1800014aa:	cc                   	int3
   1800014ab:	cc                   	int3
   1800014ac:	cc                   	int3
   1800014ad:	cc                   	int3
   1800014ae:	cc                   	int3
   1800014af:	cc                   	int3
   1800014b0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   1800014b5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800014ba:	56                   	push   %rsi
   1800014bb:	57                   	push   %rdi
   1800014bc:	48 83 ec 58          	sub    $0x58,%rsp
   1800014c0:	48 8b 05 31 31 01 00 	mov    0x13131(%rip),%rax        # 0x1800145f8
   1800014c7:	48 33 c4             	xor    %rsp,%rax
   1800014ca:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
   1800014cf:	ba 00 20 00 00       	mov    $0x2000,%edx
   1800014d4:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   1800014d9:	e8 52 ff ff ff       	call   0x180001430
   1800014de:	0f b6 c0             	movzbl %al,%eax
   1800014e1:	85 c0                	test   %eax,%eax
   1800014e3:	74 1a                	je     0x1800014ff
   1800014e5:	48 8b 7c 24 70       	mov    0x70(%rsp),%rdi
   1800014ea:	48 8b 74 24 78       	mov    0x78(%rsp),%rsi
   1800014ef:	b9 28 00 00 00       	mov    $0x28,%ecx
   1800014f4:	f3 a4                	rep movsb %ds:(%rsi),%es:(%rdi)
   1800014f6:	48 8b 44 24 70       	mov    0x70(%rsp),%rax
   1800014fb:	eb 37                	jmp    0x180001534
   1800014fd:	eb 35                	jmp    0x180001534
   1800014ff:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180001504:	e8 77 ff ff ff       	call   0x180001480
   180001509:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000150d:	48 8b 44 24 78       	mov    0x78(%rsp),%rax
   180001512:	48 83 c0 14          	add    $0x14,%rax
   180001516:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   18000151b:	48 8d 44 24 20       	lea    0x20(%rsp),%rax
   180001520:	48 8b 7c 24 70       	mov    0x70(%rsp),%rdi
   180001525:	48 8b f0             	mov    %rax,%rsi
   180001528:	b9 28 00 00 00       	mov    $0x28,%ecx
   18000152d:	f3 a4                	rep movsb %ds:(%rsi),%es:(%rdi)
   18000152f:	48 8b 44 24 70       	mov    0x70(%rsp),%rax
   180001534:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180001539:	48 33 cc             	xor    %rsp,%rcx
   18000153c:	e8 af c4 00 00       	call   0x18000d9f0
   180001541:	48 83 c4 58          	add    $0x58,%rsp
   180001545:	5f                   	pop    %rdi
   180001546:	5e                   	pop    %rsi
   180001547:	c3                   	ret
   180001548:	cc                   	int3
   180001549:	cc                   	int3
   18000154a:	cc                   	int3
   18000154b:	cc                   	int3
   18000154c:	cc                   	int3
   18000154d:	cc                   	int3
   18000154e:	cc                   	int3
   18000154f:	cc                   	int3
   180001550:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001555:	48 83 ec 58          	sub    $0x58,%rsp
   180001559:	48 8b 54 24 60       	mov    0x60(%rsp),%rdx
   18000155e:	48 8d 4c 24 28       	lea    0x28(%rsp),%rcx
   180001563:	e8 48 ff ff ff       	call   0x1800014b0
   180001568:	48 8b 40 18          	mov    0x18(%rax),%rax
   18000156c:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180001571:	48 83 7c 24 20 00    	cmpq   $0x0,0x20(%rsp)
   180001577:	75 0c                	jne    0x180001585
   180001579:	48 8d 0d 98 2a 01 00 	lea    0x12a98(%rip),%rcx        # 0x180014018
   180001580:	e8 9d bf 00 00       	call   0x18000d522
   180001585:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000158a:	48 83 c4 58          	add    $0x58,%rsp
   18000158e:	c3                   	ret
   18000158f:	cc                   	int3
   180001590:	cc                   	int3
   180001591:	cc                   	int3
   180001592:	cc                   	int3
   180001593:	cc                   	int3
   180001594:	cc                   	int3
   180001595:	cc                   	int3
   180001596:	cc                   	int3
   180001597:	cc                   	int3
   180001598:	cc                   	int3
   180001599:	cc                   	int3
   18000159a:	cc                   	int3
   18000159b:	cc                   	int3
   18000159c:	cc                   	int3
   18000159d:	cc                   	int3
   18000159e:	cc                   	int3
   18000159f:	cc                   	int3
   1800015a0:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   1800015a5:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   1800015aa:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800015af:	48 83 ec 28          	sub    $0x28,%rsp
   1800015b3:	48 83 7c 24 40 00    	cmpq   $0x0,0x40(%rsp)
   1800015b9:	74 18                	je     0x1800015d3
   1800015bb:	4c 8b 44 24 40       	mov    0x40(%rsp),%r8
   1800015c0:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   1800015c5:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800015ca:	e8 77 cf 00 00       	call   0x18000e546
   1800015cf:	eb 07                	jmp    0x1800015d8
   1800015d1:	eb 05                	jmp    0x1800015d8
   1800015d3:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   1800015d8:	48 83 c4 28          	add    $0x28,%rsp
   1800015dc:	c3                   	ret
   1800015dd:	cc                   	int3
   1800015de:	cc                   	int3
   1800015df:	cc                   	int3
   1800015e0:	cc                   	int3
   1800015e1:	cc                   	int3
   1800015e2:	cc                   	int3
   1800015e3:	cc                   	int3
   1800015e4:	cc                   	int3
   1800015e5:	cc                   	int3
   1800015e6:	cc                   	int3
   1800015e7:	cc                   	int3
   1800015e8:	cc                   	int3
   1800015e9:	cc                   	int3
   1800015ea:	cc                   	int3
   1800015eb:	cc                   	int3
   1800015ec:	cc                   	int3
   1800015ed:	cc                   	int3
   1800015ee:	cc                   	int3
   1800015ef:	cc                   	int3
   1800015f0:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800015f5:	48 83 ec 38          	sub    $0x38,%rsp
   1800015f9:	ba 00 00 c0 1f       	mov    $0x1fc00000,%edx
   1800015fe:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180001603:	e8 f8 fd ff ff       	call   0x180001400
   180001608:	48 c1 e8 16          	shr    $0x16,%rax
   18000160c:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180001611:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180001615:	48 83 c4 38          	add    $0x38,%rsp
   180001619:	c3                   	ret
   18000161a:	cc                   	int3
   18000161b:	cc                   	int3
   18000161c:	cc                   	int3
   18000161d:	cc                   	int3
   18000161e:	cc                   	int3
   18000161f:	cc                   	int3
   180001620:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001625:	48 83 ec 38          	sub    $0x38,%rsp
   180001629:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000162e:	e8 bd ff ff ff       	call   0x1800015f0
   180001633:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180001637:	83 7c 24 20 7f       	cmpl   $0x7f,0x20(%rsp)
   18000163c:	75 0e                	jne    0x18000164c
   18000163e:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180001643:	e8 4c bf 00 00       	call   0x18000d594
   180001648:	eb 06                	jmp    0x180001650
   18000164a:	eb 04                	jmp    0x180001650
   18000164c:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180001650:	48 83 c4 38          	add    $0x38,%rsp
   180001654:	c3                   	ret
   180001655:	cc                   	int3
   180001656:	cc                   	int3
   180001657:	cc                   	int3
   180001658:	cc                   	int3
   180001659:	cc                   	int3
   18000165a:	cc                   	int3
   18000165b:	cc                   	int3
   18000165c:	cc                   	int3
   18000165d:	cc                   	int3
   18000165e:	cc                   	int3
   18000165f:	cc                   	int3
   180001660:	89 54 24 10          	mov    %edx,0x10(%rsp)
   180001664:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180001669:	48 83 ec 38          	sub    $0x38,%rsp
   18000166d:	8b 54 24 48          	mov    0x48(%rsp),%edx
   180001671:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180001676:	e8 65 be 00 00       	call   0x18000d4e0
   18000167b:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000167f:	83 7c 24 20 ff       	cmpl   $0xffffffff,0x20(%rsp)
   180001684:	75 12                	jne    0x180001698
   180001686:	8b 54 24 48          	mov    0x48(%rsp),%edx
   18000168a:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000168f:	e8 5e be 00 00       	call   0x18000d4f2
   180001694:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180001698:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000169c:	48 83 c4 38          	add    $0x38,%rsp
   1800016a0:	c3                   	ret
   1800016a1:	cc                   	int3
   1800016a2:	cc                   	int3
   1800016a3:	cc                   	int3
   1800016a4:	cc                   	int3
   1800016a5:	cc                   	int3
   1800016a6:	cc                   	int3
   1800016a7:	cc                   	int3
   1800016a8:	cc                   	int3
   1800016a9:	cc                   	int3
   1800016aa:	cc                   	int3
   1800016ab:	cc                   	int3
   1800016ac:	cc                   	int3
   1800016ad:	cc                   	int3
   1800016ae:	cc                   	int3
   1800016af:	cc                   	int3
   1800016b0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   1800016b5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800016ba:	b8 88 17 00 00       	mov    $0x1788,%eax
   1800016bf:	e8 cc c2 00 00       	call   0x18000d990
   1800016c4:	48 2b e0             	sub    %rax,%rsp
   1800016c7:	48 8b 05 2a 2f 01 00 	mov    0x12f2a(%rip),%rax        # 0x1800145f8
   1800016ce:	48 33 c4             	xor    %rsp,%rax
   1800016d1:	48 89 84 24 70 17 00 	mov    %rax,0x1770(%rsp)
   1800016d8:	00 
   1800016d9:	48 c7 84 24 38 02 00 	movq   $0x0,0x238(%rsp)
   1800016e0:	00 00 00 00 00 
   1800016e5:	c7 84 24 a8 00 00 00 	movl   $0x0,0xa8(%rsp)
   1800016ec:	00 00 00 00 
   1800016f0:	48 c7 44 24 58 00 00 	movq   $0x0,0x58(%rsp)
   1800016f7:	00 00 
   1800016f9:	48 c7 84 24 98 00 00 	movq   $0x0,0x98(%rsp)
   180001700:	00 00 00 00 00 
   180001705:	48 c7 84 24 d8 00 00 	movq   $0x0,0xd8(%rsp)
   18000170c:	00 00 00 00 00 
   180001711:	c7 84 24 70 01 00 00 	movl   $0x0,0x170(%rsp)
   180001718:	00 00 00 00 
   18000171c:	c7 84 24 80 00 00 00 	movl   $0x0,0x80(%rsp)
   180001723:	00 00 00 00 
   180001727:	c7 84 24 24 01 00 00 	movl   $0x0,0x124(%rsp)
   18000172e:	00 00 00 00 
   180001732:	c7 84 24 28 01 00 00 	movl   $0x0,0x128(%rsp)
   180001739:	00 00 00 00 
   18000173d:	c7 84 24 2c 01 00 00 	movl   $0x0,0x12c(%rsp)
   180001744:	00 00 00 00 
   180001748:	48 c7 84 24 a8 02 00 	movq   $0x0,0x2a8(%rsp)
   18000174f:	00 00 00 00 00 
   180001754:	48 c7 84 24 50 01 00 	movq   $0x0,0x150(%rsp)
   18000175b:	00 00 00 00 00 
   180001760:	48 c7 84 24 00 01 00 	movq   $0x0,0x100(%rsp)
   180001767:	00 00 00 00 00 
   18000176c:	48 c7 84 24 30 02 00 	movq   $0x0,0x230(%rsp)
   180001773:	00 00 00 00 00 
   180001778:	48 c7 44 24 38 00 00 	movq   $0x0,0x38(%rsp)
   18000177f:	00 00 
   180001781:	48 c7 84 24 28 02 00 	movq   $0x0,0x228(%rsp)
   180001788:	00 00 00 00 00 
   18000178d:	48 8d 05 6c 18 01 00 	lea    0x1186c(%rip),%rax        # 0x180013000
   180001794:	48 89 84 24 58 01 00 	mov    %rax,0x158(%rsp)
   18000179b:	00 
   18000179c:	c7 84 24 c0 00 00 00 	movl   $0x0,0xc0(%rsp)
   1800017a3:	00 00 00 00 
   1800017a7:	c7 84 24 94 01 00 00 	movl   $0x0,0x194(%rsp)
   1800017ae:	00 00 00 00 
   1800017b2:	c7 84 24 98 01 00 00 	movl   $0x0,0x198(%rsp)
   1800017b9:	00 00 00 00 
   1800017bd:	c7 84 24 9c 01 00 00 	movl   $0x0,0x19c(%rsp)
   1800017c4:	00 00 00 00 
   1800017c8:	48 8d 84 24 9c 01 00 	lea    0x19c(%rsp),%rax
   1800017cf:	00 
   1800017d0:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   1800017d5:	4c 8d 8c 24 98 01 00 	lea    0x198(%rsp),%r9
   1800017dc:	00 
   1800017dd:	4c 8d 84 24 94 01 00 	lea    0x194(%rsp),%r8
   1800017e4:	00 
   1800017e5:	48 8d 15 a4 2a 01 00 	lea    0x12aa4(%rip),%rdx        # 0x180014290
   1800017ec:	48 8b 0d 45 2f 01 00 	mov    0x12f45(%rip),%rcx        # 0x180014738
   1800017f3:	e8 28 3f 00 00       	call   0x180005720
   1800017f8:	69 84 24 94 01 00 00 	imul   $0x2710,0x194(%rsp),%eax
   1800017ff:	10 27 00 00 
   180001803:	6b 8c 24 98 01 00 00 	imul   $0x64,0x198(%rsp),%ecx
   18000180a:	64 
   18000180b:	8b 94 24 9c 01 00 00 	mov    0x19c(%rsp),%edx
   180001812:	03 d0                	add    %eax,%edx
   180001814:	8b c2                	mov    %edx,%eax
   180001816:	03 c8                	add    %eax,%ecx
   180001818:	8b c1                	mov    %ecx,%eax
   18000181a:	89 05 30 2f 01 00    	mov    %eax,0x12f30(%rip)        # 0x180014750
   180001820:	e8 0b 2b 00 00       	call   0x180004330
   180001825:	48 8d 8c 24 98 17 00 	lea    0x1798(%rsp),%rcx
   18000182c:	00 
   18000182d:	e8 ea bc 00 00       	call   0x18000d51c
   180001832:	48 89 84 24 50 02 00 	mov    %rax,0x250(%rsp)
   180001839:	00 
   18000183a:	48 8b 8c 24 50 02 00 	mov    0x250(%rsp),%rcx
   180001841:	00 
   180001842:	e8 35 cd 00 00       	call   0x18000e57c
   180001847:	89 84 24 60 01 00 00 	mov    %eax,0x160(%rsp)
   18000184e:	8b 8c 24 60 01 00 00 	mov    0x160(%rsp),%ecx
   180001855:	e8 16 6e 00 00       	call   0x180008670
   18000185a:	89 84 24 f0 00 00 00 	mov    %eax,0xf0(%rsp)
   180001861:	8b 84 24 f0 00 00 00 	mov    0xf0(%rsp),%eax
   180001868:	ff c8                	dec    %eax
   18000186a:	33 d2                	xor    %edx,%edx
   18000186c:	b9 08 00 00 00       	mov    $0x8,%ecx
   180001871:	f7 f1                	div    %ecx
   180001873:	8d 04 c5 08 00 00 00 	lea    0x8(,%rax,8),%eax
   18000187a:	89 84 24 f0 00 00 00 	mov    %eax,0xf0(%rsp)
   180001881:	8b 84 24 f0 00 00 00 	mov    0xf0(%rsp),%eax
   180001888:	83 c0 0e             	add    $0xe,%eax
   18000188b:	8b c0                	mov    %eax,%eax
   18000188d:	8b c8                	mov    %eax,%ecx
   18000188f:	e8 3a bc 00 00       	call   0x18000d4ce
   180001894:	48 89 44 24 78       	mov    %rax,0x78(%rsp)
   180001899:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   18000189e:	e8 9d 2b 00 00       	call   0x180004440
   1800018a3:	8b 84 24 f0 00 00 00 	mov    0xf0(%rsp),%eax
   1800018aa:	83 c0 0e             	add    $0xe,%eax
   1800018ad:	8b c0                	mov    %eax,%eax
   1800018af:	44 8b c0             	mov    %eax,%r8d
   1800018b2:	33 d2                	xor    %edx,%edx
   1800018b4:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   1800018b9:	e8 8e cc 00 00       	call   0x18000e54c
   1800018be:	33 d2                	xor    %edx,%edx
   1800018c0:	48 8b 44 24 78       	mov    0x78(%rsp),%rax
   1800018c5:	b9 08 00 00 00       	mov    $0x8,%ecx
   1800018ca:	48 f7 f1             	div    %rcx
   1800018cd:	48 8b c2             	mov    %rdx,%rax
   1800018d0:	48 85 c0             	test   %rax,%rax
   1800018d3:	74 27                	je     0x1800018fc
   1800018d5:	33 d2                	xor    %edx,%edx
   1800018d7:	48 8b 44 24 78       	mov    0x78(%rsp),%rax
   1800018dc:	b9 08 00 00 00       	mov    $0x8,%ecx
   1800018e1:	48 f7 f1             	div    %rcx
   1800018e4:	48 8b c2             	mov    %rdx,%rax
   1800018e7:	b9 08 00 00 00       	mov    $0x8,%ecx
   1800018ec:	48 2b c8             	sub    %rax,%rcx
   1800018ef:	48 8b c1             	mov    %rcx,%rax
   1800018f2:	48 89 84 24 48 02 00 	mov    %rax,0x248(%rsp)
   1800018f9:	00 
   1800018fa:	eb 0c                	jmp    0x180001908
   1800018fc:	48 c7 84 24 48 02 00 	movq   $0x0,0x248(%rsp)
   180001903:	00 00 00 00 00 
   180001908:	48 8b 84 24 48 02 00 	mov    0x248(%rsp),%rax
   18000190f:	00 
   180001910:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180001915:	48 03 c8             	add    %rax,%rcx
   180001918:	48 8b c1             	mov    %rcx,%rax
   18000191b:	48 89 84 24 20 02 00 	mov    %rax,0x220(%rsp)
   180001922:	00 
   180001923:	44 8b 84 24 60 01 00 	mov    0x160(%rsp),%r8d
   18000192a:	00 
   18000192b:	48 8b 94 24 20 02 00 	mov    0x220(%rsp),%rdx
   180001932:	00 
   180001933:	48 8b 8c 24 50 02 00 	mov    0x250(%rsp),%rcx
   18000193a:	00 
   18000193b:	e8 60 70 00 00       	call   0x1800089a0
   180001940:	89 84 24 68 01 00 00 	mov    %eax,0x168(%rsp)
   180001947:	8b 84 24 68 01 00 00 	mov    0x168(%rsp),%eax
   18000194e:	41 b8 02 00 00 00    	mov    $0x2,%r8d
   180001954:	8b d0                	mov    %eax,%edx
   180001956:	48 8b 8c 24 20 02 00 	mov    0x220(%rsp),%rcx
   18000195d:	00 
   18000195e:	e8 cd 3e 00 00       	call   0x180005830
   180001963:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
   180001968:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000196d:	e8 be 53 00 00       	call   0x180006d30
   180001972:	88 44 24 40          	mov    %al,0x40(%rsp)
   180001976:	0f b6 44 24 40       	movzbl 0x40(%rsp),%eax
   18000197b:	3d ff 00 00 00       	cmp    $0xff,%eax
   180001980:	0f 84 4b 01 00 00    	je     0x180001ad1
   180001986:	0f b6 44 24 40       	movzbl 0x40(%rsp),%eax
   18000198b:	89 84 24 64 01 00 00 	mov    %eax,0x164(%rsp)
   180001992:	81 bc 24 64 01 00 00 	cmpl   $0x80,0x164(%rsp)
   180001999:	80 00 00 00 
   18000199d:	0f 87 fa 00 00 00    	ja     0x180001a9d
   1800019a3:	48 63 84 24 64 01 00 	movslq 0x164(%rsp),%rax
   1800019aa:	00 
   1800019ab:	48 8d 0d 4e e6 ff ff 	lea    -0x19b2(%rip),%rcx        # 0x180000000
   1800019b2:	0f b6 84 01 f0 3e 00 	movzbl 0x3ef0(%rcx,%rax,1),%eax
   1800019b9:	00 
   1800019ba:	8b 84 81 d4 3e 00 00 	mov    0x3ed4(%rcx,%rax,4),%eax
   1800019c1:	48 03 c1             	add    %rcx,%rax
   1800019c4:	ff e0                	jmp    *%rax
   1800019c6:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   1800019cb:	e8 b0 53 00 00       	call   0x180006d80
   1800019d0:	89 84 24 c0 00 00 00 	mov    %eax,0xc0(%rsp)
   1800019d7:	83 bc 24 c0 00 00 00 	cmpl   $0x5,0xc0(%rsp)
   1800019de:	05 
   1800019df:	7e 14                	jle    0x1800019f5
   1800019e1:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   1800019e6:	e8 ef ba 00 00       	call   0x18000d4da
   1800019eb:	b9 13 00 00 00       	mov    $0x13,%ecx
   1800019f0:	e8 8b 2a 00 00       	call   0x180004480
   1800019f5:	8b 94 24 c0 00 00 00 	mov    0xc0(%rsp),%edx
   1800019fc:	48 8d 0d 9d 28 01 00 	lea    0x1289d(%rip),%rcx        # 0x1800142a0
   180001a03:	e8 c8 32 00 00       	call   0x180004cd0
   180001a08:	e9 90 00 00 00       	jmp    0x180001a9d
   180001a0d:	c7 84 24 24 01 00 00 	movl   $0x1,0x124(%rsp)
   180001a14:	01 00 00 00 
   180001a18:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180001a1d:	e8 5e 53 00 00       	call   0x180006d80
   180001a22:	89 84 24 70 01 00 00 	mov    %eax,0x170(%rsp)
   180001a29:	eb 72                	jmp    0x180001a9d
   180001a2b:	c7 84 24 28 01 00 00 	movl   $0x1,0x128(%rsp)
   180001a32:	01 00 00 00 
   180001a36:	eb 65                	jmp    0x180001a9d
   180001a38:	c7 84 24 2c 01 00 00 	movl   $0x1,0x12c(%rsp)
   180001a3f:	01 00 00 00 
   180001a43:	eb 58                	jmp    0x180001a9d
   180001a45:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180001a4a:	e8 31 53 00 00       	call   0x180006d80
   180001a4f:	89 84 24 a8 00 00 00 	mov    %eax,0xa8(%rsp)
   180001a56:	eb 45                	jmp    0x180001a9d
   180001a58:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180001a5d:	e8 1e 53 00 00       	call   0x180006d80
   180001a62:	89 84 24 20 01 00 00 	mov    %eax,0x120(%rsp)
   180001a69:	8b 84 24 20 01 00 00 	mov    0x120(%rsp),%eax
   180001a70:	89 84 24 18 02 00 00 	mov    %eax,0x218(%rsp)
   180001a77:	8b 84 24 20 01 00 00 	mov    0x120(%rsp),%eax
   180001a7e:	ff c8                	dec    %eax
   180001a80:	89 84 24 20 01 00 00 	mov    %eax,0x120(%rsp)
   180001a87:	83 bc 24 18 02 00 00 	cmpl   $0x0,0x218(%rsp)
   180001a8e:	00 
   180001a8f:	74 0c                	je     0x180001a9d
   180001a91:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180001a96:	e8 95 52 00 00       	call   0x180006d30
   180001a9b:	eb cc                	jmp    0x180001a69
   180001a9d:	83 3d a8 2c 01 00 00 	cmpl   $0x0,0x12ca8(%rip)        # 0x18001474c
   180001aa4:	74 26                	je     0x180001acc
   180001aa6:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180001aab:	e8 30 3e 00 00       	call   0x1800058e0
   180001ab0:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180001ab5:	e8 20 ba 00 00       	call   0x18000d4da
   180001aba:	e8 39 ba 00 00       	call   0x18000d4f8
   180001abf:	48 8b d0             	mov    %rax,%rdx
   180001ac2:	b9 0b 00 00 00       	mov    $0xb,%ecx
   180001ac7:	e8 b4 29 00 00       	call   0x180004480
   180001acc:	e9 97 fe ff ff       	jmp    0x180001968
   180001ad1:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   180001ad6:	48 8b 40 10          	mov    0x10(%rax),%rax
   180001ada:	48 8b 8c 24 20 02 00 	mov    0x220(%rsp),%rcx
   180001ae1:	00 
   180001ae2:	48 03 c8             	add    %rax,%rcx
   180001ae5:	48 8b c1             	mov    %rcx,%rax
   180001ae8:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
   180001aed:	8b 84 24 68 01 00 00 	mov    0x168(%rsp),%eax
   180001af4:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180001af9:	48 2b 41 10          	sub    0x10(%rcx),%rax
   180001afd:	89 84 24 b8 00 00 00 	mov    %eax,0xb8(%rsp)
   180001b04:	8b 84 24 a8 00 00 00 	mov    0xa8(%rsp),%eax
   180001b0b:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180001b10:	48 03 c8             	add    %rax,%rcx
   180001b13:	48 8b c1             	mov    %rcx,%rax
   180001b16:	48 89 84 24 e8 01 00 	mov    %rax,0x1e8(%rsp)
   180001b1d:	00 
   180001b1e:	8b 84 24 a8 00 00 00 	mov    0xa8(%rsp),%eax
   180001b25:	8b 8c 24 b8 00 00 00 	mov    0xb8(%rsp),%ecx
   180001b2c:	2b c8                	sub    %eax,%ecx
   180001b2e:	8b c1                	mov    %ecx,%eax
   180001b30:	89 84 24 c4 00 00 00 	mov    %eax,0xc4(%rsp)
   180001b37:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180001b3c:	e8 9f 3d 00 00       	call   0x1800058e0
   180001b41:	8b 84 24 a8 00 00 00 	mov    0xa8(%rsp),%eax
   180001b48:	8b c8                	mov    %eax,%ecx
   180001b4a:	e8 7f b9 00 00       	call   0x18000d4ce
   180001b4f:	48 89 84 24 c8 01 00 	mov    %rax,0x1c8(%rsp)
   180001b56:	00 
   180001b57:	48 8b 8c 24 c8 01 00 	mov    0x1c8(%rsp),%rcx
   180001b5e:	00 
   180001b5f:	e8 dc 28 00 00       	call   0x180004440
   180001b64:	8b 84 24 a8 00 00 00 	mov    0xa8(%rsp),%eax
   180001b6b:	44 8b c0             	mov    %eax,%r8d
   180001b6e:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   180001b73:	48 8b 8c 24 c8 01 00 	mov    0x1c8(%rsp),%rcx
   180001b7a:	00 
   180001b7b:	e8 20 fa ff ff       	call   0x1800015a0
   180001b80:	48 8b 84 24 58 01 00 	mov    0x158(%rsp),%rax
   180001b87:	00 
   180001b88:	48 8b 08             	mov    (%rax),%rcx
   180001b8b:	e8 ec c9 00 00       	call   0x18000e57c
   180001b90:	89 84 24 a4 00 00 00 	mov    %eax,0xa4(%rsp)
   180001b97:	83 bc 24 24 01 00 00 	cmpl   $0x0,0x124(%rsp)
   180001b9e:	00 
   180001b9f:	74 1d                	je     0x180001bbe
   180001ba1:	e8 fa 2b 00 00       	call   0x1800047a0
   180001ba6:	89 84 24 80 00 00 00 	mov    %eax,0x80(%rsp)
   180001bad:	8b 84 24 a4 00 00 00 	mov    0xa4(%rsp),%eax
   180001bb4:	83 c0 08             	add    $0x8,%eax
   180001bb7:	89 84 24 a4 00 00 00 	mov    %eax,0xa4(%rsp)
   180001bbe:	83 bc 24 28 01 00 00 	cmpl   $0x0,0x128(%rsp)
   180001bc5:	00 
   180001bc6:	74 39                	je     0x180001c01
   180001bc8:	e8 23 2c 00 00       	call   0x1800047f0
   180001bcd:	48 89 84 24 98 00 00 	mov    %rax,0x98(%rsp)
   180001bd4:	00 
   180001bd5:	48 83 bc 24 98 00 00 	cmpq   $0x0,0x98(%rsp)
   180001bdc:	00 00 
   180001bde:	74 21                	je     0x180001c01
   180001be0:	48 8b 8c 24 98 00 00 	mov    0x98(%rsp),%rcx
   180001be7:	00 
   180001be8:	e8 8f c9 00 00       	call   0x18000e57c
   180001bed:	8b 8c 24 a4 00 00 00 	mov    0xa4(%rsp),%ecx
   180001bf4:	48 03 c8             	add    %rax,%rcx
   180001bf7:	48 8b c1             	mov    %rcx,%rax
   180001bfa:	89 84 24 a4 00 00 00 	mov    %eax,0xa4(%rsp)
   180001c01:	83 bc 24 2c 01 00 00 	cmpl   $0x0,0x12c(%rsp)
   180001c08:	00 
   180001c09:	74 70                	je     0x180001c7b
   180001c0b:	83 bc 24 c0 00 00 00 	cmpl   $0x6,0xc0(%rsp)
   180001c12:	06 
   180001c13:	7c 0d                	jl     0x180001c22
   180001c15:	c7 84 24 6c 01 00 00 	movl   $0x2,0x16c(%rsp)
   180001c1c:	02 00 00 00 
   180001c20:	eb 0b                	jmp    0x180001c2d
   180001c22:	c7 84 24 6c 01 00 00 	movl   $0x1,0x16c(%rsp)
   180001c29:	01 00 00 00 
   180001c2d:	8b 84 24 6c 01 00 00 	mov    0x16c(%rsp),%eax
   180001c34:	89 84 24 14 02 00 00 	mov    %eax,0x214(%rsp)
   180001c3b:	8b 8c 24 14 02 00 00 	mov    0x214(%rsp),%ecx
   180001c42:	e8 19 2c 00 00       	call   0x180004860
   180001c47:	48 89 84 24 d8 00 00 	mov    %rax,0xd8(%rsp)
   180001c4e:	00 
   180001c4f:	48 83 bc 24 d8 00 00 	cmpq   $0x0,0xd8(%rsp)
   180001c56:	00 00 
   180001c58:	74 21                	je     0x180001c7b
   180001c5a:	48 8b 8c 24 d8 00 00 	mov    0xd8(%rsp),%rcx
   180001c61:	00 
   180001c62:	e8 15 c9 00 00       	call   0x18000e57c
   180001c67:	8b 8c 24 a4 00 00 00 	mov    0xa4(%rsp),%ecx
   180001c6e:	48 03 c8             	add    %rax,%rcx
   180001c71:	48 8b c1             	mov    %rcx,%rax
   180001c74:	89 84 24 a4 00 00 00 	mov    %eax,0xa4(%rsp)
   180001c7b:	48 83 7c 24 58 00    	cmpq   $0x0,0x58(%rsp)
   180001c81:	74 0a                	je     0x180001c8d
   180001c83:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180001c88:	e8 4d b8 00 00       	call   0x18000d4da
   180001c8d:	8b 84 24 a4 00 00 00 	mov    0xa4(%rsp),%eax
   180001c94:	ff c0                	inc    %eax
   180001c96:	8b c0                	mov    %eax,%eax
   180001c98:	8b c8                	mov    %eax,%ecx
   180001c9a:	e8 2f b8 00 00       	call   0x18000d4ce
   180001c9f:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
   180001ca4:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180001ca9:	e8 92 27 00 00       	call   0x180004440
   180001cae:	48 8b 84 24 58 01 00 	mov    0x158(%rsp),%rax
   180001cb5:	00 
   180001cb6:	48 8b 10             	mov    (%rax),%rdx
   180001cb9:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180001cbe:	e8 b3 c8 00 00       	call   0x18000e576
   180001cc3:	83 bc 24 24 01 00 00 	cmpl   $0x0,0x124(%rsp)
   180001cca:	00 
   180001ccb:	74 45                	je     0x180001d12
   180001ccd:	83 bc 24 80 00 00 00 	cmpl   $0x0,0x80(%rsp)
   180001cd4:	00 
   180001cd5:	74 3b                	je     0x180001d12
   180001cd7:	8b 84 24 70 01 00 00 	mov    0x170(%rsp),%eax
   180001cde:	8b 8c 24 80 00 00 00 	mov    0x80(%rsp),%ecx
   180001ce5:	23 c8                	and    %eax,%ecx
   180001ce7:	8b c1                	mov    %ecx,%eax
   180001ce9:	44 8b c0             	mov    %eax,%r8d
   180001cec:	48 8d 15 c9 25 01 00 	lea    0x125c9(%rip),%rdx        # 0x1800142bc
   180001cf3:	48 8d 8c 24 60 13 00 	lea    0x1360(%rsp),%rcx
   180001cfa:	00 
   180001cfb:	e8 d0 39 00 00       	call   0x1800056d0
   180001d00:	48 8d 94 24 60 13 00 	lea    0x1360(%rsp),%rdx
   180001d07:	00 
   180001d08:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180001d0d:	e8 58 c8 00 00       	call   0x18000e56a
   180001d12:	83 bc 24 28 01 00 00 	cmpl   $0x0,0x128(%rsp)
   180001d19:	00 
   180001d1a:	74 1d                	je     0x180001d39
   180001d1c:	48 83 bc 24 98 00 00 	cmpq   $0x0,0x98(%rsp)
   180001d23:	00 00 
   180001d25:	74 12                	je     0x180001d39
   180001d27:	48 8b 94 24 98 00 00 	mov    0x98(%rsp),%rdx
   180001d2e:	00 
   180001d2f:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180001d34:	e8 31 c8 00 00       	call   0x18000e56a
   180001d39:	83 bc 24 2c 01 00 00 	cmpl   $0x0,0x12c(%rsp)
   180001d40:	00 
   180001d41:	74 2a                	je     0x180001d6d
   180001d43:	48 83 bc 24 d8 00 00 	cmpq   $0x0,0xd8(%rsp)
   180001d4a:	00 00 
   180001d4c:	74 1f                	je     0x180001d6d
   180001d4e:	48 8b 94 24 d8 00 00 	mov    0xd8(%rsp),%rdx
   180001d55:	00 
   180001d56:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180001d5b:	e8 0a c8 00 00       	call   0x18000e56a
   180001d60:	48 8b 8c 24 d8 00 00 	mov    0xd8(%rsp),%rcx
   180001d67:	00 
   180001d68:	e8 6d b7 00 00       	call   0x18000d4da
   180001d6d:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180001d72:	e8 05 c8 00 00       	call   0x18000e57c
   180001d77:	44 8b c0             	mov    %eax,%r8d
   180001d7a:	48 8b 54 24 58       	mov    0x58(%rsp),%rdx
   180001d7f:	48 8d 8c 24 10 03 00 	lea    0x310(%rsp),%rcx
   180001d86:	00 
   180001d87:	e8 84 6d 00 00       	call   0x180008b10
   180001d8c:	44 8b 84 24 a8 00 00 	mov    0xa8(%rsp),%r8d
   180001d93:	00 
   180001d94:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   180001d99:	48 8d 8c 24 10 03 00 	lea    0x310(%rsp),%rcx
   180001da0:	00 
   180001da1:	e8 7a 75 00 00       	call   0x180009320
   180001da6:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180001dab:	48 89 84 24 b0 00 00 	mov    %rax,0xb0(%rsp)
   180001db2:	00 
   180001db3:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   180001dba:	00 
   180001dbb:	8b 08                	mov    (%rax),%ecx
   180001dbd:	e8 3e f2 ff ff       	call   0x180001000
   180001dc2:	89 84 24 3c 01 00 00 	mov    %eax,0x13c(%rsp)
   180001dc9:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   180001dd0:	00 
   180001dd1:	8b 48 04             	mov    0x4(%rax),%ecx
   180001dd4:	e8 27 f2 ff ff       	call   0x180001000
   180001dd9:	89 44 24 70          	mov    %eax,0x70(%rsp)
   180001ddd:	8b 84 24 b8 00 00 00 	mov    0xb8(%rsp),%eax
   180001de4:	39 44 24 70          	cmp    %eax,0x70(%rsp)
   180001de8:	76 0b                	jbe    0x180001df5
   180001dea:	8b 84 24 b8 00 00 00 	mov    0xb8(%rsp),%eax
   180001df1:	89 44 24 70          	mov    %eax,0x70(%rsp)
   180001df5:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   180001dfc:	00 
   180001dfd:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
   180001e03:	8b 54 24 70          	mov    0x70(%rsp),%edx
   180001e07:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180001e0e:	00 
   180001e0f:	e8 4c 78 00 00       	call   0x180009660
   180001e14:	89 84 24 40 01 00 00 	mov    %eax,0x140(%rsp)
   180001e1b:	8b 84 24 3c 01 00 00 	mov    0x13c(%rsp),%eax
   180001e22:	39 84 24 40 01 00 00 	cmp    %eax,0x140(%rsp)
   180001e29:	75 02                	jne    0x180001e2d
   180001e2b:	eb 42                	jmp    0x180001e6f
   180001e2d:	8b 84 24 a8 00 00 00 	mov    0xa8(%rsp),%eax
   180001e34:	44 8b c0             	mov    %eax,%r8d
   180001e37:	48 8b 94 24 c8 01 00 	mov    0x1c8(%rsp),%rdx
   180001e3e:	00 
   180001e3f:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180001e44:	e8 57 f7 ff ff       	call   0x1800015a0
   180001e49:	48 8b 84 24 58 01 00 	mov    0x158(%rsp),%rax
   180001e50:	00 
   180001e51:	48 83 c0 08          	add    $0x8,%rax
   180001e55:	48 89 84 24 58 01 00 	mov    %rax,0x158(%rsp)
   180001e5c:	00 
   180001e5d:	48 8b 84 24 58 01 00 	mov    0x158(%rsp),%rax
   180001e64:	00 
   180001e65:	48 83 38 00          	cmpq   $0x0,(%rax)
   180001e69:	0f 85 11 fd ff ff    	jne    0x180001b80
   180001e6f:	48 8b 8c 24 c8 01 00 	mov    0x1c8(%rsp),%rcx
   180001e76:	00 
   180001e77:	e8 5e b6 00 00       	call   0x18000d4da
   180001e7c:	48 8b 84 24 58 01 00 	mov    0x158(%rsp),%rax
   180001e83:	00 
   180001e84:	48 83 38 00          	cmpq   $0x0,(%rax)
   180001e88:	75 26                	jne    0x180001eb0
   180001e8a:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180001e8f:	e8 46 b6 00 00       	call   0x18000d4da
   180001e94:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180001e99:	e8 3c b6 00 00       	call   0x18000d4da
   180001e9e:	e8 55 b6 00 00       	call   0x18000d4f8
   180001ea3:	48 8b d0             	mov    %rax,%rdx
   180001ea6:	b9 0c 00 00 00       	mov    $0xc,%ecx
   180001eab:	e8 d0 25 00 00       	call   0x180004480
   180001eb0:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   180001eb7:	00 
   180001eb8:	8b 48 08             	mov    0x8(%rax),%ecx
   180001ebb:	e8 40 f1 ff ff       	call   0x180001000
   180001ec0:	89 44 24 74          	mov    %eax,0x74(%rsp)
   180001ec4:	83 7c 24 74 00       	cmpl   $0x0,0x74(%rsp)
   180001ec9:	75 4b                	jne    0x180001f16
   180001ecb:	8b 44 24 70          	mov    0x70(%rsp),%eax
   180001ecf:	48 83 e8 0f          	sub    $0xf,%rax
   180001ed3:	89 44 24 74          	mov    %eax,0x74(%rsp)
   180001ed7:	8b 44 24 74          	mov    0x74(%rsp),%eax
   180001edb:	8b c8                	mov    %eax,%ecx
   180001edd:	e8 ec b5 00 00       	call   0x18000d4ce
   180001ee2:	48 89 44 24 68       	mov    %rax,0x68(%rsp)
   180001ee7:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180001eec:	e8 4f 25 00 00       	call   0x180004440
   180001ef1:	8b 44 24 74          	mov    0x74(%rsp),%eax
   180001ef5:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180001efc:	00 
   180001efd:	48 83 c1 0c          	add    $0xc,%rcx
   180001f01:	44 8b c0             	mov    %eax,%r8d
   180001f04:	48 8b d1             	mov    %rcx,%rdx
   180001f07:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180001f0c:	e8 8f f6 ff ff       	call   0x1800015a0
   180001f11:	e9 a1 00 00 00       	jmp    0x180001fb7
   180001f16:	8b 44 24 74          	mov    0x74(%rsp),%eax
   180001f1a:	8b c8                	mov    %eax,%ecx
   180001f1c:	e8 ad b5 00 00       	call   0x18000d4ce
   180001f21:	48 89 44 24 68       	mov    %rax,0x68(%rsp)
   180001f26:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180001f2b:	e8 10 25 00 00       	call   0x180004440
   180001f30:	8b 44 24 70          	mov    0x70(%rsp),%eax
   180001f34:	48 83 e8 0f          	sub    $0xf,%rax
   180001f38:	89 44 24 70          	mov    %eax,0x70(%rsp)
   180001f3c:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   180001f43:	00 
   180001f44:	48 83 c0 0c          	add    $0xc,%rax
   180001f48:	48 c7 44 24 20 00 00 	movq   $0x0,0x20(%rsp)
   180001f4f:	00 00 
   180001f51:	4c 8d 8c 24 f8 01 00 	lea    0x1f8(%rsp),%r9
   180001f58:	00 
   180001f59:	4c 8b 44 24 68       	mov    0x68(%rsp),%r8
   180001f5e:	8b 54 24 70          	mov    0x70(%rsp),%edx
   180001f62:	48 8b c8             	mov    %rax,%rcx
   180001f65:	e8 46 7b 00 00       	call   0x180009ab0
   180001f6a:	89 84 24 74 01 00 00 	mov    %eax,0x174(%rsp)
   180001f71:	83 bc 24 74 01 00 00 	cmpl   $0x0,0x174(%rsp)
   180001f78:	00 
   180001f79:	75 0d                	jne    0x180001f88
   180001f7b:	8b 84 24 f8 01 00 00 	mov    0x1f8(%rsp),%eax
   180001f82:	39 44 24 74          	cmp    %eax,0x74(%rsp)
   180001f86:	74 2f                	je     0x180001fb7
   180001f88:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180001f8d:	e8 48 b5 00 00       	call   0x18000d4da
   180001f92:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180001f97:	e8 3e b5 00 00       	call   0x18000d4da
   180001f9c:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180001fa1:	e8 34 b5 00 00       	call   0x18000d4da
   180001fa6:	8b 94 24 74 01 00 00 	mov    0x174(%rsp),%edx
   180001fad:	b9 12 00 00 00       	mov    $0x12,%ecx
   180001fb2:	e8 c9 24 00 00       	call   0x180004480
   180001fb7:	8b 44 24 74          	mov    0x74(%rsp),%eax
   180001fbb:	41 b8 02 00 00 00    	mov    $0x2,%r8d
   180001fc1:	8b d0                	mov    %eax,%edx
   180001fc3:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180001fc8:	e8 63 38 00 00       	call   0x180005830
   180001fcd:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
   180001fd2:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180001fd7:	e8 54 4d 00 00       	call   0x180006d30
   180001fdc:	88 44 24 40          	mov    %al,0x40(%rsp)
   180001fe0:	0f b6 44 24 40       	movzbl 0x40(%rsp),%eax
   180001fe5:	3d ff 00 00 00       	cmp    $0xff,%eax
   180001fea:	0f 84 a2 04 00 00    	je     0x180002492
   180001ff0:	0f b6 44 24 40       	movzbl 0x40(%rsp),%eax
   180001ff5:	89 84 24 78 01 00 00 	mov    %eax,0x178(%rsp)
   180001ffc:	83 bc 24 78 01 00 00 	cmpl   $0xc,0x178(%rsp)
   180002003:	0c 
   180002004:	0f 87 36 04 00 00    	ja     0x180002440
   18000200a:	48 63 84 24 78 01 00 	movslq 0x178(%rsp),%rax
   180002011:	00 
   180002012:	48 8d 0d e7 df ff ff 	lea    -0x2019(%rip),%rcx        # 0x180000000
   180002019:	8b 84 81 74 3f 00 00 	mov    0x3f74(%rcx,%rax,4),%eax
   180002020:	48 03 c1             	add    %rcx,%rax
   180002023:	ff e0                	jmp    *%rax
   180002025:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000202a:	e8 f1 4e 00 00       	call   0x180006f20
   18000202f:	48 89 84 24 a8 02 00 	mov    %rax,0x2a8(%rsp)
   180002036:	00 
   180002037:	e9 04 04 00 00       	jmp    0x180002440
   18000203c:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180002041:	e8 3a 4d 00 00       	call   0x180006d80
   180002046:	e9 f5 03 00 00       	jmp    0x180002440
   18000204b:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180002050:	e8 cb 4e 00 00       	call   0x180006f20
   180002055:	e9 e6 03 00 00       	jmp    0x180002440
   18000205a:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000205f:	e8 1c 4d 00 00       	call   0x180006d80
   180002064:	8b c0                	mov    %eax,%eax
   180002066:	48 89 84 24 28 02 00 	mov    %rax,0x228(%rsp)
   18000206d:	00 
   18000206e:	8b 94 24 28 02 00 00 	mov    0x228(%rsp),%edx
   180002075:	48 8d 0d 4c 22 01 00 	lea    0x1224c(%rip),%rcx        # 0x1800142c8
   18000207c:	e8 4f 2c 00 00       	call   0x180004cd0
   180002081:	e9 ba 03 00 00       	jmp    0x180002440
   180002086:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000208b:	e8 f0 4c 00 00       	call   0x180006d80
   180002090:	89 84 24 10 02 00 00 	mov    %eax,0x210(%rsp)
   180002097:	e8 22 b5 00 00       	call   0x18000d5be
   18000209c:	48 89 84 24 58 02 00 	mov    %rax,0x258(%rsp)
   1800020a3:	00 
   1800020a4:	48 83 bc 24 58 02 00 	cmpq   $0x4,0x258(%rsp)
   1800020ab:	00 04 
   1800020ad:	74 69                	je     0x180002118
   1800020af:	48 8b 8c 24 58 02 00 	mov    0x258(%rsp),%rcx
   1800020b6:	00 
   1800020b7:	e8 94 f4 ff ff       	call   0x180001550
   1800020bc:	8b 94 24 10 02 00 00 	mov    0x210(%rsp),%edx
   1800020c3:	48 8b c8             	mov    %rax,%rcx
   1800020c6:	e8 f5 30 00 00       	call   0x1800051c0
   1800020cb:	89 84 24 7c 01 00 00 	mov    %eax,0x17c(%rsp)
   1800020d2:	83 bc 24 7c 01 00 00 	cmpl   $0x0,0x17c(%rsp)
   1800020d9:	00 
   1800020da:	74 3c                	je     0x180002118
   1800020dc:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800020e1:	e8 da 84 00 00       	call   0x18000a5c0
   1800020e6:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   1800020eb:	e8 ea b3 00 00       	call   0x18000d4da
   1800020f0:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   1800020f5:	e8 e0 b3 00 00       	call   0x18000d4da
   1800020fa:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   1800020ff:	e8 d6 b3 00 00       	call   0x18000d4da
   180002104:	e8 ef b3 00 00       	call   0x18000d4f8
   180002109:	48 8b d0             	mov    %rax,%rdx
   18000210c:	8b 8c 24 7c 01 00 00 	mov    0x17c(%rsp),%ecx
   180002113:	e8 68 23 00 00       	call   0x180004480
   180002118:	e9 23 03 00 00       	jmp    0x180002440
   18000211d:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180002122:	e8 f9 4d 00 00       	call   0x180006f20
   180002127:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
   18000212e:	00 
   18000212f:	48 8b 8c 24 50 01 00 	mov    0x150(%rsp),%rcx
   180002136:	00 
   180002137:	e8 40 c4 00 00       	call   0x18000e57c
   18000213c:	48 ff c0             	inc    %rax
   18000213f:	48 8b c8             	mov    %rax,%rcx
   180002142:	e8 87 b3 00 00       	call   0x18000d4ce
   180002147:	48 89 05 ca 25 01 00 	mov    %rax,0x125ca(%rip)        # 0x180014718
   18000214e:	48 8b 0d c3 25 01 00 	mov    0x125c3(%rip),%rcx        # 0x180014718
   180002155:	e8 e6 22 00 00       	call   0x180004440
   18000215a:	48 8b 94 24 50 01 00 	mov    0x150(%rsp),%rdx
   180002161:	00 
   180002162:	48 8b 0d af 25 01 00 	mov    0x125af(%rip),%rcx        # 0x180014718
   180002169:	e8 08 c4 00 00       	call   0x18000e576
   18000216e:	e9 cd 02 00 00       	jmp    0x180002440
   180002173:	c7 05 d7 24 01 00 01 	movl   $0x1,0x124d7(%rip)        # 0x180014654
   18000217a:	00 00 00 
   18000217d:	e9 be 02 00 00       	jmp    0x180002440
   180002182:	b9 10 0c 00 00       	mov    $0xc10,%ecx
   180002187:	e8 42 b3 00 00       	call   0x18000d4ce
   18000218c:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   180002191:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180002196:	e8 a5 22 00 00       	call   0x180004440
   18000219b:	41 b8 10 0c 00 00    	mov    $0xc10,%r8d
   1800021a1:	33 d2                	xor    %edx,%edx
   1800021a3:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800021a8:	e8 9f c3 00 00       	call   0x18000e54c
   1800021ad:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   1800021b2:	e8 79 4b 00 00       	call   0x180006d30
   1800021b7:	88 84 24 a0 00 00 00 	mov    %al,0xa0(%rsp)
   1800021be:	0f b6 84 24 a0 00 00 	movzbl 0xa0(%rsp),%eax
   1800021c5:	00 
   1800021c6:	88 84 24 80 01 00 00 	mov    %al,0x180(%rsp)
   1800021cd:	80 bc 24 80 01 00 00 	cmpb   $0x0,0x180(%rsp)
   1800021d4:	00 
   1800021d5:	74 0c                	je     0x1800021e3
   1800021d7:	80 bc 24 80 01 00 00 	cmpb   $0x1,0x180(%rsp)
   1800021de:	01 
   1800021df:	74 13                	je     0x1800021f4
   1800021e1:	eb 23                	jmp    0x180002206
   1800021e3:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   1800021e8:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   1800021ed:	e8 ae 7f 00 00       	call   0x18000a1a0
   1800021f2:	eb 12                	jmp    0x180002206
   1800021f4:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   1800021f9:	e8 22 4d 00 00       	call   0x180006f20
   1800021fe:	48 89 84 24 00 01 00 	mov    %rax,0x100(%rsp)
   180002205:	00 
   180002206:	e9 35 02 00 00       	jmp    0x180002440
   18000220b:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180002210:	e8 0b 4d 00 00       	call   0x180006f20
   180002215:	48 89 84 24 b8 02 00 	mov    %rax,0x2b8(%rsp)
   18000221c:	00 
   18000221d:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180002222:	e8 f9 4c 00 00       	call   0x180006f20
   180002227:	48 89 84 24 b0 02 00 	mov    %rax,0x2b0(%rsp)
   18000222e:	00 
   18000222f:	48 8b 94 24 b0 02 00 	mov    0x2b0(%rsp),%rdx
   180002236:	00 
   180002237:	48 8b 8c 24 b8 02 00 	mov    0x2b8(%rsp),%rcx
   18000223e:	00 
   18000223f:	e8 cc 29 00 00       	call   0x180004c10
   180002244:	e9 f7 01 00 00       	jmp    0x180002440
   180002249:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000224e:	e8 2d 4b 00 00       	call   0x180006d80
   180002253:	89 84 24 30 01 00 00 	mov    %eax,0x130(%rsp)
   18000225a:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000225f:	e8 dc 4b 00 00       	call   0x180006e40
   180002264:	48 89 84 24 b0 01 00 	mov    %rax,0x1b0(%rsp)
   18000226b:	00 
   18000226c:	8b 84 24 30 01 00 00 	mov    0x130(%rsp),%eax
   180002273:	48 8d 0d e6 23 01 00 	lea    0x123e6(%rip),%rcx        # 0x180014660
   18000227a:	48 83 3c c1 00       	cmpq   $0x0,(%rcx,%rax,8)
   18000227f:	0f 85 0b 01 00 00    	jne    0x180002390
   180002285:	8b 84 24 30 01 00 00 	mov    0x130(%rsp),%eax
   18000228c:	48 8d 0d cd 23 01 00 	lea    0x123cd(%rip),%rcx        # 0x180014660
   180002293:	48 8b 94 24 b0 01 00 	mov    0x1b0(%rsp),%rdx
   18000229a:	00 
   18000229b:	48 89 14 c1          	mov    %rdx,(%rcx,%rax,8)
   18000229f:	8b 84 24 30 01 00 00 	mov    0x130(%rsp),%eax
   1800022a6:	89 84 24 0c 02 00 00 	mov    %eax,0x20c(%rsp)
   1800022ad:	83 bc 24 0c 02 00 00 	cmpl   $0x1,0x20c(%rsp)
   1800022b4:	01 
   1800022b5:	74 05                	je     0x1800022bc
   1800022b7:	e9 d4 00 00 00       	jmp    0x180002390
   1800022bc:	48 8b 8c 24 b0 01 00 	mov    0x1b0(%rsp),%rcx
   1800022c3:	00 
   1800022c4:	e8 b3 c2 00 00       	call   0x18000e57c
   1800022c9:	48 ff c0             	inc    %rax
   1800022cc:	48 8b c8             	mov    %rax,%rcx
   1800022cf:	e8 fa b1 00 00       	call   0x18000d4ce
   1800022d4:	48 89 84 24 60 02 00 	mov    %rax,0x260(%rsp)
   1800022db:	00 
   1800022dc:	b8 08 00 00 00       	mov    $0x8,%eax
   1800022e1:	48 6b c0 02          	imul   $0x2,%rax,%rax
   1800022e5:	48 8d 0d 74 23 01 00 	lea    0x12374(%rip),%rcx        # 0x180014660
   1800022ec:	48 8b 94 24 60 02 00 	mov    0x260(%rsp),%rdx
   1800022f3:	00 
   1800022f4:	48 89 14 01          	mov    %rdx,(%rcx,%rax,1)
   1800022f8:	48 8b 8c 24 60 02 00 	mov    0x260(%rsp),%rcx
   1800022ff:	00 
   180002300:	e8 3b 21 00 00       	call   0x180004440
   180002305:	b8 08 00 00 00       	mov    $0x8,%eax
   18000230a:	48 6b c0 02          	imul   $0x2,%rax,%rax
   18000230e:	48 8d 0d 4b 23 01 00 	lea    0x1234b(%rip),%rcx        # 0x180014660
   180002315:	48 8b 94 24 b0 01 00 	mov    0x1b0(%rsp),%rdx
   18000231c:	00 
   18000231d:	48 8b 0c 01          	mov    (%rcx,%rax,1),%rcx
   180002321:	e8 50 c2 00 00       	call   0x18000e576
   180002326:	48 8b 8c 24 b0 01 00 	mov    0x1b0(%rsp),%rcx
   18000232d:	00 
   18000232e:	e8 49 c2 00 00       	call   0x18000e57c
   180002333:	48 ff c0             	inc    %rax
   180002336:	48 8b c8             	mov    %rax,%rcx
   180002339:	e8 90 b1 00 00       	call   0x18000d4ce
   18000233e:	48 89 84 24 68 02 00 	mov    %rax,0x268(%rsp)
   180002345:	00 
   180002346:	b8 08 00 00 00       	mov    $0x8,%eax
   18000234b:	48 6b c0 03          	imul   $0x3,%rax,%rax
   18000234f:	48 8d 0d 0a 23 01 00 	lea    0x1230a(%rip),%rcx        # 0x180014660
   180002356:	48 8b 94 24 68 02 00 	mov    0x268(%rsp),%rdx
   18000235d:	00 
   18000235e:	48 89 14 01          	mov    %rdx,(%rcx,%rax,1)
   180002362:	48 8b 8c 24 68 02 00 	mov    0x268(%rsp),%rcx
   180002369:	00 
   18000236a:	e8 d1 20 00 00       	call   0x180004440
   18000236f:	b8 08 00 00 00       	mov    $0x8,%eax
   180002374:	48 6b c0 03          	imul   $0x3,%rax,%rax
   180002378:	48 8d 0d e1 22 01 00 	lea    0x122e1(%rip),%rcx        # 0x180014660
   18000237f:	48 8b 94 24 b0 01 00 	mov    0x1b0(%rsp),%rdx
   180002386:	00 
   180002387:	48 8b 0c 01          	mov    (%rcx,%rax,1),%rcx
   18000238b:	e8 e6 c1 00 00       	call   0x18000e576
   180002390:	e9 ab 00 00 00       	jmp    0x180002440
   180002395:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000239a:	e8 a1 4a 00 00       	call   0x180006e40
   18000239f:	48 89 84 24 d0 01 00 	mov    %rax,0x1d0(%rsp)
   1800023a6:	00 
   1800023a7:	48 83 bc 24 d0 01 00 	cmpq   $0x0,0x1d0(%rsp)
   1800023ae:	00 00 
   1800023b0:	74 7a                	je     0x18000242c
   1800023b2:	48 8b 8c 24 d0 01 00 	mov    0x1d0(%rsp),%rcx
   1800023b9:	00 
   1800023ba:	e8 db b1 00 00       	call   0x18000d59a
   1800023bf:	89 84 24 84 01 00 00 	mov    %eax,0x184(%rsp)
   1800023c6:	83 bc 24 84 01 00 00 	cmpl   $0x0,0x184(%rsp)
   1800023cd:	00 
   1800023ce:	7c 15                	jl     0x1800023e5
   1800023d0:	8b 8c 24 84 01 00 00 	mov    0x184(%rsp),%ecx
   1800023d7:	e8 c4 b1 00 00       	call   0x18000d5a0
   1800023dc:	48 89 05 65 22 01 00 	mov    %rax,0x12265(%rip)        # 0x180014648
   1800023e3:	eb 3a                	jmp    0x18000241f
   1800023e5:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800023ea:	e8 d1 81 00 00       	call   0x18000a5c0
   1800023ef:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   1800023f4:	e8 e1 b0 00 00       	call   0x18000d4da
   1800023f9:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   1800023fe:	e8 d7 b0 00 00       	call   0x18000d4da
   180002403:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180002408:	e8 cd b0 00 00       	call   0x18000d4da
   18000240d:	48 8b 94 24 d0 01 00 	mov    0x1d0(%rsp),%rdx
   180002414:	00 
   180002415:	b9 15 00 00 00       	mov    $0x15,%ecx
   18000241a:	e8 61 20 00 00       	call   0x180004480
   18000241f:	48 8b 8c 24 d0 01 00 	mov    0x1d0(%rsp),%rcx
   180002426:	00 
   180002427:	e8 ae b0 00 00       	call   0x18000d4da
   18000242c:	eb 12                	jmp    0x180002440
   18000242e:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180002433:	e8 e8 4a 00 00       	call   0x180006f20
   180002438:	48 89 84 24 30 02 00 	mov    %rax,0x230(%rsp)
   18000243f:	00 
   180002440:	83 3d 05 23 01 00 00 	cmpl   $0x0,0x12305(%rip)        # 0x18001474c
   180002447:	74 44                	je     0x18000248d
   180002449:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000244e:	e8 8d 34 00 00       	call   0x1800058e0
   180002453:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180002458:	e8 63 81 00 00       	call   0x18000a5c0
   18000245d:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180002462:	e8 73 b0 00 00       	call   0x18000d4da
   180002467:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   18000246c:	e8 69 b0 00 00       	call   0x18000d4da
   180002471:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180002476:	e8 5f b0 00 00       	call   0x18000d4da
   18000247b:	e8 78 b0 00 00       	call   0x18000d4f8
   180002480:	48 8b d0             	mov    %rax,%rdx
   180002483:	b9 0b 00 00 00       	mov    $0xb,%ecx
   180002488:	e8 f3 1f 00 00       	call   0x180004480
   18000248d:	e9 40 fb ff ff       	jmp    0x180001fd2
   180002492:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180002497:	e8 44 34 00 00       	call   0x1800058e0
   18000249c:	48 c7 44 24 50 00 00 	movq   $0x0,0x50(%rsp)
   1800024a3:	00 00 
   1800024a5:	48 83 bc 24 00 01 00 	cmpq   $0x0,0x100(%rsp)
   1800024ac:	00 00 
   1800024ae:	0f 84 8e 08 00 00    	je     0x180002d42
   1800024b4:	48 c7 84 24 88 00 00 	movq   $0x0,0x88(%rsp)
   1800024bb:	00 00 00 00 00 
   1800024c0:	c7 84 24 90 00 00 00 	movl   $0xffffffff,0x90(%rsp)
   1800024c7:	ff ff ff ff 
   1800024cb:	48 8d 0d 06 1e 01 00 	lea    0x11e06(%rip),%rcx        # 0x1800142d8
   1800024d2:	e8 39 21 00 00       	call   0x180004610
   1800024d7:	48 89 84 24 78 02 00 	mov    %rax,0x278(%rsp)
   1800024de:	00 
   1800024df:	48 83 bc 24 78 02 00 	cmpq   $0x0,0x278(%rsp)
   1800024e6:	00 00 
   1800024e8:	0f 84 27 01 00 00    	je     0x180002615
   1800024ee:	48 8b 8c 24 00 01 00 	mov    0x100(%rsp),%rcx
   1800024f5:	00 
   1800024f6:	e8 81 c0 00 00       	call   0x18000e57c
   1800024fb:	b9 00 04 00 00       	mov    $0x400,%ecx
   180002500:	48 2b c8             	sub    %rax,%rcx
   180002503:	48 8b c1             	mov    %rcx,%rax
   180002506:	48 83 e8 02          	sub    $0x2,%rax
   18000250a:	89 84 24 e0 00 00 00 	mov    %eax,0xe0(%rsp)
   180002511:	48 63 84 24 e0 00 00 	movslq 0xe0(%rsp),%rax
   180002518:	00 
   180002519:	48 89 84 24 70 02 00 	mov    %rax,0x270(%rsp)
   180002520:	00 
   180002521:	48 81 bc 24 70 02 00 	cmpq   $0x400,0x270(%rsp)
   180002528:	00 00 04 00 00 
   18000252d:	73 02                	jae    0x180002531
   18000252f:	eb 05                	jmp    0x180002536
   180002531:	e8 3a b2 00 00       	call   0x18000d770
   180002536:	48 8b 84 24 70 02 00 	mov    0x270(%rsp),%rax
   18000253d:	00 
   18000253e:	c6 84 04 70 13 00 00 	movb   $0x0,0x1370(%rsp,%rax,1)
   180002545:	00 
   180002546:	48 63 84 24 e0 00 00 	movslq 0xe0(%rsp),%rax
   18000254d:	00 
   18000254e:	4c 8b c0             	mov    %rax,%r8
   180002551:	48 8b 94 24 78 02 00 	mov    0x278(%rsp),%rdx
   180002558:	00 
   180002559:	48 8d 8c 24 70 13 00 	lea    0x1370(%rsp),%rcx
   180002560:	00 
   180002561:	ff 15 89 cc 00 00    	call   *0xcc89(%rip)        # 0x18000f1f0
   180002567:	48 89 84 24 88 00 00 	mov    %rax,0x88(%rsp)
   18000256e:	00 
   18000256f:	48 8d 8c 24 70 13 00 	lea    0x1370(%rsp),%rcx
   180002576:	00 
   180002577:	e8 00 c0 00 00       	call   0x18000e57c
   18000257c:	89 44 24 44          	mov    %eax,0x44(%rsp)
   180002580:	8b 44 24 44          	mov    0x44(%rsp),%eax
   180002584:	ff c8                	dec    %eax
   180002586:	89 44 24 44          	mov    %eax,0x44(%rsp)
   18000258a:	48 63 44 24 44       	movslq 0x44(%rsp),%rax
   18000258f:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   180002596:	00 
   180002597:	0f be 04 01          	movsbl (%rcx,%rax,1),%eax
   18000259b:	83 f8 2f             	cmp    $0x2f,%eax
   18000259e:	74 31                	je     0x1800025d1
   1800025a0:	48 63 44 24 44       	movslq 0x44(%rsp),%rax
   1800025a5:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   1800025ac:	00 
   1800025ad:	0f be 04 01          	movsbl (%rcx,%rax,1),%eax
   1800025b1:	83 f8 5c             	cmp    $0x5c,%eax
   1800025b4:	74 1b                	je     0x1800025d1
   1800025b6:	8b 44 24 44          	mov    0x44(%rsp),%eax
   1800025ba:	ff c0                	inc    %eax
   1800025bc:	89 44 24 44          	mov    %eax,0x44(%rsp)
   1800025c0:	48 63 44 24 44       	movslq 0x44(%rsp),%rax
   1800025c5:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   1800025cc:	00 
   1800025cd:	c6 04 01 5c          	movb   $0x5c,(%rcx,%rax,1)
   1800025d1:	8b 44 24 44          	mov    0x44(%rsp),%eax
   1800025d5:	ff c0                	inc    %eax
   1800025d7:	48 98                	cltq
   1800025d9:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   1800025e0:	00 
   1800025e1:	48 03 c8             	add    %rax,%rcx
   1800025e4:	48 8b c1             	mov    %rcx,%rax
   1800025e7:	48 8b 94 24 00 01 00 	mov    0x100(%rsp),%rdx
   1800025ee:	00 
   1800025ef:	48 8b c8             	mov    %rax,%rcx
   1800025f2:	e8 7f bf 00 00       	call   0x18000e576
   1800025f7:	ba 00 80 00 00       	mov    $0x8000,%edx
   1800025fc:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   180002603:	00 
   180002604:	e8 57 f0 ff ff       	call   0x180001660
   180002609:	89 84 24 90 00 00 00 	mov    %eax,0x90(%rsp)
   180002610:	e9 97 01 00 00       	jmp    0x1800027ac
   180002615:	ba 00 80 00 00       	mov    $0x8000,%edx
   18000261a:	48 8b 8c 24 00 01 00 	mov    0x100(%rsp),%rcx
   180002621:	00 
   180002622:	e8 39 f0 ff ff       	call   0x180001660
   180002627:	89 84 24 90 00 00 00 	mov    %eax,0x90(%rsp)
   18000262e:	83 bc 24 90 00 00 00 	cmpl   $0xffffffff,0x90(%rsp)
   180002635:	ff 
   180002636:	74 05                	je     0x18000263d
   180002638:	e9 6f 01 00 00       	jmp    0x1800027ac
   18000263d:	e8 7c af 00 00       	call   0x18000d5be
   180002642:	48 89 84 24 80 02 00 	mov    %rax,0x280(%rsp)
   180002649:	00 
   18000264a:	48 83 bc 24 80 02 00 	cmpq   $0x4,0x280(%rsp)
   180002651:	00 04 
   180002653:	0f 84 53 01 00 00    	je     0x1800027ac
   180002659:	48 8b 8c 24 80 02 00 	mov    0x280(%rsp),%rcx
   180002660:	00 
   180002661:	e8 ea ee ff ff       	call   0x180001550
   180002666:	48 89 84 24 c0 02 00 	mov    %rax,0x2c0(%rsp)
   18000266d:	00 
   18000266e:	48 8b 8c 24 00 01 00 	mov    0x100(%rsp),%rcx
   180002675:	00 
   180002676:	e8 01 bf 00 00       	call   0x18000e57c
   18000267b:	b9 00 04 00 00       	mov    $0x400,%ecx
   180002680:	48 2b c8             	sub    %rax,%rcx
   180002683:	48 8b c1             	mov    %rcx,%rax
   180002686:	48 ff c8             	dec    %rax
   180002689:	89 84 24 e0 00 00 00 	mov    %eax,0xe0(%rsp)
   180002690:	48 63 84 24 e0 00 00 	movslq 0xe0(%rsp),%rax
   180002697:	00 
   180002698:	48 89 84 24 88 02 00 	mov    %rax,0x288(%rsp)
   18000269f:	00 
   1800026a0:	48 81 bc 24 88 02 00 	cmpq   $0x400,0x288(%rsp)
   1800026a7:	00 00 04 00 00 
   1800026ac:	73 02                	jae    0x1800026b0
   1800026ae:	eb 05                	jmp    0x1800026b5
   1800026b0:	e8 bb b0 00 00       	call   0x18000d770
   1800026b5:	48 8b 84 24 88 02 00 	mov    0x288(%rsp),%rax
   1800026bc:	00 
   1800026bd:	c6 84 04 70 13 00 00 	movb   $0x0,0x1370(%rsp,%rax,1)
   1800026c4:	00 
   1800026c5:	48 63 84 24 e0 00 00 	movslq 0xe0(%rsp),%rax
   1800026cc:	00 
   1800026cd:	4c 8b c0             	mov    %rax,%r8
   1800026d0:	48 8b 94 24 c0 02 00 	mov    0x2c0(%rsp),%rdx
   1800026d7:	00 
   1800026d8:	48 8d 8c 24 70 13 00 	lea    0x1370(%rsp),%rcx
   1800026df:	00 
   1800026e0:	ff 15 0a cb 00 00    	call   *0xcb0a(%rip)        # 0x18000f1f0
   1800026e6:	48 89 84 24 88 00 00 	mov    %rax,0x88(%rsp)
   1800026ed:	00 
   1800026ee:	48 8d 8c 24 70 13 00 	lea    0x1370(%rsp),%rcx
   1800026f5:	00 
   1800026f6:	e8 81 be 00 00       	call   0x18000e57c
   1800026fb:	89 44 24 44          	mov    %eax,0x44(%rsp)
   1800026ff:	83 7c 24 44 00       	cmpl   $0x0,0x44(%rsp)
   180002704:	0f 84 a2 00 00 00    	je     0x1800027ac
   18000270a:	8b 44 24 44          	mov    0x44(%rsp),%eax
   18000270e:	ff c8                	dec    %eax
   180002710:	89 44 24 44          	mov    %eax,0x44(%rsp)
   180002714:	83 7c 24 44 00       	cmpl   $0x0,0x44(%rsp)
   180002719:	74 38                	je     0x180002753
   18000271b:	48 63 44 24 44       	movslq 0x44(%rsp),%rax
   180002720:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   180002727:	00 
   180002728:	0f be 04 01          	movsbl (%rcx,%rax,1),%eax
   18000272c:	83 f8 2f             	cmp    $0x2f,%eax
   18000272f:	74 22                	je     0x180002753
   180002731:	48 63 44 24 44       	movslq 0x44(%rsp),%rax
   180002736:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   18000273d:	00 
   18000273e:	0f be 04 01          	movsbl (%rcx,%rax,1),%eax
   180002742:	83 f8 5c             	cmp    $0x5c,%eax
   180002745:	74 0c                	je     0x180002753
   180002747:	8b 44 24 44          	mov    0x44(%rsp),%eax
   18000274b:	ff c8                	dec    %eax
   18000274d:	89 44 24 44          	mov    %eax,0x44(%rsp)
   180002751:	eb c1                	jmp    0x180002714
   180002753:	83 7c 24 44 00       	cmpl   $0x0,0x44(%rsp)
   180002758:	75 02                	jne    0x18000275c
   18000275a:	eb 50                	jmp    0x1800027ac
   18000275c:	8b 44 24 44          	mov    0x44(%rsp),%eax
   180002760:	ff c0                	inc    %eax
   180002762:	48 98                	cltq
   180002764:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   18000276b:	00 
   18000276c:	48 03 c8             	add    %rax,%rcx
   18000276f:	48 8b c1             	mov    %rcx,%rax
   180002772:	48 8b 94 24 00 01 00 	mov    0x100(%rsp),%rdx
   180002779:	00 
   18000277a:	48 8b c8             	mov    %rax,%rcx
   18000277d:	e8 f4 bd 00 00       	call   0x18000e576
   180002782:	ba 00 80 00 00       	mov    $0x8000,%edx
   180002787:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   18000278e:	00 
   18000278f:	e8 cc ee ff ff       	call   0x180001660
   180002794:	89 84 24 90 00 00 00 	mov    %eax,0x90(%rsp)
   18000279b:	83 bc 24 90 00 00 00 	cmpl   $0xffffffff,0x90(%rsp)
   1800027a2:	ff 
   1800027a3:	74 02                	je     0x1800027a7
   1800027a5:	eb 05                	jmp    0x1800027ac
   1800027a7:	e9 53 ff ff ff       	jmp    0x1800026ff
   1800027ac:	83 bc 24 90 00 00 00 	cmpl   $0xffffffff,0x90(%rsp)
   1800027b3:	ff 
   1800027b4:	75 7c                	jne    0x180002832
   1800027b6:	48 8b 8c 24 00 01 00 	mov    0x100(%rsp),%rcx
   1800027bd:	00 
   1800027be:	e8 b9 bd 00 00       	call   0x18000e57c
   1800027c3:	48 ff c0             	inc    %rax
   1800027c6:	48 8b c8             	mov    %rax,%rcx
   1800027c9:	e8 00 ad 00 00       	call   0x18000d4ce
   1800027ce:	48 89 84 24 88 00 00 	mov    %rax,0x88(%rsp)
   1800027d5:	00 
   1800027d6:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   1800027dd:	00 
   1800027de:	e8 5d 1c 00 00       	call   0x180004440
   1800027e3:	48 8b 94 24 00 01 00 	mov    0x100(%rsp),%rdx
   1800027ea:	00 
   1800027eb:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   1800027f2:	00 
   1800027f3:	e8 7e bd 00 00       	call   0x18000e576
   1800027f8:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800027fd:	e8 be 7d 00 00       	call   0x18000a5c0
   180002802:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180002807:	e8 ce ac 00 00       	call   0x18000d4da
   18000280c:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180002811:	e8 c4 ac 00 00       	call   0x18000d4da
   180002816:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   18000281b:	e8 ba ac 00 00       	call   0x18000d4da
   180002820:	48 8b 94 24 88 00 00 	mov    0x88(%rsp),%rdx
   180002827:	00 
   180002828:	b9 0d 00 00 00       	mov    $0xd,%ecx
   18000282d:	e8 4e 1c 00 00       	call   0x180004480
   180002832:	c7 84 24 94 00 00 00 	movl   $0x0,0x94(%rsp)
   180002839:	00 00 00 00 
   18000283d:	c7 44 24 60 00 28 00 	movl   $0x2800,0x60(%rsp)
   180002844:	00 
   180002845:	8b 44 24 60          	mov    0x60(%rsp),%eax
   180002849:	8b c8                	mov    %eax,%ecx
   18000284b:	e8 7e ac 00 00       	call   0x18000d4ce
   180002850:	48 89 84 24 f8 00 00 	mov    %rax,0xf8(%rsp)
   180002857:	00 
   180002858:	48 8b 8c 24 f8 00 00 	mov    0xf8(%rsp),%rcx
   18000285f:	00 
   180002860:	e8 db 1b 00 00       	call   0x180004440
   180002865:	8b 84 24 94 00 00 00 	mov    0x94(%rsp),%eax
   18000286c:	8b 4c 24 60          	mov    0x60(%rsp),%ecx
   180002870:	2b c8                	sub    %eax,%ecx
   180002872:	8b c1                	mov    %ecx,%eax
   180002874:	3d 00 04 00 00       	cmp    $0x400,%eax
   180002879:	73 32                	jae    0x1800028ad
   18000287b:	8b 44 24 60          	mov    0x60(%rsp),%eax
   18000287f:	d1 e0                	shl    %eax
   180002881:	89 44 24 60          	mov    %eax,0x60(%rsp)
   180002885:	8b 44 24 60          	mov    0x60(%rsp),%eax
   180002889:	8b d0                	mov    %eax,%edx
   18000288b:	48 8b 8c 24 f8 00 00 	mov    0xf8(%rsp),%rcx
   180002892:	00 
   180002893:	e8 3c ac 00 00       	call   0x18000d4d4
   180002898:	48 89 84 24 f8 00 00 	mov    %rax,0xf8(%rsp)
   18000289f:	00 
   1800028a0:	48 8b 8c 24 f8 00 00 	mov    0xf8(%rsp),%rcx
   1800028a7:	00 
   1800028a8:	e8 93 1b 00 00       	call   0x180004440
   1800028ad:	8b 84 24 94 00 00 00 	mov    0x94(%rsp),%eax
   1800028b4:	48 8b 8c 24 f8 00 00 	mov    0xf8(%rsp),%rcx
   1800028bb:	00 
   1800028bc:	48 03 c8             	add    %rax,%rcx
   1800028bf:	48 8b c1             	mov    %rcx,%rax
   1800028c2:	41 b8 00 04 00 00    	mov    $0x400,%r8d
   1800028c8:	48 8b d0             	mov    %rax,%rdx
   1800028cb:	8b 8c 24 90 00 00 00 	mov    0x90(%rsp),%ecx
   1800028d2:	e8 15 ac 00 00       	call   0x18000d4ec
   1800028d7:	89 44 24 44          	mov    %eax,0x44(%rsp)
   1800028db:	8b 44 24 44          	mov    0x44(%rsp),%eax
   1800028df:	8b 8c 24 94 00 00 00 	mov    0x94(%rsp),%ecx
   1800028e6:	03 c8                	add    %eax,%ecx
   1800028e8:	8b c1                	mov    %ecx,%eax
   1800028ea:	89 84 24 94 00 00 00 	mov    %eax,0x94(%rsp)
   1800028f1:	81 7c 24 44 00 04 00 	cmpl   $0x400,0x44(%rsp)
   1800028f8:	00 
   1800028f9:	0f 84 66 ff ff ff    	je     0x180002865
   1800028ff:	8b 8c 24 90 00 00 00 	mov    0x90(%rsp),%ecx
   180002906:	e8 db ab 00 00       	call   0x18000d4e6
   18000290b:	8b 84 24 94 00 00 00 	mov    0x94(%rsp),%eax
   180002912:	48 83 f8 08          	cmp    $0x8,%rax
   180002916:	73 32                	jae    0x18000294a
   180002918:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   18000291d:	e8 9e 7c 00 00       	call   0x18000a5c0
   180002922:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180002927:	e8 ae ab 00 00       	call   0x18000d4da
   18000292c:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180002931:	e8 a4 ab 00 00       	call   0x18000d4da
   180002936:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   18000293b:	e8 9a ab 00 00       	call   0x18000d4da
   180002940:	b9 06 00 00 00       	mov    $0x6,%ecx
   180002945:	e8 36 1b 00 00       	call   0x180004480
   18000294a:	48 8b 0d 27 07 01 00 	mov    0x10727(%rip),%rcx        # 0x180013078
   180002951:	e8 26 bc 00 00       	call   0x18000e57c
   180002956:	89 84 24 c8 00 00 00 	mov    %eax,0xc8(%rsp)
   18000295d:	8b 84 24 c8 00 00 00 	mov    0xc8(%rsp),%eax
   180002964:	83 c0 11             	add    $0x11,%eax
   180002967:	8b c0                	mov    %eax,%eax
   180002969:	8b c8                	mov    %eax,%ecx
   18000296b:	e8 5e ab 00 00       	call   0x18000d4ce
   180002970:	48 89 84 24 b8 01 00 	mov    %rax,0x1b8(%rsp)
   180002977:	00 
   180002978:	48 8b 8c 24 b8 01 00 	mov    0x1b8(%rsp),%rcx
   18000297f:	00 
   180002980:	e8 bb 1a 00 00       	call   0x180004440
   180002985:	48 8b 15 ec 06 01 00 	mov    0x106ec(%rip),%rdx        # 0x180013078
   18000298c:	48 8b 8c 24 b8 01 00 	mov    0x1b8(%rsp),%rcx
   180002993:	00 
   180002994:	e8 dd bb 00 00       	call   0x18000e576
   180002999:	48 83 bc 24 50 01 00 	cmpq   $0x0,0x150(%rsp)
   1800029a0:	00 00 
   1800029a2:	74 55                	je     0x1800029f9
   1800029a4:	8b 84 24 c8 00 00 00 	mov    0xc8(%rsp),%eax
   1800029ab:	48 8b 8c 24 b8 01 00 	mov    0x1b8(%rsp),%rcx
   1800029b2:	00 
   1800029b3:	48 03 c8             	add    %rax,%rcx
   1800029b6:	48 8b c1             	mov    %rcx,%rax
   1800029b9:	48 89 84 24 c8 02 00 	mov    %rax,0x2c8(%rsp)
   1800029c0:	00 
   1800029c1:	48 8b 8c 24 50 01 00 	mov    0x150(%rsp),%rcx
   1800029c8:	00 
   1800029c9:	e8 ae bb 00 00       	call   0x18000e57c
   1800029ce:	48 8b 8c 24 c8 02 00 	mov    0x2c8(%rsp),%rcx
   1800029d5:	00 
   1800029d6:	4c 8b c1             	mov    %rcx,%r8
   1800029d9:	8b d0                	mov    %eax,%edx
   1800029db:	48 8b 8c 24 50 01 00 	mov    0x150(%rsp),%rcx
   1800029e2:	00 
   1800029e3:	e8 78 81 00 00       	call   0x18000ab60
   1800029e8:	8b 84 24 c8 00 00 00 	mov    0xc8(%rsp),%eax
   1800029ef:	83 c0 10             	add    $0x10,%eax
   1800029f2:	89 84 24 c8 00 00 00 	mov    %eax,0xc8(%rsp)
   1800029f9:	48 8b 84 24 f8 00 00 	mov    0xf8(%rsp),%rax
   180002a00:	00 
   180002a01:	48 89 84 24 e8 00 00 	mov    %rax,0xe8(%rsp)
   180002a08:	00 
   180002a09:	48 8b 84 24 e8 00 00 	mov    0xe8(%rsp),%rax
   180002a10:	00 
   180002a11:	8b 00                	mov    (%rax),%eax
   180002a13:	89 44 24 60          	mov    %eax,0x60(%rsp)
   180002a17:	8b 4c 24 60          	mov    0x60(%rsp),%ecx
   180002a1b:	e8 e0 e5 ff ff       	call   0x180001000
   180002a20:	89 44 24 60          	mov    %eax,0x60(%rsp)
   180002a24:	48 8b 84 24 e8 00 00 	mov    0xe8(%rsp),%rax
   180002a2b:	00 
   180002a2c:	48 83 c0 04          	add    $0x4,%rax
   180002a30:	48 89 84 24 e8 00 00 	mov    %rax,0xe8(%rsp)
   180002a37:	00 
   180002a38:	8b 44 24 60          	mov    0x60(%rsp),%eax
   180002a3c:	8b 8c 24 94 00 00 00 	mov    0x94(%rsp),%ecx
   180002a43:	48 83 e9 08          	sub    $0x8,%rcx
   180002a47:	48 3b c1             	cmp    %rcx,%rax
   180002a4a:	76 0f                	jbe    0x180002a5b
   180002a4c:	8b 84 24 94 00 00 00 	mov    0x94(%rsp),%eax
   180002a53:	48 83 e8 08          	sub    $0x8,%rax
   180002a57:	89 44 24 60          	mov    %eax,0x60(%rsp)
   180002a5b:	48 8b 84 24 e8 00 00 	mov    0xe8(%rsp),%rax
   180002a62:	00 
   180002a63:	8b 00                	mov    (%rax),%eax
   180002a65:	89 84 24 34 01 00 00 	mov    %eax,0x134(%rsp)
   180002a6c:	8b 8c 24 34 01 00 00 	mov    0x134(%rsp),%ecx
   180002a73:	e8 88 e5 ff ff       	call   0x180001000
   180002a78:	89 84 24 34 01 00 00 	mov    %eax,0x134(%rsp)
   180002a7f:	48 8b 84 24 e8 00 00 	mov    0xe8(%rsp),%rax
   180002a86:	00 
   180002a87:	48 83 c0 04          	add    $0x4,%rax
   180002a8b:	48 89 84 24 e8 00 00 	mov    %rax,0xe8(%rsp)
   180002a92:	00 
   180002a93:	8b 44 24 60          	mov    0x60(%rsp),%eax
   180002a97:	ff c8                	dec    %eax
   180002a99:	33 d2                	xor    %edx,%edx
   180002a9b:	b9 08 00 00 00       	mov    $0x8,%ecx
   180002aa0:	f7 f1                	div    %ecx
   180002aa2:	8d 04 c5 08 00 00 00 	lea    0x8(,%rax,8),%eax
   180002aa9:	89 84 24 b8 00 00 00 	mov    %eax,0xb8(%rsp)
   180002ab0:	8b 84 24 b8 00 00 00 	mov    0xb8(%rsp),%eax
   180002ab7:	83 c0 07             	add    $0x7,%eax
   180002aba:	8b c0                	mov    %eax,%eax
   180002abc:	8b c8                	mov    %eax,%ecx
   180002abe:	e8 0b aa 00 00       	call   0x18000d4ce
   180002ac3:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
   180002ac8:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180002acd:	e8 6e 19 00 00       	call   0x180004440
   180002ad2:	33 d2                	xor    %edx,%edx
   180002ad4:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180002ad9:	b9 08 00 00 00       	mov    $0x8,%ecx
   180002ade:	48 f7 f1             	div    %rcx
   180002ae1:	48 8b c2             	mov    %rdx,%rax
   180002ae4:	48 85 c0             	test   %rax,%rax
   180002ae7:	74 27                	je     0x180002b10
   180002ae9:	33 d2                	xor    %edx,%edx
   180002aeb:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180002af0:	b9 08 00 00 00       	mov    $0x8,%ecx
   180002af5:	48 f7 f1             	div    %rcx
   180002af8:	48 8b c2             	mov    %rdx,%rax
   180002afb:	b9 08 00 00 00       	mov    $0x8,%ecx
   180002b00:	48 2b c8             	sub    %rax,%rcx
   180002b03:	48 8b c1             	mov    %rcx,%rax
   180002b06:	48 89 84 24 90 02 00 	mov    %rax,0x290(%rsp)
   180002b0d:	00 
   180002b0e:	eb 0c                	jmp    0x180002b1c
   180002b10:	48 c7 84 24 90 02 00 	movq   $0x0,0x290(%rsp)
   180002b17:	00 00 00 00 00 
   180002b1c:	48 8b 84 24 90 02 00 	mov    0x290(%rsp),%rax
   180002b23:	00 
   180002b24:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180002b29:	48 03 c8             	add    %rax,%rcx
   180002b2c:	48 8b c1             	mov    %rcx,%rax
   180002b2f:	48 89 84 24 88 00 00 	mov    %rax,0x88(%rsp)
   180002b36:	00 
   180002b37:	8b 84 24 b8 00 00 00 	mov    0xb8(%rsp),%eax
   180002b3e:	44 8b c0             	mov    %eax,%r8d
   180002b41:	33 d2                	xor    %edx,%edx
   180002b43:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   180002b4a:	00 
   180002b4b:	e8 fc b9 00 00       	call   0x18000e54c
   180002b50:	8b 44 24 60          	mov    0x60(%rsp),%eax
   180002b54:	44 8b c0             	mov    %eax,%r8d
   180002b57:	48 8b 94 24 e8 00 00 	mov    0xe8(%rsp),%rdx
   180002b5e:	00 
   180002b5f:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   180002b66:	00 
   180002b67:	e8 34 ea ff ff       	call   0x1800015a0
   180002b6c:	44 8b 84 24 c8 00 00 	mov    0xc8(%rsp),%r8d
   180002b73:	00 
   180002b74:	48 8b 94 24 b8 01 00 	mov    0x1b8(%rsp),%rdx
   180002b7b:	00 
   180002b7c:	48 8d 8c 24 10 03 00 	lea    0x310(%rsp),%rcx
   180002b83:	00 
   180002b84:	e8 87 5f 00 00       	call   0x180008b10
   180002b89:	44 8b 44 24 60       	mov    0x60(%rsp),%r8d
   180002b8e:	48 8b 94 24 88 00 00 	mov    0x88(%rsp),%rdx
   180002b95:	00 
   180002b96:	48 8d 8c 24 10 03 00 	lea    0x310(%rsp),%rcx
   180002b9d:	00 
   180002b9e:	e8 7d 67 00 00       	call   0x180009320
   180002ba3:	48 8b 8c 24 b8 01 00 	mov    0x1b8(%rsp),%rcx
   180002baa:	00 
   180002bab:	e8 2a a9 00 00       	call   0x18000d4da
   180002bb0:	48 8b 84 24 88 00 00 	mov    0x88(%rsp),%rax
   180002bb7:	00 
   180002bb8:	48 89 84 24 e8 00 00 	mov    %rax,0xe8(%rsp)
   180002bbf:	00 
   180002bc0:	8b 54 24 60          	mov    0x60(%rsp),%edx
   180002bc4:	48 8b 8c 24 e8 00 00 	mov    0xe8(%rsp),%rcx
   180002bcb:	00 
   180002bcc:	e8 8f 6a 00 00       	call   0x180009660
   180002bd1:	39 84 24 34 01 00 00 	cmp    %eax,0x134(%rsp)
   180002bd8:	74 32                	je     0x180002c0c
   180002bda:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180002bdf:	e8 f6 a8 00 00       	call   0x18000d4da
   180002be4:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180002be9:	e8 ec a8 00 00       	call   0x18000d4da
   180002bee:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180002bf3:	e8 e2 a8 00 00       	call   0x18000d4da
   180002bf8:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180002bfd:	e8 d8 a8 00 00       	call   0x18000d4da
   180002c02:	b9 06 00 00 00       	mov    $0x6,%ecx
   180002c07:	e8 74 18 00 00       	call   0x180004480
   180002c0c:	8b 44 24 60          	mov    0x60(%rsp),%eax
   180002c10:	41 b8 02 00 00 00    	mov    $0x2,%r8d
   180002c16:	8b d0                	mov    %eax,%edx
   180002c18:	48 8b 8c 24 e8 00 00 	mov    0xe8(%rsp),%rcx
   180002c1f:	00 
   180002c20:	e8 0b 2c 00 00       	call   0x180005830
   180002c25:	48 89 84 24 98 02 00 	mov    %rax,0x298(%rsp)
   180002c2c:	00 
   180002c2d:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   180002c32:	48 8b 8c 24 98 02 00 	mov    0x298(%rsp),%rcx
   180002c39:	00 
   180002c3a:	e8 61 75 00 00       	call   0x18000a1a0
   180002c3f:	48 8b 8c 24 98 02 00 	mov    0x298(%rsp),%rcx
   180002c46:	00 
   180002c47:	e8 94 2c 00 00       	call   0x1800058e0
   180002c4c:	48 83 7c 24 38 00    	cmpq   $0x0,0x38(%rsp)
   180002c52:	0f 84 dd 00 00 00    	je     0x180002d35
   180002c58:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002c5d:	83 b8 e0 08 00 00 00 	cmpl   $0x0,0x8e0(%rax)
   180002c64:	0f 84 cb 00 00 00    	je     0x180002d35
   180002c6a:	8b 84 24 94 00 00 00 	mov    0x94(%rsp),%eax
   180002c71:	48 83 e8 08          	sub    $0x8,%rax
   180002c75:	8b 4c 24 60          	mov    0x60(%rsp),%ecx
   180002c79:	48 2b c1             	sub    %rcx,%rax
   180002c7c:	48 83 e8 02          	sub    $0x2,%rax
   180002c80:	89 84 24 88 01 00 00 	mov    %eax,0x188(%rsp)
   180002c87:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002c8c:	8b 8c 24 88 01 00 00 	mov    0x188(%rsp),%ecx
   180002c93:	39 88 e0 08 00 00    	cmp    %ecx,0x8e0(%rax)
   180002c99:	76 12                	jbe    0x180002cad
   180002c9b:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002ca0:	8b 8c 24 88 01 00 00 	mov    0x188(%rsp),%ecx
   180002ca7:	89 88 e0 08 00 00    	mov    %ecx,0x8e0(%rax)
   180002cad:	8b 44 24 60          	mov    0x60(%rsp),%eax
   180002cb1:	48 8b 8c 24 f8 00 00 	mov    0xf8(%rsp),%rcx
   180002cb8:	00 
   180002cb9:	48 8d 44 01 0a       	lea    0xa(%rcx,%rax,1),%rax
   180002cbe:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180002cc3:	8b 91 e0 08 00 00    	mov    0x8e0(%rcx),%edx
   180002cc9:	48 8b c8             	mov    %rax,%rcx
   180002ccc:	e8 8f 69 00 00       	call   0x180009660
   180002cd1:	89 84 24 08 02 00 00 	mov    %eax,0x208(%rsp)
   180002cd8:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002cdd:	8b 80 e4 08 00 00    	mov    0x8e4(%rax),%eax
   180002ce3:	39 84 24 08 02 00 00 	cmp    %eax,0x208(%rsp)
   180002cea:	74 49                	je     0x180002d35
   180002cec:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180002cf1:	e8 e4 a7 00 00       	call   0x18000d4da
   180002cf6:	48 8b 8c 24 f8 00 00 	mov    0xf8(%rsp),%rcx
   180002cfd:	00 
   180002cfe:	e8 d7 a7 00 00       	call   0x18000d4da
   180002d03:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180002d08:	e8 b3 78 00 00       	call   0x18000a5c0
   180002d0d:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180002d12:	e8 c3 a7 00 00       	call   0x18000d4da
   180002d17:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180002d1c:	e8 b9 a7 00 00       	call   0x18000d4da
   180002d21:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180002d26:	e8 af a7 00 00       	call   0x18000d4da
   180002d2b:	b9 06 00 00 00       	mov    $0x6,%ecx
   180002d30:	e8 4b 17 00 00       	call   0x180004480
   180002d35:	48 8b 8c 24 f8 00 00 	mov    0xf8(%rsp),%rcx
   180002d3c:	00 
   180002d3d:	e8 98 a7 00 00       	call   0x18000d4da
   180002d42:	48 83 7c 24 38 00    	cmpq   $0x0,0x38(%rsp)
   180002d48:	0f 84 04 0a 00 00    	je     0x180003752
   180002d4e:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002d53:	48 83 b8 b0 08 00 00 	cmpq   $0x0,0x8b0(%rax)
   180002d5a:	00 
   180002d5b:	75 14                	jne    0x180002d71
   180002d5d:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002d62:	48 8b 8c 24 28 02 00 	mov    0x228(%rsp),%rcx
   180002d69:	00 
   180002d6a:	48 89 88 b0 08 00 00 	mov    %rcx,0x8b0(%rax)
   180002d71:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002d76:	8b 90 b0 08 00 00    	mov    0x8b0(%rax),%edx
   180002d7c:	48 8d 0d 65 15 01 00 	lea    0x11565(%rip),%rcx        # 0x1800142e8
   180002d83:	e8 48 1f 00 00       	call   0x180004cd0
   180002d88:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002d8d:	83 b8 20 03 00 00 00 	cmpl   $0x0,0x320(%rax)
   180002d94:	0f 86 db 00 00 00    	jbe    0x180002e75
   180002d9a:	83 bc 24 80 00 00 00 	cmpl   $0x0,0x80(%rsp)
   180002da1:	00 
   180002da2:	75 0c                	jne    0x180002db0
   180002da4:	e8 f7 19 00 00       	call   0x1800047a0
   180002da9:	89 84 24 80 00 00 00 	mov    %eax,0x80(%rsp)
   180002db0:	83 bc 24 80 00 00 00 	cmpl   $0x0,0x80(%rsp)
   180002db7:	00 
   180002db8:	74 77                	je     0x180002e31
   180002dba:	c7 44 24 30 00 00 00 	movl   $0x0,0x30(%rsp)
   180002dc1:	00 
   180002dc2:	eb 0a                	jmp    0x180002dce
   180002dc4:	8b 44 24 30          	mov    0x30(%rsp),%eax
   180002dc8:	ff c0                	inc    %eax
   180002dca:	89 44 24 30          	mov    %eax,0x30(%rsp)
   180002dce:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002dd3:	8b 80 20 03 00 00    	mov    0x320(%rax),%eax
   180002dd9:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   180002ddd:	73 3d                	jae    0x180002e1c
   180002ddf:	8b 44 24 30          	mov    0x30(%rsp),%eax
   180002de3:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180002de8:	8b 44 c1 04          	mov    0x4(%rcx,%rax,8),%eax
   180002dec:	8b 8c 24 80 00 00 00 	mov    0x80(%rsp),%ecx
   180002df3:	23 c8                	and    %eax,%ecx
   180002df5:	8b c1                	mov    %ecx,%eax
   180002df7:	8b 4c 24 30          	mov    0x30(%rsp),%ecx
   180002dfb:	8b 54 24 30          	mov    0x30(%rsp),%edx
   180002dff:	4c 8b 44 24 38       	mov    0x38(%rsp),%r8
   180002e04:	4c 8b 4c 24 38       	mov    0x38(%rsp),%r9
   180002e09:	41 8b 54 d1 04       	mov    0x4(%r9,%rdx,8),%edx
   180002e0e:	41 8b 0c c8          	mov    (%r8,%rcx,8),%ecx
   180002e12:	23 ca                	and    %edx,%ecx
   180002e14:	3b c1                	cmp    %ecx,%eax
   180002e16:	75 02                	jne    0x180002e1a
   180002e18:	eb 02                	jmp    0x180002e1c
   180002e1a:	eb a8                	jmp    0x180002dc4
   180002e1c:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002e21:	8b 80 20 03 00 00    	mov    0x320(%rax),%eax
   180002e27:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   180002e2b:	75 02                	jne    0x180002e2f
   180002e2d:	eb 02                	jmp    0x180002e31
   180002e2f:	eb 44                	jmp    0x180002e75
   180002e31:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180002e36:	e8 85 77 00 00       	call   0x18000a5c0
   180002e3b:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   180002e41:	74 0a                	je     0x180002e4d
   180002e43:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180002e48:	e8 8d a6 00 00       	call   0x18000d4da
   180002e4d:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180002e52:	e8 83 a6 00 00       	call   0x18000d4da
   180002e57:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180002e5c:	e8 79 a6 00 00       	call   0x18000d4da
   180002e61:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180002e66:	e8 6f a6 00 00       	call   0x18000d4da
   180002e6b:	b9 01 00 00 00       	mov    $0x1,%ecx
   180002e70:	e8 0b 16 00 00       	call   0x180004480
   180002e75:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002e7a:	83 b8 a0 08 00 00 00 	cmpl   $0x0,0x8a0(%rax)
   180002e81:	0f 86 9d 01 00 00    	jbe    0x180003024
   180002e87:	48 83 bc 24 98 00 00 	cmpq   $0x0,0x98(%rsp)
   180002e8e:	00 00 
   180002e90:	75 0d                	jne    0x180002e9f
   180002e92:	e8 59 19 00 00       	call   0x1800047f0
   180002e97:	48 89 84 24 98 00 00 	mov    %rax,0x98(%rsp)
   180002e9e:	00 
   180002e9f:	48 83 bc 24 98 00 00 	cmpq   $0x0,0x98(%rsp)
   180002ea6:	00 00 
   180002ea8:	0f 84 32 01 00 00    	je     0x180002fe0
   180002eae:	48 8b 8c 24 98 00 00 	mov    0x98(%rsp),%rcx
   180002eb5:	00 
   180002eb6:	e8 c1 b6 00 00       	call   0x18000e57c
   180002ebb:	89 84 24 8c 01 00 00 	mov    %eax,0x18c(%rsp)
   180002ec2:	8b 94 24 8c 01 00 00 	mov    0x18c(%rsp),%edx
   180002ec9:	48 8b 8c 24 98 00 00 	mov    0x98(%rsp),%rcx
   180002ed0:	00 
   180002ed1:	e8 9a 1e 00 00       	call   0x180004d70
   180002ed6:	c7 44 24 30 00 00 00 	movl   $0x0,0x30(%rsp)
   180002edd:	00 
   180002ede:	eb 0a                	jmp    0x180002eea
   180002ee0:	8b 44 24 30          	mov    0x30(%rsp),%eax
   180002ee4:	ff c0                	inc    %eax
   180002ee6:	89 44 24 30          	mov    %eax,0x30(%rsp)
   180002eea:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002eef:	8b 80 a0 08 00 00    	mov    0x8a0(%rax),%eax
   180002ef5:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   180002ef9:	0f 83 cc 00 00 00    	jae    0x180002fcb
   180002eff:	8b 44 24 30          	mov    0x30(%rsp),%eax
   180002f03:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180002f08:	48 8b 8c c1 80 05 00 	mov    0x580(%rcx,%rax,8),%rcx
   180002f0f:	00 
   180002f10:	e8 67 b6 00 00       	call   0x18000e57c
   180002f15:	89 84 24 04 02 00 00 	mov    %eax,0x204(%rsp)
   180002f1c:	8b 44 24 30          	mov    0x30(%rsp),%eax
   180002f20:	8b 94 24 04 02 00 00 	mov    0x204(%rsp),%edx
   180002f27:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180002f2c:	48 8b 8c c1 80 05 00 	mov    0x580(%rcx,%rax,8),%rcx
   180002f33:	00 
   180002f34:	e8 37 1e 00 00       	call   0x180004d70
   180002f39:	8b 44 24 30          	mov    0x30(%rsp),%eax
   180002f3d:	45 33 c0             	xor    %r8d,%r8d
   180002f40:	48 8b 94 24 98 00 00 	mov    0x98(%rsp),%rdx
   180002f47:	00 
   180002f48:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180002f4d:	48 8b 8c c1 80 05 00 	mov    0x580(%rcx,%rax,8),%rcx
   180002f54:	00 
   180002f55:	e8 96 99 00 00       	call   0x18000c8f0
   180002f5a:	85 c0                	test   %eax,%eax
   180002f5c:	75 02                	jne    0x180002f60
   180002f5e:	eb 6b                	jmp    0x180002fcb
   180002f60:	48 63 84 24 8c 01 00 	movslq 0x18c(%rsp),%rax
   180002f67:	00 
   180002f68:	48 83 f8 05          	cmp    $0x5,%rax
   180002f6c:	72 58                	jb     0x180002fc6
   180002f6e:	41 b8 04 00 00 00    	mov    $0x4,%r8d
   180002f74:	48 8d 15 7d 13 01 00 	lea    0x1137d(%rip),%rdx        # 0x1800142f8
   180002f7b:	48 8b 8c 24 98 00 00 	mov    0x98(%rsp),%rcx
   180002f82:	00 
   180002f83:	ff 15 6f c2 00 00    	call   *0xc26f(%rip)        # 0x18000f1f8
   180002f89:	85 c0                	test   %eax,%eax
   180002f8b:	75 39                	jne    0x180002fc6
   180002f8d:	b8 01 00 00 00       	mov    $0x1,%eax
   180002f92:	48 6b c0 04          	imul   $0x4,%rax,%rax
   180002f96:	48 8b 8c 24 98 00 00 	mov    0x98(%rsp),%rcx
   180002f9d:	00 
   180002f9e:	48 03 c8             	add    %rax,%rcx
   180002fa1:	48 8b c1             	mov    %rcx,%rax
   180002fa4:	8b 4c 24 30          	mov    0x30(%rsp),%ecx
   180002fa8:	45 33 c0             	xor    %r8d,%r8d
   180002fab:	48 8b d0             	mov    %rax,%rdx
   180002fae:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002fb3:	48 8b 8c c8 80 05 00 	mov    0x580(%rax,%rcx,8),%rcx
   180002fba:	00 
   180002fbb:	e8 30 99 00 00       	call   0x18000c8f0
   180002fc0:	85 c0                	test   %eax,%eax
   180002fc2:	75 02                	jne    0x180002fc6
   180002fc4:	eb 05                	jmp    0x180002fcb
   180002fc6:	e9 15 ff ff ff       	jmp    0x180002ee0
   180002fcb:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180002fd0:	8b 80 a0 08 00 00    	mov    0x8a0(%rax),%eax
   180002fd6:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   180002fda:	75 02                	jne    0x180002fde
   180002fdc:	eb 02                	jmp    0x180002fe0
   180002fde:	eb 44                	jmp    0x180003024
   180002fe0:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180002fe5:	e8 d6 75 00 00       	call   0x18000a5c0
   180002fea:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   180002ff0:	74 0a                	je     0x180002ffc
   180002ff2:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180002ff7:	e8 de a4 00 00       	call   0x18000d4da
   180002ffc:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180003001:	e8 d4 a4 00 00       	call   0x18000d4da
   180003006:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   18000300b:	e8 ca a4 00 00       	call   0x18000d4da
   180003010:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180003015:	e8 c0 a4 00 00       	call   0x18000d4da
   18000301a:	b9 02 00 00 00       	mov    $0x2,%ecx
   18000301f:	e8 5c 14 00 00       	call   0x180004480
   180003024:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180003029:	83 b8 7c 05 00 00 00 	cmpl   $0x0,0x57c(%rax)
   180003030:	0f 86 80 01 00 00    	jbe    0x1800031b6
   180003036:	b9 c0 00 00 00       	mov    $0xc0,%ecx
   18000303b:	e8 8e a4 00 00       	call   0x18000d4ce
   180003040:	48 89 84 24 d8 01 00 	mov    %rax,0x1d8(%rsp)
   180003047:	00 
   180003048:	48 8b 8c 24 d8 01 00 	mov    0x1d8(%rsp),%rcx
   18000304f:	00 
   180003050:	e8 eb 13 00 00       	call   0x180004440
   180003055:	ba 20 00 00 00       	mov    $0x20,%edx
   18000305a:	48 8b 8c 24 d8 01 00 	mov    0x1d8(%rsp),%rcx
   180003061:	00 
   180003062:	e8 89 97 00 00       	call   0x18000c7f0
   180003067:	89 84 24 00 02 00 00 	mov    %eax,0x200(%rsp)
   18000306e:	c7 44 24 30 00 00 00 	movl   $0x0,0x30(%rsp)
   180003075:	00 
   180003076:	eb 0a                	jmp    0x180003082
   180003078:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000307c:	ff c0                	inc    %eax
   18000307e:	89 44 24 30          	mov    %eax,0x30(%rsp)
   180003082:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180003087:	8b 80 7c 05 00 00    	mov    0x57c(%rax),%eax
   18000308d:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   180003091:	0f 83 bd 00 00 00    	jae    0x180003154
   180003097:	c7 84 24 f4 00 00 00 	movl   $0x0,0xf4(%rsp)
   18000309e:	00 00 00 00 
   1800030a2:	eb 10                	jmp    0x1800030b4
   1800030a4:	8b 84 24 f4 00 00 00 	mov    0xf4(%rsp),%eax
   1800030ab:	ff c0                	inc    %eax
   1800030ad:	89 84 24 f4 00 00 00 	mov    %eax,0xf4(%rsp)
   1800030b4:	8b 84 24 00 02 00 00 	mov    0x200(%rsp),%eax
   1800030bb:	39 84 24 f4 00 00 00 	cmp    %eax,0xf4(%rsp)
   1800030c2:	0f 83 87 00 00 00    	jae    0x18000314f
   1800030c8:	c7 84 24 bc 00 00 00 	movl   $0x0,0xbc(%rsp)
   1800030cf:	00 00 00 00 
   1800030d3:	eb 10                	jmp    0x1800030e5
   1800030d5:	8b 84 24 bc 00 00 00 	mov    0xbc(%rsp),%eax
   1800030dc:	ff c0                	inc    %eax
   1800030de:	89 84 24 bc 00 00 00 	mov    %eax,0xbc(%rsp)
   1800030e5:	83 bc 24 bc 00 00 00 	cmpl   $0x6,0xbc(%rsp)
   1800030ec:	06 
   1800030ed:	7d 4f                	jge    0x18000313e
   1800030ef:	48 63 84 24 f4 00 00 	movslq 0xf4(%rsp),%rax
   1800030f6:	00 
   1800030f7:	48 6b c0 06          	imul   $0x6,%rax,%rax
   1800030fb:	48 8b 8c 24 d8 01 00 	mov    0x1d8(%rsp),%rcx
   180003102:	00 
   180003103:	48 03 c8             	add    %rax,%rcx
   180003106:	48 8b c1             	mov    %rcx,%rax
   180003109:	48 63 8c 24 bc 00 00 	movslq 0xbc(%rsp),%rcx
   180003110:	00 
   180003111:	0f b6 04 08          	movzbl (%rax,%rcx,1),%eax
   180003115:	8b 4c 24 30          	mov    0x30(%rsp),%ecx
   180003119:	48 6b c9 06          	imul   $0x6,%rcx,%rcx
   18000311d:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   180003122:	48 8d 8c 0a 24 03 00 	lea    0x324(%rdx,%rcx,1),%rcx
   180003129:	00 
   18000312a:	48 63 94 24 bc 00 00 	movslq 0xbc(%rsp),%rdx
   180003131:	00 
   180003132:	0f b6 0c 11          	movzbl (%rcx,%rdx,1),%ecx
   180003136:	3b c1                	cmp    %ecx,%eax
   180003138:	74 02                	je     0x18000313c
   18000313a:	eb 02                	jmp    0x18000313e
   18000313c:	eb 97                	jmp    0x1800030d5
   18000313e:	83 bc 24 bc 00 00 00 	cmpl   $0x6,0xbc(%rsp)
   180003145:	06 
   180003146:	75 02                	jne    0x18000314a
   180003148:	eb 0a                	jmp    0x180003154
   18000314a:	e9 55 ff ff ff       	jmp    0x1800030a4
   18000314f:	e9 24 ff ff ff       	jmp    0x180003078
   180003154:	48 8b 8c 24 d8 01 00 	mov    0x1d8(%rsp),%rcx
   18000315b:	00 
   18000315c:	e8 79 a3 00 00       	call   0x18000d4da
   180003161:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180003166:	8b 80 7c 05 00 00    	mov    0x57c(%rax),%eax
   18000316c:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   180003170:	75 44                	jne    0x1800031b6
   180003172:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180003177:	e8 44 74 00 00       	call   0x18000a5c0
   18000317c:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   180003182:	74 0a                	je     0x18000318e
   180003184:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180003189:	e8 4c a3 00 00       	call   0x18000d4da
   18000318e:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180003193:	e8 42 a3 00 00       	call   0x18000d4da
   180003198:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   18000319d:	e8 38 a3 00 00       	call   0x18000d4da
   1800031a2:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   1800031a7:	e8 2e a3 00 00       	call   0x18000d4da
   1800031ac:	b9 03 00 00 00       	mov    $0x3,%ecx
   1800031b1:	e8 ca 12 00 00       	call   0x180004480
   1800031b6:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   1800031bb:	83 b8 08 0c 00 00 00 	cmpl   $0x0,0xc08(%rax)
   1800031c2:	0f 86 50 01 00 00    	jbe    0x180003318
   1800031c8:	83 bc 24 c0 00 00 00 	cmpl   $0x6,0xc0(%rsp)
   1800031cf:	06 
   1800031d0:	7c 0d                	jl     0x1800031df
   1800031d2:	c7 84 24 90 01 00 00 	movl   $0x2,0x190(%rsp)
   1800031d9:	02 00 00 00 
   1800031dd:	eb 0b                	jmp    0x1800031ea
   1800031df:	c7 84 24 90 01 00 00 	movl   $0x1,0x190(%rsp)
   1800031e6:	01 00 00 00 
   1800031ea:	8b 84 24 90 01 00 00 	mov    0x190(%rsp),%eax
   1800031f1:	89 84 24 fc 01 00 00 	mov    %eax,0x1fc(%rsp)
   1800031f8:	8b 8c 24 fc 01 00 00 	mov    0x1fc(%rsp),%ecx
   1800031ff:	e8 5c 16 00 00       	call   0x180004860
   180003204:	48 89 84 24 d8 00 00 	mov    %rax,0xd8(%rsp)
   18000320b:	00 
   18000320c:	48 83 bc 24 d8 00 00 	cmpq   $0x0,0xd8(%rsp)
   180003213:	00 00 
   180003215:	0f 84 b9 00 00 00    	je     0x1800032d4
   18000321b:	48 8b 8c 24 d8 00 00 	mov    0xd8(%rsp),%rcx
   180003222:	00 
   180003223:	e8 54 b3 00 00       	call   0x18000e57c
   180003228:	89 84 24 a8 01 00 00 	mov    %eax,0x1a8(%rsp)
   18000322f:	c7 44 24 30 00 00 00 	movl   $0x0,0x30(%rsp)
   180003236:	00 
   180003237:	eb 0a                	jmp    0x180003243
   180003239:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000323d:	ff c0                	inc    %eax
   18000323f:	89 44 24 30          	mov    %eax,0x30(%rsp)
   180003243:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180003248:	8b 80 08 0c 00 00    	mov    0xc08(%rax),%eax
   18000324e:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   180003252:	73 5e                	jae    0x1800032b2
   180003254:	8b 44 24 30          	mov    0x30(%rsp),%eax
   180003258:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   18000325d:	48 8b 8c c1 e8 08 00 	mov    0x8e8(%rcx,%rax,8),%rcx
   180003264:	00 
   180003265:	e8 12 b3 00 00       	call   0x18000e57c
   18000326a:	89 84 24 f4 01 00 00 	mov    %eax,0x1f4(%rsp)
   180003271:	8b 84 24 f4 01 00 00 	mov    0x1f4(%rsp),%eax
   180003278:	39 84 24 a8 01 00 00 	cmp    %eax,0x1a8(%rsp)
   18000327f:	75 2f                	jne    0x1800032b0
   180003281:	48 63 84 24 a8 01 00 	movslq 0x1a8(%rsp),%rax
   180003288:	00 
   180003289:	8b 4c 24 30          	mov    0x30(%rsp),%ecx
   18000328d:	4c 8b c0             	mov    %rax,%r8
   180003290:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180003295:	48 8b 94 c8 e8 08 00 	mov    0x8e8(%rax,%rcx,8),%rdx
   18000329c:	00 
   18000329d:	48 8b 8c 24 d8 00 00 	mov    0xd8(%rsp),%rcx
   1800032a4:	00 
   1800032a5:	e8 96 b2 00 00       	call   0x18000e540
   1800032aa:	85 c0                	test   %eax,%eax
   1800032ac:	75 02                	jne    0x1800032b0
   1800032ae:	eb 02                	jmp    0x1800032b2
   1800032b0:	eb 87                	jmp    0x180003239
   1800032b2:	48 8b 8c 24 d8 00 00 	mov    0xd8(%rsp),%rcx
   1800032b9:	00 
   1800032ba:	e8 1b a2 00 00       	call   0x18000d4da
   1800032bf:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   1800032c4:	8b 80 08 0c 00 00    	mov    0xc08(%rax),%eax
   1800032ca:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   1800032ce:	75 02                	jne    0x1800032d2
   1800032d0:	eb 02                	jmp    0x1800032d4
   1800032d2:	eb 44                	jmp    0x180003318
   1800032d4:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800032d9:	e8 e2 72 00 00       	call   0x18000a5c0
   1800032de:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   1800032e4:	74 0a                	je     0x1800032f0
   1800032e6:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   1800032eb:	e8 ea a1 00 00       	call   0x18000d4da
   1800032f0:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   1800032f5:	e8 e0 a1 00 00       	call   0x18000d4da
   1800032fa:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   1800032ff:	e8 d6 a1 00 00       	call   0x18000d4da
   180003304:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180003309:	e8 cc a1 00 00       	call   0x18000d4da
   18000330e:	b9 04 00 00 00       	mov    $0x4,%ecx
   180003313:	e8 68 11 00 00       	call   0x180004480
   180003318:	48 83 bc 24 30 02 00 	cmpq   $0x0,0x230(%rsp)
   18000331f:	00 00 
   180003321:	0f 84 8a 01 00 00    	je     0x1800034b1
   180003327:	48 83 bc 24 98 00 00 	cmpq   $0x0,0x98(%rsp)
   18000332e:	00 00 
   180003330:	75 0d                	jne    0x18000333f
   180003332:	e8 b9 14 00 00       	call   0x1800047f0
   180003337:	48 89 84 24 98 00 00 	mov    %rax,0x98(%rsp)
   18000333e:	00 
   18000333f:	83 bc 24 80 00 00 00 	cmpl   $0x0,0x80(%rsp)
   180003346:	00 
   180003347:	75 0c                	jne    0x180003355
   180003349:	e8 52 14 00 00       	call   0x1800047a0
   18000334e:	89 84 24 80 00 00 00 	mov    %eax,0x80(%rsp)
   180003355:	48 83 bc 24 98 00 00 	cmpq   $0x0,0x98(%rsp)
   18000335c:	00 00 
   18000335e:	0f 85 4d 01 00 00    	jne    0x1800034b1
   180003364:	83 bc 24 80 00 00 00 	cmpl   $0x0,0x80(%rsp)
   18000336b:	00 
   18000336c:	0f 85 3f 01 00 00    	jne    0x1800034b1
   180003372:	48 c7 84 24 10 01 00 	movq   $0x0,0x110(%rsp)
   180003379:	00 00 00 00 00 
   18000337e:	48 c7 84 24 18 01 00 	movq   $0x0,0x118(%rsp)
   180003385:	00 00 00 00 00 
   18000338a:	48 8b 8c 24 30 02 00 	mov    0x230(%rsp),%rcx
   180003391:	00 
   180003392:	e8 29 16 00 00       	call   0x1800049c0
   180003397:	48 89 84 24 10 01 00 	mov    %rax,0x110(%rsp)
   18000339e:	00 
   18000339f:	48 83 bc 24 10 01 00 	cmpq   $0x0,0x110(%rsp)
   1800033a6:	00 00 
   1800033a8:	74 13                	je     0x1800033bd
   1800033aa:	48 8b 8c 24 10 01 00 	mov    0x110(%rsp),%rcx
   1800033b1:	00 
   1800033b2:	e8 c5 b1 00 00       	call   0x18000e57c
   1800033b7:	48 83 f8 20          	cmp    $0x20,%rax
   1800033bb:	74 02                	je     0x1800033bf
   1800033bd:	eb 4c                	jmp    0x18000340b
   1800033bf:	e8 dc 14 00 00       	call   0x1800048a0
   1800033c4:	48 89 84 24 18 01 00 	mov    %rax,0x118(%rsp)
   1800033cb:	00 
   1800033cc:	48 83 bc 24 18 01 00 	cmpq   $0x0,0x118(%rsp)
   1800033d3:	00 00 
   1800033d5:	74 13                	je     0x1800033ea
   1800033d7:	48 8b 8c 24 18 01 00 	mov    0x118(%rsp),%rcx
   1800033de:	00 
   1800033df:	e8 98 b1 00 00       	call   0x18000e57c
   1800033e4:	48 83 f8 20          	cmp    $0x20,%rax
   1800033e8:	74 02                	je     0x1800033ec
   1800033ea:	eb 1f                	jmp    0x18000340b
   1800033ec:	41 b8 20 00 00 00    	mov    $0x20,%r8d
   1800033f2:	48 8b 94 24 10 01 00 	mov    0x110(%rsp),%rdx
   1800033f9:	00 
   1800033fa:	48 8b 8c 24 18 01 00 	mov    0x118(%rsp),%rcx
   180003401:	00 
   180003402:	e8 39 b1 00 00       	call   0x18000e540
   180003407:	85 c0                	test   %eax,%eax
   180003409:	74 76                	je     0x180003481
   18000340b:	48 83 bc 24 10 01 00 	cmpq   $0x0,0x110(%rsp)
   180003412:	00 00 
   180003414:	74 0d                	je     0x180003423
   180003416:	48 8b 8c 24 10 01 00 	mov    0x110(%rsp),%rcx
   18000341d:	00 
   18000341e:	e8 b7 a0 00 00       	call   0x18000d4da
   180003423:	48 83 bc 24 18 01 00 	cmpq   $0x0,0x118(%rsp)
   18000342a:	00 00 
   18000342c:	74 0d                	je     0x18000343b
   18000342e:	48 8b 8c 24 18 01 00 	mov    0x118(%rsp),%rcx
   180003435:	00 
   180003436:	e8 9f a0 00 00       	call   0x18000d4da
   18000343b:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180003440:	e8 7b 71 00 00       	call   0x18000a5c0
   180003445:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   18000344b:	74 0a                	je     0x180003457
   18000344d:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180003452:	e8 83 a0 00 00       	call   0x18000d4da
   180003457:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   18000345c:	e8 79 a0 00 00       	call   0x18000d4da
   180003461:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180003466:	e8 6f a0 00 00       	call   0x18000d4da
   18000346b:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180003470:	e8 65 a0 00 00       	call   0x18000d4da
   180003475:	b9 05 00 00 00       	mov    $0x5,%ecx
   18000347a:	e8 01 10 00 00       	call   0x180004480
   18000347f:	eb 30                	jmp    0x1800034b1
   180003481:	48 83 bc 24 10 01 00 	cmpq   $0x0,0x110(%rsp)
   180003488:	00 00 
   18000348a:	74 0d                	je     0x180003499
   18000348c:	48 8b 8c 24 10 01 00 	mov    0x110(%rsp),%rcx
   180003493:	00 
   180003494:	e8 41 a0 00 00       	call   0x18000d4da
   180003499:	48 83 bc 24 18 01 00 	cmpq   $0x0,0x118(%rsp)
   1800034a0:	00 00 
   1800034a2:	74 0d                	je     0x1800034b1
   1800034a4:	48 8b 8c 24 18 01 00 	mov    0x118(%rsp),%rcx
   1800034ab:	00 
   1800034ac:	e8 29 a0 00 00       	call   0x18000d4da
   1800034b1:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   1800034b6:	48 83 b8 d8 08 00 00 	cmpq   $0x0,0x8d8(%rax)
   1800034bd:	00 
   1800034be:	0f 84 4f 01 00 00    	je     0x180003613
   1800034c4:	83 3d 49 12 01 00 00 	cmpl   $0x0,0x11249(%rip)        # 0x180014714
   1800034cb:	0f 85 42 01 00 00    	jne    0x180003613
   1800034d1:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   1800034d6:	48 8b 80 d8 08 00 00 	mov    0x8d8(%rax),%rax
   1800034dd:	48 89 84 24 d0 00 00 	mov    %rax,0xd0(%rsp)
   1800034e4:	00 
   1800034e5:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
   1800034ec:	00 
   1800034ed:	48 89 84 24 a0 02 00 	mov    %rax,0x2a0(%rsp)
   1800034f4:	00 
   1800034f5:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
   1800034fc:	00 
   1800034fd:	0f be 00             	movsbl (%rax),%eax
   180003500:	85 c0                	test   %eax,%eax
   180003502:	74 35                	je     0x180003539
   180003504:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
   18000350b:	00 
   18000350c:	0f be 00             	movsbl (%rax),%eax
   18000350f:	83 f8 2c             	cmp    $0x2c,%eax
   180003512:	74 25                	je     0x180003539
   180003514:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
   18000351b:	00 
   18000351c:	0f be 00             	movsbl (%rax),%eax
   18000351f:	83 f8 3b             	cmp    $0x3b,%eax
   180003522:	74 15                	je     0x180003539
   180003524:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
   18000352b:	00 
   18000352c:	48 ff c0             	inc    %rax
   18000352f:	48 89 84 24 d0 00 00 	mov    %rax,0xd0(%rsp)
   180003536:	00 
   180003537:	eb bc                	jmp    0x1800034f5
   180003539:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
   180003540:	00 
   180003541:	0f be 00             	movsbl (%rax),%eax
   180003544:	85 c0                	test   %eax,%eax
   180003546:	74 1e                	je     0x180003566
   180003548:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
   18000354f:	00 
   180003550:	c6 00 00             	movb   $0x0,(%rax)
   180003553:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
   18000355a:	00 
   18000355b:	48 ff c0             	inc    %rax
   18000355e:	48 89 84 24 d0 00 00 	mov    %rax,0xd0(%rsp)
   180003565:	00 
   180003566:	48 8d 94 24 a4 01 00 	lea    0x1a4(%rsp),%rdx
   18000356d:	00 
   18000356e:	48 8b 8c 24 a0 02 00 	mov    0x2a0(%rsp),%rcx
   180003575:	00 
   180003576:	e8 b5 72 00 00       	call   0x18000a830
   18000357b:	48 85 c0             	test   %rax,%rax
   18000357e:	75 1a                	jne    0x18000359a
   180003580:	48 8d 94 24 a4 01 00 	lea    0x1a4(%rsp),%rdx
   180003587:	00 
   180003588:	48 8b 8c 24 a0 02 00 	mov    0x2a0(%rsp),%rcx
   18000358f:	00 
   180003590:	e8 eb 70 00 00       	call   0x18000a680
   180003595:	48 85 c0             	test   %rax,%rax
   180003598:	74 19                	je     0x1800035b3
   18000359a:	8b 84 24 a4 01 00 00 	mov    0x1a4(%rsp),%eax
   1800035a1:	89 05 69 11 01 00    	mov    %eax,0x11169(%rip)        # 0x180014710
   1800035a7:	c7 05 63 11 01 00 01 	movl   $0x1,0x11163(%rip)        # 0x180014714
   1800035ae:	00 00 00 
   1800035b1:	eb 13                	jmp    0x1800035c6
   1800035b3:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
   1800035ba:	00 
   1800035bb:	0f be 00             	movsbl (%rax),%eax
   1800035be:	85 c0                	test   %eax,%eax
   1800035c0:	0f 85 1f ff ff ff    	jne    0x1800034e5
   1800035c6:	83 3d 47 11 01 00 00 	cmpl   $0x0,0x11147(%rip)        # 0x180014714
   1800035cd:	75 44                	jne    0x180003613
   1800035cf:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800035d4:	e8 e7 6f 00 00       	call   0x18000a5c0
   1800035d9:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   1800035df:	74 0a                	je     0x1800035eb
   1800035e1:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   1800035e6:	e8 ef 9e 00 00       	call   0x18000d4da
   1800035eb:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   1800035f0:	e8 e5 9e 00 00       	call   0x18000d4da
   1800035f5:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   1800035fa:	e8 db 9e 00 00       	call   0x18000d4da
   1800035ff:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180003604:	e8 d1 9e 00 00       	call   0x18000d4da
   180003609:	b9 14 00 00 00       	mov    $0x14,%ecx
   18000360e:	e8 6d 0e 00 00       	call   0x180004480
   180003613:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180003618:	48 83 b8 a8 08 00 00 	cmpq   $0x0,0x8a8(%rax)
   18000361f:	00 
   180003620:	0f 84 ba 00 00 00    	je     0x1800036e0
   180003626:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000362b:	8b 90 a8 08 00 00    	mov    0x8a8(%rax),%edx
   180003631:	48 8d 0d c8 0c 01 00 	lea    0x10cc8(%rip),%rcx        # 0x180014300
   180003638:	e8 93 16 00 00       	call   0x180004cd0
   18000363d:	48 8d 8c 24 e0 01 00 	lea    0x1e0(%rsp),%rcx
   180003644:	00 
   180003645:	e8 c6 d9 ff ff       	call   0x180001010
   18000364a:	48 63 05 bf 10 01 00 	movslq 0x110bf(%rip),%rax        # 0x180014710
   180003651:	48 8b 8c 24 e0 01 00 	mov    0x1e0(%rsp),%rcx
   180003658:	00 
   180003659:	48 03 c8             	add    %rax,%rcx
   18000365c:	48 8b c1             	mov    %rcx,%rax
   18000365f:	48 89 84 24 e0 01 00 	mov    %rax,0x1e0(%rsp)
   180003666:	00 
   180003667:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000366c:	48 8b 8c 24 e0 01 00 	mov    0x1e0(%rsp),%rcx
   180003673:	00 
   180003674:	48 8b 80 b0 08 00 00 	mov    0x8b0(%rax),%rax
   18000367b:	48 2b c1             	sub    %rcx,%rax
   18000367e:	48 3d 80 51 01 00    	cmp    $0x15180,%rax
   180003684:	7f 16                	jg     0x18000369c
   180003686:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000368b:	48 8b 80 a8 08 00 00 	mov    0x8a8(%rax),%rax
   180003692:	48 39 84 24 e0 01 00 	cmp    %rax,0x1e0(%rsp)
   180003699:	00 
   18000369a:	7c 44                	jl     0x1800036e0
   18000369c:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800036a1:	e8 1a 6f 00 00       	call   0x18000a5c0
   1800036a6:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   1800036ac:	74 0a                	je     0x1800036b8
   1800036ae:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   1800036b3:	e8 22 9e 00 00       	call   0x18000d4da
   1800036b8:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   1800036bd:	e8 18 9e 00 00       	call   0x18000d4da
   1800036c2:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   1800036c7:	e8 0e 9e 00 00       	call   0x18000d4da
   1800036cc:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   1800036d1:	e8 04 9e 00 00       	call   0x18000d4da
   1800036d6:	b9 09 00 00 00       	mov    $0x9,%ecx
   1800036db:	e8 a0 0d 00 00       	call   0x180004480
   1800036e0:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   1800036e5:	83 b8 d0 08 00 00 00 	cmpl   $0x0,0x8d0(%rax)
   1800036ec:	74 64                	je     0x180003752
   1800036ee:	c7 44 24 30 00 00 00 	movl   $0x0,0x30(%rsp)
   1800036f5:	00 
   1800036f6:	eb 0a                	jmp    0x180003702
   1800036f8:	8b 44 24 30          	mov    0x30(%rsp),%eax
   1800036fc:	ff c0                	inc    %eax
   1800036fe:	89 44 24 30          	mov    %eax,0x30(%rsp)
   180003702:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180003707:	8b 80 d0 08 00 00    	mov    0x8d0(%rax),%eax
   18000370d:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   180003711:	73 3f                	jae    0x180003752
   180003713:	8b 44 24 30          	mov    0x30(%rsp),%eax
   180003717:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   18000371c:	48 8b 89 c8 08 00 00 	mov    0x8c8(%rcx),%rcx
   180003723:	8b 54 24 30          	mov    0x30(%rsp),%edx
   180003727:	48 89 94 24 d0 02 00 	mov    %rdx,0x2d0(%rsp)
   18000372e:	00 
   18000372f:	4c 8b 44 24 38       	mov    0x38(%rsp),%r8
   180003734:	4d 8b 80 c0 08 00 00 	mov    0x8c0(%r8),%r8
   18000373b:	48 8b 14 c1          	mov    (%rcx,%rax,8),%rdx
   18000373f:	48 8b 84 24 d0 02 00 	mov    0x2d0(%rsp),%rax
   180003746:	00 
   180003747:	49 8b 0c c0          	mov    (%r8,%rax,8),%rcx
   18000374b:	e8 c0 14 00 00       	call   0x180004c10
   180003750:	eb a6                	jmp    0x1800036f8
   180003752:	c7 05 e4 15 01 00 00 	movl   $0x0,0x115e4(%rip)        # 0x180014d40
   180003759:	00 00 00 
   18000375c:	8b 84 24 c4 00 00 00 	mov    0xc4(%rsp),%eax
   180003763:	41 b8 02 00 00 00    	mov    $0x2,%r8d
   180003769:	8b d0                	mov    %eax,%edx
   18000376b:	48 8b 8c 24 e8 01 00 	mov    0x1e8(%rsp),%rcx
   180003772:	00 
   180003773:	e8 b8 20 00 00       	call   0x180005830
   180003778:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
   18000377d:	48 83 7c 24 48 00    	cmpq   $0x0,0x48(%rsp)
   180003783:	0f 84 8c 01 00 00    	je     0x180003915
   180003789:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000378e:	e8 ed 35 00 00       	call   0x180006d80
   180003793:	89 84 24 38 01 00 00 	mov    %eax,0x138(%rsp)
   18000379a:	83 bc 24 38 01 00 00 	cmpl   $0x0,0x138(%rsp)
   1800037a1:	00 
   1800037a2:	0f 84 0c 01 00 00    	je     0x1800038b4
   1800037a8:	83 bc 24 c0 00 00 00 	cmpl   $0x3,0xc0(%rsp)
   1800037af:	03 
   1800037b0:	7c 10                	jl     0x1800037c2
   1800037b2:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   1800037b7:	e8 c4 35 00 00       	call   0x180006d80
   1800037bc:	89 05 7e 15 01 00    	mov    %eax,0x1157e(%rip)        # 0x180014d40
   1800037c2:	83 3d 77 15 01 00 05 	cmpl   $0x5,0x11577(%rip)        # 0x180014d40
   1800037c9:	77 68                	ja     0x180003833
   1800037cb:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   1800037d0:	e8 ab 35 00 00       	call   0x180006d80
   1800037d5:	89 84 24 c4 00 00 00 	mov    %eax,0xc4(%rsp)
   1800037dc:	83 bc 24 38 01 00 00 	cmpl   $0x20,0x138(%rsp)
   1800037e3:	20 
   1800037e4:	75 32                	jne    0x180003818
   1800037e6:	8b 15 54 15 01 00    	mov    0x11554(%rip),%edx        # 0x180014d40
   1800037ec:	48 8d 0d 1d 0b 01 00 	lea    0x10b1d(%rip),%rcx        # 0x180014310
   1800037f3:	e8 d8 14 00 00       	call   0x180004cd0
   1800037f8:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   1800037fd:	48 8b 00             	mov    (%rax),%rax
   180003800:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180003805:	48 03 41 10          	add    0x10(%rcx),%rax
   180003809:	48 89 84 24 e8 01 00 	mov    %rax,0x1e8(%rsp)
   180003810:	00 
   180003811:	e9 9e 00 00 00       	jmp    0x1800038b4
   180003816:	eb 19                	jmp    0x180003831
   180003818:	8b 84 24 c4 00 00 00 	mov    0xc4(%rsp),%eax
   18000381f:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180003824:	48 03 41 10          	add    0x10(%rcx),%rax
   180003828:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000382d:	48 89 41 10          	mov    %rax,0x10(%rcx)
   180003831:	eb 0a                	jmp    0x18000383d
   180003833:	c7 05 0f 0f 01 00 04 	movl   $0x4,0x10f0f(%rip)        # 0x18001474c
   18000383a:	00 00 00 
   18000383d:	83 3d 08 0f 01 00 00 	cmpl   $0x0,0x10f08(%rip)        # 0x18001474c
   180003844:	74 69                	je     0x1800038af
   180003846:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   18000384b:	e8 8a 9c 00 00       	call   0x18000d4da
   180003850:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180003855:	e8 66 6d 00 00       	call   0x18000a5c0
   18000385a:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   180003860:	74 0a                	je     0x18000386c
   180003862:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180003867:	e8 6e 9c 00 00       	call   0x18000d4da
   18000386c:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180003871:	e8 64 9c 00 00       	call   0x18000d4da
   180003876:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   18000387b:	e8 5a 9c 00 00       	call   0x18000d4da
   180003880:	83 3d c5 0e 01 00 04 	cmpl   $0x4,0x10ec5(%rip)        # 0x18001474c
   180003887:	75 14                	jne    0x18000389d
   180003889:	e8 6a 9c 00 00       	call   0x18000d4f8
   18000388e:	48 8b d0             	mov    %rax,%rdx
   180003891:	b9 13 00 00 00       	mov    $0x13,%ecx
   180003896:	e8 e5 0b 00 00       	call   0x180004480
   18000389b:	eb 12                	jmp    0x1800038af
   18000389d:	e8 56 9c 00 00       	call   0x18000d4f8
   1800038a2:	48 8b d0             	mov    %rax,%rdx
   1800038a5:	b9 0b 00 00 00       	mov    $0xb,%ecx
   1800038aa:	e8 d1 0b 00 00       	call   0x180004480
   1800038af:	e9 d5 fe ff ff       	jmp    0x180003789
   1800038b4:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   1800038b9:	e8 22 20 00 00       	call   0x1800058e0
   1800038be:	83 bc 24 38 01 00 00 	cmpl   $0x0,0x138(%rsp)
   1800038c5:	00 
   1800038c6:	75 4b                	jne    0x180003913
   1800038c8:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   1800038cd:	e8 08 9c 00 00       	call   0x18000d4da
   1800038d2:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800038d7:	e8 e4 6c 00 00       	call   0x18000a5c0
   1800038dc:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   1800038e2:	74 0a                	je     0x1800038ee
   1800038e4:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   1800038e9:	e8 ec 9b 00 00       	call   0x18000d4da
   1800038ee:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   1800038f3:	e8 e2 9b 00 00       	call   0x18000d4da
   1800038f8:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   1800038fd:	e8 d8 9b 00 00       	call   0x18000d4da
   180003902:	48 8b 15 77 b9 00 00 	mov    0xb977(%rip),%rdx        # 0x18000f280
   180003909:	b9 07 00 00 00       	mov    $0x7,%ecx
   18000390e:	e8 6d 0b 00 00       	call   0x180004480
   180003913:	eb 44                	jmp    0x180003959
   180003915:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   18000391a:	e8 bb 9b 00 00       	call   0x18000d4da
   18000391f:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180003924:	e8 97 6c 00 00       	call   0x18000a5c0
   180003929:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   18000392f:	74 0a                	je     0x18000393b
   180003931:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180003936:	e8 9f 9b 00 00       	call   0x18000d4da
   18000393b:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180003940:	e8 95 9b 00 00       	call   0x18000d4da
   180003945:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   18000394a:	e8 8b 9b 00 00       	call   0x18000d4da
   18000394f:	b9 ff 00 00 00       	mov    $0xff,%ecx
   180003954:	e8 27 0b 00 00       	call   0x180004480
   180003959:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000395e:	48 83 b8 b8 08 00 00 	cmpq   $0x0,0x8b8(%rax)
   180003965:	00 
   180003966:	74 46                	je     0x1800039ae
   180003968:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000396d:	48 8b 88 b8 08 00 00 	mov    0x8b8(%rax),%rcx
   180003974:	e8 03 ac 00 00       	call   0x18000e57c
   180003979:	48 ff c0             	inc    %rax
   18000397c:	48 8b d0             	mov    %rax,%rdx
   18000397f:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180003984:	e8 4b 9b 00 00       	call   0x18000d4d4
   180003989:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
   18000398e:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180003993:	e8 a8 0a 00 00       	call   0x180004440
   180003998:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000399d:	48 8b 90 b8 08 00 00 	mov    0x8b8(%rax),%rdx
   1800039a4:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   1800039a9:	e8 c8 ab 00 00       	call   0x18000e576
   1800039ae:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   1800039b3:	e8 c4 ab 00 00       	call   0x18000e57c
   1800039b8:	44 8b c0             	mov    %eax,%r8d
   1800039bb:	48 8b 54 24 58       	mov    0x58(%rsp),%rdx
   1800039c0:	48 8d 8c 24 10 03 00 	lea    0x310(%rsp),%rcx
   1800039c7:	00 
   1800039c8:	e8 43 51 00 00       	call   0x180008b10
   1800039cd:	44 8b 84 24 c4 00 00 	mov    0xc4(%rsp),%r8d
   1800039d4:	00 
   1800039d5:	48 8b 94 24 e8 01 00 	mov    0x1e8(%rsp),%rdx
   1800039dc:	00 
   1800039dd:	48 8d 8c 24 10 03 00 	lea    0x310(%rsp),%rcx
   1800039e4:	00 
   1800039e5:	e8 36 59 00 00       	call   0x180009320
   1800039ea:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   1800039ef:	e8 e6 9a 00 00       	call   0x18000d4da
   1800039f4:	48 8b 84 24 e8 01 00 	mov    0x1e8(%rsp),%rax
   1800039fb:	00 
   1800039fc:	48 89 84 24 b0 00 00 	mov    %rax,0xb0(%rsp)
   180003a03:	00 
   180003a04:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   180003a0b:	00 
   180003a0c:	8b 08                	mov    (%rax),%ecx
   180003a0e:	e8 ed d5 ff ff       	call   0x180001000
   180003a13:	89 84 24 3c 01 00 00 	mov    %eax,0x13c(%rsp)
   180003a1a:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   180003a21:	00 
   180003a22:	8b 48 04             	mov    0x4(%rax),%ecx
   180003a25:	e8 d6 d5 ff ff       	call   0x180001000
   180003a2a:	89 44 24 70          	mov    %eax,0x70(%rsp)
   180003a2e:	8b 84 24 c4 00 00 00 	mov    0xc4(%rsp),%eax
   180003a35:	39 44 24 70          	cmp    %eax,0x70(%rsp)
   180003a39:	76 0b                	jbe    0x180003a46
   180003a3b:	8b 84 24 c4 00 00 00 	mov    0xc4(%rsp),%eax
   180003a42:	89 44 24 70          	mov    %eax,0x70(%rsp)
   180003a46:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   180003a4d:	00 
   180003a4e:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
   180003a54:	8b 54 24 70          	mov    0x70(%rsp),%edx
   180003a58:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180003a5f:	00 
   180003a60:	e8 fb 5b 00 00       	call   0x180009660
   180003a65:	89 84 24 40 01 00 00 	mov    %eax,0x140(%rsp)
   180003a6c:	8b 84 24 3c 01 00 00 	mov    0x13c(%rsp),%eax
   180003a73:	39 84 24 40 01 00 00 	cmp    %eax,0x140(%rsp)
   180003a7a:	74 42                	je     0x180003abe
   180003a7c:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180003a81:	e8 3a 6b 00 00       	call   0x18000a5c0
   180003a86:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   180003a8c:	74 0a                	je     0x180003a98
   180003a8e:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180003a93:	e8 42 9a 00 00       	call   0x18000d4da
   180003a98:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180003a9d:	e8 38 9a 00 00       	call   0x18000d4da
   180003aa2:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180003aa7:	e8 2e 9a 00 00       	call   0x18000d4da
   180003aac:	e8 47 9a 00 00       	call   0x18000d4f8
   180003ab1:	48 8b d0             	mov    %rax,%rdx
   180003ab4:	b9 0c 00 00 00       	mov    $0xc,%ecx
   180003ab9:	e8 c2 09 00 00       	call   0x180004480
   180003abe:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180003ac3:	e8 f8 6a 00 00       	call   0x18000a5c0
   180003ac8:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   180003ace:	74 0a                	je     0x180003ada
   180003ad0:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180003ad5:	e8 00 9a 00 00       	call   0x18000d4da
   180003ada:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180003adf:	e8 f6 99 00 00       	call   0x18000d4da
   180003ae4:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   180003aeb:	00 
   180003aec:	8b 48 08             	mov    0x8(%rax),%ecx
   180003aef:	e8 0c d5 ff ff       	call   0x180001000
   180003af4:	89 44 24 74          	mov    %eax,0x74(%rsp)
   180003af8:	83 7c 24 74 00       	cmpl   $0x0,0x74(%rsp)
   180003afd:	75 4b                	jne    0x180003b4a
   180003aff:	8b 44 24 70          	mov    0x70(%rsp),%eax
   180003b03:	48 83 e8 0f          	sub    $0xf,%rax
   180003b07:	89 44 24 74          	mov    %eax,0x74(%rsp)
   180003b0b:	8b 44 24 74          	mov    0x74(%rsp),%eax
   180003b0f:	8b c8                	mov    %eax,%ecx
   180003b11:	e8 b8 99 00 00       	call   0x18000d4ce
   180003b16:	48 89 44 24 68       	mov    %rax,0x68(%rsp)
   180003b1b:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180003b20:	e8 1b 09 00 00       	call   0x180004440
   180003b25:	8b 44 24 74          	mov    0x74(%rsp),%eax
   180003b29:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180003b30:	00 
   180003b31:	48 83 c1 0c          	add    $0xc,%rcx
   180003b35:	44 8b c0             	mov    %eax,%r8d
   180003b38:	48 8b d1             	mov    %rcx,%rdx
   180003b3b:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180003b40:	e8 5b da ff ff       	call   0x1800015a0
   180003b45:	e9 97 00 00 00       	jmp    0x180003be1
   180003b4a:	8b 44 24 74          	mov    0x74(%rsp),%eax
   180003b4e:	8b c8                	mov    %eax,%ecx
   180003b50:	e8 79 99 00 00       	call   0x18000d4ce
   180003b55:	48 89 44 24 68       	mov    %rax,0x68(%rsp)
   180003b5a:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180003b5f:	e8 dc 08 00 00       	call   0x180004440
   180003b64:	8b 44 24 70          	mov    0x70(%rsp),%eax
   180003b68:	48 83 e8 0f          	sub    $0xf,%rax
   180003b6c:	89 44 24 70          	mov    %eax,0x70(%rsp)
   180003b70:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   180003b77:	00 
   180003b78:	48 83 c0 0c          	add    $0xc,%rax
   180003b7c:	48 c7 44 24 20 00 00 	movq   $0x0,0x20(%rsp)
   180003b83:	00 00 
   180003b85:	4c 8d 8c 24 f0 01 00 	lea    0x1f0(%rsp),%r9
   180003b8c:	00 
   180003b8d:	4c 8b 44 24 68       	mov    0x68(%rsp),%r8
   180003b92:	8b 54 24 70          	mov    0x70(%rsp),%edx
   180003b96:	48 8b c8             	mov    %rax,%rcx
   180003b99:	e8 12 5f 00 00       	call   0x180009ab0
   180003b9e:	89 84 24 a0 01 00 00 	mov    %eax,0x1a0(%rsp)
   180003ba5:	83 bc 24 a0 01 00 00 	cmpl   $0x0,0x1a0(%rsp)
   180003bac:	00 
   180003bad:	75 0d                	jne    0x180003bbc
   180003baf:	8b 84 24 f0 01 00 00 	mov    0x1f0(%rsp),%eax
   180003bb6:	39 44 24 74          	cmp    %eax,0x74(%rsp)
   180003bba:	74 25                	je     0x180003be1
   180003bbc:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180003bc1:	e8 14 99 00 00       	call   0x18000d4da
   180003bc6:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180003bcb:	e8 0a 99 00 00       	call   0x18000d4da
   180003bd0:	8b 94 24 a0 01 00 00 	mov    0x1a0(%rsp),%edx
   180003bd7:	b9 12 00 00 00       	mov    $0x12,%ecx
   180003bdc:	e8 9f 08 00 00       	call   0x180004480
   180003be1:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180003be6:	e8 ef 98 00 00       	call   0x18000d4da
   180003beb:	8b 44 24 74          	mov    0x74(%rsp),%eax
   180003bef:	41 b8 02 00 00 00    	mov    $0x2,%r8d
   180003bf5:	8b d0                	mov    %eax,%edx
   180003bf7:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180003bfc:	e8 2f 1c 00 00       	call   0x180005830
   180003c01:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
   180003c06:	48 83 7c 24 48 00    	cmpq   $0x0,0x48(%rsp)
   180003c0c:	0f 84 db 00 00 00    	je     0x180003ced
   180003c12:	c7 05 30 0b 01 00 00 	movl   $0x0,0x10b30(%rip)        # 0x18001474c
   180003c19:	00 00 00 
   180003c1c:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180003c21:	e8 5a 31 00 00       	call   0x180006d80
   180003c26:	8b c0                	mov    %eax,%eax
   180003c28:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180003c2d:	48 89 41 08          	mov    %rax,0x8(%rcx)
   180003c31:	48 83 3d 0f 0a 01 00 	cmpq   $0x0,0x10a0f(%rip)        # 0x180014648
   180003c38:	00 
   180003c39:	75 31                	jne    0x180003c6c
   180003c3b:	48 8b 8c 24 98 17 00 	mov    0x1798(%rsp),%rcx
   180003c42:	00 
   180003c43:	e8 d8 d9 ff ff       	call   0x180001620
   180003c48:	8b c8                	mov    %eax,%ecx
   180003c4a:	e8 51 99 00 00       	call   0x18000d5a0
   180003c4f:	48 89 05 f2 09 01 00 	mov    %rax,0x109f2(%rip)        # 0x180014648
   180003c56:	48 83 3d ea 09 01 00 	cmpq   $0x0,0x109ea(%rip)        # 0x180014648
   180003c5d:	00 
   180003c5e:	75 0c                	jne    0x180003c6c
   180003c60:	e8 41 99 00 00       	call   0x18000d5a6
   180003c65:	48 89 05 dc 09 01 00 	mov    %rax,0x109dc(%rip)        # 0x180014648
   180003c6c:	b9 10 00 00 00       	mov    $0x10,%ecx
   180003c71:	e8 58 98 00 00       	call   0x18000d4ce
   180003c76:	48 89 84 24 c0 01 00 	mov    %rax,0x1c0(%rsp)
   180003c7d:	00 
   180003c7e:	48 8b 8c 24 c0 01 00 	mov    0x1c0(%rsp),%rcx
   180003c85:	00 
   180003c86:	e8 b5 07 00 00       	call   0x180004440
   180003c8b:	e8 1c 99 00 00       	call   0x18000d5ac
   180003c90:	48 89 84 24 48 01 00 	mov    %rax,0x148(%rsp)
   180003c97:	00 
   180003c98:	48 8b 84 24 c0 01 00 	mov    0x1c0(%rsp),%rax
   180003c9f:	00 
   180003ca0:	48 8b 8c 24 48 01 00 	mov    0x148(%rsp),%rcx
   180003ca7:	00 
   180003ca8:	48 89 08             	mov    %rcx,(%rax)
   180003cab:	48 8b 8c 24 48 01 00 	mov    0x148(%rsp),%rcx
   180003cb2:	00 
   180003cb3:	e8 fa 98 00 00       	call   0x18000d5b2
   180003cb8:	48 8b 84 24 c0 01 00 	mov    0x1c0(%rsp),%rax
   180003cbf:	00 
   180003cc0:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%rax)
   180003cc7:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   180003ccc:	48 8b 8c 24 c0 01 00 	mov    0x1c0(%rsp),%rcx
   180003cd3:	00 
   180003cd4:	e8 97 33 00 00       	call   0x180007070
   180003cd9:	48 89 84 24 38 02 00 	mov    %rax,0x238(%rsp)
   180003ce0:	00 
   180003ce1:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180003ce6:	e8 f5 1b 00 00       	call   0x1800058e0
   180003ceb:	eb 0a                	jmp    0x180003cf7
   180003ced:	c7 05 55 0a 01 00 03 	movl   $0x3,0x10a55(%rip)        # 0x18001474c
   180003cf4:	00 00 00 
   180003cf7:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180003cfc:	e8 d9 97 00 00       	call   0x18000d4da
   180003d01:	48 c7 84 24 40 02 00 	movq   $0x14,0x240(%rsp)
   180003d08:	00 14 00 00 00 
   180003d0d:	83 3d 38 0a 01 00 00 	cmpl   $0x0,0x10a38(%rip)        # 0x18001474c
   180003d14:	0f 85 89 01 00 00    	jne    0x180003ea3
   180003d1a:	48 83 bc 24 38 02 00 	cmpq   $0x0,0x238(%rsp)
   180003d21:	00 00 
   180003d23:	0f 84 7a 01 00 00    	je     0x180003ea3
   180003d29:	e8 4e 98 00 00       	call   0x18000d57c
   180003d2e:	48 8b 40 20          	mov    0x20(%rax),%rax
   180003d32:	48 89 84 24 08 01 00 	mov    %rax,0x108(%rsp)
   180003d39:	00 
   180003d3a:	48 8b 84 24 08 01 00 	mov    0x108(%rsp),%rax
   180003d41:	00 
   180003d42:	48 8b 40 58          	mov    0x58(%rax),%rax
   180003d46:	48 89 84 24 00 03 00 	mov    %rax,0x300(%rsp)
   180003d4d:	00 
   180003d4e:	48 8b 84 24 08 01 00 	mov    0x108(%rsp),%rax
   180003d55:	00 
   180003d56:	48 8b 40 50          	mov    0x50(%rax),%rax
   180003d5a:	48 89 84 24 f8 02 00 	mov    %rax,0x2f8(%rsp)
   180003d61:	00 
   180003d62:	48 8b 84 24 08 01 00 	mov    0x108(%rsp),%rax
   180003d69:	00 
   180003d6a:	48 89 84 24 f0 02 00 	mov    %rax,0x2f0(%rsp)
   180003d71:	00 
   180003d72:	48 8b 84 24 08 01 00 	mov    0x108(%rsp),%rax
   180003d79:	00 
   180003d7a:	48 c7 40 58 00 00 00 	movq   $0x0,0x58(%rax)
   180003d81:	00 
   180003d82:	48 8b 84 24 08 01 00 	mov    0x108(%rsp),%rax
   180003d89:	00 
   180003d8a:	48 8b 8c 24 90 17 00 	mov    0x1790(%rsp),%rcx
   180003d91:	00 
   180003d92:	48 89 48 50          	mov    %rcx,0x50(%rax)
   180003d96:	48 8b 84 24 48 01 00 	mov    0x148(%rsp),%rax
   180003d9d:	00 
   180003d9e:	48 8b 8c 24 38 02 00 	mov    0x238(%rsp),%rcx
   180003da5:	00 
   180003da6:	48 89 48 10          	mov    %rcx,0x10(%rax)
   180003daa:	48 8b 84 24 48 01 00 	mov    0x148(%rsp),%rax
   180003db1:	00 
   180003db2:	48 c7 40 18 00 00 00 	movq   $0x0,0x18(%rax)
   180003db9:	00 
   180003dba:	48 8b 84 24 48 01 00 	mov    0x148(%rsp),%rax
   180003dc1:	00 
   180003dc2:	48 c7 40 20 04 00 00 	movq   $0x4,0x20(%rax)
   180003dc9:	00 
   180003dca:	ba 09 00 00 00       	mov    $0x9,%edx
   180003dcf:	48 8d 0d 52 05 01 00 	lea    0x10552(%rip),%rcx        # 0x180014328
   180003dd6:	e8 f5 97 00 00       	call   0x18000d5d0
   180003ddb:	48 89 84 24 e0 02 00 	mov    %rax,0x2e0(%rsp)
   180003de2:	00 
   180003de3:	e8 10 97 00 00       	call   0x18000d4f8
   180003de8:	48 8b c8             	mov    %rax,%rcx
   180003deb:	e8 86 97 00 00       	call   0x18000d576
   180003df0:	48 89 84 24 d8 02 00 	mov    %rax,0x2d8(%rsp)
   180003df7:	00 
   180003df8:	e8 c1 97 00 00       	call   0x18000d5be
   180003dfd:	48 8b 8c 24 48 01 00 	mov    0x148(%rsp),%rcx
   180003e04:	00 
   180003e05:	48 83 c1 10          	add    $0x10,%rcx
   180003e09:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%rsp)
   180003e10:	00 
   180003e11:	48 c7 44 24 20 00 00 	movq   $0x0,0x20(%rsp)
   180003e18:	00 00 
   180003e1a:	4c 8b c8             	mov    %rax,%r9
   180003e1d:	4c 8b 84 24 d8 02 00 	mov    0x2d8(%rsp),%r8
   180003e24:	00 
   180003e25:	48 8b 94 24 e0 02 00 	mov    0x2e0(%rsp),%rdx
   180003e2c:	00 
   180003e2d:	e8 92 97 00 00       	call   0x18000d5c4
   180003e32:	48 89 84 24 e8 02 00 	mov    %rax,0x2e8(%rsp)
   180003e39:	00 
   180003e3a:	48 8b 8c 24 48 01 00 	mov    0x148(%rsp),%rcx
   180003e41:	00 
   180003e42:	e8 71 97 00 00       	call   0x18000d5b8
   180003e47:	48 8b 8c 24 c0 01 00 	mov    0x1c0(%rsp),%rcx
   180003e4e:	00 
   180003e4f:	e8 86 96 00 00       	call   0x18000d4da
   180003e54:	48 8b 8c 24 e8 02 00 	mov    0x2e8(%rsp),%rcx
   180003e5b:	00 
   180003e5c:	e8 69 97 00 00       	call   0x18000d5ca
   180003e61:	48 89 84 24 40 02 00 	mov    %rax,0x240(%rsp)
   180003e68:	00 
   180003e69:	48 8b 84 24 f0 02 00 	mov    0x2f0(%rsp),%rax
   180003e70:	00 
   180003e71:	48 89 84 24 08 01 00 	mov    %rax,0x108(%rsp)
   180003e78:	00 
   180003e79:	48 8b 84 24 08 01 00 	mov    0x108(%rsp),%rax
   180003e80:	00 
   180003e81:	48 8b 8c 24 f8 02 00 	mov    0x2f8(%rsp),%rcx
   180003e88:	00 
   180003e89:	48 89 48 50          	mov    %rcx,0x50(%rax)
   180003e8d:	48 8b 84 24 08 01 00 	mov    0x108(%rsp),%rax
   180003e94:	00 
   180003e95:	48 8b 8c 24 00 03 00 	mov    0x300(%rsp),%rcx
   180003e9c:	00 
   180003e9d:	48 89 48 58          	mov    %rcx,0x58(%rax)
   180003ea1:	eb 11                	jmp    0x180003eb4
   180003ea3:	e8 68 45 00 00       	call   0x180008410
   180003ea8:	48 c7 84 24 40 02 00 	movq   $0x0,0x240(%rsp)
   180003eaf:	00 00 00 00 00 
   180003eb4:	48 8b 84 24 40 02 00 	mov    0x240(%rsp),%rax
   180003ebb:	00 
   180003ebc:	48 8b 8c 24 70 17 00 	mov    0x1770(%rsp),%rcx
   180003ec3:	00 
   180003ec4:	48 33 cc             	xor    %rsp,%rcx
   180003ec7:	e8 24 9b 00 00       	call   0x18000d9f0
   180003ecc:	48 81 c4 88 17 00 00 	add    $0x1788,%rsp
   180003ed3:	c3                   	ret
   180003ed4:	c6                   	(bad)
   180003ed5:	19 00                	sbb    %eax,(%rax)
   180003ed7:	00 0d 1a 00 00 2b    	add    %cl,0x2b00001a(%rip)        # 0x1ab003ef7
   180003edd:	1a 00                	sbb    (%rax),%al
   180003edf:	00 38                	add    %bh,(%rax)
   180003ee1:	1a 00                	sbb    (%rax),%al
   180003ee3:	00 45 1a             	add    %al,0x1a(%rbp)
   180003ee6:	00 00                	add    %al,(%rax)
   180003ee8:	58                   	pop    %rax
   180003ee9:	1a 00                	sbb    (%rax),%al
   180003eeb:	00 9d 1a 00 00 00    	add    %bl,0x1a(%rbp)
   180003ef1:	01 02                	add    %eax,(%rdx)
   180003ef3:	03 04 06             	add    (%rsi,%rax,1),%eax
   180003ef6:	06                   	(bad)
   180003ef7:	06                   	(bad)
   180003ef8:	06                   	(bad)
   180003ef9:	06                   	(bad)
   180003efa:	06                   	(bad)
   180003efb:	06                   	(bad)
   180003efc:	06                   	(bad)
   180003efd:	06                   	(bad)
   180003efe:	06                   	(bad)
   180003eff:	06                   	(bad)
   180003f00:	06                   	(bad)
   180003f01:	06                   	(bad)
   180003f02:	06                   	(bad)
   180003f03:	06                   	(bad)
   180003f04:	06                   	(bad)
   180003f05:	06                   	(bad)
   180003f06:	06                   	(bad)
   180003f07:	06                   	(bad)
   180003f08:	06                   	(bad)
   180003f09:	06                   	(bad)
   180003f0a:	06                   	(bad)
   180003f0b:	06                   	(bad)
   180003f0c:	06                   	(bad)
   180003f0d:	06                   	(bad)
   180003f0e:	06                   	(bad)
   180003f0f:	06                   	(bad)
   180003f10:	06                   	(bad)
   180003f11:	06                   	(bad)
   180003f12:	06                   	(bad)
   180003f13:	06                   	(bad)
   180003f14:	06                   	(bad)
   180003f15:	06                   	(bad)
   180003f16:	06                   	(bad)
   180003f17:	06                   	(bad)
   180003f18:	06                   	(bad)
   180003f19:	06                   	(bad)
   180003f1a:	06                   	(bad)
   180003f1b:	06                   	(bad)
   180003f1c:	06                   	(bad)
   180003f1d:	06                   	(bad)
   180003f1e:	06                   	(bad)
   180003f1f:	06                   	(bad)
   180003f20:	06                   	(bad)
   180003f21:	06                   	(bad)
   180003f22:	06                   	(bad)
   180003f23:	06                   	(bad)
   180003f24:	06                   	(bad)
   180003f25:	06                   	(bad)
   180003f26:	06                   	(bad)
   180003f27:	06                   	(bad)
   180003f28:	06                   	(bad)
   180003f29:	06                   	(bad)
   180003f2a:	06                   	(bad)
   180003f2b:	06                   	(bad)
   180003f2c:	06                   	(bad)
   180003f2d:	06                   	(bad)
   180003f2e:	06                   	(bad)
   180003f2f:	06                   	(bad)
   180003f30:	06                   	(bad)
   180003f31:	06                   	(bad)
   180003f32:	06                   	(bad)
   180003f33:	06                   	(bad)
   180003f34:	06                   	(bad)
   180003f35:	06                   	(bad)
   180003f36:	06                   	(bad)
   180003f37:	06                   	(bad)
   180003f38:	06                   	(bad)
   180003f39:	06                   	(bad)
   180003f3a:	06                   	(bad)
   180003f3b:	06                   	(bad)
   180003f3c:	06                   	(bad)
   180003f3d:	06                   	(bad)
   180003f3e:	06                   	(bad)
   180003f3f:	06                   	(bad)
   180003f40:	06                   	(bad)
   180003f41:	06                   	(bad)
   180003f42:	06                   	(bad)
   180003f43:	06                   	(bad)
   180003f44:	06                   	(bad)
   180003f45:	06                   	(bad)
   180003f46:	06                   	(bad)
   180003f47:	06                   	(bad)
   180003f48:	06                   	(bad)
   180003f49:	06                   	(bad)
   180003f4a:	06                   	(bad)
   180003f4b:	06                   	(bad)
   180003f4c:	06                   	(bad)
   180003f4d:	06                   	(bad)
   180003f4e:	06                   	(bad)
   180003f4f:	06                   	(bad)
   180003f50:	06                   	(bad)
   180003f51:	06                   	(bad)
   180003f52:	06                   	(bad)
   180003f53:	06                   	(bad)
   180003f54:	06                   	(bad)
   180003f55:	06                   	(bad)
   180003f56:	06                   	(bad)
   180003f57:	06                   	(bad)
   180003f58:	06                   	(bad)
   180003f59:	06                   	(bad)
   180003f5a:	06                   	(bad)
   180003f5b:	06                   	(bad)
   180003f5c:	06                   	(bad)
   180003f5d:	06                   	(bad)
   180003f5e:	06                   	(bad)
   180003f5f:	06                   	(bad)
   180003f60:	06                   	(bad)
   180003f61:	06                   	(bad)
   180003f62:	06                   	(bad)
   180003f63:	06                   	(bad)
   180003f64:	06                   	(bad)
   180003f65:	06                   	(bad)
   180003f66:	06                   	(bad)
   180003f67:	06                   	(bad)
   180003f68:	06                   	(bad)
   180003f69:	06                   	(bad)
   180003f6a:	06                   	(bad)
   180003f6b:	06                   	(bad)
   180003f6c:	06                   	(bad)
   180003f6d:	06                   	(bad)
   180003f6e:	06                   	(bad)
   180003f6f:	06                   	(bad)
   180003f70:	05 0f 1f 00 4b       	add    $0x4b001f0f,%eax
   180003f75:	20 00                	and    %al,(%rax)
   180003f77:	00 82 21 00 00 25    	add    %al,0x25000021(%rdx)
   180003f7d:	20 00                	and    %al,(%rax)
   180003f7f:	00 3c 20             	add    %bh,(%rax,%riz,1)
   180003f82:	00 00                	add    %al,(%rax)
   180003f84:	5a                   	pop    %rdx
   180003f85:	20 00                	and    %al,(%rax)
   180003f87:	00 1d 21 00 00 0b    	add    %bl,0xb000021(%rip)        # 0x18b003fae
   180003f8d:	22 00                	and    (%rax),%al
   180003f8f:	00 49 22             	add    %cl,0x22(%rcx)
   180003f92:	00 00                	add    %al,(%rax)
   180003f94:	73 21                	jae    0x180003fb7
   180003f96:	00 00                	add    %al,(%rax)
   180003f98:	40 24 00             	rex and $0x0,%al
   180003f9b:	00 86 20 00 00 95    	add    %al,-0x6affffe0(%rsi)
   180003fa1:	23 00                	and    (%rax),%eax
   180003fa3:	00 2e                	add    %ch,(%rsi)
   180003fa5:	24 00                	and    $0x0,%al
   180003fa7:	00 cc                	add    %cl,%ah
   180003fa9:	cc                   	int3
   180003faa:	cc                   	int3
   180003fab:	cc                   	int3
   180003fac:	cc                   	int3
   180003fad:	cc                   	int3
   180003fae:	cc                   	int3
   180003faf:	cc                   	int3
   180003fb0:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180003fb5:	48 83 ec 78          	sub    $0x78,%rsp
   180003fb9:	48 8b 05 38 06 01 00 	mov    0x10638(%rip),%rax        # 0x1800145f8
   180003fc0:	48 33 c4             	xor    %rsp,%rax
   180003fc3:	48 89 44 24 68       	mov    %rax,0x68(%rsp)
   180003fc8:	b8 01 00 00 00       	mov    $0x1,%eax
   180003fcd:	48 6b c0 11          	imul   $0x11,%rax,%rax
   180003fd1:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   180003fd6:	48 83 7c 24 40 12    	cmpq   $0x12,0x40(%rsp)
   180003fdc:	73 02                	jae    0x180003fe0
   180003fde:	eb 05                	jmp    0x180003fe5
   180003fe0:	e8 8b 97 00 00       	call   0x18000d770
   180003fe5:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180003fea:	c6 44 04 50 00       	movb   $0x0,0x50(%rsp,%rax,1)
   180003fef:	b9 c0 00 00 00       	mov    $0xc0,%ecx
   180003ff4:	e8 d5 94 00 00       	call   0x18000d4ce
   180003ff9:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   180003ffe:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180004003:	e8 38 04 00 00       	call   0x180004440
   180004008:	ba 20 00 00 00       	mov    $0x20,%edx
   18000400d:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180004012:	e8 d9 87 00 00       	call   0x18000c7f0
   180004017:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000401b:	8b 4c 24 30          	mov    0x30(%rsp),%ecx
   18000401f:	e8 22 95 00 00       	call   0x18000d546
   180004024:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
   180004029:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%rsp)
   180004030:	00 
   180004031:	eb 0a                	jmp    0x18000403d
   180004033:	8b 44 24 24          	mov    0x24(%rsp),%eax
   180004037:	ff c0                	inc    %eax
   180004039:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000403d:	8b 44 24 30          	mov    0x30(%rsp),%eax
   180004041:	39 44 24 24          	cmp    %eax,0x24(%rsp)
   180004045:	0f 83 9c 00 00 00    	jae    0x1800040e7
   18000404b:	48 8d 44 24 50       	lea    0x50(%rsp),%rax
   180004050:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180004055:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   18000405c:	00 
   18000405d:	eb 0a                	jmp    0x180004069
   18000405f:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180004063:	ff c0                	inc    %eax
   180004065:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180004069:	83 7c 24 20 06       	cmpl   $0x6,0x20(%rsp)
   18000406e:	73 5b                	jae    0x1800040cb
   180004070:	83 7c 24 20 00       	cmpl   $0x0,0x20(%rsp)
   180004075:	76 15                	jbe    0x18000408c
   180004077:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   18000407c:	c6 00 3a             	movb   $0x3a,(%rax)
   18000407f:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   180004084:	48 ff c0             	inc    %rax
   180004087:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   18000408c:	8b 44 24 24          	mov    0x24(%rsp),%eax
   180004090:	48 6b c0 06          	imul   $0x6,%rax,%rax
   180004094:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180004099:	48 03 c8             	add    %rax,%rcx
   18000409c:	48 8b c1             	mov    %rcx,%rax
   18000409f:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   1800040a3:	0f b6 04 08          	movzbl (%rax,%rcx,1),%eax
   1800040a7:	44 8b c0             	mov    %eax,%r8d
   1800040aa:	48 8d 15 93 02 01 00 	lea    0x10293(%rip),%rdx        # 0x180014344
   1800040b1:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   1800040b6:	e8 15 16 00 00       	call   0x1800056d0
   1800040bb:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   1800040c0:	48 83 c0 02          	add    $0x2,%rax
   1800040c4:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   1800040c9:	eb 94                	jmp    0x18000405f
   1800040cb:	48 8d 4c 24 50       	lea    0x50(%rsp),%rcx
   1800040d0:	e8 a1 94 00 00       	call   0x18000d576
   1800040d5:	48 8b d0             	mov    %rax,%rdx
   1800040d8:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   1800040dd:	e8 6a 94 00 00       	call   0x18000d54c
   1800040e2:	e9 4c ff ff ff       	jmp    0x180004033
   1800040e7:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   1800040ec:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   1800040f1:	48 33 cc             	xor    %rsp,%rcx
   1800040f4:	e8 f7 98 00 00       	call   0x18000d9f0
   1800040f9:	48 83 c4 78          	add    $0x78,%rsp
   1800040fd:	c3                   	ret
   1800040fe:	cc                   	int3
   1800040ff:	cc                   	int3
   180004100:	cc                   	int3
   180004101:	cc                   	int3
   180004102:	cc                   	int3
   180004103:	cc                   	int3
   180004104:	cc                   	int3
   180004105:	cc                   	int3
   180004106:	cc                   	int3
   180004107:	cc                   	int3
   180004108:	cc                   	int3
   180004109:	cc                   	int3
   18000410a:	cc                   	int3
   18000410b:	cc                   	int3
   18000410c:	cc                   	int3
   18000410d:	cc                   	int3
   18000410e:	cc                   	int3
   18000410f:	cc                   	int3
   180004110:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180004115:	48 83 ec 38          	sub    $0x38,%rsp
   180004119:	48 c7 44 24 28 04 00 	movq   $0x4,0x28(%rsp)
   180004120:	00 00 
   180004122:	b9 02 00 00 00       	mov    $0x2,%ecx
   180004127:	e8 34 07 00 00       	call   0x180004860
   18000412c:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004131:	48 83 7c 24 20 00    	cmpq   $0x0,0x20(%rsp)
   180004137:	74 19                	je     0x180004152
   180004139:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000413e:	e8 33 94 00 00       	call   0x18000d576
   180004143:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180004148:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000414d:	e8 88 93 00 00       	call   0x18000d4da
   180004152:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   180004157:	48 83 c4 38          	add    $0x38,%rsp
   18000415b:	c3                   	ret
   18000415c:	cc                   	int3
   18000415d:	cc                   	int3
   18000415e:	cc                   	int3
   18000415f:	cc                   	int3
   180004160:	cc                   	int3
   180004161:	cc                   	int3
   180004162:	cc                   	int3
   180004163:	cc                   	int3
   180004164:	cc                   	int3
   180004165:	cc                   	int3
   180004166:	cc                   	int3
   180004167:	cc                   	int3
   180004168:	cc                   	int3
   180004169:	cc                   	int3
   18000416a:	cc                   	int3
   18000416b:	cc                   	int3
   18000416c:	cc                   	int3
   18000416d:	cc                   	int3
   18000416e:	cc                   	int3
   18000416f:	cc                   	int3
   180004170:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180004175:	48 83 ec 38          	sub    $0x38,%rsp
   180004179:	48 c7 44 24 28 04 00 	movq   $0x4,0x28(%rsp)
   180004180:	00 00 
   180004182:	e8 19 07 00 00       	call   0x1800048a0
   180004187:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000418c:	48 83 7c 24 20 00    	cmpq   $0x0,0x20(%rsp)
   180004192:	74 19                	je     0x1800041ad
   180004194:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004199:	e8 d8 93 00 00       	call   0x18000d576
   18000419e:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   1800041a3:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800041a8:	e8 2d 93 00 00       	call   0x18000d4da
   1800041ad:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   1800041b2:	48 83 c4 38          	add    $0x38,%rsp
   1800041b6:	c3                   	ret
   1800041b7:	cc                   	int3
   1800041b8:	cc                   	int3
   1800041b9:	cc                   	int3
   1800041ba:	cc                   	int3
   1800041bb:	cc                   	int3
   1800041bc:	cc                   	int3
   1800041bd:	cc                   	int3
   1800041be:	cc                   	int3
   1800041bf:	cc                   	int3
   1800041c0:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   1800041c5:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   1800041ca:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   1800041ce:	48 83 ec 48          	sub    $0x48,%rsp
   1800041d2:	e8 21 93 00 00       	call   0x18000d4f8
   1800041d7:	48 8b c8             	mov    %rax,%rcx
   1800041da:	e8 97 93 00 00       	call   0x18000d576
   1800041df:	48 8b d0             	mov    %rax,%rdx
   1800041e2:	48 8b 0d 3f 05 01 00 	mov    0x1053f(%rip),%rcx        # 0x180014728
   1800041e9:	e8 6a 93 00 00       	call   0x18000d558
   1800041ee:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   1800041f3:	4c 8d 4c 24 30       	lea    0x30(%rsp),%r9
   1800041f8:	4c 8d 05 bd fe 00 00 	lea    0xfebd(%rip),%r8        # 0x1800140bc
   1800041ff:	48 8b 54 24 58       	mov    0x58(%rsp),%rdx
   180004204:	8b 4c 24 50          	mov    0x50(%rsp),%ecx
   180004208:	e8 57 93 00 00       	call   0x18000d564
   18000420d:	83 f8 01             	cmp    $0x1,%eax
   180004210:	75 55                	jne    0x180004267
   180004212:	48 8b 54 24 30       	mov    0x30(%rsp),%rdx
   180004217:	48 8b 0d 12 05 01 00 	mov    0x10512(%rip),%rcx        # 0x180014730
   18000421e:	e8 35 93 00 00       	call   0x18000d558
   180004223:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180004228:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   18000422d:	e8 fe cd ff ff       	call   0x180001030
   180004232:	0f b6 c0             	movzbl %al,%eax
   180004235:	85 c0                	test   %eax,%eax
   180004237:	74 25                	je     0x18000425e
   180004239:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000423e:	e8 ed cd ff ff       	call   0x180001030
   180004243:	0f b6 c0             	movzbl %al,%eax
   180004246:	85 c0                	test   %eax,%eax
   180004248:	75 14                	jne    0x18000425e
   18000424a:	48 8b 54 24 30       	mov    0x30(%rsp),%rdx
   18000424f:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004254:	e8 ff 92 00 00       	call   0x18000d558
   180004259:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   18000425e:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   180004263:	eb 44                	jmp    0x1800042a9
   180004265:	eb 42                	jmp    0x1800042a9
   180004267:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000426c:	e8 bf cd ff ff       	call   0x180001030
   180004271:	0f b6 c0             	movzbl %al,%eax
   180004274:	85 c0                	test   %eax,%eax
   180004276:	75 2a                	jne    0x1800042a2
   180004278:	48 8d 0d bd 00 01 00 	lea    0x100bd(%rip),%rcx        # 0x18001433c
   18000427f:	e8 e6 92 00 00       	call   0x18000d56a
   180004284:	4c 8b 4c 24 20       	mov    0x20(%rsp),%r9
   180004289:	41 b8 01 00 00 00    	mov    $0x1,%r8d
   18000428f:	48 8b d0             	mov    %rax,%rdx
   180004292:	48 8b 0d 97 04 01 00 	mov    0x10497(%rip),%rcx        # 0x180014730
   180004299:	e8 90 92 00 00       	call   0x18000d52e
   18000429e:	eb 09                	jmp    0x1800042a9
   1800042a0:	eb 07                	jmp    0x1800042a9
   1800042a2:	48 8b 05 87 04 01 00 	mov    0x10487(%rip),%rax        # 0x180014730
   1800042a9:	48 83 c4 48          	add    $0x48,%rsp
   1800042ad:	c3                   	ret
   1800042ae:	cc                   	int3
   1800042af:	cc                   	int3
   1800042b0:	cc                   	int3
   1800042b1:	cc                   	int3
   1800042b2:	cc                   	int3
   1800042b3:	cc                   	int3
   1800042b4:	cc                   	int3
   1800042b5:	cc                   	int3
   1800042b6:	cc                   	int3
   1800042b7:	cc                   	int3
   1800042b8:	cc                   	int3
   1800042b9:	cc                   	int3
   1800042ba:	cc                   	int3
   1800042bb:	cc                   	int3
   1800042bc:	cc                   	int3
   1800042bd:	cc                   	int3
   1800042be:	cc                   	int3
   1800042bf:	cc                   	int3
   1800042c0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   1800042c5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800042ca:	48 83 ec 38          	sub    $0x38,%rsp
   1800042ce:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   1800042d3:	e8 78 d2 ff ff       	call   0x180001550
   1800042d8:	48 8d 15 55 00 01 00 	lea    0x10055(%rip),%rdx        # 0x180014334
   1800042df:	48 8b c8             	mov    %rax,%rcx
   1800042e2:	e8 d9 89 00 00       	call   0x18000ccc0
   1800042e7:	85 c0                	test   %eax,%eax
   1800042e9:	7f 0b                	jg     0x1800042f6
   1800042eb:	48 c7 44 24 20 14 00 	movq   $0x14,0x20(%rsp)
   1800042f2:	00 00 
   1800042f4:	eb 09                	jmp    0x1800042ff
   1800042f6:	48 c7 44 24 20 00 00 	movq   $0x0,0x20(%rsp)
   1800042fd:	00 00 
   1800042ff:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180004304:	48 83 c4 38          	add    $0x38,%rsp
   180004308:	c3                   	ret
   180004309:	cc                   	int3
   18000430a:	cc                   	int3
   18000430b:	cc                   	int3
   18000430c:	cc                   	int3
   18000430d:	cc                   	int3
   18000430e:	cc                   	int3
   18000430f:	cc                   	int3
   180004310:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180004315:	48 83 ec 28          	sub    $0x28,%rsp
   180004319:	8b 0d 01 04 01 00    	mov    0x10401(%rip),%ecx        # 0x180014720
   18000431f:	e8 2c 00 00 00       	call   0x180004350
   180004324:	48 83 c4 28          	add    $0x28,%rsp
   180004328:	c3                   	ret
   180004329:	cc                   	int3
   18000432a:	cc                   	int3
   18000432b:	cc                   	int3
   18000432c:	cc                   	int3
   18000432d:	cc                   	int3
   18000432e:	cc                   	int3
   18000432f:	cc                   	int3
   180004330:	8b 05 ea 03 01 00    	mov    0x103ea(%rip),%eax        # 0x180014720
   180004336:	ff c0                	inc    %eax
   180004338:	89 05 e2 03 01 00    	mov    %eax,0x103e2(%rip)        # 0x180014720
   18000433e:	c3                   	ret
   18000433f:	cc                   	int3
   180004340:	cc                   	int3
   180004341:	cc                   	int3
   180004342:	cc                   	int3
   180004343:	cc                   	int3
   180004344:	cc                   	int3
   180004345:	cc                   	int3
   180004346:	cc                   	int3
   180004347:	cc                   	int3
   180004348:	cc                   	int3
   180004349:	cc                   	int3
   18000434a:	cc                   	int3
   18000434b:	cc                   	int3
   18000434c:	cc                   	int3
   18000434d:	cc                   	int3
   18000434e:	cc                   	int3
   18000434f:	cc                   	int3
   180004350:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   180004354:	48 83 ec 38          	sub    $0x38,%rsp
   180004358:	8b 44 24 40          	mov    0x40(%rsp),%eax
   18000435c:	89 44 24 24          	mov    %eax,0x24(%rsp)
   180004360:	8b 44 24 40          	mov    0x40(%rsp),%eax
   180004364:	ff c8                	dec    %eax
   180004366:	89 44 24 40          	mov    %eax,0x40(%rsp)
   18000436a:	83 7c 24 24 00       	cmpl   $0x0,0x24(%rsp)
   18000436f:	74 19                	je     0x18000438a
   180004371:	83 3d a8 03 01 00 00 	cmpl   $0x0,0x103a8(%rip)        # 0x180014720
   180004378:	74 10                	je     0x18000438a
   18000437a:	8b 05 a0 03 01 00    	mov    0x103a0(%rip),%eax        # 0x180014720
   180004380:	ff c8                	dec    %eax
   180004382:	89 05 98 03 01 00    	mov    %eax,0x10398(%rip)        # 0x180014720
   180004388:	eb ce                	jmp    0x180004358
   18000438a:	83 3d 8f 03 01 00 00 	cmpl   $0x0,0x1038f(%rip)        # 0x180014720
   180004391:	75 28                	jne    0x1800043bb
   180004393:	c7 05 b3 02 01 00 00 	movl   $0x0,0x102b3(%rip)        # 0x180014650
   18000439a:	00 00 00 
   18000439d:	c7 05 b1 02 01 00 00 	movl   $0x0,0x102b1(%rip)        # 0x180014658
   1800043a4:	00 00 00 
   1800043a7:	c7 05 5f 03 01 00 00 	movl   $0x0,0x1035f(%rip)        # 0x180014710
   1800043ae:	00 00 00 
   1800043b1:	c7 05 59 03 01 00 00 	movl   $0x0,0x10359(%rip)        # 0x180014714
   1800043b8:	00 00 00 
   1800043bb:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   1800043c2:	00 
   1800043c3:	eb 0a                	jmp    0x1800043cf
   1800043c5:	8b 44 24 20          	mov    0x20(%rsp),%eax
   1800043c9:	ff c0                	inc    %eax
   1800043cb:	89 44 24 20          	mov    %eax,0x20(%rsp)
   1800043cf:	83 7c 24 20 16       	cmpl   $0x16,0x20(%rsp)
   1800043d4:	7d 3e                	jge    0x180004414
   1800043d6:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   1800043db:	48 8d 0d 7e 02 01 00 	lea    0x1027e(%rip),%rcx        # 0x180014660
   1800043e2:	48 83 3c c1 00       	cmpq   $0x0,(%rcx,%rax,8)
   1800043e7:	74 29                	je     0x180004412
   1800043e9:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   1800043ee:	48 8d 0d 6b 02 01 00 	lea    0x1026b(%rip),%rcx        # 0x180014660
   1800043f5:	48 8b 0c c1          	mov    (%rcx,%rax,8),%rcx
   1800043f9:	e8 dc 90 00 00       	call   0x18000d4da
   1800043fe:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   180004403:	48 8d 0d 56 02 01 00 	lea    0x10256(%rip),%rcx        # 0x180014660
   18000440a:	48 c7 04 c1 00 00 00 	movq   $0x0,(%rcx,%rax,8)
   180004411:	00 
   180004412:	eb b1                	jmp    0x1800043c5
   180004414:	48 83 3d fc 02 01 00 	cmpq   $0x0,0x102fc(%rip)        # 0x180014718
   18000441b:	00 
   18000441c:	74 17                	je     0x180004435
   18000441e:	48 8b 0d f3 02 01 00 	mov    0x102f3(%rip),%rcx        # 0x180014718
   180004425:	e8 b0 90 00 00       	call   0x18000d4da
   18000442a:	48 c7 05 e3 02 01 00 	movq   $0x0,0x102e3(%rip)        # 0x180014718
   180004431:	00 00 00 00 
   180004435:	48 83 c4 38          	add    $0x38,%rsp
   180004439:	c3                   	ret
   18000443a:	cc                   	int3
   18000443b:	cc                   	int3
   18000443c:	cc                   	int3
   18000443d:	cc                   	int3
   18000443e:	cc                   	int3
   18000443f:	cc                   	int3
   180004440:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180004445:	48 83 ec 28          	sub    $0x28,%rsp
   180004449:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   18000444f:	75 16                	jne    0x180004467
   180004451:	c7 05 f1 02 01 00 03 	movl   $0x3,0x102f1(%rip)        # 0x18001474c
   180004458:	00 00 00 
   18000445b:	48 8d 0d c6 fb 00 00 	lea    0xfbc6(%rip),%rcx        # 0x180014028
   180004462:	e8 af 90 00 00       	call   0x18000d516
   180004467:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000446c:	48 83 c4 28          	add    $0x28,%rsp
   180004470:	c3                   	ret
   180004471:	cc                   	int3
   180004472:	cc                   	int3
   180004473:	cc                   	int3
   180004474:	cc                   	int3
   180004475:	cc                   	int3
   180004476:	cc                   	int3
   180004477:	cc                   	int3
   180004478:	cc                   	int3
   180004479:	cc                   	int3
   18000447a:	cc                   	int3
   18000447b:	cc                   	int3
   18000447c:	cc                   	int3
   18000447d:	cc                   	int3
   18000447e:	cc                   	int3
   18000447f:	cc                   	int3
   180004480:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   180004484:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180004489:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   18000448e:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   180004493:	48 81 ec 78 02 00 00 	sub    $0x278,%rsp
   18000449a:	48 8b 05 57 01 01 00 	mov    0x10157(%rip),%rax        # 0x1800145f8
   1800044a1:	48 33 c4             	xor    %rsp,%rax
   1800044a4:	48 89 84 24 60 02 00 	mov    %rax,0x260(%rsp)
   1800044ab:	00 
   1800044ac:	48 c7 44 24 30 00 00 	movq   $0x0,0x30(%rsp)
   1800044b3:	00 00 
   1800044b5:	48 63 84 24 80 02 00 	movslq 0x280(%rsp),%rax
   1800044bc:	00 
   1800044bd:	48 8d 0d 9c 01 01 00 	lea    0x1019c(%rip),%rcx        # 0x180014660
   1800044c4:	48 8b 04 c1          	mov    (%rcx,%rax,8),%rax
   1800044c8:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   1800044cd:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   1800044d3:	75 19                	jne    0x1800044ee
   1800044d5:	b8 08 00 00 00       	mov    $0x8,%eax
   1800044da:	48 6b c0 00          	imul   $0x0,%rax,%rax
   1800044de:	48 8d 0d 7b 01 01 00 	lea    0x1017b(%rip),%rcx        # 0x180014660
   1800044e5:	48 8b 04 01          	mov    (%rcx,%rax,1),%rax
   1800044e9:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   1800044ee:	81 bc 24 80 02 00 00 	cmpl   $0xff,0x280(%rsp)
   1800044f5:	ff 00 00 00 
   1800044f9:	75 1b                	jne    0x180004516
   1800044fb:	b8 08 00 00 00       	mov    $0x8,%eax
   180004500:	48 6b c0 00          	imul   $0x0,%rax,%rax
   180004504:	48 8d 0d f5 eb 00 00 	lea    0xebf5(%rip),%rcx        # 0x180013100
   18000450b:	48 8b 04 01          	mov    (%rcx,%rax,1),%rax
   18000450f:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   180004514:	eb 18                	jmp    0x18000452e
   180004516:	48 63 84 24 80 02 00 	movslq 0x280(%rsp),%rax
   18000451d:	00 
   18000451e:	48 8d 0d db eb 00 00 	lea    0xebdb(%rip),%rcx        # 0x180013100
   180004525:	48 8b 04 c1          	mov    (%rcx,%rax,8),%rax
   180004529:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   18000452e:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180004533:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
   180004538:	48 8d 84 24 88 02 00 	lea    0x288(%rsp),%rax
   18000453f:	00 
   180004540:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   180004545:	4c 8b 4c 24 40       	mov    0x40(%rsp),%r9
   18000454a:	4c 8b 44 24 48       	mov    0x48(%rsp),%r8
   18000454f:	ba 00 02 00 00       	mov    $0x200,%edx
   180004554:	48 8d 4c 24 60       	lea    0x60(%rsp),%rcx
   180004559:	e8 30 90 00 00       	call   0x18000d58e
   18000455e:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
   180004565:	00 00 
   180004567:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   18000456d:	74 57                	je     0x1800045c6
   18000456f:	48 8d 4c 24 60       	lea    0x60(%rsp),%rcx
   180004574:	e8 fd 8f 00 00       	call   0x18000d576
   180004579:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
   18000457e:	48 63 8c 24 80 02 00 	movslq 0x280(%rsp),%rcx
   180004585:	00 
   180004586:	48 d1 e1             	shl    %rcx
   180004589:	48 83 c9 01          	or     $0x1,%rcx
   18000458d:	48 89 4c 24 58       	mov    %rcx,0x58(%rsp)
   180004592:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180004597:	e8 ce 8f 00 00       	call   0x18000d56a
   18000459c:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   1800045a1:	48 89 4c 24 20       	mov    %rcx,0x20(%rsp)
   1800045a6:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   1800045ab:	4c 8b c9             	mov    %rcx,%r9
   1800045ae:	41 b8 02 00 00 00    	mov    $0x2,%r8d
   1800045b4:	48 8b d0             	mov    %rax,%rdx
   1800045b7:	b9 04 00 00 00       	mov    $0x4,%ecx
   1800045bc:	e8 6d 8f 00 00       	call   0x18000d52e
   1800045c1:	48 85 c0             	test   %rax,%rax
   1800045c4:	75 18                	jne    0x1800045de
   1800045c6:	4c 8d 44 24 60       	lea    0x60(%rsp),%r8
   1800045cb:	48 8d 15 52 fa 00 00 	lea    0xfa52(%rip),%rdx        # 0x180014024
   1800045d2:	48 8b 0d e7 ea 00 00 	mov    0xeae7(%rip),%rcx        # 0x1800130c0
   1800045d9:	e8 32 8f 00 00       	call   0x18000d510
   1800045de:	8b 0d 3c 01 01 00    	mov    0x1013c(%rip),%ecx        # 0x180014720
   1800045e4:	e8 67 fd ff ff       	call   0x180004350
   1800045e9:	33 c9                	xor    %ecx,%ecx
   1800045eb:	e8 38 8f 00 00       	call   0x18000d528
   1800045f0:	48 8b 8c 24 60 02 00 	mov    0x260(%rsp),%rcx
   1800045f7:	00 
   1800045f8:	48 33 cc             	xor    %rsp,%rcx
   1800045fb:	e8 f0 93 00 00       	call   0x18000d9f0
   180004600:	48 81 c4 78 02 00 00 	add    $0x278,%rsp
   180004607:	c3                   	ret
   180004608:	cc                   	int3
   180004609:	cc                   	int3
   18000460a:	cc                   	int3
   18000460b:	cc                   	int3
   18000460c:	cc                   	int3
   18000460d:	cc                   	int3
   18000460e:	cc                   	int3
   18000460f:	cc                   	int3
   180004610:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180004615:	48 83 ec 48          	sub    $0x48,%rsp
   180004619:	48 8d 0d 48 fa 00 00 	lea    0xfa48(%rip),%rcx        # 0x180014068
   180004620:	e8 45 8f 00 00       	call   0x18000d56a
   180004625:	48 8b d0             	mov    %rax,%rdx
   180004628:	48 8b 05 61 ac 00 00 	mov    0xac61(%rip),%rax        # 0x18000f290
   18000462f:	48 8b 08             	mov    (%rax),%rcx
   180004632:	e8 51 8f 00 00       	call   0x18000d588
   180004637:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   18000463c:	48 83 7c 24 28 04    	cmpq   $0x4,0x28(%rsp)
   180004642:	74 5e                	je     0x1800046a2
   180004644:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180004649:	e8 28 8f 00 00       	call   0x18000d576
   18000464e:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180004653:	48 8d 0d 12 fa 00 00 	lea    0xfa12(%rip),%rcx        # 0x18001406c
   18000465a:	e8 0b 8f 00 00       	call   0x18000d56a
   18000465f:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180004664:	4c 8b c9             	mov    %rcx,%r9
   180004667:	41 b8 01 00 00 00    	mov    $0x1,%r8d
   18000466d:	48 8b d0             	mov    %rax,%rdx
   180004670:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180004675:	e8 b4 8e 00 00       	call   0x18000d52e
   18000467a:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000467f:	48 83 7c 24 20 04    	cmpq   $0x4,0x20(%rsp)
   180004685:	74 1b                	je     0x1800046a2
   180004687:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000468c:	e8 bf cc ff ff       	call   0x180001350
   180004691:	83 f8 05             	cmp    $0x5,%eax
   180004694:	75 0c                	jne    0x1800046a2
   180004696:	48 8d 4c 24 20       	lea    0x20(%rsp),%rcx
   18000469b:	e8 7c 8e 00 00       	call   0x18000d51c
   1800046a0:	eb 02                	jmp    0x1800046a4
   1800046a2:	33 c0                	xor    %eax,%eax
   1800046a4:	48 83 c4 48          	add    $0x48,%rsp
   1800046a8:	c3                   	ret
   1800046a9:	cc                   	int3
   1800046aa:	cc                   	int3
   1800046ab:	cc                   	int3
   1800046ac:	cc                   	int3
   1800046ad:	cc                   	int3
   1800046ae:	cc                   	int3
   1800046af:	cc                   	int3
   1800046b0:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800046b5:	48 83 ec 58          	sub    $0x58,%rsp
   1800046b9:	48 8b 05 38 ff 00 00 	mov    0xff38(%rip),%rax        # 0x1800145f8
   1800046c0:	48 33 c4             	xor    %rsp,%rax
   1800046c3:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   1800046c8:	b8 04 00 00 00       	mov    $0x4,%eax
   1800046cd:	48 6b c0 03          	imul   $0x3,%rax,%rax
   1800046d1:	48 8d 44 04 30       	lea    0x30(%rsp,%rax,1),%rax
   1800046d6:	b9 04 00 00 00       	mov    $0x4,%ecx
   1800046db:	48 6b c9 02          	imul   $0x2,%rcx,%rcx
   1800046df:	48 8d 4c 0c 30       	lea    0x30(%rsp,%rcx,1),%rcx
   1800046e4:	ba 04 00 00 00       	mov    $0x4,%edx
   1800046e9:	48 6b d2 01          	imul   $0x1,%rdx,%rdx
   1800046ed:	48 8d 54 14 30       	lea    0x30(%rsp,%rdx,1),%rdx
   1800046f2:	41 b8 04 00 00 00    	mov    $0x4,%r8d
   1800046f8:	4d 6b c0 00          	imul   $0x0,%r8,%r8
   1800046fc:	4e 8d 44 04 30       	lea    0x30(%rsp,%r8,1),%r8
   180004701:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180004706:	48 89 4c 24 20       	mov    %rcx,0x20(%rsp)
   18000470b:	4c 8b ca             	mov    %rdx,%r9
   18000470e:	48 8d 15 5b f9 00 00 	lea    0xf95b(%rip),%rdx        # 0x180014070
   180004715:	48 8b 4c 24 60       	mov    0x60(%rsp),%rcx
   18000471a:	e8 01 10 00 00       	call   0x180005720
   18000471f:	83 f8 04             	cmp    $0x4,%eax
   180004722:	75 5e                	jne    0x180004782
   180004724:	b8 04 00 00 00       	mov    $0x4,%eax
   180004729:	48 6b c0 00          	imul   $0x0,%rax,%rax
   18000472d:	8b 44 04 30          	mov    0x30(%rsp,%rax,1),%eax
   180004731:	25 ff 00 00 00       	and    $0xff,%eax
   180004736:	c1 e0 18             	shl    $0x18,%eax
   180004739:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000473e:	48 6b c9 01          	imul   $0x1,%rcx,%rcx
   180004742:	8b 4c 0c 30          	mov    0x30(%rsp,%rcx,1),%ecx
   180004746:	81 e1 ff 00 00 00    	and    $0xff,%ecx
   18000474c:	c1 e1 10             	shl    $0x10,%ecx
   18000474f:	0b c1                	or     %ecx,%eax
   180004751:	b9 04 00 00 00       	mov    $0x4,%ecx
   180004756:	48 6b c9 02          	imul   $0x2,%rcx,%rcx
   18000475a:	8b 4c 0c 30          	mov    0x30(%rsp,%rcx,1),%ecx
   18000475e:	81 e1 ff 00 00 00    	and    $0xff,%ecx
   180004764:	c1 e1 08             	shl    $0x8,%ecx
   180004767:	0b c1                	or     %ecx,%eax
   180004769:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000476e:	48 6b c9 03          	imul   $0x3,%rcx,%rcx
   180004772:	8b 4c 0c 30          	mov    0x30(%rsp,%rcx,1),%ecx
   180004776:	81 e1 ff 00 00 00    	and    $0xff,%ecx
   18000477c:	0b c1                	or     %ecx,%eax
   18000477e:	eb 04                	jmp    0x180004784
   180004780:	eb 02                	jmp    0x180004784
   180004782:	33 c0                	xor    %eax,%eax
   180004784:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180004789:	48 33 cc             	xor    %rsp,%rcx
   18000478c:	e8 5f 92 00 00       	call   0x18000d9f0
   180004791:	48 83 c4 58          	add    $0x58,%rsp
   180004795:	c3                   	ret
   180004796:	cc                   	int3
   180004797:	cc                   	int3
   180004798:	cc                   	int3
   180004799:	cc                   	int3
   18000479a:	cc                   	int3
   18000479b:	cc                   	int3
   18000479c:	cc                   	int3
   18000479d:	cc                   	int3
   18000479e:	cc                   	int3
   18000479f:	cc                   	int3
   1800047a0:	48 83 ec 38          	sub    $0x38,%rsp
   1800047a4:	48 8d 0d d5 f8 00 00 	lea    0xf8d5(%rip),%rcx        # 0x180014080
   1800047ab:	e8 60 fe ff ff       	call   0x180004610
   1800047b0:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   1800047b5:	48 83 7c 24 20 00    	cmpq   $0x0,0x20(%rsp)
   1800047bb:	75 11                	jne    0x1800047ce
   1800047bd:	48 8d 0d cc f8 00 00 	lea    0xf8cc(%rip),%rcx        # 0x180014090
   1800047c4:	e8 47 fe ff ff       	call   0x180004610
   1800047c9:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   1800047ce:	48 83 7c 24 20 00    	cmpq   $0x0,0x20(%rsp)
   1800047d4:	74 0c                	je     0x1800047e2
   1800047d6:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800047db:	e8 d0 fe ff ff       	call   0x1800046b0
   1800047e0:	eb 02                	jmp    0x1800047e4
   1800047e2:	33 c0                	xor    %eax,%eax
   1800047e4:	48 83 c4 38          	add    $0x38,%rsp
   1800047e8:	c3                   	ret
   1800047e9:	cc                   	int3
   1800047ea:	cc                   	int3
   1800047eb:	cc                   	int3
   1800047ec:	cc                   	int3
   1800047ed:	cc                   	int3
   1800047ee:	cc                   	int3
   1800047ef:	cc                   	int3
   1800047f0:	48 83 ec 38          	sub    $0x38,%rsp
   1800047f4:	48 8d 0d a5 f8 00 00 	lea    0xf8a5(%rip),%rcx        # 0x1800140a0
   1800047fb:	e8 10 fe ff ff       	call   0x180004610
   180004800:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004805:	48 83 7c 24 20 00    	cmpq   $0x0,0x20(%rsp)
   18000480b:	75 11                	jne    0x18000481e
   18000480d:	48 8d 0d 9c f8 00 00 	lea    0xf89c(%rip),%rcx        # 0x1800140b0
   180004814:	e8 f7 fd ff ff       	call   0x180004610
   180004819:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000481e:	48 83 7c 24 20 00    	cmpq   $0x0,0x20(%rsp)
   180004824:	74 24                	je     0x18000484a
   180004826:	ba 3a 00 00 00       	mov    $0x3a,%edx
   18000482b:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004830:	e8 1d 9d 00 00       	call   0x18000e552
   180004835:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   18000483a:	48 83 7c 24 28 00    	cmpq   $0x0,0x28(%rsp)
   180004840:	74 08                	je     0x18000484a
   180004842:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   180004847:	c6 00 00             	movb   $0x0,(%rax)
   18000484a:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000484f:	48 83 c4 38          	add    $0x38,%rsp
   180004853:	c3                   	ret
   180004854:	cc                   	int3
   180004855:	cc                   	int3
   180004856:	cc                   	int3
   180004857:	cc                   	int3
   180004858:	cc                   	int3
   180004859:	cc                   	int3
   18000485a:	cc                   	int3
   18000485b:	cc                   	int3
   18000485c:	cc                   	int3
   18000485d:	cc                   	int3
   18000485e:	cc                   	int3
   18000485f:	cc                   	int3
   180004860:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   180004864:	48 83 ec 38          	sub    $0x38,%rsp
   180004868:	48 c7 44 24 20 00 00 	movq   $0x0,0x20(%rsp)
   18000486f:	00 00 
   180004871:	33 d2                	xor    %edx,%edx
   180004873:	48 8d 0d 02 f8 00 00 	lea    0xf802(%rip),%rcx        # 0x18001407c
   18000487a:	e8 71 82 00 00       	call   0x18000caf0
   18000487f:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004884:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180004889:	48 83 c4 38          	add    $0x38,%rsp
   18000488d:	c3                   	ret
   18000488e:	cc                   	int3
   18000488f:	cc                   	int3
   180004890:	cc                   	int3
   180004891:	cc                   	int3
   180004892:	cc                   	int3
   180004893:	cc                   	int3
   180004894:	cc                   	int3
   180004895:	cc                   	int3
   180004896:	cc                   	int3
   180004897:	cc                   	int3
   180004898:	cc                   	int3
   180004899:	cc                   	int3
   18000489a:	cc                   	int3
   18000489b:	cc                   	int3
   18000489c:	cc                   	int3
   18000489d:	cc                   	int3
   18000489e:	cc                   	int3
   18000489f:	cc                   	int3
   1800048a0:	48 83 ec 68          	sub    $0x68,%rsp
   1800048a4:	48 8b 05 4d fd 00 00 	mov    0xfd4d(%rip),%rax        # 0x1800145f8
   1800048ab:	48 33 c4             	xor    %rsp,%rax
   1800048ae:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
   1800048b3:	48 83 3d 5d fe 00 00 	cmpq   $0x0,0xfe5d(%rip)        # 0x180014718
   1800048ba:	00 
   1800048bb:	75 07                	jne    0x1800048c4
   1800048bd:	33 c0                	xor    %eax,%eax
   1800048bf:	e9 dc 00 00 00       	jmp    0x1800049a0
   1800048c4:	b9 02 00 00 00       	mov    $0x2,%ecx
   1800048c9:	e8 92 ff ff ff       	call   0x180004860
   1800048ce:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   1800048d3:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   1800048d9:	75 07                	jne    0x1800048e2
   1800048db:	33 c0                	xor    %eax,%eax
   1800048dd:	e9 be 00 00 00       	jmp    0x1800049a0
   1800048e2:	48 8b 0d 2f fe 00 00 	mov    0xfe2f(%rip),%rcx        # 0x180014718
   1800048e9:	e8 8e 9c 00 00       	call   0x18000e57c
   1800048ee:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   1800048f3:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800048f8:	e8 7f 9c 00 00       	call   0x18000e57c
   1800048fd:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180004902:	48 8d 44 01 11       	lea    0x11(%rcx,%rax,1),%rax
   180004907:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000490b:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000490f:	8b c8                	mov    %eax,%ecx
   180004911:	e8 b8 8b 00 00       	call   0x18000d4ce
   180004916:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000491b:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004920:	e8 1b fb ff ff       	call   0x180004440
   180004925:	48 8d 15 94 f7 00 00 	lea    0xf794(%rip),%rdx        # 0x1800140c0
   18000492c:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004931:	e8 40 9c 00 00       	call   0x18000e576
   180004936:	48 8b 15 db fd 00 00 	mov    0xfddb(%rip),%rdx        # 0x180014718
   18000493d:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004942:	e8 23 9c 00 00       	call   0x18000e56a
   180004947:	48 8b 54 24 30       	mov    0x30(%rsp),%rdx
   18000494c:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004951:	e8 14 9c 00 00       	call   0x18000e56a
   180004956:	4c 8d 44 24 48       	lea    0x48(%rsp),%r8
   18000495b:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000495f:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004964:	e8 f7 61 00 00       	call   0x18000ab60
   180004969:	ba 10 00 00 00       	mov    $0x10,%edx
   18000496e:	48 8d 4c 24 48       	lea    0x48(%rsp),%rcx
   180004973:	e8 a8 82 00 00       	call   0x18000cc20
   180004978:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   18000497d:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180004982:	e8 b9 fa ff ff       	call   0x180004440
   180004987:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000498c:	e8 49 8b 00 00       	call   0x18000d4da
   180004991:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004996:	e8 3f 8b 00 00       	call   0x18000d4da
   18000499b:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   1800049a0:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   1800049a5:	48 33 cc             	xor    %rsp,%rcx
   1800049a8:	e8 43 90 00 00       	call   0x18000d9f0
   1800049ad:	48 83 c4 68          	add    $0x68,%rsp
   1800049b1:	c3                   	ret
   1800049b2:	cc                   	int3
   1800049b3:	cc                   	int3
   1800049b4:	cc                   	int3
   1800049b5:	cc                   	int3
   1800049b6:	cc                   	int3
   1800049b7:	cc                   	int3
   1800049b8:	cc                   	int3
   1800049b9:	cc                   	int3
   1800049ba:	cc                   	int3
   1800049bb:	cc                   	int3
   1800049bc:	cc                   	int3
   1800049bd:	cc                   	int3
   1800049be:	cc                   	int3
   1800049bf:	cc                   	int3
   1800049c0:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800049c5:	48 81 ec a8 04 00 00 	sub    $0x4a8,%rsp
   1800049cc:	48 8b 05 25 fc 00 00 	mov    0xfc25(%rip),%rax        # 0x1800145f8
   1800049d3:	48 33 c4             	xor    %rsp,%rax
   1800049d6:	48 89 84 24 90 04 00 	mov    %rax,0x490(%rsp)
   1800049dd:	00 
   1800049de:	48 8d 05 a7 f6 00 00 	lea    0xf6a7(%rip),%rax        # 0x18001408c
   1800049e5:	48 89 44 24 78       	mov    %rax,0x78(%rsp)
   1800049ea:	48 c7 44 24 50 00 00 	movq   $0x0,0x50(%rsp)
   1800049f1:	00 00 
   1800049f3:	48 c7 44 24 70 00 00 	movq   $0x0,0x70(%rsp)
   1800049fa:	00 00 
   1800049fc:	c7 44 24 58 00 00 00 	movl   $0x0,0x58(%rsp)
   180004a03:	00 
   180004a04:	c7 44 24 48 00 00 00 	movl   $0x0,0x48(%rsp)
   180004a0b:	00 
   180004a0c:	48 8b 8c 24 b0 04 00 	mov    0x4b0(%rsp),%rcx
   180004a13:	00 
   180004a14:	e8 63 9b 00 00       	call   0x18000e57c
   180004a19:	48 ff c0             	inc    %rax
   180004a1c:	48 8b c8             	mov    %rax,%rcx
   180004a1f:	e8 aa 8a 00 00       	call   0x18000d4ce
   180004a24:	48 8b c8             	mov    %rax,%rcx
   180004a27:	e8 14 fa ff ff       	call   0x180004440
   180004a2c:	48 89 44 24 68       	mov    %rax,0x68(%rsp)
   180004a31:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   180004a36:	48 89 44 24 60       	mov    %rax,0x60(%rsp)
   180004a3b:	48 8b 94 24 b0 04 00 	mov    0x4b0(%rsp),%rdx
   180004a42:	00 
   180004a43:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180004a48:	e8 29 9b 00 00       	call   0x18000e576
   180004a4d:	48 8d 15 48 f6 00 00 	lea    0xf648(%rip),%rdx        # 0x18001409c
   180004a54:	48 8b 4c 24 60       	mov    0x60(%rsp),%rcx
   180004a59:	e8 fa 9a 00 00       	call   0x18000e558
   180004a5e:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   180004a63:	48 83 7c 24 40 00    	cmpq   $0x0,0x40(%rsp)
   180004a69:	74 0e                	je     0x180004a79
   180004a6b:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180004a70:	48 83 c0 03          	add    $0x3,%rax
   180004a74:	48 89 44 24 60       	mov    %rax,0x60(%rsp)
   180004a79:	48 8d 15 2c f6 00 00 	lea    0xf62c(%rip),%rdx        # 0x1800140ac
   180004a80:	48 8b 4c 24 60       	mov    0x60(%rsp),%rcx
   180004a85:	e8 ce 9a 00 00       	call   0x18000e558
   180004a8a:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   180004a8f:	48 83 7c 24 40 00    	cmpq   $0x0,0x40(%rsp)
   180004a95:	74 35                	je     0x180004acc
   180004a97:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   180004a9c:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180004aa1:	48 2b c8             	sub    %rax,%rcx
   180004aa4:	48 8b c1             	mov    %rcx,%rax
   180004aa7:	48 8b 8c 24 b0 04 00 	mov    0x4b0(%rsp),%rcx
   180004aae:	00 
   180004aaf:	48 03 c8             	add    %rax,%rcx
   180004ab2:	48 8b c1             	mov    %rcx,%rax
   180004ab5:	48 89 44 24 78       	mov    %rax,0x78(%rsp)
   180004aba:	b8 01 00 00 00       	mov    $0x1,%eax
   180004abf:	48 6b c0 00          	imul   $0x0,%rax,%rax
   180004ac3:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180004ac8:	c6 04 01 00          	movb   $0x0,(%rcx,%rax,1)
   180004acc:	48 8d 44 24 48       	lea    0x48(%rsp),%rax
   180004ad1:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180004ad6:	48 8d 44 24 50       	lea    0x50(%rsp),%rax
   180004adb:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180004ae0:	48 8d 44 24 58       	lea    0x58(%rsp),%rax
   180004ae5:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004aea:	41 b9 00 04 00 00    	mov    $0x400,%r9d
   180004af0:	4c 8d 84 24 80 00 00 	lea    0x80(%rsp),%r8
   180004af7:	00 
   180004af8:	48 8b 54 24 78       	mov    0x78(%rsp),%rdx
   180004afd:	48 8b 4c 24 60       	mov    0x60(%rsp),%rcx
   180004b02:	e8 19 88 00 00       	call   0x18000d320
   180004b07:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   180004b0d:	0f 84 c3 00 00 00    	je     0x180004bd6
   180004b13:	83 7c 24 48 00       	cmpl   $0x0,0x48(%rsp)
   180004b18:	0f 84 b8 00 00 00    	je     0x180004bd6
   180004b1e:	81 7c 24 58 c8 00 00 	cmpl   $0xc8,0x58(%rsp)
   180004b25:	00 
   180004b26:	0f 85 aa 00 00 00    	jne    0x180004bd6
   180004b2c:	8b 44 24 48          	mov    0x48(%rsp),%eax
   180004b30:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180004b35:	c6 04 01 00          	movb   $0x0,(%rcx,%rax,1)
   180004b39:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180004b3e:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   180004b43:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180004b48:	0f be 00             	movsbl (%rax),%eax
   180004b4b:	85 c0                	test   %eax,%eax
   180004b4d:	74 1c                	je     0x180004b6b
   180004b4f:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180004b54:	0f be 00             	movsbl (%rax),%eax
   180004b57:	83 f8 20             	cmp    $0x20,%eax
   180004b5a:	75 0f                	jne    0x180004b6b
   180004b5c:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180004b61:	48 ff c0             	inc    %rax
   180004b64:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   180004b69:	eb d8                	jmp    0x180004b43
   180004b6b:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180004b70:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
   180004b75:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180004b7a:	0f be 00             	movsbl (%rax),%eax
   180004b7d:	85 c0                	test   %eax,%eax
   180004b7f:	74 1c                	je     0x180004b9d
   180004b81:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180004b86:	0f be 00             	movsbl (%rax),%eax
   180004b89:	83 f8 20             	cmp    $0x20,%eax
   180004b8c:	74 0f                	je     0x180004b9d
   180004b8e:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180004b93:	48 ff c0             	inc    %rax
   180004b96:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   180004b9b:	eb d8                	jmp    0x180004b75
   180004b9d:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180004ba2:	c6 00 00             	movb   $0x0,(%rax)
   180004ba5:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180004baa:	e8 cd 99 00 00       	call   0x18000e57c
   180004baf:	48 ff c0             	inc    %rax
   180004bb2:	48 8b c8             	mov    %rax,%rcx
   180004bb5:	e8 14 89 00 00       	call   0x18000d4ce
   180004bba:	48 8b c8             	mov    %rax,%rcx
   180004bbd:	e8 7e f8 ff ff       	call   0x180004440
   180004bc2:	48 89 44 24 70       	mov    %rax,0x70(%rsp)
   180004bc7:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   180004bcc:	48 8b 4c 24 70       	mov    0x70(%rsp),%rcx
   180004bd1:	e8 a0 99 00 00       	call   0x18000e576
   180004bd6:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180004bdb:	e8 fa 88 00 00       	call   0x18000d4da
   180004be0:	48 8b 44 24 70       	mov    0x70(%rsp),%rax
   180004be5:	48 8b 8c 24 90 04 00 	mov    0x490(%rsp),%rcx
   180004bec:	00 
   180004bed:	48 33 cc             	xor    %rsp,%rcx
   180004bf0:	e8 fb 8d 00 00       	call   0x18000d9f0
   180004bf5:	48 81 c4 a8 04 00 00 	add    $0x4a8,%rsp
   180004bfc:	c3                   	ret
   180004bfd:	cc                   	int3
   180004bfe:	cc                   	int3
   180004bff:	cc                   	int3
   180004c00:	cc                   	int3
   180004c01:	cc                   	int3
   180004c02:	cc                   	int3
   180004c03:	cc                   	int3
   180004c04:	cc                   	int3
   180004c05:	cc                   	int3
   180004c06:	cc                   	int3
   180004c07:	cc                   	int3
   180004c08:	cc                   	int3
   180004c09:	cc                   	int3
   180004c0a:	cc                   	int3
   180004c0b:	cc                   	int3
   180004c0c:	cc                   	int3
   180004c0d:	cc                   	int3
   180004c0e:	cc                   	int3
   180004c0f:	cc                   	int3
   180004c10:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180004c15:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180004c1a:	48 83 ec 48          	sub    $0x48,%rsp
   180004c1e:	e8 d5 88 00 00       	call   0x18000d4f8
   180004c23:	48 8b c8             	mov    %rax,%rcx
   180004c26:	e8 4b 89 00 00       	call   0x18000d576
   180004c2b:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180004c30:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180004c35:	48 8b 0d ec fa 00 00 	mov    0xfaec(%rip),%rcx        # 0x180014728
   180004c3c:	e8 17 89 00 00       	call   0x18000d558
   180004c41:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004c46:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180004c4b:	e8 26 89 00 00       	call   0x18000d576
   180004c50:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   180004c55:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004c5a:	e8 d1 c3 ff ff       	call   0x180001030
   180004c5f:	0f b6 c0             	movzbl %al,%eax
   180004c62:	85 c0                	test   %eax,%eax
   180004c64:	74 20                	je     0x180004c86
   180004c66:	e8 e7 88 00 00       	call   0x18000d552
   180004c6b:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004c70:	4c 8b 44 24 20       	mov    0x20(%rsp),%r8
   180004c75:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180004c7a:	48 8b 0d a7 fa 00 00 	mov    0xfaa7(%rip),%rcx        # 0x180014728
   180004c81:	e8 d8 88 00 00       	call   0x18000d55e
   180004c86:	48 83 7c 24 58 00    	cmpq   $0x0,0x58(%rsp)
   180004c8c:	74 0c                	je     0x180004c9a
   180004c8e:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   180004c93:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180004c98:	eb 0c                	jmp    0x180004ca6
   180004c9a:	48 8d 05 a7 fa 00 00 	lea    0xfaa7(%rip),%rax        # 0x180014748
   180004ca1:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180004ca6:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180004cab:	e8 c6 88 00 00       	call   0x18000d576
   180004cb0:	4c 8b c0             	mov    %rax,%r8
   180004cb3:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   180004cb8:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004cbd:	e8 9c 88 00 00       	call   0x18000d55e
   180004cc2:	48 83 c4 48          	add    $0x48,%rsp
   180004cc6:	c3                   	ret
   180004cc7:	cc                   	int3
   180004cc8:	cc                   	int3
   180004cc9:	cc                   	int3
   180004cca:	cc                   	int3
   180004ccb:	cc                   	int3
   180004ccc:	cc                   	int3
   180004ccd:	cc                   	int3
   180004cce:	cc                   	int3
   180004ccf:	cc                   	int3
   180004cd0:	89 54 24 10          	mov    %edx,0x10(%rsp)
   180004cd4:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180004cd9:	48 83 ec 48          	sub    $0x48,%rsp
   180004cdd:	e8 16 88 00 00       	call   0x18000d4f8
   180004ce2:	48 8b c8             	mov    %rax,%rcx
   180004ce5:	e8 8c 88 00 00       	call   0x18000d576
   180004cea:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180004cef:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180004cf4:	48 8b 0d 2d fa 00 00 	mov    0xfa2d(%rip),%rcx        # 0x180014728
   180004cfb:	e8 58 88 00 00       	call   0x18000d558
   180004d00:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004d05:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180004d0a:	e8 67 88 00 00       	call   0x18000d576
   180004d0f:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180004d14:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004d19:	e8 12 c3 ff ff       	call   0x180001030
   180004d1e:	0f b6 c0             	movzbl %al,%eax
   180004d21:	85 c0                	test   %eax,%eax
   180004d23:	74 20                	je     0x180004d45
   180004d25:	e8 28 88 00 00       	call   0x18000d552
   180004d2a:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004d2f:	4c 8b 44 24 20       	mov    0x20(%rsp),%r8
   180004d34:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180004d39:	48 8b 0d e8 f9 00 00 	mov    0xf9e8(%rip),%rcx        # 0x180014728
   180004d40:	e8 19 88 00 00       	call   0x18000d55e
   180004d45:	8b 4c 24 58          	mov    0x58(%rsp),%ecx
   180004d49:	e8 92 c5 ff ff       	call   0x1800012e0
   180004d4e:	4c 8b c0             	mov    %rax,%r8
   180004d51:	48 8b 54 24 30       	mov    0x30(%rsp),%rdx
   180004d56:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004d5b:	e8 fe 87 00 00       	call   0x18000d55e
   180004d60:	48 83 c4 48          	add    $0x48,%rsp
   180004d64:	c3                   	ret
   180004d65:	cc                   	int3
   180004d66:	cc                   	int3
   180004d67:	cc                   	int3
   180004d68:	cc                   	int3
   180004d69:	cc                   	int3
   180004d6a:	cc                   	int3
   180004d6b:	cc                   	int3
   180004d6c:	cc                   	int3
   180004d6d:	cc                   	int3
   180004d6e:	cc                   	int3
   180004d6f:	cc                   	int3
   180004d70:	89 54 24 10          	mov    %edx,0x10(%rsp)
   180004d74:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180004d79:	48 83 ec 38          	sub    $0x38,%rsp
   180004d7d:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180004d82:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004d87:	8b 44 24 48          	mov    0x48(%rsp),%eax
   180004d8b:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004d90:	48 03 c8             	add    %rax,%rcx
   180004d93:	48 8b c1             	mov    %rcx,%rax
   180004d96:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180004d9b:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   180004da0:	48 39 44 24 20       	cmp    %rax,0x20(%rsp)
   180004da5:	73 26                	jae    0x180004dcd
   180004da7:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180004dac:	0f b6 00             	movzbl (%rax),%eax
   180004daf:	8b c8                	mov    %eax,%ecx
   180004db1:	ff 15 31 a4 00 00    	call   *0xa431(%rip)        # 0x18000f1e8
   180004db7:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004dbc:	88 01                	mov    %al,(%rcx)
   180004dbe:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180004dc3:	48 ff c0             	inc    %rax
   180004dc6:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004dcb:	eb ce                	jmp    0x180004d9b
   180004dcd:	48 83 c4 38          	add    $0x38,%rsp
   180004dd1:	c3                   	ret
   180004dd2:	cc                   	int3
   180004dd3:	cc                   	int3
   180004dd4:	cc                   	int3
   180004dd5:	cc                   	int3
   180004dd6:	cc                   	int3
   180004dd7:	cc                   	int3
   180004dd8:	cc                   	int3
   180004dd9:	cc                   	int3
   180004dda:	cc                   	int3
   180004ddb:	cc                   	int3
   180004ddc:	cc                   	int3
   180004ddd:	cc                   	int3
   180004dde:	cc                   	int3
   180004ddf:	cc                   	int3
   180004de0:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180004de5:	48 83 ec 38          	sub    $0x38,%rsp
   180004de9:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180004dee:	e8 77 87 00 00       	call   0x18000d56a
   180004df3:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180004df8:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180004dfd:	48 8b 05 8c a4 00 00 	mov    0xa48c(%rip),%rax        # 0x18000f290
   180004e04:	48 8b 08             	mov    (%rax),%rcx
   180004e07:	e8 76 87 00 00       	call   0x18000d582
   180004e0c:	85 c0                	test   %eax,%eax
   180004e0e:	74 3c                	je     0x180004e4c
   180004e10:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180004e15:	48 8b 05 74 a4 00 00 	mov    0xa474(%rip),%rax        # 0x18000f290
   180004e1c:	48 8b 08             	mov    (%rax),%rcx
   180004e1f:	e8 64 87 00 00       	call   0x18000d588
   180004e24:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004e29:	48 83 7c 24 20 04    	cmpq   $0x4,0x20(%rsp)
   180004e2f:	74 1b                	je     0x180004e4c
   180004e31:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004e36:	e8 15 c5 ff ff       	call   0x180001350
   180004e3b:	83 f8 05             	cmp    $0x5,%eax
   180004e3e:	75 0c                	jne    0x180004e4c
   180004e40:	48 8d 4c 24 20       	lea    0x20(%rsp),%rcx
   180004e45:	e8 d2 86 00 00       	call   0x18000d51c
   180004e4a:	eb 02                	jmp    0x180004e4e
   180004e4c:	33 c0                	xor    %eax,%eax
   180004e4e:	48 83 c4 38          	add    $0x38,%rsp
   180004e52:	c3                   	ret
   180004e53:	cc                   	int3
   180004e54:	cc                   	int3
   180004e55:	cc                   	int3
   180004e56:	cc                   	int3
   180004e57:	cc                   	int3
   180004e58:	cc                   	int3
   180004e59:	cc                   	int3
   180004e5a:	cc                   	int3
   180004e5b:	cc                   	int3
   180004e5c:	cc                   	int3
   180004e5d:	cc                   	int3
   180004e5e:	cc                   	int3
   180004e5f:	cc                   	int3
   180004e60:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180004e65:	48 83 ec 38          	sub    $0x38,%rsp
   180004e69:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180004e6e:	e8 f7 86 00 00       	call   0x18000d56a
   180004e73:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004e78:	48 8b 54 24 20       	mov    0x20(%rsp),%rdx
   180004e7d:	48 8b 05 0c a4 00 00 	mov    0xa40c(%rip),%rax        # 0x18000f290
   180004e84:	48 8b 08             	mov    (%rax),%rcx
   180004e87:	e8 f6 86 00 00       	call   0x18000d582
   180004e8c:	85 c0                	test   %eax,%eax
   180004e8e:	74 36                	je     0x180004ec6
   180004e90:	48 8b 54 24 20       	mov    0x20(%rsp),%rdx
   180004e95:	48 8b 05 f4 a3 00 00 	mov    0xa3f4(%rip),%rax        # 0x18000f290
   180004e9c:	48 8b 08             	mov    (%rax),%rcx
   180004e9f:	e8 e4 86 00 00       	call   0x18000d588
   180004ea4:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180004ea9:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180004eae:	e8 cd c1 ff ff       	call   0x180001080
   180004eb3:	0f b6 c0             	movzbl %al,%eax
   180004eb6:	85 c0                	test   %eax,%eax
   180004eb8:	74 0c                	je     0x180004ec6
   180004eba:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180004ebf:	e8 dc c3 ff ff       	call   0x1800012a0
   180004ec4:	eb 02                	jmp    0x180004ec8
   180004ec6:	33 c0                	xor    %eax,%eax
   180004ec8:	48 83 c4 38          	add    $0x38,%rsp
   180004ecc:	c3                   	ret
   180004ecd:	cc                   	int3
   180004ece:	cc                   	int3
   180004ecf:	cc                   	int3
   180004ed0:	cc                   	int3
   180004ed1:	cc                   	int3
   180004ed2:	cc                   	int3
   180004ed3:	cc                   	int3
   180004ed4:	cc                   	int3
   180004ed5:	cc                   	int3
   180004ed6:	cc                   	int3
   180004ed7:	cc                   	int3
   180004ed8:	cc                   	int3
   180004ed9:	cc                   	int3
   180004eda:	cc                   	int3
   180004edb:	cc                   	int3
   180004edc:	cc                   	int3
   180004edd:	cc                   	int3
   180004ede:	cc                   	int3
   180004edf:	cc                   	int3
   180004ee0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180004ee5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180004eea:	48 83 ec 38          	sub    $0x38,%rsp
   180004eee:	48 83 7c 24 48 00    	cmpq   $0x0,0x48(%rsp)
   180004ef4:	74 0c                	je     0x180004f02
   180004ef6:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   180004efb:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004f00:	eb 0c                	jmp    0x180004f0e
   180004f02:	48 8d 05 40 f8 00 00 	lea    0xf840(%rip),%rax        # 0x180014749
   180004f09:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180004f0e:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180004f13:	e8 5e 86 00 00       	call   0x18000d576
   180004f18:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180004f1d:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180004f22:	e8 4f 86 00 00       	call   0x18000d576
   180004f27:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180004f2c:	4c 8b c1             	mov    %rcx,%r8
   180004f2f:	48 8b d0             	mov    %rax,%rdx
   180004f32:	48 8b 0d f7 f7 00 00 	mov    0xf7f7(%rip),%rcx        # 0x180014730
   180004f39:	e8 20 86 00 00       	call   0x18000d55e
   180004f3e:	48 83 c4 38          	add    $0x38,%rsp
   180004f42:	c3                   	ret
   180004f43:	cc                   	int3
   180004f44:	cc                   	int3
   180004f45:	cc                   	int3
   180004f46:	cc                   	int3
   180004f47:	cc                   	int3
   180004f48:	cc                   	int3
   180004f49:	cc                   	int3
   180004f4a:	cc                   	int3
   180004f4b:	cc                   	int3
   180004f4c:	cc                   	int3
   180004f4d:	cc                   	int3
   180004f4e:	cc                   	int3
   180004f4f:	cc                   	int3
   180004f50:	48 83 ec 28          	sub    $0x28,%rsp
   180004f54:	48 8d 0d 85 f1 00 00 	lea    0xf185(%rip),%rcx        # 0x1800140e0
   180004f5b:	e8 e0 85 00 00       	call   0x18000d540
   180004f60:	48 89 05 49 e1 00 00 	mov    %rax,0xe149(%rip)        # 0x1800130b0
   180004f67:	41 b9 01 00 00 00    	mov    $0x1,%r9d
   180004f6d:	4c 8d 05 3c c7 ff ff 	lea    -0x38c4(%rip),%r8        # 0x1800016b0
   180004f74:	48 8d 15 71 f1 00 00 	lea    0xf171(%rip),%rdx        # 0x1800140ec
   180004f7b:	48 8b 0d 2e e1 00 00 	mov    0xe12e(%rip),%rcx        # 0x1800130b0
   180004f82:	e8 77 85 00 00       	call   0x18000d4fe
   180004f87:	45 33 c9             	xor    %r9d,%r9d
   180004f8a:	4c 8d 05 1f f0 ff ff 	lea    -0xfe1(%rip),%r8        # 0x180003fb0
   180004f91:	48 8d 15 60 f1 00 00 	lea    0xf160(%rip),%rdx        # 0x1800140f8
   180004f98:	48 8b 0d 11 e1 00 00 	mov    0xe111(%rip),%rcx        # 0x1800130b0
   180004f9f:	e8 5a 85 00 00       	call   0x18000d4fe
   180004fa4:	45 33 c9             	xor    %r9d,%r9d
   180004fa7:	4c 8d 05 62 f1 ff ff 	lea    -0xe9e(%rip),%r8        # 0x180004110
   180004fae:	48 8d 15 5b f1 00 00 	lea    0xf15b(%rip),%rdx        # 0x180014110
   180004fb5:	48 8b 0d f4 e0 00 00 	mov    0xe0f4(%rip),%rcx        # 0x1800130b0
   180004fbc:	e8 3d 85 00 00       	call   0x18000d4fe
   180004fc1:	45 33 c9             	xor    %r9d,%r9d
   180004fc4:	4c 8d 05 a5 f1 ff ff 	lea    -0xe5b(%rip),%r8        # 0x180004170
   180004fcb:	48 8d 15 4e f1 00 00 	lea    0xf14e(%rip),%rdx        # 0x180014120
   180004fd2:	48 8b 0d d7 e0 00 00 	mov    0xe0d7(%rip),%rcx        # 0x1800130b0
   180004fd9:	e8 20 85 00 00       	call   0x18000d4fe
   180004fde:	41 b9 ff ff ff ff    	mov    $0xffffffff,%r9d
   180004fe4:	4c 8d 05 d5 f1 ff ff 	lea    -0xe2b(%rip),%r8        # 0x1800041c0
   180004feb:	48 8d 15 46 f1 00 00 	lea    0xf146(%rip),%rdx        # 0x180014138
   180004ff2:	48 8b 0d b7 e0 00 00 	mov    0xe0b7(%rip),%rcx        # 0x1800130b0
   180004ff9:	e8 00 85 00 00       	call   0x18000d4fe
   180004ffe:	41 b9 01 00 00 00    	mov    $0x1,%r9d
   180005004:	4c 8d 05 b5 f2 ff ff 	lea    -0xd4b(%rip),%r8        # 0x1800042c0
   18000500b:	48 8d 15 36 f1 00 00 	lea    0xf136(%rip),%rdx        # 0x180014148
   180005012:	48 8b 0d 97 e0 00 00 	mov    0xe097(%rip),%rcx        # 0x1800130b0
   180005019:	e8 e0 84 00 00       	call   0x18000d4fe
   18000501e:	41 b8 01 00 00 00    	mov    $0x1,%r8d
   180005024:	48 8d 15 85 c6 ff ff 	lea    -0x397b(%rip),%rdx        # 0x1800016b0
   18000502b:	48 8d 0d 26 f1 00 00 	lea    0xf126(%rip),%rcx        # 0x180014158
   180005032:	e8 cd 84 00 00       	call   0x18000d504
   180005037:	45 33 c0             	xor    %r8d,%r8d
   18000503a:	48 8d 15 6f ef ff ff 	lea    -0x1091(%rip),%rdx        # 0x180003fb0
   180005041:	48 8d 0d 20 f1 00 00 	lea    0xf120(%rip),%rcx        # 0x180014168
   180005048:	e8 b7 84 00 00       	call   0x18000d504
   18000504d:	45 33 c0             	xor    %r8d,%r8d
   180005050:	48 8d 15 b9 f0 ff ff 	lea    -0xf47(%rip),%rdx        # 0x180004110
   180005057:	48 8d 0d 2a f1 00 00 	lea    0xf12a(%rip),%rcx        # 0x180014188
   18000505e:	e8 a1 84 00 00       	call   0x18000d504
   180005063:	45 33 c0             	xor    %r8d,%r8d
   180005066:	48 8d 15 03 f1 ff ff 	lea    -0xefd(%rip),%rdx        # 0x180004170
   18000506d:	48 8d 0d 2c f1 00 00 	lea    0xf12c(%rip),%rcx        # 0x1800141a0
   180005074:	e8 8b 84 00 00       	call   0x18000d504
   180005079:	41 b8 ff ff ff ff    	mov    $0xffffffff,%r8d
   18000507f:	48 8d 15 3a f1 ff ff 	lea    -0xec6(%rip),%rdx        # 0x1800041c0
   180005086:	48 8d 0d 33 f1 00 00 	lea    0xf133(%rip),%rcx        # 0x1800141c0
   18000508d:	e8 72 84 00 00       	call   0x18000d504
   180005092:	41 b8 01 00 00 00    	mov    $0x1,%r8d
   180005098:	48 8d 15 21 f2 ff ff 	lea    -0xddf(%rip),%rdx        # 0x1800042c0
   18000509f:	48 8d 0d 32 f1 00 00 	lea    0xf132(%rip),%rcx        # 0x1800141d8
   1800050a6:	e8 59 84 00 00       	call   0x18000d504
   1800050ab:	48 8b 05 d6 a1 00 00 	mov    0xa1d6(%rip),%rax        # 0x18000f288
   1800050b2:	48 8b 10             	mov    (%rax),%rdx
   1800050b5:	48 8d 0d 34 f1 00 00 	lea    0xf134(%rip),%rcx        # 0x1800141f0
   1800050bc:	e8 79 84 00 00       	call   0x18000d53a
   1800050c1:	48 89 05 f8 df 00 00 	mov    %rax,0xdff8(%rip)        # 0x1800130c0
   1800050c8:	c7 05 4e f6 00 00 00 	movl   $0x0,0xf64e(%rip)        # 0x180014720
   1800050cf:	00 00 00 
   1800050d2:	48 8d 0d 4f f6 00 00 	lea    0xf64f(%rip),%rcx        # 0x180014728
   1800050d9:	e8 56 84 00 00       	call   0x18000d534
   1800050de:	e8 6f 84 00 00       	call   0x18000d552
   1800050e3:	48 89 05 3e f6 00 00 	mov    %rax,0xf63e(%rip)        # 0x180014728
   1800050ea:	41 b8 d0 00 00 00    	mov    $0xd0,%r8d
   1800050f0:	33 d2                	xor    %edx,%edx
   1800050f2:	48 8d 0d 57 f5 00 00 	lea    0xf557(%rip),%rcx        # 0x180014650
   1800050f9:	e8 4e 94 00 00       	call   0x18000e54c
   1800050fe:	33 d2                	xor    %edx,%edx
   180005100:	48 8d 0d 09 f2 ff ff 	lea    -0xdf7(%rip),%rcx        # 0x180004310
   180005107:	e8 64 84 00 00       	call   0x18000d570
   18000510c:	48 8d 0d ed f0 00 00 	lea    0xf0ed(%rip),%rcx        # 0x180014200
   180005113:	e8 c8 fc ff ff       	call   0x180004de0
   180005118:	48 89 05 19 f6 00 00 	mov    %rax,0xf619(%rip)        # 0x180014738
   18000511f:	48 8d 0d ea f0 00 00 	lea    0xf0ea(%rip),%rcx        # 0x180014210
   180005126:	e8 b5 fc ff ff       	call   0x180004de0
   18000512b:	48 89 05 0e f6 00 00 	mov    %rax,0xf60e(%rip)        # 0x180014740
   180005132:	48 8d 0d ef f0 00 00 	lea    0xf0ef(%rip),%rcx        # 0x180014228
   180005139:	e8 22 fd ff ff       	call   0x180004e60
   18000513e:	89 05 fc f4 00 00    	mov    %eax,0xf4fc(%rip)        # 0x180014640
   180005144:	48 8d 0d ed f0 00 00 	lea    0xf0ed(%rip),%rcx        # 0x180014238
   18000514b:	e8 10 fd ff ff       	call   0x180004e60
   180005150:	89 05 ce f5 00 00    	mov    %eax,0xf5ce(%rip)        # 0x180014724
   180005156:	48 8d 0d d3 f5 00 00 	lea    0xf5d3(%rip),%rcx        # 0x180014730
   18000515d:	e8 d2 83 00 00       	call   0x18000d534
   180005162:	e8 eb 83 00 00       	call   0x18000d552
   180005167:	48 89 05 c2 f5 00 00 	mov    %rax,0xf5c2(%rip)        # 0x180014730
   18000516e:	48 8d 15 d3 f0 00 00 	lea    0xf0d3(%rip),%rdx        # 0x180014248
   180005175:	48 8d 0d dc f0 00 00 	lea    0xf0dc(%rip),%rcx        # 0x180014258
   18000517c:	e8 5f fd ff ff       	call   0x180004ee0
   180005181:	48 8d 15 4c ef 00 00 	lea    0xef4c(%rip),%rdx        # 0x1800140d4
   180005188:	48 8d 0d d1 f0 00 00 	lea    0xf0d1(%rip),%rcx        # 0x180014260
   18000518f:	e8 4c fd ff ff       	call   0x180004ee0
   180005194:	48 8d 15 cd f0 00 00 	lea    0xf0cd(%rip),%rdx        # 0x180014268
   18000519b:	48 8d 0d ce f0 00 00 	lea    0xf0ce(%rip),%rcx        # 0x180014270
   1800051a2:	e8 39 fd ff ff       	call   0x180004ee0
   1800051a7:	48 83 c4 28          	add    $0x28,%rsp
   1800051ab:	c3                   	ret
   1800051ac:	cc                   	int3
   1800051ad:	cc                   	int3
   1800051ae:	cc                   	int3
   1800051af:	cc                   	int3
   1800051b0:	cc                   	int3
   1800051b1:	cc                   	int3
   1800051b2:	cc                   	int3
   1800051b3:	cc                   	int3
   1800051b4:	cc                   	int3
   1800051b5:	cc                   	int3
   1800051b6:	cc                   	int3
   1800051b7:	cc                   	int3
   1800051b8:	cc                   	int3
   1800051b9:	cc                   	int3
   1800051ba:	cc                   	int3
   1800051bb:	cc                   	int3
   1800051bc:	cc                   	int3
   1800051bd:	cc                   	int3
   1800051be:	cc                   	int3
   1800051bf:	cc                   	int3
   1800051c0:	89 54 24 10          	mov    %edx,0x10(%rsp)
   1800051c4:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800051c9:	48 83 ec 78          	sub    $0x78,%rsp
   1800051cd:	48 c7 44 24 28 00 00 	movq   $0x0,0x28(%rsp)
   1800051d4:	00 00 
   1800051d6:	c7 44 24 48 00 00 00 	movl   $0x0,0x48(%rsp)
   1800051dd:	00 
   1800051de:	c7 44 24 4c 00 00 00 	movl   $0x0,0x4c(%rsp)
   1800051e5:	00 
   1800051e6:	c7 44 24 38 00 04 00 	movl   $0x400,0x38(%rsp)
   1800051ed:	00 
   1800051ee:	48 8b 0d c3 e0 00 00 	mov    0xe0c3(%rip),%rcx        # 0x1800132b8
   1800051f5:	e8 82 93 00 00       	call   0x18000e57c
   1800051fa:	89 44 24 50          	mov    %eax,0x50(%rsp)
   1800051fe:	ba 00 80 00 00       	mov    $0x8000,%edx
   180005203:	48 8b 8c 24 80 00 00 	mov    0x80(%rsp),%rcx
   18000520a:	00 
   18000520b:	e8 50 c4 ff ff       	call   0x180001660
   180005210:	89 44 24 54          	mov    %eax,0x54(%rsp)
   180005214:	83 7c 24 54 ff       	cmpl   $0xffffffff,0x54(%rsp)
   180005219:	0f 84 60 03 00 00    	je     0x18000557f
   18000521f:	48 83 7c 24 28 00    	cmpq   $0x0,0x28(%rsp)
   180005225:	75 20                	jne    0x180005247
   180005227:	8b 44 24 38          	mov    0x38(%rsp),%eax
   18000522b:	ff c0                	inc    %eax
   18000522d:	8b c0                	mov    %eax,%eax
   18000522f:	8b c8                	mov    %eax,%ecx
   180005231:	e8 98 82 00 00       	call   0x18000d4ce
   180005236:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   18000523b:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180005240:	e8 fb f1 ff ff       	call   0x180004440
   180005245:	eb 29                	jmp    0x180005270
   180005247:	8b 44 24 48          	mov    0x48(%rsp),%eax
   18000524b:	8b 4c 24 38          	mov    0x38(%rsp),%ecx
   18000524f:	8d 44 08 01          	lea    0x1(%rax,%rcx,1),%eax
   180005253:	8b c0                	mov    %eax,%eax
   180005255:	8b d0                	mov    %eax,%edx
   180005257:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   18000525c:	e8 73 82 00 00       	call   0x18000d4d4
   180005261:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180005266:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   18000526b:	e8 d0 f1 ff ff       	call   0x180004440
   180005270:	8b 44 24 4c          	mov    0x4c(%rsp),%eax
   180005274:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180005279:	48 03 c8             	add    %rax,%rcx
   18000527c:	48 8b c1             	mov    %rcx,%rax
   18000527f:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   180005284:	8b 44 24 38          	mov    0x38(%rsp),%eax
   180005288:	8b 4c 24 48          	mov    0x48(%rsp),%ecx
   18000528c:	03 c8                	add    %eax,%ecx
   18000528e:	8b c1                	mov    %ecx,%eax
   180005290:	89 44 24 48          	mov    %eax,0x48(%rsp)
   180005294:	8b 44 24 38          	mov    0x38(%rsp),%eax
   180005298:	44 8b c0             	mov    %eax,%r8d
   18000529b:	48 8b 54 24 40       	mov    0x40(%rsp),%rdx
   1800052a0:	8b 4c 24 54          	mov    0x54(%rsp),%ecx
   1800052a4:	e8 43 82 00 00       	call   0x18000d4ec
   1800052a9:	89 44 24 58          	mov    %eax,0x58(%rsp)
   1800052ad:	8b 44 24 48          	mov    0x48(%rsp),%eax
   1800052b1:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   1800052b6:	c6 04 01 00          	movb   $0x0,(%rcx,%rax,1)
   1800052ba:	8b 44 24 50          	mov    0x50(%rsp),%eax
   1800052be:	39 44 24 4c          	cmp    %eax,0x4c(%rsp)
   1800052c2:	76 16                	jbe    0x1800052da
   1800052c4:	8b 44 24 50          	mov    0x50(%rsp),%eax
   1800052c8:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   1800052cd:	48 2b c8             	sub    %rax,%rcx
   1800052d0:	48 8b c1             	mov    %rcx,%rax
   1800052d3:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   1800052d8:	eb 0a                	jmp    0x1800052e4
   1800052da:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   1800052df:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   1800052e4:	8b 44 24 58          	mov    0x58(%rsp),%eax
   1800052e8:	8b 4c 24 4c          	mov    0x4c(%rsp),%ecx
   1800052ec:	03 c8                	add    %eax,%ecx
   1800052ee:	8b c1                	mov    %ecx,%eax
   1800052f0:	89 44 24 4c          	mov    %eax,0x4c(%rsp)
   1800052f4:	48 8b 15 bd df 00 00 	mov    0xdfbd(%rip),%rdx        # 0x1800132b8
   1800052fb:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180005300:	e8 53 92 00 00       	call   0x18000e558
   180005305:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   18000530a:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   180005310:	74 18                	je     0x18000532a
   180005312:	8b 44 24 50          	mov    0x50(%rsp),%eax
   180005316:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000531b:	48 03 c8             	add    %rax,%rcx
   18000531e:	48 8b c1             	mov    %rcx,%rax
   180005321:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180005326:	eb 48                	jmp    0x180005370
   180005328:	eb 38                	jmp    0x180005362
   18000532a:	48 8b 15 77 e4 00 00 	mov    0xe477(%rip),%rdx        # 0x1800137a8
   180005331:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180005336:	e8 1d 92 00 00       	call   0x18000e558
   18000533b:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180005340:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   180005346:	74 1a                	je     0x180005362
   180005348:	8b 44 24 50          	mov    0x50(%rsp),%eax
   18000534c:	ff c8                	dec    %eax
   18000534e:	8b c0                	mov    %eax,%eax
   180005350:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180005355:	48 03 c8             	add    %rax,%rcx
   180005358:	48 8b c1             	mov    %rcx,%rax
   18000535b:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180005360:	eb 0e                	jmp    0x180005370
   180005362:	8b 44 24 38          	mov    0x38(%rsp),%eax
   180005366:	39 44 24 58          	cmp    %eax,0x58(%rsp)
   18000536a:	0f 84 af fe ff ff    	je     0x18000521f
   180005370:	8b 4c 24 54          	mov    0x54(%rsp),%ecx
   180005374:	e8 6d 81 00 00       	call   0x18000d4e6
   180005379:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   18000537f:	75 14                	jne    0x180005395
   180005381:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180005386:	e8 4f 81 00 00       	call   0x18000d4da
   18000538b:	b8 0a 00 00 00       	mov    $0xa,%eax
   180005390:	e9 ef 01 00 00       	jmp    0x180005584
   180005395:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   18000539a:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000539f:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800053a4:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   1800053a9:	b8 01 00 00 00       	mov    $0x1,%eax
   1800053ae:	48 6b c0 00          	imul   $0x0,%rax,%rax
   1800053b2:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   1800053b7:	0f be 04 01          	movsbl (%rcx,%rax,1),%eax
   1800053bb:	83 f8 23             	cmp    $0x23,%eax
   1800053be:	0f 85 96 00 00 00    	jne    0x18000545a
   1800053c4:	b8 01 00 00 00       	mov    $0x1,%eax
   1800053c9:	48 6b c0 01          	imul   $0x1,%rax,%rax
   1800053cd:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   1800053d2:	0f be 04 01          	movsbl (%rcx,%rax,1),%eax
   1800053d6:	83 f8 21             	cmp    $0x21,%eax
   1800053d9:	75 7f                	jne    0x18000545a
   1800053db:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   1800053e0:	48 39 44 24 20       	cmp    %rax,0x20(%rsp)
   1800053e5:	73 1c                	jae    0x180005403
   1800053e7:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800053ec:	0f be 00             	movsbl (%rax),%eax
   1800053ef:	83 f8 0a             	cmp    $0xa,%eax
   1800053f2:	74 0f                	je     0x180005403
   1800053f4:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800053f9:	48 ff c0             	inc    %rax
   1800053fc:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180005401:	eb d8                	jmp    0x1800053db
   180005403:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180005408:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000540d:	48 2b c8             	sub    %rax,%rcx
   180005410:	48 8b c1             	mov    %rcx,%rax
   180005413:	8b d0                	mov    %eax,%edx
   180005415:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000541a:	e8 b1 42 00 00       	call   0x1800096d0
   18000541f:	89 44 24 5c          	mov    %eax,0x5c(%rsp)
   180005423:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180005428:	48 39 44 24 20       	cmp    %rax,0x20(%rsp)
   18000542d:	73 29                	jae    0x180005458
   18000542f:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180005434:	0f be 00             	movsbl (%rax),%eax
   180005437:	83 f8 0a             	cmp    $0xa,%eax
   18000543a:	74 0d                	je     0x180005449
   18000543c:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180005441:	0f be 00             	movsbl (%rax),%eax
   180005444:	83 f8 0d             	cmp    $0xd,%eax
   180005447:	75 0f                	jne    0x180005458
   180005449:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000544e:	48 ff c0             	inc    %rax
   180005451:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180005456:	eb cb                	jmp    0x180005423
   180005458:	eb 08                	jmp    0x180005462
   18000545a:	c7 44 24 5c 00 00 00 	movl   $0x0,0x5c(%rsp)
   180005461:	00 
   180005462:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180005467:	48 83 c0 02          	add    $0x2,%rax
   18000546b:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180005470:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180005475:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   18000547a:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000547f:	48 39 44 24 20       	cmp    %rax,0x20(%rsp)
   180005484:	73 1c                	jae    0x1800054a2
   180005486:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000548b:	0f be 00             	movsbl (%rax),%eax
   18000548e:	83 f8 20             	cmp    $0x20,%eax
   180005491:	74 0f                	je     0x1800054a2
   180005493:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180005498:	48 ff c0             	inc    %rax
   18000549b:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   1800054a0:	eb d8                	jmp    0x18000547a
   1800054a2:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800054a7:	c6 00 00             	movb   $0x0,(%rax)
   1800054aa:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   1800054af:	48 39 44 24 20       	cmp    %rax,0x20(%rsp)
   1800054b4:	73 1c                	jae    0x1800054d2
   1800054b6:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800054bb:	0f be 00             	movsbl (%rax),%eax
   1800054be:	83 f8 0a             	cmp    $0xa,%eax
   1800054c1:	74 0f                	je     0x1800054d2
   1800054c3:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800054c8:	48 ff c0             	inc    %rax
   1800054cb:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   1800054d0:	eb d8                	jmp    0x1800054aa
   1800054d2:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   1800054d7:	48 39 44 24 20       	cmp    %rax,0x20(%rsp)
   1800054dc:	73 29                	jae    0x180005507
   1800054de:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800054e3:	0f be 00             	movsbl (%rax),%eax
   1800054e6:	83 f8 0a             	cmp    $0xa,%eax
   1800054e9:	74 0d                	je     0x1800054f8
   1800054eb:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800054f0:	0f be 00             	movsbl (%rax),%eax
   1800054f3:	83 f8 0d             	cmp    $0xd,%eax
   1800054f6:	75 0f                	jne    0x180005507
   1800054f8:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800054fd:	48 ff c0             	inc    %rax
   180005500:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180005505:	eb cb                	jmp    0x1800054d2
   180005507:	48 8d 15 72 ed 00 00 	lea    0xed72(%rip),%rdx        # 0x180014280
   18000550e:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180005513:	e8 58 90 00 00       	call   0x18000e570
   180005518:	85 c0                	test   %eax,%eax
   18000551a:	74 11                	je     0x18000552d
   18000551c:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180005521:	e8 b4 7f 00 00       	call   0x18000d4da
   180005526:	b8 0a 00 00 00       	mov    $0xa,%eax
   18000552b:	eb 57                	jmp    0x180005584
   18000552d:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180005532:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180005537:	48 2b c8             	sub    %rax,%rcx
   18000553a:	48 8b c1             	mov    %rcx,%rax
   18000553d:	8b d0                	mov    %eax,%edx
   18000553f:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180005544:	e8 87 41 00 00       	call   0x1800096d0
   180005549:	33 44 24 5c          	xor    0x5c(%rsp),%eax
   18000554d:	89 44 24 60          	mov    %eax,0x60(%rsp)
   180005551:	8b 44 24 60          	mov    0x60(%rsp),%eax
   180005555:	39 84 24 88 00 00 00 	cmp    %eax,0x88(%rsp)
   18000555c:	74 11                	je     0x18000556f
   18000555e:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180005563:	e8 72 7f 00 00       	call   0x18000d4da
   180005568:	b8 11 00 00 00       	mov    $0x11,%eax
   18000556d:	eb 15                	jmp    0x180005584
   18000556f:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180005574:	e8 61 7f 00 00       	call   0x18000d4da
   180005579:	33 c0                	xor    %eax,%eax
   18000557b:	eb 07                	jmp    0x180005584
   18000557d:	eb 05                	jmp    0x180005584
   18000557f:	b8 0a 00 00 00       	mov    $0xa,%eax
   180005584:	48 83 c4 78          	add    $0x78,%rsp
   180005588:	c3                   	ret
   180005589:	cc                   	int3
   18000558a:	cc                   	int3
   18000558b:	cc                   	int3
   18000558c:	cc                   	int3
   18000558d:	cc                   	int3
   18000558e:	cc                   	int3
   18000558f:	cc                   	int3
   180005590:	48 8d 05 79 f9 00 00 	lea    0xf979(%rip),%rax        # 0x180014f10
   180005597:	c3                   	ret
   180005598:	cc                   	int3
   180005599:	cc                   	int3
   18000559a:	cc                   	int3
   18000559b:	cc                   	int3
   18000559c:	cc                   	int3
   18000559d:	cc                   	int3
   18000559e:	cc                   	int3
   18000559f:	cc                   	int3
   1800055a0:	48 8d 05 61 f9 00 00 	lea    0xf961(%rip),%rax        # 0x180014f08
   1800055a7:	c3                   	ret
   1800055a8:	cc                   	int3
   1800055a9:	cc                   	int3
   1800055aa:	cc                   	int3
   1800055ab:	cc                   	int3
   1800055ac:	cc                   	int3
   1800055ad:	cc                   	int3
   1800055ae:	cc                   	int3
   1800055af:	cc                   	int3
   1800055b0:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   1800055b5:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   1800055ba:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   1800055bf:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800055c4:	48 83 ec 48          	sub    $0x48,%rsp
   1800055c8:	e8 c3 ff ff ff       	call   0x180005590
   1800055cd:	48 8b 00             	mov    (%rax),%rax
   1800055d0:	48 83 c8 01          	or     $0x1,%rax
   1800055d4:	48 8b 4c 24 70       	mov    0x70(%rsp),%rcx
   1800055d9:	48 89 4c 24 28       	mov    %rcx,0x28(%rsp)
   1800055de:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   1800055e3:	48 89 4c 24 20       	mov    %rcx,0x20(%rsp)
   1800055e8:	4c 8b 4c 24 60       	mov    0x60(%rsp),%r9
   1800055ed:	4c 8b 44 24 58       	mov    0x58(%rsp),%r8
   1800055f2:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   1800055f7:	48 8b c8             	mov    %rax,%rcx
   1800055fa:	ff 15 d0 9b 00 00    	call   *0x9bd0(%rip)        # 0x18000f1d0
   180005600:	89 44 24 30          	mov    %eax,0x30(%rsp)
   180005604:	83 7c 24 30 00       	cmpl   $0x0,0x30(%rsp)
   180005609:	7d 0a                	jge    0x180005615
   18000560b:	c7 44 24 34 ff ff ff 	movl   $0xffffffff,0x34(%rsp)
   180005612:	ff 
   180005613:	eb 08                	jmp    0x18000561d
   180005615:	8b 44 24 30          	mov    0x30(%rsp),%eax
   180005619:	89 44 24 34          	mov    %eax,0x34(%rsp)
   18000561d:	8b 44 24 34          	mov    0x34(%rsp),%eax
   180005621:	48 83 c4 48          	add    $0x48,%rsp
   180005625:	c3                   	ret
   180005626:	cc                   	int3
   180005627:	cc                   	int3
   180005628:	cc                   	int3
   180005629:	cc                   	int3
   18000562a:	cc                   	int3
   18000562b:	cc                   	int3
   18000562c:	cc                   	int3
   18000562d:	cc                   	int3
   18000562e:	cc                   	int3
   18000562f:	cc                   	int3
   180005630:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   180005635:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   18000563a:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000563f:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180005644:	48 83 ec 38          	sub    $0x38,%rsp
   180005648:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   18000564d:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180005652:	4c 8b 4c 24 50       	mov    0x50(%rsp),%r9
   180005657:	4c 8b 44 24 48       	mov    0x48(%rsp),%r8
   18000565c:	48 c7 c2 ff ff ff ff 	mov    $0xffffffffffffffff,%rdx
   180005663:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180005668:	e8 43 ff ff ff       	call   0x1800055b0
   18000566d:	48 83 c4 38          	add    $0x38,%rsp
   180005671:	c3                   	ret
   180005672:	cc                   	int3
   180005673:	cc                   	int3
   180005674:	cc                   	int3
   180005675:	cc                   	int3
   180005676:	cc                   	int3
   180005677:	cc                   	int3
   180005678:	cc                   	int3
   180005679:	cc                   	int3
   18000567a:	cc                   	int3
   18000567b:	cc                   	int3
   18000567c:	cc                   	int3
   18000567d:	cc                   	int3
   18000567e:	cc                   	int3
   18000567f:	cc                   	int3
   180005680:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   180005685:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   18000568a:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000568f:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180005694:	48 83 ec 38          	sub    $0x38,%rsp
   180005698:	e8 03 ff ff ff       	call   0x1800055a0
   18000569d:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   1800056a2:	48 89 4c 24 28       	mov    %rcx,0x28(%rsp)
   1800056a7:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   1800056ac:	48 89 4c 24 20       	mov    %rcx,0x20(%rsp)
   1800056b1:	4c 8b 4c 24 48       	mov    0x48(%rsp),%r9
   1800056b6:	49 c7 c0 ff ff ff ff 	mov    $0xffffffffffffffff,%r8
   1800056bd:	48 8b 54 24 40       	mov    0x40(%rsp),%rdx
   1800056c2:	48 8b 08             	mov    (%rax),%rcx
   1800056c5:	ff 15 fd 9a 00 00    	call   *0x9afd(%rip)        # 0x18000f1c8
   1800056cb:	48 83 c4 38          	add    $0x38,%rsp
   1800056cf:	c3                   	ret
   1800056d0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   1800056d5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800056da:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   1800056df:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   1800056e4:	48 83 ec 38          	sub    $0x38,%rsp
   1800056e8:	48 8d 44 24 50       	lea    0x50(%rsp),%rax
   1800056ed:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   1800056f2:	4c 8b 4c 24 28       	mov    0x28(%rsp),%r9
   1800056f7:	45 33 c0             	xor    %r8d,%r8d
   1800056fa:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   1800056ff:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180005704:	e8 27 ff ff ff       	call   0x180005630
   180005709:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000570d:	48 c7 44 24 28 00 00 	movq   $0x0,0x28(%rsp)
   180005714:	00 00 
   180005716:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000571a:	48 83 c4 38          	add    $0x38,%rsp
   18000571e:	c3                   	ret
   18000571f:	cc                   	int3
   180005720:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180005725:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000572a:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   18000572f:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   180005734:	48 83 ec 38          	sub    $0x38,%rsp
   180005738:	48 8d 44 24 50       	lea    0x50(%rsp),%rax
   18000573d:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180005742:	4c 8b 4c 24 28       	mov    0x28(%rsp),%r9
   180005747:	45 33 c0             	xor    %r8d,%r8d
   18000574a:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   18000574f:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180005754:	e8 27 ff ff ff       	call   0x180005680
   180005759:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000575d:	48 c7 44 24 28 00 00 	movq   $0x0,0x28(%rsp)
   180005764:	00 00 
   180005766:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000576a:	48 83 c4 38          	add    $0x38,%rsp
   18000576e:	c3                   	ret
   18000576f:	cc                   	int3
   180005770:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   180005774:	48 83 ec 38          	sub    $0x38,%rsp
   180005778:	b9 20 00 00 00       	mov    $0x20,%ecx
   18000577d:	e8 4c 7d 00 00       	call   0x18000d4ce
   180005782:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180005787:	48 83 7c 24 20 00    	cmpq   $0x0,0x20(%rsp)
   18000578d:	74 67                	je     0x1800057f6
   18000578f:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180005794:	48 c7 40 08 00 04 00 	movq   $0x400,0x8(%rax)
   18000579b:	00 
   18000579c:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800057a1:	48 c7 40 10 00 00 00 	movq   $0x0,0x10(%rax)
   1800057a8:	00 
   1800057a9:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800057ae:	8b 4c 24 40          	mov    0x40(%rsp),%ecx
   1800057b2:	89 48 18             	mov    %ecx,0x18(%rax)
   1800057b5:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800057ba:	48 8b 48 08          	mov    0x8(%rax),%rcx
   1800057be:	e8 0b 7d 00 00       	call   0x18000d4ce
   1800057c3:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   1800057c8:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800057cd:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   1800057d2:	48 89 08             	mov    %rcx,(%rax)
   1800057d5:	48 83 7c 24 28 00    	cmpq   $0x0,0x28(%rsp)
   1800057db:	74 09                	je     0x1800057e6
   1800057dd:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800057e2:	eb 14                	jmp    0x1800057f8
   1800057e4:	eb 0e                	jmp    0x1800057f4
   1800057e6:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800057eb:	e8 ea 7c 00 00       	call   0x18000d4da
   1800057f0:	33 c0                	xor    %eax,%eax
   1800057f2:	eb 04                	jmp    0x1800057f8
   1800057f4:	eb 02                	jmp    0x1800057f8
   1800057f6:	33 c0                	xor    %eax,%eax
   1800057f8:	48 83 c4 38          	add    $0x38,%rsp
   1800057fc:	c3                   	ret
   1800057fd:	cc                   	int3
   1800057fe:	cc                   	int3
   1800057ff:	cc                   	int3
   180005800:	cc                   	int3
   180005801:	cc                   	int3
   180005802:	cc                   	int3
   180005803:	cc                   	int3
   180005804:	cc                   	int3
   180005805:	cc                   	int3
   180005806:	cc                   	int3
   180005807:	cc                   	int3
   180005808:	cc                   	int3
   180005809:	cc                   	int3
   18000580a:	cc                   	int3
   18000580b:	cc                   	int3
   18000580c:	cc                   	int3
   18000580d:	cc                   	int3
   18000580e:	cc                   	int3
   18000580f:	cc                   	int3
   180005810:	48 83 ec 28          	sub    $0x28,%rsp
   180005814:	33 c9                	xor    %ecx,%ecx
   180005816:	e8 55 ff ff ff       	call   0x180005770
   18000581b:	48 83 c4 28          	add    $0x28,%rsp
   18000581f:	c3                   	ret
   180005820:	cc                   	int3
   180005821:	cc                   	int3
   180005822:	cc                   	int3
   180005823:	cc                   	int3
   180005824:	cc                   	int3
   180005825:	cc                   	int3
   180005826:	cc                   	int3
   180005827:	cc                   	int3
   180005828:	cc                   	int3
   180005829:	cc                   	int3
   18000582a:	cc                   	int3
   18000582b:	cc                   	int3
   18000582c:	cc                   	int3
   18000582d:	cc                   	int3
   18000582e:	cc                   	int3
   18000582f:	cc                   	int3
   180005830:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   180005835:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000583a:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000583f:	48 83 ec 38          	sub    $0x38,%rsp
   180005843:	b9 20 00 00 00       	mov    $0x20,%ecx
   180005848:	e8 81 7c 00 00       	call   0x18000d4ce
   18000584d:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180005852:	48 83 7c 24 20 00    	cmpq   $0x0,0x20(%rsp)
   180005858:	74 3d                	je     0x180005897
   18000585a:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000585f:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180005864:	48 89 48 08          	mov    %rcx,0x8(%rax)
   180005868:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000586d:	48 c7 40 10 00 00 00 	movq   $0x0,0x10(%rax)
   180005874:	00 
   180005875:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000587a:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000587f:	48 89 08             	mov    %rcx,(%rax)
   180005882:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180005887:	8b 4c 24 50          	mov    0x50(%rsp),%ecx
   18000588b:	89 48 18             	mov    %ecx,0x18(%rax)
   18000588e:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180005893:	eb 04                	jmp    0x180005899
   180005895:	eb 02                	jmp    0x180005899
   180005897:	33 c0                	xor    %eax,%eax
   180005899:	48 83 c4 38          	add    $0x38,%rsp
   18000589d:	c3                   	ret
   18000589e:	cc                   	int3
   18000589f:	cc                   	int3
   1800058a0:	cc                   	int3
   1800058a1:	cc                   	int3
   1800058a2:	cc                   	int3
   1800058a3:	cc                   	int3
   1800058a4:	cc                   	int3
   1800058a5:	cc                   	int3
   1800058a6:	cc                   	int3
   1800058a7:	cc                   	int3
   1800058a8:	cc                   	int3
   1800058a9:	cc                   	int3
   1800058aa:	cc                   	int3
   1800058ab:	cc                   	int3
   1800058ac:	cc                   	int3
   1800058ad:	cc                   	int3
   1800058ae:	cc                   	int3
   1800058af:	cc                   	int3
   1800058b0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   1800058b5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800058ba:	48 83 ec 28          	sub    $0x28,%rsp
   1800058be:	45 33 c0             	xor    %r8d,%r8d
   1800058c1:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   1800058c6:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800058cb:	e8 60 ff ff ff       	call   0x180005830
   1800058d0:	48 83 c4 28          	add    $0x28,%rsp
   1800058d4:	c3                   	ret
   1800058d5:	cc                   	int3
   1800058d6:	cc                   	int3
   1800058d7:	cc                   	int3
   1800058d8:	cc                   	int3
   1800058d9:	cc                   	int3
   1800058da:	cc                   	int3
   1800058db:	cc                   	int3
   1800058dc:	cc                   	int3
   1800058dd:	cc                   	int3
   1800058de:	cc                   	int3
   1800058df:	cc                   	int3
   1800058e0:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800058e5:	48 83 ec 28          	sub    $0x28,%rsp
   1800058e9:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   1800058ef:	74 40                	je     0x180005931
   1800058f1:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   1800058f6:	48 83 38 00          	cmpq   $0x0,(%rax)
   1800058fa:	74 2b                	je     0x180005927
   1800058fc:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180005901:	8b 40 18             	mov    0x18(%rax),%eax
   180005904:	83 e0 01             	and    $0x1,%eax
   180005907:	85 c0                	test   %eax,%eax
   180005909:	75 1c                	jne    0x180005927
   18000590b:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180005910:	8b 40 18             	mov    0x18(%rax),%eax
   180005913:	83 e0 02             	and    $0x2,%eax
   180005916:	85 c0                	test   %eax,%eax
   180005918:	75 0d                	jne    0x180005927
   18000591a:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000591f:	48 8b 08             	mov    (%rax),%rcx
   180005922:	e8 b3 7b 00 00       	call   0x18000d4da
   180005927:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000592c:	e8 a9 7b 00 00       	call   0x18000d4da
   180005931:	48 83 c4 28          	add    $0x28,%rsp
   180005935:	c3                   	ret
   180005936:	cc                   	int3
   180005937:	cc                   	int3
   180005938:	cc                   	int3
   180005939:	cc                   	int3
   18000593a:	cc                   	int3
   18000593b:	cc                   	int3
   18000593c:	cc                   	int3
   18000593d:	cc                   	int3
   18000593e:	cc                   	int3
   18000593f:	cc                   	int3
   180005940:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180005945:	48 83 ec 28          	sub    $0x28,%rsp
   180005949:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   18000594f:	74 0a                	je     0x18000595b
   180005951:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180005956:	e8 7f 7b 00 00       	call   0x18000d4da
   18000595b:	48 83 c4 28          	add    $0x28,%rsp
   18000595f:	c3                   	ret
   180005960:	cc                   	int3
   180005961:	cc                   	int3
   180005962:	cc                   	int3
   180005963:	cc                   	int3
   180005964:	cc                   	int3
   180005965:	cc                   	int3
   180005966:	cc                   	int3
   180005967:	cc                   	int3
   180005968:	cc                   	int3
   180005969:	cc                   	int3
   18000596a:	cc                   	int3
   18000596b:	cc                   	int3
   18000596c:	cc                   	int3
   18000596d:	cc                   	int3
   18000596e:	cc                   	int3
   18000596f:	cc                   	int3
   180005970:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   180005975:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   18000597a:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000597f:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180005984:	48 83 ec 48          	sub    $0x48,%rsp
   180005988:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   18000598d:	48 0f af 44 24 60    	imul   0x60(%rsp),%rax
   180005993:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180005998:	48 03 41 10          	add    0x10(%rcx),%rax
   18000599c:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   1800059a1:	48 39 41 08          	cmp    %rax,0x8(%rcx)
   1800059a5:	0f 83 c1 00 00 00    	jae    0x180005a6c
   1800059ab:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   1800059b0:	8b 40 18             	mov    0x18(%rax),%eax
   1800059b3:	83 e0 01             	and    $0x1,%eax
   1800059b6:	85 c0                	test   %eax,%eax
   1800059b8:	0f 85 a7 00 00 00    	jne    0x180005a65
   1800059be:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   1800059c3:	48 8b 40 08          	mov    0x8(%rax),%rax
   1800059c7:	48 05 00 04 00 00    	add    $0x400,%rax
   1800059cd:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   1800059d2:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   1800059d7:	48 0f af 44 24 60    	imul   0x60(%rsp),%rax
   1800059dd:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   1800059e2:	48 03 41 10          	add    0x10(%rcx),%rax
   1800059e6:	48 39 44 24 28       	cmp    %rax,0x28(%rsp)
   1800059eb:	73 33                	jae    0x180005a20
   1800059ed:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   1800059f2:	48 0f af 44 24 60    	imul   0x60(%rsp),%rax
   1800059f8:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   1800059fd:	48 8b 49 10          	mov    0x10(%rcx),%rcx
   180005a01:	48 03 c8             	add    %rax,%rcx
   180005a04:	48 8b c1             	mov    %rcx,%rax
   180005a07:	33 d2                	xor    %edx,%edx
   180005a09:	b9 00 04 00 00       	mov    $0x400,%ecx
   180005a0e:	48 f7 f1             	div    %rcx
   180005a11:	48 ff c0             	inc    %rax
   180005a14:	48 69 c0 00 04 00 00 	imul   $0x400,%rax,%rax
   180005a1b:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180005a20:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180005a25:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   180005a2a:	48 8b 08             	mov    (%rax),%rcx
   180005a2d:	e8 a2 7a 00 00       	call   0x18000d4d4
   180005a32:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180005a37:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   180005a3d:	74 1d                	je     0x180005a5c
   180005a3f:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   180005a44:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180005a49:	48 89 08             	mov    %rcx,(%rax)
   180005a4c:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   180005a51:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180005a56:	48 89 48 08          	mov    %rcx,0x8(%rax)
   180005a5a:	eb 07                	jmp    0x180005a63
   180005a5c:	33 c0                	xor    %eax,%eax
   180005a5e:	e9 95 00 00 00       	jmp    0x180005af8
   180005a63:	eb 07                	jmp    0x180005a6c
   180005a65:	33 c0                	xor    %eax,%eax
   180005a67:	e9 8c 00 00 00       	jmp    0x180005af8
   180005a6c:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%rsp)
   180005a73:	00 
   180005a74:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   180005a7b:	00 
   180005a7c:	eb 0a                	jmp    0x180005a88
   180005a7e:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180005a82:	ff c0                	inc    %eax
   180005a84:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180005a88:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   180005a8d:	48 3b 44 24 60       	cmp    0x60(%rsp),%rax
   180005a92:	73 5f                	jae    0x180005af3
   180005a94:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   180005a99:	48 8b 00             	mov    (%rax),%rax
   180005a9c:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180005aa1:	48 03 41 10          	add    0x10(%rcx),%rax
   180005aa5:	4c 8b 44 24 58       	mov    0x58(%rsp),%r8
   180005aaa:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   180005aaf:	48 8b c8             	mov    %rax,%rcx
   180005ab2:	e8 8f 8a 00 00       	call   0x18000e546
   180005ab7:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   180005abc:	48 8b 40 10          	mov    0x10(%rax),%rax
   180005ac0:	48 03 44 24 58       	add    0x58(%rsp),%rax
   180005ac5:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180005aca:	48 89 41 10          	mov    %rax,0x10(%rcx)
   180005ace:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   180005ad3:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180005ad8:	48 03 c8             	add    %rax,%rcx
   180005adb:	48 8b c1             	mov    %rcx,%rax
   180005ade:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
   180005ae3:	48 63 44 24 24       	movslq 0x24(%rsp),%rax
   180005ae8:	48 03 44 24 58       	add    0x58(%rsp),%rax
   180005aed:	89 44 24 24          	mov    %eax,0x24(%rsp)
   180005af1:	eb 8b                	jmp    0x180005a7e
   180005af3:	48 63 44 24 24       	movslq 0x24(%rsp),%rax
   180005af8:	48 83 c4 48          	add    $0x48,%rsp
   180005afc:	c3                   	ret
   180005afd:	cc                   	int3
   180005afe:	cc                   	int3
   180005aff:	cc                   	int3
   180005b00:	cc                   	int3
   180005b01:	cc                   	int3
   180005b02:	cc                   	int3
   180005b03:	cc                   	int3
   180005b04:	cc                   	int3
   180005b05:	cc                   	int3
   180005b06:	cc                   	int3
   180005b07:	cc                   	int3
   180005b08:	cc                   	int3
   180005b09:	cc                   	int3
   180005b0a:	cc                   	int3
   180005b0b:	cc                   	int3
   180005b0c:	cc                   	int3
   180005b0d:	cc                   	int3
   180005b0e:	cc                   	int3
   180005b0f:	cc                   	int3
   180005b10:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   180005b15:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   180005b1a:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180005b1f:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180005b24:	48 83 ec 38          	sub    $0x38,%rsp
   180005b28:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%rsp)
   180005b2f:	00 
   180005b30:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   180005b37:	00 
   180005b38:	eb 0a                	jmp    0x180005b44
   180005b3a:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180005b3e:	ff c0                	inc    %eax
   180005b40:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180005b44:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   180005b49:	48 3b 44 24 50       	cmp    0x50(%rsp),%rax
   180005b4e:	73 7d                	jae    0x180005bcd
   180005b50:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   180005b55:	48 8b 40 10          	mov    0x10(%rax),%rax
   180005b59:	48 03 44 24 48       	add    0x48(%rsp),%rax
   180005b5e:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180005b63:	48 39 41 08          	cmp    %rax,0x8(%rcx)
   180005b67:	73 02                	jae    0x180005b6b
   180005b69:	eb 62                	jmp    0x180005bcd
   180005b6b:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   180005b70:	48 8b 00             	mov    (%rax),%rax
   180005b73:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180005b78:	48 03 41 10          	add    0x10(%rcx),%rax
   180005b7c:	4c 8b 44 24 48       	mov    0x48(%rsp),%r8
   180005b81:	48 8b d0             	mov    %rax,%rdx
   180005b84:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180005b89:	e8 b8 89 00 00       	call   0x18000e546
   180005b8e:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   180005b93:	48 8b 40 10          	mov    0x10(%rax),%rax
   180005b97:	48 03 44 24 48       	add    0x48(%rsp),%rax
   180005b9c:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   180005ba1:	48 89 41 10          	mov    %rax,0x10(%rcx)
   180005ba5:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   180005baa:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180005baf:	48 03 c8             	add    %rax,%rcx
   180005bb2:	48 8b c1             	mov    %rcx,%rax
   180005bb5:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   180005bba:	48 63 44 24 24       	movslq 0x24(%rsp),%rax
   180005bbf:	48 03 44 24 48       	add    0x48(%rsp),%rax
   180005bc4:	89 44 24 24          	mov    %eax,0x24(%rsp)
   180005bc8:	e9 6d ff ff ff       	jmp    0x180005b3a
   180005bcd:	48 63 44 24 24       	movslq 0x24(%rsp),%rax
   180005bd2:	48 83 c4 38          	add    $0x38,%rsp
   180005bd6:	c3                   	ret
   180005bd7:	cc                   	int3
   180005bd8:	cc                   	int3
   180005bd9:	cc                   	int3
   180005bda:	cc                   	int3
   180005bdb:	cc                   	int3
   180005bdc:	cc                   	int3
   180005bdd:	cc                   	int3
   180005bde:	cc                   	int3
   180005bdf:	cc                   	int3
   180005be0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180005be5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180005bea:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180005bef:	48 8b 40 10          	mov    0x10(%rax),%rax
   180005bf3:	48 03 44 24 08       	add    0x8(%rsp),%rax
   180005bf8:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180005bfd:	48 89 41 10          	mov    %rax,0x10(%rcx)
   180005c01:	c3                   	ret
   180005c02:	cc                   	int3
   180005c03:	cc                   	int3
   180005c04:	cc                   	int3
   180005c05:	cc                   	int3
   180005c06:	cc                   	int3
   180005c07:	cc                   	int3
   180005c08:	cc                   	int3
   180005c09:	cc                   	int3
   180005c0a:	cc                   	int3
   180005c0b:	cc                   	int3
   180005c0c:	cc                   	int3
   180005c0d:	cc                   	int3
   180005c0e:	cc                   	int3
   180005c0f:	cc                   	int3
   180005c10:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180005c15:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
   180005c1a:	48 c7 40 10 00 00 00 	movq   $0x0,0x10(%rax)
   180005c21:	00 
   180005c22:	c3                   	ret
   180005c23:	cc                   	int3
   180005c24:	cc                   	int3
   180005c25:	cc                   	int3
   180005c26:	cc                   	int3
   180005c27:	cc                   	int3
   180005c28:	cc                   	int3
   180005c29:	cc                   	int3
   180005c2a:	cc                   	int3
   180005c2b:	cc                   	int3
   180005c2c:	cc                   	int3
   180005c2d:	cc                   	int3
   180005c2e:	cc                   	int3
   180005c2f:	cc                   	int3
   180005c30:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180005c35:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180005c3a:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   180005c3f:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   180005c44:	48 83 ec 48          	sub    $0x48,%rsp
   180005c48:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   180005c4f:	00 
   180005c50:	48 8d 44 24 60       	lea    0x60(%rsp),%rax
   180005c55:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   180005c5a:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180005c5f:	48 8b 40 10          	mov    0x10(%rax),%rax
   180005c63:	48 05 00 04 00 00    	add    $0x400,%rax
   180005c69:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180005c6e:	48 39 41 08          	cmp    %rax,0x8(%rcx)
   180005c72:	73 71                	jae    0x180005ce5
   180005c74:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180005c79:	8b 40 18             	mov    0x18(%rax),%eax
   180005c7c:	83 e0 01             	and    $0x1,%eax
   180005c7f:	85 c0                	test   %eax,%eax
   180005c81:	75 62                	jne    0x180005ce5
   180005c83:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180005c88:	48 8b 40 10          	mov    0x10(%rax),%rax
   180005c8c:	48 05 00 04 00 00    	add    $0x400,%rax
   180005c92:	33 d2                	xor    %edx,%edx
   180005c94:	b9 00 04 00 00       	mov    $0x400,%ecx
   180005c99:	48 f7 f1             	div    %rcx
   180005c9c:	48 ff c0             	inc    %rax
   180005c9f:	48 69 c0 00 04 00 00 	imul   $0x400,%rax,%rax
   180005ca6:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180005cab:	48 8b 54 24 30       	mov    0x30(%rsp),%rdx
   180005cb0:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180005cb5:	48 8b 08             	mov    (%rax),%rcx
   180005cb8:	e8 17 78 00 00       	call   0x18000d4d4
   180005cbd:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180005cc2:	48 83 7c 24 28 00    	cmpq   $0x0,0x28(%rsp)
   180005cc8:	74 1b                	je     0x180005ce5
   180005cca:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180005ccf:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180005cd4:	48 89 08             	mov    %rcx,(%rax)
   180005cd7:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180005cdc:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180005ce1:	48 89 48 08          	mov    %rcx,0x8(%rax)
   180005ce5:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180005cea:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180005cef:	48 8b 49 10          	mov    0x10(%rcx),%rcx
   180005cf3:	48 8b 40 08          	mov    0x8(%rax),%rax
   180005cf7:	48 2b c1             	sub    %rcx,%rax
   180005cfa:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180005cff:	48 8b 09             	mov    (%rcx),%rcx
   180005d02:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   180005d07:	48 03 4a 10          	add    0x10(%rdx),%rcx
   180005d0b:	4c 8b 4c 24 38       	mov    0x38(%rsp),%r9
   180005d10:	4c 8b 44 24 58       	mov    0x58(%rsp),%r8
   180005d15:	48 8b d0             	mov    %rax,%rdx
   180005d18:	e8 71 78 00 00       	call   0x18000d58e
   180005d1d:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180005d21:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   180005d26:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180005d2b:	48 03 41 10          	add    0x10(%rcx),%rax
   180005d2f:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180005d34:	48 89 41 10          	mov    %rax,0x10(%rcx)
   180005d38:	48 c7 44 24 38 00 00 	movq   $0x0,0x38(%rsp)
   180005d3f:	00 00 
   180005d41:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180005d45:	48 83 c4 48          	add    $0x48,%rsp
   180005d49:	c3                   	ret
   180005d4a:	cc                   	int3
   180005d4b:	cc                   	int3
   180005d4c:	cc                   	int3
   180005d4d:	cc                   	int3
   180005d4e:	cc                   	int3
   180005d4f:	cc                   	int3
   180005d50:	b8 04 00 00 00       	mov    $0x4,%eax
   180005d55:	48 6b c0 01          	imul   $0x1,%rax,%rax
   180005d59:	48 8d 0d 00 f0 00 00 	lea    0xf000(%rip),%rcx        # 0x180014d60
   180005d60:	c7 04 01 01 01 00 00 	movl   $0x101,(%rcx,%rax,1)
   180005d67:	b8 04 00 00 00       	mov    $0x4,%eax
   180005d6c:	48 6b c0 12          	imul   $0x12,%rax,%rax
   180005d70:	48 8d 0d e9 ef 00 00 	lea    0xefe9(%rip),%rcx        # 0x180014d60
   180005d77:	c7 04 01 10 00 00 00 	movl   $0x10,(%rcx,%rax,1)
   180005d7e:	b8 04 00 00 00       	mov    $0x4,%eax
   180005d83:	48 6b c0 39          	imul   $0x39,%rax,%rax
   180005d87:	48 8d 0d d2 ef 00 00 	lea    0xefd2(%rip),%rcx        # 0x180014d60
   180005d8e:	c7 04 01 03 00 00 00 	movl   $0x3,(%rcx,%rax,1)
   180005d95:	b8 04 00 00 00       	mov    $0x4,%eax
   180005d9a:	48 6b c0 3a          	imul   $0x3a,%rax,%rax
   180005d9e:	48 8d 0d bb ef 00 00 	lea    0xefbb(%rip),%rcx        # 0x180014d60
   180005da5:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   180005dac:	b8 04 00 00 00       	mov    $0x4,%eax
   180005db1:	48 6b c0 3b          	imul   $0x3b,%rax,%rax
   180005db5:	48 8d 0d a4 ef 00 00 	lea    0xefa4(%rip),%rcx        # 0x180014d60
   180005dbc:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   180005dc3:	b8 04 00 00 00       	mov    $0x4,%eax
   180005dc8:	48 6b c0 5b          	imul   $0x5b,%rax,%rax
   180005dcc:	48 8d 0d 8d ef 00 00 	lea    0xef8d(%rip),%rcx        # 0x180014d60
   180005dd3:	c7 04 01 00 00 00 00 	movl   $0x0,(%rcx,%rax,1)
   180005dda:	b8 04 00 00 00       	mov    $0x4,%eax
   180005ddf:	48 6b c0 5c          	imul   $0x5c,%rax,%rax
   180005de3:	48 8d 0d 76 ef 00 00 	lea    0xef76(%rip),%rcx        # 0x180014d60
   180005dea:	c7 04 01 00 00 00 00 	movl   $0x0,(%rcx,%rax,1)
   180005df1:	b8 04 00 00 00       	mov    $0x4,%eax
   180005df6:	48 6b c0 5d          	imul   $0x5d,%rax,%rax
   180005dfa:	48 8d 0d 5f ef 00 00 	lea    0xef5f(%rip),%rcx        # 0x180014d60
   180005e01:	c7 04 01 00 00 00 00 	movl   $0x0,(%rcx,%rax,1)
   180005e08:	b8 04 00 00 00       	mov    $0x4,%eax
   180005e0d:	48 6b c0 5e          	imul   $0x5e,%rax,%rax
   180005e11:	48 8d 0d 48 ef 00 00 	lea    0xef48(%rip),%rcx        # 0x180014d60
   180005e18:	c7 04 01 00 00 00 00 	movl   $0x0,(%rcx,%rax,1)
   180005e1f:	b8 04 00 00 00       	mov    $0x4,%eax
   180005e24:	48 6b c0 02          	imul   $0x2,%rax,%rax
   180005e28:	48 8d 0d 31 ef 00 00 	lea    0xef31(%rip),%rcx        # 0x180014d60
   180005e2f:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   180005e36:	b8 04 00 00 00       	mov    $0x4,%eax
   180005e3b:	48 6b c0 07          	imul   $0x7,%rax,%rax
   180005e3f:	48 8d 0d 1a ef 00 00 	lea    0xef1a(%rip),%rcx        # 0x180014d60
   180005e46:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   180005e4d:	b8 04 00 00 00       	mov    $0x4,%eax
   180005e52:	48 6b c0 04          	imul   $0x4,%rax,%rax
   180005e56:	48 8d 0d 03 ef 00 00 	lea    0xef03(%rip),%rcx        # 0x180014d60
   180005e5d:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   180005e64:	b8 04 00 00 00       	mov    $0x4,%eax
   180005e69:	48 6b c0 09          	imul   $0x9,%rax,%rax
   180005e6d:	48 8d 0d ec ee 00 00 	lea    0xeeec(%rip),%rcx        # 0x180014d60
   180005e74:	c7 04 01 11 04 00 00 	movl   $0x411,(%rcx,%rax,1)
   180005e7b:	b8 04 00 00 00       	mov    $0x4,%eax
   180005e80:	48 6b c0 0a          	imul   $0xa,%rax,%rax
   180005e84:	48 8d 0d d5 ee 00 00 	lea    0xeed5(%rip),%rcx        # 0x180014d60
   180005e8b:	c7 04 01 11 04 00 00 	movl   $0x411,(%rcx,%rax,1)
   180005e92:	b8 04 00 00 00       	mov    $0x4,%eax
   180005e97:	48 6b c0 0b          	imul   $0xb,%rax,%rax
   180005e9b:	48 8d 0d be ee 00 00 	lea    0xeebe(%rip),%rcx        # 0x180014d60
   180005ea2:	c7 04 01 10 01 00 00 	movl   $0x110,(%rcx,%rax,1)
   180005ea9:	b8 04 00 00 00       	mov    $0x4,%eax
   180005eae:	48 6b c0 0c          	imul   $0xc,%rax,%rax
   180005eb2:	48 8d 0d a7 ee 00 00 	lea    0xeea7(%rip),%rcx        # 0x180014d60
   180005eb9:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   180005ec0:	b8 04 00 00 00       	mov    $0x4,%eax
   180005ec5:	48 6b c0 0e          	imul   $0xe,%rax,%rax
   180005ec9:	48 8d 0d 90 ee 00 00 	lea    0xee90(%rip),%rcx        # 0x180014d60
   180005ed0:	c7 04 01 01 00 00 00 	movl   $0x1,(%rcx,%rax,1)
   180005ed7:	b8 04 00 00 00       	mov    $0x4,%eax
   180005edc:	48 6b c0 0f          	imul   $0xf,%rax,%rax
   180005ee0:	48 8d 0d 79 ee 00 00 	lea    0xee79(%rip),%rcx        # 0x180014d60
   180005ee7:	c7 04 01 01 00 00 00 	movl   $0x1,(%rcx,%rax,1)
   180005eee:	b8 04 00 00 00       	mov    $0x4,%eax
   180005ef3:	48 6b c0 10          	imul   $0x10,%rax,%rax
   180005ef7:	48 8d 0d 62 ee 00 00 	lea    0xee62(%rip),%rcx        # 0x180014d60
   180005efe:	c7 04 01 00 00 00 00 	movl   $0x0,(%rcx,%rax,1)
   180005f05:	b8 04 00 00 00       	mov    $0x4,%eax
   180005f0a:	48 6b c0 11          	imul   $0x11,%rax,%rax
   180005f0e:	48 8d 0d 4b ee 00 00 	lea    0xee4b(%rip),%rcx        # 0x180014d60
   180005f15:	c7 04 01 00 00 00 00 	movl   $0x0,(%rcx,%rax,1)
   180005f1c:	b8 04 00 00 00       	mov    $0x4,%eax
   180005f21:	48 6b c0 4b          	imul   $0x4b,%rax,%rax
   180005f25:	48 8d 0d 34 ee 00 00 	lea    0xee34(%rip),%rcx        # 0x180014d60
   180005f2c:	c7 04 01 01 00 00 00 	movl   $0x1,(%rcx,%rax,1)
   180005f33:	b8 04 00 00 00       	mov    $0x4,%eax
   180005f38:	48 6b c0 13          	imul   $0x13,%rax,%rax
   180005f3c:	48 8d 0d 1d ee 00 00 	lea    0xee1d(%rip),%rcx        # 0x180014d60
   180005f43:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   180005f4a:	b8 04 00 00 00       	mov    $0x4,%eax
   180005f4f:	48 6b c0 15          	imul   $0x15,%rax,%rax
   180005f53:	48 8d 0d 06 ee 00 00 	lea    0xee06(%rip),%rcx        # 0x180014d60
   180005f5a:	c7 04 01 01 01 00 00 	movl   $0x101,(%rcx,%rax,1)
   180005f61:	b8 04 00 00 00       	mov    $0x4,%eax
   180005f66:	48 6b c0 16          	imul   $0x16,%rax,%rax
   180005f6a:	48 8d 0d ef ed 00 00 	lea    0xedef(%rip),%rcx        # 0x180014d60
   180005f71:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   180005f78:	b8 04 00 00 00       	mov    $0x4,%eax
   180005f7d:	48 6b c0 17          	imul   $0x17,%rax,%rax
   180005f81:	48 8d 0d d8 ed 00 00 	lea    0xedd8(%rip),%rcx        # 0x180014d60
   180005f88:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   180005f8f:	b8 04 00 00 00       	mov    $0x4,%eax
   180005f94:	48 6b c0 57          	imul   $0x57,%rax,%rax
   180005f98:	48 8d 0d c1 ed 00 00 	lea    0xedc1(%rip),%rcx        # 0x180014d60
   180005f9f:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   180005fa6:	b8 04 00 00 00       	mov    $0x4,%eax
   180005fab:	48 6b c0 58          	imul   $0x58,%rax,%rax
   180005faf:	48 8d 0d aa ed 00 00 	lea    0xedaa(%rip),%rcx        # 0x180014d60
   180005fb6:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   180005fbd:	b8 04 00 00 00       	mov    $0x4,%eax
   180005fc2:	48 6b c0 2f          	imul   $0x2f,%rax,%rax
   180005fc6:	48 8d 0d 93 ed 00 00 	lea    0xed93(%rip),%rcx        # 0x180014d60
   180005fcd:	c7 04 01 01 00 00 00 	movl   $0x1,(%rcx,%rax,1)
   180005fd4:	b8 04 00 00 00       	mov    $0x4,%eax
   180005fd9:	48 6b c0 49          	imul   $0x49,%rax,%rax
   180005fdd:	48 8d 0d 7c ed 00 00 	lea    0xed7c(%rip),%rcx        # 0x180014d60
   180005fe4:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   180005feb:	b8 04 00 00 00       	mov    $0x4,%eax
   180005ff0:	48 6b c0 4a          	imul   $0x4a,%rax,%rax
   180005ff4:	48 8d 0d 65 ed 00 00 	lea    0xed65(%rip),%rcx        # 0x180014d60
   180005ffb:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   180006002:	b8 04 00 00 00       	mov    $0x4,%eax
   180006007:	48 6b c0 63          	imul   $0x63,%rax,%rax
   18000600b:	48 8d 0d 4e ed 00 00 	lea    0xed4e(%rip),%rcx        # 0x180014d60
   180006012:	c7 04 01 21 01 00 00 	movl   $0x121,(%rcx,%rax,1)
   180006019:	b8 04 00 00 00       	mov    $0x4,%eax
   18000601e:	48 6b c0 24          	imul   $0x24,%rax,%rax
   180006022:	48 8d 0d 37 ed 00 00 	lea    0xed37(%rip),%rcx        # 0x180014d60
   180006029:	c7 04 01 21 01 00 00 	movl   $0x121,(%rcx,%rax,1)
   180006030:	b8 04 00 00 00       	mov    $0x4,%eax
   180006035:	48 6b c0 29          	imul   $0x29,%rax,%rax
   180006039:	48 8d 0d 20 ed 00 00 	lea    0xed20(%rip),%rcx        # 0x180014d60
   180006040:	c7 04 01 00 01 00 00 	movl   $0x100,(%rcx,%rax,1)
   180006047:	b8 04 00 00 00       	mov    $0x4,%eax
   18000604c:	48 6b c0 2a          	imul   $0x2a,%rax,%rax
   180006050:	48 8d 0d 09 ed 00 00 	lea    0xed09(%rip),%rcx        # 0x180014d60
   180006057:	c7 04 01 00 01 00 00 	movl   $0x100,(%rcx,%rax,1)
   18000605e:	b8 04 00 00 00       	mov    $0x4,%eax
   180006063:	48 6b c0 1f          	imul   $0x1f,%rax,%rax
   180006067:	48 8d 0d f2 ec 00 00 	lea    0xecf2(%rip),%rcx        # 0x180014d60
   18000606e:	c7 04 01 21 01 00 00 	movl   $0x121,(%rcx,%rax,1)
   180006075:	b8 04 00 00 00       	mov    $0x4,%eax
   18000607a:	48 6b c0 20          	imul   $0x20,%rax,%rax
   18000607e:	48 8d 0d db ec 00 00 	lea    0xecdb(%rip),%rcx        # 0x180014d60
   180006085:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   18000608c:	b8 04 00 00 00       	mov    $0x4,%eax
   180006091:	48 6b c0 21          	imul   $0x21,%rax,%rax
   180006095:	48 8d 0d c4 ec 00 00 	lea    0xecc4(%rip),%rcx        # 0x180014d60
   18000609c:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   1800060a3:	b8 04 00 00 00       	mov    $0x4,%eax
   1800060a8:	48 6b c0 18          	imul   $0x18,%rax,%rax
   1800060ac:	48 8d 0d ad ec 00 00 	lea    0xecad(%rip),%rcx        # 0x180014d60
   1800060b3:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   1800060ba:	b8 04 00 00 00       	mov    $0x4,%eax
   1800060bf:	48 6b c0 19          	imul   $0x19,%rax,%rax
   1800060c3:	48 8d 0d 96 ec 00 00 	lea    0xec96(%rip),%rcx        # 0x180014d60
   1800060ca:	c7 04 01 12 00 00 00 	movl   $0x12,(%rcx,%rax,1)
   1800060d1:	b8 04 00 00 00       	mov    $0x4,%eax
   1800060d6:	48 6b c0 1a          	imul   $0x1a,%rax,%rax
   1800060da:	48 8d 0d 7f ec 00 00 	lea    0xec7f(%rip),%rcx        # 0x180014d60
   1800060e1:	c7 04 01 12 00 00 00 	movl   $0x12,(%rcx,%rax,1)
   1800060e8:	b8 04 00 00 00       	mov    $0x4,%eax
   1800060ed:	48 6b c0 1b          	imul   $0x1b,%rax,%rax
   1800060f1:	48 8d 0d 68 ec 00 00 	lea    0xec68(%rip),%rcx        # 0x180014d60
   1800060f8:	c7 04 01 12 05 00 00 	movl   $0x512,(%rcx,%rax,1)
   1800060ff:	b8 04 00 00 00       	mov    $0x4,%eax
   180006104:	48 6b c0 1c          	imul   $0x1c,%rax,%rax
   180006108:	48 8d 0d 51 ec 00 00 	lea    0xec51(%rip),%rcx        # 0x180014d60
   18000610f:	c7 04 01 12 00 00 00 	movl   $0x12,(%rcx,%rax,1)
   180006116:	b8 04 00 00 00       	mov    $0x4,%eax
   18000611b:	48 6b c0 1d          	imul   $0x1d,%rax,%rax
   18000611f:	48 8d 0d 3a ec 00 00 	lea    0xec3a(%rip),%rcx        # 0x180014d60
   180006126:	c7 04 01 12 01 00 00 	movl   $0x112,(%rcx,%rax,1)
   18000612d:	b8 04 00 00 00       	mov    $0x4,%eax
   180006132:	48 6b c0 1e          	imul   $0x1e,%rax,%rax
   180006136:	48 8d 0d 23 ec 00 00 	lea    0xec23(%rip),%rcx        # 0x180014d60
   18000613d:	c7 04 01 12 00 00 00 	movl   $0x12,(%rcx,%rax,1)
   180006144:	b8 04 00 00 00       	mov    $0x4,%eax
   180006149:	48 6b c0 32          	imul   $0x32,%rax,%rax
   18000614d:	48 8d 0d 0c ec 00 00 	lea    0xec0c(%rip),%rcx        # 0x180014d60
   180006154:	c7 04 01 02 00 00 00 	movl   $0x2,(%rcx,%rax,1)
   18000615b:	b8 04 00 00 00       	mov    $0x4,%eax
   180006160:	48 6b c0 34          	imul   $0x34,%rax,%rax
   180006164:	48 8d 0d f5 eb 00 00 	lea    0xebf5(%rip),%rcx        # 0x180014d60
   18000616b:	c7 04 01 02 00 00 00 	movl   $0x2,(%rcx,%rax,1)
   180006172:	b8 04 00 00 00       	mov    $0x4,%eax
   180006177:	48 6b c0 33          	imul   $0x33,%rax,%rax
   18000617b:	48 8d 0d de eb 00 00 	lea    0xebde(%rip),%rcx        # 0x180014d60
   180006182:	c7 04 01 02 05 00 00 	movl   $0x502,(%rcx,%rax,1)
   180006189:	b8 04 00 00 00       	mov    $0x4,%eax
   18000618e:	48 6b c0 35          	imul   $0x35,%rax,%rax
   180006192:	48 8d 0d c7 eb 00 00 	lea    0xebc7(%rip),%rcx        # 0x180014d60
   180006199:	c7 04 01 02 00 00 00 	movl   $0x2,(%rcx,%rax,1)
   1800061a0:	b8 04 00 00 00       	mov    $0x4,%eax
   1800061a5:	48 6b c0 36          	imul   $0x36,%rax,%rax
   1800061a9:	48 8d 0d b0 eb 00 00 	lea    0xebb0(%rip),%rcx        # 0x180014d60
   1800061b0:	c7 04 01 02 00 00 00 	movl   $0x2,(%rcx,%rax,1)
   1800061b7:	b8 04 00 00 00       	mov    $0x4,%eax
   1800061bc:	48 6b c0 55          	imul   $0x55,%rax,%rax
   1800061c0:	48 8d 0d 99 eb 00 00 	lea    0xeb99(%rip),%rcx        # 0x180014d60
   1800061c7:	c7 04 01 21 00 00 00 	movl   $0x21,(%rcx,%rax,1)
   1800061ce:	b8 04 00 00 00       	mov    $0x4,%eax
   1800061d3:	48 6b c0 56          	imul   $0x56,%rax,%rax
   1800061d7:	48 8d 0d 82 eb 00 00 	lea    0xeb82(%rip),%rcx        # 0x180014d60
   1800061de:	c7 04 01 20 00 00 00 	movl   $0x20,(%rcx,%rax,1)
   1800061e5:	b8 04 00 00 00       	mov    $0x4,%eax
   1800061ea:	48 6b c0 2e          	imul   $0x2e,%rax,%rax
   1800061ee:	48 8d 0d 6b eb 00 00 	lea    0xeb6b(%rip),%rcx        # 0x180014d60
   1800061f5:	c7 04 01 01 00 00 00 	movl   $0x1,(%rcx,%rax,1)
   1800061fc:	b8 04 00 00 00       	mov    $0x4,%eax
   180006201:	48 6b c0 2c          	imul   $0x2c,%rax,%rax
   180006205:	48 8d 0d 54 eb 00 00 	lea    0xeb54(%rip),%rcx        # 0x180014d60
   18000620c:	c7 04 01 00 00 00 00 	movl   $0x0,(%rcx,%rax,1)
   180006213:	b8 04 00 00 00       	mov    $0x4,%eax
   180006218:	48 6b c0 3d          	imul   $0x3d,%rax,%rax
   18000621c:	48 8d 0d 3d eb 00 00 	lea    0xeb3d(%rip),%rcx        # 0x180014d60
   180006223:	c7 04 01 03 00 00 00 	movl   $0x3,(%rcx,%rax,1)
   18000622a:	b8 04 00 00 00       	mov    $0x4,%eax
   18000622f:	48 6b c0 41          	imul   $0x41,%rax,%rax
   180006233:	48 8d 0d 26 eb 00 00 	lea    0xeb26(%rip),%rcx        # 0x180014d60
   18000623a:	c7 04 01 10 00 00 00 	movl   $0x10,(%rcx,%rax,1)
   180006241:	b8 04 00 00 00       	mov    $0x4,%eax
   180006246:	48 6b c0 3e          	imul   $0x3e,%rax,%rax
   18000624a:	48 8d 0d 0f eb 00 00 	lea    0xeb0f(%rip),%rcx        # 0x180014d60
   180006251:	c7 04 01 03 01 00 00 	movl   $0x103,(%rcx,%rax,1)
   180006258:	b8 04 00 00 00       	mov    $0x4,%eax
   18000625d:	48 6b c0 40          	imul   $0x40,%rax,%rax
   180006261:	48 8d 0d f8 ea 00 00 	lea    0xeaf8(%rip),%rcx        # 0x180014d60
   180006268:	c7 04 01 03 01 00 00 	movl   $0x103,(%rcx,%rax,1)
   18000626f:	b8 04 00 00 00       	mov    $0x4,%eax
   180006274:	48 6b c0 42          	imul   $0x42,%rax,%rax
   180006278:	48 8d 0d e1 ea 00 00 	lea    0xeae1(%rip),%rcx        # 0x180014d60
   18000627f:	c7 04 01 43 01 00 00 	movl   $0x143,(%rcx,%rax,1)
   180006286:	b8 04 00 00 00       	mov    $0x4,%eax
   18000628b:	48 6b c0 62          	imul   $0x62,%rax,%rax
   18000628f:	48 8d 0d ca ea 00 00 	lea    0xeaca(%rip),%rcx        # 0x180014d60
   180006296:	c7 04 01 03 01 00 00 	movl   $0x103,(%rcx,%rax,1)
   18000629d:	b8 04 00 00 00       	mov    $0x4,%eax
   1800062a2:	48 6b c0 3c          	imul   $0x3c,%rax,%rax
   1800062a6:	48 8d 0d b3 ea 00 00 	lea    0xeab3(%rip),%rcx        # 0x180014d60
   1800062ad:	c7 04 01 03 00 00 00 	movl   $0x3,(%rcx,%rax,1)
   1800062b4:	b8 04 00 00 00       	mov    $0x4,%eax
   1800062b9:	48 6b c0 3f          	imul   $0x3f,%rax,%rax
   1800062bd:	48 8d 0d 9c ea 00 00 	lea    0xea9c(%rip),%rcx        # 0x180014d60
   1800062c4:	c7 04 01 03 00 00 00 	movl   $0x3,(%rcx,%rax,1)
   1800062cb:	b8 04 00 00 00       	mov    $0x4,%eax
   1800062d0:	48 6b c0 4d          	imul   $0x4d,%rax,%rax
   1800062d4:	48 8d 0d 85 ea 00 00 	lea    0xea85(%rip),%rcx        # 0x180014d60
   1800062db:	c7 04 01 20 01 00 00 	movl   $0x120,(%rcx,%rax,1)
   1800062e2:	b8 04 00 00 00       	mov    $0x4,%eax
   1800062e7:	48 6b c0 4e          	imul   $0x4e,%rax,%rax
   1800062eb:	48 8d 0d 6e ea 00 00 	lea    0xea6e(%rip),%rcx        # 0x180014d60
   1800062f2:	c7 04 01 21 01 00 00 	movl   $0x121,(%rcx,%rax,1)
   1800062f9:	b8 04 00 00 00       	mov    $0x4,%eax
   1800062fe:	48 6b c0 51          	imul   $0x51,%rax,%rax
   180006302:	48 8d 0d 57 ea 00 00 	lea    0xea57(%rip),%rcx        # 0x180014d60
   180006309:	c7 04 01 10 00 00 00 	movl   $0x10,(%rcx,%rax,1)
   180006310:	b8 04 00 00 00       	mov    $0x4,%eax
   180006315:	48 6b c0 4f          	imul   $0x4f,%rax,%rax
   180006319:	48 8d 0d 40 ea 00 00 	lea    0xea40(%rip),%rcx        # 0x180014d60
   180006320:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   180006327:	b8 04 00 00 00       	mov    $0x4,%eax
   18000632c:	48 6b c0 50          	imul   $0x50,%rax,%rax
   180006330:	48 8d 0d 29 ea 00 00 	lea    0xea29(%rip),%rcx        # 0x180014d60
   180006337:	c7 04 01 22 00 00 00 	movl   $0x22,(%rcx,%rax,1)
   18000633e:	b8 04 00 00 00       	mov    $0x4,%eax
   180006343:	48 6b c0 52          	imul   $0x52,%rax,%rax
   180006347:	48 8d 0d 12 ea 00 00 	lea    0xea12(%rip),%rcx        # 0x180014d60
   18000634e:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   180006355:	b8 04 00 00 00       	mov    $0x4,%eax
   18000635a:	48 6b c0 53          	imul   $0x53,%rax,%rax
   18000635e:	48 8d 0d fb e9 00 00 	lea    0xe9fb(%rip),%rcx        # 0x180014d60
   180006365:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   18000636c:	b8 04 00 00 00       	mov    $0x4,%eax
   180006371:	48 6b c0 54          	imul   $0x54,%rax,%rax
   180006375:	48 8d 0d e4 e9 00 00 	lea    0xe9e4(%rip),%rcx        # 0x180014d60
   18000637c:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   180006383:	b8 04 00 00 00       	mov    $0x4,%eax
   180006388:	48 6b c0 60          	imul   $0x60,%rax,%rax
   18000638c:	48 8d 0d cd e9 00 00 	lea    0xe9cd(%rip),%rcx        # 0x180014d60
   180006393:	c7 04 01 01 00 00 00 	movl   $0x1,(%rcx,%rax,1)
   18000639a:	b8 04 00 00 00       	mov    $0x4,%eax
   18000639f:	48 6b c0 14          	imul   $0x14,%rax,%rax
   1800063a3:	48 8d 0d b6 e9 00 00 	lea    0xe9b6(%rip),%rcx        # 0x180014d60
   1800063aa:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   1800063b1:	b8 04 00 00 00       	mov    $0x4,%eax
   1800063b6:	48 6b c0 69          	imul   $0x69,%rax,%rax
   1800063ba:	48 8d 0d 9f e9 00 00 	lea    0xe99f(%rip),%rcx        # 0x180014d60
   1800063c1:	c7 04 01 00 00 00 00 	movl   $0x0,(%rcx,%rax,1)
   1800063c8:	b8 04 00 00 00       	mov    $0x4,%eax
   1800063cd:	48 6b c0 67          	imul   $0x67,%rax,%rax
   1800063d1:	48 8d 0d 88 e9 00 00 	lea    0xe988(%rip),%rcx        # 0x180014d60
   1800063d8:	c7 04 01 00 00 00 00 	movl   $0x0,(%rcx,%rax,1)
   1800063df:	b8 04 00 00 00       	mov    $0x4,%eax
   1800063e4:	48 6b c0 68          	imul   $0x68,%rax,%rax
   1800063e8:	48 8d 0d 71 e9 00 00 	lea    0xe971(%rip),%rcx        # 0x180014d60
   1800063ef:	c7 04 01 00 00 00 00 	movl   $0x0,(%rcx,%rax,1)
   1800063f6:	b8 04 00 00 00       	mov    $0x4,%eax
   1800063fb:	48 6b c0 06          	imul   $0x6,%rax,%rax
   1800063ff:	48 8d 0d 5a e9 00 00 	lea    0xe95a(%rip),%rcx        # 0x180014d60
   180006406:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   18000640d:	b8 04 00 00 00       	mov    $0x4,%eax
   180006412:	48 6b c0 08          	imul   $0x8,%rax,%rax
   180006416:	48 8d 0d 43 e9 00 00 	lea    0xe943(%rip),%rcx        # 0x180014d60
   18000641d:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   180006424:	b8 04 00 00 00       	mov    $0x4,%eax
   180006429:	48 6b c0 65          	imul   $0x65,%rax,%rax
   18000642d:	48 8d 0d 2c e9 00 00 	lea    0xe92c(%rip),%rcx        # 0x180014d60
   180006434:	c7 04 01 00 00 00 00 	movl   $0x0,(%rcx,%rax,1)
   18000643b:	b8 04 00 00 00       	mov    $0x4,%eax
   180006440:	48 6b c0 66          	imul   $0x66,%rax,%rax
   180006444:	48 8d 0d 15 e9 00 00 	lea    0xe915(%rip),%rcx        # 0x180014d60
   18000644b:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   180006452:	b8 04 00 00 00       	mov    $0x4,%eax
   180006457:	48 6b c0 5b          	imul   $0x5b,%rax,%rax
   18000645b:	48 8d 0d fe e8 00 00 	lea    0xe8fe(%rip),%rcx        # 0x180014d60
   180006462:	c7 04 01 00 04 00 00 	movl   $0x400,(%rcx,%rax,1)
   180006469:	b8 04 00 00 00       	mov    $0x4,%eax
   18000646e:	48 6b c0 0d          	imul   $0xd,%rax,%rax
   180006472:	48 8d 0d e7 e8 00 00 	lea    0xe8e7(%rip),%rcx        # 0x180014d60
   180006479:	c7 04 01 01 00 00 00 	movl   $0x1,(%rcx,%rax,1)
   180006480:	b8 04 00 00 00       	mov    $0x4,%eax
   180006485:	48 6b c0 43          	imul   $0x43,%rax,%rax
   180006489:	48 8d 0d d0 e8 00 00 	lea    0xe8d0(%rip),%rcx        # 0x180014d60
   180006490:	c7 04 01 10 00 00 00 	movl   $0x10,(%rcx,%rax,1)
   180006497:	b8 04 00 00 00       	mov    $0x4,%eax
   18000649c:	48 6b c0 03          	imul   $0x3,%rax,%rax
   1800064a0:	48 8d 0d b9 e8 00 00 	lea    0xe8b9(%rip),%rcx        # 0x180014d60
   1800064a7:	c7 04 01 11 01 00 00 	movl   $0x111,(%rcx,%rax,1)
   1800064ae:	b8 04 00 00 00       	mov    $0x4,%eax
   1800064b3:	48 6b c0 05          	imul   $0x5,%rax,%rax
   1800064b7:	48 8d 0d a2 e8 00 00 	lea    0xe8a2(%rip),%rcx        # 0x180014d60
   1800064be:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   1800064c5:	b8 04 00 00 00       	mov    $0x4,%eax
   1800064ca:	48 6b c0 23          	imul   $0x23,%rax,%rax
   1800064ce:	48 8d 0d 8b e8 00 00 	lea    0xe88b(%rip),%rcx        # 0x180014d60
   1800064d5:	c7 04 01 11 02 00 00 	movl   $0x211,(%rcx,%rax,1)
   1800064dc:	b8 04 00 00 00       	mov    $0x4,%eax
   1800064e1:	48 6b c0 25          	imul   $0x25,%rax,%rax
   1800064e5:	48 8d 0d 74 e8 00 00 	lea    0xe874(%rip),%rcx        # 0x180014d60
   1800064ec:	c7 04 01 21 01 00 00 	movl   $0x121,(%rcx,%rax,1)
   1800064f3:	b8 04 00 00 00       	mov    $0x4,%eax
   1800064f8:	48 6b c0 2e          	imul   $0x2e,%rax,%rax
   1800064fc:	48 8d 0d 5d e8 00 00 	lea    0xe85d(%rip),%rcx        # 0x180014d60
   180006503:	c7 04 01 41 00 00 00 	movl   $0x41,(%rcx,%rax,1)
   18000650a:	b8 04 00 00 00       	mov    $0x4,%eax
   18000650f:	48 6b c0 61          	imul   $0x61,%rax,%rax
   180006513:	48 8d 0d 46 e8 00 00 	lea    0xe846(%rip),%rcx        # 0x180014d60
   18000651a:	c7 04 01 10 00 00 00 	movl   $0x10,(%rcx,%rax,1)
   180006521:	b8 04 00 00 00       	mov    $0x4,%eax
   180006526:	48 6b c0 4c          	imul   $0x4c,%rax,%rax
   18000652a:	48 8d 0d 2f e8 00 00 	lea    0xe82f(%rip),%rcx        # 0x180014d60
   180006531:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   180006538:	b8 04 00 00 00       	mov    $0x4,%eax
   18000653d:	48 6b c0 30          	imul   $0x30,%rax,%rax
   180006541:	48 8d 0d 18 e8 00 00 	lea    0xe818(%rip),%rcx        # 0x180014d60
   180006548:	c7 04 01 01 00 00 00 	movl   $0x1,(%rcx,%rax,1)
   18000654f:	b8 04 00 00 00       	mov    $0x4,%eax
   180006554:	48 6b c0 59          	imul   $0x59,%rax,%rax
   180006558:	48 8d 0d 01 e8 00 00 	lea    0xe801(%rip),%rcx        # 0x180014d60
   18000655f:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   180006566:	b8 04 00 00 00       	mov    $0x4,%eax
   18000656b:	48 6b c0 5a          	imul   $0x5a,%rax,%rax
   18000656f:	48 8d 0d ea e7 00 00 	lea    0xe7ea(%rip),%rcx        # 0x180014d60
   180006576:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   18000657d:	b8 04 00 00 00       	mov    $0x4,%eax
   180006582:	48 6b c0 26          	imul   $0x26,%rax,%rax
   180006586:	48 8d 0d d3 e7 00 00 	lea    0xe7d3(%rip),%rcx        # 0x180014d60
   18000658d:	c7 04 01 20 01 00 00 	movl   $0x120,(%rcx,%rax,1)
   180006594:	b8 04 00 00 00       	mov    $0x4,%eax
   180006599:	48 6b c0 27          	imul   $0x27,%rax,%rax
   18000659d:	48 8d 0d bc e7 00 00 	lea    0xe7bc(%rip),%rcx        # 0x180014d60
   1800065a4:	c7 04 01 20 00 00 00 	movl   $0x20,(%rcx,%rax,1)
   1800065ab:	b8 04 00 00 00       	mov    $0x4,%eax
   1800065b0:	48 6b c0 28          	imul   $0x28,%rax,%rax
   1800065b4:	48 8d 0d a5 e7 00 00 	lea    0xe7a5(%rip),%rcx        # 0x180014d60
   1800065bb:	c7 04 01 21 01 00 00 	movl   $0x121,(%rcx,%rax,1)
   1800065c2:	b8 04 00 00 00       	mov    $0x4,%eax
   1800065c7:	48 6b c0 00          	imul   $0x0,%rax,%rax
   1800065cb:	48 8d 0d 8e e7 00 00 	lea    0xe78e(%rip),%rcx        # 0x180014d60
   1800065d2:	c7 04 01 15 01 00 00 	movl   $0x115,(%rcx,%rax,1)
   1800065d9:	b8 04 00 00 00       	mov    $0x4,%eax
   1800065de:	48 6b c0 22          	imul   $0x22,%rax,%rax
   1800065e2:	48 8d 0d 77 e7 00 00 	lea    0xe777(%rip),%rcx        # 0x180014d60
   1800065e9:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   1800065f0:	b8 04 00 00 00       	mov    $0x4,%eax
   1800065f5:	48 6b c0 31          	imul   $0x31,%rax,%rax
   1800065f9:	48 8d 0d 60 e7 00 00 	lea    0xe760(%rip),%rcx        # 0x180014d60
   180006600:	c7 04 01 02 00 00 00 	movl   $0x2,(%rcx,%rax,1)
   180006607:	b8 04 00 00 00       	mov    $0x4,%eax
   18000660c:	48 6b c0 37          	imul   $0x37,%rax,%rax
   180006610:	48 8d 0d 49 e7 00 00 	lea    0xe749(%rip),%rcx        # 0x180014d60
   180006617:	c7 04 01 40 00 00 00 	movl   $0x40,(%rcx,%rax,1)
   18000661e:	b8 04 00 00 00       	mov    $0x4,%eax
   180006623:	48 6b c0 38          	imul   $0x38,%rax,%rax
   180006627:	48 8d 0d 32 e7 00 00 	lea    0xe732(%rip),%rcx        # 0x180014d60
   18000662e:	c7 04 01 40 00 00 00 	movl   $0x40,(%rcx,%rax,1)
   180006635:	b8 04 00 00 00       	mov    $0x4,%eax
   18000663a:	48 6b c0 2b          	imul   $0x2b,%rax,%rax
   18000663e:	48 8d 0d 1b e7 00 00 	lea    0xe71b(%rip),%rcx        # 0x180014d60
   180006645:	c7 04 01 41 01 00 00 	movl   $0x141,(%rcx,%rax,1)
   18000664c:	b8 04 00 00 00       	mov    $0x4,%eax
   180006651:	48 6b c0 2d          	imul   $0x2d,%rax,%rax
   180006655:	48 8d 0d 04 e7 00 00 	lea    0xe704(%rip),%rcx        # 0x180014d60
   18000665c:	c7 04 01 41 01 00 00 	movl   $0x141,(%rcx,%rax,1)
   180006663:	b8 04 00 00 00       	mov    $0x4,%eax
   180006668:	48 6b c0 44          	imul   $0x44,%rax,%rax
   18000666c:	48 8d 0d ed e6 00 00 	lea    0xe6ed(%rip),%rcx        # 0x180014d60
   180006673:	c7 04 01 41 01 00 00 	movl   $0x141,(%rcx,%rax,1)
   18000667a:	b8 04 00 00 00       	mov    $0x4,%eax
   18000667f:	48 6b c0 5f          	imul   $0x5f,%rax,%rax
   180006683:	48 8d 0d d6 e6 00 00 	lea    0xe6d6(%rip),%rcx        # 0x180014d60
   18000668a:	c7 04 01 00 00 00 00 	movl   $0x0,(%rcx,%rax,1)
   180006691:	b8 04 00 00 00       	mov    $0x4,%eax
   180006696:	48 6b c0 45          	imul   $0x45,%rax,%rax
   18000669a:	48 8d 0d bf e6 00 00 	lea    0xe6bf(%rip),%rcx        # 0x180014d60
   1800066a1:	c7 04 01 42 01 00 00 	movl   $0x142,(%rcx,%rax,1)
   1800066a8:	b8 04 00 00 00       	mov    $0x4,%eax
   1800066ad:	48 6b c0 46          	imul   $0x46,%rax,%rax
   1800066b1:	48 8d 0d a8 e6 00 00 	lea    0xe6a8(%rip),%rcx        # 0x180014d60
   1800066b8:	c7 04 01 10 01 00 00 	movl   $0x110,(%rcx,%rax,1)
   1800066bf:	b8 04 00 00 00       	mov    $0x4,%eax
   1800066c4:	48 6b c0 48          	imul   $0x48,%rax,%rax
   1800066c8:	48 8d 0d 91 e6 00 00 	lea    0xe691(%rip),%rcx        # 0x180014d60
   1800066cf:	c7 04 01 11 00 00 00 	movl   $0x11,(%rcx,%rax,1)
   1800066d6:	b8 04 00 00 00       	mov    $0x4,%eax
   1800066db:	48 6b c0 64          	imul   $0x64,%rax,%rax
   1800066df:	48 8d 0d 7a e6 00 00 	lea    0xe67a(%rip),%rcx        # 0x180014d60
   1800066e6:	c7 04 01 10 00 00 00 	movl   $0x10,(%rcx,%rax,1)
   1800066ed:	b8 04 00 00 00       	mov    $0x4,%eax
   1800066f2:	48 6b c0 23          	imul   $0x23,%rax,%rax
   1800066f6:	48 8d 0d 63 e6 00 00 	lea    0xe663(%rip),%rcx        # 0x180014d60
   1800066fd:	c7 04 01 11 02 00 00 	movl   $0x211,(%rcx,%rax,1)
   180006704:	b8 04 00 00 00       	mov    $0x4,%eax
   180006709:	48 6b c0 47          	imul   $0x47,%rax,%rax
   18000670d:	48 8d 0d 4c e6 00 00 	lea    0xe64c(%rip),%rcx        # 0x180014d60
   180006714:	c7 04 01 10 01 00 00 	movl   $0x110,(%rcx,%rax,1)
   18000671b:	c3                   	ret
   18000671c:	cc                   	int3
   18000671d:	cc                   	int3
   18000671e:	cc                   	int3
   18000671f:	cc                   	int3
   180006720:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006725:	48 83 ec 18          	sub    $0x18,%rsp
   180006729:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000672e:	48 83 e0 01          	and    $0x1,%rax
   180006732:	48 85 c0             	test   %rax,%rax
   180006735:	75 09                	jne    0x180006740
   180006737:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   18000673e:	eb 07                	jmp    0x180006747
   180006740:	c7 04 24 01 00 00 00 	movl   $0x1,(%rsp)
   180006747:	0f b6 04 24          	movzbl (%rsp),%eax
   18000674b:	48 83 c4 18          	add    $0x18,%rsp
   18000674f:	c3                   	ret
   180006750:	cc                   	int3
   180006751:	cc                   	int3
   180006752:	cc                   	int3
   180006753:	cc                   	int3
   180006754:	cc                   	int3
   180006755:	cc                   	int3
   180006756:	cc                   	int3
   180006757:	cc                   	int3
   180006758:	cc                   	int3
   180006759:	cc                   	int3
   18000675a:	cc                   	int3
   18000675b:	cc                   	int3
   18000675c:	cc                   	int3
   18000675d:	cc                   	int3
   18000675e:	cc                   	int3
   18000675f:	cc                   	int3
   180006760:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006765:	48 83 ec 18          	sub    $0x18,%rsp
   180006769:	48 c7 44 24 08 ff 00 	movq   $0xff,0x8(%rsp)
   180006770:	00 00 
   180006772:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
   180006777:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000677c:	48 23 c8             	and    %rax,%rcx
   18000677f:	48 8b c1             	mov    %rcx,%rax
   180006782:	48 83 f8 0c          	cmp    $0xc,%rax
   180006786:	75 09                	jne    0x180006791
   180006788:	c7 04 24 01 00 00 00 	movl   $0x1,(%rsp)
   18000678f:	eb 07                	jmp    0x180006798
   180006791:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   180006798:	83 3c 24 00          	cmpl   $0x0,(%rsp)
   18000679c:	75 0a                	jne    0x1800067a8
   18000679e:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   1800067a5:	00 
   1800067a6:	eb 08                	jmp    0x1800067b0
   1800067a8:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%rsp)
   1800067af:	00 
   1800067b0:	0f b6 44 24 04       	movzbl 0x4(%rsp),%eax
   1800067b5:	48 83 c4 18          	add    $0x18,%rsp
   1800067b9:	c3                   	ret
   1800067ba:	cc                   	int3
   1800067bb:	cc                   	int3
   1800067bc:	cc                   	int3
   1800067bd:	cc                   	int3
   1800067be:	cc                   	int3
   1800067bf:	cc                   	int3
   1800067c0:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800067c5:	48 83 ec 18          	sub    $0x18,%rsp
   1800067c9:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800067ce:	48 83 e0 07          	and    $0x7,%rax
   1800067d2:	48 85 c0             	test   %rax,%rax
   1800067d5:	75 09                	jne    0x1800067e0
   1800067d7:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   1800067de:	eb 07                	jmp    0x1800067e7
   1800067e0:	c7 04 24 01 00 00 00 	movl   $0x1,(%rsp)
   1800067e7:	0f b6 04 24          	movzbl (%rsp),%eax
   1800067eb:	48 83 c4 18          	add    $0x18,%rsp
   1800067ef:	c3                   	ret
   1800067f0:	cc                   	int3
   1800067f1:	cc                   	int3
   1800067f2:	cc                   	int3
   1800067f3:	cc                   	int3
   1800067f4:	cc                   	int3
   1800067f5:	cc                   	int3
   1800067f6:	cc                   	int3
   1800067f7:	cc                   	int3
   1800067f8:	cc                   	int3
   1800067f9:	cc                   	int3
   1800067fa:	cc                   	int3
   1800067fb:	cc                   	int3
   1800067fc:	cc                   	int3
   1800067fd:	cc                   	int3
   1800067fe:	cc                   	int3
   1800067ff:	cc                   	int3
   180006800:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006805:	48 83 ec 38          	sub    $0x38,%rsp
   180006809:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000680e:	e8 ad ff ff ff       	call   0x1800067c0
   180006813:	0f b6 c0             	movzbl %al,%eax
   180006816:	85 c0                	test   %eax,%eax
   180006818:	75 12                	jne    0x18000682c
   18000681a:	48 83 7c 24 40 00    	cmpq   $0x0,0x40(%rsp)
   180006820:	74 0a                	je     0x18000682c
   180006822:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   180006829:	00 
   18000682a:	eb 08                	jmp    0x180006834
   18000682c:	c7 44 24 20 01 00 00 	movl   $0x1,0x20(%rsp)
   180006833:	00 
   180006834:	83 7c 24 20 00       	cmpl   $0x0,0x20(%rsp)
   180006839:	75 0a                	jne    0x180006845
   18000683b:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%rsp)
   180006842:	00 
   180006843:	eb 08                	jmp    0x18000684d
   180006845:	c7 44 24 24 01 00 00 	movl   $0x1,0x24(%rsp)
   18000684c:	00 
   18000684d:	0f b6 44 24 24       	movzbl 0x24(%rsp),%eax
   180006852:	48 83 c4 38          	add    $0x38,%rsp
   180006856:	c3                   	ret
   180006857:	cc                   	int3
   180006858:	cc                   	int3
   180006859:	cc                   	int3
   18000685a:	cc                   	int3
   18000685b:	cc                   	int3
   18000685c:	cc                   	int3
   18000685d:	cc                   	int3
   18000685e:	cc                   	int3
   18000685f:	cc                   	int3
   180006860:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006865:	48 83 ec 18          	sub    $0x18,%rsp
   180006869:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000686e:	48 8b 00             	mov    (%rax),%rax
   180006871:	48 83 e0 1f          	and    $0x1f,%rax
   180006875:	48 89 04 24          	mov    %rax,(%rsp)
   180006879:	8b 04 24             	mov    (%rsp),%eax
   18000687c:	48 83 c4 18          	add    $0x18,%rsp
   180006880:	c3                   	ret
   180006881:	cc                   	int3
   180006882:	cc                   	int3
   180006883:	cc                   	int3
   180006884:	cc                   	int3
   180006885:	cc                   	int3
   180006886:	cc                   	int3
   180006887:	cc                   	int3
   180006888:	cc                   	int3
   180006889:	cc                   	int3
   18000688a:	cc                   	int3
   18000688b:	cc                   	int3
   18000688c:	cc                   	int3
   18000688d:	cc                   	int3
   18000688e:	cc                   	int3
   18000688f:	cc                   	int3
   180006890:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006895:	48 83 ec 28          	sub    $0x28,%rsp
   180006899:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000689e:	e8 5d ff ff ff       	call   0x180006800
   1800068a3:	0f b6 c0             	movzbl %al,%eax
   1800068a6:	85 c0                	test   %eax,%eax
   1800068a8:	75 0e                	jne    0x1800068b8
   1800068aa:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800068af:	e8 ac ff ff ff       	call   0x180006860
   1800068b4:	eb 7f                	jmp    0x180006935
   1800068b6:	eb 7d                	jmp    0x180006935
   1800068b8:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   1800068be:	75 09                	jne    0x1800068c9
   1800068c0:	b8 13 00 00 00       	mov    $0x13,%eax
   1800068c5:	eb 6e                	jmp    0x180006935
   1800068c7:	eb 6c                	jmp    0x180006935
   1800068c9:	48 83 7c 24 30 04    	cmpq   $0x4,0x30(%rsp)
   1800068cf:	75 09                	jne    0x1800068da
   1800068d1:	b8 11 00 00 00       	mov    $0x11,%eax
   1800068d6:	eb 5d                	jmp    0x180006935
   1800068d8:	eb 5b                	jmp    0x180006935
   1800068da:	48 83 7c 24 30 14    	cmpq   $0x14,0x30(%rsp)
   1800068e0:	75 09                	jne    0x1800068eb
   1800068e2:	b8 12 00 00 00       	mov    $0x12,%eax
   1800068e7:	eb 4c                	jmp    0x180006935
   1800068e9:	eb 4a                	jmp    0x180006935
   1800068eb:	48 83 7c 24 30 24    	cmpq   $0x24,0x30(%rsp)
   1800068f1:	75 09                	jne    0x1800068fc
   1800068f3:	b8 16 00 00 00       	mov    $0x16,%eax
   1800068f8:	eb 3b                	jmp    0x180006935
   1800068fa:	eb 39                	jmp    0x180006935
   1800068fc:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180006901:	e8 1a fe ff ff       	call   0x180006720
   180006906:	0f b6 c0             	movzbl %al,%eax
   180006909:	85 c0                	test   %eax,%eax
   18000690b:	74 09                	je     0x180006916
   18000690d:	b8 15 00 00 00       	mov    $0x15,%eax
   180006912:	eb 21                	jmp    0x180006935
   180006914:	eb 1f                	jmp    0x180006935
   180006916:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000691b:	e8 40 fe ff ff       	call   0x180006760
   180006920:	0f b6 c0             	movzbl %al,%eax
   180006923:	85 c0                	test   %eax,%eax
   180006925:	74 09                	je     0x180006930
   180006927:	b8 14 00 00 00       	mov    $0x14,%eax
   18000692c:	eb 07                	jmp    0x180006935
   18000692e:	eb 05                	jmp    0x180006935
   180006930:	b8 04 00 00 00       	mov    $0x4,%eax
   180006935:	48 83 c4 28          	add    $0x28,%rsp
   180006939:	c3                   	ret
   18000693a:	cc                   	int3
   18000693b:	cc                   	int3
   18000693c:	cc                   	int3
   18000693d:	cc                   	int3
   18000693e:	cc                   	int3
   18000693f:	cc                   	int3
   180006940:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180006945:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000694a:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
   18000694f:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180006954:	48 8b 00             	mov    (%rax),%rax
   180006957:	48 23 c1             	and    %rcx,%rax
   18000695a:	c3                   	ret
   18000695b:	cc                   	int3
   18000695c:	cc                   	int3
   18000695d:	cc                   	int3
   18000695e:	cc                   	int3
   18000695f:	cc                   	int3
   180006960:	cc                   	int3
   180006961:	cc                   	int3
   180006962:	cc                   	int3
   180006963:	cc                   	int3
   180006964:	cc                   	int3
   180006965:	cc                   	int3
   180006966:	cc                   	int3
   180006967:	cc                   	int3
   180006968:	cc                   	int3
   180006969:	cc                   	int3
   18000696a:	cc                   	int3
   18000696b:	cc                   	int3
   18000696c:	cc                   	int3
   18000696d:	cc                   	int3
   18000696e:	cc                   	int3
   18000696f:	cc                   	int3
   180006970:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180006975:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000697a:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
   18000697f:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180006984:	48 8b 00             	mov    (%rax),%rax
   180006987:	48 0b c1             	or     %rcx,%rax
   18000698a:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
   18000698f:	48 89 01             	mov    %rax,(%rcx)
   180006992:	c3                   	ret
   180006993:	cc                   	int3
   180006994:	cc                   	int3
   180006995:	cc                   	int3
   180006996:	cc                   	int3
   180006997:	cc                   	int3
   180006998:	cc                   	int3
   180006999:	cc                   	int3
   18000699a:	cc                   	int3
   18000699b:	cc                   	int3
   18000699c:	cc                   	int3
   18000699d:	cc                   	int3
   18000699e:	cc                   	int3
   18000699f:	cc                   	int3
   1800069a0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   1800069a5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800069aa:	48 83 ec 28          	sub    $0x28,%rsp
   1800069ae:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   1800069b3:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800069b8:	e8 b3 ff ff ff       	call   0x180006970
   1800069bd:	48 83 c4 28          	add    $0x28,%rsp
   1800069c1:	c3                   	ret
   1800069c2:	cc                   	int3
   1800069c3:	cc                   	int3
   1800069c4:	cc                   	int3
   1800069c5:	cc                   	int3
   1800069c6:	cc                   	int3
   1800069c7:	cc                   	int3
   1800069c8:	cc                   	int3
   1800069c9:	cc                   	int3
   1800069ca:	cc                   	int3
   1800069cb:	cc                   	int3
   1800069cc:	cc                   	int3
   1800069cd:	cc                   	int3
   1800069ce:	cc                   	int3
   1800069cf:	cc                   	int3
   1800069d0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   1800069d5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800069da:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   1800069df:	48 f7 d0             	not    %rax
   1800069e2:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
   1800069e7:	48 8b 09             	mov    (%rcx),%rcx
   1800069ea:	48 23 c8             	and    %rax,%rcx
   1800069ed:	48 8b c1             	mov    %rcx,%rax
   1800069f0:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
   1800069f5:	48 89 01             	mov    %rax,(%rcx)
   1800069f8:	c3                   	ret
   1800069f9:	cc                   	int3
   1800069fa:	cc                   	int3
   1800069fb:	cc                   	int3
   1800069fc:	cc                   	int3
   1800069fd:	cc                   	int3
   1800069fe:	cc                   	int3
   1800069ff:	cc                   	int3
   180006a00:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180006a05:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006a0a:	48 83 ec 28          	sub    $0x28,%rsp
   180006a0e:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   180006a13:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180006a18:	e8 b3 ff ff ff       	call   0x1800069d0
   180006a1d:	48 83 c4 28          	add    $0x28,%rsp
   180006a21:	c3                   	ret
   180006a22:	cc                   	int3
   180006a23:	cc                   	int3
   180006a24:	cc                   	int3
   180006a25:	cc                   	int3
   180006a26:	cc                   	int3
   180006a27:	cc                   	int3
   180006a28:	cc                   	int3
   180006a29:	cc                   	int3
   180006a2a:	cc                   	int3
   180006a2b:	cc                   	int3
   180006a2c:	cc                   	int3
   180006a2d:	cc                   	int3
   180006a2e:	cc                   	int3
   180006a2f:	cc                   	int3
   180006a30:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   180006a35:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   180006a3a:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180006a3f:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006a44:	48 83 ec 28          	sub    $0x28,%rsp
   180006a48:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180006a4d:	e8 ae fd ff ff       	call   0x180006800
   180006a52:	0f b6 c0             	movzbl %al,%eax
   180006a55:	85 c0                	test   %eax,%eax
   180006a57:	75 0f                	jne    0x180006a68
   180006a59:	48 8b 54 24 40       	mov    0x40(%rsp),%rdx
   180006a5e:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180006a63:	e8 80 6b 00 00       	call   0x18000d5e8
   180006a68:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180006a6d:	48 83 c4 28          	add    $0x28,%rsp
   180006a71:	c3                   	ret
   180006a72:	cc                   	int3
   180006a73:	cc                   	int3
   180006a74:	cc                   	int3
   180006a75:	cc                   	int3
   180006a76:	cc                   	int3
   180006a77:	cc                   	int3
   180006a78:	cc                   	int3
   180006a79:	cc                   	int3
   180006a7a:	cc                   	int3
   180006a7b:	cc                   	int3
   180006a7c:	cc                   	int3
   180006a7d:	cc                   	int3
   180006a7e:	cc                   	int3
   180006a7f:	cc                   	int3
   180006a80:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   180006a85:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   180006a8a:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180006a8f:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006a94:	48 83 ec 38          	sub    $0x38,%rsp
   180006a98:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   180006a9d:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180006aa2:	48 89 08             	mov    %rcx,(%rax)
   180006aa5:	8b 44 24 60          	mov    0x60(%rsp),%eax
   180006aa9:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180006aad:	4c 8b 4c 24 58       	mov    0x58(%rsp),%r9
   180006ab2:	4c 8b 44 24 50       	mov    0x50(%rsp),%r8
   180006ab7:	ba 24 00 00 00       	mov    $0x24,%edx
   180006abc:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180006ac1:	e8 6a ff ff ff       	call   0x180006a30
   180006ac6:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180006acb:	48 83 c4 38          	add    $0x38,%rsp
   180006acf:	c3                   	ret
   180006ad0:	cc                   	int3
   180006ad1:	cc                   	int3
   180006ad2:	cc                   	int3
   180006ad3:	cc                   	int3
   180006ad4:	cc                   	int3
   180006ad5:	cc                   	int3
   180006ad6:	cc                   	int3
   180006ad7:	cc                   	int3
   180006ad8:	cc                   	int3
   180006ad9:	cc                   	int3
   180006ada:	cc                   	int3
   180006adb:	cc                   	int3
   180006adc:	cc                   	int3
   180006add:	cc                   	int3
   180006ade:	cc                   	int3
   180006adf:	cc                   	int3
   180006ae0:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   180006ae5:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180006aea:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006aef:	56                   	push   %rsi
   180006af0:	57                   	push   %rdi
   180006af1:	48 83 ec 48          	sub    $0x48,%rsp
   180006af5:	48 8b 05 fc da 00 00 	mov    0xdafc(%rip),%rax        # 0x1800145f8
   180006afc:	48 33 c4             	xor    %rsp,%rax
   180006aff:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180006b04:	c6 44 24 20 00       	movb   $0x0,0x20(%rsp)
   180006b09:	48 c7 44 24 28 00 00 	movq   $0x0,0x28(%rsp)
   180006b10:	00 00 
   180006b12:	48 c7 44 24 08 00 00 	movq   $0x0,0x8(%rsp)
   180006b19:	00 00 
   180006b1b:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   180006b20:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180006b25:	48 8b 4c 24 70       	mov    0x70(%rsp),%rcx
   180006b2a:	48 8b c1             	mov    %rcx,%rax
   180006b2d:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180006b32:	48 f7 e1             	mul    %rcx
   180006b35:	48 89 54 24 08       	mov    %rdx,0x8(%rsp)
   180006b3a:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   180006b3f:	48 83 7c 24 08 00    	cmpq   $0x0,0x8(%rsp)
   180006b45:	75 09                	jne    0x180006b50
   180006b47:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   180006b4e:	eb 07                	jmp    0x180006b57
   180006b50:	c7 04 24 01 00 00 00 	movl   $0x1,(%rsp)
   180006b57:	0f b6 04 24          	movzbl (%rsp),%eax
   180006b5b:	88 44 24 20          	mov    %al,0x20(%rsp)
   180006b5f:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180006b64:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180006b69:	48 8d 44 24 20       	lea    0x20(%rsp),%rax
   180006b6e:	48 8b 7c 24 60       	mov    0x60(%rsp),%rdi
   180006b73:	48 8b f0             	mov    %rax,%rsi
   180006b76:	b9 10 00 00 00       	mov    $0x10,%ecx
   180006b7b:	f3 a4                	rep movsb %ds:(%rsi),%es:(%rdi)
   180006b7d:	48 8b 44 24 60       	mov    0x60(%rsp),%rax
   180006b82:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180006b87:	48 33 cc             	xor    %rsp,%rcx
   180006b8a:	e8 61 6e 00 00       	call   0x18000d9f0
   180006b8f:	48 83 c4 48          	add    $0x48,%rsp
   180006b93:	5f                   	pop    %rdi
   180006b94:	5e                   	pop    %rsi
   180006b95:	c3                   	ret
   180006b96:	cc                   	int3
   180006b97:	cc                   	int3
   180006b98:	cc                   	int3
   180006b99:	cc                   	int3
   180006b9a:	cc                   	int3
   180006b9b:	cc                   	int3
   180006b9c:	cc                   	int3
   180006b9d:	cc                   	int3
   180006b9e:	cc                   	int3
   180006b9f:	cc                   	int3
   180006ba0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180006ba5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006baa:	56                   	push   %rsi
   180006bab:	57                   	push   %rdi
   180006bac:	48 83 ec 58          	sub    $0x58,%rsp
   180006bb0:	48 8b 05 41 da 00 00 	mov    0xda41(%rip),%rax        # 0x1800145f8
   180006bb7:	48 33 c4             	xor    %rsp,%rax
   180006bba:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   180006bbf:	4c 8b 44 24 78       	mov    0x78(%rsp),%r8
   180006bc4:	48 8b 54 24 70       	mov    0x70(%rsp),%rdx
   180006bc9:	48 8d 4c 24 20       	lea    0x20(%rsp),%rcx
   180006bce:	e8 0d ff ff ff       	call   0x180006ae0
   180006bd3:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   180006bd8:	48 8b f9             	mov    %rcx,%rdi
   180006bdb:	48 8b f0             	mov    %rax,%rsi
   180006bde:	b9 10 00 00 00       	mov    $0x10,%ecx
   180006be3:	f3 a4                	rep movsb %ds:(%rsi),%es:(%rdi)
   180006be5:	0f b6 44 24 30       	movzbl 0x30(%rsp),%eax
   180006bea:	85 c0                	test   %eax,%eax
   180006bec:	75 09                	jne    0x180006bf7
   180006bee:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180006bf3:	eb 13                	jmp    0x180006c08
   180006bf5:	eb 11                	jmp    0x180006c08
   180006bf7:	48 8b 54 24 78       	mov    0x78(%rsp),%rdx
   180006bfc:	48 8b 4c 24 70       	mov    0x70(%rsp),%rcx
   180006c01:	e8 e8 69 00 00       	call   0x18000d5ee
   180006c06:	33 c0                	xor    %eax,%eax
   180006c08:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180006c0d:	48 33 cc             	xor    %rsp,%rcx
   180006c10:	e8 db 6d 00 00       	call   0x18000d9f0
   180006c15:	48 83 c4 58          	add    $0x58,%rsp
   180006c19:	5f                   	pop    %rdi
   180006c1a:	5e                   	pop    %rsi
   180006c1b:	c3                   	ret
   180006c1c:	cc                   	int3
   180006c1d:	cc                   	int3
   180006c1e:	cc                   	int3
   180006c1f:	cc                   	int3
   180006c20:	cc                   	int3
   180006c21:	cc                   	int3
   180006c22:	cc                   	int3
   180006c23:	cc                   	int3
   180006c24:	cc                   	int3
   180006c25:	cc                   	int3
   180006c26:	cc                   	int3
   180006c27:	cc                   	int3
   180006c28:	cc                   	int3
   180006c29:	cc                   	int3
   180006c2a:	cc                   	int3
   180006c2b:	cc                   	int3
   180006c2c:	cc                   	int3
   180006c2d:	cc                   	int3
   180006c2e:	cc                   	int3
   180006c2f:	cc                   	int3
   180006c30:	88 54 24 10          	mov    %dl,0x10(%rsp)
   180006c34:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006c39:	48 83 ec 28          	sub    $0x28,%rsp
   180006c3d:	0f b6 44 24 38       	movzbl 0x38(%rsp),%eax
   180006c42:	85 c0                	test   %eax,%eax
   180006c44:	74 11                	je     0x180006c57
   180006c46:	ba 00 20 00 00       	mov    $0x2000,%edx
   180006c4b:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180006c50:	e8 4b fd ff ff       	call   0x1800069a0
   180006c55:	eb 0f                	jmp    0x180006c66
   180006c57:	ba 00 20 00 00       	mov    $0x2000,%edx
   180006c5c:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180006c61:	e8 9a fd ff ff       	call   0x180006a00
   180006c66:	48 83 c4 28          	add    $0x28,%rsp
   180006c6a:	c3                   	ret
   180006c6b:	cc                   	int3
   180006c6c:	cc                   	int3
   180006c6d:	cc                   	int3
   180006c6e:	cc                   	int3
   180006c6f:	cc                   	int3
   180006c70:	cc                   	int3
   180006c71:	cc                   	int3
   180006c72:	cc                   	int3
   180006c73:	cc                   	int3
   180006c74:	cc                   	int3
   180006c75:	cc                   	int3
   180006c76:	cc                   	int3
   180006c77:	cc                   	int3
   180006c78:	cc                   	int3
   180006c79:	cc                   	int3
   180006c7a:	cc                   	int3
   180006c7b:	cc                   	int3
   180006c7c:	cc                   	int3
   180006c7d:	cc                   	int3
   180006c7e:	cc                   	int3
   180006c7f:	cc                   	int3
   180006c80:	89 54 24 10          	mov    %edx,0x10(%rsp)
   180006c84:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006c89:	8b 44 24 10          	mov    0x10(%rsp),%eax
   180006c8d:	0f b6 c8             	movzbl %al,%ecx
   180006c90:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
   180006c95:	48 d3 c0             	rol    %cl,%rax
   180006c98:	c3                   	ret
   180006c99:	cc                   	int3
   180006c9a:	cc                   	int3
   180006c9b:	cc                   	int3
   180006c9c:	cc                   	int3
   180006c9d:	cc                   	int3
   180006c9e:	cc                   	int3
   180006c9f:	cc                   	int3
   180006ca0:	f2 0f 11 44 24 08    	movsd  %xmm0,0x8(%rsp)
   180006ca6:	48 83 ec 38          	sub    $0x38,%rsp
   180006caa:	f2 0f 10 44 24 40    	movsd  0x40(%rsp),%xmm0
   180006cb0:	f2 0f 11 44 24 28    	movsd  %xmm0,0x28(%rsp)
   180006cb6:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   180006cbb:	48 c1 e8 3c          	shr    $0x3c,%rax
   180006cbf:	48 83 e0 07          	and    $0x7,%rax
   180006cc3:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180006cc7:	48 b8 00 00 00 00 00 	movabs $0x3000000000000000,%rax
   180006cce:	00 00 30 
   180006cd1:	48 39 44 24 28       	cmp    %rax,0x28(%rsp)
   180006cd6:	74 29                	je     0x180006d01
   180006cd8:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180006cdc:	83 e8 03             	sub    $0x3,%eax
   180006cdf:	83 e0 fe             	and    $0xfffffffe,%eax
   180006ce2:	85 c0                	test   %eax,%eax
   180006ce4:	75 1b                	jne    0x180006d01
   180006ce6:	ba 03 00 00 00       	mov    $0x3,%edx
   180006ceb:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180006cf0:	e8 8b ff ff ff       	call   0x180006c80
   180006cf5:	48 83 e0 fe          	and    $0xfffffffffffffffe,%rax
   180006cf9:	48 83 c8 02          	or     $0x2,%rax
   180006cfd:	eb 21                	jmp    0x180006d20
   180006cff:	eb 14                	jmp    0x180006d15
   180006d01:	48 83 7c 24 28 00    	cmpq   $0x0,0x28(%rsp)
   180006d07:	75 0c                	jne    0x180006d15
   180006d09:	48 b8 02 00 00 00 00 	movabs $0x8000000000000002,%rax
   180006d10:	00 00 80 
   180006d13:	eb 0b                	jmp    0x180006d20
   180006d15:	f2 0f 10 44 24 40    	movsd  0x40(%rsp),%xmm0
   180006d1b:	e8 c2 68 00 00       	call   0x18000d5e2
   180006d20:	48 83 c4 38          	add    $0x38,%rsp
   180006d24:	c3                   	ret
   180006d25:	cc                   	int3
   180006d26:	cc                   	int3
   180006d27:	cc                   	int3
   180006d28:	cc                   	int3
   180006d29:	cc                   	int3
   180006d2a:	cc                   	int3
   180006d2b:	cc                   	int3
   180006d2c:	cc                   	int3
   180006d2d:	cc                   	int3
   180006d2e:	cc                   	int3
   180006d2f:	cc                   	int3
   180006d30:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006d35:	48 83 ec 38          	sub    $0x38,%rsp
   180006d39:	c6 44 24 20 00       	movb   $0x0,0x20(%rsp)
   180006d3e:	4c 8b 4c 24 40       	mov    0x40(%rsp),%r9
   180006d43:	41 b8 01 00 00 00    	mov    $0x1,%r8d
   180006d49:	ba 01 00 00 00       	mov    $0x1,%edx
   180006d4e:	48 8d 4c 24 20       	lea    0x20(%rsp),%rcx
   180006d53:	e8 b8 ed ff ff       	call   0x180005b10
   180006d58:	48 83 f8 01          	cmp    $0x1,%rax
   180006d5c:	74 0a                	je     0x180006d68
   180006d5e:	c7 05 e4 d9 00 00 01 	movl   $0x1,0xd9e4(%rip)        # 0x18001474c
   180006d65:	00 00 00 
   180006d68:	0f b6 44 24 20       	movzbl 0x20(%rsp),%eax
   180006d6d:	48 83 c4 38          	add    $0x38,%rsp
   180006d71:	c3                   	ret
   180006d72:	cc                   	int3
   180006d73:	cc                   	int3
   180006d74:	cc                   	int3
   180006d75:	cc                   	int3
   180006d76:	cc                   	int3
   180006d77:	cc                   	int3
   180006d78:	cc                   	int3
   180006d79:	cc                   	int3
   180006d7a:	cc                   	int3
   180006d7b:	cc                   	int3
   180006d7c:	cc                   	int3
   180006d7d:	cc                   	int3
   180006d7e:	cc                   	int3
   180006d7f:	cc                   	int3
   180006d80:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006d85:	48 83 ec 38          	sub    $0x38,%rsp
   180006d89:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   180006d90:	00 
   180006d91:	4c 8b 4c 24 40       	mov    0x40(%rsp),%r9
   180006d96:	41 b8 01 00 00 00    	mov    $0x1,%r8d
   180006d9c:	ba 04 00 00 00       	mov    $0x4,%edx
   180006da1:	48 8d 4c 24 24       	lea    0x24(%rsp),%rcx
   180006da6:	e8 65 ed ff ff       	call   0x180005b10
   180006dab:	48 83 f8 04          	cmp    $0x4,%rax
   180006daf:	74 0c                	je     0x180006dbd
   180006db1:	c7 05 91 d9 00 00 01 	movl   $0x1,0xd991(%rip)        # 0x18001474c
   180006db8:	00 00 00 
   180006dbb:	eb 69                	jmp    0x180006e26
   180006dbd:	b8 01 00 00 00       	mov    $0x1,%eax
   180006dc2:	48 6b c0 00          	imul   $0x0,%rax,%rax
   180006dc6:	0f b6 44 04 24       	movzbl 0x24(%rsp,%rax,1),%eax
   180006dcb:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180006dcf:	b8 01 00 00 00       	mov    $0x1,%eax
   180006dd4:	48 6b c0 01          	imul   $0x1,%rax,%rax
   180006dd8:	0f b6 44 04 24       	movzbl 0x24(%rsp,%rax,1),%eax
   180006ddd:	c1 e0 08             	shl    $0x8,%eax
   180006de0:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   180006de4:	0b c8                	or     %eax,%ecx
   180006de6:	8b c1                	mov    %ecx,%eax
   180006de8:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180006dec:	b8 01 00 00 00       	mov    $0x1,%eax
   180006df1:	48 6b c0 02          	imul   $0x2,%rax,%rax
   180006df5:	0f b6 44 04 24       	movzbl 0x24(%rsp,%rax,1),%eax
   180006dfa:	c1 e0 10             	shl    $0x10,%eax
   180006dfd:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   180006e01:	0b c8                	or     %eax,%ecx
   180006e03:	8b c1                	mov    %ecx,%eax
   180006e05:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180006e09:	b8 01 00 00 00       	mov    $0x1,%eax
   180006e0e:	48 6b c0 03          	imul   $0x3,%rax,%rax
   180006e12:	0f b6 44 04 24       	movzbl 0x24(%rsp,%rax,1),%eax
   180006e17:	c1 e0 18             	shl    $0x18,%eax
   180006e1a:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   180006e1e:	0b c8                	or     %eax,%ecx
   180006e20:	8b c1                	mov    %ecx,%eax
   180006e22:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180006e26:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180006e2a:	48 83 c4 38          	add    $0x38,%rsp
   180006e2e:	c3                   	ret
   180006e2f:	cc                   	int3
   180006e30:	cc                   	int3
   180006e31:	cc                   	int3
   180006e32:	cc                   	int3
   180006e33:	cc                   	int3
   180006e34:	cc                   	int3
   180006e35:	cc                   	int3
   180006e36:	cc                   	int3
   180006e37:	cc                   	int3
   180006e38:	cc                   	int3
   180006e39:	cc                   	int3
   180006e3a:	cc                   	int3
   180006e3b:	cc                   	int3
   180006e3c:	cc                   	int3
   180006e3d:	cc                   	int3
   180006e3e:	cc                   	int3
   180006e3f:	cc                   	int3
   180006e40:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006e45:	48 83 ec 38          	sub    $0x38,%rsp
   180006e49:	48 8b 54 24 40       	mov    0x40(%rsp),%rdx
   180006e4e:	48 8d 4c 24 20       	lea    0x20(%rsp),%rcx
   180006e53:	e8 18 00 00 00       	call   0x180006e70
   180006e58:	48 83 c4 38          	add    $0x38,%rsp
   180006e5c:	c3                   	ret
   180006e5d:	cc                   	int3
   180006e5e:	cc                   	int3
   180006e5f:	cc                   	int3
   180006e60:	cc                   	int3
   180006e61:	cc                   	int3
   180006e62:	cc                   	int3
   180006e63:	cc                   	int3
   180006e64:	cc                   	int3
   180006e65:	cc                   	int3
   180006e66:	cc                   	int3
   180006e67:	cc                   	int3
   180006e68:	cc                   	int3
   180006e69:	cc                   	int3
   180006e6a:	cc                   	int3
   180006e6b:	cc                   	int3
   180006e6c:	cc                   	int3
   180006e6d:	cc                   	int3
   180006e6e:	cc                   	int3
   180006e6f:	cc                   	int3
   180006e70:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180006e75:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006e7a:	48 83 ec 38          	sub    $0x38,%rsp
   180006e7e:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180006e83:	e8 f8 fe ff ff       	call   0x180006d80
   180006e88:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180006e8d:	89 01                	mov    %eax,(%rcx)
   180006e8f:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180006e94:	83 38 00             	cmpl   $0x0,(%rax)
   180006e97:	76 7a                	jbe    0x180006f13
   180006e99:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180006e9e:	8b 00                	mov    (%rax),%eax
   180006ea0:	ff c0                	inc    %eax
   180006ea2:	8b c0                	mov    %eax,%eax
   180006ea4:	8b c8                	mov    %eax,%ecx
   180006ea6:	e8 23 66 00 00       	call   0x18000d4ce
   180006eab:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180006eb0:	48 83 7c 24 20 00    	cmpq   $0x0,0x20(%rsp)
   180006eb6:	75 0c                	jne    0x180006ec4
   180006eb8:	c7 05 8a d8 00 00 03 	movl   $0x3,0xd88a(%rip)        # 0x18001474c
   180006ebf:	00 00 00 
   180006ec2:	eb 4f                	jmp    0x180006f13
   180006ec4:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180006ec9:	8b 00                	mov    (%rax),%eax
   180006ecb:	ff c0                	inc    %eax
   180006ecd:	8b c0                	mov    %eax,%eax
   180006ecf:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180006ed4:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180006ed9:	8b 09                	mov    (%rcx),%ecx
   180006edb:	ff c1                	inc    %ecx
   180006edd:	8b c9                	mov    %ecx,%ecx
   180006edf:	4c 8b 4c 24 48       	mov    0x48(%rsp),%r9
   180006ee4:	41 b8 01 00 00 00    	mov    $0x1,%r8d
   180006eea:	8b d1                	mov    %ecx,%edx
   180006eec:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180006ef1:	e8 1a ec ff ff       	call   0x180005b10
   180006ef6:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180006efb:	48 3b c8             	cmp    %rax,%rcx
   180006efe:	74 0c                	je     0x180006f0c
   180006f00:	c7 05 42 d8 00 00 01 	movl   $0x1,0xd842(%rip)        # 0x18001474c
   180006f07:	00 00 00 
   180006f0a:	eb 07                	jmp    0x180006f13
   180006f0c:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180006f11:	eb 02                	jmp    0x180006f15
   180006f13:	33 c0                	xor    %eax,%eax
   180006f15:	48 83 c4 38          	add    $0x38,%rsp
   180006f19:	c3                   	ret
   180006f1a:	cc                   	int3
   180006f1b:	cc                   	int3
   180006f1c:	cc                   	int3
   180006f1d:	cc                   	int3
   180006f1e:	cc                   	int3
   180006f1f:	cc                   	int3
   180006f20:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006f25:	48 83 ec 38          	sub    $0x38,%rsp
   180006f29:	48 8b 54 24 40       	mov    0x40(%rsp),%rdx
   180006f2e:	48 8d 4c 24 20       	lea    0x20(%rsp),%rcx
   180006f33:	e8 18 00 00 00       	call   0x180006f50
   180006f38:	48 83 c4 38          	add    $0x38,%rsp
   180006f3c:	c3                   	ret
   180006f3d:	cc                   	int3
   180006f3e:	cc                   	int3
   180006f3f:	cc                   	int3
   180006f40:	cc                   	int3
   180006f41:	cc                   	int3
   180006f42:	cc                   	int3
   180006f43:	cc                   	int3
   180006f44:	cc                   	int3
   180006f45:	cc                   	int3
   180006f46:	cc                   	int3
   180006f47:	cc                   	int3
   180006f48:	cc                   	int3
   180006f49:	cc                   	int3
   180006f4a:	cc                   	int3
   180006f4b:	cc                   	int3
   180006f4c:	cc                   	int3
   180006f4d:	cc                   	int3
   180006f4e:	cc                   	int3
   180006f4f:	cc                   	int3
   180006f50:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180006f55:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180006f5a:	48 83 ec 38          	sub    $0x38,%rsp
   180006f5e:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180006f63:	e8 18 fe ff ff       	call   0x180006d80
   180006f68:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180006f6d:	89 01                	mov    %eax,(%rcx)
   180006f6f:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180006f74:	83 38 00             	cmpl   $0x0,(%rax)
   180006f77:	76 65                	jbe    0x180006fde
   180006f79:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180006f7e:	8b 00                	mov    (%rax),%eax
   180006f80:	ff c0                	inc    %eax
   180006f82:	8b c0                	mov    %eax,%eax
   180006f84:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180006f89:	48 03 41 10          	add    0x10(%rcx),%rax
   180006f8d:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180006f92:	48 3b 41 08          	cmp    0x8(%rcx),%rax
   180006f96:	76 0c                	jbe    0x180006fa4
   180006f98:	c7 05 aa d7 00 00 01 	movl   $0x1,0xd7aa(%rip)        # 0x18001474c
   180006f9f:	00 00 00 
   180006fa2:	eb 3a                	jmp    0x180006fde
   180006fa4:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   180006fa9:	48 8b 00             	mov    (%rax),%rax
   180006fac:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180006fb1:	48 03 41 10          	add    0x10(%rcx),%rax
   180006fb5:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180006fba:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180006fbf:	8b 00                	mov    (%rax),%eax
   180006fc1:	ff c0                	inc    %eax
   180006fc3:	8b c0                	mov    %eax,%eax
   180006fc5:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180006fca:	48 03 41 10          	add    0x10(%rcx),%rax
   180006fce:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   180006fd3:	48 89 41 10          	mov    %rax,0x10(%rcx)
   180006fd7:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180006fdc:	eb 02                	jmp    0x180006fe0
   180006fde:	33 c0                	xor    %eax,%eax
   180006fe0:	48 83 c4 38          	add    $0x38,%rsp
   180006fe4:	c3                   	ret
   180006fe5:	cc                   	int3
   180006fe6:	cc                   	int3
   180006fe7:	cc                   	int3
   180006fe8:	cc                   	int3
   180006fe9:	cc                   	int3
   180006fea:	cc                   	int3
   180006feb:	cc                   	int3
   180006fec:	cc                   	int3
   180006fed:	cc                   	int3
   180006fee:	cc                   	int3
   180006fef:	cc                   	int3
   180006ff0:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   180006ff5:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   180006ffa:	89 54 24 10          	mov    %edx,0x10(%rsp)
   180006ffe:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180007003:	48 83 ec 48          	sub    $0x48,%rsp
   180007007:	8b 54 24 58          	mov    0x58(%rsp),%edx
   18000700b:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180007010:	48 8b 08             	mov    (%rax),%rcx
   180007013:	e8 12 66 00 00       	call   0x18000d62a
   180007018:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   18000701d:	48 8b 44 24 70       	mov    0x70(%rsp),%rax
   180007022:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180007027:	4c 8b 4c 24 68       	mov    0x68(%rsp),%r9
   18000702c:	4c 8b 44 24 60       	mov    0x60(%rsp),%r8
   180007031:	8b 54 24 58          	mov    0x58(%rsp),%edx
   180007035:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000703a:	e8 f7 65 00 00       	call   0x18000d636
   18000703f:	48 8b 54 24 78       	mov    0x78(%rsp),%rdx
   180007044:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007049:	e8 52 15 00 00       	call   0x1800085a0
   18000704e:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180007053:	e8 b8 15 00 00       	call   0x180008610
   180007058:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000705d:	89 41 30             	mov    %eax,0x30(%rcx)
   180007060:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180007065:	48 83 c4 48          	add    $0x48,%rsp
   180007069:	c3                   	ret
   18000706a:	cc                   	int3
   18000706b:	cc                   	int3
   18000706c:	cc                   	int3
   18000706d:	cc                   	int3
   18000706e:	cc                   	int3
   18000706f:	cc                   	int3
   180007070:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180007075:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000707a:	48 81 ec a8 00 00 00 	sub    $0xa8,%rsp
   180007081:	48 c7 44 24 30 00 00 	movq   $0x0,0x30(%rsp)
   180007088:	00 00 
   18000708a:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   180007091:	00 
   180007092:	e8 e9 fc ff ff       	call   0x180006d80
   180007097:	89 44 24 40          	mov    %eax,0x40(%rsp)
   18000709b:	83 7c 24 40 01       	cmpl   $0x1,0x40(%rsp)
   1800070a0:	75 0e                	jne    0x1800070b0
   1800070a2:	48 c7 44 24 30 01 00 	movq   $0x1,0x30(%rsp)
   1800070a9:	00 00 
   1800070ab:	e9 9e 08 00 00       	jmp    0x18000794e
   1800070b0:	83 7c 24 40 ff       	cmpl   $0xffffffff,0x40(%rsp)
   1800070b5:	75 0e                	jne    0x1800070c5
   1800070b7:	48 c7 44 24 30 ff ff 	movq   $0xffffffffffffffff,0x30(%rsp)
   1800070be:	ff ff 
   1800070c0:	e9 89 08 00 00       	jmp    0x18000794e
   1800070c5:	83 7c 24 40 00       	cmpl   $0x0,0x40(%rsp)
   1800070ca:	0f 84 7e 08 00 00    	je     0x18000794e
   1800070d0:	8b 44 24 40          	mov    0x40(%rsp),%eax
   1800070d4:	0f ba f0 1f          	btr    $0x1f,%eax
   1800070d8:	89 44 24 40          	mov    %eax,0x40(%rsp)
   1800070dc:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   1800070e3:	00 
   1800070e4:	e8 97 fc ff ff       	call   0x180006d80
   1800070e9:	89 44 24 64          	mov    %eax,0x64(%rsp)
   1800070ed:	8b 44 24 64          	mov    0x64(%rsp),%eax
   1800070f1:	48 25 00 7f 00 00    	and    $0x7f00,%rax
   1800070f7:	48 c1 e8 08          	shr    $0x8,%rax
   1800070fb:	89 44 24 58          	mov    %eax,0x58(%rsp)
   1800070ff:	48 8d 05 02 84 00 00 	lea    0x8402(%rip),%rax        # 0x18000f508
   180007106:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   18000710b:	48 c7 44 24 20 00 00 	movq   $0x0,0x20(%rsp)
   180007112:	00 00 
   180007114:	45 33 c9             	xor    %r9d,%r9d
   180007117:	45 33 c0             	xor    %r8d,%r8d
   18000711a:	8b 54 24 58          	mov    0x58(%rsp),%edx
   18000711e:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180007125:	00 
   180007126:	e8 c5 fe ff ff       	call   0x180006ff0
   18000712b:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180007130:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   180007136:	0f 84 08 08 00 00    	je     0x180007944
   18000713c:	8b 44 24 64          	mov    0x64(%rsp),%eax
   180007140:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007145:	48 89 01             	mov    %rax,(%rcx)
   180007148:	8b 44 24 58          	mov    0x58(%rsp),%eax
   18000714c:	89 44 24 5c          	mov    %eax,0x5c(%rsp)
   180007150:	83 7c 24 5c 44       	cmpl   $0x44,0x5c(%rsp)
   180007155:	74 1b                	je     0x180007172
   180007157:	83 7c 24 5c 65       	cmpl   $0x65,0x5c(%rsp)
   18000715c:	0f 84 65 02 00 00    	je     0x1800073c7
   180007162:	83 7c 24 5c 67       	cmpl   $0x67,0x5c(%rsp)
   180007167:	0f 84 54 03 00 00    	je     0x1800074c1
   18000716d:	e9 49 04 00 00       	jmp    0x1800075bb
   180007172:	b9 58 00 00 00       	mov    $0x58,%ecx
   180007177:	e8 52 63 00 00       	call   0x18000d4ce
   18000717c:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   180007181:	e8 ca 12 00 00       	call   0x180008450
   180007186:	48 89 44 24 78       	mov    %rax,0x78(%rsp)
   18000718b:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   180007190:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180007195:	e8 e6 12 00 00       	call   0x180008480
   18000719a:	ba 01 00 00 00       	mov    $0x1,%edx
   18000719f:	b9 58 00 00 00       	mov    $0x58,%ecx
   1800071a4:	e8 f7 f9 ff ff       	call   0x180006ba0
   1800071a9:	4c 8b c0             	mov    %rax,%r8
   1800071ac:	33 d2                	xor    %edx,%edx
   1800071ae:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800071b3:	e8 94 73 00 00       	call   0x18000e54c
   1800071b8:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   1800071bd:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800071c2:	48 89 48 18          	mov    %rcx,0x18(%rax)
   1800071c6:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   1800071cd:	00 
   1800071ce:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   1800071d5:	00 
   1800071d6:	e8 95 fe ff ff       	call   0x180007070
   1800071db:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800071e0:	48 89 01             	mov    %rax,(%rcx)
   1800071e3:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   1800071ea:	00 
   1800071eb:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   1800071f2:	00 
   1800071f3:	e8 78 fe ff ff       	call   0x180007070
   1800071f8:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800071fd:	48 89 41 08          	mov    %rax,0x8(%rcx)
   180007201:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   180007208:	00 
   180007209:	e8 72 fb ff ff       	call   0x180006d80
   18000720e:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180007213:	89 41 10             	mov    %eax,0x10(%rcx)
   180007216:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   18000721d:	00 
   18000721e:	e8 5d fb ff ff       	call   0x180006d80
   180007223:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180007228:	89 41 14             	mov    %eax,0x14(%rcx)
   18000722b:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   180007232:	00 
   180007233:	e8 58 11 00 00       	call   0x180008390
   180007238:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   18000723d:	48 89 41 18          	mov    %rax,0x18(%rcx)
   180007241:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   180007248:	00 
   180007249:	e8 42 11 00 00       	call   0x180008390
   18000724e:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180007253:	48 89 41 20          	mov    %rax,0x20(%rcx)
   180007257:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   18000725e:	00 
   18000725f:	e8 2c 11 00 00       	call   0x180008390
   180007264:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180007269:	48 89 41 28          	mov    %rax,0x28(%rcx)
   18000726d:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   180007274:	00 
   180007275:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   18000727c:	00 
   18000727d:	e8 ee fd ff ff       	call   0x180007070
   180007282:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180007287:	48 89 41 30          	mov    %rax,0x30(%rcx)
   18000728b:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   180007292:	00 
   180007293:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   18000729a:	00 
   18000729b:	e8 d0 fd ff ff       	call   0x180007070
   1800072a0:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800072a5:	48 89 41 38          	mov    %rax,0x38(%rcx)
   1800072a9:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   1800072b0:	00 
   1800072b1:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   1800072b8:	00 
   1800072b9:	e8 b2 fd ff ff       	call   0x180007070
   1800072be:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800072c3:	48 89 41 40          	mov    %rax,0x40(%rcx)
   1800072c7:	83 3d 72 da 00 00 03 	cmpl   $0x3,0xda72(%rip)        # 0x180014d40
   1800072ce:	72 26                	jb     0x1800072f6
   1800072d0:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   1800072d5:	48 83 78 38 00       	cmpq   $0x0,0x38(%rax)
   1800072da:	74 1a                	je     0x1800072f6
   1800072dc:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   1800072e3:	00 
   1800072e4:	e8 a7 10 00 00       	call   0x180008390
   1800072e9:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800072ee:	48 8b 49 38          	mov    0x38(%rcx),%rcx
   1800072f2:	48 89 41 10          	mov    %rax,0x10(%rcx)
   1800072f6:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   1800072fd:	00 
   1800072fe:	e8 2d fa ff ff       	call   0x180006d30
   180007303:	88 44 24 44          	mov    %al,0x44(%rsp)
   180007307:	0f b6 44 24 44       	movzbl 0x44(%rsp),%eax
   18000730c:	83 e0 01             	and    $0x1,%eax
   18000730f:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180007314:	8b 49 48             	mov    0x48(%rcx),%ecx
   180007317:	83 e1 fe             	and    $0xfffffffe,%ecx
   18000731a:	0b c8                	or     %eax,%ecx
   18000731c:	8b c1                	mov    %ecx,%eax
   18000731e:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180007323:	89 41 48             	mov    %eax,0x48(%rcx)
   180007326:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   18000732d:	00 
   18000732e:	e8 fd f9 ff ff       	call   0x180006d30
   180007333:	88 44 24 45          	mov    %al,0x45(%rsp)
   180007337:	0f b6 44 24 45       	movzbl 0x45(%rsp),%eax
   18000733c:	83 e0 01             	and    $0x1,%eax
   18000733f:	d1 e0                	shl    %eax
   180007341:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180007346:	8b 49 48             	mov    0x48(%rcx),%ecx
   180007349:	83 e1 fd             	and    $0xfffffffd,%ecx
   18000734c:	0b c8                	or     %eax,%ecx
   18000734e:	8b c1                	mov    %ecx,%eax
   180007350:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180007355:	89 41 48             	mov    %eax,0x48(%rcx)
   180007358:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   18000735f:	00 
   180007360:	e8 cb f9 ff ff       	call   0x180006d30
   180007365:	88 44 24 46          	mov    %al,0x46(%rsp)
   180007369:	0f b6 44 24 46       	movzbl 0x46(%rsp),%eax
   18000736e:	83 e0 01             	and    $0x1,%eax
   180007371:	c1 e0 02             	shl    $0x2,%eax
   180007374:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180007379:	8b 49 48             	mov    0x48(%rcx),%ecx
   18000737c:	83 e1 fb             	and    $0xfffffffb,%ecx
   18000737f:	0b c8                	or     %eax,%ecx
   180007381:	8b c1                	mov    %ecx,%eax
   180007383:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180007388:	89 41 48             	mov    %eax,0x48(%rcx)
   18000738b:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   180007390:	48 8b 4c 24 78       	mov    0x78(%rsp),%rcx
   180007395:	48 89 48 50          	mov    %rcx,0x50(%rax)
   180007399:	c7 44 24 20 25 01 00 	movl   $0x125,0x20(%rsp)
   1800073a0:	00 
   1800073a1:	4c 8d 0d 80 d0 00 00 	lea    0xd080(%rip),%r9        # 0x180014428
   1800073a8:	4c 8b 44 24 78       	mov    0x78(%rsp),%r8
   1800073ad:	ba 04 00 00 00       	mov    $0x4,%edx
   1800073b2:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   1800073b9:	00 
   1800073ba:	48 8b 08             	mov    (%rax),%rcx
   1800073bd:	e8 6e f6 ff ff       	call   0x180006a30
   1800073c2:	e9 7b 05 00 00       	jmp    0x180007942
   1800073c7:	ba 18 00 00 00       	mov    $0x18,%edx
   1800073cc:	b9 01 00 00 00       	mov    $0x1,%ecx
   1800073d1:	e8 06 62 00 00       	call   0x18000d5dc
   1800073d6:	48 89 44 24 68       	mov    %rax,0x68(%rsp)
   1800073db:	e8 70 10 00 00       	call   0x180008450
   1800073e0:	48 89 84 24 80 00 00 	mov    %rax,0x80(%rsp)
   1800073e7:	00 
   1800073e8:	48 8b 54 24 68       	mov    0x68(%rsp),%rdx
   1800073ed:	48 8b 8c 24 80 00 00 	mov    0x80(%rsp),%rcx
   1800073f4:	00 
   1800073f5:	e8 86 10 00 00       	call   0x180008480
   1800073fa:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   180007401:	00 
   180007402:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180007409:	00 
   18000740a:	e8 61 fc ff ff       	call   0x180007070
   18000740f:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007414:	48 89 41 08          	mov    %rax,0x8(%rcx)
   180007418:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000741d:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180007422:	48 89 48 18          	mov    %rcx,0x18(%rax)
   180007426:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   18000742d:	00 
   18000742e:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180007435:	00 
   180007436:	e8 35 fc ff ff       	call   0x180007070
   18000743b:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180007440:	48 89 01             	mov    %rax,(%rcx)
   180007443:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   18000744a:	00 
   18000744b:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180007452:	00 
   180007453:	e8 18 fc ff ff       	call   0x180007070
   180007458:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   18000745d:	48 89 41 08          	mov    %rax,0x8(%rcx)
   180007461:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   180007468:	00 
   180007469:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180007470:	00 
   180007471:	e8 fa fb ff ff       	call   0x180007070
   180007476:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   18000747b:	48 89 41 10          	mov    %rax,0x10(%rcx)
   18000747f:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180007484:	48 8b 8c 24 80 00 00 	mov    0x80(%rsp),%rcx
   18000748b:	00 
   18000748c:	48 89 48 10          	mov    %rcx,0x10(%rax)
   180007490:	c7 44 24 20 3a 01 00 	movl   $0x13a,0x20(%rsp)
   180007497:	00 
   180007498:	4c 8d 0d b1 cf 00 00 	lea    0xcfb1(%rip),%r9        # 0x180014450
   18000749f:	4c 8b 84 24 80 00 00 	mov    0x80(%rsp),%r8
   1800074a6:	00 
   1800074a7:	ba 04 00 00 00       	mov    $0x4,%edx
   1800074ac:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   1800074b3:	00 
   1800074b4:	48 8b 08             	mov    (%rax),%rcx
   1800074b7:	e8 74 f5 ff ff       	call   0x180006a30
   1800074bc:	e9 81 04 00 00       	jmp    0x180007942
   1800074c1:	ba 18 00 00 00       	mov    $0x18,%edx
   1800074c6:	b9 01 00 00 00       	mov    $0x1,%ecx
   1800074cb:	e8 0c 61 00 00       	call   0x18000d5dc
   1800074d0:	48 89 44 24 70       	mov    %rax,0x70(%rsp)
   1800074d5:	e8 76 0f 00 00       	call   0x180008450
   1800074da:	48 89 84 24 88 00 00 	mov    %rax,0x88(%rsp)
   1800074e1:	00 
   1800074e2:	48 8b 54 24 70       	mov    0x70(%rsp),%rdx
   1800074e7:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   1800074ee:	00 
   1800074ef:	e8 8c 0f 00 00       	call   0x180008480
   1800074f4:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   1800074fb:	00 
   1800074fc:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180007503:	00 
   180007504:	e8 67 fb ff ff       	call   0x180007070
   180007509:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000750e:	48 89 41 08          	mov    %rax,0x8(%rcx)
   180007512:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180007517:	48 8b 4c 24 70       	mov    0x70(%rsp),%rcx
   18000751c:	48 89 48 18          	mov    %rcx,0x18(%rax)
   180007520:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   180007527:	00 
   180007528:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   18000752f:	00 
   180007530:	e8 3b fb ff ff       	call   0x180007070
   180007535:	48 8b 4c 24 70       	mov    0x70(%rsp),%rcx
   18000753a:	48 89 01             	mov    %rax,(%rcx)
   18000753d:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   180007544:	00 
   180007545:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   18000754c:	00 
   18000754d:	e8 1e fb ff ff       	call   0x180007070
   180007552:	48 8b 4c 24 70       	mov    0x70(%rsp),%rcx
   180007557:	48 89 41 08          	mov    %rax,0x8(%rcx)
   18000755b:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   180007562:	00 
   180007563:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   18000756a:	00 
   18000756b:	e8 00 fb ff ff       	call   0x180007070
   180007570:	48 8b 4c 24 70       	mov    0x70(%rsp),%rcx
   180007575:	48 89 41 10          	mov    %rax,0x10(%rcx)
   180007579:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000757e:	48 8b 8c 24 88 00 00 	mov    0x88(%rsp),%rcx
   180007585:	00 
   180007586:	48 89 48 10          	mov    %rcx,0x10(%rax)
   18000758a:	c7 44 24 20 52 01 00 	movl   $0x152,0x20(%rsp)
   180007591:	00 
   180007592:	4c 8d 0d df ce 00 00 	lea    0xcedf(%rip),%r9        # 0x180014478
   180007599:	4c 8b 84 24 88 00 00 	mov    0x88(%rsp),%r8
   1800075a0:	00 
   1800075a1:	ba 04 00 00 00       	mov    $0x4,%edx
   1800075a6:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   1800075ad:	00 
   1800075ae:	48 8b 08             	mov    (%rax),%rcx
   1800075b1:	e8 7a f4 ff ff       	call   0x180006a30
   1800075b6:	e9 87 03 00 00       	jmp    0x180007942
   1800075bb:	8b 44 24 40          	mov    0x40(%rsp),%eax
   1800075bf:	83 e0 0f             	and    $0xf,%eax
   1800075c2:	89 44 24 4c          	mov    %eax,0x4c(%rsp)
   1800075c6:	83 7c 24 4c 01       	cmpl   $0x1,0x4c(%rsp)
   1800075cb:	74 1e                	je     0x1800075eb
   1800075cd:	83 7c 24 4c 02       	cmpl   $0x2,0x4c(%rsp)
   1800075d2:	74 3a                	je     0x18000760e
   1800075d4:	83 7c 24 4c 03       	cmpl   $0x3,0x4c(%rsp)
   1800075d9:	74 4e                	je     0x180007629
   1800075db:	83 7c 24 4c 05       	cmpl   $0x5,0x4c(%rsp)
   1800075e0:	0f 84 81 00 00 00    	je     0x180007667
   1800075e6:	e9 2b 01 00 00       	jmp    0x180007716
   1800075eb:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   1800075f2:	00 
   1800075f3:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   1800075fa:	00 
   1800075fb:	e8 70 fa ff ff       	call   0x180007070
   180007600:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007605:	48 89 41 08          	mov    %rax,0x8(%rcx)
   180007609:	e9 08 01 00 00       	jmp    0x180007716
   18000760e:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   180007615:	00 
   180007616:	e8 75 0d 00 00       	call   0x180008390
   18000761b:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007620:	48 89 41 08          	mov    %rax,0x8(%rcx)
   180007624:	e9 ed 00 00 00       	jmp    0x180007716
   180007629:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   180007630:	00 
   180007631:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180007638:	00 
   180007639:	e8 32 03 00 00       	call   0x180007970
   18000763e:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007643:	48 89 41 08          	mov    %rax,0x8(%rcx)
   180007647:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000764c:	48 8b 50 08          	mov    0x8(%rax),%rdx
   180007650:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180007657:	00 
   180007658:	e8 03 0f 00 00       	call   0x180008560
   18000765d:	e9 b4 00 00 00       	jmp    0x180007716
   180007662:	e9 af 00 00 00       	jmp    0x180007716
   180007667:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   18000766e:	00 
   18000766f:	e8 0c f7 ff ff       	call   0x180006d80
   180007674:	89 44 24 60          	mov    %eax,0x60(%rsp)
   180007678:	83 7c 24 60 00       	cmpl   $0x0,0x60(%rsp)
   18000767d:	0f 84 86 00 00 00    	je     0x180007709
   180007683:	8b 54 24 60          	mov    0x60(%rsp),%edx
   180007687:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   18000768e:	00 
   18000768f:	48 8b 08             	mov    (%rax),%rcx
   180007692:	e8 99 5f 00 00       	call   0x18000d630
   180007697:	48 89 84 24 90 00 00 	mov    %rax,0x90(%rsp)
   18000769e:	00 
   18000769f:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   1800076a4:	48 8b 8c 24 90 00 00 	mov    0x90(%rsp),%rcx
   1800076ab:	00 
   1800076ac:	48 89 48 08          	mov    %rcx,0x8(%rax)
   1800076b0:	48 83 bc 24 90 00 00 	cmpq   $0x0,0x90(%rsp)
   1800076b7:	00 00 
   1800076b9:	74 42                	je     0x1800076fd
   1800076bb:	c7 44 24 50 00 00 00 	movl   $0x0,0x50(%rsp)
   1800076c2:	00 
   1800076c3:	eb 0a                	jmp    0x1800076cf
   1800076c5:	8b 44 24 50          	mov    0x50(%rsp),%eax
   1800076c9:	ff c0                	inc    %eax
   1800076cb:	89 44 24 50          	mov    %eax,0x50(%rsp)
   1800076cf:	8b 44 24 60          	mov    0x60(%rsp),%eax
   1800076d3:	39 44 24 50          	cmp    %eax,0x50(%rsp)
   1800076d7:	7d 22                	jge    0x1800076fb
   1800076d9:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   1800076e0:	00 
   1800076e1:	e8 aa 0c 00 00       	call   0x180008390
   1800076e6:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800076eb:	48 8b 49 08          	mov    0x8(%rcx),%rcx
   1800076ef:	48 63 54 24 50       	movslq 0x50(%rsp),%rdx
   1800076f4:	48 89 44 d1 08       	mov    %rax,0x8(%rcx,%rdx,8)
   1800076f9:	eb ca                	jmp    0x1800076c5
   1800076fb:	eb 0a                	jmp    0x180007707
   1800076fd:	c7 05 45 d0 00 00 03 	movl   $0x3,0xd045(%rip)        # 0x18001474c
   180007704:	00 00 00 
   180007707:	eb 0d                	jmp    0x180007716
   180007709:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000770e:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
   180007715:	00 
   180007716:	e8 f5 0c 00 00       	call   0x180008410
   18000771b:	8b 44 24 40          	mov    0x40(%rsp),%eax
   18000771f:	25 f0 00 00 00       	and    $0xf0,%eax
   180007724:	89 44 24 54          	mov    %eax,0x54(%rsp)
   180007728:	83 7c 24 54 10       	cmpl   $0x10,0x54(%rsp)
   18000772d:	74 1a                	je     0x180007749
   18000772f:	83 7c 24 54 20       	cmpl   $0x20,0x54(%rsp)
   180007734:	74 33                	je     0x180007769
   180007736:	83 7c 24 54 30       	cmpl   $0x30,0x54(%rsp)
   18000773b:	74 5b                	je     0x180007798
   18000773d:	83 7c 24 54 40       	cmpl   $0x40,0x54(%rsp)
   180007742:	74 3d                	je     0x180007781
   180007744:	e9 83 00 00 00       	jmp    0x1800077cc
   180007749:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   180007750:	00 
   180007751:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180007758:	00 
   180007759:	e8 12 f9 ff ff       	call   0x180007070
   18000775e:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007763:	48 89 41 10          	mov    %rax,0x10(%rcx)
   180007767:	eb 63                	jmp    0x1800077cc
   180007769:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   180007770:	00 
   180007771:	e8 1a 0c 00 00       	call   0x180008390
   180007776:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000777b:	48 89 41 10          	mov    %rax,0x10(%rcx)
   18000777f:	eb 4b                	jmp    0x1800077cc
   180007781:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   180007788:	00 
   180007789:	e8 f2 f5 ff ff       	call   0x180006d80
   18000778e:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007793:	89 41 10             	mov    %eax,0x10(%rcx)
   180007796:	eb 34                	jmp    0x1800077cc
   180007798:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   18000779f:	00 
   1800077a0:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   1800077a7:	00 
   1800077a8:	e8 c3 01 00 00       	call   0x180007970
   1800077ad:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800077b2:	48 89 41 10          	mov    %rax,0x10(%rcx)
   1800077b6:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   1800077bb:	48 8b 50 10          	mov    0x10(%rax),%rdx
   1800077bf:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   1800077c6:	00 
   1800077c7:	e8 94 0d 00 00       	call   0x180008560
   1800077cc:	e8 3f 0c 00 00       	call   0x180008410
   1800077d1:	8b 44 24 40          	mov    0x40(%rsp),%eax
   1800077d5:	25 00 0f 00 00       	and    $0xf00,%eax
   1800077da:	89 44 24 48          	mov    %eax,0x48(%rsp)
   1800077de:	81 7c 24 48 00 01 00 	cmpl   $0x100,0x48(%rsp)
   1800077e5:	00 
   1800077e6:	74 3d                	je     0x180007825
   1800077e8:	81 7c 24 48 00 02 00 	cmpl   $0x200,0x48(%rsp)
   1800077ef:	00 
   1800077f0:	0f 84 d5 00 00 00    	je     0x1800078cb
   1800077f6:	81 7c 24 48 00 03 00 	cmpl   $0x300,0x48(%rsp)
   1800077fd:	00 
   1800077fe:	0f 84 f6 00 00 00    	je     0x1800078fa
   180007804:	81 7c 24 48 00 04 00 	cmpl   $0x400,0x48(%rsp)
   18000780b:	00 
   18000780c:	0f 84 d1 00 00 00    	je     0x1800078e3
   180007812:	81 7c 24 48 00 05 00 	cmpl   $0x500,0x48(%rsp)
   180007819:	00 
   18000781a:	0f 84 10 01 00 00    	je     0x180007930
   180007820:	e9 1d 01 00 00       	jmp    0x180007942
   180007825:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000782a:	48 89 84 24 98 00 00 	mov    %rax,0x98(%rsp)
   180007831:	00 
   180007832:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   180007839:	00 
   18000783a:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180007841:	00 
   180007842:	e8 29 f8 ff ff       	call   0x180007070
   180007847:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000784c:	48 89 41 18          	mov    %rax,0x18(%rcx)
   180007850:	83 3d e9 d4 00 00 05 	cmpl   $0x5,0xd4e9(%rip)        # 0x180014d40
   180007857:	72 63                	jb     0x1800078bc
   180007859:	83 7c 24 58 2b       	cmpl   $0x2b,0x58(%rsp)
   18000785e:	74 07                	je     0x180007867
   180007860:	83 7c 24 58 2d       	cmpl   $0x2d,0x58(%rsp)
   180007865:	75 55                	jne    0x1800078bc
   180007867:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000786c:	48 83 78 18 00       	cmpq   $0x0,0x18(%rax)
   180007871:	74 49                	je     0x1800078bc
   180007873:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180007878:	48 8b 40 18          	mov    0x18(%rax),%rax
   18000787c:	48 8b 00             	mov    (%rax),%rax
   18000787f:	48 25 00 7f 00 00    	and    $0x7f00,%rax
   180007885:	48 c1 e8 08          	shr    $0x8,%rax
   180007889:	83 f8 2b             	cmp    $0x2b,%eax
   18000788c:	75 2e                	jne    0x1800078bc
   18000788e:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180007893:	48 8b 40 18          	mov    0x18(%rax),%rax
   180007897:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   18000789c:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   1800078a3:	00 
   1800078a4:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   1800078ab:	00 
   1800078ac:	e8 bf f7 ff ff       	call   0x180007070
   1800078b1:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800078b6:	48 89 41 18          	mov    %rax,0x18(%rcx)
   1800078ba:	eb ab                	jmp    0x180007867
   1800078bc:	48 8b 84 24 98 00 00 	mov    0x98(%rsp),%rax
   1800078c3:	00 
   1800078c4:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   1800078c9:	eb 77                	jmp    0x180007942
   1800078cb:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   1800078d2:	00 
   1800078d3:	e8 b8 0a 00 00       	call   0x180008390
   1800078d8:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800078dd:	48 89 41 18          	mov    %rax,0x18(%rcx)
   1800078e1:	eb 5f                	jmp    0x180007942
   1800078e3:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   1800078ea:	00 
   1800078eb:	e8 90 f4 ff ff       	call   0x180006d80
   1800078f0:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800078f5:	89 41 18             	mov    %eax,0x18(%rcx)
   1800078f8:	eb 48                	jmp    0x180007942
   1800078fa:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   180007901:	00 
   180007902:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180007909:	00 
   18000790a:	e8 61 00 00 00       	call   0x180007970
   18000790f:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007914:	48 89 41 18          	mov    %rax,0x18(%rcx)
   180007918:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000791d:	48 8b 50 18          	mov    0x18(%rax),%rdx
   180007921:	48 8b 8c 24 b0 00 00 	mov    0xb0(%rsp),%rcx
   180007928:	00 
   180007929:	e8 32 0c 00 00       	call   0x180008560
   18000792e:	eb 12                	jmp    0x180007942
   180007930:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180007935:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000793a:	48 8b 49 08          	mov    0x8(%rcx),%rcx
   18000793e:	48 89 48 18          	mov    %rcx,0x18(%rax)
   180007942:	eb 0a                	jmp    0x18000794e
   180007944:	c7 05 fe cd 00 00 03 	movl   $0x3,0xcdfe(%rip)        # 0x18001474c
   18000794b:	00 00 00 
   18000794e:	e8 bd 0a 00 00       	call   0x180008410
   180007953:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180007958:	48 81 c4 a8 00 00 00 	add    $0xa8,%rsp
   18000795f:	c3                   	ret
   180007960:	cc                   	int3
   180007961:	cc                   	int3
   180007962:	cc                   	int3
   180007963:	cc                   	int3
   180007964:	cc                   	int3
   180007965:	cc                   	int3
   180007966:	cc                   	int3
   180007967:	cc                   	int3
   180007968:	cc                   	int3
   180007969:	cc                   	int3
   18000796a:	cc                   	int3
   18000796b:	cc                   	int3
   18000796c:	cc                   	int3
   18000796d:	cc                   	int3
   18000796e:	cc                   	int3
   18000796f:	cc                   	int3
   180007970:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180007975:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000797a:	48 81 ec 88 01 00 00 	sub    $0x188,%rsp
   180007981:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007988:	00 
   180007989:	e8 f2 f3 ff ff       	call   0x180006d80
   18000798e:	89 44 24 70          	mov    %eax,0x70(%rsp)
   180007992:	8b 44 24 70          	mov    0x70(%rsp),%eax
   180007996:	89 44 24 38          	mov    %eax,0x38(%rsp)
   18000799a:	8b 44 24 38          	mov    0x38(%rsp),%eax
   18000799e:	ff c8                	dec    %eax
   1800079a0:	89 44 24 38          	mov    %eax,0x38(%rsp)
   1800079a4:	83 7c 24 38 1a       	cmpl   $0x1a,0x38(%rsp)
   1800079a9:	0f 87 59 09 00 00    	ja     0x180008308
   1800079af:	8b 44 24 38          	mov    0x38(%rsp),%eax
   1800079b3:	48 8d 0d 46 86 ff ff 	lea    -0x79ba(%rip),%rcx        # 0x180000000
   1800079ba:	8b 84 81 18 83 00 00 	mov    0x8318(%rcx,%rax,4),%eax
   1800079c1:	48 03 c1             	add    %rcx,%rax
   1800079c4:	ff e0                	jmp    *%rax
   1800079c6:	b8 04 00 00 00       	mov    $0x4,%eax
   1800079cb:	e9 3d 09 00 00       	jmp    0x18000830d
   1800079d0:	33 c0                	xor    %eax,%eax
   1800079d2:	e9 36 09 00 00       	jmp    0x18000830d
   1800079d7:	b8 14 00 00 00       	mov    $0x14,%eax
   1800079dc:	e9 2c 09 00 00       	jmp    0x18000830d
   1800079e1:	b8 24 00 00 00       	mov    $0x24,%eax
   1800079e6:	e9 22 09 00 00       	jmp    0x18000830d
   1800079eb:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   1800079f2:	00 
   1800079f3:	e8 88 f3 ff ff       	call   0x180006d80
   1800079f8:	48 98                	cltq
   1800079fa:	48 89 84 24 40 01 00 	mov    %rax,0x140(%rsp)
   180007a01:	00 
   180007a02:	48 8b 84 24 40 01 00 	mov    0x140(%rsp),%rax
   180007a09:	00 
   180007a0a:	e9 fe 08 00 00       	jmp    0x18000830d
   180007a0f:	e9 f9 08 00 00       	jmp    0x18000830d
   180007a14:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007a1b:	00 
   180007a1c:	e8 0f f3 ff ff       	call   0x180006d30
   180007a21:	88 44 24 24          	mov    %al,0x24(%rsp)
   180007a25:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007a2c:	00 
   180007a2d:	e8 4e f3 ff ff       	call   0x180006d80
   180007a32:	89 44 24 7c          	mov    %eax,0x7c(%rsp)
   180007a36:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007a3d:	00 
   180007a3e:	e8 3d f3 ff ff       	call   0x180006d80
   180007a43:	89 44 24 78          	mov    %eax,0x78(%rsp)
   180007a47:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007a4e:	00 
   180007a4f:	e8 2c f3 ff ff       	call   0x180006d80
   180007a54:	89 44 24 74          	mov    %eax,0x74(%rsp)
   180007a58:	8b 44 24 74          	mov    0x74(%rsp),%eax
   180007a5c:	f2 48 0f 2a c0       	cvtsi2sd %rax,%xmm0
   180007a61:	f2 0f 5e 05 bf 7a 00 	divsd  0x7abf(%rip),%xmm0        # 0x18000f528
   180007a68:	00 
   180007a69:	8b 44 24 78          	mov    0x78(%rsp),%eax
   180007a6d:	f2 48 0f 2a c8       	cvtsi2sd %rax,%xmm1
   180007a72:	f2 0f 58 c1          	addsd  %xmm1,%xmm0
   180007a76:	f2 0f 5e 05 aa 7a 00 	divsd  0x7aaa(%rip),%xmm0        # 0x18000f528
   180007a7d:	00 
   180007a7e:	8b 54 24 7c          	mov    0x7c(%rsp),%edx
   180007a82:	ff 15 e8 76 00 00    	call   *0x76e8(%rip)        # 0x18000f170
   180007a88:	f2 0f 11 84 24 a8 00 	movsd  %xmm0,0xa8(%rsp)
   180007a8f:	00 00 
   180007a91:	0f b6 44 24 24       	movzbl 0x24(%rsp),%eax
   180007a96:	85 c0                	test   %eax,%eax
   180007a98:	74 19                	je     0x180007ab3
   180007a9a:	f2 0f 10 84 24 a8 00 	movsd  0xa8(%rsp),%xmm0
   180007aa1:	00 00 
   180007aa3:	0f 57 05 86 7a 00 00 	xorps  0x7a86(%rip),%xmm0        # 0x18000f530
   180007aaa:	f2 0f 11 84 24 a8 00 	movsd  %xmm0,0xa8(%rsp)
   180007ab1:	00 00 
   180007ab3:	f2 0f 10 84 24 a8 00 	movsd  0xa8(%rsp),%xmm0
   180007aba:	00 00 
   180007abc:	e8 df f1 ff ff       	call   0x180006ca0
   180007ac1:	e9 47 08 00 00       	jmp    0x18000830d
   180007ac6:	e9 42 08 00 00       	jmp    0x18000830d
   180007acb:	48 8b 94 24 98 01 00 	mov    0x198(%rsp),%rdx
   180007ad2:	00 
   180007ad3:	48 8d 8c 24 80 00 00 	lea    0x80(%rsp),%rcx
   180007ada:	00 
   180007adb:	e8 90 f3 ff ff       	call   0x180006e70
   180007ae0:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
   180007ae5:	48 83 7c 24 50 00    	cmpq   $0x0,0x50(%rsp)
   180007aeb:	74 46                	je     0x180007b33
   180007aed:	48 8d 15 ac c9 00 00 	lea    0xc9ac(%rip),%rdx        # 0x1800144a0
   180007af4:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180007af9:	e8 72 6a 00 00       	call   0x18000e570
   180007afe:	85 c0                	test   %eax,%eax
   180007b00:	75 31                	jne    0x180007b33
   180007b02:	e8 f1 59 00 00       	call   0x18000d4f8
   180007b07:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
   180007b0c:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180007b11:	e8 66 6a 00 00       	call   0x18000e57c
   180007b16:	4c 8b 05 2b cb 00 00 	mov    0xcb2b(%rip),%r8        # 0x180014648
   180007b1d:	8b d0                	mov    %eax,%edx
   180007b1f:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180007b24:	e8 19 5b 00 00       	call   0x18000d642
   180007b29:	48 89 84 24 d0 00 00 	mov    %rax,0xd0(%rsp)
   180007b30:	00 
   180007b31:	eb 20                	jmp    0x180007b53
   180007b33:	4c 8b 05 0e cb 00 00 	mov    0xcb0e(%rip),%r8        # 0x180014648
   180007b3a:	8b 94 24 80 00 00 00 	mov    0x80(%rsp),%edx
   180007b41:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180007b46:	e8 f7 5a 00 00       	call   0x18000d642
   180007b4b:	48 89 84 24 d0 00 00 	mov    %rax,0xd0(%rsp)
   180007b52:	00 
   180007b53:	48 8b 84 24 d0 00 00 	mov    0xd0(%rsp),%rax
   180007b5a:	00 
   180007b5b:	e9 ad 07 00 00       	jmp    0x18000830d
   180007b60:	e9 a8 07 00 00       	jmp    0x18000830d
   180007b65:	48 c7 84 24 98 00 00 	movq   $0x4,0x98(%rsp)
   180007b6c:	00 04 00 00 00 
   180007b71:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007b78:	00 
   180007b79:	e8 02 f2 ff ff       	call   0x180006d80
   180007b7e:	89 84 24 38 01 00 00 	mov    %eax,0x138(%rsp)
   180007b85:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007b8c:	00 
   180007b8d:	e8 ae f2 ff ff       	call   0x180006e40
   180007b92:	48 89 84 24 a0 00 00 	mov    %rax,0xa0(%rsp)
   180007b99:	00 
   180007b9a:	48 8b 8c 24 a0 00 00 	mov    0xa0(%rsp),%rcx
   180007ba1:	00 
   180007ba2:	e8 c3 59 00 00       	call   0x18000d56a
   180007ba7:	48 89 84 24 d8 00 00 	mov    %rax,0xd8(%rsp)
   180007bae:	00 
   180007baf:	48 8b 94 24 d8 00 00 	mov    0xd8(%rsp),%rdx
   180007bb6:	00 
   180007bb7:	48 8b 05 d2 76 00 00 	mov    0x76d2(%rip),%rax        # 0x18000f290
   180007bbe:	48 8b 08             	mov    (%rax),%rcx
   180007bc1:	e8 bc 59 00 00       	call   0x18000d582
   180007bc6:	85 c0                	test   %eax,%eax
   180007bc8:	0f 84 f5 00 00 00    	je     0x180007cc3
   180007bce:	48 8b 94 24 d8 00 00 	mov    0xd8(%rsp),%rdx
   180007bd5:	00 
   180007bd6:	48 8b 05 b3 76 00 00 	mov    0x76b3(%rip),%rax        # 0x18000f290
   180007bdd:	48 8b 08             	mov    (%rax),%rcx
   180007be0:	e8 a3 59 00 00       	call   0x18000d588
   180007be5:	48 89 84 24 e0 00 00 	mov    %rax,0xe0(%rsp)
   180007bec:	00 
   180007bed:	48 8b 8c 24 e0 00 00 	mov    0xe0(%rsp),%rcx
   180007bf4:	00 
   180007bf5:	e8 96 ec ff ff       	call   0x180006890
   180007bfa:	83 f8 02             	cmp    $0x2,%eax
   180007bfd:	74 14                	je     0x180007c13
   180007bff:	48 8b 94 24 a0 00 00 	mov    0xa0(%rsp),%rdx
   180007c06:	00 
   180007c07:	48 8d 0d a2 c8 00 00 	lea    0xc8a2(%rip),%rcx        # 0x1800144b0
   180007c0e:	e8 03 59 00 00       	call   0x18000d516
   180007c13:	48 8b 8c 24 e0 00 00 	mov    0xe0(%rsp),%rcx
   180007c1a:	00 
   180007c1b:	e8 ec 59 00 00       	call   0x18000d60c
   180007c20:	48 89 84 24 98 00 00 	mov    %rax,0x98(%rsp)
   180007c27:	00 
   180007c28:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007c2f:	00 
   180007c30:	e8 4b f1 ff ff       	call   0x180006d80
   180007c35:	89 84 24 84 00 00 00 	mov    %eax,0x84(%rsp)
   180007c3c:	c7 44 24 48 00 00 00 	movl   $0x0,0x48(%rsp)
   180007c43:	00 
   180007c44:	eb 0a                	jmp    0x180007c50
   180007c46:	8b 44 24 48          	mov    0x48(%rsp),%eax
   180007c4a:	ff c0                	inc    %eax
   180007c4c:	89 44 24 48          	mov    %eax,0x48(%rsp)
   180007c50:	8b 84 24 84 00 00 00 	mov    0x84(%rsp),%eax
   180007c57:	39 44 24 48          	cmp    %eax,0x48(%rsp)
   180007c5b:	73 66                	jae    0x180007cc3
   180007c5d:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007c64:	00 
   180007c65:	e8 26 07 00 00       	call   0x180008390
   180007c6a:	48 89 84 24 48 01 00 	mov    %rax,0x148(%rsp)
   180007c71:	00 
   180007c72:	48 8b 94 24 98 01 00 	mov    0x198(%rsp),%rdx
   180007c79:	00 
   180007c7a:	48 8b 8c 24 90 01 00 	mov    0x190(%rsp),%rcx
   180007c81:	00 
   180007c82:	e8 e9 fc ff ff       	call   0x180007970
   180007c87:	48 89 84 24 e8 00 00 	mov    %rax,0xe8(%rsp)
   180007c8e:	00 
   180007c8f:	48 8b 94 24 e8 00 00 	mov    0xe8(%rsp),%rdx
   180007c96:	00 
   180007c97:	48 8b 8c 24 90 01 00 	mov    0x190(%rsp),%rcx
   180007c9e:	00 
   180007c9f:	e8 bc 08 00 00       	call   0x180008560
   180007ca4:	4c 8b 84 24 e8 00 00 	mov    0xe8(%rsp),%r8
   180007cab:	00 
   180007cac:	48 8b 94 24 48 01 00 	mov    0x148(%rsp),%rdx
   180007cb3:	00 
   180007cb4:	48 8b 8c 24 98 00 00 	mov    0x98(%rsp),%rcx
   180007cbb:	00 
   180007cbc:	e8 5d 59 00 00       	call   0x18000d61e
   180007cc1:	eb 83                	jmp    0x180007c46
   180007cc3:	48 8b 8c 24 a0 00 00 	mov    0xa0(%rsp),%rcx
   180007cca:	00 
   180007ccb:	e8 0a 58 00 00       	call   0x18000d4da
   180007cd0:	48 8b 84 24 98 00 00 	mov    0x98(%rsp),%rax
   180007cd7:	00 
   180007cd8:	e9 30 06 00 00       	jmp    0x18000830d
   180007cdd:	e9 2b 06 00 00       	jmp    0x18000830d
   180007ce2:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007ce9:	00 
   180007cea:	e8 91 f0 ff ff       	call   0x180006d80
   180007cef:	89 44 24 3c          	mov    %eax,0x3c(%rsp)
   180007cf3:	48 8b 94 24 98 01 00 	mov    0x198(%rsp),%rdx
   180007cfa:	00 
   180007cfb:	48 8d 8c 24 88 00 00 	lea    0x88(%rsp),%rcx
   180007d02:	00 
   180007d03:	e8 68 f1 ff ff       	call   0x180006e70
   180007d08:	48 89 84 24 50 01 00 	mov    %rax,0x150(%rsp)
   180007d0f:	00 
   180007d10:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007d17:	00 
   180007d18:	e8 63 f0 ff ff       	call   0x180006d80
   180007d1d:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180007d21:	8b 44 24 3c          	mov    0x3c(%rsp),%eax
   180007d25:	48 25 00 20 00 00    	and    $0x2000,%rax
   180007d2b:	48 85 c0             	test   %rax,%rax
   180007d2e:	74 0d                	je     0x180007d3d
   180007d30:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180007d34:	83 c8 20             	or     $0x20,%eax
   180007d37:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180007d3b:	eb 52                	jmp    0x180007d8f
   180007d3d:	8b 44 24 3c          	mov    0x3c(%rsp),%eax
   180007d41:	48 25 00 40 00 00    	and    $0x4000,%rax
   180007d47:	48 85 c0             	test   %rax,%rax
   180007d4a:	74 0d                	je     0x180007d59
   180007d4c:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180007d50:	83 c8 30             	or     $0x30,%eax
   180007d53:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180007d57:	eb 36                	jmp    0x180007d8f
   180007d59:	8b 44 24 3c          	mov    0x3c(%rsp),%eax
   180007d5d:	48 25 00 80 00 00    	and    $0x8000,%rax
   180007d63:	48 85 c0             	test   %rax,%rax
   180007d66:	74 0d                	je     0x180007d75
   180007d68:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180007d6c:	83 c8 40             	or     $0x40,%eax
   180007d6f:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180007d73:	eb 1a                	jmp    0x180007d8f
   180007d75:	8b 44 24 3c          	mov    0x3c(%rsp),%eax
   180007d79:	48 25 00 00 01 00    	and    $0x10000,%rax
   180007d7f:	48 85 c0             	test   %rax,%rax
   180007d82:	74 0b                	je     0x180007d8f
   180007d84:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180007d88:	83 c8 10             	or     $0x10,%eax
   180007d8b:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180007d8f:	44 8b 4c 24 20       	mov    0x20(%rsp),%r9d
   180007d94:	4c 8b 05 ad c8 00 00 	mov    0xc8ad(%rip),%r8        # 0x180014648
   180007d9b:	8b 94 24 88 00 00 00 	mov    0x88(%rsp),%edx
   180007da2:	48 8b 8c 24 50 01 00 	mov    0x150(%rsp),%rcx
   180007da9:	00 
   180007daa:	e8 8d 58 00 00       	call   0x18000d63c
   180007daf:	48 89 84 24 58 01 00 	mov    %rax,0x158(%rsp)
   180007db6:	00 
   180007db7:	48 8b 84 24 58 01 00 	mov    0x158(%rsp),%rax
   180007dbe:	00 
   180007dbf:	e9 49 05 00 00       	jmp    0x18000830d
   180007dc4:	e9 44 05 00 00       	jmp    0x18000830d
   180007dc9:	48 c7 84 24 b0 00 00 	movq   $0x0,0xb0(%rsp)
   180007dd0:	00 00 00 00 00 
   180007dd5:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007ddc:	00 
   180007ddd:	e8 5e f0 ff ff       	call   0x180006e40
   180007de2:	48 89 44 24 60       	mov    %rax,0x60(%rsp)
   180007de7:	48 83 7c 24 60 00    	cmpq   $0x0,0x60(%rsp)
   180007ded:	74 39                	je     0x180007e28
   180007def:	48 8b 4c 24 60       	mov    0x60(%rsp),%rcx
   180007df4:	e8 83 67 00 00       	call   0x18000e57c
   180007df9:	4c 8b 05 48 c8 00 00 	mov    0xc848(%rip),%r8        # 0x180014648
   180007e00:	8b d0                	mov    %eax,%edx
   180007e02:	48 8b 4c 24 60       	mov    0x60(%rsp),%rcx
   180007e07:	e8 3c 58 00 00       	call   0x18000d648
   180007e0c:	48 8b c8             	mov    %rax,%rcx
   180007e0f:	e8 ec 57 00 00       	call   0x18000d600
   180007e14:	48 89 84 24 b0 00 00 	mov    %rax,0xb0(%rsp)
   180007e1b:	00 
   180007e1c:	48 8b 4c 24 60       	mov    0x60(%rsp),%rcx
   180007e21:	e8 b4 56 00 00       	call   0x18000d4da
   180007e26:	eb 1c                	jmp    0x180007e44
   180007e28:	48 8d 0d 25 c9 00 00 	lea    0xc925(%rip),%rcx        # 0x180014754
   180007e2f:	e8 36 57 00 00       	call   0x18000d56a
   180007e34:	48 8b c8             	mov    %rax,%rcx
   180007e37:	e8 c4 57 00 00       	call   0x18000d600
   180007e3c:	48 89 84 24 b0 00 00 	mov    %rax,0xb0(%rsp)
   180007e43:	00 
   180007e44:	48 8b 84 24 b0 00 00 	mov    0xb0(%rsp),%rax
   180007e4b:	00 
   180007e4c:	e9 bc 04 00 00       	jmp    0x18000830d
   180007e51:	e9 b7 04 00 00       	jmp    0x18000830d
   180007e56:	e8 99 57 00 00       	call   0x18000d5f4
   180007e5b:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180007e60:	41 b8 0a 00 00 00    	mov    $0xa,%r8d
   180007e66:	48 8b 05 43 75 00 00 	mov    0x7543(%rip),%rax        # 0x18000f3b0
   180007e6d:	48 8b 10             	mov    (%rax),%rdx
   180007e70:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007e75:	e8 80 57 00 00       	call   0x18000d5fa
   180007e7a:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007e81:	00 
   180007e82:	e8 a9 ee ff ff       	call   0x180006d30
   180007e87:	0f b6 c0             	movzbl %al,%eax
   180007e8a:	85 c0                	test   %eax,%eax
   180007e8c:	75 0a                	jne    0x180007e98
   180007e8e:	c7 44 24 58 00 00 00 	movl   $0x0,0x58(%rsp)
   180007e95:	00 
   180007e96:	eb 08                	jmp    0x180007ea0
   180007e98:	c7 44 24 58 01 00 00 	movl   $0x1,0x58(%rsp)
   180007e9f:	00 
   180007ea0:	0f b6 54 24 58       	movzbl 0x58(%rsp),%edx
   180007ea5:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007eaa:	e8 81 ed ff ff       	call   0x180006c30
   180007eaf:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007eb6:	00 
   180007eb7:	e8 c4 ee ff ff       	call   0x180006d80
   180007ebc:	89 44 24 28          	mov    %eax,0x28(%rsp)
   180007ec0:	83 7c 24 28 06       	cmpl   $0x6,0x28(%rsp)
   180007ec5:	77 4a                	ja     0x180007f11
   180007ec7:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180007ecc:	48 8b 00             	mov    (%rax),%rax
   180007ecf:	48 0f ba e8 0e       	bts    $0xe,%rax
   180007ed4:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007ed9:	48 89 01             	mov    %rax,(%rcx)
   180007edc:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180007ee1:	48 8b 00             	mov    (%rax),%rax
   180007ee4:	48 25 ff 7f fc ff    	and    $0xfffffffffffc7fff,%rax
   180007eea:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   180007eee:	c1 e1 0f             	shl    $0xf,%ecx
   180007ef1:	8b c9                	mov    %ecx,%ecx
   180007ef3:	48 0b c1             	or     %rcx,%rax
   180007ef6:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007efb:	48 89 01             	mov    %rax,(%rcx)
   180007efe:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180007f03:	48 83 c0 10          	add    $0x10,%rax
   180007f07:	48 89 84 24 f8 00 00 	mov    %rax,0xf8(%rsp)
   180007f0e:	00 
   180007f0f:	eb 46                	jmp    0x180007f57
   180007f11:	8b 44 24 28          	mov    0x28(%rsp),%eax
   180007f15:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180007f1a:	48 89 41 10          	mov    %rax,0x10(%rcx)
   180007f1e:	8b 44 24 28          	mov    0x28(%rsp),%eax
   180007f22:	ba 04 00 00 00       	mov    $0x4,%edx
   180007f27:	8b c8                	mov    %eax,%ecx
   180007f29:	e8 a8 56 00 00       	call   0x18000d5d6
   180007f2e:	48 89 84 24 f0 00 00 	mov    %rax,0xf0(%rsp)
   180007f35:	00 
   180007f36:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180007f3b:	48 8b 8c 24 f0 00 00 	mov    0xf0(%rsp),%rcx
   180007f42:	00 
   180007f43:	48 89 48 18          	mov    %rcx,0x18(%rax)
   180007f47:	48 8b 84 24 f0 00 00 	mov    0xf0(%rsp),%rax
   180007f4e:	00 
   180007f4f:	48 89 84 24 f8 00 00 	mov    %rax,0xf8(%rsp)
   180007f56:	00 
   180007f57:	c7 44 24 40 00 00 00 	movl   $0x0,0x40(%rsp)
   180007f5e:	00 
   180007f5f:	eb 0a                	jmp    0x180007f6b
   180007f61:	8b 44 24 40          	mov    0x40(%rsp),%eax
   180007f65:	ff c0                	inc    %eax
   180007f67:	89 44 24 40          	mov    %eax,0x40(%rsp)
   180007f6b:	8b 44 24 28          	mov    0x28(%rsp),%eax
   180007f6f:	39 44 24 40          	cmp    %eax,0x40(%rsp)
   180007f73:	73 1e                	jae    0x180007f93
   180007f75:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007f7c:	00 
   180007f7d:	e8 fe ed ff ff       	call   0x180006d80
   180007f82:	8b 4c 24 40          	mov    0x40(%rsp),%ecx
   180007f86:	48 8b 94 24 f8 00 00 	mov    0xf8(%rsp),%rdx
   180007f8d:	00 
   180007f8e:	89 04 8a             	mov    %eax,(%rdx,%rcx,4)
   180007f91:	eb ce                	jmp    0x180007f61
   180007f93:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180007f98:	e9 70 03 00 00       	jmp    0x18000830d
   180007f9d:	e9 6b 03 00 00       	jmp    0x18000830d
   180007fa2:	48 8b 94 24 98 01 00 	mov    0x198(%rsp),%rdx
   180007fa9:	00 
   180007faa:	48 8b 8c 24 90 01 00 	mov    0x190(%rsp),%rcx
   180007fb1:	00 
   180007fb2:	e8 b9 f0 ff ff       	call   0x180007070
   180007fb7:	e9 51 03 00 00       	jmp    0x18000830d
   180007fbc:	e9 4c 03 00 00       	jmp    0x18000830d
   180007fc1:	48 c7 84 24 c0 00 00 	movq   $0x4,0xc0(%rsp)
   180007fc8:	00 04 00 00 00 
   180007fcd:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007fd4:	00 
   180007fd5:	e8 a6 ed ff ff       	call   0x180006d80
   180007fda:	89 84 24 3c 01 00 00 	mov    %eax,0x13c(%rsp)
   180007fe1:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007fe8:	00 
   180007fe9:	e8 52 ee ff ff       	call   0x180006e40
   180007fee:	48 89 84 24 b8 00 00 	mov    %rax,0xb8(%rsp)
   180007ff5:	00 
   180007ff6:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180007ffd:	00 
   180007ffe:	e8 7d ed ff ff       	call   0x180006d80
   180008003:	89 84 24 8c 00 00 00 	mov    %eax,0x8c(%rsp)
   18000800a:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   180008011:	00 
   180008012:	e8 53 55 00 00       	call   0x18000d56a
   180008017:	48 89 84 24 00 01 00 	mov    %rax,0x100(%rsp)
   18000801e:	00 
   18000801f:	48 8b 94 24 00 01 00 	mov    0x100(%rsp),%rdx
   180008026:	00 
   180008027:	48 8b 05 62 72 00 00 	mov    0x7262(%rip),%rax        # 0x18000f290
   18000802e:	48 8b 08             	mov    (%rax),%rcx
   180008031:	e8 4c 55 00 00       	call   0x18000d582
   180008036:	85 c0                	test   %eax,%eax
   180008038:	0f 84 a6 00 00 00    	je     0x1800080e4
   18000803e:	48 8b 94 24 00 01 00 	mov    0x100(%rsp),%rdx
   180008045:	00 
   180008046:	48 8b 05 43 72 00 00 	mov    0x7243(%rip),%rax        # 0x18000f290
   18000804d:	48 8b 08             	mov    (%rax),%rcx
   180008050:	e8 33 55 00 00       	call   0x18000d588
   180008055:	48 89 84 24 08 01 00 	mov    %rax,0x108(%rsp)
   18000805c:	00 
   18000805d:	48 8b 8c 24 08 01 00 	mov    0x108(%rsp),%rcx
   180008064:	00 
   180008065:	e8 26 e8 ff ff       	call   0x180006890
   18000806a:	83 f8 02             	cmp    $0x2,%eax
   18000806d:	74 14                	je     0x180008083
   18000806f:	48 8b 94 24 b8 00 00 	mov    0xb8(%rsp),%rdx
   180008076:	00 
   180008077:	48 8d 0d 5a c4 00 00 	lea    0xc45a(%rip),%rcx        # 0x1800144d8
   18000807e:	e8 93 54 00 00       	call   0x18000d516
   180008083:	48 8b 8c 24 08 01 00 	mov    0x108(%rsp),%rcx
   18000808a:	00 
   18000808b:	e8 88 55 00 00       	call   0x18000d618
   180008090:	48 89 84 24 c0 00 00 	mov    %rax,0xc0(%rsp)
   180008097:	00 
   180008098:	c7 44 24 44 00 00 00 	movl   $0x0,0x44(%rsp)
   18000809f:	00 
   1800080a0:	eb 0a                	jmp    0x1800080ac
   1800080a2:	8b 44 24 44          	mov    0x44(%rsp),%eax
   1800080a6:	ff c0                	inc    %eax
   1800080a8:	89 44 24 44          	mov    %eax,0x44(%rsp)
   1800080ac:	8b 84 24 8c 00 00 00 	mov    0x8c(%rsp),%eax
   1800080b3:	39 44 24 44          	cmp    %eax,0x44(%rsp)
   1800080b7:	73 2b                	jae    0x1800080e4
   1800080b9:	48 8b 94 24 98 01 00 	mov    0x198(%rsp),%rdx
   1800080c0:	00 
   1800080c1:	48 8b 8c 24 90 01 00 	mov    0x190(%rsp),%rcx
   1800080c8:	00 
   1800080c9:	e8 a2 f8 ff ff       	call   0x180007970
   1800080ce:	4c 8b c0             	mov    %rax,%r8
   1800080d1:	8b 54 24 44          	mov    0x44(%rsp),%edx
   1800080d5:	48 8b 8c 24 c0 00 00 	mov    0xc0(%rsp),%rcx
   1800080dc:	00 
   1800080dd:	e8 1e 04 00 00       	call   0x180008500
   1800080e2:	eb be                	jmp    0x1800080a2
   1800080e4:	48 8b 8c 24 b8 00 00 	mov    0xb8(%rsp),%rcx
   1800080eb:	00 
   1800080ec:	e8 e9 53 00 00       	call   0x18000d4da
   1800080f1:	48 8b 84 24 c0 00 00 	mov    0xc0(%rsp),%rax
   1800080f8:	00 
   1800080f9:	e9 0f 02 00 00       	jmp    0x18000830d
   1800080fe:	e9 0a 02 00 00       	jmp    0x18000830d
   180008103:	48 c7 44 24 68 04 00 	movq   $0x4,0x68(%rsp)
   18000810a:	00 00 
   18000810c:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180008113:	00 
   180008114:	e8 67 ec ff ff       	call   0x180006d80
   180008119:	89 84 24 90 00 00 00 	mov    %eax,0x90(%rsp)
   180008120:	48 8b 8c 24 98 01 00 	mov    0x198(%rsp),%rcx
   180008127:	00 
   180008128:	e8 13 ed ff ff       	call   0x180006e40
   18000812d:	48 89 84 24 c8 00 00 	mov    %rax,0xc8(%rsp)
   180008134:	00 
   180008135:	48 8b 8c 24 c8 00 00 	mov    0xc8(%rsp),%rcx
   18000813c:	00 
   18000813d:	e8 28 54 00 00       	call   0x18000d56a
   180008142:	48 89 84 24 10 01 00 	mov    %rax,0x110(%rsp)
   180008149:	00 
   18000814a:	48 8b 94 24 10 01 00 	mov    0x110(%rsp),%rdx
   180008151:	00 
   180008152:	48 8b 05 37 71 00 00 	mov    0x7137(%rip),%rax        # 0x18000f290
   180008159:	48 8b 08             	mov    (%rax),%rcx
   18000815c:	e8 21 54 00 00       	call   0x18000d582
   180008161:	85 c0                	test   %eax,%eax
   180008163:	74 4e                	je     0x1800081b3
   180008165:	48 8b 94 24 10 01 00 	mov    0x110(%rsp),%rdx
   18000816c:	00 
   18000816d:	48 8b 05 1c 71 00 00 	mov    0x711c(%rip),%rax        # 0x18000f290
   180008174:	48 8b 08             	mov    (%rax),%rcx
   180008177:	e8 0c 54 00 00       	call   0x18000d588
   18000817c:	48 89 44 24 68       	mov    %rax,0x68(%rsp)
   180008181:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180008186:	e8 05 e7 ff ff       	call   0x180006890
   18000818b:	83 f8 02             	cmp    $0x2,%eax
   18000818e:	74 14                	je     0x1800081a4
   180008190:	48 8b 94 24 c8 00 00 	mov    0xc8(%rsp),%rdx
   180008197:	00 
   180008198:	48 8d 0d 61 c3 00 00 	lea    0xc361(%rip),%rcx        # 0x180014500
   18000819f:	e8 72 53 00 00       	call   0x18000d516
   1800081a4:	8b 84 24 90 00 00 00 	mov    0x90(%rsp),%eax
   1800081ab:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   1800081b0:	48 89 01             	mov    %rax,(%rcx)
   1800081b3:	48 8b 8c 24 c8 00 00 	mov    0xc8(%rsp),%rcx
   1800081ba:	00 
   1800081bb:	e8 1a 53 00 00       	call   0x18000d4da
   1800081c0:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   1800081c5:	e9 43 01 00 00       	jmp    0x18000830d
   1800081ca:	e9 3e 01 00 00       	jmp    0x18000830d
   1800081cf:	48 8b 94 24 98 01 00 	mov    0x198(%rsp),%rdx
   1800081d6:	00 
   1800081d7:	48 8b 8c 24 90 01 00 	mov    0x190(%rsp),%rcx
   1800081de:	00 
   1800081df:	e8 8c f7 ff ff       	call   0x180007970
   1800081e4:	48 89 84 24 18 01 00 	mov    %rax,0x118(%rsp)
   1800081eb:	00 
   1800081ec:	48 8b 94 24 98 01 00 	mov    0x198(%rsp),%rdx
   1800081f3:	00 
   1800081f4:	48 8b 8c 24 90 01 00 	mov    0x190(%rsp),%rcx
   1800081fb:	00 
   1800081fc:	e8 6f f7 ff ff       	call   0x180007970
   180008201:	48 89 84 24 20 01 00 	mov    %rax,0x120(%rsp)
   180008208:	00 
   180008209:	48 8b 94 24 20 01 00 	mov    0x120(%rsp),%rdx
   180008210:	00 
   180008211:	48 8b 8c 24 18 01 00 	mov    0x118(%rsp),%rcx
   180008218:	00 
   180008219:	e8 f4 53 00 00       	call   0x18000d612
   18000821e:	48 89 84 24 60 01 00 	mov    %rax,0x160(%rsp)
   180008225:	00 
   180008226:	48 8b 94 24 18 01 00 	mov    0x118(%rsp),%rdx
   18000822d:	00 
   18000822e:	48 8b 8c 24 90 01 00 	mov    0x190(%rsp),%rcx
   180008235:	00 
   180008236:	e8 25 03 00 00       	call   0x180008560
   18000823b:	48 8b 94 24 20 01 00 	mov    0x120(%rsp),%rdx
   180008242:	00 
   180008243:	48 8b 8c 24 90 01 00 	mov    0x190(%rsp),%rcx
   18000824a:	00 
   18000824b:	e8 10 03 00 00       	call   0x180008560
   180008250:	48 8b 84 24 60 01 00 	mov    0x160(%rsp),%rax
   180008257:	00 
   180008258:	e9 b0 00 00 00       	jmp    0x18000830d
   18000825d:	e9 ab 00 00 00       	jmp    0x18000830d
   180008262:	48 8b 94 24 98 01 00 	mov    0x198(%rsp),%rdx
   180008269:	00 
   18000826a:	48 8b 8c 24 90 01 00 	mov    0x190(%rsp),%rcx
   180008271:	00 
   180008272:	e8 f9 f6 ff ff       	call   0x180007970
   180008277:	48 89 84 24 28 01 00 	mov    %rax,0x128(%rsp)
   18000827e:	00 
   18000827f:	48 8b 94 24 98 01 00 	mov    0x198(%rsp),%rdx
   180008286:	00 
   180008287:	48 8b 8c 24 90 01 00 	mov    0x190(%rsp),%rcx
   18000828e:	00 
   18000828f:	e8 dc f6 ff ff       	call   0x180007970
   180008294:	48 89 84 24 30 01 00 	mov    %rax,0x130(%rsp)
   18000829b:	00 
   18000829c:	48 8b 94 24 30 01 00 	mov    0x130(%rsp),%rdx
   1800082a3:	00 
   1800082a4:	48 8b 8c 24 28 01 00 	mov    0x128(%rsp),%rcx
   1800082ab:	00 
   1800082ac:	e8 55 53 00 00       	call   0x18000d606
   1800082b1:	48 89 84 24 68 01 00 	mov    %rax,0x168(%rsp)
   1800082b8:	00 
   1800082b9:	48 8b 94 24 28 01 00 	mov    0x128(%rsp),%rdx
   1800082c0:	00 
   1800082c1:	48 8b 8c 24 90 01 00 	mov    0x190(%rsp),%rcx
   1800082c8:	00 
   1800082c9:	e8 92 02 00 00       	call   0x180008560
   1800082ce:	48 8b 94 24 30 01 00 	mov    0x130(%rsp),%rdx
   1800082d5:	00 
   1800082d6:	48 8b 8c 24 90 01 00 	mov    0x190(%rsp),%rcx
   1800082dd:	00 
   1800082de:	e8 7d 02 00 00       	call   0x180008560
   1800082e3:	48 8b 84 24 68 01 00 	mov    0x168(%rsp),%rax
   1800082ea:	00 
   1800082eb:	eb 20                	jmp    0x18000830d
   1800082ed:	eb 1e                	jmp    0x18000830d
   1800082ef:	e8 5e 52 00 00       	call   0x18000d552
   1800082f4:	48 89 84 24 70 01 00 	mov    %rax,0x170(%rsp)
   1800082fb:	00 
   1800082fc:	48 8b 84 24 70 01 00 	mov    0x170(%rsp),%rax
   180008303:	00 
   180008304:	eb 07                	jmp    0x18000830d
   180008306:	eb 05                	jmp    0x18000830d
   180008308:	b8 04 00 00 00       	mov    $0x4,%eax
   18000830d:	48 81 c4 88 01 00 00 	add    $0x188,%rsp
   180008314:	c3                   	ret
   180008315:	0f 1f 00             	nopl   (%rax)
   180008318:	65 7b 00             	gs jnp 0x18000831b
   18000831b:	00 03                	add    %al,(%rbx)
   18000831d:	81 00 00 08 83 00    	addl   $0x830800,(%rax)
   180008323:	00 14 7a             	add    %dl,(%rdx,%rdi,2)
   180008326:	00 00                	add    %al,(%rax)
   180008328:	cb                   	lret
   180008329:	7a 00                	jp     0x18000832b
   18000832b:	00 e2                	add    %ah,%dl
   18000832d:	7c 00                	jl     0x18000832f
   18000832f:	00 08                	add    %cl,(%rax)
   180008331:	83 00 00             	addl   $0x0,(%rax)
   180008334:	ef                   	out    %eax,(%dx)
   180008335:	82                   	(bad)
   180008336:	00 00                	add    %al,(%rax)
   180008338:	c1 7f 00 00          	sarl   $0x0,0x0(%rdi)
   18000833c:	56                   	push   %rsi
   18000833d:	7e 00                	jle    0x18000833f
   18000833f:	00 08                	add    %cl,(%rax)
   180008341:	83 00 00             	addl   $0x0,(%rax)
   180008344:	08 83 00 00 08 83    	or     %al,-0x7cf80000(%rbx)
   18000834a:	00 00                	add    %al,(%rax)
   18000834c:	62 82                	(bad)
   18000834e:	00 00                	add    %al,(%rax)
   180008350:	cf                   	iret
   180008351:	81 00 00 08 83 00    	addl   $0x830800,(%rax)
   180008357:	00 c6                	add    %al,%dh
   180008359:	79 00                	jns    0x18000835b
   18000835b:	00 d7                	add    %dl,%bh
   18000835d:	79 00                	jns    0x18000835f
   18000835f:	00 d0                	add    %dl,%al
   180008361:	79 00                	jns    0x180008363
   180008363:	00 c9                	add    %cl,%cl
   180008365:	7d 00                	jge    0x180008367
   180008367:	00 eb                	add    %ch,%bl
   180008369:	79 00                	jns    0x18000836b
   18000836b:	00 e1                	add    %ah,%cl
   18000836d:	79 00                	jns    0x18000836f
   18000836f:	00 08                	add    %cl,(%rax)
   180008371:	83 00 00             	addl   $0x0,(%rax)
   180008374:	08 83 00 00 08 83    	or     %al,-0x7cf80000(%rbx)
   18000837a:	00 00                	add    %al,(%rax)
   18000837c:	08 83 00 00 a2 7f    	or     %al,0x7fa20000(%rbx)
   180008382:	00 00                	add    %al,(%rax)
   180008384:	cc                   	int3
   180008385:	cc                   	int3
   180008386:	cc                   	int3
   180008387:	cc                   	int3
   180008388:	cc                   	int3
   180008389:	cc                   	int3
   18000838a:	cc                   	int3
   18000838b:	cc                   	int3
   18000838c:	cc                   	int3
   18000838d:	cc                   	int3
   18000838e:	cc                   	int3
   18000838f:	cc                   	int3
   180008390:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180008395:	48 83 ec 38          	sub    $0x38,%rsp
   180008399:	48 c7 44 24 28 00 00 	movq   $0x0,0x28(%rsp)
   1800083a0:	00 00 
   1800083a2:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   1800083a7:	e8 94 ea ff ff       	call   0x180006e40
   1800083ac:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   1800083b1:	48 83 7c 24 20 00    	cmpq   $0x0,0x20(%rsp)
   1800083b7:	74 2e                	je     0x1800083e7
   1800083b9:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800083be:	e8 b9 61 00 00       	call   0x18000e57c
   1800083c3:	4c 8b 05 7e c2 00 00 	mov    0xc27e(%rip),%r8        # 0x180014648
   1800083ca:	8b d0                	mov    %eax,%edx
   1800083cc:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800083d1:	e8 72 52 00 00       	call   0x18000d648
   1800083d6:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   1800083db:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800083e0:	e8 f5 50 00 00       	call   0x18000d4da
   1800083e5:	eb 11                	jmp    0x1800083f8
   1800083e7:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   1800083ec:	e8 8f e9 ff ff       	call   0x180006d80
   1800083f1:	8b c0                	mov    %eax,%eax
   1800083f3:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   1800083f8:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   1800083fd:	48 83 c4 38          	add    $0x38,%rsp
   180008401:	c3                   	ret
   180008402:	cc                   	int3
   180008403:	cc                   	int3
   180008404:	cc                   	int3
   180008405:	cc                   	int3
   180008406:	cc                   	int3
   180008407:	cc                   	int3
   180008408:	cc                   	int3
   180008409:	cc                   	int3
   18000840a:	cc                   	int3
   18000840b:	cc                   	int3
   18000840c:	cc                   	int3
   18000840d:	cc                   	int3
   18000840e:	cc                   	int3
   18000840f:	cc                   	int3
   180008410:	48 83 ec 28          	sub    $0x28,%rsp
   180008414:	83 3d 31 c3 00 00 00 	cmpl   $0x0,0xc331(%rip)        # 0x18001474c
   18000841b:	74 1d                	je     0x18000843a
   18000841d:	8b 05 29 c3 00 00    	mov    0xc329(%rip),%eax        # 0x18001474c
   180008423:	48 8d 0d 26 bf 00 00 	lea    0xbf26(%rip),%rcx        # 0x180014350
   18000842a:	48 8b 14 c1          	mov    (%rcx,%rax,8),%rdx
   18000842e:	48 8d 0d f3 c0 00 00 	lea    0xc0f3(%rip),%rcx        # 0x180014528
   180008435:	e8 dc 50 00 00       	call   0x18000d516
   18000843a:	48 83 c4 28          	add    $0x28,%rsp
   18000843e:	c3                   	ret
   18000843f:	cc                   	int3
   180008440:	cc                   	int3
   180008441:	cc                   	int3
   180008442:	cc                   	int3
   180008443:	cc                   	int3
   180008444:	cc                   	int3
   180008445:	cc                   	int3
   180008446:	cc                   	int3
   180008447:	cc                   	int3
   180008448:	cc                   	int3
   180008449:	cc                   	int3
   18000844a:	cc                   	int3
   18000844b:	cc                   	int3
   18000844c:	cc                   	int3
   18000844d:	cc                   	int3
   18000844e:	cc                   	int3
   18000844f:	cc                   	int3
   180008450:	48 83 ec 38          	sub    $0x38,%rsp
   180008454:	48 c7 44 24 20 00 00 	movq   $0x0,0x20(%rsp)
   18000845b:	00 00 
   18000845d:	45 33 c9             	xor    %r9d,%r9d
   180008460:	45 33 c0             	xor    %r8d,%r8d
   180008463:	33 d2                	xor    %edx,%edx
   180008465:	b9 08 00 00 00       	mov    $0x8,%ecx
   18000846a:	e8 df 51 00 00       	call   0x18000d64e
   18000846f:	48 83 c4 38          	add    $0x38,%rsp
   180008473:	c3                   	ret
   180008474:	cc                   	int3
   180008475:	cc                   	int3
   180008476:	cc                   	int3
   180008477:	cc                   	int3
   180008478:	cc                   	int3
   180008479:	cc                   	int3
   18000847a:	cc                   	int3
   18000847b:	cc                   	int3
   18000847c:	cc                   	int3
   18000847d:	cc                   	int3
   18000847e:	cc                   	int3
   18000847f:	cc                   	int3
   180008480:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180008485:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000848a:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
   18000848f:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180008494:	48 89 48 10          	mov    %rcx,0x10(%rax)
   180008498:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   18000849d:	c3                   	ret
   18000849e:	cc                   	int3
   18000849f:	cc                   	int3
   1800084a0:	cc                   	int3
   1800084a1:	cc                   	int3
   1800084a2:	cc                   	int3
   1800084a3:	cc                   	int3
   1800084a4:	cc                   	int3
   1800084a5:	cc                   	int3
   1800084a6:	cc                   	int3
   1800084a7:	cc                   	int3
   1800084a8:	cc                   	int3
   1800084a9:	cc                   	int3
   1800084aa:	cc                   	int3
   1800084ab:	cc                   	int3
   1800084ac:	cc                   	int3
   1800084ad:	cc                   	int3
   1800084ae:	cc                   	int3
   1800084af:	cc                   	int3
   1800084b0:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800084b5:	48 83 ec 38          	sub    $0x38,%rsp
   1800084b9:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   1800084be:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   1800084c3:	ba 00 60 00 00       	mov    $0x6000,%edx
   1800084c8:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   1800084cd:	e8 6e e4 ff ff       	call   0x180006940
   1800084d2:	48 85 c0             	test   %rax,%rax
   1800084d5:	74 0d                	je     0x1800084e4
   1800084d7:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800084dc:	48 83 c0 10          	add    $0x10,%rax
   1800084e0:	eb 0b                	jmp    0x1800084ed
   1800084e2:	eb 09                	jmp    0x1800084ed
   1800084e4:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800084e9:	48 8b 40 18          	mov    0x18(%rax),%rax
   1800084ed:	48 83 c4 38          	add    $0x38,%rsp
   1800084f1:	c3                   	ret
   1800084f2:	cc                   	int3
   1800084f3:	cc                   	int3
   1800084f4:	cc                   	int3
   1800084f5:	cc                   	int3
   1800084f6:	cc                   	int3
   1800084f7:	cc                   	int3
   1800084f8:	cc                   	int3
   1800084f9:	cc                   	int3
   1800084fa:	cc                   	int3
   1800084fb:	cc                   	int3
   1800084fc:	cc                   	int3
   1800084fd:	cc                   	int3
   1800084fe:	cc                   	int3
   1800084ff:	cc                   	int3
   180008500:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   180008505:	89 54 24 10          	mov    %edx,0x10(%rsp)
   180008509:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000850e:	48 83 ec 38          	sub    $0x38,%rsp
   180008512:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180008517:	e8 94 ff ff ff       	call   0x1800084b0
   18000851c:	48 63 4c 24 48       	movslq 0x48(%rsp),%rcx
   180008521:	48 8d 04 c8          	lea    (%rax,%rcx,8),%rax
   180008525:	c7 44 24 20 89 00 00 	movl   $0x89,0x20(%rsp)
   18000852c:	00 
   18000852d:	4c 8d 0d c4 be 00 00 	lea    0xbec4(%rip),%r9        # 0x1800143f8
   180008534:	4c 8b 44 24 50       	mov    0x50(%rsp),%r8
   180008539:	48 8b d0             	mov    %rax,%rdx
   18000853c:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180008541:	e8 3a e5 ff ff       	call   0x180006a80
   180008546:	48 83 c4 38          	add    $0x38,%rsp
   18000854a:	c3                   	ret
   18000854b:	cc                   	int3
   18000854c:	cc                   	int3
   18000854d:	cc                   	int3
   18000854e:	cc                   	int3
   18000854f:	cc                   	int3
   180008550:	cc                   	int3
   180008551:	cc                   	int3
   180008552:	cc                   	int3
   180008553:	cc                   	int3
   180008554:	cc                   	int3
   180008555:	cc                   	int3
   180008556:	cc                   	int3
   180008557:	cc                   	int3
   180008558:	cc                   	int3
   180008559:	cc                   	int3
   18000855a:	cc                   	int3
   18000855b:	cc                   	int3
   18000855c:	cc                   	int3
   18000855d:	cc                   	int3
   18000855e:	cc                   	int3
   18000855f:	cc                   	int3
   180008560:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180008565:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000856a:	48 83 ec 28          	sub    $0x28,%rsp
   18000856e:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   180008573:	e8 88 e2 ff ff       	call   0x180006800
   180008578:	0f b6 c0             	movzbl %al,%eax
   18000857b:	85 c0                	test   %eax,%eax
   18000857d:	75 12                	jne    0x180008591
   18000857f:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   180008584:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   180008589:	48 8b 08             	mov    (%rax),%rcx
   18000858c:	e8 93 50 00 00       	call   0x18000d624
   180008591:	48 83 c4 28          	add    $0x28,%rsp
   180008595:	c3                   	ret
   180008596:	cc                   	int3
   180008597:	cc                   	int3
   180008598:	cc                   	int3
   180008599:	cc                   	int3
   18000859a:	cc                   	int3
   18000859b:	cc                   	int3
   18000859c:	cc                   	int3
   18000859d:	cc                   	int3
   18000859e:	cc                   	int3
   18000859f:	cc                   	int3
   1800085a0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   1800085a5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800085aa:	56                   	push   %rsi
   1800085ab:	57                   	push   %rdi
   1800085ac:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   1800085b1:	48 8d 78 20          	lea    0x20(%rax),%rdi
   1800085b5:	48 8b 74 24 20       	mov    0x20(%rsp),%rsi
   1800085ba:	b9 10 00 00 00       	mov    $0x10,%ecx
   1800085bf:	f3 a4                	rep movsb %ds:(%rsi),%es:(%rdi)
   1800085c1:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   1800085c6:	48 8b 00             	mov    (%rax),%rax
   1800085c9:	48 25 ff 7f 00 00    	and    $0x7fff,%rax
   1800085cf:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800085d4:	48 63 09             	movslq (%rcx),%rcx
   1800085d7:	48 ba ff ff ff ff ff 	movabs $0x1ffffffffffff,%rdx
   1800085de:	ff 01 00 
   1800085e1:	48 23 ca             	and    %rdx,%rcx
   1800085e4:	48 c1 e1 0f          	shl    $0xf,%rcx
   1800085e8:	48 0b c1             	or     %rcx,%rax
   1800085eb:	48 8b 4c 24 18       	mov    0x18(%rsp),%rcx
   1800085f0:	48 89 01             	mov    %rax,(%rcx)
   1800085f3:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   1800085f8:	5f                   	pop    %rdi
   1800085f9:	5e                   	pop    %rsi
   1800085fa:	c3                   	ret
   1800085fb:	cc                   	int3
   1800085fc:	cc                   	int3
   1800085fd:	cc                   	int3
   1800085fe:	cc                   	int3
   1800085ff:	cc                   	int3
   180008600:	cc                   	int3
   180008601:	cc                   	int3
   180008602:	cc                   	int3
   180008603:	cc                   	int3
   180008604:	cc                   	int3
   180008605:	cc                   	int3
   180008606:	cc                   	int3
   180008607:	cc                   	int3
   180008608:	cc                   	int3
   180008609:	cc                   	int3
   18000860a:	cc                   	int3
   18000860b:	cc                   	int3
   18000860c:	cc                   	int3
   18000860d:	cc                   	int3
   18000860e:	cc                   	int3
   18000860f:	cc                   	int3
   180008610:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180008615:	48 83 ec 18          	sub    $0x18,%rsp
   180008619:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000861e:	8b 40 08             	mov    0x8(%rax),%eax
   180008621:	89 04 24             	mov    %eax,(%rsp)
   180008624:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180008629:	8b 40 08             	mov    0x8(%rax),%eax
   18000862c:	ff c0                	inc    %eax
   18000862e:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180008633:	89 41 08             	mov    %eax,0x8(%rcx)
   180008636:	8b 04 24             	mov    (%rsp),%eax
   180008639:	48 83 c4 18          	add    $0x18,%rsp
   18000863d:	c3                   	ret
   18000863e:	cc                   	int3
   18000863f:	cc                   	int3
   180008640:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   180008644:	8b 44 24 08          	mov    0x8(%rsp),%eax
   180008648:	ff c8                	dec    %eax
   18000864a:	33 d2                	xor    %edx,%edx
   18000864c:	b9 03 00 00 00       	mov    $0x3,%ecx
   180008651:	f7 f1                	div    %ecx
   180008653:	8d 04 85 04 00 00 00 	lea    0x4(,%rax,4),%eax
   18000865a:	c3                   	ret
   18000865b:	cc                   	int3
   18000865c:	cc                   	int3
   18000865d:	cc                   	int3
   18000865e:	cc                   	int3
   18000865f:	cc                   	int3
   180008660:	cc                   	int3
   180008661:	cc                   	int3
   180008662:	cc                   	int3
   180008663:	cc                   	int3
   180008664:	cc                   	int3
   180008665:	cc                   	int3
   180008666:	cc                   	int3
   180008667:	cc                   	int3
   180008668:	cc                   	int3
   180008669:	cc                   	int3
   18000866a:	cc                   	int3
   18000866b:	cc                   	int3
   18000866c:	cc                   	int3
   18000866d:	cc                   	int3
   18000866e:	cc                   	int3
   18000866f:	cc                   	int3
   180008670:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   180008674:	33 d2                	xor    %edx,%edx
   180008676:	8b 44 24 08          	mov    0x8(%rsp),%eax
   18000867a:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000867f:	f7 f1                	div    %ecx
   180008681:	6b c0 03             	imul   $0x3,%eax,%eax
   180008684:	c3                   	ret
   180008685:	cc                   	int3
   180008686:	cc                   	int3
   180008687:	cc                   	int3
   180008688:	cc                   	int3
   180008689:	cc                   	int3
   18000868a:	cc                   	int3
   18000868b:	cc                   	int3
   18000868c:	cc                   	int3
   18000868d:	cc                   	int3
   18000868e:	cc                   	int3
   18000868f:	cc                   	int3
   180008690:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   180008695:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000869a:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000869f:	48 83 ec 28          	sub    $0x28,%rsp
   1800086a3:	33 d2                	xor    %edx,%edx
   1800086a5:	8b 44 24 40          	mov    0x40(%rsp),%eax
   1800086a9:	b9 03 00 00 00       	mov    $0x3,%ecx
   1800086ae:	f7 f1                	div    %ecx
   1800086b0:	6b c0 03             	imul   $0x3,%eax,%eax
   1800086b3:	89 44 24 10          	mov    %eax,0x10(%rsp)
   1800086b7:	8b 44 24 10          	mov    0x10(%rsp),%eax
   1800086bb:	8b 4c 24 40          	mov    0x40(%rsp),%ecx
   1800086bf:	2b c8                	sub    %eax,%ecx
   1800086c1:	8b c1                	mov    %ecx,%eax
   1800086c3:	b9 03 00 00 00       	mov    $0x3,%ecx
   1800086c8:	2b c8                	sub    %eax,%ecx
   1800086ca:	8b c1                	mov    %ecx,%eax
   1800086cc:	89 44 24 0c          	mov    %eax,0xc(%rsp)
   1800086d0:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%rsp)
   1800086d7:	00 
   1800086d8:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   1800086df:	00 
   1800086e0:	eb 16                	jmp    0x1800086f8
   1800086e2:	8b 44 24 04          	mov    0x4(%rsp),%eax
   1800086e6:	83 c0 03             	add    $0x3,%eax
   1800086e9:	89 44 24 04          	mov    %eax,0x4(%rsp)
   1800086ed:	8b 44 24 08          	mov    0x8(%rsp),%eax
   1800086f1:	83 c0 04             	add    $0x4,%eax
   1800086f4:	89 44 24 08          	mov    %eax,0x8(%rsp)
   1800086f8:	8b 44 24 10          	mov    0x10(%rsp),%eax
   1800086fc:	39 44 24 04          	cmp    %eax,0x4(%rsp)
   180008700:	0f 83 ff 00 00 00    	jae    0x180008805
   180008706:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000870a:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000870f:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   180008713:	88 44 24 02          	mov    %al,0x2(%rsp)
   180008717:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000871b:	ff c0                	inc    %eax
   18000871d:	8b c0                	mov    %eax,%eax
   18000871f:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180008724:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   180008728:	88 44 24 01          	mov    %al,0x1(%rsp)
   18000872c:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180008730:	83 c0 02             	add    $0x2,%eax
   180008733:	8b c0                	mov    %eax,%eax
   180008735:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000873a:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   18000873e:	88 04 24             	mov    %al,(%rsp)
   180008741:	0f b6 44 24 02       	movzbl 0x2(%rsp),%eax
   180008746:	25 fc 00 00 00       	and    $0xfc,%eax
   18000874b:	c1 f8 02             	sar    $0x2,%eax
   18000874e:	48 98                	cltq
   180008750:	48 8d 0d e9 6d 00 00 	lea    0x6de9(%rip),%rcx        # 0x18000f540
   180008757:	8b 54 24 08          	mov    0x8(%rsp),%edx
   18000875b:	4c 8b 44 24 38       	mov    0x38(%rsp),%r8
   180008760:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   180008764:	41 88 04 10          	mov    %al,(%r8,%rdx,1)
   180008768:	0f b6 44 24 02       	movzbl 0x2(%rsp),%eax
   18000876d:	83 e0 03             	and    $0x3,%eax
   180008770:	c1 e0 04             	shl    $0x4,%eax
   180008773:	0f b6 4c 24 01       	movzbl 0x1(%rsp),%ecx
   180008778:	81 e1 f0 00 00 00    	and    $0xf0,%ecx
   18000877e:	c1 f9 04             	sar    $0x4,%ecx
   180008781:	0b c1                	or     %ecx,%eax
   180008783:	48 98                	cltq
   180008785:	48 8d 0d b4 6d 00 00 	lea    0x6db4(%rip),%rcx        # 0x18000f540
   18000878c:	8b 54 24 08          	mov    0x8(%rsp),%edx
   180008790:	ff c2                	inc    %edx
   180008792:	8b d2                	mov    %edx,%edx
   180008794:	4c 8b 44 24 38       	mov    0x38(%rsp),%r8
   180008799:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   18000879d:	41 88 04 10          	mov    %al,(%r8,%rdx,1)
   1800087a1:	0f b6 44 24 01       	movzbl 0x1(%rsp),%eax
   1800087a6:	83 e0 0f             	and    $0xf,%eax
   1800087a9:	c1 e0 02             	shl    $0x2,%eax
   1800087ac:	0f b6 0c 24          	movzbl (%rsp),%ecx
   1800087b0:	81 e1 c0 00 00 00    	and    $0xc0,%ecx
   1800087b6:	c1 f9 06             	sar    $0x6,%ecx
   1800087b9:	0b c1                	or     %ecx,%eax
   1800087bb:	48 98                	cltq
   1800087bd:	48 8d 0d 7c 6d 00 00 	lea    0x6d7c(%rip),%rcx        # 0x18000f540
   1800087c4:	8b 54 24 08          	mov    0x8(%rsp),%edx
   1800087c8:	83 c2 02             	add    $0x2,%edx
   1800087cb:	8b d2                	mov    %edx,%edx
   1800087cd:	4c 8b 44 24 38       	mov    0x38(%rsp),%r8
   1800087d2:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   1800087d6:	41 88 04 10          	mov    %al,(%r8,%rdx,1)
   1800087da:	0f b6 04 24          	movzbl (%rsp),%eax
   1800087de:	83 e0 3f             	and    $0x3f,%eax
   1800087e1:	48 98                	cltq
   1800087e3:	48 8d 0d 56 6d 00 00 	lea    0x6d56(%rip),%rcx        # 0x18000f540
   1800087ea:	8b 54 24 08          	mov    0x8(%rsp),%edx
   1800087ee:	83 c2 03             	add    $0x3,%edx
   1800087f1:	8b d2                	mov    %edx,%edx
   1800087f3:	4c 8b 44 24 38       	mov    0x38(%rsp),%r8
   1800087f8:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   1800087fc:	41 88 04 10          	mov    %al,(%r8,%rdx,1)
   180008800:	e9 dd fe ff ff       	jmp    0x1800086e2
   180008805:	8b 44 24 40          	mov    0x40(%rsp),%eax
   180008809:	39 44 24 04          	cmp    %eax,0x4(%rsp)
   18000880d:	0f 83 3f 01 00 00    	jae    0x180008952
   180008813:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180008817:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000881c:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   180008820:	88 44 24 02          	mov    %al,0x2(%rsp)
   180008824:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180008828:	ff c0                	inc    %eax
   18000882a:	89 44 24 04          	mov    %eax,0x4(%rsp)
   18000882e:	8b 44 24 40          	mov    0x40(%rsp),%eax
   180008832:	39 44 24 04          	cmp    %eax,0x4(%rsp)
   180008836:	73 47                	jae    0x18000887f
   180008838:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000883c:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180008841:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   180008845:	88 44 24 01          	mov    %al,0x1(%rsp)
   180008849:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000884d:	ff c0                	inc    %eax
   18000884f:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180008853:	8b 44 24 40          	mov    0x40(%rsp),%eax
   180008857:	39 44 24 04          	cmp    %eax,0x4(%rsp)
   18000885b:	73 1c                	jae    0x180008879
   18000885d:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180008861:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180008866:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   18000886a:	88 04 24             	mov    %al,(%rsp)
   18000886d:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180008871:	ff c0                	inc    %eax
   180008873:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180008877:	eb 04                	jmp    0x18000887d
   180008879:	c6 04 24 00          	movb   $0x0,(%rsp)
   18000887d:	eb 09                	jmp    0x180008888
   18000887f:	c6 44 24 01 00       	movb   $0x0,0x1(%rsp)
   180008884:	c6 04 24 00          	movb   $0x0,(%rsp)
   180008888:	0f b6 44 24 02       	movzbl 0x2(%rsp),%eax
   18000888d:	25 fc 00 00 00       	and    $0xfc,%eax
   180008892:	c1 f8 02             	sar    $0x2,%eax
   180008895:	48 98                	cltq
   180008897:	48 8d 0d a2 6c 00 00 	lea    0x6ca2(%rip),%rcx        # 0x18000f540
   18000889e:	8b 54 24 08          	mov    0x8(%rsp),%edx
   1800088a2:	4c 8b 44 24 38       	mov    0x38(%rsp),%r8
   1800088a7:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   1800088ab:	41 88 04 10          	mov    %al,(%r8,%rdx,1)
   1800088af:	0f b6 44 24 02       	movzbl 0x2(%rsp),%eax
   1800088b4:	83 e0 03             	and    $0x3,%eax
   1800088b7:	c1 e0 04             	shl    $0x4,%eax
   1800088ba:	0f b6 4c 24 01       	movzbl 0x1(%rsp),%ecx
   1800088bf:	81 e1 f0 00 00 00    	and    $0xf0,%ecx
   1800088c5:	c1 f9 04             	sar    $0x4,%ecx
   1800088c8:	0b c1                	or     %ecx,%eax
   1800088ca:	48 98                	cltq
   1800088cc:	48 8d 0d 6d 6c 00 00 	lea    0x6c6d(%rip),%rcx        # 0x18000f540
   1800088d3:	8b 54 24 08          	mov    0x8(%rsp),%edx
   1800088d7:	ff c2                	inc    %edx
   1800088d9:	8b d2                	mov    %edx,%edx
   1800088db:	4c 8b 44 24 38       	mov    0x38(%rsp),%r8
   1800088e0:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   1800088e4:	41 88 04 10          	mov    %al,(%r8,%rdx,1)
   1800088e8:	0f b6 44 24 01       	movzbl 0x1(%rsp),%eax
   1800088ed:	83 e0 0f             	and    $0xf,%eax
   1800088f0:	c1 e0 02             	shl    $0x2,%eax
   1800088f3:	0f b6 0c 24          	movzbl (%rsp),%ecx
   1800088f7:	81 e1 c0 00 00 00    	and    $0xc0,%ecx
   1800088fd:	c1 f9 06             	sar    $0x6,%ecx
   180008900:	0b c1                	or     %ecx,%eax
   180008902:	48 98                	cltq
   180008904:	48 8d 0d 35 6c 00 00 	lea    0x6c35(%rip),%rcx        # 0x18000f540
   18000890b:	8b 54 24 08          	mov    0x8(%rsp),%edx
   18000890f:	83 c2 02             	add    $0x2,%edx
   180008912:	8b d2                	mov    %edx,%edx
   180008914:	4c 8b 44 24 38       	mov    0x38(%rsp),%r8
   180008919:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   18000891d:	41 88 04 10          	mov    %al,(%r8,%rdx,1)
   180008921:	0f b6 04 24          	movzbl (%rsp),%eax
   180008925:	83 e0 3f             	and    $0x3f,%eax
   180008928:	48 98                	cltq
   18000892a:	48 8d 0d 0f 6c 00 00 	lea    0x6c0f(%rip),%rcx        # 0x18000f540
   180008931:	8b 54 24 08          	mov    0x8(%rsp),%edx
   180008935:	83 c2 03             	add    $0x3,%edx
   180008938:	8b d2                	mov    %edx,%edx
   18000893a:	4c 8b 44 24 38       	mov    0x38(%rsp),%r8
   18000893f:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   180008943:	41 88 04 10          	mov    %al,(%r8,%rdx,1)
   180008947:	8b 44 24 08          	mov    0x8(%rsp),%eax
   18000894b:	83 c0 04             	add    $0x4,%eax
   18000894e:	89 44 24 08          	mov    %eax,0x8(%rsp)
   180008952:	83 7c 24 0c 02       	cmpl   $0x2,0xc(%rsp)
   180008957:	77 2c                	ja     0x180008985
   180008959:	eb 0a                	jmp    0x180008965
   18000895b:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   18000895f:	ff c8                	dec    %eax
   180008961:	89 44 24 0c          	mov    %eax,0xc(%rsp)
   180008965:	83 7c 24 0c 00       	cmpl   $0x0,0xc(%rsp)
   18000896a:	74 19                	je     0x180008985
   18000896c:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   180008970:	8b 4c 24 08          	mov    0x8(%rsp),%ecx
   180008974:	2b c8                	sub    %eax,%ecx
   180008976:	8b c1                	mov    %ecx,%eax
   180008978:	8b c0                	mov    %eax,%eax
   18000897a:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   18000897f:	c6 04 01 3d          	movb   $0x3d,(%rcx,%rax,1)
   180008983:	eb d6                	jmp    0x18000895b
   180008985:	8b 44 24 08          	mov    0x8(%rsp),%eax
   180008989:	48 83 c4 28          	add    $0x28,%rsp
   18000898d:	c3                   	ret
   18000898e:	cc                   	int3
   18000898f:	cc                   	int3
   180008990:	cc                   	int3
   180008991:	cc                   	int3
   180008992:	cc                   	int3
   180008993:	cc                   	int3
   180008994:	cc                   	int3
   180008995:	cc                   	int3
   180008996:	cc                   	int3
   180008997:	cc                   	int3
   180008998:	cc                   	int3
   180008999:	cc                   	int3
   18000899a:	cc                   	int3
   18000899b:	cc                   	int3
   18000899c:	cc                   	int3
   18000899d:	cc                   	int3
   18000899e:	cc                   	int3
   18000899f:	cc                   	int3
   1800089a0:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   1800089a5:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   1800089aa:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800089af:	48 83 ec 18          	sub    $0x18,%rsp
   1800089b3:	33 d2                	xor    %edx,%edx
   1800089b5:	8b 44 24 30          	mov    0x30(%rsp),%eax
   1800089b9:	b9 04 00 00 00       	mov    $0x4,%ecx
   1800089be:	f7 f1                	div    %ecx
   1800089c0:	c1 e0 02             	shl    $0x2,%eax
   1800089c3:	89 44 24 30          	mov    %eax,0x30(%rsp)
   1800089c7:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   1800089ce:	00 
   1800089cf:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   1800089d6:	eb 14                	jmp    0x1800089ec
   1800089d8:	8b 04 24             	mov    (%rsp),%eax
   1800089db:	83 c0 04             	add    $0x4,%eax
   1800089de:	89 04 24             	mov    %eax,(%rsp)
   1800089e1:	8b 44 24 04          	mov    0x4(%rsp),%eax
   1800089e5:	83 c0 03             	add    $0x3,%eax
   1800089e8:	89 44 24 04          	mov    %eax,0x4(%rsp)
   1800089ec:	8b 44 24 30          	mov    0x30(%rsp),%eax
   1800089f0:	39 04 24             	cmp    %eax,(%rsp)
   1800089f3:	0f 83 e4 00 00 00    	jae    0x180008add
   1800089f9:	8b 04 24             	mov    (%rsp),%eax
   1800089fc:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180008a01:	0f be 04 01          	movsbl (%rcx,%rax,1),%eax
   180008a05:	8b c0                	mov    %eax,%eax
   180008a07:	48 8d 0d 82 6b 00 00 	lea    0x6b82(%rip),%rcx        # 0x18000f590
   180008a0e:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   180008a11:	89 44 24 08          	mov    %eax,0x8(%rsp)
   180008a15:	8b 04 24             	mov    (%rsp),%eax
   180008a18:	ff c0                	inc    %eax
   180008a1a:	8b c0                	mov    %eax,%eax
   180008a1c:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180008a21:	0f be 04 01          	movsbl (%rcx,%rax,1),%eax
   180008a25:	8b c0                	mov    %eax,%eax
   180008a27:	48 8d 0d 62 6b 00 00 	lea    0x6b62(%rip),%rcx        # 0x18000f590
   180008a2e:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   180008a31:	89 44 24 0c          	mov    %eax,0xc(%rsp)
   180008a35:	8b 44 24 08          	mov    0x8(%rsp),%eax
   180008a39:	c1 e0 02             	shl    $0x2,%eax
   180008a3c:	8b 4c 24 0c          	mov    0xc(%rsp),%ecx
   180008a40:	c1 e9 04             	shr    $0x4,%ecx
   180008a43:	0b c1                	or     %ecx,%eax
   180008a45:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180008a49:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180008a4e:	88 04 0a             	mov    %al,(%rdx,%rcx,1)
   180008a51:	8b 04 24             	mov    (%rsp),%eax
   180008a54:	83 c0 02             	add    $0x2,%eax
   180008a57:	8b c0                	mov    %eax,%eax
   180008a59:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180008a5e:	0f be 04 01          	movsbl (%rcx,%rax,1),%eax
   180008a62:	8b c0                	mov    %eax,%eax
   180008a64:	48 8d 0d 25 6b 00 00 	lea    0x6b25(%rip),%rcx        # 0x18000f590
   180008a6b:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   180008a6e:	89 44 24 08          	mov    %eax,0x8(%rsp)
   180008a72:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   180008a76:	83 e0 0f             	and    $0xf,%eax
   180008a79:	c1 e0 04             	shl    $0x4,%eax
   180008a7c:	8b 4c 24 08          	mov    0x8(%rsp),%ecx
   180008a80:	83 e1 3c             	and    $0x3c,%ecx
   180008a83:	c1 e9 02             	shr    $0x2,%ecx
   180008a86:	0b c1                	or     %ecx,%eax
   180008a88:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180008a8c:	ff c1                	inc    %ecx
   180008a8e:	8b c9                	mov    %ecx,%ecx
   180008a90:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180008a95:	88 04 0a             	mov    %al,(%rdx,%rcx,1)
   180008a98:	8b 04 24             	mov    (%rsp),%eax
   180008a9b:	83 c0 03             	add    $0x3,%eax
   180008a9e:	8b c0                	mov    %eax,%eax
   180008aa0:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180008aa5:	0f be 04 01          	movsbl (%rcx,%rax,1),%eax
   180008aa9:	8b c0                	mov    %eax,%eax
   180008aab:	48 8d 0d de 6a 00 00 	lea    0x6ade(%rip),%rcx        # 0x18000f590
   180008ab2:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   180008ab5:	89 44 24 0c          	mov    %eax,0xc(%rsp)
   180008ab9:	8b 44 24 08          	mov    0x8(%rsp),%eax
   180008abd:	83 e0 03             	and    $0x3,%eax
   180008ac0:	c1 e0 06             	shl    $0x6,%eax
   180008ac3:	0b 44 24 0c          	or     0xc(%rsp),%eax
   180008ac7:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180008acb:	83 c1 02             	add    $0x2,%ecx
   180008ace:	8b c9                	mov    %ecx,%ecx
   180008ad0:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180008ad5:	88 04 0a             	mov    %al,(%rdx,%rcx,1)
   180008ad8:	e9 fb fe ff ff       	jmp    0x1800089d8
   180008add:	8b 04 24             	mov    (%rsp),%eax
   180008ae0:	ff c8                	dec    %eax
   180008ae2:	89 04 24             	mov    %eax,(%rsp)
   180008ae5:	8b 04 24             	mov    (%rsp),%eax
   180008ae8:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180008aed:	0f be 04 01          	movsbl (%rcx,%rax,1),%eax
   180008af1:	83 f8 3d             	cmp    $0x3d,%eax
   180008af4:	75 0c                	jne    0x180008b02
   180008af6:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180008afa:	ff c8                	dec    %eax
   180008afc:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180008b00:	eb db                	jmp    0x180008add
   180008b02:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180008b06:	48 83 c4 18          	add    $0x18,%rsp
   180008b0a:	c3                   	ret
   180008b0b:	cc                   	int3
   180008b0c:	cc                   	int3
   180008b0d:	cc                   	int3
   180008b0e:	cc                   	int3
   180008b0f:	cc                   	int3
   180008b10:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   180008b15:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180008b1a:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180008b1f:	48 83 ec 48          	sub    $0x48,%rsp
   180008b23:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180008b28:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   180008b2d:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180008b32:	48 83 c0 48          	add    $0x48,%rax
   180008b36:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180008b3b:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   180008b42:	00 
   180008b43:	eb 0a                	jmp    0x180008b4f
   180008b45:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180008b49:	ff c0                	inc    %eax
   180008b4b:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180008b4f:	83 7c 24 04 04       	cmpl   $0x4,0x4(%rsp)
   180008b54:	7d 63                	jge    0x180008bb9
   180008b56:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%rsp)
   180008b5d:	00 
   180008b5e:	eb 0a                	jmp    0x180008b6a
   180008b60:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   180008b64:	ff c0                	inc    %eax
   180008b66:	89 44 24 0c          	mov    %eax,0xc(%rsp)
   180008b6a:	81 7c 24 0c 00 01 00 	cmpl   $0x100,0xc(%rsp)
   180008b71:	00 
   180008b72:	7d 43                	jge    0x180008bb7
   180008b74:	48 63 44 24 04       	movslq 0x4(%rsp),%rax
   180008b79:	48 69 c0 00 04 00 00 	imul   $0x400,%rax,%rax
   180008b80:	48 8d 0d 49 6c 00 00 	lea    0x6c49(%rip),%rcx        # 0x18000f7d0
   180008b87:	48 03 c8             	add    %rax,%rcx
   180008b8a:	48 8b c1             	mov    %rcx,%rax
   180008b8d:	48 63 4c 24 0c       	movslq 0xc(%rsp),%rcx
   180008b92:	48 63 54 24 04       	movslq 0x4(%rsp),%rdx
   180008b97:	48 69 d2 00 04 00 00 	imul   $0x400,%rdx,%rdx
   180008b9e:	4c 8b 44 24 28       	mov    0x28(%rsp),%r8
   180008ba3:	4c 03 c2             	add    %rdx,%r8
   180008ba6:	49 8b d0             	mov    %r8,%rdx
   180008ba9:	4c 63 44 24 0c       	movslq 0xc(%rsp),%r8
   180008bae:	8b 04 88             	mov    (%rax,%rcx,4),%eax
   180008bb1:	42 89 04 82          	mov    %eax,(%rdx,%r8,4)
   180008bb5:	eb a9                	jmp    0x180008b60
   180008bb7:	eb 8c                	jmp    0x180008b45
   180008bb9:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%rsp)
   180008bc0:	00 
   180008bc1:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   180008bc8:	00 
   180008bc9:	eb 0a                	jmp    0x180008bd5
   180008bcb:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180008bcf:	ff c0                	inc    %eax
   180008bd1:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180008bd5:	83 7c 24 04 12       	cmpl   $0x12,0x4(%rsp)
   180008bda:	0f 8d 83 00 00 00    	jge    0x180008c63
   180008be0:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%rsp)
   180008be7:	00 
   180008be8:	c7 44 24 38 00 00 00 	movl   $0x0,0x38(%rsp)
   180008bef:	00 
   180008bf0:	eb 0a                	jmp    0x180008bfc
   180008bf2:	8b 44 24 38          	mov    0x38(%rsp),%eax
   180008bf6:	ff c0                	inc    %eax
   180008bf8:	89 44 24 38          	mov    %eax,0x38(%rsp)
   180008bfc:	83 7c 24 38 04       	cmpl   $0x4,0x38(%rsp)
   180008c01:	7d 39                	jge    0x180008c3c
   180008c03:	8b 44 24 14          	mov    0x14(%rsp),%eax
   180008c07:	c1 e0 08             	shl    $0x8,%eax
   180008c0a:	48 63 4c 24 0c       	movslq 0xc(%rsp),%rcx
   180008c0f:	48 8b 54 24 58       	mov    0x58(%rsp),%rdx
   180008c14:	0f b6 0c 0a          	movzbl (%rdx,%rcx,1),%ecx
   180008c18:	0b c1                	or     %ecx,%eax
   180008c1a:	89 44 24 14          	mov    %eax,0x14(%rsp)
   180008c1e:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   180008c22:	ff c0                	inc    %eax
   180008c24:	89 44 24 0c          	mov    %eax,0xc(%rsp)
   180008c28:	8b 44 24 60          	mov    0x60(%rsp),%eax
   180008c2c:	39 44 24 0c          	cmp    %eax,0xc(%rsp)
   180008c30:	7c 08                	jl     0x180008c3a
   180008c32:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%rsp)
   180008c39:	00 
   180008c3a:	eb b6                	jmp    0x180008bf2
   180008c3c:	48 63 44 24 04       	movslq 0x4(%rsp),%rax
   180008c41:	48 8d 0d 38 6b 00 00 	lea    0x6b38(%rip),%rcx        # 0x18000f780
   180008c48:	8b 54 24 14          	mov    0x14(%rsp),%edx
   180008c4c:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   180008c4f:	33 c2                	xor    %edx,%eax
   180008c51:	48 63 4c 24 04       	movslq 0x4(%rsp),%rcx
   180008c56:	48 8b 54 24 30       	mov    0x30(%rsp),%rdx
   180008c5b:	89 04 8a             	mov    %eax,(%rdx,%rcx,4)
   180008c5e:	e9 68 ff ff ff       	jmp    0x180008bcb
   180008c63:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   180008c6a:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%rsp)
   180008c71:	00 
   180008c72:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   180008c79:	00 
   180008c7a:	eb 0b                	jmp    0x180008c87
   180008c7c:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180008c80:	83 c0 02             	add    $0x2,%eax
   180008c83:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180008c87:	83 7c 24 04 12       	cmpl   $0x12,0x4(%rsp)
   180008c8c:	0f 8d 7d 01 00 00    	jge    0x180008e0f
   180008c92:	33 c0                	xor    %eax,%eax
   180008c94:	66 89 44 24 08       	mov    %ax,0x8(%rsp)
   180008c99:	eb 0d                	jmp    0x180008ca8
   180008c9b:	0f b7 44 24 08       	movzwl 0x8(%rsp),%eax
   180008ca0:	66 ff c0             	inc    %ax
   180008ca3:	66 89 44 24 08       	mov    %ax,0x8(%rsp)
   180008ca8:	0f bf 44 24 08       	movswl 0x8(%rsp),%eax
   180008cad:	83 f8 10             	cmp    $0x10,%eax
   180008cb0:	0f 8d e2 00 00 00    	jge    0x180008d98
   180008cb6:	48 0f bf 44 24 08    	movswq 0x8(%rsp),%rax
   180008cbc:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180008cc1:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   180008cc4:	8b 0c 24             	mov    (%rsp),%ecx
   180008cc7:	33 c8                	xor    %eax,%ecx
   180008cc9:	8b c1                	mov    %ecx,%eax
   180008ccb:	89 04 24             	mov    %eax,(%rsp)
   180008cce:	8b 04 24             	mov    (%rsp),%eax
   180008cd1:	25 ff 00 00 00       	and    $0xff,%eax
   180008cd6:	66 89 44 24 24       	mov    %ax,0x24(%rsp)
   180008cdb:	8b 04 24             	mov    (%rsp),%eax
   180008cde:	c1 e8 08             	shr    $0x8,%eax
   180008ce1:	25 ff 00 00 00       	and    $0xff,%eax
   180008ce6:	66 89 44 24 20       	mov    %ax,0x20(%rsp)
   180008ceb:	8b 04 24             	mov    (%rsp),%eax
   180008cee:	c1 e8 10             	shr    $0x10,%eax
   180008cf1:	25 ff 00 00 00       	and    $0xff,%eax
   180008cf6:	66 89 44 24 1c       	mov    %ax,0x1c(%rsp)
   180008cfb:	8b 04 24             	mov    (%rsp),%eax
   180008cfe:	c1 e8 18             	shr    $0x18,%eax
   180008d01:	25 ff 00 00 00       	and    $0xff,%eax
   180008d06:	66 89 44 24 18       	mov    %ax,0x18(%rsp)
   180008d0b:	8b 04 24             	mov    (%rsp),%eax
   180008d0e:	89 44 24 14          	mov    %eax,0x14(%rsp)
   180008d12:	b8 00 04 00 00       	mov    $0x400,%eax
   180008d17:	48 6b c0 00          	imul   $0x0,%rax,%rax
   180008d1b:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180008d20:	48 03 c8             	add    %rax,%rcx
   180008d23:	48 8b c1             	mov    %rcx,%rax
   180008d26:	0f b7 4c 24 18       	movzwl 0x18(%rsp),%ecx
   180008d2b:	ba 00 04 00 00       	mov    $0x400,%edx
   180008d30:	48 6b d2 01          	imul   $0x1,%rdx,%rdx
   180008d34:	4c 8b 44 24 28       	mov    0x28(%rsp),%r8
   180008d39:	4c 03 c2             	add    %rdx,%r8
   180008d3c:	49 8b d0             	mov    %r8,%rdx
   180008d3f:	44 0f b7 44 24 1c    	movzwl 0x1c(%rsp),%r8d
   180008d45:	8b 04 88             	mov    (%rax,%rcx,4),%eax
   180008d48:	42 03 04 82          	add    (%rdx,%r8,4),%eax
   180008d4c:	b9 00 04 00 00       	mov    $0x400,%ecx
   180008d51:	48 6b c9 02          	imul   $0x2,%rcx,%rcx
   180008d55:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180008d5a:	48 03 d1             	add    %rcx,%rdx
   180008d5d:	48 8b ca             	mov    %rdx,%rcx
   180008d60:	0f b7 54 24 20       	movzwl 0x20(%rsp),%edx
   180008d65:	33 04 91             	xor    (%rcx,%rdx,4),%eax
   180008d68:	b9 00 04 00 00       	mov    $0x400,%ecx
   180008d6d:	48 6b c9 03          	imul   $0x3,%rcx,%rcx
   180008d71:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180008d76:	48 03 d1             	add    %rcx,%rdx
   180008d79:	48 8b ca             	mov    %rdx,%rcx
   180008d7c:	0f b7 54 24 24       	movzwl 0x24(%rsp),%edx
   180008d81:	03 04 91             	add    (%rcx,%rdx,4),%eax
   180008d84:	33 44 24 10          	xor    0x10(%rsp),%eax
   180008d88:	89 04 24             	mov    %eax,(%rsp)
   180008d8b:	8b 44 24 14          	mov    0x14(%rsp),%eax
   180008d8f:	89 44 24 10          	mov    %eax,0x10(%rsp)
   180008d93:	e9 03 ff ff ff       	jmp    0x180008c9b
   180008d98:	8b 04 24             	mov    (%rsp),%eax
   180008d9b:	89 44 24 14          	mov    %eax,0x14(%rsp)
   180008d9f:	8b 44 24 10          	mov    0x10(%rsp),%eax
   180008da3:	89 04 24             	mov    %eax,(%rsp)
   180008da6:	8b 44 24 14          	mov    0x14(%rsp),%eax
   180008daa:	89 44 24 10          	mov    %eax,0x10(%rsp)
   180008dae:	b8 04 00 00 00       	mov    $0x4,%eax
   180008db3:	48 6b c0 10          	imul   $0x10,%rax,%rax
   180008db7:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180008dbc:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   180008dbf:	8b 4c 24 10          	mov    0x10(%rsp),%ecx
   180008dc3:	33 c8                	xor    %eax,%ecx
   180008dc5:	8b c1                	mov    %ecx,%eax
   180008dc7:	89 44 24 10          	mov    %eax,0x10(%rsp)
   180008dcb:	b8 04 00 00 00       	mov    $0x4,%eax
   180008dd0:	48 6b c0 11          	imul   $0x11,%rax,%rax
   180008dd4:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180008dd9:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   180008ddc:	8b 0c 24             	mov    (%rsp),%ecx
   180008ddf:	33 c8                	xor    %eax,%ecx
   180008de1:	8b c1                	mov    %ecx,%eax
   180008de3:	89 04 24             	mov    %eax,(%rsp)
   180008de6:	48 63 44 24 04       	movslq 0x4(%rsp),%rax
   180008deb:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180008df0:	8b 14 24             	mov    (%rsp),%edx
   180008df3:	89 14 81             	mov    %edx,(%rcx,%rax,4)
   180008df6:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180008dfa:	ff c0                	inc    %eax
   180008dfc:	48 98                	cltq
   180008dfe:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180008e03:	8b 54 24 10          	mov    0x10(%rsp),%edx
   180008e07:	89 14 81             	mov    %edx,(%rcx,%rax,4)
   180008e0a:	e9 6d fe ff ff       	jmp    0x180008c7c
   180008e0f:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   180008e16:	00 
   180008e17:	eb 0a                	jmp    0x180008e23
   180008e19:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180008e1d:	ff c0                	inc    %eax
   180008e1f:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180008e23:	83 7c 24 04 04       	cmpl   $0x4,0x4(%rsp)
   180008e28:	0f 8d ca 01 00 00    	jge    0x180008ff8
   180008e2e:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%rsp)
   180008e35:	00 
   180008e36:	eb 0b                	jmp    0x180008e43
   180008e38:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   180008e3c:	83 c0 02             	add    $0x2,%eax
   180008e3f:	89 44 24 0c          	mov    %eax,0xc(%rsp)
   180008e43:	81 7c 24 0c 00 01 00 	cmpl   $0x100,0xc(%rsp)
   180008e4a:	00 
   180008e4b:	0f 8d a2 01 00 00    	jge    0x180008ff3
   180008e51:	33 c0                	xor    %eax,%eax
   180008e53:	66 89 44 24 08       	mov    %ax,0x8(%rsp)
   180008e58:	eb 0d                	jmp    0x180008e67
   180008e5a:	0f b7 44 24 08       	movzwl 0x8(%rsp),%eax
   180008e5f:	66 ff c0             	inc    %ax
   180008e62:	66 89 44 24 08       	mov    %ax,0x8(%rsp)
   180008e67:	0f bf 44 24 08       	movswl 0x8(%rsp),%eax
   180008e6c:	83 f8 10             	cmp    $0x10,%eax
   180008e6f:	0f 8d e2 00 00 00    	jge    0x180008f57
   180008e75:	48 0f bf 44 24 08    	movswq 0x8(%rsp),%rax
   180008e7b:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180008e80:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   180008e83:	8b 0c 24             	mov    (%rsp),%ecx
   180008e86:	33 c8                	xor    %eax,%ecx
   180008e88:	8b c1                	mov    %ecx,%eax
   180008e8a:	89 04 24             	mov    %eax,(%rsp)
   180008e8d:	8b 04 24             	mov    (%rsp),%eax
   180008e90:	25 ff 00 00 00       	and    $0xff,%eax
   180008e95:	66 89 44 24 24       	mov    %ax,0x24(%rsp)
   180008e9a:	8b 04 24             	mov    (%rsp),%eax
   180008e9d:	c1 e8 08             	shr    $0x8,%eax
   180008ea0:	25 ff 00 00 00       	and    $0xff,%eax
   180008ea5:	66 89 44 24 20       	mov    %ax,0x20(%rsp)
   180008eaa:	8b 04 24             	mov    (%rsp),%eax
   180008ead:	c1 e8 10             	shr    $0x10,%eax
   180008eb0:	25 ff 00 00 00       	and    $0xff,%eax
   180008eb5:	66 89 44 24 1c       	mov    %ax,0x1c(%rsp)
   180008eba:	8b 04 24             	mov    (%rsp),%eax
   180008ebd:	c1 e8 18             	shr    $0x18,%eax
   180008ec0:	25 ff 00 00 00       	and    $0xff,%eax
   180008ec5:	66 89 44 24 18       	mov    %ax,0x18(%rsp)
   180008eca:	8b 04 24             	mov    (%rsp),%eax
   180008ecd:	89 44 24 14          	mov    %eax,0x14(%rsp)
   180008ed1:	b8 00 04 00 00       	mov    $0x400,%eax
   180008ed6:	48 6b c0 00          	imul   $0x0,%rax,%rax
   180008eda:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180008edf:	48 03 c8             	add    %rax,%rcx
   180008ee2:	48 8b c1             	mov    %rcx,%rax
   180008ee5:	0f b7 4c 24 18       	movzwl 0x18(%rsp),%ecx
   180008eea:	ba 00 04 00 00       	mov    $0x400,%edx
   180008eef:	48 6b d2 01          	imul   $0x1,%rdx,%rdx
   180008ef3:	4c 8b 44 24 28       	mov    0x28(%rsp),%r8
   180008ef8:	4c 03 c2             	add    %rdx,%r8
   180008efb:	49 8b d0             	mov    %r8,%rdx
   180008efe:	44 0f b7 44 24 1c    	movzwl 0x1c(%rsp),%r8d
   180008f04:	8b 04 88             	mov    (%rax,%rcx,4),%eax
   180008f07:	42 03 04 82          	add    (%rdx,%r8,4),%eax
   180008f0b:	b9 00 04 00 00       	mov    $0x400,%ecx
   180008f10:	48 6b c9 02          	imul   $0x2,%rcx,%rcx
   180008f14:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180008f19:	48 03 d1             	add    %rcx,%rdx
   180008f1c:	48 8b ca             	mov    %rdx,%rcx
   180008f1f:	0f b7 54 24 20       	movzwl 0x20(%rsp),%edx
   180008f24:	33 04 91             	xor    (%rcx,%rdx,4),%eax
   180008f27:	b9 00 04 00 00       	mov    $0x400,%ecx
   180008f2c:	48 6b c9 03          	imul   $0x3,%rcx,%rcx
   180008f30:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180008f35:	48 03 d1             	add    %rcx,%rdx
   180008f38:	48 8b ca             	mov    %rdx,%rcx
   180008f3b:	0f b7 54 24 24       	movzwl 0x24(%rsp),%edx
   180008f40:	03 04 91             	add    (%rcx,%rdx,4),%eax
   180008f43:	33 44 24 10          	xor    0x10(%rsp),%eax
   180008f47:	89 04 24             	mov    %eax,(%rsp)
   180008f4a:	8b 44 24 14          	mov    0x14(%rsp),%eax
   180008f4e:	89 44 24 10          	mov    %eax,0x10(%rsp)
   180008f52:	e9 03 ff ff ff       	jmp    0x180008e5a
   180008f57:	8b 04 24             	mov    (%rsp),%eax
   180008f5a:	89 44 24 14          	mov    %eax,0x14(%rsp)
   180008f5e:	8b 44 24 10          	mov    0x10(%rsp),%eax
   180008f62:	89 04 24             	mov    %eax,(%rsp)
   180008f65:	8b 44 24 14          	mov    0x14(%rsp),%eax
   180008f69:	89 44 24 10          	mov    %eax,0x10(%rsp)
   180008f6d:	b8 04 00 00 00       	mov    $0x4,%eax
   180008f72:	48 6b c0 10          	imul   $0x10,%rax,%rax
   180008f76:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180008f7b:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   180008f7e:	8b 4c 24 10          	mov    0x10(%rsp),%ecx
   180008f82:	33 c8                	xor    %eax,%ecx
   180008f84:	8b c1                	mov    %ecx,%eax
   180008f86:	89 44 24 10          	mov    %eax,0x10(%rsp)
   180008f8a:	b8 04 00 00 00       	mov    $0x4,%eax
   180008f8f:	48 6b c0 11          	imul   $0x11,%rax,%rax
   180008f93:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180008f98:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   180008f9b:	8b 0c 24             	mov    (%rsp),%ecx
   180008f9e:	33 c8                	xor    %eax,%ecx
   180008fa0:	8b c1                	mov    %ecx,%eax
   180008fa2:	89 04 24             	mov    %eax,(%rsp)
   180008fa5:	48 63 44 24 04       	movslq 0x4(%rsp),%rax
   180008faa:	48 69 c0 00 04 00 00 	imul   $0x400,%rax,%rax
   180008fb1:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180008fb6:	48 03 c8             	add    %rax,%rcx
   180008fb9:	48 8b c1             	mov    %rcx,%rax
   180008fbc:	48 63 4c 24 0c       	movslq 0xc(%rsp),%rcx
   180008fc1:	8b 14 24             	mov    (%rsp),%edx
   180008fc4:	89 14 88             	mov    %edx,(%rax,%rcx,4)
   180008fc7:	48 63 44 24 04       	movslq 0x4(%rsp),%rax
   180008fcc:	48 69 c0 00 04 00 00 	imul   $0x400,%rax,%rax
   180008fd3:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180008fd8:	48 03 c8             	add    %rax,%rcx
   180008fdb:	48 8b c1             	mov    %rcx,%rax
   180008fde:	8b 4c 24 0c          	mov    0xc(%rsp),%ecx
   180008fe2:	ff c1                	inc    %ecx
   180008fe4:	48 63 c9             	movslq %ecx,%rcx
   180008fe7:	8b 54 24 10          	mov    0x10(%rsp),%edx
   180008feb:	89 14 88             	mov    %edx,(%rax,%rcx,4)
   180008fee:	e9 45 fe ff ff       	jmp    0x180008e38
   180008ff3:	e9 21 fe ff ff       	jmp    0x180008e19
   180008ff8:	48 83 c4 48          	add    $0x48,%rsp
   180008ffc:	c3                   	ret
   180008ffd:	cc                   	int3
   180008ffe:	cc                   	int3
   180008fff:	cc                   	int3
   180009000:	cc                   	int3
   180009001:	cc                   	int3
   180009002:	cc                   	int3
   180009003:	cc                   	int3
   180009004:	cc                   	int3
   180009005:	cc                   	int3
   180009006:	cc                   	int3
   180009007:	cc                   	int3
   180009008:	cc                   	int3
   180009009:	cc                   	int3
   18000900a:	cc                   	int3
   18000900b:	cc                   	int3
   18000900c:	cc                   	int3
   18000900d:	cc                   	int3
   18000900e:	cc                   	int3
   18000900f:	cc                   	int3
   180009010:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   180009015:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000901a:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000901f:	48 83 ec 58          	sub    $0x58,%rsp
   180009023:	33 d2                	xor    %edx,%edx
   180009025:	8b 44 24 70          	mov    0x70(%rsp),%eax
   180009029:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000902e:	f7 f1                	div    %ecx
   180009030:	89 44 24 38          	mov    %eax,0x38(%rsp)
   180009034:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   180009039:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   18000903e:	48 8b 44 24 60       	mov    0x60(%rsp),%rax
   180009043:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   180009048:	48 8b 44 24 60       	mov    0x60(%rsp),%rax
   18000904d:	48 83 c0 48          	add    $0x48,%rax
   180009051:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180009056:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   18000905d:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   180009064:	00 
   180009065:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%rsp)
   18000906c:	00 
   18000906d:	eb 0b                	jmp    0x18000907a
   18000906f:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   180009073:	83 c0 02             	add    $0x2,%eax
   180009076:	89 44 24 0c          	mov    %eax,0xc(%rsp)
   18000907a:	8b 44 24 38          	mov    0x38(%rsp),%eax
   18000907e:	39 44 24 0c          	cmp    %eax,0xc(%rsp)
   180009082:	0f 83 8a 02 00 00    	jae    0x180009312
   180009088:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   18000908c:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180009091:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   180009094:	8b 0c 24             	mov    (%rsp),%ecx
   180009097:	33 c8                	xor    %eax,%ecx
   180009099:	8b c1                	mov    %ecx,%eax
   18000909b:	89 04 24             	mov    %eax,(%rsp)
   18000909e:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   1800090a2:	ff c0                	inc    %eax
   1800090a4:	8b c0                	mov    %eax,%eax
   1800090a6:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800090ab:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   1800090ae:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   1800090b2:	33 c8                	xor    %eax,%ecx
   1800090b4:	8b c1                	mov    %ecx,%eax
   1800090b6:	89 44 24 04          	mov    %eax,0x4(%rsp)
   1800090ba:	8b 04 24             	mov    (%rsp),%eax
   1800090bd:	25 00 00 00 ff       	and    $0xff000000,%eax
   1800090c2:	c1 e8 18             	shr    $0x18,%eax
   1800090c5:	8b 0c 24             	mov    (%rsp),%ecx
   1800090c8:	81 e1 00 00 ff 00    	and    $0xff0000,%ecx
   1800090ce:	c1 e9 08             	shr    $0x8,%ecx
   1800090d1:	0b c1                	or     %ecx,%eax
   1800090d3:	8b 0c 24             	mov    (%rsp),%ecx
   1800090d6:	81 e1 00 ff 00 00    	and    $0xff00,%ecx
   1800090dc:	c1 e1 08             	shl    $0x8,%ecx
   1800090df:	0b c1                	or     %ecx,%eax
   1800090e1:	8b 0c 24             	mov    (%rsp),%ecx
   1800090e4:	81 e1 ff 00 00 00    	and    $0xff,%ecx
   1800090ea:	c1 e1 18             	shl    $0x18,%ecx
   1800090ed:	0b c1                	or     %ecx,%eax
   1800090ef:	89 04 24             	mov    %eax,(%rsp)
   1800090f2:	8b 44 24 04          	mov    0x4(%rsp),%eax
   1800090f6:	25 00 00 00 ff       	and    $0xff000000,%eax
   1800090fb:	c1 e8 18             	shr    $0x18,%eax
   1800090fe:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180009102:	81 e1 00 00 ff 00    	and    $0xff0000,%ecx
   180009108:	c1 e9 08             	shr    $0x8,%ecx
   18000910b:	0b c1                	or     %ecx,%eax
   18000910d:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180009111:	81 e1 00 ff 00 00    	and    $0xff00,%ecx
   180009117:	c1 e1 08             	shl    $0x8,%ecx
   18000911a:	0b c1                	or     %ecx,%eax
   18000911c:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180009120:	81 e1 ff 00 00 00    	and    $0xff,%ecx
   180009126:	c1 e1 18             	shl    $0x18,%ecx
   180009129:	0b c1                	or     %ecx,%eax
   18000912b:	89 44 24 04          	mov    %eax,0x4(%rsp)
   18000912f:	33 c0                	xor    %eax,%eax
   180009131:	66 89 44 24 08       	mov    %ax,0x8(%rsp)
   180009136:	eb 0d                	jmp    0x180009145
   180009138:	0f b7 44 24 08       	movzwl 0x8(%rsp),%eax
   18000913d:	66 ff c0             	inc    %ax
   180009140:	66 89 44 24 08       	mov    %ax,0x8(%rsp)
   180009145:	0f bf 44 24 08       	movswl 0x8(%rsp),%eax
   18000914a:	83 f8 10             	cmp    $0x10,%eax
   18000914d:	0f 8d e2 00 00 00    	jge    0x180009235
   180009153:	48 0f bf 44 24 08    	movswq 0x8(%rsp),%rax
   180009159:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000915e:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   180009161:	8b 0c 24             	mov    (%rsp),%ecx
   180009164:	33 c8                	xor    %eax,%ecx
   180009166:	8b c1                	mov    %ecx,%eax
   180009168:	89 04 24             	mov    %eax,(%rsp)
   18000916b:	8b 04 24             	mov    (%rsp),%eax
   18000916e:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180009172:	8b 04 24             	mov    (%rsp),%eax
   180009175:	25 ff 00 00 00       	and    $0xff,%eax
   18000917a:	66 89 44 24 1c       	mov    %ax,0x1c(%rsp)
   18000917f:	8b 04 24             	mov    (%rsp),%eax
   180009182:	c1 e8 08             	shr    $0x8,%eax
   180009185:	25 ff 00 00 00       	and    $0xff,%eax
   18000918a:	66 89 44 24 18       	mov    %ax,0x18(%rsp)
   18000918f:	8b 04 24             	mov    (%rsp),%eax
   180009192:	c1 e8 10             	shr    $0x10,%eax
   180009195:	25 ff 00 00 00       	and    $0xff,%eax
   18000919a:	66 89 44 24 14       	mov    %ax,0x14(%rsp)
   18000919f:	8b 04 24             	mov    (%rsp),%eax
   1800091a2:	c1 e8 18             	shr    $0x18,%eax
   1800091a5:	25 ff 00 00 00       	and    $0xff,%eax
   1800091aa:	66 89 44 24 10       	mov    %ax,0x10(%rsp)
   1800091af:	b8 00 04 00 00       	mov    $0x400,%eax
   1800091b4:	48 6b c0 00          	imul   $0x0,%rax,%rax
   1800091b8:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   1800091bd:	48 03 c8             	add    %rax,%rcx
   1800091c0:	48 8b c1             	mov    %rcx,%rax
   1800091c3:	0f b7 4c 24 10       	movzwl 0x10(%rsp),%ecx
   1800091c8:	ba 00 04 00 00       	mov    $0x400,%edx
   1800091cd:	48 6b d2 01          	imul   $0x1,%rdx,%rdx
   1800091d1:	4c 8b 44 24 28       	mov    0x28(%rsp),%r8
   1800091d6:	4c 03 c2             	add    %rdx,%r8
   1800091d9:	49 8b d0             	mov    %r8,%rdx
   1800091dc:	44 0f b7 44 24 14    	movzwl 0x14(%rsp),%r8d
   1800091e2:	8b 04 88             	mov    (%rax,%rcx,4),%eax
   1800091e5:	42 03 04 82          	add    (%rdx,%r8,4),%eax
   1800091e9:	b9 00 04 00 00       	mov    $0x400,%ecx
   1800091ee:	48 6b c9 02          	imul   $0x2,%rcx,%rcx
   1800091f2:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   1800091f7:	48 03 d1             	add    %rcx,%rdx
   1800091fa:	48 8b ca             	mov    %rdx,%rcx
   1800091fd:	0f b7 54 24 18       	movzwl 0x18(%rsp),%edx
   180009202:	33 04 91             	xor    (%rcx,%rdx,4),%eax
   180009205:	b9 00 04 00 00       	mov    $0x400,%ecx
   18000920a:	48 6b c9 03          	imul   $0x3,%rcx,%rcx
   18000920e:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   180009213:	48 03 d1             	add    %rcx,%rdx
   180009216:	48 8b ca             	mov    %rdx,%rcx
   180009219:	0f b7 54 24 1c       	movzwl 0x1c(%rsp),%edx
   18000921e:	03 04 91             	add    (%rcx,%rdx,4),%eax
   180009221:	33 44 24 04          	xor    0x4(%rsp),%eax
   180009225:	89 04 24             	mov    %eax,(%rsp)
   180009228:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000922c:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180009230:	e9 03 ff ff ff       	jmp    0x180009138
   180009235:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180009239:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000923d:	b8 04 00 00 00       	mov    $0x4,%eax
   180009242:	48 6b c0 10          	imul   $0x10,%rax,%rax
   180009246:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000924b:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   18000924e:	8b 0c 24             	mov    (%rsp),%ecx
   180009251:	33 c8                	xor    %eax,%ecx
   180009253:	8b c1                	mov    %ecx,%eax
   180009255:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180009259:	b8 04 00 00 00       	mov    $0x4,%eax
   18000925e:	48 6b c0 11          	imul   $0x11,%rax,%rax
   180009262:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180009267:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   18000926a:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000926e:	33 c8                	xor    %eax,%ecx
   180009270:	8b c1                	mov    %ecx,%eax
   180009272:	89 04 24             	mov    %eax,(%rsp)
   180009275:	8b 04 24             	mov    (%rsp),%eax
   180009278:	25 00 00 00 ff       	and    $0xff000000,%eax
   18000927d:	c1 e8 18             	shr    $0x18,%eax
   180009280:	8b 0c 24             	mov    (%rsp),%ecx
   180009283:	81 e1 00 00 ff 00    	and    $0xff0000,%ecx
   180009289:	c1 e9 08             	shr    $0x8,%ecx
   18000928c:	0b c1                	or     %ecx,%eax
   18000928e:	8b 0c 24             	mov    (%rsp),%ecx
   180009291:	81 e1 00 ff 00 00    	and    $0xff00,%ecx
   180009297:	c1 e1 08             	shl    $0x8,%ecx
   18000929a:	0b c1                	or     %ecx,%eax
   18000929c:	8b 0c 24             	mov    (%rsp),%ecx
   18000929f:	81 e1 ff 00 00 00    	and    $0xff,%ecx
   1800092a5:	c1 e1 18             	shl    $0x18,%ecx
   1800092a8:	0b c1                	or     %ecx,%eax
   1800092aa:	89 04 24             	mov    %eax,(%rsp)
   1800092ad:	8b 44 24 04          	mov    0x4(%rsp),%eax
   1800092b1:	25 00 00 00 ff       	and    $0xff000000,%eax
   1800092b6:	c1 e8 18             	shr    $0x18,%eax
   1800092b9:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   1800092bd:	81 e1 00 00 ff 00    	and    $0xff0000,%ecx
   1800092c3:	c1 e9 08             	shr    $0x8,%ecx
   1800092c6:	0b c1                	or     %ecx,%eax
   1800092c8:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   1800092cc:	81 e1 00 ff 00 00    	and    $0xff00,%ecx
   1800092d2:	c1 e1 08             	shl    $0x8,%ecx
   1800092d5:	0b c1                	or     %ecx,%eax
   1800092d7:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   1800092db:	81 e1 ff 00 00 00    	and    $0xff,%ecx
   1800092e1:	c1 e1 18             	shl    $0x18,%ecx
   1800092e4:	0b c1                	or     %ecx,%eax
   1800092e6:	89 44 24 04          	mov    %eax,0x4(%rsp)
   1800092ea:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   1800092ee:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   1800092f3:	8b 14 24             	mov    (%rsp),%edx
   1800092f6:	89 14 81             	mov    %edx,(%rcx,%rax,4)
   1800092f9:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   1800092fd:	ff c0                	inc    %eax
   1800092ff:	8b c0                	mov    %eax,%eax
   180009301:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   180009306:	8b 54 24 04          	mov    0x4(%rsp),%edx
   18000930a:	89 14 81             	mov    %edx,(%rcx,%rax,4)
   18000930d:	e9 5d fd ff ff       	jmp    0x18000906f
   180009312:	48 83 c4 58          	add    $0x58,%rsp
   180009316:	c3                   	ret
   180009317:	cc                   	int3
   180009318:	cc                   	int3
   180009319:	cc                   	int3
   18000931a:	cc                   	int3
   18000931b:	cc                   	int3
   18000931c:	cc                   	int3
   18000931d:	cc                   	int3
   18000931e:	cc                   	int3
   18000931f:	cc                   	int3
   180009320:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   180009325:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000932a:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000932f:	48 83 ec 68          	sub    $0x68,%rsp
   180009333:	33 d2                	xor    %edx,%edx
   180009335:	8b 84 24 80 00 00 00 	mov    0x80(%rsp),%eax
   18000933c:	b9 04 00 00 00       	mov    $0x4,%ecx
   180009341:	f7 f1                	div    %ecx
   180009343:	89 44 24 48          	mov    %eax,0x48(%rsp)
   180009347:	48 8b 44 24 78       	mov    0x78(%rsp),%rax
   18000934c:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   180009351:	48 8b 44 24 70       	mov    0x70(%rsp),%rax
   180009356:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
   18000935b:	48 8b 44 24 70       	mov    0x70(%rsp),%rax
   180009360:	48 83 c0 48          	add    $0x48,%rax
   180009364:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   180009369:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%rsp)
   180009370:	00 
   180009371:	8b 44 24 24          	mov    0x24(%rsp),%eax
   180009375:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   180009379:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%rsp)
   180009380:	00 
   180009381:	8b 44 24 28          	mov    0x28(%rsp),%eax
   180009385:	89 44 24 30          	mov    %eax,0x30(%rsp)
   180009389:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%rsp)
   180009390:	00 
   180009391:	eb 0b                	jmp    0x18000939e
   180009393:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   180009397:	83 c0 02             	add    $0x2,%eax
   18000939a:	89 44 24 0c          	mov    %eax,0xc(%rsp)
   18000939e:	8b 44 24 48          	mov    0x48(%rsp),%eax
   1800093a2:	39 44 24 0c          	cmp    %eax,0xc(%rsp)
   1800093a6:	0f 83 ad 02 00 00    	jae    0x180009659
   1800093ac:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   1800093b0:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   1800093b5:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   1800093b8:	89 04 24             	mov    %eax,(%rsp)
   1800093bb:	8b 04 24             	mov    (%rsp),%eax
   1800093be:	89 44 24 24          	mov    %eax,0x24(%rsp)
   1800093c2:	8b 44 24 0c          	mov    0xc(%rsp),%eax
   1800093c6:	ff c0                	inc    %eax
   1800093c8:	8b c0                	mov    %eax,%eax
   1800093ca:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   1800093cf:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   1800093d2:	89 44 24 04          	mov    %eax,0x4(%rsp)
   1800093d6:	8b 44 24 04          	mov    0x4(%rsp),%eax
   1800093da:	89 44 24 28          	mov    %eax,0x28(%rsp)
   1800093de:	8b 04 24             	mov    (%rsp),%eax
   1800093e1:	25 00 00 00 ff       	and    $0xff000000,%eax
   1800093e6:	c1 e8 18             	shr    $0x18,%eax
   1800093e9:	8b 0c 24             	mov    (%rsp),%ecx
   1800093ec:	81 e1 00 00 ff 00    	and    $0xff0000,%ecx
   1800093f2:	c1 e9 08             	shr    $0x8,%ecx
   1800093f5:	0b c1                	or     %ecx,%eax
   1800093f7:	8b 0c 24             	mov    (%rsp),%ecx
   1800093fa:	81 e1 00 ff 00 00    	and    $0xff00,%ecx
   180009400:	c1 e1 08             	shl    $0x8,%ecx
   180009403:	0b c1                	or     %ecx,%eax
   180009405:	8b 0c 24             	mov    (%rsp),%ecx
   180009408:	81 e1 ff 00 00 00    	and    $0xff,%ecx
   18000940e:	c1 e1 18             	shl    $0x18,%ecx
   180009411:	0b c1                	or     %ecx,%eax
   180009413:	89 04 24             	mov    %eax,(%rsp)
   180009416:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000941a:	25 00 00 00 ff       	and    $0xff000000,%eax
   18000941f:	c1 e8 18             	shr    $0x18,%eax
   180009422:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180009426:	81 e1 00 00 ff 00    	and    $0xff0000,%ecx
   18000942c:	c1 e9 08             	shr    $0x8,%ecx
   18000942f:	0b c1                	or     %ecx,%eax
   180009431:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180009435:	81 e1 00 ff 00 00    	and    $0xff00,%ecx
   18000943b:	c1 e1 08             	shl    $0x8,%ecx
   18000943e:	0b c1                	or     %ecx,%eax
   180009440:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180009444:	81 e1 ff 00 00 00    	and    $0xff,%ecx
   18000944a:	c1 e1 18             	shl    $0x18,%ecx
   18000944d:	0b c1                	or     %ecx,%eax
   18000944f:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180009453:	b8 11 00 00 00       	mov    $0x11,%eax
   180009458:	66 89 44 24 08       	mov    %ax,0x8(%rsp)
   18000945d:	eb 0d                	jmp    0x18000946c
   18000945f:	0f b7 44 24 08       	movzwl 0x8(%rsp),%eax
   180009464:	66 ff c8             	dec    %ax
   180009467:	66 89 44 24 08       	mov    %ax,0x8(%rsp)
   18000946c:	0f bf 44 24 08       	movswl 0x8(%rsp),%eax
   180009471:	83 f8 01             	cmp    $0x1,%eax
   180009474:	0f 8e e2 00 00 00    	jle    0x18000955c
   18000947a:	48 0f bf 44 24 08    	movswq 0x8(%rsp),%rax
   180009480:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180009485:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   180009488:	8b 0c 24             	mov    (%rsp),%ecx
   18000948b:	33 c8                	xor    %eax,%ecx
   18000948d:	8b c1                	mov    %ecx,%eax
   18000948f:	89 04 24             	mov    %eax,(%rsp)
   180009492:	8b 04 24             	mov    (%rsp),%eax
   180009495:	25 ff 00 00 00       	and    $0xff,%eax
   18000949a:	66 89 44 24 1c       	mov    %ax,0x1c(%rsp)
   18000949f:	8b 04 24             	mov    (%rsp),%eax
   1800094a2:	c1 e8 08             	shr    $0x8,%eax
   1800094a5:	25 ff 00 00 00       	and    $0xff,%eax
   1800094aa:	66 89 44 24 18       	mov    %ax,0x18(%rsp)
   1800094af:	8b 04 24             	mov    (%rsp),%eax
   1800094b2:	c1 e8 10             	shr    $0x10,%eax
   1800094b5:	25 ff 00 00 00       	and    $0xff,%eax
   1800094ba:	66 89 44 24 14       	mov    %ax,0x14(%rsp)
   1800094bf:	8b 04 24             	mov    (%rsp),%eax
   1800094c2:	c1 e8 18             	shr    $0x18,%eax
   1800094c5:	25 ff 00 00 00       	and    $0xff,%eax
   1800094ca:	66 89 44 24 10       	mov    %ax,0x10(%rsp)
   1800094cf:	8b 04 24             	mov    (%rsp),%eax
   1800094d2:	89 44 24 20          	mov    %eax,0x20(%rsp)
   1800094d6:	b8 00 04 00 00       	mov    $0x400,%eax
   1800094db:	48 6b c0 00          	imul   $0x0,%rax,%rax
   1800094df:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   1800094e4:	48 03 c8             	add    %rax,%rcx
   1800094e7:	48 8b c1             	mov    %rcx,%rax
   1800094ea:	0f b7 4c 24 10       	movzwl 0x10(%rsp),%ecx
   1800094ef:	ba 00 04 00 00       	mov    $0x400,%edx
   1800094f4:	48 6b d2 01          	imul   $0x1,%rdx,%rdx
   1800094f8:	4c 8b 44 24 38       	mov    0x38(%rsp),%r8
   1800094fd:	4c 03 c2             	add    %rdx,%r8
   180009500:	49 8b d0             	mov    %r8,%rdx
   180009503:	44 0f b7 44 24 14    	movzwl 0x14(%rsp),%r8d
   180009509:	8b 04 88             	mov    (%rax,%rcx,4),%eax
   18000950c:	42 03 04 82          	add    (%rdx,%r8,4),%eax
   180009510:	b9 00 04 00 00       	mov    $0x400,%ecx
   180009515:	48 6b c9 02          	imul   $0x2,%rcx,%rcx
   180009519:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   18000951e:	48 03 d1             	add    %rcx,%rdx
   180009521:	48 8b ca             	mov    %rdx,%rcx
   180009524:	0f b7 54 24 18       	movzwl 0x18(%rsp),%edx
   180009529:	33 04 91             	xor    (%rcx,%rdx,4),%eax
   18000952c:	b9 00 04 00 00       	mov    $0x400,%ecx
   180009531:	48 6b c9 03          	imul   $0x3,%rcx,%rcx
   180009535:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   18000953a:	48 03 d1             	add    %rcx,%rdx
   18000953d:	48 8b ca             	mov    %rdx,%rcx
   180009540:	0f b7 54 24 1c       	movzwl 0x1c(%rsp),%edx
   180009545:	03 04 91             	add    (%rcx,%rdx,4),%eax
   180009548:	33 44 24 04          	xor    0x4(%rsp),%eax
   18000954c:	89 04 24             	mov    %eax,(%rsp)
   18000954f:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180009553:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180009557:	e9 03 ff ff ff       	jmp    0x18000945f
   18000955c:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180009560:	89 44 24 20          	mov    %eax,0x20(%rsp)
   180009564:	b8 04 00 00 00       	mov    $0x4,%eax
   180009569:	48 6b c0 01          	imul   $0x1,%rax,%rax
   18000956d:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   180009572:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   180009575:	8b 0c 24             	mov    (%rsp),%ecx
   180009578:	33 c8                	xor    %eax,%ecx
   18000957a:	8b c1                	mov    %ecx,%eax
   18000957c:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180009580:	b8 04 00 00 00       	mov    $0x4,%eax
   180009585:	48 6b c0 00          	imul   $0x0,%rax,%rax
   180009589:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   18000958e:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   180009591:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   180009595:	33 c8                	xor    %eax,%ecx
   180009597:	8b c1                	mov    %ecx,%eax
   180009599:	89 04 24             	mov    %eax,(%rsp)
   18000959c:	8b 04 24             	mov    (%rsp),%eax
   18000959f:	25 00 00 00 ff       	and    $0xff000000,%eax
   1800095a4:	c1 e8 18             	shr    $0x18,%eax
   1800095a7:	8b 0c 24             	mov    (%rsp),%ecx
   1800095aa:	81 e1 00 00 ff 00    	and    $0xff0000,%ecx
   1800095b0:	c1 e9 08             	shr    $0x8,%ecx
   1800095b3:	0b c1                	or     %ecx,%eax
   1800095b5:	8b 0c 24             	mov    (%rsp),%ecx
   1800095b8:	81 e1 00 ff 00 00    	and    $0xff00,%ecx
   1800095be:	c1 e1 08             	shl    $0x8,%ecx
   1800095c1:	0b c1                	or     %ecx,%eax
   1800095c3:	8b 0c 24             	mov    (%rsp),%ecx
   1800095c6:	81 e1 ff 00 00 00    	and    $0xff,%ecx
   1800095cc:	c1 e1 18             	shl    $0x18,%ecx
   1800095cf:	0b c1                	or     %ecx,%eax
   1800095d1:	89 04 24             	mov    %eax,(%rsp)
   1800095d4:	8b 44 24 04          	mov    0x4(%rsp),%eax
   1800095d8:	25 00 00 00 ff       	and    $0xff000000,%eax
   1800095dd:	c1 e8 18             	shr    $0x18,%eax
   1800095e0:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   1800095e4:	81 e1 00 00 ff 00    	and    $0xff0000,%ecx
   1800095ea:	c1 e9 08             	shr    $0x8,%ecx
   1800095ed:	0b c1                	or     %ecx,%eax
   1800095ef:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   1800095f3:	81 e1 00 ff 00 00    	and    $0xff00,%ecx
   1800095f9:	c1 e1 08             	shl    $0x8,%ecx
   1800095fc:	0b c1                	or     %ecx,%eax
   1800095fe:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180009602:	81 e1 ff 00 00 00    	and    $0xff,%ecx
   180009608:	c1 e1 18             	shl    $0x18,%ecx
   18000960b:	0b c1                	or     %ecx,%eax
   18000960d:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180009611:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   180009615:	8b 0c 24             	mov    (%rsp),%ecx
   180009618:	33 c8                	xor    %eax,%ecx
   18000961a:	8b c1                	mov    %ecx,%eax
   18000961c:	8b 4c 24 0c          	mov    0xc(%rsp),%ecx
   180009620:	48 8b 54 24 40       	mov    0x40(%rsp),%rdx
   180009625:	89 04 8a             	mov    %eax,(%rdx,%rcx,4)
   180009628:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000962c:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180009630:	33 c8                	xor    %eax,%ecx
   180009632:	8b c1                	mov    %ecx,%eax
   180009634:	8b 4c 24 0c          	mov    0xc(%rsp),%ecx
   180009638:	ff c1                	inc    %ecx
   18000963a:	8b c9                	mov    %ecx,%ecx
   18000963c:	48 8b 54 24 40       	mov    0x40(%rsp),%rdx
   180009641:	89 04 8a             	mov    %eax,(%rdx,%rcx,4)
   180009644:	8b 44 24 24          	mov    0x24(%rsp),%eax
   180009648:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000964c:	8b 44 24 28          	mov    0x28(%rsp),%eax
   180009650:	89 44 24 30          	mov    %eax,0x30(%rsp)
   180009654:	e9 3a fd ff ff       	jmp    0x180009393
   180009659:	48 83 c4 68          	add    $0x68,%rsp
   18000965d:	c3                   	ret
   18000965e:	cc                   	int3
   18000965f:	cc                   	int3
   180009660:	89 54 24 10          	mov    %edx,0x10(%rsp)
   180009664:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180009669:	48 83 ec 18          	sub    $0x18,%rsp
   18000966d:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   180009674:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   18000967b:	00 
   18000967c:	eb 0a                	jmp    0x180009688
   18000967e:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180009682:	ff c0                	inc    %eax
   180009684:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180009688:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000968c:	39 44 24 04          	cmp    %eax,0x4(%rsp)
   180009690:	73 2f                	jae    0x1800096c1
   180009692:	8b 44 24 04          	mov    0x4(%rsp),%eax
   180009696:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000969b:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   18000969f:	8b 0c 24             	mov    (%rsp),%ecx
   1800096a2:	03 c8                	add    %eax,%ecx
   1800096a4:	8b c1                	mov    %ecx,%eax
   1800096a6:	89 04 24             	mov    %eax,(%rsp)
   1800096a9:	8b 04 24             	mov    (%rsp),%eax
   1800096ac:	d1 e0                	shl    %eax
   1800096ae:	8b 0c 24             	mov    (%rsp),%ecx
   1800096b1:	81 e1 00 00 00 80    	and    $0x80000000,%ecx
   1800096b7:	c1 e9 1f             	shr    $0x1f,%ecx
   1800096ba:	0b c1                	or     %ecx,%eax
   1800096bc:	89 04 24             	mov    %eax,(%rsp)
   1800096bf:	eb bd                	jmp    0x18000967e
   1800096c1:	8b 04 24             	mov    (%rsp),%eax
   1800096c4:	48 83 c4 18          	add    $0x18,%rsp
   1800096c8:	c3                   	ret
   1800096c9:	cc                   	int3
   1800096ca:	cc                   	int3
   1800096cb:	cc                   	int3
   1800096cc:	cc                   	int3
   1800096cd:	cc                   	int3
   1800096ce:	cc                   	int3
   1800096cf:	cc                   	int3
   1800096d0:	89 54 24 10          	mov    %edx,0x10(%rsp)
   1800096d4:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   1800096d9:	48 83 ec 18          	sub    $0x18,%rsp
   1800096dd:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   1800096e4:	00 
   1800096e5:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   1800096ec:	eb 08                	jmp    0x1800096f6
   1800096ee:	8b 04 24             	mov    (%rsp),%eax
   1800096f1:	ff c0                	inc    %eax
   1800096f3:	89 04 24             	mov    %eax,(%rsp)
   1800096f6:	8b 44 24 28          	mov    0x28(%rsp),%eax
   1800096fa:	39 04 24             	cmp    %eax,(%rsp)
   1800096fd:	73 57                	jae    0x180009756
   1800096ff:	8b 04 24             	mov    (%rsp),%eax
   180009702:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009707:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   18000970b:	83 f8 0d             	cmp    $0xd,%eax
   18000970e:	74 11                	je     0x180009721
   180009710:	8b 04 24             	mov    (%rsp),%eax
   180009713:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009718:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   18000971c:	83 f8 0a             	cmp    $0xa,%eax
   18000971f:	75 02                	jne    0x180009723
   180009721:	eb cb                	jmp    0x1800096ee
   180009723:	8b 04 24             	mov    (%rsp),%eax
   180009726:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000972b:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   18000972f:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180009733:	03 c8                	add    %eax,%ecx
   180009735:	8b c1                	mov    %ecx,%eax
   180009737:	89 44 24 04          	mov    %eax,0x4(%rsp)
   18000973b:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000973f:	d1 e0                	shl    %eax
   180009741:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   180009745:	81 e1 00 00 00 80    	and    $0x80000000,%ecx
   18000974b:	c1 e9 1f             	shr    $0x1f,%ecx
   18000974e:	0b c1                	or     %ecx,%eax
   180009750:	89 44 24 04          	mov    %eax,0x4(%rsp)
   180009754:	eb 98                	jmp    0x1800096ee
   180009756:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000975a:	48 83 c4 18          	add    $0x18,%rsp
   18000975e:	c3                   	ret
   18000975f:	cc                   	int3
   180009760:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   180009765:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000976a:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000976f:	48 83 ec 18          	sub    $0x18,%rsp
   180009773:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180009778:	8b 40 20             	mov    0x20(%rax),%eax
   18000977b:	25 ff ff 00 00       	and    $0xffff,%eax
   180009780:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009785:	89 41 20             	mov    %eax,0x20(%rcx)
   180009788:	83 7c 24 30 00       	cmpl   $0x0,0x30(%rsp)
   18000978d:	0f 86 d1 00 00 00    	jbe    0x180009864
   180009793:	8b 44 24 30          	mov    0x30(%rsp),%eax
   180009797:	ff c8                	dec    %eax
   180009799:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000979d:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800097a2:	83 78 24 00          	cmpl   $0x0,0x24(%rax)
   1800097a6:	0f 85 8f 00 00 00    	jne    0x18000983b
   1800097ac:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800097b1:	8b 40 04             	mov    0x4(%rax),%eax
   1800097b4:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800097b9:	48 8b 49 10          	mov    0x10(%rcx),%rcx
   1800097bd:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   1800097c1:	89 04 24             	mov    %eax,(%rsp)
   1800097c4:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800097c9:	8b 40 04             	mov    0x4(%rax),%eax
   1800097cc:	ff c0                	inc    %eax
   1800097ce:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800097d3:	89 41 04             	mov    %eax,0x4(%rcx)
   1800097d6:	8b 04 24             	mov    (%rsp),%eax
   1800097d9:	c1 e0 08             	shl    $0x8,%eax
   1800097dc:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800097e1:	8b 49 20             	mov    0x20(%rcx),%ecx
   1800097e4:	0b c8                	or     %eax,%ecx
   1800097e6:	8b c1                	mov    %ecx,%eax
   1800097e8:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800097ed:	89 41 20             	mov    %eax,0x20(%rcx)
   1800097f0:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   1800097f5:	8b 40 04             	mov    0x4(%rax),%eax
   1800097f8:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   1800097fd:	48 8b 49 10          	mov    0x10(%rcx),%rcx
   180009801:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   180009805:	89 04 24             	mov    %eax,(%rsp)
   180009808:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000980d:	8b 40 04             	mov    0x4(%rax),%eax
   180009810:	ff c0                	inc    %eax
   180009812:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009817:	89 41 04             	mov    %eax,0x4(%rcx)
   18000981a:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000981f:	8b 0c 24             	mov    (%rsp),%ecx
   180009822:	8b 40 20             	mov    0x20(%rax),%eax
   180009825:	0b c1                	or     %ecx,%eax
   180009827:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000982c:	89 41 20             	mov    %eax,0x20(%rcx)
   18000982f:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180009834:	c7 40 24 10 00 00 00 	movl   $0x10,0x24(%rax)
   18000983b:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180009840:	8b 40 20             	mov    0x20(%rax),%eax
   180009843:	d1 e0                	shl    %eax
   180009845:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000984a:	89 41 20             	mov    %eax,0x20(%rcx)
   18000984d:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180009852:	8b 40 24             	mov    0x24(%rax),%eax
   180009855:	ff c8                	dec    %eax
   180009857:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000985c:	89 41 24             	mov    %eax,0x24(%rcx)
   18000985f:	e9 24 ff ff ff       	jmp    0x180009788
   180009864:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180009869:	8b 40 20             	mov    0x20(%rax),%eax
   18000986c:	c1 e8 10             	shr    $0x10,%eax
   18000986f:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   180009874:	89 01                	mov    %eax,(%rcx)
   180009876:	48 83 c4 18          	add    $0x18,%rsp
   18000987a:	c3                   	ret
   18000987b:	cc                   	int3
   18000987c:	cc                   	int3
   18000987d:	cc                   	int3
   18000987e:	cc                   	int3
   18000987f:	cc                   	int3
   180009880:	cc                   	int3
   180009881:	cc                   	int3
   180009882:	cc                   	int3
   180009883:	cc                   	int3
   180009884:	cc                   	int3
   180009885:	cc                   	int3
   180009886:	cc                   	int3
   180009887:	cc                   	int3
   180009888:	cc                   	int3
   180009889:	cc                   	int3
   18000988a:	cc                   	int3
   18000988b:	cc                   	int3
   18000988c:	cc                   	int3
   18000988d:	cc                   	int3
   18000988e:	cc                   	int3
   18000988f:	cc                   	int3
   180009890:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180009895:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000989a:	48 83 ec 68          	sub    $0x68,%rsp
   18000989e:	c7 44 24 30 00 00 00 	movl   $0x0,0x30(%rsp)
   1800098a5:	00 
   1800098a6:	c7 44 24 34 00 00 00 	movl   $0x0,0x34(%rsp)
   1800098ad:	00 
   1800098ae:	c7 44 24 50 00 00 00 	movl   $0x0,0x50(%rsp)
   1800098b5:	00 
   1800098b6:	c7 44 24 54 00 00 00 	movl   $0x0,0x54(%rsp)
   1800098bd:	00 
   1800098be:	48 8b 44 24 70       	mov    0x70(%rsp),%rax
   1800098c3:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   1800098c8:	48 8b 44 24 78       	mov    0x78(%rsp),%rax
   1800098cd:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   1800098d2:	41 b8 10 00 00 00    	mov    $0x10,%r8d
   1800098d8:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
   1800098dd:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   1800098e2:	e8 79 fe ff ff       	call   0x180009760
   1800098e7:	8b 44 24 20          	mov    0x20(%rsp),%eax
   1800098eb:	c1 e0 10             	shl    $0x10,%eax
   1800098ee:	89 44 24 48          	mov    %eax,0x48(%rsp)
   1800098f2:	41 b8 10 00 00 00    	mov    $0x10,%r8d
   1800098f8:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
   1800098fd:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   180009902:	e8 59 fe ff ff       	call   0x180009760
   180009907:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000990b:	8b 4c 24 48          	mov    0x48(%rsp),%ecx
   18000990f:	0b c8                	or     %eax,%ecx
   180009911:	8b c1                	mov    %ecx,%eax
   180009913:	89 44 24 48          	mov    %eax,0x48(%rsp)
   180009917:	8b 44 24 48          	mov    0x48(%rsp),%eax
   18000991b:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   18000991f:	0f 83 e7 00 00 00    	jae    0x180009a0c
   180009925:	41 b8 01 00 00 00    	mov    $0x1,%r8d
   18000992b:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
   180009930:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   180009935:	e8 26 fe ff ff       	call   0x180009760
   18000993a:	83 7c 24 20 00       	cmpl   $0x0,0x20(%rsp)
   18000993f:	75 35                	jne    0x180009976
   180009941:	41 b8 08 00 00 00    	mov    $0x8,%r8d
   180009947:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
   18000994c:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   180009951:	e8 0a fe ff ff       	call   0x180009760
   180009956:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000995a:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   18000995f:	0f b6 54 24 20       	movzbl 0x20(%rsp),%edx
   180009964:	88 14 01             	mov    %dl,(%rcx,%rax,1)
   180009967:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000996b:	ff c0                	inc    %eax
   18000996d:	89 44 24 30          	mov    %eax,0x30(%rsp)
   180009971:	e9 91 00 00 00       	jmp    0x180009a07
   180009976:	41 b8 0d 00 00 00    	mov    $0xd,%r8d
   18000997c:	48 8d 54 24 28       	lea    0x28(%rsp),%rdx
   180009981:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   180009986:	e8 d5 fd ff ff       	call   0x180009760
   18000998b:	41 b8 04 00 00 00    	mov    $0x4,%r8d
   180009991:	48 8d 54 24 24       	lea    0x24(%rsp),%rdx
   180009996:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   18000999b:	e8 c0 fd ff ff       	call   0x180009760
   1800099a0:	8b 44 24 28          	mov    0x28(%rsp),%eax
   1800099a4:	83 c0 03             	add    $0x3,%eax
   1800099a7:	89 44 24 28          	mov    %eax,0x28(%rsp)
   1800099ab:	8b 44 24 24          	mov    0x24(%rsp),%eax
   1800099af:	83 c0 03             	add    $0x3,%eax
   1800099b2:	89 44 24 24          	mov    %eax,0x24(%rsp)
   1800099b6:	8b 44 24 28          	mov    0x28(%rsp),%eax
   1800099ba:	8b 4c 24 30          	mov    0x30(%rsp),%ecx
   1800099be:	2b c8                	sub    %eax,%ecx
   1800099c0:	8b c1                	mov    %ecx,%eax
   1800099c2:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   1800099c6:	83 7c 24 24 00       	cmpl   $0x0,0x24(%rsp)
   1800099cb:	76 3a                	jbe    0x180009a07
   1800099cd:	8b 44 24 24          	mov    0x24(%rsp),%eax
   1800099d1:	ff c8                	dec    %eax
   1800099d3:	89 44 24 24          	mov    %eax,0x24(%rsp)
   1800099d7:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   1800099db:	8b 4c 24 30          	mov    0x30(%rsp),%ecx
   1800099df:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   1800099e4:	4c 8b 44 24 38       	mov    0x38(%rsp),%r8
   1800099e9:	41 0f b6 04 00       	movzbl (%r8,%rax,1),%eax
   1800099ee:	88 04 0a             	mov    %al,(%rdx,%rcx,1)
   1800099f1:	8b 44 24 30          	mov    0x30(%rsp),%eax
   1800099f5:	ff c0                	inc    %eax
   1800099f7:	89 44 24 30          	mov    %eax,0x30(%rsp)
   1800099fb:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   1800099ff:	ff c0                	inc    %eax
   180009a01:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   180009a05:	eb bf                	jmp    0x1800099c6
   180009a07:	e9 0b ff ff ff       	jmp    0x180009917
   180009a0c:	33 c0                	xor    %eax,%eax
   180009a0e:	48 83 c4 68          	add    $0x68,%rsp
   180009a12:	c3                   	ret
   180009a13:	cc                   	int3
   180009a14:	cc                   	int3
   180009a15:	cc                   	int3
   180009a16:	cc                   	int3
   180009a17:	cc                   	int3
   180009a18:	cc                   	int3
   180009a19:	cc                   	int3
   180009a1a:	cc                   	int3
   180009a1b:	cc                   	int3
   180009a1c:	cc                   	int3
   180009a1d:	cc                   	int3
   180009a1e:	cc                   	int3
   180009a1f:	cc                   	int3
   180009a20:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   180009a25:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180009a2a:	48 83 ec 58          	sub    $0x58,%rsp
   180009a2e:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%rsp)
   180009a35:	00 
   180009a36:	c7 44 24 48 00 00 00 	movl   $0x0,0x48(%rsp)
   180009a3d:	00 
   180009a3e:	c7 44 24 4c 00 00 00 	movl   $0x0,0x4c(%rsp)
   180009a45:	00 
   180009a46:	48 8b 44 24 60       	mov    0x60(%rsp),%rax
   180009a4b:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   180009a50:	41 b8 10 00 00 00    	mov    $0x10,%r8d
   180009a56:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
   180009a5b:	48 8d 4c 24 28       	lea    0x28(%rsp),%rcx
   180009a60:	e8 fb fc ff ff       	call   0x180009760
   180009a65:	8b 44 24 20          	mov    0x20(%rsp),%eax
   180009a69:	c1 e0 10             	shl    $0x10,%eax
   180009a6c:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180009a71:	89 01                	mov    %eax,(%rcx)
   180009a73:	41 b8 10 00 00 00    	mov    $0x10,%r8d
   180009a79:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
   180009a7e:	48 8d 4c 24 28       	lea    0x28(%rsp),%rcx
   180009a83:	e8 d8 fc ff ff       	call   0x180009760
   180009a88:	48 8b 44 24 68       	mov    0x68(%rsp),%rax
   180009a8d:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   180009a91:	8b 00                	mov    (%rax),%eax
   180009a93:	0b c1                	or     %ecx,%eax
   180009a95:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   180009a9a:	89 01                	mov    %eax,(%rcx)
   180009a9c:	33 c0                	xor    %eax,%eax
   180009a9e:	48 83 c4 58          	add    $0x58,%rsp
   180009aa2:	c3                   	ret
   180009aa3:	cc                   	int3
   180009aa4:	cc                   	int3
   180009aa5:	cc                   	int3
   180009aa6:	cc                   	int3
   180009aa7:	cc                   	int3
   180009aa8:	cc                   	int3
   180009aa9:	cc                   	int3
   180009aaa:	cc                   	int3
   180009aab:	cc                   	int3
   180009aac:	cc                   	int3
   180009aad:	cc                   	int3
   180009aae:	cc                   	int3
   180009aaf:	cc                   	int3
   180009ab0:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   180009ab5:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   180009aba:	89 54 24 10          	mov    %edx,0x10(%rsp)
   180009abe:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   180009ac3:	48 83 ec 38          	sub    $0x38,%rsp
   180009ac7:	8b 44 24 48          	mov    0x48(%rsp),%eax
   180009acb:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   180009ad0:	48 03 c8             	add    %rax,%rcx
   180009ad3:	48 8b c1             	mov    %rcx,%rax
   180009ad6:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   180009adb:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   180009ae0:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
   180009ae6:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   180009aeb:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   180009af0:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   180009af5:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009afa:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009aff:	0f b6 00             	movzbl (%rax),%eax
   180009b02:	83 f8 11             	cmp    $0x11,%eax
   180009b05:	7e 62                	jle    0x180009b69
   180009b07:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009b0c:	0f b6 00             	movzbl (%rax),%eax
   180009b0f:	83 e8 11             	sub    $0x11,%eax
   180009b12:	89 04 24             	mov    %eax,(%rsp)
   180009b15:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009b1a:	48 ff c0             	inc    %rax
   180009b1d:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009b22:	83 3c 24 04          	cmpl   $0x4,(%rsp)
   180009b26:	73 05                	jae    0x180009b2d
   180009b28:	e9 ba 05 00 00       	jmp    0x18000a0e7
   180009b2d:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009b32:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180009b37:	0f b6 09             	movzbl (%rcx),%ecx
   180009b3a:	88 08                	mov    %cl,(%rax)
   180009b3c:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009b41:	48 ff c0             	inc    %rax
   180009b44:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   180009b49:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009b4e:	48 ff c0             	inc    %rax
   180009b51:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009b56:	8b 04 24             	mov    (%rsp),%eax
   180009b59:	ff c8                	dec    %eax
   180009b5b:	89 04 24             	mov    %eax,(%rsp)
   180009b5e:	83 3c 24 00          	cmpl   $0x0,(%rsp)
   180009b62:	77 c9                	ja     0x180009b2d
   180009b64:	e9 2b 01 00 00       	jmp    0x180009c94
   180009b69:	33 c0                	xor    %eax,%eax
   180009b6b:	83 f8 01             	cmp    $0x1,%eax
   180009b6e:	0f 84 cc 05 00 00    	je     0x18000a140
   180009b74:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009b79:	0f b6 00             	movzbl (%rax),%eax
   180009b7c:	89 04 24             	mov    %eax,(%rsp)
   180009b7f:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009b84:	48 ff c0             	inc    %rax
   180009b87:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009b8c:	83 3c 24 10          	cmpl   $0x10,(%rsp)
   180009b90:	72 05                	jb     0x180009b97
   180009b92:	e9 f0 01 00 00       	jmp    0x180009d87
   180009b97:	83 3c 24 00          	cmpl   $0x0,(%rsp)
   180009b9b:	75 45                	jne    0x180009be2
   180009b9d:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009ba2:	0f b6 00             	movzbl (%rax),%eax
   180009ba5:	85 c0                	test   %eax,%eax
   180009ba7:	75 1a                	jne    0x180009bc3
   180009ba9:	8b 04 24             	mov    (%rsp),%eax
   180009bac:	05 ff 00 00 00       	add    $0xff,%eax
   180009bb1:	89 04 24             	mov    %eax,(%rsp)
   180009bb4:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009bb9:	48 ff c0             	inc    %rax
   180009bbc:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009bc1:	eb da                	jmp    0x180009b9d
   180009bc3:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009bc8:	0f b6 00             	movzbl (%rax),%eax
   180009bcb:	8b 0c 24             	mov    (%rsp),%ecx
   180009bce:	8d 44 01 0f          	lea    0xf(%rcx,%rax,1),%eax
   180009bd2:	89 04 24             	mov    %eax,(%rsp)
   180009bd5:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009bda:	48 ff c0             	inc    %rax
   180009bdd:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009be2:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009be7:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180009bec:	0f b6 09             	movzbl (%rcx),%ecx
   180009bef:	88 08                	mov    %cl,(%rax)
   180009bf1:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009bf6:	48 ff c0             	inc    %rax
   180009bf9:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   180009bfe:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009c03:	48 ff c0             	inc    %rax
   180009c06:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009c0b:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009c10:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180009c15:	0f b6 09             	movzbl (%rcx),%ecx
   180009c18:	88 08                	mov    %cl,(%rax)
   180009c1a:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009c1f:	48 ff c0             	inc    %rax
   180009c22:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   180009c27:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009c2c:	48 ff c0             	inc    %rax
   180009c2f:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009c34:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009c39:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180009c3e:	0f b6 09             	movzbl (%rcx),%ecx
   180009c41:	88 08                	mov    %cl,(%rax)
   180009c43:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009c48:	48 ff c0             	inc    %rax
   180009c4b:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   180009c50:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009c55:	48 ff c0             	inc    %rax
   180009c58:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009c5d:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009c62:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180009c67:	0f b6 09             	movzbl (%rcx),%ecx
   180009c6a:	88 08                	mov    %cl,(%rax)
   180009c6c:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009c71:	48 ff c0             	inc    %rax
   180009c74:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   180009c79:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009c7e:	48 ff c0             	inc    %rax
   180009c81:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009c86:	8b 04 24             	mov    (%rsp),%eax
   180009c89:	ff c8                	dec    %eax
   180009c8b:	89 04 24             	mov    %eax,(%rsp)
   180009c8e:	83 3c 24 00          	cmpl   $0x0,(%rsp)
   180009c92:	77 c9                	ja     0x180009c5d
   180009c94:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009c99:	0f b6 00             	movzbl (%rax),%eax
   180009c9c:	89 04 24             	mov    %eax,(%rsp)
   180009c9f:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009ca4:	48 ff c0             	inc    %rax
   180009ca7:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009cac:	83 3c 24 10          	cmpl   $0x10,(%rsp)
   180009cb0:	72 05                	jb     0x180009cb7
   180009cb2:	e9 d0 00 00 00       	jmp    0x180009d87
   180009cb7:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009cbc:	48 2d 01 08 00 00    	sub    $0x801,%rax
   180009cc2:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009cc7:	8b 04 24             	mov    (%rsp),%eax
   180009cca:	c1 e8 02             	shr    $0x2,%eax
   180009ccd:	8b c0                	mov    %eax,%eax
   180009ccf:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009cd4:	48 2b c8             	sub    %rax,%rcx
   180009cd7:	48 8b c1             	mov    %rcx,%rax
   180009cda:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009cdf:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009ce4:	0f b6 00             	movzbl (%rax),%eax
   180009ce7:	c1 e0 02             	shl    $0x2,%eax
   180009cea:	48 98                	cltq
   180009cec:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009cf1:	48 2b c8             	sub    %rax,%rcx
   180009cf4:	48 8b c1             	mov    %rcx,%rax
   180009cf7:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009cfc:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009d01:	48 ff c0             	inc    %rax
   180009d04:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009d09:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009d0e:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009d13:	0f b6 09             	movzbl (%rcx),%ecx
   180009d16:	88 08                	mov    %cl,(%rax)
   180009d18:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009d1d:	48 ff c0             	inc    %rax
   180009d20:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   180009d25:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180009d2a:	48 ff c0             	inc    %rax
   180009d2d:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009d32:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009d37:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009d3c:	0f b6 09             	movzbl (%rcx),%ecx
   180009d3f:	88 08                	mov    %cl,(%rax)
   180009d41:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009d46:	48 ff c0             	inc    %rax
   180009d49:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   180009d4e:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180009d53:	48 ff c0             	inc    %rax
   180009d56:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009d5b:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009d60:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009d65:	0f b6 09             	movzbl (%rcx),%ecx
   180009d68:	88 08                	mov    %cl,(%rax)
   180009d6a:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009d6f:	48 ff c0             	inc    %rax
   180009d72:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   180009d77:	e9 4b 03 00 00       	jmp    0x18000a0c7
   180009d7c:	33 c0                	xor    %eax,%eax
   180009d7e:	83 f8 01             	cmp    $0x1,%eax
   180009d81:	0f 84 b4 03 00 00    	je     0x18000a13b
   180009d87:	83 3c 24 40          	cmpl   $0x40,(%rsp)
   180009d8b:	72 67                	jb     0x180009df4
   180009d8d:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009d92:	48 ff c8             	dec    %rax
   180009d95:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009d9a:	8b 04 24             	mov    (%rsp),%eax
   180009d9d:	c1 e8 02             	shr    $0x2,%eax
   180009da0:	83 e0 07             	and    $0x7,%eax
   180009da3:	8b c0                	mov    %eax,%eax
   180009da5:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009daa:	48 2b c8             	sub    %rax,%rcx
   180009dad:	48 8b c1             	mov    %rcx,%rax
   180009db0:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009db5:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009dba:	0f b6 00             	movzbl (%rax),%eax
   180009dbd:	c1 e0 03             	shl    $0x3,%eax
   180009dc0:	48 98                	cltq
   180009dc2:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009dc7:	48 2b c8             	sub    %rax,%rcx
   180009dca:	48 8b c1             	mov    %rcx,%rax
   180009dcd:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009dd2:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009dd7:	48 ff c0             	inc    %rax
   180009dda:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009ddf:	8b 04 24             	mov    (%rsp),%eax
   180009de2:	c1 e8 05             	shr    $0x5,%eax
   180009de5:	ff c8                	dec    %eax
   180009de7:	89 04 24             	mov    %eax,(%rsp)
   180009dea:	e9 4f 02 00 00       	jmp    0x18000a03e
   180009def:	e9 4a 02 00 00       	jmp    0x18000a03e
   180009df4:	83 3c 24 20          	cmpl   $0x20,(%rsp)
   180009df8:	0f 82 b2 00 00 00    	jb     0x180009eb0
   180009dfe:	8b 04 24             	mov    (%rsp),%eax
   180009e01:	83 e0 1f             	and    $0x1f,%eax
   180009e04:	89 04 24             	mov    %eax,(%rsp)
   180009e07:	83 3c 24 00          	cmpl   $0x0,(%rsp)
   180009e0b:	75 45                	jne    0x180009e52
   180009e0d:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009e12:	0f b6 00             	movzbl (%rax),%eax
   180009e15:	85 c0                	test   %eax,%eax
   180009e17:	75 1a                	jne    0x180009e33
   180009e19:	8b 04 24             	mov    (%rsp),%eax
   180009e1c:	05 ff 00 00 00       	add    $0xff,%eax
   180009e21:	89 04 24             	mov    %eax,(%rsp)
   180009e24:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009e29:	48 ff c0             	inc    %rax
   180009e2c:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009e31:	eb da                	jmp    0x180009e0d
   180009e33:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009e38:	0f b6 00             	movzbl (%rax),%eax
   180009e3b:	8b 0c 24             	mov    (%rsp),%ecx
   180009e3e:	8d 44 01 1f          	lea    0x1f(%rcx,%rax,1),%eax
   180009e42:	89 04 24             	mov    %eax,(%rsp)
   180009e45:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009e4a:	48 ff c0             	inc    %rax
   180009e4d:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009e52:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009e57:	48 ff c8             	dec    %rax
   180009e5a:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009e5f:	b8 01 00 00 00       	mov    $0x1,%eax
   180009e64:	48 6b c0 00          	imul   $0x0,%rax,%rax
   180009e68:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180009e6d:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   180009e71:	c1 f8 02             	sar    $0x2,%eax
   180009e74:	b9 01 00 00 00       	mov    $0x1,%ecx
   180009e79:	48 6b c9 01          	imul   $0x1,%rcx,%rcx
   180009e7d:	48 8b 54 24 10       	mov    0x10(%rsp),%rdx
   180009e82:	0f b6 0c 0a          	movzbl (%rdx,%rcx,1),%ecx
   180009e86:	c1 e1 06             	shl    $0x6,%ecx
   180009e89:	03 c1                	add    %ecx,%eax
   180009e8b:	48 98                	cltq
   180009e8d:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009e92:	48 2b c8             	sub    %rax,%rcx
   180009e95:	48 8b c1             	mov    %rcx,%rax
   180009e98:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009e9d:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009ea2:	48 83 c0 02          	add    $0x2,%rax
   180009ea6:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009eab:	e9 8e 01 00 00       	jmp    0x18000a03e
   180009eb0:	83 3c 24 10          	cmpl   $0x10,(%rsp)
   180009eb4:	0f 82 eb 00 00 00    	jb     0x180009fa5
   180009eba:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009ebf:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009ec4:	8b 04 24             	mov    (%rsp),%eax
   180009ec7:	83 e0 08             	and    $0x8,%eax
   180009eca:	c1 e0 0b             	shl    $0xb,%eax
   180009ecd:	8b c0                	mov    %eax,%eax
   180009ecf:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009ed4:	48 2b c8             	sub    %rax,%rcx
   180009ed7:	48 8b c1             	mov    %rcx,%rax
   180009eda:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009edf:	8b 04 24             	mov    (%rsp),%eax
   180009ee2:	83 e0 07             	and    $0x7,%eax
   180009ee5:	89 04 24             	mov    %eax,(%rsp)
   180009ee8:	83 3c 24 00          	cmpl   $0x0,(%rsp)
   180009eec:	75 45                	jne    0x180009f33
   180009eee:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009ef3:	0f b6 00             	movzbl (%rax),%eax
   180009ef6:	85 c0                	test   %eax,%eax
   180009ef8:	75 1a                	jne    0x180009f14
   180009efa:	8b 04 24             	mov    (%rsp),%eax
   180009efd:	05 ff 00 00 00       	add    $0xff,%eax
   180009f02:	89 04 24             	mov    %eax,(%rsp)
   180009f05:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009f0a:	48 ff c0             	inc    %rax
   180009f0d:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009f12:	eb da                	jmp    0x180009eee
   180009f14:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009f19:	0f b6 00             	movzbl (%rax),%eax
   180009f1c:	8b 0c 24             	mov    (%rsp),%ecx
   180009f1f:	8d 44 01 07          	lea    0x7(%rcx,%rax,1),%eax
   180009f23:	89 04 24             	mov    %eax,(%rsp)
   180009f26:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009f2b:	48 ff c0             	inc    %rax
   180009f2e:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009f33:	b8 01 00 00 00       	mov    $0x1,%eax
   180009f38:	48 6b c0 00          	imul   $0x0,%rax,%rax
   180009f3c:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   180009f41:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   180009f45:	c1 f8 02             	sar    $0x2,%eax
   180009f48:	b9 01 00 00 00       	mov    $0x1,%ecx
   180009f4d:	48 6b c9 01          	imul   $0x1,%rcx,%rcx
   180009f51:	48 8b 54 24 10       	mov    0x10(%rsp),%rdx
   180009f56:	0f b6 0c 0a          	movzbl (%rdx,%rcx,1),%ecx
   180009f5a:	c1 e1 06             	shl    $0x6,%ecx
   180009f5d:	03 c1                	add    %ecx,%eax
   180009f5f:	48 98                	cltq
   180009f61:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009f66:	48 2b c8             	sub    %rax,%rcx
   180009f69:	48 8b c1             	mov    %rcx,%rax
   180009f6c:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009f71:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009f76:	48 83 c0 02          	add    $0x2,%rax
   180009f7a:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009f7f:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009f84:	48 39 44 24 20       	cmp    %rax,0x20(%rsp)
   180009f89:	75 05                	jne    0x180009f90
   180009f8b:	e9 b0 01 00 00       	jmp    0x18000a140
   180009f90:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   180009f95:	48 2d 00 40 00 00    	sub    $0x4000,%rax
   180009f9b:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009fa0:	e9 99 00 00 00       	jmp    0x18000a03e
   180009fa5:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009faa:	48 ff c8             	dec    %rax
   180009fad:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009fb2:	8b 04 24             	mov    (%rsp),%eax
   180009fb5:	c1 e8 02             	shr    $0x2,%eax
   180009fb8:	8b c0                	mov    %eax,%eax
   180009fba:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009fbf:	48 2b c8             	sub    %rax,%rcx
   180009fc2:	48 8b c1             	mov    %rcx,%rax
   180009fc5:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009fca:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009fcf:	0f b6 00             	movzbl (%rax),%eax
   180009fd2:	c1 e0 02             	shl    $0x2,%eax
   180009fd5:	48 98                	cltq
   180009fd7:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009fdc:	48 2b c8             	sub    %rax,%rcx
   180009fdf:	48 8b c1             	mov    %rcx,%rax
   180009fe2:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   180009fe7:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   180009fec:	48 ff c0             	inc    %rax
   180009fef:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   180009ff4:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   180009ff9:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   180009ffe:	0f b6 09             	movzbl (%rcx),%ecx
   18000a001:	88 08                	mov    %cl,(%rax)
   18000a003:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   18000a008:	48 ff c0             	inc    %rax
   18000a00b:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   18000a010:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000a015:	48 ff c0             	inc    %rax
   18000a018:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000a01d:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   18000a022:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000a027:	0f b6 09             	movzbl (%rcx),%ecx
   18000a02a:	88 08                	mov    %cl,(%rax)
   18000a02c:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   18000a031:	48 ff c0             	inc    %rax
   18000a034:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   18000a039:	e9 89 00 00 00       	jmp    0x18000a0c7
   18000a03e:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   18000a043:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000a048:	0f b6 09             	movzbl (%rcx),%ecx
   18000a04b:	88 08                	mov    %cl,(%rax)
   18000a04d:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   18000a052:	48 ff c0             	inc    %rax
   18000a055:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   18000a05a:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000a05f:	48 ff c0             	inc    %rax
   18000a062:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000a067:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   18000a06c:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000a071:	0f b6 09             	movzbl (%rcx),%ecx
   18000a074:	88 08                	mov    %cl,(%rax)
   18000a076:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   18000a07b:	48 ff c0             	inc    %rax
   18000a07e:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   18000a083:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000a088:	48 ff c0             	inc    %rax
   18000a08b:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000a090:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   18000a095:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000a09a:	0f b6 09             	movzbl (%rcx),%ecx
   18000a09d:	88 08                	mov    %cl,(%rax)
   18000a09f:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   18000a0a4:	48 ff c0             	inc    %rax
   18000a0a7:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   18000a0ac:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000a0b1:	48 ff c0             	inc    %rax
   18000a0b4:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000a0b9:	8b 04 24             	mov    (%rsp),%eax
   18000a0bc:	ff c8                	dec    %eax
   18000a0be:	89 04 24             	mov    %eax,(%rsp)
   18000a0c1:	83 3c 24 00          	cmpl   $0x0,(%rsp)
   18000a0c5:	77 c9                	ja     0x18000a090
   18000a0c7:	b8 01 00 00 00       	mov    $0x1,%eax
   18000a0cc:	48 6b c0 fe          	imul   $0xfffffffffffffffe,%rax,%rax
   18000a0d0:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   18000a0d5:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   18000a0d9:	83 e0 03             	and    $0x3,%eax
   18000a0dc:	89 04 24             	mov    %eax,(%rsp)
   18000a0df:	83 3c 24 00          	cmpl   $0x0,(%rsp)
   18000a0e3:	75 02                	jne    0x18000a0e7
   18000a0e5:	eb 54                	jmp    0x18000a13b
   18000a0e7:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   18000a0ec:	48 8b 4c 24 10       	mov    0x10(%rsp),%rcx
   18000a0f1:	0f b6 09             	movzbl (%rcx),%ecx
   18000a0f4:	88 08                	mov    %cl,(%rax)
   18000a0f6:	48 8b 44 24 18       	mov    0x18(%rsp),%rax
   18000a0fb:	48 ff c0             	inc    %rax
   18000a0fe:	48 89 44 24 18       	mov    %rax,0x18(%rsp)
   18000a103:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   18000a108:	48 ff c0             	inc    %rax
   18000a10b:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   18000a110:	8b 04 24             	mov    (%rsp),%eax
   18000a113:	ff c8                	dec    %eax
   18000a115:	89 04 24             	mov    %eax,(%rsp)
   18000a118:	83 3c 24 00          	cmpl   $0x0,(%rsp)
   18000a11c:	77 c9                	ja     0x18000a0e7
   18000a11e:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   18000a123:	0f b6 00             	movzbl (%rax),%eax
   18000a126:	89 04 24             	mov    %eax,(%rsp)
   18000a129:	48 8b 44 24 10       	mov    0x10(%rsp),%rax
   18000a12e:	48 ff c0             	inc    %rax
   18000a131:	48 89 44 24 10       	mov    %rax,0x10(%rsp)
   18000a136:	e9 41 fc ff ff       	jmp    0x180009d7c
   18000a13b:	e9 29 fa ff ff       	jmp    0x180009b69
   18000a140:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   18000a145:	48 8b 4c 24 18       	mov    0x18(%rsp),%rcx
   18000a14a:	48 2b c8             	sub    %rax,%rcx
   18000a14d:	48 8b c1             	mov    %rcx,%rax
   18000a150:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   18000a155:	89 01                	mov    %eax,(%rcx)
   18000a157:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   18000a15c:	48 39 44 24 10       	cmp    %rax,0x10(%rsp)
   18000a161:	75 0a                	jne    0x18000a16d
   18000a163:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%rsp)
   18000a16a:	00 
   18000a16b:	eb 26                	jmp    0x18000a193
   18000a16d:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   18000a172:	48 39 44 24 10       	cmp    %rax,0x10(%rsp)
   18000a177:	73 0a                	jae    0x18000a183
   18000a179:	c7 44 24 04 f8 ff ff 	movl   $0xfffffff8,0x4(%rsp)
   18000a180:	ff 
   18000a181:	eb 08                	jmp    0x18000a18b
   18000a183:	c7 44 24 04 fc ff ff 	movl   $0xfffffffc,0x4(%rsp)
   18000a18a:	ff 
   18000a18b:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000a18f:	89 44 24 08          	mov    %eax,0x8(%rsp)
   18000a193:	8b 44 24 08          	mov    0x8(%rsp),%eax
   18000a197:	48 83 c4 38          	add    $0x38,%rsp
   18000a19b:	c3                   	ret
   18000a19c:	cc                   	int3
   18000a19d:	cc                   	int3
   18000a19e:	cc                   	int3
   18000a19f:	cc                   	int3
   18000a1a0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000a1a5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000a1aa:	48 83 ec 38          	sub    $0x38,%rsp
   18000a1ae:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%rsp)
   18000a1b5:	00 
   18000a1b6:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a1bb:	c7 80 d0 08 00 00 00 	movl   $0x0,0x8d0(%rax)
   18000a1c2:	00 00 00 
   18000a1c5:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a1ca:	e8 61 cb ff ff       	call   0x180006d30
   18000a1cf:	88 44 24 20          	mov    %al,0x20(%rsp)
   18000a1d3:	0f b6 44 24 20       	movzbl 0x20(%rsp),%eax
   18000a1d8:	3d ff 00 00 00       	cmp    $0xff,%eax
   18000a1dd:	0f 84 32 03 00 00    	je     0x18000a515
   18000a1e3:	83 3d 62 a5 00 00 00 	cmpl   $0x0,0xa562(%rip)        # 0x18001474c
   18000a1ea:	0f 85 25 03 00 00    	jne    0x18000a515
   18000a1f0:	0f b6 44 24 20       	movzbl 0x20(%rsp),%eax
   18000a1f5:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000a1f9:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000a1fd:	ff c8                	dec    %eax
   18000a1ff:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000a203:	83 7c 24 28 0a       	cmpl   $0xa,0x28(%rsp)
   18000a208:	0f 87 02 03 00 00    	ja     0x18000a510
   18000a20e:	48 63 44 24 28       	movslq 0x28(%rsp),%rax
   18000a213:	48 8d 0d e6 5d ff ff 	lea    -0xa21a(%rip),%rcx        # 0x180000000
   18000a21a:	8b 84 81 88 a5 00 00 	mov    0xa588(%rcx,%rax,4),%eax
   18000a221:	48 03 c1             	add    %rcx,%rax
   18000a224:	ff e0                	jmp    *%rax
   18000a226:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a22b:	e8 50 cb ff ff       	call   0x180006d80
   18000a230:	8b c0                	mov    %eax,%eax
   18000a232:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a237:	48 89 81 b0 08 00 00 	mov    %rax,0x8b0(%rcx)
   18000a23e:	e9 cd 02 00 00       	jmp    0x18000a510
   18000a243:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a248:	e8 33 cb ff ff       	call   0x180006d80
   18000a24d:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a252:	8b 89 20 03 00 00    	mov    0x320(%rcx),%ecx
   18000a258:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   18000a25d:	89 04 ca             	mov    %eax,(%rdx,%rcx,8)
   18000a260:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a265:	e8 16 cb ff ff       	call   0x180006d80
   18000a26a:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a26f:	8b 89 20 03 00 00    	mov    0x320(%rcx),%ecx
   18000a275:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   18000a27a:	89 44 ca 04          	mov    %eax,0x4(%rdx,%rcx,8)
   18000a27e:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a283:	8b 80 20 03 00 00    	mov    0x320(%rax),%eax
   18000a289:	ff c0                	inc    %eax
   18000a28b:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a290:	89 81 20 03 00 00    	mov    %eax,0x320(%rcx)
   18000a296:	e9 75 02 00 00       	jmp    0x18000a510
   18000a29b:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a2a0:	e8 7b cc ff ff       	call   0x180006f20
   18000a2a5:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a2aa:	8b 89 a0 08 00 00    	mov    0x8a0(%rcx),%ecx
   18000a2b0:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   18000a2b5:	48 89 84 ca 80 05 00 	mov    %rax,0x580(%rdx,%rcx,8)
   18000a2bc:	00 
   18000a2bd:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a2c2:	8b 80 a0 08 00 00    	mov    0x8a0(%rax),%eax
   18000a2c8:	ff c0                	inc    %eax
   18000a2ca:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a2cf:	89 81 a0 08 00 00    	mov    %eax,0x8a0(%rcx)
   18000a2d5:	e9 36 02 00 00       	jmp    0x18000a510
   18000a2da:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%rsp)
   18000a2e1:	00 
   18000a2e2:	eb 0a                	jmp    0x18000a2ee
   18000a2e4:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000a2e8:	ff c0                	inc    %eax
   18000a2ea:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000a2ee:	83 7c 24 2c 06       	cmpl   $0x6,0x2c(%rsp)
   18000a2f3:	73 2f                	jae    0x18000a324
   18000a2f5:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a2fa:	e8 31 ca ff ff       	call   0x180006d30
   18000a2ff:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a304:	8b 89 7c 05 00 00    	mov    0x57c(%rcx),%ecx
   18000a30a:	48 6b c9 06          	imul   $0x6,%rcx,%rcx
   18000a30e:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   18000a313:	48 8d 8c 0a 24 03 00 	lea    0x324(%rdx,%rcx,1),%rcx
   18000a31a:	00 
   18000a31b:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000a31f:	88 04 11             	mov    %al,(%rcx,%rdx,1)
   18000a322:	eb c0                	jmp    0x18000a2e4
   18000a324:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a329:	8b 80 7c 05 00 00    	mov    0x57c(%rax),%eax
   18000a32f:	ff c0                	inc    %eax
   18000a331:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a336:	89 81 7c 05 00 00    	mov    %eax,0x57c(%rcx)
   18000a33c:	e9 cf 01 00 00       	jmp    0x18000a510
   18000a341:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a346:	e8 d5 cb ff ff       	call   0x180006f20
   18000a34b:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a350:	8b 89 08 0c 00 00    	mov    0xc08(%rcx),%ecx
   18000a356:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   18000a35b:	48 89 84 ca e8 08 00 	mov    %rax,0x8e8(%rdx,%rcx,8)
   18000a362:	00 
   18000a363:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a368:	8b 80 08 0c 00 00    	mov    0xc08(%rax),%eax
   18000a36e:	ff c0                	inc    %eax
   18000a370:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a375:	89 81 08 0c 00 00    	mov    %eax,0xc08(%rcx)
   18000a37b:	e9 90 01 00 00       	jmp    0x18000a510
   18000a380:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a385:	e8 96 cb ff ff       	call   0x180006f20
   18000a38a:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a38f:	48 89 81 b8 08 00 00 	mov    %rax,0x8b8(%rcx)
   18000a396:	e9 75 01 00 00       	jmp    0x18000a510
   18000a39b:	83 7c 24 24 00       	cmpl   $0x0,0x24(%rsp)
   18000a3a0:	75 42                	jne    0x18000a3e4
   18000a3a2:	c7 44 24 24 0a 00 00 	movl   $0xa,0x24(%rsp)
   18000a3a9:	00 
   18000a3aa:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000a3ae:	48 c1 e0 03          	shl    $0x3,%rax
   18000a3b2:	48 8b c8             	mov    %rax,%rcx
   18000a3b5:	e8 14 31 00 00       	call   0x18000d4ce
   18000a3ba:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a3bf:	48 89 81 c0 08 00 00 	mov    %rax,0x8c0(%rcx)
   18000a3c6:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000a3ca:	48 c1 e0 03          	shl    $0x3,%rax
   18000a3ce:	48 8b c8             	mov    %rax,%rcx
   18000a3d1:	e8 f8 30 00 00       	call   0x18000d4ce
   18000a3d6:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a3db:	48 89 81 c8 08 00 00 	mov    %rax,0x8c8(%rcx)
   18000a3e2:	eb 6c                	jmp    0x18000a450
   18000a3e4:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a3e9:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000a3ed:	39 88 d0 08 00 00    	cmp    %ecx,0x8d0(%rax)
   18000a3f3:	75 5b                	jne    0x18000a450
   18000a3f5:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000a3f9:	83 c0 0a             	add    $0xa,%eax
   18000a3fc:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000a400:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000a404:	48 c1 e0 03          	shl    $0x3,%rax
   18000a408:	48 8b d0             	mov    %rax,%rdx
   18000a40b:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a410:	48 8b 88 c0 08 00 00 	mov    0x8c0(%rax),%rcx
   18000a417:	e8 b8 30 00 00       	call   0x18000d4d4
   18000a41c:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a421:	48 89 81 c0 08 00 00 	mov    %rax,0x8c0(%rcx)
   18000a428:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000a42c:	48 c1 e0 03          	shl    $0x3,%rax
   18000a430:	48 8b d0             	mov    %rax,%rdx
   18000a433:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a438:	48 8b 88 c8 08 00 00 	mov    0x8c8(%rax),%rcx
   18000a43f:	e8 90 30 00 00       	call   0x18000d4d4
   18000a444:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a449:	48 89 81 c8 08 00 00 	mov    %rax,0x8c8(%rcx)
   18000a450:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a455:	e8 c6 ca ff ff       	call   0x180006f20
   18000a45a:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a45f:	8b 89 d0 08 00 00    	mov    0x8d0(%rcx),%ecx
   18000a465:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   18000a46a:	48 8b 92 c0 08 00 00 	mov    0x8c0(%rdx),%rdx
   18000a471:	48 89 04 ca          	mov    %rax,(%rdx,%rcx,8)
   18000a475:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a47a:	e8 a1 ca ff ff       	call   0x180006f20
   18000a47f:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a484:	8b 89 d0 08 00 00    	mov    0x8d0(%rcx),%ecx
   18000a48a:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   18000a48f:	48 8b 92 c8 08 00 00 	mov    0x8c8(%rdx),%rdx
   18000a496:	48 89 04 ca          	mov    %rax,(%rdx,%rcx,8)
   18000a49a:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a49f:	8b 80 d0 08 00 00    	mov    0x8d0(%rax),%eax
   18000a4a5:	ff c0                	inc    %eax
   18000a4a7:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a4ac:	89 81 d0 08 00 00    	mov    %eax,0x8d0(%rcx)
   18000a4b2:	eb 5c                	jmp    0x18000a510
   18000a4b4:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a4b9:	e8 62 ca ff ff       	call   0x180006f20
   18000a4be:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a4c3:	48 89 81 d8 08 00 00 	mov    %rax,0x8d8(%rcx)
   18000a4ca:	eb 44                	jmp    0x18000a510
   18000a4cc:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a4d1:	e8 aa c8 ff ff       	call   0x180006d80
   18000a4d6:	8b c0                	mov    %eax,%eax
   18000a4d8:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a4dd:	48 89 81 a8 08 00 00 	mov    %rax,0x8a8(%rcx)
   18000a4e4:	eb 2a                	jmp    0x18000a510
   18000a4e6:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a4eb:	e8 90 c8 ff ff       	call   0x180006d80
   18000a4f0:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a4f5:	89 81 e0 08 00 00    	mov    %eax,0x8e0(%rcx)
   18000a4fb:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000a500:	e8 7b c8 ff ff       	call   0x180006d80
   18000a505:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a50a:	89 81 e4 08 00 00    	mov    %eax,0x8e4(%rcx)
   18000a510:	e9 b0 fc ff ff       	jmp    0x18000a1c5
   18000a515:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a51a:	83 b8 d0 08 00 00 00 	cmpl   $0x0,0x8d0(%rax)
   18000a521:	74 5e                	je     0x18000a581
   18000a523:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a528:	8b 80 d0 08 00 00    	mov    0x8d0(%rax),%eax
   18000a52e:	48 c1 e0 03          	shl    $0x3,%rax
   18000a532:	48 8b d0             	mov    %rax,%rdx
   18000a535:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a53a:	48 8b 88 c0 08 00 00 	mov    0x8c0(%rax),%rcx
   18000a541:	e8 8e 2f 00 00       	call   0x18000d4d4
   18000a546:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a54b:	48 89 81 c0 08 00 00 	mov    %rax,0x8c0(%rcx)
   18000a552:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a557:	8b 80 d0 08 00 00    	mov    0x8d0(%rax),%eax
   18000a55d:	48 c1 e0 03          	shl    $0x3,%rax
   18000a561:	48 8b d0             	mov    %rax,%rdx
   18000a564:	48 8b 44 24 48       	mov    0x48(%rsp),%rax
   18000a569:	48 8b 88 c8 08 00 00 	mov    0x8c8(%rax),%rcx
   18000a570:	e8 5f 2f 00 00       	call   0x18000d4d4
   18000a575:	48 8b 4c 24 48       	mov    0x48(%rsp),%rcx
   18000a57a:	48 89 81 c8 08 00 00 	mov    %rax,0x8c8(%rcx)
   18000a581:	48 83 c4 38          	add    $0x38,%rsp
   18000a585:	c3                   	ret
   18000a586:	66 90                	xchg   %ax,%ax
   18000a588:	43 a2 00 00 9b a2 00 	rex.XB movabs %al,0xa2da0000a29b0000
   18000a58f:	00 da a2 
   18000a592:	00 00                	add    %al,(%rax)
   18000a594:	cc                   	int3
   18000a595:	a4                   	movsb  %ds:(%rsi),%es:(%rdi)
   18000a596:	00 00                	add    %al,(%rax)
   18000a598:	10 a5 00 00 26 a2    	adc    %ah,-0x5dda0000(%rbp)
   18000a59e:	00 00                	add    %al,(%rax)
   18000a5a0:	80 a3 00 00 9b a3 00 	andb   $0x0,-0x5c650000(%rbx)
   18000a5a7:	00 b4 a4 00 00 e6 a4 	add    %dh,-0x5b1a0000(%rsp,%riz,4)
   18000a5ae:	00 00                	add    %al,(%rax)
   18000a5b0:	41 a3 00 00 cc cc cc 	rex.B movabs %eax,0xcccccccccccc0000
   18000a5b7:	cc cc cc 
   18000a5ba:	cc                   	int3
   18000a5bb:	cc                   	int3
   18000a5bc:	cc                   	int3
   18000a5bd:	cc                   	int3
   18000a5be:	cc                   	int3
   18000a5bf:	cc                   	int3
   18000a5c0:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000a5c5:	48 83 ec 28          	sub    $0x28,%rsp
   18000a5c9:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   18000a5cf:	74 3a                	je     0x18000a60b
   18000a5d1:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000a5d6:	83 b8 d0 08 00 00 00 	cmpl   $0x0,0x8d0(%rax)
   18000a5dd:	74 22                	je     0x18000a601
   18000a5df:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000a5e4:	48 8b 88 c0 08 00 00 	mov    0x8c0(%rax),%rcx
   18000a5eb:	e8 ea 2e 00 00       	call   0x18000d4da
   18000a5f0:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000a5f5:	48 8b 88 c8 08 00 00 	mov    0x8c8(%rax),%rcx
   18000a5fc:	e8 d9 2e 00 00       	call   0x18000d4da
   18000a601:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000a606:	e8 cf 2e 00 00       	call   0x18000d4da
   18000a60b:	48 83 c4 28          	add    $0x28,%rsp
   18000a60f:	c3                   	ret
   18000a610:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000a615:	48 83 ec 28          	sub    $0x28,%rsp
   18000a619:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000a61e:	ff 15 04 4c 00 00    	call   *0x4c04(%rip)        # 0x18000f228
   18000a624:	48 83 c4 28          	add    $0x28,%rsp
   18000a628:	c3                   	ret
   18000a629:	cc                   	int3
   18000a62a:	cc                   	int3
   18000a62b:	cc                   	int3
   18000a62c:	cc                   	int3
   18000a62d:	cc                   	int3
   18000a62e:	cc                   	int3
   18000a62f:	cc                   	int3
   18000a630:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   18000a634:	8b 44 24 08          	mov    0x8(%rsp),%eax
   18000a638:	25 00 00 00 ff       	and    $0xff000000,%eax
   18000a63d:	c1 e8 18             	shr    $0x18,%eax
   18000a640:	8b 4c 24 08          	mov    0x8(%rsp),%ecx
   18000a644:	81 e1 00 00 ff 00    	and    $0xff0000,%ecx
   18000a64a:	c1 e9 08             	shr    $0x8,%ecx
   18000a64d:	0b c1                	or     %ecx,%eax
   18000a64f:	8b 4c 24 08          	mov    0x8(%rsp),%ecx
   18000a653:	81 e1 00 ff 00 00    	and    $0xff00,%ecx
   18000a659:	c1 e1 08             	shl    $0x8,%ecx
   18000a65c:	0b c1                	or     %ecx,%eax
   18000a65e:	8b 4c 24 08          	mov    0x8(%rsp),%ecx
   18000a662:	81 e1 ff 00 00 00    	and    $0xff,%ecx
   18000a668:	c1 e1 18             	shl    $0x18,%ecx
   18000a66b:	0b c1                	or     %ecx,%eax
   18000a66d:	c3                   	ret
   18000a66e:	cc                   	int3
   18000a66f:	cc                   	int3
   18000a670:	cc                   	int3
   18000a671:	cc                   	int3
   18000a672:	cc                   	int3
   18000a673:	cc                   	int3
   18000a674:	cc                   	int3
   18000a675:	cc                   	int3
   18000a676:	cc                   	int3
   18000a677:	cc                   	int3
   18000a678:	cc                   	int3
   18000a679:	cc                   	int3
   18000a67a:	cc                   	int3
   18000a67b:	cc                   	int3
   18000a67c:	cc                   	int3
   18000a67d:	cc                   	int3
   18000a67e:	cc                   	int3
   18000a67f:	cc                   	int3
   18000a680:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000a685:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000a68a:	48 81 ec 18 02 00 00 	sub    $0x218,%rsp
   18000a691:	48 8b 05 60 9f 00 00 	mov    0x9f60(%rip),%rax        # 0x1800145f8
   18000a698:	48 33 c4             	xor    %rsp,%rax
   18000a69b:	48 89 84 24 00 02 00 	mov    %rax,0x200(%rsp)
   18000a6a2:	00 
   18000a6a3:	b8 01 01 00 00       	mov    $0x101,%eax
   18000a6a8:	66 89 44 24 28       	mov    %ax,0x28(%rsp)
   18000a6ad:	48 8d 54 24 60       	lea    0x60(%rsp),%rdx
   18000a6b2:	0f b7 4c 24 28       	movzwl 0x28(%rsp),%ecx
   18000a6b7:	ff 15 4b 4a 00 00    	call   *0x4a4b(%rip)        # 0x18000f108
   18000a6bd:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000a6c1:	83 7c 24 2c 00       	cmpl   $0x0,0x2c(%rsp)
   18000a6c6:	74 07                	je     0x18000a6cf
   18000a6c8:	33 c0                	xor    %eax,%eax
   18000a6ca:	e9 40 01 00 00       	jmp    0x18000a80f
   18000a6cf:	48 8b 8c 24 20 02 00 	mov    0x220(%rsp),%rcx
   18000a6d6:	00 
   18000a6d7:	ff 15 23 4a 00 00    	call   *0x4a23(%rip)        # 0x18000f100
   18000a6dd:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   18000a6e2:	48 83 7c 24 38 00    	cmpq   $0x0,0x38(%rsp)
   18000a6e8:	75 07                	jne    0x18000a6f1
   18000a6ea:	33 c0                	xor    %eax,%eax
   18000a6ec:	e9 1e 01 00 00       	jmp    0x18000a80f
   18000a6f1:	41 b8 06 00 00 00    	mov    $0x6,%r8d
   18000a6f7:	ba 01 00 00 00       	mov    $0x1,%edx
   18000a6fc:	b9 02 00 00 00       	mov    $0x2,%ecx
   18000a701:	ff 15 f1 49 00 00    	call   *0x49f1(%rip)        # 0x18000f0f8
   18000a707:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000a70b:	83 7c 24 24 00       	cmpl   $0x0,0x24(%rsp)
   18000a710:	7d 07                	jge    0x18000a719
   18000a712:	33 c0                	xor    %eax,%eax
   18000a714:	e9 f6 00 00 00       	jmp    0x18000a80f
   18000a719:	41 b8 10 00 00 00    	mov    $0x10,%r8d
   18000a71f:	33 d2                	xor    %edx,%edx
   18000a721:	48 8d 4c 24 48       	lea    0x48(%rsp),%rcx
   18000a726:	e8 21 3e 00 00       	call   0x18000e54c
   18000a72b:	b8 02 00 00 00       	mov    $0x2,%eax
   18000a730:	66 89 44 24 48       	mov    %ax,0x48(%rsp)
   18000a735:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000a73a:	48 8b 40 18          	mov    0x18(%rax),%rax
   18000a73e:	41 b8 04 00 00 00    	mov    $0x4,%r8d
   18000a744:	48 8b 10             	mov    (%rax),%rdx
   18000a747:	48 8d 4c 24 4c       	lea    0x4c(%rsp),%rcx
   18000a74c:	e8 f5 3d 00 00       	call   0x18000e546
   18000a751:	b8 00 25 00 00       	mov    $0x2500,%eax
   18000a756:	66 89 44 24 4a       	mov    %ax,0x4a(%rsp)
   18000a75b:	48 63 44 24 24       	movslq 0x24(%rsp),%rax
   18000a760:	41 b8 10 00 00 00    	mov    $0x10,%r8d
   18000a766:	48 8d 54 24 48       	lea    0x48(%rsp),%rdx
   18000a76b:	48 8b c8             	mov    %rax,%rcx
   18000a76e:	ff 15 74 49 00 00    	call   *0x4974(%rip)        # 0x18000f0e8
   18000a774:	85 c0                	test   %eax,%eax
   18000a776:	7d 15                	jge    0x18000a78d
   18000a778:	48 63 44 24 24       	movslq 0x24(%rsp),%rax
   18000a77d:	48 8b c8             	mov    %rax,%rcx
   18000a780:	ff 15 5a 49 00 00    	call   *0x495a(%rip)        # 0x18000f0e0
   18000a786:	33 c0                	xor    %eax,%eax
   18000a788:	e9 82 00 00 00       	jmp    0x18000a80f
   18000a78d:	48 63 44 24 24       	movslq 0x24(%rsp),%rax
   18000a792:	45 33 c9             	xor    %r9d,%r9d
   18000a795:	41 b8 04 00 00 00    	mov    $0x4,%r8d
   18000a79b:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
   18000a7a0:	48 8b c8             	mov    %rax,%rcx
   18000a7a3:	ff 15 8f 49 00 00    	call   *0x498f(%rip)        # 0x18000f138
   18000a7a9:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000a7ad:	48 8d 4c 24 40       	lea    0x40(%rsp),%rcx
   18000a7b2:	e8 59 fe ff ff       	call   0x18000a610
   18000a7b7:	48 63 44 24 24       	movslq 0x24(%rsp),%rax
   18000a7bc:	48 8b c8             	mov    %rax,%rcx
   18000a7bf:	ff 15 1b 49 00 00    	call   *0x491b(%rip)        # 0x18000f0e0
   18000a7c5:	83 7c 24 30 00       	cmpl   $0x0,0x30(%rsp)
   18000a7ca:	77 04                	ja     0x18000a7d0
   18000a7cc:	33 c0                	xor    %eax,%eax
   18000a7ce:	eb 3f                	jmp    0x18000a80f
   18000a7d0:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000a7d4:	e8 57 fe ff ff       	call   0x18000a630
   18000a7d9:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000a7dd:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000a7e1:	2d 80 7e aa 83       	sub    $0x83aa7e80,%eax
   18000a7e6:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000a7ea:	48 83 bc 24 28 02 00 	cmpq   $0x0,0x228(%rsp)
   18000a7f1:	00 00 
   18000a7f3:	74 16                	je     0x18000a80b
   18000a7f5:	8b 44 24 40          	mov    0x40(%rsp),%eax
   18000a7f9:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000a7fd:	2b c8                	sub    %eax,%ecx
   18000a7ff:	8b c1                	mov    %ecx,%eax
   18000a801:	48 8b 8c 24 28 02 00 	mov    0x228(%rsp),%rcx
   18000a808:	00 
   18000a809:	89 01                	mov    %eax,(%rcx)
   18000a80b:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000a80f:	48 8b 8c 24 00 02 00 	mov    0x200(%rsp),%rcx
   18000a816:	00 
   18000a817:	48 33 cc             	xor    %rsp,%rcx
   18000a81a:	e8 d1 31 00 00       	call   0x18000d9f0
   18000a81f:	48 81 c4 18 02 00 00 	add    $0x218,%rsp
   18000a826:	c3                   	ret
   18000a827:	cc                   	int3
   18000a828:	cc                   	int3
   18000a829:	cc                   	int3
   18000a82a:	cc                   	int3
   18000a82b:	cc                   	int3
   18000a82c:	cc                   	int3
   18000a82d:	cc                   	int3
   18000a82e:	cc                   	int3
   18000a82f:	cc                   	int3
   18000a830:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000a835:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000a83a:	48 81 ec 48 02 00 00 	sub    $0x248,%rsp
   18000a841:	48 8b 05 b0 9d 00 00 	mov    0x9db0(%rip),%rax        # 0x1800145f8
   18000a848:	48 33 c4             	xor    %rsp,%rax
   18000a84b:	48 89 84 24 30 02 00 	mov    %rax,0x230(%rsp)
   18000a852:	00 
   18000a853:	b8 01 01 00 00       	mov    $0x101,%eax
   18000a858:	66 89 44 24 28       	mov    %ax,0x28(%rsp)
   18000a85d:	48 8d 94 24 90 00 00 	lea    0x90(%rsp),%rdx
   18000a864:	00 
   18000a865:	0f b7 4c 24 28       	movzwl 0x28(%rsp),%ecx
   18000a86a:	ff 15 98 48 00 00    	call   *0x4898(%rip)        # 0x18000f108
   18000a870:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000a874:	83 7c 24 30 00       	cmpl   $0x0,0x30(%rsp)
   18000a879:	74 07                	je     0x18000a882
   18000a87b:	33 c0                	xor    %eax,%eax
   18000a87d:	e9 c6 01 00 00       	jmp    0x18000aa48
   18000a882:	48 8b 8c 24 50 02 00 	mov    0x250(%rsp),%rcx
   18000a889:	00 
   18000a88a:	ff 15 70 48 00 00    	call   *0x4870(%rip)        # 0x18000f100
   18000a890:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   18000a895:	48 83 7c 24 40 00    	cmpq   $0x0,0x40(%rsp)
   18000a89b:	75 07                	jne    0x18000a8a4
   18000a89d:	33 c0                	xor    %eax,%eax
   18000a89f:	e9 a4 01 00 00       	jmp    0x18000aa48
   18000a8a4:	45 33 c0             	xor    %r8d,%r8d
   18000a8a7:	ba 02 00 00 00       	mov    $0x2,%edx
   18000a8ac:	b9 02 00 00 00       	mov    $0x2,%ecx
   18000a8b1:	ff 15 41 48 00 00    	call   *0x4841(%rip)        # 0x18000f0f8
   18000a8b7:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000a8bb:	83 7c 24 20 00       	cmpl   $0x0,0x20(%rsp)
   18000a8c0:	7d 07                	jge    0x18000a8c9
   18000a8c2:	33 c0                	xor    %eax,%eax
   18000a8c4:	e9 7f 01 00 00       	jmp    0x18000aa48
   18000a8c9:	41 b8 10 00 00 00    	mov    $0x10,%r8d
   18000a8cf:	33 d2                	xor    %edx,%edx
   18000a8d1:	48 8d 4c 24 48       	lea    0x48(%rsp),%rcx
   18000a8d6:	e8 71 3c 00 00       	call   0x18000e54c
   18000a8db:	b8 02 00 00 00       	mov    $0x2,%eax
   18000a8e0:	66 89 44 24 48       	mov    %ax,0x48(%rsp)
   18000a8e5:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   18000a8ea:	48 8b 40 18          	mov    0x18(%rax),%rax
   18000a8ee:	41 b8 04 00 00 00    	mov    $0x4,%r8d
   18000a8f4:	48 8b 10             	mov    (%rax),%rdx
   18000a8f7:	48 8d 4c 24 4c       	lea    0x4c(%rsp),%rcx
   18000a8fc:	e8 45 3c 00 00       	call   0x18000e546
   18000a901:	b8 00 7b 00 00       	mov    $0x7b00,%eax
   18000a906:	66 89 44 24 4a       	mov    %ax,0x4a(%rsp)
   18000a90b:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   18000a910:	41 b8 10 00 00 00    	mov    $0x10,%r8d
   18000a916:	48 8d 54 24 48       	lea    0x48(%rsp),%rdx
   18000a91b:	48 8b c8             	mov    %rax,%rcx
   18000a91e:	ff 15 c4 47 00 00    	call   *0x47c4(%rip)        # 0x18000f0e8
   18000a924:	85 c0                	test   %eax,%eax
   18000a926:	7d 15                	jge    0x18000a93d
   18000a928:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   18000a92d:	48 8b c8             	mov    %rax,%rcx
   18000a930:	ff 15 aa 47 00 00    	call   *0x47aa(%rip)        # 0x18000f0e0
   18000a936:	33 c0                	xor    %eax,%eax
   18000a938:	e9 0b 01 00 00       	jmp    0x18000aa48
   18000a93d:	41 b8 30 00 00 00    	mov    $0x30,%r8d
   18000a943:	33 d2                	xor    %edx,%edx
   18000a945:	48 8d 4c 24 58       	lea    0x58(%rsp),%rcx
   18000a94a:	e8 fd 3b 00 00       	call   0x18000e54c
   18000a94f:	48 8d 4c 24 38       	lea    0x38(%rsp),%rcx
   18000a954:	e8 b7 fc ff ff       	call   0x18000a610
   18000a959:	c6 44 24 58 1b       	movb   $0x1b,0x58(%rsp)
   18000a95e:	8b 4c 24 38          	mov    0x38(%rsp),%ecx
   18000a962:	e8 c9 fc ff ff       	call   0x18000a630
   18000a967:	89 84 24 80 00 00 00 	mov    %eax,0x80(%rsp)
   18000a96e:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   18000a973:	45 33 c9             	xor    %r9d,%r9d
   18000a976:	41 b8 30 00 00 00    	mov    $0x30,%r8d
   18000a97c:	48 8d 54 24 58       	lea    0x58(%rsp),%rdx
   18000a981:	48 8b c8             	mov    %rax,%rcx
   18000a984:	ff 15 66 47 00 00    	call   *0x4766(%rip)        # 0x18000f0f0
   18000a98a:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000a98e:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000a992:	48 83 f8 30          	cmp    $0x30,%rax
   18000a996:	74 07                	je     0x18000a99f
   18000a998:	33 c0                	xor    %eax,%eax
   18000a99a:	e9 a9 00 00 00       	jmp    0x18000aa48
   18000a99f:	45 33 c0             	xor    %r8d,%r8d
   18000a9a2:	ba 01 00 00 00       	mov    $0x1,%edx
   18000a9a7:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000a9ab:	e8 b0 00 00 00       	call   0x18000aa60
   18000a9b0:	85 c0                	test   %eax,%eax
   18000a9b2:	7f 07                	jg     0x18000a9bb
   18000a9b4:	33 c0                	xor    %eax,%eax
   18000a9b6:	e9 8d 00 00 00       	jmp    0x18000aa48
   18000a9bb:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   18000a9c0:	45 33 c9             	xor    %r9d,%r9d
   18000a9c3:	41 b8 30 00 00 00    	mov    $0x30,%r8d
   18000a9c9:	48 8d 54 24 58       	lea    0x58(%rsp),%rdx
   18000a9ce:	48 8b c8             	mov    %rax,%rcx
   18000a9d1:	ff 15 61 47 00 00    	call   *0x4761(%rip)        # 0x18000f138
   18000a9d7:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000a9db:	48 8d 4c 24 38       	lea    0x38(%rsp),%rcx
   18000a9e0:	e8 2b fc ff ff       	call   0x18000a610
   18000a9e5:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   18000a9ea:	48 8b c8             	mov    %rax,%rcx
   18000a9ed:	ff 15 ed 46 00 00    	call   *0x46ed(%rip)        # 0x18000f0e0
   18000a9f3:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000a9f7:	48 83 f8 30          	cmp    $0x30,%rax
   18000a9fb:	74 04                	je     0x18000aa01
   18000a9fd:	33 c0                	xor    %eax,%eax
   18000a9ff:	eb 47                	jmp    0x18000aa48
   18000aa01:	8b 84 24 80 00 00 00 	mov    0x80(%rsp),%eax
   18000aa08:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000aa0c:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000aa10:	e8 1b fc ff ff       	call   0x18000a630
   18000aa15:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000aa19:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000aa1d:	2d 80 7e aa 83       	sub    $0x83aa7e80,%eax
   18000aa22:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000aa26:	48 83 bc 24 58 02 00 	cmpq   $0x0,0x258(%rsp)
   18000aa2d:	00 00 
   18000aa2f:	74 13                	je     0x18000aa44
   18000aa31:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000aa35:	48 2b 44 24 38       	sub    0x38(%rsp),%rax
   18000aa3a:	48 8b 8c 24 58 02 00 	mov    0x258(%rsp),%rcx
   18000aa41:	00 
   18000aa42:	89 01                	mov    %eax,(%rcx)
   18000aa44:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000aa48:	48 8b 8c 24 30 02 00 	mov    0x230(%rsp),%rcx
   18000aa4f:	00 
   18000aa50:	48 33 cc             	xor    %rsp,%rcx
   18000aa53:	e8 98 2f 00 00       	call   0x18000d9f0
   18000aa58:	48 81 c4 48 02 00 00 	add    $0x248,%rsp
   18000aa5f:	c3                   	ret
   18000aa60:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   18000aa65:	89 54 24 10          	mov    %edx,0x10(%rsp)
   18000aa69:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   18000aa6d:	48 81 ec 78 02 00 00 	sub    $0x278,%rsp
   18000aa74:	48 8b 05 7d 9b 00 00 	mov    0x9b7d(%rip),%rax        # 0x1800145f8
   18000aa7b:	48 33 c4             	xor    %rsp,%rax
   18000aa7e:	48 89 84 24 60 02 00 	mov    %rax,0x260(%rsp)
   18000aa85:	00 
   18000aa86:	48 c7 44 24 48 00 00 	movq   $0x0,0x48(%rsp)
   18000aa8d:	00 00 
   18000aa8f:	48 c7 44 24 40 00 00 	movq   $0x0,0x40(%rsp)
   18000aa96:	00 00 
   18000aa98:	83 bc 24 90 02 00 00 	cmpl   $0x0,0x290(%rsp)
   18000aa9f:	00 
   18000aaa0:	74 0c                	je     0x18000aaae
   18000aaa2:	48 8d 44 24 50       	lea    0x50(%rsp),%rax
   18000aaa7:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   18000aaac:	eb 0a                	jmp    0x18000aab8
   18000aaae:	48 8d 44 24 50       	lea    0x50(%rsp),%rax
   18000aab3:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
   18000aab8:	c7 44 24 50 00 00 00 	movl   $0x0,0x50(%rsp)
   18000aabf:	00 
   18000aac0:	83 7c 24 50 40       	cmpl   $0x40,0x50(%rsp)
   18000aac5:	73 1b                	jae    0x18000aae2
   18000aac7:	8b 44 24 50          	mov    0x50(%rsp),%eax
   18000aacb:	48 63 8c 24 80 02 00 	movslq 0x280(%rsp),%rcx
   18000aad2:	00 
   18000aad3:	48 89 4c c4 58       	mov    %rcx,0x58(%rsp,%rax,8)
   18000aad8:	8b 44 24 50          	mov    0x50(%rsp),%eax
   18000aadc:	ff c0                	inc    %eax
   18000aade:	89 44 24 50          	mov    %eax,0x50(%rsp)
   18000aae2:	33 c0                	xor    %eax,%eax
   18000aae4:	85 c0                	test   %eax,%eax
   18000aae6:	75 d8                	jne    0x18000aac0
   18000aae8:	83 bc 24 88 02 00 00 	cmpl   $0x0,0x288(%rsp)
   18000aaef:	00 
   18000aaf0:	74 0a                	je     0x18000aafc
   18000aaf2:	c7 44 24 30 2c 01 00 	movl   $0x12c,0x30(%rsp)
   18000aaf9:	00 
   18000aafa:	eb 08                	jmp    0x18000ab04
   18000aafc:	c7 44 24 30 00 00 00 	movl   $0x0,0x30(%rsp)
   18000ab03:	00 
   18000ab04:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000ab08:	89 44 24 38          	mov    %eax,0x38(%rsp)
   18000ab0c:	c7 44 24 3c 00 00 00 	movl   $0x0,0x3c(%rsp)
   18000ab13:	00 
   18000ab14:	8b 84 24 80 02 00 00 	mov    0x280(%rsp),%eax
   18000ab1b:	ff c0                	inc    %eax
   18000ab1d:	48 8d 4c 24 38       	lea    0x38(%rsp),%rcx
   18000ab22:	48 89 4c 24 20       	mov    %rcx,0x20(%rsp)
   18000ab27:	45 33 c9             	xor    %r9d,%r9d
   18000ab2a:	4c 8b 44 24 40       	mov    0x40(%rsp),%r8
   18000ab2f:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   18000ab34:	8b c8                	mov    %eax,%ecx
   18000ab36:	e8 1f 2b 00 00       	call   0x18000d65a
   18000ab3b:	89 44 24 34          	mov    %eax,0x34(%rsp)
   18000ab3f:	8b 44 24 34          	mov    0x34(%rsp),%eax
   18000ab43:	48 8b 8c 24 60 02 00 	mov    0x260(%rsp),%rcx
   18000ab4a:	00 
   18000ab4b:	48 33 cc             	xor    %rsp,%rcx
   18000ab4e:	e8 9d 2e 00 00       	call   0x18000d9f0
   18000ab53:	48 81 c4 78 02 00 00 	add    $0x278,%rsp
   18000ab5a:	c3                   	ret
   18000ab5b:	cc                   	int3
   18000ab5c:	cc                   	int3
   18000ab5d:	cc                   	int3
   18000ab5e:	cc                   	int3
   18000ab5f:	cc                   	int3
   18000ab60:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   18000ab65:	89 54 24 10          	mov    %edx,0x10(%rsp)
   18000ab69:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000ab6e:	48 81 ec a8 00 00 00 	sub    $0xa8,%rsp
   18000ab75:	48 8b 05 7c 9a 00 00 	mov    0x9a7c(%rip),%rax        # 0x1800145f8
   18000ab7c:	48 33 c4             	xor    %rsp,%rax
   18000ab7f:	48 89 84 24 98 00 00 	mov    %rax,0x98(%rsp)
   18000ab86:	00 
   18000ab87:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   18000ab8c:	e8 cf 1b 00 00       	call   0x18000c760
   18000ab91:	44 8b 84 24 b8 00 00 	mov    0xb8(%rsp),%r8d
   18000ab98:	00 
   18000ab99:	48 8b 94 24 b0 00 00 	mov    0xb0(%rsp),%rdx
   18000aba0:	00 
   18000aba1:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   18000aba6:	e8 05 1a 00 00       	call   0x18000c5b0
   18000abab:	41 b8 08 00 00 00    	mov    $0x8,%r8d
   18000abb1:	48 8d 54 24 40       	lea    0x40(%rsp),%rdx
   18000abb6:	48 8d 8c 24 90 00 00 	lea    0x90(%rsp),%rcx
   18000abbd:	00 
   18000abbe:	e8 5d 18 00 00       	call   0x18000c420
   18000abc3:	b8 04 00 00 00       	mov    $0x4,%eax
   18000abc8:	48 6b c0 00          	imul   $0x0,%rax,%rax
   18000abcc:	8b 44 04 40          	mov    0x40(%rsp,%rax,1),%eax
   18000abd0:	c1 e8 03             	shr    $0x3,%eax
   18000abd3:	83 e0 3f             	and    $0x3f,%eax
   18000abd6:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000abda:	83 7c 24 20 38       	cmpl   $0x38,0x20(%rsp)
   18000abdf:	73 0f                	jae    0x18000abf0
   18000abe1:	b8 38 00 00 00       	mov    $0x38,%eax
   18000abe6:	2b 44 24 20          	sub    0x20(%rsp),%eax
   18000abea:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000abee:	eb 0d                	jmp    0x18000abfd
   18000abf0:	b8 78 00 00 00       	mov    $0x78,%eax
   18000abf5:	2b 44 24 20          	sub    0x20(%rsp),%eax
   18000abf9:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000abfd:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000ac01:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000ac05:	44 8b 44 24 28       	mov    0x28(%rsp),%r8d
   18000ac0a:	48 8d 15 4f 99 00 00 	lea    0x994f(%rip),%rdx        # 0x180014560
   18000ac11:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   18000ac16:	e8 95 19 00 00       	call   0x18000c5b0
   18000ac1b:	41 b8 08 00 00 00    	mov    $0x8,%r8d
   18000ac21:	48 8d 94 24 90 00 00 	lea    0x90(%rsp),%rdx
   18000ac28:	00 
   18000ac29:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   18000ac2e:	e8 7d 19 00 00       	call   0x18000c5b0
   18000ac33:	41 b8 10 00 00 00    	mov    $0x10,%r8d
   18000ac39:	48 8d 54 24 30       	lea    0x30(%rsp),%rdx
   18000ac3e:	48 8b 8c 24 c0 00 00 	mov    0xc0(%rsp),%rcx
   18000ac45:	00 
   18000ac46:	e8 d5 17 00 00       	call   0x18000c420
   18000ac4b:	41 b8 58 00 00 00    	mov    $0x58,%r8d
   18000ac51:	33 d2                	xor    %edx,%edx
   18000ac53:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   18000ac58:	e8 ef 38 00 00       	call   0x18000e54c
   18000ac5d:	48 8b 8c 24 98 00 00 	mov    0x98(%rsp),%rcx
   18000ac64:	00 
   18000ac65:	48 33 cc             	xor    %rsp,%rcx
   18000ac68:	e8 83 2d 00 00       	call   0x18000d9f0
   18000ac6d:	48 81 c4 a8 00 00 00 	add    $0xa8,%rsp
   18000ac74:	c3                   	ret
   18000ac75:	cc                   	int3
   18000ac76:	cc                   	int3
   18000ac77:	cc                   	int3
   18000ac78:	cc                   	int3
   18000ac79:	cc                   	int3
   18000ac7a:	cc                   	int3
   18000ac7b:	cc                   	int3
   18000ac7c:	cc                   	int3
   18000ac7d:	cc                   	int3
   18000ac7e:	cc                   	int3
   18000ac7f:	cc                   	int3
   18000ac80:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000ac85:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000ac8a:	48 81 ec 88 00 00 00 	sub    $0x88,%rsp
   18000ac91:	48 8b 05 60 99 00 00 	mov    0x9960(%rip),%rax        # 0x1800145f8
   18000ac98:	48 33 c4             	xor    %rsp,%rax
   18000ac9b:	48 89 44 24 70       	mov    %rax,0x70(%rsp)
   18000aca0:	b8 04 00 00 00       	mov    $0x4,%eax
   18000aca5:	48 6b c0 00          	imul   $0x0,%rax,%rax
   18000aca9:	48 8b 8c 24 90 00 00 	mov    0x90(%rsp),%rcx
   18000acb0:	00 
   18000acb1:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   18000acb4:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000acb8:	b8 04 00 00 00       	mov    $0x4,%eax
   18000acbd:	48 6b c0 01          	imul   $0x1,%rax,%rax
   18000acc1:	48 8b 8c 24 90 00 00 	mov    0x90(%rsp),%rcx
   18000acc8:	00 
   18000acc9:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   18000accc:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000acd0:	b8 04 00 00 00       	mov    $0x4,%eax
   18000acd5:	48 6b c0 02          	imul   $0x2,%rax,%rax
   18000acd9:	48 8b 8c 24 90 00 00 	mov    0x90(%rsp),%rcx
   18000ace0:	00 
   18000ace1:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   18000ace4:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000ace8:	b8 04 00 00 00       	mov    $0x4,%eax
   18000aced:	48 6b c0 03          	imul   $0x3,%rax,%rax
   18000acf1:	48 8b 8c 24 90 00 00 	mov    0x90(%rsp),%rcx
   18000acf8:	00 
   18000acf9:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   18000acfc:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000ad00:	41 b8 40 00 00 00    	mov    $0x40,%r8d
   18000ad06:	48 8b 94 24 98 00 00 	mov    0x98(%rsp),%rdx
   18000ad0d:	00 
   18000ad0e:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   18000ad13:	e8 e8 17 00 00       	call   0x18000c500
   18000ad18:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000ad1c:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000ad20:	23 c8                	and    %eax,%ecx
   18000ad22:	8b c1                	mov    %ecx,%eax
   18000ad24:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000ad28:	f7 d1                	not    %ecx
   18000ad2a:	23 4c 24 2c          	and    0x2c(%rsp),%ecx
   18000ad2e:	0b c1                	or     %ecx,%eax
   18000ad30:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000ad35:	48 6b c9 00          	imul   $0x0,%rcx,%rcx
   18000ad39:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000ad3d:	b9 78 a4 6a d7       	mov    $0xd76aa478,%ecx
   18000ad42:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000ad46:	48 03 ca             	add    %rdx,%rcx
   18000ad49:	03 c1                	add    %ecx,%eax
   18000ad4b:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000ad4f:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000ad53:	c1 e0 07             	shl    $0x7,%eax
   18000ad56:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000ad5a:	c1 e9 19             	shr    $0x19,%ecx
   18000ad5d:	0b c1                	or     %ecx,%eax
   18000ad5f:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000ad63:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000ad67:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000ad6b:	03 c8                	add    %eax,%ecx
   18000ad6d:	8b c1                	mov    %ecx,%eax
   18000ad6f:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000ad73:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000ad77:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000ad7b:	23 c8                	and    %eax,%ecx
   18000ad7d:	8b c1                	mov    %ecx,%eax
   18000ad7f:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000ad83:	f7 d1                	not    %ecx
   18000ad85:	23 4c 24 28          	and    0x28(%rsp),%ecx
   18000ad89:	0b c1                	or     %ecx,%eax
   18000ad8b:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000ad90:	48 6b c9 01          	imul   $0x1,%rcx,%rcx
   18000ad94:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000ad98:	b9 56 b7 c7 e8       	mov    $0xe8c7b756,%ecx
   18000ad9d:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000ada1:	48 03 ca             	add    %rdx,%rcx
   18000ada4:	03 c1                	add    %ecx,%eax
   18000ada6:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000adaa:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000adae:	c1 e0 0c             	shl    $0xc,%eax
   18000adb1:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000adb5:	c1 e9 14             	shr    $0x14,%ecx
   18000adb8:	0b c1                	or     %ecx,%eax
   18000adba:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000adbe:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000adc2:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000adc6:	03 c8                	add    %eax,%ecx
   18000adc8:	8b c1                	mov    %ecx,%eax
   18000adca:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000adce:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000add2:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000add6:	23 c8                	and    %eax,%ecx
   18000add8:	8b c1                	mov    %ecx,%eax
   18000adda:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000adde:	f7 d1                	not    %ecx
   18000ade0:	23 4c 24 24          	and    0x24(%rsp),%ecx
   18000ade4:	0b c1                	or     %ecx,%eax
   18000ade6:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000adeb:	48 6b c9 02          	imul   $0x2,%rcx,%rcx
   18000adef:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000adf3:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000adf7:	8d 84 01 db 70 20 24 	lea    0x242070db(%rcx,%rax,1),%eax
   18000adfe:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000ae02:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000ae06:	c1 e0 11             	shl    $0x11,%eax
   18000ae09:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000ae0d:	c1 e9 0f             	shr    $0xf,%ecx
   18000ae10:	0b c1                	or     %ecx,%eax
   18000ae12:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000ae16:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000ae1a:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000ae1e:	03 c8                	add    %eax,%ecx
   18000ae20:	8b c1                	mov    %ecx,%eax
   18000ae22:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000ae26:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000ae2a:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000ae2e:	23 c8                	and    %eax,%ecx
   18000ae30:	8b c1                	mov    %ecx,%eax
   18000ae32:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000ae36:	f7 d1                	not    %ecx
   18000ae38:	23 4c 24 20          	and    0x20(%rsp),%ecx
   18000ae3c:	0b c1                	or     %ecx,%eax
   18000ae3e:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000ae43:	48 6b c9 03          	imul   $0x3,%rcx,%rcx
   18000ae47:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000ae4b:	b9 ee ce bd c1       	mov    $0xc1bdceee,%ecx
   18000ae50:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000ae54:	48 03 ca             	add    %rdx,%rcx
   18000ae57:	03 c1                	add    %ecx,%eax
   18000ae59:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000ae5d:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000ae61:	c1 e0 16             	shl    $0x16,%eax
   18000ae64:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000ae68:	c1 e9 0a             	shr    $0xa,%ecx
   18000ae6b:	0b c1                	or     %ecx,%eax
   18000ae6d:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000ae71:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000ae75:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000ae79:	03 c8                	add    %eax,%ecx
   18000ae7b:	8b c1                	mov    %ecx,%eax
   18000ae7d:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000ae81:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000ae85:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000ae89:	23 c8                	and    %eax,%ecx
   18000ae8b:	8b c1                	mov    %ecx,%eax
   18000ae8d:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000ae91:	f7 d1                	not    %ecx
   18000ae93:	23 4c 24 2c          	and    0x2c(%rsp),%ecx
   18000ae97:	0b c1                	or     %ecx,%eax
   18000ae99:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000ae9e:	48 6b c9 04          	imul   $0x4,%rcx,%rcx
   18000aea2:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000aea6:	b9 af 0f 7c f5       	mov    $0xf57c0faf,%ecx
   18000aeab:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000aeaf:	48 03 ca             	add    %rdx,%rcx
   18000aeb2:	03 c1                	add    %ecx,%eax
   18000aeb4:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000aeb8:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000aebc:	c1 e0 07             	shl    $0x7,%eax
   18000aebf:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000aec3:	c1 e9 19             	shr    $0x19,%ecx
   18000aec6:	0b c1                	or     %ecx,%eax
   18000aec8:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000aecc:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000aed0:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000aed4:	03 c8                	add    %eax,%ecx
   18000aed6:	8b c1                	mov    %ecx,%eax
   18000aed8:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000aedc:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000aee0:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000aee4:	23 c8                	and    %eax,%ecx
   18000aee6:	8b c1                	mov    %ecx,%eax
   18000aee8:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000aeec:	f7 d1                	not    %ecx
   18000aeee:	23 4c 24 28          	and    0x28(%rsp),%ecx
   18000aef2:	0b c1                	or     %ecx,%eax
   18000aef4:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000aef9:	48 6b c9 05          	imul   $0x5,%rcx,%rcx
   18000aefd:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000af01:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000af05:	8d 84 01 2a c6 87 47 	lea    0x4787c62a(%rcx,%rax,1),%eax
   18000af0c:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000af10:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000af14:	c1 e0 0c             	shl    $0xc,%eax
   18000af17:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000af1b:	c1 e9 14             	shr    $0x14,%ecx
   18000af1e:	0b c1                	or     %ecx,%eax
   18000af20:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000af24:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000af28:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000af2c:	03 c8                	add    %eax,%ecx
   18000af2e:	8b c1                	mov    %ecx,%eax
   18000af30:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000af34:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000af38:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000af3c:	23 c8                	and    %eax,%ecx
   18000af3e:	8b c1                	mov    %ecx,%eax
   18000af40:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000af44:	f7 d1                	not    %ecx
   18000af46:	23 4c 24 24          	and    0x24(%rsp),%ecx
   18000af4a:	0b c1                	or     %ecx,%eax
   18000af4c:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000af51:	48 6b c9 06          	imul   $0x6,%rcx,%rcx
   18000af55:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000af59:	b9 13 46 30 a8       	mov    $0xa8304613,%ecx
   18000af5e:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000af62:	48 03 ca             	add    %rdx,%rcx
   18000af65:	03 c1                	add    %ecx,%eax
   18000af67:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000af6b:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000af6f:	c1 e0 11             	shl    $0x11,%eax
   18000af72:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000af76:	c1 e9 0f             	shr    $0xf,%ecx
   18000af79:	0b c1                	or     %ecx,%eax
   18000af7b:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000af7f:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000af83:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000af87:	03 c8                	add    %eax,%ecx
   18000af89:	8b c1                	mov    %ecx,%eax
   18000af8b:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000af8f:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000af93:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000af97:	23 c8                	and    %eax,%ecx
   18000af99:	8b c1                	mov    %ecx,%eax
   18000af9b:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000af9f:	f7 d1                	not    %ecx
   18000afa1:	23 4c 24 20          	and    0x20(%rsp),%ecx
   18000afa5:	0b c1                	or     %ecx,%eax
   18000afa7:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000afac:	48 6b c9 07          	imul   $0x7,%rcx,%rcx
   18000afb0:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000afb4:	b9 01 95 46 fd       	mov    $0xfd469501,%ecx
   18000afb9:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000afbd:	48 03 ca             	add    %rdx,%rcx
   18000afc0:	03 c1                	add    %ecx,%eax
   18000afc2:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000afc6:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000afca:	c1 e0 16             	shl    $0x16,%eax
   18000afcd:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000afd1:	c1 e9 0a             	shr    $0xa,%ecx
   18000afd4:	0b c1                	or     %ecx,%eax
   18000afd6:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000afda:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000afde:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000afe2:	03 c8                	add    %eax,%ecx
   18000afe4:	8b c1                	mov    %ecx,%eax
   18000afe6:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000afea:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000afee:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000aff2:	23 c8                	and    %eax,%ecx
   18000aff4:	8b c1                	mov    %ecx,%eax
   18000aff6:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000affa:	f7 d1                	not    %ecx
   18000affc:	23 4c 24 2c          	and    0x2c(%rsp),%ecx
   18000b000:	0b c1                	or     %ecx,%eax
   18000b002:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b007:	48 6b c9 08          	imul   $0x8,%rcx,%rcx
   18000b00b:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b00f:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b013:	8d 84 01 d8 98 80 69 	lea    0x698098d8(%rcx,%rax,1),%eax
   18000b01a:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b01e:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b022:	c1 e0 07             	shl    $0x7,%eax
   18000b025:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b029:	c1 e9 19             	shr    $0x19,%ecx
   18000b02c:	0b c1                	or     %ecx,%eax
   18000b02e:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b032:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b036:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b03a:	03 c8                	add    %eax,%ecx
   18000b03c:	8b c1                	mov    %ecx,%eax
   18000b03e:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b042:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b046:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b04a:	23 c8                	and    %eax,%ecx
   18000b04c:	8b c1                	mov    %ecx,%eax
   18000b04e:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b052:	f7 d1                	not    %ecx
   18000b054:	23 4c 24 28          	and    0x28(%rsp),%ecx
   18000b058:	0b c1                	or     %ecx,%eax
   18000b05a:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b05f:	48 6b c9 09          	imul   $0x9,%rcx,%rcx
   18000b063:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b067:	b9 af f7 44 8b       	mov    $0x8b44f7af,%ecx
   18000b06c:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000b070:	48 03 ca             	add    %rdx,%rcx
   18000b073:	03 c1                	add    %ecx,%eax
   18000b075:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b079:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b07d:	c1 e0 0c             	shl    $0xc,%eax
   18000b080:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b084:	c1 e9 14             	shr    $0x14,%ecx
   18000b087:	0b c1                	or     %ecx,%eax
   18000b089:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b08d:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b091:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b095:	03 c8                	add    %eax,%ecx
   18000b097:	8b c1                	mov    %ecx,%eax
   18000b099:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b09d:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b0a1:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b0a5:	23 c8                	and    %eax,%ecx
   18000b0a7:	8b c1                	mov    %ecx,%eax
   18000b0a9:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b0ad:	f7 d1                	not    %ecx
   18000b0af:	23 4c 24 24          	and    0x24(%rsp),%ecx
   18000b0b3:	0b c1                	or     %ecx,%eax
   18000b0b5:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b0ba:	48 6b c9 0a          	imul   $0xa,%rcx,%rcx
   18000b0be:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b0c2:	b9 b1 5b ff ff       	mov    $0xffff5bb1,%ecx
   18000b0c7:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000b0cb:	48 03 ca             	add    %rdx,%rcx
   18000b0ce:	03 c1                	add    %ecx,%eax
   18000b0d0:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b0d4:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b0d8:	c1 e0 11             	shl    $0x11,%eax
   18000b0db:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b0df:	c1 e9 0f             	shr    $0xf,%ecx
   18000b0e2:	0b c1                	or     %ecx,%eax
   18000b0e4:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b0e8:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b0ec:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b0f0:	03 c8                	add    %eax,%ecx
   18000b0f2:	8b c1                	mov    %ecx,%eax
   18000b0f4:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b0f8:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b0fc:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b100:	23 c8                	and    %eax,%ecx
   18000b102:	8b c1                	mov    %ecx,%eax
   18000b104:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b108:	f7 d1                	not    %ecx
   18000b10a:	23 4c 24 20          	and    0x20(%rsp),%ecx
   18000b10e:	0b c1                	or     %ecx,%eax
   18000b110:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b115:	48 6b c9 0b          	imul   $0xb,%rcx,%rcx
   18000b119:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b11d:	b9 be d7 5c 89       	mov    $0x895cd7be,%ecx
   18000b122:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000b126:	48 03 ca             	add    %rdx,%rcx
   18000b129:	03 c1                	add    %ecx,%eax
   18000b12b:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b12f:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b133:	c1 e0 16             	shl    $0x16,%eax
   18000b136:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b13a:	c1 e9 0a             	shr    $0xa,%ecx
   18000b13d:	0b c1                	or     %ecx,%eax
   18000b13f:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b143:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b147:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b14b:	03 c8                	add    %eax,%ecx
   18000b14d:	8b c1                	mov    %ecx,%eax
   18000b14f:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b153:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b157:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b15b:	23 c8                	and    %eax,%ecx
   18000b15d:	8b c1                	mov    %ecx,%eax
   18000b15f:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b163:	f7 d1                	not    %ecx
   18000b165:	23 4c 24 2c          	and    0x2c(%rsp),%ecx
   18000b169:	0b c1                	or     %ecx,%eax
   18000b16b:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b170:	48 6b c9 0c          	imul   $0xc,%rcx,%rcx
   18000b174:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b178:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b17c:	8d 84 01 22 11 90 6b 	lea    0x6b901122(%rcx,%rax,1),%eax
   18000b183:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b187:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b18b:	c1 e0 07             	shl    $0x7,%eax
   18000b18e:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b192:	c1 e9 19             	shr    $0x19,%ecx
   18000b195:	0b c1                	or     %ecx,%eax
   18000b197:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b19b:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b19f:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b1a3:	03 c8                	add    %eax,%ecx
   18000b1a5:	8b c1                	mov    %ecx,%eax
   18000b1a7:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b1ab:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b1af:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b1b3:	23 c8                	and    %eax,%ecx
   18000b1b5:	8b c1                	mov    %ecx,%eax
   18000b1b7:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b1bb:	f7 d1                	not    %ecx
   18000b1bd:	23 4c 24 28          	and    0x28(%rsp),%ecx
   18000b1c1:	0b c1                	or     %ecx,%eax
   18000b1c3:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b1c8:	48 6b c9 0d          	imul   $0xd,%rcx,%rcx
   18000b1cc:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b1d0:	b9 93 71 98 fd       	mov    $0xfd987193,%ecx
   18000b1d5:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000b1d9:	48 03 ca             	add    %rdx,%rcx
   18000b1dc:	03 c1                	add    %ecx,%eax
   18000b1de:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b1e2:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b1e6:	c1 e0 0c             	shl    $0xc,%eax
   18000b1e9:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b1ed:	c1 e9 14             	shr    $0x14,%ecx
   18000b1f0:	0b c1                	or     %ecx,%eax
   18000b1f2:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b1f6:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b1fa:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b1fe:	03 c8                	add    %eax,%ecx
   18000b200:	8b c1                	mov    %ecx,%eax
   18000b202:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b206:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b20a:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b20e:	23 c8                	and    %eax,%ecx
   18000b210:	8b c1                	mov    %ecx,%eax
   18000b212:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b216:	f7 d1                	not    %ecx
   18000b218:	23 4c 24 24          	and    0x24(%rsp),%ecx
   18000b21c:	0b c1                	or     %ecx,%eax
   18000b21e:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b223:	48 6b c9 0e          	imul   $0xe,%rcx,%rcx
   18000b227:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b22b:	b9 8e 43 79 a6       	mov    $0xa679438e,%ecx
   18000b230:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000b234:	48 03 ca             	add    %rdx,%rcx
   18000b237:	03 c1                	add    %ecx,%eax
   18000b239:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b23d:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b241:	c1 e0 11             	shl    $0x11,%eax
   18000b244:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b248:	c1 e9 0f             	shr    $0xf,%ecx
   18000b24b:	0b c1                	or     %ecx,%eax
   18000b24d:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b251:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b255:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b259:	03 c8                	add    %eax,%ecx
   18000b25b:	8b c1                	mov    %ecx,%eax
   18000b25d:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b261:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b265:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b269:	23 c8                	and    %eax,%ecx
   18000b26b:	8b c1                	mov    %ecx,%eax
   18000b26d:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b271:	f7 d1                	not    %ecx
   18000b273:	23 4c 24 20          	and    0x20(%rsp),%ecx
   18000b277:	0b c1                	or     %ecx,%eax
   18000b279:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b27e:	48 6b c9 0f          	imul   $0xf,%rcx,%rcx
   18000b282:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b286:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b28a:	8d 84 01 21 08 b4 49 	lea    0x49b40821(%rcx,%rax,1),%eax
   18000b291:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b295:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b299:	c1 e0 16             	shl    $0x16,%eax
   18000b29c:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b2a0:	c1 e9 0a             	shr    $0xa,%ecx
   18000b2a3:	0b c1                	or     %ecx,%eax
   18000b2a5:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b2a9:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b2ad:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b2b1:	03 c8                	add    %eax,%ecx
   18000b2b3:	8b c1                	mov    %ecx,%eax
   18000b2b5:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b2b9:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b2bd:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b2c1:	23 c8                	and    %eax,%ecx
   18000b2c3:	8b c1                	mov    %ecx,%eax
   18000b2c5:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b2c9:	f7 d1                	not    %ecx
   18000b2cb:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000b2cf:	23 d1                	and    %ecx,%edx
   18000b2d1:	8b ca                	mov    %edx,%ecx
   18000b2d3:	0b c1                	or     %ecx,%eax
   18000b2d5:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b2da:	48 6b c9 01          	imul   $0x1,%rcx,%rcx
   18000b2de:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b2e2:	b9 62 25 1e f6       	mov    $0xf61e2562,%ecx
   18000b2e7:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000b2eb:	48 03 ca             	add    %rdx,%rcx
   18000b2ee:	03 c1                	add    %ecx,%eax
   18000b2f0:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b2f4:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b2f8:	c1 e0 05             	shl    $0x5,%eax
   18000b2fb:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b2ff:	c1 e9 1b             	shr    $0x1b,%ecx
   18000b302:	0b c1                	or     %ecx,%eax
   18000b304:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b308:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b30c:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b310:	03 c8                	add    %eax,%ecx
   18000b312:	8b c1                	mov    %ecx,%eax
   18000b314:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b318:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b31c:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b320:	23 c8                	and    %eax,%ecx
   18000b322:	8b c1                	mov    %ecx,%eax
   18000b324:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b328:	f7 d1                	not    %ecx
   18000b32a:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000b32e:	23 d1                	and    %ecx,%edx
   18000b330:	8b ca                	mov    %edx,%ecx
   18000b332:	0b c1                	or     %ecx,%eax
   18000b334:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b339:	48 6b c9 06          	imul   $0x6,%rcx,%rcx
   18000b33d:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b341:	b9 40 b3 40 c0       	mov    $0xc040b340,%ecx
   18000b346:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000b34a:	48 03 ca             	add    %rdx,%rcx
   18000b34d:	03 c1                	add    %ecx,%eax
   18000b34f:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b353:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b357:	c1 e0 09             	shl    $0x9,%eax
   18000b35a:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b35e:	c1 e9 17             	shr    $0x17,%ecx
   18000b361:	0b c1                	or     %ecx,%eax
   18000b363:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b367:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b36b:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b36f:	03 c8                	add    %eax,%ecx
   18000b371:	8b c1                	mov    %ecx,%eax
   18000b373:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b377:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b37b:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b37f:	23 c8                	and    %eax,%ecx
   18000b381:	8b c1                	mov    %ecx,%eax
   18000b383:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b387:	f7 d1                	not    %ecx
   18000b389:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000b38d:	23 d1                	and    %ecx,%edx
   18000b38f:	8b ca                	mov    %edx,%ecx
   18000b391:	0b c1                	or     %ecx,%eax
   18000b393:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b398:	48 6b c9 0b          	imul   $0xb,%rcx,%rcx
   18000b39c:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b3a0:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b3a4:	8d 84 01 51 5a 5e 26 	lea    0x265e5a51(%rcx,%rax,1),%eax
   18000b3ab:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b3af:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b3b3:	c1 e0 0e             	shl    $0xe,%eax
   18000b3b6:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b3ba:	c1 e9 12             	shr    $0x12,%ecx
   18000b3bd:	0b c1                	or     %ecx,%eax
   18000b3bf:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b3c3:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b3c7:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b3cb:	03 c8                	add    %eax,%ecx
   18000b3cd:	8b c1                	mov    %ecx,%eax
   18000b3cf:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b3d3:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b3d7:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b3db:	23 c8                	and    %eax,%ecx
   18000b3dd:	8b c1                	mov    %ecx,%eax
   18000b3df:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b3e3:	f7 d1                	not    %ecx
   18000b3e5:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000b3e9:	23 d1                	and    %ecx,%edx
   18000b3eb:	8b ca                	mov    %edx,%ecx
   18000b3ed:	0b c1                	or     %ecx,%eax
   18000b3ef:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b3f4:	48 6b c9 00          	imul   $0x0,%rcx,%rcx
   18000b3f8:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b3fc:	b9 aa c7 b6 e9       	mov    $0xe9b6c7aa,%ecx
   18000b401:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000b405:	48 03 ca             	add    %rdx,%rcx
   18000b408:	03 c1                	add    %ecx,%eax
   18000b40a:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b40e:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b412:	c1 e0 14             	shl    $0x14,%eax
   18000b415:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b419:	c1 e9 0c             	shr    $0xc,%ecx
   18000b41c:	0b c1                	or     %ecx,%eax
   18000b41e:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b422:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b426:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b42a:	03 c8                	add    %eax,%ecx
   18000b42c:	8b c1                	mov    %ecx,%eax
   18000b42e:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b432:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b436:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b43a:	23 c8                	and    %eax,%ecx
   18000b43c:	8b c1                	mov    %ecx,%eax
   18000b43e:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b442:	f7 d1                	not    %ecx
   18000b444:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000b448:	23 d1                	and    %ecx,%edx
   18000b44a:	8b ca                	mov    %edx,%ecx
   18000b44c:	0b c1                	or     %ecx,%eax
   18000b44e:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b453:	48 6b c9 05          	imul   $0x5,%rcx,%rcx
   18000b457:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b45b:	b9 5d 10 2f d6       	mov    $0xd62f105d,%ecx
   18000b460:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000b464:	48 03 ca             	add    %rdx,%rcx
   18000b467:	03 c1                	add    %ecx,%eax
   18000b469:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b46d:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b471:	c1 e0 05             	shl    $0x5,%eax
   18000b474:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b478:	c1 e9 1b             	shr    $0x1b,%ecx
   18000b47b:	0b c1                	or     %ecx,%eax
   18000b47d:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b481:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b485:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b489:	03 c8                	add    %eax,%ecx
   18000b48b:	8b c1                	mov    %ecx,%eax
   18000b48d:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b491:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b495:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b499:	23 c8                	and    %eax,%ecx
   18000b49b:	8b c1                	mov    %ecx,%eax
   18000b49d:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b4a1:	f7 d1                	not    %ecx
   18000b4a3:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000b4a7:	23 d1                	and    %ecx,%edx
   18000b4a9:	8b ca                	mov    %edx,%ecx
   18000b4ab:	0b c1                	or     %ecx,%eax
   18000b4ad:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b4b2:	48 6b c9 0a          	imul   $0xa,%rcx,%rcx
   18000b4b6:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b4ba:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b4be:	8d 84 01 53 14 44 02 	lea    0x2441453(%rcx,%rax,1),%eax
   18000b4c5:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b4c9:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b4cd:	c1 e0 09             	shl    $0x9,%eax
   18000b4d0:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b4d4:	c1 e9 17             	shr    $0x17,%ecx
   18000b4d7:	0b c1                	or     %ecx,%eax
   18000b4d9:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b4dd:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b4e1:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b4e5:	03 c8                	add    %eax,%ecx
   18000b4e7:	8b c1                	mov    %ecx,%eax
   18000b4e9:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b4ed:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b4f1:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b4f5:	23 c8                	and    %eax,%ecx
   18000b4f7:	8b c1                	mov    %ecx,%eax
   18000b4f9:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b4fd:	f7 d1                	not    %ecx
   18000b4ff:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000b503:	23 d1                	and    %ecx,%edx
   18000b505:	8b ca                	mov    %edx,%ecx
   18000b507:	0b c1                	or     %ecx,%eax
   18000b509:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b50e:	48 6b c9 0f          	imul   $0xf,%rcx,%rcx
   18000b512:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b516:	b9 81 e6 a1 d8       	mov    $0xd8a1e681,%ecx
   18000b51b:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000b51f:	48 03 ca             	add    %rdx,%rcx
   18000b522:	03 c1                	add    %ecx,%eax
   18000b524:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b528:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b52c:	c1 e0 0e             	shl    $0xe,%eax
   18000b52f:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b533:	c1 e9 12             	shr    $0x12,%ecx
   18000b536:	0b c1                	or     %ecx,%eax
   18000b538:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b53c:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b540:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b544:	03 c8                	add    %eax,%ecx
   18000b546:	8b c1                	mov    %ecx,%eax
   18000b548:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b54c:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b550:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b554:	23 c8                	and    %eax,%ecx
   18000b556:	8b c1                	mov    %ecx,%eax
   18000b558:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b55c:	f7 d1                	not    %ecx
   18000b55e:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000b562:	23 d1                	and    %ecx,%edx
   18000b564:	8b ca                	mov    %edx,%ecx
   18000b566:	0b c1                	or     %ecx,%eax
   18000b568:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b56d:	48 6b c9 04          	imul   $0x4,%rcx,%rcx
   18000b571:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b575:	b9 c8 fb d3 e7       	mov    $0xe7d3fbc8,%ecx
   18000b57a:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000b57e:	48 03 ca             	add    %rdx,%rcx
   18000b581:	03 c1                	add    %ecx,%eax
   18000b583:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b587:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b58b:	c1 e0 14             	shl    $0x14,%eax
   18000b58e:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b592:	c1 e9 0c             	shr    $0xc,%ecx
   18000b595:	0b c1                	or     %ecx,%eax
   18000b597:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b59b:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b59f:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b5a3:	03 c8                	add    %eax,%ecx
   18000b5a5:	8b c1                	mov    %ecx,%eax
   18000b5a7:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b5ab:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b5af:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b5b3:	23 c8                	and    %eax,%ecx
   18000b5b5:	8b c1                	mov    %ecx,%eax
   18000b5b7:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b5bb:	f7 d1                	not    %ecx
   18000b5bd:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000b5c1:	23 d1                	and    %ecx,%edx
   18000b5c3:	8b ca                	mov    %edx,%ecx
   18000b5c5:	0b c1                	or     %ecx,%eax
   18000b5c7:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b5cc:	48 6b c9 09          	imul   $0x9,%rcx,%rcx
   18000b5d0:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b5d4:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b5d8:	8d 84 01 e6 cd e1 21 	lea    0x21e1cde6(%rcx,%rax,1),%eax
   18000b5df:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b5e3:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b5e7:	c1 e0 05             	shl    $0x5,%eax
   18000b5ea:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b5ee:	c1 e9 1b             	shr    $0x1b,%ecx
   18000b5f1:	0b c1                	or     %ecx,%eax
   18000b5f3:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b5f7:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b5fb:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b5ff:	03 c8                	add    %eax,%ecx
   18000b601:	8b c1                	mov    %ecx,%eax
   18000b603:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b607:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b60b:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b60f:	23 c8                	and    %eax,%ecx
   18000b611:	8b c1                	mov    %ecx,%eax
   18000b613:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b617:	f7 d1                	not    %ecx
   18000b619:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000b61d:	23 d1                	and    %ecx,%edx
   18000b61f:	8b ca                	mov    %edx,%ecx
   18000b621:	0b c1                	or     %ecx,%eax
   18000b623:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b628:	48 6b c9 0e          	imul   $0xe,%rcx,%rcx
   18000b62c:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b630:	b9 d6 07 37 c3       	mov    $0xc33707d6,%ecx
   18000b635:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000b639:	48 03 ca             	add    %rdx,%rcx
   18000b63c:	03 c1                	add    %ecx,%eax
   18000b63e:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b642:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b646:	c1 e0 09             	shl    $0x9,%eax
   18000b649:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b64d:	c1 e9 17             	shr    $0x17,%ecx
   18000b650:	0b c1                	or     %ecx,%eax
   18000b652:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b656:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b65a:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b65e:	03 c8                	add    %eax,%ecx
   18000b660:	8b c1                	mov    %ecx,%eax
   18000b662:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b666:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b66a:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b66e:	23 c8                	and    %eax,%ecx
   18000b670:	8b c1                	mov    %ecx,%eax
   18000b672:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b676:	f7 d1                	not    %ecx
   18000b678:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000b67c:	23 d1                	and    %ecx,%edx
   18000b67e:	8b ca                	mov    %edx,%ecx
   18000b680:	0b c1                	or     %ecx,%eax
   18000b682:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b687:	48 6b c9 03          	imul   $0x3,%rcx,%rcx
   18000b68b:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b68f:	b9 87 0d d5 f4       	mov    $0xf4d50d87,%ecx
   18000b694:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000b698:	48 03 ca             	add    %rdx,%rcx
   18000b69b:	03 c1                	add    %ecx,%eax
   18000b69d:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b6a1:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b6a5:	c1 e0 0e             	shl    $0xe,%eax
   18000b6a8:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b6ac:	c1 e9 12             	shr    $0x12,%ecx
   18000b6af:	0b c1                	or     %ecx,%eax
   18000b6b1:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b6b5:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b6b9:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b6bd:	03 c8                	add    %eax,%ecx
   18000b6bf:	8b c1                	mov    %ecx,%eax
   18000b6c1:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b6c5:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b6c9:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b6cd:	23 c8                	and    %eax,%ecx
   18000b6cf:	8b c1                	mov    %ecx,%eax
   18000b6d1:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b6d5:	f7 d1                	not    %ecx
   18000b6d7:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000b6db:	23 d1                	and    %ecx,%edx
   18000b6dd:	8b ca                	mov    %edx,%ecx
   18000b6df:	0b c1                	or     %ecx,%eax
   18000b6e1:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b6e6:	48 6b c9 08          	imul   $0x8,%rcx,%rcx
   18000b6ea:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b6ee:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b6f2:	8d 84 01 ed 14 5a 45 	lea    0x455a14ed(%rcx,%rax,1),%eax
   18000b6f9:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b6fd:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b701:	c1 e0 14             	shl    $0x14,%eax
   18000b704:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b708:	c1 e9 0c             	shr    $0xc,%ecx
   18000b70b:	0b c1                	or     %ecx,%eax
   18000b70d:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b711:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b715:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b719:	03 c8                	add    %eax,%ecx
   18000b71b:	8b c1                	mov    %ecx,%eax
   18000b71d:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b721:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b725:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b729:	23 c8                	and    %eax,%ecx
   18000b72b:	8b c1                	mov    %ecx,%eax
   18000b72d:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b731:	f7 d1                	not    %ecx
   18000b733:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000b737:	23 d1                	and    %ecx,%edx
   18000b739:	8b ca                	mov    %edx,%ecx
   18000b73b:	0b c1                	or     %ecx,%eax
   18000b73d:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b742:	48 6b c9 0d          	imul   $0xd,%rcx,%rcx
   18000b746:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b74a:	b9 05 e9 e3 a9       	mov    $0xa9e3e905,%ecx
   18000b74f:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000b753:	48 03 ca             	add    %rdx,%rcx
   18000b756:	03 c1                	add    %ecx,%eax
   18000b758:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b75c:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b760:	c1 e0 05             	shl    $0x5,%eax
   18000b763:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b767:	c1 e9 1b             	shr    $0x1b,%ecx
   18000b76a:	0b c1                	or     %ecx,%eax
   18000b76c:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b770:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b774:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b778:	03 c8                	add    %eax,%ecx
   18000b77a:	8b c1                	mov    %ecx,%eax
   18000b77c:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b780:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b784:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b788:	23 c8                	and    %eax,%ecx
   18000b78a:	8b c1                	mov    %ecx,%eax
   18000b78c:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b790:	f7 d1                	not    %ecx
   18000b792:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000b796:	23 d1                	and    %ecx,%edx
   18000b798:	8b ca                	mov    %edx,%ecx
   18000b79a:	0b c1                	or     %ecx,%eax
   18000b79c:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b7a1:	48 6b c9 02          	imul   $0x2,%rcx,%rcx
   18000b7a5:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b7a9:	b9 f8 a3 ef fc       	mov    $0xfcefa3f8,%ecx
   18000b7ae:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000b7b2:	48 03 ca             	add    %rdx,%rcx
   18000b7b5:	03 c1                	add    %ecx,%eax
   18000b7b7:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b7bb:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b7bf:	c1 e0 09             	shl    $0x9,%eax
   18000b7c2:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b7c6:	c1 e9 17             	shr    $0x17,%ecx
   18000b7c9:	0b c1                	or     %ecx,%eax
   18000b7cb:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b7cf:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b7d3:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b7d7:	03 c8                	add    %eax,%ecx
   18000b7d9:	8b c1                	mov    %ecx,%eax
   18000b7db:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b7df:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b7e3:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b7e7:	23 c8                	and    %eax,%ecx
   18000b7e9:	8b c1                	mov    %ecx,%eax
   18000b7eb:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b7ef:	f7 d1                	not    %ecx
   18000b7f1:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000b7f5:	23 d1                	and    %ecx,%edx
   18000b7f7:	8b ca                	mov    %edx,%ecx
   18000b7f9:	0b c1                	or     %ecx,%eax
   18000b7fb:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b800:	48 6b c9 07          	imul   $0x7,%rcx,%rcx
   18000b804:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b808:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b80c:	8d 84 01 d9 02 6f 67 	lea    0x676f02d9(%rcx,%rax,1),%eax
   18000b813:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b817:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b81b:	c1 e0 0e             	shl    $0xe,%eax
   18000b81e:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b822:	c1 e9 12             	shr    $0x12,%ecx
   18000b825:	0b c1                	or     %ecx,%eax
   18000b827:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b82b:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b82f:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b833:	03 c8                	add    %eax,%ecx
   18000b835:	8b c1                	mov    %ecx,%eax
   18000b837:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b83b:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b83f:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b843:	23 c8                	and    %eax,%ecx
   18000b845:	8b c1                	mov    %ecx,%eax
   18000b847:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b84b:	f7 d1                	not    %ecx
   18000b84d:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000b851:	23 d1                	and    %ecx,%edx
   18000b853:	8b ca                	mov    %edx,%ecx
   18000b855:	0b c1                	or     %ecx,%eax
   18000b857:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b85c:	48 6b c9 0c          	imul   $0xc,%rcx,%rcx
   18000b860:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b864:	b9 8a 4c 2a 8d       	mov    $0x8d2a4c8a,%ecx
   18000b869:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000b86d:	48 03 ca             	add    %rdx,%rcx
   18000b870:	03 c1                	add    %ecx,%eax
   18000b872:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b876:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b87a:	c1 e0 14             	shl    $0x14,%eax
   18000b87d:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b881:	c1 e9 0c             	shr    $0xc,%ecx
   18000b884:	0b c1                	or     %ecx,%eax
   18000b886:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b88a:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b88e:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b892:	03 c8                	add    %eax,%ecx
   18000b894:	8b c1                	mov    %ecx,%eax
   18000b896:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b89a:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b89e:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b8a2:	33 c8                	xor    %eax,%ecx
   18000b8a4:	8b c1                	mov    %ecx,%eax
   18000b8a6:	33 44 24 2c          	xor    0x2c(%rsp),%eax
   18000b8aa:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b8af:	48 6b c9 05          	imul   $0x5,%rcx,%rcx
   18000b8b3:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b8b7:	b9 42 39 fa ff       	mov    $0xfffa3942,%ecx
   18000b8bc:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000b8c0:	48 03 ca             	add    %rdx,%rcx
   18000b8c3:	03 c1                	add    %ecx,%eax
   18000b8c5:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b8c9:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b8cd:	c1 e0 04             	shl    $0x4,%eax
   18000b8d0:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b8d4:	c1 e9 1c             	shr    $0x1c,%ecx
   18000b8d7:	0b c1                	or     %ecx,%eax
   18000b8d9:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b8dd:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b8e1:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b8e5:	03 c8                	add    %eax,%ecx
   18000b8e7:	8b c1                	mov    %ecx,%eax
   18000b8e9:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000b8ed:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b8f1:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000b8f5:	33 c8                	xor    %eax,%ecx
   18000b8f7:	8b c1                	mov    %ecx,%eax
   18000b8f9:	33 44 24 28          	xor    0x28(%rsp),%eax
   18000b8fd:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b902:	48 6b c9 08          	imul   $0x8,%rcx,%rcx
   18000b906:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b90a:	b9 81 f6 71 87       	mov    $0x8771f681,%ecx
   18000b90f:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000b913:	48 03 ca             	add    %rdx,%rcx
   18000b916:	03 c1                	add    %ecx,%eax
   18000b918:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b91c:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b920:	c1 e0 0b             	shl    $0xb,%eax
   18000b923:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b927:	c1 e9 15             	shr    $0x15,%ecx
   18000b92a:	0b c1                	or     %ecx,%eax
   18000b92c:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b930:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b934:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b938:	03 c8                	add    %eax,%ecx
   18000b93a:	8b c1                	mov    %ecx,%eax
   18000b93c:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000b940:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000b944:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000b948:	33 c8                	xor    %eax,%ecx
   18000b94a:	8b c1                	mov    %ecx,%eax
   18000b94c:	33 44 24 24          	xor    0x24(%rsp),%eax
   18000b950:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b955:	48 6b c9 0b          	imul   $0xb,%rcx,%rcx
   18000b959:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b95d:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b961:	8d 84 01 22 61 9d 6d 	lea    0x6d9d6122(%rcx,%rax,1),%eax
   18000b968:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b96c:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b970:	c1 e0 10             	shl    $0x10,%eax
   18000b973:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b977:	c1 e9 10             	shr    $0x10,%ecx
   18000b97a:	0b c1                	or     %ecx,%eax
   18000b97c:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b980:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b984:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b988:	03 c8                	add    %eax,%ecx
   18000b98a:	8b c1                	mov    %ecx,%eax
   18000b98c:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000b990:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000b994:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000b998:	33 c8                	xor    %eax,%ecx
   18000b99a:	8b c1                	mov    %ecx,%eax
   18000b99c:	33 44 24 20          	xor    0x20(%rsp),%eax
   18000b9a0:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b9a5:	48 6b c9 0e          	imul   $0xe,%rcx,%rcx
   18000b9a9:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000b9ad:	b9 0c 38 e5 fd       	mov    $0xfde5380c,%ecx
   18000b9b2:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000b9b6:	48 03 ca             	add    %rdx,%rcx
   18000b9b9:	03 c1                	add    %ecx,%eax
   18000b9bb:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b9bf:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000b9c3:	c1 e0 17             	shl    $0x17,%eax
   18000b9c6:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b9ca:	c1 e9 09             	shr    $0x9,%ecx
   18000b9cd:	0b c1                	or     %ecx,%eax
   18000b9cf:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b9d3:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b9d7:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b9db:	03 c8                	add    %eax,%ecx
   18000b9dd:	8b c1                	mov    %ecx,%eax
   18000b9df:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000b9e3:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000b9e7:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000b9eb:	33 c8                	xor    %eax,%ecx
   18000b9ed:	8b c1                	mov    %ecx,%eax
   18000b9ef:	33 44 24 2c          	xor    0x2c(%rsp),%eax
   18000b9f3:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000b9f8:	48 6b c9 01          	imul   $0x1,%rcx,%rcx
   18000b9fc:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000ba00:	b9 44 ea be a4       	mov    $0xa4beea44,%ecx
   18000ba05:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000ba09:	48 03 ca             	add    %rdx,%rcx
   18000ba0c:	03 c1                	add    %ecx,%eax
   18000ba0e:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000ba12:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000ba16:	c1 e0 04             	shl    $0x4,%eax
   18000ba19:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000ba1d:	c1 e9 1c             	shr    $0x1c,%ecx
   18000ba20:	0b c1                	or     %ecx,%eax
   18000ba22:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000ba26:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000ba2a:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000ba2e:	03 c8                	add    %eax,%ecx
   18000ba30:	8b c1                	mov    %ecx,%eax
   18000ba32:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000ba36:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000ba3a:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000ba3e:	33 c8                	xor    %eax,%ecx
   18000ba40:	8b c1                	mov    %ecx,%eax
   18000ba42:	33 44 24 28          	xor    0x28(%rsp),%eax
   18000ba46:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000ba4b:	48 6b c9 04          	imul   $0x4,%rcx,%rcx
   18000ba4f:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000ba53:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000ba57:	8d 84 01 a9 cf de 4b 	lea    0x4bdecfa9(%rcx,%rax,1),%eax
   18000ba5e:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000ba62:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000ba66:	c1 e0 0b             	shl    $0xb,%eax
   18000ba69:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000ba6d:	c1 e9 15             	shr    $0x15,%ecx
   18000ba70:	0b c1                	or     %ecx,%eax
   18000ba72:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000ba76:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000ba7a:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000ba7e:	03 c8                	add    %eax,%ecx
   18000ba80:	8b c1                	mov    %ecx,%eax
   18000ba82:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000ba86:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000ba8a:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000ba8e:	33 c8                	xor    %eax,%ecx
   18000ba90:	8b c1                	mov    %ecx,%eax
   18000ba92:	33 44 24 24          	xor    0x24(%rsp),%eax
   18000ba96:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000ba9b:	48 6b c9 07          	imul   $0x7,%rcx,%rcx
   18000ba9f:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000baa3:	b9 60 4b bb f6       	mov    $0xf6bb4b60,%ecx
   18000baa8:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000baac:	48 03 ca             	add    %rdx,%rcx
   18000baaf:	03 c1                	add    %ecx,%eax
   18000bab1:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000bab5:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000bab9:	c1 e0 10             	shl    $0x10,%eax
   18000babc:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bac0:	c1 e9 10             	shr    $0x10,%ecx
   18000bac3:	0b c1                	or     %ecx,%eax
   18000bac5:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000bac9:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000bacd:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bad1:	03 c8                	add    %eax,%ecx
   18000bad3:	8b c1                	mov    %ecx,%eax
   18000bad5:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000bad9:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000badd:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bae1:	33 c8                	xor    %eax,%ecx
   18000bae3:	8b c1                	mov    %ecx,%eax
   18000bae5:	33 44 24 20          	xor    0x20(%rsp),%eax
   18000bae9:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000baee:	48 6b c9 0a          	imul   $0xa,%rcx,%rcx
   18000baf2:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000baf6:	b9 70 bc bf be       	mov    $0xbebfbc70,%ecx
   18000bafb:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000baff:	48 03 ca             	add    %rdx,%rcx
   18000bb02:	03 c1                	add    %ecx,%eax
   18000bb04:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000bb08:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000bb0c:	c1 e0 17             	shl    $0x17,%eax
   18000bb0f:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bb13:	c1 e9 09             	shr    $0x9,%ecx
   18000bb16:	0b c1                	or     %ecx,%eax
   18000bb18:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000bb1c:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000bb20:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bb24:	03 c8                	add    %eax,%ecx
   18000bb26:	8b c1                	mov    %ecx,%eax
   18000bb28:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000bb2c:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000bb30:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bb34:	33 c8                	xor    %eax,%ecx
   18000bb36:	8b c1                	mov    %ecx,%eax
   18000bb38:	33 44 24 2c          	xor    0x2c(%rsp),%eax
   18000bb3c:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bb41:	48 6b c9 0d          	imul   $0xd,%rcx,%rcx
   18000bb45:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bb49:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bb4d:	8d 84 01 c6 7e 9b 28 	lea    0x289b7ec6(%rcx,%rax,1),%eax
   18000bb54:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000bb58:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000bb5c:	c1 e0 04             	shl    $0x4,%eax
   18000bb5f:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bb63:	c1 e9 1c             	shr    $0x1c,%ecx
   18000bb66:	0b c1                	or     %ecx,%eax
   18000bb68:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000bb6c:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000bb70:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bb74:	03 c8                	add    %eax,%ecx
   18000bb76:	8b c1                	mov    %ecx,%eax
   18000bb78:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000bb7c:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000bb80:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bb84:	33 c8                	xor    %eax,%ecx
   18000bb86:	8b c1                	mov    %ecx,%eax
   18000bb88:	33 44 24 28          	xor    0x28(%rsp),%eax
   18000bb8c:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bb91:	48 6b c9 00          	imul   $0x0,%rcx,%rcx
   18000bb95:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bb99:	b9 fa 27 a1 ea       	mov    $0xeaa127fa,%ecx
   18000bb9e:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000bba2:	48 03 ca             	add    %rdx,%rcx
   18000bba5:	03 c1                	add    %ecx,%eax
   18000bba7:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000bbab:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000bbaf:	c1 e0 0b             	shl    $0xb,%eax
   18000bbb2:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000bbb6:	c1 e9 15             	shr    $0x15,%ecx
   18000bbb9:	0b c1                	or     %ecx,%eax
   18000bbbb:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000bbbf:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000bbc3:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000bbc7:	03 c8                	add    %eax,%ecx
   18000bbc9:	8b c1                	mov    %ecx,%eax
   18000bbcb:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000bbcf:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000bbd3:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000bbd7:	33 c8                	xor    %eax,%ecx
   18000bbd9:	8b c1                	mov    %ecx,%eax
   18000bbdb:	33 44 24 24          	xor    0x24(%rsp),%eax
   18000bbdf:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bbe4:	48 6b c9 03          	imul   $0x3,%rcx,%rcx
   18000bbe8:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bbec:	b9 85 30 ef d4       	mov    $0xd4ef3085,%ecx
   18000bbf1:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000bbf5:	48 03 ca             	add    %rdx,%rcx
   18000bbf8:	03 c1                	add    %ecx,%eax
   18000bbfa:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000bbfe:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000bc02:	c1 e0 10             	shl    $0x10,%eax
   18000bc05:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bc09:	c1 e9 10             	shr    $0x10,%ecx
   18000bc0c:	0b c1                	or     %ecx,%eax
   18000bc0e:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000bc12:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000bc16:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bc1a:	03 c8                	add    %eax,%ecx
   18000bc1c:	8b c1                	mov    %ecx,%eax
   18000bc1e:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000bc22:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000bc26:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bc2a:	33 c8                	xor    %eax,%ecx
   18000bc2c:	8b c1                	mov    %ecx,%eax
   18000bc2e:	33 44 24 20          	xor    0x20(%rsp),%eax
   18000bc32:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bc37:	48 6b c9 06          	imul   $0x6,%rcx,%rcx
   18000bc3b:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bc3f:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bc43:	8d 84 01 05 1d 88 04 	lea    0x4881d05(%rcx,%rax,1),%eax
   18000bc4a:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000bc4e:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000bc52:	c1 e0 17             	shl    $0x17,%eax
   18000bc55:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bc59:	c1 e9 09             	shr    $0x9,%ecx
   18000bc5c:	0b c1                	or     %ecx,%eax
   18000bc5e:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000bc62:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000bc66:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bc6a:	03 c8                	add    %eax,%ecx
   18000bc6c:	8b c1                	mov    %ecx,%eax
   18000bc6e:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000bc72:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000bc76:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bc7a:	33 c8                	xor    %eax,%ecx
   18000bc7c:	8b c1                	mov    %ecx,%eax
   18000bc7e:	33 44 24 2c          	xor    0x2c(%rsp),%eax
   18000bc82:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bc87:	48 6b c9 09          	imul   $0x9,%rcx,%rcx
   18000bc8b:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bc8f:	b9 39 d0 d4 d9       	mov    $0xd9d4d039,%ecx
   18000bc94:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000bc98:	48 03 ca             	add    %rdx,%rcx
   18000bc9b:	03 c1                	add    %ecx,%eax
   18000bc9d:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000bca1:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000bca5:	c1 e0 04             	shl    $0x4,%eax
   18000bca8:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bcac:	c1 e9 1c             	shr    $0x1c,%ecx
   18000bcaf:	0b c1                	or     %ecx,%eax
   18000bcb1:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000bcb5:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000bcb9:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bcbd:	03 c8                	add    %eax,%ecx
   18000bcbf:	8b c1                	mov    %ecx,%eax
   18000bcc1:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000bcc5:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000bcc9:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bccd:	33 c8                	xor    %eax,%ecx
   18000bccf:	8b c1                	mov    %ecx,%eax
   18000bcd1:	33 44 24 28          	xor    0x28(%rsp),%eax
   18000bcd5:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bcda:	48 6b c9 0c          	imul   $0xc,%rcx,%rcx
   18000bcde:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bce2:	b9 e5 99 db e6       	mov    $0xe6db99e5,%ecx
   18000bce7:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000bceb:	48 03 ca             	add    %rdx,%rcx
   18000bcee:	03 c1                	add    %ecx,%eax
   18000bcf0:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000bcf4:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000bcf8:	c1 e0 0b             	shl    $0xb,%eax
   18000bcfb:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000bcff:	c1 e9 15             	shr    $0x15,%ecx
   18000bd02:	0b c1                	or     %ecx,%eax
   18000bd04:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000bd08:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000bd0c:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000bd10:	03 c8                	add    %eax,%ecx
   18000bd12:	8b c1                	mov    %ecx,%eax
   18000bd14:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000bd18:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000bd1c:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000bd20:	33 c8                	xor    %eax,%ecx
   18000bd22:	8b c1                	mov    %ecx,%eax
   18000bd24:	33 44 24 24          	xor    0x24(%rsp),%eax
   18000bd28:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bd2d:	48 6b c9 0f          	imul   $0xf,%rcx,%rcx
   18000bd31:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bd35:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bd39:	8d 84 01 f8 7c a2 1f 	lea    0x1fa27cf8(%rcx,%rax,1),%eax
   18000bd40:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000bd44:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000bd48:	c1 e0 10             	shl    $0x10,%eax
   18000bd4b:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bd4f:	c1 e9 10             	shr    $0x10,%ecx
   18000bd52:	0b c1                	or     %ecx,%eax
   18000bd54:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000bd58:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000bd5c:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bd60:	03 c8                	add    %eax,%ecx
   18000bd62:	8b c1                	mov    %ecx,%eax
   18000bd64:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000bd68:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000bd6c:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bd70:	33 c8                	xor    %eax,%ecx
   18000bd72:	8b c1                	mov    %ecx,%eax
   18000bd74:	33 44 24 20          	xor    0x20(%rsp),%eax
   18000bd78:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bd7d:	48 6b c9 02          	imul   $0x2,%rcx,%rcx
   18000bd81:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bd85:	b9 65 56 ac c4       	mov    $0xc4ac5665,%ecx
   18000bd8a:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000bd8e:	48 03 ca             	add    %rdx,%rcx
   18000bd91:	03 c1                	add    %ecx,%eax
   18000bd93:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000bd97:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000bd9b:	c1 e0 17             	shl    $0x17,%eax
   18000bd9e:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bda2:	c1 e9 09             	shr    $0x9,%ecx
   18000bda5:	0b c1                	or     %ecx,%eax
   18000bda7:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000bdab:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000bdaf:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bdb3:	03 c8                	add    %eax,%ecx
   18000bdb5:	8b c1                	mov    %ecx,%eax
   18000bdb7:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000bdbb:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000bdbf:	f7 d0                	not    %eax
   18000bdc1:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bdc5:	0b c8                	or     %eax,%ecx
   18000bdc7:	8b c1                	mov    %ecx,%eax
   18000bdc9:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bdcd:	33 c8                	xor    %eax,%ecx
   18000bdcf:	8b c1                	mov    %ecx,%eax
   18000bdd1:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bdd6:	48 6b c9 00          	imul   $0x0,%rcx,%rcx
   18000bdda:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bdde:	b9 44 22 29 f4       	mov    $0xf4292244,%ecx
   18000bde3:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000bde7:	48 03 ca             	add    %rdx,%rcx
   18000bdea:	03 c1                	add    %ecx,%eax
   18000bdec:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000bdf0:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000bdf4:	c1 e0 06             	shl    $0x6,%eax
   18000bdf7:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bdfb:	c1 e9 1a             	shr    $0x1a,%ecx
   18000bdfe:	0b c1                	or     %ecx,%eax
   18000be00:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000be04:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000be08:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000be0c:	03 c8                	add    %eax,%ecx
   18000be0e:	8b c1                	mov    %ecx,%eax
   18000be10:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000be14:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000be18:	f7 d0                	not    %eax
   18000be1a:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000be1e:	0b c8                	or     %eax,%ecx
   18000be20:	8b c1                	mov    %ecx,%eax
   18000be22:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000be26:	33 c8                	xor    %eax,%ecx
   18000be28:	8b c1                	mov    %ecx,%eax
   18000be2a:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000be2f:	48 6b c9 07          	imul   $0x7,%rcx,%rcx
   18000be33:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000be37:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000be3b:	8d 84 01 97 ff 2a 43 	lea    0x432aff97(%rcx,%rax,1),%eax
   18000be42:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000be46:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000be4a:	c1 e0 0a             	shl    $0xa,%eax
   18000be4d:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000be51:	c1 e9 16             	shr    $0x16,%ecx
   18000be54:	0b c1                	or     %ecx,%eax
   18000be56:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000be5a:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000be5e:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000be62:	03 c8                	add    %eax,%ecx
   18000be64:	8b c1                	mov    %ecx,%eax
   18000be66:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000be6a:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000be6e:	f7 d0                	not    %eax
   18000be70:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000be74:	0b c8                	or     %eax,%ecx
   18000be76:	8b c1                	mov    %ecx,%eax
   18000be78:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000be7c:	33 c8                	xor    %eax,%ecx
   18000be7e:	8b c1                	mov    %ecx,%eax
   18000be80:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000be85:	48 6b c9 0e          	imul   $0xe,%rcx,%rcx
   18000be89:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000be8d:	b9 a7 23 94 ab       	mov    $0xab9423a7,%ecx
   18000be92:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000be96:	48 03 ca             	add    %rdx,%rcx
   18000be99:	03 c1                	add    %ecx,%eax
   18000be9b:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000be9f:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000bea3:	c1 e0 0f             	shl    $0xf,%eax
   18000bea6:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000beaa:	c1 e9 11             	shr    $0x11,%ecx
   18000bead:	0b c1                	or     %ecx,%eax
   18000beaf:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000beb3:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000beb7:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bebb:	03 c8                	add    %eax,%ecx
   18000bebd:	8b c1                	mov    %ecx,%eax
   18000bebf:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000bec3:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000bec7:	f7 d0                	not    %eax
   18000bec9:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000becd:	0b c8                	or     %eax,%ecx
   18000becf:	8b c1                	mov    %ecx,%eax
   18000bed1:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000bed5:	33 c8                	xor    %eax,%ecx
   18000bed7:	8b c1                	mov    %ecx,%eax
   18000bed9:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bede:	48 6b c9 05          	imul   $0x5,%rcx,%rcx
   18000bee2:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bee6:	b9 39 a0 93 fc       	mov    $0xfc93a039,%ecx
   18000beeb:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000beef:	48 03 ca             	add    %rdx,%rcx
   18000bef2:	03 c1                	add    %ecx,%eax
   18000bef4:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000bef8:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000befc:	c1 e0 15             	shl    $0x15,%eax
   18000beff:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bf03:	c1 e9 0b             	shr    $0xb,%ecx
   18000bf06:	0b c1                	or     %ecx,%eax
   18000bf08:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000bf0c:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000bf10:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bf14:	03 c8                	add    %eax,%ecx
   18000bf16:	8b c1                	mov    %ecx,%eax
   18000bf18:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000bf1c:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000bf20:	f7 d0                	not    %eax
   18000bf22:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bf26:	0b c8                	or     %eax,%ecx
   18000bf28:	8b c1                	mov    %ecx,%eax
   18000bf2a:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000bf2e:	33 c8                	xor    %eax,%ecx
   18000bf30:	8b c1                	mov    %ecx,%eax
   18000bf32:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bf37:	48 6b c9 0c          	imul   $0xc,%rcx,%rcx
   18000bf3b:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bf3f:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bf43:	8d 84 01 c3 59 5b 65 	lea    0x655b59c3(%rcx,%rax,1),%eax
   18000bf4a:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000bf4e:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000bf52:	c1 e0 06             	shl    $0x6,%eax
   18000bf55:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bf59:	c1 e9 1a             	shr    $0x1a,%ecx
   18000bf5c:	0b c1                	or     %ecx,%eax
   18000bf5e:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000bf62:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000bf66:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bf6a:	03 c8                	add    %eax,%ecx
   18000bf6c:	8b c1                	mov    %ecx,%eax
   18000bf6e:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000bf72:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000bf76:	f7 d0                	not    %eax
   18000bf78:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bf7c:	0b c8                	or     %eax,%ecx
   18000bf7e:	8b c1                	mov    %ecx,%eax
   18000bf80:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000bf84:	33 c8                	xor    %eax,%ecx
   18000bf86:	8b c1                	mov    %ecx,%eax
   18000bf88:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bf8d:	48 6b c9 03          	imul   $0x3,%rcx,%rcx
   18000bf91:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bf95:	b9 92 cc 0c 8f       	mov    $0x8f0ccc92,%ecx
   18000bf9a:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000bf9e:	48 03 ca             	add    %rdx,%rcx
   18000bfa1:	03 c1                	add    %ecx,%eax
   18000bfa3:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000bfa7:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000bfab:	c1 e0 0a             	shl    $0xa,%eax
   18000bfae:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000bfb2:	c1 e9 16             	shr    $0x16,%ecx
   18000bfb5:	0b c1                	or     %ecx,%eax
   18000bfb7:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000bfbb:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000bfbf:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000bfc3:	03 c8                	add    %eax,%ecx
   18000bfc5:	8b c1                	mov    %ecx,%eax
   18000bfc7:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000bfcb:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000bfcf:	f7 d0                	not    %eax
   18000bfd1:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000bfd5:	0b c8                	or     %eax,%ecx
   18000bfd7:	8b c1                	mov    %ecx,%eax
   18000bfd9:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000bfdd:	33 c8                	xor    %eax,%ecx
   18000bfdf:	8b c1                	mov    %ecx,%eax
   18000bfe1:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000bfe6:	48 6b c9 0a          	imul   $0xa,%rcx,%rcx
   18000bfea:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000bfee:	b9 7d f4 ef ff       	mov    $0xffeff47d,%ecx
   18000bff3:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000bff7:	48 03 ca             	add    %rdx,%rcx
   18000bffa:	03 c1                	add    %ecx,%eax
   18000bffc:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000c000:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c004:	c1 e0 0f             	shl    $0xf,%eax
   18000c007:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000c00b:	c1 e9 11             	shr    $0x11,%ecx
   18000c00e:	0b c1                	or     %ecx,%eax
   18000c010:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000c014:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000c018:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000c01c:	03 c8                	add    %eax,%ecx
   18000c01e:	8b c1                	mov    %ecx,%eax
   18000c020:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000c024:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000c028:	f7 d0                	not    %eax
   18000c02a:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000c02e:	0b c8                	or     %eax,%ecx
   18000c030:	8b c1                	mov    %ecx,%eax
   18000c032:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000c036:	33 c8                	xor    %eax,%ecx
   18000c038:	8b c1                	mov    %ecx,%eax
   18000c03a:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c03f:	48 6b c9 01          	imul   $0x1,%rcx,%rcx
   18000c043:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000c047:	b9 d1 5d 84 85       	mov    $0x85845dd1,%ecx
   18000c04c:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000c050:	48 03 ca             	add    %rdx,%rcx
   18000c053:	03 c1                	add    %ecx,%eax
   18000c055:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000c059:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000c05d:	c1 e0 15             	shl    $0x15,%eax
   18000c060:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000c064:	c1 e9 0b             	shr    $0xb,%ecx
   18000c067:	0b c1                	or     %ecx,%eax
   18000c069:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000c06d:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c071:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000c075:	03 c8                	add    %eax,%ecx
   18000c077:	8b c1                	mov    %ecx,%eax
   18000c079:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000c07d:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000c081:	f7 d0                	not    %eax
   18000c083:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000c087:	0b c8                	or     %eax,%ecx
   18000c089:	8b c1                	mov    %ecx,%eax
   18000c08b:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000c08f:	33 c8                	xor    %eax,%ecx
   18000c091:	8b c1                	mov    %ecx,%eax
   18000c093:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c098:	48 6b c9 08          	imul   $0x8,%rcx,%rcx
   18000c09c:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000c0a0:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000c0a4:	8d 84 01 4f 7e a8 6f 	lea    0x6fa87e4f(%rcx,%rax,1),%eax
   18000c0ab:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000c0af:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000c0b3:	c1 e0 06             	shl    $0x6,%eax
   18000c0b6:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000c0ba:	c1 e9 1a             	shr    $0x1a,%ecx
   18000c0bd:	0b c1                	or     %ecx,%eax
   18000c0bf:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000c0c3:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000c0c7:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000c0cb:	03 c8                	add    %eax,%ecx
   18000c0cd:	8b c1                	mov    %ecx,%eax
   18000c0cf:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000c0d3:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c0d7:	f7 d0                	not    %eax
   18000c0d9:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000c0dd:	0b c8                	or     %eax,%ecx
   18000c0df:	8b c1                	mov    %ecx,%eax
   18000c0e1:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000c0e5:	33 c8                	xor    %eax,%ecx
   18000c0e7:	8b c1                	mov    %ecx,%eax
   18000c0e9:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c0ee:	48 6b c9 0f          	imul   $0xf,%rcx,%rcx
   18000c0f2:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000c0f6:	b9 e0 e6 2c fe       	mov    $0xfe2ce6e0,%ecx
   18000c0fb:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000c0ff:	48 03 ca             	add    %rdx,%rcx
   18000c102:	03 c1                	add    %ecx,%eax
   18000c104:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000c108:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000c10c:	c1 e0 0a             	shl    $0xa,%eax
   18000c10f:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000c113:	c1 e9 16             	shr    $0x16,%ecx
   18000c116:	0b c1                	or     %ecx,%eax
   18000c118:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000c11c:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000c120:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000c124:	03 c8                	add    %eax,%ecx
   18000c126:	8b c1                	mov    %ecx,%eax
   18000c128:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000c12c:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000c130:	f7 d0                	not    %eax
   18000c132:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000c136:	0b c8                	or     %eax,%ecx
   18000c138:	8b c1                	mov    %ecx,%eax
   18000c13a:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000c13e:	33 c8                	xor    %eax,%ecx
   18000c140:	8b c1                	mov    %ecx,%eax
   18000c142:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c147:	48 6b c9 06          	imul   $0x6,%rcx,%rcx
   18000c14b:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000c14f:	b9 14 43 01 a3       	mov    $0xa3014314,%ecx
   18000c154:	8b 54 24 28          	mov    0x28(%rsp),%edx
   18000c158:	48 03 ca             	add    %rdx,%rcx
   18000c15b:	03 c1                	add    %ecx,%eax
   18000c15d:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000c161:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c165:	c1 e0 0f             	shl    $0xf,%eax
   18000c168:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000c16c:	c1 e9 11             	shr    $0x11,%ecx
   18000c16f:	0b c1                	or     %ecx,%eax
   18000c171:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000c175:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000c179:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000c17d:	03 c8                	add    %eax,%ecx
   18000c17f:	8b c1                	mov    %ecx,%eax
   18000c181:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000c185:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000c189:	f7 d0                	not    %eax
   18000c18b:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000c18f:	0b c8                	or     %eax,%ecx
   18000c191:	8b c1                	mov    %ecx,%eax
   18000c193:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000c197:	33 c8                	xor    %eax,%ecx
   18000c199:	8b c1                	mov    %ecx,%eax
   18000c19b:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c1a0:	48 6b c9 0d          	imul   $0xd,%rcx,%rcx
   18000c1a4:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000c1a8:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000c1ac:	8d 84 01 a1 11 08 4e 	lea    0x4e0811a1(%rcx,%rax,1),%eax
   18000c1b3:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000c1b7:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000c1bb:	c1 e0 15             	shl    $0x15,%eax
   18000c1be:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000c1c2:	c1 e9 0b             	shr    $0xb,%ecx
   18000c1c5:	0b c1                	or     %ecx,%eax
   18000c1c7:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000c1cb:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c1cf:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000c1d3:	03 c8                	add    %eax,%ecx
   18000c1d5:	8b c1                	mov    %ecx,%eax
   18000c1d7:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000c1db:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000c1df:	f7 d0                	not    %eax
   18000c1e1:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000c1e5:	0b c8                	or     %eax,%ecx
   18000c1e7:	8b c1                	mov    %ecx,%eax
   18000c1e9:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000c1ed:	33 c8                	xor    %eax,%ecx
   18000c1ef:	8b c1                	mov    %ecx,%eax
   18000c1f1:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c1f6:	48 6b c9 04          	imul   $0x4,%rcx,%rcx
   18000c1fa:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000c1fe:	b9 82 7e 53 f7       	mov    $0xf7537e82,%ecx
   18000c203:	8b 54 24 20          	mov    0x20(%rsp),%edx
   18000c207:	48 03 ca             	add    %rdx,%rcx
   18000c20a:	03 c1                	add    %ecx,%eax
   18000c20c:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000c210:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000c214:	c1 e0 06             	shl    $0x6,%eax
   18000c217:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000c21b:	c1 e9 1a             	shr    $0x1a,%ecx
   18000c21e:	0b c1                	or     %ecx,%eax
   18000c220:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000c224:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000c228:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000c22c:	03 c8                	add    %eax,%ecx
   18000c22e:	8b c1                	mov    %ecx,%eax
   18000c230:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000c234:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c238:	f7 d0                	not    %eax
   18000c23a:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000c23e:	0b c8                	or     %eax,%ecx
   18000c240:	8b c1                	mov    %ecx,%eax
   18000c242:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000c246:	33 c8                	xor    %eax,%ecx
   18000c248:	8b c1                	mov    %ecx,%eax
   18000c24a:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c24f:	48 6b c9 0b          	imul   $0xb,%rcx,%rcx
   18000c253:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000c257:	b9 35 f2 3a bd       	mov    $0xbd3af235,%ecx
   18000c25c:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000c260:	48 03 ca             	add    %rdx,%rcx
   18000c263:	03 c1                	add    %ecx,%eax
   18000c265:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000c269:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000c26d:	c1 e0 0a             	shl    $0xa,%eax
   18000c270:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000c274:	c1 e9 16             	shr    $0x16,%ecx
   18000c277:	0b c1                	or     %ecx,%eax
   18000c279:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000c27d:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000c281:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000c285:	03 c8                	add    %eax,%ecx
   18000c287:	8b c1                	mov    %ecx,%eax
   18000c289:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000c28d:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000c291:	f7 d0                	not    %eax
   18000c293:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000c297:	0b c8                	or     %eax,%ecx
   18000c299:	8b c1                	mov    %ecx,%eax
   18000c29b:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000c29f:	33 c8                	xor    %eax,%ecx
   18000c2a1:	8b c1                	mov    %ecx,%eax
   18000c2a3:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c2a8:	48 6b c9 02          	imul   $0x2,%rcx,%rcx
   18000c2ac:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000c2b0:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000c2b4:	8d 84 01 bb d2 d7 2a 	lea    0x2ad7d2bb(%rcx,%rax,1),%eax
   18000c2bb:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000c2bf:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c2c3:	c1 e0 0f             	shl    $0xf,%eax
   18000c2c6:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000c2ca:	c1 e9 11             	shr    $0x11,%ecx
   18000c2cd:	0b c1                	or     %ecx,%eax
   18000c2cf:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000c2d3:	8b 44 24 2c          	mov    0x2c(%rsp),%eax
   18000c2d7:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000c2db:	03 c8                	add    %eax,%ecx
   18000c2dd:	8b c1                	mov    %ecx,%eax
   18000c2df:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000c2e3:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000c2e7:	f7 d0                	not    %eax
   18000c2e9:	8b 4c 24 28          	mov    0x28(%rsp),%ecx
   18000c2ed:	0b c8                	or     %eax,%ecx
   18000c2ef:	8b c1                	mov    %ecx,%eax
   18000c2f1:	8b 4c 24 2c          	mov    0x2c(%rsp),%ecx
   18000c2f5:	33 c8                	xor    %eax,%ecx
   18000c2f7:	8b c1                	mov    %ecx,%eax
   18000c2f9:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c2fe:	48 6b c9 09          	imul   $0x9,%rcx,%rcx
   18000c302:	03 44 0c 30          	add    0x30(%rsp,%rcx,1),%eax
   18000c306:	b9 91 d3 86 eb       	mov    $0xeb86d391,%ecx
   18000c30b:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000c30f:	48 03 ca             	add    %rdx,%rcx
   18000c312:	03 c1                	add    %ecx,%eax
   18000c314:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000c318:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000c31c:	c1 e0 15             	shl    $0x15,%eax
   18000c31f:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000c323:	c1 e9 0b             	shr    $0xb,%ecx
   18000c326:	0b c1                	or     %ecx,%eax
   18000c328:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000c32c:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c330:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000c334:	03 c8                	add    %eax,%ecx
   18000c336:	8b c1                	mov    %ecx,%eax
   18000c338:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000c33c:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c341:	48 6b c0 00          	imul   $0x0,%rax,%rax
   18000c345:	48 8b 8c 24 90 00 00 	mov    0x90(%rsp),%rcx
   18000c34c:	00 
   18000c34d:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   18000c350:	03 44 24 20          	add    0x20(%rsp),%eax
   18000c354:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c359:	48 6b c9 00          	imul   $0x0,%rcx,%rcx
   18000c35d:	48 8b 94 24 90 00 00 	mov    0x90(%rsp),%rdx
   18000c364:	00 
   18000c365:	89 04 0a             	mov    %eax,(%rdx,%rcx,1)
   18000c368:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c36d:	48 6b c0 01          	imul   $0x1,%rax,%rax
   18000c371:	48 8b 8c 24 90 00 00 	mov    0x90(%rsp),%rcx
   18000c378:	00 
   18000c379:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   18000c37c:	03 44 24 24          	add    0x24(%rsp),%eax
   18000c380:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c385:	48 6b c9 01          	imul   $0x1,%rcx,%rcx
   18000c389:	48 8b 94 24 90 00 00 	mov    0x90(%rsp),%rdx
   18000c390:	00 
   18000c391:	89 04 0a             	mov    %eax,(%rdx,%rcx,1)
   18000c394:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c399:	48 6b c0 02          	imul   $0x2,%rax,%rax
   18000c39d:	48 8b 8c 24 90 00 00 	mov    0x90(%rsp),%rcx
   18000c3a4:	00 
   18000c3a5:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   18000c3a8:	03 44 24 28          	add    0x28(%rsp),%eax
   18000c3ac:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c3b1:	48 6b c9 02          	imul   $0x2,%rcx,%rcx
   18000c3b5:	48 8b 94 24 90 00 00 	mov    0x90(%rsp),%rdx
   18000c3bc:	00 
   18000c3bd:	89 04 0a             	mov    %eax,(%rdx,%rcx,1)
   18000c3c0:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c3c5:	48 6b c0 03          	imul   $0x3,%rax,%rax
   18000c3c9:	48 8b 8c 24 90 00 00 	mov    0x90(%rsp),%rcx
   18000c3d0:	00 
   18000c3d1:	8b 04 01             	mov    (%rcx,%rax,1),%eax
   18000c3d4:	03 44 24 2c          	add    0x2c(%rsp),%eax
   18000c3d8:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c3dd:	48 6b c9 03          	imul   $0x3,%rcx,%rcx
   18000c3e1:	48 8b 94 24 90 00 00 	mov    0x90(%rsp),%rdx
   18000c3e8:	00 
   18000c3e9:	89 04 0a             	mov    %eax,(%rdx,%rcx,1)
   18000c3ec:	41 b8 40 00 00 00    	mov    $0x40,%r8d
   18000c3f2:	33 d2                	xor    %edx,%edx
   18000c3f4:	48 8d 4c 24 30       	lea    0x30(%rsp),%rcx
   18000c3f9:	e8 4e 21 00 00       	call   0x18000e54c
   18000c3fe:	48 8b 4c 24 70       	mov    0x70(%rsp),%rcx
   18000c403:	48 33 cc             	xor    %rsp,%rcx
   18000c406:	e8 e5 15 00 00       	call   0x18000d9f0
   18000c40b:	48 81 c4 88 00 00 00 	add    $0x88,%rsp
   18000c412:	c3                   	ret
   18000c413:	cc                   	int3
   18000c414:	cc                   	int3
   18000c415:	cc                   	int3
   18000c416:	cc                   	int3
   18000c417:	cc                   	int3
   18000c418:	cc                   	int3
   18000c419:	cc                   	int3
   18000c41a:	cc                   	int3
   18000c41b:	cc                   	int3
   18000c41c:	cc                   	int3
   18000c41d:	cc                   	int3
   18000c41e:	cc                   	int3
   18000c41f:	cc                   	int3
   18000c420:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   18000c425:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000c42a:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000c42f:	48 83 ec 18          	sub    $0x18,%rsp
   18000c433:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   18000c43a:	00 
   18000c43b:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   18000c442:	eb 13                	jmp    0x18000c457
   18000c444:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000c448:	ff c0                	inc    %eax
   18000c44a:	89 44 24 04          	mov    %eax,0x4(%rsp)
   18000c44e:	8b 04 24             	mov    (%rsp),%eax
   18000c451:	83 c0 04             	add    $0x4,%eax
   18000c454:	89 04 24             	mov    %eax,(%rsp)
   18000c457:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000c45b:	39 04 24             	cmp    %eax,(%rsp)
   18000c45e:	0f 83 8c 00 00 00    	jae    0x18000c4f0
   18000c464:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000c468:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   18000c46d:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   18000c470:	25 ff 00 00 00       	and    $0xff,%eax
   18000c475:	8b 0c 24             	mov    (%rsp),%ecx
   18000c478:	48 8b 54 24 20       	mov    0x20(%rsp),%rdx
   18000c47d:	88 04 0a             	mov    %al,(%rdx,%rcx,1)
   18000c480:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000c484:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   18000c489:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   18000c48c:	c1 e8 08             	shr    $0x8,%eax
   18000c48f:	25 ff 00 00 00       	and    $0xff,%eax
   18000c494:	8b 0c 24             	mov    (%rsp),%ecx
   18000c497:	ff c1                	inc    %ecx
   18000c499:	8b c9                	mov    %ecx,%ecx
   18000c49b:	48 8b 54 24 20       	mov    0x20(%rsp),%rdx
   18000c4a0:	88 04 0a             	mov    %al,(%rdx,%rcx,1)
   18000c4a3:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000c4a7:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   18000c4ac:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   18000c4af:	c1 e8 10             	shr    $0x10,%eax
   18000c4b2:	25 ff 00 00 00       	and    $0xff,%eax
   18000c4b7:	8b 0c 24             	mov    (%rsp),%ecx
   18000c4ba:	83 c1 02             	add    $0x2,%ecx
   18000c4bd:	8b c9                	mov    %ecx,%ecx
   18000c4bf:	48 8b 54 24 20       	mov    0x20(%rsp),%rdx
   18000c4c4:	88 04 0a             	mov    %al,(%rdx,%rcx,1)
   18000c4c7:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000c4cb:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   18000c4d0:	8b 04 81             	mov    (%rcx,%rax,4),%eax
   18000c4d3:	c1 e8 18             	shr    $0x18,%eax
   18000c4d6:	25 ff 00 00 00       	and    $0xff,%eax
   18000c4db:	8b 0c 24             	mov    (%rsp),%ecx
   18000c4de:	83 c1 03             	add    $0x3,%ecx
   18000c4e1:	8b c9                	mov    %ecx,%ecx
   18000c4e3:	48 8b 54 24 20       	mov    0x20(%rsp),%rdx
   18000c4e8:	88 04 0a             	mov    %al,(%rdx,%rcx,1)
   18000c4eb:	e9 54 ff ff ff       	jmp    0x18000c444
   18000c4f0:	48 83 c4 18          	add    $0x18,%rsp
   18000c4f4:	c3                   	ret
   18000c4f5:	cc                   	int3
   18000c4f6:	cc                   	int3
   18000c4f7:	cc                   	int3
   18000c4f8:	cc                   	int3
   18000c4f9:	cc                   	int3
   18000c4fa:	cc                   	int3
   18000c4fb:	cc                   	int3
   18000c4fc:	cc                   	int3
   18000c4fd:	cc                   	int3
   18000c4fe:	cc                   	int3
   18000c4ff:	cc                   	int3
   18000c500:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   18000c505:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000c50a:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000c50f:	48 83 ec 18          	sub    $0x18,%rsp
   18000c513:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%rsp)
   18000c51a:	00 
   18000c51b:	c7 04 24 00 00 00 00 	movl   $0x0,(%rsp)
   18000c522:	eb 13                	jmp    0x18000c537
   18000c524:	8b 44 24 04          	mov    0x4(%rsp),%eax
   18000c528:	ff c0                	inc    %eax
   18000c52a:	89 44 24 04          	mov    %eax,0x4(%rsp)
   18000c52e:	8b 04 24             	mov    (%rsp),%eax
   18000c531:	83 c0 04             	add    $0x4,%eax
   18000c534:	89 04 24             	mov    %eax,(%rsp)
   18000c537:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000c53b:	39 04 24             	cmp    %eax,(%rsp)
   18000c53e:	73 5b                	jae    0x18000c59b
   18000c540:	8b 04 24             	mov    (%rsp),%eax
   18000c543:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   18000c548:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   18000c54c:	8b 0c 24             	mov    (%rsp),%ecx
   18000c54f:	ff c1                	inc    %ecx
   18000c551:	8b c9                	mov    %ecx,%ecx
   18000c553:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   18000c558:	0f b6 0c 0a          	movzbl (%rdx,%rcx,1),%ecx
   18000c55c:	c1 e1 08             	shl    $0x8,%ecx
   18000c55f:	0b c1                	or     %ecx,%eax
   18000c561:	8b 0c 24             	mov    (%rsp),%ecx
   18000c564:	83 c1 02             	add    $0x2,%ecx
   18000c567:	8b c9                	mov    %ecx,%ecx
   18000c569:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   18000c56e:	0f b6 0c 0a          	movzbl (%rdx,%rcx,1),%ecx
   18000c572:	c1 e1 10             	shl    $0x10,%ecx
   18000c575:	0b c1                	or     %ecx,%eax
   18000c577:	8b 0c 24             	mov    (%rsp),%ecx
   18000c57a:	83 c1 03             	add    $0x3,%ecx
   18000c57d:	8b c9                	mov    %ecx,%ecx
   18000c57f:	48 8b 54 24 28       	mov    0x28(%rsp),%rdx
   18000c584:	0f b6 0c 0a          	movzbl (%rdx,%rcx,1),%ecx
   18000c588:	c1 e1 18             	shl    $0x18,%ecx
   18000c58b:	0b c1                	or     %ecx,%eax
   18000c58d:	8b 4c 24 04          	mov    0x4(%rsp),%ecx
   18000c591:	48 8b 54 24 20       	mov    0x20(%rsp),%rdx
   18000c596:	89 04 8a             	mov    %eax,(%rdx,%rcx,4)
   18000c599:	eb 89                	jmp    0x18000c524
   18000c59b:	48 83 c4 18          	add    $0x18,%rsp
   18000c59f:	c3                   	ret
   18000c5a0:	cc                   	int3
   18000c5a1:	cc                   	int3
   18000c5a2:	cc                   	int3
   18000c5a3:	cc                   	int3
   18000c5a4:	cc                   	int3
   18000c5a5:	cc                   	int3
   18000c5a6:	cc                   	int3
   18000c5a7:	cc                   	int3
   18000c5a8:	cc                   	int3
   18000c5a9:	cc                   	int3
   18000c5aa:	cc                   	int3
   18000c5ab:	cc                   	int3
   18000c5ac:	cc                   	int3
   18000c5ad:	cc                   	int3
   18000c5ae:	cc                   	int3
   18000c5af:	cc                   	int3
   18000c5b0:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   18000c5b5:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000c5ba:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000c5bf:	48 83 ec 48          	sub    $0x48,%rsp
   18000c5c3:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c5c8:	48 6b c0 00          	imul   $0x0,%rax,%rax
   18000c5cc:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   18000c5d1:	8b 44 01 10          	mov    0x10(%rcx,%rax,1),%eax
   18000c5d5:	c1 e8 03             	shr    $0x3,%eax
   18000c5d8:	83 e0 3f             	and    $0x3f,%eax
   18000c5db:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000c5df:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c5e4:	48 6b c0 00          	imul   $0x0,%rax,%rax
   18000c5e8:	8b 4c 24 60          	mov    0x60(%rsp),%ecx
   18000c5ec:	c1 e1 03             	shl    $0x3,%ecx
   18000c5ef:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   18000c5f4:	8b 44 02 10          	mov    0x10(%rdx,%rax,1),%eax
   18000c5f8:	03 c1                	add    %ecx,%eax
   18000c5fa:	89 44 24 2c          	mov    %eax,0x2c(%rsp)
   18000c5fe:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c603:	48 6b c0 00          	imul   $0x0,%rax,%rax
   18000c607:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   18000c60c:	8b 54 24 2c          	mov    0x2c(%rsp),%edx
   18000c610:	89 54 01 10          	mov    %edx,0x10(%rcx,%rax,1)
   18000c614:	8b 44 24 60          	mov    0x60(%rsp),%eax
   18000c618:	c1 e0 03             	shl    $0x3,%eax
   18000c61b:	39 44 24 2c          	cmp    %eax,0x2c(%rsp)
   18000c61f:	73 26                	jae    0x18000c647
   18000c621:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c626:	48 6b c0 01          	imul   $0x1,%rax,%rax
   18000c62a:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   18000c62f:	8b 44 01 10          	mov    0x10(%rcx,%rax,1),%eax
   18000c633:	ff c0                	inc    %eax
   18000c635:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c63a:	48 6b c9 01          	imul   $0x1,%rcx,%rcx
   18000c63e:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   18000c643:	89 44 0a 10          	mov    %eax,0x10(%rdx,%rcx,1)
   18000c647:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c64c:	48 6b c0 01          	imul   $0x1,%rax,%rax
   18000c650:	8b 4c 24 60          	mov    0x60(%rsp),%ecx
   18000c654:	c1 e9 1d             	shr    $0x1d,%ecx
   18000c657:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   18000c65c:	03 4c 02 10          	add    0x10(%rdx,%rax,1),%ecx
   18000c660:	8b c1                	mov    %ecx,%eax
   18000c662:	b9 04 00 00 00       	mov    $0x4,%ecx
   18000c667:	48 6b c9 01          	imul   $0x1,%rcx,%rcx
   18000c66b:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   18000c670:	89 44 0a 10          	mov    %eax,0x10(%rdx,%rcx,1)
   18000c674:	b8 40 00 00 00       	mov    $0x40,%eax
   18000c679:	2b 44 24 24          	sub    0x24(%rsp),%eax
   18000c67d:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000c681:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c685:	39 44 24 60          	cmp    %eax,0x60(%rsp)
   18000c689:	72 7f                	jb     0x18000c70a
   18000c68b:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c68f:	8b 4c 24 24          	mov    0x24(%rsp),%ecx
   18000c693:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   18000c698:	48 8d 4c 0a 18       	lea    0x18(%rdx,%rcx,1),%rcx
   18000c69d:	44 8b c0             	mov    %eax,%r8d
   18000c6a0:	48 8b 54 24 58       	mov    0x58(%rsp),%rdx
   18000c6a5:	e8 9c 1e 00 00       	call   0x18000e546
   18000c6aa:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   18000c6af:	48 83 c0 18          	add    $0x18,%rax
   18000c6b3:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   18000c6b8:	48 8b d0             	mov    %rax,%rdx
   18000c6bb:	e8 c0 e5 ff ff       	call   0x18000ac80
   18000c6c0:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c6c4:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000c6c8:	eb 0b                	jmp    0x18000c6d5
   18000c6ca:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000c6ce:	83 c0 40             	add    $0x40,%eax
   18000c6d1:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000c6d5:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000c6d9:	83 c0 3f             	add    $0x3f,%eax
   18000c6dc:	3b 44 24 60          	cmp    0x60(%rsp),%eax
   18000c6e0:	73 1e                	jae    0x18000c700
   18000c6e2:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000c6e6:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   18000c6eb:	48 03 c8             	add    %rax,%rcx
   18000c6ee:	48 8b c1             	mov    %rcx,%rax
   18000c6f1:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   18000c6f6:	48 8b d0             	mov    %rax,%rdx
   18000c6f9:	e8 82 e5 ff ff       	call   0x18000ac80
   18000c6fe:	eb ca                	jmp    0x18000c6ca
   18000c700:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%rsp)
   18000c707:	00 
   18000c708:	eb 08                	jmp    0x18000c712
   18000c70a:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   18000c711:	00 
   18000c712:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000c716:	8b 4c 24 60          	mov    0x60(%rsp),%ecx
   18000c71a:	2b c8                	sub    %eax,%ecx
   18000c71c:	8b c1                	mov    %ecx,%eax
   18000c71e:	8b c0                	mov    %eax,%eax
   18000c720:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000c724:	48 8b 54 24 58       	mov    0x58(%rsp),%rdx
   18000c729:	48 03 d1             	add    %rcx,%rdx
   18000c72c:	48 8b ca             	mov    %rdx,%rcx
   18000c72f:	8b 54 24 24          	mov    0x24(%rsp),%edx
   18000c733:	4c 8b 44 24 50       	mov    0x50(%rsp),%r8
   18000c738:	49 8d 54 10 18       	lea    0x18(%r8,%rdx,1),%rdx
   18000c73d:	48 89 54 24 30       	mov    %rdx,0x30(%rsp)
   18000c742:	44 8b c0             	mov    %eax,%r8d
   18000c745:	48 8b d1             	mov    %rcx,%rdx
   18000c748:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000c74d:	48 8b c8             	mov    %rax,%rcx
   18000c750:	e8 f1 1d 00 00       	call   0x18000e546
   18000c755:	48 83 c4 48          	add    $0x48,%rsp
   18000c759:	c3                   	ret
   18000c75a:	cc                   	int3
   18000c75b:	cc                   	int3
   18000c75c:	cc                   	int3
   18000c75d:	cc                   	int3
   18000c75e:	cc                   	int3
   18000c75f:	cc                   	int3
   18000c760:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000c765:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c76a:	48 6b c0 01          	imul   $0x1,%rax,%rax
   18000c76e:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
   18000c773:	c7 44 01 10 00 00 00 	movl   $0x0,0x10(%rcx,%rax,1)
   18000c77a:	00 
   18000c77b:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c780:	48 6b c0 00          	imul   $0x0,%rax,%rax
   18000c784:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
   18000c789:	c7 44 01 10 00 00 00 	movl   $0x0,0x10(%rcx,%rax,1)
   18000c790:	00 
   18000c791:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c796:	48 6b c0 00          	imul   $0x0,%rax,%rax
   18000c79a:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
   18000c79f:	c7 04 01 01 23 45 67 	movl   $0x67452301,(%rcx,%rax,1)
   18000c7a6:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c7ab:	48 6b c0 01          	imul   $0x1,%rax,%rax
   18000c7af:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
   18000c7b4:	c7 04 01 89 ab cd ef 	movl   $0xefcdab89,(%rcx,%rax,1)
   18000c7bb:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c7c0:	48 6b c0 02          	imul   $0x2,%rax,%rax
   18000c7c4:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
   18000c7c9:	c7 04 01 fe dc ba 98 	movl   $0x98badcfe,(%rcx,%rax,1)
   18000c7d0:	b8 04 00 00 00       	mov    $0x4,%eax
   18000c7d5:	48 6b c0 03          	imul   $0x3,%rax,%rax
   18000c7d9:	48 8b 4c 24 08       	mov    0x8(%rsp),%rcx
   18000c7de:	c7 04 01 76 54 32 10 	movl   $0x10325476,(%rcx,%rax,1)
   18000c7e5:	c3                   	ret
   18000c7e6:	cc                   	int3
   18000c7e7:	cc                   	int3
   18000c7e8:	cc                   	int3
   18000c7e9:	cc                   	int3
   18000c7ea:	cc                   	int3
   18000c7eb:	cc                   	int3
   18000c7ec:	cc                   	int3
   18000c7ed:	cc                   	int3
   18000c7ee:	cc                   	int3
   18000c7ef:	cc                   	int3
   18000c7f0:	89 54 24 10          	mov    %edx,0x10(%rsp)
   18000c7f4:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000c7f9:	48 83 ec 48          	sub    $0x48,%rsp
   18000c7fd:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%rsp)
   18000c804:	00 
   18000c805:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%rsp)
   18000c80c:	00 
   18000c80d:	48 8d 54 24 24       	lea    0x24(%rsp),%rdx
   18000c812:	33 c9                	xor    %ecx,%ecx
   18000c814:	e8 3b 0e 00 00       	call   0x18000d654
   18000c819:	83 7c 24 24 00       	cmpl   $0x0,0x24(%rsp)
   18000c81e:	0f 84 c3 00 00 00    	je     0x18000c8e7
   18000c824:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000c828:	8b c8                	mov    %eax,%ecx
   18000c82a:	e8 9f 0c 00 00       	call   0x18000d4ce
   18000c82f:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   18000c834:	48 83 7c 24 38 00    	cmpq   $0x0,0x38(%rsp)
   18000c83a:	0f 84 a7 00 00 00    	je     0x18000c8e7
   18000c840:	48 8d 54 24 24       	lea    0x24(%rsp),%rdx
   18000c845:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   18000c84a:	e8 05 0e 00 00       	call   0x18000d654
   18000c84f:	85 c0                	test   %eax,%eax
   18000c851:	0f 85 86 00 00 00    	jne    0x18000c8dd
   18000c857:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000c85c:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   18000c861:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   18000c868:	00 
   18000c869:	eb 0a                	jmp    0x18000c875
   18000c86b:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000c86f:	ff c0                	inc    %eax
   18000c871:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000c875:	83 7c 24 20 06       	cmpl   $0x6,0x20(%rsp)
   18000c87a:	7d 31                	jge    0x18000c8ad
   18000c87c:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   18000c881:	48 63 4c 24 28       	movslq 0x28(%rsp),%rcx
   18000c886:	48 6b c9 06          	imul   $0x6,%rcx,%rcx
   18000c88a:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   18000c88f:	48 03 d1             	add    %rcx,%rdx
   18000c892:	48 8b ca             	mov    %rdx,%rcx
   18000c895:	48 63 54 24 20       	movslq 0x20(%rsp),%rdx
   18000c89a:	4c 8b 44 24 30       	mov    0x30(%rsp),%r8
   18000c89f:	41 0f b6 84 00 98 01 	movzbl 0x198(%r8,%rax,1),%eax
   18000c8a6:	00 00 
   18000c8a8:	88 04 11             	mov    %al,(%rcx,%rdx,1)
   18000c8ab:	eb be                	jmp    0x18000c86b
   18000c8ad:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000c8b2:	48 8b 00             	mov    (%rax),%rax
   18000c8b5:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   18000c8ba:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c8be:	ff c0                	inc    %eax
   18000c8c0:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000c8c4:	8b 44 24 58          	mov    0x58(%rsp),%eax
   18000c8c8:	ff c8                	dec    %eax
   18000c8ca:	89 44 24 58          	mov    %eax,0x58(%rsp)
   18000c8ce:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   18000c8d4:	74 07                	je     0x18000c8dd
   18000c8d6:	83 7c 24 58 00       	cmpl   $0x0,0x58(%rsp)
   18000c8db:	77 84                	ja     0x18000c861
   18000c8dd:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   18000c8e2:	e8 f3 0b 00 00       	call   0x18000d4da
   18000c8e7:	8b 44 24 28          	mov    0x28(%rsp),%eax
   18000c8eb:	48 83 c4 48          	add    $0x48,%rsp
   18000c8ef:	c3                   	ret
   18000c8f0:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   18000c8f5:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000c8fa:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000c8ff:	48 83 ec 28          	sub    $0x28,%rsp
   18000c903:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000c908:	0f be 00             	movsbl (%rax),%eax
   18000c90b:	85 c0                	test   %eax,%eax
   18000c90d:	0f 84 c8 00 00 00    	je     0x18000c9db
   18000c913:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000c918:	0f be 00             	movsbl (%rax),%eax
   18000c91b:	85 c0                	test   %eax,%eax
   18000c91d:	0f 84 b8 00 00 00    	je     0x18000c9db
   18000c923:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000c928:	0f be 00             	movsbl (%rax),%eax
   18000c92b:	83 f8 2a             	cmp    $0x2a,%eax
   18000c92e:	75 64                	jne    0x18000c994
   18000c930:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000c935:	48 ff c0             	inc    %rax
   18000c938:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   18000c93d:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000c942:	0f be 00             	movsbl (%rax),%eax
   18000c945:	85 c0                	test   %eax,%eax
   18000c947:	75 07                	jne    0x18000c950
   18000c949:	33 c0                	xor    %eax,%eax
   18000c94b:	e9 cb 00 00 00       	jmp    0x18000ca1b
   18000c950:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000c955:	0f be 00             	movsbl (%rax),%eax
   18000c958:	85 c0                	test   %eax,%eax
   18000c95a:	74 2e                	je     0x18000c98a
   18000c95c:	44 8b 44 24 40       	mov    0x40(%rsp),%r8d
   18000c961:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   18000c966:	48 8b 4c 24 30       	mov    0x30(%rsp),%rcx
   18000c96b:	e8 80 ff ff ff       	call   0x18000c8f0
   18000c970:	85 c0                	test   %eax,%eax
   18000c972:	75 07                	jne    0x18000c97b
   18000c974:	33 c0                	xor    %eax,%eax
   18000c976:	e9 a0 00 00 00       	jmp    0x18000ca1b
   18000c97b:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000c980:	48 ff c0             	inc    %rax
   18000c983:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   18000c988:	eb c6                	jmp    0x18000c950
   18000c98a:	b8 01 00 00 00       	mov    $0x1,%eax
   18000c98f:	e9 87 00 00 00       	jmp    0x18000ca1b
   18000c994:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000c999:	0f be 00             	movsbl (%rax),%eax
   18000c99c:	83 f8 3f             	cmp    $0x3f,%eax
   18000c99f:	74 1b                	je     0x18000c9bc
   18000c9a1:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000c9a6:	0f be 00             	movsbl (%rax),%eax
   18000c9a9:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   18000c9ae:	0f be 09             	movsbl (%rcx),%ecx
   18000c9b1:	3b c1                	cmp    %ecx,%eax
   18000c9b3:	74 07                	je     0x18000c9bc
   18000c9b5:	b8 01 00 00 00       	mov    $0x1,%eax
   18000c9ba:	eb 5f                	jmp    0x18000ca1b
   18000c9bc:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000c9c1:	48 ff c0             	inc    %rax
   18000c9c4:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   18000c9c9:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000c9ce:	48 ff c0             	inc    %rax
   18000c9d1:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   18000c9d6:	e9 28 ff ff ff       	jmp    0x18000c903
   18000c9db:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000c9e0:	0f be 00             	movsbl (%rax),%eax
   18000c9e3:	83 f8 2a             	cmp    $0x2a,%eax
   18000c9e6:	75 10                	jne    0x18000c9f8
   18000c9e8:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000c9ed:	0f be 00             	movsbl (%rax),%eax
   18000c9f0:	85 c0                	test   %eax,%eax
   18000c9f2:	75 04                	jne    0x18000c9f8
   18000c9f4:	33 c0                	xor    %eax,%eax
   18000c9f6:	eb 23                	jmp    0x18000ca1b
   18000c9f8:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000c9fd:	0f be 00             	movsbl (%rax),%eax
   18000ca00:	85 c0                	test   %eax,%eax
   18000ca02:	75 0c                	jne    0x18000ca10
   18000ca04:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000ca09:	0f be 00             	movsbl (%rax),%eax
   18000ca0c:	85 c0                	test   %eax,%eax
   18000ca0e:	74 09                	je     0x18000ca19
   18000ca10:	b8 01 00 00 00       	mov    $0x1,%eax
   18000ca15:	eb 04                	jmp    0x18000ca1b
   18000ca17:	eb 02                	jmp    0x18000ca1b
   18000ca19:	33 c0                	xor    %eax,%eax
   18000ca1b:	48 83 c4 28          	add    $0x28,%rsp
   18000ca1f:	c3                   	ret
   18000ca20:	89 54 24 10          	mov    %edx,0x10(%rsp)
   18000ca24:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000ca29:	48 83 ec 58          	sub    $0x58,%rsp
   18000ca2d:	c7 44 24 34 00 01 00 	movl   $0x100,0x34(%rsp)
   18000ca34:	00 
   18000ca35:	8b 44 24 34          	mov    0x34(%rsp),%eax
   18000ca39:	8b c8                	mov    %eax,%ecx
   18000ca3b:	e8 8e 0a 00 00       	call   0x18000d4ce
   18000ca40:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   18000ca45:	48 83 7c 24 38 00    	cmpq   $0x0,0x38(%rsp)
   18000ca4b:	75 07                	jne    0x18000ca54
   18000ca4d:	33 c0                	xor    %eax,%eax
   18000ca4f:	e9 8f 00 00 00       	jmp    0x18000cae3
   18000ca54:	48 8d 44 24 40       	lea    0x40(%rsp),%rax
   18000ca59:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   18000ca5e:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000ca63:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000ca68:	44 8b 4c 24 34       	mov    0x34(%rsp),%r9d
   18000ca6d:	4c 8d 05 2c 7b 00 00 	lea    0x7b2c(%rip),%r8        # 0x1800145a0
   18000ca74:	48 8b 54 24 60       	mov    0x60(%rsp),%rdx
   18000ca79:	33 c9                	xor    %ecx,%ecx
   18000ca7b:	ff 15 8f 25 00 00    	call   *0x258f(%rip)        # 0x18000f010
   18000ca81:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000ca85:	83 7c 24 30 00       	cmpl   $0x0,0x30(%rsp)
   18000ca8a:	75 0e                	jne    0x18000ca9a
   18000ca8c:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   18000ca91:	e8 44 0a 00 00       	call   0x18000d4da
   18000ca96:	33 c0                	xor    %eax,%eax
   18000ca98:	eb 49                	jmp    0x18000cae3
   18000ca9a:	8b 44 24 34          	mov    0x34(%rsp),%eax
   18000ca9e:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   18000caa2:	76 2b                	jbe    0x18000cacf
   18000caa4:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000caa8:	8b d0                	mov    %eax,%edx
   18000caaa:	48 8b 4c 24 38       	mov    0x38(%rsp),%rcx
   18000caaf:	e8 20 0a 00 00       	call   0x18000d4d4
   18000cab4:	48 89 44 24 38       	mov    %rax,0x38(%rsp)
   18000cab9:	48 83 7c 24 38 00    	cmpq   $0x0,0x38(%rsp)
   18000cabf:	75 04                	jne    0x18000cac5
   18000cac1:	33 c0                	xor    %eax,%eax
   18000cac3:	eb 1e                	jmp    0x18000cae3
   18000cac5:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000cac9:	89 44 24 34          	mov    %eax,0x34(%rsp)
   18000cacd:	eb 85                	jmp    0x18000ca54
   18000cacf:	83 7c 24 68 00       	cmpl   $0x0,0x68(%rsp)
   18000cad4:	74 08                	je     0x18000cade
   18000cad6:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   18000cadb:	c6 00 00             	movb   $0x0,(%rax)
   18000cade:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000cae3:	48 83 c4 58          	add    $0x58,%rsp
   18000cae7:	c3                   	ret
   18000cae8:	cc                   	int3
   18000cae9:	cc                   	int3
   18000caea:	cc                   	int3
   18000caeb:	cc                   	int3
   18000caec:	cc                   	int3
   18000caed:	cc                   	int3
   18000caee:	cc                   	int3
   18000caef:	cc                   	int3
   18000caf0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000caf5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000cafa:	48 81 ec 98 00 00 00 	sub    $0x98,%rsp
   18000cb01:	48 8b 05 f0 7a 00 00 	mov    0x7af0(%rip),%rax        # 0x1800145f8
   18000cb08:	48 33 c4             	xor    %rsp,%rax
   18000cb0b:	48 89 84 24 80 00 00 	mov    %rax,0x80(%rsp)
   18000cb12:	00 
   18000cb13:	c7 44 24 40 00 00 00 	movl   $0x0,0x40(%rsp)
   18000cb1a:	00 
   18000cb1b:	41 b8 03 00 00 00    	mov    $0x3,%r8d
   18000cb21:	48 8b 94 24 a0 00 00 	mov    0xa0(%rsp),%rdx
   18000cb28:	00 
   18000cb29:	48 8d 4c 24 44       	lea    0x44(%rsp),%rcx
   18000cb2e:	ff 15 bc 26 00 00    	call   *0x26bc(%rip)        # 0x18000f1f0
   18000cb34:	b8 01 00 00 00       	mov    $0x1,%eax
   18000cb39:	48 6b c0 03          	imul   $0x3,%rax,%rax
   18000cb3d:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
   18000cb42:	48 83 7c 24 50 04    	cmpq   $0x4,0x50(%rsp)
   18000cb48:	73 02                	jae    0x18000cb4c
   18000cb4a:	eb 05                	jmp    0x18000cb51
   18000cb4c:	e8 1f 0c 00 00       	call   0x18000d770
   18000cb51:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   18000cb56:	c6 44 04 44 00       	movb   $0x0,0x44(%rsp,%rax,1)
   18000cb5b:	c7 44 24 38 00 00 00 	movl   $0x0,0x38(%rsp)
   18000cb62:	00 
   18000cb63:	48 c7 44 24 30 00 00 	movq   $0x0,0x30(%rsp)
   18000cb6a:	00 00 
   18000cb6c:	48 8d 44 24 48       	lea    0x48(%rsp),%rax
   18000cb71:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   18000cb76:	48 8d 44 24 48       	lea    0x48(%rsp),%rax
   18000cb7b:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000cb80:	4c 8d 4c 24 4c       	lea    0x4c(%rsp),%r9
   18000cb85:	45 33 c0             	xor    %r8d,%r8d
   18000cb88:	33 d2                	xor    %edx,%edx
   18000cb8a:	48 8d 4c 24 44       	lea    0x44(%rsp),%rcx
   18000cb8f:	ff 15 83 24 00 00    	call   *0x2483(%rip)        # 0x18000f018
   18000cb95:	8b 44 24 4c          	mov    0x4c(%rsp),%eax
   18000cb99:	89 44 24 40          	mov    %eax,0x40(%rsp)
   18000cb9d:	83 7c 24 40 00       	cmpl   $0x0,0x40(%rsp)
   18000cba2:	75 04                	jne    0x18000cba8
   18000cba4:	33 c0                	xor    %eax,%eax
   18000cba6:	eb 50                	jmp    0x18000cbf8
   18000cba8:	8b 4c 24 40          	mov    0x40(%rsp),%ecx
   18000cbac:	e8 1f 02 00 00       	call   0x18000cdd0
   18000cbb1:	89 44 24 40          	mov    %eax,0x40(%rsp)
   18000cbb5:	44 8b 44 24 40       	mov    0x40(%rsp),%r8d
   18000cbba:	48 8d 15 e7 79 00 00 	lea    0x79e7(%rip),%rdx        # 0x1800145a8
   18000cbc1:	48 8d 4c 24 60       	lea    0x60(%rsp),%rcx
   18000cbc6:	e8 05 8b ff ff       	call   0x1800056d0
   18000cbcb:	4c 8d 44 24 70       	lea    0x70(%rsp),%r8
   18000cbd0:	ba 08 00 00 00       	mov    $0x8,%edx
   18000cbd5:	48 8d 4c 24 60       	lea    0x60(%rsp),%rcx
   18000cbda:	e8 81 df ff ff       	call   0x18000ab60
   18000cbdf:	ba 10 00 00 00       	mov    $0x10,%edx
   18000cbe4:	48 8d 4c 24 70       	lea    0x70(%rsp),%rcx
   18000cbe9:	e8 32 00 00 00       	call   0x18000cc20
   18000cbee:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
   18000cbf3:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   18000cbf8:	48 8b 8c 24 80 00 00 	mov    0x80(%rsp),%rcx
   18000cbff:	00 
   18000cc00:	48 33 cc             	xor    %rsp,%rcx
   18000cc03:	e8 e8 0d 00 00       	call   0x18000d9f0
   18000cc08:	48 81 c4 98 00 00 00 	add    $0x98,%rsp
   18000cc0f:	c3                   	ret
   18000cc10:	cc                   	int3
   18000cc11:	cc                   	int3
   18000cc12:	cc                   	int3
   18000cc13:	cc                   	int3
   18000cc14:	cc                   	int3
   18000cc15:	cc                   	int3
   18000cc16:	cc                   	int3
   18000cc17:	cc                   	int3
   18000cc18:	cc                   	int3
   18000cc19:	cc                   	int3
   18000cc1a:	cc                   	int3
   18000cc1b:	cc                   	int3
   18000cc1c:	cc                   	int3
   18000cc1d:	cc                   	int3
   18000cc1e:	cc                   	int3
   18000cc1f:	cc                   	int3
   18000cc20:	89 54 24 10          	mov    %edx,0x10(%rsp)
   18000cc24:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000cc29:	48 83 ec 48          	sub    $0x48,%rsp
   18000cc2d:	8b 44 24 58          	mov    0x58(%rsp),%eax
   18000cc31:	8d 44 00 01          	lea    0x1(%rax,%rax,1),%eax
   18000cc35:	8b c0                	mov    %eax,%eax
   18000cc37:	8b c8                	mov    %eax,%ecx
   18000cc39:	e8 90 08 00 00       	call   0x18000d4ce
   18000cc3e:	48 89 44 24 30       	mov    %rax,0x30(%rsp)
   18000cc43:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000cc48:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   18000cc4d:	48 83 7c 24 30 00    	cmpq   $0x0,0x30(%rsp)
   18000cc53:	74 58                	je     0x18000ccad
   18000cc55:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   18000cc5c:	00 
   18000cc5d:	eb 0a                	jmp    0x18000cc69
   18000cc5f:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000cc63:	ff c0                	inc    %eax
   18000cc65:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000cc69:	8b 44 24 58          	mov    0x58(%rsp),%eax
   18000cc6d:	39 44 24 20          	cmp    %eax,0x20(%rsp)
   18000cc71:	73 32                	jae    0x18000cca5
   18000cc73:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   18000cc78:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   18000cc7d:	0f b6 04 01          	movzbl (%rcx,%rax,1),%eax
   18000cc81:	44 8b c0             	mov    %eax,%r8d
   18000cc84:	48 8d 15 25 79 00 00 	lea    0x7925(%rip),%rdx        # 0x1800145b0
   18000cc8b:	48 8b 4c 24 28       	mov    0x28(%rsp),%rcx
   18000cc90:	e8 3b 8a ff ff       	call   0x1800056d0
   18000cc95:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   18000cc9a:	48 83 c0 02          	add    $0x2,%rax
   18000cc9e:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   18000cca3:	eb ba                	jmp    0x18000cc5f
   18000cca5:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   18000ccaa:	c6 00 00             	movb   $0x0,(%rax)
   18000ccad:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000ccb2:	48 83 c4 48          	add    $0x48,%rsp
   18000ccb6:	c3                   	ret
   18000ccb7:	cc                   	int3
   18000ccb8:	cc                   	int3
   18000ccb9:	cc                   	int3
   18000ccba:	cc                   	int3
   18000ccbb:	cc                   	int3
   18000ccbc:	cc                   	int3
   18000ccbd:	cc                   	int3
   18000ccbe:	cc                   	int3
   18000ccbf:	cc                   	int3
   18000ccc0:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000ccc5:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000ccca:	48 83 ec 48          	sub    $0x48,%rsp
   18000ccce:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%rsp)
   18000ccd5:	00 
   18000ccd6:	83 7c 24 20 00       	cmpl   $0x0,0x20(%rsp)
   18000ccdb:	0f 85 da 00 00 00    	jne    0x18000cdbb
   18000cce1:	41 b8 0a 00 00 00    	mov    $0xa,%r8d
   18000cce7:	48 8d 54 24 30       	lea    0x30(%rsp),%rdx
   18000ccec:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   18000ccf1:	ff 15 69 24 00 00    	call   *0x2469(%rip)        # 0x18000f160
   18000ccf7:	89 44 24 28          	mov    %eax,0x28(%rsp)
   18000ccfb:	41 b8 0a 00 00 00    	mov    $0xa,%r8d
   18000cd01:	48 8d 54 24 38       	lea    0x38(%rsp),%rdx
   18000cd06:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   18000cd0b:	ff 15 4f 24 00 00    	call   *0x244f(%rip)        # 0x18000f160
   18000cd11:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000cd15:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000cd19:	39 44 24 28          	cmp    %eax,0x28(%rsp)
   18000cd1d:	73 0d                	jae    0x18000cd2c
   18000cd1f:	c7 44 24 20 ff ff ff 	movl   $0xffffffff,0x20(%rsp)
   18000cd26:	ff 
   18000cd27:	e9 8a 00 00 00       	jmp    0x18000cdb6
   18000cd2c:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000cd30:	39 44 24 28          	cmp    %eax,0x28(%rsp)
   18000cd34:	76 0a                	jbe    0x18000cd40
   18000cd36:	c7 44 24 20 01 00 00 	movl   $0x1,0x20(%rsp)
   18000cd3d:	00 
   18000cd3e:	eb 76                	jmp    0x18000cdb6
   18000cd40:	48 8b 44 24 30       	mov    0x30(%rsp),%rax
   18000cd45:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
   18000cd4a:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000cd4f:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
   18000cd54:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   18000cd59:	0f be 00             	movsbl (%rax),%eax
   18000cd5c:	85 c0                	test   %eax,%eax
   18000cd5e:	75 10                	jne    0x18000cd70
   18000cd60:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   18000cd65:	0f be 00             	movsbl (%rax),%eax
   18000cd68:	85 c0                	test   %eax,%eax
   18000cd6a:	75 04                	jne    0x18000cd70
   18000cd6c:	eb 4d                	jmp    0x18000cdbb
   18000cd6e:	eb 46                	jmp    0x18000cdb6
   18000cd70:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   18000cd75:	0f be 00             	movsbl (%rax),%eax
   18000cd78:	85 c0                	test   %eax,%eax
   18000cd7a:	75 0a                	jne    0x18000cd86
   18000cd7c:	c7 44 24 20 ff ff ff 	movl   $0xffffffff,0x20(%rsp)
   18000cd83:	ff 
   18000cd84:	eb 30                	jmp    0x18000cdb6
   18000cd86:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   18000cd8b:	0f be 00             	movsbl (%rax),%eax
   18000cd8e:	85 c0                	test   %eax,%eax
   18000cd90:	75 0a                	jne    0x18000cd9c
   18000cd92:	c7 44 24 20 01 00 00 	movl   $0x1,0x20(%rsp)
   18000cd99:	00 
   18000cd9a:	eb 1a                	jmp    0x18000cdb6
   18000cd9c:	48 8b 44 24 50       	mov    0x50(%rsp),%rax
   18000cda1:	48 ff c0             	inc    %rax
   18000cda4:	48 89 44 24 50       	mov    %rax,0x50(%rsp)
   18000cda9:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   18000cdae:	48 ff c0             	inc    %rax
   18000cdb1:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
   18000cdb6:	e9 1b ff ff ff       	jmp    0x18000ccd6
   18000cdbb:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000cdbf:	48 83 c4 48          	add    $0x48,%rsp
   18000cdc3:	c3                   	ret
   18000cdc4:	cc                   	int3
   18000cdc5:	cc                   	int3
   18000cdc6:	cc                   	int3
   18000cdc7:	cc                   	int3
   18000cdc8:	cc                   	int3
   18000cdc9:	cc                   	int3
   18000cdca:	cc                   	int3
   18000cdcb:	cc                   	int3
   18000cdcc:	cc                   	int3
   18000cdcd:	cc                   	int3
   18000cdce:	cc                   	int3
   18000cdcf:	cc                   	int3
   18000cdd0:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   18000cdd4:	48 83 ec 18          	sub    $0x18,%rsp
   18000cdd8:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000cddc:	c1 e0 05             	shl    $0x5,%eax
   18000cddf:	8b 4c 24 20          	mov    0x20(%rsp),%ecx
   18000cde3:	81 e1 00 00 00 f8    	and    $0xf8000000,%ecx
   18000cde9:	c1 e9 1b             	shr    $0x1b,%ecx
   18000cdec:	0b c1                	or     %ecx,%eax
   18000cdee:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000cdf2:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000cdf6:	89 04 24             	mov    %eax,(%rsp)
   18000cdf9:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000cdfd:	25 00 00 ff ff       	and    $0xffff0000,%eax
   18000ce02:	85 c0                	test   %eax,%eax
   18000ce04:	75 11                	jne    0x18000ce17
   18000ce06:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000ce0a:	c1 e0 10             	shl    $0x10,%eax
   18000ce0d:	8b 0c 24             	mov    (%rsp),%ecx
   18000ce10:	0b c8                	or     %eax,%ecx
   18000ce12:	8b c1                	mov    %ecx,%eax
   18000ce14:	89 04 24             	mov    %eax,(%rsp)
   18000ce17:	8b 04 24             	mov    (%rsp),%eax
   18000ce1a:	35 cc cc 00 00       	xor    $0xcccc,%eax
   18000ce1f:	89 04 24             	mov    %eax,(%rsp)
   18000ce22:	8b 04 24             	mov    (%rsp),%eax
   18000ce25:	48 83 c4 18          	add    $0x18,%rsp
   18000ce29:	c3                   	ret
   18000ce2a:	cc                   	int3
   18000ce2b:	cc                   	int3
   18000ce2c:	cc                   	int3
   18000ce2d:	cc                   	int3
   18000ce2e:	cc                   	int3
   18000ce2f:	cc                   	int3
   18000ce30:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   18000ce35:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000ce3a:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   18000ce3e:	48 83 ec 28          	sub    $0x28,%rsp
   18000ce42:	48 63 44 24 30       	movslq 0x30(%rsp),%rax
   18000ce47:	45 33 c9             	xor    %r9d,%r9d
   18000ce4a:	44 8b 44 24 40       	mov    0x40(%rsp),%r8d
   18000ce4f:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
   18000ce54:	48 8b c8             	mov    %rax,%rcx
   18000ce57:	ff 15 93 22 00 00    	call   *0x2293(%rip)        # 0x18000f0f0
   18000ce5d:	48 83 c4 28          	add    $0x28,%rsp
   18000ce61:	c3                   	ret
   18000ce62:	cc                   	int3
   18000ce63:	cc                   	int3
   18000ce64:	cc                   	int3
   18000ce65:	cc                   	int3
   18000ce66:	cc                   	int3
   18000ce67:	cc                   	int3
   18000ce68:	cc                   	int3
   18000ce69:	cc                   	int3
   18000ce6a:	cc                   	int3
   18000ce6b:	cc                   	int3
   18000ce6c:	cc                   	int3
   18000ce6d:	cc                   	int3
   18000ce6e:	cc                   	int3
   18000ce6f:	cc                   	int3
   18000ce70:	44 89 4c 24 20       	mov    %r9d,0x20(%rsp)
   18000ce75:	44 89 44 24 18       	mov    %r8d,0x18(%rsp)
   18000ce7a:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000ce7f:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   18000ce83:	48 81 ec 78 02 00 00 	sub    $0x278,%rsp
   18000ce8a:	48 8b 05 67 77 00 00 	mov    0x7767(%rip),%rax        # 0x1800145f8
   18000ce91:	48 33 c4             	xor    %rsp,%rax
   18000ce94:	48 89 84 24 60 02 00 	mov    %rax,0x260(%rsp)
   18000ce9b:	00 
   18000ce9c:	c7 44 24 50 00 00 00 	movl   $0x0,0x50(%rsp)
   18000cea3:	00 
   18000cea4:	c7 44 24 30 00 00 00 	movl   $0x0,0x30(%rsp)
   18000ceab:	00 
   18000ceac:	eb 0a                	jmp    0x18000ceb8
   18000ceae:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000ceb2:	ff c0                	inc    %eax
   18000ceb4:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000ceb8:	8b 44 24 50          	mov    0x50(%rsp),%eax
   18000cebc:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   18000cec0:	73 17                	jae    0x18000ced9
   18000cec2:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000cec6:	48 63 8c 24 80 02 00 	movslq 0x280(%rsp),%rcx
   18000cecd:	00 
   18000cece:	48 39 4c c4 58       	cmp    %rcx,0x58(%rsp,%rax,8)
   18000ced3:	75 02                	jne    0x18000ced7
   18000ced5:	eb 02                	jmp    0x18000ced9
   18000ced7:	eb d5                	jmp    0x18000ceae
   18000ced9:	8b 44 24 50          	mov    0x50(%rsp),%eax
   18000cedd:	39 44 24 30          	cmp    %eax,0x30(%rsp)
   18000cee1:	75 22                	jne    0x18000cf05
   18000cee3:	83 7c 24 50 40       	cmpl   $0x40,0x50(%rsp)
   18000cee8:	73 1b                	jae    0x18000cf05
   18000ceea:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000ceee:	48 63 8c 24 80 02 00 	movslq 0x280(%rsp),%rcx
   18000cef5:	00 
   18000cef6:	48 89 4c c4 58       	mov    %rcx,0x58(%rsp,%rax,8)
   18000cefb:	8b 44 24 50          	mov    0x50(%rsp),%eax
   18000ceff:	ff c0                	inc    %eax
   18000cf01:	89 44 24 50          	mov    %eax,0x50(%rsp)
   18000cf05:	33 c0                	xor    %eax,%eax
   18000cf07:	85 c0                	test   %eax,%eax
   18000cf09:	75 99                	jne    0x18000cea4
   18000cf0b:	c7 44 24 40 00 00 00 	movl   $0x0,0x40(%rsp)
   18000cf12:	00 
   18000cf13:	69 84 24 a0 02 00 00 	imul   $0x3e8,0x2a0(%rsp),%eax
   18000cf1a:	e8 03 00 00 
   18000cf1e:	89 44 24 44          	mov    %eax,0x44(%rsp)
   18000cf22:	48 8d 44 24 40       	lea    0x40(%rsp),%rax
   18000cf27:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000cf2c:	45 33 c9             	xor    %r9d,%r9d
   18000cf2f:	45 33 c0             	xor    %r8d,%r8d
   18000cf32:	48 8d 54 24 50       	lea    0x50(%rsp),%rdx
   18000cf37:	33 c9                	xor    %ecx,%ecx
   18000cf39:	ff 15 d1 21 00 00    	call   *0x21d1(%rip)        # 0x18000f110
   18000cf3f:	89 44 24 34          	mov    %eax,0x34(%rsp)
   18000cf43:	83 7c 24 34 00       	cmpl   $0x0,0x34(%rsp)
   18000cf48:	7d 0a                	jge    0x18000cf54
   18000cf4a:	b8 f6 ff ff ff       	mov    $0xfffffff6,%eax
   18000cf4f:	e9 be 00 00 00       	jmp    0x18000d012
   18000cf54:	83 7c 24 34 00       	cmpl   $0x0,0x34(%rsp)
   18000cf59:	0f 8e ae 00 00 00    	jle    0x18000d00d
   18000cf5f:	48 63 84 24 80 02 00 	movslq 0x280(%rsp),%rax
   18000cf66:	00 
   18000cf67:	48 8d 54 24 50       	lea    0x50(%rsp),%rdx
   18000cf6c:	48 8b c8             	mov    %rax,%rcx
   18000cf6f:	e8 ec 06 00 00       	call   0x18000d660
   18000cf74:	85 c0                	test   %eax,%eax
   18000cf76:	0f 84 91 00 00 00    	je     0x18000d00d
   18000cf7c:	c7 44 24 38 01 00 00 	movl   $0x1,0x38(%rsp)
   18000cf83:	00 
   18000cf84:	48 63 84 24 80 02 00 	movslq 0x280(%rsp),%rax
   18000cf8b:	00 
   18000cf8c:	4c 8d 44 24 38       	lea    0x38(%rsp),%r8
   18000cf91:	ba 7e 66 04 80       	mov    $0x8004667e,%edx
   18000cf96:	48 8b c8             	mov    %rax,%rcx
   18000cf99:	ff 15 81 21 00 00    	call   *0x2181(%rip)        # 0x18000f120
   18000cf9f:	83 f8 ff             	cmp    $0xffffffff,%eax
   18000cfa2:	75 07                	jne    0x18000cfab
   18000cfa4:	b8 f4 ff ff ff       	mov    $0xfffffff4,%eax
   18000cfa9:	eb 67                	jmp    0x18000d012
   18000cfab:	48 63 84 24 80 02 00 	movslq 0x280(%rsp),%rax
   18000cfb2:	00 
   18000cfb3:	44 8b 8c 24 98 02 00 	mov    0x298(%rsp),%r9d
   18000cfba:	00 
   18000cfbb:	44 8b 84 24 90 02 00 	mov    0x290(%rsp),%r8d
   18000cfc2:	00 
   18000cfc3:	48 8b 94 24 88 02 00 	mov    0x288(%rsp),%rdx
   18000cfca:	00 
   18000cfcb:	48 8b c8             	mov    %rax,%rcx
   18000cfce:	ff 15 64 21 00 00    	call   *0x2164(%rip)        # 0x18000f138
   18000cfd4:	89 44 24 34          	mov    %eax,0x34(%rsp)
   18000cfd8:	c7 44 24 38 00 00 00 	movl   $0x0,0x38(%rsp)
   18000cfdf:	00 
   18000cfe0:	48 63 84 24 80 02 00 	movslq 0x280(%rsp),%rax
   18000cfe7:	00 
   18000cfe8:	4c 8d 44 24 38       	lea    0x38(%rsp),%r8
   18000cfed:	ba 7e 66 04 80       	mov    $0x8004667e,%edx
   18000cff2:	48 8b c8             	mov    %rax,%rcx
   18000cff5:	ff 15 25 21 00 00    	call   *0x2125(%rip)        # 0x18000f120
   18000cffb:	83 f8 ff             	cmp    $0xffffffff,%eax
   18000cffe:	75 07                	jne    0x18000d007
   18000d000:	b8 f3 ff ff ff       	mov    $0xfffffff3,%eax
   18000d005:	eb 0b                	jmp    0x18000d012
   18000d007:	8b 44 24 34          	mov    0x34(%rsp),%eax
   18000d00b:	eb 05                	jmp    0x18000d012
   18000d00d:	b8 f5 ff ff ff       	mov    $0xfffffff5,%eax
   18000d012:	48 8b 8c 24 60 02 00 	mov    0x260(%rsp),%rcx
   18000d019:	00 
   18000d01a:	48 33 cc             	xor    %rsp,%rcx
   18000d01d:	e8 ce 09 00 00       	call   0x18000d9f0
   18000d022:	48 81 c4 78 02 00 00 	add    $0x278,%rsp
   18000d029:	c3                   	ret
   18000d02a:	cc                   	int3
   18000d02b:	cc                   	int3
   18000d02c:	cc                   	int3
   18000d02d:	cc                   	int3
   18000d02e:	cc                   	int3
   18000d02f:	cc                   	int3
   18000d030:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   18000d034:	48 83 ec 28          	sub    $0x28,%rsp
   18000d038:	48 63 44 24 30       	movslq 0x30(%rsp),%rax
   18000d03d:	48 8b c8             	mov    %rax,%rcx
   18000d040:	ff 15 9a 20 00 00    	call   *0x209a(%rip)        # 0x18000f0e0
   18000d046:	ff 15 fc 20 00 00    	call   *0x20fc(%rip)        # 0x18000f148
   18000d04c:	48 83 c4 28          	add    $0x28,%rsp
   18000d050:	c3                   	ret
   18000d051:	cc                   	int3
   18000d052:	cc                   	int3
   18000d053:	cc                   	int3
   18000d054:	cc                   	int3
   18000d055:	cc                   	int3
   18000d056:	cc                   	int3
   18000d057:	cc                   	int3
   18000d058:	cc                   	int3
   18000d059:	cc                   	int3
   18000d05a:	cc                   	int3
   18000d05b:	cc                   	int3
   18000d05c:	cc                   	int3
   18000d05d:	cc                   	int3
   18000d05e:	cc                   	int3
   18000d05f:	cc                   	int3
   18000d060:	89 54 24 10          	mov    %edx,0x10(%rsp)
   18000d064:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000d069:	48 81 ec f8 01 00 00 	sub    $0x1f8,%rsp
   18000d070:	48 8b 05 81 75 00 00 	mov    0x7581(%rip),%rax        # 0x1800145f8
   18000d077:	48 33 c4             	xor    %rsp,%rax
   18000d07a:	48 89 84 24 e0 01 00 	mov    %rax,0x1e0(%rsp)
   18000d081:	00 
   18000d082:	48 8d 54 24 40       	lea    0x40(%rsp),%rdx
   18000d087:	66 b9 02 02          	mov    $0x202,%cx
   18000d08b:	ff 15 77 20 00 00    	call   *0x2077(%rip)        # 0x18000f108
   18000d091:	85 c0                	test   %eax,%eax
   18000d093:	74 0a                	je     0x18000d09f
   18000d095:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
   18000d09a:	e9 ce 00 00 00       	jmp    0x18000d16d
   18000d09f:	41 b8 06 00 00 00    	mov    $0x6,%r8d
   18000d0a5:	ba 01 00 00 00       	mov    $0x1,%edx
   18000d0aa:	b9 02 00 00 00       	mov    $0x2,%ecx
   18000d0af:	ff 15 43 20 00 00    	call   *0x2043(%rip)        # 0x18000f0f8
   18000d0b5:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000d0b9:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   18000d0be:	48 83 f8 ff          	cmp    $0xffffffffffffffff,%rax
   18000d0c2:	75 0a                	jne    0x18000d0ce
   18000d0c4:	b8 fe ff ff ff       	mov    $0xfffffffe,%eax
   18000d0c9:	e9 9f 00 00 00       	jmp    0x18000d16d
   18000d0ce:	48 8b 8c 24 00 02 00 	mov    0x200(%rsp),%rcx
   18000d0d5:	00 
   18000d0d6:	ff 15 24 20 00 00    	call   *0x2024(%rip)        # 0x18000f100
   18000d0dc:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   18000d0e1:	48 83 7c 24 28 00    	cmpq   $0x0,0x28(%rsp)
   18000d0e7:	75 07                	jne    0x18000d0f0
   18000d0e9:	b8 fd ff ff ff       	mov    $0xfffffffd,%eax
   18000d0ee:	eb 7d                	jmp    0x18000d16d
   18000d0f0:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   18000d0f5:	48 8b 40 18          	mov    0x18(%rax),%rax
   18000d0f9:	48 8b 00             	mov    (%rax),%rax
   18000d0fc:	8b 08                	mov    (%rax),%ecx
   18000d0fe:	ff 15 3c 20 00 00    	call   *0x203c(%rip)        # 0x18000f140
   18000d104:	48 8b c8             	mov    %rax,%rcx
   18000d107:	ff 15 23 20 00 00    	call   *0x2023(%rip)        # 0x18000f130
   18000d10d:	89 44 24 24          	mov    %eax,0x24(%rsp)
   18000d111:	83 7c 24 24 ff       	cmpl   $0xffffffff,0x24(%rsp)
   18000d116:	75 07                	jne    0x18000d11f
   18000d118:	b8 fc ff ff ff       	mov    $0xfffffffc,%eax
   18000d11d:	eb 4e                	jmp    0x18000d16d
   18000d11f:	8b 44 24 24          	mov    0x24(%rsp),%eax
   18000d123:	89 44 24 34          	mov    %eax,0x34(%rsp)
   18000d127:	b8 02 00 00 00       	mov    $0x2,%eax
   18000d12c:	66 89 44 24 30       	mov    %ax,0x30(%rsp)
   18000d131:	0f b7 8c 24 08 02 00 	movzwl 0x208(%rsp),%ecx
   18000d138:	00 
   18000d139:	ff 15 e9 1f 00 00    	call   *0x1fe9(%rip)        # 0x18000f128
   18000d13f:	66 89 44 24 32       	mov    %ax,0x32(%rsp)
   18000d144:	48 63 44 24 20       	movslq 0x20(%rsp),%rax
   18000d149:	41 b8 10 00 00 00    	mov    $0x10,%r8d
   18000d14f:	48 8d 54 24 30       	lea    0x30(%rsp),%rdx
   18000d154:	48 8b c8             	mov    %rax,%rcx
   18000d157:	ff 15 8b 1f 00 00    	call   *0x1f8b(%rip)        # 0x18000f0e8
   18000d15d:	83 f8 ff             	cmp    $0xffffffff,%eax
   18000d160:	75 07                	jne    0x18000d169
   18000d162:	b8 fb ff ff ff       	mov    $0xfffffffb,%eax
   18000d167:	eb 04                	jmp    0x18000d16d
   18000d169:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000d16d:	48 8b 8c 24 e0 01 00 	mov    0x1e0(%rsp),%rcx
   18000d174:	00 
   18000d175:	48 33 cc             	xor    %rsp,%rcx
   18000d178:	e8 73 08 00 00       	call   0x18000d9f0
   18000d17d:	48 81 c4 f8 01 00 00 	add    $0x1f8,%rsp
   18000d184:	c3                   	ret
   18000d185:	cc                   	int3
   18000d186:	cc                   	int3
   18000d187:	cc                   	int3
   18000d188:	cc                   	int3
   18000d189:	cc                   	int3
   18000d18a:	cc                   	int3
   18000d18b:	cc                   	int3
   18000d18c:	cc                   	int3
   18000d18d:	cc                   	int3
   18000d18e:	cc                   	int3
   18000d18f:	cc                   	int3
   18000d190:	44 89 4c 24 20       	mov    %r9d,0x20(%rsp)
   18000d195:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   18000d19a:	89 54 24 10          	mov    %edx,0x10(%rsp)
   18000d19e:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000d1a3:	48 83 ec 48          	sub    $0x48,%rsp
   18000d1a7:	8b 54 24 58          	mov    0x58(%rsp),%edx
   18000d1ab:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   18000d1b0:	e8 ab fe ff ff       	call   0x18000d060
   18000d1b5:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000d1b9:	83 7c 24 30 00       	cmpl   $0x0,0x30(%rsp)
   18000d1be:	7d 06                	jge    0x18000d1c6
   18000d1c0:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000d1c4:	eb 50                	jmp    0x18000d216
   18000d1c6:	44 8b 44 24 68       	mov    0x68(%rsp),%r8d
   18000d1cb:	48 8b 54 24 60       	mov    0x60(%rsp),%rdx
   18000d1d0:	8b 4c 24 30          	mov    0x30(%rsp),%ecx
   18000d1d4:	e8 57 fc ff ff       	call   0x18000ce30
   18000d1d9:	89 44 24 34          	mov    %eax,0x34(%rsp)
   18000d1dd:	48 83 7c 24 70 00    	cmpq   $0x0,0x70(%rsp)
   18000d1e3:	74 24                	je     0x18000d209
   18000d1e5:	8b 05 cd 73 00 00    	mov    0x73cd(%rip),%eax        # 0x1800145b8
   18000d1eb:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000d1ef:	45 33 c9             	xor    %r9d,%r9d
   18000d1f2:	44 8b 44 24 78       	mov    0x78(%rsp),%r8d
   18000d1f7:	48 8b 54 24 70       	mov    0x70(%rsp),%rdx
   18000d1fc:	8b 4c 24 30          	mov    0x30(%rsp),%ecx
   18000d200:	e8 6b fc ff ff       	call   0x18000ce70
   18000d205:	89 44 24 34          	mov    %eax,0x34(%rsp)
   18000d209:	8b 4c 24 30          	mov    0x30(%rsp),%ecx
   18000d20d:	e8 1e fe ff ff       	call   0x18000d030
   18000d212:	8b 44 24 34          	mov    0x34(%rsp),%eax
   18000d216:	48 83 c4 48          	add    $0x48,%rsp
   18000d21a:	c3                   	ret
   18000d21b:	cc                   	int3
   18000d21c:	cc                   	int3
   18000d21d:	cc                   	int3
   18000d21e:	cc                   	int3
   18000d21f:	cc                   	int3
   18000d220:	cc                   	int3
   18000d221:	cc                   	int3
   18000d222:	cc                   	int3
   18000d223:	cc                   	int3
   18000d224:	cc                   	int3
   18000d225:	cc                   	int3
   18000d226:	cc                   	int3
   18000d227:	cc                   	int3
   18000d228:	cc                   	int3
   18000d229:	cc                   	int3
   18000d22a:	cc                   	int3
   18000d22b:	cc                   	int3
   18000d22c:	cc                   	int3
   18000d22d:	cc                   	int3
   18000d22e:	cc                   	int3
   18000d22f:	cc                   	int3
   18000d230:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   18000d235:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   18000d23a:	89 54 24 10          	mov    %edx,0x10(%rsp)
   18000d23e:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000d243:	48 83 ec 38          	sub    $0x38,%rsp
   18000d247:	48 83 7c 24 40 00    	cmpq   $0x0,0x40(%rsp)
   18000d24d:	0f 84 c2 00 00 00    	je     0x18000d315
   18000d253:	83 7c 24 48 00       	cmpl   $0x0,0x48(%rsp)
   18000d258:	0f 8e b7 00 00 00    	jle    0x18000d315
   18000d25e:	48 63 44 24 48       	movslq 0x48(%rsp),%rax
   18000d263:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000d268:	c6 04 01 00          	movb   $0x0,(%rcx,%rax,1)
   18000d26c:	48 8d 15 49 73 00 00 	lea    0x7349(%rip),%rdx        # 0x1800145bc
   18000d273:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000d278:	e8 db 12 00 00       	call   0x18000e558
   18000d27d:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   18000d282:	48 89 01             	mov    %rax,(%rcx)
   18000d285:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   18000d28a:	48 83 38 00          	cmpq   $0x0,(%rax)
   18000d28e:	74 3e                	je     0x18000d2ce
   18000d290:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   18000d295:	48 8b 00             	mov    (%rax),%rax
   18000d298:	c6 00 00             	movb   $0x0,(%rax)
   18000d29b:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   18000d2a0:	48 8b 00             	mov    (%rax),%rax
   18000d2a3:	48 83 c0 04          	add    $0x4,%rax
   18000d2a7:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   18000d2ac:	48 89 01             	mov    %rax,(%rcx)
   18000d2af:	48 63 44 24 48       	movslq 0x48(%rsp),%rax
   18000d2b4:	48 8b 4c 24 58       	mov    0x58(%rsp),%rcx
   18000d2b9:	48 8b 54 24 40       	mov    0x40(%rsp),%rdx
   18000d2be:	48 8b 09             	mov    (%rcx),%rcx
   18000d2c1:	48 2b ca             	sub    %rdx,%rcx
   18000d2c4:	48 2b c1             	sub    %rcx,%rax
   18000d2c7:	48 8b 4c 24 60       	mov    0x60(%rsp),%rcx
   18000d2cc:	89 01                	mov    %eax,(%rcx)
   18000d2ce:	48 8d 15 ef 72 00 00 	lea    0x72ef(%rip),%rdx        # 0x1800145c4
   18000d2d5:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000d2da:	ff 15 00 1f 00 00    	call   *0x1f00(%rip)        # 0x18000f1e0
   18000d2e0:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000d2e5:	48 8d 15 dc 72 00 00 	lea    0x72dc(%rip),%rdx        # 0x1800145c8
   18000d2ec:	33 c9                	xor    %ecx,%ecx
   18000d2ee:	ff 15 ec 1e 00 00    	call   *0x1eec(%rip)        # 0x18000f1e0
   18000d2f4:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000d2f9:	48 83 7c 24 20 00    	cmpq   $0x0,0x20(%rsp)
   18000d2ff:	75 02                	jne    0x18000d303
   18000d301:	eb 12                	jmp    0x18000d315
   18000d303:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
   18000d308:	ff 15 4a 1e 00 00    	call   *0x1e4a(%rip)        # 0x18000f158
   18000d30e:	48 8b 4c 24 50       	mov    0x50(%rsp),%rcx
   18000d313:	89 01                	mov    %eax,(%rcx)
   18000d315:	48 83 c4 38          	add    $0x38,%rsp
   18000d319:	c3                   	ret
   18000d31a:	cc                   	int3
   18000d31b:	cc                   	int3
   18000d31c:	cc                   	int3
   18000d31d:	cc                   	int3
   18000d31e:	cc                   	int3
   18000d31f:	cc                   	int3
   18000d320:	44 89 4c 24 20       	mov    %r9d,0x20(%rsp)
   18000d325:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   18000d32a:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000d32f:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000d334:	56                   	push   %rsi
   18000d335:	57                   	push   %rdi
   18000d336:	48 81 ec 78 04 00 00 	sub    $0x478,%rsp
   18000d33d:	48 8b 05 b4 72 00 00 	mov    0x72b4(%rip),%rax        # 0x1800145f8
   18000d344:	48 33 c4             	xor    %rsp,%rax
   18000d347:	48 89 84 24 60 04 00 	mov    %rax,0x460(%rsp)
   18000d34e:	00 
   18000d34f:	48 8d 44 24 38       	lea    0x38(%rsp),%rax
   18000d354:	48 8d 0d 75 72 00 00 	lea    0x7275(%rip),%rcx        # 0x1800145d0
   18000d35b:	48 8b f8             	mov    %rax,%rdi
   18000d35e:	48 8b f1             	mov    %rcx,%rsi
   18000d361:	b9 1e 00 00 00       	mov    $0x1e,%ecx
   18000d366:	f3 a4                	rep movsb %ds:(%rsi),%es:(%rdi)
   18000d368:	48 8b 84 24 90 04 00 	mov    0x490(%rsp),%rax
   18000d36f:	00 
   18000d370:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000d375:	4c 8b 8c 24 98 04 00 	mov    0x498(%rsp),%r9
   18000d37c:	00 
   18000d37d:	4c 8d 44 24 38       	lea    0x38(%rsp),%r8
   18000d382:	ba 00 04 00 00       	mov    $0x400,%edx
   18000d387:	48 8d 4c 24 60       	lea    0x60(%rsp),%rcx
   18000d38c:	e8 9f 00 00 00       	call   0x18000d430
   18000d391:	8b 84 24 a8 04 00 00 	mov    0x4a8(%rsp),%eax
   18000d398:	ff c8                	dec    %eax
   18000d39a:	89 44 24 34          	mov    %eax,0x34(%rsp)
   18000d39e:	48 8d 4c 24 60       	lea    0x60(%rsp),%rcx
   18000d3a3:	e8 d4 11 00 00       	call   0x18000e57c
   18000d3a8:	8b 4c 24 34          	mov    0x34(%rsp),%ecx
   18000d3ac:	89 4c 24 28          	mov    %ecx,0x28(%rsp)
   18000d3b0:	48 8b 8c 24 a0 04 00 	mov    0x4a0(%rsp),%rcx
   18000d3b7:	00 
   18000d3b8:	48 89 4c 24 20       	mov    %rcx,0x20(%rsp)
   18000d3bd:	44 8b c8             	mov    %eax,%r9d
   18000d3c0:	4c 8d 44 24 60       	lea    0x60(%rsp),%r8
   18000d3c5:	ba 50 00 00 00       	mov    $0x50,%edx
   18000d3ca:	48 8b 8c 24 90 04 00 	mov    0x490(%rsp),%rcx
   18000d3d1:	00 
   18000d3d2:	e8 b9 fd ff ff       	call   0x18000d190
   18000d3d7:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000d3db:	83 7c 24 30 00       	cmpl   $0x0,0x30(%rsp)
   18000d3e0:	7e 2e                	jle    0x18000d410
   18000d3e2:	48 8b 84 24 c0 04 00 	mov    0x4c0(%rsp),%rax
   18000d3e9:	00 
   18000d3ea:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000d3ef:	4c 8b 8c 24 b8 04 00 	mov    0x4b8(%rsp),%r9
   18000d3f6:	00 
   18000d3f7:	4c 8b 84 24 b0 04 00 	mov    0x4b0(%rsp),%r8
   18000d3fe:	00 
   18000d3ff:	8b 54 24 30          	mov    0x30(%rsp),%edx
   18000d403:	48 8b 8c 24 a0 04 00 	mov    0x4a0(%rsp),%rcx
   18000d40a:	00 
   18000d40b:	e8 20 fe ff ff       	call   0x18000d230
   18000d410:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000d414:	48 8b 8c 24 60 04 00 	mov    0x460(%rsp),%rcx
   18000d41b:	00 
   18000d41c:	48 33 cc             	xor    %rsp,%rcx
   18000d41f:	e8 cc 05 00 00       	call   0x18000d9f0
   18000d424:	48 81 c4 78 04 00 00 	add    $0x478,%rsp
   18000d42b:	5f                   	pop    %rdi
   18000d42c:	5e                   	pop    %rsi
   18000d42d:	c3                   	ret
   18000d42e:	cc                   	int3
   18000d42f:	cc                   	int3
   18000d430:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   18000d435:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000d43a:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000d43f:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   18000d444:	48 83 ec 38          	sub    $0x38,%rsp
   18000d448:	48 8d 44 24 58       	lea    0x58(%rsp),%rax
   18000d44d:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
   18000d452:	4c 8b 4c 24 28       	mov    0x28(%rsp),%r9
   18000d457:	4c 8b 44 24 50       	mov    0x50(%rsp),%r8
   18000d45c:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   18000d461:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000d466:	e8 25 00 00 00       	call   0x18000d490
   18000d46b:	89 44 24 20          	mov    %eax,0x20(%rsp)
   18000d46f:	48 c7 44 24 28 00 00 	movq   $0x0,0x28(%rsp)
   18000d476:	00 00 
   18000d478:	8b 44 24 20          	mov    0x20(%rsp),%eax
   18000d47c:	48 83 c4 38          	add    $0x38,%rsp
   18000d480:	c3                   	ret
   18000d481:	cc                   	int3
   18000d482:	cc                   	int3
   18000d483:	cc                   	int3
   18000d484:	cc                   	int3
   18000d485:	cc                   	int3
   18000d486:	cc                   	int3
   18000d487:	cc                   	int3
   18000d488:	cc                   	int3
   18000d489:	cc                   	int3
   18000d48a:	cc                   	int3
   18000d48b:	cc                   	int3
   18000d48c:	cc                   	int3
   18000d48d:	cc                   	int3
   18000d48e:	cc                   	int3
   18000d48f:	cc                   	int3
   18000d490:	4c 89 4c 24 20       	mov    %r9,0x20(%rsp)
   18000d495:	4c 89 44 24 18       	mov    %r8,0x18(%rsp)
   18000d49a:	48 89 54 24 10       	mov    %rdx,0x10(%rsp)
   18000d49f:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000d4a4:	48 83 ec 38          	sub    $0x38,%rsp
   18000d4a8:	48 8b 44 24 58       	mov    0x58(%rsp),%rax
   18000d4ad:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   18000d4b2:	45 33 c9             	xor    %r9d,%r9d
   18000d4b5:	4c 8b 44 24 50       	mov    0x50(%rsp),%r8
   18000d4ba:	48 8b 54 24 48       	mov    0x48(%rsp),%rdx
   18000d4bf:	48 8b 4c 24 40       	mov    0x40(%rsp),%rcx
   18000d4c4:	e8 e7 80 ff ff       	call   0x1800055b0
   18000d4c9:	48 83 c4 38          	add    $0x38,%rsp
   18000d4cd:	c3                   	ret
   18000d4ce:	ff 25 84 1f 00 00    	jmp    *0x1f84(%rip)        # 0x18000f458
   18000d4d4:	ff 25 ce 1e 00 00    	jmp    *0x1ece(%rip)        # 0x18000f3a8
   18000d4da:	ff 25 70 1f 00 00    	jmp    *0x1f70(%rip)        # 0x18000f450
   18000d4e0:	ff 25 4a 1f 00 00    	jmp    *0x1f4a(%rip)        # 0x18000f430
   18000d4e6:	ff 25 3c 1f 00 00    	jmp    *0x1f3c(%rip)        # 0x18000f428
   18000d4ec:	ff 25 2e 1f 00 00    	jmp    *0x1f2e(%rip)        # 0x18000f420
   18000d4f2:	ff 25 20 1f 00 00    	jmp    *0x1f20(%rip)        # 0x18000f418
   18000d4f8:	ff 25 12 1f 00 00    	jmp    *0x1f12(%rip)        # 0x18000f410
   18000d4fe:	ff 25 04 1f 00 00    	jmp    *0x1f04(%rip)        # 0x18000f408
   18000d504:	ff 25 f6 1e 00 00    	jmp    *0x1ef6(%rip)        # 0x18000f400
   18000d50a:	ff 25 e8 1e 00 00    	jmp    *0x1ee8(%rip)        # 0x18000f3f8
   18000d510:	ff 25 da 1e 00 00    	jmp    *0x1eda(%rip)        # 0x18000f3f0
   18000d516:	ff 25 cc 1e 00 00    	jmp    *0x1ecc(%rip)        # 0x18000f3e8
   18000d51c:	ff 25 be 1e 00 00    	jmp    *0x1ebe(%rip)        # 0x18000f3e0
   18000d522:	ff 25 b0 1e 00 00    	jmp    *0x1eb0(%rip)        # 0x18000f3d8
   18000d528:	ff 25 9a 1e 00 00    	jmp    *0x1e9a(%rip)        # 0x18000f3c8
   18000d52e:	ff 25 8c 1e 00 00    	jmp    *0x1e8c(%rip)        # 0x18000f3c0
   18000d534:	ff 25 7e 1e 00 00    	jmp    *0x1e7e(%rip)        # 0x18000f3b8
   18000d53a:	ff 25 20 1e 00 00    	jmp    *0x1e20(%rip)        # 0x18000f360
   18000d540:	ff 25 12 1e 00 00    	jmp    *0x1e12(%rip)        # 0x18000f358
   18000d546:	ff 25 04 1e 00 00    	jmp    *0x1e04(%rip)        # 0x18000f350
   18000d54c:	ff 25 f6 1d 00 00    	jmp    *0x1df6(%rip)        # 0x18000f348
   18000d552:	ff 25 e8 1d 00 00    	jmp    *0x1de8(%rip)        # 0x18000f340
   18000d558:	ff 25 da 1d 00 00    	jmp    *0x1dda(%rip)        # 0x18000f338
   18000d55e:	ff 25 cc 1d 00 00    	jmp    *0x1dcc(%rip)        # 0x18000f330
   18000d564:	ff 25 be 1d 00 00    	jmp    *0x1dbe(%rip)        # 0x18000f328
   18000d56a:	ff 25 b0 1d 00 00    	jmp    *0x1db0(%rip)        # 0x18000f320
   18000d570:	ff 25 a2 1d 00 00    	jmp    *0x1da2(%rip)        # 0x18000f318
   18000d576:	ff 25 94 1d 00 00    	jmp    *0x1d94(%rip)        # 0x18000f310
   18000d57c:	ff 25 be 1e 00 00    	jmp    *0x1ebe(%rip)        # 0x18000f440
   18000d582:	ff 25 78 1d 00 00    	jmp    *0x1d78(%rip)        # 0x18000f300
   18000d588:	ff 25 6a 1d 00 00    	jmp    *0x1d6a(%rip)        # 0x18000f2f8
   18000d58e:	ff 25 5c 1d 00 00    	jmp    *0x1d5c(%rip)        # 0x18000f2f0
   18000d594:	ff 25 4e 1d 00 00    	jmp    *0x1d4e(%rip)        # 0x18000f2e8
   18000d59a:	ff 25 40 1d 00 00    	jmp    *0x1d40(%rip)        # 0x18000f2e0
   18000d5a0:	ff 25 32 1d 00 00    	jmp    *0x1d32(%rip)        # 0x18000f2d8
   18000d5a6:	ff 25 24 1d 00 00    	jmp    *0x1d24(%rip)        # 0x18000f2d0
   18000d5ac:	ff 25 16 1d 00 00    	jmp    *0x1d16(%rip)        # 0x18000f2c8
   18000d5b2:	ff 25 08 1d 00 00    	jmp    *0x1d08(%rip)        # 0x18000f2c0
   18000d5b8:	ff 25 fa 1c 00 00    	jmp    *0x1cfa(%rip)        # 0x18000f2b8
   18000d5be:	ff 25 ec 1c 00 00    	jmp    *0x1cec(%rip)        # 0x18000f2b0
   18000d5c4:	ff 25 de 1c 00 00    	jmp    *0x1cde(%rip)        # 0x18000f2a8
   18000d5ca:	ff 25 d0 1c 00 00    	jmp    *0x1cd0(%rip)        # 0x18000f2a0
   18000d5d0:	ff 25 c2 1c 00 00    	jmp    *0x1cc2(%rip)        # 0x18000f298
   18000d5d6:	ff 25 9c 1c 00 00    	jmp    *0x1c9c(%rip)        # 0x18000f278
   18000d5dc:	ff 25 8e 1c 00 00    	jmp    *0x1c8e(%rip)        # 0x18000f270
   18000d5e2:	ff 25 80 1c 00 00    	jmp    *0x1c80(%rip)        # 0x18000f268
   18000d5e8:	ff 25 72 1c 00 00    	jmp    *0x1c72(%rip)        # 0x18000f260
   18000d5ee:	ff 25 64 1c 00 00    	jmp    *0x1c64(%rip)        # 0x18000f258
   18000d5f4:	ff 25 56 1c 00 00    	jmp    *0x1c56(%rip)        # 0x18000f250
   18000d5fa:	ff 25 48 1c 00 00    	jmp    *0x1c48(%rip)        # 0x18000f248
   18000d600:	ff 25 3a 1c 00 00    	jmp    *0x1c3a(%rip)        # 0x18000f240
   18000d606:	ff 25 2c 1c 00 00    	jmp    *0x1c2c(%rip)        # 0x18000f238
   18000d60c:	ff 25 f6 1c 00 00    	jmp    *0x1cf6(%rip)        # 0x18000f308
   18000d612:	ff 25 50 1d 00 00    	jmp    *0x1d50(%rip)        # 0x18000f368
   18000d618:	ff 25 52 1d 00 00    	jmp    *0x1d52(%rip)        # 0x18000f370
   18000d61e:	ff 25 54 1d 00 00    	jmp    *0x1d54(%rip)        # 0x18000f378
   18000d624:	ff 25 56 1d 00 00    	jmp    *0x1d56(%rip)        # 0x18000f380
   18000d62a:	ff 25 58 1d 00 00    	jmp    *0x1d58(%rip)        # 0x18000f388
   18000d630:	ff 25 5a 1d 00 00    	jmp    *0x1d5a(%rip)        # 0x18000f390
   18000d636:	ff 25 5c 1d 00 00    	jmp    *0x1d5c(%rip)        # 0x18000f398
   18000d63c:	ff 25 5e 1d 00 00    	jmp    *0x1d5e(%rip)        # 0x18000f3a0
   18000d642:	ff 25 00 1e 00 00    	jmp    *0x1e00(%rip)        # 0x18000f448
   18000d648:	ff 25 ea 1d 00 00    	jmp    *0x1dea(%rip)        # 0x18000f438
   18000d64e:	ff 25 7c 1d 00 00    	jmp    *0x1d7c(%rip)        # 0x18000f3d0
   18000d654:	ff 25 a6 19 00 00    	jmp    *0x19a6(%rip)        # 0x18000f000
   18000d65a:	ff 25 b0 1a 00 00    	jmp    *0x1ab0(%rip)        # 0x18000f110
   18000d660:	ff 25 b2 1a 00 00    	jmp    *0x1ab2(%rip)        # 0x18000f118
   18000d666:	cc                   	int3
   18000d667:	cc                   	int3
   18000d668:	40 53                	rex push %rbx
   18000d66a:	48 83 ec 20          	sub    $0x20,%rsp
   18000d66e:	48 8b d9             	mov    %rcx,%rbx
   18000d671:	33 c9                	xor    %ecx,%ecx
   18000d673:	ff 15 c7 19 00 00    	call   *0x19c7(%rip)        # 0x18000f040
   18000d679:	48 8b cb             	mov    %rbx,%rcx
   18000d67c:	ff 15 b6 19 00 00    	call   *0x19b6(%rip)        # 0x18000f038
   18000d682:	ff 15 c0 19 00 00    	call   *0x19c0(%rip)        # 0x18000f048
   18000d688:	48 8b c8             	mov    %rax,%rcx
   18000d68b:	ba 09 04 00 c0       	mov    $0xc0000409,%edx
   18000d690:	48 83 c4 20          	add    $0x20,%rsp
   18000d694:	5b                   	pop    %rbx
   18000d695:	48 ff 25 b4 19 00 00 	rex.W jmp *0x19b4(%rip)        # 0x18000f050
   18000d69c:	48 89 4c 24 08       	mov    %rcx,0x8(%rsp)
   18000d6a1:	48 83 ec 38          	sub    $0x38,%rsp
   18000d6a5:	b9 17 00 00 00       	mov    $0x17,%ecx
   18000d6aa:	ff 15 a8 19 00 00    	call   *0x19a8(%rip)        # 0x18000f058
   18000d6b0:	85 c0                	test   %eax,%eax
   18000d6b2:	74 07                	je     0x18000d6bb
   18000d6b4:	b9 02 00 00 00       	mov    $0x2,%ecx
   18000d6b9:	cd 29                	int    $0x29
   18000d6bb:	48 8d 0d 3e 71 00 00 	lea    0x713e(%rip),%rcx        # 0x180014800
   18000d6c2:	e8 c9 01 00 00       	call   0x18000d890
   18000d6c7:	48 8b 44 24 38       	mov    0x38(%rsp),%rax
   18000d6cc:	48 89 05 25 72 00 00 	mov    %rax,0x7225(%rip)        # 0x1800148f8
   18000d6d3:	48 8d 44 24 38       	lea    0x38(%rsp),%rax
   18000d6d8:	48 83 c0 08          	add    $0x8,%rax
   18000d6dc:	48 89 05 b5 71 00 00 	mov    %rax,0x71b5(%rip)        # 0x180014898
   18000d6e3:	48 8b 05 0e 72 00 00 	mov    0x720e(%rip),%rax        # 0x1800148f8
   18000d6ea:	48 89 05 7f 70 00 00 	mov    %rax,0x707f(%rip)        # 0x180014770
   18000d6f1:	48 8b 44 24 40       	mov    0x40(%rsp),%rax
   18000d6f6:	48 89 05 83 71 00 00 	mov    %rax,0x7183(%rip)        # 0x180014880
   18000d6fd:	c7 05 59 70 00 00 09 	movl   $0xc0000409,0x7059(%rip)        # 0x180014760
   18000d704:	04 00 c0 
   18000d707:	c7 05 53 70 00 00 01 	movl   $0x1,0x7053(%rip)        # 0x180014764
   18000d70e:	00 00 00 
   18000d711:	c7 05 5d 70 00 00 01 	movl   $0x1,0x705d(%rip)        # 0x180014778
   18000d718:	00 00 00 
   18000d71b:	b8 08 00 00 00       	mov    $0x8,%eax
   18000d720:	48 6b c0 00          	imul   $0x0,%rax,%rax
   18000d724:	48 8d 0d 55 70 00 00 	lea    0x7055(%rip),%rcx        # 0x180014780
   18000d72b:	48 c7 04 01 02 00 00 	movq   $0x2,(%rcx,%rax,1)
   18000d732:	00 
   18000d733:	b8 08 00 00 00       	mov    $0x8,%eax
   18000d738:	48 6b c0 00          	imul   $0x0,%rax,%rax
   18000d73c:	48 8b 0d b5 6e 00 00 	mov    0x6eb5(%rip),%rcx        # 0x1800145f8
   18000d743:	48 89 4c 04 20       	mov    %rcx,0x20(%rsp,%rax,1)
   18000d748:	b8 08 00 00 00       	mov    $0x8,%eax
   18000d74d:	48 6b c0 01          	imul   $0x1,%rax,%rax
   18000d751:	48 8b 0d 98 6e 00 00 	mov    0x6e98(%rip),%rcx        # 0x1800145f0
   18000d758:	48 89 4c 04 20       	mov    %rcx,0x20(%rsp,%rax,1)
   18000d75d:	48 8d 0d 94 30 00 00 	lea    0x3094(%rip),%rcx        # 0x1800107f8
   18000d764:	e8 ff fe ff ff       	call   0x18000d668
   18000d769:	48 83 c4 38          	add    $0x38,%rsp
   18000d76d:	c3                   	ret
   18000d76e:	cc                   	int3
   18000d76f:	cc                   	int3
   18000d770:	48 83 ec 28          	sub    $0x28,%rsp
   18000d774:	b9 08 00 00 00       	mov    $0x8,%ecx
   18000d779:	e8 06 00 00 00       	call   0x18000d784
   18000d77e:	48 83 c4 28          	add    $0x28,%rsp
   18000d782:	c3                   	ret
   18000d783:	cc                   	int3
   18000d784:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   18000d788:	48 83 ec 28          	sub    $0x28,%rsp
   18000d78c:	b9 17 00 00 00       	mov    $0x17,%ecx
   18000d791:	ff 15 c1 18 00 00    	call   *0x18c1(%rip)        # 0x18000f058
   18000d797:	85 c0                	test   %eax,%eax
   18000d799:	74 08                	je     0x18000d7a3
   18000d79b:	8b 44 24 30          	mov    0x30(%rsp),%eax
   18000d79f:	8b c8                	mov    %eax,%ecx
   18000d7a1:	cd 29                	int    $0x29
   18000d7a3:	48 8d 0d 56 70 00 00 	lea    0x7056(%rip),%rcx        # 0x180014800
   18000d7aa:	e8 71 00 00 00       	call   0x18000d820
   18000d7af:	48 8b 44 24 28       	mov    0x28(%rsp),%rax
   18000d7b4:	48 89 05 3d 71 00 00 	mov    %rax,0x713d(%rip)        # 0x1800148f8
   18000d7bb:	48 8d 44 24 28       	lea    0x28(%rsp),%rax
   18000d7c0:	48 83 c0 08          	add    $0x8,%rax
   18000d7c4:	48 89 05 cd 70 00 00 	mov    %rax,0x70cd(%rip)        # 0x180014898
   18000d7cb:	48 8b 05 26 71 00 00 	mov    0x7126(%rip),%rax        # 0x1800148f8
   18000d7d2:	48 89 05 97 6f 00 00 	mov    %rax,0x6f97(%rip)        # 0x180014770
   18000d7d9:	c7 05 7d 6f 00 00 09 	movl   $0xc0000409,0x6f7d(%rip)        # 0x180014760
   18000d7e0:	04 00 c0 
   18000d7e3:	c7 05 77 6f 00 00 01 	movl   $0x1,0x6f77(%rip)        # 0x180014764
   18000d7ea:	00 00 00 
   18000d7ed:	c7 05 81 6f 00 00 01 	movl   $0x1,0x6f81(%rip)        # 0x180014778
   18000d7f4:	00 00 00 
   18000d7f7:	b8 08 00 00 00       	mov    $0x8,%eax
   18000d7fc:	48 6b c0 00          	imul   $0x0,%rax,%rax
   18000d800:	48 8d 0d 79 6f 00 00 	lea    0x6f79(%rip),%rcx        # 0x180014780
   18000d807:	8b 54 24 30          	mov    0x30(%rsp),%edx
   18000d80b:	48 89 14 01          	mov    %rdx,(%rcx,%rax,1)
   18000d80f:	48 8d 0d e2 2f 00 00 	lea    0x2fe2(%rip),%rcx        # 0x1800107f8
   18000d816:	e8 4d fe ff ff       	call   0x18000d668
   18000d81b:	48 83 c4 28          	add    $0x28,%rsp
   18000d81f:	c3                   	ret
   18000d820:	48 89 5c 24 20       	mov    %rbx,0x20(%rsp)
   18000d825:	57                   	push   %rdi
   18000d826:	48 83 ec 40          	sub    $0x40,%rsp
   18000d82a:	48 8b d9             	mov    %rcx,%rbx
   18000d82d:	ff 15 ed 17 00 00    	call   *0x17ed(%rip)        # 0x18000f020
   18000d833:	48 8b bb f8 00 00 00 	mov    0xf8(%rbx),%rdi
   18000d83a:	48 8d 54 24 50       	lea    0x50(%rsp),%rdx
   18000d83f:	48 8b cf             	mov    %rdi,%rcx
   18000d842:	45 33 c0             	xor    %r8d,%r8d
   18000d845:	ff 15 dd 17 00 00    	call   *0x17dd(%rip)        # 0x18000f028
   18000d84b:	48 85 c0             	test   %rax,%rax
   18000d84e:	74 32                	je     0x18000d882
   18000d850:	48 83 64 24 38 00    	andq   $0x0,0x38(%rsp)
   18000d856:	48 8d 4c 24 58       	lea    0x58(%rsp),%rcx
   18000d85b:	48 8b 54 24 50       	mov    0x50(%rsp),%rdx
   18000d860:	4c 8b c8             	mov    %rax,%r9
   18000d863:	48 89 4c 24 30       	mov    %rcx,0x30(%rsp)
   18000d868:	4c 8b c7             	mov    %rdi,%r8
   18000d86b:	48 8d 4c 24 60       	lea    0x60(%rsp),%rcx
   18000d870:	48 89 4c 24 28       	mov    %rcx,0x28(%rsp)
   18000d875:	33 c9                	xor    %ecx,%ecx
   18000d877:	48 89 5c 24 20       	mov    %rbx,0x20(%rsp)
   18000d87c:	ff 15 ae 17 00 00    	call   *0x17ae(%rip)        # 0x18000f030
   18000d882:	48 8b 5c 24 68       	mov    0x68(%rsp),%rbx
   18000d887:	48 83 c4 40          	add    $0x40,%rsp
   18000d88b:	5f                   	pop    %rdi
   18000d88c:	c3                   	ret
   18000d88d:	cc                   	int3
   18000d88e:	cc                   	int3
   18000d88f:	cc                   	int3
   18000d890:	40 53                	rex push %rbx
   18000d892:	56                   	push   %rsi
   18000d893:	57                   	push   %rdi
   18000d894:	48 83 ec 40          	sub    $0x40,%rsp
   18000d898:	48 8b d9             	mov    %rcx,%rbx
   18000d89b:	ff 15 7f 17 00 00    	call   *0x177f(%rip)        # 0x18000f020
   18000d8a1:	48 8b b3 f8 00 00 00 	mov    0xf8(%rbx),%rsi
   18000d8a8:	33 ff                	xor    %edi,%edi
   18000d8aa:	45 33 c0             	xor    %r8d,%r8d
   18000d8ad:	48 8d 54 24 60       	lea    0x60(%rsp),%rdx
   18000d8b2:	48 8b ce             	mov    %rsi,%rcx
   18000d8b5:	ff 15 6d 17 00 00    	call   *0x176d(%rip)        # 0x18000f028
   18000d8bb:	48 85 c0             	test   %rax,%rax
   18000d8be:	74 39                	je     0x18000d8f9
   18000d8c0:	48 83 64 24 38 00    	andq   $0x0,0x38(%rsp)
   18000d8c6:	48 8d 4c 24 68       	lea    0x68(%rsp),%rcx
   18000d8cb:	48 8b 54 24 60       	mov    0x60(%rsp),%rdx
   18000d8d0:	4c 8b c8             	mov    %rax,%r9
   18000d8d3:	48 89 4c 24 30       	mov    %rcx,0x30(%rsp)
   18000d8d8:	4c 8b c6             	mov    %rsi,%r8
   18000d8db:	48 8d 4c 24 70       	lea    0x70(%rsp),%rcx
   18000d8e0:	48 89 4c 24 28       	mov    %rcx,0x28(%rsp)
   18000d8e5:	33 c9                	xor    %ecx,%ecx
   18000d8e7:	48 89 5c 24 20       	mov    %rbx,0x20(%rsp)
   18000d8ec:	ff 15 3e 17 00 00    	call   *0x173e(%rip)        # 0x18000f030
   18000d8f2:	ff c7                	inc    %edi
   18000d8f4:	83 ff 02             	cmp    $0x2,%edi
   18000d8f7:	7c b1                	jl     0x18000d8aa
   18000d8f9:	48 83 c4 40          	add    $0x40,%rsp
   18000d8fd:	5f                   	pop    %rdi
   18000d8fe:	5e                   	pop    %rsi
   18000d8ff:	5b                   	pop    %rbx
   18000d900:	c3                   	ret
   18000d901:	cc                   	int3
   18000d902:	cc                   	int3
   18000d903:	cc                   	int3
   18000d904:	48 83 ec 28          	sub    $0x28,%rsp
   18000d908:	4d 8b 41 38          	mov    0x38(%r9),%r8
   18000d90c:	48 8b ca             	mov    %rdx,%rcx
   18000d90f:	49 8b d1             	mov    %r9,%rdx
   18000d912:	e8 0d 00 00 00       	call   0x18000d924
   18000d917:	b8 01 00 00 00       	mov    $0x1,%eax
   18000d91c:	48 83 c4 28          	add    $0x28,%rsp
   18000d920:	c3                   	ret
   18000d921:	cc                   	int3
   18000d922:	cc                   	int3
   18000d923:	cc                   	int3
   18000d924:	40 53                	rex push %rbx
   18000d926:	45 8b 18             	mov    (%r8),%r11d
   18000d929:	48 8b da             	mov    %rdx,%rbx
   18000d92c:	41 83 e3 f8          	and    $0xfffffff8,%r11d
   18000d930:	4c 8b c9             	mov    %rcx,%r9
   18000d933:	41 f6 00 04          	testb  $0x4,(%r8)
   18000d937:	4c 8b d1             	mov    %rcx,%r10
   18000d93a:	74 13                	je     0x18000d94f
   18000d93c:	41 8b 40 08          	mov    0x8(%r8),%eax
   18000d940:	4d 63 50 04          	movslq 0x4(%r8),%r10
   18000d944:	f7 d8                	neg    %eax
   18000d946:	4c 03 d1             	add    %rcx,%r10
   18000d949:	48 63 c8             	movslq %eax,%rcx
   18000d94c:	4c 23 d1             	and    %rcx,%r10
   18000d94f:	49 63 c3             	movslq %r11d,%rax
   18000d952:	4a 8b 14 10          	mov    (%rax,%r10,1),%rdx
   18000d956:	48 8b 43 10          	mov    0x10(%rbx),%rax
   18000d95a:	8b 48 08             	mov    0x8(%rax),%ecx
   18000d95d:	48 8b 43 08          	mov    0x8(%rbx),%rax
   18000d961:	f6 44 01 03 0f       	testb  $0xf,0x3(%rcx,%rax,1)
   18000d966:	74 0b                	je     0x18000d973
   18000d968:	0f b6 44 01 03       	movzbl 0x3(%rcx,%rax,1),%eax
   18000d96d:	83 e0 f0             	and    $0xfffffff0,%eax
   18000d970:	4c 03 c8             	add    %rax,%r9
   18000d973:	4c 33 ca             	xor    %rdx,%r9
   18000d976:	49 8b c9             	mov    %r9,%rcx
   18000d979:	5b                   	pop    %rbx
   18000d97a:	e9 71 00 00 00       	jmp    0x18000d9f0
   18000d97f:	cc                   	int3
   18000d980:	cc                   	int3
   18000d981:	cc                   	int3
   18000d982:	cc                   	int3
   18000d983:	cc                   	int3
   18000d984:	cc                   	int3
   18000d985:	cc                   	int3
   18000d986:	66 66 0f 1f 84 00 00 	data16 nopw 0x0(%rax,%rax,1)
   18000d98d:	00 00 00 
   18000d990:	48 83 ec 10          	sub    $0x10,%rsp
   18000d994:	4c 89 14 24          	mov    %r10,(%rsp)
   18000d998:	4c 89 5c 24 08       	mov    %r11,0x8(%rsp)
   18000d99d:	4d 33 db             	xor    %r11,%r11
   18000d9a0:	4c 8d 54 24 18       	lea    0x18(%rsp),%r10
   18000d9a5:	4c 2b d0             	sub    %rax,%r10
   18000d9a8:	4d 0f 42 d3          	cmovb  %r11,%r10
   18000d9ac:	65 4c 8b 1c 25 10 00 	mov    %gs:0x10,%r11
   18000d9b3:	00 00 
   18000d9b5:	4d 3b d3             	cmp    %r11,%r10
   18000d9b8:	73 16                	jae    0x18000d9d0
   18000d9ba:	66 41 81 e2 00 f0    	and    $0xf000,%r10w
   18000d9c0:	4d 8d 9b 00 f0 ff ff 	lea    -0x1000(%r11),%r11
   18000d9c7:	41 c6 03 00          	movb   $0x0,(%r11)
   18000d9cb:	4d 3b d3             	cmp    %r11,%r10
   18000d9ce:	75 f0                	jne    0x18000d9c0
   18000d9d0:	4c 8b 14 24          	mov    (%rsp),%r10
   18000d9d4:	4c 8b 5c 24 08       	mov    0x8(%rsp),%r11
   18000d9d9:	48 83 c4 10          	add    $0x10,%rsp
   18000d9dd:	c3                   	ret
   18000d9de:	cc                   	int3
   18000d9df:	cc                   	int3
   18000d9e0:	cc                   	int3
   18000d9e1:	cc                   	int3
   18000d9e2:	cc                   	int3
   18000d9e3:	cc                   	int3
   18000d9e4:	cc                   	int3
   18000d9e5:	cc                   	int3
   18000d9e6:	66 66 0f 1f 84 00 00 	data16 nopw 0x0(%rax,%rax,1)
   18000d9ed:	00 00 00 
   18000d9f0:	48 3b 0d 01 6c 00 00 	cmp    0x6c01(%rip),%rcx        # 0x1800145f8
   18000d9f7:	75 10                	jne    0x18000da09
   18000d9f9:	48 c1 c1 10          	rol    $0x10,%rcx
   18000d9fd:	66 f7 c1 ff ff       	test   $0xffff,%cx
   18000da02:	75 01                	jne    0x18000da05
   18000da04:	c3                   	ret
   18000da05:	48 c1 c9 10          	ror    $0x10,%rcx
   18000da09:	e9 8e fc ff ff       	jmp    0x18000d69c
   18000da0e:	cc                   	int3
   18000da0f:	cc                   	int3
   18000da10:	48 83 ec 28          	sub    $0x28,%rsp
   18000da14:	85 d2                	test   %edx,%edx
   18000da16:	74 39                	je     0x18000da51
   18000da18:	83 ea 01             	sub    $0x1,%edx
   18000da1b:	74 28                	je     0x18000da45
   18000da1d:	83 ea 01             	sub    $0x1,%edx
   18000da20:	74 16                	je     0x18000da38
   18000da22:	83 fa 01             	cmp    $0x1,%edx
   18000da25:	74 0a                	je     0x18000da31
   18000da27:	b8 01 00 00 00       	mov    $0x1,%eax
   18000da2c:	48 83 c4 28          	add    $0x28,%rsp
   18000da30:	c3                   	ret
   18000da31:	e8 f2 04 00 00       	call   0x18000df28
   18000da36:	eb 05                	jmp    0x18000da3d
   18000da38:	e8 c3 04 00 00       	call   0x18000df00
   18000da3d:	0f b6 c0             	movzbl %al,%eax
   18000da40:	48 83 c4 28          	add    $0x28,%rsp
   18000da44:	c3                   	ret
   18000da45:	49 8b d0             	mov    %r8,%rdx
   18000da48:	48 83 c4 28          	add    $0x28,%rsp
   18000da4c:	e9 0f 00 00 00       	jmp    0x18000da60
   18000da51:	4d 85 c0             	test   %r8,%r8
   18000da54:	0f 95 c1             	setne  %cl
   18000da57:	48 83 c4 28          	add    $0x28,%rsp
   18000da5b:	e9 18 01 00 00       	jmp    0x18000db78
   18000da60:	48 89 5c 24 08       	mov    %rbx,0x8(%rsp)
   18000da65:	48 89 74 24 10       	mov    %rsi,0x10(%rsp)
   18000da6a:	48 89 7c 24 20       	mov    %rdi,0x20(%rsp)
   18000da6f:	41 56                	push   %r14
   18000da71:	48 83 ec 20          	sub    $0x20,%rsp
   18000da75:	48 8b f2             	mov    %rdx,%rsi
   18000da78:	4c 8b f1             	mov    %rcx,%r14
   18000da7b:	33 c9                	xor    %ecx,%ecx
   18000da7d:	e8 62 05 00 00       	call   0x18000dfe4
   18000da82:	84 c0                	test   %al,%al
   18000da84:	0f 84 c8 00 00 00    	je     0x18000db52
   18000da8a:	e8 e9 03 00 00       	call   0x18000de78
   18000da8f:	8a d8                	mov    %al,%bl
   18000da91:	88 44 24 40          	mov    %al,0x40(%rsp)
   18000da95:	40 b7 01             	mov    $0x1,%dil
   18000da98:	83 3d 51 72 00 00 00 	cmpl   $0x0,0x7251(%rip)        # 0x180014cf0
   18000da9f:	0f 85 c5 00 00 00    	jne    0x18000db6a
   18000daa5:	c7 05 41 72 00 00 01 	movl   $0x1,0x7241(%rip)        # 0x180014cf0
   18000daac:	00 00 00 
   18000daaf:	e8 34 04 00 00       	call   0x18000dee8
   18000dab4:	84 c0                	test   %al,%al
   18000dab6:	74 4f                	je     0x18000db07
   18000dab8:	e8 43 08 00 00       	call   0x18000e300
   18000dabd:	e8 7e 03 00 00       	call   0x18000de40
   18000dac2:	e8 95 03 00 00       	call   0x18000de5c
   18000dac7:	48 8d 15 ea 19 00 00 	lea    0x19ea(%rip),%rdx        # 0x18000f4b8
   18000dace:	48 8d 0d db 19 00 00 	lea    0x19db(%rip),%rcx        # 0x18000f4b0
   18000dad5:	e8 ae 0a 00 00       	call   0x18000e588
   18000dada:	85 c0                	test   %eax,%eax
   18000dadc:	75 29                	jne    0x18000db07
   18000dade:	e8 d1 03 00 00       	call   0x18000deb4
   18000dae3:	84 c0                	test   %al,%al
   18000dae5:	74 20                	je     0x18000db07
   18000dae7:	48 8d 15 ba 19 00 00 	lea    0x19ba(%rip),%rdx        # 0x18000f4a8
   18000daee:	48 8d 0d ab 19 00 00 	lea    0x19ab(%rip),%rcx        # 0x18000f4a0
   18000daf5:	e8 88 0a 00 00       	call   0x18000e582
   18000dafa:	c7 05 ec 71 00 00 02 	movl   $0x2,0x71ec(%rip)        # 0x180014cf0
   18000db01:	00 00 00 
   18000db04:	40 32 ff             	xor    %dil,%dil
   18000db07:	8a cb                	mov    %bl,%cl
   18000db09:	e8 46 06 00 00       	call   0x18000e154
   18000db0e:	40 84 ff             	test   %dil,%dil
   18000db11:	75 3f                	jne    0x18000db52
   18000db13:	e8 8c 06 00 00       	call   0x18000e1a4
   18000db18:	48 8b d8             	mov    %rax,%rbx
   18000db1b:	48 83 38 00          	cmpq   $0x0,(%rax)
   18000db1f:	74 24                	je     0x18000db45
   18000db21:	48 8b c8             	mov    %rax,%rcx
   18000db24:	e8 93 05 00 00       	call   0x18000e0bc
   18000db29:	84 c0                	test   %al,%al
   18000db2b:	74 18                	je     0x18000db45
   18000db2d:	4c 8b c6             	mov    %rsi,%r8
   18000db30:	ba 02 00 00 00       	mov    $0x2,%edx
   18000db35:	49 8b ce             	mov    %r14,%rcx
   18000db38:	48 8b 03             	mov    (%rbx),%rax
   18000db3b:	4c 8b 0d 36 19 00 00 	mov    0x1936(%rip),%r9        # 0x18000f478
   18000db42:	41 ff d1             	call   *%r9
   18000db45:	ff 05 85 71 00 00    	incl   0x7185(%rip)        # 0x180014cd0
   18000db4b:	b8 01 00 00 00       	mov    $0x1,%eax
   18000db50:	eb 02                	jmp    0x18000db54
   18000db52:	33 c0                	xor    %eax,%eax
   18000db54:	48 8b 5c 24 30       	mov    0x30(%rsp),%rbx
   18000db59:	48 8b 74 24 38       	mov    0x38(%rsp),%rsi
   18000db5e:	48 8b 7c 24 48       	mov    0x48(%rsp),%rdi
   18000db63:	48 83 c4 20          	add    $0x20,%rsp
   18000db67:	41 5e                	pop    %r14
   18000db69:	c3                   	ret
   18000db6a:	b9 07 00 00 00       	mov    $0x7,%ecx
   18000db6f:	e8 40 06 00 00       	call   0x18000e1b4
   18000db74:	90                   	nop
   18000db75:	cc                   	int3
   18000db76:	cc                   	int3
   18000db77:	cc                   	int3
   18000db78:	48 89 5c 24 08       	mov    %rbx,0x8(%rsp)
   18000db7d:	57                   	push   %rdi
   18000db7e:	48 83 ec 30          	sub    $0x30,%rsp
   18000db82:	40 8a f9             	mov    %cl,%dil
   18000db85:	8b 05 45 71 00 00    	mov    0x7145(%rip),%eax        # 0x180014cd0
   18000db8b:	85 c0                	test   %eax,%eax
   18000db8d:	7f 0d                	jg     0x18000db9c
   18000db8f:	33 c0                	xor    %eax,%eax
   18000db91:	48 8b 5c 24 40       	mov    0x40(%rsp),%rbx
   18000db96:	48 83 c4 30          	add    $0x30,%rsp
   18000db9a:	5f                   	pop    %rdi
   18000db9b:	c3                   	ret
   18000db9c:	ff c8                	dec    %eax
   18000db9e:	89 05 2c 71 00 00    	mov    %eax,0x712c(%rip)        # 0x180014cd0
   18000dba4:	e8 cf 02 00 00       	call   0x18000de78
   18000dba9:	8a d8                	mov    %al,%bl
   18000dbab:	88 44 24 20          	mov    %al,0x20(%rsp)
   18000dbaf:	83 3d 3a 71 00 00 02 	cmpl   $0x2,0x713a(%rip)        # 0x180014cf0
   18000dbb6:	75 37                	jne    0x18000dbef
   18000dbb8:	e8 e3 03 00 00       	call   0x18000dfa0
   18000dbbd:	e8 8e 02 00 00       	call   0x18000de50
   18000dbc2:	e8 75 07 00 00       	call   0x18000e33c
   18000dbc7:	83 25 22 71 00 00 00 	andl   $0x0,0x7122(%rip)        # 0x180014cf0
   18000dbce:	8a cb                	mov    %bl,%cl
   18000dbd0:	e8 7f 05 00 00       	call   0x18000e154
   18000dbd5:	33 d2                	xor    %edx,%edx
   18000dbd7:	40 8a cf             	mov    %dil,%cl
   18000dbda:	e8 99 05 00 00       	call   0x18000e178
   18000dbdf:	f6 d8                	neg    %al
   18000dbe1:	1b db                	sbb    %ebx,%ebx
   18000dbe3:	83 e3 01             	and    $0x1,%ebx
   18000dbe6:	e8 e5 03 00 00       	call   0x18000dfd0
   18000dbeb:	8b c3                	mov    %ebx,%eax
   18000dbed:	eb a2                	jmp    0x18000db91
   18000dbef:	b9 07 00 00 00       	mov    $0x7,%ecx
   18000dbf4:	e8 bb 05 00 00       	call   0x18000e1b4
   18000dbf9:	90                   	nop
   18000dbfa:	90                   	nop
   18000dbfb:	cc                   	int3
   18000dbfc:	48 8b c4             	mov    %rsp,%rax
   18000dbff:	48 89 58 20          	mov    %rbx,0x20(%rax)
   18000dc03:	4c 89 40 18          	mov    %r8,0x18(%rax)
   18000dc07:	89 50 10             	mov    %edx,0x10(%rax)
   18000dc0a:	48 89 48 08          	mov    %rcx,0x8(%rax)
   18000dc0e:	56                   	push   %rsi
   18000dc0f:	57                   	push   %rdi
   18000dc10:	41 56                	push   %r14
   18000dc12:	48 83 ec 40          	sub    $0x40,%rsp
   18000dc16:	49 8b f0             	mov    %r8,%rsi
   18000dc19:	8b fa                	mov    %edx,%edi
   18000dc1b:	4c 8b f1             	mov    %rcx,%r14
   18000dc1e:	85 d2                	test   %edx,%edx
   18000dc20:	75 0f                	jne    0x18000dc31
   18000dc22:	39 15 a8 70 00 00    	cmp    %edx,0x70a8(%rip)        # 0x180014cd0
   18000dc28:	7f 07                	jg     0x18000dc31
   18000dc2a:	33 c0                	xor    %eax,%eax
   18000dc2c:	e9 ee 00 00 00       	jmp    0x18000dd1f
   18000dc31:	8d 42 ff             	lea    -0x1(%rdx),%eax
   18000dc34:	83 f8 01             	cmp    $0x1,%eax
   18000dc37:	77 45                	ja     0x18000dc7e
   18000dc39:	48 8b 05 c8 2b 00 00 	mov    0x2bc8(%rip),%rax        # 0x180010808
   18000dc40:	48 85 c0             	test   %rax,%rax
   18000dc43:	75 0a                	jne    0x18000dc4f
   18000dc45:	c7 44 24 30 01 00 00 	movl   $0x1,0x30(%rsp)
   18000dc4c:	00 
   18000dc4d:	eb 14                	jmp    0x18000dc63
   18000dc4f:	ff 15 23 18 00 00    	call   *0x1823(%rip)        # 0x18000f478
   18000dc55:	8b d8                	mov    %eax,%ebx
   18000dc57:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000dc5b:	85 c0                	test   %eax,%eax
   18000dc5d:	0f 84 b2 00 00 00    	je     0x18000dd15
   18000dc63:	4c 8b c6             	mov    %rsi,%r8
   18000dc66:	8b d7                	mov    %edi,%edx
   18000dc68:	49 8b ce             	mov    %r14,%rcx
   18000dc6b:	e8 a0 fd ff ff       	call   0x18000da10
   18000dc70:	8b d8                	mov    %eax,%ebx
   18000dc72:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000dc76:	85 c0                	test   %eax,%eax
   18000dc78:	0f 84 97 00 00 00    	je     0x18000dd15
   18000dc7e:	4c 8b c6             	mov    %rsi,%r8
   18000dc81:	8b d7                	mov    %edi,%edx
   18000dc83:	49 8b ce             	mov    %r14,%rcx
   18000dc86:	e8 91 01 00 00       	call   0x18000de1c
   18000dc8b:	8b d8                	mov    %eax,%ebx
   18000dc8d:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000dc91:	83 ff 01             	cmp    $0x1,%edi
   18000dc94:	75 36                	jne    0x18000dccc
   18000dc96:	85 c0                	test   %eax,%eax
   18000dc98:	75 32                	jne    0x18000dccc
   18000dc9a:	4c 8b c6             	mov    %rsi,%r8
   18000dc9d:	33 d2                	xor    %edx,%edx
   18000dc9f:	49 8b ce             	mov    %r14,%rcx
   18000dca2:	e8 75 01 00 00       	call   0x18000de1c
   18000dca7:	48 85 f6             	test   %rsi,%rsi
   18000dcaa:	0f 95 c1             	setne  %cl
   18000dcad:	e8 c6 fe ff ff       	call   0x18000db78
   18000dcb2:	48 8b 05 4f 2b 00 00 	mov    0x2b4f(%rip),%rax        # 0x180010808
   18000dcb9:	48 85 c0             	test   %rax,%rax
   18000dcbc:	74 0e                	je     0x18000dccc
   18000dcbe:	4c 8b c6             	mov    %rsi,%r8
   18000dcc1:	33 d2                	xor    %edx,%edx
   18000dcc3:	49 8b ce             	mov    %r14,%rcx
   18000dcc6:	ff 15 ac 17 00 00    	call   *0x17ac(%rip)        # 0x18000f478
   18000dccc:	85 ff                	test   %edi,%edi
   18000dcce:	74 05                	je     0x18000dcd5
   18000dcd0:	83 ff 03             	cmp    $0x3,%edi
   18000dcd3:	75 40                	jne    0x18000dd15
   18000dcd5:	4c 8b c6             	mov    %rsi,%r8
   18000dcd8:	8b d7                	mov    %edi,%edx
   18000dcda:	49 8b ce             	mov    %r14,%rcx
   18000dcdd:	e8 2e fd ff ff       	call   0x18000da10
   18000dce2:	8b d8                	mov    %eax,%ebx
   18000dce4:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000dce8:	85 c0                	test   %eax,%eax
   18000dcea:	74 29                	je     0x18000dd15
   18000dcec:	48 8b 05 15 2b 00 00 	mov    0x2b15(%rip),%rax        # 0x180010808
   18000dcf3:	48 85 c0             	test   %rax,%rax
   18000dcf6:	75 09                	jne    0x18000dd01
   18000dcf8:	8d 58 01             	lea    0x1(%rax),%ebx
   18000dcfb:	89 5c 24 30          	mov    %ebx,0x30(%rsp)
   18000dcff:	eb 14                	jmp    0x18000dd15
   18000dd01:	4c 8b c6             	mov    %rsi,%r8
   18000dd04:	8b d7                	mov    %edi,%edx
   18000dd06:	49 8b ce             	mov    %r14,%rcx
   18000dd09:	ff 15 69 17 00 00    	call   *0x1769(%rip)        # 0x18000f478
   18000dd0f:	8b d8                	mov    %eax,%ebx
   18000dd11:	89 44 24 30          	mov    %eax,0x30(%rsp)
   18000dd15:	eb 06                	jmp    0x18000dd1d
   18000dd17:	33 db                	xor    %ebx,%ebx
   18000dd19:	89 5c 24 30          	mov    %ebx,0x30(%rsp)
   18000dd1d:	8b c3                	mov    %ebx,%eax
   18000dd1f:	48 8b 5c 24 78       	mov    0x78(%rsp),%rbx
   18000dd24:	48 83 c4 40          	add    $0x40,%rsp
   18000dd28:	41 5e                	pop    %r14
   18000dd2a:	5f                   	pop    %rdi
   18000dd2b:	5e                   	pop    %rsi
   18000dd2c:	c3                   	ret
   18000dd2d:	cc                   	int3
   18000dd2e:	cc                   	int3
   18000dd2f:	cc                   	int3
   18000dd30:	48 89 5c 24 08       	mov    %rbx,0x8(%rsp)
   18000dd35:	48 89 74 24 10       	mov    %rsi,0x10(%rsp)
   18000dd3a:	57                   	push   %rdi
   18000dd3b:	48 83 ec 20          	sub    $0x20,%rsp
   18000dd3f:	49 8b f8             	mov    %r8,%rdi
   18000dd42:	8b da                	mov    %edx,%ebx
   18000dd44:	48 8b f1             	mov    %rcx,%rsi
   18000dd47:	83 fa 01             	cmp    $0x1,%edx
   18000dd4a:	75 05                	jne    0x18000dd51
   18000dd4c:	e8 1f 00 00 00       	call   0x18000dd70
   18000dd51:	4c 8b c7             	mov    %rdi,%r8
   18000dd54:	8b d3                	mov    %ebx,%edx
   18000dd56:	48 8b ce             	mov    %rsi,%rcx
   18000dd59:	48 8b 5c 24 30       	mov    0x30(%rsp),%rbx
   18000dd5e:	48 8b 74 24 38       	mov    0x38(%rsp),%rsi
   18000dd63:	48 83 c4 20          	add    $0x20,%rsp
   18000dd67:	5f                   	pop    %rdi
   18000dd68:	e9 8f fe ff ff       	jmp    0x18000dbfc
   18000dd6d:	cc                   	int3
   18000dd6e:	cc                   	int3
   18000dd6f:	cc                   	int3
   18000dd70:	48 89 5c 24 18       	mov    %rbx,0x18(%rsp)
   18000dd75:	55                   	push   %rbp
   18000dd76:	48 8b ec             	mov    %rsp,%rbp
   18000dd79:	48 83 ec 30          	sub    $0x30,%rsp
   18000dd7d:	48 8b 05 74 68 00 00 	mov    0x6874(%rip),%rax        # 0x1800145f8
   18000dd84:	48 bb 32 a2 df 2d 99 	movabs $0x2b992ddfa232,%rbx
   18000dd8b:	2b 00 00 
   18000dd8e:	48 3b c3             	cmp    %rbx,%rax
   18000dd91:	75 74                	jne    0x18000de07
   18000dd93:	48 83 65 10 00       	andq   $0x0,0x10(%rbp)
   18000dd98:	48 8d 4d 10          	lea    0x10(%rbp),%rcx
   18000dd9c:	ff 15 d6 12 00 00    	call   *0x12d6(%rip)        # 0x18000f078
   18000dda2:	48 8b 45 10          	mov    0x10(%rbp),%rax
   18000dda6:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
   18000ddaa:	ff 15 c0 12 00 00    	call   *0x12c0(%rip)        # 0x18000f070
   18000ddb0:	8b c0                	mov    %eax,%eax
   18000ddb2:	48 31 45 f0          	xor    %rax,-0x10(%rbp)
   18000ddb6:	ff 15 ac 12 00 00    	call   *0x12ac(%rip)        # 0x18000f068
   18000ddbc:	8b c0                	mov    %eax,%eax
   18000ddbe:	48 8d 4d 18          	lea    0x18(%rbp),%rcx
   18000ddc2:	48 31 45 f0          	xor    %rax,-0x10(%rbp)
   18000ddc6:	ff 15 94 12 00 00    	call   *0x1294(%rip)        # 0x18000f060
   18000ddcc:	8b 45 18             	mov    0x18(%rbp),%eax
   18000ddcf:	48 8d 4d f0          	lea    -0x10(%rbp),%rcx
   18000ddd3:	48 c1 e0 20          	shl    $0x20,%rax
   18000ddd7:	48 33 45 18          	xor    0x18(%rbp),%rax
   18000dddb:	48 33 45 f0          	xor    -0x10(%rbp),%rax
   18000dddf:	48 33 c1             	xor    %rcx,%rax
   18000dde2:	48 b9 ff ff ff ff ff 	movabs $0xffffffffffff,%rcx
   18000dde9:	ff 00 00 
   18000ddec:	48 23 c1             	and    %rcx,%rax
   18000ddef:	48 b9 33 a2 df 2d 99 	movabs $0x2b992ddfa233,%rcx
   18000ddf6:	2b 00 00 
   18000ddf9:	48 3b c3             	cmp    %rbx,%rax
   18000ddfc:	48 0f 44 c1          	cmove  %rcx,%rax
   18000de00:	48 89 05 f1 67 00 00 	mov    %rax,0x67f1(%rip)        # 0x1800145f8
   18000de07:	48 8b 5c 24 50       	mov    0x50(%rsp),%rbx
   18000de0c:	48 f7 d0             	not    %rax
   18000de0f:	48 89 05 da 67 00 00 	mov    %rax,0x67da(%rip)        # 0x1800145f0
   18000de16:	48 83 c4 30          	add    $0x30,%rsp
   18000de1a:	5d                   	pop    %rbp
   18000de1b:	c3                   	ret
   18000de1c:	48 83 ec 28          	sub    $0x28,%rsp
   18000de20:	83 fa 01             	cmp    $0x1,%edx
   18000de23:	75 10                	jne    0x18000de35
   18000de25:	48 83 3d db 29 00 00 	cmpq   $0x0,0x29db(%rip)        # 0x180010808
   18000de2c:	00 
   18000de2d:	75 06                	jne    0x18000de35
   18000de2f:	ff 15 4b 12 00 00    	call   *0x124b(%rip)        # 0x18000f080
   18000de35:	b8 01 00 00 00       	mov    $0x1,%eax
   18000de3a:	48 83 c4 28          	add    $0x28,%rsp
   18000de3e:	c3                   	ret
   18000de3f:	cc                   	int3
   18000de40:	48 8d 0d 99 6e 00 00 	lea    0x6e99(%rip),%rcx        # 0x180014ce0
   18000de47:	48 ff 25 3a 12 00 00 	rex.W jmp *0x123a(%rip)        # 0x18000f088
   18000de4e:	cc                   	int3
   18000de4f:	cc                   	int3
   18000de50:	48 8d 0d 89 6e 00 00 	lea    0x6e89(%rip),%rcx        # 0x180014ce0
   18000de57:	e9 08 07 00 00       	jmp    0x18000e564
   18000de5c:	48 83 ec 28          	sub    $0x28,%rsp
   18000de60:	e8 2b 77 ff ff       	call   0x180005590
   18000de65:	48 83 08 24          	orq    $0x24,(%rax)
   18000de69:	e8 32 77 ff ff       	call   0x1800055a0
   18000de6e:	48 83 08 02          	orq    $0x2,(%rax)
   18000de72:	48 83 c4 28          	add    $0x28,%rsp
   18000de76:	c3                   	ret
   18000de77:	cc                   	int3
   18000de78:	48 83 ec 28          	sub    $0x28,%rsp
   18000de7c:	e8 af 06 00 00       	call   0x18000e530
   18000de81:	85 c0                	test   %eax,%eax
   18000de83:	74 21                	je     0x18000dea6
   18000de85:	65 48 8b 04 25 30 00 	mov    %gs:0x30,%rax
   18000de8c:	00 00 
   18000de8e:	48 8b 48 08          	mov    0x8(%rax),%rcx
   18000de92:	eb 05                	jmp    0x18000de99
   18000de94:	48 3b c8             	cmp    %rax,%rcx
   18000de97:	74 14                	je     0x18000dead
   18000de99:	33 c0                	xor    %eax,%eax
   18000de9b:	f0 48 0f b1 0d 54 6e 	lock cmpxchg %rcx,0x6e54(%rip)        # 0x180014cf8
   18000dea2:	00 00 
   18000dea4:	75 ee                	jne    0x18000de94
   18000dea6:	32 c0                	xor    %al,%al
   18000dea8:	48 83 c4 28          	add    $0x28,%rsp
   18000deac:	c3                   	ret
   18000dead:	b0 01                	mov    $0x1,%al
   18000deaf:	eb f7                	jmp    0x18000dea8
   18000deb1:	cc                   	int3
   18000deb2:	cc                   	int3
   18000deb3:	cc                   	int3
   18000deb4:	48 83 ec 28          	sub    $0x28,%rsp
   18000deb8:	e8 73 06 00 00       	call   0x18000e530
   18000debd:	85 c0                	test   %eax,%eax
   18000debf:	74 07                	je     0x18000dec8
   18000dec1:	e8 b6 04 00 00       	call   0x18000e37c
   18000dec6:	eb 19                	jmp    0x18000dee1
   18000dec8:	e8 5b 06 00 00       	call   0x18000e528
   18000decd:	8b c8                	mov    %eax,%ecx
   18000decf:	e8 c0 06 00 00       	call   0x18000e594
   18000ded4:	85 c0                	test   %eax,%eax
   18000ded6:	74 04                	je     0x18000dedc
   18000ded8:	32 c0                	xor    %al,%al
   18000deda:	eb 07                	jmp    0x18000dee3
   18000dedc:	e8 b9 06 00 00       	call   0x18000e59a
   18000dee1:	b0 01                	mov    $0x1,%al
   18000dee3:	48 83 c4 28          	add    $0x28,%rsp
   18000dee7:	c3                   	ret
   18000dee8:	48 83 ec 28          	sub    $0x28,%rsp
   18000deec:	33 c9                	xor    %ecx,%ecx
   18000deee:	e8 3d 01 00 00       	call   0x18000e030
   18000def3:	84 c0                	test   %al,%al
   18000def5:	0f 95 c0             	setne  %al
   18000def8:	48 83 c4 28          	add    $0x28,%rsp
   18000defc:	c3                   	ret
   18000defd:	cc                   	int3
   18000defe:	cc                   	int3
   18000deff:	cc                   	int3
   18000df00:	48 83 ec 28          	sub    $0x28,%rsp
   18000df04:	e8 ab 06 00 00       	call   0x18000e5b4
   18000df09:	84 c0                	test   %al,%al
   18000df0b:	75 04                	jne    0x18000df11
   18000df0d:	32 c0                	xor    %al,%al
   18000df0f:	eb 12                	jmp    0x18000df23
   18000df11:	e8 9e 06 00 00       	call   0x18000e5b4
   18000df16:	84 c0                	test   %al,%al
   18000df18:	75 07                	jne    0x18000df21
   18000df1a:	e8 95 06 00 00       	call   0x18000e5b4
   18000df1f:	eb ec                	jmp    0x18000df0d
   18000df21:	b0 01                	mov    $0x1,%al
   18000df23:	48 83 c4 28          	add    $0x28,%rsp
   18000df27:	c3                   	ret
   18000df28:	48 83 ec 28          	sub    $0x28,%rsp
   18000df2c:	e8 83 06 00 00       	call   0x18000e5b4
   18000df31:	e8 7e 06 00 00       	call   0x18000e5b4
   18000df36:	b0 01                	mov    $0x1,%al
   18000df38:	48 83 c4 28          	add    $0x28,%rsp
   18000df3c:	c3                   	ret
   18000df3d:	cc                   	int3
   18000df3e:	cc                   	int3
   18000df3f:	cc                   	int3
   18000df40:	48 89 5c 24 08       	mov    %rbx,0x8(%rsp)
   18000df45:	48 89 6c 24 10       	mov    %rbp,0x10(%rsp)
   18000df4a:	48 89 74 24 18       	mov    %rsi,0x18(%rsp)
   18000df4f:	57                   	push   %rdi
   18000df50:	48 83 ec 20          	sub    $0x20,%rsp
   18000df54:	49 8b f9             	mov    %r9,%rdi
   18000df57:	49 8b f0             	mov    %r8,%rsi
   18000df5a:	8b da                	mov    %edx,%ebx
   18000df5c:	48 8b e9             	mov    %rcx,%rbp
   18000df5f:	e8 cc 05 00 00       	call   0x18000e530
   18000df64:	85 c0                	test   %eax,%eax
   18000df66:	75 16                	jne    0x18000df7e
   18000df68:	83 fb 01             	cmp    $0x1,%ebx
   18000df6b:	75 11                	jne    0x18000df7e
   18000df6d:	4c 8b c6             	mov    %rsi,%r8
   18000df70:	33 d2                	xor    %edx,%edx
   18000df72:	48 8b cd             	mov    %rbp,%rcx
   18000df75:	48 8b c7             	mov    %rdi,%rax
   18000df78:	ff 15 fa 14 00 00    	call   *0x14fa(%rip)        # 0x18000f478
   18000df7e:	48 8b 54 24 58       	mov    0x58(%rsp),%rdx
   18000df83:	8b 4c 24 50          	mov    0x50(%rsp),%ecx
   18000df87:	48 8b 5c 24 30       	mov    0x30(%rsp),%rbx
   18000df8c:	48 8b 6c 24 38       	mov    0x38(%rsp),%rbp
   18000df91:	48 8b 74 24 40       	mov    0x40(%rsp),%rsi
   18000df96:	48 83 c4 20          	add    $0x20,%rsp
   18000df9a:	5f                   	pop    %rdi
   18000df9b:	e9 ee 05 00 00       	jmp    0x18000e58e
   18000dfa0:	48 83 ec 28          	sub    $0x28,%rsp
   18000dfa4:	e8 87 05 00 00       	call   0x18000e530
   18000dfa9:	85 c0                	test   %eax,%eax
   18000dfab:	74 10                	je     0x18000dfbd
   18000dfad:	48 8d 0d 54 6d 00 00 	lea    0x6d54(%rip),%rcx        # 0x180014d08
   18000dfb4:	48 83 c4 28          	add    $0x28,%rsp
   18000dfb8:	e9 e9 05 00 00       	jmp    0x18000e5a6
   18000dfbd:	e8 f6 05 00 00       	call   0x18000e5b8
   18000dfc2:	85 c0                	test   %eax,%eax
   18000dfc4:	75 05                	jne    0x18000dfcb
   18000dfc6:	e8 e1 05 00 00       	call   0x18000e5ac
   18000dfcb:	48 83 c4 28          	add    $0x28,%rsp
   18000dfcf:	c3                   	ret
   18000dfd0:	48 83 ec 28          	sub    $0x28,%rsp
   18000dfd4:	33 c9                	xor    %ecx,%ecx
   18000dfd6:	e8 d9 05 00 00       	call   0x18000e5b4
   18000dfdb:	48 83 c4 28          	add    $0x28,%rsp
   18000dfdf:	e9 d0 05 00 00       	jmp    0x18000e5b4
   18000dfe4:	40 53                	rex push %rbx
   18000dfe6:	48 83 ec 20          	sub    $0x20,%rsp
   18000dfea:	0f b6 05 0f 6d 00 00 	movzbl 0x6d0f(%rip),%eax        # 0x180014d00
   18000dff1:	85 c9                	test   %ecx,%ecx
   18000dff3:	bb 01 00 00 00       	mov    $0x1,%ebx
   18000dff8:	0f 44 c3             	cmove  %ebx,%eax
   18000dffb:	88 05 ff 6c 00 00    	mov    %al,0x6cff(%rip)        # 0x180014d00
   18000e001:	e8 76 03 00 00       	call   0x18000e37c
   18000e006:	e8 a9 05 00 00       	call   0x18000e5b4
   18000e00b:	84 c0                	test   %al,%al
   18000e00d:	75 04                	jne    0x18000e013
   18000e00f:	32 c0                	xor    %al,%al
   18000e011:	eb 14                	jmp    0x18000e027
   18000e013:	e8 9c 05 00 00       	call   0x18000e5b4
   18000e018:	84 c0                	test   %al,%al
   18000e01a:	75 09                	jne    0x18000e025
   18000e01c:	33 c9                	xor    %ecx,%ecx
   18000e01e:	e8 91 05 00 00       	call   0x18000e5b4
   18000e023:	eb ea                	jmp    0x18000e00f
   18000e025:	8a c3                	mov    %bl,%al
   18000e027:	48 83 c4 20          	add    $0x20,%rsp
   18000e02b:	5b                   	pop    %rbx
   18000e02c:	c3                   	ret
   18000e02d:	cc                   	int3
   18000e02e:	cc                   	int3
   18000e02f:	cc                   	int3
   18000e030:	40 53                	rex push %rbx
   18000e032:	48 83 ec 20          	sub    $0x20,%rsp
   18000e036:	80 3d c4 6c 00 00 00 	cmpb   $0x0,0x6cc4(%rip)        # 0x180014d01
   18000e03d:	8b d9                	mov    %ecx,%ebx
   18000e03f:	75 67                	jne    0x18000e0a8
   18000e041:	83 f9 01             	cmp    $0x1,%ecx
   18000e044:	77 6a                	ja     0x18000e0b0
   18000e046:	e8 e5 04 00 00       	call   0x18000e530
   18000e04b:	85 c0                	test   %eax,%eax
   18000e04d:	74 28                	je     0x18000e077
   18000e04f:	85 db                	test   %ebx,%ebx
   18000e051:	75 24                	jne    0x18000e077
   18000e053:	48 8d 0d ae 6c 00 00 	lea    0x6cae(%rip),%rcx        # 0x180014d08
   18000e05a:	e8 41 05 00 00       	call   0x18000e5a0
   18000e05f:	85 c0                	test   %eax,%eax
   18000e061:	75 10                	jne    0x18000e073
   18000e063:	48 8d 0d b6 6c 00 00 	lea    0x6cb6(%rip),%rcx        # 0x180014d20
   18000e06a:	e8 31 05 00 00       	call   0x18000e5a0
   18000e06f:	85 c0                	test   %eax,%eax
   18000e071:	74 2e                	je     0x18000e0a1
   18000e073:	32 c0                	xor    %al,%al
   18000e075:	eb 33                	jmp    0x18000e0aa
   18000e077:	66 0f 6f 05 91 27 00 	movdqa 0x2791(%rip),%xmm0        # 0x180010810
   18000e07e:	00 
   18000e07f:	48 83 c8 ff          	or     $0xffffffffffffffff,%rax
   18000e083:	f3 0f 7f 05 7d 6c 00 	movdqu %xmm0,0x6c7d(%rip)        # 0x180014d08
   18000e08a:	00 
   18000e08b:	48 89 05 86 6c 00 00 	mov    %rax,0x6c86(%rip)        # 0x180014d18
   18000e092:	f3 0f 7f 05 86 6c 00 	movdqu %xmm0,0x6c86(%rip)        # 0x180014d20
   18000e099:	00 
   18000e09a:	48 89 05 8f 6c 00 00 	mov    %rax,0x6c8f(%rip)        # 0x180014d30
   18000e0a1:	c6 05 59 6c 00 00 01 	movb   $0x1,0x6c59(%rip)        # 0x180014d01
   18000e0a8:	b0 01                	mov    $0x1,%al
   18000e0aa:	48 83 c4 20          	add    $0x20,%rsp
   18000e0ae:	5b                   	pop    %rbx
   18000e0af:	c3                   	ret
   18000e0b0:	b9 05 00 00 00       	mov    $0x5,%ecx
   18000e0b5:	e8 fa 00 00 00       	call   0x18000e1b4
   18000e0ba:	cc                   	int3
   18000e0bb:	cc                   	int3
   18000e0bc:	48 83 ec 18          	sub    $0x18,%rsp
   18000e0c0:	4c 8b c1             	mov    %rcx,%r8
   18000e0c3:	b8 4d 5a 00 00       	mov    $0x5a4d,%eax
   18000e0c8:	66 39 05 31 1f ff ff 	cmp    %ax,-0xe0cf(%rip)        # 0x180000000
   18000e0cf:	75 78                	jne    0x18000e149
   18000e0d1:	48 63 0d 64 1f ff ff 	movslq -0xe09c(%rip),%rcx        # 0x18000003c
   18000e0d8:	48 8d 15 21 1f ff ff 	lea    -0xe0df(%rip),%rdx        # 0x180000000
   18000e0df:	48 03 ca             	add    %rdx,%rcx
   18000e0e2:	81 39 50 45 00 00    	cmpl   $0x4550,(%rcx)
   18000e0e8:	75 5f                	jne    0x18000e149
   18000e0ea:	b8 0b 02 00 00       	mov    $0x20b,%eax
   18000e0ef:	66 39 41 18          	cmp    %ax,0x18(%rcx)
   18000e0f3:	75 54                	jne    0x18000e149
   18000e0f5:	4c 2b c2             	sub    %rdx,%r8
   18000e0f8:	0f b7 51 14          	movzwl 0x14(%rcx),%edx
   18000e0fc:	48 83 c2 18          	add    $0x18,%rdx
   18000e100:	48 03 d1             	add    %rcx,%rdx
   18000e103:	0f b7 41 06          	movzwl 0x6(%rcx),%eax
   18000e107:	48 8d 0c 80          	lea    (%rax,%rax,4),%rcx
   18000e10b:	4c 8d 0c ca          	lea    (%rdx,%rcx,8),%r9
   18000e10f:	48 89 14 24          	mov    %rdx,(%rsp)
   18000e113:	49 3b d1             	cmp    %r9,%rdx
   18000e116:	74 18                	je     0x18000e130
   18000e118:	8b 4a 0c             	mov    0xc(%rdx),%ecx
   18000e11b:	4c 3b c1             	cmp    %rcx,%r8
   18000e11e:	72 0a                	jb     0x18000e12a
   18000e120:	8b 42 08             	mov    0x8(%rdx),%eax
   18000e123:	03 c1                	add    %ecx,%eax
   18000e125:	4c 3b c0             	cmp    %rax,%r8
   18000e128:	72 08                	jb     0x18000e132
   18000e12a:	48 83 c2 28          	add    $0x28,%rdx
   18000e12e:	eb df                	jmp    0x18000e10f
   18000e130:	33 d2                	xor    %edx,%edx
   18000e132:	48 85 d2             	test   %rdx,%rdx
   18000e135:	75 04                	jne    0x18000e13b
   18000e137:	32 c0                	xor    %al,%al
   18000e139:	eb 14                	jmp    0x18000e14f
   18000e13b:	83 7a 24 00          	cmpl   $0x0,0x24(%rdx)
   18000e13f:	7d 04                	jge    0x18000e145
   18000e141:	32 c0                	xor    %al,%al
   18000e143:	eb 0a                	jmp    0x18000e14f
   18000e145:	b0 01                	mov    $0x1,%al
   18000e147:	eb 06                	jmp    0x18000e14f
   18000e149:	32 c0                	xor    %al,%al
   18000e14b:	eb 02                	jmp    0x18000e14f
   18000e14d:	32 c0                	xor    %al,%al
   18000e14f:	48 83 c4 18          	add    $0x18,%rsp
   18000e153:	c3                   	ret
   18000e154:	40 53                	rex push %rbx
   18000e156:	48 83 ec 20          	sub    $0x20,%rsp
   18000e15a:	8a d9                	mov    %cl,%bl
   18000e15c:	e8 cf 03 00 00       	call   0x18000e530
   18000e161:	33 d2                	xor    %edx,%edx
   18000e163:	85 c0                	test   %eax,%eax
   18000e165:	74 0b                	je     0x18000e172
   18000e167:	84 db                	test   %bl,%bl
   18000e169:	75 07                	jne    0x18000e172
   18000e16b:	48 87 15 86 6b 00 00 	xchg   %rdx,0x6b86(%rip)        # 0x180014cf8
   18000e172:	48 83 c4 20          	add    $0x20,%rsp
   18000e176:	5b                   	pop    %rbx
   18000e177:	c3                   	ret
   18000e178:	40 53                	rex push %rbx
   18000e17a:	48 83 ec 20          	sub    $0x20,%rsp
   18000e17e:	80 3d 7b 6b 00 00 00 	cmpb   $0x0,0x6b7b(%rip)        # 0x180014d00
   18000e185:	8a d9                	mov    %cl,%bl
   18000e187:	74 04                	je     0x18000e18d
   18000e189:	84 d2                	test   %dl,%dl
   18000e18b:	75 0c                	jne    0x18000e199
   18000e18d:	e8 22 04 00 00       	call   0x18000e5b4
   18000e192:	8a cb                	mov    %bl,%cl
   18000e194:	e8 1b 04 00 00       	call   0x18000e5b4
   18000e199:	b0 01                	mov    $0x1,%al
   18000e19b:	48 83 c4 20          	add    $0x20,%rsp
   18000e19f:	5b                   	pop    %rbx
   18000e1a0:	c3                   	ret
   18000e1a1:	cc                   	int3
   18000e1a2:	cc                   	int3
   18000e1a3:	cc                   	int3
   18000e1a4:	48 8d 05 6d 6d 00 00 	lea    0x6d6d(%rip),%rax        # 0x180014f18
   18000e1ab:	c3                   	ret
   18000e1ac:	83 25 85 6b 00 00 00 	andl   $0x0,0x6b85(%rip)        # 0x180014d38
   18000e1b3:	c3                   	ret
   18000e1b4:	48 89 5c 24 08       	mov    %rbx,0x8(%rsp)
   18000e1b9:	55                   	push   %rbp
   18000e1ba:	48 8d ac 24 40 fb ff 	lea    -0x4c0(%rsp),%rbp
   18000e1c1:	ff 
   18000e1c2:	48 81 ec c0 05 00 00 	sub    $0x5c0,%rsp
   18000e1c9:	8b d9                	mov    %ecx,%ebx
   18000e1cb:	b9 17 00 00 00       	mov    $0x17,%ecx
   18000e1d0:	ff 15 82 0e 00 00    	call   *0xe82(%rip)        # 0x18000f058
   18000e1d6:	85 c0                	test   %eax,%eax
   18000e1d8:	74 04                	je     0x18000e1de
   18000e1da:	8b cb                	mov    %ebx,%ecx
   18000e1dc:	cd 29                	int    $0x29
   18000e1de:	b9 03 00 00 00       	mov    $0x3,%ecx
   18000e1e3:	e8 c4 ff ff ff       	call   0x18000e1ac
   18000e1e8:	33 d2                	xor    %edx,%edx
   18000e1ea:	48 8d 4d f0          	lea    -0x10(%rbp),%rcx
   18000e1ee:	41 b8 d0 04 00 00    	mov    $0x4d0,%r8d
   18000e1f4:	e8 53 03 00 00       	call   0x18000e54c
   18000e1f9:	48 8d 4d f0          	lea    -0x10(%rbp),%rcx
   18000e1fd:	ff 15 1d 0e 00 00    	call   *0xe1d(%rip)        # 0x18000f020
   18000e203:	48 8b 9d e8 00 00 00 	mov    0xe8(%rbp),%rbx
   18000e20a:	48 8d 95 d8 04 00 00 	lea    0x4d8(%rbp),%rdx
   18000e211:	48 8b cb             	mov    %rbx,%rcx
   18000e214:	45 33 c0             	xor    %r8d,%r8d
   18000e217:	ff 15 0b 0e 00 00    	call   *0xe0b(%rip)        # 0x18000f028
   18000e21d:	48 85 c0             	test   %rax,%rax
   18000e220:	74 3c                	je     0x18000e25e
   18000e222:	48 83 64 24 38 00    	andq   $0x0,0x38(%rsp)
   18000e228:	48 8d 8d e0 04 00 00 	lea    0x4e0(%rbp),%rcx
   18000e22f:	48 8b 95 d8 04 00 00 	mov    0x4d8(%rbp),%rdx
   18000e236:	4c 8b c8             	mov    %rax,%r9
   18000e239:	48 89 4c 24 30       	mov    %rcx,0x30(%rsp)
   18000e23e:	4c 8b c3             	mov    %rbx,%r8
   18000e241:	48 8d 8d e8 04 00 00 	lea    0x4e8(%rbp),%rcx
   18000e248:	48 89 4c 24 28       	mov    %rcx,0x28(%rsp)
   18000e24d:	48 8d 4d f0          	lea    -0x10(%rbp),%rcx
   18000e251:	48 89 4c 24 20       	mov    %rcx,0x20(%rsp)
   18000e256:	33 c9                	xor    %ecx,%ecx
   18000e258:	ff 15 d2 0d 00 00    	call   *0xdd2(%rip)        # 0x18000f030
   18000e25e:	48 8b 85 c8 04 00 00 	mov    0x4c8(%rbp),%rax
   18000e265:	48 8d 4c 24 50       	lea    0x50(%rsp),%rcx
   18000e26a:	48 89 85 e8 00 00 00 	mov    %rax,0xe8(%rbp)
   18000e271:	33 d2                	xor    %edx,%edx
   18000e273:	48 8d 85 c8 04 00 00 	lea    0x4c8(%rbp),%rax
   18000e27a:	41 b8 98 00 00 00    	mov    $0x98,%r8d
   18000e280:	48 83 c0 08          	add    $0x8,%rax
   18000e284:	48 89 85 88 00 00 00 	mov    %rax,0x88(%rbp)
   18000e28b:	e8 bc 02 00 00       	call   0x18000e54c
   18000e290:	48 8b 85 c8 04 00 00 	mov    0x4c8(%rbp),%rax
   18000e297:	48 89 44 24 60       	mov    %rax,0x60(%rsp)
   18000e29c:	c7 44 24 50 15 00 00 	movl   $0x40000015,0x50(%rsp)
   18000e2a3:	40 
   18000e2a4:	c7 44 24 54 01 00 00 	movl   $0x1,0x54(%rsp)
   18000e2ab:	00 
   18000e2ac:	ff 15 de 0d 00 00    	call   *0xdde(%rip)        # 0x18000f090
   18000e2b2:	83 f8 01             	cmp    $0x1,%eax
   18000e2b5:	48 8d 44 24 50       	lea    0x50(%rsp),%rax
   18000e2ba:	48 89 44 24 40       	mov    %rax,0x40(%rsp)
   18000e2bf:	48 8d 45 f0          	lea    -0x10(%rbp),%rax
   18000e2c3:	0f 94 c3             	sete   %bl
   18000e2c6:	48 89 44 24 48       	mov    %rax,0x48(%rsp)
   18000e2cb:	33 c9                	xor    %ecx,%ecx
   18000e2cd:	ff 15 6d 0d 00 00    	call   *0xd6d(%rip)        # 0x18000f040
   18000e2d3:	48 8d 4c 24 40       	lea    0x40(%rsp),%rcx
   18000e2d8:	ff 15 5a 0d 00 00    	call   *0xd5a(%rip)        # 0x18000f038
   18000e2de:	85 c0                	test   %eax,%eax
   18000e2e0:	75 0c                	jne    0x18000e2ee
   18000e2e2:	84 db                	test   %bl,%bl
   18000e2e4:	75 08                	jne    0x18000e2ee
   18000e2e6:	8d 48 03             	lea    0x3(%rax),%ecx
   18000e2e9:	e8 be fe ff ff       	call   0x18000e1ac
   18000e2ee:	48 8b 9c 24 d0 05 00 	mov    0x5d0(%rsp),%rbx
   18000e2f5:	00 
   18000e2f6:	48 81 c4 c0 05 00 00 	add    $0x5c0,%rsp
   18000e2fd:	5d                   	pop    %rbp
   18000e2fe:	c3                   	ret
   18000e2ff:	cc                   	int3
   18000e300:	48 89 5c 24 08       	mov    %rbx,0x8(%rsp)
   18000e305:	57                   	push   %rdi
   18000e306:	48 83 ec 20          	sub    $0x20,%rsp
   18000e30a:	48 8d 1d ef 29 00 00 	lea    0x29ef(%rip),%rbx        # 0x180010d00
   18000e311:	48 8d 3d e8 29 00 00 	lea    0x29e8(%rip),%rdi        # 0x180010d00
   18000e318:	eb 12                	jmp    0x18000e32c
   18000e31a:	48 8b 03             	mov    (%rbx),%rax
   18000e31d:	48 85 c0             	test   %rax,%rax
   18000e320:	74 06                	je     0x18000e328
   18000e322:	ff 15 50 11 00 00    	call   *0x1150(%rip)        # 0x18000f478
   18000e328:	48 83 c3 08          	add    $0x8,%rbx
   18000e32c:	48 3b df             	cmp    %rdi,%rbx
   18000e32f:	72 e9                	jb     0x18000e31a
   18000e331:	48 8b 5c 24 30       	mov    0x30(%rsp),%rbx
   18000e336:	48 83 c4 20          	add    $0x20,%rsp
   18000e33a:	5f                   	pop    %rdi
   18000e33b:	c3                   	ret
   18000e33c:	48 89 5c 24 08       	mov    %rbx,0x8(%rsp)
   18000e341:	57                   	push   %rdi
   18000e342:	48 83 ec 20          	sub    $0x20,%rsp
   18000e346:	48 8d 1d c3 29 00 00 	lea    0x29c3(%rip),%rbx        # 0x180010d10
   18000e34d:	48 8d 3d bc 29 00 00 	lea    0x29bc(%rip),%rdi        # 0x180010d10
   18000e354:	eb 12                	jmp    0x18000e368
   18000e356:	48 8b 03             	mov    (%rbx),%rax
   18000e359:	48 85 c0             	test   %rax,%rax
   18000e35c:	74 06                	je     0x18000e364
   18000e35e:	ff 15 14 11 00 00    	call   *0x1114(%rip)        # 0x18000f478
   18000e364:	48 83 c3 08          	add    $0x8,%rbx
   18000e368:	48 3b df             	cmp    %rdi,%rbx
   18000e36b:	72 e9                	jb     0x18000e356
   18000e36d:	48 8b 5c 24 30       	mov    0x30(%rsp),%rbx
   18000e372:	48 83 c4 20          	add    $0x20,%rsp
   18000e376:	5f                   	pop    %rdi
   18000e377:	c3                   	ret
   18000e378:	c2 00 00             	ret    $0x0
   18000e37b:	cc                   	int3
   18000e37c:	48 89 5c 24 10       	mov    %rbx,0x10(%rsp)
   18000e381:	48 89 74 24 18       	mov    %rsi,0x18(%rsp)
   18000e386:	57                   	push   %rdi
   18000e387:	48 83 ec 10          	sub    $0x10,%rsp
   18000e38b:	33 c0                	xor    %eax,%eax
   18000e38d:	33 c9                	xor    %ecx,%ecx
   18000e38f:	0f a2                	cpuid
   18000e391:	44 8b c1             	mov    %ecx,%r8d
   18000e394:	45 33 db             	xor    %r11d,%r11d
   18000e397:	44 8b d2             	mov    %edx,%r10d
   18000e39a:	41 81 f0 6e 74 65 6c 	xor    $0x6c65746e,%r8d
   18000e3a1:	41 81 f2 69 6e 65 49 	xor    $0x49656e69,%r10d
   18000e3a8:	44 8b cb             	mov    %ebx,%r9d
   18000e3ab:	8b f0                	mov    %eax,%esi
   18000e3ad:	33 c9                	xor    %ecx,%ecx
   18000e3af:	41 8d 43 01          	lea    0x1(%r11),%eax
   18000e3b3:	45 0b d0             	or     %r8d,%r10d
   18000e3b6:	0f a2                	cpuid
   18000e3b8:	41 81 f1 47 65 6e 75 	xor    $0x756e6547,%r9d
   18000e3bf:	89 04 24             	mov    %eax,(%rsp)
   18000e3c2:	45 0b d1             	or     %r9d,%r10d
   18000e3c5:	89 5c 24 04          	mov    %ebx,0x4(%rsp)
   18000e3c9:	8b f9                	mov    %ecx,%edi
   18000e3cb:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   18000e3cf:	89 54 24 0c          	mov    %edx,0xc(%rsp)
   18000e3d3:	75 5b                	jne    0x18000e430
   18000e3d5:	48 83 0d 3b 62 00 00 	orq    $0xffffffffffffffff,0x623b(%rip)        # 0x180014618
   18000e3dc:	ff 
   18000e3dd:	25 f0 3f ff 0f       	and    $0xfff3ff0,%eax
   18000e3e2:	48 c7 05 23 62 00 00 	movq   $0x8000,0x6223(%rip)        # 0x180014610
   18000e3e9:	00 80 00 00 
   18000e3ed:	3d c0 06 01 00       	cmp    $0x106c0,%eax
   18000e3f2:	74 28                	je     0x18000e41c
   18000e3f4:	3d 60 06 02 00       	cmp    $0x20660,%eax
   18000e3f9:	74 21                	je     0x18000e41c
   18000e3fb:	3d 70 06 02 00       	cmp    $0x20670,%eax
   18000e400:	74 1a                	je     0x18000e41c
   18000e402:	05 b0 f9 fc ff       	add    $0xfffcf9b0,%eax
   18000e407:	83 f8 20             	cmp    $0x20,%eax
   18000e40a:	77 24                	ja     0x18000e430
   18000e40c:	48 b9 01 00 01 00 01 	movabs $0x100010001,%rcx
   18000e413:	00 00 00 
   18000e416:	48 0f a3 c1          	bt     %rax,%rcx
   18000e41a:	73 14                	jae    0x18000e430
   18000e41c:	44 8b 05 19 69 00 00 	mov    0x6919(%rip),%r8d        # 0x180014d3c
   18000e423:	41 83 c8 01          	or     $0x1,%r8d
   18000e427:	44 89 05 0e 69 00 00 	mov    %r8d,0x690e(%rip)        # 0x180014d3c
   18000e42e:	eb 07                	jmp    0x18000e437
   18000e430:	44 8b 05 05 69 00 00 	mov    0x6905(%rip),%r8d        # 0x180014d3c
   18000e437:	b8 07 00 00 00       	mov    $0x7,%eax
   18000e43c:	44 8d 48 fb          	lea    -0x5(%rax),%r9d
   18000e440:	3b f0                	cmp    %eax,%esi
   18000e442:	7c 26                	jl     0x18000e46a
   18000e444:	33 c9                	xor    %ecx,%ecx
   18000e446:	0f a2                	cpuid
   18000e448:	89 04 24             	mov    %eax,(%rsp)
   18000e44b:	44 8b db             	mov    %ebx,%r11d
   18000e44e:	89 5c 24 04          	mov    %ebx,0x4(%rsp)
   18000e452:	89 4c 24 08          	mov    %ecx,0x8(%rsp)
   18000e456:	89 54 24 0c          	mov    %edx,0xc(%rsp)
   18000e45a:	0f ba e3 09          	bt     $0x9,%ebx
   18000e45e:	73 0a                	jae    0x18000e46a
   18000e460:	45 0b c1             	or     %r9d,%r8d
   18000e463:	44 89 05 d2 68 00 00 	mov    %r8d,0x68d2(%rip)        # 0x180014d3c
   18000e46a:	c7 05 94 61 00 00 01 	movl   $0x1,0x6194(%rip)        # 0x180014608
   18000e471:	00 00 00 
   18000e474:	44 89 0d 91 61 00 00 	mov    %r9d,0x6191(%rip)        # 0x18001460c
   18000e47b:	0f ba e7 14          	bt     $0x14,%edi
   18000e47f:	0f 83 91 00 00 00    	jae    0x18000e516
   18000e485:	44 89 0d 7c 61 00 00 	mov    %r9d,0x617c(%rip)        # 0x180014608
   18000e48c:	bb 06 00 00 00       	mov    $0x6,%ebx
   18000e491:	89 1d 75 61 00 00    	mov    %ebx,0x6175(%rip)        # 0x18001460c
   18000e497:	0f ba e7 1b          	bt     $0x1b,%edi
   18000e49b:	73 79                	jae    0x18000e516
   18000e49d:	0f ba e7 1c          	bt     $0x1c,%edi
   18000e4a1:	73 73                	jae    0x18000e516
   18000e4a3:	33 c9                	xor    %ecx,%ecx
   18000e4a5:	0f 01 d0             	xgetbv
   18000e4a8:	48 c1 e2 20          	shl    $0x20,%rdx
   18000e4ac:	48 0b d0             	or     %rax,%rdx
   18000e4af:	48 89 54 24 20       	mov    %rdx,0x20(%rsp)
   18000e4b4:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000e4b9:	22 c3                	and    %bl,%al
   18000e4bb:	3a c3                	cmp    %bl,%al
   18000e4bd:	75 57                	jne    0x18000e516
   18000e4bf:	8b 05 47 61 00 00    	mov    0x6147(%rip),%eax        # 0x18001460c
   18000e4c5:	83 c8 08             	or     $0x8,%eax
   18000e4c8:	c7 05 36 61 00 00 03 	movl   $0x3,0x6136(%rip)        # 0x180014608
   18000e4cf:	00 00 00 
   18000e4d2:	89 05 34 61 00 00    	mov    %eax,0x6134(%rip)        # 0x18001460c
   18000e4d8:	41 f6 c3 20          	test   $0x20,%r11b
   18000e4dc:	74 38                	je     0x18000e516
   18000e4de:	83 c8 20             	or     $0x20,%eax
   18000e4e1:	c7 05 1d 61 00 00 05 	movl   $0x5,0x611d(%rip)        # 0x180014608
   18000e4e8:	00 00 00 
   18000e4eb:	89 05 1b 61 00 00    	mov    %eax,0x611b(%rip)        # 0x18001460c
   18000e4f1:	b8 00 00 03 d0       	mov    $0xd0030000,%eax
   18000e4f6:	44 23 d8             	and    %eax,%r11d
   18000e4f9:	44 3b d8             	cmp    %eax,%r11d
   18000e4fc:	75 18                	jne    0x18000e516
   18000e4fe:	48 8b 44 24 20       	mov    0x20(%rsp),%rax
   18000e503:	24 e0                	and    $0xe0,%al
   18000e505:	3c e0                	cmp    $0xe0,%al
   18000e507:	75 0d                	jne    0x18000e516
   18000e509:	83 0d fc 60 00 00 40 	orl    $0x40,0x60fc(%rip)        # 0x18001460c
   18000e510:	89 1d f2 60 00 00    	mov    %ebx,0x60f2(%rip)        # 0x180014608
   18000e516:	48 8b 5c 24 28       	mov    0x28(%rsp),%rbx
   18000e51b:	33 c0                	xor    %eax,%eax
   18000e51d:	48 8b 74 24 30       	mov    0x30(%rsp),%rsi
   18000e522:	48 83 c4 10          	add    $0x10,%rsp
   18000e526:	5f                   	pop    %rdi
   18000e527:	c3                   	ret
   18000e528:	b8 01 00 00 00       	mov    $0x1,%eax
   18000e52d:	c3                   	ret
   18000e52e:	cc                   	int3
   18000e52f:	cc                   	int3
   18000e530:	33 c0                	xor    %eax,%eax
   18000e532:	39 05 e8 60 00 00    	cmp    %eax,0x60e8(%rip)        # 0x180014620
   18000e538:	0f 95 c0             	setne  %al
   18000e53b:	c3                   	ret
   18000e53c:	cc                   	int3
   18000e53d:	cc                   	int3
   18000e53e:	cc                   	int3
   18000e53f:	cc                   	int3
   18000e540:	ff 25 7a 0b 00 00    	jmp    *0xb7a(%rip)        # 0x18000f0c0
   18000e546:	ff 25 6c 0b 00 00    	jmp    *0xb6c(%rip)        # 0x18000f0b8
   18000e54c:	ff 25 5e 0b 00 00    	jmp    *0xb5e(%rip)        # 0x18000f0b0
   18000e552:	ff 25 50 0b 00 00    	jmp    *0xb50(%rip)        # 0x18000f0a8
   18000e558:	ff 25 42 0b 00 00    	jmp    *0xb42(%rip)        # 0x18000f0a0
   18000e55e:	ff 25 64 0b 00 00    	jmp    *0xb64(%rip)        # 0x18000f0c8
   18000e564:	ff 25 66 0b 00 00    	jmp    *0xb66(%rip)        # 0x18000f0d0
   18000e56a:	ff 25 a8 0c 00 00    	jmp    *0xca8(%rip)        # 0x18000f218
   18000e570:	ff 25 9a 0c 00 00    	jmp    *0xc9a(%rip)        # 0x18000f210
   18000e576:	ff 25 8c 0c 00 00    	jmp    *0xc8c(%rip)        # 0x18000f208
   18000e57c:	ff 25 7e 0c 00 00    	jmp    *0xc7e(%rip)        # 0x18000f200
   18000e582:	ff 25 18 0c 00 00    	jmp    *0xc18(%rip)        # 0x18000f1a0
   18000e588:	ff 25 0a 0c 00 00    	jmp    *0xc0a(%rip)        # 0x18000f198
   18000e58e:	ff 25 fc 0b 00 00    	jmp    *0xbfc(%rip)        # 0x18000f190
   18000e594:	ff 25 ee 0b 00 00    	jmp    *0xbee(%rip)        # 0x18000f188
   18000e59a:	ff 25 18 0c 00 00    	jmp    *0xc18(%rip)        # 0x18000f1b8
   18000e5a0:	ff 25 da 0b 00 00    	jmp    *0xbda(%rip)        # 0x18000f180
   18000e5a6:	ff 25 04 0c 00 00    	jmp    *0xc04(%rip)        # 0x18000f1b0
   18000e5ac:	ff 25 f6 0b 00 00    	jmp    *0xbf6(%rip)        # 0x18000f1a8
   18000e5b2:	cc                   	int3
   18000e5b3:	cc                   	int3
   18000e5b4:	b0 01                	mov    $0x1,%al
   18000e5b6:	c3                   	ret
   18000e5b7:	cc                   	int3
   18000e5b8:	33 c0                	xor    %eax,%eax
   18000e5ba:	c3                   	ret
   18000e5bb:	cc                   	int3
   18000e5bc:	cc                   	int3
   18000e5bd:	cc                   	int3
   18000e5be:	cc                   	int3
   18000e5bf:	cc                   	int3
   18000e5c0:	cc                   	int3
   18000e5c1:	cc                   	int3
   18000e5c2:	cc                   	int3
   18000e5c3:	cc                   	int3
   18000e5c4:	cc                   	int3
   18000e5c5:	cc                   	int3
   18000e5c6:	66 66 0f 1f 84 00 00 	data16 nopw 0x0(%rax,%rax,1)
   18000e5cd:	00 00 00 
   18000e5d0:	ff e0                	jmp    *%rax
   18000e5d2:	cc                   	int3
   18000e5d3:	cc                   	int3
   18000e5d4:	cc                   	int3
   18000e5d5:	cc                   	int3
   18000e5d6:	cc                   	int3
   18000e5d7:	cc                   	int3
   18000e5d8:	cc                   	int3
   18000e5d9:	cc                   	int3
   18000e5da:	cc                   	int3
   18000e5db:	cc                   	int3
   18000e5dc:	cc                   	int3
   18000e5dd:	cc                   	int3
   18000e5de:	cc                   	int3
   18000e5df:	cc                   	int3
   18000e5e0:	cc                   	int3
   18000e5e1:	cc                   	int3
   18000e5e2:	cc                   	int3
   18000e5e3:	cc                   	int3
   18000e5e4:	cc                   	int3
   18000e5e5:	cc                   	int3
   18000e5e6:	66 66 0f 1f 84 00 00 	data16 nopw 0x0(%rax,%rax,1)
   18000e5ed:	00 00 00 
   18000e5f0:	ff 25 82 0e 00 00    	jmp    *0xe82(%rip)        # 0x18000f478
   18000e5f6:	40 55                	rex push %rbp
   18000e5f8:	48 83 ec 20          	sub    $0x20,%rsp
   18000e5fc:	48 8b ea             	mov    %rdx,%rbp
   18000e5ff:	8a 4d 40             	mov    0x40(%rbp),%cl
   18000e602:	48 83 c4 20          	add    $0x20,%rsp
   18000e606:	5d                   	pop    %rbp
   18000e607:	e9 48 fb ff ff       	jmp    0x18000e154
   18000e60c:	cc                   	int3
   18000e60d:	40 55                	rex push %rbp
   18000e60f:	48 83 ec 20          	sub    $0x20,%rsp
   18000e613:	48 8b ea             	mov    %rdx,%rbp
   18000e616:	8a 4d 20             	mov    0x20(%rbp),%cl
   18000e619:	e8 36 fb ff ff       	call   0x18000e154
   18000e61e:	90                   	nop
   18000e61f:	48 83 c4 20          	add    $0x20,%rsp
   18000e623:	5d                   	pop    %rbp
   18000e624:	c3                   	ret
   18000e625:	cc                   	int3
   18000e626:	40 55                	rex push %rbp
   18000e628:	48 83 ec 20          	sub    $0x20,%rsp
   18000e62c:	48 8b ea             	mov    %rdx,%rbp
   18000e62f:	48 83 c4 20          	add    $0x20,%rsp
   18000e633:	5d                   	pop    %rbp
   18000e634:	e9 97 f9 ff ff       	jmp    0x18000dfd0
   18000e639:	cc                   	int3
   18000e63a:	40 55                	rex push %rbp
   18000e63c:	48 83 ec 30          	sub    $0x30,%rsp
   18000e640:	48 8b ea             	mov    %rdx,%rbp
   18000e643:	48 8b 01             	mov    (%rcx),%rax
   18000e646:	8b 10                	mov    (%rax),%edx
   18000e648:	48 89 4c 24 28       	mov    %rcx,0x28(%rsp)
   18000e64d:	89 54 24 20          	mov    %edx,0x20(%rsp)
   18000e651:	4c 8d 0d b8 f3 ff ff 	lea    -0xc48(%rip),%r9        # 0x18000da10
   18000e658:	4c 8b 45 70          	mov    0x70(%rbp),%r8
   18000e65c:	8b 55 68             	mov    0x68(%rbp),%edx
   18000e65f:	48 8b 4d 60          	mov    0x60(%rbp),%rcx
   18000e663:	e8 d8 f8 ff ff       	call   0x18000df40
   18000e668:	90                   	nop
   18000e669:	48 83 c4 30          	add    $0x30,%rsp
   18000e66d:	5d                   	pop    %rbp
   18000e66e:	c3                   	ret
   18000e66f:	cc                   	int3
   18000e670:	40 55                	rex push %rbp
   18000e672:	48 8b ea             	mov    %rdx,%rbp
   18000e675:	48 8b 01             	mov    (%rcx),%rax
   18000e678:	33 c9                	xor    %ecx,%ecx
   18000e67a:	81 38 05 00 00 c0    	cmpl   $0xc0000005,(%rax)
   18000e680:	0f 94 c1             	sete   %cl
   18000e683:	8b c1                	mov    %ecx,%eax
   18000e685:	5d                   	pop    %rbp
   18000e686:	c3                   	ret
   18000e687:	cc                   	int3
