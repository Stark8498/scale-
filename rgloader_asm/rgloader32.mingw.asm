
/workspace/curic_scale++/curic_scale_pp/rgloader/rgloader32.mingw.so:     file format pei-i386


Disassembly of section .text:

65c81000 <__CRT_INIT@12-0x40>:
65c81000:	53                   	push   %ebx
65c81001:	83 ec 18             	sub    $0x18,%esp
65c81004:	c7 04 24 80 00 00 00 	movl   $0x80,(%esp)
65c8100b:	e8 30 b2 00 00       	call   65c8c240 <_malloc>
65c81010:	89 c3                	mov    %eax,%ebx
65c81012:	89 04 24             	mov    %eax,(%esp)
65c81015:	e8 16 a6 00 00       	call   65c8b630 <__encode_pointer>
65c8101a:	85 db                	test   %ebx,%ebx
65c8101c:	a3 50 36 c9 65       	mov    %eax,0x65c93650
65c81021:	a3 4c 36 c9 65       	mov    %eax,0x65c9364c
65c81026:	74 0d                	je     65c81035 <__CRT_INIT@12-0xb>
65c81028:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
65c8102e:	83 c4 18             	add    $0x18,%esp
65c81031:	31 c0                	xor    %eax,%eax
65c81033:	5b                   	pop    %ebx
65c81034:	c3                   	ret
65c81035:	83 c4 18             	add    $0x18,%esp
65c81038:	b8 01 00 00 00       	mov    $0x1,%eax
65c8103d:	5b                   	pop    %ebx
65c8103e:	c3                   	ret
65c8103f:	90                   	nop

65c81040 <__CRT_INIT@12>:
65c81040:	57                   	push   %edi
65c81041:	56                   	push   %esi
65c81042:	53                   	push   %ebx
65c81043:	83 ec 10             	sub    $0x10,%esp
65c81046:	8b 54 24 24          	mov    0x24(%esp),%edx
65c8104a:	85 d2                	test   %edx,%edx
65c8104c:	75 72                	jne    65c810c0 <__CRT_INIT@12+0x80>
65c8104e:	a1 00 30 c9 65       	mov    0x65c93000,%eax
65c81053:	85 c0                	test   %eax,%eax
65c81055:	0f 8e 15 01 00 00    	jle    65c81170 <__CRT_INIT@12+0x130>
65c8105b:	83 e8 01             	sub    $0x1,%eax
65c8105e:	31 db                	xor    %ebx,%ebx
65c81060:	8b 35 18 54 c9 65    	mov    0x65c95418,%esi
65c81066:	a3 00 30 c9 65       	mov    %eax,0x65c93000
65c8106b:	eb 0f                	jmp    65c8107c <__CRT_INIT@12+0x3c>
65c8106d:	8d 76 00             	lea    0x0(%esi),%esi
65c81070:	c7 04 24 e8 03 00 00 	movl   $0x3e8,(%esp)
65c81077:	ff d6                	call   *%esi
65c81079:	83 ec 04             	sub    $0x4,%esp
65c8107c:	ba 01 00 00 00       	mov    $0x1,%edx
65c81081:	89 d8                	mov    %ebx,%eax
65c81083:	f0 0f b1 15 54 36 c9 	lock cmpxchg %edx,0x65c93654
65c8108a:	65 
65c8108b:	85 c0                	test   %eax,%eax
65c8108d:	75 e1                	jne    65c81070 <__CRT_INIT@12+0x30>
65c8108f:	a1 58 36 c9 65       	mov    0x65c93658,%eax
65c81094:	83 f8 02             	cmp    $0x2,%eax
65c81097:	0f 84 e3 00 00 00    	je     65c81180 <__CRT_INIT@12+0x140>
65c8109d:	c7 04 24 1f 00 00 00 	movl   $0x1f,(%esp)
65c810a4:	e8 ef b1 00 00       	call   65c8c298 <__amsg_exit>
65c810a9:	b8 01 00 00 00       	mov    $0x1,%eax
65c810ae:	83 c4 10             	add    $0x10,%esp
65c810b1:	5b                   	pop    %ebx
65c810b2:	5e                   	pop    %esi
65c810b3:	5f                   	pop    %edi
65c810b4:	c2 0c 00             	ret    $0xc
65c810b7:	89 f6                	mov    %esi,%esi
65c810b9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c810c0:	83 fa 01             	cmp    $0x1,%edx
65c810c3:	b8 01 00 00 00       	mov    $0x1,%eax
65c810c8:	75 e4                	jne    65c810ae <__CRT_INIT@12+0x6e>
65c810ca:	64 a1 18 00 00 00    	mov    %fs:0x18,%eax
65c810d0:	31 f6                	xor    %esi,%esi
65c810d2:	8b 58 04             	mov    0x4(%eax),%ebx
65c810d5:	8b 3d 18 54 c9 65    	mov    0x65c95418,%edi
65c810db:	eb 17                	jmp    65c810f4 <__CRT_INIT@12+0xb4>
65c810dd:	8d 76 00             	lea    0x0(%esi),%esi
65c810e0:	39 c3                	cmp    %eax,%ebx
65c810e2:	0f 84 0c 01 00 00    	je     65c811f4 <__CRT_INIT@12+0x1b4>
65c810e8:	c7 04 24 e8 03 00 00 	movl   $0x3e8,(%esp)
65c810ef:	ff d7                	call   *%edi
65c810f1:	83 ec 04             	sub    $0x4,%esp
65c810f4:	89 f0                	mov    %esi,%eax
65c810f6:	f0 0f b1 1d 54 36 c9 	lock cmpxchg %ebx,0x65c93654
65c810fd:	65 
65c810fe:	85 c0                	test   %eax,%eax
65c81100:	75 de                	jne    65c810e0 <__CRT_INIT@12+0xa0>
65c81102:	31 db                	xor    %ebx,%ebx
65c81104:	a1 58 36 c9 65       	mov    0x65c93658,%eax
65c81109:	83 f8 01             	cmp    $0x1,%eax
65c8110c:	0f 84 21 01 00 00    	je     65c81233 <__CRT_INIT@12+0x1f3>
65c81112:	a1 58 36 c9 65       	mov    0x65c93658,%eax
65c81117:	85 c0                	test   %eax,%eax
65c81119:	0f 84 f1 00 00 00    	je     65c81210 <__CRT_INIT@12+0x1d0>
65c8111f:	a1 58 36 c9 65       	mov    0x65c93658,%eax
65c81124:	83 f8 01             	cmp    $0x1,%eax
65c81127:	0f 84 17 01 00 00    	je     65c81244 <__CRT_INIT@12+0x204>
65c8112d:	85 db                	test   %ebx,%ebx
65c8112f:	0f 84 cb 00 00 00    	je     65c81200 <__CRT_INIT@12+0x1c0>
65c81135:	a1 50 06 c9 65       	mov    0x65c90650,%eax
65c8113a:	85 c0                	test   %eax,%eax
65c8113c:	74 1c                	je     65c8115a <__CRT_INIT@12+0x11a>
65c8113e:	8b 54 24 28          	mov    0x28(%esp),%edx
65c81142:	c7 44 24 04 02 00 00 	movl   $0x2,0x4(%esp)
65c81149:	00 
65c8114a:	89 54 24 08          	mov    %edx,0x8(%esp)
65c8114e:	8b 54 24 20          	mov    0x20(%esp),%edx
65c81152:	89 14 24             	mov    %edx,(%esp)
65c81155:	ff d0                	call   *%eax
65c81157:	83 ec 0c             	sub    $0xc,%esp
65c8115a:	83 05 00 30 c9 65 01 	addl   $0x1,0x65c93000
65c81161:	83 c4 10             	add    $0x10,%esp
65c81164:	b8 01 00 00 00       	mov    $0x1,%eax
65c81169:	5b                   	pop    %ebx
65c8116a:	5e                   	pop    %esi
65c8116b:	5f                   	pop    %edi
65c8116c:	c2 0c 00             	ret    $0xc
65c8116f:	90                   	nop
65c81170:	31 c0                	xor    %eax,%eax
65c81172:	e9 37 ff ff ff       	jmp    65c810ae <__CRT_INIT@12+0x6e>
65c81177:	89 f6                	mov    %esi,%esi
65c81179:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c81180:	a1 50 36 c9 65       	mov    0x65c93650,%eax
65c81185:	89 04 24             	mov    %eax,(%esp)
65c81188:	e8 93 a4 00 00       	call   65c8b620 <__decode_pointer>
65c8118d:	85 c0                	test   %eax,%eax
65c8118f:	89 c6                	mov    %eax,%esi
65c81191:	74 41                	je     65c811d4 <__CRT_INIT@12+0x194>
65c81193:	a1 4c 36 c9 65       	mov    0x65c9364c,%eax
65c81198:	89 04 24             	mov    %eax,(%esp)
65c8119b:	e8 80 a4 00 00       	call   65c8b620 <__decode_pointer>
65c811a0:	89 c3                	mov    %eax,%ebx
65c811a2:	83 eb 04             	sub    $0x4,%ebx
65c811a5:	39 de                	cmp    %ebx,%esi
65c811a7:	77 0f                	ja     65c811b8 <__CRT_INIT@12+0x178>
65c811a9:	8b 03                	mov    (%ebx),%eax
65c811ab:	85 c0                	test   %eax,%eax
65c811ad:	74 f3                	je     65c811a2 <__CRT_INIT@12+0x162>
65c811af:	83 eb 04             	sub    $0x4,%ebx
65c811b2:	ff d0                	call   *%eax
65c811b4:	39 de                	cmp    %ebx,%esi
65c811b6:	76 f1                	jbe    65c811a9 <__CRT_INIT@12+0x169>
65c811b8:	89 34 24             	mov    %esi,(%esp)
65c811bb:	e8 90 b0 00 00       	call   65c8c250 <_free>
65c811c0:	c7 05 4c 36 c9 65 00 	movl   $0x0,0x65c9364c
65c811c7:	00 00 00 
65c811ca:	c7 05 50 36 c9 65 00 	movl   $0x0,0x65c93650
65c811d1:	00 00 00 
65c811d4:	31 c0                	xor    %eax,%eax
65c811d6:	c7 05 58 36 c9 65 00 	movl   $0x0,0x65c93658
65c811dd:	00 00 00 
65c811e0:	87 05 54 36 c9 65    	xchg   %eax,0x65c93654
65c811e6:	b8 01 00 00 00       	mov    $0x1,%eax
65c811eb:	83 c4 10             	add    $0x10,%esp
65c811ee:	5b                   	pop    %ebx
65c811ef:	5e                   	pop    %esi
65c811f0:	5f                   	pop    %edi
65c811f1:	c2 0c 00             	ret    $0xc
65c811f4:	bb 01 00 00 00       	mov    $0x1,%ebx
65c811f9:	e9 06 ff ff ff       	jmp    65c81104 <__CRT_INIT@12+0xc4>
65c811fe:	66 90                	xchg   %ax,%ax
65c81200:	87 1d 54 36 c9 65    	xchg   %ebx,0x65c93654
65c81206:	e9 2a ff ff ff       	jmp    65c81135 <__CRT_INIT@12+0xf5>
65c8120b:	90                   	nop
65c8120c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c81210:	c7 44 24 04 10 70 c9 	movl   $0x65c97010,0x4(%esp)
65c81217:	65 
65c81218:	c7 04 24 08 70 c9 65 	movl   $0x65c97008,(%esp)
65c8121f:	c7 05 58 36 c9 65 01 	movl   $0x1,0x65c93658
65c81226:	00 00 00 
65c81229:	e8 5a b0 00 00       	call   65c8c288 <__initterm>
65c8122e:	e9 ec fe ff ff       	jmp    65c8111f <__CRT_INIT@12+0xdf>
65c81233:	c7 04 24 1f 00 00 00 	movl   $0x1f,(%esp)
65c8123a:	e8 59 b0 00 00       	call   65c8c298 <__amsg_exit>
65c8123f:	e9 db fe ff ff       	jmp    65c8111f <__CRT_INIT@12+0xdf>
65c81244:	c7 44 24 04 04 70 c9 	movl   $0x65c97004,0x4(%esp)
65c8124b:	65 
65c8124c:	c7 04 24 00 70 c9 65 	movl   $0x65c97000,(%esp)
65c81253:	e8 30 b0 00 00       	call   65c8c288 <__initterm>
65c81258:	c7 05 58 36 c9 65 02 	movl   $0x2,0x65c93658
65c8125f:	00 00 00 
65c81262:	e9 c6 fe ff ff       	jmp    65c8112d <__CRT_INIT@12+0xed>
65c81267:	89 f6                	mov    %esi,%esi
65c81269:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c81270:	55                   	push   %ebp
65c81271:	57                   	push   %edi
65c81272:	89 cf                	mov    %ecx,%edi
65c81274:	56                   	push   %esi
65c81275:	53                   	push   %ebx
65c81276:	89 c6                	mov    %eax,%esi
65c81278:	89 d3                	mov    %edx,%ebx
65c8127a:	83 ec 1c             	sub    $0x1c,%esp
65c8127d:	85 d2                	test   %edx,%edx
65c8127f:	89 15 2c d1 c8 65    	mov    %edx,0x65c8d12c
65c81285:	75 79                	jne    65c81300 <__CRT_INIT@12+0x2c0>
65c81287:	a1 00 30 c9 65       	mov    0x65c93000,%eax
65c8128c:	85 c0                	test   %eax,%eax
65c8128e:	74 53                	je     65c812e3 <__CRT_INIT@12+0x2a3>
65c81290:	e8 4b a5 00 00       	call   65c8b7e0 <__pei386_runtime_relocator>
65c81295:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c81299:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c812a0:	00 
65c812a1:	89 34 24             	mov    %esi,(%esp)
65c812a4:	e8 67 ae 00 00       	call   65c8c110 <_DllMain@12>
65c812a9:	83 ec 0c             	sub    $0xc,%esp
65c812ac:	89 c5                	mov    %eax,%ebp
65c812ae:	85 db                	test   %ebx,%ebx
65c812b0:	74 05                	je     65c812b7 <__CRT_INIT@12+0x277>
65c812b2:	83 fb 03             	cmp    $0x3,%ebx
65c812b5:	75 2e                	jne    65c812e5 <__CRT_INIT@12+0x2a5>
65c812b7:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c812bb:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c812bf:	89 34 24             	mov    %esi,(%esp)
65c812c2:	e8 39 ae 00 00       	call   65c8c100 <_DllEntryPoint@12>
65c812c7:	83 ec 0c             	sub    $0xc,%esp
65c812ca:	89 c5                	mov    %eax,%ebp
65c812cc:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c812d0:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c812d4:	89 34 24             	mov    %esi,(%esp)
65c812d7:	e8 64 fd ff ff       	call   65c81040 <__CRT_INIT@12>
65c812dc:	83 ec 0c             	sub    $0xc,%esp
65c812df:	85 c0                	test   %eax,%eax
65c812e1:	75 02                	jne    65c812e5 <__CRT_INIT@12+0x2a5>
65c812e3:	31 ed                	xor    %ebp,%ebp
65c812e5:	c7 05 2c d1 c8 65 ff 	movl   $0xffffffff,0x65c8d12c
65c812ec:	ff ff ff 
65c812ef:	83 c4 1c             	add    $0x1c,%esp
65c812f2:	89 e8                	mov    %ebp,%eax
65c812f4:	5b                   	pop    %ebx
65c812f5:	5e                   	pop    %esi
65c812f6:	5f                   	pop    %edi
65c812f7:	5d                   	pop    %ebp
65c812f8:	c3                   	ret
65c812f9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c81300:	e8 db a4 00 00       	call   65c8b7e0 <__pei386_runtime_relocator>
65c81305:	8d 43 ff             	lea    -0x1(%ebx),%eax
65c81308:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c8130c:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c81310:	89 34 24             	mov    %esi,(%esp)
65c81313:	83 f8 01             	cmp    $0x1,%eax
65c81316:	77 8c                	ja     65c812a4 <__CRT_INIT@12+0x264>
65c81318:	e8 23 fd ff ff       	call   65c81040 <__CRT_INIT@12>
65c8131d:	83 ec 0c             	sub    $0xc,%esp
65c81320:	85 c0                	test   %eax,%eax
65c81322:	74 bf                	je     65c812e3 <__CRT_INIT@12+0x2a3>
65c81324:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c81328:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c8132c:	89 34 24             	mov    %esi,(%esp)
65c8132f:	e8 cc ad 00 00       	call   65c8c100 <_DllEntryPoint@12>
65c81334:	83 ec 0c             	sub    $0xc,%esp
65c81337:	85 c0                	test   %eax,%eax
65c81339:	89 c5                	mov    %eax,%ebp
65c8133b:	75 23                	jne    65c81360 <__CRT_INIT@12+0x320>
65c8133d:	83 fb 01             	cmp    $0x1,%ebx
65c81340:	75 a1                	jne    65c812e3 <__CRT_INIT@12+0x2a3>
65c81342:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c81346:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c8134d:	00 
65c8134e:	89 34 24             	mov    %esi,(%esp)
65c81351:	e8 ea fc ff ff       	call   65c81040 <__CRT_INIT@12>
65c81356:	83 ec 0c             	sub    $0xc,%esp
65c81359:	eb 8a                	jmp    65c812e5 <__CRT_INIT@12+0x2a5>
65c8135b:	90                   	nop
65c8135c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c81360:	83 fb 01             	cmp    $0x1,%ebx
65c81363:	75 70                	jne    65c813d5 <__CRT_INIT@12+0x395>
65c81365:	e8 76 a0 00 00       	call   65c8b3e0 <___main>
65c8136a:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c8136e:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c81375:	00 
65c81376:	89 34 24             	mov    %esi,(%esp)
65c81379:	e8 92 ad 00 00       	call   65c8c110 <_DllMain@12>
65c8137e:	83 ec 0c             	sub    $0xc,%esp
65c81381:	85 c0                	test   %eax,%eax
65c81383:	89 c5                	mov    %eax,%ebp
65c81385:	0f 85 5a ff ff ff    	jne    65c812e5 <__CRT_INIT@12+0x2a5>
65c8138b:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c8138f:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c81396:	00 
65c81397:	89 34 24             	mov    %esi,(%esp)
65c8139a:	e8 71 ad 00 00       	call   65c8c110 <_DllMain@12>
65c8139f:	83 ec 0c             	sub    $0xc,%esp
65c813a2:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c813a6:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c813ad:	00 
65c813ae:	89 34 24             	mov    %esi,(%esp)
65c813b1:	e8 4a ad 00 00       	call   65c8c100 <_DllEntryPoint@12>
65c813b6:	83 ec 0c             	sub    $0xc,%esp
65c813b9:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c813bd:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c813c4:	00 
65c813c5:	89 34 24             	mov    %esi,(%esp)
65c813c8:	e8 73 fc ff ff       	call   65c81040 <__CRT_INIT@12>
65c813cd:	83 ec 0c             	sub    $0xc,%esp
65c813d0:	e9 d9 fe ff ff       	jmp    65c812ae <__CRT_INIT@12+0x26e>
65c813d5:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c813d9:	c7 44 24 04 02 00 00 	movl   $0x2,0x4(%esp)
65c813e0:	00 
65c813e1:	89 34 24             	mov    %esi,(%esp)
65c813e4:	e8 27 ad 00 00       	call   65c8c110 <_DllMain@12>
65c813e9:	83 ec 0c             	sub    $0xc,%esp
65c813ec:	89 c5                	mov    %eax,%ebp
65c813ee:	e9 bb fe ff ff       	jmp    65c812ae <__CRT_INIT@12+0x26e>
65c813f3:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c813f9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c81400 <_DllMainCRTStartup@12>:
65c81400:	83 ec 1c             	sub    $0x1c,%esp
65c81403:	c7 05 50 34 c9 65 00 	movl   $0x0,0x65c93450
65c8140a:	00 00 00 
65c8140d:	8b 54 24 24          	mov    0x24(%esp),%edx
65c81411:	83 fa 01             	cmp    $0x1,%edx
65c81414:	74 1a                	je     65c81430 <_DllMainCRTStartup@12+0x30>
65c81416:	8b 4c 24 28          	mov    0x28(%esp),%ecx
65c8141a:	8b 44 24 20          	mov    0x20(%esp),%eax
65c8141e:	e8 4d fe ff ff       	call   65c81270 <__CRT_INIT@12+0x230>
65c81423:	83 c4 1c             	add    $0x1c,%esp
65c81426:	c2 0c 00             	ret    $0xc
65c81429:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c81430:	89 54 24 0c          	mov    %edx,0xc(%esp)
65c81434:	e8 c7 9f 00 00       	call   65c8b400 <___security_init_cookie>
65c81439:	8b 54 24 0c          	mov    0xc(%esp),%edx
65c8143d:	eb d7                	jmp    65c81416 <_DllMainCRTStartup@12+0x16>
65c8143f:	90                   	nop

65c81440 <___gcc_register_frame>:
65c81440:	55                   	push   %ebp
65c81441:	89 e5                	mov    %esp,%ebp
65c81443:	57                   	push   %edi
65c81444:	56                   	push   %esi
65c81445:	53                   	push   %ebx
65c81446:	83 ec 2c             	sub    $0x2c,%esp
65c81449:	8b 35 04 53 c9 65    	mov    0x65c95304,%esi
65c8144f:	c7 04 24 00 e0 c8 65 	movl   $0x65c8e000,(%esp)
65c81456:	ff d6                	call   *%esi
65c81458:	83 ec 04             	sub    $0x4,%esp
65c8145b:	85 c0                	test   %eax,%eax
65c8145d:	0f 84 bd 00 00 00    	je     65c81520 <___gcc_register_frame+0xe0>
65c81463:	89 c3                	mov    %eax,%ebx
65c81465:	c7 04 24 00 e0 c8 65 	movl   $0x65c8e000,(%esp)
65c8146c:	ff 15 20 53 c9 65    	call   *0x65c95320
65c81472:	8b 15 08 53 c9 65    	mov    0x65c95308,%edx
65c81478:	83 ec 04             	sub    $0x4,%esp
65c8147b:	a3 84 34 c9 65       	mov    %eax,0x65c93484
65c81480:	c7 44 24 04 13 e0 c8 	movl   $0x65c8e013,0x4(%esp)
65c81487:	65 
65c81488:	89 1c 24             	mov    %ebx,(%esp)
65c8148b:	89 55 e4             	mov    %edx,-0x1c(%ebp)
65c8148e:	ff d2                	call   *%edx
65c81490:	83 ec 08             	sub    $0x8,%esp
65c81493:	89 c7                	mov    %eax,%edi
65c81495:	8b 55 e4             	mov    -0x1c(%ebp),%edx
65c81498:	c7 44 24 04 29 e0 c8 	movl   $0x65c8e029,0x4(%esp)
65c8149f:	65 
65c814a0:	89 1c 24             	mov    %ebx,(%esp)
65c814a3:	ff d2                	call   *%edx
65c814a5:	83 ec 08             	sub    $0x8,%esp
65c814a8:	a3 00 d0 c8 65       	mov    %eax,0x65c8d000
65c814ad:	85 ff                	test   %edi,%edi
65c814af:	74 11                	je     65c814c2 <___gcc_register_frame+0x82>
65c814b1:	c7 44 24 04 04 30 c9 	movl   $0x65c93004,0x4(%esp)
65c814b8:	65 
65c814b9:	c7 04 24 50 11 c9 65 	movl   $0x65c91150,(%esp)
65c814c0:	ff d7                	call   *%edi
65c814c2:	a1 3c d1 c8 65       	mov    0x65c8d13c,%eax
65c814c7:	85 c0                	test   %eax,%eax
65c814c9:	74 38                	je     65c81503 <___gcc_register_frame+0xc3>
65c814cb:	c7 04 24 41 e0 c8 65 	movl   $0x65c8e041,(%esp)
65c814d2:	ff d6                	call   *%esi
65c814d4:	83 ec 04             	sub    $0x4,%esp
65c814d7:	85 c0                	test   %eax,%eax
65c814d9:	ba 00 00 00 00       	mov    $0x0,%edx
65c814de:	74 16                	je     65c814f6 <___gcc_register_frame+0xb6>
65c814e0:	c7 44 24 04 4f e0 c8 	movl   $0x65c8e04f,0x4(%esp)
65c814e7:	65 
65c814e8:	89 04 24             	mov    %eax,(%esp)
65c814eb:	ff 15 08 53 c9 65    	call   *0x65c95308
65c814f1:	83 ec 08             	sub    $0x8,%esp
65c814f4:	89 c2                	mov    %eax,%edx
65c814f6:	85 d2                	test   %edx,%edx
65c814f8:	74 09                	je     65c81503 <___gcc_register_frame+0xc3>
65c814fa:	c7 04 24 3c d1 c8 65 	movl   $0x65c8d13c,(%esp)
65c81501:	ff d2                	call   *%edx
65c81503:	c7 04 24 40 15 c8 65 	movl   $0x65c81540,(%esp)
65c8150a:	e8 31 9e 00 00       	call   65c8b340 <_atexit>
65c8150f:	8d 65 f4             	lea    -0xc(%ebp),%esp
65c81512:	5b                   	pop    %ebx
65c81513:	5e                   	pop    %esi
65c81514:	5f                   	pop    %edi
65c81515:	5d                   	pop    %ebp
65c81516:	c3                   	ret
65c81517:	89 f6                	mov    %esi,%esi
65c81519:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c81520:	c7 05 00 d0 c8 65 c8 	movl   $0x65c8c0c8,0x65c8d000
65c81527:	c0 c8 65 
65c8152a:	bf c0 c0 c8 65       	mov    $0x65c8c0c0,%edi
65c8152f:	e9 79 ff ff ff       	jmp    65c814ad <___gcc_register_frame+0x6d>
65c81534:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c8153a:	8d bf 00 00 00 00    	lea    0x0(%edi),%edi

65c81540 <___gcc_deregister_frame>:
65c81540:	55                   	push   %ebp
65c81541:	89 e5                	mov    %esp,%ebp
65c81543:	83 ec 18             	sub    $0x18,%esp
65c81546:	a1 00 d0 c8 65       	mov    0x65c8d000,%eax
65c8154b:	85 c0                	test   %eax,%eax
65c8154d:	74 09                	je     65c81558 <___gcc_deregister_frame+0x18>
65c8154f:	c7 04 24 50 11 c9 65 	movl   $0x65c91150,(%esp)
65c81556:	ff d0                	call   *%eax
65c81558:	a1 84 34 c9 65       	mov    0x65c93484,%eax
65c8155d:	85 c0                	test   %eax,%eax
65c8155f:	74 0c                	je     65c8156d <___gcc_deregister_frame+0x2d>
65c81561:	89 04 24             	mov    %eax,(%esp)
65c81564:	ff 15 f0 52 c9 65    	call   *0x65c952f0
65c8156a:	83 ec 04             	sub    $0x4,%esp
65c8156d:	c9                   	leave
65c8156e:	c3                   	ret
65c8156f:	90                   	nop

65c81570 <_rgloader_get_machine_id>:
65c81570:	53                   	push   %ebx
65c81571:	83 ec 28             	sub    $0x28,%esp
65c81574:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c8157b:	00 
65c8157c:	c7 04 24 64 e0 c8 65 	movl   $0x65c8e064,(%esp)
65c81583:	e8 98 90 00 00       	call   65c8a620 <__gethwinfo>
65c81588:	89 c3                	mov    %eax,%ebx
65c8158a:	b8 02 00 00 00       	mov    $0x2,%eax
65c8158f:	85 db                	test   %ebx,%ebx
65c81591:	74 18                	je     65c815ab <_rgloader_get_machine_id+0x3b>
65c81593:	89 1c 24             	mov    %ebx,(%esp)
65c81596:	e8 55 9b 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c8159b:	89 1c 24             	mov    %ebx,(%esp)
65c8159e:	89 44 24 1c          	mov    %eax,0x1c(%esp)
65c815a2:	e8 e1 9a 00 00       	call   65c8b088 <_ruby_xfree>
65c815a7:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c815ab:	83 c4 28             	add    $0x28,%esp
65c815ae:	5b                   	pop    %ebx
65c815af:	c3                   	ret
65c815b0:	57                   	push   %edi
65c815b1:	56                   	push   %esi
65c815b2:	53                   	push   %ebx
65c815b3:	81 ec 20 02 00 00    	sub    $0x220,%esp
65c815b9:	a1 40 d0 c8 65       	mov    0x65c8d040,%eax
65c815be:	8b b4 24 30 02 00 00 	mov    0x230(%esp),%esi
65c815c5:	8b 1c b5 6c 30 c9 65 	mov    0x65c9306c(,%esi,4),%ebx
65c815cc:	85 db                	test   %ebx,%ebx
65c815ce:	0f 44 1d 6c 30 c9 65 	cmove  0x65c9306c,%ebx
65c815d5:	81 fe ff 00 00 00    	cmp    $0xff,%esi
65c815db:	74 07                	je     65c815e4 <_rgloader_get_machine_id+0x74>
65c815dd:	8b 04 b5 40 d0 c8 65 	mov    0x65c8d040(,%esi,4),%eax
65c815e4:	8d 94 24 34 02 00 00 	lea    0x234(%esp),%edx
65c815eb:	8d 7c 24 20          	lea    0x20(%esp),%edi
65c815ef:	89 44 24 08          	mov    %eax,0x8(%esp)
65c815f3:	c7 44 24 04 00 02 00 	movl   $0x200,0x4(%esp)
65c815fa:	00 
65c815fb:	89 54 24 0c          	mov    %edx,0xc(%esp)
65c815ff:	89 3c 24             	mov    %edi,(%esp)
65c81602:	e8 19 ab 00 00       	call   65c8c120 <___ms_vsnprintf>
65c81607:	85 db                	test   %ebx,%ebx
65c81609:	74 40                	je     65c8164b <_rgloader_get_machine_id+0xdb>
65c8160b:	8d 44 36 01          	lea    0x1(%esi,%esi,1),%eax
65c8160f:	89 3c 24             	mov    %edi,(%esp)
65c81612:	89 44 24 18          	mov    %eax,0x18(%esp)
65c81616:	e8 d5 9a 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c8161b:	89 1c 24             	mov    %ebx,(%esp)
65c8161e:	89 44 24 1c          	mov    %eax,0x1c(%esp)
65c81622:	e8 39 9b 00 00       	call   65c8b160 <_rb_intern>
65c81627:	8d 54 24 18          	lea    0x18(%esp),%edx
65c8162b:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
65c81632:	00 
65c81633:	89 44 24 04          	mov    %eax,0x4(%esp)
65c81637:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
65c8163e:	89 54 24 0c          	mov    %edx,0xc(%esp)
65c81642:	e8 59 9b 00 00       	call   65c8b1a0 <_rb_funcallv>
65c81647:	85 c0                	test   %eax,%eax
65c81649:	75 19                	jne    65c81664 <_rgloader_get_machine_id+0xf4>
65c8164b:	a1 98 d0 c8 65       	mov    0x65c8d098,%eax
65c81650:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c81654:	c7 44 24 04 68 e0 c8 	movl   $0x65c8e068,0x4(%esp)
65c8165b:	65 
65c8165c:	89 04 24             	mov    %eax,(%esp)
65c8165f:	e8 ac 9a 00 00       	call   65c8b110 <_rb_raise>
65c81664:	83 3d 40 30 c9 65 00 	cmpl   $0x0,0x65c93040
65c8166b:	74 0a                	je     65c81677 <_rgloader_get_machine_id+0x107>
65c8166d:	c7 05 40 30 c9 65 00 	movl   $0x0,0x65c93040
65c81674:	00 00 00 
65c81677:	c7 05 60 30 c9 65 00 	movl   $0x0,0x65c93060
65c8167e:	00 00 00 
65c81681:	c7 05 68 30 c9 65 00 	movl   $0x0,0x65c93068
65c81688:	00 00 00 
65c8168b:	bb 6c 30 c9 65       	mov    $0x65c9306c,%ebx
65c81690:	c7 05 c4 30 c9 65 00 	movl   $0x0,0x65c930c4
65c81697:	00 00 00 
65c8169a:	c7 05 c8 30 c9 65 00 	movl   $0x0,0x65c930c8
65c816a1:	00 00 00 
65c816a4:	8b 03                	mov    (%ebx),%eax
65c816a6:	85 c0                	test   %eax,%eax
65c816a8:	74 0e                	je     65c816b8 <_rgloader_get_machine_id+0x148>
65c816aa:	89 04 24             	mov    %eax,(%esp)
65c816ad:	e8 d6 99 00 00       	call   65c8b088 <_ruby_xfree>
65c816b2:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
65c816b8:	83 c3 04             	add    $0x4,%ebx
65c816bb:	81 fb c4 30 c9 65    	cmp    $0x65c930c4,%ebx
65c816c1:	75 e1                	jne    65c816a4 <_rgloader_get_machine_id+0x134>
65c816c3:	a1 cc 30 c9 65       	mov    0x65c930cc,%eax
65c816c8:	85 c0                	test   %eax,%eax
65c816ca:	74 12                	je     65c816de <_rgloader_get_machine_id+0x16e>
65c816cc:	89 04 24             	mov    %eax,(%esp)
65c816cf:	e8 b4 99 00 00       	call   65c8b088 <_ruby_xfree>
65c816d4:	c7 05 cc 30 c9 65 00 	movl   $0x0,0x65c930cc
65c816db:	00 00 00 
65c816de:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
65c816e5:	e8 b6 99 00 00       	call   65c8b0a0 <_ruby_stop>
65c816ea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

65c816f0 <_rgloader_check_version>:
65c816f0:	53                   	push   %ebx
65c816f1:	83 ec 18             	sub    $0x18,%esp
65c816f4:	8b 44 24 24          	mov    0x24(%esp),%eax
65c816f8:	f7 00 00 20 00 00    	testl  $0x2000,(%eax)
65c816fe:	8d 58 0c             	lea    0xc(%eax),%ebx
65c81701:	74 07                	je     65c8170a <_rgloader_check_version+0x1a>
65c81703:	8b 58 0c             	mov    0xc(%eax),%ebx
65c81706:	85 db                	test   %ebx,%ebx
65c81708:	74 26                	je     65c81730 <_rgloader_check_version+0x40>
65c8170a:	89 1c 24             	mov    %ebx,(%esp)
65c8170d:	c7 44 24 04 77 e0 c8 	movl   $0x65c8e077,0x4(%esp)
65c81714:	65 
65c81715:	e8 86 90 00 00       	call   65c8a7a0 <_version_compare>
65c8171a:	ba 00 00 00 00       	mov    $0x0,%edx
65c8171f:	85 c0                	test   %eax,%eax
65c81721:	b8 06 00 00 00       	mov    $0x6,%eax
65c81726:	0f 4f c2             	cmovg  %edx,%eax
65c81729:	83 c4 18             	add    $0x18,%esp
65c8172c:	5b                   	pop    %ebx
65c8172d:	c3                   	ret
65c8172e:	66 90                	xchg   %ax,%ax
65c81730:	c7 04 24 6b e0 c8 65 	movl   $0x65c8e06b,(%esp)
65c81737:	e8 d4 9a 00 00       	call   65c8b210 <_rb_debug_rstring_null_ptr>
65c8173c:	eb cc                	jmp    65c8170a <_rgloader_check_version+0x1a>
65c8173e:	66 90                	xchg   %ax,%ax

65c81740 <_rgloader_get_const>:
65c81740:	57                   	push   %edi
65c81741:	56                   	push   %esi
65c81742:	53                   	push   %ebx
65c81743:	83 ec 20             	sub    $0x20,%esp
65c81746:	8b 5c 24 30          	mov    0x30(%esp),%ebx
65c8174a:	e8 a9 99 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c8174f:	89 04 24             	mov    %eax,(%esp)
65c81752:	e8 99 99 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c81757:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8175b:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c81760:	89 04 24             	mov    %eax,(%esp)
65c81763:	e8 20 9a 00 00       	call   65c8b188 <_rb_hash_aref>
65c81768:	85 db                	test   %ebx,%ebx
65c8176a:	0f 88 a8 00 00 00    	js     65c81818 <_rgloader_get_const+0xd8>
65c81770:	89 c6                	mov    %eax,%esi
65c81772:	74 2c                	je     65c817a0 <_rgloader_get_const+0x60>
65c81774:	8b 44 24 34          	mov    0x34(%esp),%eax
65c81778:	83 fb 01             	cmp    $0x1,%ebx
65c8177b:	8b 38                	mov    (%eax),%edi
65c8177d:	0f 85 95 00 00 00    	jne    65c81818 <_rgloader_get_const+0xd8>
65c81783:	a1 38 30 c9 65       	mov    0x65c93038,%eax
65c81788:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c8178c:	89 04 24             	mov    %eax,(%esp)
65c8178f:	e8 f4 99 00 00       	call   65c8b188 <_rb_hash_aref>
65c81794:	83 f8 02             	cmp    $0x2,%eax
65c81797:	74 6c                	je     65c81805 <_rgloader_get_const+0xc5>
65c81799:	83 c4 20             	add    $0x20,%esp
65c8179c:	5b                   	pop    %ebx
65c8179d:	5e                   	pop    %esi
65c8179e:	5f                   	pop    %edi
65c8179f:	c3                   	ret
65c817a0:	83 fe 02             	cmp    $0x2,%esi
65c817a3:	a1 38 30 c9 65       	mov    0x65c93038,%eax
65c817a8:	74 ef                	je     65c81799 <_rgloader_get_const+0x59>
65c817aa:	a1 28 30 c9 65       	mov    0x65c93028,%eax
65c817af:	89 74 24 1c          	mov    %esi,0x1c(%esp)
65c817b3:	85 c0                	test   %eax,%eax
65c817b5:	75 26                	jne    65c817dd <_rgloader_get_const+0x9d>
65c817b7:	89 f6                	mov    %esi,%esi
65c817b9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c817c0:	c7 44 24 04 05 00 00 	movl   $0x5,0x4(%esp)
65c817c7:	00 
65c817c8:	c7 04 24 7d e0 c8 65 	movl   $0x65c8e07d,(%esp)
65c817cf:	e8 84 99 00 00       	call   65c8b158 <_rb_intern2>
65c817d4:	85 c0                	test   %eax,%eax
65c817d6:	a3 28 30 c9 65       	mov    %eax,0x65c93028
65c817db:	74 e3                	je     65c817c0 <_rgloader_get_const+0x80>
65c817dd:	89 44 24 04          	mov    %eax,0x4(%esp)
65c817e1:	a1 38 30 c9 65       	mov    0x65c93038,%eax
65c817e6:	8d 54 24 1c          	lea    0x1c(%esp),%edx
65c817ea:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c817f1:	00 
65c817f2:	89 54 24 0c          	mov    %edx,0xc(%esp)
65c817f6:	89 04 24             	mov    %eax,(%esp)
65c817f9:	e8 a2 99 00 00       	call   65c8b1a0 <_rb_funcallv>
65c817fe:	83 c4 20             	add    $0x20,%esp
65c81801:	5b                   	pop    %ebx
65c81802:	5e                   	pop    %esi
65c81803:	5f                   	pop    %edi
65c81804:	c3                   	ret
65c81805:	83 fe 02             	cmp    $0x2,%esi
65c81808:	74 8f                	je     65c81799 <_rgloader_get_const+0x59>
65c8180a:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c8180e:	89 34 24             	mov    %esi,(%esp)
65c81811:	e8 72 99 00 00       	call   65c8b188 <_rb_hash_aref>
65c81816:	eb 81                	jmp    65c81799 <_rgloader_get_const+0x59>
65c81818:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8181f:	00 
65c81820:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c81827:	00 
65c81828:	89 1c 24             	mov    %ebx,(%esp)
65c8182b:	e8 90 99 00 00       	call   65c8b1c0 <_rb_error_arity>
65c81830:	83 ec 1c             	sub    $0x1c,%esp
65c81833:	c7 05 e4 30 c9 65 03 	movl   $0x3,0x65c930e4
65c8183a:	00 00 00 
65c8183d:	c7 04 24 84 e0 c8 65 	movl   $0x65c8e084,(%esp)
65c81844:	e8 6f 99 00 00       	call   65c8b1b8 <_rb_fatal>
65c81849:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c81850:	55                   	push   %ebp
65c81851:	57                   	push   %edi
65c81852:	56                   	push   %esi
65c81853:	53                   	push   %ebx
65c81854:	83 ec 2c             	sub    $0x2c,%esp
65c81857:	a1 cc 30 c9 65       	mov    0x65c930cc,%eax
65c8185c:	85 c0                	test   %eax,%eax
65c8185e:	0f 84 cc 00 00 00    	je     65c81930 <_rgloader_get_const+0x1f0>
65c81864:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c8186b:	00 
65c8186c:	c7 04 24 64 e0 c8 65 	movl   $0x65c8e064,(%esp)
65c81873:	e8 a8 8d 00 00       	call   65c8a620 <__gethwinfo>
65c81878:	85 c0                	test   %eax,%eax
65c8187a:	89 c6                	mov    %eax,%esi
65c8187c:	0f 84 ae 00 00 00    	je     65c81930 <_rgloader_get_const+0x1f0>
65c81882:	a1 cc 30 c9 65       	mov    0x65c930cc,%eax
65c81887:	8d 7c 24 10          	lea    0x10(%esp),%edi
65c8188b:	89 04 24             	mov    %eax,(%esp)
65c8188e:	e8 65 a9 00 00       	call   65c8c1f8 <_strlen>
65c81893:	89 34 24             	mov    %esi,(%esp)
65c81896:	89 c3                	mov    %eax,%ebx
65c81898:	e8 5b a9 00 00       	call   65c8c1f8 <_strlen>
65c8189d:	8d 6c 03 11          	lea    0x11(%ebx,%eax,1),%ebp
65c818a1:	89 2c 24             	mov    %ebp,(%esp)
65c818a4:	e8 d7 97 00 00       	call   65c8b080 <_ruby_xmalloc>
65c818a9:	89 c3                	mov    %eax,%ebx
65c818ab:	c7 00 47 33 6e 69    	movl   $0x696e3347,(%eax)
65c818b1:	c7 40 04 59 6e 4e 33 	movl   $0x334e6e59,0x4(%eax)
65c818b8:	c7 40 08 62 30 32 6e 	movl   $0x6e323062,0x8(%eax)
65c818bf:	c7 40 0c 33 39 6e 62 	movl   $0x626e3933,0xc(%eax)
65c818c6:	c6 40 10 00          	movb   $0x0,0x10(%eax)
65c818ca:	a1 cc 30 c9 65       	mov    0x65c930cc,%eax
65c818cf:	89 44 24 04          	mov    %eax,0x4(%esp)
65c818d3:	8d 43 10             	lea    0x10(%ebx),%eax
65c818d6:	89 04 24             	mov    %eax,(%esp)
65c818d9:	e8 22 a9 00 00       	call   65c8c200 <_strcpy>
65c818de:	89 74 24 04          	mov    %esi,0x4(%esp)
65c818e2:	89 1c 24             	mov    %ebx,(%esp)
65c818e5:	e8 26 a9 00 00       	call   65c8c210 <_strcat>
65c818ea:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c818ee:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c818f2:	89 1c 24             	mov    %ebx,(%esp)
65c818f5:	e8 06 80 00 00       	call   65c89900 <_md5_encode>
65c818fa:	89 3c 24             	mov    %edi,(%esp)
65c818fd:	c7 44 24 04 10 00 00 	movl   $0x10,0x4(%esp)
65c81904:	00 
65c81905:	e8 26 8e 00 00       	call   65c8a730 <_bin2hex>
65c8190a:	85 c0                	test   %eax,%eax
65c8190c:	89 c7                	mov    %eax,%edi
65c8190e:	74 24                	je     65c81934 <_rgloader_get_const+0x1f4>
65c81910:	89 34 24             	mov    %esi,(%esp)
65c81913:	e8 70 97 00 00       	call   65c8b088 <_ruby_xfree>
65c81918:	89 1c 24             	mov    %ebx,(%esp)
65c8191b:	e8 68 97 00 00       	call   65c8b088 <_ruby_xfree>
65c81920:	83 c4 2c             	add    $0x2c,%esp
65c81923:	89 f8                	mov    %edi,%eax
65c81925:	5b                   	pop    %ebx
65c81926:	5e                   	pop    %esi
65c81927:	5f                   	pop    %edi
65c81928:	5d                   	pop    %ebp
65c81929:	c3                   	ret
65c8192a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c81930:	31 ff                	xor    %edi,%edi
65c81932:	eb ec                	jmp    65c81920 <_rgloader_get_const+0x1e0>
65c81934:	e8 f7 fe ff ff       	call   65c81830 <_rgloader_get_const+0xf0>
65c81939:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

65c81940 <_rgloader_get_verification_id>:
65c81940:	53                   	push   %ebx
65c81941:	83 ec 28             	sub    $0x28,%esp
65c81944:	e8 07 ff ff ff       	call   65c81850 <_rgloader_get_const+0x110>
65c81949:	89 c3                	mov    %eax,%ebx
65c8194b:	b8 02 00 00 00       	mov    $0x2,%eax
65c81950:	85 db                	test   %ebx,%ebx
65c81952:	74 18                	je     65c8196c <_rgloader_get_verification_id+0x2c>
65c81954:	89 1c 24             	mov    %ebx,(%esp)
65c81957:	e8 94 97 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c8195c:	89 1c 24             	mov    %ebx,(%esp)
65c8195f:	89 44 24 1c          	mov    %eax,0x1c(%esp)
65c81963:	e8 20 97 00 00       	call   65c8b088 <_ruby_xfree>
65c81968:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c8196c:	83 c4 28             	add    $0x28,%esp
65c8196f:	5b                   	pop    %ebx
65c81970:	c3                   	ret
65c81971:	eb 0d                	jmp    65c81980 <_rgloader_get_mac_addresses>
65c81973:	90                   	nop
65c81974:	90                   	nop
65c81975:	90                   	nop
65c81976:	90                   	nop
65c81977:	90                   	nop
65c81978:	90                   	nop
65c81979:	90                   	nop
65c8197a:	90                   	nop
65c8197b:	90                   	nop
65c8197c:	90                   	nop
65c8197d:	90                   	nop
65c8197e:	90                   	nop
65c8197f:	90                   	nop

65c81980 <_rgloader_get_mac_addresses>:
65c81980:	55                   	push   %ebp
65c81981:	57                   	push   %edi
65c81982:	56                   	push   %esi
65c81983:	53                   	push   %ebx
65c81984:	83 ec 4c             	sub    $0x4c,%esp
65c81987:	c7 04 24 c0 00 00 00 	movl   $0xc0,(%esp)
65c8198e:	c6 44 24 3f 00       	movb   $0x0,0x3f(%esp)
65c81993:	e8 e8 96 00 00       	call   65c8b080 <_ruby_xmalloc>
65c81998:	c7 44 24 04 20 00 00 	movl   $0x20,0x4(%esp)
65c8199f:	00 
65c819a0:	89 04 24             	mov    %eax,(%esp)
65c819a3:	89 c3                	mov    %eax,%ebx
65c819a5:	e8 56 84 00 00       	call   65c89e00 <_get_mac_addresses>
65c819aa:	89 c7                	mov    %eax,%edi
65c819ac:	89 04 24             	mov    %eax,(%esp)
65c819af:	89 44 24 1c          	mov    %eax,0x1c(%esp)
65c819b3:	e8 b8 98 00 00       	call   65c8b270 <_rb_ary_new_capa>
65c819b8:	85 ff                	test   %edi,%edi
65c819ba:	89 44 24 18          	mov    %eax,0x18(%esp)
65c819be:	74 67                	je     65c81a27 <_rgloader_get_mac_addresses+0xa7>
65c819c0:	31 f6                	xor    %esi,%esi
65c819c2:	bd 01 00 00 00       	mov    $0x1,%ebp
65c819c7:	8d 7c 24 2e          	lea    0x2e(%esp),%edi
65c819cb:	eb 06                	jmp    65c819d3 <_rgloader_get_mac_addresses+0x53>
65c819cd:	8d 76 00             	lea    0x0(%esi),%esi
65c819d0:	83 c5 01             	add    $0x1,%ebp
65c819d3:	83 fd 01             	cmp    $0x1,%ebp
65c819d6:	74 5b                	je     65c81a33 <_rgloader_get_mac_addresses+0xb3>
65c819d8:	0f b6 44 2b ff       	movzbl -0x1(%ebx,%ebp,1),%eax
65c819dd:	c6 07 3a             	movb   $0x3a,(%edi)
65c819e0:	c7 44 24 04 c2 e0 c8 	movl   $0x65c8e0c2,0x4(%esp)
65c819e7:	65 
65c819e8:	89 44 24 08          	mov    %eax,0x8(%esp)
65c819ec:	8d 47 01             	lea    0x1(%edi),%eax
65c819ef:	83 c7 03             	add    $0x3,%edi
65c819f2:	89 04 24             	mov    %eax,(%esp)
65c819f5:	e8 26 a8 00 00       	call   65c8c220 <_sprintf>
65c819fa:	83 fd 06             	cmp    $0x6,%ebp
65c819fd:	75 d1                	jne    65c819d0 <_rgloader_get_mac_addresses+0x50>
65c819ff:	8d 44 24 2e          	lea    0x2e(%esp),%eax
65c81a03:	83 c6 01             	add    $0x1,%esi
65c81a06:	83 c3 06             	add    $0x6,%ebx
65c81a09:	89 04 24             	mov    %eax,(%esp)
65c81a0c:	e8 df 96 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c81a11:	89 44 24 04          	mov    %eax,0x4(%esp)
65c81a15:	8b 44 24 18          	mov    0x18(%esp),%eax
65c81a19:	89 04 24             	mov    %eax,(%esp)
65c81a1c:	e8 47 98 00 00       	call   65c8b268 <_rb_ary_push>
65c81a21:	39 74 24 1c          	cmp    %esi,0x1c(%esp)
65c81a25:	75 9b                	jne    65c819c2 <_rgloader_get_mac_addresses+0x42>
65c81a27:	8b 44 24 18          	mov    0x18(%esp),%eax
65c81a2b:	83 c4 4c             	add    $0x4c,%esp
65c81a2e:	5b                   	pop    %ebx
65c81a2f:	5e                   	pop    %esi
65c81a30:	5f                   	pop    %edi
65c81a31:	5d                   	pop    %ebp
65c81a32:	c3                   	ret
65c81a33:	0f b6 03             	movzbl (%ebx),%eax
65c81a36:	89 3c 24             	mov    %edi,(%esp)
65c81a39:	83 c7 02             	add    $0x2,%edi
65c81a3c:	c7 44 24 04 c2 e0 c8 	movl   $0x65c8e0c2,0x4(%esp)
65c81a43:	65 
65c81a44:	89 44 24 08          	mov    %eax,0x8(%esp)
65c81a48:	e8 d3 a7 00 00       	call   65c8c220 <_sprintf>
65c81a4d:	eb 81                	jmp    65c819d0 <_rgloader_get_mac_addresses+0x50>
65c81a4f:	90                   	nop
65c81a50:	56                   	push   %esi
65c81a51:	53                   	push   %ebx
65c81a52:	89 c6                	mov    %eax,%esi
65c81a54:	83 ec 24             	sub    $0x24,%esp
65c81a57:	a1 30 30 c9 65       	mov    0x65c93030,%eax
65c81a5c:	85 c0                	test   %eax,%eax
65c81a5e:	75 1d                	jne    65c81a7d <_rgloader_get_mac_addresses+0xfd>
65c81a60:	c7 44 24 04 03 00 00 	movl   $0x3,0x4(%esp)
65c81a67:	00 
65c81a68:	c7 04 24 c7 e0 c8 65 	movl   $0x65c8e0c7,(%esp)
65c81a6f:	e8 e4 96 00 00       	call   65c8b158 <_rb_intern2>
65c81a74:	85 c0                	test   %eax,%eax
65c81a76:	a3 30 30 c9 65       	mov    %eax,0x65c93030
65c81a7b:	74 e3                	je     65c81a60 <_rgloader_get_mac_addresses+0xe0>
65c81a7d:	89 44 24 04          	mov    %eax,0x4(%esp)
65c81a81:	a1 40 54 c9 65       	mov    0x65c95440,%eax
65c81a86:	8b 00                	mov    (%eax),%eax
65c81a88:	89 04 24             	mov    %eax,(%esp)
65c81a8b:	e8 90 97 00 00       	call   65c8b220 <_rb_const_get>
65c81a90:	83 f8 02             	cmp    $0x2,%eax
65c81a93:	89 c3                	mov    %eax,%ebx
65c81a95:	0f 84 85 00 00 00    	je     65c81b20 <_rgloader_get_mac_addresses+0x1a0>
65c81a9b:	89 34 24             	mov    %esi,(%esp)
65c81a9e:	e8 4d 96 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c81aa3:	89 44 24 1c          	mov    %eax,0x1c(%esp)
65c81aa7:	a1 2c 30 c9 65       	mov    0x65c9302c,%eax
65c81aac:	85 c0                	test   %eax,%eax
65c81aae:	75 1d                	jne    65c81acd <_rgloader_get_mac_addresses+0x14d>
65c81ab0:	c7 44 24 04 02 00 00 	movl   $0x2,0x4(%esp)
65c81ab7:	00 
65c81ab8:	c7 04 24 cb e0 c8 65 	movl   $0x65c8e0cb,(%esp)
65c81abf:	e8 94 96 00 00       	call   65c8b158 <_rb_intern2>
65c81ac4:	85 c0                	test   %eax,%eax
65c81ac6:	a3 2c 30 c9 65       	mov    %eax,0x65c9302c
65c81acb:	74 e3                	je     65c81ab0 <_rgloader_get_mac_addresses+0x130>
65c81acd:	8d 74 24 1c          	lea    0x1c(%esp),%esi
65c81ad1:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c81ad8:	00 
65c81ad9:	89 44 24 04          	mov    %eax,0x4(%esp)
65c81add:	89 1c 24             	mov    %ebx,(%esp)
65c81ae0:	89 74 24 0c          	mov    %esi,0xc(%esp)
65c81ae4:	e8 b7 96 00 00       	call   65c8b1a0 <_rb_funcallv>
65c81ae9:	83 f8 02             	cmp    $0x2,%eax
65c81aec:	89 44 24 1c          	mov    %eax,0x1c(%esp)
65c81af0:	74 2e                	je     65c81b20 <_rgloader_get_mac_addresses+0x1a0>
65c81af2:	85 c0                	test   %eax,%eax
65c81af4:	0f 94 c2             	sete   %dl
65c81af7:	a8 03                	test   $0x3,%al
65c81af9:	75 25                	jne    65c81b20 <_rgloader_get_mac_addresses+0x1a0>
65c81afb:	84 d2                	test   %dl,%dl
65c81afd:	75 21                	jne    65c81b20 <_rgloader_get_mac_addresses+0x1a0>
65c81aff:	8b 00                	mov    (%eax),%eax
65c81b01:	83 e0 1f             	and    $0x1f,%eax
65c81b04:	83 f8 05             	cmp    $0x5,%eax
65c81b07:	75 17                	jne    65c81b20 <_rgloader_get_mac_addresses+0x1a0>
65c81b09:	89 34 24             	mov    %esi,(%esp)
65c81b0c:	e8 d7 95 00 00       	call   65c8b0e8 <_rb_string_value_cstr>
65c81b11:	83 c4 24             	add    $0x24,%esp
65c81b14:	5b                   	pop    %ebx
65c81b15:	5e                   	pop    %esi
65c81b16:	c3                   	ret
65c81b17:	89 f6                	mov    %esi,%esi
65c81b19:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c81b20:	83 c4 24             	add    $0x24,%esp
65c81b23:	31 c0                	xor    %eax,%eax
65c81b25:	5b                   	pop    %ebx
65c81b26:	5e                   	pop    %esi
65c81b27:	c3                   	ret
65c81b28:	90                   	nop
65c81b29:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c81b30:	53                   	push   %ebx
65c81b31:	83 ec 18             	sub    $0x18,%esp
65c81b34:	a1 40 30 c9 65       	mov    0x65c93040,%eax
65c81b39:	85 c0                	test   %eax,%eax
65c81b3b:	74 0a                	je     65c81b47 <_rgloader_get_mac_addresses+0x1c7>
65c81b3d:	c7 05 40 30 c9 65 00 	movl   $0x0,0x65c93040
65c81b44:	00 00 00 
65c81b47:	c7 05 60 30 c9 65 00 	movl   $0x0,0x65c93060
65c81b4e:	00 00 00 
65c81b51:	c7 05 68 30 c9 65 00 	movl   $0x0,0x65c93068
65c81b58:	00 00 00 
65c81b5b:	bb 6c 30 c9 65       	mov    $0x65c9306c,%ebx
65c81b60:	c7 05 c4 30 c9 65 00 	movl   $0x0,0x65c930c4
65c81b67:	00 00 00 
65c81b6a:	c7 05 c8 30 c9 65 00 	movl   $0x0,0x65c930c8
65c81b71:	00 00 00 
65c81b74:	8b 03                	mov    (%ebx),%eax
65c81b76:	85 c0                	test   %eax,%eax
65c81b78:	74 0e                	je     65c81b88 <_rgloader_get_mac_addresses+0x208>
65c81b7a:	89 04 24             	mov    %eax,(%esp)
65c81b7d:	e8 06 95 00 00       	call   65c8b088 <_ruby_xfree>
65c81b82:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
65c81b88:	83 c3 04             	add    $0x4,%ebx
65c81b8b:	81 fb c4 30 c9 65    	cmp    $0x65c930c4,%ebx
65c81b91:	75 e1                	jne    65c81b74 <_rgloader_get_mac_addresses+0x1f4>
65c81b93:	a1 cc 30 c9 65       	mov    0x65c930cc,%eax
65c81b98:	85 c0                	test   %eax,%eax
65c81b9a:	74 12                	je     65c81bae <_rgloader_get_mac_addresses+0x22e>
65c81b9c:	89 04 24             	mov    %eax,(%esp)
65c81b9f:	e8 e4 94 00 00       	call   65c8b088 <_ruby_xfree>
65c81ba4:	c7 05 cc 30 c9 65 00 	movl   $0x0,0x65c930cc
65c81bab:	00 00 00 
65c81bae:	83 c4 18             	add    $0x18,%esp
65c81bb1:	5b                   	pop    %ebx
65c81bb2:	c3                   	ret
65c81bb3:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c81bb9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c81bc0 <_rgloader_load>:
65c81bc0:	55                   	push   %ebp
65c81bc1:	57                   	push   %edi
65c81bc2:	b8 ec 14 00 00       	mov    $0x14ec,%eax
65c81bc7:	56                   	push   %esi
65c81bc8:	53                   	push   %ebx
65c81bc9:	e8 02 a5 00 00       	call   65c8c0d0 <___chkstk_ms>
65c81bce:	bd 08 00 00 00       	mov    $0x8,%ebp
65c81bd3:	29 c4                	sub    %eax,%esp
65c81bd5:	8d 84 24 84 00 00 00 	lea    0x84(%esp),%eax
65c81bdc:	c7 44 24 04 d1 e0 c8 	movl   $0x65c8e0d1,0x4(%esp)
65c81be3:	65 
65c81be4:	c7 44 24 7c 00 00 00 	movl   $0x0,0x7c(%esp)
65c81beb:	00 
65c81bec:	c7 84 24 80 00 00 00 	movl   $0x0,0x80(%esp)
65c81bf3:	00 00 00 00 
65c81bf7:	c7 84 24 84 00 00 00 	movl   $0x0,0x84(%esp)
65c81bfe:	00 00 00 00 
65c81c02:	89 44 24 10          	mov    %eax,0x10(%esp)
65c81c06:	8d 84 24 80 00 00 00 	lea    0x80(%esp),%eax
65c81c0d:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c81c11:	8d 44 24 7c          	lea    0x7c(%esp),%eax
65c81c15:	89 44 24 08          	mov    %eax,0x8(%esp)
65c81c19:	a1 34 30 c9 65       	mov    0x65c93034,%eax
65c81c1e:	89 04 24             	mov    %eax,(%esp)
65c81c21:	e8 f2 a5 00 00       	call   65c8c218 <_sscanf>
65c81c26:	6b 94 24 80 00 00 00 	imul   $0x64,0x80(%esp),%edx
65c81c2d:	64 
65c81c2e:	69 44 24 7c 10 27 00 	imul   $0x2710,0x7c(%esp),%eax
65c81c35:	00 
65c81c36:	83 05 40 30 c9 65 01 	addl   $0x1,0x65c93040
65c81c3d:	01 d0                	add    %edx,%eax
65c81c3f:	03 84 24 84 00 00 00 	add    0x84(%esp),%eax
65c81c46:	a3 e0 30 c9 65       	mov    %eax,0x65c930e0
65c81c4b:	8d 84 24 04 15 00 00 	lea    0x1504(%esp),%eax
65c81c52:	89 04 24             	mov    %eax,(%esp)
65c81c55:	e8 8e 94 00 00       	call   65c8b0e8 <_rb_string_value_cstr>
65c81c5a:	89 04 24             	mov    %eax,(%esp)
65c81c5d:	89 c6                	mov    %eax,%esi
65c81c5f:	e8 94 a5 00 00       	call   65c8c1f8 <_strlen>
65c81c64:	89 04 24             	mov    %eax,(%esp)
65c81c67:	89 c7                	mov    %eax,%edi
65c81c69:	e8 12 4e 00 00       	call   65c86a80 <__base64_decodesize>
65c81c6e:	8d 58 ff             	lea    -0x1(%eax),%ebx
65c81c71:	83 e3 f8             	and    $0xfffffff8,%ebx
65c81c74:	83 c3 16             	add    $0x16,%ebx
65c81c77:	89 1c 24             	mov    %ebx,(%esp)
65c81c7a:	e8 01 94 00 00       	call   65c8b080 <_ruby_xmalloc>
65c81c7f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
65c81c83:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c81c8a:	00 
65c81c8b:	89 c3                	mov    %eax,%ebx
65c81c8d:	89 04 24             	mov    %eax,(%esp)
65c81c90:	89 44 24 5c          	mov    %eax,0x5c(%esp)
65c81c94:	e8 8f a5 00 00       	call   65c8c228 <_memset>
65c81c99:	89 d8                	mov    %ebx,%eax
65c81c9b:	89 34 24             	mov    %esi,(%esp)
65c81c9e:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c81ca2:	83 e0 07             	and    $0x7,%eax
65c81ca5:	29 c5                	sub    %eax,%ebp
65c81ca7:	85 c0                	test   %eax,%eax
65c81ca9:	b8 00 00 00 00       	mov    $0x0,%eax
65c81cae:	0f 44 e8             	cmove  %eax,%ebp
65c81cb1:	31 f6                	xor    %esi,%esi
65c81cb3:	01 dd                	add    %ebx,%ebp
65c81cb5:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c81cb9:	89 6c 24 30          	mov    %ebp,0x30(%esp)
65c81cbd:	e8 8e 4f 00 00       	call   65c86c50 <__base64_decode>
65c81cc2:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
65c81cc9:	00 
65c81cca:	89 44 24 04          	mov    %eax,0x4(%esp)
65c81cce:	89 2c 24             	mov    %ebp,(%esp)
65c81cd1:	89 44 24 34          	mov    %eax,0x34(%esp)
65c81cd5:	e8 f6 2a 00 00       	call   65c847d0 <_mstream_open_ex>
65c81cda:	c7 44 24 38 00 00 00 	movl   $0x0,0x38(%esp)
65c81ce1:	00 
65c81ce2:	89 c3                	mov    %eax,%ebx
65c81ce4:	c7 44 24 44 00 00 00 	movl   $0x0,0x44(%esp)
65c81ceb:	00 
65c81cec:	c7 44 24 40 00 00 00 	movl   $0x0,0x40(%esp)
65c81cf3:	00 
65c81cf4:	c7 44 24 58 00 00 00 	movl   $0x0,0x58(%esp)
65c81cfb:	00 
65c81cfc:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%esp)
65c81d03:	00 
65c81d04:	89 1c 24             	mov    %ebx,(%esp)
65c81d07:	e8 84 31 00 00       	call   65c84e90 <__decode_char>
65c81d0c:	3c ff                	cmp    $0xff,%al
65c81d0e:	0f 84 7e 01 00 00    	je     65c81e92 <_rgloader_load+0x2d2>
65c81d14:	3c 02                	cmp    $0x2,%al
65c81d16:	0f 84 a4 00 00 00    	je     65c81dc0 <_rgloader_load+0x200>
65c81d1c:	76 52                	jbe    65c81d70 <_rgloader_load+0x1b0>
65c81d1e:	3c 04                	cmp    $0x4,%al
65c81d20:	0f 84 ba 00 00 00    	je     65c81de0 <_rgloader_load+0x220>
65c81d26:	72 78                	jb     65c81da0 <_rgloader_load+0x1e0>
65c81d28:	3c 80                	cmp    $0x80,%al
65c81d2a:	75 21                	jne    65c81d4d <_rgloader_load+0x18d>
65c81d2c:	89 1c 24             	mov    %ebx,(%esp)
65c81d2f:	e8 ac 31 00 00       	call   65c84ee0 <__decode_long>
65c81d34:	85 c0                	test   %eax,%eax
65c81d36:	74 15                	je     65c81d4d <_rgloader_load+0x18d>
65c81d38:	89 c7                	mov    %eax,%edi
65c81d3a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c81d40:	89 1c 24             	mov    %ebx,(%esp)
65c81d43:	e8 48 31 00 00       	call   65c84e90 <__decode_char>
65c81d48:	83 ef 01             	sub    $0x1,%edi
65c81d4b:	75 f3                	jne    65c81d40 <_rgloader_load+0x180>
65c81d4d:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c81d52:	85 c0                	test   %eax,%eax
65c81d54:	74 ae                	je     65c81d04 <_rgloader_load+0x144>
65c81d56:	89 1c 24             	mov    %ebx,(%esp)
65c81d59:	e8 d2 2a 00 00       	call   65c84830 <_mstream_close>
65c81d5e:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c81d62:	e9 57 05 00 00       	jmp    65c822be <_rgloader_load+0x6fe>
65c81d67:	89 f6                	mov    %esi,%esi
65c81d69:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c81d70:	84 c0                	test   %al,%al
65c81d72:	0f 84 88 00 00 00    	je     65c81e00 <_rgloader_load+0x240>
65c81d78:	3c 01                	cmp    $0x1,%al
65c81d7a:	75 d1                	jne    65c81d4d <_rgloader_load+0x18d>
65c81d7c:	89 1c 24             	mov    %ebx,(%esp)
65c81d7f:	e8 5c 31 00 00       	call   65c84ee0 <__decode_long>
65c81d84:	89 44 24 58          	mov    %eax,0x58(%esp)
65c81d88:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c81d8d:	c7 44 24 40 01 00 00 	movl   $0x1,0x40(%esp)
65c81d94:	00 
65c81d95:	85 c0                	test   %eax,%eax
65c81d97:	0f 84 67 ff ff ff    	je     65c81d04 <_rgloader_load+0x144>
65c81d9d:	eb b7                	jmp    65c81d56 <_rgloader_load+0x196>
65c81d9f:	90                   	nop
65c81da0:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c81da5:	c7 44 24 38 01 00 00 	movl   $0x1,0x38(%esp)
65c81dac:	00 
65c81dad:	85 c0                	test   %eax,%eax
65c81daf:	0f 84 4f ff ff ff    	je     65c81d04 <_rgloader_load+0x144>
65c81db5:	eb 9f                	jmp    65c81d56 <_rgloader_load+0x196>
65c81db7:	89 f6                	mov    %esi,%esi
65c81db9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c81dc0:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c81dc5:	c7 44 24 44 01 00 00 	movl   $0x1,0x44(%esp)
65c81dcc:	00 
65c81dcd:	85 c0                	test   %eax,%eax
65c81dcf:	0f 84 2f ff ff ff    	je     65c81d04 <_rgloader_load+0x144>
65c81dd5:	e9 7c ff ff ff       	jmp    65c81d56 <_rgloader_load+0x196>
65c81dda:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c81de0:	89 1c 24             	mov    %ebx,(%esp)
65c81de3:	e8 f8 30 00 00       	call   65c84ee0 <__decode_long>
65c81de8:	89 44 24 2c          	mov    %eax,0x2c(%esp)
65c81dec:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c81df1:	85 c0                	test   %eax,%eax
65c81df3:	0f 84 0b ff ff ff    	je     65c81d04 <_rgloader_load+0x144>
65c81df9:	e9 58 ff ff ff       	jmp    65c81d56 <_rgloader_load+0x196>
65c81dfe:	66 90                	xchg   %ax,%ax
65c81e00:	89 1c 24             	mov    %ebx,(%esp)
65c81e03:	e8 d8 30 00 00       	call   65c84ee0 <__decode_long>
65c81e08:	83 f8 05             	cmp    $0x5,%eax
65c81e0b:	89 c6                	mov    %eax,%esi
65c81e0d:	0f 8f cc 23 00 00    	jg     65c841df <_rgloader_load+0x261f>
65c81e13:	e8 e0 92 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c81e18:	89 04 24             	mov    %eax,(%esp)
65c81e1b:	e8 d0 92 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c81e20:	89 44 24 04          	mov    %eax,0x4(%esp)
65c81e24:	89 c5                	mov    %eax,%ebp
65c81e26:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c81e2b:	89 04 24             	mov    %eax,(%esp)
65c81e2e:	e8 55 93 00 00       	call   65c8b188 <_rb_hash_aref>
65c81e33:	c7 04 24 da e0 c8 65 	movl   $0x65c8e0da,(%esp)
65c81e3a:	89 c7                	mov    %eax,%edi
65c81e3c:	e8 af 92 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c81e41:	83 ff 02             	cmp    $0x2,%edi
65c81e44:	89 c2                	mov    %eax,%edx
65c81e46:	0f 84 95 09 00 00    	je     65c827e1 <_rgloader_load+0xc21>
65c81e4c:	81 fe ff ff ff 3f    	cmp    $0x3fffffff,%esi
65c81e52:	77 2c                	ja     65c81e80 <_rgloader_load+0x2c0>
65c81e54:	8d 44 36 01          	lea    0x1(%esi,%esi,1),%eax
65c81e58:	89 44 24 08          	mov    %eax,0x8(%esp)
65c81e5c:	89 54 24 04          	mov    %edx,0x4(%esp)
65c81e60:	89 3c 24             	mov    %edi,(%esp)
65c81e63:	e8 18 93 00 00       	call   65c8b180 <_rb_hash_aset>
65c81e68:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c81e6d:	85 c0                	test   %eax,%eax
65c81e6f:	0f 84 8f fe ff ff    	je     65c81d04 <_rgloader_load+0x144>
65c81e75:	e9 dc fe ff ff       	jmp    65c81d56 <_rgloader_load+0x196>
65c81e7a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c81e80:	89 34 24             	mov    %esi,(%esp)
65c81e83:	89 54 24 28          	mov    %edx,0x28(%esp)
65c81e87:	e8 44 92 00 00       	call   65c8b0d0 <_rb_uint2big>
65c81e8c:	8b 54 24 28          	mov    0x28(%esp),%edx
65c81e90:	eb c6                	jmp    65c81e58 <_rgloader_load+0x298>
65c81e92:	8b 43 08             	mov    0x8(%ebx),%eax
65c81e95:	8b 6c 24 30          	mov    0x30(%esp),%ebp
65c81e99:	89 74 24 64          	mov    %esi,0x64(%esp)
65c81e9d:	8b 4c 24 34          	mov    0x34(%esp),%ecx
65c81ea1:	8b 74 24 2c          	mov    0x2c(%esp),%esi
65c81ea5:	89 1c 24             	mov    %ebx,(%esp)
65c81ea8:	31 db                	xor    %ebx,%ebx
65c81eaa:	01 c5                	add    %eax,%ebp
65c81eac:	29 c1                	sub    %eax,%ecx
65c81eae:	8d 54 35 00          	lea    0x0(%ebp,%esi,1),%edx
65c81eb2:	89 4c 24 4c          	mov    %ecx,0x4c(%esp)
65c81eb6:	29 f1                	sub    %esi,%ecx
65c81eb8:	89 4c 24 6c          	mov    %ecx,0x6c(%esp)
65c81ebc:	89 54 24 68          	mov    %edx,0x68(%esp)
65c81ec0:	e8 6b 29 00 00       	call   65c84830 <_mstream_close>
65c81ec5:	89 34 24             	mov    %esi,(%esp)
65c81ec8:	e8 b3 91 00 00       	call   65c8b080 <_ruby_xmalloc>
65c81ecd:	89 74 24 08          	mov    %esi,0x8(%esp)
65c81ed1:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c81ed5:	be a8 d0 c8 65       	mov    $0x65c8d0a8,%esi
65c81eda:	89 04 24             	mov    %eax,(%esp)
65c81edd:	89 44 24 48          	mov    %eax,0x48(%esp)
65c81ee1:	e8 4a a3 00 00       	call   65c8c230 <_memcpy>
65c81ee6:	0f b6 44 24 38       	movzbl 0x38(%esp),%eax
65c81eeb:	c7 44 24 50 00 00 00 	movl   $0x0,0x50(%esp)
65c81ef2:	00 
65c81ef3:	c7 44 24 3c 00 00 00 	movl   $0x0,0x3c(%esp)
65c81efa:	00 
65c81efb:	c7 44 24 34 00 00 00 	movl   $0x0,0x34(%esp)
65c81f02:	00 
65c81f03:	83 e0 01             	and    $0x1,%eax
65c81f06:	88 44 24 54          	mov    %al,0x54(%esp)
65c81f0a:	e9 0e 01 00 00       	jmp    65c8201d <_rgloader_load+0x45d>
65c81f0f:	90                   	nop
65c81f10:	8b 44 24 44          	mov    0x44(%esp),%eax
65c81f14:	31 ff                	xor    %edi,%edi
65c81f16:	85 c0                	test   %eax,%eax
65c81f18:	0f 85 d2 01 00 00    	jne    65c820f0 <_rgloader_load+0x530>
65c81f1e:	8b 44 24 38          	mov    0x38(%esp),%eax
65c81f22:	85 c0                	test   %eax,%eax
65c81f24:	0f 85 14 02 00 00    	jne    65c8213e <_rgloader_load+0x57e>
65c81f2a:	85 db                	test   %ebx,%ebx
65c81f2c:	74 08                	je     65c81f36 <_rgloader_load+0x376>
65c81f2e:	89 1c 24             	mov    %ebx,(%esp)
65c81f31:	e8 52 91 00 00       	call   65c8b088 <_ruby_xfree>
65c81f36:	8b 5c 24 28          	mov    0x28(%esp),%ebx
65c81f3a:	83 c3 01             	add    $0x1,%ebx
65c81f3d:	89 1c 24             	mov    %ebx,(%esp)
65c81f40:	e8 3b 91 00 00       	call   65c8b080 <_ruby_xmalloc>
65c81f45:	89 c3                	mov    %eax,%ebx
65c81f47:	8b 06                	mov    (%esi),%eax
65c81f49:	89 1c 24             	mov    %ebx,(%esp)
65c81f4c:	89 44 24 04          	mov    %eax,0x4(%esp)
65c81f50:	e8 ab a2 00 00       	call   65c8c200 <_strcpy>
65c81f55:	80 7c 24 30 00       	cmpb   $0x0,0x30(%esp)
65c81f5a:	0f 85 25 02 00 00    	jne    65c82185 <_rgloader_load+0x5c5>
65c81f60:	89 f8                	mov    %edi,%eax
65c81f62:	84 c0                	test   %al,%al
65c81f64:	0f 85 06 02 00 00    	jne    65c82170 <_rgloader_load+0x5b0>
65c81f6a:	8b 7c 24 3c          	mov    0x3c(%esp),%edi
65c81f6e:	85 ff                	test   %edi,%edi
65c81f70:	74 1b                	je     65c81f8d <_rgloader_load+0x3cd>
65c81f72:	80 7c 24 54 00       	cmpb   $0x0,0x54(%esp)
65c81f77:	74 14                	je     65c81f8d <_rgloader_load+0x3cd>
65c81f79:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c81f7d:	89 1c 24             	mov    %ebx,(%esp)
65c81f80:	e8 8b a2 00 00       	call   65c8c210 <_strcat>
65c81f85:	89 3c 24             	mov    %edi,(%esp)
65c81f88:	e8 fb 90 00 00       	call   65c8b088 <_ruby_xfree>
65c81f8d:	89 1c 24             	mov    %ebx,(%esp)
65c81f90:	e8 63 a2 00 00       	call   65c8c1f8 <_strlen>
65c81f95:	89 44 24 08          	mov    %eax,0x8(%esp)
65c81f99:	8d 84 24 98 04 00 00 	lea    0x498(%esp),%eax
65c81fa0:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c81fa4:	89 04 24             	mov    %eax,(%esp)
65c81fa7:	e8 64 4d 00 00       	call   65c86d10 <_bf_init>
65c81fac:	8b 44 24 2c          	mov    0x2c(%esp),%eax
65c81fb0:	8d 8c 24 98 04 00 00 	lea    0x498(%esp),%ecx
65c81fb7:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c81fbb:	89 0c 24             	mov    %ecx,(%esp)
65c81fbe:	89 44 24 08          	mov    %eax,0x8(%esp)
65c81fc2:	e8 49 58 00 00       	call   65c87810 <_bf_decrypt_buffer>
65c81fc7:	8b 44 24 4c          	mov    0x4c(%esp),%eax
65c81fcb:	39 45 04             	cmp    %eax,0x4(%ebp)
65c81fce:	8b 4d 00             	mov    0x0(%ebp),%ecx
65c81fd1:	c7 45 00 00 00 00 00 	movl   $0x0,0x0(%ebp)
65c81fd8:	89 c7                	mov    %eax,%edi
65c81fda:	0f 46 7d 04          	cmovbe 0x4(%ebp),%edi
65c81fde:	89 2c 24             	mov    %ebp,(%esp)
65c81fe1:	89 4c 24 28          	mov    %ecx,0x28(%esp)
65c81fe5:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c81fe9:	e8 c2 5b 00 00       	call   65c87bb0 <__crc32>
65c81fee:	39 44 24 28          	cmp    %eax,0x28(%esp)
65c81ff2:	0f 84 c8 01 00 00    	je     65c821c0 <_rgloader_load+0x600>
65c81ff8:	8b 44 24 2c          	mov    0x2c(%esp),%eax
65c81ffc:	83 c6 04             	add    $0x4,%esi
65c81fff:	89 2c 24             	mov    %ebp,(%esp)
65c82002:	89 44 24 08          	mov    %eax,0x8(%esp)
65c82006:	8b 44 24 48          	mov    0x48(%esp),%eax
65c8200a:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8200e:	e8 1d a2 00 00       	call   65c8c230 <_memcpy>
65c82013:	8b 06                	mov    (%esi),%eax
65c82015:	85 c0                	test   %eax,%eax
65c82017:	0f 84 a3 01 00 00    	je     65c821c0 <_rgloader_load+0x600>
65c8201d:	8b 06                	mov    (%esi),%eax
65c8201f:	89 04 24             	mov    %eax,(%esp)
65c82022:	e8 d1 a1 00 00       	call   65c8c1f8 <_strlen>
65c82027:	89 c7                	mov    %eax,%edi
65c82029:	89 44 24 28          	mov    %eax,0x28(%esp)
65c8202d:	8b 44 24 40          	mov    0x40(%esp),%eax
65c82031:	c6 44 24 30 00       	movb   $0x0,0x30(%esp)
65c82036:	85 c0                	test   %eax,%eax
65c82038:	0f 84 d2 fe ff ff    	je     65c81f10 <_rgloader_load+0x350>
65c8203e:	b8 f3 e0 c8 65       	mov    $0x65c8e0f3,%eax
65c82043:	e8 08 fa ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c82048:	85 c0                	test   %eax,%eax
65c8204a:	0f 84 a4 11 00 00    	je     65c831f4 <_rgloader_load+0x1634>
65c82050:	8d 94 24 a0 00 00 00 	lea    0xa0(%esp),%edx
65c82057:	8d 8c 24 94 00 00 00 	lea    0x94(%esp),%ecx
65c8205e:	c7 44 24 04 0a e1 c8 	movl   $0x65c8e10a,0x4(%esp)
65c82065:	65 
65c82066:	89 04 24             	mov    %eax,(%esp)
65c82069:	89 54 24 14          	mov    %edx,0x14(%esp)
65c8206d:	8d 94 24 9c 00 00 00 	lea    0x9c(%esp),%edx
65c82074:	89 4c 24 08          	mov    %ecx,0x8(%esp)
65c82078:	89 54 24 10          	mov    %edx,0x10(%esp)
65c8207c:	8d 94 24 98 00 00 00 	lea    0x98(%esp),%edx
65c82083:	89 54 24 0c          	mov    %edx,0xc(%esp)
65c82087:	e8 8c a1 00 00       	call   65c8c218 <_sscanf>
65c8208c:	83 f8 04             	cmp    $0x4,%eax
65c8208f:	c6 44 24 30 00       	movb   $0x0,0x30(%esp)
65c82094:	c7 44 24 50 00 00 00 	movl   $0x0,0x50(%esp)
65c8209b:	00 
65c8209c:	75 3d                	jne    65c820db <_rgloader_load+0x51b>
65c8209e:	8b 84 24 94 00 00 00 	mov    0x94(%esp),%eax
65c820a5:	0f b6 94 24 a0 00 00 	movzbl 0xa0(%esp),%edx
65c820ac:	00 
65c820ad:	c1 e0 18             	shl    $0x18,%eax
65c820b0:	09 c2                	or     %eax,%edx
65c820b2:	8b 84 24 98 00 00 00 	mov    0x98(%esp),%eax
65c820b9:	c1 e0 10             	shl    $0x10,%eax
65c820bc:	25 00 00 ff 00       	and    $0xff0000,%eax
65c820c1:	09 d0                	or     %edx,%eax
65c820c3:	8b 94 24 9c 00 00 00 	mov    0x9c(%esp),%edx
65c820ca:	c1 e2 08             	shl    $0x8,%edx
65c820cd:	0f b7 d2             	movzwl %dx,%edx
65c820d0:	09 d0                	or     %edx,%eax
65c820d2:	89 44 24 50          	mov    %eax,0x50(%esp)
65c820d6:	0f 95 44 24 30       	setne  0x30(%esp)
65c820db:	8d 47 08             	lea    0x8(%edi),%eax
65c820de:	31 ff                	xor    %edi,%edi
65c820e0:	89 44 24 28          	mov    %eax,0x28(%esp)
65c820e4:	8b 44 24 44          	mov    0x44(%esp),%eax
65c820e8:	85 c0                	test   %eax,%eax
65c820ea:	0f 84 2e fe ff ff    	je     65c81f1e <_rgloader_load+0x35e>
65c820f0:	b8 16 e1 c8 65       	mov    $0x65c8e116,%eax
65c820f5:	e8 56 f9 ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c820fa:	85 c0                	test   %eax,%eax
65c820fc:	89 44 24 34          	mov    %eax,0x34(%esp)
65c82100:	0f 84 d3 10 00 00    	je     65c831d9 <_rgloader_load+0x1619>
65c82106:	c7 44 24 04 3a 00 00 	movl   $0x3a,0x4(%esp)
65c8210d:	00 
65c8210e:	89 04 24             	mov    %eax,(%esp)
65c82111:	e8 f2 a0 00 00       	call   65c8c208 <_strchr>
65c82116:	85 c0                	test   %eax,%eax
65c82118:	74 03                	je     65c8211d <_rgloader_load+0x55d>
65c8211a:	c6 00 00             	movb   $0x0,(%eax)
65c8211d:	8b 44 24 34          	mov    0x34(%esp),%eax
65c82121:	bf 01 00 00 00       	mov    $0x1,%edi
65c82126:	89 04 24             	mov    %eax,(%esp)
65c82129:	e8 ca a0 00 00       	call   65c8c1f8 <_strlen>
65c8212e:	01 44 24 28          	add    %eax,0x28(%esp)
65c82132:	8b 44 24 38          	mov    0x38(%esp),%eax
65c82136:	85 c0                	test   %eax,%eax
65c82138:	0f 84 ec fd ff ff    	je     65c81f2a <_rgloader_load+0x36a>
65c8213e:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c82145:	00 
65c82146:	c7 04 24 64 e0 c8 65 	movl   $0x65c8e064,(%esp)
65c8214d:	e8 ce 84 00 00       	call   65c8a620 <__gethwinfo>
65c82152:	85 c0                	test   %eax,%eax
65c82154:	89 44 24 3c          	mov    %eax,0x3c(%esp)
65c82158:	0f 84 cc fd ff ff    	je     65c81f2a <_rgloader_load+0x36a>
65c8215e:	89 04 24             	mov    %eax,(%esp)
65c82161:	e8 92 a0 00 00       	call   65c8c1f8 <_strlen>
65c82166:	01 44 24 28          	add    %eax,0x28(%esp)
65c8216a:	e9 bb fd ff ff       	jmp    65c81f2a <_rgloader_load+0x36a>
65c8216f:	90                   	nop
65c82170:	8b 44 24 34          	mov    0x34(%esp),%eax
65c82174:	89 1c 24             	mov    %ebx,(%esp)
65c82177:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8217b:	e8 90 a0 00 00       	call   65c8c210 <_strcat>
65c82180:	e9 e5 fd ff ff       	jmp    65c81f6a <_rgloader_load+0x3aa>
65c82185:	8b 44 24 58          	mov    0x58(%esp),%eax
65c82189:	23 44 24 50          	and    0x50(%esp),%eax
65c8218d:	c7 44 24 04 2c e1 c8 	movl   $0x65c8e12c,0x4(%esp)
65c82194:	65 
65c82195:	89 44 24 08          	mov    %eax,0x8(%esp)
65c82199:	8d 84 24 94 00 00 00 	lea    0x94(%esp),%eax
65c821a0:	89 04 24             	mov    %eax,(%esp)
65c821a3:	e8 78 a0 00 00       	call   65c8c220 <_sprintf>
65c821a8:	8d 84 24 94 00 00 00 	lea    0x94(%esp),%eax
65c821af:	89 1c 24             	mov    %ebx,(%esp)
65c821b2:	89 44 24 04          	mov    %eax,0x4(%esp)
65c821b6:	e8 55 a0 00 00       	call   65c8c210 <_strcat>
65c821bb:	e9 a0 fd ff ff       	jmp    65c81f60 <_rgloader_load+0x3a0>
65c821c0:	8b 44 24 48          	mov    0x48(%esp),%eax
65c821c4:	89 5c 24 44          	mov    %ebx,0x44(%esp)
65c821c8:	89 fb                	mov    %edi,%ebx
65c821ca:	89 04 24             	mov    %eax,(%esp)
65c821cd:	e8 b6 8e 00 00       	call   65c8b088 <_ruby_xfree>
65c821d2:	8b 06                	mov    (%esi),%eax
65c821d4:	85 c0                	test   %eax,%eax
65c821d6:	0f 84 d6 1f 00 00    	je     65c841b2 <_rgloader_load+0x25f2>
65c821dc:	8b 7d 08             	mov    0x8(%ebp),%edi
65c821df:	85 ff                	test   %edi,%edi
65c821e1:	0f 85 86 06 00 00    	jne    65c8286d <_rgloader_load+0xcad>
65c821e7:	8d 7b f1             	lea    -0xf(%ebx),%edi
65c821ea:	89 3c 24             	mov    %edi,(%esp)
65c821ed:	e8 8e 8e 00 00       	call   65c8b080 <_ruby_xmalloc>
65c821f2:	89 c1                	mov    %eax,%ecx
65c821f4:	89 44 24 40          	mov    %eax,0x40(%esp)
65c821f8:	8d 45 0c             	lea    0xc(%ebp),%eax
65c821fb:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c821ff:	89 0c 24             	mov    %ecx,(%esp)
65c82202:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82206:	e8 25 a0 00 00       	call   65c8c230 <_memcpy>
65c8220b:	8b 44 24 40          	mov    0x40(%esp),%eax
65c8220f:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
65c82216:	00 
65c82217:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c8221b:	89 04 24             	mov    %eax,(%esp)
65c8221e:	e8 ad 25 00 00       	call   65c847d0 <_mstream_open_ex>
65c82223:	c7 44 24 54 00 00 00 	movl   $0x0,0x54(%esp)
65c8222a:	00 
65c8222b:	89 44 24 28          	mov    %eax,0x28(%esp)
65c8222f:	c7 44 24 30 00 00 00 	movl   $0x0,0x30(%esp)
65c82236:	00 
65c82237:	c7 44 24 4c 00 00 00 	movl   $0x0,0x4c(%esp)
65c8223e:	00 
65c8223f:	c7 44 24 58 00 00 00 	movl   $0x0,0x58(%esp)
65c82246:	00 
65c82247:	c7 44 24 48 00 00 00 	movl   $0x0,0x48(%esp)
65c8224e:	00 
65c8224f:	90                   	nop
65c82250:	8b 44 24 28          	mov    0x28(%esp),%eax
65c82254:	89 04 24             	mov    %eax,(%esp)
65c82257:	e8 34 2c 00 00       	call   65c84e90 <__decode_char>
65c8225c:	3c ff                	cmp    $0xff,%al
65c8225e:	0f 84 4c 04 00 00    	je     65c826b0 <_rgloader_load+0xaf0>
65c82264:	3c 0c                	cmp    $0xc,%al
65c82266:	77 18                	ja     65c82280 <_rgloader_load+0x6c0>
65c82268:	0f b6 c0             	movzbl %al,%eax
65c8226b:	ff 24 85 94 e1 c8 65 	jmp    *0x65c8e194(,%eax,4)
65c82272:	8b 44 24 28          	mov    0x28(%esp),%eax
65c82276:	89 04 24             	mov    %eax,(%esp)
65c82279:	e8 82 2e 00 00       	call   65c85100 <__decode_str_noalloc>
65c8227e:	66 90                	xchg   %ax,%ax
65c82280:	8b 1d e4 30 c9 65    	mov    0x65c930e4,%ebx
65c82286:	85 db                	test   %ebx,%ebx
65c82288:	74 c6                	je     65c82250 <_rgloader_load+0x690>
65c8228a:	8b 44 24 28          	mov    0x28(%esp),%eax
65c8228e:	89 04 24             	mov    %eax,(%esp)
65c82291:	e8 9a 25 00 00       	call   65c84830 <_mstream_close>
65c82296:	8b 44 24 30          	mov    0x30(%esp),%eax
65c8229a:	89 04 24             	mov    %eax,(%esp)
65c8229d:	e8 3e 69 00 00       	call   65c88be0 <_free_license>
65c822a2:	8b 44 24 40          	mov    0x40(%esp),%eax
65c822a6:	89 04 24             	mov    %eax,(%esp)
65c822a9:	e8 da 8d 00 00       	call   65c8b088 <_ruby_xfree>
65c822ae:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c822b2:	89 04 24             	mov    %eax,(%esp)
65c822b5:	e8 ce 8d 00 00       	call   65c8b088 <_ruby_xfree>
65c822ba:	8b 44 24 44          	mov    0x44(%esp),%eax
65c822be:	89 04 24             	mov    %eax,(%esp)
65c822c1:	e8 c2 8d 00 00       	call   65c8b088 <_ruby_xfree>
65c822c6:	e9 6b 0c 00 00       	jmp    65c82f36 <_rgloader_load+0x1376>
65c822cb:	90                   	nop
65c822cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c822d0:	8b 44 24 28          	mov    0x28(%esp),%eax
65c822d4:	89 04 24             	mov    %eax,(%esp)
65c822d7:	e8 04 2d 00 00       	call   65c84fe0 <__decode_str>
65c822dc:	85 c0                	test   %eax,%eax
65c822de:	89 c3                	mov    %eax,%ebx
65c822e0:	74 9e                	je     65c82280 <_rgloader_load+0x6c0>
65c822e2:	89 04 24             	mov    %eax,(%esp)
65c822e5:	e8 fe 8e 00 00       	call   65c8b1e8 <_rb_enc_find_index>
65c822ea:	85 c0                	test   %eax,%eax
65c822ec:	0f 88 80 1e 00 00    	js     65c84172 <_rgloader_load+0x25b2>
65c822f2:	89 04 24             	mov    %eax,(%esp)
65c822f5:	e8 e6 8e 00 00       	call   65c8b1e0 <_rb_enc_from_index>
65c822fa:	89 1c 24             	mov    %ebx,(%esp)
65c822fd:	a3 20 30 c9 65       	mov    %eax,0x65c93020
65c82302:	e8 81 8d 00 00       	call   65c8b088 <_ruby_xfree>
65c82307:	e9 74 ff ff ff       	jmp    65c82280 <_rgloader_load+0x6c0>
65c8230c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c82310:	8b 44 24 28          	mov    0x28(%esp),%eax
65c82314:	89 04 24             	mov    %eax,(%esp)
65c82317:	e8 c4 2b 00 00       	call   65c84ee0 <__decode_long>
65c8231c:	89 44 24 60          	mov    %eax,0x60(%esp)
65c82320:	e8 f3 8e 00 00       	call   65c8b218 <_rb_current_realfilepath>
65c82325:	83 f8 02             	cmp    $0x2,%eax
65c82328:	0f 84 52 ff ff ff    	je     65c82280 <_rgloader_load+0x6c0>
65c8232e:	f7 00 00 20 00 00    	testl  $0x2000,(%eax)
65c82334:	8d 58 0c             	lea    0xc(%eax),%ebx
65c82337:	74 0b                	je     65c82344 <_rgloader_load+0x784>
65c82339:	8b 58 0c             	mov    0xc(%eax),%ebx
65c8233c:	85 db                	test   %ebx,%ebx
65c8233e:	0f 84 e9 0e 00 00    	je     65c8322d <_rgloader_load+0x166d>
65c82344:	a1 24 d0 c8 65       	mov    0x65c8d024,%eax
65c82349:	89 04 24             	mov    %eax,(%esp)
65c8234c:	e8 a7 9e 00 00       	call   65c8c1f8 <_strlen>
65c82351:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
65c82358:	00 
65c82359:	89 1c 24             	mov    %ebx,(%esp)
65c8235c:	89 44 24 3c          	mov    %eax,0x3c(%esp)
65c82360:	e8 43 8d 00 00       	call   65c8b0a8 <_rb_w32_uopen>
65c82365:	83 f8 ff             	cmp    $0xffffffff,%eax
65c82368:	89 44 24 38          	mov    %eax,0x38(%esp)
65c8236c:	0f 84 98 04 00 00    	je     65c8280a <_rgloader_load+0xc4a>
65c82372:	31 db                	xor    %ebx,%ebx
65c82374:	31 f6                	xor    %esi,%esi
65c82376:	31 ed                	xor    %ebp,%ebp
65c82378:	e9 9b 00 00 00       	jmp    65c82418 <_rgloader_load+0x858>
65c8237d:	8d 76 00             	lea    0x0(%esi),%esi
65c82380:	8d 86 01 04 00 00    	lea    0x401(%esi),%eax
65c82386:	89 2c 24             	mov    %ebp,(%esp)
65c82389:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8238d:	e8 de 8c 00 00       	call   65c8b070 <_ruby_xrealloc>
65c82392:	89 c5                	mov    %eax,%ebp
65c82394:	8b 44 24 38          	mov    0x38(%esp),%eax
65c82398:	8d 54 1d 00          	lea    0x0(%ebp,%ebx,1),%edx
65c8239c:	c7 44 24 08 00 04 00 	movl   $0x400,0x8(%esp)
65c823a3:	00 
65c823a4:	81 c6 00 04 00 00    	add    $0x400,%esi
65c823aa:	89 54 24 04          	mov    %edx,0x4(%esp)
65c823ae:	89 54 24 2c          	mov    %edx,0x2c(%esp)
65c823b2:	89 04 24             	mov    %eax,(%esp)
65c823b5:	e8 f6 8c 00 00       	call   65c8b0b0 <_rb_w32_read>
65c823ba:	8b 54 24 2c          	mov    0x2c(%esp),%edx
65c823be:	89 c7                	mov    %eax,%edi
65c823c0:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c823c4:	c6 44 35 00 00       	movb   $0x0,0x0(%ebp,%esi,1)
65c823c9:	29 c2                	sub    %eax,%edx
65c823cb:	39 d8                	cmp    %ebx,%eax
65c823cd:	a1 24 d0 c8 65       	mov    0x65c8d024,%eax
65c823d2:	0f 43 d5             	cmovae %ebp,%edx
65c823d5:	01 fb                	add    %edi,%ebx
65c823d7:	89 14 24             	mov    %edx,(%esp)
65c823da:	89 54 24 2c          	mov    %edx,0x2c(%esp)
65c823de:	89 44 24 04          	mov    %eax,0x4(%esp)
65c823e2:	e8 f9 9d 00 00       	call   65c8c1e0 <_strstr>
65c823e7:	85 c0                	test   %eax,%eax
65c823e9:	8b 54 24 2c          	mov    0x2c(%esp),%edx
65c823ed:	0f 85 3f 05 00 00    	jne    65c82932 <_rgloader_load+0xd72>
65c823f3:	a1 20 d0 c8 65       	mov    0x65c8d020,%eax
65c823f8:	89 14 24             	mov    %edx,(%esp)
65c823fb:	89 44 24 04          	mov    %eax,0x4(%esp)
65c823ff:	e8 dc 9d 00 00       	call   65c8c1e0 <_strstr>
65c82404:	85 c0                	test   %eax,%eax
65c82406:	0f 85 6e 0d 00 00    	jne    65c8317a <_rgloader_load+0x15ba>
65c8240c:	81 ff 00 04 00 00    	cmp    $0x400,%edi
65c82412:	0f 85 6f 0d 00 00    	jne    65c83187 <_rgloader_load+0x15c7>
65c82418:	85 ed                	test   %ebp,%ebp
65c8241a:	0f 85 60 ff ff ff    	jne    65c82380 <_rgloader_load+0x7c0>
65c82420:	c7 04 24 01 04 00 00 	movl   $0x401,(%esp)
65c82427:	e8 54 8c 00 00       	call   65c8b080 <_ruby_xmalloc>
65c8242c:	89 c5                	mov    %eax,%ebp
65c8242e:	e9 61 ff ff ff       	jmp    65c82394 <_rgloader_load+0x7d4>
65c82433:	c7 05 64 30 c9 65 01 	movl   $0x1,0x65c93064
65c8243a:	00 00 00 
65c8243d:	e9 3e fe ff ff       	jmp    65c82280 <_rgloader_load+0x6c0>
65c82442:	8b 7c 24 28          	mov    0x28(%esp),%edi
65c82446:	89 3c 24             	mov    %edi,(%esp)
65c82449:	e8 92 2a 00 00       	call   65c84ee0 <__decode_long>
65c8244e:	89 3c 24             	mov    %edi,(%esp)
65c82451:	89 c3                	mov    %eax,%ebx
65c82453:	e8 88 2b 00 00       	call   65c84fe0 <__decode_str>
65c82458:	8b 3c 9d 6c 30 c9 65 	mov    0x65c9306c(,%ebx,4),%edi
65c8245f:	89 c6                	mov    %eax,%esi
65c82461:	85 ff                	test   %edi,%edi
65c82463:	0f 85 17 fe ff ff    	jne    65c82280 <_rgloader_load+0x6c0>
65c82469:	83 fb 01             	cmp    $0x1,%ebx
65c8246c:	89 04 9d 6c 30 c9 65 	mov    %eax,0x65c9306c(,%ebx,4)
65c82473:	0f 85 07 fe ff ff    	jne    65c82280 <_rgloader_load+0x6c0>
65c82479:	89 04 24             	mov    %eax,(%esp)
65c8247c:	e8 77 9d 00 00       	call   65c8c1f8 <_strlen>
65c82481:	83 c0 01             	add    $0x1,%eax
65c82484:	89 04 24             	mov    %eax,(%esp)
65c82487:	e8 f4 8b 00 00       	call   65c8b080 <_ruby_xmalloc>
65c8248c:	89 74 24 04          	mov    %esi,0x4(%esp)
65c82490:	89 04 24             	mov    %eax,(%esp)
65c82493:	a3 74 30 c9 65       	mov    %eax,0x65c93074
65c82498:	e8 63 9d 00 00       	call   65c8c200 <_strcpy>
65c8249d:	89 34 24             	mov    %esi,(%esp)
65c824a0:	e8 53 9d 00 00       	call   65c8c1f8 <_strlen>
65c824a5:	83 c0 01             	add    $0x1,%eax
65c824a8:	89 04 24             	mov    %eax,(%esp)
65c824ab:	e8 d0 8b 00 00       	call   65c8b080 <_ruby_xmalloc>
65c824b0:	89 74 24 04          	mov    %esi,0x4(%esp)
65c824b4:	89 04 24             	mov    %eax,(%esp)
65c824b7:	a3 78 30 c9 65       	mov    %eax,0x65c93078
65c824bc:	e8 3f 9d 00 00       	call   65c8c200 <_strcpy>
65c824c1:	e9 ba fd ff ff       	jmp    65c82280 <_rgloader_load+0x6c0>
65c824c6:	8d 76 00             	lea    0x0(%esi),%esi
65c824c9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c824d0:	8b 74 24 28          	mov    0x28(%esp),%esi
65c824d4:	89 34 24             	mov    %esi,(%esp)
65c824d7:	e8 24 2c 00 00       	call   65c85100 <__decode_str_noalloc>
65c824dc:	89 34 24             	mov    %esi,(%esp)
65c824df:	89 c7                	mov    %eax,%edi
65c824e1:	e8 1a 2c 00 00       	call   65c85100 <__decode_str_noalloc>
65c824e6:	89 c5                	mov    %eax,%ebp
65c824e8:	e8 0b 8c 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c824ed:	89 04 24             	mov    %eax,(%esp)
65c824f0:	e8 fb 8b 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c824f5:	89 44 24 04          	mov    %eax,0x4(%esp)
65c824f9:	89 c6                	mov    %eax,%esi
65c824fb:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c82500:	89 04 24             	mov    %eax,(%esp)
65c82503:	e8 80 8c 00 00       	call   65c8b188 <_rb_hash_aref>
65c82508:	89 3c 24             	mov    %edi,(%esp)
65c8250b:	89 c3                	mov    %eax,%ebx
65c8250d:	e8 de 8b 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c82512:	83 fb 02             	cmp    $0x2,%ebx
65c82515:	89 c7                	mov    %eax,%edi
65c82517:	0f 84 f4 03 00 00    	je     65c82911 <_rgloader_load+0xd51>
65c8251d:	85 ed                	test   %ebp,%ebp
65c8251f:	b8 ce e0 c8 65       	mov    $0x65c8e0ce,%eax
65c82524:	0f 44 e8             	cmove  %eax,%ebp
65c82527:	89 2c 24             	mov    %ebp,(%esp)
65c8252a:	e8 c1 8b 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c8252f:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c82533:	89 44 24 08          	mov    %eax,0x8(%esp)
65c82537:	89 1c 24             	mov    %ebx,(%esp)
65c8253a:	e8 41 8c 00 00       	call   65c8b180 <_rb_hash_aset>
65c8253f:	e9 3c fd ff ff       	jmp    65c82280 <_rgloader_load+0x6c0>
65c82544:	8b 44 24 28          	mov    0x28(%esp),%eax
65c82548:	89 04 24             	mov    %eax,(%esp)
65c8254b:	e8 b0 2b 00 00       	call   65c85100 <__decode_str_noalloc>
65c82550:	89 04 24             	mov    %eax,(%esp)
65c82553:	89 c6                	mov    %eax,%esi
65c82555:	89 44 24 48          	mov    %eax,0x48(%esp)
65c82559:	e8 9a 9c 00 00       	call   65c8c1f8 <_strlen>
65c8255e:	83 c0 01             	add    $0x1,%eax
65c82561:	89 04 24             	mov    %eax,(%esp)
65c82564:	e8 17 8b 00 00       	call   65c8b080 <_ruby_xmalloc>
65c82569:	89 74 24 04          	mov    %esi,0x4(%esp)
65c8256d:	89 04 24             	mov    %eax,(%esp)
65c82570:	a3 cc 30 c9 65       	mov    %eax,0x65c930cc
65c82575:	e8 86 9c 00 00       	call   65c8c200 <_strcpy>
65c8257a:	e9 01 fd ff ff       	jmp    65c82280 <_rgloader_load+0x6c0>
65c8257f:	90                   	nop
65c82580:	8b 44 24 28          	mov    0x28(%esp),%eax
65c82584:	89 04 24             	mov    %eax,(%esp)
65c82587:	e8 54 29 00 00       	call   65c84ee0 <__decode_long>
65c8258c:	89 c7                	mov    %eax,%edi
65c8258e:	89 44 24 54          	mov    %eax,0x54(%esp)
65c82592:	e8 61 8b 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c82597:	89 04 24             	mov    %eax,(%esp)
65c8259a:	e8 51 8b 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c8259f:	89 44 24 04          	mov    %eax,0x4(%esp)
65c825a3:	89 c6                	mov    %eax,%esi
65c825a5:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c825aa:	89 04 24             	mov    %eax,(%esp)
65c825ad:	e8 d6 8b 00 00       	call   65c8b188 <_rb_hash_aref>
65c825b2:	c7 04 24 31 e1 c8 65 	movl   $0x65c8e131,(%esp)
65c825b9:	89 c3                	mov    %eax,%ebx
65c825bb:	e8 30 8b 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c825c0:	83 fb 02             	cmp    $0x2,%ebx
65c825c3:	89 c5                	mov    %eax,%ebp
65c825c5:	0f 84 25 03 00 00    	je     65c828f0 <_rgloader_load+0xd30>
65c825cb:	81 ff ff ff ff 3f    	cmp    $0x3fffffff,%edi
65c825d1:	0f 87 ad 00 00 00    	ja     65c82684 <_rgloader_load+0xac4>
65c825d7:	8d 44 3f 01          	lea    0x1(%edi,%edi,1),%eax
65c825db:	89 44 24 08          	mov    %eax,0x8(%esp)
65c825df:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c825e3:	89 1c 24             	mov    %ebx,(%esp)
65c825e6:	e8 95 8b 00 00       	call   65c8b180 <_rb_hash_aset>
65c825eb:	e9 90 fc ff ff       	jmp    65c82280 <_rgloader_load+0x6c0>
65c825f0:	8b 44 24 28          	mov    0x28(%esp),%eax
65c825f4:	89 04 24             	mov    %eax,(%esp)
65c825f7:	e8 e4 28 00 00       	call   65c84ee0 <__decode_long>
65c825fc:	e9 7f fc ff ff       	jmp    65c82280 <_rgloader_load+0x6c0>
65c82601:	8b 44 24 28          	mov    0x28(%esp),%eax
65c82605:	89 04 24             	mov    %eax,(%esp)
65c82608:	e8 f3 2a 00 00       	call   65c85100 <__decode_str_noalloc>
65c8260d:	89 44 24 4c          	mov    %eax,0x4c(%esp)
65c82611:	e9 6a fc ff ff       	jmp    65c82280 <_rgloader_load+0x6c0>
65c82616:	8d 76 00             	lea    0x0(%esi),%esi
65c82619:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c82620:	c7 04 24 cc 08 00 00 	movl   $0x8cc,(%esp)
65c82627:	e8 54 8a 00 00       	call   65c8b080 <_ruby_xmalloc>
65c8262c:	8d 78 04             	lea    0x4(%eax),%edi
65c8262f:	89 c1                	mov    %eax,%ecx
65c82631:	89 44 24 30          	mov    %eax,0x30(%esp)
65c82635:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
65c8263b:	c7 80 c8 08 00 00 00 	movl   $0x0,0x8c8(%eax)
65c82642:	00 00 00 
65c82645:	31 c0                	xor    %eax,%eax
65c82647:	83 e7 fc             	and    $0xfffffffc,%edi
65c8264a:	29 f9                	sub    %edi,%ecx
65c8264c:	81 c1 cc 08 00 00    	add    $0x8cc,%ecx
65c82652:	c1 e9 02             	shr    $0x2,%ecx
65c82655:	f3 ab                	rep stos %eax,%es:(%edi)
65c82657:	8b 44 24 28          	mov    0x28(%esp),%eax
65c8265b:	89 04 24             	mov    %eax,(%esp)
65c8265e:	e8 2d 28 00 00       	call   65c84e90 <__decode_char>
65c82663:	84 c0                	test   %al,%al
65c82665:	74 2a                	je     65c82691 <_rgloader_load+0xad1>
65c82667:	3c 01                	cmp    $0x1,%al
65c82669:	0f 85 11 fc ff ff    	jne    65c82280 <_rgloader_load+0x6c0>
65c8266f:	8b 44 24 28          	mov    0x28(%esp),%eax
65c82673:	89 04 24             	mov    %eax,(%esp)
65c82676:	e8 85 2a 00 00       	call   65c85100 <__decode_str_noalloc>
65c8267b:	89 44 24 58          	mov    %eax,0x58(%esp)
65c8267f:	e9 fc fb ff ff       	jmp    65c82280 <_rgloader_load+0x6c0>
65c82684:	89 3c 24             	mov    %edi,(%esp)
65c82687:	e8 44 8a 00 00       	call   65c8b0d0 <_rb_uint2big>
65c8268c:	e9 4a ff ff ff       	jmp    65c825db <_rgloader_load+0xa1b>
65c82691:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82695:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82699:	8b 44 24 28          	mov    0x28(%esp),%eax
65c8269d:	89 04 24             	mov    %eax,(%esp)
65c826a0:	e8 9b 62 00 00       	call   65c88940 <_decode_license>
65c826a5:	e9 d6 fb ff ff       	jmp    65c82280 <_rgloader_load+0x6c0>
65c826aa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c826b0:	8b 44 24 28          	mov    0x28(%esp),%eax
65c826b4:	89 04 24             	mov    %eax,(%esp)
65c826b7:	e8 74 21 00 00       	call   65c84830 <_mstream_close>
65c826bc:	8b 74 24 58          	mov    0x58(%esp),%esi
65c826c0:	85 f6                	test   %esi,%esi
65c826c2:	0f 84 4b 0b 00 00    	je     65c83213 <_rgloader_load+0x1653>
65c826c8:	b8 49 e1 c8 65       	mov    $0x65c8e149,%eax
65c826cd:	e8 7e f3 ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c826d2:	85 c0                	test   %eax,%eax
65c826d4:	89 c3                	mov    %eax,%ebx
65c826d6:	0f 84 64 12 00 00    	je     65c83940 <_rgloader_load+0x1d80>
65c826dc:	89 34 24             	mov    %esi,(%esp)
65c826df:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
65c826e6:	e8 0d 9b 00 00       	call   65c8c1f8 <_strlen>
65c826eb:	ba fe 03 00 00       	mov    $0x3fe,%edx
65c826f0:	29 c2                	sub    %eax,%edx
65c826f2:	c6 84 14 94 00 00 00 	movb   $0x0,0x94(%esp,%edx,1)
65c826f9:	00 
65c826fa:	89 54 24 08          	mov    %edx,0x8(%esp)
65c826fe:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c82702:	89 34 24             	mov    %esi,(%esp)
65c82705:	e8 de 9a 00 00       	call   65c8c1e8 <_strncpy>
65c8270a:	89 f2                	mov    %esi,%edx
65c8270c:	89 c3                	mov    %eax,%ebx
65c8270e:	8b 02                	mov    (%edx),%eax
65c82710:	83 c2 04             	add    $0x4,%edx
65c82713:	8d 88 ff fe fe fe    	lea    -0x1010101(%eax),%ecx
65c82719:	f7 d0                	not    %eax
65c8271b:	21 c1                	and    %eax,%ecx
65c8271d:	81 e1 80 80 80 80    	and    $0x80808080,%ecx
65c82723:	74 e9                	je     65c8270e <_rgloader_load+0xb4e>
65c82725:	89 c8                	mov    %ecx,%eax
65c82727:	c1 e8 10             	shr    $0x10,%eax
65c8272a:	f7 c1 80 80 00 00    	test   $0x8080,%ecx
65c82730:	0f 44 c8             	cmove  %eax,%ecx
65c82733:	8d 42 02             	lea    0x2(%edx),%eax
65c82736:	0f 44 d0             	cmove  %eax,%edx
65c82739:	89 c8                	mov    %ecx,%eax
65c8273b:	00 c8                	add    %cl,%al
65c8273d:	83 da 03             	sbb    $0x3,%edx
65c82740:	29 f2                	sub    %esi,%edx
65c82742:	0f b6 4c 1a ff       	movzbl -0x1(%edx,%ebx,1),%ecx
65c82747:	8d 42 ff             	lea    -0x1(%edx),%eax
65c8274a:	80 f9 2f             	cmp    $0x2f,%cl
65c8274d:	74 0b                	je     65c8275a <_rgloader_load+0xb9a>
65c8274f:	80 f9 5c             	cmp    $0x5c,%cl
65c82752:	74 06                	je     65c8275a <_rgloader_load+0xb9a>
65c82754:	c6 04 13 5c          	movb   $0x5c,(%ebx,%edx,1)
65c82758:	89 d0                	mov    %edx,%eax
65c8275a:	8b 4c 24 58          	mov    0x58(%esp),%ecx
65c8275e:	8d 44 18 01          	lea    0x1(%eax,%ebx,1),%eax
65c82762:	89 04 24             	mov    %eax,(%esp)
65c82765:	89 4c 24 04          	mov    %ecx,0x4(%esp)
65c82769:	e8 92 9a 00 00       	call   65c8c200 <_strcpy>
65c8276e:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
65c82775:	00 
65c82776:	89 1c 24             	mov    %ebx,(%esp)
65c82779:	e8 2a 89 00 00       	call   65c8b0a8 <_rb_w32_uopen>
65c8277e:	83 f8 ff             	cmp    $0xffffffff,%eax
65c82781:	89 c5                	mov    %eax,%ebp
65c82783:	0f 84 10 10 00 00    	je     65c83799 <_rgloader_load+0x1bd9>
65c82789:	c7 04 24 00 28 00 00 	movl   $0x2800,(%esp)
65c82790:	31 db                	xor    %ebx,%ebx
65c82792:	be 00 28 00 00       	mov    $0x2800,%esi
65c82797:	e8 e4 88 00 00       	call   65c8b080 <_ruby_xmalloc>
65c8279c:	89 c7                	mov    %eax,%edi
65c8279e:	66 90                	xchg   %ax,%ax
65c827a0:	8d 04 1f             	lea    (%edi,%ebx,1),%eax
65c827a3:	c7 44 24 08 00 04 00 	movl   $0x400,0x8(%esp)
65c827aa:	00 
65c827ab:	89 2c 24             	mov    %ebp,(%esp)
65c827ae:	89 44 24 04          	mov    %eax,0x4(%esp)
65c827b2:	e8 f9 88 00 00       	call   65c8b0b0 <_rb_w32_read>
65c827b7:	01 c3                	add    %eax,%ebx
65c827b9:	3d 00 04 00 00       	cmp    $0x400,%eax
65c827be:	0f 85 3e 02 00 00    	jne    65c82a02 <_rgloader_load+0xe42>
65c827c4:	89 f0                	mov    %esi,%eax
65c827c6:	29 d8                	sub    %ebx,%eax
65c827c8:	3d ff 03 00 00       	cmp    $0x3ff,%eax
65c827cd:	77 d1                	ja     65c827a0 <_rgloader_load+0xbe0>
65c827cf:	01 f6                	add    %esi,%esi
65c827d1:	89 3c 24             	mov    %edi,(%esp)
65c827d4:	89 74 24 04          	mov    %esi,0x4(%esp)
65c827d8:	e8 93 88 00 00       	call   65c8b070 <_ruby_xrealloc>
65c827dd:	89 c7                	mov    %eax,%edi
65c827df:	eb bf                	jmp    65c827a0 <_rgloader_load+0xbe0>
65c827e1:	89 44 24 28          	mov    %eax,0x28(%esp)
65c827e5:	e8 8e 89 00 00       	call   65c8b178 <_rb_hash_new>
65c827ea:	89 44 24 08          	mov    %eax,0x8(%esp)
65c827ee:	89 c7                	mov    %eax,%edi
65c827f0:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c827f5:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c827f9:	89 04 24             	mov    %eax,(%esp)
65c827fc:	e8 7f 89 00 00       	call   65c8b180 <_rb_hash_aset>
65c82801:	8b 54 24 28          	mov    0x28(%esp),%edx
65c82805:	e9 42 f6 ff ff       	jmp    65c81e4c <_rgloader_load+0x28c>
65c8280a:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
65c82811:	00 
65c82812:	89 1c 24             	mov    %ebx,(%esp)
65c82815:	e8 9e 88 00 00       	call   65c8b0b8 <_rb_w32_open>
65c8281a:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8281d:	89 44 24 38          	mov    %eax,0x38(%esp)
65c82821:	0f 85 4b fb ff ff    	jne    65c82372 <_rgloader_load+0x7b2>
65c82827:	bb 0a 00 00 00       	mov    $0xa,%ebx
65c8282c:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82830:	89 04 24             	mov    %eax,(%esp)
65c82833:	e8 a8 63 00 00       	call   65c88be0 <_free_license>
65c82838:	8b 44 24 40          	mov    0x40(%esp),%eax
65c8283c:	89 04 24             	mov    %eax,(%esp)
65c8283f:	e8 44 88 00 00       	call   65c8b088 <_ruby_xfree>
65c82844:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c82848:	89 04 24             	mov    %eax,(%esp)
65c8284b:	e8 38 88 00 00       	call   65c8b088 <_ruby_xfree>
65c82850:	8b 44 24 44          	mov    0x44(%esp),%eax
65c82854:	89 04 24             	mov    %eax,(%esp)
65c82857:	e8 2c 88 00 00       	call   65c8b088 <_ruby_xfree>
65c8285c:	e8 97 88 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c82861:	89 1c 24             	mov    %ebx,(%esp)
65c82864:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82868:	e8 43 ed ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c8286d:	89 3c 24             	mov    %edi,(%esp)
65c82870:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
65c82877:	83 eb 0f             	sub    $0xf,%ebx
65c8287a:	e8 01 88 00 00       	call   65c8b080 <_ruby_xmalloc>
65c8287f:	89 44 24 40          	mov    %eax,0x40(%esp)
65c82883:	89 44 24 08          	mov    %eax,0x8(%esp)
65c82887:	8d 45 0c             	lea    0xc(%ebp),%eax
65c8288a:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
65c82891:	00 
65c82892:	89 74 24 0c          	mov    %esi,0xc(%esp)
65c82896:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c8289a:	89 04 24             	mov    %eax,(%esp)
65c8289d:	e8 be 5a 00 00       	call   65c88360 <_lz_decompress>
65c828a2:	85 c0                	test   %eax,%eax
65c828a4:	75 0d                	jne    65c828b3 <_rgloader_load+0xcf3>
65c828a6:	3b bc 24 94 00 00 00 	cmp    0x94(%esp),%edi
65c828ad:	0f 84 58 f9 ff ff    	je     65c8220b <_rgloader_load+0x64b>
65c828b3:	89 44 24 28          	mov    %eax,0x28(%esp)
65c828b7:	8b 44 24 40          	mov    0x40(%esp),%eax
65c828bb:	89 04 24             	mov    %eax,(%esp)
65c828be:	e8 c5 87 00 00       	call   65c8b088 <_ruby_xfree>
65c828c3:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c828c7:	89 04 24             	mov    %eax,(%esp)
65c828ca:	e8 b9 87 00 00       	call   65c8b088 <_ruby_xfree>
65c828cf:	8b 44 24 44          	mov    0x44(%esp),%eax
65c828d3:	89 04 24             	mov    %eax,(%esp)
65c828d6:	e8 ad 87 00 00       	call   65c8b088 <_ruby_xfree>
65c828db:	8b 44 24 28          	mov    0x28(%esp),%eax
65c828df:	c7 04 24 12 00 00 00 	movl   $0x12,(%esp)
65c828e6:	89 44 24 04          	mov    %eax,0x4(%esp)
65c828ea:	e8 c1 ec ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c828ef:	90                   	nop
65c828f0:	e8 83 88 00 00       	call   65c8b178 <_rb_hash_new>
65c828f5:	89 c3                	mov    %eax,%ebx
65c828f7:	89 44 24 08          	mov    %eax,0x8(%esp)
65c828fb:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c82900:	89 74 24 04          	mov    %esi,0x4(%esp)
65c82904:	89 04 24             	mov    %eax,(%esp)
65c82907:	e8 74 88 00 00       	call   65c8b180 <_rb_hash_aset>
65c8290c:	e9 ba fc ff ff       	jmp    65c825cb <_rgloader_load+0xa0b>
65c82911:	e8 62 88 00 00       	call   65c8b178 <_rb_hash_new>
65c82916:	89 c3                	mov    %eax,%ebx
65c82918:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8291c:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c82921:	89 74 24 04          	mov    %esi,0x4(%esp)
65c82925:	89 04 24             	mov    %eax,(%esp)
65c82928:	e8 53 88 00 00       	call   65c8b180 <_rb_hash_aset>
65c8292d:	e9 eb fb ff ff       	jmp    65c8251d <_rgloader_load+0x95d>
65c82932:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
65c82936:	01 c3                	add    %eax,%ebx
65c82938:	8b 44 24 38          	mov    0x38(%esp),%eax
65c8293c:	89 04 24             	mov    %eax,(%esp)
65c8293f:	e8 7c 87 00 00       	call   65c8b0c0 <_rb_w32_close>
65c82944:	85 db                	test   %ebx,%ebx
65c82946:	74 45                	je     65c8298d <_rgloader_load+0xdcd>
65c82948:	80 7d 00 23          	cmpb   $0x23,0x0(%ebp)
65c8294c:	89 ef                	mov    %ebp,%edi
65c8294e:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%esp)
65c82955:	00 
65c82956:	0f 84 3c 08 00 00    	je     65c83198 <_rgloader_load+0x15d8>
65c8295c:	8d 77 02             	lea    0x2(%edi),%esi
65c8295f:	39 f3                	cmp    %esi,%ebx
65c82961:	89 f0                	mov    %esi,%eax
65c82963:	76 17                	jbe    65c8297c <_rgloader_load+0xdbc>
65c82965:	80 7f 02 20          	cmpb   $0x20,0x2(%edi)
65c82969:	75 0a                	jne    65c82975 <_rgloader_load+0xdb5>
65c8296b:	eb 33                	jmp    65c829a0 <_rgloader_load+0xde0>
65c8296d:	8d 76 00             	lea    0x0(%esi),%esi
65c82970:	80 38 20             	cmpb   $0x20,(%eax)
65c82973:	74 2b                	je     65c829a0 <_rgloader_load+0xde0>
65c82975:	83 c0 01             	add    $0x1,%eax
65c82978:	39 c3                	cmp    %eax,%ebx
65c8297a:	75 f4                	jne    65c82970 <_rgloader_load+0xdb0>
65c8297c:	c6 00 00             	movb   $0x0,(%eax)
65c8297f:	bf 3d e1 c8 65       	mov    $0x65c8e13d,%edi
65c82984:	b9 0c 00 00 00       	mov    $0xc,%ecx
65c82989:	f3 a6                	repz cmpsb %es:(%edi),%ds:(%esi)
65c8298b:	74 45                	je     65c829d2 <_rgloader_load+0xe12>
65c8298d:	89 2c 24             	mov    %ebp,(%esp)
65c82990:	bb 0a 00 00 00       	mov    $0xa,%ebx
65c82995:	e8 ee 86 00 00       	call   65c8b088 <_ruby_xfree>
65c8299a:	e9 8d fe ff ff       	jmp    65c8282c <_rgloader_load+0xc6c>
65c8299f:	90                   	nop
65c829a0:	c6 00 00             	movb   $0x0,(%eax)
65c829a3:	83 c0 01             	add    $0x1,%eax
65c829a6:	39 c3                	cmp    %eax,%ebx
65c829a8:	76 d5                	jbe    65c8297f <_rgloader_load+0xdbf>
65c829aa:	80 38 0a             	cmpb   $0xa,(%eax)
65c829ad:	75 f4                	jne    65c829a3 <_rgloader_load+0xde3>
65c829af:	90                   	nop
65c829b0:	83 c0 01             	add    $0x1,%eax
65c829b3:	39 c3                	cmp    %eax,%ebx
65c829b5:	76 c8                	jbe    65c8297f <_rgloader_load+0xdbf>
65c829b7:	0f b6 10             	movzbl (%eax),%edx
65c829ba:	80 fa 0a             	cmp    $0xa,%dl
65c829bd:	74 f1                	je     65c829b0 <_rgloader_load+0xdf0>
65c829bf:	80 fa 0d             	cmp    $0xd,%dl
65c829c2:	74 ec                	je     65c829b0 <_rgloader_load+0xdf0>
65c829c4:	bf 3d e1 c8 65       	mov    $0x65c8e13d,%edi
65c829c9:	b9 0c 00 00 00       	mov    $0xc,%ecx
65c829ce:	f3 a6                	repz cmpsb %es:(%edi),%ds:(%esi)
65c829d0:	75 bb                	jne    65c8298d <_rgloader_load+0xdcd>
65c829d2:	29 c3                	sub    %eax,%ebx
65c829d4:	89 04 24             	mov    %eax,(%esp)
65c829d7:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c829db:	e8 00 52 00 00       	call   65c87be0 <__crc32nl>
65c829e0:	8b 54 24 2c          	mov    0x2c(%esp),%edx
65c829e4:	89 2c 24             	mov    %ebp,(%esp)
65c829e7:	31 c2                	xor    %eax,%edx
65c829e9:	39 54 24 60          	cmp    %edx,0x60(%esp)
65c829ed:	0f 84 0f f9 ff ff    	je     65c82302 <_rgloader_load+0x742>
65c829f3:	e8 90 86 00 00       	call   65c8b088 <_ruby_xfree>
65c829f8:	bb 11 00 00 00       	mov    $0x11,%ebx
65c829fd:	e9 2a fe ff ff       	jmp    65c8282c <_rgloader_load+0xc6c>
65c82a02:	89 2c 24             	mov    %ebp,(%esp)
65c82a05:	e8 b6 86 00 00       	call   65c8b0c0 <_rb_w32_close>
65c82a0a:	83 fb 07             	cmp    $0x7,%ebx
65c82a0d:	0f 86 f8 17 00 00    	jbe    65c8420b <_rgloader_load+0x264b>
65c82a13:	a1 a4 d0 c8 65       	mov    0x65c8d0a4,%eax
65c82a18:	89 04 24             	mov    %eax,(%esp)
65c82a1b:	e8 d8 97 00 00       	call   65c8c1f8 <_strlen>
65c82a20:	89 44 24 2c          	mov    %eax,0x2c(%esp)
65c82a24:	89 c6                	mov    %eax,%esi
65c82a26:	83 c0 11             	add    $0x11,%eax
65c82a29:	89 04 24             	mov    %eax,(%esp)
65c82a2c:	e8 4f 86 00 00       	call   65c8b080 <_ruby_xmalloc>
65c82a31:	89 c5                	mov    %eax,%ebp
65c82a33:	89 44 24 28          	mov    %eax,0x28(%esp)
65c82a37:	a1 a4 d0 c8 65       	mov    0x65c8d0a4,%eax
65c82a3c:	89 2c 24             	mov    %ebp,(%esp)
65c82a3f:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82a43:	e8 b8 97 00 00       	call   65c8c200 <_strcpy>
65c82a48:	8b 44 24 48          	mov    0x48(%esp),%eax
65c82a4c:	85 c0                	test   %eax,%eax
65c82a4e:	74 29                	je     65c82a79 <_rgloader_load+0xeb9>
65c82a50:	89 04 24             	mov    %eax,(%esp)
65c82a53:	e8 a0 97 00 00       	call   65c8c1f8 <_strlen>
65c82a58:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82a5c:	8b 44 24 48          	mov    0x48(%esp),%eax
65c82a60:	89 ea                	mov    %ebp,%edx
65c82a62:	01 f2                	add    %esi,%edx
65c82a64:	89 54 24 08          	mov    %edx,0x8(%esp)
65c82a68:	89 04 24             	mov    %eax,(%esp)
65c82a6b:	e8 90 6e 00 00       	call   65c89900 <_md5_encode>
65c82a70:	89 f1                	mov    %esi,%ecx
65c82a72:	83 c1 10             	add    $0x10,%ecx
65c82a75:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
65c82a79:	8b 2f                	mov    (%edi),%ebp
65c82a7b:	8d 43 f8             	lea    -0x8(%ebx),%eax
65c82a7e:	39 e8                	cmp    %ebp,%eax
65c82a80:	0f 46 e8             	cmovbe %eax,%ebp
65c82a83:	8b 47 04             	mov    0x4(%edi),%eax
65c82a86:	89 44 24 3c          	mov    %eax,0x3c(%esp)
65c82a8a:	8d 45 ff             	lea    -0x1(%ebp),%eax
65c82a8d:	83 e0 f8             	and    $0xfffffff8,%eax
65c82a90:	8d 50 08             	lea    0x8(%eax),%edx
65c82a93:	83 c0 0f             	add    $0xf,%eax
65c82a96:	89 04 24             	mov    %eax,(%esp)
65c82a99:	89 54 24 48          	mov    %edx,0x48(%esp)
65c82a9d:	e8 de 85 00 00       	call   65c8b080 <_ruby_xmalloc>
65c82aa2:	89 c1                	mov    %eax,%ecx
65c82aa4:	89 c2                	mov    %eax,%edx
65c82aa6:	89 44 24 38          	mov    %eax,0x38(%esp)
65c82aaa:	83 e1 07             	and    $0x7,%ecx
65c82aad:	b8 08 00 00 00       	mov    $0x8,%eax
65c82ab2:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c82ab9:	00 
65c82aba:	29 c8                	sub    %ecx,%eax
65c82abc:	85 c9                	test   %ecx,%ecx
65c82abe:	b9 00 00 00 00       	mov    $0x0,%ecx
65c82ac3:	0f 44 c1             	cmove  %ecx,%eax
65c82ac6:	8d 34 02             	lea    (%edx,%eax,1),%esi
65c82ac9:	8b 54 24 48          	mov    0x48(%esp),%edx
65c82acd:	89 34 24             	mov    %esi,(%esp)
65c82ad0:	89 54 24 08          	mov    %edx,0x8(%esp)
65c82ad4:	e8 4f 97 00 00       	call   65c8c228 <_memset>
65c82ad9:	8d 57 08             	lea    0x8(%edi),%edx
65c82adc:	89 6c 24 08          	mov    %ebp,0x8(%esp)
65c82ae0:	89 34 24             	mov    %esi,(%esp)
65c82ae3:	89 54 24 04          	mov    %edx,0x4(%esp)
65c82ae7:	e8 44 97 00 00       	call   65c8c230 <_memcpy>
65c82aec:	8b 54 24 2c          	mov    0x2c(%esp),%edx
65c82af0:	8b 44 24 28          	mov    0x28(%esp),%eax
65c82af4:	89 54 24 08          	mov    %edx,0x8(%esp)
65c82af8:	8d 94 24 98 04 00 00 	lea    0x498(%esp),%edx
65c82aff:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82b03:	89 14 24             	mov    %edx,(%esp)
65c82b06:	e8 05 42 00 00       	call   65c86d10 <_bf_init>
65c82b0b:	8d 94 24 98 04 00 00 	lea    0x498(%esp),%edx
65c82b12:	89 6c 24 08          	mov    %ebp,0x8(%esp)
65c82b16:	89 74 24 04          	mov    %esi,0x4(%esp)
65c82b1a:	89 14 24             	mov    %edx,(%esp)
65c82b1d:	e8 ee 4c 00 00       	call   65c87810 <_bf_decrypt_buffer>
65c82b22:	8b 44 24 28          	mov    0x28(%esp),%eax
65c82b26:	89 04 24             	mov    %eax,(%esp)
65c82b29:	e8 5a 85 00 00       	call   65c8b088 <_ruby_xfree>
65c82b2e:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c82b32:	89 34 24             	mov    %esi,(%esp)
65c82b35:	e8 76 50 00 00       	call   65c87bb0 <__crc32>
65c82b3a:	39 44 24 3c          	cmp    %eax,0x3c(%esp)
65c82b3e:	0f 85 03 17 00 00    	jne    65c84247 <_rgloader_load+0x2687>
65c82b44:	89 34 24             	mov    %esi,(%esp)
65c82b47:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
65c82b4e:	00 
65c82b4f:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c82b53:	e8 78 1c 00 00       	call   65c847d0 <_mstream_open_ex>
65c82b58:	89 c6                	mov    %eax,%esi
65c82b5a:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82b5e:	89 34 24             	mov    %esi,(%esp)
65c82b61:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82b65:	e8 d6 5d 00 00       	call   65c88940 <_decode_license>
65c82b6a:	89 34 24             	mov    %esi,(%esp)
65c82b6d:	e8 be 1c 00 00       	call   65c84830 <_mstream_close>
65c82b72:	8b 4c 24 30          	mov    0x30(%esp),%ecx
65c82b76:	85 c9                	test   %ecx,%ecx
65c82b78:	74 37                	je     65c82bb1 <_rgloader_load+0xff1>
65c82b7a:	8b 81 30 07 00 00    	mov    0x730(%ecx),%eax
65c82b80:	85 c0                	test   %eax,%eax
65c82b82:	74 2d                	je     65c82bb1 <_rgloader_load+0xff1>
65c82b84:	83 eb 0a             	sub    $0xa,%ebx
65c82b87:	29 eb                	sub    %ebp,%ebx
65c82b89:	39 d8                	cmp    %ebx,%eax
65c82b8b:	0f 87 92 09 00 00    	ja     65c83523 <_rgloader_load+0x1963>
65c82b91:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82b95:	8d 44 2f 0a          	lea    0xa(%edi,%ebp,1),%eax
65c82b99:	89 04 24             	mov    %eax,(%esp)
65c82b9c:	e8 0f 50 00 00       	call   65c87bb0 <__crc32>
65c82ba1:	8b 4c 24 30          	mov    0x30(%esp),%ecx
65c82ba5:	3b 81 34 07 00 00    	cmp    0x734(%ecx),%eax
65c82bab:	0f 85 46 16 00 00    	jne    65c841f7 <_rgloader_load+0x2637>
65c82bb1:	89 3c 24             	mov    %edi,(%esp)
65c82bb4:	e8 cf 84 00 00       	call   65c8b088 <_ruby_xfree>
65c82bb9:	8b 4c 24 30          	mov    0x30(%esp),%ecx
65c82bbd:	85 c9                	test   %ecx,%ecx
65c82bbf:	0f 84 bb 02 00 00    	je     65c82e80 <_rgloader_load+0x12c0>
65c82bc5:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82bc9:	8b 98 18 07 00 00    	mov    0x718(%eax),%ebx
65c82bcf:	85 db                	test   %ebx,%ebx
65c82bd1:	75 0c                	jne    65c82bdf <_rgloader_load+0x101f>
65c82bd3:	8b 4c 24 54          	mov    0x54(%esp),%ecx
65c82bd7:	89 88 18 07 00 00    	mov    %ecx,0x718(%eax)
65c82bdd:	89 cb                	mov    %ecx,%ebx
65c82bdf:	e8 14 85 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c82be4:	89 04 24             	mov    %eax,(%esp)
65c82be7:	e8 04 85 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c82bec:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82bf0:	89 c6                	mov    %eax,%esi
65c82bf2:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c82bf7:	89 04 24             	mov    %eax,(%esp)
65c82bfa:	e8 89 85 00 00       	call   65c8b188 <_rb_hash_aref>
65c82bff:	c7 04 24 55 e1 c8 65 	movl   $0x65c8e155,(%esp)
65c82c06:	89 c7                	mov    %eax,%edi
65c82c08:	e8 e3 84 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c82c0d:	83 ff 02             	cmp    $0x2,%edi
65c82c10:	89 c5                	mov    %eax,%ebp
65c82c12:	0f 84 a8 0c 00 00    	je     65c838c0 <_rgloader_load+0x1d00>
65c82c18:	81 fb ff ff ff 3f    	cmp    $0x3fffffff,%ebx
65c82c1e:	0f 87 fc 05 00 00    	ja     65c83220 <_rgloader_load+0x1660>
65c82c24:	8d 44 1b 01          	lea    0x1(%ebx,%ebx,1),%eax
65c82c28:	89 44 24 08          	mov    %eax,0x8(%esp)
65c82c2c:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c82c30:	89 3c 24             	mov    %edi,(%esp)
65c82c33:	e8 48 85 00 00       	call   65c8b180 <_rb_hash_aset>
65c82c38:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82c3c:	8b 88 20 03 00 00    	mov    0x320(%eax),%ecx
65c82c42:	85 c9                	test   %ecx,%ecx
65c82c44:	74 42                	je     65c82c88 <_rgloader_load+0x10c8>
65c82c46:	8b 54 24 50          	mov    0x50(%esp),%edx
65c82c4a:	85 d2                	test   %edx,%edx
65c82c4c:	0f 84 cb 0b 00 00    	je     65c8381d <_rgloader_load+0x1c5d>
65c82c52:	8b 54 24 30          	mov    0x30(%esp),%edx
65c82c56:	8b 74 24 50          	mov    0x50(%esp),%esi
65c82c5a:	8b 02                	mov    (%edx),%eax
65c82c5c:	31 f0                	xor    %esi,%eax
65c82c5e:	85 42 04             	test   %eax,0x4(%edx)
65c82c61:	74 25                	je     65c82c88 <_rgloader_load+0x10c8>
65c82c63:	31 c0                	xor    %eax,%eax
65c82c65:	eb 14                	jmp    65c82c7b <_rgloader_load+0x10bb>
65c82c67:	89 f6                	mov    %esi,%esi
65c82c69:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c82c70:	8b 1c c2             	mov    (%edx,%eax,8),%ebx
65c82c73:	31 f3                	xor    %esi,%ebx
65c82c75:	85 5c c2 04          	test   %ebx,0x4(%edx,%eax,8)
65c82c79:	74 0d                	je     65c82c88 <_rgloader_load+0x10c8>
65c82c7b:	83 c0 01             	add    $0x1,%eax
65c82c7e:	39 c8                	cmp    %ecx,%eax
65c82c80:	72 ee                	jb     65c82c70 <_rgloader_load+0x10b0>
65c82c82:	0f 84 ec 0b 00 00    	je     65c83874 <_rgloader_load+0x1cb4>
65c82c88:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82c8c:	8b 80 10 07 00 00    	mov    0x710(%eax),%eax
65c82c92:	85 c0                	test   %eax,%eax
65c82c94:	0f 84 0d 01 00 00    	je     65c82da7 <_rgloader_load+0x11e7>
65c82c9a:	8b 44 24 34          	mov    0x34(%esp),%eax
65c82c9e:	85 c0                	test   %eax,%eax
65c82ca0:	0f 84 33 13 00 00    	je     65c83fd9 <_rgloader_load+0x2419>
65c82ca6:	8b 5c 24 34          	mov    0x34(%esp),%ebx
65c82caa:	89 1c 24             	mov    %ebx,(%esp)
65c82cad:	e8 46 95 00 00       	call   65c8c1f8 <_strlen>
65c82cb2:	89 c1                	mov    %eax,%ecx
65c82cb4:	89 44 24 28          	mov    %eax,0x28(%esp)
65c82cb8:	89 d8                	mov    %ebx,%eax
65c82cba:	01 cb                	add    %ecx,%ebx
65c82cbc:	39 d8                	cmp    %ebx,%eax
65c82cbe:	73 34                	jae    65c82cf4 <_rgloader_load+0x1134>
65c82cc0:	8b 7c 24 34          	mov    0x34(%esp),%edi
65c82cc4:	8b 35 c4 53 c9 65    	mov    0x65c953c4,%esi
65c82cca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c82cd0:	0f b6 07             	movzbl (%edi),%eax
65c82cd3:	83 c7 01             	add    $0x1,%edi
65c82cd6:	89 04 24             	mov    %eax,(%esp)
65c82cd9:	ff d6                	call   *%esi
65c82cdb:	88 47 ff             	mov    %al,-0x1(%edi)
65c82cde:	39 df                	cmp    %ebx,%edi
65c82ce0:	72 ee                	jb     65c82cd0 <_rgloader_load+0x1110>
65c82ce2:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82ce6:	8b 80 10 07 00 00    	mov    0x710(%eax),%eax
65c82cec:	85 c0                	test   %eax,%eax
65c82cee:	0f 84 43 13 00 00    	je     65c84037 <_rgloader_load+0x2477>
65c82cf4:	8b 44 24 34          	mov    0x34(%esp),%eax
65c82cf8:	8b 1d c4 53 c9 65    	mov    0x65c953c4,%ebx
65c82cfe:	31 ed                	xor    %ebp,%ebp
65c82d00:	83 c0 04             	add    $0x4,%eax
65c82d03:	89 44 24 2c          	mov    %eax,0x2c(%esp)
65c82d07:	89 f6                	mov    %esi,%esi
65c82d09:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c82d10:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82d14:	8b b4 a8 80 05 00 00 	mov    0x580(%eax,%ebp,4),%esi
65c82d1b:	89 34 24             	mov    %esi,(%esp)
65c82d1e:	e8 d5 94 00 00       	call   65c8c1f8 <_strlen>
65c82d23:	8d 3c 06             	lea    (%esi,%eax,1),%edi
65c82d26:	39 fe                	cmp    %edi,%esi
65c82d28:	73 23                	jae    65c82d4d <_rgloader_load+0x118d>
65c82d2a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c82d30:	0f b6 06             	movzbl (%esi),%eax
65c82d33:	83 c6 01             	add    $0x1,%esi
65c82d36:	89 04 24             	mov    %eax,(%esp)
65c82d39:	ff d3                	call   *%ebx
65c82d3b:	88 46 ff             	mov    %al,-0x1(%esi)
65c82d3e:	39 f7                	cmp    %esi,%edi
65c82d40:	75 ee                	jne    65c82d30 <_rgloader_load+0x1170>
65c82d42:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82d46:	8b b4 a8 80 05 00 00 	mov    0x580(%eax,%ebp,4),%esi
65c82d4d:	8b 44 24 34          	mov    0x34(%esp),%eax
65c82d51:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c82d58:	00 
65c82d59:	89 34 24             	mov    %esi,(%esp)
65c82d5c:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82d60:	e8 6b 71 00 00       	call   65c89ed0 <_fnmatch>
65c82d65:	85 c0                	test   %eax,%eax
65c82d67:	0f 84 fe 03 00 00    	je     65c8316b <_rgloader_load+0x15ab>
65c82d6d:	83 7c 24 28 04       	cmpl   $0x4,0x28(%esp)
65c82d72:	76 16                	jbe    65c82d8a <_rgloader_load+0x11ca>
65c82d74:	8b 74 24 34          	mov    0x34(%esp),%esi
65c82d78:	bf 62 e1 c8 65       	mov    $0x65c8e162,%edi
65c82d7d:	b9 04 00 00 00       	mov    $0x4,%ecx
65c82d82:	f3 a6                	repz cmpsb %es:(%edi),%ds:(%esi)
65c82d84:	0f 84 b6 03 00 00    	je     65c83140 <_rgloader_load+0x1580>
65c82d8a:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82d8e:	83 c5 01             	add    $0x1,%ebp
65c82d91:	8b 80 10 07 00 00    	mov    0x710(%eax),%eax
65c82d97:	39 e8                	cmp    %ebp,%eax
65c82d99:	0f 87 71 ff ff ff    	ja     65c82d10 <_rgloader_load+0x1150>
65c82d9f:	39 e8                	cmp    %ebp,%eax
65c82da1:	0f 84 90 12 00 00    	je     65c84037 <_rgloader_load+0x2477>
65c82da7:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82dab:	8b 98 7c 05 00 00    	mov    0x57c(%eax),%ebx
65c82db1:	85 db                	test   %ebx,%ebx
65c82db3:	0f 85 57 06 00 00    	jne    65c83410 <_rgloader_load+0x1850>
65c82db9:	8b 80 c8 08 00 00    	mov    0x8c8(%eax),%eax
65c82dbf:	85 c0                	test   %eax,%eax
65c82dc1:	0f 85 69 05 00 00    	jne    65c83330 <_rgloader_load+0x1770>
65c82dc7:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
65c82dcb:	85 ed                	test   %ebp,%ebp
65c82dcd:	74 18                	je     65c82de7 <_rgloader_load+0x1227>
65c82dcf:	8b 7c 24 34          	mov    0x34(%esp),%edi
65c82dd3:	85 ff                	test   %edi,%edi
65c82dd5:	0f 84 b1 11 00 00    	je     65c83f8c <_rgloader_load+0x23cc>
65c82ddb:	8b 74 24 50          	mov    0x50(%esp),%esi
65c82ddf:	85 f6                	test   %esi,%esi
65c82de1:	0f 84 56 07 00 00    	je     65c8353d <_rgloader_load+0x197d>
65c82de7:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82deb:	8b b8 2c 07 00 00    	mov    0x72c(%eax),%edi
65c82df1:	85 ff                	test   %edi,%edi
65c82df3:	0f 84 69 02 00 00    	je     65c83062 <_rgloader_load+0x14a2>
65c82df9:	8b 1d c8 30 c9 65    	mov    0x65c930c8,%ebx
65c82dff:	85 db                	test   %ebx,%ebx
65c82e01:	0f 85 5b 02 00 00    	jne    65c83062 <_rgloader_load+0x14a2>
65c82e07:	0f b6 07             	movzbl (%edi),%eax
65c82e0a:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
65c82e11:	3c 2c                	cmp    $0x2c,%al
65c82e13:	89 fb                	mov    %edi,%ebx
65c82e15:	0f 84 15 02 00 00    	je     65c83030 <_rgloader_load+0x1470>
65c82e1b:	84 c0                	test   %al,%al
65c82e1d:	75 1b                	jne    65c82e3a <_rgloader_load+0x127a>
65c82e1f:	e9 0c 02 00 00       	jmp    65c83030 <_rgloader_load+0x1470>
65c82e24:	83 c3 01             	add    $0x1,%ebx
65c82e27:	0f b6 03             	movzbl (%ebx),%eax
65c82e2a:	84 c0                	test   %al,%al
65c82e2c:	0f 84 fe 01 00 00    	je     65c83030 <_rgloader_load+0x1470>
65c82e32:	3c 2c                	cmp    $0x2c,%al
65c82e34:	0f 84 f6 01 00 00    	je     65c83030 <_rgloader_load+0x1470>
65c82e3a:	3c 3b                	cmp    $0x3b,%al
65c82e3c:	75 e6                	jne    65c82e24 <_rgloader_load+0x1264>
65c82e3e:	c6 03 00             	movb   $0x0,(%ebx)
65c82e41:	89 74 24 04          	mov    %esi,0x4(%esp)
65c82e45:	83 c3 01             	add    $0x1,%ebx
65c82e48:	89 3c 24             	mov    %edi,(%esp)
65c82e4b:	e8 50 5f 00 00       	call   65c88da0 <_get_ntp_time>
65c82e50:	85 c0                	test   %eax,%eax
65c82e52:	0f 85 f4 01 00 00    	jne    65c8304c <_rgloader_load+0x148c>
65c82e58:	89 74 24 04          	mov    %esi,0x4(%esp)
65c82e5c:	89 3c 24             	mov    %edi,(%esp)
65c82e5f:	e8 dc 5d 00 00       	call   65c88c40 <_get_utc_time>
65c82e64:	85 c0                	test   %eax,%eax
65c82e66:	0f 85 e0 01 00 00    	jne    65c8304c <_rgloader_load+0x148c>
65c82e6c:	0f b6 03             	movzbl (%ebx),%eax
65c82e6f:	84 c0                	test   %al,%al
65c82e71:	0f 84 6a 0a 00 00    	je     65c838e1 <_rgloader_load+0x1d21>
65c82e77:	89 df                	mov    %ebx,%edi
65c82e79:	eb 96                	jmp    65c82e11 <_rgloader_load+0x1251>
65c82e7b:	90                   	nop
65c82e7c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c82e80:	8b 44 24 6c          	mov    0x6c(%esp),%eax
65c82e84:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
65c82e8b:	00 
65c82e8c:	c7 05 48 36 c9 65 00 	movl   $0x0,0x65c93648
65c82e93:	00 00 00 
65c82e96:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82e9a:	8b 44 24 68          	mov    0x68(%esp),%eax
65c82e9e:	89 04 24             	mov    %eax,(%esp)
65c82ea1:	e8 2a 19 00 00       	call   65c847d0 <_mstream_open_ex>
65c82ea6:	85 c0                	test   %eax,%eax
65c82ea8:	89 c7                	mov    %eax,%edi
65c82eaa:	0f 84 76 12 00 00    	je     65c84126 <_rgloader_load+0x2566>
65c82eb0:	83 7c 24 64 02       	cmpl   $0x2,0x64(%esp)
65c82eb5:	0f 8f 90 00 00 00    	jg     65c82f4b <_rgloader_load+0x138b>
65c82ebb:	90                   	nop
65c82ebc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c82ec0:	89 3c 24             	mov    %edi,(%esp)
65c82ec3:	e8 18 20 00 00       	call   65c84ee0 <__decode_long>
65c82ec8:	85 c0                	test   %eax,%eax
65c82eca:	89 c6                	mov    %eax,%esi
65c82ecc:	0f 84 cc 00 00 00    	je     65c82f9e <_rgloader_load+0x13de>
65c82ed2:	83 3d 48 36 c9 65 05 	cmpl   $0x5,0x65c93648
65c82ed9:	0f 86 21 01 00 00    	jbe    65c83000 <_rgloader_load+0x1440>
65c82edf:	c7 05 e4 30 c9 65 04 	movl   $0x4,0x65c930e4
65c82ee6:	00 00 00 
65c82ee9:	8b 44 24 44          	mov    0x44(%esp),%eax
65c82eed:	89 04 24             	mov    %eax,(%esp)
65c82ef0:	e8 93 81 00 00       	call   65c8b088 <_ruby_xfree>
65c82ef5:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82ef9:	89 04 24             	mov    %eax,(%esp)
65c82efc:	e8 df 5c 00 00       	call   65c88be0 <_free_license>
65c82f01:	8b 44 24 38          	mov    0x38(%esp),%eax
65c82f05:	85 c0                	test   %eax,%eax
65c82f07:	74 08                	je     65c82f11 <_rgloader_load+0x1351>
65c82f09:	89 04 24             	mov    %eax,(%esp)
65c82f0c:	e8 77 81 00 00       	call   65c8b088 <_ruby_xfree>
65c82f11:	8b 44 24 40          	mov    0x40(%esp),%eax
65c82f15:	89 04 24             	mov    %eax,(%esp)
65c82f18:	e8 6b 81 00 00       	call   65c8b088 <_ruby_xfree>
65c82f1d:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c82f21:	89 04 24             	mov    %eax,(%esp)
65c82f24:	e8 5f 81 00 00       	call   65c8b088 <_ruby_xfree>
65c82f29:	83 3d e4 30 c9 65 04 	cmpl   $0x4,0x65c930e4
65c82f30:	0f 84 ba 0e 00 00    	je     65c83df0 <_rgloader_load+0x2230>
65c82f36:	e8 bd 81 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c82f3b:	c7 04 24 0b 00 00 00 	movl   $0xb,(%esp)
65c82f42:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82f46:	e8 65 e6 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c82f4b:	89 3c 24             	mov    %edi,(%esp)
65c82f4e:	e8 8d 1f 00 00       	call   65c84ee0 <__decode_long>
65c82f53:	85 c0                	test   %eax,%eax
65c82f55:	89 c6                	mov    %eax,%esi
65c82f57:	74 45                	je     65c82f9e <_rgloader_load+0x13de>
65c82f59:	89 3c 24             	mov    %edi,(%esp)
65c82f5c:	e8 7f 1f 00 00       	call   65c84ee0 <__decode_long>
65c82f61:	83 f8 05             	cmp    $0x5,%eax
65c82f64:	a3 48 36 c9 65       	mov    %eax,0x65c93648
65c82f69:	0f 87 70 ff ff ff    	ja     65c82edf <_rgloader_load+0x131f>
65c82f6f:	89 3c 24             	mov    %edi,(%esp)
65c82f72:	e8 69 1f 00 00       	call   65c84ee0 <__decode_long>
65c82f77:	83 fe 20             	cmp    $0x20,%esi
65c82f7a:	0f 84 f9 0a 00 00    	je     65c83a79 <_rgloader_load+0x1eb9>
65c82f80:	01 47 08             	add    %eax,0x8(%edi)
65c82f83:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c82f88:	85 c0                	test   %eax,%eax
65c82f8a:	0f 85 59 ff ff ff    	jne    65c82ee9 <_rgloader_load+0x1329>
65c82f90:	89 3c 24             	mov    %edi,(%esp)
65c82f93:	e8 48 1f 00 00       	call   65c84ee0 <__decode_long>
65c82f98:	85 c0                	test   %eax,%eax
65c82f9a:	89 c6                	mov    %eax,%esi
65c82f9c:	75 bb                	jne    65c82f59 <_rgloader_load+0x1399>
65c82f9e:	89 3c 24             	mov    %edi,(%esp)
65c82fa1:	e8 8a 18 00 00       	call   65c84830 <_mstream_close>
65c82fa6:	8b 44 24 44          	mov    0x44(%esp),%eax
65c82faa:	89 04 24             	mov    %eax,(%esp)
65c82fad:	e8 d6 80 00 00       	call   65c8b088 <_ruby_xfree>
65c82fb2:	8b 44 24 30          	mov    0x30(%esp),%eax
65c82fb6:	89 04 24             	mov    %eax,(%esp)
65c82fb9:	e8 22 5c 00 00       	call   65c88be0 <_free_license>
65c82fbe:	8b 44 24 38          	mov    0x38(%esp),%eax
65c82fc2:	85 c0                	test   %eax,%eax
65c82fc4:	74 0c                	je     65c82fd2 <_rgloader_load+0x1412>
65c82fc6:	8b 44 24 38          	mov    0x38(%esp),%eax
65c82fca:	89 04 24             	mov    %eax,(%esp)
65c82fcd:	e8 b6 80 00 00       	call   65c8b088 <_ruby_xfree>
65c82fd2:	8b 44 24 40          	mov    0x40(%esp),%eax
65c82fd6:	89 04 24             	mov    %eax,(%esp)
65c82fd9:	e8 aa 80 00 00       	call   65c8b088 <_ruby_xfree>
65c82fde:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c82fe2:	89 04 24             	mov    %eax,(%esp)
65c82fe5:	e8 9e 80 00 00       	call   65c8b088 <_ruby_xfree>
65c82fea:	a1 14 55 c9 65       	mov    0x65c95514,%eax
65c82fef:	c7 04 24 07 00 00 00 	movl   $0x7,(%esp)
65c82ff6:	89 44 24 04          	mov    %eax,0x4(%esp)
65c82ffa:	e8 b1 e5 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c82fff:	90                   	nop
65c83000:	89 3c 24             	mov    %edi,(%esp)
65c83003:	e8 d8 1e 00 00       	call   65c84ee0 <__decode_long>
65c83008:	83 fe 20             	cmp    $0x20,%esi
65c8300b:	0f 84 68 0a 00 00    	je     65c83a79 <_rgloader_load+0x1eb9>
65c83011:	01 47 08             	add    %eax,0x8(%edi)
65c83014:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c83019:	85 c0                	test   %eax,%eax
65c8301b:	0f 84 9f fe ff ff    	je     65c82ec0 <_rgloader_load+0x1300>
65c83021:	e9 c3 fe ff ff       	jmp    65c82ee9 <_rgloader_load+0x1329>
65c83026:	8d 76 00             	lea    0x0(%esi),%esi
65c83029:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c83030:	84 c0                	test   %al,%al
65c83032:	0f 85 06 fe ff ff    	jne    65c82e3e <_rgloader_load+0x127e>
65c83038:	89 74 24 04          	mov    %esi,0x4(%esp)
65c8303c:	89 3c 24             	mov    %edi,(%esp)
65c8303f:	e8 5c 5d 00 00       	call   65c88da0 <_get_ntp_time>
65c83044:	85 c0                	test   %eax,%eax
65c83046:	0f 84 0c fe ff ff    	je     65c82e58 <_rgloader_load+0x1298>
65c8304c:	8b 84 24 94 00 00 00 	mov    0x94(%esp),%eax
65c83053:	c7 05 c8 30 c9 65 01 	movl   $0x1,0x65c930c8
65c8305a:	00 00 00 
65c8305d:	a3 c4 30 c9 65       	mov    %eax,0x65c930c4
65c83062:	8b 44 24 30          	mov    0x30(%esp),%eax
65c83066:	8b 98 14 07 00 00    	mov    0x714(%eax),%ebx
65c8306c:	85 db                	test   %ebx,%ebx
65c8306e:	0f 85 ca 01 00 00    	jne    65c8323e <_rgloader_load+0x167e>
65c83074:	8b 44 24 30          	mov    0x30(%esp),%eax
65c83078:	8b 90 28 07 00 00    	mov    0x728(%eax),%edx
65c8307e:	85 d2                	test   %edx,%edx
65c83080:	0f 84 fa fd ff ff    	je     65c82e80 <_rgloader_load+0x12c0>
65c83086:	31 ed                	xor    %ebp,%ebp
65c83088:	89 c6                	mov    %eax,%esi
65c8308a:	eb 35                	jmp    65c830c1 <_rgloader_load+0x1501>
65c8308c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c83090:	85 d2                	test   %edx,%edx
65c83092:	b8 ce e0 c8 65       	mov    $0x65c8e0ce,%eax
65c83097:	0f 44 d0             	cmove  %eax,%edx
65c8309a:	83 c5 01             	add    $0x1,%ebp
65c8309d:	89 14 24             	mov    %edx,(%esp)
65c830a0:	e8 4b 80 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c830a5:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c830a9:	89 44 24 08          	mov    %eax,0x8(%esp)
65c830ad:	89 1c 24             	mov    %ebx,(%esp)
65c830b0:	e8 cb 80 00 00       	call   65c8b180 <_rb_hash_aset>
65c830b5:	39 ae 28 07 00 00    	cmp    %ebp,0x728(%esi)
65c830bb:	0f 86 bf fd ff ff    	jbe    65c82e80 <_rgloader_load+0x12c0>
65c830c1:	8b 86 24 07 00 00    	mov    0x724(%esi),%eax
65c830c7:	8b 14 a8             	mov    (%eax,%ebp,4),%edx
65c830ca:	8b 86 20 07 00 00    	mov    0x720(%esi),%eax
65c830d0:	89 54 24 28          	mov    %edx,0x28(%esp)
65c830d4:	8b 3c a8             	mov    (%eax,%ebp,4),%edi
65c830d7:	e8 1c 80 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c830dc:	89 04 24             	mov    %eax,(%esp)
65c830df:	e8 0c 80 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c830e4:	89 44 24 2c          	mov    %eax,0x2c(%esp)
65c830e8:	89 44 24 04          	mov    %eax,0x4(%esp)
65c830ec:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c830f1:	89 04 24             	mov    %eax,(%esp)
65c830f4:	e8 8f 80 00 00       	call   65c8b188 <_rb_hash_aref>
65c830f9:	89 3c 24             	mov    %edi,(%esp)
65c830fc:	89 c3                	mov    %eax,%ebx
65c830fe:	e8 ed 7f 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c83103:	83 fb 02             	cmp    $0x2,%ebx
65c83106:	89 c7                	mov    %eax,%edi
65c83108:	8b 54 24 28          	mov    0x28(%esp),%edx
65c8310c:	75 82                	jne    65c83090 <_rgloader_load+0x14d0>
65c8310e:	e8 65 80 00 00       	call   65c8b178 <_rb_hash_new>
65c83113:	89 44 24 08          	mov    %eax,0x8(%esp)
65c83117:	89 c3                	mov    %eax,%ebx
65c83119:	8b 44 24 2c          	mov    0x2c(%esp),%eax
65c8311d:	89 44 24 04          	mov    %eax,0x4(%esp)
65c83121:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c83126:	89 04 24             	mov    %eax,(%esp)
65c83129:	e8 52 80 00 00       	call   65c8b180 <_rb_hash_aset>
65c8312e:	8b 54 24 28          	mov    0x28(%esp),%edx
65c83132:	e9 59 ff ff ff       	jmp    65c83090 <_rgloader_load+0x14d0>
65c83137:	89 f6                	mov    %esi,%esi
65c83139:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c83140:	8b 44 24 2c          	mov    0x2c(%esp),%eax
65c83144:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c8314b:	00 
65c8314c:	89 44 24 04          	mov    %eax,0x4(%esp)
65c83150:	8b 44 24 30          	mov    0x30(%esp),%eax
65c83154:	8b 84 a8 80 05 00 00 	mov    0x580(%eax,%ebp,4),%eax
65c8315b:	89 04 24             	mov    %eax,(%esp)
65c8315e:	e8 6d 6d 00 00       	call   65c89ed0 <_fnmatch>
65c83163:	85 c0                	test   %eax,%eax
65c83165:	0f 85 1f fc ff ff    	jne    65c82d8a <_rgloader_load+0x11ca>
65c8316b:	8b 44 24 30          	mov    0x30(%esp),%eax
65c8316f:	8b 80 10 07 00 00    	mov    0x710(%eax),%eax
65c83175:	e9 25 fc ff ff       	jmp    65c82d9f <_rgloader_load+0x11df>
65c8317a:	8b 4c 24 3c          	mov    0x3c(%esp),%ecx
65c8317e:	8d 5c 08 ff          	lea    -0x1(%eax,%ecx,1),%ebx
65c83182:	e9 b1 f7 ff ff       	jmp    65c82938 <_rgloader_load+0xd78>
65c83187:	8b 44 24 38          	mov    0x38(%esp),%eax
65c8318b:	89 04 24             	mov    %eax,(%esp)
65c8318e:	e8 2d 7f 00 00       	call   65c8b0c0 <_rb_w32_close>
65c83193:	e9 f5 f7 ff ff       	jmp    65c8298d <_rgloader_load+0xdcd>
65c83198:	80 7d 01 21          	cmpb   $0x21,0x1(%ebp)
65c8319c:	0f 85 ba f7 ff ff    	jne    65c8295c <_rgloader_load+0xd9c>
65c831a2:	39 dd                	cmp    %ebx,%ebp
65c831a4:	72 13                	jb     65c831b9 <_rgloader_load+0x15f9>
65c831a6:	e9 4a 0f 00 00       	jmp    65c840f5 <_rgloader_load+0x2535>
65c831ab:	90                   	nop
65c831ac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c831b0:	80 3f 0a             	cmpb   $0xa,(%edi)
65c831b3:	0f 84 4c 0c 00 00    	je     65c83e05 <_rgloader_load+0x2245>
65c831b9:	83 c7 01             	add    $0x1,%edi
65c831bc:	39 fb                	cmp    %edi,%ebx
65c831be:	75 f0                	jne    65c831b0 <_rgloader_load+0x15f0>
65c831c0:	89 d8                	mov    %ebx,%eax
65c831c2:	29 e8                	sub    %ebp,%eax
65c831c4:	89 44 24 04          	mov    %eax,0x4(%esp)
65c831c8:	89 2c 24             	mov    %ebp,(%esp)
65c831cb:	e8 10 4a 00 00       	call   65c87be0 <__crc32nl>
65c831d0:	89 44 24 2c          	mov    %eax,0x2c(%esp)
65c831d4:	e9 83 f7 ff ff       	jmp    65c8295c <_rgloader_load+0xd9c>
65c831d9:	b8 22 e1 c8 65       	mov    $0x65c8e122,%eax
65c831de:	e8 6d e8 ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c831e3:	85 c0                	test   %eax,%eax
65c831e5:	89 44 24 34          	mov    %eax,0x34(%esp)
65c831e9:	0f 84 2f ed ff ff    	je     65c81f1e <_rgloader_load+0x35e>
65c831ef:	e9 12 ef ff ff       	jmp    65c82106 <_rgloader_load+0x546>
65c831f4:	b8 ff e0 c8 65       	mov    $0x65c8e0ff,%eax
65c831f9:	e8 52 e8 ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c831fe:	85 c0                	test   %eax,%eax
65c83200:	0f 85 4a ee ff ff    	jne    65c82050 <_rgloader_load+0x490>
65c83206:	c7 44 24 50 00 00 00 	movl   $0x0,0x50(%esp)
65c8320d:	00 
65c8320e:	e9 c8 ee ff ff       	jmp    65c820db <_rgloader_load+0x51b>
65c83213:	c7 44 24 38 00 00 00 	movl   $0x0,0x38(%esp)
65c8321a:	00 
65c8321b:	e9 99 f9 ff ff       	jmp    65c82bb9 <_rgloader_load+0xff9>
65c83220:	89 1c 24             	mov    %ebx,(%esp)
65c83223:	e8 a8 7e 00 00       	call   65c8b0d0 <_rb_uint2big>
65c83228:	e9 fb f9 ff ff       	jmp    65c82c28 <_rgloader_load+0x1068>
65c8322d:	c7 04 24 6b e0 c8 65 	movl   $0x65c8e06b,(%esp)
65c83234:	e8 d7 7f 00 00       	call   65c8b210 <_rb_debug_rstring_null_ptr>
65c83239:	e9 06 f1 ff ff       	jmp    65c82344 <_rgloader_load+0x784>
65c8323e:	e8 b5 7e 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c83243:	89 04 24             	mov    %eax,(%esp)
65c83246:	e8 a5 7e 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c8324b:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8324f:	89 c6                	mov    %eax,%esi
65c83251:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c83256:	89 04 24             	mov    %eax,(%esp)
65c83259:	e8 2a 7f 00 00       	call   65c8b188 <_rb_hash_aref>
65c8325e:	c7 04 24 67 e1 c8 65 	movl   $0x65c8e167,(%esp)
65c83265:	89 c7                	mov    %eax,%edi
65c83267:	e8 84 7e 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c8326c:	83 ff 02             	cmp    $0x2,%edi
65c8326f:	89 c5                	mov    %eax,%ebp
65c83271:	0f 84 8f 0c 00 00    	je     65c83f06 <_rgloader_load+0x2346>
65c83277:	81 fb ff ff ff 3f    	cmp    $0x3fffffff,%ebx
65c8327d:	0f 87 ad 02 00 00    	ja     65c83530 <_rgloader_load+0x1970>
65c83283:	8d 44 1b 01          	lea    0x1(%ebx,%ebx,1),%eax
65c83287:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8328b:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c8328f:	89 3c 24             	mov    %edi,(%esp)
65c83292:	e8 e9 7e 00 00       	call   65c8b180 <_rb_hash_aset>
65c83297:	8d 84 24 94 00 00 00 	lea    0x94(%esp),%eax
65c8329e:	89 04 24             	mov    %eax,(%esp)
65c832a1:	e8 22 8f 00 00       	call   65c8c1c8 <__time32>
65c832a6:	8b 4c 24 30          	mov    0x30(%esp),%ecx
65c832aa:	8b 84 24 94 00 00 00 	mov    0x94(%esp),%eax
65c832b1:	03 05 c4 30 c9 65    	add    0x65c930c4,%eax
65c832b7:	8b 91 18 07 00 00    	mov    0x718(%ecx),%edx
65c832bd:	89 84 24 94 00 00 00 	mov    %eax,0x94(%esp)
65c832c4:	89 54 24 28          	mov    %edx,0x28(%esp)
65c832c8:	29 c2                	sub    %eax,%edx
65c832ca:	81 fa 80 51 01 00    	cmp    $0x15180,%edx
65c832d0:	7f 0c                	jg     65c832de <_rgloader_load+0x171e>
65c832d2:	3b 81 14 07 00 00    	cmp    0x714(%ecx),%eax
65c832d8:	0f 8c 96 fd ff ff    	jl     65c83074 <_rgloader_load+0x14b4>
65c832de:	8b 44 24 30          	mov    0x30(%esp),%eax
65c832e2:	89 04 24             	mov    %eax,(%esp)
65c832e5:	e8 f6 58 00 00       	call   65c88be0 <_free_license>
65c832ea:	8b 44 24 38          	mov    0x38(%esp),%eax
65c832ee:	85 c0                	test   %eax,%eax
65c832f0:	74 08                	je     65c832fa <_rgloader_load+0x173a>
65c832f2:	89 04 24             	mov    %eax,(%esp)
65c832f5:	e8 8e 7d 00 00       	call   65c8b088 <_ruby_xfree>
65c832fa:	8b 44 24 40          	mov    0x40(%esp),%eax
65c832fe:	89 04 24             	mov    %eax,(%esp)
65c83301:	e8 82 7d 00 00       	call   65c8b088 <_ruby_xfree>
65c83306:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c8330a:	89 04 24             	mov    %eax,(%esp)
65c8330d:	e8 76 7d 00 00       	call   65c8b088 <_ruby_xfree>
65c83312:	8b 44 24 44          	mov    0x44(%esp),%eax
65c83316:	89 04 24             	mov    %eax,(%esp)
65c83319:	e8 6a 7d 00 00       	call   65c8b088 <_ruby_xfree>
65c8331e:	c7 04 24 09 00 00 00 	movl   $0x9,(%esp)
65c83325:	e8 86 e2 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c8332a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c83330:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c83337:	00 
65c83338:	c7 04 24 64 e0 c8 65 	movl   $0x65c8e064,(%esp)
65c8333f:	e8 dc 72 00 00       	call   65c8a620 <__gethwinfo>
65c83344:	85 c0                	test   %eax,%eax
65c83346:	89 44 24 2c          	mov    %eax,0x2c(%esp)
65c8334a:	74 74                	je     65c833c0 <_rgloader_load+0x1800>
65c8334c:	89 04 24             	mov    %eax,(%esp)
65c8334f:	31 ed                	xor    %ebp,%ebp
65c83351:	e8 a2 8e 00 00       	call   65c8c1f8 <_strlen>
65c83356:	89 c3                	mov    %eax,%ebx
65c83358:	8b 44 24 30          	mov    0x30(%esp),%eax
65c8335c:	8b b0 c8 08 00 00    	mov    0x8c8(%eax),%esi
65c83362:	85 f6                	test   %esi,%esi
65c83364:	74 3e                	je     65c833a4 <_rgloader_load+0x17e4>
65c83366:	89 c7                	mov    %eax,%edi
65c83368:	89 74 24 28          	mov    %esi,0x28(%esp)
65c8336c:	eb 0b                	jmp    65c83379 <_rgloader_load+0x17b9>
65c8336e:	66 90                	xchg   %ax,%ax
65c83370:	83 c5 01             	add    $0x1,%ebp
65c83373:	39 6c 24 28          	cmp    %ebp,0x28(%esp)
65c83377:	74 2b                	je     65c833a4 <_rgloader_load+0x17e4>
65c83379:	8b b4 af 38 07 00 00 	mov    0x738(%edi,%ebp,4),%esi
65c83380:	89 34 24             	mov    %esi,(%esp)
65c83383:	e8 70 8e 00 00       	call   65c8c1f8 <_strlen>
65c83388:	39 c3                	cmp    %eax,%ebx
65c8338a:	75 e4                	jne    65c83370 <_rgloader_load+0x17b0>
65c8338c:	8b 44 24 2c          	mov    0x2c(%esp),%eax
65c83390:	89 5c 24 08          	mov    %ebx,0x8(%esp)
65c83394:	89 74 24 04          	mov    %esi,0x4(%esp)
65c83398:	89 04 24             	mov    %eax,(%esp)
65c8339b:	e8 98 8e 00 00       	call   65c8c238 <_memcmp>
65c833a0:	85 c0                	test   %eax,%eax
65c833a2:	75 cc                	jne    65c83370 <_rgloader_load+0x17b0>
65c833a4:	8b 44 24 2c          	mov    0x2c(%esp),%eax
65c833a8:	89 04 24             	mov    %eax,(%esp)
65c833ab:	e8 d8 7c 00 00       	call   65c8b088 <_ruby_xfree>
65c833b0:	8b 44 24 30          	mov    0x30(%esp),%eax
65c833b4:	39 a8 c8 08 00 00    	cmp    %ebp,0x8c8(%eax)
65c833ba:	0f 85 07 fa ff ff    	jne    65c82dc7 <_rgloader_load+0x1207>
65c833c0:	8b 44 24 30          	mov    0x30(%esp),%eax
65c833c4:	89 04 24             	mov    %eax,(%esp)
65c833c7:	e8 14 58 00 00       	call   65c88be0 <_free_license>
65c833cc:	8b 44 24 38          	mov    0x38(%esp),%eax
65c833d0:	85 c0                	test   %eax,%eax
65c833d2:	74 0c                	je     65c833e0 <_rgloader_load+0x1820>
65c833d4:	8b 44 24 38          	mov    0x38(%esp),%eax
65c833d8:	89 04 24             	mov    %eax,(%esp)
65c833db:	e8 a8 7c 00 00       	call   65c8b088 <_ruby_xfree>
65c833e0:	8b 44 24 40          	mov    0x40(%esp),%eax
65c833e4:	89 04 24             	mov    %eax,(%esp)
65c833e7:	e8 9c 7c 00 00       	call   65c8b088 <_ruby_xfree>
65c833ec:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c833f0:	89 04 24             	mov    %eax,(%esp)
65c833f3:	e8 90 7c 00 00       	call   65c8b088 <_ruby_xfree>
65c833f8:	8b 44 24 44          	mov    0x44(%esp),%eax
65c833fc:	89 04 24             	mov    %eax,(%esp)
65c833ff:	e8 84 7c 00 00       	call   65c8b088 <_ruby_xfree>
65c83404:	c7 04 24 04 00 00 00 	movl   $0x4,(%esp)
65c8340b:	e8 a0 e1 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c83410:	c7 04 24 c0 00 00 00 	movl   $0xc0,(%esp)
65c83417:	31 ed                	xor    %ebp,%ebp
65c83419:	e8 62 7c 00 00       	call   65c8b080 <_ruby_xmalloc>
65c8341e:	c7 44 24 04 20 00 00 	movl   $0x20,0x4(%esp)
65c83425:	00 
65c83426:	89 04 24             	mov    %eax,(%esp)
65c83429:	89 c7                	mov    %eax,%edi
65c8342b:	e8 d0 69 00 00       	call   65c89e00 <_get_mac_addresses>
65c83430:	89 c6                	mov    %eax,%esi
65c83432:	8b 44 24 30          	mov    0x30(%esp),%eax
65c83436:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
65c8343c:	89 ca                	mov    %ecx,%edx
65c8343e:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
65c83442:	8d 88 24 03 00 00    	lea    0x324(%eax),%ecx
65c83448:	85 d2                	test   %edx,%edx
65c8344a:	74 52                	je     65c8349e <_rgloader_load+0x18de>
65c8344c:	85 f6                	test   %esi,%esi
65c8344e:	0f 84 ba 00 00 00    	je     65c8350e <_rgloader_load+0x194e>
65c83454:	0f b6 19             	movzbl (%ecx),%ebx
65c83457:	89 f8                	mov    %edi,%eax
65c83459:	31 d2                	xor    %edx,%edx
65c8345b:	88 5c 24 28          	mov    %bl,0x28(%esp)
65c8345f:	90                   	nop
65c83460:	0f b6 5c 24 28       	movzbl 0x28(%esp),%ebx
65c83465:	38 18                	cmp    %bl,(%eax)
65c83467:	0f 85 93 00 00 00    	jne    65c83500 <_rgloader_load+0x1940>
65c8346d:	0f b6 58 01          	movzbl 0x1(%eax),%ebx
65c83471:	38 59 01             	cmp    %bl,0x1(%ecx)
65c83474:	0f 85 86 00 00 00    	jne    65c83500 <_rgloader_load+0x1940>
65c8347a:	0f b6 58 02          	movzbl 0x2(%eax),%ebx
65c8347e:	38 59 02             	cmp    %bl,0x2(%ecx)
65c83481:	75 7d                	jne    65c83500 <_rgloader_load+0x1940>
65c83483:	0f b6 58 03          	movzbl 0x3(%eax),%ebx
65c83487:	38 59 03             	cmp    %bl,0x3(%ecx)
65c8348a:	75 74                	jne    65c83500 <_rgloader_load+0x1940>
65c8348c:	0f b6 58 04          	movzbl 0x4(%eax),%ebx
65c83490:	38 59 04             	cmp    %bl,0x4(%ecx)
65c83493:	75 6b                	jne    65c83500 <_rgloader_load+0x1940>
65c83495:	0f b6 58 05          	movzbl 0x5(%eax),%ebx
65c83499:	38 59 05             	cmp    %bl,0x5(%ecx)
65c8349c:	75 62                	jne    65c83500 <_rgloader_load+0x1940>
65c8349e:	89 3c 24             	mov    %edi,(%esp)
65c834a1:	e8 e2 7b 00 00       	call   65c8b088 <_ruby_xfree>
65c834a6:	8b 44 24 30          	mov    0x30(%esp),%eax
65c834aa:	39 a8 7c 05 00 00    	cmp    %ebp,0x57c(%eax)
65c834b0:	0f 85 03 f9 ff ff    	jne    65c82db9 <_rgloader_load+0x11f9>
65c834b6:	89 04 24             	mov    %eax,(%esp)
65c834b9:	e8 22 57 00 00       	call   65c88be0 <_free_license>
65c834be:	8b 44 24 38          	mov    0x38(%esp),%eax
65c834c2:	85 c0                	test   %eax,%eax
65c834c4:	74 08                	je     65c834ce <_rgloader_load+0x190e>
65c834c6:	89 04 24             	mov    %eax,(%esp)
65c834c9:	e8 ba 7b 00 00       	call   65c8b088 <_ruby_xfree>
65c834ce:	8b 44 24 40          	mov    0x40(%esp),%eax
65c834d2:	89 04 24             	mov    %eax,(%esp)
65c834d5:	e8 ae 7b 00 00       	call   65c8b088 <_ruby_xfree>
65c834da:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c834de:	89 04 24             	mov    %eax,(%esp)
65c834e1:	e8 a2 7b 00 00       	call   65c8b088 <_ruby_xfree>
65c834e6:	8b 44 24 44          	mov    0x44(%esp),%eax
65c834ea:	89 04 24             	mov    %eax,(%esp)
65c834ed:	e8 96 7b 00 00       	call   65c8b088 <_ruby_xfree>
65c834f2:	c7 04 24 03 00 00 00 	movl   $0x3,(%esp)
65c834f9:	e8 b2 e0 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c834fe:	66 90                	xchg   %ax,%ax
65c83500:	83 c2 01             	add    $0x1,%edx
65c83503:	83 c0 06             	add    $0x6,%eax
65c83506:	39 f2                	cmp    %esi,%edx
65c83508:	0f 85 52 ff ff ff    	jne    65c83460 <_rgloader_load+0x18a0>
65c8350e:	83 c5 01             	add    $0x1,%ebp
65c83511:	83 c1 06             	add    $0x6,%ecx
65c83514:	3b 6c 24 2c          	cmp    0x2c(%esp),%ebp
65c83518:	0f 85 2e ff ff ff    	jne    65c8344c <_rgloader_load+0x188c>
65c8351e:	e9 7b ff ff ff       	jmp    65c8349e <_rgloader_load+0x18de>
65c83523:	89 99 30 07 00 00    	mov    %ebx,0x730(%ecx)
65c83529:	89 d8                	mov    %ebx,%eax
65c8352b:	e9 61 f6 ff ff       	jmp    65c82b91 <_rgloader_load+0xfd1>
65c83530:	89 1c 24             	mov    %ebx,(%esp)
65c83533:	e8 98 7b 00 00       	call   65c8b0d0 <_rb_uint2big>
65c83538:	e9 4a fd ff ff       	jmp    65c83287 <_rgloader_load+0x16c7>
65c8353d:	b8 f3 e0 c8 65       	mov    $0x65c8e0f3,%eax
65c83542:	e8 09 e5 ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c83547:	85 c0                	test   %eax,%eax
65c83549:	0f 84 41 0b 00 00    	je     65c84090 <_rgloader_load+0x24d0>
65c8354f:	8d 94 24 a0 00 00 00 	lea    0xa0(%esp),%edx
65c83556:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
65c8355d:	c7 44 24 04 0a e1 c8 	movl   $0x65c8e10a,0x4(%esp)
65c83564:	65 
65c83565:	89 04 24             	mov    %eax,(%esp)
65c83568:	89 54 24 14          	mov    %edx,0x14(%esp)
65c8356c:	8d 94 24 9c 00 00 00 	lea    0x9c(%esp),%edx
65c83573:	89 74 24 08          	mov    %esi,0x8(%esp)
65c83577:	89 54 24 10          	mov    %edx,0x10(%esp)
65c8357b:	8d 94 24 98 00 00 00 	lea    0x98(%esp),%edx
65c83582:	89 54 24 0c          	mov    %edx,0xc(%esp)
65c83586:	e8 8d 8c 00 00       	call   65c8c218 <_sscanf>
65c8358b:	83 f8 04             	cmp    $0x4,%eax
65c8358e:	ba 01 00 00 00       	mov    $0x1,%edx
65c83593:	75 38                	jne    65c835cd <_rgloader_load+0x1a0d>
65c83595:	0f b6 94 24 a0 00 00 	movzbl 0xa0(%esp),%edx
65c8359c:	00 
65c8359d:	8b 84 24 94 00 00 00 	mov    0x94(%esp),%eax
65c835a4:	c1 e0 18             	shl    $0x18,%eax
65c835a7:	09 d0                	or     %edx,%eax
65c835a9:	8b 94 24 98 00 00 00 	mov    0x98(%esp),%edx
65c835b0:	c1 e2 10             	shl    $0x10,%edx
65c835b3:	81 e2 00 00 ff 00    	and    $0xff0000,%edx
65c835b9:	09 d0                	or     %edx,%eax
65c835bb:	8b 94 24 9c 00 00 00 	mov    0x9c(%esp),%edx
65c835c2:	c1 e2 08             	shl    $0x8,%edx
65c835c5:	0f b7 d2             	movzwl %dx,%edx
65c835c8:	09 d0                	or     %edx,%eax
65c835ca:	0f 94 c2             	sete   %dl
65c835cd:	8b 4c 24 34          	mov    0x34(%esp),%ecx
65c835d1:	85 c9                	test   %ecx,%ecx
65c835d3:	0f 85 0e f8 ff ff    	jne    65c82de7 <_rgloader_load+0x1227>
65c835d9:	84 d2                	test   %dl,%dl
65c835db:	0f 84 06 f8 ff ff    	je     65c82de7 <_rgloader_load+0x1227>
65c835e1:	8b 7c 24 4c          	mov    0x4c(%esp),%edi
65c835e5:	c7 84 24 88 00 00 00 	movl   $0x0,0x88(%esp)
65c835ec:	00 00 00 00 
65c835f0:	c7 84 24 8c 00 00 00 	movl   $0x0,0x8c(%esp)
65c835f7:	00 00 00 00 
65c835fb:	c7 84 24 90 00 00 00 	movl   $0x0,0x90(%esp)
65c83602:	00 00 00 00 
65c83606:	89 3c 24             	mov    %edi,(%esp)
65c83609:	e8 ea 8b 00 00       	call   65c8c1f8 <_strlen>
65c8360e:	83 c0 01             	add    $0x1,%eax
65c83611:	89 04 24             	mov    %eax,(%esp)
65c83614:	e8 67 7a 00 00       	call   65c8b080 <_ruby_xmalloc>
65c83619:	89 c3                	mov    %eax,%ebx
65c8361b:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c8361f:	89 1c 24             	mov    %ebx,(%esp)
65c83622:	e8 d9 8b 00 00       	call   65c8c200 <_strcpy>
65c83627:	c7 44 24 04 90 e1 c8 	movl   $0x65c8e190,0x4(%esp)
65c8362e:	65 
65c8362f:	89 1c 24             	mov    %ebx,(%esp)
65c83632:	e8 a9 8b 00 00       	call   65c8c1e0 <_strstr>
65c83637:	8d 78 03             	lea    0x3(%eax),%edi
65c8363a:	85 c0                	test   %eax,%eax
65c8363c:	c7 44 24 04 2f 00 00 	movl   $0x2f,0x4(%esp)
65c83643:	00 
65c83644:	0f 44 fb             	cmove  %ebx,%edi
65c83647:	89 3c 24             	mov    %edi,(%esp)
65c8364a:	e8 b9 8b 00 00       	call   65c8c208 <_strchr>
65c8364f:	85 c0                	test   %eax,%eax
65c83651:	0f 84 78 09 00 00    	je     65c83fcf <_rgloader_load+0x240f>
65c83657:	89 c2                	mov    %eax,%edx
65c83659:	c6 00 00             	movb   $0x0,(%eax)
65c8365c:	29 da                	sub    %ebx,%edx
65c8365e:	03 54 24 4c          	add    0x4c(%esp),%edx
65c83662:	8d 84 24 90 00 00 00 	lea    0x90(%esp),%eax
65c83669:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
65c83670:	89 54 24 04          	mov    %edx,0x4(%esp)
65c83674:	c7 44 24 0c 00 04 00 	movl   $0x400,0xc(%esp)
65c8367b:	00 
65c8367c:	89 3c 24             	mov    %edi,(%esp)
65c8367f:	89 44 24 18          	mov    %eax,0x18(%esp)
65c83683:	8d 84 24 88 00 00 00 	lea    0x88(%esp),%eax
65c8368a:	89 74 24 08          	mov    %esi,0x8(%esp)
65c8368e:	89 44 24 14          	mov    %eax,0x14(%esp)
65c83692:	8d 84 24 8c 00 00 00 	lea    0x8c(%esp),%eax
65c83699:	89 44 24 10          	mov    %eax,0x10(%esp)
65c8369d:	e8 9e 75 00 00       	call   65c8ac40 <_httpget>
65c836a2:	8b 94 24 88 00 00 00 	mov    0x88(%esp),%edx
65c836a9:	85 d2                	test   %edx,%edx
65c836ab:	0f 84 a2 07 00 00    	je     65c83e53 <_rgloader_load+0x2293>
65c836b1:	8b 84 24 90 00 00 00 	mov    0x90(%esp),%eax
65c836b8:	85 c0                	test   %eax,%eax
65c836ba:	0f 84 93 07 00 00    	je     65c83e53 <_rgloader_load+0x2293>
65c836c0:	81 bc 24 8c 00 00 00 	cmpl   $0xc8,0x8c(%esp)
65c836c7:	c8 00 00 00 
65c836cb:	0f 85 82 07 00 00    	jne    65c83e53 <_rgloader_load+0x2293>
65c836d1:	c6 04 02 00          	movb   $0x0,(%edx,%eax,1)
65c836d5:	8b 84 24 88 00 00 00 	mov    0x88(%esp),%eax
65c836dc:	80 38 20             	cmpb   $0x20,(%eax)
65c836df:	75 08                	jne    65c836e9 <_rgloader_load+0x1b29>
65c836e1:	83 c0 01             	add    $0x1,%eax
65c836e4:	80 38 20             	cmpb   $0x20,(%eax)
65c836e7:	74 f8                	je     65c836e1 <_rgloader_load+0x1b21>
65c836e9:	89 84 24 88 00 00 00 	mov    %eax,0x88(%esp)
65c836f0:	f6 00 df             	testb  $0xdf,(%eax)
65c836f3:	74 08                	je     65c836fd <_rgloader_load+0x1b3d>
65c836f5:	83 c0 01             	add    $0x1,%eax
65c836f8:	f6 00 df             	testb  $0xdf,(%eax)
65c836fb:	75 f8                	jne    65c836f5 <_rgloader_load+0x1b35>
65c836fd:	c6 00 00             	movb   $0x0,(%eax)
65c83700:	8b 84 24 88 00 00 00 	mov    0x88(%esp),%eax
65c83707:	89 04 24             	mov    %eax,(%esp)
65c8370a:	e8 e9 8a 00 00       	call   65c8c1f8 <_strlen>
65c8370f:	83 c0 01             	add    $0x1,%eax
65c83712:	89 04 24             	mov    %eax,(%esp)
65c83715:	e8 66 79 00 00       	call   65c8b080 <_ruby_xmalloc>
65c8371a:	89 c6                	mov    %eax,%esi
65c8371c:	8b 84 24 88 00 00 00 	mov    0x88(%esp),%eax
65c83723:	89 34 24             	mov    %esi,(%esp)
65c83726:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8372a:	e8 d1 8a 00 00       	call   65c8c200 <_strcpy>
65c8372f:	89 1c 24             	mov    %ebx,(%esp)
65c83732:	e8 51 79 00 00       	call   65c8b088 <_ruby_xfree>
65c83737:	89 34 24             	mov    %esi,(%esp)
65c8373a:	e8 b9 8a 00 00       	call   65c8c1f8 <_strlen>
65c8373f:	83 f8 20             	cmp    $0x20,%eax
65c83742:	0f 85 d1 09 00 00    	jne    65c84119 <_rgloader_load+0x2559>
65c83748:	e8 03 e1 ff ff       	call   65c81850 <_rgloader_get_const+0x110>
65c8374d:	85 c0                	test   %eax,%eax
65c8374f:	89 c3                	mov    %eax,%ebx
65c83751:	0f 84 c2 09 00 00    	je     65c84119 <_rgloader_load+0x2559>
65c83757:	89 04 24             	mov    %eax,(%esp)
65c8375a:	e8 99 8a 00 00       	call   65c8c1f8 <_strlen>
65c8375f:	83 f8 20             	cmp    $0x20,%eax
65c83762:	0f 85 e3 06 00 00    	jne    65c83e4b <_rgloader_load+0x228b>
65c83768:	c7 44 24 08 20 00 00 	movl   $0x20,0x8(%esp)
65c8376f:	00 
65c83770:	89 74 24 04          	mov    %esi,0x4(%esp)
65c83774:	89 1c 24             	mov    %ebx,(%esp)
65c83777:	e8 bc 8a 00 00       	call   65c8c238 <_memcmp>
65c8377c:	85 c0                	test   %eax,%eax
65c8377e:	0f 85 c7 06 00 00    	jne    65c83e4b <_rgloader_load+0x228b>
65c83784:	89 34 24             	mov    %esi,(%esp)
65c83787:	e8 fc 78 00 00       	call   65c8b088 <_ruby_xfree>
65c8378c:	89 1c 24             	mov    %ebx,(%esp)
65c8378f:	e8 f4 78 00 00       	call   65c8b088 <_ruby_xfree>
65c83794:	e9 4e f6 ff ff       	jmp    65c82de7 <_rgloader_load+0x1227>
65c83799:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
65c837a0:	00 
65c837a1:	89 1c 24             	mov    %ebx,(%esp)
65c837a4:	e8 0f 79 00 00       	call   65c8b0b8 <_rb_w32_open>
65c837a9:	83 f8 ff             	cmp    $0xffffffff,%eax
65c837ac:	89 c5                	mov    %eax,%ebp
65c837ae:	0f 85 d5 ef ff ff    	jne    65c82789 <_rgloader_load+0xbc9>
65c837b4:	8b 44 24 58          	mov    0x58(%esp),%eax
65c837b8:	89 04 24             	mov    %eax,(%esp)
65c837bb:	e8 38 8a 00 00       	call   65c8c1f8 <_strlen>
65c837c0:	83 c0 01             	add    $0x1,%eax
65c837c3:	89 04 24             	mov    %eax,(%esp)
65c837c6:	e8 b5 78 00 00       	call   65c8b080 <_ruby_xmalloc>
65c837cb:	89 c3                	mov    %eax,%ebx
65c837cd:	8b 44 24 58          	mov    0x58(%esp),%eax
65c837d1:	89 1c 24             	mov    %ebx,(%esp)
65c837d4:	89 44 24 04          	mov    %eax,0x4(%esp)
65c837d8:	e8 23 8a 00 00       	call   65c8c200 <_strcpy>
65c837dd:	8b 44 24 30          	mov    0x30(%esp),%eax
65c837e1:	89 04 24             	mov    %eax,(%esp)
65c837e4:	e8 f7 53 00 00       	call   65c88be0 <_free_license>
65c837e9:	8b 44 24 40          	mov    0x40(%esp),%eax
65c837ed:	89 04 24             	mov    %eax,(%esp)
65c837f0:	e8 93 78 00 00       	call   65c8b088 <_ruby_xfree>
65c837f5:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c837f9:	89 04 24             	mov    %eax,(%esp)
65c837fc:	e8 87 78 00 00       	call   65c8b088 <_ruby_xfree>
65c83801:	8b 44 24 44          	mov    0x44(%esp),%eax
65c83805:	89 04 24             	mov    %eax,(%esp)
65c83808:	e8 7b 78 00 00       	call   65c8b088 <_ruby_xfree>
65c8380d:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c83811:	c7 04 24 0d 00 00 00 	movl   $0xd,(%esp)
65c83818:	e8 93 dd ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c8381d:	b8 f3 e0 c8 65       	mov    $0x65c8e0f3,%eax
65c83822:	e8 29 e2 ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c83827:	85 c0                	test   %eax,%eax
65c83829:	0f 84 af 08 00 00    	je     65c840de <_rgloader_load+0x251e>
65c8382f:	8d 94 24 a0 00 00 00 	lea    0xa0(%esp),%edx
65c83836:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
65c8383d:	c7 44 24 04 0a e1 c8 	movl   $0x65c8e10a,0x4(%esp)
65c83844:	65 
65c83845:	89 04 24             	mov    %eax,(%esp)
65c83848:	89 54 24 14          	mov    %edx,0x14(%esp)
65c8384c:	8d 94 24 9c 00 00 00 	lea    0x9c(%esp),%edx
65c83853:	89 74 24 08          	mov    %esi,0x8(%esp)
65c83857:	89 54 24 10          	mov    %edx,0x10(%esp)
65c8385b:	8d 94 24 98 00 00 00 	lea    0x98(%esp),%edx
65c83862:	89 54 24 0c          	mov    %edx,0xc(%esp)
65c83866:	e8 ad 89 00 00       	call   65c8c218 <_sscanf>
65c8386b:	83 f8 04             	cmp    $0x4,%eax
65c8386e:	0f 84 3c 06 00 00    	je     65c83eb0 <_rgloader_load+0x22f0>
65c83874:	8b 44 24 30          	mov    0x30(%esp),%eax
65c83878:	89 04 24             	mov    %eax,(%esp)
65c8387b:	e8 60 53 00 00       	call   65c88be0 <_free_license>
65c83880:	8b 44 24 38          	mov    0x38(%esp),%eax
65c83884:	85 c0                	test   %eax,%eax
65c83886:	74 08                	je     65c83890 <_rgloader_load+0x1cd0>
65c83888:	89 04 24             	mov    %eax,(%esp)
65c8388b:	e8 f8 77 00 00       	call   65c8b088 <_ruby_xfree>
65c83890:	8b 44 24 40          	mov    0x40(%esp),%eax
65c83894:	89 04 24             	mov    %eax,(%esp)
65c83897:	e8 ec 77 00 00       	call   65c8b088 <_ruby_xfree>
65c8389c:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c838a0:	89 04 24             	mov    %eax,(%esp)
65c838a3:	e8 e0 77 00 00       	call   65c8b088 <_ruby_xfree>
65c838a8:	8b 44 24 44          	mov    0x44(%esp),%eax
65c838ac:	89 04 24             	mov    %eax,(%esp)
65c838af:	e8 d4 77 00 00       	call   65c8b088 <_ruby_xfree>
65c838b4:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
65c838bb:	e8 f0 dc ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c838c0:	e8 b3 78 00 00       	call   65c8b178 <_rb_hash_new>
65c838c5:	89 c7                	mov    %eax,%edi
65c838c7:	89 44 24 08          	mov    %eax,0x8(%esp)
65c838cb:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c838d0:	89 74 24 04          	mov    %esi,0x4(%esp)
65c838d4:	89 04 24             	mov    %eax,(%esp)
65c838d7:	e8 a4 78 00 00       	call   65c8b180 <_rb_hash_aset>
65c838dc:	e9 37 f3 ff ff       	jmp    65c82c18 <_rgloader_load+0x1058>
65c838e1:	8b 0d c8 30 c9 65    	mov    0x65c930c8,%ecx
65c838e7:	85 c9                	test   %ecx,%ecx
65c838e9:	0f 85 73 f7 ff ff    	jne    65c83062 <_rgloader_load+0x14a2>
65c838ef:	8b 44 24 30          	mov    0x30(%esp),%eax
65c838f3:	89 04 24             	mov    %eax,(%esp)
65c838f6:	e8 e5 52 00 00       	call   65c88be0 <_free_license>
65c838fb:	8b 44 24 38          	mov    0x38(%esp),%eax
65c838ff:	85 c0                	test   %eax,%eax
65c83901:	74 08                	je     65c8390b <_rgloader_load+0x1d4b>
65c83903:	89 04 24             	mov    %eax,(%esp)
65c83906:	e8 7d 77 00 00       	call   65c8b088 <_ruby_xfree>
65c8390b:	8b 44 24 40          	mov    0x40(%esp),%eax
65c8390f:	89 04 24             	mov    %eax,(%esp)
65c83912:	e8 71 77 00 00       	call   65c8b088 <_ruby_xfree>
65c83917:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c8391b:	89 04 24             	mov    %eax,(%esp)
65c8391e:	e8 65 77 00 00       	call   65c8b088 <_ruby_xfree>
65c83923:	8b 44 24 44          	mov    0x44(%esp),%eax
65c83927:	89 04 24             	mov    %eax,(%esp)
65c8392a:	e8 59 77 00 00       	call   65c8b088 <_ruby_xfree>
65c8392f:	c7 04 24 14 00 00 00 	movl   $0x14,(%esp)
65c83936:	e8 75 dc ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c8393b:	90                   	nop
65c8393c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c83940:	8b 44 24 58          	mov    0x58(%esp),%eax
65c83944:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
65c8394b:	00 
65c8394c:	89 04 24             	mov    %eax,(%esp)
65c8394f:	e8 54 77 00 00       	call   65c8b0a8 <_rb_w32_uopen>
65c83954:	83 f8 ff             	cmp    $0xffffffff,%eax
65c83957:	89 c5                	mov    %eax,%ebp
65c83959:	0f 85 2a ee ff ff    	jne    65c82789 <_rgloader_load+0xbc9>
65c8395f:	8b 44 24 58          	mov    0x58(%esp),%eax
65c83963:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
65c8396a:	00 
65c8396b:	89 04 24             	mov    %eax,(%esp)
65c8396e:	e8 45 77 00 00       	call   65c8b0b8 <_rb_w32_open>
65c83973:	83 f8 ff             	cmp    $0xffffffff,%eax
65c83976:	89 c5                	mov    %eax,%ebp
65c83978:	0f 85 0b ee ff ff    	jne    65c82789 <_rgloader_load+0xbc9>
65c8397e:	e8 95 78 00 00       	call   65c8b218 <_rb_current_realfilepath>
65c83983:	83 f8 02             	cmp    $0x2,%eax
65c83986:	0f 84 28 fe ff ff    	je     65c837b4 <_rgloader_load+0x1bf4>
65c8398c:	f7 00 00 20 00 00    	testl  $0x2000,(%eax)
65c83992:	8d 58 0c             	lea    0xc(%eax),%ebx
65c83995:	74 0b                	je     65c839a2 <_rgloader_load+0x1de2>
65c83997:	8b 58 0c             	mov    0xc(%eax),%ebx
65c8399a:	85 db                	test   %ebx,%ebx
65c8399c:	0f 84 0b 09 00 00    	je     65c842ad <_rgloader_load+0x26ed>
65c839a2:	8b 44 24 58          	mov    0x58(%esp),%eax
65c839a6:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
65c839ad:	89 04 24             	mov    %eax,(%esp)
65c839b0:	e8 43 88 00 00       	call   65c8c1f8 <_strlen>
65c839b5:	ba ff 03 00 00       	mov    $0x3ff,%edx
65c839ba:	29 c2                	sub    %eax,%edx
65c839bc:	c6 84 14 94 00 00 00 	movb   $0x0,0x94(%esp,%edx,1)
65c839c3:	00 
65c839c4:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c839c8:	89 f3                	mov    %esi,%ebx
65c839ca:	89 54 24 08          	mov    %edx,0x8(%esp)
65c839ce:	89 34 24             	mov    %esi,(%esp)
65c839d1:	e8 12 88 00 00       	call   65c8c1e8 <_strncpy>
65c839d6:	89 c7                	mov    %eax,%edi
65c839d8:	8b 13                	mov    (%ebx),%edx
65c839da:	83 c3 04             	add    $0x4,%ebx
65c839dd:	8d 82 ff fe fe fe    	lea    -0x1010101(%edx),%eax
65c839e3:	f7 d2                	not    %edx
65c839e5:	21 d0                	and    %edx,%eax
65c839e7:	25 80 80 80 80       	and    $0x80808080,%eax
65c839ec:	74 ea                	je     65c839d8 <_rgloader_load+0x1e18>
65c839ee:	89 c2                	mov    %eax,%edx
65c839f0:	c1 ea 10             	shr    $0x10,%edx
65c839f3:	a9 80 80 00 00       	test   $0x8080,%eax
65c839f8:	0f 44 c2             	cmove  %edx,%eax
65c839fb:	8d 53 02             	lea    0x2(%ebx),%edx
65c839fe:	89 c1                	mov    %eax,%ecx
65c83a00:	0f 44 da             	cmove  %edx,%ebx
65c83a03:	00 c1                	add    %al,%cl
65c83a05:	83 db 03             	sbb    $0x3,%ebx
65c83a08:	29 f3                	sub    %esi,%ebx
65c83a0a:	0f 84 a4 fd ff ff    	je     65c837b4 <_rgloader_load+0x1bf4>
65c83a10:	83 eb 01             	sub    $0x1,%ebx
65c83a13:	0f 84 9b fd ff ff    	je     65c837b4 <_rgloader_load+0x1bf4>
65c83a19:	0f b6 04 1f          	movzbl (%edi,%ebx,1),%eax
65c83a1d:	3c 5c                	cmp    $0x5c,%al
65c83a1f:	74 24                	je     65c83a45 <_rgloader_load+0x1e85>
65c83a21:	3c 2f                	cmp    $0x2f,%al
65c83a23:	75 0f                	jne    65c83a34 <_rgloader_load+0x1e74>
65c83a25:	eb 1e                	jmp    65c83a45 <_rgloader_load+0x1e85>
65c83a27:	89 f6                	mov    %esi,%esi
65c83a29:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c83a30:	3c 5c                	cmp    $0x5c,%al
65c83a32:	74 11                	je     65c83a45 <_rgloader_load+0x1e85>
65c83a34:	83 eb 01             	sub    $0x1,%ebx
65c83a37:	0f 84 77 fd ff ff    	je     65c837b4 <_rgloader_load+0x1bf4>
65c83a3d:	0f b6 04 1f          	movzbl (%edi,%ebx,1),%eax
65c83a41:	3c 2f                	cmp    $0x2f,%al
65c83a43:	75 eb                	jne    65c83a30 <_rgloader_load+0x1e70>
65c83a45:	8b 44 24 58          	mov    0x58(%esp),%eax
65c83a49:	89 44 24 04          	mov    %eax,0x4(%esp)
65c83a4d:	8d 44 3b 01          	lea    0x1(%ebx,%edi,1),%eax
65c83a51:	89 04 24             	mov    %eax,(%esp)
65c83a54:	e8 a7 87 00 00       	call   65c8c200 <_strcpy>
65c83a59:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
65c83a60:	00 
65c83a61:	89 3c 24             	mov    %edi,(%esp)
65c83a64:	e8 3f 76 00 00       	call   65c8b0a8 <_rb_w32_uopen>
65c83a69:	83 f8 ff             	cmp    $0xffffffff,%eax
65c83a6c:	0f 84 b5 04 00 00    	je     65c83f27 <_rgloader_load+0x2367>
65c83a72:	89 c5                	mov    %eax,%ebp
65c83a74:	e9 10 ed ff ff       	jmp    65c82789 <_rgloader_load+0xbc9>
65c83a79:	89 c3                	mov    %eax,%ebx
65c83a7b:	a1 48 36 c9 65       	mov    0x65c93648,%eax
65c83a80:	89 44 24 28          	mov    %eax,0x28(%esp)
65c83a84:	e8 6f 76 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c83a89:	89 04 24             	mov    %eax,(%esp)
65c83a8c:	e8 5f 76 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c83a91:	89 44 24 2c          	mov    %eax,0x2c(%esp)
65c83a95:	89 44 24 04          	mov    %eax,0x4(%esp)
65c83a99:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c83a9e:	89 04 24             	mov    %eax,(%esp)
65c83aa1:	e8 e2 76 00 00       	call   65c8b188 <_rb_hash_aref>
65c83aa6:	c7 04 24 73 e1 c8 65 	movl   $0x65c8e173,(%esp)
65c83aad:	89 c6                	mov    %eax,%esi
65c83aaf:	e8 3c 76 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c83ab4:	83 fe 02             	cmp    $0x2,%esi
65c83ab7:	89 c5                	mov    %eax,%ebp
65c83ab9:	0f 84 ed 05 00 00    	je     65c840ac <_rgloader_load+0x24ec>
65c83abf:	8b 44 24 28          	mov    0x28(%esp),%eax
65c83ac3:	3d ff ff ff 3f       	cmp    $0x3fffffff,%eax
65c83ac8:	0f 87 f4 04 00 00    	ja     65c83fc2 <_rgloader_load+0x2402>
65c83ace:	8d 44 00 01          	lea    0x1(%eax,%eax,1),%eax
65c83ad2:	89 34 24             	mov    %esi,(%esp)
65c83ad5:	89 44 24 08          	mov    %eax,0x8(%esp)
65c83ad9:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c83add:	e8 9e 76 00 00       	call   65c8b180 <_rb_hash_aset>
65c83ae2:	8b 77 08             	mov    0x8(%edi),%esi
65c83ae5:	03 37                	add    (%edi),%esi
65c83ae7:	89 3c 24             	mov    %edi,(%esp)
65c83aea:	e8 41 0d 00 00       	call   65c84830 <_mstream_close>
65c83aef:	8b 44 24 30          	mov    0x30(%esp),%eax
65c83af3:	8b 80 1c 07 00 00    	mov    0x71c(%eax),%eax
65c83af9:	85 c0                	test   %eax,%eax
65c83afb:	74 37                	je     65c83b34 <_rgloader_load+0x1f74>
65c83afd:	89 04 24             	mov    %eax,(%esp)
65c83b00:	e8 f3 86 00 00       	call   65c8c1f8 <_strlen>
65c83b05:	83 c0 01             	add    $0x1,%eax
65c83b08:	89 44 24 04          	mov    %eax,0x4(%esp)
65c83b0c:	8b 44 24 44          	mov    0x44(%esp),%eax
65c83b10:	89 04 24             	mov    %eax,(%esp)
65c83b13:	e8 58 75 00 00       	call   65c8b070 <_ruby_xrealloc>
65c83b18:	89 c1                	mov    %eax,%ecx
65c83b1a:	89 44 24 44          	mov    %eax,0x44(%esp)
65c83b1e:	8b 44 24 30          	mov    0x30(%esp),%eax
65c83b22:	8b 80 1c 07 00 00    	mov    0x71c(%eax),%eax
65c83b28:	89 0c 24             	mov    %ecx,(%esp)
65c83b2b:	89 44 24 04          	mov    %eax,0x4(%esp)
65c83b2f:	e8 cc 86 00 00       	call   65c8c200 <_strcpy>
65c83b34:	8b 7c 24 44          	mov    0x44(%esp),%edi
65c83b38:	89 3c 24             	mov    %edi,(%esp)
65c83b3b:	e8 b8 86 00 00       	call   65c8c1f8 <_strlen>
65c83b40:	89 44 24 08          	mov    %eax,0x8(%esp)
65c83b44:	8d 84 24 98 04 00 00 	lea    0x498(%esp),%eax
65c83b4b:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c83b4f:	89 04 24             	mov    %eax,(%esp)
65c83b52:	e8 b9 31 00 00       	call   65c86d10 <_bf_init>
65c83b57:	8d 84 24 98 04 00 00 	lea    0x498(%esp),%eax
65c83b5e:	89 5c 24 08          	mov    %ebx,0x8(%esp)
65c83b62:	89 74 24 04          	mov    %esi,0x4(%esp)
65c83b66:	89 04 24             	mov    %eax,(%esp)
65c83b69:	e8 a2 3c 00 00       	call   65c87810 <_bf_decrypt_buffer>
65c83b6e:	89 3c 24             	mov    %edi,(%esp)
65c83b71:	e8 12 75 00 00       	call   65c8b088 <_ruby_xfree>
65c83b76:	39 5e 04             	cmp    %ebx,0x4(%esi)
65c83b79:	8b 3e                	mov    (%esi),%edi
65c83b7b:	0f 46 5e 04          	cmovbe 0x4(%esi),%ebx
65c83b7f:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
65c83b85:	89 34 24             	mov    %esi,(%esp)
65c83b88:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c83b8c:	e8 1f 40 00 00       	call   65c87bb0 <__crc32>
65c83b91:	39 c7                	cmp    %eax,%edi
65c83b93:	8b 44 24 30          	mov    0x30(%esp),%eax
65c83b97:	89 04 24             	mov    %eax,(%esp)
65c83b9a:	0f 85 e3 06 00 00    	jne    65c84283 <_rgloader_load+0x26c3>
65c83ba0:	e8 3b 50 00 00       	call   65c88be0 <_free_license>
65c83ba5:	8b 44 24 38          	mov    0x38(%esp),%eax
65c83ba9:	85 c0                	test   %eax,%eax
65c83bab:	74 08                	je     65c83bb5 <_rgloader_load+0x1ff5>
65c83bad:	89 04 24             	mov    %eax,(%esp)
65c83bb0:	e8 d3 74 00 00       	call   65c8b088 <_ruby_xfree>
65c83bb5:	8b 44 24 40          	mov    0x40(%esp),%eax
65c83bb9:	89 04 24             	mov    %eax,(%esp)
65c83bbc:	e8 c7 74 00 00       	call   65c8b088 <_ruby_xfree>
65c83bc1:	8b 6e 08             	mov    0x8(%esi),%ebp
65c83bc4:	85 ed                	test   %ebp,%ebp
65c83bc6:	0f 85 c1 01 00 00    	jne    65c83d8d <_rgloader_load+0x21cd>
65c83bcc:	83 eb 0f             	sub    $0xf,%ebx
65c83bcf:	83 c6 0c             	add    $0xc,%esi
65c83bd2:	89 1c 24             	mov    %ebx,(%esp)
65c83bd5:	e8 a6 74 00 00       	call   65c8b080 <_ruby_xmalloc>
65c83bda:	89 5c 24 08          	mov    %ebx,0x8(%esp)
65c83bde:	89 74 24 04          	mov    %esi,0x4(%esp)
65c83be2:	89 c7                	mov    %eax,%edi
65c83be4:	89 04 24             	mov    %eax,(%esp)
65c83be7:	e8 44 86 00 00       	call   65c8c230 <_memcpy>
65c83bec:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c83bf0:	89 04 24             	mov    %eax,(%esp)
65c83bf3:	e8 90 74 00 00       	call   65c8b088 <_ruby_xfree>
65c83bf8:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c83bfc:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
65c83c03:	00 
65c83c04:	89 3c 24             	mov    %edi,(%esp)
65c83c07:	e8 c4 0b 00 00       	call   65c847d0 <_mstream_open_ex>
65c83c0c:	85 c0                	test   %eax,%eax
65c83c0e:	89 c3                	mov    %eax,%ebx
65c83c10:	0f 84 53 01 00 00    	je     65c83d69 <_rgloader_load+0x21a9>
65c83c16:	89 04 24             	mov    %eax,(%esp)
65c83c19:	c7 05 e4 30 c9 65 00 	movl   $0x0,0x65c930e4
65c83c20:	00 00 00 
65c83c23:	e8 b8 12 00 00       	call   65c84ee0 <__decode_long>
65c83c28:	89 43 04             	mov    %eax,0x4(%ebx)
65c83c2b:	a1 20 30 c9 65       	mov    0x65c93020,%eax
65c83c30:	85 c0                	test   %eax,%eax
65c83c32:	0f 84 18 03 00 00    	je     65c83f50 <_rgloader_load+0x2390>
65c83c38:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
65c83c3f:	e8 3c 74 00 00       	call   65c8b080 <_ruby_xmalloc>
65c83c44:	89 c6                	mov    %eax,%esi
65c83c46:	e8 fd 75 00 00       	call   65c8b248 <_rb_ast_new>
65c83c4b:	89 06                	mov    %eax,(%esi)
65c83c4d:	89 04 24             	mov    %eax,(%esp)
65c83c50:	89 c5                	mov    %eax,%ebp
65c83c52:	e8 f9 75 00 00       	call   65c8b250 <_rb_ast_mark>
65c83c57:	c7 46 04 00 00 00 00 	movl   $0x0,0x4(%esi)
65c83c5e:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c83c62:	89 34 24             	mov    %esi,(%esp)
65c83c65:	e8 46 23 00 00       	call   65c85fb0 <__decode_node>
65c83c6a:	89 1c 24             	mov    %ebx,(%esp)
65c83c6d:	89 44 24 28          	mov    %eax,0x28(%esp)
65c83c71:	e8 ba 0b 00 00       	call   65c84830 <_mstream_close>
65c83c76:	89 3c 24             	mov    %edi,(%esp)
65c83c79:	e8 0a 74 00 00       	call   65c8b088 <_ruby_xfree>
65c83c7e:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c83c83:	85 c0                	test   %eax,%eax
65c83c85:	0f 85 f0 00 00 00    	jne    65c83d7b <_rgloader_load+0x21bb>
65c83c8b:	8b 7c 24 28          	mov    0x28(%esp),%edi
65c83c8f:	85 ff                	test   %edi,%edi
65c83c91:	0f 84 e4 00 00 00    	je     65c83d7b <_rgloader_load+0x21bb>
65c83c97:	e8 3c 74 00 00       	call   65c8b0d8 <_rb_thread_current>
65c83c9c:	8b 58 10             	mov    0x10(%eax),%ebx
65c83c9f:	8b 43 30             	mov    0x30(%ebx),%eax
65c83ca2:	89 84 24 90 00 00 00 	mov    %eax,0x90(%esp)
65c83ca9:	8b 43 2c             	mov    0x2c(%ebx),%eax
65c83cac:	89 84 24 94 00 00 00 	mov    %eax,0x94(%esp)
65c83cb3:	8b 84 24 00 15 00 00 	mov    0x1500(%esp),%eax
65c83cba:	c7 43 30 00 00 00 00 	movl   $0x0,0x30(%ebx)
65c83cc1:	89 43 2c             	mov    %eax,0x2c(%ebx)
65c83cc4:	8b 44 24 28          	mov    0x28(%esp),%eax
65c83cc8:	c7 45 0c 00 00 00 00 	movl   $0x0,0xc(%ebp)
65c83ccf:	c7 45 10 02 00 00 00 	movl   $0x2,0x10(%ebp)
65c83cd6:	89 45 08             	mov    %eax,0x8(%ebp)
65c83cd9:	c7 44 24 04 09 00 00 	movl   $0x9,0x4(%esp)
65c83ce0:	00 
65c83ce1:	c7 04 24 86 e1 c8 65 	movl   $0x65c8e186,(%esp)
65c83ce8:	e8 bb 74 00 00       	call   65c8b1a8 <_rb_fstring_new>
65c83ced:	89 c7                	mov    %eax,%edi
65c83cef:	e8 04 74 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c83cf4:	89 04 24             	mov    %eax,(%esp)
65c83cf7:	e8 f4 73 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c83cfc:	89 44 24 28          	mov    %eax,0x28(%esp)
65c83d00:	e8 13 75 00 00       	call   65c8b218 <_rb_current_realfilepath>
65c83d05:	8b 54 24 28          	mov    0x28(%esp),%edx
65c83d09:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c83d0d:	8d 45 08             	lea    0x8(%ebp),%eax
65c83d10:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c83d14:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
65c83d1b:	00 
65c83d1c:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
65c83d23:	00 
65c83d24:	89 04 24             	mov    %eax,(%esp)
65c83d27:	89 54 24 08          	mov    %edx,0x8(%esp)
65c83d2b:	e8 10 74 00 00       	call   65c8b140 <_rb_iseq_new>
65c83d30:	89 2c 24             	mov    %ebp,(%esp)
65c83d33:	89 c7                	mov    %eax,%edi
65c83d35:	e8 1e 75 00 00       	call   65c8b258 <_rb_ast_dispose>
65c83d3a:	89 34 24             	mov    %esi,(%esp)
65c83d3d:	e8 46 73 00 00       	call   65c8b088 <_ruby_xfree>
65c83d42:	89 3c 24             	mov    %edi,(%esp)
65c83d45:	e8 fe 73 00 00       	call   65c8b148 <_rb_iseq_eval>
65c83d4a:	8b 94 24 94 00 00 00 	mov    0x94(%esp),%edx
65c83d51:	89 53 2c             	mov    %edx,0x2c(%ebx)
65c83d54:	8b 94 24 90 00 00 00 	mov    0x90(%esp),%edx
65c83d5b:	89 53 30             	mov    %edx,0x30(%ebx)
65c83d5e:	81 c4 ec 14 00 00    	add    $0x14ec,%esp
65c83d64:	5b                   	pop    %ebx
65c83d65:	5e                   	pop    %esi
65c83d66:	5f                   	pop    %edi
65c83d67:	5d                   	pop    %ebp
65c83d68:	c3                   	ret
65c83d69:	89 3c 24             	mov    %edi,(%esp)
65c83d6c:	c7 05 e4 30 c9 65 03 	movl   $0x3,0x65c930e4
65c83d73:	00 00 00 
65c83d76:	e8 0d 73 00 00       	call   65c8b088 <_ruby_xfree>
65c83d7b:	e8 b0 2c 00 00       	call   65c86a30 <_decode_check>
65c83d80:	81 c4 ec 14 00 00    	add    $0x14ec,%esp
65c83d86:	31 c0                	xor    %eax,%eax
65c83d88:	5b                   	pop    %ebx
65c83d89:	5e                   	pop    %esi
65c83d8a:	5f                   	pop    %edi
65c83d8b:	5d                   	pop    %ebp
65c83d8c:	c3                   	ret
65c83d8d:	89 2c 24             	mov    %ebp,(%esp)
65c83d90:	83 eb 0f             	sub    $0xf,%ebx
65c83d93:	83 c6 0c             	add    $0xc,%esi
65c83d96:	e8 e5 72 00 00       	call   65c8b080 <_ruby_xmalloc>
65c83d9b:	89 c7                	mov    %eax,%edi
65c83d9d:	8d 84 24 94 00 00 00 	lea    0x94(%esp),%eax
65c83da4:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
65c83dab:	00 
65c83dac:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c83db0:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c83db4:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c83db8:	89 34 24             	mov    %esi,(%esp)
65c83dbb:	e8 a0 45 00 00       	call   65c88360 <_lz_decompress>
65c83dc0:	85 c0                	test   %eax,%eax
65c83dc2:	75 0f                	jne    65c83dd3 <_rgloader_load+0x2213>
65c83dc4:	8b 9c 24 94 00 00 00 	mov    0x94(%esp),%ebx
65c83dcb:	39 eb                	cmp    %ebp,%ebx
65c83dcd:	0f 84 19 fe ff ff    	je     65c83bec <_rgloader_load+0x202c>
65c83dd3:	89 3c 24             	mov    %edi,(%esp)
65c83dd6:	89 44 24 28          	mov    %eax,0x28(%esp)
65c83dda:	e8 a9 72 00 00       	call   65c8b088 <_ruby_xfree>
65c83ddf:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c83de3:	e9 eb ea ff ff       	jmp    65c828d3 <_rgloader_load+0xd13>
65c83de8:	90                   	nop
65c83de9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c83df0:	e8 03 73 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c83df5:	c7 04 24 13 00 00 00 	movl   $0x13,(%esp)
65c83dfc:	89 44 24 04          	mov    %eax,0x4(%esp)
65c83e00:	e8 ab d7 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c83e05:	89 f8                	mov    %edi,%eax
65c83e07:	89 2c 24             	mov    %ebp,(%esp)
65c83e0a:	29 e8                	sub    %ebp,%eax
65c83e0c:	89 44 24 04          	mov    %eax,0x4(%esp)
65c83e10:	e8 cb 3d 00 00       	call   65c87be0 <__crc32nl>
65c83e15:	89 44 24 2c          	mov    %eax,0x2c(%esp)
65c83e19:	0f b6 07             	movzbl (%edi),%eax
65c83e1c:	3c 0d                	cmp    $0xd,%al
65c83e1e:	74 10                	je     65c83e30 <_rgloader_load+0x2270>
65c83e20:	3c 0a                	cmp    $0xa,%al
65c83e22:	0f 85 34 eb ff ff    	jne    65c8295c <_rgloader_load+0xd9c>
65c83e28:	90                   	nop
65c83e29:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c83e30:	83 c7 01             	add    $0x1,%edi
65c83e33:	39 fb                	cmp    %edi,%ebx
65c83e35:	0f 86 21 eb ff ff    	jbe    65c8295c <_rgloader_load+0xd9c>
65c83e3b:	0f b6 07             	movzbl (%edi),%eax
65c83e3e:	3c 0a                	cmp    $0xa,%al
65c83e40:	74 ee                	je     65c83e30 <_rgloader_load+0x2270>
65c83e42:	3c 0d                	cmp    $0xd,%al
65c83e44:	74 ea                	je     65c83e30 <_rgloader_load+0x2270>
65c83e46:	e9 11 eb ff ff       	jmp    65c8295c <_rgloader_load+0xd9c>
65c83e4b:	89 34 24             	mov    %esi,(%esp)
65c83e4e:	e8 35 72 00 00       	call   65c8b088 <_ruby_xfree>
65c83e53:	89 1c 24             	mov    %ebx,(%esp)
65c83e56:	e8 2d 72 00 00       	call   65c8b088 <_ruby_xfree>
65c83e5b:	8b 44 24 30          	mov    0x30(%esp),%eax
65c83e5f:	89 04 24             	mov    %eax,(%esp)
65c83e62:	e8 79 4d 00 00       	call   65c88be0 <_free_license>
65c83e67:	8b 44 24 38          	mov    0x38(%esp),%eax
65c83e6b:	85 c0                	test   %eax,%eax
65c83e6d:	74 08                	je     65c83e77 <_rgloader_load+0x22b7>
65c83e6f:	89 04 24             	mov    %eax,(%esp)
65c83e72:	e8 11 72 00 00       	call   65c8b088 <_ruby_xfree>
65c83e77:	8b 44 24 40          	mov    0x40(%esp),%eax
65c83e7b:	89 04 24             	mov    %eax,(%esp)
65c83e7e:	e8 05 72 00 00       	call   65c8b088 <_ruby_xfree>
65c83e83:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c83e87:	89 04 24             	mov    %eax,(%esp)
65c83e8a:	e8 f9 71 00 00       	call   65c8b088 <_ruby_xfree>
65c83e8f:	8b 44 24 44          	mov    0x44(%esp),%eax
65c83e93:	89 04 24             	mov    %eax,(%esp)
65c83e96:	e8 ed 71 00 00       	call   65c8b088 <_ruby_xfree>
65c83e9b:	c7 04 24 05 00 00 00 	movl   $0x5,(%esp)
65c83ea2:	e8 09 d7 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c83ea7:	89 f6                	mov    %esi,%esi
65c83ea9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c83eb0:	0f b6 94 24 a0 00 00 	movzbl 0xa0(%esp),%edx
65c83eb7:	00 
65c83eb8:	8b 84 24 94 00 00 00 	mov    0x94(%esp),%eax
65c83ebf:	c1 e0 18             	shl    $0x18,%eax
65c83ec2:	09 d0                	or     %edx,%eax
65c83ec4:	8b 94 24 98 00 00 00 	mov    0x98(%esp),%edx
65c83ecb:	c1 e2 10             	shl    $0x10,%edx
65c83ece:	81 e2 00 00 ff 00    	and    $0xff0000,%edx
65c83ed4:	09 d0                	or     %edx,%eax
65c83ed6:	8b 94 24 9c 00 00 00 	mov    0x9c(%esp),%edx
65c83edd:	c1 e2 08             	shl    $0x8,%edx
65c83ee0:	0f b7 d2             	movzwl %dx,%edx
65c83ee3:	09 d0                	or     %edx,%eax
65c83ee5:	89 44 24 50          	mov    %eax,0x50(%esp)
65c83ee9:	0f 84 85 f9 ff ff    	je     65c83874 <_rgloader_load+0x1cb4>
65c83eef:	8b 44 24 30          	mov    0x30(%esp),%eax
65c83ef3:	8b 88 20 03 00 00    	mov    0x320(%eax),%ecx
65c83ef9:	85 c9                	test   %ecx,%ecx
65c83efb:	0f 85 51 ed ff ff    	jne    65c82c52 <_rgloader_load+0x1092>
65c83f01:	e9 6e f9 ff ff       	jmp    65c83874 <_rgloader_load+0x1cb4>
65c83f06:	e8 6d 72 00 00       	call   65c8b178 <_rb_hash_new>
65c83f0b:	89 c7                	mov    %eax,%edi
65c83f0d:	89 44 24 08          	mov    %eax,0x8(%esp)
65c83f11:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c83f16:	89 74 24 04          	mov    %esi,0x4(%esp)
65c83f1a:	89 04 24             	mov    %eax,(%esp)
65c83f1d:	e8 5e 72 00 00       	call   65c8b180 <_rb_hash_aset>
65c83f22:	e9 50 f3 ff ff       	jmp    65c83277 <_rgloader_load+0x16b7>
65c83f27:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
65c83f2e:	00 
65c83f2f:	89 3c 24             	mov    %edi,(%esp)
65c83f32:	e8 81 71 00 00       	call   65c8b0b8 <_rb_w32_open>
65c83f37:	83 f8 ff             	cmp    $0xffffffff,%eax
65c83f3a:	0f 84 d0 fa ff ff    	je     65c83a10 <_rgloader_load+0x1e50>
65c83f40:	89 c5                	mov    %eax,%ebp
65c83f42:	e9 42 e8 ff ff       	jmp    65c82789 <_rgloader_load+0xbc9>
65c83f47:	89 f6                	mov    %esi,%esi
65c83f49:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c83f50:	8b 94 24 04 15 00 00 	mov    0x1504(%esp),%edx
65c83f57:	8b 02                	mov    (%edx),%eax
65c83f59:	c1 e8 16             	shr    $0x16,%eax
65c83f5c:	83 e0 7f             	and    $0x7f,%eax
65c83f5f:	83 f8 7f             	cmp    $0x7f,%eax
65c83f62:	0f 84 69 01 00 00    	je     65c840d1 <_rgloader_load+0x2511>
65c83f68:	89 04 24             	mov    %eax,(%esp)
65c83f6b:	e8 70 72 00 00       	call   65c8b1e0 <_rb_enc_from_index>
65c83f70:	85 c0                	test   %eax,%eax
65c83f72:	a3 20 30 c9 65       	mov    %eax,0x65c93020
65c83f77:	0f 85 bb fc ff ff    	jne    65c83c38 <_rgloader_load+0x2078>
65c83f7d:	e8 46 71 00 00       	call   65c8b0c8 <_rb_usascii_encoding>
65c83f82:	a3 20 30 c9 65       	mov    %eax,0x65c93020
65c83f87:	e9 ac fc ff ff       	jmp    65c83c38 <_rgloader_load+0x2078>
65c83f8c:	b8 16 e1 c8 65       	mov    $0x65c8e116,%eax
65c83f91:	e8 ba da ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c83f96:	85 c0                	test   %eax,%eax
65c83f98:	89 44 24 34          	mov    %eax,0x34(%esp)
65c83f9c:	0f 84 5c 01 00 00    	je     65c840fe <_rgloader_load+0x253e>
65c83fa2:	c7 44 24 04 3a 00 00 	movl   $0x3a,0x4(%esp)
65c83fa9:	00 
65c83faa:	89 04 24             	mov    %eax,(%esp)
65c83fad:	e8 56 82 00 00       	call   65c8c208 <_strchr>
65c83fb2:	85 c0                	test   %eax,%eax
65c83fb4:	0f 84 21 ee ff ff    	je     65c82ddb <_rgloader_load+0x121b>
65c83fba:	c6 00 00             	movb   $0x0,(%eax)
65c83fbd:	e9 19 ee ff ff       	jmp    65c82ddb <_rgloader_load+0x121b>
65c83fc2:	89 04 24             	mov    %eax,(%esp)
65c83fc5:	e8 06 71 00 00       	call   65c8b0d0 <_rb_uint2big>
65c83fca:	e9 03 fb ff ff       	jmp    65c83ad2 <_rgloader_load+0x1f12>
65c83fcf:	ba cf e0 c8 65       	mov    $0x65c8e0cf,%edx
65c83fd4:	e9 89 f6 ff ff       	jmp    65c83662 <_rgloader_load+0x1aa2>
65c83fd9:	b8 16 e1 c8 65       	mov    $0x65c8e116,%eax
65c83fde:	e8 6d da ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c83fe3:	85 c0                	test   %eax,%eax
65c83fe5:	89 44 24 34          	mov    %eax,0x34(%esp)
65c83fe9:	74 3a                	je     65c84025 <_rgloader_load+0x2465>
65c83feb:	c7 44 24 04 3a 00 00 	movl   $0x3a,0x4(%esp)
65c83ff2:	00 
65c83ff3:	89 04 24             	mov    %eax,(%esp)
65c83ff6:	e8 0d 82 00 00       	call   65c8c208 <_strchr>
65c83ffb:	85 c0                	test   %eax,%eax
65c83ffd:	74 03                	je     65c84002 <_rgloader_load+0x2442>
65c83fff:	c6 00 00             	movb   $0x0,(%eax)
65c84002:	8b 5c 24 34          	mov    0x34(%esp),%ebx
65c84006:	89 1c 24             	mov    %ebx,(%esp)
65c84009:	e8 ea 81 00 00       	call   65c8c1f8 <_strlen>
65c8400e:	89 c1                	mov    %eax,%ecx
65c84010:	89 44 24 28          	mov    %eax,0x28(%esp)
65c84014:	89 d8                	mov    %ebx,%eax
65c84016:	01 cb                	add    %ecx,%ebx
65c84018:	39 c3                	cmp    %eax,%ebx
65c8401a:	0f 87 a0 ec ff ff    	ja     65c82cc0 <_rgloader_load+0x1100>
65c84020:	e9 bd ec ff ff       	jmp    65c82ce2 <_rgloader_load+0x1122>
65c84025:	b8 22 e1 c8 65       	mov    $0x65c8e122,%eax
65c8402a:	e8 21 da ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c8402f:	85 c0                	test   %eax,%eax
65c84031:	89 44 24 34          	mov    %eax,0x34(%esp)
65c84035:	75 b4                	jne    65c83feb <_rgloader_load+0x242b>
65c84037:	8b 44 24 30          	mov    0x30(%esp),%eax
65c8403b:	89 04 24             	mov    %eax,(%esp)
65c8403e:	e8 9d 4b 00 00       	call   65c88be0 <_free_license>
65c84043:	8b 44 24 38          	mov    0x38(%esp),%eax
65c84047:	85 c0                	test   %eax,%eax
65c84049:	74 0c                	je     65c84057 <_rgloader_load+0x2497>
65c8404b:	8b 44 24 38          	mov    0x38(%esp),%eax
65c8404f:	89 04 24             	mov    %eax,(%esp)
65c84052:	e8 31 70 00 00       	call   65c8b088 <_ruby_xfree>
65c84057:	8b 44 24 40          	mov    0x40(%esp),%eax
65c8405b:	89 04 24             	mov    %eax,(%esp)
65c8405e:	e8 25 70 00 00       	call   65c8b088 <_ruby_xfree>
65c84063:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c84067:	89 04 24             	mov    %eax,(%esp)
65c8406a:	e8 19 70 00 00       	call   65c8b088 <_ruby_xfree>
65c8406f:	8b 44 24 44          	mov    0x44(%esp),%eax
65c84073:	89 04 24             	mov    %eax,(%esp)
65c84076:	e8 0d 70 00 00       	call   65c8b088 <_ruby_xfree>
65c8407b:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
65c84082:	e8 29 d5 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c84087:	89 f6                	mov    %esi,%esi
65c84089:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c84090:	b8 ff e0 c8 65       	mov    $0x65c8e0ff,%eax
65c84095:	e8 b6 d9 ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c8409a:	85 c0                	test   %eax,%eax
65c8409c:	0f 85 ad f4 ff ff    	jne    65c8354f <_rgloader_load+0x198f>
65c840a2:	ba 01 00 00 00       	mov    $0x1,%edx
65c840a7:	e9 21 f5 ff ff       	jmp    65c835cd <_rgloader_load+0x1a0d>
65c840ac:	e8 c7 70 00 00       	call   65c8b178 <_rb_hash_new>
65c840b1:	89 c6                	mov    %eax,%esi
65c840b3:	89 44 24 08          	mov    %eax,0x8(%esp)
65c840b7:	8b 44 24 2c          	mov    0x2c(%esp),%eax
65c840bb:	89 44 24 04          	mov    %eax,0x4(%esp)
65c840bf:	a1 3c 30 c9 65       	mov    0x65c9303c,%eax
65c840c4:	89 04 24             	mov    %eax,(%esp)
65c840c7:	e8 b4 70 00 00       	call   65c8b180 <_rb_hash_aset>
65c840cc:	e9 ee f9 ff ff       	jmp    65c83abf <_rgloader_load+0x1eff>
65c840d1:	89 14 24             	mov    %edx,(%esp)
65c840d4:	e8 ff 70 00 00       	call   65c8b1d8 <_rb_enc_get_index>
65c840d9:	e9 8a fe ff ff       	jmp    65c83f68 <_rgloader_load+0x23a8>
65c840de:	b8 ff e0 c8 65       	mov    $0x65c8e0ff,%eax
65c840e3:	e8 68 d9 ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c840e8:	85 c0                	test   %eax,%eax
65c840ea:	0f 84 84 f7 ff ff    	je     65c83874 <_rgloader_load+0x1cb4>
65c840f0:	e9 3a f7 ff ff       	jmp    65c8382f <_rgloader_load+0x1c6f>
65c840f5:	89 ef                	mov    %ebp,%edi
65c840f7:	31 c0                	xor    %eax,%eax
65c840f9:	e9 c6 f0 ff ff       	jmp    65c831c4 <_rgloader_load+0x1604>
65c840fe:	b8 22 e1 c8 65       	mov    $0x65c8e122,%eax
65c84103:	e8 48 d9 ff ff       	call   65c81a50 <_rgloader_get_mac_addresses+0xd0>
65c84108:	85 c0                	test   %eax,%eax
65c8410a:	89 44 24 34          	mov    %eax,0x34(%esp)
65c8410e:	0f 84 c7 ec ff ff    	je     65c82ddb <_rgloader_load+0x121b>
65c84114:	e9 89 fe ff ff       	jmp    65c83fa2 <_rgloader_load+0x23e2>
65c84119:	89 34 24             	mov    %esi,(%esp)
65c8411c:	e8 67 6f 00 00       	call   65c8b088 <_ruby_xfree>
65c84121:	e9 35 fd ff ff       	jmp    65c83e5b <_rgloader_load+0x229b>
65c84126:	8b 44 24 44          	mov    0x44(%esp),%eax
65c8412a:	89 04 24             	mov    %eax,(%esp)
65c8412d:	e8 56 6f 00 00       	call   65c8b088 <_ruby_xfree>
65c84132:	8b 44 24 30          	mov    0x30(%esp),%eax
65c84136:	89 04 24             	mov    %eax,(%esp)
65c84139:	e8 a2 4a 00 00       	call   65c88be0 <_free_license>
65c8413e:	8b 44 24 38          	mov    0x38(%esp),%eax
65c84142:	85 c0                	test   %eax,%eax
65c84144:	74 08                	je     65c8414e <_rgloader_load+0x258e>
65c84146:	89 04 24             	mov    %eax,(%esp)
65c84149:	e8 3a 6f 00 00       	call   65c8b088 <_ruby_xfree>
65c8414e:	8b 44 24 40          	mov    0x40(%esp),%eax
65c84152:	89 04 24             	mov    %eax,(%esp)
65c84155:	e8 2e 6f 00 00       	call   65c8b088 <_ruby_xfree>
65c8415a:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c8415e:	89 04 24             	mov    %eax,(%esp)
65c84161:	e8 22 6f 00 00       	call   65c8b088 <_ruby_xfree>
65c84166:	c7 04 24 ff 00 00 00 	movl   $0xff,(%esp)
65c8416d:	e8 3e d4 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c84172:	8b 44 24 30          	mov    0x30(%esp),%eax
65c84176:	89 04 24             	mov    %eax,(%esp)
65c84179:	e8 62 4a 00 00       	call   65c88be0 <_free_license>
65c8417e:	8b 44 24 40          	mov    0x40(%esp),%eax
65c84182:	89 04 24             	mov    %eax,(%esp)
65c84185:	e8 fe 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c8418a:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c8418e:	89 04 24             	mov    %eax,(%esp)
65c84191:	e8 f2 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c84196:	8b 44 24 44          	mov    0x44(%esp),%eax
65c8419a:	89 04 24             	mov    %eax,(%esp)
65c8419d:	e8 e6 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c841a2:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c841a6:	c7 04 24 15 00 00 00 	movl   $0x15,(%esp)
65c841ad:	e8 fe d3 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c841b2:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c841b6:	89 04 24             	mov    %eax,(%esp)
65c841b9:	e8 ca 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c841be:	8b 44 24 44          	mov    0x44(%esp),%eax
65c841c2:	89 04 24             	mov    %eax,(%esp)
65c841c5:	e8 be 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c841ca:	e8 29 6f 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c841cf:	c7 04 24 0c 00 00 00 	movl   $0xc,(%esp)
65c841d6:	89 44 24 04          	mov    %eax,0x4(%esp)
65c841da:	e8 d1 d3 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c841df:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c841e3:	89 04 24             	mov    %eax,(%esp)
65c841e6:	e8 9d 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c841eb:	c7 04 24 13 00 00 00 	movl   $0x13,(%esp)
65c841f2:	e8 b9 d3 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c841f7:	8b 44 24 38          	mov    0x38(%esp),%eax
65c841fb:	89 04 24             	mov    %eax,(%esp)
65c841fe:	e8 85 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c84203:	89 3c 24             	mov    %edi,(%esp)
65c84206:	e8 7d 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c8420b:	8b 44 24 30          	mov    0x30(%esp),%eax
65c8420f:	89 04 24             	mov    %eax,(%esp)
65c84212:	e8 c9 49 00 00       	call   65c88be0 <_free_license>
65c84217:	8b 44 24 40          	mov    0x40(%esp),%eax
65c8421b:	89 04 24             	mov    %eax,(%esp)
65c8421e:	e8 65 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c84223:	8b 44 24 44          	mov    0x44(%esp),%eax
65c84227:	89 04 24             	mov    %eax,(%esp)
65c8422a:	e8 59 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c8422f:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c84233:	89 04 24             	mov    %eax,(%esp)
65c84236:	e8 4d 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c8423b:	c7 04 24 06 00 00 00 	movl   $0x6,(%esp)
65c84242:	e8 69 d3 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c84247:	8b 44 24 38          	mov    0x38(%esp),%eax
65c8424b:	89 04 24             	mov    %eax,(%esp)
65c8424e:	e8 35 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c84253:	8b 44 24 40          	mov    0x40(%esp),%eax
65c84257:	89 04 24             	mov    %eax,(%esp)
65c8425a:	e8 29 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c8425f:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c84263:	89 04 24             	mov    %eax,(%esp)
65c84266:	e8 1d 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c8426b:	8b 44 24 44          	mov    0x44(%esp),%eax
65c8426f:	89 04 24             	mov    %eax,(%esp)
65c84272:	e8 11 6e 00 00       	call   65c8b088 <_ruby_xfree>
65c84277:	c7 04 24 06 00 00 00 	movl   $0x6,(%esp)
65c8427e:	e8 2d d3 ff ff       	call   65c815b0 <_rgloader_get_machine_id+0x40>
65c84283:	e8 58 49 00 00       	call   65c88be0 <_free_license>
65c84288:	8b 44 24 38          	mov    0x38(%esp),%eax
65c8428c:	85 c0                	test   %eax,%eax
65c8428e:	74 08                	je     65c84298 <_rgloader_load+0x26d8>
65c84290:	89 04 24             	mov    %eax,(%esp)
65c84293:	e8 f0 6d 00 00       	call   65c8b088 <_ruby_xfree>
65c84298:	8b 44 24 40          	mov    0x40(%esp),%eax
65c8429c:	89 04 24             	mov    %eax,(%esp)
65c8429f:	e8 e4 6d 00 00       	call   65c8b088 <_ruby_xfree>
65c842a4:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c842a8:	e9 15 ff ff ff       	jmp    65c841c2 <_rgloader_load+0x2602>
65c842ad:	c7 04 24 6b e0 c8 65 	movl   $0x65c8e06b,(%esp)
65c842b4:	e8 57 6f 00 00       	call   65c8b210 <_rb_debug_rstring_null_ptr>
65c842b9:	e9 e4 f6 ff ff       	jmp    65c839a2 <_rgloader_load+0x1de2>
65c842be:	66 90                	xchg   %ax,%ax

65c842c0 <_str_tolower>:
65c842c0:	57                   	push   %edi
65c842c1:	56                   	push   %esi
65c842c2:	53                   	push   %ebx
65c842c3:	83 ec 10             	sub    $0x10,%esp
65c842c6:	8b 3d c4 53 c9 65    	mov    0x65c953c4,%edi
65c842cc:	8b 5c 24 20          	mov    0x20(%esp),%ebx
65c842d0:	8b 74 24 24          	mov    0x24(%esp),%esi
65c842d4:	01 de                	add    %ebx,%esi
65c842d6:	39 f3                	cmp    %esi,%ebx
65c842d8:	73 18                	jae    65c842f2 <_str_tolower+0x32>
65c842da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c842e0:	0f b6 03             	movzbl (%ebx),%eax
65c842e3:	83 c3 01             	add    $0x1,%ebx
65c842e6:	89 04 24             	mov    %eax,(%esp)
65c842e9:	ff d7                	call   *%edi
65c842eb:	88 43 ff             	mov    %al,-0x1(%ebx)
65c842ee:	39 de                	cmp    %ebx,%esi
65c842f0:	75 ee                	jne    65c842e0 <_str_tolower+0x20>
65c842f2:	83 c4 10             	add    $0x10,%esp
65c842f5:	5b                   	pop    %ebx
65c842f6:	5e                   	pop    %esi
65c842f7:	5f                   	pop    %edi
65c842f8:	c3                   	ret
65c842f9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

65c84300 <_get_ruby_const_cstr>:
65c84300:	56                   	push   %esi
65c84301:	53                   	push   %ebx
65c84302:	83 ec 24             	sub    $0x24,%esp
65c84305:	8b 44 24 30          	mov    0x30(%esp),%eax
65c84309:	89 04 24             	mov    %eax,(%esp)
65c8430c:	e8 4f 6e 00 00       	call   65c8b160 <_rb_intern>
65c84311:	8b 1d 40 54 c9 65    	mov    0x65c95440,%ebx
65c84317:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8431b:	89 c6                	mov    %eax,%esi
65c8431d:	8b 03                	mov    (%ebx),%eax
65c8431f:	89 04 24             	mov    %eax,(%esp)
65c84322:	e8 01 6f 00 00       	call   65c8b228 <_rb_const_defined>
65c84327:	85 c0                	test   %eax,%eax
65c84329:	74 45                	je     65c84370 <_get_ruby_const_cstr+0x70>
65c8432b:	89 74 24 04          	mov    %esi,0x4(%esp)
65c8432f:	8b 03                	mov    (%ebx),%eax
65c84331:	89 04 24             	mov    %eax,(%esp)
65c84334:	e8 e7 6e 00 00       	call   65c8b220 <_rb_const_get>
65c84339:	83 f8 02             	cmp    $0x2,%eax
65c8433c:	89 44 24 1c          	mov    %eax,0x1c(%esp)
65c84340:	74 2e                	je     65c84370 <_get_ruby_const_cstr+0x70>
65c84342:	85 c0                	test   %eax,%eax
65c84344:	0f 94 c2             	sete   %dl
65c84347:	a8 03                	test   $0x3,%al
65c84349:	75 25                	jne    65c84370 <_get_ruby_const_cstr+0x70>
65c8434b:	84 d2                	test   %dl,%dl
65c8434d:	75 21                	jne    65c84370 <_get_ruby_const_cstr+0x70>
65c8434f:	8b 00                	mov    (%eax),%eax
65c84351:	83 e0 1f             	and    $0x1f,%eax
65c84354:	83 f8 05             	cmp    $0x5,%eax
65c84357:	75 17                	jne    65c84370 <_get_ruby_const_cstr+0x70>
65c84359:	8d 44 24 1c          	lea    0x1c(%esp),%eax
65c8435d:	89 04 24             	mov    %eax,(%esp)
65c84360:	e8 83 6d 00 00       	call   65c8b0e8 <_rb_string_value_cstr>
65c84365:	83 c4 24             	add    $0x24,%esp
65c84368:	5b                   	pop    %ebx
65c84369:	5e                   	pop    %esi
65c8436a:	c3                   	ret
65c8436b:	90                   	nop
65c8436c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c84370:	83 c4 24             	add    $0x24,%esp
65c84373:	31 c0                	xor    %eax,%eax
65c84375:	5b                   	pop    %ebx
65c84376:	5e                   	pop    %esi
65c84377:	c3                   	ret
65c84378:	90                   	nop
65c84379:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

65c84380 <_get_ruby_const_int>:
65c84380:	56                   	push   %esi
65c84381:	53                   	push   %ebx
65c84382:	83 ec 14             	sub    $0x14,%esp
65c84385:	8b 44 24 20          	mov    0x20(%esp),%eax
65c84389:	89 04 24             	mov    %eax,(%esp)
65c8438c:	e8 cf 6d 00 00       	call   65c8b160 <_rb_intern>
65c84391:	8b 1d 40 54 c9 65    	mov    0x65c95440,%ebx
65c84397:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8439b:	89 c6                	mov    %eax,%esi
65c8439d:	8b 03                	mov    (%ebx),%eax
65c8439f:	89 04 24             	mov    %eax,(%esp)
65c843a2:	e8 81 6e 00 00       	call   65c8b228 <_rb_const_defined>
65c843a7:	85 c0                	test   %eax,%eax
65c843a9:	75 08                	jne    65c843b3 <_get_ruby_const_int+0x33>
65c843ab:	83 c4 14             	add    $0x14,%esp
65c843ae:	31 c0                	xor    %eax,%eax
65c843b0:	5b                   	pop    %ebx
65c843b1:	5e                   	pop    %esi
65c843b2:	c3                   	ret
65c843b3:	89 74 24 04          	mov    %esi,0x4(%esp)
65c843b7:	8b 03                	mov    (%ebx),%eax
65c843b9:	89 04 24             	mov    %eax,(%esp)
65c843bc:	e8 5f 6e 00 00       	call   65c8b220 <_rb_const_get>
65c843c1:	a8 01                	test   $0x1,%al
65c843c3:	74 e6                	je     65c843ab <_get_ruby_const_int+0x2b>
65c843c5:	83 c4 14             	add    $0x14,%esp
65c843c8:	d1 f8                	sar    %eax
65c843ca:	5b                   	pop    %ebx
65c843cb:	5e                   	pop    %esi
65c843cc:	c3                   	ret
65c843cd:	8d 76 00             	lea    0x0(%esi),%esi

65c843d0 <_Init_rgloader32>:
65c843d0:	57                   	push   %edi
65c843d1:	56                   	push   %esi
65c843d2:	53                   	push   %ebx
65c843d3:	83 ec 10             	sub    $0x10,%esp
65c843d6:	c7 04 24 c8 e1 c8 65 	movl   $0x65c8e1c8,(%esp)
65c843dd:	e8 16 6e 00 00       	call   65c8b1f8 <_rb_define_module>
65c843e2:	c7 44 24 0c 01 00 00 	movl   $0x1,0xc(%esp)
65c843e9:	00 
65c843ea:	89 04 24             	mov    %eax,(%esp)
65c843ed:	c7 44 24 08 c0 1b c8 	movl   $0x65c81bc0,0x8(%esp)
65c843f4:	65 
65c843f5:	c7 44 24 04 d1 e1 c8 	movl   $0x65c8e1d1,0x4(%esp)
65c843fc:	65 
65c843fd:	a3 a0 d0 c8 65       	mov    %eax,0x65c8d0a0
65c84402:	e8 e9 6d 00 00       	call   65c8b1f0 <_rb_define_module_function>
65c84407:	a1 a0 d0 c8 65       	mov    0x65c8d0a0,%eax
65c8440c:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c84413:	00 
65c84414:	c7 44 24 08 80 19 c8 	movl   $0x65c81980,0x8(%esp)
65c8441b:	65 
65c8441c:	c7 44 24 04 d6 e1 c8 	movl   $0x65c8e1d6,0x4(%esp)
65c84423:	65 
65c84424:	89 04 24             	mov    %eax,(%esp)
65c84427:	e8 c4 6d 00 00       	call   65c8b1f0 <_rb_define_module_function>
65c8442c:	a1 a0 d0 c8 65       	mov    0x65c8d0a0,%eax
65c84431:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c84438:	00 
65c84439:	c7 44 24 08 70 15 c8 	movl   $0x65c81570,0x8(%esp)
65c84440:	65 
65c84441:	c7 44 24 04 e8 e1 c8 	movl   $0x65c8e1e8,0x4(%esp)
65c84448:	65 
65c84449:	89 04 24             	mov    %eax,(%esp)
65c8444c:	e8 9f 6d 00 00       	call   65c8b1f0 <_rb_define_module_function>
65c84451:	a1 a0 d0 c8 65       	mov    0x65c8d0a0,%eax
65c84456:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c8445d:	00 
65c8445e:	c7 44 24 08 40 19 c8 	movl   $0x65c81940,0x8(%esp)
65c84465:	65 
65c84466:	c7 44 24 04 f7 e1 c8 	movl   $0x65c8e1f7,0x4(%esp)
65c8446d:	65 
65c8446e:	89 04 24             	mov    %eax,(%esp)
65c84471:	e8 7a 6d 00 00       	call   65c8b1f0 <_rb_define_module_function>
65c84476:	a1 a0 d0 c8 65       	mov    0x65c8d0a0,%eax
65c8447b:	c7 44 24 0c ff ff ff 	movl   $0xffffffff,0xc(%esp)
65c84482:	ff 
65c84483:	c7 44 24 08 40 17 c8 	movl   $0x65c81740,0x8(%esp)
65c8448a:	65 
65c8448b:	c7 44 24 04 0b e2 c8 	movl   $0x65c8e20b,0x4(%esp)
65c84492:	65 
65c84493:	89 04 24             	mov    %eax,(%esp)
65c84496:	e8 55 6d 00 00       	call   65c8b1f0 <_rb_define_module_function>
65c8449b:	a1 a0 d0 c8 65       	mov    0x65c8d0a0,%eax
65c844a0:	c7 44 24 0c 01 00 00 	movl   $0x1,0xc(%esp)
65c844a7:	00 
65c844a8:	c7 44 24 08 f0 16 c8 	movl   $0x65c816f0,0x8(%esp)
65c844af:	65 
65c844b0:	c7 44 24 04 15 e2 c8 	movl   $0x65c8e215,0x4(%esp)
65c844b7:	65 
65c844b8:	89 04 24             	mov    %eax,(%esp)
65c844bb:	e8 30 6d 00 00       	call   65c8b1f0 <_rb_define_module_function>
65c844c0:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c844c7:	00 
65c844c8:	c7 44 24 04 c0 1b c8 	movl   $0x65c81bc0,0x4(%esp)
65c844cf:	65 
65c844d0:	c7 04 24 23 e2 c8 65 	movl   $0x65c8e223,(%esp)
65c844d7:	e8 24 6d 00 00       	call   65c8b200 <_rb_define_global_function>
65c844dc:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c844e3:	00 
65c844e4:	c7 44 24 04 80 19 c8 	movl   $0x65c81980,0x4(%esp)
65c844eb:	65 
65c844ec:	c7 04 24 31 e2 c8 65 	movl   $0x65c8e231,(%esp)
65c844f3:	e8 08 6d 00 00       	call   65c8b200 <_rb_define_global_function>
65c844f8:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c844ff:	00 
65c84500:	c7 44 24 04 70 15 c8 	movl   $0x65c81570,0x4(%esp)
65c84507:	65 
65c84508:	c7 04 24 4c e2 c8 65 	movl   $0x65c8e24c,(%esp)
65c8450f:	e8 ec 6c 00 00       	call   65c8b200 <_rb_define_global_function>
65c84514:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c8451b:	00 
65c8451c:	c7 44 24 04 40 19 c8 	movl   $0x65c81940,0x4(%esp)
65c84523:	65 
65c84524:	c7 04 24 64 e2 c8 65 	movl   $0x65c8e264,(%esp)
65c8452b:	e8 d0 6c 00 00       	call   65c8b200 <_rb_define_global_function>
65c84530:	c7 44 24 08 ff ff ff 	movl   $0xffffffff,0x8(%esp)
65c84537:	ff 
65c84538:	c7 44 24 04 40 17 c8 	movl   $0x65c81740,0x4(%esp)
65c8453f:	65 
65c84540:	c7 04 24 81 e2 c8 65 	movl   $0x65c8e281,(%esp)
65c84547:	e8 b4 6c 00 00       	call   65c8b200 <_rb_define_global_function>
65c8454c:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c84553:	00 
65c84554:	c7 44 24 04 f0 16 c8 	movl   $0x65c816f0,0x4(%esp)
65c8455b:	65 
65c8455c:	c7 04 24 94 e2 c8 65 	movl   $0x65c8e294,(%esp)
65c84563:	e8 98 6c 00 00       	call   65c8b200 <_rb_define_global_function>
65c84568:	a1 68 54 c9 65       	mov    0x65c95468,%eax
65c8456d:	8b 00                	mov    (%eax),%eax
65c8456f:	c7 04 24 ab e2 c8 65 	movl   $0x65c8e2ab,(%esp)
65c84576:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8457a:	e8 89 6c 00 00       	call   65c8b208 <_rb_define_class>
65c8457f:	c7 04 24 3c 30 c9 65 	movl   $0x65c9303c,(%esp)
65c84586:	a3 98 d0 c8 65       	mov    %eax,0x65c8d098
65c8458b:	c7 05 40 30 c9 65 00 	movl   $0x0,0x65c93040
65c84592:	00 00 00 
65c84595:	e8 fe 6b 00 00       	call   65c8b198 <_rb_gc_register_address>
65c8459a:	e8 d9 6b 00 00       	call   65c8b178 <_rb_hash_new>
65c8459f:	ba 60 30 c9 65       	mov    $0x65c93060,%edx
65c845a4:	a3 3c 30 c9 65       	mov    %eax,0x65c9303c
65c845a9:	b9 1c 00 00 00       	mov    $0x1c,%ecx
65c845ae:	89 d7                	mov    %edx,%edi
65c845b0:	31 c0                	xor    %eax,%eax
65c845b2:	f3 ab                	rep stos %eax,%es:(%edi)
65c845b4:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c845bb:	00 
65c845bc:	c7 04 24 30 1b c8 65 	movl   $0x65c81b30,(%esp)
65c845c3:	e8 38 6b 00 00       	call   65c8b100 <_rb_set_end_proc>
65c845c8:	c7 04 24 b9 e2 c8 65 	movl   $0x65c8e2b9,(%esp)
65c845cf:	e8 2c fd ff ff       	call   65c84300 <_get_ruby_const_cstr>
65c845d4:	c7 04 24 c6 e2 c8 65 	movl   $0x65c8e2c6,(%esp)
65c845db:	a3 34 30 c9 65       	mov    %eax,0x65c93034
65c845e0:	e8 1b fd ff ff       	call   65c84300 <_get_ruby_const_cstr>
65c845e5:	c7 04 24 d8 e2 c8 65 	movl   $0x65c8e2d8,(%esp)
65c845ec:	e8 6f 6b 00 00       	call   65c8b160 <_rb_intern>
65c845f1:	8b 1d 40 54 c9 65    	mov    0x65c95440,%ebx
65c845f7:	89 44 24 04          	mov    %eax,0x4(%esp)
65c845fb:	89 c6                	mov    %eax,%esi
65c845fd:	8b 03                	mov    (%ebx),%eax
65c845ff:	89 04 24             	mov    %eax,(%esp)
65c84602:	e8 21 6c 00 00       	call   65c8b228 <_rb_const_defined>
65c84607:	85 c0                	test   %eax,%eax
65c84609:	0f 85 e1 00 00 00    	jne    65c846f0 <_Init_rgloader32+0x320>
65c8460f:	31 c0                	xor    %eax,%eax
65c84611:	c7 04 24 e8 e2 c8 65 	movl   $0x65c8e2e8,(%esp)
65c84618:	a3 24 30 c9 65       	mov    %eax,0x65c93024
65c8461d:	e8 3e 6b 00 00       	call   65c8b160 <_rb_intern>
65c84622:	89 44 24 04          	mov    %eax,0x4(%esp)
65c84626:	89 c6                	mov    %eax,%esi
65c84628:	8b 03                	mov    (%ebx),%eax
65c8462a:	89 04 24             	mov    %eax,(%esp)
65c8462d:	e8 f6 6b 00 00       	call   65c8b228 <_rb_const_defined>
65c84632:	85 c0                	test   %eax,%eax
65c84634:	74 0e                	je     65c84644 <_Init_rgloader32+0x274>
65c84636:	89 74 24 04          	mov    %esi,0x4(%esp)
65c8463a:	8b 03                	mov    (%ebx),%eax
65c8463c:	89 04 24             	mov    %eax,(%esp)
65c8463f:	e8 dc 6b 00 00       	call   65c8b220 <_rb_const_get>
65c84644:	c7 04 24 38 30 c9 65 	movl   $0x65c93038,(%esp)
65c8464b:	e8 48 6b 00 00       	call   65c8b198 <_rb_gc_register_address>
65c84650:	e8 23 6b 00 00       	call   65c8b178 <_rb_hash_new>
65c84655:	c7 04 24 3d e1 c8 65 	movl   $0x65c8e13d,(%esp)
65c8465c:	a3 38 30 c9 65       	mov    %eax,0x65c93038
65c84661:	e8 8a 6a 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c84666:	c7 04 24 f6 e2 c8 65 	movl   $0x65c8e2f6,(%esp)
65c8466d:	89 c3                	mov    %eax,%ebx
65c8466f:	e8 7c 6a 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c84674:	89 44 24 04          	mov    %eax,0x4(%esp)
65c84678:	a1 38 30 c9 65       	mov    0x65c93038,%eax
65c8467d:	89 5c 24 08          	mov    %ebx,0x8(%esp)
65c84681:	89 04 24             	mov    %eax,(%esp)
65c84684:	e8 f7 6a 00 00       	call   65c8b180 <_rb_hash_aset>
65c84689:	c7 04 24 77 e0 c8 65 	movl   $0x65c8e077,(%esp)
65c84690:	e8 5b 6a 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c84695:	c7 04 24 fe e2 c8 65 	movl   $0x65c8e2fe,(%esp)
65c8469c:	89 c3                	mov    %eax,%ebx
65c8469e:	e8 4d 6a 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c846a3:	89 44 24 04          	mov    %eax,0x4(%esp)
65c846a7:	a1 38 30 c9 65       	mov    0x65c93038,%eax
65c846ac:	89 5c 24 08          	mov    %ebx,0x8(%esp)
65c846b0:	89 04 24             	mov    %eax,(%esp)
65c846b3:	e8 c8 6a 00 00       	call   65c8b180 <_rb_hash_aset>
65c846b8:	c7 04 24 77 e0 c8 65 	movl   $0x65c8e077,(%esp)
65c846bf:	e8 2c 6a 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c846c4:	c7 04 24 06 e3 c8 65 	movl   $0x65c8e306,(%esp)
65c846cb:	89 c3                	mov    %eax,%ebx
65c846cd:	e8 1e 6a 00 00       	call   65c8b0f0 <_rb_str_new_cstr>
65c846d2:	89 44 24 04          	mov    %eax,0x4(%esp)
65c846d6:	a1 38 30 c9 65       	mov    0x65c93038,%eax
65c846db:	89 5c 24 08          	mov    %ebx,0x8(%esp)
65c846df:	89 04 24             	mov    %eax,(%esp)
65c846e2:	e8 99 6a 00 00       	call   65c8b180 <_rb_hash_aset>
65c846e7:	83 c4 10             	add    $0x10,%esp
65c846ea:	5b                   	pop    %ebx
65c846eb:	5e                   	pop    %esi
65c846ec:	5f                   	pop    %edi
65c846ed:	c3                   	ret
65c846ee:	66 90                	xchg   %ax,%ax
65c846f0:	89 74 24 04          	mov    %esi,0x4(%esp)
65c846f4:	8b 03                	mov    (%ebx),%eax
65c846f6:	89 04 24             	mov    %eax,(%esp)
65c846f9:	e8 22 6b 00 00       	call   65c8b220 <_rb_const_get>
65c846fe:	a8 01                	test   $0x1,%al
65c84700:	0f 84 09 ff ff ff    	je     65c8460f <_Init_rgloader32+0x23f>
65c84706:	d1 f8                	sar    %eax
65c84708:	e9 04 ff ff ff       	jmp    65c84611 <_Init_rgloader32+0x241>
65c8470d:	8d 76 00             	lea    0x0(%esi),%esi

65c84710 <_rg_w32_open>:
65c84710:	56                   	push   %esi
65c84711:	53                   	push   %ebx
65c84712:	83 ec 14             	sub    $0x14,%esp
65c84715:	8b 5c 24 20          	mov    0x20(%esp),%ebx
65c84719:	8b 74 24 24          	mov    0x24(%esp),%esi
65c8471d:	89 1c 24             	mov    %ebx,(%esp)
65c84720:	89 74 24 04          	mov    %esi,0x4(%esp)
65c84724:	e8 7f 69 00 00       	call   65c8b0a8 <_rb_w32_uopen>
65c84729:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8472c:	74 06                	je     65c84734 <_rg_w32_open+0x24>
65c8472e:	83 c4 14             	add    $0x14,%esp
65c84731:	5b                   	pop    %ebx
65c84732:	5e                   	pop    %esi
65c84733:	c3                   	ret
65c84734:	89 74 24 24          	mov    %esi,0x24(%esp)
65c84738:	89 5c 24 20          	mov    %ebx,0x20(%esp)
65c8473c:	83 c4 14             	add    $0x14,%esp
65c8473f:	5b                   	pop    %ebx
65c84740:	5e                   	pop    %esi
65c84741:	e9 72 69 00 00       	jmp    65c8b0b8 <_rb_w32_open>
65c84746:	90                   	nop
65c84747:	90                   	nop
65c84748:	90                   	nop
65c84749:	90                   	nop
65c8474a:	90                   	nop
65c8474b:	90                   	nop
65c8474c:	90                   	nop
65c8474d:	90                   	nop
65c8474e:	90                   	nop
65c8474f:	90                   	nop

65c84750 <_mstream_create_ex>:
65c84750:	53                   	push   %ebx
65c84751:	83 ec 18             	sub    $0x18,%esp
65c84754:	c7 04 24 10 00 00 00 	movl   $0x10,(%esp)
65c8475b:	e8 20 69 00 00       	call   65c8b080 <_ruby_xmalloc>
65c84760:	89 c3                	mov    %eax,%ebx
65c84762:	c7 40 04 00 04 00 00 	movl   $0x400,0x4(%eax)
65c84769:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
65c84770:	8b 44 24 20          	mov    0x20(%esp),%eax
65c84774:	c7 04 24 00 04 00 00 	movl   $0x400,(%esp)
65c8477b:	89 43 0c             	mov    %eax,0xc(%ebx)
65c8477e:	e8 fd 68 00 00       	call   65c8b080 <_ruby_xmalloc>
65c84783:	89 03                	mov    %eax,(%ebx)
65c84785:	83 c4 18             	add    $0x18,%esp
65c84788:	89 d8                	mov    %ebx,%eax
65c8478a:	5b                   	pop    %ebx
65c8478b:	c3                   	ret
65c8478c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c84790 <_mstream_create>:
65c84790:	53                   	push   %ebx
65c84791:	83 ec 18             	sub    $0x18,%esp
65c84794:	c7 04 24 10 00 00 00 	movl   $0x10,(%esp)
65c8479b:	e8 e0 68 00 00       	call   65c8b080 <_ruby_xmalloc>
65c847a0:	89 c3                	mov    %eax,%ebx
65c847a2:	c7 40 04 00 04 00 00 	movl   $0x400,0x4(%eax)
65c847a9:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
65c847b0:	c7 40 0c 00 00 00 00 	movl   $0x0,0xc(%eax)
65c847b7:	c7 04 24 00 04 00 00 	movl   $0x400,(%esp)
65c847be:	e8 bd 68 00 00       	call   65c8b080 <_ruby_xmalloc>
65c847c3:	89 03                	mov    %eax,(%ebx)
65c847c5:	83 c4 18             	add    $0x18,%esp
65c847c8:	89 d8                	mov    %ebx,%eax
65c847ca:	5b                   	pop    %ebx
65c847cb:	c3                   	ret
65c847cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c847d0 <_mstream_open_ex>:
65c847d0:	83 ec 1c             	sub    $0x1c,%esp
65c847d3:	c7 04 24 10 00 00 00 	movl   $0x10,(%esp)
65c847da:	e8 a1 68 00 00       	call   65c8b080 <_ruby_xmalloc>
65c847df:	8b 54 24 24          	mov    0x24(%esp),%edx
65c847e3:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
65c847ea:	89 50 04             	mov    %edx,0x4(%eax)
65c847ed:	8b 54 24 20          	mov    0x20(%esp),%edx
65c847f1:	89 10                	mov    %edx,(%eax)
65c847f3:	8b 54 24 28          	mov    0x28(%esp),%edx
65c847f7:	89 50 0c             	mov    %edx,0xc(%eax)
65c847fa:	83 c4 1c             	add    $0x1c,%esp
65c847fd:	c3                   	ret
65c847fe:	66 90                	xchg   %ax,%ax

65c84800 <_mstream_open>:
65c84800:	83 ec 1c             	sub    $0x1c,%esp
65c84803:	c7 04 24 10 00 00 00 	movl   $0x10,(%esp)
65c8480a:	e8 71 68 00 00       	call   65c8b080 <_ruby_xmalloc>
65c8480f:	8b 54 24 24          	mov    0x24(%esp),%edx
65c84813:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
65c8481a:	c7 40 0c 00 00 00 00 	movl   $0x0,0xc(%eax)
65c84821:	89 50 04             	mov    %edx,0x4(%eax)
65c84824:	8b 54 24 20          	mov    0x20(%esp),%edx
65c84828:	89 10                	mov    %edx,(%eax)
65c8482a:	83 c4 1c             	add    $0x1c,%esp
65c8482d:	c3                   	ret
65c8482e:	66 90                	xchg   %ax,%ax

65c84830 <_mstream_close>:
65c84830:	53                   	push   %ebx
65c84831:	83 ec 18             	sub    $0x18,%esp
65c84834:	8b 5c 24 20          	mov    0x20(%esp),%ebx
65c84838:	85 db                	test   %ebx,%ebx
65c8483a:	74 34                	je     65c84870 <_mstream_close+0x40>
65c8483c:	8b 03                	mov    (%ebx),%eax
65c8483e:	85 c0                	test   %eax,%eax
65c84840:	74 06                	je     65c84848 <_mstream_close+0x18>
65c84842:	f6 43 0c 03          	testb  $0x3,0xc(%ebx)
65c84846:	74 0d                	je     65c84855 <_mstream_close+0x25>
65c84848:	89 5c 24 20          	mov    %ebx,0x20(%esp)
65c8484c:	83 c4 18             	add    $0x18,%esp
65c8484f:	5b                   	pop    %ebx
65c84850:	e9 33 68 00 00       	jmp    65c8b088 <_ruby_xfree>
65c84855:	89 04 24             	mov    %eax,(%esp)
65c84858:	e8 2b 68 00 00       	call   65c8b088 <_ruby_xfree>
65c8485d:	89 5c 24 20          	mov    %ebx,0x20(%esp)
65c84861:	83 c4 18             	add    $0x18,%esp
65c84864:	5b                   	pop    %ebx
65c84865:	e9 1e 68 00 00       	jmp    65c8b088 <_ruby_xfree>
65c8486a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c84870:	83 c4 18             	add    $0x18,%esp
65c84873:	5b                   	pop    %ebx
65c84874:	c3                   	ret
65c84875:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c84879:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c84880 <_mstream_close_nofree>:
65c84880:	8b 44 24 04          	mov    0x4(%esp),%eax
65c84884:	85 c0                	test   %eax,%eax
65c84886:	74 08                	je     65c84890 <_mstream_close_nofree+0x10>
65c84888:	e9 fb 67 00 00       	jmp    65c8b088 <_ruby_xfree>
65c8488d:	8d 76 00             	lea    0x0(%esi),%esi
65c84890:	f3 c3                	repz ret
65c84892:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c84899:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c848a0 <_mstream_write>:
65c848a0:	55                   	push   %ebp
65c848a1:	57                   	push   %edi
65c848a2:	56                   	push   %esi
65c848a3:	53                   	push   %ebx
65c848a4:	83 ec 1c             	sub    $0x1c,%esp
65c848a7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
65c848ab:	8b 6c 24 34          	mov    0x34(%esp),%ebp
65c848af:	8b 4c 24 38          	mov    0x38(%esp),%ecx
65c848b3:	8b 7c 24 30          	mov    0x30(%esp),%edi
65c848b7:	8b 5e 04             	mov    0x4(%esi),%ebx
65c848ba:	0f af cd             	imul   %ebp,%ecx
65c848bd:	03 4e 08             	add    0x8(%esi),%ecx
65c848c0:	39 cb                	cmp    %ecx,%ebx
65c848c2:	73 32                	jae    65c848f6 <_mstream_write+0x56>
65c848c4:	31 c0                	xor    %eax,%eax
65c848c6:	f6 46 0c 01          	testb  $0x1,0xc(%esi)
65c848ca:	75 65                	jne    65c84931 <_mstream_write+0x91>
65c848cc:	89 c8                	mov    %ecx,%eax
65c848ce:	81 c3 00 04 00 00    	add    $0x400,%ebx
65c848d4:	25 00 fc ff ff       	and    $0xfffffc00,%eax
65c848d9:	05 00 04 00 00       	add    $0x400,%eax
65c848de:	39 d9                	cmp    %ebx,%ecx
65c848e0:	0f 47 d8             	cmova  %eax,%ebx
65c848e3:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c848e7:	8b 06                	mov    (%esi),%eax
65c848e9:	89 04 24             	mov    %eax,(%esp)
65c848ec:	e8 7f 67 00 00       	call   65c8b070 <_ruby_xrealloc>
65c848f1:	89 5e 04             	mov    %ebx,0x4(%esi)
65c848f4:	89 06                	mov    %eax,(%esi)
65c848f6:	8b 44 24 38          	mov    0x38(%esp),%eax
65c848fa:	85 c0                	test   %eax,%eax
65c848fc:	74 3b                	je     65c84939 <_mstream_write+0x99>
65c848fe:	8b 46 08             	mov    0x8(%esi),%eax
65c84901:	31 db                	xor    %ebx,%ebx
65c84903:	03 06                	add    (%esi),%eax
65c84905:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c84909:	83 c3 01             	add    $0x1,%ebx
65c8490c:	89 6c 24 08          	mov    %ebp,0x8(%esp)
65c84910:	01 ef                	add    %ebp,%edi
65c84912:	89 04 24             	mov    %eax,(%esp)
65c84915:	e8 16 79 00 00       	call   65c8c230 <_memcpy>
65c8491a:	8b 46 08             	mov    0x8(%esi),%eax
65c8491d:	01 e8                	add    %ebp,%eax
65c8491f:	3b 5c 24 38          	cmp    0x38(%esp),%ebx
65c84923:	89 46 08             	mov    %eax,0x8(%esi)
65c84926:	75 db                	jne    65c84903 <_mstream_write+0x63>
65c84928:	8d 43 ff             	lea    -0x1(%ebx),%eax
65c8492b:	0f af c5             	imul   %ebp,%eax
65c8492e:	8d 04 28             	lea    (%eax,%ebp,1),%eax
65c84931:	83 c4 1c             	add    $0x1c,%esp
65c84934:	5b                   	pop    %ebx
65c84935:	5e                   	pop    %esi
65c84936:	5f                   	pop    %edi
65c84937:	5d                   	pop    %ebp
65c84938:	c3                   	ret
65c84939:	31 c0                	xor    %eax,%eax
65c8493b:	eb f4                	jmp    65c84931 <_mstream_write+0x91>
65c8493d:	8d 76 00             	lea    0x0(%esi),%esi

65c84940 <_mstream_read>:
65c84940:	55                   	push   %ebp
65c84941:	57                   	push   %edi
65c84942:	56                   	push   %esi
65c84943:	53                   	push   %ebx
65c84944:	83 ec 1c             	sub    $0x1c,%esp
65c84947:	8b 44 24 38          	mov    0x38(%esp),%eax
65c8494b:	8b 74 24 34          	mov    0x34(%esp),%esi
65c8494f:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
65c84953:	85 c0                	test   %eax,%eax
65c84955:	74 56                	je     65c849ad <_mstream_read+0x6d>
65c84957:	8b 53 08             	mov    0x8(%ebx),%edx
65c8495a:	31 ed                	xor    %ebp,%ebp
65c8495c:	31 ff                	xor    %edi,%edi
65c8495e:	8d 04 16             	lea    (%esi,%edx,1),%eax
65c84961:	39 43 04             	cmp    %eax,0x4(%ebx)
65c84964:	73 12                	jae    65c84978 <_mstream_read+0x38>
65c84966:	eb 45                	jmp    65c849ad <_mstream_read+0x6d>
65c84968:	90                   	nop
65c84969:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c84970:	8d 04 16             	lea    (%esi,%edx,1),%eax
65c84973:	39 43 04             	cmp    %eax,0x4(%ebx)
65c84976:	72 2b                	jb     65c849a3 <_mstream_read+0x63>
65c84978:	03 13                	add    (%ebx),%edx
65c8497a:	8b 44 24 30          	mov    0x30(%esp),%eax
65c8497e:	83 c5 01             	add    $0x1,%ebp
65c84981:	89 74 24 08          	mov    %esi,0x8(%esp)
65c84985:	01 f8                	add    %edi,%eax
65c84987:	01 f7                	add    %esi,%edi
65c84989:	89 54 24 04          	mov    %edx,0x4(%esp)
65c8498d:	89 04 24             	mov    %eax,(%esp)
65c84990:	e8 9b 78 00 00       	call   65c8c230 <_memcpy>
65c84995:	8b 53 08             	mov    0x8(%ebx),%edx
65c84998:	01 f2                	add    %esi,%edx
65c8499a:	3b 6c 24 38          	cmp    0x38(%esp),%ebp
65c8499e:	89 53 08             	mov    %edx,0x8(%ebx)
65c849a1:	75 cd                	jne    65c84970 <_mstream_read+0x30>
65c849a3:	89 f8                	mov    %edi,%eax
65c849a5:	83 c4 1c             	add    $0x1c,%esp
65c849a8:	5b                   	pop    %ebx
65c849a9:	5e                   	pop    %esi
65c849aa:	5f                   	pop    %edi
65c849ab:	5d                   	pop    %ebp
65c849ac:	c3                   	ret
65c849ad:	31 c0                	xor    %eax,%eax
65c849af:	eb f4                	jmp    65c849a5 <_mstream_read+0x65>
65c849b1:	eb 0d                	jmp    65c849c0 <_mstream_skip>
65c849b3:	90                   	nop
65c849b4:	90                   	nop
65c849b5:	90                   	nop
65c849b6:	90                   	nop
65c849b7:	90                   	nop
65c849b8:	90                   	nop
65c849b9:	90                   	nop
65c849ba:	90                   	nop
65c849bb:	90                   	nop
65c849bc:	90                   	nop
65c849bd:	90                   	nop
65c849be:	90                   	nop
65c849bf:	90                   	nop

65c849c0 <_mstream_skip>:
65c849c0:	8b 44 24 08          	mov    0x8(%esp),%eax
65c849c4:	8b 54 24 04          	mov    0x4(%esp),%edx
65c849c8:	01 50 08             	add    %edx,0x8(%eax)
65c849cb:	c3                   	ret
65c849cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c849d0 <_mstream_reopen>:
65c849d0:	8b 44 24 04          	mov    0x4(%esp),%eax
65c849d4:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
65c849db:	c3                   	ret
65c849dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c849e0 <_mstream_printf>:
65c849e0:	57                   	push   %edi
65c849e1:	56                   	push   %esi
65c849e2:	53                   	push   %ebx
65c849e3:	83 ec 10             	sub    $0x10,%esp
65c849e6:	8b 5c 24 20          	mov    0x20(%esp),%ebx
65c849ea:	8d 7c 24 28          	lea    0x28(%esp),%edi
65c849ee:	8b 53 08             	mov    0x8(%ebx),%edx
65c849f1:	8b 73 04             	mov    0x4(%ebx),%esi
65c849f4:	8d 82 00 04 00 00    	lea    0x400(%edx),%eax
65c849fa:	39 c6                	cmp    %eax,%esi
65c849fc:	73 06                	jae    65c84a04 <_mstream_printf+0x24>
65c849fe:	f6 43 0c 01          	testb  $0x1,0xc(%ebx)
65c84a02:	74 2c                	je     65c84a30 <_mstream_printf+0x50>
65c84a04:	8b 03                	mov    (%ebx),%eax
65c84a06:	8b 4c 24 24          	mov    0x24(%esp),%ecx
65c84a0a:	29 d6                	sub    %edx,%esi
65c84a0c:	01 d0                	add    %edx,%eax
65c84a0e:	89 7c 24 0c          	mov    %edi,0xc(%esp)
65c84a12:	89 74 24 04          	mov    %esi,0x4(%esp)
65c84a16:	89 04 24             	mov    %eax,(%esp)
65c84a19:	89 4c 24 08          	mov    %ecx,0x8(%esp)
65c84a1d:	e8 76 66 00 00       	call   65c8b098 <_ruby_vsnprintf>
65c84a22:	01 43 08             	add    %eax,0x8(%ebx)
65c84a25:	83 c4 10             	add    $0x10,%esp
65c84a28:	5b                   	pop    %ebx
65c84a29:	5e                   	pop    %esi
65c84a2a:	5f                   	pop    %edi
65c84a2b:	c3                   	ret
65c84a2c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c84a30:	25 00 fc ff ff       	and    $0xfffffc00,%eax
65c84a35:	8d b0 00 04 00 00    	lea    0x400(%eax),%esi
65c84a3b:	89 74 24 04          	mov    %esi,0x4(%esp)
65c84a3f:	8b 03                	mov    (%ebx),%eax
65c84a41:	89 04 24             	mov    %eax,(%esp)
65c84a44:	e8 27 66 00 00       	call   65c8b070 <_ruby_xrealloc>
65c84a49:	89 73 04             	mov    %esi,0x4(%ebx)
65c84a4c:	89 03                	mov    %eax,(%ebx)
65c84a4e:	8b 53 08             	mov    0x8(%ebx),%edx
65c84a51:	eb b3                	jmp    65c84a06 <_mstream_printf+0x26>
65c84a53:	90                   	nop
65c84a54:	90                   	nop
65c84a55:	90                   	nop
65c84a56:	90                   	nop
65c84a57:	90                   	nop
65c84a58:	90                   	nop
65c84a59:	90                   	nop
65c84a5a:	90                   	nop
65c84a5b:	90                   	nop
65c84a5c:	90                   	nop
65c84a5d:	90                   	nop
65c84a5e:	90                   	nop
65c84a5f:	90                   	nop

65c84a60 <_init_encode_flags>:
65c84a60:	c7 05 a4 34 c9 65 01 	movl   $0x101,0x65c934a4
65c84a67:	01 00 00 
65c84a6a:	c7 05 e8 34 c9 65 10 	movl   $0x10,0x65c934e8
65c84a71:	00 00 00 
65c84a74:	c7 05 84 35 c9 65 03 	movl   $0x3,0x65c93584
65c84a7b:	00 00 00 
65c84a7e:	c7 05 88 35 c9 65 11 	movl   $0x111,0x65c93588
65c84a85:	01 00 00 
65c84a88:	c7 05 8c 35 c9 65 11 	movl   $0x11,0x65c9358c
65c84a8f:	00 00 00 
65c84a92:	c7 05 10 36 c9 65 00 	movl   $0x0,0x65c93610
65c84a99:	00 00 00 
65c84a9c:	c7 05 14 36 c9 65 00 	movl   $0x0,0x65c93614
65c84aa3:	00 00 00 
65c84aa6:	c7 05 18 36 c9 65 00 	movl   $0x0,0x65c93618
65c84aad:	00 00 00 
65c84ab0:	c7 05 a8 34 c9 65 11 	movl   $0x111,0x65c934a8
65c84ab7:	01 00 00 
65c84aba:	c7 05 bc 34 c9 65 11 	movl   $0x111,0x65c934bc
65c84ac1:	01 00 00 
65c84ac4:	c7 05 b0 34 c9 65 11 	movl   $0x111,0x65c934b0
65c84acb:	01 00 00 
65c84ace:	c7 05 c4 34 c9 65 11 	movl   $0x411,0x65c934c4
65c84ad5:	04 00 00 
65c84ad8:	c7 05 c8 34 c9 65 11 	movl   $0x411,0x65c934c8
65c84adf:	04 00 00 
65c84ae2:	c7 05 cc 34 c9 65 10 	movl   $0x110,0x65c934cc
65c84ae9:	01 00 00 
65c84aec:	c7 05 d0 34 c9 65 11 	movl   $0x111,0x65c934d0
65c84af3:	01 00 00 
65c84af6:	c7 05 d8 34 c9 65 01 	movl   $0x1,0x65c934d8
65c84afd:	00 00 00 
65c84b00:	c7 05 dc 34 c9 65 01 	movl   $0x1,0x65c934dc
65c84b07:	00 00 00 
65c84b0a:	c7 05 e0 34 c9 65 00 	movl   $0x0,0x65c934e0
65c84b11:	00 00 00 
65c84b14:	c7 05 e4 34 c9 65 00 	movl   $0x0,0x65c934e4
65c84b1b:	00 00 00 
65c84b1e:	c7 05 cc 35 c9 65 01 	movl   $0x1,0x65c935cc
65c84b25:	00 00 00 
65c84b28:	c7 05 ec 34 c9 65 11 	movl   $0x111,0x65c934ec
65c84b2f:	01 00 00 
65c84b32:	c7 05 f4 34 c9 65 01 	movl   $0x101,0x65c934f4
65c84b39:	01 00 00 
65c84b3c:	c7 05 f8 34 c9 65 11 	movl   $0x11,0x65c934f8
65c84b43:	00 00 00 
65c84b46:	c7 05 fc 34 c9 65 11 	movl   $0x11,0x65c934fc
65c84b4d:	00 00 00 
65c84b50:	c7 05 fc 35 c9 65 11 	movl   $0x11,0x65c935fc
65c84b57:	00 00 00 
65c84b5a:	c7 05 00 36 c9 65 11 	movl   $0x11,0x65c93600
65c84b61:	00 00 00 
65c84b64:	c7 05 5c 35 c9 65 01 	movl   $0x1,0x65c9355c
65c84b6b:	00 00 00 
65c84b6e:	c7 05 c4 35 c9 65 11 	movl   $0x11,0x65c935c4
65c84b75:	00 00 00 
65c84b78:	c7 05 c8 35 c9 65 11 	movl   $0x11,0x65c935c8
65c84b7f:	00 00 00 
65c84b82:	c7 05 2c 36 c9 65 21 	movl   $0x121,0x65c9362c
65c84b89:	01 00 00 
65c84b8c:	c7 05 30 35 c9 65 21 	movl   $0x121,0x65c93530
65c84b93:	01 00 00 
65c84b96:	c7 05 44 35 c9 65 00 	movl   $0x100,0x65c93544
65c84b9d:	01 00 00 
65c84ba0:	c7 05 48 35 c9 65 00 	movl   $0x100,0x65c93548
65c84ba7:	01 00 00 
65c84baa:	c7 05 1c 35 c9 65 21 	movl   $0x121,0x65c9351c
65c84bb1:	01 00 00 
65c84bb4:	c7 05 20 35 c9 65 11 	movl   $0x111,0x65c93520
65c84bbb:	01 00 00 
65c84bbe:	c7 05 24 35 c9 65 11 	movl   $0x11,0x65c93524
65c84bc5:	00 00 00 
65c84bc8:	c7 05 00 35 c9 65 11 	movl   $0x111,0x65c93500
65c84bcf:	01 00 00 
65c84bd2:	c7 05 04 35 c9 65 12 	movl   $0x12,0x65c93504
65c84bd9:	00 00 00 
65c84bdc:	c7 05 08 35 c9 65 12 	movl   $0x12,0x65c93508
65c84be3:	00 00 00 
65c84be6:	c7 05 0c 35 c9 65 12 	movl   $0x512,0x65c9350c
65c84bed:	05 00 00 
65c84bf0:	c7 05 10 35 c9 65 12 	movl   $0x12,0x65c93510
65c84bf7:	00 00 00 
65c84bfa:	c7 05 14 35 c9 65 12 	movl   $0x112,0x65c93514
65c84c01:	01 00 00 
65c84c04:	c7 05 18 35 c9 65 12 	movl   $0x12,0x65c93518
65c84c0b:	00 00 00 
65c84c0e:	c7 05 68 35 c9 65 02 	movl   $0x2,0x65c93568
65c84c15:	00 00 00 
65c84c18:	c7 05 70 35 c9 65 02 	movl   $0x2,0x65c93570
65c84c1f:	00 00 00 
65c84c22:	c7 05 6c 35 c9 65 02 	movl   $0x502,0x65c9356c
65c84c29:	05 00 00 
65c84c2c:	c7 05 74 35 c9 65 02 	movl   $0x2,0x65c93574
65c84c33:	00 00 00 
65c84c36:	c7 05 78 35 c9 65 02 	movl   $0x2,0x65c93578
65c84c3d:	00 00 00 
65c84c40:	c7 05 f4 35 c9 65 21 	movl   $0x21,0x65c935f4
65c84c47:	00 00 00 
65c84c4a:	c7 05 f8 35 c9 65 20 	movl   $0x20,0x65c935f8
65c84c51:	00 00 00 
65c84c54:	c7 05 50 35 c9 65 00 	movl   $0x0,0x65c93550
65c84c5b:	00 00 00 
65c84c5e:	c7 05 94 35 c9 65 03 	movl   $0x3,0x65c93594
65c84c65:	00 00 00 
65c84c68:	c7 05 a4 35 c9 65 10 	movl   $0x10,0x65c935a4
65c84c6f:	00 00 00 
65c84c72:	c7 05 98 35 c9 65 03 	movl   $0x103,0x65c93598
65c84c79:	01 00 00 
65c84c7c:	c7 05 a0 35 c9 65 03 	movl   $0x103,0x65c935a0
65c84c83:	01 00 00 
65c84c86:	c7 05 a8 35 c9 65 43 	movl   $0x143,0x65c935a8
65c84c8d:	01 00 00 
65c84c90:	c7 05 28 36 c9 65 03 	movl   $0x103,0x65c93628
65c84c97:	01 00 00 
65c84c9a:	c7 05 90 35 c9 65 03 	movl   $0x3,0x65c93590
65c84ca1:	00 00 00 
65c84ca4:	c7 05 9c 35 c9 65 03 	movl   $0x3,0x65c9359c
65c84cab:	00 00 00 
65c84cae:	c7 05 d4 35 c9 65 20 	movl   $0x120,0x65c935d4
65c84cb5:	01 00 00 
65c84cb8:	c7 05 d8 35 c9 65 21 	movl   $0x121,0x65c935d8
65c84cbf:	01 00 00 
65c84cc2:	c7 05 e4 35 c9 65 10 	movl   $0x10,0x65c935e4
65c84cc9:	00 00 00 
65c84ccc:	c7 05 dc 35 c9 65 11 	movl   $0x11,0x65c935dc
65c84cd3:	00 00 00 
65c84cd6:	c7 05 e0 35 c9 65 22 	movl   $0x22,0x65c935e0
65c84cdd:	00 00 00 
65c84ce0:	c7 05 e8 35 c9 65 11 	movl   $0x111,0x65c935e8
65c84ce7:	01 00 00 
65c84cea:	c7 05 ec 35 c9 65 11 	movl   $0x11,0x65c935ec
65c84cf1:	00 00 00 
65c84cf4:	c7 05 f0 35 c9 65 11 	movl   $0x11,0x65c935f0
65c84cfb:	00 00 00 
65c84cfe:	c7 05 20 36 c9 65 01 	movl   $0x1,0x65c93620
65c84d05:	00 00 00 
65c84d08:	c7 05 f0 34 c9 65 11 	movl   $0x111,0x65c934f0
65c84d0f:	01 00 00 
65c84d12:	c7 05 44 36 c9 65 00 	movl   $0x0,0x65c93644
65c84d19:	00 00 00 
65c84d1c:	c7 05 3c 36 c9 65 00 	movl   $0x0,0x65c9363c
65c84d23:	00 00 00 
65c84d26:	c7 05 40 36 c9 65 00 	movl   $0x0,0x65c93640
65c84d2d:	00 00 00 
65c84d30:	c7 05 b8 34 c9 65 11 	movl   $0x11,0x65c934b8
65c84d37:	00 00 00 
65c84d3a:	c7 05 c0 34 c9 65 11 	movl   $0x111,0x65c934c0
65c84d41:	01 00 00 
65c84d44:	c7 05 34 36 c9 65 00 	movl   $0x0,0x65c93634
65c84d4b:	00 00 00 
65c84d4e:	c7 05 38 36 c9 65 11 	movl   $0x111,0x65c93638
65c84d55:	01 00 00 
65c84d58:	c7 05 0c 36 c9 65 00 	movl   $0x400,0x65c9360c
65c84d5f:	04 00 00 
65c84d62:	c7 05 d4 34 c9 65 01 	movl   $0x1,0x65c934d4
65c84d69:	00 00 00 
65c84d6c:	c7 05 ac 35 c9 65 10 	movl   $0x10,0x65c935ac
65c84d73:	00 00 00 
65c84d76:	c7 05 ac 34 c9 65 11 	movl   $0x111,0x65c934ac
65c84d7d:	01 00 00 
65c84d80:	c7 05 b4 34 c9 65 11 	movl   $0x11,0x65c934b4
65c84d87:	00 00 00 
65c84d8a:	c7 05 2c 35 c9 65 11 	movl   $0x211,0x65c9352c
65c84d91:	02 00 00 
65c84d94:	c7 05 34 35 c9 65 21 	movl   $0x121,0x65c93534
65c84d9b:	01 00 00 
65c84d9e:	c7 05 58 35 c9 65 41 	movl   $0x41,0x65c93558
65c84da5:	00 00 00 
65c84da8:	c7 05 24 36 c9 65 10 	movl   $0x10,0x65c93624
65c84daf:	00 00 00 
65c84db2:	c7 05 d0 35 c9 65 11 	movl   $0x11,0x65c935d0
65c84db9:	00 00 00 
65c84dbc:	c7 05 60 35 c9 65 01 	movl   $0x1,0x65c93560
65c84dc3:	00 00 00 
65c84dc6:	c7 05 04 36 c9 65 11 	movl   $0x11,0x65c93604
65c84dcd:	00 00 00 
65c84dd0:	c7 05 08 36 c9 65 11 	movl   $0x11,0x65c93608
65c84dd7:	00 00 00 
65c84dda:	c7 05 38 35 c9 65 20 	movl   $0x120,0x65c93538
65c84de1:	01 00 00 
65c84de4:	c7 05 3c 35 c9 65 20 	movl   $0x20,0x65c9353c
65c84deb:	00 00 00 
65c84dee:	c7 05 40 35 c9 65 21 	movl   $0x121,0x65c93540
65c84df5:	01 00 00 
65c84df8:	c7 05 a0 34 c9 65 15 	movl   $0x115,0x65c934a0
65c84dff:	01 00 00 
65c84e02:	c7 05 28 35 c9 65 11 	movl   $0x11,0x65c93528
65c84e09:	00 00 00 
65c84e0c:	c7 05 64 35 c9 65 02 	movl   $0x2,0x65c93564
65c84e13:	00 00 00 
65c84e16:	c7 05 7c 35 c9 65 40 	movl   $0x40,0x65c9357c
65c84e1d:	00 00 00 
65c84e20:	c7 05 80 35 c9 65 40 	movl   $0x40,0x65c93580
65c84e27:	00 00 00 
65c84e2a:	c7 05 4c 35 c9 65 41 	movl   $0x141,0x65c9354c
65c84e31:	01 00 00 
65c84e34:	c7 05 54 35 c9 65 41 	movl   $0x141,0x65c93554
65c84e3b:	01 00 00 
65c84e3e:	c7 05 b0 35 c9 65 41 	movl   $0x141,0x65c935b0
65c84e45:	01 00 00 
65c84e48:	c7 05 1c 36 c9 65 00 	movl   $0x0,0x65c9361c
65c84e4f:	00 00 00 
65c84e52:	c7 05 b4 35 c9 65 42 	movl   $0x142,0x65c935b4
65c84e59:	01 00 00 
65c84e5c:	c7 05 b8 35 c9 65 10 	movl   $0x110,0x65c935b8
65c84e63:	01 00 00 
65c84e66:	c7 05 c0 35 c9 65 11 	movl   $0x11,0x65c935c0
65c84e6d:	00 00 00 
65c84e70:	c7 05 30 36 c9 65 10 	movl   $0x10,0x65c93630
65c84e77:	00 00 00 
65c84e7a:	c7 05 bc 35 c9 65 10 	movl   $0x110,0x65c935bc
65c84e81:	01 00 00 
65c84e84:	c3                   	ret
65c84e85:	90                   	nop
65c84e86:	90                   	nop
65c84e87:	90                   	nop
65c84e88:	90                   	nop
65c84e89:	90                   	nop
65c84e8a:	90                   	nop
65c84e8b:	90                   	nop
65c84e8c:	90                   	nop
65c84e8d:	90                   	nop
65c84e8e:	90                   	nop
65c84e8f:	90                   	nop

65c84e90 <__decode_char>:
65c84e90:	83 ec 2c             	sub    $0x2c,%esp
65c84e93:	8b 44 24 30          	mov    0x30(%esp),%eax
65c84e97:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c84e9e:	00 
65c84e9f:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c84ea6:	00 
65c84ea7:	c6 44 24 1f 00       	movb   $0x0,0x1f(%esp)
65c84eac:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c84eb0:	8d 44 24 1f          	lea    0x1f(%esp),%eax
65c84eb4:	89 04 24             	mov    %eax,(%esp)
65c84eb7:	e8 84 fa ff ff       	call   65c84940 <_mstream_read>
65c84ebc:	83 f8 01             	cmp    $0x1,%eax
65c84ebf:	74 0a                	je     65c84ecb <__decode_char+0x3b>
65c84ec1:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c84ec8:	00 00 00 
65c84ecb:	0f b6 44 24 1f       	movzbl 0x1f(%esp),%eax
65c84ed0:	83 c4 2c             	add    $0x2c,%esp
65c84ed3:	c3                   	ret
65c84ed4:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c84eda:	8d bf 00 00 00 00    	lea    0x0(%edi),%edi

65c84ee0 <__decode_long>:
65c84ee0:	83 ec 2c             	sub    $0x2c,%esp
65c84ee3:	8b 44 24 30          	mov    0x30(%esp),%eax
65c84ee7:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c84eee:	00 
65c84eef:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c84ef6:	00 
65c84ef7:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c84efb:	8d 44 24 1c          	lea    0x1c(%esp),%eax
65c84eff:	89 04 24             	mov    %eax,(%esp)
65c84f02:	e8 39 fa ff ff       	call   65c84940 <_mstream_read>
65c84f07:	83 f8 04             	cmp    $0x4,%eax
65c84f0a:	74 14                	je     65c84f20 <__decode_long+0x40>
65c84f0c:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c84f13:	00 00 00 
65c84f16:	31 c0                	xor    %eax,%eax
65c84f18:	83 c4 2c             	add    $0x2c,%esp
65c84f1b:	c3                   	ret
65c84f1c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c84f20:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c84f24:	83 c4 2c             	add    $0x2c,%esp
65c84f27:	c3                   	ret
65c84f28:	90                   	nop
65c84f29:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

65c84f30 <__decode_lstr>:
65c84f30:	57                   	push   %edi
65c84f31:	56                   	push   %esi
65c84f32:	53                   	push   %ebx
65c84f33:	83 ec 20             	sub    $0x20,%esp
65c84f36:	8b 74 24 34          	mov    0x34(%esp),%esi
65c84f3a:	8d 44 24 1c          	lea    0x1c(%esp),%eax
65c84f3e:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c84f45:	00 
65c84f46:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c84f4d:	00 
65c84f4e:	8b 5c 24 30          	mov    0x30(%esp),%ebx
65c84f52:	89 04 24             	mov    %eax,(%esp)
65c84f55:	89 74 24 0c          	mov    %esi,0xc(%esp)
65c84f59:	e8 e2 f9 ff ff       	call   65c84940 <_mstream_read>
65c84f5e:	83 f8 04             	cmp    $0x4,%eax
65c84f61:	74 1d                	je     65c84f80 <__decode_lstr+0x50>
65c84f63:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c84f6a:	00 00 00 
65c84f6d:	31 ff                	xor    %edi,%edi
65c84f6f:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
65c84f75:	83 c4 20             	add    $0x20,%esp
65c84f78:	89 f8                	mov    %edi,%eax
65c84f7a:	5b                   	pop    %ebx
65c84f7b:	5e                   	pop    %esi
65c84f7c:	5f                   	pop    %edi
65c84f7d:	c3                   	ret
65c84f7e:	66 90                	xchg   %ax,%ax
65c84f80:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c84f84:	85 c0                	test   %eax,%eax
65c84f86:	89 03                	mov    %eax,(%ebx)
65c84f88:	74 43                	je     65c84fcd <__decode_lstr+0x9d>
65c84f8a:	83 c0 01             	add    $0x1,%eax
65c84f8d:	89 04 24             	mov    %eax,(%esp)
65c84f90:	e8 eb 60 00 00       	call   65c8b080 <_ruby_xmalloc>
65c84f95:	8b 1b                	mov    (%ebx),%ebx
65c84f97:	89 74 24 0c          	mov    %esi,0xc(%esp)
65c84f9b:	89 c7                	mov    %eax,%edi
65c84f9d:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c84fa4:	00 
65c84fa5:	89 04 24             	mov    %eax,(%esp)
65c84fa8:	83 c3 01             	add    $0x1,%ebx
65c84fab:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c84faf:	e8 8c f9 ff ff       	call   65c84940 <_mstream_read>
65c84fb4:	39 c3                	cmp    %eax,%ebx
65c84fb6:	74 bd                	je     65c84f75 <__decode_lstr+0x45>
65c84fb8:	31 ff                	xor    %edi,%edi
65c84fba:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c84fc1:	00 00 00 
65c84fc4:	83 c4 20             	add    $0x20,%esp
65c84fc7:	89 f8                	mov    %edi,%eax
65c84fc9:	5b                   	pop    %ebx
65c84fca:	5e                   	pop    %esi
65c84fcb:	5f                   	pop    %edi
65c84fcc:	c3                   	ret
65c84fcd:	31 ff                	xor    %edi,%edi
65c84fcf:	eb a4                	jmp    65c84f75 <__decode_lstr+0x45>
65c84fd1:	eb 0d                	jmp    65c84fe0 <__decode_str>
65c84fd3:	90                   	nop
65c84fd4:	90                   	nop
65c84fd5:	90                   	nop
65c84fd6:	90                   	nop
65c84fd7:	90                   	nop
65c84fd8:	90                   	nop
65c84fd9:	90                   	nop
65c84fda:	90                   	nop
65c84fdb:	90                   	nop
65c84fdc:	90                   	nop
65c84fdd:	90                   	nop
65c84fde:	90                   	nop
65c84fdf:	90                   	nop

65c84fe0 <__decode_str>:
65c84fe0:	57                   	push   %edi
65c84fe1:	56                   	push   %esi
65c84fe2:	53                   	push   %ebx
65c84fe3:	83 ec 20             	sub    $0x20,%esp
65c84fe6:	8b 7c 24 30          	mov    0x30(%esp),%edi
65c84fea:	8d 44 24 1c          	lea    0x1c(%esp),%eax
65c84fee:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c84ff5:	00 
65c84ff6:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c84ffd:	00 
65c84ffe:	89 04 24             	mov    %eax,(%esp)
65c85001:	89 7c 24 0c          	mov    %edi,0xc(%esp)
65c85005:	e8 36 f9 ff ff       	call   65c84940 <_mstream_read>
65c8500a:	83 f8 04             	cmp    $0x4,%eax
65c8500d:	74 15                	je     65c85024 <__decode_str+0x44>
65c8500f:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85016:	00 00 00 
65c85019:	31 f6                	xor    %esi,%esi
65c8501b:	83 c4 20             	add    $0x20,%esp
65c8501e:	89 f0                	mov    %esi,%eax
65c85020:	5b                   	pop    %ebx
65c85021:	5e                   	pop    %esi
65c85022:	5f                   	pop    %edi
65c85023:	c3                   	ret
65c85024:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
65c85028:	85 db                	test   %ebx,%ebx
65c8502a:	74 32                	je     65c8505e <__decode_str+0x7e>
65c8502c:	83 c3 01             	add    $0x1,%ebx
65c8502f:	89 1c 24             	mov    %ebx,(%esp)
65c85032:	e8 49 60 00 00       	call   65c8b080 <_ruby_xmalloc>
65c85037:	89 7c 24 0c          	mov    %edi,0xc(%esp)
65c8503b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85042:	00 
65c85043:	89 c6                	mov    %eax,%esi
65c85045:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c85049:	89 04 24             	mov    %eax,(%esp)
65c8504c:	e8 ef f8 ff ff       	call   65c84940 <_mstream_read>
65c85051:	39 c3                	cmp    %eax,%ebx
65c85053:	75 ba                	jne    65c8500f <__decode_str+0x2f>
65c85055:	83 c4 20             	add    $0x20,%esp
65c85058:	89 f0                	mov    %esi,%eax
65c8505a:	5b                   	pop    %ebx
65c8505b:	5e                   	pop    %esi
65c8505c:	5f                   	pop    %edi
65c8505d:	c3                   	ret
65c8505e:	31 f6                	xor    %esi,%esi
65c85060:	eb b9                	jmp    65c8501b <__decode_str+0x3b>
65c85062:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c85069:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c85070 <__decode_lstr_noalloc>:
65c85070:	53                   	push   %ebx
65c85071:	83 ec 28             	sub    $0x28,%esp
65c85074:	8b 5c 24 34          	mov    0x34(%esp),%ebx
65c85078:	8d 44 24 1c          	lea    0x1c(%esp),%eax
65c8507c:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85083:	00 
65c85084:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c8508b:	00 
65c8508c:	89 04 24             	mov    %eax,(%esp)
65c8508f:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
65c85093:	e8 a8 f8 ff ff       	call   65c84940 <_mstream_read>
65c85098:	83 f8 04             	cmp    $0x4,%eax
65c8509b:	74 23                	je     65c850c0 <__decode_lstr_noalloc+0x50>
65c8509d:	8b 44 24 30          	mov    0x30(%esp),%eax
65c850a1:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c850a8:	00 00 00 
65c850ab:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
65c850b1:	31 c0                	xor    %eax,%eax
65c850b3:	83 c4 28             	add    $0x28,%esp
65c850b6:	5b                   	pop    %ebx
65c850b7:	c3                   	ret
65c850b8:	90                   	nop
65c850b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c850c0:	8b 54 24 1c          	mov    0x1c(%esp),%edx
65c850c4:	8b 44 24 30          	mov    0x30(%esp),%eax
65c850c8:	85 d2                	test   %edx,%edx
65c850ca:	89 10                	mov    %edx,(%eax)
65c850cc:	74 24                	je     65c850f2 <__decode_lstr_noalloc+0x82>
65c850ce:	8b 43 08             	mov    0x8(%ebx),%eax
65c850d1:	8d 54 10 01          	lea    0x1(%eax,%edx,1),%edx
65c850d5:	3b 53 04             	cmp    0x4(%ebx),%edx
65c850d8:	77 0a                	ja     65c850e4 <__decode_lstr_noalloc+0x74>
65c850da:	03 03                	add    (%ebx),%eax
65c850dc:	89 53 08             	mov    %edx,0x8(%ebx)
65c850df:	83 c4 28             	add    $0x28,%esp
65c850e2:	5b                   	pop    %ebx
65c850e3:	c3                   	ret
65c850e4:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c850eb:	00 00 00 
65c850ee:	31 c0                	xor    %eax,%eax
65c850f0:	eb c1                	jmp    65c850b3 <__decode_lstr_noalloc+0x43>
65c850f2:	31 c0                	xor    %eax,%eax
65c850f4:	eb bd                	jmp    65c850b3 <__decode_lstr_noalloc+0x43>
65c850f6:	8d 76 00             	lea    0x0(%esi),%esi
65c850f9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c85100 <__decode_str_noalloc>:
65c85100:	53                   	push   %ebx
65c85101:	83 ec 28             	sub    $0x28,%esp
65c85104:	8b 5c 24 30          	mov    0x30(%esp),%ebx
65c85108:	8d 44 24 1c          	lea    0x1c(%esp),%eax
65c8510c:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85113:	00 
65c85114:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c8511b:	00 
65c8511c:	89 04 24             	mov    %eax,(%esp)
65c8511f:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
65c85123:	e8 18 f8 ff ff       	call   65c84940 <_mstream_read>
65c85128:	83 f8 04             	cmp    $0x4,%eax
65c8512b:	74 13                	je     65c85140 <__decode_str_noalloc+0x40>
65c8512d:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85134:	00 00 00 
65c85137:	31 c0                	xor    %eax,%eax
65c85139:	83 c4 28             	add    $0x28,%esp
65c8513c:	5b                   	pop    %ebx
65c8513d:	c3                   	ret
65c8513e:	66 90                	xchg   %ax,%ax
65c85140:	8b 54 24 1c          	mov    0x1c(%esp),%edx
65c85144:	85 d2                	test   %edx,%edx
65c85146:	74 16                	je     65c8515e <__decode_str_noalloc+0x5e>
65c85148:	8b 43 08             	mov    0x8(%ebx),%eax
65c8514b:	8d 54 10 01          	lea    0x1(%eax,%edx,1),%edx
65c8514f:	3b 53 04             	cmp    0x4(%ebx),%edx
65c85152:	77 d9                	ja     65c8512d <__decode_str_noalloc+0x2d>
65c85154:	03 03                	add    (%ebx),%eax
65c85156:	89 53 08             	mov    %edx,0x8(%ebx)
65c85159:	83 c4 28             	add    $0x28,%esp
65c8515c:	5b                   	pop    %ebx
65c8515d:	c3                   	ret
65c8515e:	31 c0                	xor    %eax,%eax
65c85160:	eb d7                	jmp    65c85139 <__decode_str_noalloc+0x39>
65c85162:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c85169:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c85170 <__decode_id>:
65c85170:	55                   	push   %ebp
65c85171:	57                   	push   %edi
65c85172:	56                   	push   %esi
65c85173:	53                   	push   %ebx
65c85174:	83 ec 2c             	sub    $0x2c,%esp
65c85177:	8b 7c 24 40          	mov    0x40(%esp),%edi
65c8517b:	8d 6c 24 1c          	lea    0x1c(%esp),%ebp
65c8517f:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85186:	00 
65c85187:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c8518e:	00 
65c8518f:	89 2c 24             	mov    %ebp,(%esp)
65c85192:	89 7c 24 0c          	mov    %edi,0xc(%esp)
65c85196:	e8 a5 f7 ff ff       	call   65c84940 <_mstream_read>
65c8519b:	83 f8 04             	cmp    $0x4,%eax
65c8519e:	74 41                	je     65c851e1 <__decode_id+0x71>
65c851a0:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c851a7:	00 00 00 
65c851aa:	89 7c 24 0c          	mov    %edi,0xc(%esp)
65c851ae:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c851b5:	00 
65c851b6:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c851bd:	00 
65c851be:	89 2c 24             	mov    %ebp,(%esp)
65c851c1:	e8 7a f7 ff ff       	call   65c84940 <_mstream_read>
65c851c6:	83 f8 04             	cmp    $0x4,%eax
65c851c9:	74 79                	je     65c85244 <__decode_id+0xd4>
65c851cb:	31 db                	xor    %ebx,%ebx
65c851cd:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c851d4:	00 00 00 
65c851d7:	83 c4 2c             	add    $0x2c,%esp
65c851da:	89 d8                	mov    %ebx,%eax
65c851dc:	5b                   	pop    %ebx
65c851dd:	5e                   	pop    %esi
65c851de:	5f                   	pop    %edi
65c851df:	5d                   	pop    %ebp
65c851e0:	c3                   	ret
65c851e1:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
65c851e5:	85 db                	test   %ebx,%ebx
65c851e7:	74 c1                	je     65c851aa <__decode_id+0x3a>
65c851e9:	83 c3 01             	add    $0x1,%ebx
65c851ec:	89 1c 24             	mov    %ebx,(%esp)
65c851ef:	e8 8c 5e 00 00       	call   65c8b080 <_ruby_xmalloc>
65c851f4:	89 7c 24 0c          	mov    %edi,0xc(%esp)
65c851f8:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c851ff:	00 
65c85200:	89 c6                	mov    %eax,%esi
65c85202:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c85206:	89 04 24             	mov    %eax,(%esp)
65c85209:	e8 32 f7 ff ff       	call   65c84940 <_mstream_read>
65c8520e:	39 c3                	cmp    %eax,%ebx
65c85210:	75 8e                	jne    65c851a0 <__decode_id+0x30>
65c85212:	89 34 24             	mov    %esi,(%esp)
65c85215:	e8 de 6f 00 00       	call   65c8c1f8 <_strlen>
65c8521a:	8b 15 20 30 c9 65    	mov    0x65c93020,%edx
65c85220:	89 44 24 04          	mov    %eax,0x4(%esp)
65c85224:	89 34 24             	mov    %esi,(%esp)
65c85227:	89 54 24 08          	mov    %edx,0x8(%esp)
65c8522b:	e8 20 5f 00 00       	call   65c8b150 <_rb_intern3>
65c85230:	89 34 24             	mov    %esi,(%esp)
65c85233:	89 c3                	mov    %eax,%ebx
65c85235:	e8 4e 5e 00 00       	call   65c8b088 <_ruby_xfree>
65c8523a:	83 c4 2c             	add    $0x2c,%esp
65c8523d:	89 d8                	mov    %ebx,%eax
65c8523f:	5b                   	pop    %ebx
65c85240:	5e                   	pop    %esi
65c85241:	5f                   	pop    %edi
65c85242:	5d                   	pop    %ebp
65c85243:	c3                   	ret
65c85244:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
65c85248:	eb f0                	jmp    65c8523a <__decode_id+0xca>
65c8524a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

65c85250 <__decode_value>:
65c85250:	55                   	push   %ebp
65c85251:	57                   	push   %edi
65c85252:	56                   	push   %esi
65c85253:	53                   	push   %ebx
65c85254:	83 ec 4c             	sub    $0x4c,%esp
65c85257:	8b 6c 24 64          	mov    0x64(%esp),%ebp
65c8525b:	8d 74 24 3c          	lea    0x3c(%esp),%esi
65c8525f:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85266:	00 
65c85267:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c8526e:	00 
65c8526f:	89 34 24             	mov    %esi,(%esp)
65c85272:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85276:	e8 c5 f6 ff ff       	call   65c84940 <_mstream_read>
65c8527b:	83 f8 04             	cmp    $0x4,%eax
65c8527e:	74 20                	je     65c852a0 <__decode_value+0x50>
65c85280:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85287:	00 00 00 
65c8528a:	bb 02 00 00 00       	mov    $0x2,%ebx
65c8528f:	83 c4 4c             	add    $0x4c,%esp
65c85292:	89 d8                	mov    %ebx,%eax
65c85294:	5b                   	pop    %ebx
65c85295:	5e                   	pop    %esi
65c85296:	5f                   	pop    %edi
65c85297:	5d                   	pop    %ebp
65c85298:	c3                   	ret
65c85299:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c852a0:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c852a4:	83 f8 1b             	cmp    $0x1b,%eax
65c852a7:	0f 87 93 0c 00 00    	ja     65c85f40 <__decode_value+0xcf0>
65c852ad:	ff 24 85 14 f2 c8 65 	jmp    *0x65c8f214(,%eax,4)
65c852b4:	bb 0a 00 00 00       	mov    $0xa,%ebx
65c852b9:	eb d4                	jmp    65c8528f <__decode_value+0x3f>
65c852bb:	90                   	nop
65c852bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c852c0:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c852c4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c852cb:	00 
65c852cc:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c852d3:	00 
65c852d4:	89 34 24             	mov    %esi,(%esp)
65c852d7:	e8 64 f6 ff ff       	call   65c84940 <_mstream_read>
65c852dc:	83 f8 04             	cmp    $0x4,%eax
65c852df:	0f 84 1b 09 00 00    	je     65c85c00 <__decode_value+0x9b0>
65c852e5:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c852ec:	00 00 00 
65c852ef:	31 db                	xor    %ebx,%ebx
65c852f1:	eb 9c                	jmp    65c8528f <__decode_value+0x3f>
65c852f3:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c852f7:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c852fe:	00 
65c852ff:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c85306:	00 
65c85307:	89 34 24             	mov    %esi,(%esp)
65c8530a:	e8 31 f6 ff ff       	call   65c84940 <_mstream_read>
65c8530f:	83 f8 04             	cmp    $0x4,%eax
65c85312:	0f 84 f8 07 00 00    	je     65c85b10 <__decode_value+0x8c0>
65c85318:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c8531f:	00 00 00 
65c85322:	a1 e8 30 c9 65       	mov    0x65c930e8,%eax
65c85327:	85 c0                	test   %eax,%eax
65c85329:	75 1d                	jne    65c85348 <__decode_value+0xf8>
65c8532b:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c85332:	00 
65c85333:	c7 04 24 08 f2 c8 65 	movl   $0x65c8f208,(%esp)
65c8533a:	e8 19 5e 00 00       	call   65c8b158 <_rb_intern2>
65c8533f:	85 c0                	test   %eax,%eax
65c85341:	a3 e8 30 c9 65       	mov    %eax,0x65c930e8
65c85346:	74 e3                	je     65c8532b <__decode_value+0xdb>
65c85348:	89 04 24             	mov    %eax,(%esp)
65c8534b:	e8 20 5e 00 00       	call   65c8b170 <_rb_id2sym>
65c85350:	89 c3                	mov    %eax,%ebx
65c85352:	e9 38 ff ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c85357:	89 f6                	mov    %esi,%esi
65c85359:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c85360:	bb 06 00 00 00       	mov    $0x6,%ebx
65c85365:	e9 25 ff ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c8536a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c85370:	8b 44 24 60          	mov    0x60(%esp),%eax
65c85374:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c85378:	89 04 24             	mov    %eax,(%esp)
65c8537b:	e8 d0 fe ff ff       	call   65c85250 <__decode_value>
65c85380:	89 c6                	mov    %eax,%esi
65c85382:	8b 44 24 60          	mov    0x60(%esp),%eax
65c85386:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c8538a:	89 04 24             	mov    %eax,(%esp)
65c8538d:	e8 be fe ff ff       	call   65c85250 <__decode_value>
65c85392:	89 34 24             	mov    %esi,(%esp)
65c85395:	89 44 24 04          	mov    %eax,0x4(%esp)
65c85399:	89 c7                	mov    %eax,%edi
65c8539b:	e8 68 5d 00 00       	call   65c8b108 <_rb_rational_new>
65c853a0:	f7 c6 03 00 00 00    	test   $0x3,%esi
65c853a6:	89 c3                	mov    %eax,%ebx
65c853a8:	75 16                	jne    65c853c0 <__decode_value+0x170>
65c853aa:	85 f6                	test   %esi,%esi
65c853ac:	74 12                	je     65c853c0 <__decode_value+0x170>
65c853ae:	8b 44 24 60          	mov    0x60(%esp),%eax
65c853b2:	89 74 24 04          	mov    %esi,0x4(%esp)
65c853b6:	8b 00                	mov    (%eax),%eax
65c853b8:	89 04 24             	mov    %eax,(%esp)
65c853bb:	e8 a0 5e 00 00       	call   65c8b260 <_rb_ast_add_mark_object>
65c853c0:	f7 c7 03 00 00 00    	test   $0x3,%edi
65c853c6:	0f 85 c3 fe ff ff    	jne    65c8528f <__decode_value+0x3f>
65c853cc:	85 ff                	test   %edi,%edi
65c853ce:	0f 84 bb fe ff ff    	je     65c8528f <__decode_value+0x3f>
65c853d4:	8b 44 24 60          	mov    0x60(%esp),%eax
65c853d8:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c853dc:	8b 00                	mov    (%eax),%eax
65c853de:	89 04 24             	mov    %eax,(%esp)
65c853e1:	e8 7a 5e 00 00       	call   65c8b260 <_rb_ast_add_mark_object>
65c853e6:	e9 a4 fe ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c853eb:	90                   	nop
65c853ec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c853f0:	8b 44 24 60          	mov    0x60(%esp),%eax
65c853f4:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c853f8:	89 04 24             	mov    %eax,(%esp)
65c853fb:	e8 50 fe ff ff       	call   65c85250 <__decode_value>
65c85400:	89 c6                	mov    %eax,%esi
65c85402:	8b 44 24 60          	mov    0x60(%esp),%eax
65c85406:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c8540a:	89 04 24             	mov    %eax,(%esp)
65c8540d:	e8 3e fe ff ff       	call   65c85250 <__decode_value>
65c85412:	89 34 24             	mov    %esi,(%esp)
65c85415:	89 44 24 04          	mov    %eax,0x4(%esp)
65c85419:	89 c7                	mov    %eax,%edi
65c8541b:	e8 10 5e 00 00       	call   65c8b230 <_rb_complex_new>
65c85420:	f7 c6 03 00 00 00    	test   $0x3,%esi
65c85426:	89 c3                	mov    %eax,%ebx
65c85428:	74 80                	je     65c853aa <__decode_value+0x15a>
65c8542a:	eb 94                	jmp    65c853c0 <__decode_value+0x170>
65c8542c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c85430:	e8 fb 5c 00 00       	call   65c8b130 <_rb_newobj>
65c85435:	89 c3                	mov    %eax,%ebx
65c85437:	a1 3c 54 c9 65       	mov    0x65c9543c,%eax
65c8543c:	c7 44 24 08 0a 00 00 	movl   $0xa,0x8(%esp)
65c85443:	00 
65c85444:	8b 00                	mov    (%eax),%eax
65c85446:	89 1c 24             	mov    %ebx,(%esp)
65c85449:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8544d:	e8 c6 5c 00 00       	call   65c8b118 <_rb_obj_setup>
65c85452:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85456:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8545d:	00 
65c8545e:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c85465:	00 
65c85466:	89 34 24             	mov    %esi,(%esp)
65c85469:	c6 44 24 3c 00       	movb   $0x0,0x3c(%esp)
65c8546e:	e8 cd f4 ff ff       	call   65c84940 <_mstream_read>
65c85473:	83 f8 01             	cmp    $0x1,%eax
65c85476:	74 0a                	je     65c85482 <__decode_value+0x232>
65c85478:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c8547f:	00 00 00 
65c85482:	80 7c 24 3c 00       	cmpb   $0x0,0x3c(%esp)
65c85487:	8b 03                	mov    (%ebx),%eax
65c85489:	0f 85 51 06 00 00    	jne    65c85ae0 <__decode_value+0x890>
65c8548f:	80 e4 df             	and    $0xdf,%ah
65c85492:	89 03                	mov    %eax,(%ebx)
65c85494:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85498:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8549f:	00 
65c854a0:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c854a7:	00 
65c854a8:	89 34 24             	mov    %esi,(%esp)
65c854ab:	e8 90 f4 ff ff       	call   65c84940 <_mstream_read>
65c854b0:	83 f8 04             	cmp    $0x4,%eax
65c854b3:	0f 84 37 09 00 00    	je     65c85df0 <__decode_value+0xba0>
65c854b9:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c854c0:	00 00 00 
65c854c3:	31 d2                	xor    %edx,%edx
65c854c5:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
65c854cc:	00 
65c854cd:	8b 03                	mov    (%ebx),%eax
65c854cf:	25 ff 7f fc ff       	and    $0xfffc7fff,%eax
65c854d4:	80 cc 40             	or     $0x40,%ah
65c854d7:	09 d0                	or     %edx,%eax
65c854d9:	89 03                	mov    %eax,(%ebx)
65c854db:	8d 43 08             	lea    0x8(%ebx),%eax
65c854de:	89 44 24 18          	mov    %eax,0x18(%esp)
65c854e2:	8b 44 24 14          	mov    0x14(%esp),%eax
65c854e6:	85 c0                	test   %eax,%eax
65c854e8:	0f 84 a1 fd ff ff    	je     65c8528f <__decode_value+0x3f>
65c854ee:	31 ff                	xor    %edi,%edi
65c854f0:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c854f4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c854fb:	00 
65c854fc:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c85503:	00 
65c85504:	89 34 24             	mov    %esi,(%esp)
65c85507:	e8 34 f4 ff ff       	call   65c84940 <_mstream_read>
65c8550c:	83 f8 04             	cmp    $0x4,%eax
65c8550f:	0f 84 ab 07 00 00    	je     65c85cc0 <__decode_value+0xa70>
65c85515:	8b 44 24 18          	mov    0x18(%esp),%eax
65c85519:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85520:	00 00 00 
65c85523:	c7 04 b8 00 00 00 00 	movl   $0x0,(%eax,%edi,4)
65c8552a:	83 c7 01             	add    $0x1,%edi
65c8552d:	3b 7c 24 14          	cmp    0x14(%esp),%edi
65c85531:	75 bd                	jne    65c854f0 <__decode_value+0x2a0>
65c85533:	e9 57 fd ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c85538:	90                   	nop
65c85539:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c85540:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85544:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8554b:	00 
65c8554c:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c85553:	00 
65c85554:	89 34 24             	mov    %esi,(%esp)
65c85557:	e8 e4 f3 ff ff       	call   65c84940 <_mstream_read>
65c8555c:	83 f8 04             	cmp    $0x4,%eax
65c8555f:	74 0a                	je     65c8556b <__decode_value+0x31b>
65c85561:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85568:	00 00 00 
65c8556b:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c8556f:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85576:	00 
65c85577:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c8557e:	00 
65c8557f:	89 34 24             	mov    %esi,(%esp)
65c85582:	e8 b9 f3 ff ff       	call   65c84940 <_mstream_read>
65c85587:	83 f8 04             	cmp    $0x4,%eax
65c8558a:	0f 84 f0 05 00 00    	je     65c85b80 <__decode_value+0x930>
65c85590:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85597:	00 00 00 
65c8559a:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
65c855a1:	00 
65c855a2:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c855a6:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c855ad:	00 
65c855ae:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c855b5:	00 
65c855b6:	89 34 24             	mov    %esi,(%esp)
65c855b9:	e8 82 f3 ff ff       	call   65c84940 <_mstream_read>
65c855be:	83 f8 04             	cmp    $0x4,%eax
65c855c1:	0f 84 b9 07 00 00    	je     65c85d80 <__decode_value+0xb30>
65c855c7:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c855ce:	00 00 00 
65c855d1:	31 f6                	xor    %esi,%esi
65c855d3:	8b 44 24 20          	mov    0x20(%esp),%eax
65c855d7:	89 04 24             	mov    %eax,(%esp)
65c855da:	e8 81 5b 00 00       	call   65c8b160 <_rb_intern>
65c855df:	8b 1d 40 54 c9 65    	mov    0x65c95440,%ebx
65c855e5:	89 44 24 04          	mov    %eax,0x4(%esp)
65c855e9:	89 c7                	mov    %eax,%edi
65c855eb:	8b 03                	mov    (%ebx),%eax
65c855ed:	89 04 24             	mov    %eax,(%esp)
65c855f0:	e8 33 5c 00 00       	call   65c8b228 <_rb_const_defined>
65c855f5:	85 c0                	test   %eax,%eax
65c855f7:	0f 84 e3 06 00 00    	je     65c85ce0 <__decode_value+0xa90>
65c855fd:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c85601:	8b 03                	mov    (%ebx),%eax
65c85603:	89 04 24             	mov    %eax,(%esp)
65c85606:	e8 15 5c 00 00       	call   65c8b220 <_rb_const_get>
65c8560b:	85 c0                	test   %eax,%eax
65c8560d:	0f 94 c2             	sete   %dl
65c85610:	a8 03                	test   $0x3,%al
65c85612:	0f 85 7c 09 00 00    	jne    65c85f94 <__decode_value+0xd44>
65c85618:	84 d2                	test   %dl,%dl
65c8561a:	0f 85 74 09 00 00    	jne    65c85f94 <__decode_value+0xd44>
65c85620:	8b 10                	mov    (%eax),%edx
65c85622:	83 e2 1f             	and    $0x1f,%edx
65c85625:	83 fa 02             	cmp    $0x2,%edx
65c85628:	0f 85 66 09 00 00    	jne    65c85f94 <__decode_value+0xd44>
65c8562e:	89 04 24             	mov    %eax,(%esp)
65c85631:	e8 aa 5a 00 00       	call   65c8b0e0 <_rb_struct_alloc_noinit>
65c85636:	85 f6                	test   %esi,%esi
65c85638:	89 c3                	mov    %eax,%ebx
65c8563a:	0f 84 a5 06 00 00    	je     65c85ce5 <__decode_value+0xa95>
65c85640:	8d 40 08             	lea    0x8(%eax),%eax
65c85643:	31 ff                	xor    %edi,%edi
65c85645:	89 74 24 14          	mov    %esi,0x14(%esp)
65c85649:	89 fe                	mov    %edi,%esi
65c8564b:	8b 7c 24 60          	mov    0x60(%esp),%edi
65c8564f:	89 44 24 18          	mov    %eax,0x18(%esp)
65c85653:	eb 28                	jmp    65c8567d <__decode_value+0x42d>
65c85655:	8b 4c 24 18          	mov    0x18(%esp),%ecx
65c85659:	a8 03                	test   $0x3,%al
65c8565b:	89 04 b1             	mov    %eax,(%ecx,%esi,4)
65c8565e:	75 10                	jne    65c85670 <__decode_value+0x420>
65c85660:	85 c0                	test   %eax,%eax
65c85662:	74 0c                	je     65c85670 <__decode_value+0x420>
65c85664:	89 44 24 04          	mov    %eax,0x4(%esp)
65c85668:	89 1c 24             	mov    %ebx,(%esp)
65c8566b:	e8 20 5b 00 00       	call   65c8b190 <_rb_gc_writebarrier>
65c85670:	83 c6 01             	add    $0x1,%esi
65c85673:	3b 74 24 14          	cmp    0x14(%esp),%esi
65c85677:	0f 84 68 06 00 00    	je     65c85ce5 <__decode_value+0xa95>
65c8567d:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c85681:	89 3c 24             	mov    %edi,(%esp)
65c85684:	e8 c7 fb ff ff       	call   65c85250 <__decode_value>
65c85689:	f7 03 00 60 00 00    	testl  $0x6000,(%ebx)
65c8568f:	75 c4                	jne    65c85655 <__decode_value+0x405>
65c85691:	8b 4b 0c             	mov    0xc(%ebx),%ecx
65c85694:	eb c3                	jmp    65c85659 <__decode_value+0x409>
65c85696:	8d 76 00             	lea    0x0(%esi),%esi
65c85699:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c856a0:	e8 d3 5a 00 00       	call   65c8b178 <_rb_hash_new>
65c856a5:	89 c3                	mov    %eax,%ebx
65c856a7:	e9 e3 fb ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c856ac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c856b0:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c856b4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c856bb:	00 
65c856bc:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c856c3:	00 
65c856c4:	89 34 24             	mov    %esi,(%esp)
65c856c7:	e8 74 f2 ff ff       	call   65c84940 <_mstream_read>
65c856cc:	83 f8 04             	cmp    $0x4,%eax
65c856cf:	0f 84 2b 04 00 00    	je     65c85b00 <__decode_value+0x8b0>
65c856d5:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c856dc:	00 00 00 
65c856df:	31 ff                	xor    %edi,%edi
65c856e1:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c856e5:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c856ec:	00 
65c856ed:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c856f4:	00 
65c856f5:	89 34 24             	mov    %esi,(%esp)
65c856f8:	e8 43 f2 ff ff       	call   65c84940 <_mstream_read>
65c856fd:	83 f8 04             	cmp    $0x4,%eax
65c85700:	0f 84 3a 06 00 00    	je     65c85d40 <__decode_value+0xaf0>
65c85706:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c8570d:	00 00 00 
65c85710:	31 f6                	xor    %esi,%esi
65c85712:	89 34 24             	mov    %esi,(%esp)
65c85715:	e8 46 5a 00 00       	call   65c8b160 <_rb_intern>
65c8571a:	8b 1d 40 54 c9 65    	mov    0x65c95440,%ebx
65c85720:	89 44 24 04          	mov    %eax,0x4(%esp)
65c85724:	89 c5                	mov    %eax,%ebp
65c85726:	8b 03                	mov    (%ebx),%eax
65c85728:	89 04 24             	mov    %eax,(%esp)
65c8572b:	e8 f8 5a 00 00       	call   65c8b228 <_rb_const_defined>
65c85730:	85 c0                	test   %eax,%eax
65c85732:	0f 84 e8 05 00 00    	je     65c85d20 <__decode_value+0xad0>
65c85738:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c8573c:	8b 03                	mov    (%ebx),%eax
65c8573e:	89 04 24             	mov    %eax,(%esp)
65c85741:	e8 da 5a 00 00       	call   65c8b220 <_rb_const_get>
65c85746:	89 c3                	mov    %eax,%ebx
65c85748:	85 c0                	test   %eax,%eax
65c8574a:	0f 94 c0             	sete   %al
65c8574d:	f6 c3 03             	test   $0x3,%bl
65c85750:	0f 85 2e 08 00 00    	jne    65c85f84 <__decode_value+0xd34>
65c85756:	84 c0                	test   %al,%al
65c85758:	0f 85 26 08 00 00    	jne    65c85f84 <__decode_value+0xd34>
65c8575e:	8b 03                	mov    (%ebx),%eax
65c85760:	83 e0 1f             	and    $0x1f,%eax
65c85763:	83 f8 02             	cmp    $0x2,%eax
65c85766:	0f 85 18 08 00 00    	jne    65c85f84 <__decode_value+0xd34>
65c8576c:	89 3b                	mov    %edi,(%ebx)
65c8576e:	89 34 24             	mov    %esi,(%esp)
65c85771:	e8 12 59 00 00       	call   65c8b088 <_ruby_xfree>
65c85776:	83 c4 4c             	add    $0x4c,%esp
65c85779:	89 d8                	mov    %ebx,%eax
65c8577b:	5b                   	pop    %ebx
65c8577c:	5e                   	pop    %esi
65c8577d:	5f                   	pop    %edi
65c8577e:	5d                   	pop    %ebp
65c8577f:	c3                   	ret
65c85780:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85784:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8578b:	00 
65c8578c:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c85793:	00 
65c85794:	89 34 24             	mov    %esi,(%esp)
65c85797:	e8 a4 f1 ff ff       	call   65c84940 <_mstream_read>
65c8579c:	83 f8 04             	cmp    $0x4,%eax
65c8579f:	74 0a                	je     65c857ab <__decode_value+0x55b>
65c857a1:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c857a8:	00 00 00 
65c857ab:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c857af:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c857b6:	00 
65c857b7:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c857be:	00 
65c857bf:	89 34 24             	mov    %esi,(%esp)
65c857c2:	e8 79 f1 ff ff       	call   65c84940 <_mstream_read>
65c857c7:	83 f8 04             	cmp    $0x4,%eax
65c857ca:	0f 84 f0 03 00 00    	je     65c85bc0 <__decode_value+0x970>
65c857d0:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c857d7:	00 00 00 
65c857da:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%esp)
65c857e1:	00 
65c857e2:	8b 44 24 24          	mov    0x24(%esp),%eax
65c857e6:	89 04 24             	mov    %eax,(%esp)
65c857e9:	e8 72 59 00 00       	call   65c8b160 <_rb_intern>
65c857ee:	8b 1d 40 54 c9 65    	mov    0x65c95440,%ebx
65c857f4:	89 44 24 04          	mov    %eax,0x4(%esp)
65c857f8:	89 c7                	mov    %eax,%edi
65c857fa:	8b 03                	mov    (%ebx),%eax
65c857fc:	89 04 24             	mov    %eax,(%esp)
65c857ff:	e8 24 5a 00 00       	call   65c8b228 <_rb_const_defined>
65c85804:	85 c0                	test   %eax,%eax
65c85806:	0f 84 24 05 00 00    	je     65c85d30 <__decode_value+0xae0>
65c8580c:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c85810:	8b 03                	mov    (%ebx),%eax
65c85812:	89 04 24             	mov    %eax,(%esp)
65c85815:	e8 06 5a 00 00       	call   65c8b220 <_rb_const_get>
65c8581a:	85 c0                	test   %eax,%eax
65c8581c:	0f 94 c2             	sete   %dl
65c8581f:	a8 03                	test   $0x3,%al
65c85821:	0f 85 2a 07 00 00    	jne    65c85f51 <__decode_value+0xd01>
65c85827:	84 d2                	test   %dl,%dl
65c85829:	0f 85 22 07 00 00    	jne    65c85f51 <__decode_value+0xd01>
65c8582f:	8b 10                	mov    (%eax),%edx
65c85831:	83 e2 1f             	and    $0x1f,%edx
65c85834:	83 fa 02             	cmp    $0x2,%edx
65c85837:	0f 85 14 07 00 00    	jne    65c85f51 <__decode_value+0xd01>
65c8583d:	89 04 24             	mov    %eax,(%esp)
65c85840:	e8 db 58 00 00       	call   65c8b120 <_rb_obj_alloc>
65c85845:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85849:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85850:	00 
65c85851:	89 c3                	mov    %eax,%ebx
65c85853:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c8585a:	00 
65c8585b:	89 34 24             	mov    %esi,(%esp)
65c8585e:	e8 dd f0 ff ff       	call   65c84940 <_mstream_read>
65c85863:	83 f8 04             	cmp    $0x4,%eax
65c85866:	0f 84 04 06 00 00    	je     65c85e70 <__decode_value+0xc20>
65c8586c:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85873:	00 00 00 
65c85876:	8b 44 24 24          	mov    0x24(%esp),%eax
65c8587a:	89 04 24             	mov    %eax,(%esp)
65c8587d:	e8 06 58 00 00       	call   65c8b088 <_ruby_xfree>
65c85882:	e9 08 fa ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c85887:	89 f6                	mov    %esi,%esi
65c85889:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c85890:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85894:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8589b:	00 
65c8589c:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c858a3:	00 
65c858a4:	89 34 24             	mov    %esi,(%esp)
65c858a7:	e8 94 f0 ff ff       	call   65c84940 <_mstream_read>
65c858ac:	83 f8 04             	cmp    $0x4,%eax
65c858af:	0f 84 7b 03 00 00    	je     65c85c30 <__decode_value+0x9e0>
65c858b5:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c858bc:	00 00 00 
65c858bf:	31 db                	xor    %ebx,%ebx
65c858c1:	31 d2                	xor    %edx,%edx
65c858c3:	a1 20 30 c9 65       	mov    0x65c93020,%eax
65c858c8:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c858cc:	89 14 24             	mov    %edx,(%esp)
65c858cf:	89 44 24 08          	mov    %eax,0x8(%esp)
65c858d3:	e8 f0 58 00 00       	call   65c8b1c8 <_rb_enc_str_new>
65c858d8:	89 c3                	mov    %eax,%ebx
65c858da:	e9 b0 f9 ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c858df:	90                   	nop
65c858e0:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c858e4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c858eb:	00 
65c858ec:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c858f3:	00 
65c858f4:	89 34 24             	mov    %esi,(%esp)
65c858f7:	e8 44 f0 ff ff       	call   65c84940 <_mstream_read>
65c858fc:	83 f8 04             	cmp    $0x4,%eax
65c858ff:	0f 84 0b 03 00 00    	je     65c85c10 <__decode_value+0x9c0>
65c85905:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c8590c:	00 00 00 
65c8590f:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
65c85916:	00 
65c85917:	c7 44 24 18 00 00 00 	movl   $0x0,0x18(%esp)
65c8591e:	00 
65c8591f:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85923:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8592a:	00 
65c8592b:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c85932:	00 
65c85933:	89 34 24             	mov    %esi,(%esp)
65c85936:	e8 05 f0 ff ff       	call   65c84940 <_mstream_read>
65c8593b:	83 f8 04             	cmp    $0x4,%eax
65c8593e:	0f 84 5c 04 00 00    	je     65c85da0 <__decode_value+0xb50>
65c85944:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c8594b:	00 00 00 
65c8594e:	31 ff                	xor    %edi,%edi
65c85950:	31 db                	xor    %ebx,%ebx
65c85952:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85956:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8595d:	00 
65c8595e:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c85965:	00 
65c85966:	89 34 24             	mov    %esi,(%esp)
65c85969:	e8 d2 ef ff ff       	call   65c84940 <_mstream_read>
65c8596e:	83 f8 04             	cmp    $0x4,%eax
65c85971:	0f 84 19 04 00 00    	je     65c85d90 <__decode_value+0xb40>
65c85977:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c8597e:	00 00 00 
65c85981:	31 c0                	xor    %eax,%eax
65c85983:	8b 54 24 14          	mov    0x14(%esp),%edx
65c85987:	85 d2                	test   %edx,%edx
65c85989:	0f 84 71 03 00 00    	je     65c85d00 <__decode_value+0xab0>
65c8598f:	83 c8 20             	or     $0x20,%eax
65c85992:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c85996:	a1 20 30 c9 65       	mov    0x65c93020,%eax
65c8599b:	89 1c 24             	mov    %ebx,(%esp)
65c8599e:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c859a2:	89 44 24 08          	mov    %eax,0x8(%esp)
65c859a6:	e8 25 58 00 00       	call   65c8b1d0 <_rb_enc_reg_new>
65c859ab:	89 c3                	mov    %eax,%ebx
65c859ad:	e9 dd f8 ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c859b2:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c859b6:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c859bd:	00 
65c859be:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c859c5:	00 
65c859c6:	89 34 24             	mov    %esi,(%esp)
65c859c9:	c6 44 24 3c 00       	movb   $0x0,0x3c(%esp)
65c859ce:	e8 6d ef ff ff       	call   65c84940 <_mstream_read>
65c859d3:	83 f8 01             	cmp    $0x1,%eax
65c859d6:	74 0a                	je     65c859e2 <__decode_value+0x792>
65c859d8:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c859df:	00 00 00 
65c859e2:	0f b6 44 24 3c       	movzbl 0x3c(%esp),%eax
65c859e7:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c859eb:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c859f2:	00 
65c859f3:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c859fa:	00 
65c859fb:	89 34 24             	mov    %esi,(%esp)
65c859fe:	88 44 24 14          	mov    %al,0x14(%esp)
65c85a02:	e8 39 ef ff ff       	call   65c84940 <_mstream_read>
65c85a07:	83 f8 04             	cmp    $0x4,%eax
65c85a0a:	0f 84 a0 02 00 00    	je     65c85cb0 <__decode_value+0xa60>
65c85a10:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85a17:	00 00 00 
65c85a1a:	31 ff                	xor    %edi,%edi
65c85a1c:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85a20:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85a27:	00 
65c85a28:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c85a2f:	00 
65c85a30:	89 34 24             	mov    %esi,(%esp)
65c85a33:	e8 08 ef ff ff       	call   65c84940 <_mstream_read>
65c85a38:	83 f8 04             	cmp    $0x4,%eax
65c85a3b:	0f 84 df 03 00 00    	je     65c85e20 <__decode_value+0xbd0>
65c85a41:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85a48:	00 00 00 
65c85a4b:	31 d2                	xor    %edx,%edx
65c85a4d:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85a51:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85a58:	00 
65c85a59:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c85a60:	00 
65c85a61:	89 34 24             	mov    %esi,(%esp)
65c85a64:	89 54 24 18          	mov    %edx,0x18(%esp)
65c85a68:	e8 d3 ee ff ff       	call   65c84940 <_mstream_read>
65c85a6d:	83 f8 04             	cmp    $0x4,%eax
65c85a70:	8b 54 24 18          	mov    0x18(%esp),%edx
65c85a74:	0f 84 b6 03 00 00    	je     65c85e30 <__decode_value+0xbe0>
65c85a7a:	d9 ee                	fldz
65c85a7c:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85a83:	00 00 00 
65c85a86:	89 54 24 18          	mov    %edx,0x18(%esp)
65c85a8a:	c7 44 24 1c 00 00 00 	movl   $0x0,0x1c(%esp)
65c85a91:	00 
65c85a92:	df 6c 24 18          	fildll 0x18(%esp)
65c85a96:	89 7c 24 08          	mov    %edi,0x8(%esp)
65c85a9a:	de c1                	faddp  %st,%st(1)
65c85a9c:	d8 0d 24 f3 c8 65    	fmuls  0x65c8f324
65c85aa2:	dd 1c 24             	fstpl  (%esp)
65c85aa5:	e8 86 66 00 00       	call   65c8c130 <_ldexp>
65c85aaa:	80 7c 24 14 00       	cmpb   $0x0,0x14(%esp)
65c85aaf:	74 02                	je     65c85ab3 <__decode_value+0x863>
65c85ab1:	d9 e0                	fchs
65c85ab3:	dd 1c 24             	fstpl  (%esp)
65c85ab6:	e8 f5 56 00 00       	call   65c8b1b0 <_rb_float_new_in_heap>
65c85abb:	89 c3                	mov    %eax,%ebx
65c85abd:	e9 cd f7 ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c85ac2:	8b 44 24 60          	mov    0x60(%esp),%eax
65c85ac6:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c85aca:	89 04 24             	mov    %eax,(%esp)
65c85acd:	e8 de 04 00 00       	call   65c85fb0 <__decode_node>
65c85ad2:	89 c3                	mov    %eax,%ebx
65c85ad4:	e9 b6 f7 ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c85ad9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c85ae0:	80 cc 20             	or     $0x20,%ah
65c85ae3:	e9 aa f9 ff ff       	jmp    65c85492 <__decode_value+0x242>
65c85ae8:	90                   	nop
65c85ae9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c85af0:	31 db                	xor    %ebx,%ebx
65c85af2:	e9 98 f7 ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c85af7:	89 f6                	mov    %esi,%esi
65c85af9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c85b00:	8b 7c 24 3c          	mov    0x3c(%esp),%edi
65c85b04:	e9 d8 fb ff ff       	jmp    65c856e1 <__decode_value+0x491>
65c85b09:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c85b10:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
65c85b14:	85 db                	test   %ebx,%ebx
65c85b16:	0f 84 06 f8 ff ff    	je     65c85322 <__decode_value+0xd2>
65c85b1c:	83 c3 01             	add    $0x1,%ebx
65c85b1f:	89 1c 24             	mov    %ebx,(%esp)
65c85b22:	e8 59 55 00 00       	call   65c8b080 <_ruby_xmalloc>
65c85b27:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85b2b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85b32:	00 
65c85b33:	89 c6                	mov    %eax,%esi
65c85b35:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c85b39:	89 04 24             	mov    %eax,(%esp)
65c85b3c:	e8 ff ed ff ff       	call   65c84940 <_mstream_read>
65c85b41:	39 c3                	cmp    %eax,%ebx
65c85b43:	0f 85 cf f7 ff ff    	jne    65c85318 <__decode_value+0xc8>
65c85b49:	89 34 24             	mov    %esi,(%esp)
65c85b4c:	e8 a7 66 00 00       	call   65c8c1f8 <_strlen>
65c85b51:	8b 15 20 30 c9 65    	mov    0x65c93020,%edx
65c85b57:	89 44 24 04          	mov    %eax,0x4(%esp)
65c85b5b:	89 34 24             	mov    %esi,(%esp)
65c85b5e:	89 54 24 08          	mov    %edx,0x8(%esp)
65c85b62:	e8 e9 55 00 00       	call   65c8b150 <_rb_intern3>
65c85b67:	89 04 24             	mov    %eax,(%esp)
65c85b6a:	e8 01 56 00 00       	call   65c8b170 <_rb_id2sym>
65c85b6f:	89 c3                	mov    %eax,%ebx
65c85b71:	e9 f8 fb ff ff       	jmp    65c8576e <__decode_value+0x51e>
65c85b76:	8d 76 00             	lea    0x0(%esi),%esi
65c85b79:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c85b80:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
65c85b84:	85 db                	test   %ebx,%ebx
65c85b86:	0f 84 eb 03 00 00    	je     65c85f77 <__decode_value+0xd27>
65c85b8c:	83 c3 01             	add    $0x1,%ebx
65c85b8f:	89 1c 24             	mov    %ebx,(%esp)
65c85b92:	e8 e9 54 00 00       	call   65c8b080 <_ruby_xmalloc>
65c85b97:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85b9b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85ba2:	00 
65c85ba3:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c85ba7:	89 04 24             	mov    %eax,(%esp)
65c85baa:	89 44 24 20          	mov    %eax,0x20(%esp)
65c85bae:	e8 8d ed ff ff       	call   65c84940 <_mstream_read>
65c85bb3:	39 c3                	cmp    %eax,%ebx
65c85bb5:	0f 84 e7 f9 ff ff    	je     65c855a2 <__decode_value+0x352>
65c85bbb:	e9 d0 f9 ff ff       	jmp    65c85590 <__decode_value+0x340>
65c85bc0:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
65c85bc4:	85 db                	test   %ebx,%ebx
65c85bc6:	0f 84 67 03 00 00    	je     65c85f33 <__decode_value+0xce3>
65c85bcc:	83 c3 01             	add    $0x1,%ebx
65c85bcf:	89 1c 24             	mov    %ebx,(%esp)
65c85bd2:	e8 a9 54 00 00       	call   65c8b080 <_ruby_xmalloc>
65c85bd7:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85bdb:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85be2:	00 
65c85be3:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c85be7:	89 04 24             	mov    %eax,(%esp)
65c85bea:	89 44 24 24          	mov    %eax,0x24(%esp)
65c85bee:	e8 4d ed ff ff       	call   65c84940 <_mstream_read>
65c85bf3:	39 c3                	cmp    %eax,%ebx
65c85bf5:	0f 84 e7 fb ff ff    	je     65c857e2 <__decode_value+0x592>
65c85bfb:	e9 d0 fb ff ff       	jmp    65c857d0 <__decode_value+0x580>
65c85c00:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
65c85c04:	e9 86 f6 ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c85c09:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c85c10:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c85c14:	89 44 24 18          	mov    %eax,0x18(%esp)
65c85c18:	25 00 20 00 00       	and    $0x2000,%eax
65c85c1d:	89 44 24 14          	mov    %eax,0x14(%esp)
65c85c21:	e9 f9 fc ff ff       	jmp    65c8591f <__decode_value+0x6cf>
65c85c26:	8d 76 00             	lea    0x0(%esi),%esi
65c85c29:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c85c30:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
65c85c34:	85 db                	test   %ebx,%ebx
65c85c36:	0f 84 29 03 00 00    	je     65c85f65 <__decode_value+0xd15>
65c85c3c:	8d 73 01             	lea    0x1(%ebx),%esi
65c85c3f:	89 34 24             	mov    %esi,(%esp)
65c85c42:	e8 39 54 00 00       	call   65c8b080 <_ruby_xmalloc>
65c85c47:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85c4b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85c52:	00 
65c85c53:	89 74 24 04          	mov    %esi,0x4(%esp)
65c85c57:	89 04 24             	mov    %eax,(%esp)
65c85c5a:	89 44 24 14          	mov    %eax,0x14(%esp)
65c85c5e:	e8 dd ec ff ff       	call   65c84940 <_mstream_read>
65c85c63:	39 c6                	cmp    %eax,%esi
65c85c65:	8b 54 24 14          	mov    0x14(%esp),%edx
65c85c69:	0f 85 81 02 00 00    	jne    65c85ef0 <__decode_value+0xca0>
65c85c6f:	bf 09 f2 c8 65       	mov    $0x65c8f209,%edi
65c85c74:	b9 09 00 00 00       	mov    $0x9,%ecx
65c85c79:	89 d6                	mov    %edx,%esi
65c85c7b:	f3 a6                	repz cmpsb %es:(%edi),%ds:(%esi)
65c85c7d:	0f 85 40 fc ff ff    	jne    65c858c3 <__decode_value+0x673>
65c85c83:	e8 70 54 00 00       	call   65c8b0f8 <_rb_sourcefile>
65c85c88:	89 04 24             	mov    %eax,(%esp)
65c85c8b:	89 c3                	mov    %eax,%ebx
65c85c8d:	e8 66 65 00 00       	call   65c8c1f8 <_strlen>
65c85c92:	8b 15 20 30 c9 65    	mov    0x65c93020,%edx
65c85c98:	89 1c 24             	mov    %ebx,(%esp)
65c85c9b:	89 44 24 04          	mov    %eax,0x4(%esp)
65c85c9f:	89 54 24 08          	mov    %edx,0x8(%esp)
65c85ca3:	e8 20 55 00 00       	call   65c8b1c8 <_rb_enc_str_new>
65c85ca8:	89 c3                	mov    %eax,%ebx
65c85caa:	e9 e0 f5 ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c85caf:	90                   	nop
65c85cb0:	8b 7c 24 3c          	mov    0x3c(%esp),%edi
65c85cb4:	e9 63 fd ff ff       	jmp    65c85a1c <__decode_value+0x7cc>
65c85cb9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c85cc0:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c85cc4:	8b 4c 24 18          	mov    0x18(%esp),%ecx
65c85cc8:	89 04 b9             	mov    %eax,(%ecx,%edi,4)
65c85ccb:	83 c7 01             	add    $0x1,%edi
65c85cce:	3b 7c 24 14          	cmp    0x14(%esp),%edi
65c85cd2:	0f 85 18 f8 ff ff    	jne    65c854f0 <__decode_value+0x2a0>
65c85cd8:	e9 b2 f5 ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c85cdd:	8d 76 00             	lea    0x0(%esi),%esi
65c85ce0:	bb 02 00 00 00       	mov    $0x2,%ebx
65c85ce5:	8b 44 24 20          	mov    0x20(%esp),%eax
65c85ce9:	89 04 24             	mov    %eax,(%esp)
65c85cec:	e8 97 53 00 00       	call   65c8b088 <_ruby_xfree>
65c85cf1:	e9 99 f5 ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c85cf6:	8d 76 00             	lea    0x0(%esi),%esi
65c85cf9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c85d00:	f7 44 24 18 00 40 00 	testl  $0x4000,0x18(%esp)
65c85d07:	00 
65c85d08:	0f 84 42 01 00 00    	je     65c85e50 <__decode_value+0xc00>
65c85d0e:	83 c8 30             	or     $0x30,%eax
65c85d11:	e9 7c fc ff ff       	jmp    65c85992 <__decode_value+0x742>
65c85d16:	8d 76 00             	lea    0x0(%esi),%esi
65c85d19:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c85d20:	bb 02 00 00 00       	mov    $0x2,%ebx
65c85d25:	e9 44 fa ff ff       	jmp    65c8576e <__decode_value+0x51e>
65c85d2a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c85d30:	bb 02 00 00 00       	mov    $0x2,%ebx
65c85d35:	e9 3c fb ff ff       	jmp    65c85876 <__decode_value+0x626>
65c85d3a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c85d40:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
65c85d44:	85 db                	test   %ebx,%ebx
65c85d46:	0f 84 fe 01 00 00    	je     65c85f4a <__decode_value+0xcfa>
65c85d4c:	83 c3 01             	add    $0x1,%ebx
65c85d4f:	89 1c 24             	mov    %ebx,(%esp)
65c85d52:	e8 29 53 00 00       	call   65c8b080 <_ruby_xmalloc>
65c85d57:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85d5b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85d62:	00 
65c85d63:	89 c6                	mov    %eax,%esi
65c85d65:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c85d69:	89 04 24             	mov    %eax,(%esp)
65c85d6c:	e8 cf eb ff ff       	call   65c84940 <_mstream_read>
65c85d71:	39 c3                	cmp    %eax,%ebx
65c85d73:	0f 84 99 f9 ff ff    	je     65c85712 <__decode_value+0x4c2>
65c85d79:	e9 88 f9 ff ff       	jmp    65c85706 <__decode_value+0x4b6>
65c85d7e:	66 90                	xchg   %ax,%ax
65c85d80:	8b 74 24 3c          	mov    0x3c(%esp),%esi
65c85d84:	e9 4a f8 ff ff       	jmp    65c855d3 <__decode_value+0x383>
65c85d89:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c85d90:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c85d94:	e9 ea fb ff ff       	jmp    65c85983 <__decode_value+0x733>
65c85d99:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c85da0:	8b 54 24 3c          	mov    0x3c(%esp),%edx
65c85da4:	85 d2                	test   %edx,%edx
65c85da6:	0f 84 c2 01 00 00    	je     65c85f6e <__decode_value+0xd1e>
65c85dac:	8d 7a 01             	lea    0x1(%edx),%edi
65c85daf:	89 54 24 20          	mov    %edx,0x20(%esp)
65c85db3:	89 3c 24             	mov    %edi,(%esp)
65c85db6:	e8 c5 52 00 00       	call   65c8b080 <_ruby_xmalloc>
65c85dbb:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c85dbf:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85dc6:	00 
65c85dc7:	89 c3                	mov    %eax,%ebx
65c85dc9:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c85dcd:	89 04 24             	mov    %eax,(%esp)
65c85dd0:	e8 6b eb ff ff       	call   65c84940 <_mstream_read>
65c85dd5:	39 c7                	cmp    %eax,%edi
65c85dd7:	8b 54 24 20          	mov    0x20(%esp),%edx
65c85ddb:	0f 85 20 01 00 00    	jne    65c85f01 <__decode_value+0xcb1>
65c85de1:	89 d7                	mov    %edx,%edi
65c85de3:	e9 6a fb ff ff       	jmp    65c85952 <__decode_value+0x702>
65c85de8:	90                   	nop
65c85de9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c85df0:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c85df4:	83 f8 03             	cmp    $0x3,%eax
65c85df7:	89 44 24 14          	mov    %eax,0x14(%esp)
65c85dfb:	0f 86 28 01 00 00    	jbe    65c85f29 <__decode_value+0xcd9>
65c85e01:	89 43 08             	mov    %eax,0x8(%ebx)
65c85e04:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c85e0b:	00 
65c85e0c:	89 04 24             	mov    %eax,(%esp)
65c85e0f:	e8 64 52 00 00       	call   65c8b078 <_ruby_xmalloc2>
65c85e14:	89 43 0c             	mov    %eax,0xc(%ebx)
65c85e17:	89 44 24 18          	mov    %eax,0x18(%esp)
65c85e1b:	e9 ce f6 ff ff       	jmp    65c854ee <__decode_value+0x29e>
65c85e20:	8b 54 24 3c          	mov    0x3c(%esp),%edx
65c85e24:	e9 24 fc ff ff       	jmp    65c85a4d <__decode_value+0x7fd>
65c85e29:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c85e30:	8b 4c 24 3c          	mov    0x3c(%esp),%ecx
65c85e34:	31 db                	xor    %ebx,%ebx
65c85e36:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
65c85e3a:	89 4c 24 18          	mov    %ecx,0x18(%esp)
65c85e3e:	df 6c 24 18          	fildll 0x18(%esp)
65c85e42:	d8 0d 24 f3 c8 65    	fmuls  0x65c8f324
65c85e48:	e9 39 fc ff ff       	jmp    65c85a86 <__decode_value+0x836>
65c85e4d:	8d 76 00             	lea    0x0(%esi),%esi
65c85e50:	f7 44 24 18 00 80 00 	testl  $0x8000,0x18(%esp)
65c85e57:	00 
65c85e58:	0f 84 b6 00 00 00    	je     65c85f14 <__decode_value+0xcc4>
65c85e5e:	83 c8 40             	or     $0x40,%eax
65c85e61:	e9 2c fb ff ff       	jmp    65c85992 <__decode_value+0x742>
65c85e66:	8d 76 00             	lea    0x0(%esi),%esi
65c85e69:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c85e70:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c85e74:	85 c0                	test   %eax,%eax
65c85e76:	89 44 24 18          	mov    %eax,0x18(%esp)
65c85e7a:	0f 84 f6 f9 ff ff    	je     65c85876 <__decode_value+0x626>
65c85e80:	8b 7c 24 60          	mov    0x60(%esp),%edi
65c85e84:	31 f6                	xor    %esi,%esi
65c85e86:	89 5c 24 14          	mov    %ebx,0x14(%esp)
65c85e8a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c85e90:	89 2c 24             	mov    %ebp,(%esp)
65c85e93:	e8 d8 f2 ff ff       	call   65c85170 <__decode_id>
65c85e98:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c85e9c:	89 3c 24             	mov    %edi,(%esp)
65c85e9f:	89 c3                	mov    %eax,%ebx
65c85ea1:	e8 aa f3 ff ff       	call   65c85250 <__decode_value>
65c85ea6:	a8 03                	test   $0x3,%al
65c85ea8:	75 1a                	jne    65c85ec4 <__decode_value+0xc74>
65c85eaa:	85 c0                	test   %eax,%eax
65c85eac:	74 16                	je     65c85ec4 <__decode_value+0xc74>
65c85eae:	89 44 24 04          	mov    %eax,0x4(%esp)
65c85eb2:	8b 17                	mov    (%edi),%edx
65c85eb4:	89 44 24 20          	mov    %eax,0x20(%esp)
65c85eb8:	89 14 24             	mov    %edx,(%esp)
65c85ebb:	e8 a0 53 00 00       	call   65c8b260 <_rb_ast_add_mark_object>
65c85ec0:	8b 44 24 20          	mov    0x20(%esp),%eax
65c85ec4:	89 44 24 08          	mov    %eax,0x8(%esp)
65c85ec8:	8b 44 24 14          	mov    0x14(%esp),%eax
65c85ecc:	83 c6 01             	add    $0x1,%esi
65c85ecf:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c85ed3:	89 04 24             	mov    %eax,(%esp)
65c85ed6:	e8 5d 52 00 00       	call   65c8b138 <_rb_ivar_set>
65c85edb:	3b 74 24 18          	cmp    0x18(%esp),%esi
65c85edf:	75 af                	jne    65c85e90 <__decode_value+0xc40>
65c85ee1:	8b 5c 24 14          	mov    0x14(%esp),%ebx
65c85ee5:	e9 8c f9 ff ff       	jmp    65c85876 <__decode_value+0x626>
65c85eea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c85ef0:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85ef7:	00 00 00 
65c85efa:	31 d2                	xor    %edx,%edx
65c85efc:	e9 c2 f9 ff ff       	jmp    65c858c3 <__decode_value+0x673>
65c85f01:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85f08:	00 00 00 
65c85f0b:	89 d7                	mov    %edx,%edi
65c85f0d:	31 db                	xor    %ebx,%ebx
65c85f0f:	e9 3e fa ff ff       	jmp    65c85952 <__decode_value+0x702>
65c85f14:	89 c2                	mov    %eax,%edx
65c85f16:	83 ca 10             	or     $0x10,%edx
65c85f19:	f7 44 24 18 00 00 01 	testl  $0x10000,0x18(%esp)
65c85f20:	00 
65c85f21:	0f 45 c2             	cmovne %edx,%eax
65c85f24:	e9 69 fa ff ff       	jmp    65c85992 <__decode_value+0x742>
65c85f29:	89 c2                	mov    %eax,%edx
65c85f2b:	c1 e2 0f             	shl    $0xf,%edx
65c85f2e:	e9 9a f5 ff ff       	jmp    65c854cd <__decode_value+0x27d>
65c85f33:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%esp)
65c85f3a:	00 
65c85f3b:	e9 a2 f8 ff ff       	jmp    65c857e2 <__decode_value+0x592>
65c85f40:	bb 02 00 00 00       	mov    $0x2,%ebx
65c85f45:	e9 45 f3 ff ff       	jmp    65c8528f <__decode_value+0x3f>
65c85f4a:	31 f6                	xor    %esi,%esi
65c85f4c:	e9 c1 f7 ff ff       	jmp    65c85712 <__decode_value+0x4c2>
65c85f51:	8b 44 24 24          	mov    0x24(%esp),%eax
65c85f55:	c7 04 24 e0 f1 c8 65 	movl   $0x65c8f1e0,(%esp)
65c85f5c:	89 44 24 04          	mov    %eax,0x4(%esp)
65c85f60:	e8 53 52 00 00       	call   65c8b1b8 <_rb_fatal>
65c85f65:	31 db                	xor    %ebx,%ebx
65c85f67:	31 d2                	xor    %edx,%edx
65c85f69:	e9 55 f9 ff ff       	jmp    65c858c3 <__decode_value+0x673>
65c85f6e:	31 ff                	xor    %edi,%edi
65c85f70:	31 db                	xor    %ebx,%ebx
65c85f72:	e9 db f9 ff ff       	jmp    65c85952 <__decode_value+0x702>
65c85f77:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
65c85f7e:	00 
65c85f7f:	e9 1e f6 ff ff       	jmp    65c855a2 <__decode_value+0x352>
65c85f84:	89 74 24 04          	mov    %esi,0x4(%esp)
65c85f88:	c7 04 24 e0 f1 c8 65 	movl   $0x65c8f1e0,(%esp)
65c85f8f:	e8 24 52 00 00       	call   65c8b1b8 <_rb_fatal>
65c85f94:	8b 44 24 20          	mov    0x20(%esp),%eax
65c85f98:	c7 04 24 e0 f1 c8 65 	movl   $0x65c8f1e0,(%esp)
65c85f9f:	89 44 24 04          	mov    %eax,0x4(%esp)
65c85fa3:	e8 10 52 00 00       	call   65c8b1b8 <_rb_fatal>
65c85fa8:	90                   	nop
65c85fa9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

65c85fb0 <__decode_node>:
65c85fb0:	55                   	push   %ebp
65c85fb1:	57                   	push   %edi
65c85fb2:	56                   	push   %esi
65c85fb3:	53                   	push   %ebx
65c85fb4:	83 ec 4c             	sub    $0x4c,%esp
65c85fb7:	8b 44 24 64          	mov    0x64(%esp),%eax
65c85fbb:	8d 74 24 3c          	lea    0x3c(%esp),%esi
65c85fbf:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c85fc6:	00 
65c85fc7:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c85fce:	00 
65c85fcf:	89 34 24             	mov    %esi,(%esp)
65c85fd2:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c85fd6:	e8 65 e9 ff ff       	call   65c84940 <_mstream_read>
65c85fdb:	83 f8 04             	cmp    $0x4,%eax
65c85fde:	74 30                	je     65c86010 <__decode_node+0x60>
65c85fe0:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c85fe7:	00 00 00 
65c85fea:	b8 01 00 00 00       	mov    $0x1,%eax
65c85fef:	8b 04 85 c0 d0 c8 65 	mov    0x65c8d0c0(,%eax,4),%eax
65c85ff6:	c7 04 24 84 f2 c8 65 	movl   $0x65c8f284,(%esp)
65c85ffd:	89 44 24 04          	mov    %eax,0x4(%esp)
65c86001:	e8 b2 51 00 00       	call   65c8b1b8 <_rb_fatal>
65c86006:	8d 76 00             	lea    0x0(%esi),%esi
65c86009:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c86010:	8b 7c 24 3c          	mov    0x3c(%esp),%edi
65c86014:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c86019:	bb 01 00 00 00       	mov    $0x1,%ebx
65c8601e:	83 ff 01             	cmp    $0x1,%edi
65c86021:	75 0e                	jne    65c86031 <__decode_node+0x81>
65c86023:	85 c0                	test   %eax,%eax
65c86025:	75 c8                	jne    65c85fef <__decode_node+0x3f>
65c86027:	83 c4 4c             	add    $0x4c,%esp
65c8602a:	89 d8                	mov    %ebx,%eax
65c8602c:	5b                   	pop    %ebx
65c8602d:	5e                   	pop    %esi
65c8602e:	5f                   	pop    %edi
65c8602f:	5d                   	pop    %ebp
65c86030:	c3                   	ret
65c86031:	83 ff ff             	cmp    $0xffffffff,%edi
65c86034:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
65c86039:	74 e8                	je     65c86023 <__decode_node+0x73>
65c8603b:	31 db                	xor    %ebx,%ebx
65c8603d:	85 ff                	test   %edi,%edi
65c8603f:	74 e2                	je     65c86023 <__decode_node+0x73>
65c86041:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86045:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8604c:	00 
65c8604d:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c86054:	00 
65c86055:	89 34 24             	mov    %esi,(%esp)
65c86058:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c8605c:	e8 df e8 ff ff       	call   65c84940 <_mstream_read>
65c86061:	83 f8 04             	cmp    $0x4,%eax
65c86064:	0f 84 a6 01 00 00    	je     65c86210 <__decode_node+0x260>
65c8606a:	8b 44 24 60          	mov    0x60(%esp),%eax
65c8606e:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c86075:	00 
65c86076:	31 ed                	xor    %ebp,%ebp
65c86078:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c8607f:	00 00 00 
65c86082:	8b 00                	mov    (%eax),%eax
65c86084:	89 04 24             	mov    %eax,(%esp)
65c86087:	e8 ac 51 00 00       	call   65c8b238 <_rb_ast_newnode>
65c8608c:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
65c86093:	00 
65c86094:	89 04 24             	mov    %eax,(%esp)
65c86097:	89 c3                	mov    %eax,%ebx
65c86099:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c860a0:	00 
65c860a1:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c860a8:	00 
65c860a9:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c860b0:	00 
65c860b1:	e8 72 50 00 00       	call   65c8b128 <_rb_node_init>
65c860b6:	a1 14 f3 c8 65       	mov    0x65c8f314,%eax
65c860bb:	8b 54 24 60          	mov    0x60(%esp),%edx
65c860bf:	89 43 10             	mov    %eax,0x10(%ebx)
65c860c2:	a1 18 f3 c8 65       	mov    0x65c8f318,%eax
65c860c7:	89 43 14             	mov    %eax,0x14(%ebx)
65c860ca:	a1 1c f3 c8 65       	mov    0x65c8f31c,%eax
65c860cf:	89 43 18             	mov    %eax,0x18(%ebx)
65c860d2:	a1 20 f3 c8 65       	mov    0x65c8f320,%eax
65c860d7:	89 43 1c             	mov    %eax,0x1c(%ebx)
65c860da:	8b 44 24 60          	mov    0x60(%esp),%eax
65c860de:	8b 40 04             	mov    0x4(%eax),%eax
65c860e1:	8d 48 01             	lea    0x1(%eax),%ecx
65c860e4:	89 4a 04             	mov    %ecx,0x4(%edx)
65c860e7:	89 43 20             	mov    %eax,0x20(%ebx)
65c860ea:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
65c860f0:	89 f8                	mov    %edi,%eax
65c860f2:	83 e0 0f             	and    $0xf,%eax
65c860f5:	83 f8 02             	cmp    $0x2,%eax
65c860f8:	0f 84 72 06 00 00    	je     65c86770 <__decode_node+0x7c0>
65c860fe:	0f 86 3c 06 00 00    	jbe    65c86740 <__decode_node+0x790>
65c86104:	83 f8 03             	cmp    $0x3,%eax
65c86107:	0f 84 56 07 00 00    	je     65c86863 <__decode_node+0x8b3>
65c8610d:	83 f8 05             	cmp    $0x5,%eax
65c86110:	0f 85 69 06 00 00    	jne    65c8677f <__decode_node+0x7cf>
65c86116:	8b 44 24 64          	mov    0x64(%esp),%eax
65c8611a:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c86121:	00 
65c86122:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c86129:	00 
65c8612a:	89 34 24             	mov    %esi,(%esp)
65c8612d:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c86131:	e8 0a e8 ff ff       	call   65c84940 <_mstream_read>
65c86136:	83 f8 04             	cmp    $0x4,%eax
65c86139:	0f 84 3d 08 00 00    	je     65c8697c <__decode_node+0x9cc>
65c8613f:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c86146:	00 00 00 
65c86149:	b8 01 00 00 00       	mov    $0x1,%eax
65c8614e:	c7 43 04 00 00 00 00 	movl   $0x0,0x4(%ebx)
65c86155:	85 c0                	test   %eax,%eax
65c86157:	0f 85 92 fe ff ff    	jne    65c85fef <__decode_node+0x3f>
65c8615d:	89 f8                	mov    %edi,%eax
65c8615f:	25 f0 00 00 00       	and    $0xf0,%eax
65c86164:	83 f8 20             	cmp    $0x20,%eax
65c86167:	0f 84 93 06 00 00    	je     65c86800 <__decode_node+0x850>
65c8616d:	0f 86 5d 06 00 00    	jbe    65c867d0 <__decode_node+0x820>
65c86173:	83 f8 30             	cmp    $0x30,%eax
65c86176:	0f 84 a4 06 00 00    	je     65c86820 <__decode_node+0x870>
65c8617c:	83 f8 40             	cmp    $0x40,%eax
65c8617f:	75 45                	jne    65c861c6 <__decode_node+0x216>
65c86181:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86185:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8618c:	00 
65c8618d:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c86194:	00 
65c86195:	89 34 24             	mov    %esi,(%esp)
65c86198:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c8619c:	e8 9f e7 ff ff       	call   65c84940 <_mstream_read>
65c861a1:	83 f8 04             	cmp    $0x4,%eax
65c861a4:	0f 84 47 08 00 00    	je     65c869f1 <__decode_node+0xa41>
65c861aa:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c861b1:	00 00 00 
65c861b4:	b8 01 00 00 00       	mov    $0x1,%eax
65c861b9:	31 c9                	xor    %ecx,%ecx
65c861bb:	89 4b 08             	mov    %ecx,0x8(%ebx)
65c861be:	85 c0                	test   %eax,%eax
65c861c0:	0f 85 29 fe ff ff    	jne    65c85fef <__decode_node+0x3f>
65c861c6:	81 e7 00 0f 00 00    	and    $0xf00,%edi
65c861cc:	81 ff 00 03 00 00    	cmp    $0x300,%edi
65c861d2:	0f 84 78 03 00 00    	je     65c86550 <__decode_node+0x5a0>
65c861d8:	0f 87 b2 05 00 00    	ja     65c86790 <__decode_node+0x7e0>
65c861de:	81 ff 00 01 00 00    	cmp    $0x100,%edi
65c861e4:	0f 84 c6 06 00 00    	je     65c868b0 <__decode_node+0x900>
65c861ea:	81 ff 00 02 00 00    	cmp    $0x200,%edi
65c861f0:	0f 85 31 fe ff ff    	jne    65c86027 <__decode_node+0x77>
65c861f6:	8b 44 24 64          	mov    0x64(%esp),%eax
65c861fa:	89 04 24             	mov    %eax,(%esp)
65c861fd:	e8 6e ef ff ff       	call   65c85170 <__decode_id>
65c86202:	89 43 0c             	mov    %eax,0xc(%ebx)
65c86205:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c8620a:	e9 14 fe ff ff       	jmp    65c86023 <__decode_node+0x73>
65c8620f:	90                   	nop
65c86210:	8b 54 24 3c          	mov    0x3c(%esp),%edx
65c86214:	89 d0                	mov    %edx,%eax
65c86216:	89 54 24 24          	mov    %edx,0x24(%esp)
65c8621a:	c1 e8 08             	shr    $0x8,%eax
65c8621d:	83 e0 7f             	and    $0x7f,%eax
65c86220:	89 c5                	mov    %eax,%ebp
65c86222:	89 44 24 04          	mov    %eax,0x4(%esp)
65c86226:	8b 44 24 60          	mov    0x60(%esp),%eax
65c8622a:	8b 00                	mov    (%eax),%eax
65c8622c:	89 04 24             	mov    %eax,(%esp)
65c8622f:	e8 04 50 00 00       	call   65c8b238 <_rb_ast_newnode>
65c86234:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
65c8623b:	00 
65c8623c:	89 04 24             	mov    %eax,(%esp)
65c8623f:	89 c3                	mov    %eax,%ebx
65c86241:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c86248:	00 
65c86249:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c86250:	00 
65c86251:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c86255:	e8 ce 4e 00 00       	call   65c8b128 <_rb_node_init>
65c8625a:	a1 14 f3 c8 65       	mov    0x65c8f314,%eax
65c8625f:	8b 54 24 60          	mov    0x60(%esp),%edx
65c86263:	83 fd 65             	cmp    $0x65,%ebp
65c86266:	89 43 10             	mov    %eax,0x10(%ebx)
65c86269:	a1 18 f3 c8 65       	mov    0x65c8f318,%eax
65c8626e:	89 43 14             	mov    %eax,0x14(%ebx)
65c86271:	a1 1c f3 c8 65       	mov    0x65c8f31c,%eax
65c86276:	89 43 18             	mov    %eax,0x18(%ebx)
65c86279:	a1 20 f3 c8 65       	mov    0x65c8f320,%eax
65c8627e:	89 43 1c             	mov    %eax,0x1c(%ebx)
65c86281:	8b 44 24 60          	mov    0x60(%esp),%eax
65c86285:	8b 40 04             	mov    0x4(%eax),%eax
65c86288:	8d 48 01             	lea    0x1(%eax),%ecx
65c8628b:	89 4a 04             	mov    %ecx,0x4(%edx)
65c8628e:	8b 54 24 24          	mov    0x24(%esp),%edx
65c86292:	89 43 20             	mov    %eax,0x20(%ebx)
65c86295:	89 13                	mov    %edx,(%ebx)
65c86297:	0f 84 b6 03 00 00    	je     65c86653 <__decode_node+0x6a3>
65c8629d:	83 fd 67             	cmp    $0x67,%ebp
65c862a0:	0f 84 ea 02 00 00    	je     65c86590 <__decode_node+0x5e0>
65c862a6:	83 fd 44             	cmp    $0x44,%ebp
65c862a9:	0f 85 41 fe ff ff    	jne    65c860f0 <__decode_node+0x140>
65c862af:	c7 04 24 30 00 00 00 	movl   $0x30,(%esp)
65c862b6:	e8 c5 4d 00 00       	call   65c8b080 <_ruby_xmalloc>
65c862bb:	89 c5                	mov    %eax,%ebp
65c862bd:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
65c862c4:	00 
65c862c5:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c862cc:	00 
65c862cd:	8d 7d 04             	lea    0x4(%ebp),%edi
65c862d0:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c862d7:	00 
65c862d8:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c862df:	00 
65c862e0:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
65c862e7:	e8 7c 4e 00 00       	call   65c8b168 <_rb_imemo_new>
65c862ec:	83 e7 fc             	and    $0xfffffffc,%edi
65c862ef:	89 44 24 34          	mov    %eax,0x34(%esp)
65c862f3:	89 e9                	mov    %ebp,%ecx
65c862f5:	8b 44 24 34          	mov    0x34(%esp),%eax
65c862f9:	29 f9                	sub    %edi,%ecx
65c862fb:	83 c1 30             	add    $0x30,%ecx
65c862fe:	c1 e9 02             	shr    $0x2,%ecx
65c86301:	89 68 08             	mov    %ebp,0x8(%eax)
65c86304:	31 c0                	xor    %eax,%eax
65c86306:	c7 45 00 00 00 00 00 	movl   $0x0,0x0(%ebp)
65c8630d:	c7 45 2c 00 00 00 00 	movl   $0x0,0x2c(%ebp)
65c86314:	f3 ab                	rep stos %eax,%es:(%edi)
65c86316:	89 6b 0c             	mov    %ebp,0xc(%ebx)
65c86319:	8b 44 24 64          	mov    0x64(%esp),%eax
65c8631d:	89 44 24 04          	mov    %eax,0x4(%esp)
65c86321:	8b 44 24 60          	mov    0x60(%esp),%eax
65c86325:	89 04 24             	mov    %eax,(%esp)
65c86328:	e8 83 fc ff ff       	call   65c85fb0 <__decode_node>
65c8632d:	89 45 00             	mov    %eax,0x0(%ebp)
65c86330:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86334:	89 44 24 04          	mov    %eax,0x4(%esp)
65c86338:	8b 44 24 60          	mov    0x60(%esp),%eax
65c8633c:	89 04 24             	mov    %eax,(%esp)
65c8633f:	e8 6c fc ff ff       	call   65c85fb0 <__decode_node>
65c86344:	89 45 04             	mov    %eax,0x4(%ebp)
65c86347:	8b 44 24 64          	mov    0x64(%esp),%eax
65c8634b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c86352:	00 
65c86353:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c8635a:	00 
65c8635b:	89 34 24             	mov    %esi,(%esp)
65c8635e:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c86362:	e8 d9 e5 ff ff       	call   65c84940 <_mstream_read>
65c86367:	83 f8 04             	cmp    $0x4,%eax
65c8636a:	0f 84 43 04 00 00    	je     65c867b3 <__decode_node+0x803>
65c86370:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c86377:	00 00 00 
65c8637a:	31 c0                	xor    %eax,%eax
65c8637c:	89 45 08             	mov    %eax,0x8(%ebp)
65c8637f:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86383:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8638a:	00 
65c8638b:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c86392:	00 
65c86393:	89 34 24             	mov    %esi,(%esp)
65c86396:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c8639a:	e8 a1 e5 ff ff       	call   65c84940 <_mstream_read>
65c8639f:	83 f8 04             	cmp    $0x4,%eax
65c863a2:	0f 84 18 04 00 00    	je     65c867c0 <__decode_node+0x810>
65c863a8:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c863af:	00 00 00 
65c863b2:	31 c0                	xor    %eax,%eax
65c863b4:	89 45 0c             	mov    %eax,0xc(%ebp)
65c863b7:	8b 44 24 64          	mov    0x64(%esp),%eax
65c863bb:	89 04 24             	mov    %eax,(%esp)
65c863be:	e8 ad ed ff ff       	call   65c85170 <__decode_id>
65c863c3:	89 45 10             	mov    %eax,0x10(%ebp)
65c863c6:	8b 44 24 64          	mov    0x64(%esp),%eax
65c863ca:	89 04 24             	mov    %eax,(%esp)
65c863cd:	e8 9e ed ff ff       	call   65c85170 <__decode_id>
65c863d2:	89 45 14             	mov    %eax,0x14(%ebp)
65c863d5:	8b 44 24 64          	mov    0x64(%esp),%eax
65c863d9:	89 04 24             	mov    %eax,(%esp)
65c863dc:	e8 8f ed ff ff       	call   65c85170 <__decode_id>
65c863e1:	89 45 18             	mov    %eax,0x18(%ebp)
65c863e4:	8b 44 24 64          	mov    0x64(%esp),%eax
65c863e8:	89 44 24 04          	mov    %eax,0x4(%esp)
65c863ec:	8b 44 24 60          	mov    0x60(%esp),%eax
65c863f0:	89 04 24             	mov    %eax,(%esp)
65c863f3:	e8 b8 fb ff ff       	call   65c85fb0 <__decode_node>
65c863f8:	89 45 1c             	mov    %eax,0x1c(%ebp)
65c863fb:	8b 44 24 64          	mov    0x64(%esp),%eax
65c863ff:	89 44 24 04          	mov    %eax,0x4(%esp)
65c86403:	8b 44 24 60          	mov    0x60(%esp),%eax
65c86407:	89 04 24             	mov    %eax,(%esp)
65c8640a:	e8 a1 fb ff ff       	call   65c85fb0 <__decode_node>
65c8640f:	89 45 20             	mov    %eax,0x20(%ebp)
65c86412:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86416:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8641a:	8b 44 24 60          	mov    0x60(%esp),%eax
65c8641e:	89 04 24             	mov    %eax,(%esp)
65c86421:	e8 8a fb ff ff       	call   65c85fb0 <__decode_node>
65c86426:	83 3d 48 36 c9 65 02 	cmpl   $0x2,0x65c93648
65c8642d:	89 45 24             	mov    %eax,0x24(%ebp)
65c86430:	0f 87 ea 02 00 00    	ja     65c86720 <__decode_node+0x770>
65c86436:	8b 44 24 64          	mov    0x64(%esp),%eax
65c8643a:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c86441:	00 
65c86442:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c86449:	00 
65c8644a:	89 34 24             	mov    %esi,(%esp)
65c8644d:	c6 44 24 3c 00       	movb   $0x0,0x3c(%esp)
65c86452:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c86456:	e8 e5 e4 ff ff       	call   65c84940 <_mstream_read>
65c8645b:	83 f8 01             	cmp    $0x1,%eax
65c8645e:	74 0a                	je     65c8646a <__decode_node+0x4ba>
65c86460:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c86467:	00 00 00 
65c8646a:	0f b6 45 28          	movzbl 0x28(%ebp),%eax
65c8646e:	0f b6 4c 24 3c       	movzbl 0x3c(%esp),%ecx
65c86473:	c6 44 24 3c 00       	movb   $0x0,0x3c(%esp)
65c86478:	83 e1 01             	and    $0x1,%ecx
65c8647b:	83 e0 fe             	and    $0xfffffffe,%eax
65c8647e:	09 c8                	or     %ecx,%eax
65c86480:	88 45 28             	mov    %al,0x28(%ebp)
65c86483:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86487:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8648e:	00 
65c8648f:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c86496:	00 
65c86497:	89 34 24             	mov    %esi,(%esp)
65c8649a:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c8649e:	e8 9d e4 ff ff       	call   65c84940 <_mstream_read>
65c864a3:	83 f8 01             	cmp    $0x1,%eax
65c864a6:	74 0a                	je     65c864b2 <__decode_node+0x502>
65c864a8:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c864af:	00 00 00 
65c864b2:	0f b6 44 24 3c       	movzbl 0x3c(%esp),%eax
65c864b7:	c6 44 24 3c 00       	movb   $0x0,0x3c(%esp)
65c864bc:	83 e0 01             	and    $0x1,%eax
65c864bf:	8d 0c 00             	lea    (%eax,%eax,1),%ecx
65c864c2:	0f b6 45 28          	movzbl 0x28(%ebp),%eax
65c864c6:	83 e0 fd             	and    $0xfffffffd,%eax
65c864c9:	09 c8                	or     %ecx,%eax
65c864cb:	88 45 28             	mov    %al,0x28(%ebp)
65c864ce:	8b 44 24 64          	mov    0x64(%esp),%eax
65c864d2:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c864d9:	00 
65c864da:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c864e1:	00 
65c864e2:	89 34 24             	mov    %esi,(%esp)
65c864e5:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c864e9:	e8 52 e4 ff ff       	call   65c84940 <_mstream_read>
65c864ee:	83 f8 01             	cmp    $0x1,%eax
65c864f1:	74 0a                	je     65c864fd <__decode_node+0x54d>
65c864f3:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c864fa:	00 00 00 
65c864fd:	0f b6 44 24 3c       	movzbl 0x3c(%esp),%eax
65c86502:	83 e0 01             	and    $0x1,%eax
65c86505:	8d 0c 85 00 00 00 00 	lea    0x0(,%eax,4),%ecx
65c8650c:	0f b6 45 28          	movzbl 0x28(%ebp),%eax
65c86510:	83 e0 fb             	and    $0xfffffffb,%eax
65c86513:	09 c8                	or     %ecx,%eax
65c86515:	88 45 28             	mov    %al,0x28(%ebp)
65c86518:	8b 44 24 34          	mov    0x34(%esp),%eax
65c8651c:	89 45 2c             	mov    %eax,0x2c(%ebp)
65c8651f:	8b 44 24 34          	mov    0x34(%esp),%eax
65c86523:	a8 03                	test   $0x3,%al
65c86525:	75 5a                	jne    65c86581 <__decode_node+0x5d1>
65c86527:	85 c0                	test   %eax,%eax
65c86529:	74 56                	je     65c86581 <__decode_node+0x5d1>
65c8652b:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8652f:	8b 44 24 60          	mov    0x60(%esp),%eax
65c86533:	8b 00                	mov    (%eax),%eax
65c86535:	89 04 24             	mov    %eax,(%esp)
65c86538:	e8 53 4c 00 00       	call   65c8b190 <_rb_gc_writebarrier>
65c8653d:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c86542:	e9 dc fa ff ff       	jmp    65c86023 <__decode_node+0x73>
65c86547:	89 f6                	mov    %esi,%esi
65c86549:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c86550:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86554:	89 44 24 04          	mov    %eax,0x4(%esp)
65c86558:	8b 44 24 60          	mov    0x60(%esp),%eax
65c8655c:	89 04 24             	mov    %eax,(%esp)
65c8655f:	e8 ec ec ff ff       	call   65c85250 <__decode_value>
65c86564:	a8 03                	test   $0x3,%al
65c86566:	89 43 0c             	mov    %eax,0xc(%ebx)
65c86569:	75 16                	jne    65c86581 <__decode_node+0x5d1>
65c8656b:	85 c0                	test   %eax,%eax
65c8656d:	74 12                	je     65c86581 <__decode_node+0x5d1>
65c8656f:	89 44 24 04          	mov    %eax,0x4(%esp)
65c86573:	8b 44 24 60          	mov    0x60(%esp),%eax
65c86577:	8b 00                	mov    (%eax),%eax
65c86579:	89 04 24             	mov    %eax,(%esp)
65c8657c:	e8 df 4c 00 00       	call   65c8b260 <_rb_ast_add_mark_object>
65c86581:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c86586:	e9 98 fa ff ff       	jmp    65c86023 <__decode_node+0x73>
65c8658b:	90                   	nop
65c8658c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c86590:	c7 44 24 04 0c 00 00 	movl   $0xc,0x4(%esp)
65c86597:	00 
65c86598:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
65c8659f:	e8 ec 4a 00 00       	call   65c8b090 <_ruby_xcalloc>
65c865a4:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
65c865ab:	00 
65c865ac:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c865b3:	00 
65c865b4:	89 c6                	mov    %eax,%esi
65c865b6:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c865bd:	00 
65c865be:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c865c5:	00 
65c865c6:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
65c865cd:	e8 96 4b 00 00       	call   65c8b168 <_rb_imemo_new>
65c865d2:	89 44 24 3c          	mov    %eax,0x3c(%esp)
65c865d6:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c865da:	89 70 08             	mov    %esi,0x8(%eax)
65c865dd:	8b 44 24 64          	mov    0x64(%esp),%eax
65c865e1:	89 44 24 04          	mov    %eax,0x4(%esp)
65c865e5:	8b 44 24 60          	mov    0x60(%esp),%eax
65c865e9:	89 04 24             	mov    %eax,(%esp)
65c865ec:	e8 bf f9 ff ff       	call   65c85fb0 <__decode_node>
65c865f1:	89 43 04             	mov    %eax,0x4(%ebx)
65c865f4:	8b 44 24 64          	mov    0x64(%esp),%eax
65c865f8:	89 73 0c             	mov    %esi,0xc(%ebx)
65c865fb:	89 44 24 04          	mov    %eax,0x4(%esp)
65c865ff:	8b 44 24 60          	mov    0x60(%esp),%eax
65c86603:	89 04 24             	mov    %eax,(%esp)
65c86606:	e8 a5 f9 ff ff       	call   65c85fb0 <__decode_node>
65c8660b:	89 06                	mov    %eax,(%esi)
65c8660d:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86611:	89 44 24 04          	mov    %eax,0x4(%esp)
65c86615:	8b 44 24 60          	mov    0x60(%esp),%eax
65c86619:	89 04 24             	mov    %eax,(%esp)
65c8661c:	e8 8f f9 ff ff       	call   65c85fb0 <__decode_node>
65c86621:	89 46 04             	mov    %eax,0x4(%esi)
65c86624:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86628:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8662c:	8b 44 24 60          	mov    0x60(%esp),%eax
65c86630:	89 04 24             	mov    %eax,(%esp)
65c86633:	e8 78 f9 ff ff       	call   65c85fb0 <__decode_node>
65c86638:	89 46 08             	mov    %eax,0x8(%esi)
65c8663b:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c8663f:	89 43 08             	mov    %eax,0x8(%ebx)
65c86642:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c86646:	a8 03                	test   $0x3,%al
65c86648:	0f 84 d9 fe ff ff    	je     65c86527 <__decode_node+0x577>
65c8664e:	e9 2e ff ff ff       	jmp    65c86581 <__decode_node+0x5d1>
65c86653:	c7 44 24 04 0c 00 00 	movl   $0xc,0x4(%esp)
65c8665a:	00 
65c8665b:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
65c86662:	e8 29 4a 00 00       	call   65c8b090 <_ruby_xcalloc>
65c86667:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
65c8666e:	00 
65c8666f:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c86676:	00 
65c86677:	89 c6                	mov    %eax,%esi
65c86679:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c86680:	00 
65c86681:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c86688:	00 
65c86689:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
65c86690:	e8 d3 4a 00 00       	call   65c8b168 <_rb_imemo_new>
65c86695:	89 44 24 38          	mov    %eax,0x38(%esp)
65c86699:	8b 44 24 38          	mov    0x38(%esp),%eax
65c8669d:	89 70 08             	mov    %esi,0x8(%eax)
65c866a0:	8b 44 24 64          	mov    0x64(%esp),%eax
65c866a4:	89 44 24 04          	mov    %eax,0x4(%esp)
65c866a8:	8b 44 24 60          	mov    0x60(%esp),%eax
65c866ac:	89 04 24             	mov    %eax,(%esp)
65c866af:	e8 fc f8 ff ff       	call   65c85fb0 <__decode_node>
65c866b4:	89 43 04             	mov    %eax,0x4(%ebx)
65c866b7:	8b 44 24 64          	mov    0x64(%esp),%eax
65c866bb:	89 73 0c             	mov    %esi,0xc(%ebx)
65c866be:	89 44 24 04          	mov    %eax,0x4(%esp)
65c866c2:	8b 44 24 60          	mov    0x60(%esp),%eax
65c866c6:	89 04 24             	mov    %eax,(%esp)
65c866c9:	e8 e2 f8 ff ff       	call   65c85fb0 <__decode_node>
65c866ce:	89 06                	mov    %eax,(%esi)
65c866d0:	8b 44 24 64          	mov    0x64(%esp),%eax
65c866d4:	89 44 24 04          	mov    %eax,0x4(%esp)
65c866d8:	8b 44 24 60          	mov    0x60(%esp),%eax
65c866dc:	89 04 24             	mov    %eax,(%esp)
65c866df:	e8 cc f8 ff ff       	call   65c85fb0 <__decode_node>
65c866e4:	89 46 04             	mov    %eax,0x4(%esi)
65c866e7:	8b 44 24 64          	mov    0x64(%esp),%eax
65c866eb:	89 44 24 04          	mov    %eax,0x4(%esp)
65c866ef:	8b 44 24 60          	mov    0x60(%esp),%eax
65c866f3:	89 04 24             	mov    %eax,(%esp)
65c866f6:	e8 b5 f8 ff ff       	call   65c85fb0 <__decode_node>
65c866fb:	89 46 08             	mov    %eax,0x8(%esi)
65c866fe:	8b 44 24 38          	mov    0x38(%esp),%eax
65c86702:	89 43 08             	mov    %eax,0x8(%ebx)
65c86705:	8b 44 24 38          	mov    0x38(%esp),%eax
65c86709:	a8 03                	test   $0x3,%al
65c8670b:	0f 84 16 fe ff ff    	je     65c86527 <__decode_node+0x577>
65c86711:	e9 6b fe ff ff       	jmp    65c86581 <__decode_node+0x5d1>
65c86716:	8d 76 00             	lea    0x0(%esi),%esi
65c86719:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c86720:	8b 7d 20             	mov    0x20(%ebp),%edi
65c86723:	85 ff                	test   %edi,%edi
65c86725:	0f 84 0b fd ff ff    	je     65c86436 <__decode_node+0x486>
65c8672b:	8b 44 24 64          	mov    0x64(%esp),%eax
65c8672f:	89 04 24             	mov    %eax,(%esp)
65c86732:	e8 39 ea ff ff       	call   65c85170 <__decode_id>
65c86737:	89 47 08             	mov    %eax,0x8(%edi)
65c8673a:	e9 f7 fc ff ff       	jmp    65c86436 <__decode_node+0x486>
65c8673f:	90                   	nop
65c86740:	83 f8 01             	cmp    $0x1,%eax
65c86743:	75 3a                	jne    65c8677f <__decode_node+0x7cf>
65c86745:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86749:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8674d:	8b 44 24 60          	mov    0x60(%esp),%eax
65c86751:	89 04 24             	mov    %eax,(%esp)
65c86754:	e8 57 f8 ff ff       	call   65c85fb0 <__decode_node>
65c86759:	89 43 04             	mov    %eax,0x4(%ebx)
65c8675c:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c86761:	e9 ef f9 ff ff       	jmp    65c86155 <__decode_node+0x1a5>
65c86766:	8d 76 00             	lea    0x0(%esi),%esi
65c86769:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c86770:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86774:	89 04 24             	mov    %eax,(%esp)
65c86777:	e8 f4 e9 ff ff       	call   65c85170 <__decode_id>
65c8677c:	89 43 04             	mov    %eax,0x4(%ebx)
65c8677f:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c86784:	e9 cc f9 ff ff       	jmp    65c86155 <__decode_node+0x1a5>
65c86789:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c86790:	81 ff 00 04 00 00    	cmp    $0x400,%edi
65c86796:	0f 84 94 01 00 00    	je     65c86930 <__decode_node+0x980>
65c8679c:	81 ff 00 05 00 00    	cmp    $0x500,%edi
65c867a2:	0f 85 7f f8 ff ff    	jne    65c86027 <__decode_node+0x77>
65c867a8:	8b 43 04             	mov    0x4(%ebx),%eax
65c867ab:	89 43 0c             	mov    %eax,0xc(%ebx)
65c867ae:	e9 74 f8 ff ff       	jmp    65c86027 <__decode_node+0x77>
65c867b3:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c867b7:	e9 c0 fb ff ff       	jmp    65c8637c <__decode_node+0x3cc>
65c867bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c867c0:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c867c4:	e9 eb fb ff ff       	jmp    65c863b4 <__decode_node+0x404>
65c867c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c867d0:	83 f8 10             	cmp    $0x10,%eax
65c867d3:	0f 85 ed f9 ff ff    	jne    65c861c6 <__decode_node+0x216>
65c867d9:	8b 44 24 64          	mov    0x64(%esp),%eax
65c867dd:	89 44 24 04          	mov    %eax,0x4(%esp)
65c867e1:	8b 44 24 60          	mov    0x60(%esp),%eax
65c867e5:	89 04 24             	mov    %eax,(%esp)
65c867e8:	e8 c3 f7 ff ff       	call   65c85fb0 <__decode_node>
65c867ed:	89 43 08             	mov    %eax,0x8(%ebx)
65c867f0:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c867f5:	e9 c4 f9 ff ff       	jmp    65c861be <__decode_node+0x20e>
65c867fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c86800:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86804:	89 04 24             	mov    %eax,(%esp)
65c86807:	e8 64 e9 ff ff       	call   65c85170 <__decode_id>
65c8680c:	89 43 08             	mov    %eax,0x8(%ebx)
65c8680f:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c86814:	e9 a5 f9 ff ff       	jmp    65c861be <__decode_node+0x20e>
65c86819:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c86820:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86824:	89 44 24 04          	mov    %eax,0x4(%esp)
65c86828:	8b 44 24 60          	mov    0x60(%esp),%eax
65c8682c:	89 04 24             	mov    %eax,(%esp)
65c8682f:	e8 1c ea ff ff       	call   65c85250 <__decode_value>
65c86834:	a8 03                	test   $0x3,%al
65c86836:	89 43 08             	mov    %eax,0x8(%ebx)
65c86839:	0f 85 33 01 00 00    	jne    65c86972 <__decode_node+0x9c2>
65c8683f:	85 c0                	test   %eax,%eax
65c86841:	0f 84 2b 01 00 00    	je     65c86972 <__decode_node+0x9c2>
65c86847:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8684b:	8b 44 24 60          	mov    0x60(%esp),%eax
65c8684f:	8b 00                	mov    (%eax),%eax
65c86851:	89 04 24             	mov    %eax,(%esp)
65c86854:	e8 07 4a 00 00       	call   65c8b260 <_rb_ast_add_mark_object>
65c86859:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c8685e:	e9 5b f9 ff ff       	jmp    65c861be <__decode_node+0x20e>
65c86863:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86867:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8686b:	8b 44 24 60          	mov    0x60(%esp),%eax
65c8686f:	89 04 24             	mov    %eax,(%esp)
65c86872:	e8 d9 e9 ff ff       	call   65c85250 <__decode_value>
65c86877:	a8 03                	test   $0x3,%al
65c86879:	89 43 04             	mov    %eax,0x4(%ebx)
65c8687c:	0f 85 fd fe ff ff    	jne    65c8677f <__decode_node+0x7cf>
65c86882:	85 c0                	test   %eax,%eax
65c86884:	0f 84 f5 fe ff ff    	je     65c8677f <__decode_node+0x7cf>
65c8688a:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8688e:	8b 44 24 60          	mov    0x60(%esp),%eax
65c86892:	8b 00                	mov    (%eax),%eax
65c86894:	89 04 24             	mov    %eax,(%esp)
65c86897:	e8 c4 49 00 00       	call   65c8b260 <_rb_ast_add_mark_object>
65c8689c:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c868a1:	e9 af f8 ff ff       	jmp    65c86155 <__decode_node+0x1a5>
65c868a6:	8d 76 00             	lea    0x0(%esi),%esi
65c868a9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c868b0:	8b 44 24 64          	mov    0x64(%esp),%eax
65c868b4:	89 44 24 04          	mov    %eax,0x4(%esp)
65c868b8:	8b 44 24 60          	mov    0x60(%esp),%eax
65c868bc:	89 04 24             	mov    %eax,(%esp)
65c868bf:	e8 ec f6 ff ff       	call   65c85fb0 <__decode_node>
65c868c4:	83 3d 48 36 c9 65 04 	cmpl   $0x4,0x65c93648
65c868cb:	89 c6                	mov    %eax,%esi
65c868cd:	89 43 0c             	mov    %eax,0xc(%ebx)
65c868d0:	0f 86 ab fc ff ff    	jbe    65c86581 <__decode_node+0x5d1>
65c868d6:	8d 45 d5             	lea    -0x2b(%ebp),%eax
65c868d9:	83 e0 fd             	and    $0xfffffffd,%eax
65c868dc:	0f 85 9f fc ff ff    	jne    65c86581 <__decode_node+0x5d1>
65c868e2:	85 f6                	test   %esi,%esi
65c868e4:	0f 84 97 fc ff ff    	je     65c86581 <__decode_node+0x5d1>
65c868ea:	8b 06                	mov    (%esi),%eax
65c868ec:	c1 e8 08             	shr    $0x8,%eax
65c868ef:	83 e0 7f             	and    $0x7f,%eax
65c868f2:	83 f8 2b             	cmp    $0x2b,%eax
65c868f5:	0f 85 86 fc ff ff    	jne    65c86581 <__decode_node+0x5d1>
65c868fb:	8b 7c 24 60          	mov    0x60(%esp),%edi
65c868ff:	8b 6c 24 64          	mov    0x64(%esp),%ebp
65c86903:	eb 13                	jmp    65c86918 <__decode_node+0x968>
65c86905:	89 c6                	mov    %eax,%esi
65c86907:	8b 00                	mov    (%eax),%eax
65c86909:	c1 e8 08             	shr    $0x8,%eax
65c8690c:	83 e0 7f             	and    $0x7f,%eax
65c8690f:	83 f8 2b             	cmp    $0x2b,%eax
65c86912:	0f 85 69 fc ff ff    	jne    65c86581 <__decode_node+0x5d1>
65c86918:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c8691c:	89 3c 24             	mov    %edi,(%esp)
65c8691f:	e8 8c f6 ff ff       	call   65c85fb0 <__decode_node>
65c86924:	85 c0                	test   %eax,%eax
65c86926:	89 46 0c             	mov    %eax,0xc(%esi)
65c86929:	75 da                	jne    65c86905 <__decode_node+0x955>
65c8692b:	e9 51 fc ff ff       	jmp    65c86581 <__decode_node+0x5d1>
65c86930:	8b 44 24 64          	mov    0x64(%esp),%eax
65c86934:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
65c8693b:	00 
65c8693c:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
65c86943:	00 
65c86944:	89 34 24             	mov    %esi,(%esp)
65c86947:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c8694b:	e8 f0 df ff ff       	call   65c84940 <_mstream_read>
65c86950:	83 f8 04             	cmp    $0x4,%eax
65c86953:	0f 84 a6 00 00 00    	je     65c869ff <__decode_node+0xa4f>
65c86959:	c7 05 e4 30 c9 65 01 	movl   $0x1,0x65c930e4
65c86960:	00 00 00 
65c86963:	b8 01 00 00 00       	mov    $0x1,%eax
65c86968:	31 c9                	xor    %ecx,%ecx
65c8696a:	89 4b 0c             	mov    %ecx,0xc(%ebx)
65c8696d:	e9 b1 f6 ff ff       	jmp    65c86023 <__decode_node+0x73>
65c86972:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c86977:	e9 42 f8 ff ff       	jmp    65c861be <__decode_node+0x20e>
65c8697c:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c86980:	85 c0                	test   %eax,%eax
65c86982:	0f 84 85 00 00 00    	je     65c86a0d <__decode_node+0xa5d>
65c86988:	8b 54 24 60          	mov    0x60(%esp),%edx
65c8698c:	89 44 24 24          	mov    %eax,0x24(%esp)
65c86990:	89 44 24 04          	mov    %eax,0x4(%esp)
65c86994:	8b 02                	mov    (%edx),%eax
65c86996:	89 04 24             	mov    %eax,(%esp)
65c86999:	e8 a2 48 00 00       	call   65c8b240 <_rb_ast_new_local_table>
65c8699e:	85 c0                	test   %eax,%eax
65c869a0:	89 c1                	mov    %eax,%ecx
65c869a2:	89 43 04             	mov    %eax,0x4(%ebx)
65c869a5:	74 70                	je     65c86a17 <__decode_node+0xa67>
65c869a7:	8b 44 24 24          	mov    0x24(%esp),%eax
65c869ab:	31 d2                	xor    %edx,%edx
65c869ad:	85 c0                	test   %eax,%eax
65c869af:	0f 8e ca fd ff ff    	jle    65c8677f <__decode_node+0x7cf>
65c869b5:	89 7c 24 28          	mov    %edi,0x28(%esp)
65c869b9:	89 6c 24 2c          	mov    %ebp,0x2c(%esp)
65c869bd:	89 d7                	mov    %edx,%edi
65c869bf:	89 cd                	mov    %ecx,%ebp
65c869c1:	eb 03                	jmp    65c869c6 <__decode_node+0xa16>
65c869c3:	8b 6b 04             	mov    0x4(%ebx),%ebp
65c869c6:	8b 44 24 64          	mov    0x64(%esp),%eax
65c869ca:	89 04 24             	mov    %eax,(%esp)
65c869cd:	e8 9e e7 ff ff       	call   65c85170 <__decode_id>
65c869d2:	89 44 bd 04          	mov    %eax,0x4(%ebp,%edi,4)
65c869d6:	83 c7 01             	add    $0x1,%edi
65c869d9:	39 7c 24 24          	cmp    %edi,0x24(%esp)
65c869dd:	75 e4                	jne    65c869c3 <__decode_node+0xa13>
65c869df:	8b 7c 24 28          	mov    0x28(%esp),%edi
65c869e3:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
65c869e7:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c869ec:	e9 64 f7 ff ff       	jmp    65c86155 <__decode_node+0x1a5>
65c869f1:	8b 4c 24 3c          	mov    0x3c(%esp),%ecx
65c869f5:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c869fa:	e9 bc f7 ff ff       	jmp    65c861bb <__decode_node+0x20b>
65c869ff:	8b 4c 24 3c          	mov    0x3c(%esp),%ecx
65c86a03:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c86a08:	e9 5d ff ff ff       	jmp    65c8696a <__decode_node+0x9ba>
65c86a0d:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c86a12:	e9 37 f7 ff ff       	jmp    65c8614e <__decode_node+0x19e>
65c86a17:	c7 05 e4 30 c9 65 03 	movl   $0x3,0x65c930e4
65c86a1e:	00 00 00 
65c86a21:	b8 03 00 00 00       	mov    $0x3,%eax
65c86a26:	e9 c4 f5 ff ff       	jmp    65c85fef <__decode_node+0x3f>
65c86a2b:	90                   	nop
65c86a2c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c86a30 <_decode_check>:
65c86a30:	a1 e4 30 c9 65       	mov    0x65c930e4,%eax
65c86a35:	85 c0                	test   %eax,%eax
65c86a37:	75 02                	jne    65c86a3b <_decode_check+0xb>
65c86a39:	f3 c3                	repz ret
65c86a3b:	83 ec 1c             	sub    $0x1c,%esp
65c86a3e:	8b 04 85 c0 d0 c8 65 	mov    0x65c8d0c0(,%eax,4),%eax
65c86a45:	c7 04 24 84 f2 c8 65 	movl   $0x65c8f284,(%esp)
65c86a4c:	89 44 24 04          	mov    %eax,0x4(%esp)
65c86a50:	e8 63 47 00 00       	call   65c8b1b8 <_rb_fatal>
65c86a55:	90                   	nop
65c86a56:	90                   	nop
65c86a57:	90                   	nop
65c86a58:	90                   	nop
65c86a59:	90                   	nop
65c86a5a:	90                   	nop
65c86a5b:	90                   	nop
65c86a5c:	90                   	nop
65c86a5d:	90                   	nop
65c86a5e:	90                   	nop
65c86a5f:	90                   	nop

65c86a60 <__base64_encodesize>:
65c86a60:	8b 44 24 04          	mov    0x4(%esp),%eax
65c86a64:	b9 ab aa aa aa       	mov    $0xaaaaaaab,%ecx
65c86a69:	8d 50 ff             	lea    -0x1(%eax),%edx
65c86a6c:	89 d0                	mov    %edx,%eax
65c86a6e:	f7 e1                	mul    %ecx
65c86a70:	d1 ea                	shr    %edx
65c86a72:	8d 04 95 04 00 00 00 	lea    0x4(,%edx,4),%eax
65c86a79:	c3                   	ret
65c86a7a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

65c86a80 <__base64_decodesize>:
65c86a80:	8b 44 24 04          	mov    0x4(%esp),%eax
65c86a84:	c1 e8 02             	shr    $0x2,%eax
65c86a87:	8d 04 40             	lea    (%eax,%eax,2),%eax
65c86a8a:	c3                   	ret
65c86a8b:	90                   	nop
65c86a8c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c86a90 <__base64_encode>:
65c86a90:	55                   	push   %ebp
65c86a91:	57                   	push   %edi
65c86a92:	ba ab aa aa aa       	mov    $0xaaaaaaab,%edx
65c86a97:	56                   	push   %esi
65c86a98:	53                   	push   %ebx
65c86a99:	89 d0                	mov    %edx,%eax
65c86a9b:	83 ec 1c             	sub    $0x1c,%esp
65c86a9e:	f7 64 24 38          	mull   0x38(%esp)
65c86aa2:	8b 74 24 34          	mov    0x34(%esp),%esi
65c86aa6:	d1 ea                	shr    %edx
65c86aa8:	8d 04 52             	lea    (%edx,%edx,2),%eax
65c86aab:	89 c7                	mov    %eax,%edi
65c86aad:	2b 7c 24 38          	sub    0x38(%esp),%edi
65c86ab1:	89 44 24 10          	mov    %eax,0x10(%esp)
65c86ab5:	89 7c 24 14          	mov    %edi,0x14(%esp)
65c86ab9:	83 c7 03             	add    $0x3,%edi
65c86abc:	85 c0                	test   %eax,%eax
65c86abe:	89 7c 24 18          	mov    %edi,0x18(%esp)
65c86ac2:	b8 00 00 00 00       	mov    $0x0,%eax
65c86ac7:	bf 00 00 00 00       	mov    $0x0,%edi
65c86acc:	0f 84 80 00 00 00    	je     65c86b52 <__base64_encode+0xc2>
65c86ad2:	8b 5c 24 30          	mov    0x30(%esp),%ebx
65c86ad6:	0f b6 0c 3b          	movzbl (%ebx,%edi,1),%ecx
65c86ada:	0f b6 5c 3b 01       	movzbl 0x1(%ebx,%edi,1),%ebx
65c86adf:	89 ca                	mov    %ecx,%edx
65c86ae1:	88 1c 24             	mov    %bl,(%esp)
65c86ae4:	8b 5c 24 30          	mov    0x30(%esp),%ebx
65c86ae8:	c0 ea 02             	shr    $0x2,%dl
65c86aeb:	c1 e1 04             	shl    $0x4,%ecx
65c86aee:	0f b6 ea             	movzbl %dl,%ebp
65c86af1:	83 e1 30             	and    $0x30,%ecx
65c86af4:	0f b6 95 40 f5 c8 65 	movzbl 0x65c8f540(%ebp),%edx
65c86afb:	0f b6 5c 3b 02       	movzbl 0x2(%ebx,%edi,1),%ebx
65c86b00:	83 c7 03             	add    $0x3,%edi
65c86b03:	88 14 06             	mov    %dl,(%esi,%eax,1)
65c86b06:	0f b6 14 24          	movzbl (%esp),%edx
65c86b0a:	c0 ea 04             	shr    $0x4,%dl
65c86b0d:	0f b6 ea             	movzbl %dl,%ebp
65c86b10:	8b 14 24             	mov    (%esp),%edx
65c86b13:	09 e9                	or     %ebp,%ecx
65c86b15:	0f b6 89 40 f5 c8 65 	movzbl 0x65c8f540(%ecx),%ecx
65c86b1c:	c1 e2 02             	shl    $0x2,%edx
65c86b1f:	83 e2 3c             	and    $0x3c,%edx
65c86b22:	88 4c 06 01          	mov    %cl,0x1(%esi,%eax,1)
65c86b26:	89 d9                	mov    %ebx,%ecx
65c86b28:	83 e3 3f             	and    $0x3f,%ebx
65c86b2b:	c0 e9 06             	shr    $0x6,%cl
65c86b2e:	0f b6 c9             	movzbl %cl,%ecx
65c86b31:	09 ca                	or     %ecx,%edx
65c86b33:	0f b6 92 40 f5 c8 65 	movzbl 0x65c8f540(%edx),%edx
65c86b3a:	88 54 06 02          	mov    %dl,0x2(%esi,%eax,1)
65c86b3e:	0f b6 93 40 f5 c8 65 	movzbl 0x65c8f540(%ebx),%edx
65c86b45:	88 54 06 03          	mov    %dl,0x3(%esi,%eax,1)
65c86b49:	83 c0 04             	add    $0x4,%eax
65c86b4c:	39 7c 24 10          	cmp    %edi,0x10(%esp)
65c86b50:	77 80                	ja     65c86ad2 <__base64_encode+0x42>
65c86b52:	39 7c 24 38          	cmp    %edi,0x38(%esp)
65c86b56:	76 51                	jbe    65c86ba9 <__base64_encode+0x119>
65c86b58:	8d 57 01             	lea    0x1(%edi),%edx
65c86b5b:	39 54 24 38          	cmp    %edx,0x38(%esp)
65c86b5f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
65c86b63:	0f b6 1c 3b          	movzbl (%ebx,%edi,1),%ebx
65c86b67:	77 6a                	ja     65c86bd3 <__base64_encode+0x143>
65c86b69:	bd 41 00 00 00       	mov    $0x41,%ebp
65c86b6e:	bf 41 00 00 00       	mov    $0x41,%edi
65c86b73:	31 c9                	xor    %ecx,%ecx
65c86b75:	89 da                	mov    %ebx,%edx
65c86b77:	c1 e3 04             	shl    $0x4,%ebx
65c86b7a:	c0 ea 02             	shr    $0x2,%dl
65c86b7d:	83 e3 30             	and    $0x30,%ebx
65c86b80:	0f b6 d2             	movzbl %dl,%edx
65c86b83:	09 cb                	or     %ecx,%ebx
65c86b85:	0f b6 92 40 f5 c8 65 	movzbl 0x65c8f540(%edx),%edx
65c86b8c:	88 14 06             	mov    %dl,(%esi,%eax,1)
65c86b8f:	0f b6 93 40 f5 c8 65 	movzbl 0x65c8f540(%ebx),%edx
65c86b96:	89 fb                	mov    %edi,%ebx
65c86b98:	88 5c 06 02          	mov    %bl,0x2(%esi,%eax,1)
65c86b9c:	89 eb                	mov    %ebp,%ebx
65c86b9e:	88 5c 06 03          	mov    %bl,0x3(%esi,%eax,1)
65c86ba2:	88 54 06 01          	mov    %dl,0x1(%esi,%eax,1)
65c86ba6:	83 c0 04             	add    $0x4,%eax
65c86ba9:	8b 54 24 14          	mov    0x14(%esp),%edx
65c86bad:	83 c2 02             	add    $0x2,%edx
65c86bb0:	83 fa 01             	cmp    $0x1,%edx
65c86bb3:	77 16                	ja     65c86bcb <__base64_encode+0x13b>
65c86bb5:	8b 7c 24 18          	mov    0x18(%esp),%edi
65c86bb9:	89 c2                	mov    %eax,%edx
65c86bbb:	29 fa                	sub    %edi,%edx
65c86bbd:	83 ff 01             	cmp    $0x1,%edi
65c86bc0:	c6 04 16 3d          	movb   $0x3d,(%esi,%edx,1)
65c86bc4:	74 05                	je     65c86bcb <__base64_encode+0x13b>
65c86bc6:	c6 44 06 ff 3d       	movb   $0x3d,-0x1(%esi,%eax,1)
65c86bcb:	83 c4 1c             	add    $0x1c,%esp
65c86bce:	5b                   	pop    %ebx
65c86bcf:	5e                   	pop    %esi
65c86bd0:	5f                   	pop    %edi
65c86bd1:	5d                   	pop    %ebp
65c86bd2:	c3                   	ret
65c86bd3:	8d 4f 02             	lea    0x2(%edi),%ecx
65c86bd6:	39 4c 24 38          	cmp    %ecx,0x38(%esp)
65c86bda:	8b 54 24 30          	mov    0x30(%esp),%edx
65c86bde:	0f b6 54 3a 01       	movzbl 0x1(%edx,%edi,1),%edx
65c86be3:	76 3f                	jbe    65c86c24 <__base64_encode+0x194>
65c86be5:	8b 4c 24 30          	mov    0x30(%esp),%ecx
65c86be9:	0f b6 6c 39 02       	movzbl 0x2(%ecx,%edi,1),%ebp
65c86bee:	89 d1                	mov    %edx,%ecx
65c86bf0:	c1 e2 02             	shl    $0x2,%edx
65c86bf3:	83 e2 3c             	and    $0x3c,%edx
65c86bf6:	c0 e9 04             	shr    $0x4,%cl
65c86bf9:	89 14 24             	mov    %edx,(%esp)
65c86bfc:	0f b6 c9             	movzbl %cl,%ecx
65c86bff:	89 ea                	mov    %ebp,%edx
65c86c01:	c0 ea 06             	shr    $0x6,%dl
65c86c04:	0f b6 fa             	movzbl %dl,%edi
65c86c07:	8b 14 24             	mov    (%esp),%edx
65c86c0a:	09 fa                	or     %edi,%edx
65c86c0c:	0f b6 ba 40 f5 c8 65 	movzbl 0x65c8f540(%edx),%edi
65c86c13:	89 ea                	mov    %ebp,%edx
65c86c15:	83 e2 3f             	and    $0x3f,%edx
65c86c18:	0f b6 aa 40 f5 c8 65 	movzbl 0x65c8f540(%edx),%ebp
65c86c1f:	e9 51 ff ff ff       	jmp    65c86b75 <__base64_encode+0xe5>
65c86c24:	89 d1                	mov    %edx,%ecx
65c86c26:	c1 e2 02             	shl    $0x2,%edx
65c86c29:	bd 41 00 00 00       	mov    $0x41,%ebp
65c86c2e:	c0 e9 04             	shr    $0x4,%cl
65c86c31:	83 e2 3c             	and    $0x3c,%edx
65c86c34:	0f b6 c9             	movzbl %cl,%ecx
65c86c37:	0f b6 ba 40 f5 c8 65 	movzbl 0x65c8f540(%edx),%edi
65c86c3e:	e9 32 ff ff ff       	jmp    65c86b75 <__base64_encode+0xe5>
65c86c43:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c86c49:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c86c50 <__base64_decode>:
65c86c50:	55                   	push   %ebp
65c86c51:	57                   	push   %edi
65c86c52:	56                   	push   %esi
65c86c53:	53                   	push   %ebx
65c86c54:	83 ec 04             	sub    $0x4,%esp
65c86c57:	8b 44 24 20          	mov    0x20(%esp),%eax
65c86c5b:	8b 7c 24 18          	mov    0x18(%esp),%edi
65c86c5f:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
65c86c63:	83 e0 fc             	and    $0xfffffffc,%eax
65c86c66:	89 04 24             	mov    %eax,(%esp)
65c86c69:	b8 00 00 00 00       	mov    $0x0,%eax
65c86c6e:	0f 84 8d 00 00 00    	je     65c86d01 <__base64_decode+0xb1>
65c86c74:	31 f6                	xor    %esi,%esi
65c86c76:	eb 0a                	jmp    65c86c82 <__base64_decode+0x32>
65c86c78:	90                   	nop
65c86c79:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c86c80:	89 d6                	mov    %edx,%esi
65c86c82:	0f be 54 37 01       	movsbl 0x1(%edi,%esi,1),%edx
65c86c87:	8b 1c 95 40 f3 c8 65 	mov    0x65c8f340(,%edx,4),%ebx
65c86c8e:	0f be 14 37          	movsbl (%edi,%esi,1),%edx
65c86c92:	89 d9                	mov    %ebx,%ecx
65c86c94:	c1 e3 04             	shl    $0x4,%ebx
65c86c97:	8b 14 95 40 f3 c8 65 	mov    0x65c8f340(,%edx,4),%edx
65c86c9e:	c1 e9 04             	shr    $0x4,%ecx
65c86ca1:	c1 e2 02             	shl    $0x2,%edx
65c86ca4:	09 ca                	or     %ecx,%edx
65c86ca6:	88 54 05 00          	mov    %dl,0x0(%ebp,%eax,1)
65c86caa:	0f be 54 37 02       	movsbl 0x2(%edi,%esi,1),%edx
65c86caf:	8b 14 95 40 f3 c8 65 	mov    0x65c8f340(,%edx,4),%edx
65c86cb6:	89 d1                	mov    %edx,%ecx
65c86cb8:	c1 e2 06             	shl    $0x6,%edx
65c86cbb:	c1 e9 02             	shr    $0x2,%ecx
65c86cbe:	83 e1 0f             	and    $0xf,%ecx
65c86cc1:	09 cb                	or     %ecx,%ebx
65c86cc3:	88 5c 05 01          	mov    %bl,0x1(%ebp,%eax,1)
65c86cc7:	0f be 4c 37 03       	movsbl 0x3(%edi,%esi,1),%ecx
65c86ccc:	0a 14 8d 40 f3 c8 65 	or     0x65c8f340(,%ecx,4),%dl
65c86cd3:	88 54 05 02          	mov    %dl,0x2(%ebp,%eax,1)
65c86cd7:	8d 56 04             	lea    0x4(%esi),%edx
65c86cda:	83 c0 03             	add    $0x3,%eax
65c86cdd:	39 14 24             	cmp    %edx,(%esp)
65c86ce0:	77 9e                	ja     65c86c80 <__base64_decode+0x30>
65c86ce2:	83 c6 03             	add    $0x3,%esi
65c86ce5:	80 3c 37 3d          	cmpb   $0x3d,(%edi,%esi,1)
65c86ce9:	75 0e                	jne    65c86cf9 <__base64_decode+0xa9>
65c86ceb:	29 c6                	sub    %eax,%esi
65c86ced:	01 fe                	add    %edi,%esi
65c86cef:	90                   	nop
65c86cf0:	83 e8 01             	sub    $0x1,%eax
65c86cf3:	80 3c 06 3d          	cmpb   $0x3d,(%esi,%eax,1)
65c86cf7:	74 f7                	je     65c86cf0 <__base64_decode+0xa0>
65c86cf9:	83 c4 04             	add    $0x4,%esp
65c86cfc:	5b                   	pop    %ebx
65c86cfd:	5e                   	pop    %esi
65c86cfe:	5f                   	pop    %edi
65c86cff:	5d                   	pop    %ebp
65c86d00:	c3                   	ret
65c86d01:	be ff ff ff ff       	mov    $0xffffffff,%esi
65c86d06:	eb dd                	jmp    65c86ce5 <__base64_decode+0x95>
65c86d08:	90                   	nop
65c86d09:	90                   	nop
65c86d0a:	90                   	nop
65c86d0b:	90                   	nop
65c86d0c:	90                   	nop
65c86d0d:	90                   	nop
65c86d0e:	90                   	nop
65c86d0f:	90                   	nop

65c86d10 <_bf_init>:
65c86d10:	55                   	push   %ebp
65c86d11:	57                   	push   %edi
65c86d12:	ba a0 f5 c8 65       	mov    $0x65c8f5a0,%edx
65c86d17:	56                   	push   %esi
65c86d18:	53                   	push   %ebx
65c86d19:	83 ec 04             	sub    $0x4,%esp
65c86d1c:	8b 44 24 18          	mov    0x18(%esp),%eax
65c86d20:	8b 6c 24 20          	mov    0x20(%esp),%ebp
65c86d24:	8d 70 48             	lea    0x48(%eax),%esi
65c86d27:	89 34 24             	mov    %esi,(%esp)
65c86d2a:	89 f3                	mov    %esi,%ebx
65c86d2c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c86d30:	8b 0a                	mov    (%edx),%ecx
65c86d32:	8d 7b 04             	lea    0x4(%ebx),%edi
65c86d35:	89 d6                	mov    %edx,%esi
65c86d37:	81 c2 00 04 00 00    	add    $0x400,%edx
65c86d3d:	83 e7 fc             	and    $0xfffffffc,%edi
65c86d40:	89 0b                	mov    %ecx,(%ebx)
65c86d42:	8b 4a fc             	mov    -0x4(%edx),%ecx
65c86d45:	89 8b fc 03 00 00    	mov    %ecx,0x3fc(%ebx)
65c86d4b:	89 d9                	mov    %ebx,%ecx
65c86d4d:	81 c3 00 04 00 00    	add    $0x400,%ebx
65c86d53:	29 f9                	sub    %edi,%ecx
65c86d55:	29 ce                	sub    %ecx,%esi
65c86d57:	81 c1 00 04 00 00    	add    $0x400,%ecx
65c86d5d:	c1 e9 02             	shr    $0x2,%ecx
65c86d60:	81 fa a0 05 c9 65    	cmp    $0x65c905a0,%edx
65c86d66:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
65c86d68:	75 c6                	jne    65c86d30 <_bf_init+0x20>
65c86d6a:	31 f6                	xor    %esi,%esi
65c86d6c:	89 44 24 18          	mov    %eax,0x18(%esp)
65c86d70:	8d 79 01             	lea    0x1(%ecx),%edi
65c86d73:	8d 59 02             	lea    0x2(%ecx),%ebx
65c86d76:	ba 01 00 00 00       	mov    $0x1,%edx
65c86d7b:	b8 01 00 00 00       	mov    $0x1,%eax
65c86d80:	39 fd                	cmp    %edi,%ebp
65c86d82:	0f 4e da             	cmovle %edx,%ebx
65c86d85:	8d 53 01             	lea    0x1(%ebx),%edx
65c86d88:	39 dd                	cmp    %ebx,%ebp
65c86d8a:	0f 4e d0             	cmovle %eax,%edx
65c86d8d:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c86d91:	0f b6 0c 08          	movzbl (%eax,%ecx,1),%ecx
65c86d95:	b8 00 00 00 00       	mov    $0x0,%eax
65c86d9a:	c1 e1 08             	shl    $0x8,%ecx
65c86d9d:	39 fd                	cmp    %edi,%ebp
65c86d9f:	0f 4e f8             	cmovle %eax,%edi
65c86da2:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c86da6:	0f b6 3c 38          	movzbl (%eax,%edi,1),%edi
65c86daa:	b8 01 00 00 00       	mov    $0x1,%eax
65c86daf:	09 cf                	or     %ecx,%edi
65c86db1:	8d 4a 01             	lea    0x1(%edx),%ecx
65c86db4:	c1 e7 08             	shl    $0x8,%edi
65c86db7:	39 d5                	cmp    %edx,%ebp
65c86db9:	0f 4e c8             	cmovle %eax,%ecx
65c86dbc:	39 dd                	cmp    %ebx,%ebp
65c86dbe:	b8 00 00 00 00       	mov    $0x0,%eax
65c86dc3:	0f 4e d8             	cmovle %eax,%ebx
65c86dc6:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c86dca:	0f b6 1c 18          	movzbl (%eax,%ebx,1),%ebx
65c86dce:	b8 00 00 00 00       	mov    $0x0,%eax
65c86dd3:	09 fb                	or     %edi,%ebx
65c86dd5:	c1 e3 08             	shl    $0x8,%ebx
65c86dd8:	39 cd                	cmp    %ecx,%ebp
65c86dda:	0f 4e c8             	cmovle %eax,%ecx
65c86ddd:	39 d5                	cmp    %edx,%ebp
65c86ddf:	0f 4e d0             	cmovle %eax,%edx
65c86de2:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c86de6:	0f b6 14 10          	movzbl (%eax,%edx,1),%edx
65c86dea:	8b 44 24 18          	mov    0x18(%esp),%eax
65c86dee:	09 d3                	or     %edx,%ebx
65c86df0:	33 9e a0 05 c9 65    	xor    0x65c905a0(%esi),%ebx
65c86df6:	89 1c 30             	mov    %ebx,(%eax,%esi,1)
65c86df9:	83 c6 04             	add    $0x4,%esi
65c86dfc:	83 fe 48             	cmp    $0x48,%esi
65c86dff:	0f 85 6b ff ff ff    	jne    65c86d70 <_bf_init+0x60>
65c86e05:	89 c6                	mov    %eax,%esi
65c86e07:	31 ed                	xor    %ebp,%ebp
65c86e09:	31 d2                	xor    %edx,%edx
65c86e0b:	90                   	nop
65c86e0c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c86e10:	33 10                	xor    (%eax),%edx
65c86e12:	89 d1                	mov    %edx,%ecx
65c86e14:	89 d3                	mov    %edx,%ebx
65c86e16:	c1 e9 10             	shr    $0x10,%ecx
65c86e19:	c1 eb 18             	shr    $0x18,%ebx
65c86e1c:	0f b6 c9             	movzbl %cl,%ecx
65c86e1f:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c86e23:	03 9c 88 48 04 00 00 	add    0x448(%eax,%ecx,4),%ebx
65c86e2a:	0f b6 ce             	movzbl %dh,%ecx
65c86e2d:	33 9c 88 48 08 00 00 	xor    0x848(%eax,%ecx,4),%ebx
65c86e34:	0f b6 ca             	movzbl %dl,%ecx
65c86e37:	33 50 08             	xor    0x8(%eax),%edx
65c86e3a:	03 9c 88 48 0c 00 00 	add    0xc48(%eax,%ecx,4),%ebx
65c86e41:	33 58 04             	xor    0x4(%eax),%ebx
65c86e44:	31 eb                	xor    %ebp,%ebx
65c86e46:	89 d9                	mov    %ebx,%ecx
65c86e48:	c1 e9 10             	shr    $0x10,%ecx
65c86e4b:	0f b6 f9             	movzbl %cl,%edi
65c86e4e:	89 d9                	mov    %ebx,%ecx
65c86e50:	c1 e9 18             	shr    $0x18,%ecx
65c86e53:	8b 4c 88 48          	mov    0x48(%eax,%ecx,4),%ecx
65c86e57:	03 8c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ecx
65c86e5e:	0f b6 ff             	movzbl %bh,%edi
65c86e61:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
65c86e68:	0f b6 fb             	movzbl %bl,%edi
65c86e6b:	33 58 0c             	xor    0xc(%eax),%ebx
65c86e6e:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
65c86e75:	31 d1                	xor    %edx,%ecx
65c86e77:	89 ca                	mov    %ecx,%edx
65c86e79:	c1 ea 10             	shr    $0x10,%edx
65c86e7c:	0f b6 fa             	movzbl %dl,%edi
65c86e7f:	89 ca                	mov    %ecx,%edx
65c86e81:	c1 ea 18             	shr    $0x18,%edx
65c86e84:	8b 54 90 48          	mov    0x48(%eax,%edx,4),%edx
65c86e88:	03 94 b8 48 04 00 00 	add    0x448(%eax,%edi,4),%edx
65c86e8f:	0f b6 fd             	movzbl %ch,%edi
65c86e92:	33 94 b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%edx
65c86e99:	0f b6 f9             	movzbl %cl,%edi
65c86e9c:	33 48 10             	xor    0x10(%eax),%ecx
65c86e9f:	03 94 b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%edx
65c86ea6:	31 da                	xor    %ebx,%edx
65c86ea8:	89 d3                	mov    %edx,%ebx
65c86eaa:	c1 eb 10             	shr    $0x10,%ebx
65c86ead:	0f b6 fb             	movzbl %bl,%edi
65c86eb0:	89 d3                	mov    %edx,%ebx
65c86eb2:	c1 eb 18             	shr    $0x18,%ebx
65c86eb5:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c86eb9:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c86ec0:	0f b6 fe             	movzbl %dh,%edi
65c86ec3:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c86eca:	0f b6 fa             	movzbl %dl,%edi
65c86ecd:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c86ed4:	31 d9                	xor    %ebx,%ecx
65c86ed6:	89 cb                	mov    %ecx,%ebx
65c86ed8:	c1 eb 10             	shr    $0x10,%ebx
65c86edb:	0f b6 fb             	movzbl %bl,%edi
65c86ede:	89 cb                	mov    %ecx,%ebx
65c86ee0:	c1 eb 18             	shr    $0x18,%ebx
65c86ee3:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c86ee7:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c86eee:	0f b6 fd             	movzbl %ch,%edi
65c86ef1:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c86ef8:	0f b6 f9             	movzbl %cl,%edi
65c86efb:	33 50 14             	xor    0x14(%eax),%edx
65c86efe:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c86f05:	33 48 18             	xor    0x18(%eax),%ecx
65c86f08:	31 da                	xor    %ebx,%edx
65c86f0a:	89 d3                	mov    %edx,%ebx
65c86f0c:	c1 eb 10             	shr    $0x10,%ebx
65c86f0f:	0f b6 fb             	movzbl %bl,%edi
65c86f12:	89 d3                	mov    %edx,%ebx
65c86f14:	c1 eb 18             	shr    $0x18,%ebx
65c86f17:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c86f1b:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c86f22:	0f b6 fe             	movzbl %dh,%edi
65c86f25:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c86f2c:	0f b6 fa             	movzbl %dl,%edi
65c86f2f:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c86f36:	31 d9                	xor    %ebx,%ecx
65c86f38:	89 cb                	mov    %ecx,%ebx
65c86f3a:	c1 eb 10             	shr    $0x10,%ebx
65c86f3d:	0f b6 fb             	movzbl %bl,%edi
65c86f40:	89 cb                	mov    %ecx,%ebx
65c86f42:	c1 eb 18             	shr    $0x18,%ebx
65c86f45:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c86f49:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c86f50:	0f b6 fd             	movzbl %ch,%edi
65c86f53:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c86f5a:	0f b6 f9             	movzbl %cl,%edi
65c86f5d:	33 50 1c             	xor    0x1c(%eax),%edx
65c86f60:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c86f67:	33 48 20             	xor    0x20(%eax),%ecx
65c86f6a:	31 da                	xor    %ebx,%edx
65c86f6c:	89 d3                	mov    %edx,%ebx
65c86f6e:	c1 eb 10             	shr    $0x10,%ebx
65c86f71:	0f b6 fb             	movzbl %bl,%edi
65c86f74:	89 d3                	mov    %edx,%ebx
65c86f76:	c1 eb 18             	shr    $0x18,%ebx
65c86f79:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c86f7d:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c86f84:	0f b6 fe             	movzbl %dh,%edi
65c86f87:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c86f8e:	0f b6 fa             	movzbl %dl,%edi
65c86f91:	33 50 24             	xor    0x24(%eax),%edx
65c86f94:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c86f9b:	31 d9                	xor    %ebx,%ecx
65c86f9d:	89 cb                	mov    %ecx,%ebx
65c86f9f:	c1 eb 10             	shr    $0x10,%ebx
65c86fa2:	0f b6 fb             	movzbl %bl,%edi
65c86fa5:	89 cb                	mov    %ecx,%ebx
65c86fa7:	c1 eb 18             	shr    $0x18,%ebx
65c86faa:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c86fae:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c86fb5:	0f b6 fd             	movzbl %ch,%edi
65c86fb8:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c86fbf:	0f b6 f9             	movzbl %cl,%edi
65c86fc2:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c86fc9:	31 da                	xor    %ebx,%edx
65c86fcb:	89 d3                	mov    %edx,%ebx
65c86fcd:	c1 eb 10             	shr    $0x10,%ebx
65c86fd0:	33 48 28             	xor    0x28(%eax),%ecx
65c86fd3:	0f b6 fb             	movzbl %bl,%edi
65c86fd6:	89 d3                	mov    %edx,%ebx
65c86fd8:	c1 eb 18             	shr    $0x18,%ebx
65c86fdb:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c86fdf:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c86fe6:	0f b6 fe             	movzbl %dh,%edi
65c86fe9:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c86ff0:	0f b6 fa             	movzbl %dl,%edi
65c86ff3:	33 50 2c             	xor    0x2c(%eax),%edx
65c86ff6:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c86ffd:	31 d9                	xor    %ebx,%ecx
65c86fff:	89 cb                	mov    %ecx,%ebx
65c87001:	c1 eb 10             	shr    $0x10,%ebx
65c87004:	0f b6 fb             	movzbl %bl,%edi
65c87007:	89 cb                	mov    %ecx,%ebx
65c87009:	c1 eb 18             	shr    $0x18,%ebx
65c8700c:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c87010:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c87017:	0f b6 fd             	movzbl %ch,%edi
65c8701a:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c87021:	0f b6 f9             	movzbl %cl,%edi
65c87024:	33 48 30             	xor    0x30(%eax),%ecx
65c87027:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c8702e:	31 da                	xor    %ebx,%edx
65c87030:	89 d3                	mov    %edx,%ebx
65c87032:	c1 eb 10             	shr    $0x10,%ebx
65c87035:	0f b6 fb             	movzbl %bl,%edi
65c87038:	89 d3                	mov    %edx,%ebx
65c8703a:	c1 eb 18             	shr    $0x18,%ebx
65c8703d:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c87041:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c87048:	0f b6 fe             	movzbl %dh,%edi
65c8704b:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c87052:	0f b6 fa             	movzbl %dl,%edi
65c87055:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c8705c:	31 d9                	xor    %ebx,%ecx
65c8705e:	89 cb                	mov    %ecx,%ebx
65c87060:	c1 eb 10             	shr    $0x10,%ebx
65c87063:	0f b6 fb             	movzbl %bl,%edi
65c87066:	89 cb                	mov    %ecx,%ebx
65c87068:	c1 eb 18             	shr    $0x18,%ebx
65c8706b:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c8706f:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c87076:	0f b6 fd             	movzbl %ch,%edi
65c87079:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c87080:	0f b6 f9             	movzbl %cl,%edi
65c87083:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c8708a:	33 50 34             	xor    0x34(%eax),%edx
65c8708d:	31 da                	xor    %ebx,%edx
65c8708f:	89 d3                	mov    %edx,%ebx
65c87091:	c1 eb 10             	shr    $0x10,%ebx
65c87094:	0f b6 fb             	movzbl %bl,%edi
65c87097:	89 d3                	mov    %edx,%ebx
65c87099:	c1 eb 18             	shr    $0x18,%ebx
65c8709c:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c870a0:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c870a7:	0f b6 fe             	movzbl %dh,%edi
65c870aa:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c870b1:	0f b6 fa             	movzbl %dl,%edi
65c870b4:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c870bb:	33 48 38             	xor    0x38(%eax),%ecx
65c870be:	83 c6 08             	add    $0x8,%esi
65c870c1:	33 50 3c             	xor    0x3c(%eax),%edx
65c870c4:	31 d9                	xor    %ebx,%ecx
65c870c6:	89 cb                	mov    %ecx,%ebx
65c870c8:	c1 eb 10             	shr    $0x10,%ebx
65c870cb:	0f b6 fb             	movzbl %bl,%edi
65c870ce:	89 cb                	mov    %ecx,%ebx
65c870d0:	c1 eb 18             	shr    $0x18,%ebx
65c870d3:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c870d7:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c870de:	0f b6 fd             	movzbl %ch,%edi
65c870e1:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c870e8:	0f b6 f9             	movzbl %cl,%edi
65c870eb:	33 48 40             	xor    0x40(%eax),%ecx
65c870ee:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c870f5:	31 da                	xor    %ebx,%edx
65c870f7:	89 d3                	mov    %edx,%ebx
65c870f9:	c1 eb 10             	shr    $0x10,%ebx
65c870fc:	0f b6 fb             	movzbl %bl,%edi
65c870ff:	89 d3                	mov    %edx,%ebx
65c87101:	c1 eb 18             	shr    $0x18,%ebx
65c87104:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
65c87108:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
65c8710f:	0f b6 fe             	movzbl %dh,%edi
65c87112:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
65c87119:	0f b6 fa             	movzbl %dl,%edi
65c8711c:	33 50 44             	xor    0x44(%eax),%edx
65c8711f:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
65c87126:	89 56 f8             	mov    %edx,-0x8(%esi)
65c87129:	31 cb                	xor    %ecx,%ebx
65c8712b:	89 5e fc             	mov    %ebx,-0x4(%esi)
65c8712e:	39 34 24             	cmp    %esi,(%esp)
65c87131:	89 dd                	mov    %ebx,%ebp
65c87133:	0f 85 d7 fc ff ff    	jne    65c86e10 <_bf_init+0x100>
65c87139:	8d b8 48 10 00 00    	lea    0x1048(%eax),%edi
65c8713f:	8b 34 24             	mov    (%esp),%esi
65c87142:	89 d9                	mov    %ebx,%ecx
65c87144:	89 3c 24             	mov    %edi,(%esp)
65c87147:	89 c7                	mov    %eax,%edi
65c87149:	8d ae 00 04 00 00    	lea    0x400(%esi),%ebp
65c8714f:	89 d0                	mov    %edx,%eax
65c87151:	33 07                	xor    (%edi),%eax
65c87153:	89 c3                	mov    %eax,%ebx
65c87155:	89 c2                	mov    %eax,%edx
65c87157:	c1 eb 10             	shr    $0x10,%ebx
65c8715a:	c1 ea 18             	shr    $0x18,%edx
65c8715d:	0f b6 db             	movzbl %bl,%ebx
65c87160:	8b 54 97 48          	mov    0x48(%edi,%edx,4),%edx
65c87164:	03 94 9f 48 04 00 00 	add    0x448(%edi,%ebx,4),%edx
65c8716b:	0f b6 dc             	movzbl %ah,%ebx
65c8716e:	33 94 9f 48 08 00 00 	xor    0x848(%edi,%ebx,4),%edx
65c87175:	0f b6 d8             	movzbl %al,%ebx
65c87178:	33 47 08             	xor    0x8(%edi),%eax
65c8717b:	03 94 9f 48 0c 00 00 	add    0xc48(%edi,%ebx,4),%edx
65c87182:	33 57 04             	xor    0x4(%edi),%edx
65c87185:	31 ca                	xor    %ecx,%edx
65c87187:	89 d1                	mov    %edx,%ecx
65c87189:	89 d3                	mov    %edx,%ebx
65c8718b:	c1 e9 10             	shr    $0x10,%ecx
65c8718e:	c1 eb 18             	shr    $0x18,%ebx
65c87191:	0f b6 c9             	movzbl %cl,%ecx
65c87194:	8b 5c 9f 48          	mov    0x48(%edi,%ebx,4),%ebx
65c87198:	03 9c 8f 48 04 00 00 	add    0x448(%edi,%ecx,4),%ebx
65c8719f:	0f b6 ce             	movzbl %dh,%ecx
65c871a2:	33 9c 8f 48 08 00 00 	xor    0x848(%edi,%ecx,4),%ebx
65c871a9:	0f b6 ca             	movzbl %dl,%ecx
65c871ac:	33 57 0c             	xor    0xc(%edi),%edx
65c871af:	03 9c 8f 48 0c 00 00 	add    0xc48(%edi,%ecx,4),%ebx
65c871b6:	31 d8                	xor    %ebx,%eax
65c871b8:	89 c3                	mov    %eax,%ebx
65c871ba:	89 c1                	mov    %eax,%ecx
65c871bc:	c1 eb 10             	shr    $0x10,%ebx
65c871bf:	c1 e9 18             	shr    $0x18,%ecx
65c871c2:	0f b6 db             	movzbl %bl,%ebx
65c871c5:	8b 4c 8f 48          	mov    0x48(%edi,%ecx,4),%ecx
65c871c9:	03 8c 9f 48 04 00 00 	add    0x448(%edi,%ebx,4),%ecx
65c871d0:	0f b6 dc             	movzbl %ah,%ebx
65c871d3:	33 8c 9f 48 08 00 00 	xor    0x848(%edi,%ebx,4),%ecx
65c871da:	0f b6 d8             	movzbl %al,%ebx
65c871dd:	33 47 10             	xor    0x10(%edi),%eax
65c871e0:	03 8c 9f 48 0c 00 00 	add    0xc48(%edi,%ebx,4),%ecx
65c871e7:	31 ca                	xor    %ecx,%edx
65c871e9:	89 d1                	mov    %edx,%ecx
65c871eb:	89 d3                	mov    %edx,%ebx
65c871ed:	c1 e9 10             	shr    $0x10,%ecx
65c871f0:	c1 eb 18             	shr    $0x18,%ebx
65c871f3:	0f b6 c9             	movzbl %cl,%ecx
65c871f6:	8b 5c 9f 48          	mov    0x48(%edi,%ebx,4),%ebx
65c871fa:	03 9c 8f 48 04 00 00 	add    0x448(%edi,%ecx,4),%ebx
65c87201:	0f b6 ce             	movzbl %dh,%ecx
65c87204:	33 9c 8f 48 08 00 00 	xor    0x848(%edi,%ecx,4),%ebx
65c8720b:	0f b6 ca             	movzbl %dl,%ecx
65c8720e:	03 9c 8f 48 0c 00 00 	add    0xc48(%edi,%ecx,4),%ebx
65c87215:	31 c3                	xor    %eax,%ebx
65c87217:	89 d8                	mov    %ebx,%eax
65c87219:	89 d9                	mov    %ebx,%ecx
65c8721b:	c1 e8 10             	shr    $0x10,%eax
65c8721e:	c1 e9 18             	shr    $0x18,%ecx
65c87221:	0f b6 c0             	movzbl %al,%eax
65c87224:	8b 4c 8f 48          	mov    0x48(%edi,%ecx,4),%ecx
65c87228:	03 8c 87 48 04 00 00 	add    0x448(%edi,%eax,4),%ecx
65c8722f:	0f b6 c7             	movzbl %bh,%eax
65c87232:	33 8c 87 48 08 00 00 	xor    0x848(%edi,%eax,4),%ecx
65c87239:	0f b6 c3             	movzbl %bl,%eax
65c8723c:	33 57 14             	xor    0x14(%edi),%edx
65c8723f:	03 8c 87 48 0c 00 00 	add    0xc48(%edi,%eax,4),%ecx
65c87246:	33 5f 18             	xor    0x18(%edi),%ebx
65c87249:	31 d1                	xor    %edx,%ecx
65c8724b:	89 ca                	mov    %ecx,%edx
65c8724d:	89 c8                	mov    %ecx,%eax
65c8724f:	c1 ea 10             	shr    $0x10,%edx
65c87252:	c1 e8 18             	shr    $0x18,%eax
65c87255:	0f b6 d2             	movzbl %dl,%edx
65c87258:	8b 44 87 48          	mov    0x48(%edi,%eax,4),%eax
65c8725c:	03 84 97 48 04 00 00 	add    0x448(%edi,%edx,4),%eax
65c87263:	0f b6 d5             	movzbl %ch,%edx
65c87266:	33 84 97 48 08 00 00 	xor    0x848(%edi,%edx,4),%eax
65c8726d:	0f b6 d1             	movzbl %cl,%edx
65c87270:	03 84 97 48 0c 00 00 	add    0xc48(%edi,%edx,4),%eax
65c87277:	31 d8                	xor    %ebx,%eax
65c87279:	89 c2                	mov    %eax,%edx
65c8727b:	89 c3                	mov    %eax,%ebx
65c8727d:	c1 ea 10             	shr    $0x10,%edx
65c87280:	c1 eb 18             	shr    $0x18,%ebx
65c87283:	0f b6 d2             	movzbl %dl,%edx
65c87286:	8b 5c 9f 48          	mov    0x48(%edi,%ebx,4),%ebx
65c8728a:	03 9c 97 48 04 00 00 	add    0x448(%edi,%edx,4),%ebx
65c87291:	0f b6 d4             	movzbl %ah,%edx
65c87294:	33 4f 1c             	xor    0x1c(%edi),%ecx
65c87297:	33 9c 97 48 08 00 00 	xor    0x848(%edi,%edx,4),%ebx
65c8729e:	0f b6 d0             	movzbl %al,%edx
65c872a1:	33 47 20             	xor    0x20(%edi),%eax
65c872a4:	03 9c 97 48 0c 00 00 	add    0xc48(%edi,%edx,4),%ebx
65c872ab:	31 cb                	xor    %ecx,%ebx
65c872ad:	89 d9                	mov    %ebx,%ecx
65c872af:	89 da                	mov    %ebx,%edx
65c872b1:	c1 e9 10             	shr    $0x10,%ecx
65c872b4:	c1 ea 18             	shr    $0x18,%edx
65c872b7:	0f b6 c9             	movzbl %cl,%ecx
65c872ba:	8b 54 97 48          	mov    0x48(%edi,%edx,4),%edx
65c872be:	03 94 8f 48 04 00 00 	add    0x448(%edi,%ecx,4),%edx
65c872c5:	0f b6 cf             	movzbl %bh,%ecx
65c872c8:	33 94 8f 48 08 00 00 	xor    0x848(%edi,%ecx,4),%edx
65c872cf:	0f b6 cb             	movzbl %bl,%ecx
65c872d2:	33 5f 24             	xor    0x24(%edi),%ebx
65c872d5:	03 94 8f 48 0c 00 00 	add    0xc48(%edi,%ecx,4),%edx
65c872dc:	31 c2                	xor    %eax,%edx
65c872de:	89 d0                	mov    %edx,%eax
65c872e0:	89 d1                	mov    %edx,%ecx
65c872e2:	c1 e8 10             	shr    $0x10,%eax
65c872e5:	c1 e9 18             	shr    $0x18,%ecx
65c872e8:	0f b6 c0             	movzbl %al,%eax
65c872eb:	8b 4c 8f 48          	mov    0x48(%edi,%ecx,4),%ecx
65c872ef:	03 8c 87 48 04 00 00 	add    0x448(%edi,%eax,4),%ecx
65c872f6:	0f b6 c6             	movzbl %dh,%eax
65c872f9:	33 8c 87 48 08 00 00 	xor    0x848(%edi,%eax,4),%ecx
65c87300:	0f b6 c2             	movzbl %dl,%eax
65c87303:	03 8c 87 48 0c 00 00 	add    0xc48(%edi,%eax,4),%ecx
65c8730a:	31 d9                	xor    %ebx,%ecx
65c8730c:	89 cb                	mov    %ecx,%ebx
65c8730e:	89 c8                	mov    %ecx,%eax
65c87310:	c1 eb 10             	shr    $0x10,%ebx
65c87313:	c1 e8 18             	shr    $0x18,%eax
65c87316:	33 57 28             	xor    0x28(%edi),%edx
65c87319:	0f b6 db             	movzbl %bl,%ebx
65c8731c:	8b 44 87 48          	mov    0x48(%edi,%eax,4),%eax
65c87320:	03 84 9f 48 04 00 00 	add    0x448(%edi,%ebx,4),%eax
65c87327:	0f b6 dd             	movzbl %ch,%ebx
65c8732a:	33 84 9f 48 08 00 00 	xor    0x848(%edi,%ebx,4),%eax
65c87331:	0f b6 d9             	movzbl %cl,%ebx
65c87334:	33 4f 2c             	xor    0x2c(%edi),%ecx
65c87337:	03 84 9f 48 0c 00 00 	add    0xc48(%edi,%ebx,4),%eax
65c8733e:	31 d0                	xor    %edx,%eax
65c87340:	89 c2                	mov    %eax,%edx
65c87342:	89 c3                	mov    %eax,%ebx
65c87344:	c1 ea 10             	shr    $0x10,%edx
65c87347:	c1 eb 18             	shr    $0x18,%ebx
65c8734a:	0f b6 d2             	movzbl %dl,%edx
65c8734d:	8b 5c 9f 48          	mov    0x48(%edi,%ebx,4),%ebx
65c87351:	03 9c 97 48 04 00 00 	add    0x448(%edi,%edx,4),%ebx
65c87358:	0f b6 d4             	movzbl %ah,%edx
65c8735b:	33 9c 97 48 08 00 00 	xor    0x848(%edi,%edx,4),%ebx
65c87362:	0f b6 d0             	movzbl %al,%edx
65c87365:	33 47 30             	xor    0x30(%edi),%eax
65c87368:	03 9c 97 48 0c 00 00 	add    0xc48(%edi,%edx,4),%ebx
65c8736f:	31 cb                	xor    %ecx,%ebx
65c87371:	89 d9                	mov    %ebx,%ecx
65c87373:	89 da                	mov    %ebx,%edx
65c87375:	c1 e9 10             	shr    $0x10,%ecx
65c87378:	c1 ea 18             	shr    $0x18,%edx
65c8737b:	0f b6 c9             	movzbl %cl,%ecx
65c8737e:	8b 54 97 48          	mov    0x48(%edi,%edx,4),%edx
65c87382:	03 94 8f 48 04 00 00 	add    0x448(%edi,%ecx,4),%edx
65c87389:	0f b6 cf             	movzbl %bh,%ecx
65c8738c:	33 94 8f 48 08 00 00 	xor    0x848(%edi,%ecx,4),%edx
65c87393:	0f b6 cb             	movzbl %bl,%ecx
65c87396:	03 94 8f 48 0c 00 00 	add    0xc48(%edi,%ecx,4),%edx
65c8739d:	31 c2                	xor    %eax,%edx
65c8739f:	89 d0                	mov    %edx,%eax
65c873a1:	89 d1                	mov    %edx,%ecx
65c873a3:	c1 e8 10             	shr    $0x10,%eax
65c873a6:	c1 e9 18             	shr    $0x18,%ecx
65c873a9:	0f b6 c0             	movzbl %al,%eax
65c873ac:	8b 4c 8f 48          	mov    0x48(%edi,%ecx,4),%ecx
65c873b0:	03 8c 87 48 04 00 00 	add    0x448(%edi,%eax,4),%ecx
65c873b7:	0f b6 c6             	movzbl %dh,%eax
65c873ba:	33 8c 87 48 08 00 00 	xor    0x848(%edi,%eax,4),%ecx
65c873c1:	0f b6 c2             	movzbl %dl,%eax
65c873c4:	03 8c 87 48 0c 00 00 	add    0xc48(%edi,%eax,4),%ecx
65c873cb:	33 5f 34             	xor    0x34(%edi),%ebx
65c873ce:	31 d9                	xor    %ebx,%ecx
65c873d0:	89 cb                	mov    %ecx,%ebx
65c873d2:	89 c8                	mov    %ecx,%eax
65c873d4:	c1 eb 10             	shr    $0x10,%ebx
65c873d7:	c1 e8 18             	shr    $0x18,%eax
65c873da:	0f b6 db             	movzbl %bl,%ebx
65c873dd:	8b 44 87 48          	mov    0x48(%edi,%eax,4),%eax
65c873e1:	03 84 9f 48 04 00 00 	add    0x448(%edi,%ebx,4),%eax
65c873e8:	0f b6 dd             	movzbl %ch,%ebx
65c873eb:	33 84 9f 48 08 00 00 	xor    0x848(%edi,%ebx,4),%eax
65c873f2:	0f b6 d9             	movzbl %cl,%ebx
65c873f5:	03 84 9f 48 0c 00 00 	add    0xc48(%edi,%ebx,4),%eax
65c873fc:	33 57 38             	xor    0x38(%edi),%edx
65c873ff:	83 c6 08             	add    $0x8,%esi
65c87402:	33 4f 3c             	xor    0x3c(%edi),%ecx
65c87405:	31 c2                	xor    %eax,%edx
65c87407:	89 d3                	mov    %edx,%ebx
65c87409:	89 d0                	mov    %edx,%eax
65c8740b:	c1 eb 10             	shr    $0x10,%ebx
65c8740e:	c1 e8 18             	shr    $0x18,%eax
65c87411:	0f b6 db             	movzbl %bl,%ebx
65c87414:	8b 44 87 48          	mov    0x48(%edi,%eax,4),%eax
65c87418:	03 84 9f 48 04 00 00 	add    0x448(%edi,%ebx,4),%eax
65c8741f:	0f b6 de             	movzbl %dh,%ebx
65c87422:	33 84 9f 48 08 00 00 	xor    0x848(%edi,%ebx,4),%eax
65c87429:	0f b6 da             	movzbl %dl,%ebx
65c8742c:	33 57 40             	xor    0x40(%edi),%edx
65c8742f:	03 84 9f 48 0c 00 00 	add    0xc48(%edi,%ebx,4),%eax
65c87436:	31 c8                	xor    %ecx,%eax
65c87438:	89 c3                	mov    %eax,%ebx
65c8743a:	89 c1                	mov    %eax,%ecx
65c8743c:	c1 eb 10             	shr    $0x10,%ebx
65c8743f:	c1 e9 18             	shr    $0x18,%ecx
65c87442:	0f b6 db             	movzbl %bl,%ebx
65c87445:	8b 4c 8f 48          	mov    0x48(%edi,%ecx,4),%ecx
65c87449:	03 8c 9f 48 04 00 00 	add    0x448(%edi,%ebx,4),%ecx
65c87450:	0f b6 dc             	movzbl %ah,%ebx
65c87453:	33 8c 9f 48 08 00 00 	xor    0x848(%edi,%ebx,4),%ecx
65c8745a:	0f b6 d8             	movzbl %al,%ebx
65c8745d:	33 47 44             	xor    0x44(%edi),%eax
65c87460:	03 8c 9f 48 0c 00 00 	add    0xc48(%edi,%ebx,4),%ecx
65c87467:	89 46 f8             	mov    %eax,-0x8(%esi)
65c8746a:	31 d1                	xor    %edx,%ecx
65c8746c:	89 4e fc             	mov    %ecx,-0x4(%esi)
65c8746f:	39 f5                	cmp    %esi,%ebp
65c87471:	0f 85 da fc ff ff    	jne    65c87151 <_bf_init+0x441>
65c87477:	39 2c 24             	cmp    %ebp,(%esp)
65c8747a:	89 c2                	mov    %eax,%edx
65c8747c:	89 ee                	mov    %ebp,%esi
65c8747e:	0f 85 c5 fc ff ff    	jne    65c87149 <_bf_init+0x439>
65c87484:	83 c4 04             	add    $0x4,%esp
65c87487:	5b                   	pop    %ebx
65c87488:	5e                   	pop    %esi
65c87489:	5f                   	pop    %edi
65c8748a:	5d                   	pop    %ebp
65c8748b:	c3                   	ret
65c8748c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c87490 <_bf_encrypt_buffer>:
65c87490:	55                   	push   %ebp
65c87491:	57                   	push   %edi
65c87492:	56                   	push   %esi
65c87493:	53                   	push   %ebx
65c87494:	83 ec 04             	sub    $0x4,%esp
65c87497:	8b 44 24 20          	mov    0x20(%esp),%eax
65c8749b:	8b 5c 24 18          	mov    0x18(%esp),%ebx
65c8749f:	c1 e8 02             	shr    $0x2,%eax
65c874a2:	85 c0                	test   %eax,%eax
65c874a4:	89 04 24             	mov    %eax,(%esp)
65c874a7:	0f 84 50 03 00 00    	je     65c877fd <_bf_encrypt_buffer+0x36d>
65c874ad:	8b 74 24 1c          	mov    0x1c(%esp),%esi
65c874b1:	31 d2                	xor    %edx,%edx
65c874b3:	31 ff                	xor    %edi,%edi
65c874b5:	31 c9                	xor    %ecx,%ecx
65c874b7:	89 d5                	mov    %edx,%ebp
65c874b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c874c0:	8b 16                	mov    (%esi),%edx
65c874c2:	33 4e 04             	xor    0x4(%esi),%ecx
65c874c5:	31 ea                	xor    %ebp,%edx
65c874c7:	0f ca                	bswap  %edx
65c874c9:	33 13                	xor    (%ebx),%edx
65c874cb:	89 c8                	mov    %ecx,%eax
65c874cd:	0f c8                	bswap  %eax
65c874cf:	33 43 04             	xor    0x4(%ebx),%eax
65c874d2:	89 d1                	mov    %edx,%ecx
65c874d4:	c1 e9 10             	shr    $0x10,%ecx
65c874d7:	0f b6 e9             	movzbl %cl,%ebp
65c874da:	89 d1                	mov    %edx,%ecx
65c874dc:	c1 e9 18             	shr    $0x18,%ecx
65c874df:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
65c874e3:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
65c874ea:	0f b6 ee             	movzbl %dh,%ebp
65c874ed:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
65c874f4:	0f b6 ea             	movzbl %dl,%ebp
65c874f7:	33 53 08             	xor    0x8(%ebx),%edx
65c874fa:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
65c87501:	31 c8                	xor    %ecx,%eax
65c87503:	89 c1                	mov    %eax,%ecx
65c87505:	c1 e9 10             	shr    $0x10,%ecx
65c87508:	0f b6 e9             	movzbl %cl,%ebp
65c8750b:	89 c1                	mov    %eax,%ecx
65c8750d:	c1 e9 18             	shr    $0x18,%ecx
65c87510:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
65c87514:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
65c8751b:	0f b6 ec             	movzbl %ah,%ebp
65c8751e:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
65c87525:	0f b6 e8             	movzbl %al,%ebp
65c87528:	33 43 0c             	xor    0xc(%ebx),%eax
65c8752b:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
65c87532:	31 ca                	xor    %ecx,%edx
65c87534:	89 d1                	mov    %edx,%ecx
65c87536:	c1 e9 10             	shr    $0x10,%ecx
65c87539:	0f b6 e9             	movzbl %cl,%ebp
65c8753c:	89 d1                	mov    %edx,%ecx
65c8753e:	c1 e9 18             	shr    $0x18,%ecx
65c87541:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
65c87545:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
65c8754c:	0f b6 ee             	movzbl %dh,%ebp
65c8754f:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
65c87556:	0f b6 ea             	movzbl %dl,%ebp
65c87559:	33 53 10             	xor    0x10(%ebx),%edx
65c8755c:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
65c87563:	31 c8                	xor    %ecx,%eax
65c87565:	89 c1                	mov    %eax,%ecx
65c87567:	c1 e9 10             	shr    $0x10,%ecx
65c8756a:	0f b6 e9             	movzbl %cl,%ebp
65c8756d:	89 c1                	mov    %eax,%ecx
65c8756f:	c1 e9 18             	shr    $0x18,%ecx
65c87572:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
65c87576:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
65c8757d:	0f b6 ec             	movzbl %ah,%ebp
65c87580:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
65c87587:	0f b6 e8             	movzbl %al,%ebp
65c8758a:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
65c87591:	31 ca                	xor    %ecx,%edx
65c87593:	89 d1                	mov    %edx,%ecx
65c87595:	c1 e9 10             	shr    $0x10,%ecx
65c87598:	0f b6 e9             	movzbl %cl,%ebp
65c8759b:	89 d1                	mov    %edx,%ecx
65c8759d:	c1 e9 18             	shr    $0x18,%ecx
65c875a0:	33 43 14             	xor    0x14(%ebx),%eax
65c875a3:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
65c875a7:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
65c875ae:	0f b6 ee             	movzbl %dh,%ebp
65c875b1:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
65c875b8:	0f b6 ea             	movzbl %dl,%ebp
65c875bb:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
65c875c2:	31 c8                	xor    %ecx,%eax
65c875c4:	89 c1                	mov    %eax,%ecx
65c875c6:	c1 e9 10             	shr    $0x10,%ecx
65c875c9:	0f b6 e9             	movzbl %cl,%ebp
65c875cc:	89 c1                	mov    %eax,%ecx
65c875ce:	c1 e9 18             	shr    $0x18,%ecx
65c875d1:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
65c875d5:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
65c875dc:	0f b6 ec             	movzbl %ah,%ebp
65c875df:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
65c875e6:	0f b6 e8             	movzbl %al,%ebp
65c875e9:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
65c875f0:	33 53 18             	xor    0x18(%ebx),%edx
65c875f3:	33 43 1c             	xor    0x1c(%ebx),%eax
65c875f6:	31 ca                	xor    %ecx,%edx
65c875f8:	89 d1                	mov    %edx,%ecx
65c875fa:	c1 e9 10             	shr    $0x10,%ecx
65c875fd:	0f b6 e9             	movzbl %cl,%ebp
65c87600:	89 d1                	mov    %edx,%ecx
65c87602:	c1 e9 18             	shr    $0x18,%ecx
65c87605:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
65c87609:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
65c87610:	0f b6 ee             	movzbl %dh,%ebp
65c87613:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
65c8761a:	0f b6 ea             	movzbl %dl,%ebp
65c8761d:	33 53 20             	xor    0x20(%ebx),%edx
65c87620:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
65c87627:	31 c1                	xor    %eax,%ecx
65c87629:	89 c8                	mov    %ecx,%eax
65c8762b:	c1 e8 10             	shr    $0x10,%eax
65c8762e:	0f b6 e8             	movzbl %al,%ebp
65c87631:	89 c8                	mov    %ecx,%eax
65c87633:	c1 e8 18             	shr    $0x18,%eax
65c87636:	8b 44 83 48          	mov    0x48(%ebx,%eax,4),%eax
65c8763a:	03 84 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%eax
65c87641:	0f b6 ed             	movzbl %ch,%ebp
65c87644:	33 84 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%eax
65c8764b:	0f b6 e9             	movzbl %cl,%ebp
65c8764e:	03 84 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%eax
65c87655:	31 c2                	xor    %eax,%edx
65c87657:	89 d0                	mov    %edx,%eax
65c87659:	c1 e8 10             	shr    $0x10,%eax
65c8765c:	0f b6 e8             	movzbl %al,%ebp
65c8765f:	89 d0                	mov    %edx,%eax
65c87661:	c1 e8 18             	shr    $0x18,%eax
65c87664:	8b 44 83 48          	mov    0x48(%ebx,%eax,4),%eax
65c87668:	03 84 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%eax
65c8766f:	0f b6 ee             	movzbl %dh,%ebp
65c87672:	33 84 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%eax
65c87679:	0f b6 ea             	movzbl %dl,%ebp
65c8767c:	03 84 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%eax
65c87683:	33 4b 24             	xor    0x24(%ebx),%ecx
65c87686:	33 53 28             	xor    0x28(%ebx),%edx
65c87689:	31 c8                	xor    %ecx,%eax
65c8768b:	89 c1                	mov    %eax,%ecx
65c8768d:	c1 e9 10             	shr    $0x10,%ecx
65c87690:	0f b6 e9             	movzbl %cl,%ebp
65c87693:	89 c1                	mov    %eax,%ecx
65c87695:	c1 e9 18             	shr    $0x18,%ecx
65c87698:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
65c8769c:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
65c876a3:	0f b6 ec             	movzbl %ah,%ebp
65c876a6:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
65c876ad:	0f b6 e8             	movzbl %al,%ebp
65c876b0:	33 43 2c             	xor    0x2c(%ebx),%eax
65c876b3:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
65c876ba:	31 d1                	xor    %edx,%ecx
65c876bc:	89 ca                	mov    %ecx,%edx
65c876be:	c1 ea 10             	shr    $0x10,%edx
65c876c1:	0f b6 ea             	movzbl %dl,%ebp
65c876c4:	89 ca                	mov    %ecx,%edx
65c876c6:	c1 ea 18             	shr    $0x18,%edx
65c876c9:	8b 54 93 48          	mov    0x48(%ebx,%edx,4),%edx
65c876cd:	03 94 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%edx
65c876d4:	0f b6 ed             	movzbl %ch,%ebp
65c876d7:	33 94 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%edx
65c876de:	0f b6 e9             	movzbl %cl,%ebp
65c876e1:	33 4b 30             	xor    0x30(%ebx),%ecx
65c876e4:	03 94 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%edx
65c876eb:	31 d0                	xor    %edx,%eax
65c876ed:	89 c2                	mov    %eax,%edx
65c876ef:	c1 ea 10             	shr    $0x10,%edx
65c876f2:	0f b6 ea             	movzbl %dl,%ebp
65c876f5:	89 c2                	mov    %eax,%edx
65c876f7:	c1 ea 18             	shr    $0x18,%edx
65c876fa:	8b 54 93 48          	mov    0x48(%ebx,%edx,4),%edx
65c876fe:	03 94 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%edx
65c87705:	0f b6 ec             	movzbl %ah,%ebp
65c87708:	33 94 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%edx
65c8770f:	0f b6 e8             	movzbl %al,%ebp
65c87712:	03 94 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%edx
65c87719:	31 d1                	xor    %edx,%ecx
65c8771b:	89 ca                	mov    %ecx,%edx
65c8771d:	c1 ea 10             	shr    $0x10,%edx
65c87720:	0f b6 ea             	movzbl %dl,%ebp
65c87723:	89 ca                	mov    %ecx,%edx
65c87725:	c1 ea 18             	shr    $0x18,%edx
65c87728:	8b 54 93 48          	mov    0x48(%ebx,%edx,4),%edx
65c8772c:	03 94 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%edx
65c87733:	0f b6 ed             	movzbl %ch,%ebp
65c87736:	33 94 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%edx
65c8773d:	0f b6 e9             	movzbl %cl,%ebp
65c87740:	33 43 34             	xor    0x34(%ebx),%eax
65c87743:	03 94 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%edx
65c8774a:	31 d0                	xor    %edx,%eax
65c8774c:	89 c2                	mov    %eax,%edx
65c8774e:	c1 ea 10             	shr    $0x10,%edx
65c87751:	0f b6 ea             	movzbl %dl,%ebp
65c87754:	89 c2                	mov    %eax,%edx
65c87756:	c1 ea 18             	shr    $0x18,%edx
65c87759:	8b 54 93 48          	mov    0x48(%ebx,%edx,4),%edx
65c8775d:	03 94 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%edx
65c87764:	0f b6 ec             	movzbl %ah,%ebp
65c87767:	33 94 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%edx
65c8776e:	0f b6 e8             	movzbl %al,%ebp
65c87771:	33 4b 38             	xor    0x38(%ebx),%ecx
65c87774:	03 94 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%edx
65c8777b:	33 43 3c             	xor    0x3c(%ebx),%eax
65c8777e:	83 c7 02             	add    $0x2,%edi
65c87781:	83 c6 08             	add    $0x8,%esi
65c87784:	31 d1                	xor    %edx,%ecx
65c87786:	89 ca                	mov    %ecx,%edx
65c87788:	c1 ea 10             	shr    $0x10,%edx
65c8778b:	0f b6 ea             	movzbl %dl,%ebp
65c8778e:	89 ca                	mov    %ecx,%edx
65c87790:	c1 ea 18             	shr    $0x18,%edx
65c87793:	8b 54 93 48          	mov    0x48(%ebx,%edx,4),%edx
65c87797:	03 94 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%edx
65c8779e:	0f b6 ed             	movzbl %ch,%ebp
65c877a1:	33 94 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%edx
65c877a8:	0f b6 e9             	movzbl %cl,%ebp
65c877ab:	33 4b 40             	xor    0x40(%ebx),%ecx
65c877ae:	03 94 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%edx
65c877b5:	31 d0                	xor    %edx,%eax
65c877b7:	89 c2                	mov    %eax,%edx
65c877b9:	c1 ea 10             	shr    $0x10,%edx
65c877bc:	0f b6 ea             	movzbl %dl,%ebp
65c877bf:	89 c2                	mov    %eax,%edx
65c877c1:	c1 ea 18             	shr    $0x18,%edx
65c877c4:	8b 54 93 48          	mov    0x48(%ebx,%edx,4),%edx
65c877c8:	03 94 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%edx
65c877cf:	0f b6 ec             	movzbl %ah,%ebp
65c877d2:	33 94 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%edx
65c877d9:	0f b6 e8             	movzbl %al,%ebp
65c877dc:	33 43 44             	xor    0x44(%ebx),%eax
65c877df:	03 94 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%edx
65c877e6:	0f c8                	bswap  %eax
65c877e8:	31 d1                	xor    %edx,%ecx
65c877ea:	89 46 f8             	mov    %eax,-0x8(%esi)
65c877ed:	89 c5                	mov    %eax,%ebp
65c877ef:	0f c9                	bswap  %ecx
65c877f1:	89 4e fc             	mov    %ecx,-0x4(%esi)
65c877f4:	39 3c 24             	cmp    %edi,(%esp)
65c877f7:	0f 87 c3 fc ff ff    	ja     65c874c0 <_bf_encrypt_buffer+0x30>
65c877fd:	83 c4 04             	add    $0x4,%esp
65c87800:	5b                   	pop    %ebx
65c87801:	5e                   	pop    %esi
65c87802:	5f                   	pop    %edi
65c87803:	5d                   	pop    %ebp
65c87804:	c3                   	ret
65c87805:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c87809:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c87810 <_bf_decrypt_buffer>:
65c87810:	55                   	push   %ebp
65c87811:	57                   	push   %edi
65c87812:	56                   	push   %esi
65c87813:	53                   	push   %ebx
65c87814:	83 ec 14             	sub    $0x14,%esp
65c87817:	8b 44 24 30          	mov    0x30(%esp),%eax
65c8781b:	8b 74 24 28          	mov    0x28(%esp),%esi
65c8781f:	c1 e8 02             	shr    $0x2,%eax
65c87822:	85 c0                	test   %eax,%eax
65c87824:	89 44 24 10          	mov    %eax,0x10(%esp)
65c87828:	0f 84 78 03 00 00    	je     65c87ba6 <_bf_decrypt_buffer+0x396>
65c8782e:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
65c87832:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c87839:	00 
65c8783a:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c87841:	00 
65c87842:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
65c87849:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c87850:	8b 0f                	mov    (%edi),%ecx
65c87852:	8b 47 04             	mov    0x4(%edi),%eax
65c87855:	89 ca                	mov    %ecx,%edx
65c87857:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c8785b:	0f c8                	bswap  %eax
65c8785d:	0f ca                	bswap  %edx
65c8785f:	33 56 44             	xor    0x44(%esi),%edx
65c87862:	33 46 40             	xor    0x40(%esi),%eax
65c87865:	89 d3                	mov    %edx,%ebx
65c87867:	c1 eb 10             	shr    $0x10,%ebx
65c8786a:	0f b6 eb             	movzbl %bl,%ebp
65c8786d:	89 d3                	mov    %edx,%ebx
65c8786f:	c1 eb 18             	shr    $0x18,%ebx
65c87872:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c87876:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c8787d:	0f b6 ee             	movzbl %dh,%ebp
65c87880:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c87887:	0f b6 ea             	movzbl %dl,%ebp
65c8788a:	33 56 3c             	xor    0x3c(%esi),%edx
65c8788d:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c87894:	31 d8                	xor    %ebx,%eax
65c87896:	89 c3                	mov    %eax,%ebx
65c87898:	c1 eb 10             	shr    $0x10,%ebx
65c8789b:	0f b6 eb             	movzbl %bl,%ebp
65c8789e:	89 c3                	mov    %eax,%ebx
65c878a0:	c1 eb 18             	shr    $0x18,%ebx
65c878a3:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c878a7:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c878ae:	0f b6 ec             	movzbl %ah,%ebp
65c878b1:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c878b8:	0f b6 e8             	movzbl %al,%ebp
65c878bb:	33 46 38             	xor    0x38(%esi),%eax
65c878be:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c878c5:	31 da                	xor    %ebx,%edx
65c878c7:	89 d3                	mov    %edx,%ebx
65c878c9:	c1 eb 10             	shr    $0x10,%ebx
65c878cc:	0f b6 eb             	movzbl %bl,%ebp
65c878cf:	89 d3                	mov    %edx,%ebx
65c878d1:	c1 eb 18             	shr    $0x18,%ebx
65c878d4:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c878d8:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c878df:	0f b6 ee             	movzbl %dh,%ebp
65c878e2:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c878e9:	0f b6 ea             	movzbl %dl,%ebp
65c878ec:	33 56 34             	xor    0x34(%esi),%edx
65c878ef:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c878f6:	31 d8                	xor    %ebx,%eax
65c878f8:	89 c3                	mov    %eax,%ebx
65c878fa:	c1 eb 10             	shr    $0x10,%ebx
65c878fd:	0f b6 eb             	movzbl %bl,%ebp
65c87900:	89 c3                	mov    %eax,%ebx
65c87902:	c1 eb 18             	shr    $0x18,%ebx
65c87905:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c87909:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c87910:	0f b6 ec             	movzbl %ah,%ebp
65c87913:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c8791a:	0f b6 e8             	movzbl %al,%ebp
65c8791d:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c87924:	31 da                	xor    %ebx,%edx
65c87926:	89 d3                	mov    %edx,%ebx
65c87928:	c1 eb 10             	shr    $0x10,%ebx
65c8792b:	0f b6 eb             	movzbl %bl,%ebp
65c8792e:	89 d3                	mov    %edx,%ebx
65c87930:	c1 eb 18             	shr    $0x18,%ebx
65c87933:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c87937:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c8793e:	0f b6 ee             	movzbl %dh,%ebp
65c87941:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c87948:	0f b6 ea             	movzbl %dl,%ebp
65c8794b:	33 46 30             	xor    0x30(%esi),%eax
65c8794e:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c87955:	31 d8                	xor    %ebx,%eax
65c87957:	89 c3                	mov    %eax,%ebx
65c87959:	c1 eb 10             	shr    $0x10,%ebx
65c8795c:	0f b6 eb             	movzbl %bl,%ebp
65c8795f:	89 c3                	mov    %eax,%ebx
65c87961:	c1 eb 18             	shr    $0x18,%ebx
65c87964:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c87968:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c8796f:	0f b6 ec             	movzbl %ah,%ebp
65c87972:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c87979:	0f b6 e8             	movzbl %al,%ebp
65c8797c:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c87983:	33 56 2c             	xor    0x2c(%esi),%edx
65c87986:	33 46 28             	xor    0x28(%esi),%eax
65c87989:	31 da                	xor    %ebx,%edx
65c8798b:	89 d3                	mov    %edx,%ebx
65c8798d:	c1 eb 10             	shr    $0x10,%ebx
65c87990:	0f b6 eb             	movzbl %bl,%ebp
65c87993:	89 d3                	mov    %edx,%ebx
65c87995:	c1 eb 18             	shr    $0x18,%ebx
65c87998:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c8799c:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c879a3:	0f b6 ee             	movzbl %dh,%ebp
65c879a6:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c879ad:	0f b6 ea             	movzbl %dl,%ebp
65c879b0:	33 56 24             	xor    0x24(%esi),%edx
65c879b3:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c879ba:	31 d8                	xor    %ebx,%eax
65c879bc:	89 c3                	mov    %eax,%ebx
65c879be:	c1 eb 10             	shr    $0x10,%ebx
65c879c1:	0f b6 eb             	movzbl %bl,%ebp
65c879c4:	89 c3                	mov    %eax,%ebx
65c879c6:	c1 eb 18             	shr    $0x18,%ebx
65c879c9:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c879cd:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c879d4:	0f b6 ec             	movzbl %ah,%ebp
65c879d7:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c879de:	0f b6 e8             	movzbl %al,%ebp
65c879e1:	33 46 20             	xor    0x20(%esi),%eax
65c879e4:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c879eb:	31 d3                	xor    %edx,%ebx
65c879ed:	89 da                	mov    %ebx,%edx
65c879ef:	c1 ea 10             	shr    $0x10,%edx
65c879f2:	0f b6 ea             	movzbl %dl,%ebp
65c879f5:	89 da                	mov    %ebx,%edx
65c879f7:	c1 ea 18             	shr    $0x18,%edx
65c879fa:	8b 54 96 48          	mov    0x48(%esi,%edx,4),%edx
65c879fe:	03 94 ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%edx
65c87a05:	0f b6 ef             	movzbl %bh,%ebp
65c87a08:	33 94 ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%edx
65c87a0f:	0f b6 eb             	movzbl %bl,%ebp
65c87a12:	03 94 ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%edx
65c87a19:	31 d0                	xor    %edx,%eax
65c87a1b:	89 c2                	mov    %eax,%edx
65c87a1d:	c1 ea 10             	shr    $0x10,%edx
65c87a20:	33 5e 1c             	xor    0x1c(%esi),%ebx
65c87a23:	0f b6 ea             	movzbl %dl,%ebp
65c87a26:	89 c2                	mov    %eax,%edx
65c87a28:	c1 ea 18             	shr    $0x18,%edx
65c87a2b:	8b 54 96 48          	mov    0x48(%esi,%edx,4),%edx
65c87a2f:	03 94 ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%edx
65c87a36:	0f b6 ec             	movzbl %ah,%ebp
65c87a39:	33 94 ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%edx
65c87a40:	0f b6 e8             	movzbl %al,%ebp
65c87a43:	33 46 18             	xor    0x18(%esi),%eax
65c87a46:	03 94 ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%edx
65c87a4d:	31 da                	xor    %ebx,%edx
65c87a4f:	89 d3                	mov    %edx,%ebx
65c87a51:	c1 eb 10             	shr    $0x10,%ebx
65c87a54:	0f b6 eb             	movzbl %bl,%ebp
65c87a57:	89 d3                	mov    %edx,%ebx
65c87a59:	c1 eb 18             	shr    $0x18,%ebx
65c87a5c:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c87a60:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c87a67:	0f b6 ee             	movzbl %dh,%ebp
65c87a6a:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c87a71:	0f b6 ea             	movzbl %dl,%ebp
65c87a74:	33 56 14             	xor    0x14(%esi),%edx
65c87a77:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c87a7e:	31 d8                	xor    %ebx,%eax
65c87a80:	89 c3                	mov    %eax,%ebx
65c87a82:	c1 eb 10             	shr    $0x10,%ebx
65c87a85:	0f b6 eb             	movzbl %bl,%ebp
65c87a88:	89 c3                	mov    %eax,%ebx
65c87a8a:	c1 eb 18             	shr    $0x18,%ebx
65c87a8d:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c87a91:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c87a98:	0f b6 ec             	movzbl %ah,%ebp
65c87a9b:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c87aa2:	0f b6 e8             	movzbl %al,%ebp
65c87aa5:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c87aac:	31 da                	xor    %ebx,%edx
65c87aae:	89 d3                	mov    %edx,%ebx
65c87ab0:	c1 eb 10             	shr    $0x10,%ebx
65c87ab3:	0f b6 eb             	movzbl %bl,%ebp
65c87ab6:	89 d3                	mov    %edx,%ebx
65c87ab8:	c1 eb 18             	shr    $0x18,%ebx
65c87abb:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c87abf:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c87ac6:	0f b6 ee             	movzbl %dh,%ebp
65c87ac9:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c87ad0:	0f b6 ea             	movzbl %dl,%ebp
65c87ad3:	33 46 10             	xor    0x10(%esi),%eax
65c87ad6:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c87add:	31 d8                	xor    %ebx,%eax
65c87adf:	89 c3                	mov    %eax,%ebx
65c87ae1:	c1 eb 10             	shr    $0x10,%ebx
65c87ae4:	0f b6 eb             	movzbl %bl,%ebp
65c87ae7:	89 c3                	mov    %eax,%ebx
65c87ae9:	c1 eb 18             	shr    $0x18,%ebx
65c87aec:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c87af0:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c87af7:	0f b6 ec             	movzbl %ah,%ebp
65c87afa:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c87b01:	0f b6 e8             	movzbl %al,%ebp
65c87b04:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c87b0b:	33 56 0c             	xor    0xc(%esi),%edx
65c87b0e:	83 c7 08             	add    $0x8,%edi
65c87b11:	33 46 08             	xor    0x8(%esi),%eax
65c87b14:	83 04 24 02          	addl   $0x2,(%esp)
65c87b18:	31 da                	xor    %ebx,%edx
65c87b1a:	89 d3                	mov    %edx,%ebx
65c87b1c:	c1 eb 10             	shr    $0x10,%ebx
65c87b1f:	0f b6 eb             	movzbl %bl,%ebp
65c87b22:	89 d3                	mov    %edx,%ebx
65c87b24:	c1 eb 18             	shr    $0x18,%ebx
65c87b27:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c87b2b:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c87b32:	0f b6 ee             	movzbl %dh,%ebp
65c87b35:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c87b3c:	0f b6 ea             	movzbl %dl,%ebp
65c87b3f:	33 56 04             	xor    0x4(%esi),%edx
65c87b42:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c87b49:	31 d8                	xor    %ebx,%eax
65c87b4b:	89 c3                	mov    %eax,%ebx
65c87b4d:	c1 eb 10             	shr    $0x10,%ebx
65c87b50:	0f b6 eb             	movzbl %bl,%ebp
65c87b53:	89 c3                	mov    %eax,%ebx
65c87b55:	c1 eb 18             	shr    $0x18,%ebx
65c87b58:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
65c87b5c:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
65c87b63:	0f b6 ec             	movzbl %ah,%ebp
65c87b66:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
65c87b6d:	0f b6 e8             	movzbl %al,%ebp
65c87b70:	33 06                	xor    (%esi),%eax
65c87b72:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
65c87b79:	0f c8                	bswap  %eax
65c87b7b:	33 44 24 08          	xor    0x8(%esp),%eax
65c87b7f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
65c87b83:	31 d3                	xor    %edx,%ebx
65c87b85:	8b 14 24             	mov    (%esp),%edx
65c87b88:	0f cb                	bswap  %ebx
65c87b8a:	33 5c 24 04          	xor    0x4(%esp),%ebx
65c87b8e:	89 47 f8             	mov    %eax,-0x8(%edi)
65c87b91:	8b 44 24 0c          	mov    0xc(%esp),%eax
65c87b95:	89 5f fc             	mov    %ebx,-0x4(%edi)
65c87b98:	39 54 24 10          	cmp    %edx,0x10(%esp)
65c87b9c:	89 44 24 04          	mov    %eax,0x4(%esp)
65c87ba0:	0f 87 aa fc ff ff    	ja     65c87850 <_bf_decrypt_buffer+0x40>
65c87ba6:	83 c4 14             	add    $0x14,%esp
65c87ba9:	5b                   	pop    %ebx
65c87baa:	5e                   	pop    %esi
65c87bab:	5f                   	pop    %edi
65c87bac:	5d                   	pop    %ebp
65c87bad:	c3                   	ret
65c87bae:	90                   	nop
65c87baf:	90                   	nop

65c87bb0 <__crc32>:
65c87bb0:	53                   	push   %ebx
65c87bb1:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
65c87bb5:	85 db                	test   %ebx,%ebx
65c87bb7:	74 18                	je     65c87bd1 <__crc32+0x21>
65c87bb9:	8b 54 24 08          	mov    0x8(%esp),%edx
65c87bbd:	31 c0                	xor    %eax,%eax
65c87bbf:	01 d3                	add    %edx,%ebx
65c87bc1:	0f b6 0a             	movzbl (%edx),%ecx
65c87bc4:	83 c2 01             	add    $0x1,%edx
65c87bc7:	01 c8                	add    %ecx,%eax
65c87bc9:	d1 c0                	rol    %eax
65c87bcb:	39 d3                	cmp    %edx,%ebx
65c87bcd:	75 f2                	jne    65c87bc1 <__crc32+0x11>
65c87bcf:	5b                   	pop    %ebx
65c87bd0:	c3                   	ret
65c87bd1:	31 c0                	xor    %eax,%eax
65c87bd3:	5b                   	pop    %ebx
65c87bd4:	c3                   	ret
65c87bd5:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c87bd9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c87be0 <__crc32nl>:
65c87be0:	55                   	push   %ebp
65c87be1:	57                   	push   %edi
65c87be2:	56                   	push   %esi
65c87be3:	53                   	push   %ebx
65c87be4:	8b 74 24 18          	mov    0x18(%esp),%esi
65c87be8:	85 f6                	test   %esi,%esi
65c87bea:	74 30                	je     65c87c1c <__crc32nl+0x3c>
65c87bec:	8b 5c 24 14          	mov    0x14(%esp),%ebx
65c87bf0:	31 c0                	xor    %eax,%eax
65c87bf2:	01 de                	add    %ebx,%esi
65c87bf4:	0f b6 13             	movzbl (%ebx),%edx
65c87bf7:	89 d1                	mov    %edx,%ecx
65c87bf9:	01 c2                	add    %eax,%edx
65c87bfb:	d1 c2                	rol    %edx
65c87bfd:	80 f9 0d             	cmp    $0xd,%cl
65c87c00:	89 d5                	mov    %edx,%ebp
65c87c02:	0f 94 c2             	sete   %dl
65c87c05:	80 f9 0a             	cmp    $0xa,%cl
65c87c08:	0f 94 c1             	sete   %cl
65c87c0b:	08 ca                	or     %cl,%dl
65c87c0d:	0f 44 c5             	cmove  %ebp,%eax
65c87c10:	83 c3 01             	add    $0x1,%ebx
65c87c13:	39 de                	cmp    %ebx,%esi
65c87c15:	75 dd                	jne    65c87bf4 <__crc32nl+0x14>
65c87c17:	5b                   	pop    %ebx
65c87c18:	5e                   	pop    %esi
65c87c19:	5f                   	pop    %edi
65c87c1a:	5d                   	pop    %ebp
65c87c1b:	c3                   	ret
65c87c1c:	31 c0                	xor    %eax,%eax
65c87c1e:	eb f7                	jmp    65c87c17 <__crc32nl+0x37>

65c87c20 <_CompressedStreamReadBits>:
65c87c20:	55                   	push   %ebp
65c87c21:	57                   	push   %edi
65c87c22:	56                   	push   %esi
65c87c23:	53                   	push   %ebx
65c87c24:	8b 4c 24 14          	mov    0x14(%esp),%ecx
65c87c28:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
65c87c2c:	0f b7 41 18          	movzwl 0x18(%ecx),%eax
65c87c30:	85 db                	test   %ebx,%ebx
65c87c32:	89 41 18             	mov    %eax,0x18(%ecx)
65c87c35:	74 6d                	je     65c87ca4 <_CompressedStreamReadBits+0x84>
65c87c37:	8b 51 1c             	mov    0x1c(%ecx),%edx
65c87c3a:	eb 15                	jmp    65c87c51 <_CompressedStreamReadBits+0x31>
65c87c3c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c87c40:	89 f3                	mov    %esi,%ebx
65c87c42:	83 ea 01             	sub    $0x1,%edx
65c87c45:	01 c0                	add    %eax,%eax
65c87c47:	85 db                	test   %ebx,%ebx
65c87c49:	89 41 18             	mov    %eax,0x18(%ecx)
65c87c4c:	89 51 1c             	mov    %edx,0x1c(%ecx)
65c87c4f:	74 53                	je     65c87ca4 <_CompressedStreamReadBits+0x84>
65c87c51:	85 d2                	test   %edx,%edx
65c87c53:	8d 73 ff             	lea    -0x1(%ebx),%esi
65c87c56:	75 e8                	jne    65c87c40 <_CompressedStreamReadBits+0x20>
65c87c58:	8b 51 04             	mov    0x4(%ecx),%edx
65c87c5b:	8b 79 0c             	mov    0xc(%ecx),%edi
65c87c5e:	8d 6a 01             	lea    0x1(%edx),%ebp
65c87c61:	89 69 04             	mov    %ebp,0x4(%ecx)
65c87c64:	0f b6 2c 17          	movzbl (%edi,%edx,1),%ebp
65c87c68:	c1 e5 08             	shl    $0x8,%ebp
65c87c6b:	09 e8                	or     %ebp,%eax
65c87c6d:	8d 6a 02             	lea    0x2(%edx),%ebp
65c87c70:	89 41 18             	mov    %eax,0x18(%ecx)
65c87c73:	89 69 04             	mov    %ebp,0x4(%ecx)
65c87c76:	0f b6 54 17 01       	movzbl 0x1(%edi,%edx,1),%edx
65c87c7b:	c7 41 1c 0f 00 00 00 	movl   $0xf,0x1c(%ecx)
65c87c82:	09 d0                	or     %edx,%eax
65c87c84:	01 c0                	add    %eax,%eax
65c87c86:	85 f6                	test   %esi,%esi
65c87c88:	89 41 18             	mov    %eax,0x18(%ecx)
65c87c8b:	74 17                	je     65c87ca4 <_CompressedStreamReadBits+0x84>
65c87c8d:	83 eb 02             	sub    $0x2,%ebx
65c87c90:	ba 0f 00 00 00       	mov    $0xf,%edx
65c87c95:	01 c0                	add    %eax,%eax
65c87c97:	83 ea 01             	sub    $0x1,%edx
65c87c9a:	85 db                	test   %ebx,%ebx
65c87c9c:	89 41 18             	mov    %eax,0x18(%ecx)
65c87c9f:	89 51 1c             	mov    %edx,0x1c(%ecx)
65c87ca2:	75 ad                	jne    65c87c51 <_CompressedStreamReadBits+0x31>
65c87ca4:	8b 54 24 18          	mov    0x18(%esp),%edx
65c87ca8:	c1 e8 10             	shr    $0x10,%eax
65c87cab:	89 02                	mov    %eax,(%edx)
65c87cad:	5b                   	pop    %ebx
65c87cae:	5e                   	pop    %esi
65c87caf:	5f                   	pop    %edi
65c87cb0:	5d                   	pop    %ebp
65c87cb1:	c3                   	ret
65c87cb2:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c87cb9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c87cc0 <_lzss_decompress>:
65c87cc0:	55                   	push   %ebp
65c87cc1:	57                   	push   %edi
65c87cc2:	31 ff                	xor    %edi,%edi
65c87cc4:	56                   	push   %esi
65c87cc5:	53                   	push   %ebx
65c87cc6:	be 04 00 00 00       	mov    $0x4,%esi
65c87ccb:	83 ec 20             	sub    $0x20,%esp
65c87cce:	8b 6c 24 34          	mov    0x34(%esp),%ebp
65c87cd2:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
65c87cd9:	0f b6 55 02          	movzbl 0x2(%ebp),%edx
65c87cdd:	0f b6 45 03          	movzbl 0x3(%ebp),%eax
65c87ce1:	0f b6 4d 01          	movzbl 0x1(%ebp),%ecx
65c87ce5:	c1 e2 08             	shl    $0x8,%edx
65c87ce8:	09 c2                	or     %eax,%edx
65c87cea:	89 d0                	mov    %edx,%eax
65c87cec:	c1 e0 10             	shl    $0x10,%eax
65c87cef:	89 44 24 08          	mov    %eax,0x8(%esp)
65c87cf3:	0f b6 45 00          	movzbl 0x0(%ebp),%eax
65c87cf7:	c1 e0 08             	shl    $0x8,%eax
65c87cfa:	09 c8                	or     %ecx,%eax
65c87cfc:	c1 e0 10             	shl    $0x10,%eax
65c87cff:	09 d0                	or     %edx,%eax
65c87d01:	89 44 24 14          	mov    %eax,0x14(%esp)
65c87d05:	3b 7c 24 14          	cmp    0x14(%esp),%edi
65c87d09:	0f 83 c4 00 00 00    	jae    65c87dd3 <_lzss_decompress+0x113>
65c87d0f:	8b 04 24             	mov    (%esp),%eax
65c87d12:	0f b7 4c 24 08       	movzwl 0x8(%esp),%ecx
65c87d17:	85 c0                	test   %eax,%eax
65c87d19:	0f 85 c1 00 00 00    	jne    65c87de0 <_lzss_decompress+0x120>
65c87d1f:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c87d24:	8d 5e 01             	lea    0x1(%esi),%ebx
65c87d27:	83 c6 02             	add    $0x2,%esi
65c87d2a:	c1 e0 08             	shl    $0x8,%eax
65c87d2d:	89 c2                	mov    %eax,%edx
65c87d2f:	0f b6 44 1d 00       	movzbl 0x0(%ebp,%ebx,1),%eax
65c87d34:	09 d0                	or     %edx,%eax
65c87d36:	09 c1                	or     %eax,%ecx
65c87d38:	8d 1c 09             	lea    (%ecx,%ecx,1),%ebx
65c87d3b:	89 d8                	mov    %ebx,%eax
65c87d3d:	c1 e8 10             	shr    $0x10,%eax
65c87d40:	85 c0                	test   %eax,%eax
65c87d42:	0f 85 38 01 00 00    	jne    65c87e80 <_lzss_decompress+0x1c0>
65c87d48:	c1 e1 02             	shl    $0x2,%ecx
65c87d4b:	b8 0e 00 00 00       	mov    $0xe,%eax
65c87d50:	83 e8 01             	sub    $0x1,%eax
65c87d53:	8d 14 09             	lea    (%ecx,%ecx,1),%edx
65c87d56:	89 c1                	mov    %eax,%ecx
65c87d58:	0f 85 c1 00 00 00    	jne    65c87e1f <_lzss_decompress+0x15f>
65c87d5e:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c87d63:	8d 5e 01             	lea    0x1(%esi),%ebx
65c87d66:	83 c6 02             	add    $0x2,%esi
65c87d69:	c1 e0 08             	shl    $0x8,%eax
65c87d6c:	89 c1                	mov    %eax,%ecx
65c87d6e:	0f b6 44 1d 00       	movzbl 0x0(%ebp,%ebx,1),%eax
65c87d73:	09 c8                	or     %ecx,%eax
65c87d75:	b9 0e 00 00 00       	mov    $0xe,%ecx
65c87d7a:	09 c2                	or     %eax,%edx
65c87d7c:	c1 e2 02             	shl    $0x2,%edx
65c87d7f:	01 d2                	add    %edx,%edx
65c87d81:	83 e9 01             	sub    $0x1,%ecx
65c87d84:	0f 85 c1 00 00 00    	jne    65c87e4b <_lzss_decompress+0x18b>
65c87d8a:	0f b6 4c 35 00       	movzbl 0x0(%ebp,%esi,1),%ecx
65c87d8f:	8d 5e 01             	lea    0x1(%esi),%ebx
65c87d92:	83 c6 02             	add    $0x2,%esi
65c87d95:	89 c8                	mov    %ecx,%eax
65c87d97:	0f b6 4c 1d 00       	movzbl 0x0(%ebp,%ebx,1),%ecx
65c87d9c:	c1 e0 08             	shl    $0x8,%eax
65c87d9f:	09 c1                	or     %eax,%ecx
65c87da1:	09 ca                	or     %ecx,%edx
65c87da3:	8d 0c 95 00 00 00 00 	lea    0x0(,%edx,4),%ecx
65c87daa:	ba 0e 00 00 00       	mov    $0xe,%edx
65c87daf:	8d 42 ff             	lea    -0x1(%edx),%eax
65c87db2:	89 04 24             	mov    %eax,(%esp)
65c87db5:	8d 04 09             	lea    (%ecx,%ecx,1),%eax
65c87db8:	8b 4c 24 38          	mov    0x38(%esp),%ecx
65c87dbc:	89 44 24 08          	mov    %eax,0x8(%esp)
65c87dc0:	c1 e8 10             	shr    $0x10,%eax
65c87dc3:	88 04 39             	mov    %al,(%ecx,%edi,1)
65c87dc6:	83 c7 01             	add    $0x1,%edi
65c87dc9:	3b 7c 24 14          	cmp    0x14(%esp),%edi
65c87dcd:	0f 82 3c ff ff ff    	jb     65c87d0f <_lzss_decompress+0x4f>
65c87dd3:	83 c4 20             	add    $0x20,%esp
65c87dd6:	31 c0                	xor    %eax,%eax
65c87dd8:	5b                   	pop    %ebx
65c87dd9:	5e                   	pop    %esi
65c87dda:	5f                   	pop    %edi
65c87ddb:	5d                   	pop    %ebp
65c87ddc:	c3                   	ret
65c87ddd:	8d 76 00             	lea    0x0(%esi),%esi
65c87de0:	8d 14 09             	lea    (%ecx,%ecx,1),%edx
65c87de3:	8b 04 24             	mov    (%esp),%eax
65c87de6:	89 d3                	mov    %edx,%ebx
65c87de8:	c1 eb 10             	shr    $0x10,%ebx
65c87deb:	83 e8 01             	sub    $0x1,%eax
65c87dee:	85 db                	test   %ebx,%ebx
65c87df0:	0f 85 cb 02 00 00    	jne    65c880c1 <_lzss_decompress+0x401>
65c87df6:	85 c0                	test   %eax,%eax
65c87df8:	0f 85 9a 04 00 00    	jne    65c88298 <_lzss_decompress+0x5d8>
65c87dfe:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c87e03:	8d 5e 01             	lea    0x1(%esi),%ebx
65c87e06:	83 c6 02             	add    $0x2,%esi
65c87e09:	c1 e0 08             	shl    $0x8,%eax
65c87e0c:	89 c1                	mov    %eax,%ecx
65c87e0e:	0f b6 44 1d 00       	movzbl 0x0(%ebp,%ebx,1),%eax
65c87e13:	09 c8                	or     %ecx,%eax
65c87e15:	b9 0e 00 00 00       	mov    $0xe,%ecx
65c87e1a:	09 c2                	or     %eax,%edx
65c87e1c:	c1 e2 02             	shl    $0x2,%edx
65c87e1f:	01 d2                	add    %edx,%edx
65c87e21:	83 e9 01             	sub    $0x1,%ecx
65c87e24:	0f 85 a2 04 00 00    	jne    65c882cc <_lzss_decompress+0x60c>
65c87e2a:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c87e2f:	8d 5e 01             	lea    0x1(%esi),%ebx
65c87e32:	83 c6 02             	add    $0x2,%esi
65c87e35:	c1 e0 08             	shl    $0x8,%eax
65c87e38:	89 c1                	mov    %eax,%ecx
65c87e3a:	0f b6 44 1d 00       	movzbl 0x0(%ebp,%ebx,1),%eax
65c87e3f:	09 c8                	or     %ecx,%eax
65c87e41:	b9 0e 00 00 00       	mov    $0xe,%ecx
65c87e46:	09 c2                	or     %eax,%edx
65c87e48:	c1 e2 02             	shl    $0x2,%edx
65c87e4b:	83 e9 01             	sub    $0x1,%ecx
65c87e4e:	8d 04 12             	lea    (%edx,%edx,1),%eax
65c87e51:	89 ca                	mov    %ecx,%edx
65c87e53:	0f 85 a3 04 00 00    	jne    65c882fc <_lzss_decompress+0x63c>
65c87e59:	0f b6 4c 35 00       	movzbl 0x0(%ebp,%esi,1),%ecx
65c87e5e:	8d 5e 01             	lea    0x1(%esi),%ebx
65c87e61:	c7 04 24 0e 00 00 00 	movl   $0xe,(%esp)
65c87e68:	83 c6 02             	add    $0x2,%esi
65c87e6b:	c1 e1 08             	shl    $0x8,%ecx
65c87e6e:	89 ca                	mov    %ecx,%edx
65c87e70:	0f b6 4c 1d 00       	movzbl 0x0(%ebp,%ebx,1),%ecx
65c87e75:	09 d1                	or     %edx,%ecx
65c87e77:	09 c1                	or     %eax,%ecx
65c87e79:	01 c9                	add    %ecx,%ecx
65c87e7b:	e9 35 ff ff ff       	jmp    65c87db5 <_lzss_decompress+0xf5>
65c87e80:	0f b7 db             	movzwl %bx,%ebx
65c87e83:	b8 0f 00 00 00       	mov    $0xf,%eax
65c87e88:	01 db                	add    %ebx,%ebx
65c87e8a:	83 e8 01             	sub    $0x1,%eax
65c87e8d:	0f 85 59 02 00 00    	jne    65c880ec <_lzss_decompress+0x42c>
65c87e93:	0f b6 54 35 00       	movzbl 0x0(%ebp,%esi,1),%edx
65c87e98:	8d 4e 01             	lea    0x1(%esi),%ecx
65c87e9b:	83 c6 02             	add    $0x2,%esi
65c87e9e:	89 d0                	mov    %edx,%eax
65c87ea0:	0f b6 54 0d 00       	movzbl 0x0(%ebp,%ecx,1),%edx
65c87ea5:	c1 e0 08             	shl    $0x8,%eax
65c87ea8:	09 c2                	or     %eax,%edx
65c87eaa:	b8 0f 00 00 00       	mov    $0xf,%eax
65c87eaf:	09 d3                	or     %edx,%ebx
65c87eb1:	01 db                	add    %ebx,%ebx
65c87eb3:	01 db                	add    %ebx,%ebx
65c87eb5:	83 e8 01             	sub    $0x1,%eax
65c87eb8:	0f 85 59 02 00 00    	jne    65c88117 <_lzss_decompress+0x457>
65c87ebe:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c87ec3:	8d 4e 01             	lea    0x1(%esi),%ecx
65c87ec6:	83 c6 02             	add    $0x2,%esi
65c87ec9:	c1 e0 08             	shl    $0x8,%eax
65c87ecc:	89 c2                	mov    %eax,%edx
65c87ece:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
65c87ed3:	09 d0                	or     %edx,%eax
65c87ed5:	09 c3                	or     %eax,%ebx
65c87ed7:	b8 0f 00 00 00       	mov    $0xf,%eax
65c87edc:	01 db                	add    %ebx,%ebx
65c87ede:	01 db                	add    %ebx,%ebx
65c87ee0:	83 e8 01             	sub    $0x1,%eax
65c87ee3:	0f 85 59 02 00 00    	jne    65c88142 <_lzss_decompress+0x482>
65c87ee9:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c87eee:	8d 4e 01             	lea    0x1(%esi),%ecx
65c87ef1:	83 c6 02             	add    $0x2,%esi
65c87ef4:	c1 e0 08             	shl    $0x8,%eax
65c87ef7:	89 c2                	mov    %eax,%edx
65c87ef9:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
65c87efe:	09 d0                	or     %edx,%eax
65c87f00:	09 c3                	or     %eax,%ebx
65c87f02:	b8 0f 00 00 00       	mov    $0xf,%eax
65c87f07:	01 db                	add    %ebx,%ebx
65c87f09:	01 db                	add    %ebx,%ebx
65c87f0b:	83 e8 01             	sub    $0x1,%eax
65c87f0e:	0f 85 59 02 00 00    	jne    65c8816d <_lzss_decompress+0x4ad>
65c87f14:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c87f19:	8d 4e 01             	lea    0x1(%esi),%ecx
65c87f1c:	83 c6 02             	add    $0x2,%esi
65c87f1f:	c1 e0 08             	shl    $0x8,%eax
65c87f22:	89 c2                	mov    %eax,%edx
65c87f24:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
65c87f29:	09 d0                	or     %edx,%eax
65c87f2b:	09 c3                	or     %eax,%ebx
65c87f2d:	b8 0f 00 00 00       	mov    $0xf,%eax
65c87f32:	01 db                	add    %ebx,%ebx
65c87f34:	01 db                	add    %ebx,%ebx
65c87f36:	83 e8 01             	sub    $0x1,%eax
65c87f39:	0f 85 59 02 00 00    	jne    65c88198 <_lzss_decompress+0x4d8>
65c87f3f:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c87f44:	8d 4e 01             	lea    0x1(%esi),%ecx
65c87f47:	83 c6 02             	add    $0x2,%esi
65c87f4a:	c1 e0 08             	shl    $0x8,%eax
65c87f4d:	89 c2                	mov    %eax,%edx
65c87f4f:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
65c87f54:	09 d0                	or     %edx,%eax
65c87f56:	09 c3                	or     %eax,%ebx
65c87f58:	b8 0f 00 00 00       	mov    $0xf,%eax
65c87f5d:	01 db                	add    %ebx,%ebx
65c87f5f:	01 db                	add    %ebx,%ebx
65c87f61:	83 e8 01             	sub    $0x1,%eax
65c87f64:	0f 85 59 02 00 00    	jne    65c881c3 <_lzss_decompress+0x503>
65c87f6a:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c87f6f:	8d 4e 01             	lea    0x1(%esi),%ecx
65c87f72:	83 c6 02             	add    $0x2,%esi
65c87f75:	c1 e0 08             	shl    $0x8,%eax
65c87f78:	89 c2                	mov    %eax,%edx
65c87f7a:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
65c87f7f:	09 d0                	or     %edx,%eax
65c87f81:	09 c3                	or     %eax,%ebx
65c87f83:	b8 0f 00 00 00       	mov    $0xf,%eax
65c87f88:	01 db                	add    %ebx,%ebx
65c87f8a:	01 db                	add    %ebx,%ebx
65c87f8c:	89 da                	mov    %ebx,%edx
65c87f8e:	0f b7 db             	movzwl %bx,%ebx
65c87f91:	c1 ea 10             	shr    $0x10,%edx
65c87f94:	83 f8 01             	cmp    $0x1,%eax
65c87f97:	0f 84 93 02 00 00    	je     65c88230 <_lzss_decompress+0x570>
65c87f9d:	01 db                	add    %ebx,%ebx
65c87f9f:	83 e8 02             	sub    $0x2,%eax
65c87fa2:	0f 85 53 02 00 00    	jne    65c881fb <_lzss_decompress+0x53b>
65c87fa8:	8d 4e 01             	lea    0x1(%esi),%ecx
65c87fab:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c87fb0:	83 c6 02             	add    $0x2,%esi
65c87fb3:	0f b6 4c 0d 00       	movzbl 0x0(%ebp,%ecx,1),%ecx
65c87fb8:	c1 e0 08             	shl    $0x8,%eax
65c87fbb:	09 c1                	or     %eax,%ecx
65c87fbd:	b8 0e 00 00 00       	mov    $0xe,%eax
65c87fc2:	09 cb                	or     %ecx,%ebx
65c87fc4:	8d 0c 9d 00 00 00 00 	lea    0x0(,%ebx,4),%ecx
65c87fcb:	83 e8 01             	sub    $0x1,%eax
65c87fce:	89 04 24             	mov    %eax,(%esp)
65c87fd1:	8d 04 09             	lea    (%ecx,%ecx,1),%eax
65c87fd4:	8b 5c 24 38          	mov    0x38(%esp),%ebx
65c87fd8:	89 44 24 08          	mov    %eax,0x8(%esp)
65c87fdc:	c1 e8 10             	shr    $0x10,%eax
65c87fdf:	8d 48 03             	lea    0x3(%eax),%ecx
65c87fe2:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c87fe6:	8d 47 fd             	lea    -0x3(%edi),%eax
65c87fe9:	29 d0                	sub    %edx,%eax
65c87feb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
65c87fef:	8b 4c 24 38          	mov    0x38(%esp),%ecx
65c87ff3:	01 c3                	add    %eax,%ebx
65c87ff5:	89 44 24 10          	mov    %eax,0x10(%esp)
65c87ff9:	8d 47 01             	lea    0x1(%edi),%eax
65c87ffc:	29 d0                	sub    %edx,%eax
65c87ffe:	01 f9                	add    %edi,%ecx
65c88000:	39 c7                	cmp    %eax,%edi
65c88002:	8d 47 04             	lea    0x4(%edi),%eax
65c88005:	0f 9d c2             	setge  %dl
65c88008:	39 44 24 10          	cmp    %eax,0x10(%esp)
65c8800c:	0f 9d c0             	setge  %al
65c8800f:	09 d0                	or     %edx,%eax
65c88011:	89 da                	mov    %ebx,%edx
65c88013:	09 ca                	or     %ecx,%edx
65c88015:	83 e2 03             	and    $0x3,%edx
65c88018:	0f 94 c2             	sete   %dl
65c8801b:	84 d0                	test   %dl,%al
65c8801d:	0f 84 5e 02 00 00    	je     65c88281 <_lzss_decompress+0x5c1>
65c88023:	83 7c 24 04 09       	cmpl   $0x9,0x4(%esp)
65c88028:	0f 86 53 02 00 00    	jbe    65c88281 <_lzss_decompress+0x5c1>
65c8802e:	8b 44 24 0c          	mov    0xc(%esp),%eax
65c88032:	89 74 24 1c          	mov    %esi,0x1c(%esp)
65c88036:	8d 50 ff             	lea    -0x1(%eax),%edx
65c88039:	c1 ea 02             	shr    $0x2,%edx
65c8803c:	83 c2 01             	add    $0x1,%edx
65c8803f:	8d 04 95 00 00 00 00 	lea    0x0(,%edx,4),%eax
65c88046:	89 44 24 18          	mov    %eax,0x18(%esp)
65c8804a:	31 c0                	xor    %eax,%eax
65c8804c:	8b 34 83             	mov    (%ebx,%eax,4),%esi
65c8804f:	89 34 81             	mov    %esi,(%ecx,%eax,4)
65c88052:	83 c0 01             	add    $0x1,%eax
65c88055:	39 d0                	cmp    %edx,%eax
65c88057:	72 f3                	jb     65c8804c <_lzss_decompress+0x38c>
65c88059:	8b 5c 24 18          	mov    0x18(%esp),%ebx
65c8805d:	8b 44 24 10          	mov    0x10(%esp),%eax
65c88061:	8b 74 24 1c          	mov    0x1c(%esp),%esi
65c88065:	01 d8                	add    %ebx,%eax
65c88067:	89 da                	mov    %ebx,%edx
65c88069:	89 44 24 10          	mov    %eax,0x10(%esp)
65c8806d:	8b 44 24 04          	mov    0x4(%esp),%eax
65c88071:	01 fa                	add    %edi,%edx
65c88073:	89 c1                	mov    %eax,%ecx
65c88075:	29 d9                	sub    %ebx,%ecx
65c88077:	39 d8                	cmp    %ebx,%eax
65c88079:	74 39                	je     65c880b4 <_lzss_decompress+0x3f4>
65c8807b:	8b 44 24 10          	mov    0x10(%esp),%eax
65c8807f:	8b 5c 24 38          	mov    0x38(%esp),%ebx
65c88083:	83 f9 01             	cmp    $0x1,%ecx
65c88086:	0f b6 1c 03          	movzbl (%ebx,%eax,1),%ebx
65c8808a:	8b 44 24 38          	mov    0x38(%esp),%eax
65c8808e:	88 1c 10             	mov    %bl,(%eax,%edx,1)
65c88091:	74 21                	je     65c880b4 <_lzss_decompress+0x3f4>
65c88093:	8b 5c 24 10          	mov    0x10(%esp),%ebx
65c88097:	83 f9 02             	cmp    $0x2,%ecx
65c8809a:	0f b6 5c 18 01       	movzbl 0x1(%eax,%ebx,1),%ebx
65c8809f:	88 5c 10 01          	mov    %bl,0x1(%eax,%edx,1)
65c880a3:	74 0f                	je     65c880b4 <_lzss_decompress+0x3f4>
65c880a5:	89 c1                	mov    %eax,%ecx
65c880a7:	8b 44 24 10          	mov    0x10(%esp),%eax
65c880ab:	0f b6 44 01 02       	movzbl 0x2(%ecx,%eax,1),%eax
65c880b0:	88 44 11 02          	mov    %al,0x2(%ecx,%edx,1)
65c880b4:	8b 44 24 0c          	mov    0xc(%esp),%eax
65c880b8:	8d 7c 07 03          	lea    0x3(%edi,%eax,1),%edi
65c880bc:	e9 44 fc ff ff       	jmp    65c87d05 <_lzss_decompress+0x45>
65c880c1:	85 c0                	test   %eax,%eax
65c880c3:	0f b7 da             	movzwl %dx,%ebx
65c880c6:	0f 85 bc fd ff ff    	jne    65c87e88 <_lzss_decompress+0x1c8>
65c880cc:	0f b6 54 35 00       	movzbl 0x0(%ebp,%esi,1),%edx
65c880d1:	8d 4e 01             	lea    0x1(%esi),%ecx
65c880d4:	83 c6 02             	add    $0x2,%esi
65c880d7:	89 d0                	mov    %edx,%eax
65c880d9:	0f b6 54 0d 00       	movzbl 0x0(%ebp,%ecx,1),%edx
65c880de:	c1 e0 08             	shl    $0x8,%eax
65c880e1:	09 c2                	or     %eax,%edx
65c880e3:	b8 0f 00 00 00       	mov    $0xf,%eax
65c880e8:	09 d3                	or     %edx,%ebx
65c880ea:	01 db                	add    %ebx,%ebx
65c880ec:	01 db                	add    %ebx,%ebx
65c880ee:	83 e8 01             	sub    $0x1,%eax
65c880f1:	0f 85 bc fd ff ff    	jne    65c87eb3 <_lzss_decompress+0x1f3>
65c880f7:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c880fc:	8d 4e 01             	lea    0x1(%esi),%ecx
65c880ff:	83 c6 02             	add    $0x2,%esi
65c88102:	c1 e0 08             	shl    $0x8,%eax
65c88105:	89 c2                	mov    %eax,%edx
65c88107:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
65c8810c:	09 d0                	or     %edx,%eax
65c8810e:	09 c3                	or     %eax,%ebx
65c88110:	b8 0f 00 00 00       	mov    $0xf,%eax
65c88115:	01 db                	add    %ebx,%ebx
65c88117:	01 db                	add    %ebx,%ebx
65c88119:	83 e8 01             	sub    $0x1,%eax
65c8811c:	0f 85 bc fd ff ff    	jne    65c87ede <_lzss_decompress+0x21e>
65c88122:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c88127:	8d 4e 01             	lea    0x1(%esi),%ecx
65c8812a:	83 c6 02             	add    $0x2,%esi
65c8812d:	c1 e0 08             	shl    $0x8,%eax
65c88130:	89 c2                	mov    %eax,%edx
65c88132:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
65c88137:	09 d0                	or     %edx,%eax
65c88139:	09 c3                	or     %eax,%ebx
65c8813b:	b8 0f 00 00 00       	mov    $0xf,%eax
65c88140:	01 db                	add    %ebx,%ebx
65c88142:	01 db                	add    %ebx,%ebx
65c88144:	83 e8 01             	sub    $0x1,%eax
65c88147:	0f 85 bc fd ff ff    	jne    65c87f09 <_lzss_decompress+0x249>
65c8814d:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c88152:	8d 4e 01             	lea    0x1(%esi),%ecx
65c88155:	83 c6 02             	add    $0x2,%esi
65c88158:	c1 e0 08             	shl    $0x8,%eax
65c8815b:	89 c2                	mov    %eax,%edx
65c8815d:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
65c88162:	09 d0                	or     %edx,%eax
65c88164:	09 c3                	or     %eax,%ebx
65c88166:	b8 0f 00 00 00       	mov    $0xf,%eax
65c8816b:	01 db                	add    %ebx,%ebx
65c8816d:	01 db                	add    %ebx,%ebx
65c8816f:	83 e8 01             	sub    $0x1,%eax
65c88172:	0f 85 bc fd ff ff    	jne    65c87f34 <_lzss_decompress+0x274>
65c88178:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c8817d:	8d 4e 01             	lea    0x1(%esi),%ecx
65c88180:	83 c6 02             	add    $0x2,%esi
65c88183:	c1 e0 08             	shl    $0x8,%eax
65c88186:	89 c2                	mov    %eax,%edx
65c88188:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
65c8818d:	09 d0                	or     %edx,%eax
65c8818f:	09 c3                	or     %eax,%ebx
65c88191:	b8 0f 00 00 00       	mov    $0xf,%eax
65c88196:	01 db                	add    %ebx,%ebx
65c88198:	01 db                	add    %ebx,%ebx
65c8819a:	83 e8 01             	sub    $0x1,%eax
65c8819d:	0f 85 bc fd ff ff    	jne    65c87f5f <_lzss_decompress+0x29f>
65c881a3:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c881a8:	8d 4e 01             	lea    0x1(%esi),%ecx
65c881ab:	83 c6 02             	add    $0x2,%esi
65c881ae:	c1 e0 08             	shl    $0x8,%eax
65c881b1:	89 c2                	mov    %eax,%edx
65c881b3:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
65c881b8:	09 d0                	or     %edx,%eax
65c881ba:	09 c3                	or     %eax,%ebx
65c881bc:	b8 0f 00 00 00       	mov    $0xf,%eax
65c881c1:	01 db                	add    %ebx,%ebx
65c881c3:	01 db                	add    %ebx,%ebx
65c881c5:	83 e8 01             	sub    $0x1,%eax
65c881c8:	0f 85 bc fd ff ff    	jne    65c87f8a <_lzss_decompress+0x2ca>
65c881ce:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c881d3:	8d 4e 01             	lea    0x1(%esi),%ecx
65c881d6:	83 c6 02             	add    $0x2,%esi
65c881d9:	c1 e0 08             	shl    $0x8,%eax
65c881dc:	89 c2                	mov    %eax,%edx
65c881de:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
65c881e3:	09 d0                	or     %edx,%eax
65c881e5:	09 c3                	or     %eax,%ebx
65c881e7:	b8 0e 00 00 00       	mov    $0xe,%eax
65c881ec:	8d 14 1b             	lea    (%ebx,%ebx,1),%edx
65c881ef:	c1 e3 02             	shl    $0x2,%ebx
65c881f2:	81 e3 fe ff 01 00    	and    $0x1fffe,%ebx
65c881f8:	c1 ea 10             	shr    $0x10,%edx
65c881fb:	83 e8 01             	sub    $0x1,%eax
65c881fe:	8d 0c 1b             	lea    (%ebx,%ebx,1),%ecx
65c88201:	75 50                	jne    65c88253 <_lzss_decompress+0x593>
65c88203:	8d 46 01             	lea    0x1(%esi),%eax
65c88206:	0f b6 5c 35 00       	movzbl 0x0(%ebp,%esi,1),%ebx
65c8820b:	c7 04 24 0e 00 00 00 	movl   $0xe,(%esp)
65c88212:	83 c6 02             	add    $0x2,%esi
65c88215:	0f b6 44 05 00       	movzbl 0x0(%ebp,%eax,1),%eax
65c8821a:	c1 e3 08             	shl    $0x8,%ebx
65c8821d:	09 d8                	or     %ebx,%eax
65c8821f:	09 c1                	or     %eax,%ecx
65c88221:	01 c9                	add    %ecx,%ecx
65c88223:	e9 a9 fd ff ff       	jmp    65c87fd1 <_lzss_decompress+0x311>
65c88228:	90                   	nop
65c88229:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c88230:	8d 4e 01             	lea    0x1(%esi),%ecx
65c88233:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c88238:	83 c6 02             	add    $0x2,%esi
65c8823b:	0f b6 4c 0d 00       	movzbl 0x0(%ebp,%ecx,1),%ecx
65c88240:	c1 e0 08             	shl    $0x8,%eax
65c88243:	09 c1                	or     %eax,%ecx
65c88245:	b8 0e 00 00 00       	mov    $0xe,%eax
65c8824a:	09 cb                	or     %ecx,%ebx
65c8824c:	8d 0c 9d 00 00 00 00 	lea    0x0(,%ebx,4),%ecx
65c88253:	01 c9                	add    %ecx,%ecx
65c88255:	83 e8 01             	sub    $0x1,%eax
65c88258:	0f 85 6d fd ff ff    	jne    65c87fcb <_lzss_decompress+0x30b>
65c8825e:	8d 46 01             	lea    0x1(%esi),%eax
65c88261:	0f b6 5c 35 00       	movzbl 0x0(%ebp,%esi,1),%ebx
65c88266:	c7 04 24 0f 00 00 00 	movl   $0xf,(%esp)
65c8826d:	83 c6 02             	add    $0x2,%esi
65c88270:	0f b6 44 05 00       	movzbl 0x0(%ebp,%eax,1),%eax
65c88275:	c1 e3 08             	shl    $0x8,%ebx
65c88278:	09 d8                	or     %ebx,%eax
65c8827a:	09 c1                	or     %eax,%ecx
65c8827c:	e9 50 fd ff ff       	jmp    65c87fd1 <_lzss_decompress+0x311>
65c88281:	31 c0                	xor    %eax,%eax
65c88283:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
65c88287:	88 14 01             	mov    %dl,(%ecx,%eax,1)
65c8828a:	83 c0 01             	add    $0x1,%eax
65c8828d:	39 44 24 04          	cmp    %eax,0x4(%esp)
65c88291:	75 f0                	jne    65c88283 <_lzss_decompress+0x5c3>
65c88293:	e9 1c fe ff ff       	jmp    65c880b4 <_lzss_decompress+0x3f4>
65c88298:	8b 04 24             	mov    (%esp),%eax
65c8829b:	c1 e1 02             	shl    $0x2,%ecx
65c8829e:	83 e8 02             	sub    $0x2,%eax
65c882a1:	0f 85 a9 fa ff ff    	jne    65c87d50 <_lzss_decompress+0x90>
65c882a7:	0f b6 54 35 00       	movzbl 0x0(%ebp,%esi,1),%edx
65c882ac:	8d 5e 01             	lea    0x1(%esi),%ebx
65c882af:	83 c6 02             	add    $0x2,%esi
65c882b2:	89 d0                	mov    %edx,%eax
65c882b4:	0f b6 54 1d 00       	movzbl 0x0(%ebp,%ebx,1),%edx
65c882b9:	c1 e0 08             	shl    $0x8,%eax
65c882bc:	09 c2                	or     %eax,%edx
65c882be:	09 d1                	or     %edx,%ecx
65c882c0:	8d 14 8d 00 00 00 00 	lea    0x0(,%ecx,4),%edx
65c882c7:	b9 0e 00 00 00       	mov    $0xe,%ecx
65c882cc:	01 d2                	add    %edx,%edx
65c882ce:	83 e9 01             	sub    $0x1,%ecx
65c882d1:	0f 85 a8 fa ff ff    	jne    65c87d7f <_lzss_decompress+0xbf>
65c882d7:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c882dc:	8d 5e 01             	lea    0x1(%esi),%ebx
65c882df:	83 c6 02             	add    $0x2,%esi
65c882e2:	c1 e0 08             	shl    $0x8,%eax
65c882e5:	89 c1                	mov    %eax,%ecx
65c882e7:	0f b6 44 1d 00       	movzbl 0x0(%ebp,%ebx,1),%eax
65c882ec:	09 c8                	or     %ecx,%eax
65c882ee:	09 c2                	or     %eax,%edx
65c882f0:	8d 04 95 00 00 00 00 	lea    0x0(,%edx,4),%eax
65c882f7:	ba 0e 00 00 00       	mov    $0xe,%edx
65c882fc:	83 ea 01             	sub    $0x1,%edx
65c882ff:	8d 0c 00             	lea    (%eax,%eax,1),%ecx
65c88302:	0f 85 a7 fa ff ff    	jne    65c87daf <_lzss_decompress+0xef>
65c88308:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
65c8830d:	8d 5e 01             	lea    0x1(%esi),%ebx
65c88310:	c7 04 24 0f 00 00 00 	movl   $0xf,(%esp)
65c88317:	83 c6 02             	add    $0x2,%esi
65c8831a:	c1 e0 08             	shl    $0x8,%eax
65c8831d:	89 c2                	mov    %eax,%edx
65c8831f:	0f b6 44 1d 00       	movzbl 0x0(%ebp,%ebx,1),%eax
65c88324:	09 d0                	or     %edx,%eax
65c88326:	09 c1                	or     %eax,%ecx
65c88328:	e9 88 fa ff ff       	jmp    65c87db5 <_lzss_decompress+0xf5>
65c8832d:	8d 76 00             	lea    0x0(%esi),%esi

65c88330 <_lzss_getdecompressedsize>:
65c88330:	53                   	push   %ebx
65c88331:	8b 5c 24 08          	mov    0x8(%esp),%ebx
65c88335:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
65c88339:	0f b6 03             	movzbl (%ebx),%eax
65c8833c:	0f b6 53 01          	movzbl 0x1(%ebx),%edx
65c88340:	c1 e0 08             	shl    $0x8,%eax
65c88343:	09 d0                	or     %edx,%eax
65c88345:	c1 e0 10             	shl    $0x10,%eax
65c88348:	89 01                	mov    %eax,(%ecx)
65c8834a:	0f b6 53 02          	movzbl 0x2(%ebx),%edx
65c8834e:	0f b6 5b 03          	movzbl 0x3(%ebx),%ebx
65c88352:	c1 e2 08             	shl    $0x8,%edx
65c88355:	09 da                	or     %ebx,%edx
65c88357:	09 d0                	or     %edx,%eax
65c88359:	89 01                	mov    %eax,(%ecx)
65c8835b:	31 c0                	xor    %eax,%eax
65c8835d:	5b                   	pop    %ebx
65c8835e:	c3                   	ret
65c8835f:	90                   	nop

65c88360 <_lz_decompress>:
65c88360:	55                   	push   %ebp
65c88361:	57                   	push   %edi
65c88362:	56                   	push   %esi
65c88363:	53                   	push   %ebx
65c88364:	83 ec 10             	sub    $0x10,%esp
65c88367:	8b 44 24 30          	mov    0x30(%esp),%eax
65c8836b:	8b 6c 24 24          	mov    0x24(%esp),%ebp
65c8836f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
65c88375:	0f b6 45 00          	movzbl 0x0(%ebp),%eax
65c88379:	3c 11                	cmp    $0x11,%al
65c8837b:	0f 86 bf 01 00 00    	jbe    65c88540 <_lz_decompress+0x1e0>
65c88381:	8d 50 ef             	lea    -0x11(%eax),%edx
65c88384:	8d 7d 01             	lea    0x1(%ebp),%edi
65c88387:	83 fa 03             	cmp    $0x3,%edx
65c8838a:	89 f9                	mov    %edi,%ecx
65c8838c:	89 3c 24             	mov    %edi,(%esp)
65c8838f:	89 d3                	mov    %edx,%ebx
65c88391:	0f 8f 99 02 00 00    	jg     65c88630 <_lz_decompress+0x2d0>
65c88397:	8b 54 24 2c          	mov    0x2c(%esp),%edx
65c8839b:	8d 47 04             	lea    0x4(%edi),%eax
65c8839e:	39 c2                	cmp    %eax,%edx
65c883a0:	0f 93 c0             	setae  %al
65c883a3:	89 c6                	mov    %eax,%esi
65c883a5:	8d 42 04             	lea    0x4(%edx),%eax
65c883a8:	39 c7                	cmp    %eax,%edi
65c883aa:	0f 93 c0             	setae  %al
65c883ad:	09 f0                	or     %esi,%eax
65c883af:	83 fb 09             	cmp    $0x9,%ebx
65c883b2:	0f 97 c1             	seta   %cl
65c883b5:	84 c8                	test   %cl,%al
65c883b7:	0f 84 f3 03 00 00    	je     65c887b0 <_lz_decompress+0x450>
65c883bd:	89 d0                	mov    %edx,%eax
65c883bf:	89 f9                	mov    %edi,%ecx
65c883c1:	09 f8                	or     %edi,%eax
65c883c3:	a8 03                	test   $0x3,%al
65c883c5:	0f 85 e5 03 00 00    	jne    65c887b0 <_lz_decompress+0x450>
65c883cb:	8d 43 fc             	lea    -0x4(%ebx),%eax
65c883ce:	31 f6                	xor    %esi,%esi
65c883d0:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c883d4:	c1 e8 02             	shr    $0x2,%eax
65c883d7:	83 c0 01             	add    $0x1,%eax
65c883da:	8d 3c 85 00 00 00 00 	lea    0x0(,%eax,4),%edi
65c883e1:	8b 1c b1             	mov    (%ecx,%esi,4),%ebx
65c883e4:	89 1c b2             	mov    %ebx,(%edx,%esi,4)
65c883e7:	83 c6 01             	add    $0x1,%esi
65c883ea:	39 c6                	cmp    %eax,%esi
65c883ec:	72 f3                	jb     65c883e1 <_lz_decompress+0x81>
65c883ee:	8b 5c 24 04          	mov    0x4(%esp),%ebx
65c883f2:	89 ce                	mov    %ecx,%esi
65c883f4:	89 0c 24             	mov    %ecx,(%esp)
65c883f7:	01 fe                	add    %edi,%esi
65c883f9:	8d 04 3a             	lea    (%edx,%edi,1),%eax
65c883fc:	89 d9                	mov    %ebx,%ecx
65c883fe:	29 f9                	sub    %edi,%ecx
65c88400:	39 fb                	cmp    %edi,%ebx
65c88402:	89 4c 24 04          	mov    %ecx,0x4(%esp)
65c88406:	74 1f                	je     65c88427 <_lz_decompress+0xc7>
65c88408:	89 cf                	mov    %ecx,%edi
65c8840a:	0f b6 0e             	movzbl (%esi),%ecx
65c8840d:	83 ff 01             	cmp    $0x1,%edi
65c88410:	88 08                	mov    %cl,(%eax)
65c88412:	74 13                	je     65c88427 <_lz_decompress+0xc7>
65c88414:	0f b6 4e 01          	movzbl 0x1(%esi),%ecx
65c88418:	83 ff 02             	cmp    $0x2,%edi
65c8841b:	88 48 01             	mov    %cl,0x1(%eax)
65c8841e:	74 07                	je     65c88427 <_lz_decompress+0xc7>
65c88420:	0f b6 4e 02          	movzbl 0x2(%esi),%ecx
65c88424:	88 48 02             	mov    %cl,0x2(%eax)
65c88427:	8b 04 24             	mov    (%esp),%eax
65c8842a:	8d 34 1a             	lea    (%edx,%ebx,1),%esi
65c8842d:	8d 54 18 01          	lea    0x1(%eax,%ebx,1),%edx
65c88431:	0f b6 04 18          	movzbl (%eax,%ebx,1),%eax
65c88435:	83 f8 3f             	cmp    $0x3f,%eax
65c88438:	0f 86 22 03 00 00    	jbe    65c88760 <_lz_decompress+0x400>
65c8843e:	66 90                	xchg   %ax,%ax
65c88440:	8d 7a 01             	lea    0x1(%edx),%edi
65c88443:	0f b6 12             	movzbl (%edx),%edx
65c88446:	89 3c 24             	mov    %edi,(%esp)
65c88449:	89 c7                	mov    %eax,%edi
65c8844b:	c1 e8 05             	shr    $0x5,%eax
65c8844e:	c1 ef 02             	shr    $0x2,%edi
65c88451:	83 e8 01             	sub    $0x1,%eax
65c88454:	83 e7 07             	and    $0x7,%edi
65c88457:	c1 e2 03             	shl    $0x3,%edx
65c8845a:	f7 d7                	not    %edi
65c8845c:	29 d7                	sub    %edx,%edi
65c8845e:	01 f7                	add    %esi,%edi
65c88460:	0f b6 17             	movzbl (%edi),%edx
65c88463:	8d 4f 02             	lea    0x2(%edi),%ecx
65c88466:	83 c7 06             	add    $0x6,%edi
65c88469:	89 cb                	mov    %ecx,%ebx
65c8846b:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c8846f:	88 16                	mov    %dl,(%esi)
65c88471:	0f b6 4f fb          	movzbl -0x5(%edi),%ecx
65c88475:	8d 56 02             	lea    0x2(%esi),%edx
65c88478:	39 fa                	cmp    %edi,%edx
65c8847a:	88 4e 01             	mov    %cl,0x1(%esi)
65c8847d:	0f 93 c1             	setae  %cl
65c88480:	83 c6 06             	add    $0x6,%esi
65c88483:	39 f3                	cmp    %esi,%ebx
65c88485:	89 cf                	mov    %ecx,%edi
65c88487:	0f 93 c1             	setae  %cl
65c8848a:	89 ce                	mov    %ecx,%esi
65c8848c:	09 fe                	or     %edi,%esi
65c8848e:	83 f8 09             	cmp    $0x9,%eax
65c88491:	0f 97 c1             	seta   %cl
65c88494:	89 cf                	mov    %ecx,%edi
65c88496:	89 f1                	mov    %esi,%ecx
65c88498:	89 fb                	mov    %edi,%ebx
65c8849a:	84 d9                	test   %bl,%cl
65c8849c:	0f 84 3e 04 00 00    	je     65c888e0 <_lz_decompress+0x580>
65c884a2:	8b 74 24 04          	mov    0x4(%esp),%esi
65c884a6:	09 d6                	or     %edx,%esi
65c884a8:	83 e6 03             	and    $0x3,%esi
65c884ab:	0f 85 2f 04 00 00    	jne    65c888e0 <_lz_decompress+0x580>
65c884b1:	8d 78 fc             	lea    -0x4(%eax),%edi
65c884b4:	8b 0c 24             	mov    (%esp),%ecx
65c884b7:	31 f6                	xor    %esi,%esi
65c884b9:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c884bd:	c1 ef 02             	shr    $0x2,%edi
65c884c0:	83 c7 01             	add    $0x1,%edi
65c884c3:	8d 1c bd 00 00 00 00 	lea    0x0(,%edi,4),%ebx
65c884ca:	89 5c 24 08          	mov    %ebx,0x8(%esp)
65c884ce:	8b 5c 24 04          	mov    0x4(%esp),%ebx
65c884d2:	8b 04 b3             	mov    (%ebx,%esi,4),%eax
65c884d5:	89 04 b2             	mov    %eax,(%edx,%esi,4)
65c884d8:	83 c6 01             	add    $0x1,%esi
65c884db:	39 fe                	cmp    %edi,%esi
65c884dd:	72 f3                	jb     65c884d2 <_lz_decompress+0x172>
65c884df:	8b 44 24 0c          	mov    0xc(%esp),%eax
65c884e3:	89 0c 24             	mov    %ecx,(%esp)
65c884e6:	8b 4c 24 08          	mov    0x8(%esp),%ecx
65c884ea:	89 5c 24 04          	mov    %ebx,0x4(%esp)
65c884ee:	89 c7                	mov    %eax,%edi
65c884f0:	89 cb                	mov    %ecx,%ebx
65c884f2:	29 cf                	sub    %ecx,%edi
65c884f4:	03 5c 24 04          	add    0x4(%esp),%ebx
65c884f8:	39 c8                	cmp    %ecx,%eax
65c884fa:	8d 34 0a             	lea    (%edx,%ecx,1),%esi
65c884fd:	74 1d                	je     65c8851c <_lz_decompress+0x1bc>
65c884ff:	0f b6 0b             	movzbl (%ebx),%ecx
65c88502:	83 ff 01             	cmp    $0x1,%edi
65c88505:	88 0e                	mov    %cl,(%esi)
65c88507:	74 13                	je     65c8851c <_lz_decompress+0x1bc>
65c88509:	0f b6 4b 01          	movzbl 0x1(%ebx),%ecx
65c8850d:	83 ff 02             	cmp    $0x2,%edi
65c88510:	88 4e 01             	mov    %cl,0x1(%esi)
65c88513:	74 07                	je     65c8851c <_lz_decompress+0x1bc>
65c88515:	0f b6 5b 02          	movzbl 0x2(%ebx),%ebx
65c88519:	88 5e 02             	mov    %bl,0x2(%esi)
65c8851c:	01 c2                	add    %eax,%edx
65c8851e:	8b 04 24             	mov    (%esp),%eax
65c88521:	0f b6 58 fe          	movzbl -0x2(%eax),%ebx
65c88525:	83 e3 03             	and    $0x3,%ebx
65c88528:	0f 84 ef 01 00 00    	je     65c8871d <_lz_decompress+0x3bd>
65c8852e:	66 90                	xchg   %ax,%ax
65c88530:	0f b6 db             	movzbl %bl,%ebx
65c88533:	89 c7                	mov    %eax,%edi
65c88535:	e9 61 fe ff ff       	jmp    65c8839b <_lz_decompress+0x3b>
65c8853a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c88540:	8b 74 24 2c          	mov    0x2c(%esp),%esi
65c88544:	89 2c 24             	mov    %ebp,(%esp)
65c88547:	89 eb                	mov    %ebp,%ebx
65c88549:	83 f8 0f             	cmp    $0xf,%eax
65c8854c:	8d 53 01             	lea    0x1(%ebx),%edx
65c8854f:	0f 87 e0 fe ff ff    	ja     65c88435 <_lz_decompress+0xd5>
65c88555:	85 c0                	test   %eax,%eax
65c88557:	0f 84 d3 01 00 00    	je     65c88730 <_lz_decompress+0x3d0>
65c8855d:	0f b6 0a             	movzbl (%edx),%ecx
65c88560:	8d 7e 03             	lea    0x3(%esi),%edi
65c88563:	89 3c 24             	mov    %edi,(%esp)
65c88566:	88 0e                	mov    %cl,(%esi)
65c88568:	0f b6 4a 01          	movzbl 0x1(%edx),%ecx
65c8856c:	88 4e 01             	mov    %cl,0x1(%esi)
65c8856f:	0f b6 5a 02          	movzbl 0x2(%edx),%ebx
65c88573:	8d 4a 03             	lea    0x3(%edx),%ecx
65c88576:	83 c2 07             	add    $0x7,%edx
65c88579:	39 d7                	cmp    %edx,%edi
65c8857b:	0f 93 c2             	setae  %dl
65c8857e:	83 c6 07             	add    $0x7,%esi
65c88581:	88 5e fb             	mov    %bl,-0x5(%esi)
65c88584:	39 f1                	cmp    %esi,%ecx
65c88586:	0f 93 c3             	setae  %bl
65c88589:	89 de                	mov    %ebx,%esi
65c8858b:	09 f2                	or     %esi,%edx
65c8858d:	83 f8 09             	cmp    $0x9,%eax
65c88590:	0f 97 c3             	seta   %bl
65c88593:	84 da                	test   %bl,%dl
65c88595:	0f 84 95 02 00 00    	je     65c88830 <_lz_decompress+0x4d0>
65c8859b:	89 fa                	mov    %edi,%edx
65c8859d:	89 fb                	mov    %edi,%ebx
65c8859f:	09 ca                	or     %ecx,%edx
65c885a1:	83 e2 03             	and    $0x3,%edx
65c885a4:	0f 85 86 02 00 00    	jne    65c88830 <_lz_decompress+0x4d0>
65c885aa:	8d 78 fc             	lea    -0x4(%eax),%edi
65c885ad:	31 d2                	xor    %edx,%edx
65c885af:	89 04 24             	mov    %eax,(%esp)
65c885b2:	c1 ef 02             	shr    $0x2,%edi
65c885b5:	83 c7 01             	add    $0x1,%edi
65c885b8:	8d 34 bd 00 00 00 00 	lea    0x0(,%edi,4),%esi
65c885bf:	8b 04 91             	mov    (%ecx,%edx,4),%eax
65c885c2:	89 04 93             	mov    %eax,(%ebx,%edx,4)
65c885c5:	83 c2 01             	add    $0x1,%edx
65c885c8:	39 fa                	cmp    %edi,%edx
65c885ca:	72 f3                	jb     65c885bf <_lz_decompress+0x25f>
65c885cc:	8b 04 24             	mov    (%esp),%eax
65c885cf:	89 df                	mov    %ebx,%edi
65c885d1:	89 1c 24             	mov    %ebx,(%esp)
65c885d4:	01 f7                	add    %esi,%edi
65c885d6:	89 fb                	mov    %edi,%ebx
65c885d8:	8d 3c 31             	lea    (%ecx,%esi,1),%edi
65c885db:	89 c2                	mov    %eax,%edx
65c885dd:	29 f2                	sub    %esi,%edx
65c885df:	39 f0                	cmp    %esi,%eax
65c885e1:	89 54 24 04          	mov    %edx,0x4(%esp)
65c885e5:	8d 14 01             	lea    (%ecx,%eax,1),%edx
65c885e8:	74 21                	je     65c8860b <_lz_decompress+0x2ab>
65c885ea:	0f b6 0f             	movzbl (%edi),%ecx
65c885ed:	8b 74 24 04          	mov    0x4(%esp),%esi
65c885f1:	83 fe 01             	cmp    $0x1,%esi
65c885f4:	88 0b                	mov    %cl,(%ebx)
65c885f6:	74 13                	je     65c8860b <_lz_decompress+0x2ab>
65c885f8:	0f b6 4f 01          	movzbl 0x1(%edi),%ecx
65c885fc:	83 fe 02             	cmp    $0x2,%esi
65c885ff:	88 4b 01             	mov    %cl,0x1(%ebx)
65c88602:	74 07                	je     65c8860b <_lz_decompress+0x2ab>
65c88604:	0f b6 4f 02          	movzbl 0x2(%edi),%ecx
65c88608:	88 4b 02             	mov    %cl,0x2(%ebx)
65c8860b:	8b 34 24             	mov    (%esp),%esi
65c8860e:	01 c6                	add    %eax,%esi
65c88610:	0f b6 02             	movzbl (%edx),%eax
65c88613:	83 f8 0f             	cmp    $0xf,%eax
65c88616:	0f 86 c1 00 00 00    	jbe    65c886dd <_lz_decompress+0x37d>
65c8861c:	83 c2 01             	add    $0x1,%edx
65c8861f:	83 f8 3f             	cmp    $0x3f,%eax
65c88622:	0f 86 38 01 00 00    	jbe    65c88760 <_lz_decompress+0x400>
65c88628:	e9 13 fe ff ff       	jmp    65c88440 <_lz_decompress+0xe0>
65c8862d:	8d 76 00             	lea    0x0(%esi),%esi
65c88630:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
65c88634:	8d 5f 04             	lea    0x4(%edi),%ebx
65c88637:	89 cf                	mov    %ecx,%edi
65c88639:	39 d9                	cmp    %ebx,%ecx
65c8863b:	8d 5d 05             	lea    0x5(%ebp),%ebx
65c8863e:	0f 93 c1             	setae  %cl
65c88641:	39 5c 24 2c          	cmp    %ebx,0x2c(%esp)
65c88645:	89 ce                	mov    %ecx,%esi
65c88647:	0f 93 c3             	setae  %bl
65c8864a:	09 f3                	or     %esi,%ebx
65c8864c:	83 fa 09             	cmp    $0x9,%edx
65c8864f:	0f 97 c1             	seta   %cl
65c88652:	84 cb                	test   %cl,%bl
65c88654:	0f 84 06 02 00 00    	je     65c88860 <_lz_decompress+0x500>
65c8865a:	8b 5c 24 2c          	mov    0x2c(%esp),%ebx
65c8865e:	09 fb                	or     %edi,%ebx
65c88660:	83 e3 03             	and    $0x3,%ebx
65c88663:	0f 85 f7 01 00 00    	jne    65c88860 <_lz_decompress+0x500>
65c88669:	83 e8 15             	sub    $0x15,%eax
65c8866c:	31 f6                	xor    %esi,%esi
65c8866e:	89 f9                	mov    %edi,%ecx
65c88670:	c1 e8 02             	shr    $0x2,%eax
65c88673:	8d 58 01             	lea    0x1(%eax),%ebx
65c88676:	8d 04 9d 00 00 00 00 	lea    0x0(,%ebx,4),%eax
65c8867d:	89 44 24 04          	mov    %eax,0x4(%esp)
65c88681:	8b 44 24 2c          	mov    0x2c(%esp),%eax
65c88685:	8b 7c b5 01          	mov    0x1(%ebp,%esi,4),%edi
65c88689:	89 3c b0             	mov    %edi,(%eax,%esi,4)
65c8868c:	83 c6 01             	add    $0x1,%esi
65c8868f:	39 f3                	cmp    %esi,%ebx
65c88691:	77 f2                	ja     65c88685 <_lz_decompress+0x325>
65c88693:	8b 44 24 04          	mov    0x4(%esp),%eax
65c88697:	8b 5c 24 2c          	mov    0x2c(%esp),%ebx
65c8869b:	89 d7                	mov    %edx,%edi
65c8869d:	89 0c 24             	mov    %ecx,(%esp)
65c886a0:	01 c3                	add    %eax,%ebx
65c886a2:	29 c7                	sub    %eax,%edi
65c886a4:	39 d0                	cmp    %edx,%eax
65c886a6:	8d 34 01             	lea    (%ecx,%eax,1),%esi
65c886a9:	74 1d                	je     65c886c8 <_lz_decompress+0x368>
65c886ab:	0f b6 06             	movzbl (%esi),%eax
65c886ae:	83 ff 01             	cmp    $0x1,%edi
65c886b1:	88 03                	mov    %al,(%ebx)
65c886b3:	74 13                	je     65c886c8 <_lz_decompress+0x368>
65c886b5:	0f b6 46 01          	movzbl 0x1(%esi),%eax
65c886b9:	83 ff 02             	cmp    $0x2,%edi
65c886bc:	88 43 01             	mov    %al,0x1(%ebx)
65c886bf:	74 07                	je     65c886c8 <_lz_decompress+0x368>
65c886c1:	0f b6 46 02          	movzbl 0x2(%esi),%eax
65c886c5:	88 43 02             	mov    %al,0x2(%ebx)
65c886c8:	8b 74 24 2c          	mov    0x2c(%esp),%esi
65c886cc:	01 d6                	add    %edx,%esi
65c886ce:	03 14 24             	add    (%esp),%edx
65c886d1:	0f b6 02             	movzbl (%edx),%eax
65c886d4:	83 f8 0f             	cmp    $0xf,%eax
65c886d7:	0f 87 3f ff ff ff    	ja     65c8861c <_lz_decompress+0x2bc>
65c886dd:	c1 e8 02             	shr    $0x2,%eax
65c886e0:	bb ff f7 ff ff       	mov    $0xfffff7ff,%ebx
65c886e5:	8d 7a 02             	lea    0x2(%edx),%edi
65c886e8:	29 c3                	sub    %eax,%ebx
65c886ea:	0f b6 42 01          	movzbl 0x1(%edx),%eax
65c886ee:	8d 56 03             	lea    0x3(%esi),%edx
65c886f1:	89 3c 24             	mov    %edi,(%esp)
65c886f4:	c1 e0 02             	shl    $0x2,%eax
65c886f7:	29 c3                	sub    %eax,%ebx
65c886f9:	01 f3                	add    %esi,%ebx
65c886fb:	0f b6 03             	movzbl (%ebx),%eax
65c886fe:	88 06                	mov    %al,(%esi)
65c88700:	0f b6 43 01          	movzbl 0x1(%ebx),%eax
65c88704:	88 46 01             	mov    %al,0x1(%esi)
65c88707:	0f b6 43 02          	movzbl 0x2(%ebx),%eax
65c8870b:	88 46 02             	mov    %al,0x2(%esi)
65c8870e:	89 f8                	mov    %edi,%eax
65c88710:	0f b6 58 fe          	movzbl -0x2(%eax),%ebx
65c88714:	83 e3 03             	and    $0x3,%ebx
65c88717:	0f 85 13 fe ff ff    	jne    65c88530 <_lz_decompress+0x1d0>
65c8871d:	0f b6 00             	movzbl (%eax),%eax
65c88720:	89 d6                	mov    %edx,%esi
65c88722:	8b 1c 24             	mov    (%esp),%ebx
65c88725:	e9 1f fe ff ff       	jmp    65c88549 <_lz_decompress+0x1e9>
65c8872a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c88730:	0f b6 4b 01          	movzbl 0x1(%ebx),%ecx
65c88734:	84 c9                	test   %cl,%cl
65c88736:	75 17                	jne    65c8874f <_lz_decompress+0x3ef>
65c88738:	90                   	nop
65c88739:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c88740:	83 c2 01             	add    $0x1,%edx
65c88743:	0f b6 0a             	movzbl (%edx),%ecx
65c88746:	05 ff 00 00 00       	add    $0xff,%eax
65c8874b:	84 c9                	test   %cl,%cl
65c8874d:	74 f1                	je     65c88740 <_lz_decompress+0x3e0>
65c8874f:	83 c2 01             	add    $0x1,%edx
65c88752:	8d 44 08 0f          	lea    0xf(%eax,%ecx,1),%eax
65c88756:	e9 02 fe ff ff       	jmp    65c8855d <_lz_decompress+0x1fd>
65c8875b:	90                   	nop
65c8875c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c88760:	83 f8 1f             	cmp    $0x1f,%eax
65c88763:	76 7b                	jbe    65c887e0 <_lz_decompress+0x480>
65c88765:	83 e0 1f             	and    $0x1f,%eax
65c88768:	74 2e                	je     65c88798 <_lz_decompress+0x438>
65c8876a:	0f b6 0a             	movzbl (%edx),%ecx
65c8876d:	0f b6 5a 01          	movzbl 0x1(%edx),%ebx
65c88771:	83 c2 02             	add    $0x2,%edx
65c88774:	89 14 24             	mov    %edx,(%esp)
65c88777:	c0 e9 02             	shr    $0x2,%cl
65c8877a:	c1 e3 06             	shl    $0x6,%ebx
65c8877d:	0f b6 c9             	movzbl %cl,%ecx
65c88780:	01 d9                	add    %ebx,%ecx
65c88782:	f7 d1                	not    %ecx
65c88784:	8d 3c 0e             	lea    (%esi,%ecx,1),%edi
65c88787:	e9 d4 fc ff ff       	jmp    65c88460 <_lz_decompress+0x100>
65c8878c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c88790:	05 ff 00 00 00       	add    $0xff,%eax
65c88795:	83 c2 01             	add    $0x1,%edx
65c88798:	0f b6 0a             	movzbl (%edx),%ecx
65c8879b:	84 c9                	test   %cl,%cl
65c8879d:	74 f1                	je     65c88790 <_lz_decompress+0x430>
65c8879f:	83 c2 01             	add    $0x1,%edx
65c887a2:	8d 44 08 1f          	lea    0x1f(%eax,%ecx,1),%eax
65c887a6:	eb c2                	jmp    65c8876a <_lz_decompress+0x40a>
65c887a8:	90                   	nop
65c887a9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c887b0:	8b 0c 24             	mov    (%esp),%ecx
65c887b3:	89 d6                	mov    %edx,%esi
65c887b5:	89 14 24             	mov    %edx,(%esp)
65c887b8:	8d 3c 19             	lea    (%ecx,%ebx,1),%edi
65c887bb:	89 c8                	mov    %ecx,%eax
65c887bd:	8d 76 00             	lea    0x0(%esi),%esi
65c887c0:	83 c0 01             	add    $0x1,%eax
65c887c3:	0f b6 50 ff          	movzbl -0x1(%eax),%edx
65c887c7:	83 c6 01             	add    $0x1,%esi
65c887ca:	39 c7                	cmp    %eax,%edi
65c887cc:	88 56 ff             	mov    %dl,-0x1(%esi)
65c887cf:	75 ef                	jne    65c887c0 <_lz_decompress+0x460>
65c887d1:	8b 14 24             	mov    (%esp),%edx
65c887d4:	89 0c 24             	mov    %ecx,(%esp)
65c887d7:	e9 4b fc ff ff       	jmp    65c88427 <_lz_decompress+0xc7>
65c887dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c887e0:	83 f8 0f             	cmp    $0xf,%eax
65c887e3:	0f 86 a7 00 00 00    	jbe    65c88890 <_lz_decompress+0x530>
65c887e9:	89 c7                	mov    %eax,%edi
65c887eb:	c1 e7 0b             	shl    $0xb,%edi
65c887ee:	81 e7 00 40 00 00    	and    $0x4000,%edi
65c887f4:	83 e0 07             	and    $0x7,%eax
65c887f7:	0f 84 cb 00 00 00    	je     65c888c8 <_lz_decompress+0x568>
65c887fd:	0f b6 0a             	movzbl (%edx),%ecx
65c88800:	0f b6 5a 01          	movzbl 0x1(%edx),%ebx
65c88804:	83 c2 02             	add    $0x2,%edx
65c88807:	89 14 24             	mov    %edx,(%esp)
65c8880a:	c0 e9 02             	shr    $0x2,%cl
65c8880d:	c1 e3 06             	shl    $0x6,%ebx
65c88810:	0f b6 c9             	movzbl %cl,%ecx
65c88813:	01 d9                	add    %ebx,%ecx
65c88815:	01 f9                	add    %edi,%ecx
65c88817:	89 f7                	mov    %esi,%edi
65c88819:	29 cf                	sub    %ecx,%edi
65c8881b:	39 fe                	cmp    %edi,%esi
65c8881d:	0f 84 eb 00 00 00    	je     65c8890e <_lz_decompress+0x5ae>
65c88823:	81 ef 00 40 00 00    	sub    $0x4000,%edi
65c88829:	e9 32 fc ff ff       	jmp    65c88460 <_lz_decompress+0x100>
65c8882e:	66 90                	xchg   %ax,%ax
65c88830:	8b 1c 24             	mov    (%esp),%ebx
65c88833:	8d 14 01             	lea    (%ecx,%eax,1),%edx
65c88836:	89 c7                	mov    %eax,%edi
65c88838:	89 de                	mov    %ebx,%esi
65c8883a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c88840:	83 c1 01             	add    $0x1,%ecx
65c88843:	0f b6 41 ff          	movzbl -0x1(%ecx),%eax
65c88847:	83 c6 01             	add    $0x1,%esi
65c8884a:	39 ca                	cmp    %ecx,%edx
65c8884c:	88 46 ff             	mov    %al,-0x1(%esi)
65c8884f:	75 ef                	jne    65c88840 <_lz_decompress+0x4e0>
65c88851:	89 f8                	mov    %edi,%eax
65c88853:	89 1c 24             	mov    %ebx,(%esp)
65c88856:	e9 b0 fd ff ff       	jmp    65c8860b <_lz_decompress+0x2ab>
65c8885b:	90                   	nop
65c8885c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c88860:	8b 0c 24             	mov    (%esp),%ecx
65c88863:	8b 74 24 2c          	mov    0x2c(%esp),%esi
65c88867:	31 db                	xor    %ebx,%ebx
65c88869:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c88870:	0f b6 44 1d 01       	movzbl 0x1(%ebp,%ebx,1),%eax
65c88875:	88 04 1e             	mov    %al,(%esi,%ebx,1)
65c88878:	83 c3 01             	add    $0x1,%ebx
65c8887b:	39 da                	cmp    %ebx,%edx
65c8887d:	75 f1                	jne    65c88870 <_lz_decompress+0x510>
65c8887f:	89 0c 24             	mov    %ecx,(%esp)
65c88882:	e9 41 fe ff ff       	jmp    65c886c8 <_lz_decompress+0x368>
65c88887:	89 f6                	mov    %esi,%esi
65c88889:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c88890:	8d 7a 01             	lea    0x1(%edx),%edi
65c88893:	0f b6 12             	movzbl (%edx),%edx
65c88896:	c1 e8 02             	shr    $0x2,%eax
65c88899:	f7 d0                	not    %eax
65c8889b:	89 3c 24             	mov    %edi,(%esp)
65c8889e:	c1 e2 02             	shl    $0x2,%edx
65c888a1:	29 d0                	sub    %edx,%eax
65c888a3:	01 f0                	add    %esi,%eax
65c888a5:	0f b6 10             	movzbl (%eax),%edx
65c888a8:	88 16                	mov    %dl,(%esi)
65c888aa:	0f b6 40 01          	movzbl 0x1(%eax),%eax
65c888ae:	8d 56 02             	lea    0x2(%esi),%edx
65c888b1:	88 46 01             	mov    %al,0x1(%esi)
65c888b4:	89 f8                	mov    %edi,%eax
65c888b6:	e9 66 fc ff ff       	jmp    65c88521 <_lz_decompress+0x1c1>
65c888bb:	90                   	nop
65c888bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c888c0:	05 ff 00 00 00       	add    $0xff,%eax
65c888c5:	83 c2 01             	add    $0x1,%edx
65c888c8:	0f b6 0a             	movzbl (%edx),%ecx
65c888cb:	84 c9                	test   %cl,%cl
65c888cd:	74 f1                	je     65c888c0 <_lz_decompress+0x560>
65c888cf:	83 c2 01             	add    $0x1,%edx
65c888d2:	8d 44 08 07          	lea    0x7(%eax,%ecx,1),%eax
65c888d6:	e9 22 ff ff ff       	jmp    65c887fd <_lz_decompress+0x49d>
65c888db:	90                   	nop
65c888dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c888e0:	8b 5c 24 04          	mov    0x4(%esp),%ebx
65c888e4:	8b 0c 24             	mov    (%esp),%ecx
65c888e7:	89 d6                	mov    %edx,%esi
65c888e9:	89 44 24 04          	mov    %eax,0x4(%esp)
65c888ed:	89 df                	mov    %ebx,%edi
65c888ef:	01 c7                	add    %eax,%edi
65c888f1:	83 c3 01             	add    $0x1,%ebx
65c888f4:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
65c888f8:	83 c6 01             	add    $0x1,%esi
65c888fb:	39 fb                	cmp    %edi,%ebx
65c888fd:	88 46 ff             	mov    %al,-0x1(%esi)
65c88900:	75 ef                	jne    65c888f1 <_lz_decompress+0x591>
65c88902:	89 0c 24             	mov    %ecx,(%esp)
65c88905:	8b 44 24 04          	mov    0x4(%esp),%eax
65c88909:	e9 0e fc ff ff       	jmp    65c8851c <_lz_decompress+0x1bc>
65c8890e:	2b 74 24 2c          	sub    0x2c(%esp),%esi
65c88912:	8b 7c 24 30          	mov    0x30(%esp),%edi
65c88916:	8b 44 24 28          	mov    0x28(%esp),%eax
65c8891a:	89 37                	mov    %esi,(%edi)
65c8891c:	8b 3c 24             	mov    (%esp),%edi
65c8891f:	01 e8                	add    %ebp,%eax
65c88921:	39 f8                	cmp    %edi,%eax
65c88923:	74 12                	je     65c88937 <_lz_decompress+0x5d7>
65c88925:	39 c7                	cmp    %eax,%edi
65c88927:	19 c0                	sbb    %eax,%eax
65c88929:	83 e0 fc             	and    $0xfffffffc,%eax
65c8892c:	83 e8 04             	sub    $0x4,%eax
65c8892f:	83 c4 10             	add    $0x10,%esp
65c88932:	5b                   	pop    %ebx
65c88933:	5e                   	pop    %esi
65c88934:	5f                   	pop    %edi
65c88935:	5d                   	pop    %ebp
65c88936:	c3                   	ret
65c88937:	31 c0                	xor    %eax,%eax
65c88939:	eb f4                	jmp    65c8892f <_lz_decompress+0x5cf>
65c8893b:	90                   	nop
65c8893c:	90                   	nop
65c8893d:	90                   	nop
65c8893e:	90                   	nop
65c8893f:	90                   	nop

65c88940 <_decode_license>:
65c88940:	55                   	push   %ebp
65c88941:	57                   	push   %edi
65c88942:	56                   	push   %esi
65c88943:	53                   	push   %ebx
65c88944:	83 ec 2c             	sub    $0x2c,%esp
65c88947:	8b 5c 24 44          	mov    0x44(%esp),%ebx
65c8894b:	8b 74 24 40          	mov    0x40(%esp),%esi
65c8894f:	c7 44 24 1c 00 00 00 	movl   $0x0,0x1c(%esp)
65c88956:	00 
65c88957:	c7 83 28 07 00 00 00 	movl   $0x0,0x728(%ebx)
65c8895e:	00 00 00 
65c88961:	89 34 24             	mov    %esi,(%esp)
65c88964:	e8 27 c5 ff ff       	call   65c84e90 <__decode_char>
65c88969:	3c ff                	cmp    $0xff,%al
65c8896b:	74 53                	je     65c889c0 <_decode_license+0x80>
65c8896d:	8b 2d e4 30 c9 65    	mov    0x65c930e4,%ebp
65c88973:	85 ed                	test   %ebp,%ebp
65c88975:	75 49                	jne    65c889c0 <_decode_license+0x80>
65c88977:	3c 0b                	cmp    $0xb,%al
65c88979:	77 e6                	ja     65c88961 <_decode_license+0x21>
65c8897b:	0f b6 c0             	movzbl %al,%eax
65c8897e:	ff 24 85 00 06 c9 65 	jmp    *0x65c90600(,%eax,4)
65c88985:	8b bb 7c 05 00 00    	mov    0x57c(%ebx),%edi
65c8898b:	89 34 24             	mov    %esi,(%esp)
65c8898e:	83 c5 01             	add    $0x1,%ebp
65c88991:	e8 fa c4 ff ff       	call   65c84e90 <__decode_char>
65c88996:	8d 14 7f             	lea    (%edi,%edi,2),%edx
65c88999:	8d 14 53             	lea    (%ebx,%edx,2),%edx
65c8899c:	88 84 15 23 03 00 00 	mov    %al,0x323(%ebp,%edx,1)
65c889a3:	83 fd 06             	cmp    $0x6,%ebp
65c889a6:	75 dd                	jne    65c88985 <_decode_license+0x45>
65c889a8:	83 83 7c 05 00 00 01 	addl   $0x1,0x57c(%ebx)
65c889af:	89 34 24             	mov    %esi,(%esp)
65c889b2:	e8 d9 c4 ff ff       	call   65c84e90 <__decode_char>
65c889b7:	3c ff                	cmp    $0xff,%al
65c889b9:	75 b2                	jne    65c8896d <_decode_license+0x2d>
65c889bb:	90                   	nop
65c889bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c889c0:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
65c889c6:	85 c0                	test   %eax,%eax
65c889c8:	74 3c                	je     65c88a06 <_decode_license+0xc6>
65c889ca:	c1 e0 02             	shl    $0x2,%eax
65c889cd:	89 44 24 04          	mov    %eax,0x4(%esp)
65c889d1:	8b 83 20 07 00 00    	mov    0x720(%ebx),%eax
65c889d7:	89 04 24             	mov    %eax,(%esp)
65c889da:	e8 91 26 00 00       	call   65c8b070 <_ruby_xrealloc>
65c889df:	89 83 20 07 00 00    	mov    %eax,0x720(%ebx)
65c889e5:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
65c889eb:	c1 e0 02             	shl    $0x2,%eax
65c889ee:	89 44 24 04          	mov    %eax,0x4(%esp)
65c889f2:	8b 83 24 07 00 00    	mov    0x724(%ebx),%eax
65c889f8:	89 04 24             	mov    %eax,(%esp)
65c889fb:	e8 70 26 00 00       	call   65c8b070 <_ruby_xrealloc>
65c88a00:	89 83 24 07 00 00    	mov    %eax,0x724(%ebx)
65c88a06:	83 c4 2c             	add    $0x2c,%esp
65c88a09:	5b                   	pop    %ebx
65c88a0a:	5e                   	pop    %esi
65c88a0b:	5f                   	pop    %edi
65c88a0c:	5d                   	pop    %ebp
65c88a0d:	c3                   	ret
65c88a0e:	66 90                	xchg   %ax,%ax
65c88a10:	8b ab 10 07 00 00    	mov    0x710(%ebx),%ebp
65c88a16:	89 34 24             	mov    %esi,(%esp)
65c88a19:	e8 e2 c6 ff ff       	call   65c85100 <__decode_str_noalloc>
65c88a1e:	89 84 ab 80 05 00 00 	mov    %eax,0x580(%ebx,%ebp,4)
65c88a25:	83 83 10 07 00 00 01 	addl   $0x1,0x710(%ebx)
65c88a2c:	e9 30 ff ff ff       	jmp    65c88961 <_decode_license+0x21>
65c88a31:	8b ab 20 03 00 00    	mov    0x320(%ebx),%ebp
65c88a37:	89 34 24             	mov    %esi,(%esp)
65c88a3a:	e8 a1 c4 ff ff       	call   65c84ee0 <__decode_long>
65c88a3f:	89 04 eb             	mov    %eax,(%ebx,%ebp,8)
65c88a42:	8b ab 20 03 00 00    	mov    0x320(%ebx),%ebp
65c88a48:	89 34 24             	mov    %esi,(%esp)
65c88a4b:	e8 90 c4 ff ff       	call   65c84ee0 <__decode_long>
65c88a50:	89 44 eb 04          	mov    %eax,0x4(%ebx,%ebp,8)
65c88a54:	83 83 20 03 00 00 01 	addl   $0x1,0x320(%ebx)
65c88a5b:	e9 01 ff ff ff       	jmp    65c88961 <_decode_license+0x21>
65c88a60:	8b ab c8 08 00 00    	mov    0x8c8(%ebx),%ebp
65c88a66:	89 34 24             	mov    %esi,(%esp)
65c88a69:	e8 92 c6 ff ff       	call   65c85100 <__decode_str_noalloc>
65c88a6e:	89 84 ab 38 07 00 00 	mov    %eax,0x738(%ebx,%ebp,4)
65c88a75:	83 83 c8 08 00 00 01 	addl   $0x1,0x8c8(%ebx)
65c88a7c:	e9 e0 fe ff ff       	jmp    65c88961 <_decode_license+0x21>
65c88a81:	89 34 24             	mov    %esi,(%esp)
65c88a84:	e8 57 c4 ff ff       	call   65c84ee0 <__decode_long>
65c88a89:	89 83 30 07 00 00    	mov    %eax,0x730(%ebx)
65c88a8f:	89 34 24             	mov    %esi,(%esp)
65c88a92:	e8 49 c4 ff ff       	call   65c84ee0 <__decode_long>
65c88a97:	89 83 34 07 00 00    	mov    %eax,0x734(%ebx)
65c88a9d:	e9 bf fe ff ff       	jmp    65c88961 <_decode_license+0x21>
65c88aa2:	89 34 24             	mov    %esi,(%esp)
65c88aa5:	e8 56 c6 ff ff       	call   65c85100 <__decode_str_noalloc>
65c88aaa:	89 83 2c 07 00 00    	mov    %eax,0x72c(%ebx)
65c88ab0:	e9 ac fe ff ff       	jmp    65c88961 <_decode_license+0x21>
65c88ab5:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c88ab9:	85 c0                	test   %eax,%eax
65c88abb:	0f 84 92 00 00 00    	je     65c88b53 <_decode_license+0x213>
65c88ac1:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
65c88ac7:	3b 44 24 1c          	cmp    0x1c(%esp),%eax
65c88acb:	0f 84 b9 00 00 00    	je     65c88b8a <_decode_license+0x24a>
65c88ad1:	8b 93 20 07 00 00    	mov    0x720(%ebx),%edx
65c88ad7:	89 34 24             	mov    %esi,(%esp)
65c88ada:	8d 2c 82             	lea    (%edx,%eax,4),%ebp
65c88add:	e8 1e c6 ff ff       	call   65c85100 <__decode_str_noalloc>
65c88ae2:	8b 93 28 07 00 00    	mov    0x728(%ebx),%edx
65c88ae8:	89 45 00             	mov    %eax,0x0(%ebp)
65c88aeb:	8b 83 24 07 00 00    	mov    0x724(%ebx),%eax
65c88af1:	89 34 24             	mov    %esi,(%esp)
65c88af4:	8d 2c 90             	lea    (%eax,%edx,4),%ebp
65c88af7:	e8 04 c6 ff ff       	call   65c85100 <__decode_str_noalloc>
65c88afc:	89 45 00             	mov    %eax,0x0(%ebp)
65c88aff:	83 83 28 07 00 00 01 	addl   $0x1,0x728(%ebx)
65c88b06:	e9 56 fe ff ff       	jmp    65c88961 <_decode_license+0x21>
65c88b0b:	90                   	nop
65c88b0c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c88b10:	89 34 24             	mov    %esi,(%esp)
65c88b13:	e8 e8 c5 ff ff       	call   65c85100 <__decode_str_noalloc>
65c88b18:	89 83 1c 07 00 00    	mov    %eax,0x71c(%ebx)
65c88b1e:	e9 3e fe ff ff       	jmp    65c88961 <_decode_license+0x21>
65c88b23:	89 34 24             	mov    %esi,(%esp)
65c88b26:	e8 b5 c3 ff ff       	call   65c84ee0 <__decode_long>
65c88b2b:	89 83 18 07 00 00    	mov    %eax,0x718(%ebx)
65c88b31:	e9 2b fe ff ff       	jmp    65c88961 <_decode_license+0x21>
65c88b36:	8d 76 00             	lea    0x0(%esi),%esi
65c88b39:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c88b40:	89 34 24             	mov    %esi,(%esp)
65c88b43:	e8 98 c3 ff ff       	call   65c84ee0 <__decode_long>
65c88b48:	89 83 14 07 00 00    	mov    %eax,0x714(%ebx)
65c88b4e:	e9 0e fe ff ff       	jmp    65c88961 <_decode_license+0x21>
65c88b53:	c7 04 24 28 00 00 00 	movl   $0x28,(%esp)
65c88b5a:	e8 21 25 00 00       	call   65c8b080 <_ruby_xmalloc>
65c88b5f:	89 83 20 07 00 00    	mov    %eax,0x720(%ebx)
65c88b65:	c7 04 24 28 00 00 00 	movl   $0x28,(%esp)
65c88b6c:	e8 0f 25 00 00       	call   65c8b080 <_ruby_xmalloc>
65c88b71:	c7 44 24 1c 0a 00 00 	movl   $0xa,0x1c(%esp)
65c88b78:	00 
65c88b79:	89 83 24 07 00 00    	mov    %eax,0x724(%ebx)
65c88b7f:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
65c88b85:	e9 47 ff ff ff       	jmp    65c88ad1 <_decode_license+0x191>
65c88b8a:	83 44 24 1c 0a       	addl   $0xa,0x1c(%esp)
65c88b8f:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c88b93:	8d 2c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebp
65c88b9a:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c88b9e:	8b 83 20 07 00 00    	mov    0x720(%ebx),%eax
65c88ba4:	89 04 24             	mov    %eax,(%esp)
65c88ba7:	e8 c4 24 00 00       	call   65c8b070 <_ruby_xrealloc>
65c88bac:	89 83 20 07 00 00    	mov    %eax,0x720(%ebx)
65c88bb2:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c88bb6:	8b 83 24 07 00 00    	mov    0x724(%ebx),%eax
65c88bbc:	89 04 24             	mov    %eax,(%esp)
65c88bbf:	e8 ac 24 00 00       	call   65c8b070 <_ruby_xrealloc>
65c88bc4:	89 83 24 07 00 00    	mov    %eax,0x724(%ebx)
65c88bca:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
65c88bd0:	e9 fc fe ff ff       	jmp    65c88ad1 <_decode_license+0x191>
65c88bd5:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c88bd9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c88be0 <_free_license>:
65c88be0:	53                   	push   %ebx
65c88be1:	83 ec 18             	sub    $0x18,%esp
65c88be4:	8b 5c 24 20          	mov    0x20(%esp),%ebx
65c88be8:	85 db                	test   %ebx,%ebx
65c88bea:	74 44                	je     65c88c30 <_free_license+0x50>
65c88bec:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
65c88bf2:	85 c0                	test   %eax,%eax
65c88bf4:	75 0d                	jne    65c88c03 <_free_license+0x23>
65c88bf6:	89 5c 24 20          	mov    %ebx,0x20(%esp)
65c88bfa:	83 c4 18             	add    $0x18,%esp
65c88bfd:	5b                   	pop    %ebx
65c88bfe:	e9 85 24 00 00       	jmp    65c8b088 <_ruby_xfree>
65c88c03:	8b 83 20 07 00 00    	mov    0x720(%ebx),%eax
65c88c09:	89 04 24             	mov    %eax,(%esp)
65c88c0c:	e8 77 24 00 00       	call   65c8b088 <_ruby_xfree>
65c88c11:	8b 83 24 07 00 00    	mov    0x724(%ebx),%eax
65c88c17:	89 04 24             	mov    %eax,(%esp)
65c88c1a:	e8 69 24 00 00       	call   65c8b088 <_ruby_xfree>
65c88c1f:	89 5c 24 20          	mov    %ebx,0x20(%esp)
65c88c23:	83 c4 18             	add    $0x18,%esp
65c88c26:	5b                   	pop    %ebx
65c88c27:	e9 5c 24 00 00       	jmp    65c8b088 <_ruby_xfree>
65c88c2c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c88c30:	83 c4 18             	add    $0x18,%esp
65c88c33:	5b                   	pop    %ebx
65c88c34:	c3                   	ret
65c88c35:	90                   	nop
65c88c36:	90                   	nop
65c88c37:	90                   	nop
65c88c38:	90                   	nop
65c88c39:	90                   	nop
65c88c3a:	90                   	nop
65c88c3b:	90                   	nop
65c88c3c:	90                   	nop
65c88c3d:	90                   	nop
65c88c3e:	90                   	nop
65c88c3f:	90                   	nop

65c88c40 <_get_utc_time>:
65c88c40:	56                   	push   %esi
65c88c41:	53                   	push   %ebx
65c88c42:	81 ec c4 01 00 00    	sub    $0x1c4,%esp
65c88c48:	8d 44 24 30          	lea    0x30(%esp),%eax
65c88c4c:	c7 04 24 01 01 00 00 	movl   $0x101,(%esp)
65c88c53:	89 44 24 04          	mov    %eax,0x4(%esp)
65c88c57:	ff 15 d4 53 c9 65    	call   *0x65c953d4
65c88c5d:	83 ec 08             	sub    $0x8,%esp
65c88c60:	85 c0                	test   %eax,%eax
65c88c62:	74 0c                	je     65c88c70 <_get_utc_time+0x30>
65c88c64:	31 c0                	xor    %eax,%eax
65c88c66:	81 c4 c4 01 00 00    	add    $0x1c4,%esp
65c88c6c:	5b                   	pop    %ebx
65c88c6d:	5e                   	pop    %esi
65c88c6e:	c3                   	ret
65c88c6f:	90                   	nop
65c88c70:	8b 84 24 d0 01 00 00 	mov    0x1d0(%esp),%eax
65c88c77:	89 04 24             	mov    %eax,(%esp)
65c88c7a:	ff 15 e4 53 c9 65    	call   *0x65c953e4
65c88c80:	83 ec 04             	sub    $0x4,%esp
65c88c83:	85 c0                	test   %eax,%eax
65c88c85:	89 c6                	mov    %eax,%esi
65c88c87:	74 db                	je     65c88c64 <_get_utc_time+0x24>
65c88c89:	c7 44 24 08 06 00 00 	movl   $0x6,0x8(%esp)
65c88c90:	00 
65c88c91:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c88c98:	00 
65c88c99:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
65c88ca0:	ff 15 04 54 c9 65    	call   *0x65c95404
65c88ca6:	83 ec 0c             	sub    $0xc,%esp
65c88ca9:	85 c0                	test   %eax,%eax
65c88cab:	89 c3                	mov    %eax,%ebx
65c88cad:	78 b5                	js     65c88c64 <_get_utc_time+0x24>
65c88caf:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
65c88cb6:	00 
65c88cb7:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%esp)
65c88cbe:	00 
65c88cbf:	b9 02 00 00 00       	mov    $0x2,%ecx
65c88cc4:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
65c88ccb:	00 
65c88ccc:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%esp)
65c88cd3:	00 
65c88cd4:	8d 44 24 20          	lea    0x20(%esp),%eax
65c88cd8:	8b 56 0c             	mov    0xc(%esi),%edx
65c88cdb:	66 89 4c 24 20       	mov    %cx,0x20(%esp)
65c88ce0:	be 00 25 00 00       	mov    $0x2500,%esi
65c88ce5:	8b 12                	mov    (%edx),%edx
65c88ce7:	8b 12                	mov    (%edx),%edx
65c88ce9:	66 89 74 24 22       	mov    %si,0x22(%esp)
65c88cee:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
65c88cf5:	00 
65c88cf6:	89 44 24 04          	mov    %eax,0x4(%esp)
65c88cfa:	89 1c 24             	mov    %ebx,(%esp)
65c88cfd:	89 54 24 24          	mov    %edx,0x24(%esp)
65c88d01:	ff 15 e0 53 c9 65    	call   *0x65c953e0
65c88d07:	83 ec 0c             	sub    $0xc,%esp
65c88d0a:	85 c0                	test   %eax,%eax
65c88d0c:	78 74                	js     65c88d82 <_get_utc_time+0x142>
65c88d0e:	8d 44 24 18          	lea    0x18(%esp),%eax
65c88d12:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c88d19:	00 
65c88d1a:	c7 44 24 08 04 00 00 	movl   $0x4,0x8(%esp)
65c88d21:	00 
65c88d22:	89 1c 24             	mov    %ebx,(%esp)
65c88d25:	89 44 24 04          	mov    %eax,0x4(%esp)
65c88d29:	ff 15 f8 53 c9 65    	call   *0x65c953f8
65c88d2f:	83 ec 10             	sub    $0x10,%esp
65c88d32:	89 c6                	mov    %eax,%esi
65c88d34:	8d 44 24 1c          	lea    0x1c(%esp),%eax
65c88d38:	89 04 24             	mov    %eax,(%esp)
65c88d3b:	e8 88 34 00 00       	call   65c8c1c8 <__time32>
65c88d40:	89 1c 24             	mov    %ebx,(%esp)
65c88d43:	ff 15 dc 53 c9 65    	call   *0x65c953dc
65c88d49:	83 ec 04             	sub    $0x4,%esp
65c88d4c:	85 f6                	test   %esi,%esi
65c88d4e:	0f 84 10 ff ff ff    	je     65c88c64 <_get_utc_time+0x24>
65c88d54:	8b 44 24 18          	mov    0x18(%esp),%eax
65c88d58:	8b 94 24 d4 01 00 00 	mov    0x1d4(%esp),%edx
65c88d5f:	0f c8                	bswap  %eax
65c88d61:	05 80 81 55 7c       	add    $0x7c558180,%eax
65c88d66:	85 d2                	test   %edx,%edx
65c88d68:	0f 84 f8 fe ff ff    	je     65c88c66 <_get_utc_time+0x26>
65c88d6e:	89 c2                	mov    %eax,%edx
65c88d70:	2b 54 24 1c          	sub    0x1c(%esp),%edx
65c88d74:	8b 8c 24 d4 01 00 00 	mov    0x1d4(%esp),%ecx
65c88d7b:	89 11                	mov    %edx,(%ecx)
65c88d7d:	e9 e4 fe ff ff       	jmp    65c88c66 <_get_utc_time+0x26>
65c88d82:	89 1c 24             	mov    %ebx,(%esp)
65c88d85:	ff 15 dc 53 c9 65    	call   *0x65c953dc
65c88d8b:	83 ec 04             	sub    $0x4,%esp
65c88d8e:	e9 d1 fe ff ff       	jmp    65c88c64 <_get_utc_time+0x24>
65c88d93:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c88d99:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c88da0 <_get_ntp_time>:
65c88da0:	55                   	push   %ebp
65c88da1:	57                   	push   %edi
65c88da2:	56                   	push   %esi
65c88da3:	53                   	push   %ebx
65c88da4:	81 ec fc 01 00 00    	sub    $0x1fc,%esp
65c88daa:	8d 44 24 60          	lea    0x60(%esp),%eax
65c88dae:	c7 04 24 01 01 00 00 	movl   $0x101,(%esp)
65c88db5:	89 44 24 04          	mov    %eax,0x4(%esp)
65c88db9:	ff 15 d4 53 c9 65    	call   *0x65c953d4
65c88dbf:	83 ec 08             	sub    $0x8,%esp
65c88dc2:	85 c0                	test   %eax,%eax
65c88dc4:	74 0d                	je     65c88dd3 <_get_ntp_time+0x33>
65c88dc6:	31 c0                	xor    %eax,%eax
65c88dc8:	81 c4 fc 01 00 00    	add    $0x1fc,%esp
65c88dce:	5b                   	pop    %ebx
65c88dcf:	5e                   	pop    %esi
65c88dd0:	5f                   	pop    %edi
65c88dd1:	5d                   	pop    %ebp
65c88dd2:	c3                   	ret
65c88dd3:	89 c3                	mov    %eax,%ebx
65c88dd5:	8b 84 24 10 02 00 00 	mov    0x210(%esp),%eax
65c88ddc:	89 04 24             	mov    %eax,(%esp)
65c88ddf:	ff 15 e4 53 c9 65    	call   *0x65c953e4
65c88de5:	83 ec 04             	sub    $0x4,%esp
65c88de8:	85 c0                	test   %eax,%eax
65c88dea:	89 c7                	mov    %eax,%edi
65c88dec:	74 d8                	je     65c88dc6 <_get_ntp_time+0x26>
65c88dee:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c88df5:	00 
65c88df6:	c7 44 24 04 02 00 00 	movl   $0x2,0x4(%esp)
65c88dfd:	00 
65c88dfe:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
65c88e05:	ff 15 04 54 c9 65    	call   *0x65c95404
65c88e0b:	83 ec 0c             	sub    $0xc,%esp
65c88e0e:	85 c0                	test   %eax,%eax
65c88e10:	89 c6                	mov    %eax,%esi
65c88e12:	78 b2                	js     65c88dc6 <_get_ntp_time+0x26>
65c88e14:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
65c88e1b:	00 
65c88e1c:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%esp)
65c88e23:	00 
65c88e24:	b9 02 00 00 00       	mov    $0x2,%ecx
65c88e29:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
65c88e30:	00 
65c88e31:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%esp)
65c88e38:	00 
65c88e39:	8d 44 24 20          	lea    0x20(%esp),%eax
65c88e3d:	8b 57 0c             	mov    0xc(%edi),%edx
65c88e40:	66 89 4c 24 20       	mov    %cx,0x20(%esp)
65c88e45:	bf 00 7b 00 00       	mov    $0x7b00,%edi
65c88e4a:	8b 12                	mov    (%edx),%edx
65c88e4c:	8b 12                	mov    (%edx),%edx
65c88e4e:	66 89 7c 24 22       	mov    %di,0x22(%esp)
65c88e53:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
65c88e5a:	00 
65c88e5b:	89 44 24 04          	mov    %eax,0x4(%esp)
65c88e5f:	89 34 24             	mov    %esi,(%esp)
65c88e62:	89 54 24 24          	mov    %edx,0x24(%esp)
65c88e66:	ff 15 e0 53 c9 65    	call   *0x65c953e0
65c88e6c:	83 ec 0c             	sub    $0xc,%esp
65c88e6f:	85 c0                	test   %eax,%eax
65c88e71:	0f 88 e9 00 00 00    	js     65c88f60 <_get_ntp_time+0x1c0>
65c88e77:	8d 6c 24 30          	lea    0x30(%esp),%ebp
65c88e7b:	89 d8                	mov    %ebx,%eax
65c88e7d:	b9 0c 00 00 00       	mov    $0xc,%ecx
65c88e82:	8d 5c 24 1c          	lea    0x1c(%esp),%ebx
65c88e86:	89 ef                	mov    %ebp,%edi
65c88e88:	f3 ab                	rep stos %eax,%es:(%edi)
65c88e8a:	89 1c 24             	mov    %ebx,(%esp)
65c88e8d:	e8 36 33 00 00       	call   65c8c1c8 <__time32>
65c88e92:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c88e96:	c6 44 24 30 1b       	movb   $0x1b,0x30(%esp)
65c88e9b:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c88ea2:	00 
65c88ea3:	c7 44 24 08 30 00 00 	movl   $0x30,0x8(%esp)
65c88eaa:	00 
65c88eab:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c88eaf:	89 34 24             	mov    %esi,(%esp)
65c88eb2:	0f c8                	bswap  %eax
65c88eb4:	89 44 24 58          	mov    %eax,0x58(%esp)
65c88eb8:	ff 15 00 54 c9 65    	call   *0x65c95400
65c88ebe:	83 ec 10             	sub    $0x10,%esp
65c88ec1:	83 f8 30             	cmp    $0x30,%eax
65c88ec4:	0f 85 fc fe ff ff    	jne    65c88dc6 <_get_ntp_time+0x26>
65c88eca:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c88ed1:	00 
65c88ed2:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c88ed9:	00 
65c88eda:	89 34 24             	mov    %esi,(%esp)
65c88edd:	e8 9e 00 00 00       	call   65c88f80 <_socket_wait>
65c88ee2:	85 c0                	test   %eax,%eax
65c88ee4:	0f 8e dc fe ff ff    	jle    65c88dc6 <_get_ntp_time+0x26>
65c88eea:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c88ef1:	00 
65c88ef2:	c7 44 24 08 30 00 00 	movl   $0x30,0x8(%esp)
65c88ef9:	00 
65c88efa:	89 6c 24 04          	mov    %ebp,0x4(%esp)
65c88efe:	89 34 24             	mov    %esi,(%esp)
65c88f01:	ff 15 f8 53 c9 65    	call   *0x65c953f8
65c88f07:	83 ec 10             	sub    $0x10,%esp
65c88f0a:	89 c7                	mov    %eax,%edi
65c88f0c:	89 1c 24             	mov    %ebx,(%esp)
65c88f0f:	e8 b4 32 00 00       	call   65c8c1c8 <__time32>
65c88f14:	89 34 24             	mov    %esi,(%esp)
65c88f17:	ff 15 dc 53 c9 65    	call   *0x65c953dc
65c88f1d:	83 ec 04             	sub    $0x4,%esp
65c88f20:	83 ff 30             	cmp    $0x30,%edi
65c88f23:	0f 85 9d fe ff ff    	jne    65c88dc6 <_get_ntp_time+0x26>
65c88f29:	8b 44 24 58          	mov    0x58(%esp),%eax
65c88f2d:	8b 94 24 14 02 00 00 	mov    0x214(%esp),%edx
65c88f34:	0f c8                	bswap  %eax
65c88f36:	05 80 81 55 7c       	add    $0x7c558180,%eax
65c88f3b:	85 d2                	test   %edx,%edx
65c88f3d:	0f 84 85 fe ff ff    	je     65c88dc8 <_get_ntp_time+0x28>
65c88f43:	89 c2                	mov    %eax,%edx
65c88f45:	2b 54 24 1c          	sub    0x1c(%esp),%edx
65c88f49:	8b 8c 24 14 02 00 00 	mov    0x214(%esp),%ecx
65c88f50:	89 11                	mov    %edx,(%ecx)
65c88f52:	e9 71 fe ff ff       	jmp    65c88dc8 <_get_ntp_time+0x28>
65c88f57:	89 f6                	mov    %esi,%esi
65c88f59:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c88f60:	89 34 24             	mov    %esi,(%esp)
65c88f63:	ff 15 dc 53 c9 65    	call   *0x65c953dc
65c88f69:	83 ec 04             	sub    $0x4,%esp
65c88f6c:	e9 55 fe ff ff       	jmp    65c88dc6 <_get_ntp_time+0x26>
65c88f71:	90                   	nop
65c88f72:	90                   	nop
65c88f73:	90                   	nop
65c88f74:	90                   	nop
65c88f75:	90                   	nop
65c88f76:	90                   	nop
65c88f77:	90                   	nop
65c88f78:	90                   	nop
65c88f79:	90                   	nop
65c88f7a:	90                   	nop
65c88f7b:	90                   	nop
65c88f7c:	90                   	nop
65c88f7d:	90                   	nop
65c88f7e:	90                   	nop
65c88f7f:	90                   	nop

65c88f80 <_socket_wait>:
65c88f80:	53                   	push   %ebx
65c88f81:	81 ec 38 01 00 00    	sub    $0x138,%esp
65c88f87:	8b 84 24 48 01 00 00 	mov    0x148(%esp),%eax
65c88f8e:	8b 94 24 40 01 00 00 	mov    0x140(%esp),%edx
65c88f95:	85 c0                	test   %eax,%eax
65c88f97:	75 67                	jne    65c89000 <_socket_wait+0x80>
65c88f99:	8d 4c 24 2c          	lea    0x2c(%esp),%ecx
65c88f9d:	31 db                	xor    %ebx,%ebx
65c88f9f:	83 bc 24 44 01 00 00 	cmpl   $0x1,0x144(%esp)
65c88fa6:	01 
65c88fa7:	89 54 24 30          	mov    %edx,0x30(%esp)
65c88fab:	89 5c 24 08          	mov    %ebx,0x8(%esp)
65c88faf:	c7 44 24 2c 01 00 00 	movl   $0x1,0x2c(%esp)
65c88fb6:	00 
65c88fb7:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
65c88fbe:	00 
65c88fbf:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c88fc6:	00 
65c88fc7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
65c88fcb:	19 c0                	sbb    %eax,%eax
65c88fcd:	83 c2 01             	add    $0x1,%edx
65c88fd0:	f7 d0                	not    %eax
65c88fd2:	89 14 24             	mov    %edx,(%esp)
65c88fd5:	25 2c 01 00 00       	and    $0x12c,%eax
65c88fda:	89 44 24 24          	mov    %eax,0x24(%esp)
65c88fde:	8d 44 24 24          	lea    0x24(%esp),%eax
65c88fe2:	89 44 24 10          	mov    %eax,0x10(%esp)
65c88fe6:	ff 15 fc 53 c9 65    	call   *0x65c953fc
65c88fec:	83 ec 14             	sub    $0x14,%esp
65c88fef:	81 c4 38 01 00 00    	add    $0x138,%esp
65c88ff5:	5b                   	pop    %ebx
65c88ff6:	c3                   	ret
65c88ff7:	89 f6                	mov    %esi,%esi
65c88ff9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c89000:	8d 5c 24 2c          	lea    0x2c(%esp),%ebx
65c89004:	31 c9                	xor    %ecx,%ecx
65c89006:	eb 97                	jmp    65c88f9f <_socket_wait+0x1f>
65c89008:	90                   	nop
65c89009:	90                   	nop
65c8900a:	90                   	nop
65c8900b:	90                   	nop
65c8900c:	90                   	nop
65c8900d:	90                   	nop
65c8900e:	90                   	nop
65c8900f:	90                   	nop
65c89010:	55                   	push   %ebp
65c89011:	57                   	push   %edi
65c89012:	56                   	push   %esi
65c89013:	53                   	push   %ebx
65c89014:	83 ec 44             	sub    $0x44,%esp
65c89017:	0f b6 4a 02          	movzbl 0x2(%edx),%ecx
65c8901b:	89 cb                	mov    %ecx,%ebx
65c8901d:	0f b6 4a 01          	movzbl 0x1(%edx),%ecx
65c89021:	c1 e3 10             	shl    $0x10,%ebx
65c89024:	c1 e1 08             	shl    $0x8,%ecx
65c89027:	09 d9                	or     %ebx,%ecx
65c89029:	0f b6 1a             	movzbl (%edx),%ebx
65c8902c:	09 d9                	or     %ebx,%ecx
65c8902e:	0f b6 5a 03          	movzbl 0x3(%edx),%ebx
65c89032:	c1 e3 18             	shl    $0x18,%ebx
65c89035:	09 d9                	or     %ebx,%ecx
65c89037:	89 cf                	mov    %ecx,%edi
65c89039:	0f b6 4a 06          	movzbl 0x6(%edx),%ecx
65c8903d:	89 cb                	mov    %ecx,%ebx
65c8903f:	0f b6 4a 05          	movzbl 0x5(%edx),%ecx
65c89043:	c1 e3 10             	shl    $0x10,%ebx
65c89046:	c1 e1 08             	shl    $0x8,%ecx
65c89049:	09 d9                	or     %ebx,%ecx
65c8904b:	0f b6 5a 04          	movzbl 0x4(%edx),%ebx
65c8904f:	09 d9                	or     %ebx,%ecx
65c89051:	0f b6 5a 07          	movzbl 0x7(%edx),%ebx
65c89055:	c1 e3 18             	shl    $0x18,%ebx
65c89058:	09 d9                	or     %ebx,%ecx
65c8905a:	89 ce                	mov    %ecx,%esi
65c8905c:	0f b6 4a 09          	movzbl 0x9(%edx),%ecx
65c89060:	89 cb                	mov    %ecx,%ebx
65c89062:	0f b6 4a 0a          	movzbl 0xa(%edx),%ecx
65c89066:	c1 e3 08             	shl    $0x8,%ebx
65c89069:	c1 e1 10             	shl    $0x10,%ecx
65c8906c:	09 d9                	or     %ebx,%ecx
65c8906e:	0f b6 5a 08          	movzbl 0x8(%edx),%ebx
65c89072:	09 d9                	or     %ebx,%ecx
65c89074:	0f b6 5a 0b          	movzbl 0xb(%edx),%ebx
65c89078:	c1 e3 18             	shl    $0x18,%ebx
65c8907b:	09 d9                	or     %ebx,%ecx
65c8907d:	89 0c 24             	mov    %ecx,(%esp)
65c89080:	0f b6 4a 0d          	movzbl 0xd(%edx),%ecx
65c89084:	89 cb                	mov    %ecx,%ebx
65c89086:	0f b6 4a 0e          	movzbl 0xe(%edx),%ecx
65c8908a:	c1 e3 08             	shl    $0x8,%ebx
65c8908d:	c1 e1 10             	shl    $0x10,%ecx
65c89090:	09 d9                	or     %ebx,%ecx
65c89092:	0f b6 5a 0c          	movzbl 0xc(%edx),%ebx
65c89096:	09 d9                	or     %ebx,%ecx
65c89098:	0f b6 5a 0f          	movzbl 0xf(%edx),%ebx
65c8909c:	c1 e3 18             	shl    $0x18,%ebx
65c8909f:	09 d9                	or     %ebx,%ecx
65c890a1:	89 4c 24 04          	mov    %ecx,0x4(%esp)
65c890a5:	0f b6 4a 11          	movzbl 0x11(%edx),%ecx
65c890a9:	89 cb                	mov    %ecx,%ebx
65c890ab:	0f b6 4a 12          	movzbl 0x12(%edx),%ecx
65c890af:	c1 e3 08             	shl    $0x8,%ebx
65c890b2:	c1 e1 10             	shl    $0x10,%ecx
65c890b5:	09 d9                	or     %ebx,%ecx
65c890b7:	0f b6 5a 10          	movzbl 0x10(%edx),%ebx
65c890bb:	09 d9                	or     %ebx,%ecx
65c890bd:	0f b6 5a 13          	movzbl 0x13(%edx),%ebx
65c890c1:	89 cd                	mov    %ecx,%ebp
65c890c3:	0f b6 4a 15          	movzbl 0x15(%edx),%ecx
65c890c7:	c1 e3 18             	shl    $0x18,%ebx
65c890ca:	09 dd                	or     %ebx,%ebp
65c890cc:	89 cb                	mov    %ecx,%ebx
65c890ce:	0f b6 4a 16          	movzbl 0x16(%edx),%ecx
65c890d2:	c1 e3 08             	shl    $0x8,%ebx
65c890d5:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c890d9:	c1 e1 10             	shl    $0x10,%ecx
65c890dc:	09 d9                	or     %ebx,%ecx
65c890de:	0f b6 5a 14          	movzbl 0x14(%edx),%ebx
65c890e2:	09 d9                	or     %ebx,%ecx
65c890e4:	0f b6 5a 17          	movzbl 0x17(%edx),%ebx
65c890e8:	c1 e3 18             	shl    $0x18,%ebx
65c890eb:	09 d9                	or     %ebx,%ecx
65c890ed:	89 cd                	mov    %ecx,%ebp
65c890ef:	0f b6 4a 19          	movzbl 0x19(%edx),%ecx
65c890f3:	89 cb                	mov    %ecx,%ebx
65c890f5:	0f b6 4a 1a          	movzbl 0x1a(%edx),%ecx
65c890f9:	c1 e3 08             	shl    $0x8,%ebx
65c890fc:	c1 e1 10             	shl    $0x10,%ecx
65c890ff:	09 d9                	or     %ebx,%ecx
65c89101:	0f b6 5a 18          	movzbl 0x18(%edx),%ebx
65c89105:	09 d9                	or     %ebx,%ecx
65c89107:	0f b6 5a 1b          	movzbl 0x1b(%edx),%ebx
65c8910b:	c1 e3 18             	shl    $0x18,%ebx
65c8910e:	09 d9                	or     %ebx,%ecx
65c89110:	89 4c 24 10          	mov    %ecx,0x10(%esp)
65c89114:	0f b6 4a 1d          	movzbl 0x1d(%edx),%ecx
65c89118:	89 cb                	mov    %ecx,%ebx
65c8911a:	0f b6 4a 1e          	movzbl 0x1e(%edx),%ecx
65c8911e:	c1 e3 08             	shl    $0x8,%ebx
65c89121:	c1 e1 10             	shl    $0x10,%ecx
65c89124:	09 d9                	or     %ebx,%ecx
65c89126:	0f b6 5a 1c          	movzbl 0x1c(%edx),%ebx
65c8912a:	09 d9                	or     %ebx,%ecx
65c8912c:	0f b6 5a 1f          	movzbl 0x1f(%edx),%ebx
65c89130:	c1 e3 18             	shl    $0x18,%ebx
65c89133:	09 d9                	or     %ebx,%ecx
65c89135:	89 4c 24 14          	mov    %ecx,0x14(%esp)
65c89139:	0f b6 4a 21          	movzbl 0x21(%edx),%ecx
65c8913d:	89 cb                	mov    %ecx,%ebx
65c8913f:	0f b6 4a 22          	movzbl 0x22(%edx),%ecx
65c89143:	c1 e3 08             	shl    $0x8,%ebx
65c89146:	c1 e1 10             	shl    $0x10,%ecx
65c89149:	09 d9                	or     %ebx,%ecx
65c8914b:	0f b6 5a 20          	movzbl 0x20(%edx),%ebx
65c8914f:	09 d9                	or     %ebx,%ecx
65c89151:	0f b6 5a 23          	movzbl 0x23(%edx),%ebx
65c89155:	c1 e3 18             	shl    $0x18,%ebx
65c89158:	09 d9                	or     %ebx,%ecx
65c8915a:	89 4c 24 18          	mov    %ecx,0x18(%esp)
65c8915e:	0f b6 4a 25          	movzbl 0x25(%edx),%ecx
65c89162:	89 cb                	mov    %ecx,%ebx
65c89164:	0f b6 4a 26          	movzbl 0x26(%edx),%ecx
65c89168:	c1 e3 08             	shl    $0x8,%ebx
65c8916b:	c1 e1 10             	shl    $0x10,%ecx
65c8916e:	09 d9                	or     %ebx,%ecx
65c89170:	0f b6 5a 24          	movzbl 0x24(%edx),%ebx
65c89174:	09 d9                	or     %ebx,%ecx
65c89176:	0f b6 5a 27          	movzbl 0x27(%edx),%ebx
65c8917a:	c1 e3 18             	shl    $0x18,%ebx
65c8917d:	09 d9                	or     %ebx,%ecx
65c8917f:	89 4c 24 1c          	mov    %ecx,0x1c(%esp)
65c89183:	0f b6 4a 29          	movzbl 0x29(%edx),%ecx
65c89187:	89 cb                	mov    %ecx,%ebx
65c89189:	0f b6 4a 2a          	movzbl 0x2a(%edx),%ecx
65c8918d:	c1 e3 08             	shl    $0x8,%ebx
65c89190:	c1 e1 10             	shl    $0x10,%ecx
65c89193:	09 d9                	or     %ebx,%ecx
65c89195:	0f b6 5a 28          	movzbl 0x28(%edx),%ebx
65c89199:	09 d9                	or     %ebx,%ecx
65c8919b:	0f b6 5a 2b          	movzbl 0x2b(%edx),%ebx
65c8919f:	c1 e3 18             	shl    $0x18,%ebx
65c891a2:	09 d9                	or     %ebx,%ecx
65c891a4:	89 4c 24 20          	mov    %ecx,0x20(%esp)
65c891a8:	0f b6 4a 2d          	movzbl 0x2d(%edx),%ecx
65c891ac:	89 cb                	mov    %ecx,%ebx
65c891ae:	0f b6 4a 2e          	movzbl 0x2e(%edx),%ecx
65c891b2:	c1 e3 08             	shl    $0x8,%ebx
65c891b5:	c1 e1 10             	shl    $0x10,%ecx
65c891b8:	09 d9                	or     %ebx,%ecx
65c891ba:	0f b6 5a 2c          	movzbl 0x2c(%edx),%ebx
65c891be:	09 d9                	or     %ebx,%ecx
65c891c0:	0f b6 5a 2f          	movzbl 0x2f(%edx),%ebx
65c891c4:	c1 e3 18             	shl    $0x18,%ebx
65c891c7:	09 d9                	or     %ebx,%ecx
65c891c9:	89 4c 24 24          	mov    %ecx,0x24(%esp)
65c891cd:	0f b6 4a 31          	movzbl 0x31(%edx),%ecx
65c891d1:	89 cb                	mov    %ecx,%ebx
65c891d3:	0f b6 4a 32          	movzbl 0x32(%edx),%ecx
65c891d7:	c1 e3 08             	shl    $0x8,%ebx
65c891da:	c1 e1 10             	shl    $0x10,%ecx
65c891dd:	09 d9                	or     %ebx,%ecx
65c891df:	0f b6 5a 30          	movzbl 0x30(%edx),%ebx
65c891e3:	89 74 24 38          	mov    %esi,0x38(%esp)
65c891e7:	89 7c 24 34          	mov    %edi,0x34(%esp)
65c891eb:	09 d9                	or     %ebx,%ecx
65c891ed:	0f b6 5a 33          	movzbl 0x33(%edx),%ebx
65c891f1:	c1 e3 18             	shl    $0x18,%ebx
65c891f4:	09 d9                	or     %ebx,%ecx
65c891f6:	89 4c 24 28          	mov    %ecx,0x28(%esp)
65c891fa:	0f b6 4a 35          	movzbl 0x35(%edx),%ecx
65c891fe:	89 cb                	mov    %ecx,%ebx
65c89200:	0f b6 4a 36          	movzbl 0x36(%edx),%ecx
65c89204:	c1 e3 08             	shl    $0x8,%ebx
65c89207:	c1 e1 10             	shl    $0x10,%ecx
65c8920a:	09 d9                	or     %ebx,%ecx
65c8920c:	0f b6 5a 34          	movzbl 0x34(%edx),%ebx
65c89210:	09 d9                	or     %ebx,%ecx
65c89212:	0f b6 5a 37          	movzbl 0x37(%edx),%ebx
65c89216:	c1 e3 18             	shl    $0x18,%ebx
65c89219:	09 d9                	or     %ebx,%ecx
65c8921b:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
65c8921f:	0f b6 4a 39          	movzbl 0x39(%edx),%ecx
65c89223:	89 cb                	mov    %ecx,%ebx
65c89225:	0f b6 4a 3a          	movzbl 0x3a(%edx),%ecx
65c89229:	c1 e3 08             	shl    $0x8,%ebx
65c8922c:	c1 e1 10             	shl    $0x10,%ecx
65c8922f:	09 d9                	or     %ebx,%ecx
65c89231:	0f b6 5a 38          	movzbl 0x38(%edx),%ebx
65c89235:	09 d9                	or     %ebx,%ecx
65c89237:	0f b6 5a 3b          	movzbl 0x3b(%edx),%ebx
65c8923b:	c1 e3 18             	shl    $0x18,%ebx
65c8923e:	09 d9                	or     %ebx,%ecx
65c89240:	89 4c 24 30          	mov    %ecx,0x30(%esp)
65c89244:	0f b6 4a 3d          	movzbl 0x3d(%edx),%ecx
65c89248:	89 cb                	mov    %ecx,%ebx
65c8924a:	0f b6 4a 3e          	movzbl 0x3e(%edx),%ecx
65c8924e:	c1 e3 08             	shl    $0x8,%ebx
65c89251:	c1 e1 10             	shl    $0x10,%ecx
65c89254:	09 d9                	or     %ebx,%ecx
65c89256:	0f b6 5a 3c          	movzbl 0x3c(%edx),%ebx
65c8925a:	09 d9                	or     %ebx,%ecx
65c8925c:	0f b6 5a 3f          	movzbl 0x3f(%edx),%ebx
65c89260:	89 ca                	mov    %ecx,%edx
65c89262:	c1 e3 18             	shl    $0x18,%ebx
65c89265:	09 da                	or     %ebx,%edx
65c89267:	8b 18                	mov    (%eax),%ebx
65c89269:	89 54 24 08          	mov    %edx,0x8(%esp)
65c8926d:	8b 50 08             	mov    0x8(%eax),%edx
65c89270:	33 50 0c             	xor    0xc(%eax),%edx
65c89273:	23 50 04             	and    0x4(%eax),%edx
65c89276:	8d 8c 3b 78 a4 6a d7 	lea    -0x28955b88(%ebx,%edi,1),%ecx
65c8927d:	8b 58 0c             	mov    0xc(%eax),%ebx
65c89280:	33 50 0c             	xor    0xc(%eax),%edx
65c89283:	8d 9c 33 56 b7 c7 e8 	lea    -0x173848aa(%ebx,%esi,1),%ebx
65c8928a:	8b 70 04             	mov    0x4(%eax),%esi
65c8928d:	33 70 08             	xor    0x8(%eax),%esi
65c89290:	01 ca                	add    %ecx,%edx
65c89292:	c1 c2 07             	rol    $0x7,%edx
65c89295:	03 50 04             	add    0x4(%eax),%edx
65c89298:	89 f1                	mov    %esi,%ecx
65c8929a:	8b 70 08             	mov    0x8(%eax),%esi
65c8929d:	21 d1                	and    %edx,%ecx
65c8929f:	33 48 08             	xor    0x8(%eax),%ecx
65c892a2:	01 d9                	add    %ebx,%ecx
65c892a4:	8b 1c 24             	mov    (%esp),%ebx
65c892a7:	c1 c1 0c             	rol    $0xc,%ecx
65c892aa:	01 d1                	add    %edx,%ecx
65c892ac:	8d b4 1e db 70 20 24 	lea    0x242070db(%esi,%ebx,1),%esi
65c892b3:	8b 58 04             	mov    0x4(%eax),%ebx
65c892b6:	8b 7c 24 04          	mov    0x4(%esp),%edi
65c892ba:	31 d3                	xor    %edx,%ebx
65c892bc:	21 cb                	and    %ecx,%ebx
65c892be:	33 58 04             	xor    0x4(%eax),%ebx
65c892c1:	01 f3                	add    %esi,%ebx
65c892c3:	8b 70 04             	mov    0x4(%eax),%esi
65c892c6:	c1 cb 0f             	ror    $0xf,%ebx
65c892c9:	01 cb                	add    %ecx,%ebx
65c892cb:	8d bc 3e ee ce bd c1 	lea    -0x3e423112(%esi,%edi,1),%edi
65c892d2:	89 d6                	mov    %edx,%esi
65c892d4:	31 ce                	xor    %ecx,%esi
65c892d6:	21 de                	and    %ebx,%esi
65c892d8:	31 d6                	xor    %edx,%esi
65c892da:	01 fe                	add    %edi,%esi
65c892dc:	8b 7c 24 0c          	mov    0xc(%esp),%edi
65c892e0:	c1 ce 0a             	ror    $0xa,%esi
65c892e3:	01 de                	add    %ebx,%esi
65c892e5:	8d bc 3a af 0f 7c f5 	lea    -0xa83f051(%edx,%edi,1),%edi
65c892ec:	89 ca                	mov    %ecx,%edx
65c892ee:	31 da                	xor    %ebx,%edx
65c892f0:	21 f2                	and    %esi,%edx
65c892f2:	31 ca                	xor    %ecx,%edx
65c892f4:	01 fa                	add    %edi,%edx
65c892f6:	8d bc 29 2a c6 87 47 	lea    0x4787c62a(%ecx,%ebp,1),%edi
65c892fd:	89 d9                	mov    %ebx,%ecx
65c892ff:	c1 c2 07             	rol    $0x7,%edx
65c89302:	31 f1                	xor    %esi,%ecx
65c89304:	01 f2                	add    %esi,%edx
65c89306:	21 d1                	and    %edx,%ecx
65c89308:	31 d9                	xor    %ebx,%ecx
65c8930a:	01 f9                	add    %edi,%ecx
65c8930c:	8b 7c 24 10          	mov    0x10(%esp),%edi
65c89310:	c1 c1 0c             	rol    $0xc,%ecx
65c89313:	01 d1                	add    %edx,%ecx
65c89315:	8d bc 3b 13 46 30 a8 	lea    -0x57cfb9ed(%ebx,%edi,1),%edi
65c8931c:	89 f3                	mov    %esi,%ebx
65c8931e:	31 d3                	xor    %edx,%ebx
65c89320:	21 cb                	and    %ecx,%ebx
65c89322:	31 f3                	xor    %esi,%ebx
65c89324:	01 fb                	add    %edi,%ebx
65c89326:	8b 7c 24 14          	mov    0x14(%esp),%edi
65c8932a:	c1 cb 0f             	ror    $0xf,%ebx
65c8932d:	01 cb                	add    %ecx,%ebx
65c8932f:	8d bc 3e 01 95 46 fd 	lea    -0x2b96aff(%esi,%edi,1),%edi
65c89336:	89 d6                	mov    %edx,%esi
65c89338:	31 ce                	xor    %ecx,%esi
65c8933a:	21 de                	and    %ebx,%esi
65c8933c:	31 d6                	xor    %edx,%esi
65c8933e:	01 fe                	add    %edi,%esi
65c89340:	8b 7c 24 18          	mov    0x18(%esp),%edi
65c89344:	c1 ce 0a             	ror    $0xa,%esi
65c89347:	01 de                	add    %ebx,%esi
65c89349:	8d bc 3a d8 98 80 69 	lea    0x698098d8(%edx,%edi,1),%edi
65c89350:	89 ca                	mov    %ecx,%edx
65c89352:	31 da                	xor    %ebx,%edx
65c89354:	21 f2                	and    %esi,%edx
65c89356:	31 ca                	xor    %ecx,%edx
65c89358:	01 fa                	add    %edi,%edx
65c8935a:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
65c8935e:	c1 c2 07             	rol    $0x7,%edx
65c89361:	01 f2                	add    %esi,%edx
65c89363:	8d bc 39 af f7 44 8b 	lea    -0x74bb0851(%ecx,%edi,1),%edi
65c8936a:	89 d9                	mov    %ebx,%ecx
65c8936c:	31 f1                	xor    %esi,%ecx
65c8936e:	21 d1                	and    %edx,%ecx
65c89370:	31 d9                	xor    %ebx,%ecx
65c89372:	01 f9                	add    %edi,%ecx
65c89374:	8b 7c 24 20          	mov    0x20(%esp),%edi
65c89378:	c1 c1 0c             	rol    $0xc,%ecx
65c8937b:	01 d1                	add    %edx,%ecx
65c8937d:	8d bc 3b b1 5b ff ff 	lea    -0xa44f(%ebx,%edi,1),%edi
65c89384:	89 f3                	mov    %esi,%ebx
65c89386:	31 d3                	xor    %edx,%ebx
65c89388:	21 cb                	and    %ecx,%ebx
65c8938a:	31 f3                	xor    %esi,%ebx
65c8938c:	01 fb                	add    %edi,%ebx
65c8938e:	8b 7c 24 24          	mov    0x24(%esp),%edi
65c89392:	c1 cb 0f             	ror    $0xf,%ebx
65c89395:	01 cb                	add    %ecx,%ebx
65c89397:	8d bc 3e be d7 5c 89 	lea    -0x76a32842(%esi,%edi,1),%edi
65c8939e:	89 d6                	mov    %edx,%esi
65c893a0:	31 ce                	xor    %ecx,%esi
65c893a2:	21 de                	and    %ebx,%esi
65c893a4:	31 d6                	xor    %edx,%esi
65c893a6:	01 fe                	add    %edi,%esi
65c893a8:	8b 7c 24 28          	mov    0x28(%esp),%edi
65c893ac:	c1 ce 0a             	ror    $0xa,%esi
65c893af:	01 de                	add    %ebx,%esi
65c893b1:	8d bc 3a 22 11 90 6b 	lea    0x6b901122(%edx,%edi,1),%edi
65c893b8:	89 ca                	mov    %ecx,%edx
65c893ba:	31 da                	xor    %ebx,%edx
65c893bc:	21 f2                	and    %esi,%edx
65c893be:	31 ca                	xor    %ecx,%edx
65c893c0:	01 fa                	add    %edi,%edx
65c893c2:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
65c893c6:	c1 c2 07             	rol    $0x7,%edx
65c893c9:	01 f2                	add    %esi,%edx
65c893cb:	8d bc 39 93 71 98 fd 	lea    -0x2678e6d(%ecx,%edi,1),%edi
65c893d2:	89 d9                	mov    %ebx,%ecx
65c893d4:	31 f1                	xor    %esi,%ecx
65c893d6:	21 d1                	and    %edx,%ecx
65c893d8:	31 d9                	xor    %ebx,%ecx
65c893da:	01 f9                	add    %edi,%ecx
65c893dc:	8b 7c 24 30          	mov    0x30(%esp),%edi
65c893e0:	c1 c1 0c             	rol    $0xc,%ecx
65c893e3:	01 d1                	add    %edx,%ecx
65c893e5:	8d bc 3b 8e 43 79 a6 	lea    -0x5986bc72(%ebx,%edi,1),%edi
65c893ec:	89 f3                	mov    %esi,%ebx
65c893ee:	31 d3                	xor    %edx,%ebx
65c893f0:	21 cb                	and    %ecx,%ebx
65c893f2:	31 f3                	xor    %esi,%ebx
65c893f4:	01 fb                	add    %edi,%ebx
65c893f6:	8b 7c 24 08          	mov    0x8(%esp),%edi
65c893fa:	c1 cb 0f             	ror    $0xf,%ebx
65c893fd:	01 cb                	add    %ecx,%ebx
65c893ff:	8d bc 3e 21 08 b4 49 	lea    0x49b40821(%esi,%edi,1),%edi
65c89406:	89 d6                	mov    %edx,%esi
65c89408:	31 ce                	xor    %ecx,%esi
65c8940a:	21 de                	and    %ebx,%esi
65c8940c:	31 d6                	xor    %edx,%esi
65c8940e:	01 fe                	add    %edi,%esi
65c89410:	8b 7c 24 38          	mov    0x38(%esp),%edi
65c89414:	c1 ce 0a             	ror    $0xa,%esi
65c89417:	01 de                	add    %ebx,%esi
65c89419:	8d bc 3a 62 25 1e f6 	lea    -0x9e1da9e(%edx,%edi,1),%edi
65c89420:	89 da                	mov    %ebx,%edx
65c89422:	31 f2                	xor    %esi,%edx
65c89424:	21 ca                	and    %ecx,%edx
65c89426:	31 da                	xor    %ebx,%edx
65c89428:	01 fa                	add    %edi,%edx
65c8942a:	8b 7c 24 10          	mov    0x10(%esp),%edi
65c8942e:	c1 c2 05             	rol    $0x5,%edx
65c89431:	01 f2                	add    %esi,%edx
65c89433:	8d bc 39 40 b3 40 c0 	lea    -0x3fbf4cc0(%ecx,%edi,1),%edi
65c8943a:	89 f1                	mov    %esi,%ecx
65c8943c:	31 d1                	xor    %edx,%ecx
65c8943e:	21 d9                	and    %ebx,%ecx
65c89440:	31 f1                	xor    %esi,%ecx
65c89442:	01 f9                	add    %edi,%ecx
65c89444:	8b 7c 24 24          	mov    0x24(%esp),%edi
65c89448:	c1 c1 09             	rol    $0x9,%ecx
65c8944b:	01 d1                	add    %edx,%ecx
65c8944d:	8d bc 3b 51 5a 5e 26 	lea    0x265e5a51(%ebx,%edi,1),%edi
65c89454:	89 d3                	mov    %edx,%ebx
65c89456:	31 cb                	xor    %ecx,%ebx
65c89458:	21 f3                	and    %esi,%ebx
65c8945a:	31 d3                	xor    %edx,%ebx
65c8945c:	01 fb                	add    %edi,%ebx
65c8945e:	8b 7c 24 34          	mov    0x34(%esp),%edi
65c89462:	c1 c3 0e             	rol    $0xe,%ebx
65c89465:	01 cb                	add    %ecx,%ebx
65c89467:	8d bc 37 aa c7 b6 e9 	lea    -0x16493856(%edi,%esi,1),%edi
65c8946e:	89 ce                	mov    %ecx,%esi
65c89470:	31 de                	xor    %ebx,%esi
65c89472:	21 d6                	and    %edx,%esi
65c89474:	31 ce                	xor    %ecx,%esi
65c89476:	01 fe                	add    %edi,%esi
65c89478:	8d bc 2a 5d 10 2f d6 	lea    -0x29d0efa3(%edx,%ebp,1),%edi
65c8947f:	89 da                	mov    %ebx,%edx
65c89481:	c1 ce 0c             	ror    $0xc,%esi
65c89484:	01 de                	add    %ebx,%esi
65c89486:	31 f2                	xor    %esi,%edx
65c89488:	21 ca                	and    %ecx,%edx
65c8948a:	31 da                	xor    %ebx,%edx
65c8948c:	01 fa                	add    %edi,%edx
65c8948e:	8b 7c 24 20          	mov    0x20(%esp),%edi
65c89492:	c1 c2 05             	rol    $0x5,%edx
65c89495:	01 f2                	add    %esi,%edx
65c89497:	8d bc 39 53 14 44 02 	lea    0x2441453(%ecx,%edi,1),%edi
65c8949e:	89 f1                	mov    %esi,%ecx
65c894a0:	31 d1                	xor    %edx,%ecx
65c894a2:	21 d9                	and    %ebx,%ecx
65c894a4:	31 f1                	xor    %esi,%ecx
65c894a6:	01 f9                	add    %edi,%ecx
65c894a8:	8b 7c 24 08          	mov    0x8(%esp),%edi
65c894ac:	c1 c1 09             	rol    $0x9,%ecx
65c894af:	01 d1                	add    %edx,%ecx
65c894b1:	8d bc 3b 81 e6 a1 d8 	lea    -0x275e197f(%ebx,%edi,1),%edi
65c894b8:	89 d3                	mov    %edx,%ebx
65c894ba:	31 cb                	xor    %ecx,%ebx
65c894bc:	21 f3                	and    %esi,%ebx
65c894be:	31 d3                	xor    %edx,%ebx
65c894c0:	01 fb                	add    %edi,%ebx
65c894c2:	8b 7c 24 0c          	mov    0xc(%esp),%edi
65c894c6:	c1 c3 0e             	rol    $0xe,%ebx
65c894c9:	01 cb                	add    %ecx,%ebx
65c894cb:	8d bc 3e c8 fb d3 e7 	lea    -0x182c0438(%esi,%edi,1),%edi
65c894d2:	89 ce                	mov    %ecx,%esi
65c894d4:	31 de                	xor    %ebx,%esi
65c894d6:	21 d6                	and    %edx,%esi
65c894d8:	31 ce                	xor    %ecx,%esi
65c894da:	01 fe                	add    %edi,%esi
65c894dc:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
65c894e0:	c1 ce 0c             	ror    $0xc,%esi
65c894e3:	01 de                	add    %ebx,%esi
65c894e5:	8d bc 3a e6 cd e1 21 	lea    0x21e1cde6(%edx,%edi,1),%edi
65c894ec:	89 da                	mov    %ebx,%edx
65c894ee:	31 f2                	xor    %esi,%edx
65c894f0:	21 ca                	and    %ecx,%edx
65c894f2:	31 da                	xor    %ebx,%edx
65c894f4:	01 fa                	add    %edi,%edx
65c894f6:	8b 7c 24 30          	mov    0x30(%esp),%edi
65c894fa:	c1 c2 05             	rol    $0x5,%edx
65c894fd:	01 f2                	add    %esi,%edx
65c894ff:	8d bc 39 d6 07 37 c3 	lea    -0x3cc8f82a(%ecx,%edi,1),%edi
65c89506:	89 f1                	mov    %esi,%ecx
65c89508:	31 d1                	xor    %edx,%ecx
65c8950a:	21 d9                	and    %ebx,%ecx
65c8950c:	31 f1                	xor    %esi,%ecx
65c8950e:	01 f9                	add    %edi,%ecx
65c89510:	8b 7c 24 04          	mov    0x4(%esp),%edi
65c89514:	c1 c1 09             	rol    $0x9,%ecx
65c89517:	01 d1                	add    %edx,%ecx
65c89519:	8d bc 3b 87 0d d5 f4 	lea    -0xb2af279(%ebx,%edi,1),%edi
65c89520:	89 d3                	mov    %edx,%ebx
65c89522:	31 cb                	xor    %ecx,%ebx
65c89524:	21 f3                	and    %esi,%ebx
65c89526:	31 d3                	xor    %edx,%ebx
65c89528:	01 fb                	add    %edi,%ebx
65c8952a:	8b 7c 24 18          	mov    0x18(%esp),%edi
65c8952e:	c1 c3 0e             	rol    $0xe,%ebx
65c89531:	01 cb                	add    %ecx,%ebx
65c89533:	8d b4 3e ed 14 5a 45 	lea    0x455a14ed(%esi,%edi,1),%esi
65c8953a:	89 cf                	mov    %ecx,%edi
65c8953c:	31 df                	xor    %ebx,%edi
65c8953e:	21 d7                	and    %edx,%edi
65c89540:	31 cf                	xor    %ecx,%edi
65c89542:	01 f7                	add    %esi,%edi
65c89544:	8b 74 24 2c          	mov    0x2c(%esp),%esi
65c89548:	c1 cf 0c             	ror    $0xc,%edi
65c8954b:	01 df                	add    %ebx,%edi
65c8954d:	8d b4 32 05 e9 e3 a9 	lea    -0x561c16fb(%edx,%esi,1),%esi
65c89554:	89 da                	mov    %ebx,%edx
65c89556:	31 fa                	xor    %edi,%edx
65c89558:	21 ca                	and    %ecx,%edx
65c8955a:	31 da                	xor    %ebx,%edx
65c8955c:	01 f2                	add    %esi,%edx
65c8955e:	8b 34 24             	mov    (%esp),%esi
65c89561:	c1 c2 05             	rol    $0x5,%edx
65c89564:	01 fa                	add    %edi,%edx
65c89566:	8d b4 31 f8 a3 ef fc 	lea    -0x3105c08(%ecx,%esi,1),%esi
65c8956d:	89 f9                	mov    %edi,%ecx
65c8956f:	31 d1                	xor    %edx,%ecx
65c89571:	21 d9                	and    %ebx,%ecx
65c89573:	31 f9                	xor    %edi,%ecx
65c89575:	01 f1                	add    %esi,%ecx
65c89577:	8b 74 24 14          	mov    0x14(%esp),%esi
65c8957b:	c1 c1 09             	rol    $0x9,%ecx
65c8957e:	01 d1                	add    %edx,%ecx
65c89580:	8d 9c 33 d9 02 6f 67 	lea    0x676f02d9(%ebx,%esi,1),%ebx
65c89587:	89 d6                	mov    %edx,%esi
65c89589:	31 ce                	xor    %ecx,%esi
65c8958b:	21 fe                	and    %edi,%esi
65c8958d:	31 d6                	xor    %edx,%esi
65c8958f:	01 de                	add    %ebx,%esi
65c89591:	89 cb                	mov    %ecx,%ebx
65c89593:	c1 c6 0e             	rol    $0xe,%esi
65c89596:	01 ce                	add    %ecx,%esi
65c89598:	31 f3                	xor    %esi,%ebx
65c8959a:	89 5c 24 3c          	mov    %ebx,0x3c(%esp)
65c8959e:	8b 5c 24 28          	mov    0x28(%esp),%ebx
65c895a2:	8d 9c 1f 8a 4c 2a 8d 	lea    -0x72d5b376(%edi,%ebx,1),%ebx
65c895a9:	89 5c 24 40          	mov    %ebx,0x40(%esp)
65c895ad:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
65c895b1:	21 d3                	and    %edx,%ebx
65c895b3:	8d 94 2a 42 39 fa ff 	lea    -0x5c6be(%edx,%ebp,1),%edx
65c895ba:	89 df                	mov    %ebx,%edi
65c895bc:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
65c895c0:	31 cf                	xor    %ecx,%edi
65c895c2:	03 7c 24 40          	add    0x40(%esp),%edi
65c895c6:	c1 cf 0c             	ror    $0xc,%edi
65c895c9:	01 f7                	add    %esi,%edi
65c895cb:	31 fb                	xor    %edi,%ebx
65c895cd:	01 da                	add    %ebx,%edx
65c895cf:	8b 5c 24 18          	mov    0x18(%esp),%ebx
65c895d3:	c1 c2 04             	rol    $0x4,%edx
65c895d6:	01 fa                	add    %edi,%edx
65c895d8:	8d 9c 19 81 f6 71 87 	lea    -0x788e097f(%ecx,%ebx,1),%ebx
65c895df:	89 f1                	mov    %esi,%ecx
65c895e1:	31 f9                	xor    %edi,%ecx
65c895e3:	31 d1                	xor    %edx,%ecx
65c895e5:	01 d9                	add    %ebx,%ecx
65c895e7:	8b 5c 24 24          	mov    0x24(%esp),%ebx
65c895eb:	c1 c1 0b             	rol    $0xb,%ecx
65c895ee:	01 d1                	add    %edx,%ecx
65c895f0:	8d b4 1e 22 61 9d 6d 	lea    0x6d9d6122(%esi,%ebx,1),%esi
65c895f7:	89 fb                	mov    %edi,%ebx
65c895f9:	31 d3                	xor    %edx,%ebx
65c895fb:	31 cb                	xor    %ecx,%ebx
65c895fd:	01 f3                	add    %esi,%ebx
65c895ff:	8b 74 24 30          	mov    0x30(%esp),%esi
65c89603:	c1 c3 10             	rol    $0x10,%ebx
65c89606:	01 cb                	add    %ecx,%ebx
65c89608:	8d bc 37 0c 38 e5 fd 	lea    -0x21ac7f4(%edi,%esi,1),%edi
65c8960f:	89 d6                	mov    %edx,%esi
65c89611:	31 ce                	xor    %ecx,%esi
65c89613:	31 de                	xor    %ebx,%esi
65c89615:	01 fe                	add    %edi,%esi
65c89617:	8b 7c 24 38          	mov    0x38(%esp),%edi
65c8961b:	c1 ce 09             	ror    $0x9,%esi
65c8961e:	01 de                	add    %ebx,%esi
65c89620:	8d bc 17 44 ea be a4 	lea    -0x5b4115bc(%edi,%edx,1),%edi
65c89627:	89 ca                	mov    %ecx,%edx
65c89629:	31 da                	xor    %ebx,%edx
65c8962b:	31 f2                	xor    %esi,%edx
65c8962d:	01 fa                	add    %edi,%edx
65c8962f:	8b 7c 24 0c          	mov    0xc(%esp),%edi
65c89633:	c1 c2 04             	rol    $0x4,%edx
65c89636:	01 f2                	add    %esi,%edx
65c89638:	8d 8c 39 a9 cf de 4b 	lea    0x4bdecfa9(%ecx,%edi,1),%ecx
65c8963f:	89 df                	mov    %ebx,%edi
65c89641:	31 f7                	xor    %esi,%edi
65c89643:	31 d7                	xor    %edx,%edi
65c89645:	01 cf                	add    %ecx,%edi
65c89647:	8b 4c 24 14          	mov    0x14(%esp),%ecx
65c8964b:	c1 c7 0b             	rol    $0xb,%edi
65c8964e:	01 d7                	add    %edx,%edi
65c89650:	8d 8c 0b 60 4b bb f6 	lea    -0x944b4a0(%ebx,%ecx,1),%ecx
65c89657:	89 f3                	mov    %esi,%ebx
65c89659:	31 d3                	xor    %edx,%ebx
65c8965b:	31 fb                	xor    %edi,%ebx
65c8965d:	01 cb                	add    %ecx,%ebx
65c8965f:	8b 4c 24 20          	mov    0x20(%esp),%ecx
65c89663:	c1 c3 10             	rol    $0x10,%ebx
65c89666:	01 fb                	add    %edi,%ebx
65c89668:	8d b4 0e 70 bc bf be 	lea    -0x41404390(%esi,%ecx,1),%esi
65c8966f:	89 d1                	mov    %edx,%ecx
65c89671:	31 f9                	xor    %edi,%ecx
65c89673:	31 d9                	xor    %ebx,%ecx
65c89675:	01 f1                	add    %esi,%ecx
65c89677:	8b 74 24 2c          	mov    0x2c(%esp),%esi
65c8967b:	c1 c9 09             	ror    $0x9,%ecx
65c8967e:	01 d9                	add    %ebx,%ecx
65c89680:	8d 94 32 c6 7e 9b 28 	lea    0x289b7ec6(%edx,%esi,1),%edx
65c89687:	89 fe                	mov    %edi,%esi
65c89689:	31 de                	xor    %ebx,%esi
65c8968b:	31 ce                	xor    %ecx,%esi
65c8968d:	01 d6                	add    %edx,%esi
65c8968f:	8b 54 24 34          	mov    0x34(%esp),%edx
65c89693:	c1 c6 04             	rol    $0x4,%esi
65c89696:	01 ce                	add    %ecx,%esi
65c89698:	8d 94 3a fa 27 a1 ea 	lea    -0x155ed806(%edx,%edi,1),%edx
65c8969f:	89 df                	mov    %ebx,%edi
65c896a1:	31 cf                	xor    %ecx,%edi
65c896a3:	31 f7                	xor    %esi,%edi
65c896a5:	01 d7                	add    %edx,%edi
65c896a7:	8b 54 24 04          	mov    0x4(%esp),%edx
65c896ab:	c1 c7 0b             	rol    $0xb,%edi
65c896ae:	01 f7                	add    %esi,%edi
65c896b0:	8d 9c 13 85 30 ef d4 	lea    -0x2b10cf7b(%ebx,%edx,1),%ebx
65c896b7:	89 ca                	mov    %ecx,%edx
65c896b9:	31 f2                	xor    %esi,%edx
65c896bb:	31 fa                	xor    %edi,%edx
65c896bd:	01 da                	add    %ebx,%edx
65c896bf:	8b 5c 24 10          	mov    0x10(%esp),%ebx
65c896c3:	c1 c2 10             	rol    $0x10,%edx
65c896c6:	01 fa                	add    %edi,%edx
65c896c8:	8d 8c 19 05 1d 88 04 	lea    0x4881d05(%ecx,%ebx,1),%ecx
65c896cf:	89 f3                	mov    %esi,%ebx
65c896d1:	31 fb                	xor    %edi,%ebx
65c896d3:	31 d3                	xor    %edx,%ebx
65c896d5:	01 cb                	add    %ecx,%ebx
65c896d7:	8b 4c 24 1c          	mov    0x1c(%esp),%ecx
65c896db:	c1 cb 09             	ror    $0x9,%ebx
65c896de:	01 d3                	add    %edx,%ebx
65c896e0:	8d 8c 0e 39 d0 d4 d9 	lea    -0x262b2fc7(%esi,%ecx,1),%ecx
65c896e7:	89 fe                	mov    %edi,%esi
65c896e9:	31 d6                	xor    %edx,%esi
65c896eb:	31 de                	xor    %ebx,%esi
65c896ed:	01 ce                	add    %ecx,%esi
65c896ef:	8b 4c 24 28          	mov    0x28(%esp),%ecx
65c896f3:	c1 c6 04             	rol    $0x4,%esi
65c896f6:	01 de                	add    %ebx,%esi
65c896f8:	8d bc 0f e5 99 db e6 	lea    -0x1924661b(%edi,%ecx,1),%edi
65c896ff:	89 d1                	mov    %edx,%ecx
65c89701:	31 d9                	xor    %ebx,%ecx
65c89703:	31 f1                	xor    %esi,%ecx
65c89705:	01 f9                	add    %edi,%ecx
65c89707:	8b 7c 24 08          	mov    0x8(%esp),%edi
65c8970b:	c1 c1 0b             	rol    $0xb,%ecx
65c8970e:	01 f1                	add    %esi,%ecx
65c89710:	8d 94 3a f8 7c a2 1f 	lea    0x1fa27cf8(%edx,%edi,1),%edx
65c89717:	89 df                	mov    %ebx,%edi
65c89719:	31 f7                	xor    %esi,%edi
65c8971b:	31 cf                	xor    %ecx,%edi
65c8971d:	01 d7                	add    %edx,%edi
65c8971f:	8b 14 24             	mov    (%esp),%edx
65c89722:	c1 c7 10             	rol    $0x10,%edi
65c89725:	01 cf                	add    %ecx,%edi
65c89727:	8d 94 1a 65 56 ac c4 	lea    -0x3b53a99b(%edx,%ebx,1),%edx
65c8972e:	89 f3                	mov    %esi,%ebx
65c89730:	31 cb                	xor    %ecx,%ebx
65c89732:	31 fb                	xor    %edi,%ebx
65c89734:	01 d3                	add    %edx,%ebx
65c89736:	8b 54 24 34          	mov    0x34(%esp),%edx
65c8973a:	c1 cb 09             	ror    $0x9,%ebx
65c8973d:	01 fb                	add    %edi,%ebx
65c8973f:	8d b4 32 44 22 29 f4 	lea    -0xbd6ddbc(%edx,%esi,1),%esi
65c89746:	89 ca                	mov    %ecx,%edx
65c89748:	f7 d2                	not    %edx
65c8974a:	09 da                	or     %ebx,%edx
65c8974c:	31 fa                	xor    %edi,%edx
65c8974e:	01 f2                	add    %esi,%edx
65c89750:	8b 74 24 14          	mov    0x14(%esp),%esi
65c89754:	c1 c2 06             	rol    $0x6,%edx
65c89757:	01 da                	add    %ebx,%edx
65c89759:	8d b4 31 97 ff 2a 43 	lea    0x432aff97(%ecx,%esi,1),%esi
65c89760:	89 f9                	mov    %edi,%ecx
65c89762:	f7 d1                	not    %ecx
65c89764:	09 d1                	or     %edx,%ecx
65c89766:	31 d9                	xor    %ebx,%ecx
65c89768:	01 f1                	add    %esi,%ecx
65c8976a:	8b 74 24 30          	mov    0x30(%esp),%esi
65c8976e:	c1 c1 0a             	rol    $0xa,%ecx
65c89771:	01 d1                	add    %edx,%ecx
65c89773:	8d bc 37 a7 23 94 ab 	lea    -0x546bdc59(%edi,%esi,1),%edi
65c8977a:	89 de                	mov    %ebx,%esi
65c8977c:	f7 d6                	not    %esi
65c8977e:	09 ce                	or     %ecx,%esi
65c89780:	31 d6                	xor    %edx,%esi
65c89782:	01 fe                	add    %edi,%esi
65c89784:	8d bc 2b 39 a0 93 fc 	lea    -0x36c5fc7(%ebx,%ebp,1),%edi
65c8978b:	89 d3                	mov    %edx,%ebx
65c8978d:	c1 c6 0f             	rol    $0xf,%esi
65c89790:	8b 6c 24 28          	mov    0x28(%esp),%ebp
65c89794:	f7 d3                	not    %ebx
65c89796:	01 ce                	add    %ecx,%esi
65c89798:	09 f3                	or     %esi,%ebx
65c8979a:	31 cb                	xor    %ecx,%ebx
65c8979c:	8d 94 2a c3 59 5b 65 	lea    0x655b59c3(%edx,%ebp,1),%edx
65c897a3:	89 cd                	mov    %ecx,%ebp
65c897a5:	01 fb                	add    %edi,%ebx
65c897a7:	f7 d5                	not    %ebp
65c897a9:	c1 cb 0b             	ror    $0xb,%ebx
65c897ac:	89 ef                	mov    %ebp,%edi
65c897ae:	8b 6c 24 20          	mov    0x20(%esp),%ebp
65c897b2:	01 f3                	add    %esi,%ebx
65c897b4:	09 df                	or     %ebx,%edi
65c897b6:	31 f7                	xor    %esi,%edi
65c897b8:	01 d7                	add    %edx,%edi
65c897ba:	8b 54 24 04          	mov    0x4(%esp),%edx
65c897be:	c1 c7 06             	rol    $0x6,%edi
65c897c1:	01 df                	add    %ebx,%edi
65c897c3:	8d 8c 11 92 cc 0c 8f 	lea    -0x70f3336e(%ecx,%edx,1),%ecx
65c897ca:	89 f2                	mov    %esi,%edx
65c897cc:	f7 d2                	not    %edx
65c897ce:	09 fa                	or     %edi,%edx
65c897d0:	31 da                	xor    %ebx,%edx
65c897d2:	01 ca                	add    %ecx,%edx
65c897d4:	8d 8c 2e 7d f4 ef ff 	lea    -0x100b83(%esi,%ebp,1),%ecx
65c897db:	89 de                	mov    %ebx,%esi
65c897dd:	c1 c2 0a             	rol    $0xa,%edx
65c897e0:	f7 d6                	not    %esi
65c897e2:	8b 6c 24 10          	mov    0x10(%esp),%ebp
65c897e6:	01 fa                	add    %edi,%edx
65c897e8:	09 d6                	or     %edx,%esi
65c897ea:	31 fe                	xor    %edi,%esi
65c897ec:	01 ce                	add    %ecx,%esi
65c897ee:	8b 4c 24 38          	mov    0x38(%esp),%ecx
65c897f2:	c1 c6 0f             	rol    $0xf,%esi
65c897f5:	01 d6                	add    %edx,%esi
65c897f7:	8d 8c 19 d1 5d 84 85 	lea    -0x7a7ba22f(%ecx,%ebx,1),%ecx
65c897fe:	89 fb                	mov    %edi,%ebx
65c89800:	f7 d3                	not    %ebx
65c89802:	09 f3                	or     %esi,%ebx
65c89804:	31 d3                	xor    %edx,%ebx
65c89806:	01 cb                	add    %ecx,%ebx
65c89808:	8b 4c 24 18          	mov    0x18(%esp),%ecx
65c8980c:	c1 cb 0b             	ror    $0xb,%ebx
65c8980f:	01 f3                	add    %esi,%ebx
65c89811:	8d bc 0f 4f 7e a8 6f 	lea    0x6fa87e4f(%edi,%ecx,1),%edi
65c89818:	89 d1                	mov    %edx,%ecx
65c8981a:	f7 d1                	not    %ecx
65c8981c:	09 d9                	or     %ebx,%ecx
65c8981e:	31 f1                	xor    %esi,%ecx
65c89820:	01 f9                	add    %edi,%ecx
65c89822:	8b 7c 24 08          	mov    0x8(%esp),%edi
65c89826:	c1 c1 06             	rol    $0x6,%ecx
65c89829:	01 d9                	add    %ebx,%ecx
65c8982b:	8d bc 3a e0 e6 2c fe 	lea    -0x1d31920(%edx,%edi,1),%edi
65c89832:	89 f2                	mov    %esi,%edx
65c89834:	f7 d2                	not    %edx
65c89836:	09 ca                	or     %ecx,%edx
65c89838:	31 da                	xor    %ebx,%edx
65c8983a:	01 fa                	add    %edi,%edx
65c8983c:	8d bc 2e 14 43 01 a3 	lea    -0x5cfebcec(%esi,%ebp,1),%edi
65c89843:	89 de                	mov    %ebx,%esi
65c89845:	c1 c2 0a             	rol    $0xa,%edx
65c89848:	f7 d6                	not    %esi
65c8984a:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
65c8984e:	01 ca                	add    %ecx,%edx
65c89850:	09 d6                	or     %edx,%esi
65c89852:	31 ce                	xor    %ecx,%esi
65c89854:	01 fe                	add    %edi,%esi
65c89856:	8d bc 2b a1 11 08 4e 	lea    0x4e0811a1(%ebx,%ebp,1),%edi
65c8985d:	89 cb                	mov    %ecx,%ebx
65c8985f:	c1 c6 0f             	rol    $0xf,%esi
65c89862:	f7 d3                	not    %ebx
65c89864:	8b 6c 24 24          	mov    0x24(%esp),%ebp
65c89868:	01 d6                	add    %edx,%esi
65c8986a:	09 f3                	or     %esi,%ebx
65c8986c:	31 d3                	xor    %edx,%ebx
65c8986e:	01 fb                	add    %edi,%ebx
65c89870:	8b 7c 24 0c          	mov    0xc(%esp),%edi
65c89874:	c1 cb 0b             	ror    $0xb,%ebx
65c89877:	01 f3                	add    %esi,%ebx
65c89879:	8d bc 39 82 7e 53 f7 	lea    -0x8ac817e(%ecx,%edi,1),%edi
65c89880:	89 d1                	mov    %edx,%ecx
65c89882:	f7 d1                	not    %ecx
65c89884:	09 d9                	or     %ebx,%ecx
65c89886:	31 f1                	xor    %esi,%ecx
65c89888:	01 f9                	add    %edi,%ecx
65c8988a:	8d bc 2a 35 f2 3a bd 	lea    -0x42c50dcb(%edx,%ebp,1),%edi
65c89891:	89 f2                	mov    %esi,%edx
65c89893:	c1 c1 06             	rol    $0x6,%ecx
65c89896:	f7 d2                	not    %edx
65c89898:	01 d9                	add    %ebx,%ecx
65c8989a:	09 ca                	or     %ecx,%edx
65c8989c:	31 da                	xor    %ebx,%edx
65c8989e:	01 fa                	add    %edi,%edx
65c898a0:	8b 3c 24             	mov    (%esp),%edi
65c898a3:	c1 c2 0a             	rol    $0xa,%edx
65c898a6:	01 ca                	add    %ecx,%edx
65c898a8:	8d bc 37 bb d2 d7 2a 	lea    0x2ad7d2bb(%edi,%esi,1),%edi
65c898af:	89 de                	mov    %ebx,%esi
65c898b1:	f7 d6                	not    %esi
65c898b3:	09 d6                	or     %edx,%esi
65c898b5:	31 ce                	xor    %ecx,%esi
65c898b7:	01 fe                	add    %edi,%esi
65c898b9:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
65c898bd:	c1 c6 0f             	rol    $0xf,%esi
65c898c0:	01 d6                	add    %edx,%esi
65c898c2:	8d bc 3b 91 d3 86 eb 	lea    -0x14792c6f(%ebx,%edi,1),%edi
65c898c9:	89 cb                	mov    %ecx,%ebx
65c898cb:	03 08                	add    (%eax),%ecx
65c898cd:	f7 d3                	not    %ebx
65c898cf:	09 f3                	or     %esi,%ebx
65c898d1:	31 d3                	xor    %edx,%ebx
65c898d3:	01 fb                	add    %edi,%ebx
65c898d5:	8b 78 04             	mov    0x4(%eax),%edi
65c898d8:	89 08                	mov    %ecx,(%eax)
65c898da:	c1 cb 0b             	ror    $0xb,%ebx
65c898dd:	01 f7                	add    %esi,%edi
65c898df:	03 70 08             	add    0x8(%eax),%esi
65c898e2:	03 50 0c             	add    0xc(%eax),%edx
65c898e5:	01 fb                	add    %edi,%ebx
65c898e7:	89 58 04             	mov    %ebx,0x4(%eax)
65c898ea:	89 70 08             	mov    %esi,0x8(%eax)
65c898ed:	89 50 0c             	mov    %edx,0xc(%eax)
65c898f0:	83 c4 44             	add    $0x44,%esp
65c898f3:	5b                   	pop    %ebx
65c898f4:	5e                   	pop    %esi
65c898f5:	5f                   	pop    %edi
65c898f6:	5d                   	pop    %ebp
65c898f7:	c3                   	ret
65c898f8:	90                   	nop
65c898f9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

65c89900 <_md5_encode>:
65c89900:	55                   	push   %ebp
65c89901:	57                   	push   %edi
65c89902:	56                   	push   %esi
65c89903:	53                   	push   %ebx
65c89904:	81 ec 8c 00 00 00    	sub    $0x8c,%esp
65c8990a:	8b 84 24 a4 00 00 00 	mov    0xa4(%esp),%eax
65c89911:	8b bc 24 a0 00 00 00 	mov    0xa0(%esp),%edi
65c89918:	c7 44 24 28 01 23 45 	movl   $0x67452301,0x28(%esp)
65c8991f:	67 
65c89920:	c7 44 24 2c 89 ab cd 	movl   $0xefcdab89,0x2c(%esp)
65c89927:	ef 
65c89928:	c7 44 24 30 fe dc ba 	movl   $0x98badcfe,0x30(%esp)
65c8992f:	98 
65c89930:	c7 44 24 34 76 54 32 	movl   $0x10325476,0x34(%esp)
65c89937:	10 
65c89938:	8d 1c c5 00 00 00 00 	lea    0x0(,%eax,8),%ebx
65c8993f:	89 c5                	mov    %eax,%ebp
65c89941:	c1 ed 1d             	shr    $0x1d,%ebp
65c89944:	83 f8 3f             	cmp    $0x3f,%eax
65c89947:	89 5c 24 38          	mov    %ebx,0x38(%esp)
65c8994b:	89 6c 24 3c          	mov    %ebp,0x3c(%esp)
65c8994f:	0f 87 6b 03 00 00    	ja     65c89cc0 <_md5_encode+0x3c0>
65c89955:	8d 4c 24 40          	lea    0x40(%esp),%ecx
65c89959:	8d 74 24 28          	lea    0x28(%esp),%esi
65c8995d:	31 c0                	xor    %eax,%eax
65c8995f:	89 4c 24 18          	mov    %ecx,0x18(%esp)
65c89963:	8b 94 24 a4 00 00 00 	mov    0xa4(%esp),%edx
65c8996a:	8d 0c 07             	lea    (%edi,%eax,1),%ecx
65c8996d:	bf 38 00 00 00       	mov    $0x38,%edi
65c89972:	89 4c 24 04          	mov    %ecx,0x4(%esp)
65c89976:	29 c2                	sub    %eax,%edx
65c89978:	8b 44 24 18          	mov    0x18(%esp),%eax
65c8997c:	89 54 24 08          	mov    %edx,0x8(%esp)
65c89980:	89 04 24             	mov    %eax,(%esp)
65c89983:	e8 a8 28 00 00       	call   65c8c230 <_memcpy>
65c89988:	89 d8                	mov    %ebx,%eax
65c8998a:	88 5c 24 20          	mov    %bl,0x20(%esp)
65c8998e:	c1 e8 08             	shr    $0x8,%eax
65c89991:	88 44 24 21          	mov    %al,0x21(%esp)
65c89995:	89 d8                	mov    %ebx,%eax
65c89997:	c1 e8 10             	shr    $0x10,%eax
65c8999a:	88 44 24 22          	mov    %al,0x22(%esp)
65c8999e:	89 d8                	mov    %ebx,%eax
65c899a0:	c1 e8 18             	shr    $0x18,%eax
65c899a3:	88 44 24 23          	mov    %al,0x23(%esp)
65c899a7:	89 e8                	mov    %ebp,%eax
65c899a9:	88 44 24 24          	mov    %al,0x24(%esp)
65c899ad:	89 e8                	mov    %ebp,%eax
65c899af:	c1 e8 08             	shr    $0x8,%eax
65c899b2:	88 44 24 25          	mov    %al,0x25(%esp)
65c899b6:	89 e8                	mov    %ebp,%eax
65c899b8:	c1 e8 10             	shr    $0x10,%eax
65c899bb:	88 44 24 26          	mov    %al,0x26(%esp)
65c899bf:	89 e8                	mov    %ebp,%eax
65c899c1:	c1 e8 18             	shr    $0x18,%eax
65c899c4:	88 44 24 27          	mov    %al,0x27(%esp)
65c899c8:	89 d8                	mov    %ebx,%eax
65c899ca:	c1 e8 03             	shr    $0x3,%eax
65c899cd:	83 e0 3f             	and    $0x3f,%eax
65c899d0:	29 c7                	sub    %eax,%edi
65c899d2:	89 fa                	mov    %edi,%edx
65c899d4:	bf 78 00 00 00       	mov    $0x78,%edi
65c899d9:	29 c7                	sub    %eax,%edi
65c899db:	83 f8 37             	cmp    $0x37,%eax
65c899de:	0f 46 fa             	cmovbe %edx,%edi
65c899e1:	8d 14 fd 00 00 00 00 	lea    0x0(,%edi,8),%edx
65c899e8:	01 d3                	add    %edx,%ebx
65c899ea:	89 5c 24 38          	mov    %ebx,0x38(%esp)
65c899ee:	73 07                	jae    65c899f7 <_md5_encode+0xf7>
65c899f0:	83 c5 01             	add    $0x1,%ebp
65c899f3:	89 6c 24 3c          	mov    %ebp,0x3c(%esp)
65c899f7:	bb 40 00 00 00       	mov    $0x40,%ebx
65c899fc:	29 c3                	sub    %eax,%ebx
65c899fe:	39 df                	cmp    %ebx,%edi
65c89a00:	0f 83 5a 02 00 00    	jae    65c89c60 <_md5_encode+0x360>
65c89a06:	83 c0 18             	add    $0x18,%eax
65c89a09:	ba e0 d0 c8 65       	mov    $0x65c8d0e0,%edx
65c89a0e:	31 db                	xor    %ebx,%ebx
65c89a10:	29 df                	sub    %ebx,%edi
65c89a12:	01 f0                	add    %esi,%eax
65c89a14:	83 ff 04             	cmp    $0x4,%edi
65c89a17:	0f 83 c3 01 00 00    	jae    65c89be0 <_md5_encode+0x2e0>
65c89a1d:	85 ff                	test   %edi,%edi
65c89a1f:	0f 85 1b 02 00 00    	jne    65c89c40 <_md5_encode+0x340>
65c89a25:	8b 54 24 38          	mov    0x38(%esp),%edx
65c89a29:	89 d0                	mov    %edx,%eax
65c89a2b:	83 c2 40             	add    $0x40,%edx
65c89a2e:	c1 e8 03             	shr    $0x3,%eax
65c89a31:	89 54 24 38          	mov    %edx,0x38(%esp)
65c89a35:	83 e0 3f             	and    $0x3f,%eax
65c89a38:	83 fa 3f             	cmp    $0x3f,%edx
65c89a3b:	0f 86 bf 00 00 00    	jbe    65c89b00 <_md5_encode+0x200>
65c89a41:	bb 40 00 00 00       	mov    $0x40,%ebx
65c89a46:	29 c3                	sub    %eax,%ebx
65c89a48:	83 fb 08             	cmp    $0x8,%ebx
65c89a4b:	0f 86 c4 00 00 00    	jbe    65c89b15 <_md5_encode+0x215>
65c89a51:	83 c0 18             	add    $0x18,%eax
65c89a54:	ba 08 00 00 00       	mov    $0x8,%edx
65c89a59:	8d 5c 24 20          	lea    0x20(%esp),%ebx
65c89a5d:	01 f0                	add    %esi,%eax
65c89a5f:	83 fa 04             	cmp    $0x4,%edx
65c89a62:	0f 83 f0 00 00 00    	jae    65c89b58 <_md5_encode+0x258>
65c89a68:	90                   	nop
65c89a69:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c89a70:	85 d2                	test   %edx,%edx
65c89a72:	0f 85 a8 01 00 00    	jne    65c89c20 <_md5_encode+0x320>
65c89a78:	8b 44 24 28          	mov    0x28(%esp),%eax
65c89a7c:	8b b4 24 a8 00 00 00 	mov    0xa8(%esp),%esi
65c89a83:	89 c2                	mov    %eax,%edx
65c89a85:	88 06                	mov    %al,(%esi)
65c89a87:	c1 ea 08             	shr    $0x8,%edx
65c89a8a:	88 56 01             	mov    %dl,0x1(%esi)
65c89a8d:	89 c2                	mov    %eax,%edx
65c89a8f:	c1 e8 18             	shr    $0x18,%eax
65c89a92:	88 46 03             	mov    %al,0x3(%esi)
65c89a95:	8b 44 24 2c          	mov    0x2c(%esp),%eax
65c89a99:	c1 ea 10             	shr    $0x10,%edx
65c89a9c:	88 56 02             	mov    %dl,0x2(%esi)
65c89a9f:	89 c2                	mov    %eax,%edx
65c89aa1:	88 46 04             	mov    %al,0x4(%esi)
65c89aa4:	c1 ea 08             	shr    $0x8,%edx
65c89aa7:	88 56 05             	mov    %dl,0x5(%esi)
65c89aaa:	89 c2                	mov    %eax,%edx
65c89aac:	c1 e8 18             	shr    $0x18,%eax
65c89aaf:	88 46 07             	mov    %al,0x7(%esi)
65c89ab2:	8b 44 24 30          	mov    0x30(%esp),%eax
65c89ab6:	c1 ea 10             	shr    $0x10,%edx
65c89ab9:	88 56 06             	mov    %dl,0x6(%esi)
65c89abc:	89 c2                	mov    %eax,%edx
65c89abe:	88 46 08             	mov    %al,0x8(%esi)
65c89ac1:	c1 ea 08             	shr    $0x8,%edx
65c89ac4:	88 56 09             	mov    %dl,0x9(%esi)
65c89ac7:	89 c2                	mov    %eax,%edx
65c89ac9:	c1 e8 18             	shr    $0x18,%eax
65c89acc:	88 46 0b             	mov    %al,0xb(%esi)
65c89acf:	8b 44 24 34          	mov    0x34(%esp),%eax
65c89ad3:	c1 ea 10             	shr    $0x10,%edx
65c89ad6:	88 56 0a             	mov    %dl,0xa(%esi)
65c89ad9:	89 c2                	mov    %eax,%edx
65c89adb:	88 46 0c             	mov    %al,0xc(%esi)
65c89ade:	c1 ea 08             	shr    $0x8,%edx
65c89ae1:	88 56 0d             	mov    %dl,0xd(%esi)
65c89ae4:	89 c2                	mov    %eax,%edx
65c89ae6:	c1 e8 18             	shr    $0x18,%eax
65c89ae9:	c1 ea 10             	shr    $0x10,%edx
65c89aec:	88 46 0f             	mov    %al,0xf(%esi)
65c89aef:	88 56 0e             	mov    %dl,0xe(%esi)
65c89af2:	81 c4 8c 00 00 00    	add    $0x8c,%esp
65c89af8:	5b                   	pop    %ebx
65c89af9:	5e                   	pop    %esi
65c89afa:	5f                   	pop    %edi
65c89afb:	5d                   	pop    %ebp
65c89afc:	c3                   	ret
65c89afd:	8d 76 00             	lea    0x0(%esi),%esi
65c89b00:	bb 40 00 00 00       	mov    $0x40,%ebx
65c89b05:	83 44 24 3c 01       	addl   $0x1,0x3c(%esp)
65c89b0a:	29 c3                	sub    %eax,%ebx
65c89b0c:	83 fb 08             	cmp    $0x8,%ebx
65c89b0f:	0f 87 3c ff ff ff    	ja     65c89a51 <_md5_encode+0x151>
65c89b15:	83 fb 04             	cmp    $0x4,%ebx
65c89b18:	8d 44 06 18          	lea    0x18(%esi,%eax,1),%eax
65c89b1c:	8d 7c 24 20          	lea    0x20(%esp),%edi
65c89b20:	73 71                	jae    65c89b93 <_md5_encode+0x293>
65c89b22:	85 db                	test   %ebx,%ebx
65c89b24:	74 0e                	je     65c89b34 <_md5_encode+0x234>
65c89b26:	0f b6 17             	movzbl (%edi),%edx
65c89b29:	f6 c3 02             	test   $0x2,%bl
65c89b2c:	88 10                	mov    %dl,(%eax)
65c89b2e:	0f 85 9c 02 00 00    	jne    65c89dd0 <_md5_encode+0x4d0>
65c89b34:	8b 54 24 18          	mov    0x18(%esp),%edx
65c89b38:	89 f0                	mov    %esi,%eax
65c89b3a:	e8 d1 f4 ff ff       	call   65c89010 <_socket_wait+0x90>
65c89b3f:	ba 08 00 00 00       	mov    $0x8,%edx
65c89b44:	b8 18 00 00 00       	mov    $0x18,%eax
65c89b49:	29 da                	sub    %ebx,%edx
65c89b4b:	01 f0                	add    %esi,%eax
65c89b4d:	01 fb                	add    %edi,%ebx
65c89b4f:	83 fa 04             	cmp    $0x4,%edx
65c89b52:	0f 82 18 ff ff ff    	jb     65c89a70 <_md5_encode+0x170>
65c89b58:	8b 0b                	mov    (%ebx),%ecx
65c89b5a:	89 08                	mov    %ecx,(%eax)
65c89b5c:	8b 4c 13 fc          	mov    -0x4(%ebx,%edx,1),%ecx
65c89b60:	89 4c 10 fc          	mov    %ecx,-0x4(%eax,%edx,1)
65c89b64:	8d 48 04             	lea    0x4(%eax),%ecx
65c89b67:	83 e1 fc             	and    $0xfffffffc,%ecx
65c89b6a:	29 c8                	sub    %ecx,%eax
65c89b6c:	01 c2                	add    %eax,%edx
65c89b6e:	29 c3                	sub    %eax,%ebx
65c89b70:	83 e2 fc             	and    $0xfffffffc,%edx
65c89b73:	83 fa 04             	cmp    $0x4,%edx
65c89b76:	0f 82 fc fe ff ff    	jb     65c89a78 <_md5_encode+0x178>
65c89b7c:	83 e2 fc             	and    $0xfffffffc,%edx
65c89b7f:	31 c0                	xor    %eax,%eax
65c89b81:	8b 34 03             	mov    (%ebx,%eax,1),%esi
65c89b84:	89 34 01             	mov    %esi,(%ecx,%eax,1)
65c89b87:	83 c0 04             	add    $0x4,%eax
65c89b8a:	39 d0                	cmp    %edx,%eax
65c89b8c:	72 f3                	jb     65c89b81 <_md5_encode+0x281>
65c89b8e:	e9 e5 fe ff ff       	jmp    65c89a78 <_md5_encode+0x178>
65c89b93:	8b 54 24 20          	mov    0x20(%esp),%edx
65c89b97:	89 fd                	mov    %edi,%ebp
65c89b99:	89 10                	mov    %edx,(%eax)
65c89b9b:	8b 54 1c 1c          	mov    0x1c(%esp,%ebx,1),%edx
65c89b9f:	89 54 18 fc          	mov    %edx,-0x4(%eax,%ebx,1)
65c89ba3:	8d 50 04             	lea    0x4(%eax),%edx
65c89ba6:	83 e2 fc             	and    $0xfffffffc,%edx
65c89ba9:	29 d0                	sub    %edx,%eax
65c89bab:	29 c5                	sub    %eax,%ebp
65c89bad:	01 d8                	add    %ebx,%eax
65c89baf:	83 e0 fc             	and    $0xfffffffc,%eax
65c89bb2:	83 f8 04             	cmp    $0x4,%eax
65c89bb5:	0f 82 79 ff ff ff    	jb     65c89b34 <_md5_encode+0x234>
65c89bbb:	83 e0 fc             	and    $0xfffffffc,%eax
65c89bbe:	31 c9                	xor    %ecx,%ecx
65c89bc0:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
65c89bc4:	8b 5c 0d 00          	mov    0x0(%ebp,%ecx,1),%ebx
65c89bc8:	89 1c 0a             	mov    %ebx,(%edx,%ecx,1)
65c89bcb:	83 c1 04             	add    $0x4,%ecx
65c89bce:	39 c1                	cmp    %eax,%ecx
65c89bd0:	72 f2                	jb     65c89bc4 <_md5_encode+0x2c4>
65c89bd2:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
65c89bd6:	e9 59 ff ff ff       	jmp    65c89b34 <_md5_encode+0x234>
65c89bdb:	90                   	nop
65c89bdc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c89be0:	8b 0a                	mov    (%edx),%ecx
65c89be2:	89 08                	mov    %ecx,(%eax)
65c89be4:	8b 4c 3a fc          	mov    -0x4(%edx,%edi,1),%ecx
65c89be8:	89 4c 38 fc          	mov    %ecx,-0x4(%eax,%edi,1)
65c89bec:	8d 48 04             	lea    0x4(%eax),%ecx
65c89bef:	83 e1 fc             	and    $0xfffffffc,%ecx
65c89bf2:	29 c8                	sub    %ecx,%eax
65c89bf4:	01 c7                	add    %eax,%edi
65c89bf6:	29 c2                	sub    %eax,%edx
65c89bf8:	83 e7 fc             	and    $0xfffffffc,%edi
65c89bfb:	83 ff 04             	cmp    $0x4,%edi
65c89bfe:	0f 82 21 fe ff ff    	jb     65c89a25 <_md5_encode+0x125>
65c89c04:	83 e7 fc             	and    $0xfffffffc,%edi
65c89c07:	31 c0                	xor    %eax,%eax
65c89c09:	8b 1c 02             	mov    (%edx,%eax,1),%ebx
65c89c0c:	89 1c 01             	mov    %ebx,(%ecx,%eax,1)
65c89c0f:	83 c0 04             	add    $0x4,%eax
65c89c12:	39 f8                	cmp    %edi,%eax
65c89c14:	72 f3                	jb     65c89c09 <_md5_encode+0x309>
65c89c16:	e9 0a fe ff ff       	jmp    65c89a25 <_md5_encode+0x125>
65c89c1b:	90                   	nop
65c89c1c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c89c20:	0f b6 0b             	movzbl (%ebx),%ecx
65c89c23:	f6 c2 02             	test   $0x2,%dl
65c89c26:	88 08                	mov    %cl,(%eax)
65c89c28:	0f 84 4a fe ff ff    	je     65c89a78 <_md5_encode+0x178>
65c89c2e:	0f b7 4c 13 fe       	movzwl -0x2(%ebx,%edx,1),%ecx
65c89c33:	66 89 4c 10 fe       	mov    %cx,-0x2(%eax,%edx,1)
65c89c38:	e9 3b fe ff ff       	jmp    65c89a78 <_md5_encode+0x178>
65c89c3d:	8d 76 00             	lea    0x0(%esi),%esi
65c89c40:	0f b6 0a             	movzbl (%edx),%ecx
65c89c43:	f7 c7 02 00 00 00    	test   $0x2,%edi
65c89c49:	88 08                	mov    %cl,(%eax)
65c89c4b:	0f 84 d4 fd ff ff    	je     65c89a25 <_md5_encode+0x125>
65c89c51:	0f b7 54 3a fe       	movzwl -0x2(%edx,%edi,1),%edx
65c89c56:	66 89 54 38 fe       	mov    %dx,-0x2(%eax,%edi,1)
65c89c5b:	e9 c5 fd ff ff       	jmp    65c89a25 <_md5_encode+0x125>
65c89c60:	83 fb 04             	cmp    $0x4,%ebx
65c89c63:	8d 44 06 18          	lea    0x18(%esi,%eax,1),%eax
65c89c67:	ba e0 d0 c8 65       	mov    $0x65c8d0e0,%edx
65c89c6c:	0f 82 2e 01 00 00    	jb     65c89da0 <_md5_encode+0x4a0>
65c89c72:	8b 0d e0 d0 c8 65    	mov    0x65c8d0e0,%ecx
65c89c78:	89 08                	mov    %ecx,(%eax)
65c89c7a:	8b 8b dc d0 c8 65    	mov    0x65c8d0dc(%ebx),%ecx
65c89c80:	89 4c 18 fc          	mov    %ecx,-0x4(%eax,%ebx,1)
65c89c84:	8d 48 04             	lea    0x4(%eax),%ecx
65c89c87:	83 e1 fc             	and    $0xfffffffc,%ecx
65c89c8a:	29 c8                	sub    %ecx,%eax
65c89c8c:	29 c2                	sub    %eax,%edx
65c89c8e:	01 d8                	add    %ebx,%eax
65c89c90:	83 e0 fc             	and    $0xfffffffc,%eax
65c89c93:	83 f8 04             	cmp    $0x4,%eax
65c89c96:	0f 82 16 01 00 00    	jb     65c89db2 <_md5_encode+0x4b2>
65c89c9c:	83 e0 fc             	and    $0xfffffffc,%eax
65c89c9f:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
65c89ca3:	89 c5                	mov    %eax,%ebp
65c89ca5:	31 c0                	xor    %eax,%eax
65c89ca7:	8b 1c 02             	mov    (%edx,%eax,1),%ebx
65c89caa:	89 1c 01             	mov    %ebx,(%ecx,%eax,1)
65c89cad:	83 c0 04             	add    $0x4,%eax
65c89cb0:	39 e8                	cmp    %ebp,%eax
65c89cb2:	72 f3                	jb     65c89ca7 <_md5_encode+0x3a7>
65c89cb4:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
65c89cb8:	e9 f5 00 00 00       	jmp    65c89db2 <_md5_encode+0x4b2>
65c89cbd:	8d 76 00             	lea    0x0(%esi),%esi
65c89cc0:	8d 44 24 40          	lea    0x40(%esp),%eax
65c89cc4:	8d 74 24 28          	lea    0x28(%esp),%esi
65c89cc8:	89 c2                	mov    %eax,%edx
65c89cca:	89 44 24 18          	mov    %eax,0x18(%esp)
65c89cce:	8b 07                	mov    (%edi),%eax
65c89cd0:	89 44 24 40          	mov    %eax,0x40(%esp)
65c89cd4:	8b 47 04             	mov    0x4(%edi),%eax
65c89cd7:	89 44 24 44          	mov    %eax,0x44(%esp)
65c89cdb:	8b 47 08             	mov    0x8(%edi),%eax
65c89cde:	89 44 24 48          	mov    %eax,0x48(%esp)
65c89ce2:	8b 47 0c             	mov    0xc(%edi),%eax
65c89ce5:	89 44 24 4c          	mov    %eax,0x4c(%esp)
65c89ce9:	8b 47 10             	mov    0x10(%edi),%eax
65c89cec:	89 44 24 50          	mov    %eax,0x50(%esp)
65c89cf0:	8b 47 14             	mov    0x14(%edi),%eax
65c89cf3:	89 44 24 54          	mov    %eax,0x54(%esp)
65c89cf7:	8b 47 18             	mov    0x18(%edi),%eax
65c89cfa:	89 44 24 58          	mov    %eax,0x58(%esp)
65c89cfe:	8b 47 1c             	mov    0x1c(%edi),%eax
65c89d01:	89 44 24 5c          	mov    %eax,0x5c(%esp)
65c89d05:	8b 47 20             	mov    0x20(%edi),%eax
65c89d08:	89 44 24 60          	mov    %eax,0x60(%esp)
65c89d0c:	8b 47 24             	mov    0x24(%edi),%eax
65c89d0f:	89 44 24 64          	mov    %eax,0x64(%esp)
65c89d13:	8b 47 28             	mov    0x28(%edi),%eax
65c89d16:	89 44 24 68          	mov    %eax,0x68(%esp)
65c89d1a:	8b 47 2c             	mov    0x2c(%edi),%eax
65c89d1d:	89 44 24 6c          	mov    %eax,0x6c(%esp)
65c89d21:	8b 47 30             	mov    0x30(%edi),%eax
65c89d24:	89 44 24 70          	mov    %eax,0x70(%esp)
65c89d28:	8b 47 34             	mov    0x34(%edi),%eax
65c89d2b:	89 44 24 74          	mov    %eax,0x74(%esp)
65c89d2f:	8b 47 38             	mov    0x38(%edi),%eax
65c89d32:	89 44 24 78          	mov    %eax,0x78(%esp)
65c89d36:	8b 47 3c             	mov    0x3c(%edi),%eax
65c89d39:	89 44 24 7c          	mov    %eax,0x7c(%esp)
65c89d3d:	89 f0                	mov    %esi,%eax
65c89d3f:	e8 cc f2 ff ff       	call   65c89010 <_socket_wait+0x90>
65c89d44:	83 bc 24 a4 00 00 00 	cmpl   $0x7f,0xa4(%esp)
65c89d4b:	7f 
65c89d4c:	0f 86 8d 00 00 00    	jbe    65c89ddf <_md5_encode+0x4df>
65c89d52:	8b 84 24 a4 00 00 00 	mov    0xa4(%esp),%eax
65c89d59:	8d 5f 40             	lea    0x40(%edi),%ebx
65c89d5c:	83 c0 80             	add    $0xffffff80,%eax
65c89d5f:	89 44 24 1c          	mov    %eax,0x1c(%esp)
65c89d63:	83 e0 c0             	and    $0xffffffc0,%eax
65c89d66:	8d ac 07 80 00 00 00 	lea    0x80(%edi,%eax,1),%ebp
65c89d6d:	8d 76 00             	lea    0x0(%esi),%esi
65c89d70:	89 da                	mov    %ebx,%edx
65c89d72:	89 f0                	mov    %esi,%eax
65c89d74:	83 c3 40             	add    $0x40,%ebx
65c89d77:	e8 94 f2 ff ff       	call   65c89010 <_socket_wait+0x90>
65c89d7c:	39 eb                	cmp    %ebp,%ebx
65c89d7e:	75 f0                	jne    65c89d70 <_md5_encode+0x470>
65c89d80:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c89d84:	8b 5c 24 38          	mov    0x38(%esp),%ebx
65c89d88:	8b 6c 24 3c          	mov    0x3c(%esp),%ebp
65c89d8c:	83 e0 c0             	and    $0xffffffc0,%eax
65c89d8f:	83 e8 80             	sub    $0xffffff80,%eax
65c89d92:	e9 cc fb ff ff       	jmp    65c89963 <_md5_encode+0x63>
65c89d97:	89 f6                	mov    %esi,%esi
65c89d99:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c89da0:	85 db                	test   %ebx,%ebx
65c89da2:	74 0e                	je     65c89db2 <_md5_encode+0x4b2>
65c89da4:	0f b6 15 e0 d0 c8 65 	movzbl 0x65c8d0e0,%edx
65c89dab:	f6 c3 02             	test   $0x2,%bl
65c89dae:	88 10                	mov    %dl,(%eax)
65c89db0:	75 3f                	jne    65c89df1 <_md5_encode+0x4f1>
65c89db2:	8b 54 24 18          	mov    0x18(%esp),%edx
65c89db6:	89 f0                	mov    %esi,%eax
65c89db8:	e8 53 f2 ff ff       	call   65c89010 <_socket_wait+0x90>
65c89dbd:	8d 93 e0 d0 c8 65    	lea    0x65c8d0e0(%ebx),%edx
65c89dc3:	b8 18 00 00 00       	mov    $0x18,%eax
65c89dc8:	e9 43 fc ff ff       	jmp    65c89a10 <_md5_encode+0x110>
65c89dcd:	8d 76 00             	lea    0x0(%esi),%esi
65c89dd0:	0f b7 54 1f fe       	movzwl -0x2(%edi,%ebx,1),%edx
65c89dd5:	66 89 54 18 fe       	mov    %dx,-0x2(%eax,%ebx,1)
65c89dda:	e9 55 fd ff ff       	jmp    65c89b34 <_md5_encode+0x234>
65c89ddf:	8b 5c 24 38          	mov    0x38(%esp),%ebx
65c89de3:	8b 6c 24 3c          	mov    0x3c(%esp),%ebp
65c89de7:	b8 40 00 00 00       	mov    $0x40,%eax
65c89dec:	e9 72 fb ff ff       	jmp    65c89963 <_md5_encode+0x63>
65c89df1:	0f b7 93 de d0 c8 65 	movzwl 0x65c8d0de(%ebx),%edx
65c89df8:	66 89 54 18 fe       	mov    %dx,-0x2(%eax,%ebx,1)
65c89dfd:	eb b3                	jmp    65c89db2 <_md5_encode+0x4b2>
65c89dff:	90                   	nop

65c89e00 <_get_mac_addresses>:
65c89e00:	55                   	push   %ebp
65c89e01:	57                   	push   %edi
65c89e02:	31 ed                	xor    %ebp,%ebp
65c89e04:	56                   	push   %esi
65c89e05:	53                   	push   %ebx
65c89e06:	83 ec 2c             	sub    $0x2c,%esp
65c89e09:	8d 7c 24 1c          	lea    0x1c(%esp),%edi
65c89e0d:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
65c89e14:	8b 5c 24 44          	mov    0x44(%esp),%ebx
65c89e18:	c7 44 24 1c 00 00 00 	movl   $0x0,0x1c(%esp)
65c89e1f:	00 
65c89e20:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c89e24:	e8 3f 12 00 00       	call   65c8b068 <_GetAdaptersInfo@8>
65c89e29:	83 ec 08             	sub    $0x8,%esp
65c89e2c:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c89e30:	85 c0                	test   %eax,%eax
65c89e32:	75 0c                	jne    65c89e40 <_get_mac_addresses+0x40>
65c89e34:	83 c4 2c             	add    $0x2c,%esp
65c89e37:	89 e8                	mov    %ebp,%eax
65c89e39:	5b                   	pop    %ebx
65c89e3a:	5e                   	pop    %esi
65c89e3b:	5f                   	pop    %edi
65c89e3c:	5d                   	pop    %ebp
65c89e3d:	c3                   	ret
65c89e3e:	66 90                	xchg   %ax,%ax
65c89e40:	89 04 24             	mov    %eax,(%esp)
65c89e43:	e8 38 12 00 00       	call   65c8b080 <_ruby_xmalloc>
65c89e48:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c89e4c:	89 04 24             	mov    %eax,(%esp)
65c89e4f:	89 c6                	mov    %eax,%esi
65c89e51:	e8 12 12 00 00       	call   65c8b068 <_GetAdaptersInfo@8>
65c89e56:	83 ec 08             	sub    $0x8,%esp
65c89e59:	85 c0                	test   %eax,%eax
65c89e5b:	75 61                	jne    65c89ebe <_get_mac_addresses+0xbe>
65c89e5d:	8b 54 24 40          	mov    0x40(%esp),%edx
65c89e61:	89 f0                	mov    %esi,%eax
65c89e63:	31 ff                	xor    %edi,%edi
65c89e65:	eb 0d                	jmp    65c89e74 <_get_mac_addresses+0x74>
65c89e67:	89 f6                	mov    %esi,%esi
65c89e69:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c89e70:	39 fb                	cmp    %edi,%ebx
65c89e72:	74 4a                	je     65c89ebe <_get_mac_addresses+0xbe>
65c89e74:	0f b6 88 94 01 00 00 	movzbl 0x194(%eax),%ecx
65c89e7b:	83 c7 01             	add    $0x1,%edi
65c89e7e:	83 c2 06             	add    $0x6,%edx
65c89e81:	89 fd                	mov    %edi,%ebp
65c89e83:	88 4a fa             	mov    %cl,-0x6(%edx)
65c89e86:	0f b6 88 95 01 00 00 	movzbl 0x195(%eax),%ecx
65c89e8d:	88 4a fb             	mov    %cl,-0x5(%edx)
65c89e90:	0f b6 88 96 01 00 00 	movzbl 0x196(%eax),%ecx
65c89e97:	88 4a fc             	mov    %cl,-0x4(%edx)
65c89e9a:	0f b6 88 97 01 00 00 	movzbl 0x197(%eax),%ecx
65c89ea1:	88 4a fd             	mov    %cl,-0x3(%edx)
65c89ea4:	0f b6 88 98 01 00 00 	movzbl 0x198(%eax),%ecx
65c89eab:	88 4a fe             	mov    %cl,-0x2(%edx)
65c89eae:	0f b6 88 99 01 00 00 	movzbl 0x199(%eax),%ecx
65c89eb5:	88 4a ff             	mov    %cl,-0x1(%edx)
65c89eb8:	8b 00                	mov    (%eax),%eax
65c89eba:	85 c0                	test   %eax,%eax
65c89ebc:	75 b2                	jne    65c89e70 <_get_mac_addresses+0x70>
65c89ebe:	89 34 24             	mov    %esi,(%esp)
65c89ec1:	e8 c2 11 00 00       	call   65c8b088 <_ruby_xfree>
65c89ec6:	83 c4 2c             	add    $0x2c,%esp
65c89ec9:	89 e8                	mov    %ebp,%eax
65c89ecb:	5b                   	pop    %ebx
65c89ecc:	5e                   	pop    %esi
65c89ecd:	5f                   	pop    %edi
65c89ece:	5d                   	pop    %ebp
65c89ecf:	c3                   	ret

65c89ed0 <_fnmatch>:
65c89ed0:	55                   	push   %ebp
65c89ed1:	57                   	push   %edi
65c89ed2:	56                   	push   %esi
65c89ed3:	53                   	push   %ebx
65c89ed4:	83 ec 6c             	sub    $0x6c,%esp
65c89ed7:	8b 94 24 80 00 00 00 	mov    0x80(%esp),%edx
65c89ede:	0f b6 02             	movzbl (%edx),%eax
65c89ee1:	84 c0                	test   %al,%al
65c89ee3:	74 62                	je     65c89f47 <_fnmatch+0x77>
65c89ee5:	8b bc 24 84 00 00 00 	mov    0x84(%esp),%edi
65c89eec:	0f b6 1f             	movzbl (%edi),%ebx
65c89eef:	84 db                	test   %bl,%bl
65c89ef1:	0f 84 7b 06 00 00    	je     65c8a572 <_fnmatch+0x6a2>
65c89ef7:	3c 2a                	cmp    $0x2a,%al
65c89ef9:	74 6b                	je     65c89f66 <_fnmatch+0x96>
65c89efb:	38 d8                	cmp    %bl,%al
65c89efd:	74 04                	je     65c89f03 <_fnmatch+0x33>
65c89eff:	3c 3f                	cmp    $0x3f,%al
65c89f01:	75 26                	jne    65c89f29 <_fnmatch+0x59>
65c89f03:	89 f9                	mov    %edi,%ecx
65c89f05:	83 c2 01             	add    $0x1,%edx
65c89f08:	0f b6 02             	movzbl (%edx),%eax
65c89f0b:	83 c1 01             	add    $0x1,%ecx
65c89f0e:	84 c0                	test   %al,%al
65c89f10:	74 2e                	je     65c89f40 <_fnmatch+0x70>
65c89f12:	0f b6 19             	movzbl (%ecx),%ebx
65c89f15:	84 db                	test   %bl,%bl
65c89f17:	0f 84 55 06 00 00    	je     65c8a572 <_fnmatch+0x6a2>
65c89f1d:	3c 2a                	cmp    $0x2a,%al
65c89f1f:	74 3e                	je     65c89f5f <_fnmatch+0x8f>
65c89f21:	38 d8                	cmp    %bl,%al
65c89f23:	74 e0                	je     65c89f05 <_fnmatch+0x35>
65c89f25:	3c 3f                	cmp    $0x3f,%al
65c89f27:	74 dc                	je     65c89f05 <_fnmatch+0x35>
65c89f29:	b8 01 00 00 00       	mov    $0x1,%eax
65c89f2e:	83 c4 6c             	add    $0x6c,%esp
65c89f31:	5b                   	pop    %ebx
65c89f32:	5e                   	pop    %esi
65c89f33:	5f                   	pop    %edi
65c89f34:	5d                   	pop    %ebp
65c89f35:	c3                   	ret
65c89f36:	8d 76 00             	lea    0x0(%esi),%esi
65c89f39:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c89f40:	89 8c 24 84 00 00 00 	mov    %ecx,0x84(%esp)
65c89f47:	8b 84 24 84 00 00 00 	mov    0x84(%esp),%eax
65c89f4e:	80 38 00             	cmpb   $0x0,(%eax)
65c89f51:	0f 95 c0             	setne  %al
65c89f54:	83 c4 6c             	add    $0x6c,%esp
65c89f57:	5b                   	pop    %ebx
65c89f58:	0f b6 c0             	movzbl %al,%eax
65c89f5b:	5e                   	pop    %esi
65c89f5c:	5f                   	pop    %edi
65c89f5d:	5d                   	pop    %ebp
65c89f5e:	c3                   	ret
65c89f5f:	89 8c 24 84 00 00 00 	mov    %ecx,0x84(%esp)
65c89f66:	0f b6 42 01          	movzbl 0x1(%edx),%eax
65c89f6a:	89 c1                	mov    %eax,%ecx
65c89f6c:	88 44 24 57          	mov    %al,0x57(%esp)
65c89f70:	31 c0                	xor    %eax,%eax
65c89f72:	84 c9                	test   %cl,%cl
65c89f74:	74 b8                	je     65c89f2e <_fnmatch+0x5e>
65c89f76:	8d 42 01             	lea    0x1(%edx),%eax
65c89f79:	89 44 24 50          	mov    %eax,0x50(%esp)
65c89f7d:	0f b6 44 24 57       	movzbl 0x57(%esp),%eax
65c89f82:	3c 2a                	cmp    $0x2a,%al
65c89f84:	74 5d                	je     65c89fe3 <_fnmatch+0x113>
65c89f86:	3c 3f                	cmp    $0x3f,%al
65c89f88:	74 04                	je     65c89f8e <_fnmatch+0xbe>
65c89f8a:	38 c3                	cmp    %al,%bl
65c89f8c:	75 32                	jne    65c89fc0 <_fnmatch+0xf0>
65c89f8e:	8b 84 24 84 00 00 00 	mov    0x84(%esp),%eax
65c89f95:	8b 7c 24 50          	mov    0x50(%esp),%edi
65c89f99:	89 c1                	mov    %eax,%ecx
65c89f9b:	89 fa                	mov    %edi,%edx
65c89f9d:	8d 76 00             	lea    0x0(%esi),%esi
65c89fa0:	83 c2 01             	add    $0x1,%edx
65c89fa3:	0f b6 02             	movzbl (%edx),%eax
65c89fa6:	83 c1 01             	add    $0x1,%ecx
65c89fa9:	84 c0                	test   %al,%al
65c89fab:	74 5f                	je     65c8a00c <_fnmatch+0x13c>
65c89fad:	0f b6 19             	movzbl (%ecx),%ebx
65c89fb0:	84 db                	test   %bl,%bl
65c89fb2:	74 61                	je     65c8a015 <_fnmatch+0x145>
65c89fb4:	3c 2a                	cmp    $0x2a,%al
65c89fb6:	74 63                	je     65c8a01b <_fnmatch+0x14b>
65c89fb8:	38 d8                	cmp    %bl,%al
65c89fba:	74 e4                	je     65c89fa0 <_fnmatch+0xd0>
65c89fbc:	3c 3f                	cmp    $0x3f,%al
65c89fbe:	74 e0                	je     65c89fa0 <_fnmatch+0xd0>
65c89fc0:	83 84 24 84 00 00 00 	addl   $0x1,0x84(%esp)
65c89fc7:	01 
65c89fc8:	8b 84 24 84 00 00 00 	mov    0x84(%esp),%eax
65c89fcf:	0f b6 18             	movzbl (%eax),%ebx
65c89fd2:	84 db                	test   %bl,%bl
65c89fd4:	0f 84 4f ff ff ff    	je     65c89f29 <_fnmatch+0x59>
65c89fda:	0f b6 44 24 57       	movzbl 0x57(%esp),%eax
65c89fdf:	3c 2a                	cmp    $0x2a,%al
65c89fe1:	75 a3                	jne    65c89f86 <_fnmatch+0xb6>
65c89fe3:	8b 84 24 84 00 00 00 	mov    0x84(%esp),%eax
65c89fea:	89 44 24 40          	mov    %eax,0x40(%esp)
65c89fee:	8b 44 24 50          	mov    0x50(%esp),%eax
65c89ff2:	89 44 24 4c          	mov    %eax,0x4c(%esp)
65c89ff6:	0f b6 40 01          	movzbl 0x1(%eax),%eax
65c89ffa:	84 c0                	test   %al,%al
65c89ffc:	88 44 24 56          	mov    %al,0x56(%esp)
65c8a000:	75 2f                	jne    65c8a031 <_fnmatch+0x161>
65c8a002:	31 c0                	xor    %eax,%eax
65c8a004:	83 c4 6c             	add    $0x6c,%esp
65c8a007:	5b                   	pop    %ebx
65c8a008:	5e                   	pop    %esi
65c8a009:	5f                   	pop    %edi
65c8a00a:	5d                   	pop    %ebp
65c8a00b:	c3                   	ret
65c8a00c:	80 39 00             	cmpb   $0x0,(%ecx)
65c8a00f:	75 af                	jne    65c89fc0 <_fnmatch+0xf0>
65c8a011:	31 c0                	xor    %eax,%eax
65c8a013:	eb ef                	jmp    65c8a004 <_fnmatch+0x134>
65c8a015:	3c 2a                	cmp    $0x2a,%al
65c8a017:	75 a7                	jne    65c89fc0 <_fnmatch+0xf0>
65c8a019:	eb e7                	jmp    65c8a002 <_fnmatch+0x132>
65c8a01b:	89 d0                	mov    %edx,%eax
65c8a01d:	89 54 24 4c          	mov    %edx,0x4c(%esp)
65c8a021:	89 4c 24 40          	mov    %ecx,0x40(%esp)
65c8a025:	0f b6 40 01          	movzbl 0x1(%eax),%eax
65c8a029:	84 c0                	test   %al,%al
65c8a02b:	88 44 24 56          	mov    %al,0x56(%esp)
65c8a02f:	74 d1                	je     65c8a002 <_fnmatch+0x132>
65c8a031:	8b 44 24 4c          	mov    0x4c(%esp),%eax
65c8a035:	8d 78 01             	lea    0x1(%eax),%edi
65c8a038:	83 c0 02             	add    $0x2,%eax
65c8a03b:	89 44 24 5c          	mov    %eax,0x5c(%esp)
65c8a03f:	0f b6 44 24 56       	movzbl 0x56(%esp),%eax
65c8a044:	89 7c 24 58          	mov    %edi,0x58(%esp)
65c8a048:	3c 2a                	cmp    $0x2a,%al
65c8a04a:	74 5f                	je     65c8a0ab <_fnmatch+0x1db>
65c8a04c:	38 c3                	cmp    %al,%bl
65c8a04e:	74 04                	je     65c8a054 <_fnmatch+0x184>
65c8a050:	3c 3f                	cmp    $0x3f,%al
65c8a052:	75 3a                	jne    65c8a08e <_fnmatch+0x1be>
65c8a054:	8b 4c 24 40          	mov    0x40(%esp),%ecx
65c8a058:	8b 54 24 58          	mov    0x58(%esp),%edx
65c8a05c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c8a060:	0f b6 42 01          	movzbl 0x1(%edx),%eax
65c8a064:	8d 72 01             	lea    0x1(%edx),%esi
65c8a067:	8d 79 01             	lea    0x1(%ecx),%edi
65c8a06a:	84 c0                	test   %al,%al
65c8a06c:	0f 84 9e 00 00 00    	je     65c8a110 <_fnmatch+0x240>
65c8a072:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
65c8a076:	84 db                	test   %bl,%bl
65c8a078:	74 6f                	je     65c8a0e9 <_fnmatch+0x219>
65c8a07a:	3c 2a                	cmp    $0x2a,%al
65c8a07c:	0f 84 9f 00 00 00    	je     65c8a121 <_fnmatch+0x251>
65c8a082:	3c 3f                	cmp    $0x3f,%al
65c8a084:	89 f2                	mov    %esi,%edx
65c8a086:	89 f9                	mov    %edi,%ecx
65c8a088:	74 d6                	je     65c8a060 <_fnmatch+0x190>
65c8a08a:	38 d8                	cmp    %bl,%al
65c8a08c:	74 d2                	je     65c8a060 <_fnmatch+0x190>
65c8a08e:	83 44 24 40 01       	addl   $0x1,0x40(%esp)
65c8a093:	8b 44 24 40          	mov    0x40(%esp),%eax
65c8a097:	0f b6 18             	movzbl (%eax),%ebx
65c8a09a:	84 db                	test   %bl,%bl
65c8a09c:	0f 84 1e ff ff ff    	je     65c89fc0 <_fnmatch+0xf0>
65c8a0a2:	0f b6 44 24 56       	movzbl 0x56(%esp),%eax
65c8a0a7:	3c 2a                	cmp    $0x2a,%al
65c8a0a9:	75 a1                	jne    65c8a04c <_fnmatch+0x17c>
65c8a0ab:	8b 44 24 5c          	mov    0x5c(%esp),%eax
65c8a0af:	89 44 24 48          	mov    %eax,0x48(%esp)
65c8a0b3:	8b 44 24 4c          	mov    0x4c(%esp),%eax
65c8a0b7:	0f b6 40 02          	movzbl 0x2(%eax),%eax
65c8a0bb:	84 c0                	test   %al,%al
65c8a0bd:	88 44 24 55          	mov    %al,0x55(%esp)
65c8a0c1:	0f 84 3b ff ff ff    	je     65c8a002 <_fnmatch+0x132>
65c8a0c7:	8b 44 24 40          	mov    0x40(%esp),%eax
65c8a0cb:	89 44 24 34          	mov    %eax,0x34(%esp)
65c8a0cf:	0f b6 44 24 55       	movzbl 0x55(%esp),%eax
65c8a0d4:	3c 2a                	cmp    $0x2a,%al
65c8a0d6:	75 6d                	jne    65c8a145 <_fnmatch+0x275>
65c8a0d8:	8b 44 24 34          	mov    0x34(%esp),%eax
65c8a0dc:	8b 54 24 48          	mov    0x48(%esp),%edx
65c8a0e0:	89 44 24 28          	mov    %eax,0x28(%esp)
65c8a0e4:	e9 eb 00 00 00       	jmp    65c8a1d4 <_fnmatch+0x304>
65c8a0e9:	3c 2a                	cmp    $0x2a,%al
65c8a0eb:	0f 84 11 ff ff ff    	je     65c8a002 <_fnmatch+0x132>
65c8a0f1:	83 44 24 40 01       	addl   $0x1,0x40(%esp)
65c8a0f6:	8b 44 24 40          	mov    0x40(%esp),%eax
65c8a0fa:	0f b6 18             	movzbl (%eax),%ebx
65c8a0fd:	84 db                	test   %bl,%bl
65c8a0ff:	75 a1                	jne    65c8a0a2 <_fnmatch+0x1d2>
65c8a101:	e9 ba fe ff ff       	jmp    65c89fc0 <_fnmatch+0xf0>
65c8a106:	8d 76 00             	lea    0x0(%esi),%esi
65c8a109:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8a110:	80 79 01 00          	cmpb   $0x0,0x1(%ecx)
65c8a114:	0f 85 74 ff ff ff    	jne    65c8a08e <_fnmatch+0x1be>
65c8a11a:	31 c0                	xor    %eax,%eax
65c8a11c:	e9 e3 fe ff ff       	jmp    65c8a004 <_fnmatch+0x134>
65c8a121:	0f b6 46 01          	movzbl 0x1(%esi),%eax
65c8a125:	89 7c 24 34          	mov    %edi,0x34(%esp)
65c8a129:	84 c0                	test   %al,%al
65c8a12b:	88 44 24 55          	mov    %al,0x55(%esp)
65c8a12f:	0f 84 cd fe ff ff    	je     65c8a002 <_fnmatch+0x132>
65c8a135:	8d 42 02             	lea    0x2(%edx),%eax
65c8a138:	89 44 24 48          	mov    %eax,0x48(%esp)
65c8a13c:	0f b6 44 24 55       	movzbl 0x55(%esp),%eax
65c8a141:	3c 2a                	cmp    $0x2a,%al
65c8a143:	74 93                	je     65c8a0d8 <_fnmatch+0x208>
65c8a145:	38 d8                	cmp    %bl,%al
65c8a147:	74 04                	je     65c8a14d <_fnmatch+0x27d>
65c8a149:	3c 3f                	cmp    $0x3f,%al
65c8a14b:	75 2b                	jne    65c8a178 <_fnmatch+0x2a8>
65c8a14d:	8b 4c 24 34          	mov    0x34(%esp),%ecx
65c8a151:	8b 54 24 48          	mov    0x48(%esp),%edx
65c8a155:	83 c2 01             	add    $0x1,%edx
65c8a158:	0f b6 02             	movzbl (%edx),%eax
65c8a15b:	8d 71 01             	lea    0x1(%ecx),%esi
65c8a15e:	84 c0                	test   %al,%al
65c8a160:	74 3f                	je     65c8a1a1 <_fnmatch+0x2d1>
65c8a162:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
65c8a166:	84 db                	test   %bl,%bl
65c8a168:	74 44                	je     65c8a1ae <_fnmatch+0x2de>
65c8a16a:	3c 2a                	cmp    $0x2a,%al
65c8a16c:	74 62                	je     65c8a1d0 <_fnmatch+0x300>
65c8a16e:	38 d8                	cmp    %bl,%al
65c8a170:	89 f1                	mov    %esi,%ecx
65c8a172:	74 e1                	je     65c8a155 <_fnmatch+0x285>
65c8a174:	3c 3f                	cmp    $0x3f,%al
65c8a176:	74 dd                	je     65c8a155 <_fnmatch+0x285>
65c8a178:	83 44 24 34 01       	addl   $0x1,0x34(%esp)
65c8a17d:	8b 44 24 34          	mov    0x34(%esp),%eax
65c8a181:	0f b6 18             	movzbl (%eax),%ebx
65c8a184:	84 db                	test   %bl,%bl
65c8a186:	75 b4                	jne    65c8a13c <_fnmatch+0x26c>
65c8a188:	83 44 24 40 01       	addl   $0x1,0x40(%esp)
65c8a18d:	8b 44 24 40          	mov    0x40(%esp),%eax
65c8a191:	0f b6 18             	movzbl (%eax),%ebx
65c8a194:	84 db                	test   %bl,%bl
65c8a196:	0f 85 06 ff ff ff    	jne    65c8a0a2 <_fnmatch+0x1d2>
65c8a19c:	e9 1f fe ff ff       	jmp    65c89fc0 <_fnmatch+0xf0>
65c8a1a1:	80 79 01 00          	cmpb   $0x0,0x1(%ecx)
65c8a1a5:	75 d1                	jne    65c8a178 <_fnmatch+0x2a8>
65c8a1a7:	31 c0                	xor    %eax,%eax
65c8a1a9:	e9 56 fe ff ff       	jmp    65c8a004 <_fnmatch+0x134>
65c8a1ae:	3c 2a                	cmp    $0x2a,%al
65c8a1b0:	0f 84 4c fe ff ff    	je     65c8a002 <_fnmatch+0x132>
65c8a1b6:	83 44 24 34 01       	addl   $0x1,0x34(%esp)
65c8a1bb:	8b 44 24 34          	mov    0x34(%esp),%eax
65c8a1bf:	0f b6 18             	movzbl (%eax),%ebx
65c8a1c2:	84 db                	test   %bl,%bl
65c8a1c4:	0f 85 72 ff ff ff    	jne    65c8a13c <_fnmatch+0x26c>
65c8a1ca:	eb bc                	jmp    65c8a188 <_fnmatch+0x2b8>
65c8a1cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c8a1d0:	89 74 24 28          	mov    %esi,0x28(%esp)
65c8a1d4:	0f b6 42 01          	movzbl 0x1(%edx),%eax
65c8a1d8:	84 c0                	test   %al,%al
65c8a1da:	88 44 24 54          	mov    %al,0x54(%esp)
65c8a1de:	0f 84 1e fe ff ff    	je     65c8a002 <_fnmatch+0x132>
65c8a1e4:	8d 42 01             	lea    0x1(%edx),%eax
65c8a1e7:	89 44 24 44          	mov    %eax,0x44(%esp)
65c8a1eb:	8b 44 24 28          	mov    0x28(%esp),%eax
65c8a1ef:	0f b6 18             	movzbl (%eax),%ebx
65c8a1f2:	84 db                	test   %bl,%bl
65c8a1f4:	74 5a                	je     65c8a250 <_fnmatch+0x380>
65c8a1f6:	0f b6 44 24 54       	movzbl 0x54(%esp),%eax
65c8a1fb:	3c 2a                	cmp    $0x2a,%al
65c8a1fd:	0f 84 5e 03 00 00    	je     65c8a561 <_fnmatch+0x691>
65c8a203:	38 c3                	cmp    %al,%bl
65c8a205:	74 04                	je     65c8a20b <_fnmatch+0x33b>
65c8a207:	3c 3f                	cmp    $0x3f,%al
65c8a209:	75 2c                	jne    65c8a237 <_fnmatch+0x367>
65c8a20b:	8b 44 24 28          	mov    0x28(%esp),%eax
65c8a20f:	89 c1                	mov    %eax,%ecx
65c8a211:	8b 44 24 44          	mov    0x44(%esp),%eax
65c8a215:	83 c0 01             	add    $0x1,%eax
65c8a218:	0f b6 10             	movzbl (%eax),%edx
65c8a21b:	83 c1 01             	add    $0x1,%ecx
65c8a21e:	84 d2                	test   %dl,%dl
65c8a220:	74 4f                	je     65c8a271 <_fnmatch+0x3a1>
65c8a222:	0f b6 19             	movzbl (%ecx),%ebx
65c8a225:	84 db                	test   %bl,%bl
65c8a227:	74 2c                	je     65c8a255 <_fnmatch+0x385>
65c8a229:	80 fa 2a             	cmp    $0x2a,%dl
65c8a22c:	74 4f                	je     65c8a27d <_fnmatch+0x3ad>
65c8a22e:	38 da                	cmp    %bl,%dl
65c8a230:	74 e3                	je     65c8a215 <_fnmatch+0x345>
65c8a232:	80 fa 3f             	cmp    $0x3f,%dl
65c8a235:	74 de                	je     65c8a215 <_fnmatch+0x345>
65c8a237:	83 44 24 28 01       	addl   $0x1,0x28(%esp)
65c8a23c:	8b 44 24 28          	mov    0x28(%esp),%eax
65c8a240:	80 38 00             	cmpb   $0x0,(%eax)
65c8a243:	0f 84 2f ff ff ff    	je     65c8a178 <_fnmatch+0x2a8>
65c8a249:	0f b6 18             	movzbl (%eax),%ebx
65c8a24c:	84 db                	test   %bl,%bl
65c8a24e:	75 a6                	jne    65c8a1f6 <_fnmatch+0x326>
65c8a250:	0f b6 54 24 54       	movzbl 0x54(%esp),%edx
65c8a255:	80 fa 2a             	cmp    $0x2a,%dl
65c8a258:	0f 84 a4 fd ff ff    	je     65c8a002 <_fnmatch+0x132>
65c8a25e:	83 44 24 28 01       	addl   $0x1,0x28(%esp)
65c8a263:	8b 44 24 28          	mov    0x28(%esp),%eax
65c8a267:	80 38 00             	cmpb   $0x0,(%eax)
65c8a26a:	75 dd                	jne    65c8a249 <_fnmatch+0x379>
65c8a26c:	e9 07 ff ff ff       	jmp    65c8a178 <_fnmatch+0x2a8>
65c8a271:	80 39 00             	cmpb   $0x0,(%ecx)
65c8a274:	75 c1                	jne    65c8a237 <_fnmatch+0x367>
65c8a276:	31 c0                	xor    %eax,%eax
65c8a278:	e9 87 fd ff ff       	jmp    65c8a004 <_fnmatch+0x134>
65c8a27d:	89 4c 24 24          	mov    %ecx,0x24(%esp)
65c8a281:	0f b6 48 01          	movzbl 0x1(%eax),%ecx
65c8a285:	84 c9                	test   %cl,%cl
65c8a287:	88 4c 24 3b          	mov    %cl,0x3b(%esp)
65c8a28b:	0f 84 71 fd ff ff    	je     65c8a002 <_fnmatch+0x132>
65c8a291:	83 c0 01             	add    $0x1,%eax
65c8a294:	89 44 24 3c          	mov    %eax,0x3c(%esp)
65c8a298:	0f b6 44 24 3b       	movzbl 0x3b(%esp),%eax
65c8a29d:	3c 2a                	cmp    $0x2a,%al
65c8a29f:	74 50                	je     65c8a2f1 <_fnmatch+0x421>
65c8a2a1:	38 c3                	cmp    %al,%bl
65c8a2a3:	74 04                	je     65c8a2a9 <_fnmatch+0x3d9>
65c8a2a5:	3c 3f                	cmp    $0x3f,%al
65c8a2a7:	75 2b                	jne    65c8a2d4 <_fnmatch+0x404>
65c8a2a9:	8b 4c 24 24          	mov    0x24(%esp),%ecx
65c8a2ad:	8b 54 24 3c          	mov    0x3c(%esp),%edx
65c8a2b1:	83 c2 01             	add    $0x1,%edx
65c8a2b4:	0f b6 02             	movzbl (%edx),%eax
65c8a2b7:	8d 71 01             	lea    0x1(%ecx),%esi
65c8a2ba:	84 c0                	test   %al,%al
65c8a2bc:	74 42                	je     65c8a300 <_fnmatch+0x430>
65c8a2be:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
65c8a2c2:	84 db                	test   %bl,%bl
65c8a2c4:	74 47                	je     65c8a30d <_fnmatch+0x43d>
65c8a2c6:	3c 2a                	cmp    $0x2a,%al
65c8a2c8:	74 66                	je     65c8a330 <_fnmatch+0x460>
65c8a2ca:	3c 3f                	cmp    $0x3f,%al
65c8a2cc:	89 f1                	mov    %esi,%ecx
65c8a2ce:	74 e1                	je     65c8a2b1 <_fnmatch+0x3e1>
65c8a2d0:	38 d8                	cmp    %bl,%al
65c8a2d2:	74 dd                	je     65c8a2b1 <_fnmatch+0x3e1>
65c8a2d4:	83 44 24 24 01       	addl   $0x1,0x24(%esp)
65c8a2d9:	8b 44 24 24          	mov    0x24(%esp),%eax
65c8a2dd:	0f b6 18             	movzbl (%eax),%ebx
65c8a2e0:	84 db                	test   %bl,%bl
65c8a2e2:	0f 84 4f ff ff ff    	je     65c8a237 <_fnmatch+0x367>
65c8a2e8:	0f b6 44 24 3b       	movzbl 0x3b(%esp),%eax
65c8a2ed:	3c 2a                	cmp    $0x2a,%al
65c8a2ef:	75 b0                	jne    65c8a2a1 <_fnmatch+0x3d1>
65c8a2f1:	8b 44 24 24          	mov    0x24(%esp),%eax
65c8a2f5:	8b 54 24 3c          	mov    0x3c(%esp),%edx
65c8a2f9:	89 44 24 1c          	mov    %eax,0x1c(%esp)
65c8a2fd:	eb 35                	jmp    65c8a334 <_fnmatch+0x464>
65c8a2ff:	90                   	nop
65c8a300:	80 79 01 00          	cmpb   $0x0,0x1(%ecx)
65c8a304:	75 ce                	jne    65c8a2d4 <_fnmatch+0x404>
65c8a306:	31 c0                	xor    %eax,%eax
65c8a308:	e9 f7 fc ff ff       	jmp    65c8a004 <_fnmatch+0x134>
65c8a30d:	3c 2a                	cmp    $0x2a,%al
65c8a30f:	0f 84 ed fc ff ff    	je     65c8a002 <_fnmatch+0x132>
65c8a315:	83 44 24 24 01       	addl   $0x1,0x24(%esp)
65c8a31a:	8b 44 24 24          	mov    0x24(%esp),%eax
65c8a31e:	0f b6 18             	movzbl (%eax),%ebx
65c8a321:	84 db                	test   %bl,%bl
65c8a323:	75 c3                	jne    65c8a2e8 <_fnmatch+0x418>
65c8a325:	e9 0d ff ff ff       	jmp    65c8a237 <_fnmatch+0x367>
65c8a32a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c8a330:	89 74 24 1c          	mov    %esi,0x1c(%esp)
65c8a334:	0f b6 42 01          	movzbl 0x1(%edx),%eax
65c8a338:	84 c0                	test   %al,%al
65c8a33a:	88 44 24 3a          	mov    %al,0x3a(%esp)
65c8a33e:	0f 84 be fc ff ff    	je     65c8a002 <_fnmatch+0x132>
65c8a344:	8d 42 01             	lea    0x1(%edx),%eax
65c8a347:	89 44 24 30          	mov    %eax,0x30(%esp)
65c8a34b:	89 d8                	mov    %ebx,%eax
65c8a34d:	0f b6 5c 24 3a       	movzbl 0x3a(%esp),%ebx
65c8a352:	80 fb 2a             	cmp    $0x2a,%bl
65c8a355:	74 5d                	je     65c8a3b4 <_fnmatch+0x4e4>
65c8a357:	89 f6                	mov    %esi,%esi
65c8a359:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8a360:	80 fb 3f             	cmp    $0x3f,%bl
65c8a363:	74 04                	je     65c8a369 <_fnmatch+0x499>
65c8a365:	38 d8                	cmp    %bl,%al
65c8a367:	75 2d                	jne    65c8a396 <_fnmatch+0x4c6>
65c8a369:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
65c8a36d:	8b 4c 24 30          	mov    0x30(%esp),%ecx
65c8a371:	83 c1 01             	add    $0x1,%ecx
65c8a374:	0f b6 11             	movzbl (%ecx),%edx
65c8a377:	8d 73 01             	lea    0x1(%ebx),%esi
65c8a37a:	84 d2                	test   %dl,%dl
65c8a37c:	74 44                	je     65c8a3c2 <_fnmatch+0x4f2>
65c8a37e:	0f b6 43 01          	movzbl 0x1(%ebx),%eax
65c8a382:	84 c0                	test   %al,%al
65c8a384:	74 49                	je     65c8a3cf <_fnmatch+0x4ff>
65c8a386:	80 fa 2a             	cmp    $0x2a,%dl
65c8a389:	74 50                	je     65c8a3db <_fnmatch+0x50b>
65c8a38b:	80 fa 3f             	cmp    $0x3f,%dl
65c8a38e:	89 f3                	mov    %esi,%ebx
65c8a390:	74 df                	je     65c8a371 <_fnmatch+0x4a1>
65c8a392:	38 c2                	cmp    %al,%dl
65c8a394:	74 db                	je     65c8a371 <_fnmatch+0x4a1>
65c8a396:	83 44 24 1c 01       	addl   $0x1,0x1c(%esp)
65c8a39b:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c8a39f:	0f b6 00             	movzbl (%eax),%eax
65c8a3a2:	84 c0                	test   %al,%al
65c8a3a4:	0f 84 2a ff ff ff    	je     65c8a2d4 <_fnmatch+0x404>
65c8a3aa:	0f b6 5c 24 3a       	movzbl 0x3a(%esp),%ebx
65c8a3af:	80 fb 2a             	cmp    $0x2a,%bl
65c8a3b2:	75 ac                	jne    65c8a360 <_fnmatch+0x490>
65c8a3b4:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
65c8a3b8:	8b 4c 24 30          	mov    0x30(%esp),%ecx
65c8a3bc:	89 7c 24 18          	mov    %edi,0x18(%esp)
65c8a3c0:	eb 1d                	jmp    65c8a3df <_fnmatch+0x50f>
65c8a3c2:	80 7b 01 00          	cmpb   $0x0,0x1(%ebx)
65c8a3c6:	75 ce                	jne    65c8a396 <_fnmatch+0x4c6>
65c8a3c8:	31 c0                	xor    %eax,%eax
65c8a3ca:	e9 35 fc ff ff       	jmp    65c8a004 <_fnmatch+0x134>
65c8a3cf:	80 fa 2a             	cmp    $0x2a,%dl
65c8a3d2:	75 c2                	jne    65c8a396 <_fnmatch+0x4c6>
65c8a3d4:	31 c0                	xor    %eax,%eax
65c8a3d6:	e9 29 fc ff ff       	jmp    65c8a004 <_fnmatch+0x134>
65c8a3db:	89 74 24 18          	mov    %esi,0x18(%esp)
65c8a3df:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
65c8a3e3:	84 db                	test   %bl,%bl
65c8a3e5:	88 5c 24 39          	mov    %bl,0x39(%esp)
65c8a3e9:	0f 84 13 fc ff ff    	je     65c8a002 <_fnmatch+0x132>
65c8a3ef:	0f b6 5c 24 39       	movzbl 0x39(%esp),%ebx
65c8a3f4:	8d 79 01             	lea    0x1(%ecx),%edi
65c8a3f7:	89 7c 24 2c          	mov    %edi,0x2c(%esp)
65c8a3fb:	80 fb 2a             	cmp    $0x2a,%bl
65c8a3fe:	74 5c                	je     65c8a45c <_fnmatch+0x58c>
65c8a400:	80 fb 3f             	cmp    $0x3f,%bl
65c8a403:	74 04                	je     65c8a409 <_fnmatch+0x539>
65c8a405:	38 d8                	cmp    %bl,%al
65c8a407:	75 35                	jne    65c8a43e <_fnmatch+0x56e>
65c8a409:	8b 5c 24 18          	mov    0x18(%esp),%ebx
65c8a40d:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
65c8a411:	83 c1 01             	add    $0x1,%ecx
65c8a414:	0f b6 11             	movzbl (%ecx),%edx
65c8a417:	8d 7b 01             	lea    0x1(%ebx),%edi
65c8a41a:	84 d2                	test   %dl,%dl
65c8a41c:	0f 84 1e 01 00 00    	je     65c8a540 <_fnmatch+0x670>
65c8a422:	0f b6 43 01          	movzbl 0x1(%ebx),%eax
65c8a426:	84 c0                	test   %al,%al
65c8a428:	0f 84 23 01 00 00    	je     65c8a551 <_fnmatch+0x681>
65c8a42e:	80 fa 2a             	cmp    $0x2a,%dl
65c8a431:	74 31                	je     65c8a464 <_fnmatch+0x594>
65c8a433:	80 fa 3f             	cmp    $0x3f,%dl
65c8a436:	89 fb                	mov    %edi,%ebx
65c8a438:	74 d7                	je     65c8a411 <_fnmatch+0x541>
65c8a43a:	38 c2                	cmp    %al,%dl
65c8a43c:	74 d3                	je     65c8a411 <_fnmatch+0x541>
65c8a43e:	83 44 24 18 01       	addl   $0x1,0x18(%esp)
65c8a443:	8b 44 24 18          	mov    0x18(%esp),%eax
65c8a447:	0f b6 00             	movzbl (%eax),%eax
65c8a44a:	84 c0                	test   %al,%al
65c8a44c:	0f 84 44 ff ff ff    	je     65c8a396 <_fnmatch+0x4c6>
65c8a452:	0f b6 5c 24 39       	movzbl 0x39(%esp),%ebx
65c8a457:	80 fb 2a             	cmp    $0x2a,%bl
65c8a45a:	75 a4                	jne    65c8a400 <_fnmatch+0x530>
65c8a45c:	8b 7c 24 18          	mov    0x18(%esp),%edi
65c8a460:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
65c8a464:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
65c8a468:	84 db                	test   %bl,%bl
65c8a46a:	88 5c 24 38          	mov    %bl,0x38(%esp)
65c8a46e:	0f 84 8e fb ff ff    	je     65c8a002 <_fnmatch+0x132>
65c8a474:	8d 71 01             	lea    0x1(%ecx),%esi
65c8a477:	0f b6 4c 24 38       	movzbl 0x38(%esp),%ecx
65c8a47c:	89 74 24 20          	mov    %esi,0x20(%esp)
65c8a480:	80 f9 2a             	cmp    $0x2a,%cl
65c8a483:	74 52                	je     65c8a4d7 <_fnmatch+0x607>
65c8a485:	80 f9 3f             	cmp    $0x3f,%cl
65c8a488:	74 04                	je     65c8a48e <_fnmatch+0x5be>
65c8a48a:	38 c8                	cmp    %cl,%al
65c8a48c:	75 31                	jne    65c8a4bf <_fnmatch+0x5ef>
65c8a48e:	8b 54 24 20          	mov    0x20(%esp),%edx
65c8a492:	89 f9                	mov    %edi,%ecx
65c8a494:	83 c2 01             	add    $0x1,%edx
65c8a497:	0f b6 02             	movzbl (%edx),%eax
65c8a49a:	8d 71 01             	lea    0x1(%ecx),%esi
65c8a49d:	84 c0                	test   %al,%al
65c8a49f:	0f 84 7e 00 00 00    	je     65c8a523 <_fnmatch+0x653>
65c8a4a5:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
65c8a4a9:	84 db                	test   %bl,%bl
65c8a4ab:	0f 84 7f 00 00 00    	je     65c8a530 <_fnmatch+0x660>
65c8a4b1:	3c 2a                	cmp    $0x2a,%al
65c8a4b3:	74 2b                	je     65c8a4e0 <_fnmatch+0x610>
65c8a4b5:	3c 3f                	cmp    $0x3f,%al
65c8a4b7:	89 f1                	mov    %esi,%ecx
65c8a4b9:	74 d9                	je     65c8a494 <_fnmatch+0x5c4>
65c8a4bb:	38 d8                	cmp    %bl,%al
65c8a4bd:	74 d5                	je     65c8a494 <_fnmatch+0x5c4>
65c8a4bf:	83 c7 01             	add    $0x1,%edi
65c8a4c2:	0f b6 07             	movzbl (%edi),%eax
65c8a4c5:	84 c0                	test   %al,%al
65c8a4c7:	0f 84 71 ff ff ff    	je     65c8a43e <_fnmatch+0x56e>
65c8a4cd:	0f b6 4c 24 38       	movzbl 0x38(%esp),%ecx
65c8a4d2:	80 f9 2a             	cmp    $0x2a,%cl
65c8a4d5:	75 ae                	jne    65c8a485 <_fnmatch+0x5b5>
65c8a4d7:	8b 54 24 20          	mov    0x20(%esp),%edx
65c8a4db:	89 fe                	mov    %edi,%esi
65c8a4dd:	8d 76 00             	lea    0x0(%esi),%esi
65c8a4e0:	80 7a 01 00          	cmpb   $0x0,0x1(%edx)
65c8a4e4:	0f 84 18 fb ff ff    	je     65c8a002 <_fnmatch+0x132>
65c8a4ea:	8b 9c 24 88 00 00 00 	mov    0x88(%esp),%ebx
65c8a4f1:	8d 6a 01             	lea    0x1(%edx),%ebp
65c8a4f4:	89 5c 24 08          	mov    %ebx,0x8(%esp)
65c8a4f8:	89 74 24 04          	mov    %esi,0x4(%esp)
65c8a4fc:	89 2c 24             	mov    %ebp,(%esp)
65c8a4ff:	e8 cc f9 ff ff       	call   65c89ed0 <_fnmatch>
65c8a504:	85 c0                	test   %eax,%eax
65c8a506:	0f 84 22 fa ff ff    	je     65c89f2e <_fnmatch+0x5e>
65c8a50c:	83 c6 01             	add    $0x1,%esi
65c8a50f:	80 3e 00             	cmpb   $0x0,(%esi)
65c8a512:	75 e0                	jne    65c8a4f4 <_fnmatch+0x624>
65c8a514:	83 c7 01             	add    $0x1,%edi
65c8a517:	0f b6 07             	movzbl (%edi),%eax
65c8a51a:	84 c0                	test   %al,%al
65c8a51c:	75 af                	jne    65c8a4cd <_fnmatch+0x5fd>
65c8a51e:	e9 1b ff ff ff       	jmp    65c8a43e <_fnmatch+0x56e>
65c8a523:	80 79 01 00          	cmpb   $0x0,0x1(%ecx)
65c8a527:	75 96                	jne    65c8a4bf <_fnmatch+0x5ef>
65c8a529:	31 c0                	xor    %eax,%eax
65c8a52b:	e9 d4 fa ff ff       	jmp    65c8a004 <_fnmatch+0x134>
65c8a530:	3c 2a                	cmp    $0x2a,%al
65c8a532:	75 8b                	jne    65c8a4bf <_fnmatch+0x5ef>
65c8a534:	31 c0                	xor    %eax,%eax
65c8a536:	e9 c9 fa ff ff       	jmp    65c8a004 <_fnmatch+0x134>
65c8a53b:	90                   	nop
65c8a53c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c8a540:	80 7b 01 00          	cmpb   $0x0,0x1(%ebx)
65c8a544:	0f 85 f4 fe ff ff    	jne    65c8a43e <_fnmatch+0x56e>
65c8a54a:	31 c0                	xor    %eax,%eax
65c8a54c:	e9 b3 fa ff ff       	jmp    65c8a004 <_fnmatch+0x134>
65c8a551:	80 fa 2a             	cmp    $0x2a,%dl
65c8a554:	0f 85 e4 fe ff ff    	jne    65c8a43e <_fnmatch+0x56e>
65c8a55a:	31 c0                	xor    %eax,%eax
65c8a55c:	e9 a3 fa ff ff       	jmp    65c8a004 <_fnmatch+0x134>
65c8a561:	8b 44 24 28          	mov    0x28(%esp),%eax
65c8a565:	89 44 24 24          	mov    %eax,0x24(%esp)
65c8a569:	8b 44 24 44          	mov    0x44(%esp),%eax
65c8a56d:	e9 0f fd ff ff       	jmp    65c8a281 <_fnmatch+0x3b1>
65c8a572:	3c 2a                	cmp    $0x2a,%al
65c8a574:	0f 95 c0             	setne  %al
65c8a577:	0f b6 c0             	movzbl %al,%eax
65c8a57a:	e9 af f9 ff ff       	jmp    65c89f2e <_fnmatch+0x5e>
65c8a57f:	90                   	nop

65c8a580 <_getinstpath>:
65c8a580:	55                   	push   %ebp
65c8a581:	57                   	push   %edi
65c8a582:	bd 00 01 00 00       	mov    $0x100,%ebp
65c8a587:	56                   	push   %esi
65c8a588:	53                   	push   %ebx
65c8a589:	83 ec 3c             	sub    $0x3c,%esp
65c8a58c:	c7 04 24 00 01 00 00 	movl   $0x100,(%esp)
65c8a593:	8d 7c 24 2c          	lea    0x2c(%esp),%edi
65c8a597:	e8 e4 0a 00 00       	call   65c8b080 <_ruby_xmalloc>
65c8a59c:	89 c6                	mov    %eax,%esi
65c8a59e:	eb 14                	jmp    65c8a5b4 <_getinstpath+0x34>
65c8a5a0:	39 c5                	cmp    %eax,%ebp
65c8a5a2:	73 5c                	jae    65c8a600 <_getinstpath+0x80>
65c8a5a4:	89 34 24             	mov    %esi,(%esp)
65c8a5a7:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8a5ab:	89 dd                	mov    %ebx,%ebp
65c8a5ad:	e8 be 0a 00 00       	call   65c8b070 <_ruby_xrealloc>
65c8a5b2:	89 c6                	mov    %eax,%esi
65c8a5b4:	8b 44 24 50          	mov    0x50(%esp),%eax
65c8a5b8:	89 7c 24 14          	mov    %edi,0x14(%esp)
65c8a5bc:	89 74 24 10          	mov    %esi,0x10(%esp)
65c8a5c0:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
65c8a5c4:	c7 44 24 08 30 06 c9 	movl   $0x65c90630,0x8(%esp)
65c8a5cb:	65 
65c8a5cc:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
65c8a5d3:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8a5d7:	ff 15 28 53 c9 65    	call   *0x65c95328
65c8a5dd:	83 ec 18             	sub    $0x18,%esp
65c8a5e0:	85 c0                	test   %eax,%eax
65c8a5e2:	89 c3                	mov    %eax,%ebx
65c8a5e4:	75 ba                	jne    65c8a5a0 <_getinstpath+0x20>
65c8a5e6:	89 34 24             	mov    %esi,(%esp)
65c8a5e9:	31 f6                	xor    %esi,%esi
65c8a5eb:	e8 98 0a 00 00       	call   65c8b088 <_ruby_xfree>
65c8a5f0:	83 c4 3c             	add    $0x3c,%esp
65c8a5f3:	89 f0                	mov    %esi,%eax
65c8a5f5:	5b                   	pop    %ebx
65c8a5f6:	5e                   	pop    %esi
65c8a5f7:	5f                   	pop    %edi
65c8a5f8:	5d                   	pop    %ebp
65c8a5f9:	c3                   	ret
65c8a5fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c8a600:	8b 44 24 54          	mov    0x54(%esp),%eax
65c8a604:	85 c0                	test   %eax,%eax
65c8a606:	74 e8                	je     65c8a5f0 <_getinstpath+0x70>
65c8a608:	8b 44 24 2c          	mov    0x2c(%esp),%eax
65c8a60c:	c6 00 00             	movb   $0x0,(%eax)
65c8a60f:	83 c4 3c             	add    $0x3c,%esp
65c8a612:	89 f0                	mov    %esi,%eax
65c8a614:	5b                   	pop    %ebx
65c8a615:	5e                   	pop    %esi
65c8a616:	5f                   	pop    %edi
65c8a617:	5d                   	pop    %ebp
65c8a618:	c3                   	ret
65c8a619:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

65c8a620 <__gethwinfo>:
65c8a620:	55                   	push   %ebp
65c8a621:	57                   	push   %edi
65c8a622:	56                   	push   %esi
65c8a623:	53                   	push   %ebx
65c8a624:	83 ec 5c             	sub    $0x5c,%esp
65c8a627:	8b 44 24 70          	mov    0x70(%esp),%eax
65c8a62b:	8d 5c 24 33          	lea    0x33(%esp),%ebx
65c8a62f:	c7 44 24 08 03 00 00 	movl   $0x3,0x8(%esp)
65c8a636:	00 
65c8a637:	89 1c 24             	mov    %ebx,(%esp)
65c8a63a:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8a63e:	e8 a5 1b 00 00       	call   65c8c1e8 <_strncpy>
65c8a643:	8d 44 24 28          	lea    0x28(%esp),%eax
65c8a647:	c6 44 24 36 00       	movb   $0x0,0x36(%esp)
65c8a64c:	c7 44 24 1c 00 00 00 	movl   $0x0,0x1c(%esp)
65c8a653:	00 
65c8a654:	c7 44 24 18 00 00 00 	movl   $0x0,0x18(%esp)
65c8a65b:	00 
65c8a65c:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c8a663:	00 
65c8a664:	89 44 24 14          	mov    %eax,0x14(%esp)
65c8a668:	89 44 24 10          	mov    %eax,0x10(%esp)
65c8a66c:	8d 44 24 2c          	lea    0x2c(%esp),%eax
65c8a670:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
65c8a677:	00 
65c8a678:	89 1c 24             	mov    %ebx,(%esp)
65c8a67b:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c8a67f:	ff 15 14 53 c9 65    	call   *0x65c95314
65c8a685:	83 ec 20             	sub    $0x20,%esp
65c8a688:	8b 44 24 2c          	mov    0x2c(%esp),%eax
65c8a68c:	85 c0                	test   %eax,%eax
65c8a68e:	0f 84 8c 00 00 00    	je     65c8a720 <__gethwinfo+0x100>
65c8a694:	c1 c0 05             	rol    $0x5,%eax
65c8a697:	8d 74 24 37          	lea    0x37(%esp),%esi
65c8a69b:	8d 5c 24 40          	lea    0x40(%esp),%ebx
65c8a69f:	89 c2                	mov    %eax,%edx
65c8a6a1:	c7 44 24 04 35 06 c9 	movl   $0x65c90635,0x4(%esp)
65c8a6a8:	65 
65c8a6a9:	8d 6c 24 50          	lea    0x50(%esp),%ebp
65c8a6ad:	c1 e2 10             	shl    $0x10,%edx
65c8a6b0:	89 34 24             	mov    %esi,(%esp)
65c8a6b3:	09 c2                	or     %eax,%edx
65c8a6b5:	a9 00 00 ff ff       	test   $0xffff0000,%eax
65c8a6ba:	0f 44 c2             	cmove  %edx,%eax
65c8a6bd:	35 cc cc 00 00       	xor    $0xcccc,%eax
65c8a6c2:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8a6c6:	e8 55 1b 00 00       	call   65c8c220 <_sprintf>
65c8a6cb:	89 34 24             	mov    %esi,(%esp)
65c8a6ce:	89 5c 24 08          	mov    %ebx,0x8(%esp)
65c8a6d2:	c7 44 24 04 08 00 00 	movl   $0x8,0x4(%esp)
65c8a6d9:	00 
65c8a6da:	e8 21 f2 ff ff       	call   65c89900 <_md5_encode>
65c8a6df:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
65c8a6e6:	e8 95 09 00 00       	call   65c8b080 <_ruby_xmalloc>
65c8a6eb:	89 c7                	mov    %eax,%edi
65c8a6ed:	89 c6                	mov    %eax,%esi
65c8a6ef:	90                   	nop
65c8a6f0:	0f b6 03             	movzbl (%ebx),%eax
65c8a6f3:	89 34 24             	mov    %esi,(%esp)
65c8a6f6:	83 c3 01             	add    $0x1,%ebx
65c8a6f9:	c7 44 24 04 3a 06 c9 	movl   $0x65c9063a,0x4(%esp)
65c8a700:	65 
65c8a701:	83 c6 02             	add    $0x2,%esi
65c8a704:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8a708:	e8 13 1b 00 00       	call   65c8c220 <_sprintf>
65c8a70d:	39 eb                	cmp    %ebp,%ebx
65c8a70f:	75 df                	jne    65c8a6f0 <__gethwinfo+0xd0>
65c8a711:	c6 47 20 00          	movb   $0x0,0x20(%edi)
65c8a715:	83 c4 5c             	add    $0x5c,%esp
65c8a718:	89 f8                	mov    %edi,%eax
65c8a71a:	5b                   	pop    %ebx
65c8a71b:	5e                   	pop    %esi
65c8a71c:	5f                   	pop    %edi
65c8a71d:	5d                   	pop    %ebp
65c8a71e:	c3                   	ret
65c8a71f:	90                   	nop
65c8a720:	83 c4 5c             	add    $0x5c,%esp
65c8a723:	31 ff                	xor    %edi,%edi
65c8a725:	5b                   	pop    %ebx
65c8a726:	89 f8                	mov    %edi,%eax
65c8a728:	5e                   	pop    %esi
65c8a729:	5f                   	pop    %edi
65c8a72a:	5d                   	pop    %ebp
65c8a72b:	c3                   	ret
65c8a72c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c8a730 <_bin2hex>:
65c8a730:	55                   	push   %ebp
65c8a731:	57                   	push   %edi
65c8a732:	56                   	push   %esi
65c8a733:	53                   	push   %ebx
65c8a734:	83 ec 2c             	sub    $0x2c,%esp
65c8a737:	8b 74 24 44          	mov    0x44(%esp),%esi
65c8a73b:	8d 04 36             	lea    (%esi,%esi,1),%eax
65c8a73e:	89 44 24 1c          	mov    %eax,0x1c(%esp)
65c8a742:	83 c0 01             	add    $0x1,%eax
65c8a745:	89 04 24             	mov    %eax,(%esp)
65c8a748:	e8 33 09 00 00       	call   65c8b080 <_ruby_xmalloc>
65c8a74d:	85 f6                	test   %esi,%esi
65c8a74f:	89 c5                	mov    %eax,%ebp
65c8a751:	74 41                	je     65c8a794 <_bin2hex+0x64>
65c8a753:	8b 5c 24 40          	mov    0x40(%esp),%ebx
65c8a757:	89 c7                	mov    %eax,%edi
65c8a759:	01 de                	add    %ebx,%esi
65c8a75b:	90                   	nop
65c8a75c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c8a760:	0f b6 03             	movzbl (%ebx),%eax
65c8a763:	89 3c 24             	mov    %edi,(%esp)
65c8a766:	83 c3 01             	add    $0x1,%ebx
65c8a769:	c7 44 24 04 3a 06 c9 	movl   $0x65c9063a,0x4(%esp)
65c8a770:	65 
65c8a771:	83 c7 02             	add    $0x2,%edi
65c8a774:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8a778:	e8 a3 1a 00 00       	call   65c8c220 <_sprintf>
65c8a77d:	39 f3                	cmp    %esi,%ebx
65c8a77f:	75 df                	jne    65c8a760 <_bin2hex+0x30>
65c8a781:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
65c8a785:	01 ef                	add    %ebp,%edi
65c8a787:	c6 07 00             	movb   $0x0,(%edi)
65c8a78a:	83 c4 2c             	add    $0x2c,%esp
65c8a78d:	89 e8                	mov    %ebp,%eax
65c8a78f:	5b                   	pop    %ebx
65c8a790:	5e                   	pop    %esi
65c8a791:	5f                   	pop    %edi
65c8a792:	5d                   	pop    %ebp
65c8a793:	c3                   	ret
65c8a794:	89 c7                	mov    %eax,%edi
65c8a796:	eb ef                	jmp    65c8a787 <_bin2hex+0x57>
65c8a798:	90                   	nop
65c8a799:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

65c8a7a0 <_version_compare>:
65c8a7a0:	55                   	push   %ebp
65c8a7a1:	57                   	push   %edi
65c8a7a2:	56                   	push   %esi
65c8a7a3:	53                   	push   %ebx
65c8a7a4:	83 ec 2c             	sub    $0x2c,%esp
65c8a7a7:	8b 44 24 40          	mov    0x40(%esp),%eax
65c8a7ab:	8b 6c 24 44          	mov    0x44(%esp),%ebp
65c8a7af:	8d 7c 24 18          	lea    0x18(%esp),%edi
65c8a7b3:	8d 74 24 1c          	lea    0x1c(%esp),%esi
65c8a7b7:	c7 44 24 08 0a 00 00 	movl   $0xa,0x8(%esp)
65c8a7be:	00 
65c8a7bf:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c8a7c3:	89 04 24             	mov    %eax,(%esp)
65c8a7c6:	e8 05 1a 00 00       	call   65c8c1d0 <_strtoul>
65c8a7cb:	c7 44 24 08 0a 00 00 	movl   $0xa,0x8(%esp)
65c8a7d2:	00 
65c8a7d3:	89 c3                	mov    %eax,%ebx
65c8a7d5:	89 74 24 04          	mov    %esi,0x4(%esp)
65c8a7d9:	89 2c 24             	mov    %ebp,(%esp)
65c8a7dc:	e8 ef 19 00 00       	call   65c8c1d0 <_strtoul>
65c8a7e1:	39 c3                	cmp    %eax,%ebx
65c8a7e3:	72 1b                	jb     65c8a800 <_version_compare+0x60>
65c8a7e5:	77 29                	ja     65c8a810 <_version_compare+0x70>
65c8a7e7:	8b 44 24 18          	mov    0x18(%esp),%eax
65c8a7eb:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
65c8a7ef:	80 38 00             	cmpb   $0x0,(%eax)
65c8a7f2:	75 2c                	jne    65c8a820 <_version_compare+0x80>
65c8a7f4:	80 7d 00 00          	cmpb   $0x0,0x0(%ebp)
65c8a7f8:	74 34                	je     65c8a82e <_version_compare+0x8e>
65c8a7fa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c8a800:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
65c8a805:	83 c4 2c             	add    $0x2c,%esp
65c8a808:	5b                   	pop    %ebx
65c8a809:	5e                   	pop    %esi
65c8a80a:	5f                   	pop    %edi
65c8a80b:	5d                   	pop    %ebp
65c8a80c:	c3                   	ret
65c8a80d:	8d 76 00             	lea    0x0(%esi),%esi
65c8a810:	83 c4 2c             	add    $0x2c,%esp
65c8a813:	b8 01 00 00 00       	mov    $0x1,%eax
65c8a818:	5b                   	pop    %ebx
65c8a819:	5e                   	pop    %esi
65c8a81a:	5f                   	pop    %edi
65c8a81b:	5d                   	pop    %ebp
65c8a81c:	c3                   	ret
65c8a81d:	8d 76 00             	lea    0x0(%esi),%esi
65c8a820:	80 7d 00 00          	cmpb   $0x0,0x0(%ebp)
65c8a824:	74 ea                	je     65c8a810 <_version_compare+0x70>
65c8a826:	83 c0 01             	add    $0x1,%eax
65c8a829:	83 c5 01             	add    $0x1,%ebp
65c8a82c:	eb 89                	jmp    65c8a7b7 <_version_compare+0x17>
65c8a82e:	31 c0                	xor    %eax,%eax
65c8a830:	eb d3                	jmp    65c8a805 <_version_compare+0x65>
65c8a832:	90                   	nop
65c8a833:	90                   	nop
65c8a834:	90                   	nop
65c8a835:	90                   	nop
65c8a836:	90                   	nop
65c8a837:	90                   	nop
65c8a838:	90                   	nop
65c8a839:	90                   	nop
65c8a83a:	90                   	nop
65c8a83b:	90                   	nop
65c8a83c:	90                   	nop
65c8a83d:	90                   	nop
65c8a83e:	90                   	nop
65c8a83f:	90                   	nop

65c8a840 <_socksend>:
65c8a840:	83 ec 1c             	sub    $0x1c,%esp
65c8a843:	8b 44 24 28          	mov    0x28(%esp),%eax
65c8a847:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c8a84e:	00 
65c8a84f:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8a853:	8b 44 24 24          	mov    0x24(%esp),%eax
65c8a857:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8a85b:	8b 44 24 20          	mov    0x20(%esp),%eax
65c8a85f:	89 04 24             	mov    %eax,(%esp)
65c8a862:	ff 15 00 54 c9 65    	call   *0x65c95400
65c8a868:	83 ec 10             	sub    $0x10,%esp
65c8a86b:	83 c4 1c             	add    $0x1c,%esp
65c8a86e:	c3                   	ret
65c8a86f:	90                   	nop

65c8a870 <_sockrecv>:
65c8a870:	55                   	push   %ebp
65c8a871:	57                   	push   %edi
65c8a872:	56                   	push   %esi
65c8a873:	53                   	push   %ebx
65c8a874:	81 ec 3c 01 00 00    	sub    $0x13c,%esp
65c8a87a:	69 84 24 60 01 00 00 	imul   $0x3e8,0x160(%esp),%eax
65c8a881:	e8 03 00 00 
65c8a885:	8b 9c 24 50 01 00 00 	mov    0x150(%esp),%ebx
65c8a88c:	8d 74 24 2c          	lea    0x2c(%esp),%esi
65c8a890:	c7 44 24 2c 01 00 00 	movl   $0x1,0x2c(%esp)
65c8a897:	00 
65c8a898:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%esp)
65c8a89f:	00 
65c8a8a0:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c8a8a7:	00 
65c8a8a8:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c8a8af:	00 
65c8a8b0:	89 74 24 04          	mov    %esi,0x4(%esp)
65c8a8b4:	89 5c 24 30          	mov    %ebx,0x30(%esp)
65c8a8b8:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
65c8a8bf:	89 44 24 28          	mov    %eax,0x28(%esp)
65c8a8c3:	8d 44 24 24          	lea    0x24(%esp),%eax
65c8a8c7:	89 44 24 10          	mov    %eax,0x10(%esp)
65c8a8cb:	ff 15 fc 53 c9 65    	call   *0x65c953fc
65c8a8d1:	83 ec 14             	sub    $0x14,%esp
65c8a8d4:	85 c0                	test   %eax,%eax
65c8a8d6:	0f 88 d4 00 00 00    	js     65c8a9b0 <_sockrecv+0x140>
65c8a8dc:	0f 84 ae 00 00 00    	je     65c8a990 <_sockrecv+0x120>
65c8a8e2:	89 74 24 04          	mov    %esi,0x4(%esp)
65c8a8e6:	89 1c 24             	mov    %ebx,(%esp)
65c8a8e9:	e8 72 07 00 00       	call   65c8b060 <___WSAFDIsSet@8>
65c8a8ee:	83 ec 08             	sub    $0x8,%esp
65c8a8f1:	85 c0                	test   %eax,%eax
65c8a8f3:	0f 84 97 00 00 00    	je     65c8a990 <_sockrecv+0x120>
65c8a8f9:	8d 6c 24 20          	lea    0x20(%esp),%ebp
65c8a8fd:	c7 44 24 20 01 00 00 	movl   $0x1,0x20(%esp)
65c8a904:	00 
65c8a905:	c7 44 24 04 7e 66 04 	movl   $0x8004667e,0x4(%esp)
65c8a90c:	80 
65c8a90d:	89 1c 24             	mov    %ebx,(%esp)
65c8a910:	8b 3d f4 53 c9 65    	mov    0x65c953f4,%edi
65c8a916:	89 6c 24 08          	mov    %ebp,0x8(%esp)
65c8a91a:	ff d7                	call   *%edi
65c8a91c:	83 ec 0c             	sub    $0xc,%esp
65c8a91f:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8a922:	74 7e                	je     65c8a9a2 <_sockrecv+0x132>
65c8a924:	8b 84 24 5c 01 00 00 	mov    0x15c(%esp),%eax
65c8a92b:	89 1c 24             	mov    %ebx,(%esp)
65c8a92e:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c8a932:	8b 84 24 58 01 00 00 	mov    0x158(%esp),%eax
65c8a939:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8a93d:	8b 84 24 54 01 00 00 	mov    0x154(%esp),%eax
65c8a944:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8a948:	ff 15 f8 53 c9 65    	call   *0x65c953f8
65c8a94e:	83 ec 10             	sub    $0x10,%esp
65c8a951:	89 c6                	mov    %eax,%esi
65c8a953:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
65c8a95a:	00 
65c8a95b:	89 6c 24 08          	mov    %ebp,0x8(%esp)
65c8a95f:	c7 44 24 04 7e 66 04 	movl   $0x8004667e,0x4(%esp)
65c8a966:	80 
65c8a967:	89 1c 24             	mov    %ebx,(%esp)
65c8a96a:	ff d7                	call   *%edi
65c8a96c:	83 ec 0c             	sub    $0xc,%esp
65c8a96f:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8a972:	b8 f3 ff ff ff       	mov    $0xfffffff3,%eax
65c8a977:	0f 44 f0             	cmove  %eax,%esi
65c8a97a:	81 c4 3c 01 00 00    	add    $0x13c,%esp
65c8a980:	89 f0                	mov    %esi,%eax
65c8a982:	5b                   	pop    %ebx
65c8a983:	5e                   	pop    %esi
65c8a984:	5f                   	pop    %edi
65c8a985:	5d                   	pop    %ebp
65c8a986:	c3                   	ret
65c8a987:	89 f6                	mov    %esi,%esi
65c8a989:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8a990:	81 c4 3c 01 00 00    	add    $0x13c,%esp
65c8a996:	be f5 ff ff ff       	mov    $0xfffffff5,%esi
65c8a99b:	5b                   	pop    %ebx
65c8a99c:	89 f0                	mov    %esi,%eax
65c8a99e:	5e                   	pop    %esi
65c8a99f:	5f                   	pop    %edi
65c8a9a0:	5d                   	pop    %ebp
65c8a9a1:	c3                   	ret
65c8a9a2:	be f4 ff ff ff       	mov    $0xfffffff4,%esi
65c8a9a7:	eb d1                	jmp    65c8a97a <_sockrecv+0x10a>
65c8a9a9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c8a9b0:	be f6 ff ff ff       	mov    $0xfffffff6,%esi
65c8a9b5:	eb c3                	jmp    65c8a97a <_sockrecv+0x10a>
65c8a9b7:	89 f6                	mov    %esi,%esi
65c8a9b9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c8a9c0 <_sockclose>:
65c8a9c0:	83 ec 1c             	sub    $0x1c,%esp
65c8a9c3:	8b 44 24 20          	mov    0x20(%esp),%eax
65c8a9c7:	89 04 24             	mov    %eax,(%esp)
65c8a9ca:	ff 15 dc 53 c9 65    	call   *0x65c953dc
65c8a9d0:	83 ec 04             	sub    $0x4,%esp
65c8a9d3:	83 c4 1c             	add    $0x1c,%esp
65c8a9d6:	ff 25 d0 53 c9 65    	jmp    *0x65c953d0
65c8a9dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c8a9e0 <_tcpopen>:
65c8a9e0:	53                   	push   %ebx
65c8a9e1:	81 ec b8 01 00 00    	sub    $0x1b8,%esp
65c8a9e7:	8d 44 24 20          	lea    0x20(%esp),%eax
65c8a9eb:	c7 04 24 02 02 00 00 	movl   $0x202,(%esp)
65c8a9f2:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8a9f6:	ff 15 d4 53 c9 65    	call   *0x65c953d4
65c8a9fc:	83 ec 08             	sub    $0x8,%esp
65c8a9ff:	85 c0                	test   %eax,%eax
65c8aa01:	0f 85 c9 00 00 00    	jne    65c8aad0 <_tcpopen+0xf0>
65c8aa07:	c7 44 24 08 06 00 00 	movl   $0x6,0x8(%esp)
65c8aa0e:	00 
65c8aa0f:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c8aa16:	00 
65c8aa17:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
65c8aa1e:	ff 15 04 54 c9 65    	call   *0x65c95404
65c8aa24:	83 ec 0c             	sub    $0xc,%esp
65c8aa27:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8aa2a:	89 c3                	mov    %eax,%ebx
65c8aa2c:	0f 84 ae 00 00 00    	je     65c8aae0 <_tcpopen+0x100>
65c8aa32:	8b 84 24 c0 01 00 00 	mov    0x1c0(%esp),%eax
65c8aa39:	89 04 24             	mov    %eax,(%esp)
65c8aa3c:	ff 15 e4 53 c9 65    	call   *0x65c953e4
65c8aa42:	83 ec 04             	sub    $0x4,%esp
65c8aa45:	85 c0                	test   %eax,%eax
65c8aa47:	0f 84 b3 00 00 00    	je     65c8ab00 <_tcpopen+0x120>
65c8aa4d:	8b 40 0c             	mov    0xc(%eax),%eax
65c8aa50:	8b 00                	mov    (%eax),%eax
65c8aa52:	8b 00                	mov    (%eax),%eax
65c8aa54:	89 04 24             	mov    %eax,(%esp)
65c8aa57:	ff 15 f0 53 c9 65    	call   *0x65c953f0
65c8aa5d:	83 ec 04             	sub    $0x4,%esp
65c8aa60:	89 04 24             	mov    %eax,(%esp)
65c8aa63:	ff 15 ec 53 c9 65    	call   *0x65c953ec
65c8aa69:	83 ec 04             	sub    $0x4,%esp
65c8aa6c:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8aa6f:	74 7f                	je     65c8aaf0 <_tcpopen+0x110>
65c8aa71:	89 44 24 14          	mov    %eax,0x14(%esp)
65c8aa75:	b8 02 00 00 00       	mov    $0x2,%eax
65c8aa7a:	66 89 44 24 10       	mov    %ax,0x10(%esp)
65c8aa7f:	0f b7 84 24 c4 01 00 	movzwl 0x1c4(%esp),%eax
65c8aa86:	00 
65c8aa87:	89 04 24             	mov    %eax,(%esp)
65c8aa8a:	ff 15 e8 53 c9 65    	call   *0x65c953e8
65c8aa90:	83 ec 04             	sub    $0x4,%esp
65c8aa93:	66 89 44 24 12       	mov    %ax,0x12(%esp)
65c8aa98:	8d 44 24 10          	lea    0x10(%esp),%eax
65c8aa9c:	89 1c 24             	mov    %ebx,(%esp)
65c8aa9f:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
65c8aaa6:	00 
65c8aaa7:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8aaab:	ff 15 e0 53 c9 65    	call   *0x65c953e0
65c8aab1:	83 ec 0c             	sub    $0xc,%esp
65c8aab4:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8aab7:	b8 fb ff ff ff       	mov    $0xfffffffb,%eax
65c8aabc:	0f 44 d8             	cmove  %eax,%ebx
65c8aabf:	81 c4 b8 01 00 00    	add    $0x1b8,%esp
65c8aac5:	89 d8                	mov    %ebx,%eax
65c8aac7:	5b                   	pop    %ebx
65c8aac8:	c3                   	ret
65c8aac9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c8aad0:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
65c8aad5:	eb e8                	jmp    65c8aabf <_tcpopen+0xdf>
65c8aad7:	89 f6                	mov    %esi,%esi
65c8aad9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8aae0:	bb fe ff ff ff       	mov    $0xfffffffe,%ebx
65c8aae5:	eb d8                	jmp    65c8aabf <_tcpopen+0xdf>
65c8aae7:	89 f6                	mov    %esi,%esi
65c8aae9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8aaf0:	bb fc ff ff ff       	mov    $0xfffffffc,%ebx
65c8aaf5:	eb c8                	jmp    65c8aabf <_tcpopen+0xdf>
65c8aaf7:	89 f6                	mov    %esi,%esi
65c8aaf9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8ab00:	bb fd ff ff ff       	mov    $0xfffffffd,%ebx
65c8ab05:	eb b8                	jmp    65c8aabf <_tcpopen+0xdf>
65c8ab07:	89 f6                	mov    %esi,%esi
65c8ab09:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c8ab10 <_tcpsend>:
65c8ab10:	57                   	push   %edi
65c8ab11:	56                   	push   %esi
65c8ab12:	53                   	push   %ebx
65c8ab13:	83 ec 20             	sub    $0x20,%esp
65c8ab16:	8b 44 24 34          	mov    0x34(%esp),%eax
65c8ab1a:	8b 74 24 40          	mov    0x40(%esp),%esi
65c8ab1e:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8ab22:	8b 44 24 30          	mov    0x30(%esp),%eax
65c8ab26:	89 04 24             	mov    %eax,(%esp)
65c8ab29:	e8 b2 fe ff ff       	call   65c8a9e0 <_tcpopen>
65c8ab2e:	85 c0                	test   %eax,%eax
65c8ab30:	89 c3                	mov    %eax,%ebx
65c8ab32:	78 63                	js     65c8ab97 <_tcpsend+0x87>
65c8ab34:	89 c7                	mov    %eax,%edi
65c8ab36:	8b 44 24 3c          	mov    0x3c(%esp),%eax
65c8ab3a:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c8ab41:	00 
65c8ab42:	89 1c 24             	mov    %ebx,(%esp)
65c8ab45:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8ab49:	8b 44 24 38          	mov    0x38(%esp),%eax
65c8ab4d:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8ab51:	ff 15 00 54 c9 65    	call   *0x65c95400
65c8ab57:	83 ec 10             	sub    $0x10,%esp
65c8ab5a:	85 f6                	test   %esi,%esi
65c8ab5c:	74 42                	je     65c8aba0 <_tcpsend+0x90>
65c8ab5e:	a1 20 d1 c8 65       	mov    0x65c8d120,%eax
65c8ab63:	89 1c 24             	mov    %ebx,(%esp)
65c8ab66:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c8ab6d:	00 
65c8ab6e:	89 74 24 04          	mov    %esi,0x4(%esp)
65c8ab72:	89 44 24 10          	mov    %eax,0x10(%esp)
65c8ab76:	8b 44 24 44          	mov    0x44(%esp),%eax
65c8ab7a:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8ab7e:	e8 ed fc ff ff       	call   65c8a870 <_sockrecv>
65c8ab83:	89 c3                	mov    %eax,%ebx
65c8ab85:	89 3c 24             	mov    %edi,(%esp)
65c8ab88:	ff 15 dc 53 c9 65    	call   *0x65c953dc
65c8ab8e:	83 ec 04             	sub    $0x4,%esp
65c8ab91:	ff 15 d0 53 c9 65    	call   *0x65c953d0
65c8ab97:	83 c4 20             	add    $0x20,%esp
65c8ab9a:	89 d8                	mov    %ebx,%eax
65c8ab9c:	5b                   	pop    %ebx
65c8ab9d:	5e                   	pop    %esi
65c8ab9e:	5f                   	pop    %edi
65c8ab9f:	c3                   	ret
65c8aba0:	89 c3                	mov    %eax,%ebx
65c8aba2:	eb e1                	jmp    65c8ab85 <_tcpsend+0x75>
65c8aba4:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c8abaa:	8d bf 00 00 00 00    	lea    0x0(%edi),%edi

65c8abb0 <_httpresponse>:
65c8abb0:	57                   	push   %edi
65c8abb1:	56                   	push   %esi
65c8abb2:	53                   	push   %ebx
65c8abb3:	83 ec 10             	sub    $0x10,%esp
65c8abb6:	8b 5c 24 20          	mov    0x20(%esp),%ebx
65c8abba:	8b 74 24 24          	mov    0x24(%esp),%esi
65c8abbe:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
65c8abc2:	85 db                	test   %ebx,%ebx
65c8abc4:	74 68                	je     65c8ac2e <_httpresponse+0x7e>
65c8abc6:	85 f6                	test   %esi,%esi
65c8abc8:	7e 64                	jle    65c8ac2e <_httpresponse+0x7e>
65c8abca:	c6 04 33 00          	movb   $0x0,(%ebx,%esi,1)
65c8abce:	c7 44 24 04 40 06 c9 	movl   $0x65c90640,0x4(%esp)
65c8abd5:	65 
65c8abd6:	89 1c 24             	mov    %ebx,(%esp)
65c8abd9:	e8 02 16 00 00       	call   65c8c1e0 <_strstr>
65c8abde:	85 c0                	test   %eax,%eax
65c8abe0:	89 07                	mov    %eax,(%edi)
65c8abe2:	74 14                	je     65c8abf8 <_httpresponse+0x48>
65c8abe4:	c6 00 00             	movb   $0x0,(%eax)
65c8abe7:	8b 07                	mov    (%edi),%eax
65c8abe9:	83 c0 04             	add    $0x4,%eax
65c8abec:	89 07                	mov    %eax,(%edi)
65c8abee:	29 d8                	sub    %ebx,%eax
65c8abf0:	29 c6                	sub    %eax,%esi
65c8abf2:	8b 44 24 30          	mov    0x30(%esp),%eax
65c8abf6:	89 30                	mov    %esi,(%eax)
65c8abf8:	c7 44 24 04 45 06 c9 	movl   $0x65c90645,0x4(%esp)
65c8abff:	65 
65c8ac00:	89 1c 24             	mov    %ebx,(%esp)
65c8ac03:	e8 d0 15 00 00       	call   65c8c1d8 <_strtok>
65c8ac08:	c7 44 24 04 45 06 c9 	movl   $0x65c90645,0x4(%esp)
65c8ac0f:	65 
65c8ac10:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
65c8ac17:	e8 bc 15 00 00       	call   65c8c1d8 <_strtok>
65c8ac1c:	85 c0                	test   %eax,%eax
65c8ac1e:	74 0e                	je     65c8ac2e <_httpresponse+0x7e>
65c8ac20:	89 04 24             	mov    %eax,(%esp)
65c8ac23:	e8 38 16 00 00       	call   65c8c260 <_atoi>
65c8ac28:	8b 54 24 28          	mov    0x28(%esp),%edx
65c8ac2c:	89 02                	mov    %eax,(%edx)
65c8ac2e:	83 c4 10             	add    $0x10,%esp
65c8ac31:	5b                   	pop    %ebx
65c8ac32:	5e                   	pop    %esi
65c8ac33:	5f                   	pop    %edi
65c8ac34:	c3                   	ret
65c8ac35:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c8ac39:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c8ac40 <_httpget>:
65c8ac40:	55                   	push   %ebp
65c8ac41:	57                   	push   %edi
65c8ac42:	b9 0a 00 00 00       	mov    $0xa,%ecx
65c8ac47:	56                   	push   %esi
65c8ac48:	53                   	push   %ebx
65c8ac49:	81 ec 0c 06 00 00    	sub    $0x60c,%esp
65c8ac4f:	8b 84 24 20 06 00 00 	mov    0x620(%esp),%eax
65c8ac56:	8d bc 24 00 02 00 00 	lea    0x200(%esp),%edi
65c8ac5d:	c7 44 24 52 47 45 54 	movl   $0x20544547,0x52(%esp)
65c8ac64:	20 
65c8ac65:	c7 44 24 56 25 73 20 	movl   $0x48207325,0x56(%esp)
65c8ac6c:	48 
65c8ac6d:	c7 44 24 5a 54 54 50 	movl   $0x2f505454,0x5a(%esp)
65c8ac74:	2f 
65c8ac75:	89 fd                	mov    %edi,%ebp
65c8ac77:	c7 44 24 5e 31 2e 31 	movl   $0xd312e31,0x5e(%esp)
65c8ac7e:	0d 
65c8ac7f:	c7 44 24 62 0a 48 6f 	movl   $0x736f480a,0x62(%esp)
65c8ac86:	73 
65c8ac87:	89 44 24 10          	mov    %eax,0x10(%esp)
65c8ac8b:	8b 84 24 24 06 00 00 	mov    0x624(%esp),%eax
65c8ac92:	c7 44 24 66 74 3a 20 	movl   $0x25203a74,0x66(%esp)
65c8ac99:	25 
65c8ac9a:	c7 44 24 6a 73 0d 0a 	movl   $0xd0a0d73,0x6a(%esp)
65c8aca1:	0d 
65c8aca2:	66 89 4c 24 6e       	mov    %cx,0x6e(%esp)
65c8aca7:	c7 44 24 04 00 04 00 	movl   $0x400,0x4(%esp)
65c8acae:	00 
65c8acaf:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c8acb3:	8d 44 24 52          	lea    0x52(%esp),%eax
65c8acb7:	89 3c 24             	mov    %edi,(%esp)
65c8acba:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8acbe:	ff 15 64 53 c9 65    	call   *0x65c95364
65c8acc4:	8b 55 00             	mov    0x0(%ebp),%edx
65c8acc7:	83 c5 04             	add    $0x4,%ebp
65c8acca:	8d 82 ff fe fe fe    	lea    -0x1010101(%edx),%eax
65c8acd0:	f7 d2                	not    %edx
65c8acd2:	21 d0                	and    %edx,%eax
65c8acd4:	25 80 80 80 80       	and    $0x80808080,%eax
65c8acd9:	74 e9                	je     65c8acc4 <_httpget+0x84>
65c8acdb:	89 c2                	mov    %eax,%edx
65c8acdd:	c7 04 24 02 02 00 00 	movl   $0x202,(%esp)
65c8ace4:	c1 ea 10             	shr    $0x10,%edx
65c8ace7:	a9 80 80 00 00       	test   $0x8080,%eax
65c8acec:	0f 44 c2             	cmove  %edx,%eax
65c8acef:	8d 55 02             	lea    0x2(%ebp),%edx
65c8acf2:	89 c1                	mov    %eax,%ecx
65c8acf4:	0f 44 ea             	cmove  %edx,%ebp
65c8acf7:	00 c1                	add    %al,%cl
65c8acf9:	8d 44 24 70          	lea    0x70(%esp),%eax
65c8acfd:	83 dd 03             	sbb    $0x3,%ebp
65c8ad00:	29 fd                	sub    %edi,%ebp
65c8ad02:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8ad06:	ff 15 d4 53 c9 65    	call   *0x65c953d4
65c8ad0c:	83 ec 08             	sub    $0x8,%esp
65c8ad0f:	85 c0                	test   %eax,%eax
65c8ad11:	0f 85 c9 02 00 00    	jne    65c8afe0 <_httpget+0x3a0>
65c8ad17:	c7 44 24 08 06 00 00 	movl   $0x6,0x8(%esp)
65c8ad1e:	00 
65c8ad1f:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c8ad26:	00 
65c8ad27:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
65c8ad2e:	ff 15 04 54 c9 65    	call   *0x65c95404
65c8ad34:	83 ec 0c             	sub    $0xc,%esp
65c8ad37:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8ad3a:	89 c3                	mov    %eax,%ebx
65c8ad3c:	89 c6                	mov    %eax,%esi
65c8ad3e:	0f 84 bc 02 00 00    	je     65c8b000 <_httpget+0x3c0>
65c8ad44:	8b 84 24 20 06 00 00 	mov    0x620(%esp),%eax
65c8ad4b:	89 04 24             	mov    %eax,(%esp)
65c8ad4e:	ff 15 e4 53 c9 65    	call   *0x65c953e4
65c8ad54:	83 ec 04             	sub    $0x4,%esp
65c8ad57:	85 c0                	test   %eax,%eax
65c8ad59:	0f 84 c1 02 00 00    	je     65c8b020 <_httpget+0x3e0>
65c8ad5f:	8b 40 0c             	mov    0xc(%eax),%eax
65c8ad62:	8b 00                	mov    (%eax),%eax
65c8ad64:	8b 00                	mov    (%eax),%eax
65c8ad66:	89 04 24             	mov    %eax,(%esp)
65c8ad69:	ff 15 f0 53 c9 65    	call   *0x65c953f0
65c8ad6f:	83 ec 04             	sub    $0x4,%esp
65c8ad72:	89 04 24             	mov    %eax,(%esp)
65c8ad75:	ff 15 ec 53 c9 65    	call   *0x65c953ec
65c8ad7b:	83 ec 04             	sub    $0x4,%esp
65c8ad7e:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8ad81:	0f 84 89 02 00 00    	je     65c8b010 <_httpget+0x3d0>
65c8ad87:	ba 02 00 00 00       	mov    $0x2,%edx
65c8ad8c:	89 44 24 44          	mov    %eax,0x44(%esp)
65c8ad90:	c7 04 24 50 00 00 00 	movl   $0x50,(%esp)
65c8ad97:	66 89 54 24 40       	mov    %dx,0x40(%esp)
65c8ad9c:	ff 15 e8 53 c9 65    	call   *0x65c953e8
65c8ada2:	83 ec 04             	sub    $0x4,%esp
65c8ada5:	66 89 44 24 42       	mov    %ax,0x42(%esp)
65c8adaa:	8d 44 24 40          	lea    0x40(%esp),%eax
65c8adae:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
65c8adb5:	00 
65c8adb6:	89 1c 24             	mov    %ebx,(%esp)
65c8adb9:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8adbd:	ff 15 e0 53 c9 65    	call   *0x65c953e0
65c8adc3:	83 ec 0c             	sub    $0xc,%esp
65c8adc6:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8adc9:	0f 84 71 02 00 00    	je     65c8b040 <_httpget+0x400>
65c8adcf:	85 db                	test   %ebx,%ebx
65c8add1:	0f 88 cf 01 00 00    	js     65c8afa6 <_httpget+0x366>
65c8add7:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c8adde:	00 
65c8addf:	89 6c 24 08          	mov    %ebp,0x8(%esp)
65c8ade3:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c8ade7:	89 1c 24             	mov    %ebx,(%esp)
65c8adea:	ff 15 00 54 c9 65    	call   *0x65c95400
65c8adf0:	83 ec 10             	sub    $0x10,%esp
65c8adf3:	89 c6                	mov    %eax,%esi
65c8adf5:	8b 84 24 28 06 00 00 	mov    0x628(%esp),%eax
65c8adfc:	85 c0                	test   %eax,%eax
65c8adfe:	0f 84 b4 01 00 00    	je     65c8afb8 <_httpget+0x378>
65c8ae04:	8b 84 24 2c 06 00 00 	mov    0x62c(%esp),%eax
65c8ae0b:	89 5c 24 74          	mov    %ebx,0x74(%esp)
65c8ae0f:	c7 44 24 70 01 00 00 	movl   $0x1,0x70(%esp)
65c8ae16:	00 
65c8ae17:	c7 44 24 40 00 00 00 	movl   $0x0,0x40(%esp)
65c8ae1e:	00 
65c8ae1f:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c8ae26:	00 
65c8ae27:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
65c8ae2e:	00 
65c8ae2f:	8d 70 ff             	lea    -0x1(%eax),%esi
65c8ae32:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
65c8ae39:	69 05 20 d1 c8 65 e8 	imul   $0x3e8,0x65c8d120,%eax
65c8ae40:	03 00 00 
65c8ae43:	89 44 24 44          	mov    %eax,0x44(%esp)
65c8ae47:	8d 44 24 40          	lea    0x40(%esp),%eax
65c8ae4b:	89 44 24 10          	mov    %eax,0x10(%esp)
65c8ae4f:	8d 44 24 70          	lea    0x70(%esp),%eax
65c8ae53:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8ae57:	ff 15 fc 53 c9 65    	call   *0x65c953fc
65c8ae5d:	83 ec 14             	sub    $0x14,%esp
65c8ae60:	85 c0                	test   %eax,%eax
65c8ae62:	0f 88 e2 01 00 00    	js     65c8b04a <_httpget+0x40a>
65c8ae68:	0f 84 82 01 00 00    	je     65c8aff0 <_httpget+0x3b0>
65c8ae6e:	8d 44 24 70          	lea    0x70(%esp),%eax
65c8ae72:	89 1c 24             	mov    %ebx,(%esp)
65c8ae75:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8ae79:	e8 e2 01 00 00       	call   65c8b060 <___WSAFDIsSet@8>
65c8ae7e:	83 ec 08             	sub    $0x8,%esp
65c8ae81:	85 c0                	test   %eax,%eax
65c8ae83:	0f 84 67 01 00 00    	je     65c8aff0 <_httpget+0x3b0>
65c8ae89:	8d 6c 24 3c          	lea    0x3c(%esp),%ebp
65c8ae8d:	c7 44 24 3c 01 00 00 	movl   $0x1,0x3c(%esp)
65c8ae94:	00 
65c8ae95:	c7 44 24 04 7e 66 04 	movl   $0x8004667e,0x4(%esp)
65c8ae9c:	80 
65c8ae9d:	89 1c 24             	mov    %ebx,(%esp)
65c8aea0:	8b 3d f4 53 c9 65    	mov    0x65c953f4,%edi
65c8aea6:	89 6c 24 08          	mov    %ebp,0x8(%esp)
65c8aeaa:	ff d7                	call   *%edi
65c8aeac:	83 ec 0c             	sub    $0xc,%esp
65c8aeaf:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8aeb2:	0f 84 78 01 00 00    	je     65c8b030 <_httpget+0x3f0>
65c8aeb8:	8b 84 24 28 06 00 00 	mov    0x628(%esp),%eax
65c8aebf:	89 74 24 08          	mov    %esi,0x8(%esp)
65c8aec3:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
65c8aeca:	00 
65c8aecb:	89 1c 24             	mov    %ebx,(%esp)
65c8aece:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8aed2:	ff 15 f8 53 c9 65    	call   *0x65c953f8
65c8aed8:	83 ec 10             	sub    $0x10,%esp
65c8aedb:	89 c6                	mov    %eax,%esi
65c8aedd:	c7 44 24 3c 00 00 00 	movl   $0x0,0x3c(%esp)
65c8aee4:	00 
65c8aee5:	89 6c 24 08          	mov    %ebp,0x8(%esp)
65c8aee9:	c7 44 24 04 7e 66 04 	movl   $0x8004667e,0x4(%esp)
65c8aef0:	80 
65c8aef1:	89 1c 24             	mov    %ebx,(%esp)
65c8aef4:	ff d7                	call   *%edi
65c8aef6:	83 ec 0c             	sub    $0xc,%esp
65c8aef9:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8aefc:	0f 84 b1 00 00 00    	je     65c8afb3 <_httpget+0x373>
65c8af02:	89 1c 24             	mov    %ebx,(%esp)
65c8af05:	ff 15 dc 53 c9 65    	call   *0x65c953dc
65c8af0b:	83 ec 04             	sub    $0x4,%esp
65c8af0e:	ff 15 d0 53 c9 65    	call   *0x65c953d0
65c8af14:	85 f6                	test   %esi,%esi
65c8af16:	0f 8e 8a 00 00 00    	jle    65c8afa6 <_httpget+0x366>
65c8af1c:	8b 84 24 28 06 00 00 	mov    0x628(%esp),%eax
65c8af23:	c6 04 30 00          	movb   $0x0,(%eax,%esi,1)
65c8af27:	c7 44 24 04 40 06 c9 	movl   $0x65c90640,0x4(%esp)
65c8af2e:	65 
65c8af2f:	89 04 24             	mov    %eax,(%esp)
65c8af32:	e8 a9 12 00 00       	call   65c8c1e0 <_strstr>
65c8af37:	8b 8c 24 34 06 00 00 	mov    0x634(%esp),%ecx
65c8af3e:	85 c0                	test   %eax,%eax
65c8af40:	89 01                	mov    %eax,(%ecx)
65c8af42:	74 22                	je     65c8af66 <_httpget+0x326>
65c8af44:	c6 00 00             	movb   $0x0,(%eax)
65c8af47:	8b 01                	mov    (%ecx),%eax
65c8af49:	89 f2                	mov    %esi,%edx
65c8af4b:	89 44 24 2c          	mov    %eax,0x2c(%esp)
65c8af4f:	83 c0 04             	add    $0x4,%eax
65c8af52:	89 01                	mov    %eax,(%ecx)
65c8af54:	2b 84 24 28 06 00 00 	sub    0x628(%esp),%eax
65c8af5b:	29 c2                	sub    %eax,%edx
65c8af5d:	8b 84 24 38 06 00 00 	mov    0x638(%esp),%eax
65c8af64:	89 10                	mov    %edx,(%eax)
65c8af66:	8b 84 24 28 06 00 00 	mov    0x628(%esp),%eax
65c8af6d:	c7 44 24 04 45 06 c9 	movl   $0x65c90645,0x4(%esp)
65c8af74:	65 
65c8af75:	89 04 24             	mov    %eax,(%esp)
65c8af78:	e8 5b 12 00 00       	call   65c8c1d8 <_strtok>
65c8af7d:	c7 44 24 04 45 06 c9 	movl   $0x65c90645,0x4(%esp)
65c8af84:	65 
65c8af85:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
65c8af8c:	e8 47 12 00 00       	call   65c8c1d8 <_strtok>
65c8af91:	85 c0                	test   %eax,%eax
65c8af93:	74 11                	je     65c8afa6 <_httpget+0x366>
65c8af95:	89 04 24             	mov    %eax,(%esp)
65c8af98:	e8 c3 12 00 00       	call   65c8c260 <_atoi>
65c8af9d:	8b 94 24 30 06 00 00 	mov    0x630(%esp),%edx
65c8afa4:	89 02                	mov    %eax,(%edx)
65c8afa6:	81 c4 0c 06 00 00    	add    $0x60c,%esp
65c8afac:	89 f0                	mov    %esi,%eax
65c8afae:	5b                   	pop    %ebx
65c8afaf:	5e                   	pop    %esi
65c8afb0:	5f                   	pop    %edi
65c8afb1:	5d                   	pop    %ebp
65c8afb2:	c3                   	ret
65c8afb3:	be f3 ff ff ff       	mov    $0xfffffff3,%esi
65c8afb8:	89 1c 24             	mov    %ebx,(%esp)
65c8afbb:	ff 15 dc 53 c9 65    	call   *0x65c953dc
65c8afc1:	83 ec 04             	sub    $0x4,%esp
65c8afc4:	ff 15 d0 53 c9 65    	call   *0x65c953d0
65c8afca:	81 c4 0c 06 00 00    	add    $0x60c,%esp
65c8afd0:	89 f0                	mov    %esi,%eax
65c8afd2:	5b                   	pop    %ebx
65c8afd3:	5e                   	pop    %esi
65c8afd4:	5f                   	pop    %edi
65c8afd5:	5d                   	pop    %ebp
65c8afd6:	c3                   	ret
65c8afd7:	89 f6                	mov    %esi,%esi
65c8afd9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8afe0:	be ff ff ff ff       	mov    $0xffffffff,%esi
65c8afe5:	eb bf                	jmp    65c8afa6 <_httpget+0x366>
65c8afe7:	89 f6                	mov    %esi,%esi
65c8afe9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8aff0:	be f5 ff ff ff       	mov    $0xfffffff5,%esi
65c8aff5:	eb c1                	jmp    65c8afb8 <_httpget+0x378>
65c8aff7:	89 f6                	mov    %esi,%esi
65c8aff9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8b000:	be fe ff ff ff       	mov    $0xfffffffe,%esi
65c8b005:	eb 9f                	jmp    65c8afa6 <_httpget+0x366>
65c8b007:	89 f6                	mov    %esi,%esi
65c8b009:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8b010:	be fc ff ff ff       	mov    $0xfffffffc,%esi
65c8b015:	eb 8f                	jmp    65c8afa6 <_httpget+0x366>
65c8b017:	89 f6                	mov    %esi,%esi
65c8b019:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8b020:	be fd ff ff ff       	mov    $0xfffffffd,%esi
65c8b025:	e9 7c ff ff ff       	jmp    65c8afa6 <_httpget+0x366>
65c8b02a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c8b030:	be f4 ff ff ff       	mov    $0xfffffff4,%esi
65c8b035:	eb 81                	jmp    65c8afb8 <_httpget+0x378>
65c8b037:	89 f6                	mov    %esi,%esi
65c8b039:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8b040:	be fb ff ff ff       	mov    $0xfffffffb,%esi
65c8b045:	e9 5c ff ff ff       	jmp    65c8afa6 <_httpget+0x366>
65c8b04a:	be f6 ff ff ff       	mov    $0xfffffff6,%esi
65c8b04f:	e9 64 ff ff ff       	jmp    65c8afb8 <_httpget+0x378>
65c8b054:	90                   	nop
65c8b055:	90                   	nop
65c8b056:	90                   	nop
65c8b057:	90                   	nop
65c8b058:	90                   	nop
65c8b059:	90                   	nop
65c8b05a:	90                   	nop
65c8b05b:	90                   	nop
65c8b05c:	90                   	nop
65c8b05d:	90                   	nop
65c8b05e:	90                   	nop
65c8b05f:	90                   	nop

65c8b060 <___WSAFDIsSet@8>:
65c8b060:	ff 25 d8 53 c9 65    	jmp    *0x65c953d8
65c8b066:	90                   	nop
65c8b067:	90                   	nop

65c8b068 <_GetAdaptersInfo@8>:
65c8b068:	ff 25 e0 52 c9 65    	jmp    *0x65c952e0
65c8b06e:	90                   	nop
65c8b06f:	90                   	nop

65c8b070 <_ruby_xrealloc>:
65c8b070:	ff 25 2c 55 c9 65    	jmp    *0x65c9552c
65c8b076:	90                   	nop
65c8b077:	90                   	nop

65c8b078 <_ruby_xmalloc2>:
65c8b078:	ff 25 28 55 c9 65    	jmp    *0x65c95528
65c8b07e:	90                   	nop
65c8b07f:	90                   	nop

65c8b080 <_ruby_xmalloc>:
65c8b080:	ff 25 24 55 c9 65    	jmp    *0x65c95524
65c8b086:	90                   	nop
65c8b087:	90                   	nop

65c8b088 <_ruby_xfree>:
65c8b088:	ff 25 20 55 c9 65    	jmp    *0x65c95520
65c8b08e:	90                   	nop
65c8b08f:	90                   	nop

65c8b090 <_ruby_xcalloc>:
65c8b090:	ff 25 1c 55 c9 65    	jmp    *0x65c9551c
65c8b096:	90                   	nop
65c8b097:	90                   	nop

65c8b098 <_ruby_vsnprintf>:
65c8b098:	ff 25 18 55 c9 65    	jmp    *0x65c95518
65c8b09e:	90                   	nop
65c8b09f:	90                   	nop

65c8b0a0 <_ruby_stop>:
65c8b0a0:	ff 25 10 55 c9 65    	jmp    *0x65c95510
65c8b0a6:	90                   	nop
65c8b0a7:	90                   	nop

65c8b0a8 <_rb_w32_uopen>:
65c8b0a8:	ff 25 0c 55 c9 65    	jmp    *0x65c9550c
65c8b0ae:	90                   	nop
65c8b0af:	90                   	nop

65c8b0b0 <_rb_w32_read>:
65c8b0b0:	ff 25 08 55 c9 65    	jmp    *0x65c95508
65c8b0b6:	90                   	nop
65c8b0b7:	90                   	nop

65c8b0b8 <_rb_w32_open>:
65c8b0b8:	ff 25 04 55 c9 65    	jmp    *0x65c95504
65c8b0be:	90                   	nop
65c8b0bf:	90                   	nop

65c8b0c0 <_rb_w32_close>:
65c8b0c0:	ff 25 00 55 c9 65    	jmp    *0x65c95500
65c8b0c6:	90                   	nop
65c8b0c7:	90                   	nop

65c8b0c8 <_rb_usascii_encoding>:
65c8b0c8:	ff 25 fc 54 c9 65    	jmp    *0x65c954fc
65c8b0ce:	90                   	nop
65c8b0cf:	90                   	nop

65c8b0d0 <_rb_uint2big>:
65c8b0d0:	ff 25 f8 54 c9 65    	jmp    *0x65c954f8
65c8b0d6:	90                   	nop
65c8b0d7:	90                   	nop

65c8b0d8 <_rb_thread_current>:
65c8b0d8:	ff 25 f4 54 c9 65    	jmp    *0x65c954f4
65c8b0de:	90                   	nop
65c8b0df:	90                   	nop

65c8b0e0 <_rb_struct_alloc_noinit>:
65c8b0e0:	ff 25 f0 54 c9 65    	jmp    *0x65c954f0
65c8b0e6:	90                   	nop
65c8b0e7:	90                   	nop

65c8b0e8 <_rb_string_value_cstr>:
65c8b0e8:	ff 25 ec 54 c9 65    	jmp    *0x65c954ec
65c8b0ee:	90                   	nop
65c8b0ef:	90                   	nop

65c8b0f0 <_rb_str_new_cstr>:
65c8b0f0:	ff 25 e8 54 c9 65    	jmp    *0x65c954e8
65c8b0f6:	90                   	nop
65c8b0f7:	90                   	nop

65c8b0f8 <_rb_sourcefile>:
65c8b0f8:	ff 25 e4 54 c9 65    	jmp    *0x65c954e4
65c8b0fe:	90                   	nop
65c8b0ff:	90                   	nop

65c8b100 <_rb_set_end_proc>:
65c8b100:	ff 25 e0 54 c9 65    	jmp    *0x65c954e0
65c8b106:	90                   	nop
65c8b107:	90                   	nop

65c8b108 <_rb_rational_new>:
65c8b108:	ff 25 dc 54 c9 65    	jmp    *0x65c954dc
65c8b10e:	90                   	nop
65c8b10f:	90                   	nop

65c8b110 <_rb_raise>:
65c8b110:	ff 25 d8 54 c9 65    	jmp    *0x65c954d8
65c8b116:	90                   	nop
65c8b117:	90                   	nop

65c8b118 <_rb_obj_setup>:
65c8b118:	ff 25 d4 54 c9 65    	jmp    *0x65c954d4
65c8b11e:	90                   	nop
65c8b11f:	90                   	nop

65c8b120 <_rb_obj_alloc>:
65c8b120:	ff 25 d0 54 c9 65    	jmp    *0x65c954d0
65c8b126:	90                   	nop
65c8b127:	90                   	nop

65c8b128 <_rb_node_init>:
65c8b128:	ff 25 cc 54 c9 65    	jmp    *0x65c954cc
65c8b12e:	90                   	nop
65c8b12f:	90                   	nop

65c8b130 <_rb_newobj>:
65c8b130:	ff 25 c8 54 c9 65    	jmp    *0x65c954c8
65c8b136:	90                   	nop
65c8b137:	90                   	nop

65c8b138 <_rb_ivar_set>:
65c8b138:	ff 25 c4 54 c9 65    	jmp    *0x65c954c4
65c8b13e:	90                   	nop
65c8b13f:	90                   	nop

65c8b140 <_rb_iseq_new>:
65c8b140:	ff 25 c0 54 c9 65    	jmp    *0x65c954c0
65c8b146:	90                   	nop
65c8b147:	90                   	nop

65c8b148 <_rb_iseq_eval>:
65c8b148:	ff 25 bc 54 c9 65    	jmp    *0x65c954bc
65c8b14e:	90                   	nop
65c8b14f:	90                   	nop

65c8b150 <_rb_intern3>:
65c8b150:	ff 25 b8 54 c9 65    	jmp    *0x65c954b8
65c8b156:	90                   	nop
65c8b157:	90                   	nop

65c8b158 <_rb_intern2>:
65c8b158:	ff 25 b4 54 c9 65    	jmp    *0x65c954b4
65c8b15e:	90                   	nop
65c8b15f:	90                   	nop

65c8b160 <_rb_intern>:
65c8b160:	ff 25 b0 54 c9 65    	jmp    *0x65c954b0
65c8b166:	90                   	nop
65c8b167:	90                   	nop

65c8b168 <_rb_imemo_new>:
65c8b168:	ff 25 ac 54 c9 65    	jmp    *0x65c954ac
65c8b16e:	90                   	nop
65c8b16f:	90                   	nop

65c8b170 <_rb_id2sym>:
65c8b170:	ff 25 a8 54 c9 65    	jmp    *0x65c954a8
65c8b176:	90                   	nop
65c8b177:	90                   	nop

65c8b178 <_rb_hash_new>:
65c8b178:	ff 25 a4 54 c9 65    	jmp    *0x65c954a4
65c8b17e:	90                   	nop
65c8b17f:	90                   	nop

65c8b180 <_rb_hash_aset>:
65c8b180:	ff 25 a0 54 c9 65    	jmp    *0x65c954a0
65c8b186:	90                   	nop
65c8b187:	90                   	nop

65c8b188 <_rb_hash_aref>:
65c8b188:	ff 25 9c 54 c9 65    	jmp    *0x65c9549c
65c8b18e:	90                   	nop
65c8b18f:	90                   	nop

65c8b190 <_rb_gc_writebarrier>:
65c8b190:	ff 25 98 54 c9 65    	jmp    *0x65c95498
65c8b196:	90                   	nop
65c8b197:	90                   	nop

65c8b198 <_rb_gc_register_address>:
65c8b198:	ff 25 94 54 c9 65    	jmp    *0x65c95494
65c8b19e:	90                   	nop
65c8b19f:	90                   	nop

65c8b1a0 <_rb_funcallv>:
65c8b1a0:	ff 25 90 54 c9 65    	jmp    *0x65c95490
65c8b1a6:	90                   	nop
65c8b1a7:	90                   	nop

65c8b1a8 <_rb_fstring_new>:
65c8b1a8:	ff 25 8c 54 c9 65    	jmp    *0x65c9548c
65c8b1ae:	90                   	nop
65c8b1af:	90                   	nop

65c8b1b0 <_rb_float_new_in_heap>:
65c8b1b0:	ff 25 88 54 c9 65    	jmp    *0x65c95488
65c8b1b6:	90                   	nop
65c8b1b7:	90                   	nop

65c8b1b8 <_rb_fatal>:
65c8b1b8:	ff 25 84 54 c9 65    	jmp    *0x65c95484
65c8b1be:	90                   	nop
65c8b1bf:	90                   	nop

65c8b1c0 <_rb_error_arity>:
65c8b1c0:	ff 25 80 54 c9 65    	jmp    *0x65c95480
65c8b1c6:	90                   	nop
65c8b1c7:	90                   	nop

65c8b1c8 <_rb_enc_str_new>:
65c8b1c8:	ff 25 7c 54 c9 65    	jmp    *0x65c9547c
65c8b1ce:	90                   	nop
65c8b1cf:	90                   	nop

65c8b1d0 <_rb_enc_reg_new>:
65c8b1d0:	ff 25 78 54 c9 65    	jmp    *0x65c95478
65c8b1d6:	90                   	nop
65c8b1d7:	90                   	nop

65c8b1d8 <_rb_enc_get_index>:
65c8b1d8:	ff 25 74 54 c9 65    	jmp    *0x65c95474
65c8b1de:	90                   	nop
65c8b1df:	90                   	nop

65c8b1e0 <_rb_enc_from_index>:
65c8b1e0:	ff 25 70 54 c9 65    	jmp    *0x65c95470
65c8b1e6:	90                   	nop
65c8b1e7:	90                   	nop

65c8b1e8 <_rb_enc_find_index>:
65c8b1e8:	ff 25 6c 54 c9 65    	jmp    *0x65c9546c
65c8b1ee:	90                   	nop
65c8b1ef:	90                   	nop

65c8b1f0 <_rb_define_module_function>:
65c8b1f0:	ff 25 64 54 c9 65    	jmp    *0x65c95464
65c8b1f6:	90                   	nop
65c8b1f7:	90                   	nop

65c8b1f8 <_rb_define_module>:
65c8b1f8:	ff 25 60 54 c9 65    	jmp    *0x65c95460
65c8b1fe:	90                   	nop
65c8b1ff:	90                   	nop

65c8b200 <_rb_define_global_function>:
65c8b200:	ff 25 5c 54 c9 65    	jmp    *0x65c9545c
65c8b206:	90                   	nop
65c8b207:	90                   	nop

65c8b208 <_rb_define_class>:
65c8b208:	ff 25 58 54 c9 65    	jmp    *0x65c95458
65c8b20e:	90                   	nop
65c8b20f:	90                   	nop

65c8b210 <_rb_debug_rstring_null_ptr>:
65c8b210:	ff 25 54 54 c9 65    	jmp    *0x65c95454
65c8b216:	90                   	nop
65c8b217:	90                   	nop

65c8b218 <_rb_current_realfilepath>:
65c8b218:	ff 25 50 54 c9 65    	jmp    *0x65c95450
65c8b21e:	90                   	nop
65c8b21f:	90                   	nop

65c8b220 <_rb_const_get>:
65c8b220:	ff 25 4c 54 c9 65    	jmp    *0x65c9544c
65c8b226:	90                   	nop
65c8b227:	90                   	nop

65c8b228 <_rb_const_defined>:
65c8b228:	ff 25 48 54 c9 65    	jmp    *0x65c95448
65c8b22e:	90                   	nop
65c8b22f:	90                   	nop

65c8b230 <_rb_complex_new>:
65c8b230:	ff 25 44 54 c9 65    	jmp    *0x65c95444
65c8b236:	90                   	nop
65c8b237:	90                   	nop

65c8b238 <_rb_ast_newnode>:
65c8b238:	ff 25 38 54 c9 65    	jmp    *0x65c95438
65c8b23e:	90                   	nop
65c8b23f:	90                   	nop

65c8b240 <_rb_ast_new_local_table>:
65c8b240:	ff 25 34 54 c9 65    	jmp    *0x65c95434
65c8b246:	90                   	nop
65c8b247:	90                   	nop

65c8b248 <_rb_ast_new>:
65c8b248:	ff 25 30 54 c9 65    	jmp    *0x65c95430
65c8b24e:	90                   	nop
65c8b24f:	90                   	nop

65c8b250 <_rb_ast_mark>:
65c8b250:	ff 25 2c 54 c9 65    	jmp    *0x65c9542c
65c8b256:	90                   	nop
65c8b257:	90                   	nop

65c8b258 <_rb_ast_dispose>:
65c8b258:	ff 25 28 54 c9 65    	jmp    *0x65c95428
65c8b25e:	90                   	nop
65c8b25f:	90                   	nop

65c8b260 <_rb_ast_add_mark_object>:
65c8b260:	ff 25 24 54 c9 65    	jmp    *0x65c95424
65c8b266:	90                   	nop
65c8b267:	90                   	nop

65c8b268 <_rb_ary_push>:
65c8b268:	ff 25 20 54 c9 65    	jmp    *0x65c95420
65c8b26e:	90                   	nop
65c8b26f:	90                   	nop

65c8b270 <_rb_ary_new_capa>:
65c8b270:	ff 25 1c 54 c9 65    	jmp    *0x65c9541c
65c8b276:	90                   	nop
65c8b277:	90                   	nop
65c8b278:	66 90                	xchg   %ax,%ax
65c8b27a:	66 90                	xchg   %ax,%ax
65c8b27c:	66 90                	xchg   %ax,%ax
65c8b27e:	66 90                	xchg   %ax,%ax

65c8b280 <_mingw_onexit>:
65c8b280:	53                   	push   %ebx
65c8b281:	83 ec 28             	sub    $0x28,%esp
65c8b284:	a1 50 36 c9 65       	mov    0x65c93650,%eax
65c8b289:	89 04 24             	mov    %eax,(%esp)
65c8b28c:	e8 8f 03 00 00       	call   65c8b620 <__decode_pointer>
65c8b291:	83 f8 ff             	cmp    $0xffffffff,%eax
65c8b294:	89 44 24 18          	mov    %eax,0x18(%esp)
65c8b298:	0f 84 82 00 00 00    	je     65c8b320 <_mingw_onexit+0xa0>
65c8b29e:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
65c8b2a5:	e8 d6 0f 00 00       	call   65c8c280 <__lock>
65c8b2aa:	a1 50 36 c9 65       	mov    0x65c93650,%eax
65c8b2af:	89 04 24             	mov    %eax,(%esp)
65c8b2b2:	e8 69 03 00 00       	call   65c8b620 <__decode_pointer>
65c8b2b7:	89 44 24 18          	mov    %eax,0x18(%esp)
65c8b2bb:	a1 4c 36 c9 65       	mov    0x65c9364c,%eax
65c8b2c0:	89 04 24             	mov    %eax,(%esp)
65c8b2c3:	e8 58 03 00 00       	call   65c8b620 <__decode_pointer>
65c8b2c8:	89 44 24 1c          	mov    %eax,0x1c(%esp)
65c8b2cc:	8d 44 24 1c          	lea    0x1c(%esp),%eax
65c8b2d0:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8b2d4:	8d 44 24 18          	lea    0x18(%esp),%eax
65c8b2d8:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8b2dc:	8b 44 24 30          	mov    0x30(%esp),%eax
65c8b2e0:	89 04 24             	mov    %eax,(%esp)
65c8b2e3:	e8 b8 0f 00 00       	call   65c8c2a0 <___dllonexit>
65c8b2e8:	89 c3                	mov    %eax,%ebx
65c8b2ea:	8b 44 24 18          	mov    0x18(%esp),%eax
65c8b2ee:	89 04 24             	mov    %eax,(%esp)
65c8b2f1:	e8 3a 03 00 00       	call   65c8b630 <__encode_pointer>
65c8b2f6:	a3 50 36 c9 65       	mov    %eax,0x65c93650
65c8b2fb:	8b 44 24 1c          	mov    0x1c(%esp),%eax
65c8b2ff:	89 04 24             	mov    %eax,(%esp)
65c8b302:	e8 29 03 00 00       	call   65c8b630 <__encode_pointer>
65c8b307:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
65c8b30e:	a3 4c 36 c9 65       	mov    %eax,0x65c9364c
65c8b313:	e8 60 0f 00 00       	call   65c8c278 <__unlock>
65c8b318:	83 c4 28             	add    $0x28,%esp
65c8b31b:	89 d8                	mov    %ebx,%eax
65c8b31d:	5b                   	pop    %ebx
65c8b31e:	c3                   	ret
65c8b31f:	90                   	nop
65c8b320:	8b 44 24 30          	mov    0x30(%esp),%eax
65c8b324:	89 04 24             	mov    %eax,(%esp)
65c8b327:	ff 15 60 53 c9 65    	call   *0x65c95360
65c8b32d:	83 c4 28             	add    $0x28,%esp
65c8b330:	89 c3                	mov    %eax,%ebx
65c8b332:	89 d8                	mov    %ebx,%eax
65c8b334:	5b                   	pop    %ebx
65c8b335:	c3                   	ret
65c8b336:	8d 76 00             	lea    0x0(%esi),%esi
65c8b339:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c8b340 <_atexit>:
65c8b340:	83 ec 1c             	sub    $0x1c,%esp
65c8b343:	8b 44 24 20          	mov    0x20(%esp),%eax
65c8b347:	89 04 24             	mov    %eax,(%esp)
65c8b34a:	e8 31 ff ff ff       	call   65c8b280 <_mingw_onexit>
65c8b34f:	85 c0                	test   %eax,%eax
65c8b351:	0f 94 c0             	sete   %al
65c8b354:	83 c4 1c             	add    $0x1c,%esp
65c8b357:	0f b6 c0             	movzbl %al,%eax
65c8b35a:	f7 d8                	neg    %eax
65c8b35c:	c3                   	ret
65c8b35d:	90                   	nop
65c8b35e:	90                   	nop
65c8b35f:	90                   	nop

65c8b360 <___do_global_dtors>:
65c8b360:	a1 24 d1 c8 65       	mov    0x65c8d124,%eax
65c8b365:	8b 00                	mov    (%eax),%eax
65c8b367:	85 c0                	test   %eax,%eax
65c8b369:	74 1f                	je     65c8b38a <___do_global_dtors+0x2a>
65c8b36b:	83 ec 0c             	sub    $0xc,%esp
65c8b36e:	66 90                	xchg   %ax,%ax
65c8b370:	ff d0                	call   *%eax
65c8b372:	a1 24 d1 c8 65       	mov    0x65c8d124,%eax
65c8b377:	8d 50 04             	lea    0x4(%eax),%edx
65c8b37a:	8b 40 04             	mov    0x4(%eax),%eax
65c8b37d:	89 15 24 d1 c8 65    	mov    %edx,0x65c8d124
65c8b383:	85 c0                	test   %eax,%eax
65c8b385:	75 e9                	jne    65c8b370 <___do_global_dtors+0x10>
65c8b387:	83 c4 0c             	add    $0xc,%esp
65c8b38a:	f3 c3                	repz ret
65c8b38c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c8b390 <___do_global_ctors>:
65c8b390:	53                   	push   %ebx
65c8b391:	83 ec 18             	sub    $0x18,%esp
65c8b394:	8b 1d c0 c2 c8 65    	mov    0x65c8c2c0,%ebx
65c8b39a:	83 fb ff             	cmp    $0xffffffff,%ebx
65c8b39d:	74 21                	je     65c8b3c0 <___do_global_ctors+0x30>
65c8b39f:	85 db                	test   %ebx,%ebx
65c8b3a1:	74 0c                	je     65c8b3af <___do_global_ctors+0x1f>
65c8b3a3:	ff 14 9d c0 c2 c8 65 	call   *0x65c8c2c0(,%ebx,4)
65c8b3aa:	83 eb 01             	sub    $0x1,%ebx
65c8b3ad:	75 f4                	jne    65c8b3a3 <___do_global_ctors+0x13>
65c8b3af:	c7 04 24 60 b3 c8 65 	movl   $0x65c8b360,(%esp)
65c8b3b6:	e8 85 ff ff ff       	call   65c8b340 <_atexit>
65c8b3bb:	83 c4 18             	add    $0x18,%esp
65c8b3be:	5b                   	pop    %ebx
65c8b3bf:	c3                   	ret
65c8b3c0:	31 db                	xor    %ebx,%ebx
65c8b3c2:	eb 02                	jmp    65c8b3c6 <___do_global_ctors+0x36>
65c8b3c4:	89 c3                	mov    %eax,%ebx
65c8b3c6:	8d 43 01             	lea    0x1(%ebx),%eax
65c8b3c9:	8b 14 85 c0 c2 c8 65 	mov    0x65c8c2c0(,%eax,4),%edx
65c8b3d0:	85 d2                	test   %edx,%edx
65c8b3d2:	75 f0                	jne    65c8b3c4 <___do_global_ctors+0x34>
65c8b3d4:	eb c9                	jmp    65c8b39f <___do_global_ctors+0xf>
65c8b3d6:	8d 76 00             	lea    0x0(%esi),%esi
65c8b3d9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c8b3e0 <___main>:
65c8b3e0:	a1 ec 30 c9 65       	mov    0x65c930ec,%eax
65c8b3e5:	85 c0                	test   %eax,%eax
65c8b3e7:	74 07                	je     65c8b3f0 <___main+0x10>
65c8b3e9:	f3 c3                	repz ret
65c8b3eb:	90                   	nop
65c8b3ec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c8b3f0:	c7 05 ec 30 c9 65 01 	movl   $0x1,0x65c930ec
65c8b3f7:	00 00 00 
65c8b3fa:	eb 94                	jmp    65c8b390 <___do_global_ctors>
65c8b3fc:	90                   	nop
65c8b3fd:	90                   	nop
65c8b3fe:	90                   	nop
65c8b3ff:	90                   	nop

65c8b400 <___security_init_cookie>:
65c8b400:	55                   	push   %ebp
65c8b401:	57                   	push   %edi
65c8b402:	56                   	push   %esi
65c8b403:	53                   	push   %ebx
65c8b404:	83 ec 2c             	sub    $0x2c,%esp
65c8b407:	a1 34 d1 c8 65       	mov    0x65c8d134,%eax
65c8b40c:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
65c8b413:	00 
65c8b414:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
65c8b41b:	00 
65c8b41c:	3d 4e e6 40 bb       	cmp    $0xbb40e64e,%eax
65c8b421:	74 0f                	je     65c8b432 <___security_init_cookie+0x32>
65c8b423:	f7 d0                	not    %eax
65c8b425:	a3 38 d1 c8 65       	mov    %eax,0x65c8d138
65c8b42a:	83 c4 2c             	add    $0x2c,%esp
65c8b42d:	5b                   	pop    %ebx
65c8b42e:	5e                   	pop    %esi
65c8b42f:	5f                   	pop    %edi
65c8b430:	5d                   	pop    %ebp
65c8b431:	c3                   	ret
65c8b432:	8d 44 24 10          	lea    0x10(%esp),%eax
65c8b436:	89 04 24             	mov    %eax,(%esp)
65c8b439:	ff 15 0c 53 c9 65    	call   *0x65c9530c
65c8b43f:	83 ec 04             	sub    $0x4,%esp
65c8b442:	8b 5c 24 10          	mov    0x10(%esp),%ebx
65c8b446:	33 5c 24 14          	xor    0x14(%esp),%ebx
65c8b44a:	ff 15 f8 52 c9 65    	call   *0x65c952f8
65c8b450:	89 c5                	mov    %eax,%ebp
65c8b452:	ff 15 fc 52 c9 65    	call   *0x65c952fc
65c8b458:	89 c7                	mov    %eax,%edi
65c8b45a:	ff 15 10 53 c9 65    	call   *0x65c95310
65c8b460:	89 c6                	mov    %eax,%esi
65c8b462:	8d 44 24 18          	lea    0x18(%esp),%eax
65c8b466:	89 04 24             	mov    %eax,(%esp)
65c8b469:	ff 15 24 53 c9 65    	call   *0x65c95324
65c8b46f:	83 ec 04             	sub    $0x4,%esp
65c8b472:	8b 44 24 18          	mov    0x18(%esp),%eax
65c8b476:	31 d8                	xor    %ebx,%eax
65c8b478:	33 44 24 1c          	xor    0x1c(%esp),%eax
65c8b47c:	31 e8                	xor    %ebp,%eax
65c8b47e:	31 f8                	xor    %edi,%eax
65c8b480:	31 f0                	xor    %esi,%eax
65c8b482:	3d 4e e6 40 bb       	cmp    $0xbb40e64e,%eax
65c8b487:	74 17                	je     65c8b4a0 <___security_init_cookie+0xa0>
65c8b489:	89 c2                	mov    %eax,%edx
65c8b48b:	f7 d2                	not    %edx
65c8b48d:	a3 34 d1 c8 65       	mov    %eax,0x65c8d134
65c8b492:	89 15 38 d1 c8 65    	mov    %edx,0x65c8d138
65c8b498:	83 c4 2c             	add    $0x2c,%esp
65c8b49b:	5b                   	pop    %ebx
65c8b49c:	5e                   	pop    %esi
65c8b49d:	5f                   	pop    %edi
65c8b49e:	5d                   	pop    %ebp
65c8b49f:	c3                   	ret
65c8b4a0:	ba b0 19 bf 44       	mov    $0x44bf19b0,%edx
65c8b4a5:	b8 4f e6 40 bb       	mov    $0xbb40e64f,%eax
65c8b4aa:	eb e1                	jmp    65c8b48d <___security_init_cookie+0x8d>
65c8b4ac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c8b4b0 <___report_gsfailure>:
65c8b4b0:	55                   	push   %ebp
65c8b4b1:	89 e5                	mov    %esp,%ebp
65c8b4b3:	83 ec 28             	sub    $0x28,%esp
65c8b4b6:	c7 05 e0 33 c9 65 09 	movl   $0xc0000409,0x65c933e0
65c8b4bd:	04 00 c0 
65c8b4c0:	8b 45 04             	mov    0x4(%ebp),%eax
65c8b4c3:	8d 55 04             	lea    0x4(%ebp),%edx
65c8b4c6:	c7 05 e4 33 c9 65 01 	movl   $0x1,0x65c933e4
65c8b4cd:	00 00 00 
65c8b4d0:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
65c8b4d7:	89 15 c4 31 c9 65    	mov    %edx,0x65c931c4
65c8b4dd:	a3 b8 31 c9 65       	mov    %eax,0x65c931b8
65c8b4e2:	a3 ec 33 c9 65       	mov    %eax,0x65c933ec
65c8b4e7:	8b 45 08             	mov    0x8(%ebp),%eax
65c8b4ea:	a3 ac 31 c9 65       	mov    %eax,0x65c931ac
65c8b4ef:	a1 34 d1 c8 65       	mov    0x65c8d134,%eax
65c8b4f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
65c8b4f7:	a1 38 d1 c8 65       	mov    0x65c8d138,%eax
65c8b4fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
65c8b4ff:	ff 15 2c 53 c9 65    	call   *0x65c9532c
65c8b505:	83 ec 04             	sub    $0x4,%esp
65c8b508:	c7 04 24 48 06 c9 65 	movl   $0x65c90648,(%esp)
65c8b50f:	ff 15 38 53 c9 65    	call   *0x65c95338
65c8b515:	83 ec 04             	sub    $0x4,%esp
65c8b518:	ff 15 f4 52 c9 65    	call   *0x65c952f4
65c8b51e:	c7 44 24 04 09 04 00 	movl   $0xc0000409,0x4(%esp)
65c8b525:	c0 
65c8b526:	89 04 24             	mov    %eax,(%esp)
65c8b529:	ff 15 30 53 c9 65    	call   *0x65c95330
65c8b52f:	83 ec 08             	sub    $0x8,%esp
65c8b532:	e8 31 0d 00 00       	call   65c8c268 <_abort>
65c8b537:	90                   	nop
65c8b538:	90                   	nop
65c8b539:	90                   	nop
65c8b53a:	90                   	nop
65c8b53b:	90                   	nop
65c8b53c:	90                   	nop
65c8b53d:	90                   	nop
65c8b53e:	90                   	nop
65c8b53f:	90                   	nop
65c8b540:	83 ec 1c             	sub    $0x1c,%esp
65c8b543:	8b 44 24 24          	mov    0x24(%esp),%eax
65c8b547:	83 f8 03             	cmp    $0x3,%eax
65c8b54a:	74 14                	je     65c8b560 <___report_gsfailure+0xb0>
65c8b54c:	85 c0                	test   %eax,%eax
65c8b54e:	74 10                	je     65c8b560 <___report_gsfailure+0xb0>
65c8b550:	b8 01 00 00 00       	mov    $0x1,%eax
65c8b555:	83 c4 1c             	add    $0x1c,%esp
65c8b558:	c2 0c 00             	ret    $0xc
65c8b55b:	90                   	nop
65c8b55c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c8b560:	8b 54 24 28          	mov    0x28(%esp),%edx
65c8b564:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8b568:	8b 44 24 20          	mov    0x20(%esp),%eax
65c8b56c:	89 54 24 08          	mov    %edx,0x8(%esp)
65c8b570:	89 04 24             	mov    %eax,(%esp)
65c8b573:	e8 d8 06 00 00       	call   65c8bc50 <___mingw_TLScallback>
65c8b578:	b8 01 00 00 00       	mov    $0x1,%eax
65c8b57d:	83 c4 1c             	add    $0x1c,%esp
65c8b580:	c2 0c 00             	ret    $0xc
65c8b583:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c8b589:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c8b590 <___dyn_tls_init@12>:
65c8b590:	56                   	push   %esi
65c8b591:	53                   	push   %ebx
65c8b592:	83 ec 14             	sub    $0x14,%esp
65c8b595:	83 3d 30 d1 c8 65 02 	cmpl   $0x2,0x65c8d130
65c8b59c:	8b 44 24 24          	mov    0x24(%esp),%eax
65c8b5a0:	74 0a                	je     65c8b5ac <___dyn_tls_init@12+0x1c>
65c8b5a2:	c7 05 30 d1 c8 65 02 	movl   $0x2,0x65c8d130
65c8b5a9:	00 00 00 
65c8b5ac:	83 f8 02             	cmp    $0x2,%eax
65c8b5af:	74 12                	je     65c8b5c3 <___dyn_tls_init@12+0x33>
65c8b5b1:	83 f8 01             	cmp    $0x1,%eax
65c8b5b4:	74 3a                	je     65c8b5f0 <___dyn_tls_init@12+0x60>
65c8b5b6:	83 c4 14             	add    $0x14,%esp
65c8b5b9:	b8 01 00 00 00       	mov    $0x1,%eax
65c8b5be:	5b                   	pop    %ebx
65c8b5bf:	5e                   	pop    %esi
65c8b5c0:	c2 0c 00             	ret    $0xc
65c8b5c3:	bb 28 70 c9 65       	mov    $0x65c97028,%ebx
65c8b5c8:	be 28 70 c9 65       	mov    $0x65c97028,%esi
65c8b5cd:	39 de                	cmp    %ebx,%esi
65c8b5cf:	74 e5                	je     65c8b5b6 <___dyn_tls_init@12+0x26>
65c8b5d1:	8b 03                	mov    (%ebx),%eax
65c8b5d3:	85 c0                	test   %eax,%eax
65c8b5d5:	74 02                	je     65c8b5d9 <___dyn_tls_init@12+0x49>
65c8b5d7:	ff d0                	call   *%eax
65c8b5d9:	83 c3 04             	add    $0x4,%ebx
65c8b5dc:	39 de                	cmp    %ebx,%esi
65c8b5de:	75 f1                	jne    65c8b5d1 <___dyn_tls_init@12+0x41>
65c8b5e0:	83 c4 14             	add    $0x14,%esp
65c8b5e3:	b8 01 00 00 00       	mov    $0x1,%eax
65c8b5e8:	5b                   	pop    %ebx
65c8b5e9:	5e                   	pop    %esi
65c8b5ea:	c2 0c 00             	ret    $0xc
65c8b5ed:	8d 76 00             	lea    0x0(%esi),%esi
65c8b5f0:	8b 44 24 28          	mov    0x28(%esp),%eax
65c8b5f4:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c8b5fb:	00 
65c8b5fc:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8b600:	8b 44 24 20          	mov    0x20(%esp),%eax
65c8b604:	89 04 24             	mov    %eax,(%esp)
65c8b607:	e8 44 06 00 00       	call   65c8bc50 <___mingw_TLScallback>
65c8b60c:	eb a8                	jmp    65c8b5b6 <___dyn_tls_init@12+0x26>
65c8b60e:	66 90                	xchg   %ax,%ax

65c8b610 <___tlregdtor>:
65c8b610:	31 c0                	xor    %eax,%eax
65c8b612:	c3                   	ret
65c8b613:	90                   	nop
65c8b614:	90                   	nop
65c8b615:	90                   	nop
65c8b616:	90                   	nop
65c8b617:	90                   	nop
65c8b618:	90                   	nop
65c8b619:	90                   	nop
65c8b61a:	90                   	nop
65c8b61b:	90                   	nop
65c8b61c:	90                   	nop
65c8b61d:	90                   	nop
65c8b61e:	90                   	nop
65c8b61f:	90                   	nop

65c8b620 <__decode_pointer>:
65c8b620:	8b 44 24 04          	mov    0x4(%esp),%eax
65c8b624:	c3                   	ret
65c8b625:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c8b629:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c8b630 <__encode_pointer>:
65c8b630:	8b 44 24 04          	mov    0x4(%esp),%eax
65c8b634:	c3                   	ret
65c8b635:	90                   	nop
65c8b636:	90                   	nop
65c8b637:	90                   	nop
65c8b638:	90                   	nop
65c8b639:	90                   	nop
65c8b63a:	90                   	nop
65c8b63b:	90                   	nop
65c8b63c:	90                   	nop
65c8b63d:	90                   	nop
65c8b63e:	90                   	nop
65c8b63f:	90                   	nop
65c8b640:	53                   	push   %ebx
65c8b641:	83 ec 18             	sub    $0x18,%esp
65c8b644:	a1 58 53 c9 65       	mov    0x65c95358,%eax
65c8b649:	c7 44 24 08 1b 00 00 	movl   $0x1b,0x8(%esp)
65c8b650:	00 
65c8b651:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
65c8b658:	00 
65c8b659:	8d 5c 24 24          	lea    0x24(%esp),%ebx
65c8b65d:	c7 04 24 54 06 c9 65 	movl   $0x65c90654,(%esp)
65c8b664:	83 c0 40             	add    $0x40,%eax
65c8b667:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c8b66b:	e8 d8 0b 00 00       	call   65c8c248 <_fwrite>
65c8b670:	8b 44 24 20          	mov    0x20(%esp),%eax
65c8b674:	89 5c 24 08          	mov    %ebx,0x8(%esp)
65c8b678:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8b67c:	a1 58 53 c9 65       	mov    0x65c95358,%eax
65c8b681:	83 c0 40             	add    $0x40,%eax
65c8b684:	89 04 24             	mov    %eax,(%esp)
65c8b687:	e8 34 0b 00 00       	call   65c8c1c0 <_vfprintf>
65c8b68c:	e8 d7 0b 00 00       	call   65c8c268 <_abort>
65c8b691:	eb 0d                	jmp    65c8b6a0 <__encode_pointer+0x70>
65c8b693:	90                   	nop
65c8b694:	90                   	nop
65c8b695:	90                   	nop
65c8b696:	90                   	nop
65c8b697:	90                   	nop
65c8b698:	90                   	nop
65c8b699:	90                   	nop
65c8b69a:	90                   	nop
65c8b69b:	90                   	nop
65c8b69c:	90                   	nop
65c8b69d:	90                   	nop
65c8b69e:	90                   	nop
65c8b69f:	90                   	nop
65c8b6a0:	57                   	push   %edi
65c8b6a1:	56                   	push   %esi
65c8b6a2:	53                   	push   %ebx
65c8b6a3:	83 ec 30             	sub    $0x30,%esp
65c8b6a6:	8b 35 58 34 c9 65    	mov    0x65c93458,%esi
65c8b6ac:	85 f6                	test   %esi,%esi
65c8b6ae:	0f 8e d9 00 00 00    	jle    65c8b78d <__encode_pointer+0x15d>
65c8b6b4:	8b 3d 5c 34 c9 65    	mov    0x65c9345c,%edi
65c8b6ba:	31 db                	xor    %ebx,%ebx
65c8b6bc:	8d 57 04             	lea    0x4(%edi),%edx
65c8b6bf:	90                   	nop
65c8b6c0:	8b 0a                	mov    (%edx),%ecx
65c8b6c2:	39 c1                	cmp    %eax,%ecx
65c8b6c4:	77 0e                	ja     65c8b6d4 <__encode_pointer+0xa4>
65c8b6c6:	8b 7a 04             	mov    0x4(%edx),%edi
65c8b6c9:	03 4f 08             	add    0x8(%edi),%ecx
65c8b6cc:	39 c8                	cmp    %ecx,%eax
65c8b6ce:	0f 82 b2 00 00 00    	jb     65c8b786 <__encode_pointer+0x156>
65c8b6d4:	83 c3 01             	add    $0x1,%ebx
65c8b6d7:	83 c2 0c             	add    $0xc,%edx
65c8b6da:	39 f3                	cmp    %esi,%ebx
65c8b6dc:	75 e2                	jne    65c8b6c0 <__encode_pointer+0x90>
65c8b6de:	89 04 24             	mov    %eax,(%esp)
65c8b6e1:	89 c6                	mov    %eax,%esi
65c8b6e3:	e8 58 07 00 00       	call   65c8be40 <___mingw_GetSectionForAddress>
65c8b6e8:	85 c0                	test   %eax,%eax
65c8b6ea:	89 c7                	mov    %eax,%edi
65c8b6ec:	0f 84 d8 00 00 00    	je     65c8b7ca <__encode_pointer+0x19a>
65c8b6f2:	8b 35 5c 34 c9 65    	mov    0x65c9345c,%esi
65c8b6f8:	8d 1c 5b             	lea    (%ebx,%ebx,2),%ebx
65c8b6fb:	c1 e3 02             	shl    $0x2,%ebx
65c8b6fe:	01 de                	add    %ebx,%esi
65c8b700:	89 46 08             	mov    %eax,0x8(%esi)
65c8b703:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
65c8b709:	e8 42 08 00 00       	call   65c8bf50 <__GetPEImageBase>
65c8b70e:	03 47 0c             	add    0xc(%edi),%eax
65c8b711:	89 46 04             	mov    %eax,0x4(%esi)
65c8b714:	8d 44 24 14          	lea    0x14(%esp),%eax
65c8b718:	c7 44 24 08 1c 00 00 	movl   $0x1c,0x8(%esp)
65c8b71f:	00 
65c8b720:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8b724:	a1 5c 34 c9 65       	mov    0x65c9345c,%eax
65c8b729:	8b 44 18 04          	mov    0x4(%eax,%ebx,1),%eax
65c8b72d:	89 04 24             	mov    %eax,(%esp)
65c8b730:	ff 15 40 53 c9 65    	call   *0x65c95340
65c8b736:	83 ec 0c             	sub    $0xc,%esp
65c8b739:	85 c0                	test   %eax,%eax
65c8b73b:	74 6d                	je     65c8b7aa <__encode_pointer+0x17a>
65c8b73d:	8b 44 24 28          	mov    0x28(%esp),%eax
65c8b741:	8d 50 fc             	lea    -0x4(%eax),%edx
65c8b744:	83 e2 fb             	and    $0xfffffffb,%edx
65c8b747:	74 36                	je     65c8b77f <__encode_pointer+0x14f>
65c8b749:	83 e8 40             	sub    $0x40,%eax
65c8b74c:	83 e0 bf             	and    $0xffffffbf,%eax
65c8b74f:	74 2e                	je     65c8b77f <__encode_pointer+0x14f>
65c8b751:	8b 44 24 20          	mov    0x20(%esp),%eax
65c8b755:	03 1d 5c 34 c9 65    	add    0x65c9345c,%ebx
65c8b75b:	c7 44 24 08 40 00 00 	movl   $0x40,0x8(%esp)
65c8b762:	00 
65c8b763:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8b767:	8b 44 24 14          	mov    0x14(%esp),%eax
65c8b76b:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
65c8b76f:	89 04 24             	mov    %eax,(%esp)
65c8b772:	ff 15 3c 53 c9 65    	call   *0x65c9533c
65c8b778:	83 ec 10             	sub    $0x10,%esp
65c8b77b:	85 c0                	test   %eax,%eax
65c8b77d:	74 15                	je     65c8b794 <__encode_pointer+0x164>
65c8b77f:	83 05 58 34 c9 65 01 	addl   $0x1,0x65c93458
65c8b786:	83 c4 30             	add    $0x30,%esp
65c8b789:	5b                   	pop    %ebx
65c8b78a:	5e                   	pop    %esi
65c8b78b:	5f                   	pop    %edi
65c8b78c:	c3                   	ret
65c8b78d:	31 db                	xor    %ebx,%ebx
65c8b78f:	e9 4a ff ff ff       	jmp    65c8b6de <__encode_pointer+0xae>
65c8b794:	ff 15 00 53 c9 65    	call   *0x65c95300
65c8b79a:	c7 04 24 c4 06 c9 65 	movl   $0x65c906c4,(%esp)
65c8b7a1:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8b7a5:	e8 96 fe ff ff       	call   65c8b640 <__encode_pointer+0x10>
65c8b7aa:	a1 5c 34 c9 65       	mov    0x65c9345c,%eax
65c8b7af:	8b 44 18 04          	mov    0x4(%eax,%ebx,1),%eax
65c8b7b3:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8b7b7:	8b 47 08             	mov    0x8(%edi),%eax
65c8b7ba:	c7 04 24 90 06 c9 65 	movl   $0x65c90690,(%esp)
65c8b7c1:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8b7c5:	e8 76 fe ff ff       	call   65c8b640 <__encode_pointer+0x10>
65c8b7ca:	89 74 24 04          	mov    %esi,0x4(%esp)
65c8b7ce:	c7 04 24 70 06 c9 65 	movl   $0x65c90670,(%esp)
65c8b7d5:	e8 66 fe ff ff       	call   65c8b640 <__encode_pointer+0x10>
65c8b7da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

65c8b7e0 <__pei386_runtime_relocator>:
65c8b7e0:	55                   	push   %ebp
65c8b7e1:	89 e5                	mov    %esp,%ebp
65c8b7e3:	57                   	push   %edi
65c8b7e4:	56                   	push   %esi
65c8b7e5:	53                   	push   %ebx
65c8b7e6:	83 ec 4c             	sub    $0x4c,%esp
65c8b7e9:	8b 1d 54 34 c9 65    	mov    0x65c93454,%ebx
65c8b7ef:	85 db                	test   %ebx,%ebx
65c8b7f1:	74 0d                	je     65c8b800 <__pei386_runtime_relocator+0x20>
65c8b7f3:	8d 65 f4             	lea    -0xc(%ebp),%esp
65c8b7f6:	5b                   	pop    %ebx
65c8b7f7:	5e                   	pop    %esi
65c8b7f8:	5f                   	pop    %edi
65c8b7f9:	5d                   	pop    %ebp
65c8b7fa:	c3                   	ret
65c8b7fb:	90                   	nop
65c8b7fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c8b800:	c7 05 54 34 c9 65 01 	movl   $0x1,0x65c93454
65c8b807:	00 00 00 
65c8b80a:	e8 a1 06 00 00       	call   65c8beb0 <___mingw_GetSectionCount>
65c8b80f:	8d 04 40             	lea    (%eax,%eax,2),%eax
65c8b812:	8d 04 85 1e 00 00 00 	lea    0x1e(,%eax,4),%eax
65c8b819:	c1 e8 04             	shr    $0x4,%eax
65c8b81c:	c1 e0 04             	shl    $0x4,%eax
65c8b81f:	e8 ac 08 00 00       	call   65c8c0d0 <___chkstk_ms>
65c8b824:	c7 05 58 34 c9 65 00 	movl   $0x0,0x65c93458
65c8b82b:	00 00 00 
65c8b82e:	29 c4                	sub    %eax,%esp
65c8b830:	8d 44 24 1f          	lea    0x1f(%esp),%eax
65c8b834:	83 e0 f0             	and    $0xfffffff0,%eax
65c8b837:	a3 5c 34 c9 65       	mov    %eax,0x65c9345c
65c8b83c:	b8 d4 0d c9 65       	mov    $0x65c90dd4,%eax
65c8b841:	2d d4 0d c9 65       	sub    $0x65c90dd4,%eax
65c8b846:	83 f8 07             	cmp    $0x7,%eax
65c8b849:	7e a8                	jle    65c8b7f3 <__pei386_runtime_relocator+0x13>
65c8b84b:	83 f8 0b             	cmp    $0xb,%eax
65c8b84e:	0f 8e 6c 01 00 00    	jle    65c8b9c0 <__pei386_runtime_relocator+0x1e0>
65c8b854:	a1 d4 0d c9 65       	mov    0x65c90dd4,%eax
65c8b859:	85 c0                	test   %eax,%eax
65c8b85b:	0f 85 87 00 00 00    	jne    65c8b8e8 <__pei386_runtime_relocator+0x108>
65c8b861:	a1 d8 0d c9 65       	mov    0x65c90dd8,%eax
65c8b866:	85 c0                	test   %eax,%eax
65c8b868:	75 7e                	jne    65c8b8e8 <__pei386_runtime_relocator+0x108>
65c8b86a:	a1 dc 0d c9 65       	mov    0x65c90ddc,%eax
65c8b86f:	be e0 0d c9 65       	mov    $0x65c90de0,%esi
65c8b874:	85 c0                	test   %eax,%eax
65c8b876:	0f 84 49 01 00 00    	je     65c8b9c5 <__pei386_runtime_relocator+0x1e5>
65c8b87c:	be d4 0d c9 65       	mov    $0x65c90dd4,%esi
65c8b881:	8b 46 08             	mov    0x8(%esi),%eax
65c8b884:	83 f8 01             	cmp    $0x1,%eax
65c8b887:	0f 85 06 02 00 00    	jne    65c8ba93 <__pei386_runtime_relocator+0x2b3>
65c8b88d:	83 c6 0c             	add    $0xc,%esi
65c8b890:	81 fe d4 0d c9 65    	cmp    $0x65c90dd4,%esi
65c8b896:	0f 83 57 ff ff ff    	jae    65c8b7f3 <__pei386_runtime_relocator+0x13>
65c8b89c:	89 5d c0             	mov    %ebx,-0x40(%ebp)
65c8b89f:	8b 06                	mov    (%esi),%eax
65c8b8a1:	0f b6 56 08          	movzbl 0x8(%esi),%edx
65c8b8a5:	8b 7e 04             	mov    0x4(%esi),%edi
65c8b8a8:	8d 88 00 00 c8 65    	lea    0x65c80000(%eax),%ecx
65c8b8ae:	8b 80 00 00 c8 65    	mov    0x65c80000(%eax),%eax
65c8b8b4:	83 fa 10             	cmp    $0x10,%edx
65c8b8b7:	8d 9f 00 00 c8 65    	lea    0x65c80000(%edi),%ebx
65c8b8bd:	89 45 c4             	mov    %eax,-0x3c(%ebp)
65c8b8c0:	0f 84 19 01 00 00    	je     65c8b9df <__pei386_runtime_relocator+0x1ff>
65c8b8c6:	83 fa 20             	cmp    $0x20,%edx
65c8b8c9:	0f 84 88 01 00 00    	je     65c8ba57 <__pei386_runtime_relocator+0x277>
65c8b8cf:	83 fa 08             	cmp    $0x8,%edx
65c8b8d2:	0f 84 58 01 00 00    	je     65c8ba30 <__pei386_runtime_relocator+0x250>
65c8b8d8:	89 54 24 04          	mov    %edx,0x4(%esp)
65c8b8dc:	c7 04 24 20 07 c9 65 	movl   $0x65c90720,(%esp)
65c8b8e3:	e8 58 fd ff ff       	call   65c8b640 <__encode_pointer+0x10>
65c8b8e8:	be d4 0d c9 65       	mov    $0x65c90dd4,%esi
65c8b8ed:	81 fe d4 0d c9 65    	cmp    $0x65c90dd4,%esi
65c8b8f3:	0f 83 fa fe ff ff    	jae    65c8b7f3 <__pei386_runtime_relocator+0x13>
65c8b8f9:	89 5d c4             	mov    %ebx,-0x3c(%ebp)
65c8b8fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c8b900:	8b 7e 04             	mov    0x4(%esi),%edi
65c8b903:	8b 16                	mov    (%esi),%edx
65c8b905:	83 c6 08             	add    $0x8,%esi
65c8b908:	03 97 00 00 c8 65    	add    0x65c80000(%edi),%edx
65c8b90e:	8d 87 00 00 c8 65    	lea    0x65c80000(%edi),%eax
65c8b914:	89 d3                	mov    %edx,%ebx
65c8b916:	e8 85 fd ff ff       	call   65c8b6a0 <__encode_pointer+0x70>
65c8b91b:	81 fe d4 0d c9 65    	cmp    $0x65c90dd4,%esi
65c8b921:	89 9f 00 00 c8 65    	mov    %ebx,0x65c80000(%edi)
65c8b927:	72 d7                	jb     65c8b900 <__pei386_runtime_relocator+0x120>
65c8b929:	8b 5d c4             	mov    -0x3c(%ebp),%ebx
65c8b92c:	a1 58 34 c9 65       	mov    0x65c93458,%eax
65c8b931:	85 c0                	test   %eax,%eax
65c8b933:	7f 1a                	jg     65c8b94f <__pei386_runtime_relocator+0x16f>
65c8b935:	e9 b9 fe ff ff       	jmp    65c8b7f3 <__pei386_runtime_relocator+0x13>
65c8b93a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c8b940:	83 c3 01             	add    $0x1,%ebx
65c8b943:	3b 1d 58 34 c9 65    	cmp    0x65c93458,%ebx
65c8b949:	0f 8d a4 fe ff ff    	jge    65c8b7f3 <__pei386_runtime_relocator+0x13>
65c8b94f:	8d 3c 5b             	lea    (%ebx,%ebx,2),%edi
65c8b952:	a1 5c 34 c9 65       	mov    0x65c9345c,%eax
65c8b957:	8d 34 bd 00 00 00 00 	lea    0x0(,%edi,4),%esi
65c8b95e:	01 f0                	add    %esi,%eax
65c8b960:	8b 10                	mov    (%eax),%edx
65c8b962:	85 d2                	test   %edx,%edx
65c8b964:	74 da                	je     65c8b940 <__pei386_runtime_relocator+0x160>
65c8b966:	8d 4d cc             	lea    -0x34(%ebp),%ecx
65c8b969:	c7 44 24 08 1c 00 00 	movl   $0x1c,0x8(%esp)
65c8b970:	00 
65c8b971:	89 4c 24 04          	mov    %ecx,0x4(%esp)
65c8b975:	8b 40 04             	mov    0x4(%eax),%eax
65c8b978:	89 04 24             	mov    %eax,(%esp)
65c8b97b:	ff 15 40 53 c9 65    	call   *0x65c95340
65c8b981:	83 ec 0c             	sub    $0xc,%esp
65c8b984:	85 c0                	test   %eax,%eax
65c8b986:	0f 84 e2 00 00 00    	je     65c8ba6e <__pei386_runtime_relocator+0x28e>
65c8b98c:	8d 45 c8             	lea    -0x38(%ebp),%eax
65c8b98f:	89 44 24 0c          	mov    %eax,0xc(%esp)
65c8b993:	a1 5c 34 c9 65       	mov    0x65c9345c,%eax
65c8b998:	8b 04 b8             	mov    (%eax,%edi,4),%eax
65c8b99b:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8b99f:	8b 45 d8             	mov    -0x28(%ebp),%eax
65c8b9a2:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8b9a6:	8b 45 cc             	mov    -0x34(%ebp),%eax
65c8b9a9:	89 04 24             	mov    %eax,(%esp)
65c8b9ac:	ff 15 3c 53 c9 65    	call   *0x65c9533c
65c8b9b2:	83 ec 10             	sub    $0x10,%esp
65c8b9b5:	eb 89                	jmp    65c8b940 <__pei386_runtime_relocator+0x160>
65c8b9b7:	89 f6                	mov    %esi,%esi
65c8b9b9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8b9c0:	be d4 0d c9 65       	mov    $0x65c90dd4,%esi
65c8b9c5:	8b 3e                	mov    (%esi),%edi
65c8b9c7:	85 ff                	test   %edi,%edi
65c8b9c9:	0f 85 1e ff ff ff    	jne    65c8b8ed <__pei386_runtime_relocator+0x10d>
65c8b9cf:	8b 4e 04             	mov    0x4(%esi),%ecx
65c8b9d2:	85 c9                	test   %ecx,%ecx
65c8b9d4:	0f 84 a7 fe ff ff    	je     65c8b881 <__pei386_runtime_relocator+0xa1>
65c8b9da:	e9 0e ff ff ff       	jmp    65c8b8ed <__pei386_runtime_relocator+0x10d>
65c8b9df:	0f b7 97 00 00 c8 65 	movzwl 0x65c80000(%edi),%edx
65c8b9e6:	89 d0                	mov    %edx,%eax
65c8b9e8:	0d 00 00 ff ff       	or     $0xffff0000,%eax
65c8b9ed:	66 83 bf 00 00 c8 65 	cmpw   $0x0,0x65c80000(%edi)
65c8b9f4:	00 
65c8b9f5:	0f 48 d0             	cmovs  %eax,%edx
65c8b9f8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
65c8b9fb:	29 ca                	sub    %ecx,%edx
65c8b9fd:	01 d0                	add    %edx,%eax
65c8b9ff:	89 45 cc             	mov    %eax,-0x34(%ebp)
65c8ba02:	89 d8                	mov    %ebx,%eax
65c8ba04:	e8 97 fc ff ff       	call   65c8b6a0 <__encode_pointer+0x70>
65c8ba09:	0f b7 45 cc          	movzwl -0x34(%ebp),%eax
65c8ba0d:	66 89 87 00 00 c8 65 	mov    %ax,0x65c80000(%edi)
65c8ba14:	83 c6 0c             	add    $0xc,%esi
65c8ba17:	81 fe d4 0d c9 65    	cmp    $0x65c90dd4,%esi
65c8ba1d:	0f 82 7c fe ff ff    	jb     65c8b89f <__pei386_runtime_relocator+0xbf>
65c8ba23:	8b 5d c0             	mov    -0x40(%ebp),%ebx
65c8ba26:	a1 58 34 c9 65       	mov    0x65c93458,%eax
65c8ba2b:	e9 01 ff ff ff       	jmp    65c8b931 <__pei386_runtime_relocator+0x151>
65c8ba30:	0f b6 13             	movzbl (%ebx),%edx
65c8ba33:	89 d7                	mov    %edx,%edi
65c8ba35:	81 cf 00 ff ff ff    	or     $0xffffff00,%edi
65c8ba3b:	80 3b 00             	cmpb   $0x0,(%ebx)
65c8ba3e:	0f 48 d7             	cmovs  %edi,%edx
65c8ba41:	29 ca                	sub    %ecx,%edx
65c8ba43:	01 d0                	add    %edx,%eax
65c8ba45:	89 45 cc             	mov    %eax,-0x34(%ebp)
65c8ba48:	89 d8                	mov    %ebx,%eax
65c8ba4a:	e8 51 fc ff ff       	call   65c8b6a0 <__encode_pointer+0x70>
65c8ba4f:	0f b6 45 cc          	movzbl -0x34(%ebp),%eax
65c8ba53:	88 03                	mov    %al,(%ebx)
65c8ba55:	eb bd                	jmp    65c8ba14 <__pei386_runtime_relocator+0x234>
65c8ba57:	8b 45 c4             	mov    -0x3c(%ebp),%eax
65c8ba5a:	29 c8                	sub    %ecx,%eax
65c8ba5c:	03 03                	add    (%ebx),%eax
65c8ba5e:	89 c7                	mov    %eax,%edi
65c8ba60:	89 45 cc             	mov    %eax,-0x34(%ebp)
65c8ba63:	89 d8                	mov    %ebx,%eax
65c8ba65:	e8 36 fc ff ff       	call   65c8b6a0 <__encode_pointer+0x70>
65c8ba6a:	89 3b                	mov    %edi,(%ebx)
65c8ba6c:	eb a6                	jmp    65c8ba14 <__pei386_runtime_relocator+0x234>
65c8ba6e:	8b 0d 5c 34 c9 65    	mov    0x65c9345c,%ecx
65c8ba74:	01 f1                	add    %esi,%ecx
65c8ba76:	8b 41 04             	mov    0x4(%ecx),%eax
65c8ba79:	89 44 24 08          	mov    %eax,0x8(%esp)
65c8ba7d:	8b 41 08             	mov    0x8(%ecx),%eax
65c8ba80:	8b 40 08             	mov    0x8(%eax),%eax
65c8ba83:	c7 04 24 90 06 c9 65 	movl   $0x65c90690,(%esp)
65c8ba8a:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8ba8e:	e8 ad fb ff ff       	call   65c8b640 <__encode_pointer+0x10>
65c8ba93:	89 44 24 04          	mov    %eax,0x4(%esp)
65c8ba97:	c7 04 24 ec 06 c9 65 	movl   $0x65c906ec,(%esp)
65c8ba9e:	e8 9d fb ff ff       	call   65c8b640 <__encode_pointer+0x10>
65c8baa3:	90                   	nop
65c8baa4:	90                   	nop
65c8baa5:	90                   	nop
65c8baa6:	90                   	nop
65c8baa7:	90                   	nop
65c8baa8:	90                   	nop
65c8baa9:	90                   	nop
65c8baaa:	90                   	nop
65c8baab:	90                   	nop
65c8baac:	90                   	nop
65c8baad:	90                   	nop
65c8baae:	90                   	nop
65c8baaf:	90                   	nop
65c8bab0:	55                   	push   %ebp
65c8bab1:	57                   	push   %edi
65c8bab2:	56                   	push   %esi
65c8bab3:	53                   	push   %ebx
65c8bab4:	83 ec 1c             	sub    $0x1c,%esp
65c8bab7:	c7 04 24 68 34 c9 65 	movl   $0x65c93468,(%esp)
65c8babe:	ff 15 ec 52 c9 65    	call   *0x65c952ec
65c8bac4:	8b 1d 60 34 c9 65    	mov    0x65c93460,%ebx
65c8baca:	83 ec 04             	sub    $0x4,%esp
65c8bacd:	8b 2d 34 53 c9 65    	mov    0x65c95334,%ebp
65c8bad3:	8b 3d 00 53 c9 65    	mov    0x65c95300,%edi
65c8bad9:	85 db                	test   %ebx,%ebx
65c8badb:	74 28                	je     65c8bb05 <__pei386_runtime_relocator+0x325>
65c8badd:	8d 76 00             	lea    0x0(%esi),%esi
65c8bae0:	8b 03                	mov    (%ebx),%eax
65c8bae2:	89 04 24             	mov    %eax,(%esp)
65c8bae5:	ff d5                	call   *%ebp
65c8bae7:	83 ec 04             	sub    $0x4,%esp
65c8baea:	89 c6                	mov    %eax,%esi
65c8baec:	ff d7                	call   *%edi
65c8baee:	85 c0                	test   %eax,%eax
65c8baf0:	75 0c                	jne    65c8bafe <__pei386_runtime_relocator+0x31e>
65c8baf2:	85 f6                	test   %esi,%esi
65c8baf4:	74 08                	je     65c8bafe <__pei386_runtime_relocator+0x31e>
65c8baf6:	8b 43 04             	mov    0x4(%ebx),%eax
65c8baf9:	89 34 24             	mov    %esi,(%esp)
65c8bafc:	ff d0                	call   *%eax
65c8bafe:	8b 5b 08             	mov    0x8(%ebx),%ebx
65c8bb01:	85 db                	test   %ebx,%ebx
65c8bb03:	75 db                	jne    65c8bae0 <__pei386_runtime_relocator+0x300>
65c8bb05:	c7 04 24 68 34 c9 65 	movl   $0x65c93468,(%esp)
65c8bb0c:	ff 15 1c 53 c9 65    	call   *0x65c9531c
65c8bb12:	83 ec 04             	sub    $0x4,%esp
65c8bb15:	83 c4 1c             	add    $0x1c,%esp
65c8bb18:	5b                   	pop    %ebx
65c8bb19:	5e                   	pop    %esi
65c8bb1a:	5f                   	pop    %edi
65c8bb1b:	5d                   	pop    %ebp
65c8bb1c:	c3                   	ret
65c8bb1d:	8d 76 00             	lea    0x0(%esi),%esi

65c8bb20 <____w64_mingwthr_add_key_dtor>:
65c8bb20:	56                   	push   %esi
65c8bb21:	53                   	push   %ebx
65c8bb22:	31 f6                	xor    %esi,%esi
65c8bb24:	83 ec 14             	sub    $0x14,%esp
65c8bb27:	a1 64 34 c9 65       	mov    0x65c93464,%eax
65c8bb2c:	85 c0                	test   %eax,%eax
65c8bb2e:	75 10                	jne    65c8bb40 <____w64_mingwthr_add_key_dtor+0x20>
65c8bb30:	83 c4 14             	add    $0x14,%esp
65c8bb33:	89 f0                	mov    %esi,%eax
65c8bb35:	5b                   	pop    %ebx
65c8bb36:	5e                   	pop    %esi
65c8bb37:	c3                   	ret
65c8bb38:	90                   	nop
65c8bb39:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c8bb40:	c7 44 24 04 0c 00 00 	movl   $0xc,0x4(%esp)
65c8bb47:	00 
65c8bb48:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
65c8bb4f:	e8 04 07 00 00       	call   65c8c258 <_calloc>
65c8bb54:	85 c0                	test   %eax,%eax
65c8bb56:	89 c3                	mov    %eax,%ebx
65c8bb58:	74 43                	je     65c8bb9d <____w64_mingwthr_add_key_dtor+0x7d>
65c8bb5a:	8b 44 24 20          	mov    0x20(%esp),%eax
65c8bb5e:	c7 04 24 68 34 c9 65 	movl   $0x65c93468,(%esp)
65c8bb65:	89 03                	mov    %eax,(%ebx)
65c8bb67:	8b 44 24 24          	mov    0x24(%esp),%eax
65c8bb6b:	89 43 04             	mov    %eax,0x4(%ebx)
65c8bb6e:	ff 15 ec 52 c9 65    	call   *0x65c952ec
65c8bb74:	a1 60 34 c9 65       	mov    0x65c93460,%eax
65c8bb79:	83 ec 04             	sub    $0x4,%esp
65c8bb7c:	89 1d 60 34 c9 65    	mov    %ebx,0x65c93460
65c8bb82:	c7 04 24 68 34 c9 65 	movl   $0x65c93468,(%esp)
65c8bb89:	89 43 08             	mov    %eax,0x8(%ebx)
65c8bb8c:	ff 15 1c 53 c9 65    	call   *0x65c9531c
65c8bb92:	83 ec 04             	sub    $0x4,%esp
65c8bb95:	89 f0                	mov    %esi,%eax
65c8bb97:	83 c4 14             	add    $0x14,%esp
65c8bb9a:	5b                   	pop    %ebx
65c8bb9b:	5e                   	pop    %esi
65c8bb9c:	c3                   	ret
65c8bb9d:	be ff ff ff ff       	mov    $0xffffffff,%esi
65c8bba2:	eb 8c                	jmp    65c8bb30 <____w64_mingwthr_add_key_dtor+0x10>
65c8bba4:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c8bbaa:	8d bf 00 00 00 00    	lea    0x0(%edi),%edi

65c8bbb0 <____w64_mingwthr_remove_key_dtor>:
65c8bbb0:	53                   	push   %ebx
65c8bbb1:	83 ec 18             	sub    $0x18,%esp
65c8bbb4:	a1 64 34 c9 65       	mov    0x65c93464,%eax
65c8bbb9:	8b 5c 24 20          	mov    0x20(%esp),%ebx
65c8bbbd:	85 c0                	test   %eax,%eax
65c8bbbf:	75 0f                	jne    65c8bbd0 <____w64_mingwthr_remove_key_dtor+0x20>
65c8bbc1:	83 c4 18             	add    $0x18,%esp
65c8bbc4:	31 c0                	xor    %eax,%eax
65c8bbc6:	5b                   	pop    %ebx
65c8bbc7:	c3                   	ret
65c8bbc8:	90                   	nop
65c8bbc9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c8bbd0:	c7 04 24 68 34 c9 65 	movl   $0x65c93468,(%esp)
65c8bbd7:	ff 15 ec 52 c9 65    	call   *0x65c952ec
65c8bbdd:	8b 15 60 34 c9 65    	mov    0x65c93460,%edx
65c8bbe3:	83 ec 04             	sub    $0x4,%esp
65c8bbe6:	85 d2                	test   %edx,%edx
65c8bbe8:	74 17                	je     65c8bc01 <____w64_mingwthr_remove_key_dtor+0x51>
65c8bbea:	8b 02                	mov    (%edx),%eax
65c8bbec:	39 c3                	cmp    %eax,%ebx
65c8bbee:	75 0a                	jne    65c8bbfa <____w64_mingwthr_remove_key_dtor+0x4a>
65c8bbf0:	eb 4e                	jmp    65c8bc40 <____w64_mingwthr_remove_key_dtor+0x90>
65c8bbf2:	8b 08                	mov    (%eax),%ecx
65c8bbf4:	39 d9                	cmp    %ebx,%ecx
65c8bbf6:	74 28                	je     65c8bc20 <____w64_mingwthr_remove_key_dtor+0x70>
65c8bbf8:	89 c2                	mov    %eax,%edx
65c8bbfa:	8b 42 08             	mov    0x8(%edx),%eax
65c8bbfd:	85 c0                	test   %eax,%eax
65c8bbff:	75 f1                	jne    65c8bbf2 <____w64_mingwthr_remove_key_dtor+0x42>
65c8bc01:	c7 04 24 68 34 c9 65 	movl   $0x65c93468,(%esp)
65c8bc08:	ff 15 1c 53 c9 65    	call   *0x65c9531c
65c8bc0e:	83 ec 04             	sub    $0x4,%esp
65c8bc11:	83 c4 18             	add    $0x18,%esp
65c8bc14:	31 c0                	xor    %eax,%eax
65c8bc16:	5b                   	pop    %ebx
65c8bc17:	c3                   	ret
65c8bc18:	90                   	nop
65c8bc19:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c8bc20:	8b 48 08             	mov    0x8(%eax),%ecx
65c8bc23:	89 4a 08             	mov    %ecx,0x8(%edx)
65c8bc26:	89 04 24             	mov    %eax,(%esp)
65c8bc29:	e8 22 06 00 00       	call   65c8c250 <_free>
65c8bc2e:	c7 04 24 68 34 c9 65 	movl   $0x65c93468,(%esp)
65c8bc35:	ff 15 1c 53 c9 65    	call   *0x65c9531c
65c8bc3b:	83 ec 04             	sub    $0x4,%esp
65c8bc3e:	eb d1                	jmp    65c8bc11 <____w64_mingwthr_remove_key_dtor+0x61>
65c8bc40:	8b 42 08             	mov    0x8(%edx),%eax
65c8bc43:	a3 60 34 c9 65       	mov    %eax,0x65c93460
65c8bc48:	89 d0                	mov    %edx,%eax
65c8bc4a:	eb da                	jmp    65c8bc26 <____w64_mingwthr_remove_key_dtor+0x76>
65c8bc4c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c8bc50 <___mingw_TLScallback>:
65c8bc50:	53                   	push   %ebx
65c8bc51:	83 ec 18             	sub    $0x18,%esp
65c8bc54:	8b 44 24 24          	mov    0x24(%esp),%eax
65c8bc58:	83 f8 01             	cmp    $0x1,%eax
65c8bc5b:	0f 84 8f 00 00 00    	je     65c8bcf0 <___mingw_TLScallback+0xa0>
65c8bc61:	72 2d                	jb     65c8bc90 <___mingw_TLScallback+0x40>
65c8bc63:	83 f8 02             	cmp    $0x2,%eax
65c8bc66:	74 18                	je     65c8bc80 <___mingw_TLScallback+0x30>
65c8bc68:	83 f8 03             	cmp    $0x3,%eax
65c8bc6b:	75 18                	jne    65c8bc85 <___mingw_TLScallback+0x35>
65c8bc6d:	a1 64 34 c9 65       	mov    0x65c93464,%eax
65c8bc72:	85 c0                	test   %eax,%eax
65c8bc74:	74 0f                	je     65c8bc85 <___mingw_TLScallback+0x35>
65c8bc76:	e8 35 fe ff ff       	call   65c8bab0 <__pei386_runtime_relocator+0x2d0>
65c8bc7b:	eb 08                	jmp    65c8bc85 <___mingw_TLScallback+0x35>
65c8bc7d:	8d 76 00             	lea    0x0(%esi),%esi
65c8bc80:	e8 2b 04 00 00       	call   65c8c0b0 <__fpreset>
65c8bc85:	83 c4 18             	add    $0x18,%esp
65c8bc88:	b8 01 00 00 00       	mov    $0x1,%eax
65c8bc8d:	5b                   	pop    %ebx
65c8bc8e:	c3                   	ret
65c8bc8f:	90                   	nop
65c8bc90:	a1 64 34 c9 65       	mov    0x65c93464,%eax
65c8bc95:	85 c0                	test   %eax,%eax
65c8bc97:	0f 85 85 00 00 00    	jne    65c8bd22 <___mingw_TLScallback+0xd2>
65c8bc9d:	a1 64 34 c9 65       	mov    0x65c93464,%eax
65c8bca2:	83 f8 01             	cmp    $0x1,%eax
65c8bca5:	75 de                	jne    65c8bc85 <___mingw_TLScallback+0x35>
65c8bca7:	a1 60 34 c9 65       	mov    0x65c93460,%eax
65c8bcac:	85 c0                	test   %eax,%eax
65c8bcae:	74 11                	je     65c8bcc1 <___mingw_TLScallback+0x71>
65c8bcb0:	8b 58 08             	mov    0x8(%eax),%ebx
65c8bcb3:	89 04 24             	mov    %eax,(%esp)
65c8bcb6:	e8 95 05 00 00       	call   65c8c250 <_free>
65c8bcbb:	85 db                	test   %ebx,%ebx
65c8bcbd:	89 d8                	mov    %ebx,%eax
65c8bcbf:	75 ef                	jne    65c8bcb0 <___mingw_TLScallback+0x60>
65c8bcc1:	c7 05 60 34 c9 65 00 	movl   $0x0,0x65c93460
65c8bcc8:	00 00 00 
65c8bccb:	c7 05 64 34 c9 65 00 	movl   $0x0,0x65c93464
65c8bcd2:	00 00 00 
65c8bcd5:	c7 04 24 68 34 c9 65 	movl   $0x65c93468,(%esp)
65c8bcdc:	ff 15 e8 52 c9 65    	call   *0x65c952e8
65c8bce2:	83 ec 04             	sub    $0x4,%esp
65c8bce5:	eb 9e                	jmp    65c8bc85 <___mingw_TLScallback+0x35>
65c8bce7:	89 f6                	mov    %esi,%esi
65c8bce9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8bcf0:	a1 64 34 c9 65       	mov    0x65c93464,%eax
65c8bcf5:	85 c0                	test   %eax,%eax
65c8bcf7:	74 17                	je     65c8bd10 <___mingw_TLScallback+0xc0>
65c8bcf9:	c7 05 64 34 c9 65 01 	movl   $0x1,0x65c93464
65c8bd00:	00 00 00 
65c8bd03:	83 c4 18             	add    $0x18,%esp
65c8bd06:	b8 01 00 00 00       	mov    $0x1,%eax
65c8bd0b:	5b                   	pop    %ebx
65c8bd0c:	c3                   	ret
65c8bd0d:	8d 76 00             	lea    0x0(%esi),%esi
65c8bd10:	c7 04 24 68 34 c9 65 	movl   $0x65c93468,(%esp)
65c8bd17:	ff 15 18 53 c9 65    	call   *0x65c95318
65c8bd1d:	83 ec 04             	sub    $0x4,%esp
65c8bd20:	eb d7                	jmp    65c8bcf9 <___mingw_TLScallback+0xa9>
65c8bd22:	e8 89 fd ff ff       	call   65c8bab0 <__pei386_runtime_relocator+0x2d0>
65c8bd27:	e9 71 ff ff ff       	jmp    65c8bc9d <___mingw_TLScallback+0x4d>
65c8bd2c:	90                   	nop
65c8bd2d:	90                   	nop
65c8bd2e:	90                   	nop
65c8bd2f:	90                   	nop
65c8bd30:	03 40 3c             	add    0x3c(%eax),%eax
65c8bd33:	81 38 50 45 00 00    	cmpl   $0x4550,(%eax)
65c8bd39:	74 06                	je     65c8bd41 <___mingw_TLScallback+0xf1>
65c8bd3b:	31 c0                	xor    %eax,%eax
65c8bd3d:	0f b6 c0             	movzbl %al,%eax
65c8bd40:	c3                   	ret
65c8bd41:	66 81 78 18 0b 01    	cmpw   $0x10b,0x18(%eax)
65c8bd47:	0f 94 c0             	sete   %al
65c8bd4a:	0f b6 c0             	movzbl %al,%eax
65c8bd4d:	c3                   	ret
65c8bd4e:	66 90                	xchg   %ax,%ax

65c8bd50 <__ValidateImageBase>:
65c8bd50:	8b 44 24 04          	mov    0x4(%esp),%eax
65c8bd54:	66 81 38 4d 5a       	cmpw   $0x5a4d,(%eax)
65c8bd59:	74 05                	je     65c8bd60 <__ValidateImageBase+0x10>
65c8bd5b:	31 c0                	xor    %eax,%eax
65c8bd5d:	c3                   	ret
65c8bd5e:	66 90                	xchg   %ax,%ax
65c8bd60:	eb ce                	jmp    65c8bd30 <___mingw_TLScallback+0xe0>
65c8bd62:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c8bd69:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c8bd70 <__FindPESection>:
65c8bd70:	56                   	push   %esi
65c8bd71:	53                   	push   %ebx
65c8bd72:	8b 54 24 0c          	mov    0xc(%esp),%edx
65c8bd76:	8b 5c 24 10          	mov    0x10(%esp),%ebx
65c8bd7a:	03 52 3c             	add    0x3c(%edx),%edx
65c8bd7d:	0f b7 72 06          	movzwl 0x6(%edx),%esi
65c8bd81:	0f b7 42 14          	movzwl 0x14(%edx),%eax
65c8bd85:	85 f6                	test   %esi,%esi
65c8bd87:	8d 44 02 18          	lea    0x18(%edx,%eax,1),%eax
65c8bd8b:	74 1b                	je     65c8bda8 <__FindPESection+0x38>
65c8bd8d:	31 c9                	xor    %ecx,%ecx
65c8bd8f:	90                   	nop
65c8bd90:	8b 50 0c             	mov    0xc(%eax),%edx
65c8bd93:	39 da                	cmp    %ebx,%edx
65c8bd95:	77 07                	ja     65c8bd9e <__FindPESection+0x2e>
65c8bd97:	03 50 08             	add    0x8(%eax),%edx
65c8bd9a:	39 d3                	cmp    %edx,%ebx
65c8bd9c:	72 0c                	jb     65c8bdaa <__FindPESection+0x3a>
65c8bd9e:	83 c1 01             	add    $0x1,%ecx
65c8bda1:	83 c0 28             	add    $0x28,%eax
65c8bda4:	39 f1                	cmp    %esi,%ecx
65c8bda6:	75 e8                	jne    65c8bd90 <__FindPESection+0x20>
65c8bda8:	31 c0                	xor    %eax,%eax
65c8bdaa:	5b                   	pop    %ebx
65c8bdab:	5e                   	pop    %esi
65c8bdac:	c3                   	ret
65c8bdad:	8d 76 00             	lea    0x0(%esi),%esi

65c8bdb0 <__FindPESectionByName>:
65c8bdb0:	55                   	push   %ebp
65c8bdb1:	57                   	push   %edi
65c8bdb2:	56                   	push   %esi
65c8bdb3:	53                   	push   %ebx
65c8bdb4:	31 db                	xor    %ebx,%ebx
65c8bdb6:	83 ec 1c             	sub    $0x1c,%esp
65c8bdb9:	8b 7c 24 30          	mov    0x30(%esp),%edi
65c8bdbd:	89 3c 24             	mov    %edi,(%esp)
65c8bdc0:	e8 33 04 00 00       	call   65c8c1f8 <_strlen>
65c8bdc5:	83 f8 08             	cmp    $0x8,%eax
65c8bdc8:	77 0b                	ja     65c8bdd5 <__FindPESectionByName+0x25>
65c8bdca:	66 81 3d 00 00 c8 65 	cmpw   $0x5a4d,0x65c80000
65c8bdd1:	4d 5a 
65c8bdd3:	74 0b                	je     65c8bde0 <__FindPESectionByName+0x30>
65c8bdd5:	83 c4 1c             	add    $0x1c,%esp
65c8bdd8:	89 d8                	mov    %ebx,%eax
65c8bdda:	5b                   	pop    %ebx
65c8bddb:	5e                   	pop    %esi
65c8bddc:	5f                   	pop    %edi
65c8bddd:	5d                   	pop    %ebp
65c8bdde:	c3                   	ret
65c8bddf:	90                   	nop
65c8bde0:	b8 00 00 c8 65       	mov    $0x65c80000,%eax
65c8bde5:	e8 46 ff ff ff       	call   65c8bd30 <___mingw_TLScallback+0xe0>
65c8bdea:	85 c0                	test   %eax,%eax
65c8bdec:	74 e7                	je     65c8bdd5 <__FindPESectionByName+0x25>
65c8bdee:	a1 3c 00 c8 65       	mov    0x65c8003c,%eax
65c8bdf3:	0f b7 90 14 00 c8 65 	movzwl 0x65c80014(%eax),%edx
65c8bdfa:	05 00 00 c8 65       	add    $0x65c80000,%eax
65c8bdff:	0f b7 68 06          	movzwl 0x6(%eax),%ebp
65c8be03:	8d 5c 10 18          	lea    0x18(%eax,%edx,1),%ebx
65c8be07:	85 ed                	test   %ebp,%ebp
65c8be09:	74 27                	je     65c8be32 <__FindPESectionByName+0x82>
65c8be0b:	31 f6                	xor    %esi,%esi
65c8be0d:	8d 76 00             	lea    0x0(%esi),%esi
65c8be10:	c7 44 24 08 08 00 00 	movl   $0x8,0x8(%esp)
65c8be17:	00 
65c8be18:	89 7c 24 04          	mov    %edi,0x4(%esp)
65c8be1c:	89 1c 24             	mov    %ebx,(%esp)
65c8be1f:	e8 cc 03 00 00       	call   65c8c1f0 <_strncmp>
65c8be24:	85 c0                	test   %eax,%eax
65c8be26:	74 ad                	je     65c8bdd5 <__FindPESectionByName+0x25>
65c8be28:	83 c6 01             	add    $0x1,%esi
65c8be2b:	83 c3 28             	add    $0x28,%ebx
65c8be2e:	39 ee                	cmp    %ebp,%esi
65c8be30:	75 de                	jne    65c8be10 <__FindPESectionByName+0x60>
65c8be32:	83 c4 1c             	add    $0x1c,%esp
65c8be35:	31 db                	xor    %ebx,%ebx
65c8be37:	89 d8                	mov    %ebx,%eax
65c8be39:	5b                   	pop    %ebx
65c8be3a:	5e                   	pop    %esi
65c8be3b:	5f                   	pop    %edi
65c8be3c:	5d                   	pop    %ebp
65c8be3d:	c3                   	ret
65c8be3e:	66 90                	xchg   %ax,%ax

65c8be40 <___mingw_GetSectionForAddress>:
65c8be40:	31 d2                	xor    %edx,%edx
65c8be42:	66 81 3d 00 00 c8 65 	cmpw   $0x5a4d,0x65c80000
65c8be49:	4d 5a 
65c8be4b:	74 03                	je     65c8be50 <___mingw_GetSectionForAddress+0x10>
65c8be4d:	89 d0                	mov    %edx,%eax
65c8be4f:	c3                   	ret
65c8be50:	56                   	push   %esi
65c8be51:	53                   	push   %ebx
65c8be52:	b8 00 00 c8 65       	mov    $0x65c80000,%eax
65c8be57:	e8 d4 fe ff ff       	call   65c8bd30 <___mingw_TLScallback+0xe0>
65c8be5c:	85 c0                	test   %eax,%eax
65c8be5e:	74 4a                	je     65c8beaa <___mingw_GetSectionForAddress+0x6a>
65c8be60:	a1 3c 00 c8 65       	mov    0x65c8003c,%eax
65c8be65:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
65c8be69:	0f b7 90 14 00 c8 65 	movzwl 0x65c80014(%eax),%edx
65c8be70:	05 00 00 c8 65       	add    $0x65c80000,%eax
65c8be75:	81 eb 00 00 c8 65    	sub    $0x65c80000,%ebx
65c8be7b:	0f b7 70 06          	movzwl 0x6(%eax),%esi
65c8be7f:	8d 54 10 18          	lea    0x18(%eax,%edx,1),%edx
65c8be83:	85 f6                	test   %esi,%esi
65c8be85:	74 21                	je     65c8bea8 <___mingw_GetSectionForAddress+0x68>
65c8be87:	31 c9                	xor    %ecx,%ecx
65c8be89:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c8be90:	8b 42 0c             	mov    0xc(%edx),%eax
65c8be93:	39 c3                	cmp    %eax,%ebx
65c8be95:	72 07                	jb     65c8be9e <___mingw_GetSectionForAddress+0x5e>
65c8be97:	03 42 08             	add    0x8(%edx),%eax
65c8be9a:	39 c3                	cmp    %eax,%ebx
65c8be9c:	72 0c                	jb     65c8beaa <___mingw_GetSectionForAddress+0x6a>
65c8be9e:	83 c1 01             	add    $0x1,%ecx
65c8bea1:	83 c2 28             	add    $0x28,%edx
65c8bea4:	39 f1                	cmp    %esi,%ecx
65c8bea6:	75 e8                	jne    65c8be90 <___mingw_GetSectionForAddress+0x50>
65c8bea8:	31 d2                	xor    %edx,%edx
65c8beaa:	89 d0                	mov    %edx,%eax
65c8beac:	5b                   	pop    %ebx
65c8bead:	5e                   	pop    %esi
65c8beae:	c3                   	ret
65c8beaf:	90                   	nop

65c8beb0 <___mingw_GetSectionCount>:
65c8beb0:	31 d2                	xor    %edx,%edx
65c8beb2:	66 81 3d 00 00 c8 65 	cmpw   $0x5a4d,0x65c80000
65c8beb9:	4d 5a 
65c8bebb:	74 03                	je     65c8bec0 <___mingw_GetSectionCount+0x10>
65c8bebd:	89 d0                	mov    %edx,%eax
65c8bebf:	c3                   	ret
65c8bec0:	b8 00 00 c8 65       	mov    $0x65c80000,%eax
65c8bec5:	e8 66 fe ff ff       	call   65c8bd30 <___mingw_TLScallback+0xe0>
65c8beca:	85 c0                	test   %eax,%eax
65c8becc:	74 ef                	je     65c8bebd <___mingw_GetSectionCount+0xd>
65c8bece:	a1 3c 00 c8 65       	mov    0x65c8003c,%eax
65c8bed3:	0f b7 90 06 00 c8 65 	movzwl 0x65c80006(%eax),%edx
65c8beda:	89 d0                	mov    %edx,%eax
65c8bedc:	c3                   	ret
65c8bedd:	8d 76 00             	lea    0x0(%esi),%esi

65c8bee0 <__FindPESectionExec>:
65c8bee0:	31 d2                	xor    %edx,%edx
65c8bee2:	66 81 3d 00 00 c8 65 	cmpw   $0x5a4d,0x65c80000
65c8bee9:	4d 5a 
65c8beeb:	53                   	push   %ebx
65c8beec:	8b 4c 24 08          	mov    0x8(%esp),%ecx
65c8bef0:	74 0e                	je     65c8bf00 <__FindPESectionExec+0x20>
65c8bef2:	89 d0                	mov    %edx,%eax
65c8bef4:	5b                   	pop    %ebx
65c8bef5:	c3                   	ret
65c8bef6:	8d 76 00             	lea    0x0(%esi),%esi
65c8bef9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8bf00:	b8 00 00 c8 65       	mov    $0x65c80000,%eax
65c8bf05:	e8 26 fe ff ff       	call   65c8bd30 <___mingw_TLScallback+0xe0>
65c8bf0a:	85 c0                	test   %eax,%eax
65c8bf0c:	74 e4                	je     65c8bef2 <__FindPESectionExec+0x12>
65c8bf0e:	a1 3c 00 c8 65       	mov    0x65c8003c,%eax
65c8bf13:	0f b7 90 14 00 c8 65 	movzwl 0x65c80014(%eax),%edx
65c8bf1a:	05 00 00 c8 65       	add    $0x65c80000,%eax
65c8bf1f:	0f b7 58 06          	movzwl 0x6(%eax),%ebx
65c8bf23:	8d 54 10 18          	lea    0x18(%eax,%edx,1),%edx
65c8bf27:	85 db                	test   %ebx,%ebx
65c8bf29:	74 1c                	je     65c8bf47 <__FindPESectionExec+0x67>
65c8bf2b:	31 c0                	xor    %eax,%eax
65c8bf2d:	8d 76 00             	lea    0x0(%esi),%esi
65c8bf30:	f6 42 27 20          	testb  $0x20,0x27(%edx)
65c8bf34:	74 07                	je     65c8bf3d <__FindPESectionExec+0x5d>
65c8bf36:	85 c9                	test   %ecx,%ecx
65c8bf38:	74 b8                	je     65c8bef2 <__FindPESectionExec+0x12>
65c8bf3a:	83 e9 01             	sub    $0x1,%ecx
65c8bf3d:	83 c0 01             	add    $0x1,%eax
65c8bf40:	83 c2 28             	add    $0x28,%edx
65c8bf43:	39 d8                	cmp    %ebx,%eax
65c8bf45:	75 e9                	jne    65c8bf30 <__FindPESectionExec+0x50>
65c8bf47:	31 d2                	xor    %edx,%edx
65c8bf49:	89 d0                	mov    %edx,%eax
65c8bf4b:	5b                   	pop    %ebx
65c8bf4c:	c3                   	ret
65c8bf4d:	8d 76 00             	lea    0x0(%esi),%esi

65c8bf50 <__GetPEImageBase>:
65c8bf50:	31 d2                	xor    %edx,%edx
65c8bf52:	66 81 3d 00 00 c8 65 	cmpw   $0x5a4d,0x65c80000
65c8bf59:	4d 5a 
65c8bf5b:	74 03                	je     65c8bf60 <__GetPEImageBase+0x10>
65c8bf5d:	89 d0                	mov    %edx,%eax
65c8bf5f:	c3                   	ret
65c8bf60:	b8 00 00 c8 65       	mov    $0x65c80000,%eax
65c8bf65:	e8 c6 fd ff ff       	call   65c8bd30 <___mingw_TLScallback+0xe0>
65c8bf6a:	85 c0                	test   %eax,%eax
65c8bf6c:	b8 00 00 c8 65       	mov    $0x65c80000,%eax
65c8bf71:	0f 45 d0             	cmovne %eax,%edx
65c8bf74:	89 d0                	mov    %edx,%eax
65c8bf76:	c3                   	ret
65c8bf77:	89 f6                	mov    %esi,%esi
65c8bf79:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

65c8bf80 <__IsNonwritableInCurrentImage>:
65c8bf80:	31 c0                	xor    %eax,%eax
65c8bf82:	66 81 3d 00 00 c8 65 	cmpw   $0x5a4d,0x65c80000
65c8bf89:	4d 5a 
65c8bf8b:	74 03                	je     65c8bf90 <__IsNonwritableInCurrentImage+0x10>
65c8bf8d:	c3                   	ret
65c8bf8e:	66 90                	xchg   %ax,%ax
65c8bf90:	56                   	push   %esi
65c8bf91:	53                   	push   %ebx
65c8bf92:	b8 00 00 c8 65       	mov    $0x65c80000,%eax
65c8bf97:	e8 94 fd ff ff       	call   65c8bd30 <___mingw_TLScallback+0xe0>
65c8bf9c:	85 c0                	test   %eax,%eax
65c8bf9e:	74 4a                	je     65c8bfea <__IsNonwritableInCurrentImage+0x6a>
65c8bfa0:	a1 3c 00 c8 65       	mov    0x65c8003c,%eax
65c8bfa5:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
65c8bfa9:	8d 90 00 00 c8 65    	lea    0x65c80000(%eax),%edx
65c8bfaf:	0f b7 80 14 00 c8 65 	movzwl 0x65c80014(%eax),%eax
65c8bfb6:	81 eb 00 00 c8 65    	sub    $0x65c80000,%ebx
65c8bfbc:	0f b7 72 06          	movzwl 0x6(%edx),%esi
65c8bfc0:	8d 44 02 18          	lea    0x18(%edx,%eax,1),%eax
65c8bfc4:	85 f6                	test   %esi,%esi
65c8bfc6:	74 20                	je     65c8bfe8 <__IsNonwritableInCurrentImage+0x68>
65c8bfc8:	31 c9                	xor    %ecx,%ecx
65c8bfca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c8bfd0:	8b 50 0c             	mov    0xc(%eax),%edx
65c8bfd3:	39 d3                	cmp    %edx,%ebx
65c8bfd5:	72 07                	jb     65c8bfde <__IsNonwritableInCurrentImage+0x5e>
65c8bfd7:	03 50 08             	add    0x8(%eax),%edx
65c8bfda:	39 d3                	cmp    %edx,%ebx
65c8bfdc:	72 12                	jb     65c8bff0 <__IsNonwritableInCurrentImage+0x70>
65c8bfde:	83 c1 01             	add    $0x1,%ecx
65c8bfe1:	83 c0 28             	add    $0x28,%eax
65c8bfe4:	39 f1                	cmp    %esi,%ecx
65c8bfe6:	75 e8                	jne    65c8bfd0 <__IsNonwritableInCurrentImage+0x50>
65c8bfe8:	31 c0                	xor    %eax,%eax
65c8bfea:	5b                   	pop    %ebx
65c8bfeb:	5e                   	pop    %esi
65c8bfec:	f3 c3                	repz ret
65c8bfee:	66 90                	xchg   %ax,%ax
65c8bff0:	8b 40 24             	mov    0x24(%eax),%eax
65c8bff3:	5b                   	pop    %ebx
65c8bff4:	5e                   	pop    %esi
65c8bff5:	f7 d0                	not    %eax
65c8bff7:	c1 e8 1f             	shr    $0x1f,%eax
65c8bffa:	eb f0                	jmp    65c8bfec <__IsNonwritableInCurrentImage+0x6c>
65c8bffc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

65c8c000 <___mingw_enum_import_library_names>:
65c8c000:	57                   	push   %edi
65c8c001:	56                   	push   %esi
65c8c002:	31 f6                	xor    %esi,%esi
65c8c004:	66 81 3d 00 00 c8 65 	cmpw   $0x5a4d,0x65c80000
65c8c00b:	4d 5a 
65c8c00d:	53                   	push   %ebx
65c8c00e:	8b 5c 24 10          	mov    0x10(%esp),%ebx
65c8c012:	74 0c                	je     65c8c020 <___mingw_enum_import_library_names+0x20>
65c8c014:	89 f0                	mov    %esi,%eax
65c8c016:	5b                   	pop    %ebx
65c8c017:	5e                   	pop    %esi
65c8c018:	5f                   	pop    %edi
65c8c019:	c3                   	ret
65c8c01a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
65c8c020:	b8 00 00 c8 65       	mov    $0x65c80000,%eax
65c8c025:	e8 06 fd ff ff       	call   65c8bd30 <___mingw_TLScallback+0xe0>
65c8c02a:	85 c0                	test   %eax,%eax
65c8c02c:	74 e6                	je     65c8c014 <___mingw_enum_import_library_names+0x14>
65c8c02e:	a1 3c 00 c8 65       	mov    0x65c8003c,%eax
65c8c033:	8d 88 00 00 c8 65    	lea    0x65c80000(%eax),%ecx
65c8c039:	8b 80 80 00 c8 65    	mov    0x65c80080(%eax),%eax
65c8c03f:	85 c0                	test   %eax,%eax
65c8c041:	74 d1                	je     65c8c014 <___mingw_enum_import_library_names+0x14>
65c8c043:	0f b7 79 06          	movzwl 0x6(%ecx),%edi
65c8c047:	0f b7 51 14          	movzwl 0x14(%ecx),%edx
65c8c04b:	85 ff                	test   %edi,%edi
65c8c04d:	8d 54 11 18          	lea    0x18(%ecx,%edx,1),%edx
65c8c051:	74 c1                	je     65c8c014 <___mingw_enum_import_library_names+0x14>
65c8c053:	8b 4a 0c             	mov    0xc(%edx),%ecx
65c8c056:	39 c8                	cmp    %ecx,%eax
65c8c058:	72 07                	jb     65c8c061 <___mingw_enum_import_library_names+0x61>
65c8c05a:	03 4a 08             	add    0x8(%edx),%ecx
65c8c05d:	39 c8                	cmp    %ecx,%eax
65c8c05f:	72 12                	jb     65c8c073 <___mingw_enum_import_library_names+0x73>
65c8c061:	83 c6 01             	add    $0x1,%esi
65c8c064:	83 c2 28             	add    $0x28,%edx
65c8c067:	39 fe                	cmp    %edi,%esi
65c8c069:	75 e8                	jne    65c8c053 <___mingw_enum_import_library_names+0x53>
65c8c06b:	31 f6                	xor    %esi,%esi
65c8c06d:	89 f0                	mov    %esi,%eax
65c8c06f:	5b                   	pop    %ebx
65c8c070:	5e                   	pop    %esi
65c8c071:	5f                   	pop    %edi
65c8c072:	c3                   	ret
65c8c073:	05 00 00 c8 65       	add    $0x65c80000,%eax
65c8c078:	75 0c                	jne    65c8c086 <___mingw_enum_import_library_names+0x86>
65c8c07a:	eb ef                	jmp    65c8c06b <___mingw_enum_import_library_names+0x6b>
65c8c07c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
65c8c080:	83 eb 01             	sub    $0x1,%ebx
65c8c083:	83 c0 14             	add    $0x14,%eax
65c8c086:	8b 48 04             	mov    0x4(%eax),%ecx
65c8c089:	85 c9                	test   %ecx,%ecx
65c8c08b:	75 07                	jne    65c8c094 <___mingw_enum_import_library_names+0x94>
65c8c08d:	8b 50 0c             	mov    0xc(%eax),%edx
65c8c090:	85 d2                	test   %edx,%edx
65c8c092:	74 d7                	je     65c8c06b <___mingw_enum_import_library_names+0x6b>
65c8c094:	85 db                	test   %ebx,%ebx
65c8c096:	7f e8                	jg     65c8c080 <___mingw_enum_import_library_names+0x80>
65c8c098:	8b 70 0c             	mov    0xc(%eax),%esi
65c8c09b:	5b                   	pop    %ebx
65c8c09c:	81 c6 00 00 c8 65    	add    $0x65c80000,%esi
65c8c0a2:	89 f0                	mov    %esi,%eax
65c8c0a4:	5e                   	pop    %esi
65c8c0a5:	5f                   	pop    %edi
65c8c0a6:	c3                   	ret
65c8c0a7:	90                   	nop
65c8c0a8:	90                   	nop
65c8c0a9:	90                   	nop
65c8c0aa:	90                   	nop
65c8c0ab:	90                   	nop
65c8c0ac:	90                   	nop
65c8c0ad:	90                   	nop
65c8c0ae:	90                   	nop
65c8c0af:	90                   	nop

65c8c0b0 <__fpreset>:
65c8c0b0:	db e3                	fninit
65c8c0b2:	c3                   	ret
65c8c0b3:	90                   	nop
65c8c0b4:	90                   	nop
65c8c0b5:	90                   	nop
65c8c0b6:	90                   	nop
65c8c0b7:	90                   	nop
65c8c0b8:	90                   	nop
65c8c0b9:	90                   	nop
65c8c0ba:	90                   	nop
65c8c0bb:	90                   	nop
65c8c0bc:	90                   	nop
65c8c0bd:	90                   	nop
65c8c0be:	90                   	nop
65c8c0bf:	90                   	nop

65c8c0c0 <___register_frame_info>:
65c8c0c0:	ff 25 10 54 c9 65    	jmp    *0x65c95410
65c8c0c6:	90                   	nop
65c8c0c7:	90                   	nop

65c8c0c8 <___deregister_frame_info>:
65c8c0c8:	ff 25 0c 54 c9 65    	jmp    *0x65c9540c
65c8c0ce:	90                   	nop
65c8c0cf:	90                   	nop

65c8c0d0 <___chkstk_ms>:
65c8c0d0:	51                   	push   %ecx
65c8c0d1:	50                   	push   %eax
65c8c0d2:	3d 00 10 00 00       	cmp    $0x1000,%eax
65c8c0d7:	8d 4c 24 0c          	lea    0xc(%esp),%ecx
65c8c0db:	72 15                	jb     65c8c0f2 <___chkstk_ms+0x22>
65c8c0dd:	81 e9 00 10 00 00    	sub    $0x1000,%ecx
65c8c0e3:	83 09 00             	orl    $0x0,(%ecx)
65c8c0e6:	2d 00 10 00 00       	sub    $0x1000,%eax
65c8c0eb:	3d 00 10 00 00       	cmp    $0x1000,%eax
65c8c0f0:	77 eb                	ja     65c8c0dd <___chkstk_ms+0xd>
65c8c0f2:	29 c1                	sub    %eax,%ecx
65c8c0f4:	83 09 00             	orl    $0x0,(%ecx)
65c8c0f7:	58                   	pop    %eax
65c8c0f8:	59                   	pop    %ecx
65c8c0f9:	c3                   	ret
65c8c0fa:	90                   	nop
65c8c0fb:	90                   	nop
65c8c0fc:	66 90                	xchg   %ax,%ax
65c8c0fe:	66 90                	xchg   %ax,%ax

65c8c100 <_DllEntryPoint@12>:
65c8c100:	b8 01 00 00 00       	mov    $0x1,%eax
65c8c105:	c2 0c 00             	ret    $0xc
65c8c108:	90                   	nop
65c8c109:	90                   	nop
65c8c10a:	90                   	nop
65c8c10b:	90                   	nop
65c8c10c:	90                   	nop
65c8c10d:	90                   	nop
65c8c10e:	90                   	nop
65c8c10f:	90                   	nop

65c8c110 <_DllMain@12>:
65c8c110:	b8 01 00 00 00       	mov    $0x1,%eax
65c8c115:	c2 0c 00             	ret    $0xc
65c8c118:	90                   	nop
65c8c119:	90                   	nop
65c8c11a:	90                   	nop
65c8c11b:	90                   	nop
65c8c11c:	90                   	nop
65c8c11d:	90                   	nop
65c8c11e:	90                   	nop
65c8c11f:	90                   	nop

65c8c120 <___ms_vsnprintf>:
65c8c120:	e9 4b 01 00 00       	jmp    65c8c270 <__vsnprintf>
65c8c125:	90                   	nop
65c8c126:	90                   	nop
65c8c127:	90                   	nop
65c8c128:	90                   	nop
65c8c129:	90                   	nop
65c8c12a:	90                   	nop
65c8c12b:	90                   	nop
65c8c12c:	90                   	nop
65c8c12d:	90                   	nop
65c8c12e:	90                   	nop
65c8c12f:	90                   	nop

65c8c130 <_ldexp>:
65c8c130:	83 ec 1c             	sub    $0x1c,%esp
65c8c133:	dd 44 24 20          	fldl   0x20(%esp)
65c8c137:	d9 e5                	fxam
65c8c139:	9b df e0             	fstsw  %ax
65c8c13c:	66 c1 e8 08          	shr    $0x8,%ax
65c8c140:	83 e0 01             	and    $0x1,%eax
65c8c143:	75 6d                	jne    65c8c1b2 <_ldexp+0x82>
65c8c145:	d9 ee                	fldz
65c8c147:	db e9                	fucomi %st(1),%st
65c8c149:	0f 9b c2             	setnp  %dl
65c8c14c:	0f 44 c2             	cmove  %edx,%eax
65c8c14f:	84 c0                	test   %al,%al
65c8c151:	75 5d                	jne    65c8c1b0 <_ldexp+0x80>
65c8c153:	db 44 24 28          	fildl  0x28(%esp)
65c8c157:	d9 c9                	fxch   %st(1)
65c8c159:	d9 ca                	fxch   %st(2)
65c8c15b:	d9 fd                	fscale
65c8c15d:	dd d9                	fstp   %st(1)
65c8c15f:	d9 e5                	fxam
65c8c161:	9b df e0             	fstsw  %ax
65c8c164:	66 c1 e8 08          	shr    $0x8,%ax
65c8c168:	83 e0 01             	and    $0x1,%eax
65c8c16b:	75 16                	jne    65c8c183 <_ldexp+0x53>
65c8c16d:	db e9                	fucomi %st(1),%st
65c8c16f:	dd d9                	fstp   %st(1)
65c8c171:	0f 9b c2             	setnp  %dl
65c8c174:	d9 c0                	fld    %st(0)
65c8c176:	0f 44 c2             	cmove  %edx,%eax
65c8c179:	84 c0                	test   %al,%al
65c8c17b:	75 13                	jne    65c8c190 <_ldexp+0x60>
65c8c17d:	dd d9                	fstp   %st(1)
65c8c17f:	83 c4 1c             	add    $0x1c,%esp
65c8c182:	c3                   	ret
65c8c183:	dd d9                	fstp   %st(1)
65c8c185:	eb 0b                	jmp    65c8c192 <_ldexp+0x62>
65c8c187:	89 f6                	mov    %esi,%esi
65c8c189:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
65c8c190:	dd d8                	fstp   %st(0)
65c8c192:	dd 5c 24 08          	fstpl  0x8(%esp)
65c8c196:	e8 f5 00 00 00       	call   65c8c290 <__errno>
65c8c19b:	dd 44 24 08          	fldl   0x8(%esp)
65c8c19f:	c7 00 22 00 00 00    	movl   $0x22,(%eax)
65c8c1a5:	83 c4 1c             	add    $0x1c,%esp
65c8c1a8:	c3                   	ret
65c8c1a9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
65c8c1b0:	dd d8                	fstp   %st(0)
65c8c1b2:	83 c4 1c             	add    $0x1c,%esp
65c8c1b5:	c3                   	ret
65c8c1b6:	90                   	nop
65c8c1b7:	90                   	nop
65c8c1b8:	90                   	nop
65c8c1b9:	90                   	nop
65c8c1ba:	90                   	nop
65c8c1bb:	90                   	nop
65c8c1bc:	90                   	nop
65c8c1bd:	90                   	nop
65c8c1be:	90                   	nop
65c8c1bf:	90                   	nop

65c8c1c0 <_vfprintf>:
65c8c1c0:	ff 25 c8 53 c9 65    	jmp    *0x65c953c8
65c8c1c6:	90                   	nop
65c8c1c7:	90                   	nop

65c8c1c8 <__time32>:
65c8c1c8:	ff 25 c0 53 c9 65    	jmp    *0x65c953c0
65c8c1ce:	90                   	nop
65c8c1cf:	90                   	nop

65c8c1d0 <_strtoul>:
65c8c1d0:	ff 25 bc 53 c9 65    	jmp    *0x65c953bc
65c8c1d6:	90                   	nop
65c8c1d7:	90                   	nop

65c8c1d8 <_strtok>:
65c8c1d8:	ff 25 b8 53 c9 65    	jmp    *0x65c953b8
65c8c1de:	90                   	nop
65c8c1df:	90                   	nop

65c8c1e0 <_strstr>:
65c8c1e0:	ff 25 b4 53 c9 65    	jmp    *0x65c953b4
65c8c1e6:	90                   	nop
65c8c1e7:	90                   	nop

65c8c1e8 <_strncpy>:
65c8c1e8:	ff 25 b0 53 c9 65    	jmp    *0x65c953b0
65c8c1ee:	90                   	nop
65c8c1ef:	90                   	nop

65c8c1f0 <_strncmp>:
65c8c1f0:	ff 25 ac 53 c9 65    	jmp    *0x65c953ac
65c8c1f6:	90                   	nop
65c8c1f7:	90                   	nop

65c8c1f8 <_strlen>:
65c8c1f8:	ff 25 a8 53 c9 65    	jmp    *0x65c953a8
65c8c1fe:	90                   	nop
65c8c1ff:	90                   	nop

65c8c200 <_strcpy>:
65c8c200:	ff 25 a4 53 c9 65    	jmp    *0x65c953a4
65c8c206:	90                   	nop
65c8c207:	90                   	nop

65c8c208 <_strchr>:
65c8c208:	ff 25 a0 53 c9 65    	jmp    *0x65c953a0
65c8c20e:	90                   	nop
65c8c20f:	90                   	nop

65c8c210 <_strcat>:
65c8c210:	ff 25 9c 53 c9 65    	jmp    *0x65c9539c
65c8c216:	90                   	nop
65c8c217:	90                   	nop

65c8c218 <_sscanf>:
65c8c218:	ff 25 98 53 c9 65    	jmp    *0x65c95398
65c8c21e:	90                   	nop
65c8c21f:	90                   	nop

65c8c220 <_sprintf>:
65c8c220:	ff 25 94 53 c9 65    	jmp    *0x65c95394
65c8c226:	90                   	nop
65c8c227:	90                   	nop

65c8c228 <_memset>:
65c8c228:	ff 25 90 53 c9 65    	jmp    *0x65c95390
65c8c22e:	90                   	nop
65c8c22f:	90                   	nop

65c8c230 <_memcpy>:
65c8c230:	ff 25 8c 53 c9 65    	jmp    *0x65c9538c
65c8c236:	90                   	nop
65c8c237:	90                   	nop

65c8c238 <_memcmp>:
65c8c238:	ff 25 88 53 c9 65    	jmp    *0x65c95388
65c8c23e:	90                   	nop
65c8c23f:	90                   	nop

65c8c240 <_malloc>:
65c8c240:	ff 25 84 53 c9 65    	jmp    *0x65c95384
65c8c246:	90                   	nop
65c8c247:	90                   	nop

65c8c248 <_fwrite>:
65c8c248:	ff 25 80 53 c9 65    	jmp    *0x65c95380
65c8c24e:	90                   	nop
65c8c24f:	90                   	nop

65c8c250 <_free>:
65c8c250:	ff 25 7c 53 c9 65    	jmp    *0x65c9537c
65c8c256:	90                   	nop
65c8c257:	90                   	nop

65c8c258 <_calloc>:
65c8c258:	ff 25 78 53 c9 65    	jmp    *0x65c95378
65c8c25e:	90                   	nop
65c8c25f:	90                   	nop

65c8c260 <_atoi>:
65c8c260:	ff 25 74 53 c9 65    	jmp    *0x65c95374
65c8c266:	90                   	nop
65c8c267:	90                   	nop

65c8c268 <_abort>:
65c8c268:	ff 25 70 53 c9 65    	jmp    *0x65c95370
65c8c26e:	90                   	nop
65c8c26f:	90                   	nop

65c8c270 <__vsnprintf>:
65c8c270:	ff 25 6c 53 c9 65    	jmp    *0x65c9536c
65c8c276:	90                   	nop
65c8c277:	90                   	nop

65c8c278 <__unlock>:
65c8c278:	ff 25 68 53 c9 65    	jmp    *0x65c95368
65c8c27e:	90                   	nop
65c8c27f:	90                   	nop

65c8c280 <__lock>:
65c8c280:	ff 25 5c 53 c9 65    	jmp    *0x65c9535c
65c8c286:	90                   	nop
65c8c287:	90                   	nop

65c8c288 <__initterm>:
65c8c288:	ff 25 54 53 c9 65    	jmp    *0x65c95354
65c8c28e:	90                   	nop
65c8c28f:	90                   	nop

65c8c290 <__errno>:
65c8c290:	ff 25 50 53 c9 65    	jmp    *0x65c95350
65c8c296:	90                   	nop
65c8c297:	90                   	nop

65c8c298 <__amsg_exit>:
65c8c298:	ff 25 4c 53 c9 65    	jmp    *0x65c9534c
65c8c29e:	90                   	nop
65c8c29f:	90                   	nop

65c8c2a0 <___dllonexit>:
65c8c2a0:	ff 25 48 53 c9 65    	jmp    *0x65c95348
65c8c2a6:	90                   	nop
65c8c2a7:	90                   	nop
65c8c2a8:	66 90                	xchg   %ax,%ax
65c8c2aa:	66 90                	xchg   %ax,%ax
65c8c2ac:	66 90                	xchg   %ax,%ax
65c8c2ae:	66 90                	xchg   %ax,%ax
65c8c2b0:	55                   	push   %ebp
65c8c2b1:	89 e5                	mov    %esp,%ebp
65c8c2b3:	5d                   	pop    %ebp
65c8c2b4:	e9 87 51 ff ff       	jmp    65c81440 <___gcc_register_frame>
65c8c2b9:	90                   	nop
65c8c2ba:	90                   	nop
65c8c2bb:	90                   	nop
65c8c2bc:	90                   	nop
65c8c2bd:	90                   	nop
65c8c2be:	90                   	nop
65c8c2bf:	90                   	nop

65c8c2c0 <__CTOR_LIST__>:
65c8c2c0:	ff                   	(bad)
65c8c2c1:	ff                   	(bad)
65c8c2c2:	ff                   	(bad)
65c8c2c3:	ff b0 c2 c8 65 00    	push   0x65c8c2(%eax)
65c8c2c9:	00 00                	add    %al,(%eax)
	...

65c8c2cc <__DTOR_LIST__>:
65c8c2cc:	ff                   	(bad)
65c8c2cd:	ff                   	(bad)
65c8c2ce:	ff                   	(bad)
65c8c2cf:	ff 00                	incl   (%eax)
65c8c2d1:	00 00                	add    %al,(%eax)
	...
