6cd4813c <_lzss_decompress>:
6cd4813c:	55                   	push   %ebp
6cd4813d:	89 e5                	mov    %esp,%ebp
6cd4813f:	57                   	push   %edi
6cd48140:	56                   	push   %esi
6cd48141:	53                   	push   %ebx
6cd48142:	83 ec 30             	sub    $0x30,%esp
6cd48145:	8b 4d 08             	mov    0x8(%ebp),%ecx
6cd48148:	0f b6 01             	movzbl (%ecx),%eax
6cd4814b:	c1 e0 08             	shl    $0x8,%eax
6cd4814e:	89 45 d0             	mov    %eax,-0x30(%ebp)
6cd48151:	0f b6 51 01          	movzbl 0x1(%ecx),%edx
6cd48155:	0f b6 41 02          	movzbl 0x2(%ecx),%eax
6cd48159:	c1 e0 08             	shl    $0x8,%eax
6cd4815c:	0f b6 59 03          	movzbl 0x3(%ecx),%ebx
6cd48160:	09 d8                	or     %ebx,%eax
6cd48162:	89 c3                	mov    %eax,%ebx
6cd48164:	c1 e3 10             	shl    $0x10,%ebx
6cd48167:	89 5d e8             	mov    %ebx,-0x18(%ebp)
6cd4816a:	09 55 d0             	or     %edx,-0x30(%ebp)
6cd4816d:	c1 65 d0 10          	shll   $0x10,-0x30(%ebp)
6cd48171:	09 45 d0             	or     %eax,-0x30(%ebp)
6cd48174:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
6cd4817b:	b8 04 00 00 00       	mov    $0x4,%eax
6cd48180:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
6cd48187:	8b 5d ec             	mov    -0x14(%ebp),%ebx
6cd4818a:	66 90                	xchg   %ax,%ax
6cd4818c:	39 5d d0             	cmp    %ebx,-0x30(%ebp)
6cd4818f:	0f 86 c1 00 00 00    	jbe    6cd48256 <_lzss_decompress+0x11a>
6cd48195:	0f b7 55 e8          	movzwl -0x18(%ebp),%edx
6cd48199:	8b 5d dc             	mov    -0x24(%ebp),%ebx
6cd4819c:	85 db                	test   %ebx,%ebx
6cd4819e:	0f 84 bc 00 00 00    	je     6cd48260 <_lzss_decompress+0x124>
6cd481a4:	8b 5d dc             	mov    -0x24(%ebp),%ebx
6cd481a7:	4b                   	dec    %ebx
6cd481a8:	d1 e2                	shl    %edx
6cd481aa:	89 d6                	mov    %edx,%esi
6cd481ac:	c1 ee 10             	shr    $0x10,%esi
6cd481af:	0f 85 d2 00 00 00    	jne    6cd48287 <_lzss_decompress+0x14b>
6cd481b5:	81 e2 ff ff 00 00    	and    $0xffff,%edx
6cd481bb:	85 db                	test   %ebx,%ebx
6cd481bd:	0f 85 9d 02 00 00    	jne    6cd48460 <_lzss_decompress+0x324>
6cd481c3:	8d 70 01             	lea    0x1(%eax),%esi
6cd481c6:	0f b6 1c 01          	movzbl (%ecx,%eax,1),%ebx
6cd481ca:	c1 e3 08             	shl    $0x8,%ebx
6cd481cd:	83 c0 02             	add    $0x2,%eax
6cd481d0:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd481d4:	09 f3                	or     %esi,%ebx
6cd481d6:	09 d3                	or     %edx,%ebx
6cd481d8:	8d 34 9d 00 00 00 00 	lea    0x0(,%ebx,4),%esi
6cd481df:	ba 0e 00 00 00       	mov    $0xe,%edx
6cd481e4:	8d 1c 36             	lea    (%esi,%esi,1),%ebx
6cd481e7:	89 d6                	mov    %edx,%esi
6cd481e9:	4e                   	dec    %esi
6cd481ea:	0f 85 9d 02 00 00    	jne    6cd4848d <_lzss_decompress+0x351>
6cd481f0:	8d 70 01             	lea    0x1(%eax),%esi
6cd481f3:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd481f7:	c1 e2 08             	shl    $0x8,%edx
6cd481fa:	83 c0 02             	add    $0x2,%eax
6cd481fd:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd48201:	09 f2                	or     %esi,%edx
6cd48203:	09 da                	or     %ebx,%edx
6cd48205:	8d 1c 95 00 00 00 00 	lea    0x0(,%edx,4),%ebx
6cd4820c:	be 0e 00 00 00       	mov    $0xe,%esi
6cd48211:	d1 e3                	shl    %ebx
6cd48213:	4e                   	dec    %esi
6cd48214:	0f 85 9d 02 00 00    	jne    6cd484b7 <_lzss_decompress+0x37b>
6cd4821a:	8d 70 01             	lea    0x1(%eax),%esi
6cd4821d:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd48221:	c1 e2 08             	shl    $0x8,%edx
6cd48224:	83 c0 02             	add    $0x2,%eax
6cd48227:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd4822b:	09 f2                	or     %esi,%edx
6cd4822d:	09 da                	or     %ebx,%edx
6cd4822f:	d1 e2                	shl    %edx
6cd48231:	c7 45 dc 0e 00 00 00 	movl   $0xe,-0x24(%ebp)
6cd48238:	d1 e2                	shl    %edx
6cd4823a:	89 55 e8             	mov    %edx,-0x18(%ebp)
6cd4823d:	c1 ea 10             	shr    $0x10,%edx
6cd48240:	8b 75 0c             	mov    0xc(%ebp),%esi
6cd48243:	8b 5d ec             	mov    -0x14(%ebp),%ebx
6cd48246:	88 14 1e             	mov    %dl,(%esi,%ebx,1)
6cd48249:	43                   	inc    %ebx
6cd4824a:	89 5d ec             	mov    %ebx,-0x14(%ebp)
6cd4824d:	39 5d d0             	cmp    %ebx,-0x30(%ebp)
6cd48250:	0f 87 3f ff ff ff    	ja     6cd48195 <_lzss_decompress+0x59>
6cd48256:	31 c0                	xor    %eax,%eax
6cd48258:	83 c4 30             	add    $0x30,%esp
6cd4825b:	5b                   	pop    %ebx
6cd4825c:	5e                   	pop    %esi
6cd4825d:	5f                   	pop    %edi
6cd4825e:	c9                   	leave
6cd4825f:	c3                   	ret
6cd48260:	8d 70 01             	lea    0x1(%eax),%esi
6cd48263:	0f b6 1c 01          	movzbl (%ecx,%eax,1),%ebx
6cd48267:	c1 e3 08             	shl    $0x8,%ebx
6cd4826a:	83 c0 02             	add    $0x2,%eax
6cd4826d:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd48271:	09 f3                	or     %esi,%ebx
6cd48273:	09 da                	or     %ebx,%edx
6cd48275:	bb 0f 00 00 00       	mov    $0xf,%ebx
6cd4827a:	d1 e2                	shl    %edx
6cd4827c:	89 d6                	mov    %edx,%esi
6cd4827e:	c1 ee 10             	shr    $0x10,%esi
6cd48281:	0f 84 2e ff ff ff    	je     6cd481b5 <_lzss_decompress+0x79>
6cd48287:	81 e2 ff ff 00 00    	and    $0xffff,%edx
6cd4828d:	85 db                	test   %ebx,%ebx
6cd4828f:	0f 85 4f 02 00 00    	jne    6cd484e4 <_lzss_decompress+0x3a8>
6cd48295:	8d 70 01             	lea    0x1(%eax),%esi
6cd48298:	0f b6 1c 01          	movzbl (%ecx,%eax,1),%ebx
6cd4829c:	c1 e3 08             	shl    $0x8,%ebx
6cd4829f:	83 c0 02             	add    $0x2,%eax
6cd482a2:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd482a6:	09 f3                	or     %esi,%ebx
6cd482a8:	09 d3                	or     %edx,%ebx
6cd482aa:	8d 34 9d 00 00 00 00 	lea    0x0(,%ebx,4),%esi
6cd482b1:	ba 0e 00 00 00       	mov    $0xe,%edx
6cd482b6:	8d 1c 36             	lea    (%esi,%esi,1),%ebx
6cd482b9:	89 d6                	mov    %edx,%esi
6cd482bb:	4e                   	dec    %esi
6cd482bc:	0f 85 4f 02 00 00    	jne    6cd48511 <_lzss_decompress+0x3d5>
6cd482c2:	8d 70 01             	lea    0x1(%eax),%esi
6cd482c5:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd482c9:	c1 e2 08             	shl    $0x8,%edx
6cd482cc:	83 c0 02             	add    $0x2,%eax
6cd482cf:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd482d3:	09 f2                	or     %esi,%edx
6cd482d5:	09 da                	or     %ebx,%edx
6cd482d7:	8d 1c 95 00 00 00 00 	lea    0x0(,%edx,4),%ebx
6cd482de:	be 0e 00 00 00       	mov    $0xe,%esi
6cd482e3:	d1 e3                	shl    %ebx
6cd482e5:	4e                   	dec    %esi
6cd482e6:	0f 85 4f 02 00 00    	jne    6cd4853b <_lzss_decompress+0x3ff>
6cd482ec:	8d 70 01             	lea    0x1(%eax),%esi
6cd482ef:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd482f3:	c1 e2 08             	shl    $0x8,%edx
6cd482f6:	83 c0 02             	add    $0x2,%eax
6cd482f9:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd482fd:	09 f2                	or     %esi,%edx
6cd482ff:	09 da                	or     %ebx,%edx
6cd48301:	8d 1c 95 00 00 00 00 	lea    0x0(,%edx,4),%ebx
6cd48308:	be 0e 00 00 00       	mov    $0xe,%esi
6cd4830d:	d1 e3                	shl    %ebx
6cd4830f:	4e                   	dec    %esi
6cd48310:	0f 85 4f 02 00 00    	jne    6cd48565 <_lzss_decompress+0x429>
6cd48316:	8d 70 01             	lea    0x1(%eax),%esi
6cd48319:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd4831d:	c1 e2 08             	shl    $0x8,%edx
6cd48320:	83 c0 02             	add    $0x2,%eax
6cd48323:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd48327:	09 f2                	or     %esi,%edx
6cd48329:	09 da                	or     %ebx,%edx
6cd4832b:	c1 e2 02             	shl    $0x2,%edx
6cd4832e:	bb 0e 00 00 00       	mov    $0xe,%ebx
6cd48333:	8d 34 12             	lea    (%edx,%edx,1),%esi
6cd48336:	4b                   	dec    %ebx
6cd48337:	0f 85 52 02 00 00    	jne    6cd4858f <_lzss_decompress+0x453>
6cd4833d:	8d 58 01             	lea    0x1(%eax),%ebx
6cd48340:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd48344:	c1 e2 08             	shl    $0x8,%edx
6cd48347:	83 c0 02             	add    $0x2,%eax
6cd4834a:	0f b6 1c 19          	movzbl (%ecx,%ebx,1),%ebx
6cd4834e:	09 da                	or     %ebx,%edx
6cd48350:	09 f2                	or     %esi,%edx
6cd48352:	d1 e2                	shl    %edx
6cd48354:	89 d7                	mov    %edx,%edi
6cd48356:	c1 ef 10             	shr    $0x10,%edi
6cd48359:	81 e2 ff ff 00 00    	and    $0xffff,%edx
6cd4835f:	8d 34 12             	lea    (%edx,%edx,1),%esi
6cd48362:	ba 0e 00 00 00       	mov    $0xe,%edx
6cd48367:	d1 e6                	shl    %esi
6cd48369:	89 d3                	mov    %edx,%ebx
6cd4836b:	4b                   	dec    %ebx
6cd4836c:	0f 85 54 02 00 00    	jne    6cd485c6 <_lzss_decompress+0x48a>
6cd48372:	8d 58 01             	lea    0x1(%eax),%ebx
6cd48375:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd48379:	c1 e2 08             	shl    $0x8,%edx
6cd4837c:	83 c0 02             	add    $0x2,%eax
6cd4837f:	0f b6 1c 19          	movzbl (%ecx,%ebx,1),%ebx
6cd48383:	09 da                	or     %ebx,%edx
6cd48385:	09 f2                	or     %esi,%edx
6cd48387:	d1 e2                	shl    %edx
6cd48389:	c7 45 dc 0e 00 00 00 	movl   $0xe,-0x24(%ebp)
6cd48390:	d1 e2                	shl    %edx
6cd48392:	89 55 e8             	mov    %edx,-0x18(%ebp)
6cd48395:	c1 ea 10             	shr    $0x10,%edx
6cd48398:	89 55 cc             	mov    %edx,-0x34(%ebp)
6cd4839b:	83 c2 03             	add    $0x3,%edx
6cd4839e:	89 55 d8             	mov    %edx,-0x28(%ebp)
6cd483a1:	8b 55 ec             	mov    -0x14(%ebp),%edx
6cd483a4:	83 ea 03             	sub    $0x3,%edx
6cd483a7:	29 fa                	sub    %edi,%edx
6cd483a9:	89 55 e0             	mov    %edx,-0x20(%ebp)
6cd483ac:	8b 5d ec             	mov    -0x14(%ebp),%ebx
6cd483af:	29 fb                	sub    %edi,%ebx
6cd483b1:	8b 7d 0c             	mov    0xc(%ebp),%edi
6cd483b4:	01 df                	add    %ebx,%edi
6cd483b6:	8d 77 fd             	lea    -0x3(%edi),%esi
6cd483b9:	89 75 c4             	mov    %esi,-0x3c(%ebp)
6cd483bc:	8b 75 0c             	mov    0xc(%ebp),%esi
6cd483bf:	03 75 ec             	add    -0x14(%ebp),%esi
6cd483c2:	8b 55 d8             	mov    -0x28(%ebp),%edx
6cd483c5:	c1 ea 02             	shr    $0x2,%edx
6cd483c8:	89 55 f0             	mov    %edx,-0x10(%ebp)
6cd483cb:	c1 e2 02             	shl    $0x2,%edx
6cd483ce:	89 55 e4             	mov    %edx,-0x1c(%ebp)
6cd483d1:	83 7d d8 09          	cmpl   $0x9,-0x28(%ebp)
6cd483d5:	0f 97 45 d7          	seta   -0x29(%ebp)
6cd483d9:	8b 55 c4             	mov    -0x3c(%ebp),%edx
6cd483dc:	09 f2                	or     %esi,%edx
6cd483de:	83 e2 03             	and    $0x3,%edx
6cd483e1:	0f 94 c2             	sete   %dl
6cd483e4:	20 55 d7             	and    %dl,-0x29(%ebp)
6cd483e7:	8d 57 01             	lea    0x1(%edi),%edx
6cd483ea:	39 d6                	cmp    %edx,%esi
6cd483ec:	0f 97 c2             	seta   %dl
6cd483ef:	8d 5e 04             	lea    0x4(%esi),%ebx
6cd483f2:	39 5d c4             	cmp    %ebx,-0x3c(%ebp)
6cd483f5:	0f 97 c3             	seta   %bl
6cd483f8:	09 da                	or     %ebx,%edx
6cd483fa:	84 55 d7             	test   %dl,-0x29(%ebp)
6cd483fd:	0f 84 30 03 00 00    	je     6cd48733 <_lzss_decompress+0x5f7>
6cd48403:	8b 55 e4             	mov    -0x1c(%ebp),%edx
6cd48406:	85 d2                	test   %edx,%edx
6cd48408:	0f 84 25 03 00 00    	je     6cd48733 <_lzss_decompress+0x5f7>
6cd4840e:	31 d2                	xor    %edx,%edx
6cd48410:	8b 5c 97 fd          	mov    -0x3(%edi,%edx,4),%ebx
6cd48414:	89 1c 96             	mov    %ebx,(%esi,%edx,4)
6cd48417:	42                   	inc    %edx
6cd48418:	3b 55 f0             	cmp    -0x10(%ebp),%edx
6cd4841b:	72 f3                	jb     6cd48410 <_lzss_decompress+0x2d4>
6cd4841d:	8b 75 e4             	mov    -0x1c(%ebp),%esi
6cd48420:	01 75 e0             	add    %esi,-0x20(%ebp)
6cd48423:	8b 55 d8             	mov    -0x28(%ebp),%edx
6cd48426:	29 f2                	sub    %esi,%edx
6cd48428:	8b 5d ec             	mov    -0x14(%ebp),%ebx
6cd4842b:	01 f3                	add    %esi,%ebx
6cd4842d:	39 75 d8             	cmp    %esi,-0x28(%ebp)
6cd48430:	74 19                	je     6cd4844b <_lzss_decompress+0x30f>
6cd48432:	8b 75 0c             	mov    0xc(%ebp),%esi
6cd48435:	03 75 e0             	add    -0x20(%ebp),%esi
6cd48438:	03 5d 0c             	add    0xc(%ebp),%ebx
6cd4843b:	89 c7                	mov    %eax,%edi
6cd4843d:	8d 76 00             	lea    0x0(%esi),%esi
6cd48440:	8a 06                	mov    (%esi),%al
6cd48442:	88 03                	mov    %al,(%ebx)
6cd48444:	46                   	inc    %esi
6cd48445:	43                   	inc    %ebx
6cd48446:	4a                   	dec    %edx
6cd48447:	75 f7                	jne    6cd48440 <_lzss_decompress+0x304>
6cd48449:	89 f8                	mov    %edi,%eax
6cd4844b:	8b 5d cc             	mov    -0x34(%ebp),%ebx
6cd4844e:	8b 55 ec             	mov    -0x14(%ebp),%edx
6cd48451:	8d 54 13 03          	lea    0x3(%ebx,%edx,1),%edx
6cd48455:	89 55 ec             	mov    %edx,-0x14(%ebp)
6cd48458:	89 d3                	mov    %edx,%ebx
6cd4845a:	e9 2d fd ff ff       	jmp    6cd4818c <_lzss_decompress+0x50>
6cd4845f:	90                   	nop
6cd48460:	8d 34 12             	lea    (%edx,%edx,1),%esi
6cd48463:	83 fb 01             	cmp    $0x1,%ebx
6cd48466:	0f 85 6a 02 00 00    	jne    6cd486d6 <_lzss_decompress+0x59a>
6cd4846c:	8d 58 01             	lea    0x1(%eax),%ebx
6cd4846f:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd48473:	c1 e2 08             	shl    $0x8,%edx
6cd48476:	83 c0 02             	add    $0x2,%eax
6cd48479:	0f b6 1c 19          	movzbl (%ecx,%ebx,1),%ebx
6cd4847d:	09 da                	or     %ebx,%edx
6cd4847f:	09 f2                	or     %esi,%edx
6cd48481:	8d 1c 95 00 00 00 00 	lea    0x0(,%edx,4),%ebx
6cd48488:	be 0e 00 00 00       	mov    $0xe,%esi
6cd4848d:	d1 e3                	shl    %ebx
6cd4848f:	4e                   	dec    %esi
6cd48490:	0f 85 6e 02 00 00    	jne    6cd48704 <_lzss_decompress+0x5c8>
6cd48496:	8d 70 01             	lea    0x1(%eax),%esi
6cd48499:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd4849d:	c1 e2 08             	shl    $0x8,%edx
6cd484a0:	83 c0 02             	add    $0x2,%eax
6cd484a3:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd484a7:	09 f2                	or     %esi,%edx
6cd484a9:	09 da                	or     %ebx,%edx
6cd484ab:	8d 1c 95 00 00 00 00 	lea    0x0(,%edx,4),%ebx
6cd484b2:	be 0e 00 00 00       	mov    $0xe,%esi
6cd484b7:	8d 14 1b             	lea    (%ebx,%ebx,1),%edx
6cd484ba:	4e                   	dec    %esi
