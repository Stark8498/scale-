
/workspace/curic_scale++/curic_scale_pp/rgloader/rgloader27.mingw.so:     file format pei-i386


Disassembly of section .text:

64ac1000 <__CRT_INIT@12-0x40>:
64ac1000:	53                   	push   %ebx
64ac1001:	83 ec 18             	sub    $0x18,%esp
64ac1004:	c7 04 24 80 00 00 00 	movl   $0x80,(%esp)
64ac100b:	e8 30 b4 00 00       	call   64acc440 <_malloc>
64ac1010:	89 c3                	mov    %eax,%ebx
64ac1012:	89 04 24             	mov    %eax,(%esp)
64ac1015:	e8 16 a8 00 00       	call   64acb830 <__encode_pointer>
64ac101a:	85 db                	test   %ebx,%ebx
64ac101c:	a3 6c 37 ad 64       	mov    %eax,0x64ad376c
64ac1021:	a3 68 37 ad 64       	mov    %eax,0x64ad3768
64ac1026:	74 0d                	je     64ac1035 <__CRT_INIT@12-0xb>
64ac1028:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
64ac102e:	83 c4 18             	add    $0x18,%esp
64ac1031:	31 c0                	xor    %eax,%eax
64ac1033:	5b                   	pop    %ebx
64ac1034:	c3                   	ret
64ac1035:	83 c4 18             	add    $0x18,%esp
64ac1038:	b8 01 00 00 00       	mov    $0x1,%eax
64ac103d:	5b                   	pop    %ebx
64ac103e:	c3                   	ret
64ac103f:	90                   	nop

64ac1040 <__CRT_INIT@12>:
64ac1040:	57                   	push   %edi
64ac1041:	56                   	push   %esi
64ac1042:	53                   	push   %ebx
64ac1043:	83 ec 10             	sub    $0x10,%esp
64ac1046:	8b 54 24 24          	mov    0x24(%esp),%edx
64ac104a:	85 d2                	test   %edx,%edx
64ac104c:	75 72                	jne    64ac10c0 <__CRT_INIT@12+0x80>
64ac104e:	a1 00 30 ad 64       	mov    0x64ad3000,%eax
64ac1053:	85 c0                	test   %eax,%eax
64ac1055:	0f 8e 15 01 00 00    	jle    64ac1170 <__CRT_INIT@12+0x130>
64ac105b:	83 e8 01             	sub    $0x1,%eax
64ac105e:	31 db                	xor    %ebx,%ebx
64ac1060:	8b 35 28 54 ad 64    	mov    0x64ad5428,%esi
64ac1066:	a3 00 30 ad 64       	mov    %eax,0x64ad3000
64ac106b:	eb 0f                	jmp    64ac107c <__CRT_INIT@12+0x3c>
64ac106d:	8d 76 00             	lea    0x0(%esi),%esi
64ac1070:	c7 04 24 e8 03 00 00 	movl   $0x3e8,(%esp)
64ac1077:	ff d6                	call   *%esi
64ac1079:	83 ec 04             	sub    $0x4,%esp
64ac107c:	ba 01 00 00 00       	mov    $0x1,%edx
64ac1081:	89 d8                	mov    %ebx,%eax
64ac1083:	f0 0f b1 15 70 37 ad 	lock cmpxchg %edx,0x64ad3770
64ac108a:	64 
64ac108b:	85 c0                	test   %eax,%eax
64ac108d:	75 e1                	jne    64ac1070 <__CRT_INIT@12+0x30>
64ac108f:	a1 74 37 ad 64       	mov    0x64ad3774,%eax
64ac1094:	83 f8 02             	cmp    $0x2,%eax
64ac1097:	0f 84 e3 00 00 00    	je     64ac1180 <__CRT_INIT@12+0x140>
64ac109d:	c7 04 24 1f 00 00 00 	movl   $0x1f,(%esp)
64ac10a4:	e8 ef b3 00 00       	call   64acc498 <__amsg_exit>
64ac10a9:	b8 01 00 00 00       	mov    $0x1,%eax
64ac10ae:	83 c4 10             	add    $0x10,%esp
64ac10b1:	5b                   	pop    %ebx
64ac10b2:	5e                   	pop    %esi
64ac10b3:	5f                   	pop    %edi
64ac10b4:	c2 0c 00             	ret    $0xc
64ac10b7:	89 f6                	mov    %esi,%esi
64ac10b9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac10c0:	83 fa 01             	cmp    $0x1,%edx
64ac10c3:	b8 01 00 00 00       	mov    $0x1,%eax
64ac10c8:	75 e4                	jne    64ac10ae <__CRT_INIT@12+0x6e>
64ac10ca:	64 a1 18 00 00 00    	mov    %fs:0x18,%eax
64ac10d0:	31 f6                	xor    %esi,%esi
64ac10d2:	8b 58 04             	mov    0x4(%eax),%ebx
64ac10d5:	8b 3d 28 54 ad 64    	mov    0x64ad5428,%edi
64ac10db:	eb 17                	jmp    64ac10f4 <__CRT_INIT@12+0xb4>
64ac10dd:	8d 76 00             	lea    0x0(%esi),%esi
64ac10e0:	39 c3                	cmp    %eax,%ebx
64ac10e2:	0f 84 0c 01 00 00    	je     64ac11f4 <__CRT_INIT@12+0x1b4>
64ac10e8:	c7 04 24 e8 03 00 00 	movl   $0x3e8,(%esp)
64ac10ef:	ff d7                	call   *%edi
64ac10f1:	83 ec 04             	sub    $0x4,%esp
64ac10f4:	89 f0                	mov    %esi,%eax
64ac10f6:	f0 0f b1 1d 70 37 ad 	lock cmpxchg %ebx,0x64ad3770
64ac10fd:	64 
64ac10fe:	85 c0                	test   %eax,%eax
64ac1100:	75 de                	jne    64ac10e0 <__CRT_INIT@12+0xa0>
64ac1102:	31 db                	xor    %ebx,%ebx
64ac1104:	a1 74 37 ad 64       	mov    0x64ad3774,%eax
64ac1109:	83 f8 01             	cmp    $0x1,%eax
64ac110c:	0f 84 21 01 00 00    	je     64ac1233 <__CRT_INIT@12+0x1f3>
64ac1112:	a1 74 37 ad 64       	mov    0x64ad3774,%eax
64ac1117:	85 c0                	test   %eax,%eax
64ac1119:	0f 84 f1 00 00 00    	je     64ac1210 <__CRT_INIT@12+0x1d0>
64ac111f:	a1 74 37 ad 64       	mov    0x64ad3774,%eax
64ac1124:	83 f8 01             	cmp    $0x1,%eax
64ac1127:	0f 84 17 01 00 00    	je     64ac1244 <__CRT_INIT@12+0x204>
64ac112d:	85 db                	test   %ebx,%ebx
64ac112f:	0f 84 cb 00 00 00    	je     64ac1200 <__CRT_INIT@12+0x1c0>
64ac1135:	a1 30 06 ad 64       	mov    0x64ad0630,%eax
64ac113a:	85 c0                	test   %eax,%eax
64ac113c:	74 1c                	je     64ac115a <__CRT_INIT@12+0x11a>
64ac113e:	8b 54 24 28          	mov    0x28(%esp),%edx
64ac1142:	c7 44 24 04 02 00 00 	movl   $0x2,0x4(%esp)
64ac1149:	00 
64ac114a:	89 54 24 08          	mov    %edx,0x8(%esp)
64ac114e:	8b 54 24 20          	mov    0x20(%esp),%edx
64ac1152:	89 14 24             	mov    %edx,(%esp)
64ac1155:	ff d0                	call   *%eax
64ac1157:	83 ec 0c             	sub    $0xc,%esp
64ac115a:	83 05 00 30 ad 64 01 	addl   $0x1,0x64ad3000
64ac1161:	83 c4 10             	add    $0x10,%esp
64ac1164:	b8 01 00 00 00       	mov    $0x1,%eax
64ac1169:	5b                   	pop    %ebx
64ac116a:	5e                   	pop    %esi
64ac116b:	5f                   	pop    %edi
64ac116c:	c2 0c 00             	ret    $0xc
64ac116f:	90                   	nop
64ac1170:	31 c0                	xor    %eax,%eax
64ac1172:	e9 37 ff ff ff       	jmp    64ac10ae <__CRT_INIT@12+0x6e>
64ac1177:	89 f6                	mov    %esi,%esi
64ac1179:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac1180:	a1 6c 37 ad 64       	mov    0x64ad376c,%eax
64ac1185:	89 04 24             	mov    %eax,(%esp)
64ac1188:	e8 93 a6 00 00       	call   64acb820 <__decode_pointer>
64ac118d:	85 c0                	test   %eax,%eax
64ac118f:	89 c6                	mov    %eax,%esi
64ac1191:	74 41                	je     64ac11d4 <__CRT_INIT@12+0x194>
64ac1193:	a1 68 37 ad 64       	mov    0x64ad3768,%eax
64ac1198:	89 04 24             	mov    %eax,(%esp)
64ac119b:	e8 80 a6 00 00       	call   64acb820 <__decode_pointer>
64ac11a0:	89 c3                	mov    %eax,%ebx
64ac11a2:	83 eb 04             	sub    $0x4,%ebx
64ac11a5:	39 de                	cmp    %ebx,%esi
64ac11a7:	77 0f                	ja     64ac11b8 <__CRT_INIT@12+0x178>
64ac11a9:	8b 03                	mov    (%ebx),%eax
64ac11ab:	85 c0                	test   %eax,%eax
64ac11ad:	74 f3                	je     64ac11a2 <__CRT_INIT@12+0x162>
64ac11af:	83 eb 04             	sub    $0x4,%ebx
64ac11b2:	ff d0                	call   *%eax
64ac11b4:	39 de                	cmp    %ebx,%esi
64ac11b6:	76 f1                	jbe    64ac11a9 <__CRT_INIT@12+0x169>
64ac11b8:	89 34 24             	mov    %esi,(%esp)
64ac11bb:	e8 90 b2 00 00       	call   64acc450 <_free>
64ac11c0:	c7 05 68 37 ad 64 00 	movl   $0x0,0x64ad3768
64ac11c7:	00 00 00 
64ac11ca:	c7 05 6c 37 ad 64 00 	movl   $0x0,0x64ad376c
64ac11d1:	00 00 00 
64ac11d4:	31 c0                	xor    %eax,%eax
64ac11d6:	c7 05 74 37 ad 64 00 	movl   $0x0,0x64ad3774
64ac11dd:	00 00 00 
64ac11e0:	87 05 70 37 ad 64    	xchg   %eax,0x64ad3770
64ac11e6:	b8 01 00 00 00       	mov    $0x1,%eax
64ac11eb:	83 c4 10             	add    $0x10,%esp
64ac11ee:	5b                   	pop    %ebx
64ac11ef:	5e                   	pop    %esi
64ac11f0:	5f                   	pop    %edi
64ac11f1:	c2 0c 00             	ret    $0xc
64ac11f4:	bb 01 00 00 00       	mov    $0x1,%ebx
64ac11f9:	e9 06 ff ff ff       	jmp    64ac1104 <__CRT_INIT@12+0xc4>
64ac11fe:	66 90                	xchg   %ax,%ax
64ac1200:	87 1d 70 37 ad 64    	xchg   %ebx,0x64ad3770
64ac1206:	e9 2a ff ff ff       	jmp    64ac1135 <__CRT_INIT@12+0xf5>
64ac120b:	90                   	nop
64ac120c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac1210:	c7 44 24 04 10 70 ad 	movl   $0x64ad7010,0x4(%esp)
64ac1217:	64 
64ac1218:	c7 04 24 08 70 ad 64 	movl   $0x64ad7008,(%esp)
64ac121f:	c7 05 74 37 ad 64 01 	movl   $0x1,0x64ad3774
64ac1226:	00 00 00 
64ac1229:	e8 5a b2 00 00       	call   64acc488 <__initterm>
64ac122e:	e9 ec fe ff ff       	jmp    64ac111f <__CRT_INIT@12+0xdf>
64ac1233:	c7 04 24 1f 00 00 00 	movl   $0x1f,(%esp)
64ac123a:	e8 59 b2 00 00       	call   64acc498 <__amsg_exit>
64ac123f:	e9 db fe ff ff       	jmp    64ac111f <__CRT_INIT@12+0xdf>
64ac1244:	c7 44 24 04 04 70 ad 	movl   $0x64ad7004,0x4(%esp)
64ac124b:	64 
64ac124c:	c7 04 24 00 70 ad 64 	movl   $0x64ad7000,(%esp)
64ac1253:	e8 30 b2 00 00       	call   64acc488 <__initterm>
64ac1258:	c7 05 74 37 ad 64 02 	movl   $0x2,0x64ad3774
64ac125f:	00 00 00 
64ac1262:	e9 c6 fe ff ff       	jmp    64ac112d <__CRT_INIT@12+0xed>
64ac1267:	89 f6                	mov    %esi,%esi
64ac1269:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac1270:	55                   	push   %ebp
64ac1271:	57                   	push   %edi
64ac1272:	89 cf                	mov    %ecx,%edi
64ac1274:	56                   	push   %esi
64ac1275:	53                   	push   %ebx
64ac1276:	89 c6                	mov    %eax,%esi
64ac1278:	89 d3                	mov    %edx,%ebx
64ac127a:	83 ec 1c             	sub    $0x1c,%esp
64ac127d:	85 d2                	test   %edx,%edx
64ac127f:	89 15 2c d1 ac 64    	mov    %edx,0x64acd12c
64ac1285:	75 79                	jne    64ac1300 <__CRT_INIT@12+0x2c0>
64ac1287:	a1 00 30 ad 64       	mov    0x64ad3000,%eax
64ac128c:	85 c0                	test   %eax,%eax
64ac128e:	74 53                	je     64ac12e3 <__CRT_INIT@12+0x2a3>
64ac1290:	e8 4b a7 00 00       	call   64acb9e0 <__pei386_runtime_relocator>
64ac1295:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac1299:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac12a0:	00 
64ac12a1:	89 34 24             	mov    %esi,(%esp)
64ac12a4:	e8 67 b0 00 00       	call   64acc310 <_DllMain@12>
64ac12a9:	83 ec 0c             	sub    $0xc,%esp
64ac12ac:	89 c5                	mov    %eax,%ebp
64ac12ae:	85 db                	test   %ebx,%ebx
64ac12b0:	74 05                	je     64ac12b7 <__CRT_INIT@12+0x277>
64ac12b2:	83 fb 03             	cmp    $0x3,%ebx
64ac12b5:	75 2e                	jne    64ac12e5 <__CRT_INIT@12+0x2a5>
64ac12b7:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac12bb:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac12bf:	89 34 24             	mov    %esi,(%esp)
64ac12c2:	e8 39 b0 00 00       	call   64acc300 <_DllEntryPoint@12>
64ac12c7:	83 ec 0c             	sub    $0xc,%esp
64ac12ca:	89 c5                	mov    %eax,%ebp
64ac12cc:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac12d0:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac12d4:	89 34 24             	mov    %esi,(%esp)
64ac12d7:	e8 64 fd ff ff       	call   64ac1040 <__CRT_INIT@12>
64ac12dc:	83 ec 0c             	sub    $0xc,%esp
64ac12df:	85 c0                	test   %eax,%eax
64ac12e1:	75 02                	jne    64ac12e5 <__CRT_INIT@12+0x2a5>
64ac12e3:	31 ed                	xor    %ebp,%ebp
64ac12e5:	c7 05 2c d1 ac 64 ff 	movl   $0xffffffff,0x64acd12c
64ac12ec:	ff ff ff 
64ac12ef:	83 c4 1c             	add    $0x1c,%esp
64ac12f2:	89 e8                	mov    %ebp,%eax
64ac12f4:	5b                   	pop    %ebx
64ac12f5:	5e                   	pop    %esi
64ac12f6:	5f                   	pop    %edi
64ac12f7:	5d                   	pop    %ebp
64ac12f8:	c3                   	ret
64ac12f9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac1300:	e8 db a6 00 00       	call   64acb9e0 <__pei386_runtime_relocator>
64ac1305:	8d 43 ff             	lea    -0x1(%ebx),%eax
64ac1308:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac130c:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac1310:	89 34 24             	mov    %esi,(%esp)
64ac1313:	83 f8 01             	cmp    $0x1,%eax
64ac1316:	77 8c                	ja     64ac12a4 <__CRT_INIT@12+0x264>
64ac1318:	e8 23 fd ff ff       	call   64ac1040 <__CRT_INIT@12>
64ac131d:	83 ec 0c             	sub    $0xc,%esp
64ac1320:	85 c0                	test   %eax,%eax
64ac1322:	74 bf                	je     64ac12e3 <__CRT_INIT@12+0x2a3>
64ac1324:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac1328:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac132c:	89 34 24             	mov    %esi,(%esp)
64ac132f:	e8 cc af 00 00       	call   64acc300 <_DllEntryPoint@12>
64ac1334:	83 ec 0c             	sub    $0xc,%esp
64ac1337:	85 c0                	test   %eax,%eax
64ac1339:	89 c5                	mov    %eax,%ebp
64ac133b:	75 23                	jne    64ac1360 <__CRT_INIT@12+0x320>
64ac133d:	83 fb 01             	cmp    $0x1,%ebx
64ac1340:	75 a1                	jne    64ac12e3 <__CRT_INIT@12+0x2a3>
64ac1342:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac1346:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac134d:	00 
64ac134e:	89 34 24             	mov    %esi,(%esp)
64ac1351:	e8 ea fc ff ff       	call   64ac1040 <__CRT_INIT@12>
64ac1356:	83 ec 0c             	sub    $0xc,%esp
64ac1359:	eb 8a                	jmp    64ac12e5 <__CRT_INIT@12+0x2a5>
64ac135b:	90                   	nop
64ac135c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac1360:	83 fb 01             	cmp    $0x1,%ebx
64ac1363:	75 70                	jne    64ac13d5 <__CRT_INIT@12+0x395>
64ac1365:	e8 76 a2 00 00       	call   64acb5e0 <___main>
64ac136a:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac136e:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
64ac1375:	00 
64ac1376:	89 34 24             	mov    %esi,(%esp)
64ac1379:	e8 92 af 00 00       	call   64acc310 <_DllMain@12>
64ac137e:	83 ec 0c             	sub    $0xc,%esp
64ac1381:	85 c0                	test   %eax,%eax
64ac1383:	89 c5                	mov    %eax,%ebp
64ac1385:	0f 85 5a ff ff ff    	jne    64ac12e5 <__CRT_INIT@12+0x2a5>
64ac138b:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac138f:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac1396:	00 
64ac1397:	89 34 24             	mov    %esi,(%esp)
64ac139a:	e8 71 af 00 00       	call   64acc310 <_DllMain@12>
64ac139f:	83 ec 0c             	sub    $0xc,%esp
64ac13a2:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac13a6:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac13ad:	00 
64ac13ae:	89 34 24             	mov    %esi,(%esp)
64ac13b1:	e8 4a af 00 00       	call   64acc300 <_DllEntryPoint@12>
64ac13b6:	83 ec 0c             	sub    $0xc,%esp
64ac13b9:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac13bd:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac13c4:	00 
64ac13c5:	89 34 24             	mov    %esi,(%esp)
64ac13c8:	e8 73 fc ff ff       	call   64ac1040 <__CRT_INIT@12>
64ac13cd:	83 ec 0c             	sub    $0xc,%esp
64ac13d0:	e9 d9 fe ff ff       	jmp    64ac12ae <__CRT_INIT@12+0x26e>
64ac13d5:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac13d9:	c7 44 24 04 02 00 00 	movl   $0x2,0x4(%esp)
64ac13e0:	00 
64ac13e1:	89 34 24             	mov    %esi,(%esp)
64ac13e4:	e8 27 af 00 00       	call   64acc310 <_DllMain@12>
64ac13e9:	83 ec 0c             	sub    $0xc,%esp
64ac13ec:	89 c5                	mov    %eax,%ebp
64ac13ee:	e9 bb fe ff ff       	jmp    64ac12ae <__CRT_INIT@12+0x26e>
64ac13f3:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac13f9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac1400 <_DllMainCRTStartup@12>:
64ac1400:	83 ec 1c             	sub    $0x1c,%esp
64ac1403:	c7 05 70 35 ad 64 00 	movl   $0x0,0x64ad3570
64ac140a:	00 00 00 
64ac140d:	8b 54 24 24          	mov    0x24(%esp),%edx
64ac1411:	83 fa 01             	cmp    $0x1,%edx
64ac1414:	74 1a                	je     64ac1430 <_DllMainCRTStartup@12+0x30>
64ac1416:	8b 4c 24 28          	mov    0x28(%esp),%ecx
64ac141a:	8b 44 24 20          	mov    0x20(%esp),%eax
64ac141e:	e8 4d fe ff ff       	call   64ac1270 <__CRT_INIT@12+0x230>
64ac1423:	83 c4 1c             	add    $0x1c,%esp
64ac1426:	c2 0c 00             	ret    $0xc
64ac1429:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac1430:	89 54 24 0c          	mov    %edx,0xc(%esp)
64ac1434:	e8 c7 a1 00 00       	call   64acb600 <___security_init_cookie>
64ac1439:	8b 54 24 0c          	mov    0xc(%esp),%edx
64ac143d:	eb d7                	jmp    64ac1416 <_DllMainCRTStartup@12+0x16>
64ac143f:	90                   	nop

64ac1440 <___gcc_register_frame>:
64ac1440:	55                   	push   %ebp
64ac1441:	89 e5                	mov    %esp,%ebp
64ac1443:	57                   	push   %edi
64ac1444:	56                   	push   %esi
64ac1445:	53                   	push   %ebx
64ac1446:	83 ec 2c             	sub    $0x2c,%esp
64ac1449:	8b 35 14 53 ad 64    	mov    0x64ad5314,%esi
64ac144f:	c7 04 24 00 e0 ac 64 	movl   $0x64ace000,(%esp)
64ac1456:	ff d6                	call   *%esi
64ac1458:	83 ec 04             	sub    $0x4,%esp
64ac145b:	85 c0                	test   %eax,%eax
64ac145d:	0f 84 bd 00 00 00    	je     64ac1520 <___gcc_register_frame+0xe0>
64ac1463:	89 c3                	mov    %eax,%ebx
64ac1465:	c7 04 24 00 e0 ac 64 	movl   $0x64ace000,(%esp)
64ac146c:	ff 15 30 53 ad 64    	call   *0x64ad5330
64ac1472:	8b 15 18 53 ad 64    	mov    0x64ad5318,%edx
64ac1478:	83 ec 04             	sub    $0x4,%esp
64ac147b:	a3 a4 35 ad 64       	mov    %eax,0x64ad35a4
64ac1480:	c7 44 24 04 13 e0 ac 	movl   $0x64ace013,0x4(%esp)
64ac1487:	64 
64ac1488:	89 1c 24             	mov    %ebx,(%esp)
64ac148b:	89 55 e4             	mov    %edx,-0x1c(%ebp)
64ac148e:	ff d2                	call   *%edx
64ac1490:	83 ec 08             	sub    $0x8,%esp
64ac1493:	89 c7                	mov    %eax,%edi
64ac1495:	8b 55 e4             	mov    -0x1c(%ebp),%edx
64ac1498:	c7 44 24 04 29 e0 ac 	movl   $0x64ace029,0x4(%esp)
64ac149f:	64 
64ac14a0:	89 1c 24             	mov    %ebx,(%esp)
64ac14a3:	ff d2                	call   *%edx
64ac14a5:	83 ec 08             	sub    $0x8,%esp
64ac14a8:	a3 00 d0 ac 64       	mov    %eax,0x64acd000
64ac14ad:	85 ff                	test   %edi,%edi
64ac14af:	74 11                	je     64ac14c2 <___gcc_register_frame+0x82>
64ac14b1:	c7 44 24 04 04 30 ad 	movl   $0x64ad3004,0x4(%esp)
64ac14b8:	64 
64ac14b9:	c7 04 24 50 11 ad 64 	movl   $0x64ad1150,(%esp)
64ac14c0:	ff d7                	call   *%edi
64ac14c2:	a1 3c d1 ac 64       	mov    0x64acd13c,%eax
64ac14c7:	85 c0                	test   %eax,%eax
64ac14c9:	74 38                	je     64ac1503 <___gcc_register_frame+0xc3>
64ac14cb:	c7 04 24 41 e0 ac 64 	movl   $0x64ace041,(%esp)
64ac14d2:	ff d6                	call   *%esi
64ac14d4:	83 ec 04             	sub    $0x4,%esp
64ac14d7:	85 c0                	test   %eax,%eax
64ac14d9:	ba 00 00 00 00       	mov    $0x0,%edx
64ac14de:	74 16                	je     64ac14f6 <___gcc_register_frame+0xb6>
64ac14e0:	c7 44 24 04 4f e0 ac 	movl   $0x64ace04f,0x4(%esp)
64ac14e7:	64 
64ac14e8:	89 04 24             	mov    %eax,(%esp)
64ac14eb:	ff 15 18 53 ad 64    	call   *0x64ad5318
64ac14f1:	83 ec 08             	sub    $0x8,%esp
64ac14f4:	89 c2                	mov    %eax,%edx
64ac14f6:	85 d2                	test   %edx,%edx
64ac14f8:	74 09                	je     64ac1503 <___gcc_register_frame+0xc3>
64ac14fa:	c7 04 24 3c d1 ac 64 	movl   $0x64acd13c,(%esp)
64ac1501:	ff d2                	call   *%edx
64ac1503:	c7 04 24 40 15 ac 64 	movl   $0x64ac1540,(%esp)
64ac150a:	e8 31 a0 00 00       	call   64acb540 <_atexit>
64ac150f:	8d 65 f4             	lea    -0xc(%ebp),%esp
64ac1512:	5b                   	pop    %ebx
64ac1513:	5e                   	pop    %esi
64ac1514:	5f                   	pop    %edi
64ac1515:	5d                   	pop    %ebp
64ac1516:	c3                   	ret
64ac1517:	89 f6                	mov    %esi,%esi
64ac1519:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac1520:	c7 05 00 d0 ac 64 c8 	movl   $0x64acc2c8,0x64acd000
64ac1527:	c2 ac 64 
64ac152a:	bf c0 c2 ac 64       	mov    $0x64acc2c0,%edi
64ac152f:	e9 79 ff ff ff       	jmp    64ac14ad <___gcc_register_frame+0x6d>
64ac1534:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac153a:	8d bf 00 00 00 00    	lea    0x0(%edi),%edi

64ac1540 <___gcc_deregister_frame>:
64ac1540:	55                   	push   %ebp
64ac1541:	89 e5                	mov    %esp,%ebp
64ac1543:	83 ec 18             	sub    $0x18,%esp
64ac1546:	a1 00 d0 ac 64       	mov    0x64acd000,%eax
64ac154b:	85 c0                	test   %eax,%eax
64ac154d:	74 09                	je     64ac1558 <___gcc_deregister_frame+0x18>
64ac154f:	c7 04 24 50 11 ad 64 	movl   $0x64ad1150,(%esp)
64ac1556:	ff d0                	call   *%eax
64ac1558:	a1 a4 35 ad 64       	mov    0x64ad35a4,%eax
64ac155d:	85 c0                	test   %eax,%eax
64ac155f:	74 0c                	je     64ac156d <___gcc_deregister_frame+0x2d>
64ac1561:	89 04 24             	mov    %eax,(%esp)
64ac1564:	ff 15 00 53 ad 64    	call   *0x64ad5300
64ac156a:	83 ec 04             	sub    $0x4,%esp
64ac156d:	c9                   	leave
64ac156e:	c3                   	ret
64ac156f:	90                   	nop
64ac1570:	56                   	push   %esi
64ac1571:	53                   	push   %ebx
64ac1572:	89 c6                	mov    %eax,%esi
64ac1574:	83 ec 34             	sub    $0x34,%esp
64ac1577:	a1 54 31 ad 64       	mov    0x64ad3154,%eax
64ac157c:	85 c0                	test   %eax,%eax
64ac157e:	0f 84 9f 00 00 00    	je     64ac1623 <__fu0__rb_cObject+0x9a>
64ac1584:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac1588:	a1                   	.byte 0xa1

64ac1589 <__fu0__rb_cObject>:
64ac1589:	50                   	push   %eax
64ac158a:	54                   	push   %esp
64ac158b:	ad                   	lods   %ds:(%esi),%eax
64ac158c:	64 89 04 24          	mov    %eax,%fs:(%esp)
64ac1590:	e8 8b 9e 00 00       	call   64acb420 <_rb_const_get>
64ac1595:	83 f8 04             	cmp    $0x4,%eax
64ac1598:	89 c3                	mov    %eax,%ebx
64ac159a:	74 7f                	je     64ac161b <__fu0__rb_cObject+0x92>
64ac159c:	89 34 24             	mov    %esi,(%esp)
64ac159f:	e8 2c 9d 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac15a4:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac15a8:	a1 50 31 ad 64       	mov    0x64ad3150,%eax
64ac15ad:	85 c0                	test   %eax,%eax
64ac15af:	0f 84 8c 00 00 00    	je     64ac1641 <__fu0__rb_cObject+0xb8>
64ac15b5:	8d 74 24 2c          	lea    0x2c(%esp),%esi
64ac15b9:	c7 44 24 0c 01 00 00 	movl   $0x1,0xc(%esp)
64ac15c0:	00 
64ac15c1:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac15c5:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac15c9:	c7 04 24 00 31 ad 64 	movl   $0x64ad3100,(%esp)
64ac15d0:	89 74 24 10          	mov    %esi,0x10(%esp)
64ac15d4:	e8 bf 9d 00 00       	call   64acb398 <_rb_funcallv_with_cc>
64ac15d9:	83 f8 04             	cmp    $0x4,%eax
64ac15dc:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac15e0:	74 39                	je     64ac161b <__fu0__rb_cObject+0x92>
64ac15e2:	a8 03                	test   $0x3,%al
64ac15e4:	74 2a                	je     64ac1610 <__fu0__rb_cObject+0x87>
64ac15e6:	89 c2                	mov    %eax,%edx
64ac15e8:	83 e2 fb             	and    $0xfffffffb,%edx
64ac15eb:	83 fa 02             	cmp    $0x2,%edx
64ac15ee:	74 2b                	je     64ac161b <__fu0__rb_cObject+0x92>
64ac15f0:	a8 01                	test   $0x1,%al
64ac15f2:	75 27                	jne    64ac161b <__fu0__rb_cObject+0x92>
64ac15f4:	3c 0e                	cmp    $0xe,%al
64ac15f6:	74 23                	je     64ac161b <__fu0__rb_cObject+0x92>
64ac15f8:	8b 00                	mov    (%eax),%eax
64ac15fa:	83 e0 1f             	and    $0x1f,%eax
64ac15fd:	83 f8 05             	cmp    $0x5,%eax
64ac1600:	75 19                	jne    64ac161b <__fu0__rb_cObject+0x92>
64ac1602:	89 34 24             	mov    %esi,(%esp)
64ac1605:	e8 be 9c 00 00       	call   64acb2c8 <_rb_string_value_cstr>
64ac160a:	83 c4 34             	add    $0x34,%esp
64ac160d:	5b                   	pop    %ebx
64ac160e:	5e                   	pop    %esi
64ac160f:	c3                   	ret
64ac1610:	a9 fb ff ff ff       	test   $0xfffffffb,%eax
64ac1615:	75 e1                	jne    64ac15f8 <__fu0__rb_cObject+0x6f>
64ac1617:	85 c0                	test   %eax,%eax
64ac1619:	75 dd                	jne    64ac15f8 <__fu0__rb_cObject+0x6f>
64ac161b:	83 c4 34             	add    $0x34,%esp
64ac161e:	31 c0                	xor    %eax,%eax
64ac1620:	5b                   	pop    %ebx
64ac1621:	5e                   	pop    %esi
64ac1622:	c3                   	ret
64ac1623:	c7 44 24 04 03 00 00 	movl   $0x3,0x4(%esp)
64ac162a:	00 
64ac162b:	c7 04 24 64 e0 ac 64 	movl   $0x64ace064,(%esp)
64ac1632:	e8 09 9d 00 00       	call   64acb340 <_rb_intern2>
64ac1637:	a3 54 31 ad 64       	mov    %eax,0x64ad3154
64ac163c:	e9 43 ff ff ff       	jmp    64ac1584 <___gcc_deregister_frame+0x44>
64ac1641:	c7 44 24 04 02 00 00 	movl   $0x2,0x4(%esp)
64ac1648:	00 
64ac1649:	c7 04 24 68 e0 ac 64 	movl   $0x64ace068,(%esp)
64ac1650:	e8 eb 9c 00 00       	call   64acb340 <_rb_intern2>
64ac1655:	a3 50 31 ad 64       	mov    %eax,0x64ad3150
64ac165a:	e9 56 ff ff ff       	jmp    64ac15b5 <__fu0__rb_cObject+0x2c>
64ac165f:	90                   	nop

64ac1660 <_rgloader_get_machine_id>:
64ac1660:	53                   	push   %ebx
64ac1661:	83 ec 28             	sub    $0x28,%esp
64ac1664:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac166b:	00 
64ac166c:	c7 04 24 6b e0 ac 64 	movl   $0x64ace06b,(%esp)
64ac1673:	e8 88 91 00 00       	call   64aca800 <__gethwinfo>
64ac1678:	89 c3                	mov    %eax,%ebx
64ac167a:	b8 04 00 00 00       	mov    $0x4,%eax
64ac167f:	85 db                	test   %ebx,%ebx
64ac1681:	74 18                	je     64ac169b <_rgloader_get_machine_id+0x3b>
64ac1683:	89 1c 24             	mov    %ebx,(%esp)
64ac1686:	e8 45 9c 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac168b:	89 1c 24             	mov    %ebx,(%esp)
64ac168e:	89 44 24 1c          	mov    %eax,0x1c(%esp)
64ac1692:	e8 d1 9b 00 00       	call   64acb268 <_ruby_xfree>
64ac1697:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64ac169b:	83 c4 28             	add    $0x28,%esp
64ac169e:	5b                   	pop    %ebx
64ac169f:	c3                   	ret
64ac16a0:	57                   	push   %edi
64ac16a1:	56                   	push   %esi
64ac16a2:	53                   	push   %ebx
64ac16a3:	81 ec 30 02 00 00    	sub    $0x230,%esp
64ac16a9:	a1 40 d0 ac 64       	mov    0x64acd040,%eax
64ac16ae:	8b 9c 24 40 02 00 00 	mov    0x240(%esp),%ebx
64ac16b5:	8b 34 9d 8c 31 ad 64 	mov    0x64ad318c(,%ebx,4),%esi
64ac16bc:	85 f6                	test   %esi,%esi
64ac16be:	0f 44 35 8c 31 ad 64 	cmove  0x64ad318c,%esi
64ac16c5:	81 fb ff 00 00 00    	cmp    $0xff,%ebx
64ac16cb:	74 07                	je     64ac16d4 <_rgloader_get_machine_id+0x74>
64ac16cd:	8b 04 9d 40 d0 ac 64 	mov    0x64acd040(,%ebx,4),%eax
64ac16d4:	8d 94 24 44 02 00 00 	lea    0x244(%esp),%edx
64ac16db:	8d 7c 24 30          	lea    0x30(%esp),%edi
64ac16df:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac16e3:	c7 44 24 04 00 02 00 	movl   $0x200,0x4(%esp)
64ac16ea:	00 
64ac16eb:	89 54 24 0c          	mov    %edx,0xc(%esp)
64ac16ef:	89 3c 24             	mov    %edi,(%esp)
64ac16f2:	e8 29 ac 00 00       	call   64acc320 <___ms_vsnprintf>
64ac16f7:	85 f6                	test   %esi,%esi
64ac16f9:	74 48                	je     64ac1743 <_rgloader_get_machine_id+0xe3>
64ac16fb:	8d 5c 1b 01          	lea    0x1(%ebx,%ebx,1),%ebx
64ac16ff:	89 3c 24             	mov    %edi,(%esp)
64ac1702:	89 5c 24 28          	mov    %ebx,0x28(%esp)
64ac1706:	e8 c5 9b 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac170b:	89 34 24             	mov    %esi,(%esp)
64ac170e:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac1712:	e8 31 9c 00 00       	call   64acb348 <_rb_intern>
64ac1717:	8d 54 24 28          	lea    0x28(%esp),%edx
64ac171b:	c7 44 24 0c 02 00 00 	movl   $0x2,0xc(%esp)
64ac1722:	00 
64ac1723:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac1727:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac172e:	00 
64ac172f:	c7 04 24 a0 30 ad 64 	movl   $0x64ad30a0,(%esp)
64ac1736:	89 54 24 10          	mov    %edx,0x10(%esp)
64ac173a:	e8 59 9c 00 00       	call   64acb398 <_rb_funcallv_with_cc>
64ac173f:	85 c0                	test   %eax,%eax
64ac1741:	75 19                	jne    64ac175c <_rgloader_get_machine_id+0xfc>
64ac1743:	a1 98 d0 ac 64       	mov    0x64acd098,%eax
64ac1748:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac174c:	c7 44 24 04 6f e0 ac 	movl   $0x64ace06f,0x4(%esp)
64ac1753:	64 
64ac1754:	89 04 24             	mov    %eax,(%esp)
64ac1757:	e8 94 9b 00 00       	call   64acb2f0 <_rb_raise>
64ac175c:	83 3d 64 31 ad 64 00 	cmpl   $0x0,0x64ad3164
64ac1763:	74 0a                	je     64ac176f <_rgloader_get_machine_id+0x10f>
64ac1765:	c7 05 64 31 ad 64 00 	movl   $0x0,0x64ad3164
64ac176c:	00 00 00 
64ac176f:	c7 05 80 31 ad 64 00 	movl   $0x0,0x64ad3180
64ac1776:	00 00 00 
64ac1779:	c7 05 88 31 ad 64 00 	movl   $0x0,0x64ad3188
64ac1780:	00 00 00 
64ac1783:	bb 8c 31 ad 64       	mov    $0x64ad318c,%ebx
64ac1788:	c7 05 e4 31 ad 64 00 	movl   $0x0,0x64ad31e4
64ac178f:	00 00 00 
64ac1792:	c7 05 e8 31 ad 64 00 	movl   $0x0,0x64ad31e8
64ac1799:	00 00 00 
64ac179c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac17a0:	8b 03                	mov    (%ebx),%eax
64ac17a2:	85 c0                	test   %eax,%eax
64ac17a4:	74 0e                	je     64ac17b4 <_rgloader_get_machine_id+0x154>
64ac17a6:	89 04 24             	mov    %eax,(%esp)
64ac17a9:	e8 ba 9a 00 00       	call   64acb268 <_ruby_xfree>
64ac17ae:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
64ac17b4:	83 c3 04             	add    $0x4,%ebx
64ac17b7:	81 fb e4 31 ad 64    	cmp    $0x64ad31e4,%ebx
64ac17bd:	75 e1                	jne    64ac17a0 <_rgloader_get_machine_id+0x140>
64ac17bf:	a1 ec 31 ad 64       	mov    0x64ad31ec,%eax
64ac17c4:	85 c0                	test   %eax,%eax
64ac17c6:	74 12                	je     64ac17da <_rgloader_get_machine_id+0x17a>
64ac17c8:	89 04 24             	mov    %eax,(%esp)
64ac17cb:	e8 98 9a 00 00       	call   64acb268 <_ruby_xfree>
64ac17d0:	c7 05 ec 31 ad 64 00 	movl   $0x0,0x64ad31ec
64ac17d7:	00 00 00 
64ac17da:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
64ac17e1:	e8 9a 9a 00 00       	call   64acb280 <_ruby_stop>
64ac17e6:	8d 76 00             	lea    0x0(%esi),%esi
64ac17e9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac17f0 <_rgloader_check_version>:
64ac17f0:	83 ec 1c             	sub    $0x1c,%esp
64ac17f3:	8b 44 24 24          	mov    0x24(%esp),%eax
64ac17f7:	f7 00 00 20 00 00    	testl  $0x2000,(%eax)
64ac17fd:	75 21                	jne    64ac1820 <_rgloader_check_version+0x30>
64ac17ff:	83 c0 08             	add    $0x8,%eax
64ac1802:	c7 44 24 04 72 e0 ac 	movl   $0x64ace072,0x4(%esp)
64ac1809:	64 
64ac180a:	89 04 24             	mov    %eax,(%esp)
64ac180d:	e8 6e 91 00 00       	call   64aca980 <_version_compare>
64ac1812:	85 c0                	test   %eax,%eax
64ac1814:	0f 9e c0             	setle  %al
64ac1817:	83 c4 1c             	add    $0x1c,%esp
64ac181a:	0f b6 c0             	movzbl %al,%eax
64ac181d:	01 c0                	add    %eax,%eax
64ac181f:	c3                   	ret
64ac1820:	8b 40 0c             	mov    0xc(%eax),%eax
64ac1823:	eb dd                	jmp    64ac1802 <_rgloader_check_version+0x12>
64ac1825:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac1829:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac1830 <_rgloader_get_const>:
64ac1830:	57                   	push   %edi
64ac1831:	56                   	push   %esi
64ac1832:	53                   	push   %ebx
64ac1833:	83 ec 30             	sub    $0x30,%esp
64ac1836:	8b 5c 24 40          	mov    0x40(%esp),%ebx
64ac183a:	e8 99 9a 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac183f:	89 04 24             	mov    %eax,(%esp)
64ac1842:	e8 89 9a 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac1847:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac184b:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac1850:	89 04 24             	mov    %eax,(%esp)
64ac1853:	e8 18 9b 00 00       	call   64acb370 <_rb_hash_aref>
64ac1858:	89 c6                	mov    %eax,%esi
64ac185a:	e8 b9 9a 00 00       	call   64acb318 <_rb_keyword_given_p>
64ac185f:	85 c0                	test   %eax,%eax
64ac1861:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%esp)
64ac1868:	00 
64ac1869:	0f 84 91 00 00 00    	je     64ac1900 <_rgloader_get_const+0xd0>
64ac186f:	85 db                	test   %ebx,%ebx
64ac1871:	0f 88 10 01 00 00    	js     64ac1987 <_rgloader_get_const+0x157>
64ac1877:	74 18                	je     64ac1891 <_rgloader_get_const+0x61>
64ac1879:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac187d:	83 fb 01             	cmp    $0x1,%ebx
64ac1880:	8b 38                	mov    (%eax),%edi
64ac1882:	0f 8f ec 00 00 00    	jg     64ac1974 <_rgloader_get_const+0x144>
64ac1888:	83 fb 01             	cmp    $0x1,%ebx
64ac188b:	0f 84 a0 00 00 00    	je     64ac1931 <_rgloader_get_const+0x101>
64ac1891:	83 fe 04             	cmp    $0x4,%esi
64ac1894:	a1 5c 31 ad 64       	mov    0x64ad315c,%eax
64ac1899:	74 36                	je     64ac18d1 <_rgloader_get_const+0xa1>
64ac189b:	a1 90 30 ad 64       	mov    0x64ad3090,%eax
64ac18a0:	89 74 24 2c          	mov    %esi,0x2c(%esp)
64ac18a4:	85 c0                	test   %eax,%eax
64ac18a6:	74 38                	je     64ac18e0 <_rgloader_get_const+0xb0>
64ac18a8:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac18ac:	a1 5c 31 ad 64       	mov    0x64ad315c,%eax
64ac18b1:	8d 54 24 2c          	lea    0x2c(%esp),%edx
64ac18b5:	c7 44 24 0c 01 00 00 	movl   $0x1,0xc(%esp)
64ac18bc:	00 
64ac18bd:	c7 04 24 40 30 ad 64 	movl   $0x64ad3040,(%esp)
64ac18c4:	89 54 24 10          	mov    %edx,0x10(%esp)
64ac18c8:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac18cc:	e8 c7 9a 00 00       	call   64acb398 <_rb_funcallv_with_cc>
64ac18d1:	83 c4 30             	add    $0x30,%esp
64ac18d4:	5b                   	pop    %ebx
64ac18d5:	5e                   	pop    %esi
64ac18d6:	5f                   	pop    %edi
64ac18d7:	c3                   	ret
64ac18d8:	90                   	nop
64ac18d9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac18e0:	c7 44 24 04 05 00 00 	movl   $0x5,0x4(%esp)
64ac18e7:	00 
64ac18e8:	c7 04 24 78 e0 ac 64 	movl   $0x64ace078,(%esp)
64ac18ef:	e8 4c 9a 00 00       	call   64acb340 <_rb_intern2>
64ac18f4:	a3 90 30 ad 64       	mov    %eax,0x64ad3090
64ac18f9:	eb ad                	jmp    64ac18a8 <_rgloader_get_const+0x78>
64ac18fb:	90                   	nop
64ac18fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac1900:	e8 eb 9a 00 00       	call   64acb3f0 <_rb_empty_keyword_given_p>
64ac1905:	85 db                	test   %ebx,%ebx
64ac1907:	78 6b                	js     64ac1974 <_rgloader_get_const+0x144>
64ac1909:	8b 44 24 2c          	mov    0x2c(%esp),%eax
64ac190d:	75 51                	jne    64ac1960 <_rgloader_get_const+0x130>
64ac190f:	85 c0                	test   %eax,%eax
64ac1911:	0f 84 7a ff ff ff    	je     64ac1891 <_rgloader_get_const+0x61>
64ac1917:	bf 04 00 00 00       	mov    $0x4,%edi
64ac191c:	8d 44 24 2c          	lea    0x2c(%esp),%eax
64ac1920:	89 04 24             	mov    %eax,(%esp)
64ac1923:	e8 80 9a 00 00       	call   64acb3a8 <_rb_free_tmp_buffer>
64ac1928:	83 fb 01             	cmp    $0x1,%ebx
64ac192b:	0f 85 60 ff ff ff    	jne    64ac1891 <_rgloader_get_const+0x61>
64ac1931:	a1 5c 31 ad 64       	mov    0x64ad315c,%eax
64ac1936:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac193a:	89 04 24             	mov    %eax,(%esp)
64ac193d:	e8 2e 9a 00 00       	call   64acb370 <_rb_hash_aref>
64ac1942:	83 f8 04             	cmp    $0x4,%eax
64ac1945:	75 8a                	jne    64ac18d1 <_rgloader_get_const+0xa1>
64ac1947:	83 fe 04             	cmp    $0x4,%esi
64ac194a:	74 85                	je     64ac18d1 <_rgloader_get_const+0xa1>
64ac194c:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac1950:	89 34 24             	mov    %esi,(%esp)
64ac1953:	e8 18 9a 00 00       	call   64acb370 <_rb_hash_aref>
64ac1958:	e9 74 ff ff ff       	jmp    64ac18d1 <_rgloader_get_const+0xa1>
64ac195d:	8d 76 00             	lea    0x0(%esi),%esi
64ac1960:	8b 4c 24 44          	mov    0x44(%esp),%ecx
64ac1964:	83 fb 01             	cmp    $0x1,%ebx
64ac1967:	8b 39                	mov    (%ecx),%edi
64ac1969:	7f 09                	jg     64ac1974 <_rgloader_get_const+0x144>
64ac196b:	85 c0                	test   %eax,%eax
64ac196d:	75 ad                	jne    64ac191c <_rgloader_get_const+0xec>
64ac196f:	e9 14 ff ff ff       	jmp    64ac1888 <_rgloader_get_const+0x58>
64ac1974:	83 7c 24 2c 00       	cmpl   $0x0,0x2c(%esp)
64ac1979:	74 0c                	je     64ac1987 <_rgloader_get_const+0x157>
64ac197b:	8d 44 24 2c          	lea    0x2c(%esp),%eax
64ac197f:	89 04 24             	mov    %eax,(%esp)
64ac1982:	e8 21 9a 00 00       	call   64acb3a8 <_rb_free_tmp_buffer>
64ac1987:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac198e:	00 
64ac198f:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac1996:	00 
64ac1997:	89 1c 24             	mov    %ebx,(%esp)
64ac199a:	e8 21 9a 00 00       	call   64acb3c0 <_rb_error_arity>
64ac199f:	90                   	nop
64ac19a0:	83 ec 1c             	sub    $0x1c,%esp
64ac19a3:	c7 05 04 32 ad 64 03 	movl   $0x3,0x64ad3204
64ac19aa:	00 00 00 
64ac19ad:	c7 04 24 80 e0 ac 64 	movl   $0x64ace080,(%esp)
64ac19b4:	e8 ff 99 00 00       	call   64acb3b8 <_rb_fatal>
64ac19b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac19c0:	55                   	push   %ebp
64ac19c1:	57                   	push   %edi
64ac19c2:	56                   	push   %esi
64ac19c3:	53                   	push   %ebx
64ac19c4:	83 ec 2c             	sub    $0x2c,%esp
64ac19c7:	a1 ec 31 ad 64       	mov    0x64ad31ec,%eax
64ac19cc:	85 c0                	test   %eax,%eax
64ac19ce:	0f 84 cc 00 00 00    	je     64ac1aa0 <_rgloader_get_const+0x270>
64ac19d4:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac19db:	00 
64ac19dc:	c7 04 24 6b e0 ac 64 	movl   $0x64ace06b,(%esp)
64ac19e3:	e8 18 8e 00 00       	call   64aca800 <__gethwinfo>
64ac19e8:	85 c0                	test   %eax,%eax
64ac19ea:	89 c6                	mov    %eax,%esi
64ac19ec:	0f 84 ae 00 00 00    	je     64ac1aa0 <_rgloader_get_const+0x270>
64ac19f2:	a1 ec 31 ad 64       	mov    0x64ad31ec,%eax
64ac19f7:	8d 7c 24 10          	lea    0x10(%esp),%edi
64ac19fb:	89 04 24             	mov    %eax,(%esp)
64ac19fe:	e8 f5 a9 00 00       	call   64acc3f8 <_strlen>
64ac1a03:	89 34 24             	mov    %esi,(%esp)
64ac1a06:	89 c3                	mov    %eax,%ebx
64ac1a08:	e8 eb a9 00 00       	call   64acc3f8 <_strlen>
64ac1a0d:	8d 6c 03 11          	lea    0x11(%ebx,%eax,1),%ebp
64ac1a11:	89 2c 24             	mov    %ebp,(%esp)
64ac1a14:	e8 47 98 00 00       	call   64acb260 <_ruby_xmalloc>
64ac1a19:	89 c3                	mov    %eax,%ebx
64ac1a1b:	c7 00 47 33 6e 69    	movl   $0x696e3347,(%eax)
64ac1a21:	c7 40 04 59 6e 4e 33 	movl   $0x334e6e59,0x4(%eax)
64ac1a28:	c7 40 08 62 30 32 6e 	movl   $0x6e323062,0x8(%eax)
64ac1a2f:	c7 40 0c 33 39 6e 62 	movl   $0x626e3933,0xc(%eax)
64ac1a36:	c6 40 10 00          	movb   $0x0,0x10(%eax)
64ac1a3a:	a1 ec 31 ad 64       	mov    0x64ad31ec,%eax
64ac1a3f:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac1a43:	8d 43 10             	lea    0x10(%ebx),%eax
64ac1a46:	89 04 24             	mov    %eax,(%esp)
64ac1a49:	e8 b2 a9 00 00       	call   64acc400 <_strcpy>
64ac1a4e:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac1a52:	89 1c 24             	mov    %ebx,(%esp)
64ac1a55:	e8 b6 a9 00 00       	call   64acc410 <_strcat>
64ac1a5a:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac1a5e:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac1a62:	89 1c 24             	mov    %ebx,(%esp)
64ac1a65:	e8 76 80 00 00       	call   64ac9ae0 <_md5_encode>
64ac1a6a:	89 3c 24             	mov    %edi,(%esp)
64ac1a6d:	c7 44 24 04 10 00 00 	movl   $0x10,0x4(%esp)
64ac1a74:	00 
64ac1a75:	e8 96 8e 00 00       	call   64aca910 <_bin2hex>
64ac1a7a:	85 c0                	test   %eax,%eax
64ac1a7c:	89 c7                	mov    %eax,%edi
64ac1a7e:	74 24                	je     64ac1aa4 <_rgloader_get_const+0x274>
64ac1a80:	89 34 24             	mov    %esi,(%esp)
64ac1a83:	e8 e0 97 00 00       	call   64acb268 <_ruby_xfree>
64ac1a88:	89 1c 24             	mov    %ebx,(%esp)
64ac1a8b:	e8 d8 97 00 00       	call   64acb268 <_ruby_xfree>
64ac1a90:	83 c4 2c             	add    $0x2c,%esp
64ac1a93:	89 f8                	mov    %edi,%eax
64ac1a95:	5b                   	pop    %ebx
64ac1a96:	5e                   	pop    %esi
64ac1a97:	5f                   	pop    %edi
64ac1a98:	5d                   	pop    %ebp
64ac1a99:	c3                   	ret
64ac1a9a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac1aa0:	31 ff                	xor    %edi,%edi
64ac1aa2:	eb ec                	jmp    64ac1a90 <_rgloader_get_const+0x260>
64ac1aa4:	e8 f7 fe ff ff       	call   64ac19a0 <_rgloader_get_const+0x170>
64ac1aa9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

64ac1ab0 <_rgloader_get_verification_id>:
64ac1ab0:	53                   	push   %ebx
64ac1ab1:	83 ec 28             	sub    $0x28,%esp
64ac1ab4:	e8 07 ff ff ff       	call   64ac19c0 <_rgloader_get_const+0x190>
64ac1ab9:	89 c3                	mov    %eax,%ebx
64ac1abb:	b8 04 00 00 00       	mov    $0x4,%eax
64ac1ac0:	85 db                	test   %ebx,%ebx
64ac1ac2:	74 18                	je     64ac1adc <_rgloader_get_verification_id+0x2c>
64ac1ac4:	89 1c 24             	mov    %ebx,(%esp)
64ac1ac7:	e8 04 98 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac1acc:	89 1c 24             	mov    %ebx,(%esp)
64ac1acf:	89 44 24 1c          	mov    %eax,0x1c(%esp)
64ac1ad3:	e8 90 97 00 00       	call   64acb268 <_ruby_xfree>
64ac1ad8:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64ac1adc:	83 c4 28             	add    $0x28,%esp
64ac1adf:	5b                   	pop    %ebx
64ac1ae0:	c3                   	ret
64ac1ae1:	eb 0d                	jmp    64ac1af0 <_rgloader_get_mac_addresses>
64ac1ae3:	90                   	nop
64ac1ae4:	90                   	nop
64ac1ae5:	90                   	nop
64ac1ae6:	90                   	nop
64ac1ae7:	90                   	nop
64ac1ae8:	90                   	nop
64ac1ae9:	90                   	nop
64ac1aea:	90                   	nop
64ac1aeb:	90                   	nop
64ac1aec:	90                   	nop
64ac1aed:	90                   	nop
64ac1aee:	90                   	nop
64ac1aef:	90                   	nop

64ac1af0 <_rgloader_get_mac_addresses>:
64ac1af0:	55                   	push   %ebp
64ac1af1:	57                   	push   %edi
64ac1af2:	56                   	push   %esi
64ac1af3:	53                   	push   %ebx
64ac1af4:	83 ec 4c             	sub    $0x4c,%esp
64ac1af7:	c7 04 24 c0 00 00 00 	movl   $0xc0,(%esp)
64ac1afe:	c6 44 24 3f 00       	movb   $0x0,0x3f(%esp)
64ac1b03:	e8 58 97 00 00       	call   64acb260 <_ruby_xmalloc>
64ac1b08:	c7 44 24 04 20 00 00 	movl   $0x20,0x4(%esp)
64ac1b0f:	00 
64ac1b10:	89 04 24             	mov    %eax,(%esp)
64ac1b13:	89 c3                	mov    %eax,%ebx
64ac1b15:	e8 c6 84 00 00       	call   64ac9fe0 <_get_mac_addresses>
64ac1b1a:	89 c7                	mov    %eax,%edi
64ac1b1c:	89 04 24             	mov    %eax,(%esp)
64ac1b1f:	89 44 24 1c          	mov    %eax,0x1c(%esp)
64ac1b23:	e8 48 99 00 00       	call   64acb470 <_rb_ary_new_capa>
64ac1b28:	85 ff                	test   %edi,%edi
64ac1b2a:	89 44 24 18          	mov    %eax,0x18(%esp)
64ac1b2e:	74 67                	je     64ac1b97 <_rgloader_get_mac_addresses+0xa7>
64ac1b30:	31 f6                	xor    %esi,%esi
64ac1b32:	bd 01 00 00 00       	mov    $0x1,%ebp
64ac1b37:	8d 7c 24 2e          	lea    0x2e(%esp),%edi
64ac1b3b:	eb 06                	jmp    64ac1b43 <_rgloader_get_mac_addresses+0x53>
64ac1b3d:	8d 76 00             	lea    0x0(%esi),%esi
64ac1b40:	83 c5 01             	add    $0x1,%ebp
64ac1b43:	83 fd 01             	cmp    $0x1,%ebp
64ac1b46:	74 5b                	je     64ac1ba3 <_rgloader_get_mac_addresses+0xb3>
64ac1b48:	0f b6 44 2b ff       	movzbl -0x1(%ebx,%ebp,1),%eax
64ac1b4d:	c6 07 3a             	movb   $0x3a,(%edi)
64ac1b50:	c7 44 24 04 be e0 ac 	movl   $0x64ace0be,0x4(%esp)
64ac1b57:	64 
64ac1b58:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac1b5c:	8d 47 01             	lea    0x1(%edi),%eax
64ac1b5f:	83 c7 03             	add    $0x3,%edi
64ac1b62:	89 04 24             	mov    %eax,(%esp)
64ac1b65:	e8 b6 a8 00 00       	call   64acc420 <_sprintf>
64ac1b6a:	83 fd 06             	cmp    $0x6,%ebp
64ac1b6d:	75 d1                	jne    64ac1b40 <_rgloader_get_mac_addresses+0x50>
64ac1b6f:	8d 44 24 2e          	lea    0x2e(%esp),%eax
64ac1b73:	83 c6 01             	add    $0x1,%esi
64ac1b76:	83 c3 06             	add    $0x6,%ebx
64ac1b79:	89 04 24             	mov    %eax,(%esp)
64ac1b7c:	e8 4f 97 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac1b81:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac1b85:	8b 44 24 18          	mov    0x18(%esp),%eax
64ac1b89:	89 04 24             	mov    %eax,(%esp)
64ac1b8c:	e8 cf 98 00 00       	call   64acb460 <_rb_ary_push>
64ac1b91:	39 74 24 1c          	cmp    %esi,0x1c(%esp)
64ac1b95:	75 9b                	jne    64ac1b32 <_rgloader_get_mac_addresses+0x42>
64ac1b97:	8b 44 24 18          	mov    0x18(%esp),%eax
64ac1b9b:	83 c4 4c             	add    $0x4c,%esp
64ac1b9e:	5b                   	pop    %ebx
64ac1b9f:	5e                   	pop    %esi
64ac1ba0:	5f                   	pop    %edi
64ac1ba1:	5d                   	pop    %ebp
64ac1ba2:	c3                   	ret
64ac1ba3:	0f b6 03             	movzbl (%ebx),%eax
64ac1ba6:	89 3c 24             	mov    %edi,(%esp)
64ac1ba9:	83 c7 02             	add    $0x2,%edi
64ac1bac:	c7 44 24 04 be e0 ac 	movl   $0x64ace0be,0x4(%esp)
64ac1bb3:	64 
64ac1bb4:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac1bb8:	e8 63 a8 00 00       	call   64acc420 <_sprintf>
64ac1bbd:	eb 81                	jmp    64ac1b40 <_rgloader_get_mac_addresses+0x50>
64ac1bbf:	90                   	nop
64ac1bc0:	53                   	push   %ebx
64ac1bc1:	83 ec 18             	sub    $0x18,%esp
64ac1bc4:	a1 64 31 ad 64       	mov    0x64ad3164,%eax
64ac1bc9:	85 c0                	test   %eax,%eax
64ac1bcb:	74 0a                	je     64ac1bd7 <_rgloader_get_mac_addresses+0xe7>
64ac1bcd:	c7 05 64 31 ad 64 00 	movl   $0x0,0x64ad3164
64ac1bd4:	00 00 00 
64ac1bd7:	c7 05 80 31 ad 64 00 	movl   $0x0,0x64ad3180
64ac1bde:	00 00 00 
64ac1be1:	c7 05 88 31 ad 64 00 	movl   $0x0,0x64ad3188
64ac1be8:	00 00 00 
64ac1beb:	bb 8c 31 ad 64       	mov    $0x64ad318c,%ebx
64ac1bf0:	c7 05 e4 31 ad 64 00 	movl   $0x0,0x64ad31e4
64ac1bf7:	00 00 00 
64ac1bfa:	c7 05 e8 31 ad 64 00 	movl   $0x0,0x64ad31e8
64ac1c01:	00 00 00 
64ac1c04:	8b 03                	mov    (%ebx),%eax
64ac1c06:	85 c0                	test   %eax,%eax
64ac1c08:	74 0e                	je     64ac1c18 <_rgloader_get_mac_addresses+0x128>
64ac1c0a:	89 04 24             	mov    %eax,(%esp)
64ac1c0d:	e8 56 96 00 00       	call   64acb268 <_ruby_xfree>
64ac1c12:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
64ac1c18:	83 c3 04             	add    $0x4,%ebx
64ac1c1b:	81 fb e4 31 ad 64    	cmp    $0x64ad31e4,%ebx
64ac1c21:	75 e1                	jne    64ac1c04 <_rgloader_get_mac_addresses+0x114>
64ac1c23:	a1 ec 31 ad 64       	mov    0x64ad31ec,%eax
64ac1c28:	85 c0                	test   %eax,%eax
64ac1c2a:	74 12                	je     64ac1c3e <_rgloader_get_mac_addresses+0x14e>
64ac1c2c:	89 04 24             	mov    %eax,(%esp)
64ac1c2f:	e8 34 96 00 00       	call   64acb268 <_ruby_xfree>
64ac1c34:	c7 05 ec 31 ad 64 00 	movl   $0x0,0x64ad31ec
64ac1c3b:	00 00 00 
64ac1c3e:	83 c4 18             	add    $0x18,%esp
64ac1c41:	5b                   	pop    %ebx
64ac1c42:	c3                   	ret
64ac1c43:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac1c49:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac1c50:	56                   	push   %esi
64ac1c51:	53                   	push   %ebx
64ac1c52:	83 ec 34             	sub    $0x34,%esp
64ac1c55:	a1 54 31 ad 64       	mov    0x64ad3154,%eax
64ac1c5a:	85 c0                	test   %eax,%eax
64ac1c5c:	0f 84 ce 00 00 00    	je     64ac1d30 <__fu1__rb_cObject+0xc9>
64ac1c62:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac1c66:	a1                   	.byte 0xa1

64ac1c67 <__fu1__rb_cObject>:
64ac1c67:	50                   	push   %eax
64ac1c68:	54                   	push   %esp
64ac1c69:	ad                   	lods   %ds:(%esi),%eax
64ac1c6a:	64 89 04 24          	mov    %eax,%fs:(%esp)
64ac1c6e:	e8 ad 97 00 00       	call   64acb420 <_rb_const_get>
64ac1c73:	83 f8 04             	cmp    $0x4,%eax
64ac1c76:	89 c3                	mov    %eax,%ebx
64ac1c78:	0f 84 9b 00 00 00    	je     64ac1d19 <__fu1__rb_cObject+0xb2>
64ac1c7e:	c7 04 24 c3 e0 ac 64 	movl   $0x64ace0c3,(%esp)
64ac1c85:	e8 46 96 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac1c8a:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac1c8e:	a1 50 31 ad 64       	mov    0x64ad3150,%eax
64ac1c93:	85 c0                	test   %eax,%eax
64ac1c95:	0f 84 b5 00 00 00    	je     64ac1d50 <__fu1__rb_cObject+0xe9>
64ac1c9b:	8d 74 24 2c          	lea    0x2c(%esp),%esi
64ac1c9f:	c7 44 24 0c 01 00 00 	movl   $0x1,0xc(%esp)
64ac1ca6:	00 
64ac1ca7:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac1cab:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac1caf:	c7 04 24 00 31 ad 64 	movl   $0x64ad3100,(%esp)
64ac1cb6:	89 74 24 10          	mov    %esi,0x10(%esp)
64ac1cba:	e8 d9 96 00 00       	call   64acb398 <_rb_funcallv_with_cc>
64ac1cbf:	83 f8 04             	cmp    $0x4,%eax
64ac1cc2:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac1cc6:	74 51                	je     64ac1d19 <__fu1__rb_cObject+0xb2>
64ac1cc8:	a8 03                	test   $0x3,%al
64ac1cca:	74 49                	je     64ac1d15 <__fu1__rb_cObject+0xae>
64ac1ccc:	89 c2                	mov    %eax,%edx
64ac1cce:	83 e2 fb             	and    $0xfffffffb,%edx
64ac1cd1:	83 fa 02             	cmp    $0x2,%edx
64ac1cd4:	74 43                	je     64ac1d19 <__fu1__rb_cObject+0xb2>
64ac1cd6:	a8 01                	test   $0x1,%al
64ac1cd8:	75 3f                	jne    64ac1d19 <__fu1__rb_cObject+0xb2>
64ac1cda:	3c 0e                	cmp    $0xe,%al
64ac1cdc:	74 3b                	je     64ac1d19 <__fu1__rb_cObject+0xb2>
64ac1cde:	8b 00                	mov    (%eax),%eax
64ac1ce0:	83 e0 1f             	and    $0x1f,%eax
64ac1ce3:	83 f8 05             	cmp    $0x5,%eax
64ac1ce6:	75 31                	jne    64ac1d19 <__fu1__rb_cObject+0xb2>
64ac1ce8:	89 34 24             	mov    %esi,(%esp)
64ac1ceb:	e8 d8 95 00 00       	call   64acb2c8 <_rb_string_value_cstr>
64ac1cf0:	85 c0                	test   %eax,%eax
64ac1cf2:	89 c3                	mov    %eax,%ebx
64ac1cf4:	74 23                	je     64ac1d19 <__fu1__rb_cObject+0xb2>
64ac1cf6:	c7 44 24 04 3a 00 00 	movl   $0x3a,0x4(%esp)
64ac1cfd:	00 
64ac1cfe:	89 1c 24             	mov    %ebx,(%esp)
64ac1d01:	e8 02 a7 00 00       	call   64acc408 <_strchr>
64ac1d06:	85 c0                	test   %eax,%eax
64ac1d08:	74 03                	je     64ac1d0d <__fu1__rb_cObject+0xa6>
64ac1d0a:	c6 00 00             	movb   $0x0,(%eax)
64ac1d0d:	83 c4 34             	add    $0x34,%esp
64ac1d10:	89 d8                	mov    %ebx,%eax
64ac1d12:	5b                   	pop    %ebx
64ac1d13:	5e                   	pop    %esi
64ac1d14:	c3                   	ret
64ac1d15:	85 c0                	test   %eax,%eax
64ac1d17:	75 c5                	jne    64ac1cde <__fu1__rb_cObject+0x77>
64ac1d19:	b8 cf e0 ac 64       	mov    $0x64ace0cf,%eax
64ac1d1e:	e8 4d f8 ff ff       	call   64ac1570 <___gcc_deregister_frame+0x30>
64ac1d23:	85 c0                	test   %eax,%eax
64ac1d25:	89 c3                	mov    %eax,%ebx
64ac1d27:	74 e4                	je     64ac1d0d <__fu1__rb_cObject+0xa6>
64ac1d29:	eb cb                	jmp    64ac1cf6 <__fu1__rb_cObject+0x8f>
64ac1d2b:	90                   	nop
64ac1d2c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac1d30:	c7 44 24 04 03 00 00 	movl   $0x3,0x4(%esp)
64ac1d37:	00 
64ac1d38:	c7 04 24 64 e0 ac 64 	movl   $0x64ace064,(%esp)
64ac1d3f:	e8 fc 95 00 00       	call   64acb340 <_rb_intern2>
64ac1d44:	a3 54 31 ad 64       	mov    %eax,0x64ad3154
64ac1d49:	e9 14 ff ff ff       	jmp    64ac1c62 <_rgloader_get_mac_addresses+0x172>
64ac1d4e:	66 90                	xchg   %ax,%ax
64ac1d50:	c7 44 24 04 02 00 00 	movl   $0x2,0x4(%esp)
64ac1d57:	00 
64ac1d58:	c7 04 24 68 e0 ac 64 	movl   $0x64ace068,(%esp)
64ac1d5f:	e8 dc 95 00 00       	call   64acb340 <_rb_intern2>
64ac1d64:	a3 50 31 ad 64       	mov    %eax,0x64ad3150
64ac1d69:	e9 2d ff ff ff       	jmp    64ac1c9b <__fu1__rb_cObject+0x34>
64ac1d6e:	66 90                	xchg   %ax,%ax

64ac1d70 <_rgloader_load>:
64ac1d70:	55                   	push   %ebp
64ac1d71:	57                   	push   %edi
64ac1d72:	b8 ec 14 00 00       	mov    $0x14ec,%eax
64ac1d77:	56                   	push   %esi
64ac1d78:	53                   	push   %ebx
64ac1d79:	e8 52 a5 00 00       	call   64acc2d0 <___chkstk_ms>
64ac1d7e:	bd 08 00 00 00       	mov    $0x8,%ebp
64ac1d83:	29 c4                	sub    %eax,%esp
64ac1d85:	8d 84 24 84 00 00 00 	lea    0x84(%esp),%eax
64ac1d8c:	c7 44 24 04 dc e0 ac 	movl   $0x64ace0dc,0x4(%esp)
64ac1d93:	64 
64ac1d94:	c7 44 24 7c 00 00 00 	movl   $0x0,0x7c(%esp)
64ac1d9b:	00 
64ac1d9c:	c7 84 24 80 00 00 00 	movl   $0x0,0x80(%esp)
64ac1da3:	00 00 00 00 
64ac1da7:	c7 84 24 84 00 00 00 	movl   $0x0,0x84(%esp)
64ac1dae:	00 00 00 00 
64ac1db2:	89 44 24 10          	mov    %eax,0x10(%esp)
64ac1db6:	8d 84 24 80 00 00 00 	lea    0x80(%esp),%eax
64ac1dbd:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac1dc1:	8d 44 24 7c          	lea    0x7c(%esp),%eax
64ac1dc5:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac1dc9:	a1 58 31 ad 64       	mov    0x64ad3158,%eax
64ac1dce:	89 04 24             	mov    %eax,(%esp)
64ac1dd1:	e8 42 a6 00 00       	call   64acc418 <_sscanf>
64ac1dd6:	6b 94 24 80 00 00 00 	imul   $0x64,0x80(%esp),%edx
64ac1ddd:	64 
64ac1dde:	69 44 24 7c 10 27 00 	imul   $0x2710,0x7c(%esp),%eax
64ac1de5:	00 
64ac1de6:	83 05 64 31 ad 64 01 	addl   $0x1,0x64ad3164
64ac1ded:	01 d0                	add    %edx,%eax
64ac1def:	03 84 24 84 00 00 00 	add    0x84(%esp),%eax
64ac1df6:	a3 00 32 ad 64       	mov    %eax,0x64ad3200
64ac1dfb:	8d 84 24 04 15 00 00 	lea    0x1504(%esp),%eax
64ac1e02:	89 04 24             	mov    %eax,(%esp)
64ac1e05:	e8 be 94 00 00       	call   64acb2c8 <_rb_string_value_cstr>
64ac1e0a:	89 04 24             	mov    %eax,(%esp)
64ac1e0d:	89 c6                	mov    %eax,%esi
64ac1e0f:	e8 e4 a5 00 00       	call   64acc3f8 <_strlen>
64ac1e14:	89 04 24             	mov    %eax,(%esp)
64ac1e17:	89 c7                	mov    %eax,%edi
64ac1e19:	e8 42 4e 00 00       	call   64ac6c60 <__base64_decodesize>
64ac1e1e:	8d 58 ff             	lea    -0x1(%eax),%ebx
64ac1e21:	83 e3 f8             	and    $0xfffffff8,%ebx
64ac1e24:	83 c3 16             	add    $0x16,%ebx
64ac1e27:	89 1c 24             	mov    %ebx,(%esp)
64ac1e2a:	e8 31 94 00 00       	call   64acb260 <_ruby_xmalloc>
64ac1e2f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
64ac1e33:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac1e3a:	00 
64ac1e3b:	89 c3                	mov    %eax,%ebx
64ac1e3d:	89 04 24             	mov    %eax,(%esp)
64ac1e40:	89 44 24 5c          	mov    %eax,0x5c(%esp)
64ac1e44:	e8 df a5 00 00       	call   64acc428 <_memset>
64ac1e49:	89 d8                	mov    %ebx,%eax
64ac1e4b:	89 34 24             	mov    %esi,(%esp)
64ac1e4e:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac1e52:	83 e0 07             	and    $0x7,%eax
64ac1e55:	29 c5                	sub    %eax,%ebp
64ac1e57:	85 c0                	test   %eax,%eax
64ac1e59:	b8 00 00 00 00       	mov    $0x0,%eax
64ac1e5e:	0f 44 e8             	cmove  %eax,%ebp
64ac1e61:	31 f6                	xor    %esi,%esi
64ac1e63:	01 dd                	add    %ebx,%ebp
64ac1e65:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac1e69:	89 6c 24 30          	mov    %ebp,0x30(%esp)
64ac1e6d:	e8 be 4f 00 00       	call   64ac6e30 <__base64_decode>
64ac1e72:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
64ac1e79:	00 
64ac1e7a:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac1e7e:	89 2c 24             	mov    %ebp,(%esp)
64ac1e81:	89 44 24 34          	mov    %eax,0x34(%esp)
64ac1e85:	e8 56 2b 00 00       	call   64ac49e0 <_mstream_open_ex>
64ac1e8a:	c7 44 24 38 00 00 00 	movl   $0x0,0x38(%esp)
64ac1e91:	00 
64ac1e92:	89 c3                	mov    %eax,%ebx
64ac1e94:	c7 44 24 44 00 00 00 	movl   $0x0,0x44(%esp)
64ac1e9b:	00 
64ac1e9c:	c7 44 24 40 00 00 00 	movl   $0x0,0x40(%esp)
64ac1ea3:	00 
64ac1ea4:	c7 44 24 58 00 00 00 	movl   $0x0,0x58(%esp)
64ac1eab:	00 
64ac1eac:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%esp)
64ac1eb3:	00 
64ac1eb4:	89 1c 24             	mov    %ebx,(%esp)
64ac1eb7:	e8 d4 31 00 00       	call   64ac5090 <__decode_char>
64ac1ebc:	3c ff                	cmp    $0xff,%al
64ac1ebe:	0f 84 7c 01 00 00    	je     64ac2040 <_rgloader_load+0x2d0>
64ac1ec4:	3c 02                	cmp    $0x2,%al
64ac1ec6:	0f 84 a4 00 00 00    	je     64ac1f70 <_rgloader_load+0x200>
64ac1ecc:	76 52                	jbe    64ac1f20 <_rgloader_load+0x1b0>
64ac1ece:	3c 04                	cmp    $0x4,%al
64ac1ed0:	0f 84 ba 00 00 00    	je     64ac1f90 <_rgloader_load+0x220>
64ac1ed6:	72 78                	jb     64ac1f50 <_rgloader_load+0x1e0>
64ac1ed8:	3c 80                	cmp    $0x80,%al
64ac1eda:	75 21                	jne    64ac1efd <_rgloader_load+0x18d>
64ac1edc:	89 1c 24             	mov    %ebx,(%esp)
64ac1edf:	e8 fc 31 00 00       	call   64ac50e0 <__decode_long>
64ac1ee4:	85 c0                	test   %eax,%eax
64ac1ee6:	74 15                	je     64ac1efd <_rgloader_load+0x18d>
64ac1ee8:	89 c7                	mov    %eax,%edi
64ac1eea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac1ef0:	89 1c 24             	mov    %ebx,(%esp)
64ac1ef3:	e8 98 31 00 00       	call   64ac5090 <__decode_char>
64ac1ef8:	83 ef 01             	sub    $0x1,%edi
64ac1efb:	75 f3                	jne    64ac1ef0 <_rgloader_load+0x180>
64ac1efd:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac1f02:	85 c0                	test   %eax,%eax
64ac1f04:	74 ae                	je     64ac1eb4 <_rgloader_load+0x144>
64ac1f06:	89 1c 24             	mov    %ebx,(%esp)
64ac1f09:	e8 32 2b 00 00       	call   64ac4a40 <_mstream_close>
64ac1f0e:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac1f12:	e9 57 05 00 00       	jmp    64ac246e <_rgloader_load+0x6fe>
64ac1f17:	89 f6                	mov    %esi,%esi
64ac1f19:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac1f20:	84 c0                	test   %al,%al
64ac1f22:	0f 84 88 00 00 00    	je     64ac1fb0 <_rgloader_load+0x240>
64ac1f28:	3c 01                	cmp    $0x1,%al
64ac1f2a:	75 d1                	jne    64ac1efd <_rgloader_load+0x18d>
64ac1f2c:	89 1c 24             	mov    %ebx,(%esp)
64ac1f2f:	e8 ac 31 00 00       	call   64ac50e0 <__decode_long>
64ac1f34:	89 44 24 58          	mov    %eax,0x58(%esp)
64ac1f38:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac1f3d:	c7 44 24 40 01 00 00 	movl   $0x1,0x40(%esp)
64ac1f44:	00 
64ac1f45:	85 c0                	test   %eax,%eax
64ac1f47:	0f 84 67 ff ff ff    	je     64ac1eb4 <_rgloader_load+0x144>
64ac1f4d:	eb b7                	jmp    64ac1f06 <_rgloader_load+0x196>
64ac1f4f:	90                   	nop
64ac1f50:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac1f55:	c7 44 24 38 01 00 00 	movl   $0x1,0x38(%esp)
64ac1f5c:	00 
64ac1f5d:	85 c0                	test   %eax,%eax
64ac1f5f:	0f 84 4f ff ff ff    	je     64ac1eb4 <_rgloader_load+0x144>
64ac1f65:	eb 9f                	jmp    64ac1f06 <_rgloader_load+0x196>
64ac1f67:	89 f6                	mov    %esi,%esi
64ac1f69:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac1f70:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac1f75:	c7 44 24 44 01 00 00 	movl   $0x1,0x44(%esp)
64ac1f7c:	00 
64ac1f7d:	85 c0                	test   %eax,%eax
64ac1f7f:	0f 84 2f ff ff ff    	je     64ac1eb4 <_rgloader_load+0x144>
64ac1f85:	e9 7c ff ff ff       	jmp    64ac1f06 <_rgloader_load+0x196>
64ac1f8a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac1f90:	89 1c 24             	mov    %ebx,(%esp)
64ac1f93:	e8 48 31 00 00       	call   64ac50e0 <__decode_long>
64ac1f98:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac1f9c:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac1fa1:	85 c0                	test   %eax,%eax
64ac1fa3:	0f 84 0b ff ff ff    	je     64ac1eb4 <_rgloader_load+0x144>
64ac1fa9:	e9 58 ff ff ff       	jmp    64ac1f06 <_rgloader_load+0x196>
64ac1fae:	66 90                	xchg   %ax,%ax
64ac1fb0:	89 1c 24             	mov    %ebx,(%esp)
64ac1fb3:	e8 28 31 00 00       	call   64ac50e0 <__decode_long>
64ac1fb8:	83 f8 05             	cmp    $0x5,%eax
64ac1fbb:	89 c6                	mov    %eax,%esi
64ac1fbd:	0f 8f c7 23 00 00    	jg     64ac438a <__fu2__rb_cObject+0x9eb>
64ac1fc3:	e8 10 93 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac1fc8:	89 04 24             	mov    %eax,(%esp)
64ac1fcb:	e8 00 93 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac1fd0:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac1fd4:	89 c5                	mov    %eax,%ebp
64ac1fd6:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac1fdb:	89 04 24             	mov    %eax,(%esp)
64ac1fde:	e8 8d 93 00 00       	call   64acb370 <_rb_hash_aref>
64ac1fe3:	c7 04 24 e5 e0 ac 64 	movl   $0x64ace0e5,(%esp)
64ac1fea:	89 c7                	mov    %eax,%edi
64ac1fec:	e8 df 92 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac1ff1:	83 ff 04             	cmp    $0x4,%edi
64ac1ff4:	89 c2                	mov    %eax,%edx
64ac1ff6:	0f 84 85 09 00 00    	je     64ac2981 <_rgloader_load+0xc11>
64ac1ffc:	81 fe ff ff ff 3f    	cmp    $0x3fffffff,%esi
64ac2002:	8d 44 36 01          	lea    0x1(%esi,%esi,1),%eax
64ac2006:	76 10                	jbe    64ac2018 <_rgloader_load+0x2a8>
64ac2008:	89 34 24             	mov    %esi,(%esp)
64ac200b:	89 54 24 28          	mov    %edx,0x28(%esp)
64ac200f:	e8 9c 92 00 00       	call   64acb2b0 <_rb_uint2big>
64ac2014:	8b 54 24 28          	mov    0x28(%esp),%edx
64ac2018:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac201c:	89 54 24 04          	mov    %edx,0x4(%esp)
64ac2020:	89 3c 24             	mov    %edi,(%esp)
64ac2023:	e8 40 93 00 00       	call   64acb368 <_rb_hash_aset>
64ac2028:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac202d:	85 c0                	test   %eax,%eax
64ac202f:	0f 84 7f fe ff ff    	je     64ac1eb4 <_rgloader_load+0x144>
64ac2035:	e9 cc fe ff ff       	jmp    64ac1f06 <_rgloader_load+0x196>
64ac203a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac2040:	8b 43 08             	mov    0x8(%ebx),%eax
64ac2043:	8b 6c 24 30          	mov    0x30(%esp),%ebp
64ac2047:	89 74 24 64          	mov    %esi,0x64(%esp)
64ac204b:	8b 4c 24 34          	mov    0x34(%esp),%ecx
64ac204f:	8b 74 24 2c          	mov    0x2c(%esp),%esi
64ac2053:	89 1c 24             	mov    %ebx,(%esp)
64ac2056:	31 db                	xor    %ebx,%ebx
64ac2058:	01 c5                	add    %eax,%ebp
64ac205a:	29 c1                	sub    %eax,%ecx
64ac205c:	8d 54 35 00          	lea    0x0(%ebp,%esi,1),%edx
64ac2060:	89 4c 24 4c          	mov    %ecx,0x4c(%esp)
64ac2064:	29 f1                	sub    %esi,%ecx
64ac2066:	89 4c 24 6c          	mov    %ecx,0x6c(%esp)
64ac206a:	89 54 24 68          	mov    %edx,0x68(%esp)
64ac206e:	e8 cd 29 00 00       	call   64ac4a40 <_mstream_close>
64ac2073:	89 34 24             	mov    %esi,(%esp)
64ac2076:	e8 e5 91 00 00       	call   64acb260 <_ruby_xmalloc>
64ac207b:	89 74 24 08          	mov    %esi,0x8(%esp)
64ac207f:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac2083:	be a8 d0 ac 64       	mov    $0x64acd0a8,%esi
64ac2088:	89 04 24             	mov    %eax,(%esp)
64ac208b:	89 44 24 48          	mov    %eax,0x48(%esp)
64ac208f:	e8 9c a3 00 00       	call   64acc430 <_memcpy>
64ac2094:	0f b6 44 24 38       	movzbl 0x38(%esp),%eax
64ac2099:	c7 44 24 50 00 00 00 	movl   $0x0,0x50(%esp)
64ac20a0:	00 
64ac20a1:	c7 44 24 3c 00 00 00 	movl   $0x0,0x3c(%esp)
64ac20a8:	00 
64ac20a9:	c7 44 24 34 00 00 00 	movl   $0x0,0x34(%esp)
64ac20b0:	00 
64ac20b1:	83 e0 01             	and    $0x1,%eax
64ac20b4:	88 44 24 54          	mov    %al,0x54(%esp)
64ac20b8:	e9 10 01 00 00       	jmp    64ac21cd <_rgloader_load+0x45d>
64ac20bd:	8d 76 00             	lea    0x0(%esi),%esi
64ac20c0:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac20c4:	31 ff                	xor    %edi,%edi
64ac20c6:	85 c0                	test   %eax,%eax
64ac20c8:	0f 85 d2 01 00 00    	jne    64ac22a0 <_rgloader_load+0x530>
64ac20ce:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac20d2:	85 c0                	test   %eax,%eax
64ac20d4:	0f 85 14 02 00 00    	jne    64ac22ee <_rgloader_load+0x57e>
64ac20da:	85 db                	test   %ebx,%ebx
64ac20dc:	74 08                	je     64ac20e6 <_rgloader_load+0x376>
64ac20de:	89 1c 24             	mov    %ebx,(%esp)
64ac20e1:	e8 82 91 00 00       	call   64acb268 <_ruby_xfree>
64ac20e6:	8b 5c 24 28          	mov    0x28(%esp),%ebx
64ac20ea:	83 c3 01             	add    $0x1,%ebx
64ac20ed:	89 1c 24             	mov    %ebx,(%esp)
64ac20f0:	e8 6b 91 00 00       	call   64acb260 <_ruby_xmalloc>
64ac20f5:	89 c3                	mov    %eax,%ebx
64ac20f7:	8b 06                	mov    (%esi),%eax
64ac20f9:	89 1c 24             	mov    %ebx,(%esp)
64ac20fc:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2100:	e8 fb a2 00 00       	call   64acc400 <_strcpy>
64ac2105:	80 7c 24 30 00       	cmpb   $0x0,0x30(%esp)
64ac210a:	0f 85 25 02 00 00    	jne    64ac2335 <_rgloader_load+0x5c5>
64ac2110:	89 f8                	mov    %edi,%eax
64ac2112:	84 c0                	test   %al,%al
64ac2114:	0f 85 06 02 00 00    	jne    64ac2320 <_rgloader_load+0x5b0>
64ac211a:	8b 7c 24 3c          	mov    0x3c(%esp),%edi
64ac211e:	85 ff                	test   %edi,%edi
64ac2120:	74 1b                	je     64ac213d <_rgloader_load+0x3cd>
64ac2122:	80 7c 24 54 00       	cmpb   $0x0,0x54(%esp)
64ac2127:	74 14                	je     64ac213d <_rgloader_load+0x3cd>
64ac2129:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac212d:	89 1c 24             	mov    %ebx,(%esp)
64ac2130:	e8 db a2 00 00       	call   64acc410 <_strcat>
64ac2135:	89 3c 24             	mov    %edi,(%esp)
64ac2138:	e8 2b 91 00 00       	call   64acb268 <_ruby_xfree>
64ac213d:	89 1c 24             	mov    %ebx,(%esp)
64ac2140:	e8 b3 a2 00 00       	call   64acc3f8 <_strlen>
64ac2145:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac2149:	8d 84 24 98 04 00 00 	lea    0x498(%esp),%eax
64ac2150:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac2154:	89 04 24             	mov    %eax,(%esp)
64ac2157:	e8 94 4d 00 00       	call   64ac6ef0 <_bf_init>
64ac215c:	8b 44 24 2c          	mov    0x2c(%esp),%eax
64ac2160:	8d 8c 24 98 04 00 00 	lea    0x498(%esp),%ecx
64ac2167:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac216b:	89 0c 24             	mov    %ecx,(%esp)
64ac216e:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac2172:	e8 79 58 00 00       	call   64ac79f0 <_bf_decrypt_buffer>
64ac2177:	8b 44 24 4c          	mov    0x4c(%esp),%eax
64ac217b:	39 45 04             	cmp    %eax,0x4(%ebp)
64ac217e:	8b 4d 00             	mov    0x0(%ebp),%ecx
64ac2181:	c7 45 00 00 00 00 00 	movl   $0x0,0x0(%ebp)
64ac2188:	89 c7                	mov    %eax,%edi
64ac218a:	0f 46 7d 04          	cmovbe 0x4(%ebp),%edi
64ac218e:	89 2c 24             	mov    %ebp,(%esp)
64ac2191:	89 4c 24 28          	mov    %ecx,0x28(%esp)
64ac2195:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac2199:	e8 f2 5b 00 00       	call   64ac7d90 <__crc32>
64ac219e:	39 44 24 28          	cmp    %eax,0x28(%esp)
64ac21a2:	0f 84 c8 01 00 00    	je     64ac2370 <_rgloader_load+0x600>
64ac21a8:	8b 44 24 2c          	mov    0x2c(%esp),%eax
64ac21ac:	83 c6 04             	add    $0x4,%esi
64ac21af:	89 2c 24             	mov    %ebp,(%esp)
64ac21b2:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac21b6:	8b 44 24 48          	mov    0x48(%esp),%eax
64ac21ba:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac21be:	e8 6d a2 00 00       	call   64acc430 <_memcpy>
64ac21c3:	8b 06                	mov    (%esi),%eax
64ac21c5:	85 c0                	test   %eax,%eax
64ac21c7:	0f 84 a3 01 00 00    	je     64ac2370 <_rgloader_load+0x600>
64ac21cd:	8b 06                	mov    (%esi),%eax
64ac21cf:	89 04 24             	mov    %eax,(%esp)
64ac21d2:	e8 21 a2 00 00       	call   64acc3f8 <_strlen>
64ac21d7:	89 c7                	mov    %eax,%edi
64ac21d9:	89 44 24 28          	mov    %eax,0x28(%esp)
64ac21dd:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac21e1:	c6 44 24 30 00       	movb   $0x0,0x30(%esp)
64ac21e6:	85 c0                	test   %eax,%eax
64ac21e8:	0f 84 d2 fe ff ff    	je     64ac20c0 <_rgloader_load+0x350>
64ac21ee:	b8 fe e0 ac 64       	mov    $0x64ace0fe,%eax
64ac21f3:	e8 78 f3 ff ff       	call   64ac1570 <___gcc_deregister_frame+0x30>
64ac21f8:	85 c0                	test   %eax,%eax
64ac21fa:	0f 84 69 11 00 00    	je     64ac3369 <__fu17__ruby_version+0x1db>
64ac2200:	8d 94 24 a0 00 00 00 	lea    0xa0(%esp),%edx
64ac2207:	8d 8c 24 94 00 00 00 	lea    0x94(%esp),%ecx
64ac220e:	c7 44 24 04 15 e1 ac 	movl   $0x64ace115,0x4(%esp)
64ac2215:	64 
64ac2216:	89 04 24             	mov    %eax,(%esp)
64ac2219:	89 54 24 14          	mov    %edx,0x14(%esp)
64ac221d:	8d 94 24 9c 00 00 00 	lea    0x9c(%esp),%edx
64ac2224:	89 4c 24 08          	mov    %ecx,0x8(%esp)
64ac2228:	89 54 24 10          	mov    %edx,0x10(%esp)
64ac222c:	8d 94 24 98 00 00 00 	lea    0x98(%esp),%edx
64ac2233:	89 54 24 0c          	mov    %edx,0xc(%esp)
64ac2237:	e8 dc a1 00 00       	call   64acc418 <_sscanf>
64ac223c:	83 f8 04             	cmp    $0x4,%eax
64ac223f:	c6 44 24 30 00       	movb   $0x0,0x30(%esp)
64ac2244:	c7 44 24 50 00 00 00 	movl   $0x0,0x50(%esp)
64ac224b:	00 
64ac224c:	75 3d                	jne    64ac228b <_rgloader_load+0x51b>
64ac224e:	8b 84 24 94 00 00 00 	mov    0x94(%esp),%eax
64ac2255:	0f b6 94 24 a0 00 00 	movzbl 0xa0(%esp),%edx
64ac225c:	00 
64ac225d:	c1 e0 18             	shl    $0x18,%eax
64ac2260:	09 c2                	or     %eax,%edx
64ac2262:	8b 84 24 98 00 00 00 	mov    0x98(%esp),%eax
64ac2269:	c1 e0 10             	shl    $0x10,%eax
64ac226c:	25 00 00 ff 00       	and    $0xff0000,%eax
64ac2271:	09 d0                	or     %edx,%eax
64ac2273:	8b 94 24 9c 00 00 00 	mov    0x9c(%esp),%edx
64ac227a:	c1 e2 08             	shl    $0x8,%edx
64ac227d:	0f b7 d2             	movzwl %dx,%edx
64ac2280:	09 d0                	or     %edx,%eax
64ac2282:	89 44 24 50          	mov    %eax,0x50(%esp)
64ac2286:	0f 95 44 24 30       	setne  0x30(%esp)
64ac228b:	8d 47 08             	lea    0x8(%edi),%eax
64ac228e:	31 ff                	xor    %edi,%edi
64ac2290:	89 44 24 28          	mov    %eax,0x28(%esp)
64ac2294:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac2298:	85 c0                	test   %eax,%eax
64ac229a:	0f 84 2e fe ff ff    	je     64ac20ce <_rgloader_load+0x35e>
64ac22a0:	b8 c3 e0 ac 64       	mov    $0x64ace0c3,%eax
64ac22a5:	e8 c6 f2 ff ff       	call   64ac1570 <___gcc_deregister_frame+0x30>
64ac22aa:	85 c0                	test   %eax,%eax
64ac22ac:	89 44 24 34          	mov    %eax,0x34(%esp)
64ac22b0:	0f 84 d2 10 00 00    	je     64ac3388 <__fu17__ruby_version+0x1fa>
64ac22b6:	c7 44 24 04 3a 00 00 	movl   $0x3a,0x4(%esp)
64ac22bd:	00 
64ac22be:	89 04 24             	mov    %eax,(%esp)
64ac22c1:	e8 42 a1 00 00       	call   64acc408 <_strchr>
64ac22c6:	85 c0                	test   %eax,%eax
64ac22c8:	74 03                	je     64ac22cd <_rgloader_load+0x55d>
64ac22ca:	c6 00 00             	movb   $0x0,(%eax)
64ac22cd:	8b 44 24 34          	mov    0x34(%esp),%eax
64ac22d1:	bf 01 00 00 00       	mov    $0x1,%edi
64ac22d6:	89 04 24             	mov    %eax,(%esp)
64ac22d9:	e8 1a a1 00 00       	call   64acc3f8 <_strlen>
64ac22de:	01 44 24 28          	add    %eax,0x28(%esp)
64ac22e2:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac22e6:	85 c0                	test   %eax,%eax
64ac22e8:	0f 84 ec fd ff ff    	je     64ac20da <_rgloader_load+0x36a>
64ac22ee:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac22f5:	00 
64ac22f6:	c7 04 24 6b e0 ac 64 	movl   $0x64ace06b,(%esp)
64ac22fd:	e8 fe 84 00 00       	call   64aca800 <__gethwinfo>
64ac2302:	85 c0                	test   %eax,%eax
64ac2304:	89 44 24 3c          	mov    %eax,0x3c(%esp)
64ac2308:	0f 84 cc fd ff ff    	je     64ac20da <_rgloader_load+0x36a>
64ac230e:	89 04 24             	mov    %eax,(%esp)
64ac2311:	e8 e2 a0 00 00       	call   64acc3f8 <_strlen>
64ac2316:	01 44 24 28          	add    %eax,0x28(%esp)
64ac231a:	e9 bb fd ff ff       	jmp    64ac20da <_rgloader_load+0x36a>
64ac231f:	90                   	nop
64ac2320:	8b 44 24 34          	mov    0x34(%esp),%eax
64ac2324:	89 1c 24             	mov    %ebx,(%esp)
64ac2327:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac232b:	e8 e0 a0 00 00       	call   64acc410 <_strcat>
64ac2330:	e9 e5 fd ff ff       	jmp    64ac211a <_rgloader_load+0x3aa>
64ac2335:	8b 44 24 58          	mov    0x58(%esp),%eax
64ac2339:	23 44 24 50          	and    0x50(%esp),%eax
64ac233d:	c7 44 24 04 21 e1 ac 	movl   $0x64ace121,0x4(%esp)
64ac2344:	64 
64ac2345:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac2349:	8d 84 24 94 00 00 00 	lea    0x94(%esp),%eax
64ac2350:	89 04 24             	mov    %eax,(%esp)
64ac2353:	e8 c8 a0 00 00       	call   64acc420 <_sprintf>
64ac2358:	8d 84 24 94 00 00 00 	lea    0x94(%esp),%eax
64ac235f:	89 1c 24             	mov    %ebx,(%esp)
64ac2362:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2366:	e8 a5 a0 00 00       	call   64acc410 <_strcat>
64ac236b:	e9 a0 fd ff ff       	jmp    64ac2110 <_rgloader_load+0x3a0>
64ac2370:	8b 44 24 48          	mov    0x48(%esp),%eax
64ac2374:	89 5c 24 44          	mov    %ebx,0x44(%esp)
64ac2378:	89 fb                	mov    %edi,%ebx
64ac237a:	89 04 24             	mov    %eax,(%esp)
64ac237d:	e8 e6 8e 00 00       	call   64acb268 <_ruby_xfree>
64ac2382:	8b 06                	mov    (%esi),%eax
64ac2384:	85 c0                	test   %eax,%eax
64ac2386:	0f 84 62 20 00 00    	je     64ac43ee <__fu2__rb_cObject+0xa4f>
64ac238c:	8b 7d 08             	mov    0x8(%ebp),%edi
64ac238f:	85 ff                	test   %edi,%edi
64ac2391:	0f 85 76 06 00 00    	jne    64ac2a0d <_rgloader_load+0xc9d>
64ac2397:	8d 7b f1             	lea    -0xf(%ebx),%edi
64ac239a:	89 3c 24             	mov    %edi,(%esp)
64ac239d:	e8 be 8e 00 00       	call   64acb260 <_ruby_xmalloc>
64ac23a2:	89 c1                	mov    %eax,%ecx
64ac23a4:	89 44 24 40          	mov    %eax,0x40(%esp)
64ac23a8:	8d 45 0c             	lea    0xc(%ebp),%eax
64ac23ab:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac23af:	89 0c 24             	mov    %ecx,(%esp)
64ac23b2:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac23b6:	e8 75 a0 00 00       	call   64acc430 <_memcpy>
64ac23bb:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac23bf:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
64ac23c6:	00 
64ac23c7:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac23cb:	89 04 24             	mov    %eax,(%esp)
64ac23ce:	e8 0d 26 00 00       	call   64ac49e0 <_mstream_open_ex>
64ac23d3:	c7 44 24 54 00 00 00 	movl   $0x0,0x54(%esp)
64ac23da:	00 
64ac23db:	89 44 24 28          	mov    %eax,0x28(%esp)
64ac23df:	c7 44 24 30 00 00 00 	movl   $0x0,0x30(%esp)
64ac23e6:	00 
64ac23e7:	c7 44 24 4c 00 00 00 	movl   $0x0,0x4c(%esp)
64ac23ee:	00 
64ac23ef:	c7 44 24 58 00 00 00 	movl   $0x0,0x58(%esp)
64ac23f6:	00 
64ac23f7:	c7 44 24 48 00 00 00 	movl   $0x0,0x48(%esp)
64ac23fe:	00 
64ac23ff:	90                   	nop
64ac2400:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac2404:	89 04 24             	mov    %eax,(%esp)
64ac2407:	e8 84 2c 00 00       	call   64ac5090 <__decode_char>
64ac240c:	3c ff                	cmp    $0xff,%al
64ac240e:	0f 84 3c 04 00 00    	je     64ac2850 <_rgloader_load+0xae0>
64ac2414:	3c 0c                	cmp    $0xc,%al
64ac2416:	77 18                	ja     64ac2430 <_rgloader_load+0x6c0>
64ac2418:	0f b6 c0             	movzbl %al,%eax
64ac241b:	ff 24 85 8c e1 ac 64 	jmp    *0x64ace18c(,%eax,4)
64ac2422:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac2426:	89 04 24             	mov    %eax,(%esp)
64ac2429:	e8 d2 2e 00 00       	call   64ac5300 <__decode_str_noalloc>
64ac242e:	66 90                	xchg   %ax,%ax
64ac2430:	8b 1d 04 32 ad 64    	mov    0x64ad3204,%ebx
64ac2436:	85 db                	test   %ebx,%ebx
64ac2438:	74 c6                	je     64ac2400 <_rgloader_load+0x690>
64ac243a:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac243e:	89 04 24             	mov    %eax,(%esp)
64ac2441:	e8 fa 25 00 00       	call   64ac4a40 <_mstream_close>
64ac2446:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac244a:	89 04 24             	mov    %eax,(%esp)
64ac244d:	e8 6e 69 00 00       	call   64ac8dc0 <_free_license>
64ac2452:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac2456:	89 04 24             	mov    %eax,(%esp)
64ac2459:	e8 0a 8e 00 00       	call   64acb268 <_ruby_xfree>
64ac245e:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac2462:	89 04 24             	mov    %eax,(%esp)
64ac2465:	e8 fe 8d 00 00       	call   64acb268 <_ruby_xfree>
64ac246a:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac246e:	89 04 24             	mov    %eax,(%esp)
64ac2471:	e8 f2 8d 00 00       	call   64acb268 <_ruby_xfree>
64ac2476:	e9 5b 0c 00 00       	jmp    64ac30d6 <_rgloader_load+0x1366>
64ac247b:	90                   	nop
64ac247c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac2480:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac2484:	89 04 24             	mov    %eax,(%esp)
64ac2487:	e8 54 2d 00 00       	call   64ac51e0 <__decode_str>
64ac248c:	85 c0                	test   %eax,%eax
64ac248e:	89 c3                	mov    %eax,%ebx
64ac2490:	74 9e                	je     64ac2430 <_rgloader_load+0x6c0>
64ac2492:	89 04 24             	mov    %eax,(%esp)
64ac2495:	e8 4e 8f 00 00       	call   64acb3e8 <_rb_enc_find_index>
64ac249a:	85 c0                	test   %eax,%eax
64ac249c:	0f 88 ed 1f 00 00    	js     64ac448f <__fu2__rb_cObject+0xaf0>
64ac24a2:	89 04 24             	mov    %eax,(%esp)
64ac24a5:	e8 36 8f 00 00       	call   64acb3e0 <_rb_enc_from_index>
64ac24aa:	89 1c 24             	mov    %ebx,(%esp)
64ac24ad:	a3 20 30 ad 64       	mov    %eax,0x64ad3020
64ac24b2:	e8 b1 8d 00 00       	call   64acb268 <_ruby_xfree>
64ac24b7:	e9 74 ff ff ff       	jmp    64ac2430 <_rgloader_load+0x6c0>
64ac24bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac24c0:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac24c4:	89 04 24             	mov    %eax,(%esp)
64ac24c7:	e8 14 2c 00 00       	call   64ac50e0 <__decode_long>
64ac24cc:	89 44 24 60          	mov    %eax,0x60(%esp)
64ac24d0:	e8 43 8f 00 00       	call   64acb418 <_rb_current_realfilepath>
64ac24d5:	83 f8 04             	cmp    $0x4,%eax
64ac24d8:	0f 84 52 ff ff ff    	je     64ac2430 <_rgloader_load+0x6c0>
64ac24de:	f7 00 00 20 00 00    	testl  $0x2000,(%eax)
64ac24e4:	8d 58 08             	lea    0x8(%eax),%ebx
64ac24e7:	74 03                	je     64ac24ec <_rgloader_load+0x77c>
64ac24e9:	8b 58 0c             	mov    0xc(%eax),%ebx
64ac24ec:	a1 24 d0 ac 64       	mov    0x64acd024,%eax
64ac24f1:	89 04 24             	mov    %eax,(%esp)
64ac24f4:	e8 ff 9e 00 00       	call   64acc3f8 <_strlen>
64ac24f9:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
64ac2500:	00 
64ac2501:	89 1c 24             	mov    %ebx,(%esp)
64ac2504:	89 44 24 3c          	mov    %eax,0x3c(%esp)
64ac2508:	e8 7b 8d 00 00       	call   64acb288 <_rb_w32_uopen>
64ac250d:	83 f8 ff             	cmp    $0xffffffff,%eax
64ac2510:	89 44 24 38          	mov    %eax,0x38(%esp)
64ac2514:	0f 84 90 04 00 00    	je     64ac29aa <_rgloader_load+0xc3a>
64ac251a:	31 db                	xor    %ebx,%ebx
64ac251c:	31 f6                	xor    %esi,%esi
64ac251e:	31 ed                	xor    %ebp,%ebp
64ac2520:	e9 98 00 00 00       	jmp    64ac25bd <_rgloader_load+0x84d>
64ac2525:	8d 86 01 04 00 00    	lea    0x401(%esi),%eax
64ac252b:	89 2c 24             	mov    %ebp,(%esp)
64ac252e:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2532:	e8 19 8d 00 00       	call   64acb250 <_ruby_xrealloc>
64ac2537:	89 c5                	mov    %eax,%ebp
64ac2539:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac253d:	8d 54 1d 00          	lea    0x0(%ebp,%ebx,1),%edx
64ac2541:	c7 44 24 08 00 04 00 	movl   $0x400,0x8(%esp)
64ac2548:	00 
64ac2549:	81 c6 00 04 00 00    	add    $0x400,%esi
64ac254f:	89 54 24 04          	mov    %edx,0x4(%esp)
64ac2553:	89 54 24 2c          	mov    %edx,0x2c(%esp)
64ac2557:	89 04 24             	mov    %eax,(%esp)
64ac255a:	e8 31 8d 00 00       	call   64acb290 <_rb_w32_read>
64ac255f:	8b 54 24 2c          	mov    0x2c(%esp),%edx
64ac2563:	89 c7                	mov    %eax,%edi
64ac2565:	8b 44 24 3c          	mov    0x3c(%esp),%eax
64ac2569:	c6 44 35 00 00       	movb   $0x0,0x0(%ebp,%esi,1)
64ac256e:	29 c2                	sub    %eax,%edx
64ac2570:	39 d8                	cmp    %ebx,%eax
64ac2572:	a1 24 d0 ac 64       	mov    0x64acd024,%eax
64ac2577:	0f 43 d5             	cmovae %ebp,%edx
64ac257a:	01 fb                	add    %edi,%ebx
64ac257c:	89 14 24             	mov    %edx,(%esp)
64ac257f:	89 54 24 2c          	mov    %edx,0x2c(%esp)
64ac2583:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2587:	e8 54 9e 00 00       	call   64acc3e0 <_strstr>
64ac258c:	85 c0                	test   %eax,%eax
64ac258e:	8b 54 24 2c          	mov    0x2c(%esp),%edx
64ac2592:	0f 85 2a 05 00 00    	jne    64ac2ac2 <_rgloader_load+0xd52>
64ac2598:	a1 20 d0 ac 64       	mov    0x64acd020,%eax
64ac259d:	89 14 24             	mov    %edx,(%esp)
64ac25a0:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac25a4:	e8 37 9e 00 00       	call   64acc3e0 <_strstr>
64ac25a9:	85 c0                	test   %eax,%eax
64ac25ab:	0f 85 e1 05 00 00    	jne    64ac2b92 <_rgloader_load+0xe22>
64ac25b1:	81 ff 00 04 00 00    	cmp    $0x400,%edi
64ac25b7:	0f 85 5d 0d 00 00    	jne    64ac331a <__fu17__ruby_version+0x18c>
64ac25bd:	85 ed                	test   %ebp,%ebp
64ac25bf:	0f 85 60 ff ff ff    	jne    64ac2525 <_rgloader_load+0x7b5>
64ac25c5:	c7 04 24 01 04 00 00 	movl   $0x401,(%esp)
64ac25cc:	e8 8f 8c 00 00       	call   64acb260 <_ruby_xmalloc>
64ac25d1:	89 c5                	mov    %eax,%ebp
64ac25d3:	e9 61 ff ff ff       	jmp    64ac2539 <_rgloader_load+0x7c9>
64ac25d8:	90                   	nop
64ac25d9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac25e0:	c7 05 84 31 ad 64 01 	movl   $0x1,0x64ad3184
64ac25e7:	00 00 00 
64ac25ea:	e9 41 fe ff ff       	jmp    64ac2430 <_rgloader_load+0x6c0>
64ac25ef:	90                   	nop
64ac25f0:	8b 7c 24 28          	mov    0x28(%esp),%edi
64ac25f4:	89 3c 24             	mov    %edi,(%esp)
64ac25f7:	e8 e4 2a 00 00       	call   64ac50e0 <__decode_long>
64ac25fc:	89 3c 24             	mov    %edi,(%esp)
64ac25ff:	89 c3                	mov    %eax,%ebx
64ac2601:	e8 da 2b 00 00       	call   64ac51e0 <__decode_str>
64ac2606:	8b 3c 9d 8c 31 ad 64 	mov    0x64ad318c(,%ebx,4),%edi
64ac260d:	89 c6                	mov    %eax,%esi
64ac260f:	85 ff                	test   %edi,%edi
64ac2611:	0f 85 19 fe ff ff    	jne    64ac2430 <_rgloader_load+0x6c0>
64ac2617:	83 fb 01             	cmp    $0x1,%ebx
64ac261a:	89 04 9d 8c 31 ad 64 	mov    %eax,0x64ad318c(,%ebx,4)
64ac2621:	0f 85 09 fe ff ff    	jne    64ac2430 <_rgloader_load+0x6c0>
64ac2627:	89 04 24             	mov    %eax,(%esp)
64ac262a:	e8 c9 9d 00 00       	call   64acc3f8 <_strlen>
64ac262f:	83 c0 01             	add    $0x1,%eax
64ac2632:	89 04 24             	mov    %eax,(%esp)
64ac2635:	e8 26 8c 00 00       	call   64acb260 <_ruby_xmalloc>
64ac263a:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac263e:	89 04 24             	mov    %eax,(%esp)
64ac2641:	a3 94 31 ad 64       	mov    %eax,0x64ad3194
64ac2646:	e8 b5 9d 00 00       	call   64acc400 <_strcpy>
64ac264b:	89 34 24             	mov    %esi,(%esp)
64ac264e:	e8 a5 9d 00 00       	call   64acc3f8 <_strlen>
64ac2653:	83 c0 01             	add    $0x1,%eax
64ac2656:	89 04 24             	mov    %eax,(%esp)
64ac2659:	e8 02 8c 00 00       	call   64acb260 <_ruby_xmalloc>
64ac265e:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac2662:	89 04 24             	mov    %eax,(%esp)
64ac2665:	a3 98 31 ad 64       	mov    %eax,0x64ad3198
64ac266a:	e8 91 9d 00 00       	call   64acc400 <_strcpy>
64ac266f:	e9 bc fd ff ff       	jmp    64ac2430 <_rgloader_load+0x6c0>
64ac2674:	8b 74 24 28          	mov    0x28(%esp),%esi
64ac2678:	89 34 24             	mov    %esi,(%esp)
64ac267b:	e8 80 2c 00 00       	call   64ac5300 <__decode_str_noalloc>
64ac2680:	89 34 24             	mov    %esi,(%esp)
64ac2683:	89 c7                	mov    %eax,%edi
64ac2685:	e8 76 2c 00 00       	call   64ac5300 <__decode_str_noalloc>
64ac268a:	89 c5                	mov    %eax,%ebp
64ac268c:	e8 47 8c 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac2691:	89 04 24             	mov    %eax,(%esp)
64ac2694:	e8 37 8c 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac2699:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac269d:	89 c6                	mov    %eax,%esi
64ac269f:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac26a4:	89 04 24             	mov    %eax,(%esp)
64ac26a7:	e8 c4 8c 00 00       	call   64acb370 <_rb_hash_aref>
64ac26ac:	89 3c 24             	mov    %edi,(%esp)
64ac26af:	89 c3                	mov    %eax,%ebx
64ac26b1:	e8 1a 8c 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac26b6:	83 fb 04             	cmp    $0x4,%ebx
64ac26b9:	89 c7                	mov    %eax,%edi
64ac26bb:	0f 84 bf 03 00 00    	je     64ac2a80 <_rgloader_load+0xd10>
64ac26c1:	85 ed                	test   %ebp,%ebp
64ac26c3:	b8 d9 e0 ac 64       	mov    $0x64ace0d9,%eax
64ac26c8:	0f 44 e8             	cmove  %eax,%ebp
64ac26cb:	89 2c 24             	mov    %ebp,(%esp)
64ac26ce:	e8 fd 8b 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac26d3:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac26d7:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac26db:	89 1c 24             	mov    %ebx,(%esp)
64ac26de:	e8 85 8c 00 00       	call   64acb368 <_rb_hash_aset>
64ac26e3:	e9 48 fd ff ff       	jmp    64ac2430 <_rgloader_load+0x6c0>
64ac26e8:	90                   	nop
64ac26e9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac26f0:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac26f4:	89 04 24             	mov    %eax,(%esp)
64ac26f7:	e8 04 2c 00 00       	call   64ac5300 <__decode_str_noalloc>
64ac26fc:	89 04 24             	mov    %eax,(%esp)
64ac26ff:	89 c6                	mov    %eax,%esi
64ac2701:	89 44 24 48          	mov    %eax,0x48(%esp)
64ac2705:	e8 ee 9c 00 00       	call   64acc3f8 <_strlen>
64ac270a:	83 c0 01             	add    $0x1,%eax
64ac270d:	89 04 24             	mov    %eax,(%esp)
64ac2710:	e8 4b 8b 00 00       	call   64acb260 <_ruby_xmalloc>
64ac2715:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac2719:	89 04 24             	mov    %eax,(%esp)
64ac271c:	a3 ec 31 ad 64       	mov    %eax,0x64ad31ec
64ac2721:	e8 da 9c 00 00       	call   64acc400 <_strcpy>
64ac2726:	e9 05 fd ff ff       	jmp    64ac2430 <_rgloader_load+0x6c0>
64ac272b:	90                   	nop
64ac272c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac2730:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac2734:	89 04 24             	mov    %eax,(%esp)
64ac2737:	e8 a4 29 00 00       	call   64ac50e0 <__decode_long>
64ac273c:	89 c7                	mov    %eax,%edi
64ac273e:	89 44 24 54          	mov    %eax,0x54(%esp)
64ac2742:	e8 91 8b 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac2747:	89 04 24             	mov    %eax,(%esp)
64ac274a:	e8 81 8b 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac274f:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2753:	89 c6                	mov    %eax,%esi
64ac2755:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac275a:	89 04 24             	mov    %eax,(%esp)
64ac275d:	e8 0e 8c 00 00       	call   64acb370 <_rb_hash_aref>
64ac2762:	c7 04 24 26 e1 ac 64 	movl   $0x64ace126,(%esp)
64ac2769:	89 c3                	mov    %eax,%ebx
64ac276b:	e8 60 8b 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac2770:	83 fb 04             	cmp    $0x4,%ebx
64ac2773:	89 c5                	mov    %eax,%ebp
64ac2775:	0f 84 26 03 00 00    	je     64ac2aa1 <_rgloader_load+0xd31>
64ac277b:	81 ff ff ff ff 3f    	cmp    $0x3fffffff,%edi
64ac2781:	8d 44 3f 01          	lea    0x1(%edi,%edi,1),%eax
64ac2785:	76 08                	jbe    64ac278f <_rgloader_load+0xa1f>
64ac2787:	89 3c 24             	mov    %edi,(%esp)
64ac278a:	e8 21 8b 00 00       	call   64acb2b0 <_rb_uint2big>
64ac278f:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac2793:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac2797:	89 1c 24             	mov    %ebx,(%esp)
64ac279a:	e8 c9 8b 00 00       	call   64acb368 <_rb_hash_aset>
64ac279f:	e9 8c fc ff ff       	jmp    64ac2430 <_rgloader_load+0x6c0>
64ac27a4:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac27a8:	89 04 24             	mov    %eax,(%esp)
64ac27ab:	e8 30 29 00 00       	call   64ac50e0 <__decode_long>
64ac27b0:	e9 7b fc ff ff       	jmp    64ac2430 <_rgloader_load+0x6c0>
64ac27b5:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac27b9:	89 04 24             	mov    %eax,(%esp)
64ac27bc:	e8 3f 2b 00 00       	call   64ac5300 <__decode_str_noalloc>
64ac27c1:	89 44 24 4c          	mov    %eax,0x4c(%esp)
64ac27c5:	e9 66 fc ff ff       	jmp    64ac2430 <_rgloader_load+0x6c0>
64ac27ca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac27d0:	c7 04 24 cc 08 00 00 	movl   $0x8cc,(%esp)
64ac27d7:	e8 84 8a 00 00       	call   64acb260 <_ruby_xmalloc>
64ac27dc:	8d 78 04             	lea    0x4(%eax),%edi
64ac27df:	89 c1                	mov    %eax,%ecx
64ac27e1:	89 44 24 30          	mov    %eax,0x30(%esp)
64ac27e5:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
64ac27eb:	c7 80 c8 08 00 00 00 	movl   $0x0,0x8c8(%eax)
64ac27f2:	00 00 00 
64ac27f5:	31 c0                	xor    %eax,%eax
64ac27f7:	83 e7 fc             	and    $0xfffffffc,%edi
64ac27fa:	29 f9                	sub    %edi,%ecx
64ac27fc:	81 c1 cc 08 00 00    	add    $0x8cc,%ecx
64ac2802:	c1 e9 02             	shr    $0x2,%ecx
64ac2805:	f3 ab                	rep stos %eax,%es:(%edi)
64ac2807:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac280b:	89 04 24             	mov    %eax,(%esp)
64ac280e:	e8 7d 28 00 00       	call   64ac5090 <__decode_char>
64ac2813:	84 c0                	test   %al,%al
64ac2815:	74 1d                	je     64ac2834 <_rgloader_load+0xac4>
64ac2817:	3c 01                	cmp    $0x1,%al
64ac2819:	0f 85 11 fc ff ff    	jne    64ac2430 <_rgloader_load+0x6c0>
64ac281f:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac2823:	89 04 24             	mov    %eax,(%esp)
64ac2826:	e8 d5 2a 00 00       	call   64ac5300 <__decode_str_noalloc>
64ac282b:	89 44 24 58          	mov    %eax,0x58(%esp)
64ac282f:	e9 fc fb ff ff       	jmp    64ac2430 <_rgloader_load+0x6c0>
64ac2834:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac2838:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac283c:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac2840:	89 04 24             	mov    %eax,(%esp)
64ac2843:	e8 d8 62 00 00       	call   64ac8b20 <_decode_license>
64ac2848:	e9 e3 fb ff ff       	jmp    64ac2430 <_rgloader_load+0x6c0>
64ac284d:	8d 76 00             	lea    0x0(%esi),%esi
64ac2850:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac2854:	89 04 24             	mov    %eax,(%esp)
64ac2857:	e8 e4 21 00 00       	call   64ac4a40 <_mstream_close>
64ac285c:	8b 74 24 58          	mov    0x58(%esp),%esi
64ac2860:	85 f6                	test   %esi,%esi
64ac2862:	0f 84 3b 0b 00 00    	je     64ac33a3 <__fu17__ruby_version+0x215>
64ac2868:	b8 3e e1 ac 64       	mov    $0x64ace13e,%eax
64ac286d:	e8 fe ec ff ff       	call   64ac1570 <___gcc_deregister_frame+0x30>
64ac2872:	85 c0                	test   %eax,%eax
64ac2874:	89 c3                	mov    %eax,%ebx
64ac2876:	0f 84 85 12 00 00    	je     64ac3b01 <__fu2__rb_cObject+0x162>
64ac287c:	89 34 24             	mov    %esi,(%esp)
64ac287f:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
64ac2886:	e8 6d 9b 00 00       	call   64acc3f8 <_strlen>
64ac288b:	ba fe 03 00 00       	mov    $0x3fe,%edx
64ac2890:	29 c2                	sub    %eax,%edx
64ac2892:	c6 84 14 94 00 00 00 	movb   $0x0,0x94(%esp,%edx,1)
64ac2899:	00 
64ac289a:	89 54 24 08          	mov    %edx,0x8(%esp)
64ac289e:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac28a2:	89 34 24             	mov    %esi,(%esp)
64ac28a5:	e8 3e 9b 00 00       	call   64acc3e8 <_strncpy>
64ac28aa:	89 f2                	mov    %esi,%edx
64ac28ac:	89 c3                	mov    %eax,%ebx
64ac28ae:	8b 02                	mov    (%edx),%eax
64ac28b0:	83 c2 04             	add    $0x4,%edx
64ac28b3:	8d 88 ff fe fe fe    	lea    -0x1010101(%eax),%ecx
64ac28b9:	f7 d0                	not    %eax
64ac28bb:	21 c1                	and    %eax,%ecx
64ac28bd:	81 e1 80 80 80 80    	and    $0x80808080,%ecx
64ac28c3:	74 e9                	je     64ac28ae <_rgloader_load+0xb3e>
64ac28c5:	89 c8                	mov    %ecx,%eax
64ac28c7:	c1 e8 10             	shr    $0x10,%eax
64ac28ca:	f7 c1 80 80 00 00    	test   $0x8080,%ecx
64ac28d0:	0f 44 c8             	cmove  %eax,%ecx
64ac28d3:	8d 42 02             	lea    0x2(%edx),%eax
64ac28d6:	0f 44 d0             	cmove  %eax,%edx
64ac28d9:	89 c8                	mov    %ecx,%eax
64ac28db:	00 c8                	add    %cl,%al
64ac28dd:	83 da 03             	sbb    $0x3,%edx
64ac28e0:	29 f2                	sub    %esi,%edx
64ac28e2:	0f b6 4c 1a ff       	movzbl -0x1(%edx,%ebx,1),%ecx
64ac28e7:	8d 42 ff             	lea    -0x1(%edx),%eax
64ac28ea:	80 f9 2f             	cmp    $0x2f,%cl
64ac28ed:	74 0b                	je     64ac28fa <_rgloader_load+0xb8a>
64ac28ef:	80 f9 5c             	cmp    $0x5c,%cl
64ac28f2:	74 06                	je     64ac28fa <_rgloader_load+0xb8a>
64ac28f4:	c6 04 13 5c          	movb   $0x5c,(%ebx,%edx,1)
64ac28f8:	89 d0                	mov    %edx,%eax
64ac28fa:	8b 4c 24 58          	mov    0x58(%esp),%ecx
64ac28fe:	8d 44 18 01          	lea    0x1(%eax,%ebx,1),%eax
64ac2902:	89 04 24             	mov    %eax,(%esp)
64ac2905:	89 4c 24 04          	mov    %ecx,0x4(%esp)
64ac2909:	e8 f2 9a 00 00       	call   64acc400 <_strcpy>
64ac290e:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
64ac2915:	00 
64ac2916:	89 1c 24             	mov    %ebx,(%esp)
64ac2919:	e8 6a 89 00 00       	call   64acb288 <_rb_w32_uopen>
64ac291e:	83 f8 ff             	cmp    $0xffffffff,%eax
64ac2921:	89 c5                	mov    %eax,%ebp
64ac2923:	0f 84 e0 0f 00 00    	je     64ac3909 <__fu17__ruby_version+0x77b>
64ac2929:	c7 04 24 00 28 00 00 	movl   $0x2800,(%esp)
64ac2930:	31 db                	xor    %ebx,%ebx
64ac2932:	be 00 28 00 00       	mov    $0x2800,%esi
64ac2937:	e8 24 89 00 00       	call   64acb260 <_ruby_xmalloc>
64ac293c:	89 c7                	mov    %eax,%edi
64ac293e:	66 90                	xchg   %ax,%ax
64ac2940:	8d 04 1f             	lea    (%edi,%ebx,1),%eax
64ac2943:	c7 44 24 08 00 04 00 	movl   $0x400,0x8(%esp)
64ac294a:	00 
64ac294b:	89 2c 24             	mov    %ebp,(%esp)
64ac294e:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2952:	e8 39 89 00 00       	call   64acb290 <_rb_w32_read>
64ac2957:	01 c3                	add    %eax,%ebx
64ac2959:	3d 00 04 00 00       	cmp    $0x400,%eax
64ac295e:	0f 85 3b 02 00 00    	jne    64ac2b9f <_rgloader_load+0xe2f>
64ac2964:	89 f0                	mov    %esi,%eax
64ac2966:	29 d8                	sub    %ebx,%eax
64ac2968:	3d ff 03 00 00       	cmp    $0x3ff,%eax
64ac296d:	77 d1                	ja     64ac2940 <_rgloader_load+0xbd0>
64ac296f:	01 f6                	add    %esi,%esi
64ac2971:	89 3c 24             	mov    %edi,(%esp)
64ac2974:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac2978:	e8 d3 88 00 00       	call   64acb250 <_ruby_xrealloc>
64ac297d:	89 c7                	mov    %eax,%edi
64ac297f:	eb bf                	jmp    64ac2940 <_rgloader_load+0xbd0>
64ac2981:	89 44 24 28          	mov    %eax,0x28(%esp)
64ac2985:	e8 d6 89 00 00       	call   64acb360 <_rb_hash_new>
64ac298a:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac298e:	89 c7                	mov    %eax,%edi
64ac2990:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac2995:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac2999:	89 04 24             	mov    %eax,(%esp)
64ac299c:	e8 c7 89 00 00       	call   64acb368 <_rb_hash_aset>
64ac29a1:	8b 54 24 28          	mov    0x28(%esp),%edx
64ac29a5:	e9 52 f6 ff ff       	jmp    64ac1ffc <_rgloader_load+0x28c>
64ac29aa:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
64ac29b1:	00 
64ac29b2:	89 1c 24             	mov    %ebx,(%esp)
64ac29b5:	e8 de 88 00 00       	call   64acb298 <_rb_w32_open>
64ac29ba:	83 f8 ff             	cmp    $0xffffffff,%eax
64ac29bd:	89 44 24 38          	mov    %eax,0x38(%esp)
64ac29c1:	0f 85 53 fb ff ff    	jne    64ac251a <_rgloader_load+0x7aa>
64ac29c7:	bb 0a 00 00 00       	mov    $0xa,%ebx
64ac29cc:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac29d0:	89 04 24             	mov    %eax,(%esp)
64ac29d3:	e8 e8 63 00 00       	call   64ac8dc0 <_free_license>
64ac29d8:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac29dc:	89 04 24             	mov    %eax,(%esp)
64ac29df:	e8 84 88 00 00       	call   64acb268 <_ruby_xfree>
64ac29e4:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac29e8:	89 04 24             	mov    %eax,(%esp)
64ac29eb:	e8 78 88 00 00       	call   64acb268 <_ruby_xfree>
64ac29f0:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac29f4:	89 04 24             	mov    %eax,(%esp)
64ac29f7:	e8 6c 88 00 00       	call   64acb268 <_ruby_xfree>
64ac29fc:	e8 d7 88 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac2a01:	89 1c 24             	mov    %ebx,(%esp)
64ac2a04:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2a08:	e8 93 ec ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac2a0d:	89 3c 24             	mov    %edi,(%esp)
64ac2a10:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
64ac2a17:	83 eb 0f             	sub    $0xf,%ebx
64ac2a1a:	e8 41 88 00 00       	call   64acb260 <_ruby_xmalloc>
64ac2a1f:	89 44 24 40          	mov    %eax,0x40(%esp)
64ac2a23:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac2a27:	8d 45 0c             	lea    0xc(%ebp),%eax
64ac2a2a:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
64ac2a31:	00 
64ac2a32:	89 74 24 0c          	mov    %esi,0xc(%esp)
64ac2a36:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac2a3a:	89 04 24             	mov    %eax,(%esp)
64ac2a3d:	e8 fe 5a 00 00       	call   64ac8540 <_lz_decompress>
64ac2a42:	85 c0                	test   %eax,%eax
64ac2a44:	75 0d                	jne    64ac2a53 <_rgloader_load+0xce3>
64ac2a46:	3b bc 24 94 00 00 00 	cmp    0x94(%esp),%edi
64ac2a4d:	0f 84 68 f9 ff ff    	je     64ac23bb <_rgloader_load+0x64b>
64ac2a53:	89 44 24 28          	mov    %eax,0x28(%esp)
64ac2a57:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac2a5b:	89 04 24             	mov    %eax,(%esp)
64ac2a5e:	e8 05 88 00 00       	call   64acb268 <_ruby_xfree>
64ac2a63:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac2a67:	89 04 24             	mov    %eax,(%esp)
64ac2a6a:	e8 f9 87 00 00       	call   64acb268 <_ruby_xfree>
64ac2a6f:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac2a73:	e9 2e 15 00 00       	jmp    64ac3fa6 <__fu2__rb_cObject+0x607>
64ac2a78:	90                   	nop
64ac2a79:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac2a80:	e8 db 88 00 00       	call   64acb360 <_rb_hash_new>
64ac2a85:	89 c3                	mov    %eax,%ebx
64ac2a87:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac2a8b:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac2a90:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac2a94:	89 04 24             	mov    %eax,(%esp)
64ac2a97:	e8 cc 88 00 00       	call   64acb368 <_rb_hash_aset>
64ac2a9c:	e9 20 fc ff ff       	jmp    64ac26c1 <_rgloader_load+0x951>
64ac2aa1:	e8 ba 88 00 00       	call   64acb360 <_rb_hash_new>
64ac2aa6:	89 c3                	mov    %eax,%ebx
64ac2aa8:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac2aac:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac2ab1:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac2ab5:	89 04 24             	mov    %eax,(%esp)
64ac2ab8:	e8 ab 88 00 00       	call   64acb368 <_rb_hash_aset>
64ac2abd:	e9 b9 fc ff ff       	jmp    64ac277b <_rgloader_load+0xa0b>
64ac2ac2:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
64ac2ac6:	01 c3                	add    %eax,%ebx
64ac2ac8:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac2acc:	89 04 24             	mov    %eax,(%esp)
64ac2acf:	e8 cc 87 00 00       	call   64acb2a0 <_rb_w32_close>
64ac2ad4:	85 db                	test   %ebx,%ebx
64ac2ad6:	74 45                	je     64ac2b1d <_rgloader_load+0xdad>
64ac2ad8:	80 7d 00 23          	cmpb   $0x23,0x0(%ebp)
64ac2adc:	89 ef                	mov    %ebp,%edi
64ac2ade:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%esp)
64ac2ae5:	00 
64ac2ae6:	0f 84 3f 08 00 00    	je     64ac332b <__fu17__ruby_version+0x19d>
64ac2aec:	8d 77 02             	lea    0x2(%edi),%esi
64ac2aef:	39 f3                	cmp    %esi,%ebx
64ac2af1:	89 f0                	mov    %esi,%eax
64ac2af3:	76 17                	jbe    64ac2b0c <_rgloader_load+0xd9c>
64ac2af5:	80 7f 02 20          	cmpb   $0x20,0x2(%edi)
64ac2af9:	75 0a                	jne    64ac2b05 <_rgloader_load+0xd95>
64ac2afb:	eb 33                	jmp    64ac2b30 <_rgloader_load+0xdc0>
64ac2afd:	8d 76 00             	lea    0x0(%esi),%esi
64ac2b00:	80 38 20             	cmpb   $0x20,(%eax)
64ac2b03:	74 2b                	je     64ac2b30 <_rgloader_load+0xdc0>
64ac2b05:	83 c0 01             	add    $0x1,%eax
64ac2b08:	39 c3                	cmp    %eax,%ebx
64ac2b0a:	75 f4                	jne    64ac2b00 <_rgloader_load+0xd90>
64ac2b0c:	c6 00 00             	movb   $0x0,(%eax)
64ac2b0f:	bf 32 e1 ac 64       	mov    $0x64ace132,%edi
64ac2b14:	b9 0c 00 00 00       	mov    $0xc,%ecx
64ac2b19:	f3 a6                	repz cmpsb %es:(%edi),%ds:(%esi)
64ac2b1b:	74 45                	je     64ac2b62 <_rgloader_load+0xdf2>
64ac2b1d:	89 2c 24             	mov    %ebp,(%esp)
64ac2b20:	bb 0a 00 00 00       	mov    $0xa,%ebx
64ac2b25:	e8 3e 87 00 00       	call   64acb268 <_ruby_xfree>
64ac2b2a:	e9 9d fe ff ff       	jmp    64ac29cc <_rgloader_load+0xc5c>
64ac2b2f:	90                   	nop
64ac2b30:	c6 00 00             	movb   $0x0,(%eax)
64ac2b33:	83 c0 01             	add    $0x1,%eax
64ac2b36:	39 c3                	cmp    %eax,%ebx
64ac2b38:	76 d5                	jbe    64ac2b0f <_rgloader_load+0xd9f>
64ac2b3a:	80 38 0a             	cmpb   $0xa,(%eax)
64ac2b3d:	75 f4                	jne    64ac2b33 <_rgloader_load+0xdc3>
64ac2b3f:	90                   	nop
64ac2b40:	83 c0 01             	add    $0x1,%eax
64ac2b43:	39 c3                	cmp    %eax,%ebx
64ac2b45:	76 c8                	jbe    64ac2b0f <_rgloader_load+0xd9f>
64ac2b47:	0f b6 10             	movzbl (%eax),%edx
64ac2b4a:	80 fa 0a             	cmp    $0xa,%dl
64ac2b4d:	74 f1                	je     64ac2b40 <_rgloader_load+0xdd0>
64ac2b4f:	80 fa 0d             	cmp    $0xd,%dl
64ac2b52:	74 ec                	je     64ac2b40 <_rgloader_load+0xdd0>
64ac2b54:	bf 32 e1 ac 64       	mov    $0x64ace132,%edi
64ac2b59:	b9 0c 00 00 00       	mov    $0xc,%ecx
64ac2b5e:	f3 a6                	repz cmpsb %es:(%edi),%ds:(%esi)
64ac2b60:	75 bb                	jne    64ac2b1d <_rgloader_load+0xdad>
64ac2b62:	29 c3                	sub    %eax,%ebx
64ac2b64:	89 04 24             	mov    %eax,(%esp)
64ac2b67:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac2b6b:	e8 50 52 00 00       	call   64ac7dc0 <__crc32nl>
64ac2b70:	8b 54 24 2c          	mov    0x2c(%esp),%edx
64ac2b74:	89 2c 24             	mov    %ebp,(%esp)
64ac2b77:	31 c2                	xor    %eax,%edx
64ac2b79:	39 54 24 60          	cmp    %edx,0x60(%esp)
64ac2b7d:	0f 84 2f f9 ff ff    	je     64ac24b2 <_rgloader_load+0x742>
64ac2b83:	e8 e0 86 00 00       	call   64acb268 <_ruby_xfree>
64ac2b88:	bb 11 00 00 00       	mov    $0x11,%ebx
64ac2b8d:	e9 3a fe ff ff       	jmp    64ac29cc <_rgloader_load+0xc5c>
64ac2b92:	8b 4c 24 3c          	mov    0x3c(%esp),%ecx
64ac2b96:	8d 5c 08 ff          	lea    -0x1(%eax,%ecx,1),%ebx
64ac2b9a:	e9 29 ff ff ff       	jmp    64ac2ac8 <_rgloader_load+0xd58>
64ac2b9f:	89 2c 24             	mov    %ebp,(%esp)
64ac2ba2:	e8 f9 86 00 00       	call   64acb2a0 <_rb_w32_close>
64ac2ba7:	83 fb 07             	cmp    $0x7,%ebx
64ac2baa:	0f 86 67 18 00 00    	jbe    64ac4417 <__fu2__rb_cObject+0xa78>
64ac2bb0:	a1 a4 d0 ac 64       	mov    0x64acd0a4,%eax
64ac2bb5:	89 04 24             	mov    %eax,(%esp)
64ac2bb8:	e8 3b 98 00 00       	call   64acc3f8 <_strlen>
64ac2bbd:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac2bc1:	89 c6                	mov    %eax,%esi
64ac2bc3:	83 c0 11             	add    $0x11,%eax
64ac2bc6:	89 04 24             	mov    %eax,(%esp)
64ac2bc9:	e8 92 86 00 00       	call   64acb260 <_ruby_xmalloc>
64ac2bce:	89 c5                	mov    %eax,%ebp
64ac2bd0:	89 44 24 28          	mov    %eax,0x28(%esp)
64ac2bd4:	a1 a4 d0 ac 64       	mov    0x64acd0a4,%eax
64ac2bd9:	89 2c 24             	mov    %ebp,(%esp)
64ac2bdc:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2be0:	e8 1b 98 00 00       	call   64acc400 <_strcpy>
64ac2be5:	8b 44 24 48          	mov    0x48(%esp),%eax
64ac2be9:	85 c0                	test   %eax,%eax
64ac2beb:	74 29                	je     64ac2c16 <_rgloader_load+0xea6>
64ac2bed:	89 04 24             	mov    %eax,(%esp)
64ac2bf0:	e8 03 98 00 00       	call   64acc3f8 <_strlen>
64ac2bf5:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2bf9:	8b 44 24 48          	mov    0x48(%esp),%eax
64ac2bfd:	89 ea                	mov    %ebp,%edx
64ac2bff:	01 f2                	add    %esi,%edx
64ac2c01:	89 54 24 08          	mov    %edx,0x8(%esp)
64ac2c05:	89 04 24             	mov    %eax,(%esp)
64ac2c08:	e8 d3 6e 00 00       	call   64ac9ae0 <_md5_encode>
64ac2c0d:	89 f1                	mov    %esi,%ecx
64ac2c0f:	83 c1 10             	add    $0x10,%ecx
64ac2c12:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
64ac2c16:	8b 2f                	mov    (%edi),%ebp
64ac2c18:	8d 43 f8             	lea    -0x8(%ebx),%eax
64ac2c1b:	39 e8                	cmp    %ebp,%eax
64ac2c1d:	0f 46 e8             	cmovbe %eax,%ebp
64ac2c20:	8b 47 04             	mov    0x4(%edi),%eax
64ac2c23:	89 44 24 3c          	mov    %eax,0x3c(%esp)
64ac2c27:	8d 45 ff             	lea    -0x1(%ebp),%eax
64ac2c2a:	83 e0 f8             	and    $0xfffffff8,%eax
64ac2c2d:	8d 50 08             	lea    0x8(%eax),%edx
64ac2c30:	83 c0 0f             	add    $0xf,%eax
64ac2c33:	89 04 24             	mov    %eax,(%esp)
64ac2c36:	89 54 24 48          	mov    %edx,0x48(%esp)
64ac2c3a:	e8 21 86 00 00       	call   64acb260 <_ruby_xmalloc>
64ac2c3f:	89 c1                	mov    %eax,%ecx
64ac2c41:	89 c2                	mov    %eax,%edx
64ac2c43:	89 44 24 38          	mov    %eax,0x38(%esp)
64ac2c47:	83 e1 07             	and    $0x7,%ecx
64ac2c4a:	b8 08 00 00 00       	mov    $0x8,%eax
64ac2c4f:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac2c56:	00 
64ac2c57:	29 c8                	sub    %ecx,%eax
64ac2c59:	85 c9                	test   %ecx,%ecx
64ac2c5b:	b9 00 00 00 00       	mov    $0x0,%ecx
64ac2c60:	0f 44 c1             	cmove  %ecx,%eax
64ac2c63:	8d 34 02             	lea    (%edx,%eax,1),%esi
64ac2c66:	8b 54 24 48          	mov    0x48(%esp),%edx
64ac2c6a:	89 34 24             	mov    %esi,(%esp)
64ac2c6d:	89 54 24 08          	mov    %edx,0x8(%esp)
64ac2c71:	e8 b2 97 00 00       	call   64acc428 <_memset>
64ac2c76:	8d 57 08             	lea    0x8(%edi),%edx
64ac2c79:	89 6c 24 08          	mov    %ebp,0x8(%esp)
64ac2c7d:	89 34 24             	mov    %esi,(%esp)
64ac2c80:	89 54 24 04          	mov    %edx,0x4(%esp)
64ac2c84:	e8 a7 97 00 00       	call   64acc430 <_memcpy>
64ac2c89:	8b 54 24 2c          	mov    0x2c(%esp),%edx
64ac2c8d:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac2c91:	89 54 24 08          	mov    %edx,0x8(%esp)
64ac2c95:	8d 94 24 98 04 00 00 	lea    0x498(%esp),%edx
64ac2c9c:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2ca0:	89 14 24             	mov    %edx,(%esp)
64ac2ca3:	e8 48 42 00 00       	call   64ac6ef0 <_bf_init>
64ac2ca8:	8d 94 24 98 04 00 00 	lea    0x498(%esp),%edx
64ac2caf:	89 6c 24 08          	mov    %ebp,0x8(%esp)
64ac2cb3:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac2cb7:	89 14 24             	mov    %edx,(%esp)
64ac2cba:	e8 31 4d 00 00       	call   64ac79f0 <_bf_decrypt_buffer>
64ac2cbf:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac2cc3:	89 04 24             	mov    %eax,(%esp)
64ac2cc6:	e8 9d 85 00 00       	call   64acb268 <_ruby_xfree>
64ac2ccb:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac2ccf:	89 34 24             	mov    %esi,(%esp)
64ac2cd2:	e8 b9 50 00 00       	call   64ac7d90 <__crc32>
64ac2cd7:	39 44 24 3c          	cmp    %eax,0x3c(%esp)
64ac2cdb:	0f 85 72 17 00 00    	jne    64ac4453 <__fu2__rb_cObject+0xab4>
64ac2ce1:	89 34 24             	mov    %esi,(%esp)
64ac2ce4:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
64ac2ceb:	00 
64ac2cec:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac2cf0:	e8 eb 1c 00 00       	call   64ac49e0 <_mstream_open_ex>
64ac2cf5:	89 c6                	mov    %eax,%esi
64ac2cf7:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac2cfb:	89 34 24             	mov    %esi,(%esp)
64ac2cfe:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2d02:	e8 19 5e 00 00       	call   64ac8b20 <_decode_license>
64ac2d07:	89 34 24             	mov    %esi,(%esp)
64ac2d0a:	e8 31 1d 00 00       	call   64ac4a40 <_mstream_close>
64ac2d0f:	8b 4c 24 30          	mov    0x30(%esp),%ecx
64ac2d13:	85 c9                	test   %ecx,%ecx
64ac2d15:	74 37                	je     64ac2d4e <_rgloader_load+0xfde>
64ac2d17:	8b 81 30 07 00 00    	mov    0x730(%ecx),%eax
64ac2d1d:	85 c0                	test   %eax,%eax
64ac2d1f:	74 2d                	je     64ac2d4e <_rgloader_load+0xfde>
64ac2d21:	83 eb 0a             	sub    $0xa,%ebx
64ac2d24:	29 eb                	sub    %ebp,%ebx
64ac2d26:	39 d8                	cmp    %ebx,%eax
64ac2d28:	0f 87 65 09 00 00    	ja     64ac3693 <__fu17__ruby_version+0x505>
64ac2d2e:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2d32:	8d 44 2f 0a          	lea    0xa(%edi,%ebp,1),%eax
64ac2d36:	89 04 24             	mov    %eax,(%esp)
64ac2d39:	e8 52 50 00 00       	call   64ac7d90 <__crc32>
64ac2d3e:	8b 4c 24 30          	mov    0x30(%esp),%ecx
64ac2d42:	3b 81 34 07 00 00    	cmp    0x734(%ecx),%eax
64ac2d48:	0f 85 b5 16 00 00    	jne    64ac4403 <__fu2__rb_cObject+0xa64>
64ac2d4e:	89 3c 24             	mov    %edi,(%esp)
64ac2d51:	e8 12 85 00 00       	call   64acb268 <_ruby_xfree>
64ac2d56:	8b 4c 24 30          	mov    0x30(%esp),%ecx
64ac2d5a:	85 c9                	test   %ecx,%ecx
64ac2d5c:	0f 84 be 02 00 00    	je     64ac3020 <_rgloader_load+0x12b0>
64ac2d62:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac2d66:	8b 98 18 07 00 00    	mov    0x718(%eax),%ebx
64ac2d6c:	85 db                	test   %ebx,%ebx
64ac2d6e:	75 0c                	jne    64ac2d7c <_rgloader_load+0x100c>
64ac2d70:	8b 4c 24 54          	mov    0x54(%esp),%ecx
64ac2d74:	89 88 18 07 00 00    	mov    %ecx,0x718(%eax)
64ac2d7a:	89 cb                	mov    %ecx,%ebx
64ac2d7c:	e8 57 85 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac2d81:	89 04 24             	mov    %eax,(%esp)
64ac2d84:	e8 47 85 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac2d89:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2d8d:	89 c6                	mov    %eax,%esi
64ac2d8f:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac2d94:	89 04 24             	mov    %eax,(%esp)
64ac2d97:	e8 d4 85 00 00       	call   64acb370 <_rb_hash_aref>
64ac2d9c:	c7 04 24 4a e1 ac 64 	movl   $0x64ace14a,(%esp)
64ac2da3:	89 c7                	mov    %eax,%edi
64ac2da5:	e8 26 85 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac2daa:	83 ff 04             	cmp    $0x4,%edi
64ac2dad:	89 c5                	mov    %eax,%ebp
64ac2daf:	0f 84 2b 0d 00 00    	je     64ac3ae0 <__fu2__rb_cObject+0x141>
64ac2db5:	81 fb ff ff ff 3f    	cmp    $0x3fffffff,%ebx
64ac2dbb:	8d 44 1b 01          	lea    0x1(%ebx,%ebx,1),%eax
64ac2dbf:	76 08                	jbe    64ac2dc9 <_rgloader_load+0x1059>
64ac2dc1:	89 1c 24             	mov    %ebx,(%esp)
64ac2dc4:	e8 e7 84 00 00       	call   64acb2b0 <_rb_uint2big>
64ac2dc9:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac2dcd:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac2dd1:	89 3c 24             	mov    %edi,(%esp)
64ac2dd4:	e8 8f 85 00 00       	call   64acb368 <_rb_hash_aset>
64ac2dd9:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac2ddd:	8b 88 20 03 00 00    	mov    0x320(%eax),%ecx
64ac2de3:	85 c9                	test   %ecx,%ecx
64ac2de5:	74 41                	je     64ac2e28 <_rgloader_load+0x10b8>
64ac2de7:	8b 54 24 50          	mov    0x50(%esp),%edx
64ac2deb:	85 d2                	test   %edx,%edx
64ac2ded:	0f 84 9a 0b 00 00    	je     64ac398d <__fu17__ruby_version+0x7ff>
64ac2df3:	8b 54 24 30          	mov    0x30(%esp),%edx
64ac2df7:	8b 74 24 50          	mov    0x50(%esp),%esi
64ac2dfb:	8b 02                	mov    (%edx),%eax
64ac2dfd:	31 f0                	xor    %esi,%eax
64ac2dff:	85 42 04             	test   %eax,0x4(%edx)
64ac2e02:	74 24                	je     64ac2e28 <_rgloader_load+0x10b8>
64ac2e04:	31 c0                	xor    %eax,%eax
64ac2e06:	eb 13                	jmp    64ac2e1b <_rgloader_load+0x10ab>
64ac2e08:	90                   	nop
64ac2e09:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac2e10:	8b 1c c2             	mov    (%edx,%eax,8),%ebx
64ac2e13:	31 f3                	xor    %esi,%ebx
64ac2e15:	85 5c c2 04          	test   %ebx,0x4(%edx,%eax,8)
64ac2e19:	74 0d                	je     64ac2e28 <_rgloader_load+0x10b8>
64ac2e1b:	83 c0 01             	add    $0x1,%eax
64ac2e1e:	39 c8                	cmp    %ecx,%eax
64ac2e20:	72 ee                	jb     64ac2e10 <_rgloader_load+0x10a0>
64ac2e22:	0f 84 67 0c 00 00    	je     64ac3a8f <__fu2__rb_cObject+0xf0>
64ac2e28:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac2e2c:	8b 80 10 07 00 00    	mov    0x710(%eax),%eax
64ac2e32:	85 c0                	test   %eax,%eax
64ac2e34:	0f 84 0d 01 00 00    	je     64ac2f47 <_rgloader_load+0x11d7>
64ac2e3a:	8b 44 24 34          	mov    0x34(%esp),%eax
64ac2e3e:	85 c0                	test   %eax,%eax
64ac2e40:	0f 84 d5 13 00 00    	je     64ac421b <__fu2__rb_cObject+0x87c>
64ac2e46:	8b 5c 24 34          	mov    0x34(%esp),%ebx
64ac2e4a:	89 1c 24             	mov    %ebx,(%esp)
64ac2e4d:	e8 a6 95 00 00       	call   64acc3f8 <_strlen>
64ac2e52:	89 c1                	mov    %eax,%ecx
64ac2e54:	89 44 24 28          	mov    %eax,0x28(%esp)
64ac2e58:	89 d8                	mov    %ebx,%eax
64ac2e5a:	01 cb                	add    %ecx,%ebx
64ac2e5c:	39 d8                	cmp    %ebx,%eax
64ac2e5e:	73 34                	jae    64ac2e94 <_rgloader_load+0x1124>
64ac2e60:	8b 7c 24 34          	mov    0x34(%esp),%edi
64ac2e64:	8b 35 d4 53 ad 64    	mov    0x64ad53d4,%esi
64ac2e6a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac2e70:	0f b6 07             	movzbl (%edi),%eax
64ac2e73:	83 c7 01             	add    $0x1,%edi
64ac2e76:	89 04 24             	mov    %eax,(%esp)
64ac2e79:	ff d6                	call   *%esi
64ac2e7b:	88 47 ff             	mov    %al,-0x1(%edi)
64ac2e7e:	39 df                	cmp    %ebx,%edi
64ac2e80:	72 ee                	jb     64ac2e70 <_rgloader_load+0x1100>
64ac2e82:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac2e86:	8b 80 10 07 00 00    	mov    0x710(%eax),%eax
64ac2e8c:	85 c0                	test   %eax,%eax
64ac2e8e:	0f 84 e4 13 00 00    	je     64ac4278 <__fu2__rb_cObject+0x8d9>
64ac2e94:	8b 44 24 34          	mov    0x34(%esp),%eax
64ac2e98:	8b 1d d4 53 ad 64    	mov    0x64ad53d4,%ebx
64ac2e9e:	31 ed                	xor    %ebp,%ebp
64ac2ea0:	83 c0 04             	add    $0x4,%eax
64ac2ea3:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac2ea7:	89 f6                	mov    %esi,%esi
64ac2ea9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac2eb0:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac2eb4:	8b b4 a8 80 05 00 00 	mov    0x580(%eax,%ebp,4),%esi
64ac2ebb:	89 34 24             	mov    %esi,(%esp)
64ac2ebe:	e8 35 95 00 00       	call   64acc3f8 <_strlen>
64ac2ec3:	8d 3c 06             	lea    (%esi,%eax,1),%edi
64ac2ec6:	39 fe                	cmp    %edi,%esi
64ac2ec8:	73 23                	jae    64ac2eed <_rgloader_load+0x117d>
64ac2eca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac2ed0:	0f b6 06             	movzbl (%esi),%eax
64ac2ed3:	83 c6 01             	add    $0x1,%esi
64ac2ed6:	89 04 24             	mov    %eax,(%esp)
64ac2ed9:	ff d3                	call   *%ebx
64ac2edb:	88 46 ff             	mov    %al,-0x1(%esi)
64ac2ede:	39 f7                	cmp    %esi,%edi
64ac2ee0:	75 ee                	jne    64ac2ed0 <_rgloader_load+0x1160>
64ac2ee2:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac2ee6:	8b b4 a8 80 05 00 00 	mov    0x580(%eax,%ebp,4),%esi
64ac2eed:	8b 44 24 34          	mov    0x34(%esp),%eax
64ac2ef1:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64ac2ef8:	00 
64ac2ef9:	89 34 24             	mov    %esi,(%esp)
64ac2efc:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac2f00:	e8 ab 71 00 00       	call   64aca0b0 <_fnmatch>
64ac2f05:	85 c0                	test   %eax,%eax
64ac2f07:	0f 84 fe 03 00 00    	je     64ac330b <__fu17__ruby_version+0x17d>
64ac2f0d:	83 7c 24 28 04       	cmpl   $0x4,0x28(%esp)
64ac2f12:	76 16                	jbe    64ac2f2a <_rgloader_load+0x11ba>
64ac2f14:	8b 74 24 34          	mov    0x34(%esp),%esi
64ac2f18:	bf 57 e1 ac 64       	mov    $0x64ace157,%edi
64ac2f1d:	b9 04 00 00 00       	mov    $0x4,%ecx
64ac2f22:	f3 a6                	repz cmpsb %es:(%edi),%ds:(%esi)
64ac2f24:	0f 84 b6 03 00 00    	je     64ac32e0 <__fu17__ruby_version+0x152>
64ac2f2a:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac2f2e:	83 c5 01             	add    $0x1,%ebp
64ac2f31:	8b 80 10 07 00 00    	mov    0x710(%eax),%eax
64ac2f37:	39 e8                	cmp    %ebp,%eax
64ac2f39:	0f 87 71 ff ff ff    	ja     64ac2eb0 <_rgloader_load+0x1140>
64ac2f3f:	39 e8                	cmp    %ebp,%eax
64ac2f41:	0f 84 31 13 00 00    	je     64ac4278 <__fu2__rb_cObject+0x8d9>
64ac2f47:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac2f4b:	8b 98 7c 05 00 00    	mov    0x57c(%eax),%ebx
64ac2f51:	85 db                	test   %ebx,%ebx
64ac2f53:	0f 85 27 06 00 00    	jne    64ac3580 <__fu17__ruby_version+0x3f2>
64ac2f59:	8b 80 c8 08 00 00    	mov    0x8c8(%eax),%eax
64ac2f5f:	85 c0                	test   %eax,%eax
64ac2f61:	0f 85 39 05 00 00    	jne    64ac34a0 <__fu17__ruby_version+0x312>
64ac2f67:	8b 6c 24 4c          	mov    0x4c(%esp),%ebp
64ac2f6b:	85 ed                	test   %ebp,%ebp
64ac2f6d:	74 18                	je     64ac2f87 <_rgloader_load+0x1217>
64ac2f6f:	8b 7c 24 34          	mov    0x34(%esp),%edi
64ac2f73:	85 ff                	test   %edi,%edi
64ac2f75:	0f 84 67 12 00 00    	je     64ac41e2 <__fu2__rb_cObject+0x843>
64ac2f7b:	8b 74 24 50          	mov    0x50(%esp),%esi
64ac2f7f:	85 f6                	test   %esi,%esi
64ac2f81:	0f 84 26 07 00 00    	je     64ac36ad <__fu17__ruby_version+0x51f>
64ac2f87:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac2f8b:	8b b8 2c 07 00 00    	mov    0x72c(%eax),%edi
64ac2f91:	85 ff                	test   %edi,%edi
64ac2f93:	0f 84 69 02 00 00    	je     64ac3202 <__fu17__ruby_version+0x74>
64ac2f99:	8b 1d e8 31 ad 64    	mov    0x64ad31e8,%ebx
64ac2f9f:	85 db                	test   %ebx,%ebx
64ac2fa1:	0f 85 5b 02 00 00    	jne    64ac3202 <__fu17__ruby_version+0x74>
64ac2fa7:	0f b6 07             	movzbl (%edi),%eax
64ac2faa:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
64ac2fb1:	84 c0                	test   %al,%al
64ac2fb3:	89 fb                	mov    %edi,%ebx
64ac2fb5:	75 17                	jne    64ac2fce <_rgloader_load+0x125e>
64ac2fb7:	e9 14 02 00 00       	jmp    64ac31d0 <__fu17__ruby_version+0x42>
64ac2fbc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac2fc0:	83 c3 01             	add    $0x1,%ebx
64ac2fc3:	0f b6 03             	movzbl (%ebx),%eax
64ac2fc6:	84 c0                	test   %al,%al
64ac2fc8:	0f 84 02 02 00 00    	je     64ac31d0 <__fu17__ruby_version+0x42>
64ac2fce:	3c 2c                	cmp    $0x2c,%al
64ac2fd0:	0f 84 fa 01 00 00    	je     64ac31d0 <__fu17__ruby_version+0x42>
64ac2fd6:	3c 3b                	cmp    $0x3b,%al
64ac2fd8:	75 e6                	jne    64ac2fc0 <_rgloader_load+0x1250>
64ac2fda:	c6 03 00             	movb   $0x0,(%ebx)
64ac2fdd:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac2fe1:	83 c3 01             	add    $0x1,%ebx
64ac2fe4:	89 3c 24             	mov    %edi,(%esp)
64ac2fe7:	e8 94 5f 00 00       	call   64ac8f80 <_get_ntp_time>
64ac2fec:	85 c0                	test   %eax,%eax
64ac2fee:	0f 85 f8 01 00 00    	jne    64ac31ec <__fu17__ruby_version+0x5e>
64ac2ff4:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac2ff8:	89 3c 24             	mov    %edi,(%esp)
64ac2ffb:	e8 20 5e 00 00       	call   64ac8e20 <_get_utc_time>
64ac3000:	85 c0                	test   %eax,%eax
64ac3002:	0f 85 e4 01 00 00    	jne    64ac31ec <__fu17__ruby_version+0x5e>
64ac3008:	0f b6 03             	movzbl (%ebx),%eax
64ac300b:	84 c0                	test   %al,%al
64ac300d:	0f 84 af 0f 00 00    	je     64ac3fc2 <__fu2__rb_cObject+0x623>
64ac3013:	89 df                	mov    %ebx,%edi
64ac3015:	eb 9a                	jmp    64ac2fb1 <_rgloader_load+0x1241>
64ac3017:	89 f6                	mov    %esi,%esi
64ac3019:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac3020:	8b 44 24 6c          	mov    0x6c(%esp),%eax
64ac3024:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
64ac302b:	00 
64ac302c:	c7 05 64 37 ad 64 00 	movl   $0x0,0x64ad3764
64ac3033:	00 00 00 
64ac3036:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac303a:	8b 44 24 68          	mov    0x68(%esp),%eax
64ac303e:	89 04 24             	mov    %eax,(%esp)
64ac3041:	e8 9a 19 00 00       	call   64ac49e0 <_mstream_open_ex>
64ac3046:	85 c0                	test   %eax,%eax
64ac3048:	89 c7                	mov    %eax,%edi
64ac304a:	0f 84 52 13 00 00    	je     64ac43a2 <__fu2__rb_cObject+0xa03>
64ac3050:	83 7c 24 64 02       	cmpl   $0x2,0x64(%esp)
64ac3055:	0f 8f 90 00 00 00    	jg     64ac30eb <_rgloader_load+0x137b>
64ac305b:	90                   	nop
64ac305c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac3060:	89 3c 24             	mov    %edi,(%esp)
64ac3063:	e8 78 20 00 00       	call   64ac50e0 <__decode_long>
64ac3068:	85 c0                	test   %eax,%eax
64ac306a:	89 c6                	mov    %eax,%esi
64ac306c:	0f 84 cc 00 00 00    	je     64ac313e <_rgloader_load+0x13ce>
64ac3072:	83 3d 64 37 ad 64 05 	cmpl   $0x5,0x64ad3764
64ac3079:	0f 86 21 01 00 00    	jbe    64ac31a0 <__fu17__ruby_version+0x12>
64ac307f:	c7 05 04 32 ad 64 04 	movl   $0x4,0x64ad3204
64ac3086:	00 00 00 
64ac3089:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac308d:	89 04 24             	mov    %eax,(%esp)
64ac3090:	e8 d3 81 00 00       	call   64acb268 <_ruby_xfree>
64ac3095:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3099:	89 04 24             	mov    %eax,(%esp)
64ac309c:	e8 1f 5d 00 00       	call   64ac8dc0 <_free_license>
64ac30a1:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac30a5:	85 c0                	test   %eax,%eax
64ac30a7:	74 08                	je     64ac30b1 <_rgloader_load+0x1341>
64ac30a9:	89 04 24             	mov    %eax,(%esp)
64ac30ac:	e8 b7 81 00 00       	call   64acb268 <_ruby_xfree>
64ac30b1:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac30b5:	89 04 24             	mov    %eax,(%esp)
64ac30b8:	e8 ab 81 00 00       	call   64acb268 <_ruby_xfree>
64ac30bd:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac30c1:	89 04 24             	mov    %eax,(%esp)
64ac30c4:	e8 9f 81 00 00       	call   64acb268 <_ruby_xfree>
64ac30c9:	83 3d 04 32 ad 64 04 	cmpl   $0x4,0x64ad3204
64ac30d0:	0f 84 4a 0f 00 00    	je     64ac4020 <__fu2__rb_cObject+0x681>
64ac30d6:	e8 fd 81 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac30db:	c7 04 24 0b 00 00 00 	movl   $0xb,(%esp)
64ac30e2:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac30e6:	e8 b5 e5 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac30eb:	89 3c 24             	mov    %edi,(%esp)
64ac30ee:	e8 ed 1f 00 00       	call   64ac50e0 <__decode_long>
64ac30f3:	85 c0                	test   %eax,%eax
64ac30f5:	89 c6                	mov    %eax,%esi
64ac30f7:	74 45                	je     64ac313e <_rgloader_load+0x13ce>
64ac30f9:	89 3c 24             	mov    %edi,(%esp)
64ac30fc:	e8 df 1f 00 00       	call   64ac50e0 <__decode_long>
64ac3101:	83 f8 05             	cmp    $0x5,%eax
64ac3104:	a3 64 37 ad 64       	mov    %eax,0x64ad3764
64ac3109:	0f 87 70 ff ff ff    	ja     64ac307f <_rgloader_load+0x130f>
64ac310f:	89 3c 24             	mov    %edi,(%esp)
64ac3112:	e8 c9 1f 00 00       	call   64ac50e0 <__decode_long>
64ac3117:	83 fe 1b             	cmp    $0x1b,%esi
64ac311a:	0f 84 1c 0b 00 00    	je     64ac3c3c <__fu2__rb_cObject+0x29d>
64ac3120:	01 47 08             	add    %eax,0x8(%edi)
64ac3123:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac3128:	85 c0                	test   %eax,%eax
64ac312a:	0f 85 59 ff ff ff    	jne    64ac3089 <_rgloader_load+0x1319>
64ac3130:	89 3c 24             	mov    %edi,(%esp)
64ac3133:	e8 a8 1f 00 00       	call   64ac50e0 <__decode_long>
64ac3138:	85 c0                	test   %eax,%eax
64ac313a:	89 c6                	mov    %eax,%esi
64ac313c:	75 bb                	jne    64ac30f9 <_rgloader_load+0x1389>
64ac313e:	89 3c 24             	mov    %edi,(%esp)
64ac3141:	e8 fa 18 00 00       	call   64ac4a40 <_mstream_close>
64ac3146:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac314a:	89 04 24             	mov    %eax,(%esp)
64ac314d:	e8 16 81 00 00       	call   64acb268 <_ruby_xfree>
64ac3152:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3156:	89 04 24             	mov    %eax,(%esp)
64ac3159:	e8 62 5c 00 00       	call   64ac8dc0 <_free_license>
64ac315e:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac3162:	85 c0                	test   %eax,%eax
64ac3164:	74 0c                	je     64ac3172 <_rgloader_load+0x1402>
64ac3166:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac316a:	89 04 24             	mov    %eax,(%esp)
64ac316d:	e8 f6 80 00 00       	call   64acb268 <_ruby_xfree>
64ac3172:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac3176:	89 04 24             	mov    %eax,(%esp)
64ac3179:	e8 ea 80 00 00       	call   64acb268 <_ruby_xfree>
64ac317e:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac3182:	89 04 24             	mov    %eax,(%esp)
64ac3185:	e8 de 80 00 00       	call   64acb268 <_ruby_xfree>
64ac318a:	c7                   	.byte 0xc7
64ac318b:	44                   	inc    %esp
64ac318c:	24 04                	and    $0x4,%al

64ac318e <__fu17__ruby_version>:
64ac318e:	34 55                	xor    $0x55,%al
64ac3190:	ad                   	lods   %ds:(%esi),%eax
64ac3191:	64 c7 04 24 07 00 00 	movl   $0x7,%fs:(%esp)
64ac3198:	00 
64ac3199:	e8 02 e5 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac319e:	66 90                	xchg   %ax,%ax
64ac31a0:	89 3c 24             	mov    %edi,(%esp)
64ac31a3:	e8 38 1f 00 00       	call   64ac50e0 <__decode_long>
64ac31a8:	83 fe 1b             	cmp    $0x1b,%esi
64ac31ab:	0f 84 8b 0a 00 00    	je     64ac3c3c <__fu2__rb_cObject+0x29d>
64ac31b1:	01 47 08             	add    %eax,0x8(%edi)
64ac31b4:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac31b9:	85 c0                	test   %eax,%eax
64ac31bb:	0f 84 9f fe ff ff    	je     64ac3060 <_rgloader_load+0x12f0>
64ac31c1:	e9 c3 fe ff ff       	jmp    64ac3089 <_rgloader_load+0x1319>
64ac31c6:	8d 76 00             	lea    0x0(%esi),%esi
64ac31c9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac31d0:	84 c0                	test   %al,%al
64ac31d2:	0f 85 02 fe ff ff    	jne    64ac2fda <_rgloader_load+0x126a>
64ac31d8:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac31dc:	89 3c 24             	mov    %edi,(%esp)
64ac31df:	e8 9c 5d 00 00       	call   64ac8f80 <_get_ntp_time>
64ac31e4:	85 c0                	test   %eax,%eax
64ac31e6:	0f 84 08 fe ff ff    	je     64ac2ff4 <_rgloader_load+0x1284>
64ac31ec:	8b 84 24 94 00 00 00 	mov    0x94(%esp),%eax
64ac31f3:	c7 05 e8 31 ad 64 01 	movl   $0x1,0x64ad31e8
64ac31fa:	00 00 00 
64ac31fd:	a3 e4 31 ad 64       	mov    %eax,0x64ad31e4
64ac3202:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3206:	8b a8 14 07 00 00    	mov    0x714(%eax),%ebp
64ac320c:	85 ed                	test   %ebp,%ebp
64ac320e:	0f 85 9c 01 00 00    	jne    64ac33b0 <__fu17__ruby_version+0x222>
64ac3214:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3218:	8b 90 28 07 00 00    	mov    0x728(%eax),%edx
64ac321e:	85 d2                	test   %edx,%edx
64ac3220:	0f 84 fa fd ff ff    	je     64ac3020 <_rgloader_load+0x12b0>
64ac3226:	31 ed                	xor    %ebp,%ebp
64ac3228:	89 c6                	mov    %eax,%esi
64ac322a:	eb 35                	jmp    64ac3261 <__fu17__ruby_version+0xd3>
64ac322c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac3230:	85 d2                	test   %edx,%edx
64ac3232:	b8 d9 e0 ac 64       	mov    $0x64ace0d9,%eax
64ac3237:	0f 44 d0             	cmove  %eax,%edx
64ac323a:	83 c5 01             	add    $0x1,%ebp
64ac323d:	89 14 24             	mov    %edx,(%esp)
64ac3240:	e8 8b 80 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac3245:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac3249:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac324d:	89 1c 24             	mov    %ebx,(%esp)
64ac3250:	e8 13 81 00 00       	call   64acb368 <_rb_hash_aset>
64ac3255:	39 ae 28 07 00 00    	cmp    %ebp,0x728(%esi)
64ac325b:	0f 86 bf fd ff ff    	jbe    64ac3020 <_rgloader_load+0x12b0>
64ac3261:	8b 86 24 07 00 00    	mov    0x724(%esi),%eax
64ac3267:	8b 14 a8             	mov    (%eax,%ebp,4),%edx
64ac326a:	8b 86 20 07 00 00    	mov    0x720(%esi),%eax
64ac3270:	89 54 24 28          	mov    %edx,0x28(%esp)
64ac3274:	8b 3c a8             	mov    (%eax,%ebp,4),%edi
64ac3277:	e8 5c 80 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac327c:	89 04 24             	mov    %eax,(%esp)
64ac327f:	e8 4c 80 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac3284:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac3288:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac328c:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac3291:	89 04 24             	mov    %eax,(%esp)
64ac3294:	e8 d7 80 00 00       	call   64acb370 <_rb_hash_aref>
64ac3299:	89 3c 24             	mov    %edi,(%esp)
64ac329c:	89 c3                	mov    %eax,%ebx
64ac329e:	e8 2d 80 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac32a3:	83 fb 04             	cmp    $0x4,%ebx
64ac32a6:	89 c7                	mov    %eax,%edi
64ac32a8:	8b 54 24 28          	mov    0x28(%esp),%edx
64ac32ac:	75 82                	jne    64ac3230 <__fu17__ruby_version+0xa2>
64ac32ae:	e8 ad 80 00 00       	call   64acb360 <_rb_hash_new>
64ac32b3:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac32b7:	89 c3                	mov    %eax,%ebx
64ac32b9:	8b 44 24 2c          	mov    0x2c(%esp),%eax
64ac32bd:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac32c1:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac32c6:	89 04 24             	mov    %eax,(%esp)
64ac32c9:	e8 9a 80 00 00       	call   64acb368 <_rb_hash_aset>
64ac32ce:	8b 54 24 28          	mov    0x28(%esp),%edx
64ac32d2:	e9 59 ff ff ff       	jmp    64ac3230 <__fu17__ruby_version+0xa2>
64ac32d7:	89 f6                	mov    %esi,%esi
64ac32d9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac32e0:	8b 44 24 2c          	mov    0x2c(%esp),%eax
64ac32e4:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64ac32eb:	00 
64ac32ec:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac32f0:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac32f4:	8b 84 a8 80 05 00 00 	mov    0x580(%eax,%ebp,4),%eax
64ac32fb:	89 04 24             	mov    %eax,(%esp)
64ac32fe:	e8 ad 6d 00 00       	call   64aca0b0 <_fnmatch>
64ac3303:	85 c0                	test   %eax,%eax
64ac3305:	0f 85 1f fc ff ff    	jne    64ac2f2a <_rgloader_load+0x11ba>
64ac330b:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac330f:	8b 80 10 07 00 00    	mov    0x710(%eax),%eax
64ac3315:	e9 25 fc ff ff       	jmp    64ac2f3f <_rgloader_load+0x11cf>
64ac331a:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac331e:	89 04 24             	mov    %eax,(%esp)
64ac3321:	e8 7a 7f 00 00       	call   64acb2a0 <_rb_w32_close>
64ac3326:	e9 f2 f7 ff ff       	jmp    64ac2b1d <_rgloader_load+0xdad>
64ac332b:	80 7d 01 21          	cmpb   $0x21,0x1(%ebp)
64ac332f:	0f 85 b7 f7 ff ff    	jne    64ac2aec <_rgloader_load+0xd7c>
64ac3335:	39 dd                	cmp    %ebx,%ebp
64ac3337:	72 10                	jb     64ac3349 <__fu17__ruby_version+0x1bb>
64ac3339:	e9 e0 0f 00 00       	jmp    64ac431e <__fu2__rb_cObject+0x97f>
64ac333e:	66 90                	xchg   %ax,%ax
64ac3340:	80 3f 0a             	cmpb   $0xa,(%edi)
64ac3343:	0f 84 ec 0c 00 00    	je     64ac4035 <__fu2__rb_cObject+0x696>
64ac3349:	83 c7 01             	add    $0x1,%edi
64ac334c:	39 fb                	cmp    %edi,%ebx
64ac334e:	75 f0                	jne    64ac3340 <__fu17__ruby_version+0x1b2>
64ac3350:	89 d8                	mov    %ebx,%eax
64ac3352:	29 e8                	sub    %ebp,%eax
64ac3354:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac3358:	89 2c 24             	mov    %ebp,(%esp)
64ac335b:	e8 60 4a 00 00       	call   64ac7dc0 <__crc32nl>
64ac3360:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac3364:	e9 83 f7 ff ff       	jmp    64ac2aec <_rgloader_load+0xd7c>
64ac3369:	b8 0a e1 ac 64       	mov    $0x64ace10a,%eax
64ac336e:	e8 fd e1 ff ff       	call   64ac1570 <___gcc_deregister_frame+0x30>
64ac3373:	85 c0                	test   %eax,%eax
64ac3375:	0f 85 85 ee ff ff    	jne    64ac2200 <_rgloader_load+0x490>
64ac337b:	c7 44 24 50 00 00 00 	movl   $0x0,0x50(%esp)
64ac3382:	00 
64ac3383:	e9 03 ef ff ff       	jmp    64ac228b <_rgloader_load+0x51b>
64ac3388:	b8 cf e0 ac 64       	mov    $0x64ace0cf,%eax
64ac338d:	e8 de e1 ff ff       	call   64ac1570 <___gcc_deregister_frame+0x30>
64ac3392:	85 c0                	test   %eax,%eax
64ac3394:	89 44 24 34          	mov    %eax,0x34(%esp)
64ac3398:	0f 84 30 ed ff ff    	je     64ac20ce <_rgloader_load+0x35e>
64ac339e:	e9 13 ef ff ff       	jmp    64ac22b6 <_rgloader_load+0x546>
64ac33a3:	c7 44 24 38 00 00 00 	movl   $0x0,0x38(%esp)
64ac33aa:	00 
64ac33ab:	e9 a6 f9 ff ff       	jmp    64ac2d56 <_rgloader_load+0xfe6>
64ac33b0:	e8 23 7f 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac33b5:	89 04 24             	mov    %eax,(%esp)
64ac33b8:	e8 13 7f 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac33bd:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac33c1:	89 c6                	mov    %eax,%esi
64ac33c3:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac33c8:	89 04 24             	mov    %eax,(%esp)
64ac33cb:	e8 a0 7f 00 00       	call   64acb370 <_rb_hash_aref>
64ac33d0:	c7 04 24 5c e1 ac 64 	movl   $0x64ace15c,(%esp)
64ac33d7:	89 c3                	mov    %eax,%ebx
64ac33d9:	e8 f2 7e 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac33de:	83 fb 04             	cmp    $0x4,%ebx
64ac33e1:	89 c7                	mov    %eax,%edi
64ac33e3:	0f 84 f7 0c 00 00    	je     64ac40e0 <__fu2__rb_cObject+0x741>
64ac33e9:	81 fd ff ff ff 3f    	cmp    $0x3fffffff,%ebp
64ac33ef:	8d 44 2d 01          	lea    0x1(%ebp,%ebp,1),%eax
64ac33f3:	0f 87 a7 02 00 00    	ja     64ac36a0 <__fu17__ruby_version+0x512>
64ac33f9:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac33fd:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac3401:	89 1c 24             	mov    %ebx,(%esp)
64ac3404:	e8 5f 7f 00 00       	call   64acb368 <_rb_hash_aset>
64ac3409:	8d 84 24 94 00 00 00 	lea    0x94(%esp),%eax
64ac3410:	89 04 24             	mov    %eax,(%esp)
64ac3413:	e8 b0 8f 00 00       	call   64acc3c8 <__time32>
64ac3418:	8b 4c 24 30          	mov    0x30(%esp),%ecx
64ac341c:	8b 84 24 94 00 00 00 	mov    0x94(%esp),%eax
64ac3423:	03 05 e4 31 ad 64    	add    0x64ad31e4,%eax
64ac3429:	8b 91 18 07 00 00    	mov    0x718(%ecx),%edx
64ac342f:	89 84 24 94 00 00 00 	mov    %eax,0x94(%esp)
64ac3436:	89 54 24 28          	mov    %edx,0x28(%esp)
64ac343a:	29 c2                	sub    %eax,%edx
64ac343c:	81 fa 80 51 01 00    	cmp    $0x15180,%edx
64ac3442:	7f 0c                	jg     64ac3450 <__fu17__ruby_version+0x2c2>
64ac3444:	3b 81 14 07 00 00    	cmp    0x714(%ecx),%eax
64ac344a:	0f 8c c4 fd ff ff    	jl     64ac3214 <__fu17__ruby_version+0x86>
64ac3450:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3454:	89 04 24             	mov    %eax,(%esp)
64ac3457:	e8 64 59 00 00       	call   64ac8dc0 <_free_license>
64ac345c:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac3460:	85 c0                	test   %eax,%eax
64ac3462:	74 08                	je     64ac346c <__fu17__ruby_version+0x2de>
64ac3464:	89 04 24             	mov    %eax,(%esp)
64ac3467:	e8 fc 7d 00 00       	call   64acb268 <_ruby_xfree>
64ac346c:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac3470:	89 04 24             	mov    %eax,(%esp)
64ac3473:	e8 f0 7d 00 00       	call   64acb268 <_ruby_xfree>
64ac3478:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac347c:	89 04 24             	mov    %eax,(%esp)
64ac347f:	e8 e4 7d 00 00       	call   64acb268 <_ruby_xfree>
64ac3484:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac3488:	89 04 24             	mov    %eax,(%esp)
64ac348b:	e8 d8 7d 00 00       	call   64acb268 <_ruby_xfree>
64ac3490:	c7 04 24 09 00 00 00 	movl   $0x9,(%esp)
64ac3497:	e8 04 e2 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac349c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac34a0:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac34a7:	00 
64ac34a8:	c7 04 24 6b e0 ac 64 	movl   $0x64ace06b,(%esp)
64ac34af:	e8 4c 73 00 00       	call   64aca800 <__gethwinfo>
64ac34b4:	85 c0                	test   %eax,%eax
64ac34b6:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac34ba:	74 74                	je     64ac3530 <__fu17__ruby_version+0x3a2>
64ac34bc:	89 04 24             	mov    %eax,(%esp)
64ac34bf:	31 ed                	xor    %ebp,%ebp
64ac34c1:	e8 32 8f 00 00       	call   64acc3f8 <_strlen>
64ac34c6:	89 c3                	mov    %eax,%ebx
64ac34c8:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac34cc:	8b b0 c8 08 00 00    	mov    0x8c8(%eax),%esi
64ac34d2:	85 f6                	test   %esi,%esi
64ac34d4:	74 3e                	je     64ac3514 <__fu17__ruby_version+0x386>
64ac34d6:	89 c7                	mov    %eax,%edi
64ac34d8:	89 74 24 28          	mov    %esi,0x28(%esp)
64ac34dc:	eb 0b                	jmp    64ac34e9 <__fu17__ruby_version+0x35b>
64ac34de:	66 90                	xchg   %ax,%ax
64ac34e0:	83 c5 01             	add    $0x1,%ebp
64ac34e3:	39 6c 24 28          	cmp    %ebp,0x28(%esp)
64ac34e7:	74 2b                	je     64ac3514 <__fu17__ruby_version+0x386>
64ac34e9:	8b b4 af 38 07 00 00 	mov    0x738(%edi,%ebp,4),%esi
64ac34f0:	89 34 24             	mov    %esi,(%esp)
64ac34f3:	e8 00 8f 00 00       	call   64acc3f8 <_strlen>
64ac34f8:	39 c3                	cmp    %eax,%ebx
64ac34fa:	75 e4                	jne    64ac34e0 <__fu17__ruby_version+0x352>
64ac34fc:	8b 44 24 2c          	mov    0x2c(%esp),%eax
64ac3500:	89 5c 24 08          	mov    %ebx,0x8(%esp)
64ac3504:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac3508:	89 04 24             	mov    %eax,(%esp)
64ac350b:	e8 28 8f 00 00       	call   64acc438 <_memcmp>
64ac3510:	85 c0                	test   %eax,%eax
64ac3512:	75 cc                	jne    64ac34e0 <__fu17__ruby_version+0x352>
64ac3514:	8b 44 24 2c          	mov    0x2c(%esp),%eax
64ac3518:	89 04 24             	mov    %eax,(%esp)
64ac351b:	e8 48 7d 00 00       	call   64acb268 <_ruby_xfree>
64ac3520:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3524:	39 a8 c8 08 00 00    	cmp    %ebp,0x8c8(%eax)
64ac352a:	0f 85 37 fa ff ff    	jne    64ac2f67 <_rgloader_load+0x11f7>
64ac3530:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3534:	89 04 24             	mov    %eax,(%esp)
64ac3537:	e8 84 58 00 00       	call   64ac8dc0 <_free_license>
64ac353c:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac3540:	85 c0                	test   %eax,%eax
64ac3542:	74 0c                	je     64ac3550 <__fu17__ruby_version+0x3c2>
64ac3544:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac3548:	89 04 24             	mov    %eax,(%esp)
64ac354b:	e8 18 7d 00 00       	call   64acb268 <_ruby_xfree>
64ac3550:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac3554:	89 04 24             	mov    %eax,(%esp)
64ac3557:	e8 0c 7d 00 00       	call   64acb268 <_ruby_xfree>
64ac355c:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac3560:	89 04 24             	mov    %eax,(%esp)
64ac3563:	e8 00 7d 00 00       	call   64acb268 <_ruby_xfree>
64ac3568:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac356c:	89 04 24             	mov    %eax,(%esp)
64ac356f:	e8 f4 7c 00 00       	call   64acb268 <_ruby_xfree>
64ac3574:	c7 04 24 04 00 00 00 	movl   $0x4,(%esp)
64ac357b:	e8 20 e1 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac3580:	c7 04 24 c0 00 00 00 	movl   $0xc0,(%esp)
64ac3587:	31 ed                	xor    %ebp,%ebp
64ac3589:	e8 d2 7c 00 00       	call   64acb260 <_ruby_xmalloc>
64ac358e:	c7 44 24 04 20 00 00 	movl   $0x20,0x4(%esp)
64ac3595:	00 
64ac3596:	89 04 24             	mov    %eax,(%esp)
64ac3599:	89 c7                	mov    %eax,%edi
64ac359b:	e8 40 6a 00 00       	call   64ac9fe0 <_get_mac_addresses>
64ac35a0:	89 c6                	mov    %eax,%esi
64ac35a2:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac35a6:	8b 88 7c 05 00 00    	mov    0x57c(%eax),%ecx
64ac35ac:	89 ca                	mov    %ecx,%edx
64ac35ae:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
64ac35b2:	8d 88 24 03 00 00    	lea    0x324(%eax),%ecx
64ac35b8:	85 d2                	test   %edx,%edx
64ac35ba:	74 52                	je     64ac360e <__fu17__ruby_version+0x480>
64ac35bc:	85 f6                	test   %esi,%esi
64ac35be:	0f 84 ba 00 00 00    	je     64ac367e <__fu17__ruby_version+0x4f0>
64ac35c4:	0f b6 19             	movzbl (%ecx),%ebx
64ac35c7:	89 f8                	mov    %edi,%eax
64ac35c9:	31 d2                	xor    %edx,%edx
64ac35cb:	88 5c 24 28          	mov    %bl,0x28(%esp)
64ac35cf:	90                   	nop
64ac35d0:	0f b6 5c 24 28       	movzbl 0x28(%esp),%ebx
64ac35d5:	38 18                	cmp    %bl,(%eax)
64ac35d7:	0f 85 93 00 00 00    	jne    64ac3670 <__fu17__ruby_version+0x4e2>
64ac35dd:	0f b6 58 01          	movzbl 0x1(%eax),%ebx
64ac35e1:	38 59 01             	cmp    %bl,0x1(%ecx)
64ac35e4:	0f 85 86 00 00 00    	jne    64ac3670 <__fu17__ruby_version+0x4e2>
64ac35ea:	0f b6 58 02          	movzbl 0x2(%eax),%ebx
64ac35ee:	38 59 02             	cmp    %bl,0x2(%ecx)
64ac35f1:	75 7d                	jne    64ac3670 <__fu17__ruby_version+0x4e2>
64ac35f3:	0f b6 59 03          	movzbl 0x3(%ecx),%ebx
64ac35f7:	38 58 03             	cmp    %bl,0x3(%eax)
64ac35fa:	75 74                	jne    64ac3670 <__fu17__ruby_version+0x4e2>
64ac35fc:	0f b6 59 04          	movzbl 0x4(%ecx),%ebx
64ac3600:	38 58 04             	cmp    %bl,0x4(%eax)
64ac3603:	75 6b                	jne    64ac3670 <__fu17__ruby_version+0x4e2>
64ac3605:	0f b6 58 05          	movzbl 0x5(%eax),%ebx
64ac3609:	38 59 05             	cmp    %bl,0x5(%ecx)
64ac360c:	75 62                	jne    64ac3670 <__fu17__ruby_version+0x4e2>
64ac360e:	89 3c 24             	mov    %edi,(%esp)
64ac3611:	e8 52 7c 00 00       	call   64acb268 <_ruby_xfree>
64ac3616:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac361a:	39 a8 7c 05 00 00    	cmp    %ebp,0x57c(%eax)
64ac3620:	0f 85 33 f9 ff ff    	jne    64ac2f59 <_rgloader_load+0x11e9>
64ac3626:	89 04 24             	mov    %eax,(%esp)
64ac3629:	e8 92 57 00 00       	call   64ac8dc0 <_free_license>
64ac362e:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac3632:	85 c0                	test   %eax,%eax
64ac3634:	74 08                	je     64ac363e <__fu17__ruby_version+0x4b0>
64ac3636:	89 04 24             	mov    %eax,(%esp)
64ac3639:	e8 2a 7c 00 00       	call   64acb268 <_ruby_xfree>
64ac363e:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac3642:	89 04 24             	mov    %eax,(%esp)
64ac3645:	e8 1e 7c 00 00       	call   64acb268 <_ruby_xfree>
64ac364a:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac364e:	89 04 24             	mov    %eax,(%esp)
64ac3651:	e8 12 7c 00 00       	call   64acb268 <_ruby_xfree>
64ac3656:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac365a:	89 04 24             	mov    %eax,(%esp)
64ac365d:	e8 06 7c 00 00       	call   64acb268 <_ruby_xfree>
64ac3662:	c7 04 24 03 00 00 00 	movl   $0x3,(%esp)
64ac3669:	e8 32 e0 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac366e:	66 90                	xchg   %ax,%ax
64ac3670:	83 c2 01             	add    $0x1,%edx
64ac3673:	83 c0 06             	add    $0x6,%eax
64ac3676:	39 f2                	cmp    %esi,%edx
64ac3678:	0f 85 52 ff ff ff    	jne    64ac35d0 <__fu17__ruby_version+0x442>
64ac367e:	83 c5 01             	add    $0x1,%ebp
64ac3681:	83 c1 06             	add    $0x6,%ecx
64ac3684:	3b 6c 24 2c          	cmp    0x2c(%esp),%ebp
64ac3688:	0f 85 2e ff ff ff    	jne    64ac35bc <__fu17__ruby_version+0x42e>
64ac368e:	e9 7b ff ff ff       	jmp    64ac360e <__fu17__ruby_version+0x480>
64ac3693:	89 99 30 07 00 00    	mov    %ebx,0x730(%ecx)
64ac3699:	89 d8                	mov    %ebx,%eax
64ac369b:	e9 8e f6 ff ff       	jmp    64ac2d2e <_rgloader_load+0xfbe>
64ac36a0:	89 2c 24             	mov    %ebp,(%esp)
64ac36a3:	e8 08 7c 00 00       	call   64acb2b0 <_rb_uint2big>
64ac36a8:	e9 4c fd ff ff       	jmp    64ac33f9 <__fu17__ruby_version+0x26b>
64ac36ad:	b8 fe e0 ac 64       	mov    $0x64ace0fe,%eax
64ac36b2:	e8 b9 de ff ff       	call   64ac1570 <___gcc_deregister_frame+0x30>
64ac36b7:	85 c0                	test   %eax,%eax
64ac36b9:	0f 84 11 0c 00 00    	je     64ac42d0 <__fu2__rb_cObject+0x931>
64ac36bf:	8d 94 24 a0 00 00 00 	lea    0xa0(%esp),%edx
64ac36c6:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
64ac36cd:	c7 44 24 04 15 e1 ac 	movl   $0x64ace115,0x4(%esp)
64ac36d4:	64 
64ac36d5:	89 04 24             	mov    %eax,(%esp)
64ac36d8:	89 54 24 14          	mov    %edx,0x14(%esp)
64ac36dc:	8d 94 24 9c 00 00 00 	lea    0x9c(%esp),%edx
64ac36e3:	89 74 24 08          	mov    %esi,0x8(%esp)
64ac36e7:	89 54 24 10          	mov    %edx,0x10(%esp)
64ac36eb:	8d 94 24 98 00 00 00 	lea    0x98(%esp),%edx
64ac36f2:	89 54 24 0c          	mov    %edx,0xc(%esp)
64ac36f6:	e8 1d 8d 00 00       	call   64acc418 <_sscanf>
64ac36fb:	83 f8 04             	cmp    $0x4,%eax
64ac36fe:	ba 01 00 00 00       	mov    $0x1,%edx
64ac3703:	75 38                	jne    64ac373d <__fu17__ruby_version+0x5af>
64ac3705:	0f b6 94 24 a0 00 00 	movzbl 0xa0(%esp),%edx
64ac370c:	00 
64ac370d:	8b 84 24 94 00 00 00 	mov    0x94(%esp),%eax
64ac3714:	c1 e0 18             	shl    $0x18,%eax
64ac3717:	09 d0                	or     %edx,%eax
64ac3719:	8b 94 24 98 00 00 00 	mov    0x98(%esp),%edx
64ac3720:	c1 e2 10             	shl    $0x10,%edx
64ac3723:	81 e2 00 00 ff 00    	and    $0xff0000,%edx
64ac3729:	09 d0                	or     %edx,%eax
64ac372b:	8b 94 24 9c 00 00 00 	mov    0x9c(%esp),%edx
64ac3732:	c1 e2 08             	shl    $0x8,%edx
64ac3735:	0f b7 d2             	movzwl %dx,%edx
64ac3738:	09 d0                	or     %edx,%eax
64ac373a:	0f 94 c2             	sete   %dl
64ac373d:	8b 4c 24 34          	mov    0x34(%esp),%ecx
64ac3741:	85 c9                	test   %ecx,%ecx
64ac3743:	0f 85 3e f8 ff ff    	jne    64ac2f87 <_rgloader_load+0x1217>
64ac3749:	84 d2                	test   %dl,%dl
64ac374b:	0f 84 36 f8 ff ff    	je     64ac2f87 <_rgloader_load+0x1217>
64ac3751:	8b 7c 24 4c          	mov    0x4c(%esp),%edi
64ac3755:	c7 84 24 88 00 00 00 	movl   $0x0,0x88(%esp)
64ac375c:	00 00 00 00 
64ac3760:	c7 84 24 8c 00 00 00 	movl   $0x0,0x8c(%esp)
64ac3767:	00 00 00 00 
64ac376b:	c7 84 24 90 00 00 00 	movl   $0x0,0x90(%esp)
64ac3772:	00 00 00 00 
64ac3776:	89 3c 24             	mov    %edi,(%esp)
64ac3779:	e8 7a 8c 00 00       	call   64acc3f8 <_strlen>
64ac377e:	83 c0 01             	add    $0x1,%eax
64ac3781:	89 04 24             	mov    %eax,(%esp)
64ac3784:	e8 d7 7a 00 00       	call   64acb260 <_ruby_xmalloc>
64ac3789:	89 c3                	mov    %eax,%ebx
64ac378b:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac378f:	89 1c 24             	mov    %ebx,(%esp)
64ac3792:	e8 69 8c 00 00       	call   64acc400 <_strcpy>
64ac3797:	c7 44 24 04 85 e1 ac 	movl   $0x64ace185,0x4(%esp)
64ac379e:	64 
64ac379f:	89 1c 24             	mov    %ebx,(%esp)
64ac37a2:	e8 39 8c 00 00       	call   64acc3e0 <_strstr>
64ac37a7:	8d 78 03             	lea    0x3(%eax),%edi
64ac37aa:	85 c0                	test   %eax,%eax
64ac37ac:	c7 44 24 04 2f 00 00 	movl   $0x2f,0x4(%esp)
64ac37b3:	00 
64ac37b4:	0f 44 fb             	cmove  %ebx,%edi
64ac37b7:	89 3c 24             	mov    %edi,(%esp)
64ac37ba:	e8 49 8c 00 00       	call   64acc408 <_strchr>
64ac37bf:	85 c0                	test   %eax,%eax
64ac37c1:	0f 84 a7 0a 00 00    	je     64ac426e <__fu2__rb_cObject+0x8cf>
64ac37c7:	89 c2                	mov    %eax,%edx
64ac37c9:	c6 00 00             	movb   $0x0,(%eax)
64ac37cc:	29 da                	sub    %ebx,%edx
64ac37ce:	03 54 24 4c          	add    0x4c(%esp),%edx
64ac37d2:	8d 84 24 90 00 00 00 	lea    0x90(%esp),%eax
64ac37d9:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
64ac37e0:	89 54 24 04          	mov    %edx,0x4(%esp)
64ac37e4:	c7 44 24 0c 00 04 00 	movl   $0x400,0xc(%esp)
64ac37eb:	00 
64ac37ec:	89 3c 24             	mov    %edi,(%esp)
64ac37ef:	89 44 24 18          	mov    %eax,0x18(%esp)
64ac37f3:	8d 84 24 88 00 00 00 	lea    0x88(%esp),%eax
64ac37fa:	89 74 24 08          	mov    %esi,0x8(%esp)
64ac37fe:	89 44 24 14          	mov    %eax,0x14(%esp)
64ac3802:	8d 84 24 8c 00 00 00 	lea    0x8c(%esp),%eax
64ac3809:	89 44 24 10          	mov    %eax,0x10(%esp)
64ac380d:	e8 0e 76 00 00       	call   64acae20 <_httpget>
64ac3812:	8b 94 24 88 00 00 00 	mov    0x88(%esp),%edx
64ac3819:	85 d2                	test   %edx,%edx
64ac381b:	0f 84 62 08 00 00    	je     64ac4083 <__fu2__rb_cObject+0x6e4>
64ac3821:	8b 84 24 90 00 00 00 	mov    0x90(%esp),%eax
64ac3828:	85 c0                	test   %eax,%eax
64ac382a:	0f 84 53 08 00 00    	je     64ac4083 <__fu2__rb_cObject+0x6e4>
64ac3830:	81 bc 24 8c 00 00 00 	cmpl   $0xc8,0x8c(%esp)
64ac3837:	c8 00 00 00 
64ac383b:	0f 85 42 08 00 00    	jne    64ac4083 <__fu2__rb_cObject+0x6e4>
64ac3841:	c6 04 02 00          	movb   $0x0,(%edx,%eax,1)
64ac3845:	8b 84 24 88 00 00 00 	mov    0x88(%esp),%eax
64ac384c:	80 38 20             	cmpb   $0x20,(%eax)
64ac384f:	75 08                	jne    64ac3859 <__fu17__ruby_version+0x6cb>
64ac3851:	83 c0 01             	add    $0x1,%eax
64ac3854:	80 38 20             	cmpb   $0x20,(%eax)
64ac3857:	74 f8                	je     64ac3851 <__fu17__ruby_version+0x6c3>
64ac3859:	89 84 24 88 00 00 00 	mov    %eax,0x88(%esp)
64ac3860:	f6 00 df             	testb  $0xdf,(%eax)
64ac3863:	74 08                	je     64ac386d <__fu17__ruby_version+0x6df>
64ac3865:	83 c0 01             	add    $0x1,%eax
64ac3868:	f6 00 df             	testb  $0xdf,(%eax)
64ac386b:	75 f8                	jne    64ac3865 <__fu17__ruby_version+0x6d7>
64ac386d:	c6 00 00             	movb   $0x0,(%eax)
64ac3870:	8b 84 24 88 00 00 00 	mov    0x88(%esp),%eax
64ac3877:	89 04 24             	mov    %eax,(%esp)
64ac387a:	e8 79 8b 00 00       	call   64acc3f8 <_strlen>
64ac387f:	83 c0 01             	add    $0x1,%eax
64ac3882:	89 04 24             	mov    %eax,(%esp)
64ac3885:	e8 d6 79 00 00       	call   64acb260 <_ruby_xmalloc>
64ac388a:	89 c6                	mov    %eax,%esi
64ac388c:	8b 84 24 88 00 00 00 	mov    0x88(%esp),%eax
64ac3893:	89 34 24             	mov    %esi,(%esp)
64ac3896:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac389a:	e8 61 8b 00 00       	call   64acc400 <_strcpy>
64ac389f:	89 1c 24             	mov    %ebx,(%esp)
64ac38a2:	e8 c1 79 00 00       	call   64acb268 <_ruby_xfree>
64ac38a7:	89 34 24             	mov    %esi,(%esp)
64ac38aa:	e8 49 8b 00 00       	call   64acc3f8 <_strlen>
64ac38af:	83 f8 20             	cmp    $0x20,%eax
64ac38b2:	0f 85 c5 0a 00 00    	jne    64ac437d <__fu2__rb_cObject+0x9de>
64ac38b8:	e8 03 e1 ff ff       	call   64ac19c0 <_rgloader_get_const+0x190>
64ac38bd:	85 c0                	test   %eax,%eax
64ac38bf:	89 c3                	mov    %eax,%ebx
64ac38c1:	0f 84 b6 0a 00 00    	je     64ac437d <__fu2__rb_cObject+0x9de>
64ac38c7:	89 04 24             	mov    %eax,(%esp)
64ac38ca:	e8 29 8b 00 00       	call   64acc3f8 <_strlen>
64ac38cf:	83 f8 20             	cmp    $0x20,%eax
64ac38d2:	0f 85 a3 07 00 00    	jne    64ac407b <__fu2__rb_cObject+0x6dc>
64ac38d8:	c7 44 24 08 20 00 00 	movl   $0x20,0x8(%esp)
64ac38df:	00 
64ac38e0:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac38e4:	89 1c 24             	mov    %ebx,(%esp)
64ac38e7:	e8 4c 8b 00 00       	call   64acc438 <_memcmp>
64ac38ec:	85 c0                	test   %eax,%eax
64ac38ee:	0f 85 87 07 00 00    	jne    64ac407b <__fu2__rb_cObject+0x6dc>
64ac38f4:	89 34 24             	mov    %esi,(%esp)
64ac38f7:	e8 6c 79 00 00       	call   64acb268 <_ruby_xfree>
64ac38fc:	89 1c 24             	mov    %ebx,(%esp)
64ac38ff:	e8 64 79 00 00       	call   64acb268 <_ruby_xfree>
64ac3904:	e9 7e f6 ff ff       	jmp    64ac2f87 <_rgloader_load+0x1217>
64ac3909:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
64ac3910:	00 
64ac3911:	89 1c 24             	mov    %ebx,(%esp)
64ac3914:	e8 7f 79 00 00       	call   64acb298 <_rb_w32_open>
64ac3919:	83 f8 ff             	cmp    $0xffffffff,%eax
64ac391c:	89 c5                	mov    %eax,%ebp
64ac391e:	0f 85 05 f0 ff ff    	jne    64ac2929 <_rgloader_load+0xbb9>
64ac3924:	8b 44 24 58          	mov    0x58(%esp),%eax
64ac3928:	89 04 24             	mov    %eax,(%esp)
64ac392b:	e8 c8 8a 00 00       	call   64acc3f8 <_strlen>
64ac3930:	83 c0 01             	add    $0x1,%eax
64ac3933:	89 04 24             	mov    %eax,(%esp)
64ac3936:	e8 25 79 00 00       	call   64acb260 <_ruby_xmalloc>
64ac393b:	89 c3                	mov    %eax,%ebx
64ac393d:	8b 44 24 58          	mov    0x58(%esp),%eax
64ac3941:	89 1c 24             	mov    %ebx,(%esp)
64ac3944:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac3948:	e8 b3 8a 00 00       	call   64acc400 <_strcpy>
64ac394d:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3951:	89 04 24             	mov    %eax,(%esp)
64ac3954:	e8 67 54 00 00       	call   64ac8dc0 <_free_license>
64ac3959:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac395d:	89 04 24             	mov    %eax,(%esp)
64ac3960:	e8 03 79 00 00       	call   64acb268 <_ruby_xfree>
64ac3965:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac3969:	89 04 24             	mov    %eax,(%esp)
64ac396c:	e8 f7 78 00 00       	call   64acb268 <_ruby_xfree>
64ac3971:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac3975:	89 04 24             	mov    %eax,(%esp)
64ac3978:	e8 eb 78 00 00       	call   64acb268 <_ruby_xfree>
64ac397d:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac3981:	c7 04 24 0d 00 00 00 	movl   $0xd,(%esp)
64ac3988:	e8 13 dd ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac398d:	a1 54 31 ad 64       	mov    0x64ad3154,%eax
64ac3992:	85 c0                	test   %eax,%eax
64ac3994:	0f 84 63 08 00 00    	je     64ac41fd <__fu2__rb_cObject+0x85e>
64ac399a:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac399e:	a1                   	.byte 0xa1

64ac399f <__fu2__rb_cObject>:
64ac399f:	50                   	push   %eax
64ac39a0:	54                   	push   %esp
64ac39a1:	ad                   	lods   %ds:(%esi),%eax
64ac39a2:	64 89 04 24          	mov    %eax,%fs:(%esp)
64ac39a6:	e8 75 7a 00 00       	call   64acb420 <_rb_const_get>
64ac39ab:	83 f8 04             	cmp    $0x4,%eax
64ac39ae:	89 c3                	mov    %eax,%ebx
64ac39b0:	0f 84 73 07 00 00    	je     64ac4129 <__fu2__rb_cObject+0x78a>
64ac39b6:	c7 04 24 fe e0 ac 64 	movl   $0x64ace0fe,(%esp)
64ac39bd:	e8 0e 79 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac39c2:	89 84 24 94 00 00 00 	mov    %eax,0x94(%esp)
64ac39c9:	a1 50 31 ad 64       	mov    0x64ad3150,%eax
64ac39ce:	85 c0                	test   %eax,%eax
64ac39d0:	0f 84 7a 08 00 00    	je     64ac4250 <__fu2__rb_cObject+0x8b1>
64ac39d6:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
64ac39dd:	c7 44 24 0c 01 00 00 	movl   $0x1,0xc(%esp)
64ac39e4:	00 
64ac39e5:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac39e9:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac39ed:	c7 04 24 00 31 ad 64 	movl   $0x64ad3100,(%esp)
64ac39f4:	89 74 24 10          	mov    %esi,0x10(%esp)
64ac39f8:	e8 9b 79 00 00       	call   64acb398 <_rb_funcallv_with_cc>
64ac39fd:	83 f8 04             	cmp    $0x4,%eax
64ac3a00:	89 84 24 94 00 00 00 	mov    %eax,0x94(%esp)
64ac3a07:	0f 84 1c 07 00 00    	je     64ac4129 <__fu2__rb_cObject+0x78a>
64ac3a0d:	a8 03                	test   $0x3,%al
64ac3a0f:	0f 84 0c 07 00 00    	je     64ac4121 <__fu2__rb_cObject+0x782>
64ac3a15:	89 c2                	mov    %eax,%edx
64ac3a17:	83 e2 fb             	and    $0xfffffffb,%edx
64ac3a1a:	83 fa 02             	cmp    $0x2,%edx
64ac3a1d:	0f 84 06 07 00 00    	je     64ac4129 <__fu2__rb_cObject+0x78a>
64ac3a23:	a8 01                	test   $0x1,%al
64ac3a25:	0f 85 fe 06 00 00    	jne    64ac4129 <__fu2__rb_cObject+0x78a>
64ac3a2b:	3c 0e                	cmp    $0xe,%al
64ac3a2d:	0f 84 f6 06 00 00    	je     64ac4129 <__fu2__rb_cObject+0x78a>
64ac3a33:	8b 00                	mov    (%eax),%eax
64ac3a35:	83 e0 1f             	and    $0x1f,%eax
64ac3a38:	83 f8 05             	cmp    $0x5,%eax
64ac3a3b:	0f 85 e8 06 00 00    	jne    64ac4129 <__fu2__rb_cObject+0x78a>
64ac3a41:	89 34 24             	mov    %esi,(%esp)
64ac3a44:	e8 7f 78 00 00       	call   64acb2c8 <_rb_string_value_cstr>
64ac3a49:	85 c0                	test   %eax,%eax
64ac3a4b:	0f 84 d8 06 00 00    	je     64ac4129 <__fu2__rb_cObject+0x78a>
64ac3a51:	8d 94 24 a0 00 00 00 	lea    0xa0(%esp),%edx
64ac3a58:	89 74 24 08          	mov    %esi,0x8(%esp)
64ac3a5c:	c7 44 24 04 15 e1 ac 	movl   $0x64ace115,0x4(%esp)
64ac3a63:	64 
64ac3a64:	89 04 24             	mov    %eax,(%esp)
64ac3a67:	89 54 24 14          	mov    %edx,0x14(%esp)
64ac3a6b:	8d 94 24 9c 00 00 00 	lea    0x9c(%esp),%edx
64ac3a72:	89 54 24 10          	mov    %edx,0x10(%esp)
64ac3a76:	8d 94 24 98 00 00 00 	lea    0x98(%esp),%edx
64ac3a7d:	89 54 24 0c          	mov    %edx,0xc(%esp)
64ac3a81:	e8 92 89 00 00       	call   64acc418 <_sscanf>
64ac3a86:	83 f8 04             	cmp    $0x4,%eax
64ac3a89:	0f 84 c1 06 00 00    	je     64ac4150 <__fu2__rb_cObject+0x7b1>
64ac3a8f:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3a93:	89 04 24             	mov    %eax,(%esp)
64ac3a96:	e8 25 53 00 00       	call   64ac8dc0 <_free_license>
64ac3a9b:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac3a9f:	85 c0                	test   %eax,%eax
64ac3aa1:	74 08                	je     64ac3aab <__fu2__rb_cObject+0x10c>
64ac3aa3:	89 04 24             	mov    %eax,(%esp)
64ac3aa6:	e8 bd 77 00 00       	call   64acb268 <_ruby_xfree>
64ac3aab:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac3aaf:	89 04 24             	mov    %eax,(%esp)
64ac3ab2:	e8 b1 77 00 00       	call   64acb268 <_ruby_xfree>
64ac3ab7:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac3abb:	89 04 24             	mov    %eax,(%esp)
64ac3abe:	e8 a5 77 00 00       	call   64acb268 <_ruby_xfree>
64ac3ac3:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac3ac7:	89 04 24             	mov    %eax,(%esp)
64ac3aca:	e8 99 77 00 00       	call   64acb268 <_ruby_xfree>
64ac3acf:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
64ac3ad6:	e8 c5 db ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac3adb:	90                   	nop
64ac3adc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac3ae0:	e8 7b 78 00 00       	call   64acb360 <_rb_hash_new>
64ac3ae5:	89 c7                	mov    %eax,%edi
64ac3ae7:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac3aeb:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac3af0:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac3af4:	89 04 24             	mov    %eax,(%esp)
64ac3af7:	e8 6c 78 00 00       	call   64acb368 <_rb_hash_aset>
64ac3afc:	e9 b4 f2 ff ff       	jmp    64ac2db5 <_rgloader_load+0x1045>
64ac3b01:	8b 44 24 58          	mov    0x58(%esp),%eax
64ac3b05:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
64ac3b0c:	00 
64ac3b0d:	89 04 24             	mov    %eax,(%esp)
64ac3b10:	e8 73 77 00 00       	call   64acb288 <_rb_w32_uopen>
64ac3b15:	83 f8 ff             	cmp    $0xffffffff,%eax
64ac3b18:	89 c5                	mov    %eax,%ebp
64ac3b1a:	0f 85 09 ee ff ff    	jne    64ac2929 <_rgloader_load+0xbb9>
64ac3b20:	8b 44 24 58          	mov    0x58(%esp),%eax
64ac3b24:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
64ac3b2b:	00 
64ac3b2c:	89 04 24             	mov    %eax,(%esp)
64ac3b2f:	e8 64 77 00 00       	call   64acb298 <_rb_w32_open>
64ac3b34:	83 f8 ff             	cmp    $0xffffffff,%eax
64ac3b37:	89 c5                	mov    %eax,%ebp
64ac3b39:	0f 85 ea ed ff ff    	jne    64ac2929 <_rgloader_load+0xbb9>
64ac3b3f:	e8 d4 78 00 00       	call   64acb418 <_rb_current_realfilepath>
64ac3b44:	83 f8 04             	cmp    $0x4,%eax
64ac3b47:	89 c3                	mov    %eax,%ebx
64ac3b49:	0f 84 d5 fd ff ff    	je     64ac3924 <__fu17__ruby_version+0x796>
64ac3b4f:	81 3d 00 32 ad 64 95 	cmpl   $0x2a95,0x64ad3200
64ac3b56:	2a 00 00 
64ac3b59:	0f 84 c8 07 00 00    	je     64ac4327 <__fu2__rb_cObject+0x988>
64ac3b5f:	f7 00 00 20 00 00    	testl  $0x2000,(%eax)
64ac3b65:	0f 85 c8 07 00 00    	jne    64ac4333 <__fu2__rb_cObject+0x994>
64ac3b6b:	83 c3 08             	add    $0x8,%ebx
64ac3b6e:	8b 44 24 58          	mov    0x58(%esp),%eax
64ac3b72:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
64ac3b79:	89 04 24             	mov    %eax,(%esp)
64ac3b7c:	e8 77 88 00 00       	call   64acc3f8 <_strlen>
64ac3b81:	ba ff 03 00 00       	mov    $0x3ff,%edx
64ac3b86:	29 c2                	sub    %eax,%edx
64ac3b88:	c6 84 14 94 00 00 00 	movb   $0x0,0x94(%esp,%edx,1)
64ac3b8f:	00 
64ac3b90:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac3b94:	89 f3                	mov    %esi,%ebx
64ac3b96:	89 54 24 08          	mov    %edx,0x8(%esp)
64ac3b9a:	89 34 24             	mov    %esi,(%esp)
64ac3b9d:	e8 46 88 00 00       	call   64acc3e8 <_strncpy>
64ac3ba2:	89 c7                	mov    %eax,%edi
64ac3ba4:	8b 13                	mov    (%ebx),%edx
64ac3ba6:	83 c3 04             	add    $0x4,%ebx
64ac3ba9:	8d 82 ff fe fe fe    	lea    -0x1010101(%edx),%eax
64ac3baf:	f7 d2                	not    %edx
64ac3bb1:	21 d0                	and    %edx,%eax
64ac3bb3:	25 80 80 80 80       	and    $0x80808080,%eax
64ac3bb8:	74 ea                	je     64ac3ba4 <__fu2__rb_cObject+0x205>
64ac3bba:	89 c2                	mov    %eax,%edx
64ac3bbc:	c1 ea 10             	shr    $0x10,%edx
64ac3bbf:	a9 80 80 00 00       	test   $0x8080,%eax
64ac3bc4:	0f 44 c2             	cmove  %edx,%eax
64ac3bc7:	8d 53 02             	lea    0x2(%ebx),%edx
64ac3bca:	89 c1                	mov    %eax,%ecx
64ac3bcc:	0f 44 da             	cmove  %edx,%ebx
64ac3bcf:	00 c1                	add    %al,%cl
64ac3bd1:	83 db 03             	sbb    $0x3,%ebx
64ac3bd4:	29 f3                	sub    %esi,%ebx
64ac3bd6:	0f 84 48 fd ff ff    	je     64ac3924 <__fu17__ruby_version+0x796>
64ac3bdc:	83 eb 01             	sub    $0x1,%ebx
64ac3bdf:	0f 84 3f fd ff ff    	je     64ac3924 <__fu17__ruby_version+0x796>
64ac3be5:	0f b6 04 1f          	movzbl (%edi,%ebx,1),%eax
64ac3be9:	3c 2f                	cmp    $0x2f,%al
64ac3beb:	74 1b                	je     64ac3c08 <__fu2__rb_cObject+0x269>
64ac3bed:	3c 5c                	cmp    $0x5c,%al
64ac3bef:	75 06                	jne    64ac3bf7 <__fu2__rb_cObject+0x258>
64ac3bf1:	eb 15                	jmp    64ac3c08 <__fu2__rb_cObject+0x269>
64ac3bf3:	3c 2f                	cmp    $0x2f,%al
64ac3bf5:	74 11                	je     64ac3c08 <__fu2__rb_cObject+0x269>
64ac3bf7:	83 eb 01             	sub    $0x1,%ebx
64ac3bfa:	0f 84 24 fd ff ff    	je     64ac3924 <__fu17__ruby_version+0x796>
64ac3c00:	0f b6 04 1f          	movzbl (%edi,%ebx,1),%eax
64ac3c04:	3c 5c                	cmp    $0x5c,%al
64ac3c06:	75 eb                	jne    64ac3bf3 <__fu2__rb_cObject+0x254>
64ac3c08:	8b 44 24 58          	mov    0x58(%esp),%eax
64ac3c0c:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac3c10:	8d 44 3b 01          	lea    0x1(%ebx,%edi,1),%eax
64ac3c14:	89 04 24             	mov    %eax,(%esp)
64ac3c17:	e8 e4 87 00 00       	call   64acc400 <_strcpy>
64ac3c1c:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
64ac3c23:	00 
64ac3c24:	89 3c 24             	mov    %edi,(%esp)
64ac3c27:	e8 5c 76 00 00       	call   64acb288 <_rb_w32_uopen>
64ac3c2c:	83 f8 ff             	cmp    $0xffffffff,%eax
64ac3c2f:	0f 84 cc 04 00 00    	je     64ac4101 <__fu2__rb_cObject+0x762>
64ac3c35:	89 c5                	mov    %eax,%ebp
64ac3c37:	e9 ed ec ff ff       	jmp    64ac2929 <_rgloader_load+0xbb9>
64ac3c3c:	89 c3                	mov    %eax,%ebx
64ac3c3e:	a1 64 37 ad 64       	mov    0x64ad3764,%eax
64ac3c43:	89 44 24 28          	mov    %eax,0x28(%esp)
64ac3c47:	e8 8c 76 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac3c4c:	89 04 24             	mov    %eax,(%esp)
64ac3c4f:	e8 7c 76 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac3c54:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac3c58:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac3c5c:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac3c61:	89 04 24             	mov    %eax,(%esp)
64ac3c64:	e8 07 77 00 00       	call   64acb370 <_rb_hash_aref>
64ac3c69:	c7 04 24 68 e1 ac 64 	movl   $0x64ace168,(%esp)
64ac3c70:	89 c6                	mov    %eax,%esi
64ac3c72:	e8 59 76 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac3c77:	83 fe 04             	cmp    $0x4,%esi
64ac3c7a:	89 c5                	mov    %eax,%ebp
64ac3c7c:	0f 84 6a 06 00 00    	je     64ac42ec <__fu2__rb_cObject+0x94d>
64ac3c82:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac3c86:	3d ff ff ff 3f       	cmp    $0x3fffffff,%eax
64ac3c8b:	0f 87 5f 05 00 00    	ja     64ac41f0 <__fu2__rb_cObject+0x851>
64ac3c91:	8d 44 00 01          	lea    0x1(%eax,%eax,1),%eax
64ac3c95:	89 34 24             	mov    %esi,(%esp)
64ac3c98:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac3c9c:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac3ca0:	e8 c3 76 00 00       	call   64acb368 <_rb_hash_aset>
64ac3ca5:	8b 77 08             	mov    0x8(%edi),%esi
64ac3ca8:	03 37                	add    (%edi),%esi
64ac3caa:	89 3c 24             	mov    %edi,(%esp)
64ac3cad:	e8 8e 0d 00 00       	call   64ac4a40 <_mstream_close>
64ac3cb2:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3cb6:	8b 80 1c 07 00 00    	mov    0x71c(%eax),%eax
64ac3cbc:	85 c0                	test   %eax,%eax
64ac3cbe:	74 37                	je     64ac3cf7 <__fu2__rb_cObject+0x358>
64ac3cc0:	89 04 24             	mov    %eax,(%esp)
64ac3cc3:	e8 30 87 00 00       	call   64acc3f8 <_strlen>
64ac3cc8:	83 c0 01             	add    $0x1,%eax
64ac3ccb:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac3ccf:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac3cd3:	89 04 24             	mov    %eax,(%esp)
64ac3cd6:	e8 75 75 00 00       	call   64acb250 <_ruby_xrealloc>
64ac3cdb:	89 c1                	mov    %eax,%ecx
64ac3cdd:	89 44 24 44          	mov    %eax,0x44(%esp)
64ac3ce1:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3ce5:	8b 80 1c 07 00 00    	mov    0x71c(%eax),%eax
64ac3ceb:	89 0c 24             	mov    %ecx,(%esp)
64ac3cee:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac3cf2:	e8 09 87 00 00       	call   64acc400 <_strcpy>
64ac3cf7:	8b 7c 24 44          	mov    0x44(%esp),%edi
64ac3cfb:	89 3c 24             	mov    %edi,(%esp)
64ac3cfe:	e8 f5 86 00 00       	call   64acc3f8 <_strlen>
64ac3d03:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac3d07:	8d 84 24 98 04 00 00 	lea    0x498(%esp),%eax
64ac3d0e:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac3d12:	89 04 24             	mov    %eax,(%esp)
64ac3d15:	e8 d6 31 00 00       	call   64ac6ef0 <_bf_init>
64ac3d1a:	8d 84 24 98 04 00 00 	lea    0x498(%esp),%eax
64ac3d21:	89 5c 24 08          	mov    %ebx,0x8(%esp)
64ac3d25:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac3d29:	89 04 24             	mov    %eax,(%esp)
64ac3d2c:	e8 bf 3c 00 00       	call   64ac79f0 <_bf_decrypt_buffer>
64ac3d31:	89 3c 24             	mov    %edi,(%esp)
64ac3d34:	e8 2f 75 00 00       	call   64acb268 <_ruby_xfree>
64ac3d39:	39 5e 04             	cmp    %ebx,0x4(%esi)
64ac3d3c:	8b 3e                	mov    (%esi),%edi
64ac3d3e:	0f 46 5e 04          	cmovbe 0x4(%esi),%ebx
64ac3d42:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
64ac3d48:	89 34 24             	mov    %esi,(%esp)
64ac3d4b:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac3d4f:	e8 3c 40 00 00       	call   64ac7d90 <__crc32>
64ac3d54:	39 c7                	cmp    %eax,%edi
64ac3d56:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3d5a:	89 04 24             	mov    %eax,(%esp)
64ac3d5d:	0f 85 d8 05 00 00    	jne    64ac433b <__fu2__rb_cObject+0x99c>
64ac3d63:	e8 58 50 00 00       	call   64ac8dc0 <_free_license>
64ac3d68:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac3d6c:	85 c0                	test   %eax,%eax
64ac3d6e:	74 08                	je     64ac3d78 <__fu2__rb_cObject+0x3d9>
64ac3d70:	89 04 24             	mov    %eax,(%esp)
64ac3d73:	e8 f0 74 00 00       	call   64acb268 <_ruby_xfree>
64ac3d78:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac3d7c:	89 04 24             	mov    %eax,(%esp)
64ac3d7f:	e8 e4 74 00 00       	call   64acb268 <_ruby_xfree>
64ac3d84:	8b 6e 08             	mov    0x8(%esi),%ebp
64ac3d87:	85 ed                	test   %ebp,%ebp
64ac3d89:	0f 85 c1 01 00 00    	jne    64ac3f50 <__fu2__rb_cObject+0x5b1>
64ac3d8f:	83 eb 0f             	sub    $0xf,%ebx
64ac3d92:	83 c6 0c             	add    $0xc,%esi
64ac3d95:	89 1c 24             	mov    %ebx,(%esp)
64ac3d98:	e8 c3 74 00 00       	call   64acb260 <_ruby_xmalloc>
64ac3d9d:	89 5c 24 08          	mov    %ebx,0x8(%esp)
64ac3da1:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac3da5:	89 c7                	mov    %eax,%edi
64ac3da7:	89 04 24             	mov    %eax,(%esp)
64ac3daa:	e8 81 86 00 00       	call   64acc430 <_memcpy>
64ac3daf:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac3db3:	89 04 24             	mov    %eax,(%esp)
64ac3db6:	e8 ad 74 00 00       	call   64acb268 <_ruby_xfree>
64ac3dbb:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac3dbf:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
64ac3dc6:	00 
64ac3dc7:	89 3c 24             	mov    %edi,(%esp)
64ac3dca:	e8 11 0c 00 00       	call   64ac49e0 <_mstream_open_ex>
64ac3dcf:	85 c0                	test   %eax,%eax
64ac3dd1:	89 c3                	mov    %eax,%ebx
64ac3dd3:	0f 84 53 01 00 00    	je     64ac3f2c <__fu2__rb_cObject+0x58d>
64ac3dd9:	89 04 24             	mov    %eax,(%esp)
64ac3ddc:	c7 05 04 32 ad 64 00 	movl   $0x0,0x64ad3204
64ac3de3:	00 00 00 
64ac3de6:	e8 f5 12 00 00       	call   64ac50e0 <__decode_long>
64ac3deb:	89 43 04             	mov    %eax,0x4(%ebx)
64ac3dee:	a1 20 30 ad 64       	mov    0x64ad3020,%eax
64ac3df3:	85 c0                	test   %eax,%eax
64ac3df5:	0f 84 ab 03 00 00    	je     64ac41a6 <__fu2__rb_cObject+0x807>
64ac3dfb:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
64ac3e02:	e8 59 74 00 00       	call   64acb260 <_ruby_xmalloc>
64ac3e07:	89 c6                	mov    %eax,%esi
64ac3e09:	e8 32 76 00 00       	call   64acb440 <_rb_ast_new>
64ac3e0e:	89 06                	mov    %eax,(%esi)
64ac3e10:	89 04 24             	mov    %eax,(%esp)
64ac3e13:	89 c5                	mov    %eax,%ebp
64ac3e15:	e8 2e 76 00 00       	call   64acb448 <_rb_ast_mark>
64ac3e1a:	c7 46 04 00 00 00 00 	movl   $0x0,0x4(%esi)
64ac3e21:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac3e25:	89 34 24             	mov    %esi,(%esp)
64ac3e28:	e8 33 24 00 00       	call   64ac6260 <__decode_node>
64ac3e2d:	89 1c 24             	mov    %ebx,(%esp)
64ac3e30:	89 44 24 28          	mov    %eax,0x28(%esp)
64ac3e34:	e8 07 0c 00 00       	call   64ac4a40 <_mstream_close>
64ac3e39:	89 3c 24             	mov    %edi,(%esp)
64ac3e3c:	e8 27 74 00 00       	call   64acb268 <_ruby_xfree>
64ac3e41:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac3e46:	85 c0                	test   %eax,%eax
64ac3e48:	0f 85 f0 00 00 00    	jne    64ac3f3e <__fu2__rb_cObject+0x59f>
64ac3e4e:	8b 7c 24 28          	mov    0x28(%esp),%edi
64ac3e52:	85 ff                	test   %edi,%edi
64ac3e54:	0f 84 e4 00 00 00    	je     64ac3f3e <__fu2__rb_cObject+0x59f>
64ac3e5a:	e8 59 74 00 00       	call   64acb2b8 <_rb_thread_current>
64ac3e5f:	8b 58 10             	mov    0x10(%eax),%ebx
64ac3e62:	8b 43 20             	mov    0x20(%ebx),%eax
64ac3e65:	89 84 24 90 00 00 00 	mov    %eax,0x90(%esp)
64ac3e6c:	8b 43 1c             	mov    0x1c(%ebx),%eax
64ac3e6f:	89 84 24 94 00 00 00 	mov    %eax,0x94(%esp)
64ac3e76:	8b 84 24 00 15 00 00 	mov    0x1500(%esp),%eax
64ac3e7d:	c7 43 20 00 00 00 00 	movl   $0x0,0x20(%ebx)
64ac3e84:	89 43 1c             	mov    %eax,0x1c(%ebx)
64ac3e87:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac3e8b:	c7 45 0c 00 00 00 00 	movl   $0x0,0xc(%ebp)
64ac3e92:	c7 45 10 ff ff ff ff 	movl   $0xffffffff,0x10(%ebp)
64ac3e99:	89 45 08             	mov    %eax,0x8(%ebp)
64ac3e9c:	c7 44 24 04 09 00 00 	movl   $0x9,0x4(%esp)
64ac3ea3:	00 
64ac3ea4:	c7 04 24 7b e1 ac 64 	movl   $0x64ace17b,(%esp)
64ac3eab:	e8 f0 74 00 00       	call   64acb3a0 <_rb_fstring_new>
64ac3eb0:	89 c7                	mov    %eax,%edi
64ac3eb2:	e8 21 74 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac3eb7:	89 04 24             	mov    %eax,(%esp)
64ac3eba:	e8 11 74 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac3ebf:	89 44 24 28          	mov    %eax,0x28(%esp)
64ac3ec3:	e8 50 75 00 00       	call   64acb418 <_rb_current_realfilepath>
64ac3ec8:	8b 54 24 28          	mov    0x28(%esp),%edx
64ac3ecc:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac3ed0:	8d 45 08             	lea    0x8(%ebp),%eax
64ac3ed3:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac3ed7:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
64ac3ede:	00 
64ac3edf:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
64ac3ee6:	00 
64ac3ee7:	89 04 24             	mov    %eax,(%esp)
64ac3eea:	89 54 24 08          	mov    %edx,0x8(%esp)
64ac3eee:	e8 35 74 00 00       	call   64acb328 <_rb_iseq_new>
64ac3ef3:	89 2c 24             	mov    %ebp,(%esp)
64ac3ef6:	89 c7                	mov    %eax,%edi
64ac3ef8:	e8 53 75 00 00       	call   64acb450 <_rb_ast_dispose>
64ac3efd:	89 34 24             	mov    %esi,(%esp)
64ac3f00:	e8 63 73 00 00       	call   64acb268 <_ruby_xfree>
64ac3f05:	89 3c 24             	mov    %edi,(%esp)
64ac3f08:	e8 23 74 00 00       	call   64acb330 <_rb_iseq_eval>
64ac3f0d:	8b 94 24 94 00 00 00 	mov    0x94(%esp),%edx
64ac3f14:	89 53 1c             	mov    %edx,0x1c(%ebx)
64ac3f17:	8b 94 24 90 00 00 00 	mov    0x90(%esp),%edx
64ac3f1e:	89 53 20             	mov    %edx,0x20(%ebx)
64ac3f21:	81 c4 ec 14 00 00    	add    $0x14ec,%esp
64ac3f27:	5b                   	pop    %ebx
64ac3f28:	5e                   	pop    %esi
64ac3f29:	5f                   	pop    %edi
64ac3f2a:	5d                   	pop    %ebp
64ac3f2b:	c3                   	ret
64ac3f2c:	89 3c 24             	mov    %edi,(%esp)
64ac3f2f:	c7 05 04 32 ad 64 03 	movl   $0x3,0x64ad3204
64ac3f36:	00 00 00 
64ac3f39:	e8 2a 73 00 00       	call   64acb268 <_ruby_xfree>
64ac3f3e:	e8 cd 2c 00 00       	call   64ac6c10 <_decode_check>
64ac3f43:	81 c4 ec 14 00 00    	add    $0x14ec,%esp
64ac3f49:	31 c0                	xor    %eax,%eax
64ac3f4b:	5b                   	pop    %ebx
64ac3f4c:	5e                   	pop    %esi
64ac3f4d:	5f                   	pop    %edi
64ac3f4e:	5d                   	pop    %ebp
64ac3f4f:	c3                   	ret
64ac3f50:	89 2c 24             	mov    %ebp,(%esp)
64ac3f53:	83 eb 0f             	sub    $0xf,%ebx
64ac3f56:	83 c6 0c             	add    $0xc,%esi
64ac3f59:	e8 02 73 00 00       	call   64acb260 <_ruby_xmalloc>
64ac3f5e:	89 c7                	mov    %eax,%edi
64ac3f60:	8d 84 24 94 00 00 00 	lea    0x94(%esp),%eax
64ac3f67:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
64ac3f6e:	00 
64ac3f6f:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac3f73:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac3f77:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac3f7b:	89 34 24             	mov    %esi,(%esp)
64ac3f7e:	e8 bd 45 00 00       	call   64ac8540 <_lz_decompress>
64ac3f83:	85 c0                	test   %eax,%eax
64ac3f85:	75 0f                	jne    64ac3f96 <__fu2__rb_cObject+0x5f7>
64ac3f87:	8b 9c 24 94 00 00 00 	mov    0x94(%esp),%ebx
64ac3f8e:	39 eb                	cmp    %ebp,%ebx
64ac3f90:	0f 84 19 fe ff ff    	je     64ac3daf <__fu2__rb_cObject+0x410>
64ac3f96:	89 3c 24             	mov    %edi,(%esp)
64ac3f99:	89 44 24 28          	mov    %eax,0x28(%esp)
64ac3f9d:	e8 c6 72 00 00       	call   64acb268 <_ruby_xfree>
64ac3fa2:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac3fa6:	89 04 24             	mov    %eax,(%esp)
64ac3fa9:	e8 ba 72 00 00       	call   64acb268 <_ruby_xfree>
64ac3fae:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac3fb2:	c7 04 24 12 00 00 00 	movl   $0x12,(%esp)
64ac3fb9:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac3fbd:	e8 de d6 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac3fc2:	8b 0d e8 31 ad 64    	mov    0x64ad31e8,%ecx
64ac3fc8:	85 c9                	test   %ecx,%ecx
64ac3fca:	0f 85 32 f2 ff ff    	jne    64ac3202 <__fu17__ruby_version+0x74>
64ac3fd0:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac3fd4:	89 04 24             	mov    %eax,(%esp)
64ac3fd7:	e8 e4 4d 00 00       	call   64ac8dc0 <_free_license>
64ac3fdc:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac3fe0:	85 c0                	test   %eax,%eax
64ac3fe2:	74 08                	je     64ac3fec <__fu2__rb_cObject+0x64d>
64ac3fe4:	89 04 24             	mov    %eax,(%esp)
64ac3fe7:	e8 7c 72 00 00       	call   64acb268 <_ruby_xfree>
64ac3fec:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac3ff0:	89 04 24             	mov    %eax,(%esp)
64ac3ff3:	e8 70 72 00 00       	call   64acb268 <_ruby_xfree>
64ac3ff8:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac3ffc:	89 04 24             	mov    %eax,(%esp)
64ac3fff:	e8 64 72 00 00       	call   64acb268 <_ruby_xfree>
64ac4004:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac4008:	89 04 24             	mov    %eax,(%esp)
64ac400b:	e8 58 72 00 00       	call   64acb268 <_ruby_xfree>
64ac4010:	c7 04 24 14 00 00 00 	movl   $0x14,(%esp)
64ac4017:	e8 84 d6 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac401c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac4020:	e8 b3 72 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac4025:	c7 04 24 13 00 00 00 	movl   $0x13,(%esp)
64ac402c:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac4030:	e8 6b d6 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac4035:	89 f8                	mov    %edi,%eax
64ac4037:	89 2c 24             	mov    %ebp,(%esp)
64ac403a:	29 e8                	sub    %ebp,%eax
64ac403c:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac4040:	e8 7b 3d 00 00       	call   64ac7dc0 <__crc32nl>
64ac4045:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64ac4049:	0f b6 07             	movzbl (%edi),%eax
64ac404c:	3c 0d                	cmp    $0xd,%al
64ac404e:	74 10                	je     64ac4060 <__fu2__rb_cObject+0x6c1>
64ac4050:	3c 0a                	cmp    $0xa,%al
64ac4052:	0f 85 94 ea ff ff    	jne    64ac2aec <_rgloader_load+0xd7c>
64ac4058:	90                   	nop
64ac4059:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac4060:	83 c7 01             	add    $0x1,%edi
64ac4063:	39 fb                	cmp    %edi,%ebx
64ac4065:	0f 86 81 ea ff ff    	jbe    64ac2aec <_rgloader_load+0xd7c>
64ac406b:	0f b6 07             	movzbl (%edi),%eax
64ac406e:	3c 0a                	cmp    $0xa,%al
64ac4070:	74 ee                	je     64ac4060 <__fu2__rb_cObject+0x6c1>
64ac4072:	3c 0d                	cmp    $0xd,%al
64ac4074:	74 ea                	je     64ac4060 <__fu2__rb_cObject+0x6c1>
64ac4076:	e9 71 ea ff ff       	jmp    64ac2aec <_rgloader_load+0xd7c>
64ac407b:	89 34 24             	mov    %esi,(%esp)
64ac407e:	e8 e5 71 00 00       	call   64acb268 <_ruby_xfree>
64ac4083:	89 1c 24             	mov    %ebx,(%esp)
64ac4086:	e8 dd 71 00 00       	call   64acb268 <_ruby_xfree>
64ac408b:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac408f:	89 04 24             	mov    %eax,(%esp)
64ac4092:	e8 29 4d 00 00       	call   64ac8dc0 <_free_license>
64ac4097:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac409b:	85 c0                	test   %eax,%eax
64ac409d:	74 08                	je     64ac40a7 <__fu2__rb_cObject+0x708>
64ac409f:	89 04 24             	mov    %eax,(%esp)
64ac40a2:	e8 c1 71 00 00       	call   64acb268 <_ruby_xfree>
64ac40a7:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac40ab:	89 04 24             	mov    %eax,(%esp)
64ac40ae:	e8 b5 71 00 00       	call   64acb268 <_ruby_xfree>
64ac40b3:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac40b7:	89 04 24             	mov    %eax,(%esp)
64ac40ba:	e8 a9 71 00 00       	call   64acb268 <_ruby_xfree>
64ac40bf:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac40c3:	89 04 24             	mov    %eax,(%esp)
64ac40c6:	e8 9d 71 00 00       	call   64acb268 <_ruby_xfree>
64ac40cb:	c7 04 24 05 00 00 00 	movl   $0x5,(%esp)
64ac40d2:	e8 c9 d5 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac40d7:	89 f6                	mov    %esi,%esi
64ac40d9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac40e0:	e8 7b 72 00 00       	call   64acb360 <_rb_hash_new>
64ac40e5:	89 c3                	mov    %eax,%ebx
64ac40e7:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac40eb:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac40f0:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac40f4:	89 04 24             	mov    %eax,(%esp)
64ac40f7:	e8 6c 72 00 00       	call   64acb368 <_rb_hash_aset>
64ac40fc:	e9 e8 f2 ff ff       	jmp    64ac33e9 <__fu17__ruby_version+0x25b>
64ac4101:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
64ac4108:	00 
64ac4109:	89 3c 24             	mov    %edi,(%esp)
64ac410c:	e8 87 71 00 00       	call   64acb298 <_rb_w32_open>
64ac4111:	83 f8 ff             	cmp    $0xffffffff,%eax
64ac4114:	0f 84 c2 fa ff ff    	je     64ac3bdc <__fu2__rb_cObject+0x23d>
64ac411a:	89 c5                	mov    %eax,%ebp
64ac411c:	e9 08 e8 ff ff       	jmp    64ac2929 <_rgloader_load+0xbb9>
64ac4121:	85 c0                	test   %eax,%eax
64ac4123:	0f 85 0a f9 ff ff    	jne    64ac3a33 <__fu2__rb_cObject+0x94>
64ac4129:	b8 0a e1 ac 64       	mov    $0x64ace10a,%eax
64ac412e:	e8 3d d4 ff ff       	call   64ac1570 <___gcc_deregister_frame+0x30>
64ac4133:	85 c0                	test   %eax,%eax
64ac4135:	0f 84 54 f9 ff ff    	je     64ac3a8f <__fu2__rb_cObject+0xf0>
64ac413b:	8d b4 24 94 00 00 00 	lea    0x94(%esp),%esi
64ac4142:	e9 0a f9 ff ff       	jmp    64ac3a51 <__fu2__rb_cObject+0xb2>
64ac4147:	89 f6                	mov    %esi,%esi
64ac4149:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac4150:	0f b6 94 24 a0 00 00 	movzbl 0xa0(%esp),%edx
64ac4157:	00 
64ac4158:	8b 84 24 94 00 00 00 	mov    0x94(%esp),%eax
64ac415f:	c1 e0 18             	shl    $0x18,%eax
64ac4162:	09 d0                	or     %edx,%eax
64ac4164:	8b 94 24 98 00 00 00 	mov    0x98(%esp),%edx
64ac416b:	c1 e2 10             	shl    $0x10,%edx
64ac416e:	81 e2 00 00 ff 00    	and    $0xff0000,%edx
64ac4174:	09 d0                	or     %edx,%eax
64ac4176:	8b 94 24 9c 00 00 00 	mov    0x9c(%esp),%edx
64ac417d:	c1 e2 08             	shl    $0x8,%edx
64ac4180:	0f b7 d2             	movzwl %dx,%edx
64ac4183:	09 d0                	or     %edx,%eax
64ac4185:	89 44 24 50          	mov    %eax,0x50(%esp)
64ac4189:	0f 84 00 f9 ff ff    	je     64ac3a8f <__fu2__rb_cObject+0xf0>
64ac418f:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac4193:	8b 88 20 03 00 00    	mov    0x320(%eax),%ecx
64ac4199:	85 c9                	test   %ecx,%ecx
64ac419b:	0f 85 52 ec ff ff    	jne    64ac2df3 <_rgloader_load+0x1083>
64ac41a1:	e9 e9 f8 ff ff       	jmp    64ac3a8f <__fu2__rb_cObject+0xf0>
64ac41a6:	8b 94 24 04 15 00 00 	mov    0x1504(%esp),%edx
64ac41ad:	8b 02                	mov    (%edx),%eax
64ac41af:	c1 e8 16             	shr    $0x16,%eax
64ac41b2:	83 e0 7f             	and    $0x7f,%eax
64ac41b5:	83 f8 7f             	cmp    $0x7f,%eax
64ac41b8:	0f 84 53 01 00 00    	je     64ac4311 <__fu2__rb_cObject+0x972>
64ac41be:	89 04 24             	mov    %eax,(%esp)
64ac41c1:	e8 1a 72 00 00       	call   64acb3e0 <_rb_enc_from_index>
64ac41c6:	85 c0                	test   %eax,%eax
64ac41c8:	a3 20 30 ad 64       	mov    %eax,0x64ad3020
64ac41cd:	0f 85 28 fc ff ff    	jne    64ac3dfb <__fu2__rb_cObject+0x45c>
64ac41d3:	e8 d0 70 00 00       	call   64acb2a8 <_rb_usascii_encoding>
64ac41d8:	a3 20 30 ad 64       	mov    %eax,0x64ad3020
64ac41dd:	e9 19 fc ff ff       	jmp    64ac3dfb <__fu2__rb_cObject+0x45c>
64ac41e2:	e8 69 da ff ff       	call   64ac1c50 <_rgloader_get_mac_addresses+0x160>
64ac41e7:	89 44 24 34          	mov    %eax,0x34(%esp)
64ac41eb:	e9 8b ed ff ff       	jmp    64ac2f7b <_rgloader_load+0x120b>
64ac41f0:	89 04 24             	mov    %eax,(%esp)
64ac41f3:	e8 b8 70 00 00       	call   64acb2b0 <_rb_uint2big>
64ac41f8:	e9 98 fa ff ff       	jmp    64ac3c95 <__fu2__rb_cObject+0x2f6>
64ac41fd:	c7 44 24 04 03 00 00 	movl   $0x3,0x4(%esp)
64ac4204:	00 
64ac4205:	c7 04 24 64 e0 ac 64 	movl   $0x64ace064,(%esp)
64ac420c:	e8 2f 71 00 00       	call   64acb340 <_rb_intern2>
64ac4211:	a3 54 31 ad 64       	mov    %eax,0x64ad3154
64ac4216:	e9 7f f7 ff ff       	jmp    64ac399a <__fu17__ruby_version+0x80c>
64ac421b:	e8 30 da ff ff       	call   64ac1c50 <_rgloader_get_mac_addresses+0x160>
64ac4220:	85 c0                	test   %eax,%eax
64ac4222:	89 44 24 34          	mov    %eax,0x34(%esp)
64ac4226:	74 50                	je     64ac4278 <__fu2__rb_cObject+0x8d9>
64ac4228:	89 04 24             	mov    %eax,(%esp)
64ac422b:	89 c3                	mov    %eax,%ebx
64ac422d:	e8 c6 81 00 00       	call   64acc3f8 <_strlen>
64ac4232:	89 c1                	mov    %eax,%ecx
64ac4234:	89 44 24 28          	mov    %eax,0x28(%esp)
64ac4238:	89 d8                	mov    %ebx,%eax
64ac423a:	01 cb                	add    %ecx,%ebx
64ac423c:	39 c3                	cmp    %eax,%ebx
64ac423e:	0f 87 1c ec ff ff    	ja     64ac2e60 <_rgloader_load+0x10f0>
64ac4244:	e9 39 ec ff ff       	jmp    64ac2e82 <_rgloader_load+0x1112>
64ac4249:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac4250:	c7 44 24 04 02 00 00 	movl   $0x2,0x4(%esp)
64ac4257:	00 
64ac4258:	c7 04 24 68 e0 ac 64 	movl   $0x64ace068,(%esp)
64ac425f:	e8 dc 70 00 00       	call   64acb340 <_rb_intern2>
64ac4264:	a3 50 31 ad 64       	mov    %eax,0x64ad3150
64ac4269:	e9 68 f7 ff ff       	jmp    64ac39d6 <__fu2__rb_cObject+0x37>
64ac426e:	ba da e0 ac 64       	mov    $0x64ace0da,%edx
64ac4273:	e9 5a f5 ff ff       	jmp    64ac37d2 <__fu17__ruby_version+0x644>
64ac4278:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac427c:	89 04 24             	mov    %eax,(%esp)
64ac427f:	e8 3c 4b 00 00       	call   64ac8dc0 <_free_license>
64ac4284:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac4288:	85 c0                	test   %eax,%eax
64ac428a:	74 0c                	je     64ac4298 <__fu2__rb_cObject+0x8f9>
64ac428c:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac4290:	89 04 24             	mov    %eax,(%esp)
64ac4293:	e8 d0 6f 00 00       	call   64acb268 <_ruby_xfree>
64ac4298:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac429c:	89 04 24             	mov    %eax,(%esp)
64ac429f:	e8 c4 6f 00 00       	call   64acb268 <_ruby_xfree>
64ac42a4:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac42a8:	89 04 24             	mov    %eax,(%esp)
64ac42ab:	e8 b8 6f 00 00       	call   64acb268 <_ruby_xfree>
64ac42b0:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac42b4:	89 04 24             	mov    %eax,(%esp)
64ac42b7:	e8 ac 6f 00 00       	call   64acb268 <_ruby_xfree>
64ac42bc:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
64ac42c3:	e8 d8 d3 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac42c8:	90                   	nop
64ac42c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac42d0:	b8 0a e1 ac 64       	mov    $0x64ace10a,%eax
64ac42d5:	e8 96 d2 ff ff       	call   64ac1570 <___gcc_deregister_frame+0x30>
64ac42da:	85 c0                	test   %eax,%eax
64ac42dc:	0f 85 dd f3 ff ff    	jne    64ac36bf <__fu17__ruby_version+0x531>
64ac42e2:	ba 01 00 00 00       	mov    $0x1,%edx
64ac42e7:	e9 51 f4 ff ff       	jmp    64ac373d <__fu17__ruby_version+0x5af>
64ac42ec:	e8 6f 70 00 00       	call   64acb360 <_rb_hash_new>
64ac42f1:	89 c6                	mov    %eax,%esi
64ac42f3:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac42f7:	8b 44 24 2c          	mov    0x2c(%esp),%eax
64ac42fb:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac42ff:	a1 60 31 ad 64       	mov    0x64ad3160,%eax
64ac4304:	89 04 24             	mov    %eax,(%esp)
64ac4307:	e8 5c 70 00 00       	call   64acb368 <_rb_hash_aset>
64ac430c:	e9 71 f9 ff ff       	jmp    64ac3c82 <__fu2__rb_cObject+0x2e3>
64ac4311:	89 14 24             	mov    %edx,(%esp)
64ac4314:	e8 bf 70 00 00       	call   64acb3d8 <_rb_enc_get_index>
64ac4319:	e9 a0 fe ff ff       	jmp    64ac41be <__fu2__rb_cObject+0x81f>
64ac431e:	89 ef                	mov    %ebp,%edi
64ac4320:	31 c0                	xor    %eax,%eax
64ac4322:	e9 2d f0 ff ff       	jmp    64ac3354 <__fu17__ruby_version+0x1c6>
64ac4327:	f7 00 00 40 00 00    	testl  $0x4000,(%eax)
64ac432d:	0f 84 38 f8 ff ff    	je     64ac3b6b <__fu2__rb_cObject+0x1cc>
64ac4333:	8b 5b 0c             	mov    0xc(%ebx),%ebx
64ac4336:	e9 33 f8 ff ff       	jmp    64ac3b6e <__fu2__rb_cObject+0x1cf>
64ac433b:	e8 80 4a 00 00       	call   64ac8dc0 <_free_license>
64ac4340:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac4344:	85 c0                	test   %eax,%eax
64ac4346:	74 08                	je     64ac4350 <__fu2__rb_cObject+0x9b1>
64ac4348:	89 04 24             	mov    %eax,(%esp)
64ac434b:	e8 18 6f 00 00       	call   64acb268 <_ruby_xfree>
64ac4350:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac4354:	89 04 24             	mov    %eax,(%esp)
64ac4357:	e8 0c 6f 00 00       	call   64acb268 <_ruby_xfree>
64ac435c:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac4360:	89 04 24             	mov    %eax,(%esp)
64ac4363:	e8 00 6f 00 00       	call   64acb268 <_ruby_xfree>
64ac4368:	e8 6b 6f 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac436d:	c7 04 24 0c 00 00 00 	movl   $0xc,(%esp)
64ac4374:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac4378:	e8 23 d3 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac437d:	89 34 24             	mov    %esi,(%esp)
64ac4380:	e8 e3 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac4385:	e9 01 fd ff ff       	jmp    64ac408b <__fu2__rb_cObject+0x6ec>
64ac438a:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac438e:	89 04 24             	mov    %eax,(%esp)
64ac4391:	e8 d2 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac4396:	c7 04 24 13 00 00 00 	movl   $0x13,(%esp)
64ac439d:	e8 fe d2 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac43a2:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac43a6:	89 04 24             	mov    %eax,(%esp)
64ac43a9:	e8 ba 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac43ae:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac43b2:	89 04 24             	mov    %eax,(%esp)
64ac43b5:	e8 06 4a 00 00       	call   64ac8dc0 <_free_license>
64ac43ba:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac43be:	85 c0                	test   %eax,%eax
64ac43c0:	74 08                	je     64ac43ca <__fu2__rb_cObject+0xa2b>
64ac43c2:	89 04 24             	mov    %eax,(%esp)
64ac43c5:	e8 9e 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac43ca:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac43ce:	89 04 24             	mov    %eax,(%esp)
64ac43d1:	e8 92 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac43d6:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac43da:	89 04 24             	mov    %eax,(%esp)
64ac43dd:	e8 86 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac43e2:	c7 04 24 ff 00 00 00 	movl   $0xff,(%esp)
64ac43e9:	e8 b2 d2 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac43ee:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac43f2:	89 04 24             	mov    %eax,(%esp)
64ac43f5:	e8 6e 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac43fa:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac43fe:	e9 5d ff ff ff       	jmp    64ac4360 <__fu2__rb_cObject+0x9c1>
64ac4403:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac4407:	89 04 24             	mov    %eax,(%esp)
64ac440a:	e8 59 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac440f:	89 3c 24             	mov    %edi,(%esp)
64ac4412:	e8 51 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac4417:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac441b:	89 04 24             	mov    %eax,(%esp)
64ac441e:	e8 9d 49 00 00       	call   64ac8dc0 <_free_license>
64ac4423:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac4427:	89 04 24             	mov    %eax,(%esp)
64ac442a:	e8 39 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac442f:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac4433:	89 04 24             	mov    %eax,(%esp)
64ac4436:	e8 2d 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac443b:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac443f:	89 04 24             	mov    %eax,(%esp)
64ac4442:	e8 21 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac4447:	c7 04 24 06 00 00 00 	movl   $0x6,(%esp)
64ac444e:	e8 4d d2 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac4453:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac4457:	89 04 24             	mov    %eax,(%esp)
64ac445a:	e8 09 6e 00 00       	call   64acb268 <_ruby_xfree>
64ac445f:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac4463:	89 04 24             	mov    %eax,(%esp)
64ac4466:	e8 fd 6d 00 00       	call   64acb268 <_ruby_xfree>
64ac446b:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac446f:	89 04 24             	mov    %eax,(%esp)
64ac4472:	e8 f1 6d 00 00       	call   64acb268 <_ruby_xfree>
64ac4477:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac447b:	89 04 24             	mov    %eax,(%esp)
64ac447e:	e8 e5 6d 00 00       	call   64acb268 <_ruby_xfree>
64ac4483:	c7 04 24 06 00 00 00 	movl   $0x6,(%esp)
64ac448a:	e8 11 d2 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac448f:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac4493:	89 04 24             	mov    %eax,(%esp)
64ac4496:	e8 25 49 00 00       	call   64ac8dc0 <_free_license>
64ac449b:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac449f:	89 04 24             	mov    %eax,(%esp)
64ac44a2:	e8 c1 6d 00 00       	call   64acb268 <_ruby_xfree>
64ac44a7:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64ac44ab:	89 04 24             	mov    %eax,(%esp)
64ac44ae:	e8 b5 6d 00 00       	call   64acb268 <_ruby_xfree>
64ac44b3:	8b 44 24 44          	mov    0x44(%esp),%eax
64ac44b7:	89 04 24             	mov    %eax,(%esp)
64ac44ba:	e8 a9 6d 00 00       	call   64acb268 <_ruby_xfree>
64ac44bf:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac44c3:	c7 04 24 15 00 00 00 	movl   $0x15,(%esp)
64ac44ca:	e8 d1 d1 ff ff       	call   64ac16a0 <_rgloader_get_machine_id+0x40>
64ac44cf:	90                   	nop

64ac44d0 <_str_tolower>:
64ac44d0:	57                   	push   %edi
64ac44d1:	56                   	push   %esi
64ac44d2:	53                   	push   %ebx
64ac44d3:	83 ec 10             	sub    $0x10,%esp
64ac44d6:	8b 3d d4 53 ad 64    	mov    0x64ad53d4,%edi
64ac44dc:	8b 5c 24 20          	mov    0x20(%esp),%ebx
64ac44e0:	8b 74 24 24          	mov    0x24(%esp),%esi
64ac44e4:	01 de                	add    %ebx,%esi
64ac44e6:	39 f3                	cmp    %esi,%ebx
64ac44e8:	73 18                	jae    64ac4502 <_str_tolower+0x32>
64ac44ea:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac44f0:	0f b6 03             	movzbl (%ebx),%eax
64ac44f3:	83 c3 01             	add    $0x1,%ebx
64ac44f6:	89 04 24             	mov    %eax,(%esp)
64ac44f9:	ff d7                	call   *%edi
64ac44fb:	88 43 ff             	mov    %al,-0x1(%ebx)
64ac44fe:	39 de                	cmp    %ebx,%esi
64ac4500:	75 ee                	jne    64ac44f0 <_str_tolower+0x20>
64ac4502:	83 c4 10             	add    $0x10,%esp
64ac4505:	5b                   	pop    %ebx
64ac4506:	5e                   	pop    %esi
64ac4507:	5f                   	pop    %edi
64ac4508:	c3                   	ret
64ac4509:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

64ac4510 <_get_ruby_const_cstr>:
64ac4510:	53                   	push   %ebx
64ac4511:	83 ec 28             	sub    $0x28,%esp
64ac4514:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac4518:	89 04 24             	mov    %eax,(%esp)
64ac451b:	e8 28 6e 00 00       	call   64acb348 <_rb_intern>
64ac4520:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac4524:	89 c3                	mov    %eax,%ebx
64ac4526:	a1                   	.byte 0xa1

64ac4527 <__fu3__rb_cObject>:
64ac4527:	50                   	push   %eax
64ac4528:	54                   	push   %esp
64ac4529:	ad                   	lods   %ds:(%esi),%eax
64ac452a:	64 89 04 24          	mov    %eax,%fs:(%esp)
64ac452e:	e8 f5 6e 00 00       	call   64acb428 <_rb_const_defined>
64ac4533:	85 c0                	test   %eax,%eax
64ac4535:	74 4f                	je     64ac4586 <__fu4__rb_cObject+0x4e>
64ac4537:	a1                   	.byte 0xa1

64ac4538 <__fu4__rb_cObject>:
64ac4538:	50                   	push   %eax
64ac4539:	54                   	push   %esp
64ac453a:	ad                   	lods   %ds:(%esi),%eax
64ac453b:	64 89 5c 24 04       	mov    %ebx,%fs:0x4(%esp)
64ac4540:	89 04 24             	mov    %eax,(%esp)
64ac4543:	e8 d8 6e 00 00       	call   64acb420 <_rb_const_get>
64ac4548:	83 f8 04             	cmp    $0x4,%eax
64ac454b:	89 44 24 1c          	mov    %eax,0x1c(%esp)
64ac454f:	74 35                	je     64ac4586 <__fu4__rb_cObject+0x4e>
64ac4551:	a8 03                	test   $0x3,%al
64ac4553:	74 2d                	je     64ac4582 <__fu4__rb_cObject+0x4a>
64ac4555:	89 c2                	mov    %eax,%edx
64ac4557:	83 e2 fb             	and    $0xfffffffb,%edx
64ac455a:	83 fa 02             	cmp    $0x2,%edx
64ac455d:	74 27                	je     64ac4586 <__fu4__rb_cObject+0x4e>
64ac455f:	a8 01                	test   $0x1,%al
64ac4561:	75 23                	jne    64ac4586 <__fu4__rb_cObject+0x4e>
64ac4563:	3c 0e                	cmp    $0xe,%al
64ac4565:	74 1f                	je     64ac4586 <__fu4__rb_cObject+0x4e>
64ac4567:	8b 00                	mov    (%eax),%eax
64ac4569:	83 e0 1f             	and    $0x1f,%eax
64ac456c:	83 f8 05             	cmp    $0x5,%eax
64ac456f:	75 15                	jne    64ac4586 <__fu4__rb_cObject+0x4e>
64ac4571:	8d 44 24 1c          	lea    0x1c(%esp),%eax
64ac4575:	89 04 24             	mov    %eax,(%esp)
64ac4578:	e8 4b 6d 00 00       	call   64acb2c8 <_rb_string_value_cstr>
64ac457d:	83 c4 28             	add    $0x28,%esp
64ac4580:	5b                   	pop    %ebx
64ac4581:	c3                   	ret
64ac4582:	85 c0                	test   %eax,%eax
64ac4584:	75 e1                	jne    64ac4567 <__fu4__rb_cObject+0x2f>
64ac4586:	83 c4 28             	add    $0x28,%esp
64ac4589:	31 c0                	xor    %eax,%eax
64ac458b:	5b                   	pop    %ebx
64ac458c:	c3                   	ret
64ac458d:	8d 76 00             	lea    0x0(%esi),%esi

64ac4590 <_get_ruby_const_int>:
64ac4590:	53                   	push   %ebx
64ac4591:	83 ec 18             	sub    $0x18,%esp
64ac4594:	8b 44 24 20          	mov    0x20(%esp),%eax
64ac4598:	89 04 24             	mov    %eax,(%esp)
64ac459b:	e8 a8 6d 00 00       	call   64acb348 <_rb_intern>
64ac45a0:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac45a4:	89 c3                	mov    %eax,%ebx
64ac45a6:	a1                   	.byte 0xa1

64ac45a7 <__fu5__rb_cObject>:
64ac45a7:	50                   	push   %eax
64ac45a8:	54                   	push   %esp
64ac45a9:	ad                   	lods   %ds:(%esi),%eax
64ac45aa:	64 89 04 24          	mov    %eax,%fs:(%esp)
64ac45ae:	e8 75 6e 00 00       	call   64acb428 <_rb_const_defined>
64ac45b3:	85 c0                	test   %eax,%eax
64ac45b5:	75 09                	jne    64ac45c0 <__fu5__rb_cObject+0x19>
64ac45b7:	83 c4 18             	add    $0x18,%esp
64ac45ba:	31 c0                	xor    %eax,%eax
64ac45bc:	5b                   	pop    %ebx
64ac45bd:	c3                   	ret
64ac45be:	66 90                	xchg   %ax,%ax
64ac45c0:	a1                   	.byte 0xa1

64ac45c1 <__fu6__rb_cObject>:
64ac45c1:	50                   	push   %eax
64ac45c2:	54                   	push   %esp
64ac45c3:	ad                   	lods   %ds:(%esi),%eax
64ac45c4:	64 89 5c 24 04       	mov    %ebx,%fs:0x4(%esp)
64ac45c9:	89 04 24             	mov    %eax,(%esp)
64ac45cc:	e8 4f 6e 00 00       	call   64acb420 <_rb_const_get>
64ac45d1:	a8 01                	test   $0x1,%al
64ac45d3:	74 e2                	je     64ac45b7 <__fu5__rb_cObject+0x10>
64ac45d5:	83 c4 18             	add    $0x18,%esp
64ac45d8:	d1 f8                	sar    %eax
64ac45da:	5b                   	pop    %ebx
64ac45db:	c3                   	ret
64ac45dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64ac45e0 <_Init_rgloader27>:
64ac45e0:	57                   	push   %edi
64ac45e1:	53                   	push   %ebx
64ac45e2:	83 ec 14             	sub    $0x14,%esp
64ac45e5:	c7 04 24 c0 e1 ac 64 	movl   $0x64ace1c0,(%esp)
64ac45ec:	e8 0f 6e 00 00       	call   64acb400 <_rb_define_module>
64ac45f1:	c7 44 24 0c 01 00 00 	movl   $0x1,0xc(%esp)
64ac45f8:	00 
64ac45f9:	89 04 24             	mov    %eax,(%esp)
64ac45fc:	c7 44 24 08 70 1d ac 	movl   $0x64ac1d70,0x8(%esp)
64ac4603:	64 
64ac4604:	c7 44 24 04 c9 e1 ac 	movl   $0x64ace1c9,0x4(%esp)
64ac460b:	64 
64ac460c:	a3 a0 d0 ac 64       	mov    %eax,0x64acd0a0
64ac4611:	e8 e2 6d 00 00       	call   64acb3f8 <_rb_define_module_function>
64ac4616:	a1 a0 d0 ac 64       	mov    0x64acd0a0,%eax
64ac461b:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64ac4622:	00 
64ac4623:	c7 44 24 08 f0 1a ac 	movl   $0x64ac1af0,0x8(%esp)
64ac462a:	64 
64ac462b:	c7 44 24 04 ce e1 ac 	movl   $0x64ace1ce,0x4(%esp)
64ac4632:	64 
64ac4633:	89 04 24             	mov    %eax,(%esp)
64ac4636:	e8 bd 6d 00 00       	call   64acb3f8 <_rb_define_module_function>
64ac463b:	a1 a0 d0 ac 64       	mov    0x64acd0a0,%eax
64ac4640:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64ac4647:	00 
64ac4648:	c7 44 24 08 60 16 ac 	movl   $0x64ac1660,0x8(%esp)
64ac464f:	64 
64ac4650:	c7 44 24 04 e0 e1 ac 	movl   $0x64ace1e0,0x4(%esp)
64ac4657:	64 
64ac4658:	89 04 24             	mov    %eax,(%esp)
64ac465b:	e8 98 6d 00 00       	call   64acb3f8 <_rb_define_module_function>
64ac4660:	a1 a0 d0 ac 64       	mov    0x64acd0a0,%eax
64ac4665:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64ac466c:	00 
64ac466d:	c7 44 24 08 b0 1a ac 	movl   $0x64ac1ab0,0x8(%esp)
64ac4674:	64 
64ac4675:	c7 44 24 04 ef e1 ac 	movl   $0x64ace1ef,0x4(%esp)
64ac467c:	64 
64ac467d:	89 04 24             	mov    %eax,(%esp)
64ac4680:	e8 73 6d 00 00       	call   64acb3f8 <_rb_define_module_function>
64ac4685:	a1 a0 d0 ac 64       	mov    0x64acd0a0,%eax
64ac468a:	c7 44 24 0c ff ff ff 	movl   $0xffffffff,0xc(%esp)
64ac4691:	ff 
64ac4692:	c7 44 24 08 30 18 ac 	movl   $0x64ac1830,0x8(%esp)
64ac4699:	64 
64ac469a:	c7 44 24 04 03 e2 ac 	movl   $0x64ace203,0x4(%esp)
64ac46a1:	64 
64ac46a2:	89 04 24             	mov    %eax,(%esp)
64ac46a5:	e8 4e 6d 00 00       	call   64acb3f8 <_rb_define_module_function>
64ac46aa:	a1 a0 d0 ac 64       	mov    0x64acd0a0,%eax
64ac46af:	c7 44 24 0c 01 00 00 	movl   $0x1,0xc(%esp)
64ac46b6:	00 
64ac46b7:	c7 44 24 08 f0 17 ac 	movl   $0x64ac17f0,0x8(%esp)
64ac46be:	64 
64ac46bf:	c7 44 24 04 0d e2 ac 	movl   $0x64ace20d,0x4(%esp)
64ac46c6:	64 
64ac46c7:	89 04 24             	mov    %eax,(%esp)
64ac46ca:	e8 29 6d 00 00       	call   64acb3f8 <_rb_define_module_function>
64ac46cf:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac46d6:	00 
64ac46d7:	c7 44 24 04 70 1d ac 	movl   $0x64ac1d70,0x4(%esp)
64ac46de:	64 
64ac46df:	c7 04 24 1b e2 ac 64 	movl   $0x64ace21b,(%esp)
64ac46e6:	e8 1d 6d 00 00       	call   64acb408 <_rb_define_global_function>
64ac46eb:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64ac46f2:	00 
64ac46f3:	c7 44 24 04 f0 1a ac 	movl   $0x64ac1af0,0x4(%esp)
64ac46fa:	64 
64ac46fb:	c7 04 24 29 e2 ac 64 	movl   $0x64ace229,(%esp)
64ac4702:	e8 01 6d 00 00       	call   64acb408 <_rb_define_global_function>
64ac4707:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64ac470e:	00 
64ac470f:	c7 44 24 04 60 16 ac 	movl   $0x64ac1660,0x4(%esp)
64ac4716:	64 
64ac4717:	c7 04 24 44 e2 ac 64 	movl   $0x64ace244,(%esp)
64ac471e:	e8 e5 6c 00 00       	call   64acb408 <_rb_define_global_function>
64ac4723:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64ac472a:	00 
64ac472b:	c7 44 24 04 b0 1a ac 	movl   $0x64ac1ab0,0x4(%esp)
64ac4732:	64 
64ac4733:	c7 04 24 5c e2 ac 64 	movl   $0x64ace25c,(%esp)
64ac473a:	e8 c9 6c 00 00       	call   64acb408 <_rb_define_global_function>
64ac473f:	c7 44 24 08 ff ff ff 	movl   $0xffffffff,0x8(%esp)
64ac4746:	ff 
64ac4747:	c7 44 24 04 30 18 ac 	movl   $0x64ac1830,0x4(%esp)
64ac474e:	64 
64ac474f:	c7 04 24 79 e2 ac 64 	movl   $0x64ace279,(%esp)
64ac4756:	e8 ad 6c 00 00       	call   64acb408 <_rb_define_global_function>
64ac475b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac4762:	00 
64ac4763:	c7 44 24 04 f0 17 ac 	movl   $0x64ac17f0,0x4(%esp)
64ac476a:	64 
64ac476b:	c7 04 24 8c e2 ac 64 	movl   $0x64ace28c,(%esp)
64ac4772:	e8 91 6c 00 00       	call   64acb408 <_rb_define_global_function>
64ac4777:	a1                   	.byte 0xa1

64ac4778 <__fu18__rb_eException>:
64ac4778:	74 54                	je     64ac47ce <__fu18__rb_eException+0x56>
64ac477a:	ad                   	lods   %ds:(%esi),%eax
64ac477b:	64 c7 04 24 a3 e2 ac 	movl   $0x64ace2a3,%fs:(%esp)
64ac4782:	64 
64ac4783:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac4787:	e8 84 6c 00 00       	call   64acb410 <_rb_define_class>
64ac478c:	c7 04 24 60 31 ad 64 	movl   $0x64ad3160,(%esp)
64ac4793:	a3 98 d0 ac 64       	mov    %eax,0x64acd098
64ac4798:	c7 05 64 31 ad 64 00 	movl   $0x0,0x64ad3164
64ac479f:	00 00 00 
64ac47a2:	e8 e9 6b 00 00       	call   64acb390 <_rb_gc_register_address>
64ac47a7:	e8 b4 6b 00 00       	call   64acb360 <_rb_hash_new>
64ac47ac:	ba 80 31 ad 64       	mov    $0x64ad3180,%edx
64ac47b1:	a3 60 31 ad 64       	mov    %eax,0x64ad3160
64ac47b6:	b9 1c 00 00 00       	mov    $0x1c,%ecx
64ac47bb:	89 d7                	mov    %edx,%edi
64ac47bd:	31 c0                	xor    %eax,%eax
64ac47bf:	f3 ab                	rep stos %eax,%es:(%edi)
64ac47c1:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac47c8:	00 
64ac47c9:	c7 04 24 c0 1b ac 64 	movl   $0x64ac1bc0,(%esp)
64ac47d0:	e8 0b 6b 00 00       	call   64acb2e0 <_rb_set_end_proc>
64ac47d5:	c7 04 24 b1 e2 ac 64 	movl   $0x64ace2b1,(%esp)
64ac47dc:	e8 2f fd ff ff       	call   64ac4510 <_get_ruby_const_cstr>
64ac47e1:	c7 04 24 be e2 ac 64 	movl   $0x64ace2be,(%esp)
64ac47e8:	a3 58 31 ad 64       	mov    %eax,0x64ad3158
64ac47ed:	e8 1e fd ff ff       	call   64ac4510 <_get_ruby_const_cstr>
64ac47f2:	c7 04 24 d0 e2 ac 64 	movl   $0x64ace2d0,(%esp)
64ac47f9:	e8 4a 6b 00 00       	call   64acb348 <_rb_intern>
64ac47fe:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac4802:	89 c3                	mov    %eax,%ebx
64ac4804:	a1                   	.byte 0xa1

64ac4805 <__fu7__rb_cObject>:
64ac4805:	50                   	push   %eax
64ac4806:	54                   	push   %esp
64ac4807:	ad                   	lods   %ds:(%esi),%eax
64ac4808:	64 89 04 24          	mov    %eax,%fs:(%esp)
64ac480c:	e8 17 6c 00 00       	call   64acb428 <_rb_const_defined>
64ac4811:	85 c0                	test   %eax,%eax
64ac4813:	0f 85 e7 00 00 00    	jne    64ac4900 <__fu9__rb_cObject+0xbc>
64ac4819:	31 c0                	xor    %eax,%eax
64ac481b:	c7 04 24 e0 e2 ac 64 	movl   $0x64ace2e0,(%esp)
64ac4822:	a3 24 30 ad 64       	mov    %eax,0x64ad3024
64ac4827:	e8 1c 6b 00 00       	call   64acb348 <_rb_intern>
64ac482c:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac4830:	89 c3                	mov    %eax,%ebx
64ac4832:	a1                   	.byte 0xa1

64ac4833 <__fu8__rb_cObject>:
64ac4833:	50                   	push   %eax
64ac4834:	54                   	push   %esp
64ac4835:	ad                   	lods   %ds:(%esi),%eax
64ac4836:	64 89 04 24          	mov    %eax,%fs:(%esp)
64ac483a:	e8 e9 6b 00 00       	call   64acb428 <_rb_const_defined>
64ac483f:	85 c0                	test   %eax,%eax
64ac4841:	74 11                	je     64ac4854 <__fu9__rb_cObject+0x10>
64ac4843:	a1                   	.byte 0xa1

64ac4844 <__fu9__rb_cObject>:
64ac4844:	50                   	push   %eax
64ac4845:	54                   	push   %esp
64ac4846:	ad                   	lods   %ds:(%esi),%eax
64ac4847:	64 89 5c 24 04       	mov    %ebx,%fs:0x4(%esp)
64ac484c:	89 04 24             	mov    %eax,(%esp)
64ac484f:	e8 cc 6b 00 00       	call   64acb420 <_rb_const_get>
64ac4854:	c7 04 24 5c 31 ad 64 	movl   $0x64ad315c,(%esp)
64ac485b:	e8 30 6b 00 00       	call   64acb390 <_rb_gc_register_address>
64ac4860:	e8 fb 6a 00 00       	call   64acb360 <_rb_hash_new>
64ac4865:	c7 04 24 32 e1 ac 64 	movl   $0x64ace132,(%esp)
64ac486c:	a3 5c 31 ad 64       	mov    %eax,0x64ad315c
64ac4871:	e8 5a 6a 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac4876:	c7 04 24 ee e2 ac 64 	movl   $0x64ace2ee,(%esp)
64ac487d:	89 c3                	mov    %eax,%ebx
64ac487f:	e8 4c 6a 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac4884:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac4888:	a1 5c 31 ad 64       	mov    0x64ad315c,%eax
64ac488d:	89 5c 24 08          	mov    %ebx,0x8(%esp)
64ac4891:	89 04 24             	mov    %eax,(%esp)
64ac4894:	e8 cf 6a 00 00       	call   64acb368 <_rb_hash_aset>
64ac4899:	c7 04 24 72 e0 ac 64 	movl   $0x64ace072,(%esp)
64ac48a0:	e8 2b 6a 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac48a5:	c7 04 24 f6 e2 ac 64 	movl   $0x64ace2f6,(%esp)
64ac48ac:	89 c3                	mov    %eax,%ebx
64ac48ae:	e8 1d 6a 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac48b3:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac48b7:	a1 5c 31 ad 64       	mov    0x64ad315c,%eax
64ac48bc:	89 5c 24 08          	mov    %ebx,0x8(%esp)
64ac48c0:	89 04 24             	mov    %eax,(%esp)
64ac48c3:	e8 a0 6a 00 00       	call   64acb368 <_rb_hash_aset>
64ac48c8:	c7 04 24 72 e0 ac 64 	movl   $0x64ace072,(%esp)
64ac48cf:	e8 fc 69 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac48d4:	c7 04 24 fe e2 ac 64 	movl   $0x64ace2fe,(%esp)
64ac48db:	89 c3                	mov    %eax,%ebx
64ac48dd:	e8 ee 69 00 00       	call   64acb2d0 <_rb_str_new_cstr>
64ac48e2:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac48e6:	a1 5c 31 ad 64       	mov    0x64ad315c,%eax
64ac48eb:	89 5c 24 08          	mov    %ebx,0x8(%esp)
64ac48ef:	89 04 24             	mov    %eax,(%esp)
64ac48f2:	e8 71 6a 00 00       	call   64acb368 <_rb_hash_aset>
64ac48f7:	83 c4 14             	add    $0x14,%esp
64ac48fa:	5b                   	pop    %ebx
64ac48fb:	5f                   	pop    %edi
64ac48fc:	c3                   	ret
64ac48fd:	8d 76 00             	lea    0x0(%esi),%esi
64ac4900:	a1                   	.byte 0xa1

64ac4901 <__fu10__rb_cObject>:
64ac4901:	50                   	push   %eax
64ac4902:	54                   	push   %esp
64ac4903:	ad                   	lods   %ds:(%esi),%eax
64ac4904:	64 89 5c 24 04       	mov    %ebx,%fs:0x4(%esp)
64ac4909:	89 04 24             	mov    %eax,(%esp)
64ac490c:	e8 0f 6b 00 00       	call   64acb420 <_rb_const_get>
64ac4911:	a8 01                	test   $0x1,%al
64ac4913:	0f 84 00 ff ff ff    	je     64ac4819 <__fu7__rb_cObject+0x14>
64ac4919:	d1 f8                	sar    %eax
64ac491b:	e9 fb fe ff ff       	jmp    64ac481b <__fu7__rb_cObject+0x16>

64ac4920 <_rg_w32_open>:
64ac4920:	56                   	push   %esi
64ac4921:	53                   	push   %ebx
64ac4922:	83 ec 14             	sub    $0x14,%esp
64ac4925:	8b 5c 24 20          	mov    0x20(%esp),%ebx
64ac4929:	8b 74 24 24          	mov    0x24(%esp),%esi
64ac492d:	89 1c 24             	mov    %ebx,(%esp)
64ac4930:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac4934:	e8 4f 69 00 00       	call   64acb288 <_rb_w32_uopen>
64ac4939:	83 f8 ff             	cmp    $0xffffffff,%eax
64ac493c:	74 06                	je     64ac4944 <_rg_w32_open+0x24>
64ac493e:	83 c4 14             	add    $0x14,%esp
64ac4941:	5b                   	pop    %ebx
64ac4942:	5e                   	pop    %esi
64ac4943:	c3                   	ret
64ac4944:	89 74 24 24          	mov    %esi,0x24(%esp)
64ac4948:	89 5c 24 20          	mov    %ebx,0x20(%esp)
64ac494c:	83 c4 14             	add    $0x14,%esp
64ac494f:	5b                   	pop    %ebx
64ac4950:	5e                   	pop    %esi
64ac4951:	e9 42 69 00 00       	jmp    64acb298 <_rb_w32_open>
64ac4956:	90                   	nop
64ac4957:	90                   	nop
64ac4958:	90                   	nop
64ac4959:	90                   	nop
64ac495a:	90                   	nop
64ac495b:	90                   	nop
64ac495c:	90                   	nop
64ac495d:	90                   	nop
64ac495e:	90                   	nop
64ac495f:	90                   	nop

64ac4960 <_mstream_create_ex>:
64ac4960:	53                   	push   %ebx
64ac4961:	83 ec 18             	sub    $0x18,%esp
64ac4964:	c7 04 24 10 00 00 00 	movl   $0x10,(%esp)
64ac496b:	e8 f0 68 00 00       	call   64acb260 <_ruby_xmalloc>
64ac4970:	89 c3                	mov    %eax,%ebx
64ac4972:	c7 40 04 00 04 00 00 	movl   $0x400,0x4(%eax)
64ac4979:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
64ac4980:	8b 44 24 20          	mov    0x20(%esp),%eax
64ac4984:	c7 04 24 00 04 00 00 	movl   $0x400,(%esp)
64ac498b:	89 43 0c             	mov    %eax,0xc(%ebx)
64ac498e:	e8 cd 68 00 00       	call   64acb260 <_ruby_xmalloc>
64ac4993:	89 03                	mov    %eax,(%ebx)
64ac4995:	83 c4 18             	add    $0x18,%esp
64ac4998:	89 d8                	mov    %ebx,%eax
64ac499a:	5b                   	pop    %ebx
64ac499b:	c3                   	ret
64ac499c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64ac49a0 <_mstream_create>:
64ac49a0:	53                   	push   %ebx
64ac49a1:	83 ec 18             	sub    $0x18,%esp
64ac49a4:	c7 04 24 10 00 00 00 	movl   $0x10,(%esp)
64ac49ab:	e8 b0 68 00 00       	call   64acb260 <_ruby_xmalloc>
64ac49b0:	89 c3                	mov    %eax,%ebx
64ac49b2:	c7 40 04 00 04 00 00 	movl   $0x400,0x4(%eax)
64ac49b9:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
64ac49c0:	c7 40 0c 00 00 00 00 	movl   $0x0,0xc(%eax)
64ac49c7:	c7 04 24 00 04 00 00 	movl   $0x400,(%esp)
64ac49ce:	e8 8d 68 00 00       	call   64acb260 <_ruby_xmalloc>
64ac49d3:	89 03                	mov    %eax,(%ebx)
64ac49d5:	83 c4 18             	add    $0x18,%esp
64ac49d8:	89 d8                	mov    %ebx,%eax
64ac49da:	5b                   	pop    %ebx
64ac49db:	c3                   	ret
64ac49dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64ac49e0 <_mstream_open_ex>:
64ac49e0:	83 ec 1c             	sub    $0x1c,%esp
64ac49e3:	c7 04 24 10 00 00 00 	movl   $0x10,(%esp)
64ac49ea:	e8 71 68 00 00       	call   64acb260 <_ruby_xmalloc>
64ac49ef:	8b 54 24 24          	mov    0x24(%esp),%edx
64ac49f3:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
64ac49fa:	89 50 04             	mov    %edx,0x4(%eax)
64ac49fd:	8b 54 24 20          	mov    0x20(%esp),%edx
64ac4a01:	89 10                	mov    %edx,(%eax)
64ac4a03:	8b 54 24 28          	mov    0x28(%esp),%edx
64ac4a07:	89 50 0c             	mov    %edx,0xc(%eax)
64ac4a0a:	83 c4 1c             	add    $0x1c,%esp
64ac4a0d:	c3                   	ret
64ac4a0e:	66 90                	xchg   %ax,%ax

64ac4a10 <_mstream_open>:
64ac4a10:	83 ec 1c             	sub    $0x1c,%esp
64ac4a13:	c7 04 24 10 00 00 00 	movl   $0x10,(%esp)
64ac4a1a:	e8 41 68 00 00       	call   64acb260 <_ruby_xmalloc>
64ac4a1f:	8b 54 24 24          	mov    0x24(%esp),%edx
64ac4a23:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
64ac4a2a:	c7 40 0c 00 00 00 00 	movl   $0x0,0xc(%eax)
64ac4a31:	89 50 04             	mov    %edx,0x4(%eax)
64ac4a34:	8b 54 24 20          	mov    0x20(%esp),%edx
64ac4a38:	89 10                	mov    %edx,(%eax)
64ac4a3a:	83 c4 1c             	add    $0x1c,%esp
64ac4a3d:	c3                   	ret
64ac4a3e:	66 90                	xchg   %ax,%ax

64ac4a40 <_mstream_close>:
64ac4a40:	53                   	push   %ebx
64ac4a41:	83 ec 18             	sub    $0x18,%esp
64ac4a44:	8b 5c 24 20          	mov    0x20(%esp),%ebx
64ac4a48:	85 db                	test   %ebx,%ebx
64ac4a4a:	74 34                	je     64ac4a80 <_mstream_close+0x40>
64ac4a4c:	8b 03                	mov    (%ebx),%eax
64ac4a4e:	85 c0                	test   %eax,%eax
64ac4a50:	74 06                	je     64ac4a58 <_mstream_close+0x18>
64ac4a52:	f6 43 0c 03          	testb  $0x3,0xc(%ebx)
64ac4a56:	74 0d                	je     64ac4a65 <_mstream_close+0x25>
64ac4a58:	89 5c 24 20          	mov    %ebx,0x20(%esp)
64ac4a5c:	83 c4 18             	add    $0x18,%esp
64ac4a5f:	5b                   	pop    %ebx
64ac4a60:	e9 03 68 00 00       	jmp    64acb268 <_ruby_xfree>
64ac4a65:	89 04 24             	mov    %eax,(%esp)
64ac4a68:	e8 fb 67 00 00       	call   64acb268 <_ruby_xfree>
64ac4a6d:	89 5c 24 20          	mov    %ebx,0x20(%esp)
64ac4a71:	83 c4 18             	add    $0x18,%esp
64ac4a74:	5b                   	pop    %ebx
64ac4a75:	e9 ee 67 00 00       	jmp    64acb268 <_ruby_xfree>
64ac4a7a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac4a80:	83 c4 18             	add    $0x18,%esp
64ac4a83:	5b                   	pop    %ebx
64ac4a84:	c3                   	ret
64ac4a85:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac4a89:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac4a90 <_mstream_close_nofree>:
64ac4a90:	8b 44 24 04          	mov    0x4(%esp),%eax
64ac4a94:	85 c0                	test   %eax,%eax
64ac4a96:	74 08                	je     64ac4aa0 <_mstream_close_nofree+0x10>
64ac4a98:	e9 cb 67 00 00       	jmp    64acb268 <_ruby_xfree>
64ac4a9d:	8d 76 00             	lea    0x0(%esi),%esi
64ac4aa0:	f3 c3                	repz ret
64ac4aa2:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac4aa9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac4ab0 <_mstream_write>:
64ac4ab0:	55                   	push   %ebp
64ac4ab1:	57                   	push   %edi
64ac4ab2:	56                   	push   %esi
64ac4ab3:	53                   	push   %ebx
64ac4ab4:	83 ec 1c             	sub    $0x1c,%esp
64ac4ab7:	8b 74 24 3c          	mov    0x3c(%esp),%esi
64ac4abb:	8b 6c 24 34          	mov    0x34(%esp),%ebp
64ac4abf:	8b 4c 24 38          	mov    0x38(%esp),%ecx
64ac4ac3:	8b 7c 24 30          	mov    0x30(%esp),%edi
64ac4ac7:	8b 5e 04             	mov    0x4(%esi),%ebx
64ac4aca:	0f af cd             	imul   %ebp,%ecx
64ac4acd:	03 4e 08             	add    0x8(%esi),%ecx
64ac4ad0:	39 cb                	cmp    %ecx,%ebx
64ac4ad2:	73 32                	jae    64ac4b06 <_mstream_write+0x56>
64ac4ad4:	31 c0                	xor    %eax,%eax
64ac4ad6:	f6 46 0c 01          	testb  $0x1,0xc(%esi)
64ac4ada:	75 65                	jne    64ac4b41 <_mstream_write+0x91>
64ac4adc:	89 c8                	mov    %ecx,%eax
64ac4ade:	81 c3 00 04 00 00    	add    $0x400,%ebx
64ac4ae4:	25 00 fc ff ff       	and    $0xfffffc00,%eax
64ac4ae9:	05 00 04 00 00       	add    $0x400,%eax
64ac4aee:	39 d9                	cmp    %ebx,%ecx
64ac4af0:	0f 47 d8             	cmova  %eax,%ebx
64ac4af3:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac4af7:	8b 06                	mov    (%esi),%eax
64ac4af9:	89 04 24             	mov    %eax,(%esp)
64ac4afc:	e8 4f 67 00 00       	call   64acb250 <_ruby_xrealloc>
64ac4b01:	89 5e 04             	mov    %ebx,0x4(%esi)
64ac4b04:	89 06                	mov    %eax,(%esi)
64ac4b06:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac4b0a:	85 c0                	test   %eax,%eax
64ac4b0c:	74 3b                	je     64ac4b49 <_mstream_write+0x99>
64ac4b0e:	8b 46 08             	mov    0x8(%esi),%eax
64ac4b11:	31 db                	xor    %ebx,%ebx
64ac4b13:	03 06                	add    (%esi),%eax
64ac4b15:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac4b19:	83 c3 01             	add    $0x1,%ebx
64ac4b1c:	89 6c 24 08          	mov    %ebp,0x8(%esp)
64ac4b20:	01 ef                	add    %ebp,%edi
64ac4b22:	89 04 24             	mov    %eax,(%esp)
64ac4b25:	e8 06 79 00 00       	call   64acc430 <_memcpy>
64ac4b2a:	8b 46 08             	mov    0x8(%esi),%eax
64ac4b2d:	01 e8                	add    %ebp,%eax
64ac4b2f:	3b 5c 24 38          	cmp    0x38(%esp),%ebx
64ac4b33:	89 46 08             	mov    %eax,0x8(%esi)
64ac4b36:	75 db                	jne    64ac4b13 <_mstream_write+0x63>
64ac4b38:	8d 43 ff             	lea    -0x1(%ebx),%eax
64ac4b3b:	0f af c5             	imul   %ebp,%eax
64ac4b3e:	8d 04 28             	lea    (%eax,%ebp,1),%eax
64ac4b41:	83 c4 1c             	add    $0x1c,%esp
64ac4b44:	5b                   	pop    %ebx
64ac4b45:	5e                   	pop    %esi
64ac4b46:	5f                   	pop    %edi
64ac4b47:	5d                   	pop    %ebp
64ac4b48:	c3                   	ret
64ac4b49:	31 c0                	xor    %eax,%eax
64ac4b4b:	eb f4                	jmp    64ac4b41 <_mstream_write+0x91>
64ac4b4d:	8d 76 00             	lea    0x0(%esi),%esi

64ac4b50 <_mstream_read>:
64ac4b50:	55                   	push   %ebp
64ac4b51:	57                   	push   %edi
64ac4b52:	56                   	push   %esi
64ac4b53:	53                   	push   %ebx
64ac4b54:	83 ec 1c             	sub    $0x1c,%esp
64ac4b57:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac4b5b:	8b 74 24 34          	mov    0x34(%esp),%esi
64ac4b5f:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
64ac4b63:	85 c0                	test   %eax,%eax
64ac4b65:	74 56                	je     64ac4bbd <_mstream_read+0x6d>
64ac4b67:	8b 53 08             	mov    0x8(%ebx),%edx
64ac4b6a:	31 ed                	xor    %ebp,%ebp
64ac4b6c:	31 ff                	xor    %edi,%edi
64ac4b6e:	8d 04 16             	lea    (%esi,%edx,1),%eax
64ac4b71:	39 43 04             	cmp    %eax,0x4(%ebx)
64ac4b74:	73 12                	jae    64ac4b88 <_mstream_read+0x38>
64ac4b76:	eb 45                	jmp    64ac4bbd <_mstream_read+0x6d>
64ac4b78:	90                   	nop
64ac4b79:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac4b80:	8d 04 16             	lea    (%esi,%edx,1),%eax
64ac4b83:	39 43 04             	cmp    %eax,0x4(%ebx)
64ac4b86:	72 2b                	jb     64ac4bb3 <_mstream_read+0x63>
64ac4b88:	03 13                	add    (%ebx),%edx
64ac4b8a:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac4b8e:	83 c5 01             	add    $0x1,%ebp
64ac4b91:	89 74 24 08          	mov    %esi,0x8(%esp)
64ac4b95:	01 f8                	add    %edi,%eax
64ac4b97:	01 f7                	add    %esi,%edi
64ac4b99:	89 54 24 04          	mov    %edx,0x4(%esp)
64ac4b9d:	89 04 24             	mov    %eax,(%esp)
64ac4ba0:	e8 8b 78 00 00       	call   64acc430 <_memcpy>
64ac4ba5:	8b 53 08             	mov    0x8(%ebx),%edx
64ac4ba8:	01 f2                	add    %esi,%edx
64ac4baa:	3b 6c 24 38          	cmp    0x38(%esp),%ebp
64ac4bae:	89 53 08             	mov    %edx,0x8(%ebx)
64ac4bb1:	75 cd                	jne    64ac4b80 <_mstream_read+0x30>
64ac4bb3:	89 f8                	mov    %edi,%eax
64ac4bb5:	83 c4 1c             	add    $0x1c,%esp
64ac4bb8:	5b                   	pop    %ebx
64ac4bb9:	5e                   	pop    %esi
64ac4bba:	5f                   	pop    %edi
64ac4bbb:	5d                   	pop    %ebp
64ac4bbc:	c3                   	ret
64ac4bbd:	31 c0                	xor    %eax,%eax
64ac4bbf:	eb f4                	jmp    64ac4bb5 <_mstream_read+0x65>
64ac4bc1:	eb 0d                	jmp    64ac4bd0 <_mstream_skip>
64ac4bc3:	90                   	nop
64ac4bc4:	90                   	nop
64ac4bc5:	90                   	nop
64ac4bc6:	90                   	nop
64ac4bc7:	90                   	nop
64ac4bc8:	90                   	nop
64ac4bc9:	90                   	nop
64ac4bca:	90                   	nop
64ac4bcb:	90                   	nop
64ac4bcc:	90                   	nop
64ac4bcd:	90                   	nop
64ac4bce:	90                   	nop
64ac4bcf:	90                   	nop

64ac4bd0 <_mstream_skip>:
64ac4bd0:	8b 44 24 08          	mov    0x8(%esp),%eax
64ac4bd4:	8b 54 24 04          	mov    0x4(%esp),%edx
64ac4bd8:	01 50 08             	add    %edx,0x8(%eax)
64ac4bdb:	c3                   	ret
64ac4bdc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64ac4be0 <_mstream_reopen>:
64ac4be0:	8b 44 24 04          	mov    0x4(%esp),%eax
64ac4be4:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
64ac4beb:	c3                   	ret
64ac4bec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64ac4bf0 <_mstream_printf>:
64ac4bf0:	57                   	push   %edi
64ac4bf1:	56                   	push   %esi
64ac4bf2:	53                   	push   %ebx
64ac4bf3:	83 ec 10             	sub    $0x10,%esp
64ac4bf6:	8b 5c 24 20          	mov    0x20(%esp),%ebx
64ac4bfa:	8d 7c 24 28          	lea    0x28(%esp),%edi
64ac4bfe:	8b 53 08             	mov    0x8(%ebx),%edx
64ac4c01:	8b 73 04             	mov    0x4(%ebx),%esi
64ac4c04:	8d 82 00 04 00 00    	lea    0x400(%edx),%eax
64ac4c0a:	39 c6                	cmp    %eax,%esi
64ac4c0c:	73 06                	jae    64ac4c14 <_mstream_printf+0x24>
64ac4c0e:	f6 43 0c 01          	testb  $0x1,0xc(%ebx)
64ac4c12:	74 2c                	je     64ac4c40 <_mstream_printf+0x50>
64ac4c14:	8b 03                	mov    (%ebx),%eax
64ac4c16:	8b 4c 24 24          	mov    0x24(%esp),%ecx
64ac4c1a:	29 d6                	sub    %edx,%esi
64ac4c1c:	01 d0                	add    %edx,%eax
64ac4c1e:	89 7c 24 0c          	mov    %edi,0xc(%esp)
64ac4c22:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac4c26:	89 04 24             	mov    %eax,(%esp)
64ac4c29:	89 4c 24 08          	mov    %ecx,0x8(%esp)
64ac4c2d:	e8 46 66 00 00       	call   64acb278 <_ruby_vsnprintf>
64ac4c32:	01 43 08             	add    %eax,0x8(%ebx)
64ac4c35:	83 c4 10             	add    $0x10,%esp
64ac4c38:	5b                   	pop    %ebx
64ac4c39:	5e                   	pop    %esi
64ac4c3a:	5f                   	pop    %edi
64ac4c3b:	c3                   	ret
64ac4c3c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac4c40:	25 00 fc ff ff       	and    $0xfffffc00,%eax
64ac4c45:	8d b0 00 04 00 00    	lea    0x400(%eax),%esi
64ac4c4b:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac4c4f:	8b 03                	mov    (%ebx),%eax
64ac4c51:	89 04 24             	mov    %eax,(%esp)
64ac4c54:	e8 f7 65 00 00       	call   64acb250 <_ruby_xrealloc>
64ac4c59:	89 73 04             	mov    %esi,0x4(%ebx)
64ac4c5c:	89 03                	mov    %eax,(%ebx)
64ac4c5e:	8b 53 08             	mov    0x8(%ebx),%edx
64ac4c61:	eb b3                	jmp    64ac4c16 <_mstream_printf+0x26>
64ac4c63:	90                   	nop
64ac4c64:	90                   	nop
64ac4c65:	90                   	nop
64ac4c66:	90                   	nop
64ac4c67:	90                   	nop
64ac4c68:	90                   	nop
64ac4c69:	90                   	nop
64ac4c6a:	90                   	nop
64ac4c6b:	90                   	nop
64ac4c6c:	90                   	nop
64ac4c6d:	90                   	nop
64ac4c6e:	90                   	nop
64ac4c6f:	90                   	nop

64ac4c70 <_init_encode_flags>:
64ac4c70:	c7 05 c4 35 ad 64 01 	movl   $0x101,0x64ad35c4
64ac4c77:	01 00 00 
64ac4c7a:	c7 05 08 36 ad 64 10 	movl   $0x10,0x64ad3608
64ac4c81:	00 00 00 
64ac4c84:	c7 05 a8 36 ad 64 03 	movl   $0x3,0x64ad36a8
64ac4c8b:	00 00 00 
64ac4c8e:	c7 05 ac 36 ad 64 11 	movl   $0x111,0x64ad36ac
64ac4c95:	01 00 00 
64ac4c98:	c7 05 b0 36 ad 64 11 	movl   $0x11,0x64ad36b0
64ac4c9f:	00 00 00 
64ac4ca2:	c7 05 34 37 ad 64 00 	movl   $0x0,0x64ad3734
64ac4ca9:	00 00 00 
64ac4cac:	c7 05 38 37 ad 64 00 	movl   $0x0,0x64ad3738
64ac4cb3:	00 00 00 
64ac4cb6:	c7 05 3c 37 ad 64 00 	movl   $0x0,0x64ad373c
64ac4cbd:	00 00 00 
64ac4cc0:	c7 05 c8 35 ad 64 11 	movl   $0x111,0x64ad35c8
64ac4cc7:	01 00 00 
64ac4cca:	c7 05 dc 35 ad 64 11 	movl   $0x111,0x64ad35dc
64ac4cd1:	01 00 00 
64ac4cd4:	c7 05 d0 35 ad 64 11 	movl   $0x111,0x64ad35d0
64ac4cdb:	01 00 00 
64ac4cde:	c7 05 e4 35 ad 64 11 	movl   $0x411,0x64ad35e4
64ac4ce5:	04 00 00 
64ac4ce8:	c7 05 e8 35 ad 64 11 	movl   $0x411,0x64ad35e8
64ac4cef:	04 00 00 
64ac4cf2:	c7 05 ec 35 ad 64 10 	movl   $0x110,0x64ad35ec
64ac4cf9:	01 00 00 
64ac4cfc:	c7 05 f0 35 ad 64 11 	movl   $0x111,0x64ad35f0
64ac4d03:	01 00 00 
64ac4d06:	c7 05 f8 35 ad 64 01 	movl   $0x1,0x64ad35f8
64ac4d0d:	00 00 00 
64ac4d10:	c7 05 fc 35 ad 64 01 	movl   $0x1,0x64ad35fc
64ac4d17:	00 00 00 
64ac4d1a:	c7 05 00 36 ad 64 00 	movl   $0x0,0x64ad3600
64ac4d21:	00 00 00 
64ac4d24:	c7 05 04 36 ad 64 00 	movl   $0x0,0x64ad3604
64ac4d2b:	00 00 00 
64ac4d2e:	c7 05 f0 36 ad 64 01 	movl   $0x1,0x64ad36f0
64ac4d35:	00 00 00 
64ac4d38:	c7 05 0c 36 ad 64 11 	movl   $0x111,0x64ad360c
64ac4d3f:	01 00 00 
64ac4d42:	c7 05 14 36 ad 64 01 	movl   $0x101,0x64ad3614
64ac4d49:	01 00 00 
64ac4d4c:	c7 05 18 36 ad 64 11 	movl   $0x11,0x64ad3618
64ac4d53:	00 00 00 
64ac4d56:	c7 05 1c 36 ad 64 11 	movl   $0x11,0x64ad361c
64ac4d5d:	00 00 00 
64ac4d60:	c7 05 20 37 ad 64 11 	movl   $0x11,0x64ad3720
64ac4d67:	00 00 00 
64ac4d6a:	c7 05 24 37 ad 64 11 	movl   $0x11,0x64ad3724
64ac4d71:	00 00 00 
64ac4d74:	c7 05 80 36 ad 64 01 	movl   $0x1,0x64ad3680
64ac4d7b:	00 00 00 
64ac4d7e:	c7 05 e8 36 ad 64 11 	movl   $0x11,0x64ad36e8
64ac4d85:	00 00 00 
64ac4d88:	c7 05 ec 36 ad 64 11 	movl   $0x11,0x64ad36ec
64ac4d8f:	00 00 00 
64ac4d92:	c7 05 50 37 ad 64 21 	movl   $0x121,0x64ad3750
64ac4d99:	01 00 00 
64ac4d9c:	c7 05 54 36 ad 64 21 	movl   $0x121,0x64ad3654
64ac4da3:	01 00 00 
64ac4da6:	c7 05 68 36 ad 64 00 	movl   $0x100,0x64ad3668
64ac4dad:	01 00 00 
64ac4db0:	c7 05 6c 36 ad 64 00 	movl   $0x100,0x64ad366c
64ac4db7:	01 00 00 
64ac4dba:	c7 05 40 36 ad 64 21 	movl   $0x121,0x64ad3640
64ac4dc1:	01 00 00 
64ac4dc4:	c7 05 44 36 ad 64 11 	movl   $0x111,0x64ad3644
64ac4dcb:	01 00 00 
64ac4dce:	c7 05 48 36 ad 64 11 	movl   $0x11,0x64ad3648
64ac4dd5:	00 00 00 
64ac4dd8:	c7 05 20 36 ad 64 11 	movl   $0x111,0x64ad3620
64ac4ddf:	01 00 00 
64ac4de2:	c7 05 24 36 ad 64 12 	movl   $0x12,0x64ad3624
64ac4de9:	00 00 00 
64ac4dec:	c7 05 28 36 ad 64 12 	movl   $0x12,0x64ad3628
64ac4df3:	00 00 00 
64ac4df6:	c7 05 2c 36 ad 64 12 	movl   $0x12,0x64ad362c
64ac4dfd:	00 00 00 
64ac4e00:	c7 05 30 36 ad 64 12 	movl   $0x512,0x64ad3630
64ac4e07:	05 00 00 
64ac4e0a:	c7 05 34 36 ad 64 12 	movl   $0x12,0x64ad3634
64ac4e11:	00 00 00 
64ac4e14:	c7 05 38 36 ad 64 12 	movl   $0x112,0x64ad3638
64ac4e1b:	01 00 00 
64ac4e1e:	c7 05 3c 36 ad 64 12 	movl   $0x12,0x64ad363c
64ac4e25:	00 00 00 
64ac4e28:	c7 05 8c 36 ad 64 02 	movl   $0x2,0x64ad368c
64ac4e2f:	00 00 00 
64ac4e32:	c7 05 94 36 ad 64 02 	movl   $0x2,0x64ad3694
64ac4e39:	00 00 00 
64ac4e3c:	c7 05 90 36 ad 64 02 	movl   $0x502,0x64ad3690
64ac4e43:	05 00 00 
64ac4e46:	c7 05 98 36 ad 64 02 	movl   $0x2,0x64ad3698
64ac4e4d:	00 00 00 
64ac4e50:	c7 05 9c 36 ad 64 02 	movl   $0x2,0x64ad369c
64ac4e57:	00 00 00 
64ac4e5a:	c7 05 18 37 ad 64 21 	movl   $0x21,0x64ad3718
64ac4e61:	00 00 00 
64ac4e64:	c7 05 1c 37 ad 64 20 	movl   $0x20,0x64ad371c
64ac4e6b:	00 00 00 
64ac4e6e:	c7 05 74 36 ad 64 00 	movl   $0x0,0x64ad3674
64ac4e75:	00 00 00 
64ac4e78:	c7 05 b8 36 ad 64 03 	movl   $0x3,0x64ad36b8
64ac4e7f:	00 00 00 
64ac4e82:	c7 05 c8 36 ad 64 10 	movl   $0x10,0x64ad36c8
64ac4e89:	00 00 00 
64ac4e8c:	c7 05 bc 36 ad 64 03 	movl   $0x103,0x64ad36bc
64ac4e93:	01 00 00 
64ac4e96:	c7 05 c4 36 ad 64 03 	movl   $0x103,0x64ad36c4
64ac4e9d:	01 00 00 
64ac4ea0:	c7 05 cc 36 ad 64 43 	movl   $0x143,0x64ad36cc
64ac4ea7:	01 00 00 
64ac4eaa:	c7 05 4c 37 ad 64 03 	movl   $0x103,0x64ad374c
64ac4eb1:	01 00 00 
64ac4eb4:	c7 05 b4 36 ad 64 03 	movl   $0x3,0x64ad36b4
64ac4ebb:	00 00 00 
64ac4ebe:	c7 05 c0 36 ad 64 03 	movl   $0x3,0x64ad36c0
64ac4ec5:	00 00 00 
64ac4ec8:	c7 05 f8 36 ad 64 20 	movl   $0x120,0x64ad36f8
64ac4ecf:	01 00 00 
64ac4ed2:	c7 05 fc 36 ad 64 21 	movl   $0x121,0x64ad36fc
64ac4ed9:	01 00 00 
64ac4edc:	c7 05 08 37 ad 64 10 	movl   $0x10,0x64ad3708
64ac4ee3:	00 00 00 
64ac4ee6:	c7 05 00 37 ad 64 11 	movl   $0x11,0x64ad3700
64ac4eed:	00 00 00 
64ac4ef0:	c7 05 04 37 ad 64 22 	movl   $0x22,0x64ad3704
64ac4ef7:	00 00 00 
64ac4efa:	c7 05 0c 37 ad 64 11 	movl   $0x111,0x64ad370c
64ac4f01:	01 00 00 
64ac4f04:	c7 05 10 37 ad 64 11 	movl   $0x11,0x64ad3710
64ac4f0b:	00 00 00 
64ac4f0e:	c7 05 14 37 ad 64 11 	movl   $0x11,0x64ad3714
64ac4f15:	00 00 00 
64ac4f18:	c7 05 44 37 ad 64 01 	movl   $0x1,0x64ad3744
64ac4f1f:	00 00 00 
64ac4f22:	c7 05 10 36 ad 64 11 	movl   $0x111,0x64ad3610
64ac4f29:	01 00 00 
64ac4f2c:	c7 05 60 37 ad 64 00 	movl   $0x0,0x64ad3760
64ac4f33:	00 00 00 
64ac4f36:	c7 05 d8 35 ad 64 11 	movl   $0x11,0x64ad35d8
64ac4f3d:	00 00 00 
64ac4f40:	c7 05 e0 35 ad 64 11 	movl   $0x111,0x64ad35e0
64ac4f47:	01 00 00 
64ac4f4a:	c7 05 58 37 ad 64 00 	movl   $0x0,0x64ad3758
64ac4f51:	00 00 00 
64ac4f54:	c7 05 5c 37 ad 64 11 	movl   $0x111,0x64ad375c
64ac4f5b:	01 00 00 
64ac4f5e:	c7 05 30 37 ad 64 00 	movl   $0x400,0x64ad3730
64ac4f65:	04 00 00 
64ac4f68:	c7 05 f4 35 ad 64 01 	movl   $0x1,0x64ad35f4
64ac4f6f:	00 00 00 
64ac4f72:	c7 05 d0 36 ad 64 10 	movl   $0x10,0x64ad36d0
64ac4f79:	00 00 00 
64ac4f7c:	c7 05 cc 35 ad 64 11 	movl   $0x111,0x64ad35cc
64ac4f83:	01 00 00 
64ac4f86:	c7 05 d4 35 ad 64 11 	movl   $0x11,0x64ad35d4
64ac4f8d:	00 00 00 
64ac4f90:	c7 05 50 36 ad 64 11 	movl   $0x211,0x64ad3650
64ac4f97:	02 00 00 
64ac4f9a:	c7 05 58 36 ad 64 21 	movl   $0x121,0x64ad3658
64ac4fa1:	01 00 00 
64ac4fa4:	c7 05 7c 36 ad 64 41 	movl   $0x41,0x64ad367c
64ac4fab:	00 00 00 
64ac4fae:	c7 05 48 37 ad 64 10 	movl   $0x10,0x64ad3748
64ac4fb5:	00 00 00 
64ac4fb8:	c7 05 f4 36 ad 64 11 	movl   $0x11,0x64ad36f4
64ac4fbf:	00 00 00 
64ac4fc2:	c7 05 84 36 ad 64 01 	movl   $0x1,0x64ad3684
64ac4fc9:	00 00 00 
64ac4fcc:	c7 05 28 37 ad 64 11 	movl   $0x11,0x64ad3728
64ac4fd3:	00 00 00 
64ac4fd6:	c7 05 2c 37 ad 64 11 	movl   $0x11,0x64ad372c
64ac4fdd:	00 00 00 
64ac4fe0:	c7 05 5c 36 ad 64 20 	movl   $0x120,0x64ad365c
64ac4fe7:	01 00 00 
64ac4fea:	c7 05 60 36 ad 64 20 	movl   $0x20,0x64ad3660
64ac4ff1:	00 00 00 
64ac4ff4:	c7 05 64 36 ad 64 21 	movl   $0x121,0x64ad3664
64ac4ffb:	01 00 00 
64ac4ffe:	c7 05 c0 35 ad 64 15 	movl   $0x115,0x64ad35c0
64ac5005:	01 00 00 
64ac5008:	c7 05 4c 36 ad 64 11 	movl   $0x11,0x64ad364c
64ac500f:	00 00 00 
64ac5012:	c7 05 88 36 ad 64 02 	movl   $0x2,0x64ad3688
64ac5019:	00 00 00 
64ac501c:	c7 05 a0 36 ad 64 40 	movl   $0x40,0x64ad36a0
64ac5023:	00 00 00 
64ac5026:	c7 05 a4 36 ad 64 40 	movl   $0x40,0x64ad36a4
64ac502d:	00 00 00 
64ac5030:	c7 05 70 36 ad 64 41 	movl   $0x141,0x64ad3670
64ac5037:	01 00 00 
64ac503a:	c7 05 78 36 ad 64 41 	movl   $0x141,0x64ad3678
64ac5041:	01 00 00 
64ac5044:	c7 05 d4 36 ad 64 41 	movl   $0x141,0x64ad36d4
64ac504b:	01 00 00 
64ac504e:	c7 05 40 37 ad 64 00 	movl   $0x0,0x64ad3740
64ac5055:	00 00 00 
64ac5058:	c7 05 d8 36 ad 64 42 	movl   $0x142,0x64ad36d8
64ac505f:	01 00 00 
64ac5062:	c7 05 dc 36 ad 64 10 	movl   $0x110,0x64ad36dc
64ac5069:	01 00 00 
64ac506c:	c7 05 e4 36 ad 64 11 	movl   $0x11,0x64ad36e4
64ac5073:	00 00 00 
64ac5076:	c7 05 54 37 ad 64 10 	movl   $0x10,0x64ad3754
64ac507d:	00 00 00 
64ac5080:	c7 05 e0 36 ad 64 10 	movl   $0x110,0x64ad36e0
64ac5087:	01 00 00 
64ac508a:	c3                   	ret
64ac508b:	90                   	nop
64ac508c:	90                   	nop
64ac508d:	90                   	nop
64ac508e:	90                   	nop
64ac508f:	90                   	nop

64ac5090 <__decode_char>:
64ac5090:	83 ec 2c             	sub    $0x2c,%esp
64ac5093:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac5097:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac509e:	00 
64ac509f:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
64ac50a6:	00 
64ac50a7:	c6 44 24 1f 00       	movb   $0x0,0x1f(%esp)
64ac50ac:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac50b0:	8d 44 24 1f          	lea    0x1f(%esp),%eax
64ac50b4:	89 04 24             	mov    %eax,(%esp)
64ac50b7:	e8 94 fa ff ff       	call   64ac4b50 <_mstream_read>
64ac50bc:	83 f8 01             	cmp    $0x1,%eax
64ac50bf:	74 0a                	je     64ac50cb <__decode_char+0x3b>
64ac50c1:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac50c8:	00 00 00 
64ac50cb:	0f b6 44 24 1f       	movzbl 0x1f(%esp),%eax
64ac50d0:	83 c4 2c             	add    $0x2c,%esp
64ac50d3:	c3                   	ret
64ac50d4:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac50da:	8d bf 00 00 00 00    	lea    0x0(%edi),%edi

64ac50e0 <__decode_long>:
64ac50e0:	83 ec 2c             	sub    $0x2c,%esp
64ac50e3:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac50e7:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac50ee:	00 
64ac50ef:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac50f6:	00 
64ac50f7:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac50fb:	8d 44 24 1c          	lea    0x1c(%esp),%eax
64ac50ff:	89 04 24             	mov    %eax,(%esp)
64ac5102:	e8 49 fa ff ff       	call   64ac4b50 <_mstream_read>
64ac5107:	83 f8 04             	cmp    $0x4,%eax
64ac510a:	74 14                	je     64ac5120 <__decode_long+0x40>
64ac510c:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5113:	00 00 00 
64ac5116:	31 c0                	xor    %eax,%eax
64ac5118:	83 c4 2c             	add    $0x2c,%esp
64ac511b:	c3                   	ret
64ac511c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac5120:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64ac5124:	83 c4 2c             	add    $0x2c,%esp
64ac5127:	c3                   	ret
64ac5128:	90                   	nop
64ac5129:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

64ac5130 <__decode_lstr>:
64ac5130:	57                   	push   %edi
64ac5131:	56                   	push   %esi
64ac5132:	53                   	push   %ebx
64ac5133:	83 ec 20             	sub    $0x20,%esp
64ac5136:	8b 74 24 34          	mov    0x34(%esp),%esi
64ac513a:	8d 44 24 1c          	lea    0x1c(%esp),%eax
64ac513e:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5145:	00 
64ac5146:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac514d:	00 
64ac514e:	8b 5c 24 30          	mov    0x30(%esp),%ebx
64ac5152:	89 04 24             	mov    %eax,(%esp)
64ac5155:	89 74 24 0c          	mov    %esi,0xc(%esp)
64ac5159:	e8 f2 f9 ff ff       	call   64ac4b50 <_mstream_read>
64ac515e:	83 f8 04             	cmp    $0x4,%eax
64ac5161:	74 1d                	je     64ac5180 <__decode_lstr+0x50>
64ac5163:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac516a:	00 00 00 
64ac516d:	31 ff                	xor    %edi,%edi
64ac516f:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
64ac5175:	83 c4 20             	add    $0x20,%esp
64ac5178:	89 f8                	mov    %edi,%eax
64ac517a:	5b                   	pop    %ebx
64ac517b:	5e                   	pop    %esi
64ac517c:	5f                   	pop    %edi
64ac517d:	c3                   	ret
64ac517e:	66 90                	xchg   %ax,%ax
64ac5180:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64ac5184:	85 c0                	test   %eax,%eax
64ac5186:	89 03                	mov    %eax,(%ebx)
64ac5188:	74 43                	je     64ac51cd <__decode_lstr+0x9d>
64ac518a:	83 c0 01             	add    $0x1,%eax
64ac518d:	89 04 24             	mov    %eax,(%esp)
64ac5190:	e8 cb 60 00 00       	call   64acb260 <_ruby_xmalloc>
64ac5195:	8b 1b                	mov    (%ebx),%ebx
64ac5197:	89 74 24 0c          	mov    %esi,0xc(%esp)
64ac519b:	89 c7                	mov    %eax,%edi
64ac519d:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac51a4:	00 
64ac51a5:	89 04 24             	mov    %eax,(%esp)
64ac51a8:	83 c3 01             	add    $0x1,%ebx
64ac51ab:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac51af:	e8 9c f9 ff ff       	call   64ac4b50 <_mstream_read>
64ac51b4:	39 c3                	cmp    %eax,%ebx
64ac51b6:	74 bd                	je     64ac5175 <__decode_lstr+0x45>
64ac51b8:	31 ff                	xor    %edi,%edi
64ac51ba:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac51c1:	00 00 00 
64ac51c4:	83 c4 20             	add    $0x20,%esp
64ac51c7:	89 f8                	mov    %edi,%eax
64ac51c9:	5b                   	pop    %ebx
64ac51ca:	5e                   	pop    %esi
64ac51cb:	5f                   	pop    %edi
64ac51cc:	c3                   	ret
64ac51cd:	31 ff                	xor    %edi,%edi
64ac51cf:	eb a4                	jmp    64ac5175 <__decode_lstr+0x45>
64ac51d1:	eb 0d                	jmp    64ac51e0 <__decode_str>
64ac51d3:	90                   	nop
64ac51d4:	90                   	nop
64ac51d5:	90                   	nop
64ac51d6:	90                   	nop
64ac51d7:	90                   	nop
64ac51d8:	90                   	nop
64ac51d9:	90                   	nop
64ac51da:	90                   	nop
64ac51db:	90                   	nop
64ac51dc:	90                   	nop
64ac51dd:	90                   	nop
64ac51de:	90                   	nop
64ac51df:	90                   	nop

64ac51e0 <__decode_str>:
64ac51e0:	57                   	push   %edi
64ac51e1:	56                   	push   %esi
64ac51e2:	53                   	push   %ebx
64ac51e3:	83 ec 20             	sub    $0x20,%esp
64ac51e6:	8b 7c 24 30          	mov    0x30(%esp),%edi
64ac51ea:	8d 44 24 1c          	lea    0x1c(%esp),%eax
64ac51ee:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac51f5:	00 
64ac51f6:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac51fd:	00 
64ac51fe:	89 04 24             	mov    %eax,(%esp)
64ac5201:	89 7c 24 0c          	mov    %edi,0xc(%esp)
64ac5205:	e8 46 f9 ff ff       	call   64ac4b50 <_mstream_read>
64ac520a:	83 f8 04             	cmp    $0x4,%eax
64ac520d:	74 15                	je     64ac5224 <__decode_str+0x44>
64ac520f:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5216:	00 00 00 
64ac5219:	31 f6                	xor    %esi,%esi
64ac521b:	83 c4 20             	add    $0x20,%esp
64ac521e:	89 f0                	mov    %esi,%eax
64ac5220:	5b                   	pop    %ebx
64ac5221:	5e                   	pop    %esi
64ac5222:	5f                   	pop    %edi
64ac5223:	c3                   	ret
64ac5224:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
64ac5228:	85 db                	test   %ebx,%ebx
64ac522a:	74 32                	je     64ac525e <__decode_str+0x7e>
64ac522c:	83 c3 01             	add    $0x1,%ebx
64ac522f:	89 1c 24             	mov    %ebx,(%esp)
64ac5232:	e8 29 60 00 00       	call   64acb260 <_ruby_xmalloc>
64ac5237:	89 7c 24 0c          	mov    %edi,0xc(%esp)
64ac523b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5242:	00 
64ac5243:	89 c6                	mov    %eax,%esi
64ac5245:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac5249:	89 04 24             	mov    %eax,(%esp)
64ac524c:	e8 ff f8 ff ff       	call   64ac4b50 <_mstream_read>
64ac5251:	39 c3                	cmp    %eax,%ebx
64ac5253:	75 ba                	jne    64ac520f <__decode_str+0x2f>
64ac5255:	83 c4 20             	add    $0x20,%esp
64ac5258:	89 f0                	mov    %esi,%eax
64ac525a:	5b                   	pop    %ebx
64ac525b:	5e                   	pop    %esi
64ac525c:	5f                   	pop    %edi
64ac525d:	c3                   	ret
64ac525e:	31 f6                	xor    %esi,%esi
64ac5260:	eb b9                	jmp    64ac521b <__decode_str+0x3b>
64ac5262:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac5269:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac5270 <__decode_lstr_noalloc>:
64ac5270:	53                   	push   %ebx
64ac5271:	83 ec 28             	sub    $0x28,%esp
64ac5274:	8b 5c 24 34          	mov    0x34(%esp),%ebx
64ac5278:	8d 44 24 1c          	lea    0x1c(%esp),%eax
64ac527c:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5283:	00 
64ac5284:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac528b:	00 
64ac528c:	89 04 24             	mov    %eax,(%esp)
64ac528f:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
64ac5293:	e8 b8 f8 ff ff       	call   64ac4b50 <_mstream_read>
64ac5298:	83 f8 04             	cmp    $0x4,%eax
64ac529b:	74 23                	je     64ac52c0 <__decode_lstr_noalloc+0x50>
64ac529d:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac52a1:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac52a8:	00 00 00 
64ac52ab:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
64ac52b1:	31 c0                	xor    %eax,%eax
64ac52b3:	83 c4 28             	add    $0x28,%esp
64ac52b6:	5b                   	pop    %ebx
64ac52b7:	c3                   	ret
64ac52b8:	90                   	nop
64ac52b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac52c0:	8b 54 24 1c          	mov    0x1c(%esp),%edx
64ac52c4:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac52c8:	85 d2                	test   %edx,%edx
64ac52ca:	89 10                	mov    %edx,(%eax)
64ac52cc:	74 24                	je     64ac52f2 <__decode_lstr_noalloc+0x82>
64ac52ce:	8b 43 08             	mov    0x8(%ebx),%eax
64ac52d1:	8d 54 10 01          	lea    0x1(%eax,%edx,1),%edx
64ac52d5:	3b 53 04             	cmp    0x4(%ebx),%edx
64ac52d8:	77 0a                	ja     64ac52e4 <__decode_lstr_noalloc+0x74>
64ac52da:	03 03                	add    (%ebx),%eax
64ac52dc:	89 53 08             	mov    %edx,0x8(%ebx)
64ac52df:	83 c4 28             	add    $0x28,%esp
64ac52e2:	5b                   	pop    %ebx
64ac52e3:	c3                   	ret
64ac52e4:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac52eb:	00 00 00 
64ac52ee:	31 c0                	xor    %eax,%eax
64ac52f0:	eb c1                	jmp    64ac52b3 <__decode_lstr_noalloc+0x43>
64ac52f2:	31 c0                	xor    %eax,%eax
64ac52f4:	eb bd                	jmp    64ac52b3 <__decode_lstr_noalloc+0x43>
64ac52f6:	8d 76 00             	lea    0x0(%esi),%esi
64ac52f9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac5300 <__decode_str_noalloc>:
64ac5300:	53                   	push   %ebx
64ac5301:	83 ec 28             	sub    $0x28,%esp
64ac5304:	8b 5c 24 30          	mov    0x30(%esp),%ebx
64ac5308:	8d 44 24 1c          	lea    0x1c(%esp),%eax
64ac530c:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5313:	00 
64ac5314:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac531b:	00 
64ac531c:	89 04 24             	mov    %eax,(%esp)
64ac531f:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
64ac5323:	e8 28 f8 ff ff       	call   64ac4b50 <_mstream_read>
64ac5328:	83 f8 04             	cmp    $0x4,%eax
64ac532b:	74 13                	je     64ac5340 <__decode_str_noalloc+0x40>
64ac532d:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5334:	00 00 00 
64ac5337:	31 c0                	xor    %eax,%eax
64ac5339:	83 c4 28             	add    $0x28,%esp
64ac533c:	5b                   	pop    %ebx
64ac533d:	c3                   	ret
64ac533e:	66 90                	xchg   %ax,%ax
64ac5340:	8b 54 24 1c          	mov    0x1c(%esp),%edx
64ac5344:	85 d2                	test   %edx,%edx
64ac5346:	74 16                	je     64ac535e <__decode_str_noalloc+0x5e>
64ac5348:	8b 43 08             	mov    0x8(%ebx),%eax
64ac534b:	8d 54 10 01          	lea    0x1(%eax,%edx,1),%edx
64ac534f:	3b 53 04             	cmp    0x4(%ebx),%edx
64ac5352:	77 d9                	ja     64ac532d <__decode_str_noalloc+0x2d>
64ac5354:	03 03                	add    (%ebx),%eax
64ac5356:	89 53 08             	mov    %edx,0x8(%ebx)
64ac5359:	83 c4 28             	add    $0x28,%esp
64ac535c:	5b                   	pop    %ebx
64ac535d:	c3                   	ret
64ac535e:	31 c0                	xor    %eax,%eax
64ac5360:	eb d7                	jmp    64ac5339 <__decode_str_noalloc+0x39>
64ac5362:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac5369:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac5370 <__decode_id>:
64ac5370:	55                   	push   %ebp
64ac5371:	57                   	push   %edi
64ac5372:	56                   	push   %esi
64ac5373:	53                   	push   %ebx
64ac5374:	83 ec 2c             	sub    $0x2c,%esp
64ac5377:	8b 7c 24 40          	mov    0x40(%esp),%edi
64ac537b:	8d 6c 24 1c          	lea    0x1c(%esp),%ebp
64ac537f:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5386:	00 
64ac5387:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac538e:	00 
64ac538f:	89 2c 24             	mov    %ebp,(%esp)
64ac5392:	89 7c 24 0c          	mov    %edi,0xc(%esp)
64ac5396:	e8 b5 f7 ff ff       	call   64ac4b50 <_mstream_read>
64ac539b:	83 f8 04             	cmp    $0x4,%eax
64ac539e:	74 41                	je     64ac53e1 <__decode_id+0x71>
64ac53a0:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac53a7:	00 00 00 
64ac53aa:	89 7c 24 0c          	mov    %edi,0xc(%esp)
64ac53ae:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac53b5:	00 
64ac53b6:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac53bd:	00 
64ac53be:	89 2c 24             	mov    %ebp,(%esp)
64ac53c1:	e8 8a f7 ff ff       	call   64ac4b50 <_mstream_read>
64ac53c6:	83 f8 04             	cmp    $0x4,%eax
64ac53c9:	74 79                	je     64ac5444 <__decode_id+0xd4>
64ac53cb:	31 db                	xor    %ebx,%ebx
64ac53cd:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac53d4:	00 00 00 
64ac53d7:	83 c4 2c             	add    $0x2c,%esp
64ac53da:	89 d8                	mov    %ebx,%eax
64ac53dc:	5b                   	pop    %ebx
64ac53dd:	5e                   	pop    %esi
64ac53de:	5f                   	pop    %edi
64ac53df:	5d                   	pop    %ebp
64ac53e0:	c3                   	ret
64ac53e1:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
64ac53e5:	85 db                	test   %ebx,%ebx
64ac53e7:	74 c1                	je     64ac53aa <__decode_id+0x3a>
64ac53e9:	83 c3 01             	add    $0x1,%ebx
64ac53ec:	89 1c 24             	mov    %ebx,(%esp)
64ac53ef:	e8 6c 5e 00 00       	call   64acb260 <_ruby_xmalloc>
64ac53f4:	89 7c 24 0c          	mov    %edi,0xc(%esp)
64ac53f8:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac53ff:	00 
64ac5400:	89 c6                	mov    %eax,%esi
64ac5402:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac5406:	89 04 24             	mov    %eax,(%esp)
64ac5409:	e8 42 f7 ff ff       	call   64ac4b50 <_mstream_read>
64ac540e:	39 c3                	cmp    %eax,%ebx
64ac5410:	75 8e                	jne    64ac53a0 <__decode_id+0x30>
64ac5412:	89 34 24             	mov    %esi,(%esp)
64ac5415:	e8 de 6f 00 00       	call   64acc3f8 <_strlen>
64ac541a:	8b 15 20 30 ad 64    	mov    0x64ad3020,%edx
64ac5420:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac5424:	89 34 24             	mov    %esi,(%esp)
64ac5427:	89 54 24 08          	mov    %edx,0x8(%esp)
64ac542b:	e8 08 5f 00 00       	call   64acb338 <_rb_intern3>
64ac5430:	89 34 24             	mov    %esi,(%esp)
64ac5433:	89 c3                	mov    %eax,%ebx
64ac5435:	e8 2e 5e 00 00       	call   64acb268 <_ruby_xfree>
64ac543a:	83 c4 2c             	add    $0x2c,%esp
64ac543d:	89 d8                	mov    %ebx,%eax
64ac543f:	5b                   	pop    %ebx
64ac5440:	5e                   	pop    %esi
64ac5441:	5f                   	pop    %edi
64ac5442:	5d                   	pop    %ebp
64ac5443:	c3                   	ret
64ac5444:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
64ac5448:	eb f0                	jmp    64ac543a <__decode_id+0xca>
64ac544a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

64ac5450 <__decode_value>:
64ac5450:	55                   	push   %ebp
64ac5451:	57                   	push   %edi
64ac5452:	56                   	push   %esi
64ac5453:	53                   	push   %ebx
64ac5454:	83 ec 4c             	sub    $0x4c,%esp
64ac5457:	8b 6c 24 64          	mov    0x64(%esp),%ebp
64ac545b:	8d 5c 24 3c          	lea    0x3c(%esp),%ebx
64ac545f:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5466:	00 
64ac5467:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac546e:	00 
64ac546f:	89 1c 24             	mov    %ebx,(%esp)
64ac5472:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5476:	e8 d5 f6 ff ff       	call   64ac4b50 <_mstream_read>
64ac547b:	83 f8 04             	cmp    $0x4,%eax
64ac547e:	74 20                	je     64ac54a0 <__decode_value+0x50>
64ac5480:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5487:	00 00 00 
64ac548a:	be 04 00 00 00       	mov    $0x4,%esi
64ac548f:	83 c4 4c             	add    $0x4c,%esp
64ac5492:	89 f0                	mov    %esi,%eax
64ac5494:	5b                   	pop    %ebx
64ac5495:	5e                   	pop    %esi
64ac5496:	5f                   	pop    %edi
64ac5497:	5d                   	pop    %ebp
64ac5498:	c3                   	ret
64ac5499:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac54a0:	8b 44 24 3c          	mov    0x3c(%esp),%eax
64ac54a4:	83 f8 1b             	cmp    $0x1b,%eax
64ac54a7:	0f 87 6c 0d 00 00    	ja     64ac6219 <__fu16__rb_cObject+0x7cf>
64ac54ad:	ff 24 85 0c f2 ac 64 	jmp    *0x64acf20c(,%eax,4)
64ac54b4:	be 06 00 00 00       	mov    $0x6,%esi
64ac54b9:	eb d4                	jmp    64ac548f <__decode_value+0x3f>
64ac54bb:	90                   	nop
64ac54bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac54c0:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac54c4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac54cb:	00 
64ac54cc:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac54d3:	00 
64ac54d4:	89 1c 24             	mov    %ebx,(%esp)
64ac54d7:	e8 74 f6 ff ff       	call   64ac4b50 <_mstream_read>
64ac54dc:	83 f8 04             	cmp    $0x4,%eax
64ac54df:	0f 84 ab 09 00 00    	je     64ac5e90 <__fu16__rb_cObject+0x446>
64ac54e5:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac54ec:	00 00 00 
64ac54ef:	31 f6                	xor    %esi,%esi
64ac54f1:	eb 9c                	jmp    64ac548f <__decode_value+0x3f>
64ac54f3:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac54f7:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac54fe:	00 
64ac54ff:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac5506:	00 
64ac5507:	89 1c 24             	mov    %ebx,(%esp)
64ac550a:	e8 41 f6 ff ff       	call   64ac4b50 <_mstream_read>
64ac550f:	83 f8 04             	cmp    $0x4,%eax
64ac5512:	0f 84 c8 08 00 00    	je     64ac5de0 <__fu16__rb_cObject+0x396>
64ac5518:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac551f:	00 00 00 
64ac5522:	a1 08 32 ad 64       	mov    0x64ad3208,%eax
64ac5527:	85 c0                	test   %eax,%eax
64ac5529:	75 19                	jne    64ac5544 <__decode_value+0xf4>
64ac552b:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac5532:	00 
64ac5533:	c7 04 24 00 f2 ac 64 	movl   $0x64acf200,(%esp)
64ac553a:	e8 01 5e 00 00       	call   64acb340 <_rb_intern2>
64ac553f:	a3 08 32 ad 64       	mov    %eax,0x64ad3208
64ac5544:	89 04 24             	mov    %eax,(%esp)
64ac5547:	e8 0c 5e 00 00       	call   64acb358 <_rb_id2sym>
64ac554c:	89 c6                	mov    %eax,%esi
64ac554e:	e9 3c ff ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5553:	be 02 00 00 00       	mov    $0x2,%esi
64ac5558:	e9 32 ff ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac555d:	8d 76 00             	lea    0x0(%esi),%esi
64ac5560:	8b 44 24 60          	mov    0x60(%esp),%eax
64ac5564:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac5568:	89 04 24             	mov    %eax,(%esp)
64ac556b:	e8 e0 fe ff ff       	call   64ac5450 <__decode_value>
64ac5570:	89 c3                	mov    %eax,%ebx
64ac5572:	8b 44 24 60          	mov    0x60(%esp),%eax
64ac5576:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac557a:	89 04 24             	mov    %eax,(%esp)
64ac557d:	e8 ce fe ff ff       	call   64ac5450 <__decode_value>
64ac5582:	89 1c 24             	mov    %ebx,(%esp)
64ac5585:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac5589:	89 c7                	mov    %eax,%edi
64ac558b:	e8 58 5d 00 00       	call   64acb2e8 <_rb_rational_new>
64ac5590:	f6 c3 03             	test   $0x3,%bl
64ac5593:	89 c6                	mov    %eax,%esi
64ac5595:	74 70                	je     64ac5607 <__decode_value+0x1b7>
64ac5597:	f7 c7 03 00 00 00    	test   $0x3,%edi
64ac559d:	0f 85 ec fe ff ff    	jne    64ac548f <__decode_value+0x3f>
64ac55a3:	f7 c7 fb ff ff ff    	test   $0xfffffffb,%edi
64ac55a9:	0f 84 e0 fe ff ff    	je     64ac548f <__decode_value+0x3f>
64ac55af:	8b 44 24 60          	mov    0x60(%esp),%eax
64ac55b3:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac55b7:	8b 00                	mov    (%eax),%eax
64ac55b9:	89 04 24             	mov    %eax,(%esp)
64ac55bc:	e8 97 5e 00 00       	call   64acb458 <_rb_ast_add_mark_object>
64ac55c1:	e9 c9 fe ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac55c6:	8d 76 00             	lea    0x0(%esi),%esi
64ac55c9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac55d0:	8b 44 24 60          	mov    0x60(%esp),%eax
64ac55d4:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac55d8:	89 04 24             	mov    %eax,(%esp)
64ac55db:	e8 70 fe ff ff       	call   64ac5450 <__decode_value>
64ac55e0:	89 c3                	mov    %eax,%ebx
64ac55e2:	8b 44 24 60          	mov    0x60(%esp),%eax
64ac55e6:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac55ea:	89 04 24             	mov    %eax,(%esp)
64ac55ed:	e8 5e fe ff ff       	call   64ac5450 <__decode_value>
64ac55f2:	89 1c 24             	mov    %ebx,(%esp)
64ac55f5:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac55f9:	89 c7                	mov    %eax,%edi
64ac55fb:	e8 30 5e 00 00       	call   64acb430 <_rb_complex_new>
64ac5600:	f6 c3 03             	test   $0x3,%bl
64ac5603:	89 c6                	mov    %eax,%esi
64ac5605:	75 90                	jne    64ac5597 <__decode_value+0x147>
64ac5607:	f7 c3 fb ff ff ff    	test   $0xfffffffb,%ebx
64ac560d:	74 88                	je     64ac5597 <__decode_value+0x147>
64ac560f:	8b 44 24 60          	mov    0x60(%esp),%eax
64ac5613:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac5617:	8b 00                	mov    (%eax),%eax
64ac5619:	89 04 24             	mov    %eax,(%esp)
64ac561c:	e8 37 5e 00 00       	call   64acb458 <_rb_ast_add_mark_object>
64ac5621:	e9 71 ff ff ff       	jmp    64ac5597 <__decode_value+0x147>
64ac5626:	8d 76 00             	lea    0x0(%esi),%esi
64ac5629:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac5630:	e8 db 5c 00 00       	call   64acb310 <_rb_newobj>
64ac5635:	89 c6                	mov    %eax,%esi
64ac5637:	a1                   	.byte 0xa1

64ac5638 <__fu19__rb_cInteger>:
64ac5638:	4c                   	dec    %esp
64ac5639:	54                   	push   %esp
64ac563a:	ad                   	lods   %ds:(%esi),%eax
64ac563b:	64 c7 44 24 08 0a 00 	movl   $0xa,%fs:0x8(%esp)
64ac5642:	00 00 
64ac5644:	89 34 24             	mov    %esi,(%esp)
64ac5647:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac564b:	e8 a8 5c 00 00       	call   64acb2f8 <_rb_obj_setup>
64ac5650:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5654:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac565b:	00 
64ac565c:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
64ac5663:	00 
64ac5664:	89 1c 24             	mov    %ebx,(%esp)
64ac5667:	c6 44 24 3c 00       	movb   $0x0,0x3c(%esp)
64ac566c:	e8 df f4 ff ff       	call   64ac4b50 <_mstream_read>
64ac5671:	83 f8 01             	cmp    $0x1,%eax
64ac5674:	74 0a                	je     64ac5680 <__fu19__rb_cInteger+0x48>
64ac5676:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac567d:	00 00 00 
64ac5680:	80 7c 24 3c 00       	cmpb   $0x0,0x3c(%esp)
64ac5685:	8b 06                	mov    (%esi),%eax
64ac5687:	0f 85 b3 06 00 00    	jne    64ac5d40 <__fu16__rb_cObject+0x2f6>
64ac568d:	80 e4 df             	and    $0xdf,%ah
64ac5690:	89 06                	mov    %eax,(%esi)
64ac5692:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5696:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac569d:	00 
64ac569e:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac56a5:	00 
64ac56a6:	89 1c 24             	mov    %ebx,(%esp)
64ac56a9:	e8 a2 f4 ff ff       	call   64ac4b50 <_mstream_read>
64ac56ae:	83 f8 04             	cmp    $0x4,%eax
64ac56b1:	0f 84 59 09 00 00    	je     64ac6010 <__fu16__rb_cObject+0x5c6>
64ac56b7:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac56be:	00 00 00 
64ac56c1:	31 d2                	xor    %edx,%edx
64ac56c3:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
64ac56ca:	00 
64ac56cb:	8b 06                	mov    (%esi),%eax
64ac56cd:	25 ff 7f fc ff       	and    $0xfffc7fff,%eax
64ac56d2:	80 cc 40             	or     $0x40,%ah
64ac56d5:	09 d0                	or     %edx,%eax
64ac56d7:	8b 54 24 14          	mov    0x14(%esp),%edx
64ac56db:	89 06                	mov    %eax,(%esi)
64ac56dd:	8d 46 08             	lea    0x8(%esi),%eax
64ac56e0:	85 d2                	test   %edx,%edx
64ac56e2:	89 44 24 18          	mov    %eax,0x18(%esp)
64ac56e6:	0f 84 a3 fd ff ff    	je     64ac548f <__decode_value+0x3f>
64ac56ec:	31 ff                	xor    %edi,%edi
64ac56ee:	66 90                	xchg   %ax,%ax
64ac56f0:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac56f4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac56fb:	00 
64ac56fc:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac5703:	00 
64ac5704:	89 1c 24             	mov    %ebx,(%esp)
64ac5707:	e8 44 f4 ff ff       	call   64ac4b50 <_mstream_read>
64ac570c:	83 f8 04             	cmp    $0x4,%eax
64ac570f:	0f 84 0b 08 00 00    	je     64ac5f20 <__fu16__rb_cObject+0x4d6>
64ac5715:	8b 44 24 18          	mov    0x18(%esp),%eax
64ac5719:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5720:	00 00 00 
64ac5723:	c7 04 b8 00 00 00 00 	movl   $0x0,(%eax,%edi,4)
64ac572a:	83 c7 01             	add    $0x1,%edi
64ac572d:	39 7c 24 14          	cmp    %edi,0x14(%esp)
64ac5731:	75 bd                	jne    64ac56f0 <__fu19__rb_cInteger+0xb8>
64ac5733:	e9 57 fd ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5738:	90                   	nop
64ac5739:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac5740:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5744:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac574b:	00 
64ac574c:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac5753:	00 
64ac5754:	89 1c 24             	mov    %ebx,(%esp)
64ac5757:	e8 f4 f3 ff ff       	call   64ac4b50 <_mstream_read>
64ac575c:	83 f8 04             	cmp    $0x4,%eax
64ac575f:	74 0a                	je     64ac576b <__fu19__rb_cInteger+0x133>
64ac5761:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5768:	00 00 00 
64ac576b:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac576f:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5776:	00 
64ac5777:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac577e:	00 
64ac577f:	89 1c 24             	mov    %ebx,(%esp)
64ac5782:	e8 c9 f3 ff ff       	call   64ac4b50 <_mstream_read>
64ac5787:	83 f8 04             	cmp    $0x4,%eax
64ac578a:	0f 84 c0 06 00 00    	je     64ac5e50 <__fu16__rb_cObject+0x406>
64ac5790:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5797:	00 00 00 
64ac579a:	c7 44 24 18 00 00 00 	movl   $0x0,0x18(%esp)
64ac57a1:	00 
64ac57a2:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac57a6:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac57ad:	00 
64ac57ae:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac57b5:	00 
64ac57b6:	89 1c 24             	mov    %ebx,(%esp)
64ac57b9:	e8 92 f3 ff ff       	call   64ac4b50 <_mstream_read>
64ac57be:	83 f8 04             	cmp    $0x4,%eax
64ac57c1:	0f 84 89 08 00 00    	je     64ac6050 <__fu16__rb_cObject+0x606>
64ac57c7:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac57ce:	00 00 00 
64ac57d1:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
64ac57d8:	00 
64ac57d9:	8b 44 24 18          	mov    0x18(%esp),%eax
64ac57dd:	89 04 24             	mov    %eax,(%esp)
64ac57e0:	e8 63 5b 00 00       	call   64acb348 <_rb_intern>
64ac57e5:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac57e9:	89 c6                	mov    %eax,%esi
64ac57eb:	a1                   	.byte 0xa1

64ac57ec <__fu11__rb_cObject>:
64ac57ec:	50                   	push   %eax
64ac57ed:	54                   	push   %esp
64ac57ee:	ad                   	lods   %ds:(%esi),%eax
64ac57ef:	64 89 04 24          	mov    %eax,%fs:(%esp)
64ac57f3:	e8 30 5c 00 00       	call   64acb428 <_rb_const_defined>
64ac57f8:	85 c0                	test   %eax,%eax
64ac57fa:	0f 84 40 07 00 00    	je     64ac5f40 <__fu16__rb_cObject+0x4f6>
64ac5800:	a1                   	.byte 0xa1

64ac5801 <__fu12__rb_cObject>:
64ac5801:	50                   	push   %eax
64ac5802:	54                   	push   %esp
64ac5803:	ad                   	lods   %ds:(%esi),%eax
64ac5804:	64 89 74 24 04       	mov    %esi,%fs:0x4(%esp)
64ac5809:	89 04 24             	mov    %eax,(%esp)
64ac580c:	e8 0f 5c 00 00       	call   64acb420 <_rb_const_get>
64ac5811:	a8 03                	test   $0x3,%al
64ac5813:	0f 84 c7 08 00 00    	je     64ac60e0 <__fu16__rb_cObject+0x696>
64ac5819:	89 c2                	mov    %eax,%edx
64ac581b:	83 e2 fb             	and    $0xfffffffb,%edx
64ac581e:	83 fa 02             	cmp    $0x2,%edx
64ac5821:	0f 84 c4 08 00 00    	je     64ac60eb <__fu16__rb_cObject+0x6a1>
64ac5827:	a8 01                	test   $0x1,%al
64ac5829:	0f 85 bc 08 00 00    	jne    64ac60eb <__fu16__rb_cObject+0x6a1>
64ac582f:	3c 0e                	cmp    $0xe,%al
64ac5831:	0f 84 b4 08 00 00    	je     64ac60eb <__fu16__rb_cObject+0x6a1>
64ac5837:	89 f6                	mov    %esi,%esi
64ac5839:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac5840:	8b 10                	mov    (%eax),%edx
64ac5842:	83 e2 1f             	and    $0x1f,%edx
64ac5845:	83 fa 02             	cmp    $0x2,%edx
64ac5848:	0f 85 9d 08 00 00    	jne    64ac60eb <__fu16__rb_cObject+0x6a1>
64ac584e:	89 04 24             	mov    %eax,(%esp)
64ac5851:	e8 6a 5a 00 00       	call   64acb2c0 <_rb_struct_alloc_noinit>
64ac5856:	89 c6                	mov    %eax,%esi
64ac5858:	89 04 24             	mov    %eax,(%esp)
64ac585b:	e8 20 5b 00 00       	call   64acb380 <_rb_gc_writebarrier_unprotect>
64ac5860:	f7 06 00 60 00 00    	testl  $0x6000,(%esi)
64ac5866:	8d 7e 08             	lea    0x8(%esi),%edi
64ac5869:	75 03                	jne    64ac586e <__fu12__rb_cObject+0x6d>
64ac586b:	8b 7e 0c             	mov    0xc(%esi),%edi
64ac586e:	8b 44 24 14          	mov    0x14(%esp),%eax
64ac5872:	85 c0                	test   %eax,%eax
64ac5874:	0f 84 cb 06 00 00    	je     64ac5f45 <__fu16__rb_cObject+0x4fb>
64ac587a:	89 74 24 20          	mov    %esi,0x20(%esp)
64ac587e:	31 db                	xor    %ebx,%ebx
64ac5880:	8b 74 24 60          	mov    0x60(%esp),%esi
64ac5884:	eb 17                	jmp    64ac589d <__fu12__rb_cObject+0x9c>
64ac5886:	8d 76 00             	lea    0x0(%esi),%esi
64ac5889:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac5890:	83 c3 01             	add    $0x1,%ebx
64ac5893:	3b 5c 24 14          	cmp    0x14(%esp),%ebx
64ac5897:	0f 84 c3 06 00 00    	je     64ac5f60 <__fu16__rb_cObject+0x516>
64ac589d:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac58a1:	89 34 24             	mov    %esi,(%esp)
64ac58a4:	e8 a7 fb ff ff       	call   64ac5450 <__decode_value>
64ac58a9:	a8 03                	test   $0x3,%al
64ac58ab:	89 04 9f             	mov    %eax,(%edi,%ebx,4)
64ac58ae:	75 e0                	jne    64ac5890 <__fu12__rb_cObject+0x8f>
64ac58b0:	a9 fb ff ff ff       	test   $0xfffffffb,%eax
64ac58b5:	74 d9                	je     64ac5890 <__fu12__rb_cObject+0x8f>
64ac58b7:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac58bb:	8b 06                	mov    (%esi),%eax
64ac58bd:	89 04 24             	mov    %eax,(%esp)
64ac58c0:	e8 93 5b 00 00       	call   64acb458 <_rb_ast_add_mark_object>
64ac58c5:	eb c9                	jmp    64ac5890 <__fu12__rb_cObject+0x8f>
64ac58c7:	89 f6                	mov    %esi,%esi
64ac58c9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac58d0:	e8 8b 5a 00 00       	call   64acb360 <_rb_hash_new>
64ac58d5:	89 c6                	mov    %eax,%esi
64ac58d7:	e9 b3 fb ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac58dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac58e0:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac58e4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac58eb:	00 
64ac58ec:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac58f3:	00 
64ac58f4:	89 1c 24             	mov    %ebx,(%esp)
64ac58f7:	e8 54 f2 ff ff       	call   64ac4b50 <_mstream_read>
64ac58fc:	83 f8 04             	cmp    $0x4,%eax
64ac58ff:	0f 84 cb 05 00 00    	je     64ac5ed0 <__fu16__rb_cObject+0x486>
64ac5905:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac590c:	00 00 00 
64ac590f:	31 ff                	xor    %edi,%edi
64ac5911:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5915:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac591c:	00 
64ac591d:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac5924:	00 
64ac5925:	89 1c 24             	mov    %ebx,(%esp)
64ac5928:	e8 23 f2 ff ff       	call   64ac4b50 <_mstream_read>
64ac592d:	83 f8 04             	cmp    $0x4,%eax
64ac5930:	0f 84 7a 06 00 00    	je     64ac5fb0 <__fu16__rb_cObject+0x566>
64ac5936:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac593d:	00 00 00 
64ac5940:	31 db                	xor    %ebx,%ebx
64ac5942:	89 1c 24             	mov    %ebx,(%esp)
64ac5945:	e8 fe 59 00 00       	call   64acb348 <_rb_intern>
64ac594a:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac594e:	89 c6                	mov    %eax,%esi
64ac5950:	a1                   	.byte 0xa1

64ac5951 <__fu13__rb_cObject>:
64ac5951:	50                   	push   %eax
64ac5952:	54                   	push   %esp
64ac5953:	ad                   	lods   %ds:(%esi),%eax
64ac5954:	64 89 04 24          	mov    %eax,%fs:(%esp)
64ac5958:	e8 cb 5a 00 00       	call   64acb428 <_rb_const_defined>
64ac595d:	85 c0                	test   %eax,%eax
64ac595f:	0f 84 3b 06 00 00    	je     64ac5fa0 <__fu16__rb_cObject+0x556>
64ac5965:	a1                   	.byte 0xa1

64ac5966 <__fu14__rb_cObject>:
64ac5966:	50                   	push   %eax
64ac5967:	54                   	push   %esp
64ac5968:	ad                   	lods   %ds:(%esi),%eax
64ac5969:	64 89 74 24 04       	mov    %esi,%fs:0x4(%esp)
64ac596e:	89 04 24             	mov    %eax,(%esp)
64ac5971:	e8 aa 5a 00 00       	call   64acb420 <_rb_const_get>
64ac5976:	a8 03                	test   $0x3,%al
64ac5978:	89 c6                	mov    %eax,%esi
64ac597a:	0f 84 40 07 00 00    	je     64ac60c0 <__fu16__rb_cObject+0x676>
64ac5980:	83 e0 fb             	and    $0xfffffffb,%eax
64ac5983:	83 f8 02             	cmp    $0x2,%eax
64ac5986:	0f 84 3f 07 00 00    	je     64ac60cb <__fu16__rb_cObject+0x681>
64ac598c:	f7 c6 01 00 00 00    	test   $0x1,%esi
64ac5992:	0f 85 33 07 00 00    	jne    64ac60cb <__fu16__rb_cObject+0x681>
64ac5998:	89 f0                	mov    %esi,%eax
64ac599a:	3c 0e                	cmp    $0xe,%al
64ac599c:	0f 84 29 07 00 00    	je     64ac60cb <__fu16__rb_cObject+0x681>
64ac59a2:	8b 06                	mov    (%esi),%eax
64ac59a4:	83 e0 1f             	and    $0x1f,%eax
64ac59a7:	83 f8 02             	cmp    $0x2,%eax
64ac59aa:	0f 85 1b 07 00 00    	jne    64ac60cb <__fu16__rb_cObject+0x681>
64ac59b0:	89 3e                	mov    %edi,(%esi)
64ac59b2:	89 1c 24             	mov    %ebx,(%esp)
64ac59b5:	e8 ae 58 00 00       	call   64acb268 <_ruby_xfree>
64ac59ba:	e9 d0 fa ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac59bf:	90                   	nop
64ac59c0:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac59c4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac59cb:	00 
64ac59cc:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac59d3:	00 
64ac59d4:	89 1c 24             	mov    %ebx,(%esp)
64ac59d7:	e8 74 f1 ff ff       	call   64ac4b50 <_mstream_read>
64ac59dc:	83 f8 04             	cmp    $0x4,%eax
64ac59df:	74 0a                	je     64ac59eb <__fu14__rb_cObject+0x85>
64ac59e1:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac59e8:	00 00 00 
64ac59eb:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac59ef:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac59f6:	00 
64ac59f7:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac59fe:	00 
64ac59ff:	89 1c 24             	mov    %ebx,(%esp)
64ac5a02:	e8 49 f1 ff ff       	call   64ac4b50 <_mstream_read>
64ac5a07:	83 f8 04             	cmp    $0x4,%eax
64ac5a0a:	0f 84 d0 04 00 00    	je     64ac5ee0 <__fu16__rb_cObject+0x496>
64ac5a10:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5a17:	00 00 00 
64ac5a1a:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
64ac5a21:	00 
64ac5a22:	8b 44 24 20          	mov    0x20(%esp),%eax
64ac5a26:	89 04 24             	mov    %eax,(%esp)
64ac5a29:	e8 1a 59 00 00       	call   64acb348 <_rb_intern>
64ac5a2e:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac5a32:	89 c6                	mov    %eax,%esi
64ac5a34:	a1                   	.byte 0xa1

64ac5a35 <__fu15__rb_cObject>:
64ac5a35:	50                   	push   %eax
64ac5a36:	54                   	push   %esp
64ac5a37:	ad                   	lods   %ds:(%esi),%eax
64ac5a38:	64 89 04 24          	mov    %eax,%fs:(%esp)
64ac5a3c:	e8 e7 59 00 00       	call   64acb428 <_rb_const_defined>
64ac5a41:	85 c0                	test   %eax,%eax
64ac5a43:	0f 84 47 05 00 00    	je     64ac5f90 <__fu16__rb_cObject+0x546>
64ac5a49:	a1                   	.byte 0xa1

64ac5a4a <__fu16__rb_cObject>:
64ac5a4a:	50                   	push   %eax
64ac5a4b:	54                   	push   %esp
64ac5a4c:	ad                   	lods   %ds:(%esi),%eax
64ac5a4d:	64 89 74 24 04       	mov    %esi,%fs:0x4(%esp)
64ac5a52:	89 04 24             	mov    %eax,(%esp)
64ac5a55:	e8 c6 59 00 00       	call   64acb420 <_rb_const_get>
64ac5a5a:	a8 03                	test   $0x3,%al
64ac5a5c:	0f 84 9e 06 00 00    	je     64ac6100 <__fu16__rb_cObject+0x6b6>
64ac5a62:	89 c2                	mov    %eax,%edx
64ac5a64:	83 e2 fb             	and    $0xfffffffb,%edx
64ac5a67:	83 fa 02             	cmp    $0x2,%edx
64ac5a6a:	0f 84 9b 06 00 00    	je     64ac610b <__fu16__rb_cObject+0x6c1>
64ac5a70:	a8 01                	test   $0x1,%al
64ac5a72:	0f 85 93 06 00 00    	jne    64ac610b <__fu16__rb_cObject+0x6c1>
64ac5a78:	3c 0e                	cmp    $0xe,%al
64ac5a7a:	0f 84 8b 06 00 00    	je     64ac610b <__fu16__rb_cObject+0x6c1>
64ac5a80:	8b 10                	mov    (%eax),%edx
64ac5a82:	83 e2 1f             	and    $0x1f,%edx
64ac5a85:	83 fa 02             	cmp    $0x2,%edx
64ac5a88:	0f 85 7d 06 00 00    	jne    64ac610b <__fu16__rb_cObject+0x6c1>
64ac5a8e:	89 04 24             	mov    %eax,(%esp)
64ac5a91:	e8 6a 58 00 00       	call   64acb300 <_rb_obj_alloc>
64ac5a96:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5a9a:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5aa1:	00 
64ac5aa2:	89 c6                	mov    %eax,%esi
64ac5aa4:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac5aab:	00 
64ac5aac:	89 1c 24             	mov    %ebx,(%esp)
64ac5aaf:	e8 9c f0 ff ff       	call   64ac4b50 <_mstream_read>
64ac5ab4:	83 f8 04             	cmp    $0x4,%eax
64ac5ab7:	0f 84 83 06 00 00    	je     64ac6140 <__fu16__rb_cObject+0x6f6>
64ac5abd:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5ac4:	00 00 00 
64ac5ac7:	8b 44 24 20          	mov    0x20(%esp),%eax
64ac5acb:	89 04 24             	mov    %eax,(%esp)
64ac5ace:	e8 95 57 00 00       	call   64acb268 <_ruby_xfree>
64ac5ad3:	e9 b7 f9 ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5ad8:	90                   	nop
64ac5ad9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac5ae0:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5ae4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5aeb:	00 
64ac5aec:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac5af3:	00 
64ac5af4:	89 1c 24             	mov    %ebx,(%esp)
64ac5af7:	e8 54 f0 ff ff       	call   64ac4b50 <_mstream_read>
64ac5afc:	83 f8 04             	cmp    $0x4,%eax
64ac5aff:	0f 84 5b 02 00 00    	je     64ac5d60 <__fu16__rb_cObject+0x316>
64ac5b05:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5b0c:	00 00 00 
64ac5b0f:	31 db                	xor    %ebx,%ebx
64ac5b11:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
64ac5b18:	00 
64ac5b19:	a1 20 30 ad 64       	mov    0x64ad3020,%eax
64ac5b1e:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac5b22:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac5b26:	8b 44 24 14          	mov    0x14(%esp),%eax
64ac5b2a:	89 04 24             	mov    %eax,(%esp)
64ac5b2d:	e8 96 58 00 00       	call   64acb3c8 <_rb_enc_str_new>
64ac5b32:	89 c6                	mov    %eax,%esi
64ac5b34:	e9 56 f9 ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5b39:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac5b40:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5b44:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5b4b:	00 
64ac5b4c:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac5b53:	00 
64ac5b54:	89 1c 24             	mov    %ebx,(%esp)
64ac5b57:	e8 f4 ef ff ff       	call   64ac4b50 <_mstream_read>
64ac5b5c:	83 f8 04             	cmp    $0x4,%eax
64ac5b5f:	0f 84 4b 03 00 00    	je     64ac5eb0 <__fu16__rb_cObject+0x466>
64ac5b65:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5b6c:	00 00 00 
64ac5b6f:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
64ac5b76:	00 
64ac5b77:	c7 44 24 18 00 00 00 	movl   $0x0,0x18(%esp)
64ac5b7e:	00 
64ac5b7f:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5b83:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5b8a:	00 
64ac5b8b:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac5b92:	00 
64ac5b93:	89 1c 24             	mov    %ebx,(%esp)
64ac5b96:	e8 b5 ef ff ff       	call   64ac4b50 <_mstream_read>
64ac5b9b:	83 f8 04             	cmp    $0x4,%eax
64ac5b9e:	0f 84 cc 04 00 00    	je     64ac6070 <__fu16__rb_cObject+0x626>
64ac5ba4:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5bab:	00 00 00 
64ac5bae:	31 ff                	xor    %edi,%edi
64ac5bb0:	31 f6                	xor    %esi,%esi
64ac5bb2:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5bb6:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5bbd:	00 
64ac5bbe:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac5bc5:	00 
64ac5bc6:	89 1c 24             	mov    %ebx,(%esp)
64ac5bc9:	e8 82 ef ff ff       	call   64ac4b50 <_mstream_read>
64ac5bce:	83 f8 04             	cmp    $0x4,%eax
64ac5bd1:	0f 84 89 04 00 00    	je     64ac6060 <__fu16__rb_cObject+0x616>
64ac5bd7:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5bde:	00 00 00 
64ac5be1:	31 c0                	xor    %eax,%eax
64ac5be3:	8b 4c 24 14          	mov    0x14(%esp),%ecx
64ac5be7:	85 c9                	test   %ecx,%ecx
64ac5be9:	0f 84 81 03 00 00    	je     64ac5f70 <__fu16__rb_cObject+0x526>
64ac5bef:	83 c8 20             	or     $0x20,%eax
64ac5bf2:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac5bf6:	a1 20 30 ad 64       	mov    0x64ad3020,%eax
64ac5bfb:	89 34 24             	mov    %esi,(%esp)
64ac5bfe:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac5c02:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac5c06:	e8 c5 57 00 00       	call   64acb3d0 <_rb_enc_reg_new>
64ac5c0b:	89 c6                	mov    %eax,%esi
64ac5c0d:	e9 7d f8 ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5c12:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5c16:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5c1d:	00 
64ac5c1e:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
64ac5c25:	00 
64ac5c26:	89 1c 24             	mov    %ebx,(%esp)
64ac5c29:	c6 44 24 3c 00       	movb   $0x0,0x3c(%esp)
64ac5c2e:	e8 1d ef ff ff       	call   64ac4b50 <_mstream_read>
64ac5c33:	83 f8 01             	cmp    $0x1,%eax
64ac5c36:	74 0a                	je     64ac5c42 <__fu16__rb_cObject+0x1f8>
64ac5c38:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5c3f:	00 00 00 
64ac5c42:	0f b6 44 24 3c       	movzbl 0x3c(%esp),%eax
64ac5c47:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5c4b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5c52:	00 
64ac5c53:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac5c5a:	00 
64ac5c5b:	89 1c 24             	mov    %ebx,(%esp)
64ac5c5e:	88 44 24 14          	mov    %al,0x14(%esp)
64ac5c62:	e8 e9 ee ff ff       	call   64ac4b50 <_mstream_read>
64ac5c67:	83 f8 04             	cmp    $0x4,%eax
64ac5c6a:	0f 84 30 02 00 00    	je     64ac5ea0 <__fu16__rb_cObject+0x456>
64ac5c70:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5c77:	00 00 00 
64ac5c7a:	31 ff                	xor    %edi,%edi
64ac5c7c:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5c80:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5c87:	00 
64ac5c88:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac5c8f:	00 
64ac5c90:	89 1c 24             	mov    %ebx,(%esp)
64ac5c93:	e8 b8 ee ff ff       	call   64ac4b50 <_mstream_read>
64ac5c98:	83 f8 04             	cmp    $0x4,%eax
64ac5c9b:	0f 84 9f 03 00 00    	je     64ac6040 <__fu16__rb_cObject+0x5f6>
64ac5ca1:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5ca8:	00 00 00 
64ac5cab:	31 f6                	xor    %esi,%esi
64ac5cad:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5cb1:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5cb8:	00 
64ac5cb9:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac5cc0:	00 
64ac5cc1:	89 1c 24             	mov    %ebx,(%esp)
64ac5cc4:	e8 87 ee ff ff       	call   64ac4b50 <_mstream_read>
64ac5cc9:	83 f8 04             	cmp    $0x4,%eax
64ac5ccc:	0f 84 1e 03 00 00    	je     64ac5ff0 <__fu16__rb_cObject+0x5a6>
64ac5cd2:	d9 ee                	fldz
64ac5cd4:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac5cdb:	00 00 00 
64ac5cde:	89 74 24 18          	mov    %esi,0x18(%esp)
64ac5ce2:	c7 44 24 1c 00 00 00 	movl   $0x0,0x1c(%esp)
64ac5ce9:	00 
64ac5cea:	df 6c 24 18          	fildll 0x18(%esp)
64ac5cee:	89 7c 24 08          	mov    %edi,0x8(%esp)
64ac5cf2:	de c1                	faddp  %st,%st(1)
64ac5cf4:	d8 0d 1c f3 ac 64    	fmuls  0x64acf31c
64ac5cfa:	dd 1c 24             	fstpl  (%esp)
64ac5cfd:	e8 2e 66 00 00       	call   64acc330 <_ldexp>
64ac5d02:	80 7c 24 14 00       	cmpb   $0x0,0x14(%esp)
64ac5d07:	74 02                	je     64ac5d0b <__fu16__rb_cObject+0x2c1>
64ac5d09:	d9 e0                	fchs
64ac5d0b:	dd 1c 24             	fstpl  (%esp)
64ac5d0e:	e8 9d 56 00 00       	call   64acb3b0 <_rb_float_new_in_heap>
64ac5d13:	89 c6                	mov    %eax,%esi
64ac5d15:	e9 75 f7 ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5d1a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac5d20:	8b 44 24 60          	mov    0x60(%esp),%eax
64ac5d24:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac5d28:	89 04 24             	mov    %eax,(%esp)
64ac5d2b:	e8 30 05 00 00       	call   64ac6260 <__decode_node>
64ac5d30:	89 c6                	mov    %eax,%esi
64ac5d32:	e9 58 f7 ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5d37:	89 f6                	mov    %esi,%esi
64ac5d39:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac5d40:	80 cc 20             	or     $0x20,%ah
64ac5d43:	e9 48 f9 ff ff       	jmp    64ac5690 <__fu19__rb_cInteger+0x58>
64ac5d48:	90                   	nop
64ac5d49:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac5d50:	31 f6                	xor    %esi,%esi
64ac5d52:	e9 38 f7 ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5d57:	89 f6                	mov    %esi,%esi
64ac5d59:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac5d60:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
64ac5d64:	85 db                	test   %ebx,%ebx
64ac5d66:	0f 84 cd 04 00 00    	je     64ac6239 <__fu16__rb_cObject+0x7ef>
64ac5d6c:	8d 73 01             	lea    0x1(%ebx),%esi
64ac5d6f:	89 34 24             	mov    %esi,(%esp)
64ac5d72:	e8 e9 54 00 00       	call   64acb260 <_ruby_xmalloc>
64ac5d77:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5d7b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5d82:	00 
64ac5d83:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac5d87:	89 04 24             	mov    %eax,(%esp)
64ac5d8a:	89 44 24 14          	mov    %eax,0x14(%esp)
64ac5d8e:	e8 bd ed ff ff       	call   64ac4b50 <_mstream_read>
64ac5d93:	39 c6                	cmp    %eax,%esi
64ac5d95:	0f 85 48 04 00 00    	jne    64ac61e3 <__fu16__rb_cObject+0x799>
64ac5d9b:	8b 74 24 14          	mov    0x14(%esp),%esi
64ac5d9f:	bf 01 f2 ac 64       	mov    $0x64acf201,%edi
64ac5da4:	b9 09 00 00 00       	mov    $0x9,%ecx
64ac5da9:	f3 a6                	repz cmpsb %es:(%edi),%ds:(%esi)
64ac5dab:	0f 85 68 fd ff ff    	jne    64ac5b19 <__fu16__rb_cObject+0xcf>
64ac5db1:	e8 22 55 00 00       	call   64acb2d8 <_rb_sourcefile>
64ac5db6:	89 04 24             	mov    %eax,(%esp)
64ac5db9:	89 c3                	mov    %eax,%ebx
64ac5dbb:	e8 38 66 00 00       	call   64acc3f8 <_strlen>
64ac5dc0:	8b 15 20 30 ad 64    	mov    0x64ad3020,%edx
64ac5dc6:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac5dca:	89 1c 24             	mov    %ebx,(%esp)
64ac5dcd:	89 54 24 08          	mov    %edx,0x8(%esp)
64ac5dd1:	e8 f2 55 00 00       	call   64acb3c8 <_rb_enc_str_new>
64ac5dd6:	89 c6                	mov    %eax,%esi
64ac5dd8:	e9 b2 f6 ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5ddd:	8d 76 00             	lea    0x0(%esi),%esi
64ac5de0:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
64ac5de4:	85 db                	test   %ebx,%ebx
64ac5de6:	0f 84 36 f7 ff ff    	je     64ac5522 <__decode_value+0xd2>
64ac5dec:	83 c3 01             	add    $0x1,%ebx
64ac5def:	89 1c 24             	mov    %ebx,(%esp)
64ac5df2:	e8 69 54 00 00       	call   64acb260 <_ruby_xmalloc>
64ac5df7:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5dfb:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5e02:	00 
64ac5e03:	89 c7                	mov    %eax,%edi
64ac5e05:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac5e09:	89 04 24             	mov    %eax,(%esp)
64ac5e0c:	e8 3f ed ff ff       	call   64ac4b50 <_mstream_read>
64ac5e11:	39 c3                	cmp    %eax,%ebx
64ac5e13:	0f 85 ff f6 ff ff    	jne    64ac5518 <__decode_value+0xc8>
64ac5e19:	89 3c 24             	mov    %edi,(%esp)
64ac5e1c:	e8 d7 65 00 00       	call   64acc3f8 <_strlen>
64ac5e21:	8b 15 20 30 ad 64    	mov    0x64ad3020,%edx
64ac5e27:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac5e2b:	89 3c 24             	mov    %edi,(%esp)
64ac5e2e:	89 54 24 08          	mov    %edx,0x8(%esp)
64ac5e32:	e8 01 55 00 00       	call   64acb338 <_rb_intern3>
64ac5e37:	89 04 24             	mov    %eax,(%esp)
64ac5e3a:	e8 19 55 00 00       	call   64acb358 <_rb_id2sym>
64ac5e3f:	89 3c 24             	mov    %edi,(%esp)
64ac5e42:	89 c6                	mov    %eax,%esi
64ac5e44:	e8 1f 54 00 00       	call   64acb268 <_ruby_xfree>
64ac5e49:	e9 41 f6 ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5e4e:	66 90                	xchg   %ax,%ax
64ac5e50:	8b 74 24 3c          	mov    0x3c(%esp),%esi
64ac5e54:	85 f6                	test   %esi,%esi
64ac5e56:	0f 84 c7 03 00 00    	je     64ac6223 <__fu16__rb_cObject+0x7d9>
64ac5e5c:	83 c6 01             	add    $0x1,%esi
64ac5e5f:	89 34 24             	mov    %esi,(%esp)
64ac5e62:	e8 f9 53 00 00       	call   64acb260 <_ruby_xmalloc>
64ac5e67:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5e6b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5e72:	00 
64ac5e73:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac5e77:	89 04 24             	mov    %eax,(%esp)
64ac5e7a:	89 44 24 18          	mov    %eax,0x18(%esp)
64ac5e7e:	e8 cd ec ff ff       	call   64ac4b50 <_mstream_read>
64ac5e83:	39 c6                	cmp    %eax,%esi
64ac5e85:	0f 84 17 f9 ff ff    	je     64ac57a2 <__fu19__rb_cInteger+0x16a>
64ac5e8b:	e9 00 f9 ff ff       	jmp    64ac5790 <__fu19__rb_cInteger+0x158>
64ac5e90:	8b 74 24 3c          	mov    0x3c(%esp),%esi
64ac5e94:	e9 f6 f5 ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5e99:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac5ea0:	8b 7c 24 3c          	mov    0x3c(%esp),%edi
64ac5ea4:	e9 d3 fd ff ff       	jmp    64ac5c7c <__fu16__rb_cObject+0x232>
64ac5ea9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac5eb0:	8b 44 24 3c          	mov    0x3c(%esp),%eax
64ac5eb4:	89 44 24 18          	mov    %eax,0x18(%esp)
64ac5eb8:	25 00 20 00 00       	and    $0x2000,%eax
64ac5ebd:	89 44 24 14          	mov    %eax,0x14(%esp)
64ac5ec1:	e9 b9 fc ff ff       	jmp    64ac5b7f <__fu16__rb_cObject+0x135>
64ac5ec6:	8d 76 00             	lea    0x0(%esi),%esi
64ac5ec9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac5ed0:	8b 7c 24 3c          	mov    0x3c(%esp),%edi
64ac5ed4:	e9 38 fa ff ff       	jmp    64ac5911 <__fu12__rb_cObject+0x110>
64ac5ed9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac5ee0:	8b 74 24 3c          	mov    0x3c(%esp),%esi
64ac5ee4:	85 f6                	test   %esi,%esi
64ac5ee6:	0f 84 5c 03 00 00    	je     64ac6248 <__fu16__rb_cObject+0x7fe>
64ac5eec:	83 c6 01             	add    $0x1,%esi
64ac5eef:	89 34 24             	mov    %esi,(%esp)
64ac5ef2:	e8 69 53 00 00       	call   64acb260 <_ruby_xmalloc>
64ac5ef7:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5efb:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5f02:	00 
64ac5f03:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac5f07:	89 04 24             	mov    %eax,(%esp)
64ac5f0a:	89 44 24 20          	mov    %eax,0x20(%esp)
64ac5f0e:	e8 3d ec ff ff       	call   64ac4b50 <_mstream_read>
64ac5f13:	39 c6                	cmp    %eax,%esi
64ac5f15:	0f 84 07 fb ff ff    	je     64ac5a22 <__fu14__rb_cObject+0xbc>
64ac5f1b:	e9 f0 fa ff ff       	jmp    64ac5a10 <__fu14__rb_cObject+0xaa>
64ac5f20:	8b 44 24 3c          	mov    0x3c(%esp),%eax
64ac5f24:	8b 4c 24 18          	mov    0x18(%esp),%ecx
64ac5f28:	89 04 b9             	mov    %eax,(%ecx,%edi,4)
64ac5f2b:	83 c7 01             	add    $0x1,%edi
64ac5f2e:	3b 7c 24 14          	cmp    0x14(%esp),%edi
64ac5f32:	0f 85 b8 f7 ff ff    	jne    64ac56f0 <__fu19__rb_cInteger+0xb8>
64ac5f38:	e9 52 f5 ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5f3d:	8d 76 00             	lea    0x0(%esi),%esi
64ac5f40:	be 04 00 00 00       	mov    $0x4,%esi
64ac5f45:	8b 44 24 18          	mov    0x18(%esp),%eax
64ac5f49:	89 04 24             	mov    %eax,(%esp)
64ac5f4c:	e8 17 53 00 00       	call   64acb268 <_ruby_xfree>
64ac5f51:	e9 39 f5 ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac5f56:	8d 76 00             	lea    0x0(%esi),%esi
64ac5f59:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac5f60:	8b 74 24 20          	mov    0x20(%esp),%esi
64ac5f64:	eb df                	jmp    64ac5f45 <__fu16__rb_cObject+0x4fb>
64ac5f66:	8d 76 00             	lea    0x0(%esi),%esi
64ac5f69:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac5f70:	f7 44 24 18 00 40 00 	testl  $0x4000,0x18(%esp)
64ac5f77:	00 
64ac5f78:	0f 84 a2 01 00 00    	je     64ac6120 <__fu16__rb_cObject+0x6d6>
64ac5f7e:	83 c8 30             	or     $0x30,%eax
64ac5f81:	e9 6c fc ff ff       	jmp    64ac5bf2 <__fu16__rb_cObject+0x1a8>
64ac5f86:	8d 76 00             	lea    0x0(%esi),%esi
64ac5f89:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac5f90:	be 04 00 00 00       	mov    $0x4,%esi
64ac5f95:	e9 2d fb ff ff       	jmp    64ac5ac7 <__fu16__rb_cObject+0x7d>
64ac5f9a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac5fa0:	be 04 00 00 00       	mov    $0x4,%esi
64ac5fa5:	e9 08 fa ff ff       	jmp    64ac59b2 <__fu14__rb_cObject+0x4c>
64ac5faa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac5fb0:	8b 74 24 3c          	mov    0x3c(%esp),%esi
64ac5fb4:	85 f6                	test   %esi,%esi
64ac5fb6:	0f 84 99 02 00 00    	je     64ac6255 <__fu16__rb_cObject+0x80b>
64ac5fbc:	83 c6 01             	add    $0x1,%esi
64ac5fbf:	89 34 24             	mov    %esi,(%esp)
64ac5fc2:	e8 99 52 00 00       	call   64acb260 <_ruby_xmalloc>
64ac5fc7:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac5fcb:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac5fd2:	00 
64ac5fd3:	89 c3                	mov    %eax,%ebx
64ac5fd5:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac5fd9:	89 04 24             	mov    %eax,(%esp)
64ac5fdc:	e8 6f eb ff ff       	call   64ac4b50 <_mstream_read>
64ac5fe1:	39 c6                	cmp    %eax,%esi
64ac5fe3:	0f 84 59 f9 ff ff    	je     64ac5942 <__fu12__rb_cObject+0x141>
64ac5fe9:	e9 48 f9 ff ff       	jmp    64ac5936 <__fu12__rb_cObject+0x135>
64ac5fee:	66 90                	xchg   %ax,%ax
64ac5ff0:	8b 44 24 3c          	mov    0x3c(%esp),%eax
64ac5ff4:	31 d2                	xor    %edx,%edx
64ac5ff6:	89 54 24 1c          	mov    %edx,0x1c(%esp)
64ac5ffa:	89 44 24 18          	mov    %eax,0x18(%esp)
64ac5ffe:	df 6c 24 18          	fildll 0x18(%esp)
64ac6002:	d8 0d 1c f3 ac 64    	fmuls  0x64acf31c
64ac6008:	e9 d1 fc ff ff       	jmp    64ac5cde <__fu16__rb_cObject+0x294>
64ac600d:	8d 76 00             	lea    0x0(%esi),%esi
64ac6010:	8b 44 24 3c          	mov    0x3c(%esp),%eax
64ac6014:	83 f8 03             	cmp    $0x3,%eax
64ac6017:	89 44 24 14          	mov    %eax,0x14(%esp)
64ac601b:	0f 86 ee 01 00 00    	jbe    64ac620f <__fu16__rb_cObject+0x7c5>
64ac6021:	89 46 08             	mov    %eax,0x8(%esi)
64ac6024:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac602b:	00 
64ac602c:	89 04 24             	mov    %eax,(%esp)
64ac602f:	e8 24 52 00 00       	call   64acb258 <_ruby_xmalloc2>
64ac6034:	89 46 0c             	mov    %eax,0xc(%esi)
64ac6037:	89 44 24 18          	mov    %eax,0x18(%esp)
64ac603b:	e9 ac f6 ff ff       	jmp    64ac56ec <__fu19__rb_cInteger+0xb4>
64ac6040:	8b 74 24 3c          	mov    0x3c(%esp),%esi
64ac6044:	e9 64 fc ff ff       	jmp    64ac5cad <__fu16__rb_cObject+0x263>
64ac6049:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac6050:	8b 44 24 3c          	mov    0x3c(%esp),%eax
64ac6054:	89 44 24 14          	mov    %eax,0x14(%esp)
64ac6058:	e9 7c f7 ff ff       	jmp    64ac57d9 <__fu19__rb_cInteger+0x1a1>
64ac605d:	8d 76 00             	lea    0x0(%esi),%esi
64ac6060:	8b 44 24 3c          	mov    0x3c(%esp),%eax
64ac6064:	e9 7a fb ff ff       	jmp    64ac5be3 <__fu16__rb_cObject+0x199>
64ac6069:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac6070:	8b 54 24 3c          	mov    0x3c(%esp),%edx
64ac6074:	85 d2                	test   %edx,%edx
64ac6076:	0f 84 b4 01 00 00    	je     64ac6230 <__fu16__rb_cObject+0x7e6>
64ac607c:	8d 7a 01             	lea    0x1(%edx),%edi
64ac607f:	89 54 24 20          	mov    %edx,0x20(%esp)
64ac6083:	89 3c 24             	mov    %edi,(%esp)
64ac6086:	e8 d5 51 00 00       	call   64acb260 <_ruby_xmalloc>
64ac608b:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac608f:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac6096:	00 
64ac6097:	89 c6                	mov    %eax,%esi
64ac6099:	89 7c 24 04          	mov    %edi,0x4(%esp)
64ac609d:	89 04 24             	mov    %eax,(%esp)
64ac60a0:	e8 ab ea ff ff       	call   64ac4b50 <_mstream_read>
64ac60a5:	39 c7                	cmp    %eax,%edi
64ac60a7:	8b 54 24 20          	mov    0x20(%esp),%edx
64ac60ab:	0f 85 1f 01 00 00    	jne    64ac61d0 <__fu16__rb_cObject+0x786>
64ac60b1:	89 d7                	mov    %edx,%edi
64ac60b3:	e9 fa fa ff ff       	jmp    64ac5bb2 <__fu16__rb_cObject+0x168>
64ac60b8:	90                   	nop
64ac60b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac60c0:	a9 fb ff ff ff       	test   $0xfffffffb,%eax
64ac60c5:	0f 85 d7 f8 ff ff    	jne    64ac59a2 <__fu14__rb_cObject+0x3c>
64ac60cb:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac60cf:	c7 04 24 d8 f1 ac 64 	movl   $0x64acf1d8,(%esp)
64ac60d6:	e8 dd 52 00 00       	call   64acb3b8 <_rb_fatal>
64ac60db:	90                   	nop
64ac60dc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac60e0:	a9 fb ff ff ff       	test   $0xfffffffb,%eax
64ac60e5:	0f 85 55 f7 ff ff    	jne    64ac5840 <__fu12__rb_cObject+0x3f>
64ac60eb:	8b 44 24 18          	mov    0x18(%esp),%eax
64ac60ef:	c7 04 24 d8 f1 ac 64 	movl   $0x64acf1d8,(%esp)
64ac60f6:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac60fa:	e8 b9 52 00 00       	call   64acb3b8 <_rb_fatal>
64ac60ff:	90                   	nop
64ac6100:	a9 fb ff ff ff       	test   $0xfffffffb,%eax
64ac6105:	0f 85 75 f9 ff ff    	jne    64ac5a80 <__fu16__rb_cObject+0x36>
64ac610b:	8b 44 24 20          	mov    0x20(%esp),%eax
64ac610f:	c7 04 24 d8 f1 ac 64 	movl   $0x64acf1d8,(%esp)
64ac6116:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac611a:	e8 99 52 00 00       	call   64acb3b8 <_rb_fatal>
64ac611f:	90                   	nop
64ac6120:	f7 44 24 18 00 80 00 	testl  $0x8000,0x18(%esp)
64ac6127:	00 
64ac6128:	0f 84 cc 00 00 00    	je     64ac61fa <__fu16__rb_cObject+0x7b0>
64ac612e:	83 c8 40             	or     $0x40,%eax
64ac6131:	e9 bc fa ff ff       	jmp    64ac5bf2 <__fu16__rb_cObject+0x1a8>
64ac6136:	8d 76 00             	lea    0x0(%esi),%esi
64ac6139:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac6140:	8b 44 24 3c          	mov    0x3c(%esp),%eax
64ac6144:	85 c0                	test   %eax,%eax
64ac6146:	89 44 24 18          	mov    %eax,0x18(%esp)
64ac614a:	0f 84 77 f9 ff ff    	je     64ac5ac7 <__fu16__rb_cObject+0x7d>
64ac6150:	31 db                	xor    %ebx,%ebx
64ac6152:	89 74 24 14          	mov    %esi,0x14(%esp)
64ac6156:	8b 7c 24 60          	mov    0x60(%esp),%edi
64ac615a:	eb 21                	jmp    64ac617d <__fu16__rb_cObject+0x733>
64ac615c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac6160:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac6164:	8b 44 24 14          	mov    0x14(%esp),%eax
64ac6168:	83 c3 01             	add    $0x1,%ebx
64ac616b:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac616f:	89 04 24             	mov    %eax,(%esp)
64ac6172:	e8 a9 51 00 00       	call   64acb320 <_rb_ivar_set>
64ac6177:	3b 5c 24 18          	cmp    0x18(%esp),%ebx
64ac617b:	74 43                	je     64ac61c0 <__fu16__rb_cObject+0x776>
64ac617d:	89 2c 24             	mov    %ebp,(%esp)
64ac6180:	e8 eb f1 ff ff       	call   64ac5370 <__decode_id>
64ac6185:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac6189:	89 3c 24             	mov    %edi,(%esp)
64ac618c:	89 c6                	mov    %eax,%esi
64ac618e:	e8 bd f2 ff ff       	call   64ac5450 <__decode_value>
64ac6193:	a8 03                	test   $0x3,%al
64ac6195:	75 c9                	jne    64ac6160 <__fu16__rb_cObject+0x716>
64ac6197:	a9 fb ff ff ff       	test   $0xfffffffb,%eax
64ac619c:	74 c2                	je     64ac6160 <__fu16__rb_cObject+0x716>
64ac619e:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac61a2:	8b 17                	mov    (%edi),%edx
64ac61a4:	89 44 24 24          	mov    %eax,0x24(%esp)
64ac61a8:	89 14 24             	mov    %edx,(%esp)
64ac61ab:	e8 a8 52 00 00       	call   64acb458 <_rb_ast_add_mark_object>
64ac61b0:	8b 44 24 24          	mov    0x24(%esp),%eax
64ac61b4:	eb aa                	jmp    64ac6160 <__fu16__rb_cObject+0x716>
64ac61b6:	8d 76 00             	lea    0x0(%esi),%esi
64ac61b9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac61c0:	8b 74 24 14          	mov    0x14(%esp),%esi
64ac61c4:	e9 fe f8 ff ff       	jmp    64ac5ac7 <__fu16__rb_cObject+0x7d>
64ac61c9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac61d0:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac61d7:	00 00 00 
64ac61da:	89 d7                	mov    %edx,%edi
64ac61dc:	31 f6                	xor    %esi,%esi
64ac61de:	e9 cf f9 ff ff       	jmp    64ac5bb2 <__fu16__rb_cObject+0x168>
64ac61e3:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac61ea:	00 00 00 
64ac61ed:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
64ac61f4:	00 
64ac61f5:	e9 1f f9 ff ff       	jmp    64ac5b19 <__fu16__rb_cObject+0xcf>
64ac61fa:	89 c2                	mov    %eax,%edx
64ac61fc:	83 ca 10             	or     $0x10,%edx
64ac61ff:	f7 44 24 18 00 00 01 	testl  $0x10000,0x18(%esp)
64ac6206:	00 
64ac6207:	0f 45 c2             	cmovne %edx,%eax
64ac620a:	e9 e3 f9 ff ff       	jmp    64ac5bf2 <__fu16__rb_cObject+0x1a8>
64ac620f:	89 c2                	mov    %eax,%edx
64ac6211:	c1 e2 0f             	shl    $0xf,%edx
64ac6214:	e9 b2 f4 ff ff       	jmp    64ac56cb <__fu19__rb_cInteger+0x93>
64ac6219:	be 04 00 00 00       	mov    $0x4,%esi
64ac621e:	e9 6c f2 ff ff       	jmp    64ac548f <__decode_value+0x3f>
64ac6223:	c7 44 24 18 00 00 00 	movl   $0x0,0x18(%esp)
64ac622a:	00 
64ac622b:	e9 72 f5 ff ff       	jmp    64ac57a2 <__fu19__rb_cInteger+0x16a>
64ac6230:	31 ff                	xor    %edi,%edi
64ac6232:	31 f6                	xor    %esi,%esi
64ac6234:	e9 79 f9 ff ff       	jmp    64ac5bb2 <__fu16__rb_cObject+0x168>
64ac6239:	31 db                	xor    %ebx,%ebx
64ac623b:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
64ac6242:	00 
64ac6243:	e9 d1 f8 ff ff       	jmp    64ac5b19 <__fu16__rb_cObject+0xcf>
64ac6248:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
64ac624f:	00 
64ac6250:	e9 cd f7 ff ff       	jmp    64ac5a22 <__fu14__rb_cObject+0xbc>
64ac6255:	31 db                	xor    %ebx,%ebx
64ac6257:	e9 e6 f6 ff ff       	jmp    64ac5942 <__fu12__rb_cObject+0x141>
64ac625c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64ac6260 <__decode_node>:
64ac6260:	55                   	push   %ebp
64ac6261:	57                   	push   %edi
64ac6262:	56                   	push   %esi
64ac6263:	53                   	push   %ebx
64ac6264:	83 ec 5c             	sub    $0x5c,%esp
64ac6267:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac626b:	8d 74 24 40          	lea    0x40(%esp),%esi
64ac626f:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac6276:	00 
64ac6277:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac627e:	00 
64ac627f:	89 34 24             	mov    %esi,(%esp)
64ac6282:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac6286:	e8 c5 e8 ff ff       	call   64ac4b50 <_mstream_read>
64ac628b:	83 f8 04             	cmp    $0x4,%eax
64ac628e:	74 30                	je     64ac62c0 <__decode_node+0x60>
64ac6290:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac6297:	00 00 00 
64ac629a:	b8 01 00 00 00       	mov    $0x1,%eax
64ac629f:	8b 04 85 c0 d0 ac 64 	mov    0x64acd0c0(,%eax,4),%eax
64ac62a6:	c7 04 24 7c f2 ac 64 	movl   $0x64acf27c,(%esp)
64ac62ad:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac62b1:	e8 02 51 00 00       	call   64acb3b8 <_rb_fatal>
64ac62b6:	8d 76 00             	lea    0x0(%esi),%esi
64ac62b9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac62c0:	8b 6c 24 40          	mov    0x40(%esp),%ebp
64ac62c4:	83 fd 01             	cmp    $0x1,%ebp
64ac62c7:	75 18                	jne    64ac62e1 <__decode_node+0x81>
64ac62c9:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac62ce:	bb 01 00 00 00       	mov    $0x1,%ebx
64ac62d3:	85 c0                	test   %eax,%eax
64ac62d5:	75 c8                	jne    64ac629f <__decode_node+0x3f>
64ac62d7:	83 c4 5c             	add    $0x5c,%esp
64ac62da:	89 d8                	mov    %ebx,%eax
64ac62dc:	5b                   	pop    %ebx
64ac62dd:	5e                   	pop    %esi
64ac62de:	5f                   	pop    %edi
64ac62df:	5d                   	pop    %ebp
64ac62e0:	c3                   	ret
64ac62e1:	83 fd ff             	cmp    $0xffffffff,%ebp
64ac62e4:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac62e9:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
64ac62ee:	74 e3                	je     64ac62d3 <__decode_node+0x73>
64ac62f0:	85 ed                	test   %ebp,%ebp
64ac62f2:	0f 84 c9 08 00 00    	je     64ac6bc1 <__decode_node+0x961>
64ac62f8:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac62fc:	c7 44 24 04 5d 00 00 	movl   $0x5d,0x4(%esp)
64ac6303:	00 
64ac6304:	8b 00                	mov    (%eax),%eax
64ac6306:	89 04 24             	mov    %eax,(%esp)
64ac6309:	e8 2a 51 00 00       	call   64acb438 <_rb_ast_newnode>
64ac630e:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
64ac6315:	00 
64ac6316:	89 04 24             	mov    %eax,(%esp)
64ac6319:	89 c3                	mov    %eax,%ebx
64ac631b:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64ac6322:	00 
64ac6323:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64ac632a:	00 
64ac632b:	c7 44 24 04 5d 00 00 	movl   $0x5d,0x4(%esp)
64ac6332:	00 
64ac6333:	e8 d0 4f 00 00       	call   64acb308 <_rb_node_init>
64ac6338:	a1 0c f3 ac 64       	mov    0x64acf30c,%eax
64ac633d:	8b 54 24 70          	mov    0x70(%esp),%edx
64ac6341:	81 23 ff 7f 00 00    	andl   $0x7fff,(%ebx)
64ac6347:	89 43 10             	mov    %eax,0x10(%ebx)
64ac634a:	a1 10 f3 ac 64       	mov    0x64acf310,%eax
64ac634f:	89 43 14             	mov    %eax,0x14(%ebx)
64ac6352:	a1 14 f3 ac 64       	mov    0x64acf314,%eax
64ac6357:	89 43 18             	mov    %eax,0x18(%ebx)
64ac635a:	a1 18 f3 ac 64       	mov    0x64acf318,%eax
64ac635f:	89 43 1c             	mov    %eax,0x1c(%ebx)
64ac6362:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6366:	8b 40 04             	mov    0x4(%eax),%eax
64ac6369:	8d 48 01             	lea    0x1(%eax),%ecx
64ac636c:	89 4a 04             	mov    %ecx,0x4(%edx)
64ac636f:	89 43 20             	mov    %eax,0x20(%ebx)
64ac6372:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6376:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac637d:	00 
64ac637e:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac6385:	00 
64ac6386:	89 34 24             	mov    %esi,(%esp)
64ac6389:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac638d:	e8 be e7 ff ff       	call   64ac4b50 <_mstream_read>
64ac6392:	83 f8 04             	cmp    $0x4,%eax
64ac6395:	0f 84 35 01 00 00    	je     64ac64d0 <__decode_node+0x270>
64ac639b:	89 e8                	mov    %ebp,%eax
64ac639d:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac63a4:	00 00 00 
64ac63a7:	c7 03 00 00 00 00    	movl   $0x0,(%ebx)
64ac63ad:	83 e0 0f             	and    $0xf,%eax
64ac63b0:	83 f8 02             	cmp    $0x2,%eax
64ac63b3:	0f 84 f7 04 00 00    	je     64ac68b0 <__decode_node+0x650>
64ac63b9:	0f 86 c1 04 00 00    	jbe    64ac6880 <__decode_node+0x620>
64ac63bf:	83 f8 03             	cmp    $0x3,%eax
64ac63c2:	0f 84 8b 04 00 00    	je     64ac6853 <__decode_node+0x5f3>
64ac63c8:	83 f8 05             	cmp    $0x5,%eax
64ac63cb:	0f 85 e6 07 00 00    	jne    64ac6bb7 <__decode_node+0x957>
64ac63d1:	31 ff                	xor    %edi,%edi
64ac63d3:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac63d7:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac63de:	00 
64ac63df:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac63e6:	00 
64ac63e7:	89 34 24             	mov    %esi,(%esp)
64ac63ea:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac63ee:	e8 5d e7 ff ff       	call   64ac4b50 <_mstream_read>
64ac63f3:	83 f8 04             	cmp    $0x4,%eax
64ac63f6:	0f 84 c4 06 00 00    	je     64ac6ac0 <__decode_node+0x860>
64ac63fc:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac6403:	00 00 00 
64ac6406:	b8 01 00 00 00       	mov    $0x1,%eax
64ac640b:	c7 43 04 00 00 00 00 	movl   $0x0,0x4(%ebx)
64ac6412:	85 c0                	test   %eax,%eax
64ac6414:	0f 85 85 fe ff ff    	jne    64ac629f <__decode_node+0x3f>
64ac641a:	89 e8                	mov    %ebp,%eax
64ac641c:	25 f0 00 00 00       	and    $0xf0,%eax
64ac6421:	83 f8 20             	cmp    $0x20,%eax
64ac6424:	0f 84 56 05 00 00    	je     64ac6980 <__decode_node+0x720>
64ac642a:	0f 86 f0 04 00 00    	jbe    64ac6920 <__decode_node+0x6c0>
64ac6430:	83 f8 30             	cmp    $0x30,%eax
64ac6433:	0f 84 17 05 00 00    	je     64ac6950 <__decode_node+0x6f0>
64ac6439:	83 f8 40             	cmp    $0x40,%eax
64ac643c:	75 45                	jne    64ac6483 <__decode_node+0x223>
64ac643e:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6442:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac6449:	00 
64ac644a:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac6451:	00 
64ac6452:	89 34 24             	mov    %esi,(%esp)
64ac6455:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac6459:	e8 f2 e6 ff ff       	call   64ac4b50 <_mstream_read>
64ac645e:	83 f8 04             	cmp    $0x4,%eax
64ac6461:	0f 84 4b 06 00 00    	je     64ac6ab2 <__decode_node+0x852>
64ac6467:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac646e:	00 00 00 
64ac6471:	b8 01 00 00 00       	mov    $0x1,%eax
64ac6476:	31 c9                	xor    %ecx,%ecx
64ac6478:	89 4b 08             	mov    %ecx,0x8(%ebx)
64ac647b:	85 c0                	test   %eax,%eax
64ac647d:	0f 85 1c fe ff ff    	jne    64ac629f <__decode_node+0x3f>
64ac6483:	81 e5 00 0f 00 00    	and    $0xf00,%ebp
64ac6489:	81 fd 00 03 00 00    	cmp    $0x300,%ebp
64ac648f:	0f 84 0b 05 00 00    	je     64ac69a0 <__decode_node+0x740>
64ac6495:	0f 87 35 04 00 00    	ja     64ac68d0 <__decode_node+0x670>
64ac649b:	81 fd 00 01 00 00    	cmp    $0x100,%ebp
64ac64a1:	0f 84 49 05 00 00    	je     64ac69f0 <__decode_node+0x790>
64ac64a7:	81 fd 00 02 00 00    	cmp    $0x200,%ebp
64ac64ad:	0f 85 24 fe ff ff    	jne    64ac62d7 <__decode_node+0x77>
64ac64b3:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac64b7:	89 04 24             	mov    %eax,(%esp)
64ac64ba:	e8 b1 ee ff ff       	call   64ac5370 <__decode_id>
64ac64bf:	89 43 0c             	mov    %eax,0xc(%ebx)
64ac64c2:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac64c7:	e9 07 fe ff ff       	jmp    64ac62d3 <__decode_node+0x73>
64ac64cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac64d0:	8b 7c 24 40          	mov    0x40(%esp),%edi
64ac64d4:	89 3b                	mov    %edi,(%ebx)
64ac64d6:	c1 ef 08             	shr    $0x8,%edi
64ac64d9:	83 e7 7f             	and    $0x7f,%edi
64ac64dc:	83 ff 45             	cmp    $0x45,%edi
64ac64df:	0f 84 fb 00 00 00    	je     64ac65e0 <__decode_node+0x380>
64ac64e5:	83 ff 66             	cmp    $0x66,%edi
64ac64e8:	0f 85 df 06 00 00    	jne    64ac6bcd <__decode_node+0x96d>
64ac64ee:	c7 44 24 04 10 00 00 	movl   $0x10,0x4(%esp)
64ac64f5:	00 
64ac64f6:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
64ac64fd:	e8 6e 4d 00 00       	call   64acb270 <_ruby_xcalloc>
64ac6502:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
64ac6509:	00 
64ac650a:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64ac6511:	00 
64ac6512:	89 c7                	mov    %eax,%edi
64ac6514:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64ac651b:	00 
64ac651c:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac6523:	00 
64ac6524:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
64ac652b:	e8 20 4e 00 00       	call   64acb350 <_rb_imemo_new>
64ac6530:	89 44 24 3c          	mov    %eax,0x3c(%esp)
64ac6534:	8b 44 24 3c          	mov    0x3c(%esp),%eax
64ac6538:	89 78 08             	mov    %edi,0x8(%eax)
64ac653b:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac653f:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac6543:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6547:	89 04 24             	mov    %eax,(%esp)
64ac654a:	e8 11 fd ff ff       	call   64ac6260 <__decode_node>
64ac654f:	89 43 04             	mov    %eax,0x4(%ebx)
64ac6552:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6556:	89 7b 0c             	mov    %edi,0xc(%ebx)
64ac6559:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac655d:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6561:	89 04 24             	mov    %eax,(%esp)
64ac6564:	e8 f7 fc ff ff       	call   64ac6260 <__decode_node>
64ac6569:	89 07                	mov    %eax,(%edi)
64ac656b:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac656f:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac6573:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6577:	89 04 24             	mov    %eax,(%esp)
64ac657a:	e8 e1 fc ff ff       	call   64ac6260 <__decode_node>
64ac657f:	89 47 04             	mov    %eax,0x4(%edi)
64ac6582:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6586:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac658a:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac658e:	89 04 24             	mov    %eax,(%esp)
64ac6591:	e8 ca fc ff ff       	call   64ac6260 <__decode_node>
64ac6596:	8b 0f                	mov    (%edi),%ecx
64ac6598:	89 47 08             	mov    %eax,0x8(%edi)
64ac659b:	89 44 24 48          	mov    %eax,0x48(%esp)
64ac659f:	8b 44 24 3c          	mov    0x3c(%esp),%eax
64ac65a3:	89 4c 24 40          	mov    %ecx,0x40(%esp)
64ac65a7:	8b 4f 04             	mov    0x4(%edi),%ecx
64ac65aa:	89 74 24 04          	mov    %esi,0x4(%esp)
64ac65ae:	c7 04 24 04 00 00 00 	movl   $0x4,(%esp)
64ac65b5:	89 44 24 4c          	mov    %eax,0x4c(%esp)
64ac65b9:	89 4c 24 44          	mov    %ecx,0x44(%esp)
64ac65bd:	e8 a6 4e 00 00       	call   64acb468 <_rb_ary_new_from_values>
64ac65c2:	a8 03                	test   $0x3,%al
64ac65c4:	89 47 0c             	mov    %eax,0xc(%edi)
64ac65c7:	0f 84 40 02 00 00    	je     64ac680d <__decode_node+0x5ad>
64ac65cd:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac65d2:	e9 fc fc ff ff       	jmp    64ac62d3 <__decode_node+0x73>
64ac65d7:	89 f6                	mov    %esi,%esi
64ac65d9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac65e0:	c7 04 24 30 00 00 00 	movl   $0x30,(%esp)
64ac65e7:	e8 74 4c 00 00       	call   64acb260 <_ruby_xmalloc>
64ac65ec:	89 c5                	mov    %eax,%ebp
64ac65ee:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
64ac65f5:	00 
64ac65f6:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64ac65fd:	00 
64ac65fe:	8d 7d 04             	lea    0x4(%ebp),%edi
64ac6601:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64ac6608:	00 
64ac6609:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac6610:	00 
64ac6611:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
64ac6618:	e8 33 4d 00 00       	call   64acb350 <_rb_imemo_new>
64ac661d:	83 e7 fc             	and    $0xfffffffc,%edi
64ac6620:	89 44 24 38          	mov    %eax,0x38(%esp)
64ac6624:	89 e9                	mov    %ebp,%ecx
64ac6626:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac662a:	29 f9                	sub    %edi,%ecx
64ac662c:	83 c1 30             	add    $0x30,%ecx
64ac662f:	c1 e9 02             	shr    $0x2,%ecx
64ac6632:	89 68 08             	mov    %ebp,0x8(%eax)
64ac6635:	31 c0                	xor    %eax,%eax
64ac6637:	c7 45 00 00 00 00 00 	movl   $0x0,0x0(%ebp)
64ac663e:	c7 45 2c 00 00 00 00 	movl   $0x0,0x2c(%ebp)
64ac6645:	f3 ab                	rep stos %eax,%es:(%edi)
64ac6647:	89 6b 0c             	mov    %ebp,0xc(%ebx)
64ac664a:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac664e:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac6652:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6656:	89 04 24             	mov    %eax,(%esp)
64ac6659:	e8 02 fc ff ff       	call   64ac6260 <__decode_node>
64ac665e:	89 45 00             	mov    %eax,0x0(%ebp)
64ac6661:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6665:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac6669:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac666d:	89 04 24             	mov    %eax,(%esp)
64ac6670:	e8 eb fb ff ff       	call   64ac6260 <__decode_node>
64ac6675:	89 45 04             	mov    %eax,0x4(%ebp)
64ac6678:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac667c:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac6683:	00 
64ac6684:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac668b:	00 
64ac668c:	89 34 24             	mov    %esi,(%esp)
64ac668f:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac6693:	e8 b8 e4 ff ff       	call   64ac4b50 <_mstream_read>
64ac6698:	83 f8 04             	cmp    $0x4,%eax
64ac669b:	0f 84 6f 02 00 00    	je     64ac6910 <__decode_node+0x6b0>
64ac66a1:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac66a8:	00 00 00 
64ac66ab:	31 c0                	xor    %eax,%eax
64ac66ad:	89 45 08             	mov    %eax,0x8(%ebp)
64ac66b0:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac66b4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac66bb:	00 
64ac66bc:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac66c3:	00 
64ac66c4:	89 34 24             	mov    %esi,(%esp)
64ac66c7:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac66cb:	e8 80 e4 ff ff       	call   64ac4b50 <_mstream_read>
64ac66d0:	83 f8 04             	cmp    $0x4,%eax
64ac66d3:	0f 84 27 02 00 00    	je     64ac6900 <__decode_node+0x6a0>
64ac66d9:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac66e0:	00 00 00 
64ac66e3:	31 c0                	xor    %eax,%eax
64ac66e5:	89 45 0c             	mov    %eax,0xc(%ebp)
64ac66e8:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac66ec:	89 04 24             	mov    %eax,(%esp)
64ac66ef:	e8 7c ec ff ff       	call   64ac5370 <__decode_id>
64ac66f4:	89 45 10             	mov    %eax,0x10(%ebp)
64ac66f7:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac66fb:	89 04 24             	mov    %eax,(%esp)
64ac66fe:	e8 6d ec ff ff       	call   64ac5370 <__decode_id>
64ac6703:	89 45 14             	mov    %eax,0x14(%ebp)
64ac6706:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac670a:	89 04 24             	mov    %eax,(%esp)
64ac670d:	e8 5e ec ff ff       	call   64ac5370 <__decode_id>
64ac6712:	89 45 18             	mov    %eax,0x18(%ebp)
64ac6715:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6719:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac671d:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6721:	89 04 24             	mov    %eax,(%esp)
64ac6724:	e8 37 fb ff ff       	call   64ac6260 <__decode_node>
64ac6729:	89 45 1c             	mov    %eax,0x1c(%ebp)
64ac672c:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6730:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac6734:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6738:	89 04 24             	mov    %eax,(%esp)
64ac673b:	e8 20 fb ff ff       	call   64ac6260 <__decode_node>
64ac6740:	89 45 20             	mov    %eax,0x20(%ebp)
64ac6743:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6747:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac674b:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac674f:	89 04 24             	mov    %eax,(%esp)
64ac6752:	e8 09 fb ff ff       	call   64ac6260 <__decode_node>
64ac6757:	83 3d 64 37 ad 64 02 	cmpl   $0x2,0x64ad3764
64ac675e:	89 45 24             	mov    %eax,0x24(%ebp)
64ac6761:	0f 87 cd 00 00 00    	ja     64ac6834 <__decode_node+0x5d4>
64ac6767:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac676b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac6772:	00 
64ac6773:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
64ac677a:	00 
64ac677b:	89 34 24             	mov    %esi,(%esp)
64ac677e:	c6 44 24 40 00       	movb   $0x0,0x40(%esp)
64ac6783:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac6787:	e8 c4 e3 ff ff       	call   64ac4b50 <_mstream_read>
64ac678c:	83 f8 01             	cmp    $0x1,%eax
64ac678f:	74 0a                	je     64ac679b <__decode_node+0x53b>
64ac6791:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac6798:	00 00 00 
64ac679b:	0f b6 45 28          	movzbl 0x28(%ebp),%eax
64ac679f:	0f b6 4c 24 40       	movzbl 0x40(%esp),%ecx
64ac67a4:	c6 44 24 40 00       	movb   $0x0,0x40(%esp)
64ac67a9:	83 e1 01             	and    $0x1,%ecx
64ac67ac:	83 e0 fe             	and    $0xfffffffe,%eax
64ac67af:	09 c8                	or     %ecx,%eax
64ac67b1:	88 45 28             	mov    %al,0x28(%ebp)
64ac67b4:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac67b8:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac67bf:	00 
64ac67c0:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
64ac67c7:	00 
64ac67c8:	89 34 24             	mov    %esi,(%esp)
64ac67cb:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac67cf:	e8 7c e3 ff ff       	call   64ac4b50 <_mstream_read>
64ac67d4:	83 f8 01             	cmp    $0x1,%eax
64ac67d7:	74 0a                	je     64ac67e3 <__decode_node+0x583>
64ac67d9:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac67e0:	00 00 00 
64ac67e3:	0f b6 44 24 40       	movzbl 0x40(%esp),%eax
64ac67e8:	83 e0 01             	and    $0x1,%eax
64ac67eb:	8d 0c 00             	lea    (%eax,%eax,1),%ecx
64ac67ee:	0f b6 45 28          	movzbl 0x28(%ebp),%eax
64ac67f2:	83 e0 fd             	and    $0xfffffffd,%eax
64ac67f5:	09 c8                	or     %ecx,%eax
64ac67f7:	88 45 28             	mov    %al,0x28(%ebp)
64ac67fa:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac67fe:	89 45 2c             	mov    %eax,0x2c(%ebp)
64ac6801:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac6805:	a8 03                	test   $0x3,%al
64ac6807:	0f 85 c0 fd ff ff    	jne    64ac65cd <__decode_node+0x36d>
64ac680d:	a9 fb ff ff ff       	test   $0xfffffffb,%eax
64ac6812:	0f 84 b5 fd ff ff    	je     64ac65cd <__decode_node+0x36d>
64ac6818:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac681c:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6820:	8b 00                	mov    (%eax),%eax
64ac6822:	89 04 24             	mov    %eax,(%esp)
64ac6825:	e8 5e 4b 00 00       	call   64acb388 <_rb_gc_writebarrier>
64ac682a:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac682f:	e9 9f fa ff ff       	jmp    64ac62d3 <__decode_node+0x73>
64ac6834:	8b 7d 20             	mov    0x20(%ebp),%edi
64ac6837:	85 ff                	test   %edi,%edi
64ac6839:	0f 84 28 ff ff ff    	je     64ac6767 <__decode_node+0x507>
64ac683f:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6843:	89 04 24             	mov    %eax,(%esp)
64ac6846:	e8 25 eb ff ff       	call   64ac5370 <__decode_id>
64ac684b:	89 47 08             	mov    %eax,0x8(%edi)
64ac684e:	e9 14 ff ff ff       	jmp    64ac6767 <__decode_node+0x507>
64ac6853:	31 ff                	xor    %edi,%edi
64ac6855:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6859:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac685d:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6861:	89 04 24             	mov    %eax,(%esp)
64ac6864:	e8 e7 eb ff ff       	call   64ac5450 <__decode_value>
64ac6869:	a8 03                	test   $0x3,%al
64ac686b:	89 43 04             	mov    %eax,0x4(%ebx)
64ac686e:	0f 84 e7 02 00 00    	je     64ac6b5b <__decode_node+0x8fb>
64ac6874:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac6879:	e9 94 fb ff ff       	jmp    64ac6412 <__decode_node+0x1b2>
64ac687e:	66 90                	xchg   %ax,%ax
64ac6880:	83 f8 01             	cmp    $0x1,%eax
64ac6883:	0f 85 2e 03 00 00    	jne    64ac6bb7 <__decode_node+0x957>
64ac6889:	31 ff                	xor    %edi,%edi
64ac688b:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac688f:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac6893:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6897:	89 04 24             	mov    %eax,(%esp)
64ac689a:	e8 c1 f9 ff ff       	call   64ac6260 <__decode_node>
64ac689f:	89 43 04             	mov    %eax,0x4(%ebx)
64ac68a2:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac68a7:	e9 66 fb ff ff       	jmp    64ac6412 <__decode_node+0x1b2>
64ac68ac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac68b0:	31 ff                	xor    %edi,%edi
64ac68b2:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac68b6:	89 04 24             	mov    %eax,(%esp)
64ac68b9:	e8 b2 ea ff ff       	call   64ac5370 <__decode_id>
64ac68be:	89 43 04             	mov    %eax,0x4(%ebx)
64ac68c1:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac68c6:	e9 47 fb ff ff       	jmp    64ac6412 <__decode_node+0x1b2>
64ac68cb:	90                   	nop
64ac68cc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac68d0:	81 fd 00 04 00 00    	cmp    $0x400,%ebp
64ac68d6:	0f 84 94 01 00 00    	je     64ac6a70 <__decode_node+0x810>
64ac68dc:	81 fd 00 05 00 00    	cmp    $0x500,%ebp
64ac68e2:	0f 85 ef f9 ff ff    	jne    64ac62d7 <__decode_node+0x77>
64ac68e8:	8b 43 04             	mov    0x4(%ebx),%eax
64ac68eb:	89 04 24             	mov    %eax,(%esp)
64ac68ee:	e8 85 4a 00 00       	call   64acb378 <_rb_global_entry>
64ac68f3:	89 43 0c             	mov    %eax,0xc(%ebx)
64ac68f6:	e9 d2 fc ff ff       	jmp    64ac65cd <__decode_node+0x36d>
64ac68fb:	90                   	nop
64ac68fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac6900:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac6904:	e9 dc fd ff ff       	jmp    64ac66e5 <__decode_node+0x485>
64ac6909:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac6910:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac6914:	e9 94 fd ff ff       	jmp    64ac66ad <__decode_node+0x44d>
64ac6919:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac6920:	83 f8 10             	cmp    $0x10,%eax
64ac6923:	0f 85 5a fb ff ff    	jne    64ac6483 <__decode_node+0x223>
64ac6929:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac692d:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac6931:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6935:	89 04 24             	mov    %eax,(%esp)
64ac6938:	e8 23 f9 ff ff       	call   64ac6260 <__decode_node>
64ac693d:	89 43 08             	mov    %eax,0x8(%ebx)
64ac6940:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac6945:	e9 31 fb ff ff       	jmp    64ac647b <__decode_node+0x21b>
64ac694a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac6950:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6954:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac6958:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac695c:	89 04 24             	mov    %eax,(%esp)
64ac695f:	e8 ec ea ff ff       	call   64ac5450 <__decode_value>
64ac6964:	a8 03                	test   $0x3,%al
64ac6966:	89 43 08             	mov    %eax,0x8(%ebx)
64ac6969:	0f 84 1c 02 00 00    	je     64ac6b8b <__decode_node+0x92b>
64ac696f:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac6974:	e9 02 fb ff ff       	jmp    64ac647b <__decode_node+0x21b>
64ac6979:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac6980:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6984:	89 04 24             	mov    %eax,(%esp)
64ac6987:	e8 e4 e9 ff ff       	call   64ac5370 <__decode_id>
64ac698c:	89 43 08             	mov    %eax,0x8(%ebx)
64ac698f:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac6994:	e9 e2 fa ff ff       	jmp    64ac647b <__decode_node+0x21b>
64ac6999:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac69a0:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac69a4:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac69a8:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac69ac:	89 04 24             	mov    %eax,(%esp)
64ac69af:	e8 9c ea ff ff       	call   64ac5450 <__decode_value>
64ac69b4:	a8 03                	test   $0x3,%al
64ac69b6:	89 43 0c             	mov    %eax,0xc(%ebx)
64ac69b9:	0f 85 0e fc ff ff    	jne    64ac65cd <__decode_node+0x36d>
64ac69bf:	a9 fb ff ff ff       	test   $0xfffffffb,%eax
64ac69c4:	0f 84 03 fc ff ff    	je     64ac65cd <__decode_node+0x36d>
64ac69ca:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac69ce:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac69d2:	8b 00                	mov    (%eax),%eax
64ac69d4:	89 04 24             	mov    %eax,(%esp)
64ac69d7:	e8 7c 4a 00 00       	call   64acb458 <_rb_ast_add_mark_object>
64ac69dc:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac69e1:	e9 ed f8 ff ff       	jmp    64ac62d3 <__decode_node+0x73>
64ac69e6:	8d 76 00             	lea    0x0(%esi),%esi
64ac69e9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac69f0:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac69f4:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac69f8:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac69fc:	89 04 24             	mov    %eax,(%esp)
64ac69ff:	e8 5c f8 ff ff       	call   64ac6260 <__decode_node>
64ac6a04:	83 3d 64 37 ad 64 04 	cmpl   $0x4,0x64ad3764
64ac6a0b:	89 c6                	mov    %eax,%esi
64ac6a0d:	89 43 0c             	mov    %eax,0xc(%ebx)
64ac6a10:	0f 86 b7 fb ff ff    	jbe    64ac65cd <__decode_node+0x36d>
64ac6a16:	83 e7 fd             	and    $0xfffffffd,%edi
64ac6a19:	83 ff 2c             	cmp    $0x2c,%edi
64ac6a1c:	0f 85 ab fb ff ff    	jne    64ac65cd <__decode_node+0x36d>
64ac6a22:	85 c0                	test   %eax,%eax
64ac6a24:	0f 84 a3 fb ff ff    	je     64ac65cd <__decode_node+0x36d>
64ac6a2a:	8b 00                	mov    (%eax),%eax
64ac6a2c:	c1 e8 08             	shr    $0x8,%eax
64ac6a2f:	83 e0 7f             	and    $0x7f,%eax
64ac6a32:	83 f8 2c             	cmp    $0x2c,%eax
64ac6a35:	0f 85 92 fb ff ff    	jne    64ac65cd <__decode_node+0x36d>
64ac6a3b:	8b 7c 24 70          	mov    0x70(%esp),%edi
64ac6a3f:	8b 6c 24 74          	mov    0x74(%esp),%ebp
64ac6a43:	eb 13                	jmp    64ac6a58 <__decode_node+0x7f8>
64ac6a45:	89 c6                	mov    %eax,%esi
64ac6a47:	8b 00                	mov    (%eax),%eax
64ac6a49:	c1 e8 08             	shr    $0x8,%eax
64ac6a4c:	83 e0 7f             	and    $0x7f,%eax
64ac6a4f:	83 f8 2c             	cmp    $0x2c,%eax
64ac6a52:	0f 85 75 fb ff ff    	jne    64ac65cd <__decode_node+0x36d>
64ac6a58:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac6a5c:	89 3c 24             	mov    %edi,(%esp)
64ac6a5f:	e8 fc f7 ff ff       	call   64ac6260 <__decode_node>
64ac6a64:	85 c0                	test   %eax,%eax
64ac6a66:	89 46 0c             	mov    %eax,0xc(%esi)
64ac6a69:	75 da                	jne    64ac6a45 <__decode_node+0x7e5>
64ac6a6b:	e9 5d fb ff ff       	jmp    64ac65cd <__decode_node+0x36d>
64ac6a70:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6a74:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
64ac6a7b:	00 
64ac6a7c:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac6a83:	00 
64ac6a84:	89 34 24             	mov    %esi,(%esp)
64ac6a87:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac6a8b:	e8 c0 e0 ff ff       	call   64ac4b50 <_mstream_read>
64ac6a90:	83 f8 04             	cmp    $0x4,%eax
64ac6a93:	0f 84 e4 00 00 00    	je     64ac6b7d <__decode_node+0x91d>
64ac6a99:	c7 05 04 32 ad 64 01 	movl   $0x1,0x64ad3204
64ac6aa0:	00 00 00 
64ac6aa3:	b8 01 00 00 00       	mov    $0x1,%eax
64ac6aa8:	31 c9                	xor    %ecx,%ecx
64ac6aaa:	89 4b 0c             	mov    %ecx,0xc(%ebx)
64ac6aad:	e9 21 f8 ff ff       	jmp    64ac62d3 <__decode_node+0x73>
64ac6ab2:	8b 4c 24 40          	mov    0x40(%esp),%ecx
64ac6ab6:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac6abb:	e9 b8 f9 ff ff       	jmp    64ac6478 <__decode_node+0x218>
64ac6ac0:	8b 44 24 40          	mov    0x40(%esp),%eax
64ac6ac4:	85 c0                	test   %eax,%eax
64ac6ac6:	0f 84 e1 00 00 00    	je     64ac6bad <__decode_node+0x94d>
64ac6acc:	89 44 24 24          	mov    %eax,0x24(%esp)
64ac6ad0:	83 c0 01             	add    $0x1,%eax
64ac6ad3:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
64ac6ada:	00 
64ac6adb:	89 04 24             	mov    %eax,(%esp)
64ac6ade:	e8 75 47 00 00       	call   64acb258 <_ruby_xmalloc2>
64ac6ae3:	8b 4c 24 24          	mov    0x24(%esp),%ecx
64ac6ae7:	89 43 04             	mov    %eax,0x4(%ebx)
64ac6aea:	ba 01 00 00 00       	mov    $0x1,%edx
64ac6aef:	85 c9                	test   %ecx,%ecx
64ac6af1:	89 08                	mov    %ecx,(%eax)
64ac6af3:	7e 33                	jle    64ac6b28 <__decode_node+0x8c8>
64ac6af5:	89 7c 24 28          	mov    %edi,0x28(%esp)
64ac6af9:	89 6c 24 2c          	mov    %ebp,0x2c(%esp)
64ac6afd:	89 d7                	mov    %edx,%edi
64ac6aff:	89 dd                	mov    %ebx,%ebp
64ac6b01:	8b 45 04             	mov    0x4(%ebp),%eax
64ac6b04:	8d 1c b8             	lea    (%eax,%edi,4),%ebx
64ac6b07:	8b 44 24 74          	mov    0x74(%esp),%eax
64ac6b0b:	83 c7 01             	add    $0x1,%edi
64ac6b0e:	89 04 24             	mov    %eax,(%esp)
64ac6b11:	e8 5a e8 ff ff       	call   64ac5370 <__decode_id>
64ac6b16:	39 7c 24 24          	cmp    %edi,0x24(%esp)
64ac6b1a:	89 03                	mov    %eax,(%ebx)
64ac6b1c:	7d e3                	jge    64ac6b01 <__decode_node+0x8a1>
64ac6b1e:	89 eb                	mov    %ebp,%ebx
64ac6b20:	8b 7c 24 28          	mov    0x28(%esp),%edi
64ac6b24:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
64ac6b28:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
64ac6b2f:	00 
64ac6b30:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64ac6b37:	00 
64ac6b38:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64ac6b3f:	00 
64ac6b40:	8b 43 04             	mov    0x4(%ebx),%eax
64ac6b43:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
64ac6b4a:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac6b4e:	e8 fd 47 00 00       	call   64acb350 <_rb_imemo_new>
64ac6b53:	a8 03                	test   $0x3,%al
64ac6b55:	0f 85 19 fd ff ff    	jne    64ac6874 <__decode_node+0x614>
64ac6b5b:	a9 fb ff ff ff       	test   $0xfffffffb,%eax
64ac6b60:	0f 84 0e fd ff ff    	je     64ac6874 <__decode_node+0x614>
64ac6b66:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac6b6a:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6b6e:	8b 00                	mov    (%eax),%eax
64ac6b70:	89 04 24             	mov    %eax,(%esp)
64ac6b73:	e8 e0 48 00 00       	call   64acb458 <_rb_ast_add_mark_object>
64ac6b78:	e9 f7 fc ff ff       	jmp    64ac6874 <__decode_node+0x614>
64ac6b7d:	8b 4c 24 40          	mov    0x40(%esp),%ecx
64ac6b81:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac6b86:	e9 1f ff ff ff       	jmp    64ac6aaa <__decode_node+0x84a>
64ac6b8b:	a9 fb ff ff ff       	test   $0xfffffffb,%eax
64ac6b90:	0f 84 d9 fd ff ff    	je     64ac696f <__decode_node+0x70f>
64ac6b96:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac6b9a:	8b 44 24 70          	mov    0x70(%esp),%eax
64ac6b9e:	8b 00                	mov    (%eax),%eax
64ac6ba0:	89 04 24             	mov    %eax,(%esp)
64ac6ba3:	e8 b0 48 00 00       	call   64acb458 <_rb_ast_add_mark_object>
64ac6ba8:	e9 c2 fd ff ff       	jmp    64ac696f <__decode_node+0x70f>
64ac6bad:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac6bb2:	e9 54 f8 ff ff       	jmp    64ac640b <__decode_node+0x1ab>
64ac6bb7:	b8 01 00 00 00       	mov    $0x1,%eax
64ac6bbc:	e9 de f6 ff ff       	jmp    64ac629f <__decode_node+0x3f>
64ac6bc1:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac6bc6:	31 db                	xor    %ebx,%ebx
64ac6bc8:	e9 06 f7 ff ff       	jmp    64ac62d3 <__decode_node+0x73>
64ac6bcd:	89 e8                	mov    %ebp,%eax
64ac6bcf:	83 e0 0f             	and    $0xf,%eax
64ac6bd2:	83 f8 02             	cmp    $0x2,%eax
64ac6bd5:	0f 84 d7 fc ff ff    	je     64ac68b2 <__decode_node+0x652>
64ac6bdb:	76 17                	jbe    64ac6bf4 <__decode_node+0x994>
64ac6bdd:	83 f8 03             	cmp    $0x3,%eax
64ac6be0:	0f 84 6f fc ff ff    	je     64ac6855 <__decode_node+0x5f5>
64ac6be6:	83 f8 05             	cmp    $0x5,%eax
64ac6be9:	0f 84 e4 f7 ff ff    	je     64ac63d3 <__decode_node+0x173>
64ac6bef:	e9 80 fc ff ff       	jmp    64ac6874 <__decode_node+0x614>
64ac6bf4:	83 e8 01             	sub    $0x1,%eax
64ac6bf7:	0f 84 8e fc ff ff    	je     64ac688b <__decode_node+0x62b>
64ac6bfd:	e9 72 fc ff ff       	jmp    64ac6874 <__decode_node+0x614>
64ac6c02:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac6c09:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac6c10 <_decode_check>:
64ac6c10:	a1 04 32 ad 64       	mov    0x64ad3204,%eax
64ac6c15:	85 c0                	test   %eax,%eax
64ac6c17:	75 02                	jne    64ac6c1b <_decode_check+0xb>
64ac6c19:	f3 c3                	repz ret
64ac6c1b:	83 ec 1c             	sub    $0x1c,%esp
64ac6c1e:	8b 04 85 c0 d0 ac 64 	mov    0x64acd0c0(,%eax,4),%eax
64ac6c25:	c7 04 24 7c f2 ac 64 	movl   $0x64acf27c,(%esp)
64ac6c2c:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac6c30:	e8 83 47 00 00       	call   64acb3b8 <_rb_fatal>
64ac6c35:	90                   	nop
64ac6c36:	90                   	nop
64ac6c37:	90                   	nop
64ac6c38:	90                   	nop
64ac6c39:	90                   	nop
64ac6c3a:	90                   	nop
64ac6c3b:	90                   	nop
64ac6c3c:	90                   	nop
64ac6c3d:	90                   	nop
64ac6c3e:	90                   	nop
64ac6c3f:	90                   	nop

64ac6c40 <__base64_encodesize>:
64ac6c40:	8b 44 24 04          	mov    0x4(%esp),%eax
64ac6c44:	b9 ab aa aa aa       	mov    $0xaaaaaaab,%ecx
64ac6c49:	8d 50 ff             	lea    -0x1(%eax),%edx
64ac6c4c:	89 d0                	mov    %edx,%eax
64ac6c4e:	f7 e1                	mul    %ecx
64ac6c50:	d1 ea                	shr    %edx
64ac6c52:	8d 04 95 04 00 00 00 	lea    0x4(,%edx,4),%eax
64ac6c59:	c3                   	ret
64ac6c5a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

64ac6c60 <__base64_decodesize>:
64ac6c60:	8b 44 24 04          	mov    0x4(%esp),%eax
64ac6c64:	c1 e8 02             	shr    $0x2,%eax
64ac6c67:	8d 04 40             	lea    (%eax,%eax,2),%eax
64ac6c6a:	c3                   	ret
64ac6c6b:	90                   	nop
64ac6c6c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64ac6c70 <__base64_encode>:
64ac6c70:	55                   	push   %ebp
64ac6c71:	57                   	push   %edi
64ac6c72:	ba ab aa aa aa       	mov    $0xaaaaaaab,%edx
64ac6c77:	56                   	push   %esi
64ac6c78:	53                   	push   %ebx
64ac6c79:	89 d0                	mov    %edx,%eax
64ac6c7b:	83 ec 1c             	sub    $0x1c,%esp
64ac6c7e:	f7 64 24 38          	mull   0x38(%esp)
64ac6c82:	8b 74 24 34          	mov    0x34(%esp),%esi
64ac6c86:	d1 ea                	shr    %edx
64ac6c88:	8d 04 52             	lea    (%edx,%edx,2),%eax
64ac6c8b:	89 c7                	mov    %eax,%edi
64ac6c8d:	2b 7c 24 38          	sub    0x38(%esp),%edi
64ac6c91:	89 44 24 10          	mov    %eax,0x10(%esp)
64ac6c95:	89 7c 24 14          	mov    %edi,0x14(%esp)
64ac6c99:	83 c7 03             	add    $0x3,%edi
64ac6c9c:	85 c0                	test   %eax,%eax
64ac6c9e:	89 7c 24 18          	mov    %edi,0x18(%esp)
64ac6ca2:	b8 00 00 00 00       	mov    $0x0,%eax
64ac6ca7:	bf 00 00 00 00       	mov    $0x0,%edi
64ac6cac:	0f 84 80 00 00 00    	je     64ac6d32 <__base64_encode+0xc2>
64ac6cb2:	8b 5c 24 30          	mov    0x30(%esp),%ebx
64ac6cb6:	0f b6 0c 3b          	movzbl (%ebx,%edi,1),%ecx
64ac6cba:	0f b6 5c 3b 01       	movzbl 0x1(%ebx,%edi,1),%ebx
64ac6cbf:	89 ca                	mov    %ecx,%edx
64ac6cc1:	88 1c 24             	mov    %bl,(%esp)
64ac6cc4:	8b 5c 24 30          	mov    0x30(%esp),%ebx
64ac6cc8:	c0 ea 02             	shr    $0x2,%dl
64ac6ccb:	c1 e1 04             	shl    $0x4,%ecx
64ac6cce:	0f b6 ea             	movzbl %dl,%ebp
64ac6cd1:	83 e1 30             	and    $0x30,%ecx
64ac6cd4:	0f b6 95 20 f5 ac 64 	movzbl 0x64acf520(%ebp),%edx
64ac6cdb:	0f b6 5c 3b 02       	movzbl 0x2(%ebx,%edi,1),%ebx
64ac6ce0:	83 c7 03             	add    $0x3,%edi
64ac6ce3:	88 14 06             	mov    %dl,(%esi,%eax,1)
64ac6ce6:	0f b6 14 24          	movzbl (%esp),%edx
64ac6cea:	c0 ea 04             	shr    $0x4,%dl
64ac6ced:	0f b6 ea             	movzbl %dl,%ebp
64ac6cf0:	8b 14 24             	mov    (%esp),%edx
64ac6cf3:	09 e9                	or     %ebp,%ecx
64ac6cf5:	0f b6 89 20 f5 ac 64 	movzbl 0x64acf520(%ecx),%ecx
64ac6cfc:	c1 e2 02             	shl    $0x2,%edx
64ac6cff:	83 e2 3c             	and    $0x3c,%edx
64ac6d02:	88 4c 06 01          	mov    %cl,0x1(%esi,%eax,1)
64ac6d06:	89 d9                	mov    %ebx,%ecx
64ac6d08:	83 e3 3f             	and    $0x3f,%ebx
64ac6d0b:	c0 e9 06             	shr    $0x6,%cl
64ac6d0e:	0f b6 c9             	movzbl %cl,%ecx
64ac6d11:	09 ca                	or     %ecx,%edx
64ac6d13:	0f b6 92 20 f5 ac 64 	movzbl 0x64acf520(%edx),%edx
64ac6d1a:	88 54 06 02          	mov    %dl,0x2(%esi,%eax,1)
64ac6d1e:	0f b6 93 20 f5 ac 64 	movzbl 0x64acf520(%ebx),%edx
64ac6d25:	88 54 06 03          	mov    %dl,0x3(%esi,%eax,1)
64ac6d29:	83 c0 04             	add    $0x4,%eax
64ac6d2c:	39 7c 24 10          	cmp    %edi,0x10(%esp)
64ac6d30:	77 80                	ja     64ac6cb2 <__base64_encode+0x42>
64ac6d32:	39 7c 24 38          	cmp    %edi,0x38(%esp)
64ac6d36:	76 51                	jbe    64ac6d89 <__base64_encode+0x119>
64ac6d38:	8d 57 01             	lea    0x1(%edi),%edx
64ac6d3b:	39 54 24 38          	cmp    %edx,0x38(%esp)
64ac6d3f:	8b 5c 24 30          	mov    0x30(%esp),%ebx
64ac6d43:	0f b6 1c 3b          	movzbl (%ebx,%edi,1),%ebx
64ac6d47:	77 6a                	ja     64ac6db3 <__base64_encode+0x143>
64ac6d49:	bd 41 00 00 00       	mov    $0x41,%ebp
64ac6d4e:	bf 41 00 00 00       	mov    $0x41,%edi
64ac6d53:	31 c9                	xor    %ecx,%ecx
64ac6d55:	89 da                	mov    %ebx,%edx
64ac6d57:	c1 e3 04             	shl    $0x4,%ebx
64ac6d5a:	c0 ea 02             	shr    $0x2,%dl
64ac6d5d:	83 e3 30             	and    $0x30,%ebx
64ac6d60:	0f b6 d2             	movzbl %dl,%edx
64ac6d63:	09 cb                	or     %ecx,%ebx
64ac6d65:	0f b6 92 20 f5 ac 64 	movzbl 0x64acf520(%edx),%edx
64ac6d6c:	88 14 06             	mov    %dl,(%esi,%eax,1)
64ac6d6f:	0f b6 93 20 f5 ac 64 	movzbl 0x64acf520(%ebx),%edx
64ac6d76:	89 fb                	mov    %edi,%ebx
64ac6d78:	88 5c 06 02          	mov    %bl,0x2(%esi,%eax,1)
64ac6d7c:	89 eb                	mov    %ebp,%ebx
64ac6d7e:	88 5c 06 03          	mov    %bl,0x3(%esi,%eax,1)
64ac6d82:	88 54 06 01          	mov    %dl,0x1(%esi,%eax,1)
64ac6d86:	83 c0 04             	add    $0x4,%eax
64ac6d89:	8b 54 24 14          	mov    0x14(%esp),%edx
64ac6d8d:	83 c2 02             	add    $0x2,%edx
64ac6d90:	83 fa 01             	cmp    $0x1,%edx
64ac6d93:	77 16                	ja     64ac6dab <__base64_encode+0x13b>
64ac6d95:	8b 7c 24 18          	mov    0x18(%esp),%edi
64ac6d99:	89 c2                	mov    %eax,%edx
64ac6d9b:	29 fa                	sub    %edi,%edx
64ac6d9d:	83 ff 01             	cmp    $0x1,%edi
64ac6da0:	c6 04 16 3d          	movb   $0x3d,(%esi,%edx,1)
64ac6da4:	74 05                	je     64ac6dab <__base64_encode+0x13b>
64ac6da6:	c6 44 06 ff 3d       	movb   $0x3d,-0x1(%esi,%eax,1)
64ac6dab:	83 c4 1c             	add    $0x1c,%esp
64ac6dae:	5b                   	pop    %ebx
64ac6daf:	5e                   	pop    %esi
64ac6db0:	5f                   	pop    %edi
64ac6db1:	5d                   	pop    %ebp
64ac6db2:	c3                   	ret
64ac6db3:	8d 4f 02             	lea    0x2(%edi),%ecx
64ac6db6:	39 4c 24 38          	cmp    %ecx,0x38(%esp)
64ac6dba:	8b 54 24 30          	mov    0x30(%esp),%edx
64ac6dbe:	0f b6 54 3a 01       	movzbl 0x1(%edx,%edi,1),%edx
64ac6dc3:	76 3f                	jbe    64ac6e04 <__base64_encode+0x194>
64ac6dc5:	8b 4c 24 30          	mov    0x30(%esp),%ecx
64ac6dc9:	0f b6 6c 39 02       	movzbl 0x2(%ecx,%edi,1),%ebp
64ac6dce:	89 d1                	mov    %edx,%ecx
64ac6dd0:	c1 e2 02             	shl    $0x2,%edx
64ac6dd3:	83 e2 3c             	and    $0x3c,%edx
64ac6dd6:	c0 e9 04             	shr    $0x4,%cl
64ac6dd9:	89 14 24             	mov    %edx,(%esp)
64ac6ddc:	0f b6 c9             	movzbl %cl,%ecx
64ac6ddf:	89 ea                	mov    %ebp,%edx
64ac6de1:	c0 ea 06             	shr    $0x6,%dl
64ac6de4:	0f b6 fa             	movzbl %dl,%edi
64ac6de7:	8b 14 24             	mov    (%esp),%edx
64ac6dea:	09 fa                	or     %edi,%edx
64ac6dec:	0f b6 ba 20 f5 ac 64 	movzbl 0x64acf520(%edx),%edi
64ac6df3:	89 ea                	mov    %ebp,%edx
64ac6df5:	83 e2 3f             	and    $0x3f,%edx
64ac6df8:	0f b6 aa 20 f5 ac 64 	movzbl 0x64acf520(%edx),%ebp
64ac6dff:	e9 51 ff ff ff       	jmp    64ac6d55 <__base64_encode+0xe5>
64ac6e04:	89 d1                	mov    %edx,%ecx
64ac6e06:	c1 e2 02             	shl    $0x2,%edx
64ac6e09:	bd 41 00 00 00       	mov    $0x41,%ebp
64ac6e0e:	c0 e9 04             	shr    $0x4,%cl
64ac6e11:	83 e2 3c             	and    $0x3c,%edx
64ac6e14:	0f b6 c9             	movzbl %cl,%ecx
64ac6e17:	0f b6 ba 20 f5 ac 64 	movzbl 0x64acf520(%edx),%edi
64ac6e1e:	e9 32 ff ff ff       	jmp    64ac6d55 <__base64_encode+0xe5>
64ac6e23:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac6e29:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac6e30 <__base64_decode>:
64ac6e30:	55                   	push   %ebp
64ac6e31:	57                   	push   %edi
64ac6e32:	56                   	push   %esi
64ac6e33:	53                   	push   %ebx
64ac6e34:	83 ec 04             	sub    $0x4,%esp
64ac6e37:	8b 44 24 20          	mov    0x20(%esp),%eax
64ac6e3b:	8b 7c 24 18          	mov    0x18(%esp),%edi
64ac6e3f:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
64ac6e43:	83 e0 fc             	and    $0xfffffffc,%eax
64ac6e46:	89 04 24             	mov    %eax,(%esp)
64ac6e49:	b8 00 00 00 00       	mov    $0x0,%eax
64ac6e4e:	0f 84 8d 00 00 00    	je     64ac6ee1 <__base64_decode+0xb1>
64ac6e54:	31 f6                	xor    %esi,%esi
64ac6e56:	eb 0a                	jmp    64ac6e62 <__base64_decode+0x32>
64ac6e58:	90                   	nop
64ac6e59:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac6e60:	89 d6                	mov    %edx,%esi
64ac6e62:	0f be 54 37 01       	movsbl 0x1(%edi,%esi,1),%edx
64ac6e67:	8b 1c 95 20 f3 ac 64 	mov    0x64acf320(,%edx,4),%ebx
64ac6e6e:	0f be 14 37          	movsbl (%edi,%esi,1),%edx
64ac6e72:	89 d9                	mov    %ebx,%ecx
64ac6e74:	c1 e3 04             	shl    $0x4,%ebx
64ac6e77:	8b 14 95 20 f3 ac 64 	mov    0x64acf320(,%edx,4),%edx
64ac6e7e:	c1 e9 04             	shr    $0x4,%ecx
64ac6e81:	c1 e2 02             	shl    $0x2,%edx
64ac6e84:	09 ca                	or     %ecx,%edx
64ac6e86:	88 54 05 00          	mov    %dl,0x0(%ebp,%eax,1)
64ac6e8a:	0f be 54 37 02       	movsbl 0x2(%edi,%esi,1),%edx
64ac6e8f:	8b 14 95 20 f3 ac 64 	mov    0x64acf320(,%edx,4),%edx
64ac6e96:	89 d1                	mov    %edx,%ecx
64ac6e98:	c1 e2 06             	shl    $0x6,%edx
64ac6e9b:	c1 e9 02             	shr    $0x2,%ecx
64ac6e9e:	83 e1 0f             	and    $0xf,%ecx
64ac6ea1:	09 cb                	or     %ecx,%ebx
64ac6ea3:	88 5c 05 01          	mov    %bl,0x1(%ebp,%eax,1)
64ac6ea7:	0f be 4c 37 03       	movsbl 0x3(%edi,%esi,1),%ecx
64ac6eac:	0a 14 8d 20 f3 ac 64 	or     0x64acf320(,%ecx,4),%dl
64ac6eb3:	88 54 05 02          	mov    %dl,0x2(%ebp,%eax,1)
64ac6eb7:	8d 56 04             	lea    0x4(%esi),%edx
64ac6eba:	83 c0 03             	add    $0x3,%eax
64ac6ebd:	39 14 24             	cmp    %edx,(%esp)
64ac6ec0:	77 9e                	ja     64ac6e60 <__base64_decode+0x30>
64ac6ec2:	83 c6 03             	add    $0x3,%esi
64ac6ec5:	80 3c 37 3d          	cmpb   $0x3d,(%edi,%esi,1)
64ac6ec9:	75 0e                	jne    64ac6ed9 <__base64_decode+0xa9>
64ac6ecb:	29 c6                	sub    %eax,%esi
64ac6ecd:	01 fe                	add    %edi,%esi
64ac6ecf:	90                   	nop
64ac6ed0:	83 e8 01             	sub    $0x1,%eax
64ac6ed3:	80 3c 06 3d          	cmpb   $0x3d,(%esi,%eax,1)
64ac6ed7:	74 f7                	je     64ac6ed0 <__base64_decode+0xa0>
64ac6ed9:	83 c4 04             	add    $0x4,%esp
64ac6edc:	5b                   	pop    %ebx
64ac6edd:	5e                   	pop    %esi
64ac6ede:	5f                   	pop    %edi
64ac6edf:	5d                   	pop    %ebp
64ac6ee0:	c3                   	ret
64ac6ee1:	be ff ff ff ff       	mov    $0xffffffff,%esi
64ac6ee6:	eb dd                	jmp    64ac6ec5 <__base64_decode+0x95>
64ac6ee8:	90                   	nop
64ac6ee9:	90                   	nop
64ac6eea:	90                   	nop
64ac6eeb:	90                   	nop
64ac6eec:	90                   	nop
64ac6eed:	90                   	nop
64ac6eee:	90                   	nop
64ac6eef:	90                   	nop

64ac6ef0 <_bf_init>:
64ac6ef0:	55                   	push   %ebp
64ac6ef1:	57                   	push   %edi
64ac6ef2:	ba 80 f5 ac 64       	mov    $0x64acf580,%edx
64ac6ef7:	56                   	push   %esi
64ac6ef8:	53                   	push   %ebx
64ac6ef9:	83 ec 04             	sub    $0x4,%esp
64ac6efc:	8b 44 24 18          	mov    0x18(%esp),%eax
64ac6f00:	8b 6c 24 20          	mov    0x20(%esp),%ebp
64ac6f04:	8d 70 48             	lea    0x48(%eax),%esi
64ac6f07:	89 34 24             	mov    %esi,(%esp)
64ac6f0a:	89 f3                	mov    %esi,%ebx
64ac6f0c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac6f10:	8b 0a                	mov    (%edx),%ecx
64ac6f12:	8d 7b 04             	lea    0x4(%ebx),%edi
64ac6f15:	89 d6                	mov    %edx,%esi
64ac6f17:	81 c2 00 04 00 00    	add    $0x400,%edx
64ac6f1d:	83 e7 fc             	and    $0xfffffffc,%edi
64ac6f20:	89 0b                	mov    %ecx,(%ebx)
64ac6f22:	8b 4a fc             	mov    -0x4(%edx),%ecx
64ac6f25:	89 8b fc 03 00 00    	mov    %ecx,0x3fc(%ebx)
64ac6f2b:	89 d9                	mov    %ebx,%ecx
64ac6f2d:	81 c3 00 04 00 00    	add    $0x400,%ebx
64ac6f33:	29 f9                	sub    %edi,%ecx
64ac6f35:	29 ce                	sub    %ecx,%esi
64ac6f37:	81 c1 00 04 00 00    	add    $0x400,%ecx
64ac6f3d:	c1 e9 02             	shr    $0x2,%ecx
64ac6f40:	81 fa 80 05 ad 64    	cmp    $0x64ad0580,%edx
64ac6f46:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
64ac6f48:	75 c6                	jne    64ac6f10 <_bf_init+0x20>
64ac6f4a:	31 f6                	xor    %esi,%esi
64ac6f4c:	89 44 24 18          	mov    %eax,0x18(%esp)
64ac6f50:	8d 79 01             	lea    0x1(%ecx),%edi
64ac6f53:	8d 59 02             	lea    0x2(%ecx),%ebx
64ac6f56:	ba 01 00 00 00       	mov    $0x1,%edx
64ac6f5b:	b8 01 00 00 00       	mov    $0x1,%eax
64ac6f60:	39 fd                	cmp    %edi,%ebp
64ac6f62:	0f 4e da             	cmovle %edx,%ebx
64ac6f65:	8d 53 01             	lea    0x1(%ebx),%edx
64ac6f68:	39 dd                	cmp    %ebx,%ebp
64ac6f6a:	0f 4e d0             	cmovle %eax,%edx
64ac6f6d:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64ac6f71:	0f b6 0c 08          	movzbl (%eax,%ecx,1),%ecx
64ac6f75:	b8 00 00 00 00       	mov    $0x0,%eax
64ac6f7a:	c1 e1 08             	shl    $0x8,%ecx
64ac6f7d:	39 fd                	cmp    %edi,%ebp
64ac6f7f:	0f 4e f8             	cmovle %eax,%edi
64ac6f82:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64ac6f86:	0f b6 3c 38          	movzbl (%eax,%edi,1),%edi
64ac6f8a:	b8 01 00 00 00       	mov    $0x1,%eax
64ac6f8f:	09 cf                	or     %ecx,%edi
64ac6f91:	8d 4a 01             	lea    0x1(%edx),%ecx
64ac6f94:	c1 e7 08             	shl    $0x8,%edi
64ac6f97:	39 d5                	cmp    %edx,%ebp
64ac6f99:	0f 4e c8             	cmovle %eax,%ecx
64ac6f9c:	39 dd                	cmp    %ebx,%ebp
64ac6f9e:	b8 00 00 00 00       	mov    $0x0,%eax
64ac6fa3:	0f 4e d8             	cmovle %eax,%ebx
64ac6fa6:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64ac6faa:	0f b6 1c 18          	movzbl (%eax,%ebx,1),%ebx
64ac6fae:	b8 00 00 00 00       	mov    $0x0,%eax
64ac6fb3:	09 fb                	or     %edi,%ebx
64ac6fb5:	c1 e3 08             	shl    $0x8,%ebx
64ac6fb8:	39 cd                	cmp    %ecx,%ebp
64ac6fba:	0f 4e c8             	cmovle %eax,%ecx
64ac6fbd:	39 d5                	cmp    %edx,%ebp
64ac6fbf:	0f 4e d0             	cmovle %eax,%edx
64ac6fc2:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64ac6fc6:	0f b6 14 10          	movzbl (%eax,%edx,1),%edx
64ac6fca:	8b 44 24 18          	mov    0x18(%esp),%eax
64ac6fce:	09 d3                	or     %edx,%ebx
64ac6fd0:	33 9e 80 05 ad 64    	xor    0x64ad0580(%esi),%ebx
64ac6fd6:	89 1c 30             	mov    %ebx,(%eax,%esi,1)
64ac6fd9:	83 c6 04             	add    $0x4,%esi
64ac6fdc:	83 fe 48             	cmp    $0x48,%esi
64ac6fdf:	0f 85 6b ff ff ff    	jne    64ac6f50 <_bf_init+0x60>
64ac6fe5:	89 c6                	mov    %eax,%esi
64ac6fe7:	31 ed                	xor    %ebp,%ebp
64ac6fe9:	31 d2                	xor    %edx,%edx
64ac6feb:	90                   	nop
64ac6fec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac6ff0:	33 10                	xor    (%eax),%edx
64ac6ff2:	89 d1                	mov    %edx,%ecx
64ac6ff4:	89 d3                	mov    %edx,%ebx
64ac6ff6:	c1 e9 10             	shr    $0x10,%ecx
64ac6ff9:	c1 eb 18             	shr    $0x18,%ebx
64ac6ffc:	0f b6 c9             	movzbl %cl,%ecx
64ac6fff:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac7003:	03 9c 88 48 04 00 00 	add    0x448(%eax,%ecx,4),%ebx
64ac700a:	0f b6 ce             	movzbl %dh,%ecx
64ac700d:	33 9c 88 48 08 00 00 	xor    0x848(%eax,%ecx,4),%ebx
64ac7014:	0f b6 ca             	movzbl %dl,%ecx
64ac7017:	33 50 08             	xor    0x8(%eax),%edx
64ac701a:	03 9c 88 48 0c 00 00 	add    0xc48(%eax,%ecx,4),%ebx
64ac7021:	33 58 04             	xor    0x4(%eax),%ebx
64ac7024:	31 eb                	xor    %ebp,%ebx
64ac7026:	89 d9                	mov    %ebx,%ecx
64ac7028:	c1 e9 10             	shr    $0x10,%ecx
64ac702b:	0f b6 f9             	movzbl %cl,%edi
64ac702e:	89 d9                	mov    %ebx,%ecx
64ac7030:	c1 e9 18             	shr    $0x18,%ecx
64ac7033:	8b 4c 88 48          	mov    0x48(%eax,%ecx,4),%ecx
64ac7037:	03 8c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ecx
64ac703e:	0f b6 ff             	movzbl %bh,%edi
64ac7041:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
64ac7048:	0f b6 fb             	movzbl %bl,%edi
64ac704b:	33 58 0c             	xor    0xc(%eax),%ebx
64ac704e:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
64ac7055:	31 d1                	xor    %edx,%ecx
64ac7057:	89 ca                	mov    %ecx,%edx
64ac7059:	c1 ea 10             	shr    $0x10,%edx
64ac705c:	0f b6 fa             	movzbl %dl,%edi
64ac705f:	89 ca                	mov    %ecx,%edx
64ac7061:	c1 ea 18             	shr    $0x18,%edx
64ac7064:	8b 54 90 48          	mov    0x48(%eax,%edx,4),%edx
64ac7068:	03 94 b8 48 04 00 00 	add    0x448(%eax,%edi,4),%edx
64ac706f:	0f b6 fd             	movzbl %ch,%edi
64ac7072:	33 94 b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%edx
64ac7079:	0f b6 f9             	movzbl %cl,%edi
64ac707c:	33 48 10             	xor    0x10(%eax),%ecx
64ac707f:	03 94 b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%edx
64ac7086:	31 da                	xor    %ebx,%edx
64ac7088:	89 d3                	mov    %edx,%ebx
64ac708a:	c1 eb 10             	shr    $0x10,%ebx
64ac708d:	0f b6 fb             	movzbl %bl,%edi
64ac7090:	89 d3                	mov    %edx,%ebx
64ac7092:	c1 eb 18             	shr    $0x18,%ebx
64ac7095:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac7099:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac70a0:	0f b6 fe             	movzbl %dh,%edi
64ac70a3:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac70aa:	0f b6 fa             	movzbl %dl,%edi
64ac70ad:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac70b4:	31 d9                	xor    %ebx,%ecx
64ac70b6:	89 cb                	mov    %ecx,%ebx
64ac70b8:	c1 eb 10             	shr    $0x10,%ebx
64ac70bb:	0f b6 fb             	movzbl %bl,%edi
64ac70be:	89 cb                	mov    %ecx,%ebx
64ac70c0:	c1 eb 18             	shr    $0x18,%ebx
64ac70c3:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac70c7:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac70ce:	0f b6 fd             	movzbl %ch,%edi
64ac70d1:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac70d8:	0f b6 f9             	movzbl %cl,%edi
64ac70db:	33 50 14             	xor    0x14(%eax),%edx
64ac70de:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac70e5:	33 48 18             	xor    0x18(%eax),%ecx
64ac70e8:	31 da                	xor    %ebx,%edx
64ac70ea:	89 d3                	mov    %edx,%ebx
64ac70ec:	c1 eb 10             	shr    $0x10,%ebx
64ac70ef:	0f b6 fb             	movzbl %bl,%edi
64ac70f2:	89 d3                	mov    %edx,%ebx
64ac70f4:	c1 eb 18             	shr    $0x18,%ebx
64ac70f7:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac70fb:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac7102:	0f b6 fe             	movzbl %dh,%edi
64ac7105:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac710c:	0f b6 fa             	movzbl %dl,%edi
64ac710f:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac7116:	31 d9                	xor    %ebx,%ecx
64ac7118:	89 cb                	mov    %ecx,%ebx
64ac711a:	c1 eb 10             	shr    $0x10,%ebx
64ac711d:	0f b6 fb             	movzbl %bl,%edi
64ac7120:	89 cb                	mov    %ecx,%ebx
64ac7122:	c1 eb 18             	shr    $0x18,%ebx
64ac7125:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac7129:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac7130:	0f b6 fd             	movzbl %ch,%edi
64ac7133:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac713a:	0f b6 f9             	movzbl %cl,%edi
64ac713d:	33 50 1c             	xor    0x1c(%eax),%edx
64ac7140:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac7147:	33 48 20             	xor    0x20(%eax),%ecx
64ac714a:	31 da                	xor    %ebx,%edx
64ac714c:	89 d3                	mov    %edx,%ebx
64ac714e:	c1 eb 10             	shr    $0x10,%ebx
64ac7151:	0f b6 fb             	movzbl %bl,%edi
64ac7154:	89 d3                	mov    %edx,%ebx
64ac7156:	c1 eb 18             	shr    $0x18,%ebx
64ac7159:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac715d:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac7164:	0f b6 fe             	movzbl %dh,%edi
64ac7167:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac716e:	0f b6 fa             	movzbl %dl,%edi
64ac7171:	33 50 24             	xor    0x24(%eax),%edx
64ac7174:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac717b:	31 d9                	xor    %ebx,%ecx
64ac717d:	89 cb                	mov    %ecx,%ebx
64ac717f:	c1 eb 10             	shr    $0x10,%ebx
64ac7182:	0f b6 fb             	movzbl %bl,%edi
64ac7185:	89 cb                	mov    %ecx,%ebx
64ac7187:	c1 eb 18             	shr    $0x18,%ebx
64ac718a:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac718e:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac7195:	0f b6 fd             	movzbl %ch,%edi
64ac7198:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac719f:	0f b6 f9             	movzbl %cl,%edi
64ac71a2:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac71a9:	31 da                	xor    %ebx,%edx
64ac71ab:	89 d3                	mov    %edx,%ebx
64ac71ad:	c1 eb 10             	shr    $0x10,%ebx
64ac71b0:	33 48 28             	xor    0x28(%eax),%ecx
64ac71b3:	0f b6 fb             	movzbl %bl,%edi
64ac71b6:	89 d3                	mov    %edx,%ebx
64ac71b8:	c1 eb 18             	shr    $0x18,%ebx
64ac71bb:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac71bf:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac71c6:	0f b6 fe             	movzbl %dh,%edi
64ac71c9:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac71d0:	0f b6 fa             	movzbl %dl,%edi
64ac71d3:	33 50 2c             	xor    0x2c(%eax),%edx
64ac71d6:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac71dd:	31 d9                	xor    %ebx,%ecx
64ac71df:	89 cb                	mov    %ecx,%ebx
64ac71e1:	c1 eb 10             	shr    $0x10,%ebx
64ac71e4:	0f b6 fb             	movzbl %bl,%edi
64ac71e7:	89 cb                	mov    %ecx,%ebx
64ac71e9:	c1 eb 18             	shr    $0x18,%ebx
64ac71ec:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac71f0:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac71f7:	0f b6 fd             	movzbl %ch,%edi
64ac71fa:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac7201:	0f b6 f9             	movzbl %cl,%edi
64ac7204:	33 48 30             	xor    0x30(%eax),%ecx
64ac7207:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac720e:	31 da                	xor    %ebx,%edx
64ac7210:	89 d3                	mov    %edx,%ebx
64ac7212:	c1 eb 10             	shr    $0x10,%ebx
64ac7215:	0f b6 fb             	movzbl %bl,%edi
64ac7218:	89 d3                	mov    %edx,%ebx
64ac721a:	c1 eb 18             	shr    $0x18,%ebx
64ac721d:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac7221:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac7228:	0f b6 fe             	movzbl %dh,%edi
64ac722b:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac7232:	0f b6 fa             	movzbl %dl,%edi
64ac7235:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac723c:	31 d9                	xor    %ebx,%ecx
64ac723e:	89 cb                	mov    %ecx,%ebx
64ac7240:	c1 eb 10             	shr    $0x10,%ebx
64ac7243:	0f b6 fb             	movzbl %bl,%edi
64ac7246:	89 cb                	mov    %ecx,%ebx
64ac7248:	c1 eb 18             	shr    $0x18,%ebx
64ac724b:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac724f:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac7256:	0f b6 fd             	movzbl %ch,%edi
64ac7259:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac7260:	0f b6 f9             	movzbl %cl,%edi
64ac7263:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac726a:	33 50 34             	xor    0x34(%eax),%edx
64ac726d:	31 da                	xor    %ebx,%edx
64ac726f:	89 d3                	mov    %edx,%ebx
64ac7271:	c1 eb 10             	shr    $0x10,%ebx
64ac7274:	0f b6 fb             	movzbl %bl,%edi
64ac7277:	89 d3                	mov    %edx,%ebx
64ac7279:	c1 eb 18             	shr    $0x18,%ebx
64ac727c:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac7280:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac7287:	0f b6 fe             	movzbl %dh,%edi
64ac728a:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac7291:	0f b6 fa             	movzbl %dl,%edi
64ac7294:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac729b:	33 48 38             	xor    0x38(%eax),%ecx
64ac729e:	83 c6 08             	add    $0x8,%esi
64ac72a1:	33 50 3c             	xor    0x3c(%eax),%edx
64ac72a4:	31 d9                	xor    %ebx,%ecx
64ac72a6:	89 cb                	mov    %ecx,%ebx
64ac72a8:	c1 eb 10             	shr    $0x10,%ebx
64ac72ab:	0f b6 fb             	movzbl %bl,%edi
64ac72ae:	89 cb                	mov    %ecx,%ebx
64ac72b0:	c1 eb 18             	shr    $0x18,%ebx
64ac72b3:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac72b7:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac72be:	0f b6 fd             	movzbl %ch,%edi
64ac72c1:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac72c8:	0f b6 f9             	movzbl %cl,%edi
64ac72cb:	33 48 40             	xor    0x40(%eax),%ecx
64ac72ce:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac72d5:	31 da                	xor    %ebx,%edx
64ac72d7:	89 d3                	mov    %edx,%ebx
64ac72d9:	c1 eb 10             	shr    $0x10,%ebx
64ac72dc:	0f b6 fb             	movzbl %bl,%edi
64ac72df:	89 d3                	mov    %edx,%ebx
64ac72e1:	c1 eb 18             	shr    $0x18,%ebx
64ac72e4:	8b 5c 98 48          	mov    0x48(%eax,%ebx,4),%ebx
64ac72e8:	03 9c b8 48 04 00 00 	add    0x448(%eax,%edi,4),%ebx
64ac72ef:	0f b6 fe             	movzbl %dh,%edi
64ac72f2:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
64ac72f9:	0f b6 fa             	movzbl %dl,%edi
64ac72fc:	33 50 44             	xor    0x44(%eax),%edx
64ac72ff:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
64ac7306:	89 56 f8             	mov    %edx,-0x8(%esi)
64ac7309:	31 cb                	xor    %ecx,%ebx
64ac730b:	89 5e fc             	mov    %ebx,-0x4(%esi)
64ac730e:	39 34 24             	cmp    %esi,(%esp)
64ac7311:	89 dd                	mov    %ebx,%ebp
64ac7313:	0f 85 d7 fc ff ff    	jne    64ac6ff0 <_bf_init+0x100>
64ac7319:	8d b8 48 10 00 00    	lea    0x1048(%eax),%edi
64ac731f:	8b 34 24             	mov    (%esp),%esi
64ac7322:	89 d9                	mov    %ebx,%ecx
64ac7324:	89 3c 24             	mov    %edi,(%esp)
64ac7327:	89 c7                	mov    %eax,%edi
64ac7329:	8d ae 00 04 00 00    	lea    0x400(%esi),%ebp
64ac732f:	89 d0                	mov    %edx,%eax
64ac7331:	33 07                	xor    (%edi),%eax
64ac7333:	89 c3                	mov    %eax,%ebx
64ac7335:	89 c2                	mov    %eax,%edx
64ac7337:	c1 eb 10             	shr    $0x10,%ebx
64ac733a:	c1 ea 18             	shr    $0x18,%edx
64ac733d:	0f b6 db             	movzbl %bl,%ebx
64ac7340:	8b 54 97 48          	mov    0x48(%edi,%edx,4),%edx
64ac7344:	03 94 9f 48 04 00 00 	add    0x448(%edi,%ebx,4),%edx
64ac734b:	0f b6 dc             	movzbl %ah,%ebx
64ac734e:	33 94 9f 48 08 00 00 	xor    0x848(%edi,%ebx,4),%edx
64ac7355:	0f b6 d8             	movzbl %al,%ebx
64ac7358:	33 47 08             	xor    0x8(%edi),%eax
64ac735b:	03 94 9f 48 0c 00 00 	add    0xc48(%edi,%ebx,4),%edx
64ac7362:	33 57 04             	xor    0x4(%edi),%edx
64ac7365:	31 ca                	xor    %ecx,%edx
64ac7367:	89 d1                	mov    %edx,%ecx
64ac7369:	89 d3                	mov    %edx,%ebx
64ac736b:	c1 e9 10             	shr    $0x10,%ecx
64ac736e:	c1 eb 18             	shr    $0x18,%ebx
64ac7371:	0f b6 c9             	movzbl %cl,%ecx
64ac7374:	8b 5c 9f 48          	mov    0x48(%edi,%ebx,4),%ebx
64ac7378:	03 9c 8f 48 04 00 00 	add    0x448(%edi,%ecx,4),%ebx
64ac737f:	0f b6 ce             	movzbl %dh,%ecx
64ac7382:	33 9c 8f 48 08 00 00 	xor    0x848(%edi,%ecx,4),%ebx
64ac7389:	0f b6 ca             	movzbl %dl,%ecx
64ac738c:	33 57 0c             	xor    0xc(%edi),%edx
64ac738f:	03 9c 8f 48 0c 00 00 	add    0xc48(%edi,%ecx,4),%ebx
64ac7396:	31 d8                	xor    %ebx,%eax
64ac7398:	89 c3                	mov    %eax,%ebx
64ac739a:	89 c1                	mov    %eax,%ecx
64ac739c:	c1 eb 10             	shr    $0x10,%ebx
64ac739f:	c1 e9 18             	shr    $0x18,%ecx
64ac73a2:	0f b6 db             	movzbl %bl,%ebx
64ac73a5:	8b 4c 8f 48          	mov    0x48(%edi,%ecx,4),%ecx
64ac73a9:	03 8c 9f 48 04 00 00 	add    0x448(%edi,%ebx,4),%ecx
64ac73b0:	0f b6 dc             	movzbl %ah,%ebx
64ac73b3:	33 8c 9f 48 08 00 00 	xor    0x848(%edi,%ebx,4),%ecx
64ac73ba:	0f b6 d8             	movzbl %al,%ebx
64ac73bd:	33 47 10             	xor    0x10(%edi),%eax
64ac73c0:	03 8c 9f 48 0c 00 00 	add    0xc48(%edi,%ebx,4),%ecx
64ac73c7:	31 ca                	xor    %ecx,%edx
64ac73c9:	89 d1                	mov    %edx,%ecx
64ac73cb:	89 d3                	mov    %edx,%ebx
64ac73cd:	c1 e9 10             	shr    $0x10,%ecx
64ac73d0:	c1 eb 18             	shr    $0x18,%ebx
64ac73d3:	0f b6 c9             	movzbl %cl,%ecx
64ac73d6:	8b 5c 9f 48          	mov    0x48(%edi,%ebx,4),%ebx
64ac73da:	03 9c 8f 48 04 00 00 	add    0x448(%edi,%ecx,4),%ebx
64ac73e1:	0f b6 ce             	movzbl %dh,%ecx
64ac73e4:	33 9c 8f 48 08 00 00 	xor    0x848(%edi,%ecx,4),%ebx
64ac73eb:	0f b6 ca             	movzbl %dl,%ecx
64ac73ee:	03 9c 8f 48 0c 00 00 	add    0xc48(%edi,%ecx,4),%ebx
64ac73f5:	31 c3                	xor    %eax,%ebx
64ac73f7:	89 d8                	mov    %ebx,%eax
64ac73f9:	89 d9                	mov    %ebx,%ecx
64ac73fb:	c1 e8 10             	shr    $0x10,%eax
64ac73fe:	c1 e9 18             	shr    $0x18,%ecx
64ac7401:	0f b6 c0             	movzbl %al,%eax
64ac7404:	8b 4c 8f 48          	mov    0x48(%edi,%ecx,4),%ecx
64ac7408:	03 8c 87 48 04 00 00 	add    0x448(%edi,%eax,4),%ecx
64ac740f:	0f b6 c7             	movzbl %bh,%eax
64ac7412:	33 8c 87 48 08 00 00 	xor    0x848(%edi,%eax,4),%ecx
64ac7419:	0f b6 c3             	movzbl %bl,%eax
64ac741c:	33 57 14             	xor    0x14(%edi),%edx
64ac741f:	03 8c 87 48 0c 00 00 	add    0xc48(%edi,%eax,4),%ecx
64ac7426:	33 5f 18             	xor    0x18(%edi),%ebx
64ac7429:	31 d1                	xor    %edx,%ecx
64ac742b:	89 ca                	mov    %ecx,%edx
64ac742d:	89 c8                	mov    %ecx,%eax
64ac742f:	c1 ea 10             	shr    $0x10,%edx
64ac7432:	c1 e8 18             	shr    $0x18,%eax
64ac7435:	0f b6 d2             	movzbl %dl,%edx
64ac7438:	8b 44 87 48          	mov    0x48(%edi,%eax,4),%eax
64ac743c:	03 84 97 48 04 00 00 	add    0x448(%edi,%edx,4),%eax
64ac7443:	0f b6 d5             	movzbl %ch,%edx
64ac7446:	33 84 97 48 08 00 00 	xor    0x848(%edi,%edx,4),%eax
64ac744d:	0f b6 d1             	movzbl %cl,%edx
64ac7450:	03 84 97 48 0c 00 00 	add    0xc48(%edi,%edx,4),%eax
64ac7457:	31 d8                	xor    %ebx,%eax
64ac7459:	89 c2                	mov    %eax,%edx
64ac745b:	89 c3                	mov    %eax,%ebx
64ac745d:	c1 ea 10             	shr    $0x10,%edx
64ac7460:	c1 eb 18             	shr    $0x18,%ebx
64ac7463:	0f b6 d2             	movzbl %dl,%edx
64ac7466:	8b 5c 9f 48          	mov    0x48(%edi,%ebx,4),%ebx
64ac746a:	03 9c 97 48 04 00 00 	add    0x448(%edi,%edx,4),%ebx
64ac7471:	0f b6 d4             	movzbl %ah,%edx
64ac7474:	33 4f 1c             	xor    0x1c(%edi),%ecx
64ac7477:	33 9c 97 48 08 00 00 	xor    0x848(%edi,%edx,4),%ebx
64ac747e:	0f b6 d0             	movzbl %al,%edx
64ac7481:	33 47 20             	xor    0x20(%edi),%eax
64ac7484:	03 9c 97 48 0c 00 00 	add    0xc48(%edi,%edx,4),%ebx
64ac748b:	31 cb                	xor    %ecx,%ebx
64ac748d:	89 d9                	mov    %ebx,%ecx
64ac748f:	89 da                	mov    %ebx,%edx
64ac7491:	c1 e9 10             	shr    $0x10,%ecx
64ac7494:	c1 ea 18             	shr    $0x18,%edx
64ac7497:	0f b6 c9             	movzbl %cl,%ecx
64ac749a:	8b 54 97 48          	mov    0x48(%edi,%edx,4),%edx
64ac749e:	03 94 8f 48 04 00 00 	add    0x448(%edi,%ecx,4),%edx
64ac74a5:	0f b6 cf             	movzbl %bh,%ecx
64ac74a8:	33 94 8f 48 08 00 00 	xor    0x848(%edi,%ecx,4),%edx
64ac74af:	0f b6 cb             	movzbl %bl,%ecx
64ac74b2:	33 5f 24             	xor    0x24(%edi),%ebx
64ac74b5:	03 94 8f 48 0c 00 00 	add    0xc48(%edi,%ecx,4),%edx
64ac74bc:	31 c2                	xor    %eax,%edx
64ac74be:	89 d0                	mov    %edx,%eax
64ac74c0:	89 d1                	mov    %edx,%ecx
64ac74c2:	c1 e8 10             	shr    $0x10,%eax
64ac74c5:	c1 e9 18             	shr    $0x18,%ecx
64ac74c8:	0f b6 c0             	movzbl %al,%eax
64ac74cb:	8b 4c 8f 48          	mov    0x48(%edi,%ecx,4),%ecx
64ac74cf:	03 8c 87 48 04 00 00 	add    0x448(%edi,%eax,4),%ecx
64ac74d6:	0f b6 c6             	movzbl %dh,%eax
64ac74d9:	33 8c 87 48 08 00 00 	xor    0x848(%edi,%eax,4),%ecx
64ac74e0:	0f b6 c2             	movzbl %dl,%eax
64ac74e3:	03 8c 87 48 0c 00 00 	add    0xc48(%edi,%eax,4),%ecx
64ac74ea:	31 d9                	xor    %ebx,%ecx
64ac74ec:	89 cb                	mov    %ecx,%ebx
64ac74ee:	89 c8                	mov    %ecx,%eax
64ac74f0:	c1 eb 10             	shr    $0x10,%ebx
64ac74f3:	c1 e8 18             	shr    $0x18,%eax
64ac74f6:	33 57 28             	xor    0x28(%edi),%edx
64ac74f9:	0f b6 db             	movzbl %bl,%ebx
64ac74fc:	8b 44 87 48          	mov    0x48(%edi,%eax,4),%eax
64ac7500:	03 84 9f 48 04 00 00 	add    0x448(%edi,%ebx,4),%eax
64ac7507:	0f b6 dd             	movzbl %ch,%ebx
64ac750a:	33 84 9f 48 08 00 00 	xor    0x848(%edi,%ebx,4),%eax
64ac7511:	0f b6 d9             	movzbl %cl,%ebx
64ac7514:	33 4f 2c             	xor    0x2c(%edi),%ecx
64ac7517:	03 84 9f 48 0c 00 00 	add    0xc48(%edi,%ebx,4),%eax
64ac751e:	31 d0                	xor    %edx,%eax
64ac7520:	89 c2                	mov    %eax,%edx
64ac7522:	89 c3                	mov    %eax,%ebx
64ac7524:	c1 ea 10             	shr    $0x10,%edx
64ac7527:	c1 eb 18             	shr    $0x18,%ebx
64ac752a:	0f b6 d2             	movzbl %dl,%edx
64ac752d:	8b 5c 9f 48          	mov    0x48(%edi,%ebx,4),%ebx
64ac7531:	03 9c 97 48 04 00 00 	add    0x448(%edi,%edx,4),%ebx
64ac7538:	0f b6 d4             	movzbl %ah,%edx
64ac753b:	33 9c 97 48 08 00 00 	xor    0x848(%edi,%edx,4),%ebx
64ac7542:	0f b6 d0             	movzbl %al,%edx
64ac7545:	33 47 30             	xor    0x30(%edi),%eax
64ac7548:	03 9c 97 48 0c 00 00 	add    0xc48(%edi,%edx,4),%ebx
64ac754f:	31 cb                	xor    %ecx,%ebx
64ac7551:	89 d9                	mov    %ebx,%ecx
64ac7553:	89 da                	mov    %ebx,%edx
64ac7555:	c1 e9 10             	shr    $0x10,%ecx
64ac7558:	c1 ea 18             	shr    $0x18,%edx
64ac755b:	0f b6 c9             	movzbl %cl,%ecx
64ac755e:	8b 54 97 48          	mov    0x48(%edi,%edx,4),%edx
64ac7562:	03 94 8f 48 04 00 00 	add    0x448(%edi,%ecx,4),%edx
64ac7569:	0f b6 cf             	movzbl %bh,%ecx
64ac756c:	33 94 8f 48 08 00 00 	xor    0x848(%edi,%ecx,4),%edx
64ac7573:	0f b6 cb             	movzbl %bl,%ecx
64ac7576:	03 94 8f 48 0c 00 00 	add    0xc48(%edi,%ecx,4),%edx
64ac757d:	31 c2                	xor    %eax,%edx
64ac757f:	89 d0                	mov    %edx,%eax
64ac7581:	89 d1                	mov    %edx,%ecx
64ac7583:	c1 e8 10             	shr    $0x10,%eax
64ac7586:	c1 e9 18             	shr    $0x18,%ecx
64ac7589:	0f b6 c0             	movzbl %al,%eax
64ac758c:	8b 4c 8f 48          	mov    0x48(%edi,%ecx,4),%ecx
64ac7590:	03 8c 87 48 04 00 00 	add    0x448(%edi,%eax,4),%ecx
64ac7597:	0f b6 c6             	movzbl %dh,%eax
64ac759a:	33 8c 87 48 08 00 00 	xor    0x848(%edi,%eax,4),%ecx
64ac75a1:	0f b6 c2             	movzbl %dl,%eax
64ac75a4:	03 8c 87 48 0c 00 00 	add    0xc48(%edi,%eax,4),%ecx
64ac75ab:	33 5f 34             	xor    0x34(%edi),%ebx
64ac75ae:	31 d9                	xor    %ebx,%ecx
64ac75b0:	89 cb                	mov    %ecx,%ebx
64ac75b2:	89 c8                	mov    %ecx,%eax
64ac75b4:	c1 eb 10             	shr    $0x10,%ebx
64ac75b7:	c1 e8 18             	shr    $0x18,%eax
64ac75ba:	0f b6 db             	movzbl %bl,%ebx
64ac75bd:	8b 44 87 48          	mov    0x48(%edi,%eax,4),%eax
64ac75c1:	03 84 9f 48 04 00 00 	add    0x448(%edi,%ebx,4),%eax
64ac75c8:	0f b6 dd             	movzbl %ch,%ebx
64ac75cb:	33 84 9f 48 08 00 00 	xor    0x848(%edi,%ebx,4),%eax
64ac75d2:	0f b6 d9             	movzbl %cl,%ebx
64ac75d5:	03 84 9f 48 0c 00 00 	add    0xc48(%edi,%ebx,4),%eax
64ac75dc:	33 57 38             	xor    0x38(%edi),%edx
64ac75df:	83 c6 08             	add    $0x8,%esi
64ac75e2:	33 4f 3c             	xor    0x3c(%edi),%ecx
64ac75e5:	31 c2                	xor    %eax,%edx
64ac75e7:	89 d3                	mov    %edx,%ebx
64ac75e9:	89 d0                	mov    %edx,%eax
64ac75eb:	c1 eb 10             	shr    $0x10,%ebx
64ac75ee:	c1 e8 18             	shr    $0x18,%eax
64ac75f1:	0f b6 db             	movzbl %bl,%ebx
64ac75f4:	8b 44 87 48          	mov    0x48(%edi,%eax,4),%eax
64ac75f8:	03 84 9f 48 04 00 00 	add    0x448(%edi,%ebx,4),%eax
64ac75ff:	0f b6 de             	movzbl %dh,%ebx
64ac7602:	33 84 9f 48 08 00 00 	xor    0x848(%edi,%ebx,4),%eax
64ac7609:	0f b6 da             	movzbl %dl,%ebx
64ac760c:	33 57 40             	xor    0x40(%edi),%edx
64ac760f:	03 84 9f 48 0c 00 00 	add    0xc48(%edi,%ebx,4),%eax
64ac7616:	31 c8                	xor    %ecx,%eax
64ac7618:	89 c3                	mov    %eax,%ebx
64ac761a:	89 c1                	mov    %eax,%ecx
64ac761c:	c1 eb 10             	shr    $0x10,%ebx
64ac761f:	c1 e9 18             	shr    $0x18,%ecx
64ac7622:	0f b6 db             	movzbl %bl,%ebx
64ac7625:	8b 4c 8f 48          	mov    0x48(%edi,%ecx,4),%ecx
64ac7629:	03 8c 9f 48 04 00 00 	add    0x448(%edi,%ebx,4),%ecx
64ac7630:	0f b6 dc             	movzbl %ah,%ebx
64ac7633:	33 8c 9f 48 08 00 00 	xor    0x848(%edi,%ebx,4),%ecx
64ac763a:	0f b6 d8             	movzbl %al,%ebx
64ac763d:	33 47 44             	xor    0x44(%edi),%eax
64ac7640:	03 8c 9f 48 0c 00 00 	add    0xc48(%edi,%ebx,4),%ecx
64ac7647:	89 46 f8             	mov    %eax,-0x8(%esi)
64ac764a:	31 d1                	xor    %edx,%ecx
64ac764c:	89 4e fc             	mov    %ecx,-0x4(%esi)
64ac764f:	39 f5                	cmp    %esi,%ebp
64ac7651:	0f 85 da fc ff ff    	jne    64ac7331 <_bf_init+0x441>
64ac7657:	39 2c 24             	cmp    %ebp,(%esp)
64ac765a:	89 c2                	mov    %eax,%edx
64ac765c:	89 ee                	mov    %ebp,%esi
64ac765e:	0f 85 c5 fc ff ff    	jne    64ac7329 <_bf_init+0x439>
64ac7664:	83 c4 04             	add    $0x4,%esp
64ac7667:	5b                   	pop    %ebx
64ac7668:	5e                   	pop    %esi
64ac7669:	5f                   	pop    %edi
64ac766a:	5d                   	pop    %ebp
64ac766b:	c3                   	ret
64ac766c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64ac7670 <_bf_encrypt_buffer>:
64ac7670:	55                   	push   %ebp
64ac7671:	57                   	push   %edi
64ac7672:	56                   	push   %esi
64ac7673:	53                   	push   %ebx
64ac7674:	83 ec 04             	sub    $0x4,%esp
64ac7677:	8b 44 24 20          	mov    0x20(%esp),%eax
64ac767b:	8b 5c 24 18          	mov    0x18(%esp),%ebx
64ac767f:	c1 e8 02             	shr    $0x2,%eax
64ac7682:	85 c0                	test   %eax,%eax
64ac7684:	89 04 24             	mov    %eax,(%esp)
64ac7687:	0f 84 50 03 00 00    	je     64ac79dd <_bf_encrypt_buffer+0x36d>
64ac768d:	8b 74 24 1c          	mov    0x1c(%esp),%esi
64ac7691:	31 d2                	xor    %edx,%edx
64ac7693:	31 ff                	xor    %edi,%edi
64ac7695:	31 c9                	xor    %ecx,%ecx
64ac7697:	89 d5                	mov    %edx,%ebp
64ac7699:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac76a0:	8b 16                	mov    (%esi),%edx
64ac76a2:	33 4e 04             	xor    0x4(%esi),%ecx
64ac76a5:	31 ea                	xor    %ebp,%edx
64ac76a7:	0f ca                	bswap  %edx
64ac76a9:	33 13                	xor    (%ebx),%edx
64ac76ab:	89 c8                	mov    %ecx,%eax
64ac76ad:	0f c8                	bswap  %eax
64ac76af:	33 43 04             	xor    0x4(%ebx),%eax
64ac76b2:	89 d1                	mov    %edx,%ecx
64ac76b4:	c1 e9 10             	shr    $0x10,%ecx
64ac76b7:	0f b6 e9             	movzbl %cl,%ebp
64ac76ba:	89 d1                	mov    %edx,%ecx
64ac76bc:	c1 e9 18             	shr    $0x18,%ecx
64ac76bf:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
64ac76c3:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
64ac76ca:	0f b6 ee             	movzbl %dh,%ebp
64ac76cd:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
64ac76d4:	0f b6 ea             	movzbl %dl,%ebp
64ac76d7:	33 53 08             	xor    0x8(%ebx),%edx
64ac76da:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
64ac76e1:	31 c8                	xor    %ecx,%eax
64ac76e3:	89 c1                	mov    %eax,%ecx
64ac76e5:	c1 e9 10             	shr    $0x10,%ecx
64ac76e8:	0f b6 e9             	movzbl %cl,%ebp
64ac76eb:	89 c1                	mov    %eax,%ecx
64ac76ed:	c1 e9 18             	shr    $0x18,%ecx
64ac76f0:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
64ac76f4:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
64ac76fb:	0f b6 ec             	movzbl %ah,%ebp
64ac76fe:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
64ac7705:	0f b6 e8             	movzbl %al,%ebp
64ac7708:	33 43 0c             	xor    0xc(%ebx),%eax
64ac770b:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
64ac7712:	31 ca                	xor    %ecx,%edx
64ac7714:	89 d1                	mov    %edx,%ecx
64ac7716:	c1 e9 10             	shr    $0x10,%ecx
64ac7719:	0f b6 e9             	movzbl %cl,%ebp
64ac771c:	89 d1                	mov    %edx,%ecx
64ac771e:	c1 e9 18             	shr    $0x18,%ecx
64ac7721:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
64ac7725:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
64ac772c:	0f b6 ee             	movzbl %dh,%ebp
64ac772f:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
64ac7736:	0f b6 ea             	movzbl %dl,%ebp
64ac7739:	33 53 10             	xor    0x10(%ebx),%edx
64ac773c:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
64ac7743:	31 c8                	xor    %ecx,%eax
64ac7745:	89 c1                	mov    %eax,%ecx
64ac7747:	c1 e9 10             	shr    $0x10,%ecx
64ac774a:	0f b6 e9             	movzbl %cl,%ebp
64ac774d:	89 c1                	mov    %eax,%ecx
64ac774f:	c1 e9 18             	shr    $0x18,%ecx
64ac7752:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
64ac7756:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
64ac775d:	0f b6 ec             	movzbl %ah,%ebp
64ac7760:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
64ac7767:	0f b6 e8             	movzbl %al,%ebp
64ac776a:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
64ac7771:	31 ca                	xor    %ecx,%edx
64ac7773:	89 d1                	mov    %edx,%ecx
64ac7775:	c1 e9 10             	shr    $0x10,%ecx
64ac7778:	0f b6 e9             	movzbl %cl,%ebp
64ac777b:	89 d1                	mov    %edx,%ecx
64ac777d:	c1 e9 18             	shr    $0x18,%ecx
64ac7780:	33 43 14             	xor    0x14(%ebx),%eax
64ac7783:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
64ac7787:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
64ac778e:	0f b6 ee             	movzbl %dh,%ebp
64ac7791:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
64ac7798:	0f b6 ea             	movzbl %dl,%ebp
64ac779b:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
64ac77a2:	31 c8                	xor    %ecx,%eax
64ac77a4:	89 c1                	mov    %eax,%ecx
64ac77a6:	c1 e9 10             	shr    $0x10,%ecx
64ac77a9:	0f b6 e9             	movzbl %cl,%ebp
64ac77ac:	89 c1                	mov    %eax,%ecx
64ac77ae:	c1 e9 18             	shr    $0x18,%ecx
64ac77b1:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
64ac77b5:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
64ac77bc:	0f b6 ec             	movzbl %ah,%ebp
64ac77bf:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
64ac77c6:	0f b6 e8             	movzbl %al,%ebp
64ac77c9:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
64ac77d0:	33 53 18             	xor    0x18(%ebx),%edx
64ac77d3:	33 43 1c             	xor    0x1c(%ebx),%eax
64ac77d6:	31 ca                	xor    %ecx,%edx
64ac77d8:	89 d1                	mov    %edx,%ecx
64ac77da:	c1 e9 10             	shr    $0x10,%ecx
64ac77dd:	0f b6 e9             	movzbl %cl,%ebp
64ac77e0:	89 d1                	mov    %edx,%ecx
64ac77e2:	c1 e9 18             	shr    $0x18,%ecx
64ac77e5:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
64ac77e9:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
64ac77f0:	0f b6 ee             	movzbl %dh,%ebp
64ac77f3:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
64ac77fa:	0f b6 ea             	movzbl %dl,%ebp
64ac77fd:	33 53 20             	xor    0x20(%ebx),%edx
64ac7800:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
64ac7807:	31 c1                	xor    %eax,%ecx
64ac7809:	89 c8                	mov    %ecx,%eax
64ac780b:	c1 e8 10             	shr    $0x10,%eax
64ac780e:	0f b6 e8             	movzbl %al,%ebp
64ac7811:	89 c8                	mov    %ecx,%eax
64ac7813:	c1 e8 18             	shr    $0x18,%eax
64ac7816:	8b 44 83 48          	mov    0x48(%ebx,%eax,4),%eax
64ac781a:	03 84 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%eax
64ac7821:	0f b6 ed             	movzbl %ch,%ebp
64ac7824:	33 84 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%eax
64ac782b:	0f b6 e9             	movzbl %cl,%ebp
64ac782e:	03 84 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%eax
64ac7835:	31 c2                	xor    %eax,%edx
64ac7837:	89 d0                	mov    %edx,%eax
64ac7839:	c1 e8 10             	shr    $0x10,%eax
64ac783c:	0f b6 e8             	movzbl %al,%ebp
64ac783f:	89 d0                	mov    %edx,%eax
64ac7841:	c1 e8 18             	shr    $0x18,%eax
64ac7844:	8b 44 83 48          	mov    0x48(%ebx,%eax,4),%eax
64ac7848:	03 84 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%eax
64ac784f:	0f b6 ee             	movzbl %dh,%ebp
64ac7852:	33 84 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%eax
64ac7859:	0f b6 ea             	movzbl %dl,%ebp
64ac785c:	03 84 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%eax
64ac7863:	33 4b 24             	xor    0x24(%ebx),%ecx
64ac7866:	33 53 28             	xor    0x28(%ebx),%edx
64ac7869:	31 c8                	xor    %ecx,%eax
64ac786b:	89 c1                	mov    %eax,%ecx
64ac786d:	c1 e9 10             	shr    $0x10,%ecx
64ac7870:	0f b6 e9             	movzbl %cl,%ebp
64ac7873:	89 c1                	mov    %eax,%ecx
64ac7875:	c1 e9 18             	shr    $0x18,%ecx
64ac7878:	8b 4c 8b 48          	mov    0x48(%ebx,%ecx,4),%ecx
64ac787c:	03 8c ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%ecx
64ac7883:	0f b6 ec             	movzbl %ah,%ebp
64ac7886:	33 8c ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%ecx
64ac788d:	0f b6 e8             	movzbl %al,%ebp
64ac7890:	33 43 2c             	xor    0x2c(%ebx),%eax
64ac7893:	03 8c ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%ecx
64ac789a:	31 d1                	xor    %edx,%ecx
64ac789c:	89 ca                	mov    %ecx,%edx
64ac789e:	c1 ea 10             	shr    $0x10,%edx
64ac78a1:	0f b6 ea             	movzbl %dl,%ebp
64ac78a4:	89 ca                	mov    %ecx,%edx
64ac78a6:	c1 ea 18             	shr    $0x18,%edx
64ac78a9:	8b 54 93 48          	mov    0x48(%ebx,%edx,4),%edx
64ac78ad:	03 94 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%edx
64ac78b4:	0f b6 ed             	movzbl %ch,%ebp
64ac78b7:	33 94 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%edx
64ac78be:	0f b6 e9             	movzbl %cl,%ebp
64ac78c1:	33 4b 30             	xor    0x30(%ebx),%ecx
64ac78c4:	03 94 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%edx
64ac78cb:	31 d0                	xor    %edx,%eax
64ac78cd:	89 c2                	mov    %eax,%edx
64ac78cf:	c1 ea 10             	shr    $0x10,%edx
64ac78d2:	0f b6 ea             	movzbl %dl,%ebp
64ac78d5:	89 c2                	mov    %eax,%edx
64ac78d7:	c1 ea 18             	shr    $0x18,%edx
64ac78da:	8b 54 93 48          	mov    0x48(%ebx,%edx,4),%edx
64ac78de:	03 94 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%edx
64ac78e5:	0f b6 ec             	movzbl %ah,%ebp
64ac78e8:	33 94 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%edx
64ac78ef:	0f b6 e8             	movzbl %al,%ebp
64ac78f2:	03 94 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%edx
64ac78f9:	31 d1                	xor    %edx,%ecx
64ac78fb:	89 ca                	mov    %ecx,%edx
64ac78fd:	c1 ea 10             	shr    $0x10,%edx
64ac7900:	0f b6 ea             	movzbl %dl,%ebp
64ac7903:	89 ca                	mov    %ecx,%edx
64ac7905:	c1 ea 18             	shr    $0x18,%edx
64ac7908:	8b 54 93 48          	mov    0x48(%ebx,%edx,4),%edx
64ac790c:	03 94 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%edx
64ac7913:	0f b6 ed             	movzbl %ch,%ebp
64ac7916:	33 94 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%edx
64ac791d:	0f b6 e9             	movzbl %cl,%ebp
64ac7920:	33 43 34             	xor    0x34(%ebx),%eax
64ac7923:	03 94 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%edx
64ac792a:	31 d0                	xor    %edx,%eax
64ac792c:	89 c2                	mov    %eax,%edx
64ac792e:	c1 ea 10             	shr    $0x10,%edx
64ac7931:	0f b6 ea             	movzbl %dl,%ebp
64ac7934:	89 c2                	mov    %eax,%edx
64ac7936:	c1 ea 18             	shr    $0x18,%edx
64ac7939:	8b 54 93 48          	mov    0x48(%ebx,%edx,4),%edx
64ac793d:	03 94 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%edx
64ac7944:	0f b6 ec             	movzbl %ah,%ebp
64ac7947:	33 94 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%edx
64ac794e:	0f b6 e8             	movzbl %al,%ebp
64ac7951:	33 4b 38             	xor    0x38(%ebx),%ecx
64ac7954:	03 94 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%edx
64ac795b:	33 43 3c             	xor    0x3c(%ebx),%eax
64ac795e:	83 c7 02             	add    $0x2,%edi
64ac7961:	83 c6 08             	add    $0x8,%esi
64ac7964:	31 d1                	xor    %edx,%ecx
64ac7966:	89 ca                	mov    %ecx,%edx
64ac7968:	c1 ea 10             	shr    $0x10,%edx
64ac796b:	0f b6 ea             	movzbl %dl,%ebp
64ac796e:	89 ca                	mov    %ecx,%edx
64ac7970:	c1 ea 18             	shr    $0x18,%edx
64ac7973:	8b 54 93 48          	mov    0x48(%ebx,%edx,4),%edx
64ac7977:	03 94 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%edx
64ac797e:	0f b6 ed             	movzbl %ch,%ebp
64ac7981:	33 94 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%edx
64ac7988:	0f b6 e9             	movzbl %cl,%ebp
64ac798b:	33 4b 40             	xor    0x40(%ebx),%ecx
64ac798e:	03 94 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%edx
64ac7995:	31 d0                	xor    %edx,%eax
64ac7997:	89 c2                	mov    %eax,%edx
64ac7999:	c1 ea 10             	shr    $0x10,%edx
64ac799c:	0f b6 ea             	movzbl %dl,%ebp
64ac799f:	89 c2                	mov    %eax,%edx
64ac79a1:	c1 ea 18             	shr    $0x18,%edx
64ac79a4:	8b 54 93 48          	mov    0x48(%ebx,%edx,4),%edx
64ac79a8:	03 94 ab 48 04 00 00 	add    0x448(%ebx,%ebp,4),%edx
64ac79af:	0f b6 ec             	movzbl %ah,%ebp
64ac79b2:	33 94 ab 48 08 00 00 	xor    0x848(%ebx,%ebp,4),%edx
64ac79b9:	0f b6 e8             	movzbl %al,%ebp
64ac79bc:	33 43 44             	xor    0x44(%ebx),%eax
64ac79bf:	03 94 ab 48 0c 00 00 	add    0xc48(%ebx,%ebp,4),%edx
64ac79c6:	0f c8                	bswap  %eax
64ac79c8:	31 d1                	xor    %edx,%ecx
64ac79ca:	89 46 f8             	mov    %eax,-0x8(%esi)
64ac79cd:	89 c5                	mov    %eax,%ebp
64ac79cf:	0f c9                	bswap  %ecx
64ac79d1:	89 4e fc             	mov    %ecx,-0x4(%esi)
64ac79d4:	39 3c 24             	cmp    %edi,(%esp)
64ac79d7:	0f 87 c3 fc ff ff    	ja     64ac76a0 <_bf_encrypt_buffer+0x30>
64ac79dd:	83 c4 04             	add    $0x4,%esp
64ac79e0:	5b                   	pop    %ebx
64ac79e1:	5e                   	pop    %esi
64ac79e2:	5f                   	pop    %edi
64ac79e3:	5d                   	pop    %ebp
64ac79e4:	c3                   	ret
64ac79e5:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac79e9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac79f0 <_bf_decrypt_buffer>:
64ac79f0:	55                   	push   %ebp
64ac79f1:	57                   	push   %edi
64ac79f2:	56                   	push   %esi
64ac79f3:	53                   	push   %ebx
64ac79f4:	83 ec 14             	sub    $0x14,%esp
64ac79f7:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac79fb:	8b 74 24 28          	mov    0x28(%esp),%esi
64ac79ff:	c1 e8 02             	shr    $0x2,%eax
64ac7a02:	85 c0                	test   %eax,%eax
64ac7a04:	89 44 24 10          	mov    %eax,0x10(%esp)
64ac7a08:	0f 84 78 03 00 00    	je     64ac7d86 <_bf_decrypt_buffer+0x396>
64ac7a0e:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
64ac7a12:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64ac7a19:	00 
64ac7a1a:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64ac7a21:	00 
64ac7a22:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
64ac7a29:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac7a30:	8b 0f                	mov    (%edi),%ecx
64ac7a32:	8b 47 04             	mov    0x4(%edi),%eax
64ac7a35:	89 ca                	mov    %ecx,%edx
64ac7a37:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac7a3b:	0f c8                	bswap  %eax
64ac7a3d:	0f ca                	bswap  %edx
64ac7a3f:	33 56 44             	xor    0x44(%esi),%edx
64ac7a42:	33 46 40             	xor    0x40(%esi),%eax
64ac7a45:	89 d3                	mov    %edx,%ebx
64ac7a47:	c1 eb 10             	shr    $0x10,%ebx
64ac7a4a:	0f b6 eb             	movzbl %bl,%ebp
64ac7a4d:	89 d3                	mov    %edx,%ebx
64ac7a4f:	c1 eb 18             	shr    $0x18,%ebx
64ac7a52:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7a56:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7a5d:	0f b6 ee             	movzbl %dh,%ebp
64ac7a60:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7a67:	0f b6 ea             	movzbl %dl,%ebp
64ac7a6a:	33 56 3c             	xor    0x3c(%esi),%edx
64ac7a6d:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7a74:	31 d8                	xor    %ebx,%eax
64ac7a76:	89 c3                	mov    %eax,%ebx
64ac7a78:	c1 eb 10             	shr    $0x10,%ebx
64ac7a7b:	0f b6 eb             	movzbl %bl,%ebp
64ac7a7e:	89 c3                	mov    %eax,%ebx
64ac7a80:	c1 eb 18             	shr    $0x18,%ebx
64ac7a83:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7a87:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7a8e:	0f b6 ec             	movzbl %ah,%ebp
64ac7a91:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7a98:	0f b6 e8             	movzbl %al,%ebp
64ac7a9b:	33 46 38             	xor    0x38(%esi),%eax
64ac7a9e:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7aa5:	31 da                	xor    %ebx,%edx
64ac7aa7:	89 d3                	mov    %edx,%ebx
64ac7aa9:	c1 eb 10             	shr    $0x10,%ebx
64ac7aac:	0f b6 eb             	movzbl %bl,%ebp
64ac7aaf:	89 d3                	mov    %edx,%ebx
64ac7ab1:	c1 eb 18             	shr    $0x18,%ebx
64ac7ab4:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7ab8:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7abf:	0f b6 ee             	movzbl %dh,%ebp
64ac7ac2:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7ac9:	0f b6 ea             	movzbl %dl,%ebp
64ac7acc:	33 56 34             	xor    0x34(%esi),%edx
64ac7acf:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7ad6:	31 d8                	xor    %ebx,%eax
64ac7ad8:	89 c3                	mov    %eax,%ebx
64ac7ada:	c1 eb 10             	shr    $0x10,%ebx
64ac7add:	0f b6 eb             	movzbl %bl,%ebp
64ac7ae0:	89 c3                	mov    %eax,%ebx
64ac7ae2:	c1 eb 18             	shr    $0x18,%ebx
64ac7ae5:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7ae9:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7af0:	0f b6 ec             	movzbl %ah,%ebp
64ac7af3:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7afa:	0f b6 e8             	movzbl %al,%ebp
64ac7afd:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7b04:	31 da                	xor    %ebx,%edx
64ac7b06:	89 d3                	mov    %edx,%ebx
64ac7b08:	c1 eb 10             	shr    $0x10,%ebx
64ac7b0b:	0f b6 eb             	movzbl %bl,%ebp
64ac7b0e:	89 d3                	mov    %edx,%ebx
64ac7b10:	c1 eb 18             	shr    $0x18,%ebx
64ac7b13:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7b17:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7b1e:	0f b6 ee             	movzbl %dh,%ebp
64ac7b21:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7b28:	0f b6 ea             	movzbl %dl,%ebp
64ac7b2b:	33 46 30             	xor    0x30(%esi),%eax
64ac7b2e:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7b35:	31 d8                	xor    %ebx,%eax
64ac7b37:	89 c3                	mov    %eax,%ebx
64ac7b39:	c1 eb 10             	shr    $0x10,%ebx
64ac7b3c:	0f b6 eb             	movzbl %bl,%ebp
64ac7b3f:	89 c3                	mov    %eax,%ebx
64ac7b41:	c1 eb 18             	shr    $0x18,%ebx
64ac7b44:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7b48:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7b4f:	0f b6 ec             	movzbl %ah,%ebp
64ac7b52:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7b59:	0f b6 e8             	movzbl %al,%ebp
64ac7b5c:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7b63:	33 56 2c             	xor    0x2c(%esi),%edx
64ac7b66:	33 46 28             	xor    0x28(%esi),%eax
64ac7b69:	31 da                	xor    %ebx,%edx
64ac7b6b:	89 d3                	mov    %edx,%ebx
64ac7b6d:	c1 eb 10             	shr    $0x10,%ebx
64ac7b70:	0f b6 eb             	movzbl %bl,%ebp
64ac7b73:	89 d3                	mov    %edx,%ebx
64ac7b75:	c1 eb 18             	shr    $0x18,%ebx
64ac7b78:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7b7c:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7b83:	0f b6 ee             	movzbl %dh,%ebp
64ac7b86:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7b8d:	0f b6 ea             	movzbl %dl,%ebp
64ac7b90:	33 56 24             	xor    0x24(%esi),%edx
64ac7b93:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7b9a:	31 d8                	xor    %ebx,%eax
64ac7b9c:	89 c3                	mov    %eax,%ebx
64ac7b9e:	c1 eb 10             	shr    $0x10,%ebx
64ac7ba1:	0f b6 eb             	movzbl %bl,%ebp
64ac7ba4:	89 c3                	mov    %eax,%ebx
64ac7ba6:	c1 eb 18             	shr    $0x18,%ebx
64ac7ba9:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7bad:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7bb4:	0f b6 ec             	movzbl %ah,%ebp
64ac7bb7:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7bbe:	0f b6 e8             	movzbl %al,%ebp
64ac7bc1:	33 46 20             	xor    0x20(%esi),%eax
64ac7bc4:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7bcb:	31 d3                	xor    %edx,%ebx
64ac7bcd:	89 da                	mov    %ebx,%edx
64ac7bcf:	c1 ea 10             	shr    $0x10,%edx
64ac7bd2:	0f b6 ea             	movzbl %dl,%ebp
64ac7bd5:	89 da                	mov    %ebx,%edx
64ac7bd7:	c1 ea 18             	shr    $0x18,%edx
64ac7bda:	8b 54 96 48          	mov    0x48(%esi,%edx,4),%edx
64ac7bde:	03 94 ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%edx
64ac7be5:	0f b6 ef             	movzbl %bh,%ebp
64ac7be8:	33 94 ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%edx
64ac7bef:	0f b6 eb             	movzbl %bl,%ebp
64ac7bf2:	03 94 ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%edx
64ac7bf9:	31 d0                	xor    %edx,%eax
64ac7bfb:	89 c2                	mov    %eax,%edx
64ac7bfd:	c1 ea 10             	shr    $0x10,%edx
64ac7c00:	33 5e 1c             	xor    0x1c(%esi),%ebx
64ac7c03:	0f b6 ea             	movzbl %dl,%ebp
64ac7c06:	89 c2                	mov    %eax,%edx
64ac7c08:	c1 ea 18             	shr    $0x18,%edx
64ac7c0b:	8b 54 96 48          	mov    0x48(%esi,%edx,4),%edx
64ac7c0f:	03 94 ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%edx
64ac7c16:	0f b6 ec             	movzbl %ah,%ebp
64ac7c19:	33 94 ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%edx
64ac7c20:	0f b6 e8             	movzbl %al,%ebp
64ac7c23:	33 46 18             	xor    0x18(%esi),%eax
64ac7c26:	03 94 ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%edx
64ac7c2d:	31 da                	xor    %ebx,%edx
64ac7c2f:	89 d3                	mov    %edx,%ebx
64ac7c31:	c1 eb 10             	shr    $0x10,%ebx
64ac7c34:	0f b6 eb             	movzbl %bl,%ebp
64ac7c37:	89 d3                	mov    %edx,%ebx
64ac7c39:	c1 eb 18             	shr    $0x18,%ebx
64ac7c3c:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7c40:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7c47:	0f b6 ee             	movzbl %dh,%ebp
64ac7c4a:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7c51:	0f b6 ea             	movzbl %dl,%ebp
64ac7c54:	33 56 14             	xor    0x14(%esi),%edx
64ac7c57:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7c5e:	31 d8                	xor    %ebx,%eax
64ac7c60:	89 c3                	mov    %eax,%ebx
64ac7c62:	c1 eb 10             	shr    $0x10,%ebx
64ac7c65:	0f b6 eb             	movzbl %bl,%ebp
64ac7c68:	89 c3                	mov    %eax,%ebx
64ac7c6a:	c1 eb 18             	shr    $0x18,%ebx
64ac7c6d:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7c71:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7c78:	0f b6 ec             	movzbl %ah,%ebp
64ac7c7b:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7c82:	0f b6 e8             	movzbl %al,%ebp
64ac7c85:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7c8c:	31 da                	xor    %ebx,%edx
64ac7c8e:	89 d3                	mov    %edx,%ebx
64ac7c90:	c1 eb 10             	shr    $0x10,%ebx
64ac7c93:	0f b6 eb             	movzbl %bl,%ebp
64ac7c96:	89 d3                	mov    %edx,%ebx
64ac7c98:	c1 eb 18             	shr    $0x18,%ebx
64ac7c9b:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7c9f:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7ca6:	0f b6 ee             	movzbl %dh,%ebp
64ac7ca9:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7cb0:	0f b6 ea             	movzbl %dl,%ebp
64ac7cb3:	33 46 10             	xor    0x10(%esi),%eax
64ac7cb6:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7cbd:	31 d8                	xor    %ebx,%eax
64ac7cbf:	89 c3                	mov    %eax,%ebx
64ac7cc1:	c1 eb 10             	shr    $0x10,%ebx
64ac7cc4:	0f b6 eb             	movzbl %bl,%ebp
64ac7cc7:	89 c3                	mov    %eax,%ebx
64ac7cc9:	c1 eb 18             	shr    $0x18,%ebx
64ac7ccc:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7cd0:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7cd7:	0f b6 ec             	movzbl %ah,%ebp
64ac7cda:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7ce1:	0f b6 e8             	movzbl %al,%ebp
64ac7ce4:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7ceb:	33 56 0c             	xor    0xc(%esi),%edx
64ac7cee:	83 c7 08             	add    $0x8,%edi
64ac7cf1:	33 46 08             	xor    0x8(%esi),%eax
64ac7cf4:	83 04 24 02          	addl   $0x2,(%esp)
64ac7cf8:	31 da                	xor    %ebx,%edx
64ac7cfa:	89 d3                	mov    %edx,%ebx
64ac7cfc:	c1 eb 10             	shr    $0x10,%ebx
64ac7cff:	0f b6 eb             	movzbl %bl,%ebp
64ac7d02:	89 d3                	mov    %edx,%ebx
64ac7d04:	c1 eb 18             	shr    $0x18,%ebx
64ac7d07:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7d0b:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7d12:	0f b6 ee             	movzbl %dh,%ebp
64ac7d15:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7d1c:	0f b6 ea             	movzbl %dl,%ebp
64ac7d1f:	33 56 04             	xor    0x4(%esi),%edx
64ac7d22:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7d29:	31 d8                	xor    %ebx,%eax
64ac7d2b:	89 c3                	mov    %eax,%ebx
64ac7d2d:	c1 eb 10             	shr    $0x10,%ebx
64ac7d30:	0f b6 eb             	movzbl %bl,%ebp
64ac7d33:	89 c3                	mov    %eax,%ebx
64ac7d35:	c1 eb 18             	shr    $0x18,%ebx
64ac7d38:	8b 5c 9e 48          	mov    0x48(%esi,%ebx,4),%ebx
64ac7d3c:	03 9c ae 48 04 00 00 	add    0x448(%esi,%ebp,4),%ebx
64ac7d43:	0f b6 ec             	movzbl %ah,%ebp
64ac7d46:	33 9c ae 48 08 00 00 	xor    0x848(%esi,%ebp,4),%ebx
64ac7d4d:	0f b6 e8             	movzbl %al,%ebp
64ac7d50:	33 06                	xor    (%esi),%eax
64ac7d52:	03 9c ae 48 0c 00 00 	add    0xc48(%esi,%ebp,4),%ebx
64ac7d59:	0f c8                	bswap  %eax
64ac7d5b:	33 44 24 08          	xor    0x8(%esp),%eax
64ac7d5f:	89 4c 24 08          	mov    %ecx,0x8(%esp)
64ac7d63:	31 d3                	xor    %edx,%ebx
64ac7d65:	8b 14 24             	mov    (%esp),%edx
64ac7d68:	0f cb                	bswap  %ebx
64ac7d6a:	33 5c 24 04          	xor    0x4(%esp),%ebx
64ac7d6e:	89 47 f8             	mov    %eax,-0x8(%edi)
64ac7d71:	8b 44 24 0c          	mov    0xc(%esp),%eax
64ac7d75:	89 5f fc             	mov    %ebx,-0x4(%edi)
64ac7d78:	39 54 24 10          	cmp    %edx,0x10(%esp)
64ac7d7c:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac7d80:	0f 87 aa fc ff ff    	ja     64ac7a30 <_bf_decrypt_buffer+0x40>
64ac7d86:	83 c4 14             	add    $0x14,%esp
64ac7d89:	5b                   	pop    %ebx
64ac7d8a:	5e                   	pop    %esi
64ac7d8b:	5f                   	pop    %edi
64ac7d8c:	5d                   	pop    %ebp
64ac7d8d:	c3                   	ret
64ac7d8e:	90                   	nop
64ac7d8f:	90                   	nop

64ac7d90 <__crc32>:
64ac7d90:	53                   	push   %ebx
64ac7d91:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
64ac7d95:	85 db                	test   %ebx,%ebx
64ac7d97:	74 18                	je     64ac7db1 <__crc32+0x21>
64ac7d99:	8b 54 24 08          	mov    0x8(%esp),%edx
64ac7d9d:	31 c0                	xor    %eax,%eax
64ac7d9f:	01 d3                	add    %edx,%ebx
64ac7da1:	0f b6 0a             	movzbl (%edx),%ecx
64ac7da4:	83 c2 01             	add    $0x1,%edx
64ac7da7:	01 c8                	add    %ecx,%eax
64ac7da9:	d1 c0                	rol    %eax
64ac7dab:	39 d3                	cmp    %edx,%ebx
64ac7dad:	75 f2                	jne    64ac7da1 <__crc32+0x11>
64ac7daf:	5b                   	pop    %ebx
64ac7db0:	c3                   	ret
64ac7db1:	31 c0                	xor    %eax,%eax
64ac7db3:	5b                   	pop    %ebx
64ac7db4:	c3                   	ret
64ac7db5:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac7db9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac7dc0 <__crc32nl>:
64ac7dc0:	55                   	push   %ebp
64ac7dc1:	57                   	push   %edi
64ac7dc2:	56                   	push   %esi
64ac7dc3:	53                   	push   %ebx
64ac7dc4:	8b 74 24 18          	mov    0x18(%esp),%esi
64ac7dc8:	85 f6                	test   %esi,%esi
64ac7dca:	74 30                	je     64ac7dfc <__crc32nl+0x3c>
64ac7dcc:	8b 5c 24 14          	mov    0x14(%esp),%ebx
64ac7dd0:	31 c0                	xor    %eax,%eax
64ac7dd2:	01 de                	add    %ebx,%esi
64ac7dd4:	0f b6 13             	movzbl (%ebx),%edx
64ac7dd7:	89 d1                	mov    %edx,%ecx
64ac7dd9:	01 c2                	add    %eax,%edx
64ac7ddb:	d1 c2                	rol    %edx
64ac7ddd:	80 f9 0d             	cmp    $0xd,%cl
64ac7de0:	89 d5                	mov    %edx,%ebp
64ac7de2:	0f 94 c2             	sete   %dl
64ac7de5:	80 f9 0a             	cmp    $0xa,%cl
64ac7de8:	0f 94 c1             	sete   %cl
64ac7deb:	08 ca                	or     %cl,%dl
64ac7ded:	0f 44 c5             	cmove  %ebp,%eax
64ac7df0:	83 c3 01             	add    $0x1,%ebx
64ac7df3:	39 de                	cmp    %ebx,%esi
64ac7df5:	75 dd                	jne    64ac7dd4 <__crc32nl+0x14>
64ac7df7:	5b                   	pop    %ebx
64ac7df8:	5e                   	pop    %esi
64ac7df9:	5f                   	pop    %edi
64ac7dfa:	5d                   	pop    %ebp
64ac7dfb:	c3                   	ret
64ac7dfc:	31 c0                	xor    %eax,%eax
64ac7dfe:	eb f7                	jmp    64ac7df7 <__crc32nl+0x37>

64ac7e00 <_CompressedStreamReadBits>:
64ac7e00:	55                   	push   %ebp
64ac7e01:	57                   	push   %edi
64ac7e02:	56                   	push   %esi
64ac7e03:	53                   	push   %ebx
64ac7e04:	8b 4c 24 14          	mov    0x14(%esp),%ecx
64ac7e08:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
64ac7e0c:	0f b7 41 18          	movzwl 0x18(%ecx),%eax
64ac7e10:	85 db                	test   %ebx,%ebx
64ac7e12:	89 41 18             	mov    %eax,0x18(%ecx)
64ac7e15:	74 6d                	je     64ac7e84 <_CompressedStreamReadBits+0x84>
64ac7e17:	8b 51 1c             	mov    0x1c(%ecx),%edx
64ac7e1a:	eb 15                	jmp    64ac7e31 <_CompressedStreamReadBits+0x31>
64ac7e1c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac7e20:	89 f3                	mov    %esi,%ebx
64ac7e22:	83 ea 01             	sub    $0x1,%edx
64ac7e25:	01 c0                	add    %eax,%eax
64ac7e27:	85 db                	test   %ebx,%ebx
64ac7e29:	89 41 18             	mov    %eax,0x18(%ecx)
64ac7e2c:	89 51 1c             	mov    %edx,0x1c(%ecx)
64ac7e2f:	74 53                	je     64ac7e84 <_CompressedStreamReadBits+0x84>
64ac7e31:	85 d2                	test   %edx,%edx
64ac7e33:	8d 73 ff             	lea    -0x1(%ebx),%esi
64ac7e36:	75 e8                	jne    64ac7e20 <_CompressedStreamReadBits+0x20>
64ac7e38:	8b 51 04             	mov    0x4(%ecx),%edx
64ac7e3b:	8b 79 0c             	mov    0xc(%ecx),%edi
64ac7e3e:	8d 6a 01             	lea    0x1(%edx),%ebp
64ac7e41:	89 69 04             	mov    %ebp,0x4(%ecx)
64ac7e44:	0f b6 2c 17          	movzbl (%edi,%edx,1),%ebp
64ac7e48:	c1 e5 08             	shl    $0x8,%ebp
64ac7e4b:	09 e8                	or     %ebp,%eax
64ac7e4d:	8d 6a 02             	lea    0x2(%edx),%ebp
64ac7e50:	89 41 18             	mov    %eax,0x18(%ecx)
64ac7e53:	89 69 04             	mov    %ebp,0x4(%ecx)
64ac7e56:	0f b6 54 17 01       	movzbl 0x1(%edi,%edx,1),%edx
64ac7e5b:	c7 41 1c 0f 00 00 00 	movl   $0xf,0x1c(%ecx)
64ac7e62:	09 d0                	or     %edx,%eax
64ac7e64:	01 c0                	add    %eax,%eax
64ac7e66:	85 f6                	test   %esi,%esi
64ac7e68:	89 41 18             	mov    %eax,0x18(%ecx)
64ac7e6b:	74 17                	je     64ac7e84 <_CompressedStreamReadBits+0x84>
64ac7e6d:	83 eb 02             	sub    $0x2,%ebx
64ac7e70:	ba 0f 00 00 00       	mov    $0xf,%edx
64ac7e75:	01 c0                	add    %eax,%eax
64ac7e77:	83 ea 01             	sub    $0x1,%edx
64ac7e7a:	85 db                	test   %ebx,%ebx
64ac7e7c:	89 41 18             	mov    %eax,0x18(%ecx)
64ac7e7f:	89 51 1c             	mov    %edx,0x1c(%ecx)
64ac7e82:	75 ad                	jne    64ac7e31 <_CompressedStreamReadBits+0x31>
64ac7e84:	8b 54 24 18          	mov    0x18(%esp),%edx
64ac7e88:	c1 e8 10             	shr    $0x10,%eax
64ac7e8b:	89 02                	mov    %eax,(%edx)
64ac7e8d:	5b                   	pop    %ebx
64ac7e8e:	5e                   	pop    %esi
64ac7e8f:	5f                   	pop    %edi
64ac7e90:	5d                   	pop    %ebp
64ac7e91:	c3                   	ret
64ac7e92:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac7e99:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac7ea0 <_lzss_decompress>:
64ac7ea0:	55                   	push   %ebp
64ac7ea1:	57                   	push   %edi
64ac7ea2:	31 ff                	xor    %edi,%edi
64ac7ea4:	56                   	push   %esi
64ac7ea5:	53                   	push   %ebx
64ac7ea6:	be 04 00 00 00       	mov    $0x4,%esi
64ac7eab:	83 ec 20             	sub    $0x20,%esp
64ac7eae:	8b 6c 24 34          	mov    0x34(%esp),%ebp
64ac7eb2:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
64ac7eb9:	0f b6 55 02          	movzbl 0x2(%ebp),%edx
64ac7ebd:	0f b6 45 03          	movzbl 0x3(%ebp),%eax
64ac7ec1:	0f b6 4d 01          	movzbl 0x1(%ebp),%ecx
64ac7ec5:	c1 e2 08             	shl    $0x8,%edx
64ac7ec8:	09 c2                	or     %eax,%edx
64ac7eca:	89 d0                	mov    %edx,%eax
64ac7ecc:	c1 e0 10             	shl    $0x10,%eax
64ac7ecf:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac7ed3:	0f b6 45 00          	movzbl 0x0(%ebp),%eax
64ac7ed7:	c1 e0 08             	shl    $0x8,%eax
64ac7eda:	09 c8                	or     %ecx,%eax
64ac7edc:	c1 e0 10             	shl    $0x10,%eax
64ac7edf:	09 d0                	or     %edx,%eax
64ac7ee1:	89 44 24 14          	mov    %eax,0x14(%esp)
64ac7ee5:	3b 7c 24 14          	cmp    0x14(%esp),%edi
64ac7ee9:	0f 83 c4 00 00 00    	jae    64ac7fb3 <_lzss_decompress+0x113>
64ac7eef:	8b 04 24             	mov    (%esp),%eax
64ac7ef2:	0f b7 4c 24 08       	movzwl 0x8(%esp),%ecx
64ac7ef7:	85 c0                	test   %eax,%eax
64ac7ef9:	0f 85 c1 00 00 00    	jne    64ac7fc0 <_lzss_decompress+0x120>
64ac7eff:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac7f04:	8d 5e 01             	lea    0x1(%esi),%ebx
64ac7f07:	83 c6 02             	add    $0x2,%esi
64ac7f0a:	c1 e0 08             	shl    $0x8,%eax
64ac7f0d:	89 c2                	mov    %eax,%edx
64ac7f0f:	0f b6 44 1d 00       	movzbl 0x0(%ebp,%ebx,1),%eax
64ac7f14:	09 d0                	or     %edx,%eax
64ac7f16:	09 c1                	or     %eax,%ecx
64ac7f18:	8d 1c 09             	lea    (%ecx,%ecx,1),%ebx
64ac7f1b:	89 d8                	mov    %ebx,%eax
64ac7f1d:	c1 e8 10             	shr    $0x10,%eax
64ac7f20:	85 c0                	test   %eax,%eax
64ac7f22:	0f 85 38 01 00 00    	jne    64ac8060 <_lzss_decompress+0x1c0>
64ac7f28:	c1 e1 02             	shl    $0x2,%ecx
64ac7f2b:	b8 0e 00 00 00       	mov    $0xe,%eax
64ac7f30:	83 e8 01             	sub    $0x1,%eax
64ac7f33:	8d 14 09             	lea    (%ecx,%ecx,1),%edx
64ac7f36:	89 c1                	mov    %eax,%ecx
64ac7f38:	0f 85 c1 00 00 00    	jne    64ac7fff <_lzss_decompress+0x15f>
64ac7f3e:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac7f43:	8d 5e 01             	lea    0x1(%esi),%ebx
64ac7f46:	83 c6 02             	add    $0x2,%esi
64ac7f49:	c1 e0 08             	shl    $0x8,%eax
64ac7f4c:	89 c1                	mov    %eax,%ecx
64ac7f4e:	0f b6 44 1d 00       	movzbl 0x0(%ebp,%ebx,1),%eax
64ac7f53:	09 c8                	or     %ecx,%eax
64ac7f55:	b9 0e 00 00 00       	mov    $0xe,%ecx
64ac7f5a:	09 c2                	or     %eax,%edx
64ac7f5c:	c1 e2 02             	shl    $0x2,%edx
64ac7f5f:	01 d2                	add    %edx,%edx
64ac7f61:	83 e9 01             	sub    $0x1,%ecx
64ac7f64:	0f 85 c1 00 00 00    	jne    64ac802b <_lzss_decompress+0x18b>
64ac7f6a:	0f b6 4c 35 00       	movzbl 0x0(%ebp,%esi,1),%ecx
64ac7f6f:	8d 5e 01             	lea    0x1(%esi),%ebx
64ac7f72:	83 c6 02             	add    $0x2,%esi
64ac7f75:	89 c8                	mov    %ecx,%eax
64ac7f77:	0f b6 4c 1d 00       	movzbl 0x0(%ebp,%ebx,1),%ecx
64ac7f7c:	c1 e0 08             	shl    $0x8,%eax
64ac7f7f:	09 c1                	or     %eax,%ecx
64ac7f81:	09 ca                	or     %ecx,%edx
64ac7f83:	8d 0c 95 00 00 00 00 	lea    0x0(,%edx,4),%ecx
64ac7f8a:	ba 0e 00 00 00       	mov    $0xe,%edx
64ac7f8f:	8d 42 ff             	lea    -0x1(%edx),%eax
64ac7f92:	89 04 24             	mov    %eax,(%esp)
64ac7f95:	8d 04 09             	lea    (%ecx,%ecx,1),%eax
64ac7f98:	8b 4c 24 38          	mov    0x38(%esp),%ecx
64ac7f9c:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac7fa0:	c1 e8 10             	shr    $0x10,%eax
64ac7fa3:	88 04 39             	mov    %al,(%ecx,%edi,1)
64ac7fa6:	83 c7 01             	add    $0x1,%edi
64ac7fa9:	3b 7c 24 14          	cmp    0x14(%esp),%edi
64ac7fad:	0f 82 3c ff ff ff    	jb     64ac7eef <_lzss_decompress+0x4f>
64ac7fb3:	83 c4 20             	add    $0x20,%esp
64ac7fb6:	31 c0                	xor    %eax,%eax
64ac7fb8:	5b                   	pop    %ebx
64ac7fb9:	5e                   	pop    %esi
64ac7fba:	5f                   	pop    %edi
64ac7fbb:	5d                   	pop    %ebp
64ac7fbc:	c3                   	ret
64ac7fbd:	8d 76 00             	lea    0x0(%esi),%esi
64ac7fc0:	8d 14 09             	lea    (%ecx,%ecx,1),%edx
64ac7fc3:	8b 04 24             	mov    (%esp),%eax
64ac7fc6:	89 d3                	mov    %edx,%ebx
64ac7fc8:	c1 eb 10             	shr    $0x10,%ebx
64ac7fcb:	83 e8 01             	sub    $0x1,%eax
64ac7fce:	85 db                	test   %ebx,%ebx
64ac7fd0:	0f 85 cb 02 00 00    	jne    64ac82a1 <_lzss_decompress+0x401>
64ac7fd6:	85 c0                	test   %eax,%eax
64ac7fd8:	0f 85 9a 04 00 00    	jne    64ac8478 <_lzss_decompress+0x5d8>
64ac7fde:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac7fe3:	8d 5e 01             	lea    0x1(%esi),%ebx
64ac7fe6:	83 c6 02             	add    $0x2,%esi
64ac7fe9:	c1 e0 08             	shl    $0x8,%eax
64ac7fec:	89 c1                	mov    %eax,%ecx
64ac7fee:	0f b6 44 1d 00       	movzbl 0x0(%ebp,%ebx,1),%eax
64ac7ff3:	09 c8                	or     %ecx,%eax
64ac7ff5:	b9 0e 00 00 00       	mov    $0xe,%ecx
64ac7ffa:	09 c2                	or     %eax,%edx
64ac7ffc:	c1 e2 02             	shl    $0x2,%edx
64ac7fff:	01 d2                	add    %edx,%edx
64ac8001:	83 e9 01             	sub    $0x1,%ecx
64ac8004:	0f 85 a2 04 00 00    	jne    64ac84ac <_lzss_decompress+0x60c>
64ac800a:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac800f:	8d 5e 01             	lea    0x1(%esi),%ebx
64ac8012:	83 c6 02             	add    $0x2,%esi
64ac8015:	c1 e0 08             	shl    $0x8,%eax
64ac8018:	89 c1                	mov    %eax,%ecx
64ac801a:	0f b6 44 1d 00       	movzbl 0x0(%ebp,%ebx,1),%eax
64ac801f:	09 c8                	or     %ecx,%eax
64ac8021:	b9 0e 00 00 00       	mov    $0xe,%ecx
64ac8026:	09 c2                	or     %eax,%edx
64ac8028:	c1 e2 02             	shl    $0x2,%edx
64ac802b:	83 e9 01             	sub    $0x1,%ecx
64ac802e:	8d 04 12             	lea    (%edx,%edx,1),%eax
64ac8031:	89 ca                	mov    %ecx,%edx
64ac8033:	0f 85 a3 04 00 00    	jne    64ac84dc <_lzss_decompress+0x63c>
64ac8039:	0f b6 4c 35 00       	movzbl 0x0(%ebp,%esi,1),%ecx
64ac803e:	8d 5e 01             	lea    0x1(%esi),%ebx
64ac8041:	c7 04 24 0e 00 00 00 	movl   $0xe,(%esp)
64ac8048:	83 c6 02             	add    $0x2,%esi
64ac804b:	c1 e1 08             	shl    $0x8,%ecx
64ac804e:	89 ca                	mov    %ecx,%edx
64ac8050:	0f b6 4c 1d 00       	movzbl 0x0(%ebp,%ebx,1),%ecx
64ac8055:	09 d1                	or     %edx,%ecx
64ac8057:	09 c1                	or     %eax,%ecx
64ac8059:	01 c9                	add    %ecx,%ecx
64ac805b:	e9 35 ff ff ff       	jmp    64ac7f95 <_lzss_decompress+0xf5>
64ac8060:	0f b7 db             	movzwl %bx,%ebx
64ac8063:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac8068:	01 db                	add    %ebx,%ebx
64ac806a:	83 e8 01             	sub    $0x1,%eax
64ac806d:	0f 85 59 02 00 00    	jne    64ac82cc <_lzss_decompress+0x42c>
64ac8073:	0f b6 54 35 00       	movzbl 0x0(%ebp,%esi,1),%edx
64ac8078:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac807b:	83 c6 02             	add    $0x2,%esi
64ac807e:	89 d0                	mov    %edx,%eax
64ac8080:	0f b6 54 0d 00       	movzbl 0x0(%ebp,%ecx,1),%edx
64ac8085:	c1 e0 08             	shl    $0x8,%eax
64ac8088:	09 c2                	or     %eax,%edx
64ac808a:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac808f:	09 d3                	or     %edx,%ebx
64ac8091:	01 db                	add    %ebx,%ebx
64ac8093:	01 db                	add    %ebx,%ebx
64ac8095:	83 e8 01             	sub    $0x1,%eax
64ac8098:	0f 85 59 02 00 00    	jne    64ac82f7 <_lzss_decompress+0x457>
64ac809e:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac80a3:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac80a6:	83 c6 02             	add    $0x2,%esi
64ac80a9:	c1 e0 08             	shl    $0x8,%eax
64ac80ac:	89 c2                	mov    %eax,%edx
64ac80ae:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
64ac80b3:	09 d0                	or     %edx,%eax
64ac80b5:	09 c3                	or     %eax,%ebx
64ac80b7:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac80bc:	01 db                	add    %ebx,%ebx
64ac80be:	01 db                	add    %ebx,%ebx
64ac80c0:	83 e8 01             	sub    $0x1,%eax
64ac80c3:	0f 85 59 02 00 00    	jne    64ac8322 <_lzss_decompress+0x482>
64ac80c9:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac80ce:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac80d1:	83 c6 02             	add    $0x2,%esi
64ac80d4:	c1 e0 08             	shl    $0x8,%eax
64ac80d7:	89 c2                	mov    %eax,%edx
64ac80d9:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
64ac80de:	09 d0                	or     %edx,%eax
64ac80e0:	09 c3                	or     %eax,%ebx
64ac80e2:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac80e7:	01 db                	add    %ebx,%ebx
64ac80e9:	01 db                	add    %ebx,%ebx
64ac80eb:	83 e8 01             	sub    $0x1,%eax
64ac80ee:	0f 85 59 02 00 00    	jne    64ac834d <_lzss_decompress+0x4ad>
64ac80f4:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac80f9:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac80fc:	83 c6 02             	add    $0x2,%esi
64ac80ff:	c1 e0 08             	shl    $0x8,%eax
64ac8102:	89 c2                	mov    %eax,%edx
64ac8104:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
64ac8109:	09 d0                	or     %edx,%eax
64ac810b:	09 c3                	or     %eax,%ebx
64ac810d:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac8112:	01 db                	add    %ebx,%ebx
64ac8114:	01 db                	add    %ebx,%ebx
64ac8116:	83 e8 01             	sub    $0x1,%eax
64ac8119:	0f 85 59 02 00 00    	jne    64ac8378 <_lzss_decompress+0x4d8>
64ac811f:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac8124:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac8127:	83 c6 02             	add    $0x2,%esi
64ac812a:	c1 e0 08             	shl    $0x8,%eax
64ac812d:	89 c2                	mov    %eax,%edx
64ac812f:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
64ac8134:	09 d0                	or     %edx,%eax
64ac8136:	09 c3                	or     %eax,%ebx
64ac8138:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac813d:	01 db                	add    %ebx,%ebx
64ac813f:	01 db                	add    %ebx,%ebx
64ac8141:	83 e8 01             	sub    $0x1,%eax
64ac8144:	0f 85 59 02 00 00    	jne    64ac83a3 <_lzss_decompress+0x503>
64ac814a:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac814f:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac8152:	83 c6 02             	add    $0x2,%esi
64ac8155:	c1 e0 08             	shl    $0x8,%eax
64ac8158:	89 c2                	mov    %eax,%edx
64ac815a:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
64ac815f:	09 d0                	or     %edx,%eax
64ac8161:	09 c3                	or     %eax,%ebx
64ac8163:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac8168:	01 db                	add    %ebx,%ebx
64ac816a:	01 db                	add    %ebx,%ebx
64ac816c:	89 da                	mov    %ebx,%edx
64ac816e:	0f b7 db             	movzwl %bx,%ebx
64ac8171:	c1 ea 10             	shr    $0x10,%edx
64ac8174:	83 f8 01             	cmp    $0x1,%eax
64ac8177:	0f 84 93 02 00 00    	je     64ac8410 <_lzss_decompress+0x570>
64ac817d:	01 db                	add    %ebx,%ebx
64ac817f:	83 e8 02             	sub    $0x2,%eax
64ac8182:	0f 85 53 02 00 00    	jne    64ac83db <_lzss_decompress+0x53b>
64ac8188:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac818b:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac8190:	83 c6 02             	add    $0x2,%esi
64ac8193:	0f b6 4c 0d 00       	movzbl 0x0(%ebp,%ecx,1),%ecx
64ac8198:	c1 e0 08             	shl    $0x8,%eax
64ac819b:	09 c1                	or     %eax,%ecx
64ac819d:	b8 0e 00 00 00       	mov    $0xe,%eax
64ac81a2:	09 cb                	or     %ecx,%ebx
64ac81a4:	8d 0c 9d 00 00 00 00 	lea    0x0(,%ebx,4),%ecx
64ac81ab:	83 e8 01             	sub    $0x1,%eax
64ac81ae:	89 04 24             	mov    %eax,(%esp)
64ac81b1:	8d 04 09             	lea    (%ecx,%ecx,1),%eax
64ac81b4:	8b 5c 24 38          	mov    0x38(%esp),%ebx
64ac81b8:	89 44 24 08          	mov    %eax,0x8(%esp)
64ac81bc:	c1 e8 10             	shr    $0x10,%eax
64ac81bf:	8d 48 03             	lea    0x3(%eax),%ecx
64ac81c2:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac81c6:	8d 47 fd             	lea    -0x3(%edi),%eax
64ac81c9:	29 d0                	sub    %edx,%eax
64ac81cb:	89 4c 24 04          	mov    %ecx,0x4(%esp)
64ac81cf:	8b 4c 24 38          	mov    0x38(%esp),%ecx
64ac81d3:	01 c3                	add    %eax,%ebx
64ac81d5:	89 44 24 10          	mov    %eax,0x10(%esp)
64ac81d9:	8d 47 01             	lea    0x1(%edi),%eax
64ac81dc:	29 d0                	sub    %edx,%eax
64ac81de:	01 f9                	add    %edi,%ecx
64ac81e0:	39 c7                	cmp    %eax,%edi
64ac81e2:	8d 47 04             	lea    0x4(%edi),%eax
64ac81e5:	0f 9d c2             	setge  %dl
64ac81e8:	39 44 24 10          	cmp    %eax,0x10(%esp)
64ac81ec:	0f 9d c0             	setge  %al
64ac81ef:	09 d0                	or     %edx,%eax
64ac81f1:	89 da                	mov    %ebx,%edx
64ac81f3:	09 ca                	or     %ecx,%edx
64ac81f5:	83 e2 03             	and    $0x3,%edx
64ac81f8:	0f 94 c2             	sete   %dl
64ac81fb:	84 d0                	test   %dl,%al
64ac81fd:	0f 84 5e 02 00 00    	je     64ac8461 <_lzss_decompress+0x5c1>
64ac8203:	83 7c 24 04 09       	cmpl   $0x9,0x4(%esp)
64ac8208:	0f 86 53 02 00 00    	jbe    64ac8461 <_lzss_decompress+0x5c1>
64ac820e:	8b 44 24 0c          	mov    0xc(%esp),%eax
64ac8212:	89 74 24 1c          	mov    %esi,0x1c(%esp)
64ac8216:	8d 50 ff             	lea    -0x1(%eax),%edx
64ac8219:	c1 ea 02             	shr    $0x2,%edx
64ac821c:	83 c2 01             	add    $0x1,%edx
64ac821f:	8d 04 95 00 00 00 00 	lea    0x0(,%edx,4),%eax
64ac8226:	89 44 24 18          	mov    %eax,0x18(%esp)
64ac822a:	31 c0                	xor    %eax,%eax
64ac822c:	8b 34 83             	mov    (%ebx,%eax,4),%esi
64ac822f:	89 34 81             	mov    %esi,(%ecx,%eax,4)
64ac8232:	83 c0 01             	add    $0x1,%eax
64ac8235:	39 d0                	cmp    %edx,%eax
64ac8237:	72 f3                	jb     64ac822c <_lzss_decompress+0x38c>
64ac8239:	8b 5c 24 18          	mov    0x18(%esp),%ebx
64ac823d:	8b 44 24 10          	mov    0x10(%esp),%eax
64ac8241:	8b 74 24 1c          	mov    0x1c(%esp),%esi
64ac8245:	01 d8                	add    %ebx,%eax
64ac8247:	89 da                	mov    %ebx,%edx
64ac8249:	89 44 24 10          	mov    %eax,0x10(%esp)
64ac824d:	8b 44 24 04          	mov    0x4(%esp),%eax
64ac8251:	01 fa                	add    %edi,%edx
64ac8253:	89 c1                	mov    %eax,%ecx
64ac8255:	29 d9                	sub    %ebx,%ecx
64ac8257:	39 d8                	cmp    %ebx,%eax
64ac8259:	74 39                	je     64ac8294 <_lzss_decompress+0x3f4>
64ac825b:	8b 44 24 10          	mov    0x10(%esp),%eax
64ac825f:	8b 5c 24 38          	mov    0x38(%esp),%ebx
64ac8263:	83 f9 01             	cmp    $0x1,%ecx
64ac8266:	0f b6 1c 03          	movzbl (%ebx,%eax,1),%ebx
64ac826a:	8b 44 24 38          	mov    0x38(%esp),%eax
64ac826e:	88 1c 10             	mov    %bl,(%eax,%edx,1)
64ac8271:	74 21                	je     64ac8294 <_lzss_decompress+0x3f4>
64ac8273:	8b 5c 24 10          	mov    0x10(%esp),%ebx
64ac8277:	83 f9 02             	cmp    $0x2,%ecx
64ac827a:	0f b6 5c 18 01       	movzbl 0x1(%eax,%ebx,1),%ebx
64ac827f:	88 5c 10 01          	mov    %bl,0x1(%eax,%edx,1)
64ac8283:	74 0f                	je     64ac8294 <_lzss_decompress+0x3f4>
64ac8285:	89 c1                	mov    %eax,%ecx
64ac8287:	8b 44 24 10          	mov    0x10(%esp),%eax
64ac828b:	0f b6 44 01 02       	movzbl 0x2(%ecx,%eax,1),%eax
64ac8290:	88 44 11 02          	mov    %al,0x2(%ecx,%edx,1)
64ac8294:	8b 44 24 0c          	mov    0xc(%esp),%eax
64ac8298:	8d 7c 07 03          	lea    0x3(%edi,%eax,1),%edi
64ac829c:	e9 44 fc ff ff       	jmp    64ac7ee5 <_lzss_decompress+0x45>
64ac82a1:	85 c0                	test   %eax,%eax
64ac82a3:	0f b7 da             	movzwl %dx,%ebx
64ac82a6:	0f 85 bc fd ff ff    	jne    64ac8068 <_lzss_decompress+0x1c8>
64ac82ac:	0f b6 54 35 00       	movzbl 0x0(%ebp,%esi,1),%edx
64ac82b1:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac82b4:	83 c6 02             	add    $0x2,%esi
64ac82b7:	89 d0                	mov    %edx,%eax
64ac82b9:	0f b6 54 0d 00       	movzbl 0x0(%ebp,%ecx,1),%edx
64ac82be:	c1 e0 08             	shl    $0x8,%eax
64ac82c1:	09 c2                	or     %eax,%edx
64ac82c3:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac82c8:	09 d3                	or     %edx,%ebx
64ac82ca:	01 db                	add    %ebx,%ebx
64ac82cc:	01 db                	add    %ebx,%ebx
64ac82ce:	83 e8 01             	sub    $0x1,%eax
64ac82d1:	0f 85 bc fd ff ff    	jne    64ac8093 <_lzss_decompress+0x1f3>
64ac82d7:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac82dc:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac82df:	83 c6 02             	add    $0x2,%esi
64ac82e2:	c1 e0 08             	shl    $0x8,%eax
64ac82e5:	89 c2                	mov    %eax,%edx
64ac82e7:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
64ac82ec:	09 d0                	or     %edx,%eax
64ac82ee:	09 c3                	or     %eax,%ebx
64ac82f0:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac82f5:	01 db                	add    %ebx,%ebx
64ac82f7:	01 db                	add    %ebx,%ebx
64ac82f9:	83 e8 01             	sub    $0x1,%eax
64ac82fc:	0f 85 bc fd ff ff    	jne    64ac80be <_lzss_decompress+0x21e>
64ac8302:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac8307:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac830a:	83 c6 02             	add    $0x2,%esi
64ac830d:	c1 e0 08             	shl    $0x8,%eax
64ac8310:	89 c2                	mov    %eax,%edx
64ac8312:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
64ac8317:	09 d0                	or     %edx,%eax
64ac8319:	09 c3                	or     %eax,%ebx
64ac831b:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac8320:	01 db                	add    %ebx,%ebx
64ac8322:	01 db                	add    %ebx,%ebx
64ac8324:	83 e8 01             	sub    $0x1,%eax
64ac8327:	0f 85 bc fd ff ff    	jne    64ac80e9 <_lzss_decompress+0x249>
64ac832d:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac8332:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac8335:	83 c6 02             	add    $0x2,%esi
64ac8338:	c1 e0 08             	shl    $0x8,%eax
64ac833b:	89 c2                	mov    %eax,%edx
64ac833d:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
64ac8342:	09 d0                	or     %edx,%eax
64ac8344:	09 c3                	or     %eax,%ebx
64ac8346:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac834b:	01 db                	add    %ebx,%ebx
64ac834d:	01 db                	add    %ebx,%ebx
64ac834f:	83 e8 01             	sub    $0x1,%eax
64ac8352:	0f 85 bc fd ff ff    	jne    64ac8114 <_lzss_decompress+0x274>
64ac8358:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac835d:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac8360:	83 c6 02             	add    $0x2,%esi
64ac8363:	c1 e0 08             	shl    $0x8,%eax
64ac8366:	89 c2                	mov    %eax,%edx
64ac8368:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
64ac836d:	09 d0                	or     %edx,%eax
64ac836f:	09 c3                	or     %eax,%ebx
64ac8371:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac8376:	01 db                	add    %ebx,%ebx
64ac8378:	01 db                	add    %ebx,%ebx
64ac837a:	83 e8 01             	sub    $0x1,%eax
64ac837d:	0f 85 bc fd ff ff    	jne    64ac813f <_lzss_decompress+0x29f>
64ac8383:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac8388:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac838b:	83 c6 02             	add    $0x2,%esi
64ac838e:	c1 e0 08             	shl    $0x8,%eax
64ac8391:	89 c2                	mov    %eax,%edx
64ac8393:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
64ac8398:	09 d0                	or     %edx,%eax
64ac839a:	09 c3                	or     %eax,%ebx
64ac839c:	b8 0f 00 00 00       	mov    $0xf,%eax
64ac83a1:	01 db                	add    %ebx,%ebx
64ac83a3:	01 db                	add    %ebx,%ebx
64ac83a5:	83 e8 01             	sub    $0x1,%eax
64ac83a8:	0f 85 bc fd ff ff    	jne    64ac816a <_lzss_decompress+0x2ca>
64ac83ae:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac83b3:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac83b6:	83 c6 02             	add    $0x2,%esi
64ac83b9:	c1 e0 08             	shl    $0x8,%eax
64ac83bc:	89 c2                	mov    %eax,%edx
64ac83be:	0f b6 44 0d 00       	movzbl 0x0(%ebp,%ecx,1),%eax
64ac83c3:	09 d0                	or     %edx,%eax
64ac83c5:	09 c3                	or     %eax,%ebx
64ac83c7:	b8 0e 00 00 00       	mov    $0xe,%eax
64ac83cc:	8d 14 1b             	lea    (%ebx,%ebx,1),%edx
64ac83cf:	c1 e3 02             	shl    $0x2,%ebx
64ac83d2:	81 e3 fe ff 01 00    	and    $0x1fffe,%ebx
64ac83d8:	c1 ea 10             	shr    $0x10,%edx
64ac83db:	83 e8 01             	sub    $0x1,%eax
64ac83de:	8d 0c 1b             	lea    (%ebx,%ebx,1),%ecx
64ac83e1:	75 50                	jne    64ac8433 <_lzss_decompress+0x593>
64ac83e3:	8d 46 01             	lea    0x1(%esi),%eax
64ac83e6:	0f b6 5c 35 00       	movzbl 0x0(%ebp,%esi,1),%ebx
64ac83eb:	c7 04 24 0e 00 00 00 	movl   $0xe,(%esp)
64ac83f2:	83 c6 02             	add    $0x2,%esi
64ac83f5:	0f b6 44 05 00       	movzbl 0x0(%ebp,%eax,1),%eax
64ac83fa:	c1 e3 08             	shl    $0x8,%ebx
64ac83fd:	09 d8                	or     %ebx,%eax
64ac83ff:	09 c1                	or     %eax,%ecx
64ac8401:	01 c9                	add    %ecx,%ecx
64ac8403:	e9 a9 fd ff ff       	jmp    64ac81b1 <_lzss_decompress+0x311>
64ac8408:	90                   	nop
64ac8409:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac8410:	8d 4e 01             	lea    0x1(%esi),%ecx
64ac8413:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac8418:	83 c6 02             	add    $0x2,%esi
64ac841b:	0f b6 4c 0d 00       	movzbl 0x0(%ebp,%ecx,1),%ecx
64ac8420:	c1 e0 08             	shl    $0x8,%eax
64ac8423:	09 c1                	or     %eax,%ecx
64ac8425:	b8 0e 00 00 00       	mov    $0xe,%eax
64ac842a:	09 cb                	or     %ecx,%ebx
64ac842c:	8d 0c 9d 00 00 00 00 	lea    0x0(,%ebx,4),%ecx
64ac8433:	01 c9                	add    %ecx,%ecx
64ac8435:	83 e8 01             	sub    $0x1,%eax
64ac8438:	0f 85 6d fd ff ff    	jne    64ac81ab <_lzss_decompress+0x30b>
64ac843e:	8d 46 01             	lea    0x1(%esi),%eax
64ac8441:	0f b6 5c 35 00       	movzbl 0x0(%ebp,%esi,1),%ebx
64ac8446:	c7 04 24 0f 00 00 00 	movl   $0xf,(%esp)
64ac844d:	83 c6 02             	add    $0x2,%esi
64ac8450:	0f b6 44 05 00       	movzbl 0x0(%ebp,%eax,1),%eax
64ac8455:	c1 e3 08             	shl    $0x8,%ebx
64ac8458:	09 d8                	or     %ebx,%eax
64ac845a:	09 c1                	or     %eax,%ecx
64ac845c:	e9 50 fd ff ff       	jmp    64ac81b1 <_lzss_decompress+0x311>
64ac8461:	31 c0                	xor    %eax,%eax
64ac8463:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
64ac8467:	88 14 01             	mov    %dl,(%ecx,%eax,1)
64ac846a:	83 c0 01             	add    $0x1,%eax
64ac846d:	39 44 24 04          	cmp    %eax,0x4(%esp)
64ac8471:	75 f0                	jne    64ac8463 <_lzss_decompress+0x5c3>
64ac8473:	e9 1c fe ff ff       	jmp    64ac8294 <_lzss_decompress+0x3f4>
64ac8478:	8b 04 24             	mov    (%esp),%eax
64ac847b:	c1 e1 02             	shl    $0x2,%ecx
64ac847e:	83 e8 02             	sub    $0x2,%eax
64ac8481:	0f 85 a9 fa ff ff    	jne    64ac7f30 <_lzss_decompress+0x90>
64ac8487:	0f b6 54 35 00       	movzbl 0x0(%ebp,%esi,1),%edx
64ac848c:	8d 5e 01             	lea    0x1(%esi),%ebx
64ac848f:	83 c6 02             	add    $0x2,%esi
64ac8492:	89 d0                	mov    %edx,%eax
64ac8494:	0f b6 54 1d 00       	movzbl 0x0(%ebp,%ebx,1),%edx
64ac8499:	c1 e0 08             	shl    $0x8,%eax
64ac849c:	09 c2                	or     %eax,%edx
64ac849e:	09 d1                	or     %edx,%ecx
64ac84a0:	8d 14 8d 00 00 00 00 	lea    0x0(,%ecx,4),%edx
64ac84a7:	b9 0e 00 00 00       	mov    $0xe,%ecx
64ac84ac:	01 d2                	add    %edx,%edx
64ac84ae:	83 e9 01             	sub    $0x1,%ecx
64ac84b1:	0f 85 a8 fa ff ff    	jne    64ac7f5f <_lzss_decompress+0xbf>
64ac84b7:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac84bc:	8d 5e 01             	lea    0x1(%esi),%ebx
64ac84bf:	83 c6 02             	add    $0x2,%esi
64ac84c2:	c1 e0 08             	shl    $0x8,%eax
64ac84c5:	89 c1                	mov    %eax,%ecx
64ac84c7:	0f b6 44 1d 00       	movzbl 0x0(%ebp,%ebx,1),%eax
64ac84cc:	09 c8                	or     %ecx,%eax
64ac84ce:	09 c2                	or     %eax,%edx
64ac84d0:	8d 04 95 00 00 00 00 	lea    0x0(,%edx,4),%eax
64ac84d7:	ba 0e 00 00 00       	mov    $0xe,%edx
64ac84dc:	83 ea 01             	sub    $0x1,%edx
64ac84df:	8d 0c 00             	lea    (%eax,%eax,1),%ecx
64ac84e2:	0f 85 a7 fa ff ff    	jne    64ac7f8f <_lzss_decompress+0xef>
64ac84e8:	0f b6 44 35 00       	movzbl 0x0(%ebp,%esi,1),%eax
64ac84ed:	8d 5e 01             	lea    0x1(%esi),%ebx
64ac84f0:	c7 04 24 0f 00 00 00 	movl   $0xf,(%esp)
64ac84f7:	83 c6 02             	add    $0x2,%esi
64ac84fa:	c1 e0 08             	shl    $0x8,%eax
64ac84fd:	89 c2                	mov    %eax,%edx
64ac84ff:	0f b6 44 1d 00       	movzbl 0x0(%ebp,%ebx,1),%eax
64ac8504:	09 d0                	or     %edx,%eax
64ac8506:	09 c1                	or     %eax,%ecx
64ac8508:	e9 88 fa ff ff       	jmp    64ac7f95 <_lzss_decompress+0xf5>
64ac850d:	8d 76 00             	lea    0x0(%esi),%esi

64ac8510 <_lzss_getdecompressedsize>:
64ac8510:	53                   	push   %ebx
64ac8511:	8b 5c 24 08          	mov    0x8(%esp),%ebx
64ac8515:	8b 4c 24 0c          	mov    0xc(%esp),%ecx
64ac8519:	0f b6 03             	movzbl (%ebx),%eax
64ac851c:	0f b6 53 01          	movzbl 0x1(%ebx),%edx
64ac8520:	c1 e0 08             	shl    $0x8,%eax
64ac8523:	09 d0                	or     %edx,%eax
64ac8525:	c1 e0 10             	shl    $0x10,%eax
64ac8528:	89 01                	mov    %eax,(%ecx)
64ac852a:	0f b6 53 02          	movzbl 0x2(%ebx),%edx
64ac852e:	0f b6 5b 03          	movzbl 0x3(%ebx),%ebx
64ac8532:	c1 e2 08             	shl    $0x8,%edx
64ac8535:	09 da                	or     %ebx,%edx
64ac8537:	09 d0                	or     %edx,%eax
64ac8539:	89 01                	mov    %eax,(%ecx)
64ac853b:	31 c0                	xor    %eax,%eax
64ac853d:	5b                   	pop    %ebx
64ac853e:	c3                   	ret
64ac853f:	90                   	nop

64ac8540 <_lz_decompress>:
64ac8540:	55                   	push   %ebp
64ac8541:	57                   	push   %edi
64ac8542:	56                   	push   %esi
64ac8543:	53                   	push   %ebx
64ac8544:	83 ec 10             	sub    $0x10,%esp
64ac8547:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac854b:	8b 6c 24 24          	mov    0x24(%esp),%ebp
64ac854f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
64ac8555:	0f b6 45 00          	movzbl 0x0(%ebp),%eax
64ac8559:	3c 11                	cmp    $0x11,%al
64ac855b:	0f 86 bf 01 00 00    	jbe    64ac8720 <_lz_decompress+0x1e0>
64ac8561:	8d 50 ef             	lea    -0x11(%eax),%edx
64ac8564:	8d 7d 01             	lea    0x1(%ebp),%edi
64ac8567:	83 fa 03             	cmp    $0x3,%edx
64ac856a:	89 f9                	mov    %edi,%ecx
64ac856c:	89 3c 24             	mov    %edi,(%esp)
64ac856f:	89 d3                	mov    %edx,%ebx
64ac8571:	0f 8f 99 02 00 00    	jg     64ac8810 <_lz_decompress+0x2d0>
64ac8577:	8b 54 24 2c          	mov    0x2c(%esp),%edx
64ac857b:	8d 47 04             	lea    0x4(%edi),%eax
64ac857e:	39 c2                	cmp    %eax,%edx
64ac8580:	0f 93 c0             	setae  %al
64ac8583:	89 c6                	mov    %eax,%esi
64ac8585:	8d 42 04             	lea    0x4(%edx),%eax
64ac8588:	39 c7                	cmp    %eax,%edi
64ac858a:	0f 93 c0             	setae  %al
64ac858d:	09 f0                	or     %esi,%eax
64ac858f:	83 fb 09             	cmp    $0x9,%ebx
64ac8592:	0f 97 c1             	seta   %cl
64ac8595:	84 c8                	test   %cl,%al
64ac8597:	0f 84 f3 03 00 00    	je     64ac8990 <_lz_decompress+0x450>
64ac859d:	89 d0                	mov    %edx,%eax
64ac859f:	89 f9                	mov    %edi,%ecx
64ac85a1:	09 f8                	or     %edi,%eax
64ac85a3:	a8 03                	test   $0x3,%al
64ac85a5:	0f 85 e5 03 00 00    	jne    64ac8990 <_lz_decompress+0x450>
64ac85ab:	8d 43 fc             	lea    -0x4(%ebx),%eax
64ac85ae:	31 f6                	xor    %esi,%esi
64ac85b0:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac85b4:	c1 e8 02             	shr    $0x2,%eax
64ac85b7:	83 c0 01             	add    $0x1,%eax
64ac85ba:	8d 3c 85 00 00 00 00 	lea    0x0(,%eax,4),%edi
64ac85c1:	8b 1c b1             	mov    (%ecx,%esi,4),%ebx
64ac85c4:	89 1c b2             	mov    %ebx,(%edx,%esi,4)
64ac85c7:	83 c6 01             	add    $0x1,%esi
64ac85ca:	39 c6                	cmp    %eax,%esi
64ac85cc:	72 f3                	jb     64ac85c1 <_lz_decompress+0x81>
64ac85ce:	8b 5c 24 04          	mov    0x4(%esp),%ebx
64ac85d2:	89 ce                	mov    %ecx,%esi
64ac85d4:	89 0c 24             	mov    %ecx,(%esp)
64ac85d7:	01 fe                	add    %edi,%esi
64ac85d9:	8d 04 3a             	lea    (%edx,%edi,1),%eax
64ac85dc:	89 d9                	mov    %ebx,%ecx
64ac85de:	29 f9                	sub    %edi,%ecx
64ac85e0:	39 fb                	cmp    %edi,%ebx
64ac85e2:	89 4c 24 04          	mov    %ecx,0x4(%esp)
64ac85e6:	74 1f                	je     64ac8607 <_lz_decompress+0xc7>
64ac85e8:	89 cf                	mov    %ecx,%edi
64ac85ea:	0f b6 0e             	movzbl (%esi),%ecx
64ac85ed:	83 ff 01             	cmp    $0x1,%edi
64ac85f0:	88 08                	mov    %cl,(%eax)
64ac85f2:	74 13                	je     64ac8607 <_lz_decompress+0xc7>
64ac85f4:	0f b6 4e 01          	movzbl 0x1(%esi),%ecx
64ac85f8:	83 ff 02             	cmp    $0x2,%edi
64ac85fb:	88 48 01             	mov    %cl,0x1(%eax)
64ac85fe:	74 07                	je     64ac8607 <_lz_decompress+0xc7>
64ac8600:	0f b6 4e 02          	movzbl 0x2(%esi),%ecx
64ac8604:	88 48 02             	mov    %cl,0x2(%eax)
64ac8607:	8b 04 24             	mov    (%esp),%eax
64ac860a:	8d 34 1a             	lea    (%edx,%ebx,1),%esi
64ac860d:	8d 54 18 01          	lea    0x1(%eax,%ebx,1),%edx
64ac8611:	0f b6 04 18          	movzbl (%eax,%ebx,1),%eax
64ac8615:	83 f8 3f             	cmp    $0x3f,%eax
64ac8618:	0f 86 22 03 00 00    	jbe    64ac8940 <_lz_decompress+0x400>
64ac861e:	66 90                	xchg   %ax,%ax
64ac8620:	8d 7a 01             	lea    0x1(%edx),%edi
64ac8623:	0f b6 12             	movzbl (%edx),%edx
64ac8626:	89 3c 24             	mov    %edi,(%esp)
64ac8629:	89 c7                	mov    %eax,%edi
64ac862b:	c1 e8 05             	shr    $0x5,%eax
64ac862e:	c1 ef 02             	shr    $0x2,%edi
64ac8631:	83 e8 01             	sub    $0x1,%eax
64ac8634:	83 e7 07             	and    $0x7,%edi
64ac8637:	c1 e2 03             	shl    $0x3,%edx
64ac863a:	f7 d7                	not    %edi
64ac863c:	29 d7                	sub    %edx,%edi
64ac863e:	01 f7                	add    %esi,%edi
64ac8640:	0f b6 17             	movzbl (%edi),%edx
64ac8643:	8d 4f 02             	lea    0x2(%edi),%ecx
64ac8646:	83 c7 06             	add    $0x6,%edi
64ac8649:	89 cb                	mov    %ecx,%ebx
64ac864b:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac864f:	88 16                	mov    %dl,(%esi)
64ac8651:	0f b6 4f fb          	movzbl -0x5(%edi),%ecx
64ac8655:	8d 56 02             	lea    0x2(%esi),%edx
64ac8658:	39 fa                	cmp    %edi,%edx
64ac865a:	88 4e 01             	mov    %cl,0x1(%esi)
64ac865d:	0f 93 c1             	setae  %cl
64ac8660:	83 c6 06             	add    $0x6,%esi
64ac8663:	39 f3                	cmp    %esi,%ebx
64ac8665:	89 cf                	mov    %ecx,%edi
64ac8667:	0f 93 c1             	setae  %cl
64ac866a:	89 ce                	mov    %ecx,%esi
64ac866c:	09 fe                	or     %edi,%esi
64ac866e:	83 f8 09             	cmp    $0x9,%eax
64ac8671:	0f 97 c1             	seta   %cl
64ac8674:	89 cf                	mov    %ecx,%edi
64ac8676:	89 f1                	mov    %esi,%ecx
64ac8678:	89 fb                	mov    %edi,%ebx
64ac867a:	84 d9                	test   %bl,%cl
64ac867c:	0f 84 3e 04 00 00    	je     64ac8ac0 <_lz_decompress+0x580>
64ac8682:	8b 74 24 04          	mov    0x4(%esp),%esi
64ac8686:	09 d6                	or     %edx,%esi
64ac8688:	83 e6 03             	and    $0x3,%esi
64ac868b:	0f 85 2f 04 00 00    	jne    64ac8ac0 <_lz_decompress+0x580>
64ac8691:	8d 78 fc             	lea    -0x4(%eax),%edi
64ac8694:	8b 0c 24             	mov    (%esp),%ecx
64ac8697:	31 f6                	xor    %esi,%esi
64ac8699:	89 44 24 0c          	mov    %eax,0xc(%esp)
64ac869d:	c1 ef 02             	shr    $0x2,%edi
64ac86a0:	83 c7 01             	add    $0x1,%edi
64ac86a3:	8d 1c bd 00 00 00 00 	lea    0x0(,%edi,4),%ebx
64ac86aa:	89 5c 24 08          	mov    %ebx,0x8(%esp)
64ac86ae:	8b 5c 24 04          	mov    0x4(%esp),%ebx
64ac86b2:	8b 04 b3             	mov    (%ebx,%esi,4),%eax
64ac86b5:	89 04 b2             	mov    %eax,(%edx,%esi,4)
64ac86b8:	83 c6 01             	add    $0x1,%esi
64ac86bb:	39 fe                	cmp    %edi,%esi
64ac86bd:	72 f3                	jb     64ac86b2 <_lz_decompress+0x172>
64ac86bf:	8b 44 24 0c          	mov    0xc(%esp),%eax
64ac86c3:	89 0c 24             	mov    %ecx,(%esp)
64ac86c6:	8b 4c 24 08          	mov    0x8(%esp),%ecx
64ac86ca:	89 5c 24 04          	mov    %ebx,0x4(%esp)
64ac86ce:	89 c7                	mov    %eax,%edi
64ac86d0:	89 cb                	mov    %ecx,%ebx
64ac86d2:	29 cf                	sub    %ecx,%edi
64ac86d4:	03 5c 24 04          	add    0x4(%esp),%ebx
64ac86d8:	39 c8                	cmp    %ecx,%eax
64ac86da:	8d 34 0a             	lea    (%edx,%ecx,1),%esi
64ac86dd:	74 1d                	je     64ac86fc <_lz_decompress+0x1bc>
64ac86df:	0f b6 0b             	movzbl (%ebx),%ecx
64ac86e2:	83 ff 01             	cmp    $0x1,%edi
64ac86e5:	88 0e                	mov    %cl,(%esi)
64ac86e7:	74 13                	je     64ac86fc <_lz_decompress+0x1bc>
64ac86e9:	0f b6 4b 01          	movzbl 0x1(%ebx),%ecx
64ac86ed:	83 ff 02             	cmp    $0x2,%edi
64ac86f0:	88 4e 01             	mov    %cl,0x1(%esi)
64ac86f3:	74 07                	je     64ac86fc <_lz_decompress+0x1bc>
64ac86f5:	0f b6 5b 02          	movzbl 0x2(%ebx),%ebx
64ac86f9:	88 5e 02             	mov    %bl,0x2(%esi)
64ac86fc:	01 c2                	add    %eax,%edx
64ac86fe:	8b 04 24             	mov    (%esp),%eax
64ac8701:	0f b6 58 fe          	movzbl -0x2(%eax),%ebx
64ac8705:	83 e3 03             	and    $0x3,%ebx
64ac8708:	0f 84 ef 01 00 00    	je     64ac88fd <_lz_decompress+0x3bd>
64ac870e:	66 90                	xchg   %ax,%ax
64ac8710:	0f b6 db             	movzbl %bl,%ebx
64ac8713:	89 c7                	mov    %eax,%edi
64ac8715:	e9 61 fe ff ff       	jmp    64ac857b <_lz_decompress+0x3b>
64ac871a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac8720:	8b 74 24 2c          	mov    0x2c(%esp),%esi
64ac8724:	89 2c 24             	mov    %ebp,(%esp)
64ac8727:	89 eb                	mov    %ebp,%ebx
64ac8729:	83 f8 0f             	cmp    $0xf,%eax
64ac872c:	8d 53 01             	lea    0x1(%ebx),%edx
64ac872f:	0f 87 e0 fe ff ff    	ja     64ac8615 <_lz_decompress+0xd5>
64ac8735:	85 c0                	test   %eax,%eax
64ac8737:	0f 84 d3 01 00 00    	je     64ac8910 <_lz_decompress+0x3d0>
64ac873d:	0f b6 0a             	movzbl (%edx),%ecx
64ac8740:	8d 7e 03             	lea    0x3(%esi),%edi
64ac8743:	89 3c 24             	mov    %edi,(%esp)
64ac8746:	88 0e                	mov    %cl,(%esi)
64ac8748:	0f b6 4a 01          	movzbl 0x1(%edx),%ecx
64ac874c:	88 4e 01             	mov    %cl,0x1(%esi)
64ac874f:	0f b6 5a 02          	movzbl 0x2(%edx),%ebx
64ac8753:	8d 4a 03             	lea    0x3(%edx),%ecx
64ac8756:	83 c2 07             	add    $0x7,%edx
64ac8759:	39 d7                	cmp    %edx,%edi
64ac875b:	0f 93 c2             	setae  %dl
64ac875e:	83 c6 07             	add    $0x7,%esi
64ac8761:	88 5e fb             	mov    %bl,-0x5(%esi)
64ac8764:	39 f1                	cmp    %esi,%ecx
64ac8766:	0f 93 c3             	setae  %bl
64ac8769:	89 de                	mov    %ebx,%esi
64ac876b:	09 f2                	or     %esi,%edx
64ac876d:	83 f8 09             	cmp    $0x9,%eax
64ac8770:	0f 97 c3             	seta   %bl
64ac8773:	84 da                	test   %bl,%dl
64ac8775:	0f 84 95 02 00 00    	je     64ac8a10 <_lz_decompress+0x4d0>
64ac877b:	89 fa                	mov    %edi,%edx
64ac877d:	89 fb                	mov    %edi,%ebx
64ac877f:	09 ca                	or     %ecx,%edx
64ac8781:	83 e2 03             	and    $0x3,%edx
64ac8784:	0f 85 86 02 00 00    	jne    64ac8a10 <_lz_decompress+0x4d0>
64ac878a:	8d 78 fc             	lea    -0x4(%eax),%edi
64ac878d:	31 d2                	xor    %edx,%edx
64ac878f:	89 04 24             	mov    %eax,(%esp)
64ac8792:	c1 ef 02             	shr    $0x2,%edi
64ac8795:	83 c7 01             	add    $0x1,%edi
64ac8798:	8d 34 bd 00 00 00 00 	lea    0x0(,%edi,4),%esi
64ac879f:	8b 04 91             	mov    (%ecx,%edx,4),%eax
64ac87a2:	89 04 93             	mov    %eax,(%ebx,%edx,4)
64ac87a5:	83 c2 01             	add    $0x1,%edx
64ac87a8:	39 fa                	cmp    %edi,%edx
64ac87aa:	72 f3                	jb     64ac879f <_lz_decompress+0x25f>
64ac87ac:	8b 04 24             	mov    (%esp),%eax
64ac87af:	89 df                	mov    %ebx,%edi
64ac87b1:	89 1c 24             	mov    %ebx,(%esp)
64ac87b4:	01 f7                	add    %esi,%edi
64ac87b6:	89 fb                	mov    %edi,%ebx
64ac87b8:	8d 3c 31             	lea    (%ecx,%esi,1),%edi
64ac87bb:	89 c2                	mov    %eax,%edx
64ac87bd:	29 f2                	sub    %esi,%edx
64ac87bf:	39 f0                	cmp    %esi,%eax
64ac87c1:	89 54 24 04          	mov    %edx,0x4(%esp)
64ac87c5:	8d 14 01             	lea    (%ecx,%eax,1),%edx
64ac87c8:	74 21                	je     64ac87eb <_lz_decompress+0x2ab>
64ac87ca:	0f b6 0f             	movzbl (%edi),%ecx
64ac87cd:	8b 74 24 04          	mov    0x4(%esp),%esi
64ac87d1:	83 fe 01             	cmp    $0x1,%esi
64ac87d4:	88 0b                	mov    %cl,(%ebx)
64ac87d6:	74 13                	je     64ac87eb <_lz_decompress+0x2ab>
64ac87d8:	0f b6 4f 01          	movzbl 0x1(%edi),%ecx
64ac87dc:	83 fe 02             	cmp    $0x2,%esi
64ac87df:	88 4b 01             	mov    %cl,0x1(%ebx)
64ac87e2:	74 07                	je     64ac87eb <_lz_decompress+0x2ab>
64ac87e4:	0f b6 4f 02          	movzbl 0x2(%edi),%ecx
64ac87e8:	88 4b 02             	mov    %cl,0x2(%ebx)
64ac87eb:	8b 34 24             	mov    (%esp),%esi
64ac87ee:	01 c6                	add    %eax,%esi
64ac87f0:	0f b6 02             	movzbl (%edx),%eax
64ac87f3:	83 f8 0f             	cmp    $0xf,%eax
64ac87f6:	0f 86 c1 00 00 00    	jbe    64ac88bd <_lz_decompress+0x37d>
64ac87fc:	83 c2 01             	add    $0x1,%edx
64ac87ff:	83 f8 3f             	cmp    $0x3f,%eax
64ac8802:	0f 86 38 01 00 00    	jbe    64ac8940 <_lz_decompress+0x400>
64ac8808:	e9 13 fe ff ff       	jmp    64ac8620 <_lz_decompress+0xe0>
64ac880d:	8d 76 00             	lea    0x0(%esi),%esi
64ac8810:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
64ac8814:	8d 5f 04             	lea    0x4(%edi),%ebx
64ac8817:	89 cf                	mov    %ecx,%edi
64ac8819:	39 d9                	cmp    %ebx,%ecx
64ac881b:	8d 5d 05             	lea    0x5(%ebp),%ebx
64ac881e:	0f 93 c1             	setae  %cl
64ac8821:	39 5c 24 2c          	cmp    %ebx,0x2c(%esp)
64ac8825:	89 ce                	mov    %ecx,%esi
64ac8827:	0f 93 c3             	setae  %bl
64ac882a:	09 f3                	or     %esi,%ebx
64ac882c:	83 fa 09             	cmp    $0x9,%edx
64ac882f:	0f 97 c1             	seta   %cl
64ac8832:	84 cb                	test   %cl,%bl
64ac8834:	0f 84 06 02 00 00    	je     64ac8a40 <_lz_decompress+0x500>
64ac883a:	8b 5c 24 2c          	mov    0x2c(%esp),%ebx
64ac883e:	09 fb                	or     %edi,%ebx
64ac8840:	83 e3 03             	and    $0x3,%ebx
64ac8843:	0f 85 f7 01 00 00    	jne    64ac8a40 <_lz_decompress+0x500>
64ac8849:	83 e8 15             	sub    $0x15,%eax
64ac884c:	31 f6                	xor    %esi,%esi
64ac884e:	89 f9                	mov    %edi,%ecx
64ac8850:	c1 e8 02             	shr    $0x2,%eax
64ac8853:	8d 58 01             	lea    0x1(%eax),%ebx
64ac8856:	8d 04 9d 00 00 00 00 	lea    0x0(,%ebx,4),%eax
64ac885d:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac8861:	8b 44 24 2c          	mov    0x2c(%esp),%eax
64ac8865:	8b 7c b5 01          	mov    0x1(%ebp,%esi,4),%edi
64ac8869:	89 3c b0             	mov    %edi,(%eax,%esi,4)
64ac886c:	83 c6 01             	add    $0x1,%esi
64ac886f:	39 f3                	cmp    %esi,%ebx
64ac8871:	77 f2                	ja     64ac8865 <_lz_decompress+0x325>
64ac8873:	8b 44 24 04          	mov    0x4(%esp),%eax
64ac8877:	8b 5c 24 2c          	mov    0x2c(%esp),%ebx
64ac887b:	89 d7                	mov    %edx,%edi
64ac887d:	89 0c 24             	mov    %ecx,(%esp)
64ac8880:	01 c3                	add    %eax,%ebx
64ac8882:	29 c7                	sub    %eax,%edi
64ac8884:	39 d0                	cmp    %edx,%eax
64ac8886:	8d 34 01             	lea    (%ecx,%eax,1),%esi
64ac8889:	74 1d                	je     64ac88a8 <_lz_decompress+0x368>
64ac888b:	0f b6 06             	movzbl (%esi),%eax
64ac888e:	83 ff 01             	cmp    $0x1,%edi
64ac8891:	88 03                	mov    %al,(%ebx)
64ac8893:	74 13                	je     64ac88a8 <_lz_decompress+0x368>
64ac8895:	0f b6 46 01          	movzbl 0x1(%esi),%eax
64ac8899:	83 ff 02             	cmp    $0x2,%edi
64ac889c:	88 43 01             	mov    %al,0x1(%ebx)
64ac889f:	74 07                	je     64ac88a8 <_lz_decompress+0x368>
64ac88a1:	0f b6 46 02          	movzbl 0x2(%esi),%eax
64ac88a5:	88 43 02             	mov    %al,0x2(%ebx)
64ac88a8:	8b 74 24 2c          	mov    0x2c(%esp),%esi
64ac88ac:	01 d6                	add    %edx,%esi
64ac88ae:	03 14 24             	add    (%esp),%edx
64ac88b1:	0f b6 02             	movzbl (%edx),%eax
64ac88b4:	83 f8 0f             	cmp    $0xf,%eax
64ac88b7:	0f 87 3f ff ff ff    	ja     64ac87fc <_lz_decompress+0x2bc>
64ac88bd:	c1 e8 02             	shr    $0x2,%eax
64ac88c0:	bb ff f7 ff ff       	mov    $0xfffff7ff,%ebx
64ac88c5:	8d 7a 02             	lea    0x2(%edx),%edi
64ac88c8:	29 c3                	sub    %eax,%ebx
64ac88ca:	0f b6 42 01          	movzbl 0x1(%edx),%eax
64ac88ce:	8d 56 03             	lea    0x3(%esi),%edx
64ac88d1:	89 3c 24             	mov    %edi,(%esp)
64ac88d4:	c1 e0 02             	shl    $0x2,%eax
64ac88d7:	29 c3                	sub    %eax,%ebx
64ac88d9:	01 f3                	add    %esi,%ebx
64ac88db:	0f b6 03             	movzbl (%ebx),%eax
64ac88de:	88 06                	mov    %al,(%esi)
64ac88e0:	0f b6 43 01          	movzbl 0x1(%ebx),%eax
64ac88e4:	88 46 01             	mov    %al,0x1(%esi)
64ac88e7:	0f b6 43 02          	movzbl 0x2(%ebx),%eax
64ac88eb:	88 46 02             	mov    %al,0x2(%esi)
64ac88ee:	89 f8                	mov    %edi,%eax
64ac88f0:	0f b6 58 fe          	movzbl -0x2(%eax),%ebx
64ac88f4:	83 e3 03             	and    $0x3,%ebx
64ac88f7:	0f 85 13 fe ff ff    	jne    64ac8710 <_lz_decompress+0x1d0>
64ac88fd:	0f b6 00             	movzbl (%eax),%eax
64ac8900:	89 d6                	mov    %edx,%esi
64ac8902:	8b 1c 24             	mov    (%esp),%ebx
64ac8905:	e9 1f fe ff ff       	jmp    64ac8729 <_lz_decompress+0x1e9>
64ac890a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac8910:	0f b6 4b 01          	movzbl 0x1(%ebx),%ecx
64ac8914:	84 c9                	test   %cl,%cl
64ac8916:	75 17                	jne    64ac892f <_lz_decompress+0x3ef>
64ac8918:	90                   	nop
64ac8919:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac8920:	83 c2 01             	add    $0x1,%edx
64ac8923:	0f b6 0a             	movzbl (%edx),%ecx
64ac8926:	05 ff 00 00 00       	add    $0xff,%eax
64ac892b:	84 c9                	test   %cl,%cl
64ac892d:	74 f1                	je     64ac8920 <_lz_decompress+0x3e0>
64ac892f:	83 c2 01             	add    $0x1,%edx
64ac8932:	8d 44 08 0f          	lea    0xf(%eax,%ecx,1),%eax
64ac8936:	e9 02 fe ff ff       	jmp    64ac873d <_lz_decompress+0x1fd>
64ac893b:	90                   	nop
64ac893c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac8940:	83 f8 1f             	cmp    $0x1f,%eax
64ac8943:	76 7b                	jbe    64ac89c0 <_lz_decompress+0x480>
64ac8945:	83 e0 1f             	and    $0x1f,%eax
64ac8948:	74 2e                	je     64ac8978 <_lz_decompress+0x438>
64ac894a:	0f b6 0a             	movzbl (%edx),%ecx
64ac894d:	0f b6 5a 01          	movzbl 0x1(%edx),%ebx
64ac8951:	83 c2 02             	add    $0x2,%edx
64ac8954:	89 14 24             	mov    %edx,(%esp)
64ac8957:	c0 e9 02             	shr    $0x2,%cl
64ac895a:	c1 e3 06             	shl    $0x6,%ebx
64ac895d:	0f b6 c9             	movzbl %cl,%ecx
64ac8960:	01 d9                	add    %ebx,%ecx
64ac8962:	f7 d1                	not    %ecx
64ac8964:	8d 3c 0e             	lea    (%esi,%ecx,1),%edi
64ac8967:	e9 d4 fc ff ff       	jmp    64ac8640 <_lz_decompress+0x100>
64ac896c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac8970:	05 ff 00 00 00       	add    $0xff,%eax
64ac8975:	83 c2 01             	add    $0x1,%edx
64ac8978:	0f b6 0a             	movzbl (%edx),%ecx
64ac897b:	84 c9                	test   %cl,%cl
64ac897d:	74 f1                	je     64ac8970 <_lz_decompress+0x430>
64ac897f:	83 c2 01             	add    $0x1,%edx
64ac8982:	8d 44 08 1f          	lea    0x1f(%eax,%ecx,1),%eax
64ac8986:	eb c2                	jmp    64ac894a <_lz_decompress+0x40a>
64ac8988:	90                   	nop
64ac8989:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac8990:	8b 0c 24             	mov    (%esp),%ecx
64ac8993:	89 d6                	mov    %edx,%esi
64ac8995:	89 14 24             	mov    %edx,(%esp)
64ac8998:	8d 3c 19             	lea    (%ecx,%ebx,1),%edi
64ac899b:	89 c8                	mov    %ecx,%eax
64ac899d:	8d 76 00             	lea    0x0(%esi),%esi
64ac89a0:	83 c0 01             	add    $0x1,%eax
64ac89a3:	0f b6 50 ff          	movzbl -0x1(%eax),%edx
64ac89a7:	83 c6 01             	add    $0x1,%esi
64ac89aa:	39 c7                	cmp    %eax,%edi
64ac89ac:	88 56 ff             	mov    %dl,-0x1(%esi)
64ac89af:	75 ef                	jne    64ac89a0 <_lz_decompress+0x460>
64ac89b1:	8b 14 24             	mov    (%esp),%edx
64ac89b4:	89 0c 24             	mov    %ecx,(%esp)
64ac89b7:	e9 4b fc ff ff       	jmp    64ac8607 <_lz_decompress+0xc7>
64ac89bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac89c0:	83 f8 0f             	cmp    $0xf,%eax
64ac89c3:	0f 86 a7 00 00 00    	jbe    64ac8a70 <_lz_decompress+0x530>
64ac89c9:	89 c7                	mov    %eax,%edi
64ac89cb:	c1 e7 0b             	shl    $0xb,%edi
64ac89ce:	81 e7 00 40 00 00    	and    $0x4000,%edi
64ac89d4:	83 e0 07             	and    $0x7,%eax
64ac89d7:	0f 84 cb 00 00 00    	je     64ac8aa8 <_lz_decompress+0x568>
64ac89dd:	0f b6 0a             	movzbl (%edx),%ecx
64ac89e0:	0f b6 5a 01          	movzbl 0x1(%edx),%ebx
64ac89e4:	83 c2 02             	add    $0x2,%edx
64ac89e7:	89 14 24             	mov    %edx,(%esp)
64ac89ea:	c0 e9 02             	shr    $0x2,%cl
64ac89ed:	c1 e3 06             	shl    $0x6,%ebx
64ac89f0:	0f b6 c9             	movzbl %cl,%ecx
64ac89f3:	01 d9                	add    %ebx,%ecx
64ac89f5:	01 f9                	add    %edi,%ecx
64ac89f7:	89 f7                	mov    %esi,%edi
64ac89f9:	29 cf                	sub    %ecx,%edi
64ac89fb:	39 fe                	cmp    %edi,%esi
64ac89fd:	0f 84 eb 00 00 00    	je     64ac8aee <_lz_decompress+0x5ae>
64ac8a03:	81 ef 00 40 00 00    	sub    $0x4000,%edi
64ac8a09:	e9 32 fc ff ff       	jmp    64ac8640 <_lz_decompress+0x100>
64ac8a0e:	66 90                	xchg   %ax,%ax
64ac8a10:	8b 1c 24             	mov    (%esp),%ebx
64ac8a13:	8d 14 01             	lea    (%ecx,%eax,1),%edx
64ac8a16:	89 c7                	mov    %eax,%edi
64ac8a18:	89 de                	mov    %ebx,%esi
64ac8a1a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac8a20:	83 c1 01             	add    $0x1,%ecx
64ac8a23:	0f b6 41 ff          	movzbl -0x1(%ecx),%eax
64ac8a27:	83 c6 01             	add    $0x1,%esi
64ac8a2a:	39 ca                	cmp    %ecx,%edx
64ac8a2c:	88 46 ff             	mov    %al,-0x1(%esi)
64ac8a2f:	75 ef                	jne    64ac8a20 <_lz_decompress+0x4e0>
64ac8a31:	89 f8                	mov    %edi,%eax
64ac8a33:	89 1c 24             	mov    %ebx,(%esp)
64ac8a36:	e9 b0 fd ff ff       	jmp    64ac87eb <_lz_decompress+0x2ab>
64ac8a3b:	90                   	nop
64ac8a3c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac8a40:	8b 0c 24             	mov    (%esp),%ecx
64ac8a43:	8b 74 24 2c          	mov    0x2c(%esp),%esi
64ac8a47:	31 db                	xor    %ebx,%ebx
64ac8a49:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac8a50:	0f b6 44 1d 01       	movzbl 0x1(%ebp,%ebx,1),%eax
64ac8a55:	88 04 1e             	mov    %al,(%esi,%ebx,1)
64ac8a58:	83 c3 01             	add    $0x1,%ebx
64ac8a5b:	39 da                	cmp    %ebx,%edx
64ac8a5d:	75 f1                	jne    64ac8a50 <_lz_decompress+0x510>
64ac8a5f:	89 0c 24             	mov    %ecx,(%esp)
64ac8a62:	e9 41 fe ff ff       	jmp    64ac88a8 <_lz_decompress+0x368>
64ac8a67:	89 f6                	mov    %esi,%esi
64ac8a69:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac8a70:	8d 7a 01             	lea    0x1(%edx),%edi
64ac8a73:	0f b6 12             	movzbl (%edx),%edx
64ac8a76:	c1 e8 02             	shr    $0x2,%eax
64ac8a79:	f7 d0                	not    %eax
64ac8a7b:	89 3c 24             	mov    %edi,(%esp)
64ac8a7e:	c1 e2 02             	shl    $0x2,%edx
64ac8a81:	29 d0                	sub    %edx,%eax
64ac8a83:	01 f0                	add    %esi,%eax
64ac8a85:	0f b6 10             	movzbl (%eax),%edx
64ac8a88:	88 16                	mov    %dl,(%esi)
64ac8a8a:	0f b6 40 01          	movzbl 0x1(%eax),%eax
64ac8a8e:	8d 56 02             	lea    0x2(%esi),%edx
64ac8a91:	88 46 01             	mov    %al,0x1(%esi)
64ac8a94:	89 f8                	mov    %edi,%eax
64ac8a96:	e9 66 fc ff ff       	jmp    64ac8701 <_lz_decompress+0x1c1>
64ac8a9b:	90                   	nop
64ac8a9c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac8aa0:	05 ff 00 00 00       	add    $0xff,%eax
64ac8aa5:	83 c2 01             	add    $0x1,%edx
64ac8aa8:	0f b6 0a             	movzbl (%edx),%ecx
64ac8aab:	84 c9                	test   %cl,%cl
64ac8aad:	74 f1                	je     64ac8aa0 <_lz_decompress+0x560>
64ac8aaf:	83 c2 01             	add    $0x1,%edx
64ac8ab2:	8d 44 08 07          	lea    0x7(%eax,%ecx,1),%eax
64ac8ab6:	e9 22 ff ff ff       	jmp    64ac89dd <_lz_decompress+0x49d>
64ac8abb:	90                   	nop
64ac8abc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac8ac0:	8b 5c 24 04          	mov    0x4(%esp),%ebx
64ac8ac4:	8b 0c 24             	mov    (%esp),%ecx
64ac8ac7:	89 d6                	mov    %edx,%esi
64ac8ac9:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac8acd:	89 df                	mov    %ebx,%edi
64ac8acf:	01 c7                	add    %eax,%edi
64ac8ad1:	83 c3 01             	add    $0x1,%ebx
64ac8ad4:	0f b6 43 ff          	movzbl -0x1(%ebx),%eax
64ac8ad8:	83 c6 01             	add    $0x1,%esi
64ac8adb:	39 fb                	cmp    %edi,%ebx
64ac8add:	88 46 ff             	mov    %al,-0x1(%esi)
64ac8ae0:	75 ef                	jne    64ac8ad1 <_lz_decompress+0x591>
64ac8ae2:	89 0c 24             	mov    %ecx,(%esp)
64ac8ae5:	8b 44 24 04          	mov    0x4(%esp),%eax
64ac8ae9:	e9 0e fc ff ff       	jmp    64ac86fc <_lz_decompress+0x1bc>
64ac8aee:	2b 74 24 2c          	sub    0x2c(%esp),%esi
64ac8af2:	8b 7c 24 30          	mov    0x30(%esp),%edi
64ac8af6:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac8afa:	89 37                	mov    %esi,(%edi)
64ac8afc:	8b 3c 24             	mov    (%esp),%edi
64ac8aff:	01 e8                	add    %ebp,%eax
64ac8b01:	39 f8                	cmp    %edi,%eax
64ac8b03:	74 12                	je     64ac8b17 <_lz_decompress+0x5d7>
64ac8b05:	39 c7                	cmp    %eax,%edi
64ac8b07:	19 c0                	sbb    %eax,%eax
64ac8b09:	83 e0 fc             	and    $0xfffffffc,%eax
64ac8b0c:	83 e8 04             	sub    $0x4,%eax
64ac8b0f:	83 c4 10             	add    $0x10,%esp
64ac8b12:	5b                   	pop    %ebx
64ac8b13:	5e                   	pop    %esi
64ac8b14:	5f                   	pop    %edi
64ac8b15:	5d                   	pop    %ebp
64ac8b16:	c3                   	ret
64ac8b17:	31 c0                	xor    %eax,%eax
64ac8b19:	eb f4                	jmp    64ac8b0f <_lz_decompress+0x5cf>
64ac8b1b:	90                   	nop
64ac8b1c:	90                   	nop
64ac8b1d:	90                   	nop
64ac8b1e:	90                   	nop
64ac8b1f:	90                   	nop

64ac8b20 <_decode_license>:
64ac8b20:	55                   	push   %ebp
64ac8b21:	57                   	push   %edi
64ac8b22:	56                   	push   %esi
64ac8b23:	53                   	push   %ebx
64ac8b24:	83 ec 2c             	sub    $0x2c,%esp
64ac8b27:	8b 5c 24 44          	mov    0x44(%esp),%ebx
64ac8b2b:	8b 74 24 40          	mov    0x40(%esp),%esi
64ac8b2f:	c7 44 24 1c 00 00 00 	movl   $0x0,0x1c(%esp)
64ac8b36:	00 
64ac8b37:	c7 83 28 07 00 00 00 	movl   $0x0,0x728(%ebx)
64ac8b3e:	00 00 00 
64ac8b41:	89 34 24             	mov    %esi,(%esp)
64ac8b44:	e8 47 c5 ff ff       	call   64ac5090 <__decode_char>
64ac8b49:	3c ff                	cmp    $0xff,%al
64ac8b4b:	74 53                	je     64ac8ba0 <_decode_license+0x80>
64ac8b4d:	8b 2d 04 32 ad 64    	mov    0x64ad3204,%ebp
64ac8b53:	85 ed                	test   %ebp,%ebp
64ac8b55:	75 49                	jne    64ac8ba0 <_decode_license+0x80>
64ac8b57:	3c 0b                	cmp    $0xb,%al
64ac8b59:	77 e6                	ja     64ac8b41 <_decode_license+0x21>
64ac8b5b:	0f b6 c0             	movzbl %al,%eax
64ac8b5e:	ff 24 85 e0 05 ad 64 	jmp    *0x64ad05e0(,%eax,4)
64ac8b65:	8b bb 7c 05 00 00    	mov    0x57c(%ebx),%edi
64ac8b6b:	89 34 24             	mov    %esi,(%esp)
64ac8b6e:	83 c5 01             	add    $0x1,%ebp
64ac8b71:	e8 1a c5 ff ff       	call   64ac5090 <__decode_char>
64ac8b76:	8d 14 7f             	lea    (%edi,%edi,2),%edx
64ac8b79:	8d 14 53             	lea    (%ebx,%edx,2),%edx
64ac8b7c:	88 84 15 23 03 00 00 	mov    %al,0x323(%ebp,%edx,1)
64ac8b83:	83 fd 06             	cmp    $0x6,%ebp
64ac8b86:	75 dd                	jne    64ac8b65 <_decode_license+0x45>
64ac8b88:	83 83 7c 05 00 00 01 	addl   $0x1,0x57c(%ebx)
64ac8b8f:	89 34 24             	mov    %esi,(%esp)
64ac8b92:	e8 f9 c4 ff ff       	call   64ac5090 <__decode_char>
64ac8b97:	3c ff                	cmp    $0xff,%al
64ac8b99:	75 b2                	jne    64ac8b4d <_decode_license+0x2d>
64ac8b9b:	90                   	nop
64ac8b9c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac8ba0:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
64ac8ba6:	85 c0                	test   %eax,%eax
64ac8ba8:	74 3c                	je     64ac8be6 <_decode_license+0xc6>
64ac8baa:	c1 e0 02             	shl    $0x2,%eax
64ac8bad:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac8bb1:	8b 83 20 07 00 00    	mov    0x720(%ebx),%eax
64ac8bb7:	89 04 24             	mov    %eax,(%esp)
64ac8bba:	e8 91 26 00 00       	call   64acb250 <_ruby_xrealloc>
64ac8bbf:	89 83 20 07 00 00    	mov    %eax,0x720(%ebx)
64ac8bc5:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
64ac8bcb:	c1 e0 02             	shl    $0x2,%eax
64ac8bce:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac8bd2:	8b 83 24 07 00 00    	mov    0x724(%ebx),%eax
64ac8bd8:	89 04 24             	mov    %eax,(%esp)
64ac8bdb:	e8 70 26 00 00       	call   64acb250 <_ruby_xrealloc>
64ac8be0:	89 83 24 07 00 00    	mov    %eax,0x724(%ebx)
64ac8be6:	83 c4 2c             	add    $0x2c,%esp
64ac8be9:	5b                   	pop    %ebx
64ac8bea:	5e                   	pop    %esi
64ac8beb:	5f                   	pop    %edi
64ac8bec:	5d                   	pop    %ebp
64ac8bed:	c3                   	ret
64ac8bee:	66 90                	xchg   %ax,%ax
64ac8bf0:	8b ab 10 07 00 00    	mov    0x710(%ebx),%ebp
64ac8bf6:	89 34 24             	mov    %esi,(%esp)
64ac8bf9:	e8 02 c7 ff ff       	call   64ac5300 <__decode_str_noalloc>
64ac8bfe:	89 84 ab 80 05 00 00 	mov    %eax,0x580(%ebx,%ebp,4)
64ac8c05:	83 83 10 07 00 00 01 	addl   $0x1,0x710(%ebx)
64ac8c0c:	e9 30 ff ff ff       	jmp    64ac8b41 <_decode_license+0x21>
64ac8c11:	8b ab 20 03 00 00    	mov    0x320(%ebx),%ebp
64ac8c17:	89 34 24             	mov    %esi,(%esp)
64ac8c1a:	e8 c1 c4 ff ff       	call   64ac50e0 <__decode_long>
64ac8c1f:	89 04 eb             	mov    %eax,(%ebx,%ebp,8)
64ac8c22:	8b ab 20 03 00 00    	mov    0x320(%ebx),%ebp
64ac8c28:	89 34 24             	mov    %esi,(%esp)
64ac8c2b:	e8 b0 c4 ff ff       	call   64ac50e0 <__decode_long>
64ac8c30:	89 44 eb 04          	mov    %eax,0x4(%ebx,%ebp,8)
64ac8c34:	83 83 20 03 00 00 01 	addl   $0x1,0x320(%ebx)
64ac8c3b:	e9 01 ff ff ff       	jmp    64ac8b41 <_decode_license+0x21>
64ac8c40:	8b ab c8 08 00 00    	mov    0x8c8(%ebx),%ebp
64ac8c46:	89 34 24             	mov    %esi,(%esp)
64ac8c49:	e8 b2 c6 ff ff       	call   64ac5300 <__decode_str_noalloc>
64ac8c4e:	89 84 ab 38 07 00 00 	mov    %eax,0x738(%ebx,%ebp,4)
64ac8c55:	83 83 c8 08 00 00 01 	addl   $0x1,0x8c8(%ebx)
64ac8c5c:	e9 e0 fe ff ff       	jmp    64ac8b41 <_decode_license+0x21>
64ac8c61:	89 34 24             	mov    %esi,(%esp)
64ac8c64:	e8 77 c4 ff ff       	call   64ac50e0 <__decode_long>
64ac8c69:	89 83 30 07 00 00    	mov    %eax,0x730(%ebx)
64ac8c6f:	89 34 24             	mov    %esi,(%esp)
64ac8c72:	e8 69 c4 ff ff       	call   64ac50e0 <__decode_long>
64ac8c77:	89 83 34 07 00 00    	mov    %eax,0x734(%ebx)
64ac8c7d:	e9 bf fe ff ff       	jmp    64ac8b41 <_decode_license+0x21>
64ac8c82:	89 34 24             	mov    %esi,(%esp)
64ac8c85:	e8 76 c6 ff ff       	call   64ac5300 <__decode_str_noalloc>
64ac8c8a:	89 83 2c 07 00 00    	mov    %eax,0x72c(%ebx)
64ac8c90:	e9 ac fe ff ff       	jmp    64ac8b41 <_decode_license+0x21>
64ac8c95:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64ac8c99:	85 c0                	test   %eax,%eax
64ac8c9b:	0f 84 92 00 00 00    	je     64ac8d33 <_decode_license+0x213>
64ac8ca1:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
64ac8ca7:	3b 44 24 1c          	cmp    0x1c(%esp),%eax
64ac8cab:	0f 84 b9 00 00 00    	je     64ac8d6a <_decode_license+0x24a>
64ac8cb1:	8b 93 20 07 00 00    	mov    0x720(%ebx),%edx
64ac8cb7:	89 34 24             	mov    %esi,(%esp)
64ac8cba:	8d 2c 82             	lea    (%edx,%eax,4),%ebp
64ac8cbd:	e8 3e c6 ff ff       	call   64ac5300 <__decode_str_noalloc>
64ac8cc2:	8b 93 28 07 00 00    	mov    0x728(%ebx),%edx
64ac8cc8:	89 45 00             	mov    %eax,0x0(%ebp)
64ac8ccb:	8b 83 24 07 00 00    	mov    0x724(%ebx),%eax
64ac8cd1:	89 34 24             	mov    %esi,(%esp)
64ac8cd4:	8d 2c 90             	lea    (%eax,%edx,4),%ebp
64ac8cd7:	e8 24 c6 ff ff       	call   64ac5300 <__decode_str_noalloc>
64ac8cdc:	89 45 00             	mov    %eax,0x0(%ebp)
64ac8cdf:	83 83 28 07 00 00 01 	addl   $0x1,0x728(%ebx)
64ac8ce6:	e9 56 fe ff ff       	jmp    64ac8b41 <_decode_license+0x21>
64ac8ceb:	90                   	nop
64ac8cec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac8cf0:	89 34 24             	mov    %esi,(%esp)
64ac8cf3:	e8 08 c6 ff ff       	call   64ac5300 <__decode_str_noalloc>
64ac8cf8:	89 83 1c 07 00 00    	mov    %eax,0x71c(%ebx)
64ac8cfe:	e9 3e fe ff ff       	jmp    64ac8b41 <_decode_license+0x21>
64ac8d03:	89 34 24             	mov    %esi,(%esp)
64ac8d06:	e8 d5 c3 ff ff       	call   64ac50e0 <__decode_long>
64ac8d0b:	89 83 18 07 00 00    	mov    %eax,0x718(%ebx)
64ac8d11:	e9 2b fe ff ff       	jmp    64ac8b41 <_decode_license+0x21>
64ac8d16:	8d 76 00             	lea    0x0(%esi),%esi
64ac8d19:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac8d20:	89 34 24             	mov    %esi,(%esp)
64ac8d23:	e8 b8 c3 ff ff       	call   64ac50e0 <__decode_long>
64ac8d28:	89 83 14 07 00 00    	mov    %eax,0x714(%ebx)
64ac8d2e:	e9 0e fe ff ff       	jmp    64ac8b41 <_decode_license+0x21>
64ac8d33:	c7 04 24 28 00 00 00 	movl   $0x28,(%esp)
64ac8d3a:	e8 21 25 00 00       	call   64acb260 <_ruby_xmalloc>
64ac8d3f:	89 83 20 07 00 00    	mov    %eax,0x720(%ebx)
64ac8d45:	c7 04 24 28 00 00 00 	movl   $0x28,(%esp)
64ac8d4c:	e8 0f 25 00 00       	call   64acb260 <_ruby_xmalloc>
64ac8d51:	c7 44 24 1c 0a 00 00 	movl   $0xa,0x1c(%esp)
64ac8d58:	00 
64ac8d59:	89 83 24 07 00 00    	mov    %eax,0x724(%ebx)
64ac8d5f:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
64ac8d65:	e9 47 ff ff ff       	jmp    64ac8cb1 <_decode_license+0x191>
64ac8d6a:	83 44 24 1c 0a       	addl   $0xa,0x1c(%esp)
64ac8d6f:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64ac8d73:	8d 2c 85 00 00 00 00 	lea    0x0(,%eax,4),%ebp
64ac8d7a:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac8d7e:	8b 83 20 07 00 00    	mov    0x720(%ebx),%eax
64ac8d84:	89 04 24             	mov    %eax,(%esp)
64ac8d87:	e8 c4 24 00 00       	call   64acb250 <_ruby_xrealloc>
64ac8d8c:	89 83 20 07 00 00    	mov    %eax,0x720(%ebx)
64ac8d92:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac8d96:	8b 83 24 07 00 00    	mov    0x724(%ebx),%eax
64ac8d9c:	89 04 24             	mov    %eax,(%esp)
64ac8d9f:	e8 ac 24 00 00       	call   64acb250 <_ruby_xrealloc>
64ac8da4:	89 83 24 07 00 00    	mov    %eax,0x724(%ebx)
64ac8daa:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
64ac8db0:	e9 fc fe ff ff       	jmp    64ac8cb1 <_decode_license+0x191>
64ac8db5:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac8db9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac8dc0 <_free_license>:
64ac8dc0:	53                   	push   %ebx
64ac8dc1:	83 ec 18             	sub    $0x18,%esp
64ac8dc4:	8b 5c 24 20          	mov    0x20(%esp),%ebx
64ac8dc8:	85 db                	test   %ebx,%ebx
64ac8dca:	74 44                	je     64ac8e10 <_free_license+0x50>
64ac8dcc:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
64ac8dd2:	85 c0                	test   %eax,%eax
64ac8dd4:	75 0d                	jne    64ac8de3 <_free_license+0x23>
64ac8dd6:	89 5c 24 20          	mov    %ebx,0x20(%esp)
64ac8dda:	83 c4 18             	add    $0x18,%esp
64ac8ddd:	5b                   	pop    %ebx
64ac8dde:	e9 85 24 00 00       	jmp    64acb268 <_ruby_xfree>
64ac8de3:	8b 83 20 07 00 00    	mov    0x720(%ebx),%eax
64ac8de9:	89 04 24             	mov    %eax,(%esp)
64ac8dec:	e8 77 24 00 00       	call   64acb268 <_ruby_xfree>
64ac8df1:	8b 83 24 07 00 00    	mov    0x724(%ebx),%eax
64ac8df7:	89 04 24             	mov    %eax,(%esp)
64ac8dfa:	e8 69 24 00 00       	call   64acb268 <_ruby_xfree>
64ac8dff:	89 5c 24 20          	mov    %ebx,0x20(%esp)
64ac8e03:	83 c4 18             	add    $0x18,%esp
64ac8e06:	5b                   	pop    %ebx
64ac8e07:	e9 5c 24 00 00       	jmp    64acb268 <_ruby_xfree>
64ac8e0c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac8e10:	83 c4 18             	add    $0x18,%esp
64ac8e13:	5b                   	pop    %ebx
64ac8e14:	c3                   	ret
64ac8e15:	90                   	nop
64ac8e16:	90                   	nop
64ac8e17:	90                   	nop
64ac8e18:	90                   	nop
64ac8e19:	90                   	nop
64ac8e1a:	90                   	nop
64ac8e1b:	90                   	nop
64ac8e1c:	90                   	nop
64ac8e1d:	90                   	nop
64ac8e1e:	90                   	nop
64ac8e1f:	90                   	nop

64ac8e20 <_get_utc_time>:
64ac8e20:	56                   	push   %esi
64ac8e21:	53                   	push   %ebx
64ac8e22:	81 ec c4 01 00 00    	sub    $0x1c4,%esp
64ac8e28:	8d 44 24 30          	lea    0x30(%esp),%eax
64ac8e2c:	c7 04 24 01 01 00 00 	movl   $0x101,(%esp)
64ac8e33:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac8e37:	ff 15 e4 53 ad 64    	call   *0x64ad53e4
64ac8e3d:	83 ec 08             	sub    $0x8,%esp
64ac8e40:	85 c0                	test   %eax,%eax
64ac8e42:	74 0c                	je     64ac8e50 <_get_utc_time+0x30>
64ac8e44:	31 c0                	xor    %eax,%eax
64ac8e46:	81 c4 c4 01 00 00    	add    $0x1c4,%esp
64ac8e4c:	5b                   	pop    %ebx
64ac8e4d:	5e                   	pop    %esi
64ac8e4e:	c3                   	ret
64ac8e4f:	90                   	nop
64ac8e50:	8b 84 24 d0 01 00 00 	mov    0x1d0(%esp),%eax
64ac8e57:	89 04 24             	mov    %eax,(%esp)
64ac8e5a:	ff 15 f4 53 ad 64    	call   *0x64ad53f4
64ac8e60:	83 ec 04             	sub    $0x4,%esp
64ac8e63:	85 c0                	test   %eax,%eax
64ac8e65:	89 c6                	mov    %eax,%esi
64ac8e67:	74 db                	je     64ac8e44 <_get_utc_time+0x24>
64ac8e69:	c7 44 24 08 06 00 00 	movl   $0x6,0x8(%esp)
64ac8e70:	00 
64ac8e71:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
64ac8e78:	00 
64ac8e79:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
64ac8e80:	ff 15 14 54 ad 64    	call   *0x64ad5414
64ac8e86:	83 ec 0c             	sub    $0xc,%esp
64ac8e89:	85 c0                	test   %eax,%eax
64ac8e8b:	89 c3                	mov    %eax,%ebx
64ac8e8d:	78 b5                	js     64ac8e44 <_get_utc_time+0x24>
64ac8e8f:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
64ac8e96:	00 
64ac8e97:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%esp)
64ac8e9e:	00 
64ac8e9f:	b9 02 00 00 00       	mov    $0x2,%ecx
64ac8ea4:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
64ac8eab:	00 
64ac8eac:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%esp)
64ac8eb3:	00 
64ac8eb4:	8d 44 24 20          	lea    0x20(%esp),%eax
64ac8eb8:	8b 56 0c             	mov    0xc(%esi),%edx
64ac8ebb:	66 89 4c 24 20       	mov    %cx,0x20(%esp)
64ac8ec0:	be 00 25 00 00       	mov    $0x2500,%esi
64ac8ec5:	8b 12                	mov    (%edx),%edx
64ac8ec7:	8b 12                	mov    (%edx),%edx
64ac8ec9:	66 89 74 24 22       	mov    %si,0x22(%esp)
64ac8ece:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
64ac8ed5:	00 
64ac8ed6:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac8eda:	89 1c 24             	mov    %ebx,(%esp)
64ac8edd:	89 54 24 24          	mov    %edx,0x24(%esp)
64ac8ee1:	ff 15 f0 53 ad 64    	call   *0x64ad53f0
64ac8ee7:	83 ec 0c             	sub    $0xc,%esp
64ac8eea:	85 c0                	test   %eax,%eax
64ac8eec:	78 74                	js     64ac8f62 <_get_utc_time+0x142>
64ac8eee:	8d 44 24 18          	lea    0x18(%esp),%eax
64ac8ef2:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64ac8ef9:	00 
64ac8efa:	c7 44 24 08 04 00 00 	movl   $0x4,0x8(%esp)
64ac8f01:	00 
64ac8f02:	89 1c 24             	mov    %ebx,(%esp)
64ac8f05:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac8f09:	ff 15 08 54 ad 64    	call   *0x64ad5408
64ac8f0f:	83 ec 10             	sub    $0x10,%esp
64ac8f12:	89 c6                	mov    %eax,%esi
64ac8f14:	8d 44 24 1c          	lea    0x1c(%esp),%eax
64ac8f18:	89 04 24             	mov    %eax,(%esp)
64ac8f1b:	e8 a8 34 00 00       	call   64acc3c8 <__time32>
64ac8f20:	89 1c 24             	mov    %ebx,(%esp)
64ac8f23:	ff 15 ec 53 ad 64    	call   *0x64ad53ec
64ac8f29:	83 ec 04             	sub    $0x4,%esp
64ac8f2c:	85 f6                	test   %esi,%esi
64ac8f2e:	0f 84 10 ff ff ff    	je     64ac8e44 <_get_utc_time+0x24>
64ac8f34:	8b 44 24 18          	mov    0x18(%esp),%eax
64ac8f38:	8b 94 24 d4 01 00 00 	mov    0x1d4(%esp),%edx
64ac8f3f:	0f c8                	bswap  %eax
64ac8f41:	05 80 81 55 7c       	add    $0x7c558180,%eax
64ac8f46:	85 d2                	test   %edx,%edx
64ac8f48:	0f 84 f8 fe ff ff    	je     64ac8e46 <_get_utc_time+0x26>
64ac8f4e:	89 c2                	mov    %eax,%edx
64ac8f50:	2b 54 24 1c          	sub    0x1c(%esp),%edx
64ac8f54:	8b 8c 24 d4 01 00 00 	mov    0x1d4(%esp),%ecx
64ac8f5b:	89 11                	mov    %edx,(%ecx)
64ac8f5d:	e9 e4 fe ff ff       	jmp    64ac8e46 <_get_utc_time+0x26>
64ac8f62:	89 1c 24             	mov    %ebx,(%esp)
64ac8f65:	ff 15 ec 53 ad 64    	call   *0x64ad53ec
64ac8f6b:	83 ec 04             	sub    $0x4,%esp
64ac8f6e:	e9 d1 fe ff ff       	jmp    64ac8e44 <_get_utc_time+0x24>
64ac8f73:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64ac8f79:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64ac8f80 <_get_ntp_time>:
64ac8f80:	55                   	push   %ebp
64ac8f81:	57                   	push   %edi
64ac8f82:	56                   	push   %esi
64ac8f83:	53                   	push   %ebx
64ac8f84:	81 ec fc 01 00 00    	sub    $0x1fc,%esp
64ac8f8a:	8d 44 24 60          	lea    0x60(%esp),%eax
64ac8f8e:	c7 04 24 01 01 00 00 	movl   $0x101,(%esp)
64ac8f95:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac8f99:	ff 15 e4 53 ad 64    	call   *0x64ad53e4
64ac8f9f:	83 ec 08             	sub    $0x8,%esp
64ac8fa2:	85 c0                	test   %eax,%eax
64ac8fa4:	74 0d                	je     64ac8fb3 <_get_ntp_time+0x33>
64ac8fa6:	31 c0                	xor    %eax,%eax
64ac8fa8:	81 c4 fc 01 00 00    	add    $0x1fc,%esp
64ac8fae:	5b                   	pop    %ebx
64ac8faf:	5e                   	pop    %esi
64ac8fb0:	5f                   	pop    %edi
64ac8fb1:	5d                   	pop    %ebp
64ac8fb2:	c3                   	ret
64ac8fb3:	89 c3                	mov    %eax,%ebx
64ac8fb5:	8b 84 24 10 02 00 00 	mov    0x210(%esp),%eax
64ac8fbc:	89 04 24             	mov    %eax,(%esp)
64ac8fbf:	ff 15 f4 53 ad 64    	call   *0x64ad53f4
64ac8fc5:	83 ec 04             	sub    $0x4,%esp
64ac8fc8:	85 c0                	test   %eax,%eax
64ac8fca:	89 c7                	mov    %eax,%edi
64ac8fcc:	74 d8                	je     64ac8fa6 <_get_ntp_time+0x26>
64ac8fce:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64ac8fd5:	00 
64ac8fd6:	c7 44 24 04 02 00 00 	movl   $0x2,0x4(%esp)
64ac8fdd:	00 
64ac8fde:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
64ac8fe5:	ff 15 14 54 ad 64    	call   *0x64ad5414
64ac8feb:	83 ec 0c             	sub    $0xc,%esp
64ac8fee:	85 c0                	test   %eax,%eax
64ac8ff0:	89 c6                	mov    %eax,%esi
64ac8ff2:	78 b2                	js     64ac8fa6 <_get_ntp_time+0x26>
64ac8ff4:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
64ac8ffb:	00 
64ac8ffc:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%esp)
64ac9003:	00 
64ac9004:	b9 02 00 00 00       	mov    $0x2,%ecx
64ac9009:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
64ac9010:	00 
64ac9011:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%esp)
64ac9018:	00 
64ac9019:	8d 44 24 20          	lea    0x20(%esp),%eax
64ac901d:	8b 57 0c             	mov    0xc(%edi),%edx
64ac9020:	66 89 4c 24 20       	mov    %cx,0x20(%esp)
64ac9025:	bf 00 7b 00 00       	mov    $0x7b00,%edi
64ac902a:	8b 12                	mov    (%edx),%edx
64ac902c:	8b 12                	mov    (%edx),%edx
64ac902e:	66 89 7c 24 22       	mov    %di,0x22(%esp)
64ac9033:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
64ac903a:	00 
64ac903b:	89 44 24 04          	mov    %eax,0x4(%esp)
64ac903f:	89 34 24             	mov    %esi,(%esp)
64ac9042:	89 54 24 24          	mov    %edx,0x24(%esp)
64ac9046:	ff 15 f0 53 ad 64    	call   *0x64ad53f0
64ac904c:	83 ec 0c             	sub    $0xc,%esp
64ac904f:	85 c0                	test   %eax,%eax
64ac9051:	0f 88 e9 00 00 00    	js     64ac9140 <_get_ntp_time+0x1c0>
64ac9057:	8d 6c 24 30          	lea    0x30(%esp),%ebp
64ac905b:	89 d8                	mov    %ebx,%eax
64ac905d:	b9 0c 00 00 00       	mov    $0xc,%ecx
64ac9062:	8d 5c 24 1c          	lea    0x1c(%esp),%ebx
64ac9066:	89 ef                	mov    %ebp,%edi
64ac9068:	f3 ab                	rep stos %eax,%es:(%edi)
64ac906a:	89 1c 24             	mov    %ebx,(%esp)
64ac906d:	e8 56 33 00 00       	call   64acc3c8 <__time32>
64ac9072:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64ac9076:	c6 44 24 30 1b       	movb   $0x1b,0x30(%esp)
64ac907b:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64ac9082:	00 
64ac9083:	c7 44 24 08 30 00 00 	movl   $0x30,0x8(%esp)
64ac908a:	00 
64ac908b:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac908f:	89 34 24             	mov    %esi,(%esp)
64ac9092:	0f c8                	bswap  %eax
64ac9094:	89 44 24 58          	mov    %eax,0x58(%esp)
64ac9098:	ff 15 10 54 ad 64    	call   *0x64ad5410
64ac909e:	83 ec 10             	sub    $0x10,%esp
64ac90a1:	83 f8 30             	cmp    $0x30,%eax
64ac90a4:	0f 85 fc fe ff ff    	jne    64ac8fa6 <_get_ntp_time+0x26>
64ac90aa:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64ac90b1:	00 
64ac90b2:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
64ac90b9:	00 
64ac90ba:	89 34 24             	mov    %esi,(%esp)
64ac90bd:	e8 9e 00 00 00       	call   64ac9160 <_socket_wait>
64ac90c2:	85 c0                	test   %eax,%eax
64ac90c4:	0f 8e dc fe ff ff    	jle    64ac8fa6 <_get_ntp_time+0x26>
64ac90ca:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64ac90d1:	00 
64ac90d2:	c7 44 24 08 30 00 00 	movl   $0x30,0x8(%esp)
64ac90d9:	00 
64ac90da:	89 6c 24 04          	mov    %ebp,0x4(%esp)
64ac90de:	89 34 24             	mov    %esi,(%esp)
64ac90e1:	ff 15 08 54 ad 64    	call   *0x64ad5408
64ac90e7:	83 ec 10             	sub    $0x10,%esp
64ac90ea:	89 c7                	mov    %eax,%edi
64ac90ec:	89 1c 24             	mov    %ebx,(%esp)
64ac90ef:	e8 d4 32 00 00       	call   64acc3c8 <__time32>
64ac90f4:	89 34 24             	mov    %esi,(%esp)
64ac90f7:	ff 15 ec 53 ad 64    	call   *0x64ad53ec
64ac90fd:	83 ec 04             	sub    $0x4,%esp
64ac9100:	83 ff 30             	cmp    $0x30,%edi
64ac9103:	0f 85 9d fe ff ff    	jne    64ac8fa6 <_get_ntp_time+0x26>
64ac9109:	8b 44 24 58          	mov    0x58(%esp),%eax
64ac910d:	8b 94 24 14 02 00 00 	mov    0x214(%esp),%edx
64ac9114:	0f c8                	bswap  %eax
64ac9116:	05 80 81 55 7c       	add    $0x7c558180,%eax
64ac911b:	85 d2                	test   %edx,%edx
64ac911d:	0f 84 85 fe ff ff    	je     64ac8fa8 <_get_ntp_time+0x28>
64ac9123:	89 c2                	mov    %eax,%edx
64ac9125:	2b 54 24 1c          	sub    0x1c(%esp),%edx
64ac9129:	8b 8c 24 14 02 00 00 	mov    0x214(%esp),%ecx
64ac9130:	89 11                	mov    %edx,(%ecx)
64ac9132:	e9 71 fe ff ff       	jmp    64ac8fa8 <_get_ntp_time+0x28>
64ac9137:	89 f6                	mov    %esi,%esi
64ac9139:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac9140:	89 34 24             	mov    %esi,(%esp)
64ac9143:	ff 15 ec 53 ad 64    	call   *0x64ad53ec
64ac9149:	83 ec 04             	sub    $0x4,%esp
64ac914c:	e9 55 fe ff ff       	jmp    64ac8fa6 <_get_ntp_time+0x26>
64ac9151:	90                   	nop
64ac9152:	90                   	nop
64ac9153:	90                   	nop
64ac9154:	90                   	nop
64ac9155:	90                   	nop
64ac9156:	90                   	nop
64ac9157:	90                   	nop
64ac9158:	90                   	nop
64ac9159:	90                   	nop
64ac915a:	90                   	nop
64ac915b:	90                   	nop
64ac915c:	90                   	nop
64ac915d:	90                   	nop
64ac915e:	90                   	nop
64ac915f:	90                   	nop

64ac9160 <_socket_wait>:
64ac9160:	53                   	push   %ebx
64ac9161:	81 ec 38 01 00 00    	sub    $0x138,%esp
64ac9167:	8b 84 24 48 01 00 00 	mov    0x148(%esp),%eax
64ac916e:	8b 94 24 40 01 00 00 	mov    0x140(%esp),%edx
64ac9175:	85 c0                	test   %eax,%eax
64ac9177:	75 67                	jne    64ac91e0 <_socket_wait+0x80>
64ac9179:	8d 4c 24 2c          	lea    0x2c(%esp),%ecx
64ac917d:	31 db                	xor    %ebx,%ebx
64ac917f:	83 bc 24 44 01 00 00 	cmpl   $0x1,0x144(%esp)
64ac9186:	01 
64ac9187:	89 54 24 30          	mov    %edx,0x30(%esp)
64ac918b:	89 5c 24 08          	mov    %ebx,0x8(%esp)
64ac918f:	c7 44 24 2c 01 00 00 	movl   $0x1,0x2c(%esp)
64ac9196:	00 
64ac9197:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
64ac919e:	00 
64ac919f:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64ac91a6:	00 
64ac91a7:	89 4c 24 04          	mov    %ecx,0x4(%esp)
64ac91ab:	19 c0                	sbb    %eax,%eax
64ac91ad:	83 c2 01             	add    $0x1,%edx
64ac91b0:	f7 d0                	not    %eax
64ac91b2:	89 14 24             	mov    %edx,(%esp)
64ac91b5:	25 2c 01 00 00       	and    $0x12c,%eax
64ac91ba:	89 44 24 24          	mov    %eax,0x24(%esp)
64ac91be:	8d 44 24 24          	lea    0x24(%esp),%eax
64ac91c2:	89 44 24 10          	mov    %eax,0x10(%esp)
64ac91c6:	ff 15 0c 54 ad 64    	call   *0x64ad540c
64ac91cc:	83 ec 14             	sub    $0x14,%esp
64ac91cf:	81 c4 38 01 00 00    	add    $0x138,%esp
64ac91d5:	5b                   	pop    %ebx
64ac91d6:	c3                   	ret
64ac91d7:	89 f6                	mov    %esi,%esi
64ac91d9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac91e0:	8d 5c 24 2c          	lea    0x2c(%esp),%ebx
64ac91e4:	31 c9                	xor    %ecx,%ecx
64ac91e6:	eb 97                	jmp    64ac917f <_socket_wait+0x1f>
64ac91e8:	90                   	nop
64ac91e9:	90                   	nop
64ac91ea:	90                   	nop
64ac91eb:	90                   	nop
64ac91ec:	90                   	nop
64ac91ed:	90                   	nop
64ac91ee:	90                   	nop
64ac91ef:	90                   	nop
64ac91f0:	55                   	push   %ebp
64ac91f1:	57                   	push   %edi
64ac91f2:	56                   	push   %esi
64ac91f3:	53                   	push   %ebx
64ac91f4:	83 ec 44             	sub    $0x44,%esp
64ac91f7:	0f b6 4a 02          	movzbl 0x2(%edx),%ecx
64ac91fb:	89 cb                	mov    %ecx,%ebx
64ac91fd:	0f b6 4a 01          	movzbl 0x1(%edx),%ecx
64ac9201:	c1 e3 10             	shl    $0x10,%ebx
64ac9204:	c1 e1 08             	shl    $0x8,%ecx
64ac9207:	09 d9                	or     %ebx,%ecx
64ac9209:	0f b6 1a             	movzbl (%edx),%ebx
64ac920c:	09 d9                	or     %ebx,%ecx
64ac920e:	0f b6 5a 03          	movzbl 0x3(%edx),%ebx
64ac9212:	c1 e3 18             	shl    $0x18,%ebx
64ac9215:	09 d9                	or     %ebx,%ecx
64ac9217:	89 cf                	mov    %ecx,%edi
64ac9219:	0f b6 4a 06          	movzbl 0x6(%edx),%ecx
64ac921d:	89 cb                	mov    %ecx,%ebx
64ac921f:	0f b6 4a 05          	movzbl 0x5(%edx),%ecx
64ac9223:	c1 e3 10             	shl    $0x10,%ebx
64ac9226:	c1 e1 08             	shl    $0x8,%ecx
64ac9229:	09 d9                	or     %ebx,%ecx
64ac922b:	0f b6 5a 04          	movzbl 0x4(%edx),%ebx
64ac922f:	09 d9                	or     %ebx,%ecx
64ac9231:	0f b6 5a 07          	movzbl 0x7(%edx),%ebx
64ac9235:	c1 e3 18             	shl    $0x18,%ebx
64ac9238:	09 d9                	or     %ebx,%ecx
64ac923a:	89 ce                	mov    %ecx,%esi
64ac923c:	0f b6 4a 09          	movzbl 0x9(%edx),%ecx
64ac9240:	89 cb                	mov    %ecx,%ebx
64ac9242:	0f b6 4a 0a          	movzbl 0xa(%edx),%ecx
64ac9246:	c1 e3 08             	shl    $0x8,%ebx
64ac9249:	c1 e1 10             	shl    $0x10,%ecx
64ac924c:	09 d9                	or     %ebx,%ecx
64ac924e:	0f b6 5a 08          	movzbl 0x8(%edx),%ebx
64ac9252:	09 d9                	or     %ebx,%ecx
64ac9254:	0f b6 5a 0b          	movzbl 0xb(%edx),%ebx
64ac9258:	c1 e3 18             	shl    $0x18,%ebx
64ac925b:	09 d9                	or     %ebx,%ecx
64ac925d:	89 0c 24             	mov    %ecx,(%esp)
64ac9260:	0f b6 4a 0d          	movzbl 0xd(%edx),%ecx
64ac9264:	89 cb                	mov    %ecx,%ebx
64ac9266:	0f b6 4a 0e          	movzbl 0xe(%edx),%ecx
64ac926a:	c1 e3 08             	shl    $0x8,%ebx
64ac926d:	c1 e1 10             	shl    $0x10,%ecx
64ac9270:	09 d9                	or     %ebx,%ecx
64ac9272:	0f b6 5a 0c          	movzbl 0xc(%edx),%ebx
64ac9276:	09 d9                	or     %ebx,%ecx
64ac9278:	0f b6 5a 0f          	movzbl 0xf(%edx),%ebx
64ac927c:	c1 e3 18             	shl    $0x18,%ebx
64ac927f:	09 d9                	or     %ebx,%ecx
64ac9281:	89 4c 24 04          	mov    %ecx,0x4(%esp)
64ac9285:	0f b6 4a 11          	movzbl 0x11(%edx),%ecx
64ac9289:	89 cb                	mov    %ecx,%ebx
64ac928b:	0f b6 4a 12          	movzbl 0x12(%edx),%ecx
64ac928f:	c1 e3 08             	shl    $0x8,%ebx
64ac9292:	c1 e1 10             	shl    $0x10,%ecx
64ac9295:	09 d9                	or     %ebx,%ecx
64ac9297:	0f b6 5a 10          	movzbl 0x10(%edx),%ebx
64ac929b:	09 d9                	or     %ebx,%ecx
64ac929d:	0f b6 5a 13          	movzbl 0x13(%edx),%ebx
64ac92a1:	89 cd                	mov    %ecx,%ebp
64ac92a3:	0f b6 4a 15          	movzbl 0x15(%edx),%ecx
64ac92a7:	c1 e3 18             	shl    $0x18,%ebx
64ac92aa:	09 dd                	or     %ebx,%ebp
64ac92ac:	89 cb                	mov    %ecx,%ebx
64ac92ae:	0f b6 4a 16          	movzbl 0x16(%edx),%ecx
64ac92b2:	c1 e3 08             	shl    $0x8,%ebx
64ac92b5:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64ac92b9:	c1 e1 10             	shl    $0x10,%ecx
64ac92bc:	09 d9                	or     %ebx,%ecx
64ac92be:	0f b6 5a 14          	movzbl 0x14(%edx),%ebx
64ac92c2:	09 d9                	or     %ebx,%ecx
64ac92c4:	0f b6 5a 17          	movzbl 0x17(%edx),%ebx
64ac92c8:	c1 e3 18             	shl    $0x18,%ebx
64ac92cb:	09 d9                	or     %ebx,%ecx
64ac92cd:	89 cd                	mov    %ecx,%ebp
64ac92cf:	0f b6 4a 19          	movzbl 0x19(%edx),%ecx
64ac92d3:	89 cb                	mov    %ecx,%ebx
64ac92d5:	0f b6 4a 1a          	movzbl 0x1a(%edx),%ecx
64ac92d9:	c1 e3 08             	shl    $0x8,%ebx
64ac92dc:	c1 e1 10             	shl    $0x10,%ecx
64ac92df:	09 d9                	or     %ebx,%ecx
64ac92e1:	0f b6 5a 18          	movzbl 0x18(%edx),%ebx
64ac92e5:	09 d9                	or     %ebx,%ecx
64ac92e7:	0f b6 5a 1b          	movzbl 0x1b(%edx),%ebx
64ac92eb:	c1 e3 18             	shl    $0x18,%ebx
64ac92ee:	09 d9                	or     %ebx,%ecx
64ac92f0:	89 4c 24 10          	mov    %ecx,0x10(%esp)
64ac92f4:	0f b6 4a 1d          	movzbl 0x1d(%edx),%ecx
64ac92f8:	89 cb                	mov    %ecx,%ebx
64ac92fa:	0f b6 4a 1e          	movzbl 0x1e(%edx),%ecx
64ac92fe:	c1 e3 08             	shl    $0x8,%ebx
64ac9301:	c1 e1 10             	shl    $0x10,%ecx
64ac9304:	09 d9                	or     %ebx,%ecx
64ac9306:	0f b6 5a 1c          	movzbl 0x1c(%edx),%ebx
64ac930a:	09 d9                	or     %ebx,%ecx
64ac930c:	0f b6 5a 1f          	movzbl 0x1f(%edx),%ebx
64ac9310:	c1 e3 18             	shl    $0x18,%ebx
64ac9313:	09 d9                	or     %ebx,%ecx
64ac9315:	89 4c 24 14          	mov    %ecx,0x14(%esp)
64ac9319:	0f b6 4a 21          	movzbl 0x21(%edx),%ecx
64ac931d:	89 cb                	mov    %ecx,%ebx
64ac931f:	0f b6 4a 22          	movzbl 0x22(%edx),%ecx
64ac9323:	c1 e3 08             	shl    $0x8,%ebx
64ac9326:	c1 e1 10             	shl    $0x10,%ecx
64ac9329:	09 d9                	or     %ebx,%ecx
64ac932b:	0f b6 5a 20          	movzbl 0x20(%edx),%ebx
64ac932f:	09 d9                	or     %ebx,%ecx
64ac9331:	0f b6 5a 23          	movzbl 0x23(%edx),%ebx
64ac9335:	c1 e3 18             	shl    $0x18,%ebx
64ac9338:	09 d9                	or     %ebx,%ecx
64ac933a:	89 4c 24 18          	mov    %ecx,0x18(%esp)
64ac933e:	0f b6 4a 25          	movzbl 0x25(%edx),%ecx
64ac9342:	89 cb                	mov    %ecx,%ebx
64ac9344:	0f b6 4a 26          	movzbl 0x26(%edx),%ecx
64ac9348:	c1 e3 08             	shl    $0x8,%ebx
64ac934b:	c1 e1 10             	shl    $0x10,%ecx
64ac934e:	09 d9                	or     %ebx,%ecx
64ac9350:	0f b6 5a 24          	movzbl 0x24(%edx),%ebx
64ac9354:	09 d9                	or     %ebx,%ecx
64ac9356:	0f b6 5a 27          	movzbl 0x27(%edx),%ebx
64ac935a:	c1 e3 18             	shl    $0x18,%ebx
64ac935d:	09 d9                	or     %ebx,%ecx
64ac935f:	89 4c 24 1c          	mov    %ecx,0x1c(%esp)
64ac9363:	0f b6 4a 29          	movzbl 0x29(%edx),%ecx
64ac9367:	89 cb                	mov    %ecx,%ebx
64ac9369:	0f b6 4a 2a          	movzbl 0x2a(%edx),%ecx
64ac936d:	c1 e3 08             	shl    $0x8,%ebx
64ac9370:	c1 e1 10             	shl    $0x10,%ecx
64ac9373:	09 d9                	or     %ebx,%ecx
64ac9375:	0f b6 5a 28          	movzbl 0x28(%edx),%ebx
64ac9379:	09 d9                	or     %ebx,%ecx
64ac937b:	0f b6 5a 2b          	movzbl 0x2b(%edx),%ebx
64ac937f:	c1 e3 18             	shl    $0x18,%ebx
64ac9382:	09 d9                	or     %ebx,%ecx
64ac9384:	89 4c 24 20          	mov    %ecx,0x20(%esp)
64ac9388:	0f b6 4a 2d          	movzbl 0x2d(%edx),%ecx
64ac938c:	89 cb                	mov    %ecx,%ebx
64ac938e:	0f b6 4a 2e          	movzbl 0x2e(%edx),%ecx
64ac9392:	c1 e3 08             	shl    $0x8,%ebx
64ac9395:	c1 e1 10             	shl    $0x10,%ecx
64ac9398:	09 d9                	or     %ebx,%ecx
64ac939a:	0f b6 5a 2c          	movzbl 0x2c(%edx),%ebx
64ac939e:	09 d9                	or     %ebx,%ecx
64ac93a0:	0f b6 5a 2f          	movzbl 0x2f(%edx),%ebx
64ac93a4:	c1 e3 18             	shl    $0x18,%ebx
64ac93a7:	09 d9                	or     %ebx,%ecx
64ac93a9:	89 4c 24 24          	mov    %ecx,0x24(%esp)
64ac93ad:	0f b6 4a 31          	movzbl 0x31(%edx),%ecx
64ac93b1:	89 cb                	mov    %ecx,%ebx
64ac93b3:	0f b6 4a 32          	movzbl 0x32(%edx),%ecx
64ac93b7:	c1 e3 08             	shl    $0x8,%ebx
64ac93ba:	c1 e1 10             	shl    $0x10,%ecx
64ac93bd:	09 d9                	or     %ebx,%ecx
64ac93bf:	0f b6 5a 30          	movzbl 0x30(%edx),%ebx
64ac93c3:	89 74 24 38          	mov    %esi,0x38(%esp)
64ac93c7:	89 7c 24 34          	mov    %edi,0x34(%esp)
64ac93cb:	09 d9                	or     %ebx,%ecx
64ac93cd:	0f b6 5a 33          	movzbl 0x33(%edx),%ebx
64ac93d1:	c1 e3 18             	shl    $0x18,%ebx
64ac93d4:	09 d9                	or     %ebx,%ecx
64ac93d6:	89 4c 24 28          	mov    %ecx,0x28(%esp)
64ac93da:	0f b6 4a 35          	movzbl 0x35(%edx),%ecx
64ac93de:	89 cb                	mov    %ecx,%ebx
64ac93e0:	0f b6 4a 36          	movzbl 0x36(%edx),%ecx
64ac93e4:	c1 e3 08             	shl    $0x8,%ebx
64ac93e7:	c1 e1 10             	shl    $0x10,%ecx
64ac93ea:	09 d9                	or     %ebx,%ecx
64ac93ec:	0f b6 5a 34          	movzbl 0x34(%edx),%ebx
64ac93f0:	09 d9                	or     %ebx,%ecx
64ac93f2:	0f b6 5a 37          	movzbl 0x37(%edx),%ebx
64ac93f6:	c1 e3 18             	shl    $0x18,%ebx
64ac93f9:	09 d9                	or     %ebx,%ecx
64ac93fb:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
64ac93ff:	0f b6 4a 39          	movzbl 0x39(%edx),%ecx
64ac9403:	89 cb                	mov    %ecx,%ebx
64ac9405:	0f b6 4a 3a          	movzbl 0x3a(%edx),%ecx
64ac9409:	c1 e3 08             	shl    $0x8,%ebx
64ac940c:	c1 e1 10             	shl    $0x10,%ecx
64ac940f:	09 d9                	or     %ebx,%ecx
64ac9411:	0f b6 5a 38          	movzbl 0x38(%edx),%ebx
64ac9415:	09 d9                	or     %ebx,%ecx
64ac9417:	0f b6 5a 3b          	movzbl 0x3b(%edx),%ebx
64ac941b:	c1 e3 18             	shl    $0x18,%ebx
64ac941e:	09 d9                	or     %ebx,%ecx
64ac9420:	89 4c 24 30          	mov    %ecx,0x30(%esp)
64ac9424:	0f b6 4a 3d          	movzbl 0x3d(%edx),%ecx
64ac9428:	89 cb                	mov    %ecx,%ebx
64ac942a:	0f b6 4a 3e          	movzbl 0x3e(%edx),%ecx
64ac942e:	c1 e3 08             	shl    $0x8,%ebx
64ac9431:	c1 e1 10             	shl    $0x10,%ecx
64ac9434:	09 d9                	or     %ebx,%ecx
64ac9436:	0f b6 5a 3c          	movzbl 0x3c(%edx),%ebx
64ac943a:	09 d9                	or     %ebx,%ecx
64ac943c:	0f b6 5a 3f          	movzbl 0x3f(%edx),%ebx
64ac9440:	89 ca                	mov    %ecx,%edx
64ac9442:	c1 e3 18             	shl    $0x18,%ebx
64ac9445:	09 da                	or     %ebx,%edx
64ac9447:	8b 18                	mov    (%eax),%ebx
64ac9449:	89 54 24 08          	mov    %edx,0x8(%esp)
64ac944d:	8b 50 08             	mov    0x8(%eax),%edx
64ac9450:	33 50 0c             	xor    0xc(%eax),%edx
64ac9453:	23 50 04             	and    0x4(%eax),%edx
64ac9456:	8d 8c 3b 78 a4 6a d7 	lea    -0x28955b88(%ebx,%edi,1),%ecx
64ac945d:	8b 58 0c             	mov    0xc(%eax),%ebx
64ac9460:	33 50 0c             	xor    0xc(%eax),%edx
64ac9463:	8d 9c 33 56 b7 c7 e8 	lea    -0x173848aa(%ebx,%esi,1),%ebx
64ac946a:	8b 70 04             	mov    0x4(%eax),%esi
64ac946d:	33 70 08             	xor    0x8(%eax),%esi
64ac9470:	01 ca                	add    %ecx,%edx
64ac9472:	c1 c2 07             	rol    $0x7,%edx
64ac9475:	03 50 04             	add    0x4(%eax),%edx
64ac9478:	89 f1                	mov    %esi,%ecx
64ac947a:	8b 70 08             	mov    0x8(%eax),%esi
64ac947d:	21 d1                	and    %edx,%ecx
64ac947f:	33 48 08             	xor    0x8(%eax),%ecx
64ac9482:	01 d9                	add    %ebx,%ecx
64ac9484:	8b 1c 24             	mov    (%esp),%ebx
64ac9487:	c1 c1 0c             	rol    $0xc,%ecx
64ac948a:	01 d1                	add    %edx,%ecx
64ac948c:	8d b4 1e db 70 20 24 	lea    0x242070db(%esi,%ebx,1),%esi
64ac9493:	8b 58 04             	mov    0x4(%eax),%ebx
64ac9496:	8b 7c 24 04          	mov    0x4(%esp),%edi
64ac949a:	31 d3                	xor    %edx,%ebx
64ac949c:	21 cb                	and    %ecx,%ebx
64ac949e:	33 58 04             	xor    0x4(%eax),%ebx
64ac94a1:	01 f3                	add    %esi,%ebx
64ac94a3:	8b 70 04             	mov    0x4(%eax),%esi
64ac94a6:	c1 cb 0f             	ror    $0xf,%ebx
64ac94a9:	01 cb                	add    %ecx,%ebx
64ac94ab:	8d bc 3e ee ce bd c1 	lea    -0x3e423112(%esi,%edi,1),%edi
64ac94b2:	89 d6                	mov    %edx,%esi
64ac94b4:	31 ce                	xor    %ecx,%esi
64ac94b6:	21 de                	and    %ebx,%esi
64ac94b8:	31 d6                	xor    %edx,%esi
64ac94ba:	01 fe                	add    %edi,%esi
64ac94bc:	8b 7c 24 0c          	mov    0xc(%esp),%edi
64ac94c0:	c1 ce 0a             	ror    $0xa,%esi
64ac94c3:	01 de                	add    %ebx,%esi
64ac94c5:	8d bc 3a af 0f 7c f5 	lea    -0xa83f051(%edx,%edi,1),%edi
64ac94cc:	89 ca                	mov    %ecx,%edx
64ac94ce:	31 da                	xor    %ebx,%edx
64ac94d0:	21 f2                	and    %esi,%edx
64ac94d2:	31 ca                	xor    %ecx,%edx
64ac94d4:	01 fa                	add    %edi,%edx
64ac94d6:	8d bc 29 2a c6 87 47 	lea    0x4787c62a(%ecx,%ebp,1),%edi
64ac94dd:	89 d9                	mov    %ebx,%ecx
64ac94df:	c1 c2 07             	rol    $0x7,%edx
64ac94e2:	31 f1                	xor    %esi,%ecx
64ac94e4:	01 f2                	add    %esi,%edx
64ac94e6:	21 d1                	and    %edx,%ecx
64ac94e8:	31 d9                	xor    %ebx,%ecx
64ac94ea:	01 f9                	add    %edi,%ecx
64ac94ec:	8b 7c 24 10          	mov    0x10(%esp),%edi
64ac94f0:	c1 c1 0c             	rol    $0xc,%ecx
64ac94f3:	01 d1                	add    %edx,%ecx
64ac94f5:	8d bc 3b 13 46 30 a8 	lea    -0x57cfb9ed(%ebx,%edi,1),%edi
64ac94fc:	89 f3                	mov    %esi,%ebx
64ac94fe:	31 d3                	xor    %edx,%ebx
64ac9500:	21 cb                	and    %ecx,%ebx
64ac9502:	31 f3                	xor    %esi,%ebx
64ac9504:	01 fb                	add    %edi,%ebx
64ac9506:	8b 7c 24 14          	mov    0x14(%esp),%edi
64ac950a:	c1 cb 0f             	ror    $0xf,%ebx
64ac950d:	01 cb                	add    %ecx,%ebx
64ac950f:	8d bc 3e 01 95 46 fd 	lea    -0x2b96aff(%esi,%edi,1),%edi
64ac9516:	89 d6                	mov    %edx,%esi
64ac9518:	31 ce                	xor    %ecx,%esi
64ac951a:	21 de                	and    %ebx,%esi
64ac951c:	31 d6                	xor    %edx,%esi
64ac951e:	01 fe                	add    %edi,%esi
64ac9520:	8b 7c 24 18          	mov    0x18(%esp),%edi
64ac9524:	c1 ce 0a             	ror    $0xa,%esi
64ac9527:	01 de                	add    %ebx,%esi
64ac9529:	8d bc 3a d8 98 80 69 	lea    0x698098d8(%edx,%edi,1),%edi
64ac9530:	89 ca                	mov    %ecx,%edx
64ac9532:	31 da                	xor    %ebx,%edx
64ac9534:	21 f2                	and    %esi,%edx
64ac9536:	31 ca                	xor    %ecx,%edx
64ac9538:	01 fa                	add    %edi,%edx
64ac953a:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
64ac953e:	c1 c2 07             	rol    $0x7,%edx
64ac9541:	01 f2                	add    %esi,%edx
64ac9543:	8d bc 39 af f7 44 8b 	lea    -0x74bb0851(%ecx,%edi,1),%edi
64ac954a:	89 d9                	mov    %ebx,%ecx
64ac954c:	31 f1                	xor    %esi,%ecx
64ac954e:	21 d1                	and    %edx,%ecx
64ac9550:	31 d9                	xor    %ebx,%ecx
64ac9552:	01 f9                	add    %edi,%ecx
64ac9554:	8b 7c 24 20          	mov    0x20(%esp),%edi
64ac9558:	c1 c1 0c             	rol    $0xc,%ecx
64ac955b:	01 d1                	add    %edx,%ecx
64ac955d:	8d bc 3b b1 5b ff ff 	lea    -0xa44f(%ebx,%edi,1),%edi
64ac9564:	89 f3                	mov    %esi,%ebx
64ac9566:	31 d3                	xor    %edx,%ebx
64ac9568:	21 cb                	and    %ecx,%ebx
64ac956a:	31 f3                	xor    %esi,%ebx
64ac956c:	01 fb                	add    %edi,%ebx
64ac956e:	8b 7c 24 24          	mov    0x24(%esp),%edi
64ac9572:	c1 cb 0f             	ror    $0xf,%ebx
64ac9575:	01 cb                	add    %ecx,%ebx
64ac9577:	8d bc 3e be d7 5c 89 	lea    -0x76a32842(%esi,%edi,1),%edi
64ac957e:	89 d6                	mov    %edx,%esi
64ac9580:	31 ce                	xor    %ecx,%esi
64ac9582:	21 de                	and    %ebx,%esi
64ac9584:	31 d6                	xor    %edx,%esi
64ac9586:	01 fe                	add    %edi,%esi
64ac9588:	8b 7c 24 28          	mov    0x28(%esp),%edi
64ac958c:	c1 ce 0a             	ror    $0xa,%esi
64ac958f:	01 de                	add    %ebx,%esi
64ac9591:	8d bc 3a 22 11 90 6b 	lea    0x6b901122(%edx,%edi,1),%edi
64ac9598:	89 ca                	mov    %ecx,%edx
64ac959a:	31 da                	xor    %ebx,%edx
64ac959c:	21 f2                	and    %esi,%edx
64ac959e:	31 ca                	xor    %ecx,%edx
64ac95a0:	01 fa                	add    %edi,%edx
64ac95a2:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
64ac95a6:	c1 c2 07             	rol    $0x7,%edx
64ac95a9:	01 f2                	add    %esi,%edx
64ac95ab:	8d bc 39 93 71 98 fd 	lea    -0x2678e6d(%ecx,%edi,1),%edi
64ac95b2:	89 d9                	mov    %ebx,%ecx
64ac95b4:	31 f1                	xor    %esi,%ecx
64ac95b6:	21 d1                	and    %edx,%ecx
64ac95b8:	31 d9                	xor    %ebx,%ecx
64ac95ba:	01 f9                	add    %edi,%ecx
64ac95bc:	8b 7c 24 30          	mov    0x30(%esp),%edi
64ac95c0:	c1 c1 0c             	rol    $0xc,%ecx
64ac95c3:	01 d1                	add    %edx,%ecx
64ac95c5:	8d bc 3b 8e 43 79 a6 	lea    -0x5986bc72(%ebx,%edi,1),%edi
64ac95cc:	89 f3                	mov    %esi,%ebx
64ac95ce:	31 d3                	xor    %edx,%ebx
64ac95d0:	21 cb                	and    %ecx,%ebx
64ac95d2:	31 f3                	xor    %esi,%ebx
64ac95d4:	01 fb                	add    %edi,%ebx
64ac95d6:	8b 7c 24 08          	mov    0x8(%esp),%edi
64ac95da:	c1 cb 0f             	ror    $0xf,%ebx
64ac95dd:	01 cb                	add    %ecx,%ebx
64ac95df:	8d bc 3e 21 08 b4 49 	lea    0x49b40821(%esi,%edi,1),%edi
64ac95e6:	89 d6                	mov    %edx,%esi
64ac95e8:	31 ce                	xor    %ecx,%esi
64ac95ea:	21 de                	and    %ebx,%esi
64ac95ec:	31 d6                	xor    %edx,%esi
64ac95ee:	01 fe                	add    %edi,%esi
64ac95f0:	8b 7c 24 38          	mov    0x38(%esp),%edi
64ac95f4:	c1 ce 0a             	ror    $0xa,%esi
64ac95f7:	01 de                	add    %ebx,%esi
64ac95f9:	8d bc 3a 62 25 1e f6 	lea    -0x9e1da9e(%edx,%edi,1),%edi
64ac9600:	89 da                	mov    %ebx,%edx
64ac9602:	31 f2                	xor    %esi,%edx
64ac9604:	21 ca                	and    %ecx,%edx
64ac9606:	31 da                	xor    %ebx,%edx
64ac9608:	01 fa                	add    %edi,%edx
64ac960a:	8b 7c 24 10          	mov    0x10(%esp),%edi
64ac960e:	c1 c2 05             	rol    $0x5,%edx
64ac9611:	01 f2                	add    %esi,%edx
64ac9613:	8d bc 39 40 b3 40 c0 	lea    -0x3fbf4cc0(%ecx,%edi,1),%edi
64ac961a:	89 f1                	mov    %esi,%ecx
64ac961c:	31 d1                	xor    %edx,%ecx
64ac961e:	21 d9                	and    %ebx,%ecx
64ac9620:	31 f1                	xor    %esi,%ecx
64ac9622:	01 f9                	add    %edi,%ecx
64ac9624:	8b 7c 24 24          	mov    0x24(%esp),%edi
64ac9628:	c1 c1 09             	rol    $0x9,%ecx
64ac962b:	01 d1                	add    %edx,%ecx
64ac962d:	8d bc 3b 51 5a 5e 26 	lea    0x265e5a51(%ebx,%edi,1),%edi
64ac9634:	89 d3                	mov    %edx,%ebx
64ac9636:	31 cb                	xor    %ecx,%ebx
64ac9638:	21 f3                	and    %esi,%ebx
64ac963a:	31 d3                	xor    %edx,%ebx
64ac963c:	01 fb                	add    %edi,%ebx
64ac963e:	8b 7c 24 34          	mov    0x34(%esp),%edi
64ac9642:	c1 c3 0e             	rol    $0xe,%ebx
64ac9645:	01 cb                	add    %ecx,%ebx
64ac9647:	8d bc 37 aa c7 b6 e9 	lea    -0x16493856(%edi,%esi,1),%edi
64ac964e:	89 ce                	mov    %ecx,%esi
64ac9650:	31 de                	xor    %ebx,%esi
64ac9652:	21 d6                	and    %edx,%esi
64ac9654:	31 ce                	xor    %ecx,%esi
64ac9656:	01 fe                	add    %edi,%esi
64ac9658:	8d bc 2a 5d 10 2f d6 	lea    -0x29d0efa3(%edx,%ebp,1),%edi
64ac965f:	89 da                	mov    %ebx,%edx
64ac9661:	c1 ce 0c             	ror    $0xc,%esi
64ac9664:	01 de                	add    %ebx,%esi
64ac9666:	31 f2                	xor    %esi,%edx
64ac9668:	21 ca                	and    %ecx,%edx
64ac966a:	31 da                	xor    %ebx,%edx
64ac966c:	01 fa                	add    %edi,%edx
64ac966e:	8b 7c 24 20          	mov    0x20(%esp),%edi
64ac9672:	c1 c2 05             	rol    $0x5,%edx
64ac9675:	01 f2                	add    %esi,%edx
64ac9677:	8d bc 39 53 14 44 02 	lea    0x2441453(%ecx,%edi,1),%edi
64ac967e:	89 f1                	mov    %esi,%ecx
64ac9680:	31 d1                	xor    %edx,%ecx
64ac9682:	21 d9                	and    %ebx,%ecx
64ac9684:	31 f1                	xor    %esi,%ecx
64ac9686:	01 f9                	add    %edi,%ecx
64ac9688:	8b 7c 24 08          	mov    0x8(%esp),%edi
64ac968c:	c1 c1 09             	rol    $0x9,%ecx
64ac968f:	01 d1                	add    %edx,%ecx
64ac9691:	8d bc 3b 81 e6 a1 d8 	lea    -0x275e197f(%ebx,%edi,1),%edi
64ac9698:	89 d3                	mov    %edx,%ebx
64ac969a:	31 cb                	xor    %ecx,%ebx
64ac969c:	21 f3                	and    %esi,%ebx
64ac969e:	31 d3                	xor    %edx,%ebx
64ac96a0:	01 fb                	add    %edi,%ebx
64ac96a2:	8b 7c 24 0c          	mov    0xc(%esp),%edi
64ac96a6:	c1 c3 0e             	rol    $0xe,%ebx
64ac96a9:	01 cb                	add    %ecx,%ebx
64ac96ab:	8d bc 3e c8 fb d3 e7 	lea    -0x182c0438(%esi,%edi,1),%edi
64ac96b2:	89 ce                	mov    %ecx,%esi
64ac96b4:	31 de                	xor    %ebx,%esi
64ac96b6:	21 d6                	and    %edx,%esi
64ac96b8:	31 ce                	xor    %ecx,%esi
64ac96ba:	01 fe                	add    %edi,%esi
64ac96bc:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
64ac96c0:	c1 ce 0c             	ror    $0xc,%esi
64ac96c3:	01 de                	add    %ebx,%esi
64ac96c5:	8d bc 3a e6 cd e1 21 	lea    0x21e1cde6(%edx,%edi,1),%edi
64ac96cc:	89 da                	mov    %ebx,%edx
64ac96ce:	31 f2                	xor    %esi,%edx
64ac96d0:	21 ca                	and    %ecx,%edx
64ac96d2:	31 da                	xor    %ebx,%edx
64ac96d4:	01 fa                	add    %edi,%edx
64ac96d6:	8b 7c 24 30          	mov    0x30(%esp),%edi
64ac96da:	c1 c2 05             	rol    $0x5,%edx
64ac96dd:	01 f2                	add    %esi,%edx
64ac96df:	8d bc 39 d6 07 37 c3 	lea    -0x3cc8f82a(%ecx,%edi,1),%edi
64ac96e6:	89 f1                	mov    %esi,%ecx
64ac96e8:	31 d1                	xor    %edx,%ecx
64ac96ea:	21 d9                	and    %ebx,%ecx
64ac96ec:	31 f1                	xor    %esi,%ecx
64ac96ee:	01 f9                	add    %edi,%ecx
64ac96f0:	8b 7c 24 04          	mov    0x4(%esp),%edi
64ac96f4:	c1 c1 09             	rol    $0x9,%ecx
64ac96f7:	01 d1                	add    %edx,%ecx
64ac96f9:	8d bc 3b 87 0d d5 f4 	lea    -0xb2af279(%ebx,%edi,1),%edi
64ac9700:	89 d3                	mov    %edx,%ebx
64ac9702:	31 cb                	xor    %ecx,%ebx
64ac9704:	21 f3                	and    %esi,%ebx
64ac9706:	31 d3                	xor    %edx,%ebx
64ac9708:	01 fb                	add    %edi,%ebx
64ac970a:	8b 7c 24 18          	mov    0x18(%esp),%edi
64ac970e:	c1 c3 0e             	rol    $0xe,%ebx
64ac9711:	01 cb                	add    %ecx,%ebx
64ac9713:	8d b4 3e ed 14 5a 45 	lea    0x455a14ed(%esi,%edi,1),%esi
64ac971a:	89 cf                	mov    %ecx,%edi
64ac971c:	31 df                	xor    %ebx,%edi
64ac971e:	21 d7                	and    %edx,%edi
64ac9720:	31 cf                	xor    %ecx,%edi
64ac9722:	01 f7                	add    %esi,%edi
64ac9724:	8b 74 24 2c          	mov    0x2c(%esp),%esi
64ac9728:	c1 cf 0c             	ror    $0xc,%edi
64ac972b:	01 df                	add    %ebx,%edi
64ac972d:	8d b4 32 05 e9 e3 a9 	lea    -0x561c16fb(%edx,%esi,1),%esi
64ac9734:	89 da                	mov    %ebx,%edx
64ac9736:	31 fa                	xor    %edi,%edx
64ac9738:	21 ca                	and    %ecx,%edx
64ac973a:	31 da                	xor    %ebx,%edx
64ac973c:	01 f2                	add    %esi,%edx
64ac973e:	8b 34 24             	mov    (%esp),%esi
64ac9741:	c1 c2 05             	rol    $0x5,%edx
64ac9744:	01 fa                	add    %edi,%edx
64ac9746:	8d b4 31 f8 a3 ef fc 	lea    -0x3105c08(%ecx,%esi,1),%esi
64ac974d:	89 f9                	mov    %edi,%ecx
64ac974f:	31 d1                	xor    %edx,%ecx
64ac9751:	21 d9                	and    %ebx,%ecx
64ac9753:	31 f9                	xor    %edi,%ecx
64ac9755:	01 f1                	add    %esi,%ecx
64ac9757:	8b 74 24 14          	mov    0x14(%esp),%esi
64ac975b:	c1 c1 09             	rol    $0x9,%ecx
64ac975e:	01 d1                	add    %edx,%ecx
64ac9760:	8d 9c 33 d9 02 6f 67 	lea    0x676f02d9(%ebx,%esi,1),%ebx
64ac9767:	89 d6                	mov    %edx,%esi
64ac9769:	31 ce                	xor    %ecx,%esi
64ac976b:	21 fe                	and    %edi,%esi
64ac976d:	31 d6                	xor    %edx,%esi
64ac976f:	01 de                	add    %ebx,%esi
64ac9771:	89 cb                	mov    %ecx,%ebx
64ac9773:	c1 c6 0e             	rol    $0xe,%esi
64ac9776:	01 ce                	add    %ecx,%esi
64ac9778:	31 f3                	xor    %esi,%ebx
64ac977a:	89 5c 24 3c          	mov    %ebx,0x3c(%esp)
64ac977e:	8b 5c 24 28          	mov    0x28(%esp),%ebx
64ac9782:	8d 9c 1f 8a 4c 2a 8d 	lea    -0x72d5b376(%edi,%ebx,1),%ebx
64ac9789:	89 5c 24 40          	mov    %ebx,0x40(%esp)
64ac978d:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
64ac9791:	21 d3                	and    %edx,%ebx
64ac9793:	8d 94 2a 42 39 fa ff 	lea    -0x5c6be(%edx,%ebp,1),%edx
64ac979a:	89 df                	mov    %ebx,%edi
64ac979c:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
64ac97a0:	31 cf                	xor    %ecx,%edi
64ac97a2:	03 7c 24 40          	add    0x40(%esp),%edi
64ac97a6:	c1 cf 0c             	ror    $0xc,%edi
64ac97a9:	01 f7                	add    %esi,%edi
64ac97ab:	31 fb                	xor    %edi,%ebx
64ac97ad:	01 da                	add    %ebx,%edx
64ac97af:	8b 5c 24 18          	mov    0x18(%esp),%ebx
64ac97b3:	c1 c2 04             	rol    $0x4,%edx
64ac97b6:	01 fa                	add    %edi,%edx
64ac97b8:	8d 9c 19 81 f6 71 87 	lea    -0x788e097f(%ecx,%ebx,1),%ebx
64ac97bf:	89 f1                	mov    %esi,%ecx
64ac97c1:	31 f9                	xor    %edi,%ecx
64ac97c3:	31 d1                	xor    %edx,%ecx
64ac97c5:	01 d9                	add    %ebx,%ecx
64ac97c7:	8b 5c 24 24          	mov    0x24(%esp),%ebx
64ac97cb:	c1 c1 0b             	rol    $0xb,%ecx
64ac97ce:	01 d1                	add    %edx,%ecx
64ac97d0:	8d b4 1e 22 61 9d 6d 	lea    0x6d9d6122(%esi,%ebx,1),%esi
64ac97d7:	89 fb                	mov    %edi,%ebx
64ac97d9:	31 d3                	xor    %edx,%ebx
64ac97db:	31 cb                	xor    %ecx,%ebx
64ac97dd:	01 f3                	add    %esi,%ebx
64ac97df:	8b 74 24 30          	mov    0x30(%esp),%esi
64ac97e3:	c1 c3 10             	rol    $0x10,%ebx
64ac97e6:	01 cb                	add    %ecx,%ebx
64ac97e8:	8d bc 37 0c 38 e5 fd 	lea    -0x21ac7f4(%edi,%esi,1),%edi
64ac97ef:	89 d6                	mov    %edx,%esi
64ac97f1:	31 ce                	xor    %ecx,%esi
64ac97f3:	31 de                	xor    %ebx,%esi
64ac97f5:	01 fe                	add    %edi,%esi
64ac97f7:	8b 7c 24 38          	mov    0x38(%esp),%edi
64ac97fb:	c1 ce 09             	ror    $0x9,%esi
64ac97fe:	01 de                	add    %ebx,%esi
64ac9800:	8d bc 17 44 ea be a4 	lea    -0x5b4115bc(%edi,%edx,1),%edi
64ac9807:	89 ca                	mov    %ecx,%edx
64ac9809:	31 da                	xor    %ebx,%edx
64ac980b:	31 f2                	xor    %esi,%edx
64ac980d:	01 fa                	add    %edi,%edx
64ac980f:	8b 7c 24 0c          	mov    0xc(%esp),%edi
64ac9813:	c1 c2 04             	rol    $0x4,%edx
64ac9816:	01 f2                	add    %esi,%edx
64ac9818:	8d 8c 39 a9 cf de 4b 	lea    0x4bdecfa9(%ecx,%edi,1),%ecx
64ac981f:	89 df                	mov    %ebx,%edi
64ac9821:	31 f7                	xor    %esi,%edi
64ac9823:	31 d7                	xor    %edx,%edi
64ac9825:	01 cf                	add    %ecx,%edi
64ac9827:	8b 4c 24 14          	mov    0x14(%esp),%ecx
64ac982b:	c1 c7 0b             	rol    $0xb,%edi
64ac982e:	01 d7                	add    %edx,%edi
64ac9830:	8d 8c 0b 60 4b bb f6 	lea    -0x944b4a0(%ebx,%ecx,1),%ecx
64ac9837:	89 f3                	mov    %esi,%ebx
64ac9839:	31 d3                	xor    %edx,%ebx
64ac983b:	31 fb                	xor    %edi,%ebx
64ac983d:	01 cb                	add    %ecx,%ebx
64ac983f:	8b 4c 24 20          	mov    0x20(%esp),%ecx
64ac9843:	c1 c3 10             	rol    $0x10,%ebx
64ac9846:	01 fb                	add    %edi,%ebx
64ac9848:	8d b4 0e 70 bc bf be 	lea    -0x41404390(%esi,%ecx,1),%esi
64ac984f:	89 d1                	mov    %edx,%ecx
64ac9851:	31 f9                	xor    %edi,%ecx
64ac9853:	31 d9                	xor    %ebx,%ecx
64ac9855:	01 f1                	add    %esi,%ecx
64ac9857:	8b 74 24 2c          	mov    0x2c(%esp),%esi
64ac985b:	c1 c9 09             	ror    $0x9,%ecx
64ac985e:	01 d9                	add    %ebx,%ecx
64ac9860:	8d 94 32 c6 7e 9b 28 	lea    0x289b7ec6(%edx,%esi,1),%edx
64ac9867:	89 fe                	mov    %edi,%esi
64ac9869:	31 de                	xor    %ebx,%esi
64ac986b:	31 ce                	xor    %ecx,%esi
64ac986d:	01 d6                	add    %edx,%esi
64ac986f:	8b 54 24 34          	mov    0x34(%esp),%edx
64ac9873:	c1 c6 04             	rol    $0x4,%esi
64ac9876:	01 ce                	add    %ecx,%esi
64ac9878:	8d 94 3a fa 27 a1 ea 	lea    -0x155ed806(%edx,%edi,1),%edx
64ac987f:	89 df                	mov    %ebx,%edi
64ac9881:	31 cf                	xor    %ecx,%edi
64ac9883:	31 f7                	xor    %esi,%edi
64ac9885:	01 d7                	add    %edx,%edi
64ac9887:	8b 54 24 04          	mov    0x4(%esp),%edx
64ac988b:	c1 c7 0b             	rol    $0xb,%edi
64ac988e:	01 f7                	add    %esi,%edi
64ac9890:	8d 9c 13 85 30 ef d4 	lea    -0x2b10cf7b(%ebx,%edx,1),%ebx
64ac9897:	89 ca                	mov    %ecx,%edx
64ac9899:	31 f2                	xor    %esi,%edx
64ac989b:	31 fa                	xor    %edi,%edx
64ac989d:	01 da                	add    %ebx,%edx
64ac989f:	8b 5c 24 10          	mov    0x10(%esp),%ebx
64ac98a3:	c1 c2 10             	rol    $0x10,%edx
64ac98a6:	01 fa                	add    %edi,%edx
64ac98a8:	8d 8c 19 05 1d 88 04 	lea    0x4881d05(%ecx,%ebx,1),%ecx
64ac98af:	89 f3                	mov    %esi,%ebx
64ac98b1:	31 fb                	xor    %edi,%ebx
64ac98b3:	31 d3                	xor    %edx,%ebx
64ac98b5:	01 cb                	add    %ecx,%ebx
64ac98b7:	8b 4c 24 1c          	mov    0x1c(%esp),%ecx
64ac98bb:	c1 cb 09             	ror    $0x9,%ebx
64ac98be:	01 d3                	add    %edx,%ebx
64ac98c0:	8d 8c 0e 39 d0 d4 d9 	lea    -0x262b2fc7(%esi,%ecx,1),%ecx
64ac98c7:	89 fe                	mov    %edi,%esi
64ac98c9:	31 d6                	xor    %edx,%esi
64ac98cb:	31 de                	xor    %ebx,%esi
64ac98cd:	01 ce                	add    %ecx,%esi
64ac98cf:	8b 4c 24 28          	mov    0x28(%esp),%ecx
64ac98d3:	c1 c6 04             	rol    $0x4,%esi
64ac98d6:	01 de                	add    %ebx,%esi
64ac98d8:	8d bc 0f e5 99 db e6 	lea    -0x1924661b(%edi,%ecx,1),%edi
64ac98df:	89 d1                	mov    %edx,%ecx
64ac98e1:	31 d9                	xor    %ebx,%ecx
64ac98e3:	31 f1                	xor    %esi,%ecx
64ac98e5:	01 f9                	add    %edi,%ecx
64ac98e7:	8b 7c 24 08          	mov    0x8(%esp),%edi
64ac98eb:	c1 c1 0b             	rol    $0xb,%ecx
64ac98ee:	01 f1                	add    %esi,%ecx
64ac98f0:	8d 94 3a f8 7c a2 1f 	lea    0x1fa27cf8(%edx,%edi,1),%edx
64ac98f7:	89 df                	mov    %ebx,%edi
64ac98f9:	31 f7                	xor    %esi,%edi
64ac98fb:	31 cf                	xor    %ecx,%edi
64ac98fd:	01 d7                	add    %edx,%edi
64ac98ff:	8b 14 24             	mov    (%esp),%edx
64ac9902:	c1 c7 10             	rol    $0x10,%edi
64ac9905:	01 cf                	add    %ecx,%edi
64ac9907:	8d 94 1a 65 56 ac c4 	lea    -0x3b53a99b(%edx,%ebx,1),%edx
64ac990e:	89 f3                	mov    %esi,%ebx
64ac9910:	31 cb                	xor    %ecx,%ebx
64ac9912:	31 fb                	xor    %edi,%ebx
64ac9914:	01 d3                	add    %edx,%ebx
64ac9916:	8b 54 24 34          	mov    0x34(%esp),%edx
64ac991a:	c1 cb 09             	ror    $0x9,%ebx
64ac991d:	01 fb                	add    %edi,%ebx
64ac991f:	8d b4 32 44 22 29 f4 	lea    -0xbd6ddbc(%edx,%esi,1),%esi
64ac9926:	89 ca                	mov    %ecx,%edx
64ac9928:	f7 d2                	not    %edx
64ac992a:	09 da                	or     %ebx,%edx
64ac992c:	31 fa                	xor    %edi,%edx
64ac992e:	01 f2                	add    %esi,%edx
64ac9930:	8b 74 24 14          	mov    0x14(%esp),%esi
64ac9934:	c1 c2 06             	rol    $0x6,%edx
64ac9937:	01 da                	add    %ebx,%edx
64ac9939:	8d b4 31 97 ff 2a 43 	lea    0x432aff97(%ecx,%esi,1),%esi
64ac9940:	89 f9                	mov    %edi,%ecx
64ac9942:	f7 d1                	not    %ecx
64ac9944:	09 d1                	or     %edx,%ecx
64ac9946:	31 d9                	xor    %ebx,%ecx
64ac9948:	01 f1                	add    %esi,%ecx
64ac994a:	8b 74 24 30          	mov    0x30(%esp),%esi
64ac994e:	c1 c1 0a             	rol    $0xa,%ecx
64ac9951:	01 d1                	add    %edx,%ecx
64ac9953:	8d bc 37 a7 23 94 ab 	lea    -0x546bdc59(%edi,%esi,1),%edi
64ac995a:	89 de                	mov    %ebx,%esi
64ac995c:	f7 d6                	not    %esi
64ac995e:	09 ce                	or     %ecx,%esi
64ac9960:	31 d6                	xor    %edx,%esi
64ac9962:	01 fe                	add    %edi,%esi
64ac9964:	8d bc 2b 39 a0 93 fc 	lea    -0x36c5fc7(%ebx,%ebp,1),%edi
64ac996b:	89 d3                	mov    %edx,%ebx
64ac996d:	c1 c6 0f             	rol    $0xf,%esi
64ac9970:	8b 6c 24 28          	mov    0x28(%esp),%ebp
64ac9974:	f7 d3                	not    %ebx
64ac9976:	01 ce                	add    %ecx,%esi
64ac9978:	09 f3                	or     %esi,%ebx
64ac997a:	31 cb                	xor    %ecx,%ebx
64ac997c:	8d 94 2a c3 59 5b 65 	lea    0x655b59c3(%edx,%ebp,1),%edx
64ac9983:	89 cd                	mov    %ecx,%ebp
64ac9985:	01 fb                	add    %edi,%ebx
64ac9987:	f7 d5                	not    %ebp
64ac9989:	c1 cb 0b             	ror    $0xb,%ebx
64ac998c:	89 ef                	mov    %ebp,%edi
64ac998e:	8b 6c 24 20          	mov    0x20(%esp),%ebp
64ac9992:	01 f3                	add    %esi,%ebx
64ac9994:	09 df                	or     %ebx,%edi
64ac9996:	31 f7                	xor    %esi,%edi
64ac9998:	01 d7                	add    %edx,%edi
64ac999a:	8b 54 24 04          	mov    0x4(%esp),%edx
64ac999e:	c1 c7 06             	rol    $0x6,%edi
64ac99a1:	01 df                	add    %ebx,%edi
64ac99a3:	8d 8c 11 92 cc 0c 8f 	lea    -0x70f3336e(%ecx,%edx,1),%ecx
64ac99aa:	89 f2                	mov    %esi,%edx
64ac99ac:	f7 d2                	not    %edx
64ac99ae:	09 fa                	or     %edi,%edx
64ac99b0:	31 da                	xor    %ebx,%edx
64ac99b2:	01 ca                	add    %ecx,%edx
64ac99b4:	8d 8c 2e 7d f4 ef ff 	lea    -0x100b83(%esi,%ebp,1),%ecx
64ac99bb:	89 de                	mov    %ebx,%esi
64ac99bd:	c1 c2 0a             	rol    $0xa,%edx
64ac99c0:	f7 d6                	not    %esi
64ac99c2:	8b 6c 24 10          	mov    0x10(%esp),%ebp
64ac99c6:	01 fa                	add    %edi,%edx
64ac99c8:	09 d6                	or     %edx,%esi
64ac99ca:	31 fe                	xor    %edi,%esi
64ac99cc:	01 ce                	add    %ecx,%esi
64ac99ce:	8b 4c 24 38          	mov    0x38(%esp),%ecx
64ac99d2:	c1 c6 0f             	rol    $0xf,%esi
64ac99d5:	01 d6                	add    %edx,%esi
64ac99d7:	8d 8c 19 d1 5d 84 85 	lea    -0x7a7ba22f(%ecx,%ebx,1),%ecx
64ac99de:	89 fb                	mov    %edi,%ebx
64ac99e0:	f7 d3                	not    %ebx
64ac99e2:	09 f3                	or     %esi,%ebx
64ac99e4:	31 d3                	xor    %edx,%ebx
64ac99e6:	01 cb                	add    %ecx,%ebx
64ac99e8:	8b 4c 24 18          	mov    0x18(%esp),%ecx
64ac99ec:	c1 cb 0b             	ror    $0xb,%ebx
64ac99ef:	01 f3                	add    %esi,%ebx
64ac99f1:	8d bc 0f 4f 7e a8 6f 	lea    0x6fa87e4f(%edi,%ecx,1),%edi
64ac99f8:	89 d1                	mov    %edx,%ecx
64ac99fa:	f7 d1                	not    %ecx
64ac99fc:	09 d9                	or     %ebx,%ecx
64ac99fe:	31 f1                	xor    %esi,%ecx
64ac9a00:	01 f9                	add    %edi,%ecx
64ac9a02:	8b 7c 24 08          	mov    0x8(%esp),%edi
64ac9a06:	c1 c1 06             	rol    $0x6,%ecx
64ac9a09:	01 d9                	add    %ebx,%ecx
64ac9a0b:	8d bc 3a e0 e6 2c fe 	lea    -0x1d31920(%edx,%edi,1),%edi
64ac9a12:	89 f2                	mov    %esi,%edx
64ac9a14:	f7 d2                	not    %edx
64ac9a16:	09 ca                	or     %ecx,%edx
64ac9a18:	31 da                	xor    %ebx,%edx
64ac9a1a:	01 fa                	add    %edi,%edx
64ac9a1c:	8d bc 2e 14 43 01 a3 	lea    -0x5cfebcec(%esi,%ebp,1),%edi
64ac9a23:	89 de                	mov    %ebx,%esi
64ac9a25:	c1 c2 0a             	rol    $0xa,%edx
64ac9a28:	f7 d6                	not    %esi
64ac9a2a:	8b 6c 24 2c          	mov    0x2c(%esp),%ebp
64ac9a2e:	01 ca                	add    %ecx,%edx
64ac9a30:	09 d6                	or     %edx,%esi
64ac9a32:	31 ce                	xor    %ecx,%esi
64ac9a34:	01 fe                	add    %edi,%esi
64ac9a36:	8d bc 2b a1 11 08 4e 	lea    0x4e0811a1(%ebx,%ebp,1),%edi
64ac9a3d:	89 cb                	mov    %ecx,%ebx
64ac9a3f:	c1 c6 0f             	rol    $0xf,%esi
64ac9a42:	f7 d3                	not    %ebx
64ac9a44:	8b 6c 24 24          	mov    0x24(%esp),%ebp
64ac9a48:	01 d6                	add    %edx,%esi
64ac9a4a:	09 f3                	or     %esi,%ebx
64ac9a4c:	31 d3                	xor    %edx,%ebx
64ac9a4e:	01 fb                	add    %edi,%ebx
64ac9a50:	8b 7c 24 0c          	mov    0xc(%esp),%edi
64ac9a54:	c1 cb 0b             	ror    $0xb,%ebx
64ac9a57:	01 f3                	add    %esi,%ebx
64ac9a59:	8d bc 39 82 7e 53 f7 	lea    -0x8ac817e(%ecx,%edi,1),%edi
64ac9a60:	89 d1                	mov    %edx,%ecx
64ac9a62:	f7 d1                	not    %ecx
64ac9a64:	09 d9                	or     %ebx,%ecx
64ac9a66:	31 f1                	xor    %esi,%ecx
64ac9a68:	01 f9                	add    %edi,%ecx
64ac9a6a:	8d bc 2a 35 f2 3a bd 	lea    -0x42c50dcb(%edx,%ebp,1),%edi
64ac9a71:	89 f2                	mov    %esi,%edx
64ac9a73:	c1 c1 06             	rol    $0x6,%ecx
64ac9a76:	f7 d2                	not    %edx
64ac9a78:	01 d9                	add    %ebx,%ecx
64ac9a7a:	09 ca                	or     %ecx,%edx
64ac9a7c:	31 da                	xor    %ebx,%edx
64ac9a7e:	01 fa                	add    %edi,%edx
64ac9a80:	8b 3c 24             	mov    (%esp),%edi
64ac9a83:	c1 c2 0a             	rol    $0xa,%edx
64ac9a86:	01 ca                	add    %ecx,%edx
64ac9a88:	8d bc 37 bb d2 d7 2a 	lea    0x2ad7d2bb(%edi,%esi,1),%edi
64ac9a8f:	89 de                	mov    %ebx,%esi
64ac9a91:	f7 d6                	not    %esi
64ac9a93:	09 d6                	or     %edx,%esi
64ac9a95:	31 ce                	xor    %ecx,%esi
64ac9a97:	01 fe                	add    %edi,%esi
64ac9a99:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
64ac9a9d:	c1 c6 0f             	rol    $0xf,%esi
64ac9aa0:	01 d6                	add    %edx,%esi
64ac9aa2:	8d bc 3b 91 d3 86 eb 	lea    -0x14792c6f(%ebx,%edi,1),%edi
64ac9aa9:	89 cb                	mov    %ecx,%ebx
64ac9aab:	03 08                	add    (%eax),%ecx
64ac9aad:	f7 d3                	not    %ebx
64ac9aaf:	09 f3                	or     %esi,%ebx
64ac9ab1:	31 d3                	xor    %edx,%ebx
64ac9ab3:	01 fb                	add    %edi,%ebx
64ac9ab5:	8b 78 04             	mov    0x4(%eax),%edi
64ac9ab8:	89 08                	mov    %ecx,(%eax)
64ac9aba:	c1 cb 0b             	ror    $0xb,%ebx
64ac9abd:	01 f7                	add    %esi,%edi
64ac9abf:	03 70 08             	add    0x8(%eax),%esi
64ac9ac2:	03 50 0c             	add    0xc(%eax),%edx
64ac9ac5:	01 fb                	add    %edi,%ebx
64ac9ac7:	89 58 04             	mov    %ebx,0x4(%eax)
64ac9aca:	89 70 08             	mov    %esi,0x8(%eax)
64ac9acd:	89 50 0c             	mov    %edx,0xc(%eax)
64ac9ad0:	83 c4 44             	add    $0x44,%esp
64ac9ad3:	5b                   	pop    %ebx
64ac9ad4:	5e                   	pop    %esi
64ac9ad5:	5f                   	pop    %edi
64ac9ad6:	5d                   	pop    %ebp
64ac9ad7:	c3                   	ret
64ac9ad8:	90                   	nop
64ac9ad9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

64ac9ae0 <_md5_encode>:
64ac9ae0:	55                   	push   %ebp
64ac9ae1:	57                   	push   %edi
64ac9ae2:	56                   	push   %esi
64ac9ae3:	53                   	push   %ebx
64ac9ae4:	81 ec 8c 00 00 00    	sub    $0x8c,%esp
64ac9aea:	8b 84 24 a4 00 00 00 	mov    0xa4(%esp),%eax
64ac9af1:	8b bc 24 a0 00 00 00 	mov    0xa0(%esp),%edi
64ac9af8:	c7 44 24 28 01 23 45 	movl   $0x67452301,0x28(%esp)
64ac9aff:	67 
64ac9b00:	c7 44 24 2c 89 ab cd 	movl   $0xefcdab89,0x2c(%esp)
64ac9b07:	ef 
64ac9b08:	c7 44 24 30 fe dc ba 	movl   $0x98badcfe,0x30(%esp)
64ac9b0f:	98 
64ac9b10:	c7 44 24 34 76 54 32 	movl   $0x10325476,0x34(%esp)
64ac9b17:	10 
64ac9b18:	8d 1c c5 00 00 00 00 	lea    0x0(,%eax,8),%ebx
64ac9b1f:	89 c5                	mov    %eax,%ebp
64ac9b21:	c1 ed 1d             	shr    $0x1d,%ebp
64ac9b24:	83 f8 3f             	cmp    $0x3f,%eax
64ac9b27:	89 5c 24 38          	mov    %ebx,0x38(%esp)
64ac9b2b:	89 6c 24 3c          	mov    %ebp,0x3c(%esp)
64ac9b2f:	0f 87 6b 03 00 00    	ja     64ac9ea0 <_md5_encode+0x3c0>
64ac9b35:	8d 4c 24 40          	lea    0x40(%esp),%ecx
64ac9b39:	8d 74 24 28          	lea    0x28(%esp),%esi
64ac9b3d:	31 c0                	xor    %eax,%eax
64ac9b3f:	89 4c 24 18          	mov    %ecx,0x18(%esp)
64ac9b43:	8b 94 24 a4 00 00 00 	mov    0xa4(%esp),%edx
64ac9b4a:	8d 0c 07             	lea    (%edi,%eax,1),%ecx
64ac9b4d:	bf 38 00 00 00       	mov    $0x38,%edi
64ac9b52:	89 4c 24 04          	mov    %ecx,0x4(%esp)
64ac9b56:	29 c2                	sub    %eax,%edx
64ac9b58:	8b 44 24 18          	mov    0x18(%esp),%eax
64ac9b5c:	89 54 24 08          	mov    %edx,0x8(%esp)
64ac9b60:	89 04 24             	mov    %eax,(%esp)
64ac9b63:	e8 c8 28 00 00       	call   64acc430 <_memcpy>
64ac9b68:	89 d8                	mov    %ebx,%eax
64ac9b6a:	88 5c 24 20          	mov    %bl,0x20(%esp)
64ac9b6e:	c1 e8 08             	shr    $0x8,%eax
64ac9b71:	88 44 24 21          	mov    %al,0x21(%esp)
64ac9b75:	89 d8                	mov    %ebx,%eax
64ac9b77:	c1 e8 10             	shr    $0x10,%eax
64ac9b7a:	88 44 24 22          	mov    %al,0x22(%esp)
64ac9b7e:	89 d8                	mov    %ebx,%eax
64ac9b80:	c1 e8 18             	shr    $0x18,%eax
64ac9b83:	88 44 24 23          	mov    %al,0x23(%esp)
64ac9b87:	89 e8                	mov    %ebp,%eax
64ac9b89:	88 44 24 24          	mov    %al,0x24(%esp)
64ac9b8d:	89 e8                	mov    %ebp,%eax
64ac9b8f:	c1 e8 08             	shr    $0x8,%eax
64ac9b92:	88 44 24 25          	mov    %al,0x25(%esp)
64ac9b96:	89 e8                	mov    %ebp,%eax
64ac9b98:	c1 e8 10             	shr    $0x10,%eax
64ac9b9b:	88 44 24 26          	mov    %al,0x26(%esp)
64ac9b9f:	89 e8                	mov    %ebp,%eax
64ac9ba1:	c1 e8 18             	shr    $0x18,%eax
64ac9ba4:	88 44 24 27          	mov    %al,0x27(%esp)
64ac9ba8:	89 d8                	mov    %ebx,%eax
64ac9baa:	c1 e8 03             	shr    $0x3,%eax
64ac9bad:	83 e0 3f             	and    $0x3f,%eax
64ac9bb0:	29 c7                	sub    %eax,%edi
64ac9bb2:	89 fa                	mov    %edi,%edx
64ac9bb4:	bf 78 00 00 00       	mov    $0x78,%edi
64ac9bb9:	29 c7                	sub    %eax,%edi
64ac9bbb:	83 f8 37             	cmp    $0x37,%eax
64ac9bbe:	0f 46 fa             	cmovbe %edx,%edi
64ac9bc1:	8d 14 fd 00 00 00 00 	lea    0x0(,%edi,8),%edx
64ac9bc8:	01 d3                	add    %edx,%ebx
64ac9bca:	89 5c 24 38          	mov    %ebx,0x38(%esp)
64ac9bce:	73 07                	jae    64ac9bd7 <_md5_encode+0xf7>
64ac9bd0:	83 c5 01             	add    $0x1,%ebp
64ac9bd3:	89 6c 24 3c          	mov    %ebp,0x3c(%esp)
64ac9bd7:	bb 40 00 00 00       	mov    $0x40,%ebx
64ac9bdc:	29 c3                	sub    %eax,%ebx
64ac9bde:	39 df                	cmp    %ebx,%edi
64ac9be0:	0f 83 5a 02 00 00    	jae    64ac9e40 <_md5_encode+0x360>
64ac9be6:	83 c0 18             	add    $0x18,%eax
64ac9be9:	ba e0 d0 ac 64       	mov    $0x64acd0e0,%edx
64ac9bee:	31 db                	xor    %ebx,%ebx
64ac9bf0:	29 df                	sub    %ebx,%edi
64ac9bf2:	01 f0                	add    %esi,%eax
64ac9bf4:	83 ff 04             	cmp    $0x4,%edi
64ac9bf7:	0f 83 c3 01 00 00    	jae    64ac9dc0 <_md5_encode+0x2e0>
64ac9bfd:	85 ff                	test   %edi,%edi
64ac9bff:	0f 85 1b 02 00 00    	jne    64ac9e20 <_md5_encode+0x340>
64ac9c05:	8b 54 24 38          	mov    0x38(%esp),%edx
64ac9c09:	89 d0                	mov    %edx,%eax
64ac9c0b:	83 c2 40             	add    $0x40,%edx
64ac9c0e:	c1 e8 03             	shr    $0x3,%eax
64ac9c11:	89 54 24 38          	mov    %edx,0x38(%esp)
64ac9c15:	83 e0 3f             	and    $0x3f,%eax
64ac9c18:	83 fa 3f             	cmp    $0x3f,%edx
64ac9c1b:	0f 86 bf 00 00 00    	jbe    64ac9ce0 <_md5_encode+0x200>
64ac9c21:	bb 40 00 00 00       	mov    $0x40,%ebx
64ac9c26:	29 c3                	sub    %eax,%ebx
64ac9c28:	83 fb 08             	cmp    $0x8,%ebx
64ac9c2b:	0f 86 c4 00 00 00    	jbe    64ac9cf5 <_md5_encode+0x215>
64ac9c31:	83 c0 18             	add    $0x18,%eax
64ac9c34:	ba 08 00 00 00       	mov    $0x8,%edx
64ac9c39:	8d 5c 24 20          	lea    0x20(%esp),%ebx
64ac9c3d:	01 f0                	add    %esi,%eax
64ac9c3f:	83 fa 04             	cmp    $0x4,%edx
64ac9c42:	0f 83 f0 00 00 00    	jae    64ac9d38 <_md5_encode+0x258>
64ac9c48:	90                   	nop
64ac9c49:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64ac9c50:	85 d2                	test   %edx,%edx
64ac9c52:	0f 85 a8 01 00 00    	jne    64ac9e00 <_md5_encode+0x320>
64ac9c58:	8b 44 24 28          	mov    0x28(%esp),%eax
64ac9c5c:	8b b4 24 a8 00 00 00 	mov    0xa8(%esp),%esi
64ac9c63:	89 c2                	mov    %eax,%edx
64ac9c65:	88 06                	mov    %al,(%esi)
64ac9c67:	c1 ea 08             	shr    $0x8,%edx
64ac9c6a:	88 56 01             	mov    %dl,0x1(%esi)
64ac9c6d:	89 c2                	mov    %eax,%edx
64ac9c6f:	c1 e8 18             	shr    $0x18,%eax
64ac9c72:	88 46 03             	mov    %al,0x3(%esi)
64ac9c75:	8b 44 24 2c          	mov    0x2c(%esp),%eax
64ac9c79:	c1 ea 10             	shr    $0x10,%edx
64ac9c7c:	88 56 02             	mov    %dl,0x2(%esi)
64ac9c7f:	89 c2                	mov    %eax,%edx
64ac9c81:	88 46 04             	mov    %al,0x4(%esi)
64ac9c84:	c1 ea 08             	shr    $0x8,%edx
64ac9c87:	88 56 05             	mov    %dl,0x5(%esi)
64ac9c8a:	89 c2                	mov    %eax,%edx
64ac9c8c:	c1 e8 18             	shr    $0x18,%eax
64ac9c8f:	88 46 07             	mov    %al,0x7(%esi)
64ac9c92:	8b 44 24 30          	mov    0x30(%esp),%eax
64ac9c96:	c1 ea 10             	shr    $0x10,%edx
64ac9c99:	88 56 06             	mov    %dl,0x6(%esi)
64ac9c9c:	89 c2                	mov    %eax,%edx
64ac9c9e:	88 46 08             	mov    %al,0x8(%esi)
64ac9ca1:	c1 ea 08             	shr    $0x8,%edx
64ac9ca4:	88 56 09             	mov    %dl,0x9(%esi)
64ac9ca7:	89 c2                	mov    %eax,%edx
64ac9ca9:	c1 e8 18             	shr    $0x18,%eax
64ac9cac:	88 46 0b             	mov    %al,0xb(%esi)
64ac9caf:	8b 44 24 34          	mov    0x34(%esp),%eax
64ac9cb3:	c1 ea 10             	shr    $0x10,%edx
64ac9cb6:	88 56 0a             	mov    %dl,0xa(%esi)
64ac9cb9:	89 c2                	mov    %eax,%edx
64ac9cbb:	88 46 0c             	mov    %al,0xc(%esi)
64ac9cbe:	c1 ea 08             	shr    $0x8,%edx
64ac9cc1:	88 56 0d             	mov    %dl,0xd(%esi)
64ac9cc4:	89 c2                	mov    %eax,%edx
64ac9cc6:	c1 e8 18             	shr    $0x18,%eax
64ac9cc9:	c1 ea 10             	shr    $0x10,%edx
64ac9ccc:	88 46 0f             	mov    %al,0xf(%esi)
64ac9ccf:	88 56 0e             	mov    %dl,0xe(%esi)
64ac9cd2:	81 c4 8c 00 00 00    	add    $0x8c,%esp
64ac9cd8:	5b                   	pop    %ebx
64ac9cd9:	5e                   	pop    %esi
64ac9cda:	5f                   	pop    %edi
64ac9cdb:	5d                   	pop    %ebp
64ac9cdc:	c3                   	ret
64ac9cdd:	8d 76 00             	lea    0x0(%esi),%esi
64ac9ce0:	bb 40 00 00 00       	mov    $0x40,%ebx
64ac9ce5:	83 44 24 3c 01       	addl   $0x1,0x3c(%esp)
64ac9cea:	29 c3                	sub    %eax,%ebx
64ac9cec:	83 fb 08             	cmp    $0x8,%ebx
64ac9cef:	0f 87 3c ff ff ff    	ja     64ac9c31 <_md5_encode+0x151>
64ac9cf5:	83 fb 04             	cmp    $0x4,%ebx
64ac9cf8:	8d 44 06 18          	lea    0x18(%esi,%eax,1),%eax
64ac9cfc:	8d 7c 24 20          	lea    0x20(%esp),%edi
64ac9d00:	73 71                	jae    64ac9d73 <_md5_encode+0x293>
64ac9d02:	85 db                	test   %ebx,%ebx
64ac9d04:	74 0e                	je     64ac9d14 <_md5_encode+0x234>
64ac9d06:	0f b6 17             	movzbl (%edi),%edx
64ac9d09:	f6 c3 02             	test   $0x2,%bl
64ac9d0c:	88 10                	mov    %dl,(%eax)
64ac9d0e:	0f 85 9c 02 00 00    	jne    64ac9fb0 <_md5_encode+0x4d0>
64ac9d14:	8b 54 24 18          	mov    0x18(%esp),%edx
64ac9d18:	89 f0                	mov    %esi,%eax
64ac9d1a:	e8 d1 f4 ff ff       	call   64ac91f0 <_socket_wait+0x90>
64ac9d1f:	ba 08 00 00 00       	mov    $0x8,%edx
64ac9d24:	b8 18 00 00 00       	mov    $0x18,%eax
64ac9d29:	29 da                	sub    %ebx,%edx
64ac9d2b:	01 f0                	add    %esi,%eax
64ac9d2d:	01 fb                	add    %edi,%ebx
64ac9d2f:	83 fa 04             	cmp    $0x4,%edx
64ac9d32:	0f 82 18 ff ff ff    	jb     64ac9c50 <_md5_encode+0x170>
64ac9d38:	8b 0b                	mov    (%ebx),%ecx
64ac9d3a:	89 08                	mov    %ecx,(%eax)
64ac9d3c:	8b 4c 13 fc          	mov    -0x4(%ebx,%edx,1),%ecx
64ac9d40:	89 4c 10 fc          	mov    %ecx,-0x4(%eax,%edx,1)
64ac9d44:	8d 48 04             	lea    0x4(%eax),%ecx
64ac9d47:	83 e1 fc             	and    $0xfffffffc,%ecx
64ac9d4a:	29 c8                	sub    %ecx,%eax
64ac9d4c:	01 c2                	add    %eax,%edx
64ac9d4e:	29 c3                	sub    %eax,%ebx
64ac9d50:	83 e2 fc             	and    $0xfffffffc,%edx
64ac9d53:	83 fa 04             	cmp    $0x4,%edx
64ac9d56:	0f 82 fc fe ff ff    	jb     64ac9c58 <_md5_encode+0x178>
64ac9d5c:	83 e2 fc             	and    $0xfffffffc,%edx
64ac9d5f:	31 c0                	xor    %eax,%eax
64ac9d61:	8b 34 03             	mov    (%ebx,%eax,1),%esi
64ac9d64:	89 34 01             	mov    %esi,(%ecx,%eax,1)
64ac9d67:	83 c0 04             	add    $0x4,%eax
64ac9d6a:	39 d0                	cmp    %edx,%eax
64ac9d6c:	72 f3                	jb     64ac9d61 <_md5_encode+0x281>
64ac9d6e:	e9 e5 fe ff ff       	jmp    64ac9c58 <_md5_encode+0x178>
64ac9d73:	8b 54 24 20          	mov    0x20(%esp),%edx
64ac9d77:	89 fd                	mov    %edi,%ebp
64ac9d79:	89 10                	mov    %edx,(%eax)
64ac9d7b:	8b 54 1c 1c          	mov    0x1c(%esp,%ebx,1),%edx
64ac9d7f:	89 54 18 fc          	mov    %edx,-0x4(%eax,%ebx,1)
64ac9d83:	8d 50 04             	lea    0x4(%eax),%edx
64ac9d86:	83 e2 fc             	and    $0xfffffffc,%edx
64ac9d89:	29 d0                	sub    %edx,%eax
64ac9d8b:	29 c5                	sub    %eax,%ebp
64ac9d8d:	01 d8                	add    %ebx,%eax
64ac9d8f:	83 e0 fc             	and    $0xfffffffc,%eax
64ac9d92:	83 f8 04             	cmp    $0x4,%eax
64ac9d95:	0f 82 79 ff ff ff    	jb     64ac9d14 <_md5_encode+0x234>
64ac9d9b:	83 e0 fc             	and    $0xfffffffc,%eax
64ac9d9e:	31 c9                	xor    %ecx,%ecx
64ac9da0:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
64ac9da4:	8b 5c 0d 00          	mov    0x0(%ebp,%ecx,1),%ebx
64ac9da8:	89 1c 0a             	mov    %ebx,(%edx,%ecx,1)
64ac9dab:	83 c1 04             	add    $0x4,%ecx
64ac9dae:	39 c1                	cmp    %eax,%ecx
64ac9db0:	72 f2                	jb     64ac9da4 <_md5_encode+0x2c4>
64ac9db2:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
64ac9db6:	e9 59 ff ff ff       	jmp    64ac9d14 <_md5_encode+0x234>
64ac9dbb:	90                   	nop
64ac9dbc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac9dc0:	8b 0a                	mov    (%edx),%ecx
64ac9dc2:	89 08                	mov    %ecx,(%eax)
64ac9dc4:	8b 4c 3a fc          	mov    -0x4(%edx,%edi,1),%ecx
64ac9dc8:	89 4c 38 fc          	mov    %ecx,-0x4(%eax,%edi,1)
64ac9dcc:	8d 48 04             	lea    0x4(%eax),%ecx
64ac9dcf:	83 e1 fc             	and    $0xfffffffc,%ecx
64ac9dd2:	29 c8                	sub    %ecx,%eax
64ac9dd4:	01 c7                	add    %eax,%edi
64ac9dd6:	29 c2                	sub    %eax,%edx
64ac9dd8:	83 e7 fc             	and    $0xfffffffc,%edi
64ac9ddb:	83 ff 04             	cmp    $0x4,%edi
64ac9dde:	0f 82 21 fe ff ff    	jb     64ac9c05 <_md5_encode+0x125>
64ac9de4:	83 e7 fc             	and    $0xfffffffc,%edi
64ac9de7:	31 c0                	xor    %eax,%eax
64ac9de9:	8b 1c 02             	mov    (%edx,%eax,1),%ebx
64ac9dec:	89 1c 01             	mov    %ebx,(%ecx,%eax,1)
64ac9def:	83 c0 04             	add    $0x4,%eax
64ac9df2:	39 f8                	cmp    %edi,%eax
64ac9df4:	72 f3                	jb     64ac9de9 <_md5_encode+0x309>
64ac9df6:	e9 0a fe ff ff       	jmp    64ac9c05 <_md5_encode+0x125>
64ac9dfb:	90                   	nop
64ac9dfc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64ac9e00:	0f b6 0b             	movzbl (%ebx),%ecx
64ac9e03:	f6 c2 02             	test   $0x2,%dl
64ac9e06:	88 08                	mov    %cl,(%eax)
64ac9e08:	0f 84 4a fe ff ff    	je     64ac9c58 <_md5_encode+0x178>
64ac9e0e:	0f b7 4c 13 fe       	movzwl -0x2(%ebx,%edx,1),%ecx
64ac9e13:	66 89 4c 10 fe       	mov    %cx,-0x2(%eax,%edx,1)
64ac9e18:	e9 3b fe ff ff       	jmp    64ac9c58 <_md5_encode+0x178>
64ac9e1d:	8d 76 00             	lea    0x0(%esi),%esi
64ac9e20:	0f b6 0a             	movzbl (%edx),%ecx
64ac9e23:	f7 c7 02 00 00 00    	test   $0x2,%edi
64ac9e29:	88 08                	mov    %cl,(%eax)
64ac9e2b:	0f 84 d4 fd ff ff    	je     64ac9c05 <_md5_encode+0x125>
64ac9e31:	0f b7 54 3a fe       	movzwl -0x2(%edx,%edi,1),%edx
64ac9e36:	66 89 54 38 fe       	mov    %dx,-0x2(%eax,%edi,1)
64ac9e3b:	e9 c5 fd ff ff       	jmp    64ac9c05 <_md5_encode+0x125>
64ac9e40:	83 fb 04             	cmp    $0x4,%ebx
64ac9e43:	8d 44 06 18          	lea    0x18(%esi,%eax,1),%eax
64ac9e47:	ba e0 d0 ac 64       	mov    $0x64acd0e0,%edx
64ac9e4c:	0f 82 2e 01 00 00    	jb     64ac9f80 <_md5_encode+0x4a0>
64ac9e52:	8b 0d e0 d0 ac 64    	mov    0x64acd0e0,%ecx
64ac9e58:	89 08                	mov    %ecx,(%eax)
64ac9e5a:	8b 8b dc d0 ac 64    	mov    0x64acd0dc(%ebx),%ecx
64ac9e60:	89 4c 18 fc          	mov    %ecx,-0x4(%eax,%ebx,1)
64ac9e64:	8d 48 04             	lea    0x4(%eax),%ecx
64ac9e67:	83 e1 fc             	and    $0xfffffffc,%ecx
64ac9e6a:	29 c8                	sub    %ecx,%eax
64ac9e6c:	29 c2                	sub    %eax,%edx
64ac9e6e:	01 d8                	add    %ebx,%eax
64ac9e70:	83 e0 fc             	and    $0xfffffffc,%eax
64ac9e73:	83 f8 04             	cmp    $0x4,%eax
64ac9e76:	0f 82 16 01 00 00    	jb     64ac9f92 <_md5_encode+0x4b2>
64ac9e7c:	83 e0 fc             	and    $0xfffffffc,%eax
64ac9e7f:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
64ac9e83:	89 c5                	mov    %eax,%ebp
64ac9e85:	31 c0                	xor    %eax,%eax
64ac9e87:	8b 1c 02             	mov    (%edx,%eax,1),%ebx
64ac9e8a:	89 1c 01             	mov    %ebx,(%ecx,%eax,1)
64ac9e8d:	83 c0 04             	add    $0x4,%eax
64ac9e90:	39 e8                	cmp    %ebp,%eax
64ac9e92:	72 f3                	jb     64ac9e87 <_md5_encode+0x3a7>
64ac9e94:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
64ac9e98:	e9 f5 00 00 00       	jmp    64ac9f92 <_md5_encode+0x4b2>
64ac9e9d:	8d 76 00             	lea    0x0(%esi),%esi
64ac9ea0:	8d 44 24 40          	lea    0x40(%esp),%eax
64ac9ea4:	8d 74 24 28          	lea    0x28(%esp),%esi
64ac9ea8:	89 c2                	mov    %eax,%edx
64ac9eaa:	89 44 24 18          	mov    %eax,0x18(%esp)
64ac9eae:	8b 07                	mov    (%edi),%eax
64ac9eb0:	89 44 24 40          	mov    %eax,0x40(%esp)
64ac9eb4:	8b 47 04             	mov    0x4(%edi),%eax
64ac9eb7:	89 44 24 44          	mov    %eax,0x44(%esp)
64ac9ebb:	8b 47 08             	mov    0x8(%edi),%eax
64ac9ebe:	89 44 24 48          	mov    %eax,0x48(%esp)
64ac9ec2:	8b 47 0c             	mov    0xc(%edi),%eax
64ac9ec5:	89 44 24 4c          	mov    %eax,0x4c(%esp)
64ac9ec9:	8b 47 10             	mov    0x10(%edi),%eax
64ac9ecc:	89 44 24 50          	mov    %eax,0x50(%esp)
64ac9ed0:	8b 47 14             	mov    0x14(%edi),%eax
64ac9ed3:	89 44 24 54          	mov    %eax,0x54(%esp)
64ac9ed7:	8b 47 18             	mov    0x18(%edi),%eax
64ac9eda:	89 44 24 58          	mov    %eax,0x58(%esp)
64ac9ede:	8b 47 1c             	mov    0x1c(%edi),%eax
64ac9ee1:	89 44 24 5c          	mov    %eax,0x5c(%esp)
64ac9ee5:	8b 47 20             	mov    0x20(%edi),%eax
64ac9ee8:	89 44 24 60          	mov    %eax,0x60(%esp)
64ac9eec:	8b 47 24             	mov    0x24(%edi),%eax
64ac9eef:	89 44 24 64          	mov    %eax,0x64(%esp)
64ac9ef3:	8b 47 28             	mov    0x28(%edi),%eax
64ac9ef6:	89 44 24 68          	mov    %eax,0x68(%esp)
64ac9efa:	8b 47 2c             	mov    0x2c(%edi),%eax
64ac9efd:	89 44 24 6c          	mov    %eax,0x6c(%esp)
64ac9f01:	8b 47 30             	mov    0x30(%edi),%eax
64ac9f04:	89 44 24 70          	mov    %eax,0x70(%esp)
64ac9f08:	8b 47 34             	mov    0x34(%edi),%eax
64ac9f0b:	89 44 24 74          	mov    %eax,0x74(%esp)
64ac9f0f:	8b 47 38             	mov    0x38(%edi),%eax
64ac9f12:	89 44 24 78          	mov    %eax,0x78(%esp)
64ac9f16:	8b 47 3c             	mov    0x3c(%edi),%eax
64ac9f19:	89 44 24 7c          	mov    %eax,0x7c(%esp)
64ac9f1d:	89 f0                	mov    %esi,%eax
64ac9f1f:	e8 cc f2 ff ff       	call   64ac91f0 <_socket_wait+0x90>
64ac9f24:	83 bc 24 a4 00 00 00 	cmpl   $0x7f,0xa4(%esp)
64ac9f2b:	7f 
64ac9f2c:	0f 86 8d 00 00 00    	jbe    64ac9fbf <_md5_encode+0x4df>
64ac9f32:	8b 84 24 a4 00 00 00 	mov    0xa4(%esp),%eax
64ac9f39:	8d 5f 40             	lea    0x40(%edi),%ebx
64ac9f3c:	83 c0 80             	add    $0xffffff80,%eax
64ac9f3f:	89 44 24 1c          	mov    %eax,0x1c(%esp)
64ac9f43:	83 e0 c0             	and    $0xffffffc0,%eax
64ac9f46:	8d ac 07 80 00 00 00 	lea    0x80(%edi,%eax,1),%ebp
64ac9f4d:	8d 76 00             	lea    0x0(%esi),%esi
64ac9f50:	89 da                	mov    %ebx,%edx
64ac9f52:	89 f0                	mov    %esi,%eax
64ac9f54:	83 c3 40             	add    $0x40,%ebx
64ac9f57:	e8 94 f2 ff ff       	call   64ac91f0 <_socket_wait+0x90>
64ac9f5c:	39 eb                	cmp    %ebp,%ebx
64ac9f5e:	75 f0                	jne    64ac9f50 <_md5_encode+0x470>
64ac9f60:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64ac9f64:	8b 5c 24 38          	mov    0x38(%esp),%ebx
64ac9f68:	8b 6c 24 3c          	mov    0x3c(%esp),%ebp
64ac9f6c:	83 e0 c0             	and    $0xffffffc0,%eax
64ac9f6f:	83 e8 80             	sub    $0xffffff80,%eax
64ac9f72:	e9 cc fb ff ff       	jmp    64ac9b43 <_md5_encode+0x63>
64ac9f77:	89 f6                	mov    %esi,%esi
64ac9f79:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64ac9f80:	85 db                	test   %ebx,%ebx
64ac9f82:	74 0e                	je     64ac9f92 <_md5_encode+0x4b2>
64ac9f84:	0f b6 15 e0 d0 ac 64 	movzbl 0x64acd0e0,%edx
64ac9f8b:	f6 c3 02             	test   $0x2,%bl
64ac9f8e:	88 10                	mov    %dl,(%eax)
64ac9f90:	75 3f                	jne    64ac9fd1 <_md5_encode+0x4f1>
64ac9f92:	8b 54 24 18          	mov    0x18(%esp),%edx
64ac9f96:	89 f0                	mov    %esi,%eax
64ac9f98:	e8 53 f2 ff ff       	call   64ac91f0 <_socket_wait+0x90>
64ac9f9d:	8d 93 e0 d0 ac 64    	lea    0x64acd0e0(%ebx),%edx
64ac9fa3:	b8 18 00 00 00       	mov    $0x18,%eax
64ac9fa8:	e9 43 fc ff ff       	jmp    64ac9bf0 <_md5_encode+0x110>
64ac9fad:	8d 76 00             	lea    0x0(%esi),%esi
64ac9fb0:	0f b7 54 1f fe       	movzwl -0x2(%edi,%ebx,1),%edx
64ac9fb5:	66 89 54 18 fe       	mov    %dx,-0x2(%eax,%ebx,1)
64ac9fba:	e9 55 fd ff ff       	jmp    64ac9d14 <_md5_encode+0x234>
64ac9fbf:	8b 5c 24 38          	mov    0x38(%esp),%ebx
64ac9fc3:	8b 6c 24 3c          	mov    0x3c(%esp),%ebp
64ac9fc7:	b8 40 00 00 00       	mov    $0x40,%eax
64ac9fcc:	e9 72 fb ff ff       	jmp    64ac9b43 <_md5_encode+0x63>
64ac9fd1:	0f b7 93 de d0 ac 64 	movzwl 0x64acd0de(%ebx),%edx
64ac9fd8:	66 89 54 18 fe       	mov    %dx,-0x2(%eax,%ebx,1)
64ac9fdd:	eb b3                	jmp    64ac9f92 <_md5_encode+0x4b2>
64ac9fdf:	90                   	nop

64ac9fe0 <_get_mac_addresses>:
64ac9fe0:	55                   	push   %ebp
64ac9fe1:	57                   	push   %edi
64ac9fe2:	31 ed                	xor    %ebp,%ebp
64ac9fe4:	56                   	push   %esi
64ac9fe5:	53                   	push   %ebx
64ac9fe6:	83 ec 2c             	sub    $0x2c,%esp
64ac9fe9:	8d 7c 24 1c          	lea    0x1c(%esp),%edi
64ac9fed:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
64ac9ff4:	8b 5c 24 44          	mov    0x44(%esp),%ebx
64ac9ff8:	c7 44 24 1c 00 00 00 	movl   $0x0,0x1c(%esp)
64ac9fff:	00 
64aca000:	89 7c 24 04          	mov    %edi,0x4(%esp)
64aca004:	e8 3f 12 00 00       	call   64acb248 <_GetAdaptersInfo@8>
64aca009:	83 ec 08             	sub    $0x8,%esp
64aca00c:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64aca010:	85 c0                	test   %eax,%eax
64aca012:	75 0c                	jne    64aca020 <_get_mac_addresses+0x40>
64aca014:	83 c4 2c             	add    $0x2c,%esp
64aca017:	89 e8                	mov    %ebp,%eax
64aca019:	5b                   	pop    %ebx
64aca01a:	5e                   	pop    %esi
64aca01b:	5f                   	pop    %edi
64aca01c:	5d                   	pop    %ebp
64aca01d:	c3                   	ret
64aca01e:	66 90                	xchg   %ax,%ax
64aca020:	89 04 24             	mov    %eax,(%esp)
64aca023:	e8 38 12 00 00       	call   64acb260 <_ruby_xmalloc>
64aca028:	89 7c 24 04          	mov    %edi,0x4(%esp)
64aca02c:	89 04 24             	mov    %eax,(%esp)
64aca02f:	89 c6                	mov    %eax,%esi
64aca031:	e8 12 12 00 00       	call   64acb248 <_GetAdaptersInfo@8>
64aca036:	83 ec 08             	sub    $0x8,%esp
64aca039:	85 c0                	test   %eax,%eax
64aca03b:	75 61                	jne    64aca09e <_get_mac_addresses+0xbe>
64aca03d:	8b 54 24 40          	mov    0x40(%esp),%edx
64aca041:	89 f0                	mov    %esi,%eax
64aca043:	31 ff                	xor    %edi,%edi
64aca045:	eb 0d                	jmp    64aca054 <_get_mac_addresses+0x74>
64aca047:	89 f6                	mov    %esi,%esi
64aca049:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64aca050:	39 fb                	cmp    %edi,%ebx
64aca052:	74 4a                	je     64aca09e <_get_mac_addresses+0xbe>
64aca054:	0f b6 88 94 01 00 00 	movzbl 0x194(%eax),%ecx
64aca05b:	83 c7 01             	add    $0x1,%edi
64aca05e:	83 c2 06             	add    $0x6,%edx
64aca061:	89 fd                	mov    %edi,%ebp
64aca063:	88 4a fa             	mov    %cl,-0x6(%edx)
64aca066:	0f b6 88 95 01 00 00 	movzbl 0x195(%eax),%ecx
64aca06d:	88 4a fb             	mov    %cl,-0x5(%edx)
64aca070:	0f b6 88 96 01 00 00 	movzbl 0x196(%eax),%ecx
64aca077:	88 4a fc             	mov    %cl,-0x4(%edx)
64aca07a:	0f b6 88 97 01 00 00 	movzbl 0x197(%eax),%ecx
64aca081:	88 4a fd             	mov    %cl,-0x3(%edx)
64aca084:	0f b6 88 98 01 00 00 	movzbl 0x198(%eax),%ecx
64aca08b:	88 4a fe             	mov    %cl,-0x2(%edx)
64aca08e:	0f b6 88 99 01 00 00 	movzbl 0x199(%eax),%ecx
64aca095:	88 4a ff             	mov    %cl,-0x1(%edx)
64aca098:	8b 00                	mov    (%eax),%eax
64aca09a:	85 c0                	test   %eax,%eax
64aca09c:	75 b2                	jne    64aca050 <_get_mac_addresses+0x70>
64aca09e:	89 34 24             	mov    %esi,(%esp)
64aca0a1:	e8 c2 11 00 00       	call   64acb268 <_ruby_xfree>
64aca0a6:	83 c4 2c             	add    $0x2c,%esp
64aca0a9:	89 e8                	mov    %ebp,%eax
64aca0ab:	5b                   	pop    %ebx
64aca0ac:	5e                   	pop    %esi
64aca0ad:	5f                   	pop    %edi
64aca0ae:	5d                   	pop    %ebp
64aca0af:	c3                   	ret

64aca0b0 <_fnmatch>:
64aca0b0:	55                   	push   %ebp
64aca0b1:	57                   	push   %edi
64aca0b2:	56                   	push   %esi
64aca0b3:	53                   	push   %ebx
64aca0b4:	83 ec 6c             	sub    $0x6c,%esp
64aca0b7:	8b 94 24 80 00 00 00 	mov    0x80(%esp),%edx
64aca0be:	0f b6 02             	movzbl (%edx),%eax
64aca0c1:	84 c0                	test   %al,%al
64aca0c3:	74 62                	je     64aca127 <_fnmatch+0x77>
64aca0c5:	8b bc 24 84 00 00 00 	mov    0x84(%esp),%edi
64aca0cc:	0f b6 1f             	movzbl (%edi),%ebx
64aca0cf:	84 db                	test   %bl,%bl
64aca0d1:	0f 84 7b 06 00 00    	je     64aca752 <_fnmatch+0x6a2>
64aca0d7:	3c 2a                	cmp    $0x2a,%al
64aca0d9:	74 6b                	je     64aca146 <_fnmatch+0x96>
64aca0db:	38 d8                	cmp    %bl,%al
64aca0dd:	74 04                	je     64aca0e3 <_fnmatch+0x33>
64aca0df:	3c 3f                	cmp    $0x3f,%al
64aca0e1:	75 26                	jne    64aca109 <_fnmatch+0x59>
64aca0e3:	89 f9                	mov    %edi,%ecx
64aca0e5:	83 c2 01             	add    $0x1,%edx
64aca0e8:	0f b6 02             	movzbl (%edx),%eax
64aca0eb:	83 c1 01             	add    $0x1,%ecx
64aca0ee:	84 c0                	test   %al,%al
64aca0f0:	74 2e                	je     64aca120 <_fnmatch+0x70>
64aca0f2:	0f b6 19             	movzbl (%ecx),%ebx
64aca0f5:	84 db                	test   %bl,%bl
64aca0f7:	0f 84 55 06 00 00    	je     64aca752 <_fnmatch+0x6a2>
64aca0fd:	3c 2a                	cmp    $0x2a,%al
64aca0ff:	74 3e                	je     64aca13f <_fnmatch+0x8f>
64aca101:	38 d8                	cmp    %bl,%al
64aca103:	74 e0                	je     64aca0e5 <_fnmatch+0x35>
64aca105:	3c 3f                	cmp    $0x3f,%al
64aca107:	74 dc                	je     64aca0e5 <_fnmatch+0x35>
64aca109:	b8 01 00 00 00       	mov    $0x1,%eax
64aca10e:	83 c4 6c             	add    $0x6c,%esp
64aca111:	5b                   	pop    %ebx
64aca112:	5e                   	pop    %esi
64aca113:	5f                   	pop    %edi
64aca114:	5d                   	pop    %ebp
64aca115:	c3                   	ret
64aca116:	8d 76 00             	lea    0x0(%esi),%esi
64aca119:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64aca120:	89 8c 24 84 00 00 00 	mov    %ecx,0x84(%esp)
64aca127:	8b 84 24 84 00 00 00 	mov    0x84(%esp),%eax
64aca12e:	80 38 00             	cmpb   $0x0,(%eax)
64aca131:	0f 95 c0             	setne  %al
64aca134:	83 c4 6c             	add    $0x6c,%esp
64aca137:	5b                   	pop    %ebx
64aca138:	0f b6 c0             	movzbl %al,%eax
64aca13b:	5e                   	pop    %esi
64aca13c:	5f                   	pop    %edi
64aca13d:	5d                   	pop    %ebp
64aca13e:	c3                   	ret
64aca13f:	89 8c 24 84 00 00 00 	mov    %ecx,0x84(%esp)
64aca146:	0f b6 42 01          	movzbl 0x1(%edx),%eax
64aca14a:	89 c1                	mov    %eax,%ecx
64aca14c:	88 44 24 57          	mov    %al,0x57(%esp)
64aca150:	31 c0                	xor    %eax,%eax
64aca152:	84 c9                	test   %cl,%cl
64aca154:	74 b8                	je     64aca10e <_fnmatch+0x5e>
64aca156:	8d 42 01             	lea    0x1(%edx),%eax
64aca159:	89 44 24 50          	mov    %eax,0x50(%esp)
64aca15d:	0f b6 44 24 57       	movzbl 0x57(%esp),%eax
64aca162:	3c 2a                	cmp    $0x2a,%al
64aca164:	74 5d                	je     64aca1c3 <_fnmatch+0x113>
64aca166:	3c 3f                	cmp    $0x3f,%al
64aca168:	74 04                	je     64aca16e <_fnmatch+0xbe>
64aca16a:	38 c3                	cmp    %al,%bl
64aca16c:	75 32                	jne    64aca1a0 <_fnmatch+0xf0>
64aca16e:	8b 84 24 84 00 00 00 	mov    0x84(%esp),%eax
64aca175:	8b 7c 24 50          	mov    0x50(%esp),%edi
64aca179:	89 c1                	mov    %eax,%ecx
64aca17b:	89 fa                	mov    %edi,%edx
64aca17d:	8d 76 00             	lea    0x0(%esi),%esi
64aca180:	83 c2 01             	add    $0x1,%edx
64aca183:	0f b6 02             	movzbl (%edx),%eax
64aca186:	83 c1 01             	add    $0x1,%ecx
64aca189:	84 c0                	test   %al,%al
64aca18b:	74 5f                	je     64aca1ec <_fnmatch+0x13c>
64aca18d:	0f b6 19             	movzbl (%ecx),%ebx
64aca190:	84 db                	test   %bl,%bl
64aca192:	74 61                	je     64aca1f5 <_fnmatch+0x145>
64aca194:	3c 2a                	cmp    $0x2a,%al
64aca196:	74 63                	je     64aca1fb <_fnmatch+0x14b>
64aca198:	38 d8                	cmp    %bl,%al
64aca19a:	74 e4                	je     64aca180 <_fnmatch+0xd0>
64aca19c:	3c 3f                	cmp    $0x3f,%al
64aca19e:	74 e0                	je     64aca180 <_fnmatch+0xd0>
64aca1a0:	83 84 24 84 00 00 00 	addl   $0x1,0x84(%esp)
64aca1a7:	01 
64aca1a8:	8b 84 24 84 00 00 00 	mov    0x84(%esp),%eax
64aca1af:	0f b6 18             	movzbl (%eax),%ebx
64aca1b2:	84 db                	test   %bl,%bl
64aca1b4:	0f 84 4f ff ff ff    	je     64aca109 <_fnmatch+0x59>
64aca1ba:	0f b6 44 24 57       	movzbl 0x57(%esp),%eax
64aca1bf:	3c 2a                	cmp    $0x2a,%al
64aca1c1:	75 a3                	jne    64aca166 <_fnmatch+0xb6>
64aca1c3:	8b 84 24 84 00 00 00 	mov    0x84(%esp),%eax
64aca1ca:	89 44 24 40          	mov    %eax,0x40(%esp)
64aca1ce:	8b 44 24 50          	mov    0x50(%esp),%eax
64aca1d2:	89 44 24 4c          	mov    %eax,0x4c(%esp)
64aca1d6:	0f b6 40 01          	movzbl 0x1(%eax),%eax
64aca1da:	84 c0                	test   %al,%al
64aca1dc:	88 44 24 56          	mov    %al,0x56(%esp)
64aca1e0:	75 2f                	jne    64aca211 <_fnmatch+0x161>
64aca1e2:	31 c0                	xor    %eax,%eax
64aca1e4:	83 c4 6c             	add    $0x6c,%esp
64aca1e7:	5b                   	pop    %ebx
64aca1e8:	5e                   	pop    %esi
64aca1e9:	5f                   	pop    %edi
64aca1ea:	5d                   	pop    %ebp
64aca1eb:	c3                   	ret
64aca1ec:	80 39 00             	cmpb   $0x0,(%ecx)
64aca1ef:	75 af                	jne    64aca1a0 <_fnmatch+0xf0>
64aca1f1:	31 c0                	xor    %eax,%eax
64aca1f3:	eb ef                	jmp    64aca1e4 <_fnmatch+0x134>
64aca1f5:	3c 2a                	cmp    $0x2a,%al
64aca1f7:	75 a7                	jne    64aca1a0 <_fnmatch+0xf0>
64aca1f9:	eb e7                	jmp    64aca1e2 <_fnmatch+0x132>
64aca1fb:	89 d0                	mov    %edx,%eax
64aca1fd:	89 54 24 4c          	mov    %edx,0x4c(%esp)
64aca201:	89 4c 24 40          	mov    %ecx,0x40(%esp)
64aca205:	0f b6 40 01          	movzbl 0x1(%eax),%eax
64aca209:	84 c0                	test   %al,%al
64aca20b:	88 44 24 56          	mov    %al,0x56(%esp)
64aca20f:	74 d1                	je     64aca1e2 <_fnmatch+0x132>
64aca211:	8b 44 24 4c          	mov    0x4c(%esp),%eax
64aca215:	8d 78 01             	lea    0x1(%eax),%edi
64aca218:	83 c0 02             	add    $0x2,%eax
64aca21b:	89 44 24 5c          	mov    %eax,0x5c(%esp)
64aca21f:	0f b6 44 24 56       	movzbl 0x56(%esp),%eax
64aca224:	89 7c 24 58          	mov    %edi,0x58(%esp)
64aca228:	3c 2a                	cmp    $0x2a,%al
64aca22a:	74 5f                	je     64aca28b <_fnmatch+0x1db>
64aca22c:	38 c3                	cmp    %al,%bl
64aca22e:	74 04                	je     64aca234 <_fnmatch+0x184>
64aca230:	3c 3f                	cmp    $0x3f,%al
64aca232:	75 3a                	jne    64aca26e <_fnmatch+0x1be>
64aca234:	8b 4c 24 40          	mov    0x40(%esp),%ecx
64aca238:	8b 54 24 58          	mov    0x58(%esp),%edx
64aca23c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64aca240:	0f b6 42 01          	movzbl 0x1(%edx),%eax
64aca244:	8d 72 01             	lea    0x1(%edx),%esi
64aca247:	8d 79 01             	lea    0x1(%ecx),%edi
64aca24a:	84 c0                	test   %al,%al
64aca24c:	0f 84 9e 00 00 00    	je     64aca2f0 <_fnmatch+0x240>
64aca252:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
64aca256:	84 db                	test   %bl,%bl
64aca258:	74 6f                	je     64aca2c9 <_fnmatch+0x219>
64aca25a:	3c 2a                	cmp    $0x2a,%al
64aca25c:	0f 84 9f 00 00 00    	je     64aca301 <_fnmatch+0x251>
64aca262:	3c 3f                	cmp    $0x3f,%al
64aca264:	89 f2                	mov    %esi,%edx
64aca266:	89 f9                	mov    %edi,%ecx
64aca268:	74 d6                	je     64aca240 <_fnmatch+0x190>
64aca26a:	38 d8                	cmp    %bl,%al
64aca26c:	74 d2                	je     64aca240 <_fnmatch+0x190>
64aca26e:	83 44 24 40 01       	addl   $0x1,0x40(%esp)
64aca273:	8b 44 24 40          	mov    0x40(%esp),%eax
64aca277:	0f b6 18             	movzbl (%eax),%ebx
64aca27a:	84 db                	test   %bl,%bl
64aca27c:	0f 84 1e ff ff ff    	je     64aca1a0 <_fnmatch+0xf0>
64aca282:	0f b6 44 24 56       	movzbl 0x56(%esp),%eax
64aca287:	3c 2a                	cmp    $0x2a,%al
64aca289:	75 a1                	jne    64aca22c <_fnmatch+0x17c>
64aca28b:	8b 44 24 5c          	mov    0x5c(%esp),%eax
64aca28f:	89 44 24 48          	mov    %eax,0x48(%esp)
64aca293:	8b 44 24 4c          	mov    0x4c(%esp),%eax
64aca297:	0f b6 40 02          	movzbl 0x2(%eax),%eax
64aca29b:	84 c0                	test   %al,%al
64aca29d:	88 44 24 55          	mov    %al,0x55(%esp)
64aca2a1:	0f 84 3b ff ff ff    	je     64aca1e2 <_fnmatch+0x132>
64aca2a7:	8b 44 24 40          	mov    0x40(%esp),%eax
64aca2ab:	89 44 24 34          	mov    %eax,0x34(%esp)
64aca2af:	0f b6 44 24 55       	movzbl 0x55(%esp),%eax
64aca2b4:	3c 2a                	cmp    $0x2a,%al
64aca2b6:	75 6d                	jne    64aca325 <_fnmatch+0x275>
64aca2b8:	8b 44 24 34          	mov    0x34(%esp),%eax
64aca2bc:	8b 54 24 48          	mov    0x48(%esp),%edx
64aca2c0:	89 44 24 28          	mov    %eax,0x28(%esp)
64aca2c4:	e9 eb 00 00 00       	jmp    64aca3b4 <_fnmatch+0x304>
64aca2c9:	3c 2a                	cmp    $0x2a,%al
64aca2cb:	0f 84 11 ff ff ff    	je     64aca1e2 <_fnmatch+0x132>
64aca2d1:	83 44 24 40 01       	addl   $0x1,0x40(%esp)
64aca2d6:	8b 44 24 40          	mov    0x40(%esp),%eax
64aca2da:	0f b6 18             	movzbl (%eax),%ebx
64aca2dd:	84 db                	test   %bl,%bl
64aca2df:	75 a1                	jne    64aca282 <_fnmatch+0x1d2>
64aca2e1:	e9 ba fe ff ff       	jmp    64aca1a0 <_fnmatch+0xf0>
64aca2e6:	8d 76 00             	lea    0x0(%esi),%esi
64aca2e9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64aca2f0:	80 79 01 00          	cmpb   $0x0,0x1(%ecx)
64aca2f4:	0f 85 74 ff ff ff    	jne    64aca26e <_fnmatch+0x1be>
64aca2fa:	31 c0                	xor    %eax,%eax
64aca2fc:	e9 e3 fe ff ff       	jmp    64aca1e4 <_fnmatch+0x134>
64aca301:	0f b6 46 01          	movzbl 0x1(%esi),%eax
64aca305:	89 7c 24 34          	mov    %edi,0x34(%esp)
64aca309:	84 c0                	test   %al,%al
64aca30b:	88 44 24 55          	mov    %al,0x55(%esp)
64aca30f:	0f 84 cd fe ff ff    	je     64aca1e2 <_fnmatch+0x132>
64aca315:	8d 42 02             	lea    0x2(%edx),%eax
64aca318:	89 44 24 48          	mov    %eax,0x48(%esp)
64aca31c:	0f b6 44 24 55       	movzbl 0x55(%esp),%eax
64aca321:	3c 2a                	cmp    $0x2a,%al
64aca323:	74 93                	je     64aca2b8 <_fnmatch+0x208>
64aca325:	38 d8                	cmp    %bl,%al
64aca327:	74 04                	je     64aca32d <_fnmatch+0x27d>
64aca329:	3c 3f                	cmp    $0x3f,%al
64aca32b:	75 2b                	jne    64aca358 <_fnmatch+0x2a8>
64aca32d:	8b 4c 24 34          	mov    0x34(%esp),%ecx
64aca331:	8b 54 24 48          	mov    0x48(%esp),%edx
64aca335:	83 c2 01             	add    $0x1,%edx
64aca338:	0f b6 02             	movzbl (%edx),%eax
64aca33b:	8d 71 01             	lea    0x1(%ecx),%esi
64aca33e:	84 c0                	test   %al,%al
64aca340:	74 3f                	je     64aca381 <_fnmatch+0x2d1>
64aca342:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
64aca346:	84 db                	test   %bl,%bl
64aca348:	74 44                	je     64aca38e <_fnmatch+0x2de>
64aca34a:	3c 2a                	cmp    $0x2a,%al
64aca34c:	74 62                	je     64aca3b0 <_fnmatch+0x300>
64aca34e:	38 d8                	cmp    %bl,%al
64aca350:	89 f1                	mov    %esi,%ecx
64aca352:	74 e1                	je     64aca335 <_fnmatch+0x285>
64aca354:	3c 3f                	cmp    $0x3f,%al
64aca356:	74 dd                	je     64aca335 <_fnmatch+0x285>
64aca358:	83 44 24 34 01       	addl   $0x1,0x34(%esp)
64aca35d:	8b 44 24 34          	mov    0x34(%esp),%eax
64aca361:	0f b6 18             	movzbl (%eax),%ebx
64aca364:	84 db                	test   %bl,%bl
64aca366:	75 b4                	jne    64aca31c <_fnmatch+0x26c>
64aca368:	83 44 24 40 01       	addl   $0x1,0x40(%esp)
64aca36d:	8b 44 24 40          	mov    0x40(%esp),%eax
64aca371:	0f b6 18             	movzbl (%eax),%ebx
64aca374:	84 db                	test   %bl,%bl
64aca376:	0f 85 06 ff ff ff    	jne    64aca282 <_fnmatch+0x1d2>
64aca37c:	e9 1f fe ff ff       	jmp    64aca1a0 <_fnmatch+0xf0>
64aca381:	80 79 01 00          	cmpb   $0x0,0x1(%ecx)
64aca385:	75 d1                	jne    64aca358 <_fnmatch+0x2a8>
64aca387:	31 c0                	xor    %eax,%eax
64aca389:	e9 56 fe ff ff       	jmp    64aca1e4 <_fnmatch+0x134>
64aca38e:	3c 2a                	cmp    $0x2a,%al
64aca390:	0f 84 4c fe ff ff    	je     64aca1e2 <_fnmatch+0x132>
64aca396:	83 44 24 34 01       	addl   $0x1,0x34(%esp)
64aca39b:	8b 44 24 34          	mov    0x34(%esp),%eax
64aca39f:	0f b6 18             	movzbl (%eax),%ebx
64aca3a2:	84 db                	test   %bl,%bl
64aca3a4:	0f 85 72 ff ff ff    	jne    64aca31c <_fnmatch+0x26c>
64aca3aa:	eb bc                	jmp    64aca368 <_fnmatch+0x2b8>
64aca3ac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64aca3b0:	89 74 24 28          	mov    %esi,0x28(%esp)
64aca3b4:	0f b6 42 01          	movzbl 0x1(%edx),%eax
64aca3b8:	84 c0                	test   %al,%al
64aca3ba:	88 44 24 54          	mov    %al,0x54(%esp)
64aca3be:	0f 84 1e fe ff ff    	je     64aca1e2 <_fnmatch+0x132>
64aca3c4:	8d 42 01             	lea    0x1(%edx),%eax
64aca3c7:	89 44 24 44          	mov    %eax,0x44(%esp)
64aca3cb:	8b 44 24 28          	mov    0x28(%esp),%eax
64aca3cf:	0f b6 18             	movzbl (%eax),%ebx
64aca3d2:	84 db                	test   %bl,%bl
64aca3d4:	74 5a                	je     64aca430 <_fnmatch+0x380>
64aca3d6:	0f b6 44 24 54       	movzbl 0x54(%esp),%eax
64aca3db:	3c 2a                	cmp    $0x2a,%al
64aca3dd:	0f 84 5e 03 00 00    	je     64aca741 <_fnmatch+0x691>
64aca3e3:	38 c3                	cmp    %al,%bl
64aca3e5:	74 04                	je     64aca3eb <_fnmatch+0x33b>
64aca3e7:	3c 3f                	cmp    $0x3f,%al
64aca3e9:	75 2c                	jne    64aca417 <_fnmatch+0x367>
64aca3eb:	8b 44 24 28          	mov    0x28(%esp),%eax
64aca3ef:	89 c1                	mov    %eax,%ecx
64aca3f1:	8b 44 24 44          	mov    0x44(%esp),%eax
64aca3f5:	83 c0 01             	add    $0x1,%eax
64aca3f8:	0f b6 10             	movzbl (%eax),%edx
64aca3fb:	83 c1 01             	add    $0x1,%ecx
64aca3fe:	84 d2                	test   %dl,%dl
64aca400:	74 4f                	je     64aca451 <_fnmatch+0x3a1>
64aca402:	0f b6 19             	movzbl (%ecx),%ebx
64aca405:	84 db                	test   %bl,%bl
64aca407:	74 2c                	je     64aca435 <_fnmatch+0x385>
64aca409:	80 fa 2a             	cmp    $0x2a,%dl
64aca40c:	74 4f                	je     64aca45d <_fnmatch+0x3ad>
64aca40e:	38 da                	cmp    %bl,%dl
64aca410:	74 e3                	je     64aca3f5 <_fnmatch+0x345>
64aca412:	80 fa 3f             	cmp    $0x3f,%dl
64aca415:	74 de                	je     64aca3f5 <_fnmatch+0x345>
64aca417:	83 44 24 28 01       	addl   $0x1,0x28(%esp)
64aca41c:	8b 44 24 28          	mov    0x28(%esp),%eax
64aca420:	80 38 00             	cmpb   $0x0,(%eax)
64aca423:	0f 84 2f ff ff ff    	je     64aca358 <_fnmatch+0x2a8>
64aca429:	0f b6 18             	movzbl (%eax),%ebx
64aca42c:	84 db                	test   %bl,%bl
64aca42e:	75 a6                	jne    64aca3d6 <_fnmatch+0x326>
64aca430:	0f b6 54 24 54       	movzbl 0x54(%esp),%edx
64aca435:	80 fa 2a             	cmp    $0x2a,%dl
64aca438:	0f 84 a4 fd ff ff    	je     64aca1e2 <_fnmatch+0x132>
64aca43e:	83 44 24 28 01       	addl   $0x1,0x28(%esp)
64aca443:	8b 44 24 28          	mov    0x28(%esp),%eax
64aca447:	80 38 00             	cmpb   $0x0,(%eax)
64aca44a:	75 dd                	jne    64aca429 <_fnmatch+0x379>
64aca44c:	e9 07 ff ff ff       	jmp    64aca358 <_fnmatch+0x2a8>
64aca451:	80 39 00             	cmpb   $0x0,(%ecx)
64aca454:	75 c1                	jne    64aca417 <_fnmatch+0x367>
64aca456:	31 c0                	xor    %eax,%eax
64aca458:	e9 87 fd ff ff       	jmp    64aca1e4 <_fnmatch+0x134>
64aca45d:	89 4c 24 24          	mov    %ecx,0x24(%esp)
64aca461:	0f b6 48 01          	movzbl 0x1(%eax),%ecx
64aca465:	84 c9                	test   %cl,%cl
64aca467:	88 4c 24 3b          	mov    %cl,0x3b(%esp)
64aca46b:	0f 84 71 fd ff ff    	je     64aca1e2 <_fnmatch+0x132>
64aca471:	83 c0 01             	add    $0x1,%eax
64aca474:	89 44 24 3c          	mov    %eax,0x3c(%esp)
64aca478:	0f b6 44 24 3b       	movzbl 0x3b(%esp),%eax
64aca47d:	3c 2a                	cmp    $0x2a,%al
64aca47f:	74 50                	je     64aca4d1 <_fnmatch+0x421>
64aca481:	38 c3                	cmp    %al,%bl
64aca483:	74 04                	je     64aca489 <_fnmatch+0x3d9>
64aca485:	3c 3f                	cmp    $0x3f,%al
64aca487:	75 2b                	jne    64aca4b4 <_fnmatch+0x404>
64aca489:	8b 4c 24 24          	mov    0x24(%esp),%ecx
64aca48d:	8b 54 24 3c          	mov    0x3c(%esp),%edx
64aca491:	83 c2 01             	add    $0x1,%edx
64aca494:	0f b6 02             	movzbl (%edx),%eax
64aca497:	8d 71 01             	lea    0x1(%ecx),%esi
64aca49a:	84 c0                	test   %al,%al
64aca49c:	74 42                	je     64aca4e0 <_fnmatch+0x430>
64aca49e:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
64aca4a2:	84 db                	test   %bl,%bl
64aca4a4:	74 47                	je     64aca4ed <_fnmatch+0x43d>
64aca4a6:	3c 2a                	cmp    $0x2a,%al
64aca4a8:	74 66                	je     64aca510 <_fnmatch+0x460>
64aca4aa:	3c 3f                	cmp    $0x3f,%al
64aca4ac:	89 f1                	mov    %esi,%ecx
64aca4ae:	74 e1                	je     64aca491 <_fnmatch+0x3e1>
64aca4b0:	38 d8                	cmp    %bl,%al
64aca4b2:	74 dd                	je     64aca491 <_fnmatch+0x3e1>
64aca4b4:	83 44 24 24 01       	addl   $0x1,0x24(%esp)
64aca4b9:	8b 44 24 24          	mov    0x24(%esp),%eax
64aca4bd:	0f b6 18             	movzbl (%eax),%ebx
64aca4c0:	84 db                	test   %bl,%bl
64aca4c2:	0f 84 4f ff ff ff    	je     64aca417 <_fnmatch+0x367>
64aca4c8:	0f b6 44 24 3b       	movzbl 0x3b(%esp),%eax
64aca4cd:	3c 2a                	cmp    $0x2a,%al
64aca4cf:	75 b0                	jne    64aca481 <_fnmatch+0x3d1>
64aca4d1:	8b 44 24 24          	mov    0x24(%esp),%eax
64aca4d5:	8b 54 24 3c          	mov    0x3c(%esp),%edx
64aca4d9:	89 44 24 1c          	mov    %eax,0x1c(%esp)
64aca4dd:	eb 35                	jmp    64aca514 <_fnmatch+0x464>
64aca4df:	90                   	nop
64aca4e0:	80 79 01 00          	cmpb   $0x0,0x1(%ecx)
64aca4e4:	75 ce                	jne    64aca4b4 <_fnmatch+0x404>
64aca4e6:	31 c0                	xor    %eax,%eax
64aca4e8:	e9 f7 fc ff ff       	jmp    64aca1e4 <_fnmatch+0x134>
64aca4ed:	3c 2a                	cmp    $0x2a,%al
64aca4ef:	0f 84 ed fc ff ff    	je     64aca1e2 <_fnmatch+0x132>
64aca4f5:	83 44 24 24 01       	addl   $0x1,0x24(%esp)
64aca4fa:	8b 44 24 24          	mov    0x24(%esp),%eax
64aca4fe:	0f b6 18             	movzbl (%eax),%ebx
64aca501:	84 db                	test   %bl,%bl
64aca503:	75 c3                	jne    64aca4c8 <_fnmatch+0x418>
64aca505:	e9 0d ff ff ff       	jmp    64aca417 <_fnmatch+0x367>
64aca50a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64aca510:	89 74 24 1c          	mov    %esi,0x1c(%esp)
64aca514:	0f b6 42 01          	movzbl 0x1(%edx),%eax
64aca518:	84 c0                	test   %al,%al
64aca51a:	88 44 24 3a          	mov    %al,0x3a(%esp)
64aca51e:	0f 84 be fc ff ff    	je     64aca1e2 <_fnmatch+0x132>
64aca524:	8d 42 01             	lea    0x1(%edx),%eax
64aca527:	89 44 24 30          	mov    %eax,0x30(%esp)
64aca52b:	89 d8                	mov    %ebx,%eax
64aca52d:	0f b6 5c 24 3a       	movzbl 0x3a(%esp),%ebx
64aca532:	80 fb 2a             	cmp    $0x2a,%bl
64aca535:	74 5d                	je     64aca594 <_fnmatch+0x4e4>
64aca537:	89 f6                	mov    %esi,%esi
64aca539:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64aca540:	80 fb 3f             	cmp    $0x3f,%bl
64aca543:	74 04                	je     64aca549 <_fnmatch+0x499>
64aca545:	38 d8                	cmp    %bl,%al
64aca547:	75 2d                	jne    64aca576 <_fnmatch+0x4c6>
64aca549:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
64aca54d:	8b 4c 24 30          	mov    0x30(%esp),%ecx
64aca551:	83 c1 01             	add    $0x1,%ecx
64aca554:	0f b6 11             	movzbl (%ecx),%edx
64aca557:	8d 73 01             	lea    0x1(%ebx),%esi
64aca55a:	84 d2                	test   %dl,%dl
64aca55c:	74 44                	je     64aca5a2 <_fnmatch+0x4f2>
64aca55e:	0f b6 43 01          	movzbl 0x1(%ebx),%eax
64aca562:	84 c0                	test   %al,%al
64aca564:	74 49                	je     64aca5af <_fnmatch+0x4ff>
64aca566:	80 fa 2a             	cmp    $0x2a,%dl
64aca569:	74 50                	je     64aca5bb <_fnmatch+0x50b>
64aca56b:	80 fa 3f             	cmp    $0x3f,%dl
64aca56e:	89 f3                	mov    %esi,%ebx
64aca570:	74 df                	je     64aca551 <_fnmatch+0x4a1>
64aca572:	38 c2                	cmp    %al,%dl
64aca574:	74 db                	je     64aca551 <_fnmatch+0x4a1>
64aca576:	83 44 24 1c 01       	addl   $0x1,0x1c(%esp)
64aca57b:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64aca57f:	0f b6 00             	movzbl (%eax),%eax
64aca582:	84 c0                	test   %al,%al
64aca584:	0f 84 2a ff ff ff    	je     64aca4b4 <_fnmatch+0x404>
64aca58a:	0f b6 5c 24 3a       	movzbl 0x3a(%esp),%ebx
64aca58f:	80 fb 2a             	cmp    $0x2a,%bl
64aca592:	75 ac                	jne    64aca540 <_fnmatch+0x490>
64aca594:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
64aca598:	8b 4c 24 30          	mov    0x30(%esp),%ecx
64aca59c:	89 7c 24 18          	mov    %edi,0x18(%esp)
64aca5a0:	eb 1d                	jmp    64aca5bf <_fnmatch+0x50f>
64aca5a2:	80 7b 01 00          	cmpb   $0x0,0x1(%ebx)
64aca5a6:	75 ce                	jne    64aca576 <_fnmatch+0x4c6>
64aca5a8:	31 c0                	xor    %eax,%eax
64aca5aa:	e9 35 fc ff ff       	jmp    64aca1e4 <_fnmatch+0x134>
64aca5af:	80 fa 2a             	cmp    $0x2a,%dl
64aca5b2:	75 c2                	jne    64aca576 <_fnmatch+0x4c6>
64aca5b4:	31 c0                	xor    %eax,%eax
64aca5b6:	e9 29 fc ff ff       	jmp    64aca1e4 <_fnmatch+0x134>
64aca5bb:	89 74 24 18          	mov    %esi,0x18(%esp)
64aca5bf:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
64aca5c3:	84 db                	test   %bl,%bl
64aca5c5:	88 5c 24 39          	mov    %bl,0x39(%esp)
64aca5c9:	0f 84 13 fc ff ff    	je     64aca1e2 <_fnmatch+0x132>
64aca5cf:	0f b6 5c 24 39       	movzbl 0x39(%esp),%ebx
64aca5d4:	8d 79 01             	lea    0x1(%ecx),%edi
64aca5d7:	89 7c 24 2c          	mov    %edi,0x2c(%esp)
64aca5db:	80 fb 2a             	cmp    $0x2a,%bl
64aca5de:	74 5c                	je     64aca63c <_fnmatch+0x58c>
64aca5e0:	80 fb 3f             	cmp    $0x3f,%bl
64aca5e3:	74 04                	je     64aca5e9 <_fnmatch+0x539>
64aca5e5:	38 d8                	cmp    %bl,%al
64aca5e7:	75 35                	jne    64aca61e <_fnmatch+0x56e>
64aca5e9:	8b 5c 24 18          	mov    0x18(%esp),%ebx
64aca5ed:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
64aca5f1:	83 c1 01             	add    $0x1,%ecx
64aca5f4:	0f b6 11             	movzbl (%ecx),%edx
64aca5f7:	8d 7b 01             	lea    0x1(%ebx),%edi
64aca5fa:	84 d2                	test   %dl,%dl
64aca5fc:	0f 84 1e 01 00 00    	je     64aca720 <_fnmatch+0x670>
64aca602:	0f b6 43 01          	movzbl 0x1(%ebx),%eax
64aca606:	84 c0                	test   %al,%al
64aca608:	0f 84 23 01 00 00    	je     64aca731 <_fnmatch+0x681>
64aca60e:	80 fa 2a             	cmp    $0x2a,%dl
64aca611:	74 31                	je     64aca644 <_fnmatch+0x594>
64aca613:	80 fa 3f             	cmp    $0x3f,%dl
64aca616:	89 fb                	mov    %edi,%ebx
64aca618:	74 d7                	je     64aca5f1 <_fnmatch+0x541>
64aca61a:	38 c2                	cmp    %al,%dl
64aca61c:	74 d3                	je     64aca5f1 <_fnmatch+0x541>
64aca61e:	83 44 24 18 01       	addl   $0x1,0x18(%esp)
64aca623:	8b 44 24 18          	mov    0x18(%esp),%eax
64aca627:	0f b6 00             	movzbl (%eax),%eax
64aca62a:	84 c0                	test   %al,%al
64aca62c:	0f 84 44 ff ff ff    	je     64aca576 <_fnmatch+0x4c6>
64aca632:	0f b6 5c 24 39       	movzbl 0x39(%esp),%ebx
64aca637:	80 fb 2a             	cmp    $0x2a,%bl
64aca63a:	75 a4                	jne    64aca5e0 <_fnmatch+0x530>
64aca63c:	8b 7c 24 18          	mov    0x18(%esp),%edi
64aca640:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
64aca644:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
64aca648:	84 db                	test   %bl,%bl
64aca64a:	88 5c 24 38          	mov    %bl,0x38(%esp)
64aca64e:	0f 84 8e fb ff ff    	je     64aca1e2 <_fnmatch+0x132>
64aca654:	8d 71 01             	lea    0x1(%ecx),%esi
64aca657:	0f b6 4c 24 38       	movzbl 0x38(%esp),%ecx
64aca65c:	89 74 24 20          	mov    %esi,0x20(%esp)
64aca660:	80 f9 2a             	cmp    $0x2a,%cl
64aca663:	74 52                	je     64aca6b7 <_fnmatch+0x607>
64aca665:	80 f9 3f             	cmp    $0x3f,%cl
64aca668:	74 04                	je     64aca66e <_fnmatch+0x5be>
64aca66a:	38 c8                	cmp    %cl,%al
64aca66c:	75 31                	jne    64aca69f <_fnmatch+0x5ef>
64aca66e:	8b 54 24 20          	mov    0x20(%esp),%edx
64aca672:	89 f9                	mov    %edi,%ecx
64aca674:	83 c2 01             	add    $0x1,%edx
64aca677:	0f b6 02             	movzbl (%edx),%eax
64aca67a:	8d 71 01             	lea    0x1(%ecx),%esi
64aca67d:	84 c0                	test   %al,%al
64aca67f:	0f 84 7e 00 00 00    	je     64aca703 <_fnmatch+0x653>
64aca685:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
64aca689:	84 db                	test   %bl,%bl
64aca68b:	0f 84 7f 00 00 00    	je     64aca710 <_fnmatch+0x660>
64aca691:	3c 2a                	cmp    $0x2a,%al
64aca693:	74 2b                	je     64aca6c0 <_fnmatch+0x610>
64aca695:	3c 3f                	cmp    $0x3f,%al
64aca697:	89 f1                	mov    %esi,%ecx
64aca699:	74 d9                	je     64aca674 <_fnmatch+0x5c4>
64aca69b:	38 d8                	cmp    %bl,%al
64aca69d:	74 d5                	je     64aca674 <_fnmatch+0x5c4>
64aca69f:	83 c7 01             	add    $0x1,%edi
64aca6a2:	0f b6 07             	movzbl (%edi),%eax
64aca6a5:	84 c0                	test   %al,%al
64aca6a7:	0f 84 71 ff ff ff    	je     64aca61e <_fnmatch+0x56e>
64aca6ad:	0f b6 4c 24 38       	movzbl 0x38(%esp),%ecx
64aca6b2:	80 f9 2a             	cmp    $0x2a,%cl
64aca6b5:	75 ae                	jne    64aca665 <_fnmatch+0x5b5>
64aca6b7:	8b 54 24 20          	mov    0x20(%esp),%edx
64aca6bb:	89 fe                	mov    %edi,%esi
64aca6bd:	8d 76 00             	lea    0x0(%esi),%esi
64aca6c0:	80 7a 01 00          	cmpb   $0x0,0x1(%edx)
64aca6c4:	0f 84 18 fb ff ff    	je     64aca1e2 <_fnmatch+0x132>
64aca6ca:	8b 9c 24 88 00 00 00 	mov    0x88(%esp),%ebx
64aca6d1:	8d 6a 01             	lea    0x1(%edx),%ebp
64aca6d4:	89 5c 24 08          	mov    %ebx,0x8(%esp)
64aca6d8:	89 74 24 04          	mov    %esi,0x4(%esp)
64aca6dc:	89 2c 24             	mov    %ebp,(%esp)
64aca6df:	e8 cc f9 ff ff       	call   64aca0b0 <_fnmatch>
64aca6e4:	85 c0                	test   %eax,%eax
64aca6e6:	0f 84 22 fa ff ff    	je     64aca10e <_fnmatch+0x5e>
64aca6ec:	83 c6 01             	add    $0x1,%esi
64aca6ef:	80 3e 00             	cmpb   $0x0,(%esi)
64aca6f2:	75 e0                	jne    64aca6d4 <_fnmatch+0x624>
64aca6f4:	83 c7 01             	add    $0x1,%edi
64aca6f7:	0f b6 07             	movzbl (%edi),%eax
64aca6fa:	84 c0                	test   %al,%al
64aca6fc:	75 af                	jne    64aca6ad <_fnmatch+0x5fd>
64aca6fe:	e9 1b ff ff ff       	jmp    64aca61e <_fnmatch+0x56e>
64aca703:	80 79 01 00          	cmpb   $0x0,0x1(%ecx)
64aca707:	75 96                	jne    64aca69f <_fnmatch+0x5ef>
64aca709:	31 c0                	xor    %eax,%eax
64aca70b:	e9 d4 fa ff ff       	jmp    64aca1e4 <_fnmatch+0x134>
64aca710:	3c 2a                	cmp    $0x2a,%al
64aca712:	75 8b                	jne    64aca69f <_fnmatch+0x5ef>
64aca714:	31 c0                	xor    %eax,%eax
64aca716:	e9 c9 fa ff ff       	jmp    64aca1e4 <_fnmatch+0x134>
64aca71b:	90                   	nop
64aca71c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64aca720:	80 7b 01 00          	cmpb   $0x0,0x1(%ebx)
64aca724:	0f 85 f4 fe ff ff    	jne    64aca61e <_fnmatch+0x56e>
64aca72a:	31 c0                	xor    %eax,%eax
64aca72c:	e9 b3 fa ff ff       	jmp    64aca1e4 <_fnmatch+0x134>
64aca731:	80 fa 2a             	cmp    $0x2a,%dl
64aca734:	0f 85 e4 fe ff ff    	jne    64aca61e <_fnmatch+0x56e>
64aca73a:	31 c0                	xor    %eax,%eax
64aca73c:	e9 a3 fa ff ff       	jmp    64aca1e4 <_fnmatch+0x134>
64aca741:	8b 44 24 28          	mov    0x28(%esp),%eax
64aca745:	89 44 24 24          	mov    %eax,0x24(%esp)
64aca749:	8b 44 24 44          	mov    0x44(%esp),%eax
64aca74d:	e9 0f fd ff ff       	jmp    64aca461 <_fnmatch+0x3b1>
64aca752:	3c 2a                	cmp    $0x2a,%al
64aca754:	0f 95 c0             	setne  %al
64aca757:	0f b6 c0             	movzbl %al,%eax
64aca75a:	e9 af f9 ff ff       	jmp    64aca10e <_fnmatch+0x5e>
64aca75f:	90                   	nop

64aca760 <_getinstpath>:
64aca760:	55                   	push   %ebp
64aca761:	57                   	push   %edi
64aca762:	bd 00 01 00 00       	mov    $0x100,%ebp
64aca767:	56                   	push   %esi
64aca768:	53                   	push   %ebx
64aca769:	83 ec 3c             	sub    $0x3c,%esp
64aca76c:	c7 04 24 00 01 00 00 	movl   $0x100,(%esp)
64aca773:	8d 7c 24 2c          	lea    0x2c(%esp),%edi
64aca777:	e8 e4 0a 00 00       	call   64acb260 <_ruby_xmalloc>
64aca77c:	89 c6                	mov    %eax,%esi
64aca77e:	eb 14                	jmp    64aca794 <_getinstpath+0x34>
64aca780:	39 c5                	cmp    %eax,%ebp
64aca782:	73 5c                	jae    64aca7e0 <_getinstpath+0x80>
64aca784:	89 34 24             	mov    %esi,(%esp)
64aca787:	89 44 24 04          	mov    %eax,0x4(%esp)
64aca78b:	89 dd                	mov    %ebx,%ebp
64aca78d:	e8 be 0a 00 00       	call   64acb250 <_ruby_xrealloc>
64aca792:	89 c6                	mov    %eax,%esi
64aca794:	8b 44 24 50          	mov    0x50(%esp),%eax
64aca798:	89 7c 24 14          	mov    %edi,0x14(%esp)
64aca79c:	89 74 24 10          	mov    %esi,0x10(%esp)
64aca7a0:	89 6c 24 0c          	mov    %ebp,0xc(%esp)
64aca7a4:	c7 44 24 08 10 06 ad 	movl   $0x64ad0610,0x8(%esp)
64aca7ab:	64 
64aca7ac:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
64aca7b3:	89 44 24 04          	mov    %eax,0x4(%esp)
64aca7b7:	ff 15 38 53 ad 64    	call   *0x64ad5338
64aca7bd:	83 ec 18             	sub    $0x18,%esp
64aca7c0:	85 c0                	test   %eax,%eax
64aca7c2:	89 c3                	mov    %eax,%ebx
64aca7c4:	75 ba                	jne    64aca780 <_getinstpath+0x20>
64aca7c6:	89 34 24             	mov    %esi,(%esp)
64aca7c9:	31 f6                	xor    %esi,%esi
64aca7cb:	e8 98 0a 00 00       	call   64acb268 <_ruby_xfree>
64aca7d0:	83 c4 3c             	add    $0x3c,%esp
64aca7d3:	89 f0                	mov    %esi,%eax
64aca7d5:	5b                   	pop    %ebx
64aca7d6:	5e                   	pop    %esi
64aca7d7:	5f                   	pop    %edi
64aca7d8:	5d                   	pop    %ebp
64aca7d9:	c3                   	ret
64aca7da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64aca7e0:	8b 44 24 54          	mov    0x54(%esp),%eax
64aca7e4:	85 c0                	test   %eax,%eax
64aca7e6:	74 e8                	je     64aca7d0 <_getinstpath+0x70>
64aca7e8:	8b 44 24 2c          	mov    0x2c(%esp),%eax
64aca7ec:	c6 00 00             	movb   $0x0,(%eax)
64aca7ef:	83 c4 3c             	add    $0x3c,%esp
64aca7f2:	89 f0                	mov    %esi,%eax
64aca7f4:	5b                   	pop    %ebx
64aca7f5:	5e                   	pop    %esi
64aca7f6:	5f                   	pop    %edi
64aca7f7:	5d                   	pop    %ebp
64aca7f8:	c3                   	ret
64aca7f9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

64aca800 <__gethwinfo>:
64aca800:	55                   	push   %ebp
64aca801:	57                   	push   %edi
64aca802:	56                   	push   %esi
64aca803:	53                   	push   %ebx
64aca804:	83 ec 5c             	sub    $0x5c,%esp
64aca807:	8b 44 24 70          	mov    0x70(%esp),%eax
64aca80b:	8d 5c 24 33          	lea    0x33(%esp),%ebx
64aca80f:	c7 44 24 08 03 00 00 	movl   $0x3,0x8(%esp)
64aca816:	00 
64aca817:	89 1c 24             	mov    %ebx,(%esp)
64aca81a:	89 44 24 04          	mov    %eax,0x4(%esp)
64aca81e:	e8 c5 1b 00 00       	call   64acc3e8 <_strncpy>
64aca823:	8d 44 24 28          	lea    0x28(%esp),%eax
64aca827:	c6 44 24 36 00       	movb   $0x0,0x36(%esp)
64aca82c:	c7 44 24 1c 00 00 00 	movl   $0x0,0x1c(%esp)
64aca833:	00 
64aca834:	c7 44 24 18 00 00 00 	movl   $0x0,0x18(%esp)
64aca83b:	00 
64aca83c:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64aca843:	00 
64aca844:	89 44 24 14          	mov    %eax,0x14(%esp)
64aca848:	89 44 24 10          	mov    %eax,0x10(%esp)
64aca84c:	8d 44 24 2c          	lea    0x2c(%esp),%eax
64aca850:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
64aca857:	00 
64aca858:	89 1c 24             	mov    %ebx,(%esp)
64aca85b:	89 44 24 0c          	mov    %eax,0xc(%esp)
64aca85f:	ff 15 24 53 ad 64    	call   *0x64ad5324
64aca865:	83 ec 20             	sub    $0x20,%esp
64aca868:	8b 44 24 2c          	mov    0x2c(%esp),%eax
64aca86c:	85 c0                	test   %eax,%eax
64aca86e:	0f 84 8c 00 00 00    	je     64aca900 <__gethwinfo+0x100>
64aca874:	c1 c0 05             	rol    $0x5,%eax
64aca877:	8d 74 24 37          	lea    0x37(%esp),%esi
64aca87b:	8d 5c 24 40          	lea    0x40(%esp),%ebx
64aca87f:	89 c2                	mov    %eax,%edx
64aca881:	c7 44 24 04 15 06 ad 	movl   $0x64ad0615,0x4(%esp)
64aca888:	64 
64aca889:	8d 6c 24 50          	lea    0x50(%esp),%ebp
64aca88d:	c1 e2 10             	shl    $0x10,%edx
64aca890:	89 34 24             	mov    %esi,(%esp)
64aca893:	09 c2                	or     %eax,%edx
64aca895:	a9 00 00 ff ff       	test   $0xffff0000,%eax
64aca89a:	0f 44 c2             	cmove  %edx,%eax
64aca89d:	35 cc cc 00 00       	xor    $0xcccc,%eax
64aca8a2:	89 44 24 08          	mov    %eax,0x8(%esp)
64aca8a6:	e8 75 1b 00 00       	call   64acc420 <_sprintf>
64aca8ab:	89 34 24             	mov    %esi,(%esp)
64aca8ae:	89 5c 24 08          	mov    %ebx,0x8(%esp)
64aca8b2:	c7 44 24 04 08 00 00 	movl   $0x8,0x4(%esp)
64aca8b9:	00 
64aca8ba:	e8 21 f2 ff ff       	call   64ac9ae0 <_md5_encode>
64aca8bf:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
64aca8c6:	e8 95 09 00 00       	call   64acb260 <_ruby_xmalloc>
64aca8cb:	89 c7                	mov    %eax,%edi
64aca8cd:	89 c6                	mov    %eax,%esi
64aca8cf:	90                   	nop
64aca8d0:	0f b6 03             	movzbl (%ebx),%eax
64aca8d3:	89 34 24             	mov    %esi,(%esp)
64aca8d6:	83 c3 01             	add    $0x1,%ebx
64aca8d9:	c7 44 24 04 1a 06 ad 	movl   $0x64ad061a,0x4(%esp)
64aca8e0:	64 
64aca8e1:	83 c6 02             	add    $0x2,%esi
64aca8e4:	89 44 24 08          	mov    %eax,0x8(%esp)
64aca8e8:	e8 33 1b 00 00       	call   64acc420 <_sprintf>
64aca8ed:	39 eb                	cmp    %ebp,%ebx
64aca8ef:	75 df                	jne    64aca8d0 <__gethwinfo+0xd0>
64aca8f1:	c6 47 20 00          	movb   $0x0,0x20(%edi)
64aca8f5:	83 c4 5c             	add    $0x5c,%esp
64aca8f8:	89 f8                	mov    %edi,%eax
64aca8fa:	5b                   	pop    %ebx
64aca8fb:	5e                   	pop    %esi
64aca8fc:	5f                   	pop    %edi
64aca8fd:	5d                   	pop    %ebp
64aca8fe:	c3                   	ret
64aca8ff:	90                   	nop
64aca900:	83 c4 5c             	add    $0x5c,%esp
64aca903:	31 ff                	xor    %edi,%edi
64aca905:	5b                   	pop    %ebx
64aca906:	89 f8                	mov    %edi,%eax
64aca908:	5e                   	pop    %esi
64aca909:	5f                   	pop    %edi
64aca90a:	5d                   	pop    %ebp
64aca90b:	c3                   	ret
64aca90c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64aca910 <_bin2hex>:
64aca910:	55                   	push   %ebp
64aca911:	57                   	push   %edi
64aca912:	56                   	push   %esi
64aca913:	53                   	push   %ebx
64aca914:	83 ec 2c             	sub    $0x2c,%esp
64aca917:	8b 74 24 44          	mov    0x44(%esp),%esi
64aca91b:	8d 04 36             	lea    (%esi,%esi,1),%eax
64aca91e:	89 44 24 1c          	mov    %eax,0x1c(%esp)
64aca922:	83 c0 01             	add    $0x1,%eax
64aca925:	89 04 24             	mov    %eax,(%esp)
64aca928:	e8 33 09 00 00       	call   64acb260 <_ruby_xmalloc>
64aca92d:	85 f6                	test   %esi,%esi
64aca92f:	89 c5                	mov    %eax,%ebp
64aca931:	74 41                	je     64aca974 <_bin2hex+0x64>
64aca933:	8b 5c 24 40          	mov    0x40(%esp),%ebx
64aca937:	89 c7                	mov    %eax,%edi
64aca939:	01 de                	add    %ebx,%esi
64aca93b:	90                   	nop
64aca93c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64aca940:	0f b6 03             	movzbl (%ebx),%eax
64aca943:	89 3c 24             	mov    %edi,(%esp)
64aca946:	83 c3 01             	add    $0x1,%ebx
64aca949:	c7 44 24 04 1a 06 ad 	movl   $0x64ad061a,0x4(%esp)
64aca950:	64 
64aca951:	83 c7 02             	add    $0x2,%edi
64aca954:	89 44 24 08          	mov    %eax,0x8(%esp)
64aca958:	e8 c3 1a 00 00       	call   64acc420 <_sprintf>
64aca95d:	39 f3                	cmp    %esi,%ebx
64aca95f:	75 df                	jne    64aca940 <_bin2hex+0x30>
64aca961:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
64aca965:	01 ef                	add    %ebp,%edi
64aca967:	c6 07 00             	movb   $0x0,(%edi)
64aca96a:	83 c4 2c             	add    $0x2c,%esp
64aca96d:	89 e8                	mov    %ebp,%eax
64aca96f:	5b                   	pop    %ebx
64aca970:	5e                   	pop    %esi
64aca971:	5f                   	pop    %edi
64aca972:	5d                   	pop    %ebp
64aca973:	c3                   	ret
64aca974:	89 c7                	mov    %eax,%edi
64aca976:	eb ef                	jmp    64aca967 <_bin2hex+0x57>
64aca978:	90                   	nop
64aca979:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi

64aca980 <_version_compare>:
64aca980:	55                   	push   %ebp
64aca981:	57                   	push   %edi
64aca982:	56                   	push   %esi
64aca983:	53                   	push   %ebx
64aca984:	83 ec 2c             	sub    $0x2c,%esp
64aca987:	8b 44 24 40          	mov    0x40(%esp),%eax
64aca98b:	8b 6c 24 44          	mov    0x44(%esp),%ebp
64aca98f:	8d 7c 24 18          	lea    0x18(%esp),%edi
64aca993:	8d 74 24 1c          	lea    0x1c(%esp),%esi
64aca997:	c7 44 24 08 0a 00 00 	movl   $0xa,0x8(%esp)
64aca99e:	00 
64aca99f:	89 7c 24 04          	mov    %edi,0x4(%esp)
64aca9a3:	89 04 24             	mov    %eax,(%esp)
64aca9a6:	e8 25 1a 00 00       	call   64acc3d0 <_strtoul>
64aca9ab:	c7 44 24 08 0a 00 00 	movl   $0xa,0x8(%esp)
64aca9b2:	00 
64aca9b3:	89 c3                	mov    %eax,%ebx
64aca9b5:	89 74 24 04          	mov    %esi,0x4(%esp)
64aca9b9:	89 2c 24             	mov    %ebp,(%esp)
64aca9bc:	e8 0f 1a 00 00       	call   64acc3d0 <_strtoul>
64aca9c1:	39 c3                	cmp    %eax,%ebx
64aca9c3:	72 1b                	jb     64aca9e0 <_version_compare+0x60>
64aca9c5:	77 29                	ja     64aca9f0 <_version_compare+0x70>
64aca9c7:	8b 44 24 18          	mov    0x18(%esp),%eax
64aca9cb:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
64aca9cf:	80 38 00             	cmpb   $0x0,(%eax)
64aca9d2:	75 2c                	jne    64acaa00 <_version_compare+0x80>
64aca9d4:	80 7d 00 00          	cmpb   $0x0,0x0(%ebp)
64aca9d8:	74 34                	je     64acaa0e <_version_compare+0x8e>
64aca9da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64aca9e0:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
64aca9e5:	83 c4 2c             	add    $0x2c,%esp
64aca9e8:	5b                   	pop    %ebx
64aca9e9:	5e                   	pop    %esi
64aca9ea:	5f                   	pop    %edi
64aca9eb:	5d                   	pop    %ebp
64aca9ec:	c3                   	ret
64aca9ed:	8d 76 00             	lea    0x0(%esi),%esi
64aca9f0:	83 c4 2c             	add    $0x2c,%esp
64aca9f3:	b8 01 00 00 00       	mov    $0x1,%eax
64aca9f8:	5b                   	pop    %ebx
64aca9f9:	5e                   	pop    %esi
64aca9fa:	5f                   	pop    %edi
64aca9fb:	5d                   	pop    %ebp
64aca9fc:	c3                   	ret
64aca9fd:	8d 76 00             	lea    0x0(%esi),%esi
64acaa00:	80 7d 00 00          	cmpb   $0x0,0x0(%ebp)
64acaa04:	74 ea                	je     64aca9f0 <_version_compare+0x70>
64acaa06:	83 c0 01             	add    $0x1,%eax
64acaa09:	83 c5 01             	add    $0x1,%ebp
64acaa0c:	eb 89                	jmp    64aca997 <_version_compare+0x17>
64acaa0e:	31 c0                	xor    %eax,%eax
64acaa10:	eb d3                	jmp    64aca9e5 <_version_compare+0x65>
64acaa12:	90                   	nop
64acaa13:	90                   	nop
64acaa14:	90                   	nop
64acaa15:	90                   	nop
64acaa16:	90                   	nop
64acaa17:	90                   	nop
64acaa18:	90                   	nop
64acaa19:	90                   	nop
64acaa1a:	90                   	nop
64acaa1b:	90                   	nop
64acaa1c:	90                   	nop
64acaa1d:	90                   	nop
64acaa1e:	90                   	nop
64acaa1f:	90                   	nop

64acaa20 <_socksend>:
64acaa20:	83 ec 1c             	sub    $0x1c,%esp
64acaa23:	8b 44 24 28          	mov    0x28(%esp),%eax
64acaa27:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64acaa2e:	00 
64acaa2f:	89 44 24 08          	mov    %eax,0x8(%esp)
64acaa33:	8b 44 24 24          	mov    0x24(%esp),%eax
64acaa37:	89 44 24 04          	mov    %eax,0x4(%esp)
64acaa3b:	8b 44 24 20          	mov    0x20(%esp),%eax
64acaa3f:	89 04 24             	mov    %eax,(%esp)
64acaa42:	ff 15 10 54 ad 64    	call   *0x64ad5410
64acaa48:	83 ec 10             	sub    $0x10,%esp
64acaa4b:	83 c4 1c             	add    $0x1c,%esp
64acaa4e:	c3                   	ret
64acaa4f:	90                   	nop

64acaa50 <_sockrecv>:
64acaa50:	55                   	push   %ebp
64acaa51:	57                   	push   %edi
64acaa52:	56                   	push   %esi
64acaa53:	53                   	push   %ebx
64acaa54:	81 ec 3c 01 00 00    	sub    $0x13c,%esp
64acaa5a:	69 84 24 60 01 00 00 	imul   $0x3e8,0x160(%esp),%eax
64acaa61:	e8 03 00 00 
64acaa65:	8b 9c 24 50 01 00 00 	mov    0x150(%esp),%ebx
64acaa6c:	8d 74 24 2c          	lea    0x2c(%esp),%esi
64acaa70:	c7 44 24 2c 01 00 00 	movl   $0x1,0x2c(%esp)
64acaa77:	00 
64acaa78:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%esp)
64acaa7f:	00 
64acaa80:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64acaa87:	00 
64acaa88:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64acaa8f:	00 
64acaa90:	89 74 24 04          	mov    %esi,0x4(%esp)
64acaa94:	89 5c 24 30          	mov    %ebx,0x30(%esp)
64acaa98:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
64acaa9f:	89 44 24 28          	mov    %eax,0x28(%esp)
64acaaa3:	8d 44 24 24          	lea    0x24(%esp),%eax
64acaaa7:	89 44 24 10          	mov    %eax,0x10(%esp)
64acaaab:	ff 15 0c 54 ad 64    	call   *0x64ad540c
64acaab1:	83 ec 14             	sub    $0x14,%esp
64acaab4:	85 c0                	test   %eax,%eax
64acaab6:	0f 88 d4 00 00 00    	js     64acab90 <_sockrecv+0x140>
64acaabc:	0f 84 ae 00 00 00    	je     64acab70 <_sockrecv+0x120>
64acaac2:	89 74 24 04          	mov    %esi,0x4(%esp)
64acaac6:	89 1c 24             	mov    %ebx,(%esp)
64acaac9:	e8 72 07 00 00       	call   64acb240 <___WSAFDIsSet@8>
64acaace:	83 ec 08             	sub    $0x8,%esp
64acaad1:	85 c0                	test   %eax,%eax
64acaad3:	0f 84 97 00 00 00    	je     64acab70 <_sockrecv+0x120>
64acaad9:	8d 6c 24 20          	lea    0x20(%esp),%ebp
64acaadd:	c7 44 24 20 01 00 00 	movl   $0x1,0x20(%esp)
64acaae4:	00 
64acaae5:	c7 44 24 04 7e 66 04 	movl   $0x8004667e,0x4(%esp)
64acaaec:	80 
64acaaed:	89 1c 24             	mov    %ebx,(%esp)
64acaaf0:	8b 3d 04 54 ad 64    	mov    0x64ad5404,%edi
64acaaf6:	89 6c 24 08          	mov    %ebp,0x8(%esp)
64acaafa:	ff d7                	call   *%edi
64acaafc:	83 ec 0c             	sub    $0xc,%esp
64acaaff:	83 f8 ff             	cmp    $0xffffffff,%eax
64acab02:	74 7e                	je     64acab82 <_sockrecv+0x132>
64acab04:	8b 84 24 5c 01 00 00 	mov    0x15c(%esp),%eax
64acab0b:	89 1c 24             	mov    %ebx,(%esp)
64acab0e:	89 44 24 0c          	mov    %eax,0xc(%esp)
64acab12:	8b 84 24 58 01 00 00 	mov    0x158(%esp),%eax
64acab19:	89 44 24 08          	mov    %eax,0x8(%esp)
64acab1d:	8b 84 24 54 01 00 00 	mov    0x154(%esp),%eax
64acab24:	89 44 24 04          	mov    %eax,0x4(%esp)
64acab28:	ff 15 08 54 ad 64    	call   *0x64ad5408
64acab2e:	83 ec 10             	sub    $0x10,%esp
64acab31:	89 c6                	mov    %eax,%esi
64acab33:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
64acab3a:	00 
64acab3b:	89 6c 24 08          	mov    %ebp,0x8(%esp)
64acab3f:	c7 44 24 04 7e 66 04 	movl   $0x8004667e,0x4(%esp)
64acab46:	80 
64acab47:	89 1c 24             	mov    %ebx,(%esp)
64acab4a:	ff d7                	call   *%edi
64acab4c:	83 ec 0c             	sub    $0xc,%esp
64acab4f:	83 f8 ff             	cmp    $0xffffffff,%eax
64acab52:	b8 f3 ff ff ff       	mov    $0xfffffff3,%eax
64acab57:	0f 44 f0             	cmove  %eax,%esi
64acab5a:	81 c4 3c 01 00 00    	add    $0x13c,%esp
64acab60:	89 f0                	mov    %esi,%eax
64acab62:	5b                   	pop    %ebx
64acab63:	5e                   	pop    %esi
64acab64:	5f                   	pop    %edi
64acab65:	5d                   	pop    %ebp
64acab66:	c3                   	ret
64acab67:	89 f6                	mov    %esi,%esi
64acab69:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acab70:	81 c4 3c 01 00 00    	add    $0x13c,%esp
64acab76:	be f5 ff ff ff       	mov    $0xfffffff5,%esi
64acab7b:	5b                   	pop    %ebx
64acab7c:	89 f0                	mov    %esi,%eax
64acab7e:	5e                   	pop    %esi
64acab7f:	5f                   	pop    %edi
64acab80:	5d                   	pop    %ebp
64acab81:	c3                   	ret
64acab82:	be f4 ff ff ff       	mov    $0xfffffff4,%esi
64acab87:	eb d1                	jmp    64acab5a <_sockrecv+0x10a>
64acab89:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64acab90:	be f6 ff ff ff       	mov    $0xfffffff6,%esi
64acab95:	eb c3                	jmp    64acab5a <_sockrecv+0x10a>
64acab97:	89 f6                	mov    %esi,%esi
64acab99:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64acaba0 <_sockclose>:
64acaba0:	83 ec 1c             	sub    $0x1c,%esp
64acaba3:	8b 44 24 20          	mov    0x20(%esp),%eax
64acaba7:	89 04 24             	mov    %eax,(%esp)
64acabaa:	ff 15 ec 53 ad 64    	call   *0x64ad53ec
64acabb0:	83 ec 04             	sub    $0x4,%esp
64acabb3:	83 c4 1c             	add    $0x1c,%esp
64acabb6:	ff 25 e0 53 ad 64    	jmp    *0x64ad53e0
64acabbc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64acabc0 <_tcpopen>:
64acabc0:	53                   	push   %ebx
64acabc1:	81 ec b8 01 00 00    	sub    $0x1b8,%esp
64acabc7:	8d 44 24 20          	lea    0x20(%esp),%eax
64acabcb:	c7 04 24 02 02 00 00 	movl   $0x202,(%esp)
64acabd2:	89 44 24 04          	mov    %eax,0x4(%esp)
64acabd6:	ff 15 e4 53 ad 64    	call   *0x64ad53e4
64acabdc:	83 ec 08             	sub    $0x8,%esp
64acabdf:	85 c0                	test   %eax,%eax
64acabe1:	0f 85 c9 00 00 00    	jne    64acacb0 <_tcpopen+0xf0>
64acabe7:	c7 44 24 08 06 00 00 	movl   $0x6,0x8(%esp)
64acabee:	00 
64acabef:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
64acabf6:	00 
64acabf7:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
64acabfe:	ff 15 14 54 ad 64    	call   *0x64ad5414
64acac04:	83 ec 0c             	sub    $0xc,%esp
64acac07:	83 f8 ff             	cmp    $0xffffffff,%eax
64acac0a:	89 c3                	mov    %eax,%ebx
64acac0c:	0f 84 ae 00 00 00    	je     64acacc0 <_tcpopen+0x100>
64acac12:	8b 84 24 c0 01 00 00 	mov    0x1c0(%esp),%eax
64acac19:	89 04 24             	mov    %eax,(%esp)
64acac1c:	ff 15 f4 53 ad 64    	call   *0x64ad53f4
64acac22:	83 ec 04             	sub    $0x4,%esp
64acac25:	85 c0                	test   %eax,%eax
64acac27:	0f 84 b3 00 00 00    	je     64acace0 <_tcpopen+0x120>
64acac2d:	8b 40 0c             	mov    0xc(%eax),%eax
64acac30:	8b 00                	mov    (%eax),%eax
64acac32:	8b 00                	mov    (%eax),%eax
64acac34:	89 04 24             	mov    %eax,(%esp)
64acac37:	ff 15 00 54 ad 64    	call   *0x64ad5400
64acac3d:	83 ec 04             	sub    $0x4,%esp
64acac40:	89 04 24             	mov    %eax,(%esp)
64acac43:	ff 15 fc 53 ad 64    	call   *0x64ad53fc
64acac49:	83 ec 04             	sub    $0x4,%esp
64acac4c:	83 f8 ff             	cmp    $0xffffffff,%eax
64acac4f:	74 7f                	je     64acacd0 <_tcpopen+0x110>
64acac51:	89 44 24 14          	mov    %eax,0x14(%esp)
64acac55:	b8 02 00 00 00       	mov    $0x2,%eax
64acac5a:	66 89 44 24 10       	mov    %ax,0x10(%esp)
64acac5f:	0f b7 84 24 c4 01 00 	movzwl 0x1c4(%esp),%eax
64acac66:	00 
64acac67:	89 04 24             	mov    %eax,(%esp)
64acac6a:	ff 15 f8 53 ad 64    	call   *0x64ad53f8
64acac70:	83 ec 04             	sub    $0x4,%esp
64acac73:	66 89 44 24 12       	mov    %ax,0x12(%esp)
64acac78:	8d 44 24 10          	lea    0x10(%esp),%eax
64acac7c:	89 1c 24             	mov    %ebx,(%esp)
64acac7f:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
64acac86:	00 
64acac87:	89 44 24 04          	mov    %eax,0x4(%esp)
64acac8b:	ff 15 f0 53 ad 64    	call   *0x64ad53f0
64acac91:	83 ec 0c             	sub    $0xc,%esp
64acac94:	83 f8 ff             	cmp    $0xffffffff,%eax
64acac97:	b8 fb ff ff ff       	mov    $0xfffffffb,%eax
64acac9c:	0f 44 d8             	cmove  %eax,%ebx
64acac9f:	81 c4 b8 01 00 00    	add    $0x1b8,%esp
64acaca5:	89 d8                	mov    %ebx,%eax
64acaca7:	5b                   	pop    %ebx
64acaca8:	c3                   	ret
64acaca9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64acacb0:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
64acacb5:	eb e8                	jmp    64acac9f <_tcpopen+0xdf>
64acacb7:	89 f6                	mov    %esi,%esi
64acacb9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acacc0:	bb fe ff ff ff       	mov    $0xfffffffe,%ebx
64acacc5:	eb d8                	jmp    64acac9f <_tcpopen+0xdf>
64acacc7:	89 f6                	mov    %esi,%esi
64acacc9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acacd0:	bb fc ff ff ff       	mov    $0xfffffffc,%ebx
64acacd5:	eb c8                	jmp    64acac9f <_tcpopen+0xdf>
64acacd7:	89 f6                	mov    %esi,%esi
64acacd9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acace0:	bb fd ff ff ff       	mov    $0xfffffffd,%ebx
64acace5:	eb b8                	jmp    64acac9f <_tcpopen+0xdf>
64acace7:	89 f6                	mov    %esi,%esi
64acace9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64acacf0 <_tcpsend>:
64acacf0:	57                   	push   %edi
64acacf1:	56                   	push   %esi
64acacf2:	53                   	push   %ebx
64acacf3:	83 ec 20             	sub    $0x20,%esp
64acacf6:	8b 44 24 34          	mov    0x34(%esp),%eax
64acacfa:	8b 74 24 40          	mov    0x40(%esp),%esi
64acacfe:	89 44 24 04          	mov    %eax,0x4(%esp)
64acad02:	8b 44 24 30          	mov    0x30(%esp),%eax
64acad06:	89 04 24             	mov    %eax,(%esp)
64acad09:	e8 b2 fe ff ff       	call   64acabc0 <_tcpopen>
64acad0e:	85 c0                	test   %eax,%eax
64acad10:	89 c3                	mov    %eax,%ebx
64acad12:	78 63                	js     64acad77 <_tcpsend+0x87>
64acad14:	89 c7                	mov    %eax,%edi
64acad16:	8b 44 24 3c          	mov    0x3c(%esp),%eax
64acad1a:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64acad21:	00 
64acad22:	89 1c 24             	mov    %ebx,(%esp)
64acad25:	89 44 24 08          	mov    %eax,0x8(%esp)
64acad29:	8b 44 24 38          	mov    0x38(%esp),%eax
64acad2d:	89 44 24 04          	mov    %eax,0x4(%esp)
64acad31:	ff 15 10 54 ad 64    	call   *0x64ad5410
64acad37:	83 ec 10             	sub    $0x10,%esp
64acad3a:	85 f6                	test   %esi,%esi
64acad3c:	74 42                	je     64acad80 <_tcpsend+0x90>
64acad3e:	a1 20 d1 ac 64       	mov    0x64acd120,%eax
64acad43:	89 1c 24             	mov    %ebx,(%esp)
64acad46:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64acad4d:	00 
64acad4e:	89 74 24 04          	mov    %esi,0x4(%esp)
64acad52:	89 44 24 10          	mov    %eax,0x10(%esp)
64acad56:	8b 44 24 44          	mov    0x44(%esp),%eax
64acad5a:	89 44 24 08          	mov    %eax,0x8(%esp)
64acad5e:	e8 ed fc ff ff       	call   64acaa50 <_sockrecv>
64acad63:	89 c3                	mov    %eax,%ebx
64acad65:	89 3c 24             	mov    %edi,(%esp)
64acad68:	ff 15 ec 53 ad 64    	call   *0x64ad53ec
64acad6e:	83 ec 04             	sub    $0x4,%esp
64acad71:	ff 15 e0 53 ad 64    	call   *0x64ad53e0
64acad77:	83 c4 20             	add    $0x20,%esp
64acad7a:	89 d8                	mov    %ebx,%eax
64acad7c:	5b                   	pop    %ebx
64acad7d:	5e                   	pop    %esi
64acad7e:	5f                   	pop    %edi
64acad7f:	c3                   	ret
64acad80:	89 c3                	mov    %eax,%ebx
64acad82:	eb e1                	jmp    64acad65 <_tcpsend+0x75>
64acad84:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64acad8a:	8d bf 00 00 00 00    	lea    0x0(%edi),%edi

64acad90 <_httpresponse>:
64acad90:	57                   	push   %edi
64acad91:	56                   	push   %esi
64acad92:	53                   	push   %ebx
64acad93:	83 ec 10             	sub    $0x10,%esp
64acad96:	8b 5c 24 20          	mov    0x20(%esp),%ebx
64acad9a:	8b 74 24 24          	mov    0x24(%esp),%esi
64acad9e:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
64acada2:	85 db                	test   %ebx,%ebx
64acada4:	74 68                	je     64acae0e <_httpresponse+0x7e>
64acada6:	85 f6                	test   %esi,%esi
64acada8:	7e 64                	jle    64acae0e <_httpresponse+0x7e>
64acadaa:	c6 04 33 00          	movb   $0x0,(%ebx,%esi,1)
64acadae:	c7 44 24 04 20 06 ad 	movl   $0x64ad0620,0x4(%esp)
64acadb5:	64 
64acadb6:	89 1c 24             	mov    %ebx,(%esp)
64acadb9:	e8 22 16 00 00       	call   64acc3e0 <_strstr>
64acadbe:	85 c0                	test   %eax,%eax
64acadc0:	89 07                	mov    %eax,(%edi)
64acadc2:	74 14                	je     64acadd8 <_httpresponse+0x48>
64acadc4:	c6 00 00             	movb   $0x0,(%eax)
64acadc7:	8b 07                	mov    (%edi),%eax
64acadc9:	83 c0 04             	add    $0x4,%eax
64acadcc:	89 07                	mov    %eax,(%edi)
64acadce:	29 d8                	sub    %ebx,%eax
64acadd0:	29 c6                	sub    %eax,%esi
64acadd2:	8b 44 24 30          	mov    0x30(%esp),%eax
64acadd6:	89 30                	mov    %esi,(%eax)
64acadd8:	c7 44 24 04 25 06 ad 	movl   $0x64ad0625,0x4(%esp)
64acaddf:	64 
64acade0:	89 1c 24             	mov    %ebx,(%esp)
64acade3:	e8 f0 15 00 00       	call   64acc3d8 <_strtok>
64acade8:	c7 44 24 04 25 06 ad 	movl   $0x64ad0625,0x4(%esp)
64acadef:	64 
64acadf0:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
64acadf7:	e8 dc 15 00 00       	call   64acc3d8 <_strtok>
64acadfc:	85 c0                	test   %eax,%eax
64acadfe:	74 0e                	je     64acae0e <_httpresponse+0x7e>
64acae00:	89 04 24             	mov    %eax,(%esp)
64acae03:	e8 58 16 00 00       	call   64acc460 <_atoi>
64acae08:	8b 54 24 28          	mov    0x28(%esp),%edx
64acae0c:	89 02                	mov    %eax,(%edx)
64acae0e:	83 c4 10             	add    $0x10,%esp
64acae11:	5b                   	pop    %ebx
64acae12:	5e                   	pop    %esi
64acae13:	5f                   	pop    %edi
64acae14:	c3                   	ret
64acae15:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64acae19:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64acae20 <_httpget>:
64acae20:	55                   	push   %ebp
64acae21:	57                   	push   %edi
64acae22:	b9 0a 00 00 00       	mov    $0xa,%ecx
64acae27:	56                   	push   %esi
64acae28:	53                   	push   %ebx
64acae29:	81 ec 0c 06 00 00    	sub    $0x60c,%esp
64acae2f:	8b 84 24 20 06 00 00 	mov    0x620(%esp),%eax
64acae36:	8d bc 24 00 02 00 00 	lea    0x200(%esp),%edi
64acae3d:	c7 44 24 52 47 45 54 	movl   $0x20544547,0x52(%esp)
64acae44:	20 
64acae45:	c7 44 24 56 25 73 20 	movl   $0x48207325,0x56(%esp)
64acae4c:	48 
64acae4d:	c7 44 24 5a 54 54 50 	movl   $0x2f505454,0x5a(%esp)
64acae54:	2f 
64acae55:	89 fd                	mov    %edi,%ebp
64acae57:	c7 44 24 5e 31 2e 31 	movl   $0xd312e31,0x5e(%esp)
64acae5e:	0d 
64acae5f:	c7 44 24 62 0a 48 6f 	movl   $0x736f480a,0x62(%esp)
64acae66:	73 
64acae67:	89 44 24 10          	mov    %eax,0x10(%esp)
64acae6b:	8b 84 24 24 06 00 00 	mov    0x624(%esp),%eax
64acae72:	c7 44 24 66 74 3a 20 	movl   $0x25203a74,0x66(%esp)
64acae79:	25 
64acae7a:	c7 44 24 6a 73 0d 0a 	movl   $0xd0a0d73,0x6a(%esp)
64acae81:	0d 
64acae82:	66 89 4c 24 6e       	mov    %cx,0x6e(%esp)
64acae87:	c7 44 24 04 00 04 00 	movl   $0x400,0x4(%esp)
64acae8e:	00 
64acae8f:	89 44 24 0c          	mov    %eax,0xc(%esp)
64acae93:	8d 44 24 52          	lea    0x52(%esp),%eax
64acae97:	89 3c 24             	mov    %edi,(%esp)
64acae9a:	89 44 24 08          	mov    %eax,0x8(%esp)
64acae9e:	ff 15 74 53 ad 64    	call   *0x64ad5374
64acaea4:	8b 55 00             	mov    0x0(%ebp),%edx
64acaea7:	83 c5 04             	add    $0x4,%ebp
64acaeaa:	8d 82 ff fe fe fe    	lea    -0x1010101(%edx),%eax
64acaeb0:	f7 d2                	not    %edx
64acaeb2:	21 d0                	and    %edx,%eax
64acaeb4:	25 80 80 80 80       	and    $0x80808080,%eax
64acaeb9:	74 e9                	je     64acaea4 <_httpget+0x84>
64acaebb:	89 c2                	mov    %eax,%edx
64acaebd:	c7 04 24 02 02 00 00 	movl   $0x202,(%esp)
64acaec4:	c1 ea 10             	shr    $0x10,%edx
64acaec7:	a9 80 80 00 00       	test   $0x8080,%eax
64acaecc:	0f 44 c2             	cmove  %edx,%eax
64acaecf:	8d 55 02             	lea    0x2(%ebp),%edx
64acaed2:	89 c1                	mov    %eax,%ecx
64acaed4:	0f 44 ea             	cmove  %edx,%ebp
64acaed7:	00 c1                	add    %al,%cl
64acaed9:	8d 44 24 70          	lea    0x70(%esp),%eax
64acaedd:	83 dd 03             	sbb    $0x3,%ebp
64acaee0:	29 fd                	sub    %edi,%ebp
64acaee2:	89 44 24 04          	mov    %eax,0x4(%esp)
64acaee6:	ff 15 e4 53 ad 64    	call   *0x64ad53e4
64acaeec:	83 ec 08             	sub    $0x8,%esp
64acaeef:	85 c0                	test   %eax,%eax
64acaef1:	0f 85 c9 02 00 00    	jne    64acb1c0 <_httpget+0x3a0>
64acaef7:	c7 44 24 08 06 00 00 	movl   $0x6,0x8(%esp)
64acaefe:	00 
64acaeff:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
64acaf06:	00 
64acaf07:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
64acaf0e:	ff 15 14 54 ad 64    	call   *0x64ad5414
64acaf14:	83 ec 0c             	sub    $0xc,%esp
64acaf17:	83 f8 ff             	cmp    $0xffffffff,%eax
64acaf1a:	89 c3                	mov    %eax,%ebx
64acaf1c:	89 c6                	mov    %eax,%esi
64acaf1e:	0f 84 bc 02 00 00    	je     64acb1e0 <_httpget+0x3c0>
64acaf24:	8b 84 24 20 06 00 00 	mov    0x620(%esp),%eax
64acaf2b:	89 04 24             	mov    %eax,(%esp)
64acaf2e:	ff 15 f4 53 ad 64    	call   *0x64ad53f4
64acaf34:	83 ec 04             	sub    $0x4,%esp
64acaf37:	85 c0                	test   %eax,%eax
64acaf39:	0f 84 c1 02 00 00    	je     64acb200 <_httpget+0x3e0>
64acaf3f:	8b 40 0c             	mov    0xc(%eax),%eax
64acaf42:	8b 00                	mov    (%eax),%eax
64acaf44:	8b 00                	mov    (%eax),%eax
64acaf46:	89 04 24             	mov    %eax,(%esp)
64acaf49:	ff 15 00 54 ad 64    	call   *0x64ad5400
64acaf4f:	83 ec 04             	sub    $0x4,%esp
64acaf52:	89 04 24             	mov    %eax,(%esp)
64acaf55:	ff 15 fc 53 ad 64    	call   *0x64ad53fc
64acaf5b:	83 ec 04             	sub    $0x4,%esp
64acaf5e:	83 f8 ff             	cmp    $0xffffffff,%eax
64acaf61:	0f 84 89 02 00 00    	je     64acb1f0 <_httpget+0x3d0>
64acaf67:	ba 02 00 00 00       	mov    $0x2,%edx
64acaf6c:	89 44 24 44          	mov    %eax,0x44(%esp)
64acaf70:	c7 04 24 50 00 00 00 	movl   $0x50,(%esp)
64acaf77:	66 89 54 24 40       	mov    %dx,0x40(%esp)
64acaf7c:	ff 15 f8 53 ad 64    	call   *0x64ad53f8
64acaf82:	83 ec 04             	sub    $0x4,%esp
64acaf85:	66 89 44 24 42       	mov    %ax,0x42(%esp)
64acaf8a:	8d 44 24 40          	lea    0x40(%esp),%eax
64acaf8e:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
64acaf95:	00 
64acaf96:	89 1c 24             	mov    %ebx,(%esp)
64acaf99:	89 44 24 04          	mov    %eax,0x4(%esp)
64acaf9d:	ff 15 f0 53 ad 64    	call   *0x64ad53f0
64acafa3:	83 ec 0c             	sub    $0xc,%esp
64acafa6:	83 f8 ff             	cmp    $0xffffffff,%eax
64acafa9:	0f 84 71 02 00 00    	je     64acb220 <_httpget+0x400>
64acafaf:	85 db                	test   %ebx,%ebx
64acafb1:	0f 88 cf 01 00 00    	js     64acb186 <_httpget+0x366>
64acafb7:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64acafbe:	00 
64acafbf:	89 6c 24 08          	mov    %ebp,0x8(%esp)
64acafc3:	89 7c 24 04          	mov    %edi,0x4(%esp)
64acafc7:	89 1c 24             	mov    %ebx,(%esp)
64acafca:	ff 15 10 54 ad 64    	call   *0x64ad5410
64acafd0:	83 ec 10             	sub    $0x10,%esp
64acafd3:	89 c6                	mov    %eax,%esi
64acafd5:	8b 84 24 28 06 00 00 	mov    0x628(%esp),%eax
64acafdc:	85 c0                	test   %eax,%eax
64acafde:	0f 84 b4 01 00 00    	je     64acb198 <_httpget+0x378>
64acafe4:	8b 84 24 2c 06 00 00 	mov    0x62c(%esp),%eax
64acafeb:	89 5c 24 74          	mov    %ebx,0x74(%esp)
64acafef:	c7 44 24 70 01 00 00 	movl   $0x1,0x70(%esp)
64acaff6:	00 
64acaff7:	c7 44 24 40 00 00 00 	movl   $0x0,0x40(%esp)
64acaffe:	00 
64acafff:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64acb006:	00 
64acb007:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
64acb00e:	00 
64acb00f:	8d 70 ff             	lea    -0x1(%eax),%esi
64acb012:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
64acb019:	69 05 20 d1 ac 64 e8 	imul   $0x3e8,0x64acd120,%eax
64acb020:	03 00 00 
64acb023:	89 44 24 44          	mov    %eax,0x44(%esp)
64acb027:	8d 44 24 40          	lea    0x40(%esp),%eax
64acb02b:	89 44 24 10          	mov    %eax,0x10(%esp)
64acb02f:	8d 44 24 70          	lea    0x70(%esp),%eax
64acb033:	89 44 24 04          	mov    %eax,0x4(%esp)
64acb037:	ff 15 0c 54 ad 64    	call   *0x64ad540c
64acb03d:	83 ec 14             	sub    $0x14,%esp
64acb040:	85 c0                	test   %eax,%eax
64acb042:	0f 88 e2 01 00 00    	js     64acb22a <_httpget+0x40a>
64acb048:	0f 84 82 01 00 00    	je     64acb1d0 <_httpget+0x3b0>
64acb04e:	8d 44 24 70          	lea    0x70(%esp),%eax
64acb052:	89 1c 24             	mov    %ebx,(%esp)
64acb055:	89 44 24 04          	mov    %eax,0x4(%esp)
64acb059:	e8 e2 01 00 00       	call   64acb240 <___WSAFDIsSet@8>
64acb05e:	83 ec 08             	sub    $0x8,%esp
64acb061:	85 c0                	test   %eax,%eax
64acb063:	0f 84 67 01 00 00    	je     64acb1d0 <_httpget+0x3b0>
64acb069:	8d 6c 24 3c          	lea    0x3c(%esp),%ebp
64acb06d:	c7 44 24 3c 01 00 00 	movl   $0x1,0x3c(%esp)
64acb074:	00 
64acb075:	c7 44 24 04 7e 66 04 	movl   $0x8004667e,0x4(%esp)
64acb07c:	80 
64acb07d:	89 1c 24             	mov    %ebx,(%esp)
64acb080:	8b 3d 04 54 ad 64    	mov    0x64ad5404,%edi
64acb086:	89 6c 24 08          	mov    %ebp,0x8(%esp)
64acb08a:	ff d7                	call   *%edi
64acb08c:	83 ec 0c             	sub    $0xc,%esp
64acb08f:	83 f8 ff             	cmp    $0xffffffff,%eax
64acb092:	0f 84 78 01 00 00    	je     64acb210 <_httpget+0x3f0>
64acb098:	8b 84 24 28 06 00 00 	mov    0x628(%esp),%eax
64acb09f:	89 74 24 08          	mov    %esi,0x8(%esp)
64acb0a3:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
64acb0aa:	00 
64acb0ab:	89 1c 24             	mov    %ebx,(%esp)
64acb0ae:	89 44 24 04          	mov    %eax,0x4(%esp)
64acb0b2:	ff 15 08 54 ad 64    	call   *0x64ad5408
64acb0b8:	83 ec 10             	sub    $0x10,%esp
64acb0bb:	89 c6                	mov    %eax,%esi
64acb0bd:	c7 44 24 3c 00 00 00 	movl   $0x0,0x3c(%esp)
64acb0c4:	00 
64acb0c5:	89 6c 24 08          	mov    %ebp,0x8(%esp)
64acb0c9:	c7 44 24 04 7e 66 04 	movl   $0x8004667e,0x4(%esp)
64acb0d0:	80 
64acb0d1:	89 1c 24             	mov    %ebx,(%esp)
64acb0d4:	ff d7                	call   *%edi
64acb0d6:	83 ec 0c             	sub    $0xc,%esp
64acb0d9:	83 f8 ff             	cmp    $0xffffffff,%eax
64acb0dc:	0f 84 b1 00 00 00    	je     64acb193 <_httpget+0x373>
64acb0e2:	89 1c 24             	mov    %ebx,(%esp)
64acb0e5:	ff 15 ec 53 ad 64    	call   *0x64ad53ec
64acb0eb:	83 ec 04             	sub    $0x4,%esp
64acb0ee:	ff 15 e0 53 ad 64    	call   *0x64ad53e0
64acb0f4:	85 f6                	test   %esi,%esi
64acb0f6:	0f 8e 8a 00 00 00    	jle    64acb186 <_httpget+0x366>
64acb0fc:	8b 84 24 28 06 00 00 	mov    0x628(%esp),%eax
64acb103:	c6 04 30 00          	movb   $0x0,(%eax,%esi,1)
64acb107:	c7 44 24 04 20 06 ad 	movl   $0x64ad0620,0x4(%esp)
64acb10e:	64 
64acb10f:	89 04 24             	mov    %eax,(%esp)
64acb112:	e8 c9 12 00 00       	call   64acc3e0 <_strstr>
64acb117:	8b 8c 24 34 06 00 00 	mov    0x634(%esp),%ecx
64acb11e:	85 c0                	test   %eax,%eax
64acb120:	89 01                	mov    %eax,(%ecx)
64acb122:	74 22                	je     64acb146 <_httpget+0x326>
64acb124:	c6 00 00             	movb   $0x0,(%eax)
64acb127:	8b 01                	mov    (%ecx),%eax
64acb129:	89 f2                	mov    %esi,%edx
64acb12b:	89 44 24 2c          	mov    %eax,0x2c(%esp)
64acb12f:	83 c0 04             	add    $0x4,%eax
64acb132:	89 01                	mov    %eax,(%ecx)
64acb134:	2b 84 24 28 06 00 00 	sub    0x628(%esp),%eax
64acb13b:	29 c2                	sub    %eax,%edx
64acb13d:	8b 84 24 38 06 00 00 	mov    0x638(%esp),%eax
64acb144:	89 10                	mov    %edx,(%eax)
64acb146:	8b 84 24 28 06 00 00 	mov    0x628(%esp),%eax
64acb14d:	c7 44 24 04 25 06 ad 	movl   $0x64ad0625,0x4(%esp)
64acb154:	64 
64acb155:	89 04 24             	mov    %eax,(%esp)
64acb158:	e8 7b 12 00 00       	call   64acc3d8 <_strtok>
64acb15d:	c7 44 24 04 25 06 ad 	movl   $0x64ad0625,0x4(%esp)
64acb164:	64 
64acb165:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
64acb16c:	e8 67 12 00 00       	call   64acc3d8 <_strtok>
64acb171:	85 c0                	test   %eax,%eax
64acb173:	74 11                	je     64acb186 <_httpget+0x366>
64acb175:	89 04 24             	mov    %eax,(%esp)
64acb178:	e8 e3 12 00 00       	call   64acc460 <_atoi>
64acb17d:	8b 94 24 30 06 00 00 	mov    0x630(%esp),%edx
64acb184:	89 02                	mov    %eax,(%edx)
64acb186:	81 c4 0c 06 00 00    	add    $0x60c,%esp
64acb18c:	89 f0                	mov    %esi,%eax
64acb18e:	5b                   	pop    %ebx
64acb18f:	5e                   	pop    %esi
64acb190:	5f                   	pop    %edi
64acb191:	5d                   	pop    %ebp
64acb192:	c3                   	ret
64acb193:	be f3 ff ff ff       	mov    $0xfffffff3,%esi
64acb198:	89 1c 24             	mov    %ebx,(%esp)
64acb19b:	ff 15 ec 53 ad 64    	call   *0x64ad53ec
64acb1a1:	83 ec 04             	sub    $0x4,%esp
64acb1a4:	ff 15 e0 53 ad 64    	call   *0x64ad53e0
64acb1aa:	81 c4 0c 06 00 00    	add    $0x60c,%esp
64acb1b0:	89 f0                	mov    %esi,%eax
64acb1b2:	5b                   	pop    %ebx
64acb1b3:	5e                   	pop    %esi
64acb1b4:	5f                   	pop    %edi
64acb1b5:	5d                   	pop    %ebp
64acb1b6:	c3                   	ret
64acb1b7:	89 f6                	mov    %esi,%esi
64acb1b9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acb1c0:	be ff ff ff ff       	mov    $0xffffffff,%esi
64acb1c5:	eb bf                	jmp    64acb186 <_httpget+0x366>
64acb1c7:	89 f6                	mov    %esi,%esi
64acb1c9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acb1d0:	be f5 ff ff ff       	mov    $0xfffffff5,%esi
64acb1d5:	eb c1                	jmp    64acb198 <_httpget+0x378>
64acb1d7:	89 f6                	mov    %esi,%esi
64acb1d9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acb1e0:	be fe ff ff ff       	mov    $0xfffffffe,%esi
64acb1e5:	eb 9f                	jmp    64acb186 <_httpget+0x366>
64acb1e7:	89 f6                	mov    %esi,%esi
64acb1e9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acb1f0:	be fc ff ff ff       	mov    $0xfffffffc,%esi
64acb1f5:	eb 8f                	jmp    64acb186 <_httpget+0x366>
64acb1f7:	89 f6                	mov    %esi,%esi
64acb1f9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acb200:	be fd ff ff ff       	mov    $0xfffffffd,%esi
64acb205:	e9 7c ff ff ff       	jmp    64acb186 <_httpget+0x366>
64acb20a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64acb210:	be f4 ff ff ff       	mov    $0xfffffff4,%esi
64acb215:	eb 81                	jmp    64acb198 <_httpget+0x378>
64acb217:	89 f6                	mov    %esi,%esi
64acb219:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acb220:	be fb ff ff ff       	mov    $0xfffffffb,%esi
64acb225:	e9 5c ff ff ff       	jmp    64acb186 <_httpget+0x366>
64acb22a:	be f6 ff ff ff       	mov    $0xfffffff6,%esi
64acb22f:	e9 64 ff ff ff       	jmp    64acb198 <_httpget+0x378>
64acb234:	90                   	nop
64acb235:	90                   	nop
64acb236:	90                   	nop
64acb237:	90                   	nop
64acb238:	90                   	nop
64acb239:	90                   	nop
64acb23a:	90                   	nop
64acb23b:	90                   	nop
64acb23c:	90                   	nop
64acb23d:	90                   	nop
64acb23e:	90                   	nop
64acb23f:	90                   	nop

64acb240 <___WSAFDIsSet@8>:
64acb240:	ff 25 e8 53 ad 64    	jmp    *0x64ad53e8
64acb246:	90                   	nop
64acb247:	90                   	nop

64acb248 <_GetAdaptersInfo@8>:
64acb248:	ff 25 f0 52 ad 64    	jmp    *0x64ad52f0
64acb24e:	90                   	nop
64acb24f:	90                   	nop

64acb250 <_ruby_xrealloc>:
64acb250:	ff 25 4c 55 ad 64    	jmp    *0x64ad554c
64acb256:	90                   	nop
64acb257:	90                   	nop

64acb258 <_ruby_xmalloc2>:
64acb258:	ff 25 48 55 ad 64    	jmp    *0x64ad5548
64acb25e:	90                   	nop
64acb25f:	90                   	nop

64acb260 <_ruby_xmalloc>:
64acb260:	ff 25 44 55 ad 64    	jmp    *0x64ad5544
64acb266:	90                   	nop
64acb267:	90                   	nop

64acb268 <_ruby_xfree>:
64acb268:	ff 25 40 55 ad 64    	jmp    *0x64ad5540
64acb26e:	90                   	nop
64acb26f:	90                   	nop

64acb270 <_ruby_xcalloc>:
64acb270:	ff 25 3c 55 ad 64    	jmp    *0x64ad553c
64acb276:	90                   	nop
64acb277:	90                   	nop

64acb278 <_ruby_vsnprintf>:
64acb278:	ff 25 38 55 ad 64    	jmp    *0x64ad5538
64acb27e:	90                   	nop
64acb27f:	90                   	nop

64acb280 <_ruby_stop>:
64acb280:	ff 25 30 55 ad 64    	jmp    *0x64ad5530
64acb286:	90                   	nop
64acb287:	90                   	nop

64acb288 <_rb_w32_uopen>:
64acb288:	ff 25 2c 55 ad 64    	jmp    *0x64ad552c
64acb28e:	90                   	nop
64acb28f:	90                   	nop

64acb290 <_rb_w32_read>:
64acb290:	ff 25 28 55 ad 64    	jmp    *0x64ad5528
64acb296:	90                   	nop
64acb297:	90                   	nop

64acb298 <_rb_w32_open>:
64acb298:	ff 25 24 55 ad 64    	jmp    *0x64ad5524
64acb29e:	90                   	nop
64acb29f:	90                   	nop

64acb2a0 <_rb_w32_close>:
64acb2a0:	ff 25 20 55 ad 64    	jmp    *0x64ad5520
64acb2a6:	90                   	nop
64acb2a7:	90                   	nop

64acb2a8 <_rb_usascii_encoding>:
64acb2a8:	ff 25 1c 55 ad 64    	jmp    *0x64ad551c
64acb2ae:	90                   	nop
64acb2af:	90                   	nop

64acb2b0 <_rb_uint2big>:
64acb2b0:	ff 25 18 55 ad 64    	jmp    *0x64ad5518
64acb2b6:	90                   	nop
64acb2b7:	90                   	nop

64acb2b8 <_rb_thread_current>:
64acb2b8:	ff 25 14 55 ad 64    	jmp    *0x64ad5514
64acb2be:	90                   	nop
64acb2bf:	90                   	nop

64acb2c0 <_rb_struct_alloc_noinit>:
64acb2c0:	ff 25 10 55 ad 64    	jmp    *0x64ad5510
64acb2c6:	90                   	nop
64acb2c7:	90                   	nop

64acb2c8 <_rb_string_value_cstr>:
64acb2c8:	ff 25 0c 55 ad 64    	jmp    *0x64ad550c
64acb2ce:	90                   	nop
64acb2cf:	90                   	nop

64acb2d0 <_rb_str_new_cstr>:
64acb2d0:	ff 25 08 55 ad 64    	jmp    *0x64ad5508
64acb2d6:	90                   	nop
64acb2d7:	90                   	nop

64acb2d8 <_rb_sourcefile>:
64acb2d8:	ff 25 04 55 ad 64    	jmp    *0x64ad5504
64acb2de:	90                   	nop
64acb2df:	90                   	nop

64acb2e0 <_rb_set_end_proc>:
64acb2e0:	ff 25 00 55 ad 64    	jmp    *0x64ad5500
64acb2e6:	90                   	nop
64acb2e7:	90                   	nop

64acb2e8 <_rb_rational_new>:
64acb2e8:	ff 25 fc 54 ad 64    	jmp    *0x64ad54fc
64acb2ee:	90                   	nop
64acb2ef:	90                   	nop

64acb2f0 <_rb_raise>:
64acb2f0:	ff 25 f8 54 ad 64    	jmp    *0x64ad54f8
64acb2f6:	90                   	nop
64acb2f7:	90                   	nop

64acb2f8 <_rb_obj_setup>:
64acb2f8:	ff 25 f4 54 ad 64    	jmp    *0x64ad54f4
64acb2fe:	90                   	nop
64acb2ff:	90                   	nop

64acb300 <_rb_obj_alloc>:
64acb300:	ff 25 f0 54 ad 64    	jmp    *0x64ad54f0
64acb306:	90                   	nop
64acb307:	90                   	nop

64acb308 <_rb_node_init>:
64acb308:	ff 25 ec 54 ad 64    	jmp    *0x64ad54ec
64acb30e:	90                   	nop
64acb30f:	90                   	nop

64acb310 <_rb_newobj>:
64acb310:	ff 25 e8 54 ad 64    	jmp    *0x64ad54e8
64acb316:	90                   	nop
64acb317:	90                   	nop

64acb318 <_rb_keyword_given_p>:
64acb318:	ff 25 e4 54 ad 64    	jmp    *0x64ad54e4
64acb31e:	90                   	nop
64acb31f:	90                   	nop

64acb320 <_rb_ivar_set>:
64acb320:	ff 25 e0 54 ad 64    	jmp    *0x64ad54e0
64acb326:	90                   	nop
64acb327:	90                   	nop

64acb328 <_rb_iseq_new>:
64acb328:	ff 25 dc 54 ad 64    	jmp    *0x64ad54dc
64acb32e:	90                   	nop
64acb32f:	90                   	nop

64acb330 <_rb_iseq_eval>:
64acb330:	ff 25 d8 54 ad 64    	jmp    *0x64ad54d8
64acb336:	90                   	nop
64acb337:	90                   	nop

64acb338 <_rb_intern3>:
64acb338:	ff 25 d4 54 ad 64    	jmp    *0x64ad54d4
64acb33e:	90                   	nop
64acb33f:	90                   	nop

64acb340 <_rb_intern2>:
64acb340:	ff 25 d0 54 ad 64    	jmp    *0x64ad54d0
64acb346:	90                   	nop
64acb347:	90                   	nop

64acb348 <_rb_intern>:
64acb348:	ff 25 cc 54 ad 64    	jmp    *0x64ad54cc
64acb34e:	90                   	nop
64acb34f:	90                   	nop

64acb350 <_rb_imemo_new>:
64acb350:	ff 25 c8 54 ad 64    	jmp    *0x64ad54c8
64acb356:	90                   	nop
64acb357:	90                   	nop

64acb358 <_rb_id2sym>:
64acb358:	ff 25 c4 54 ad 64    	jmp    *0x64ad54c4
64acb35e:	90                   	nop
64acb35f:	90                   	nop

64acb360 <_rb_hash_new>:
64acb360:	ff 25 c0 54 ad 64    	jmp    *0x64ad54c0
64acb366:	90                   	nop
64acb367:	90                   	nop

64acb368 <_rb_hash_aset>:
64acb368:	ff 25 bc 54 ad 64    	jmp    *0x64ad54bc
64acb36e:	90                   	nop
64acb36f:	90                   	nop

64acb370 <_rb_hash_aref>:
64acb370:	ff 25 b8 54 ad 64    	jmp    *0x64ad54b8
64acb376:	90                   	nop
64acb377:	90                   	nop

64acb378 <_rb_global_entry>:
64acb378:	ff 25 b4 54 ad 64    	jmp    *0x64ad54b4
64acb37e:	90                   	nop
64acb37f:	90                   	nop

64acb380 <_rb_gc_writebarrier_unprotect>:
64acb380:	ff 25 b0 54 ad 64    	jmp    *0x64ad54b0
64acb386:	90                   	nop
64acb387:	90                   	nop

64acb388 <_rb_gc_writebarrier>:
64acb388:	ff 25 ac 54 ad 64    	jmp    *0x64ad54ac
64acb38e:	90                   	nop
64acb38f:	90                   	nop

64acb390 <_rb_gc_register_address>:
64acb390:	ff 25 a8 54 ad 64    	jmp    *0x64ad54a8
64acb396:	90                   	nop
64acb397:	90                   	nop

64acb398 <_rb_funcallv_with_cc>:
64acb398:	ff 25 a4 54 ad 64    	jmp    *0x64ad54a4
64acb39e:	90                   	nop
64acb39f:	90                   	nop

64acb3a0 <_rb_fstring_new>:
64acb3a0:	ff 25 a0 54 ad 64    	jmp    *0x64ad54a0
64acb3a6:	90                   	nop
64acb3a7:	90                   	nop

64acb3a8 <_rb_free_tmp_buffer>:
64acb3a8:	ff 25 9c 54 ad 64    	jmp    *0x64ad549c
64acb3ae:	90                   	nop
64acb3af:	90                   	nop

64acb3b0 <_rb_float_new_in_heap>:
64acb3b0:	ff 25 98 54 ad 64    	jmp    *0x64ad5498
64acb3b6:	90                   	nop
64acb3b7:	90                   	nop

64acb3b8 <_rb_fatal>:
64acb3b8:	ff 25 94 54 ad 64    	jmp    *0x64ad5494
64acb3be:	90                   	nop
64acb3bf:	90                   	nop

64acb3c0 <_rb_error_arity>:
64acb3c0:	ff 25 90 54 ad 64    	jmp    *0x64ad5490
64acb3c6:	90                   	nop
64acb3c7:	90                   	nop

64acb3c8 <_rb_enc_str_new>:
64acb3c8:	ff 25 8c 54 ad 64    	jmp    *0x64ad548c
64acb3ce:	90                   	nop
64acb3cf:	90                   	nop

64acb3d0 <_rb_enc_reg_new>:
64acb3d0:	ff 25 88 54 ad 64    	jmp    *0x64ad5488
64acb3d6:	90                   	nop
64acb3d7:	90                   	nop

64acb3d8 <_rb_enc_get_index>:
64acb3d8:	ff 25 84 54 ad 64    	jmp    *0x64ad5484
64acb3de:	90                   	nop
64acb3df:	90                   	nop

64acb3e0 <_rb_enc_from_index>:
64acb3e0:	ff 25 80 54 ad 64    	jmp    *0x64ad5480
64acb3e6:	90                   	nop
64acb3e7:	90                   	nop

64acb3e8 <_rb_enc_find_index>:
64acb3e8:	ff 25 7c 54 ad 64    	jmp    *0x64ad547c
64acb3ee:	90                   	nop
64acb3ef:	90                   	nop

64acb3f0 <_rb_empty_keyword_given_p>:
64acb3f0:	ff 25 78 54 ad 64    	jmp    *0x64ad5478
64acb3f6:	90                   	nop
64acb3f7:	90                   	nop

64acb3f8 <_rb_define_module_function>:
64acb3f8:	ff 25 70 54 ad 64    	jmp    *0x64ad5470
64acb3fe:	90                   	nop
64acb3ff:	90                   	nop

64acb400 <_rb_define_module>:
64acb400:	ff 25 6c 54 ad 64    	jmp    *0x64ad546c
64acb406:	90                   	nop
64acb407:	90                   	nop

64acb408 <_rb_define_global_function>:
64acb408:	ff 25 68 54 ad 64    	jmp    *0x64ad5468
64acb40e:	90                   	nop
64acb40f:	90                   	nop

64acb410 <_rb_define_class>:
64acb410:	ff 25 64 54 ad 64    	jmp    *0x64ad5464
64acb416:	90                   	nop
64acb417:	90                   	nop

64acb418 <_rb_current_realfilepath>:
64acb418:	ff 25 60 54 ad 64    	jmp    *0x64ad5460
64acb41e:	90                   	nop
64acb41f:	90                   	nop

64acb420 <_rb_const_get>:
64acb420:	ff 25 5c 54 ad 64    	jmp    *0x64ad545c
64acb426:	90                   	nop
64acb427:	90                   	nop

64acb428 <_rb_const_defined>:
64acb428:	ff 25 58 54 ad 64    	jmp    *0x64ad5458
64acb42e:	90                   	nop
64acb42f:	90                   	nop

64acb430 <_rb_complex_new>:
64acb430:	ff 25 54 54 ad 64    	jmp    *0x64ad5454
64acb436:	90                   	nop
64acb437:	90                   	nop

64acb438 <_rb_ast_newnode>:
64acb438:	ff 25 48 54 ad 64    	jmp    *0x64ad5448
64acb43e:	90                   	nop
64acb43f:	90                   	nop

64acb440 <_rb_ast_new>:
64acb440:	ff 25 44 54 ad 64    	jmp    *0x64ad5444
64acb446:	90                   	nop
64acb447:	90                   	nop

64acb448 <_rb_ast_mark>:
64acb448:	ff 25 40 54 ad 64    	jmp    *0x64ad5440
64acb44e:	90                   	nop
64acb44f:	90                   	nop

64acb450 <_rb_ast_dispose>:
64acb450:	ff 25 3c 54 ad 64    	jmp    *0x64ad543c
64acb456:	90                   	nop
64acb457:	90                   	nop

64acb458 <_rb_ast_add_mark_object>:
64acb458:	ff 25 38 54 ad 64    	jmp    *0x64ad5438
64acb45e:	90                   	nop
64acb45f:	90                   	nop

64acb460 <_rb_ary_push>:
64acb460:	ff 25 34 54 ad 64    	jmp    *0x64ad5434
64acb466:	90                   	nop
64acb467:	90                   	nop

64acb468 <_rb_ary_new_from_values>:
64acb468:	ff 25 30 54 ad 64    	jmp    *0x64ad5430
64acb46e:	90                   	nop
64acb46f:	90                   	nop

64acb470 <_rb_ary_new_capa>:
64acb470:	ff 25 2c 54 ad 64    	jmp    *0x64ad542c
64acb476:	90                   	nop
64acb477:	90                   	nop
64acb478:	66 90                	xchg   %ax,%ax
64acb47a:	66 90                	xchg   %ax,%ax
64acb47c:	66 90                	xchg   %ax,%ax
64acb47e:	66 90                	xchg   %ax,%ax

64acb480 <_mingw_onexit>:
64acb480:	53                   	push   %ebx
64acb481:	83 ec 28             	sub    $0x28,%esp
64acb484:	a1 6c 37 ad 64       	mov    0x64ad376c,%eax
64acb489:	89 04 24             	mov    %eax,(%esp)
64acb48c:	e8 8f 03 00 00       	call   64acb820 <__decode_pointer>
64acb491:	83 f8 ff             	cmp    $0xffffffff,%eax
64acb494:	89 44 24 18          	mov    %eax,0x18(%esp)
64acb498:	0f 84 82 00 00 00    	je     64acb520 <_mingw_onexit+0xa0>
64acb49e:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
64acb4a5:	e8 d6 0f 00 00       	call   64acc480 <__lock>
64acb4aa:	a1 6c 37 ad 64       	mov    0x64ad376c,%eax
64acb4af:	89 04 24             	mov    %eax,(%esp)
64acb4b2:	e8 69 03 00 00       	call   64acb820 <__decode_pointer>
64acb4b7:	89 44 24 18          	mov    %eax,0x18(%esp)
64acb4bb:	a1 68 37 ad 64       	mov    0x64ad3768,%eax
64acb4c0:	89 04 24             	mov    %eax,(%esp)
64acb4c3:	e8 58 03 00 00       	call   64acb820 <__decode_pointer>
64acb4c8:	89 44 24 1c          	mov    %eax,0x1c(%esp)
64acb4cc:	8d 44 24 1c          	lea    0x1c(%esp),%eax
64acb4d0:	89 44 24 08          	mov    %eax,0x8(%esp)
64acb4d4:	8d 44 24 18          	lea    0x18(%esp),%eax
64acb4d8:	89 44 24 04          	mov    %eax,0x4(%esp)
64acb4dc:	8b 44 24 30          	mov    0x30(%esp),%eax
64acb4e0:	89 04 24             	mov    %eax,(%esp)
64acb4e3:	e8 b8 0f 00 00       	call   64acc4a0 <___dllonexit>
64acb4e8:	89 c3                	mov    %eax,%ebx
64acb4ea:	8b 44 24 18          	mov    0x18(%esp),%eax
64acb4ee:	89 04 24             	mov    %eax,(%esp)
64acb4f1:	e8 3a 03 00 00       	call   64acb830 <__encode_pointer>
64acb4f6:	a3 6c 37 ad 64       	mov    %eax,0x64ad376c
64acb4fb:	8b 44 24 1c          	mov    0x1c(%esp),%eax
64acb4ff:	89 04 24             	mov    %eax,(%esp)
64acb502:	e8 29 03 00 00       	call   64acb830 <__encode_pointer>
64acb507:	c7 04 24 08 00 00 00 	movl   $0x8,(%esp)
64acb50e:	a3 68 37 ad 64       	mov    %eax,0x64ad3768
64acb513:	e8 60 0f 00 00       	call   64acc478 <__unlock>
64acb518:	83 c4 28             	add    $0x28,%esp
64acb51b:	89 d8                	mov    %ebx,%eax
64acb51d:	5b                   	pop    %ebx
64acb51e:	c3                   	ret
64acb51f:	90                   	nop
64acb520:	8b 44 24 30          	mov    0x30(%esp),%eax
64acb524:	89 04 24             	mov    %eax,(%esp)
64acb527:	ff 15 70 53 ad 64    	call   *0x64ad5370
64acb52d:	83 c4 28             	add    $0x28,%esp
64acb530:	89 c3                	mov    %eax,%ebx
64acb532:	89 d8                	mov    %ebx,%eax
64acb534:	5b                   	pop    %ebx
64acb535:	c3                   	ret
64acb536:	8d 76 00             	lea    0x0(%esi),%esi
64acb539:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64acb540 <_atexit>:
64acb540:	83 ec 1c             	sub    $0x1c,%esp
64acb543:	8b 44 24 20          	mov    0x20(%esp),%eax
64acb547:	89 04 24             	mov    %eax,(%esp)
64acb54a:	e8 31 ff ff ff       	call   64acb480 <_mingw_onexit>
64acb54f:	85 c0                	test   %eax,%eax
64acb551:	0f 94 c0             	sete   %al
64acb554:	83 c4 1c             	add    $0x1c,%esp
64acb557:	0f b6 c0             	movzbl %al,%eax
64acb55a:	f7 d8                	neg    %eax
64acb55c:	c3                   	ret
64acb55d:	90                   	nop
64acb55e:	90                   	nop
64acb55f:	90                   	nop

64acb560 <___do_global_dtors>:
64acb560:	a1 24 d1 ac 64       	mov    0x64acd124,%eax
64acb565:	8b 00                	mov    (%eax),%eax
64acb567:	85 c0                	test   %eax,%eax
64acb569:	74 1f                	je     64acb58a <___do_global_dtors+0x2a>
64acb56b:	83 ec 0c             	sub    $0xc,%esp
64acb56e:	66 90                	xchg   %ax,%ax
64acb570:	ff d0                	call   *%eax
64acb572:	a1 24 d1 ac 64       	mov    0x64acd124,%eax
64acb577:	8d 50 04             	lea    0x4(%eax),%edx
64acb57a:	8b 40 04             	mov    0x4(%eax),%eax
64acb57d:	89 15 24 d1 ac 64    	mov    %edx,0x64acd124
64acb583:	85 c0                	test   %eax,%eax
64acb585:	75 e9                	jne    64acb570 <___do_global_dtors+0x10>
64acb587:	83 c4 0c             	add    $0xc,%esp
64acb58a:	f3 c3                	repz ret
64acb58c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64acb590 <___do_global_ctors>:
64acb590:	53                   	push   %ebx
64acb591:	83 ec 18             	sub    $0x18,%esp
64acb594:	8b 1d c0 c4 ac 64    	mov    0x64acc4c0,%ebx
64acb59a:	83 fb ff             	cmp    $0xffffffff,%ebx
64acb59d:	74 21                	je     64acb5c0 <___do_global_ctors+0x30>
64acb59f:	85 db                	test   %ebx,%ebx
64acb5a1:	74 0c                	je     64acb5af <___do_global_ctors+0x1f>
64acb5a3:	ff 14 9d c0 c4 ac 64 	call   *0x64acc4c0(,%ebx,4)
64acb5aa:	83 eb 01             	sub    $0x1,%ebx
64acb5ad:	75 f4                	jne    64acb5a3 <___do_global_ctors+0x13>
64acb5af:	c7 04 24 60 b5 ac 64 	movl   $0x64acb560,(%esp)
64acb5b6:	e8 85 ff ff ff       	call   64acb540 <_atexit>
64acb5bb:	83 c4 18             	add    $0x18,%esp
64acb5be:	5b                   	pop    %ebx
64acb5bf:	c3                   	ret
64acb5c0:	31 db                	xor    %ebx,%ebx
64acb5c2:	eb 02                	jmp    64acb5c6 <___do_global_ctors+0x36>
64acb5c4:	89 c3                	mov    %eax,%ebx
64acb5c6:	8d 43 01             	lea    0x1(%ebx),%eax
64acb5c9:	8b 14 85 c0 c4 ac 64 	mov    0x64acc4c0(,%eax,4),%edx
64acb5d0:	85 d2                	test   %edx,%edx
64acb5d2:	75 f0                	jne    64acb5c4 <___do_global_ctors+0x34>
64acb5d4:	eb c9                	jmp    64acb59f <___do_global_ctors+0xf>
64acb5d6:	8d 76 00             	lea    0x0(%esi),%esi
64acb5d9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64acb5e0 <___main>:
64acb5e0:	a1 0c 32 ad 64       	mov    0x64ad320c,%eax
64acb5e5:	85 c0                	test   %eax,%eax
64acb5e7:	74 07                	je     64acb5f0 <___main+0x10>
64acb5e9:	f3 c3                	repz ret
64acb5eb:	90                   	nop
64acb5ec:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64acb5f0:	c7 05 0c 32 ad 64 01 	movl   $0x1,0x64ad320c
64acb5f7:	00 00 00 
64acb5fa:	eb 94                	jmp    64acb590 <___do_global_ctors>
64acb5fc:	90                   	nop
64acb5fd:	90                   	nop
64acb5fe:	90                   	nop
64acb5ff:	90                   	nop

64acb600 <___security_init_cookie>:
64acb600:	55                   	push   %ebp
64acb601:	57                   	push   %edi
64acb602:	56                   	push   %esi
64acb603:	53                   	push   %ebx
64acb604:	83 ec 2c             	sub    $0x2c,%esp
64acb607:	a1 34 d1 ac 64       	mov    0x64acd134,%eax
64acb60c:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
64acb613:	00 
64acb614:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
64acb61b:	00 
64acb61c:	3d 4e e6 40 bb       	cmp    $0xbb40e64e,%eax
64acb621:	74 0f                	je     64acb632 <___security_init_cookie+0x32>
64acb623:	f7 d0                	not    %eax
64acb625:	a3 38 d1 ac 64       	mov    %eax,0x64acd138
64acb62a:	83 c4 2c             	add    $0x2c,%esp
64acb62d:	5b                   	pop    %ebx
64acb62e:	5e                   	pop    %esi
64acb62f:	5f                   	pop    %edi
64acb630:	5d                   	pop    %ebp
64acb631:	c3                   	ret
64acb632:	8d 44 24 10          	lea    0x10(%esp),%eax
64acb636:	89 04 24             	mov    %eax,(%esp)
64acb639:	ff 15 1c 53 ad 64    	call   *0x64ad531c
64acb63f:	83 ec 04             	sub    $0x4,%esp
64acb642:	8b 5c 24 10          	mov    0x10(%esp),%ebx
64acb646:	33 5c 24 14          	xor    0x14(%esp),%ebx
64acb64a:	ff 15 08 53 ad 64    	call   *0x64ad5308
64acb650:	89 c5                	mov    %eax,%ebp
64acb652:	ff 15 0c 53 ad 64    	call   *0x64ad530c
64acb658:	89 c7                	mov    %eax,%edi
64acb65a:	ff 15 20 53 ad 64    	call   *0x64ad5320
64acb660:	89 c6                	mov    %eax,%esi
64acb662:	8d 44 24 18          	lea    0x18(%esp),%eax
64acb666:	89 04 24             	mov    %eax,(%esp)
64acb669:	ff 15 34 53 ad 64    	call   *0x64ad5334
64acb66f:	83 ec 04             	sub    $0x4,%esp
64acb672:	8b 44 24 18          	mov    0x18(%esp),%eax
64acb676:	31 d8                	xor    %ebx,%eax
64acb678:	33 44 24 1c          	xor    0x1c(%esp),%eax
64acb67c:	31 e8                	xor    %ebp,%eax
64acb67e:	31 f8                	xor    %edi,%eax
64acb680:	31 f0                	xor    %esi,%eax
64acb682:	3d 4e e6 40 bb       	cmp    $0xbb40e64e,%eax
64acb687:	74 17                	je     64acb6a0 <___security_init_cookie+0xa0>
64acb689:	89 c2                	mov    %eax,%edx
64acb68b:	f7 d2                	not    %edx
64acb68d:	a3 34 d1 ac 64       	mov    %eax,0x64acd134
64acb692:	89 15 38 d1 ac 64    	mov    %edx,0x64acd138
64acb698:	83 c4 2c             	add    $0x2c,%esp
64acb69b:	5b                   	pop    %ebx
64acb69c:	5e                   	pop    %esi
64acb69d:	5f                   	pop    %edi
64acb69e:	5d                   	pop    %ebp
64acb69f:	c3                   	ret
64acb6a0:	ba b0 19 bf 44       	mov    $0x44bf19b0,%edx
64acb6a5:	b8 4f e6 40 bb       	mov    $0xbb40e64f,%eax
64acb6aa:	eb e1                	jmp    64acb68d <___security_init_cookie+0x8d>
64acb6ac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64acb6b0 <___report_gsfailure>:
64acb6b0:	55                   	push   %ebp
64acb6b1:	89 e5                	mov    %esp,%ebp
64acb6b3:	83 ec 28             	sub    $0x28,%esp
64acb6b6:	c7 05 00 35 ad 64 09 	movl   $0xc0000409,0x64ad3500
64acb6bd:	04 00 c0 
64acb6c0:	8b 45 04             	mov    0x4(%ebp),%eax
64acb6c3:	8d 55 04             	lea    0x4(%ebp),%edx
64acb6c6:	c7 05 04 35 ad 64 01 	movl   $0x1,0x64ad3504
64acb6cd:	00 00 00 
64acb6d0:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
64acb6d7:	89 15 e4 32 ad 64    	mov    %edx,0x64ad32e4
64acb6dd:	a3 d8 32 ad 64       	mov    %eax,0x64ad32d8
64acb6e2:	a3 0c 35 ad 64       	mov    %eax,0x64ad350c
64acb6e7:	8b 45 08             	mov    0x8(%ebp),%eax
64acb6ea:	a3 cc 32 ad 64       	mov    %eax,0x64ad32cc
64acb6ef:	a1 34 d1 ac 64       	mov    0x64acd134,%eax
64acb6f4:	89 45 f0             	mov    %eax,-0x10(%ebp)
64acb6f7:	a1 38 d1 ac 64       	mov    0x64acd138,%eax
64acb6fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
64acb6ff:	ff 15 3c 53 ad 64    	call   *0x64ad533c
64acb705:	83 ec 04             	sub    $0x4,%esp
64acb708:	c7 04 24 28 06 ad 64 	movl   $0x64ad0628,(%esp)
64acb70f:	ff 15 48 53 ad 64    	call   *0x64ad5348
64acb715:	83 ec 04             	sub    $0x4,%esp
64acb718:	ff 15 04 53 ad 64    	call   *0x64ad5304
64acb71e:	c7 44 24 04 09 04 00 	movl   $0xc0000409,0x4(%esp)
64acb725:	c0 
64acb726:	89 04 24             	mov    %eax,(%esp)
64acb729:	ff 15 40 53 ad 64    	call   *0x64ad5340
64acb72f:	83 ec 08             	sub    $0x8,%esp
64acb732:	e8 31 0d 00 00       	call   64acc468 <_abort>
64acb737:	90                   	nop
64acb738:	90                   	nop
64acb739:	90                   	nop
64acb73a:	90                   	nop
64acb73b:	90                   	nop
64acb73c:	90                   	nop
64acb73d:	90                   	nop
64acb73e:	90                   	nop
64acb73f:	90                   	nop
64acb740:	83 ec 1c             	sub    $0x1c,%esp
64acb743:	8b 44 24 24          	mov    0x24(%esp),%eax
64acb747:	83 f8 03             	cmp    $0x3,%eax
64acb74a:	74 14                	je     64acb760 <___report_gsfailure+0xb0>
64acb74c:	85 c0                	test   %eax,%eax
64acb74e:	74 10                	je     64acb760 <___report_gsfailure+0xb0>
64acb750:	b8 01 00 00 00       	mov    $0x1,%eax
64acb755:	83 c4 1c             	add    $0x1c,%esp
64acb758:	c2 0c 00             	ret    $0xc
64acb75b:	90                   	nop
64acb75c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64acb760:	8b 54 24 28          	mov    0x28(%esp),%edx
64acb764:	89 44 24 04          	mov    %eax,0x4(%esp)
64acb768:	8b 44 24 20          	mov    0x20(%esp),%eax
64acb76c:	89 54 24 08          	mov    %edx,0x8(%esp)
64acb770:	89 04 24             	mov    %eax,(%esp)
64acb773:	e8 d8 06 00 00       	call   64acbe50 <___mingw_TLScallback>
64acb778:	b8 01 00 00 00       	mov    $0x1,%eax
64acb77d:	83 c4 1c             	add    $0x1c,%esp
64acb780:	c2 0c 00             	ret    $0xc
64acb783:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64acb789:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64acb790 <___dyn_tls_init@12>:
64acb790:	56                   	push   %esi
64acb791:	53                   	push   %ebx
64acb792:	83 ec 14             	sub    $0x14,%esp
64acb795:	83 3d 30 d1 ac 64 02 	cmpl   $0x2,0x64acd130
64acb79c:	8b 44 24 24          	mov    0x24(%esp),%eax
64acb7a0:	74 0a                	je     64acb7ac <___dyn_tls_init@12+0x1c>
64acb7a2:	c7 05 30 d1 ac 64 02 	movl   $0x2,0x64acd130
64acb7a9:	00 00 00 
64acb7ac:	83 f8 02             	cmp    $0x2,%eax
64acb7af:	74 12                	je     64acb7c3 <___dyn_tls_init@12+0x33>
64acb7b1:	83 f8 01             	cmp    $0x1,%eax
64acb7b4:	74 3a                	je     64acb7f0 <___dyn_tls_init@12+0x60>
64acb7b6:	83 c4 14             	add    $0x14,%esp
64acb7b9:	b8 01 00 00 00       	mov    $0x1,%eax
64acb7be:	5b                   	pop    %ebx
64acb7bf:	5e                   	pop    %esi
64acb7c0:	c2 0c 00             	ret    $0xc
64acb7c3:	bb 28 70 ad 64       	mov    $0x64ad7028,%ebx
64acb7c8:	be 28 70 ad 64       	mov    $0x64ad7028,%esi
64acb7cd:	39 de                	cmp    %ebx,%esi
64acb7cf:	74 e5                	je     64acb7b6 <___dyn_tls_init@12+0x26>
64acb7d1:	8b 03                	mov    (%ebx),%eax
64acb7d3:	85 c0                	test   %eax,%eax
64acb7d5:	74 02                	je     64acb7d9 <___dyn_tls_init@12+0x49>
64acb7d7:	ff d0                	call   *%eax
64acb7d9:	83 c3 04             	add    $0x4,%ebx
64acb7dc:	39 de                	cmp    %ebx,%esi
64acb7de:	75 f1                	jne    64acb7d1 <___dyn_tls_init@12+0x41>
64acb7e0:	83 c4 14             	add    $0x14,%esp
64acb7e3:	b8 01 00 00 00       	mov    $0x1,%eax
64acb7e8:	5b                   	pop    %ebx
64acb7e9:	5e                   	pop    %esi
64acb7ea:	c2 0c 00             	ret    $0xc
64acb7ed:	8d 76 00             	lea    0x0(%esi),%esi
64acb7f0:	8b 44 24 28          	mov    0x28(%esp),%eax
64acb7f4:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
64acb7fb:	00 
64acb7fc:	89 44 24 08          	mov    %eax,0x8(%esp)
64acb800:	8b 44 24 20          	mov    0x20(%esp),%eax
64acb804:	89 04 24             	mov    %eax,(%esp)
64acb807:	e8 44 06 00 00       	call   64acbe50 <___mingw_TLScallback>
64acb80c:	eb a8                	jmp    64acb7b6 <___dyn_tls_init@12+0x26>
64acb80e:	66 90                	xchg   %ax,%ax

64acb810 <___tlregdtor>:
64acb810:	31 c0                	xor    %eax,%eax
64acb812:	c3                   	ret
64acb813:	90                   	nop
64acb814:	90                   	nop
64acb815:	90                   	nop
64acb816:	90                   	nop
64acb817:	90                   	nop
64acb818:	90                   	nop
64acb819:	90                   	nop
64acb81a:	90                   	nop
64acb81b:	90                   	nop
64acb81c:	90                   	nop
64acb81d:	90                   	nop
64acb81e:	90                   	nop
64acb81f:	90                   	nop

64acb820 <__decode_pointer>:
64acb820:	8b 44 24 04          	mov    0x4(%esp),%eax
64acb824:	c3                   	ret
64acb825:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64acb829:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64acb830 <__encode_pointer>:
64acb830:	8b 44 24 04          	mov    0x4(%esp),%eax
64acb834:	c3                   	ret
64acb835:	90                   	nop
64acb836:	90                   	nop
64acb837:	90                   	nop
64acb838:	90                   	nop
64acb839:	90                   	nop
64acb83a:	90                   	nop
64acb83b:	90                   	nop
64acb83c:	90                   	nop
64acb83d:	90                   	nop
64acb83e:	90                   	nop
64acb83f:	90                   	nop
64acb840:	53                   	push   %ebx
64acb841:	83 ec 18             	sub    $0x18,%esp
64acb844:	a1 68 53 ad 64       	mov    0x64ad5368,%eax
64acb849:	c7 44 24 08 1b 00 00 	movl   $0x1b,0x8(%esp)
64acb850:	00 
64acb851:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
64acb858:	00 
64acb859:	8d 5c 24 24          	lea    0x24(%esp),%ebx
64acb85d:	c7 04 24 34 06 ad 64 	movl   $0x64ad0634,(%esp)
64acb864:	83 c0 40             	add    $0x40,%eax
64acb867:	89 44 24 0c          	mov    %eax,0xc(%esp)
64acb86b:	e8 d8 0b 00 00       	call   64acc448 <_fwrite>
64acb870:	8b 44 24 20          	mov    0x20(%esp),%eax
64acb874:	89 5c 24 08          	mov    %ebx,0x8(%esp)
64acb878:	89 44 24 04          	mov    %eax,0x4(%esp)
64acb87c:	a1 68 53 ad 64       	mov    0x64ad5368,%eax
64acb881:	83 c0 40             	add    $0x40,%eax
64acb884:	89 04 24             	mov    %eax,(%esp)
64acb887:	e8 34 0b 00 00       	call   64acc3c0 <_vfprintf>
64acb88c:	e8 d7 0b 00 00       	call   64acc468 <_abort>
64acb891:	eb 0d                	jmp    64acb8a0 <__encode_pointer+0x70>
64acb893:	90                   	nop
64acb894:	90                   	nop
64acb895:	90                   	nop
64acb896:	90                   	nop
64acb897:	90                   	nop
64acb898:	90                   	nop
64acb899:	90                   	nop
64acb89a:	90                   	nop
64acb89b:	90                   	nop
64acb89c:	90                   	nop
64acb89d:	90                   	nop
64acb89e:	90                   	nop
64acb89f:	90                   	nop
64acb8a0:	57                   	push   %edi
64acb8a1:	56                   	push   %esi
64acb8a2:	53                   	push   %ebx
64acb8a3:	83 ec 30             	sub    $0x30,%esp
64acb8a6:	8b 35 78 35 ad 64    	mov    0x64ad3578,%esi
64acb8ac:	85 f6                	test   %esi,%esi
64acb8ae:	0f 8e d9 00 00 00    	jle    64acb98d <__encode_pointer+0x15d>
64acb8b4:	8b 3d 7c 35 ad 64    	mov    0x64ad357c,%edi
64acb8ba:	31 db                	xor    %ebx,%ebx
64acb8bc:	8d 57 04             	lea    0x4(%edi),%edx
64acb8bf:	90                   	nop
64acb8c0:	8b 0a                	mov    (%edx),%ecx
64acb8c2:	39 c1                	cmp    %eax,%ecx
64acb8c4:	77 0e                	ja     64acb8d4 <__encode_pointer+0xa4>
64acb8c6:	8b 7a 04             	mov    0x4(%edx),%edi
64acb8c9:	03 4f 08             	add    0x8(%edi),%ecx
64acb8cc:	39 c8                	cmp    %ecx,%eax
64acb8ce:	0f 82 b2 00 00 00    	jb     64acb986 <__encode_pointer+0x156>
64acb8d4:	83 c3 01             	add    $0x1,%ebx
64acb8d7:	83 c2 0c             	add    $0xc,%edx
64acb8da:	39 f3                	cmp    %esi,%ebx
64acb8dc:	75 e2                	jne    64acb8c0 <__encode_pointer+0x90>
64acb8de:	89 04 24             	mov    %eax,(%esp)
64acb8e1:	89 c6                	mov    %eax,%esi
64acb8e3:	e8 58 07 00 00       	call   64acc040 <___mingw_GetSectionForAddress>
64acb8e8:	85 c0                	test   %eax,%eax
64acb8ea:	89 c7                	mov    %eax,%edi
64acb8ec:	0f 84 d8 00 00 00    	je     64acb9ca <__encode_pointer+0x19a>
64acb8f2:	8b 35 7c 35 ad 64    	mov    0x64ad357c,%esi
64acb8f8:	8d 1c 5b             	lea    (%ebx,%ebx,2),%ebx
64acb8fb:	c1 e3 02             	shl    $0x2,%ebx
64acb8fe:	01 de                	add    %ebx,%esi
64acb900:	89 46 08             	mov    %eax,0x8(%esi)
64acb903:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
64acb909:	e8 42 08 00 00       	call   64acc150 <__GetPEImageBase>
64acb90e:	03 47 0c             	add    0xc(%edi),%eax
64acb911:	89 46 04             	mov    %eax,0x4(%esi)
64acb914:	8d 44 24 14          	lea    0x14(%esp),%eax
64acb918:	c7 44 24 08 1c 00 00 	movl   $0x1c,0x8(%esp)
64acb91f:	00 
64acb920:	89 44 24 04          	mov    %eax,0x4(%esp)
64acb924:	a1 7c 35 ad 64       	mov    0x64ad357c,%eax
64acb929:	8b 44 18 04          	mov    0x4(%eax,%ebx,1),%eax
64acb92d:	89 04 24             	mov    %eax,(%esp)
64acb930:	ff 15 50 53 ad 64    	call   *0x64ad5350
64acb936:	83 ec 0c             	sub    $0xc,%esp
64acb939:	85 c0                	test   %eax,%eax
64acb93b:	74 6d                	je     64acb9aa <__encode_pointer+0x17a>
64acb93d:	8b 44 24 28          	mov    0x28(%esp),%eax
64acb941:	8d 50 fc             	lea    -0x4(%eax),%edx
64acb944:	83 e2 fb             	and    $0xfffffffb,%edx
64acb947:	74 36                	je     64acb97f <__encode_pointer+0x14f>
64acb949:	83 e8 40             	sub    $0x40,%eax
64acb94c:	83 e0 bf             	and    $0xffffffbf,%eax
64acb94f:	74 2e                	je     64acb97f <__encode_pointer+0x14f>
64acb951:	8b 44 24 20          	mov    0x20(%esp),%eax
64acb955:	03 1d 7c 35 ad 64    	add    0x64ad357c,%ebx
64acb95b:	c7 44 24 08 40 00 00 	movl   $0x40,0x8(%esp)
64acb962:	00 
64acb963:	89 44 24 04          	mov    %eax,0x4(%esp)
64acb967:	8b 44 24 14          	mov    0x14(%esp),%eax
64acb96b:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
64acb96f:	89 04 24             	mov    %eax,(%esp)
64acb972:	ff 15 4c 53 ad 64    	call   *0x64ad534c
64acb978:	83 ec 10             	sub    $0x10,%esp
64acb97b:	85 c0                	test   %eax,%eax
64acb97d:	74 15                	je     64acb994 <__encode_pointer+0x164>
64acb97f:	83 05 78 35 ad 64 01 	addl   $0x1,0x64ad3578
64acb986:	83 c4 30             	add    $0x30,%esp
64acb989:	5b                   	pop    %ebx
64acb98a:	5e                   	pop    %esi
64acb98b:	5f                   	pop    %edi
64acb98c:	c3                   	ret
64acb98d:	31 db                	xor    %ebx,%ebx
64acb98f:	e9 4a ff ff ff       	jmp    64acb8de <__encode_pointer+0xae>
64acb994:	ff 15 10 53 ad 64    	call   *0x64ad5310
64acb99a:	c7 04 24 a4 06 ad 64 	movl   $0x64ad06a4,(%esp)
64acb9a1:	89 44 24 04          	mov    %eax,0x4(%esp)
64acb9a5:	e8 96 fe ff ff       	call   64acb840 <__encode_pointer+0x10>
64acb9aa:	a1 7c 35 ad 64       	mov    0x64ad357c,%eax
64acb9af:	8b 44 18 04          	mov    0x4(%eax,%ebx,1),%eax
64acb9b3:	89 44 24 08          	mov    %eax,0x8(%esp)
64acb9b7:	8b 47 08             	mov    0x8(%edi),%eax
64acb9ba:	c7 04 24 70 06 ad 64 	movl   $0x64ad0670,(%esp)
64acb9c1:	89 44 24 04          	mov    %eax,0x4(%esp)
64acb9c5:	e8 76 fe ff ff       	call   64acb840 <__encode_pointer+0x10>
64acb9ca:	89 74 24 04          	mov    %esi,0x4(%esp)
64acb9ce:	c7 04 24 50 06 ad 64 	movl   $0x64ad0650,(%esp)
64acb9d5:	e8 66 fe ff ff       	call   64acb840 <__encode_pointer+0x10>
64acb9da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi

64acb9e0 <__pei386_runtime_relocator>:
64acb9e0:	55                   	push   %ebp
64acb9e1:	89 e5                	mov    %esp,%ebp
64acb9e3:	57                   	push   %edi
64acb9e4:	56                   	push   %esi
64acb9e5:	53                   	push   %ebx
64acb9e6:	83 ec 4c             	sub    $0x4c,%esp
64acb9e9:	8b 1d 74 35 ad 64    	mov    0x64ad3574,%ebx
64acb9ef:	85 db                	test   %ebx,%ebx
64acb9f1:	74 0d                	je     64acba00 <__pei386_runtime_relocator+0x20>
64acb9f3:	8d 65 f4             	lea    -0xc(%ebp),%esp
64acb9f6:	5b                   	pop    %ebx
64acb9f7:	5e                   	pop    %esi
64acb9f8:	5f                   	pop    %edi
64acb9f9:	5d                   	pop    %ebp
64acb9fa:	c3                   	ret
64acb9fb:	90                   	nop
64acb9fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64acba00:	c7 05 74 35 ad 64 01 	movl   $0x1,0x64ad3574
64acba07:	00 00 00 
64acba0a:	e8 a1 06 00 00       	call   64acc0b0 <___mingw_GetSectionCount>
64acba0f:	8d 04 40             	lea    (%eax,%eax,2),%eax
64acba12:	8d 04 85 1e 00 00 00 	lea    0x1e(,%eax,4),%eax
64acba19:	c1 e8 04             	shr    $0x4,%eax
64acba1c:	c1 e0 04             	shl    $0x4,%eax
64acba1f:	e8 ac 08 00 00       	call   64acc2d0 <___chkstk_ms>
64acba24:	c7 05 78 35 ad 64 00 	movl   $0x0,0x64ad3578
64acba2b:	00 00 00 
64acba2e:	29 c4                	sub    %eax,%esp
64acba30:	8d 44 24 1f          	lea    0x1f(%esp),%eax
64acba34:	83 e0 f0             	and    $0xfffffff0,%eax
64acba37:	a3 7c 35 ad 64       	mov    %eax,0x64ad357c
64acba3c:	b8 b4 0e ad 64       	mov    $0x64ad0eb4,%eax
64acba41:	2d b8 0d ad 64       	sub    $0x64ad0db8,%eax
64acba46:	83 f8 07             	cmp    $0x7,%eax
64acba49:	7e a8                	jle    64acb9f3 <__pei386_runtime_relocator+0x13>
64acba4b:	83 f8 0b             	cmp    $0xb,%eax
64acba4e:	0f 8e 6c 01 00 00    	jle    64acbbc0 <__pei386_runtime_relocator+0x1e0>
64acba54:	a1 b8 0d ad 64       	mov    0x64ad0db8,%eax
64acba59:	85 c0                	test   %eax,%eax
64acba5b:	0f 85 87 00 00 00    	jne    64acbae8 <__pei386_runtime_relocator+0x108>
64acba61:	a1 bc 0d ad 64       	mov    0x64ad0dbc,%eax
64acba66:	85 c0                	test   %eax,%eax
64acba68:	75 7e                	jne    64acbae8 <__pei386_runtime_relocator+0x108>
64acba6a:	a1 c0 0d ad 64       	mov    0x64ad0dc0,%eax
64acba6f:	be c4 0d ad 64       	mov    $0x64ad0dc4,%esi
64acba74:	85 c0                	test   %eax,%eax
64acba76:	0f 84 49 01 00 00    	je     64acbbc5 <__pei386_runtime_relocator+0x1e5>
64acba7c:	be b8 0d ad 64       	mov    $0x64ad0db8,%esi
64acba81:	8b 46 08             	mov    0x8(%esi),%eax
64acba84:	83 f8 01             	cmp    $0x1,%eax
64acba87:	0f 85 06 02 00 00    	jne    64acbc93 <__pei386_runtime_relocator+0x2b3>
64acba8d:	83 c6 0c             	add    $0xc,%esi
64acba90:	81 fe b4 0e ad 64    	cmp    $0x64ad0eb4,%esi
64acba96:	0f 83 57 ff ff ff    	jae    64acb9f3 <__pei386_runtime_relocator+0x13>
64acba9c:	89 5d c0             	mov    %ebx,-0x40(%ebp)
64acba9f:	8b 06                	mov    (%esi),%eax
64acbaa1:	0f b6 56 08          	movzbl 0x8(%esi),%edx
64acbaa5:	8b 7e 04             	mov    0x4(%esi),%edi
64acbaa8:	8d 88 00 00 ac 64    	lea    0x64ac0000(%eax),%ecx
64acbaae:	8b 80 00 00 ac 64    	mov    0x64ac0000(%eax),%eax
64acbab4:	83 fa 10             	cmp    $0x10,%edx
64acbab7:	8d 9f 00 00 ac 64    	lea    0x64ac0000(%edi),%ebx
64acbabd:	89 45 c4             	mov    %eax,-0x3c(%ebp)
64acbac0:	0f 84 19 01 00 00    	je     64acbbdf <__pei386_runtime_relocator+0x1ff>
64acbac6:	83 fa 20             	cmp    $0x20,%edx
64acbac9:	0f 84 88 01 00 00    	je     64acbc57 <__pei386_runtime_relocator+0x277>
64acbacf:	83 fa 08             	cmp    $0x8,%edx
64acbad2:	0f 84 58 01 00 00    	je     64acbc30 <__pei386_runtime_relocator+0x250>
64acbad8:	89 54 24 04          	mov    %edx,0x4(%esp)
64acbadc:	c7 04 24 00 07 ad 64 	movl   $0x64ad0700,(%esp)
64acbae3:	e8 58 fd ff ff       	call   64acb840 <__encode_pointer+0x10>
64acbae8:	be b8 0d ad 64       	mov    $0x64ad0db8,%esi
64acbaed:	81 fe b4 0e ad 64    	cmp    $0x64ad0eb4,%esi
64acbaf3:	0f 83 fa fe ff ff    	jae    64acb9f3 <__pei386_runtime_relocator+0x13>
64acbaf9:	89 5d c4             	mov    %ebx,-0x3c(%ebp)
64acbafc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64acbb00:	8b 7e 04             	mov    0x4(%esi),%edi
64acbb03:	8b 16                	mov    (%esi),%edx
64acbb05:	83 c6 08             	add    $0x8,%esi
64acbb08:	03 97 00 00 ac 64    	add    0x64ac0000(%edi),%edx
64acbb0e:	8d 87 00 00 ac 64    	lea    0x64ac0000(%edi),%eax
64acbb14:	89 d3                	mov    %edx,%ebx
64acbb16:	e8 85 fd ff ff       	call   64acb8a0 <__encode_pointer+0x70>
64acbb1b:	81 fe b4 0e ad 64    	cmp    $0x64ad0eb4,%esi
64acbb21:	89 9f 00 00 ac 64    	mov    %ebx,0x64ac0000(%edi)
64acbb27:	72 d7                	jb     64acbb00 <__pei386_runtime_relocator+0x120>
64acbb29:	8b 5d c4             	mov    -0x3c(%ebp),%ebx
64acbb2c:	a1 78 35 ad 64       	mov    0x64ad3578,%eax
64acbb31:	85 c0                	test   %eax,%eax
64acbb33:	7f 1a                	jg     64acbb4f <__pei386_runtime_relocator+0x16f>
64acbb35:	e9 b9 fe ff ff       	jmp    64acb9f3 <__pei386_runtime_relocator+0x13>
64acbb3a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64acbb40:	83 c3 01             	add    $0x1,%ebx
64acbb43:	3b 1d 78 35 ad 64    	cmp    0x64ad3578,%ebx
64acbb49:	0f 8d a4 fe ff ff    	jge    64acb9f3 <__pei386_runtime_relocator+0x13>
64acbb4f:	8d 3c 5b             	lea    (%ebx,%ebx,2),%edi
64acbb52:	a1 7c 35 ad 64       	mov    0x64ad357c,%eax
64acbb57:	8d 34 bd 00 00 00 00 	lea    0x0(,%edi,4),%esi
64acbb5e:	01 f0                	add    %esi,%eax
64acbb60:	8b 10                	mov    (%eax),%edx
64acbb62:	85 d2                	test   %edx,%edx
64acbb64:	74 da                	je     64acbb40 <__pei386_runtime_relocator+0x160>
64acbb66:	8d 4d cc             	lea    -0x34(%ebp),%ecx
64acbb69:	c7 44 24 08 1c 00 00 	movl   $0x1c,0x8(%esp)
64acbb70:	00 
64acbb71:	89 4c 24 04          	mov    %ecx,0x4(%esp)
64acbb75:	8b 40 04             	mov    0x4(%eax),%eax
64acbb78:	89 04 24             	mov    %eax,(%esp)
64acbb7b:	ff 15 50 53 ad 64    	call   *0x64ad5350
64acbb81:	83 ec 0c             	sub    $0xc,%esp
64acbb84:	85 c0                	test   %eax,%eax
64acbb86:	0f 84 e2 00 00 00    	je     64acbc6e <__pei386_runtime_relocator+0x28e>
64acbb8c:	8d 45 c8             	lea    -0x38(%ebp),%eax
64acbb8f:	89 44 24 0c          	mov    %eax,0xc(%esp)
64acbb93:	a1 7c 35 ad 64       	mov    0x64ad357c,%eax
64acbb98:	8b 04 b8             	mov    (%eax,%edi,4),%eax
64acbb9b:	89 44 24 08          	mov    %eax,0x8(%esp)
64acbb9f:	8b 45 d8             	mov    -0x28(%ebp),%eax
64acbba2:	89 44 24 04          	mov    %eax,0x4(%esp)
64acbba6:	8b 45 cc             	mov    -0x34(%ebp),%eax
64acbba9:	89 04 24             	mov    %eax,(%esp)
64acbbac:	ff 15 4c 53 ad 64    	call   *0x64ad534c
64acbbb2:	83 ec 10             	sub    $0x10,%esp
64acbbb5:	eb 89                	jmp    64acbb40 <__pei386_runtime_relocator+0x160>
64acbbb7:	89 f6                	mov    %esi,%esi
64acbbb9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acbbc0:	be b8 0d ad 64       	mov    $0x64ad0db8,%esi
64acbbc5:	8b 3e                	mov    (%esi),%edi
64acbbc7:	85 ff                	test   %edi,%edi
64acbbc9:	0f 85 1e ff ff ff    	jne    64acbaed <__pei386_runtime_relocator+0x10d>
64acbbcf:	8b 4e 04             	mov    0x4(%esi),%ecx
64acbbd2:	85 c9                	test   %ecx,%ecx
64acbbd4:	0f 84 a7 fe ff ff    	je     64acba81 <__pei386_runtime_relocator+0xa1>
64acbbda:	e9 0e ff ff ff       	jmp    64acbaed <__pei386_runtime_relocator+0x10d>
64acbbdf:	0f b7 97 00 00 ac 64 	movzwl 0x64ac0000(%edi),%edx
64acbbe6:	89 d0                	mov    %edx,%eax
64acbbe8:	0d 00 00 ff ff       	or     $0xffff0000,%eax
64acbbed:	66 83 bf 00 00 ac 64 	cmpw   $0x0,0x64ac0000(%edi)
64acbbf4:	00 
64acbbf5:	0f 48 d0             	cmovs  %eax,%edx
64acbbf8:	8b 45 c4             	mov    -0x3c(%ebp),%eax
64acbbfb:	29 ca                	sub    %ecx,%edx
64acbbfd:	01 d0                	add    %edx,%eax
64acbbff:	89 45 cc             	mov    %eax,-0x34(%ebp)
64acbc02:	89 d8                	mov    %ebx,%eax
64acbc04:	e8 97 fc ff ff       	call   64acb8a0 <__encode_pointer+0x70>
64acbc09:	0f b7 45 cc          	movzwl -0x34(%ebp),%eax
64acbc0d:	66 89 87 00 00 ac 64 	mov    %ax,0x64ac0000(%edi)
64acbc14:	83 c6 0c             	add    $0xc,%esi
64acbc17:	81 fe b4 0e ad 64    	cmp    $0x64ad0eb4,%esi
64acbc1d:	0f 82 7c fe ff ff    	jb     64acba9f <__pei386_runtime_relocator+0xbf>
64acbc23:	8b 5d c0             	mov    -0x40(%ebp),%ebx
64acbc26:	a1 78 35 ad 64       	mov    0x64ad3578,%eax
64acbc2b:	e9 01 ff ff ff       	jmp    64acbb31 <__pei386_runtime_relocator+0x151>
64acbc30:	0f b6 13             	movzbl (%ebx),%edx
64acbc33:	89 d7                	mov    %edx,%edi
64acbc35:	81 cf 00 ff ff ff    	or     $0xffffff00,%edi
64acbc3b:	80 3b 00             	cmpb   $0x0,(%ebx)
64acbc3e:	0f 48 d7             	cmovs  %edi,%edx
64acbc41:	29 ca                	sub    %ecx,%edx
64acbc43:	01 d0                	add    %edx,%eax
64acbc45:	89 45 cc             	mov    %eax,-0x34(%ebp)
64acbc48:	89 d8                	mov    %ebx,%eax
64acbc4a:	e8 51 fc ff ff       	call   64acb8a0 <__encode_pointer+0x70>
64acbc4f:	0f b6 45 cc          	movzbl -0x34(%ebp),%eax
64acbc53:	88 03                	mov    %al,(%ebx)
64acbc55:	eb bd                	jmp    64acbc14 <__pei386_runtime_relocator+0x234>
64acbc57:	8b 45 c4             	mov    -0x3c(%ebp),%eax
64acbc5a:	29 c8                	sub    %ecx,%eax
64acbc5c:	03 03                	add    (%ebx),%eax
64acbc5e:	89 c7                	mov    %eax,%edi
64acbc60:	89 45 cc             	mov    %eax,-0x34(%ebp)
64acbc63:	89 d8                	mov    %ebx,%eax
64acbc65:	e8 36 fc ff ff       	call   64acb8a0 <__encode_pointer+0x70>
64acbc6a:	89 3b                	mov    %edi,(%ebx)
64acbc6c:	eb a6                	jmp    64acbc14 <__pei386_runtime_relocator+0x234>
64acbc6e:	8b 0d 7c 35 ad 64    	mov    0x64ad357c,%ecx
64acbc74:	01 f1                	add    %esi,%ecx
64acbc76:	8b 41 04             	mov    0x4(%ecx),%eax
64acbc79:	89 44 24 08          	mov    %eax,0x8(%esp)
64acbc7d:	8b 41 08             	mov    0x8(%ecx),%eax
64acbc80:	8b 40 08             	mov    0x8(%eax),%eax
64acbc83:	c7 04 24 70 06 ad 64 	movl   $0x64ad0670,(%esp)
64acbc8a:	89 44 24 04          	mov    %eax,0x4(%esp)
64acbc8e:	e8 ad fb ff ff       	call   64acb840 <__encode_pointer+0x10>
64acbc93:	89 44 24 04          	mov    %eax,0x4(%esp)
64acbc97:	c7 04 24 cc 06 ad 64 	movl   $0x64ad06cc,(%esp)
64acbc9e:	e8 9d fb ff ff       	call   64acb840 <__encode_pointer+0x10>
64acbca3:	90                   	nop
64acbca4:	90                   	nop
64acbca5:	90                   	nop
64acbca6:	90                   	nop
64acbca7:	90                   	nop
64acbca8:	90                   	nop
64acbca9:	90                   	nop
64acbcaa:	90                   	nop
64acbcab:	90                   	nop
64acbcac:	90                   	nop
64acbcad:	90                   	nop
64acbcae:	90                   	nop
64acbcaf:	90                   	nop
64acbcb0:	55                   	push   %ebp
64acbcb1:	57                   	push   %edi
64acbcb2:	56                   	push   %esi
64acbcb3:	53                   	push   %ebx
64acbcb4:	83 ec 1c             	sub    $0x1c,%esp
64acbcb7:	c7 04 24 88 35 ad 64 	movl   $0x64ad3588,(%esp)
64acbcbe:	ff 15 fc 52 ad 64    	call   *0x64ad52fc
64acbcc4:	8b 1d 80 35 ad 64    	mov    0x64ad3580,%ebx
64acbcca:	83 ec 04             	sub    $0x4,%esp
64acbccd:	8b 2d 44 53 ad 64    	mov    0x64ad5344,%ebp
64acbcd3:	8b 3d 10 53 ad 64    	mov    0x64ad5310,%edi
64acbcd9:	85 db                	test   %ebx,%ebx
64acbcdb:	74 28                	je     64acbd05 <__pei386_runtime_relocator+0x325>
64acbcdd:	8d 76 00             	lea    0x0(%esi),%esi
64acbce0:	8b 03                	mov    (%ebx),%eax
64acbce2:	89 04 24             	mov    %eax,(%esp)
64acbce5:	ff d5                	call   *%ebp
64acbce7:	83 ec 04             	sub    $0x4,%esp
64acbcea:	89 c6                	mov    %eax,%esi
64acbcec:	ff d7                	call   *%edi
64acbcee:	85 c0                	test   %eax,%eax
64acbcf0:	75 0c                	jne    64acbcfe <__pei386_runtime_relocator+0x31e>
64acbcf2:	85 f6                	test   %esi,%esi
64acbcf4:	74 08                	je     64acbcfe <__pei386_runtime_relocator+0x31e>
64acbcf6:	8b 43 04             	mov    0x4(%ebx),%eax
64acbcf9:	89 34 24             	mov    %esi,(%esp)
64acbcfc:	ff d0                	call   *%eax
64acbcfe:	8b 5b 08             	mov    0x8(%ebx),%ebx
64acbd01:	85 db                	test   %ebx,%ebx
64acbd03:	75 db                	jne    64acbce0 <__pei386_runtime_relocator+0x300>
64acbd05:	c7 04 24 88 35 ad 64 	movl   $0x64ad3588,(%esp)
64acbd0c:	ff 15 2c 53 ad 64    	call   *0x64ad532c
64acbd12:	83 ec 04             	sub    $0x4,%esp
64acbd15:	83 c4 1c             	add    $0x1c,%esp
64acbd18:	5b                   	pop    %ebx
64acbd19:	5e                   	pop    %esi
64acbd1a:	5f                   	pop    %edi
64acbd1b:	5d                   	pop    %ebp
64acbd1c:	c3                   	ret
64acbd1d:	8d 76 00             	lea    0x0(%esi),%esi

64acbd20 <____w64_mingwthr_add_key_dtor>:
64acbd20:	56                   	push   %esi
64acbd21:	53                   	push   %ebx
64acbd22:	31 f6                	xor    %esi,%esi
64acbd24:	83 ec 14             	sub    $0x14,%esp
64acbd27:	a1 84 35 ad 64       	mov    0x64ad3584,%eax
64acbd2c:	85 c0                	test   %eax,%eax
64acbd2e:	75 10                	jne    64acbd40 <____w64_mingwthr_add_key_dtor+0x20>
64acbd30:	83 c4 14             	add    $0x14,%esp
64acbd33:	89 f0                	mov    %esi,%eax
64acbd35:	5b                   	pop    %ebx
64acbd36:	5e                   	pop    %esi
64acbd37:	c3                   	ret
64acbd38:	90                   	nop
64acbd39:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64acbd40:	c7 44 24 04 0c 00 00 	movl   $0xc,0x4(%esp)
64acbd47:	00 
64acbd48:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
64acbd4f:	e8 04 07 00 00       	call   64acc458 <_calloc>
64acbd54:	85 c0                	test   %eax,%eax
64acbd56:	89 c3                	mov    %eax,%ebx
64acbd58:	74 43                	je     64acbd9d <____w64_mingwthr_add_key_dtor+0x7d>
64acbd5a:	8b 44 24 20          	mov    0x20(%esp),%eax
64acbd5e:	c7 04 24 88 35 ad 64 	movl   $0x64ad3588,(%esp)
64acbd65:	89 03                	mov    %eax,(%ebx)
64acbd67:	8b 44 24 24          	mov    0x24(%esp),%eax
64acbd6b:	89 43 04             	mov    %eax,0x4(%ebx)
64acbd6e:	ff 15 fc 52 ad 64    	call   *0x64ad52fc
64acbd74:	a1 80 35 ad 64       	mov    0x64ad3580,%eax
64acbd79:	83 ec 04             	sub    $0x4,%esp
64acbd7c:	89 1d 80 35 ad 64    	mov    %ebx,0x64ad3580
64acbd82:	c7 04 24 88 35 ad 64 	movl   $0x64ad3588,(%esp)
64acbd89:	89 43 08             	mov    %eax,0x8(%ebx)
64acbd8c:	ff 15 2c 53 ad 64    	call   *0x64ad532c
64acbd92:	83 ec 04             	sub    $0x4,%esp
64acbd95:	89 f0                	mov    %esi,%eax
64acbd97:	83 c4 14             	add    $0x14,%esp
64acbd9a:	5b                   	pop    %ebx
64acbd9b:	5e                   	pop    %esi
64acbd9c:	c3                   	ret
64acbd9d:	be ff ff ff ff       	mov    $0xffffffff,%esi
64acbda2:	eb 8c                	jmp    64acbd30 <____w64_mingwthr_add_key_dtor+0x10>
64acbda4:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64acbdaa:	8d bf 00 00 00 00    	lea    0x0(%edi),%edi

64acbdb0 <____w64_mingwthr_remove_key_dtor>:
64acbdb0:	53                   	push   %ebx
64acbdb1:	83 ec 18             	sub    $0x18,%esp
64acbdb4:	a1 84 35 ad 64       	mov    0x64ad3584,%eax
64acbdb9:	8b 5c 24 20          	mov    0x20(%esp),%ebx
64acbdbd:	85 c0                	test   %eax,%eax
64acbdbf:	75 0f                	jne    64acbdd0 <____w64_mingwthr_remove_key_dtor+0x20>
64acbdc1:	83 c4 18             	add    $0x18,%esp
64acbdc4:	31 c0                	xor    %eax,%eax
64acbdc6:	5b                   	pop    %ebx
64acbdc7:	c3                   	ret
64acbdc8:	90                   	nop
64acbdc9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64acbdd0:	c7 04 24 88 35 ad 64 	movl   $0x64ad3588,(%esp)
64acbdd7:	ff 15 fc 52 ad 64    	call   *0x64ad52fc
64acbddd:	8b 15 80 35 ad 64    	mov    0x64ad3580,%edx
64acbde3:	83 ec 04             	sub    $0x4,%esp
64acbde6:	85 d2                	test   %edx,%edx
64acbde8:	74 17                	je     64acbe01 <____w64_mingwthr_remove_key_dtor+0x51>
64acbdea:	8b 02                	mov    (%edx),%eax
64acbdec:	39 c3                	cmp    %eax,%ebx
64acbdee:	75 0a                	jne    64acbdfa <____w64_mingwthr_remove_key_dtor+0x4a>
64acbdf0:	eb 4e                	jmp    64acbe40 <____w64_mingwthr_remove_key_dtor+0x90>
64acbdf2:	8b 08                	mov    (%eax),%ecx
64acbdf4:	39 d9                	cmp    %ebx,%ecx
64acbdf6:	74 28                	je     64acbe20 <____w64_mingwthr_remove_key_dtor+0x70>
64acbdf8:	89 c2                	mov    %eax,%edx
64acbdfa:	8b 42 08             	mov    0x8(%edx),%eax
64acbdfd:	85 c0                	test   %eax,%eax
64acbdff:	75 f1                	jne    64acbdf2 <____w64_mingwthr_remove_key_dtor+0x42>
64acbe01:	c7 04 24 88 35 ad 64 	movl   $0x64ad3588,(%esp)
64acbe08:	ff 15 2c 53 ad 64    	call   *0x64ad532c
64acbe0e:	83 ec 04             	sub    $0x4,%esp
64acbe11:	83 c4 18             	add    $0x18,%esp
64acbe14:	31 c0                	xor    %eax,%eax
64acbe16:	5b                   	pop    %ebx
64acbe17:	c3                   	ret
64acbe18:	90                   	nop
64acbe19:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64acbe20:	8b 48 08             	mov    0x8(%eax),%ecx
64acbe23:	89 4a 08             	mov    %ecx,0x8(%edx)
64acbe26:	89 04 24             	mov    %eax,(%esp)
64acbe29:	e8 22 06 00 00       	call   64acc450 <_free>
64acbe2e:	c7 04 24 88 35 ad 64 	movl   $0x64ad3588,(%esp)
64acbe35:	ff 15 2c 53 ad 64    	call   *0x64ad532c
64acbe3b:	83 ec 04             	sub    $0x4,%esp
64acbe3e:	eb d1                	jmp    64acbe11 <____w64_mingwthr_remove_key_dtor+0x61>
64acbe40:	8b 42 08             	mov    0x8(%edx),%eax
64acbe43:	a3 80 35 ad 64       	mov    %eax,0x64ad3580
64acbe48:	89 d0                	mov    %edx,%eax
64acbe4a:	eb da                	jmp    64acbe26 <____w64_mingwthr_remove_key_dtor+0x76>
64acbe4c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64acbe50 <___mingw_TLScallback>:
64acbe50:	53                   	push   %ebx
64acbe51:	83 ec 18             	sub    $0x18,%esp
64acbe54:	8b 44 24 24          	mov    0x24(%esp),%eax
64acbe58:	83 f8 01             	cmp    $0x1,%eax
64acbe5b:	0f 84 8f 00 00 00    	je     64acbef0 <___mingw_TLScallback+0xa0>
64acbe61:	72 2d                	jb     64acbe90 <___mingw_TLScallback+0x40>
64acbe63:	83 f8 02             	cmp    $0x2,%eax
64acbe66:	74 18                	je     64acbe80 <___mingw_TLScallback+0x30>
64acbe68:	83 f8 03             	cmp    $0x3,%eax
64acbe6b:	75 18                	jne    64acbe85 <___mingw_TLScallback+0x35>
64acbe6d:	a1 84 35 ad 64       	mov    0x64ad3584,%eax
64acbe72:	85 c0                	test   %eax,%eax
64acbe74:	74 0f                	je     64acbe85 <___mingw_TLScallback+0x35>
64acbe76:	e8 35 fe ff ff       	call   64acbcb0 <__pei386_runtime_relocator+0x2d0>
64acbe7b:	eb 08                	jmp    64acbe85 <___mingw_TLScallback+0x35>
64acbe7d:	8d 76 00             	lea    0x0(%esi),%esi
64acbe80:	e8 2b 04 00 00       	call   64acc2b0 <__fpreset>
64acbe85:	83 c4 18             	add    $0x18,%esp
64acbe88:	b8 01 00 00 00       	mov    $0x1,%eax
64acbe8d:	5b                   	pop    %ebx
64acbe8e:	c3                   	ret
64acbe8f:	90                   	nop
64acbe90:	a1 84 35 ad 64       	mov    0x64ad3584,%eax
64acbe95:	85 c0                	test   %eax,%eax
64acbe97:	0f 85 85 00 00 00    	jne    64acbf22 <___mingw_TLScallback+0xd2>
64acbe9d:	a1 84 35 ad 64       	mov    0x64ad3584,%eax
64acbea2:	83 f8 01             	cmp    $0x1,%eax
64acbea5:	75 de                	jne    64acbe85 <___mingw_TLScallback+0x35>
64acbea7:	a1 80 35 ad 64       	mov    0x64ad3580,%eax
64acbeac:	85 c0                	test   %eax,%eax
64acbeae:	74 11                	je     64acbec1 <___mingw_TLScallback+0x71>
64acbeb0:	8b 58 08             	mov    0x8(%eax),%ebx
64acbeb3:	89 04 24             	mov    %eax,(%esp)
64acbeb6:	e8 95 05 00 00       	call   64acc450 <_free>
64acbebb:	85 db                	test   %ebx,%ebx
64acbebd:	89 d8                	mov    %ebx,%eax
64acbebf:	75 ef                	jne    64acbeb0 <___mingw_TLScallback+0x60>
64acbec1:	c7 05 80 35 ad 64 00 	movl   $0x0,0x64ad3580
64acbec8:	00 00 00 
64acbecb:	c7 05 84 35 ad 64 00 	movl   $0x0,0x64ad3584
64acbed2:	00 00 00 
64acbed5:	c7 04 24 88 35 ad 64 	movl   $0x64ad3588,(%esp)
64acbedc:	ff 15 f8 52 ad 64    	call   *0x64ad52f8
64acbee2:	83 ec 04             	sub    $0x4,%esp
64acbee5:	eb 9e                	jmp    64acbe85 <___mingw_TLScallback+0x35>
64acbee7:	89 f6                	mov    %esi,%esi
64acbee9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acbef0:	a1 84 35 ad 64       	mov    0x64ad3584,%eax
64acbef5:	85 c0                	test   %eax,%eax
64acbef7:	74 17                	je     64acbf10 <___mingw_TLScallback+0xc0>
64acbef9:	c7 05 84 35 ad 64 01 	movl   $0x1,0x64ad3584
64acbf00:	00 00 00 
64acbf03:	83 c4 18             	add    $0x18,%esp
64acbf06:	b8 01 00 00 00       	mov    $0x1,%eax
64acbf0b:	5b                   	pop    %ebx
64acbf0c:	c3                   	ret
64acbf0d:	8d 76 00             	lea    0x0(%esi),%esi
64acbf10:	c7 04 24 88 35 ad 64 	movl   $0x64ad3588,(%esp)
64acbf17:	ff 15 28 53 ad 64    	call   *0x64ad5328
64acbf1d:	83 ec 04             	sub    $0x4,%esp
64acbf20:	eb d7                	jmp    64acbef9 <___mingw_TLScallback+0xa9>
64acbf22:	e8 89 fd ff ff       	call   64acbcb0 <__pei386_runtime_relocator+0x2d0>
64acbf27:	e9 71 ff ff ff       	jmp    64acbe9d <___mingw_TLScallback+0x4d>
64acbf2c:	90                   	nop
64acbf2d:	90                   	nop
64acbf2e:	90                   	nop
64acbf2f:	90                   	nop
64acbf30:	03 40 3c             	add    0x3c(%eax),%eax
64acbf33:	81 38 50 45 00 00    	cmpl   $0x4550,(%eax)
64acbf39:	74 06                	je     64acbf41 <___mingw_TLScallback+0xf1>
64acbf3b:	31 c0                	xor    %eax,%eax
64acbf3d:	0f b6 c0             	movzbl %al,%eax
64acbf40:	c3                   	ret
64acbf41:	66 81 78 18 0b 01    	cmpw   $0x10b,0x18(%eax)
64acbf47:	0f 94 c0             	sete   %al
64acbf4a:	0f b6 c0             	movzbl %al,%eax
64acbf4d:	c3                   	ret
64acbf4e:	66 90                	xchg   %ax,%ax

64acbf50 <__ValidateImageBase>:
64acbf50:	8b 44 24 04          	mov    0x4(%esp),%eax
64acbf54:	66 81 38 4d 5a       	cmpw   $0x5a4d,(%eax)
64acbf59:	74 05                	je     64acbf60 <__ValidateImageBase+0x10>
64acbf5b:	31 c0                	xor    %eax,%eax
64acbf5d:	c3                   	ret
64acbf5e:	66 90                	xchg   %ax,%ax
64acbf60:	eb ce                	jmp    64acbf30 <___mingw_TLScallback+0xe0>
64acbf62:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64acbf69:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64acbf70 <__FindPESection>:
64acbf70:	56                   	push   %esi
64acbf71:	53                   	push   %ebx
64acbf72:	8b 54 24 0c          	mov    0xc(%esp),%edx
64acbf76:	8b 5c 24 10          	mov    0x10(%esp),%ebx
64acbf7a:	03 52 3c             	add    0x3c(%edx),%edx
64acbf7d:	0f b7 72 06          	movzwl 0x6(%edx),%esi
64acbf81:	0f b7 42 14          	movzwl 0x14(%edx),%eax
64acbf85:	85 f6                	test   %esi,%esi
64acbf87:	8d 44 02 18          	lea    0x18(%edx,%eax,1),%eax
64acbf8b:	74 1b                	je     64acbfa8 <__FindPESection+0x38>
64acbf8d:	31 c9                	xor    %ecx,%ecx
64acbf8f:	90                   	nop
64acbf90:	8b 50 0c             	mov    0xc(%eax),%edx
64acbf93:	39 da                	cmp    %ebx,%edx
64acbf95:	77 07                	ja     64acbf9e <__FindPESection+0x2e>
64acbf97:	03 50 08             	add    0x8(%eax),%edx
64acbf9a:	39 d3                	cmp    %edx,%ebx
64acbf9c:	72 0c                	jb     64acbfaa <__FindPESection+0x3a>
64acbf9e:	83 c1 01             	add    $0x1,%ecx
64acbfa1:	83 c0 28             	add    $0x28,%eax
64acbfa4:	39 f1                	cmp    %esi,%ecx
64acbfa6:	75 e8                	jne    64acbf90 <__FindPESection+0x20>
64acbfa8:	31 c0                	xor    %eax,%eax
64acbfaa:	5b                   	pop    %ebx
64acbfab:	5e                   	pop    %esi
64acbfac:	c3                   	ret
64acbfad:	8d 76 00             	lea    0x0(%esi),%esi

64acbfb0 <__FindPESectionByName>:
64acbfb0:	55                   	push   %ebp
64acbfb1:	57                   	push   %edi
64acbfb2:	56                   	push   %esi
64acbfb3:	53                   	push   %ebx
64acbfb4:	31 db                	xor    %ebx,%ebx
64acbfb6:	83 ec 1c             	sub    $0x1c,%esp
64acbfb9:	8b 7c 24 30          	mov    0x30(%esp),%edi
64acbfbd:	89 3c 24             	mov    %edi,(%esp)
64acbfc0:	e8 33 04 00 00       	call   64acc3f8 <_strlen>
64acbfc5:	83 f8 08             	cmp    $0x8,%eax
64acbfc8:	77 0b                	ja     64acbfd5 <__FindPESectionByName+0x25>
64acbfca:	66 81 3d 00 00 ac 64 	cmpw   $0x5a4d,0x64ac0000
64acbfd1:	4d 5a 
64acbfd3:	74 0b                	je     64acbfe0 <__FindPESectionByName+0x30>
64acbfd5:	83 c4 1c             	add    $0x1c,%esp
64acbfd8:	89 d8                	mov    %ebx,%eax
64acbfda:	5b                   	pop    %ebx
64acbfdb:	5e                   	pop    %esi
64acbfdc:	5f                   	pop    %edi
64acbfdd:	5d                   	pop    %ebp
64acbfde:	c3                   	ret
64acbfdf:	90                   	nop
64acbfe0:	b8 00 00 ac 64       	mov    $0x64ac0000,%eax
64acbfe5:	e8 46 ff ff ff       	call   64acbf30 <___mingw_TLScallback+0xe0>
64acbfea:	85 c0                	test   %eax,%eax
64acbfec:	74 e7                	je     64acbfd5 <__FindPESectionByName+0x25>
64acbfee:	a1 3c 00 ac 64       	mov    0x64ac003c,%eax
64acbff3:	0f b7 90 14 00 ac 64 	movzwl 0x64ac0014(%eax),%edx
64acbffa:	05 00 00 ac 64       	add    $0x64ac0000,%eax
64acbfff:	0f b7 68 06          	movzwl 0x6(%eax),%ebp
64acc003:	8d 5c 10 18          	lea    0x18(%eax,%edx,1),%ebx
64acc007:	85 ed                	test   %ebp,%ebp
64acc009:	74 27                	je     64acc032 <__FindPESectionByName+0x82>
64acc00b:	31 f6                	xor    %esi,%esi
64acc00d:	8d 76 00             	lea    0x0(%esi),%esi
64acc010:	c7 44 24 08 08 00 00 	movl   $0x8,0x8(%esp)
64acc017:	00 
64acc018:	89 7c 24 04          	mov    %edi,0x4(%esp)
64acc01c:	89 1c 24             	mov    %ebx,(%esp)
64acc01f:	e8 cc 03 00 00       	call   64acc3f0 <_strncmp>
64acc024:	85 c0                	test   %eax,%eax
64acc026:	74 ad                	je     64acbfd5 <__FindPESectionByName+0x25>
64acc028:	83 c6 01             	add    $0x1,%esi
64acc02b:	83 c3 28             	add    $0x28,%ebx
64acc02e:	39 ee                	cmp    %ebp,%esi
64acc030:	75 de                	jne    64acc010 <__FindPESectionByName+0x60>
64acc032:	83 c4 1c             	add    $0x1c,%esp
64acc035:	31 db                	xor    %ebx,%ebx
64acc037:	89 d8                	mov    %ebx,%eax
64acc039:	5b                   	pop    %ebx
64acc03a:	5e                   	pop    %esi
64acc03b:	5f                   	pop    %edi
64acc03c:	5d                   	pop    %ebp
64acc03d:	c3                   	ret
64acc03e:	66 90                	xchg   %ax,%ax

64acc040 <___mingw_GetSectionForAddress>:
64acc040:	31 d2                	xor    %edx,%edx
64acc042:	66 81 3d 00 00 ac 64 	cmpw   $0x5a4d,0x64ac0000
64acc049:	4d 5a 
64acc04b:	74 03                	je     64acc050 <___mingw_GetSectionForAddress+0x10>
64acc04d:	89 d0                	mov    %edx,%eax
64acc04f:	c3                   	ret
64acc050:	56                   	push   %esi
64acc051:	53                   	push   %ebx
64acc052:	b8 00 00 ac 64       	mov    $0x64ac0000,%eax
64acc057:	e8 d4 fe ff ff       	call   64acbf30 <___mingw_TLScallback+0xe0>
64acc05c:	85 c0                	test   %eax,%eax
64acc05e:	74 4a                	je     64acc0aa <___mingw_GetSectionForAddress+0x6a>
64acc060:	a1 3c 00 ac 64       	mov    0x64ac003c,%eax
64acc065:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
64acc069:	0f b7 90 14 00 ac 64 	movzwl 0x64ac0014(%eax),%edx
64acc070:	05 00 00 ac 64       	add    $0x64ac0000,%eax
64acc075:	81 eb 00 00 ac 64    	sub    $0x64ac0000,%ebx
64acc07b:	0f b7 70 06          	movzwl 0x6(%eax),%esi
64acc07f:	8d 54 10 18          	lea    0x18(%eax,%edx,1),%edx
64acc083:	85 f6                	test   %esi,%esi
64acc085:	74 21                	je     64acc0a8 <___mingw_GetSectionForAddress+0x68>
64acc087:	31 c9                	xor    %ecx,%ecx
64acc089:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64acc090:	8b 42 0c             	mov    0xc(%edx),%eax
64acc093:	39 c3                	cmp    %eax,%ebx
64acc095:	72 07                	jb     64acc09e <___mingw_GetSectionForAddress+0x5e>
64acc097:	03 42 08             	add    0x8(%edx),%eax
64acc09a:	39 c3                	cmp    %eax,%ebx
64acc09c:	72 0c                	jb     64acc0aa <___mingw_GetSectionForAddress+0x6a>
64acc09e:	83 c1 01             	add    $0x1,%ecx
64acc0a1:	83 c2 28             	add    $0x28,%edx
64acc0a4:	39 f1                	cmp    %esi,%ecx
64acc0a6:	75 e8                	jne    64acc090 <___mingw_GetSectionForAddress+0x50>
64acc0a8:	31 d2                	xor    %edx,%edx
64acc0aa:	89 d0                	mov    %edx,%eax
64acc0ac:	5b                   	pop    %ebx
64acc0ad:	5e                   	pop    %esi
64acc0ae:	c3                   	ret
64acc0af:	90                   	nop

64acc0b0 <___mingw_GetSectionCount>:
64acc0b0:	31 d2                	xor    %edx,%edx
64acc0b2:	66 81 3d 00 00 ac 64 	cmpw   $0x5a4d,0x64ac0000
64acc0b9:	4d 5a 
64acc0bb:	74 03                	je     64acc0c0 <___mingw_GetSectionCount+0x10>
64acc0bd:	89 d0                	mov    %edx,%eax
64acc0bf:	c3                   	ret
64acc0c0:	b8 00 00 ac 64       	mov    $0x64ac0000,%eax
64acc0c5:	e8 66 fe ff ff       	call   64acbf30 <___mingw_TLScallback+0xe0>
64acc0ca:	85 c0                	test   %eax,%eax
64acc0cc:	74 ef                	je     64acc0bd <___mingw_GetSectionCount+0xd>
64acc0ce:	a1 3c 00 ac 64       	mov    0x64ac003c,%eax
64acc0d3:	0f b7 90 06 00 ac 64 	movzwl 0x64ac0006(%eax),%edx
64acc0da:	89 d0                	mov    %edx,%eax
64acc0dc:	c3                   	ret
64acc0dd:	8d 76 00             	lea    0x0(%esi),%esi

64acc0e0 <__FindPESectionExec>:
64acc0e0:	31 d2                	xor    %edx,%edx
64acc0e2:	66 81 3d 00 00 ac 64 	cmpw   $0x5a4d,0x64ac0000
64acc0e9:	4d 5a 
64acc0eb:	53                   	push   %ebx
64acc0ec:	8b 4c 24 08          	mov    0x8(%esp),%ecx
64acc0f0:	74 0e                	je     64acc100 <__FindPESectionExec+0x20>
64acc0f2:	89 d0                	mov    %edx,%eax
64acc0f4:	5b                   	pop    %ebx
64acc0f5:	c3                   	ret
64acc0f6:	8d 76 00             	lea    0x0(%esi),%esi
64acc0f9:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acc100:	b8 00 00 ac 64       	mov    $0x64ac0000,%eax
64acc105:	e8 26 fe ff ff       	call   64acbf30 <___mingw_TLScallback+0xe0>
64acc10a:	85 c0                	test   %eax,%eax
64acc10c:	74 e4                	je     64acc0f2 <__FindPESectionExec+0x12>
64acc10e:	a1 3c 00 ac 64       	mov    0x64ac003c,%eax
64acc113:	0f b7 90 14 00 ac 64 	movzwl 0x64ac0014(%eax),%edx
64acc11a:	05 00 00 ac 64       	add    $0x64ac0000,%eax
64acc11f:	0f b7 58 06          	movzwl 0x6(%eax),%ebx
64acc123:	8d 54 10 18          	lea    0x18(%eax,%edx,1),%edx
64acc127:	85 db                	test   %ebx,%ebx
64acc129:	74 1c                	je     64acc147 <__FindPESectionExec+0x67>
64acc12b:	31 c0                	xor    %eax,%eax
64acc12d:	8d 76 00             	lea    0x0(%esi),%esi
64acc130:	f6 42 27 20          	testb  $0x20,0x27(%edx)
64acc134:	74 07                	je     64acc13d <__FindPESectionExec+0x5d>
64acc136:	85 c9                	test   %ecx,%ecx
64acc138:	74 b8                	je     64acc0f2 <__FindPESectionExec+0x12>
64acc13a:	83 e9 01             	sub    $0x1,%ecx
64acc13d:	83 c0 01             	add    $0x1,%eax
64acc140:	83 c2 28             	add    $0x28,%edx
64acc143:	39 d8                	cmp    %ebx,%eax
64acc145:	75 e9                	jne    64acc130 <__FindPESectionExec+0x50>
64acc147:	31 d2                	xor    %edx,%edx
64acc149:	89 d0                	mov    %edx,%eax
64acc14b:	5b                   	pop    %ebx
64acc14c:	c3                   	ret
64acc14d:	8d 76 00             	lea    0x0(%esi),%esi

64acc150 <__GetPEImageBase>:
64acc150:	31 d2                	xor    %edx,%edx
64acc152:	66 81 3d 00 00 ac 64 	cmpw   $0x5a4d,0x64ac0000
64acc159:	4d 5a 
64acc15b:	74 03                	je     64acc160 <__GetPEImageBase+0x10>
64acc15d:	89 d0                	mov    %edx,%eax
64acc15f:	c3                   	ret
64acc160:	b8 00 00 ac 64       	mov    $0x64ac0000,%eax
64acc165:	e8 c6 fd ff ff       	call   64acbf30 <___mingw_TLScallback+0xe0>
64acc16a:	85 c0                	test   %eax,%eax
64acc16c:	b8 00 00 ac 64       	mov    $0x64ac0000,%eax
64acc171:	0f 45 d0             	cmovne %eax,%edx
64acc174:	89 d0                	mov    %edx,%eax
64acc176:	c3                   	ret
64acc177:	89 f6                	mov    %esi,%esi
64acc179:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi

64acc180 <__IsNonwritableInCurrentImage>:
64acc180:	31 c0                	xor    %eax,%eax
64acc182:	66 81 3d 00 00 ac 64 	cmpw   $0x5a4d,0x64ac0000
64acc189:	4d 5a 
64acc18b:	74 03                	je     64acc190 <__IsNonwritableInCurrentImage+0x10>
64acc18d:	c3                   	ret
64acc18e:	66 90                	xchg   %ax,%ax
64acc190:	56                   	push   %esi
64acc191:	53                   	push   %ebx
64acc192:	b8 00 00 ac 64       	mov    $0x64ac0000,%eax
64acc197:	e8 94 fd ff ff       	call   64acbf30 <___mingw_TLScallback+0xe0>
64acc19c:	85 c0                	test   %eax,%eax
64acc19e:	74 4a                	je     64acc1ea <__IsNonwritableInCurrentImage+0x6a>
64acc1a0:	a1 3c 00 ac 64       	mov    0x64ac003c,%eax
64acc1a5:	8b 5c 24 0c          	mov    0xc(%esp),%ebx
64acc1a9:	8d 90 00 00 ac 64    	lea    0x64ac0000(%eax),%edx
64acc1af:	0f b7 80 14 00 ac 64 	movzwl 0x64ac0014(%eax),%eax
64acc1b6:	81 eb 00 00 ac 64    	sub    $0x64ac0000,%ebx
64acc1bc:	0f b7 72 06          	movzwl 0x6(%edx),%esi
64acc1c0:	8d 44 02 18          	lea    0x18(%edx,%eax,1),%eax
64acc1c4:	85 f6                	test   %esi,%esi
64acc1c6:	74 20                	je     64acc1e8 <__IsNonwritableInCurrentImage+0x68>
64acc1c8:	31 c9                	xor    %ecx,%ecx
64acc1ca:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64acc1d0:	8b 50 0c             	mov    0xc(%eax),%edx
64acc1d3:	39 d3                	cmp    %edx,%ebx
64acc1d5:	72 07                	jb     64acc1de <__IsNonwritableInCurrentImage+0x5e>
64acc1d7:	03 50 08             	add    0x8(%eax),%edx
64acc1da:	39 d3                	cmp    %edx,%ebx
64acc1dc:	72 12                	jb     64acc1f0 <__IsNonwritableInCurrentImage+0x70>
64acc1de:	83 c1 01             	add    $0x1,%ecx
64acc1e1:	83 c0 28             	add    $0x28,%eax
64acc1e4:	39 f1                	cmp    %esi,%ecx
64acc1e6:	75 e8                	jne    64acc1d0 <__IsNonwritableInCurrentImage+0x50>
64acc1e8:	31 c0                	xor    %eax,%eax
64acc1ea:	5b                   	pop    %ebx
64acc1eb:	5e                   	pop    %esi
64acc1ec:	f3 c3                	repz ret
64acc1ee:	66 90                	xchg   %ax,%ax
64acc1f0:	8b 40 24             	mov    0x24(%eax),%eax
64acc1f3:	5b                   	pop    %ebx
64acc1f4:	5e                   	pop    %esi
64acc1f5:	f7 d0                	not    %eax
64acc1f7:	c1 e8 1f             	shr    $0x1f,%eax
64acc1fa:	eb f0                	jmp    64acc1ec <__IsNonwritableInCurrentImage+0x6c>
64acc1fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

64acc200 <___mingw_enum_import_library_names>:
64acc200:	57                   	push   %edi
64acc201:	56                   	push   %esi
64acc202:	31 f6                	xor    %esi,%esi
64acc204:	66 81 3d 00 00 ac 64 	cmpw   $0x5a4d,0x64ac0000
64acc20b:	4d 5a 
64acc20d:	53                   	push   %ebx
64acc20e:	8b 5c 24 10          	mov    0x10(%esp),%ebx
64acc212:	74 0c                	je     64acc220 <___mingw_enum_import_library_names+0x20>
64acc214:	89 f0                	mov    %esi,%eax
64acc216:	5b                   	pop    %ebx
64acc217:	5e                   	pop    %esi
64acc218:	5f                   	pop    %edi
64acc219:	c3                   	ret
64acc21a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
64acc220:	b8 00 00 ac 64       	mov    $0x64ac0000,%eax
64acc225:	e8 06 fd ff ff       	call   64acbf30 <___mingw_TLScallback+0xe0>
64acc22a:	85 c0                	test   %eax,%eax
64acc22c:	74 e6                	je     64acc214 <___mingw_enum_import_library_names+0x14>
64acc22e:	a1 3c 00 ac 64       	mov    0x64ac003c,%eax
64acc233:	8d 88 00 00 ac 64    	lea    0x64ac0000(%eax),%ecx
64acc239:	8b 80 80 00 ac 64    	mov    0x64ac0080(%eax),%eax
64acc23f:	85 c0                	test   %eax,%eax
64acc241:	74 d1                	je     64acc214 <___mingw_enum_import_library_names+0x14>
64acc243:	0f b7 79 06          	movzwl 0x6(%ecx),%edi
64acc247:	0f b7 51 14          	movzwl 0x14(%ecx),%edx
64acc24b:	85 ff                	test   %edi,%edi
64acc24d:	8d 54 11 18          	lea    0x18(%ecx,%edx,1),%edx
64acc251:	74 c1                	je     64acc214 <___mingw_enum_import_library_names+0x14>
64acc253:	8b 4a 0c             	mov    0xc(%edx),%ecx
64acc256:	39 c8                	cmp    %ecx,%eax
64acc258:	72 07                	jb     64acc261 <___mingw_enum_import_library_names+0x61>
64acc25a:	03 4a 08             	add    0x8(%edx),%ecx
64acc25d:	39 c8                	cmp    %ecx,%eax
64acc25f:	72 12                	jb     64acc273 <___mingw_enum_import_library_names+0x73>
64acc261:	83 c6 01             	add    $0x1,%esi
64acc264:	83 c2 28             	add    $0x28,%edx
64acc267:	39 fe                	cmp    %edi,%esi
64acc269:	75 e8                	jne    64acc253 <___mingw_enum_import_library_names+0x53>
64acc26b:	31 f6                	xor    %esi,%esi
64acc26d:	89 f0                	mov    %esi,%eax
64acc26f:	5b                   	pop    %ebx
64acc270:	5e                   	pop    %esi
64acc271:	5f                   	pop    %edi
64acc272:	c3                   	ret
64acc273:	05 00 00 ac 64       	add    $0x64ac0000,%eax
64acc278:	75 0c                	jne    64acc286 <___mingw_enum_import_library_names+0x86>
64acc27a:	eb ef                	jmp    64acc26b <___mingw_enum_import_library_names+0x6b>
64acc27c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
64acc280:	83 eb 01             	sub    $0x1,%ebx
64acc283:	83 c0 14             	add    $0x14,%eax
64acc286:	8b 48 04             	mov    0x4(%eax),%ecx
64acc289:	85 c9                	test   %ecx,%ecx
64acc28b:	75 07                	jne    64acc294 <___mingw_enum_import_library_names+0x94>
64acc28d:	8b 50 0c             	mov    0xc(%eax),%edx
64acc290:	85 d2                	test   %edx,%edx
64acc292:	74 d7                	je     64acc26b <___mingw_enum_import_library_names+0x6b>
64acc294:	85 db                	test   %ebx,%ebx
64acc296:	7f e8                	jg     64acc280 <___mingw_enum_import_library_names+0x80>
64acc298:	8b 70 0c             	mov    0xc(%eax),%esi
64acc29b:	5b                   	pop    %ebx
64acc29c:	81 c6 00 00 ac 64    	add    $0x64ac0000,%esi
64acc2a2:	89 f0                	mov    %esi,%eax
64acc2a4:	5e                   	pop    %esi
64acc2a5:	5f                   	pop    %edi
64acc2a6:	c3                   	ret
64acc2a7:	90                   	nop
64acc2a8:	90                   	nop
64acc2a9:	90                   	nop
64acc2aa:	90                   	nop
64acc2ab:	90                   	nop
64acc2ac:	90                   	nop
64acc2ad:	90                   	nop
64acc2ae:	90                   	nop
64acc2af:	90                   	nop

64acc2b0 <__fpreset>:
64acc2b0:	db e3                	fninit
64acc2b2:	c3                   	ret
64acc2b3:	90                   	nop
64acc2b4:	90                   	nop
64acc2b5:	90                   	nop
64acc2b6:	90                   	nop
64acc2b7:	90                   	nop
64acc2b8:	90                   	nop
64acc2b9:	90                   	nop
64acc2ba:	90                   	nop
64acc2bb:	90                   	nop
64acc2bc:	90                   	nop
64acc2bd:	90                   	nop
64acc2be:	90                   	nop
64acc2bf:	90                   	nop

64acc2c0 <___register_frame_info>:
64acc2c0:	ff 25 20 54 ad 64    	jmp    *0x64ad5420
64acc2c6:	90                   	nop
64acc2c7:	90                   	nop

64acc2c8 <___deregister_frame_info>:
64acc2c8:	ff 25 1c 54 ad 64    	jmp    *0x64ad541c
64acc2ce:	90                   	nop
64acc2cf:	90                   	nop

64acc2d0 <___chkstk_ms>:
64acc2d0:	51                   	push   %ecx
64acc2d1:	50                   	push   %eax
64acc2d2:	3d 00 10 00 00       	cmp    $0x1000,%eax
64acc2d7:	8d 4c 24 0c          	lea    0xc(%esp),%ecx
64acc2db:	72 15                	jb     64acc2f2 <___chkstk_ms+0x22>
64acc2dd:	81 e9 00 10 00 00    	sub    $0x1000,%ecx
64acc2e3:	83 09 00             	orl    $0x0,(%ecx)
64acc2e6:	2d 00 10 00 00       	sub    $0x1000,%eax
64acc2eb:	3d 00 10 00 00       	cmp    $0x1000,%eax
64acc2f0:	77 eb                	ja     64acc2dd <___chkstk_ms+0xd>
64acc2f2:	29 c1                	sub    %eax,%ecx
64acc2f4:	83 09 00             	orl    $0x0,(%ecx)
64acc2f7:	58                   	pop    %eax
64acc2f8:	59                   	pop    %ecx
64acc2f9:	c3                   	ret
64acc2fa:	90                   	nop
64acc2fb:	90                   	nop
64acc2fc:	66 90                	xchg   %ax,%ax
64acc2fe:	66 90                	xchg   %ax,%ax

64acc300 <_DllEntryPoint@12>:
64acc300:	b8 01 00 00 00       	mov    $0x1,%eax
64acc305:	c2 0c 00             	ret    $0xc
64acc308:	90                   	nop
64acc309:	90                   	nop
64acc30a:	90                   	nop
64acc30b:	90                   	nop
64acc30c:	90                   	nop
64acc30d:	90                   	nop
64acc30e:	90                   	nop
64acc30f:	90                   	nop

64acc310 <_DllMain@12>:
64acc310:	b8 01 00 00 00       	mov    $0x1,%eax
64acc315:	c2 0c 00             	ret    $0xc
64acc318:	90                   	nop
64acc319:	90                   	nop
64acc31a:	90                   	nop
64acc31b:	90                   	nop
64acc31c:	90                   	nop
64acc31d:	90                   	nop
64acc31e:	90                   	nop
64acc31f:	90                   	nop

64acc320 <___ms_vsnprintf>:
64acc320:	e9 4b 01 00 00       	jmp    64acc470 <__vsnprintf>
64acc325:	90                   	nop
64acc326:	90                   	nop
64acc327:	90                   	nop
64acc328:	90                   	nop
64acc329:	90                   	nop
64acc32a:	90                   	nop
64acc32b:	90                   	nop
64acc32c:	90                   	nop
64acc32d:	90                   	nop
64acc32e:	90                   	nop
64acc32f:	90                   	nop

64acc330 <_ldexp>:
64acc330:	83 ec 1c             	sub    $0x1c,%esp
64acc333:	dd 44 24 20          	fldl   0x20(%esp)
64acc337:	d9 e5                	fxam
64acc339:	9b df e0             	fstsw  %ax
64acc33c:	66 c1 e8 08          	shr    $0x8,%ax
64acc340:	83 e0 01             	and    $0x1,%eax
64acc343:	75 6d                	jne    64acc3b2 <_ldexp+0x82>
64acc345:	d9 ee                	fldz
64acc347:	db e9                	fucomi %st(1),%st
64acc349:	0f 9b c2             	setnp  %dl
64acc34c:	0f 44 c2             	cmove  %edx,%eax
64acc34f:	84 c0                	test   %al,%al
64acc351:	75 5d                	jne    64acc3b0 <_ldexp+0x80>
64acc353:	db 44 24 28          	fildl  0x28(%esp)
64acc357:	d9 c9                	fxch   %st(1)
64acc359:	d9 ca                	fxch   %st(2)
64acc35b:	d9 fd                	fscale
64acc35d:	dd d9                	fstp   %st(1)
64acc35f:	d9 e5                	fxam
64acc361:	9b df e0             	fstsw  %ax
64acc364:	66 c1 e8 08          	shr    $0x8,%ax
64acc368:	83 e0 01             	and    $0x1,%eax
64acc36b:	75 16                	jne    64acc383 <_ldexp+0x53>
64acc36d:	db e9                	fucomi %st(1),%st
64acc36f:	dd d9                	fstp   %st(1)
64acc371:	0f 9b c2             	setnp  %dl
64acc374:	d9 c0                	fld    %st(0)
64acc376:	0f 44 c2             	cmove  %edx,%eax
64acc379:	84 c0                	test   %al,%al
64acc37b:	75 13                	jne    64acc390 <_ldexp+0x60>
64acc37d:	dd d9                	fstp   %st(1)
64acc37f:	83 c4 1c             	add    $0x1c,%esp
64acc382:	c3                   	ret
64acc383:	dd d9                	fstp   %st(1)
64acc385:	eb 0b                	jmp    64acc392 <_ldexp+0x62>
64acc387:	89 f6                	mov    %esi,%esi
64acc389:	8d bc 27 00 00 00 00 	lea    0x0(%edi,%eiz,1),%edi
64acc390:	dd d8                	fstp   %st(0)
64acc392:	dd 5c 24 08          	fstpl  0x8(%esp)
64acc396:	e8 f5 00 00 00       	call   64acc490 <__errno>
64acc39b:	dd 44 24 08          	fldl   0x8(%esp)
64acc39f:	c7 00 22 00 00 00    	movl   $0x22,(%eax)
64acc3a5:	83 c4 1c             	add    $0x1c,%esp
64acc3a8:	c3                   	ret
64acc3a9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
64acc3b0:	dd d8                	fstp   %st(0)
64acc3b2:	83 c4 1c             	add    $0x1c,%esp
64acc3b5:	c3                   	ret
64acc3b6:	90                   	nop
64acc3b7:	90                   	nop
64acc3b8:	90                   	nop
64acc3b9:	90                   	nop
64acc3ba:	90                   	nop
64acc3bb:	90                   	nop
64acc3bc:	90                   	nop
64acc3bd:	90                   	nop
64acc3be:	90                   	nop
64acc3bf:	90                   	nop

64acc3c0 <_vfprintf>:
64acc3c0:	ff 25 d8 53 ad 64    	jmp    *0x64ad53d8
64acc3c6:	90                   	nop
64acc3c7:	90                   	nop

64acc3c8 <__time32>:
64acc3c8:	ff 25 d0 53 ad 64    	jmp    *0x64ad53d0
64acc3ce:	90                   	nop
64acc3cf:	90                   	nop

64acc3d0 <_strtoul>:
64acc3d0:	ff 25 cc 53 ad 64    	jmp    *0x64ad53cc
64acc3d6:	90                   	nop
64acc3d7:	90                   	nop

64acc3d8 <_strtok>:
64acc3d8:	ff 25 c8 53 ad 64    	jmp    *0x64ad53c8
64acc3de:	90                   	nop
64acc3df:	90                   	nop

64acc3e0 <_strstr>:
64acc3e0:	ff 25 c4 53 ad 64    	jmp    *0x64ad53c4
64acc3e6:	90                   	nop
64acc3e7:	90                   	nop

64acc3e8 <_strncpy>:
64acc3e8:	ff 25 c0 53 ad 64    	jmp    *0x64ad53c0
64acc3ee:	90                   	nop
64acc3ef:	90                   	nop

64acc3f0 <_strncmp>:
64acc3f0:	ff 25 bc 53 ad 64    	jmp    *0x64ad53bc
64acc3f6:	90                   	nop
64acc3f7:	90                   	nop

64acc3f8 <_strlen>:
64acc3f8:	ff 25 b8 53 ad 64    	jmp    *0x64ad53b8
64acc3fe:	90                   	nop
64acc3ff:	90                   	nop

64acc400 <_strcpy>:
64acc400:	ff 25 b4 53 ad 64    	jmp    *0x64ad53b4
64acc406:	90                   	nop
64acc407:	90                   	nop

64acc408 <_strchr>:
64acc408:	ff 25 b0 53 ad 64    	jmp    *0x64ad53b0
64acc40e:	90                   	nop
64acc40f:	90                   	nop

64acc410 <_strcat>:
64acc410:	ff 25 ac 53 ad 64    	jmp    *0x64ad53ac
64acc416:	90                   	nop
64acc417:	90                   	nop

64acc418 <_sscanf>:
64acc418:	ff 25 a8 53 ad 64    	jmp    *0x64ad53a8
64acc41e:	90                   	nop
64acc41f:	90                   	nop

64acc420 <_sprintf>:
64acc420:	ff 25 a4 53 ad 64    	jmp    *0x64ad53a4
64acc426:	90                   	nop
64acc427:	90                   	nop

64acc428 <_memset>:
64acc428:	ff 25 a0 53 ad 64    	jmp    *0x64ad53a0
64acc42e:	90                   	nop
64acc42f:	90                   	nop

64acc430 <_memcpy>:
64acc430:	ff 25 9c 53 ad 64    	jmp    *0x64ad539c
64acc436:	90                   	nop
64acc437:	90                   	nop

64acc438 <_memcmp>:
64acc438:	ff 25 98 53 ad 64    	jmp    *0x64ad5398
64acc43e:	90                   	nop
64acc43f:	90                   	nop

64acc440 <_malloc>:
64acc440:	ff 25 94 53 ad 64    	jmp    *0x64ad5394
64acc446:	90                   	nop
64acc447:	90                   	nop

64acc448 <_fwrite>:
64acc448:	ff 25 90 53 ad 64    	jmp    *0x64ad5390
64acc44e:	90                   	nop
64acc44f:	90                   	nop

64acc450 <_free>:
64acc450:	ff 25 8c 53 ad 64    	jmp    *0x64ad538c
64acc456:	90                   	nop
64acc457:	90                   	nop

64acc458 <_calloc>:
64acc458:	ff 25 88 53 ad 64    	jmp    *0x64ad5388
64acc45e:	90                   	nop
64acc45f:	90                   	nop

64acc460 <_atoi>:
64acc460:	ff 25 84 53 ad 64    	jmp    *0x64ad5384
64acc466:	90                   	nop
64acc467:	90                   	nop

64acc468 <_abort>:
64acc468:	ff 25 80 53 ad 64    	jmp    *0x64ad5380
64acc46e:	90                   	nop
64acc46f:	90                   	nop

64acc470 <__vsnprintf>:
64acc470:	ff 25 7c 53 ad 64    	jmp    *0x64ad537c
64acc476:	90                   	nop
64acc477:	90                   	nop

64acc478 <__unlock>:
64acc478:	ff 25 78 53 ad 64    	jmp    *0x64ad5378
64acc47e:	90                   	nop
64acc47f:	90                   	nop

64acc480 <__lock>:
64acc480:	ff 25 6c 53 ad 64    	jmp    *0x64ad536c
64acc486:	90                   	nop
64acc487:	90                   	nop

64acc488 <__initterm>:
64acc488:	ff 25 64 53 ad 64    	jmp    *0x64ad5364
64acc48e:	90                   	nop
64acc48f:	90                   	nop

64acc490 <__errno>:
64acc490:	ff 25 60 53 ad 64    	jmp    *0x64ad5360
64acc496:	90                   	nop
64acc497:	90                   	nop

64acc498 <__amsg_exit>:
64acc498:	ff 25 5c 53 ad 64    	jmp    *0x64ad535c
64acc49e:	90                   	nop
64acc49f:	90                   	nop

64acc4a0 <___dllonexit>:
64acc4a0:	ff 25 58 53 ad 64    	jmp    *0x64ad5358
64acc4a6:	90                   	nop
64acc4a7:	90                   	nop
64acc4a8:	66 90                	xchg   %ax,%ax
64acc4aa:	66 90                	xchg   %ax,%ax
64acc4ac:	66 90                	xchg   %ax,%ax
64acc4ae:	66 90                	xchg   %ax,%ax
64acc4b0:	55                   	push   %ebp
64acc4b1:	89 e5                	mov    %esp,%ebp
64acc4b3:	5d                   	pop    %ebp
64acc4b4:	e9 87 4f ff ff       	jmp    64ac1440 <___gcc_register_frame>
64acc4b9:	90                   	nop
64acc4ba:	90                   	nop
64acc4bb:	90                   	nop
64acc4bc:	90                   	nop
64acc4bd:	90                   	nop
64acc4be:	90                   	nop
64acc4bf:	90                   	nop

64acc4c0 <__CTOR_LIST__>:
64acc4c0:	ff                   	(bad)
64acc4c1:	ff                   	(bad)
64acc4c2:	ff                   	(bad)
64acc4c3:	ff b0 c4 ac 64 00    	push   0x64acc4(%eax)
64acc4c9:	00 00                	add    %al,(%eax)
	...

64acc4cc <__DTOR_LIST__>:
64acc4cc:	ff                   	(bad)
64acc4cd:	ff                   	(bad)
64acc4ce:	ff                   	(bad)
64acc4cf:	ff 00                	incl   (%eax)
64acc4d1:	00 00                	add    %al,(%eax)
	...
