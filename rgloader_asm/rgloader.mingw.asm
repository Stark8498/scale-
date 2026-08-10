
/workspace/curic_scale++/curic_scale_pp/rgloader/rgloader.mingw.so:     file format pei-i386


Disassembly of section .text:

6cd41000 <_DllMainCRTStartup@12-0x58>:
6cd41000:	55                   	push   %ebp
6cd41001:	89 e5                	mov    %esp,%ebp
6cd41003:	53                   	push   %ebx
6cd41004:	83 ec 14             	sub    $0x14,%esp
6cd41007:	8b 15 00 50 d5 6c    	mov    0x6cd55000,%edx
6cd4100d:	85 d2                	test   %edx,%edx
6cd4100f:	74 34                	je     6cd41045 <_DllMainCRTStartup@12-0x13>
6cd41011:	8b 1d 04 50 d5 6c    	mov    0x6cd55004,%ebx
6cd41017:	83 eb 04             	sub    $0x4,%ebx
6cd4101a:	39 da                	cmp    %ebx,%edx
6cd4101c:	77 15                	ja     6cd41033 <_DllMainCRTStartup@12-0x25>
6cd4101e:	8b 03                	mov    (%ebx),%eax
6cd41020:	85 c0                	test   %eax,%eax
6cd41022:	74 f3                	je     6cd41017 <_DllMainCRTStartup@12-0x41>
6cd41024:	ff d0                	call   *%eax
6cd41026:	8b 15 00 50 d5 6c    	mov    0x6cd55000,%edx
6cd4102c:	83 eb 04             	sub    $0x4,%ebx
6cd4102f:	39 da                	cmp    %ebx,%edx
6cd41031:	76 eb                	jbe    6cd4101e <_DllMainCRTStartup@12-0x3a>
6cd41033:	89 14 24             	mov    %edx,(%esp)
6cd41036:	e8 21 ed 00 00       	call   6cd4fd5c <_free>
6cd4103b:	c7 05 00 50 d5 6c 00 	movl   $0x0,0x6cd55000
6cd41042:	00 00 00 
6cd41045:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
6cd4104c:	e8 13 ed 00 00       	call   6cd4fd64 <_fflush>
6cd41051:	83 c4 14             	add    $0x14,%esp
6cd41054:	5b                   	pop    %ebx
6cd41055:	c9                   	leave
6cd41056:	c3                   	ret
6cd41057:	90                   	nop

6cd41058 <_DllMainCRTStartup@12>:
6cd41058:	55                   	push   %ebp
6cd41059:	89 e5                	mov    %esp,%ebp
6cd4105b:	57                   	push   %edi
6cd4105c:	56                   	push   %esi
6cd4105d:	53                   	push   %ebx
6cd4105e:	83 ec 2c             	sub    $0x2c,%esp
6cd41061:	8b 75 08             	mov    0x8(%ebp),%esi
6cd41064:	8b 5d 0c             	mov    0xc(%ebp),%ebx
6cd41067:	8b 7d 10             	mov    0x10(%ebp),%edi
6cd4106a:	83 fb 01             	cmp    $0x1,%ebx
6cd4106d:	74 3d                	je     6cd410ac <_DllMainCRTStartup@12+0x54>
6cd4106f:	89 7c 24 08          	mov    %edi,0x8(%esp)
6cd41073:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd41077:	89 34 24             	mov    %esi,(%esp)
6cd4107a:	e8 0d a1 00 00       	call   6cd4b18c <_DllMain@12>
6cd4107f:	83 ec 0c             	sub    $0xc,%esp
6cd41082:	85 db                	test   %ebx,%ebx
6cd41084:	75 19                	jne    6cd4109f <_DllMainCRTStartup@12+0x47>
6cd41086:	8b 15 00 50 d5 6c    	mov    0x6cd55000,%edx
6cd4108c:	85 d2                	test   %edx,%edx
6cd4108e:	0f 84 84 00 00 00    	je     6cd41118 <_DllMainCRTStartup@12+0xc0>
6cd41094:	89 45 e4             	mov    %eax,-0x1c(%ebp)
6cd41097:	e8 64 ff ff ff       	call   6cd41000 <_DllMainCRTStartup@12-0x58>
6cd4109c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd4109f:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd410a2:	5b                   	pop    %ebx
6cd410a3:	5e                   	pop    %esi
6cd410a4:	5f                   	pop    %edi
6cd410a5:	c9                   	leave
6cd410a6:	c2 0c 00             	ret    $0xc
6cd410a9:	8d 76 00             	lea    0x0(%esi),%esi
6cd410ac:	c7 04 24 80 00 00 00 	movl   $0x80,(%esp)
6cd410b3:	e8 b4 ec 00 00       	call   6cd4fd6c <_malloc>
6cd410b8:	a3 00 50 d5 6c       	mov    %eax,0x6cd55000
6cd410bd:	85 c0                	test   %eax,%eax
6cd410bf:	74 63                	je     6cd41124 <_DllMainCRTStartup@12+0xcc>
6cd410c1:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
6cd410c7:	a3 04 50 d5 6c       	mov    %eax,0x6cd55004
6cd410cc:	a1 e8 46 d5 6c       	mov    0x6cd546e8,%eax
6cd410d1:	85 c0                	test   %eax,%eax
6cd410d3:	74 14                	je     6cd410e9 <_DllMainCRTStartup@12+0x91>
6cd410d5:	89 7c 24 08          	mov    %edi,0x8(%esp)
6cd410d9:	c7 44 24 04 02 00 00 	movl   $0x2,0x4(%esp)
6cd410e0:	00 
6cd410e1:	89 34 24             	mov    %esi,(%esp)
6cd410e4:	ff d0                	call   *%eax
6cd410e6:	83 ec 0c             	sub    $0xc,%esp
6cd410e9:	e8 da a1 00 00       	call   6cd4b2c8 <__pei386_runtime_relocator>
6cd410ee:	e8 1d a4 00 00       	call   6cd4b510 <___main>
6cd410f3:	89 7c 24 08          	mov    %edi,0x8(%esp)
6cd410f7:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd410fe:	00 
6cd410ff:	89 34 24             	mov    %esi,(%esp)
6cd41102:	e8 85 a0 00 00       	call   6cd4b18c <_DllMain@12>
6cd41107:	83 ec 0c             	sub    $0xc,%esp
6cd4110a:	85 c0                	test   %eax,%eax
6cd4110c:	74 86                	je     6cd41094 <_DllMainCRTStartup@12+0x3c>
6cd4110e:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd41111:	5b                   	pop    %ebx
6cd41112:	5e                   	pop    %esi
6cd41113:	5f                   	pop    %edi
6cd41114:	c9                   	leave
6cd41115:	c2 0c 00             	ret    $0xc
6cd41118:	31 c0                	xor    %eax,%eax
6cd4111a:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4111d:	5b                   	pop    %ebx
6cd4111e:	5e                   	pop    %esi
6cd4111f:	5f                   	pop    %edi
6cd41120:	c9                   	leave
6cd41121:	c2 0c 00             	ret    $0xc
6cd41124:	e8 4b ec 00 00       	call   6cd4fd74 <__errno>
6cd41129:	c7 00 0c 00 00 00    	movl   $0xc,(%eax)
6cd4112f:	31 c0                	xor    %eax,%eax
6cd41131:	e9 69 ff ff ff       	jmp    6cd4109f <_DllMainCRTStartup@12+0x47>
6cd41136:	66 90                	xchg   %ax,%ax

6cd41138 <_atexit>:
6cd41138:	55                   	push   %ebp
6cd41139:	89 e5                	mov    %esp,%ebp
6cd4113b:	83 ec 18             	sub    $0x18,%esp
6cd4113e:	c7 44 24 08 04 50 d5 	movl   $0x6cd55004,0x8(%esp)
6cd41145:	6c 
6cd41146:	c7 44 24 04 00 50 d5 	movl   $0x6cd55000,0x4(%esp)
6cd4114d:	6c 
6cd4114e:	8b 45 08             	mov    0x8(%ebp),%eax
6cd41151:	89 04 24             	mov    %eax,(%esp)
6cd41154:	e8 23 ec 00 00       	call   6cd4fd7c <___dllonexit>
6cd41159:	83 f8 01             	cmp    $0x1,%eax
6cd4115c:	19 c0                	sbb    %eax,%eax
6cd4115e:	c9                   	leave
6cd4115f:	c3                   	ret

6cd41160 <__onexit>:
6cd41160:	55                   	push   %ebp
6cd41161:	89 e5                	mov    %esp,%ebp
6cd41163:	83 ec 18             	sub    $0x18,%esp
6cd41166:	c7 44 24 08 04 50 d5 	movl   $0x6cd55004,0x8(%esp)
6cd4116d:	6c 
6cd4116e:	c7 44 24 04 00 50 d5 	movl   $0x6cd55000,0x4(%esp)
6cd41175:	6c 
6cd41176:	8b 45 08             	mov    0x8(%ebp),%eax
6cd41179:	89 04 24             	mov    %eax,(%esp)
6cd4117c:	e8 fb eb 00 00       	call   6cd4fd7c <___dllonexit>
6cd41181:	c9                   	leave
6cd41182:	c3                   	ret
6cd41183:	90                   	nop

6cd41184 <___gcc_register_frame>:
6cd41184:	55                   	push   %ebp
6cd41185:	89 e5                	mov    %esp,%ebp
6cd41187:	83 ec 18             	sub    $0x18,%esp
6cd4118a:	8b 0d 00 11 d5 6c    	mov    0x6cd51100,%ecx
6cd41190:	85 c9                	test   %ecx,%ecx
6cd41192:	74 31                	je     6cd411c5 <___gcc_register_frame+0x41>
6cd41194:	c7 04 24 00 20 d5 6c 	movl   $0x6cd52000,(%esp)
6cd4119b:	e8 a8 ec 00 00       	call   6cd4fe48 <_GetModuleHandleA@4>
6cd411a0:	52                   	push   %edx
6cd411a1:	85 c0                	test   %eax,%eax
6cd411a3:	74 23                	je     6cd411c8 <___gcc_register_frame+0x44>
6cd411a5:	c7 44 24 04 0e 20 d5 	movl   $0x6cd5200e,0x4(%esp)
6cd411ac:	6c 
6cd411ad:	89 04 24             	mov    %eax,(%esp)
6cd411b0:	e8 9b ec 00 00       	call   6cd4fe50 <_GetProcAddress@8>
6cd411b5:	83 ec 08             	sub    $0x8,%esp
6cd411b8:	85 c0                	test   %eax,%eax
6cd411ba:	74 09                	je     6cd411c5 <___gcc_register_frame+0x41>
6cd411bc:	c7 04 24 00 11 d5 6c 	movl   $0x6cd51100,(%esp)
6cd411c3:	ff d0                	call   *%eax
6cd411c5:	c9                   	leave
6cd411c6:	c3                   	ret
6cd411c7:	90                   	nop
6cd411c8:	b8 00 00 00 00       	mov    $0x0,%eax
6cd411cd:	eb e9                	jmp    6cd411b8 <___gcc_register_frame+0x34>
6cd411cf:	90                   	nop

6cd411d0 <___gcc_deregister_frame>:
6cd411d0:	55                   	push   %ebp
6cd411d1:	89 e5                	mov    %esp,%ebp
6cd411d3:	c9                   	leave
6cd411d4:	c3                   	ret
6cd411d5:	90                   	nop
6cd411d6:	90                   	nop
6cd411d7:	90                   	nop

6cd411d8 <_rgloader_get_const>:
6cd411d8:	55                   	push   %ebp
6cd411d9:	89 e5                	mov    %esp,%ebp
6cd411db:	53                   	push   %ebx
6cd411dc:	83 ec 24             	sub    $0x24,%esp
6cd411df:	a1                   	.byte 0xa1

6cd411e0 <__fu0__ruby_current_node>:
6cd411e0:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd411e4:	85 c0                	test   %eax,%eax
6cd411e6:	0f 84 84 00 00 00    	je     6cd41270 <__fu0__ruby_current_node+0x90>
6cd411ec:	8b 40 04             	mov    0x4(%eax),%eax
6cd411ef:	89 04 24             	mov    %eax,(%esp)
6cd411f2:	e8 99 9d 00 00       	call   6cd4af90 <_rb_str_new2>
6cd411f7:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd411fb:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd41200:	89 04 24             	mov    %eax,(%esp)
6cd41203:	e8 90 9d 00 00       	call   6cd4af98 <_rb_hash_aref>
6cd41208:	89 c3                	mov    %eax,%ebx
6cd4120a:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd4120d:	89 44 24 0c          	mov    %eax,0xc(%esp)
6cd41211:	c7 44 24 08 24 20 d5 	movl   $0x6cd52024,0x8(%esp)
6cd41218:	6c 
6cd41219:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd4121c:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41220:	8b 45 08             	mov    0x8(%ebp),%eax
6cd41223:	89 04 24             	mov    %eax,(%esp)
6cd41226:	e8 75 9d 00 00       	call   6cd4afa0 <_rb_scan_args>
6cd4122b:	48                   	dec    %eax
6cd4122c:	74 4a                	je     6cd41278 <__fu0__ruby_current_node+0x98>
6cd4122e:	83 fb 04             	cmp    $0x4,%ebx
6cd41231:	75 0d                	jne    6cd41240 <__fu0__ruby_current_node+0x60>
6cd41233:	a1 b4 50 d5 6c       	mov    0x6cd550b4,%eax
6cd41238:	83 c4 24             	add    $0x24,%esp
6cd4123b:	5b                   	pop    %ebx
6cd4123c:	c9                   	leave
6cd4123d:	c3                   	ret
6cd4123e:	66 90                	xchg   %ax,%ax
6cd41240:	c7 04 24 27 20 d5 6c 	movl   $0x6cd52027,(%esp)
6cd41247:	e8 5c 9d 00 00       	call   6cd4afa8 <_rb_intern>
6cd4124c:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd41250:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd41257:	00 
6cd41258:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4125c:	a1 b4 50 d5 6c       	mov    0x6cd550b4,%eax
6cd41261:	89 04 24             	mov    %eax,(%esp)
6cd41264:	e8 47 9d 00 00       	call   6cd4afb0 <_rb_funcall>
6cd41269:	83 c4 24             	add    $0x24,%esp
6cd4126c:	5b                   	pop    %ebx
6cd4126d:	c9                   	leave
6cd4126e:	c3                   	ret
6cd4126f:	90                   	nop
6cd41270:	31 c0                	xor    %eax,%eax
6cd41272:	e9 78 ff ff ff       	jmp    6cd411ef <__fu0__ruby_current_node+0xf>
6cd41277:	90                   	nop
6cd41278:	8b 45 f4             	mov    -0xc(%ebp),%eax
6cd4127b:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4127f:	a1 b4 50 d5 6c       	mov    0x6cd550b4,%eax
6cd41284:	89 04 24             	mov    %eax,(%esp)
6cd41287:	e8 0c 9d 00 00       	call   6cd4af98 <_rb_hash_aref>
6cd4128c:	83 f8 04             	cmp    $0x4,%eax
6cd4128f:	75 a7                	jne    6cd41238 <__fu0__ruby_current_node+0x58>
6cd41291:	83 fb 04             	cmp    $0x4,%ebx
6cd41294:	74 a2                	je     6cd41238 <__fu0__ruby_current_node+0x58>
6cd41296:	8b 45 f4             	mov    -0xc(%ebp),%eax
6cd41299:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4129d:	89 1c 24             	mov    %ebx,(%esp)
6cd412a0:	e8 f3 9c 00 00       	call   6cd4af98 <_rb_hash_aref>
6cd412a5:	eb 91                	jmp    6cd41238 <__fu0__ruby_current_node+0x58>
6cd412a7:	90                   	nop

6cd412a8 <_rgloader_check_version>:
6cd412a8:	55                   	push   %ebp
6cd412a9:	89 e5                	mov    %esp,%ebp
6cd412ab:	83 ec 18             	sub    $0x18,%esp
6cd412ae:	c7 44 24 04 2d 20 d5 	movl   $0x6cd5202d,0x4(%esp)
6cd412b5:	6c 
6cd412b6:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd412b9:	8b 40 0c             	mov    0xc(%eax),%eax
6cd412bc:	89 04 24             	mov    %eax,(%esp)
6cd412bf:	e8 54 95 00 00       	call   6cd4a818 <_version_compare>
6cd412c4:	85 c0                	test   %eax,%eax
6cd412c6:	0f 9e c0             	setle  %al
6cd412c9:	0f b6 c0             	movzbl %al,%eax
6cd412cc:	d1 e0                	shl    %eax
6cd412ce:	c9                   	leave
6cd412cf:	c3                   	ret

6cd412d0 <_rgloader_get_machine_id>:
6cd412d0:	55                   	push   %ebp
6cd412d1:	89 e5                	mov    %esp,%ebp
6cd412d3:	53                   	push   %ebx
6cd412d4:	83 ec 24             	sub    $0x24,%esp
6cd412d7:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd412de:	00 
6cd412df:	c7 04 24 31 20 d5 6c 	movl   $0x6cd52031,(%esp)
6cd412e6:	e8 25 92 00 00       	call   6cd4a510 <__gethwinfo>
6cd412eb:	89 c3                	mov    %eax,%ebx
6cd412ed:	85 c0                	test   %eax,%eax
6cd412ef:	74 1f                	je     6cd41310 <_rgloader_get_machine_id+0x40>
6cd412f1:	89 04 24             	mov    %eax,(%esp)
6cd412f4:	e8 97 9c 00 00       	call   6cd4af90 <_rb_str_new2>
6cd412f9:	89 1c 24             	mov    %ebx,(%esp)
6cd412fc:	89 45 f4             	mov    %eax,-0xc(%ebp)
6cd412ff:	e8 b4 9c 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd41304:	8b 45 f4             	mov    -0xc(%ebp),%eax
6cd41307:	83 c4 24             	add    $0x24,%esp
6cd4130a:	5b                   	pop    %ebx
6cd4130b:	c9                   	leave
6cd4130c:	c3                   	ret
6cd4130d:	8d 76 00             	lea    0x0(%esi),%esi
6cd41310:	b8 04 00 00 00       	mov    $0x4,%eax
6cd41315:	83 c4 24             	add    $0x24,%esp
6cd41318:	5b                   	pop    %ebx
6cd41319:	c9                   	leave
6cd4131a:	c3                   	ret
6cd4131b:	90                   	nop

6cd4131c <_rgloader_get_mac_addresses>:
6cd4131c:	55                   	push   %ebp
6cd4131d:	89 e5                	mov    %esp,%ebp
6cd4131f:	57                   	push   %edi
6cd41320:	56                   	push   %esi
6cd41321:	53                   	push   %ebx
6cd41322:	83 ec 4c             	sub    $0x4c,%esp
6cd41325:	c6 45 e7 00          	movb   $0x0,-0x19(%ebp)
6cd41329:	c7 04 24 c0 00 00 00 	movl   $0xc0,(%esp)
6cd41330:	e8 8b 9c 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd41335:	89 c3                	mov    %eax,%ebx
6cd41337:	85 c0                	test   %eax,%eax
6cd41339:	0f 84 12 01 00 00    	je     6cd41451 <_rgloader_get_mac_addresses+0x135>
6cd4133f:	c7 44 24 04 20 00 00 	movl   $0x20,0x4(%esp)
6cd41346:	00 
6cd41347:	89 04 24             	mov    %eax,(%esp)
6cd4134a:	e8 85 8b 00 00       	call   6cd49ed4 <_get_mac_addresses>
6cd4134f:	89 45 c4             	mov    %eax,-0x3c(%ebp)
6cd41352:	89 04 24             	mov    %eax,(%esp)
6cd41355:	e8 6e 9c 00 00       	call   6cd4afc8 <_rb_ary_new2>
6cd4135a:	89 45 c0             	mov    %eax,-0x40(%ebp)
6cd4135d:	8b 45 c4             	mov    -0x3c(%ebp),%eax
6cd41360:	85 c0                	test   %eax,%eax
6cd41362:	0f 84 de 00 00 00    	je     6cd41446 <_rgloader_get_mac_addresses+0x12a>
6cd41368:	31 f6                	xor    %esi,%esi
6cd4136a:	8d 7d d6             	lea    -0x2a(%ebp),%edi
6cd4136d:	8d 76 00             	lea    0x0(%esi),%esi
6cd41370:	0f b6 03             	movzbl (%ebx),%eax
6cd41373:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd41377:	c7 44 24 04 76 20 d5 	movl   $0x6cd52076,0x4(%esp)
6cd4137e:	6c 
6cd4137f:	89 3c 24             	mov    %edi,(%esp)
6cd41382:	e8 05 ea 00 00       	call   6cd4fd8c <_sprintf>
6cd41387:	c6 45 d8 3a          	movb   $0x3a,-0x28(%ebp)
6cd4138b:	0f b6 43 01          	movzbl 0x1(%ebx),%eax
6cd4138f:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd41393:	c7 44 24 04 76 20 d5 	movl   $0x6cd52076,0x4(%esp)
6cd4139a:	6c 
6cd4139b:	8d 45 d9             	lea    -0x27(%ebp),%eax
6cd4139e:	89 04 24             	mov    %eax,(%esp)
6cd413a1:	e8 e6 e9 00 00       	call   6cd4fd8c <_sprintf>
6cd413a6:	c6 45 db 3a          	movb   $0x3a,-0x25(%ebp)
6cd413aa:	0f b6 43 02          	movzbl 0x2(%ebx),%eax
6cd413ae:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd413b2:	c7 44 24 04 76 20 d5 	movl   $0x6cd52076,0x4(%esp)
6cd413b9:	6c 
6cd413ba:	8d 45 dc             	lea    -0x24(%ebp),%eax
6cd413bd:	89 04 24             	mov    %eax,(%esp)
6cd413c0:	e8 c7 e9 00 00       	call   6cd4fd8c <_sprintf>
6cd413c5:	c6 45 de 3a          	movb   $0x3a,-0x22(%ebp)
6cd413c9:	0f b6 43 03          	movzbl 0x3(%ebx),%eax
6cd413cd:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd413d1:	c7 44 24 04 76 20 d5 	movl   $0x6cd52076,0x4(%esp)
6cd413d8:	6c 
6cd413d9:	8d 45 df             	lea    -0x21(%ebp),%eax
6cd413dc:	89 04 24             	mov    %eax,(%esp)
6cd413df:	e8 a8 e9 00 00       	call   6cd4fd8c <_sprintf>
6cd413e4:	c6 45 e1 3a          	movb   $0x3a,-0x1f(%ebp)
6cd413e8:	0f b6 43 04          	movzbl 0x4(%ebx),%eax
6cd413ec:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd413f0:	c7 44 24 04 76 20 d5 	movl   $0x6cd52076,0x4(%esp)
6cd413f7:	6c 
6cd413f8:	8d 45 e2             	lea    -0x1e(%ebp),%eax
6cd413fb:	89 04 24             	mov    %eax,(%esp)
6cd413fe:	e8 89 e9 00 00       	call   6cd4fd8c <_sprintf>
6cd41403:	c6 45 e4 3a          	movb   $0x3a,-0x1c(%ebp)
6cd41407:	0f b6 43 05          	movzbl 0x5(%ebx),%eax
6cd4140b:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4140f:	c7 44 24 04 76 20 d5 	movl   $0x6cd52076,0x4(%esp)
6cd41416:	6c 
6cd41417:	8d 45 e5             	lea    -0x1b(%ebp),%eax
6cd4141a:	89 04 24             	mov    %eax,(%esp)
6cd4141d:	e8 6a e9 00 00       	call   6cd4fd8c <_sprintf>
6cd41422:	89 3c 24             	mov    %edi,(%esp)
6cd41425:	e8 66 9b 00 00       	call   6cd4af90 <_rb_str_new2>
6cd4142a:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4142e:	8b 45 c0             	mov    -0x40(%ebp),%eax
6cd41431:	89 04 24             	mov    %eax,(%esp)
6cd41434:	e8 97 9b 00 00       	call   6cd4afd0 <_rb_ary_push>
6cd41439:	46                   	inc    %esi
6cd4143a:	83 c3 06             	add    $0x6,%ebx
6cd4143d:	39 75 c4             	cmp    %esi,-0x3c(%ebp)
6cd41440:	0f 87 2a ff ff ff    	ja     6cd41370 <_rgloader_get_mac_addresses+0x54>
6cd41446:	8b 45 c0             	mov    -0x40(%ebp),%eax
6cd41449:	83 c4 4c             	add    $0x4c,%esp
6cd4144c:	5b                   	pop    %ebx
6cd4144d:	5e                   	pop    %esi
6cd4144e:	5f                   	pop    %edi
6cd4144f:	c9                   	leave
6cd41450:	c3                   	ret
6cd41451:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd41458:	00 00 00 
6cd4145b:	c7 04 24 38 20 d5 6c 	movl   $0x6cd52038,(%esp)
6cd41462:	e8 71 9b 00 00       	call   6cd4afd8 <_rb_fatal>
6cd41467:	90                   	nop
6cd41468:	55                   	push   %ebp
6cd41469:	89 e5                	mov    %esp,%ebp
6cd4146b:	57                   	push   %edi
6cd4146c:	56                   	push   %esi
6cd4146d:	53                   	push   %ebx
6cd4146e:	83 ec 3c             	sub    $0x3c,%esp
6cd41471:	8b 15 ac 50 d5 6c    	mov    0x6cd550ac,%edx
6cd41477:	85 d2                	test   %edx,%edx
6cd41479:	75 0d                	jne    6cd41488 <_rgloader_get_mac_addresses+0x16c>
6cd4147b:	31 c0                	xor    %eax,%eax
6cd4147d:	83 c4 3c             	add    $0x3c,%esp
6cd41480:	5b                   	pop    %ebx
6cd41481:	5e                   	pop    %esi
6cd41482:	5f                   	pop    %edi
6cd41483:	c9                   	leave
6cd41484:	c3                   	ret
6cd41485:	8d 76 00             	lea    0x0(%esi),%esi
6cd41488:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd4148f:	00 
6cd41490:	c7 04 24 31 20 d5 6c 	movl   $0x6cd52031,(%esp)
6cd41497:	e8 74 90 00 00       	call   6cd4a510 <__gethwinfo>
6cd4149c:	89 45 d4             	mov    %eax,-0x2c(%ebp)
6cd4149f:	85 c0                	test   %eax,%eax
6cd414a1:	74 d8                	je     6cd4147b <_rgloader_get_mac_addresses+0x15f>
6cd414a3:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
6cd414a8:	31 c0                	xor    %eax,%eax
6cd414aa:	8b 3d ac 50 d5 6c    	mov    0x6cd550ac,%edi
6cd414b0:	89 d9                	mov    %ebx,%ecx
6cd414b2:	f2 ae                	repnz scas %es:(%edi),%al
6cd414b4:	89 ca                	mov    %ecx,%edx
6cd414b6:	f7 d2                	not    %edx
6cd414b8:	89 d9                	mov    %ebx,%ecx
6cd414ba:	8b 7d d4             	mov    -0x2c(%ebp),%edi
6cd414bd:	f2 ae                	repnz scas %es:(%edi),%al
6cd414bf:	f7 d1                	not    %ecx
6cd414c1:	8d 4c 0a 0f          	lea    0xf(%edx,%ecx,1),%ecx
6cd414c5:	89 4d d0             	mov    %ecx,-0x30(%ebp)
6cd414c8:	89 0c 24             	mov    %ecx,(%esp)
6cd414cb:	e8 f0 9a 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd414d0:	89 c3                	mov    %eax,%ebx
6cd414d2:	85 c0                	test   %eax,%eax
6cd414d4:	74 79                	je     6cd4154f <_rgloader_get_mac_addresses+0x233>
6cd414d6:	be 7b 20 d5 6c       	mov    $0x6cd5207b,%esi
6cd414db:	b9 11 00 00 00       	mov    $0x11,%ecx
6cd414e0:	89 c7                	mov    %eax,%edi
6cd414e2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd414e4:	a1 ac 50 d5 6c       	mov    0x6cd550ac,%eax
6cd414e9:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd414ed:	89 1c 24             	mov    %ebx,(%esp)
6cd414f0:	e8 9f e8 00 00       	call   6cd4fd94 <_strcat>
6cd414f5:	8b 45 d4             	mov    -0x2c(%ebp),%eax
6cd414f8:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd414fc:	89 1c 24             	mov    %ebx,(%esp)
6cd414ff:	e8 90 e8 00 00       	call   6cd4fd94 <_strcat>
6cd41504:	8d 75 d8             	lea    -0x28(%ebp),%esi
6cd41507:	89 74 24 08          	mov    %esi,0x8(%esp)
6cd4150b:	8b 55 d0             	mov    -0x30(%ebp),%edx
6cd4150e:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd41512:	89 1c 24             	mov    %ebx,(%esp)
6cd41515:	e8 86 88 00 00       	call   6cd49da0 <_md5_encode>
6cd4151a:	c7 44 24 04 10 00 00 	movl   $0x10,0x4(%esp)
6cd41521:	00 
6cd41522:	89 34 24             	mov    %esi,(%esp)
6cd41525:	e8 7e 92 00 00       	call   6cd4a7a8 <_bin2hex>
6cd4152a:	85 c0                	test   %eax,%eax
6cd4152c:	74 21                	je     6cd4154f <_rgloader_get_mac_addresses+0x233>
6cd4152e:	8b 4d d4             	mov    -0x2c(%ebp),%ecx
6cd41531:	89 0c 24             	mov    %ecx,(%esp)
6cd41534:	89 45 cc             	mov    %eax,-0x34(%ebp)
6cd41537:	e8 7c 9a 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4153c:	89 1c 24             	mov    %ebx,(%esp)
6cd4153f:	e8 74 9a 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd41544:	8b 45 cc             	mov    -0x34(%ebp),%eax
6cd41547:	83 c4 3c             	add    $0x3c,%esp
6cd4154a:	5b                   	pop    %ebx
6cd4154b:	5e                   	pop    %esi
6cd4154c:	5f                   	pop    %edi
6cd4154d:	c9                   	leave
6cd4154e:	c3                   	ret
6cd4154f:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd41556:	00 00 00 
6cd41559:	c7 04 24 38 20 d5 6c 	movl   $0x6cd52038,(%esp)
6cd41560:	e8 73 9a 00 00       	call   6cd4afd8 <_rb_fatal>
6cd41565:	8d 76 00             	lea    0x0(%esi),%esi

6cd41568 <_rgloader_get_verification_id>:
6cd41568:	55                   	push   %ebp
6cd41569:	89 e5                	mov    %esp,%ebp
6cd4156b:	53                   	push   %ebx
6cd4156c:	83 ec 24             	sub    $0x24,%esp
6cd4156f:	e8 f4 fe ff ff       	call   6cd41468 <_rgloader_get_mac_addresses+0x14c>
6cd41574:	89 c3                	mov    %eax,%ebx
6cd41576:	85 c0                	test   %eax,%eax
6cd41578:	74 1e                	je     6cd41598 <_rgloader_get_verification_id+0x30>
6cd4157a:	89 04 24             	mov    %eax,(%esp)
6cd4157d:	e8 0e 9a 00 00       	call   6cd4af90 <_rb_str_new2>
6cd41582:	89 1c 24             	mov    %ebx,(%esp)
6cd41585:	89 45 f4             	mov    %eax,-0xc(%ebp)
6cd41588:	e8 2b 9a 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4158d:	8b 45 f4             	mov    -0xc(%ebp),%eax
6cd41590:	83 c4 24             	add    $0x24,%esp
6cd41593:	5b                   	pop    %ebx
6cd41594:	c9                   	leave
6cd41595:	c3                   	ret
6cd41596:	66 90                	xchg   %ax,%ax
6cd41598:	b8 04 00 00 00       	mov    $0x4,%eax
6cd4159d:	83 c4 24             	add    $0x24,%esp
6cd415a0:	5b                   	pop    %ebx
6cd415a1:	c9                   	leave
6cd415a2:	c3                   	ret
6cd415a3:	90                   	nop
6cd415a4:	55                   	push   %ebp
6cd415a5:	89 e5                	mov    %esp,%ebp
6cd415a7:	56                   	push   %esi
6cd415a8:	53                   	push   %ebx
6cd415a9:	83 ec 20             	sub    $0x20,%esp
6cd415ac:	c7 04 24 8c 20 d5 6c 	movl   $0x6cd5208c,(%esp)
6cd415b3:	e8 f0 99 00 00       	call   6cd4afa8 <_rb_intern>
6cd415b8:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd415bc:	a1                   	.byte 0xa1

6cd415bd <__fu27__rb_cObject>:
6cd415bd:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd415c2:	04 24                	add    $0x24,%al
6cd415c4:	e8 17 9a 00 00       	call   6cd4afe0 <_rb_const_get>
6cd415c9:	89 c3                	mov    %eax,%ebx
6cd415cb:	83 f8 04             	cmp    $0x4,%eax
6cd415ce:	75 34                	jne    6cd41604 <__fu28__rb_cObject+0x23>
6cd415d0:	c7 04 24 8c 20 d5 6c 	movl   $0x6cd5208c,(%esp)
6cd415d7:	e8 cc 99 00 00       	call   6cd4afa8 <_rb_intern>
6cd415dc:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd415e0:	a1                   	.byte 0xa1

6cd415e1 <__fu28__rb_cObject>:
6cd415e1:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd415e6:	04 24                	add    $0x24,%al
6cd415e8:	e8 f3 99 00 00       	call   6cd4afe0 <_rb_const_get>
6cd415ed:	89 c3                	mov    %eax,%ebx
6cd415ef:	83 f8 04             	cmp    $0x4,%eax
6cd415f2:	0f 85 a7 00 00 00    	jne    6cd4169f <__fu28__rb_cObject+0xbe>
6cd415f8:	31 db                	xor    %ebx,%ebx
6cd415fa:	89 d8                	mov    %ebx,%eax
6cd415fc:	83 c4 20             	add    $0x20,%esp
6cd415ff:	5b                   	pop    %ebx
6cd41600:	5e                   	pop    %esi
6cd41601:	c9                   	leave
6cd41602:	c3                   	ret
6cd41603:	90                   	nop
6cd41604:	c7 04 24 90 20 d5 6c 	movl   $0x6cd52090,(%esp)
6cd4160b:	e8 80 99 00 00       	call   6cd4af90 <_rb_str_new2>
6cd41610:	89 c6                	mov    %eax,%esi
6cd41612:	c7 04 24 9c 20 d5 6c 	movl   $0x6cd5209c,(%esp)
6cd41619:	e8 8a 99 00 00       	call   6cd4afa8 <_rb_intern>
6cd4161e:	89 74 24 0c          	mov    %esi,0xc(%esp)
6cd41622:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd41629:	00 
6cd4162a:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4162e:	89 1c 24             	mov    %ebx,(%esp)
6cd41631:	e8 7a 99 00 00       	call   6cd4afb0 <_rb_funcall>
6cd41636:	89 45 f4             	mov    %eax,-0xc(%ebp)
6cd41639:	83 f8 04             	cmp    $0x4,%eax
6cd4163c:	74 92                	je     6cd415d0 <__fu27__rb_cObject+0x13>
6cd4163e:	a8 01                	test   $0x1,%al
6cd41640:	75 8e                	jne    6cd415d0 <__fu27__rb_cObject+0x13>
6cd41642:	85 c0                	test   %eax,%eax
6cd41644:	74 8a                	je     6cd415d0 <__fu27__rb_cObject+0x13>
6cd41646:	83 f8 02             	cmp    $0x2,%eax
6cd41649:	74 85                	je     6cd415d0 <__fu27__rb_cObject+0x13>
6cd4164b:	83 f8 06             	cmp    $0x6,%eax
6cd4164e:	74 80                	je     6cd415d0 <__fu27__rb_cObject+0x13>
6cd41650:	3c 0e                	cmp    $0xe,%al
6cd41652:	0f 84 78 ff ff ff    	je     6cd415d0 <__fu27__rb_cObject+0x13>
6cd41658:	8b 00                	mov    (%eax),%eax
6cd4165a:	83 e0 3f             	and    $0x3f,%eax
6cd4165d:	83 f8 07             	cmp    $0x7,%eax
6cd41660:	0f 85 6a ff ff ff    	jne    6cd415d0 <__fu27__rb_cObject+0x13>
6cd41666:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd41669:	89 04 24             	mov    %eax,(%esp)
6cd4166c:	e8 77 99 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd41671:	89 c3                	mov    %eax,%ebx
6cd41673:	85 c0                	test   %eax,%eax
6cd41675:	0f 84 55 ff ff ff    	je     6cd415d0 <__fu27__rb_cObject+0x13>
6cd4167b:	c7 44 24 04 3a 00 00 	movl   $0x3a,0x4(%esp)
6cd41682:	00 
6cd41683:	89 1c 24             	mov    %ebx,(%esp)
6cd41686:	e8 19 e7 00 00       	call   6cd4fda4 <_strchr>
6cd4168b:	85 c0                	test   %eax,%eax
6cd4168d:	0f 84 67 ff ff ff    	je     6cd415fa <__fu28__rb_cObject+0x19>
6cd41693:	c6 00 00             	movb   $0x0,(%eax)
6cd41696:	89 d8                	mov    %ebx,%eax
6cd41698:	83 c4 20             	add    $0x20,%esp
6cd4169b:	5b                   	pop    %ebx
6cd4169c:	5e                   	pop    %esi
6cd4169d:	c9                   	leave
6cd4169e:	c3                   	ret
6cd4169f:	c7 04 24 9f 20 d5 6c 	movl   $0x6cd5209f,(%esp)
6cd416a6:	e8 e5 98 00 00       	call   6cd4af90 <_rb_str_new2>
6cd416ab:	89 c6                	mov    %eax,%esi
6cd416ad:	c7 04 24 9c 20 d5 6c 	movl   $0x6cd5209c,(%esp)
6cd416b4:	e8 ef 98 00 00       	call   6cd4afa8 <_rb_intern>
6cd416b9:	89 74 24 0c          	mov    %esi,0xc(%esp)
6cd416bd:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd416c4:	00 
6cd416c5:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd416c9:	89 1c 24             	mov    %ebx,(%esp)
6cd416cc:	e8 df 98 00 00       	call   6cd4afb0 <_rb_funcall>
6cd416d1:	89 45 f4             	mov    %eax,-0xc(%ebp)
6cd416d4:	83 f8 04             	cmp    $0x4,%eax
6cd416d7:	0f 84 1b ff ff ff    	je     6cd415f8 <__fu28__rb_cObject+0x17>
6cd416dd:	a8 01                	test   $0x1,%al
6cd416df:	0f 85 13 ff ff ff    	jne    6cd415f8 <__fu28__rb_cObject+0x17>
6cd416e5:	31 db                	xor    %ebx,%ebx
6cd416e7:	85 c0                	test   %eax,%eax
6cd416e9:	0f 84 0b ff ff ff    	je     6cd415fa <__fu28__rb_cObject+0x19>
6cd416ef:	83 f8 02             	cmp    $0x2,%eax
6cd416f2:	0f 84 02 ff ff ff    	je     6cd415fa <__fu28__rb_cObject+0x19>
6cd416f8:	83 f8 06             	cmp    $0x6,%eax
6cd416fb:	0f 84 f9 fe ff ff    	je     6cd415fa <__fu28__rb_cObject+0x19>
6cd41701:	3c 0e                	cmp    $0xe,%al
6cd41703:	0f 84 f1 fe ff ff    	je     6cd415fa <__fu28__rb_cObject+0x19>
6cd41709:	8b 00                	mov    (%eax),%eax
6cd4170b:	83 e0 3f             	and    $0x3f,%eax
6cd4170e:	83 f8 07             	cmp    $0x7,%eax
6cd41711:	0f 85 e3 fe ff ff    	jne    6cd415fa <__fu28__rb_cObject+0x19>
6cd41717:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd4171a:	89 04 24             	mov    %eax,(%esp)
6cd4171d:	e8 c6 98 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd41722:	89 c3                	mov    %eax,%ebx
6cd41724:	85 c0                	test   %eax,%eax
6cd41726:	0f 85 4f ff ff ff    	jne    6cd4167b <__fu28__rb_cObject+0x9a>
6cd4172c:	e9 c9 fe ff ff       	jmp    6cd415fa <__fu28__rb_cObject+0x19>
6cd41731:	8d 76 00             	lea    0x0(%esi),%esi
6cd41734:	55                   	push   %ebp
6cd41735:	89 e5                	mov    %esp,%ebp
6cd41737:	53                   	push   %ebx
6cd41738:	83 ec 14             	sub    $0x14,%esp
6cd4173b:	a1 b8 50 d5 6c       	mov    0x6cd550b8,%eax
6cd41740:	85 c0                	test   %eax,%eax
6cd41742:	74 0d                	je     6cd41751 <__fu28__rb_cObject+0x170>
6cd41744:	48                   	dec    %eax
6cd41745:	75 fd                	jne    6cd41744 <__fu28__rb_cObject+0x163>
6cd41747:	c7 05 b8 50 d5 6c 00 	movl   $0x0,0x6cd550b8
6cd4174e:	00 00 00 
6cd41751:	c7 05 40 50 d5 6c 00 	movl   $0x0,0x6cd55040
6cd41758:	00 00 00 
6cd4175b:	c7 05 48 50 d5 6c 00 	movl   $0x0,0x6cd55048
6cd41762:	00 00 00 
6cd41765:	c7 05 a4 50 d5 6c 00 	movl   $0x0,0x6cd550a4
6cd4176c:	00 00 00 
6cd4176f:	c7 05 a8 50 d5 6c 00 	movl   $0x0,0x6cd550a8
6cd41776:	00 00 00 
6cd41779:	31 db                	xor    %ebx,%ebx
6cd4177b:	90                   	nop
6cd4177c:	8b 04 9d 4c 50 d5 6c 	mov    0x6cd5504c(,%ebx,4),%eax
6cd41783:	85 c0                	test   %eax,%eax
6cd41785:	74 13                	je     6cd4179a <__fu28__rb_cObject+0x1b9>
6cd41787:	89 04 24             	mov    %eax,(%esp)
6cd4178a:	e8 29 98 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4178f:	c7 04 9d 4c 50 d5 6c 	movl   $0x0,0x6cd5504c(,%ebx,4)
6cd41796:	00 00 00 00 
6cd4179a:	43                   	inc    %ebx
6cd4179b:	83 fb 16             	cmp    $0x16,%ebx
6cd4179e:	75 dc                	jne    6cd4177c <__fu28__rb_cObject+0x19b>
6cd417a0:	a1 ac 50 d5 6c       	mov    0x6cd550ac,%eax
6cd417a5:	85 c0                	test   %eax,%eax
6cd417a7:	74 12                	je     6cd417bb <__fu28__rb_cObject+0x1da>
6cd417a9:	89 04 24             	mov    %eax,(%esp)
6cd417ac:	e8 07 98 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd417b1:	c7 05 ac 50 d5 6c 00 	movl   $0x0,0x6cd550ac
6cd417b8:	00 00 00 
6cd417bb:	83 c4 14             	add    $0x14,%esp
6cd417be:	5b                   	pop    %ebx
6cd417bf:	c9                   	leave
6cd417c0:	c3                   	ret
6cd417c1:	8d 76 00             	lea    0x0(%esi),%esi
6cd417c4:	55                   	push   %ebp
6cd417c5:	89 e5                	mov    %esp,%ebp
6cd417c7:	56                   	push   %esi
6cd417c8:	53                   	push   %ebx
6cd417c9:	83 ec 40             	sub    $0x40,%esp
6cd417cc:	c7 04 24 8c 20 d5 6c 	movl   $0x6cd5208c,(%esp)
6cd417d3:	e8 d0 97 00 00       	call   6cd4afa8 <_rb_intern>
6cd417d8:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd417dc:	a1                   	.byte 0xa1

6cd417dd <__fu29__rb_cObject>:
6cd417dd:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd417e2:	04 24                	add    $0x24,%al
6cd417e4:	e8 f7 97 00 00       	call   6cd4afe0 <_rb_const_get>
6cd417e9:	89 c3                	mov    %eax,%ebx
6cd417eb:	83 f8 04             	cmp    $0x4,%eax
6cd417ee:	75 34                	jne    6cd41824 <__fu30__rb_cObject+0x23>
6cd417f0:	c7 04 24 8c 20 d5 6c 	movl   $0x6cd5208c,(%esp)
6cd417f7:	e8 ac 97 00 00       	call   6cd4afa8 <_rb_intern>
6cd417fc:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41800:	a1                   	.byte 0xa1

6cd41801 <__fu30__rb_cObject>:
6cd41801:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd41806:	04 24                	add    $0x24,%al
6cd41808:	e8 d3 97 00 00       	call   6cd4afe0 <_rb_const_get>
6cd4180d:	89 c3                	mov    %eax,%ebx
6cd4180f:	83 f8 04             	cmp    $0x4,%eax
6cd41812:	0f 85 ea 00 00 00    	jne    6cd41902 <__fu30__rb_cObject+0x101>
6cd41818:	31 db                	xor    %ebx,%ebx
6cd4181a:	89 d8                	mov    %ebx,%eax
6cd4181c:	83 c4 40             	add    $0x40,%esp
6cd4181f:	5b                   	pop    %ebx
6cd41820:	5e                   	pop    %esi
6cd41821:	c9                   	leave
6cd41822:	c3                   	ret
6cd41823:	90                   	nop
6cd41824:	c7 04 24 a9 20 d5 6c 	movl   $0x6cd520a9,(%esp)
6cd4182b:	e8 60 97 00 00       	call   6cd4af90 <_rb_str_new2>
6cd41830:	89 c6                	mov    %eax,%esi
6cd41832:	c7 04 24 9c 20 d5 6c 	movl   $0x6cd5209c,(%esp)
6cd41839:	e8 6a 97 00 00       	call   6cd4afa8 <_rb_intern>
6cd4183e:	89 74 24 0c          	mov    %esi,0xc(%esp)
6cd41842:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd41849:	00 
6cd4184a:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4184e:	89 1c 24             	mov    %ebx,(%esp)
6cd41851:	e8 5a 97 00 00       	call   6cd4afb0 <_rb_funcall>
6cd41856:	89 45 f4             	mov    %eax,-0xc(%ebp)
6cd41859:	83 f8 04             	cmp    $0x4,%eax
6cd4185c:	74 92                	je     6cd417f0 <__fu29__rb_cObject+0x13>
6cd4185e:	a8 01                	test   $0x1,%al
6cd41860:	75 8e                	jne    6cd417f0 <__fu29__rb_cObject+0x13>
6cd41862:	85 c0                	test   %eax,%eax
6cd41864:	74 8a                	je     6cd417f0 <__fu29__rb_cObject+0x13>
6cd41866:	83 f8 02             	cmp    $0x2,%eax
6cd41869:	74 85                	je     6cd417f0 <__fu29__rb_cObject+0x13>
6cd4186b:	83 f8 06             	cmp    $0x6,%eax
6cd4186e:	74 80                	je     6cd417f0 <__fu29__rb_cObject+0x13>
6cd41870:	3c 0e                	cmp    $0xe,%al
6cd41872:	0f 84 78 ff ff ff    	je     6cd417f0 <__fu29__rb_cObject+0x13>
6cd41878:	8b 00                	mov    (%eax),%eax
6cd4187a:	83 e0 3f             	and    $0x3f,%eax
6cd4187d:	83 f8 07             	cmp    $0x7,%eax
6cd41880:	0f 85 6a ff ff ff    	jne    6cd417f0 <__fu29__rb_cObject+0x13>
6cd41886:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd41889:	89 04 24             	mov    %eax,(%esp)
6cd4188c:	e8 57 97 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd41891:	85 c0                	test   %eax,%eax
6cd41893:	0f 84 57 ff ff ff    	je     6cd417f0 <__fu29__rb_cObject+0x13>
6cd41899:	8d 55 e4             	lea    -0x1c(%ebp),%edx
6cd4189c:	8d 4d f0             	lea    -0x10(%ebp),%ecx
6cd4189f:	89 4c 24 14          	mov    %ecx,0x14(%esp)
6cd418a3:	8d 4d ec             	lea    -0x14(%ebp),%ecx
6cd418a6:	89 4c 24 10          	mov    %ecx,0x10(%esp)
6cd418aa:	8d 4d e8             	lea    -0x18(%ebp),%ecx
6cd418ad:	89 4c 24 0c          	mov    %ecx,0xc(%esp)
6cd418b1:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd418b5:	c7 44 24 04 c0 20 d5 	movl   $0x6cd520c0,0x4(%esp)
6cd418bc:	6c 
6cd418bd:	89 04 24             	mov    %eax,(%esp)
6cd418c0:	e8 d7 e4 00 00       	call   6cd4fd9c <_sscanf>
6cd418c5:	83 f8 04             	cmp    $0x4,%eax
6cd418c8:	0f 85 4a ff ff ff    	jne    6cd41818 <__fu30__rb_cObject+0x17>
6cd418ce:	8b 5d f0             	mov    -0x10(%ebp),%ebx
6cd418d1:	81 e3 ff 00 00 00    	and    $0xff,%ebx
6cd418d7:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd418da:	c1 e0 18             	shl    $0x18,%eax
6cd418dd:	09 c3                	or     %eax,%ebx
6cd418df:	8b 45 e8             	mov    -0x18(%ebp),%eax
6cd418e2:	25 ff 00 00 00       	and    $0xff,%eax
6cd418e7:	c1 e0 10             	shl    $0x10,%eax
6cd418ea:	09 c3                	or     %eax,%ebx
6cd418ec:	8b 45 ec             	mov    -0x14(%ebp),%eax
6cd418ef:	c1 e0 08             	shl    $0x8,%eax
6cd418f2:	25 ff ff 00 00       	and    $0xffff,%eax
6cd418f7:	09 c3                	or     %eax,%ebx
6cd418f9:	89 d8                	mov    %ebx,%eax
6cd418fb:	83 c4 40             	add    $0x40,%esp
6cd418fe:	5b                   	pop    %ebx
6cd418ff:	5e                   	pop    %esi
6cd41900:	c9                   	leave
6cd41901:	c3                   	ret
6cd41902:	c7 04 24 b5 20 d5 6c 	movl   $0x6cd520b5,(%esp)
6cd41909:	e8 82 96 00 00       	call   6cd4af90 <_rb_str_new2>
6cd4190e:	89 c6                	mov    %eax,%esi
6cd41910:	c7 04 24 9c 20 d5 6c 	movl   $0x6cd5209c,(%esp)
6cd41917:	e8 8c 96 00 00       	call   6cd4afa8 <_rb_intern>
6cd4191c:	89 74 24 0c          	mov    %esi,0xc(%esp)
6cd41920:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd41927:	00 
6cd41928:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4192c:	89 1c 24             	mov    %ebx,(%esp)
6cd4192f:	e8 7c 96 00 00       	call   6cd4afb0 <_rb_funcall>
6cd41934:	89 45 f4             	mov    %eax,-0xc(%ebp)
6cd41937:	83 f8 04             	cmp    $0x4,%eax
6cd4193a:	0f 84 d8 fe ff ff    	je     6cd41818 <__fu30__rb_cObject+0x17>
6cd41940:	a8 01                	test   $0x1,%al
6cd41942:	0f 85 d0 fe ff ff    	jne    6cd41818 <__fu30__rb_cObject+0x17>
6cd41948:	31 db                	xor    %ebx,%ebx
6cd4194a:	85 c0                	test   %eax,%eax
6cd4194c:	0f 84 c8 fe ff ff    	je     6cd4181a <__fu30__rb_cObject+0x19>
6cd41952:	83 f8 02             	cmp    $0x2,%eax
6cd41955:	0f 84 bf fe ff ff    	je     6cd4181a <__fu30__rb_cObject+0x19>
6cd4195b:	83 f8 06             	cmp    $0x6,%eax
6cd4195e:	0f 84 b6 fe ff ff    	je     6cd4181a <__fu30__rb_cObject+0x19>
6cd41964:	3c 0e                	cmp    $0xe,%al
6cd41966:	0f 84 ae fe ff ff    	je     6cd4181a <__fu30__rb_cObject+0x19>
6cd4196c:	8b 00                	mov    (%eax),%eax
6cd4196e:	83 e0 3f             	and    $0x3f,%eax
6cd41971:	83 f8 07             	cmp    $0x7,%eax
6cd41974:	0f 85 a0 fe ff ff    	jne    6cd4181a <__fu30__rb_cObject+0x19>
6cd4197a:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd4197d:	89 04 24             	mov    %eax,(%esp)
6cd41980:	e8 63 96 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd41985:	85 c0                	test   %eax,%eax
6cd41987:	0f 85 0c ff ff ff    	jne    6cd41899 <__fu30__rb_cObject+0x98>
6cd4198d:	e9 88 fe ff ff       	jmp    6cd4181a <__fu30__rb_cObject+0x19>
6cd41992:	66 90                	xchg   %ax,%ax
6cd41994:	55                   	push   %ebp
6cd41995:	89 e5                	mov    %esp,%ebp
6cd41997:	57                   	push   %edi
6cd41998:	56                   	push   %esi
6cd41999:	53                   	push   %ebx
6cd4199a:	81 ec 3c 02 00 00    	sub    $0x23c,%esp
6cd419a0:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd419a3:	8b 34 9d 4c 50 d5 6c 	mov    0x6cd5504c(,%ebx,4),%esi
6cd419aa:	85 f6                	test   %esi,%esi
6cd419ac:	0f 84 32 01 00 00    	je     6cd41ae4 <__fu30__rb_cObject+0x2e3>
6cd419b2:	81 fb ff 00 00 00    	cmp    $0xff,%ebx
6cd419b8:	0f 84 8a 00 00 00    	je     6cd41a48 <__fu30__rb_cObject+0x247>
6cd419be:	8b 04 9d 20 10 d5 6c 	mov    0x6cd51020(,%ebx,4),%eax
6cd419c5:	8d 55 0c             	lea    0xc(%ebp),%edx
6cd419c8:	89 54 24 0c          	mov    %edx,0xc(%esp)
6cd419cc:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd419d0:	c7 44 24 04 00 02 00 	movl   $0x200,0x4(%esp)
6cd419d7:	00 
6cd419d8:	8d bd e8 fd ff ff    	lea    -0x218(%ebp),%edi
6cd419de:	89 3c 24             	mov    %edi,(%esp)
6cd419e1:	e8 6e 9d 00 00       	call   6cd4b754 <___mingw_vsnprintf>
6cd419e6:	85 f6                	test   %esi,%esi
6cd419e8:	74 45                	je     6cd41a2f <__fu30__rb_cObject+0x22e>
6cd419ea:	89 3c 24             	mov    %edi,(%esp)
6cd419ed:	e8 9e 95 00 00       	call   6cd4af90 <_rb_str_new2>
6cd419f2:	89 34 24             	mov    %esi,(%esp)
6cd419f5:	89 85 e4 fd ff ff    	mov    %eax,-0x21c(%ebp)
6cd419fb:	e8 a8 95 00 00       	call   6cd4afa8 <_rb_intern>
6cd41a00:	8b 95 e4 fd ff ff    	mov    -0x21c(%ebp),%edx
6cd41a06:	89 54 24 10          	mov    %edx,0x10(%esp)
6cd41a0a:	d1 e3                	shl    %ebx
6cd41a0c:	83 cb 01             	or     $0x1,%ebx
6cd41a0f:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd41a13:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
6cd41a1a:	00 
6cd41a1b:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41a1f:	c7 04 24 04 00 00 00 	movl   $0x4,(%esp)
6cd41a26:	e8 85 95 00 00       	call   6cd4afb0 <_rb_funcall>
6cd41a2b:	85 c0                	test   %eax,%eax
6cd41a2d:	75 25                	jne    6cd41a54 <__fu30__rb_cObject+0x253>
6cd41a2f:	89 7c 24 08          	mov    %edi,0x8(%esp)
6cd41a33:	c7 44 24 04 cc 20 d5 	movl   $0x6cd520cc,0x4(%esp)
6cd41a3a:	6c 
6cd41a3b:	a1 18 10 d5 6c       	mov    0x6cd51018,%eax
6cd41a40:	89 04 24             	mov    %eax,(%esp)
6cd41a43:	e8 a8 95 00 00       	call   6cd4aff0 <_rb_raise>
6cd41a48:	a1 20 10 d5 6c       	mov    0x6cd51020,%eax
6cd41a4d:	e9 73 ff ff ff       	jmp    6cd419c5 <__fu30__rb_cObject+0x1c4>
6cd41a52:	66 90                	xchg   %ax,%ax
6cd41a54:	a1 b8 50 d5 6c       	mov    0x6cd550b8,%eax
6cd41a59:	85 c0                	test   %eax,%eax
6cd41a5b:	74 10                	je     6cd41a6d <__fu30__rb_cObject+0x26c>
6cd41a5d:	8d 76 00             	lea    0x0(%esi),%esi
6cd41a60:	48                   	dec    %eax
6cd41a61:	75 fd                	jne    6cd41a60 <__fu30__rb_cObject+0x25f>
6cd41a63:	c7 05 b8 50 d5 6c 00 	movl   $0x0,0x6cd550b8
6cd41a6a:	00 00 00 
6cd41a6d:	c7 05 40 50 d5 6c 00 	movl   $0x0,0x6cd55040
6cd41a74:	00 00 00 
6cd41a77:	c7 05 48 50 d5 6c 00 	movl   $0x0,0x6cd55048
6cd41a7e:	00 00 00 
6cd41a81:	c7 05 a4 50 d5 6c 00 	movl   $0x0,0x6cd550a4
6cd41a88:	00 00 00 
6cd41a8b:	c7 05 a8 50 d5 6c 00 	movl   $0x0,0x6cd550a8
6cd41a92:	00 00 00 
6cd41a95:	31 db                	xor    %ebx,%ebx
6cd41a97:	90                   	nop
6cd41a98:	8b 04 9d 4c 50 d5 6c 	mov    0x6cd5504c(,%ebx,4),%eax
6cd41a9f:	85 c0                	test   %eax,%eax
6cd41aa1:	74 13                	je     6cd41ab6 <__fu30__rb_cObject+0x2b5>
6cd41aa3:	89 04 24             	mov    %eax,(%esp)
6cd41aa6:	e8 0d 95 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd41aab:	c7 04 9d 4c 50 d5 6c 	movl   $0x0,0x6cd5504c(,%ebx,4)
6cd41ab2:	00 00 00 00 
6cd41ab6:	43                   	inc    %ebx
6cd41ab7:	83 fb 16             	cmp    $0x16,%ebx
6cd41aba:	75 dc                	jne    6cd41a98 <__fu30__rb_cObject+0x297>
6cd41abc:	a1 ac 50 d5 6c       	mov    0x6cd550ac,%eax
6cd41ac1:	85 c0                	test   %eax,%eax
6cd41ac3:	74 12                	je     6cd41ad7 <__fu30__rb_cObject+0x2d6>
6cd41ac5:	89 04 24             	mov    %eax,(%esp)
6cd41ac8:	e8 eb 94 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd41acd:	c7 05 ac 50 d5 6c 00 	movl   $0x0,0x6cd550ac
6cd41ad4:	00 00 00 
6cd41ad7:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
6cd41ade:	e8 15 95 00 00       	call   6cd4aff8 <_ruby_stop>
6cd41ae3:	90                   	nop
6cd41ae4:	8b 35 4c 50 d5 6c    	mov    0x6cd5504c,%esi
6cd41aea:	e9 c3 fe ff ff       	jmp    6cd419b2 <__fu30__rb_cObject+0x1b1>
6cd41aef:	90                   	nop

6cd41af0 <_rgloader_load>:
6cd41af0:	55                   	push   %ebp
6cd41af1:	89 e5                	mov    %esp,%ebp
6cd41af3:	57                   	push   %edi
6cd41af4:	56                   	push   %esi
6cd41af5:	53                   	push   %ebx
6cd41af6:	b8 0c 15 00 00       	mov    $0x150c,%eax
6cd41afb:	e8 18 9c 00 00       	call   6cd4b718 <___chkstk>
6cd41b00:	ff 05 b8 50 d5 6c    	incl   0x6cd550b8
6cd41b06:	8d 45 0c             	lea    0xc(%ebp),%eax
6cd41b09:	89 04 24             	mov    %eax,(%esp)
6cd41b0c:	e8 d7 94 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd41b11:	89 c3                	mov    %eax,%ebx
6cd41b13:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd41b18:	89 c7                	mov    %eax,%edi
6cd41b1a:	31 c0                	xor    %eax,%eax
6cd41b1c:	f2 ae                	repnz scas %es:(%edi),%al
6cd41b1e:	f7 d1                	not    %ecx
6cd41b20:	8d 71 ff             	lea    -0x1(%ecx),%esi
6cd41b23:	89 34 24             	mov    %esi,(%esp)
6cd41b26:	e8 f1 52 00 00       	call   6cd46e1c <__base64_decodesize>
6cd41b2b:	48                   	dec    %eax
6cd41b2c:	c1 e8 03             	shr    $0x3,%eax
6cd41b2f:	8d 0c c5 16 00 00 00 	lea    0x16(,%eax,8),%ecx
6cd41b36:	89 0c 24             	mov    %ecx,(%esp)
6cd41b39:	89 8d 10 eb ff ff    	mov    %ecx,-0x14f0(%ebp)
6cd41b3f:	e8 7c 94 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd41b44:	89 85 44 eb ff ff    	mov    %eax,-0x14bc(%ebp)
6cd41b4a:	85 c0                	test   %eax,%eax
6cd41b4c:	8b 8d 10 eb ff ff    	mov    -0x14f0(%ebp),%ecx
6cd41b52:	0f 84 32 0c 00 00    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd41b58:	89 c7                	mov    %eax,%edi
6cd41b5a:	31 c0                	xor    %eax,%eax
6cd41b5c:	f3 aa                	rep stos %al,%es:(%edi)
6cd41b5e:	8b 95 44 eb ff ff    	mov    -0x14bc(%ebp),%edx
6cd41b64:	83 e2 07             	and    $0x7,%edx
6cd41b67:	0f 84 94 12 00 00    	je     6cd42e01 <__fu7__ruby_current_node+0x31f>
6cd41b6d:	b8 08 00 00 00       	mov    $0x8,%eax
6cd41b72:	29 d0                	sub    %edx,%eax
6cd41b74:	03 85 44 eb ff ff    	add    -0x14bc(%ebp),%eax
6cd41b7a:	89 85 64 eb ff ff    	mov    %eax,-0x149c(%ebp)
6cd41b80:	89 74 24 08          	mov    %esi,0x8(%esp)
6cd41b84:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41b88:	89 1c 24             	mov    %ebx,(%esp)
6cd41b8b:	e8 e4 54 00 00       	call   6cd47074 <__base64_decode>
6cd41b90:	89 85 30 eb ff ff    	mov    %eax,-0x14d0(%ebp)
6cd41b96:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
6cd41b9d:	00 
6cd41b9e:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41ba2:	8b 95 64 eb ff ff    	mov    -0x149c(%ebp),%edx
6cd41ba8:	89 14 24             	mov    %edx,(%esp)
6cd41bab:	e8 9c 35 00 00       	call   6cd4514c <_mstream_open_ex>
6cd41bb0:	89 c3                	mov    %eax,%ebx
6cd41bb2:	c7 85 40 eb ff ff 00 	movl   $0x0,-0x14c0(%ebp)
6cd41bb9:	00 00 00 
6cd41bbc:	c7 85 48 eb ff ff 00 	movl   $0x0,-0x14b8(%ebp)
6cd41bc3:	00 00 00 
6cd41bc6:	c7 85 58 eb ff ff 00 	movl   $0x0,-0x14a8(%ebp)
6cd41bcd:	00 00 00 
6cd41bd0:	c7 85 5c eb ff ff 00 	movl   $0x0,-0x14a4(%ebp)
6cd41bd7:	00 00 00 
6cd41bda:	c7 85 28 eb ff ff 00 	movl   $0x0,-0x14d8(%ebp)
6cd41be1:	00 00 00 
6cd41be4:	c7 85 54 eb ff ff 00 	movl   $0x0,-0x14ac(%ebp)
6cd41beb:	00 00 00 
6cd41bee:	66 90                	xchg   %ax,%ax
6cd41bf0:	89 1c 24             	mov    %ebx,(%esp)
6cd41bf3:	e8 dc 3b 00 00       	call   6cd457d4 <__decode_char>
6cd41bf8:	3c ff                	cmp    $0xff,%al
6cd41bfa:	0f 84 f0 00 00 00    	je     6cd41cf0 <__fu2__ruby_current_node+0x2f>
6cd41c00:	3c 02                	cmp    $0x2,%al
6cd41c02:	0f 84 74 04 00 00    	je     6cd4207c <__fu34__rb_cObject+0xc0>
6cd41c08:	0f 87 16 04 00 00    	ja     6cd42024 <__fu34__rb_cObject+0x68>
6cd41c0e:	84 c0                	test   %al,%al
6cd41c10:	0f 85 3e 04 00 00    	jne    6cd42054 <__fu34__rb_cObject+0x98>
6cd41c16:	89 1c 24             	mov    %ebx,(%esp)
6cd41c19:	e8 f6 3b 00 00       	call   6cd45814 <__decode_long>
6cd41c1e:	89 85 40 eb ff ff    	mov    %eax,-0x14c0(%ebp)
6cd41c24:	83 f8 05             	cmp    $0x5,%eax
6cd41c27:	0f 8f 75 1b 00 00    	jg     6cd437a2 <__fu17__ruby_current_node+0x14a>
6cd41c2d:	a1                   	.byte 0xa1

6cd41c2e <__fu1__ruby_current_node>:
6cd41c2e:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd41c32:	85 c0                	test   %eax,%eax
6cd41c34:	0f 84 8f 1b 00 00    	je     6cd437c9 <__fu18__ruby_current_node+0xc>
6cd41c3a:	8b 40 04             	mov    0x4(%eax),%eax
6cd41c3d:	89 04 24             	mov    %eax,(%esp)
6cd41c40:	e8 4b 93 00 00       	call   6cd4af90 <_rb_str_new2>
6cd41c45:	89 c7                	mov    %eax,%edi
6cd41c47:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41c4b:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd41c50:	89 04 24             	mov    %eax,(%esp)
6cd41c53:	e8 40 93 00 00       	call   6cd4af98 <_rb_hash_aref>
6cd41c58:	89 c6                	mov    %eax,%esi
6cd41c5a:	c7 04 24 d2 20 d5 6c 	movl   $0x6cd520d2,(%esp)
6cd41c61:	e8 2a 93 00 00       	call   6cd4af90 <_rb_str_new2>
6cd41c66:	89 85 60 eb ff ff    	mov    %eax,-0x14a0(%ebp)
6cd41c6c:	83 fe 04             	cmp    $0x4,%esi
6cd41c6f:	0f 84 83 1b 00 00    	je     6cd437f8 <__fu18__ruby_current_node+0x3b>
6cd41c75:	8b bd 40 eb ff ff    	mov    -0x14c0(%ebp),%edi
6cd41c7b:	89 3c 24             	mov    %edi,(%esp)
6cd41c7e:	e8 7d 93 00 00       	call   6cd4b000 <_rb_uint2inum>
6cd41c83:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd41c87:	8b 85 60 eb ff ff    	mov    -0x14a0(%ebp),%eax
6cd41c8d:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41c91:	89 34 24             	mov    %esi,(%esp)
6cd41c94:	e8 6f 93 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd41c99:	8d 76 00             	lea    0x0(%esi),%esi
6cd41c9c:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd41ca2:	85 d2                	test   %edx,%edx
6cd41ca4:	0f 84 46 ff ff ff    	je     6cd41bf0 <_rgloader_load+0x100>
6cd41caa:	89 1c 24             	mov    %ebx,(%esp)
6cd41cad:	e8 fe 34 00 00       	call   6cd451b0 <_mstream_close>
6cd41cb2:	8b 95 44 eb ff ff    	mov    -0x14bc(%ebp),%edx
6cd41cb8:	89 14 24             	mov    %edx,(%esp)
6cd41cbb:	e8 f8 92 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd41cc0:	a1                   	.byte 0xa1

6cd41cc1 <__fu2__ruby_current_node>:
6cd41cc1:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd41cc5:	85 c0                	test   %eax,%eax
6cd41cc7:	0f 84 c7 1a 00 00    	je     6cd43794 <__fu17__ruby_current_node+0x13c>
6cd41ccd:	8b 40 04             	mov    0x4(%eax),%eax
6cd41cd0:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41cd4:	c7 04 24 0b 00 00 00 	movl   $0xb,(%esp)
6cd41cdb:	e8 b4 fc ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd41ce0:	89 1c 24             	mov    %ebx,(%esp)
6cd41ce3:	e8 ec 3a 00 00       	call   6cd457d4 <__decode_char>
6cd41ce8:	3c ff                	cmp    $0xff,%al
6cd41cea:	0f 85 10 ff ff ff    	jne    6cd41c00 <_rgloader_load+0x110>
6cd41cf0:	8b 73 08             	mov    0x8(%ebx),%esi
6cd41cf3:	8b 8d 30 eb ff ff    	mov    -0x14d0(%ebp),%ecx
6cd41cf9:	29 f1                	sub    %esi,%ecx
6cd41cfb:	89 8d 30 eb ff ff    	mov    %ecx,-0x14d0(%ebp)
6cd41d01:	89 1c 24             	mov    %ebx,(%esp)
6cd41d04:	e8 a7 34 00 00       	call   6cd451b0 <_mstream_close>
6cd41d09:	8b 9d 54 eb ff ff    	mov    -0x14ac(%ebp),%ebx
6cd41d0f:	89 1c 24             	mov    %ebx,(%esp)
6cd41d12:	e8 a9 92 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd41d17:	89 85 50 eb ff ff    	mov    %eax,-0x14b0(%ebp)
6cd41d1d:	85 c0                	test   %eax,%eax
6cd41d1f:	0f 84 65 0a 00 00    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd41d25:	89 c7                	mov    %eax,%edi
6cd41d27:	03 b5 64 eb ff ff    	add    -0x149c(%ebp),%esi
6cd41d2d:	89 b5 64 eb ff ff    	mov    %esi,-0x149c(%ebp)
6cd41d33:	8b 8d 54 eb ff ff    	mov    -0x14ac(%ebp),%ecx
6cd41d39:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd41d3b:	89 b5 34 eb ff ff    	mov    %esi,-0x14cc(%ebp)
6cd41d41:	bb 00 10 d5 6c       	mov    $0x6cd51000,%ebx
6cd41d46:	c7 85 2c eb ff ff 00 	movl   $0x0,-0x14d4(%ebp)
6cd41d4d:	00 00 00 
6cd41d50:	c7 85 3c eb ff ff 00 	movl   $0x0,-0x14c4(%ebp)
6cd41d57:	00 00 00 
6cd41d5a:	c7 85 4c eb ff ff 00 	movl   $0x0,-0x14b4(%ebp)
6cd41d61:	00 00 00 
6cd41d64:	c7 85 38 eb ff ff 00 	movl   $0x0,-0x14c8(%ebp)
6cd41d6b:	00 00 00 
6cd41d6e:	89 9d 60 eb ff ff    	mov    %ebx,-0x14a0(%ebp)
6cd41d74:	31 db                	xor    %ebx,%ebx
6cd41d76:	e9 76 01 00 00       	jmp    6cd41ef1 <__fu2__ruby_current_node+0x230>
6cd41d7b:	90                   	nop
6cd41d7c:	8b bd 58 eb ff ff    	mov    -0x14a8(%ebp),%edi
6cd41d82:	85 ff                	test   %edi,%edi
6cd41d84:	0f 85 f9 01 00 00    	jne    6cd41f83 <__fu32__rb_cObject+0x35>
6cd41d8a:	8b 8d 48 eb ff ff    	mov    -0x14b8(%ebp),%ecx
6cd41d90:	85 c9                	test   %ecx,%ecx
6cd41d92:	0f 85 54 02 00 00    	jne    6cd41fec <__fu34__rb_cObject+0x30>
6cd41d98:	85 db                	test   %ebx,%ebx
6cd41d9a:	74 08                	je     6cd41da4 <__fu2__ruby_current_node+0xe3>
6cd41d9c:	89 1c 24             	mov    %ebx,(%esp)
6cd41d9f:	e8 14 92 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd41da4:	46                   	inc    %esi
6cd41da5:	89 34 24             	mov    %esi,(%esp)
6cd41da8:	e8 13 92 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd41dad:	89 c3                	mov    %eax,%ebx
6cd41daf:	85 c0                	test   %eax,%eax
6cd41db1:	0f 84 d3 09 00 00    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd41db7:	8b 95 60 eb ff ff    	mov    -0x14a0(%ebp),%edx
6cd41dbd:	8b 02                	mov    (%edx),%eax
6cd41dbf:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41dc3:	89 1c 24             	mov    %ebx,(%esp)
6cd41dc6:	e8 e1 df 00 00       	call   6cd4fdac <_strcpy>
6cd41dcb:	8b 95 5c eb ff ff    	mov    -0x14a4(%ebp),%edx
6cd41dd1:	85 d2                	test   %edx,%edx
6cd41dd3:	74 0e                	je     6cd41de3 <__fu2__ruby_current_node+0x122>
6cd41dd5:	8b 85 2c eb ff ff    	mov    -0x14d4(%ebp),%eax
6cd41ddb:	85 c0                	test   %eax,%eax
6cd41ddd:	0f 85 bd 09 00 00    	jne    6cd427a0 <__fu35__rb_cObject+0xcf>
6cd41de3:	8b bd 58 eb ff ff    	mov    -0x14a8(%ebp),%edi
6cd41de9:	85 ff                	test   %edi,%edi
6cd41deb:	74 1c                	je     6cd41e09 <__fu2__ruby_current_node+0x148>
6cd41ded:	8b b5 4c eb ff ff    	mov    -0x14b4(%ebp),%esi
6cd41df3:	85 f6                	test   %esi,%esi
6cd41df5:	74 12                	je     6cd41e09 <__fu2__ruby_current_node+0x148>
6cd41df7:	8b bd 4c eb ff ff    	mov    -0x14b4(%ebp),%edi
6cd41dfd:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd41e01:	89 1c 24             	mov    %ebx,(%esp)
6cd41e04:	e8 8b df 00 00       	call   6cd4fd94 <_strcat>
6cd41e09:	8b 8d 48 eb ff ff    	mov    -0x14b8(%ebp),%ecx
6cd41e0f:	85 c9                	test   %ecx,%ecx
6cd41e11:	74 2a                	je     6cd41e3d <__fu2__ruby_current_node+0x17c>
6cd41e13:	8b 95 3c eb ff ff    	mov    -0x14c4(%ebp),%edx
6cd41e19:	85 d2                	test   %edx,%edx
6cd41e1b:	74 20                	je     6cd41e3d <__fu2__ruby_current_node+0x17c>
6cd41e1d:	8b 85 3c eb ff ff    	mov    -0x14c4(%ebp),%eax
6cd41e23:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41e27:	89 1c 24             	mov    %ebx,(%esp)
6cd41e2a:	e8 65 df 00 00       	call   6cd4fd94 <_strcat>
6cd41e2f:	8b 95 3c eb ff ff    	mov    -0x14c4(%ebp),%edx
6cd41e35:	89 14 24             	mov    %edx,(%esp)
6cd41e38:	e8 7b 91 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd41e3d:	31 c0                	xor    %eax,%eax
6cd41e3f:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd41e44:	89 df                	mov    %ebx,%edi
6cd41e46:	f2 ae                	repnz scas %es:(%edi),%al
6cd41e48:	f7 d1                	not    %ecx
6cd41e4a:	49                   	dec    %ecx
6cd41e4b:	89 4c 24 08          	mov    %ecx,0x8(%esp)
6cd41e4f:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd41e53:	8d 8d 74 eb ff ff    	lea    -0x148c(%ebp),%ecx
6cd41e59:	89 0c 24             	mov    %ecx,(%esp)
6cd41e5c:	e8 c3 52 00 00       	call   6cd47124 <_bf_init>
6cd41e61:	8b b5 54 eb ff ff    	mov    -0x14ac(%ebp),%esi
6cd41e67:	89 74 24 08          	mov    %esi,0x8(%esp)
6cd41e6b:	8b bd 64 eb ff ff    	mov    -0x149c(%ebp),%edi
6cd41e71:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd41e75:	8d 85 74 eb ff ff    	lea    -0x148c(%ebp),%eax
6cd41e7b:	89 04 24             	mov    %eax,(%esp)
6cd41e7e:	e8 19 5e 00 00       	call   6cd47c9c <_bf_decrypt_buffer>
6cd41e83:	8b 37                	mov    (%edi),%esi
6cd41e85:	8b 47 04             	mov    0x4(%edi),%eax
6cd41e88:	8b 95 30 eb ff ff    	mov    -0x14d0(%ebp),%edx
6cd41e8e:	39 c2                	cmp    %eax,%edx
6cd41e90:	76 02                	jbe    6cd41e94 <__fu2__ruby_current_node+0x1d3>
6cd41e92:	89 c2                	mov    %eax,%edx
6cd41e94:	8b 8d 64 eb ff ff    	mov    -0x149c(%ebp),%ecx
6cd41e9a:	c7 01 00 00 00 00    	movl   $0x0,(%ecx)
6cd41ea0:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd41ea4:	89 0c 24             	mov    %ecx,(%esp)
6cd41ea7:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd41ead:	e8 a2 61 00 00       	call   6cd48054 <__crc32>
6cd41eb2:	39 c6                	cmp    %eax,%esi
6cd41eb4:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd41eba:	0f 84 f0 01 00 00    	je     6cd420b0 <__fu34__rb_cObject+0xf4>
6cd41ec0:	8b bd 64 eb ff ff    	mov    -0x149c(%ebp),%edi
6cd41ec6:	8b b5 50 eb ff ff    	mov    -0x14b0(%ebp),%esi
6cd41ecc:	8b 8d 54 eb ff ff    	mov    -0x14ac(%ebp),%ecx
6cd41ed2:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd41ed4:	89 bd 34 eb ff ff    	mov    %edi,-0x14cc(%ebp)
6cd41eda:	83 85 60 eb ff ff 04 	addl   $0x4,-0x14a0(%ebp)
6cd41ee1:	8b 85 60 eb ff ff    	mov    -0x14a0(%ebp),%eax
6cd41ee7:	8b 00                	mov    (%eax),%eax
6cd41ee9:	85 c0                	test   %eax,%eax
6cd41eeb:	0f 84 bf 01 00 00    	je     6cd420b0 <__fu34__rb_cObject+0xf4>
6cd41ef1:	8b b5 60 eb ff ff    	mov    -0x14a0(%ebp),%esi
6cd41ef7:	8b 3e                	mov    (%esi),%edi
6cd41ef9:	31 c0                	xor    %eax,%eax
6cd41efb:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd41f00:	f2 ae                	repnz scas %es:(%edi),%al
6cd41f02:	f7 d1                	not    %ecx
6cd41f04:	8d 71 ff             	lea    -0x1(%ecx),%esi
6cd41f07:	8b 85 5c eb ff ff    	mov    -0x14a4(%ebp),%eax
6cd41f0d:	85 c0                	test   %eax,%eax
6cd41f0f:	0f 84 67 fe ff ff    	je     6cd41d7c <__fu2__ruby_current_node+0xbb>
6cd41f15:	c7 04 24 8c 20 d5 6c 	movl   $0x6cd5208c,(%esp)
6cd41f1c:	e8 87 90 00 00       	call   6cd4afa8 <_rb_intern>
6cd41f21:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41f25:	a1                   	.byte 0xa1

6cd41f26 <__fu31__rb_cObject>:
6cd41f26:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd41f2b:	04 24                	add    $0x24,%al
6cd41f2d:	e8 ae 90 00 00       	call   6cd4afe0 <_rb_const_get>
6cd41f32:	89 c7                	mov    %eax,%edi
6cd41f34:	83 f8 04             	cmp    $0x4,%eax
6cd41f37:	0f 85 54 20 00 00    	jne    6cd43f91 <__fu21__ruby_current_node+0xb4>
6cd41f3d:	c7 04 24 8c 20 d5 6c 	movl   $0x6cd5208c,(%esp)
6cd41f44:	e8 5f 90 00 00       	call   6cd4afa8 <_rb_intern>
6cd41f49:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41f4d:	a1                   	.byte 0xa1

6cd41f4e <__fu32__rb_cObject>:
6cd41f4e:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd41f53:	04 24                	add    $0x24,%al
6cd41f55:	e8 86 90 00 00       	call   6cd4afe0 <_rb_const_get>
6cd41f5a:	89 c7                	mov    %eax,%edi
6cd41f5c:	83 f8 04             	cmp    $0x4,%eax
6cd41f5f:	0f 85 17 27 00 00    	jne    6cd4467c <__fu22__ruby_current_node+0x219>
6cd41f65:	8d 76 00             	lea    0x0(%esi),%esi
6cd41f68:	c7 85 2c eb ff ff 00 	movl   $0x0,-0x14d4(%ebp)
6cd41f6f:	00 00 00 
6cd41f72:	83 c6 08             	add    $0x8,%esi
6cd41f75:	8b bd 58 eb ff ff    	mov    -0x14a8(%ebp),%edi
6cd41f7b:	85 ff                	test   %edi,%edi
6cd41f7d:	0f 84 07 fe ff ff    	je     6cd41d8a <__fu2__ruby_current_node+0xc9>
6cd41f83:	c7 04 24 8c 20 d5 6c 	movl   $0x6cd5208c,(%esp)
6cd41f8a:	e8 19 90 00 00       	call   6cd4afa8 <_rb_intern>
6cd41f8f:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41f93:	a1                   	.byte 0xa1

6cd41f94 <__fu33__rb_cObject>:
6cd41f94:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd41f99:	04 24                	add    $0x24,%al
6cd41f9b:	e8 40 90 00 00       	call   6cd4afe0 <_rb_const_get>
6cd41fa0:	89 c7                	mov    %eax,%edi
6cd41fa2:	83 f8 04             	cmp    $0x4,%eax
6cd41fa5:	0f 85 07 21 00 00    	jne    6cd440b2 <__fu21__ruby_current_node+0x1d5>
6cd41fab:	c7 04 24 8c 20 d5 6c 	movl   $0x6cd5208c,(%esp)
6cd41fb2:	e8 f1 8f 00 00       	call   6cd4afa8 <_rb_intern>
6cd41fb7:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd41fbb:	a1                   	.byte 0xa1

6cd41fbc <__fu34__rb_cObject>:
6cd41fbc:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd41fc1:	04 24                	add    $0x24,%al
6cd41fc3:	e8 18 90 00 00       	call   6cd4afe0 <_rb_const_get>
6cd41fc8:	89 c7                	mov    %eax,%edi
6cd41fca:	83 f8 04             	cmp    $0x4,%eax
6cd41fcd:	0f 85 16 28 00 00    	jne    6cd447e9 <__fu23__ruby_current_node+0xca>
6cd41fd3:	c7 85 4c eb ff ff 00 	movl   $0x0,-0x14b4(%ebp)
6cd41fda:	00 00 00 
6cd41fdd:	8b 8d 48 eb ff ff    	mov    -0x14b8(%ebp),%ecx
6cd41fe3:	85 c9                	test   %ecx,%ecx
6cd41fe5:	0f 84 ad fd ff ff    	je     6cd41d98 <__fu2__ruby_current_node+0xd7>
6cd41feb:	90                   	nop
6cd41fec:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd41ff3:	00 
6cd41ff4:	c7 04 24 31 20 d5 6c 	movl   $0x6cd52031,(%esp)
6cd41ffb:	e8 10 85 00 00       	call   6cd4a510 <__gethwinfo>
6cd42000:	89 85 3c eb ff ff    	mov    %eax,-0x14c4(%ebp)
6cd42006:	85 c0                	test   %eax,%eax
6cd42008:	0f 84 8a fd ff ff    	je     6cd41d98 <__fu2__ruby_current_node+0xd7>
6cd4200e:	89 c7                	mov    %eax,%edi
6cd42010:	31 c0                	xor    %eax,%eax
6cd42012:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd42017:	f2 ae                	repnz scas %es:(%edi),%al
6cd42019:	f7 d1                	not    %ecx
6cd4201b:	8d 74 0e ff          	lea    -0x1(%esi,%ecx,1),%esi
6cd4201f:	e9 74 fd ff ff       	jmp    6cd41d98 <__fu2__ruby_current_node+0xd7>
6cd42024:	3c 04                	cmp    $0x4,%al
6cd42026:	74 74                	je     6cd4209c <__fu34__rb_cObject+0xe0>
6cd42028:	72 62                	jb     6cd4208c <__fu34__rb_cObject+0xd0>
6cd4202a:	3c 80                	cmp    $0x80,%al
6cd4202c:	0f 85 6a fc ff ff    	jne    6cd41c9c <__fu1__ruby_current_node+0x6e>
6cd42032:	89 1c 24             	mov    %ebx,(%esp)
6cd42035:	e8 da 37 00 00       	call   6cd45814 <__decode_long>
6cd4203a:	89 c6                	mov    %eax,%esi
6cd4203c:	85 c0                	test   %eax,%eax
6cd4203e:	0f 84 58 fc ff ff    	je     6cd41c9c <__fu1__ruby_current_node+0x6e>
6cd42044:	89 1c 24             	mov    %ebx,(%esp)
6cd42047:	e8 88 37 00 00       	call   6cd457d4 <__decode_char>
6cd4204c:	4e                   	dec    %esi
6cd4204d:	75 f5                	jne    6cd42044 <__fu34__rb_cObject+0x88>
6cd4204f:	e9 48 fc ff ff       	jmp    6cd41c9c <__fu1__ruby_current_node+0x6e>
6cd42054:	fe c8                	dec    %al
6cd42056:	0f 85 40 fc ff ff    	jne    6cd41c9c <__fu1__ruby_current_node+0x6e>
6cd4205c:	89 1c 24             	mov    %ebx,(%esp)
6cd4205f:	e8 b0 37 00 00       	call   6cd45814 <__decode_long>
6cd42064:	89 85 28 eb ff ff    	mov    %eax,-0x14d8(%ebp)
6cd4206a:	c7 85 5c eb ff ff 01 	movl   $0x1,-0x14a4(%ebp)
6cd42071:	00 00 00 
6cd42074:	e9 23 fc ff ff       	jmp    6cd41c9c <__fu1__ruby_current_node+0x6e>
6cd42079:	8d 76 00             	lea    0x0(%esi),%esi
6cd4207c:	c7 85 58 eb ff ff 01 	movl   $0x1,-0x14a8(%ebp)
6cd42083:	00 00 00 
6cd42086:	e9 11 fc ff ff       	jmp    6cd41c9c <__fu1__ruby_current_node+0x6e>
6cd4208b:	90                   	nop
6cd4208c:	c7 85 48 eb ff ff 01 	movl   $0x1,-0x14b8(%ebp)
6cd42093:	00 00 00 
6cd42096:	e9 01 fc ff ff       	jmp    6cd41c9c <__fu1__ruby_current_node+0x6e>
6cd4209b:	90                   	nop
6cd4209c:	89 1c 24             	mov    %ebx,(%esp)
6cd4209f:	e8 70 37 00 00       	call   6cd45814 <__decode_long>
6cd420a4:	89 85 54 eb ff ff    	mov    %eax,-0x14ac(%ebp)
6cd420aa:	e9 ed fb ff ff       	jmp    6cd41c9c <__fu1__ruby_current_node+0x6e>
6cd420af:	90                   	nop
6cd420b0:	89 9d 38 eb ff ff    	mov    %ebx,-0x14c8(%ebp)
6cd420b6:	8b 9d 60 eb ff ff    	mov    -0x14a0(%ebp),%ebx
6cd420bc:	8b 8d 50 eb ff ff    	mov    -0x14b0(%ebp),%ecx
6cd420c2:	89 0c 24             	mov    %ecx,(%esp)
6cd420c5:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd420cb:	e8 e8 8e 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd420d0:	8b 3b                	mov    (%ebx),%edi
6cd420d2:	85 ff                	test   %edi,%edi
6cd420d4:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd420da:	0f 84 66 23 00 00    	je     6cd44446 <__fu21__ruby_current_node+0x569>
6cd420e0:	8b bd 64 eb ff ff    	mov    -0x149c(%ebp),%edi
6cd420e6:	8b 5f 08             	mov    0x8(%edi),%ebx
6cd420e9:	85 db                	test   %ebx,%ebx
6cd420eb:	0f 85 17 0d 00 00    	jne    6cd42e08 <__fu7__ruby_current_node+0x326>
6cd420f1:	8d 5a f1             	lea    -0xf(%edx),%ebx
6cd420f4:	89 1c 24             	mov    %ebx,(%esp)
6cd420f7:	e8 c4 8e 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd420fc:	89 85 50 eb ff ff    	mov    %eax,-0x14b0(%ebp)
6cd42102:	85 c0                	test   %eax,%eax
6cd42104:	0f 84 80 06 00 00    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd4210a:	89 c7                	mov    %eax,%edi
6cd4210c:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd42112:	83 c6 0c             	add    $0xc,%esi
6cd42115:	89 d9                	mov    %ebx,%ecx
6cd42117:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd42119:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
6cd42120:	00 
6cd42121:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd42125:	8b bd 50 eb ff ff    	mov    -0x14b0(%ebp),%edi
6cd4212b:	89 3c 24             	mov    %edi,(%esp)
6cd4212e:	e8 19 30 00 00       	call   6cd4514c <_mstream_open_ex>
6cd42133:	89 85 64 eb ff ff    	mov    %eax,-0x149c(%ebp)
6cd42139:	c7 85 20 eb ff ff 00 	movl   $0x0,-0x14e0(%ebp)
6cd42140:	00 00 00 
6cd42143:	31 db                	xor    %ebx,%ebx
6cd42145:	c7 85 28 eb ff ff 00 	movl   $0x0,-0x14d8(%ebp)
6cd4214c:	00 00 00 
6cd4214f:	c7 85 5c eb ff ff 00 	movl   $0x0,-0x14a4(%ebp)
6cd42156:	00 00 00 
6cd42159:	c7 85 60 eb ff ff 00 	movl   $0x0,-0x14a0(%ebp)
6cd42160:	00 00 00 
6cd42163:	90                   	nop
6cd42164:	8b 8d 64 eb ff ff    	mov    -0x149c(%ebp),%ecx
6cd4216a:	89 0c 24             	mov    %ecx,(%esp)
6cd4216d:	e8 62 36 00 00       	call   6cd457d4 <__decode_char>
6cd42172:	3c ff                	cmp    $0xff,%al
6cd42174:	0f 84 2a 05 00 00    	je     6cd426a4 <__fu6__ruby_current_node+0x13e>
6cd4217a:	3c 0c                	cmp    $0xc,%al
6cd4217c:	0f 87 9e 00 00 00    	ja     6cd42220 <__fu3__ruby_current_node+0x75>
6cd42182:	0f b6 c0             	movzbl %al,%eax
6cd42185:	ff 24 85 4c 21 d5 6c 	jmp    *0x6cd5214c(,%eax,4)
6cd4218c:	8b bd 64 eb ff ff    	mov    -0x149c(%ebp),%edi
6cd42192:	89 3c 24             	mov    %edi,(%esp)
6cd42195:	e8 ee 38 00 00       	call   6cd45a88 <__decode_str_noalloc>
6cd4219a:	89 85 48 eb ff ff    	mov    %eax,-0x14b8(%ebp)
6cd421a0:	89 3c 24             	mov    %edi,(%esp)
6cd421a3:	e8 e0 38 00 00       	call   6cd45a88 <__decode_str_noalloc>
6cd421a8:	89 c7                	mov    %eax,%edi
6cd421aa:	a1                   	.byte 0xa1

6cd421ab <__fu3__ruby_current_node>:
6cd421ab:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd421af:	85 c0                	test   %eax,%eax
6cd421b1:	0f 84 1a 20 00 00    	je     6cd441d1 <__fu21__ruby_current_node+0x2f4>
6cd421b7:	8b 40 04             	mov    0x4(%eax),%eax
6cd421ba:	89 04 24             	mov    %eax,(%esp)
6cd421bd:	e8 ce 8d 00 00       	call   6cd4af90 <_rb_str_new2>
6cd421c2:	89 85 58 eb ff ff    	mov    %eax,-0x14a8(%ebp)
6cd421c8:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd421cc:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd421d1:	89 04 24             	mov    %eax,(%esp)
6cd421d4:	e8 bf 8d 00 00       	call   6cd4af98 <_rb_hash_aref>
6cd421d9:	89 c6                	mov    %eax,%esi
6cd421db:	8b 85 48 eb ff ff    	mov    -0x14b8(%ebp),%eax
6cd421e1:	89 04 24             	mov    %eax,(%esp)
6cd421e4:	e8 a7 8d 00 00       	call   6cd4af90 <_rb_str_new2>
6cd421e9:	89 85 48 eb ff ff    	mov    %eax,-0x14b8(%ebp)
6cd421ef:	83 fe 04             	cmp    $0x4,%esi
6cd421f2:	0f 84 04 20 00 00    	je     6cd441fc <__fu21__ruby_current_node+0x31f>
6cd421f8:	85 ff                	test   %edi,%edi
6cd421fa:	0f 84 44 20 00 00    	je     6cd44244 <__fu21__ruby_current_node+0x367>
6cd42200:	89 3c 24             	mov    %edi,(%esp)
6cd42203:	e8 88 8d 00 00       	call   6cd4af90 <_rb_str_new2>
6cd42208:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4220c:	8b 8d 48 eb ff ff    	mov    -0x14b8(%ebp),%ecx
6cd42212:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd42216:	89 34 24             	mov    %esi,(%esp)
6cd42219:	e8 ea 8d 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd4221e:	66 90                	xchg   %ax,%ax
6cd42220:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd42226:	85 d2                	test   %edx,%edx
6cd42228:	0f 84 36 ff ff ff    	je     6cd42164 <__fu34__rb_cObject+0x1a8>
6cd4222e:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd42234:	89 34 24             	mov    %esi,(%esp)
6cd42237:	e8 74 2f 00 00       	call   6cd451b0 <_mstream_close>
6cd4223c:	89 1c 24             	mov    %ebx,(%esp)
6cd4223f:	e8 50 6c 00 00       	call   6cd48e94 <_free_license>
6cd42244:	8b bd 50 eb ff ff    	mov    -0x14b0(%ebp),%edi
6cd4224a:	89 3c 24             	mov    %edi,(%esp)
6cd4224d:	e8 66 8d 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42252:	8b 85 44 eb ff ff    	mov    -0x14bc(%ebp),%eax
6cd42258:	89 04 24             	mov    %eax,(%esp)
6cd4225b:	e8 58 8d 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42260:	8b 95 38 eb ff ff    	mov    -0x14c8(%ebp),%edx
6cd42266:	89 14 24             	mov    %edx,(%esp)
6cd42269:	e8 4a 8d 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4226e:	a1                   	.byte 0xa1

6cd4226f <__fu4__ruby_current_node>:
6cd4226f:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd42273:	85 c0                	test   %eax,%eax
6cd42275:	0f 84 20 15 00 00    	je     6cd4379b <__fu17__ruby_current_node+0x143>
6cd4227b:	8b 40 04             	mov    0x4(%eax),%eax
6cd4227e:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd42282:	c7 04 24 0b 00 00 00 	movl   $0xb,(%esp)
6cd42289:	e8 06 f7 ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd4228e:	e9 d1 fe ff ff       	jmp    6cd42164 <__fu34__rb_cObject+0x1a8>
6cd42293:	8b 8d 64 eb ff ff    	mov    -0x149c(%ebp),%ecx
6cd42299:	89 0c 24             	mov    %ecx,(%esp)
6cd4229c:	e8 e7 37 00 00       	call   6cd45a88 <__decode_str_noalloc>
6cd422a1:	89 85 28 eb ff ff    	mov    %eax,-0x14d8(%ebp)
6cd422a7:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd422ad:	85 d2                	test   %edx,%edx
6cd422af:	0f 84 af fe ff ff    	je     6cd42164 <__fu34__rb_cObject+0x1a8>
6cd422b5:	e9 74 ff ff ff       	jmp    6cd4222e <__fu3__ruby_current_node+0x83>
6cd422ba:	8b 95 64 eb ff ff    	mov    -0x149c(%ebp),%edx
6cd422c0:	89 14 24             	mov    %edx,(%esp)
6cd422c3:	e8 70 36 00 00       	call   6cd45938 <__decode_str>
6cd422c8:	85 c0                	test   %eax,%eax
6cd422ca:	0f 84 50 ff ff ff    	je     6cd42220 <__fu3__ruby_current_node+0x75>
6cd422d0:	89 04 24             	mov    %eax,(%esp)
6cd422d3:	e8 e0 8c 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd422d8:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd422de:	85 d2                	test   %edx,%edx
6cd422e0:	0f 84 7e fe ff ff    	je     6cd42164 <__fu34__rb_cObject+0x1a8>
6cd422e6:	e9 43 ff ff ff       	jmp    6cd4222e <__fu3__ruby_current_node+0x83>
6cd422eb:	8b 8d 64 eb ff ff    	mov    -0x149c(%ebp),%ecx
6cd422f1:	89 0c 24             	mov    %ecx,(%esp)
6cd422f4:	e8 1b 35 00 00       	call   6cd45814 <__decode_long>
6cd422f9:	89 85 1c eb ff ff    	mov    %eax,-0x14e4(%ebp)
6cd422ff:	a1                   	.byte 0xa1

6cd42300 <__fu5__ruby_current_node>:
6cd42300:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd42304:	85 c0                	test   %eax,%eax
6cd42306:	0f 84 31 1f 00 00    	je     6cd4423d <__fu21__ruby_current_node+0x360>
6cd4230c:	8b 40 04             	mov    0x4(%eax),%eax
6cd4230f:	89 04 24             	mov    %eax,(%esp)
6cd42312:	e8 79 8c 00 00       	call   6cd4af90 <_rb_str_new2>
6cd42317:	89 c2                	mov    %eax,%edx
6cd42319:	83 f8 04             	cmp    $0x4,%eax
6cd4231c:	0f 84 fe fe ff ff    	je     6cd42220 <__fu3__ruby_current_node+0x75>
6cd42322:	8b 3d 78 10 d5 6c    	mov    0x6cd51078,%edi
6cd42328:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd4232d:	31 c0                	xor    %eax,%eax
6cd4232f:	f2 ae                	repnz scas %es:(%edi),%al
6cd42331:	f7 d1                	not    %ecx
6cd42333:	49                   	dec    %ecx
6cd42334:	89 8d 3c eb ff ff    	mov    %ecx,-0x14c4(%ebp)
6cd4233a:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
6cd42341:	00 
6cd42342:	8b 42 0c             	mov    0xc(%edx),%eax
6cd42345:	89 04 24             	mov    %eax,(%esp)
6cd42348:	e8 ff 93 00 00       	call   6cd4b74c <_open>
6cd4234d:	89 85 48 eb ff ff    	mov    %eax,-0x14b8(%ebp)
6cd42353:	40                   	inc    %eax
6cd42354:	0f 84 d9 1e 00 00    	je     6cd44233 <__fu21__ruby_current_node+0x356>
6cd4235a:	31 ff                	xor    %edi,%edi
6cd4235c:	31 f6                	xor    %esi,%esi
6cd4235e:	31 d2                	xor    %edx,%edx
6cd42360:	8b 8d 3c eb ff ff    	mov    -0x14c4(%ebp),%ecx
6cd42366:	f7 d9                	neg    %ecx
6cd42368:	89 8d 24 eb ff ff    	mov    %ecx,-0x14dc(%ebp)
6cd4236e:	89 9d 18 eb ff ff    	mov    %ebx,-0x14e8(%ebp)
6cd42374:	89 d3                	mov    %edx,%ebx
6cd42376:	eb 5a                	jmp    6cd423d2 <__fu5__ruby_current_node+0xd2>
6cd42378:	03 95 24 eb ff ff    	add    -0x14dc(%ebp),%edx
6cd4237e:	a1 78 10 d5 6c       	mov    0x6cd51078,%eax
6cd42383:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd42387:	89 14 24             	mov    %edx,(%esp)
6cd4238a:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd42390:	e8 1f da 00 00       	call   6cd4fdb4 <_strstr>
6cd42395:	85 c0                	test   %eax,%eax
6cd42397:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd4239d:	0f 85 92 22 00 00    	jne    6cd44635 <__fu22__ruby_current_node+0x1d2>
6cd423a3:	a1 7c 10 d5 6c       	mov    0x6cd5107c,%eax
6cd423a8:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd423ac:	89 14 24             	mov    %edx,(%esp)
6cd423af:	e8 00 da 00 00       	call   6cd4fdb4 <_strstr>
6cd423b4:	85 c0                	test   %eax,%eax
6cd423b6:	0f 85 f4 20 00 00    	jne    6cd444b0 <__fu22__ruby_current_node+0x4d>
6cd423bc:	81 bd 58 eb ff ff 00 	cmpl   $0x400,-0x14a8(%ebp)
6cd423c3:	04 00 00 
6cd423c6:	0f 85 f0 17 00 00    	jne    6cd43bbc <__fu19__ruby_current_node+0x133>
6cd423cc:	81 c7 00 04 00 00    	add    $0x400,%edi
6cd423d2:	85 db                	test   %ebx,%ebx
6cd423d4:	0f 84 3f 14 00 00    	je     6cd43819 <__fu18__ruby_current_node+0x5c>
6cd423da:	8d 86 01 04 00 00    	lea    0x401(%esi),%eax
6cd423e0:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd423e4:	89 1c 24             	mov    %ebx,(%esp)
6cd423e7:	e8 24 8c 00 00       	call   6cd4b010 <_ruby_xrealloc>
6cd423ec:	89 c3                	mov    %eax,%ebx
6cd423ee:	85 c0                	test   %eax,%eax
6cd423f0:	0f 84 94 03 00 00    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd423f6:	8d 14 3b             	lea    (%ebx,%edi,1),%edx
6cd423f9:	81 c6 00 04 00 00    	add    $0x400,%esi
6cd423ff:	c7 44 24 08 00 04 00 	movl   $0x400,0x8(%esp)
6cd42406:	00 
6cd42407:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4240b:	8b 85 48 eb ff ff    	mov    -0x14b8(%ebp),%eax
6cd42411:	89 04 24             	mov    %eax,(%esp)
6cd42414:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd4241a:	e8 f9 8b 00 00       	call   6cd4b018 <_rb_w32_read>
6cd4241f:	89 85 58 eb ff ff    	mov    %eax,-0x14a8(%ebp)
6cd42425:	c6 04 33 00          	movb   $0x0,(%ebx,%esi,1)
6cd42429:	39 bd 3c eb ff ff    	cmp    %edi,-0x14c4(%ebp)
6cd4242f:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd42435:	0f 82 3d ff ff ff    	jb     6cd42378 <__fu5__ruby_current_node+0x78>
6cd4243b:	89 da                	mov    %ebx,%edx
6cd4243d:	e9 3c ff ff ff       	jmp    6cd4237e <__fu5__ruby_current_node+0x7e>
6cd42442:	c7 05 44 50 d5 6c 01 	movl   $0x1,0x6cd55044
6cd42449:	00 00 00 
6cd4244c:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd42452:	85 d2                	test   %edx,%edx
6cd42454:	0f 84 0a fd ff ff    	je     6cd42164 <__fu34__rb_cObject+0x1a8>
6cd4245a:	e9 cf fd ff ff       	jmp    6cd4222e <__fu3__ruby_current_node+0x83>
6cd4245f:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd42465:	89 34 24             	mov    %esi,(%esp)
6cd42468:	e8 a7 33 00 00       	call   6cd45814 <__decode_long>
6cd4246d:	89 c7                	mov    %eax,%edi
6cd4246f:	89 34 24             	mov    %esi,(%esp)
6cd42472:	e8 c1 34 00 00       	call   6cd45938 <__decode_str>
6cd42477:	89 c6                	mov    %eax,%esi
6cd42479:	8b 0c bd 4c 50 d5 6c 	mov    0x6cd5504c(,%edi,4),%ecx
6cd42480:	85 c9                	test   %ecx,%ecx
6cd42482:	0f 85 98 fd ff ff    	jne    6cd42220 <__fu3__ruby_current_node+0x75>
6cd42488:	89 04 bd 4c 50 d5 6c 	mov    %eax,0x6cd5504c(,%edi,4)
6cd4248f:	4f                   	dec    %edi
6cd42490:	0f 85 8a fd ff ff    	jne    6cd42220 <__fu3__ruby_current_node+0x75>
6cd42496:	83 c9 ff             	or     $0xffffffff,%ecx
6cd42499:	89 c7                	mov    %eax,%edi
6cd4249b:	31 c0                	xor    %eax,%eax
6cd4249d:	f2 ae                	repnz scas %es:(%edi),%al
6cd4249f:	f7 d1                	not    %ecx
6cd424a1:	89 0c 24             	mov    %ecx,(%esp)
6cd424a4:	e8 17 8b 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd424a9:	a3 54 50 d5 6c       	mov    %eax,0x6cd55054
6cd424ae:	85 c0                	test   %eax,%eax
6cd424b0:	0f 84 d4 02 00 00    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd424b6:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd424ba:	89 04 24             	mov    %eax,(%esp)
6cd424bd:	e8 ea d8 00 00       	call   6cd4fdac <_strcpy>
6cd424c2:	83 c9 ff             	or     $0xffffffff,%ecx
6cd424c5:	89 f7                	mov    %esi,%edi
6cd424c7:	31 c0                	xor    %eax,%eax
6cd424c9:	f2 ae                	repnz scas %es:(%edi),%al
6cd424cb:	f7 d1                	not    %ecx
6cd424cd:	89 0c 24             	mov    %ecx,(%esp)
6cd424d0:	e8 eb 8a 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd424d5:	a3 58 50 d5 6c       	mov    %eax,0x6cd55058
6cd424da:	85 c0                	test   %eax,%eax
6cd424dc:	0f 84 a8 02 00 00    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd424e2:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd424e6:	89 04 24             	mov    %eax,(%esp)
6cd424e9:	e8 be d8 00 00       	call   6cd4fdac <_strcpy>
6cd424ee:	e9 2d fd ff ff       	jmp    6cd42220 <__fu3__ruby_current_node+0x75>
6cd424f3:	90                   	nop
6cd424f4:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd424fa:	89 34 24             	mov    %esi,(%esp)
6cd424fd:	e8 86 35 00 00       	call   6cd45a88 <__decode_str_noalloc>
6cd42502:	89 85 60 eb ff ff    	mov    %eax,-0x14a0(%ebp)
6cd42508:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd4250d:	89 c7                	mov    %eax,%edi
6cd4250f:	31 c0                	xor    %eax,%eax
6cd42511:	f2 ae                	repnz scas %es:(%edi),%al
6cd42513:	f7 d1                	not    %ecx
6cd42515:	89 0c 24             	mov    %ecx,(%esp)
6cd42518:	e8 a3 8a 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd4251d:	a3 ac 50 d5 6c       	mov    %eax,0x6cd550ac
6cd42522:	85 c0                	test   %eax,%eax
6cd42524:	0f 84 60 02 00 00    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd4252a:	8b 95 60 eb ff ff    	mov    -0x14a0(%ebp),%edx
6cd42530:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd42534:	89 04 24             	mov    %eax,(%esp)
6cd42537:	e8 70 d8 00 00       	call   6cd4fdac <_strcpy>
6cd4253c:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd42542:	85 d2                	test   %edx,%edx
6cd42544:	0f 84 1a fc ff ff    	je     6cd42164 <__fu34__rb_cObject+0x1a8>
6cd4254a:	e9 df fc ff ff       	jmp    6cd4222e <__fu3__ruby_current_node+0x83>
6cd4254f:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd42555:	89 34 24             	mov    %esi,(%esp)
6cd42558:	e8 b7 32 00 00       	call   6cd45814 <__decode_long>
6cd4255d:	89 c7                	mov    %eax,%edi
6cd4255f:	89 85 20 eb ff ff    	mov    %eax,-0x14e0(%ebp)
6cd42565:	a1                   	.byte 0xa1

6cd42566 <__fu6__ruby_current_node>:
6cd42566:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd4256a:	85 c0                	test   %eax,%eax
6cd4256c:	0f 84 66 1c 00 00    	je     6cd441d8 <__fu21__ruby_current_node+0x2fb>
6cd42572:	8b 40 04             	mov    0x4(%eax),%eax
6cd42575:	89 04 24             	mov    %eax,(%esp)
6cd42578:	e8 13 8a 00 00       	call   6cd4af90 <_rb_str_new2>
6cd4257d:	89 85 58 eb ff ff    	mov    %eax,-0x14a8(%ebp)
6cd42583:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd42587:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd4258c:	89 04 24             	mov    %eax,(%esp)
6cd4258f:	e8 04 8a 00 00       	call   6cd4af98 <_rb_hash_aref>
6cd42594:	89 c6                	mov    %eax,%esi
6cd42596:	c7 04 24 f0 20 d5 6c 	movl   $0x6cd520f0,(%esp)
6cd4259d:	e8 ee 89 00 00       	call   6cd4af90 <_rb_str_new2>
6cd425a2:	89 85 48 eb ff ff    	mov    %eax,-0x14b8(%ebp)
6cd425a8:	83 fe 04             	cmp    $0x4,%esi
6cd425ab:	0f 84 f2 1b 00 00    	je     6cd441a3 <__fu21__ruby_current_node+0x2c6>
6cd425b1:	89 3c 24             	mov    %edi,(%esp)
6cd425b4:	e8 47 8a 00 00       	call   6cd4b000 <_rb_uint2inum>
6cd425b9:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd425bd:	8b 95 48 eb ff ff    	mov    -0x14b8(%ebp),%edx
6cd425c3:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd425c7:	89 34 24             	mov    %esi,(%esp)
6cd425ca:	e8 39 8a 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd425cf:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd425d5:	85 d2                	test   %edx,%edx
6cd425d7:	0f 84 87 fb ff ff    	je     6cd42164 <__fu34__rb_cObject+0x1a8>
6cd425dd:	e9 4c fc ff ff       	jmp    6cd4222e <__fu3__ruby_current_node+0x83>
6cd425e2:	8b 95 64 eb ff ff    	mov    -0x149c(%ebp),%edx
6cd425e8:	89 14 24             	mov    %edx,(%esp)
6cd425eb:	e8 24 32 00 00       	call   6cd45814 <__decode_long>
6cd425f0:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd425f6:	85 d2                	test   %edx,%edx
6cd425f8:	0f 84 66 fb ff ff    	je     6cd42164 <__fu34__rb_cObject+0x1a8>
6cd425fe:	e9 2b fc ff ff       	jmp    6cd4222e <__fu3__ruby_current_node+0x83>
6cd42603:	8b 85 64 eb ff ff    	mov    -0x149c(%ebp),%eax
6cd42609:	89 04 24             	mov    %eax,(%esp)
6cd4260c:	e8 77 34 00 00       	call   6cd45a88 <__decode_str_noalloc>
6cd42611:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd42617:	85 d2                	test   %edx,%edx
6cd42619:	0f 84 45 fb ff ff    	je     6cd42164 <__fu34__rb_cObject+0x1a8>
6cd4261f:	e9 0a fc ff ff       	jmp    6cd4222e <__fu3__ruby_current_node+0x83>
6cd42624:	c7 04 24 cc 08 00 00 	movl   $0x8cc,(%esp)
6cd4262b:	e8 90 89 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd42630:	89 c3                	mov    %eax,%ebx
6cd42632:	85 c0                	test   %eax,%eax
6cd42634:	0f 84 50 01 00 00    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd4263a:	b9 cc 08 00 00       	mov    $0x8cc,%ecx
6cd4263f:	89 c7                	mov    %eax,%edi
6cd42641:	31 c0                	xor    %eax,%eax
6cd42643:	f3 aa                	rep stos %al,%es:(%edi)
6cd42645:	8b 95 64 eb ff ff    	mov    -0x149c(%ebp),%edx
6cd4264b:	89 14 24             	mov    %edx,(%esp)
6cd4264e:	e8 81 31 00 00       	call   6cd457d4 <__decode_char>
6cd42653:	84 c0                	test   %al,%al
6cd42655:	0f 85 52 08 00 00    	jne    6cd42ead <__fu7__ruby_current_node+0x3cb>
6cd4265b:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd4265f:	8b 8d 64 eb ff ff    	mov    -0x149c(%ebp),%ecx
6cd42665:	89 0c 24             	mov    %ecx,(%esp)
6cd42668:	e8 37 65 00 00       	call   6cd48ba4 <_decode_license>
6cd4266d:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd42673:	85 d2                	test   %edx,%edx
6cd42675:	0f 84 e9 fa ff ff    	je     6cd42164 <__fu34__rb_cObject+0x1a8>
6cd4267b:	e9 ae fb ff ff       	jmp    6cd4222e <__fu3__ruby_current_node+0x83>
6cd42680:	8b 8d 64 eb ff ff    	mov    -0x149c(%ebp),%ecx
6cd42686:	89 0c 24             	mov    %ecx,(%esp)
6cd42689:	e8 fa 33 00 00       	call   6cd45a88 <__decode_str_noalloc>
6cd4268e:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd42694:	85 d2                	test   %edx,%edx
6cd42696:	0f 84 c8 fa ff ff    	je     6cd42164 <__fu34__rb_cObject+0x1a8>
6cd4269c:	e9 8d fb ff ff       	jmp    6cd4222e <__fu3__ruby_current_node+0x83>
6cd426a1:	8d 76 00             	lea    0x0(%esi),%esi
6cd426a4:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd426aa:	89 34 24             	mov    %esi,(%esp)
6cd426ad:	e8 fe 2a 00 00       	call   6cd451b0 <_mstream_close>
6cd426b2:	8b 85 5c eb ff ff    	mov    -0x14a4(%ebp),%eax
6cd426b8:	85 c0                	test   %eax,%eax
6cd426ba:	0f 84 29 11 00 00    	je     6cd437e9 <__fu18__ruby_current_node+0x2c>
6cd426c0:	c7 04 24 8c 20 d5 6c 	movl   $0x6cd5208c,(%esp)
6cd426c7:	e8 dc 88 00 00       	call   6cd4afa8 <_rb_intern>
6cd426cc:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd426d0:	a1                   	.byte 0xa1

6cd426d1 <__fu35__rb_cObject>:
6cd426d1:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd426d6:	04 24                	add    $0x24,%al
6cd426d8:	e8 03 89 00 00       	call   6cd4afe0 <_rb_const_get>
6cd426dd:	89 c6                	mov    %eax,%esi
6cd426df:	83 f8 04             	cmp    $0x4,%eax
6cd426e2:	0f 85 66 1b 00 00    	jne    6cd4424e <__fu21__ruby_current_node+0x371>
6cd426e8:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
6cd426ef:	00 
6cd426f0:	8b 8d 5c eb ff ff    	mov    -0x14a4(%ebp),%ecx
6cd426f6:	89 0c 24             	mov    %ecx,(%esp)
6cd426f9:	e8 4e 90 00 00       	call   6cd4b74c <_open>
6cd426fe:	89 c7                	mov    %eax,%edi
6cd42700:	83 f8 ff             	cmp    $0xffffffff,%eax
6cd42703:	0f 84 15 20 00 00    	je     6cd4471e <__fu22__ruby_current_node+0x2bb>
6cd42709:	8d 76 00             	lea    0x0(%esi),%esi
6cd4270c:	c7 04 24 00 28 00 00 	movl   $0x2800,(%esp)
6cd42713:	e8 a8 88 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd42718:	89 85 64 eb ff ff    	mov    %eax,-0x149c(%ebp)
6cd4271e:	85 c0                	test   %eax,%eax
6cd42720:	74 68                	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd42722:	c7 85 3c eb ff ff 00 	movl   $0x0,-0x14c4(%ebp)
6cd42729:	00 00 00 
6cd4272c:	be 00 28 00 00       	mov    $0x2800,%esi
6cd42731:	89 9d 5c eb ff ff    	mov    %ebx,-0x14a4(%ebp)
6cd42737:	89 f3                	mov    %esi,%ebx
6cd42739:	66 31 f6             	xor    %si,%si
6cd4273c:	c7 44 24 08 00 04 00 	movl   $0x400,0x8(%esp)
6cd42743:	00 
6cd42744:	8b 85 64 eb ff ff    	mov    -0x149c(%ebp),%eax
6cd4274a:	01 f0                	add    %esi,%eax
6cd4274c:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd42750:	89 3c 24             	mov    %edi,(%esp)
6cd42753:	e8 c0 88 00 00       	call   6cd4b018 <_rb_w32_read>
6cd42758:	01 c6                	add    %eax,%esi
6cd4275a:	3d 00 04 00 00       	cmp    $0x400,%eax
6cd4275f:	75 7f                	jne    6cd427e0 <__fu35__rb_cObject+0x10f>
6cd42761:	89 d8                	mov    %ebx,%eax
6cd42763:	29 f0                	sub    %esi,%eax
6cd42765:	3d ff 03 00 00       	cmp    $0x3ff,%eax
6cd4276a:	77 d0                	ja     6cd4273c <__fu35__rb_cObject+0x6b>
6cd4276c:	d1 e3                	shl    %ebx
6cd4276e:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd42772:	8b 95 64 eb ff ff    	mov    -0x149c(%ebp),%edx
6cd42778:	89 14 24             	mov    %edx,(%esp)
6cd4277b:	e8 90 88 00 00       	call   6cd4b010 <_ruby_xrealloc>
6cd42780:	89 85 64 eb ff ff    	mov    %eax,-0x149c(%ebp)
6cd42786:	85 c0                	test   %eax,%eax
6cd42788:	75 b2                	jne    6cd4273c <__fu35__rb_cObject+0x6b>
6cd4278a:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd42791:	00 00 00 
6cd42794:	c7 04 24 38 20 d5 6c 	movl   $0x6cd52038,(%esp)
6cd4279b:	e8 38 88 00 00       	call   6cd4afd8 <_rb_fatal>
6cd427a0:	8b 85 2c eb ff ff    	mov    -0x14d4(%ebp),%eax
6cd427a6:	23 85 28 eb ff ff    	and    -0x14d8(%ebp),%eax
6cd427ac:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd427b0:	c7 44 24 04 eb 20 d5 	movl   $0x6cd520eb,0x4(%esp)
6cd427b7:	6c 
6cd427b8:	8d 8d bc fb ff ff    	lea    -0x444(%ebp),%ecx
6cd427be:	89 0c 24             	mov    %ecx,(%esp)
6cd427c1:	e8 c6 d5 00 00       	call   6cd4fd8c <_sprintf>
6cd427c6:	8d b5 bc fb ff ff    	lea    -0x444(%ebp),%esi
6cd427cc:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd427d0:	89 1c 24             	mov    %ebx,(%esp)
6cd427d3:	e8 bc d5 00 00       	call   6cd4fd94 <_strcat>
6cd427d8:	e9 06 f6 ff ff       	jmp    6cd41de3 <__fu2__ruby_current_node+0x122>
6cd427dd:	8d 76 00             	lea    0x0(%esi),%esi
6cd427e0:	8b 9d 5c eb ff ff    	mov    -0x14a4(%ebp),%ebx
6cd427e6:	89 b5 3c eb ff ff    	mov    %esi,-0x14c4(%ebp)
6cd427ec:	89 3c 24             	mov    %edi,(%esp)
6cd427ef:	e8 2c 88 00 00       	call   6cd4b020 <_rb_w32_close>
6cd427f4:	83 fe 07             	cmp    $0x7,%esi
6cd427f7:	0f 86 f6 06 00 00    	jbe    6cd42ef3 <__fu7__ruby_current_node+0x411>
6cd427fd:	8b 3d 0c 10 d5 6c    	mov    0x6cd5100c,%edi
6cd42803:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd42808:	31 c0                	xor    %eax,%eax
6cd4280a:	f2 ae                	repnz scas %es:(%edi),%al
6cd4280c:	89 ce                	mov    %ecx,%esi
6cd4280e:	f7 d6                	not    %esi
6cd42810:	8d 7e ff             	lea    -0x1(%esi),%edi
6cd42813:	89 bd 24 eb ff ff    	mov    %edi,-0x14dc(%ebp)
6cd42819:	8d 46 10             	lea    0x10(%esi),%eax
6cd4281c:	89 04 24             	mov    %eax,(%esp)
6cd4281f:	e8 9c 87 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd42824:	89 85 48 eb ff ff    	mov    %eax,-0x14b8(%ebp)
6cd4282a:	85 c0                	test   %eax,%eax
6cd4282c:	0f 84 58 ff ff ff    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd42832:	a1 0c 10 d5 6c       	mov    0x6cd5100c,%eax
6cd42837:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4283b:	8b 85 48 eb ff ff    	mov    -0x14b8(%ebp),%eax
6cd42841:	89 04 24             	mov    %eax,(%esp)
6cd42844:	e8 63 d5 00 00       	call   6cd4fdac <_strcpy>
6cd42849:	8b bd 60 eb ff ff    	mov    -0x14a0(%ebp),%edi
6cd4284f:	85 ff                	test   %edi,%edi
6cd42851:	74 3d                	je     6cd42890 <__fu35__rb_cObject+0x1bf>
6cd42853:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd42858:	8b bd 60 eb ff ff    	mov    -0x14a0(%ebp),%edi
6cd4285e:	31 c0                	xor    %eax,%eax
6cd42860:	f2 ae                	repnz scas %es:(%edi),%al
6cd42862:	f7 d1                	not    %ecx
6cd42864:	49                   	dec    %ecx
6cd42865:	8b 85 48 eb ff ff    	mov    -0x14b8(%ebp),%eax
6cd4286b:	03 85 24 eb ff ff    	add    -0x14dc(%ebp),%eax
6cd42871:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd42875:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd42879:	8b 95 60 eb ff ff    	mov    -0x14a0(%ebp),%edx
6cd4287f:	89 14 24             	mov    %edx,(%esp)
6cd42882:	e8 19 75 00 00       	call   6cd49da0 <_md5_encode>
6cd42887:	83 c6 0f             	add    $0xf,%esi
6cd4288a:	89 b5 24 eb ff ff    	mov    %esi,-0x14dc(%ebp)
6cd42890:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd42896:	83 c6 04             	add    $0x4,%esi
6cd42899:	8b 85 3c eb ff ff    	mov    -0x14c4(%ebp),%eax
6cd4289f:	83 e8 08             	sub    $0x8,%eax
6cd428a2:	8b 8d 64 eb ff ff    	mov    -0x149c(%ebp),%ecx
6cd428a8:	8b 09                	mov    (%ecx),%ecx
6cd428aa:	89 8d 5c eb ff ff    	mov    %ecx,-0x14a4(%ebp)
6cd428b0:	39 c1                	cmp    %eax,%ecx
6cd428b2:	0f 87 30 06 00 00    	ja     6cd42ee8 <__fu7__ruby_current_node+0x406>
6cd428b8:	8b 3e                	mov    (%esi),%edi
6cd428ba:	89 bd 1c eb ff ff    	mov    %edi,-0x14e4(%ebp)
6cd428c0:	8b 85 5c eb ff ff    	mov    -0x14a4(%ebp),%eax
6cd428c6:	48                   	dec    %eax
6cd428c7:	c1 e8 03             	shr    $0x3,%eax
6cd428ca:	8d 0c c5 08 00 00 00 	lea    0x8(,%eax,8),%ecx
6cd428d1:	8d 41 07             	lea    0x7(%ecx),%eax
6cd428d4:	89 04 24             	mov    %eax,(%esp)
6cd428d7:	89 8d 10 eb ff ff    	mov    %ecx,-0x14f0(%ebp)
6cd428dd:	e8 de 86 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd428e2:	89 85 60 eb ff ff    	mov    %eax,-0x14a0(%ebp)
6cd428e8:	85 c0                	test   %eax,%eax
6cd428ea:	8b 8d 10 eb ff ff    	mov    -0x14f0(%ebp),%ecx
6cd428f0:	0f 84 94 fe ff ff    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd428f6:	89 c2                	mov    %eax,%edx
6cd428f8:	83 e2 07             	and    $0x7,%edx
6cd428fb:	0f 85 db 05 00 00    	jne    6cd42edc <__fu7__ruby_current_node+0x3fa>
6cd42901:	31 c0                	xor    %eax,%eax
6cd42903:	03 85 60 eb ff ff    	add    -0x14a0(%ebp),%eax
6cd42909:	89 85 58 eb ff ff    	mov    %eax,-0x14a8(%ebp)
6cd4290f:	31 c0                	xor    %eax,%eax
6cd42911:	8b bd 58 eb ff ff    	mov    -0x14a8(%ebp),%edi
6cd42917:	f3 aa                	rep stos %al,%es:(%edi)
6cd42919:	83 c6 04             	add    $0x4,%esi
6cd4291c:	8b bd 58 eb ff ff    	mov    -0x14a8(%ebp),%edi
6cd42922:	8b 8d 5c eb ff ff    	mov    -0x14a4(%ebp),%ecx
6cd42928:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd4292a:	8b 85 24 eb ff ff    	mov    -0x14dc(%ebp),%eax
6cd42930:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd42934:	8b 95 48 eb ff ff    	mov    -0x14b8(%ebp),%edx
6cd4293a:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4293e:	8d 8d 74 eb ff ff    	lea    -0x148c(%ebp),%ecx
6cd42944:	89 0c 24             	mov    %ecx,(%esp)
6cd42947:	e8 d8 47 00 00       	call   6cd47124 <_bf_init>
6cd4294c:	8b b5 5c eb ff ff    	mov    -0x14a4(%ebp),%esi
6cd42952:	89 74 24 08          	mov    %esi,0x8(%esp)
6cd42956:	8b bd 58 eb ff ff    	mov    -0x14a8(%ebp),%edi
6cd4295c:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd42960:	8d 85 74 eb ff ff    	lea    -0x148c(%ebp),%eax
6cd42966:	89 04 24             	mov    %eax,(%esp)
6cd42969:	e8 2e 53 00 00       	call   6cd47c9c <_bf_decrypt_buffer>
6cd4296e:	8b 95 48 eb ff ff    	mov    -0x14b8(%ebp),%edx
6cd42974:	89 14 24             	mov    %edx,(%esp)
6cd42977:	e8 3c 86 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4297c:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd42980:	89 3c 24             	mov    %edi,(%esp)
6cd42983:	e8 cc 56 00 00       	call   6cd48054 <__crc32>
6cd42988:	39 85 1c eb ff ff    	cmp    %eax,-0x14e4(%ebp)
6cd4298e:	74 44                	je     6cd429d4 <__fu35__rb_cObject+0x303>
6cd42990:	8b 8d 60 eb ff ff    	mov    -0x14a0(%ebp),%ecx
6cd42996:	89 0c 24             	mov    %ecx,(%esp)
6cd42999:	e8 1a 86 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4299e:	8b b5 50 eb ff ff    	mov    -0x14b0(%ebp),%esi
6cd429a4:	89 34 24             	mov    %esi,(%esp)
6cd429a7:	e8 0c 86 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd429ac:	8b bd 44 eb ff ff    	mov    -0x14bc(%ebp),%edi
6cd429b2:	89 3c 24             	mov    %edi,(%esp)
6cd429b5:	e8 fe 85 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd429ba:	8b 85 38 eb ff ff    	mov    -0x14c8(%ebp),%eax
6cd429c0:	89 04 24             	mov    %eax,(%esp)
6cd429c3:	e8 f0 85 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd429c8:	c7 04 24 06 00 00 00 	movl   $0x6,(%esp)
6cd429cf:	e8 c0 ef ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd429d4:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
6cd429db:	00 
6cd429dc:	8b 95 5c eb ff ff    	mov    -0x14a4(%ebp),%edx
6cd429e2:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd429e6:	8b 8d 58 eb ff ff    	mov    -0x14a8(%ebp),%ecx
6cd429ec:	89 0c 24             	mov    %ecx,(%esp)
6cd429ef:	e8 58 27 00 00       	call   6cd4514c <_mstream_open_ex>
6cd429f4:	89 c6                	mov    %eax,%esi
6cd429f6:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd429fa:	89 04 24             	mov    %eax,(%esp)
6cd429fd:	e8 a2 61 00 00       	call   6cd48ba4 <_decode_license>
6cd42a02:	89 34 24             	mov    %esi,(%esp)
6cd42a05:	e8 a6 27 00 00       	call   6cd451b0 <_mstream_close>
6cd42a0a:	85 db                	test   %ebx,%ebx
6cd42a0c:	0f 84 a1 00 00 00    	je     6cd42ab3 <__fu35__rb_cObject+0x3e2>
6cd42a12:	8b 83 30 07 00 00    	mov    0x730(%ebx),%eax
6cd42a18:	85 c0                	test   %eax,%eax
6cd42a1a:	0f 84 93 00 00 00    	je     6cd42ab3 <__fu35__rb_cObject+0x3e2>
6cd42a20:	8b 95 3c eb ff ff    	mov    -0x14c4(%ebp),%edx
6cd42a26:	83 ea 0a             	sub    $0xa,%edx
6cd42a29:	2b 95 5c eb ff ff    	sub    -0x14a4(%ebp),%edx
6cd42a2f:	39 d0                	cmp    %edx,%eax
6cd42a31:	76 08                	jbe    6cd42a3b <__fu35__rb_cObject+0x36a>
6cd42a33:	89 93 30 07 00 00    	mov    %edx,0x730(%ebx)
6cd42a39:	89 d0                	mov    %edx,%eax
6cd42a3b:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd42a3f:	8b bd 64 eb ff ff    	mov    -0x149c(%ebp),%edi
6cd42a45:	8b b5 5c eb ff ff    	mov    -0x14a4(%ebp),%esi
6cd42a4b:	8d 44 37 0a          	lea    0xa(%edi,%esi,1),%eax
6cd42a4f:	89 04 24             	mov    %eax,(%esp)
6cd42a52:	e8 fd 55 00 00       	call   6cd48054 <__crc32>
6cd42a57:	39 83 34 07 00 00    	cmp    %eax,0x734(%ebx)
6cd42a5d:	74 54                	je     6cd42ab3 <__fu35__rb_cObject+0x3e2>
6cd42a5f:	8b 85 60 eb ff ff    	mov    -0x14a0(%ebp),%eax
6cd42a65:	89 04 24             	mov    %eax,(%esp)
6cd42a68:	e8 4b 85 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42a6d:	89 3c 24             	mov    %edi,(%esp)
6cd42a70:	e8 43 85 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42a75:	89 1c 24             	mov    %ebx,(%esp)
6cd42a78:	e8 17 64 00 00       	call   6cd48e94 <_free_license>
6cd42a7d:	8b 95 50 eb ff ff    	mov    -0x14b0(%ebp),%edx
6cd42a83:	89 14 24             	mov    %edx,(%esp)
6cd42a86:	e8 2d 85 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42a8b:	8b 8d 38 eb ff ff    	mov    -0x14c8(%ebp),%ecx
6cd42a91:	89 0c 24             	mov    %ecx,(%esp)
6cd42a94:	e8 1f 85 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42a99:	8b b5 44 eb ff ff    	mov    -0x14bc(%ebp),%esi
6cd42a9f:	89 34 24             	mov    %esi,(%esp)
6cd42aa2:	e8 11 85 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42aa7:	c7 04 24 06 00 00 00 	movl   $0x6,(%esp)
6cd42aae:	e8 e1 ee ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd42ab3:	8b bd 64 eb ff ff    	mov    -0x149c(%ebp),%edi
6cd42ab9:	89 3c 24             	mov    %edi,(%esp)
6cd42abc:	e8 f7 84 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42ac1:	85 db                	test   %ebx,%ebx
6cd42ac3:	0f 84 6f 04 00 00    	je     6cd42f38 <__fu7__ruby_current_node+0x456>
6cd42ac9:	8b b3 18 07 00 00    	mov    0x718(%ebx),%esi
6cd42acf:	85 f6                	test   %esi,%esi
6cd42ad1:	75 0e                	jne    6cd42ae1 <__fu35__rb_cObject+0x410>
6cd42ad3:	8b 85 20 eb ff ff    	mov    -0x14e0(%ebp),%eax
6cd42ad9:	89 83 18 07 00 00    	mov    %eax,0x718(%ebx)
6cd42adf:	89 c6                	mov    %eax,%esi
6cd42ae1:	a1                   	.byte 0xa1

6cd42ae2 <__fu7__ruby_current_node>:
6cd42ae2:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd42ae6:	85 c0                	test   %eax,%eax
6cd42ae8:	0f 84 dc 16 00 00    	je     6cd441ca <__fu21__ruby_current_node+0x2ed>
6cd42aee:	8b 40 04             	mov    0x4(%eax),%eax
6cd42af1:	89 04 24             	mov    %eax,(%esp)
6cd42af4:	e8 97 84 00 00       	call   6cd4af90 <_rb_str_new2>
6cd42af9:	89 85 64 eb ff ff    	mov    %eax,-0x149c(%ebp)
6cd42aff:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd42b03:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd42b08:	89 04 24             	mov    %eax,(%esp)
6cd42b0b:	e8 88 84 00 00       	call   6cd4af98 <_rb_hash_aref>
6cd42b10:	89 c7                	mov    %eax,%edi
6cd42b12:	c7 04 24 14 21 d5 6c 	movl   $0x6cd52114,(%esp)
6cd42b19:	e8 72 84 00 00       	call   6cd4af90 <_rb_str_new2>
6cd42b1e:	89 85 5c eb ff ff    	mov    %eax,-0x14a4(%ebp)
6cd42b24:	83 ff 04             	cmp    $0x4,%edi
6cd42b27:	0f 84 4f 16 00 00    	je     6cd4417c <__fu21__ruby_current_node+0x29f>
6cd42b2d:	89 34 24             	mov    %esi,(%esp)
6cd42b30:	e8 cb 84 00 00       	call   6cd4b000 <_rb_uint2inum>
6cd42b35:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd42b39:	8b 8d 5c eb ff ff    	mov    -0x14a4(%ebp),%ecx
6cd42b3f:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd42b43:	89 3c 24             	mov    %edi,(%esp)
6cd42b46:	e8 bd 84 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd42b4b:	8b 8b 20 03 00 00    	mov    0x320(%ebx),%ecx
6cd42b51:	85 c9                	test   %ecx,%ecx
6cd42b53:	74 3f                	je     6cd42b94 <__fu7__ruby_current_node+0xb2>
6cd42b55:	8b b5 2c eb ff ff    	mov    -0x14d4(%ebp),%esi
6cd42b5b:	85 f6                	test   %esi,%esi
6cd42b5d:	0f 84 e9 10 00 00    	je     6cd43c4c <__fu20__ruby_current_node+0x2e>
6cd42b63:	8b 85 2c eb ff ff    	mov    -0x14d4(%ebp),%eax
6cd42b69:	33 03                	xor    (%ebx),%eax
6cd42b6b:	85 43 04             	test   %eax,0x4(%ebx)
6cd42b6e:	74 24                	je     6cd42b94 <__fu7__ruby_current_node+0xb2>
6cd42b70:	31 c0                	xor    %eax,%eax
6cd42b72:	8b b5 2c eb ff ff    	mov    -0x14d4(%ebp),%esi
6cd42b78:	eb 0d                	jmp    6cd42b87 <__fu7__ruby_current_node+0xa5>
6cd42b7a:	66 90                	xchg   %ax,%ax
6cd42b7c:	8b 14 c3             	mov    (%ebx,%eax,8),%edx
6cd42b7f:	31 f2                	xor    %esi,%edx
6cd42b81:	85 54 c3 04          	test   %edx,0x4(%ebx,%eax,8)
6cd42b85:	74 05                	je     6cd42b8c <__fu7__ruby_current_node+0xaa>
6cd42b87:	40                   	inc    %eax
6cd42b88:	39 c8                	cmp    %ecx,%eax
6cd42b8a:	72 f0                	jb     6cd42b7c <__fu7__ruby_current_node+0x9a>
6cd42b8c:	39 c8                	cmp    %ecx,%eax
6cd42b8e:	0f 84 cb 10 00 00    	je     6cd43c5f <__fu20__ruby_current_node+0x41>
6cd42b94:	8b 83 10 07 00 00    	mov    0x710(%ebx),%eax
6cd42b9a:	85 c0                	test   %eax,%eax
6cd42b9c:	0f 84 7a 01 00 00    	je     6cd42d1c <__fu7__ruby_current_node+0x23a>
6cd42ba2:	8b bd 4c eb ff ff    	mov    -0x14b4(%ebp),%edi
6cd42ba8:	85 ff                	test   %edi,%edi
6cd42baa:	0f 84 09 1d 00 00    	je     6cd448b9 <__fu23__ruby_current_node+0x19a>
6cd42bb0:	8b b5 4c eb ff ff    	mov    -0x14b4(%ebp),%esi
6cd42bb6:	85 f6                	test   %esi,%esi
6cd42bb8:	0f 84 05 01 00 00    	je     6cd42cc3 <__fu7__ruby_current_node+0x1e1>
6cd42bbe:	31 c0                	xor    %eax,%eax
6cd42bc0:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd42bc5:	8b bd 4c eb ff ff    	mov    -0x14b4(%ebp),%edi
6cd42bcb:	f2 ae                	repnz scas %es:(%edi),%al
6cd42bcd:	f7 d1                	not    %ecx
6cd42bcf:	49                   	dec    %ecx
6cd42bd0:	89 8d 5c eb ff ff    	mov    %ecx,-0x14a4(%ebp)
6cd42bd6:	8b b5 4c eb ff ff    	mov    -0x14b4(%ebp),%esi
6cd42bdc:	89 f7                	mov    %esi,%edi
6cd42bde:	01 cf                	add    %ecx,%edi
6cd42be0:	39 fe                	cmp    %edi,%esi
6cd42be2:	73 12                	jae    6cd42bf6 <__fu7__ruby_current_node+0x114>
6cd42be4:	0f b6 06             	movzbl (%esi),%eax
6cd42be7:	89 04 24             	mov    %eax,(%esp)
6cd42bea:	e8 cd d1 00 00       	call   6cd4fdbc <_tolower>
6cd42bef:	88 06                	mov    %al,(%esi)
6cd42bf1:	46                   	inc    %esi
6cd42bf2:	39 f7                	cmp    %esi,%edi
6cd42bf4:	77 ee                	ja     6cd42be4 <__fu7__ruby_current_node+0x102>
6cd42bf6:	8b 8b 10 07 00 00    	mov    0x710(%ebx),%ecx
6cd42bfc:	85 c9                	test   %ecx,%ecx
6cd42bfe:	0f 84 bf 00 00 00    	je     6cd42cc3 <__fu7__ruby_current_node+0x1e1>
6cd42c04:	31 d2                	xor    %edx,%edx
6cd42c06:	8b 8d 4c eb ff ff    	mov    -0x14b4(%ebp),%ecx
6cd42c0c:	83 c1 04             	add    $0x4,%ecx
6cd42c0f:	89 8d 58 eb ff ff    	mov    %ecx,-0x14a8(%ebp)
6cd42c15:	89 9d 64 eb ff ff    	mov    %ebx,-0x149c(%ebp)
6cd42c1b:	89 d3                	mov    %edx,%ebx
6cd42c1d:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd42c23:	90                   	nop
6cd42c24:	8b 94 9e 80 05 00 00 	mov    0x580(%esi,%ebx,4),%edx
6cd42c2b:	31 c0                	xor    %eax,%eax
6cd42c2d:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd42c32:	89 d7                	mov    %edx,%edi
6cd42c34:	f2 ae                	repnz scas %es:(%edi),%al
6cd42c36:	f7 d1                	not    %ecx
6cd42c38:	89 d6                	mov    %edx,%esi
6cd42c3a:	8d 7c 0a ff          	lea    -0x1(%edx,%ecx,1),%edi
6cd42c3e:	39 fa                	cmp    %edi,%edx
6cd42c40:	73 21                	jae    6cd42c63 <__fu7__ruby_current_node+0x181>
6cd42c42:	66 90                	xchg   %ax,%ax
6cd42c44:	0f b6 06             	movzbl (%esi),%eax
6cd42c47:	89 04 24             	mov    %eax,(%esp)
6cd42c4a:	e8 6d d1 00 00       	call   6cd4fdbc <_tolower>
6cd42c4f:	88 06                	mov    %al,(%esi)
6cd42c51:	46                   	inc    %esi
6cd42c52:	39 f7                	cmp    %esi,%edi
6cd42c54:	77 ee                	ja     6cd42c44 <__fu7__ruby_current_node+0x162>
6cd42c56:	8b bd 64 eb ff ff    	mov    -0x149c(%ebp),%edi
6cd42c5c:	8b 94 9f 80 05 00 00 	mov    0x580(%edi,%ebx,4),%edx
6cd42c63:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd42c6a:	00 
6cd42c6b:	8b 85 4c eb ff ff    	mov    -0x14b4(%ebp),%eax
6cd42c71:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd42c75:	89 14 24             	mov    %edx,(%esp)
6cd42c78:	e8 17 73 00 00       	call   6cd49f94 <_fnmatch>
6cd42c7d:	85 c0                	test   %eax,%eax
6cd42c7f:	0f 84 16 0a 00 00    	je     6cd4369b <__fu17__ruby_current_node+0x43>
6cd42c85:	83 bd 5c eb ff ff 04 	cmpl   $0x4,-0x14a4(%ebp)
6cd42c8c:	76 18                	jbe    6cd42ca6 <__fu7__ruby_current_node+0x1c4>
6cd42c8e:	bf 21 21 d5 6c       	mov    $0x6cd52121,%edi
6cd42c93:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd42c98:	8b b5 4c eb ff ff    	mov    -0x14b4(%ebp),%esi
6cd42c9e:	f3 a6                	repz cmpsb %es:(%edi),%ds:(%esi)
6cd42ca0:	0f 84 c6 09 00 00    	je     6cd4366c <__fu17__ruby_current_node+0x14>
6cd42ca6:	43                   	inc    %ebx
6cd42ca7:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd42cad:	8b 86 10 07 00 00    	mov    0x710(%esi),%eax
6cd42cb3:	39 d8                	cmp    %ebx,%eax
6cd42cb5:	0f 87 69 ff ff ff    	ja     6cd42c24 <__fu7__ruby_current_node+0x142>
6cd42cbb:	89 da                	mov    %ebx,%edx
6cd42cbd:	89 f3                	mov    %esi,%ebx
6cd42cbf:	39 c2                	cmp    %eax,%edx
6cd42cc1:	75 59                	jne    6cd42d1c <__fu7__ruby_current_node+0x23a>
6cd42cc3:	89 1c 24             	mov    %ebx,(%esp)
6cd42cc6:	e8 c9 61 00 00       	call   6cd48e94 <_free_license>
6cd42ccb:	8b 95 60 eb ff ff    	mov    -0x14a0(%ebp),%edx
6cd42cd1:	85 d2                	test   %edx,%edx
6cd42cd3:	74 0e                	je     6cd42ce3 <__fu7__ruby_current_node+0x201>
6cd42cd5:	8b bd 60 eb ff ff    	mov    -0x14a0(%ebp),%edi
6cd42cdb:	89 3c 24             	mov    %edi,(%esp)
6cd42cde:	e8 d5 82 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42ce3:	8b 85 50 eb ff ff    	mov    -0x14b0(%ebp),%eax
6cd42ce9:	89 04 24             	mov    %eax,(%esp)
6cd42cec:	e8 c7 82 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42cf1:	8b 95 44 eb ff ff    	mov    -0x14bc(%ebp),%edx
6cd42cf7:	89 14 24             	mov    %edx,(%esp)
6cd42cfa:	e8 b9 82 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42cff:	8b 8d 38 eb ff ff    	mov    -0x14c8(%ebp),%ecx
6cd42d05:	89 0c 24             	mov    %ecx,(%esp)
6cd42d08:	e8 ab 82 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42d0d:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
6cd42d14:	e8 7b ec ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd42d19:	8d 76 00             	lea    0x0(%esi),%esi
6cd42d1c:	8b 83 7c 05 00 00    	mov    0x57c(%ebx),%eax
6cd42d22:	85 c0                	test   %eax,%eax
6cd42d24:	0f 85 23 0c 00 00    	jne    6cd4394d <__fu18__ruby_current_node+0x190>
6cd42d2a:	8b bb c8 08 00 00    	mov    0x8c8(%ebx),%edi
6cd42d30:	85 ff                	test   %edi,%edi
6cd42d32:	0f 85 fc 0a 00 00    	jne    6cd43834 <__fu18__ruby_current_node+0x77>
6cd42d38:	8b 8d 28 eb ff ff    	mov    -0x14d8(%ebp),%ecx
6cd42d3e:	85 c9                	test   %ecx,%ecx
6cd42d40:	74 2a                	je     6cd42d6c <__fu7__ruby_current_node+0x28a>
6cd42d42:	8b 95 4c eb ff ff    	mov    -0x14b4(%ebp),%edx
6cd42d48:	85 d2                	test   %edx,%edx
6cd42d4a:	0f 84 50 17 00 00    	je     6cd444a0 <__fu22__ruby_current_node+0x3d>
6cd42d50:	8b 85 2c eb ff ff    	mov    -0x14d4(%ebp),%eax
6cd42d56:	85 c0                	test   %eax,%eax
6cd42d58:	0f 84 5c 0f 00 00    	je     6cd43cba <__fu20__ruby_current_node+0x9c>
6cd42d5e:	8b bd 4c eb ff ff    	mov    -0x14b4(%ebp),%edi
6cd42d64:	85 ff                	test   %edi,%edi
6cd42d66:	0f 84 67 0f 00 00    	je     6cd43cd3 <__fu20__ruby_current_node+0xb5>
6cd42d6c:	8b 93 2c 07 00 00    	mov    0x72c(%ebx),%edx
6cd42d72:	85 d2                	test   %edx,%edx
6cd42d74:	0f 84 1a 08 00 00    	je     6cd43594 <__fu16__ruby_current_node+0x97>
6cd42d7a:	8b 0d a8 50 d5 6c    	mov    0x6cd550a8,%ecx
6cd42d80:	85 c9                	test   %ecx,%ecx
6cd42d82:	0f 85 0c 08 00 00    	jne    6cd43594 <__fu16__ruby_current_node+0x97>
6cd42d88:	8a 02                	mov    (%edx),%al
6cd42d8a:	8d 75 d8             	lea    -0x28(%ebp),%esi
6cd42d8d:	89 9d 64 eb ff ff    	mov    %ebx,-0x149c(%ebp)
6cd42d93:	89 f3                	mov    %esi,%ebx
6cd42d95:	89 d6                	mov    %edx,%esi
6cd42d97:	90                   	nop
6cd42d98:	84 c0                	test   %al,%al
6cd42d9a:	0f 84 f9 16 00 00    	je     6cd44499 <__fu22__ruby_current_node+0x36>
6cd42da0:	3c 2c                	cmp    $0x2c,%al
6cd42da2:	0f 84 79 07 00 00    	je     6cd43521 <__fu16__ruby_current_node+0x24>
6cd42da8:	3c 3b                	cmp    $0x3b,%al
6cd42daa:	0f 84 71 07 00 00    	je     6cd43521 <__fu16__ruby_current_node+0x24>
6cd42db0:	89 f7                	mov    %esi,%edi
6cd42db2:	eb 10                	jmp    6cd42dc4 <__fu7__ruby_current_node+0x2e2>
6cd42db4:	3c 2c                	cmp    $0x2c,%al
6cd42db6:	0f 84 68 07 00 00    	je     6cd43524 <__fu16__ruby_current_node+0x27>
6cd42dbc:	3c 3b                	cmp    $0x3b,%al
6cd42dbe:	0f 84 60 07 00 00    	je     6cd43524 <__fu16__ruby_current_node+0x27>
6cd42dc4:	47                   	inc    %edi
6cd42dc5:	8a 07                	mov    (%edi),%al
6cd42dc7:	84 c0                	test   %al,%al
6cd42dc9:	75 e9                	jne    6cd42db4 <__fu7__ruby_current_node+0x2d2>
6cd42dcb:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd42dcf:	89 34 24             	mov    %esi,(%esp)
6cd42dd2:	e8 41 62 00 00       	call   6cd49018 <_get_ntp_time>
6cd42dd7:	85 c0                	test   %eax,%eax
6cd42dd9:	0f 85 00 14 00 00    	jne    6cd441df <__fu21__ruby_current_node+0x302>
6cd42ddf:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd42de3:	89 34 24             	mov    %esi,(%esp)
6cd42de6:	e8 05 61 00 00       	call   6cd48ef0 <_get_utc_time>
6cd42deb:	85 c0                	test   %eax,%eax
6cd42ded:	0f 85 ec 13 00 00    	jne    6cd441df <__fu21__ruby_current_node+0x302>
6cd42df3:	8a 07                	mov    (%edi),%al
6cd42df5:	84 c0                	test   %al,%al
6cd42df7:	0f 84 30 07 00 00    	je     6cd4352d <__fu16__ruby_current_node+0x30>
6cd42dfd:	89 fe                	mov    %edi,%esi
6cd42dff:	eb 97                	jmp    6cd42d98 <__fu7__ruby_current_node+0x2b6>
6cd42e01:	31 c0                	xor    %eax,%eax
6cd42e03:	e9 6c ed ff ff       	jmp    6cd41b74 <_rgloader_load+0x84>
6cd42e08:	89 1c 24             	mov    %ebx,(%esp)
6cd42e0b:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd42e11:	e8 aa 81 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd42e16:	89 85 50 eb ff ff    	mov    %eax,-0x14b0(%ebp)
6cd42e1c:	85 c0                	test   %eax,%eax
6cd42e1e:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd42e24:	0f 84 60 f9 ff ff    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd42e2a:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
6cd42e31:	00 
6cd42e32:	8d 75 d8             	lea    -0x28(%ebp),%esi
6cd42e35:	89 74 24 0c          	mov    %esi,0xc(%esp)
6cd42e39:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd42e3d:	83 ea 0f             	sub    $0xf,%edx
6cd42e40:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd42e44:	8b 85 64 eb ff ff    	mov    -0x149c(%ebp),%eax
6cd42e4a:	83 c0 0c             	add    $0xc,%eax
6cd42e4d:	89 04 24             	mov    %eax,(%esp)
6cd42e50:	e8 1f 59 00 00       	call   6cd48774 <_lz_decompress>
6cd42e55:	85 c0                	test   %eax,%eax
6cd42e57:	75 09                	jne    6cd42e62 <__fu7__ruby_current_node+0x380>
6cd42e59:	3b 5d d8             	cmp    -0x28(%ebp),%ebx
6cd42e5c:	0f 84 b7 f2 ff ff    	je     6cd42119 <__fu34__rb_cObject+0x15d>
6cd42e62:	8b 95 50 eb ff ff    	mov    -0x14b0(%ebp),%edx
6cd42e68:	89 14 24             	mov    %edx,(%esp)
6cd42e6b:	89 85 14 eb ff ff    	mov    %eax,-0x14ec(%ebp)
6cd42e71:	e8 42 81 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42e76:	8b 8d 44 eb ff ff    	mov    -0x14bc(%ebp),%ecx
6cd42e7c:	89 0c 24             	mov    %ecx,(%esp)
6cd42e7f:	e8 34 81 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42e84:	8b b5 38 eb ff ff    	mov    -0x14c8(%ebp),%esi
6cd42e8a:	89 34 24             	mov    %esi,(%esp)
6cd42e8d:	e8 26 81 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42e92:	8b 85 14 eb ff ff    	mov    -0x14ec(%ebp),%eax
6cd42e98:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd42e9c:	c7 04 24 12 00 00 00 	movl   $0x12,(%esp)
6cd42ea3:	e8 ec ea ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd42ea8:	e9 6c f2 ff ff       	jmp    6cd42119 <__fu34__rb_cObject+0x15d>
6cd42ead:	fe c8                	dec    %al
6cd42eaf:	0f 85 6b f3 ff ff    	jne    6cd42220 <__fu3__ruby_current_node+0x75>
6cd42eb5:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd42ebb:	89 34 24             	mov    %esi,(%esp)
6cd42ebe:	e8 c5 2b 00 00       	call   6cd45a88 <__decode_str_noalloc>
6cd42ec3:	89 85 5c eb ff ff    	mov    %eax,-0x14a4(%ebp)
6cd42ec9:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd42ecf:	85 d2                	test   %edx,%edx
6cd42ed1:	0f 84 8d f2 ff ff    	je     6cd42164 <__fu34__rb_cObject+0x1a8>
6cd42ed7:	e9 52 f3 ff ff       	jmp    6cd4222e <__fu3__ruby_current_node+0x83>
6cd42edc:	b8 08 00 00 00       	mov    $0x8,%eax
6cd42ee1:	29 d0                	sub    %edx,%eax
6cd42ee3:	e9 1b fa ff ff       	jmp    6cd42903 <__fu35__rb_cObject+0x232>
6cd42ee8:	89 85 5c eb ff ff    	mov    %eax,-0x14a4(%ebp)
6cd42eee:	e9 c5 f9 ff ff       	jmp    6cd428b8 <__fu35__rb_cObject+0x1e7>
6cd42ef3:	89 1c 24             	mov    %ebx,(%esp)
6cd42ef6:	e8 99 5f 00 00       	call   6cd48e94 <_free_license>
6cd42efb:	8b 8d 50 eb ff ff    	mov    -0x14b0(%ebp),%ecx
6cd42f01:	89 0c 24             	mov    %ecx,(%esp)
6cd42f04:	e8 af 80 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42f09:	8b b5 38 eb ff ff    	mov    -0x14c8(%ebp),%esi
6cd42f0f:	89 34 24             	mov    %esi,(%esp)
6cd42f12:	e8 a1 80 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42f17:	8b bd 44 eb ff ff    	mov    -0x14bc(%ebp),%edi
6cd42f1d:	89 3c 24             	mov    %edi,(%esp)
6cd42f20:	e8 93 80 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42f25:	c7 04 24 06 00 00 00 	movl   $0x6,(%esp)
6cd42f2c:	e8 63 ea ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd42f31:	e9 c7 f8 ff ff       	jmp    6cd427fd <__fu35__rb_cObject+0x12c>
6cd42f36:	66 90                	xchg   %ax,%ax
6cd42f38:	8b b5 30 eb ff ff    	mov    -0x14d0(%ebp),%esi
6cd42f3e:	2b b5 54 eb ff ff    	sub    -0x14ac(%ebp),%esi
6cd42f44:	c7 05 84 5c d5 6c 00 	movl   $0x0,0x6cd55c84
6cd42f4b:	00 00 00 
6cd42f4e:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
6cd42f55:	00 
6cd42f56:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd42f5a:	8b 95 34 eb ff ff    	mov    -0x14cc(%ebp),%edx
6cd42f60:	89 14 24             	mov    %edx,(%esp)
6cd42f63:	e8 e4 21 00 00       	call   6cd4514c <_mstream_open_ex>
6cd42f68:	89 c7                	mov    %eax,%edi
6cd42f6a:	85 c0                	test   %eax,%eax
6cd42f6c:	0f 84 79 14 00 00    	je     6cd443eb <__fu21__ruby_current_node+0x50e>
6cd42f72:	89 9d 64 eb ff ff    	mov    %ebx,-0x149c(%ebp)
6cd42f78:	89 3c 24             	mov    %edi,(%esp)
6cd42f7b:	e8 94 28 00 00       	call   6cd45814 <__decode_long>
6cd42f80:	89 c3                	mov    %eax,%ebx
6cd42f82:	85 c0                	test   %eax,%eax
6cd42f84:	0f 84 b6 00 00 00    	je     6cd43040 <__fu8__ruby_current_node+0x33>
6cd42f8a:	83 bd 40 eb ff ff 02 	cmpl   $0x2,-0x14c0(%ebp)
6cd42f91:	0f 8f 51 05 00 00    	jg     6cd434e8 <__fu15__ruby_current_node+0xd6>
6cd42f97:	a1 84 5c d5 6c       	mov    0x6cd55c84,%eax
6cd42f9c:	83 f8 05             	cmp    $0x5,%eax
6cd42f9f:	0f 86 17 05 00 00    	jbe    6cd434bc <__fu15__ruby_current_node+0xaa>
6cd42fa5:	c7 05 e0 50 d5 6c 04 	movl   $0x4,0x6cd550e0
6cd42fac:	00 00 00 
6cd42faf:	8b 9d 38 eb ff ff    	mov    -0x14c8(%ebp),%ebx
6cd42fb5:	89 1c 24             	mov    %ebx,(%esp)
6cd42fb8:	e8 fb 7f 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42fbd:	8b 85 64 eb ff ff    	mov    -0x149c(%ebp),%eax
6cd42fc3:	89 04 24             	mov    %eax,(%esp)
6cd42fc6:	e8 c9 5e 00 00       	call   6cd48e94 <_free_license>
6cd42fcb:	8b 8d 60 eb ff ff    	mov    -0x14a0(%ebp),%ecx
6cd42fd1:	85 c9                	test   %ecx,%ecx
6cd42fd3:	74 0e                	je     6cd42fe3 <__fu7__ruby_current_node+0x501>
6cd42fd5:	8b 95 60 eb ff ff    	mov    -0x14a0(%ebp),%edx
6cd42fdb:	89 14 24             	mov    %edx,(%esp)
6cd42fde:	e8 d5 7f 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42fe3:	8b 8d 50 eb ff ff    	mov    -0x14b0(%ebp),%ecx
6cd42fe9:	89 0c 24             	mov    %ecx,(%esp)
6cd42fec:	e8 c7 7f 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42ff1:	8b 9d 44 eb ff ff    	mov    -0x14bc(%ebp),%ebx
6cd42ff7:	89 1c 24             	mov    %ebx,(%esp)
6cd42ffa:	e8 b9 7f 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd42fff:	83 3d e0 50 d5 6c 04 	cmpl   $0x4,0x6cd550e0
6cd43006:	0f 84 f0 04 00 00    	je     6cd434fc <__fu15__ruby_current_node+0xea>
6cd4300c:	a1                   	.byte 0xa1

6cd4300d <__fu8__ruby_current_node>:
6cd4300d:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd43011:	85 c0                	test   %eax,%eax
6cd43013:	0f 84 74 07 00 00    	je     6cd4378d <__fu17__ruby_current_node+0x135>
6cd43019:	8b 40 04             	mov    0x4(%eax),%eax
6cd4301c:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd43020:	c7 04 24 0b 00 00 00 	movl   $0xb,(%esp)
6cd43027:	e8 68 e9 ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd4302c:	89 3c 24             	mov    %edi,(%esp)
6cd4302f:	e8 e0 27 00 00       	call   6cd45814 <__decode_long>
6cd43034:	89 c3                	mov    %eax,%ebx
6cd43036:	85 c0                	test   %eax,%eax
6cd43038:	0f 85 4c ff ff ff    	jne    6cd42f8a <__fu7__ruby_current_node+0x4a8>
6cd4303e:	66 90                	xchg   %ax,%ax
6cd43040:	8b 9d 64 eb ff ff    	mov    -0x149c(%ebp),%ebx
6cd43046:	89 3c 24             	mov    %edi,(%esp)
6cd43049:	e8 62 21 00 00       	call   6cd451b0 <_mstream_close>
6cd4304e:	8b 85 38 eb ff ff    	mov    -0x14c8(%ebp),%eax
6cd43054:	89 04 24             	mov    %eax,(%esp)
6cd43057:	e8 5c 7f 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4305c:	89 1c 24             	mov    %ebx,(%esp)
6cd4305f:	e8 30 5e 00 00       	call   6cd48e94 <_free_license>
6cd43064:	8b 8d 60 eb ff ff    	mov    -0x14a0(%ebp),%ecx
6cd4306a:	85 c9                	test   %ecx,%ecx
6cd4306c:	74 0e                	je     6cd4307c <__fu8__ruby_current_node+0x6f>
6cd4306e:	8b bd 60 eb ff ff    	mov    -0x14a0(%ebp),%edi
6cd43074:	89 3c 24             	mov    %edi,(%esp)
6cd43077:	e8 3c 7f 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4307c:	8b 85 50 eb ff ff    	mov    -0x14b0(%ebp),%eax
6cd43082:	89 04 24             	mov    %eax,(%esp)
6cd43085:	e8 2e 7f 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4308a:	8b 95 44 eb ff ff    	mov    -0x14bc(%ebp),%edx
6cd43090:	89 14 24             	mov    %edx,(%esp)
6cd43093:	e8 20 7f 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43098:	c7                   	.byte 0xc7
6cd43099:	44                   	inc    %esp
6cd4309a:	24 04                	and    $0x4,%al

6cd4309c <__fu52__ruby_version>:
6cd4309c:	58                   	pop    %eax
6cd4309d:	74 d5                	je     6cd43074 <__fu8__ruby_current_node+0x67>
6cd4309f:	6c                   	insb   (%dx),%es:(%edi)
6cd430a0:	c7 04 24 07 00 00 00 	movl   $0x7,(%esp)
6cd430a7:	e8 e8 e8 ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd430ac:	8b bb 1c 07 00 00    	mov    0x71c(%ebx),%edi
6cd430b2:	85 ff                	test   %edi,%edi
6cd430b4:	74 3f                	je     6cd430f5 <__fu52__ruby_version+0x59>
6cd430b6:	31 c0                	xor    %eax,%eax
6cd430b8:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd430bd:	f2 ae                	repnz scas %es:(%edi),%al
6cd430bf:	f7 d1                	not    %ecx
6cd430c1:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd430c5:	8b 8d 38 eb ff ff    	mov    -0x14c8(%ebp),%ecx
6cd430cb:	89 0c 24             	mov    %ecx,(%esp)
6cd430ce:	e8 3d 7f 00 00       	call   6cd4b010 <_ruby_xrealloc>
6cd430d3:	89 85 38 eb ff ff    	mov    %eax,-0x14c8(%ebp)
6cd430d9:	85 c0                	test   %eax,%eax
6cd430db:	0f 84 a9 f6 ff ff    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd430e1:	89 c7                	mov    %eax,%edi
6cd430e3:	8b 83 1c 07 00 00    	mov    0x71c(%ebx),%eax
6cd430e9:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd430ed:	89 3c 24             	mov    %edi,(%esp)
6cd430f0:	e8 b7 cc 00 00       	call   6cd4fdac <_strcpy>
6cd430f5:	31 c0                	xor    %eax,%eax
6cd430f7:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd430fc:	8b bd 38 eb ff ff    	mov    -0x14c8(%ebp),%edi
6cd43102:	f2 ae                	repnz scas %es:(%edi),%al
6cd43104:	f7 d1                	not    %ecx
6cd43106:	49                   	dec    %ecx
6cd43107:	89 4c 24 08          	mov    %ecx,0x8(%esp)
6cd4310b:	8b 85 38 eb ff ff    	mov    -0x14c8(%ebp),%eax
6cd43111:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd43115:	8d 95 74 eb ff ff    	lea    -0x148c(%ebp),%edx
6cd4311b:	89 14 24             	mov    %edx,(%esp)
6cd4311e:	e8 01 40 00 00       	call   6cd47124 <_bf_init>
6cd43123:	89 74 24 08          	mov    %esi,0x8(%esp)
6cd43127:	8b 8d 34 eb ff ff    	mov    -0x14cc(%ebp),%ecx
6cd4312d:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd43131:	8d bd 74 eb ff ff    	lea    -0x148c(%ebp),%edi
6cd43137:	89 3c 24             	mov    %edi,(%esp)
6cd4313a:	e8 5d 4b 00 00       	call   6cd47c9c <_bf_decrypt_buffer>
6cd4313f:	8b 85 38 eb ff ff    	mov    -0x14c8(%ebp),%eax
6cd43145:	89 04 24             	mov    %eax,(%esp)
6cd43148:	e8 6b 7e 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4314d:	8b 95 34 eb ff ff    	mov    -0x14cc(%ebp),%edx
6cd43153:	8b 3a                	mov    (%edx),%edi
6cd43155:	8b 42 04             	mov    0x4(%edx),%eax
6cd43158:	39 c6                	cmp    %eax,%esi
6cd4315a:	76 02                	jbe    6cd4315e <__fu52__ruby_version+0xc2>
6cd4315c:	89 c6                	mov    %eax,%esi
6cd4315e:	8b 8d 34 eb ff ff    	mov    -0x14cc(%ebp),%ecx
6cd43164:	c7 01 00 00 00 00    	movl   $0x0,(%ecx)
6cd4316a:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4316e:	89 0c 24             	mov    %ecx,(%esp)
6cd43171:	e8 de 4e 00 00       	call   6cd48054 <__crc32>
6cd43176:	39 c7                	cmp    %eax,%edi
6cd43178:	74 5c                	je     6cd431d6 <__fu9__ruby_current_node+0x1f>
6cd4317a:	89 1c 24             	mov    %ebx,(%esp)
6cd4317d:	e8 12 5d 00 00       	call   6cd48e94 <_free_license>
6cd43182:	8b 85 60 eb ff ff    	mov    -0x14a0(%ebp),%eax
6cd43188:	85 c0                	test   %eax,%eax
6cd4318a:	74 0e                	je     6cd4319a <__fu52__ruby_version+0xfe>
6cd4318c:	8b bd 60 eb ff ff    	mov    -0x14a0(%ebp),%edi
6cd43192:	89 3c 24             	mov    %edi,(%esp)
6cd43195:	e8 1e 7e 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4319a:	8b 85 50 eb ff ff    	mov    -0x14b0(%ebp),%eax
6cd431a0:	89 04 24             	mov    %eax,(%esp)
6cd431a3:	e8 10 7e 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd431a8:	8b 95 44 eb ff ff    	mov    -0x14bc(%ebp),%edx
6cd431ae:	89 14 24             	mov    %edx,(%esp)
6cd431b1:	e8 02 7e 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd431b6:	a1                   	.byte 0xa1

6cd431b7 <__fu9__ruby_current_node>:
6cd431b7:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd431bb:	85 c0                	test   %eax,%eax
6cd431bd:	0f 84 21 12 00 00    	je     6cd443e4 <__fu21__ruby_current_node+0x507>
6cd431c3:	8b 40 04             	mov    0x4(%eax),%eax
6cd431c6:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd431ca:	c7 04 24 0c 00 00 00 	movl   $0xc,(%esp)
6cd431d1:	e8 be e7 ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd431d6:	89 1c 24             	mov    %ebx,(%esp)
6cd431d9:	e8 b6 5c 00 00       	call   6cd48e94 <_free_license>
6cd431de:	8b bd 60 eb ff ff    	mov    -0x14a0(%ebp),%edi
6cd431e4:	85 ff                	test   %edi,%edi
6cd431e6:	74 0e                	je     6cd431f6 <__fu9__ruby_current_node+0x3f>
6cd431e8:	8b 8d 60 eb ff ff    	mov    -0x14a0(%ebp),%ecx
6cd431ee:	89 0c 24             	mov    %ecx,(%esp)
6cd431f1:	e8 c2 7d 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd431f6:	8b 9d 50 eb ff ff    	mov    -0x14b0(%ebp),%ebx
6cd431fc:	89 1c 24             	mov    %ebx,(%esp)
6cd431ff:	e8 b4 7d 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43204:	8b bd 34 eb ff ff    	mov    -0x14cc(%ebp),%edi
6cd4320a:	8b 5f 08             	mov    0x8(%edi),%ebx
6cd4320d:	85 db                	test   %ebx,%ebx
6cd4320f:	0f 85 e7 04 00 00    	jne    6cd436fc <__fu17__ruby_current_node+0xa4>
6cd43215:	8d 5e f1             	lea    -0xf(%esi),%ebx
6cd43218:	89 1c 24             	mov    %ebx,(%esp)
6cd4321b:	e8 a0 7d 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd43220:	89 85 64 eb ff ff    	mov    %eax,-0x149c(%ebp)
6cd43226:	85 c0                	test   %eax,%eax
6cd43228:	0f 84 5c f5 ff ff    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd4322e:	89 c7                	mov    %eax,%edi
6cd43230:	8b b5 34 eb ff ff    	mov    -0x14cc(%ebp),%esi
6cd43236:	83 c6 0c             	add    $0xc,%esi
6cd43239:	89 d9                	mov    %ebx,%ecx
6cd4323b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd4323d:	8b b5 44 eb ff ff    	mov    -0x14bc(%ebp),%esi
6cd43243:	89 34 24             	mov    %esi,(%esp)
6cd43246:	e8 6d 7d 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4324b:	c7 44 24 08 02 00 00 	movl   $0x2,0x8(%esp)
6cd43252:	00 
6cd43253:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd43257:	8b bd 64 eb ff ff    	mov    -0x149c(%ebp),%edi
6cd4325d:	89 3c 24             	mov    %edi,(%esp)
6cd43260:	e8 e7 1e 00 00       	call   6cd4514c <_mstream_open_ex>
6cd43265:	89 c3                	mov    %eax,%ebx
6cd43267:	85 c0                	test   %eax,%eax
6cd43269:	0f 84 61 05 00 00    	je     6cd437d0 <__fu18__ruby_current_node+0x13>
6cd4326f:	c7 05 e0 50 d5 6c 00 	movl   $0x0,0x6cd550e0
6cd43276:	00 00 00 
6cd43279:	89 04 24             	mov    %eax,(%esp)
6cd4327c:	e8 93 25 00 00       	call   6cd45814 <__decode_long>
6cd43281:	89 43 04             	mov    %eax,0x4(%ebx)
6cd43284:	e8 9f 7d 00 00       	call   6cd4b028 <_rb_newobj>
6cd43289:	89 c2                	mov    %eax,%edx
6cd4328b:	c7 00 3e 00 00 00    	movl   $0x3e,(%eax)
6cd43291:	c7 40 04 00 00 00 00 	movl   $0x0,0x4(%eax)
6cd43298:	83                   	.byte 0x83
6cd43299:	3d                   	.byte 0x3d

6cd4329a <__fu53__ruby_safe_level>:
6cd4329a:	40                   	inc    %eax
6cd4329b:	74 d5                	je     6cd43272 <__fu9__ruby_current_node+0xbb>
6cd4329d:	6c                   	insb   (%dx),%es:(%edi)
6cd4329e:	02 7e 08             	add    0x8(%esi),%bh
6cd432a1:	a8 03                	test   $0x3,%al
6cd432a3:	0f 84 cb 0c 00 00    	je     6cd43f74 <__fu21__ruby_current_node+0x97>
6cd432a9:	89 1c 24             	mov    %ebx,(%esp)
6cd432ac:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd432b2:	e8 5d 25 00 00       	call   6cd45814 <__decode_long>
6cd432b7:	89 c6                	mov    %eax,%esi
6cd432b9:	85 c0                	test   %eax,%eax
6cd432bb:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd432c1:	0f 85 5f 0b 00 00    	jne    6cd43e26 <__fu20__ruby_current_node+0x208>
6cd432c7:	c7 42 08 00 00 00 00 	movl   $0x0,0x8(%edx)
6cd432ce:	c7 42 0c 00 00 00 00 	movl   $0x0,0xc(%edx)
6cd432d5:	c7 42 10 05 00 00 00 	movl   $0x5,0x10(%edx)
6cd432dc:	89 55 e4             	mov    %edx,-0x1c(%ebp)
6cd432df:	8d 45 e4             	lea    -0x1c(%ebp),%eax
6cd432e2:	89 04 24             	mov    %eax,(%esp)
6cd432e5:	e8 46 7d 00 00       	call   6cd4b030 <_rb_gc_register_address>
6cd432ea:	8b                   	.byte 0x8b
6cd432eb:	35                   	.byte 0x35

6cd432ec <__fu10__ruby_current_node>:
6cd432ec:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd432f0:	8d 55 c0             	lea    -0x40(%ebp),%edx
6cd432f3:	b9 14 00 00 00       	mov    $0x14,%ecx
6cd432f8:	31 c0                	xor    %eax,%eax
6cd432fa:	89 d7                	mov    %edx,%edi
6cd432fc:	f3 aa                	rep stos %al,%es:(%edi)
6cd432fe:	c7 45 c0 ff ff ff ff 	movl   $0xffffffff,-0x40(%ebp)
6cd43305:	89                   	.byte 0x89
6cd43306:	15                   	.byte 0x15

6cd43307 <__fu11__ruby_current_node>:
6cd43307:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd4330b:	e8 28 7d 00 00       	call   6cd4b038 <_ruby_set_current_source>
6cd43310:	a1                   	.byte 0xa1

6cd43311 <__fu55__ruby_sourceline>:
6cd43311:	4c                   	dec    %esp
6cd43312:	74 d5                	je     6cd432e9 <__fu53__ruby_safe_level+0x4f>
6cd43314:	6c                   	insb   (%dx),%es:(%edi)
6cd43315:	a3 e4 50 d5 6c       	mov    %eax,0x6cd550e4
6cd4331a:	89                   	.byte 0x89
6cd4331b:	35                   	.byte 0x35

6cd4331c <__fu12__ruby_current_node>:
6cd4331c:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd43320:	e8 13 7d 00 00       	call   6cd4b038 <_ruby_set_current_source>
6cd43325:	89 1c 24             	mov    %ebx,(%esp)
6cd43328:	e8 c7 35 00 00       	call   6cd468f4 <__decode_node>
6cd4332d:	89 85 60 eb ff ff    	mov    %eax,-0x14a0(%ebp)
6cd43333:	89 1c 24             	mov    %ebx,(%esp)
6cd43336:	e8 75 1e 00 00       	call   6cd451b0 <_mstream_close>
6cd4333b:	8b 8d 64 eb ff ff    	mov    -0x149c(%ebp),%ecx
6cd43341:	89 0c 24             	mov    %ecx,(%esp)
6cd43344:	e8 6f 7c 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43349:	8b 35 e0 50 d5 6c    	mov    0x6cd550e0,%esi
6cd4334f:	85 f6                	test   %esi,%esi
6cd43351:	0f 85 93 03 00 00    	jne    6cd436ea <__fu17__ruby_current_node+0x92>
6cd43357:	8b 9d 60 eb ff ff    	mov    -0x14a0(%ebp),%ebx
6cd4335d:	85 db                	test   %ebx,%ebx
6cd4335f:	0f 84 85 03 00 00    	je     6cd436ea <__fu17__ruby_current_node+0x92>
6cd43365:	8b                   	.byte 0x8b
6cd43366:	0d                   	.byte 0xd

6cd43367 <__fu56__ruby_eval_tree>:
6cd43367:	34 74                	xor    $0x74,%al
6cd43369:	d5 6c                	aad    $0x6c
6cd4336b:	8b                   	.byte 0x8b
6cd4336c:	1d                   	.byte 0x1d

6cd4336d <__fu13__ruby_current_node>:
6cd4336d:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd43371:	8b                   	.byte 0x8b
6cd43372:	35                   	.byte 0x35

6cd43373 <__fu59__ruby_scope>:
6cd43373:	44                   	inc    %esp
6cd43374:	74 d5                	je     6cd4334b <__fu12__ruby_current_node+0x2f>
6cd43376:	6c                   	insb   (%dx),%es:(%edi)
6cd43377:	89 b5 64 eb ff ff    	mov    %esi,-0x149c(%ebp)
6cd4337d:	a1                   	.byte 0xa1

6cd4337e <__fu62__ruby_frame>:
6cd4337e:	3c 74                	cmp    $0x74,%al
6cd43380:	d5 6c                	aad    $0x6c
6cd43382:	8b 70 08             	mov    0x8(%eax),%esi
6cd43385:	8b                   	.byte 0x8b
6cd43386:	3d                   	.byte 0x3d

6cd43387 <__fu64__ruby_top_self>:
6cd43387:	54                   	push   %esp
6cd43388:	74 d5                	je     6cd4335f <__fu12__ruby_current_node+0x43>
6cd4338a:	6c                   	insb   (%dx),%es:(%edi)
6cd4338b:	8b 95 60 eb ff ff    	mov    -0x14a0(%ebp),%edx
6cd43391:	89                   	.byte 0x89
6cd43392:	15                   	.byte 0x15

6cd43393 <__fu57__ruby_eval_tree>:
6cd43393:	34 74                	xor    $0x74,%al
6cd43395:	d5 6c                	aad    $0x6c
6cd43397:	c7                   	.byte 0xc7
6cd43398:	05                   	.byte 0x5

6cd43399 <__fu14__ruby_current_node>:
6cd43399:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd4339d:	00 00                	add    %al,(%eax)
6cd4339f:	00 00                	add    %al,(%eax)
6cd433a1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
6cd433a4:	89                   	.byte 0x89
6cd433a5:	15                   	.byte 0x15

6cd433a6 <__fu60__ruby_scope>:
6cd433a6:	44                   	inc    %esp
6cd433a7:	74 d5                	je     6cd4337e <__fu62__ruby_frame>
6cd433a9:	6c                   	insb   (%dx),%es:(%edi)
6cd433aa:	c7                   	.byte 0xc7
6cd433ab:	05                   	.byte 0x5

6cd433ac <__fu67__ruby_dyna_vars>:
6cd433ac:	2c 74                	sub    $0x74,%al
6cd433ae:	d5 6c                	aad    $0x6c
6cd433b0:	00 00                	add    %al,(%eax)
6cd433b2:	00 00                	add    %al,(%eax)
6cd433b4:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
6cd433bb:	c7 40 1c 00 00 00 00 	movl   $0x0,0x1c(%eax)
6cd433c2:	8b 45 08             	mov    0x8(%ebp),%eax
6cd433c5:	a3                   	.byte 0xa3

6cd433c6 <__fu65__ruby_top_self>:
6cd433c6:	54                   	push   %esp
6cd433c7:	74 d5                	je     6cd4339e <__fu14__ruby_current_node+0x5>
6cd433c9:	6c                   	insb   (%dx),%es:(%edi)
6cd433ca:	89 8d 10 eb ff ff    	mov    %ecx,-0x14f0(%ebp)
6cd433d0:	e8 6b 7c 00 00       	call   6cd4b040 <_ruby_exec>
6cd433d5:	89                   	.byte 0x89
6cd433d6:	3d                   	.byte 0x3d

6cd433d7 <__fu66__ruby_top_self>:
6cd433d7:	54                   	push   %esp
6cd433d8:	74 d5                	je     6cd433af <__fu67__ruby_dyna_vars+0x3>
6cd433da:	6c                   	insb   (%dx),%es:(%edi)
6cd433db:	8b                   	.byte 0x8b
6cd433dc:	3d                   	.byte 0x3d

6cd433dd <__fu63__ruby_frame>:
6cd433dd:	3c 74                	cmp    $0x74,%al
6cd433df:	d5 6c                	aad    $0x6c
6cd433e1:	89 5f 1c             	mov    %ebx,0x1c(%edi)
6cd433e4:	89 77 08             	mov    %esi,0x8(%edi)
6cd433e7:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd433ed:	89                   	.byte 0x89
6cd433ee:	35                   	.byte 0x35

6cd433ef <__fu61__ruby_scope>:
6cd433ef:	44                   	inc    %esp
6cd433f0:	74 d5                	je     6cd433c7 <__fu65__ruby_top_self+0x1>
6cd433f2:	6c                   	insb   (%dx),%es:(%edi)
6cd433f3:	8d 55 e4             	lea    -0x1c(%ebp),%edx
6cd433f6:	89 14 24             	mov    %edx,(%esp)
6cd433f9:	89 85 14 eb ff ff    	mov    %eax,-0x14ec(%ebp)
6cd433ff:	e8 44 7c 00 00       	call   6cd4b048 <_rb_gc_unregister_address>
6cd43404:	8b 8d 10 eb ff ff    	mov    -0x14f0(%ebp),%ecx
6cd4340a:	89                   	.byte 0x89
6cd4340b:	0d                   	.byte 0xd

6cd4340c <__fu58__ruby_eval_tree>:
6cd4340c:	34 74                	xor    $0x74,%al
6cd4340e:	d5 6c                	aad    $0x6c
6cd43410:	89                   	.byte 0x89
6cd43411:	1d                   	.byte 0x1d

6cd43412 <__fu15__ruby_current_node>:
6cd43412:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd43416:	8b 85 14 eb ff ff    	mov    -0x14ec(%ebp),%eax
6cd4341c:	85 c0                	test   %eax,%eax
6cd4341e:	0f 85 d4 15 00 00    	jne    6cd449f8 <__fu23__ruby_current_node+0x2d9>
6cd43424:	a1 b8 50 d5 6c       	mov    0x6cd550b8,%eax
6cd43429:	85 c0                	test   %eax,%eax
6cd4342b:	74 62                	je     6cd4348f <__fu15__ruby_current_node+0x7d>
6cd4342d:	48                   	dec    %eax
6cd4342e:	a3 b8 50 d5 6c       	mov    %eax,0x6cd550b8
6cd43433:	85 c0                	test   %eax,%eax
6cd43435:	74 58                	je     6cd4348f <__fu15__ruby_current_node+0x7d>
6cd43437:	31 db                	xor    %ebx,%ebx
6cd43439:	8d 76 00             	lea    0x0(%esi),%esi
6cd4343c:	8b 04 9d 4c 50 d5 6c 	mov    0x6cd5504c(,%ebx,4),%eax
6cd43443:	85 c0                	test   %eax,%eax
6cd43445:	74 13                	je     6cd4345a <__fu15__ruby_current_node+0x48>
6cd43447:	89 04 24             	mov    %eax,(%esp)
6cd4344a:	e8 69 7b 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4344f:	c7 04 9d 4c 50 d5 6c 	movl   $0x0,0x6cd5504c(,%ebx,4)
6cd43456:	00 00 00 00 
6cd4345a:	43                   	inc    %ebx
6cd4345b:	83 fb 16             	cmp    $0x16,%ebx
6cd4345e:	75 dc                	jne    6cd4343c <__fu15__ruby_current_node+0x2a>
6cd43460:	a1 ac 50 d5 6c       	mov    0x6cd550ac,%eax
6cd43465:	85 c0                	test   %eax,%eax
6cd43467:	0f 84 b6 0d 00 00    	je     6cd44223 <__fu21__ruby_current_node+0x346>
6cd4346d:	89 04 24             	mov    %eax,(%esp)
6cd43470:	e8 43 7b 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43475:	c7 05 ac 50 d5 6c 00 	movl   $0x0,0x6cd550ac
6cd4347c:	00 00 00 
6cd4347f:	b8 02 00 00 00       	mov    $0x2,%eax
6cd43484:	81 c4 0c 15 00 00    	add    $0x150c,%esp
6cd4348a:	5b                   	pop    %ebx
6cd4348b:	5e                   	pop    %esi
6cd4348c:	5f                   	pop    %edi
6cd4348d:	c9                   	leave
6cd4348e:	c3                   	ret
6cd4348f:	c7 05 40 50 d5 6c 00 	movl   $0x0,0x6cd55040
6cd43496:	00 00 00 
6cd43499:	c7 05 48 50 d5 6c 00 	movl   $0x0,0x6cd55048
6cd434a0:	00 00 00 
6cd434a3:	c7 05 a4 50 d5 6c 00 	movl   $0x0,0x6cd550a4
6cd434aa:	00 00 00 
6cd434ad:	c7 05 a8 50 d5 6c 00 	movl   $0x0,0x6cd550a8
6cd434b4:	00 00 00 
6cd434b7:	e9 7b ff ff ff       	jmp    6cd43437 <__fu15__ruby_current_node+0x25>
6cd434bc:	89 3c 24             	mov    %edi,(%esp)
6cd434bf:	e8 50 23 00 00       	call   6cd45814 <__decode_long>
6cd434c4:	89 c6                	mov    %eax,%esi
6cd434c6:	83 fb 12             	cmp    $0x12,%ebx
6cd434c9:	0f 84 fb 09 00 00    	je     6cd43eca <__fu20__ruby_current_node+0x2ac>
6cd434cf:	01 47 08             	add    %eax,0x8(%edi)
6cd434d2:	8b 1d e0 50 d5 6c    	mov    0x6cd550e0,%ebx
6cd434d8:	85 db                	test   %ebx,%ebx
6cd434da:	0f 84 98 fa ff ff    	je     6cd42f78 <__fu7__ruby_current_node+0x496>
6cd434e0:	e9 ca fa ff ff       	jmp    6cd42faf <__fu7__ruby_current_node+0x4cd>
6cd434e5:	8d 76 00             	lea    0x0(%esi),%esi
6cd434e8:	89 3c 24             	mov    %edi,(%esp)
6cd434eb:	e8 24 23 00 00       	call   6cd45814 <__decode_long>
6cd434f0:	a3 84 5c d5 6c       	mov    %eax,0x6cd55c84
6cd434f5:	e9 a2 fa ff ff       	jmp    6cd42f9c <__fu7__ruby_current_node+0x4ba>
6cd434fa:	66 90                	xchg   %ax,%ax
6cd434fc:	a1                   	.byte 0xa1

6cd434fd <__fu16__ruby_current_node>:
6cd434fd:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd43501:	85 c0                	test   %eax,%eax
6cd43503:	0f 84 81 0a 00 00    	je     6cd43f8a <__fu21__ruby_current_node+0xad>
6cd43509:	8b 40 04             	mov    0x4(%eax),%eax
6cd4350c:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd43510:	c7 04 24 13 00 00 00 	movl   $0x13,(%esp)
6cd43517:	e8 78 e4 ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd4351c:	e9 57 fa ff ff       	jmp    6cd42f78 <__fu7__ruby_current_node+0x496>
6cd43521:	89 f7                	mov    %esi,%edi
6cd43523:	90                   	nop
6cd43524:	c6 07 00             	movb   $0x0,(%edi)
6cd43527:	47                   	inc    %edi
6cd43528:	e9 9e f8 ff ff       	jmp    6cd42dcb <__fu7__ruby_current_node+0x2e9>
6cd4352d:	8b 9d 64 eb ff ff    	mov    -0x149c(%ebp),%ebx
6cd43533:	8b 15 a8 50 d5 6c    	mov    0x6cd550a8,%edx
6cd43539:	85 d2                	test   %edx,%edx
6cd4353b:	75 57                	jne    6cd43594 <__fu16__ruby_current_node+0x97>
6cd4353d:	89 1c 24             	mov    %ebx,(%esp)
6cd43540:	e8 4f 59 00 00       	call   6cd48e94 <_free_license>
6cd43545:	8b 85 60 eb ff ff    	mov    -0x14a0(%ebp),%eax
6cd4354b:	85 c0                	test   %eax,%eax
6cd4354d:	74 0e                	je     6cd4355d <__fu16__ruby_current_node+0x60>
6cd4354f:	8b 85 60 eb ff ff    	mov    -0x14a0(%ebp),%eax
6cd43555:	89 04 24             	mov    %eax,(%esp)
6cd43558:	e8 5b 7a 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4355d:	8b 95 50 eb ff ff    	mov    -0x14b0(%ebp),%edx
6cd43563:	89 14 24             	mov    %edx,(%esp)
6cd43566:	e8 4d 7a 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4356b:	8b 8d 44 eb ff ff    	mov    -0x14bc(%ebp),%ecx
6cd43571:	89 0c 24             	mov    %ecx,(%esp)
6cd43574:	e8 3f 7a 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43579:	8b b5 38 eb ff ff    	mov    -0x14c8(%ebp),%esi
6cd4357f:	89 34 24             	mov    %esi,(%esp)
6cd43582:	e8 31 7a 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43587:	c7 04 24 14 00 00 00 	movl   $0x14,(%esp)
6cd4358e:	e8 01 e4 ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd43593:	90                   	nop
6cd43594:	8b b3 14 07 00 00    	mov    0x714(%ebx),%esi
6cd4359a:	85 f6                	test   %esi,%esi
6cd4359c:	0f 85 e6 04 00 00    	jne    6cd43a88 <__fu18__ruby_current_node+0x2cb>
6cd435a2:	8b b3 28 07 00 00    	mov    0x728(%ebx),%esi
6cd435a8:	85 f6                	test   %esi,%esi
6cd435aa:	0f 84 88 f9 ff ff    	je     6cd42f38 <__fu7__ruby_current_node+0x456>
6cd435b0:	31 f6                	xor    %esi,%esi
6cd435b2:	e9 87 00 00 00       	jmp    6cd4363e <__fu16__ruby_current_node+0x141>
6cd435b7:	90                   	nop
6cd435b8:	8b 40 04             	mov    0x4(%eax),%eax
6cd435bb:	89 04 24             	mov    %eax,(%esp)
6cd435be:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd435c4:	89 8d 10 eb ff ff    	mov    %ecx,-0x14f0(%ebp)
6cd435ca:	e8 c1 79 00 00       	call   6cd4af90 <_rb_str_new2>
6cd435cf:	89 85 64 eb ff ff    	mov    %eax,-0x149c(%ebp)
6cd435d5:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd435d9:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd435de:	89 04 24             	mov    %eax,(%esp)
6cd435e1:	e8 b2 79 00 00       	call   6cd4af98 <_rb_hash_aref>
6cd435e6:	89 c7                	mov    %eax,%edi
6cd435e8:	8b 8d 10 eb ff ff    	mov    -0x14f0(%ebp),%ecx
6cd435ee:	89 0c 24             	mov    %ecx,(%esp)
6cd435f1:	e8 9a 79 00 00       	call   6cd4af90 <_rb_str_new2>
6cd435f6:	89 85 4c eb ff ff    	mov    %eax,-0x14b4(%ebp)
6cd435fc:	83 ff 04             	cmp    $0x4,%edi
6cd435ff:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd43605:	0f 84 a5 00 00 00    	je     6cd436b0 <__fu17__ruby_current_node+0x58>
6cd4360b:	85 d2                	test   %edx,%edx
6cd4360d:	0f 84 cd 00 00 00    	je     6cd436e0 <__fu17__ruby_current_node+0x88>
6cd43613:	89 14 24             	mov    %edx,(%esp)
6cd43616:	e8 75 79 00 00       	call   6cd4af90 <_rb_str_new2>
6cd4361b:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4361f:	8b 85 4c eb ff ff    	mov    -0x14b4(%ebp),%eax
6cd43625:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd43629:	89 3c 24             	mov    %edi,(%esp)
6cd4362c:	e8 d7 79 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd43631:	46                   	inc    %esi
6cd43632:	39 b3 28 07 00 00    	cmp    %esi,0x728(%ebx)
6cd43638:	0f 86 fa f8 ff ff    	jbe    6cd42f38 <__fu7__ruby_current_node+0x456>
6cd4363e:	8d 04 b5 00 00 00 00 	lea    0x0(,%esi,4),%eax
6cd43645:	8b 93 24 07 00 00    	mov    0x724(%ebx),%edx
6cd4364b:	8b 14 02             	mov    (%edx,%eax,1),%edx
6cd4364e:	8b 8b 20 07 00 00    	mov    0x720(%ebx),%ecx
6cd43654:	8b 0c 01             	mov    (%ecx,%eax,1),%ecx
6cd43657:	a1                   	.byte 0xa1

6cd43658 <__fu17__ruby_current_node>:
6cd43658:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd4365c:	85 c0                	test   %eax,%eax
6cd4365e:	0f 85 54 ff ff ff    	jne    6cd435b8 <__fu16__ruby_current_node+0xbb>
6cd43664:	31 c0                	xor    %eax,%eax
6cd43666:	e9 50 ff ff ff       	jmp    6cd435bb <__fu16__ruby_current_node+0xbe>
6cd4366b:	90                   	nop
6cd4366c:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd43673:	00 
6cd43674:	8b 95 58 eb ff ff    	mov    -0x14a8(%ebp),%edx
6cd4367a:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4367e:	8b 8d 64 eb ff ff    	mov    -0x149c(%ebp),%ecx
6cd43684:	8b 84 99 80 05 00 00 	mov    0x580(%ecx,%ebx,4),%eax
6cd4368b:	89 04 24             	mov    %eax,(%esp)
6cd4368e:	e8 01 69 00 00       	call   6cd49f94 <_fnmatch>
6cd43693:	85 c0                	test   %eax,%eax
6cd43695:	0f 85 0b f6 ff ff    	jne    6cd42ca6 <__fu7__ruby_current_node+0x1c4>
6cd4369b:	89 da                	mov    %ebx,%edx
6cd4369d:	8b 9d 64 eb ff ff    	mov    -0x149c(%ebp),%ebx
6cd436a3:	8b 83 10 07 00 00    	mov    0x710(%ebx),%eax
6cd436a9:	e9 11 f6 ff ff       	jmp    6cd42cbf <__fu7__ruby_current_node+0x1dd>
6cd436ae:	66 90                	xchg   %ax,%ax
6cd436b0:	e8 9b 79 00 00       	call   6cd4b050 <_rb_hash_new>
6cd436b5:	89 c7                	mov    %eax,%edi
6cd436b7:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd436bb:	8b 8d 64 eb ff ff    	mov    -0x149c(%ebp),%ecx
6cd436c1:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd436c5:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd436ca:	89 04 24             	mov    %eax,(%esp)
6cd436cd:	e8 36 79 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd436d2:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd436d8:	85 d2                	test   %edx,%edx
6cd436da:	0f 85 33 ff ff ff    	jne    6cd43613 <__fu16__ruby_current_node+0x116>
6cd436e0:	ba cf 20 d5 6c       	mov    $0x6cd520cf,%edx
6cd436e5:	e9 29 ff ff ff       	jmp    6cd43613 <__fu16__ruby_current_node+0x116>
6cd436ea:	e8 e9 36 00 00       	call   6cd46dd8 <_decode_check>
6cd436ef:	31 c0                	xor    %eax,%eax
6cd436f1:	81 c4 0c 15 00 00    	add    $0x150c,%esp
6cd436f7:	5b                   	pop    %ebx
6cd436f8:	5e                   	pop    %esi
6cd436f9:	5f                   	pop    %edi
6cd436fa:	c9                   	leave
6cd436fb:	c3                   	ret
6cd436fc:	89 1c 24             	mov    %ebx,(%esp)
6cd436ff:	e8 bc 78 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd43704:	89 85 64 eb ff ff    	mov    %eax,-0x149c(%ebp)
6cd4370a:	85 c0                	test   %eax,%eax
6cd4370c:	0f 84 78 f0 ff ff    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd43712:	c7 44 24 10 00 00 00 	movl   $0x0,0x10(%esp)
6cd43719:	00 
6cd4371a:	8d 45 d8             	lea    -0x28(%ebp),%eax
6cd4371d:	89 44 24 0c          	mov    %eax,0xc(%esp)
6cd43721:	8b 85 64 eb ff ff    	mov    -0x149c(%ebp),%eax
6cd43727:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4372b:	83 ee 0f             	sub    $0xf,%esi
6cd4372e:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd43732:	8b 85 34 eb ff ff    	mov    -0x14cc(%ebp),%eax
6cd43738:	83 c0 0c             	add    $0xc,%eax
6cd4373b:	89 04 24             	mov    %eax,(%esp)
6cd4373e:	e8 31 50 00 00       	call   6cd48774 <_lz_decompress>
6cd43743:	85 c0                	test   %eax,%eax
6cd43745:	75 09                	jne    6cd43750 <__fu17__ruby_current_node+0xf8>
6cd43747:	3b 5d d8             	cmp    -0x28(%ebp),%ebx
6cd4374a:	0f 84 ed fa ff ff    	je     6cd4323d <__fu9__ruby_current_node+0x86>
6cd43750:	8b 95 64 eb ff ff    	mov    -0x149c(%ebp),%edx
6cd43756:	89 14 24             	mov    %edx,(%esp)
6cd43759:	89 85 14 eb ff ff    	mov    %eax,-0x14ec(%ebp)
6cd4375f:	e8 54 78 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43764:	8b 8d 44 eb ff ff    	mov    -0x14bc(%ebp),%ecx
6cd4376a:	89 0c 24             	mov    %ecx,(%esp)
6cd4376d:	e8 46 78 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43772:	8b 85 14 eb ff ff    	mov    -0x14ec(%ebp),%eax
6cd43778:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4377c:	c7 04 24 12 00 00 00 	movl   $0x12,(%esp)
6cd43783:	e8 0c e2 ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd43788:	e9 b0 fa ff ff       	jmp    6cd4323d <__fu9__ruby_current_node+0x86>
6cd4378d:	31 c0                	xor    %eax,%eax
6cd4378f:	e9 88 f8 ff ff       	jmp    6cd4301c <__fu8__ruby_current_node+0xf>
6cd43794:	31 c0                	xor    %eax,%eax
6cd43796:	e9 35 e5 ff ff       	jmp    6cd41cd0 <__fu2__ruby_current_node+0xf>
6cd4379b:	31 c0                	xor    %eax,%eax
6cd4379d:	e9 dc ea ff ff       	jmp    6cd4227e <__fu4__ruby_current_node+0xf>
6cd437a2:	8b 8d 44 eb ff ff    	mov    -0x14bc(%ebp),%ecx
6cd437a8:	89 0c 24             	mov    %ecx,(%esp)
6cd437ab:	e8 08 78 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd437b0:	c7 04 24 13 00 00 00 	movl   $0x13,(%esp)
6cd437b7:	e8 d8 e1 ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd437bc:	a1                   	.byte 0xa1

6cd437bd <__fu18__ruby_current_node>:
6cd437bd:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd437c1:	85 c0                	test   %eax,%eax
6cd437c3:	0f 85 71 e4 ff ff    	jne    6cd41c3a <__fu1__ruby_current_node+0xc>
6cd437c9:	31 c0                	xor    %eax,%eax
6cd437cb:	e9 6d e4 ff ff       	jmp    6cd41c3d <__fu1__ruby_current_node+0xf>
6cd437d0:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd437d7:	00 00 00 
6cd437da:	c7 85 60 eb ff ff 00 	movl   $0x0,-0x14a0(%ebp)
6cd437e1:	00 00 00 
6cd437e4:	e9 52 fb ff ff       	jmp    6cd4333b <__fu12__ruby_current_node+0x1f>
6cd437e9:	c7 85 60 eb ff ff 00 	movl   $0x0,-0x14a0(%ebp)
6cd437f0:	00 00 00 
6cd437f3:	e9 c9 f2 ff ff       	jmp    6cd42ac1 <__fu35__rb_cObject+0x3f0>
6cd437f8:	e8 53 78 00 00       	call   6cd4b050 <_rb_hash_new>
6cd437fd:	89 c6                	mov    %eax,%esi
6cd437ff:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd43803:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd43807:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd4380c:	89 04 24             	mov    %eax,(%esp)
6cd4380f:	e8 f4 77 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd43814:	e9 5c e4 ff ff       	jmp    6cd41c75 <__fu1__ruby_current_node+0x47>
6cd43819:	c7 04 24 01 04 00 00 	movl   $0x401,(%esp)
6cd43820:	e8 9b 77 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd43825:	89 c3                	mov    %eax,%ebx
6cd43827:	85 c0                	test   %eax,%eax
6cd43829:	0f 85 c7 eb ff ff    	jne    6cd423f6 <__fu5__ruby_current_node+0xf6>
6cd4382f:	e9 56 ef ff ff       	jmp    6cd4278a <__fu35__rb_cObject+0xb9>
6cd43834:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd4383b:	00 
6cd4383c:	c7 04 24 31 20 d5 6c 	movl   $0x6cd52031,(%esp)
6cd43843:	e8 c8 6c 00 00       	call   6cd4a510 <__gethwinfo>
6cd43848:	89 85 48 eb ff ff    	mov    %eax,-0x14b8(%ebp)
6cd4384e:	85 c0                	test   %eax,%eax
6cd43850:	0f 84 9c 00 00 00    	je     6cd438f2 <__fu18__ruby_current_node+0x135>
6cd43856:	89 c7                	mov    %eax,%edi
6cd43858:	31 c0                	xor    %eax,%eax
6cd4385a:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd4385f:	f2 ae                	repnz scas %es:(%edi),%al
6cd43861:	f7 d1                	not    %ecx
6cd43863:	49                   	dec    %ecx
6cd43864:	89 8d 64 eb ff ff    	mov    %ecx,-0x149c(%ebp)
6cd4386a:	8b 93 c8 08 00 00    	mov    0x8c8(%ebx),%edx
6cd43870:	89 95 58 eb ff ff    	mov    %edx,-0x14a8(%ebp)
6cd43876:	85 d2                	test   %edx,%edx
6cd43878:	0f 84 5a 10 00 00    	je     6cd448d8 <__fu23__ruby_current_node+0x1b9>
6cd4387e:	31 f6                	xor    %esi,%esi
6cd43880:	89 9d 5c eb ff ff    	mov    %ebx,-0x14a4(%ebp)
6cd43886:	89 f3                	mov    %esi,%ebx
6cd43888:	eb 0b                	jmp    6cd43895 <__fu18__ruby_current_node+0xd8>
6cd4388a:	66 90                	xchg   %ax,%ax
6cd4388c:	43                   	inc    %ebx
6cd4388d:	3b 9d 58 eb ff ff    	cmp    -0x14a8(%ebp),%ebx
6cd43893:	73 3b                	jae    6cd438d0 <__fu18__ruby_current_node+0x113>
6cd43895:	8b 8d 5c eb ff ff    	mov    -0x14a4(%ebp),%ecx
6cd4389b:	8b 94 99 38 07 00 00 	mov    0x738(%ecx,%ebx,4),%edx
6cd438a2:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd438a7:	89 d7                	mov    %edx,%edi
6cd438a9:	f2 ae                	repnz scas %es:(%edi),%al
6cd438ab:	f7 d1                	not    %ecx
6cd438ad:	49                   	dec    %ecx
6cd438ae:	39 8d 64 eb ff ff    	cmp    %ecx,-0x149c(%ebp)
6cd438b4:	75 d6                	jne    6cd4388c <__fu18__ruby_current_node+0xcf>
6cd438b6:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd438bc:	39 f6                	cmp    %esi,%esi
6cd438be:	8b b5 48 eb ff ff    	mov    -0x14b8(%ebp),%esi
6cd438c4:	89 d7                	mov    %edx,%edi
6cd438c6:	8b 8d 64 eb ff ff    	mov    -0x149c(%ebp),%ecx
6cd438cc:	f3 a6                	repz cmpsb %es:(%edi),%ds:(%esi)
6cd438ce:	75 bc                	jne    6cd4388c <__fu18__ruby_current_node+0xcf>
6cd438d0:	89 de                	mov    %ebx,%esi
6cd438d2:	8b 9d 5c eb ff ff    	mov    -0x14a4(%ebp),%ebx
6cd438d8:	8b bd 48 eb ff ff    	mov    -0x14b8(%ebp),%edi
6cd438de:	89 3c 24             	mov    %edi,(%esp)
6cd438e1:	e8 d2 76 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd438e6:	39 b3 c8 08 00 00    	cmp    %esi,0x8c8(%ebx)
6cd438ec:	0f 85 46 f4 ff ff    	jne    6cd42d38 <__fu7__ruby_current_node+0x256>
6cd438f2:	89 1c 24             	mov    %ebx,(%esp)
6cd438f5:	e8 9a 55 00 00       	call   6cd48e94 <_free_license>
6cd438fa:	8b b5 60 eb ff ff    	mov    -0x14a0(%ebp),%esi
6cd43900:	85 f6                	test   %esi,%esi
6cd43902:	74 0e                	je     6cd43912 <__fu18__ruby_current_node+0x155>
6cd43904:	8b 85 60 eb ff ff    	mov    -0x14a0(%ebp),%eax
6cd4390a:	89 04 24             	mov    %eax,(%esp)
6cd4390d:	e8 a6 76 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43912:	8b 95 50 eb ff ff    	mov    -0x14b0(%ebp),%edx
6cd43918:	89 14 24             	mov    %edx,(%esp)
6cd4391b:	e8 98 76 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43920:	8b 8d 44 eb ff ff    	mov    -0x14bc(%ebp),%ecx
6cd43926:	89 0c 24             	mov    %ecx,(%esp)
6cd43929:	e8 8a 76 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4392e:	8b b5 38 eb ff ff    	mov    -0x14c8(%ebp),%esi
6cd43934:	89 34 24             	mov    %esi,(%esp)
6cd43937:	e8 7c 76 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4393c:	c7 04 24 04 00 00 00 	movl   $0x4,(%esp)
6cd43943:	e8 4c e0 ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd43948:	e9 eb f3 ff ff       	jmp    6cd42d38 <__fu7__ruby_current_node+0x256>
6cd4394d:	c7 04 24 c0 00 00 00 	movl   $0xc0,(%esp)
6cd43954:	e8 67 76 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd43959:	89 c6                	mov    %eax,%esi
6cd4395b:	85 c0                	test   %eax,%eax
6cd4395d:	0f 84 27 ee ff ff    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd43963:	c7 44 24 04 20 00 00 	movl   $0x20,0x4(%esp)
6cd4396a:	00 
6cd4396b:	89 04 24             	mov    %eax,(%esp)
6cd4396e:	e8 61 65 00 00       	call   6cd49ed4 <_get_mac_addresses>
6cd43973:	89 c7                	mov    %eax,%edi
6cd43975:	8b 83 7c 05 00 00    	mov    0x57c(%ebx),%eax
6cd4397b:	89 85 58 eb ff ff    	mov    %eax,-0x14a8(%ebp)
6cd43981:	85 c0                	test   %eax,%eax
6cd43983:	0f 84 40 0f 00 00    	je     6cd448c9 <__fu23__ruby_current_node+0x1aa>
6cd43989:	89 d9                	mov    %ebx,%ecx
6cd4398b:	c7 85 5c eb ff ff 00 	movl   $0x0,-0x14a4(%ebp)
6cd43992:	00 00 00 
6cd43995:	85 ff                	test   %edi,%edi
6cd43997:	0f 84 fd 01 00 00    	je     6cd43b9a <__fu19__ruby_current_node+0x111>
6cd4399d:	8a 91 24 03 00 00    	mov    0x324(%ecx),%dl
6cd439a3:	31 c0                	xor    %eax,%eax
6cd439a5:	c7 85 64 eb ff ff 00 	movl   $0x0,-0x149c(%ebp)
6cd439ac:	00 00 00 
6cd439af:	89 9d 48 eb ff ff    	mov    %ebx,-0x14b8(%ebp)
6cd439b5:	8d 04 40             	lea    (%eax,%eax,2),%eax
6cd439b8:	8d 04 46             	lea    (%esi,%eax,2),%eax
6cd439bb:	38 10                	cmp    %dl,(%eax)
6cd439bd:	0f 85 bd 01 00 00    	jne    6cd43b80 <__fu19__ruby_current_node+0xf7>
6cd439c3:	8a 99 25 03 00 00    	mov    0x325(%ecx),%bl
6cd439c9:	38 58 01             	cmp    %bl,0x1(%eax)
6cd439cc:	0f 85 ae 01 00 00    	jne    6cd43b80 <__fu19__ruby_current_node+0xf7>
6cd439d2:	8a 99 26 03 00 00    	mov    0x326(%ecx),%bl
6cd439d8:	38 58 02             	cmp    %bl,0x2(%eax)
6cd439db:	0f 85 9f 01 00 00    	jne    6cd43b80 <__fu19__ruby_current_node+0xf7>
6cd439e1:	8a 99 27 03 00 00    	mov    0x327(%ecx),%bl
6cd439e7:	38 58 03             	cmp    %bl,0x3(%eax)
6cd439ea:	0f 85 90 01 00 00    	jne    6cd43b80 <__fu19__ruby_current_node+0xf7>
6cd439f0:	8a 99 28 03 00 00    	mov    0x328(%ecx),%bl
6cd439f6:	38 58 04             	cmp    %bl,0x4(%eax)
6cd439f9:	0f 85 81 01 00 00    	jne    6cd43b80 <__fu19__ruby_current_node+0xf7>
6cd439ff:	8a 99 29 03 00 00    	mov    0x329(%ecx),%bl
6cd43a05:	38 58 05             	cmp    %bl,0x5(%eax)
6cd43a08:	0f 85 72 01 00 00    	jne    6cd43b80 <__fu19__ruby_current_node+0xf7>
6cd43a0e:	8b 9d 48 eb ff ff    	mov    -0x14b8(%ebp),%ebx
6cd43a14:	89 34 24             	mov    %esi,(%esp)
6cd43a17:	e8 9c 75 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43a1c:	8b 95 5c eb ff ff    	mov    -0x14a4(%ebp),%edx
6cd43a22:	39 93 7c 05 00 00    	cmp    %edx,0x57c(%ebx)
6cd43a28:	0f 85 fc f2 ff ff    	jne    6cd42d2a <__fu7__ruby_current_node+0x248>
6cd43a2e:	89 1c 24             	mov    %ebx,(%esp)
6cd43a31:	e8 5e 54 00 00       	call   6cd48e94 <_free_license>
6cd43a36:	83 bd 60 eb ff ff 00 	cmpl   $0x0,-0x14a0(%ebp)
6cd43a3d:	74 0e                	je     6cd43a4d <__fu18__ruby_current_node+0x290>
6cd43a3f:	8b 8d 60 eb ff ff    	mov    -0x14a0(%ebp),%ecx
6cd43a45:	89 0c 24             	mov    %ecx,(%esp)
6cd43a48:	e8 6b 75 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43a4d:	8b b5 50 eb ff ff    	mov    -0x14b0(%ebp),%esi
6cd43a53:	89 34 24             	mov    %esi,(%esp)
6cd43a56:	e8 5d 75 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43a5b:	8b bd 44 eb ff ff    	mov    -0x14bc(%ebp),%edi
6cd43a61:	89 3c 24             	mov    %edi,(%esp)
6cd43a64:	e8 4f 75 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43a69:	8b 85 38 eb ff ff    	mov    -0x14c8(%ebp),%eax
6cd43a6f:	89 04 24             	mov    %eax,(%esp)
6cd43a72:	e8 41 75 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43a77:	c7 04 24 03 00 00 00 	movl   $0x3,(%esp)
6cd43a7e:	e8 11 df ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd43a83:	e9 a2 f2 ff ff       	jmp    6cd42d2a <__fu7__ruby_current_node+0x248>
6cd43a88:	a1                   	.byte 0xa1

6cd43a89 <__fu19__ruby_current_node>:
6cd43a89:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd43a8d:	85 c0                	test   %eax,%eax
6cd43a8f:	0f 84 1d 0e 00 00    	je     6cd448b2 <__fu23__ruby_current_node+0x193>
6cd43a95:	8b 40 04             	mov    0x4(%eax),%eax
6cd43a98:	89 04 24             	mov    %eax,(%esp)
6cd43a9b:	e8 f0 74 00 00       	call   6cd4af90 <_rb_str_new2>
6cd43aa0:	89 85 64 eb ff ff    	mov    %eax,-0x149c(%ebp)
6cd43aa6:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd43aaa:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd43aaf:	89 04 24             	mov    %eax,(%esp)
6cd43ab2:	e8 e1 74 00 00       	call   6cd4af98 <_rb_hash_aref>
6cd43ab7:	89 c7                	mov    %eax,%edi
6cd43ab9:	c7 04 24 2a 21 d5 6c 	movl   $0x6cd5212a,(%esp)
6cd43ac0:	e8 cb 74 00 00       	call   6cd4af90 <_rb_str_new2>
6cd43ac5:	89 85 4c eb ff ff    	mov    %eax,-0x14b4(%ebp)
6cd43acb:	83 ff 04             	cmp    $0x4,%edi
6cd43ace:	0f 84 7a 0b 00 00    	je     6cd4464e <__fu22__ruby_current_node+0x1eb>
6cd43ad4:	89 34 24             	mov    %esi,(%esp)
6cd43ad7:	e8 24 75 00 00       	call   6cd4b000 <_rb_uint2inum>
6cd43adc:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd43ae0:	8b 95 4c eb ff ff    	mov    -0x14b4(%ebp),%edx
6cd43ae6:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd43aea:	89 3c 24             	mov    %edi,(%esp)
6cd43aed:	e8 16 75 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd43af2:	8d 45 e0             	lea    -0x20(%ebp),%eax
6cd43af5:	89 04 24             	mov    %eax,(%esp)
6cd43af8:	e8 c7 c2 00 00       	call   6cd4fdc4 <_time>
6cd43afd:	8b 45 e0             	mov    -0x20(%ebp),%eax
6cd43b00:	03 05 a4 50 d5 6c    	add    0x6cd550a4,%eax
6cd43b06:	89 45 e0             	mov    %eax,-0x20(%ebp)
6cd43b09:	8b 93 18 07 00 00    	mov    0x718(%ebx),%edx
6cd43b0f:	29 c2                	sub    %eax,%edx
6cd43b11:	81 fa 80 51 01 00    	cmp    $0x15180,%edx
6cd43b17:	7f 0c                	jg     6cd43b25 <__fu19__ruby_current_node+0x9c>
6cd43b19:	3b 83 14 07 00 00    	cmp    0x714(%ebx),%eax
6cd43b1f:	0f 8c 7d fa ff ff    	jl     6cd435a2 <__fu16__ruby_current_node+0xa5>
6cd43b25:	89 1c 24             	mov    %ebx,(%esp)
6cd43b28:	e8 67 53 00 00       	call   6cd48e94 <_free_license>
6cd43b2d:	8b bd 60 eb ff ff    	mov    -0x14a0(%ebp),%edi
6cd43b33:	85 ff                	test   %edi,%edi
6cd43b35:	74 0e                	je     6cd43b45 <__fu19__ruby_current_node+0xbc>
6cd43b37:	8b 8d 60 eb ff ff    	mov    -0x14a0(%ebp),%ecx
6cd43b3d:	89 0c 24             	mov    %ecx,(%esp)
6cd43b40:	e8 73 74 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43b45:	8b b5 50 eb ff ff    	mov    -0x14b0(%ebp),%esi
6cd43b4b:	89 34 24             	mov    %esi,(%esp)
6cd43b4e:	e8 65 74 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43b53:	8b bd 44 eb ff ff    	mov    -0x14bc(%ebp),%edi
6cd43b59:	89 3c 24             	mov    %edi,(%esp)
6cd43b5c:	e8 57 74 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43b61:	8b 85 38 eb ff ff    	mov    -0x14c8(%ebp),%eax
6cd43b67:	89 04 24             	mov    %eax,(%esp)
6cd43b6a:	e8 49 74 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43b6f:	c7 04 24 09 00 00 00 	movl   $0x9,(%esp)
6cd43b76:	e8 19 de ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd43b7b:	e9 22 fa ff ff       	jmp    6cd435a2 <__fu16__ruby_current_node+0xa5>
6cd43b80:	ff 85 64 eb ff ff    	incl   -0x149c(%ebp)
6cd43b86:	8b 85 64 eb ff ff    	mov    -0x149c(%ebp),%eax
6cd43b8c:	39 c7                	cmp    %eax,%edi
6cd43b8e:	0f 87 21 fe ff ff    	ja     6cd439b5 <__fu18__ruby_current_node+0x1f8>
6cd43b94:	8b 9d 48 eb ff ff    	mov    -0x14b8(%ebp),%ebx
6cd43b9a:	ff 85 5c eb ff ff    	incl   -0x14a4(%ebp)
6cd43ba0:	83 c1 06             	add    $0x6,%ecx
6cd43ba3:	8b 85 58 eb ff ff    	mov    -0x14a8(%ebp),%eax
6cd43ba9:	39 85 5c eb ff ff    	cmp    %eax,-0x14a4(%ebp)
6cd43baf:	0f 82 e0 fd ff ff    	jb     6cd43995 <__fu18__ruby_current_node+0x1d8>
6cd43bb5:	e9 5a fe ff ff       	jmp    6cd43a14 <__fu18__ruby_current_node+0x257>
6cd43bba:	66 90                	xchg   %ax,%ax
6cd43bbc:	89 da                	mov    %ebx,%edx
6cd43bbe:	8b 9d 18 eb ff ff    	mov    -0x14e8(%ebp),%ebx
6cd43bc4:	8b 8d 48 eb ff ff    	mov    -0x14b8(%ebp),%ecx
6cd43bca:	89 0c 24             	mov    %ecx,(%esp)
6cd43bcd:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd43bd3:	e8 48 74 00 00       	call   6cd4b020 <_rb_w32_close>
6cd43bd8:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd43bde:	89 14 24             	mov    %edx,(%esp)
6cd43be1:	e8 d2 73 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43be6:	be 0a 00 00 00       	mov    $0xa,%esi
6cd43beb:	89 1c 24             	mov    %ebx,(%esp)
6cd43bee:	e8 a1 52 00 00       	call   6cd48e94 <_free_license>
6cd43bf3:	8b 85 50 eb ff ff    	mov    -0x14b0(%ebp),%eax
6cd43bf9:	89 04 24             	mov    %eax,(%esp)
6cd43bfc:	e8 b7 73 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43c01:	8b 95 44 eb ff ff    	mov    -0x14bc(%ebp),%edx
6cd43c07:	89 14 24             	mov    %edx,(%esp)
6cd43c0a:	e8 a9 73 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43c0f:	8b 8d 38 eb ff ff    	mov    -0x14c8(%ebp),%ecx
6cd43c15:	89 0c 24             	mov    %ecx,(%esp)
6cd43c18:	e8 9b 73 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43c1d:	a1                   	.byte 0xa1

6cd43c1e <__fu20__ruby_current_node>:
6cd43c1e:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd43c22:	85 c0                	test   %eax,%eax
6cd43c24:	0f 84 b8 0b 00 00    	je     6cd447e2 <__fu23__ruby_current_node+0xc3>
6cd43c2a:	8b 40 04             	mov    0x4(%eax),%eax
6cd43c2d:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd43c31:	89 34 24             	mov    %esi,(%esp)
6cd43c34:	e8 5b dd ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd43c39:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd43c3f:	85 d2                	test   %edx,%edx
6cd43c41:	0f 84 1d e5 ff ff    	je     6cd42164 <__fu34__rb_cObject+0x1a8>
6cd43c47:	e9 e2 e5 ff ff       	jmp    6cd4222e <__fu3__ruby_current_node+0x83>
6cd43c4c:	e8 73 db ff ff       	call   6cd417c4 <__fu28__rb_cObject+0x1e3>
6cd43c51:	89 85 2c eb ff ff    	mov    %eax,-0x14d4(%ebp)
6cd43c57:	85 c0                	test   %eax,%eax
6cd43c59:	0f 85 b1 0d 00 00    	jne    6cd44a10 <__fu23__ruby_current_node+0x2f1>
6cd43c5f:	89 1c 24             	mov    %ebx,(%esp)
6cd43c62:	e8 2d 52 00 00       	call   6cd48e94 <_free_license>
6cd43c67:	8b 95 60 eb ff ff    	mov    -0x14a0(%ebp),%edx
6cd43c6d:	85 d2                	test   %edx,%edx
6cd43c6f:	74 0e                	je     6cd43c7f <__fu20__ruby_current_node+0x61>
6cd43c71:	8b b5 60 eb ff ff    	mov    -0x14a0(%ebp),%esi
6cd43c77:	89 34 24             	mov    %esi,(%esp)
6cd43c7a:	e8 39 73 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43c7f:	8b bd 50 eb ff ff    	mov    -0x14b0(%ebp),%edi
6cd43c85:	89 3c 24             	mov    %edi,(%esp)
6cd43c88:	e8 2b 73 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43c8d:	8b 85 44 eb ff ff    	mov    -0x14bc(%ebp),%eax
6cd43c93:	89 04 24             	mov    %eax,(%esp)
6cd43c96:	e8 1d 73 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43c9b:	8b 95 38 eb ff ff    	mov    -0x14c8(%ebp),%edx
6cd43ca1:	89 14 24             	mov    %edx,(%esp)
6cd43ca4:	e8 0f 73 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43ca9:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
6cd43cb0:	e8 df dc ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd43cb5:	e9 da ee ff ff       	jmp    6cd42b94 <__fu7__ruby_current_node+0xb2>
6cd43cba:	e8 05 db ff ff       	call   6cd417c4 <__fu28__rb_cObject+0x1e3>
6cd43cbf:	89 85 2c eb ff ff    	mov    %eax,-0x14d4(%ebp)
6cd43cc5:	8b bd 4c eb ff ff    	mov    -0x14b4(%ebp),%edi
6cd43ccb:	85 ff                	test   %edi,%edi
6cd43ccd:	0f 85 99 f0 ff ff    	jne    6cd42d6c <__fu7__ruby_current_node+0x28a>
6cd43cd3:	8b b5 2c eb ff ff    	mov    -0x14d4(%ebp),%esi
6cd43cd9:	85 f6                	test   %esi,%esi
6cd43cdb:	0f 85 8b f0 ff ff    	jne    6cd42d6c <__fu7__ruby_current_node+0x28a>
6cd43ce1:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
6cd43ce8:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%ebp)
6cd43cef:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%ebp)
6cd43cf6:	31 c0                	xor    %eax,%eax
6cd43cf8:	83 c9 ff             	or     $0xffffffff,%ecx
6cd43cfb:	8b bd 28 eb ff ff    	mov    -0x14d8(%ebp),%edi
6cd43d01:	f2 ae                	repnz scas %es:(%edi),%al
6cd43d03:	f7 d1                	not    %ecx
6cd43d05:	89 0c 24             	mov    %ecx,(%esp)
6cd43d08:	e8 b3 72 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd43d0d:	89 85 64 eb ff ff    	mov    %eax,-0x149c(%ebp)
6cd43d13:	85 c0                	test   %eax,%eax
6cd43d15:	0f 84 6f ea ff ff    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd43d1b:	8b bd 28 eb ff ff    	mov    -0x14d8(%ebp),%edi
6cd43d21:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd43d25:	8b 85 64 eb ff ff    	mov    -0x149c(%ebp),%eax
6cd43d2b:	89 04 24             	mov    %eax,(%esp)
6cd43d2e:	e8 79 c0 00 00       	call   6cd4fdac <_strcpy>
6cd43d33:	c7 44 24 04 26 21 d5 	movl   $0x6cd52126,0x4(%esp)
6cd43d3a:	6c 
6cd43d3b:	8b 95 64 eb ff ff    	mov    -0x149c(%ebp),%edx
6cd43d41:	89 14 24             	mov    %edx,(%esp)
6cd43d44:	e8 6b c0 00 00       	call   6cd4fdb4 <_strstr>
6cd43d49:	8b bd 64 eb ff ff    	mov    -0x149c(%ebp),%edi
6cd43d4f:	85 c0                	test   %eax,%eax
6cd43d51:	74 03                	je     6cd43d56 <__fu20__ruby_current_node+0x138>
6cd43d53:	8d 78 03             	lea    0x3(%eax),%edi
6cd43d56:	c7 44 24 04 2f 00 00 	movl   $0x2f,0x4(%esp)
6cd43d5d:	00 
6cd43d5e:	89 3c 24             	mov    %edi,(%esp)
6cd43d61:	e8 3e c0 00 00       	call   6cd4fda4 <_strchr>
6cd43d66:	ba d0 20 d5 6c       	mov    $0x6cd520d0,%edx
6cd43d6b:	85 c0                	test   %eax,%eax
6cd43d6d:	74 11                	je     6cd43d80 <__fu20__ruby_current_node+0x162>
6cd43d6f:	89 c2                	mov    %eax,%edx
6cd43d71:	2b 95 64 eb ff ff    	sub    -0x149c(%ebp),%edx
6cd43d77:	03 95 28 eb ff ff    	add    -0x14d8(%ebp),%edx
6cd43d7d:	c6 00 00             	movb   $0x0,(%eax)
6cd43d80:	8d 45 d4             	lea    -0x2c(%ebp),%eax
6cd43d83:	89 44 24 18          	mov    %eax,0x18(%esp)
6cd43d87:	8d 45 dc             	lea    -0x24(%ebp),%eax
6cd43d8a:	89 44 24 14          	mov    %eax,0x14(%esp)
6cd43d8e:	8d 75 d8             	lea    -0x28(%ebp),%esi
6cd43d91:	89 74 24 10          	mov    %esi,0x10(%esp)
6cd43d95:	c7 44 24 0c 00 04 00 	movl   $0x400,0xc(%esp)
6cd43d9c:	00 
6cd43d9d:	8d 85 bc fb ff ff    	lea    -0x444(%ebp),%eax
6cd43da3:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd43da7:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd43dab:	89 3c 24             	mov    %edi,(%esp)
6cd43dae:	e8 51 6f 00 00       	call   6cd4ad04 <_httpget>
6cd43db3:	8b 55 dc             	mov    -0x24(%ebp),%edx
6cd43db6:	85 d2                	test   %edx,%edx
6cd43db8:	0f 85 80 0b 00 00    	jne    6cd4493e <__fu23__ruby_current_node+0x21f>
6cd43dbe:	8b b5 64 eb ff ff    	mov    -0x149c(%ebp),%esi
6cd43dc4:	89 34 24             	mov    %esi,(%esp)
6cd43dc7:	e8 ec 71 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43dcc:	89 1c 24             	mov    %ebx,(%esp)
6cd43dcf:	e8 c0 50 00 00       	call   6cd48e94 <_free_license>
6cd43dd4:	83 bd 60 eb ff ff 00 	cmpl   $0x0,-0x14a0(%ebp)
6cd43ddb:	74 0e                	je     6cd43deb <__fu20__ruby_current_node+0x1cd>
6cd43ddd:	8b 95 60 eb ff ff    	mov    -0x14a0(%ebp),%edx
6cd43de3:	89 14 24             	mov    %edx,(%esp)
6cd43de6:	e8 cd 71 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43deb:	8b 8d 50 eb ff ff    	mov    -0x14b0(%ebp),%ecx
6cd43df1:	89 0c 24             	mov    %ecx,(%esp)
6cd43df4:	e8 bf 71 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43df9:	8b b5 44 eb ff ff    	mov    -0x14bc(%ebp),%esi
6cd43dff:	89 34 24             	mov    %esi,(%esp)
6cd43e02:	e8 b1 71 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43e07:	8b bd 38 eb ff ff    	mov    -0x14c8(%ebp),%edi
6cd43e0d:	89 3c 24             	mov    %edi,(%esp)
6cd43e10:	e8 a3 71 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd43e15:	c7 04 24 05 00 00 00 	movl   $0x5,(%esp)
6cd43e1c:	e8 73 db ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd43e21:	e9 46 ef ff ff       	jmp    6cd42d6c <__fu7__ruby_current_node+0x28a>
6cd43e26:	8d 40 01             	lea    0x1(%eax),%eax
6cd43e29:	89 85 60 eb ff ff    	mov    %eax,-0x14a0(%ebp)
6cd43e2f:	8d 3c 85 00 00 00 00 	lea    0x0(,%eax,4),%edi
6cd43e36:	89 3c 24             	mov    %edi,(%esp)
6cd43e39:	e8 82 71 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd43e3e:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd43e44:	89 42 08             	mov    %eax,0x8(%edx)
6cd43e47:	89 30                	mov    %esi,(%eax)
6cd43e49:	c7 40 04 5f 00 00 00 	movl   $0x5f,0x4(%eax)
6cd43e50:	c7 40 08 7e 00 00 00 	movl   $0x7e,0x8(%eax)
6cd43e57:	89 3c 24             	mov    %edi,(%esp)
6cd43e5a:	e8 61 71 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd43e5f:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
6cd43e65:	83 c0 04             	add    $0x4,%eax
6cd43e68:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd43e6e:	89 42 0c             	mov    %eax,0xc(%edx)
6cd43e71:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd43e75:	89 04 24             	mov    %eax,(%esp)
6cd43e78:	e8 db 71 00 00       	call   6cd4b058 <_rb_mem_clear>
6cd43e7d:	83 bd 60 eb ff ff 03 	cmpl   $0x3,-0x14a0(%ebp)
6cd43e84:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd43e8a:	0f 86 45 f4 ff ff    	jbe    6cd432d5 <__fu53__ruby_safe_level+0x3b>
6cd43e90:	be 03 00 00 00       	mov    $0x3,%esi
6cd43e95:	89 95 54 eb ff ff    	mov    %edx,-0x14ac(%ebp)
6cd43e9b:	90                   	nop
6cd43e9c:	8d 3c b5 00 00 00 00 	lea    0x0(,%esi,4),%edi
6cd43ea3:	8b 95 54 eb ff ff    	mov    -0x14ac(%ebp),%edx
6cd43ea9:	03 7a 08             	add    0x8(%edx),%edi
6cd43eac:	89 1c 24             	mov    %ebx,(%esp)
6cd43eaf:	e8 54 1c 00 00       	call   6cd45b08 <__decode_id>
6cd43eb4:	89 07                	mov    %eax,(%edi)
6cd43eb6:	46                   	inc    %esi
6cd43eb7:	39 b5 60 eb ff ff    	cmp    %esi,-0x14a0(%ebp)
6cd43ebd:	77 dd                	ja     6cd43e9c <__fu20__ruby_current_node+0x27e>
6cd43ebf:	8b 95 54 eb ff ff    	mov    -0x14ac(%ebp),%edx
6cd43ec5:	e9 0b f4 ff ff       	jmp    6cd432d5 <__fu53__ruby_safe_level+0x3b>
6cd43eca:	8b 9d 64 eb ff ff    	mov    -0x149c(%ebp),%ebx
6cd43ed0:	8b 0d 84 5c d5 6c    	mov    0x6cd55c84,%ecx
6cd43ed6:	89 8d 4c eb ff ff    	mov    %ecx,-0x14b4(%ebp)
6cd43edc:	a1                   	.byte 0xa1

6cd43edd <__fu21__ruby_current_node>:
6cd43edd:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd43ee1:	85 c0                	test   %eax,%eax
6cd43ee3:	0f 84 8c 07 00 00    	je     6cd44675 <__fu22__ruby_current_node+0x212>
6cd43ee9:	8b 40 04             	mov    0x4(%eax),%eax
6cd43eec:	89 04 24             	mov    %eax,(%esp)
6cd43eef:	e8 9c 70 00 00       	call   6cd4af90 <_rb_str_new2>
6cd43ef4:	89 85 54 eb ff ff    	mov    %eax,-0x14ac(%ebp)
6cd43efa:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd43efe:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd43f03:	89 04 24             	mov    %eax,(%esp)
6cd43f06:	e8 8d 70 00 00       	call   6cd4af98 <_rb_hash_aref>
6cd43f0b:	89 85 64 eb ff ff    	mov    %eax,-0x149c(%ebp)
6cd43f11:	c7 04 24 36 21 d5 6c 	movl   $0x6cd52136,(%esp)
6cd43f18:	e8 73 70 00 00       	call   6cd4af90 <_rb_str_new2>
6cd43f1d:	89 85 40 eb ff ff    	mov    %eax,-0x14c0(%ebp)
6cd43f23:	83 bd 64 eb ff ff 04 	cmpl   $0x4,-0x149c(%ebp)
6cd43f2a:	0f 84 57 09 00 00    	je     6cd44887 <__fu23__ruby_current_node+0x168>
6cd43f30:	8b 95 4c eb ff ff    	mov    -0x14b4(%ebp),%edx
6cd43f36:	89 14 24             	mov    %edx,(%esp)
6cd43f39:	e8 c2 70 00 00       	call   6cd4b000 <_rb_uint2inum>
6cd43f3e:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd43f42:	8b 8d 40 eb ff ff    	mov    -0x14c0(%ebp),%ecx
6cd43f48:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd43f4c:	8b 85 64 eb ff ff    	mov    -0x149c(%ebp),%eax
6cd43f52:	89 04 24             	mov    %eax,(%esp)
6cd43f55:	e8 ae 70 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd43f5a:	8b 17                	mov    (%edi),%edx
6cd43f5c:	8b 4f 08             	mov    0x8(%edi),%ecx
6cd43f5f:	01 ca                	add    %ecx,%edx
6cd43f61:	89 95 34 eb ff ff    	mov    %edx,-0x14cc(%ebp)
6cd43f67:	89 3c 24             	mov    %edi,(%esp)
6cd43f6a:	e8 41 12 00 00       	call   6cd451b0 <_mstream_close>
6cd43f6f:	e9 38 f1 ff ff       	jmp    6cd430ac <__fu52__ruby_version+0x10>
6cd43f74:	a9 fb ff ff ff       	test   $0xfffffffb,%eax
6cd43f79:	0f 84 2a f3 ff ff    	je     6cd432a9 <__fu53__ruby_safe_level+0xf>
6cd43f7f:	c7 00 3e 01 00 00    	movl   $0x13e,(%eax)
6cd43f85:	e9 1f f3 ff ff       	jmp    6cd432a9 <__fu53__ruby_safe_level+0xf>
6cd43f8a:	31 c0                	xor    %eax,%eax
6cd43f8c:	e9 7b f5 ff ff       	jmp    6cd4350c <__fu16__ruby_current_node+0xf>
6cd43f91:	c7 04 24 a9 20 d5 6c 	movl   $0x6cd520a9,(%esp)
6cd43f98:	e8 f3 6f 00 00       	call   6cd4af90 <_rb_str_new2>
6cd43f9d:	c7 04 24 9c 20 d5 6c 	movl   $0x6cd5209c,(%esp)
6cd43fa4:	89 85 14 eb ff ff    	mov    %eax,-0x14ec(%ebp)
6cd43faa:	e8 f9 6f 00 00       	call   6cd4afa8 <_rb_intern>
6cd43faf:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd43fb5:	89 54 24 0c          	mov    %edx,0xc(%esp)
6cd43fb9:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd43fc0:	00 
6cd43fc1:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd43fc5:	89 3c 24             	mov    %edi,(%esp)
6cd43fc8:	e8 e3 6f 00 00       	call   6cd4afb0 <_rb_funcall>
6cd43fcd:	89 45 e0             	mov    %eax,-0x20(%ebp)
6cd43fd0:	83 f8 04             	cmp    $0x4,%eax
6cd43fd3:	0f 84 64 df ff ff    	je     6cd41f3d <__fu31__rb_cObject+0x17>
6cd43fd9:	a8 01                	test   $0x1,%al
6cd43fdb:	0f 85 5c df ff ff    	jne    6cd41f3d <__fu31__rb_cObject+0x17>
6cd43fe1:	85 c0                	test   %eax,%eax
6cd43fe3:	0f 84 54 df ff ff    	je     6cd41f3d <__fu31__rb_cObject+0x17>
6cd43fe9:	83 f8 02             	cmp    $0x2,%eax
6cd43fec:	0f 84 4b df ff ff    	je     6cd41f3d <__fu31__rb_cObject+0x17>
6cd43ff2:	83 f8 06             	cmp    $0x6,%eax
6cd43ff5:	0f 84 42 df ff ff    	je     6cd41f3d <__fu31__rb_cObject+0x17>
6cd43ffb:	3c 0e                	cmp    $0xe,%al
6cd43ffd:	0f 84 3a df ff ff    	je     6cd41f3d <__fu31__rb_cObject+0x17>
6cd44003:	8b 00                	mov    (%eax),%eax
6cd44005:	83 e0 3f             	and    $0x3f,%eax
6cd44008:	83 f8 07             	cmp    $0x7,%eax
6cd4400b:	0f 85 2c df ff ff    	jne    6cd41f3d <__fu31__rb_cObject+0x17>
6cd44011:	8d 7d e0             	lea    -0x20(%ebp),%edi
6cd44014:	89 3c 24             	mov    %edi,(%esp)
6cd44017:	e8 cc 6f 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd4401c:	85 c0                	test   %eax,%eax
6cd4401e:	0f 84 19 df ff ff    	je     6cd41f3d <__fu31__rb_cObject+0x17>
6cd44024:	8d 95 c8 fb ff ff    	lea    -0x438(%ebp),%edx
6cd4402a:	89 54 24 14          	mov    %edx,0x14(%esp)
6cd4402e:	8d 8d c4 fb ff ff    	lea    -0x43c(%ebp),%ecx
6cd44034:	89 4c 24 10          	mov    %ecx,0x10(%esp)
6cd44038:	8d bd c0 fb ff ff    	lea    -0x440(%ebp),%edi
6cd4403e:	89 7c 24 0c          	mov    %edi,0xc(%esp)
6cd44042:	8d 95 bc fb ff ff    	lea    -0x444(%ebp),%edx
6cd44048:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4404c:	c7 44 24 04 c0 20 d5 	movl   $0x6cd520c0,0x4(%esp)
6cd44053:	6c 
6cd44054:	89 04 24             	mov    %eax,(%esp)
6cd44057:	e8 40 bd 00 00       	call   6cd4fd9c <_sscanf>
6cd4405c:	83 f8 04             	cmp    $0x4,%eax
6cd4405f:	0f 85 03 df ff ff    	jne    6cd41f68 <__fu32__rb_cObject+0x1a>
6cd44065:	8b 85 c8 fb ff ff    	mov    -0x438(%ebp),%eax
6cd4406b:	25 ff 00 00 00       	and    $0xff,%eax
6cd44070:	89 85 2c eb ff ff    	mov    %eax,-0x14d4(%ebp)
6cd44076:	8b 85 bc fb ff ff    	mov    -0x444(%ebp),%eax
6cd4407c:	c1 e0 18             	shl    $0x18,%eax
6cd4407f:	09 85 2c eb ff ff    	or     %eax,-0x14d4(%ebp)
6cd44085:	8b 85 c0 fb ff ff    	mov    -0x440(%ebp),%eax
6cd4408b:	25 ff 00 00 00       	and    $0xff,%eax
6cd44090:	c1 e0 10             	shl    $0x10,%eax
6cd44093:	09 85 2c eb ff ff    	or     %eax,-0x14d4(%ebp)
6cd44099:	8b 85 c4 fb ff ff    	mov    -0x43c(%ebp),%eax
6cd4409f:	c1 e0 08             	shl    $0x8,%eax
6cd440a2:	25 ff ff 00 00       	and    $0xffff,%eax
6cd440a7:	09 85 2c eb ff ff    	or     %eax,-0x14d4(%ebp)
6cd440ad:	e9 c0 de ff ff       	jmp    6cd41f72 <__fu32__rb_cObject+0x24>
6cd440b2:	c7 04 24 90 20 d5 6c 	movl   $0x6cd52090,(%esp)
6cd440b9:	e8 d2 6e 00 00       	call   6cd4af90 <_rb_str_new2>
6cd440be:	c7 04 24 9c 20 d5 6c 	movl   $0x6cd5209c,(%esp)
6cd440c5:	89 85 14 eb ff ff    	mov    %eax,-0x14ec(%ebp)
6cd440cb:	e8 d8 6e 00 00       	call   6cd4afa8 <_rb_intern>
6cd440d0:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd440d6:	89 54 24 0c          	mov    %edx,0xc(%esp)
6cd440da:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd440e1:	00 
6cd440e2:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd440e6:	89 3c 24             	mov    %edi,(%esp)
6cd440e9:	e8 c2 6e 00 00       	call   6cd4afb0 <_rb_funcall>
6cd440ee:	89 45 e0             	mov    %eax,-0x20(%ebp)
6cd440f1:	83 f8 04             	cmp    $0x4,%eax
6cd440f4:	0f 84 b1 de ff ff    	je     6cd41fab <__fu33__rb_cObject+0x17>
6cd440fa:	a8 01                	test   $0x1,%al
6cd440fc:	0f 85 a9 de ff ff    	jne    6cd41fab <__fu33__rb_cObject+0x17>
6cd44102:	85 c0                	test   %eax,%eax
6cd44104:	0f 84 a1 de ff ff    	je     6cd41fab <__fu33__rb_cObject+0x17>
6cd4410a:	83 f8 02             	cmp    $0x2,%eax
6cd4410d:	0f 84 98 de ff ff    	je     6cd41fab <__fu33__rb_cObject+0x17>
6cd44113:	83 f8 06             	cmp    $0x6,%eax
6cd44116:	0f 84 8f de ff ff    	je     6cd41fab <__fu33__rb_cObject+0x17>
6cd4411c:	3c 0e                	cmp    $0xe,%al
6cd4411e:	0f 84 87 de ff ff    	je     6cd41fab <__fu33__rb_cObject+0x17>
6cd44124:	8b 00                	mov    (%eax),%eax
6cd44126:	83 e0 3f             	and    $0x3f,%eax
6cd44129:	83 f8 07             	cmp    $0x7,%eax
6cd4412c:	0f 85 79 de ff ff    	jne    6cd41fab <__fu33__rb_cObject+0x17>
6cd44132:	8d 4d e0             	lea    -0x20(%ebp),%ecx
6cd44135:	89 0c 24             	mov    %ecx,(%esp)
6cd44138:	e8 ab 6e 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd4413d:	89 85 4c eb ff ff    	mov    %eax,-0x14b4(%ebp)
6cd44143:	85 c0                	test   %eax,%eax
6cd44145:	0f 84 60 de ff ff    	je     6cd41fab <__fu33__rb_cObject+0x17>
6cd4414b:	c7 44 24 04 3a 00 00 	movl   $0x3a,0x4(%esp)
6cd44152:	00 
6cd44153:	89 04 24             	mov    %eax,(%esp)
6cd44156:	e8 49 bc 00 00       	call   6cd4fda4 <_strchr>
6cd4415b:	85 c0                	test   %eax,%eax
6cd4415d:	74 03                	je     6cd44162 <__fu21__ruby_current_node+0x285>
6cd4415f:	c6 00 00             	movb   $0x0,(%eax)
6cd44162:	31 c0                	xor    %eax,%eax
6cd44164:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd44169:	8b bd 4c eb ff ff    	mov    -0x14b4(%ebp),%edi
6cd4416f:	f2 ae                	repnz scas %es:(%edi),%al
6cd44171:	f7 d1                	not    %ecx
6cd44173:	8d 74 0e ff          	lea    -0x1(%esi,%ecx,1),%esi
6cd44177:	e9 0e dc ff ff       	jmp    6cd41d8a <__fu2__ruby_current_node+0xc9>
6cd4417c:	e8 cf 6e 00 00       	call   6cd4b050 <_rb_hash_new>
6cd44181:	89 c7                	mov    %eax,%edi
6cd44183:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd44187:	8b 95 64 eb ff ff    	mov    -0x149c(%ebp),%edx
6cd4418d:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd44191:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd44196:	89 04 24             	mov    %eax,(%esp)
6cd44199:	e8 6a 6e 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd4419e:	e9 8a e9 ff ff       	jmp    6cd42b2d <__fu7__ruby_current_node+0x4b>
6cd441a3:	e8 a8 6e 00 00       	call   6cd4b050 <_rb_hash_new>
6cd441a8:	89 c6                	mov    %eax,%esi
6cd441aa:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd441ae:	8b 85 58 eb ff ff    	mov    -0x14a8(%ebp),%eax
6cd441b4:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd441b8:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd441bd:	89 04 24             	mov    %eax,(%esp)
6cd441c0:	e8 43 6e 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd441c5:	e9 e7 e3 ff ff       	jmp    6cd425b1 <__fu6__ruby_current_node+0x4b>
6cd441ca:	31 c0                	xor    %eax,%eax
6cd441cc:	e9 20 e9 ff ff       	jmp    6cd42af1 <__fu7__ruby_current_node+0xf>
6cd441d1:	31 c0                	xor    %eax,%eax
6cd441d3:	e9 e2 df ff ff       	jmp    6cd421ba <__fu3__ruby_current_node+0xf>
6cd441d8:	31 c0                	xor    %eax,%eax
6cd441da:	e9 96 e3 ff ff       	jmp    6cd42575 <__fu6__ruby_current_node+0xf>
6cd441df:	8b 9d 64 eb ff ff    	mov    -0x149c(%ebp),%ebx
6cd441e5:	8b 45 d8             	mov    -0x28(%ebp),%eax
6cd441e8:	a3 a4 50 d5 6c       	mov    %eax,0x6cd550a4
6cd441ed:	c7 05 a8 50 d5 6c 01 	movl   $0x1,0x6cd550a8
6cd441f4:	00 00 00 
6cd441f7:	e9 98 f3 ff ff       	jmp    6cd43594 <__fu16__ruby_current_node+0x97>
6cd441fc:	e8 4f 6e 00 00       	call   6cd4b050 <_rb_hash_new>
6cd44201:	89 c6                	mov    %eax,%esi
6cd44203:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd44207:	8b 95 58 eb ff ff    	mov    -0x14a8(%ebp),%edx
6cd4420d:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd44211:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd44216:	89 04 24             	mov    %eax,(%esp)
6cd44219:	e8 ea 6d 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd4421e:	e9 d5 df ff ff       	jmp    6cd421f8 <__fu3__ruby_current_node+0x4d>
6cd44223:	b8 02 00 00 00       	mov    $0x2,%eax
6cd44228:	81 c4 0c 15 00 00    	add    $0x150c,%esp
6cd4422e:	5b                   	pop    %ebx
6cd4422f:	5e                   	pop    %esi
6cd44230:	5f                   	pop    %edi
6cd44231:	c9                   	leave
6cd44232:	c3                   	ret
6cd44233:	be 0a 00 00 00       	mov    $0xa,%esi
6cd44238:	e9 ae f9 ff ff       	jmp    6cd43beb <__fu19__ruby_current_node+0x162>
6cd4423d:	31 c0                	xor    %eax,%eax
6cd4423f:	e9 cb e0 ff ff       	jmp    6cd4230f <__fu5__ruby_current_node+0xf>
6cd44244:	bf cf 20 d5 6c       	mov    $0x6cd520cf,%edi
6cd44249:	e9 b2 df ff ff       	jmp    6cd42200 <__fu3__ruby_current_node+0x55>
6cd4424e:	c7 04 24 08 21 d5 6c 	movl   $0x6cd52108,(%esp)
6cd44255:	e8 36 6d 00 00       	call   6cd4af90 <_rb_str_new2>
6cd4425a:	89 c7                	mov    %eax,%edi
6cd4425c:	c7 04 24 9c 20 d5 6c 	movl   $0x6cd5209c,(%esp)
6cd44263:	e8 40 6d 00 00       	call   6cd4afa8 <_rb_intern>
6cd44268:	89 7c 24 0c          	mov    %edi,0xc(%esp)
6cd4426c:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd44273:	00 
6cd44274:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd44278:	89 34 24             	mov    %esi,(%esp)
6cd4427b:	e8 30 6d 00 00       	call   6cd4afb0 <_rb_funcall>
6cd44280:	89 45 e0             	mov    %eax,-0x20(%ebp)
6cd44283:	83 f8 04             	cmp    $0x4,%eax
6cd44286:	0f 84 5c e4 ff ff    	je     6cd426e8 <__fu35__rb_cObject+0x17>
6cd4428c:	a8 01                	test   $0x1,%al
6cd4428e:	0f 85 54 e4 ff ff    	jne    6cd426e8 <__fu35__rb_cObject+0x17>
6cd44294:	85 c0                	test   %eax,%eax
6cd44296:	0f 84 4c e4 ff ff    	je     6cd426e8 <__fu35__rb_cObject+0x17>
6cd4429c:	83 f8 02             	cmp    $0x2,%eax
6cd4429f:	0f 84 43 e4 ff ff    	je     6cd426e8 <__fu35__rb_cObject+0x17>
6cd442a5:	83 f8 06             	cmp    $0x6,%eax
6cd442a8:	0f 84 3a e4 ff ff    	je     6cd426e8 <__fu35__rb_cObject+0x17>
6cd442ae:	3c 0e                	cmp    $0xe,%al
6cd442b0:	0f 84 32 e4 ff ff    	je     6cd426e8 <__fu35__rb_cObject+0x17>
6cd442b6:	8b 00                	mov    (%eax),%eax
6cd442b8:	83 e0 3f             	and    $0x3f,%eax
6cd442bb:	83 f8 07             	cmp    $0x7,%eax
6cd442be:	0f 85 24 e4 ff ff    	jne    6cd426e8 <__fu35__rb_cObject+0x17>
6cd442c4:	8d 45 e0             	lea    -0x20(%ebp),%eax
6cd442c7:	89 04 24             	mov    %eax,(%esp)
6cd442ca:	e8 19 6d 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd442cf:	89 c2                	mov    %eax,%edx
6cd442d1:	85 c0                	test   %eax,%eax
6cd442d3:	0f 84 0f e4 ff ff    	je     6cd426e8 <__fu35__rb_cObject+0x17>
6cd442d9:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd442de:	8b bd 5c eb ff ff    	mov    -0x14a4(%ebp),%edi
6cd442e4:	31 c0                	xor    %eax,%eax
6cd442e6:	f2 ae                	repnz scas %es:(%edi),%al
6cd442e8:	8d 81 00 04 00 00    	lea    0x400(%ecx),%eax
6cd442ee:	c6 84 05 bc fb ff ff 	movb   $0x0,-0x444(%ebp,%eax,1)
6cd442f5:	00 
6cd442f6:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd442fa:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd442fe:	8d bd bc fb ff ff    	lea    -0x444(%ebp),%edi
6cd44304:	89 3c 24             	mov    %edi,(%esp)
6cd44307:	e8 c0 ba 00 00       	call   6cd4fdcc <_strncpy>
6cd4430c:	89 c6                	mov    %eax,%esi
6cd4430e:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd44313:	31 c0                	xor    %eax,%eax
6cd44315:	f2 ae                	repnz scas %es:(%edi),%al
6cd44317:	f7 d1                	not    %ecx
6cd44319:	8d 41 ff             	lea    -0x1(%ecx),%eax
6cd4431c:	83 e9 02             	sub    $0x2,%ecx
6cd4431f:	8a 14 0e             	mov    (%esi,%ecx,1),%dl
6cd44322:	80 fa 2f             	cmp    $0x2f,%dl
6cd44325:	74 0b                	je     6cd44332 <__fu21__ruby_current_node+0x455>
6cd44327:	80 fa 5c             	cmp    $0x5c,%dl
6cd4432a:	74 06                	je     6cd44332 <__fu21__ruby_current_node+0x455>
6cd4432c:	c6 04 06 5c          	movb   $0x5c,(%esi,%eax,1)
6cd44330:	89 c1                	mov    %eax,%ecx
6cd44332:	8b 95 5c eb ff ff    	mov    -0x14a4(%ebp),%edx
6cd44338:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4433c:	8d 44 31 01          	lea    0x1(%ecx,%esi,1),%eax
6cd44340:	89 04 24             	mov    %eax,(%esp)
6cd44343:	e8 64 ba 00 00       	call   6cd4fdac <_strcpy>
6cd44348:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
6cd4434f:	00 
6cd44350:	89 34 24             	mov    %esi,(%esp)
6cd44353:	e8 f4 73 00 00       	call   6cd4b74c <_open>
6cd44358:	89 c7                	mov    %eax,%edi
6cd4435a:	83 f8 ff             	cmp    $0xffffffff,%eax
6cd4435d:	0f 85 a9 e3 ff ff    	jne    6cd4270c <__fu35__rb_cObject+0x3b>
6cd44363:	31 c0                	xor    %eax,%eax
6cd44365:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd4436a:	8b bd 5c eb ff ff    	mov    -0x14a4(%ebp),%edi
6cd44370:	f2 ae                	repnz scas %es:(%edi),%al
6cd44372:	f7 d1                	not    %ecx
6cd44374:	89 0c 24             	mov    %ecx,(%esp)
6cd44377:	e8 44 6c 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd4437c:	89 c6                	mov    %eax,%esi
6cd4437e:	85 c0                	test   %eax,%eax
6cd44380:	0f 84 04 e4 ff ff    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd44386:	8b 95 5c eb ff ff    	mov    -0x14a4(%ebp),%edx
6cd4438c:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd44390:	89 04 24             	mov    %eax,(%esp)
6cd44393:	e8 14 ba 00 00       	call   6cd4fdac <_strcpy>
6cd44398:	89 1c 24             	mov    %ebx,(%esp)
6cd4439b:	e8 f4 4a 00 00       	call   6cd48e94 <_free_license>
6cd443a0:	8b 8d 50 eb ff ff    	mov    -0x14b0(%ebp),%ecx
6cd443a6:	89 0c 24             	mov    %ecx,(%esp)
6cd443a9:	e8 0a 6c 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd443ae:	8b bd 44 eb ff ff    	mov    -0x14bc(%ebp),%edi
6cd443b4:	89 3c 24             	mov    %edi,(%esp)
6cd443b7:	e8 fc 6b 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd443bc:	8b 85 38 eb ff ff    	mov    -0x14c8(%ebp),%eax
6cd443c2:	89 04 24             	mov    %eax,(%esp)
6cd443c5:	e8 ee 6b 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd443ca:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd443ce:	c7 04 24 0d 00 00 00 	movl   $0xd,(%esp)
6cd443d5:	e8 ba d5 ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd443da:	bf ff ff ff ff       	mov    $0xffffffff,%edi
6cd443df:	e9 28 e3 ff ff       	jmp    6cd4270c <__fu35__rb_cObject+0x3b>
6cd443e4:	31 c0                	xor    %eax,%eax
6cd443e6:	e9 db ed ff ff       	jmp    6cd431c6 <__fu9__ruby_current_node+0xf>
6cd443eb:	8b 8d 38 eb ff ff    	mov    -0x14c8(%ebp),%ecx
6cd443f1:	89 0c 24             	mov    %ecx,(%esp)
6cd443f4:	e8 bf 6b 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd443f9:	89 1c 24             	mov    %ebx,(%esp)
6cd443fc:	e8 93 4a 00 00       	call   6cd48e94 <_free_license>
6cd44401:	8b 95 60 eb ff ff    	mov    -0x14a0(%ebp),%edx
6cd44407:	85 d2                	test   %edx,%edx
6cd44409:	74 0e                	je     6cd44419 <__fu21__ruby_current_node+0x53c>
6cd4440b:	8b bd 60 eb ff ff    	mov    -0x14a0(%ebp),%edi
6cd44411:	89 3c 24             	mov    %edi,(%esp)
6cd44414:	e8 9f 6b 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd44419:	8b 85 50 eb ff ff    	mov    -0x14b0(%ebp),%eax
6cd4441f:	89 04 24             	mov    %eax,(%esp)
6cd44422:	e8 91 6b 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd44427:	8b 95 44 eb ff ff    	mov    -0x14bc(%ebp),%edx
6cd4442d:	89 14 24             	mov    %edx,(%esp)
6cd44430:	e8 83 6b 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd44435:	c7 04 24 ff 00 00 00 	movl   $0xff,(%esp)
6cd4443c:	e8 53 d5 ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd44441:	e9 66 ec ff ff       	jmp    6cd430ac <__fu52__ruby_version+0x10>
6cd44446:	8b 9d 44 eb ff ff    	mov    -0x14bc(%ebp),%ebx
6cd4444c:	89 1c 24             	mov    %ebx,(%esp)
6cd4444f:	e8 64 6b 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd44454:	8b b5 38 eb ff ff    	mov    -0x14c8(%ebp),%esi
6cd4445a:	89 34 24             	mov    %esi,(%esp)
6cd4445d:	e8 56 6b 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd44462:	a1                   	.byte 0xa1

6cd44463 <__fu22__ruby_current_node>:
6cd44463:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd44467:	85 c0                	test   %eax,%eax
6cd44469:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd4446f:	0f 84 77 04 00 00    	je     6cd448ec <__fu23__ruby_current_node+0x1cd>
6cd44475:	8b 40 04             	mov    0x4(%eax),%eax
6cd44478:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4447c:	c7 04 24 0c 00 00 00 	movl   $0xc,(%esp)
6cd44483:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd44489:	e8 06 d5 ff ff       	call   6cd41994 <__fu30__rb_cObject+0x193>
6cd4448e:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd44494:	e9 47 dc ff ff       	jmp    6cd420e0 <__fu34__rb_cObject+0x124>
6cd44499:	89 f7                	mov    %esi,%edi
6cd4449b:	e9 2b e9 ff ff       	jmp    6cd42dcb <__fu7__ruby_current_node+0x2e9>
6cd444a0:	e8 ff d0 ff ff       	call   6cd415a4 <_rgloader_get_verification_id+0x3c>
6cd444a5:	89 85 4c eb ff ff    	mov    %eax,-0x14b4(%ebp)
6cd444ab:	e9 a0 e8 ff ff       	jmp    6cd42d50 <__fu7__ruby_current_node+0x26e>
6cd444b0:	89 da                	mov    %ebx,%edx
6cd444b2:	8b 9d 18 eb ff ff    	mov    -0x14e8(%ebp),%ebx
6cd444b8:	8b 8d 3c eb ff ff    	mov    -0x14c4(%ebp),%ecx
6cd444be:	8d 44 08 ff          	lea    -0x1(%eax,%ecx,1),%eax
6cd444c2:	89 85 58 eb ff ff    	mov    %eax,-0x14a8(%ebp)
6cd444c8:	8b b5 48 eb ff ff    	mov    -0x14b8(%ebp),%esi
6cd444ce:	89 34 24             	mov    %esi,(%esp)
6cd444d1:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd444d7:	e8 44 6b 00 00       	call   6cd4b020 <_rb_w32_close>
6cd444dc:	8b b5 58 eb ff ff    	mov    -0x14a8(%ebp),%esi
6cd444e2:	85 f6                	test   %esi,%esi
6cd444e4:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd444ea:	0f 84 ee f6 ff ff    	je     6cd43bde <__fu19__ruby_current_node+0x155>
6cd444f0:	80 3a 23             	cmpb   $0x23,(%edx)
6cd444f3:	0f 84 e9 00 00 00    	je     6cd445e2 <__fu22__ruby_current_node+0x17f>
6cd444f9:	89 d6                	mov    %edx,%esi
6cd444fb:	c7 85 3c eb ff ff 00 	movl   $0x0,-0x14c4(%ebp)
6cd44502:	00 00 00 
6cd44505:	8d 7e 02             	lea    0x2(%esi),%edi
6cd44508:	89 bd 48 eb ff ff    	mov    %edi,-0x14b8(%ebp)
6cd4450e:	39 bd 58 eb ff ff    	cmp    %edi,-0x14a8(%ebp)
6cd44514:	0f 86 19 04 00 00    	jbe    6cd44933 <__fu23__ruby_current_node+0x214>
6cd4451a:	80 7e 02 20          	cmpb   $0x20,0x2(%esi)
6cd4451e:	0f 84 85 00 00 00    	je     6cd445a9 <__fu22__ruby_current_node+0x146>
6cd44524:	89 f8                	mov    %edi,%eax
6cd44526:	8b 8d 58 eb ff ff    	mov    -0x14a8(%ebp),%ecx
6cd4452c:	eb 07                	jmp    6cd44535 <__fu22__ruby_current_node+0xd2>
6cd4452e:	66 90                	xchg   %ax,%ax
6cd44530:	80 38 20             	cmpb   $0x20,(%eax)
6cd44533:	74 7a                	je     6cd445af <__fu22__ruby_current_node+0x14c>
6cd44535:	40                   	inc    %eax
6cd44536:	39 c1                	cmp    %eax,%ecx
6cd44538:	77 f6                	ja     6cd44530 <__fu22__ruby_current_node+0xcd>
6cd4453a:	c6 00 00             	movb   $0x0,(%eax)
6cd4453d:	bf fc 20 d5 6c       	mov    $0x6cd520fc,%edi
6cd44542:	b9 0c 00 00 00       	mov    $0xc,%ecx
6cd44547:	8b b5 48 eb ff ff    	mov    -0x14b8(%ebp),%esi
6cd4454d:	f3 a6                	repz cmpsb %es:(%edi),%ds:(%esi)
6cd4454f:	0f 97 85 48 eb ff ff 	seta   -0x14b8(%ebp)
6cd44556:	0f 92 c1             	setb   %cl
6cd44559:	38 8d 48 eb ff ff    	cmp    %cl,-0x14b8(%ebp)
6cd4455f:	0f 85 79 f6 ff ff    	jne    6cd43bde <__fu19__ruby_current_node+0x155>
6cd44565:	8b 8d 58 eb ff ff    	mov    -0x14a8(%ebp),%ecx
6cd4456b:	29 c1                	sub    %eax,%ecx
6cd4456d:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd44571:	89 04 24             	mov    %eax,(%esp)
6cd44574:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd4457a:	e8 01 3b 00 00       	call   6cd48080 <__crc32nl>
6cd4457f:	33 85 3c eb ff ff    	xor    -0x14c4(%ebp),%eax
6cd44585:	39 85 1c eb ff ff    	cmp    %eax,-0x14e4(%ebp)
6cd4458b:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd44591:	0f 84 48 03 00 00    	je     6cd448df <__fu23__ruby_current_node+0x1c0>
6cd44597:	89 14 24             	mov    %edx,(%esp)
6cd4459a:	e8 19 6a 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4459f:	be 11 00 00 00       	mov    $0x11,%esi
6cd445a4:	e9 42 f6 ff ff       	jmp    6cd43beb <__fu19__ruby_current_node+0x162>
6cd445a9:	8b 85 48 eb ff ff    	mov    -0x14b8(%ebp),%eax
6cd445af:	c6 00 00             	movb   $0x0,(%eax)
6cd445b2:	8b 8d 58 eb ff ff    	mov    -0x14a8(%ebp),%ecx
6cd445b8:	40                   	inc    %eax
6cd445b9:	39 c1                	cmp    %eax,%ecx
6cd445bb:	76 80                	jbe    6cd4453d <__fu22__ruby_current_node+0xda>
6cd445bd:	80 38 0a             	cmpb   $0xa,(%eax)
6cd445c0:	75 f6                	jne    6cd445b8 <__fu22__ruby_current_node+0x155>
6cd445c2:	8b b5 58 eb ff ff    	mov    -0x14a8(%ebp),%esi
6cd445c8:	8a 08                	mov    (%eax),%cl
6cd445ca:	80 f9 0a             	cmp    $0xa,%cl
6cd445cd:	74 09                	je     6cd445d8 <__fu22__ruby_current_node+0x175>
6cd445cf:	80 f9 0d             	cmp    $0xd,%cl
6cd445d2:	0f 85 65 ff ff ff    	jne    6cd4453d <__fu22__ruby_current_node+0xda>
6cd445d8:	40                   	inc    %eax
6cd445d9:	39 c6                	cmp    %eax,%esi
6cd445db:	77 eb                	ja     6cd445c8 <__fu22__ruby_current_node+0x165>
6cd445dd:	e9 5b ff ff ff       	jmp    6cd4453d <__fu22__ruby_current_node+0xda>
6cd445e2:	80 7a 01 21          	cmpb   $0x21,0x1(%edx)
6cd445e6:	0f 85 0d ff ff ff    	jne    6cd444f9 <__fu22__ruby_current_node+0x96>
6cd445ec:	3b 95 58 eb ff ff    	cmp    -0x14a8(%ebp),%edx
6cd445f2:	0f 83 f9 03 00 00    	jae    6cd449f1 <__fu23__ruby_current_node+0x2d2>
6cd445f8:	89 d6                	mov    %edx,%esi
6cd445fa:	eb 09                	jmp    6cd44605 <__fu22__ruby_current_node+0x1a2>
6cd445fc:	80 3e 0a             	cmpb   $0xa,(%esi)
6cd445ff:	0f 84 ee 02 00 00    	je     6cd448f3 <__fu23__ruby_current_node+0x1d4>
6cd44605:	46                   	inc    %esi
6cd44606:	39 b5 58 eb ff ff    	cmp    %esi,-0x14a8(%ebp)
6cd4460c:	77 ee                	ja     6cd445fc <__fu22__ruby_current_node+0x199>
6cd4460e:	89 f0                	mov    %esi,%eax
6cd44610:	29 d0                	sub    %edx,%eax
6cd44612:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd44616:	89 14 24             	mov    %edx,(%esp)
6cd44619:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd4461f:	e8 5c 3a 00 00       	call   6cd48080 <__crc32nl>
6cd44624:	89 85 3c eb ff ff    	mov    %eax,-0x14c4(%ebp)
6cd4462a:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd44630:	e9 d0 fe ff ff       	jmp    6cd44505 <__fu22__ruby_current_node+0xa2>
6cd44635:	89 da                	mov    %ebx,%edx
6cd44637:	8b 9d 18 eb ff ff    	mov    -0x14e8(%ebp),%ebx
6cd4463d:	03 85 3c eb ff ff    	add    -0x14c4(%ebp),%eax
6cd44643:	89 85 58 eb ff ff    	mov    %eax,-0x14a8(%ebp)
6cd44649:	e9 7a fe ff ff       	jmp    6cd444c8 <__fu22__ruby_current_node+0x65>
6cd4464e:	e8 fd 69 00 00       	call   6cd4b050 <_rb_hash_new>
6cd44653:	89 c7                	mov    %eax,%edi
6cd44655:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd44659:	8b 85 64 eb ff ff    	mov    -0x149c(%ebp),%eax
6cd4465f:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd44663:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd44668:	89 04 24             	mov    %eax,(%esp)
6cd4466b:	e8 98 69 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd44670:	e9 5f f4 ff ff       	jmp    6cd43ad4 <__fu19__ruby_current_node+0x4b>
6cd44675:	31 c0                	xor    %eax,%eax
6cd44677:	e9 70 f8 ff ff       	jmp    6cd43eec <__fu21__ruby_current_node+0xf>
6cd4467c:	c7 04 24 b5 20 d5 6c 	movl   $0x6cd520b5,(%esp)
6cd44683:	e8 08 69 00 00       	call   6cd4af90 <_rb_str_new2>
6cd44688:	c7 04 24 9c 20 d5 6c 	movl   $0x6cd5209c,(%esp)
6cd4468f:	89 85 14 eb ff ff    	mov    %eax,-0x14ec(%ebp)
6cd44695:	e8 0e 69 00 00       	call   6cd4afa8 <_rb_intern>
6cd4469a:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd446a0:	89 54 24 0c          	mov    %edx,0xc(%esp)
6cd446a4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd446ab:	00 
6cd446ac:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd446b0:	89 3c 24             	mov    %edi,(%esp)
6cd446b3:	e8 f8 68 00 00       	call   6cd4afb0 <_rb_funcall>
6cd446b8:	89 45 e0             	mov    %eax,-0x20(%ebp)
6cd446bb:	83 f8 04             	cmp    $0x4,%eax
6cd446be:	0f 84 a4 d8 ff ff    	je     6cd41f68 <__fu32__rb_cObject+0x1a>
6cd446c4:	a8 01                	test   $0x1,%al
6cd446c6:	0f 85 9c d8 ff ff    	jne    6cd41f68 <__fu32__rb_cObject+0x1a>
6cd446cc:	85 c0                	test   %eax,%eax
6cd446ce:	0f 84 94 d8 ff ff    	je     6cd41f68 <__fu32__rb_cObject+0x1a>
6cd446d4:	83 f8 02             	cmp    $0x2,%eax
6cd446d7:	0f 84 8b d8 ff ff    	je     6cd41f68 <__fu32__rb_cObject+0x1a>
6cd446dd:	83 f8 06             	cmp    $0x6,%eax
6cd446e0:	0f 84 82 d8 ff ff    	je     6cd41f68 <__fu32__rb_cObject+0x1a>
6cd446e6:	3c 0e                	cmp    $0xe,%al
6cd446e8:	0f 84 7a d8 ff ff    	je     6cd41f68 <__fu32__rb_cObject+0x1a>
6cd446ee:	8b 00                	mov    (%eax),%eax
6cd446f0:	83 e0 3f             	and    $0x3f,%eax
6cd446f3:	83 f8 07             	cmp    $0x7,%eax
6cd446f6:	0f 85 6c d8 ff ff    	jne    6cd41f68 <__fu32__rb_cObject+0x1a>
6cd446fc:	8d 45 e0             	lea    -0x20(%ebp),%eax
6cd446ff:	89 04 24             	mov    %eax,(%esp)
6cd44702:	e8 e1 68 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd44707:	c7 85 2c eb ff ff 00 	movl   $0x0,-0x14d4(%ebp)
6cd4470e:	00 00 00 
6cd44711:	85 c0                	test   %eax,%eax
6cd44713:	0f 85 0b f9 ff ff    	jne    6cd44024 <__fu21__ruby_current_node+0x147>
6cd44719:	e9 54 d8 ff ff       	jmp    6cd41f72 <__fu32__rb_cObject+0x24>
6cd4471e:	a1                   	.byte 0xa1

6cd4471f <__fu23__ruby_current_node>:
6cd4471f:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd44723:	31 d2                	xor    %edx,%edx
6cd44725:	85 c0                	test   %eax,%eax
6cd44727:	74 03                	je     6cd4472c <__fu23__ruby_current_node+0xd>
6cd44729:	8b 50 04             	mov    0x4(%eax),%edx
6cd4472c:	89 14 24             	mov    %edx,(%esp)
6cd4472f:	e8 5c 68 00 00       	call   6cd4af90 <_rb_str_new2>
6cd44734:	83 f8 04             	cmp    $0x4,%eax
6cd44737:	0f 84 26 fc ff ff    	je     6cd44363 <__fu21__ruby_current_node+0x486>
6cd4473d:	8b 50 0c             	mov    0xc(%eax),%edx
6cd44740:	83 ce ff             	or     $0xffffffff,%esi
6cd44743:	89 f1                	mov    %esi,%ecx
6cd44745:	8b bd 5c eb ff ff    	mov    -0x14a4(%ebp),%edi
6cd4474b:	31 c0                	xor    %eax,%eax
6cd4474d:	f2 ae                	repnz scas %es:(%edi),%al
6cd4474f:	8d 81 01 04 00 00    	lea    0x401(%ecx),%eax
6cd44755:	c6 84 05 bc fb ff ff 	movb   $0x0,-0x444(%ebp,%eax,1)
6cd4475c:	00 
6cd4475d:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd44761:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd44765:	8d bd bc fb ff ff    	lea    -0x444(%ebp),%edi
6cd4476b:	89 3c 24             	mov    %edi,(%esp)
6cd4476e:	e8 59 b6 00 00       	call   6cd4fdcc <_strncpy>
6cd44773:	89 c2                	mov    %eax,%edx
6cd44775:	89 f1                	mov    %esi,%ecx
6cd44777:	31 c0                	xor    %eax,%eax
6cd44779:	f2 ae                	repnz scas %es:(%edi),%al
6cd4477b:	f7 d1                	not    %ecx
6cd4477d:	8d 71 ff             	lea    -0x1(%ecx),%esi
6cd44780:	85 f6                	test   %esi,%esi
6cd44782:	75 0c                	jne    6cd44790 <__fu23__ruby_current_node+0x71>
6cd44784:	e9 da fb ff ff       	jmp    6cd44363 <__fu21__ruby_current_node+0x486>
6cd44789:	8d 76 00             	lea    0x0(%esi),%esi
6cd4478c:	3c 5c                	cmp    $0x5c,%al
6cd4478e:	74 0e                	je     6cd4479e <__fu23__ruby_current_node+0x7f>
6cd44790:	4e                   	dec    %esi
6cd44791:	0f 84 cc fb ff ff    	je     6cd44363 <__fu21__ruby_current_node+0x486>
6cd44797:	8a 04 32             	mov    (%edx,%esi,1),%al
6cd4479a:	3c 2f                	cmp    $0x2f,%al
6cd4479c:	75 ee                	jne    6cd4478c <__fu23__ruby_current_node+0x6d>
6cd4479e:	8b bd 5c eb ff ff    	mov    -0x14a4(%ebp),%edi
6cd447a4:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd447a8:	8d 44 16 01          	lea    0x1(%esi,%edx,1),%eax
6cd447ac:	89 04 24             	mov    %eax,(%esp)
6cd447af:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd447b5:	e8 f2 b5 00 00       	call   6cd4fdac <_strcpy>
6cd447ba:	c7 44 24 04 00 80 00 	movl   $0x8000,0x4(%esp)
6cd447c1:	00 
6cd447c2:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd447c8:	89 14 24             	mov    %edx,(%esp)
6cd447cb:	e8 7c 6f 00 00       	call   6cd4b74c <_open>
6cd447d0:	89 c7                	mov    %eax,%edi
6cd447d2:	83 f8 ff             	cmp    $0xffffffff,%eax
6cd447d5:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd447db:	74 a3                	je     6cd44780 <__fu23__ruby_current_node+0x61>
6cd447dd:	e9 2a df ff ff       	jmp    6cd4270c <__fu35__rb_cObject+0x3b>
6cd447e2:	31 c0                	xor    %eax,%eax
6cd447e4:	e9 44 f4 ff ff       	jmp    6cd43c2d <__fu20__ruby_current_node+0xf>
6cd447e9:	c7 04 24 9f 20 d5 6c 	movl   $0x6cd5209f,(%esp)
6cd447f0:	e8 9b 67 00 00       	call   6cd4af90 <_rb_str_new2>
6cd447f5:	c7 04 24 9c 20 d5 6c 	movl   $0x6cd5209c,(%esp)
6cd447fc:	89 85 14 eb ff ff    	mov    %eax,-0x14ec(%ebp)
6cd44802:	e8 a1 67 00 00       	call   6cd4afa8 <_rb_intern>
6cd44807:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd4480d:	89 54 24 0c          	mov    %edx,0xc(%esp)
6cd44811:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd44818:	00 
6cd44819:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4481d:	89 3c 24             	mov    %edi,(%esp)
6cd44820:	e8 8b 67 00 00       	call   6cd4afb0 <_rb_funcall>
6cd44825:	89 45 e0             	mov    %eax,-0x20(%ebp)
6cd44828:	83 f8 04             	cmp    $0x4,%eax
6cd4482b:	0f 84 a2 d7 ff ff    	je     6cd41fd3 <__fu34__rb_cObject+0x17>
6cd44831:	a8 01                	test   $0x1,%al
6cd44833:	0f 85 9a d7 ff ff    	jne    6cd41fd3 <__fu34__rb_cObject+0x17>
6cd44839:	85 c0                	test   %eax,%eax
6cd4483b:	0f 84 92 d7 ff ff    	je     6cd41fd3 <__fu34__rb_cObject+0x17>
6cd44841:	83 f8 02             	cmp    $0x2,%eax
6cd44844:	0f 84 89 d7 ff ff    	je     6cd41fd3 <__fu34__rb_cObject+0x17>
6cd4484a:	83 f8 06             	cmp    $0x6,%eax
6cd4484d:	0f 84 80 d7 ff ff    	je     6cd41fd3 <__fu34__rb_cObject+0x17>
6cd44853:	3c 0e                	cmp    $0xe,%al
6cd44855:	0f 84 78 d7 ff ff    	je     6cd41fd3 <__fu34__rb_cObject+0x17>
6cd4485b:	8b 00                	mov    (%eax),%eax
6cd4485d:	83 e0 3f             	and    $0x3f,%eax
6cd44860:	83 f8 07             	cmp    $0x7,%eax
6cd44863:	0f 85 6a d7 ff ff    	jne    6cd41fd3 <__fu34__rb_cObject+0x17>
6cd44869:	8d 7d e0             	lea    -0x20(%ebp),%edi
6cd4486c:	89 3c 24             	mov    %edi,(%esp)
6cd4486f:	e8 74 67 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd44874:	89 85 4c eb ff ff    	mov    %eax,-0x14b4(%ebp)
6cd4487a:	85 c0                	test   %eax,%eax
6cd4487c:	0f 85 c9 f8 ff ff    	jne    6cd4414b <__fu21__ruby_current_node+0x26e>
6cd44882:	e9 03 d5 ff ff       	jmp    6cd41d8a <__fu2__ruby_current_node+0xc9>
6cd44887:	e8 c4 67 00 00       	call   6cd4b050 <_rb_hash_new>
6cd4488c:	89 85 64 eb ff ff    	mov    %eax,-0x149c(%ebp)
6cd44892:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd44896:	8b 85 54 eb ff ff    	mov    -0x14ac(%ebp),%eax
6cd4489c:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd448a0:	a1 b0 50 d5 6c       	mov    0x6cd550b0,%eax
6cd448a5:	89 04 24             	mov    %eax,(%esp)
6cd448a8:	e8 5b 67 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd448ad:	e9 7e f6 ff ff       	jmp    6cd43f30 <__fu21__ruby_current_node+0x53>
6cd448b2:	31 c0                	xor    %eax,%eax
6cd448b4:	e9 df f1 ff ff       	jmp    6cd43a98 <__fu19__ruby_current_node+0xf>
6cd448b9:	e8 e6 cc ff ff       	call   6cd415a4 <_rgloader_get_verification_id+0x3c>
6cd448be:	89 85 4c eb ff ff    	mov    %eax,-0x14b4(%ebp)
6cd448c4:	e9 e7 e2 ff ff       	jmp    6cd42bb0 <__fu7__ruby_current_node+0xce>
6cd448c9:	c7 85 5c eb ff ff 00 	movl   $0x0,-0x14a4(%ebp)
6cd448d0:	00 00 00 
6cd448d3:	e9 3c f1 ff ff       	jmp    6cd43a14 <__fu18__ruby_current_node+0x257>
6cd448d8:	31 f6                	xor    %esi,%esi
6cd448da:	e9 f9 ef ff ff       	jmp    6cd438d8 <__fu18__ruby_current_node+0x11b>
6cd448df:	89 14 24             	mov    %edx,(%esp)
6cd448e2:	e8 d1 66 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd448e7:	e9 34 d9 ff ff       	jmp    6cd42220 <__fu3__ruby_current_node+0x75>
6cd448ec:	31 c0                	xor    %eax,%eax
6cd448ee:	e9 85 fb ff ff       	jmp    6cd44478 <__fu22__ruby_current_node+0x15>
6cd448f3:	89 f0                	mov    %esi,%eax
6cd448f5:	29 d0                	sub    %edx,%eax
6cd448f7:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd448fb:	89 14 24             	mov    %edx,(%esp)
6cd448fe:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd44904:	e8 77 37 00 00       	call   6cd48080 <__crc32nl>
6cd44909:	89 85 3c eb ff ff    	mov    %eax,-0x14c4(%ebp)
6cd4490f:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd44915:	8b 8d 58 eb ff ff    	mov    -0x14a8(%ebp),%ecx
6cd4491b:	8a 06                	mov    (%esi),%al
6cd4491d:	3c 0a                	cmp    $0xa,%al
6cd4491f:	74 08                	je     6cd44929 <__fu23__ruby_current_node+0x20a>
6cd44921:	3c 0d                	cmp    $0xd,%al
6cd44923:	0f 85 dc fb ff ff    	jne    6cd44505 <__fu22__ruby_current_node+0xa2>
6cd44929:	46                   	inc    %esi
6cd4492a:	39 f1                	cmp    %esi,%ecx
6cd4492c:	77 ed                	ja     6cd4491b <__fu23__ruby_current_node+0x1fc>
6cd4492e:	e9 d2 fb ff ff       	jmp    6cd44505 <__fu22__ruby_current_node+0xa2>
6cd44933:	8b 85 48 eb ff ff    	mov    -0x14b8(%ebp),%eax
6cd44939:	e9 fc fb ff ff       	jmp    6cd4453a <__fu22__ruby_current_node+0xd7>
6cd4493e:	8b 45 d4             	mov    -0x2c(%ebp),%eax
6cd44941:	85 c0                	test   %eax,%eax
6cd44943:	0f 84 75 f4 ff ff    	je     6cd43dbe <__fu20__ruby_current_node+0x1a0>
6cd44949:	81 7d d8 c8 00 00 00 	cmpl   $0xc8,-0x28(%ebp)
6cd44950:	0f 85 68 f4 ff ff    	jne    6cd43dbe <__fu20__ruby_current_node+0x1a0>
6cd44956:	c6 04 02 00          	movb   $0x0,(%edx,%eax,1)
6cd4495a:	8b 45 dc             	mov    -0x24(%ebp),%eax
6cd4495d:	eb 01                	jmp    6cd44960 <__fu23__ruby_current_node+0x241>
6cd4495f:	40                   	inc    %eax
6cd44960:	80 38 20             	cmpb   $0x20,(%eax)
6cd44963:	74 fa                	je     6cd4495f <__fu23__ruby_current_node+0x240>
6cd44965:	89 45 dc             	mov    %eax,-0x24(%ebp)
6cd44968:	eb 06                	jmp    6cd44970 <__fu23__ruby_current_node+0x251>
6cd4496a:	80 fa 20             	cmp    $0x20,%dl
6cd4496d:	74 07                	je     6cd44976 <__fu23__ruby_current_node+0x257>
6cd4496f:	40                   	inc    %eax
6cd44970:	8a 10                	mov    (%eax),%dl
6cd44972:	84 d2                	test   %dl,%dl
6cd44974:	75 f4                	jne    6cd4496a <__fu23__ruby_current_node+0x24b>
6cd44976:	c6 00 00             	movb   $0x0,(%eax)
6cd44979:	8b 7d dc             	mov    -0x24(%ebp),%edi
6cd4497c:	83 c9 ff             	or     $0xffffffff,%ecx
6cd4497f:	31 c0                	xor    %eax,%eax
6cd44981:	f2 ae                	repnz scas %es:(%edi),%al
6cd44983:	f7 d1                	not    %ecx
6cd44985:	89 0c 24             	mov    %ecx,(%esp)
6cd44988:	e8 33 66 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd4498d:	89 c2                	mov    %eax,%edx
6cd4498f:	85 c0                	test   %eax,%eax
6cd44991:	0f 84 f3 dd ff ff    	je     6cd4278a <__fu35__rb_cObject+0xb9>
6cd44997:	8b 45 dc             	mov    -0x24(%ebp),%eax
6cd4499a:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4499e:	89 14 24             	mov    %edx,(%esp)
6cd449a1:	89 95 14 eb ff ff    	mov    %edx,-0x14ec(%ebp)
6cd449a7:	e8 00 b4 00 00       	call   6cd4fdac <_strcpy>
6cd449ac:	8b 8d 64 eb ff ff    	mov    -0x149c(%ebp),%ecx
6cd449b2:	89 0c 24             	mov    %ecx,(%esp)
6cd449b5:	e8 fe 65 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd449ba:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd449c0:	83 c9 ff             	or     $0xffffffff,%ecx
6cd449c3:	89 d7                	mov    %edx,%edi
6cd449c5:	31 c0                	xor    %eax,%eax
6cd449c7:	f2 ae                	repnz scas %es:(%edi),%al
6cd449c9:	31 f6                	xor    %esi,%esi
6cd449cb:	83 f9 de             	cmp    $0xffffffde,%ecx
6cd449ce:	0f 84 dd 00 00 00    	je     6cd44ab1 <__fu68__ruby_errinfo+0x1a>
6cd449d4:	89 14 24             	mov    %edx,(%esp)
6cd449d7:	e8 dc 65 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd449dc:	85 f6                	test   %esi,%esi
6cd449de:	0f 84 e8 f3 ff ff    	je     6cd43dcc <__fu20__ruby_current_node+0x1ae>
6cd449e4:	89 34 24             	mov    %esi,(%esp)
6cd449e7:	e8 cc 65 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd449ec:	e9 db f3 ff ff       	jmp    6cd43dcc <__fu20__ruby_current_node+0x1ae>
6cd449f1:	89 d6                	mov    %edx,%esi
6cd449f3:	e9 16 fc ff ff       	jmp    6cd4460e <__fu22__ruby_current_node+0x1ab>
6cd449f8:	8b 15 b8 50 d5 6c    	mov    0x6cd550b8,%edx
6cd449fe:	89 d0                	mov    %edx,%eax
6cd44a00:	85 d2                	test   %edx,%edx
6cd44a02:	0f 84 9b 00 00 00    	je     6cd44aa3 <__fu68__ruby_errinfo+0xc>
6cd44a08:	4a                   	dec    %edx
6cd44a09:	85 c0                	test   %eax,%eax
6cd44a0b:	74 16                	je     6cd44a23 <__fu23__ruby_current_node+0x304>
6cd44a0d:	48                   	dec    %eax
6cd44a0e:	eb f0                	jmp    6cd44a00 <__fu23__ruby_current_node+0x2e1>
6cd44a10:	8b 8b 20 03 00 00    	mov    0x320(%ebx),%ecx
6cd44a16:	85 c9                	test   %ecx,%ecx
6cd44a18:	0f 84 41 f2 ff ff    	je     6cd43c5f <__fu20__ruby_current_node+0x41>
6cd44a1e:	e9 40 e1 ff ff       	jmp    6cd42b63 <__fu7__ruby_current_node+0x81>
6cd44a23:	c7 05 b8 50 d5 6c 00 	movl   $0x0,0x6cd550b8
6cd44a2a:	00 00 00 
6cd44a2d:	c7 05 40 50 d5 6c 00 	movl   $0x0,0x6cd55040
6cd44a34:	00 00 00 
6cd44a37:	c7 05 48 50 d5 6c 00 	movl   $0x0,0x6cd55048
6cd44a3e:	00 00 00 
6cd44a41:	c7 05 a4 50 d5 6c 00 	movl   $0x0,0x6cd550a4
6cd44a48:	00 00 00 
6cd44a4b:	c7 05 a8 50 d5 6c 00 	movl   $0x0,0x6cd550a8
6cd44a52:	00 00 00 
6cd44a55:	31 db                	xor    %ebx,%ebx
6cd44a57:	8b 04 9d 4c 50 d5 6c 	mov    0x6cd5504c(,%ebx,4),%eax
6cd44a5e:	85 c0                	test   %eax,%eax
6cd44a60:	74 13                	je     6cd44a75 <__fu23__ruby_current_node+0x356>
6cd44a62:	89 04 24             	mov    %eax,(%esp)
6cd44a65:	e8 4e 65 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd44a6a:	c7 04 9d 4c 50 d5 6c 	movl   $0x0,0x6cd5504c(,%ebx,4)
6cd44a71:	00 00 00 00 
6cd44a75:	43                   	inc    %ebx
6cd44a76:	83 fb 16             	cmp    $0x16,%ebx
6cd44a79:	75 dc                	jne    6cd44a57 <__fu23__ruby_current_node+0x338>
6cd44a7b:	a1 ac 50 d5 6c       	mov    0x6cd550ac,%eax
6cd44a80:	85 c0                	test   %eax,%eax
6cd44a82:	74 12                	je     6cd44a96 <__fu23__ruby_current_node+0x377>
6cd44a84:	89 04 24             	mov    %eax,(%esp)
6cd44a87:	e8 2c 65 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd44a8c:	c7 05 ac 50 d5 6c 00 	movl   $0x0,0x6cd550ac
6cd44a93:	00 00 00 
6cd44a96:	a1                   	.byte 0xa1

6cd44a97 <__fu68__ruby_errinfo>:
6cd44a97:	30 74 d5 6c          	xor    %dh,0x6c(%ebp,%edx,8)
6cd44a9b:	89 04 24             	mov    %eax,(%esp)
6cd44a9e:	e8 bd 65 00 00       	call   6cd4b060 <_rb_exc_raise>
6cd44aa3:	a3 b8 50 d5 6c       	mov    %eax,0x6cd550b8
6cd44aa8:	85 c0                	test   %eax,%eax
6cd44aaa:	75 a9                	jne    6cd44a55 <__fu23__ruby_current_node+0x336>
6cd44aac:	e9 7c ff ff ff       	jmp    6cd44a2d <__fu23__ruby_current_node+0x30e>
6cd44ab1:	e8 b2 c9 ff ff       	call   6cd41468 <_rgloader_get_mac_addresses+0x14c>
6cd44ab6:	89 c6                	mov    %eax,%esi
6cd44ab8:	85 c0                	test   %eax,%eax
6cd44aba:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd44ac0:	0f 84 0e ff ff ff    	je     6cd449d4 <__fu23__ruby_current_node+0x2b5>
6cd44ac6:	83 c9 ff             	or     $0xffffffff,%ecx
6cd44ac9:	89 c7                	mov    %eax,%edi
6cd44acb:	31 c0                	xor    %eax,%eax
6cd44acd:	f2 ae                	repnz scas %es:(%edi),%al
6cd44acf:	83 f9 de             	cmp    $0xffffffde,%ecx
6cd44ad2:	0f 85 fc fe ff ff    	jne    6cd449d4 <__fu23__ruby_current_node+0x2b5>
6cd44ad8:	c7 44 24 08 20 00 00 	movl   $0x20,0x8(%esp)
6cd44adf:	00 
6cd44ae0:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd44ae4:	89 34 24             	mov    %esi,(%esp)
6cd44ae7:	e8 98 b2 00 00       	call   6cd4fd84 <_memcmp>
6cd44aec:	85 c0                	test   %eax,%eax
6cd44aee:	8b 95 14 eb ff ff    	mov    -0x14ec(%ebp),%edx
6cd44af4:	0f 85 da fe ff ff    	jne    6cd449d4 <__fu23__ruby_current_node+0x2b5>
6cd44afa:	89 14 24             	mov    %edx,(%esp)
6cd44afd:	e8 b6 64 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd44b02:	89 34 24             	mov    %esi,(%esp)
6cd44b05:	e8 ae 64 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd44b0a:	e9 5d e2 ff ff       	jmp    6cd42d6c <__fu7__ruby_current_node+0x28a>
6cd44b0f:	90                   	nop

6cd44b10 <_str_tolower>:
6cd44b10:	55                   	push   %ebp
6cd44b11:	89 e5                	mov    %esp,%ebp
6cd44b13:	56                   	push   %esi
6cd44b14:	53                   	push   %ebx
6cd44b15:	83 ec 10             	sub    $0x10,%esp
6cd44b18:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd44b1b:	8b 75 0c             	mov    0xc(%ebp),%esi
6cd44b1e:	01 de                	add    %ebx,%esi
6cd44b20:	39 f3                	cmp    %esi,%ebx
6cd44b22:	73 12                	jae    6cd44b36 <_str_tolower+0x26>
6cd44b24:	0f b6 03             	movzbl (%ebx),%eax
6cd44b27:	89 04 24             	mov    %eax,(%esp)
6cd44b2a:	e8 8d b2 00 00       	call   6cd4fdbc <_tolower>
6cd44b2f:	88 03                	mov    %al,(%ebx)
6cd44b31:	43                   	inc    %ebx
6cd44b32:	39 de                	cmp    %ebx,%esi
6cd44b34:	77 ee                	ja     6cd44b24 <_str_tolower+0x14>
6cd44b36:	83 c4 10             	add    $0x10,%esp
6cd44b39:	5b                   	pop    %ebx
6cd44b3a:	5e                   	pop    %esi
6cd44b3b:	c9                   	leave
6cd44b3c:	c3                   	ret
6cd44b3d:	8d 76 00             	lea    0x0(%esi),%esi

6cd44b40 <_get_ruby_const_cstr>:
6cd44b40:	55                   	push   %ebp
6cd44b41:	89 e5                	mov    %esp,%ebp
6cd44b43:	53                   	push   %ebx
6cd44b44:	83 ec 24             	sub    $0x24,%esp
6cd44b47:	8b 45 08             	mov    0x8(%ebp),%eax
6cd44b4a:	89 04 24             	mov    %eax,(%esp)
6cd44b4d:	e8 56 64 00 00       	call   6cd4afa8 <_rb_intern>
6cd44b52:	89 c3                	mov    %eax,%ebx
6cd44b54:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd44b58:	a1                   	.byte 0xa1

6cd44b59 <__fu36__rb_cObject>:
6cd44b59:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd44b5e:	04 24                	add    $0x24,%al
6cd44b60:	e8 03 65 00 00       	call   6cd4b068 <_rb_const_defined>
6cd44b65:	85 c0                	test   %eax,%eax
6cd44b67:	75 0b                	jne    6cd44b74 <__fu36__rb_cObject+0x1b>
6cd44b69:	31 c0                	xor    %eax,%eax
6cd44b6b:	83 c4 24             	add    $0x24,%esp
6cd44b6e:	5b                   	pop    %ebx
6cd44b6f:	c9                   	leave
6cd44b70:	c3                   	ret
6cd44b71:	8d 76 00             	lea    0x0(%esi),%esi
6cd44b74:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd44b78:	a1                   	.byte 0xa1

6cd44b79 <__fu37__rb_cObject>:
6cd44b79:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd44b7e:	04 24                	add    $0x24,%al
6cd44b80:	e8 5b 64 00 00       	call   6cd4afe0 <_rb_const_get>
6cd44b85:	89 45 f4             	mov    %eax,-0xc(%ebp)
6cd44b88:	83 f8 04             	cmp    $0x4,%eax
6cd44b8b:	74 dc                	je     6cd44b69 <__fu36__rb_cObject+0x10>
6cd44b8d:	a8 01                	test   $0x1,%al
6cd44b8f:	75 d8                	jne    6cd44b69 <__fu36__rb_cObject+0x10>
6cd44b91:	85 c0                	test   %eax,%eax
6cd44b93:	74 d4                	je     6cd44b69 <__fu36__rb_cObject+0x10>
6cd44b95:	83 f8 02             	cmp    $0x2,%eax
6cd44b98:	74 cf                	je     6cd44b69 <__fu36__rb_cObject+0x10>
6cd44b9a:	83 f8 06             	cmp    $0x6,%eax
6cd44b9d:	74 ca                	je     6cd44b69 <__fu36__rb_cObject+0x10>
6cd44b9f:	3c 0e                	cmp    $0xe,%al
6cd44ba1:	74 c6                	je     6cd44b69 <__fu36__rb_cObject+0x10>
6cd44ba3:	8b 00                	mov    (%eax),%eax
6cd44ba5:	83 e0 3f             	and    $0x3f,%eax
6cd44ba8:	83 f8 07             	cmp    $0x7,%eax
6cd44bab:	75 bc                	jne    6cd44b69 <__fu36__rb_cObject+0x10>
6cd44bad:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd44bb0:	89 04 24             	mov    %eax,(%esp)
6cd44bb3:	e8 30 64 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd44bb8:	eb b1                	jmp    6cd44b6b <__fu36__rb_cObject+0x12>
6cd44bba:	66 90                	xchg   %ax,%ax

6cd44bbc <_get_ruby_const_int>:
6cd44bbc:	55                   	push   %ebp
6cd44bbd:	89 e5                	mov    %esp,%ebp
6cd44bbf:	53                   	push   %ebx
6cd44bc0:	83 ec 14             	sub    $0x14,%esp
6cd44bc3:	8b 45 08             	mov    0x8(%ebp),%eax
6cd44bc6:	89 04 24             	mov    %eax,(%esp)
6cd44bc9:	e8 da 63 00 00       	call   6cd4afa8 <_rb_intern>
6cd44bce:	89 c3                	mov    %eax,%ebx
6cd44bd0:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd44bd4:	a1                   	.byte 0xa1

6cd44bd5 <__fu38__rb_cObject>:
6cd44bd5:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd44bda:	04 24                	add    $0x24,%al
6cd44bdc:	e8 87 64 00 00       	call   6cd4b068 <_rb_const_defined>
6cd44be1:	85 c0                	test   %eax,%eax
6cd44be3:	75 0b                	jne    6cd44bf0 <__fu38__rb_cObject+0x1b>
6cd44be5:	31 c0                	xor    %eax,%eax
6cd44be7:	83 c4 14             	add    $0x14,%esp
6cd44bea:	5b                   	pop    %ebx
6cd44beb:	c9                   	leave
6cd44bec:	c3                   	ret
6cd44bed:	8d 76 00             	lea    0x0(%esi),%esi
6cd44bf0:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd44bf4:	a1                   	.byte 0xa1

6cd44bf5 <__fu39__rb_cObject>:
6cd44bf5:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd44bfa:	04 24                	add    $0x24,%al
6cd44bfc:	e8 df 63 00 00       	call   6cd4afe0 <_rb_const_get>
6cd44c01:	a8 01                	test   $0x1,%al
6cd44c03:	74 e0                	je     6cd44be5 <__fu38__rb_cObject+0x10>
6cd44c05:	d1 f8                	sar    %eax
6cd44c07:	83 c4 14             	add    $0x14,%esp
6cd44c0a:	5b                   	pop    %ebx
6cd44c0b:	c9                   	leave
6cd44c0c:	c3                   	ret
6cd44c0d:	8d 76 00             	lea    0x0(%esi),%esi

6cd44c10 <_Init_rgloader>:
6cd44c10:	55                   	push   %ebp
6cd44c11:	89 e5                	mov    %esp,%ebp
6cd44c13:	57                   	push   %edi
6cd44c14:	53                   	push   %ebx
6cd44c15:	83 ec 20             	sub    $0x20,%esp
6cd44c18:	c7 04 24 80 21 d5 6c 	movl   $0x6cd52180,(%esp)
6cd44c1f:	e8 4c 64 00 00       	call   6cd4b070 <_rb_define_module>
6cd44c24:	a3 10 10 d5 6c       	mov    %eax,0x6cd51010
6cd44c29:	c7 44 24 0c 01 00 00 	movl   $0x1,0xc(%esp)
6cd44c30:	00 
6cd44c31:	c7 44 24 08 f0 1a d4 	movl   $0x6cd41af0,0x8(%esp)
6cd44c38:	6c 
6cd44c39:	c7 44 24 04 89 21 d5 	movl   $0x6cd52189,0x4(%esp)
6cd44c40:	6c 
6cd44c41:	89 04 24             	mov    %eax,(%esp)
6cd44c44:	e8 2f 64 00 00       	call   6cd4b078 <_rb_define_module_function>
6cd44c49:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd44c50:	00 
6cd44c51:	c7 44 24 08 1c 13 d4 	movl   $0x6cd4131c,0x8(%esp)
6cd44c58:	6c 
6cd44c59:	c7 44 24 04 8e 21 d5 	movl   $0x6cd5218e,0x4(%esp)
6cd44c60:	6c 
6cd44c61:	a1 10 10 d5 6c       	mov    0x6cd51010,%eax
6cd44c66:	89 04 24             	mov    %eax,(%esp)
6cd44c69:	e8 0a 64 00 00       	call   6cd4b078 <_rb_define_module_function>
6cd44c6e:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd44c75:	00 
6cd44c76:	c7 44 24 08 d0 12 d4 	movl   $0x6cd412d0,0x8(%esp)
6cd44c7d:	6c 
6cd44c7e:	c7 44 24 04 a0 21 d5 	movl   $0x6cd521a0,0x4(%esp)
6cd44c85:	6c 
6cd44c86:	a1 10 10 d5 6c       	mov    0x6cd51010,%eax
6cd44c8b:	89 04 24             	mov    %eax,(%esp)
6cd44c8e:	e8 e5 63 00 00       	call   6cd4b078 <_rb_define_module_function>
6cd44c93:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd44c9a:	00 
6cd44c9b:	c7 44 24 08 68 15 d4 	movl   $0x6cd41568,0x8(%esp)
6cd44ca2:	6c 
6cd44ca3:	c7 44 24 04 af 21 d5 	movl   $0x6cd521af,0x4(%esp)
6cd44caa:	6c 
6cd44cab:	a1 10 10 d5 6c       	mov    0x6cd51010,%eax
6cd44cb0:	89 04 24             	mov    %eax,(%esp)
6cd44cb3:	e8 c0 63 00 00       	call   6cd4b078 <_rb_define_module_function>
6cd44cb8:	c7 44 24 0c ff ff ff 	movl   $0xffffffff,0xc(%esp)
6cd44cbf:	ff 
6cd44cc0:	c7 44 24 08 d8 11 d4 	movl   $0x6cd411d8,0x8(%esp)
6cd44cc7:	6c 
6cd44cc8:	c7 44 24 04 c3 21 d5 	movl   $0x6cd521c3,0x4(%esp)
6cd44ccf:	6c 
6cd44cd0:	a1 10 10 d5 6c       	mov    0x6cd51010,%eax
6cd44cd5:	89 04 24             	mov    %eax,(%esp)
6cd44cd8:	e8 9b 63 00 00       	call   6cd4b078 <_rb_define_module_function>
6cd44cdd:	c7 44 24 0c 01 00 00 	movl   $0x1,0xc(%esp)
6cd44ce4:	00 
6cd44ce5:	c7 44 24 08 a8 12 d4 	movl   $0x6cd412a8,0x8(%esp)
6cd44cec:	6c 
6cd44ced:	c7 44 24 04 cd 21 d5 	movl   $0x6cd521cd,0x4(%esp)
6cd44cf4:	6c 
6cd44cf5:	a1 10 10 d5 6c       	mov    0x6cd51010,%eax
6cd44cfa:	89 04 24             	mov    %eax,(%esp)
6cd44cfd:	e8 76 63 00 00       	call   6cd4b078 <_rb_define_module_function>
6cd44d02:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd44d09:	00 
6cd44d0a:	c7 44 24 04 f0 1a d4 	movl   $0x6cd41af0,0x4(%esp)
6cd44d11:	6c 
6cd44d12:	c7 04 24 db 21 d5 6c 	movl   $0x6cd521db,(%esp)
6cd44d19:	e8 62 63 00 00       	call   6cd4b080 <_rb_define_global_function>
6cd44d1e:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd44d25:	00 
6cd44d26:	c7 44 24 04 1c 13 d4 	movl   $0x6cd4131c,0x4(%esp)
6cd44d2d:	6c 
6cd44d2e:	c7 04 24 e9 21 d5 6c 	movl   $0x6cd521e9,(%esp)
6cd44d35:	e8 46 63 00 00       	call   6cd4b080 <_rb_define_global_function>
6cd44d3a:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd44d41:	00 
6cd44d42:	c7 44 24 04 d0 12 d4 	movl   $0x6cd412d0,0x4(%esp)
6cd44d49:	6c 
6cd44d4a:	c7 04 24 04 22 d5 6c 	movl   $0x6cd52204,(%esp)
6cd44d51:	e8 2a 63 00 00       	call   6cd4b080 <_rb_define_global_function>
6cd44d56:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd44d5d:	00 
6cd44d5e:	c7 44 24 04 68 15 d4 	movl   $0x6cd41568,0x4(%esp)
6cd44d65:	6c 
6cd44d66:	c7 04 24 1c 22 d5 6c 	movl   $0x6cd5221c,(%esp)
6cd44d6d:	e8 0e 63 00 00       	call   6cd4b080 <_rb_define_global_function>
6cd44d72:	c7 44 24 08 ff ff ff 	movl   $0xffffffff,0x8(%esp)
6cd44d79:	ff 
6cd44d7a:	c7 44 24 04 d8 11 d4 	movl   $0x6cd411d8,0x4(%esp)
6cd44d81:	6c 
6cd44d82:	c7 04 24 39 22 d5 6c 	movl   $0x6cd52239,(%esp)
6cd44d89:	e8 f2 62 00 00       	call   6cd4b080 <_rb_define_global_function>
6cd44d8e:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd44d95:	00 
6cd44d96:	c7 44 24 04 a8 12 d4 	movl   $0x6cd412a8,0x4(%esp)
6cd44d9d:	6c 
6cd44d9e:	c7 04 24 4c 22 d5 6c 	movl   $0x6cd5224c,(%esp)
6cd44da5:	e8 d6 62 00 00       	call   6cd4b080 <_rb_define_global_function>
6cd44daa:	a1                   	.byte 0xa1

6cd44dab <__fu69__rb_eException>:
6cd44dab:	bc 73 d5 6c 89       	mov    $0x896cd573,%esp
6cd44db0:	44                   	inc    %esp
6cd44db1:	24 04                	and    $0x4,%al
6cd44db3:	c7 04 24 63 22 d5 6c 	movl   $0x6cd52263,(%esp)
6cd44dba:	e8 c9 62 00 00       	call   6cd4b088 <_rb_define_class>
6cd44dbf:	a3 18 10 d5 6c       	mov    %eax,0x6cd51018
6cd44dc4:	c7 05 b8 50 d5 6c 00 	movl   $0x0,0x6cd550b8
6cd44dcb:	00 00 00 
6cd44dce:	c7 04 24 b0 50 d5 6c 	movl   $0x6cd550b0,(%esp)
6cd44dd5:	e8 56 62 00 00       	call   6cd4b030 <_rb_gc_register_address>
6cd44dda:	e8 71 62 00 00       	call   6cd4b050 <_rb_hash_new>
6cd44ddf:	a3 b0 50 d5 6c       	mov    %eax,0x6cd550b0
6cd44de4:	ba 40 50 d5 6c       	mov    $0x6cd55040,%edx
6cd44de9:	b9 70 00 00 00       	mov    $0x70,%ecx
6cd44dee:	31 c0                	xor    %eax,%eax
6cd44df0:	89 d7                	mov    %edx,%edi
6cd44df2:	f3 aa                	rep stos %al,%es:(%edi)
6cd44df4:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd44dfb:	00 
6cd44dfc:	c7 04 24 34 17 d4 6c 	movl   $0x6cd41734,(%esp)
6cd44e03:	e8 88 62 00 00       	call   6cd4b090 <_rb_set_end_proc>
6cd44e08:	c7 04 24 71 22 d5 6c 	movl   $0x6cd52271,(%esp)
6cd44e0f:	e8 94 61 00 00       	call   6cd4afa8 <_rb_intern>
6cd44e14:	89 c3                	mov    %eax,%ebx
6cd44e16:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd44e1a:	a1                   	.byte 0xa1

6cd44e1b <__fu40__rb_cObject>:
6cd44e1b:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd44e20:	04 24                	add    $0x24,%al
6cd44e22:	e8 41 62 00 00       	call   6cd4b068 <_rb_const_defined>
6cd44e27:	85 c0                	test   %eax,%eax
6cd44e29:	0f 85 e5 01 00 00    	jne    6cd45014 <__fu46__rb_cObject+0x63>
6cd44e2f:	31 c0                	xor    %eax,%eax
6cd44e31:	a3 bc 50 d5 6c       	mov    %eax,0x6cd550bc
6cd44e36:	c7 04 24 7e 22 d5 6c 	movl   $0x6cd5227e,(%esp)
6cd44e3d:	e8 66 61 00 00       	call   6cd4afa8 <_rb_intern>
6cd44e42:	89 c3                	mov    %eax,%ebx
6cd44e44:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd44e48:	a1                   	.byte 0xa1

6cd44e49 <__fu41__rb_cObject>:
6cd44e49:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd44e4e:	04 24                	add    $0x24,%al
6cd44e50:	e8 13 62 00 00       	call   6cd4b068 <_rb_const_defined>
6cd44e55:	85 c0                	test   %eax,%eax
6cd44e57:	0f 85 4f 01 00 00    	jne    6cd44fac <__fu45__rb_cObject+0x1b>
6cd44e5d:	31 c0                	xor    %eax,%eax
6cd44e5f:	a3 c0 50 d5 6c       	mov    %eax,0x6cd550c0
6cd44e64:	c7 04 24 90 22 d5 6c 	movl   $0x6cd52290,(%esp)
6cd44e6b:	e8 38 61 00 00       	call   6cd4afa8 <_rb_intern>
6cd44e70:	89 c3                	mov    %eax,%ebx
6cd44e72:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd44e76:	a1                   	.byte 0xa1

6cd44e77 <__fu42__rb_cObject>:
6cd44e77:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd44e7c:	04 24                	add    $0x24,%al
6cd44e7e:	e8 e5 61 00 00       	call   6cd4b068 <_rb_const_defined>
6cd44e83:	85 c0                	test   %eax,%eax
6cd44e85:	0f 85 01 01 00 00    	jne    6cd44f8c <__fu44__rb_cObject+0x1b>
6cd44e8b:	31 c0                	xor    %eax,%eax
6cd44e8d:	a3 20 50 d5 6c       	mov    %eax,0x6cd55020
6cd44e92:	c7 04 24 a0 22 d5 6c 	movl   $0x6cd522a0,(%esp)
6cd44e99:	e8 0a 61 00 00       	call   6cd4afa8 <_rb_intern>
6cd44e9e:	89 c3                	mov    %eax,%ebx
6cd44ea0:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd44ea4:	a1                   	.byte 0xa1

6cd44ea5 <__fu43__rb_cObject>:
6cd44ea5:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd44eaa:	04 24                	add    $0x24,%al
6cd44eac:	e8 b7 61 00 00       	call   6cd4b068 <_rb_const_defined>
6cd44eb1:	85 c0                	test   %eax,%eax
6cd44eb3:	0f 85 b3 00 00 00    	jne    6cd44f6c <__fu43__rb_cObject+0xc7>
6cd44eb9:	31 c0                	xor    %eax,%eax
6cd44ebb:	a3 c4 50 d5 6c       	mov    %eax,0x6cd550c4
6cd44ec0:	c7 04 24 b4 50 d5 6c 	movl   $0x6cd550b4,(%esp)
6cd44ec7:	e8 64 61 00 00       	call   6cd4b030 <_rb_gc_register_address>
6cd44ecc:	e8 7f 61 00 00       	call   6cd4b050 <_rb_hash_new>
6cd44ed1:	a3 b4 50 d5 6c       	mov    %eax,0x6cd550b4
6cd44ed6:	c7 04 24 fc 20 d5 6c 	movl   $0x6cd520fc,(%esp)
6cd44edd:	e8 ae 60 00 00       	call   6cd4af90 <_rb_str_new2>
6cd44ee2:	89 c3                	mov    %eax,%ebx
6cd44ee4:	c7 04 24 ae 22 d5 6c 	movl   $0x6cd522ae,(%esp)
6cd44eeb:	e8 a0 60 00 00       	call   6cd4af90 <_rb_str_new2>
6cd44ef0:	89 5c 24 08          	mov    %ebx,0x8(%esp)
6cd44ef4:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd44ef8:	a1 b4 50 d5 6c       	mov    0x6cd550b4,%eax
6cd44efd:	89 04 24             	mov    %eax,(%esp)
6cd44f00:	e8 03 61 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd44f05:	c7 04 24 2d 20 d5 6c 	movl   $0x6cd5202d,(%esp)
6cd44f0c:	e8 7f 60 00 00       	call   6cd4af90 <_rb_str_new2>
6cd44f11:	89 c3                	mov    %eax,%ebx
6cd44f13:	c7 04 24 b6 22 d5 6c 	movl   $0x6cd522b6,(%esp)
6cd44f1a:	e8 71 60 00 00       	call   6cd4af90 <_rb_str_new2>
6cd44f1f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
6cd44f23:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd44f27:	a1 b4 50 d5 6c       	mov    0x6cd550b4,%eax
6cd44f2c:	89 04 24             	mov    %eax,(%esp)
6cd44f2f:	e8 d4 60 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd44f34:	c7 04 24 2d 20 d5 6c 	movl   $0x6cd5202d,(%esp)
6cd44f3b:	e8 50 60 00 00       	call   6cd4af90 <_rb_str_new2>
6cd44f40:	89 c3                	mov    %eax,%ebx
6cd44f42:	c7 04 24 be 22 d5 6c 	movl   $0x6cd522be,(%esp)
6cd44f49:	e8 42 60 00 00       	call   6cd4af90 <_rb_str_new2>
6cd44f4e:	89 5c 24 08          	mov    %ebx,0x8(%esp)
6cd44f52:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd44f56:	a1 b4 50 d5 6c       	mov    0x6cd550b4,%eax
6cd44f5b:	89 04 24             	mov    %eax,(%esp)
6cd44f5e:	e8 a5 60 00 00       	call   6cd4b008 <_rb_hash_aset>
6cd44f63:	83 c4 20             	add    $0x20,%esp
6cd44f66:	5b                   	pop    %ebx
6cd44f67:	5f                   	pop    %edi
6cd44f68:	c9                   	leave
6cd44f69:	c3                   	ret
6cd44f6a:	66 90                	xchg   %ax,%ax
6cd44f6c:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd44f70:	a1                   	.byte 0xa1

6cd44f71 <__fu44__rb_cObject>:
6cd44f71:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd44f76:	04 24                	add    $0x24,%al
6cd44f78:	e8 63 60 00 00       	call   6cd4afe0 <_rb_const_get>
6cd44f7d:	a8 01                	test   $0x1,%al
6cd44f7f:	0f 84 34 ff ff ff    	je     6cd44eb9 <__fu43__rb_cObject+0x14>
6cd44f85:	d1 f8                	sar    %eax
6cd44f87:	e9 2f ff ff ff       	jmp    6cd44ebb <__fu43__rb_cObject+0x16>
6cd44f8c:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd44f90:	a1                   	.byte 0xa1

6cd44f91 <__fu45__rb_cObject>:
6cd44f91:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd44f96:	04 24                	add    $0x24,%al
6cd44f98:	e8 43 60 00 00       	call   6cd4afe0 <_rb_const_get>
6cd44f9d:	a8 01                	test   $0x1,%al
6cd44f9f:	0f 84 e6 fe ff ff    	je     6cd44e8b <__fu42__rb_cObject+0x14>
6cd44fa5:	d1 f8                	sar    %eax
6cd44fa7:	e9 e1 fe ff ff       	jmp    6cd44e8d <__fu42__rb_cObject+0x16>
6cd44fac:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd44fb0:	a1                   	.byte 0xa1

6cd44fb1 <__fu46__rb_cObject>:
6cd44fb1:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd44fb6:	04 24                	add    $0x24,%al
6cd44fb8:	e8 23 60 00 00       	call   6cd4afe0 <_rb_const_get>
6cd44fbd:	89 45 f4             	mov    %eax,-0xc(%ebp)
6cd44fc0:	83 f8 04             	cmp    $0x4,%eax
6cd44fc3:	0f 84 94 fe ff ff    	je     6cd44e5d <__fu41__rb_cObject+0x14>
6cd44fc9:	a8 01                	test   $0x1,%al
6cd44fcb:	0f 85 8c fe ff ff    	jne    6cd44e5d <__fu41__rb_cObject+0x14>
6cd44fd1:	85 c0                	test   %eax,%eax
6cd44fd3:	0f 84 84 fe ff ff    	je     6cd44e5d <__fu41__rb_cObject+0x14>
6cd44fd9:	83 f8 02             	cmp    $0x2,%eax
6cd44fdc:	0f 84 7b fe ff ff    	je     6cd44e5d <__fu41__rb_cObject+0x14>
6cd44fe2:	83 f8 06             	cmp    $0x6,%eax
6cd44fe5:	0f 84 72 fe ff ff    	je     6cd44e5d <__fu41__rb_cObject+0x14>
6cd44feb:	3c 0e                	cmp    $0xe,%al
6cd44fed:	0f 84 6a fe ff ff    	je     6cd44e5d <__fu41__rb_cObject+0x14>
6cd44ff3:	8b 00                	mov    (%eax),%eax
6cd44ff5:	83 e0 3f             	and    $0x3f,%eax
6cd44ff8:	83 f8 07             	cmp    $0x7,%eax
6cd44ffb:	0f 85 5c fe ff ff    	jne    6cd44e5d <__fu41__rb_cObject+0x14>
6cd45001:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd45004:	89 04 24             	mov    %eax,(%esp)
6cd45007:	e8 dc 5f 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd4500c:	e9 4e fe ff ff       	jmp    6cd44e5f <__fu41__rb_cObject+0x16>
6cd45011:	8d 76 00             	lea    0x0(%esi),%esi
6cd45014:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd45018:	a1                   	.byte 0xa1

6cd45019 <__fu47__rb_cObject>:
6cd45019:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd4501e:	04 24                	add    $0x24,%al
6cd45020:	e8 bb 5f 00 00       	call   6cd4afe0 <_rb_const_get>
6cd45025:	89 45 f4             	mov    %eax,-0xc(%ebp)
6cd45028:	83 f8 04             	cmp    $0x4,%eax
6cd4502b:	0f 84 fe fd ff ff    	je     6cd44e2f <__fu40__rb_cObject+0x14>
6cd45031:	a8 01                	test   $0x1,%al
6cd45033:	0f 85 f6 fd ff ff    	jne    6cd44e2f <__fu40__rb_cObject+0x14>
6cd45039:	85 c0                	test   %eax,%eax
6cd4503b:	0f 84 ee fd ff ff    	je     6cd44e2f <__fu40__rb_cObject+0x14>
6cd45041:	83 f8 02             	cmp    $0x2,%eax
6cd45044:	0f 84 e5 fd ff ff    	je     6cd44e2f <__fu40__rb_cObject+0x14>
6cd4504a:	83 f8 06             	cmp    $0x6,%eax
6cd4504d:	0f 84 dc fd ff ff    	je     6cd44e2f <__fu40__rb_cObject+0x14>
6cd45053:	3c 0e                	cmp    $0xe,%al
6cd45055:	0f 84 d4 fd ff ff    	je     6cd44e2f <__fu40__rb_cObject+0x14>
6cd4505b:	8b 00                	mov    (%eax),%eax
6cd4505d:	83 e0 3f             	and    $0x3f,%eax
6cd45060:	83 f8 07             	cmp    $0x7,%eax
6cd45063:	0f 85 c6 fd ff ff    	jne    6cd44e2f <__fu40__rb_cObject+0x14>
6cd45069:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd4506c:	89 04 24             	mov    %eax,(%esp)
6cd4506f:	e8 74 5f 00 00       	call   6cd4afe8 <_rb_string_value_cstr>
6cd45074:	e9 b8 fd ff ff       	jmp    6cd44e31 <__fu40__rb_cObject+0x16>
6cd45079:	8d 76 00             	lea    0x0(%esi),%esi

6cd4507c <_rg_current_realfilepath>:
6cd4507c:	55                   	push   %ebp
6cd4507d:	89 e5                	mov    %esp,%ebp
6cd4507f:	83 ec 18             	sub    $0x18,%esp
6cd45082:	a1                   	.byte 0xa1

6cd45083 <__fu24__ruby_current_node>:
6cd45083:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd45087:	85 c0                	test   %eax,%eax
6cd45089:	74 0d                	je     6cd45098 <__fu24__ruby_current_node+0x15>
6cd4508b:	8b 40 04             	mov    0x4(%eax),%eax
6cd4508e:	89 04 24             	mov    %eax,(%esp)
6cd45091:	e8 fa 5e 00 00       	call   6cd4af90 <_rb_str_new2>
6cd45096:	c9                   	leave
6cd45097:	c3                   	ret
6cd45098:	31 c0                	xor    %eax,%eax
6cd4509a:	89 04 24             	mov    %eax,(%esp)
6cd4509d:	e8 ee 5e 00 00       	call   6cd4af90 <_rb_str_new2>
6cd450a2:	c9                   	leave
6cd450a3:	c3                   	ret

6cd450a4 <_mstream_create_ex>:
6cd450a4:	55                   	push   %ebp
6cd450a5:	89 e5                	mov    %esp,%ebp
6cd450a7:	53                   	push   %ebx
6cd450a8:	83 ec 14             	sub    $0x14,%esp
6cd450ab:	c7 04 24 10 00 00 00 	movl   $0x10,(%esp)
6cd450b2:	e8 09 5f 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd450b7:	89 c3                	mov    %eax,%ebx
6cd450b9:	85 c0                	test   %eax,%eax
6cd450bb:	74 26                	je     6cd450e3 <_mstream_create_ex+0x3f>
6cd450bd:	c7 40 04 00 04 00 00 	movl   $0x400,0x4(%eax)
6cd450c4:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
6cd450cb:	8b 45 08             	mov    0x8(%ebp),%eax
6cd450ce:	89 43 0c             	mov    %eax,0xc(%ebx)
6cd450d1:	c7 04 24 00 04 00 00 	movl   $0x400,(%esp)
6cd450d8:	e8 e3 5e 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd450dd:	89 03                	mov    %eax,(%ebx)
6cd450df:	85 c0                	test   %eax,%eax
6cd450e1:	74 08                	je     6cd450eb <_mstream_create_ex+0x47>
6cd450e3:	89 d8                	mov    %ebx,%eax
6cd450e5:	83 c4 14             	add    $0x14,%esp
6cd450e8:	5b                   	pop    %ebx
6cd450e9:	c9                   	leave
6cd450ea:	c3                   	ret
6cd450eb:	89 1c 24             	mov    %ebx,(%esp)
6cd450ee:	e8 c5 5e 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd450f3:	31 db                	xor    %ebx,%ebx
6cd450f5:	eb ec                	jmp    6cd450e3 <_mstream_create_ex+0x3f>
6cd450f7:	90                   	nop

6cd450f8 <_mstream_create>:
6cd450f8:	55                   	push   %ebp
6cd450f9:	89 e5                	mov    %esp,%ebp
6cd450fb:	53                   	push   %ebx
6cd450fc:	83 ec 14             	sub    $0x14,%esp
6cd450ff:	c7 04 24 10 00 00 00 	movl   $0x10,(%esp)
6cd45106:	e8 b5 5e 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd4510b:	89 c3                	mov    %eax,%ebx
6cd4510d:	85 c0                	test   %eax,%eax
6cd4510f:	74 27                	je     6cd45138 <_mstream_create+0x40>
6cd45111:	c7 40 04 00 04 00 00 	movl   $0x400,0x4(%eax)
6cd45118:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
6cd4511f:	c7 40 0c 00 00 00 00 	movl   $0x0,0xc(%eax)
6cd45126:	c7 04 24 00 04 00 00 	movl   $0x400,(%esp)
6cd4512d:	e8 8e 5e 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd45132:	89 03                	mov    %eax,(%ebx)
6cd45134:	85 c0                	test   %eax,%eax
6cd45136:	74 08                	je     6cd45140 <_mstream_create+0x48>
6cd45138:	89 d8                	mov    %ebx,%eax
6cd4513a:	83 c4 14             	add    $0x14,%esp
6cd4513d:	5b                   	pop    %ebx
6cd4513e:	c9                   	leave
6cd4513f:	c3                   	ret
6cd45140:	89 1c 24             	mov    %ebx,(%esp)
6cd45143:	e8 70 5e 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd45148:	31 db                	xor    %ebx,%ebx
6cd4514a:	eb ec                	jmp    6cd45138 <_mstream_create+0x40>

6cd4514c <_mstream_open_ex>:
6cd4514c:	55                   	push   %ebp
6cd4514d:	89 e5                	mov    %esp,%ebp
6cd4514f:	83 ec 18             	sub    $0x18,%esp
6cd45152:	c7 04 24 10 00 00 00 	movl   $0x10,(%esp)
6cd45159:	e8 62 5e 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd4515e:	85 c0                	test   %eax,%eax
6cd45160:	74 18                	je     6cd4517a <_mstream_open_ex+0x2e>
6cd45162:	8b 55 0c             	mov    0xc(%ebp),%edx
6cd45165:	89 50 04             	mov    %edx,0x4(%eax)
6cd45168:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
6cd4516f:	8b 55 08             	mov    0x8(%ebp),%edx
6cd45172:	89 10                	mov    %edx,(%eax)
6cd45174:	8b 55 10             	mov    0x10(%ebp),%edx
6cd45177:	89 50 0c             	mov    %edx,0xc(%eax)
6cd4517a:	c9                   	leave
6cd4517b:	c3                   	ret

6cd4517c <_mstream_open>:
6cd4517c:	55                   	push   %ebp
6cd4517d:	89 e5                	mov    %esp,%ebp
6cd4517f:	83 ec 18             	sub    $0x18,%esp
6cd45182:	c7 04 24 10 00 00 00 	movl   $0x10,(%esp)
6cd45189:	e8 32 5e 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd4518e:	85 c0                	test   %eax,%eax
6cd45190:	74 19                	je     6cd451ab <_mstream_open+0x2f>
6cd45192:	8b 55 0c             	mov    0xc(%ebp),%edx
6cd45195:	89 50 04             	mov    %edx,0x4(%eax)
6cd45198:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
6cd4519f:	8b 55 08             	mov    0x8(%ebp),%edx
6cd451a2:	89 10                	mov    %edx,(%eax)
6cd451a4:	c7 40 0c 00 00 00 00 	movl   $0x0,0xc(%eax)
6cd451ab:	c9                   	leave
6cd451ac:	c3                   	ret
6cd451ad:	8d 76 00             	lea    0x0(%esi),%esi

6cd451b0 <_mstream_close>:
6cd451b0:	55                   	push   %ebp
6cd451b1:	89 e5                	mov    %esp,%ebp
6cd451b3:	53                   	push   %ebx
6cd451b4:	83 ec 14             	sub    $0x14,%esp
6cd451b7:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd451ba:	85 db                	test   %ebx,%ebx
6cd451bc:	74 32                	je     6cd451f0 <_mstream_close+0x40>
6cd451be:	8b 03                	mov    (%ebx),%eax
6cd451c0:	85 c0                	test   %eax,%eax
6cd451c2:	74 06                	je     6cd451ca <_mstream_close+0x1a>
6cd451c4:	f6 43 0c 03          	testb  $0x3,0xc(%ebx)
6cd451c8:	74 0e                	je     6cd451d8 <_mstream_close+0x28>
6cd451ca:	89 5d 08             	mov    %ebx,0x8(%ebp)
6cd451cd:	83 c4 14             	add    $0x14,%esp
6cd451d0:	5b                   	pop    %ebx
6cd451d1:	c9                   	leave
6cd451d2:	e9 e1 5d 00 00       	jmp    6cd4afb8 <_ruby_xfree>
6cd451d7:	90                   	nop
6cd451d8:	89 04 24             	mov    %eax,(%esp)
6cd451db:	e8 d8 5d 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd451e0:	89 5d 08             	mov    %ebx,0x8(%ebp)
6cd451e3:	83 c4 14             	add    $0x14,%esp
6cd451e6:	5b                   	pop    %ebx
6cd451e7:	c9                   	leave
6cd451e8:	e9 cb 5d 00 00       	jmp    6cd4afb8 <_ruby_xfree>
6cd451ed:	8d 76 00             	lea    0x0(%esi),%esi
6cd451f0:	83 c4 14             	add    $0x14,%esp
6cd451f3:	5b                   	pop    %ebx
6cd451f4:	c9                   	leave
6cd451f5:	c3                   	ret
6cd451f6:	66 90                	xchg   %ax,%ax

6cd451f8 <_mstream_close_nofree>:
6cd451f8:	55                   	push   %ebp
6cd451f9:	89 e5                	mov    %esp,%ebp
6cd451fb:	83 ec 08             	sub    $0x8,%esp
6cd451fe:	8b 45 08             	mov    0x8(%ebp),%eax
6cd45201:	85 c0                	test   %eax,%eax
6cd45203:	74 07                	je     6cd4520c <_mstream_close_nofree+0x14>
6cd45205:	c9                   	leave
6cd45206:	e9 ad 5d 00 00       	jmp    6cd4afb8 <_ruby_xfree>
6cd4520b:	90                   	nop
6cd4520c:	c9                   	leave
6cd4520d:	c3                   	ret
6cd4520e:	66 90                	xchg   %ax,%ax

6cd45210 <_mstream_write>:
6cd45210:	55                   	push   %ebp
6cd45211:	89 e5                	mov    %esp,%ebp
6cd45213:	57                   	push   %edi
6cd45214:	56                   	push   %esi
6cd45215:	53                   	push   %ebx
6cd45216:	83 ec 1c             	sub    $0x1c,%esp
6cd45219:	8b 75 08             	mov    0x8(%ebp),%esi
6cd4521c:	8b 5d 14             	mov    0x14(%ebp),%ebx
6cd4521f:	8b 7b 04             	mov    0x4(%ebx),%edi
6cd45222:	8b 45 10             	mov    0x10(%ebp),%eax
6cd45225:	0f af 45 0c          	imul   0xc(%ebp),%eax
6cd45229:	03 43 08             	add    0x8(%ebx),%eax
6cd4522c:	39 c7                	cmp    %eax,%edi
6cd4522e:	73 27                	jae    6cd45257 <_mstream_write+0x47>
6cd45230:	f6 43 0c 01          	testb  $0x1,0xc(%ebx)
6cd45234:	75 5a                	jne    6cd45290 <_mstream_write+0x80>
6cd45236:	81 c7 00 04 00 00    	add    $0x400,%edi
6cd4523c:	39 f8                	cmp    %edi,%eax
6cd4523e:	77 5c                	ja     6cd4529c <_mstream_write+0x8c>
6cd45240:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd45244:	8b 03                	mov    (%ebx),%eax
6cd45246:	89 04 24             	mov    %eax,(%esp)
6cd45249:	e8 c2 5d 00 00       	call   6cd4b010 <_ruby_xrealloc>
6cd4524e:	85 c0                	test   %eax,%eax
6cd45250:	74 3e                	je     6cd45290 <_mstream_write+0x80>
6cd45252:	89 03                	mov    %eax,(%ebx)
6cd45254:	89 7b 04             	mov    %edi,0x4(%ebx)
6cd45257:	8b 45 10             	mov    0x10(%ebp),%eax
6cd4525a:	85 c0                	test   %eax,%eax
6cd4525c:	74 32                	je     6cd45290 <_mstream_write+0x80>
6cd4525e:	8b 43 08             	mov    0x8(%ebx),%eax
6cd45261:	31 d2                	xor    %edx,%edx
6cd45263:	90                   	nop
6cd45264:	03 03                	add    (%ebx),%eax
6cd45266:	89 c7                	mov    %eax,%edi
6cd45268:	8b 4d 0c             	mov    0xc(%ebp),%ecx
6cd4526b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd4526d:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd45270:	03 43 08             	add    0x8(%ebx),%eax
6cd45273:	89 43 08             	mov    %eax,0x8(%ebx)
6cd45276:	42                   	inc    %edx
6cd45277:	39 55 10             	cmp    %edx,0x10(%ebp)
6cd4527a:	77 e8                	ja     6cd45264 <_mstream_write+0x54>
6cd4527c:	8b 45 10             	mov    0x10(%ebp),%eax
6cd4527f:	48                   	dec    %eax
6cd45280:	0f af 45 0c          	imul   0xc(%ebp),%eax
6cd45284:	03 45 0c             	add    0xc(%ebp),%eax
6cd45287:	83 c4 1c             	add    $0x1c,%esp
6cd4528a:	5b                   	pop    %ebx
6cd4528b:	5e                   	pop    %esi
6cd4528c:	5f                   	pop    %edi
6cd4528d:	c9                   	leave
6cd4528e:	c3                   	ret
6cd4528f:	90                   	nop
6cd45290:	31 c0                	xor    %eax,%eax
6cd45292:	83 c4 1c             	add    $0x1c,%esp
6cd45295:	5b                   	pop    %ebx
6cd45296:	5e                   	pop    %esi
6cd45297:	5f                   	pop    %edi
6cd45298:	c9                   	leave
6cd45299:	c3                   	ret
6cd4529a:	66 90                	xchg   %ax,%ax
6cd4529c:	25 00 fc ff ff       	and    $0xfffffc00,%eax
6cd452a1:	8d b8 00 04 00 00    	lea    0x400(%eax),%edi
6cd452a7:	eb 97                	jmp    6cd45240 <_mstream_write+0x30>
6cd452a9:	8d 76 00             	lea    0x0(%esi),%esi

6cd452ac <_mstream_read>:
6cd452ac:	55                   	push   %ebp
6cd452ad:	89 e5                	mov    %esp,%ebp
6cd452af:	57                   	push   %edi
6cd452b0:	56                   	push   %esi
6cd452b1:	53                   	push   %ebx
6cd452b2:	83 ec 08             	sub    $0x8,%esp
6cd452b5:	8b 55 0c             	mov    0xc(%ebp),%edx
6cd452b8:	8b 45 14             	mov    0x14(%ebp),%eax
6cd452bb:	8b 4d 10             	mov    0x10(%ebp),%ecx
6cd452be:	85 c9                	test   %ecx,%ecx
6cd452c0:	74 4e                	je     6cd45310 <_mstream_read+0x64>
6cd452c2:	8b 70 08             	mov    0x8(%eax),%esi
6cd452c5:	8d 0c 32             	lea    (%edx,%esi,1),%ecx
6cd452c8:	39 48 04             	cmp    %ecx,0x4(%eax)
6cd452cb:	72 43                	jb     6cd45310 <_mstream_read+0x64>
6cd452cd:	31 db                	xor    %ebx,%ebx
6cd452cf:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
6cd452d6:	eb 08                	jmp    6cd452e0 <_mstream_read+0x34>
6cd452d8:	8d 0c 16             	lea    (%esi,%edx,1),%ecx
6cd452db:	39 48 04             	cmp    %ecx,0x4(%eax)
6cd452de:	72 26                	jb     6cd45306 <_mstream_read+0x5a>
6cd452e0:	8b 4d 08             	mov    0x8(%ebp),%ecx
6cd452e3:	01 d9                	add    %ebx,%ecx
6cd452e5:	89 4d ec             	mov    %ecx,-0x14(%ebp)
6cd452e8:	03 30                	add    (%eax),%esi
6cd452ea:	89 cf                	mov    %ecx,%edi
6cd452ec:	89 d1                	mov    %edx,%ecx
6cd452ee:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd452f0:	8b 70 08             	mov    0x8(%eax),%esi
6cd452f3:	01 d6                	add    %edx,%esi
6cd452f5:	89 70 08             	mov    %esi,0x8(%eax)
6cd452f8:	8d 1c 1a             	lea    (%edx,%ebx,1),%ebx
6cd452fb:	ff 45 f0             	incl   -0x10(%ebp)
6cd452fe:	8b 4d f0             	mov    -0x10(%ebp),%ecx
6cd45301:	39 4d 10             	cmp    %ecx,0x10(%ebp)
6cd45304:	77 d2                	ja     6cd452d8 <_mstream_read+0x2c>
6cd45306:	89 d8                	mov    %ebx,%eax
6cd45308:	83 c4 08             	add    $0x8,%esp
6cd4530b:	5b                   	pop    %ebx
6cd4530c:	5e                   	pop    %esi
6cd4530d:	5f                   	pop    %edi
6cd4530e:	c9                   	leave
6cd4530f:	c3                   	ret
6cd45310:	31 c0                	xor    %eax,%eax
6cd45312:	eb f4                	jmp    6cd45308 <_mstream_read+0x5c>

6cd45314 <_mstream_skip>:
6cd45314:	55                   	push   %ebp
6cd45315:	89 e5                	mov    %esp,%ebp
6cd45317:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd4531a:	8b 55 08             	mov    0x8(%ebp),%edx
6cd4531d:	01 50 08             	add    %edx,0x8(%eax)
6cd45320:	c9                   	leave
6cd45321:	c3                   	ret
6cd45322:	66 90                	xchg   %ax,%ax

6cd45324 <_mstream_reopen>:
6cd45324:	55                   	push   %ebp
6cd45325:	89 e5                	mov    %esp,%ebp
6cd45327:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4532a:	c7 40 08 00 00 00 00 	movl   $0x0,0x8(%eax)
6cd45331:	c9                   	leave
6cd45332:	c3                   	ret
6cd45333:	90                   	nop

6cd45334 <_mstream_printf>:
6cd45334:	55                   	push   %ebp
6cd45335:	89 e5                	mov    %esp,%ebp
6cd45337:	57                   	push   %edi
6cd45338:	56                   	push   %esi
6cd45339:	53                   	push   %ebx
6cd4533a:	83 ec 1c             	sub    $0x1c,%esp
6cd4533d:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd45340:	8d 7d 10             	lea    0x10(%ebp),%edi
6cd45343:	8b 73 04             	mov    0x4(%ebx),%esi
6cd45346:	8b 53 08             	mov    0x8(%ebx),%edx
6cd45349:	8d 82 00 04 00 00    	lea    0x400(%edx),%eax
6cd4534f:	39 c6                	cmp    %eax,%esi
6cd45351:	73 06                	jae    6cd45359 <_mstream_printf+0x25>
6cd45353:	f6 43 0c 01          	testb  $0x1,0xc(%ebx)
6cd45357:	74 2b                	je     6cd45384 <_mstream_printf+0x50>
6cd45359:	8b 03                	mov    (%ebx),%eax
6cd4535b:	89 7c 24 0c          	mov    %edi,0xc(%esp)
6cd4535f:	8b 4d 0c             	mov    0xc(%ebp),%ecx
6cd45362:	89 4c 24 08          	mov    %ecx,0x8(%esp)
6cd45366:	29 d6                	sub    %edx,%esi
6cd45368:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4536c:	8d 14 10             	lea    (%eax,%edx,1),%edx
6cd4536f:	89 14 24             	mov    %edx,(%esp)
6cd45372:	e8 21 5d 00 00       	call   6cd4b098 <_rb_w32_vsnprintf>
6cd45377:	01 43 08             	add    %eax,0x8(%ebx)
6cd4537a:	83 c4 1c             	add    $0x1c,%esp
6cd4537d:	5b                   	pop    %ebx
6cd4537e:	5e                   	pop    %esi
6cd4537f:	5f                   	pop    %edi
6cd45380:	c9                   	leave
6cd45381:	c3                   	ret
6cd45382:	66 90                	xchg   %ax,%ax
6cd45384:	25 00 fc ff ff       	and    $0xfffffc00,%eax
6cd45389:	8d b0 00 04 00 00    	lea    0x400(%eax),%esi
6cd4538f:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd45393:	8b 03                	mov    (%ebx),%eax
6cd45395:	89 04 24             	mov    %eax,(%esp)
6cd45398:	e8 73 5c 00 00       	call   6cd4b010 <_ruby_xrealloc>
6cd4539d:	85 c0                	test   %eax,%eax
6cd4539f:	74 0b                	je     6cd453ac <_mstream_printf+0x78>
6cd453a1:	89 03                	mov    %eax,(%ebx)
6cd453a3:	89 73 04             	mov    %esi,0x4(%ebx)
6cd453a6:	8b 53 08             	mov    0x8(%ebx),%edx
6cd453a9:	eb b0                	jmp    6cd4535b <_mstream_printf+0x27>
6cd453ab:	90                   	nop
6cd453ac:	8b 73 04             	mov    0x4(%ebx),%esi
6cd453af:	8b 53 08             	mov    0x8(%ebx),%edx
6cd453b2:	eb a5                	jmp    6cd45359 <_mstream_printf+0x25>

6cd453b4 <_init_encode_flags>:
6cd453b4:	55                   	push   %ebp
6cd453b5:	89 e5                	mov    %esp,%ebp
6cd453b7:	c7 05 f0 5a d5 6c 01 	movl   $0x101,0x6cd55af0
6cd453be:	01 00 00 
6cd453c1:	c7 05 24 5b d5 6c 10 	movl   $0x10,0x6cd55b24
6cd453c8:	00 00 00 
6cd453cb:	c7 05 bc 5b d5 6c 03 	movl   $0x3,0x6cd55bbc
6cd453d2:	00 00 00 
6cd453d5:	c7 05 c0 5b d5 6c 11 	movl   $0x11,0x6cd55bc0
6cd453dc:	00 00 00 
6cd453df:	c7 05 c4 5b d5 6c 11 	movl   $0x11,0x6cd55bc4
6cd453e6:	00 00 00 
6cd453e9:	c7 05 48 5c d5 6c 00 	movl   $0x0,0x6cd55c48
6cd453f0:	00 00 00 
6cd453f3:	c7 05 4c 5c d5 6c 00 	movl   $0x0,0x6cd55c4c
6cd453fa:	00 00 00 
6cd453fd:	c7 05 50 5c d5 6c 00 	movl   $0x0,0x6cd55c50
6cd45404:	00 00 00 
6cd45407:	c7 05 54 5c d5 6c 00 	movl   $0x0,0x6cd55c54
6cd4540e:	00 00 00 
6cd45411:	c7 05 f4 5a d5 6c 11 	movl   $0x111,0x6cd55af4
6cd45418:	01 00 00 
6cd4541b:	c7 05 fc 5a d5 6c 11 	movl   $0x111,0x6cd55afc
6cd45422:	01 00 00 
6cd45425:	c7 05 f8 5a d5 6c 11 	movl   $0x111,0x6cd55af8
6cd4542c:	01 00 00 
6cd4542f:	c7 05 04 5b d5 6c 11 	movl   $0x411,0x6cd55b04
6cd45436:	04 00 00 
6cd45439:	c7 05 08 5b d5 6c 11 	movl   $0x411,0x6cd55b08
6cd45440:	04 00 00 
6cd45443:	c7 05 0c 5b d5 6c 11 	movl   $0x111,0x6cd55b0c
6cd4544a:	01 00 00 
6cd4544d:	c7 05 10 5b d5 6c 11 	movl   $0x111,0x6cd55b10
6cd45454:	01 00 00 
6cd45457:	c7 05 14 5b d5 6c 01 	movl   $0x1,0x6cd55b14
6cd4545e:	00 00 00 
6cd45461:	c7 05 18 5b d5 6c 01 	movl   $0x1,0x6cd55b18
6cd45468:	00 00 00 
6cd4546b:	c7 05 1c 5b d5 6c 00 	movl   $0x0,0x6cd55b1c
6cd45472:	00 00 00 
6cd45475:	c7 05 20 5b d5 6c 00 	movl   $0x0,0x6cd55b20
6cd4547c:	00 00 00 
6cd4547f:	c7 05 f4 5b d5 6c 01 	movl   $0x1,0x6cd55bf4
6cd45486:	00 00 00 
6cd45489:	c7 05 28 5b d5 6c 11 	movl   $0x111,0x6cd55b28
6cd45490:	01 00 00 
6cd45493:	c7 05 30 5b d5 6c 01 	movl   $0x101,0x6cd55b30
6cd4549a:	01 00 00 
6cd4549d:	c7 05 34 5b d5 6c 11 	movl   $0x11,0x6cd55b34
6cd454a4:	00 00 00 
6cd454a7:	c7 05 38 5b d5 6c 11 	movl   $0x11,0x6cd55b38
6cd454ae:	00 00 00 
6cd454b1:	c7 05 34 5c d5 6c 11 	movl   $0x11,0x6cd55c34
6cd454b8:	00 00 00 
6cd454bb:	c7 05 38 5c d5 6c 11 	movl   $0x11,0x6cd55c38
6cd454c2:	00 00 00 
6cd454c5:	c7 05 94 5b d5 6c 01 	movl   $0x1,0x6cd55b94
6cd454cc:	00 00 00 
6cd454cf:	c7 05 ec 5b d5 6c 11 	movl   $0x11,0x6cd55bec
6cd454d6:	00 00 00 
6cd454d9:	c7 05 f0 5b d5 6c 11 	movl   $0x11,0x6cd55bf0
6cd454e0:	00 00 00 
6cd454e3:	c7 05 7c 5c d5 6c 21 	movl   $0x121,0x6cd55c7c
6cd454ea:	01 00 00 
6cd454ed:	c7 05 74 5b d5 6c 21 	movl   $0x121,0x6cd55b74
6cd454f4:	01 00 00 
6cd454f7:	c7 05 80 5b d5 6c 00 	movl   $0x100,0x6cd55b80
6cd454fe:	01 00 00 
6cd45501:	c7 05 84 5b d5 6c 00 	movl   $0x100,0x6cd55b84
6cd45508:	01 00 00 
6cd4550b:	c7 05 64 5b d5 6c 21 	movl   $0x121,0x6cd55b64
6cd45512:	01 00 00 
6cd45515:	c7 05 68 5b d5 6c 11 	movl   $0x111,0x6cd55b68
6cd4551c:	01 00 00 
6cd4551f:	c7 05 6c 5b d5 6c 11 	movl   $0x11,0x6cd55b6c
6cd45526:	00 00 00 
6cd45529:	c7 05 40 5b d5 6c 11 	movl   $0x111,0x6cd55b40
6cd45530:	01 00 00 
6cd45533:	c7 05 44 5b d5 6c 12 	movl   $0x612,0x6cd55b44
6cd4553a:	06 00 00 
6cd4553d:	c7 05 48 5b d5 6c 12 	movl   $0x12,0x6cd55b48
6cd45544:	00 00 00 
6cd45547:	c7 05 4c 5b d5 6c 12 	movl   $0x12,0x6cd55b4c
6cd4554e:	00 00 00 
6cd45551:	c7 05 50 5b d5 6c 12 	movl   $0x512,0x6cd55b50
6cd45558:	05 00 00 
6cd4555b:	c7 05 54 5b d5 6c 12 	movl   $0x12,0x6cd55b54
6cd45562:	00 00 00 
6cd45565:	c7 05 58 5b d5 6c 12 	movl   $0x112,0x6cd55b58
6cd4556c:	01 00 00 
6cd4556f:	c7 05 5c 5b d5 6c 12 	movl   $0x12,0x6cd55b5c
6cd45576:	00 00 00 
6cd45579:	c7 05 a0 5b d5 6c 02 	movl   $0x2,0x6cd55ba0
6cd45580:	00 00 00 
6cd45583:	c7 05 a8 5b d5 6c 02 	movl   $0x2,0x6cd55ba8
6cd4558a:	00 00 00 
6cd4558d:	c7 05 a4 5b d5 6c 02 	movl   $0x502,0x6cd55ba4
6cd45594:	05 00 00 
6cd45597:	c7 05 ac 5b d5 6c 02 	movl   $0x2,0x6cd55bac
6cd4559e:	00 00 00 
6cd455a1:	c7 05 b0 5b d5 6c 02 	movl   $0x2,0x6cd55bb0
6cd455a8:	00 00 00 
6cd455ab:	c7 05 28 5c d5 6c 21 	movl   $0x21,0x6cd55c28
6cd455b2:	00 00 00 
6cd455b5:	c7 05 2c 5c d5 6c 20 	movl   $0x20,0x6cd55c2c
6cd455bc:	00 00 00 
6cd455bf:	c7 05 90 5b d5 6c 01 	movl   $0x1,0x6cd55b90
6cd455c6:	00 00 00 
6cd455c9:	c7 05 8c 5b d5 6c 00 	movl   $0x0,0x6cd55b8c
6cd455d0:	00 00 00 
6cd455d3:	c7 05 cc 5b d5 6c 03 	movl   $0x3,0x6cd55bcc
6cd455da:	00 00 00 
6cd455dd:	c7 05 dc 5b d5 6c 10 	movl   $0x10,0x6cd55bdc
6cd455e4:	00 00 00 
6cd455e7:	c7 05 d0 5b d5 6c 03 	movl   $0x103,0x6cd55bd0
6cd455ee:	01 00 00 
6cd455f1:	c7 05 d8 5b d5 6c 03 	movl   $0x103,0x6cd55bd8
6cd455f8:	01 00 00 
6cd455fb:	c7 05 e0 5b d5 6c 43 	movl   $0x143,0x6cd55be0
6cd45602:	01 00 00 
6cd45605:	c7 05 78 5c d5 6c 03 	movl   $0x103,0x6cd55c78
6cd4560c:	01 00 00 
6cd4560f:	c7 05 c8 5b d5 6c 03 	movl   $0x3,0x6cd55bc8
6cd45616:	00 00 00 
6cd45619:	c7 05 d4 5b d5 6c 03 	movl   $0x3,0x6cd55bd4
6cd45620:	00 00 00 
6cd45623:	c7 05 08 5c d5 6c 20 	movl   $0x120,0x6cd55c08
6cd4562a:	01 00 00 
6cd4562d:	c7 05 0c 5c d5 6c 21 	movl   $0x121,0x6cd55c0c
6cd45634:	01 00 00 
6cd45637:	c7 05 18 5c d5 6c 10 	movl   $0x10,0x6cd55c18
6cd4563e:	00 00 00 
6cd45641:	c7 05 10 5c d5 6c 11 	movl   $0x11,0x6cd55c10
6cd45648:	00 00 00 
6cd4564b:	c7 05 14 5c d5 6c 22 	movl   $0x22,0x6cd55c14
6cd45652:	00 00 00 
6cd45655:	c7 05 1c 5c d5 6c 11 	movl   $0x111,0x6cd55c1c
6cd4565c:	01 00 00 
6cd4565f:	c7 05 20 5c d5 6c 11 	movl   $0x11,0x6cd55c20
6cd45666:	00 00 00 
6cd45669:	c7 05 24 5c d5 6c 11 	movl   $0x11,0x6cd55c24
6cd45670:	00 00 00 
6cd45673:	c7 05 58 5c d5 6c 01 	movl   $0x1,0x6cd55c58
6cd4567a:	00 00 00 
6cd4567d:	c7 05 2c 5b d5 6c 11 	movl   $0x111,0x6cd55b2c
6cd45684:	01 00 00 
6cd45687:	c7 05 44 5c d5 6c 02 	movl   $0x2,0x6cd55c44
6cd4568e:	00 00 00 
6cd45691:	c7 05 70 5c d5 6c 33 	movl   $0x33,0x6cd55c70
6cd45698:	00 00 00 
6cd4569b:	c7 05 f8 5b d5 6c 01 	movl   $0x1,0x6cd55bf8
6cd456a2:	00 00 00 
6cd456a5:	c7 05 e4 5b d5 6c 43 	movl   $0x143,0x6cd55be4
6cd456ac:	01 00 00 
6cd456af:	c7 05 60 5b d5 6c 12 	movl   $0x12,0x6cd55b60
6cd456b6:	00 00 00 
6cd456b9:	c7 05 00 5c d5 6c 02 	movl   $0x602,0x6cd55c00
6cd456c0:	06 00 00 
6cd456c3:	c7 05 6c 5c d5 6c 00 	movl   $0x300,0x6cd55c6c
6cd456ca:	03 00 00 
6cd456cd:	c7 05 64 5c d5 6c 00 	movl   $0x600,0x6cd55c64
6cd456d4:	06 00 00 
6cd456d7:	c7 05 80 5c d5 6c 00 	movl   $0x0,0x6cd55c80
6cd456de:	00 00 00 
6cd456e1:	c7 05 60 5c d5 6c 00 	movl   $0x0,0x6cd55c60
6cd456e8:	00 00 00 
6cd456eb:	c7 05 00 5b d5 6c 10 	movl   $0x10,0x6cd55b00
6cd456f2:	00 00 00 
6cd456f5:	c7 05 04 5c d5 6c 10 	movl   $0x110,0x6cd55c04
6cd456fc:	01 00 00 
6cd456ff:	c7 05 98 5b d5 6c 01 	movl   $0x401,0x6cd55b98
6cd45706:	04 00 00 
6cd45709:	c7 05 3c 5c d5 6c 11 	movl   $0x611,0x6cd55c3c
6cd45710:	06 00 00 
6cd45713:	c7 05 40 5c d5 6c 11 	movl   $0x611,0x6cd55c40
6cd4571a:	06 00 00 
6cd4571d:	c7 05 78 5b d5 6c 20 	movl   $0x120,0x6cd55b78
6cd45724:	01 00 00 
6cd45727:	c7 05 7c 5b d5 6c 20 	movl   $0x20,0x6cd55b7c
6cd4572e:	00 00 00 
6cd45731:	c7 05 ec 5a d5 6c 35 	movl   $0x135,0x6cd55aec
6cd45738:	01 00 00 
6cd4573b:	c7 05 70 5b d5 6c 11 	movl   $0x211,0x6cd55b70
6cd45742:	02 00 00 
6cd45745:	c7 05 9c 5b d5 6c 02 	movl   $0x602,0x6cd55b9c
6cd4574c:	06 00 00 
6cd4574f:	c7 05 b4 5b d5 6c 40 	movl   $0x640,0x6cd55bb4
6cd45756:	06 00 00 
6cd45759:	c7 05 b8 5b d5 6c 40 	movl   $0x640,0x6cd55bb8
6cd45760:	06 00 00 
6cd45763:	c7 05 88 5b d5 6c 41 	movl   $0x141,0x6cd55b88
6cd4576a:	01 00 00 
6cd4576d:	c7 05 e0 5a d5 6c 12 	movl   $0x612,0x6cd55ae0
6cd45774:	06 00 00 
6cd45777:	c7 05 e4 5a d5 6c 21 	movl   $0x321,0x6cd55ae4
6cd4577e:	03 00 00 
6cd45781:	c7 05 e8 5a d5 6c 44 	movl   $0x444,0x6cd55ae8
6cd45788:	04 00 00 
6cd4578b:	c7 05 e8 5b d5 6c 11 	movl   $0x611,0x6cd55be8
6cd45792:	06 00 00 
6cd45795:	c7 05 74 5c d5 6c 34 	movl   $0x434,0x6cd55c74
6cd4579c:	04 00 00 
6cd4579f:	c7 05 fc 5b d5 6c 01 	movl   $0x1,0x6cd55bfc
6cd457a6:	00 00 00 
6cd457a9:	c7 05 3c 5b d5 6c 10 	movl   $0x10,0x6cd55b3c
6cd457b0:	00 00 00 
6cd457b3:	c7 05 30 5c d5 6c 03 	movl   $0x103,0x6cd55c30
6cd457ba:	01 00 00 
6cd457bd:	c7 05 5c 5c d5 6c 00 	movl   $0x100,0x6cd55c5c
6cd457c4:	01 00 00 
6cd457c7:	c7 05 68 5c d5 6c 00 	movl   $0x300,0x6cd55c68
6cd457ce:	03 00 00 
6cd457d1:	c9                   	leave
6cd457d2:	c3                   	ret
6cd457d3:	90                   	nop

6cd457d4 <__decode_char>:
6cd457d4:	55                   	push   %ebp
6cd457d5:	89 e5                	mov    %esp,%ebp
6cd457d7:	83 ec 28             	sub    $0x28,%esp
6cd457da:	c6 45 f4 00          	movb   $0x0,-0xc(%ebp)
6cd457de:	8b 45 08             	mov    0x8(%ebp),%eax
6cd457e1:	89 44 24 0c          	mov    %eax,0xc(%esp)
6cd457e5:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd457ec:	00 
6cd457ed:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd457f4:	00 
6cd457f5:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd457f8:	89 04 24             	mov    %eax,(%esp)
6cd457fb:	e8 ac fa ff ff       	call   6cd452ac <_mstream_read>
6cd45800:	48                   	dec    %eax
6cd45801:	74 0a                	je     6cd4580d <__decode_char+0x39>
6cd45803:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd4580a:	00 00 00 
6cd4580d:	8a 45 f4             	mov    -0xc(%ebp),%al
6cd45810:	c9                   	leave
6cd45811:	c3                   	ret
6cd45812:	66 90                	xchg   %ax,%ax

6cd45814 <__decode_long>:
6cd45814:	55                   	push   %ebp
6cd45815:	89 e5                	mov    %esp,%ebp
6cd45817:	83 ec 28             	sub    $0x28,%esp
6cd4581a:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4581d:	89 44 24 0c          	mov    %eax,0xc(%esp)
6cd45821:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45828:	00 
6cd45829:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45830:	00 
6cd45831:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd45834:	89 04 24             	mov    %eax,(%esp)
6cd45837:	e8 70 fa ff ff       	call   6cd452ac <_mstream_read>
6cd4583c:	83 f8 04             	cmp    $0x4,%eax
6cd4583f:	74 0f                	je     6cd45850 <__decode_long+0x3c>
6cd45841:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45848:	00 00 00 
6cd4584b:	31 c0                	xor    %eax,%eax
6cd4584d:	c9                   	leave
6cd4584e:	c3                   	ret
6cd4584f:	90                   	nop
6cd45850:	0f b6 4d f4          	movzbl -0xc(%ebp),%ecx
6cd45854:	0f b6 45 f5          	movzbl -0xb(%ebp),%eax
6cd45858:	c1 e0 08             	shl    $0x8,%eax
6cd4585b:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
6cd4585f:	c1 e2 10             	shl    $0x10,%edx
6cd45862:	09 d0                	or     %edx,%eax
6cd45864:	09 c8                	or     %ecx,%eax
6cd45866:	0f b6 55 f7          	movzbl -0x9(%ebp),%edx
6cd4586a:	c1 e2 18             	shl    $0x18,%edx
6cd4586d:	09 d0                	or     %edx,%eax
6cd4586f:	c9                   	leave
6cd45870:	c3                   	ret
6cd45871:	8d 76 00             	lea    0x0(%esi),%esi

6cd45874 <__decode_lstr>:
6cd45874:	55                   	push   %ebp
6cd45875:	89 e5                	mov    %esp,%ebp
6cd45877:	57                   	push   %edi
6cd45878:	56                   	push   %esi
6cd45879:	53                   	push   %ebx
6cd4587a:	83 ec 2c             	sub    $0x2c,%esp
6cd4587d:	8b 7d 08             	mov    0x8(%ebp),%edi
6cd45880:	8b 75 0c             	mov    0xc(%ebp),%esi
6cd45883:	89 74 24 0c          	mov    %esi,0xc(%esp)
6cd45887:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd4588e:	00 
6cd4588f:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45896:	00 
6cd45897:	8d 45 e4             	lea    -0x1c(%ebp),%eax
6cd4589a:	89 04 24             	mov    %eax,(%esp)
6cd4589d:	e8 0a fa ff ff       	call   6cd452ac <_mstream_read>
6cd458a2:	83 f8 04             	cmp    $0x4,%eax
6cd458a5:	74 1d                	je     6cd458c4 <__decode_lstr+0x50>
6cd458a7:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd458ae:	00 00 00 
6cd458b1:	c7 07 00 00 00 00    	movl   $0x0,(%edi)
6cd458b7:	31 db                	xor    %ebx,%ebx
6cd458b9:	89 d8                	mov    %ebx,%eax
6cd458bb:	83 c4 2c             	add    $0x2c,%esp
6cd458be:	5b                   	pop    %ebx
6cd458bf:	5e                   	pop    %esi
6cd458c0:	5f                   	pop    %edi
6cd458c1:	c9                   	leave
6cd458c2:	c3                   	ret
6cd458c3:	90                   	nop
6cd458c4:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
6cd458c8:	0f b6 45 e5          	movzbl -0x1b(%ebp),%eax
6cd458cc:	c1 e0 08             	shl    $0x8,%eax
6cd458cf:	0f b6 55 e6          	movzbl -0x1a(%ebp),%edx
6cd458d3:	c1 e2 10             	shl    $0x10,%edx
6cd458d6:	09 d0                	or     %edx,%eax
6cd458d8:	09 c8                	or     %ecx,%eax
6cd458da:	0f b6 55 e7          	movzbl -0x19(%ebp),%edx
6cd458de:	c1 e2 18             	shl    $0x18,%edx
6cd458e1:	09 d0                	or     %edx,%eax
6cd458e3:	89 07                	mov    %eax,(%edi)
6cd458e5:	85 c0                	test   %eax,%eax
6cd458e7:	74 4b                	je     6cd45934 <__decode_lstr+0xc0>
6cd458e9:	40                   	inc    %eax
6cd458ea:	89 04 24             	mov    %eax,(%esp)
6cd458ed:	e8 ce 56 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd458f2:	89 c3                	mov    %eax,%ebx
6cd458f4:	85 c0                	test   %eax,%eax
6cd458f6:	74 30                	je     6cd45928 <__decode_lstr+0xb4>
6cd458f8:	8b 3f                	mov    (%edi),%edi
6cd458fa:	47                   	inc    %edi
6cd458fb:	89 74 24 0c          	mov    %esi,0xc(%esp)
6cd458ff:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45906:	00 
6cd45907:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd4590b:	89 04 24             	mov    %eax,(%esp)
6cd4590e:	e8 99 f9 ff ff       	call   6cd452ac <_mstream_read>
6cd45913:	39 c7                	cmp    %eax,%edi
6cd45915:	74 a2                	je     6cd458b9 <__decode_lstr+0x45>
6cd45917:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd4591e:	00 00 00 
6cd45921:	31 db                	xor    %ebx,%ebx
6cd45923:	eb 94                	jmp    6cd458b9 <__decode_lstr+0x45>
6cd45925:	8d 76 00             	lea    0x0(%esi),%esi
6cd45928:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd4592f:	00 00 00 
6cd45932:	eb 85                	jmp    6cd458b9 <__decode_lstr+0x45>
6cd45934:	31 db                	xor    %ebx,%ebx
6cd45936:	eb 81                	jmp    6cd458b9 <__decode_lstr+0x45>

6cd45938 <__decode_str>:
6cd45938:	55                   	push   %ebp
6cd45939:	89 e5                	mov    %esp,%ebp
6cd4593b:	57                   	push   %edi
6cd4593c:	56                   	push   %esi
6cd4593d:	53                   	push   %ebx
6cd4593e:	83 ec 2c             	sub    $0x2c,%esp
6cd45941:	8b 75 08             	mov    0x8(%ebp),%esi
6cd45944:	89 74 24 0c          	mov    %esi,0xc(%esp)
6cd45948:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd4594f:	00 
6cd45950:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45957:	00 
6cd45958:	8d 45 e4             	lea    -0x1c(%ebp),%eax
6cd4595b:	89 04 24             	mov    %eax,(%esp)
6cd4595e:	e8 49 f9 ff ff       	call   6cd452ac <_mstream_read>
6cd45963:	83 f8 04             	cmp    $0x4,%eax
6cd45966:	74 18                	je     6cd45980 <__decode_str+0x48>
6cd45968:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd4596f:	00 00 00 
6cd45972:	31 db                	xor    %ebx,%ebx
6cd45974:	89 d8                	mov    %ebx,%eax
6cd45976:	83 c4 2c             	add    $0x2c,%esp
6cd45979:	5b                   	pop    %ebx
6cd4597a:	5e                   	pop    %esi
6cd4597b:	5f                   	pop    %edi
6cd4597c:	c9                   	leave
6cd4597d:	c3                   	ret
6cd4597e:	66 90                	xchg   %ax,%ax
6cd45980:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
6cd45984:	0f b6 45 e5          	movzbl -0x1b(%ebp),%eax
6cd45988:	c1 e0 08             	shl    $0x8,%eax
6cd4598b:	0f b6 55 e6          	movzbl -0x1a(%ebp),%edx
6cd4598f:	c1 e2 10             	shl    $0x10,%edx
6cd45992:	09 d0                	or     %edx,%eax
6cd45994:	09 c8                	or     %ecx,%eax
6cd45996:	0f b6 7d e7          	movzbl -0x19(%ebp),%edi
6cd4599a:	c1 e7 18             	shl    $0x18,%edi
6cd4599d:	09 c7                	or     %eax,%edi
6cd4599f:	74 43                	je     6cd459e4 <__decode_str+0xac>
6cd459a1:	47                   	inc    %edi
6cd459a2:	89 3c 24             	mov    %edi,(%esp)
6cd459a5:	e8 16 56 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd459aa:	89 c3                	mov    %eax,%ebx
6cd459ac:	85 c0                	test   %eax,%eax
6cd459ae:	74 28                	je     6cd459d8 <__decode_str+0xa0>
6cd459b0:	89 74 24 0c          	mov    %esi,0xc(%esp)
6cd459b4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd459bb:	00 
6cd459bc:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd459c0:	89 04 24             	mov    %eax,(%esp)
6cd459c3:	e8 e4 f8 ff ff       	call   6cd452ac <_mstream_read>
6cd459c8:	39 c7                	cmp    %eax,%edi
6cd459ca:	75 9c                	jne    6cd45968 <__decode_str+0x30>
6cd459cc:	89 d8                	mov    %ebx,%eax
6cd459ce:	83 c4 2c             	add    $0x2c,%esp
6cd459d1:	5b                   	pop    %ebx
6cd459d2:	5e                   	pop    %esi
6cd459d3:	5f                   	pop    %edi
6cd459d4:	c9                   	leave
6cd459d5:	c3                   	ret
6cd459d6:	66 90                	xchg   %ax,%ax
6cd459d8:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd459df:	00 00 00 
6cd459e2:	eb 90                	jmp    6cd45974 <__decode_str+0x3c>
6cd459e4:	31 db                	xor    %ebx,%ebx
6cd459e6:	eb 8c                	jmp    6cd45974 <__decode_str+0x3c>

6cd459e8 <__decode_lstr_noalloc>:
6cd459e8:	55                   	push   %ebp
6cd459e9:	89 e5                	mov    %esp,%ebp
6cd459eb:	56                   	push   %esi
6cd459ec:	53                   	push   %ebx
6cd459ed:	83 ec 20             	sub    $0x20,%esp
6cd459f0:	8b 75 08             	mov    0x8(%ebp),%esi
6cd459f3:	8b 5d 0c             	mov    0xc(%ebp),%ebx
6cd459f6:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd459fa:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45a01:	00 
6cd45a02:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45a09:	00 
6cd45a0a:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd45a0d:	89 04 24             	mov    %eax,(%esp)
6cd45a10:	e8 97 f8 ff ff       	call   6cd452ac <_mstream_read>
6cd45a15:	83 f8 04             	cmp    $0x4,%eax
6cd45a18:	74 1a                	je     6cd45a34 <__decode_lstr_noalloc+0x4c>
6cd45a1a:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45a21:	00 00 00 
6cd45a24:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
6cd45a2a:	31 c0                	xor    %eax,%eax
6cd45a2c:	83 c4 20             	add    $0x20,%esp
6cd45a2f:	5b                   	pop    %ebx
6cd45a30:	5e                   	pop    %esi
6cd45a31:	c9                   	leave
6cd45a32:	c3                   	ret
6cd45a33:	90                   	nop
6cd45a34:	0f b6 4d f4          	movzbl -0xc(%ebp),%ecx
6cd45a38:	0f b6 55 f5          	movzbl -0xb(%ebp),%edx
6cd45a3c:	c1 e2 08             	shl    $0x8,%edx
6cd45a3f:	0f b6 45 f6          	movzbl -0xa(%ebp),%eax
6cd45a43:	c1 e0 10             	shl    $0x10,%eax
6cd45a46:	09 c2                	or     %eax,%edx
6cd45a48:	09 ca                	or     %ecx,%edx
6cd45a4a:	0f b6 45 f7          	movzbl -0x9(%ebp),%eax
6cd45a4e:	c1 e0 18             	shl    $0x18,%eax
6cd45a51:	09 c2                	or     %eax,%edx
6cd45a53:	89 16                	mov    %edx,(%esi)
6cd45a55:	85 d2                	test   %edx,%edx
6cd45a57:	74 29                	je     6cd45a82 <__decode_lstr_noalloc+0x9a>
6cd45a59:	8b 43 08             	mov    0x8(%ebx),%eax
6cd45a5c:	8d 54 10 01          	lea    0x1(%eax,%edx,1),%edx
6cd45a60:	3b 53 04             	cmp    0x4(%ebx),%edx
6cd45a63:	77 0f                	ja     6cd45a74 <__decode_lstr_noalloc+0x8c>
6cd45a65:	03 03                	add    (%ebx),%eax
6cd45a67:	89 53 08             	mov    %edx,0x8(%ebx)
6cd45a6a:	83 c4 20             	add    $0x20,%esp
6cd45a6d:	5b                   	pop    %ebx
6cd45a6e:	5e                   	pop    %esi
6cd45a6f:	c9                   	leave
6cd45a70:	c3                   	ret
6cd45a71:	8d 76 00             	lea    0x0(%esi),%esi
6cd45a74:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45a7b:	00 00 00 
6cd45a7e:	31 c0                	xor    %eax,%eax
6cd45a80:	eb aa                	jmp    6cd45a2c <__decode_lstr_noalloc+0x44>
6cd45a82:	31 c0                	xor    %eax,%eax
6cd45a84:	eb a6                	jmp    6cd45a2c <__decode_lstr_noalloc+0x44>
6cd45a86:	66 90                	xchg   %ax,%ax

6cd45a88 <__decode_str_noalloc>:
6cd45a88:	55                   	push   %ebp
6cd45a89:	89 e5                	mov    %esp,%ebp
6cd45a8b:	53                   	push   %ebx
6cd45a8c:	83 ec 24             	sub    $0x24,%esp
6cd45a8f:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd45a92:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45a96:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45a9d:	00 
6cd45a9e:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45aa5:	00 
6cd45aa6:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd45aa9:	89 04 24             	mov    %eax,(%esp)
6cd45aac:	e8 fb f7 ff ff       	call   6cd452ac <_mstream_read>
6cd45ab1:	83 f8 04             	cmp    $0x4,%eax
6cd45ab4:	74 12                	je     6cd45ac8 <__decode_str_noalloc+0x40>
6cd45ab6:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45abd:	00 00 00 
6cd45ac0:	31 c0                	xor    %eax,%eax
6cd45ac2:	83 c4 24             	add    $0x24,%esp
6cd45ac5:	5b                   	pop    %ebx
6cd45ac6:	c9                   	leave
6cd45ac7:	c3                   	ret
6cd45ac8:	0f b6 4d f4          	movzbl -0xc(%ebp),%ecx
6cd45acc:	0f b6 45 f5          	movzbl -0xb(%ebp),%eax
6cd45ad0:	c1 e0 08             	shl    $0x8,%eax
6cd45ad3:	0f b6 55 f6          	movzbl -0xa(%ebp),%edx
6cd45ad7:	c1 e2 10             	shl    $0x10,%edx
6cd45ada:	09 d0                	or     %edx,%eax
6cd45adc:	09 c8                	or     %ecx,%eax
6cd45ade:	0f b6 55 f7          	movzbl -0x9(%ebp),%edx
6cd45ae2:	c1 e2 18             	shl    $0x18,%edx
6cd45ae5:	09 d0                	or     %edx,%eax
6cd45ae7:	74 19                	je     6cd45b02 <__decode_str_noalloc+0x7a>
6cd45ae9:	8b 4b 08             	mov    0x8(%ebx),%ecx
6cd45aec:	8d 54 01 01          	lea    0x1(%ecx,%eax,1),%edx
6cd45af0:	3b 53 04             	cmp    0x4(%ebx),%edx
6cd45af3:	77 c1                	ja     6cd45ab6 <__decode_str_noalloc+0x2e>
6cd45af5:	8b 03                	mov    (%ebx),%eax
6cd45af7:	01 c8                	add    %ecx,%eax
6cd45af9:	89 53 08             	mov    %edx,0x8(%ebx)
6cd45afc:	83 c4 24             	add    $0x24,%esp
6cd45aff:	5b                   	pop    %ebx
6cd45b00:	c9                   	leave
6cd45b01:	c3                   	ret
6cd45b02:	31 c0                	xor    %eax,%eax
6cd45b04:	eb bc                	jmp    6cd45ac2 <__decode_str_noalloc+0x3a>
6cd45b06:	66 90                	xchg   %ax,%ax

6cd45b08 <__decode_id>:
6cd45b08:	55                   	push   %ebp
6cd45b09:	89 e5                	mov    %esp,%ebp
6cd45b0b:	57                   	push   %edi
6cd45b0c:	56                   	push   %esi
6cd45b0d:	53                   	push   %ebx
6cd45b0e:	83 ec 3c             	sub    $0x3c,%esp
6cd45b11:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd45b14:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45b18:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45b1f:	00 
6cd45b20:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45b27:	00 
6cd45b28:	8d 75 e4             	lea    -0x1c(%ebp),%esi
6cd45b2b:	89 34 24             	mov    %esi,(%esp)
6cd45b2e:	e8 79 f7 ff ff       	call   6cd452ac <_mstream_read>
6cd45b33:	83 f8 04             	cmp    $0x4,%eax
6cd45b36:	74 44                	je     6cd45b7c <__decode_id+0x74>
6cd45b38:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45b3f:	00 00 00 
6cd45b42:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45b46:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45b4d:	00 
6cd45b4e:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45b55:	00 
6cd45b56:	89 34 24             	mov    %esi,(%esp)
6cd45b59:	e8 4e f7 ff ff       	call   6cd452ac <_mstream_read>
6cd45b5e:	83 f8 04             	cmp    $0x4,%eax
6cd45b61:	0f 84 8a 00 00 00    	je     6cd45bf1 <__decode_id+0xe9>
6cd45b67:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45b6e:	00 00 00 
6cd45b71:	31 c0                	xor    %eax,%eax
6cd45b73:	83 c4 3c             	add    $0x3c,%esp
6cd45b76:	5b                   	pop    %ebx
6cd45b77:	5e                   	pop    %esi
6cd45b78:	5f                   	pop    %edi
6cd45b79:	c9                   	leave
6cd45b7a:	c3                   	ret
6cd45b7b:	90                   	nop
6cd45b7c:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
6cd45b80:	0f b6 45 e5          	movzbl -0x1b(%ebp),%eax
6cd45b84:	c1 e0 08             	shl    $0x8,%eax
6cd45b87:	0f b6 55 e6          	movzbl -0x1a(%ebp),%edx
6cd45b8b:	c1 e2 10             	shl    $0x10,%edx
6cd45b8e:	09 d0                	or     %edx,%eax
6cd45b90:	09 c8                	or     %ecx,%eax
6cd45b92:	0f b6 55 e7          	movzbl -0x19(%ebp),%edx
6cd45b96:	c1 e2 18             	shl    $0x18,%edx
6cd45b99:	09 d0                	or     %edx,%eax
6cd45b9b:	74 a5                	je     6cd45b42 <__decode_id+0x3a>
6cd45b9d:	40                   	inc    %eax
6cd45b9e:	89 45 d4             	mov    %eax,-0x2c(%ebp)
6cd45ba1:	89 04 24             	mov    %eax,(%esp)
6cd45ba4:	e8 17 54 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd45ba9:	89 c7                	mov    %eax,%edi
6cd45bab:	85 c0                	test   %eax,%eax
6cd45bad:	74 65                	je     6cd45c14 <__decode_id+0x10c>
6cd45baf:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45bb3:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45bba:	00 
6cd45bbb:	8b 45 d4             	mov    -0x2c(%ebp),%eax
6cd45bbe:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd45bc2:	89 3c 24             	mov    %edi,(%esp)
6cd45bc5:	e8 e2 f6 ff ff       	call   6cd452ac <_mstream_read>
6cd45bca:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
6cd45bcd:	0f 85 65 ff ff ff    	jne    6cd45b38 <__decode_id+0x30>
6cd45bd3:	89 3c 24             	mov    %edi,(%esp)
6cd45bd6:	e8 cd 53 00 00       	call   6cd4afa8 <_rb_intern>
6cd45bdb:	89 3c 24             	mov    %edi,(%esp)
6cd45bde:	89 45 d0             	mov    %eax,-0x30(%ebp)
6cd45be1:	e8 d2 53 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd45be6:	8b 45 d0             	mov    -0x30(%ebp),%eax
6cd45be9:	83 c4 3c             	add    $0x3c,%esp
6cd45bec:	5b                   	pop    %ebx
6cd45bed:	5e                   	pop    %esi
6cd45bee:	5f                   	pop    %edi
6cd45bef:	c9                   	leave
6cd45bf0:	c3                   	ret
6cd45bf1:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
6cd45bf5:	0f b6 45 e5          	movzbl -0x1b(%ebp),%eax
6cd45bf9:	c1 e0 08             	shl    $0x8,%eax
6cd45bfc:	0f b6 55 e6          	movzbl -0x1a(%ebp),%edx
6cd45c00:	c1 e2 10             	shl    $0x10,%edx
6cd45c03:	09 d0                	or     %edx,%eax
6cd45c05:	09 c8                	or     %ecx,%eax
6cd45c07:	0f b6 55 e7          	movzbl -0x19(%ebp),%edx
6cd45c0b:	c1 e2 18             	shl    $0x18,%edx
6cd45c0e:	09 d0                	or     %edx,%eax
6cd45c10:	eb d7                	jmp    6cd45be9 <__decode_id+0xe1>
6cd45c12:	66 90                	xchg   %ax,%ax
6cd45c14:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd45c1b:	00 00 00 
6cd45c1e:	e9 1f ff ff ff       	jmp    6cd45b42 <__decode_id+0x3a>
6cd45c23:	90                   	nop

6cd45c24 <__decode_value>:
6cd45c24:	55                   	push   %ebp
6cd45c25:	89 e5                	mov    %esp,%ebp
6cd45c27:	57                   	push   %edi
6cd45c28:	56                   	push   %esi
6cd45c29:	53                   	push   %ebx
6cd45c2a:	83 ec 4c             	sub    $0x4c,%esp
6cd45c2d:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd45c30:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45c34:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45c3b:	00 
6cd45c3c:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45c43:	00 
6cd45c44:	8d 75 e0             	lea    -0x20(%ebp),%esi
6cd45c47:	89 34 24             	mov    %esi,(%esp)
6cd45c4a:	e8 5d f6 ff ff       	call   6cd452ac <_mstream_read>
6cd45c4f:	83 f8 04             	cmp    $0x4,%eax
6cd45c52:	74 1c                	je     6cd45c70 <__decode_value+0x4c>
6cd45c54:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45c5b:	00 00 00 
6cd45c5e:	ba 04 00 00 00       	mov    $0x4,%edx
6cd45c63:	89 d0                	mov    %edx,%eax
6cd45c65:	83 c4 4c             	add    $0x4c,%esp
6cd45c68:	5b                   	pop    %ebx
6cd45c69:	5e                   	pop    %esi
6cd45c6a:	5f                   	pop    %edi
6cd45c6b:	c9                   	leave
6cd45c6c:	c3                   	ret
6cd45c6d:	8d 76 00             	lea    0x0(%esi),%esi
6cd45c70:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd45c74:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd45c78:	c1 e0 08             	shl    $0x8,%eax
6cd45c7b:	0f b6 55 e2          	movzbl -0x1e(%ebp),%edx
6cd45c7f:	c1 e2 10             	shl    $0x10,%edx
6cd45c82:	09 d0                	or     %edx,%eax
6cd45c84:	09 c8                	or     %ecx,%eax
6cd45c86:	0f b6 55 e3          	movzbl -0x1d(%ebp),%edx
6cd45c8a:	c1 e2 18             	shl    $0x18,%edx
6cd45c8d:	09 d0                	or     %edx,%eax
6cd45c8f:	83 f8 3f             	cmp    $0x3f,%eax
6cd45c92:	76 08                	jbe    6cd45c9c <__decode_value+0x78>
6cd45c94:	ba 04 00 00 00       	mov    $0x4,%edx
6cd45c99:	eb c8                	jmp    6cd45c63 <__decode_value+0x3f>
6cd45c9b:	90                   	nop
6cd45c9c:	ff 24 85 cc 31 d5 6c 	jmp    *0x6cd531cc(,%eax,4)
6cd45ca3:	90                   	nop
6cd45ca4:	ba 06 00 00 00       	mov    $0x6,%edx
6cd45ca9:	eb b8                	jmp    6cd45c63 <__decode_value+0x3f>
6cd45cab:	90                   	nop
6cd45cac:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45cb0:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45cb7:	00 
6cd45cb8:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45cbf:	00 
6cd45cc0:	89 34 24             	mov    %esi,(%esp)
6cd45cc3:	e8 e4 f5 ff ff       	call   6cd452ac <_mstream_read>
6cd45cc8:	83 f8 04             	cmp    $0x4,%eax
6cd45ccb:	0f 84 93 05 00 00    	je     6cd46264 <__fu51__rb_cObject+0xb8>
6cd45cd1:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45cd8:	00 00 00 
6cd45cdb:	c7 04 24 c0 31 d5 6c 	movl   $0x6cd531c0,(%esp)
6cd45ce2:	e8 c1 52 00 00       	call   6cd4afa8 <_rb_intern>
6cd45ce7:	89 c2                	mov    %eax,%edx
6cd45ce9:	c1 e2 08             	shl    $0x8,%edx
6cd45cec:	83 ca 0e             	or     $0xe,%edx
6cd45cef:	e9 6f ff ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd45cf4:	ba 02 00 00 00       	mov    $0x2,%edx
6cd45cf9:	e9 65 ff ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd45cfe:	66 90                	xchg   %ax,%ax
6cd45d00:	e8 23 53 00 00       	call   6cd4b028 <_rb_newobj>
6cd45d05:	89 c2                	mov    %eax,%edx
6cd45d07:	c7 00 0d 00 00 00    	movl   $0xd,(%eax)
6cd45d0d:	a1                   	.byte 0xa1

6cd45d0e <__fu70__rb_cBignum>:
6cd45d0e:	9c                   	pushf
6cd45d0f:	73 d5                	jae    6cd45ce6 <__decode_value+0xc2>
6cd45d11:	6c                   	insb   (%dx),%es:(%edi)
6cd45d12:	89 42 04             	mov    %eax,0x4(%edx)
6cd45d15:	83                   	.byte 0x83
6cd45d16:	3d                   	.byte 0x3d

6cd45d17 <__fu54__ruby_safe_level>:
6cd45d17:	40                   	inc    %eax
6cd45d18:	74 d5                	je     6cd45cef <__decode_value+0xcb>
6cd45d1a:	6c                   	insb   (%dx),%es:(%edi)
6cd45d1b:	02 7e 16             	add    0x16(%esi),%bh
6cd45d1e:	f6 c2 03             	test   $0x3,%dl
6cd45d21:	75 11                	jne    6cd45d34 <__fu54__ruby_safe_level+0x1d>
6cd45d23:	f7 c2 fb ff ff ff    	test   $0xfffffffb,%edx
6cd45d29:	74 09                	je     6cd45d34 <__fu54__ruby_safe_level+0x1d>
6cd45d2b:	c7 02 0d 01 00 00    	movl   $0x10d,(%edx)
6cd45d31:	8d 76 00             	lea    0x0(%esi),%esi
6cd45d34:	c6 45 e7 00          	movb   $0x0,-0x19(%ebp)
6cd45d38:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45d3c:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45d43:	00 
6cd45d44:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd45d4b:	00 
6cd45d4c:	8d 45 e7             	lea    -0x19(%ebp),%eax
6cd45d4f:	89 04 24             	mov    %eax,(%esp)
6cd45d52:	89 55 bc             	mov    %edx,-0x44(%ebp)
6cd45d55:	e8 52 f5 ff ff       	call   6cd452ac <_mstream_read>
6cd45d5a:	48                   	dec    %eax
6cd45d5b:	8b 55 bc             	mov    -0x44(%ebp),%edx
6cd45d5e:	74 0a                	je     6cd45d6a <__fu54__ruby_safe_level+0x53>
6cd45d60:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45d67:	00 00 00 
6cd45d6a:	8a 45 e7             	mov    -0x19(%ebp),%al
6cd45d6d:	88 42 08             	mov    %al,0x8(%edx)
6cd45d70:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45d74:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45d7b:	00 
6cd45d7c:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45d83:	00 
6cd45d84:	89 34 24             	mov    %esi,(%esp)
6cd45d87:	89 55 bc             	mov    %edx,-0x44(%ebp)
6cd45d8a:	e8 1d f5 ff ff       	call   6cd452ac <_mstream_read>
6cd45d8f:	83 f8 04             	cmp    $0x4,%eax
6cd45d92:	8b 55 bc             	mov    -0x44(%ebp),%edx
6cd45d95:	0f 84 e5 06 00 00    	je     6cd46480 <__fu25__ruby_current_node+0xac>
6cd45d9b:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45da2:	00 00 00 
6cd45da5:	c7 42 0c 00 00 00 00 	movl   $0x0,0xc(%edx)
6cd45dac:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
6cd45db3:	e8 08 52 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd45db8:	8b 55 bc             	mov    -0x44(%ebp),%edx
6cd45dbb:	89 42 10             	mov    %eax,0x10(%edx)
6cd45dbe:	e9 a0 fe ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd45dc3:	90                   	nop
6cd45dc4:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45dc8:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45dcf:	00 
6cd45dd0:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45dd7:	00 
6cd45dd8:	89 34 24             	mov    %esi,(%esp)
6cd45ddb:	e8 cc f4 ff ff       	call   6cd452ac <_mstream_read>
6cd45de0:	83 f8 04             	cmp    $0x4,%eax
6cd45de3:	0f 84 4b 05 00 00    	je     6cd46334 <__fu51__rb_cObject+0x188>
6cd45de9:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45df0:	00 00 00 
6cd45df3:	31 d2                	xor    %edx,%edx
6cd45df5:	e9 69 fe ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd45dfa:	66 90                	xchg   %ax,%ax
6cd45dfc:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45e00:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45e07:	00 
6cd45e08:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45e0f:	00 
6cd45e10:	89 34 24             	mov    %esi,(%esp)
6cd45e13:	e8 94 f4 ff ff       	call   6cd452ac <_mstream_read>
6cd45e18:	83 f8 04             	cmp    $0x4,%eax
6cd45e1b:	0f 84 2f 06 00 00    	je     6cd46450 <__fu25__ruby_current_node+0x7c>
6cd45e21:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45e28:	00 00 00 
6cd45e2b:	c7 45 cc 00 00 00 00 	movl   $0x0,-0x34(%ebp)
6cd45e32:	31 ff                	xor    %edi,%edi
6cd45e34:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45e38:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45e3f:	00 
6cd45e40:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45e47:	00 
6cd45e48:	89 34 24             	mov    %esi,(%esp)
6cd45e4b:	e8 5c f4 ff ff       	call   6cd452ac <_mstream_read>
6cd45e50:	83 f8 04             	cmp    $0x4,%eax
6cd45e53:	0f 84 df 07 00 00    	je     6cd46638 <__fu25__ruby_current_node+0x264>
6cd45e59:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45e60:	00 00 00 
6cd45e63:	31 c9                	xor    %ecx,%ecx
6cd45e65:	31 d2                	xor    %edx,%edx
6cd45e67:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45e6b:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45e72:	00 
6cd45e73:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45e7a:	00 
6cd45e7b:	89 34 24             	mov    %esi,(%esp)
6cd45e7e:	89 55 bc             	mov    %edx,-0x44(%ebp)
6cd45e81:	89 4d b8             	mov    %ecx,-0x48(%ebp)
6cd45e84:	e8 23 f4 ff ff       	call   6cd452ac <_mstream_read>
6cd45e89:	83 f8 04             	cmp    $0x4,%eax
6cd45e8c:	8b 55 bc             	mov    -0x44(%ebp),%edx
6cd45e8f:	8b 4d b8             	mov    -0x48(%ebp),%ecx
6cd45e92:	0f 84 7c 07 00 00    	je     6cd46614 <__fu25__ruby_current_node+0x240>
6cd45e98:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45e9f:	00 00 00 
6cd45ea2:	31 c0                	xor    %eax,%eax
6cd45ea4:	8b 5d cc             	mov    -0x34(%ebp),%ebx
6cd45ea7:	85 db                	test   %ebx,%ebx
6cd45ea9:	0f 84 a5 06 00 00    	je     6cd46554 <__fu25__ruby_current_node+0x180>
6cd45eaf:	83 c8 20             	or     $0x20,%eax
6cd45eb2:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd45eb6:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd45eba:	89 14 24             	mov    %edx,(%esp)
6cd45ebd:	e8 de 51 00 00       	call   6cd4b0a0 <_rb_reg_new>
6cd45ec2:	89 c2                	mov    %eax,%edx
6cd45ec4:	e9 9a fd ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd45ec9:	8d 76 00             	lea    0x0(%esi),%esi
6cd45ecc:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45ed0:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45ed7:	00 
6cd45ed8:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45edf:	00 
6cd45ee0:	89 34 24             	mov    %esi,(%esp)
6cd45ee3:	e8 c4 f3 ff ff       	call   6cd452ac <_mstream_read>
6cd45ee8:	83 f8 04             	cmp    $0x4,%eax
6cd45eeb:	0f 84 67 04 00 00    	je     6cd46358 <__fu51__rb_cObject+0x1ac>
6cd45ef1:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45ef8:	00 00 00 
6cd45efb:	31 d2                	xor    %edx,%edx
6cd45efd:	c7 45 cc 00 00 00 00 	movl   $0x0,-0x34(%ebp)
6cd45f04:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd45f08:	8b 4d cc             	mov    -0x34(%ebp),%ecx
6cd45f0b:	89 0c 24             	mov    %ecx,(%esp)
6cd45f0e:	e8 95 51 00 00       	call   6cd4b0a8 <_rb_str_new>
6cd45f13:	89 c2                	mov    %eax,%edx
6cd45f15:	e9 49 fd ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd45f1a:	66 90                	xchg   %ax,%ax
6cd45f1c:	c6 45 e7 00          	movb   $0x0,-0x19(%ebp)
6cd45f20:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45f24:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45f2b:	00 
6cd45f2c:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd45f33:	00 
6cd45f34:	8d 45 e7             	lea    -0x19(%ebp),%eax
6cd45f37:	89 04 24             	mov    %eax,(%esp)
6cd45f3a:	e8 6d f3 ff ff       	call   6cd452ac <_mstream_read>
6cd45f3f:	48                   	dec    %eax
6cd45f40:	74 0a                	je     6cd45f4c <__fu54__ruby_safe_level+0x235>
6cd45f42:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45f49:	00 00 00 
6cd45f4c:	8a 45 e7             	mov    -0x19(%ebp),%al
6cd45f4f:	88 45 c8             	mov    %al,-0x38(%ebp)
6cd45f52:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45f56:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45f5d:	00 
6cd45f5e:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45f65:	00 
6cd45f66:	89 34 24             	mov    %esi,(%esp)
6cd45f69:	e8 3e f3 ff ff       	call   6cd452ac <_mstream_read>
6cd45f6e:	83 f8 04             	cmp    $0x4,%eax
6cd45f71:	0f 84 b1 04 00 00    	je     6cd46428 <__fu25__ruby_current_node+0x54>
6cd45f77:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45f7e:	00 00 00 
6cd45f81:	c7 45 cc 00 00 00 00 	movl   $0x0,-0x34(%ebp)
6cd45f88:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45f8c:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45f93:	00 
6cd45f94:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45f9b:	00 
6cd45f9c:	89 34 24             	mov    %esi,(%esp)
6cd45f9f:	e8 08 f3 ff ff       	call   6cd452ac <_mstream_read>
6cd45fa4:	83 f8 04             	cmp    $0x4,%eax
6cd45fa7:	0f 84 bb 05 00 00    	je     6cd46568 <__fu25__ruby_current_node+0x194>
6cd45fad:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45fb4:	00 00 00 
6cd45fb7:	31 ff                	xor    %edi,%edi
6cd45fb9:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd45fbd:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd45fc4:	00 
6cd45fc5:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd45fcc:	00 
6cd45fcd:	89 34 24             	mov    %esi,(%esp)
6cd45fd0:	e8 d7 f2 ff ff       	call   6cd452ac <_mstream_read>
6cd45fd5:	83 f8 04             	cmp    $0x4,%eax
6cd45fd8:	0f 84 12 06 00 00    	je     6cd465f0 <__fu25__ruby_current_node+0x21c>
6cd45fde:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd45fe5:	00 00 00 
6cd45fe8:	31 c0                	xor    %eax,%eax
6cd45fea:	8b 55 cc             	mov    -0x34(%ebp),%edx
6cd45fed:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd45ff1:	31 d2                	xor    %edx,%edx
6cd45ff3:	89 45 d0             	mov    %eax,-0x30(%ebp)
6cd45ff6:	89 55 d4             	mov    %edx,-0x2c(%ebp)
6cd45ff9:	df 6d d0             	fildll -0x30(%ebp)
6cd45ffc:	d9 05 5c 33 d5 6c    	flds   0x6cd5335c
6cd46002:	dc c9                	fmul   %st,%st(1)
6cd46004:	31 d2                	xor    %edx,%edx
6cd46006:	89 7d d0             	mov    %edi,-0x30(%ebp)
6cd46009:	89 55 d4             	mov    %edx,-0x2c(%ebp)
6cd4600c:	df 6d d0             	fildll -0x30(%ebp)
6cd4600f:	de c2                	faddp  %st,%st(2)
6cd46011:	de c9                	fmulp  %st,%st(1)
6cd46013:	dd 1c 24             	fstpl  (%esp)
6cd46016:	e8 b9 9d 00 00       	call   6cd4fdd4 <_ldexp>
6cd4601b:	80 7d c8 00          	cmpb   $0x0,-0x38(%ebp)
6cd4601f:	74 02                	je     6cd46023 <__fu54__ruby_safe_level+0x30c>
6cd46021:	d9 e0                	fchs
6cd46023:	dd 1c 24             	fstpl  (%esp)
6cd46026:	e8 85 50 00 00       	call   6cd4b0b0 <_rb_float_new>
6cd4602b:	89 c2                	mov    %eax,%edx
6cd4602d:	e9 31 fc ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd46032:	66 90                	xchg   %ax,%ax
6cd46034:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd46038:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd4603f:	00 
6cd46040:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd46047:	00 
6cd46048:	89 34 24             	mov    %esi,(%esp)
6cd4604b:	e8 5c f2 ff ff       	call   6cd452ac <_mstream_read>
6cd46050:	83 f8 04             	cmp    $0x4,%eax
6cd46053:	0f 84 ab 03 00 00    	je     6cd46404 <__fu25__ruby_current_node+0x30>
6cd46059:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd46060:	00 00 00 
6cd46063:	31 ff                	xor    %edi,%edi
6cd46065:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd46069:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd46070:	00 
6cd46071:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd46078:	00 
6cd46079:	89 34 24             	mov    %esi,(%esp)
6cd4607c:	e8 2b f2 ff ff       	call   6cd452ac <_mstream_read>
6cd46081:	83 f8 04             	cmp    $0x4,%eax
6cd46084:	0f 84 02 05 00 00    	je     6cd4658c <__fu25__ruby_current_node+0x1b8>
6cd4608a:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd46091:	00 00 00 
6cd46094:	31 f6                	xor    %esi,%esi
6cd46096:	89 34 24             	mov    %esi,(%esp)
6cd46099:	e8 0a 4f 00 00       	call   6cd4afa8 <_rb_intern>
6cd4609e:	89 c3                	mov    %eax,%ebx
6cd460a0:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd460a4:	a1                   	.byte 0xa1

6cd460a5 <__fu48__rb_cObject>:
6cd460a5:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd460aa:	04 24                	add    $0x24,%al
6cd460ac:	e8 b7 4f 00 00       	call   6cd4b068 <_rb_const_defined>
6cd460b1:	85 c0                	test   %eax,%eax
6cd460b3:	0f 84 8f 04 00 00    	je     6cd46548 <__fu25__ruby_current_node+0x174>
6cd460b9:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd460bd:	a1                   	.byte 0xa1

6cd460be <__fu49__rb_cObject>:
6cd460be:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd460c3:	04 24                	add    $0x24,%al
6cd460c5:	e8 16 4f 00 00       	call   6cd4afe0 <_rb_const_get>
6cd460ca:	89 c3                	mov    %eax,%ebx
6cd460cc:	a8 01                	test   $0x1,%al
6cd460ce:	0f 85 06 08 00 00    	jne    6cd468da <__fu25__ruby_current_node+0x506>
6cd460d4:	83 f8 04             	cmp    $0x4,%eax
6cd460d7:	0f 84 fd 07 00 00    	je     6cd468da <__fu25__ruby_current_node+0x506>
6cd460dd:	85 c0                	test   %eax,%eax
6cd460df:	0f 84 f5 07 00 00    	je     6cd468da <__fu25__ruby_current_node+0x506>
6cd460e5:	83 f8 02             	cmp    $0x2,%eax
6cd460e8:	0f 84 ec 07 00 00    	je     6cd468da <__fu25__ruby_current_node+0x506>
6cd460ee:	83 f8 06             	cmp    $0x6,%eax
6cd460f1:	0f 84 e3 07 00 00    	je     6cd468da <__fu25__ruby_current_node+0x506>
6cd460f7:	3c 0e                	cmp    $0xe,%al
6cd460f9:	0f 84 db 07 00 00    	je     6cd468da <__fu25__ruby_current_node+0x506>
6cd460ff:	8b 00                	mov    (%eax),%eax
6cd46101:	83 e0 3f             	and    $0x3f,%eax
6cd46104:	83 f8 03             	cmp    $0x3,%eax
6cd46107:	0f 85 cd 07 00 00    	jne    6cd468da <__fu25__ruby_current_node+0x506>
6cd4610d:	89 3b                	mov    %edi,(%ebx)
6cd4610f:	89 34 24             	mov    %esi,(%esp)
6cd46112:	e8 a1 4e 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd46117:	89 da                	mov    %ebx,%edx
6cd46119:	e9 45 fb ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd4611e:	66 90                	xchg   %ax,%ax
6cd46120:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd46124:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd4612b:	00 
6cd4612c:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd46133:	00 
6cd46134:	89 34 24             	mov    %esi,(%esp)
6cd46137:	e8 70 f1 ff ff       	call   6cd452ac <_mstream_read>
6cd4613c:	83 f8 04             	cmp    $0x4,%eax
6cd4613f:	74 0a                	je     6cd4614b <__fu49__rb_cObject+0x8d>
6cd46141:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd46148:	00 00 00 
6cd4614b:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd4614f:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd46156:	00 
6cd46157:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd4615e:	00 
6cd4615f:	89 34 24             	mov    %esi,(%esp)
6cd46162:	e8 45 f1 ff ff       	call   6cd452ac <_mstream_read>
6cd46167:	83 f8 04             	cmp    $0x4,%eax
6cd4616a:	0f 84 64 01 00 00    	je     6cd462d4 <__fu51__rb_cObject+0x128>
6cd46170:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd46177:	00 00 00 
6cd4617a:	c7 45 c0 00 00 00 00 	movl   $0x0,-0x40(%ebp)
6cd46181:	8b 55 c0             	mov    -0x40(%ebp),%edx
6cd46184:	89 14 24             	mov    %edx,(%esp)
6cd46187:	e8 1c 4e 00 00       	call   6cd4afa8 <_rb_intern>
6cd4618c:	89 c7                	mov    %eax,%edi
6cd4618e:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd46192:	a1                   	.byte 0xa1

6cd46193 <__fu50__rb_cObject>:
6cd46193:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd46198:	04 24                	add    $0x24,%al
6cd4619a:	e8 c9 4e 00 00       	call   6cd4b068 <_rb_const_defined>
6cd4619f:	85 c0                	test   %eax,%eax
6cd461a1:	0f 84 b1 00 00 00    	je     6cd46258 <__fu51__rb_cObject+0xac>
6cd461a7:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd461ab:	a1                   	.byte 0xa1

6cd461ac <__fu51__rb_cObject>:
6cd461ac:	a0 73 d5 6c 89       	mov    0x896cd573,%al
6cd461b1:	04 24                	add    $0x24,%al
6cd461b3:	e8 28 4e 00 00       	call   6cd4afe0 <_rb_const_get>
6cd461b8:	a8 01                	test   $0x1,%al
6cd461ba:	0f 85 07 07 00 00    	jne    6cd468c7 <__fu25__ruby_current_node+0x4f3>
6cd461c0:	83 f8 04             	cmp    $0x4,%eax
6cd461c3:	0f 84 fe 06 00 00    	je     6cd468c7 <__fu25__ruby_current_node+0x4f3>
6cd461c9:	85 c0                	test   %eax,%eax
6cd461cb:	0f 84 f6 06 00 00    	je     6cd468c7 <__fu25__ruby_current_node+0x4f3>
6cd461d1:	83 f8 02             	cmp    $0x2,%eax
6cd461d4:	0f 84 ed 06 00 00    	je     6cd468c7 <__fu25__ruby_current_node+0x4f3>
6cd461da:	83 f8 06             	cmp    $0x6,%eax
6cd461dd:	0f 84 e4 06 00 00    	je     6cd468c7 <__fu25__ruby_current_node+0x4f3>
6cd461e3:	3c 0e                	cmp    $0xe,%al
6cd461e5:	0f 84 dc 06 00 00    	je     6cd468c7 <__fu25__ruby_current_node+0x4f3>
6cd461eb:	8b 10                	mov    (%eax),%edx
6cd461ed:	83 e2 3f             	and    $0x3f,%edx
6cd461f0:	83 fa 03             	cmp    $0x3,%edx
6cd461f3:	0f 85 ce 06 00 00    	jne    6cd468c7 <__fu25__ruby_current_node+0x4f3>
6cd461f9:	89 04 24             	mov    %eax,(%esp)
6cd461fc:	e8 b7 4e 00 00       	call   6cd4b0b8 <_rb_obj_alloc>
6cd46201:	89 45 c8             	mov    %eax,-0x38(%ebp)
6cd46204:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd46208:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd4620f:	00 
6cd46210:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd46217:	00 
6cd46218:	89 34 24             	mov    %esi,(%esp)
6cd4621b:	e8 8c f0 ff ff       	call   6cd452ac <_mstream_read>
6cd46220:	83 f8 04             	cmp    $0x4,%eax
6cd46223:	0f 84 a7 04 00 00    	je     6cd466d0 <__fu25__ruby_current_node+0x2fc>
6cd46229:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd46230:	00 00 00 
6cd46233:	8b 45 c0             	mov    -0x40(%ebp),%eax
6cd46236:	89 04 24             	mov    %eax,(%esp)
6cd46239:	e8 7a 4d 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4623e:	8b 55 c8             	mov    -0x38(%ebp),%edx
6cd46241:	e9 1d fa ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd46246:	66 90                	xchg   %ax,%ax
6cd46248:	89 1c 24             	mov    %ebx,(%esp)
6cd4624b:	e8 a4 06 00 00       	call   6cd468f4 <__decode_node>
6cd46250:	89 c2                	mov    %eax,%edx
6cd46252:	e9 0c fa ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd46257:	90                   	nop
6cd46258:	c7 45 c8 04 00 00 00 	movl   $0x4,-0x38(%ebp)
6cd4625f:	eb d2                	jmp    6cd46233 <__fu51__rb_cObject+0x87>
6cd46261:	8d 76 00             	lea    0x0(%esi),%esi
6cd46264:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd46268:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd4626c:	c1 e0 08             	shl    $0x8,%eax
6cd4626f:	0f b6 55 e2          	movzbl -0x1e(%ebp),%edx
6cd46273:	c1 e2 10             	shl    $0x10,%edx
6cd46276:	09 d0                	or     %edx,%eax
6cd46278:	09 c8                	or     %ecx,%eax
6cd4627a:	0f b6 7d e3          	movzbl -0x1d(%ebp),%edi
6cd4627e:	c1 e7 18             	shl    $0x18,%edi
6cd46281:	09 c7                	or     %eax,%edi
6cd46283:	0f 84 52 fa ff ff    	je     6cd45cdb <__decode_value+0xb7>
6cd46289:	47                   	inc    %edi
6cd4628a:	89 3c 24             	mov    %edi,(%esp)
6cd4628d:	e8 2e 4d 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd46292:	89 c6                	mov    %eax,%esi
6cd46294:	85 c0                	test   %eax,%eax
6cd46296:	0f 84 e9 05 00 00    	je     6cd46885 <__fu25__ruby_current_node+0x4b1>
6cd4629c:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd462a0:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd462a7:	00 
6cd462a8:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd462ac:	89 04 24             	mov    %eax,(%esp)
6cd462af:	e8 f8 ef ff ff       	call   6cd452ac <_mstream_read>
6cd462b4:	39 c7                	cmp    %eax,%edi
6cd462b6:	0f 85 15 fa ff ff    	jne    6cd45cd1 <__decode_value+0xad>
6cd462bc:	89 34 24             	mov    %esi,(%esp)
6cd462bf:	e8 e4 4c 00 00       	call   6cd4afa8 <_rb_intern>
6cd462c4:	89 c3                	mov    %eax,%ebx
6cd462c6:	c1 e3 08             	shl    $0x8,%ebx
6cd462c9:	83 cb 0e             	or     $0xe,%ebx
6cd462cc:	e9 3e fe ff ff       	jmp    6cd4610f <__fu49__rb_cObject+0x51>
6cd462d1:	8d 76 00             	lea    0x0(%esi),%esi
6cd462d4:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd462d8:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd462dc:	c1 e0 08             	shl    $0x8,%eax
6cd462df:	0f b6 55 e2          	movzbl -0x1e(%ebp),%edx
6cd462e3:	c1 e2 10             	shl    $0x10,%edx
6cd462e6:	09 d0                	or     %edx,%eax
6cd462e8:	09 c8                	or     %ecx,%eax
6cd462ea:	0f b6 7d e3          	movzbl -0x1d(%ebp),%edi
6cd462ee:	c1 e7 18             	shl    $0x18,%edi
6cd462f1:	09 c7                	or     %eax,%edi
6cd462f3:	0f 84 b9 05 00 00    	je     6cd468b2 <__fu25__ruby_current_node+0x4de>
6cd462f9:	47                   	inc    %edi
6cd462fa:	89 3c 24             	mov    %edi,(%esp)
6cd462fd:	e8 be 4c 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd46302:	89 45 c0             	mov    %eax,-0x40(%ebp)
6cd46305:	85 c0                	test   %eax,%eax
6cd46307:	0f 84 96 05 00 00    	je     6cd468a3 <__fu25__ruby_current_node+0x4cf>
6cd4630d:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd46311:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd46318:	00 
6cd46319:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd4631d:	89 04 24             	mov    %eax,(%esp)
6cd46320:	e8 87 ef ff ff       	call   6cd452ac <_mstream_read>
6cd46325:	39 c7                	cmp    %eax,%edi
6cd46327:	0f 84 54 fe ff ff    	je     6cd46181 <__fu49__rb_cObject+0xc3>
6cd4632d:	e9 3e fe ff ff       	jmp    6cd46170 <__fu49__rb_cObject+0xb2>
6cd46332:	66 90                	xchg   %ax,%ax
6cd46334:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd46338:	0f b6 55 e1          	movzbl -0x1f(%ebp),%edx
6cd4633c:	c1 e2 08             	shl    $0x8,%edx
6cd4633f:	0f b6 45 e2          	movzbl -0x1e(%ebp),%eax
6cd46343:	c1 e0 10             	shl    $0x10,%eax
6cd46346:	09 c2                	or     %eax,%edx
6cd46348:	09 ca                	or     %ecx,%edx
6cd4634a:	0f b6 45 e3          	movzbl -0x1d(%ebp),%eax
6cd4634e:	c1 e0 18             	shl    $0x18,%eax
6cd46351:	09 c2                	or     %eax,%edx
6cd46353:	e9 0b f9 ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd46358:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd4635c:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd46360:	c1 e0 08             	shl    $0x8,%eax
6cd46363:	0f b6 55 e2          	movzbl -0x1e(%ebp),%edx
6cd46367:	c1 e2 10             	shl    $0x10,%edx
6cd4636a:	09 d0                	or     %edx,%eax
6cd4636c:	09 c8                	or     %ecx,%eax
6cd4636e:	0f b6 55 e3          	movzbl -0x1d(%ebp),%edx
6cd46372:	c1 e2 18             	shl    $0x18,%edx
6cd46375:	09 c2                	or     %eax,%edx
6cd46377:	0f 84 80 fb ff ff    	je     6cd45efd <__fu54__ruby_safe_level+0x1e6>
6cd4637d:	8d 7a 01             	lea    0x1(%edx),%edi
6cd46380:	89 3c 24             	mov    %edi,(%esp)
6cd46383:	89 55 bc             	mov    %edx,-0x44(%ebp)
6cd46386:	e8 35 4c 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd4638b:	89 c6                	mov    %eax,%esi
6cd4638d:	89 45 cc             	mov    %eax,-0x34(%ebp)
6cd46390:	85 c0                	test   %eax,%eax
6cd46392:	8b 55 bc             	mov    -0x44(%ebp),%edx
6cd46395:	0f 84 db 04 00 00    	je     6cd46876 <__fu25__ruby_current_node+0x4a2>
6cd4639b:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd4639f:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd463a6:	00 
6cd463a7:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd463ab:	89 04 24             	mov    %eax,(%esp)
6cd463ae:	89 55 bc             	mov    %edx,-0x44(%ebp)
6cd463b1:	e8 f6 ee ff ff       	call   6cd452ac <_mstream_read>
6cd463b6:	39 c7                	cmp    %eax,%edi
6cd463b8:	8b 55 bc             	mov    -0x44(%ebp),%edx
6cd463bb:	0f 85 90 04 00 00    	jne    6cd46851 <__fu25__ruby_current_node+0x47d>
6cd463c1:	bf c1 31 d5 6c       	mov    $0x6cd531c1,%edi
6cd463c6:	b9 09 00 00 00       	mov    $0x9,%ecx
6cd463cb:	f3 a6                	repz cmpsb %es:(%edi),%ds:(%esi)
6cd463cd:	0f 85 31 fb ff ff    	jne    6cd45f04 <__fu54__ruby_safe_level+0x1ed>
6cd463d3:	a1                   	.byte 0xa1

6cd463d4 <__fu25__ruby_current_node>:
6cd463d4:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd463d8:	85 c0                	test   %eax,%eax
6cd463da:	0f 84 80 04 00 00    	je     6cd46860 <__fu25__ruby_current_node+0x48c>
6cd463e0:	8b 50 04             	mov    0x4(%eax),%edx
6cd463e3:	31 c0                	xor    %eax,%eax
6cd463e5:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd463ea:	89 d7                	mov    %edx,%edi
6cd463ec:	f2 ae                	repnz scas %es:(%edi),%al
6cd463ee:	f7 d1                	not    %ecx
6cd463f0:	49                   	dec    %ecx
6cd463f1:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd463f5:	89 14 24             	mov    %edx,(%esp)
6cd463f8:	e8 ab 4c 00 00       	call   6cd4b0a8 <_rb_str_new>
6cd463fd:	89 c2                	mov    %eax,%edx
6cd463ff:	e9 5f f8 ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd46404:	0f b6 55 e0          	movzbl -0x20(%ebp),%edx
6cd46408:	0f b6 7d e1          	movzbl -0x1f(%ebp),%edi
6cd4640c:	c1 e7 08             	shl    $0x8,%edi
6cd4640f:	0f b6 45 e2          	movzbl -0x1e(%ebp),%eax
6cd46413:	c1 e0 10             	shl    $0x10,%eax
6cd46416:	09 c7                	or     %eax,%edi
6cd46418:	09 d7                	or     %edx,%edi
6cd4641a:	0f b6 45 e3          	movzbl -0x1d(%ebp),%eax
6cd4641e:	c1 e0 18             	shl    $0x18,%eax
6cd46421:	09 c7                	or     %eax,%edi
6cd46423:	e9 3d fc ff ff       	jmp    6cd46065 <__fu54__ruby_safe_level+0x34e>
6cd46428:	0f b6 55 e0          	movzbl -0x20(%ebp),%edx
6cd4642c:	0f b6 4d e1          	movzbl -0x1f(%ebp),%ecx
6cd46430:	c1 e1 08             	shl    $0x8,%ecx
6cd46433:	0f b6 45 e2          	movzbl -0x1e(%ebp),%eax
6cd46437:	c1 e0 10             	shl    $0x10,%eax
6cd4643a:	09 c1                	or     %eax,%ecx
6cd4643c:	09 d1                	or     %edx,%ecx
6cd4643e:	0f b6 45 e3          	movzbl -0x1d(%ebp),%eax
6cd46442:	c1 e0 18             	shl    $0x18,%eax
6cd46445:	09 c1                	or     %eax,%ecx
6cd46447:	89 4d cc             	mov    %ecx,-0x34(%ebp)
6cd4644a:	e9 39 fb ff ff       	jmp    6cd45f88 <__fu54__ruby_safe_level+0x271>
6cd4644f:	90                   	nop
6cd46450:	0f b6 55 e0          	movzbl -0x20(%ebp),%edx
6cd46454:	0f b6 7d e1          	movzbl -0x1f(%ebp),%edi
6cd46458:	c1 e7 08             	shl    $0x8,%edi
6cd4645b:	0f b6 45 e2          	movzbl -0x1e(%ebp),%eax
6cd4645f:	c1 e0 10             	shl    $0x10,%eax
6cd46462:	09 c7                	or     %eax,%edi
6cd46464:	09 d7                	or     %edx,%edi
6cd46466:	0f b6 45 e3          	movzbl -0x1d(%ebp),%eax
6cd4646a:	c1 e0 18             	shl    $0x18,%eax
6cd4646d:	09 c7                	or     %eax,%edi
6cd4646f:	89 fa                	mov    %edi,%edx
6cd46471:	81 e2 00 10 00 00    	and    $0x1000,%edx
6cd46477:	89 55 cc             	mov    %edx,-0x34(%ebp)
6cd4647a:	e9 b5 f9 ff ff       	jmp    6cd45e34 <__fu54__ruby_safe_level+0x11d>
6cd4647f:	90                   	nop
6cd46480:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd46484:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd46488:	c1 e0 08             	shl    $0x8,%eax
6cd4648b:	89 45 cc             	mov    %eax,-0x34(%ebp)
6cd4648e:	0f b6 45 e2          	movzbl -0x1e(%ebp),%eax
6cd46492:	c1 e0 10             	shl    $0x10,%eax
6cd46495:	09 45 cc             	or     %eax,-0x34(%ebp)
6cd46498:	09 4d cc             	or     %ecx,-0x34(%ebp)
6cd4649b:	0f b6 45 e3          	movzbl -0x1d(%ebp),%eax
6cd4649f:	c1 e0 18             	shl    $0x18,%eax
6cd464a2:	09 45 cc             	or     %eax,-0x34(%ebp)
6cd464a5:	8b 4d cc             	mov    -0x34(%ebp),%ecx
6cd464a8:	89 4a 0c             	mov    %ecx,0xc(%edx)
6cd464ab:	8d 04 8d 00 00 00 00 	lea    0x0(,%ecx,4),%eax
6cd464b2:	89 04 24             	mov    %eax,(%esp)
6cd464b5:	89 55 bc             	mov    %edx,-0x44(%ebp)
6cd464b8:	e8 03 4b 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd464bd:	8b 55 bc             	mov    -0x44(%ebp),%edx
6cd464c0:	89 42 10             	mov    %eax,0x10(%edx)
6cd464c3:	8b 4d cc             	mov    -0x34(%ebp),%ecx
6cd464c6:	85 c9                	test   %ecx,%ecx
6cd464c8:	0f 84 95 f7 ff ff    	je     6cd45c63 <__decode_value+0x3f>
6cd464ce:	31 ff                	xor    %edi,%edi
6cd464d0:	89 55 c4             	mov    %edx,-0x3c(%ebp)
6cd464d3:	89 5d c8             	mov    %ebx,-0x38(%ebp)
6cd464d6:	89 c3                	mov    %eax,%ebx
6cd464d8:	eb 17                	jmp    6cd464f1 <__fu25__ruby_current_node+0x11d>
6cd464da:	66 90                	xchg   %ax,%ax
6cd464dc:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd464e3:	00 00 00 
6cd464e6:	31 c0                	xor    %eax,%eax
6cd464e8:	89 04 bb             	mov    %eax,(%ebx,%edi,4)
6cd464eb:	47                   	inc    %edi
6cd464ec:	3b 7d cc             	cmp    -0x34(%ebp),%edi
6cd464ef:	73 4f                	jae    6cd46540 <__fu25__ruby_current_node+0x16c>
6cd464f1:	8b 45 c8             	mov    -0x38(%ebp),%eax
6cd464f4:	89 44 24 0c          	mov    %eax,0xc(%esp)
6cd464f8:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd464ff:	00 
6cd46500:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd46507:	00 
6cd46508:	89 34 24             	mov    %esi,(%esp)
6cd4650b:	e8 9c ed ff ff       	call   6cd452ac <_mstream_read>
6cd46510:	83 f8 04             	cmp    $0x4,%eax
6cd46513:	75 c7                	jne    6cd464dc <__fu25__ruby_current_node+0x108>
6cd46515:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd46519:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd4651d:	c1 e0 08             	shl    $0x8,%eax
6cd46520:	0f b6 55 e2          	movzbl -0x1e(%ebp),%edx
6cd46524:	c1 e2 10             	shl    $0x10,%edx
6cd46527:	09 d0                	or     %edx,%eax
6cd46529:	09 c8                	or     %ecx,%eax
6cd4652b:	0f b6 55 e3          	movzbl -0x1d(%ebp),%edx
6cd4652f:	c1 e2 18             	shl    $0x18,%edx
6cd46532:	09 d0                	or     %edx,%eax
6cd46534:	eb b2                	jmp    6cd464e8 <__fu25__ruby_current_node+0x114>
6cd46536:	66 90                	xchg   %ax,%ax
6cd46538:	31 d2                	xor    %edx,%edx
6cd4653a:	e9 24 f7 ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd4653f:	90                   	nop
6cd46540:	8b 55 c4             	mov    -0x3c(%ebp),%edx
6cd46543:	e9 1b f7 ff ff       	jmp    6cd45c63 <__decode_value+0x3f>
6cd46548:	bb 04 00 00 00       	mov    $0x4,%ebx
6cd4654d:	e9 bd fb ff ff       	jmp    6cd4610f <__fu49__rb_cObject+0x51>
6cd46552:	66 90                	xchg   %ax,%ax
6cd46554:	f7 c7 00 20 00 00    	test   $0x2000,%edi
6cd4655a:	0f 84 5c 01 00 00    	je     6cd466bc <__fu25__ruby_current_node+0x2e8>
6cd46560:	83 c8 30             	or     $0x30,%eax
6cd46563:	e9 4a f9 ff ff       	jmp    6cd45eb2 <__fu54__ruby_safe_level+0x19b>
6cd46568:	0f b6 55 e0          	movzbl -0x20(%ebp),%edx
6cd4656c:	0f b6 7d e1          	movzbl -0x1f(%ebp),%edi
6cd46570:	c1 e7 08             	shl    $0x8,%edi
6cd46573:	0f b6 45 e2          	movzbl -0x1e(%ebp),%eax
6cd46577:	c1 e0 10             	shl    $0x10,%eax
6cd4657a:	09 c7                	or     %eax,%edi
6cd4657c:	09 d7                	or     %edx,%edi
6cd4657e:	0f b6 45 e3          	movzbl -0x1d(%ebp),%eax
6cd46582:	c1 e0 18             	shl    $0x18,%eax
6cd46585:	09 c7                	or     %eax,%edi
6cd46587:	e9 2d fa ff ff       	jmp    6cd45fb9 <__fu54__ruby_safe_level+0x2a2>
6cd4658c:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd46590:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd46594:	c1 e0 08             	shl    $0x8,%eax
6cd46597:	0f b6 55 e2          	movzbl -0x1e(%ebp),%edx
6cd4659b:	c1 e2 10             	shl    $0x10,%edx
6cd4659e:	09 d0                	or     %edx,%eax
6cd465a0:	09 c8                	or     %ecx,%eax
6cd465a2:	0f b6 55 e3          	movzbl -0x1d(%ebp),%edx
6cd465a6:	c1 e2 18             	shl    $0x18,%edx
6cd465a9:	09 d0                	or     %edx,%eax
6cd465ab:	0f 84 39 03 00 00    	je     6cd468ea <__fu25__ruby_current_node+0x516>
6cd465b1:	40                   	inc    %eax
6cd465b2:	89 45 cc             	mov    %eax,-0x34(%ebp)
6cd465b5:	89 04 24             	mov    %eax,(%esp)
6cd465b8:	e8 03 4a 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd465bd:	89 c6                	mov    %eax,%esi
6cd465bf:	85 c0                	test   %eax,%eax
6cd465c1:	0f 84 cd 02 00 00    	je     6cd46894 <__fu25__ruby_current_node+0x4c0>
6cd465c7:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd465cb:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd465d2:	00 
6cd465d3:	8b 55 cc             	mov    -0x34(%ebp),%edx
6cd465d6:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd465da:	89 04 24             	mov    %eax,(%esp)
6cd465dd:	e8 ca ec ff ff       	call   6cd452ac <_mstream_read>
6cd465e2:	39 45 cc             	cmp    %eax,-0x34(%ebp)
6cd465e5:	0f 84 ab fa ff ff    	je     6cd46096 <__fu54__ruby_safe_level+0x37f>
6cd465eb:	e9 9a fa ff ff       	jmp    6cd4608a <__fu54__ruby_safe_level+0x373>
6cd465f0:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd465f4:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd465f8:	c1 e0 08             	shl    $0x8,%eax
6cd465fb:	0f b6 55 e2          	movzbl -0x1e(%ebp),%edx
6cd465ff:	c1 e2 10             	shl    $0x10,%edx
6cd46602:	09 d0                	or     %edx,%eax
6cd46604:	09 c8                	or     %ecx,%eax
6cd46606:	0f b6 55 e3          	movzbl -0x1d(%ebp),%edx
6cd4660a:	c1 e2 18             	shl    $0x18,%edx
6cd4660d:	09 d0                	or     %edx,%eax
6cd4660f:	e9 d6 f9 ff ff       	jmp    6cd45fea <__fu54__ruby_safe_level+0x2d3>
6cd46614:	0f b6 75 e0          	movzbl -0x20(%ebp),%esi
6cd46618:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd4661c:	c1 e0 08             	shl    $0x8,%eax
6cd4661f:	0f b6 5d e2          	movzbl -0x1e(%ebp),%ebx
6cd46623:	c1 e3 10             	shl    $0x10,%ebx
6cd46626:	09 d8                	or     %ebx,%eax
6cd46628:	09 f0                	or     %esi,%eax
6cd4662a:	0f b6 5d e3          	movzbl -0x1d(%ebp),%ebx
6cd4662e:	c1 e3 18             	shl    $0x18,%ebx
6cd46631:	09 d8                	or     %ebx,%eax
6cd46633:	e9 6c f8 ff ff       	jmp    6cd45ea4 <__fu54__ruby_safe_level+0x18d>
6cd46638:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd4663c:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd46640:	c1 e0 08             	shl    $0x8,%eax
6cd46643:	0f b6 55 e2          	movzbl -0x1e(%ebp),%edx
6cd46647:	c1 e2 10             	shl    $0x10,%edx
6cd4664a:	09 d0                	or     %edx,%eax
6cd4664c:	09 c8                	or     %ecx,%eax
6cd4664e:	0f b6 4d e3          	movzbl -0x1d(%ebp),%ecx
6cd46652:	c1 e1 18             	shl    $0x18,%ecx
6cd46655:	09 c1                	or     %eax,%ecx
6cd46657:	0f 84 61 02 00 00    	je     6cd468be <__fu25__ruby_current_node+0x4ea>
6cd4665d:	8d 41 01             	lea    0x1(%ecx),%eax
6cd46660:	89 45 c8             	mov    %eax,-0x38(%ebp)
6cd46663:	89 04 24             	mov    %eax,(%esp)
6cd46666:	89 4d b8             	mov    %ecx,-0x48(%ebp)
6cd46669:	e8 52 49 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd4666e:	89 c2                	mov    %eax,%edx
6cd46670:	85 c0                	test   %eax,%eax
6cd46672:	8b 4d b8             	mov    -0x48(%ebp),%ecx
6cd46675:	0f 84 ec 01 00 00    	je     6cd46867 <__fu25__ruby_current_node+0x493>
6cd4667b:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd4667f:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd46686:	00 
6cd46687:	8b 45 c8             	mov    -0x38(%ebp),%eax
6cd4668a:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4668e:	89 14 24             	mov    %edx,(%esp)
6cd46691:	89 55 bc             	mov    %edx,-0x44(%ebp)
6cd46694:	89 4d b8             	mov    %ecx,-0x48(%ebp)
6cd46697:	e8 10 ec ff ff       	call   6cd452ac <_mstream_read>
6cd4669c:	39 45 c8             	cmp    %eax,-0x38(%ebp)
6cd4669f:	8b 55 bc             	mov    -0x44(%ebp),%edx
6cd466a2:	8b 4d b8             	mov    -0x48(%ebp),%ecx
6cd466a5:	0f 84 bc f7 ff ff    	je     6cd45e67 <__fu54__ruby_safe_level+0x150>
6cd466ab:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd466b2:	00 00 00 
6cd466b5:	31 d2                	xor    %edx,%edx
6cd466b7:	e9 ab f7 ff ff       	jmp    6cd45e67 <__fu54__ruby_safe_level+0x150>
6cd466bc:	f7 c7 00 40 00 00    	test   $0x4000,%edi
6cd466c2:	0f 84 66 01 00 00    	je     6cd4682e <__fu25__ruby_current_node+0x45a>
6cd466c8:	83 c8 40             	or     $0x40,%eax
6cd466cb:	e9 e2 f7 ff ff       	jmp    6cd45eb2 <__fu54__ruby_safe_level+0x19b>
6cd466d0:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd466d4:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd466d8:	c1 e0 08             	shl    $0x8,%eax
6cd466db:	0f b6 55 e2          	movzbl -0x1e(%ebp),%edx
6cd466df:	c1 e2 10             	shl    $0x10,%edx
6cd466e2:	09 d0                	or     %edx,%eax
6cd466e4:	09 c8                	or     %ecx,%eax
6cd466e6:	0f b6 55 e3          	movzbl -0x1d(%ebp),%edx
6cd466ea:	c1 e2 18             	shl    $0x18,%edx
6cd466ed:	09 d0                	or     %edx,%eax
6cd466ef:	89 45 c4             	mov    %eax,-0x3c(%ebp)
6cd466f2:	0f 84 3b fb ff ff    	je     6cd46233 <__fu51__rb_cObject+0x87>
6cd466f8:	31 ff                	xor    %edi,%edi
6cd466fa:	eb 66                	jmp    6cd46762 <__fu25__ruby_current_node+0x38e>
6cd466fc:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd46703:	00 00 00 
6cd46706:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd4670a:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd46711:	00 
6cd46712:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd46719:	00 
6cd4671a:	89 34 24             	mov    %esi,(%esp)
6cd4671d:	e8 8a eb ff ff       	call   6cd452ac <_mstream_read>
6cd46722:	83 f8 04             	cmp    $0x4,%eax
6cd46725:	0f 84 df 00 00 00    	je     6cd4680a <__fu25__ruby_current_node+0x436>
6cd4672b:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd46732:	00 00 00 
6cd46735:	31 c0                	xor    %eax,%eax
6cd46737:	89 45 cc             	mov    %eax,-0x34(%ebp)
6cd4673a:	89 1c 24             	mov    %ebx,(%esp)
6cd4673d:	e8 e2 f4 ff ff       	call   6cd45c24 <__decode_value>
6cd46742:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd46746:	8b 55 cc             	mov    -0x34(%ebp),%edx
6cd46749:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4674d:	8b 4d c8             	mov    -0x38(%ebp),%ecx
6cd46750:	89 0c 24             	mov    %ecx,(%esp)
6cd46753:	e8 68 49 00 00       	call   6cd4b0c0 <_rb_ivar_set>
6cd46758:	47                   	inc    %edi
6cd46759:	3b 7d c4             	cmp    -0x3c(%ebp),%edi
6cd4675c:	0f 83 d1 fa ff ff    	jae    6cd46233 <__fu51__rb_cObject+0x87>
6cd46762:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd46766:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd4676d:	00 
6cd4676e:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd46775:	00 
6cd46776:	89 34 24             	mov    %esi,(%esp)
6cd46779:	e8 2e eb ff ff       	call   6cd452ac <_mstream_read>
6cd4677e:	83 f8 04             	cmp    $0x4,%eax
6cd46781:	0f 85 75 ff ff ff    	jne    6cd466fc <__fu25__ruby_current_node+0x328>
6cd46787:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd4678b:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd4678f:	c1 e0 08             	shl    $0x8,%eax
6cd46792:	0f b6 55 e2          	movzbl -0x1e(%ebp),%edx
6cd46796:	c1 e2 10             	shl    $0x10,%edx
6cd46799:	09 d0                	or     %edx,%eax
6cd4679b:	09 c8                	or     %ecx,%eax
6cd4679d:	0f b6 55 e3          	movzbl -0x1d(%ebp),%edx
6cd467a1:	c1 e2 18             	shl    $0x18,%edx
6cd467a4:	09 d0                	or     %edx,%eax
6cd467a6:	0f 84 5a ff ff ff    	je     6cd46706 <__fu25__ruby_current_node+0x332>
6cd467ac:	40                   	inc    %eax
6cd467ad:	89 45 cc             	mov    %eax,-0x34(%ebp)
6cd467b0:	89 04 24             	mov    %eax,(%esp)
6cd467b3:	e8 08 48 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd467b8:	89 c2                	mov    %eax,%edx
6cd467ba:	85 c0                	test   %eax,%eax
6cd467bc:	0f 84 80 00 00 00    	je     6cd46842 <__fu25__ruby_current_node+0x46e>
6cd467c2:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd467c6:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd467cd:	00 
6cd467ce:	8b 45 cc             	mov    -0x34(%ebp),%eax
6cd467d1:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd467d5:	89 14 24             	mov    %edx,(%esp)
6cd467d8:	89 55 bc             	mov    %edx,-0x44(%ebp)
6cd467db:	e8 cc ea ff ff       	call   6cd452ac <_mstream_read>
6cd467e0:	39 45 cc             	cmp    %eax,-0x34(%ebp)
6cd467e3:	8b 55 bc             	mov    -0x44(%ebp),%edx
6cd467e6:	0f 85 10 ff ff ff    	jne    6cd466fc <__fu25__ruby_current_node+0x328>
6cd467ec:	89 14 24             	mov    %edx,(%esp)
6cd467ef:	89 55 bc             	mov    %edx,-0x44(%ebp)
6cd467f2:	e8 b1 47 00 00       	call   6cd4afa8 <_rb_intern>
6cd467f7:	89 45 cc             	mov    %eax,-0x34(%ebp)
6cd467fa:	8b 55 bc             	mov    -0x44(%ebp),%edx
6cd467fd:	89 14 24             	mov    %edx,(%esp)
6cd46800:	e8 b3 47 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd46805:	e9 30 ff ff ff       	jmp    6cd4673a <__fu25__ruby_current_node+0x366>
6cd4680a:	0f b6 4d e0          	movzbl -0x20(%ebp),%ecx
6cd4680e:	0f b6 45 e1          	movzbl -0x1f(%ebp),%eax
6cd46812:	c1 e0 08             	shl    $0x8,%eax
6cd46815:	0f b6 55 e2          	movzbl -0x1e(%ebp),%edx
6cd46819:	c1 e2 10             	shl    $0x10,%edx
6cd4681c:	09 d0                	or     %edx,%eax
6cd4681e:	09 c8                	or     %ecx,%eax
6cd46820:	0f b6 55 e3          	movzbl -0x1d(%ebp),%edx
6cd46824:	c1 e2 18             	shl    $0x18,%edx
6cd46827:	09 d0                	or     %edx,%eax
6cd46829:	e9 09 ff ff ff       	jmp    6cd46737 <__fu25__ruby_current_node+0x363>
6cd4682e:	81 e7 00 80 00 00    	and    $0x8000,%edi
6cd46834:	0f 84 78 f6 ff ff    	je     6cd45eb2 <__fu54__ruby_safe_level+0x19b>
6cd4683a:	83 c8 10             	or     $0x10,%eax
6cd4683d:	e9 70 f6 ff ff       	jmp    6cd45eb2 <__fu54__ruby_safe_level+0x19b>
6cd46842:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd46849:	00 00 00 
6cd4684c:	e9 b5 fe ff ff       	jmp    6cd46706 <__fu25__ruby_current_node+0x332>
6cd46851:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd46858:	00 00 00 
6cd4685b:	e9 9d f6 ff ff       	jmp    6cd45efd <__fu54__ruby_safe_level+0x1e6>
6cd46860:	31 d2                	xor    %edx,%edx
6cd46862:	e9 7c fb ff ff       	jmp    6cd463e3 <__fu25__ruby_current_node+0xf>
6cd46867:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd4686e:	00 00 00 
6cd46871:	e9 f1 f5 ff ff       	jmp    6cd45e67 <__fu54__ruby_safe_level+0x150>
6cd46876:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd4687d:	00 00 00 
6cd46880:	e9 78 f6 ff ff       	jmp    6cd45efd <__fu54__ruby_safe_level+0x1e6>
6cd46885:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd4688c:	00 00 00 
6cd4688f:	e9 47 f4 ff ff       	jmp    6cd45cdb <__decode_value+0xb7>
6cd46894:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd4689b:	00 00 00 
6cd4689e:	e9 f3 f7 ff ff       	jmp    6cd46096 <__fu54__ruby_safe_level+0x37f>
6cd468a3:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd468aa:	00 00 00 
6cd468ad:	e9 cf f8 ff ff       	jmp    6cd46181 <__fu49__rb_cObject+0xc3>
6cd468b2:	c7 45 c0 00 00 00 00 	movl   $0x0,-0x40(%ebp)
6cd468b9:	e9 c3 f8 ff ff       	jmp    6cd46181 <__fu49__rb_cObject+0xc3>
6cd468be:	31 c9                	xor    %ecx,%ecx
6cd468c0:	31 d2                	xor    %edx,%edx
6cd468c2:	e9 a0 f5 ff ff       	jmp    6cd45e67 <__fu54__ruby_safe_level+0x150>
6cd468c7:	8b 4d c0             	mov    -0x40(%ebp),%ecx
6cd468ca:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd468ce:	c7 04 24 98 31 d5 6c 	movl   $0x6cd53198,(%esp)
6cd468d5:	e8 fe 46 00 00       	call   6cd4afd8 <_rb_fatal>
6cd468da:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd468de:	c7 04 24 98 31 d5 6c 	movl   $0x6cd53198,(%esp)
6cd468e5:	e8 ee 46 00 00       	call   6cd4afd8 <_rb_fatal>
6cd468ea:	31 f6                	xor    %esi,%esi
6cd468ec:	e9 a5 f7 ff ff       	jmp    6cd46096 <__fu54__ruby_safe_level+0x37f>
6cd468f1:	8d 76 00             	lea    0x0(%esi),%esi

6cd468f4 <__decode_node>:
6cd468f4:	55                   	push   %ebp
6cd468f5:	89 e5                	mov    %esp,%ebp
6cd468f7:	57                   	push   %edi
6cd468f8:	56                   	push   %esi
6cd468f9:	53                   	push   %ebx
6cd468fa:	83 ec 4c             	sub    $0x4c,%esp
6cd468fd:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd46900:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd46904:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd4690b:	00 
6cd4690c:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd46913:	00 
6cd46914:	8d 75 e4             	lea    -0x1c(%ebp),%esi
6cd46917:	89 34 24             	mov    %esi,(%esp)
6cd4691a:	e8 8d e9 ff ff       	call   6cd452ac <_mstream_read>
6cd4691f:	83 f8 04             	cmp    $0x4,%eax
6cd46922:	74 20                	je     6cd46944 <__decode_node+0x50>
6cd46924:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd4692b:	00 00 00 
6cd4692e:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd46933:	31 ff                	xor    %edi,%edi
6cd46935:	85 c0                	test   %eax,%eax
6cd46937:	75 5e                	jne    6cd46997 <__decode_node+0xa3>
6cd46939:	89 f8                	mov    %edi,%eax
6cd4693b:	83 c4 4c             	add    $0x4c,%esp
6cd4693e:	5b                   	pop    %ebx
6cd4693f:	5e                   	pop    %esi
6cd46940:	5f                   	pop    %edi
6cd46941:	c9                   	leave
6cd46942:	c3                   	ret
6cd46943:	90                   	nop
6cd46944:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
6cd46948:	0f b6 55 e5          	movzbl -0x1b(%ebp),%edx
6cd4694c:	c1 e2 08             	shl    $0x8,%edx
6cd4694f:	0f b6 45 e6          	movzbl -0x1a(%ebp),%eax
6cd46953:	c1 e0 10             	shl    $0x10,%eax
6cd46956:	09 c2                	or     %eax,%edx
6cd46958:	09 ca                	or     %ecx,%edx
6cd4695a:	0f b6 45 e7          	movzbl -0x19(%ebp),%eax
6cd4695e:	c1 e0 18             	shl    $0x18,%eax
6cd46961:	09 c2                	or     %eax,%edx
6cd46963:	83 fa 01             	cmp    $0x1,%edx
6cd46966:	75 0c                	jne    6cd46974 <__decode_node+0x80>
6cd46968:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd4696d:	bf 01 00 00 00       	mov    $0x1,%edi
6cd46972:	eb c1                	jmp    6cd46935 <__decode_node+0x41>
6cd46974:	83 fa ff             	cmp    $0xffffffff,%edx
6cd46977:	75 35                	jne    6cd469ae <__decode_node+0xba>
6cd46979:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd4697e:	bf ff ff ff ff       	mov    $0xffffffff,%edi
6cd46983:	eb b0                	jmp    6cd46935 <__decode_node+0x41>
6cd46985:	8d 76 00             	lea    0x0(%esi),%esi
6cd46988:	c7 05 e0 50 d5 6c 03 	movl   $0x3,0x6cd550e0
6cd4698f:	00 00 00 
6cd46992:	b8 03 00 00 00       	mov    $0x3,%eax
6cd46997:	8b 04 85 80 10 d5 6c 	mov    0x6cd51080(,%eax,4),%eax
6cd4699e:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd469a2:	c7 04 24 cc 32 d5 6c 	movl   $0x6cd532cc,(%esp)
6cd469a9:	e8 2a 46 00 00       	call   6cd4afd8 <_rb_fatal>
6cd469ae:	85 d2                	test   %edx,%edx
6cd469b0:	0f 84 78 ff ff ff    	je     6cd4692e <__decode_node+0x3a>
6cd469b6:	89 55 c0             	mov    %edx,-0x40(%ebp)
6cd469b9:	e8 6a 46 00 00       	call   6cd4b028 <_rb_newobj>
6cd469be:	89 c7                	mov    %eax,%edi
6cd469c0:	85 c0                	test   %eax,%eax
6cd469c2:	8b 55 c0             	mov    -0x40(%ebp),%edx
6cd469c5:	74 c1                	je     6cd46988 <__decode_node+0x94>
6cd469c7:	81 e2 ff ff ff 7f    	and    $0x7fffffff,%edx
6cd469cd:	89 55 d4             	mov    %edx,-0x2c(%ebp)
6cd469d0:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd469d4:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd469db:	00 
6cd469dc:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd469e3:	00 
6cd469e4:	89 34 24             	mov    %esi,(%esp)
6cd469e7:	e8 c0 e8 ff ff       	call   6cd452ac <_mstream_read>
6cd469ec:	83 f8 04             	cmp    $0x4,%eax
6cd469ef:	0f 84 c3 00 00 00    	je     6cd46ab8 <__fu26__ruby_current_node+0x2a>
6cd469f5:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd469fc:	00 00 00 
6cd469ff:	c7 45 d0 00 00 00 00 	movl   $0x0,-0x30(%ebp)
6cd46a06:	31 c0                	xor    %eax,%eax
6cd46a08:	89 07                	mov    %eax,(%edi)
6cd46a0a:	81 3d e4 50 d5 6c ff 	cmpl   $0xfff,0x6cd550e4
6cd46a11:	0f 00 00 
6cd46a14:	0f 84 d6 01 00 00    	je     6cd46bf0 <__fu26__ruby_current_node+0x162>
6cd46a1a:	8b 45 d4             	mov    -0x2c(%ebp),%eax
6cd46a1d:	83 e0 0f             	and    $0xf,%eax
6cd46a20:	83 f8 02             	cmp    $0x2,%eax
6cd46a23:	0f 84 db 01 00 00    	je     6cd46c04 <__fu26__ruby_current_node+0x176>
6cd46a29:	0f 87 6d 01 00 00    	ja     6cd46b9c <__fu26__ruby_current_node+0x10e>
6cd46a2f:	48                   	dec    %eax
6cd46a30:	0f 84 e3 01 00 00    	je     6cd46c19 <__fu26__ruby_current_node+0x18b>
6cd46a36:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd46a3b:	85 c0                	test   %eax,%eax
6cd46a3d:	0f 85 54 ff ff ff    	jne    6cd46997 <__decode_node+0xa3>
6cd46a43:	8b 45 d4             	mov    -0x2c(%ebp),%eax
6cd46a46:	25 f0 00 00 00       	and    $0xf0,%eax
6cd46a4b:	83 f8 20             	cmp    $0x20,%eax
6cd46a4e:	0f 84 04 02 00 00    	je     6cd46c58 <__fu26__ruby_current_node+0x1ca>
6cd46a54:	0f 87 ea 00 00 00    	ja     6cd46b44 <__fu26__ruby_current_node+0xb6>
6cd46a5a:	83 f8 10             	cmp    $0x10,%eax
6cd46a5d:	0f 84 e0 01 00 00    	je     6cd46c43 <__fu26__ruby_current_node+0x1b5>
6cd46a63:	8b 45 d4             	mov    -0x2c(%ebp),%eax
6cd46a66:	25 00 0f 00 00       	and    $0xf00,%eax
6cd46a6b:	3d 00 03 00 00       	cmp    $0x300,%eax
6cd46a70:	0f 84 06 02 00 00    	je     6cd46c7c <__fu26__ruby_current_node+0x1ee>
6cd46a76:	77 74                	ja     6cd46aec <__fu26__ruby_current_node+0x5e>
6cd46a78:	3d 00 01 00 00       	cmp    $0x100,%eax
6cd46a7d:	0f 84 16 02 00 00    	je     6cd46c99 <__fu26__ruby_current_node+0x20b>
6cd46a83:	3d 00 02 00 00       	cmp    $0x200,%eax
6cd46a88:	74 1b                	je     6cd46aa5 <__fu26__ruby_current_node+0x17>
6cd46a8a:	31 c0                	xor    %eax,%eax
6cd46a8c:	8b                   	.byte 0x8b
6cd46a8d:	15                   	.byte 0x15

6cd46a8e <__fu26__ruby_current_node>:
6cd46a8e:	28 74 d5 6c          	sub    %dh,0x6c(%ebp,%edx,8)
6cd46a92:	85 d2                	test   %edx,%edx
6cd46a94:	0f 84 6e 02 00 00    	je     6cd46d08 <__fu26__ruby_current_node+0x27a>
6cd46a9a:	8b 52 04             	mov    0x4(%edx),%edx
6cd46a9d:	89 57 04             	mov    %edx,0x4(%edi)
6cd46aa0:	e9 90 fe ff ff       	jmp    6cd46935 <__decode_node+0x41>
6cd46aa5:	89 1c 24             	mov    %ebx,(%esp)
6cd46aa8:	e8 5b f0 ff ff       	call   6cd45b08 <__decode_id>
6cd46aad:	89 47 10             	mov    %eax,0x10(%edi)
6cd46ab0:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd46ab5:	eb d5                	jmp    6cd46a8c <__decode_node+0x198>
6cd46ab7:	90                   	nop
6cd46ab8:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
6cd46abc:	0f b6 45 e5          	movzbl -0x1b(%ebp),%eax
6cd46ac0:	c1 e0 08             	shl    $0x8,%eax
6cd46ac3:	0f b6 55 e6          	movzbl -0x1a(%ebp),%edx
6cd46ac7:	c1 e2 10             	shl    $0x10,%edx
6cd46aca:	09 d0                	or     %edx,%eax
6cd46acc:	09 c8                	or     %ecx,%eax
6cd46ace:	0f b6 55 e7          	movzbl -0x19(%ebp),%edx
6cd46ad2:	c1 e2 18             	shl    $0x18,%edx
6cd46ad5:	09 d0                	or     %edx,%eax
6cd46ad7:	89 c2                	mov    %eax,%edx
6cd46ad9:	c1 ea 0b             	shr    $0xb,%edx
6cd46adc:	81 e2 ff 00 00 00    	and    $0xff,%edx
6cd46ae2:	89 55 d0             	mov    %edx,-0x30(%ebp)
6cd46ae5:	e9 1e ff ff ff       	jmp    6cd46a08 <__decode_node+0x114>
6cd46aea:	66 90                	xchg   %ax,%ax
6cd46aec:	3d 00 05 00 00       	cmp    $0x500,%eax
6cd46af1:	0f 84 92 01 00 00    	je     6cd46c89 <__fu26__ruby_current_node+0x1fb>
6cd46af7:	3d 00 06 00 00       	cmp    $0x600,%eax
6cd46afc:	74 07                	je     6cd46b05 <__fu26__ruby_current_node+0x77>
6cd46afe:	3d 00 04 00 00       	cmp    $0x400,%eax
6cd46b03:	75 85                	jne    6cd46a8a <__decode_node+0x196>
6cd46b05:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd46b09:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd46b10:	00 
6cd46b11:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd46b18:	00 
6cd46b19:	89 34 24             	mov    %esi,(%esp)
6cd46b1c:	e8 8b e7 ff ff       	call   6cd452ac <_mstream_read>
6cd46b21:	83 f8 04             	cmp    $0x4,%eax
6cd46b24:	0f 84 ba 01 00 00    	je     6cd46ce4 <__fu26__ruby_current_node+0x256>
6cd46b2a:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd46b31:	00 00 00 
6cd46b34:	31 c0                	xor    %eax,%eax
6cd46b36:	89 47 10             	mov    %eax,0x10(%edi)
6cd46b39:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd46b3e:	e9 49 ff ff ff       	jmp    6cd46a8c <__decode_node+0x198>
6cd46b43:	90                   	nop
6cd46b44:	83 f8 30             	cmp    $0x30,%eax
6cd46b47:	0f 84 20 01 00 00    	je     6cd46c6d <__fu26__ruby_current_node+0x1df>
6cd46b4d:	83 f8 40             	cmp    $0x40,%eax
6cd46b50:	0f 85 0d ff ff ff    	jne    6cd46a63 <__decode_node+0x16f>
6cd46b56:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd46b5a:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd46b61:	00 
6cd46b62:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd46b69:	00 
6cd46b6a:	89 34 24             	mov    %esi,(%esp)
6cd46b6d:	e8 3a e7 ff ff       	call   6cd452ac <_mstream_read>
6cd46b72:	83 f8 04             	cmp    $0x4,%eax
6cd46b75:	0f 84 94 01 00 00    	je     6cd46d0f <__fu26__ruby_current_node+0x281>
6cd46b7b:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd46b82:	00 00 00 
6cd46b85:	31 c0                	xor    %eax,%eax
6cd46b87:	89 47 0c             	mov    %eax,0xc(%edi)
6cd46b8a:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd46b8f:	85 c0                	test   %eax,%eax
6cd46b91:	0f 84 cc fe ff ff    	je     6cd46a63 <__decode_node+0x16f>
6cd46b97:	e9 fb fd ff ff       	jmp    6cd46997 <__decode_node+0xa3>
6cd46b9c:	83 f8 03             	cmp    $0x3,%eax
6cd46b9f:	0f 84 89 00 00 00    	je     6cd46c2e <__fu26__ruby_current_node+0x1a0>
6cd46ba5:	83 f8 05             	cmp    $0x5,%eax
6cd46ba8:	0f 85 88 fe ff ff    	jne    6cd46a36 <__decode_node+0x142>
6cd46bae:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd46bb2:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd46bb9:	00 
6cd46bba:	c7 44 24 04 04 00 00 	movl   $0x4,0x4(%esp)
6cd46bc1:	00 
6cd46bc2:	89 34 24             	mov    %esi,(%esp)
6cd46bc5:	e8 e2 e6 ff ff       	call   6cd452ac <_mstream_read>
6cd46bca:	83 f8 04             	cmp    $0x4,%eax
6cd46bcd:	0f 84 60 01 00 00    	je     6cd46d33 <__fu26__ruby_current_node+0x2a5>
6cd46bd3:	c7 05 e0 50 d5 6c 01 	movl   $0x1,0x6cd550e0
6cd46bda:	00 00 00 
6cd46bdd:	b8 01 00 00 00       	mov    $0x1,%eax
6cd46be2:	c7 47 08 00 00 00 00 	movl   $0x0,0x8(%edi)
6cd46be9:	e9 4d fe ff ff       	jmp    6cd46a3b <__decode_node+0x147>
6cd46bee:	66 90                	xchg   %ax,%ax
6cd46bf0:	8b 55 d0             	mov    -0x30(%ebp),%edx
6cd46bf3:	c1 e2 0c             	shl    $0xc,%edx
6cd46bf6:	25 ff 07 f0 ff       	and    $0xfff007ff,%eax
6cd46bfb:	09 c2                	or     %eax,%edx
6cd46bfd:	89 17                	mov    %edx,(%edi)
6cd46bff:	e9 16 fe ff ff       	jmp    6cd46a1a <__decode_node+0x126>
6cd46c04:	89 1c 24             	mov    %ebx,(%esp)
6cd46c07:	e8 fc ee ff ff       	call   6cd45b08 <__decode_id>
6cd46c0c:	89 47 08             	mov    %eax,0x8(%edi)
6cd46c0f:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd46c14:	e9 22 fe ff ff       	jmp    6cd46a3b <__decode_node+0x147>
6cd46c19:	89 1c 24             	mov    %ebx,(%esp)
6cd46c1c:	e8 d3 fc ff ff       	call   6cd468f4 <__decode_node>
6cd46c21:	89 47 08             	mov    %eax,0x8(%edi)
6cd46c24:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd46c29:	e9 0d fe ff ff       	jmp    6cd46a3b <__decode_node+0x147>
6cd46c2e:	89 1c 24             	mov    %ebx,(%esp)
6cd46c31:	e8 ee ef ff ff       	call   6cd45c24 <__decode_value>
6cd46c36:	89 47 08             	mov    %eax,0x8(%edi)
6cd46c39:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd46c3e:	e9 f8 fd ff ff       	jmp    6cd46a3b <__decode_node+0x147>
6cd46c43:	89 1c 24             	mov    %ebx,(%esp)
6cd46c46:	e8 a9 fc ff ff       	call   6cd468f4 <__decode_node>
6cd46c4b:	89 47 0c             	mov    %eax,0xc(%edi)
6cd46c4e:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd46c53:	e9 37 ff ff ff       	jmp    6cd46b8f <__fu26__ruby_current_node+0x101>
6cd46c58:	89 1c 24             	mov    %ebx,(%esp)
6cd46c5b:	e8 a8 ee ff ff       	call   6cd45b08 <__decode_id>
6cd46c60:	89 47 0c             	mov    %eax,0xc(%edi)
6cd46c63:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd46c68:	e9 22 ff ff ff       	jmp    6cd46b8f <__fu26__ruby_current_node+0x101>
6cd46c6d:	89 1c 24             	mov    %ebx,(%esp)
6cd46c70:	e8 af ef ff ff       	call   6cd45c24 <__decode_value>
6cd46c75:	e9 0d ff ff ff       	jmp    6cd46b87 <__fu26__ruby_current_node+0xf9>
6cd46c7a:	66 90                	xchg   %ax,%ax
6cd46c7c:	89 1c 24             	mov    %ebx,(%esp)
6cd46c7f:	e8 a0 ef ff ff       	call   6cd45c24 <__decode_value>
6cd46c84:	e9 ad fe ff ff       	jmp    6cd46b36 <__fu26__ruby_current_node+0xa8>
6cd46c89:	8b 47 08             	mov    0x8(%edi),%eax
6cd46c8c:	89 04 24             	mov    %eax,(%esp)
6cd46c8f:	e8 34 44 00 00       	call   6cd4b0c8 <_rb_global_entry>
6cd46c94:	e9 9d fe ff ff       	jmp    6cd46b36 <__fu26__ruby_current_node+0xa8>
6cd46c99:	89 1c 24             	mov    %ebx,(%esp)
6cd46c9c:	e8 53 fc ff ff       	call   6cd468f4 <__decode_node>
6cd46ca1:	89 47 10             	mov    %eax,0x10(%edi)
6cd46ca4:	83 3d 84 5c d5 6c 04 	cmpl   $0x4,0x6cd55c84
6cd46cab:	0f 86 88 fe ff ff    	jbe    6cd46b39 <__fu26__ruby_current_node+0xab>
6cd46cb1:	83 7d d0 2a          	cmpl   $0x2a,-0x30(%ebp)
6cd46cb5:	0f 85 7e fe ff ff    	jne    6cd46b39 <__fu26__ruby_current_node+0xab>
6cd46cbb:	eb 1e                	jmp    6cd46cdb <__fu26__ruby_current_node+0x24d>
6cd46cbd:	8d 76 00             	lea    0x0(%esi),%esi
6cd46cc0:	8b 10                	mov    (%eax),%edx
6cd46cc2:	c1 ea 0b             	shr    $0xb,%edx
6cd46cc5:	80 fa 2a             	cmp    $0x2a,%dl
6cd46cc8:	0f 85 6b fe ff ff    	jne    6cd46b39 <__fu26__ruby_current_node+0xab>
6cd46cce:	89 c6                	mov    %eax,%esi
6cd46cd0:	89 1c 24             	mov    %ebx,(%esp)
6cd46cd3:	e8 1c fc ff ff       	call   6cd468f4 <__decode_node>
6cd46cd8:	89 46 10             	mov    %eax,0x10(%esi)
6cd46cdb:	85 c0                	test   %eax,%eax
6cd46cdd:	75 e1                	jne    6cd46cc0 <__fu26__ruby_current_node+0x232>
6cd46cdf:	e9 55 fe ff ff       	jmp    6cd46b39 <__fu26__ruby_current_node+0xab>
6cd46ce4:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
6cd46ce8:	0f b6 45 e5          	movzbl -0x1b(%ebp),%eax
6cd46cec:	c1 e0 08             	shl    $0x8,%eax
6cd46cef:	0f b6 55 e6          	movzbl -0x1a(%ebp),%edx
6cd46cf3:	c1 e2 10             	shl    $0x10,%edx
6cd46cf6:	09 d0                	or     %edx,%eax
6cd46cf8:	09 c8                	or     %ecx,%eax
6cd46cfa:	0f b6 55 e7          	movzbl -0x19(%ebp),%edx
6cd46cfe:	c1 e2 18             	shl    $0x18,%edx
6cd46d01:	09 d0                	or     %edx,%eax
6cd46d03:	e9 2e fe ff ff       	jmp    6cd46b36 <__fu26__ruby_current_node+0xa8>
6cd46d08:	31 d2                	xor    %edx,%edx
6cd46d0a:	e9 8e fd ff ff       	jmp    6cd46a9d <__fu26__ruby_current_node+0xf>
6cd46d0f:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
6cd46d13:	0f b6 45 e5          	movzbl -0x1b(%ebp),%eax
6cd46d17:	c1 e0 08             	shl    $0x8,%eax
6cd46d1a:	0f b6 55 e6          	movzbl -0x1a(%ebp),%edx
6cd46d1e:	c1 e2 10             	shl    $0x10,%edx
6cd46d21:	09 d0                	or     %edx,%eax
6cd46d23:	09 c8                	or     %ecx,%eax
6cd46d25:	0f b6 55 e7          	movzbl -0x19(%ebp),%edx
6cd46d29:	c1 e2 18             	shl    $0x18,%edx
6cd46d2c:	09 d0                	or     %edx,%eax
6cd46d2e:	e9 54 fe ff ff       	jmp    6cd46b87 <__fu26__ruby_current_node+0xf9>
6cd46d33:	0f b6 4d e4          	movzbl -0x1c(%ebp),%ecx
6cd46d37:	0f b6 55 e5          	movzbl -0x1b(%ebp),%edx
6cd46d3b:	c1 e2 08             	shl    $0x8,%edx
6cd46d3e:	0f b6 45 e6          	movzbl -0x1a(%ebp),%eax
6cd46d42:	c1 e0 10             	shl    $0x10,%eax
6cd46d45:	09 c2                	or     %eax,%edx
6cd46d47:	09 ca                	or     %ecx,%edx
6cd46d49:	0f b6 45 e7          	movzbl -0x19(%ebp),%eax
6cd46d4d:	c1 e0 18             	shl    $0x18,%eax
6cd46d50:	09 c2                	or     %eax,%edx
6cd46d52:	89 55 cc             	mov    %edx,-0x34(%ebp)
6cd46d55:	74 74                	je     6cd46dcb <__fu26__ruby_current_node+0x33d>
6cd46d57:	8d 04 95 04 00 00 00 	lea    0x4(,%edx,4),%eax
6cd46d5e:	89 04 24             	mov    %eax,(%esp)
6cd46d61:	e8 5a 42 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd46d66:	89 47 08             	mov    %eax,0x8(%edi)
6cd46d69:	85 c0                	test   %eax,%eax
6cd46d6b:	0f 84 17 fc ff ff    	je     6cd46988 <__decode_node+0x94>
6cd46d71:	8b 55 cc             	mov    -0x34(%ebp),%edx
6cd46d74:	89 10                	mov    %edx,(%eax)
6cd46d76:	8b 47 08             	mov    0x8(%edi),%eax
6cd46d79:	c7 40 04 5f 00 00 00 	movl   $0x5f,0x4(%eax)
6cd46d80:	8b 47 08             	mov    0x8(%edi),%eax
6cd46d83:	c7 40 08 7e 00 00 00 	movl   $0x7e,0x8(%eax)
6cd46d8a:	83 fa 02             	cmp    $0x2,%edx
6cd46d8d:	0f 8e a3 fc ff ff    	jle    6cd46a36 <__decode_node+0x142>
6cd46d93:	b9 03 00 00 00       	mov    $0x3,%ecx
6cd46d98:	89 7d c8             	mov    %edi,-0x38(%ebp)
6cd46d9b:	89 cf                	mov    %ecx,%edi
6cd46d9d:	89 5d c4             	mov    %ebx,-0x3c(%ebp)
6cd46da0:	8d 1c bd 00 00 00 00 	lea    0x0(,%edi,4),%ebx
6cd46da7:	8b 45 c8             	mov    -0x38(%ebp),%eax
6cd46daa:	03 58 08             	add    0x8(%eax),%ebx
6cd46dad:	8b 55 c4             	mov    -0x3c(%ebp),%edx
6cd46db0:	89 14 24             	mov    %edx,(%esp)
6cd46db3:	e8 50 ed ff ff       	call   6cd45b08 <__decode_id>
6cd46db8:	89 03                	mov    %eax,(%ebx)
6cd46dba:	47                   	inc    %edi
6cd46dbb:	39 7d cc             	cmp    %edi,-0x34(%ebp)
6cd46dbe:	7d e0                	jge    6cd46da0 <__fu26__ruby_current_node+0x312>
6cd46dc0:	8b 7d c8             	mov    -0x38(%ebp),%edi
6cd46dc3:	8b 5d c4             	mov    -0x3c(%ebp),%ebx
6cd46dc6:	e9 6b fc ff ff       	jmp    6cd46a36 <__decode_node+0x142>
6cd46dcb:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd46dd0:	e9 0d fe ff ff       	jmp    6cd46be2 <__fu26__ruby_current_node+0x154>
6cd46dd5:	8d 76 00             	lea    0x0(%esi),%esi

6cd46dd8 <_decode_check>:
6cd46dd8:	55                   	push   %ebp
6cd46dd9:	89 e5                	mov    %esp,%ebp
6cd46ddb:	83 ec 18             	sub    $0x18,%esp
6cd46dde:	a1 e0 50 d5 6c       	mov    0x6cd550e0,%eax
6cd46de3:	85 c0                	test   %eax,%eax
6cd46de5:	75 02                	jne    6cd46de9 <_decode_check+0x11>
6cd46de7:	c9                   	leave
6cd46de8:	c3                   	ret
6cd46de9:	8b 04 85 80 10 d5 6c 	mov    0x6cd51080(,%eax,4),%eax
6cd46df0:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd46df4:	c7 04 24 cc 32 d5 6c 	movl   $0x6cd532cc,(%esp)
6cd46dfb:	e8 d8 41 00 00       	call   6cd4afd8 <_rb_fatal>

6cd46e00 <__base64_encodesize>:
6cd46e00:	55                   	push   %ebp
6cd46e01:	89 e5                	mov    %esp,%ebp
6cd46e03:	8b 55 08             	mov    0x8(%ebp),%edx
6cd46e06:	4a                   	dec    %edx
6cd46e07:	b9 ab aa aa aa       	mov    $0xaaaaaaab,%ecx
6cd46e0c:	89 d0                	mov    %edx,%eax
6cd46e0e:	f7 e1                	mul    %ecx
6cd46e10:	d1 ea                	shr    %edx
6cd46e12:	8d 04 95 04 00 00 00 	lea    0x4(,%edx,4),%eax
6cd46e19:	c9                   	leave
6cd46e1a:	c3                   	ret
6cd46e1b:	90                   	nop

6cd46e1c <__base64_decodesize>:
6cd46e1c:	55                   	push   %ebp
6cd46e1d:	89 e5                	mov    %esp,%ebp
6cd46e1f:	8b 45 08             	mov    0x8(%ebp),%eax
6cd46e22:	c1 e8 02             	shr    $0x2,%eax
6cd46e25:	8d 04 40             	lea    (%eax,%eax,2),%eax
6cd46e28:	c9                   	leave
6cd46e29:	c3                   	ret
6cd46e2a:	66 90                	xchg   %ax,%ax

6cd46e2c <__base64_encode>:
6cd46e2c:	55                   	push   %ebp
6cd46e2d:	89 e5                	mov    %esp,%ebp
6cd46e2f:	57                   	push   %edi
6cd46e30:	56                   	push   %esi
6cd46e31:	53                   	push   %ebx
6cd46e32:	83 ec 2c             	sub    $0x2c,%esp
6cd46e35:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd46e38:	8b 4d 0c             	mov    0xc(%ebp),%ecx
6cd46e3b:	ba ab aa aa aa       	mov    $0xaaaaaaab,%edx
6cd46e40:	8b 45 10             	mov    0x10(%ebp),%eax
6cd46e43:	f7 e2                	mul    %edx
6cd46e45:	d1 ea                	shr    %edx
6cd46e47:	8d 14 52             	lea    (%edx,%edx,2),%edx
6cd46e4a:	89 55 d0             	mov    %edx,-0x30(%ebp)
6cd46e4d:	89 d0                	mov    %edx,%eax
6cd46e4f:	2b 45 10             	sub    0x10(%ebp),%eax
6cd46e52:	83 c0 03             	add    $0x3,%eax
6cd46e55:	89 45 cc             	mov    %eax,-0x34(%ebp)
6cd46e58:	85 d2                	test   %edx,%edx
6cd46e5a:	0f 84 02 02 00 00    	je     6cd47062 <__base64_encode+0x236>
6cd46e60:	31 c0                	xor    %eax,%eax
6cd46e62:	31 d2                	xor    %edx,%edx
6cd46e64:	89 5d c8             	mov    %ebx,-0x38(%ebp)
6cd46e67:	90                   	nop
6cd46e68:	8b 5d c8             	mov    -0x38(%ebp),%ebx
6cd46e6b:	0f b6 34 13          	movzbl (%ebx,%edx,1),%esi
6cd46e6f:	8a 5c 13 01          	mov    0x1(%ebx,%edx,1),%bl
6cd46e73:	88 5d e4             	mov    %bl,-0x1c(%ebp)
6cd46e76:	8b 5d c8             	mov    -0x38(%ebp),%ebx
6cd46e79:	8a 5c 13 02          	mov    0x2(%ebx,%edx,1),%bl
6cd46e7d:	88 5d d4             	mov    %bl,-0x2c(%ebp)
6cd46e80:	89 f3                	mov    %esi,%ebx
6cd46e82:	c0 eb 02             	shr    $0x2,%bl
6cd46e85:	89 df                	mov    %ebx,%edi
6cd46e87:	81 e7 ff 00 00 00    	and    $0xff,%edi
6cd46e8d:	8a 9f c0 35 d5 6c    	mov    0x6cd535c0(%edi),%bl
6cd46e93:	88 1c 01             	mov    %bl,(%ecx,%eax,1)
6cd46e96:	83 e6 03             	and    $0x3,%esi
6cd46e99:	c1 e6 04             	shl    $0x4,%esi
6cd46e9c:	8a 5d e4             	mov    -0x1c(%ebp),%bl
6cd46e9f:	c0 eb 04             	shr    $0x4,%bl
6cd46ea2:	89 df                	mov    %ebx,%edi
6cd46ea4:	81 e7 ff 00 00 00    	and    $0xff,%edi
6cd46eaa:	09 fe                	or     %edi,%esi
6cd46eac:	0f b6 b6 c0 35 d5 6c 	movzbl 0x6cd535c0(%esi),%esi
6cd46eb3:	89 f3                	mov    %esi,%ebx
6cd46eb5:	88 5c 01 01          	mov    %bl,0x1(%ecx,%eax,1)
6cd46eb9:	8a 5d e4             	mov    -0x1c(%ebp),%bl
6cd46ebc:	83 e3 0f             	and    $0xf,%ebx
6cd46ebf:	89 de                	mov    %ebx,%esi
6cd46ec1:	c1 e6 02             	shl    $0x2,%esi
6cd46ec4:	8a 5d d4             	mov    -0x2c(%ebp),%bl
6cd46ec7:	c0 eb 06             	shr    $0x6,%bl
6cd46eca:	89 df                	mov    %ebx,%edi
6cd46ecc:	81 e7 ff 00 00 00    	and    $0xff,%edi
6cd46ed2:	09 fe                	or     %edi,%esi
6cd46ed4:	0f b6 b6 c0 35 d5 6c 	movzbl 0x6cd535c0(%esi),%esi
6cd46edb:	89 f3                	mov    %esi,%ebx
6cd46edd:	88 5c 01 02          	mov    %bl,0x2(%ecx,%eax,1)
6cd46ee1:	8a 5d d4             	mov    -0x2c(%ebp),%bl
6cd46ee4:	83 e3 3f             	and    $0x3f,%ebx
6cd46ee7:	0f b6 b3 c0 35 d5 6c 	movzbl 0x6cd535c0(%ebx),%esi
6cd46eee:	89 f3                	mov    %esi,%ebx
6cd46ef0:	88 5c 01 03          	mov    %bl,0x3(%ecx,%eax,1)
6cd46ef4:	83 c2 03             	add    $0x3,%edx
6cd46ef7:	83 c0 04             	add    $0x4,%eax
6cd46efa:	39 55 d0             	cmp    %edx,-0x30(%ebp)
6cd46efd:	0f 87 65 ff ff ff    	ja     6cd46e68 <__base64_encode+0x3c>
6cd46f03:	8b 5d c8             	mov    -0x38(%ebp),%ebx
6cd46f06:	39 55 10             	cmp    %edx,0x10(%ebp)
6cd46f09:	76 58                	jbe    6cd46f63 <__base64_encode+0x137>
6cd46f0b:	0f b6 3c 13          	movzbl (%ebx,%edx,1),%edi
6cd46f0f:	8d 72 01             	lea    0x1(%edx),%esi
6cd46f12:	39 75 10             	cmp    %esi,0x10(%ebp)
6cd46f15:	0f 87 f5 00 00 00    	ja     6cd47010 <__base64_encode+0x1e4>
6cd46f1b:	31 f6                	xor    %esi,%esi
6cd46f1d:	31 db                	xor    %ebx,%ebx
6cd46f1f:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
6cd46f26:	89 fa                	mov    %edi,%edx
6cd46f28:	c0 ea 02             	shr    $0x2,%dl
6cd46f2b:	0f b6 d2             	movzbl %dl,%edx
6cd46f2e:	8a 92 c0 35 d5 6c    	mov    0x6cd535c0(%edx),%dl
6cd46f34:	88 14 01             	mov    %dl,(%ecx,%eax,1)
6cd46f37:	89 fa                	mov    %edi,%edx
6cd46f39:	83 e2 03             	and    $0x3,%edx
6cd46f3c:	c1 e2 04             	shl    $0x4,%edx
6cd46f3f:	0b 55 e4             	or     -0x1c(%ebp),%edx
6cd46f42:	8a 92 c0 35 d5 6c    	mov    0x6cd535c0(%edx),%dl
6cd46f48:	88 54 01 01          	mov    %dl,0x1(%ecx,%eax,1)
6cd46f4c:	8a 93 60 33 d5 6c    	mov    0x6cd53360(%ebx),%dl
6cd46f52:	88 54 01 02          	mov    %dl,0x2(%ecx,%eax,1)
6cd46f56:	8a 96 60 33 d5 6c    	mov    0x6cd53360(%esi),%dl
6cd46f5c:	88 54 01 03          	mov    %dl,0x3(%ecx,%eax,1)
6cd46f60:	83 c0 04             	add    $0x4,%eax
6cd46f63:	83 7d cc 02          	cmpl   $0x2,-0x34(%ebp)
6cd46f67:	0f 87 92 00 00 00    	ja     6cd46fff <__base64_encode+0x1d3>
6cd46f6d:	8b 55 cc             	mov    -0x34(%ebp),%edx
6cd46f70:	85 d2                	test   %edx,%edx
6cd46f72:	0f 84 87 00 00 00    	je     6cd46fff <__base64_encode+0x1d3>
6cd46f78:	8b 55 10             	mov    0x10(%ebp),%edx
6cd46f7b:	2b 55 d0             	sub    -0x30(%ebp),%edx
6cd46f7e:	01 c2                	add    %eax,%edx
6cd46f80:	8d 14 11             	lea    (%ecx,%edx,1),%edx
6cd46f83:	89 55 e4             	mov    %edx,-0x1c(%ebp)
6cd46f86:	89 d7                	mov    %edx,%edi
6cd46f88:	f7 d7                	not    %edi
6cd46f8a:	83 e7 03             	and    $0x3,%edi
6cd46f8d:	3b 7d cc             	cmp    -0x34(%ebp),%edi
6cd46f90:	77 76                	ja     6cd47008 <__base64_encode+0x1dc>
6cd46f92:	85 ff                	test   %edi,%edi
6cd46f94:	0f 84 d1 00 00 00    	je     6cd4706b <__base64_encode+0x23f>
6cd46f9a:	89 c6                	mov    %eax,%esi
6cd46f9c:	2b 75 cc             	sub    -0x34(%ebp),%esi
6cd46f9f:	8d 34 31             	lea    (%ecx,%esi,1),%esi
6cd46fa2:	8b 55 cc             	mov    -0x34(%ebp),%edx
6cd46fa5:	31 db                	xor    %ebx,%ebx
6cd46fa7:	90                   	nop
6cd46fa8:	c6 06 3d             	movb   $0x3d,(%esi)
6cd46fab:	4a                   	dec    %edx
6cd46fac:	43                   	inc    %ebx
6cd46fad:	46                   	inc    %esi
6cd46fae:	39 df                	cmp    %ebx,%edi
6cd46fb0:	77 f6                	ja     6cd46fa8 <__base64_encode+0x17c>
6cd46fb2:	39 7d cc             	cmp    %edi,-0x34(%ebp)
6cd46fb5:	74 48                	je     6cd46fff <__base64_encode+0x1d3>
6cd46fb7:	8b 75 cc             	mov    -0x34(%ebp),%esi
6cd46fba:	29 fe                	sub    %edi,%esi
6cd46fbc:	89 75 cc             	mov    %esi,-0x34(%ebp)
6cd46fbf:	89 f3                	mov    %esi,%ebx
6cd46fc1:	c1 eb 02             	shr    $0x2,%ebx
6cd46fc4:	89 de                	mov    %ebx,%esi
6cd46fc6:	c1 e6 02             	shl    $0x2,%esi
6cd46fc9:	89 75 d4             	mov    %esi,-0x2c(%ebp)
6cd46fcc:	74 21                	je     6cd46fef <__base64_encode+0x1c3>
6cd46fce:	8b 75 e4             	mov    -0x1c(%ebp),%esi
6cd46fd1:	8d 7c 3e fd          	lea    -0x3(%esi,%edi,1),%edi
6cd46fd5:	31 f6                	xor    %esi,%esi
6cd46fd7:	90                   	nop
6cd46fd8:	c7 04 b7 3d 3d 3d 3d 	movl   $0x3d3d3d3d,(%edi,%esi,4)
6cd46fdf:	46                   	inc    %esi
6cd46fe0:	39 de                	cmp    %ebx,%esi
6cd46fe2:	72 f4                	jb     6cd46fd8 <__base64_encode+0x1ac>
6cd46fe4:	2b 55 d4             	sub    -0x2c(%ebp),%edx
6cd46fe7:	8b 5d d4             	mov    -0x2c(%ebp),%ebx
6cd46fea:	39 5d cc             	cmp    %ebx,-0x34(%ebp)
6cd46fed:	74 10                	je     6cd46fff <__base64_encode+0x1d3>
6cd46fef:	89 c3                	mov    %eax,%ebx
6cd46ff1:	29 d3                	sub    %edx,%ebx
6cd46ff3:	01 d9                	add    %ebx,%ecx
6cd46ff5:	8d 76 00             	lea    0x0(%esi),%esi
6cd46ff8:	c6 01 3d             	movb   $0x3d,(%ecx)
6cd46ffb:	41                   	inc    %ecx
6cd46ffc:	4a                   	dec    %edx
6cd46ffd:	75 f9                	jne    6cd46ff8 <__base64_encode+0x1cc>
6cd46fff:	83 c4 2c             	add    $0x2c,%esp
6cd47002:	5b                   	pop    %ebx
6cd47003:	5e                   	pop    %esi
6cd47004:	5f                   	pop    %edi
6cd47005:	c9                   	leave
6cd47006:	c3                   	ret
6cd47007:	90                   	nop
6cd47008:	8b 7d cc             	mov    -0x34(%ebp),%edi
6cd4700b:	eb 85                	jmp    6cd46f92 <__base64_encode+0x166>
6cd4700d:	8d 76 00             	lea    0x0(%esi),%esi
6cd47010:	0f b6 34 33          	movzbl (%ebx,%esi,1),%esi
6cd47014:	83 c2 02             	add    $0x2,%edx
6cd47017:	39 55 10             	cmp    %edx,0x10(%ebp)
6cd4701a:	76 2c                	jbe    6cd47048 <__base64_encode+0x21c>
6cd4701c:	8a 14 13             	mov    (%ebx,%edx,1),%dl
6cd4701f:	89 f3                	mov    %esi,%ebx
6cd47021:	c0 eb 04             	shr    $0x4,%bl
6cd47024:	0f b6 db             	movzbl %bl,%ebx
6cd47027:	89 5d e4             	mov    %ebx,-0x1c(%ebp)
6cd4702a:	83 e6 0f             	and    $0xf,%esi
6cd4702d:	88 d3                	mov    %dl,%bl
6cd4702f:	c0 eb 06             	shr    $0x6,%bl
6cd47032:	0f b6 db             	movzbl %bl,%ebx
6cd47035:	c1 e6 02             	shl    $0x2,%esi
6cd47038:	09 f3                	or     %esi,%ebx
6cd4703a:	be 3f 00 00 00       	mov    $0x3f,%esi
6cd4703f:	21 d6                	and    %edx,%esi
6cd47041:	e9 e0 fe ff ff       	jmp    6cd46f26 <__base64_encode+0xfa>
6cd47046:	66 90                	xchg   %ax,%ax
6cd47048:	89 f2                	mov    %esi,%edx
6cd4704a:	c0 ea 04             	shr    $0x4,%dl
6cd4704d:	0f b6 d2             	movzbl %dl,%edx
6cd47050:	89 55 e4             	mov    %edx,-0x1c(%ebp)
6cd47053:	89 f3                	mov    %esi,%ebx
6cd47055:	83 e3 0f             	and    $0xf,%ebx
6cd47058:	c1 e3 02             	shl    $0x2,%ebx
6cd4705b:	31 f6                	xor    %esi,%esi
6cd4705d:	e9 c4 fe ff ff       	jmp    6cd46f26 <__base64_encode+0xfa>
6cd47062:	31 c0                	xor    %eax,%eax
6cd47064:	31 d2                	xor    %edx,%edx
6cd47066:	e9 9b fe ff ff       	jmp    6cd46f06 <__base64_encode+0xda>
6cd4706b:	8b 55 cc             	mov    -0x34(%ebp),%edx
6cd4706e:	e9 44 ff ff ff       	jmp    6cd46fb7 <__base64_encode+0x18b>
6cd47073:	90                   	nop

6cd47074 <__base64_decode>:
6cd47074:	55                   	push   %ebp
6cd47075:	89 e5                	mov    %esp,%ebp
6cd47077:	57                   	push   %edi
6cd47078:	56                   	push   %esi
6cd47079:	53                   	push   %ebx
6cd4707a:	83 ec 0c             	sub    $0xc,%esp
6cd4707d:	8b 4d 08             	mov    0x8(%ebp),%ecx
6cd47080:	8b 7d 0c             	mov    0xc(%ebp),%edi
6cd47083:	8b 45 10             	mov    0x10(%ebp),%eax
6cd47086:	83 e0 fc             	and    $0xfffffffc,%eax
6cd47089:	89 45 ec             	mov    %eax,-0x14(%ebp)
6cd4708c:	0f 84 86 00 00 00    	je     6cd47118 <__base64_decode+0xa4>
6cd47092:	31 c0                	xor    %eax,%eax
6cd47094:	31 d2                	xor    %edx,%edx
6cd47096:	66 90                	xchg   %ax,%ax
6cd47098:	0f be 5c 11 01       	movsbl 0x1(%ecx,%edx,1),%ebx
6cd4709d:	8b 1c 9d c0 33 d5 6c 	mov    0x6cd533c0(,%ebx,4),%ebx
6cd470a4:	89 5d e8             	mov    %ebx,-0x18(%ebp)
6cd470a7:	c1 eb 04             	shr    $0x4,%ebx
6cd470aa:	0f be 34 11          	movsbl (%ecx,%edx,1),%esi
6cd470ae:	8b 34 b5 c0 33 d5 6c 	mov    0x6cd533c0(,%esi,4),%esi
6cd470b5:	c1 e6 02             	shl    $0x2,%esi
6cd470b8:	09 de                	or     %ebx,%esi
6cd470ba:	89 f3                	mov    %esi,%ebx
6cd470bc:	88 1c 07             	mov    %bl,(%edi,%eax,1)
6cd470bf:	0f be 74 11 02       	movsbl 0x2(%ecx,%edx,1),%esi
6cd470c4:	8b 34 b5 c0 33 d5 6c 	mov    0x6cd533c0(,%esi,4),%esi
6cd470cb:	89 75 f0             	mov    %esi,-0x10(%ebp)
6cd470ce:	83 e6 3c             	and    $0x3c,%esi
6cd470d1:	c1 ee 02             	shr    $0x2,%esi
6cd470d4:	8a 5d e8             	mov    -0x18(%ebp),%bl
6cd470d7:	c1 e3 04             	shl    $0x4,%ebx
6cd470da:	09 f3                	or     %esi,%ebx
6cd470dc:	88 5c 07 01          	mov    %bl,0x1(%edi,%eax,1)
6cd470e0:	8a 5d f0             	mov    -0x10(%ebp),%bl
6cd470e3:	c1 e3 06             	shl    $0x6,%ebx
6cd470e6:	0f be 74 11 03       	movsbl 0x3(%ecx,%edx,1),%esi
6cd470eb:	0b 1c b5 c0 33 d5 6c 	or     0x6cd533c0(,%esi,4),%ebx
6cd470f2:	88 5c 07 02          	mov    %bl,0x2(%edi,%eax,1)
6cd470f6:	83 c2 04             	add    $0x4,%edx
6cd470f9:	83 c0 03             	add    $0x3,%eax
6cd470fc:	39 55 ec             	cmp    %edx,-0x14(%ebp)
6cd470ff:	77 97                	ja     6cd47098 <__base64_decode+0x24>
6cd47101:	8d 76 00             	lea    0x0(%esi),%esi
6cd47104:	4a                   	dec    %edx
6cd47105:	80 3c 11 3d          	cmpb   $0x3d,(%ecx,%edx,1)
6cd47109:	75 05                	jne    6cd47110 <__base64_decode+0x9c>
6cd4710b:	48                   	dec    %eax
6cd4710c:	eb f6                	jmp    6cd47104 <__base64_decode+0x90>
6cd4710e:	66 90                	xchg   %ax,%ax
6cd47110:	83 c4 0c             	add    $0xc,%esp
6cd47113:	5b                   	pop    %ebx
6cd47114:	5e                   	pop    %esi
6cd47115:	5f                   	pop    %edi
6cd47116:	c9                   	leave
6cd47117:	c3                   	ret
6cd47118:	ba ff ff ff ff       	mov    $0xffffffff,%edx
6cd4711d:	31 c0                	xor    %eax,%eax
6cd4711f:	eb e4                	jmp    6cd47105 <__base64_decode+0x91>
6cd47121:	90                   	nop
6cd47122:	90                   	nop
6cd47123:	90                   	nop

6cd47124 <_bf_init>:
6cd47124:	55                   	push   %ebp
6cd47125:	89 e5                	mov    %esp,%ebp
6cd47127:	57                   	push   %edi
6cd47128:	56                   	push   %esi
6cd47129:	53                   	push   %ebx
6cd4712a:	83 ec 50             	sub    $0x50,%esp
6cd4712d:	8b 45 08             	mov    0x8(%ebp),%eax
6cd47130:	8b 7d 0c             	mov    0xc(%ebp),%edi
6cd47133:	c7 45 ec 00 00 00 00 	movl   $0x0,-0x14(%ebp)
6cd4713a:	8b 55 ec             	mov    -0x14(%ebp),%edx
6cd4713d:	c1 e2 0a             	shl    $0xa,%edx
6cd47140:	8d 9a 20 36 d5 6c    	lea    0x6cd53620(%edx),%ebx
6cd47146:	8d 4c 10 48          	lea    0x48(%eax,%edx,1),%ecx
6cd4714a:	31 d2                	xor    %edx,%edx
6cd4714c:	8b 33                	mov    (%ebx),%esi
6cd4714e:	89 31                	mov    %esi,(%ecx)
6cd47150:	42                   	inc    %edx
6cd47151:	83 c3 04             	add    $0x4,%ebx
6cd47154:	83 c1 04             	add    $0x4,%ecx
6cd47157:	81 fa 00 01 00 00    	cmp    $0x100,%edx
6cd4715d:	75 ed                	jne    6cd4714c <_bf_init+0x28>
6cd4715f:	ff 45 ec             	incl   -0x14(%ebp)
6cd47162:	83 7d ec 04          	cmpl   $0x4,-0x14(%ebp)
6cd47166:	75 d2                	jne    6cd4713a <_bf_init+0x16>
6cd47168:	31 c9                	xor    %ecx,%ecx
6cd4716a:	31 d2                	xor    %edx,%edx
6cd4716c:	eb 4b                	jmp    6cd471b9 <_bf_init+0x95>
6cd4716e:	66 90                	xchg   %ax,%ax
6cd47170:	83 c1 02             	add    $0x2,%ecx
6cd47173:	0f b6 34 37          	movzbl (%edi,%esi,1),%esi
6cd47177:	c1 e3 08             	shl    $0x8,%ebx
6cd4717a:	09 de                	or     %ebx,%esi
6cd4717c:	39 4d 10             	cmp    %ecx,0x10(%ebp)
6cd4717f:	7e 59                	jle    6cd471da <_bf_init+0xb6>
6cd47181:	89 cb                	mov    %ecx,%ebx
6cd47183:	8d 49 01             	lea    0x1(%ecx),%ecx
6cd47186:	c1 e6 08             	shl    $0x8,%esi
6cd47189:	0f b6 1c 1f          	movzbl (%edi,%ebx,1),%ebx
6cd4718d:	09 f3                	or     %esi,%ebx
6cd4718f:	39 4d 10             	cmp    %ecx,0x10(%ebp)
6cd47192:	7e 5b                	jle    6cd471ef <_bf_init+0xcb>
6cd47194:	89 ce                	mov    %ecx,%esi
6cd47196:	8d 49 01             	lea    0x1(%ecx),%ecx
6cd47199:	c1 e3 08             	shl    $0x8,%ebx
6cd4719c:	0f b6 34 37          	movzbl (%edi,%esi,1),%esi
6cd471a0:	09 de                	or     %ebx,%esi
6cd471a2:	39 4d 10             	cmp    %ecx,0x10(%ebp)
6cd471a5:	7f 02                	jg     6cd471a9 <_bf_init+0x85>
6cd471a7:	31 c9                	xor    %ecx,%ecx
6cd471a9:	33 34 95 20 46 d5 6c 	xor    0x6cd54620(,%edx,4),%esi
6cd471b0:	89 34 90             	mov    %esi,(%eax,%edx,4)
6cd471b3:	42                   	inc    %edx
6cd471b4:	83 fa 12             	cmp    $0x12,%edx
6cd471b7:	74 3f                	je     6cd471f8 <_bf_init+0xd4>
6cd471b9:	0f b6 1c 0f          	movzbl (%edi,%ecx,1),%ebx
6cd471bd:	8d 71 01             	lea    0x1(%ecx),%esi
6cd471c0:	39 75 10             	cmp    %esi,0x10(%ebp)
6cd471c3:	7f ab                	jg     6cd47170 <_bf_init+0x4c>
6cd471c5:	b9 01 00 00 00       	mov    $0x1,%ecx
6cd471ca:	31 f6                	xor    %esi,%esi
6cd471cc:	0f b6 34 37          	movzbl (%edi,%esi,1),%esi
6cd471d0:	c1 e3 08             	shl    $0x8,%ebx
6cd471d3:	09 de                	or     %ebx,%esi
6cd471d5:	39 4d 10             	cmp    %ecx,0x10(%ebp)
6cd471d8:	7f a7                	jg     6cd47181 <_bf_init+0x5d>
6cd471da:	b9 01 00 00 00       	mov    $0x1,%ecx
6cd471df:	31 db                	xor    %ebx,%ebx
6cd471e1:	c1 e6 08             	shl    $0x8,%esi
6cd471e4:	0f b6 1c 1f          	movzbl (%edi,%ebx,1),%ebx
6cd471e8:	09 f3                	or     %esi,%ebx
6cd471ea:	39 4d 10             	cmp    %ecx,0x10(%ebp)
6cd471ed:	7f a5                	jg     6cd47194 <_bf_init+0x70>
6cd471ef:	b9 01 00 00 00       	mov    $0x1,%ecx
6cd471f4:	31 f6                	xor    %esi,%esi
6cd471f6:	eb a1                	jmp    6cd47199 <_bf_init+0x75>
6cd471f8:	89 c6                	mov    %eax,%esi
6cd471fa:	8d 50 48             	lea    0x48(%eax),%edx
6cd471fd:	89 55 f0             	mov    %edx,-0x10(%ebp)
6cd47200:	31 db                	xor    %ebx,%ebx
6cd47202:	31 c9                	xor    %ecx,%ecx
6cd47204:	33 08                	xor    (%eax),%ecx
6cd47206:	89 cf                	mov    %ecx,%edi
6cd47208:	c1 ef 10             	shr    $0x10,%edi
6cd4720b:	81 e7 ff 00 00 00    	and    $0xff,%edi
6cd47211:	89 ca                	mov    %ecx,%edx
6cd47213:	c1 ea 18             	shr    $0x18,%edx
6cd47216:	8b bc b8 48 04 00 00 	mov    0x448(%eax,%edi,4),%edi
6cd4721d:	03 7c 90 48          	add    0x48(%eax,%edx,4),%edi
6cd47221:	0f b6 d5             	movzbl %ch,%edx
6cd47224:	33 bc 90 48 08 00 00 	xor    0x848(%eax,%edx,4),%edi
6cd4722b:	0f b6 d1             	movzbl %cl,%edx
6cd4722e:	03 bc 90 48 0c 00 00 	add    0xc48(%eax,%edx,4),%edi
6cd47235:	8b 50 04             	mov    0x4(%eax),%edx
6cd47238:	31 da                	xor    %ebx,%edx
6cd4723a:	31 fa                	xor    %edi,%edx
6cd4723c:	89 d3                	mov    %edx,%ebx
6cd4723e:	c1 eb 10             	shr    $0x10,%ebx
6cd47241:	0f b6 db             	movzbl %bl,%ebx
6cd47244:	89 d7                	mov    %edx,%edi
6cd47246:	c1 ef 18             	shr    $0x18,%edi
6cd47249:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47250:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd47254:	0f b6 fe             	movzbl %dh,%edi
6cd47257:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd4725e:	0f b6 fa             	movzbl %dl,%edi
6cd47261:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd47268:	33 48 08             	xor    0x8(%eax),%ecx
6cd4726b:	31 d9                	xor    %ebx,%ecx
6cd4726d:	89 cb                	mov    %ecx,%ebx
6cd4726f:	c1 eb 10             	shr    $0x10,%ebx
6cd47272:	0f b6 db             	movzbl %bl,%ebx
6cd47275:	89 cf                	mov    %ecx,%edi
6cd47277:	c1 ef 18             	shr    $0x18,%edi
6cd4727a:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47281:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd47285:	0f b6 fd             	movzbl %ch,%edi
6cd47288:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd4728f:	0f b6 f9             	movzbl %cl,%edi
6cd47292:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd47299:	33 50 0c             	xor    0xc(%eax),%edx
6cd4729c:	31 da                	xor    %ebx,%edx
6cd4729e:	89 d3                	mov    %edx,%ebx
6cd472a0:	c1 eb 10             	shr    $0x10,%ebx
6cd472a3:	0f b6 db             	movzbl %bl,%ebx
6cd472a6:	89 d7                	mov    %edx,%edi
6cd472a8:	c1 ef 18             	shr    $0x18,%edi
6cd472ab:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd472b2:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd472b6:	0f b6 fe             	movzbl %dh,%edi
6cd472b9:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd472c0:	0f b6 fa             	movzbl %dl,%edi
6cd472c3:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd472ca:	33 48 10             	xor    0x10(%eax),%ecx
6cd472cd:	31 d9                	xor    %ebx,%ecx
6cd472cf:	89 cb                	mov    %ecx,%ebx
6cd472d1:	c1 eb 10             	shr    $0x10,%ebx
6cd472d4:	0f b6 db             	movzbl %bl,%ebx
6cd472d7:	89 cf                	mov    %ecx,%edi
6cd472d9:	c1 ef 18             	shr    $0x18,%edi
6cd472dc:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd472e3:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd472e7:	0f b6 fd             	movzbl %ch,%edi
6cd472ea:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd472f1:	0f b6 f9             	movzbl %cl,%edi
6cd472f4:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd472fb:	33 50 14             	xor    0x14(%eax),%edx
6cd472fe:	31 da                	xor    %ebx,%edx
6cd47300:	89 d3                	mov    %edx,%ebx
6cd47302:	c1 eb 10             	shr    $0x10,%ebx
6cd47305:	0f b6 db             	movzbl %bl,%ebx
6cd47308:	89 d7                	mov    %edx,%edi
6cd4730a:	c1 ef 18             	shr    $0x18,%edi
6cd4730d:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47314:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd47318:	0f b6 fe             	movzbl %dh,%edi
6cd4731b:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd47322:	0f b6 fa             	movzbl %dl,%edi
6cd47325:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd4732c:	33 48 18             	xor    0x18(%eax),%ecx
6cd4732f:	31 d9                	xor    %ebx,%ecx
6cd47331:	89 cb                	mov    %ecx,%ebx
6cd47333:	c1 eb 10             	shr    $0x10,%ebx
6cd47336:	0f b6 db             	movzbl %bl,%ebx
6cd47339:	89 cf                	mov    %ecx,%edi
6cd4733b:	c1 ef 18             	shr    $0x18,%edi
6cd4733e:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47345:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd47349:	0f b6 fd             	movzbl %ch,%edi
6cd4734c:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd47353:	0f b6 f9             	movzbl %cl,%edi
6cd47356:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd4735d:	33 50 1c             	xor    0x1c(%eax),%edx
6cd47360:	31 da                	xor    %ebx,%edx
6cd47362:	89 d3                	mov    %edx,%ebx
6cd47364:	c1 eb 10             	shr    $0x10,%ebx
6cd47367:	0f b6 db             	movzbl %bl,%ebx
6cd4736a:	89 d7                	mov    %edx,%edi
6cd4736c:	c1 ef 18             	shr    $0x18,%edi
6cd4736f:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47376:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd4737a:	0f b6 fe             	movzbl %dh,%edi
6cd4737d:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd47384:	0f b6 fa             	movzbl %dl,%edi
6cd47387:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd4738e:	33 48 20             	xor    0x20(%eax),%ecx
6cd47391:	31 d9                	xor    %ebx,%ecx
6cd47393:	89 cb                	mov    %ecx,%ebx
6cd47395:	c1 eb 10             	shr    $0x10,%ebx
6cd47398:	0f b6 db             	movzbl %bl,%ebx
6cd4739b:	89 cf                	mov    %ecx,%edi
6cd4739d:	c1 ef 18             	shr    $0x18,%edi
6cd473a0:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd473a7:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd473ab:	0f b6 fd             	movzbl %ch,%edi
6cd473ae:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd473b5:	0f b6 f9             	movzbl %cl,%edi
6cd473b8:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd473bf:	33 50 24             	xor    0x24(%eax),%edx
6cd473c2:	31 da                	xor    %ebx,%edx
6cd473c4:	89 d3                	mov    %edx,%ebx
6cd473c6:	c1 eb 10             	shr    $0x10,%ebx
6cd473c9:	0f b6 db             	movzbl %bl,%ebx
6cd473cc:	89 d7                	mov    %edx,%edi
6cd473ce:	c1 ef 18             	shr    $0x18,%edi
6cd473d1:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd473d8:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd473dc:	0f b6 fe             	movzbl %dh,%edi
6cd473df:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd473e6:	0f b6 fa             	movzbl %dl,%edi
6cd473e9:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd473f0:	33 48 28             	xor    0x28(%eax),%ecx
6cd473f3:	31 d9                	xor    %ebx,%ecx
6cd473f5:	89 cb                	mov    %ecx,%ebx
6cd473f7:	c1 eb 10             	shr    $0x10,%ebx
6cd473fa:	0f b6 db             	movzbl %bl,%ebx
6cd473fd:	89 cf                	mov    %ecx,%edi
6cd473ff:	c1 ef 18             	shr    $0x18,%edi
6cd47402:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47409:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd4740d:	0f b6 fd             	movzbl %ch,%edi
6cd47410:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd47417:	0f b6 f9             	movzbl %cl,%edi
6cd4741a:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd47421:	33 50 2c             	xor    0x2c(%eax),%edx
6cd47424:	31 da                	xor    %ebx,%edx
6cd47426:	89 d3                	mov    %edx,%ebx
6cd47428:	c1 eb 10             	shr    $0x10,%ebx
6cd4742b:	0f b6 db             	movzbl %bl,%ebx
6cd4742e:	89 d7                	mov    %edx,%edi
6cd47430:	c1 ef 18             	shr    $0x18,%edi
6cd47433:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd4743a:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd4743e:	0f b6 fe             	movzbl %dh,%edi
6cd47441:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd47448:	0f b6 fa             	movzbl %dl,%edi
6cd4744b:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd47452:	33 48 30             	xor    0x30(%eax),%ecx
6cd47455:	31 d9                	xor    %ebx,%ecx
6cd47457:	89 cb                	mov    %ecx,%ebx
6cd47459:	c1 eb 10             	shr    $0x10,%ebx
6cd4745c:	0f b6 db             	movzbl %bl,%ebx
6cd4745f:	89 cf                	mov    %ecx,%edi
6cd47461:	c1 ef 18             	shr    $0x18,%edi
6cd47464:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd4746b:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd4746f:	0f b6 fd             	movzbl %ch,%edi
6cd47472:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd47479:	0f b6 f9             	movzbl %cl,%edi
6cd4747c:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd47483:	33 50 34             	xor    0x34(%eax),%edx
6cd47486:	31 da                	xor    %ebx,%edx
6cd47488:	89 d3                	mov    %edx,%ebx
6cd4748a:	c1 eb 10             	shr    $0x10,%ebx
6cd4748d:	0f b6 db             	movzbl %bl,%ebx
6cd47490:	89 d7                	mov    %edx,%edi
6cd47492:	c1 ef 18             	shr    $0x18,%edi
6cd47495:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd4749c:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd474a0:	0f b6 fe             	movzbl %dh,%edi
6cd474a3:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd474aa:	0f b6 fa             	movzbl %dl,%edi
6cd474ad:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd474b4:	33 48 38             	xor    0x38(%eax),%ecx
6cd474b7:	31 d9                	xor    %ebx,%ecx
6cd474b9:	89 cb                	mov    %ecx,%ebx
6cd474bb:	c1 eb 10             	shr    $0x10,%ebx
6cd474be:	0f b6 db             	movzbl %bl,%ebx
6cd474c1:	89 cf                	mov    %ecx,%edi
6cd474c3:	c1 ef 18             	shr    $0x18,%edi
6cd474c6:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd474cd:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd474d1:	0f b6 fd             	movzbl %ch,%edi
6cd474d4:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd474db:	0f b6 f9             	movzbl %cl,%edi
6cd474de:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd474e5:	33 50 3c             	xor    0x3c(%eax),%edx
6cd474e8:	31 da                	xor    %ebx,%edx
6cd474ea:	8b 58 40             	mov    0x40(%eax),%ebx
6cd474ed:	31 cb                	xor    %ecx,%ebx
6cd474ef:	89 d1                	mov    %edx,%ecx
6cd474f1:	c1 e9 10             	shr    $0x10,%ecx
6cd474f4:	0f b6 c9             	movzbl %cl,%ecx
6cd474f7:	89 d7                	mov    %edx,%edi
6cd474f9:	c1 ef 18             	shr    $0x18,%edi
6cd474fc:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47503:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47507:	0f b6 fe             	movzbl %dh,%edi
6cd4750a:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47511:	0f b6 fa             	movzbl %dl,%edi
6cd47514:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd4751b:	31 cb                	xor    %ecx,%ebx
6cd4751d:	8b 48 44             	mov    0x44(%eax),%ecx
6cd47520:	31 d1                	xor    %edx,%ecx
6cd47522:	89 0e                	mov    %ecx,(%esi)
6cd47524:	89 5e 04             	mov    %ebx,0x4(%esi)
6cd47527:	83 c6 08             	add    $0x8,%esi
6cd4752a:	3b 75 f0             	cmp    -0x10(%ebp),%esi
6cd4752d:	0f 85 d1 fc ff ff    	jne    6cd47204 <_bf_init+0xe0>
6cd47533:	8b 50 40             	mov    0x40(%eax),%edx
6cd47536:	89 55 ec             	mov    %edx,-0x14(%ebp)
6cd47539:	8b 50 44             	mov    0x44(%eax),%edx
6cd4753c:	89 55 e8             	mov    %edx,-0x18(%ebp)
6cd4753f:	8b 10                	mov    (%eax),%edx
6cd47541:	89 55 e4             	mov    %edx,-0x1c(%ebp)
6cd47544:	8b 50 04             	mov    0x4(%eax),%edx
6cd47547:	89 55 e0             	mov    %edx,-0x20(%ebp)
6cd4754a:	8b 50 08             	mov    0x8(%eax),%edx
6cd4754d:	89 55 dc             	mov    %edx,-0x24(%ebp)
6cd47550:	8b 50 0c             	mov    0xc(%eax),%edx
6cd47553:	89 55 d8             	mov    %edx,-0x28(%ebp)
6cd47556:	8b 50 10             	mov    0x10(%eax),%edx
6cd47559:	89 55 d4             	mov    %edx,-0x2c(%ebp)
6cd4755c:	8b 50 14             	mov    0x14(%eax),%edx
6cd4755f:	89 55 d0             	mov    %edx,-0x30(%ebp)
6cd47562:	8b 50 18             	mov    0x18(%eax),%edx
6cd47565:	89 55 cc             	mov    %edx,-0x34(%ebp)
6cd47568:	8b 50 1c             	mov    0x1c(%eax),%edx
6cd4756b:	89 55 c8             	mov    %edx,-0x38(%ebp)
6cd4756e:	8b 50 20             	mov    0x20(%eax),%edx
6cd47571:	89 55 c4             	mov    %edx,-0x3c(%ebp)
6cd47574:	8b 50 24             	mov    0x24(%eax),%edx
6cd47577:	89 55 c0             	mov    %edx,-0x40(%ebp)
6cd4757a:	8b 50 28             	mov    0x28(%eax),%edx
6cd4757d:	89 55 bc             	mov    %edx,-0x44(%ebp)
6cd47580:	8b 50 2c             	mov    0x2c(%eax),%edx
6cd47583:	89 55 b8             	mov    %edx,-0x48(%ebp)
6cd47586:	8b 50 30             	mov    0x30(%eax),%edx
6cd47589:	89 55 b4             	mov    %edx,-0x4c(%ebp)
6cd4758c:	8b 50 34             	mov    0x34(%eax),%edx
6cd4758f:	89 55 b0             	mov    %edx,-0x50(%ebp)
6cd47592:	8b 50 38             	mov    0x38(%eax),%edx
6cd47595:	89 55 ac             	mov    %edx,-0x54(%ebp)
6cd47598:	8b 50 3c             	mov    0x3c(%eax),%edx
6cd4759b:	89 55 a8             	mov    %edx,-0x58(%ebp)
6cd4759e:	c7 45 a4 00 00 00 00 	movl   $0x0,-0x5c(%ebp)
6cd475a5:	8b 55 a4             	mov    -0x5c(%ebp),%edx
6cd475a8:	c1 e2 0a             	shl    $0xa,%edx
6cd475ab:	8d 74 10 48          	lea    0x48(%eax,%edx,1),%esi
6cd475af:	c7 45 f0 00 00 00 00 	movl   $0x0,-0x10(%ebp)
6cd475b6:	66 90                	xchg   %ax,%ax
6cd475b8:	33 4d e4             	xor    -0x1c(%ebp),%ecx
6cd475bb:	89 cf                	mov    %ecx,%edi
6cd475bd:	c1 ef 10             	shr    $0x10,%edi
6cd475c0:	81 e7 ff 00 00 00    	and    $0xff,%edi
6cd475c6:	89 ca                	mov    %ecx,%edx
6cd475c8:	c1 ea 18             	shr    $0x18,%edx
6cd475cb:	8b bc b8 48 04 00 00 	mov    0x448(%eax,%edi,4),%edi
6cd475d2:	03 7c 90 48          	add    0x48(%eax,%edx,4),%edi
6cd475d6:	0f b6 d5             	movzbl %ch,%edx
6cd475d9:	33 bc 90 48 08 00 00 	xor    0x848(%eax,%edx,4),%edi
6cd475e0:	0f b6 d1             	movzbl %cl,%edx
6cd475e3:	03 bc 90 48 0c 00 00 	add    0xc48(%eax,%edx,4),%edi
6cd475ea:	8b 55 e0             	mov    -0x20(%ebp),%edx
6cd475ed:	31 da                	xor    %ebx,%edx
6cd475ef:	31 fa                	xor    %edi,%edx
6cd475f1:	89 d3                	mov    %edx,%ebx
6cd475f3:	c1 eb 10             	shr    $0x10,%ebx
6cd475f6:	0f b6 db             	movzbl %bl,%ebx
6cd475f9:	89 d7                	mov    %edx,%edi
6cd475fb:	c1 ef 18             	shr    $0x18,%edi
6cd475fe:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47605:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd47609:	0f b6 fe             	movzbl %dh,%edi
6cd4760c:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd47613:	0f b6 fa             	movzbl %dl,%edi
6cd47616:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd4761d:	33 4d dc             	xor    -0x24(%ebp),%ecx
6cd47620:	31 d9                	xor    %ebx,%ecx
6cd47622:	89 cb                	mov    %ecx,%ebx
6cd47624:	c1 eb 10             	shr    $0x10,%ebx
6cd47627:	0f b6 db             	movzbl %bl,%ebx
6cd4762a:	89 cf                	mov    %ecx,%edi
6cd4762c:	c1 ef 18             	shr    $0x18,%edi
6cd4762f:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47636:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd4763a:	0f b6 fd             	movzbl %ch,%edi
6cd4763d:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd47644:	0f b6 f9             	movzbl %cl,%edi
6cd47647:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd4764e:	33 55 d8             	xor    -0x28(%ebp),%edx
6cd47651:	31 da                	xor    %ebx,%edx
6cd47653:	89 d3                	mov    %edx,%ebx
6cd47655:	c1 eb 10             	shr    $0x10,%ebx
6cd47658:	0f b6 db             	movzbl %bl,%ebx
6cd4765b:	89 d7                	mov    %edx,%edi
6cd4765d:	c1 ef 18             	shr    $0x18,%edi
6cd47660:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47667:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd4766b:	0f b6 fe             	movzbl %dh,%edi
6cd4766e:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd47675:	0f b6 fa             	movzbl %dl,%edi
6cd47678:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd4767f:	33 4d d4             	xor    -0x2c(%ebp),%ecx
6cd47682:	31 d9                	xor    %ebx,%ecx
6cd47684:	89 cb                	mov    %ecx,%ebx
6cd47686:	c1 eb 10             	shr    $0x10,%ebx
6cd47689:	0f b6 db             	movzbl %bl,%ebx
6cd4768c:	89 cf                	mov    %ecx,%edi
6cd4768e:	c1 ef 18             	shr    $0x18,%edi
6cd47691:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47698:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd4769c:	0f b6 fd             	movzbl %ch,%edi
6cd4769f:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd476a6:	0f b6 f9             	movzbl %cl,%edi
6cd476a9:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd476b0:	33 55 d0             	xor    -0x30(%ebp),%edx
6cd476b3:	31 da                	xor    %ebx,%edx
6cd476b5:	89 d3                	mov    %edx,%ebx
6cd476b7:	c1 eb 10             	shr    $0x10,%ebx
6cd476ba:	0f b6 db             	movzbl %bl,%ebx
6cd476bd:	89 d7                	mov    %edx,%edi
6cd476bf:	c1 ef 18             	shr    $0x18,%edi
6cd476c2:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd476c9:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd476cd:	0f b6 fe             	movzbl %dh,%edi
6cd476d0:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd476d7:	0f b6 fa             	movzbl %dl,%edi
6cd476da:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd476e1:	33 4d cc             	xor    -0x34(%ebp),%ecx
6cd476e4:	31 d9                	xor    %ebx,%ecx
6cd476e6:	89 cb                	mov    %ecx,%ebx
6cd476e8:	c1 eb 10             	shr    $0x10,%ebx
6cd476eb:	0f b6 db             	movzbl %bl,%ebx
6cd476ee:	89 cf                	mov    %ecx,%edi
6cd476f0:	c1 ef 18             	shr    $0x18,%edi
6cd476f3:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd476fa:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd476fe:	0f b6 fd             	movzbl %ch,%edi
6cd47701:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd47708:	0f b6 f9             	movzbl %cl,%edi
6cd4770b:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd47712:	33 55 c8             	xor    -0x38(%ebp),%edx
6cd47715:	31 da                	xor    %ebx,%edx
6cd47717:	89 d3                	mov    %edx,%ebx
6cd47719:	c1 eb 10             	shr    $0x10,%ebx
6cd4771c:	0f b6 db             	movzbl %bl,%ebx
6cd4771f:	89 d7                	mov    %edx,%edi
6cd47721:	c1 ef 18             	shr    $0x18,%edi
6cd47724:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd4772b:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd4772f:	0f b6 fe             	movzbl %dh,%edi
6cd47732:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd47739:	0f b6 fa             	movzbl %dl,%edi
6cd4773c:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd47743:	33 4d c4             	xor    -0x3c(%ebp),%ecx
6cd47746:	31 d9                	xor    %ebx,%ecx
6cd47748:	89 cb                	mov    %ecx,%ebx
6cd4774a:	c1 eb 10             	shr    $0x10,%ebx
6cd4774d:	0f b6 db             	movzbl %bl,%ebx
6cd47750:	89 cf                	mov    %ecx,%edi
6cd47752:	c1 ef 18             	shr    $0x18,%edi
6cd47755:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd4775c:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd47760:	0f b6 fd             	movzbl %ch,%edi
6cd47763:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd4776a:	0f b6 f9             	movzbl %cl,%edi
6cd4776d:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd47774:	33 55 c0             	xor    -0x40(%ebp),%edx
6cd47777:	31 da                	xor    %ebx,%edx
6cd47779:	89 d3                	mov    %edx,%ebx
6cd4777b:	c1 eb 10             	shr    $0x10,%ebx
6cd4777e:	0f b6 db             	movzbl %bl,%ebx
6cd47781:	89 d7                	mov    %edx,%edi
6cd47783:	c1 ef 18             	shr    $0x18,%edi
6cd47786:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd4778d:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd47791:	0f b6 fe             	movzbl %dh,%edi
6cd47794:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd4779b:	0f b6 fa             	movzbl %dl,%edi
6cd4779e:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd477a5:	33 4d bc             	xor    -0x44(%ebp),%ecx
6cd477a8:	31 d9                	xor    %ebx,%ecx
6cd477aa:	89 cb                	mov    %ecx,%ebx
6cd477ac:	c1 eb 10             	shr    $0x10,%ebx
6cd477af:	0f b6 db             	movzbl %bl,%ebx
6cd477b2:	89 cf                	mov    %ecx,%edi
6cd477b4:	c1 ef 18             	shr    $0x18,%edi
6cd477b7:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd477be:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd477c2:	0f b6 fd             	movzbl %ch,%edi
6cd477c5:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd477cc:	0f b6 f9             	movzbl %cl,%edi
6cd477cf:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd477d6:	33 55 b8             	xor    -0x48(%ebp),%edx
6cd477d9:	31 da                	xor    %ebx,%edx
6cd477db:	89 d3                	mov    %edx,%ebx
6cd477dd:	c1 eb 10             	shr    $0x10,%ebx
6cd477e0:	0f b6 db             	movzbl %bl,%ebx
6cd477e3:	89 d7                	mov    %edx,%edi
6cd477e5:	c1 ef 18             	shr    $0x18,%edi
6cd477e8:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd477ef:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd477f3:	0f b6 fe             	movzbl %dh,%edi
6cd477f6:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd477fd:	0f b6 fa             	movzbl %dl,%edi
6cd47800:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd47807:	33 4d b4             	xor    -0x4c(%ebp),%ecx
6cd4780a:	31 d9                	xor    %ebx,%ecx
6cd4780c:	89 cb                	mov    %ecx,%ebx
6cd4780e:	c1 eb 10             	shr    $0x10,%ebx
6cd47811:	0f b6 db             	movzbl %bl,%ebx
6cd47814:	89 cf                	mov    %ecx,%edi
6cd47816:	c1 ef 18             	shr    $0x18,%edi
6cd47819:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47820:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd47824:	0f b6 fd             	movzbl %ch,%edi
6cd47827:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd4782e:	0f b6 f9             	movzbl %cl,%edi
6cd47831:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd47838:	33 55 b0             	xor    -0x50(%ebp),%edx
6cd4783b:	31 da                	xor    %ebx,%edx
6cd4783d:	89 d3                	mov    %edx,%ebx
6cd4783f:	c1 eb 10             	shr    $0x10,%ebx
6cd47842:	0f b6 db             	movzbl %bl,%ebx
6cd47845:	89 d7                	mov    %edx,%edi
6cd47847:	c1 ef 18             	shr    $0x18,%edi
6cd4784a:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47851:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd47855:	0f b6 fe             	movzbl %dh,%edi
6cd47858:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd4785f:	0f b6 fa             	movzbl %dl,%edi
6cd47862:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd47869:	33 4d ac             	xor    -0x54(%ebp),%ecx
6cd4786c:	31 d9                	xor    %ebx,%ecx
6cd4786e:	89 cb                	mov    %ecx,%ebx
6cd47870:	c1 eb 10             	shr    $0x10,%ebx
6cd47873:	0f b6 db             	movzbl %bl,%ebx
6cd47876:	89 cf                	mov    %ecx,%edi
6cd47878:	c1 ef 18             	shr    $0x18,%edi
6cd4787b:	8b 9c 98 48 04 00 00 	mov    0x448(%eax,%ebx,4),%ebx
6cd47882:	03 5c b8 48          	add    0x48(%eax,%edi,4),%ebx
6cd47886:	0f b6 fd             	movzbl %ch,%edi
6cd47889:	33 9c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ebx
6cd47890:	0f b6 f9             	movzbl %cl,%edi
6cd47893:	03 9c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ebx
6cd4789a:	33 55 a8             	xor    -0x58(%ebp),%edx
6cd4789d:	31 da                	xor    %ebx,%edx
6cd4789f:	8b 5d ec             	mov    -0x14(%ebp),%ebx
6cd478a2:	31 cb                	xor    %ecx,%ebx
6cd478a4:	89 d1                	mov    %edx,%ecx
6cd478a6:	c1 e9 10             	shr    $0x10,%ecx
6cd478a9:	0f b6 c9             	movzbl %cl,%ecx
6cd478ac:	89 d7                	mov    %edx,%edi
6cd478ae:	c1 ef 18             	shr    $0x18,%edi
6cd478b1:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd478b8:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd478bc:	0f b6 fe             	movzbl %dh,%edi
6cd478bf:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd478c6:	0f b6 fa             	movzbl %dl,%edi
6cd478c9:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd478d0:	31 cb                	xor    %ecx,%ebx
6cd478d2:	8b 4d e8             	mov    -0x18(%ebp),%ecx
6cd478d5:	31 d1                	xor    %edx,%ecx
6cd478d7:	89 0e                	mov    %ecx,(%esi)
6cd478d9:	89 5e 04             	mov    %ebx,0x4(%esi)
6cd478dc:	83 45 f0 02          	addl   $0x2,-0x10(%ebp)
6cd478e0:	83 c6 08             	add    $0x8,%esi
6cd478e3:	81 7d f0 00 01 00 00 	cmpl   $0x100,-0x10(%ebp)
6cd478ea:	0f 85 c8 fc ff ff    	jne    6cd475b8 <_bf_init+0x494>
6cd478f0:	ff 45 a4             	incl   -0x5c(%ebp)
6cd478f3:	83 7d a4 04          	cmpl   $0x4,-0x5c(%ebp)
6cd478f7:	0f 85 a8 fc ff ff    	jne    6cd475a5 <_bf_init+0x481>
6cd478fd:	83 c4 50             	add    $0x50,%esp
6cd47900:	5b                   	pop    %ebx
6cd47901:	5e                   	pop    %esi
6cd47902:	5f                   	pop    %edi
6cd47903:	c9                   	leave
6cd47904:	c3                   	ret
6cd47905:	8d 76 00             	lea    0x0(%esi),%esi

6cd47908 <_bf_encrypt_buffer>:
6cd47908:	55                   	push   %ebp
6cd47909:	89 e5                	mov    %esp,%ebp
6cd4790b:	57                   	push   %edi
6cd4790c:	56                   	push   %esi
6cd4790d:	53                   	push   %ebx
6cd4790e:	83 ec 04             	sub    $0x4,%esp
6cd47911:	8b 45 08             	mov    0x8(%ebp),%eax
6cd47914:	8b 55 10             	mov    0x10(%ebp),%edx
6cd47917:	c1 ea 02             	shr    $0x2,%edx
6cd4791a:	89 55 f0             	mov    %edx,-0x10(%ebp)
6cd4791d:	0f 84 70 03 00 00    	je     6cd47c93 <_bf_encrypt_buffer+0x38b>
6cd47923:	31 f6                	xor    %esi,%esi
6cd47925:	31 d2                	xor    %edx,%edx
6cd47927:	31 db                	xor    %ebx,%ebx
6cd47929:	8d 76 00             	lea    0x0(%esi),%esi
6cd4792c:	89 d9                	mov    %ebx,%ecx
6cd4792e:	8b 7d 0c             	mov    0xc(%ebp),%edi
6cd47931:	33 0c b7             	xor    (%edi,%esi,4),%ecx
6cd47934:	66 c1 c1 08          	rol    $0x8,%cx
6cd47938:	c1 c1 10             	rol    $0x10,%ecx
6cd4793b:	66 c1 c1 08          	rol    $0x8,%cx
6cd4793f:	8b 5c b7 04          	mov    0x4(%edi,%esi,4),%ebx
6cd47943:	31 d3                	xor    %edx,%ebx
6cd47945:	66 c1 c3 08          	rol    $0x8,%bx
6cd47949:	c1 c3 10             	rol    $0x10,%ebx
6cd4794c:	66 c1 c3 08          	rol    $0x8,%bx
6cd47950:	8b 10                	mov    (%eax),%edx
6cd47952:	31 ca                	xor    %ecx,%edx
6cd47954:	89 d1                	mov    %edx,%ecx
6cd47956:	c1 e9 10             	shr    $0x10,%ecx
6cd47959:	0f b6 c9             	movzbl %cl,%ecx
6cd4795c:	89 d7                	mov    %edx,%edi
6cd4795e:	c1 ef 18             	shr    $0x18,%edi
6cd47961:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47968:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd4796c:	0f b6 fe             	movzbl %dh,%edi
6cd4796f:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47976:	0f b6 fa             	movzbl %dl,%edi
6cd47979:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47980:	33 58 04             	xor    0x4(%eax),%ebx
6cd47983:	31 cb                	xor    %ecx,%ebx
6cd47985:	89 d9                	mov    %ebx,%ecx
6cd47987:	c1 e9 10             	shr    $0x10,%ecx
6cd4798a:	0f b6 c9             	movzbl %cl,%ecx
6cd4798d:	89 df                	mov    %ebx,%edi
6cd4798f:	c1 ef 18             	shr    $0x18,%edi
6cd47992:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47999:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd4799d:	0f b6 ff             	movzbl %bh,%edi
6cd479a0:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd479a7:	0f b6 fb             	movzbl %bl,%edi
6cd479aa:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd479b1:	33 50 08             	xor    0x8(%eax),%edx
6cd479b4:	31 ca                	xor    %ecx,%edx
6cd479b6:	89 d1                	mov    %edx,%ecx
6cd479b8:	c1 e9 10             	shr    $0x10,%ecx
6cd479bb:	0f b6 c9             	movzbl %cl,%ecx
6cd479be:	89 d7                	mov    %edx,%edi
6cd479c0:	c1 ef 18             	shr    $0x18,%edi
6cd479c3:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd479ca:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd479ce:	0f b6 fe             	movzbl %dh,%edi
6cd479d1:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd479d8:	0f b6 fa             	movzbl %dl,%edi
6cd479db:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd479e2:	33 58 0c             	xor    0xc(%eax),%ebx
6cd479e5:	31 cb                	xor    %ecx,%ebx
6cd479e7:	89 d9                	mov    %ebx,%ecx
6cd479e9:	c1 e9 10             	shr    $0x10,%ecx
6cd479ec:	0f b6 c9             	movzbl %cl,%ecx
6cd479ef:	89 df                	mov    %ebx,%edi
6cd479f1:	c1 ef 18             	shr    $0x18,%edi
6cd479f4:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd479fb:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd479ff:	0f b6 ff             	movzbl %bh,%edi
6cd47a02:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47a09:	0f b6 fb             	movzbl %bl,%edi
6cd47a0c:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47a13:	33 50 10             	xor    0x10(%eax),%edx
6cd47a16:	31 ca                	xor    %ecx,%edx
6cd47a18:	89 d1                	mov    %edx,%ecx
6cd47a1a:	c1 e9 10             	shr    $0x10,%ecx
6cd47a1d:	0f b6 c9             	movzbl %cl,%ecx
6cd47a20:	89 d7                	mov    %edx,%edi
6cd47a22:	c1 ef 18             	shr    $0x18,%edi
6cd47a25:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47a2c:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47a30:	0f b6 fe             	movzbl %dh,%edi
6cd47a33:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47a3a:	0f b6 fa             	movzbl %dl,%edi
6cd47a3d:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47a44:	33 58 14             	xor    0x14(%eax),%ebx
6cd47a47:	31 cb                	xor    %ecx,%ebx
6cd47a49:	89 d9                	mov    %ebx,%ecx
6cd47a4b:	c1 e9 10             	shr    $0x10,%ecx
6cd47a4e:	0f b6 c9             	movzbl %cl,%ecx
6cd47a51:	89 df                	mov    %ebx,%edi
6cd47a53:	c1 ef 18             	shr    $0x18,%edi
6cd47a56:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47a5d:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47a61:	0f b6 ff             	movzbl %bh,%edi
6cd47a64:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47a6b:	0f b6 fb             	movzbl %bl,%edi
6cd47a6e:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47a75:	33 50 18             	xor    0x18(%eax),%edx
6cd47a78:	31 ca                	xor    %ecx,%edx
6cd47a7a:	89 d1                	mov    %edx,%ecx
6cd47a7c:	c1 e9 10             	shr    $0x10,%ecx
6cd47a7f:	0f b6 c9             	movzbl %cl,%ecx
6cd47a82:	89 d7                	mov    %edx,%edi
6cd47a84:	c1 ef 18             	shr    $0x18,%edi
6cd47a87:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47a8e:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47a92:	0f b6 fe             	movzbl %dh,%edi
6cd47a95:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47a9c:	0f b6 fa             	movzbl %dl,%edi
6cd47a9f:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47aa6:	33 58 1c             	xor    0x1c(%eax),%ebx
6cd47aa9:	31 cb                	xor    %ecx,%ebx
6cd47aab:	89 d9                	mov    %ebx,%ecx
6cd47aad:	c1 e9 10             	shr    $0x10,%ecx
6cd47ab0:	0f b6 c9             	movzbl %cl,%ecx
6cd47ab3:	89 df                	mov    %ebx,%edi
6cd47ab5:	c1 ef 18             	shr    $0x18,%edi
6cd47ab8:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47abf:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47ac3:	0f b6 ff             	movzbl %bh,%edi
6cd47ac6:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47acd:	0f b6 fb             	movzbl %bl,%edi
6cd47ad0:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47ad7:	33 50 20             	xor    0x20(%eax),%edx
6cd47ada:	31 ca                	xor    %ecx,%edx
6cd47adc:	89 d1                	mov    %edx,%ecx
6cd47ade:	c1 e9 10             	shr    $0x10,%ecx
6cd47ae1:	0f b6 c9             	movzbl %cl,%ecx
6cd47ae4:	89 d7                	mov    %edx,%edi
6cd47ae6:	c1 ef 18             	shr    $0x18,%edi
6cd47ae9:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47af0:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47af4:	0f b6 fe             	movzbl %dh,%edi
6cd47af7:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47afe:	0f b6 fa             	movzbl %dl,%edi
6cd47b01:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47b08:	33 58 24             	xor    0x24(%eax),%ebx
6cd47b0b:	31 cb                	xor    %ecx,%ebx
6cd47b0d:	89 d9                	mov    %ebx,%ecx
6cd47b0f:	c1 e9 10             	shr    $0x10,%ecx
6cd47b12:	0f b6 c9             	movzbl %cl,%ecx
6cd47b15:	89 df                	mov    %ebx,%edi
6cd47b17:	c1 ef 18             	shr    $0x18,%edi
6cd47b1a:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47b21:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47b25:	0f b6 ff             	movzbl %bh,%edi
6cd47b28:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47b2f:	0f b6 fb             	movzbl %bl,%edi
6cd47b32:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47b39:	33 50 28             	xor    0x28(%eax),%edx
6cd47b3c:	31 ca                	xor    %ecx,%edx
6cd47b3e:	89 d1                	mov    %edx,%ecx
6cd47b40:	c1 e9 10             	shr    $0x10,%ecx
6cd47b43:	0f b6 c9             	movzbl %cl,%ecx
6cd47b46:	89 d7                	mov    %edx,%edi
6cd47b48:	c1 ef 18             	shr    $0x18,%edi
6cd47b4b:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47b52:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47b56:	0f b6 fe             	movzbl %dh,%edi
6cd47b59:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47b60:	0f b6 fa             	movzbl %dl,%edi
6cd47b63:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47b6a:	33 58 2c             	xor    0x2c(%eax),%ebx
6cd47b6d:	31 cb                	xor    %ecx,%ebx
6cd47b6f:	89 d9                	mov    %ebx,%ecx
6cd47b71:	c1 e9 10             	shr    $0x10,%ecx
6cd47b74:	0f b6 c9             	movzbl %cl,%ecx
6cd47b77:	89 df                	mov    %ebx,%edi
6cd47b79:	c1 ef 18             	shr    $0x18,%edi
6cd47b7c:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47b83:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47b87:	0f b6 ff             	movzbl %bh,%edi
6cd47b8a:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47b91:	0f b6 fb             	movzbl %bl,%edi
6cd47b94:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47b9b:	33 50 30             	xor    0x30(%eax),%edx
6cd47b9e:	31 ca                	xor    %ecx,%edx
6cd47ba0:	89 d1                	mov    %edx,%ecx
6cd47ba2:	c1 e9 10             	shr    $0x10,%ecx
6cd47ba5:	0f b6 c9             	movzbl %cl,%ecx
6cd47ba8:	89 d7                	mov    %edx,%edi
6cd47baa:	c1 ef 18             	shr    $0x18,%edi
6cd47bad:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47bb4:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47bb8:	0f b6 fe             	movzbl %dh,%edi
6cd47bbb:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47bc2:	0f b6 fa             	movzbl %dl,%edi
6cd47bc5:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47bcc:	33 58 34             	xor    0x34(%eax),%ebx
6cd47bcf:	31 cb                	xor    %ecx,%ebx
6cd47bd1:	89 d9                	mov    %ebx,%ecx
6cd47bd3:	c1 e9 10             	shr    $0x10,%ecx
6cd47bd6:	0f b6 c9             	movzbl %cl,%ecx
6cd47bd9:	89 df                	mov    %ebx,%edi
6cd47bdb:	c1 ef 18             	shr    $0x18,%edi
6cd47bde:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47be5:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47be9:	0f b6 ff             	movzbl %bh,%edi
6cd47bec:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47bf3:	0f b6 fb             	movzbl %bl,%edi
6cd47bf6:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47bfd:	33 50 38             	xor    0x38(%eax),%edx
6cd47c00:	31 ca                	xor    %ecx,%edx
6cd47c02:	89 d1                	mov    %edx,%ecx
6cd47c04:	c1 e9 10             	shr    $0x10,%ecx
6cd47c07:	0f b6 c9             	movzbl %cl,%ecx
6cd47c0a:	89 d7                	mov    %edx,%edi
6cd47c0c:	c1 ef 18             	shr    $0x18,%edi
6cd47c0f:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47c16:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47c1a:	0f b6 fe             	movzbl %dh,%edi
6cd47c1d:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47c24:	0f b6 fa             	movzbl %dl,%edi
6cd47c27:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47c2e:	33 58 3c             	xor    0x3c(%eax),%ebx
6cd47c31:	31 cb                	xor    %ecx,%ebx
6cd47c33:	33 50 40             	xor    0x40(%eax),%edx
6cd47c36:	89 d9                	mov    %ebx,%ecx
6cd47c38:	c1 e9 10             	shr    $0x10,%ecx
6cd47c3b:	0f b6 c9             	movzbl %cl,%ecx
6cd47c3e:	89 df                	mov    %ebx,%edi
6cd47c40:	c1 ef 18             	shr    $0x18,%edi
6cd47c43:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47c4a:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47c4e:	0f b6 ff             	movzbl %bh,%edi
6cd47c51:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47c58:	0f b6 fb             	movzbl %bl,%edi
6cd47c5b:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47c62:	33 58 44             	xor    0x44(%eax),%ebx
6cd47c65:	66 c1 c3 08          	rol    $0x8,%bx
6cd47c69:	c1 c3 10             	rol    $0x10,%ebx
6cd47c6c:	66 c1 c3 08          	rol    $0x8,%bx
6cd47c70:	31 ca                	xor    %ecx,%edx
6cd47c72:	66 c1 c2 08          	rol    $0x8,%dx
6cd47c76:	c1 c2 10             	rol    $0x10,%edx
6cd47c79:	66 c1 c2 08          	rol    $0x8,%dx
6cd47c7d:	8b 4d 0c             	mov    0xc(%ebp),%ecx
6cd47c80:	89 1c b1             	mov    %ebx,(%ecx,%esi,4)
6cd47c83:	89 54 b1 04          	mov    %edx,0x4(%ecx,%esi,4)
6cd47c87:	83 c6 02             	add    $0x2,%esi
6cd47c8a:	39 75 f0             	cmp    %esi,-0x10(%ebp)
6cd47c8d:	0f 87 99 fc ff ff    	ja     6cd4792c <_bf_encrypt_buffer+0x24>
6cd47c93:	58                   	pop    %eax
6cd47c94:	5b                   	pop    %ebx
6cd47c95:	5e                   	pop    %esi
6cd47c96:	5f                   	pop    %edi
6cd47c97:	c9                   	leave
6cd47c98:	c3                   	ret
6cd47c99:	8d 76 00             	lea    0x0(%esi),%esi

6cd47c9c <_bf_decrypt_buffer>:
6cd47c9c:	55                   	push   %ebp
6cd47c9d:	89 e5                	mov    %esp,%ebp
6cd47c9f:	57                   	push   %edi
6cd47ca0:	56                   	push   %esi
6cd47ca1:	53                   	push   %ebx
6cd47ca2:	83 ec 14             	sub    $0x14,%esp
6cd47ca5:	8b 45 08             	mov    0x8(%ebp),%eax
6cd47ca8:	8b 55 10             	mov    0x10(%ebp),%edx
6cd47cab:	c1 ea 02             	shr    $0x2,%edx
6cd47cae:	89 55 e0             	mov    %edx,-0x20(%ebp)
6cd47cb1:	0f 84 93 03 00 00    	je     6cd4804a <_bf_decrypt_buffer+0x3ae>
6cd47cb7:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
6cd47cbe:	c7 45 e8 00 00 00 00 	movl   $0x0,-0x18(%ebp)
6cd47cc5:	31 f6                	xor    %esi,%esi
6cd47cc7:	eb 0f                	jmp    6cd47cd8 <_bf_decrypt_buffer+0x3c>
6cd47cc9:	8d 76 00             	lea    0x0(%esi),%esi
6cd47ccc:	8b 55 ec             	mov    -0x14(%ebp),%edx
6cd47ccf:	89 55 e4             	mov    %edx,-0x1c(%ebp)
6cd47cd2:	8b 4d f0             	mov    -0x10(%ebp),%ecx
6cd47cd5:	89 4d e8             	mov    %ecx,-0x18(%ebp)
6cd47cd8:	8b 55 0c             	mov    0xc(%ebp),%edx
6cd47cdb:	8b 14 b2             	mov    (%edx,%esi,4),%edx
6cd47cde:	89 55 f0             	mov    %edx,-0x10(%ebp)
6cd47ce1:	8b 4d 0c             	mov    0xc(%ebp),%ecx
6cd47ce4:	8b 4c b1 04          	mov    0x4(%ecx,%esi,4),%ecx
6cd47ce8:	89 4d ec             	mov    %ecx,-0x14(%ebp)
6cd47ceb:	66 c1 c2 08          	rol    $0x8,%dx
6cd47cef:	c1 c2 10             	rol    $0x10,%edx
6cd47cf2:	66 c1 c2 08          	rol    $0x8,%dx
6cd47cf6:	89 cb                	mov    %ecx,%ebx
6cd47cf8:	66 c1 c3 08          	rol    $0x8,%bx
6cd47cfc:	c1 c3 10             	rol    $0x10,%ebx
6cd47cff:	66 c1 c3 08          	rol    $0x8,%bx
6cd47d03:	33 50 44             	xor    0x44(%eax),%edx
6cd47d06:	89 d1                	mov    %edx,%ecx
6cd47d08:	c1 e9 10             	shr    $0x10,%ecx
6cd47d0b:	0f b6 c9             	movzbl %cl,%ecx
6cd47d0e:	89 d7                	mov    %edx,%edi
6cd47d10:	c1 ef 18             	shr    $0x18,%edi
6cd47d13:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47d1a:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47d1e:	0f b6 fe             	movzbl %dh,%edi
6cd47d21:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47d28:	0f b6 fa             	movzbl %dl,%edi
6cd47d2b:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47d32:	33 58 40             	xor    0x40(%eax),%ebx
6cd47d35:	31 cb                	xor    %ecx,%ebx
6cd47d37:	89 d9                	mov    %ebx,%ecx
6cd47d39:	c1 e9 10             	shr    $0x10,%ecx
6cd47d3c:	0f b6 c9             	movzbl %cl,%ecx
6cd47d3f:	89 df                	mov    %ebx,%edi
6cd47d41:	c1 ef 18             	shr    $0x18,%edi
6cd47d44:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47d4b:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47d4f:	0f b6 ff             	movzbl %bh,%edi
6cd47d52:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47d59:	0f b6 fb             	movzbl %bl,%edi
6cd47d5c:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47d63:	33 50 3c             	xor    0x3c(%eax),%edx
6cd47d66:	31 ca                	xor    %ecx,%edx
6cd47d68:	89 d1                	mov    %edx,%ecx
6cd47d6a:	c1 e9 10             	shr    $0x10,%ecx
6cd47d6d:	0f b6 c9             	movzbl %cl,%ecx
6cd47d70:	89 d7                	mov    %edx,%edi
6cd47d72:	c1 ef 18             	shr    $0x18,%edi
6cd47d75:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47d7c:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47d80:	0f b6 fe             	movzbl %dh,%edi
6cd47d83:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47d8a:	0f b6 fa             	movzbl %dl,%edi
6cd47d8d:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47d94:	33 58 38             	xor    0x38(%eax),%ebx
6cd47d97:	31 cb                	xor    %ecx,%ebx
6cd47d99:	89 d9                	mov    %ebx,%ecx
6cd47d9b:	c1 e9 10             	shr    $0x10,%ecx
6cd47d9e:	0f b6 c9             	movzbl %cl,%ecx
6cd47da1:	89 df                	mov    %ebx,%edi
6cd47da3:	c1 ef 18             	shr    $0x18,%edi
6cd47da6:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47dad:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47db1:	0f b6 ff             	movzbl %bh,%edi
6cd47db4:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47dbb:	0f b6 fb             	movzbl %bl,%edi
6cd47dbe:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47dc5:	33 50 34             	xor    0x34(%eax),%edx
6cd47dc8:	31 ca                	xor    %ecx,%edx
6cd47dca:	89 d1                	mov    %edx,%ecx
6cd47dcc:	c1 e9 10             	shr    $0x10,%ecx
6cd47dcf:	0f b6 c9             	movzbl %cl,%ecx
6cd47dd2:	89 d7                	mov    %edx,%edi
6cd47dd4:	c1 ef 18             	shr    $0x18,%edi
6cd47dd7:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47dde:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47de2:	0f b6 fe             	movzbl %dh,%edi
6cd47de5:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47dec:	0f b6 fa             	movzbl %dl,%edi
6cd47def:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47df6:	33 58 30             	xor    0x30(%eax),%ebx
6cd47df9:	31 cb                	xor    %ecx,%ebx
6cd47dfb:	89 d9                	mov    %ebx,%ecx
6cd47dfd:	c1 e9 10             	shr    $0x10,%ecx
6cd47e00:	0f b6 c9             	movzbl %cl,%ecx
6cd47e03:	89 df                	mov    %ebx,%edi
6cd47e05:	c1 ef 18             	shr    $0x18,%edi
6cd47e08:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47e0f:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47e13:	0f b6 ff             	movzbl %bh,%edi
6cd47e16:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47e1d:	0f b6 fb             	movzbl %bl,%edi
6cd47e20:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47e27:	33 50 2c             	xor    0x2c(%eax),%edx
6cd47e2a:	31 ca                	xor    %ecx,%edx
6cd47e2c:	89 d1                	mov    %edx,%ecx
6cd47e2e:	c1 e9 10             	shr    $0x10,%ecx
6cd47e31:	0f b6 c9             	movzbl %cl,%ecx
6cd47e34:	89 d7                	mov    %edx,%edi
6cd47e36:	c1 ef 18             	shr    $0x18,%edi
6cd47e39:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47e40:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47e44:	0f b6 fe             	movzbl %dh,%edi
6cd47e47:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47e4e:	0f b6 fa             	movzbl %dl,%edi
6cd47e51:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47e58:	33 58 28             	xor    0x28(%eax),%ebx
6cd47e5b:	31 cb                	xor    %ecx,%ebx
6cd47e5d:	89 d9                	mov    %ebx,%ecx
6cd47e5f:	c1 e9 10             	shr    $0x10,%ecx
6cd47e62:	0f b6 c9             	movzbl %cl,%ecx
6cd47e65:	89 df                	mov    %ebx,%edi
6cd47e67:	c1 ef 18             	shr    $0x18,%edi
6cd47e6a:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47e71:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47e75:	0f b6 ff             	movzbl %bh,%edi
6cd47e78:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47e7f:	0f b6 fb             	movzbl %bl,%edi
6cd47e82:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47e89:	33 50 24             	xor    0x24(%eax),%edx
6cd47e8c:	31 ca                	xor    %ecx,%edx
6cd47e8e:	89 d1                	mov    %edx,%ecx
6cd47e90:	c1 e9 10             	shr    $0x10,%ecx
6cd47e93:	0f b6 c9             	movzbl %cl,%ecx
6cd47e96:	89 d7                	mov    %edx,%edi
6cd47e98:	c1 ef 18             	shr    $0x18,%edi
6cd47e9b:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47ea2:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47ea6:	0f b6 fe             	movzbl %dh,%edi
6cd47ea9:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47eb0:	0f b6 fa             	movzbl %dl,%edi
6cd47eb3:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47eba:	33 58 20             	xor    0x20(%eax),%ebx
6cd47ebd:	31 cb                	xor    %ecx,%ebx
6cd47ebf:	89 d9                	mov    %ebx,%ecx
6cd47ec1:	c1 e9 10             	shr    $0x10,%ecx
6cd47ec4:	0f b6 c9             	movzbl %cl,%ecx
6cd47ec7:	89 df                	mov    %ebx,%edi
6cd47ec9:	c1 ef 18             	shr    $0x18,%edi
6cd47ecc:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47ed3:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47ed7:	0f b6 ff             	movzbl %bh,%edi
6cd47eda:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47ee1:	0f b6 fb             	movzbl %bl,%edi
6cd47ee4:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47eeb:	33 50 1c             	xor    0x1c(%eax),%edx
6cd47eee:	31 ca                	xor    %ecx,%edx
6cd47ef0:	89 d1                	mov    %edx,%ecx
6cd47ef2:	c1 e9 10             	shr    $0x10,%ecx
6cd47ef5:	0f b6 c9             	movzbl %cl,%ecx
6cd47ef8:	89 d7                	mov    %edx,%edi
6cd47efa:	c1 ef 18             	shr    $0x18,%edi
6cd47efd:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47f04:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47f08:	0f b6 fe             	movzbl %dh,%edi
6cd47f0b:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47f12:	0f b6 fa             	movzbl %dl,%edi
6cd47f15:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47f1c:	33 58 18             	xor    0x18(%eax),%ebx
6cd47f1f:	31 cb                	xor    %ecx,%ebx
6cd47f21:	89 d9                	mov    %ebx,%ecx
6cd47f23:	c1 e9 10             	shr    $0x10,%ecx
6cd47f26:	0f b6 c9             	movzbl %cl,%ecx
6cd47f29:	89 df                	mov    %ebx,%edi
6cd47f2b:	c1 ef 18             	shr    $0x18,%edi
6cd47f2e:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47f35:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47f39:	0f b6 ff             	movzbl %bh,%edi
6cd47f3c:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47f43:	0f b6 fb             	movzbl %bl,%edi
6cd47f46:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47f4d:	33 50 14             	xor    0x14(%eax),%edx
6cd47f50:	31 ca                	xor    %ecx,%edx
6cd47f52:	89 d1                	mov    %edx,%ecx
6cd47f54:	c1 e9 10             	shr    $0x10,%ecx
6cd47f57:	0f b6 c9             	movzbl %cl,%ecx
6cd47f5a:	89 d7                	mov    %edx,%edi
6cd47f5c:	c1 ef 18             	shr    $0x18,%edi
6cd47f5f:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47f66:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47f6a:	0f b6 fe             	movzbl %dh,%edi
6cd47f6d:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47f74:	0f b6 fa             	movzbl %dl,%edi
6cd47f77:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47f7e:	33 58 10             	xor    0x10(%eax),%ebx
6cd47f81:	31 cb                	xor    %ecx,%ebx
6cd47f83:	89 d9                	mov    %ebx,%ecx
6cd47f85:	c1 e9 10             	shr    $0x10,%ecx
6cd47f88:	0f b6 c9             	movzbl %cl,%ecx
6cd47f8b:	89 df                	mov    %ebx,%edi
6cd47f8d:	c1 ef 18             	shr    $0x18,%edi
6cd47f90:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47f97:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47f9b:	0f b6 ff             	movzbl %bh,%edi
6cd47f9e:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47fa5:	0f b6 fb             	movzbl %bl,%edi
6cd47fa8:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47faf:	33 50 0c             	xor    0xc(%eax),%edx
6cd47fb2:	31 ca                	xor    %ecx,%edx
6cd47fb4:	89 d1                	mov    %edx,%ecx
6cd47fb6:	c1 e9 10             	shr    $0x10,%ecx
6cd47fb9:	0f b6 c9             	movzbl %cl,%ecx
6cd47fbc:	89 d7                	mov    %edx,%edi
6cd47fbe:	c1 ef 18             	shr    $0x18,%edi
6cd47fc1:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47fc8:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd47fcc:	0f b6 fe             	movzbl %dh,%edi
6cd47fcf:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd47fd6:	0f b6 fa             	movzbl %dl,%edi
6cd47fd9:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd47fe0:	33 58 08             	xor    0x8(%eax),%ebx
6cd47fe3:	31 cb                	xor    %ecx,%ebx
6cd47fe5:	33 50 04             	xor    0x4(%eax),%edx
6cd47fe8:	89 d9                	mov    %ebx,%ecx
6cd47fea:	c1 e9 10             	shr    $0x10,%ecx
6cd47fed:	0f b6 c9             	movzbl %cl,%ecx
6cd47ff0:	89 df                	mov    %ebx,%edi
6cd47ff2:	c1 ef 18             	shr    $0x18,%edi
6cd47ff5:	8b 8c 88 48 04 00 00 	mov    0x448(%eax,%ecx,4),%ecx
6cd47ffc:	03 4c b8 48          	add    0x48(%eax,%edi,4),%ecx
6cd48000:	0f b6 ff             	movzbl %bh,%edi
6cd48003:	33 8c b8 48 08 00 00 	xor    0x848(%eax,%edi,4),%ecx
6cd4800a:	0f b6 fb             	movzbl %bl,%edi
6cd4800d:	03 8c b8 48 0c 00 00 	add    0xc48(%eax,%edi,4),%ecx
6cd48014:	33 18                	xor    (%eax),%ebx
6cd48016:	66 c1 c3 08          	rol    $0x8,%bx
6cd4801a:	c1 c3 10             	rol    $0x10,%ebx
6cd4801d:	66 c1 c3 08          	rol    $0x8,%bx
6cd48021:	31 ca                	xor    %ecx,%edx
6cd48023:	66 c1 c2 08          	rol    $0x8,%dx
6cd48027:	c1 c2 10             	rol    $0x10,%edx
6cd4802a:	66 c1 c2 08          	rol    $0x8,%dx
6cd4802e:	33 5d e8             	xor    -0x18(%ebp),%ebx
6cd48031:	8b 4d 0c             	mov    0xc(%ebp),%ecx
6cd48034:	89 1c b1             	mov    %ebx,(%ecx,%esi,4)
6cd48037:	33 55 e4             	xor    -0x1c(%ebp),%edx
6cd4803a:	89 54 b1 04          	mov    %edx,0x4(%ecx,%esi,4)
6cd4803e:	83 c6 02             	add    $0x2,%esi
6cd48041:	39 75 e0             	cmp    %esi,-0x20(%ebp)
6cd48044:	0f 87 82 fc ff ff    	ja     6cd47ccc <_bf_decrypt_buffer+0x30>
6cd4804a:	83 c4 14             	add    $0x14,%esp
6cd4804d:	5b                   	pop    %ebx
6cd4804e:	5e                   	pop    %esi
6cd4804f:	5f                   	pop    %edi
6cd48050:	c9                   	leave
6cd48051:	c3                   	ret
6cd48052:	90                   	nop
6cd48053:	90                   	nop

6cd48054 <__crc32>:
6cd48054:	55                   	push   %ebp
6cd48055:	89 e5                	mov    %esp,%ebp
6cd48057:	56                   	push   %esi
6cd48058:	53                   	push   %ebx
6cd48059:	8b 75 08             	mov    0x8(%ebp),%esi
6cd4805c:	8b 5d 0c             	mov    0xc(%ebp),%ebx
6cd4805f:	85 db                	test   %ebx,%ebx
6cd48061:	74 16                	je     6cd48079 <__crc32+0x25>
6cd48063:	31 d2                	xor    %edx,%edx
6cd48065:	31 c0                	xor    %eax,%eax
6cd48067:	90                   	nop
6cd48068:	0f b6 0c 16          	movzbl (%esi,%edx,1),%ecx
6cd4806c:	01 c8                	add    %ecx,%eax
6cd4806e:	d1 c0                	rol    %eax
6cd48070:	42                   	inc    %edx
6cd48071:	39 d3                	cmp    %edx,%ebx
6cd48073:	77 f3                	ja     6cd48068 <__crc32+0x14>
6cd48075:	5b                   	pop    %ebx
6cd48076:	5e                   	pop    %esi
6cd48077:	c9                   	leave
6cd48078:	c3                   	ret
6cd48079:	31 c0                	xor    %eax,%eax
6cd4807b:	eb f8                	jmp    6cd48075 <__crc32+0x21>
6cd4807d:	8d 76 00             	lea    0x0(%esi),%esi

6cd48080 <__crc32nl>:
6cd48080:	55                   	push   %ebp
6cd48081:	89 e5                	mov    %esp,%ebp
6cd48083:	56                   	push   %esi
6cd48084:	53                   	push   %ebx
6cd48085:	8b 75 08             	mov    0x8(%ebp),%esi
6cd48088:	8b 5d 0c             	mov    0xc(%ebp),%ebx
6cd4808b:	85 db                	test   %ebx,%ebx
6cd4808d:	74 22                	je     6cd480b1 <__crc32nl+0x31>
6cd4808f:	31 d2                	xor    %edx,%edx
6cd48091:	31 c0                	xor    %eax,%eax
6cd48093:	90                   	nop
6cd48094:	8a 0c 16             	mov    (%esi,%edx,1),%cl
6cd48097:	80 f9 0d             	cmp    $0xd,%cl
6cd4809a:	74 0c                	je     6cd480a8 <__crc32nl+0x28>
6cd4809c:	80 f9 0a             	cmp    $0xa,%cl
6cd4809f:	74 07                	je     6cd480a8 <__crc32nl+0x28>
6cd480a1:	0f b6 c9             	movzbl %cl,%ecx
6cd480a4:	01 c8                	add    %ecx,%eax
6cd480a6:	d1 c0                	rol    %eax
6cd480a8:	42                   	inc    %edx
6cd480a9:	39 d3                	cmp    %edx,%ebx
6cd480ab:	77 e7                	ja     6cd48094 <__crc32nl+0x14>
6cd480ad:	5b                   	pop    %ebx
6cd480ae:	5e                   	pop    %esi
6cd480af:	c9                   	leave
6cd480b0:	c3                   	ret
6cd480b1:	31 c0                	xor    %eax,%eax
6cd480b3:	eb f8                	jmp    6cd480ad <__crc32nl+0x2d>
6cd480b5:	90                   	nop
6cd480b6:	90                   	nop
6cd480b7:	90                   	nop

6cd480b8 <_CompressedStreamReadBits>:
6cd480b8:	55                   	push   %ebp
6cd480b9:	89 e5                	mov    %esp,%ebp
6cd480bb:	57                   	push   %edi
6cd480bc:	56                   	push   %esi
6cd480bd:	53                   	push   %ebx
6cd480be:	83 ec 08             	sub    $0x8,%esp
6cd480c1:	8b 55 08             	mov    0x8(%ebp),%edx
6cd480c4:	8b 5d 10             	mov    0x10(%ebp),%ebx
6cd480c7:	8b 42 18             	mov    0x18(%edx),%eax
6cd480ca:	25 ff ff 00 00       	and    $0xffff,%eax
6cd480cf:	89 42 18             	mov    %eax,0x18(%edx)
6cd480d2:	85 db                	test   %ebx,%ebx
6cd480d4:	74 54                	je     6cd4812a <_CompressedStreamReadBits+0x72>
6cd480d6:	8b 4a 1c             	mov    0x1c(%edx),%ecx
6cd480d9:	eb 0e                	jmp    6cd480e9 <_CompressedStreamReadBits+0x31>
6cd480db:	90                   	nop
6cd480dc:	49                   	dec    %ecx
6cd480dd:	d1 e0                	shl    %eax
6cd480df:	89 42 18             	mov    %eax,0x18(%edx)
6cd480e2:	89 4a 1c             	mov    %ecx,0x1c(%edx)
6cd480e5:	85 db                	test   %ebx,%ebx
6cd480e7:	74 41                	je     6cd4812a <_CompressedStreamReadBits+0x72>
6cd480e9:	4b                   	dec    %ebx
6cd480ea:	85 c9                	test   %ecx,%ecx
6cd480ec:	75 ee                	jne    6cd480dc <_CompressedStreamReadBits+0x24>
6cd480ee:	8b 4a 04             	mov    0x4(%edx),%ecx
6cd480f1:	89 4d ec             	mov    %ecx,-0x14(%ebp)
6cd480f4:	8b 72 0c             	mov    0xc(%edx),%esi
6cd480f7:	0f b6 0c 0e          	movzbl (%esi,%ecx,1),%ecx
6cd480fb:	8b 7d ec             	mov    -0x14(%ebp),%edi
6cd480fe:	47                   	inc    %edi
6cd480ff:	89 7a 04             	mov    %edi,0x4(%edx)
6cd48102:	c1 e1 08             	shl    $0x8,%ecx
6cd48105:	09 c1                	or     %eax,%ecx
6cd48107:	89 4a 18             	mov    %ecx,0x18(%edx)
6cd4810a:	0f b6 04 3e          	movzbl (%esi,%edi,1),%eax
6cd4810e:	8b 75 ec             	mov    -0x14(%ebp),%esi
6cd48111:	83 c6 02             	add    $0x2,%esi
6cd48114:	89 72 04             	mov    %esi,0x4(%edx)
6cd48117:	09 c8                	or     %ecx,%eax
6cd48119:	b9 0f 00 00 00       	mov    $0xf,%ecx
6cd4811e:	d1 e0                	shl    %eax
6cd48120:	89 42 18             	mov    %eax,0x18(%edx)
6cd48123:	89 4a 1c             	mov    %ecx,0x1c(%edx)
6cd48126:	85 db                	test   %ebx,%ebx
6cd48128:	75 bf                	jne    6cd480e9 <_CompressedStreamReadBits+0x31>
6cd4812a:	c1 e8 10             	shr    $0x10,%eax
6cd4812d:	8b 55 0c             	mov    0xc(%ebp),%edx
6cd48130:	89 02                	mov    %eax,(%edx)
6cd48132:	83 c4 08             	add    $0x8,%esp
6cd48135:	5b                   	pop    %ebx
6cd48136:	5e                   	pop    %esi
6cd48137:	5f                   	pop    %edi
6cd48138:	c9                   	leave
6cd48139:	c3                   	ret
6cd4813a:	66 90                	xchg   %ax,%ax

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
6cd484bb:	0f 85 69 02 00 00    	jne    6cd4872a <_lzss_decompress+0x5ee>
6cd484c1:	8d 70 01             	lea    0x1(%eax),%esi
6cd484c4:	0f b6 1c 01          	movzbl (%ecx,%eax,1),%ebx
6cd484c8:	c1 e3 08             	shl    $0x8,%ebx
6cd484cb:	83 c0 02             	add    $0x2,%eax
6cd484ce:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd484d2:	09 f3                	or     %esi,%ebx
6cd484d4:	09 da                	or     %ebx,%edx
6cd484d6:	c7 45 dc 0f 00 00 00 	movl   $0xf,-0x24(%ebp)
6cd484dd:	e9 56 fd ff ff       	jmp    6cd48238 <_lzss_decompress+0xfc>
6cd484e2:	66 90                	xchg   %ax,%ax
6cd484e4:	8d 34 12             	lea    (%edx,%edx,1),%esi
6cd484e7:	83 fb 01             	cmp    $0x1,%ebx
6cd484ea:	0f 85 01 01 00 00    	jne    6cd485f1 <_lzss_decompress+0x4b5>
6cd484f0:	8d 58 01             	lea    0x1(%eax),%ebx
6cd484f3:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd484f7:	c1 e2 08             	shl    $0x8,%edx
6cd484fa:	83 c0 02             	add    $0x2,%eax
6cd484fd:	0f b6 1c 19          	movzbl (%ecx,%ebx,1),%ebx
6cd48501:	09 da                	or     %ebx,%edx
6cd48503:	09 f2                	or     %esi,%edx
6cd48505:	8d 1c 95 00 00 00 00 	lea    0x0(,%edx,4),%ebx
6cd4850c:	be 0e 00 00 00       	mov    $0xe,%esi
6cd48511:	d1 e3                	shl    %ebx
6cd48513:	4e                   	dec    %esi
6cd48514:	0f 85 05 01 00 00    	jne    6cd4861f <_lzss_decompress+0x4e3>
6cd4851a:	8d 70 01             	lea    0x1(%eax),%esi
6cd4851d:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd48521:	c1 e2 08             	shl    $0x8,%edx
6cd48524:	83 c0 02             	add    $0x2,%eax
6cd48527:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd4852b:	09 f2                	or     %esi,%edx
6cd4852d:	09 da                	or     %ebx,%edx
6cd4852f:	8d 1c 95 00 00 00 00 	lea    0x0(,%edx,4),%ebx
6cd48536:	be 0e 00 00 00       	mov    $0xe,%esi
6cd4853b:	d1 e3                	shl    %ebx
6cd4853d:	4e                   	dec    %esi
6cd4853e:	0f 85 05 01 00 00    	jne    6cd48649 <_lzss_decompress+0x50d>
6cd48544:	8d 70 01             	lea    0x1(%eax),%esi
6cd48547:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd4854b:	c1 e2 08             	shl    $0x8,%edx
6cd4854e:	83 c0 02             	add    $0x2,%eax
6cd48551:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd48555:	09 f2                	or     %esi,%edx
6cd48557:	09 da                	or     %ebx,%edx
6cd48559:	8d 1c 95 00 00 00 00 	lea    0x0(,%edx,4),%ebx
6cd48560:	be 0e 00 00 00       	mov    $0xe,%esi
6cd48565:	d1 e3                	shl    %ebx
6cd48567:	4e                   	dec    %esi
6cd48568:	0f 85 05 01 00 00    	jne    6cd48673 <_lzss_decompress+0x537>
6cd4856e:	8d 70 01             	lea    0x1(%eax),%esi
6cd48571:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd48575:	c1 e2 08             	shl    $0x8,%edx
6cd48578:	83 c0 02             	add    $0x2,%eax
6cd4857b:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd4857f:	09 f2                	or     %esi,%edx
6cd48581:	09 da                	or     %ebx,%edx
6cd48583:	8d 34 95 00 00 00 00 	lea    0x0(,%edx,4),%esi
6cd4858a:	bb 0e 00 00 00       	mov    $0xe,%ebx
6cd4858f:	d1 e6                	shl    %esi
6cd48591:	89 f7                	mov    %esi,%edi
6cd48593:	c1 ef 10             	shr    $0x10,%edi
6cd48596:	81 e6 ff ff 00 00    	and    $0xffff,%esi
6cd4859c:	89 da                	mov    %ebx,%edx
6cd4859e:	4a                   	dec    %edx
6cd4859f:	0f 85 02 01 00 00    	jne    6cd486a7 <_lzss_decompress+0x56b>
6cd485a5:	8d 58 01             	lea    0x1(%eax),%ebx
6cd485a8:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd485ac:	c1 e2 08             	shl    $0x8,%edx
6cd485af:	83 c0 02             	add    $0x2,%eax
6cd485b2:	0f b6 1c 19          	movzbl (%ecx,%ebx,1),%ebx
6cd485b6:	09 da                	or     %ebx,%edx
6cd485b8:	09 f2                	or     %esi,%edx
6cd485ba:	8d 34 95 00 00 00 00 	lea    0x0(,%edx,4),%esi
6cd485c1:	bb 0e 00 00 00       	mov    $0xe,%ebx
6cd485c6:	8d 14 36             	lea    (%esi,%esi,1),%edx
6cd485c9:	4b                   	dec    %ebx
6cd485ca:	0f 85 fd 00 00 00    	jne    6cd486cd <_lzss_decompress+0x591>
6cd485d0:	8d 70 01             	lea    0x1(%eax),%esi
6cd485d3:	0f b6 1c 01          	movzbl (%ecx,%eax,1),%ebx
6cd485d7:	c1 e3 08             	shl    $0x8,%ebx
6cd485da:	83 c0 02             	add    $0x2,%eax
6cd485dd:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd485e1:	09 f3                	or     %esi,%ebx
6cd485e3:	09 da                	or     %ebx,%edx
6cd485e5:	c7 45 dc 0f 00 00 00 	movl   $0xf,-0x24(%ebp)
6cd485ec:	e9 9f fd ff ff       	jmp    6cd48390 <_lzss_decompress+0x254>
6cd485f1:	d1 e6                	shl    %esi
6cd485f3:	89 da                	mov    %ebx,%edx
6cd485f5:	83 ea 02             	sub    $0x2,%edx
6cd485f8:	0f 85 b8 fc ff ff    	jne    6cd482b6 <_lzss_decompress+0x17a>
6cd485fe:	8d 58 01             	lea    0x1(%eax),%ebx
6cd48601:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd48605:	c1 e2 08             	shl    $0x8,%edx
6cd48608:	83 c0 02             	add    $0x2,%eax
6cd4860b:	0f b6 1c 19          	movzbl (%ecx,%ebx,1),%ebx
6cd4860f:	09 da                	or     %ebx,%edx
6cd48611:	09 f2                	or     %esi,%edx
6cd48613:	8d 1c 95 00 00 00 00 	lea    0x0(,%edx,4),%ebx
6cd4861a:	be 0e 00 00 00       	mov    $0xe,%esi
6cd4861f:	d1 e3                	shl    %ebx
6cd48621:	4e                   	dec    %esi
6cd48622:	0f 85 bb fc ff ff    	jne    6cd482e3 <_lzss_decompress+0x1a7>
6cd48628:	8d 70 01             	lea    0x1(%eax),%esi
6cd4862b:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd4862f:	c1 e2 08             	shl    $0x8,%edx
6cd48632:	83 c0 02             	add    $0x2,%eax
6cd48635:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd48639:	09 f2                	or     %esi,%edx
6cd4863b:	09 da                	or     %ebx,%edx
6cd4863d:	8d 1c 95 00 00 00 00 	lea    0x0(,%edx,4),%ebx
6cd48644:	be 0e 00 00 00       	mov    $0xe,%esi
6cd48649:	d1 e3                	shl    %ebx
6cd4864b:	4e                   	dec    %esi
6cd4864c:	0f 85 bb fc ff ff    	jne    6cd4830d <_lzss_decompress+0x1d1>
6cd48652:	8d 70 01             	lea    0x1(%eax),%esi
6cd48655:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd48659:	c1 e2 08             	shl    $0x8,%edx
6cd4865c:	83 c0 02             	add    $0x2,%eax
6cd4865f:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd48663:	09 f2                	or     %esi,%edx
6cd48665:	09 da                	or     %ebx,%edx
6cd48667:	8d 1c 95 00 00 00 00 	lea    0x0(,%edx,4),%ebx
6cd4866e:	be 0e 00 00 00       	mov    $0xe,%esi
6cd48673:	8d 14 1b             	lea    (%ebx,%ebx,1),%edx
6cd48676:	89 f3                	mov    %esi,%ebx
6cd48678:	4b                   	dec    %ebx
6cd48679:	0f 85 b4 fc ff ff    	jne    6cd48333 <_lzss_decompress+0x1f7>
6cd4867f:	8d 58 01             	lea    0x1(%eax),%ebx
6cd48682:	0f b6 34 01          	movzbl (%ecx,%eax,1),%esi
6cd48686:	c1 e6 08             	shl    $0x8,%esi
6cd48689:	83 c0 02             	add    $0x2,%eax
6cd4868c:	0f b6 1c 19          	movzbl (%ecx,%ebx,1),%ebx
6cd48690:	09 de                	or     %ebx,%esi
6cd48692:	09 d6                	or     %edx,%esi
6cd48694:	c1 e6 02             	shl    $0x2,%esi
6cd48697:	89 f7                	mov    %esi,%edi
6cd48699:	c1 ef 10             	shr    $0x10,%edi
6cd4869c:	81 e6 ff ff 00 00    	and    $0xffff,%esi
6cd486a2:	ba 0e 00 00 00       	mov    $0xe,%edx
6cd486a7:	d1 e6                	shl    %esi
6cd486a9:	4a                   	dec    %edx
6cd486aa:	0f 85 b7 fc ff ff    	jne    6cd48367 <_lzss_decompress+0x22b>
6cd486b0:	8d 58 01             	lea    0x1(%eax),%ebx
6cd486b3:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd486b7:	c1 e2 08             	shl    $0x8,%edx
6cd486ba:	83 c0 02             	add    $0x2,%eax
6cd486bd:	0f b6 1c 19          	movzbl (%ecx,%ebx,1),%ebx
6cd486c1:	09 da                	or     %ebx,%edx
6cd486c3:	09 f2                	or     %esi,%edx
6cd486c5:	c1 e2 02             	shl    $0x2,%edx
6cd486c8:	bb 0e 00 00 00       	mov    $0xe,%ebx
6cd486cd:	4b                   	dec    %ebx
6cd486ce:	89 5d dc             	mov    %ebx,-0x24(%ebp)
6cd486d1:	e9 ba fc ff ff       	jmp    6cd48390 <_lzss_decompress+0x254>
6cd486d6:	d1 e6                	shl    %esi
6cd486d8:	89 da                	mov    %ebx,%edx
6cd486da:	83 ea 02             	sub    $0x2,%edx
6cd486dd:	0f 85 01 fb ff ff    	jne    6cd481e4 <_lzss_decompress+0xa8>
6cd486e3:	8d 58 01             	lea    0x1(%eax),%ebx
6cd486e6:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd486ea:	c1 e2 08             	shl    $0x8,%edx
6cd486ed:	83 c0 02             	add    $0x2,%eax
6cd486f0:	0f b6 1c 19          	movzbl (%ecx,%ebx,1),%ebx
6cd486f4:	09 da                	or     %ebx,%edx
6cd486f6:	09 f2                	or     %esi,%edx
6cd486f8:	8d 1c 95 00 00 00 00 	lea    0x0(,%edx,4),%ebx
6cd486ff:	be 0e 00 00 00       	mov    $0xe,%esi
6cd48704:	d1 e3                	shl    %ebx
6cd48706:	4e                   	dec    %esi
6cd48707:	0f 85 04 fb ff ff    	jne    6cd48211 <_lzss_decompress+0xd5>
6cd4870d:	8d 70 01             	lea    0x1(%eax),%esi
6cd48710:	0f b6 14 01          	movzbl (%ecx,%eax,1),%edx
6cd48714:	c1 e2 08             	shl    $0x8,%edx
6cd48717:	83 c0 02             	add    $0x2,%eax
6cd4871a:	0f b6 34 31          	movzbl (%ecx,%esi,1),%esi
6cd4871e:	09 f2                	or     %esi,%edx
6cd48720:	09 da                	or     %ebx,%edx
6cd48722:	c1 e2 02             	shl    $0x2,%edx
6cd48725:	be 0e 00 00 00       	mov    $0xe,%esi
6cd4872a:	4e                   	dec    %esi
6cd4872b:	89 75 dc             	mov    %esi,-0x24(%ebp)
6cd4872e:	e9 05 fb ff ff       	jmp    6cd48238 <_lzss_decompress+0xfc>
6cd48733:	8b 5d ec             	mov    -0x14(%ebp),%ebx
6cd48736:	8b 55 d8             	mov    -0x28(%ebp),%edx
6cd48739:	e9 f4 fc ff ff       	jmp    6cd48432 <_lzss_decompress+0x2f6>
6cd4873e:	66 90                	xchg   %ax,%ax

6cd48740 <_lzss_getdecompressedsize>:
6cd48740:	55                   	push   %ebp
6cd48741:	89 e5                	mov    %esp,%ebp
6cd48743:	53                   	push   %ebx
6cd48744:	8b 55 08             	mov    0x8(%ebp),%edx
6cd48747:	8b 4d 0c             	mov    0xc(%ebp),%ecx
6cd4874a:	0f b6 02             	movzbl (%edx),%eax
6cd4874d:	c1 e0 08             	shl    $0x8,%eax
6cd48750:	0f b6 5a 01          	movzbl 0x1(%edx),%ebx
6cd48754:	09 d8                	or     %ebx,%eax
6cd48756:	c1 e0 10             	shl    $0x10,%eax
6cd48759:	89 c3                	mov    %eax,%ebx
6cd4875b:	89 01                	mov    %eax,(%ecx)
6cd4875d:	0f b6 42 02          	movzbl 0x2(%edx),%eax
6cd48761:	c1 e0 08             	shl    $0x8,%eax
6cd48764:	0f b6 52 03          	movzbl 0x3(%edx),%edx
6cd48768:	09 d0                	or     %edx,%eax
6cd4876a:	09 d8                	or     %ebx,%eax
6cd4876c:	89 01                	mov    %eax,(%ecx)
6cd4876e:	31 c0                	xor    %eax,%eax
6cd48770:	5b                   	pop    %ebx
6cd48771:	c9                   	leave
6cd48772:	c3                   	ret
6cd48773:	90                   	nop

6cd48774 <_lz_decompress>:
6cd48774:	55                   	push   %ebp
6cd48775:	89 e5                	mov    %esp,%ebp
6cd48777:	57                   	push   %edi
6cd48778:	56                   	push   %esi
6cd48779:	53                   	push   %ebx
6cd4877a:	83 ec 1c             	sub    $0x1c,%esp
6cd4877d:	8b 75 08             	mov    0x8(%ebp),%esi
6cd48780:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd48783:	01 f0                	add    %esi,%eax
6cd48785:	89 45 e0             	mov    %eax,-0x20(%ebp)
6cd48788:	8b 4d 14             	mov    0x14(%ebp),%ecx
6cd4878b:	c7 01 00 00 00 00    	movl   $0x0,(%ecx)
6cd48791:	8a 1e                	mov    (%esi),%bl
6cd48793:	80 fb 11             	cmp    $0x11,%bl
6cd48796:	0f 86 bc 01 00 00    	jbe    6cd48958 <_lz_decompress+0x1e4>
6cd4879c:	0f b6 db             	movzbl %bl,%ebx
6cd4879f:	83 eb 11             	sub    $0x11,%ebx
6cd487a2:	89 5d f0             	mov    %ebx,-0x10(%ebp)
6cd487a5:	89 d9                	mov    %ebx,%ecx
6cd487a7:	8d 56 01             	lea    0x1(%esi),%edx
6cd487aa:	83 fb 03             	cmp    $0x3,%ebx
6cd487ad:	0f 86 6d 02 00 00    	jbe    6cd48a20 <_lz_decompress+0x2ac>
6cd487b3:	c1 eb 02             	shr    $0x2,%ebx
6cd487b6:	89 5d e4             	mov    %ebx,-0x1c(%ebp)
6cd487b9:	c1 e3 02             	shl    $0x2,%ebx
6cd487bc:	89 5d ec             	mov    %ebx,-0x14(%ebp)
6cd487bf:	0f 84 c7 03 00 00    	je     6cd48b8c <_lz_decompress+0x418>
6cd487c5:	83 f9 09             	cmp    $0x9,%ecx
6cd487c8:	0f 97 45 dc          	seta   -0x24(%ebp)
6cd487cc:	8b 45 10             	mov    0x10(%ebp),%eax
6cd487cf:	09 d0                	or     %edx,%eax
6cd487d1:	a8 03                	test   $0x3,%al
6cd487d3:	0f 94 c0             	sete   %al
6cd487d6:	20 45 dc             	and    %al,-0x24(%ebp)
6cd487d9:	8d 46 05             	lea    0x5(%esi),%eax
6cd487dc:	39 45 10             	cmp    %eax,0x10(%ebp)
6cd487df:	0f 97 c0             	seta   %al
6cd487e2:	8b 5d 10             	mov    0x10(%ebp),%ebx
6cd487e5:	83 c3 04             	add    $0x4,%ebx
6cd487e8:	39 da                	cmp    %ebx,%edx
6cd487ea:	0f 97 c3             	seta   %bl
6cd487ed:	09 d8                	or     %ebx,%eax
6cd487ef:	84 45 dc             	test   %al,-0x24(%ebp)
6cd487f2:	0f 84 94 03 00 00    	je     6cd48b8c <_lz_decompress+0x418>
6cd487f8:	31 c0                	xor    %eax,%eax
6cd487fa:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
6cd487fd:	8b 7d 10             	mov    0x10(%ebp),%edi
6cd48800:	8b 4c 86 01          	mov    0x1(%esi,%eax,4),%ecx
6cd48804:	89 0c 87             	mov    %ecx,(%edi,%eax,4)
6cd48807:	40                   	inc    %eax
6cd48808:	39 d8                	cmp    %ebx,%eax
6cd4880a:	72 f4                	jb     6cd48800 <_lz_decompress+0x8c>
6cd4880c:	8b 75 10             	mov    0x10(%ebp),%esi
6cd4880f:	03 75 ec             	add    -0x14(%ebp),%esi
6cd48812:	8b 7d ec             	mov    -0x14(%ebp),%edi
6cd48815:	8d 3c 3a             	lea    (%edx,%edi,1),%edi
6cd48818:	8b 4d f0             	mov    -0x10(%ebp),%ecx
6cd4881b:	2b 4d ec             	sub    -0x14(%ebp),%ecx
6cd4881e:	8b 5d ec             	mov    -0x14(%ebp),%ebx
6cd48821:	39 5d f0             	cmp    %ebx,-0x10(%ebp)
6cd48824:	74 0d                	je     6cd48833 <_lz_decompress+0xbf>
6cd48826:	31 c0                	xor    %eax,%eax
6cd48828:	8a 1c 07             	mov    (%edi,%eax,1),%bl
6cd4882b:	88 1c 06             	mov    %bl,(%esi,%eax,1)
6cd4882e:	40                   	inc    %eax
6cd4882f:	39 c8                	cmp    %ecx,%eax
6cd48831:	75 f5                	jne    6cd48828 <_lz_decompress+0xb4>
6cd48833:	8b 45 10             	mov    0x10(%ebp),%eax
6cd48836:	03 45 f0             	add    -0x10(%ebp),%eax
6cd48839:	8b 4d f0             	mov    -0x10(%ebp),%ecx
6cd4883c:	8d 0c 0a             	lea    (%edx,%ecx,1),%ecx
6cd4883f:	0f b6 19             	movzbl (%ecx),%ebx
6cd48842:	8d 51 01             	lea    0x1(%ecx),%edx
6cd48845:	83 fb 0f             	cmp    $0xf,%ebx
6cd48848:	77 47                	ja     6cd48891 <_lz_decompress+0x11d>
6cd4884a:	c1 eb 02             	shr    $0x2,%ebx
6cd4884d:	f7 db                	neg    %ebx
6cd4884f:	8d 9c 18 ff f7 ff ff 	lea    -0x801(%eax,%ebx,1),%ebx
6cd48856:	0f b6 51 01          	movzbl 0x1(%ecx),%edx
6cd4885a:	c1 e2 02             	shl    $0x2,%edx
6cd4885d:	29 d3                	sub    %edx,%ebx
6cd4885f:	8d 51 02             	lea    0x2(%ecx),%edx
6cd48862:	8a 0b                	mov    (%ebx),%cl
6cd48864:	88 08                	mov    %cl,(%eax)
6cd48866:	8a 4b 01             	mov    0x1(%ebx),%cl
6cd48869:	88 48 01             	mov    %cl,0x1(%eax)
6cd4886c:	8a 4b 02             	mov    0x2(%ebx),%cl
6cd4886f:	88 48 02             	mov    %cl,0x2(%eax)
6cd48872:	83 c0 03             	add    $0x3,%eax
6cd48875:	0f b6 4a fe          	movzbl -0x2(%edx),%ecx
6cd48879:	83 e1 03             	and    $0x3,%ecx
6cd4887c:	0f 85 a1 01 00 00    	jne    6cd48a23 <_lz_decompress+0x2af>
6cd48882:	8a 1a                	mov    (%edx),%bl
6cd48884:	0f b6 db             	movzbl %bl,%ebx
6cd48887:	42                   	inc    %edx
6cd48888:	83 fb 0f             	cmp    $0xf,%ebx
6cd4888b:	0f 86 d9 00 00 00    	jbe    6cd4896a <_lz_decompress+0x1f6>
6cd48891:	83 fb 3f             	cmp    $0x3f,%ebx
6cd48894:	0f 86 d6 01 00 00    	jbe    6cd48a70 <_lz_decompress+0x2fc>
6cd4889a:	66 90                	xchg   %ax,%ax
6cd4889c:	89 d9                	mov    %ebx,%ecx
6cd4889e:	c1 e9 02             	shr    $0x2,%ecx
6cd488a1:	83 e1 07             	and    $0x7,%ecx
6cd488a4:	f7 d9                	neg    %ecx
6cd488a6:	8d 74 08 ff          	lea    -0x1(%eax,%ecx,1),%esi
6cd488aa:	0f b6 0a             	movzbl (%edx),%ecx
6cd488ad:	c1 e1 03             	shl    $0x3,%ecx
6cd488b0:	29 ce                	sub    %ecx,%esi
6cd488b2:	42                   	inc    %edx
6cd488b3:	c1 eb 05             	shr    $0x5,%ebx
6cd488b6:	4b                   	dec    %ebx
6cd488b7:	89 5d ec             	mov    %ebx,-0x14(%ebp)
6cd488ba:	8a 0e                	mov    (%esi),%cl
6cd488bc:	88 08                	mov    %cl,(%eax)
6cd488be:	8a 4e 01             	mov    0x1(%esi),%cl
6cd488c1:	88 48 01             	mov    %cl,0x1(%eax)
6cd488c4:	8d 78 02             	lea    0x2(%eax),%edi
6cd488c7:	89 7d e8             	mov    %edi,-0x18(%ebp)
6cd488ca:	8d 7e 02             	lea    0x2(%esi),%edi
6cd488cd:	8b 4d ec             	mov    -0x14(%ebp),%ecx
6cd488d0:	c1 e9 02             	shr    $0x2,%ecx
6cd488d3:	89 4d f0             	mov    %ecx,-0x10(%ebp)
6cd488d6:	c1 e1 02             	shl    $0x2,%ecx
6cd488d9:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
6cd488dc:	0f 84 9f 02 00 00    	je     6cd48b81 <_lz_decompress+0x40d>
6cd488e2:	83 7d ec 09          	cmpl   $0x9,-0x14(%ebp)
6cd488e6:	0f 97 45 db          	seta   -0x25(%ebp)
6cd488ea:	8b 4d e8             	mov    -0x18(%ebp),%ecx
6cd488ed:	09 f9                	or     %edi,%ecx
6cd488ef:	83 e1 03             	and    $0x3,%ecx
6cd488f2:	0f 94 c1             	sete   %cl
6cd488f5:	20 4d db             	and    %cl,-0x25(%ebp)
6cd488f8:	8d 4e 06             	lea    0x6(%esi),%ecx
6cd488fb:	39 4d e8             	cmp    %ecx,-0x18(%ebp)
6cd488fe:	0f 97 c1             	seta   %cl
6cd48901:	8d 58 06             	lea    0x6(%eax),%ebx
6cd48904:	39 df                	cmp    %ebx,%edi
6cd48906:	0f 97 c3             	seta   %bl
6cd48909:	09 d9                	or     %ebx,%ecx
6cd4890b:	84 4d db             	test   %cl,-0x25(%ebp)
6cd4890e:	0f 84 6d 02 00 00    	je     6cd48b81 <_lz_decompress+0x40d>
6cd48914:	31 c9                	xor    %ecx,%ecx
6cd48916:	66 90                	xchg   %ax,%ax
6cd48918:	8b 5c 8e 02          	mov    0x2(%esi,%ecx,4),%ebx
6cd4891c:	89 5c 88 02          	mov    %ebx,0x2(%eax,%ecx,4)
6cd48920:	41                   	inc    %ecx
6cd48921:	3b 4d f0             	cmp    -0x10(%ebp),%ecx
6cd48924:	72 f2                	jb     6cd48918 <_lz_decompress+0x1a4>
6cd48926:	8b 5d e8             	mov    -0x18(%ebp),%ebx
6cd48929:	03 5d e4             	add    -0x1c(%ebp),%ebx
6cd4892c:	8b 75 ec             	mov    -0x14(%ebp),%esi
6cd4892f:	2b 75 e4             	sub    -0x1c(%ebp),%esi
6cd48932:	03 7d e4             	add    -0x1c(%ebp),%edi
6cd48935:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd48938:	39 45 ec             	cmp    %eax,-0x14(%ebp)
6cd4893b:	74 0e                	je     6cd4894b <_lz_decompress+0x1d7>
6cd4893d:	31 c0                	xor    %eax,%eax
6cd4893f:	90                   	nop
6cd48940:	8a 0c 07             	mov    (%edi,%eax,1),%cl
6cd48943:	88 0c 03             	mov    %cl,(%ebx,%eax,1)
6cd48946:	40                   	inc    %eax
6cd48947:	39 c6                	cmp    %eax,%esi
6cd48949:	75 f5                	jne    6cd48940 <_lz_decompress+0x1cc>
6cd4894b:	8b 45 e8             	mov    -0x18(%ebp),%eax
6cd4894e:	03 45 ec             	add    -0x14(%ebp),%eax
6cd48951:	e9 1f ff ff ff       	jmp    6cd48875 <_lz_decompress+0x101>
6cd48956:	66 90                	xchg   %ax,%ax
6cd48958:	89 f2                	mov    %esi,%edx
6cd4895a:	8b 45 10             	mov    0x10(%ebp),%eax
6cd4895d:	0f b6 db             	movzbl %bl,%ebx
6cd48960:	42                   	inc    %edx
6cd48961:	83 fb 0f             	cmp    $0xf,%ebx
6cd48964:	0f 87 27 ff ff ff    	ja     6cd48891 <_lz_decompress+0x11d>
6cd4896a:	85 db                	test   %ebx,%ebx
6cd4896c:	0f 84 d6 00 00 00    	je     6cd48a48 <_lz_decompress+0x2d4>
6cd48972:	8a 0a                	mov    (%edx),%cl
6cd48974:	88 08                	mov    %cl,(%eax)
6cd48976:	8a 4a 01             	mov    0x1(%edx),%cl
6cd48979:	88 48 01             	mov    %cl,0x1(%eax)
6cd4897c:	8a 4a 02             	mov    0x2(%edx),%cl
6cd4897f:	88 48 02             	mov    %cl,0x2(%eax)
6cd48982:	8d 70 03             	lea    0x3(%eax),%esi
6cd48985:	89 75 f0             	mov    %esi,-0x10(%ebp)
6cd48988:	8d 7a 03             	lea    0x3(%edx),%edi
6cd4898b:	89 7d ec             	mov    %edi,-0x14(%ebp)
6cd4898e:	89 df                	mov    %ebx,%edi
6cd48990:	c1 ef 02             	shr    $0x2,%edi
6cd48993:	89 f9                	mov    %edi,%ecx
6cd48995:	c1 e1 02             	shl    $0x2,%ecx
6cd48998:	89 4d e8             	mov    %ecx,-0x18(%ebp)
6cd4899b:	0f 84 f5 01 00 00    	je     6cd48b96 <_lz_decompress+0x422>
6cd489a1:	83 fb 09             	cmp    $0x9,%ebx
6cd489a4:	0f 97 45 dc          	seta   -0x24(%ebp)
6cd489a8:	8b 4d ec             	mov    -0x14(%ebp),%ecx
6cd489ab:	09 f1                	or     %esi,%ecx
6cd489ad:	83 e1 03             	and    $0x3,%ecx
6cd489b0:	0f 94 c1             	sete   %cl
6cd489b3:	20 4d dc             	and    %cl,-0x24(%ebp)
6cd489b6:	8d 4a 07             	lea    0x7(%edx),%ecx
6cd489b9:	39 ce                	cmp    %ecx,%esi
6cd489bb:	0f 97 45 db          	seta   -0x25(%ebp)
6cd489bf:	8d 48 07             	lea    0x7(%eax),%ecx
6cd489c2:	39 4d ec             	cmp    %ecx,-0x14(%ebp)
6cd489c5:	0f 97 c1             	seta   %cl
6cd489c8:	08 4d db             	or     %cl,-0x25(%ebp)
6cd489cb:	8a 4d db             	mov    -0x25(%ebp),%cl
6cd489ce:	84 4d dc             	test   %cl,-0x24(%ebp)
6cd489d1:	0f 84 bf 01 00 00    	je     6cd48b96 <_lz_decompress+0x422>
6cd489d7:	31 c9                	xor    %ecx,%ecx
6cd489d9:	8d 76 00             	lea    0x0(%esi),%esi
6cd489dc:	8b 74 8a 03          	mov    0x3(%edx,%ecx,4),%esi
6cd489e0:	89 74 88 03          	mov    %esi,0x3(%eax,%ecx,4)
6cd489e4:	41                   	inc    %ecx
6cd489e5:	39 cf                	cmp    %ecx,%edi
6cd489e7:	77 f3                	ja     6cd489dc <_lz_decompress+0x268>
6cd489e9:	8b 55 f0             	mov    -0x10(%ebp),%edx
6cd489ec:	03 55 e8             	add    -0x18(%ebp),%edx
6cd489ef:	8b 4d ec             	mov    -0x14(%ebp),%ecx
6cd489f2:	03 4d e8             	add    -0x18(%ebp),%ecx
6cd489f5:	89 de                	mov    %ebx,%esi
6cd489f7:	2b 75 e8             	sub    -0x18(%ebp),%esi
6cd489fa:	3b 5d e8             	cmp    -0x18(%ebp),%ebx
6cd489fd:	74 10                	je     6cd48a0f <_lz_decompress+0x29b>
6cd489ff:	31 c0                	xor    %eax,%eax
6cd48a01:	89 d7                	mov    %edx,%edi
6cd48a03:	90                   	nop
6cd48a04:	8a 14 01             	mov    (%ecx,%eax,1),%dl
6cd48a07:	88 14 07             	mov    %dl,(%edi,%eax,1)
6cd48a0a:	40                   	inc    %eax
6cd48a0b:	39 c6                	cmp    %eax,%esi
6cd48a0d:	75 f5                	jne    6cd48a04 <_lz_decompress+0x290>
6cd48a0f:	8b 45 f0             	mov    -0x10(%ebp),%eax
6cd48a12:	01 d8                	add    %ebx,%eax
6cd48a14:	8b 4d ec             	mov    -0x14(%ebp),%ecx
6cd48a17:	01 d9                	add    %ebx,%ecx
6cd48a19:	e9 21 fe ff ff       	jmp    6cd4883f <_lz_decompress+0xcb>
6cd48a1e:	66 90                	xchg   %ax,%ax
6cd48a20:	8b 45 10             	mov    0x10(%ebp),%eax
6cd48a23:	31 db                	xor    %ebx,%ebx
6cd48a25:	89 c6                	mov    %eax,%esi
6cd48a27:	90                   	nop
6cd48a28:	8a 04 1a             	mov    (%edx,%ebx,1),%al
6cd48a2b:	88 04 1e             	mov    %al,(%esi,%ebx,1)
6cd48a2e:	43                   	inc    %ebx
6cd48a2f:	39 d9                	cmp    %ebx,%ecx
6cd48a31:	75 f5                	jne    6cd48a28 <_lz_decompress+0x2b4>
6cd48a33:	89 f0                	mov    %esi,%eax
6cd48a35:	01 c8                	add    %ecx,%eax
6cd48a37:	01 ca                	add    %ecx,%edx
6cd48a39:	0f b6 1a             	movzbl (%edx),%ebx
6cd48a3c:	42                   	inc    %edx
6cd48a3d:	83 fb 3f             	cmp    $0x3f,%ebx
6cd48a40:	76 2e                	jbe    6cd48a70 <_lz_decompress+0x2fc>
6cd48a42:	e9 55 fe ff ff       	jmp    6cd4889c <_lz_decompress+0x128>
6cd48a47:	90                   	nop
6cd48a48:	8a 0a                	mov    (%edx),%cl
6cd48a4a:	84 c9                	test   %cl,%cl
6cd48a4c:	0f 85 fa 00 00 00    	jne    6cd48b4c <_lz_decompress+0x3d8>
6cd48a52:	66 90                	xchg   %ax,%ax
6cd48a54:	81 c3 ff 00 00 00    	add    $0xff,%ebx
6cd48a5a:	42                   	inc    %edx
6cd48a5b:	8a 0a                	mov    (%edx),%cl
6cd48a5d:	84 c9                	test   %cl,%cl
6cd48a5f:	74 f3                	je     6cd48a54 <_lz_decompress+0x2e0>
6cd48a61:	83 c3 0f             	add    $0xf,%ebx
6cd48a64:	0f b6 c9             	movzbl %cl,%ecx
6cd48a67:	8d 1c 19             	lea    (%ecx,%ebx,1),%ebx
6cd48a6a:	42                   	inc    %edx
6cd48a6b:	e9 02 ff ff ff       	jmp    6cd48972 <_lz_decompress+0x1fe>
6cd48a70:	83 fb 1f             	cmp    $0x1f,%ebx
6cd48a73:	76 4f                	jbe    6cd48ac4 <_lz_decompress+0x350>
6cd48a75:	83 e3 1f             	and    $0x1f,%ebx
6cd48a78:	89 5d ec             	mov    %ebx,-0x14(%ebp)
6cd48a7b:	75 24                	jne    6cd48aa1 <_lz_decompress+0x32d>
6cd48a7d:	8a 0a                	mov    (%edx),%cl
6cd48a7f:	84 c9                	test   %cl,%cl
6cd48a81:	0f 85 ec 00 00 00    	jne    6cd48b73 <_lz_decompress+0x3ff>
6cd48a87:	90                   	nop
6cd48a88:	81 c3 ff 00 00 00    	add    $0xff,%ebx
6cd48a8e:	42                   	inc    %edx
6cd48a8f:	8a 0a                	mov    (%edx),%cl
6cd48a91:	84 c9                	test   %cl,%cl
6cd48a93:	74 f3                	je     6cd48a88 <_lz_decompress+0x314>
6cd48a95:	83 c3 1f             	add    $0x1f,%ebx
6cd48a98:	0f b6 c9             	movzbl %cl,%ecx
6cd48a9b:	01 d9                	add    %ebx,%ecx
6cd48a9d:	89 4d ec             	mov    %ecx,-0x14(%ebp)
6cd48aa0:	42                   	inc    %edx
6cd48aa1:	0f b6 4a 01          	movzbl 0x1(%edx),%ecx
6cd48aa5:	c1 e1 06             	shl    $0x6,%ecx
6cd48aa8:	8a 1a                	mov    (%edx),%bl
6cd48aaa:	c0 eb 02             	shr    $0x2,%bl
6cd48aad:	0f b6 db             	movzbl %bl,%ebx
6cd48ab0:	8d 1c 19             	lea    (%ecx,%ebx,1),%ebx
6cd48ab3:	f7 db                	neg    %ebx
6cd48ab5:	8d 74 18 ff          	lea    -0x1(%eax,%ebx,1),%esi
6cd48ab9:	83 c2 02             	add    $0x2,%edx
6cd48abc:	e9 f9 fd ff ff       	jmp    6cd488ba <_lz_decompress+0x146>
6cd48ac1:	8d 76 00             	lea    0x0(%esi),%esi
6cd48ac4:	83 fb 0f             	cmp    $0xf,%ebx
6cd48ac7:	76 5f                	jbe    6cd48b28 <_lz_decompress+0x3b4>
6cd48ac9:	89 d9                	mov    %ebx,%ecx
6cd48acb:	83 e1 08             	and    $0x8,%ecx
6cd48ace:	c1 e1 0b             	shl    $0xb,%ecx
6cd48ad1:	89 c6                	mov    %eax,%esi
6cd48ad3:	29 ce                	sub    %ecx,%esi
6cd48ad5:	83 e3 07             	and    $0x7,%ebx
6cd48ad8:	89 5d ec             	mov    %ebx,-0x14(%ebp)
6cd48adb:	75 25                	jne    6cd48b02 <_lz_decompress+0x38e>
6cd48add:	8a 0a                	mov    (%edx),%cl
6cd48adf:	84 c9                	test   %cl,%cl
6cd48ae1:	75 11                	jne    6cd48af4 <_lz_decompress+0x380>
6cd48ae3:	90                   	nop
6cd48ae4:	81 c3 ff 00 00 00    	add    $0xff,%ebx
6cd48aea:	42                   	inc    %edx
6cd48aeb:	8a 0a                	mov    (%edx),%cl
6cd48aed:	84 c9                	test   %cl,%cl
6cd48aef:	74 f3                	je     6cd48ae4 <_lz_decompress+0x370>
6cd48af1:	89 5d ec             	mov    %ebx,-0x14(%ebp)
6cd48af4:	0f b6 c9             	movzbl %cl,%ecx
6cd48af7:	8b 5d ec             	mov    -0x14(%ebp),%ebx
6cd48afa:	8d 5c 0b 07          	lea    0x7(%ebx,%ecx,1),%ebx
6cd48afe:	89 5d ec             	mov    %ebx,-0x14(%ebp)
6cd48b01:	42                   	inc    %edx
6cd48b02:	0f b6 5a 01          	movzbl 0x1(%edx),%ebx
6cd48b06:	c1 e3 06             	shl    $0x6,%ebx
6cd48b09:	8a 0a                	mov    (%edx),%cl
6cd48b0b:	c0 e9 02             	shr    $0x2,%cl
6cd48b0e:	0f b6 c9             	movzbl %cl,%ecx
6cd48b11:	8d 0c 0b             	lea    (%ebx,%ecx,1),%ecx
6cd48b14:	29 ce                	sub    %ecx,%esi
6cd48b16:	83 c2 02             	add    $0x2,%edx
6cd48b19:	39 c6                	cmp    %eax,%esi
6cd48b1b:	74 39                	je     6cd48b56 <_lz_decompress+0x3e2>
6cd48b1d:	81 ee 00 40 00 00    	sub    $0x4000,%esi
6cd48b23:	e9 92 fd ff ff       	jmp    6cd488ba <_lz_decompress+0x146>
6cd48b28:	c1 eb 02             	shr    $0x2,%ebx
6cd48b2b:	f7 db                	neg    %ebx
6cd48b2d:	8d 4c 18 ff          	lea    -0x1(%eax,%ebx,1),%ecx
6cd48b31:	0f b6 1a             	movzbl (%edx),%ebx
6cd48b34:	c1 e3 02             	shl    $0x2,%ebx
6cd48b37:	29 d9                	sub    %ebx,%ecx
6cd48b39:	42                   	inc    %edx
6cd48b3a:	8a 19                	mov    (%ecx),%bl
6cd48b3c:	88 18                	mov    %bl,(%eax)
6cd48b3e:	8a 49 01             	mov    0x1(%ecx),%cl
6cd48b41:	88 48 01             	mov    %cl,0x1(%eax)
6cd48b44:	83 c0 02             	add    $0x2,%eax
6cd48b47:	e9 29 fd ff ff       	jmp    6cd48875 <_lz_decompress+0x101>
6cd48b4c:	bb 0f 00 00 00       	mov    $0xf,%ebx
6cd48b51:	e9 0e ff ff ff       	jmp    6cd48a64 <_lz_decompress+0x2f0>
6cd48b56:	2b 45 10             	sub    0x10(%ebp),%eax
6cd48b59:	8b 4d 14             	mov    0x14(%ebp),%ecx
6cd48b5c:	89 01                	mov    %eax,(%ecx)
6cd48b5e:	3b 55 e0             	cmp    -0x20(%ebp),%edx
6cd48b61:	74 1a                	je     6cd48b7d <_lz_decompress+0x409>
6cd48b63:	19 c0                	sbb    %eax,%eax
6cd48b65:	83 e0 fc             	and    $0xfffffffc,%eax
6cd48b68:	83 e8 04             	sub    $0x4,%eax
6cd48b6b:	83 c4 1c             	add    $0x1c,%esp
6cd48b6e:	5b                   	pop    %ebx
6cd48b6f:	5e                   	pop    %esi
6cd48b70:	5f                   	pop    %edi
6cd48b71:	c9                   	leave
6cd48b72:	c3                   	ret
6cd48b73:	bb 1f 00 00 00       	mov    $0x1f,%ebx
6cd48b78:	e9 1b ff ff ff       	jmp    6cd48a98 <_lz_decompress+0x324>
6cd48b7d:	31 c0                	xor    %eax,%eax
6cd48b7f:	eb ea                	jmp    6cd48b6b <_lz_decompress+0x3f7>
6cd48b81:	8b 75 ec             	mov    -0x14(%ebp),%esi
6cd48b84:	8b 5d e8             	mov    -0x18(%ebp),%ebx
6cd48b87:	e9 b1 fd ff ff       	jmp    6cd4893d <_lz_decompress+0x1c9>
6cd48b8c:	89 d7                	mov    %edx,%edi
6cd48b8e:	8b 75 10             	mov    0x10(%ebp),%esi
6cd48b91:	e9 90 fc ff ff       	jmp    6cd48826 <_lz_decompress+0xb2>
6cd48b96:	89 de                	mov    %ebx,%esi
6cd48b98:	8b 4d ec             	mov    -0x14(%ebp),%ecx
6cd48b9b:	8b 55 f0             	mov    -0x10(%ebp),%edx
6cd48b9e:	e9 5c fe ff ff       	jmp    6cd489ff <_lz_decompress+0x28b>
6cd48ba3:	90                   	nop

6cd48ba4 <_decode_license>:
6cd48ba4:	55                   	push   %ebp
6cd48ba5:	89 e5                	mov    %esp,%ebp
6cd48ba7:	57                   	push   %edi
6cd48ba8:	56                   	push   %esi
6cd48ba9:	53                   	push   %ebx
6cd48baa:	83 ec 2c             	sub    $0x2c,%esp
6cd48bad:	8b 75 08             	mov    0x8(%ebp),%esi
6cd48bb0:	8b 5d 0c             	mov    0xc(%ebp),%ebx
6cd48bb3:	c7 83 28 07 00 00 00 	movl   $0x0,0x728(%ebx)
6cd48bba:	00 00 00 
6cd48bbd:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
6cd48bc4:	89 34 24             	mov    %esi,(%esp)
6cd48bc7:	e8 08 cc ff ff       	call   6cd457d4 <__decode_char>
6cd48bcc:	3c ff                	cmp    $0xff,%al
6cd48bce:	74 40                	je     6cd48c10 <_decode_license+0x6c>
6cd48bd0:	8b 15 e0 50 d5 6c    	mov    0x6cd550e0,%edx
6cd48bd6:	85 d2                	test   %edx,%edx
6cd48bd8:	75 36                	jne    6cd48c10 <_decode_license+0x6c>
6cd48bda:	3c 0b                	cmp    $0xb,%al
6cd48bdc:	77 e6                	ja     6cd48bc4 <_decode_license+0x20>
6cd48bde:	0f b6 c0             	movzbl %al,%eax
6cd48be1:	ff 24 85 80 46 d5 6c 	jmp    *0x6cd54680(,%eax,4)
6cd48be8:	8b bb c8 08 00 00    	mov    0x8c8(%ebx),%edi
6cd48bee:	89 34 24             	mov    %esi,(%esp)
6cd48bf1:	e8 92 ce ff ff       	call   6cd45a88 <__decode_str_noalloc>
6cd48bf6:	89 84 bb 38 07 00 00 	mov    %eax,0x738(%ebx,%edi,4)
6cd48bfd:	ff 83 c8 08 00 00    	incl   0x8c8(%ebx)
6cd48c03:	89 34 24             	mov    %esi,(%esp)
6cd48c06:	e8 c9 cb ff ff       	call   6cd457d4 <__decode_char>
6cd48c0b:	3c ff                	cmp    $0xff,%al
6cd48c0d:	75 c1                	jne    6cd48bd0 <_decode_license+0x2c>
6cd48c0f:	90                   	nop
6cd48c10:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
6cd48c16:	85 c0                	test   %eax,%eax
6cd48c18:	74 3c                	je     6cd48c56 <_decode_license+0xb2>
6cd48c1a:	c1 e0 02             	shl    $0x2,%eax
6cd48c1d:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd48c21:	8b 83 20 07 00 00    	mov    0x720(%ebx),%eax
6cd48c27:	89 04 24             	mov    %eax,(%esp)
6cd48c2a:	e8 e1 23 00 00       	call   6cd4b010 <_ruby_xrealloc>
6cd48c2f:	89 83 20 07 00 00    	mov    %eax,0x720(%ebx)
6cd48c35:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
6cd48c3b:	c1 e0 02             	shl    $0x2,%eax
6cd48c3e:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd48c42:	8b 83 24 07 00 00    	mov    0x724(%ebx),%eax
6cd48c48:	89 04 24             	mov    %eax,(%esp)
6cd48c4b:	e8 c0 23 00 00       	call   6cd4b010 <_ruby_xrealloc>
6cd48c50:	89 83 24 07 00 00    	mov    %eax,0x724(%ebx)
6cd48c56:	83 c4 2c             	add    $0x2c,%esp
6cd48c59:	5b                   	pop    %ebx
6cd48c5a:	5e                   	pop    %esi
6cd48c5b:	5f                   	pop    %edi
6cd48c5c:	c9                   	leave
6cd48c5d:	c3                   	ret
6cd48c5e:	66 90                	xchg   %ax,%ax
6cd48c60:	89 34 24             	mov    %esi,(%esp)
6cd48c63:	e8 ac cb ff ff       	call   6cd45814 <__decode_long>
6cd48c68:	89 83 30 07 00 00    	mov    %eax,0x730(%ebx)
6cd48c6e:	89 34 24             	mov    %esi,(%esp)
6cd48c71:	e8 9e cb ff ff       	call   6cd45814 <__decode_long>
6cd48c76:	89 83 34 07 00 00    	mov    %eax,0x734(%ebx)
6cd48c7c:	e9 43 ff ff ff       	jmp    6cd48bc4 <_decode_license+0x20>
6cd48c81:	8d 76 00             	lea    0x0(%esi),%esi
6cd48c84:	89 34 24             	mov    %esi,(%esp)
6cd48c87:	e8 fc cd ff ff       	call   6cd45a88 <__decode_str_noalloc>
6cd48c8c:	89 83 2c 07 00 00    	mov    %eax,0x72c(%ebx)
6cd48c92:	e9 2d ff ff ff       	jmp    6cd48bc4 <_decode_license+0x20>
6cd48c97:	90                   	nop
6cd48c98:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
6cd48c9b:	85 c9                	test   %ecx,%ecx
6cd48c9d:	0f 84 71 01 00 00    	je     6cd48e14 <_decode_license+0x270>
6cd48ca3:	8b bb 28 07 00 00    	mov    0x728(%ebx),%edi
6cd48ca9:	39 7d e4             	cmp    %edi,-0x1c(%ebp)
6cd48cac:	0f 84 98 01 00 00    	je     6cd48e4a <_decode_license+0x2a6>
6cd48cb2:	c1 e7 02             	shl    $0x2,%edi
6cd48cb5:	03 bb 20 07 00 00    	add    0x720(%ebx),%edi
6cd48cbb:	89 34 24             	mov    %esi,(%esp)
6cd48cbe:	e8 c5 cd ff ff       	call   6cd45a88 <__decode_str_noalloc>
6cd48cc3:	89 07                	mov    %eax,(%edi)
6cd48cc5:	8b bb 28 07 00 00    	mov    0x728(%ebx),%edi
6cd48ccb:	c1 e7 02             	shl    $0x2,%edi
6cd48cce:	03 bb 24 07 00 00    	add    0x724(%ebx),%edi
6cd48cd4:	89 34 24             	mov    %esi,(%esp)
6cd48cd7:	e8 ac cd ff ff       	call   6cd45a88 <__decode_str_noalloc>
6cd48cdc:	89 07                	mov    %eax,(%edi)
6cd48cde:	ff 83 28 07 00 00    	incl   0x728(%ebx)
6cd48ce4:	e9 db fe ff ff       	jmp    6cd48bc4 <_decode_license+0x20>
6cd48ce9:	8d 76 00             	lea    0x0(%esi),%esi
6cd48cec:	89 34 24             	mov    %esi,(%esp)
6cd48cef:	e8 94 cd ff ff       	call   6cd45a88 <__decode_str_noalloc>
6cd48cf4:	89 83 1c 07 00 00    	mov    %eax,0x71c(%ebx)
6cd48cfa:	e9 c5 fe ff ff       	jmp    6cd48bc4 <_decode_license+0x20>
6cd48cff:	90                   	nop
6cd48d00:	89 34 24             	mov    %esi,(%esp)
6cd48d03:	e8 0c cb ff ff       	call   6cd45814 <__decode_long>
6cd48d08:	89 83 18 07 00 00    	mov    %eax,0x718(%ebx)
6cd48d0e:	e9 b1 fe ff ff       	jmp    6cd48bc4 <_decode_license+0x20>
6cd48d13:	90                   	nop
6cd48d14:	89 34 24             	mov    %esi,(%esp)
6cd48d17:	e8 f8 ca ff ff       	call   6cd45814 <__decode_long>
6cd48d1c:	89 83 14 07 00 00    	mov    %eax,0x714(%ebx)
6cd48d22:	e9 9d fe ff ff       	jmp    6cd48bc4 <_decode_license+0x20>
6cd48d27:	90                   	nop
6cd48d28:	8b bb 7c 05 00 00    	mov    0x57c(%ebx),%edi
6cd48d2e:	89 34 24             	mov    %esi,(%esp)
6cd48d31:	e8 9e ca ff ff       	call   6cd457d4 <__decode_char>
6cd48d36:	8d 14 7f             	lea    (%edi,%edi,2),%edx
6cd48d39:	88 84 53 24 03 00 00 	mov    %al,0x324(%ebx,%edx,2)
6cd48d40:	8b bb 7c 05 00 00    	mov    0x57c(%ebx),%edi
6cd48d46:	89 34 24             	mov    %esi,(%esp)
6cd48d49:	e8 86 ca ff ff       	call   6cd457d4 <__decode_char>
6cd48d4e:	8d 14 7f             	lea    (%edi,%edi,2),%edx
6cd48d51:	88 84 53 25 03 00 00 	mov    %al,0x325(%ebx,%edx,2)
6cd48d58:	8b bb 7c 05 00 00    	mov    0x57c(%ebx),%edi
6cd48d5e:	89 34 24             	mov    %esi,(%esp)
6cd48d61:	e8 6e ca ff ff       	call   6cd457d4 <__decode_char>
6cd48d66:	8d 14 7f             	lea    (%edi,%edi,2),%edx
6cd48d69:	88 84 53 26 03 00 00 	mov    %al,0x326(%ebx,%edx,2)
6cd48d70:	8b bb 7c 05 00 00    	mov    0x57c(%ebx),%edi
6cd48d76:	89 34 24             	mov    %esi,(%esp)
6cd48d79:	e8 56 ca ff ff       	call   6cd457d4 <__decode_char>
6cd48d7e:	8d 14 7f             	lea    (%edi,%edi,2),%edx
6cd48d81:	88 84 53 27 03 00 00 	mov    %al,0x327(%ebx,%edx,2)
6cd48d88:	8b bb 7c 05 00 00    	mov    0x57c(%ebx),%edi
6cd48d8e:	89 34 24             	mov    %esi,(%esp)
6cd48d91:	e8 3e ca ff ff       	call   6cd457d4 <__decode_char>
6cd48d96:	8d 14 7f             	lea    (%edi,%edi,2),%edx
6cd48d99:	88 84 53 28 03 00 00 	mov    %al,0x328(%ebx,%edx,2)
6cd48da0:	8b bb 7c 05 00 00    	mov    0x57c(%ebx),%edi
6cd48da6:	89 34 24             	mov    %esi,(%esp)
6cd48da9:	e8 26 ca ff ff       	call   6cd457d4 <__decode_char>
6cd48dae:	8d 14 7f             	lea    (%edi,%edi,2),%edx
6cd48db1:	88 84 53 29 03 00 00 	mov    %al,0x329(%ebx,%edx,2)
6cd48db8:	ff 83 7c 05 00 00    	incl   0x57c(%ebx)
6cd48dbe:	e9 01 fe ff ff       	jmp    6cd48bc4 <_decode_license+0x20>
6cd48dc3:	90                   	nop
6cd48dc4:	8b bb 10 07 00 00    	mov    0x710(%ebx),%edi
6cd48dca:	89 34 24             	mov    %esi,(%esp)
6cd48dcd:	e8 b6 cc ff ff       	call   6cd45a88 <__decode_str_noalloc>
6cd48dd2:	89 84 bb 80 05 00 00 	mov    %eax,0x580(%ebx,%edi,4)
6cd48dd9:	ff 83 10 07 00 00    	incl   0x710(%ebx)
6cd48ddf:	e9 e0 fd ff ff       	jmp    6cd48bc4 <_decode_license+0x20>
6cd48de4:	8b bb 20 03 00 00    	mov    0x320(%ebx),%edi
6cd48dea:	89 34 24             	mov    %esi,(%esp)
6cd48ded:	e8 22 ca ff ff       	call   6cd45814 <__decode_long>
6cd48df2:	89 04 fb             	mov    %eax,(%ebx,%edi,8)
6cd48df5:	8b bb 20 03 00 00    	mov    0x320(%ebx),%edi
6cd48dfb:	89 34 24             	mov    %esi,(%esp)
6cd48dfe:	e8 11 ca ff ff       	call   6cd45814 <__decode_long>
6cd48e03:	89 44 fb 04          	mov    %eax,0x4(%ebx,%edi,8)
6cd48e07:	ff 83 20 03 00 00    	incl   0x320(%ebx)
6cd48e0d:	e9 b2 fd ff ff       	jmp    6cd48bc4 <_decode_license+0x20>
6cd48e12:	66 90                	xchg   %ax,%ax
6cd48e14:	c7 04 24 28 00 00 00 	movl   $0x28,(%esp)
6cd48e1b:	e8 a0 21 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd48e20:	89 83 20 07 00 00    	mov    %eax,0x720(%ebx)
6cd48e26:	c7 04 24 28 00 00 00 	movl   $0x28,(%esp)
6cd48e2d:	e8 8e 21 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd48e32:	89 83 24 07 00 00    	mov    %eax,0x724(%ebx)
6cd48e38:	8b bb 28 07 00 00    	mov    0x728(%ebx),%edi
6cd48e3e:	c7 45 e4 0a 00 00 00 	movl   $0xa,-0x1c(%ebp)
6cd48e45:	e9 68 fe ff ff       	jmp    6cd48cb2 <_decode_license+0x10e>
6cd48e4a:	83 45 e4 0a          	addl   $0xa,-0x1c(%ebp)
6cd48e4e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd48e51:	8d 3c 85 00 00 00 00 	lea    0x0(,%eax,4),%edi
6cd48e58:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd48e5c:	8b 83 20 07 00 00    	mov    0x720(%ebx),%eax
6cd48e62:	89 04 24             	mov    %eax,(%esp)
6cd48e65:	e8 a6 21 00 00       	call   6cd4b010 <_ruby_xrealloc>
6cd48e6a:	89 83 20 07 00 00    	mov    %eax,0x720(%ebx)
6cd48e70:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd48e74:	8b 83 24 07 00 00    	mov    0x724(%ebx),%eax
6cd48e7a:	89 04 24             	mov    %eax,(%esp)
6cd48e7d:	e8 8e 21 00 00       	call   6cd4b010 <_ruby_xrealloc>
6cd48e82:	89 83 24 07 00 00    	mov    %eax,0x724(%ebx)
6cd48e88:	8b bb 28 07 00 00    	mov    0x728(%ebx),%edi
6cd48e8e:	e9 1f fe ff ff       	jmp    6cd48cb2 <_decode_license+0x10e>
6cd48e93:	90                   	nop

6cd48e94 <_free_license>:
6cd48e94:	55                   	push   %ebp
6cd48e95:	89 e5                	mov    %esp,%ebp
6cd48e97:	53                   	push   %ebx
6cd48e98:	83 ec 14             	sub    $0x14,%esp
6cd48e9b:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd48e9e:	85 db                	test   %ebx,%ebx
6cd48ea0:	74 46                	je     6cd48ee8 <_free_license+0x54>
6cd48ea2:	8b 83 28 07 00 00    	mov    0x728(%ebx),%eax
6cd48ea8:	85 c0                	test   %eax,%eax
6cd48eaa:	75 10                	jne    6cd48ebc <_free_license+0x28>
6cd48eac:	89 5d 08             	mov    %ebx,0x8(%ebp)
6cd48eaf:	83 c4 14             	add    $0x14,%esp
6cd48eb2:	5b                   	pop    %ebx
6cd48eb3:	c9                   	leave
6cd48eb4:	e9 ff 20 00 00       	jmp    6cd4afb8 <_ruby_xfree>
6cd48eb9:	8d 76 00             	lea    0x0(%esi),%esi
6cd48ebc:	8b 83 20 07 00 00    	mov    0x720(%ebx),%eax
6cd48ec2:	89 04 24             	mov    %eax,(%esp)
6cd48ec5:	e8 ee 20 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd48eca:	8b 83 24 07 00 00    	mov    0x724(%ebx),%eax
6cd48ed0:	89 04 24             	mov    %eax,(%esp)
6cd48ed3:	e8 e0 20 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd48ed8:	89 5d 08             	mov    %ebx,0x8(%ebp)
6cd48edb:	83 c4 14             	add    $0x14,%esp
6cd48ede:	5b                   	pop    %ebx
6cd48edf:	c9                   	leave
6cd48ee0:	e9 d3 20 00 00       	jmp    6cd4afb8 <_ruby_xfree>
6cd48ee5:	8d 76 00             	lea    0x0(%esi),%esi
6cd48ee8:	83 c4 14             	add    $0x14,%esp
6cd48eeb:	5b                   	pop    %ebx
6cd48eec:	c9                   	leave
6cd48eed:	c3                   	ret
6cd48eee:	90                   	nop
6cd48eef:	90                   	nop

6cd48ef0 <_get_utc_time>:
6cd48ef0:	55                   	push   %ebp
6cd48ef1:	89 e5                	mov    %esp,%ebp
6cd48ef3:	57                   	push   %edi
6cd48ef4:	56                   	push   %esi
6cd48ef5:	53                   	push   %ebx
6cd48ef6:	81 ec cc 01 00 00    	sub    $0x1cc,%esp
6cd48efc:	8d 85 40 fe ff ff    	lea    -0x1c0(%ebp),%eax
6cd48f02:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd48f06:	c7 04 24 01 01 00 00 	movl   $0x101,(%esp)
6cd48f0d:	e8 06 20 00 00       	call   6cd4af18 <_WSAStartup@8>
6cd48f12:	83 ec 08             	sub    $0x8,%esp
6cd48f15:	85 c0                	test   %eax,%eax
6cd48f17:	74 0b                	je     6cd48f24 <_get_utc_time+0x34>
6cd48f19:	31 c0                	xor    %eax,%eax
6cd48f1b:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd48f1e:	5b                   	pop    %ebx
6cd48f1f:	5e                   	pop    %esi
6cd48f20:	5f                   	pop    %edi
6cd48f21:	c9                   	leave
6cd48f22:	c3                   	ret
6cd48f23:	90                   	nop
6cd48f24:	8b 45 08             	mov    0x8(%ebp),%eax
6cd48f27:	89 04 24             	mov    %eax,(%esp)
6cd48f2a:	e8 f1 1f 00 00       	call   6cd4af20 <_gethostbyname@4>
6cd48f2f:	56                   	push   %esi
6cd48f30:	89 c6                	mov    %eax,%esi
6cd48f32:	85 c0                	test   %eax,%eax
6cd48f34:	74 e3                	je     6cd48f19 <_get_utc_time+0x29>
6cd48f36:	c7 44 24 08 06 00 00 	movl   $0x6,0x8(%esp)
6cd48f3d:	00 
6cd48f3e:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd48f45:	00 
6cd48f46:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
6cd48f4d:	e8 d6 1f 00 00       	call   6cd4af28 <_socket@12>
6cd48f52:	83 ec 0c             	sub    $0xc,%esp
6cd48f55:	89 c3                	mov    %eax,%ebx
6cd48f57:	85 c0                	test   %eax,%eax
6cd48f59:	78 be                	js     6cd48f19 <_get_utc_time+0x29>
6cd48f5b:	8d 55 d0             	lea    -0x30(%ebp),%edx
6cd48f5e:	b9 10 00 00 00       	mov    $0x10,%ecx
6cd48f63:	31 c0                	xor    %eax,%eax
6cd48f65:	89 d7                	mov    %edx,%edi
6cd48f67:	f3 aa                	rep stos %al,%es:(%edi)
6cd48f69:	66 c7 45 d0 02 00    	movw   $0x2,-0x30(%ebp)
6cd48f6f:	8b 46 0c             	mov    0xc(%esi),%eax
6cd48f72:	8b 00                	mov    (%eax),%eax
6cd48f74:	8b 00                	mov    (%eax),%eax
6cd48f76:	89 45 d4             	mov    %eax,-0x2c(%ebp)
6cd48f79:	66 c7 45 d2 00 25    	movw   $0x2500,-0x2e(%ebp)
6cd48f7f:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
6cd48f86:	00 
6cd48f87:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd48f8b:	89 1c 24             	mov    %ebx,(%esp)
6cd48f8e:	e8 9d 1f 00 00       	call   6cd4af30 <_connect@12>
6cd48f93:	83 ec 0c             	sub    $0xc,%esp
6cd48f96:	85 c0                	test   %eax,%eax
6cd48f98:	78 6e                	js     6cd49008 <_get_utc_time+0x118>
6cd48f9a:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd48fa1:	00 
6cd48fa2:	c7 44 24 08 04 00 00 	movl   $0x4,0x8(%esp)
6cd48fa9:	00 
6cd48faa:	8d 45 e4             	lea    -0x1c(%ebp),%eax
6cd48fad:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd48fb1:	89 1c 24             	mov    %ebx,(%esp)
6cd48fb4:	e8 7f 1f 00 00       	call   6cd4af38 <_recv@16>
6cd48fb9:	83 ec 10             	sub    $0x10,%esp
6cd48fbc:	89 c6                	mov    %eax,%esi
6cd48fbe:	8d 45 e0             	lea    -0x20(%ebp),%eax
6cd48fc1:	89 04 24             	mov    %eax,(%esp)
6cd48fc4:	e8 fb 6d 00 00       	call   6cd4fdc4 <_time>
6cd48fc9:	89 1c 24             	mov    %ebx,(%esp)
6cd48fcc:	e8 6f 1f 00 00       	call   6cd4af40 <_closesocket@4>
6cd48fd1:	51                   	push   %ecx
6cd48fd2:	85 f6                	test   %esi,%esi
6cd48fd4:	0f 84 3f ff ff ff    	je     6cd48f19 <_get_utc_time+0x29>
6cd48fda:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd48fdd:	66 c1 c0 08          	rol    $0x8,%ax
6cd48fe1:	c1 c0 10             	rol    $0x10,%eax
6cd48fe4:	66 c1 c0 08          	rol    $0x8,%ax
6cd48fe8:	05 80 81 55 7c       	add    $0x7c558180,%eax
6cd48fed:	8b 55 0c             	mov    0xc(%ebp),%edx
6cd48ff0:	85 d2                	test   %edx,%edx
6cd48ff2:	0f 84 23 ff ff ff    	je     6cd48f1b <_get_utc_time+0x2b>
6cd48ff8:	89 c2                	mov    %eax,%edx
6cd48ffa:	2b 55 e0             	sub    -0x20(%ebp),%edx
6cd48ffd:	8b 4d 0c             	mov    0xc(%ebp),%ecx
6cd49000:	89 11                	mov    %edx,(%ecx)
6cd49002:	e9 14 ff ff ff       	jmp    6cd48f1b <_get_utc_time+0x2b>
6cd49007:	90                   	nop
6cd49008:	89 1c 24             	mov    %ebx,(%esp)
6cd4900b:	e8 30 1f 00 00       	call   6cd4af40 <_closesocket@4>
6cd49010:	53                   	push   %ebx
6cd49011:	31 c0                	xor    %eax,%eax
6cd49013:	e9 03 ff ff ff       	jmp    6cd48f1b <_get_utc_time+0x2b>

6cd49018 <_get_ntp_time>:
6cd49018:	55                   	push   %ebp
6cd49019:	89 e5                	mov    %esp,%ebp
6cd4901b:	57                   	push   %edi
6cd4901c:	56                   	push   %esi
6cd4901d:	53                   	push   %ebx
6cd4901e:	81 ec fc 01 00 00    	sub    $0x1fc,%esp
6cd49024:	8d 85 14 fe ff ff    	lea    -0x1ec(%ebp),%eax
6cd4902a:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4902e:	c7 04 24 01 01 00 00 	movl   $0x101,(%esp)
6cd49035:	e8 de 1e 00 00       	call   6cd4af18 <_WSAStartup@8>
6cd4903a:	83 ec 08             	sub    $0x8,%esp
6cd4903d:	85 c0                	test   %eax,%eax
6cd4903f:	74 0b                	je     6cd4904c <_get_ntp_time+0x34>
6cd49041:	31 c0                	xor    %eax,%eax
6cd49043:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd49046:	5b                   	pop    %ebx
6cd49047:	5e                   	pop    %esi
6cd49048:	5f                   	pop    %edi
6cd49049:	c9                   	leave
6cd4904a:	c3                   	ret
6cd4904b:	90                   	nop
6cd4904c:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4904f:	89 04 24             	mov    %eax,(%esp)
6cd49052:	e8 c9 1e 00 00       	call   6cd4af20 <_gethostbyname@4>
6cd49057:	51                   	push   %ecx
6cd49058:	89 c6                	mov    %eax,%esi
6cd4905a:	85 c0                	test   %eax,%eax
6cd4905c:	74 e3                	je     6cd49041 <_get_ntp_time+0x29>
6cd4905e:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd49065:	00 
6cd49066:	c7 44 24 04 02 00 00 	movl   $0x2,0x4(%esp)
6cd4906d:	00 
6cd4906e:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
6cd49075:	e8 ae 1e 00 00       	call   6cd4af28 <_socket@12>
6cd4907a:	83 ec 0c             	sub    $0xc,%esp
6cd4907d:	89 c3                	mov    %eax,%ebx
6cd4907f:	85 c0                	test   %eax,%eax
6cd49081:	78 be                	js     6cd49041 <_get_ntp_time+0x29>
6cd49083:	8d 55 d4             	lea    -0x2c(%ebp),%edx
6cd49086:	b9 10 00 00 00       	mov    $0x10,%ecx
6cd4908b:	89 d7                	mov    %edx,%edi
6cd4908d:	31 c0                	xor    %eax,%eax
6cd4908f:	f3 aa                	rep stos %al,%es:(%edi)
6cd49091:	66 c7 45 d4 02 00    	movw   $0x2,-0x2c(%ebp)
6cd49097:	8b 46 0c             	mov    0xc(%esi),%eax
6cd4909a:	8b 00                	mov    (%eax),%eax
6cd4909c:	8b 00                	mov    (%eax),%eax
6cd4909e:	89 45 d8             	mov    %eax,-0x28(%ebp)
6cd490a1:	66 c7 45 d6 00 7b    	movw   $0x7b00,-0x2a(%ebp)
6cd490a7:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
6cd490ae:	00 
6cd490af:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd490b3:	89 1c 24             	mov    %ebx,(%esp)
6cd490b6:	e8 75 1e 00 00       	call   6cd4af30 <_connect@12>
6cd490bb:	83 ec 0c             	sub    $0xc,%esp
6cd490be:	85 c0                	test   %eax,%eax
6cd490c0:	0f 88 de 00 00 00    	js     6cd491a4 <_get_ntp_time+0x18c>
6cd490c6:	8d 75 a4             	lea    -0x5c(%ebp),%esi
6cd490c9:	b9 30 00 00 00       	mov    $0x30,%ecx
6cd490ce:	89 f7                	mov    %esi,%edi
6cd490d0:	31 c0                	xor    %eax,%eax
6cd490d2:	f3 aa                	rep stos %al,%es:(%edi)
6cd490d4:	8d 7d e4             	lea    -0x1c(%ebp),%edi
6cd490d7:	89 3c 24             	mov    %edi,(%esp)
6cd490da:	e8 e5 6c 00 00       	call   6cd4fdc4 <_time>
6cd490df:	c6 45 a4 1b          	movb   $0x1b,-0x5c(%ebp)
6cd490e3:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd490e6:	66 c1 c0 08          	rol    $0x8,%ax
6cd490ea:	c1 c0 10             	rol    $0x10,%eax
6cd490ed:	66 c1 c0 08          	rol    $0x8,%ax
6cd490f1:	89 45 cc             	mov    %eax,-0x34(%ebp)
6cd490f4:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd490fb:	00 
6cd490fc:	c7 44 24 08 30 00 00 	movl   $0x30,0x8(%esp)
6cd49103:	00 
6cd49104:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd49108:	89 1c 24             	mov    %ebx,(%esp)
6cd4910b:	e8 38 1e 00 00       	call   6cd4af48 <_send@16>
6cd49110:	83 ec 10             	sub    $0x10,%esp
6cd49113:	83 f8 30             	cmp    $0x30,%eax
6cd49116:	0f 85 25 ff ff ff    	jne    6cd49041 <_get_ntp_time+0x29>
6cd4911c:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd49123:	00 
6cd49124:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd4912b:	00 
6cd4912c:	89 1c 24             	mov    %ebx,(%esp)
6cd4912f:	e8 80 00 00 00       	call   6cd491b4 <_socket_wait>
6cd49134:	85 c0                	test   %eax,%eax
6cd49136:	0f 8e 05 ff ff ff    	jle    6cd49041 <_get_ntp_time+0x29>
6cd4913c:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd49143:	00 
6cd49144:	c7 44 24 08 30 00 00 	movl   $0x30,0x8(%esp)
6cd4914b:	00 
6cd4914c:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd49150:	89 1c 24             	mov    %ebx,(%esp)
6cd49153:	e8 e0 1d 00 00       	call   6cd4af38 <_recv@16>
6cd49158:	83 ec 10             	sub    $0x10,%esp
6cd4915b:	89 c6                	mov    %eax,%esi
6cd4915d:	89 3c 24             	mov    %edi,(%esp)
6cd49160:	e8 5f 6c 00 00       	call   6cd4fdc4 <_time>
6cd49165:	89 1c 24             	mov    %ebx,(%esp)
6cd49168:	e8 d3 1d 00 00       	call   6cd4af40 <_closesocket@4>
6cd4916d:	50                   	push   %eax
6cd4916e:	83 fe 30             	cmp    $0x30,%esi
6cd49171:	0f 85 ca fe ff ff    	jne    6cd49041 <_get_ntp_time+0x29>
6cd49177:	8b 45 cc             	mov    -0x34(%ebp),%eax
6cd4917a:	66 c1 c0 08          	rol    $0x8,%ax
6cd4917e:	c1 c0 10             	rol    $0x10,%eax
6cd49181:	66 c1 c0 08          	rol    $0x8,%ax
6cd49185:	05 80 81 55 7c       	add    $0x7c558180,%eax
6cd4918a:	8b 7d 0c             	mov    0xc(%ebp),%edi
6cd4918d:	85 ff                	test   %edi,%edi
6cd4918f:	0f 84 ae fe ff ff    	je     6cd49043 <_get_ntp_time+0x2b>
6cd49195:	89 c2                	mov    %eax,%edx
6cd49197:	2b 55 e4             	sub    -0x1c(%ebp),%edx
6cd4919a:	8b 4d 0c             	mov    0xc(%ebp),%ecx
6cd4919d:	89 11                	mov    %edx,(%ecx)
6cd4919f:	e9 9f fe ff ff       	jmp    6cd49043 <_get_ntp_time+0x2b>
6cd491a4:	89 1c 24             	mov    %ebx,(%esp)
6cd491a7:	e8 94 1d 00 00       	call   6cd4af40 <_closesocket@4>
6cd491ac:	52                   	push   %edx
6cd491ad:	31 c0                	xor    %eax,%eax
6cd491af:	e9 8f fe ff ff       	jmp    6cd49043 <_get_ntp_time+0x2b>

6cd491b4 <_socket_wait>:
6cd491b4:	55                   	push   %ebp
6cd491b5:	89 e5                	mov    %esp,%ebp
6cd491b7:	53                   	push   %ebx
6cd491b8:	81 ec 34 01 00 00    	sub    $0x134,%esp
6cd491be:	8b 55 08             	mov    0x8(%ebp),%edx
6cd491c1:	8b 45 10             	mov    0x10(%ebp),%eax
6cd491c4:	85 c0                	test   %eax,%eax
6cd491c6:	74 58                	je     6cd49220 <_socket_wait+0x6c>
6cd491c8:	8d 9d ec fe ff ff    	lea    -0x114(%ebp),%ebx
6cd491ce:	31 c9                	xor    %ecx,%ecx
6cd491d0:	89 95 f0 fe ff ff    	mov    %edx,-0x110(%ebp)
6cd491d6:	c7 85 ec fe ff ff 01 	movl   $0x1,-0x114(%ebp)
6cd491dd:	00 00 00 
6cd491e0:	83 7d 0c 01          	cmpl   $0x1,0xc(%ebp)
6cd491e4:	19 c0                	sbb    %eax,%eax
6cd491e6:	f7 d0                	not    %eax
6cd491e8:	25 2c 01 00 00       	and    $0x12c,%eax
6cd491ed:	89 45 f0             	mov    %eax,-0x10(%ebp)
6cd491f0:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%ebp)
6cd491f7:	8d 45 f0             	lea    -0x10(%ebp),%eax
6cd491fa:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd491fe:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd49205:	00 
6cd49206:	89 5c 24 08          	mov    %ebx,0x8(%esp)
6cd4920a:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd4920e:	42                   	inc    %edx
6cd4920f:	89 14 24             	mov    %edx,(%esp)
6cd49212:	e8 39 1d 00 00       	call   6cd4af50 <_select@20>
6cd49217:	83 ec 14             	sub    $0x14,%esp
6cd4921a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
6cd4921d:	c9                   	leave
6cd4921e:	c3                   	ret
6cd4921f:	90                   	nop
6cd49220:	31 db                	xor    %ebx,%ebx
6cd49222:	8d 8d ec fe ff ff    	lea    -0x114(%ebp),%ecx
6cd49228:	eb a6                	jmp    6cd491d0 <_socket_wait+0x1c>
6cd4922a:	90                   	nop
6cd4922b:	90                   	nop
6cd4922c:	55                   	push   %ebp
6cd4922d:	89 e5                	mov    %esp,%ebp
6cd4922f:	57                   	push   %edi
6cd49230:	56                   	push   %esi
6cd49231:	53                   	push   %ebx
6cd49232:	81 ec 90 00 00 00    	sub    $0x90,%esp
6cd49238:	8b 58 04             	mov    0x4(%eax),%ebx
6cd4923b:	8b 78 0c             	mov    0xc(%eax),%edi
6cd4923e:	0f b6 4a 01          	movzbl 0x1(%edx),%ecx
6cd49242:	c1 e1 08             	shl    $0x8,%ecx
6cd49245:	89 4d a8             	mov    %ecx,-0x58(%ebp)
6cd49248:	0f b6 4a 02          	movzbl 0x2(%edx),%ecx
6cd4924c:	c1 e1 10             	shl    $0x10,%ecx
6cd4924f:	09 4d a8             	or     %ecx,-0x58(%ebp)
6cd49252:	0f b6 0a             	movzbl (%edx),%ecx
6cd49255:	09 4d a8             	or     %ecx,-0x58(%ebp)
6cd49258:	0f b6 4a 03          	movzbl 0x3(%edx),%ecx
6cd4925c:	c1 e1 18             	shl    $0x18,%ecx
6cd4925f:	09 4d a8             	or     %ecx,-0x58(%ebp)
6cd49262:	0f b6 72 05          	movzbl 0x5(%edx),%esi
6cd49266:	c1 e6 08             	shl    $0x8,%esi
6cd49269:	0f b6 4a 06          	movzbl 0x6(%edx),%ecx
6cd4926d:	c1 e1 10             	shl    $0x10,%ecx
6cd49270:	09 ce                	or     %ecx,%esi
6cd49272:	0f b6 4a 04          	movzbl 0x4(%edx),%ecx
6cd49276:	09 ce                	or     %ecx,%esi
6cd49278:	0f b6 4a 07          	movzbl 0x7(%edx),%ecx
6cd4927c:	c1 e1 18             	shl    $0x18,%ecx
6cd4927f:	09 ce                	or     %ecx,%esi
6cd49281:	89 75 a4             	mov    %esi,-0x5c(%ebp)
6cd49284:	0f b6 4a 09          	movzbl 0x9(%edx),%ecx
6cd49288:	c1 e1 08             	shl    $0x8,%ecx
6cd4928b:	89 4d a0             	mov    %ecx,-0x60(%ebp)
6cd4928e:	0f b6 4a 0a          	movzbl 0xa(%edx),%ecx
6cd49292:	c1 e1 10             	shl    $0x10,%ecx
6cd49295:	09 4d a0             	or     %ecx,-0x60(%ebp)
6cd49298:	0f b6 4a 08          	movzbl 0x8(%edx),%ecx
6cd4929c:	09 4d a0             	or     %ecx,-0x60(%ebp)
6cd4929f:	0f b6 4a 0b          	movzbl 0xb(%edx),%ecx
6cd492a3:	c1 e1 18             	shl    $0x18,%ecx
6cd492a6:	09 4d a0             	or     %ecx,-0x60(%ebp)
6cd492a9:	0f b6 72 0d          	movzbl 0xd(%edx),%esi
6cd492ad:	c1 e6 08             	shl    $0x8,%esi
6cd492b0:	0f b6 4a 0e          	movzbl 0xe(%edx),%ecx
6cd492b4:	c1 e1 10             	shl    $0x10,%ecx
6cd492b7:	09 ce                	or     %ecx,%esi
6cd492b9:	0f b6 4a 0c          	movzbl 0xc(%edx),%ecx
6cd492bd:	09 ce                	or     %ecx,%esi
6cd492bf:	0f b6 4a 0f          	movzbl 0xf(%edx),%ecx
6cd492c3:	c1 e1 18             	shl    $0x18,%ecx
6cd492c6:	09 ce                	or     %ecx,%esi
6cd492c8:	89 75 9c             	mov    %esi,-0x64(%ebp)
6cd492cb:	0f b6 4a 11          	movzbl 0x11(%edx),%ecx
6cd492cf:	c1 e1 08             	shl    $0x8,%ecx
6cd492d2:	89 4d 98             	mov    %ecx,-0x68(%ebp)
6cd492d5:	0f b6 4a 12          	movzbl 0x12(%edx),%ecx
6cd492d9:	c1 e1 10             	shl    $0x10,%ecx
6cd492dc:	09 4d 98             	or     %ecx,-0x68(%ebp)
6cd492df:	0f b6 4a 10          	movzbl 0x10(%edx),%ecx
6cd492e3:	09 4d 98             	or     %ecx,-0x68(%ebp)
6cd492e6:	0f b6 4a 13          	movzbl 0x13(%edx),%ecx
6cd492ea:	c1 e1 18             	shl    $0x18,%ecx
6cd492ed:	09 4d 98             	or     %ecx,-0x68(%ebp)
6cd492f0:	0f b6 72 15          	movzbl 0x15(%edx),%esi
6cd492f4:	c1 e6 08             	shl    $0x8,%esi
6cd492f7:	0f b6 4a 16          	movzbl 0x16(%edx),%ecx
6cd492fb:	c1 e1 10             	shl    $0x10,%ecx
6cd492fe:	09 ce                	or     %ecx,%esi
6cd49300:	0f b6 4a 14          	movzbl 0x14(%edx),%ecx
6cd49304:	09 ce                	or     %ecx,%esi
6cd49306:	0f b6 4a 17          	movzbl 0x17(%edx),%ecx
6cd4930a:	c1 e1 18             	shl    $0x18,%ecx
6cd4930d:	09 ce                	or     %ecx,%esi
6cd4930f:	89 75 94             	mov    %esi,-0x6c(%ebp)
6cd49312:	0f b6 4a 19          	movzbl 0x19(%edx),%ecx
6cd49316:	c1 e1 08             	shl    $0x8,%ecx
6cd49319:	89 4d 90             	mov    %ecx,-0x70(%ebp)
6cd4931c:	0f b6 4a 1a          	movzbl 0x1a(%edx),%ecx
6cd49320:	c1 e1 10             	shl    $0x10,%ecx
6cd49323:	09 4d 90             	or     %ecx,-0x70(%ebp)
6cd49326:	0f b6 4a 18          	movzbl 0x18(%edx),%ecx
6cd4932a:	09 4d 90             	or     %ecx,-0x70(%ebp)
6cd4932d:	0f b6 4a 1b          	movzbl 0x1b(%edx),%ecx
6cd49331:	c1 e1 18             	shl    $0x18,%ecx
6cd49334:	09 4d 90             	or     %ecx,-0x70(%ebp)
6cd49337:	0f b6 72 1d          	movzbl 0x1d(%edx),%esi
6cd4933b:	c1 e6 08             	shl    $0x8,%esi
6cd4933e:	0f b6 4a 1e          	movzbl 0x1e(%edx),%ecx
6cd49342:	c1 e1 10             	shl    $0x10,%ecx
6cd49345:	09 ce                	or     %ecx,%esi
6cd49347:	0f b6 4a 1c          	movzbl 0x1c(%edx),%ecx
6cd4934b:	09 ce                	or     %ecx,%esi
6cd4934d:	0f b6 4a 1f          	movzbl 0x1f(%edx),%ecx
6cd49351:	c1 e1 18             	shl    $0x18,%ecx
6cd49354:	09 ce                	or     %ecx,%esi
6cd49356:	89 75 8c             	mov    %esi,-0x74(%ebp)
6cd49359:	0f b6 4a 21          	movzbl 0x21(%edx),%ecx
6cd4935d:	c1 e1 08             	shl    $0x8,%ecx
6cd49360:	89 4d 88             	mov    %ecx,-0x78(%ebp)
6cd49363:	0f b6 4a 22          	movzbl 0x22(%edx),%ecx
6cd49367:	c1 e1 10             	shl    $0x10,%ecx
6cd4936a:	09 4d 88             	or     %ecx,-0x78(%ebp)
6cd4936d:	0f b6 4a 20          	movzbl 0x20(%edx),%ecx
6cd49371:	09 4d 88             	or     %ecx,-0x78(%ebp)
6cd49374:	0f b6 4a 23          	movzbl 0x23(%edx),%ecx
6cd49378:	c1 e1 18             	shl    $0x18,%ecx
6cd4937b:	09 4d 88             	or     %ecx,-0x78(%ebp)
6cd4937e:	0f b6 72 25          	movzbl 0x25(%edx),%esi
6cd49382:	c1 e6 08             	shl    $0x8,%esi
6cd49385:	0f b6 4a 26          	movzbl 0x26(%edx),%ecx
6cd49389:	c1 e1 10             	shl    $0x10,%ecx
6cd4938c:	09 ce                	or     %ecx,%esi
6cd4938e:	0f b6 4a 24          	movzbl 0x24(%edx),%ecx
6cd49392:	09 ce                	or     %ecx,%esi
6cd49394:	0f b6 4a 27          	movzbl 0x27(%edx),%ecx
6cd49398:	c1 e1 18             	shl    $0x18,%ecx
6cd4939b:	09 ce                	or     %ecx,%esi
6cd4939d:	89 75 84             	mov    %esi,-0x7c(%ebp)
6cd493a0:	0f b6 4a 29          	movzbl 0x29(%edx),%ecx
6cd493a4:	c1 e1 08             	shl    $0x8,%ecx
6cd493a7:	89 4d 80             	mov    %ecx,-0x80(%ebp)
6cd493aa:	0f b6 4a 2a          	movzbl 0x2a(%edx),%ecx
6cd493ae:	c1 e1 10             	shl    $0x10,%ecx
6cd493b1:	09 4d 80             	or     %ecx,-0x80(%ebp)
6cd493b4:	0f b6 4a 28          	movzbl 0x28(%edx),%ecx
6cd493b8:	09 4d 80             	or     %ecx,-0x80(%ebp)
6cd493bb:	0f b6 4a 2b          	movzbl 0x2b(%edx),%ecx
6cd493bf:	c1 e1 18             	shl    $0x18,%ecx
6cd493c2:	09 4d 80             	or     %ecx,-0x80(%ebp)
6cd493c5:	0f b6 72 2d          	movzbl 0x2d(%edx),%esi
6cd493c9:	c1 e6 08             	shl    $0x8,%esi
6cd493cc:	0f b6 4a 2e          	movzbl 0x2e(%edx),%ecx
6cd493d0:	c1 e1 10             	shl    $0x10,%ecx
6cd493d3:	09 ce                	or     %ecx,%esi
6cd493d5:	0f b6 4a 2c          	movzbl 0x2c(%edx),%ecx
6cd493d9:	09 ce                	or     %ecx,%esi
6cd493db:	0f b6 4a 2f          	movzbl 0x2f(%edx),%ecx
6cd493df:	c1 e1 18             	shl    $0x18,%ecx
6cd493e2:	09 ce                	or     %ecx,%esi
6cd493e4:	89 b5 7c ff ff ff    	mov    %esi,-0x84(%ebp)
6cd493ea:	0f b6 4a 31          	movzbl 0x31(%edx),%ecx
6cd493ee:	c1 e1 08             	shl    $0x8,%ecx
6cd493f1:	89 8d 78 ff ff ff    	mov    %ecx,-0x88(%ebp)
6cd493f7:	0f b6 4a 32          	movzbl 0x32(%edx),%ecx
6cd493fb:	c1 e1 10             	shl    $0x10,%ecx
6cd493fe:	09 8d 78 ff ff ff    	or     %ecx,-0x88(%ebp)
6cd49404:	0f b6 4a 30          	movzbl 0x30(%edx),%ecx
6cd49408:	09 8d 78 ff ff ff    	or     %ecx,-0x88(%ebp)
6cd4940e:	0f b6 4a 33          	movzbl 0x33(%edx),%ecx
6cd49412:	c1 e1 18             	shl    $0x18,%ecx
6cd49415:	09 8d 78 ff ff ff    	or     %ecx,-0x88(%ebp)
6cd4941b:	0f b6 72 35          	movzbl 0x35(%edx),%esi
6cd4941f:	c1 e6 08             	shl    $0x8,%esi
6cd49422:	0f b6 4a 36          	movzbl 0x36(%edx),%ecx
6cd49426:	c1 e1 10             	shl    $0x10,%ecx
6cd49429:	09 ce                	or     %ecx,%esi
6cd4942b:	0f b6 4a 34          	movzbl 0x34(%edx),%ecx
6cd4942f:	09 ce                	or     %ecx,%esi
6cd49431:	0f b6 4a 37          	movzbl 0x37(%edx),%ecx
6cd49435:	c1 e1 18             	shl    $0x18,%ecx
6cd49438:	09 ce                	or     %ecx,%esi
6cd4943a:	89 b5 74 ff ff ff    	mov    %esi,-0x8c(%ebp)
6cd49440:	0f b6 4a 39          	movzbl 0x39(%edx),%ecx
6cd49444:	c1 e1 08             	shl    $0x8,%ecx
6cd49447:	89 8d 70 ff ff ff    	mov    %ecx,-0x90(%ebp)
6cd4944d:	0f b6 4a 3a          	movzbl 0x3a(%edx),%ecx
6cd49451:	c1 e1 10             	shl    $0x10,%ecx
6cd49454:	09 8d 70 ff ff ff    	or     %ecx,-0x90(%ebp)
6cd4945a:	0f b6 4a 38          	movzbl 0x38(%edx),%ecx
6cd4945e:	09 8d 70 ff ff ff    	or     %ecx,-0x90(%ebp)
6cd49464:	0f b6 4a 3b          	movzbl 0x3b(%edx),%ecx
6cd49468:	c1 e1 18             	shl    $0x18,%ecx
6cd4946b:	09 8d 70 ff ff ff    	or     %ecx,-0x90(%ebp)
6cd49471:	0f b6 72 3d          	movzbl 0x3d(%edx),%esi
6cd49475:	c1 e6 08             	shl    $0x8,%esi
6cd49478:	0f b6 4a 3e          	movzbl 0x3e(%edx),%ecx
6cd4947c:	c1 e1 10             	shl    $0x10,%ecx
6cd4947f:	09 ce                	or     %ecx,%esi
6cd49481:	0f b6 4a 3c          	movzbl 0x3c(%edx),%ecx
6cd49485:	09 ce                	or     %ecx,%esi
6cd49487:	0f b6 52 3f          	movzbl 0x3f(%edx),%edx
6cd4948b:	c1 e2 18             	shl    $0x18,%edx
6cd4948e:	09 d6                	or     %edx,%esi
6cd49490:	89 75 ac             	mov    %esi,-0x54(%ebp)
6cd49493:	8b 30                	mov    (%eax),%esi
6cd49495:	8b 55 a8             	mov    -0x58(%ebp),%edx
6cd49498:	8d 8c 16 78 a4 6a d7 	lea    -0x28955b88(%esi,%edx,1),%ecx
6cd4949f:	89 da                	mov    %ebx,%edx
6cd494a1:	f7 d2                	not    %edx
6cd494a3:	21 fa                	and    %edi,%edx
6cd494a5:	8b 70 08             	mov    0x8(%eax),%esi
6cd494a8:	21 de                	and    %ebx,%esi
6cd494aa:	09 f2                	or     %esi,%edx
6cd494ac:	01 d1                	add    %edx,%ecx
6cd494ae:	c1 c1 07             	rol    $0x7,%ecx
6cd494b1:	01 d9                	add    %ebx,%ecx
6cd494b3:	8b 55 a4             	mov    -0x5c(%ebp),%edx
6cd494b6:	8d b4 17 56 b7 c7 e8 	lea    -0x173848aa(%edi,%edx,1),%esi
6cd494bd:	89 ca                	mov    %ecx,%edx
6cd494bf:	f7 d2                	not    %edx
6cd494c1:	23 50 08             	and    0x8(%eax),%edx
6cd494c4:	89 cf                	mov    %ecx,%edi
6cd494c6:	21 df                	and    %ebx,%edi
6cd494c8:	09 fa                	or     %edi,%edx
6cd494ca:	8d 14 16             	lea    (%esi,%edx,1),%edx
6cd494cd:	c1 c2 0c             	rol    $0xc,%edx
6cd494d0:	01 ca                	add    %ecx,%edx
6cd494d2:	8b 78 08             	mov    0x8(%eax),%edi
6cd494d5:	8b 75 a0             	mov    -0x60(%ebp),%esi
6cd494d8:	8d b4 37 db 70 20 24 	lea    0x242070db(%edi,%esi,1),%esi
6cd494df:	89 b5 6c ff ff ff    	mov    %esi,-0x94(%ebp)
6cd494e5:	89 d6                	mov    %edx,%esi
6cd494e7:	f7 d6                	not    %esi
6cd494e9:	21 de                	and    %ebx,%esi
6cd494eb:	89 d7                	mov    %edx,%edi
6cd494ed:	21 cf                	and    %ecx,%edi
6cd494ef:	09 fe                	or     %edi,%esi
6cd494f1:	03 b5 6c ff ff ff    	add    -0x94(%ebp),%esi
6cd494f7:	c1 c6 11             	rol    $0x11,%esi
6cd494fa:	01 d6                	add    %edx,%esi
6cd494fc:	8b 7d 9c             	mov    -0x64(%ebp),%edi
6cd494ff:	8d 9c 3b ee ce bd c1 	lea    -0x3e423112(%ebx,%edi,1),%ebx
6cd49506:	89 9d 6c ff ff ff    	mov    %ebx,-0x94(%ebp)
6cd4950c:	89 f3                	mov    %esi,%ebx
6cd4950e:	f7 d3                	not    %ebx
6cd49510:	21 cb                	and    %ecx,%ebx
6cd49512:	89 f7                	mov    %esi,%edi
6cd49514:	21 d7                	and    %edx,%edi
6cd49516:	09 fb                	or     %edi,%ebx
6cd49518:	03 9d 6c ff ff ff    	add    -0x94(%ebp),%ebx
6cd4951e:	c1 c3 16             	rol    $0x16,%ebx
6cd49521:	01 f3                	add    %esi,%ebx
6cd49523:	8b 7d 98             	mov    -0x68(%ebp),%edi
6cd49526:	8d 8c 39 af 0f 7c f5 	lea    -0xa83f051(%ecx,%edi,1),%ecx
6cd4952d:	89 8d 6c ff ff ff    	mov    %ecx,-0x94(%ebp)
6cd49533:	89 d9                	mov    %ebx,%ecx
6cd49535:	f7 d1                	not    %ecx
6cd49537:	21 d1                	and    %edx,%ecx
6cd49539:	89 df                	mov    %ebx,%edi
6cd4953b:	21 f7                	and    %esi,%edi
6cd4953d:	09 f9                	or     %edi,%ecx
6cd4953f:	03 8d 6c ff ff ff    	add    -0x94(%ebp),%ecx
6cd49545:	c1 c1 07             	rol    $0x7,%ecx
6cd49548:	01 d9                	add    %ebx,%ecx
6cd4954a:	8b 7d 94             	mov    -0x6c(%ebp),%edi
6cd4954d:	8d 94 3a 2a c6 87 47 	lea    0x4787c62a(%edx,%edi,1),%edx
6cd49554:	89 95 6c ff ff ff    	mov    %edx,-0x94(%ebp)
6cd4955a:	89 ca                	mov    %ecx,%edx
6cd4955c:	f7 d2                	not    %edx
6cd4955e:	21 f2                	and    %esi,%edx
6cd49560:	89 cf                	mov    %ecx,%edi
6cd49562:	21 df                	and    %ebx,%edi
6cd49564:	09 fa                	or     %edi,%edx
6cd49566:	03 95 6c ff ff ff    	add    -0x94(%ebp),%edx
6cd4956c:	c1 c2 0c             	rol    $0xc,%edx
6cd4956f:	01 ca                	add    %ecx,%edx
6cd49571:	8b 7d 90             	mov    -0x70(%ebp),%edi
6cd49574:	8d b4 3e 13 46 30 a8 	lea    -0x57cfb9ed(%esi,%edi,1),%esi
6cd4957b:	89 b5 6c ff ff ff    	mov    %esi,-0x94(%ebp)
6cd49581:	89 d6                	mov    %edx,%esi
6cd49583:	f7 d6                	not    %esi
6cd49585:	21 de                	and    %ebx,%esi
6cd49587:	89 d7                	mov    %edx,%edi
6cd49589:	21 cf                	and    %ecx,%edi
6cd4958b:	09 fe                	or     %edi,%esi
6cd4958d:	03 b5 6c ff ff ff    	add    -0x94(%ebp),%esi
6cd49593:	c1 c6 11             	rol    $0x11,%esi
6cd49596:	01 d6                	add    %edx,%esi
6cd49598:	8b 7d 8c             	mov    -0x74(%ebp),%edi
6cd4959b:	8d 9c 3b 01 95 46 fd 	lea    -0x2b96aff(%ebx,%edi,1),%ebx
6cd495a2:	89 9d 6c ff ff ff    	mov    %ebx,-0x94(%ebp)
6cd495a8:	89 f3                	mov    %esi,%ebx
6cd495aa:	f7 d3                	not    %ebx
6cd495ac:	21 cb                	and    %ecx,%ebx
6cd495ae:	89 f7                	mov    %esi,%edi
6cd495b0:	21 d7                	and    %edx,%edi
6cd495b2:	09 fb                	or     %edi,%ebx
6cd495b4:	03 9d 6c ff ff ff    	add    -0x94(%ebp),%ebx
6cd495ba:	c1 c3 16             	rol    $0x16,%ebx
6cd495bd:	01 f3                	add    %esi,%ebx
6cd495bf:	8b 7d 88             	mov    -0x78(%ebp),%edi
6cd495c2:	8d 8c 39 d8 98 80 69 	lea    0x698098d8(%ecx,%edi,1),%ecx
6cd495c9:	89 8d 6c ff ff ff    	mov    %ecx,-0x94(%ebp)
6cd495cf:	89 d9                	mov    %ebx,%ecx
6cd495d1:	f7 d1                	not    %ecx
6cd495d3:	21 d1                	and    %edx,%ecx
6cd495d5:	89 df                	mov    %ebx,%edi
6cd495d7:	21 f7                	and    %esi,%edi
6cd495d9:	09 f9                	or     %edi,%ecx
6cd495db:	03 8d 6c ff ff ff    	add    -0x94(%ebp),%ecx
6cd495e1:	c1 c1 07             	rol    $0x7,%ecx
6cd495e4:	01 d9                	add    %ebx,%ecx
6cd495e6:	8b 7d 84             	mov    -0x7c(%ebp),%edi
6cd495e9:	8d 94 3a af f7 44 8b 	lea    -0x74bb0851(%edx,%edi,1),%edx
6cd495f0:	89 95 6c ff ff ff    	mov    %edx,-0x94(%ebp)
6cd495f6:	89 ca                	mov    %ecx,%edx
6cd495f8:	f7 d2                	not    %edx
6cd495fa:	21 f2                	and    %esi,%edx
6cd495fc:	89 cf                	mov    %ecx,%edi
6cd495fe:	21 df                	and    %ebx,%edi
6cd49600:	09 fa                	or     %edi,%edx
6cd49602:	03 95 6c ff ff ff    	add    -0x94(%ebp),%edx
6cd49608:	c1 c2 0c             	rol    $0xc,%edx
6cd4960b:	01 ca                	add    %ecx,%edx
6cd4960d:	8b 7d 80             	mov    -0x80(%ebp),%edi
6cd49610:	8d b4 3e b1 5b ff ff 	lea    -0xa44f(%esi,%edi,1),%esi
6cd49617:	89 b5 6c ff ff ff    	mov    %esi,-0x94(%ebp)
6cd4961d:	89 d6                	mov    %edx,%esi
6cd4961f:	f7 d6                	not    %esi
6cd49621:	21 de                	and    %ebx,%esi
6cd49623:	89 d7                	mov    %edx,%edi
6cd49625:	21 cf                	and    %ecx,%edi
6cd49627:	09 fe                	or     %edi,%esi
6cd49629:	03 b5 6c ff ff ff    	add    -0x94(%ebp),%esi
6cd4962f:	c1 c6 11             	rol    $0x11,%esi
6cd49632:	01 d6                	add    %edx,%esi
6cd49634:	8b bd 7c ff ff ff    	mov    -0x84(%ebp),%edi
6cd4963a:	8d 9c 3b be d7 5c 89 	lea    -0x76a32842(%ebx,%edi,1),%ebx
6cd49641:	89 9d 6c ff ff ff    	mov    %ebx,-0x94(%ebp)
6cd49647:	89 f3                	mov    %esi,%ebx
6cd49649:	f7 d3                	not    %ebx
6cd4964b:	21 cb                	and    %ecx,%ebx
6cd4964d:	89 f7                	mov    %esi,%edi
6cd4964f:	21 d7                	and    %edx,%edi
6cd49651:	09 fb                	or     %edi,%ebx
6cd49653:	03 9d 6c ff ff ff    	add    -0x94(%ebp),%ebx
6cd49659:	c1 c3 16             	rol    $0x16,%ebx
6cd4965c:	01 f3                	add    %esi,%ebx
6cd4965e:	8b bd 78 ff ff ff    	mov    -0x88(%ebp),%edi
6cd49664:	8d 8c 39 22 11 90 6b 	lea    0x6b901122(%ecx,%edi,1),%ecx
6cd4966b:	89 8d 6c ff ff ff    	mov    %ecx,-0x94(%ebp)
6cd49671:	89 d9                	mov    %ebx,%ecx
6cd49673:	f7 d1                	not    %ecx
6cd49675:	21 d1                	and    %edx,%ecx
6cd49677:	89 df                	mov    %ebx,%edi
6cd49679:	21 f7                	and    %esi,%edi
6cd4967b:	09 f9                	or     %edi,%ecx
6cd4967d:	03 8d 6c ff ff ff    	add    -0x94(%ebp),%ecx
6cd49683:	c1 c1 07             	rol    $0x7,%ecx
6cd49686:	01 d9                	add    %ebx,%ecx
6cd49688:	8b bd 74 ff ff ff    	mov    -0x8c(%ebp),%edi
6cd4968e:	8d 94 3a 93 71 98 fd 	lea    -0x2678e6d(%edx,%edi,1),%edx
6cd49695:	89 95 6c ff ff ff    	mov    %edx,-0x94(%ebp)
6cd4969b:	89 ca                	mov    %ecx,%edx
6cd4969d:	f7 d2                	not    %edx
6cd4969f:	21 f2                	and    %esi,%edx
6cd496a1:	89 cf                	mov    %ecx,%edi
6cd496a3:	21 df                	and    %ebx,%edi
6cd496a5:	09 fa                	or     %edi,%edx
6cd496a7:	03 95 6c ff ff ff    	add    -0x94(%ebp),%edx
6cd496ad:	c1 c2 0c             	rol    $0xc,%edx
6cd496b0:	01 ca                	add    %ecx,%edx
6cd496b2:	89 d7                	mov    %edx,%edi
6cd496b4:	f7 d7                	not    %edi
6cd496b6:	89 7d b0             	mov    %edi,-0x50(%ebp)
6cd496b9:	8b bd 70 ff ff ff    	mov    -0x90(%ebp),%edi
6cd496bf:	8d b4 3e 8e 43 79 a6 	lea    -0x5986bc72(%esi,%edi,1),%esi
6cd496c6:	89 b5 68 ff ff ff    	mov    %esi,-0x98(%ebp)
6cd496cc:	8b 75 b0             	mov    -0x50(%ebp),%esi
6cd496cf:	21 de                	and    %ebx,%esi
6cd496d1:	89 d7                	mov    %edx,%edi
6cd496d3:	21 cf                	and    %ecx,%edi
6cd496d5:	09 fe                	or     %edi,%esi
6cd496d7:	03 b5 68 ff ff ff    	add    -0x98(%ebp),%esi
6cd496dd:	c1 c6 11             	rol    $0x11,%esi
6cd496e0:	01 d6                	add    %edx,%esi
6cd496e2:	89 f7                	mov    %esi,%edi
6cd496e4:	f7 d7                	not    %edi
6cd496e6:	89 bd 6c ff ff ff    	mov    %edi,-0x94(%ebp)
6cd496ec:	8b 7d ac             	mov    -0x54(%ebp),%edi
6cd496ef:	8d 9c 3b 21 08 b4 49 	lea    0x49b40821(%ebx,%edi,1),%ebx
6cd496f6:	89 9d 64 ff ff ff    	mov    %ebx,-0x9c(%ebp)
6cd496fc:	8b 9d 6c ff ff ff    	mov    -0x94(%ebp),%ebx
6cd49702:	21 cb                	and    %ecx,%ebx
6cd49704:	89 f7                	mov    %esi,%edi
6cd49706:	21 d7                	and    %edx,%edi
6cd49708:	09 fb                	or     %edi,%ebx
6cd4970a:	03 9d 64 ff ff ff    	add    -0x9c(%ebp),%ebx
6cd49710:	c1 c3 16             	rol    $0x16,%ebx
6cd49713:	01 f3                	add    %esi,%ebx
6cd49715:	8b 7d a4             	mov    -0x5c(%ebp),%edi
6cd49718:	8d 8c 39 62 25 1e f6 	lea    -0x9e1da9e(%ecx,%edi,1),%ecx
6cd4971f:	89 8d 68 ff ff ff    	mov    %ecx,-0x98(%ebp)
6cd49725:	89 d9                	mov    %ebx,%ecx
6cd49727:	21 d1                	and    %edx,%ecx
6cd49729:	8b 7d b0             	mov    -0x50(%ebp),%edi
6cd4972c:	21 f7                	and    %esi,%edi
6cd4972e:	09 f9                	or     %edi,%ecx
6cd49730:	03 8d 68 ff ff ff    	add    -0x98(%ebp),%ecx
6cd49736:	c1 c1 05             	rol    $0x5,%ecx
6cd49739:	01 d9                	add    %ebx,%ecx
6cd4973b:	8b 7d 90             	mov    -0x70(%ebp),%edi
6cd4973e:	8d 94 3a 40 b3 40 c0 	lea    -0x3fbf4cc0(%edx,%edi,1),%edx
6cd49745:	89 95 68 ff ff ff    	mov    %edx,-0x98(%ebp)
6cd4974b:	89 ca                	mov    %ecx,%edx
6cd4974d:	21 f2                	and    %esi,%edx
6cd4974f:	8b bd 6c ff ff ff    	mov    -0x94(%ebp),%edi
6cd49755:	21 df                	and    %ebx,%edi
6cd49757:	09 fa                	or     %edi,%edx
6cd49759:	03 95 68 ff ff ff    	add    -0x98(%ebp),%edx
6cd4975f:	c1 c2 09             	rol    $0x9,%edx
6cd49762:	01 ca                	add    %ecx,%edx
6cd49764:	8b bd 7c ff ff ff    	mov    -0x84(%ebp),%edi
6cd4976a:	8d b4 3e 51 5a 5e 26 	lea    0x265e5a51(%esi,%edi,1),%esi
6cd49771:	89 75 b0             	mov    %esi,-0x50(%ebp)
6cd49774:	89 d6                	mov    %edx,%esi
6cd49776:	21 de                	and    %ebx,%esi
6cd49778:	89 df                	mov    %ebx,%edi
6cd4977a:	f7 d7                	not    %edi
6cd4977c:	21 cf                	and    %ecx,%edi
6cd4977e:	09 fe                	or     %edi,%esi
6cd49780:	03 75 b0             	add    -0x50(%ebp),%esi
6cd49783:	c1 c6 0e             	rol    $0xe,%esi
6cd49786:	01 d6                	add    %edx,%esi
6cd49788:	8b 7d a8             	mov    -0x58(%ebp),%edi
6cd4978b:	8d 9c 3b aa c7 b6 e9 	lea    -0x16493856(%ebx,%edi,1),%ebx
6cd49792:	89 5d b0             	mov    %ebx,-0x50(%ebp)
6cd49795:	89 f3                	mov    %esi,%ebx
6cd49797:	21 cb                	and    %ecx,%ebx
6cd49799:	89 cf                	mov    %ecx,%edi
6cd4979b:	f7 d7                	not    %edi
6cd4979d:	21 d7                	and    %edx,%edi
6cd4979f:	09 fb                	or     %edi,%ebx
6cd497a1:	03 5d b0             	add    -0x50(%ebp),%ebx
6cd497a4:	c1 c3 14             	rol    $0x14,%ebx
6cd497a7:	01 f3                	add    %esi,%ebx
6cd497a9:	8b 7d 94             	mov    -0x6c(%ebp),%edi
6cd497ac:	8d 8c 39 5d 10 2f d6 	lea    -0x29d0efa3(%ecx,%edi,1),%ecx
6cd497b3:	89 4d b0             	mov    %ecx,-0x50(%ebp)
6cd497b6:	89 d9                	mov    %ebx,%ecx
6cd497b8:	21 d1                	and    %edx,%ecx
6cd497ba:	89 d7                	mov    %edx,%edi
6cd497bc:	f7 d7                	not    %edi
6cd497be:	21 f7                	and    %esi,%edi
6cd497c0:	09 f9                	or     %edi,%ecx
6cd497c2:	03 4d b0             	add    -0x50(%ebp),%ecx
6cd497c5:	c1 c1 05             	rol    $0x5,%ecx
6cd497c8:	01 d9                	add    %ebx,%ecx
6cd497ca:	8b 7d 80             	mov    -0x80(%ebp),%edi
6cd497cd:	8d 94 3a 53 14 44 02 	lea    0x2441453(%edx,%edi,1),%edx
6cd497d4:	89 55 b0             	mov    %edx,-0x50(%ebp)
6cd497d7:	89 ca                	mov    %ecx,%edx
6cd497d9:	21 f2                	and    %esi,%edx
6cd497db:	89 f7                	mov    %esi,%edi
6cd497dd:	f7 d7                	not    %edi
6cd497df:	21 df                	and    %ebx,%edi
6cd497e1:	09 fa                	or     %edi,%edx
6cd497e3:	03 55 b0             	add    -0x50(%ebp),%edx
6cd497e6:	c1 c2 09             	rol    $0x9,%edx
6cd497e9:	01 ca                	add    %ecx,%edx
6cd497eb:	8b 7d ac             	mov    -0x54(%ebp),%edi
6cd497ee:	8d b4 3e 81 e6 a1 d8 	lea    -0x275e197f(%esi,%edi,1),%esi
6cd497f5:	89 75 b0             	mov    %esi,-0x50(%ebp)
6cd497f8:	89 d6                	mov    %edx,%esi
6cd497fa:	21 de                	and    %ebx,%esi
6cd497fc:	89 df                	mov    %ebx,%edi
6cd497fe:	f7 d7                	not    %edi
6cd49800:	21 cf                	and    %ecx,%edi
6cd49802:	09 fe                	or     %edi,%esi
6cd49804:	03 75 b0             	add    -0x50(%ebp),%esi
6cd49807:	c1 c6 0e             	rol    $0xe,%esi
6cd4980a:	01 d6                	add    %edx,%esi
6cd4980c:	8b 7d 98             	mov    -0x68(%ebp),%edi
6cd4980f:	8d 9c 3b c8 fb d3 e7 	lea    -0x182c0438(%ebx,%edi,1),%ebx
6cd49816:	89 5d b0             	mov    %ebx,-0x50(%ebp)
6cd49819:	89 f3                	mov    %esi,%ebx
6cd4981b:	21 cb                	and    %ecx,%ebx
6cd4981d:	89 cf                	mov    %ecx,%edi
6cd4981f:	f7 d7                	not    %edi
6cd49821:	21 d7                	and    %edx,%edi
6cd49823:	09 fb                	or     %edi,%ebx
6cd49825:	03 5d b0             	add    -0x50(%ebp),%ebx
6cd49828:	c1 c3 14             	rol    $0x14,%ebx
6cd4982b:	01 f3                	add    %esi,%ebx
6cd4982d:	8b 7d 84             	mov    -0x7c(%ebp),%edi
6cd49830:	8d 8c 39 e6 cd e1 21 	lea    0x21e1cde6(%ecx,%edi,1),%ecx
6cd49837:	89 4d b0             	mov    %ecx,-0x50(%ebp)
6cd4983a:	89 d9                	mov    %ebx,%ecx
6cd4983c:	21 d1                	and    %edx,%ecx
6cd4983e:	89 d7                	mov    %edx,%edi
6cd49840:	f7 d7                	not    %edi
6cd49842:	21 f7                	and    %esi,%edi
6cd49844:	09 f9                	or     %edi,%ecx
6cd49846:	03 4d b0             	add    -0x50(%ebp),%ecx
6cd49849:	c1 c1 05             	rol    $0x5,%ecx
6cd4984c:	01 d9                	add    %ebx,%ecx
6cd4984e:	8b bd 70 ff ff ff    	mov    -0x90(%ebp),%edi
6cd49854:	8d 94 3a d6 07 37 c3 	lea    -0x3cc8f82a(%edx,%edi,1),%edx
6cd4985b:	89 55 b0             	mov    %edx,-0x50(%ebp)
6cd4985e:	89 ca                	mov    %ecx,%edx
6cd49860:	21 f2                	and    %esi,%edx
6cd49862:	89 f7                	mov    %esi,%edi
6cd49864:	f7 d7                	not    %edi
6cd49866:	21 df                	and    %ebx,%edi
6cd49868:	09 fa                	or     %edi,%edx
6cd4986a:	03 55 b0             	add    -0x50(%ebp),%edx
6cd4986d:	c1 c2 09             	rol    $0x9,%edx
6cd49870:	01 ca                	add    %ecx,%edx
6cd49872:	8b 7d 9c             	mov    -0x64(%ebp),%edi
6cd49875:	8d b4 3e 87 0d d5 f4 	lea    -0xb2af279(%esi,%edi,1),%esi
6cd4987c:	89 75 b0             	mov    %esi,-0x50(%ebp)
6cd4987f:	89 d6                	mov    %edx,%esi
6cd49881:	21 de                	and    %ebx,%esi
6cd49883:	89 df                	mov    %ebx,%edi
6cd49885:	f7 d7                	not    %edi
6cd49887:	21 cf                	and    %ecx,%edi
6cd49889:	09 fe                	or     %edi,%esi
6cd4988b:	03 75 b0             	add    -0x50(%ebp),%esi
6cd4988e:	c1 c6 0e             	rol    $0xe,%esi
6cd49891:	01 d6                	add    %edx,%esi
6cd49893:	8b 7d 88             	mov    -0x78(%ebp),%edi
6cd49896:	8d 9c 3b ed 14 5a 45 	lea    0x455a14ed(%ebx,%edi,1),%ebx
6cd4989d:	89 5d b0             	mov    %ebx,-0x50(%ebp)
6cd498a0:	89 f3                	mov    %esi,%ebx
6cd498a2:	21 cb                	and    %ecx,%ebx
6cd498a4:	89 cf                	mov    %ecx,%edi
6cd498a6:	f7 d7                	not    %edi
6cd498a8:	21 d7                	and    %edx,%edi
6cd498aa:	09 fb                	or     %edi,%ebx
6cd498ac:	03 5d b0             	add    -0x50(%ebp),%ebx
6cd498af:	c1 c3 14             	rol    $0x14,%ebx
6cd498b2:	01 f3                	add    %esi,%ebx
6cd498b4:	8b bd 74 ff ff ff    	mov    -0x8c(%ebp),%edi
6cd498ba:	8d 8c 39 05 e9 e3 a9 	lea    -0x561c16fb(%ecx,%edi,1),%ecx
6cd498c1:	89 4d b0             	mov    %ecx,-0x50(%ebp)
6cd498c4:	89 d9                	mov    %ebx,%ecx
6cd498c6:	21 d1                	and    %edx,%ecx
6cd498c8:	89 d7                	mov    %edx,%edi
6cd498ca:	f7 d7                	not    %edi
6cd498cc:	21 f7                	and    %esi,%edi
6cd498ce:	09 f9                	or     %edi,%ecx
6cd498d0:	03 4d b0             	add    -0x50(%ebp),%ecx
6cd498d3:	c1 c1 05             	rol    $0x5,%ecx
6cd498d6:	01 d9                	add    %ebx,%ecx
6cd498d8:	8b 7d a0             	mov    -0x60(%ebp),%edi
6cd498db:	8d 94 3a f8 a3 ef fc 	lea    -0x3105c08(%edx,%edi,1),%edx
6cd498e2:	89 55 b0             	mov    %edx,-0x50(%ebp)
6cd498e5:	89 ca                	mov    %ecx,%edx
6cd498e7:	21 f2                	and    %esi,%edx
6cd498e9:	89 f7                	mov    %esi,%edi
6cd498eb:	f7 d7                	not    %edi
6cd498ed:	21 df                	and    %ebx,%edi
6cd498ef:	09 fa                	or     %edi,%edx
6cd498f1:	03 55 b0             	add    -0x50(%ebp),%edx
6cd498f4:	c1 c2 09             	rol    $0x9,%edx
6cd498f7:	01 ca                	add    %ecx,%edx
6cd498f9:	8b 7d 8c             	mov    -0x74(%ebp),%edi
6cd498fc:	8d b4 3e d9 02 6f 67 	lea    0x676f02d9(%esi,%edi,1),%esi
6cd49903:	89 75 b0             	mov    %esi,-0x50(%ebp)
6cd49906:	89 d6                	mov    %edx,%esi
6cd49908:	21 de                	and    %ebx,%esi
6cd4990a:	89 df                	mov    %ebx,%edi
6cd4990c:	f7 d7                	not    %edi
6cd4990e:	21 cf                	and    %ecx,%edi
6cd49910:	09 fe                	or     %edi,%esi
6cd49912:	03 75 b0             	add    -0x50(%ebp),%esi
6cd49915:	c1 c6 0e             	rol    $0xe,%esi
6cd49918:	01 d6                	add    %edx,%esi
6cd4991a:	8b bd 78 ff ff ff    	mov    -0x88(%ebp),%edi
6cd49920:	8d 9c 3b 8a 4c 2a 8d 	lea    -0x72d5b376(%ebx,%edi,1),%ebx
6cd49927:	89 5d b0             	mov    %ebx,-0x50(%ebp)
6cd4992a:	89 f3                	mov    %esi,%ebx
6cd4992c:	21 cb                	and    %ecx,%ebx
6cd4992e:	89 cf                	mov    %ecx,%edi
6cd49930:	f7 d7                	not    %edi
6cd49932:	21 d7                	and    %edx,%edi
6cd49934:	09 fb                	or     %edi,%ebx
6cd49936:	03 5d b0             	add    -0x50(%ebp),%ebx
6cd49939:	c1 c3 14             	rol    $0x14,%ebx
6cd4993c:	01 f3                	add    %esi,%ebx
6cd4993e:	8b 7d 94             	mov    -0x6c(%ebp),%edi
6cd49941:	8d 8c 39 42 39 fa ff 	lea    -0x5c6be(%ecx,%edi,1),%ecx
6cd49948:	89 4d b0             	mov    %ecx,-0x50(%ebp)
6cd4994b:	89 f1                	mov    %esi,%ecx
6cd4994d:	31 d1                	xor    %edx,%ecx
6cd4994f:	31 d9                	xor    %ebx,%ecx
6cd49951:	03 4d b0             	add    -0x50(%ebp),%ecx
6cd49954:	c1 c1 04             	rol    $0x4,%ecx
6cd49957:	01 d9                	add    %ebx,%ecx
6cd49959:	8b 7d 88             	mov    -0x78(%ebp),%edi
6cd4995c:	8d 94 3a 81 f6 71 87 	lea    -0x788e097f(%edx,%edi,1),%edx
6cd49963:	89 55 b0             	mov    %edx,-0x50(%ebp)
6cd49966:	89 da                	mov    %ebx,%edx
6cd49968:	31 f2                	xor    %esi,%edx
6cd4996a:	31 ca                	xor    %ecx,%edx
6cd4996c:	8b 7d b0             	mov    -0x50(%ebp),%edi
6cd4996f:	01 d7                	add    %edx,%edi
6cd49971:	c1 c7 0b             	rol    $0xb,%edi
6cd49974:	01 cf                	add    %ecx,%edi
6cd49976:	8b 95 7c ff ff ff    	mov    -0x84(%ebp),%edx
6cd4997c:	8d b4 16 22 61 9d 6d 	lea    0x6d9d6122(%esi,%edx,1),%esi
6cd49983:	89 ca                	mov    %ecx,%edx
6cd49985:	31 da                	xor    %ebx,%edx
6cd49987:	31 fa                	xor    %edi,%edx
6cd49989:	8d 14 16             	lea    (%esi,%edx,1),%edx
6cd4998c:	c1 c2 10             	rol    $0x10,%edx
6cd4998f:	01 fa                	add    %edi,%edx
6cd49991:	8b b5 70 ff ff ff    	mov    -0x90(%ebp),%esi
6cd49997:	8d 9c 33 0c 38 e5 fd 	lea    -0x21ac7f4(%ebx,%esi,1),%ebx
6cd4999e:	89 5d b0             	mov    %ebx,-0x50(%ebp)
6cd499a1:	89 fb                	mov    %edi,%ebx
6cd499a3:	31 cb                	xor    %ecx,%ebx
6cd499a5:	31 d3                	xor    %edx,%ebx
6cd499a7:	03 5d b0             	add    -0x50(%ebp),%ebx
6cd499aa:	c1 c3 17             	rol    $0x17,%ebx
6cd499ad:	01 d3                	add    %edx,%ebx
6cd499af:	8b 75 a4             	mov    -0x5c(%ebp),%esi
6cd499b2:	8d 8c 31 44 ea be a4 	lea    -0x5b4115bc(%ecx,%esi,1),%ecx
6cd499b9:	89 4d b0             	mov    %ecx,-0x50(%ebp)
6cd499bc:	89 d1                	mov    %edx,%ecx
6cd499be:	31 f9                	xor    %edi,%ecx
6cd499c0:	31 d9                	xor    %ebx,%ecx
6cd499c2:	8b 75 b0             	mov    -0x50(%ebp),%esi
6cd499c5:	01 ce                	add    %ecx,%esi
6cd499c7:	c1 c6 04             	rol    $0x4,%esi
6cd499ca:	01 de                	add    %ebx,%esi
6cd499cc:	8b 4d 98             	mov    -0x68(%ebp),%ecx
6cd499cf:	8d bc 0f a9 cf de 4b 	lea    0x4bdecfa9(%edi,%ecx,1),%edi
6cd499d6:	89 d9                	mov    %ebx,%ecx
6cd499d8:	31 d1                	xor    %edx,%ecx
6cd499da:	31 f1                	xor    %esi,%ecx
6cd499dc:	8d 0c 0f             	lea    (%edi,%ecx,1),%ecx
6cd499df:	c1 c1 0b             	rol    $0xb,%ecx
6cd499e2:	01 f1                	add    %esi,%ecx
6cd499e4:	8b 7d 8c             	mov    -0x74(%ebp),%edi
6cd499e7:	8d 94 3a 60 4b bb f6 	lea    -0x944b4a0(%edx,%edi,1),%edx
6cd499ee:	89 55 b0             	mov    %edx,-0x50(%ebp)
6cd499f1:	89 f2                	mov    %esi,%edx
6cd499f3:	31 da                	xor    %ebx,%edx
6cd499f5:	31 ca                	xor    %ecx,%edx
6cd499f7:	8b 7d b0             	mov    -0x50(%ebp),%edi
6cd499fa:	01 d7                	add    %edx,%edi
6cd499fc:	c1 c7 10             	rol    $0x10,%edi
6cd499ff:	01 cf                	add    %ecx,%edi
6cd49a01:	8b 55 80             	mov    -0x80(%ebp),%edx
6cd49a04:	8d 9c 13 70 bc bf be 	lea    -0x41404390(%ebx,%edx,1),%ebx
6cd49a0b:	89 ca                	mov    %ecx,%edx
6cd49a0d:	31 f2                	xor    %esi,%edx
6cd49a0f:	31 fa                	xor    %edi,%edx
6cd49a11:	01 d3                	add    %edx,%ebx
6cd49a13:	c1 c3 17             	rol    $0x17,%ebx
6cd49a16:	01 fb                	add    %edi,%ebx
6cd49a18:	8b 95 74 ff ff ff    	mov    -0x8c(%ebp),%edx
6cd49a1e:	8d b4 16 c6 7e 9b 28 	lea    0x289b7ec6(%esi,%edx,1),%esi
6cd49a25:	89 fa                	mov    %edi,%edx
6cd49a27:	31 ca                	xor    %ecx,%edx
6cd49a29:	31 da                	xor    %ebx,%edx
6cd49a2b:	8d 14 16             	lea    (%esi,%edx,1),%edx
6cd49a2e:	c1 c2 04             	rol    $0x4,%edx
6cd49a31:	01 da                	add    %ebx,%edx
6cd49a33:	8b 75 a8             	mov    -0x58(%ebp),%esi
6cd49a36:	8d 8c 31 fa 27 a1 ea 	lea    -0x155ed806(%ecx,%esi,1),%ecx
6cd49a3d:	89 4d b0             	mov    %ecx,-0x50(%ebp)
6cd49a40:	89 d9                	mov    %ebx,%ecx
6cd49a42:	31 f9                	xor    %edi,%ecx
6cd49a44:	31 d1                	xor    %edx,%ecx
6cd49a46:	8b 75 b0             	mov    -0x50(%ebp),%esi
6cd49a49:	01 ce                	add    %ecx,%esi
6cd49a4b:	c1 c6 0b             	rol    $0xb,%esi
6cd49a4e:	01 d6                	add    %edx,%esi
6cd49a50:	8b 4d 9c             	mov    -0x64(%ebp),%ecx
6cd49a53:	8d bc 0f 85 30 ef d4 	lea    -0x2b10cf7b(%edi,%ecx,1),%edi
6cd49a5a:	89 d1                	mov    %edx,%ecx
6cd49a5c:	31 d9                	xor    %ebx,%ecx
6cd49a5e:	31 f1                	xor    %esi,%ecx
6cd49a60:	01 cf                	add    %ecx,%edi
6cd49a62:	c1 c7 10             	rol    $0x10,%edi
6cd49a65:	01 f7                	add    %esi,%edi
6cd49a67:	8b 4d 90             	mov    -0x70(%ebp),%ecx
6cd49a6a:	8d 9c 0b 05 1d 88 04 	lea    0x4881d05(%ebx,%ecx,1),%ebx
6cd49a71:	89 f1                	mov    %esi,%ecx
6cd49a73:	31 d1                	xor    %edx,%ecx
6cd49a75:	31 f9                	xor    %edi,%ecx
6cd49a77:	8d 0c 0b             	lea    (%ebx,%ecx,1),%ecx
6cd49a7a:	c1 c1 17             	rol    $0x17,%ecx
6cd49a7d:	01 f9                	add    %edi,%ecx
6cd49a7f:	8b 5d 84             	mov    -0x7c(%ebp),%ebx
6cd49a82:	8d 94 1a 39 d0 d4 d9 	lea    -0x262b2fc7(%edx,%ebx,1),%edx
6cd49a89:	89 55 b0             	mov    %edx,-0x50(%ebp)
6cd49a8c:	89 fa                	mov    %edi,%edx
6cd49a8e:	31 f2                	xor    %esi,%edx
6cd49a90:	31 ca                	xor    %ecx,%edx
6cd49a92:	8b 5d b0             	mov    -0x50(%ebp),%ebx
6cd49a95:	01 d3                	add    %edx,%ebx
6cd49a97:	c1 c3 04             	rol    $0x4,%ebx
6cd49a9a:	01 cb                	add    %ecx,%ebx
6cd49a9c:	8b 95 78 ff ff ff    	mov    -0x88(%ebp),%edx
6cd49aa2:	8d b4 16 e5 99 db e6 	lea    -0x1924661b(%esi,%edx,1),%esi
6cd49aa9:	89 ca                	mov    %ecx,%edx
6cd49aab:	31 fa                	xor    %edi,%edx
6cd49aad:	31 da                	xor    %ebx,%edx
6cd49aaf:	01 d6                	add    %edx,%esi
6cd49ab1:	c1 c6 0b             	rol    $0xb,%esi
6cd49ab4:	01 de                	add    %ebx,%esi
6cd49ab6:	8b 55 ac             	mov    -0x54(%ebp),%edx
6cd49ab9:	8d bc 17 f8 7c a2 1f 	lea    0x1fa27cf8(%edi,%edx,1),%edi
6cd49ac0:	89 da                	mov    %ebx,%edx
6cd49ac2:	31 ca                	xor    %ecx,%edx
6cd49ac4:	31 f2                	xor    %esi,%edx
6cd49ac6:	8d 14 17             	lea    (%edi,%edx,1),%edx
6cd49ac9:	c1 c2 10             	rol    $0x10,%edx
6cd49acc:	01 f2                	add    %esi,%edx
6cd49ace:	8b 7d a0             	mov    -0x60(%ebp),%edi
6cd49ad1:	8d 8c 39 65 56 ac c4 	lea    -0x3b53a99b(%ecx,%edi,1),%ecx
6cd49ad8:	89 4d b0             	mov    %ecx,-0x50(%ebp)
6cd49adb:	89 f1                	mov    %esi,%ecx
6cd49add:	31 d9                	xor    %ebx,%ecx
6cd49adf:	31 d1                	xor    %edx,%ecx
6cd49ae1:	03 4d b0             	add    -0x50(%ebp),%ecx
6cd49ae4:	c1 c1 17             	rol    $0x17,%ecx
6cd49ae7:	01 d1                	add    %edx,%ecx
6cd49ae9:	8b 7d a8             	mov    -0x58(%ebp),%edi
6cd49aec:	8d 9c 3b 44 22 29 f4 	lea    -0xbd6ddbc(%ebx,%edi,1),%ebx
6cd49af3:	89 5d b0             	mov    %ebx,-0x50(%ebp)
6cd49af6:	89 f3                	mov    %esi,%ebx
6cd49af8:	f7 d3                	not    %ebx
6cd49afa:	09 cb                	or     %ecx,%ebx
6cd49afc:	31 d3                	xor    %edx,%ebx
6cd49afe:	03 5d b0             	add    -0x50(%ebp),%ebx
6cd49b01:	c1 c3 06             	rol    $0x6,%ebx
6cd49b04:	01 cb                	add    %ecx,%ebx
6cd49b06:	8b 7d 8c             	mov    -0x74(%ebp),%edi
6cd49b09:	8d b4 3e 97 ff 2a 43 	lea    0x432aff97(%esi,%edi,1),%esi
6cd49b10:	89 75 b0             	mov    %esi,-0x50(%ebp)
6cd49b13:	89 d6                	mov    %edx,%esi
6cd49b15:	f7 d6                	not    %esi
6cd49b17:	09 de                	or     %ebx,%esi
6cd49b19:	31 ce                	xor    %ecx,%esi
6cd49b1b:	03 75 b0             	add    -0x50(%ebp),%esi
6cd49b1e:	c1 c6 0a             	rol    $0xa,%esi
6cd49b21:	01 de                	add    %ebx,%esi
6cd49b23:	8b bd 70 ff ff ff    	mov    -0x90(%ebp),%edi
6cd49b29:	8d 94 3a a7 23 94 ab 	lea    -0x546bdc59(%edx,%edi,1),%edx
6cd49b30:	89 55 b0             	mov    %edx,-0x50(%ebp)
6cd49b33:	89 ca                	mov    %ecx,%edx
6cd49b35:	f7 d2                	not    %edx
6cd49b37:	09 f2                	or     %esi,%edx
6cd49b39:	31 da                	xor    %ebx,%edx
6cd49b3b:	03 55 b0             	add    -0x50(%ebp),%edx
6cd49b3e:	c1 c2 0f             	rol    $0xf,%edx
6cd49b41:	01 f2                	add    %esi,%edx
6cd49b43:	8b 7d 94             	mov    -0x6c(%ebp),%edi
6cd49b46:	8d 8c 39 39 a0 93 fc 	lea    -0x36c5fc7(%ecx,%edi,1),%ecx
6cd49b4d:	89 4d b0             	mov    %ecx,-0x50(%ebp)
6cd49b50:	89 d9                	mov    %ebx,%ecx
6cd49b52:	f7 d1                	not    %ecx
6cd49b54:	09 d1                	or     %edx,%ecx
6cd49b56:	31 f1                	xor    %esi,%ecx
6cd49b58:	03 4d b0             	add    -0x50(%ebp),%ecx
6cd49b5b:	c1 c1 15             	rol    $0x15,%ecx
6cd49b5e:	01 d1                	add    %edx,%ecx
6cd49b60:	8b bd 78 ff ff ff    	mov    -0x88(%ebp),%edi
6cd49b66:	8d 9c 3b c3 59 5b 65 	lea    0x655b59c3(%ebx,%edi,1),%ebx
6cd49b6d:	89 5d b0             	mov    %ebx,-0x50(%ebp)
6cd49b70:	89 f3                	mov    %esi,%ebx
6cd49b72:	f7 d3                	not    %ebx
6cd49b74:	09 cb                	or     %ecx,%ebx
6cd49b76:	31 d3                	xor    %edx,%ebx
6cd49b78:	03 5d b0             	add    -0x50(%ebp),%ebx
6cd49b7b:	c1 c3 06             	rol    $0x6,%ebx
6cd49b7e:	01 cb                	add    %ecx,%ebx
6cd49b80:	8b 7d 9c             	mov    -0x64(%ebp),%edi
6cd49b83:	8d b4 3e 92 cc 0c 8f 	lea    -0x70f3336e(%esi,%edi,1),%esi
6cd49b8a:	89 75 b0             	mov    %esi,-0x50(%ebp)
6cd49b8d:	89 d6                	mov    %edx,%esi
6cd49b8f:	f7 d6                	not    %esi
6cd49b91:	09 de                	or     %ebx,%esi
6cd49b93:	31 ce                	xor    %ecx,%esi
6cd49b95:	03 75 b0             	add    -0x50(%ebp),%esi
6cd49b98:	c1 c6 0a             	rol    $0xa,%esi
6cd49b9b:	01 de                	add    %ebx,%esi
6cd49b9d:	8b 7d 80             	mov    -0x80(%ebp),%edi
6cd49ba0:	8d 94 3a 7d f4 ef ff 	lea    -0x100b83(%edx,%edi,1),%edx
6cd49ba7:	89 55 b0             	mov    %edx,-0x50(%ebp)
6cd49baa:	89 ca                	mov    %ecx,%edx
6cd49bac:	f7 d2                	not    %edx
6cd49bae:	09 f2                	or     %esi,%edx
6cd49bb0:	31 da                	xor    %ebx,%edx
6cd49bb2:	03 55 b0             	add    -0x50(%ebp),%edx
6cd49bb5:	c1 c2 0f             	rol    $0xf,%edx
6cd49bb8:	01 f2                	add    %esi,%edx
6cd49bba:	8b 7d a4             	mov    -0x5c(%ebp),%edi
6cd49bbd:	8d 8c 39 d1 5d 84 85 	lea    -0x7a7ba22f(%ecx,%edi,1),%ecx
6cd49bc4:	89 4d b0             	mov    %ecx,-0x50(%ebp)
6cd49bc7:	89 d9                	mov    %ebx,%ecx
6cd49bc9:	f7 d1                	not    %ecx
6cd49bcb:	09 d1                	or     %edx,%ecx
6cd49bcd:	31 f1                	xor    %esi,%ecx
6cd49bcf:	03 4d b0             	add    -0x50(%ebp),%ecx
6cd49bd2:	c1 c1 15             	rol    $0x15,%ecx
6cd49bd5:	01 d1                	add    %edx,%ecx
6cd49bd7:	8b 7d 88             	mov    -0x78(%ebp),%edi
6cd49bda:	8d 9c 3b 4f 7e a8 6f 	lea    0x6fa87e4f(%ebx,%edi,1),%ebx
6cd49be1:	89 5d b0             	mov    %ebx,-0x50(%ebp)
6cd49be4:	89 f3                	mov    %esi,%ebx
6cd49be6:	f7 d3                	not    %ebx
6cd49be8:	09 cb                	or     %ecx,%ebx
6cd49bea:	31 d3                	xor    %edx,%ebx
6cd49bec:	03 5d b0             	add    -0x50(%ebp),%ebx
6cd49bef:	c1 c3 06             	rol    $0x6,%ebx
6cd49bf2:	01 cb                	add    %ecx,%ebx
6cd49bf4:	8b 7d ac             	mov    -0x54(%ebp),%edi
6cd49bf7:	8d b4 3e e0 e6 2c fe 	lea    -0x1d31920(%esi,%edi,1),%esi
6cd49bfe:	89 75 b0             	mov    %esi,-0x50(%ebp)
6cd49c01:	89 d6                	mov    %edx,%esi
6cd49c03:	f7 d6                	not    %esi
6cd49c05:	09 de                	or     %ebx,%esi
6cd49c07:	31 ce                	xor    %ecx,%esi
6cd49c09:	03 75 b0             	add    -0x50(%ebp),%esi
6cd49c0c:	c1 c6 0a             	rol    $0xa,%esi
6cd49c0f:	01 de                	add    %ebx,%esi
6cd49c11:	8b 7d 90             	mov    -0x70(%ebp),%edi
6cd49c14:	8d 94 3a 14 43 01 a3 	lea    -0x5cfebcec(%edx,%edi,1),%edx
6cd49c1b:	89 55 b0             	mov    %edx,-0x50(%ebp)
6cd49c1e:	89 ca                	mov    %ecx,%edx
6cd49c20:	f7 d2                	not    %edx
6cd49c22:	09 f2                	or     %esi,%edx
6cd49c24:	31 da                	xor    %ebx,%edx
6cd49c26:	03 55 b0             	add    -0x50(%ebp),%edx
6cd49c29:	c1 c2 0f             	rol    $0xf,%edx
6cd49c2c:	01 f2                	add    %esi,%edx
6cd49c2e:	8b bd 74 ff ff ff    	mov    -0x8c(%ebp),%edi
6cd49c34:	8d 8c 39 a1 11 08 4e 	lea    0x4e0811a1(%ecx,%edi,1),%ecx
6cd49c3b:	89 4d b0             	mov    %ecx,-0x50(%ebp)
6cd49c3e:	89 d9                	mov    %ebx,%ecx
6cd49c40:	f7 d1                	not    %ecx
6cd49c42:	09 d1                	or     %edx,%ecx
6cd49c44:	31 f1                	xor    %esi,%ecx
6cd49c46:	03 4d b0             	add    -0x50(%ebp),%ecx
6cd49c49:	c1 c1 15             	rol    $0x15,%ecx
6cd49c4c:	01 d1                	add    %edx,%ecx
6cd49c4e:	8b 7d 98             	mov    -0x68(%ebp),%edi
6cd49c51:	8d 9c 3b 82 7e 53 f7 	lea    -0x8ac817e(%ebx,%edi,1),%ebx
6cd49c58:	89 5d b0             	mov    %ebx,-0x50(%ebp)
6cd49c5b:	89 f3                	mov    %esi,%ebx
6cd49c5d:	f7 d3                	not    %ebx
6cd49c5f:	09 cb                	or     %ecx,%ebx
6cd49c61:	31 d3                	xor    %edx,%ebx
6cd49c63:	03 5d b0             	add    -0x50(%ebp),%ebx
6cd49c66:	c1 c3 06             	rol    $0x6,%ebx
6cd49c69:	01 cb                	add    %ecx,%ebx
6cd49c6b:	8b bd 7c ff ff ff    	mov    -0x84(%ebp),%edi
6cd49c71:	8d b4 3e 35 f2 3a bd 	lea    -0x42c50dcb(%esi,%edi,1),%esi
6cd49c78:	89 75 b0             	mov    %esi,-0x50(%ebp)
6cd49c7b:	89 d6                	mov    %edx,%esi
6cd49c7d:	f7 d6                	not    %esi
6cd49c7f:	09 de                	or     %ebx,%esi
6cd49c81:	31 ce                	xor    %ecx,%esi
6cd49c83:	03 75 b0             	add    -0x50(%ebp),%esi
6cd49c86:	c1 c6 0a             	rol    $0xa,%esi
6cd49c89:	01 de                	add    %ebx,%esi
6cd49c8b:	8b 7d a0             	mov    -0x60(%ebp),%edi
6cd49c8e:	8d 94 3a bb d2 d7 2a 	lea    0x2ad7d2bb(%edx,%edi,1),%edx
6cd49c95:	89 55 b0             	mov    %edx,-0x50(%ebp)
6cd49c98:	89 ca                	mov    %ecx,%edx
6cd49c9a:	f7 d2                	not    %edx
6cd49c9c:	09 f2                	or     %esi,%edx
6cd49c9e:	31 da                	xor    %ebx,%edx
6cd49ca0:	03 55 b0             	add    -0x50(%ebp),%edx
6cd49ca3:	c1 c2 0f             	rol    $0xf,%edx
6cd49ca6:	01 f2                	add    %esi,%edx
6cd49ca8:	8b 7d 84             	mov    -0x7c(%ebp),%edi
6cd49cab:	8d 8c 39 91 d3 86 eb 	lea    -0x14792c6f(%ecx,%edi,1),%ecx
6cd49cb2:	89 4d b0             	mov    %ecx,-0x50(%ebp)
6cd49cb5:	89 d9                	mov    %ebx,%ecx
6cd49cb7:	f7 d1                	not    %ecx
6cd49cb9:	09 d1                	or     %edx,%ecx
6cd49cbb:	31 f1                	xor    %esi,%ecx
6cd49cbd:	03 4d b0             	add    -0x50(%ebp),%ecx
6cd49cc0:	03 18                	add    (%eax),%ebx
6cd49cc2:	89 18                	mov    %ebx,(%eax)
6cd49cc4:	8b 58 04             	mov    0x4(%eax),%ebx
6cd49cc7:	01 d3                	add    %edx,%ebx
6cd49cc9:	c1 c1 15             	rol    $0x15,%ecx
6cd49ccc:	8d 0c 0b             	lea    (%ebx,%ecx,1),%ecx
6cd49ccf:	89 48 04             	mov    %ecx,0x4(%eax)
6cd49cd2:	01 50 08             	add    %edx,0x8(%eax)
6cd49cd5:	01 70 0c             	add    %esi,0xc(%eax)
6cd49cd8:	81 c4 90 00 00 00    	add    $0x90,%esp
6cd49cde:	5b                   	pop    %ebx
6cd49cdf:	5e                   	pop    %esi
6cd49ce0:	5f                   	pop    %edi
6cd49ce1:	c9                   	leave
6cd49ce2:	c3                   	ret
6cd49ce3:	90                   	nop
6cd49ce4:	55                   	push   %ebp
6cd49ce5:	89 e5                	mov    %esp,%ebp
6cd49ce7:	57                   	push   %edi
6cd49ce8:	56                   	push   %esi
6cd49ce9:	53                   	push   %ebx
6cd49cea:	83 ec 10             	sub    $0x10,%esp
6cd49ced:	89 c3                	mov    %eax,%ebx
6cd49cef:	89 55 e8             	mov    %edx,-0x18(%ebp)
6cd49cf2:	89 4d f0             	mov    %ecx,-0x10(%ebp)
6cd49cf5:	8b 50 10             	mov    0x10(%eax),%edx
6cd49cf8:	89 d0                	mov    %edx,%eax
6cd49cfa:	c1 e8 03             	shr    $0x3,%eax
6cd49cfd:	83 e0 3f             	and    $0x3f,%eax
6cd49d00:	c1 e1 03             	shl    $0x3,%ecx
6cd49d03:	8d 14 11             	lea    (%ecx,%edx,1),%edx
6cd49d06:	89 53 10             	mov    %edx,0x10(%ebx)
6cd49d09:	39 d1                	cmp    %edx,%ecx
6cd49d0b:	77 3f                	ja     6cd49d4c <_socket_wait+0xb98>
6cd49d0d:	8b 53 14             	mov    0x14(%ebx),%edx
6cd49d10:	8b 4d f0             	mov    -0x10(%ebp),%ecx
6cd49d13:	c1 e9 1d             	shr    $0x1d,%ecx
6cd49d16:	01 ca                	add    %ecx,%edx
6cd49d18:	89 53 14             	mov    %edx,0x14(%ebx)
6cd49d1b:	c7 45 ec 40 00 00 00 	movl   $0x40,-0x14(%ebp)
6cd49d22:	29 45 ec             	sub    %eax,-0x14(%ebp)
6cd49d25:	8b 55 ec             	mov    -0x14(%ebp),%edx
6cd49d28:	39 55 f0             	cmp    %edx,-0x10(%ebp)
6cd49d2b:	73 27                	jae    6cd49d54 <_socket_wait+0xba0>
6cd49d2d:	31 f6                	xor    %esi,%esi
6cd49d2f:	83 c3 18             	add    $0x18,%ebx
6cd49d32:	89 5d e4             	mov    %ebx,-0x1c(%ebp)
6cd49d35:	03 45 e4             	add    -0x1c(%ebp),%eax
6cd49d38:	8b 4d f0             	mov    -0x10(%ebp),%ecx
6cd49d3b:	29 f1                	sub    %esi,%ecx
6cd49d3d:	03 75 e8             	add    -0x18(%ebp),%esi
6cd49d40:	89 c7                	mov    %eax,%edi
6cd49d42:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd49d44:	83 c4 10             	add    $0x10,%esp
6cd49d47:	5b                   	pop    %ebx
6cd49d48:	5e                   	pop    %esi
6cd49d49:	5f                   	pop    %edi
6cd49d4a:	c9                   	leave
6cd49d4b:	c3                   	ret
6cd49d4c:	8b 53 14             	mov    0x14(%ebx),%edx
6cd49d4f:	42                   	inc    %edx
6cd49d50:	eb be                	jmp    6cd49d10 <_socket_wait+0xb5c>
6cd49d52:	66 90                	xchg   %ax,%ax
6cd49d54:	8d 73 18             	lea    0x18(%ebx),%esi
6cd49d57:	89 75 e4             	mov    %esi,-0x1c(%ebp)
6cd49d5a:	01 f0                	add    %esi,%eax
6cd49d5c:	89 c7                	mov    %eax,%edi
6cd49d5e:	8b 75 e8             	mov    -0x18(%ebp),%esi
6cd49d61:	89 d1                	mov    %edx,%ecx
6cd49d63:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd49d65:	8b 55 e4             	mov    -0x1c(%ebp),%edx
6cd49d68:	89 d8                	mov    %ebx,%eax
6cd49d6a:	e8 bd f4 ff ff       	call   6cd4922c <_socket_wait+0x78>
6cd49d6f:	8b 45 ec             	mov    -0x14(%ebp),%eax
6cd49d72:	83 c0 3f             	add    $0x3f,%eax
6cd49d75:	39 45 f0             	cmp    %eax,-0x10(%ebp)
6cd49d78:	76 1f                	jbe    6cd49d99 <_socket_wait+0xbe5>
6cd49d7a:	8b 75 ec             	mov    -0x14(%ebp),%esi
6cd49d7d:	8b 7d e8             	mov    -0x18(%ebp),%edi
6cd49d80:	8d 14 37             	lea    (%edi,%esi,1),%edx
6cd49d83:	89 d8                	mov    %ebx,%eax
6cd49d85:	e8 a2 f4 ff ff       	call   6cd4922c <_socket_wait+0x78>
6cd49d8a:	83 c6 40             	add    $0x40,%esi
6cd49d8d:	8d 46 3f             	lea    0x3f(%esi),%eax
6cd49d90:	39 45 f0             	cmp    %eax,-0x10(%ebp)
6cd49d93:	77 eb                	ja     6cd49d80 <_socket_wait+0xbcc>
6cd49d95:	31 c0                	xor    %eax,%eax
6cd49d97:	eb 9c                	jmp    6cd49d35 <_socket_wait+0xb81>
6cd49d99:	8b 75 ec             	mov    -0x14(%ebp),%esi
6cd49d9c:	31 c0                	xor    %eax,%eax
6cd49d9e:	eb 95                	jmp    6cd49d35 <_socket_wait+0xb81>

6cd49da0 <_md5_encode>:
6cd49da0:	55                   	push   %ebp
6cd49da1:	89 e5                	mov    %esp,%ebp
6cd49da3:	56                   	push   %esi
6cd49da4:	53                   	push   %ebx
6cd49da5:	83 ec 60             	sub    $0x60,%esp
6cd49da8:	8b 5d 10             	mov    0x10(%ebp),%ebx
6cd49dab:	c7 45 ac 00 00 00 00 	movl   $0x0,-0x54(%ebp)
6cd49db2:	c7 45 a8 00 00 00 00 	movl   $0x0,-0x58(%ebp)
6cd49db9:	c7 45 98 01 23 45 67 	movl   $0x67452301,-0x68(%ebp)
6cd49dc0:	c7 45 9c 89 ab cd ef 	movl   $0xefcdab89,-0x64(%ebp)
6cd49dc7:	c7 45 a0 fe dc ba 98 	movl   $0x98badcfe,-0x60(%ebp)
6cd49dce:	c7 45 a4 76 54 32 10 	movl   $0x10325476,-0x5c(%ebp)
6cd49dd5:	8d 75 98             	lea    -0x68(%ebp),%esi
6cd49dd8:	8b 4d 0c             	mov    0xc(%ebp),%ecx
6cd49ddb:	8b 55 08             	mov    0x8(%ebp),%edx
6cd49dde:	89 f0                	mov    %esi,%eax
6cd49de0:	e8 ff fe ff ff       	call   6cd49ce4 <_socket_wait+0xb30>
6cd49de5:	8b 45 a8             	mov    -0x58(%ebp),%eax
6cd49de8:	88 45 f0             	mov    %al,-0x10(%ebp)
6cd49deb:	89 c2                	mov    %eax,%edx
6cd49ded:	c1 ea 08             	shr    $0x8,%edx
6cd49df0:	88 55 f1             	mov    %dl,-0xf(%ebp)
6cd49df3:	89 c2                	mov    %eax,%edx
6cd49df5:	c1 ea 10             	shr    $0x10,%edx
6cd49df8:	88 55 f2             	mov    %dl,-0xe(%ebp)
6cd49dfb:	89 c2                	mov    %eax,%edx
6cd49dfd:	c1 ea 18             	shr    $0x18,%edx
6cd49e00:	88 55 f3             	mov    %dl,-0xd(%ebp)
6cd49e03:	8b 55 ac             	mov    -0x54(%ebp),%edx
6cd49e06:	88 55 f4             	mov    %dl,-0xc(%ebp)
6cd49e09:	89 d1                	mov    %edx,%ecx
6cd49e0b:	c1 e9 08             	shr    $0x8,%ecx
6cd49e0e:	88 4d f5             	mov    %cl,-0xb(%ebp)
6cd49e11:	89 d1                	mov    %edx,%ecx
6cd49e13:	c1 e9 10             	shr    $0x10,%ecx
6cd49e16:	88 4d f6             	mov    %cl,-0xa(%ebp)
6cd49e19:	c1 ea 18             	shr    $0x18,%edx
6cd49e1c:	88 55 f7             	mov    %dl,-0x9(%ebp)
6cd49e1f:	c1 e8 03             	shr    $0x3,%eax
6cd49e22:	83 e0 3f             	and    $0x3f,%eax
6cd49e25:	83 f8 37             	cmp    $0x37,%eax
6cd49e28:	0f 86 9a 00 00 00    	jbe    6cd49ec8 <_md5_encode+0x128>
6cd49e2e:	b9 78 00 00 00       	mov    $0x78,%ecx
6cd49e33:	29 c1                	sub    %eax,%ecx
6cd49e35:	ba a0 10 d5 6c       	mov    $0x6cd510a0,%edx
6cd49e3a:	89 f0                	mov    %esi,%eax
6cd49e3c:	e8 a3 fe ff ff       	call   6cd49ce4 <_socket_wait+0xb30>
6cd49e41:	8d 55 f0             	lea    -0x10(%ebp),%edx
6cd49e44:	b9 08 00 00 00       	mov    $0x8,%ecx
6cd49e49:	89 f0                	mov    %esi,%eax
6cd49e4b:	e8 94 fe ff ff       	call   6cd49ce4 <_socket_wait+0xb30>
6cd49e50:	8b 45 98             	mov    -0x68(%ebp),%eax
6cd49e53:	88 03                	mov    %al,(%ebx)
6cd49e55:	89 c2                	mov    %eax,%edx
6cd49e57:	c1 ea 08             	shr    $0x8,%edx
6cd49e5a:	88 53 01             	mov    %dl,0x1(%ebx)
6cd49e5d:	89 c2                	mov    %eax,%edx
6cd49e5f:	c1 ea 10             	shr    $0x10,%edx
6cd49e62:	88 53 02             	mov    %dl,0x2(%ebx)
6cd49e65:	c1 e8 18             	shr    $0x18,%eax
6cd49e68:	88 43 03             	mov    %al,0x3(%ebx)
6cd49e6b:	8b 45 9c             	mov    -0x64(%ebp),%eax
6cd49e6e:	88 43 04             	mov    %al,0x4(%ebx)
6cd49e71:	89 c2                	mov    %eax,%edx
6cd49e73:	c1 ea 08             	shr    $0x8,%edx
6cd49e76:	88 53 05             	mov    %dl,0x5(%ebx)
6cd49e79:	89 c2                	mov    %eax,%edx
6cd49e7b:	c1 ea 10             	shr    $0x10,%edx
6cd49e7e:	88 53 06             	mov    %dl,0x6(%ebx)
6cd49e81:	c1 e8 18             	shr    $0x18,%eax
6cd49e84:	88 43 07             	mov    %al,0x7(%ebx)
6cd49e87:	8b 45 a0             	mov    -0x60(%ebp),%eax
6cd49e8a:	88 43 08             	mov    %al,0x8(%ebx)
6cd49e8d:	89 c2                	mov    %eax,%edx
6cd49e8f:	c1 ea 08             	shr    $0x8,%edx
6cd49e92:	88 53 09             	mov    %dl,0x9(%ebx)
6cd49e95:	89 c2                	mov    %eax,%edx
6cd49e97:	c1 ea 10             	shr    $0x10,%edx
6cd49e9a:	88 53 0a             	mov    %dl,0xa(%ebx)
6cd49e9d:	c1 e8 18             	shr    $0x18,%eax
6cd49ea0:	88 43 0b             	mov    %al,0xb(%ebx)
6cd49ea3:	8b 45 a4             	mov    -0x5c(%ebp),%eax
6cd49ea6:	88 43 0c             	mov    %al,0xc(%ebx)
6cd49ea9:	89 c2                	mov    %eax,%edx
6cd49eab:	c1 ea 08             	shr    $0x8,%edx
6cd49eae:	88 53 0d             	mov    %dl,0xd(%ebx)
6cd49eb1:	89 c2                	mov    %eax,%edx
6cd49eb3:	c1 ea 10             	shr    $0x10,%edx
6cd49eb6:	88 53 0e             	mov    %dl,0xe(%ebx)
6cd49eb9:	c1 e8 18             	shr    $0x18,%eax
6cd49ebc:	88 43 0f             	mov    %al,0xf(%ebx)
6cd49ebf:	83 c4 60             	add    $0x60,%esp
6cd49ec2:	5b                   	pop    %ebx
6cd49ec3:	5e                   	pop    %esi
6cd49ec4:	c9                   	leave
6cd49ec5:	c3                   	ret
6cd49ec6:	66 90                	xchg   %ax,%ax
6cd49ec8:	b9 38 00 00 00       	mov    $0x38,%ecx
6cd49ecd:	29 c1                	sub    %eax,%ecx
6cd49ecf:	e9 61 ff ff ff       	jmp    6cd49e35 <_md5_encode+0x95>

6cd49ed4 <_get_mac_addresses>:
6cd49ed4:	55                   	push   %ebp
6cd49ed5:	89 e5                	mov    %esp,%ebp
6cd49ed7:	57                   	push   %edi
6cd49ed8:	56                   	push   %esi
6cd49ed9:	53                   	push   %ebx
6cd49eda:	83 ec 2c             	sub    $0x2c,%esp
6cd49edd:	8b 75 0c             	mov    0xc(%ebp),%esi
6cd49ee0:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
6cd49ee7:	8d 5d e4             	lea    -0x1c(%ebp),%ebx
6cd49eea:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd49eee:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
6cd49ef5:	e8 8e 10 00 00       	call   6cd4af88 <_GetAdaptersInfo@8>
6cd49efa:	83 ec 08             	sub    $0x8,%esp
6cd49efd:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd49f00:	85 c0                	test   %eax,%eax
6cd49f02:	75 0c                	jne    6cd49f10 <_get_mac_addresses+0x3c>
6cd49f04:	31 c0                	xor    %eax,%eax
6cd49f06:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd49f09:	5b                   	pop    %ebx
6cd49f0a:	5e                   	pop    %esi
6cd49f0b:	5f                   	pop    %edi
6cd49f0c:	c9                   	leave
6cd49f0d:	c3                   	ret
6cd49f0e:	66 90                	xchg   %ax,%ax
6cd49f10:	89 04 24             	mov    %eax,(%esp)
6cd49f13:	e8 a8 10 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd49f18:	89 c7                	mov    %eax,%edi
6cd49f1a:	85 c0                	test   %eax,%eax
6cd49f1c:	74 e6                	je     6cd49f04 <_get_mac_addresses+0x30>
6cd49f1e:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd49f22:	89 04 24             	mov    %eax,(%esp)
6cd49f25:	e8 5e 10 00 00       	call   6cd4af88 <_GetAdaptersInfo@8>
6cd49f2a:	83 ec 08             	sub    $0x8,%esp
6cd49f2d:	85 c0                	test   %eax,%eax
6cd49f2f:	75 4f                	jne    6cd49f80 <_get_mac_addresses+0xac>
6cd49f31:	8b 4d 08             	mov    0x8(%ebp),%ecx
6cd49f34:	89 fa                	mov    %edi,%edx
6cd49f36:	31 db                	xor    %ebx,%ebx
6cd49f38:	8a 82 94 01 00 00    	mov    0x194(%edx),%al
6cd49f3e:	88 01                	mov    %al,(%ecx)
6cd49f40:	8a 82 95 01 00 00    	mov    0x195(%edx),%al
6cd49f46:	88 41 01             	mov    %al,0x1(%ecx)
6cd49f49:	8a 82 96 01 00 00    	mov    0x196(%edx),%al
6cd49f4f:	88 41 02             	mov    %al,0x2(%ecx)
6cd49f52:	8a 82 97 01 00 00    	mov    0x197(%edx),%al
6cd49f58:	88 41 03             	mov    %al,0x3(%ecx)
6cd49f5b:	8a 82 98 01 00 00    	mov    0x198(%edx),%al
6cd49f61:	88 41 04             	mov    %al,0x4(%ecx)
6cd49f64:	8a 82 99 01 00 00    	mov    0x199(%edx),%al
6cd49f6a:	88 41 05             	mov    %al,0x5(%ecx)
6cd49f6d:	8b 12                	mov    (%edx),%edx
6cd49f6f:	43                   	inc    %ebx
6cd49f70:	85 d2                	test   %edx,%edx
6cd49f72:	74 0e                	je     6cd49f82 <_get_mac_addresses+0xae>
6cd49f74:	83 c1 06             	add    $0x6,%ecx
6cd49f77:	39 de                	cmp    %ebx,%esi
6cd49f79:	75 bd                	jne    6cd49f38 <_get_mac_addresses+0x64>
6cd49f7b:	eb 05                	jmp    6cd49f82 <_get_mac_addresses+0xae>
6cd49f7d:	8d 76 00             	lea    0x0(%esi),%esi
6cd49f80:	31 db                	xor    %ebx,%ebx
6cd49f82:	89 3c 24             	mov    %edi,(%esp)
6cd49f85:	e8 2e 10 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd49f8a:	89 d8                	mov    %ebx,%eax
6cd49f8c:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd49f8f:	5b                   	pop    %ebx
6cd49f90:	5e                   	pop    %esi
6cd49f91:	5f                   	pop    %edi
6cd49f92:	c9                   	leave
6cd49f93:	c3                   	ret

6cd49f94 <_fnmatch>:
6cd49f94:	55                   	push   %ebp
6cd49f95:	89 e5                	mov    %esp,%ebp
6cd49f97:	57                   	push   %edi
6cd49f98:	56                   	push   %esi
6cd49f99:	53                   	push   %ebx
6cd49f9a:	83 ec 7c             	sub    $0x7c,%esp
6cd49f9d:	8b 55 08             	mov    0x8(%ebp),%edx
6cd49fa0:	8a 02                	mov    (%edx),%al
6cd49fa2:	84 c0                	test   %al,%al
6cd49fa4:	74 44                	je     6cd49fea <_fnmatch+0x56>
6cd49fa6:	8b 5d 0c             	mov    0xc(%ebp),%ebx
6cd49fa9:	8a 0b                	mov    (%ebx),%cl
6cd49fab:	84 c9                	test   %cl,%cl
6cd49fad:	0f 84 77 04 00 00    	je     6cd4a42a <_fnmatch+0x496>
6cd49fb3:	3c 2a                	cmp    $0x2a,%al
6cd49fb5:	74 43                	je     6cd49ffa <_fnmatch+0x66>
6cd49fb7:	8b 5d 0c             	mov    0xc(%ebp),%ebx
6cd49fba:	eb 16                	jmp    6cd49fd2 <_fnmatch+0x3e>
6cd49fbc:	42                   	inc    %edx
6cd49fbd:	43                   	inc    %ebx
6cd49fbe:	8a 02                	mov    (%edx),%al
6cd49fc0:	84 c0                	test   %al,%al
6cd49fc2:	74 23                	je     6cd49fe7 <_fnmatch+0x53>
6cd49fc4:	8a 0b                	mov    (%ebx),%cl
6cd49fc6:	84 c9                	test   %cl,%cl
6cd49fc8:	0f 84 5c 04 00 00    	je     6cd4a42a <_fnmatch+0x496>
6cd49fce:	3c 2a                	cmp    $0x2a,%al
6cd49fd0:	74 25                	je     6cd49ff7 <_fnmatch+0x63>
6cd49fd2:	3c 3f                	cmp    $0x3f,%al
6cd49fd4:	74 e6                	je     6cd49fbc <_fnmatch+0x28>
6cd49fd6:	38 c8                	cmp    %cl,%al
6cd49fd8:	74 e2                	je     6cd49fbc <_fnmatch+0x28>
6cd49fda:	b8 01 00 00 00       	mov    $0x1,%eax
6cd49fdf:	83 c4 7c             	add    $0x7c,%esp
6cd49fe2:	5b                   	pop    %ebx
6cd49fe3:	5e                   	pop    %esi
6cd49fe4:	5f                   	pop    %edi
6cd49fe5:	c9                   	leave
6cd49fe6:	c3                   	ret
6cd49fe7:	89 5d 0c             	mov    %ebx,0xc(%ebp)
6cd49fea:	8b 5d 0c             	mov    0xc(%ebp),%ebx
6cd49fed:	31 c0                	xor    %eax,%eax
6cd49fef:	80 3b 00             	cmpb   $0x0,(%ebx)
6cd49ff2:	0f 95 c0             	setne  %al
6cd49ff5:	eb e8                	jmp    6cd49fdf <_fnmatch+0x4b>
6cd49ff7:	89 5d 0c             	mov    %ebx,0xc(%ebp)
6cd49ffa:	8d 42 01             	lea    0x1(%edx),%eax
6cd49ffd:	89 45 8c             	mov    %eax,-0x74(%ebp)
6cd4a000:	8a 52 01             	mov    0x1(%edx),%dl
6cd4a003:	88 55 97             	mov    %dl,-0x69(%ebp)
6cd4a006:	31 c0                	xor    %eax,%eax
6cd4a008:	84 d2                	test   %dl,%dl
6cd4a00a:	74 d3                	je     6cd49fdf <_fnmatch+0x4b>
6cd4a00c:	84 c9                	test   %cl,%cl
6cd4a00e:	74 3c                	je     6cd4a04c <_fnmatch+0xb8>
6cd4a010:	80 7d 97 2a          	cmpb   $0x2a,-0x69(%ebp)
6cd4a014:	0f 84 47 04 00 00    	je     6cd4a461 <_fnmatch+0x4cd>
6cd4a01a:	8a 45 97             	mov    -0x69(%ebp),%al
6cd4a01d:	8b 5d 0c             	mov    0xc(%ebp),%ebx
6cd4a020:	89 5d a8             	mov    %ebx,-0x58(%ebp)
6cd4a023:	8b 55 8c             	mov    -0x74(%ebp),%edx
6cd4a026:	eb 0a                	jmp    6cd4a032 <_fnmatch+0x9e>
6cd4a028:	8a 0b                	mov    (%ebx),%cl
6cd4a02a:	84 c9                	test   %cl,%cl
6cd4a02c:	74 21                	je     6cd4a04f <_fnmatch+0xbb>
6cd4a02e:	3c 2a                	cmp    $0x2a,%al
6cd4a030:	74 34                	je     6cd4a066 <_fnmatch+0xd2>
6cd4a032:	3c 3f                	cmp    $0x3f,%al
6cd4a034:	74 04                	je     6cd4a03a <_fnmatch+0xa6>
6cd4a036:	38 c8                	cmp    %cl,%al
6cd4a038:	75 19                	jne    6cd4a053 <_fnmatch+0xbf>
6cd4a03a:	42                   	inc    %edx
6cd4a03b:	43                   	inc    %ebx
6cd4a03c:	8a 02                	mov    (%edx),%al
6cd4a03e:	84 c0                	test   %al,%al
6cd4a040:	75 e6                	jne    6cd4a028 <_fnmatch+0x94>
6cd4a042:	80 3b 00             	cmpb   $0x0,(%ebx)
6cd4a045:	75 0c                	jne    6cd4a053 <_fnmatch+0xbf>
6cd4a047:	90                   	nop
6cd4a048:	31 c0                	xor    %eax,%eax
6cd4a04a:	eb 93                	jmp    6cd49fdf <_fnmatch+0x4b>
6cd4a04c:	8a 45 97             	mov    -0x69(%ebp),%al
6cd4a04f:	3c 2a                	cmp    $0x2a,%al
6cd4a051:	74 f5                	je     6cd4a048 <_fnmatch+0xb4>
6cd4a053:	ff 45 0c             	incl   0xc(%ebp)
6cd4a056:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd4a059:	80 38 00             	cmpb   $0x0,(%eax)
6cd4a05c:	0f 84 78 ff ff ff    	je     6cd49fda <_fnmatch+0x46>
6cd4a062:	8a 08                	mov    (%eax),%cl
6cd4a064:	eb a6                	jmp    6cd4a00c <_fnmatch+0x78>
6cd4a066:	89 5d a8             	mov    %ebx,-0x58(%ebp)
6cd4a069:	8d 5a 01             	lea    0x1(%edx),%ebx
6cd4a06c:	89 5d 90             	mov    %ebx,-0x70(%ebp)
6cd4a06f:	8a 52 01             	mov    0x1(%edx),%dl
6cd4a072:	88 55 9f             	mov    %dl,-0x61(%ebp)
6cd4a075:	84 d2                	test   %dl,%dl
6cd4a077:	74 cf                	je     6cd4a048 <_fnmatch+0xb4>
6cd4a079:	8b 45 a8             	mov    -0x58(%ebp),%eax
6cd4a07c:	8a 08                	mov    (%eax),%cl
6cd4a07e:	84 c9                	test   %cl,%cl
6cd4a080:	74 51                	je     6cd4a0d3 <_fnmatch+0x13f>
6cd4a082:	80 7d 9f 2a          	cmpb   $0x2a,-0x61(%ebp)
6cd4a086:	0f 84 b9 03 00 00    	je     6cd4a445 <_fnmatch+0x4b1>
6cd4a08c:	8a 45 9f             	mov    -0x61(%ebp),%al
6cd4a08f:	8b 55 a8             	mov    -0x58(%ebp),%edx
6cd4a092:	89 55 b8             	mov    %edx,-0x48(%ebp)
6cd4a095:	8b 55 90             	mov    -0x70(%ebp),%edx
6cd4a098:	8b 5d b8             	mov    -0x48(%ebp),%ebx
6cd4a09b:	eb 0d                	jmp    6cd4a0aa <_fnmatch+0x116>
6cd4a09d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4a0a0:	8a 0b                	mov    (%ebx),%cl
6cd4a0a2:	84 c9                	test   %cl,%cl
6cd4a0a4:	74 30                	je     6cd4a0d6 <_fnmatch+0x142>
6cd4a0a6:	3c 2a                	cmp    $0x2a,%al
6cd4a0a8:	74 37                	je     6cd4a0e1 <_fnmatch+0x14d>
6cd4a0aa:	3c 3f                	cmp    $0x3f,%al
6cd4a0ac:	74 04                	je     6cd4a0b2 <_fnmatch+0x11e>
6cd4a0ae:	38 c8                	cmp    %cl,%al
6cd4a0b0:	75 0d                	jne    6cd4a0bf <_fnmatch+0x12b>
6cd4a0b2:	42                   	inc    %edx
6cd4a0b3:	43                   	inc    %ebx
6cd4a0b4:	8a 02                	mov    (%edx),%al
6cd4a0b6:	84 c0                	test   %al,%al
6cd4a0b8:	75 e6                	jne    6cd4a0a0 <_fnmatch+0x10c>
6cd4a0ba:	80 3b 00             	cmpb   $0x0,(%ebx)
6cd4a0bd:	74 89                	je     6cd4a048 <_fnmatch+0xb4>
6cd4a0bf:	ff 45 a8             	incl   -0x58(%ebp)
6cd4a0c2:	8b 5d a8             	mov    -0x58(%ebp),%ebx
6cd4a0c5:	80 3b 00             	cmpb   $0x0,(%ebx)
6cd4a0c8:	74 89                	je     6cd4a053 <_fnmatch+0xbf>
6cd4a0ca:	8b 45 a8             	mov    -0x58(%ebp),%eax
6cd4a0cd:	8a 08                	mov    (%eax),%cl
6cd4a0cf:	84 c9                	test   %cl,%cl
6cd4a0d1:	75 af                	jne    6cd4a082 <_fnmatch+0xee>
6cd4a0d3:	8a 45 9f             	mov    -0x61(%ebp),%al
6cd4a0d6:	3c 2a                	cmp    $0x2a,%al
6cd4a0d8:	75 e5                	jne    6cd4a0bf <_fnmatch+0x12b>
6cd4a0da:	31 c0                	xor    %eax,%eax
6cd4a0dc:	e9 fe fe ff ff       	jmp    6cd49fdf <_fnmatch+0x4b>
6cd4a0e1:	89 5d b8             	mov    %ebx,-0x48(%ebp)
6cd4a0e4:	8d 5a 01             	lea    0x1(%edx),%ebx
6cd4a0e7:	89 5d 98             	mov    %ebx,-0x68(%ebp)
6cd4a0ea:	8a 52 01             	mov    0x1(%edx),%dl
6cd4a0ed:	88 55 a7             	mov    %dl,-0x59(%ebp)
6cd4a0f0:	84 d2                	test   %dl,%dl
6cd4a0f2:	0f 84 50 ff ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a0f8:	8b 5d b8             	mov    -0x48(%ebp),%ebx
6cd4a0fb:	8a 0b                	mov    (%ebx),%cl
6cd4a0fd:	84 c9                	test   %cl,%cl
6cd4a0ff:	74 52                	je     6cd4a153 <_fnmatch+0x1bf>
6cd4a101:	80 7d a7 2a          	cmpb   $0x2a,-0x59(%ebp)
6cd4a105:	0f 84 48 03 00 00    	je     6cd4a453 <_fnmatch+0x4bf>
6cd4a10b:	8a 45 a7             	mov    -0x59(%ebp),%al
6cd4a10e:	89 5d c4             	mov    %ebx,-0x3c(%ebp)
6cd4a111:	8b 55 98             	mov    -0x68(%ebp),%edx
6cd4a114:	eb 0c                	jmp    6cd4a122 <_fnmatch+0x18e>
6cd4a116:	66 90                	xchg   %ax,%ax
6cd4a118:	8a 0b                	mov    (%ebx),%cl
6cd4a11a:	84 c9                	test   %cl,%cl
6cd4a11c:	74 38                	je     6cd4a156 <_fnmatch+0x1c2>
6cd4a11e:	3c 2a                	cmp    $0x2a,%al
6cd4a120:	74 3f                	je     6cd4a161 <_fnmatch+0x1cd>
6cd4a122:	3c 3f                	cmp    $0x3f,%al
6cd4a124:	74 04                	je     6cd4a12a <_fnmatch+0x196>
6cd4a126:	38 c8                	cmp    %cl,%al
6cd4a128:	75 11                	jne    6cd4a13b <_fnmatch+0x1a7>
6cd4a12a:	42                   	inc    %edx
6cd4a12b:	43                   	inc    %ebx
6cd4a12c:	8a 02                	mov    (%edx),%al
6cd4a12e:	84 c0                	test   %al,%al
6cd4a130:	75 e6                	jne    6cd4a118 <_fnmatch+0x184>
6cd4a132:	80 3b 00             	cmpb   $0x0,(%ebx)
6cd4a135:	0f 84 0d ff ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a13b:	ff 45 b8             	incl   -0x48(%ebp)
6cd4a13e:	8b 55 b8             	mov    -0x48(%ebp),%edx
6cd4a141:	80 3a 00             	cmpb   $0x0,(%edx)
6cd4a144:	0f 84 75 ff ff ff    	je     6cd4a0bf <_fnmatch+0x12b>
6cd4a14a:	8b 5d b8             	mov    -0x48(%ebp),%ebx
6cd4a14d:	8a 0b                	mov    (%ebx),%cl
6cd4a14f:	84 c9                	test   %cl,%cl
6cd4a151:	75 ae                	jne    6cd4a101 <_fnmatch+0x16d>
6cd4a153:	8a 45 a7             	mov    -0x59(%ebp),%al
6cd4a156:	3c 2a                	cmp    $0x2a,%al
6cd4a158:	75 e1                	jne    6cd4a13b <_fnmatch+0x1a7>
6cd4a15a:	31 c0                	xor    %eax,%eax
6cd4a15c:	e9 7e fe ff ff       	jmp    6cd49fdf <_fnmatch+0x4b>
6cd4a161:	89 5d c4             	mov    %ebx,-0x3c(%ebp)
6cd4a164:	8d 5a 01             	lea    0x1(%edx),%ebx
6cd4a167:	89 5d a0             	mov    %ebx,-0x60(%ebp)
6cd4a16a:	8a 52 01             	mov    0x1(%edx),%dl
6cd4a16d:	88 55 b7             	mov    %dl,-0x49(%ebp)
6cd4a170:	84 d2                	test   %dl,%dl
6cd4a172:	0f 84 d0 fe ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a178:	8b 45 c4             	mov    -0x3c(%ebp),%eax
6cd4a17b:	8a 08                	mov    (%eax),%cl
6cd4a17d:	84 c9                	test   %cl,%cl
6cd4a17f:	74 56                	je     6cd4a1d7 <_fnmatch+0x243>
6cd4a181:	80 7d b7 2a          	cmpb   $0x2a,-0x49(%ebp)
6cd4a185:	0f 84 ac 02 00 00    	je     6cd4a437 <_fnmatch+0x4a3>
6cd4a18b:	8a 45 b7             	mov    -0x49(%ebp),%al
6cd4a18e:	8b 55 c4             	mov    -0x3c(%ebp),%edx
6cd4a191:	89 55 d0             	mov    %edx,-0x30(%ebp)
6cd4a194:	8b 55 a0             	mov    -0x60(%ebp),%edx
6cd4a197:	8b 5d d0             	mov    -0x30(%ebp),%ebx
6cd4a19a:	eb 0a                	jmp    6cd4a1a6 <_fnmatch+0x212>
6cd4a19c:	8a 0b                	mov    (%ebx),%cl
6cd4a19e:	84 c9                	test   %cl,%cl
6cd4a1a0:	74 38                	je     6cd4a1da <_fnmatch+0x246>
6cd4a1a2:	3c 2a                	cmp    $0x2a,%al
6cd4a1a4:	74 3f                	je     6cd4a1e5 <_fnmatch+0x251>
6cd4a1a6:	3c 3f                	cmp    $0x3f,%al
6cd4a1a8:	74 04                	je     6cd4a1ae <_fnmatch+0x21a>
6cd4a1aa:	38 c8                	cmp    %cl,%al
6cd4a1ac:	75 11                	jne    6cd4a1bf <_fnmatch+0x22b>
6cd4a1ae:	42                   	inc    %edx
6cd4a1af:	43                   	inc    %ebx
6cd4a1b0:	8a 02                	mov    (%edx),%al
6cd4a1b2:	84 c0                	test   %al,%al
6cd4a1b4:	75 e6                	jne    6cd4a19c <_fnmatch+0x208>
6cd4a1b6:	80 3b 00             	cmpb   $0x0,(%ebx)
6cd4a1b9:	0f 84 89 fe ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a1bf:	ff 45 c4             	incl   -0x3c(%ebp)
6cd4a1c2:	8b 45 c4             	mov    -0x3c(%ebp),%eax
6cd4a1c5:	80 38 00             	cmpb   $0x0,(%eax)
6cd4a1c8:	0f 84 6d ff ff ff    	je     6cd4a13b <_fnmatch+0x1a7>
6cd4a1ce:	8b 45 c4             	mov    -0x3c(%ebp),%eax
6cd4a1d1:	8a 08                	mov    (%eax),%cl
6cd4a1d3:	84 c9                	test   %cl,%cl
6cd4a1d5:	75 aa                	jne    6cd4a181 <_fnmatch+0x1ed>
6cd4a1d7:	8a 45 b7             	mov    -0x49(%ebp),%al
6cd4a1da:	3c 2a                	cmp    $0x2a,%al
6cd4a1dc:	75 e1                	jne    6cd4a1bf <_fnmatch+0x22b>
6cd4a1de:	31 c0                	xor    %eax,%eax
6cd4a1e0:	e9 fa fd ff ff       	jmp    6cd49fdf <_fnmatch+0x4b>
6cd4a1e5:	89 5d d0             	mov    %ebx,-0x30(%ebp)
6cd4a1e8:	8d 5a 01             	lea    0x1(%edx),%ebx
6cd4a1eb:	89 5d ac             	mov    %ebx,-0x54(%ebp)
6cd4a1ee:	8a 52 01             	mov    0x1(%edx),%dl
6cd4a1f1:	88 55 c3             	mov    %dl,-0x3d(%ebp)
6cd4a1f4:	84 d2                	test   %dl,%dl
6cd4a1f6:	0f 84 4c fe ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a1fc:	8b 5d d0             	mov    -0x30(%ebp),%ebx
6cd4a1ff:	8a 0b                	mov    (%ebx),%cl
6cd4a201:	84 c9                	test   %cl,%cl
6cd4a203:	74 52                	je     6cd4a257 <_fnmatch+0x2c3>
6cd4a205:	80 7d c3 2a          	cmpb   $0x2a,-0x3d(%ebp)
6cd4a209:	0f 84 0d 02 00 00    	je     6cd4a41c <_fnmatch+0x488>
6cd4a20f:	8a 45 c3             	mov    -0x3d(%ebp),%al
6cd4a212:	89 5d dc             	mov    %ebx,-0x24(%ebp)
6cd4a215:	8b 55 ac             	mov    -0x54(%ebp),%edx
6cd4a218:	eb 0c                	jmp    6cd4a226 <_fnmatch+0x292>
6cd4a21a:	66 90                	xchg   %ax,%ax
6cd4a21c:	8a 0b                	mov    (%ebx),%cl
6cd4a21e:	84 c9                	test   %cl,%cl
6cd4a220:	74 38                	je     6cd4a25a <_fnmatch+0x2c6>
6cd4a222:	3c 2a                	cmp    $0x2a,%al
6cd4a224:	74 3f                	je     6cd4a265 <_fnmatch+0x2d1>
6cd4a226:	3c 3f                	cmp    $0x3f,%al
6cd4a228:	74 04                	je     6cd4a22e <_fnmatch+0x29a>
6cd4a22a:	38 c8                	cmp    %cl,%al
6cd4a22c:	75 11                	jne    6cd4a23f <_fnmatch+0x2ab>
6cd4a22e:	42                   	inc    %edx
6cd4a22f:	43                   	inc    %ebx
6cd4a230:	8a 02                	mov    (%edx),%al
6cd4a232:	84 c0                	test   %al,%al
6cd4a234:	75 e6                	jne    6cd4a21c <_fnmatch+0x288>
6cd4a236:	80 3b 00             	cmpb   $0x0,(%ebx)
6cd4a239:	0f 84 09 fe ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a23f:	ff 45 d0             	incl   -0x30(%ebp)
6cd4a242:	8b 5d d0             	mov    -0x30(%ebp),%ebx
6cd4a245:	80 3b 00             	cmpb   $0x0,(%ebx)
6cd4a248:	0f 84 71 ff ff ff    	je     6cd4a1bf <_fnmatch+0x22b>
6cd4a24e:	8b 5d d0             	mov    -0x30(%ebp),%ebx
6cd4a251:	8a 0b                	mov    (%ebx),%cl
6cd4a253:	84 c9                	test   %cl,%cl
6cd4a255:	75 ae                	jne    6cd4a205 <_fnmatch+0x271>
6cd4a257:	8a 45 c3             	mov    -0x3d(%ebp),%al
6cd4a25a:	3c 2a                	cmp    $0x2a,%al
6cd4a25c:	75 e1                	jne    6cd4a23f <_fnmatch+0x2ab>
6cd4a25e:	31 c0                	xor    %eax,%eax
6cd4a260:	e9 7a fd ff ff       	jmp    6cd49fdf <_fnmatch+0x4b>
6cd4a265:	89 5d dc             	mov    %ebx,-0x24(%ebp)
6cd4a268:	8d 5a 01             	lea    0x1(%edx),%ebx
6cd4a26b:	89 5d bc             	mov    %ebx,-0x44(%ebp)
6cd4a26e:	8a 52 01             	mov    0x1(%edx),%dl
6cd4a271:	88 55 cf             	mov    %dl,-0x31(%ebp)
6cd4a274:	84 d2                	test   %dl,%dl
6cd4a276:	0f 84 cc fd ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a27c:	8b 55 dc             	mov    -0x24(%ebp),%edx
6cd4a27f:	8a 0a                	mov    (%edx),%cl
6cd4a281:	84 c9                	test   %cl,%cl
6cd4a283:	74 4e                	je     6cd4a2d3 <_fnmatch+0x33f>
6cd4a285:	80 7d cf 2a          	cmpb   $0x2a,-0x31(%ebp)
6cd4a289:	74 56                	je     6cd4a2e1 <_fnmatch+0x34d>
6cd4a28b:	8a 45 cf             	mov    -0x31(%ebp),%al
6cd4a28e:	89 d7                	mov    %edx,%edi
6cd4a290:	8b 55 bc             	mov    -0x44(%ebp),%edx
6cd4a293:	eb 0d                	jmp    6cd4a2a2 <_fnmatch+0x30e>
6cd4a295:	8d 76 00             	lea    0x0(%esi),%esi
6cd4a298:	8a 0f                	mov    (%edi),%cl
6cd4a29a:	84 c9                	test   %cl,%cl
6cd4a29c:	74 38                	je     6cd4a2d6 <_fnmatch+0x342>
6cd4a29e:	3c 2a                	cmp    $0x2a,%al
6cd4a2a0:	74 45                	je     6cd4a2e7 <_fnmatch+0x353>
6cd4a2a2:	3c 3f                	cmp    $0x3f,%al
6cd4a2a4:	74 04                	je     6cd4a2aa <_fnmatch+0x316>
6cd4a2a6:	38 c8                	cmp    %cl,%al
6cd4a2a8:	75 11                	jne    6cd4a2bb <_fnmatch+0x327>
6cd4a2aa:	42                   	inc    %edx
6cd4a2ab:	47                   	inc    %edi
6cd4a2ac:	8a 02                	mov    (%edx),%al
6cd4a2ae:	84 c0                	test   %al,%al
6cd4a2b0:	75 e6                	jne    6cd4a298 <_fnmatch+0x304>
6cd4a2b2:	80 3f 00             	cmpb   $0x0,(%edi)
6cd4a2b5:	0f 84 8d fd ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a2bb:	ff 45 dc             	incl   -0x24(%ebp)
6cd4a2be:	8b 55 dc             	mov    -0x24(%ebp),%edx
6cd4a2c1:	80 3a 00             	cmpb   $0x0,(%edx)
6cd4a2c4:	0f 84 75 ff ff ff    	je     6cd4a23f <_fnmatch+0x2ab>
6cd4a2ca:	8b 55 dc             	mov    -0x24(%ebp),%edx
6cd4a2cd:	8a 0a                	mov    (%edx),%cl
6cd4a2cf:	84 c9                	test   %cl,%cl
6cd4a2d1:	75 b2                	jne    6cd4a285 <_fnmatch+0x2f1>
6cd4a2d3:	8a 45 cf             	mov    -0x31(%ebp),%al
6cd4a2d6:	3c 2a                	cmp    $0x2a,%al
6cd4a2d8:	75 e1                	jne    6cd4a2bb <_fnmatch+0x327>
6cd4a2da:	31 c0                	xor    %eax,%eax
6cd4a2dc:	e9 fe fc ff ff       	jmp    6cd49fdf <_fnmatch+0x4b>
6cd4a2e1:	8b 7d dc             	mov    -0x24(%ebp),%edi
6cd4a2e4:	8b 55 bc             	mov    -0x44(%ebp),%edx
6cd4a2e7:	8d 42 01             	lea    0x1(%edx),%eax
6cd4a2ea:	89 45 c8             	mov    %eax,-0x38(%ebp)
6cd4a2ed:	8a 52 01             	mov    0x1(%edx),%dl
6cd4a2f0:	88 55 db             	mov    %dl,-0x25(%ebp)
6cd4a2f3:	84 d2                	test   %dl,%dl
6cd4a2f5:	0f 84 4d fd ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a2fb:	89 7d e0             	mov    %edi,-0x20(%ebp)
6cd4a2fe:	89 f8                	mov    %edi,%eax
6cd4a300:	8a 08                	mov    (%eax),%cl
6cd4a302:	84 c9                	test   %cl,%cl
6cd4a304:	74 4e                	je     6cd4a354 <_fnmatch+0x3c0>
6cd4a306:	66 90                	xchg   %ax,%ax
6cd4a308:	80 7d db 2a          	cmpb   $0x2a,-0x25(%ebp)
6cd4a30c:	74 55                	je     6cd4a363 <_fnmatch+0x3cf>
6cd4a30e:	8a 45 db             	mov    -0x25(%ebp),%al
6cd4a311:	8b 75 e0             	mov    -0x20(%ebp),%esi
6cd4a314:	8b 55 c8             	mov    -0x38(%ebp),%edx
6cd4a317:	eb 0d                	jmp    6cd4a326 <_fnmatch+0x392>
6cd4a319:	8d 76 00             	lea    0x0(%esi),%esi
6cd4a31c:	8a 0e                	mov    (%esi),%cl
6cd4a31e:	84 c9                	test   %cl,%cl
6cd4a320:	74 36                	je     6cd4a358 <_fnmatch+0x3c4>
6cd4a322:	3c 2a                	cmp    $0x2a,%al
6cd4a324:	74 46                	je     6cd4a36c <_fnmatch+0x3d8>
6cd4a326:	3c 3f                	cmp    $0x3f,%al
6cd4a328:	74 04                	je     6cd4a32e <_fnmatch+0x39a>
6cd4a32a:	38 c8                	cmp    %cl,%al
6cd4a32c:	75 11                	jne    6cd4a33f <_fnmatch+0x3ab>
6cd4a32e:	42                   	inc    %edx
6cd4a32f:	46                   	inc    %esi
6cd4a330:	8a 02                	mov    (%edx),%al
6cd4a332:	84 c0                	test   %al,%al
6cd4a334:	75 e6                	jne    6cd4a31c <_fnmatch+0x388>
6cd4a336:	80 3e 00             	cmpb   $0x0,(%esi)
6cd4a339:	0f 84 09 fd ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a33f:	ff 45 e0             	incl   -0x20(%ebp)
6cd4a342:	8b 45 e0             	mov    -0x20(%ebp),%eax
6cd4a345:	80 38 00             	cmpb   $0x0,(%eax)
6cd4a348:	0f 84 6d ff ff ff    	je     6cd4a2bb <_fnmatch+0x327>
6cd4a34e:	8a 08                	mov    (%eax),%cl
6cd4a350:	84 c9                	test   %cl,%cl
6cd4a352:	75 b4                	jne    6cd4a308 <_fnmatch+0x374>
6cd4a354:	8a 45 db             	mov    -0x25(%ebp),%al
6cd4a357:	90                   	nop
6cd4a358:	3c 2a                	cmp    $0x2a,%al
6cd4a35a:	75 e3                	jne    6cd4a33f <_fnmatch+0x3ab>
6cd4a35c:	31 c0                	xor    %eax,%eax
6cd4a35e:	e9 7c fc ff ff       	jmp    6cd49fdf <_fnmatch+0x4b>
6cd4a363:	8b 75 e0             	mov    -0x20(%ebp),%esi
6cd4a366:	8b 55 c8             	mov    -0x38(%ebp),%edx
6cd4a369:	8d 76 00             	lea    0x0(%esi),%esi
6cd4a36c:	8d 5a 01             	lea    0x1(%edx),%ebx
6cd4a36f:	89 5d d4             	mov    %ebx,-0x2c(%ebp)
6cd4a372:	8a 52 01             	mov    0x1(%edx),%dl
6cd4a375:	88 55 e7             	mov    %dl,-0x19(%ebp)
6cd4a378:	84 d2                	test   %dl,%dl
6cd4a37a:	0f 84 c8 fc ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a380:	8a 0e                	mov    (%esi),%cl
6cd4a382:	84 c9                	test   %cl,%cl
6cd4a384:	74 45                	je     6cd4a3cb <_fnmatch+0x437>
6cd4a386:	80 7d e7 2a          	cmpb   $0x2a,-0x19(%ebp)
6cd4a38a:	74 4f                	je     6cd4a3db <_fnmatch+0x447>
6cd4a38c:	8a 45 e7             	mov    -0x19(%ebp),%al
6cd4a38f:	89 f3                	mov    %esi,%ebx
6cd4a391:	8b 55 d4             	mov    -0x2c(%ebp),%edx
6cd4a394:	eb 0c                	jmp    6cd4a3a2 <_fnmatch+0x40e>
6cd4a396:	66 90                	xchg   %ax,%ax
6cd4a398:	8a 0b                	mov    (%ebx),%cl
6cd4a39a:	84 c9                	test   %cl,%cl
6cd4a39c:	74 32                	je     6cd4a3d0 <_fnmatch+0x43c>
6cd4a39e:	3c 2a                	cmp    $0x2a,%al
6cd4a3a0:	74 3e                	je     6cd4a3e0 <_fnmatch+0x44c>
6cd4a3a2:	3c 3f                	cmp    $0x3f,%al
6cd4a3a4:	74 04                	je     6cd4a3aa <_fnmatch+0x416>
6cd4a3a6:	38 c8                	cmp    %cl,%al
6cd4a3a8:	75 11                	jne    6cd4a3bb <_fnmatch+0x427>
6cd4a3aa:	42                   	inc    %edx
6cd4a3ab:	43                   	inc    %ebx
6cd4a3ac:	8a 02                	mov    (%edx),%al
6cd4a3ae:	84 c0                	test   %al,%al
6cd4a3b0:	75 e6                	jne    6cd4a398 <_fnmatch+0x404>
6cd4a3b2:	80 3b 00             	cmpb   $0x0,(%ebx)
6cd4a3b5:	0f 84 8d fc ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a3bb:	46                   	inc    %esi
6cd4a3bc:	80 3e 00             	cmpb   $0x0,(%esi)
6cd4a3bf:	0f 84 7a ff ff ff    	je     6cd4a33f <_fnmatch+0x3ab>
6cd4a3c5:	8a 0e                	mov    (%esi),%cl
6cd4a3c7:	84 c9                	test   %cl,%cl
6cd4a3c9:	75 bb                	jne    6cd4a386 <_fnmatch+0x3f2>
6cd4a3cb:	8a 45 e7             	mov    -0x19(%ebp),%al
6cd4a3ce:	66 90                	xchg   %ax,%ax
6cd4a3d0:	3c 2a                	cmp    $0x2a,%al
6cd4a3d2:	75 e7                	jne    6cd4a3bb <_fnmatch+0x427>
6cd4a3d4:	31 c0                	xor    %eax,%eax
6cd4a3d6:	e9 04 fc ff ff       	jmp    6cd49fdf <_fnmatch+0x4b>
6cd4a3db:	89 f3                	mov    %esi,%ebx
6cd4a3dd:	8b 55 d4             	mov    -0x2c(%ebp),%edx
6cd4a3e0:	8d 7a 01             	lea    0x1(%edx),%edi
6cd4a3e3:	80 7a 01 00          	cmpb   $0x0,0x1(%edx)
6cd4a3e7:	0f 84 5b fc ff ff    	je     6cd4a048 <_fnmatch+0xb4>
6cd4a3ed:	89 75 b0             	mov    %esi,-0x50(%ebp)
6cd4a3f0:	8b 75 10             	mov    0x10(%ebp),%esi
6cd4a3f3:	eb 09                	jmp    6cd4a3fe <_fnmatch+0x46a>
6cd4a3f5:	8d 76 00             	lea    0x0(%esi),%esi
6cd4a3f8:	43                   	inc    %ebx
6cd4a3f9:	80 3b 00             	cmpb   $0x0,(%ebx)
6cd4a3fc:	74 19                	je     6cd4a417 <_fnmatch+0x483>
6cd4a3fe:	89 74 24 08          	mov    %esi,0x8(%esp)
6cd4a402:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd4a406:	89 3c 24             	mov    %edi,(%esp)
6cd4a409:	e8 86 fb ff ff       	call   6cd49f94 <_fnmatch>
6cd4a40e:	85 c0                	test   %eax,%eax
6cd4a410:	75 e6                	jne    6cd4a3f8 <_fnmatch+0x464>
6cd4a412:	e9 31 fc ff ff       	jmp    6cd4a048 <_fnmatch+0xb4>
6cd4a417:	8b 75 b0             	mov    -0x50(%ebp),%esi
6cd4a41a:	eb 9f                	jmp    6cd4a3bb <_fnmatch+0x427>
6cd4a41c:	8b 45 d0             	mov    -0x30(%ebp),%eax
6cd4a41f:	89 45 dc             	mov    %eax,-0x24(%ebp)
6cd4a422:	8b 55 ac             	mov    -0x54(%ebp),%edx
6cd4a425:	e9 3e fe ff ff       	jmp    6cd4a268 <_fnmatch+0x2d4>
6cd4a42a:	3c 2a                	cmp    $0x2a,%al
6cd4a42c:	0f 95 c0             	setne  %al
6cd4a42f:	0f b6 c0             	movzbl %al,%eax
6cd4a432:	e9 a8 fb ff ff       	jmp    6cd49fdf <_fnmatch+0x4b>
6cd4a437:	8b 45 c4             	mov    -0x3c(%ebp),%eax
6cd4a43a:	89 45 d0             	mov    %eax,-0x30(%ebp)
6cd4a43d:	8b 55 a0             	mov    -0x60(%ebp),%edx
6cd4a440:	e9 a3 fd ff ff       	jmp    6cd4a1e8 <_fnmatch+0x254>
6cd4a445:	8b 45 a8             	mov    -0x58(%ebp),%eax
6cd4a448:	89 45 b8             	mov    %eax,-0x48(%ebp)
6cd4a44b:	8b 55 90             	mov    -0x70(%ebp),%edx
6cd4a44e:	e9 91 fc ff ff       	jmp    6cd4a0e4 <_fnmatch+0x150>
6cd4a453:	8b 45 b8             	mov    -0x48(%ebp),%eax
6cd4a456:	89 45 c4             	mov    %eax,-0x3c(%ebp)
6cd4a459:	8b 55 98             	mov    -0x68(%ebp),%edx
6cd4a45c:	e9 03 fd ff ff       	jmp    6cd4a164 <_fnmatch+0x1d0>
6cd4a461:	8b 55 0c             	mov    0xc(%ebp),%edx
6cd4a464:	89 55 a8             	mov    %edx,-0x58(%ebp)
6cd4a467:	8b 55 8c             	mov    -0x74(%ebp),%edx
6cd4a46a:	e9 fa fb ff ff       	jmp    6cd4a069 <_fnmatch+0xd5>
6cd4a46f:	90                   	nop

6cd4a470 <_getinstpath>:
6cd4a470:	55                   	push   %ebp
6cd4a471:	89 e5                	mov    %esp,%ebp
6cd4a473:	57                   	push   %edi
6cd4a474:	56                   	push   %esi
6cd4a475:	53                   	push   %ebx
6cd4a476:	83 ec 3c             	sub    $0x3c,%esp
6cd4a479:	c7 04 24 00 04 00 00 	movl   $0x400,(%esp)
6cd4a480:	e8 3b 0b 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd4a485:	89 c6                	mov    %eax,%esi
6cd4a487:	85 c0                	test   %eax,%eax
6cd4a489:	74 54                	je     6cd4a4df <_getinstpath+0x6f>
6cd4a48b:	bf 00 04 00 00       	mov    $0x400,%edi
6cd4a490:	eb 04                	jmp    6cd4a496 <_getinstpath+0x26>
6cd4a492:	66 90                	xchg   %ax,%ax
6cd4a494:	89 df                	mov    %ebx,%edi
6cd4a496:	8d 45 e4             	lea    -0x1c(%ebp),%eax
6cd4a499:	89 44 24 14          	mov    %eax,0x14(%esp)
6cd4a49d:	89 74 24 10          	mov    %esi,0x10(%esp)
6cd4a4a1:	89 7c 24 0c          	mov    %edi,0xc(%esp)
6cd4a4a5:	c7 44 24 08 b0 46 d5 	movl   $0x6cd546b0,0x8(%esp)
6cd4a4ac:	6c 
6cd4a4ad:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4a4b0:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4a4b4:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
6cd4a4bb:	e8 98 59 00 00       	call   6cd4fe58 <_SearchPathA@24>
6cd4a4c0:	83 ec 18             	sub    $0x18,%esp
6cd4a4c3:	89 c3                	mov    %eax,%ebx
6cd4a4c5:	85 c0                	test   %eax,%eax
6cd4a4c7:	74 23                	je     6cd4a4ec <_getinstpath+0x7c>
6cd4a4c9:	39 c7                	cmp    %eax,%edi
6cd4a4cb:	73 33                	jae    6cd4a500 <_getinstpath+0x90>
6cd4a4cd:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4a4d1:	89 34 24             	mov    %esi,(%esp)
6cd4a4d4:	e8 37 0b 00 00       	call   6cd4b010 <_ruby_xrealloc>
6cd4a4d9:	89 c6                	mov    %eax,%esi
6cd4a4db:	85 c0                	test   %eax,%eax
6cd4a4dd:	75 b5                	jne    6cd4a494 <_getinstpath+0x24>
6cd4a4df:	89 f0                	mov    %esi,%eax
6cd4a4e1:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4a4e4:	5b                   	pop    %ebx
6cd4a4e5:	5e                   	pop    %esi
6cd4a4e6:	5f                   	pop    %edi
6cd4a4e7:	c9                   	leave
6cd4a4e8:	c3                   	ret
6cd4a4e9:	8d 76 00             	lea    0x0(%esi),%esi
6cd4a4ec:	89 34 24             	mov    %esi,(%esp)
6cd4a4ef:	e8 c4 0a 00 00       	call   6cd4afb8 <_ruby_xfree>
6cd4a4f4:	31 f6                	xor    %esi,%esi
6cd4a4f6:	89 f0                	mov    %esi,%eax
6cd4a4f8:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4a4fb:	5b                   	pop    %ebx
6cd4a4fc:	5e                   	pop    %esi
6cd4a4fd:	5f                   	pop    %edi
6cd4a4fe:	c9                   	leave
6cd4a4ff:	c3                   	ret
6cd4a500:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd4a503:	85 c0                	test   %eax,%eax
6cd4a505:	74 d8                	je     6cd4a4df <_getinstpath+0x6f>
6cd4a507:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd4a50a:	c6 00 00             	movb   $0x0,(%eax)
6cd4a50d:	eb d0                	jmp    6cd4a4df <_getinstpath+0x6f>
6cd4a50f:	90                   	nop

6cd4a510 <__gethwinfo>:
6cd4a510:	55                   	push   %ebp
6cd4a511:	89 e5                	mov    %esp,%ebp
6cd4a513:	53                   	push   %ebx
6cd4a514:	83 ec 54             	sub    $0x54,%esp
6cd4a517:	c7 44 24 08 03 00 00 	movl   $0x3,0x8(%esp)
6cd4a51e:	00 
6cd4a51f:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4a522:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4a526:	8d 5d ec             	lea    -0x14(%ebp),%ebx
6cd4a529:	89 1c 24             	mov    %ebx,(%esp)
6cd4a52c:	e8 9b 58 00 00       	call   6cd4fdcc <_strncpy>
6cd4a531:	c6 45 ef 00          	movb   $0x0,-0x11(%ebp)
6cd4a535:	c7 44 24 1c 00 00 00 	movl   $0x0,0x1c(%esp)
6cd4a53c:	00 
6cd4a53d:	c7 44 24 18 00 00 00 	movl   $0x0,0x18(%esp)
6cd4a544:	00 
6cd4a545:	8d 45 f4             	lea    -0xc(%ebp),%eax
6cd4a548:	89 44 24 14          	mov    %eax,0x14(%esp)
6cd4a54c:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd4a550:	8d 45 f0             	lea    -0x10(%ebp),%eax
6cd4a553:	89 44 24 0c          	mov    %eax,0xc(%esp)
6cd4a557:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4a55e:	00 
6cd4a55f:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd4a566:	00 
6cd4a567:	89 1c 24             	mov    %ebx,(%esp)
6cd4a56a:	e8 f1 58 00 00       	call   6cd4fe60 <_GetVolumeInformationA@32>
6cd4a56f:	83 ec 20             	sub    $0x20,%esp
6cd4a572:	8b 45 f0             	mov    -0x10(%ebp),%eax
6cd4a575:	85 c0                	test   %eax,%eax
6cd4a577:	0f 84 1f 02 00 00    	je     6cd4a79c <__gethwinfo+0x28c>
6cd4a57d:	c1 c0 05             	rol    $0x5,%eax
6cd4a580:	a9 00 00 ff ff       	test   $0xffff0000,%eax
6cd4a585:	0f 84 05 02 00 00    	je     6cd4a790 <__gethwinfo+0x280>
6cd4a58b:	89 c2                	mov    %eax,%edx
6cd4a58d:	81 f2 cc cc 00 00    	xor    $0xcccc,%edx
6cd4a593:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a597:	c7 44 24 04 b5 46 d5 	movl   $0x6cd546b5,0x4(%esp)
6cd4a59e:	6c 
6cd4a59f:	8d 5d e3             	lea    -0x1d(%ebp),%ebx
6cd4a5a2:	89 1c 24             	mov    %ebx,(%esp)
6cd4a5a5:	e8 e2 57 00 00       	call   6cd4fd8c <_sprintf>
6cd4a5aa:	8d 45 d3             	lea    -0x2d(%ebp),%eax
6cd4a5ad:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4a5b1:	c7 44 24 04 08 00 00 	movl   $0x8,0x4(%esp)
6cd4a5b8:	00 
6cd4a5b9:	89 1c 24             	mov    %ebx,(%esp)
6cd4a5bc:	e8 df f7 ff ff       	call   6cd49da0 <_md5_encode>
6cd4a5c1:	c7 04 24 21 00 00 00 	movl   $0x21,(%esp)
6cd4a5c8:	e8 f3 09 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd4a5cd:	89 c3                	mov    %eax,%ebx
6cd4a5cf:	85 c0                	test   %eax,%eax
6cd4a5d1:	0f 84 b1 01 00 00    	je     6cd4a788 <__gethwinfo+0x278>
6cd4a5d7:	0f b6 45 d3          	movzbl -0x2d(%ebp),%eax
6cd4a5db:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4a5df:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a5e6:	6c 
6cd4a5e7:	89 1c 24             	mov    %ebx,(%esp)
6cd4a5ea:	e8 9d 57 00 00       	call   6cd4fd8c <_sprintf>
6cd4a5ef:	8d 43 02             	lea    0x2(%ebx),%eax
6cd4a5f2:	0f b6 55 d4          	movzbl -0x2c(%ebp),%edx
6cd4a5f6:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a5fa:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a601:	6c 
6cd4a602:	89 04 24             	mov    %eax,(%esp)
6cd4a605:	e8 82 57 00 00       	call   6cd4fd8c <_sprintf>
6cd4a60a:	8d 43 04             	lea    0x4(%ebx),%eax
6cd4a60d:	0f b6 55 d5          	movzbl -0x2b(%ebp),%edx
6cd4a611:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a615:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a61c:	6c 
6cd4a61d:	89 04 24             	mov    %eax,(%esp)
6cd4a620:	e8 67 57 00 00       	call   6cd4fd8c <_sprintf>
6cd4a625:	8d 43 06             	lea    0x6(%ebx),%eax
6cd4a628:	0f b6 55 d6          	movzbl -0x2a(%ebp),%edx
6cd4a62c:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a630:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a637:	6c 
6cd4a638:	89 04 24             	mov    %eax,(%esp)
6cd4a63b:	e8 4c 57 00 00       	call   6cd4fd8c <_sprintf>
6cd4a640:	8d 43 08             	lea    0x8(%ebx),%eax
6cd4a643:	0f b6 55 d7          	movzbl -0x29(%ebp),%edx
6cd4a647:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a64b:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a652:	6c 
6cd4a653:	89 04 24             	mov    %eax,(%esp)
6cd4a656:	e8 31 57 00 00       	call   6cd4fd8c <_sprintf>
6cd4a65b:	8d 43 0a             	lea    0xa(%ebx),%eax
6cd4a65e:	0f b6 55 d8          	movzbl -0x28(%ebp),%edx
6cd4a662:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a666:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a66d:	6c 
6cd4a66e:	89 04 24             	mov    %eax,(%esp)
6cd4a671:	e8 16 57 00 00       	call   6cd4fd8c <_sprintf>
6cd4a676:	8d 43 0c             	lea    0xc(%ebx),%eax
6cd4a679:	0f b6 55 d9          	movzbl -0x27(%ebp),%edx
6cd4a67d:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a681:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a688:	6c 
6cd4a689:	89 04 24             	mov    %eax,(%esp)
6cd4a68c:	e8 fb 56 00 00       	call   6cd4fd8c <_sprintf>
6cd4a691:	8d 43 0e             	lea    0xe(%ebx),%eax
6cd4a694:	0f b6 55 da          	movzbl -0x26(%ebp),%edx
6cd4a698:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a69c:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a6a3:	6c 
6cd4a6a4:	89 04 24             	mov    %eax,(%esp)
6cd4a6a7:	e8 e0 56 00 00       	call   6cd4fd8c <_sprintf>
6cd4a6ac:	8d 43 10             	lea    0x10(%ebx),%eax
6cd4a6af:	0f b6 55 db          	movzbl -0x25(%ebp),%edx
6cd4a6b3:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a6b7:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a6be:	6c 
6cd4a6bf:	89 04 24             	mov    %eax,(%esp)
6cd4a6c2:	e8 c5 56 00 00       	call   6cd4fd8c <_sprintf>
6cd4a6c7:	8d 43 12             	lea    0x12(%ebx),%eax
6cd4a6ca:	0f b6 55 dc          	movzbl -0x24(%ebp),%edx
6cd4a6ce:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a6d2:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a6d9:	6c 
6cd4a6da:	89 04 24             	mov    %eax,(%esp)
6cd4a6dd:	e8 aa 56 00 00       	call   6cd4fd8c <_sprintf>
6cd4a6e2:	8d 43 14             	lea    0x14(%ebx),%eax
6cd4a6e5:	0f b6 55 dd          	movzbl -0x23(%ebp),%edx
6cd4a6e9:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a6ed:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a6f4:	6c 
6cd4a6f5:	89 04 24             	mov    %eax,(%esp)
6cd4a6f8:	e8 8f 56 00 00       	call   6cd4fd8c <_sprintf>
6cd4a6fd:	8d 43 16             	lea    0x16(%ebx),%eax
6cd4a700:	0f b6 55 de          	movzbl -0x22(%ebp),%edx
6cd4a704:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a708:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a70f:	6c 
6cd4a710:	89 04 24             	mov    %eax,(%esp)
6cd4a713:	e8 74 56 00 00       	call   6cd4fd8c <_sprintf>
6cd4a718:	8d 43 18             	lea    0x18(%ebx),%eax
6cd4a71b:	0f b6 55 df          	movzbl -0x21(%ebp),%edx
6cd4a71f:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a723:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a72a:	6c 
6cd4a72b:	89 04 24             	mov    %eax,(%esp)
6cd4a72e:	e8 59 56 00 00       	call   6cd4fd8c <_sprintf>
6cd4a733:	8d 43 1a             	lea    0x1a(%ebx),%eax
6cd4a736:	0f b6 55 e0          	movzbl -0x20(%ebp),%edx
6cd4a73a:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a73e:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a745:	6c 
6cd4a746:	89 04 24             	mov    %eax,(%esp)
6cd4a749:	e8 3e 56 00 00       	call   6cd4fd8c <_sprintf>
6cd4a74e:	8d 43 1c             	lea    0x1c(%ebx),%eax
6cd4a751:	0f b6 55 e1          	movzbl -0x1f(%ebp),%edx
6cd4a755:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4a759:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a760:	6c 
6cd4a761:	89 04 24             	mov    %eax,(%esp)
6cd4a764:	e8 23 56 00 00       	call   6cd4fd8c <_sprintf>
6cd4a769:	0f b6 45 e2          	movzbl -0x1e(%ebp),%eax
6cd4a76d:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4a771:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a778:	6c 
6cd4a779:	8d 43 1e             	lea    0x1e(%ebx),%eax
6cd4a77c:	89 04 24             	mov    %eax,(%esp)
6cd4a77f:	e8 08 56 00 00       	call   6cd4fd8c <_sprintf>
6cd4a784:	c6 43 20 00          	movb   $0x0,0x20(%ebx)
6cd4a788:	89 d8                	mov    %ebx,%eax
6cd4a78a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
6cd4a78d:	c9                   	leave
6cd4a78e:	c3                   	ret
6cd4a78f:	90                   	nop
6cd4a790:	89 c2                	mov    %eax,%edx
6cd4a792:	c1 e2 10             	shl    $0x10,%edx
6cd4a795:	09 c2                	or     %eax,%edx
6cd4a797:	e9 f1 fd ff ff       	jmp    6cd4a58d <__gethwinfo+0x7d>
6cd4a79c:	31 db                	xor    %ebx,%ebx
6cd4a79e:	89 d8                	mov    %ebx,%eax
6cd4a7a0:	8b 5d fc             	mov    -0x4(%ebp),%ebx
6cd4a7a3:	c9                   	leave
6cd4a7a4:	c3                   	ret
6cd4a7a5:	8d 76 00             	lea    0x0(%esi),%esi

6cd4a7a8 <_bin2hex>:
6cd4a7a8:	55                   	push   %ebp
6cd4a7a9:	89 e5                	mov    %esp,%ebp
6cd4a7ab:	57                   	push   %edi
6cd4a7ac:	56                   	push   %esi
6cd4a7ad:	53                   	push   %ebx
6cd4a7ae:	83 ec 2c             	sub    $0x2c,%esp
6cd4a7b1:	8b 7d 0c             	mov    0xc(%ebp),%edi
6cd4a7b4:	8d 04 3f             	lea    (%edi,%edi,1),%eax
6cd4a7b7:	89 45 dc             	mov    %eax,-0x24(%ebp)
6cd4a7ba:	40                   	inc    %eax
6cd4a7bb:	89 04 24             	mov    %eax,(%esp)
6cd4a7be:	e8 fd 07 00 00       	call   6cd4afc0 <_ruby_xmalloc>
6cd4a7c3:	89 45 e0             	mov    %eax,-0x20(%ebp)
6cd4a7c6:	85 c0                	test   %eax,%eax
6cd4a7c8:	74 41                	je     6cd4a80b <_bin2hex+0x63>
6cd4a7ca:	85 ff                	test   %edi,%edi
6cd4a7cc:	74 45                	je     6cd4a813 <_bin2hex+0x6b>
6cd4a7ce:	89 c6                	mov    %eax,%esi
6cd4a7d0:	31 c0                	xor    %eax,%eax
6cd4a7d2:	31 db                	xor    %ebx,%ebx
6cd4a7d4:	89 7d e4             	mov    %edi,-0x1c(%ebp)
6cd4a7d7:	8b 7d 08             	mov    0x8(%ebp),%edi
6cd4a7da:	66 90                	xchg   %ax,%ax
6cd4a7dc:	0f b6 04 07          	movzbl (%edi,%eax,1),%eax
6cd4a7e0:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4a7e4:	c7 44 24 04 ba 46 d5 	movl   $0x6cd546ba,0x4(%esp)
6cd4a7eb:	6c 
6cd4a7ec:	89 34 24             	mov    %esi,(%esp)
6cd4a7ef:	e8 98 55 00 00       	call   6cd4fd8c <_sprintf>
6cd4a7f4:	83 c6 02             	add    $0x2,%esi
6cd4a7f7:	43                   	inc    %ebx
6cd4a7f8:	89 d8                	mov    %ebx,%eax
6cd4a7fa:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
6cd4a7fd:	77 dd                	ja     6cd4a7dc <_bin2hex+0x34>
6cd4a7ff:	8b 45 e0             	mov    -0x20(%ebp),%eax
6cd4a802:	03 45 dc             	add    -0x24(%ebp),%eax
6cd4a805:	c6 00 00             	movb   $0x0,(%eax)
6cd4a808:	8b 45 e0             	mov    -0x20(%ebp),%eax
6cd4a80b:	83 c4 2c             	add    $0x2c,%esp
6cd4a80e:	5b                   	pop    %ebx
6cd4a80f:	5e                   	pop    %esi
6cd4a810:	5f                   	pop    %edi
6cd4a811:	c9                   	leave
6cd4a812:	c3                   	ret
6cd4a813:	8b 45 e0             	mov    -0x20(%ebp),%eax
6cd4a816:	eb ed                	jmp    6cd4a805 <_bin2hex+0x5d>

6cd4a818 <_version_compare>:
6cd4a818:	55                   	push   %ebp
6cd4a819:	89 e5                	mov    %esp,%ebp
6cd4a81b:	57                   	push   %edi
6cd4a81c:	56                   	push   %esi
6cd4a81d:	53                   	push   %ebx
6cd4a81e:	83 ec 2c             	sub    $0x2c,%esp
6cd4a821:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4a824:	8b 75 0c             	mov    0xc(%ebp),%esi
6cd4a827:	8d 7d e0             	lea    -0x20(%ebp),%edi
6cd4a82a:	c7 44 24 08 0a 00 00 	movl   $0xa,0x8(%esp)
6cd4a831:	00 
6cd4a832:	8d 55 e4             	lea    -0x1c(%ebp),%edx
6cd4a835:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4a839:	89 04 24             	mov    %eax,(%esp)
6cd4a83c:	e8 9b 55 00 00       	call   6cd4fddc <_strtoul>
6cd4a841:	89 c3                	mov    %eax,%ebx
6cd4a843:	c7 44 24 08 0a 00 00 	movl   $0xa,0x8(%esp)
6cd4a84a:	00 
6cd4a84b:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd4a84f:	89 34 24             	mov    %esi,(%esp)
6cd4a852:	e8 85 55 00 00       	call   6cd4fddc <_strtoul>
6cd4a857:	39 c3                	cmp    %eax,%ebx
6cd4a859:	72 1d                	jb     6cd4a878 <_version_compare+0x60>
6cd4a85b:	77 2b                	ja     6cd4a888 <_version_compare+0x70>
6cd4a85d:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd4a860:	8b 75 e0             	mov    -0x20(%ebp),%esi
6cd4a863:	80 38 00             	cmpb   $0x0,(%eax)
6cd4a866:	75 28                	jne    6cd4a890 <_version_compare+0x78>
6cd4a868:	80 3e 01             	cmpb   $0x1,(%esi)
6cd4a86b:	19 c0                	sbb    %eax,%eax
6cd4a86d:	f7 d0                	not    %eax
6cd4a86f:	83 c4 2c             	add    $0x2c,%esp
6cd4a872:	5b                   	pop    %ebx
6cd4a873:	5e                   	pop    %esi
6cd4a874:	5f                   	pop    %edi
6cd4a875:	c9                   	leave
6cd4a876:	c3                   	ret
6cd4a877:	90                   	nop
6cd4a878:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
6cd4a87d:	83 c4 2c             	add    $0x2c,%esp
6cd4a880:	5b                   	pop    %ebx
6cd4a881:	5e                   	pop    %esi
6cd4a882:	5f                   	pop    %edi
6cd4a883:	c9                   	leave
6cd4a884:	c3                   	ret
6cd4a885:	8d 76 00             	lea    0x0(%esi),%esi
6cd4a888:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4a88d:	eb e0                	jmp    6cd4a86f <_version_compare+0x57>
6cd4a88f:	90                   	nop
6cd4a890:	80 3e 00             	cmpb   $0x0,(%esi)
6cd4a893:	74 f3                	je     6cd4a888 <_version_compare+0x70>
6cd4a895:	40                   	inc    %eax
6cd4a896:	46                   	inc    %esi
6cd4a897:	eb 91                	jmp    6cd4a82a <_version_compare+0x12>
6cd4a899:	90                   	nop
6cd4a89a:	90                   	nop
6cd4a89b:	90                   	nop
6cd4a89c:	55                   	push   %ebp
6cd4a89d:	89 e5                	mov    %esp,%ebp
6cd4a89f:	57                   	push   %edi
6cd4a8a0:	56                   	push   %esi
6cd4a8a1:	53                   	push   %ebx
6cd4a8a2:	81 ec 4c 01 00 00    	sub    $0x14c,%esp
6cd4a8a8:	89 c3                	mov    %eax,%ebx
6cd4a8aa:	89 d6                	mov    %edx,%esi
6cd4a8ac:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4a8af:	89 9d dc fe ff ff    	mov    %ebx,-0x124(%ebp)
6cd4a8b5:	c7 85 d8 fe ff ff 01 	movl   $0x1,-0x128(%ebp)
6cd4a8bc:	00 00 00 
6cd4a8bf:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
6cd4a8c6:	8d 04 80             	lea    (%eax,%eax,4),%eax
6cd4a8c9:	8d 04 80             	lea    (%eax,%eax,4),%eax
6cd4a8cc:	8d 04 80             	lea    (%eax,%eax,4),%eax
6cd4a8cf:	c1 e0 03             	shl    $0x3,%eax
6cd4a8d2:	89 45 e0             	mov    %eax,-0x20(%ebp)
6cd4a8d5:	8d 45 dc             	lea    -0x24(%ebp),%eax
6cd4a8d8:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd4a8dc:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd4a8e3:	00 
6cd4a8e4:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4a8eb:	00 
6cd4a8ec:	8d bd d8 fe ff ff    	lea    -0x128(%ebp),%edi
6cd4a8f2:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd4a8f6:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
6cd4a8fd:	89 8d d4 fe ff ff    	mov    %ecx,-0x12c(%ebp)
6cd4a903:	e8 48 06 00 00       	call   6cd4af50 <_select@20>
6cd4a908:	83 ec 14             	sub    $0x14,%esp
6cd4a90b:	83 f8 00             	cmp    $0x0,%eax
6cd4a90e:	7d 10                	jge    6cd4a920 <_version_compare+0x108>
6cd4a910:	bf f6 ff ff ff       	mov    $0xfffffff6,%edi
6cd4a915:	89 f8                	mov    %edi,%eax
6cd4a917:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4a91a:	5b                   	pop    %ebx
6cd4a91b:	5e                   	pop    %esi
6cd4a91c:	5f                   	pop    %edi
6cd4a91d:	c9                   	leave
6cd4a91e:	c3                   	ret
6cd4a91f:	90                   	nop
6cd4a920:	75 07                	jne    6cd4a929 <_version_compare+0x111>
6cd4a922:	bf f5 ff ff ff       	mov    $0xfffffff5,%edi
6cd4a927:	eb ec                	jmp    6cd4a915 <_version_compare+0xfd>
6cd4a929:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd4a92d:	89 1c 24             	mov    %ebx,(%esp)
6cd4a930:	e8 23 06 00 00       	call   6cd4af58 <___WSAFDIsSet@8>
6cd4a935:	52                   	push   %edx
6cd4a936:	52                   	push   %edx
6cd4a937:	bf f5 ff ff ff       	mov    $0xfffffff5,%edi
6cd4a93c:	85 c0                	test   %eax,%eax
6cd4a93e:	74 d5                	je     6cd4a915 <_version_compare+0xfd>
6cd4a940:	c7 45 e4 01 00 00 00 	movl   $0x1,-0x1c(%ebp)
6cd4a947:	8d 45 e4             	lea    -0x1c(%ebp),%eax
6cd4a94a:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4a94e:	c7 44 24 04 7e 66 04 	movl   $0x8004667e,0x4(%esp)
6cd4a955:	80 
6cd4a956:	89 1c 24             	mov    %ebx,(%esp)
6cd4a959:	e8 02 06 00 00       	call   6cd4af60 <_ioctlsocket@12>
6cd4a95e:	83 ec 0c             	sub    $0xc,%esp
6cd4a961:	66 bf f4 ff          	mov    $0xfff4,%di
6cd4a965:	40                   	inc    %eax
6cd4a966:	8b 8d d4 fe ff ff    	mov    -0x12c(%ebp),%ecx
6cd4a96c:	74 a7                	je     6cd4a915 <_version_compare+0xfd>
6cd4a96e:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd4a975:	00 
6cd4a976:	89 4c 24 08          	mov    %ecx,0x8(%esp)
6cd4a97a:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4a97e:	89 1c 24             	mov    %ebx,(%esp)
6cd4a981:	e8 b2 05 00 00       	call   6cd4af38 <_recv@16>
6cd4a986:	83 ec 10             	sub    $0x10,%esp
6cd4a989:	89 c7                	mov    %eax,%edi
6cd4a98b:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
6cd4a992:	8d 45 e4             	lea    -0x1c(%ebp),%eax
6cd4a995:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4a999:	c7 44 24 04 7e 66 04 	movl   $0x8004667e,0x4(%esp)
6cd4a9a0:	80 
6cd4a9a1:	89 1c 24             	mov    %ebx,(%esp)
6cd4a9a4:	e8 b7 05 00 00       	call   6cd4af60 <_ioctlsocket@12>
6cd4a9a9:	83 ec 0c             	sub    $0xc,%esp
6cd4a9ac:	40                   	inc    %eax
6cd4a9ad:	0f 85 62 ff ff ff    	jne    6cd4a915 <_version_compare+0xfd>
6cd4a9b3:	bf f3 ff ff ff       	mov    $0xfffffff3,%edi
6cd4a9b8:	e9 58 ff ff ff       	jmp    6cd4a915 <_version_compare+0xfd>
6cd4a9bd:	8d 76 00             	lea    0x0(%esi),%esi

6cd4a9c0 <_socksend>:
6cd4a9c0:	55                   	push   %ebp
6cd4a9c1:	89 e5                	mov    %esp,%ebp
6cd4a9c3:	83 ec 18             	sub    $0x18,%esp
6cd4a9c6:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd4a9cd:	00 
6cd4a9ce:	8b 45 10             	mov    0x10(%ebp),%eax
6cd4a9d1:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4a9d5:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd4a9d8:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4a9dc:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4a9df:	89 04 24             	mov    %eax,(%esp)
6cd4a9e2:	e8 61 05 00 00       	call   6cd4af48 <_send@16>
6cd4a9e7:	83 ec 10             	sub    $0x10,%esp
6cd4a9ea:	c9                   	leave
6cd4a9eb:	c3                   	ret

6cd4a9ec <_sockrecv>:
6cd4a9ec:	55                   	push   %ebp
6cd4a9ed:	89 e5                	mov    %esp,%ebp
6cd4a9ef:	57                   	push   %edi
6cd4a9f0:	56                   	push   %esi
6cd4a9f1:	53                   	push   %ebx
6cd4a9f2:	81 ec 3c 01 00 00    	sub    $0x13c,%esp
6cd4a9f8:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd4a9fb:	8b 45 18             	mov    0x18(%ebp),%eax
6cd4a9fe:	89 9d dc fe ff ff    	mov    %ebx,-0x124(%ebp)
6cd4aa04:	c7 85 d8 fe ff ff 01 	movl   $0x1,-0x128(%ebp)
6cd4aa0b:	00 00 00 
6cd4aa0e:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%ebp)
6cd4aa15:	8d 04 80             	lea    (%eax,%eax,4),%eax
6cd4aa18:	8d 04 80             	lea    (%eax,%eax,4),%eax
6cd4aa1b:	8d 04 80             	lea    (%eax,%eax,4),%eax
6cd4aa1e:	c1 e0 03             	shl    $0x3,%eax
6cd4aa21:	89 45 e0             	mov    %eax,-0x20(%ebp)
6cd4aa24:	8d 45 dc             	lea    -0x24(%ebp),%eax
6cd4aa27:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd4aa2b:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd4aa32:	00 
6cd4aa33:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4aa3a:	00 
6cd4aa3b:	8d b5 d8 fe ff ff    	lea    -0x128(%ebp),%esi
6cd4aa41:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4aa45:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
6cd4aa4c:	e8 ff 04 00 00       	call   6cd4af50 <_select@20>
6cd4aa51:	83 ec 14             	sub    $0x14,%esp
6cd4aa54:	83 f8 00             	cmp    $0x0,%eax
6cd4aa57:	7d 0f                	jge    6cd4aa68 <_sockrecv+0x7c>
6cd4aa59:	be f6 ff ff ff       	mov    $0xfffffff6,%esi
6cd4aa5e:	89 f0                	mov    %esi,%eax
6cd4aa60:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4aa63:	5b                   	pop    %ebx
6cd4aa64:	5e                   	pop    %esi
6cd4aa65:	5f                   	pop    %edi
6cd4aa66:	c9                   	leave
6cd4aa67:	c3                   	ret
6cd4aa68:	75 07                	jne    6cd4aa71 <_sockrecv+0x85>
6cd4aa6a:	be f5 ff ff ff       	mov    $0xfffffff5,%esi
6cd4aa6f:	eb ed                	jmp    6cd4aa5e <_sockrecv+0x72>
6cd4aa71:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4aa75:	89 1c 24             	mov    %ebx,(%esp)
6cd4aa78:	e8 db 04 00 00       	call   6cd4af58 <___WSAFDIsSet@8>
6cd4aa7d:	51                   	push   %ecx
6cd4aa7e:	51                   	push   %ecx
6cd4aa7f:	be f5 ff ff ff       	mov    $0xfffffff5,%esi
6cd4aa84:	85 c0                	test   %eax,%eax
6cd4aa86:	74 d6                	je     6cd4aa5e <_sockrecv+0x72>
6cd4aa88:	c7 45 e4 01 00 00 00 	movl   $0x1,-0x1c(%ebp)
6cd4aa8f:	8d 7d e4             	lea    -0x1c(%ebp),%edi
6cd4aa92:	89 7c 24 08          	mov    %edi,0x8(%esp)
6cd4aa96:	c7 44 24 04 7e 66 04 	movl   $0x8004667e,0x4(%esp)
6cd4aa9d:	80 
6cd4aa9e:	89 1c 24             	mov    %ebx,(%esp)
6cd4aaa1:	e8 ba 04 00 00       	call   6cd4af60 <_ioctlsocket@12>
6cd4aaa6:	83 ec 0c             	sub    $0xc,%esp
6cd4aaa9:	66 be f4 ff          	mov    $0xfff4,%si
6cd4aaad:	40                   	inc    %eax
6cd4aaae:	74 ae                	je     6cd4aa5e <_sockrecv+0x72>
6cd4aab0:	8b 45 14             	mov    0x14(%ebp),%eax
6cd4aab3:	89 44 24 0c          	mov    %eax,0xc(%esp)
6cd4aab7:	8b 45 10             	mov    0x10(%ebp),%eax
6cd4aaba:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4aabe:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd4aac1:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4aac5:	89 1c 24             	mov    %ebx,(%esp)
6cd4aac8:	e8 6b 04 00 00       	call   6cd4af38 <_recv@16>
6cd4aacd:	83 ec 10             	sub    $0x10,%esp
6cd4aad0:	89 c6                	mov    %eax,%esi
6cd4aad2:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
6cd4aad9:	89 7c 24 08          	mov    %edi,0x8(%esp)
6cd4aadd:	c7 44 24 04 7e 66 04 	movl   $0x8004667e,0x4(%esp)
6cd4aae4:	80 
6cd4aae5:	89 1c 24             	mov    %ebx,(%esp)
6cd4aae8:	e8 73 04 00 00       	call   6cd4af60 <_ioctlsocket@12>
6cd4aaed:	83 ec 0c             	sub    $0xc,%esp
6cd4aaf0:	40                   	inc    %eax
6cd4aaf1:	0f 85 67 ff ff ff    	jne    6cd4aa5e <_sockrecv+0x72>
6cd4aaf7:	be f3 ff ff ff       	mov    $0xfffffff3,%esi
6cd4aafc:	e9 5d ff ff ff       	jmp    6cd4aa5e <_sockrecv+0x72>
6cd4ab01:	8d 76 00             	lea    0x0(%esi),%esi

6cd4ab04 <_sockclose>:
6cd4ab04:	55                   	push   %ebp
6cd4ab05:	89 e5                	mov    %esp,%ebp
6cd4ab07:	83 ec 18             	sub    $0x18,%esp
6cd4ab0a:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4ab0d:	89 04 24             	mov    %eax,(%esp)
6cd4ab10:	e8 2b 04 00 00       	call   6cd4af40 <_closesocket@4>
6cd4ab15:	50                   	push   %eax
6cd4ab16:	c9                   	leave
6cd4ab17:	e9 4c 04 00 00       	jmp    6cd4af68 <_WSACleanup@0>

6cd4ab1c <_tcpopen>:
6cd4ab1c:	55                   	push   %ebp
6cd4ab1d:	89 e5                	mov    %esp,%ebp
6cd4ab1f:	53                   	push   %ebx
6cd4ab20:	81 ec b4 01 00 00    	sub    $0x1b4,%esp
6cd4ab26:	8d 85 58 fe ff ff    	lea    -0x1a8(%ebp),%eax
6cd4ab2c:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4ab30:	c7 04 24 02 02 00 00 	movl   $0x202,(%esp)
6cd4ab37:	e8 dc 03 00 00       	call   6cd4af18 <_WSAStartup@8>
6cd4ab3c:	83 ec 08             	sub    $0x8,%esp
6cd4ab3f:	85 c0                	test   %eax,%eax
6cd4ab41:	74 0d                	je     6cd4ab50 <_tcpopen+0x34>
6cd4ab43:	bb ff ff ff ff       	mov    $0xffffffff,%ebx
6cd4ab48:	89 d8                	mov    %ebx,%eax
6cd4ab4a:	8b 5d fc             	mov    -0x4(%ebp),%ebx
6cd4ab4d:	c9                   	leave
6cd4ab4e:	c3                   	ret
6cd4ab4f:	90                   	nop
6cd4ab50:	c7 44 24 08 06 00 00 	movl   $0x6,0x8(%esp)
6cd4ab57:	00 
6cd4ab58:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd4ab5f:	00 
6cd4ab60:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
6cd4ab67:	e8 bc 03 00 00       	call   6cd4af28 <_socket@12>
6cd4ab6c:	83 ec 0c             	sub    $0xc,%esp
6cd4ab6f:	89 c3                	mov    %eax,%ebx
6cd4ab71:	83 f8 ff             	cmp    $0xffffffff,%eax
6cd4ab74:	75 07                	jne    6cd4ab7d <_tcpopen+0x61>
6cd4ab76:	bb fe ff ff ff       	mov    $0xfffffffe,%ebx
6cd4ab7b:	eb cb                	jmp    6cd4ab48 <_tcpopen+0x2c>
6cd4ab7d:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4ab80:	89 04 24             	mov    %eax,(%esp)
6cd4ab83:	e8 98 03 00 00       	call   6cd4af20 <_gethostbyname@4>
6cd4ab88:	51                   	push   %ecx
6cd4ab89:	85 c0                	test   %eax,%eax
6cd4ab8b:	75 07                	jne    6cd4ab94 <_tcpopen+0x78>
6cd4ab8d:	bb fd ff ff ff       	mov    $0xfffffffd,%ebx
6cd4ab92:	eb b4                	jmp    6cd4ab48 <_tcpopen+0x2c>
6cd4ab94:	8b 40 0c             	mov    0xc(%eax),%eax
6cd4ab97:	8b 00                	mov    (%eax),%eax
6cd4ab99:	8b 00                	mov    (%eax),%eax
6cd4ab9b:	89 04 24             	mov    %eax,(%esp)
6cd4ab9e:	e8 cd 03 00 00       	call   6cd4af70 <_inet_ntoa@4>
6cd4aba3:	52                   	push   %edx
6cd4aba4:	89 04 24             	mov    %eax,(%esp)
6cd4aba7:	e8 cc 03 00 00       	call   6cd4af78 <_inet_addr@4>
6cd4abac:	51                   	push   %ecx
6cd4abad:	83 f8 ff             	cmp    $0xffffffff,%eax
6cd4abb0:	75 07                	jne    6cd4abb9 <_tcpopen+0x9d>
6cd4abb2:	bb fc ff ff ff       	mov    $0xfffffffc,%ebx
6cd4abb7:	eb 8f                	jmp    6cd4ab48 <_tcpopen+0x2c>
6cd4abb9:	89 45 ec             	mov    %eax,-0x14(%ebp)
6cd4abbc:	66 c7 45 e8 02 00    	movw   $0x2,-0x18(%ebp)
6cd4abc2:	0f b7 45 0c          	movzwl 0xc(%ebp),%eax
6cd4abc6:	89 04 24             	mov    %eax,(%esp)
6cd4abc9:	e8 b2 03 00 00       	call   6cd4af80 <_htons@4>
6cd4abce:	52                   	push   %edx
6cd4abcf:	66 89 45 ea          	mov    %ax,-0x16(%ebp)
6cd4abd3:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
6cd4abda:	00 
6cd4abdb:	8d 45 e8             	lea    -0x18(%ebp),%eax
6cd4abde:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4abe2:	89 1c 24             	mov    %ebx,(%esp)
6cd4abe5:	e8 46 03 00 00       	call   6cd4af30 <_connect@12>
6cd4abea:	83 ec 0c             	sub    $0xc,%esp
6cd4abed:	40                   	inc    %eax
6cd4abee:	0f 85 54 ff ff ff    	jne    6cd4ab48 <_tcpopen+0x2c>
6cd4abf4:	bb fb ff ff ff       	mov    $0xfffffffb,%ebx
6cd4abf9:	e9 4a ff ff ff       	jmp    6cd4ab48 <_tcpopen+0x2c>
6cd4abfe:	66 90                	xchg   %ax,%ax

6cd4ac00 <_tcpsend>:
6cd4ac00:	55                   	push   %ebp
6cd4ac01:	89 e5                	mov    %esp,%ebp
6cd4ac03:	57                   	push   %edi
6cd4ac04:	56                   	push   %esi
6cd4ac05:	53                   	push   %ebx
6cd4ac06:	83 ec 1c             	sub    $0x1c,%esp
6cd4ac09:	8b 75 18             	mov    0x18(%ebp),%esi
6cd4ac0c:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd4ac0f:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4ac13:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4ac16:	89 04 24             	mov    %eax,(%esp)
6cd4ac19:	e8 fe fe ff ff       	call   6cd4ab1c <_tcpopen>
6cd4ac1e:	89 c3                	mov    %eax,%ebx
6cd4ac20:	85 c0                	test   %eax,%eax
6cd4ac22:	78 4d                	js     6cd4ac71 <_tcpsend+0x71>
6cd4ac24:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd4ac2b:	00 
6cd4ac2c:	8b 45 14             	mov    0x14(%ebp),%eax
6cd4ac2f:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4ac33:	8b 45 10             	mov    0x10(%ebp),%eax
6cd4ac36:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4ac3a:	89 1c 24             	mov    %ebx,(%esp)
6cd4ac3d:	e8 06 03 00 00       	call   6cd4af48 <_send@16>
6cd4ac42:	83 ec 10             	sub    $0x10,%esp
6cd4ac45:	89 c7                	mov    %eax,%edi
6cd4ac47:	85 f6                	test   %esi,%esi
6cd4ac49:	74 16                	je     6cd4ac61 <_tcpsend+0x61>
6cd4ac4b:	a1 e0 10 d5 6c       	mov    0x6cd510e0,%eax
6cd4ac50:	89 04 24             	mov    %eax,(%esp)
6cd4ac53:	8b 4d 1c             	mov    0x1c(%ebp),%ecx
6cd4ac56:	89 f2                	mov    %esi,%edx
6cd4ac58:	89 d8                	mov    %ebx,%eax
6cd4ac5a:	e8 3d fc ff ff       	call   6cd4a89c <_version_compare+0x84>
6cd4ac5f:	89 c7                	mov    %eax,%edi
6cd4ac61:	89 1c 24             	mov    %ebx,(%esp)
6cd4ac64:	e8 d7 02 00 00       	call   6cd4af40 <_closesocket@4>
6cd4ac69:	53                   	push   %ebx
6cd4ac6a:	e8 f9 02 00 00       	call   6cd4af68 <_WSACleanup@0>
6cd4ac6f:	89 fb                	mov    %edi,%ebx
6cd4ac71:	89 d8                	mov    %ebx,%eax
6cd4ac73:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4ac76:	5b                   	pop    %ebx
6cd4ac77:	5e                   	pop    %esi
6cd4ac78:	5f                   	pop    %edi
6cd4ac79:	c9                   	leave
6cd4ac7a:	c3                   	ret
6cd4ac7b:	90                   	nop

6cd4ac7c <_httpresponse>:
6cd4ac7c:	55                   	push   %ebp
6cd4ac7d:	89 e5                	mov    %esp,%ebp
6cd4ac7f:	57                   	push   %edi
6cd4ac80:	56                   	push   %esi
6cd4ac81:	53                   	push   %ebx
6cd4ac82:	83 ec 1c             	sub    $0x1c,%esp
6cd4ac85:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd4ac88:	8b 75 0c             	mov    0xc(%ebp),%esi
6cd4ac8b:	8b 7d 14             	mov    0x14(%ebp),%edi
6cd4ac8e:	85 db                	test   %ebx,%ebx
6cd4ac90:	74 67                	je     6cd4acf9 <_httpresponse+0x7d>
6cd4ac92:	85 f6                	test   %esi,%esi
6cd4ac94:	7e 63                	jle    6cd4acf9 <_httpresponse+0x7d>
6cd4ac96:	c6 04 33 00          	movb   $0x0,(%ebx,%esi,1)
6cd4ac9a:	c7 44 24 04 c0 46 d5 	movl   $0x6cd546c0,0x4(%esp)
6cd4aca1:	6c 
6cd4aca2:	89 1c 24             	mov    %ebx,(%esp)
6cd4aca5:	e8 0a 51 00 00       	call   6cd4fdb4 <_strstr>
6cd4acaa:	89 07                	mov    %eax,(%edi)
6cd4acac:	85 c0                	test   %eax,%eax
6cd4acae:	74 14                	je     6cd4acc4 <_httpresponse+0x48>
6cd4acb0:	c6 00 00             	movb   $0x0,(%eax)
6cd4acb3:	8b 07                	mov    (%edi),%eax
6cd4acb5:	83 c0 04             	add    $0x4,%eax
6cd4acb8:	89 07                	mov    %eax,(%edi)
6cd4acba:	8d 34 33             	lea    (%ebx,%esi,1),%esi
6cd4acbd:	29 c6                	sub    %eax,%esi
6cd4acbf:	8b 45 18             	mov    0x18(%ebp),%eax
6cd4acc2:	89 30                	mov    %esi,(%eax)
6cd4acc4:	c7 44 24 04 c5 46 d5 	movl   $0x6cd546c5,0x4(%esp)
6cd4accb:	6c 
6cd4accc:	89 1c 24             	mov    %ebx,(%esp)
6cd4accf:	e8 10 51 00 00       	call   6cd4fde4 <_strtok>
6cd4acd4:	c7 44 24 04 c5 46 d5 	movl   $0x6cd546c5,0x4(%esp)
6cd4acdb:	6c 
6cd4acdc:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
6cd4ace3:	e8 fc 50 00 00       	call   6cd4fde4 <_strtok>
6cd4ace8:	85 c0                	test   %eax,%eax
6cd4acea:	74 0d                	je     6cd4acf9 <_httpresponse+0x7d>
6cd4acec:	89 04 24             	mov    %eax,(%esp)
6cd4acef:	e8 f8 50 00 00       	call   6cd4fdec <_atoi>
6cd4acf4:	8b 55 10             	mov    0x10(%ebp),%edx
6cd4acf7:	89 02                	mov    %eax,(%edx)
6cd4acf9:	83 c4 1c             	add    $0x1c,%esp
6cd4acfc:	5b                   	pop    %ebx
6cd4acfd:	5e                   	pop    %esi
6cd4acfe:	5f                   	pop    %edi
6cd4acff:	c9                   	leave
6cd4ad00:	c3                   	ret
6cd4ad01:	8d 76 00             	lea    0x0(%esi),%esi

6cd4ad04 <_httpget>:
6cd4ad04:	55                   	push   %ebp
6cd4ad05:	89 e5                	mov    %esp,%ebp
6cd4ad07:	57                   	push   %edi
6cd4ad08:	56                   	push   %esi
6cd4ad09:	53                   	push   %ebx
6cd4ad0a:	81 ec fc 05 00 00    	sub    $0x5fc,%esp
6cd4ad10:	8d 7d ba             	lea    -0x46(%ebp),%edi
6cd4ad13:	be c7 46 d5 6c       	mov    $0x6cd546c7,%esi
6cd4ad18:	b9 1e 00 00 00       	mov    $0x1e,%ecx
6cd4ad1d:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd4ad1f:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4ad22:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd4ad26:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd4ad29:	89 44 24 0c          	mov    %eax,0xc(%esp)
6cd4ad2d:	8d 45 ba             	lea    -0x46(%ebp),%eax
6cd4ad30:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4ad34:	c7 44 24 04 00 04 00 	movl   $0x400,0x4(%esp)
6cd4ad3b:	00 
6cd4ad3c:	8d 9d 28 fa ff ff    	lea    -0x5d8(%ebp),%ebx
6cd4ad42:	89 1c 24             	mov    %ebx,(%esp)
6cd4ad45:	e8 aa 50 00 00       	call   6cd4fdf4 <__snprintf>
6cd4ad4a:	31 c0                	xor    %eax,%eax
6cd4ad4c:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd4ad51:	89 df                	mov    %ebx,%edi
6cd4ad53:	f2 ae                	repnz scas %es:(%edi),%al
6cd4ad55:	f7 d1                	not    %ecx
6cd4ad57:	49                   	dec    %ecx
6cd4ad58:	89 8d 24 fa ff ff    	mov    %ecx,-0x5dc(%ebp)
6cd4ad5e:	8d 85 28 fe ff ff    	lea    -0x1d8(%ebp),%eax
6cd4ad64:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4ad68:	c7 04 24 02 02 00 00 	movl   $0x202,(%esp)
6cd4ad6f:	e8 a4 01 00 00       	call   6cd4af18 <_WSAStartup@8>
6cd4ad74:	83 ec 08             	sub    $0x8,%esp
6cd4ad77:	85 c0                	test   %eax,%eax
6cd4ad79:	74 11                	je     6cd4ad8c <_httpget+0x88>
6cd4ad7b:	bf ff ff ff ff       	mov    $0xffffffff,%edi
6cd4ad80:	89 f8                	mov    %edi,%eax
6cd4ad82:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4ad85:	5b                   	pop    %ebx
6cd4ad86:	5e                   	pop    %esi
6cd4ad87:	5f                   	pop    %edi
6cd4ad88:	c9                   	leave
6cd4ad89:	c3                   	ret
6cd4ad8a:	66 90                	xchg   %ax,%ax
6cd4ad8c:	c7 44 24 08 06 00 00 	movl   $0x6,0x8(%esp)
6cd4ad93:	00 
6cd4ad94:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd4ad9b:	00 
6cd4ad9c:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
6cd4ada3:	e8 80 01 00 00       	call   6cd4af28 <_socket@12>
6cd4ada8:	83 ec 0c             	sub    $0xc,%esp
6cd4adab:	89 c6                	mov    %eax,%esi
6cd4adad:	83 f8 ff             	cmp    $0xffffffff,%eax
6cd4adb0:	75 07                	jne    6cd4adb9 <_httpget+0xb5>
6cd4adb2:	bf fe ff ff ff       	mov    $0xfffffffe,%edi
6cd4adb7:	eb c7                	jmp    6cd4ad80 <_httpget+0x7c>
6cd4adb9:	8b 55 08             	mov    0x8(%ebp),%edx
6cd4adbc:	89 14 24             	mov    %edx,(%esp)
6cd4adbf:	e8 5c 01 00 00       	call   6cd4af20 <_gethostbyname@4>
6cd4adc4:	57                   	push   %edi
6cd4adc5:	bf fd ff ff ff       	mov    $0xfffffffd,%edi
6cd4adca:	85 c0                	test   %eax,%eax
6cd4adcc:	74 b2                	je     6cd4ad80 <_httpget+0x7c>
6cd4adce:	8b 40 0c             	mov    0xc(%eax),%eax
6cd4add1:	8b 00                	mov    (%eax),%eax
6cd4add3:	8b 00                	mov    (%eax),%eax
6cd4add5:	89 04 24             	mov    %eax,(%esp)
6cd4add8:	e8 93 01 00 00       	call   6cd4af70 <_inet_ntoa@4>
6cd4addd:	51                   	push   %ecx
6cd4adde:	89 04 24             	mov    %eax,(%esp)
6cd4ade1:	e8 92 01 00 00       	call   6cd4af78 <_inet_addr@4>
6cd4ade6:	52                   	push   %edx
6cd4ade7:	66 bf fc ff          	mov    $0xfffc,%di
6cd4adeb:	83 f8 ff             	cmp    $0xffffffff,%eax
6cd4adee:	74 90                	je     6cd4ad80 <_httpget+0x7c>
6cd4adf0:	89 45 dc             	mov    %eax,-0x24(%ebp)
6cd4adf3:	66 c7 45 d8 02 00    	movw   $0x2,-0x28(%ebp)
6cd4adf9:	c7 04 24 50 00 00 00 	movl   $0x50,(%esp)
6cd4ae00:	e8 7b 01 00 00       	call   6cd4af80 <_htons@4>
6cd4ae05:	51                   	push   %ecx
6cd4ae06:	66 89 45 da          	mov    %ax,-0x26(%ebp)
6cd4ae0a:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
6cd4ae11:	00 
6cd4ae12:	8d 45 d8             	lea    -0x28(%ebp),%eax
6cd4ae15:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4ae19:	89 34 24             	mov    %esi,(%esp)
6cd4ae1c:	e8 0f 01 00 00       	call   6cd4af30 <_connect@12>
6cd4ae21:	83 ec 0c             	sub    $0xc,%esp
6cd4ae24:	66 bf fb ff          	mov    $0xfffb,%di
6cd4ae28:	40                   	inc    %eax
6cd4ae29:	0f 84 51 ff ff ff    	je     6cd4ad80 <_httpget+0x7c>
6cd4ae2f:	89 f7                	mov    %esi,%edi
6cd4ae31:	85 f6                	test   %esi,%esi
6cd4ae33:	0f 88 47 ff ff ff    	js     6cd4ad80 <_httpget+0x7c>
6cd4ae39:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd4ae40:	00 
6cd4ae41:	8b 85 24 fa ff ff    	mov    -0x5dc(%ebp),%eax
6cd4ae47:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4ae4b:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd4ae4f:	89 34 24             	mov    %esi,(%esp)
6cd4ae52:	e8 f1 00 00 00       	call   6cd4af48 <_send@16>
6cd4ae57:	83 ec 10             	sub    $0x10,%esp
6cd4ae5a:	89 c7                	mov    %eax,%edi
6cd4ae5c:	8b 55 10             	mov    0x10(%ebp),%edx
6cd4ae5f:	85 d2                	test   %edx,%edx
6cd4ae61:	74 18                	je     6cd4ae7b <_httpget+0x177>
6cd4ae63:	8b 4d 14             	mov    0x14(%ebp),%ecx
6cd4ae66:	49                   	dec    %ecx
6cd4ae67:	a1 e0 10 d5 6c       	mov    0x6cd510e0,%eax
6cd4ae6c:	89 04 24             	mov    %eax,(%esp)
6cd4ae6f:	8b 55 10             	mov    0x10(%ebp),%edx
6cd4ae72:	89 f0                	mov    %esi,%eax
6cd4ae74:	e8 23 fa ff ff       	call   6cd4a89c <_version_compare+0x84>
6cd4ae79:	89 c7                	mov    %eax,%edi
6cd4ae7b:	89 34 24             	mov    %esi,(%esp)
6cd4ae7e:	e8 bd 00 00 00       	call   6cd4af40 <_closesocket@4>
6cd4ae83:	50                   	push   %eax
6cd4ae84:	e8 df 00 00 00       	call   6cd4af68 <_WSACleanup@0>
6cd4ae89:	85 ff                	test   %edi,%edi
6cd4ae8b:	0f 8e ef fe ff ff    	jle    6cd4ad80 <_httpget+0x7c>
6cd4ae91:	8b 75 10             	mov    0x10(%ebp),%esi
6cd4ae94:	85 f6                	test   %esi,%esi
6cd4ae96:	0f 84 e4 fe ff ff    	je     6cd4ad80 <_httpget+0x7c>
6cd4ae9c:	8b 55 10             	mov    0x10(%ebp),%edx
6cd4ae9f:	c6 04 3a 00          	movb   $0x0,(%edx,%edi,1)
6cd4aea3:	c7 44 24 04 c0 46 d5 	movl   $0x6cd546c0,0x4(%esp)
6cd4aeaa:	6c 
6cd4aeab:	89 14 24             	mov    %edx,(%esp)
6cd4aeae:	e8 01 4f 00 00       	call   6cd4fdb4 <_strstr>
6cd4aeb3:	8b 55 1c             	mov    0x1c(%ebp),%edx
6cd4aeb6:	89 02                	mov    %eax,(%edx)
6cd4aeb8:	85 c0                	test   %eax,%eax
6cd4aeba:	74 16                	je     6cd4aed2 <_httpget+0x1ce>
6cd4aebc:	c6 00 00             	movb   $0x0,(%eax)
6cd4aebf:	8b 02                	mov    (%edx),%eax
6cd4aec1:	83 c0 04             	add    $0x4,%eax
6cd4aec4:	89 02                	mov    %eax,(%edx)
6cd4aec6:	8b 55 10             	mov    0x10(%ebp),%edx
6cd4aec9:	29 c2                	sub    %eax,%edx
6cd4aecb:	01 fa                	add    %edi,%edx
6cd4aecd:	8b 45 20             	mov    0x20(%ebp),%eax
6cd4aed0:	89 10                	mov    %edx,(%eax)
6cd4aed2:	c7 44 24 04 c5 46 d5 	movl   $0x6cd546c5,0x4(%esp)
6cd4aed9:	6c 
6cd4aeda:	8b 45 10             	mov    0x10(%ebp),%eax
6cd4aedd:	89 04 24             	mov    %eax,(%esp)
6cd4aee0:	e8 ff 4e 00 00       	call   6cd4fde4 <_strtok>
6cd4aee5:	c7 44 24 04 c5 46 d5 	movl   $0x6cd546c5,0x4(%esp)
6cd4aeec:	6c 
6cd4aeed:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
6cd4aef4:	e8 eb 4e 00 00       	call   6cd4fde4 <_strtok>
6cd4aef9:	85 c0                	test   %eax,%eax
6cd4aefb:	0f 84 7f fe ff ff    	je     6cd4ad80 <_httpget+0x7c>
6cd4af01:	89 04 24             	mov    %eax,(%esp)
6cd4af04:	e8 e3 4e 00 00       	call   6cd4fdec <_atoi>
6cd4af09:	8b 55 18             	mov    0x18(%ebp),%edx
6cd4af0c:	89 02                	mov    %eax,(%edx)
6cd4af0e:	89 f8                	mov    %edi,%eax
6cd4af10:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4af13:	5b                   	pop    %ebx
6cd4af14:	5e                   	pop    %esi
6cd4af15:	5f                   	pop    %edi
6cd4af16:	c9                   	leave
6cd4af17:	c3                   	ret

6cd4af18 <_WSAStartup@8>:
6cd4af18:	ff 25 58 73 d5 6c    	jmp    *0x6cd57358
6cd4af1e:	90                   	nop
6cd4af1f:	90                   	nop

6cd4af20 <_gethostbyname@4>:
6cd4af20:	ff 25 68 73 d5 6c    	jmp    *0x6cd57368
6cd4af26:	90                   	nop
6cd4af27:	90                   	nop

6cd4af28 <_socket@12>:
6cd4af28:	ff 25 88 73 d5 6c    	jmp    *0x6cd57388
6cd4af2e:	90                   	nop
6cd4af2f:	90                   	nop

6cd4af30 <_connect@12>:
6cd4af30:	ff 25 64 73 d5 6c    	jmp    *0x6cd57364
6cd4af36:	90                   	nop
6cd4af37:	90                   	nop

6cd4af38 <_recv@16>:
6cd4af38:	ff 25 7c 73 d5 6c    	jmp    *0x6cd5737c
6cd4af3e:	90                   	nop
6cd4af3f:	90                   	nop

6cd4af40 <_closesocket@4>:
6cd4af40:	ff 25 60 73 d5 6c    	jmp    *0x6cd57360
6cd4af46:	90                   	nop
6cd4af47:	90                   	nop

6cd4af48 <_send@16>:
6cd4af48:	ff 25 84 73 d5 6c    	jmp    *0x6cd57384
6cd4af4e:	90                   	nop
6cd4af4f:	90                   	nop

6cd4af50 <_select@20>:
6cd4af50:	ff 25 80 73 d5 6c    	jmp    *0x6cd57380
6cd4af56:	90                   	nop
6cd4af57:	90                   	nop

6cd4af58 <___WSAFDIsSet@8>:
6cd4af58:	ff 25 5c 73 d5 6c    	jmp    *0x6cd5735c
6cd4af5e:	90                   	nop
6cd4af5f:	90                   	nop

6cd4af60 <_ioctlsocket@12>:
6cd4af60:	ff 25 78 73 d5 6c    	jmp    *0x6cd57378
6cd4af66:	90                   	nop
6cd4af67:	90                   	nop

6cd4af68 <_WSACleanup@0>:
6cd4af68:	ff 25 54 73 d5 6c    	jmp    *0x6cd57354
6cd4af6e:	90                   	nop
6cd4af6f:	90                   	nop

6cd4af70 <_inet_ntoa@4>:
6cd4af70:	ff 25 74 73 d5 6c    	jmp    *0x6cd57374
6cd4af76:	90                   	nop
6cd4af77:	90                   	nop

6cd4af78 <_inet_addr@4>:
6cd4af78:	ff 25 70 73 d5 6c    	jmp    *0x6cd57370
6cd4af7e:	90                   	nop
6cd4af7f:	90                   	nop

6cd4af80 <_htons@4>:
6cd4af80:	ff 25 6c 73 d5 6c    	jmp    *0x6cd5736c
6cd4af86:	90                   	nop
6cd4af87:	90                   	nop

6cd4af88 <_GetAdaptersInfo@8>:
6cd4af88:	ff 25 7c 72 d5 6c    	jmp    *0x6cd5727c
6cd4af8e:	90                   	nop
6cd4af8f:	90                   	nop

6cd4af90 <_rb_str_new2>:
6cd4af90:	ff 25 10 74 d5 6c    	jmp    *0x6cd57410
6cd4af96:	90                   	nop
6cd4af97:	90                   	nop

6cd4af98 <_rb_hash_aref>:
6cd4af98:	ff 25 dc 73 d5 6c    	jmp    *0x6cd573dc
6cd4af9e:	90                   	nop
6cd4af9f:	90                   	nop

6cd4afa0 <_rb_scan_args>:
6cd4afa0:	ff 25 04 74 d5 6c    	jmp    *0x6cd57404
6cd4afa6:	90                   	nop
6cd4afa7:	90                   	nop

6cd4afa8 <_rb_intern>:
6cd4afa8:	ff 25 e8 73 d5 6c    	jmp    *0x6cd573e8
6cd4afae:	90                   	nop
6cd4afaf:	90                   	nop

6cd4afb0 <_rb_funcall>:
6cd4afb0:	ff 25 cc 73 d5 6c    	jmp    *0x6cd573cc
6cd4afb6:	90                   	nop
6cd4afb7:	90                   	nop

6cd4afb8 <_ruby_xfree>:
6cd4afb8:	ff 25 5c 74 d5 6c    	jmp    *0x6cd5745c
6cd4afbe:	90                   	nop
6cd4afbf:	90                   	nop

6cd4afc0 <_ruby_xmalloc>:
6cd4afc0:	ff 25 60 74 d5 6c    	jmp    *0x6cd57460
6cd4afc6:	90                   	nop
6cd4afc7:	90                   	nop

6cd4afc8 <_rb_ary_new2>:
6cd4afc8:	ff 25 94 73 d5 6c    	jmp    *0x6cd57394
6cd4afce:	90                   	nop
6cd4afcf:	90                   	nop

6cd4afd0 <_rb_ary_push>:
6cd4afd0:	ff 25 98 73 d5 6c    	jmp    *0x6cd57398
6cd4afd6:	90                   	nop
6cd4afd7:	90                   	nop

6cd4afd8 <_rb_fatal>:
6cd4afd8:	ff 25 c4 73 d5 6c    	jmp    *0x6cd573c4
6cd4afde:	90                   	nop
6cd4afdf:	90                   	nop

6cd4afe0 <_rb_const_get>:
6cd4afe0:	ff 25 a8 73 d5 6c    	jmp    *0x6cd573a8
6cd4afe6:	90                   	nop
6cd4afe7:	90                   	nop

6cd4afe8 <_rb_string_value_cstr>:
6cd4afe8:	ff 25 14 74 d5 6c    	jmp    *0x6cd57414
6cd4afee:	90                   	nop
6cd4afef:	90                   	nop

6cd4aff0 <_rb_raise>:
6cd4aff0:	ff 25 fc 73 d5 6c    	jmp    *0x6cd573fc
6cd4aff6:	90                   	nop
6cd4aff7:	90                   	nop

6cd4aff8 <_ruby_stop>:
6cd4aff8:	ff 25 50 74 d5 6c    	jmp    *0x6cd57450
6cd4affe:	90                   	nop
6cd4afff:	90                   	nop

6cd4b000 <_rb_uint2inum>:
6cd4b000:	ff 25 18 74 d5 6c    	jmp    *0x6cd57418
6cd4b006:	90                   	nop
6cd4b007:	90                   	nop

6cd4b008 <_rb_hash_aset>:
6cd4b008:	ff 25 e0 73 d5 6c    	jmp    *0x6cd573e0
6cd4b00e:	90                   	nop
6cd4b00f:	90                   	nop

6cd4b010 <_ruby_xrealloc>:
6cd4b010:	ff 25 64 74 d5 6c    	jmp    *0x6cd57464
6cd4b016:	90                   	nop
6cd4b017:	90                   	nop

6cd4b018 <_rb_w32_read>:
6cd4b018:	ff 25 20 74 d5 6c    	jmp    *0x6cd57420
6cd4b01e:	90                   	nop
6cd4b01f:	90                   	nop

6cd4b020 <_rb_w32_close>:
6cd4b020:	ff 25 1c 74 d5 6c    	jmp    *0x6cd5741c
6cd4b026:	90                   	nop
6cd4b027:	90                   	nop

6cd4b028 <_rb_newobj>:
6cd4b028:	ff 25 f4 73 d5 6c    	jmp    *0x6cd573f4
6cd4b02e:	90                   	nop
6cd4b02f:	90                   	nop

6cd4b030 <_rb_gc_register_address>:
6cd4b030:	ff 25 d0 73 d5 6c    	jmp    *0x6cd573d0
6cd4b036:	90                   	nop
6cd4b037:	90                   	nop

6cd4b038 <_ruby_set_current_source>:
6cd4b038:	ff 25 48 74 d5 6c    	jmp    *0x6cd57448
6cd4b03e:	90                   	nop
6cd4b03f:	90                   	nop

6cd4b040 <_ruby_exec>:
6cd4b040:	ff 25 38 74 d5 6c    	jmp    *0x6cd57438
6cd4b046:	90                   	nop
6cd4b047:	90                   	nop

6cd4b048 <_rb_gc_unregister_address>:
6cd4b048:	ff 25 d4 73 d5 6c    	jmp    *0x6cd573d4
6cd4b04e:	90                   	nop
6cd4b04f:	90                   	nop

6cd4b050 <_rb_hash_new>:
6cd4b050:	ff 25 e4 73 d5 6c    	jmp    *0x6cd573e4
6cd4b056:	90                   	nop
6cd4b057:	90                   	nop

6cd4b058 <_rb_mem_clear>:
6cd4b058:	ff 25 f0 73 d5 6c    	jmp    *0x6cd573f0
6cd4b05e:	90                   	nop
6cd4b05f:	90                   	nop

6cd4b060 <_rb_exc_raise>:
6cd4b060:	ff 25 c0 73 d5 6c    	jmp    *0x6cd573c0
6cd4b066:	90                   	nop
6cd4b067:	90                   	nop

6cd4b068 <_rb_const_defined>:
6cd4b068:	ff 25 a4 73 d5 6c    	jmp    *0x6cd573a4
6cd4b06e:	90                   	nop
6cd4b06f:	90                   	nop

6cd4b070 <_rb_define_module>:
6cd4b070:	ff 25 b4 73 d5 6c    	jmp    *0x6cd573b4
6cd4b076:	90                   	nop
6cd4b077:	90                   	nop

6cd4b078 <_rb_define_module_function>:
6cd4b078:	ff 25 b8 73 d5 6c    	jmp    *0x6cd573b8
6cd4b07e:	90                   	nop
6cd4b07f:	90                   	nop

6cd4b080 <_rb_define_global_function>:
6cd4b080:	ff 25 b0 73 d5 6c    	jmp    *0x6cd573b0
6cd4b086:	90                   	nop
6cd4b087:	90                   	nop

6cd4b088 <_rb_define_class>:
6cd4b088:	ff 25 ac 73 d5 6c    	jmp    *0x6cd573ac
6cd4b08e:	90                   	nop
6cd4b08f:	90                   	nop

6cd4b090 <_rb_set_end_proc>:
6cd4b090:	ff 25 08 74 d5 6c    	jmp    *0x6cd57408
6cd4b096:	90                   	nop
6cd4b097:	90                   	nop

6cd4b098 <_rb_w32_vsnprintf>:
6cd4b098:	ff 25 24 74 d5 6c    	jmp    *0x6cd57424
6cd4b09e:	90                   	nop
6cd4b09f:	90                   	nop

6cd4b0a0 <_rb_reg_new>:
6cd4b0a0:	ff 25 00 74 d5 6c    	jmp    *0x6cd57400
6cd4b0a6:	90                   	nop
6cd4b0a7:	90                   	nop

6cd4b0a8 <_rb_str_new>:
6cd4b0a8:	ff 25 0c 74 d5 6c    	jmp    *0x6cd5740c
6cd4b0ae:	90                   	nop
6cd4b0af:	90                   	nop

6cd4b0b0 <_rb_float_new>:
6cd4b0b0:	ff 25 c8 73 d5 6c    	jmp    *0x6cd573c8
6cd4b0b6:	90                   	nop
6cd4b0b7:	90                   	nop

6cd4b0b8 <_rb_obj_alloc>:
6cd4b0b8:	ff 25 f8 73 d5 6c    	jmp    *0x6cd573f8
6cd4b0be:	90                   	nop
6cd4b0bf:	90                   	nop

6cd4b0c0 <_rb_ivar_set>:
6cd4b0c0:	ff 25 ec 73 d5 6c    	jmp    *0x6cd573ec
6cd4b0c6:	90                   	nop
6cd4b0c7:	90                   	nop

6cd4b0c8 <_rb_global_entry>:
6cd4b0c8:	ff 25 d8 73 d5 6c    	jmp    *0x6cd573d8
6cd4b0ce:	90                   	nop
6cd4b0cf:	90                   	nop
6cd4b0d0:	55                   	push   %ebp
6cd4b0d1:	89 e5                	mov    %esp,%ebp
6cd4b0d3:	83 ec 18             	sub    $0x18,%esp
6cd4b0d6:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd4b0d9:	83 f8 03             	cmp    $0x3,%eax
6cd4b0dc:	74 04                	je     6cd4b0e2 <_rb_global_entry+0x1a>
6cd4b0de:	85 c0                	test   %eax,%eax
6cd4b0e0:	75 16                	jne    6cd4b0f8 <_rb_global_entry+0x30>
6cd4b0e2:	8b 55 10             	mov    0x10(%ebp),%edx
6cd4b0e5:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4b0e9:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4b0ed:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4b0f0:	89 04 24             	mov    %eax,(%esp)
6cd4b0f3:	e8 a8 05 00 00       	call   6cd4b6a0 <___mingw_TLScallback>
6cd4b0f8:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4b0fd:	c9                   	leave
6cd4b0fe:	c2 0c 00             	ret    $0xc
6cd4b101:	8d 76 00             	lea    0x0(%esi),%esi

6cd4b104 <___dyn_tls_init@12>:
6cd4b104:	55                   	push   %ebp
6cd4b105:	89 e5                	mov    %esp,%ebp
6cd4b107:	53                   	push   %ebx
6cd4b108:	83 ec 14             	sub    $0x14,%esp
6cd4b10b:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd4b10e:	83 3d 00 51 d5 6c 02 	cmpl   $0x2,0x6cd55100
6cd4b115:	74 0a                	je     6cd4b121 <___dyn_tls_init@12+0x1d>
6cd4b117:	c7 05 00 51 d5 6c 02 	movl   $0x2,0x6cd55100
6cd4b11e:	00 00 00 
6cd4b121:	83 f8 02             	cmp    $0x2,%eax
6cd4b124:	74 12                	je     6cd4b138 <___dyn_tls_init@12+0x34>
6cd4b126:	48                   	dec    %eax
6cd4b127:	74 3f                	je     6cd4b168 <___dyn_tls_init@12+0x64>
6cd4b129:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4b12e:	83 c4 14             	add    $0x14,%esp
6cd4b131:	5b                   	pop    %ebx
6cd4b132:	c9                   	leave
6cd4b133:	c2 0c 00             	ret    $0xc
6cd4b136:	66 90                	xchg   %ax,%ax
6cd4b138:	bb 14 80 d5 6c       	mov    $0x6cd58014,%ebx
6cd4b13d:	81 fb 14 80 d5 6c    	cmp    $0x6cd58014,%ebx
6cd4b143:	74 e4                	je     6cd4b129 <___dyn_tls_init@12+0x25>
6cd4b145:	8d 76 00             	lea    0x0(%esi),%esi
6cd4b148:	8b 03                	mov    (%ebx),%eax
6cd4b14a:	85 c0                	test   %eax,%eax
6cd4b14c:	74 02                	je     6cd4b150 <___dyn_tls_init@12+0x4c>
6cd4b14e:	ff d0                	call   *%eax
6cd4b150:	83 c3 04             	add    $0x4,%ebx
6cd4b153:	81 fb 14 80 d5 6c    	cmp    $0x6cd58014,%ebx
6cd4b159:	75 ed                	jne    6cd4b148 <___dyn_tls_init@12+0x44>
6cd4b15b:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4b160:	83 c4 14             	add    $0x14,%esp
6cd4b163:	5b                   	pop    %ebx
6cd4b164:	c9                   	leave
6cd4b165:	c2 0c 00             	ret    $0xc
6cd4b168:	8b 45 10             	mov    0x10(%ebp),%eax
6cd4b16b:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4b16f:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd4b176:	00 
6cd4b177:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4b17a:	89 04 24             	mov    %eax,(%esp)
6cd4b17d:	e8 1e 05 00 00       	call   6cd4b6a0 <___mingw_TLScallback>
6cd4b182:	eb a5                	jmp    6cd4b129 <___dyn_tls_init@12+0x25>

6cd4b184 <___tlregdtor>:
6cd4b184:	55                   	push   %ebp
6cd4b185:	89 e5                	mov    %esp,%ebp
6cd4b187:	31 c0                	xor    %eax,%eax
6cd4b189:	c9                   	leave
6cd4b18a:	c3                   	ret
6cd4b18b:	90                   	nop

6cd4b18c <_DllMain@12>:
6cd4b18c:	55                   	push   %ebp
6cd4b18d:	89 e5                	mov    %esp,%ebp
6cd4b18f:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4b194:	c9                   	leave
6cd4b195:	c2 0c 00             	ret    $0xc
6cd4b198:	55                   	push   %ebp
6cd4b199:	89 e5                	mov    %esp,%ebp
6cd4b19b:	56                   	push   %esi
6cd4b19c:	53                   	push   %ebx
6cd4b19d:	83 ec 10             	sub    $0x10,%esp
6cd4b1a0:	8d 75 0c             	lea    0xc(%ebp),%esi
6cd4b1a3:	8b 1d e0 72 d5 6c    	mov    0x6cd572e0,%ebx
6cd4b1a9:	83 c3 40             	add    $0x40,%ebx
6cd4b1ac:	89 5c 24 0c          	mov    %ebx,0xc(%esp)
6cd4b1b0:	c7 44 24 08 17 00 00 	movl   $0x17,0x8(%esp)
6cd4b1b7:	00 
6cd4b1b8:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd4b1bf:	00 
6cd4b1c0:	c7 04 24 ec 46 d5 6c 	movl   $0x6cd546ec,(%esp)
6cd4b1c7:	e8 30 4c 00 00       	call   6cd4fdfc <_fwrite>
6cd4b1cc:	89 74 24 08          	mov    %esi,0x8(%esp)
6cd4b1d0:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4b1d3:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4b1d7:	89 1c 24             	mov    %ebx,(%esp)
6cd4b1da:	e8 25 4c 00 00       	call   6cd4fe04 <_vfprintf>
6cd4b1df:	e8 28 4c 00 00       	call   6cd4fe0c <_abort>
6cd4b1e4:	55                   	push   %ebp
6cd4b1e5:	89 e5                	mov    %esp,%ebp
6cd4b1e7:	57                   	push   %edi
6cd4b1e8:	56                   	push   %esi
6cd4b1e9:	53                   	push   %ebx
6cd4b1ea:	83 ec 4c             	sub    $0x4c,%esp
6cd4b1ed:	89 c3                	mov    %eax,%ebx
6cd4b1ef:	89 d6                	mov    %edx,%esi
6cd4b1f1:	85 c9                	test   %ecx,%ecx
6cd4b1f3:	75 0b                	jne    6cd4b200 <_DllMain@12+0x74>
6cd4b1f5:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4b1f8:	5b                   	pop    %ebx
6cd4b1f9:	5e                   	pop    %esi
6cd4b1fa:	5f                   	pop    %edi
6cd4b1fb:	c9                   	leave
6cd4b1fc:	c3                   	ret
6cd4b1fd:	8d 76 00             	lea    0x0(%esi),%esi
6cd4b200:	c7 44 24 08 1c 00 00 	movl   $0x1c,0x8(%esp)
6cd4b207:	00 
6cd4b208:	8d 45 c8             	lea    -0x38(%ebp),%eax
6cd4b20b:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4b20f:	89 1c 24             	mov    %ebx,(%esp)
6cd4b212:	89 4d c4             	mov    %ecx,-0x3c(%ebp)
6cd4b215:	e8 4e 4c 00 00       	call   6cd4fe68 <_VirtualQuery@12>
6cd4b21a:	83 ec 0c             	sub    $0xc,%esp
6cd4b21d:	85 c0                	test   %eax,%eax
6cd4b21f:	8b 4d c4             	mov    -0x3c(%ebp),%ecx
6cd4b222:	0f 84 88 00 00 00    	je     6cd4b2b0 <_DllMain@12+0x124>
6cd4b228:	8b 45 dc             	mov    -0x24(%ebp),%eax
6cd4b22b:	83 f8 40             	cmp    $0x40,%eax
6cd4b22e:	74 74                	je     6cd4b2a4 <_DllMain@12+0x118>
6cd4b230:	83 f8 04             	cmp    $0x4,%eax
6cd4b233:	74 6f                	je     6cd4b2a4 <_DllMain@12+0x118>
6cd4b235:	8d 55 e4             	lea    -0x1c(%ebp),%edx
6cd4b238:	89 54 24 0c          	mov    %edx,0xc(%esp)
6cd4b23c:	c7 44 24 08 40 00 00 	movl   $0x40,0x8(%esp)
6cd4b243:	00 
6cd4b244:	8b 45 d4             	mov    -0x2c(%ebp),%eax
6cd4b247:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4b24b:	8b 45 c8             	mov    -0x38(%ebp),%eax
6cd4b24e:	89 04 24             	mov    %eax,(%esp)
6cd4b251:	89 55 c0             	mov    %edx,-0x40(%ebp)
6cd4b254:	89 4d c4             	mov    %ecx,-0x3c(%ebp)
6cd4b257:	e8 14 4c 00 00       	call   6cd4fe70 <_VirtualProtect@16>
6cd4b25c:	83 ec 10             	sub    $0x10,%esp
6cd4b25f:	8b 45 dc             	mov    -0x24(%ebp),%eax
6cd4b262:	8b 4d c4             	mov    -0x3c(%ebp),%ecx
6cd4b265:	89 df                	mov    %ebx,%edi
6cd4b267:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd4b269:	83 f8 40             	cmp    $0x40,%eax
6cd4b26c:	8b 55 c0             	mov    -0x40(%ebp),%edx
6cd4b26f:	74 84                	je     6cd4b1f5 <_DllMain@12+0x69>
6cd4b271:	83 f8 04             	cmp    $0x4,%eax
6cd4b274:	0f 84 7b ff ff ff    	je     6cd4b1f5 <_DllMain@12+0x69>
6cd4b27a:	89 54 24 0c          	mov    %edx,0xc(%esp)
6cd4b27e:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd4b281:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4b285:	8b 45 d4             	mov    -0x2c(%ebp),%eax
6cd4b288:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4b28c:	8b 45 c8             	mov    -0x38(%ebp),%eax
6cd4b28f:	89 04 24             	mov    %eax,(%esp)
6cd4b292:	e8 d9 4b 00 00       	call   6cd4fe70 <_VirtualProtect@16>
6cd4b297:	83 ec 10             	sub    $0x10,%esp
6cd4b29a:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4b29d:	5b                   	pop    %ebx
6cd4b29e:	5e                   	pop    %esi
6cd4b29f:	5f                   	pop    %edi
6cd4b2a0:	c9                   	leave
6cd4b2a1:	c3                   	ret
6cd4b2a2:	66 90                	xchg   %ax,%ax
6cd4b2a4:	89 df                	mov    %ebx,%edi
6cd4b2a6:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd4b2a8:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4b2ab:	5b                   	pop    %ebx
6cd4b2ac:	5e                   	pop    %esi
6cd4b2ad:	5f                   	pop    %edi
6cd4b2ae:	c9                   	leave
6cd4b2af:	c3                   	ret
6cd4b2b0:	89 5c 24 08          	mov    %ebx,0x8(%esp)
6cd4b2b4:	c7 44 24 04 1c 00 00 	movl   $0x1c,0x4(%esp)
6cd4b2bb:	00 
6cd4b2bc:	c7 04 24 04 47 d5 6c 	movl   $0x6cd54704,(%esp)
6cd4b2c3:	e8 d0 fe ff ff       	call   6cd4b198 <_DllMain@12+0xc>

6cd4b2c8 <__pei386_runtime_relocator>:
6cd4b2c8:	55                   	push   %ebp
6cd4b2c9:	89 e5                	mov    %esp,%ebp
6cd4b2cb:	57                   	push   %edi
6cd4b2cc:	56                   	push   %esi
6cd4b2cd:	53                   	push   %ebx
6cd4b2ce:	83 ec 2c             	sub    $0x2c,%esp
6cd4b2d1:	a1 f8 50 d5 6c       	mov    0x6cd550f8,%eax
6cd4b2d6:	85 c0                	test   %eax,%eax
6cd4b2d8:	74 0a                	je     6cd4b2e4 <__pei386_runtime_relocator+0x1c>
6cd4b2da:	83 c4 2c             	add    $0x2c,%esp
6cd4b2dd:	5b                   	pop    %ebx
6cd4b2de:	5e                   	pop    %esi
6cd4b2df:	5f                   	pop    %edi
6cd4b2e0:	c9                   	leave
6cd4b2e1:	c3                   	ret
6cd4b2e2:	66 90                	xchg   %ax,%ax
6cd4b2e4:	c7 05 f8 50 d5 6c 01 	movl   $0x1,0x6cd550f8
6cd4b2eb:	00 00 00 
6cd4b2ee:	b8 64 4e d5 6c       	mov    $0x6cd54e64,%eax
6cd4b2f3:	2d 04 4b d5 6c       	sub    $0x6cd54b04,%eax
6cd4b2f8:	83 f8 07             	cmp    $0x7,%eax
6cd4b2fb:	7e dd                	jle    6cd4b2da <__pei386_runtime_relocator+0x12>
6cd4b2fd:	bb 04 4b d5 6c       	mov    $0x6cd54b04,%ebx
6cd4b302:	83 f8 0b             	cmp    $0xb,%eax
6cd4b305:	7e 61                	jle    6cd4b368 <__pei386_runtime_relocator+0xa0>
6cd4b307:	8b 3d 04 4b d5 6c    	mov    0x6cd54b04,%edi
6cd4b30d:	85 ff                	test   %edi,%edi
6cd4b30f:	75 0b                	jne    6cd4b31c <__pei386_runtime_relocator+0x54>
6cd4b311:	8b 35 08 4b d5 6c    	mov    0x6cd54b08,%esi
6cd4b317:	85 f6                	test   %esi,%esi
6cd4b319:	74 3d                	je     6cd4b358 <__pei386_runtime_relocator+0x90>
6cd4b31b:	90                   	nop
6cd4b31c:	81 fb 64 4e d5 6c    	cmp    $0x6cd54e64,%ebx
6cd4b322:	73 b6                	jae    6cd4b2da <__pei386_runtime_relocator+0x12>
6cd4b324:	be 00 00 d4 6c       	mov    $0x6cd40000,%esi
6cd4b329:	8d 7d e0             	lea    -0x20(%ebp),%edi
6cd4b32c:	8b 43 04             	mov    0x4(%ebx),%eax
6cd4b32f:	01 f0                	add    %esi,%eax
6cd4b331:	8b 10                	mov    (%eax),%edx
6cd4b333:	03 13                	add    (%ebx),%edx
6cd4b335:	89 55 e0             	mov    %edx,-0x20(%ebp)
6cd4b338:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4b33d:	89 fa                	mov    %edi,%edx
6cd4b33f:	e8 a0 fe ff ff       	call   6cd4b1e4 <_DllMain@12+0x58>
6cd4b344:	83 c3 08             	add    $0x8,%ebx
6cd4b347:	81 fb 64 4e d5 6c    	cmp    $0x6cd54e64,%ebx
6cd4b34d:	72 dd                	jb     6cd4b32c <__pei386_runtime_relocator+0x64>
6cd4b34f:	83 c4 2c             	add    $0x2c,%esp
6cd4b352:	5b                   	pop    %ebx
6cd4b353:	5e                   	pop    %esi
6cd4b354:	5f                   	pop    %edi
6cd4b355:	c9                   	leave
6cd4b356:	c3                   	ret
6cd4b357:	90                   	nop
6cd4b358:	8b 0d 0c 4b d5 6c    	mov    0x6cd54b0c,%ecx
6cd4b35e:	85 c9                	test   %ecx,%ecx
6cd4b360:	75 13                	jne    6cd4b375 <__pei386_runtime_relocator+0xad>
6cd4b362:	bb 10 4b d5 6c       	mov    $0x6cd54b10,%ebx
6cd4b367:	90                   	nop
6cd4b368:	8b 13                	mov    (%ebx),%edx
6cd4b36a:	85 d2                	test   %edx,%edx
6cd4b36c:	75 ae                	jne    6cd4b31c <__pei386_runtime_relocator+0x54>
6cd4b36e:	8b 43 04             	mov    0x4(%ebx),%eax
6cd4b371:	85 c0                	test   %eax,%eax
6cd4b373:	75 a7                	jne    6cd4b31c <__pei386_runtime_relocator+0x54>
6cd4b375:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4b378:	83 f8 01             	cmp    $0x1,%eax
6cd4b37b:	0f 85 02 01 00 00    	jne    6cd4b483 <__pei386_runtime_relocator+0x1bb>
6cd4b381:	83 c3 0c             	add    $0xc,%ebx
6cd4b384:	81 fb 64 4e d5 6c    	cmp    $0x6cd54e64,%ebx
6cd4b38a:	0f 83 4a ff ff ff    	jae    6cd4b2da <__pei386_runtime_relocator+0x12>
6cd4b390:	b8 00 00 d4 6c       	mov    $0x6cd40000,%eax
6cd4b395:	03 43 04             	add    0x4(%ebx),%eax
6cd4b398:	8b 0b                	mov    (%ebx),%ecx
6cd4b39a:	8b b1 00 00 d4 6c    	mov    0x6cd40000(%ecx),%esi
6cd4b3a0:	8b 53 08             	mov    0x8(%ebx),%edx
6cd4b3a3:	81 e2 ff 00 00 00    	and    $0xff,%edx
6cd4b3a9:	83 fa 10             	cmp    $0x10,%edx
6cd4b3ac:	74 46                	je     6cd4b3f4 <__pei386_runtime_relocator+0x12c>
6cd4b3ae:	83 fa 20             	cmp    $0x20,%edx
6cd4b3b1:	74 79                	je     6cd4b42c <__pei386_runtime_relocator+0x164>
6cd4b3b3:	83 fa 08             	cmp    $0x8,%edx
6cd4b3b6:	74 18                	je     6cd4b3d0 <__pei386_runtime_relocator+0x108>
6cd4b3b8:	c7 45 e4 00 00 00 00 	movl   $0x0,-0x1c(%ebp)
6cd4b3bf:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4b3c3:	c7 04 24 6c 47 d5 6c 	movl   $0x6cd5476c,(%esp)
6cd4b3ca:	e8 c9 fd ff ff       	call   6cd4b198 <_DllMain@12+0xc>
6cd4b3cf:	90                   	nop
6cd4b3d0:	0f b6 38             	movzbl (%eax),%edi
6cd4b3d3:	f7 c7 80 00 00 00    	test   $0x80,%edi
6cd4b3d9:	74 24                	je     6cd4b3ff <__pei386_runtime_relocator+0x137>
6cd4b3db:	81 cf 00 ff ff ff    	or     $0xffffff00,%edi
6cd4b3e1:	29 cf                	sub    %ecx,%edi
6cd4b3e3:	81 ef 00 00 d4 6c    	sub    $0x6cd40000,%edi
6cd4b3e9:	8d 34 37             	lea    (%edi,%esi,1),%esi
6cd4b3ec:	89 75 e4             	mov    %esi,-0x1c(%ebp)
6cd4b3ef:	eb 2c                	jmp    6cd4b41d <__pei386_runtime_relocator+0x155>
6cd4b3f1:	8d 76 00             	lea    0x0(%esi),%esi
6cd4b3f4:	0f b7 38             	movzwl (%eax),%edi
6cd4b3f7:	f7 c7 00 80 00 00    	test   $0x8000,%edi
6cd4b3fd:	75 61                	jne    6cd4b460 <__pei386_runtime_relocator+0x198>
6cd4b3ff:	29 cf                	sub    %ecx,%edi
6cd4b401:	89 f9                	mov    %edi,%ecx
6cd4b403:	81 e9 00 00 d4 6c    	sub    $0x6cd40000,%ecx
6cd4b409:	01 f1                	add    %esi,%ecx
6cd4b40b:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
6cd4b40e:	83 fa 10             	cmp    $0x10,%edx
6cd4b411:	74 61                	je     6cd4b474 <__pei386_runtime_relocator+0x1ac>
6cd4b413:	83 fa 20             	cmp    $0x20,%edx
6cd4b416:	74 23                	je     6cd4b43b <__pei386_runtime_relocator+0x173>
6cd4b418:	83 fa 08             	cmp    $0x8,%edx
6cd4b41b:	75 2b                	jne    6cd4b448 <__pei386_runtime_relocator+0x180>
6cd4b41d:	b9 01 00 00 00       	mov    $0x1,%ecx
6cd4b422:	8d 55 e4             	lea    -0x1c(%ebp),%edx
6cd4b425:	e8 ba fd ff ff       	call   6cd4b1e4 <_DllMain@12+0x58>
6cd4b42a:	eb 1c                	jmp    6cd4b448 <__pei386_runtime_relocator+0x180>
6cd4b42c:	8b 10                	mov    (%eax),%edx
6cd4b42e:	29 ca                	sub    %ecx,%edx
6cd4b430:	81 ea 00 00 d4 6c    	sub    $0x6cd40000,%edx
6cd4b436:	01 f2                	add    %esi,%edx
6cd4b438:	89 55 e4             	mov    %edx,-0x1c(%ebp)
6cd4b43b:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4b440:	8d 55 e4             	lea    -0x1c(%ebp),%edx
6cd4b443:	e8 9c fd ff ff       	call   6cd4b1e4 <_DllMain@12+0x58>
6cd4b448:	83 c3 0c             	add    $0xc,%ebx
6cd4b44b:	b8 64 4e d5 6c       	mov    $0x6cd54e64,%eax
6cd4b450:	39 d8                	cmp    %ebx,%eax
6cd4b452:	0f 87 38 ff ff ff    	ja     6cd4b390 <__pei386_runtime_relocator+0xc8>
6cd4b458:	e9 7d fe ff ff       	jmp    6cd4b2da <__pei386_runtime_relocator+0x12>
6cd4b45d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4b460:	81 cf 00 00 ff ff    	or     $0xffff0000,%edi
6cd4b466:	29 cf                	sub    %ecx,%edi
6cd4b468:	81 ef 00 00 d4 6c    	sub    $0x6cd40000,%edi
6cd4b46e:	8d 34 37             	lea    (%edi,%esi,1),%esi
6cd4b471:	89 75 e4             	mov    %esi,-0x1c(%ebp)
6cd4b474:	b9 02 00 00 00       	mov    $0x2,%ecx
6cd4b479:	8d 55 e4             	lea    -0x1c(%ebp),%edx
6cd4b47c:	e8 63 fd ff ff       	call   6cd4b1e4 <_DllMain@12+0x58>
6cd4b481:	eb c5                	jmp    6cd4b448 <__pei386_runtime_relocator+0x180>
6cd4b483:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4b487:	c7 04 24 38 47 d5 6c 	movl   $0x6cd54738,(%esp)
6cd4b48e:	e8 05 fd ff ff       	call   6cd4b198 <_DllMain@12+0xc>
6cd4b493:	90                   	nop

6cd4b494 <___do_global_dtors>:
6cd4b494:	55                   	push   %ebp
6cd4b495:	89 e5                	mov    %esp,%ebp
6cd4b497:	83 ec 08             	sub    $0x8,%esp
6cd4b49a:	a1 e4 10 d5 6c       	mov    0x6cd510e4,%eax
6cd4b49f:	8b 00                	mov    (%eax),%eax
6cd4b4a1:	85 c0                	test   %eax,%eax
6cd4b4a3:	74 1a                	je     6cd4b4bf <___do_global_dtors+0x2b>
6cd4b4a5:	8d 76 00             	lea    0x0(%esi),%esi
6cd4b4a8:	ff d0                	call   *%eax
6cd4b4aa:	a1 e4 10 d5 6c       	mov    0x6cd510e4,%eax
6cd4b4af:	8d 50 04             	lea    0x4(%eax),%edx
6cd4b4b2:	89 15 e4 10 d5 6c    	mov    %edx,0x6cd510e4
6cd4b4b8:	8b 40 04             	mov    0x4(%eax),%eax
6cd4b4bb:	85 c0                	test   %eax,%eax
6cd4b4bd:	75 e9                	jne    6cd4b4a8 <___do_global_dtors+0x14>
6cd4b4bf:	c9                   	leave
6cd4b4c0:	c3                   	ret
6cd4b4c1:	8d 76 00             	lea    0x0(%esi),%esi

6cd4b4c4 <___do_global_ctors>:
6cd4b4c4:	55                   	push   %ebp
6cd4b4c5:	89 e5                	mov    %esp,%ebp
6cd4b4c7:	53                   	push   %ebx
6cd4b4c8:	83 ec 14             	sub    $0x14,%esp
6cd4b4cb:	8b 1d 20 01 d5 6c    	mov    0x6cd50120,%ebx
6cd4b4d1:	83 fb ff             	cmp    $0xffffffff,%ebx
6cd4b4d4:	74 22                	je     6cd4b4f8 <___do_global_ctors+0x34>
6cd4b4d6:	85 db                	test   %ebx,%ebx
6cd4b4d8:	74 0c                	je     6cd4b4e6 <___do_global_ctors+0x22>
6cd4b4da:	66 90                	xchg   %ax,%ax
6cd4b4dc:	ff 14 9d 20 01 d5 6c 	call   *0x6cd50120(,%ebx,4)
6cd4b4e3:	4b                   	dec    %ebx
6cd4b4e4:	75 f6                	jne    6cd4b4dc <___do_global_ctors+0x18>
6cd4b4e6:	c7 04 24 94 b4 d4 6c 	movl   $0x6cd4b494,(%esp)
6cd4b4ed:	e8 46 5c ff ff       	call   6cd41138 <_atexit>
6cd4b4f2:	83 c4 14             	add    $0x14,%esp
6cd4b4f5:	5b                   	pop    %ebx
6cd4b4f6:	c9                   	leave
6cd4b4f7:	c3                   	ret
6cd4b4f8:	31 db                	xor    %ebx,%ebx
6cd4b4fa:	eb 02                	jmp    6cd4b4fe <___do_global_ctors+0x3a>
6cd4b4fc:	89 c3                	mov    %eax,%ebx
6cd4b4fe:	8d 43 01             	lea    0x1(%ebx),%eax
6cd4b501:	8b 14 85 20 01 d5 6c 	mov    0x6cd50120(,%eax,4),%edx
6cd4b508:	85 d2                	test   %edx,%edx
6cd4b50a:	75 f0                	jne    6cd4b4fc <___do_global_ctors+0x38>
6cd4b50c:	eb c8                	jmp    6cd4b4d6 <___do_global_ctors+0x12>
6cd4b50e:	66 90                	xchg   %ax,%ax

6cd4b510 <___main>:
6cd4b510:	55                   	push   %ebp
6cd4b511:	89 e5                	mov    %esp,%ebp
6cd4b513:	83 ec 08             	sub    $0x8,%esp
6cd4b516:	8b 0d fc 50 d5 6c    	mov    0x6cd550fc,%ecx
6cd4b51c:	85 c9                	test   %ecx,%ecx
6cd4b51e:	74 04                	je     6cd4b524 <___main+0x14>
6cd4b520:	c9                   	leave
6cd4b521:	c3                   	ret
6cd4b522:	66 90                	xchg   %ax,%ax
6cd4b524:	c7 05 fc 50 d5 6c 01 	movl   $0x1,0x6cd550fc
6cd4b52b:	00 00 00 
6cd4b52e:	c9                   	leave
6cd4b52f:	eb 93                	jmp    6cd4b4c4 <___do_global_ctors>
6cd4b531:	90                   	nop
6cd4b532:	90                   	nop
6cd4b533:	90                   	nop
6cd4b534:	55                   	push   %ebp
6cd4b535:	89 e5                	mov    %esp,%ebp
6cd4b537:	56                   	push   %esi
6cd4b538:	53                   	push   %ebx
6cd4b539:	83 ec 10             	sub    $0x10,%esp
6cd4b53c:	a1 04 51 d5 6c       	mov    0x6cd55104,%eax
6cd4b541:	85 c0                	test   %eax,%eax
6cd4b543:	75 07                	jne    6cd4b54c <___main+0x3c>
6cd4b545:	8d 65 f8             	lea    -0x8(%ebp),%esp
6cd4b548:	5b                   	pop    %ebx
6cd4b549:	5e                   	pop    %esi
6cd4b54a:	c9                   	leave
6cd4b54b:	c3                   	ret
6cd4b54c:	c7 04 24 08 51 d5 6c 	movl   $0x6cd55108,(%esp)
6cd4b553:	e8 20 49 00 00       	call   6cd4fe78 <_EnterCriticalSection@4>
6cd4b558:	51                   	push   %ecx
6cd4b559:	8b 1d 20 51 d5 6c    	mov    0x6cd55120,%ebx
6cd4b55f:	85 db                	test   %ebx,%ebx
6cd4b561:	74 2a                	je     6cd4b58d <___main+0x7d>
6cd4b563:	90                   	nop
6cd4b564:	8b 03                	mov    (%ebx),%eax
6cd4b566:	89 04 24             	mov    %eax,(%esp)
6cd4b569:	e8 12 49 00 00       	call   6cd4fe80 <_TlsGetValue@4>
6cd4b56e:	52                   	push   %edx
6cd4b56f:	89 c6                	mov    %eax,%esi
6cd4b571:	e8 12 49 00 00       	call   6cd4fe88 <_GetLastError@0>
6cd4b576:	85 c0                	test   %eax,%eax
6cd4b578:	75 0c                	jne    6cd4b586 <___main+0x76>
6cd4b57a:	85 f6                	test   %esi,%esi
6cd4b57c:	74 08                	je     6cd4b586 <___main+0x76>
6cd4b57e:	8b 43 04             	mov    0x4(%ebx),%eax
6cd4b581:	89 34 24             	mov    %esi,(%esp)
6cd4b584:	ff d0                	call   *%eax
6cd4b586:	8b 5b 08             	mov    0x8(%ebx),%ebx
6cd4b589:	85 db                	test   %ebx,%ebx
6cd4b58b:	75 d7                	jne    6cd4b564 <___main+0x54>
6cd4b58d:	c7 04 24 08 51 d5 6c 	movl   $0x6cd55108,(%esp)
6cd4b594:	e8 f7 48 00 00       	call   6cd4fe90 <_LeaveCriticalSection@4>
6cd4b599:	50                   	push   %eax
6cd4b59a:	8d 65 f8             	lea    -0x8(%ebp),%esp
6cd4b59d:	5b                   	pop    %ebx
6cd4b59e:	5e                   	pop    %esi
6cd4b59f:	c9                   	leave
6cd4b5a0:	c3                   	ret
6cd4b5a1:	8d 76 00             	lea    0x0(%esi),%esi

6cd4b5a4 <____w64_mingwthr_add_key_dtor>:
6cd4b5a4:	55                   	push   %ebp
6cd4b5a5:	89 e5                	mov    %esp,%ebp
6cd4b5a7:	53                   	push   %ebx
6cd4b5a8:	83 ec 14             	sub    $0x14,%esp
6cd4b5ab:	a1 04 51 d5 6c       	mov    0x6cd55104,%eax
6cd4b5b0:	85 c0                	test   %eax,%eax
6cd4b5b2:	75 08                	jne    6cd4b5bc <____w64_mingwthr_add_key_dtor+0x18>
6cd4b5b4:	31 c0                	xor    %eax,%eax
6cd4b5b6:	8b 5d fc             	mov    -0x4(%ebp),%ebx
6cd4b5b9:	c9                   	leave
6cd4b5ba:	c3                   	ret
6cd4b5bb:	90                   	nop
6cd4b5bc:	c7 44 24 04 0c 00 00 	movl   $0xc,0x4(%esp)
6cd4b5c3:	00 
6cd4b5c4:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
6cd4b5cb:	e8 44 48 00 00       	call   6cd4fe14 <_calloc>
6cd4b5d0:	89 c3                	mov    %eax,%ebx
6cd4b5d2:	85 c0                	test   %eax,%eax
6cd4b5d4:	74 37                	je     6cd4b60d <____w64_mingwthr_add_key_dtor+0x69>
6cd4b5d6:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4b5d9:	89 03                	mov    %eax,(%ebx)
6cd4b5db:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd4b5de:	89 43 04             	mov    %eax,0x4(%ebx)
6cd4b5e1:	c7 04 24 08 51 d5 6c 	movl   $0x6cd55108,(%esp)
6cd4b5e8:	e8 8b 48 00 00       	call   6cd4fe78 <_EnterCriticalSection@4>
6cd4b5ed:	50                   	push   %eax
6cd4b5ee:	a1 20 51 d5 6c       	mov    0x6cd55120,%eax
6cd4b5f3:	89 43 08             	mov    %eax,0x8(%ebx)
6cd4b5f6:	89 1d 20 51 d5 6c    	mov    %ebx,0x6cd55120
6cd4b5fc:	c7 04 24 08 51 d5 6c 	movl   $0x6cd55108,(%esp)
6cd4b603:	e8 88 48 00 00       	call   6cd4fe90 <_LeaveCriticalSection@4>
6cd4b608:	53                   	push   %ebx
6cd4b609:	31 c0                	xor    %eax,%eax
6cd4b60b:	eb a9                	jmp    6cd4b5b6 <____w64_mingwthr_add_key_dtor+0x12>
6cd4b60d:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
6cd4b612:	eb a2                	jmp    6cd4b5b6 <____w64_mingwthr_add_key_dtor+0x12>

6cd4b614 <____w64_mingwthr_remove_key_dtor>:
6cd4b614:	55                   	push   %ebp
6cd4b615:	89 e5                	mov    %esp,%ebp
6cd4b617:	53                   	push   %ebx
6cd4b618:	83 ec 14             	sub    $0x14,%esp
6cd4b61b:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd4b61e:	a1 04 51 d5 6c       	mov    0x6cd55104,%eax
6cd4b623:	85 c0                	test   %eax,%eax
6cd4b625:	75 09                	jne    6cd4b630 <____w64_mingwthr_remove_key_dtor+0x1c>
6cd4b627:	31 c0                	xor    %eax,%eax
6cd4b629:	8b 5d fc             	mov    -0x4(%ebp),%ebx
6cd4b62c:	c9                   	leave
6cd4b62d:	c3                   	ret
6cd4b62e:	66 90                	xchg   %ax,%ax
6cd4b630:	c7 04 24 08 51 d5 6c 	movl   $0x6cd55108,(%esp)
6cd4b637:	e8 3c 48 00 00       	call   6cd4fe78 <_EnterCriticalSection@4>
6cd4b63c:	51                   	push   %ecx
6cd4b63d:	8b 15 20 51 d5 6c    	mov    0x6cd55120,%edx
6cd4b643:	85 d2                	test   %edx,%edx
6cd4b645:	74 18                	je     6cd4b65f <____w64_mingwthr_remove_key_dtor+0x4b>
6cd4b647:	8b 02                	mov    (%edx),%eax
6cd4b649:	39 d8                	cmp    %ebx,%eax
6cd4b64b:	75 0b                	jne    6cd4b658 <____w64_mingwthr_remove_key_dtor+0x44>
6cd4b64d:	eb 42                	jmp    6cd4b691 <____w64_mingwthr_remove_key_dtor+0x7d>
6cd4b64f:	90                   	nop
6cd4b650:	8b 08                	mov    (%eax),%ecx
6cd4b652:	39 d9                	cmp    %ebx,%ecx
6cd4b654:	74 1e                	je     6cd4b674 <____w64_mingwthr_remove_key_dtor+0x60>
6cd4b656:	89 c2                	mov    %eax,%edx
6cd4b658:	8b 42 08             	mov    0x8(%edx),%eax
6cd4b65b:	85 c0                	test   %eax,%eax
6cd4b65d:	75 f1                	jne    6cd4b650 <____w64_mingwthr_remove_key_dtor+0x3c>
6cd4b65f:	c7 04 24 08 51 d5 6c 	movl   $0x6cd55108,(%esp)
6cd4b666:	e8 25 48 00 00       	call   6cd4fe90 <_LeaveCriticalSection@4>
6cd4b66b:	52                   	push   %edx
6cd4b66c:	31 c0                	xor    %eax,%eax
6cd4b66e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
6cd4b671:	c9                   	leave
6cd4b672:	c3                   	ret
6cd4b673:	90                   	nop
6cd4b674:	8b 48 08             	mov    0x8(%eax),%ecx
6cd4b677:	89 4a 08             	mov    %ecx,0x8(%edx)
6cd4b67a:	89 04 24             	mov    %eax,(%esp)
6cd4b67d:	e8 da 46 00 00       	call   6cd4fd5c <_free>
6cd4b682:	c7 04 24 08 51 d5 6c 	movl   $0x6cd55108,(%esp)
6cd4b689:	e8 02 48 00 00       	call   6cd4fe90 <_LeaveCriticalSection@4>
6cd4b68e:	52                   	push   %edx
6cd4b68f:	eb db                	jmp    6cd4b66c <____w64_mingwthr_remove_key_dtor+0x58>
6cd4b691:	8b 42 08             	mov    0x8(%edx),%eax
6cd4b694:	a3 20 51 d5 6c       	mov    %eax,0x6cd55120
6cd4b699:	89 d0                	mov    %edx,%eax
6cd4b69b:	eb dd                	jmp    6cd4b67a <____w64_mingwthr_remove_key_dtor+0x66>
6cd4b69d:	8d 76 00             	lea    0x0(%esi),%esi

6cd4b6a0 <___mingw_TLScallback>:
6cd4b6a0:	55                   	push   %ebp
6cd4b6a1:	89 e5                	mov    %esp,%ebp
6cd4b6a3:	83 ec 18             	sub    $0x18,%esp
6cd4b6a6:	8b 45 0c             	mov    0xc(%ebp),%eax
6cd4b6a9:	83 f8 01             	cmp    $0x1,%eax
6cd4b6ac:	74 3e                	je     6cd4b6ec <___mingw_TLScallback+0x4c>
6cd4b6ae:	72 14                	jb     6cd4b6c4 <___mingw_TLScallback+0x24>
6cd4b6b0:	83 f8 03             	cmp    $0x3,%eax
6cd4b6b3:	75 05                	jne    6cd4b6ba <___mingw_TLScallback+0x1a>
6cd4b6b5:	e8 7a fe ff ff       	call   6cd4b534 <___main+0x24>
6cd4b6ba:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4b6bf:	c9                   	leave
6cd4b6c0:	c3                   	ret
6cd4b6c1:	8d 76 00             	lea    0x0(%esi),%esi
6cd4b6c4:	e8 6b fe ff ff       	call   6cd4b534 <___main+0x24>
6cd4b6c9:	a1 04 51 d5 6c       	mov    0x6cd55104,%eax
6cd4b6ce:	48                   	dec    %eax
6cd4b6cf:	75 e9                	jne    6cd4b6ba <___mingw_TLScallback+0x1a>
6cd4b6d1:	c7 05 04 51 d5 6c 00 	movl   $0x0,0x6cd55104
6cd4b6d8:	00 00 00 
6cd4b6db:	c7 04 24 08 51 d5 6c 	movl   $0x6cd55108,(%esp)
6cd4b6e2:	e8 b1 47 00 00       	call   6cd4fe98 <_DeleteCriticalSection@4>
6cd4b6e7:	50                   	push   %eax
6cd4b6e8:	eb d0                	jmp    6cd4b6ba <___mingw_TLScallback+0x1a>
6cd4b6ea:	66 90                	xchg   %ax,%ax
6cd4b6ec:	a1 04 51 d5 6c       	mov    0x6cd55104,%eax
6cd4b6f1:	85 c0                	test   %eax,%eax
6cd4b6f3:	74 13                	je     6cd4b708 <___mingw_TLScallback+0x68>
6cd4b6f5:	c7 05 04 51 d5 6c 01 	movl   $0x1,0x6cd55104
6cd4b6fc:	00 00 00 
6cd4b6ff:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4b704:	c9                   	leave
6cd4b705:	c3                   	ret
6cd4b706:	66 90                	xchg   %ax,%ax
6cd4b708:	c7 04 24 08 51 d5 6c 	movl   $0x6cd55108,(%esp)
6cd4b70f:	e8 8c 47 00 00       	call   6cd4fea0 <_InitializeCriticalSection@4>
6cd4b714:	52                   	push   %edx
6cd4b715:	eb de                	jmp    6cd4b6f5 <___mingw_TLScallback+0x55>
6cd4b717:	90                   	nop

6cd4b718 <___chkstk>:
6cd4b718:	51                   	push   %ecx
6cd4b719:	8d 4c 24 08          	lea    0x8(%esp),%ecx
6cd4b71d:	3d 00 10 00 00       	cmp    $0x1000,%eax
6cd4b722:	72 15                	jb     6cd4b739 <___chkstk+0x21>
6cd4b724:	81 e9 00 10 00 00    	sub    $0x1000,%ecx
6cd4b72a:	83 09 00             	orl    $0x0,(%ecx)
6cd4b72d:	2d 00 10 00 00       	sub    $0x1000,%eax
6cd4b732:	3d 00 10 00 00       	cmp    $0x1000,%eax
6cd4b737:	77 eb                	ja     6cd4b724 <___chkstk+0xc>
6cd4b739:	29 c1                	sub    %eax,%ecx
6cd4b73b:	83 09 00             	orl    $0x0,(%ecx)
6cd4b73e:	89 e0                	mov    %esp,%eax
6cd4b740:	89 cc                	mov    %ecx,%esp
6cd4b742:	8b 08                	mov    (%eax),%ecx
6cd4b744:	8b 40 04             	mov    0x4(%eax),%eax
6cd4b747:	50                   	push   %eax
6cd4b748:	c3                   	ret
6cd4b749:	90                   	nop
6cd4b74a:	90                   	nop
6cd4b74b:	90                   	nop

6cd4b74c <_open>:
6cd4b74c:	ff 25 cc 72 d5 6c    	jmp    *0x6cd572cc
6cd4b752:	90                   	nop
6cd4b753:	90                   	nop

6cd4b754 <___mingw_vsnprintf>:
6cd4b754:	56                   	push   %esi
6cd4b755:	53                   	push   %ebx
6cd4b756:	83 ec 24             	sub    $0x24,%esp
6cd4b759:	8b 5c 24 30          	mov    0x30(%esp),%ebx
6cd4b75d:	8b 74 24 34          	mov    0x34(%esp),%esi
6cd4b761:	8b 44 24 38          	mov    0x38(%esp),%eax
6cd4b765:	8b 54 24 3c          	mov    0x3c(%esp),%edx
6cd4b769:	85 f6                	test   %esi,%esi
6cd4b76b:	74 33                	je     6cd4b7a0 <___mingw_vsnprintf+0x4c>
6cd4b76d:	4e                   	dec    %esi
6cd4b76e:	89 54 24 10          	mov    %edx,0x10(%esp)
6cd4b772:	89 44 24 0c          	mov    %eax,0xc(%esp)
6cd4b776:	89 74 24 08          	mov    %esi,0x8(%esp)
6cd4b77a:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd4b77e:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
6cd4b785:	e8 9a 14 00 00       	call   6cd4cc24 <___mingw_pformat>
6cd4b78a:	89 c2                	mov    %eax,%edx
6cd4b78c:	39 f0                	cmp    %esi,%eax
6cd4b78e:	77 0c                	ja     6cd4b79c <___mingw_vsnprintf+0x48>
6cd4b790:	c6 04 13 00          	movb   $0x0,(%ebx,%edx,1)
6cd4b794:	83 c4 24             	add    $0x24,%esp
6cd4b797:	5b                   	pop    %ebx
6cd4b798:	5e                   	pop    %esi
6cd4b799:	c3                   	ret
6cd4b79a:	66 90                	xchg   %ax,%ax
6cd4b79c:	89 f2                	mov    %esi,%edx
6cd4b79e:	eb f0                	jmp    6cd4b790 <___mingw_vsnprintf+0x3c>
6cd4b7a0:	89 54 24 10          	mov    %edx,0x10(%esp)
6cd4b7a4:	89 44 24 0c          	mov    %eax,0xc(%esp)
6cd4b7a8:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4b7af:	00 
6cd4b7b0:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd4b7b4:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
6cd4b7bb:	e8 64 14 00 00       	call   6cd4cc24 <___mingw_pformat>
6cd4b7c0:	83 c4 24             	add    $0x24,%esp
6cd4b7c3:	5b                   	pop    %ebx
6cd4b7c4:	5e                   	pop    %esi
6cd4b7c5:	c3                   	ret
6cd4b7c6:	90                   	nop
6cd4b7c7:	90                   	nop
6cd4b7c8:	57                   	push   %edi
6cd4b7c9:	56                   	push   %esi
6cd4b7ca:	53                   	push   %ebx
6cd4b7cb:	83 ec 40             	sub    $0x40,%esp
6cd4b7ce:	89 c2                	mov    %eax,%edx
6cd4b7d0:	8d 5c 24 20          	lea    0x20(%esp),%ebx
6cd4b7d4:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4b7d9:	89 df                	mov    %ebx,%edi
6cd4b7db:	8d 74 24 50          	lea    0x50(%esp),%esi
6cd4b7df:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
6cd4b7e1:	db 6c 24 20          	fldt   0x20(%esp)
6cd4b7e5:	d9 e5                	fxam
6cd4b7e7:	9b df e0             	fstsw  %ax
6cd4b7ea:	dd d8                	fstp   %st(0)
6cd4b7ec:	0f b7 c0             	movzwl %ax,%eax
6cd4b7ef:	f6 c4 01             	test   $0x1,%ah
6cd4b7f2:	74 18                	je     6cd4b80c <___mingw_vsnprintf+0xb8>
6cd4b7f4:	f6 c4 04             	test   $0x4,%ah
6cd4b7f7:	0f 84 8b 00 00 00    	je     6cd4b888 <___mingw_vsnprintf+0x134>
6cd4b7fd:	c7 44 24 3c 03 00 00 	movl   $0x3,0x3c(%esp)
6cd4b804:	00 
6cd4b805:	0f bf 44 24 28       	movswl 0x28(%esp),%eax
6cd4b80a:	eb 14                	jmp    6cd4b820 <___mingw_vsnprintf+0xcc>
6cd4b80c:	f6 c4 04             	test   $0x4,%ah
6cd4b80f:	75 5b                	jne    6cd4b86c <___mingw_vsnprintf+0x118>
6cd4b811:	c7 44 24 3c 00 00 00 	movl   $0x0,0x3c(%esp)
6cd4b818:	00 
6cd4b819:	0f bf 44 24 28       	movswl 0x28(%esp),%eax
6cd4b81e:	31 c9                	xor    %ecx,%ecx
6cd4b820:	25 00 80 00 00       	and    $0x8000,%eax
6cd4b825:	8b 74 24 68          	mov    0x68(%esp),%esi
6cd4b829:	89 06                	mov    %eax,(%esi)
6cd4b82b:	8d 44 24 38          	lea    0x38(%esp),%eax
6cd4b82f:	89 44 24 1c          	mov    %eax,0x1c(%esp)
6cd4b833:	8b 44 24 64          	mov    0x64(%esp),%eax
6cd4b837:	89 44 24 18          	mov    %eax,0x18(%esp)
6cd4b83b:	8b 44 24 60          	mov    0x60(%esp),%eax
6cd4b83f:	89 44 24 14          	mov    %eax,0x14(%esp)
6cd4b843:	89 54 24 10          	mov    %edx,0x10(%esp)
6cd4b847:	8d 44 24 3c          	lea    0x3c(%esp),%eax
6cd4b84b:	89 44 24 0c          	mov    %eax,0xc(%esp)
6cd4b84f:	89 5c 24 08          	mov    %ebx,0x8(%esp)
6cd4b853:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd4b857:	c7 04 24 e8 10 d5 6c 	movl   $0x6cd510e8,(%esp)
6cd4b85e:	e8 89 1c 00 00       	call   6cd4d4ec <___gdtoa>
6cd4b863:	83 c4 40             	add    $0x40,%esp
6cd4b866:	5b                   	pop    %ebx
6cd4b867:	5e                   	pop    %esi
6cd4b868:	5f                   	pop    %edi
6cd4b869:	c3                   	ret
6cd4b86a:	66 90                	xchg   %ax,%ax
6cd4b86c:	f6 c4 40             	test   $0x40,%ah
6cd4b86f:	74 27                	je     6cd4b898 <___mingw_vsnprintf+0x144>
6cd4b871:	c7 44 24 3c 02 00 00 	movl   $0x2,0x3c(%esp)
6cd4b878:	00 
6cd4b879:	0f bf 44 24 28       	movswl 0x28(%esp),%eax
6cd4b87e:	b9 c3 bf ff ff       	mov    $0xffffbfc3,%ecx
6cd4b883:	eb 9b                	jmp    6cd4b820 <___mingw_vsnprintf+0xcc>
6cd4b885:	8d 76 00             	lea    0x0(%esi),%esi
6cd4b888:	c7 44 24 3c 04 00 00 	movl   $0x4,0x3c(%esp)
6cd4b88f:	00 
6cd4b890:	31 c9                	xor    %ecx,%ecx
6cd4b892:	31 c0                	xor    %eax,%eax
6cd4b894:	eb 8f                	jmp    6cd4b825 <___mingw_vsnprintf+0xd1>
6cd4b896:	66 90                	xchg   %ax,%ax
6cd4b898:	c7 44 24 3c 01 00 00 	movl   $0x1,0x3c(%esp)
6cd4b89f:	00 
6cd4b8a0:	0f bf 44 24 28       	movswl 0x28(%esp),%eax
6cd4b8a5:	89 c1                	mov    %eax,%ecx
6cd4b8a7:	81 e1 ff 7f 00 00    	and    $0x7fff,%ecx
6cd4b8ad:	81 e9 3e 40 00 00    	sub    $0x403e,%ecx
6cd4b8b3:	e9 68 ff ff ff       	jmp    6cd4b820 <___mingw_vsnprintf+0xcc>
6cd4b8b8:	53                   	push   %ebx
6cd4b8b9:	83 ec 28             	sub    $0x28,%esp
6cd4b8bc:	8b 4a 04             	mov    0x4(%edx),%ecx
6cd4b8bf:	f6 c5 20             	test   $0x20,%ch
6cd4b8c2:	75 08                	jne    6cd4b8cc <___mingw_vsnprintf+0x178>
6cd4b8c4:	8b 5a 18             	mov    0x18(%edx),%ebx
6cd4b8c7:	39 5a 1c             	cmp    %ebx,0x1c(%edx)
6cd4b8ca:	7e 10                	jle    6cd4b8dc <___mingw_vsnprintf+0x188>
6cd4b8cc:	80 e5 10             	and    $0x10,%ch
6cd4b8cf:	75 17                	jne    6cd4b8e8 <___mingw_vsnprintf+0x194>
6cd4b8d1:	8b 1a                	mov    (%edx),%ebx
6cd4b8d3:	8b 4a 18             	mov    0x18(%edx),%ecx
6cd4b8d6:	88 04 0b             	mov    %al,(%ebx,%ecx,1)
6cd4b8d9:	8b 5a 18             	mov    0x18(%edx),%ebx
6cd4b8dc:	43                   	inc    %ebx
6cd4b8dd:	89 5a 18             	mov    %ebx,0x18(%edx)
6cd4b8e0:	83 c4 28             	add    $0x28,%esp
6cd4b8e3:	5b                   	pop    %ebx
6cd4b8e4:	c3                   	ret
6cd4b8e5:	8d 76 00             	lea    0x0(%esi),%esi
6cd4b8e8:	8b 0a                	mov    (%edx),%ecx
6cd4b8ea:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd4b8ee:	89 04 24             	mov    %eax,(%esp)
6cd4b8f1:	89 54 24 1c          	mov    %edx,0x1c(%esp)
6cd4b8f5:	e8 22 45 00 00       	call   6cd4fe1c <_fputc>
6cd4b8fa:	8b 54 24 1c          	mov    0x1c(%esp),%edx
6cd4b8fe:	8b 5a 18             	mov    0x18(%edx),%ebx
6cd4b901:	43                   	inc    %ebx
6cd4b902:	89 5a 18             	mov    %ebx,0x18(%edx)
6cd4b905:	83 c4 28             	add    $0x28,%esp
6cd4b908:	5b                   	pop    %ebx
6cd4b909:	c3                   	ret
6cd4b90a:	66 90                	xchg   %ax,%ax
6cd4b90c:	55                   	push   %ebp
6cd4b90d:	57                   	push   %edi
6cd4b90e:	56                   	push   %esi
6cd4b90f:	53                   	push   %ebx
6cd4b910:	83 ec 4c             	sub    $0x4c,%esp
6cd4b913:	89 44 24 18          	mov    %eax,0x18(%esp)
6cd4b917:	89 d6                	mov    %edx,%esi
6cd4b919:	89 cb                	mov    %ecx,%ebx
6cd4b91b:	8d 44 24 3c          	lea    0x3c(%esp),%eax
6cd4b91f:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4b923:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd4b92a:	00 
6cd4b92b:	8d 6c 24 2c          	lea    0x2c(%esp),%ebp
6cd4b92f:	89 2c 24             	mov    %ebp,(%esp)
6cd4b932:	e8 41 30 00 00       	call   6cd4e978 <_wcrtomb>
6cd4b937:	8b 43 0c             	mov    0xc(%ebx),%eax
6cd4b93a:	85 c0                	test   %eax,%eax
6cd4b93c:	78 08                	js     6cd4b946 <___mingw_vsnprintf+0x1f2>
6cd4b93e:	39 c6                	cmp    %eax,%esi
6cd4b940:	0f 8f a6 00 00 00    	jg     6cd4b9ec <___mingw_vsnprintf+0x298>
6cd4b946:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4b949:	39 c6                	cmp    %eax,%esi
6cd4b94b:	0f 8d 8f 00 00 00    	jge    6cd4b9e0 <___mingw_vsnprintf+0x28c>
6cd4b951:	29 f0                	sub    %esi,%eax
6cd4b953:	89 43 08             	mov    %eax,0x8(%ebx)
6cd4b956:	85 c0                	test   %eax,%eax
6cd4b958:	7e 0a                	jle    6cd4b964 <___mingw_vsnprintf+0x210>
6cd4b95a:	f6 43 05 04          	testb  $0x4,0x5(%ebx)
6cd4b95e:	0f 84 90 00 00 00    	je     6cd4b9f4 <___mingw_vsnprintf+0x2a0>
6cd4b964:	89 f7                	mov    %esi,%edi
6cd4b966:	89 5c 24 1c          	mov    %ebx,0x1c(%esp)
6cd4b96a:	85 ff                	test   %edi,%edi
6cd4b96c:	7e 46                	jle    6cd4b9b4 <___mingw_vsnprintf+0x260>
6cd4b96e:	8d 54 24 3c          	lea    0x3c(%esp),%edx
6cd4b972:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4b976:	8b 54 24 18          	mov    0x18(%esp),%edx
6cd4b97a:	0f b7 02             	movzwl (%edx),%eax
6cd4b97d:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4b981:	89 2c 24             	mov    %ebp,(%esp)
6cd4b984:	e8 ef 2f 00 00       	call   6cd4e978 <_wcrtomb>
6cd4b989:	89 c3                	mov    %eax,%ebx
6cd4b98b:	85 c0                	test   %eax,%eax
6cd4b98d:	7e 25                	jle    6cd4b9b4 <___mingw_vsnprintf+0x260>
6cd4b98f:	31 f6                	xor    %esi,%esi
6cd4b991:	0f be 44 35 00       	movsbl 0x0(%ebp,%esi,1),%eax
6cd4b996:	8b 54 24 1c          	mov    0x1c(%esp),%edx
6cd4b99a:	e8 19 ff ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4b99f:	46                   	inc    %esi
6cd4b9a0:	89 d8                	mov    %ebx,%eax
6cd4b9a2:	29 f0                	sub    %esi,%eax
6cd4b9a4:	85 c0                	test   %eax,%eax
6cd4b9a6:	7f e9                	jg     6cd4b991 <___mingw_vsnprintf+0x23d>
6cd4b9a8:	83 44 24 18 02       	addl   $0x2,0x18(%esp)
6cd4b9ad:	4f                   	dec    %edi
6cd4b9ae:	85 ff                	test   %edi,%edi
6cd4b9b0:	7f bc                	jg     6cd4b96e <___mingw_vsnprintf+0x21a>
6cd4b9b2:	66 90                	xchg   %ax,%ax
6cd4b9b4:	8b 5c 24 1c          	mov    0x1c(%esp),%ebx
6cd4b9b8:	eb 0e                	jmp    6cd4b9c8 <___mingw_vsnprintf+0x274>
6cd4b9ba:	66 90                	xchg   %ax,%ax
6cd4b9bc:	89 da                	mov    %ebx,%edx
6cd4b9be:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4b9c3:	e8 f0 fe ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4b9c8:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4b9cb:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4b9ce:	89 53 08             	mov    %edx,0x8(%ebx)
6cd4b9d1:	85 c0                	test   %eax,%eax
6cd4b9d3:	7f e7                	jg     6cd4b9bc <___mingw_vsnprintf+0x268>
6cd4b9d5:	83 c4 4c             	add    $0x4c,%esp
6cd4b9d8:	5b                   	pop    %ebx
6cd4b9d9:	5e                   	pop    %esi
6cd4b9da:	5f                   	pop    %edi
6cd4b9db:	5d                   	pop    %ebp
6cd4b9dc:	c3                   	ret
6cd4b9dd:	8d 76 00             	lea    0x0(%esi),%esi
6cd4b9e0:	c7 43 08 ff ff ff ff 	movl   $0xffffffff,0x8(%ebx)
6cd4b9e7:	e9 78 ff ff ff       	jmp    6cd4b964 <___mingw_vsnprintf+0x210>
6cd4b9ec:	89 c6                	mov    %eax,%esi
6cd4b9ee:	e9 53 ff ff ff       	jmp    6cd4b946 <___mingw_vsnprintf+0x1f2>
6cd4b9f3:	90                   	nop
6cd4b9f4:	48                   	dec    %eax
6cd4b9f5:	89 43 08             	mov    %eax,0x8(%ebx)
6cd4b9f8:	89 da                	mov    %ebx,%edx
6cd4b9fa:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4b9ff:	e8 b4 fe ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4ba04:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4ba07:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4ba0a:	89 53 08             	mov    %edx,0x8(%ebx)
6cd4ba0d:	85 c0                	test   %eax,%eax
6cd4ba0f:	75 e7                	jne    6cd4b9f8 <___mingw_vsnprintf+0x2a4>
6cd4ba11:	e9 4e ff ff ff       	jmp    6cd4b964 <___mingw_vsnprintf+0x210>
6cd4ba16:	66 90                	xchg   %ax,%ax
6cd4ba18:	55                   	push   %ebp
6cd4ba19:	57                   	push   %edi
6cd4ba1a:	56                   	push   %esi
6cd4ba1b:	53                   	push   %ebx
6cd4ba1c:	83 ec 0c             	sub    $0xc,%esp
6cd4ba1f:	89 c3                	mov    %eax,%ebx
6cd4ba21:	89 d5                	mov    %edx,%ebp
6cd4ba23:	89 ce                	mov    %ecx,%esi
6cd4ba25:	8b 41 0c             	mov    0xc(%ecx),%eax
6cd4ba28:	85 c0                	test   %eax,%eax
6cd4ba2a:	78 04                	js     6cd4ba30 <___mingw_vsnprintf+0x2dc>
6cd4ba2c:	39 c2                	cmp    %eax,%edx
6cd4ba2e:	7f 6c                	jg     6cd4ba9c <___mingw_vsnprintf+0x348>
6cd4ba30:	8b 46 08             	mov    0x8(%esi),%eax
6cd4ba33:	39 c5                	cmp    %eax,%ebp
6cd4ba35:	7d 59                	jge    6cd4ba90 <___mingw_vsnprintf+0x33c>
6cd4ba37:	29 e8                	sub    %ebp,%eax
6cd4ba39:	89 46 08             	mov    %eax,0x8(%esi)
6cd4ba3c:	85 c0                	test   %eax,%eax
6cd4ba3e:	7e 06                	jle    6cd4ba46 <___mingw_vsnprintf+0x2f2>
6cd4ba40:	f6 46 05 04          	testb  $0x4,0x5(%esi)
6cd4ba44:	74 5a                	je     6cd4baa0 <___mingw_vsnprintf+0x34c>
6cd4ba46:	85 ed                	test   %ebp,%ebp
6cd4ba48:	74 2e                	je     6cd4ba78 <___mingw_vsnprintf+0x324>
6cd4ba4a:	31 ff                	xor    %edi,%edi
6cd4ba4c:	0f be 04 3b          	movsbl (%ebx,%edi,1),%eax
6cd4ba50:	89 f2                	mov    %esi,%edx
6cd4ba52:	e8 61 fe ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4ba57:	47                   	inc    %edi
6cd4ba58:	39 ef                	cmp    %ebp,%edi
6cd4ba5a:	75 f0                	jne    6cd4ba4c <___mingw_vsnprintf+0x2f8>
6cd4ba5c:	8b 46 08             	mov    0x8(%esi),%eax
6cd4ba5f:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4ba62:	89 56 08             	mov    %edx,0x8(%esi)
6cd4ba65:	85 c0                	test   %eax,%eax
6cd4ba67:	7e 1c                	jle    6cd4ba85 <___mingw_vsnprintf+0x331>
6cd4ba69:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ba6c:	89 f2                	mov    %esi,%edx
6cd4ba6e:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4ba73:	e8 40 fe ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4ba78:	8b 46 08             	mov    0x8(%esi),%eax
6cd4ba7b:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4ba7e:	89 56 08             	mov    %edx,0x8(%esi)
6cd4ba81:	85 c0                	test   %eax,%eax
6cd4ba83:	7f e7                	jg     6cd4ba6c <___mingw_vsnprintf+0x318>
6cd4ba85:	83 c4 0c             	add    $0xc,%esp
6cd4ba88:	5b                   	pop    %ebx
6cd4ba89:	5e                   	pop    %esi
6cd4ba8a:	5f                   	pop    %edi
6cd4ba8b:	5d                   	pop    %ebp
6cd4ba8c:	c3                   	ret
6cd4ba8d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ba90:	c7 46 08 ff ff ff ff 	movl   $0xffffffff,0x8(%esi)
6cd4ba97:	eb ad                	jmp    6cd4ba46 <___mingw_vsnprintf+0x2f2>
6cd4ba99:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ba9c:	89 c5                	mov    %eax,%ebp
6cd4ba9e:	eb 90                	jmp    6cd4ba30 <___mingw_vsnprintf+0x2dc>
6cd4baa0:	48                   	dec    %eax
6cd4baa1:	89 46 08             	mov    %eax,0x8(%esi)
6cd4baa4:	89 f2                	mov    %esi,%edx
6cd4baa6:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4baab:	e8 08 fe ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4bab0:	8b 46 08             	mov    0x8(%esi),%eax
6cd4bab3:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4bab6:	89 56 08             	mov    %edx,0x8(%esi)
6cd4bab9:	85 c0                	test   %eax,%eax
6cd4babb:	75 e7                	jne    6cd4baa4 <___mingw_vsnprintf+0x350>
6cd4babd:	eb 87                	jmp    6cd4ba46 <___mingw_vsnprintf+0x2f2>
6cd4babf:	90                   	nop
6cd4bac0:	55                   	push   %ebp
6cd4bac1:	57                   	push   %edi
6cd4bac2:	56                   	push   %esi
6cd4bac3:	53                   	push   %ebx
6cd4bac4:	83 ec 1c             	sub    $0x1c,%esp
6cd4bac7:	c7 41 0c ff ff ff ff 	movl   $0xffffffff,0xc(%ecx)
6cd4bace:	85 c0                	test   %eax,%eax
6cd4bad0:	74 3a                	je     6cd4bb0c <___mingw_vsnprintf+0x3b8>
6cd4bad2:	c6 44 24 0c 2d       	movb   $0x2d,0xc(%esp)
6cd4bad7:	8b 69 04             	mov    0x4(%ecx),%ebp
6cd4bada:	8d 7c 24 0d          	lea    0xd(%esp),%edi
6cd4bade:	8d 44 24 0c          	lea    0xc(%esp),%eax
6cd4bae2:	83 e5 20             	and    $0x20,%ebp
6cd4bae5:	31 f6                	xor    %esi,%esi
6cd4bae7:	8a 1c 32             	mov    (%edx,%esi,1),%bl
6cd4baea:	83 e3 df             	and    $0xffffffdf,%ebx
6cd4baed:	09 eb                	or     %ebp,%ebx
6cd4baef:	88 1c 37             	mov    %bl,(%edi,%esi,1)
6cd4baf2:	46                   	inc    %esi
6cd4baf3:	83 fe 03             	cmp    $0x3,%esi
6cd4baf6:	75 ef                	jne    6cd4bae7 <___mingw_vsnprintf+0x393>
6cd4baf8:	8d 57 03             	lea    0x3(%edi),%edx
6cd4bafb:	29 c2                	sub    %eax,%edx
6cd4bafd:	e8 16 ff ff ff       	call   6cd4ba18 <___mingw_vsnprintf+0x2c4>
6cd4bb02:	83 c4 1c             	add    $0x1c,%esp
6cd4bb05:	5b                   	pop    %ebx
6cd4bb06:	5e                   	pop    %esi
6cd4bb07:	5f                   	pop    %edi
6cd4bb08:	5d                   	pop    %ebp
6cd4bb09:	c3                   	ret
6cd4bb0a:	66 90                	xchg   %ax,%ax
6cd4bb0c:	8b 69 04             	mov    0x4(%ecx),%ebp
6cd4bb0f:	f7 c5 00 01 00 00    	test   $0x100,%ebp
6cd4bb15:	74 11                	je     6cd4bb28 <___mingw_vsnprintf+0x3d4>
6cd4bb17:	c6 44 24 0c 2b       	movb   $0x2b,0xc(%esp)
6cd4bb1c:	8d 7c 24 0d          	lea    0xd(%esp),%edi
6cd4bb20:	8d 44 24 0c          	lea    0xc(%esp),%eax
6cd4bb24:	eb bc                	jmp    6cd4bae2 <___mingw_vsnprintf+0x38e>
6cd4bb26:	66 90                	xchg   %ax,%ax
6cd4bb28:	f7 c5 40 00 00 00    	test   $0x40,%ebp
6cd4bb2e:	74 10                	je     6cd4bb40 <___mingw_vsnprintf+0x3ec>
6cd4bb30:	c6 44 24 0c 20       	movb   $0x20,0xc(%esp)
6cd4bb35:	8d 7c 24 0d          	lea    0xd(%esp),%edi
6cd4bb39:	8d 44 24 0c          	lea    0xc(%esp),%eax
6cd4bb3d:	eb a3                	jmp    6cd4bae2 <___mingw_vsnprintf+0x38e>
6cd4bb3f:	90                   	nop
6cd4bb40:	8d 44 24 0c          	lea    0xc(%esp),%eax
6cd4bb44:	89 c7                	mov    %eax,%edi
6cd4bb46:	eb 9a                	jmp    6cd4bae2 <___mingw_vsnprintf+0x38e>
6cd4bb48:	55                   	push   %ebp
6cd4bb49:	89 e5                	mov    %esp,%ebp
6cd4bb4b:	57                   	push   %edi
6cd4bb4c:	56                   	push   %esi
6cd4bb4d:	53                   	push   %ebx
6cd4bb4e:	83 ec 2c             	sub    $0x2c,%esp
6cd4bb51:	89 45 d8             	mov    %eax,-0x28(%ebp)
6cd4bb54:	89 55 dc             	mov    %edx,-0x24(%ebp)
6cd4bb57:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
6cd4bb5a:	89 c3                	mov    %eax,%ebx
6cd4bb5c:	89 d6                	mov    %edx,%esi
6cd4bb5e:	8b 51 0c             	mov    0xc(%ecx),%edx
6cd4bb61:	89 d0                	mov    %edx,%eax
6cd4bb63:	85 d2                	test   %edx,%edx
6cd4bb65:	0f 88 b9 01 00 00    	js     6cd4bd24 <___mingw_vsnprintf+0x5d0>
6cd4bb6b:	8b 7d e4             	mov    -0x1c(%ebp),%edi
6cd4bb6e:	8b 4f 08             	mov    0x8(%edi),%ecx
6cd4bb71:	83 c0 17             	add    $0x17,%eax
6cd4bb74:	39 c8                	cmp    %ecx,%eax
6cd4bb76:	7d 02                	jge    6cd4bb7a <___mingw_vsnprintf+0x426>
6cd4bb78:	89 c8                	mov    %ecx,%eax
6cd4bb7a:	83 c0 1e             	add    $0x1e,%eax
6cd4bb7d:	83 e0 f0             	and    $0xfffffff0,%eax
6cd4bb80:	e8 93 fb ff ff       	call   6cd4b718 <___chkstk>
6cd4bb85:	8d 44 24 1f          	lea    0x1f(%esp),%eax
6cd4bb89:	83 e0 f0             	and    $0xfffffff0,%eax
6cd4bb8c:	89 45 e0             	mov    %eax,-0x20(%ebp)
6cd4bb8f:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
6cd4bb92:	8b 41 04             	mov    0x4(%ecx),%eax
6cd4bb95:	a8 80                	test   $0x80,%al
6cd4bb97:	74 13                	je     6cd4bbac <___mingw_vsnprintf+0x458>
6cd4bb99:	8b 7d dc             	mov    -0x24(%ebp),%edi
6cd4bb9c:	85 ff                	test   %edi,%edi
6cd4bb9e:	0f 88 d0 01 00 00    	js     6cd4bd74 <___mingw_vsnprintf+0x620>
6cd4bba4:	24 7f                	and    $0x7f,%al
6cd4bba6:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
6cd4bba9:	89 41 04             	mov    %eax,0x4(%ecx)
6cd4bbac:	8b 7d dc             	mov    -0x24(%ebp),%edi
6cd4bbaf:	0b 7d d8             	or     -0x28(%ebp),%edi
6cd4bbb2:	0f 84 ef 01 00 00    	je     6cd4bda7 <___mingw_vsnprintf+0x653>
6cd4bbb8:	8b 7d e0             	mov    -0x20(%ebp),%edi
6cd4bbbb:	90                   	nop
6cd4bbbc:	c7 44 24 08 0a 00 00 	movl   $0xa,0x8(%esp)
6cd4bbc3:	00 
6cd4bbc4:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd4bbcb:	00 
6cd4bbcc:	89 1c 24             	mov    %ebx,(%esp)
6cd4bbcf:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4bbd3:	e8 f8 42 00 00       	call   6cd4fed0 <___umoddi3>
6cd4bbd8:	83 c0 30             	add    $0x30,%eax
6cd4bbdb:	88 07                	mov    %al,(%edi)
6cd4bbdd:	47                   	inc    %edi
6cd4bbde:	c7 44 24 08 0a 00 00 	movl   $0xa,0x8(%esp)
6cd4bbe5:	00 
6cd4bbe6:	c7 44 24 0c 00 00 00 	movl   $0x0,0xc(%esp)
6cd4bbed:	00 
6cd4bbee:	89 1c 24             	mov    %ebx,(%esp)
6cd4bbf1:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4bbf5:	e8 fa 43 00 00       	call   6cd4fff4 <___udivdi3>
6cd4bbfa:	89 c3                	mov    %eax,%ebx
6cd4bbfc:	89 d6                	mov    %edx,%esi
6cd4bbfe:	89 d0                	mov    %edx,%eax
6cd4bc00:	09 d8                	or     %ebx,%eax
6cd4bc02:	75 b8                	jne    6cd4bbbc <___mingw_vsnprintf+0x468>
6cd4bc04:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
6cd4bc07:	8b 51 0c             	mov    0xc(%ecx),%edx
6cd4bc0a:	85 d2                	test   %edx,%edx
6cd4bc0c:	7e 19                	jle    6cd4bc27 <___mingw_vsnprintf+0x4d3>
6cd4bc0e:	03 55 e0             	add    -0x20(%ebp),%edx
6cd4bc11:	29 fa                	sub    %edi,%edx
6cd4bc13:	85 d2                	test   %edx,%edx
6cd4bc15:	7e 10                	jle    6cd4bc27 <___mingw_vsnprintf+0x4d3>
6cd4bc17:	31 c0                	xor    %eax,%eax
6cd4bc19:	8d 76 00             	lea    0x0(%esi),%esi
6cd4bc1c:	c6 04 07 30          	movb   $0x30,(%edi,%eax,1)
6cd4bc20:	40                   	inc    %eax
6cd4bc21:	39 d0                	cmp    %edx,%eax
6cd4bc23:	75 f7                	jne    6cd4bc1c <___mingw_vsnprintf+0x4c8>
6cd4bc25:	01 c7                	add    %eax,%edi
6cd4bc27:	3b 7d e0             	cmp    -0x20(%ebp),%edi
6cd4bc2a:	0f 84 60 01 00 00    	je     6cd4bd90 <___mingw_vsnprintf+0x63c>
6cd4bc30:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd4bc33:	8b 50 08             	mov    0x8(%eax),%edx
6cd4bc36:	85 d2                	test   %edx,%edx
6cd4bc38:	0f 8e d2 00 00 00    	jle    6cd4bd10 <___mingw_vsnprintf+0x5bc>
6cd4bc3e:	03 55 e0             	add    -0x20(%ebp),%edx
6cd4bc41:	29 fa                	sub    %edi,%edx
6cd4bc43:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
6cd4bc46:	89 51 08             	mov    %edx,0x8(%ecx)
6cd4bc49:	85 d2                	test   %edx,%edx
6cd4bc4b:	0f 8e 37 01 00 00    	jle    6cd4bd88 <___mingw_vsnprintf+0x634>
6cd4bc51:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
6cd4bc54:	8b 43 04             	mov    0x4(%ebx),%eax
6cd4bc57:	a9 c0 01 00 00       	test   $0x1c0,%eax
6cd4bc5c:	74 04                	je     6cd4bc62 <___mingw_vsnprintf+0x50e>
6cd4bc5e:	4a                   	dec    %edx
6cd4bc5f:	89 53 08             	mov    %edx,0x8(%ebx)
6cd4bc62:	8b 55 e4             	mov    -0x1c(%ebp),%edx
6cd4bc65:	8b 52 0c             	mov    0xc(%edx),%edx
6cd4bc68:	85 d2                	test   %edx,%edx
6cd4bc6a:	0f 88 bc 00 00 00    	js     6cd4bd2c <___mingw_vsnprintf+0x5d8>
6cd4bc70:	f6 c4 04             	test   $0x4,%ah
6cd4bc73:	75 32                	jne    6cd4bca7 <___mingw_vsnprintf+0x553>
6cd4bc75:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
6cd4bc78:	8b 51 08             	mov    0x8(%ecx),%edx
6cd4bc7b:	8d 4a ff             	lea    -0x1(%edx),%ecx
6cd4bc7e:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
6cd4bc81:	89 4b 08             	mov    %ecx,0x8(%ebx)
6cd4bc84:	85 d2                	test   %edx,%edx
6cd4bc86:	7e 1f                	jle    6cd4bca7 <___mingw_vsnprintf+0x553>
6cd4bc88:	89 da                	mov    %ebx,%edx
6cd4bc8a:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4bc8f:	e8 24 fc ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4bc94:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4bc97:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4bc9a:	89 53 08             	mov    %edx,0x8(%ebx)
6cd4bc9d:	85 c0                	test   %eax,%eax
6cd4bc9f:	7f e7                	jg     6cd4bc88 <___mingw_vsnprintf+0x534>
6cd4bca1:	8b 55 e4             	mov    -0x1c(%ebp),%edx
6cd4bca4:	8b 42 04             	mov    0x4(%edx),%eax
6cd4bca7:	a8 80                	test   $0x80,%al
6cd4bca9:	74 59                	je     6cd4bd04 <___mingw_vsnprintf+0x5b0>
6cd4bcab:	c6 07 2d             	movb   $0x2d,(%edi)
6cd4bcae:	47                   	inc    %edi
6cd4bcaf:	39 7d e0             	cmp    %edi,-0x20(%ebp)
6cd4bcb2:	73 17                	jae    6cd4bccb <___mingw_vsnprintf+0x577>
6cd4bcb4:	8b 75 e4             	mov    -0x1c(%ebp),%esi
6cd4bcb7:	8b 5d e0             	mov    -0x20(%ebp),%ebx
6cd4bcba:	66 90                	xchg   %ax,%ax
6cd4bcbc:	4f                   	dec    %edi
6cd4bcbd:	0f be 07             	movsbl (%edi),%eax
6cd4bcc0:	89 f2                	mov    %esi,%edx
6cd4bcc2:	e8 f1 fb ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4bcc7:	39 fb                	cmp    %edi,%ebx
6cd4bcc9:	72 f1                	jb     6cd4bcbc <___mingw_vsnprintf+0x568>
6cd4bccb:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
6cd4bcce:	8b 41 08             	mov    0x8(%ecx),%eax
6cd4bcd1:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4bcd4:	89 51 08             	mov    %edx,0x8(%ecx)
6cd4bcd7:	85 c0                	test   %eax,%eax
6cd4bcd9:	7e 1e                	jle    6cd4bcf9 <___mingw_vsnprintf+0x5a5>
6cd4bcdb:	89 cb                	mov    %ecx,%ebx
6cd4bcdd:	8d 76 00             	lea    0x0(%esi),%esi
6cd4bce0:	89 da                	mov    %ebx,%edx
6cd4bce2:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4bce7:	e8 cc fb ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4bcec:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4bcef:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4bcf2:	89 53 08             	mov    %edx,0x8(%ebx)
6cd4bcf5:	85 c0                	test   %eax,%eax
6cd4bcf7:	7f e7                	jg     6cd4bce0 <___mingw_vsnprintf+0x58c>
6cd4bcf9:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4bcfc:	5b                   	pop    %ebx
6cd4bcfd:	5e                   	pop    %esi
6cd4bcfe:	5f                   	pop    %edi
6cd4bcff:	c9                   	leave
6cd4bd00:	c3                   	ret
6cd4bd01:	8d 76 00             	lea    0x0(%esi),%esi
6cd4bd04:	f6 c4 01             	test   $0x1,%ah
6cd4bd07:	74 0f                	je     6cd4bd18 <___mingw_vsnprintf+0x5c4>
6cd4bd09:	c6 07 2b             	movb   $0x2b,(%edi)
6cd4bd0c:	47                   	inc    %edi
6cd4bd0d:	eb a0                	jmp    6cd4bcaf <___mingw_vsnprintf+0x55b>
6cd4bd0f:	90                   	nop
6cd4bd10:	8b 40 04             	mov    0x4(%eax),%eax
6cd4bd13:	eb 92                	jmp    6cd4bca7 <___mingw_vsnprintf+0x553>
6cd4bd15:	8d 76 00             	lea    0x0(%esi),%esi
6cd4bd18:	a8 40                	test   $0x40,%al
6cd4bd1a:	74 93                	je     6cd4bcaf <___mingw_vsnprintf+0x55b>
6cd4bd1c:	c6 07 20             	movb   $0x20,(%edi)
6cd4bd1f:	47                   	inc    %edi
6cd4bd20:	eb 8d                	jmp    6cd4bcaf <___mingw_vsnprintf+0x55b>
6cd4bd22:	66 90                	xchg   %ax,%ax
6cd4bd24:	31 c0                	xor    %eax,%eax
6cd4bd26:	e9 40 fe ff ff       	jmp    6cd4bb6b <___mingw_vsnprintf+0x417>
6cd4bd2b:	90                   	nop
6cd4bd2c:	89 c2                	mov    %eax,%edx
6cd4bd2e:	81 e2 00 06 00 00    	and    $0x600,%edx
6cd4bd34:	81 fa 00 02 00 00    	cmp    $0x200,%edx
6cd4bd3a:	0f 85 30 ff ff ff    	jne    6cd4bc70 <___mingw_vsnprintf+0x51c>
6cd4bd40:	8b 4d e4             	mov    -0x1c(%ebp),%ecx
6cd4bd43:	8b 51 08             	mov    0x8(%ecx),%edx
6cd4bd46:	8d 4a ff             	lea    -0x1(%edx),%ecx
6cd4bd49:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
6cd4bd4c:	89 4b 08             	mov    %ecx,0x8(%ebx)
6cd4bd4f:	85 d2                	test   %edx,%edx
6cd4bd51:	0f 8e 50 ff ff ff    	jle    6cd4bca7 <___mingw_vsnprintf+0x553>
6cd4bd57:	89 da                	mov    %ebx,%edx
6cd4bd59:	8d 76 00             	lea    0x0(%esi),%esi
6cd4bd5c:	c6 07 30             	movb   $0x30,(%edi)
6cd4bd5f:	47                   	inc    %edi
6cd4bd60:	8b 42 08             	mov    0x8(%edx),%eax
6cd4bd63:	8d 48 ff             	lea    -0x1(%eax),%ecx
6cd4bd66:	89 4a 08             	mov    %ecx,0x8(%edx)
6cd4bd69:	85 c0                	test   %eax,%eax
6cd4bd6b:	7f ef                	jg     6cd4bd5c <___mingw_vsnprintf+0x608>
6cd4bd6d:	e9 2f ff ff ff       	jmp    6cd4bca1 <___mingw_vsnprintf+0x54d>
6cd4bd72:	66 90                	xchg   %ax,%ax
6cd4bd74:	8b 5d d8             	mov    -0x28(%ebp),%ebx
6cd4bd77:	8b 75 dc             	mov    -0x24(%ebp),%esi
6cd4bd7a:	f7 db                	neg    %ebx
6cd4bd7c:	83 d6 00             	adc    $0x0,%esi
6cd4bd7f:	f7 de                	neg    %esi
6cd4bd81:	e9 32 fe ff ff       	jmp    6cd4bbb8 <___mingw_vsnprintf+0x464>
6cd4bd86:	66 90                	xchg   %ax,%ax
6cd4bd88:	8b 41 04             	mov    0x4(%ecx),%eax
6cd4bd8b:	e9 17 ff ff ff       	jmp    6cd4bca7 <___mingw_vsnprintf+0x553>
6cd4bd90:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
6cd4bd93:	8b 4b 0c             	mov    0xc(%ebx),%ecx
6cd4bd96:	85 c9                	test   %ecx,%ecx
6cd4bd98:	0f 84 92 fe ff ff    	je     6cd4bc30 <___mingw_vsnprintf+0x4dc>
6cd4bd9e:	c6 07 30             	movb   $0x30,(%edi)
6cd4bda1:	47                   	inc    %edi
6cd4bda2:	e9 89 fe ff ff       	jmp    6cd4bc30 <___mingw_vsnprintf+0x4dc>
6cd4bda7:	8b 7d e0             	mov    -0x20(%ebp),%edi
6cd4bdaa:	e9 5b fe ff ff       	jmp    6cd4bc0a <___mingw_vsnprintf+0x4b6>
6cd4bdaf:	90                   	nop
6cd4bdb0:	55                   	push   %ebp
6cd4bdb1:	89 e5                	mov    %esp,%ebp
6cd4bdb3:	57                   	push   %edi
6cd4bdb4:	56                   	push   %esi
6cd4bdb5:	53                   	push   %ebx
6cd4bdb6:	83 ec 3c             	sub    $0x3c,%esp
6cd4bdb9:	89 45 d8             	mov    %eax,-0x28(%ebp)
6cd4bdbc:	89 55 dc             	mov    %edx,-0x24(%ebp)
6cd4bdbf:	89 4d d4             	mov    %ecx,-0x2c(%ebp)
6cd4bdc2:	89 d6                	mov    %edx,%esi
6cd4bdc4:	89 cf                	mov    %ecx,%edi
6cd4bdc6:	83 f8 6f             	cmp    $0x6f,%eax
6cd4bdc9:	0f 95 c1             	setne  %cl
6cd4bdcc:	0f b6 c1             	movzbl %cl,%eax
6cd4bdcf:	83 c0 42             	add    $0x42,%eax
6cd4bdd2:	0f b6 d9             	movzbl %cl,%ebx
6cd4bdd5:	83 c3 03             	add    $0x3,%ebx
6cd4bdd8:	0f b6 d1             	movzbl %cl,%edx
6cd4bddb:	8d 14 d5 07 00 00 00 	lea    0x7(,%edx,8),%edx
6cd4bde2:	89 55 e0             	mov    %edx,-0x20(%ebp)
6cd4bde5:	89 d9                	mov    %ebx,%ecx
6cd4bde7:	31 d2                	xor    %edx,%edx
6cd4bde9:	f7 f3                	div    %ebx
6cd4bdeb:	83 c0 02             	add    $0x2,%eax
6cd4bdee:	89 45 e4             	mov    %eax,-0x1c(%ebp)
6cd4bdf1:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd4bdf4:	8b 53 0c             	mov    0xc(%ebx),%edx
6cd4bdf7:	89 d0                	mov    %edx,%eax
6cd4bdf9:	85 d2                	test   %edx,%edx
6cd4bdfb:	0f 88 af 01 00 00    	js     6cd4bfb0 <___mingw_vsnprintf+0x85c>
6cd4be01:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd4be04:	8b 5b 08             	mov    0x8(%ebx),%ebx
6cd4be07:	89 5d c4             	mov    %ebx,-0x3c(%ebp)
6cd4be0a:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
6cd4be0d:	8d 04 03             	lea    (%ebx,%eax,1),%eax
6cd4be10:	3b 45 c4             	cmp    -0x3c(%ebp),%eax
6cd4be13:	7d 03                	jge    6cd4be18 <___mingw_vsnprintf+0x6c4>
6cd4be15:	8b 45 c4             	mov    -0x3c(%ebp),%eax
6cd4be18:	83 c0 1e             	add    $0x1e,%eax
6cd4be1b:	83 e0 f0             	and    $0xfffffff0,%eax
6cd4be1e:	e8 f5 f8 ff ff       	call   6cd4b718 <___chkstk>
6cd4be23:	8d 44 24 0f          	lea    0xf(%esp),%eax
6cd4be27:	83 e0 f0             	and    $0xfffffff0,%eax
6cd4be2a:	89 45 e4             	mov    %eax,-0x1c(%ebp)
6cd4be2d:	8b 5d d4             	mov    -0x2c(%ebp),%ebx
6cd4be30:	0b 5d dc             	or     -0x24(%ebp),%ebx
6cd4be33:	0f 84 ca 01 00 00    	je     6cd4c003 <___mingw_vsnprintf+0x8af>
6cd4be39:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
6cd4be3c:	8a 55 d8             	mov    -0x28(%ebp),%dl
6cd4be3f:	83 e2 20             	and    $0x20,%edx
6cd4be42:	88 55 dc             	mov    %dl,-0x24(%ebp)
6cd4be45:	8d 76 00             	lea    0x0(%esi),%esi
6cd4be48:	8a 55 e0             	mov    -0x20(%ebp),%dl
6cd4be4b:	21 f2                	and    %esi,%edx
6cd4be4d:	8d 42 30             	lea    0x30(%edx),%eax
6cd4be50:	88 03                	mov    %al,(%ebx)
6cd4be52:	43                   	inc    %ebx
6cd4be53:	3c 39                	cmp    $0x39,%al
6cd4be55:	7e 09                	jle    6cd4be60 <___mingw_vsnprintf+0x70c>
6cd4be57:	83 c2 37             	add    $0x37,%edx
6cd4be5a:	0b 55 dc             	or     -0x24(%ebp),%edx
6cd4be5d:	88 53 ff             	mov    %dl,-0x1(%ebx)
6cd4be60:	0f ad fe             	shrd   %cl,%edi,%esi
6cd4be63:	d3 ef                	shr    %cl,%edi
6cd4be65:	f6 c1 20             	test   $0x20,%cl
6cd4be68:	74 04                	je     6cd4be6e <___mingw_vsnprintf+0x71a>
6cd4be6a:	89 fe                	mov    %edi,%esi
6cd4be6c:	31 ff                	xor    %edi,%edi
6cd4be6e:	89 f8                	mov    %edi,%eax
6cd4be70:	09 f0                	or     %esi,%eax
6cd4be72:	75 d4                	jne    6cd4be48 <___mingw_vsnprintf+0x6f4>
6cd4be74:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
6cd4be77:	0f 84 98 01 00 00    	je     6cd4c015 <___mingw_vsnprintf+0x8c1>
6cd4be7d:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4be80:	8b 50 0c             	mov    0xc(%eax),%edx
6cd4be83:	85 d2                	test   %edx,%edx
6cd4be85:	0f 8e 05 01 00 00    	jle    6cd4bf90 <___mingw_vsnprintf+0x83c>
6cd4be8b:	03 55 e4             	add    -0x1c(%ebp),%edx
6cd4be8e:	29 da                	sub    %ebx,%edx
6cd4be90:	85 d2                	test   %edx,%edx
6cd4be92:	0f 8e f8 00 00 00    	jle    6cd4bf90 <___mingw_vsnprintf+0x83c>
6cd4be98:	31 c0                	xor    %eax,%eax
6cd4be9a:	66 90                	xchg   %ax,%ax
6cd4be9c:	c6 04 03 30          	movb   $0x30,(%ebx,%eax,1)
6cd4bea0:	40                   	inc    %eax
6cd4bea1:	39 d0                	cmp    %edx,%eax
6cd4bea3:	75 f7                	jne    6cd4be9c <___mingw_vsnprintf+0x748>
6cd4bea5:	01 c3                	add    %eax,%ebx
6cd4bea7:	3b 5d e4             	cmp    -0x1c(%ebp),%ebx
6cd4beaa:	0f 84 3c 01 00 00    	je     6cd4bfec <___mingw_vsnprintf+0x898>
6cd4beb0:	8b 55 08             	mov    0x8(%ebp),%edx
6cd4beb3:	8b 7a 08             	mov    0x8(%edx),%edi
6cd4beb6:	89 d8                	mov    %ebx,%eax
6cd4beb8:	2b 45 e4             	sub    -0x1c(%ebp),%eax
6cd4bebb:	39 c7                	cmp    %eax,%edi
6cd4bebd:	0f 8e b1 00 00 00    	jle    6cd4bf74 <___mingw_vsnprintf+0x820>
6cd4bec3:	29 c7                	sub    %eax,%edi
6cd4bec5:	89 7a 08             	mov    %edi,0x8(%edx)
6cd4bec8:	85 ff                	test   %edi,%edi
6cd4beca:	7e 24                	jle    6cd4bef0 <___mingw_vsnprintf+0x79c>
6cd4becc:	83 7d d8 6f          	cmpl   $0x6f,-0x28(%ebp)
6cd4bed0:	74 10                	je     6cd4bee2 <___mingw_vsnprintf+0x78e>
6cd4bed2:	8b 55 08             	mov    0x8(%ebp),%edx
6cd4bed5:	f6 42 05 08          	testb  $0x8,0x5(%edx)
6cd4bed9:	74 07                	je     6cd4bee2 <___mingw_vsnprintf+0x78e>
6cd4bedb:	83 ef 02             	sub    $0x2,%edi
6cd4bede:	85 ff                	test   %edi,%edi
6cd4bee0:	7e 20                	jle    6cd4bf02 <___mingw_vsnprintf+0x7ae>
6cd4bee2:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4bee5:	8b 40 0c             	mov    0xc(%eax),%eax
6cd4bee8:	85 c0                	test   %eax,%eax
6cd4beea:	0f 88 c8 00 00 00    	js     6cd4bfb8 <___mingw_vsnprintf+0x864>
6cd4bef0:	8d 77 ff             	lea    -0x1(%edi),%esi
6cd4bef3:	83 7d d8 6f          	cmpl   $0x6f,-0x28(%ebp)
6cd4bef7:	74 18                	je     6cd4bf11 <___mingw_vsnprintf+0x7bd>
6cd4bef9:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4befc:	f6 40 05 08          	testb  $0x8,0x5(%eax)
6cd4bf00:	74 0c                	je     6cd4bf0e <___mingw_vsnprintf+0x7ba>
6cd4bf02:	8a 55 d8             	mov    -0x28(%ebp),%dl
6cd4bf05:	88 13                	mov    %dl,(%ebx)
6cd4bf07:	c6 43 01 30          	movb   $0x30,0x1(%ebx)
6cd4bf0b:	83 c3 02             	add    $0x2,%ebx
6cd4bf0e:	8d 77 ff             	lea    -0x1(%edi),%esi
6cd4bf11:	85 ff                	test   %edi,%edi
6cd4bf13:	7e 26                	jle    6cd4bf3b <___mingw_vsnprintf+0x7e7>
6cd4bf15:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4bf18:	f6 40 05 04          	testb  $0x4,0x5(%eax)
6cd4bf1c:	75 1a                	jne    6cd4bf38 <___mingw_vsnprintf+0x7e4>
6cd4bf1e:	89 f7                	mov    %esi,%edi
6cd4bf20:	8b 75 08             	mov    0x8(%ebp),%esi
6cd4bf23:	90                   	nop
6cd4bf24:	89 f2                	mov    %esi,%edx
6cd4bf26:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4bf2b:	e8 88 f9 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4bf30:	4f                   	dec    %edi
6cd4bf31:	8d 47 01             	lea    0x1(%edi),%eax
6cd4bf34:	85 c0                	test   %eax,%eax
6cd4bf36:	7f ec                	jg     6cd4bf24 <___mingw_vsnprintf+0x7d0>
6cd4bf38:	8d 77 ff             	lea    -0x1(%edi),%esi
6cd4bf3b:	3b 5d e4             	cmp    -0x1c(%ebp),%ebx
6cd4bf3e:	76 11                	jbe    6cd4bf51 <___mingw_vsnprintf+0x7fd>
6cd4bf40:	4b                   	dec    %ebx
6cd4bf41:	0f be 03             	movsbl (%ebx),%eax
6cd4bf44:	8b 55 08             	mov    0x8(%ebp),%edx
6cd4bf47:	e8 6c f9 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4bf4c:	39 5d e4             	cmp    %ebx,-0x1c(%ebp)
6cd4bf4f:	72 ef                	jb     6cd4bf40 <___mingw_vsnprintf+0x7ec>
6cd4bf51:	85 ff                	test   %edi,%edi
6cd4bf53:	7e 17                	jle    6cd4bf6c <___mingw_vsnprintf+0x818>
6cd4bf55:	8b 5d 08             	mov    0x8(%ebp),%ebx
6cd4bf58:	89 da                	mov    %ebx,%edx
6cd4bf5a:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4bf5f:	e8 54 f9 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4bf64:	4e                   	dec    %esi
6cd4bf65:	8d 46 01             	lea    0x1(%esi),%eax
6cd4bf68:	85 c0                	test   %eax,%eax
6cd4bf6a:	7f ec                	jg     6cd4bf58 <___mingw_vsnprintf+0x804>
6cd4bf6c:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4bf6f:	5b                   	pop    %ebx
6cd4bf70:	5e                   	pop    %esi
6cd4bf71:	5f                   	pop    %edi
6cd4bf72:	c9                   	leave
6cd4bf73:	c3                   	ret
6cd4bf74:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4bf77:	c7 40 08 ff ff ff ff 	movl   $0xffffffff,0x8(%eax)
6cd4bf7e:	be fe ff ff ff       	mov    $0xfffffffe,%esi
6cd4bf83:	bf ff ff ff ff       	mov    $0xffffffff,%edi
6cd4bf88:	e9 66 ff ff ff       	jmp    6cd4bef3 <___mingw_vsnprintf+0x79f>
6cd4bf8d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4bf90:	83 7d d8 6f          	cmpl   $0x6f,-0x28(%ebp)
6cd4bf94:	0f 85 0d ff ff ff    	jne    6cd4bea7 <___mingw_vsnprintf+0x753>
6cd4bf9a:	8b 55 08             	mov    0x8(%ebp),%edx
6cd4bf9d:	f6 42 05 08          	testb  $0x8,0x5(%edx)
6cd4bfa1:	0f 84 00 ff ff ff    	je     6cd4bea7 <___mingw_vsnprintf+0x753>
6cd4bfa7:	c6 03 30             	movb   $0x30,(%ebx)
6cd4bfaa:	43                   	inc    %ebx
6cd4bfab:	e9 f7 fe ff ff       	jmp    6cd4bea7 <___mingw_vsnprintf+0x753>
6cd4bfb0:	31 c0                	xor    %eax,%eax
6cd4bfb2:	e9 4a fe ff ff       	jmp    6cd4be01 <___mingw_vsnprintf+0x6ad>
6cd4bfb7:	90                   	nop
6cd4bfb8:	8b 55 08             	mov    0x8(%ebp),%edx
6cd4bfbb:	8b 42 04             	mov    0x4(%edx),%eax
6cd4bfbe:	25 00 06 00 00       	and    $0x600,%eax
6cd4bfc3:	3d 00 02 00 00       	cmp    $0x200,%eax
6cd4bfc8:	0f 85 22 ff ff ff    	jne    6cd4bef0 <___mingw_vsnprintf+0x79c>
6cd4bfce:	31 c0                	xor    %eax,%eax
6cd4bfd0:	c6 04 03 30          	movb   $0x30,(%ebx,%eax,1)
6cd4bfd4:	40                   	inc    %eax
6cd4bfd5:	39 f8                	cmp    %edi,%eax
6cd4bfd7:	75 f7                	jne    6cd4bfd0 <___mingw_vsnprintf+0x87c>
6cd4bfd9:	01 fb                	add    %edi,%ebx
6cd4bfdb:	be fe ff ff ff       	mov    $0xfffffffe,%esi
6cd4bfe0:	bf ff ff ff ff       	mov    $0xffffffff,%edi
6cd4bfe5:	e9 09 ff ff ff       	jmp    6cd4bef3 <___mingw_vsnprintf+0x79f>
6cd4bfea:	66 90                	xchg   %ax,%ax
6cd4bfec:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4bfef:	8b 50 0c             	mov    0xc(%eax),%edx
6cd4bff2:	85 d2                	test   %edx,%edx
6cd4bff4:	0f 84 b6 fe ff ff    	je     6cd4beb0 <___mingw_vsnprintf+0x75c>
6cd4bffa:	c6 03 30             	movb   $0x30,(%ebx)
6cd4bffd:	43                   	inc    %ebx
6cd4bffe:	e9 ad fe ff ff       	jmp    6cd4beb0 <___mingw_vsnprintf+0x75c>
6cd4c003:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
6cd4c006:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4c009:	81 60 04 ff f7 ff ff 	andl   $0xfffff7ff,0x4(%eax)
6cd4c010:	e9 6e fe ff ff       	jmp    6cd4be83 <___mingw_vsnprintf+0x72f>
6cd4c015:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4c018:	8b 50 0c             	mov    0xc(%eax),%edx
6cd4c01b:	eb e9                	jmp    6cd4c006 <___mingw_vsnprintf+0x8b2>
6cd4c01d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c020:	55                   	push   %ebp
6cd4c021:	89 e5                	mov    %esp,%ebp
6cd4c023:	57                   	push   %edi
6cd4c024:	56                   	push   %esi
6cd4c025:	53                   	push   %ebx
6cd4c026:	83 ec 3c             	sub    $0x3c,%esp
6cd4c029:	89 c7                	mov    %eax,%edi
6cd4c02b:	83 78 10 fd          	cmpl   $0xfffffffd,0x10(%eax)
6cd4c02f:	0f 84 97 00 00 00    	je     6cd4c0cc <___mingw_vsnprintf+0x978>
6cd4c035:	8b 50 14             	mov    0x14(%eax),%edx
6cd4c038:	66 85 d2             	test   %dx,%dx
6cd4c03b:	74 6b                	je     6cd4c0a8 <___mingw_vsnprintf+0x954>
6cd4c03d:	89 65 d0             	mov    %esp,-0x30(%ebp)
6cd4c040:	8b 47 10             	mov    0x10(%edi),%eax
6cd4c043:	83 c0 1e             	add    $0x1e,%eax
6cd4c046:	83 e0 f0             	and    $0xfffffff0,%eax
6cd4c049:	e8 ca f6 ff ff       	call   6cd4b718 <___chkstk>
6cd4c04e:	8d 44 24 1f          	lea    0x1f(%esp),%eax
6cd4c052:	83 e0 f0             	and    $0xfffffff0,%eax
6cd4c055:	89 45 d4             	mov    %eax,-0x2c(%ebp)
6cd4c058:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
6cd4c05f:	8d 45 e0             	lea    -0x20(%ebp),%eax
6cd4c062:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4c066:	0f b7 47 14          	movzwl 0x14(%edi),%eax
6cd4c06a:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4c06e:	8b 55 d4             	mov    -0x2c(%ebp),%edx
6cd4c071:	89 14 24             	mov    %edx,(%esp)
6cd4c074:	e8 ff 28 00 00       	call   6cd4e978 <_wcrtomb>
6cd4c079:	89 c6                	mov    %eax,%esi
6cd4c07b:	85 c0                	test   %eax,%eax
6cd4c07d:	7e 3d                	jle    6cd4c0bc <___mingw_vsnprintf+0x968>
6cd4c07f:	31 db                	xor    %ebx,%ebx
6cd4c081:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c084:	8b 55 d4             	mov    -0x2c(%ebp),%edx
6cd4c087:	0f be 04 1a          	movsbl (%edx,%ebx,1),%eax
6cd4c08b:	89 fa                	mov    %edi,%edx
6cd4c08d:	e8 26 f8 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c092:	43                   	inc    %ebx
6cd4c093:	89 f0                	mov    %esi,%eax
6cd4c095:	29 d8                	sub    %ebx,%eax
6cd4c097:	85 c0                	test   %eax,%eax
6cd4c099:	7f e9                	jg     6cd4c084 <___mingw_vsnprintf+0x930>
6cd4c09b:	8b 65 d0             	mov    -0x30(%ebp),%esp
6cd4c09e:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4c0a1:	5b                   	pop    %ebx
6cd4c0a2:	5e                   	pop    %esi
6cd4c0a3:	5f                   	pop    %edi
6cd4c0a4:	c9                   	leave
6cd4c0a5:	c3                   	ret
6cd4c0a6:	66 90                	xchg   %ax,%ax
6cd4c0a8:	89 fa                	mov    %edi,%edx
6cd4c0aa:	b8 2e 00 00 00       	mov    $0x2e,%eax
6cd4c0af:	e8 04 f8 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c0b4:	8d 65 f4             	lea    -0xc(%ebp),%esp
6cd4c0b7:	5b                   	pop    %ebx
6cd4c0b8:	5e                   	pop    %esi
6cd4c0b9:	5f                   	pop    %edi
6cd4c0ba:	c9                   	leave
6cd4c0bb:	c3                   	ret
6cd4c0bc:	89 fa                	mov    %edi,%edx
6cd4c0be:	b8 2e 00 00 00       	mov    $0x2e,%eax
6cd4c0c3:	e8 f0 f7 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c0c8:	eb d1                	jmp    6cd4c09b <___mingw_vsnprintf+0x947>
6cd4c0ca:	66 90                	xchg   %ax,%ax
6cd4c0cc:	c7 45 e0 00 00 00 00 	movl   $0x0,-0x20(%ebp)
6cd4c0d3:	e8 4c 3d 00 00       	call   6cd4fe24 <_localeconv>
6cd4c0d8:	8d 55 e0             	lea    -0x20(%ebp),%edx
6cd4c0db:	89 54 24 0c          	mov    %edx,0xc(%esp)
6cd4c0df:	c7 44 24 08 10 00 00 	movl   $0x10,0x8(%esp)
6cd4c0e6:	00 
6cd4c0e7:	8b 00                	mov    (%eax),%eax
6cd4c0e9:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4c0ed:	8d 45 e6             	lea    -0x1a(%ebp),%eax
6cd4c0f0:	89 04 24             	mov    %eax,(%esp)
6cd4c0f3:	e8 84 2b 00 00       	call   6cd4ec7c <_mbrtowc>
6cd4c0f8:	85 c0                	test   %eax,%eax
6cd4c0fa:	7e 10                	jle    6cd4c10c <___mingw_vsnprintf+0x9b8>
6cd4c0fc:	66 8b 55 e6          	mov    -0x1a(%ebp),%dx
6cd4c100:	66 89 57 14          	mov    %dx,0x14(%edi)
6cd4c104:	89 47 10             	mov    %eax,0x10(%edi)
6cd4c107:	e9 2c ff ff ff       	jmp    6cd4c038 <___mingw_vsnprintf+0x8e4>
6cd4c10c:	8b 57 14             	mov    0x14(%edi),%edx
6cd4c10f:	eb f3                	jmp    6cd4c104 <___mingw_vsnprintf+0x9b0>
6cd4c111:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c114:	55                   	push   %ebp
6cd4c115:	57                   	push   %edi
6cd4c116:	56                   	push   %esi
6cd4c117:	53                   	push   %ebx
6cd4c118:	83 ec 0c             	sub    $0xc,%esp
6cd4c11b:	89 c5                	mov    %eax,%ebp
6cd4c11d:	89 d3                	mov    %edx,%ebx
6cd4c11f:	89 cf                	mov    %ecx,%edi
6cd4c121:	8b 74 24 20          	mov    0x20(%esp),%esi
6cd4c125:	85 c9                	test   %ecx,%ecx
6cd4c127:	0f 8e 87 01 00 00    	jle    6cd4c2b4 <___mingw_vsnprintf+0xb60>
6cd4c12d:	8b 46 08             	mov    0x8(%esi),%eax
6cd4c130:	39 c1                	cmp    %eax,%ecx
6cd4c132:	0f 8d 20 01 00 00    	jge    6cd4c258 <___mingw_vsnprintf+0xb04>
6cd4c138:	29 c8                	sub    %ecx,%eax
6cd4c13a:	89 46 08             	mov    %eax,0x8(%esi)
6cd4c13d:	85 c0                	test   %eax,%eax
6cd4c13f:	0f 88 13 01 00 00    	js     6cd4c258 <___mingw_vsnprintf+0xb04>
6cd4c145:	8b 56 0c             	mov    0xc(%esi),%edx
6cd4c148:	39 c2                	cmp    %eax,%edx
6cd4c14a:	0f 8d 08 01 00 00    	jge    6cd4c258 <___mingw_vsnprintf+0xb04>
6cd4c150:	29 d0                	sub    %edx,%eax
6cd4c152:	89 46 08             	mov    %eax,0x8(%esi)
6cd4c155:	85 c0                	test   %eax,%eax
6cd4c157:	0f 8e 02 01 00 00    	jle    6cd4c25f <___mingw_vsnprintf+0xb0b>
6cd4c15d:	85 d2                	test   %edx,%edx
6cd4c15f:	0f 8e bb 01 00 00    	jle    6cd4c320 <___mingw_vsnprintf+0xbcc>
6cd4c165:	48                   	dec    %eax
6cd4c166:	89 46 08             	mov    %eax,0x8(%esi)
6cd4c169:	85 c0                	test   %eax,%eax
6cd4c16b:	0f 84 ee 00 00 00    	je     6cd4c25f <___mingw_vsnprintf+0xb0b>
6cd4c171:	85 ed                	test   %ebp,%ebp
6cd4c173:	75 0f                	jne    6cd4c184 <___mingw_vsnprintf+0xa30>
6cd4c175:	8b 56 04             	mov    0x4(%esi),%edx
6cd4c178:	f7 c2 c0 01 00 00    	test   $0x1c0,%edx
6cd4c17e:	0f 84 94 01 00 00    	je     6cd4c318 <___mingw_vsnprintf+0xbc4>
6cd4c184:	48                   	dec    %eax
6cd4c185:	89 46 08             	mov    %eax,0x8(%esi)
6cd4c188:	85 c0                	test   %eax,%eax
6cd4c18a:	0f 84 cf 00 00 00    	je     6cd4c25f <___mingw_vsnprintf+0xb0b>
6cd4c190:	8b 56 04             	mov    0x4(%esi),%edx
6cd4c193:	80 e6 06             	and    $0x6,%dh
6cd4c196:	0f 85 c3 00 00 00    	jne    6cd4c25f <___mingw_vsnprintf+0xb0b>
6cd4c19c:	48                   	dec    %eax
6cd4c19d:	89 46 08             	mov    %eax,0x8(%esi)
6cd4c1a0:	89 f2                	mov    %esi,%edx
6cd4c1a2:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4c1a7:	e8 0c f7 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c1ac:	8b 46 08             	mov    0x8(%esi),%eax
6cd4c1af:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4c1b2:	89 56 08             	mov    %edx,0x8(%esi)
6cd4c1b5:	85 c0                	test   %eax,%eax
6cd4c1b7:	7f e7                	jg     6cd4c1a0 <___mingw_vsnprintf+0xa4c>
6cd4c1b9:	85 ed                	test   %ebp,%ebp
6cd4c1bb:	0f 84 a6 00 00 00    	je     6cd4c267 <___mingw_vsnprintf+0xb13>
6cd4c1c1:	89 f2                	mov    %esi,%edx
6cd4c1c3:	b8 2d 00 00 00       	mov    $0x2d,%eax
6cd4c1c8:	e8 eb f6 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c1cd:	8b 56 08             	mov    0x8(%esi),%edx
6cd4c1d0:	85 d2                	test   %edx,%edx
6cd4c1d2:	7e 13                	jle    6cd4c1e7 <___mingw_vsnprintf+0xa93>
6cd4c1d4:	8b 46 04             	mov    0x4(%esi),%eax
6cd4c1d7:	25 00 06 00 00       	and    $0x600,%eax
6cd4c1dc:	3d 00 02 00 00       	cmp    $0x200,%eax
6cd4c1e1:	0f 84 f5 00 00 00    	je     6cd4c2dc <___mingw_vsnprintf+0xb88>
6cd4c1e7:	85 ff                	test   %edi,%edi
6cd4c1e9:	7f 15                	jg     6cd4c200 <___mingw_vsnprintf+0xaac>
6cd4c1eb:	e9 14 01 00 00       	jmp    6cd4c304 <___mingw_vsnprintf+0xbb0>
6cd4c1f0:	0f be c0             	movsbl %al,%eax
6cd4c1f3:	43                   	inc    %ebx
6cd4c1f4:	89 f2                	mov    %esi,%edx
6cd4c1f6:	e8 bd f6 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c1fb:	4f                   	dec    %edi
6cd4c1fc:	85 ff                	test   %edi,%edi
6cd4c1fe:	7e 17                	jle    6cd4c217 <___mingw_vsnprintf+0xac3>
6cd4c200:	8a 03                	mov    (%ebx),%al
6cd4c202:	84 c0                	test   %al,%al
6cd4c204:	75 ea                	jne    6cd4c1f0 <___mingw_vsnprintf+0xa9c>
6cd4c206:	b8 30 00 00 00       	mov    $0x30,%eax
6cd4c20b:	89 f2                	mov    %esi,%edx
6cd4c20d:	e8 a6 f6 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c212:	4f                   	dec    %edi
6cd4c213:	85 ff                	test   %edi,%edi
6cd4c215:	7f e9                	jg     6cd4c200 <___mingw_vsnprintf+0xaac>
6cd4c217:	31 ff                	xor    %edi,%edi
6cd4c219:	8b 46 0c             	mov    0xc(%esi),%eax
6cd4c21c:	85 c0                	test   %eax,%eax
6cd4c21e:	7e 70                	jle    6cd4c290 <___mingw_vsnprintf+0xb3c>
6cd4c220:	89 f0                	mov    %esi,%eax
6cd4c222:	e8 f9 fd ff ff       	call   6cd4c020 <___mingw_vsnprintf+0x8cc>
6cd4c227:	8b 46 0c             	mov    0xc(%esi),%eax
6cd4c22a:	85 ff                	test   %edi,%edi
6cd4c22c:	74 10                	je     6cd4c23e <___mingw_vsnprintf+0xaea>
6cd4c22e:	eb 6a                	jmp    6cd4c29a <___mingw_vsnprintf+0xb46>
6cd4c230:	0f be c0             	movsbl %al,%eax
6cd4c233:	43                   	inc    %ebx
6cd4c234:	89 f2                	mov    %esi,%edx
6cd4c236:	e8 7d f6 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c23b:	8b 46 0c             	mov    0xc(%esi),%eax
6cd4c23e:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4c241:	89 56 0c             	mov    %edx,0xc(%esi)
6cd4c244:	85 c0                	test   %eax,%eax
6cd4c246:	7e 40                	jle    6cd4c288 <___mingw_vsnprintf+0xb34>
6cd4c248:	8a 03                	mov    (%ebx),%al
6cd4c24a:	84 c0                	test   %al,%al
6cd4c24c:	75 e2                	jne    6cd4c230 <___mingw_vsnprintf+0xadc>
6cd4c24e:	b8 30 00 00 00       	mov    $0x30,%eax
6cd4c253:	eb df                	jmp    6cd4c234 <___mingw_vsnprintf+0xae0>
6cd4c255:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c258:	c7 46 08 ff ff ff ff 	movl   $0xffffffff,0x8(%esi)
6cd4c25f:	85 ed                	test   %ebp,%ebp
6cd4c261:	0f 85 5a ff ff ff    	jne    6cd4c1c1 <___mingw_vsnprintf+0xa6d>
6cd4c267:	8b 46 04             	mov    0x4(%esi),%eax
6cd4c26a:	f6 c4 01             	test   $0x1,%ah
6cd4c26d:	75 59                	jne    6cd4c2c8 <___mingw_vsnprintf+0xb74>
6cd4c26f:	a8 40                	test   $0x40,%al
6cd4c271:	0f 84 56 ff ff ff    	je     6cd4c1cd <___mingw_vsnprintf+0xa79>
6cd4c277:	89 f2                	mov    %esi,%edx
6cd4c279:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4c27e:	e8 35 f6 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c283:	e9 45 ff ff ff       	jmp    6cd4c1cd <___mingw_vsnprintf+0xa79>
6cd4c288:	83 c4 0c             	add    $0xc,%esp
6cd4c28b:	5b                   	pop    %ebx
6cd4c28c:	5e                   	pop    %esi
6cd4c28d:	5f                   	pop    %edi
6cd4c28e:	5d                   	pop    %ebp
6cd4c28f:	c3                   	ret
6cd4c290:	f6 46 05 08          	testb  $0x8,0x5(%esi)
6cd4c294:	75 8a                	jne    6cd4c220 <___mingw_vsnprintf+0xacc>
6cd4c296:	85 ff                	test   %edi,%edi
6cd4c298:	74 a4                	je     6cd4c23e <___mingw_vsnprintf+0xaea>
6cd4c29a:	01 f8                	add    %edi,%eax
6cd4c29c:	89 46 0c             	mov    %eax,0xc(%esi)
6cd4c29f:	90                   	nop
6cd4c2a0:	89 f2                	mov    %esi,%edx
6cd4c2a2:	b8 30 00 00 00       	mov    $0x30,%eax
6cd4c2a7:	e8 0c f6 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c2ac:	47                   	inc    %edi
6cd4c2ad:	78 f1                	js     6cd4c2a0 <___mingw_vsnprintf+0xb4c>
6cd4c2af:	eb 8a                	jmp    6cd4c23b <___mingw_vsnprintf+0xae7>
6cd4c2b1:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c2b4:	8b 46 08             	mov    0x8(%esi),%eax
6cd4c2b7:	85 c0                	test   %eax,%eax
6cd4c2b9:	0f 8e 7e fe ff ff    	jle    6cd4c13d <___mingw_vsnprintf+0x9e9>
6cd4c2bf:	48                   	dec    %eax
6cd4c2c0:	89 46 08             	mov    %eax,0x8(%esi)
6cd4c2c3:	e9 7d fe ff ff       	jmp    6cd4c145 <___mingw_vsnprintf+0x9f1>
6cd4c2c8:	89 f2                	mov    %esi,%edx
6cd4c2ca:	b8 2b 00 00 00       	mov    $0x2b,%eax
6cd4c2cf:	e8 e4 f5 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c2d4:	e9 f4 fe ff ff       	jmp    6cd4c1cd <___mingw_vsnprintf+0xa79>
6cd4c2d9:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c2dc:	4a                   	dec    %edx
6cd4c2dd:	89 56 08             	mov    %edx,0x8(%esi)
6cd4c2e0:	89 f2                	mov    %esi,%edx
6cd4c2e2:	b8 30 00 00 00       	mov    $0x30,%eax
6cd4c2e7:	e8 cc f5 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c2ec:	8b 46 08             	mov    0x8(%esi),%eax
6cd4c2ef:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4c2f2:	89 56 08             	mov    %edx,0x8(%esi)
6cd4c2f5:	85 c0                	test   %eax,%eax
6cd4c2f7:	7f e7                	jg     6cd4c2e0 <___mingw_vsnprintf+0xb8c>
6cd4c2f9:	85 ff                	test   %edi,%edi
6cd4c2fb:	0f 8f ff fe ff ff    	jg     6cd4c200 <___mingw_vsnprintf+0xaac>
6cd4c301:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c304:	89 f2                	mov    %esi,%edx
6cd4c306:	b8 30 00 00 00       	mov    $0x30,%eax
6cd4c30b:	e8 a8 f5 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c310:	e9 04 ff ff ff       	jmp    6cd4c219 <___mingw_vsnprintf+0xac5>
6cd4c315:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c318:	8b 46 08             	mov    0x8(%esi),%eax
6cd4c31b:	e9 73 fe ff ff       	jmp    6cd4c193 <___mingw_vsnprintf+0xa3f>
6cd4c320:	f6 46 05 08          	testb  $0x8,0x5(%esi)
6cd4c324:	0f 84 47 fe ff ff    	je     6cd4c171 <___mingw_vsnprintf+0xa1d>
6cd4c32a:	e9 36 fe ff ff       	jmp    6cd4c165 <___mingw_vsnprintf+0xa11>
6cd4c32f:	90                   	nop
6cd4c330:	55                   	push   %ebp
6cd4c331:	57                   	push   %edi
6cd4c332:	56                   	push   %esi
6cd4c333:	53                   	push   %ebx
6cd4c334:	83 ec 2c             	sub    $0x2c,%esp
6cd4c337:	89 44 24 18          	mov    %eax,0x18(%esp)
6cd4c33b:	89 54 24 1c          	mov    %edx,0x1c(%esp)
6cd4c33f:	8b 6c 24 40          	mov    0x40(%esp),%ebp
6cd4c343:	8d 79 ff             	lea    -0x1(%ecx),%edi
6cd4c346:	89 fb                	mov    %edi,%ebx
6cd4c348:	89 fe                	mov    %edi,%esi
6cd4c34a:	c1 fe 1f             	sar    $0x1f,%esi
6cd4c34d:	b9 67 66 66 66       	mov    $0x66666667,%ecx
6cd4c352:	89 f8                	mov    %edi,%eax
6cd4c354:	f7 e9                	imul   %ecx
6cd4c356:	89 d1                	mov    %edx,%ecx
6cd4c358:	c1 f9 02             	sar    $0x2,%ecx
6cd4c35b:	c1 ff 1f             	sar    $0x1f,%edi
6cd4c35e:	29 f9                	sub    %edi,%ecx
6cd4c360:	0f 84 8d 00 00 00    	je     6cd4c3f3 <___mingw_vsnprintf+0xc9f>
6cd4c366:	bf 01 00 00 00       	mov    $0x1,%edi
6cd4c36b:	90                   	nop
6cd4c36c:	47                   	inc    %edi
6cd4c36d:	b8 67 66 66 66       	mov    $0x66666667,%eax
6cd4c372:	f7 e9                	imul   %ecx
6cd4c374:	c1 fa 02             	sar    $0x2,%edx
6cd4c377:	c1 f9 1f             	sar    $0x1f,%ecx
6cd4c37a:	29 ca                	sub    %ecx,%edx
6cd4c37c:	89 d1                	mov    %edx,%ecx
6cd4c37e:	75 ec                	jne    6cd4c36c <___mingw_vsnprintf+0xc18>
6cd4c380:	8b 45 20             	mov    0x20(%ebp),%eax
6cd4c383:	39 c7                	cmp    %eax,%edi
6cd4c385:	7d 02                	jge    6cd4c389 <___mingw_vsnprintf+0xc35>
6cd4c387:	89 c7                	mov    %eax,%edi
6cd4c389:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4c38c:	83 c7 02             	add    $0x2,%edi
6cd4c38f:	39 f8                	cmp    %edi,%eax
6cd4c391:	7f 59                	jg     6cd4c3ec <___mingw_vsnprintf+0xc98>
6cd4c393:	c7 45 08 ff ff ff ff 	movl   $0xffffffff,0x8(%ebp)
6cd4c39a:	89 2c 24             	mov    %ebp,(%esp)
6cd4c39d:	b9 01 00 00 00       	mov    $0x1,%ecx
6cd4c3a2:	8b 54 24 1c          	mov    0x1c(%esp),%edx
6cd4c3a6:	8b 44 24 18          	mov    0x18(%esp),%eax
6cd4c3aa:	e8 65 fd ff ff       	call   6cd4c114 <___mingw_vsnprintf+0x9c0>
6cd4c3af:	8b 45 20             	mov    0x20(%ebp),%eax
6cd4c3b2:	89 45 0c             	mov    %eax,0xc(%ebp)
6cd4c3b5:	8b 45 04             	mov    0x4(%ebp),%eax
6cd4c3b8:	0d c0 01 00 00       	or     $0x1c0,%eax
6cd4c3bd:	89 45 04             	mov    %eax,0x4(%ebp)
6cd4c3c0:	83 e0 20             	and    $0x20,%eax
6cd4c3c3:	83 c8 45             	or     $0x45,%eax
6cd4c3c6:	89 ea                	mov    %ebp,%edx
6cd4c3c8:	e8 eb f4 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c3cd:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4c3d0:	8d 44 07 ff          	lea    -0x1(%edi,%eax,1),%eax
6cd4c3d4:	89 45 08             	mov    %eax,0x8(%ebp)
6cd4c3d7:	89 e9                	mov    %ebp,%ecx
6cd4c3d9:	89 d8                	mov    %ebx,%eax
6cd4c3db:	89 f2                	mov    %esi,%edx
6cd4c3dd:	e8 66 f7 ff ff       	call   6cd4bb48 <___mingw_vsnprintf+0x3f4>
6cd4c3e2:	83 c4 2c             	add    $0x2c,%esp
6cd4c3e5:	5b                   	pop    %ebx
6cd4c3e6:	5e                   	pop    %esi
6cd4c3e7:	5f                   	pop    %edi
6cd4c3e8:	5d                   	pop    %ebp
6cd4c3e9:	c3                   	ret
6cd4c3ea:	66 90                	xchg   %ax,%ax
6cd4c3ec:	29 f8                	sub    %edi,%eax
6cd4c3ee:	89 45 08             	mov    %eax,0x8(%ebp)
6cd4c3f1:	eb a7                	jmp    6cd4c39a <___mingw_vsnprintf+0xc46>
6cd4c3f3:	bf 01 00 00 00       	mov    $0x1,%edi
6cd4c3f8:	eb 86                	jmp    6cd4c380 <___mingw_vsnprintf+0xc2c>
6cd4c3fa:	66 90                	xchg   %ax,%ax
6cd4c3fc:	55                   	push   %ebp
6cd4c3fd:	57                   	push   %edi
6cd4c3fe:	56                   	push   %esi
6cd4c3ff:	53                   	push   %ebx
6cd4c400:	83 ec 4c             	sub    $0x4c,%esp
6cd4c403:	89 c5                	mov    %eax,%ebp
6cd4c405:	8b 40 0c             	mov    0xc(%eax),%eax
6cd4c408:	85 c0                	test   %eax,%eax
6cd4c40a:	78 70                	js     6cd4c47c <___mingw_vsnprintf+0xd28>
6cd4c40c:	40                   	inc    %eax
6cd4c40d:	8b 54 24 60          	mov    0x60(%esp),%edx
6cd4c411:	8b 4c 24 64          	mov    0x64(%esp),%ecx
6cd4c415:	8b 5c 24 68          	mov    0x68(%esp),%ebx
6cd4c419:	89 54 24 28          	mov    %edx,0x28(%esp)
6cd4c41d:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
6cd4c421:	89 5c 24 30          	mov    %ebx,0x30(%esp)
6cd4c425:	8d 54 24 3c          	lea    0x3c(%esp),%edx
6cd4c429:	89 54 24 18          	mov    %edx,0x18(%esp)
6cd4c42d:	8d 54 24 38          	lea    0x38(%esp),%edx
6cd4c431:	89 54 24 14          	mov    %edx,0x14(%esp)
6cd4c435:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd4c439:	8d 74 24 28          	lea    0x28(%esp),%esi
6cd4c43d:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4c442:	89 e7                	mov    %esp,%edi
6cd4c444:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
6cd4c446:	b8 02 00 00 00       	mov    $0x2,%eax
6cd4c44b:	e8 78 f3 ff ff       	call   6cd4b7c8 <___mingw_vsnprintf+0x74>
6cd4c450:	89 c3                	mov    %eax,%ebx
6cd4c452:	8b 4c 24 38          	mov    0x38(%esp),%ecx
6cd4c456:	81 f9 00 80 ff ff    	cmp    $0xffff8000,%ecx
6cd4c45c:	74 2e                	je     6cd4c48c <___mingw_vsnprintf+0xd38>
6cd4c45e:	89 2c 24             	mov    %ebp,(%esp)
6cd4c461:	89 c2                	mov    %eax,%edx
6cd4c463:	8b 44 24 3c          	mov    0x3c(%esp),%eax
6cd4c467:	e8 c4 fe ff ff       	call   6cd4c330 <___mingw_vsnprintf+0xbdc>
6cd4c46c:	89 1c 24             	mov    %ebx,(%esp)
6cd4c46f:	e8 d0 2a 00 00       	call   6cd4ef44 <___freedtoa>
6cd4c474:	83 c4 4c             	add    $0x4c,%esp
6cd4c477:	5b                   	pop    %ebx
6cd4c478:	5e                   	pop    %esi
6cd4c479:	5f                   	pop    %edi
6cd4c47a:	5d                   	pop    %ebp
6cd4c47b:	c3                   	ret
6cd4c47c:	c7 45 0c 06 00 00 00 	movl   $0x6,0xc(%ebp)
6cd4c483:	b8 07 00 00 00       	mov    $0x7,%eax
6cd4c488:	eb 83                	jmp    6cd4c40d <___mingw_vsnprintf+0xcb9>
6cd4c48a:	66 90                	xchg   %ax,%ax
6cd4c48c:	89 e9                	mov    %ebp,%ecx
6cd4c48e:	89 c2                	mov    %eax,%edx
6cd4c490:	8b 44 24 3c          	mov    0x3c(%esp),%eax
6cd4c494:	e8 27 f6 ff ff       	call   6cd4bac0 <___mingw_vsnprintf+0x36c>
6cd4c499:	89 1c 24             	mov    %ebx,(%esp)
6cd4c49c:	e8 a3 2a 00 00       	call   6cd4ef44 <___freedtoa>
6cd4c4a1:	83 c4 4c             	add    $0x4c,%esp
6cd4c4a4:	5b                   	pop    %ebx
6cd4c4a5:	5e                   	pop    %esi
6cd4c4a6:	5f                   	pop    %edi
6cd4c4a7:	5d                   	pop    %ebp
6cd4c4a8:	c3                   	ret
6cd4c4a9:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c4ac:	55                   	push   %ebp
6cd4c4ad:	57                   	push   %edi
6cd4c4ae:	56                   	push   %esi
6cd4c4af:	53                   	push   %ebx
6cd4c4b0:	83 ec 4c             	sub    $0x4c,%esp
6cd4c4b3:	89 c3                	mov    %eax,%ebx
6cd4c4b5:	8b 40 0c             	mov    0xc(%eax),%eax
6cd4c4b8:	85 c0                	test   %eax,%eax
6cd4c4ba:	0f 88 90 00 00 00    	js     6cd4c550 <___mingw_vsnprintf+0xdfc>
6cd4c4c0:	8b 74 24 60          	mov    0x60(%esp),%esi
6cd4c4c4:	8b 7c 24 64          	mov    0x64(%esp),%edi
6cd4c4c8:	8b 6c 24 68          	mov    0x68(%esp),%ebp
6cd4c4cc:	89 74 24 28          	mov    %esi,0x28(%esp)
6cd4c4d0:	89 7c 24 2c          	mov    %edi,0x2c(%esp)
6cd4c4d4:	89 6c 24 30          	mov    %ebp,0x30(%esp)
6cd4c4d8:	8d 54 24 3c          	lea    0x3c(%esp),%edx
6cd4c4dc:	89 54 24 18          	mov    %edx,0x18(%esp)
6cd4c4e0:	8d 54 24 38          	lea    0x38(%esp),%edx
6cd4c4e4:	89 54 24 14          	mov    %edx,0x14(%esp)
6cd4c4e8:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd4c4ec:	8d 74 24 28          	lea    0x28(%esp),%esi
6cd4c4f0:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4c4f5:	89 e7                	mov    %esp,%edi
6cd4c4f7:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
6cd4c4f9:	b8 03 00 00 00       	mov    $0x3,%eax
6cd4c4fe:	e8 c5 f2 ff ff       	call   6cd4b7c8 <___mingw_vsnprintf+0x74>
6cd4c503:	89 c6                	mov    %eax,%esi
6cd4c505:	8b 4c 24 38          	mov    0x38(%esp),%ecx
6cd4c509:	81 f9 00 80 ff ff    	cmp    $0xffff8000,%ecx
6cd4c50f:	74 53                	je     6cd4c564 <___mingw_vsnprintf+0xe10>
6cd4c511:	89 1c 24             	mov    %ebx,(%esp)
6cd4c514:	89 c2                	mov    %eax,%edx
6cd4c516:	8b 44 24 3c          	mov    0x3c(%esp),%eax
6cd4c51a:	e8 f5 fb ff ff       	call   6cd4c114 <___mingw_vsnprintf+0x9c0>
6cd4c51f:	eb 0f                	jmp    6cd4c530 <___mingw_vsnprintf+0xddc>
6cd4c521:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c524:	89 da                	mov    %ebx,%edx
6cd4c526:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4c52b:	e8 88 f3 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c530:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4c533:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4c536:	89 53 08             	mov    %edx,0x8(%ebx)
6cd4c539:	85 c0                	test   %eax,%eax
6cd4c53b:	7f e7                	jg     6cd4c524 <___mingw_vsnprintf+0xdd0>
6cd4c53d:	89 34 24             	mov    %esi,(%esp)
6cd4c540:	e8 ff 29 00 00       	call   6cd4ef44 <___freedtoa>
6cd4c545:	83 c4 4c             	add    $0x4c,%esp
6cd4c548:	5b                   	pop    %ebx
6cd4c549:	5e                   	pop    %esi
6cd4c54a:	5f                   	pop    %edi
6cd4c54b:	5d                   	pop    %ebp
6cd4c54c:	c3                   	ret
6cd4c54d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c550:	c7 43 0c 06 00 00 00 	movl   $0x6,0xc(%ebx)
6cd4c557:	b8 06 00 00 00       	mov    $0x6,%eax
6cd4c55c:	e9 5f ff ff ff       	jmp    6cd4c4c0 <___mingw_vsnprintf+0xd6c>
6cd4c561:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c564:	89 d9                	mov    %ebx,%ecx
6cd4c566:	89 c2                	mov    %eax,%edx
6cd4c568:	8b 44 24 3c          	mov    0x3c(%esp),%eax
6cd4c56c:	e8 4f f5 ff ff       	call   6cd4bac0 <___mingw_vsnprintf+0x36c>
6cd4c571:	89 34 24             	mov    %esi,(%esp)
6cd4c574:	e8 cb 29 00 00       	call   6cd4ef44 <___freedtoa>
6cd4c579:	83 c4 4c             	add    $0x4c,%esp
6cd4c57c:	5b                   	pop    %ebx
6cd4c57d:	5e                   	pop    %esi
6cd4c57e:	5f                   	pop    %edi
6cd4c57f:	5d                   	pop    %ebp
6cd4c580:	c3                   	ret
6cd4c581:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c584:	55                   	push   %ebp
6cd4c585:	57                   	push   %edi
6cd4c586:	56                   	push   %esi
6cd4c587:	53                   	push   %ebx
6cd4c588:	83 ec 4c             	sub    $0x4c,%esp
6cd4c58b:	89 c3                	mov    %eax,%ebx
6cd4c58d:	8b 40 0c             	mov    0xc(%eax),%eax
6cd4c590:	83 f8 00             	cmp    $0x0,%eax
6cd4c593:	0f 8c 23 01 00 00    	jl     6cd4c6bc <___mingw_vsnprintf+0xf68>
6cd4c599:	0f 84 01 01 00 00    	je     6cd4c6a0 <___mingw_vsnprintf+0xf4c>
6cd4c59f:	8b 74 24 60          	mov    0x60(%esp),%esi
6cd4c5a3:	8b 7c 24 64          	mov    0x64(%esp),%edi
6cd4c5a7:	8b 6c 24 68          	mov    0x68(%esp),%ebp
6cd4c5ab:	89 74 24 28          	mov    %esi,0x28(%esp)
6cd4c5af:	89 7c 24 2c          	mov    %edi,0x2c(%esp)
6cd4c5b3:	89 6c 24 30          	mov    %ebp,0x30(%esp)
6cd4c5b7:	8d 54 24 3c          	lea    0x3c(%esp),%edx
6cd4c5bb:	89 54 24 18          	mov    %edx,0x18(%esp)
6cd4c5bf:	8d 54 24 38          	lea    0x38(%esp),%edx
6cd4c5c3:	89 54 24 14          	mov    %edx,0x14(%esp)
6cd4c5c7:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd4c5cb:	8d 74 24 28          	lea    0x28(%esp),%esi
6cd4c5cf:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4c5d4:	89 e7                	mov    %esp,%edi
6cd4c5d6:	f3 a5                	rep movsl %ds:(%esi),%es:(%edi)
6cd4c5d8:	b8 02 00 00 00       	mov    $0x2,%eax
6cd4c5dd:	e8 e6 f1 ff ff       	call   6cd4b7c8 <___mingw_vsnprintf+0x74>
6cd4c5e2:	89 c6                	mov    %eax,%esi
6cd4c5e4:	8b 54 24 38          	mov    0x38(%esp),%edx
6cd4c5e8:	81 fa 00 80 ff ff    	cmp    $0xffff8000,%edx
6cd4c5ee:	0f 84 e8 00 00 00    	je     6cd4c6dc <___mingw_vsnprintf+0xf88>
6cd4c5f4:	83 fa fd             	cmp    $0xfffffffd,%edx
6cd4c5f7:	7c 6b                	jl     6cd4c664 <___mingw_vsnprintf+0xf10>
6cd4c5f9:	8b 43 0c             	mov    0xc(%ebx),%eax
6cd4c5fc:	39 c2                	cmp    %eax,%edx
6cd4c5fe:	7f 64                	jg     6cd4c664 <___mingw_vsnprintf+0xf10>
6cd4c600:	f6 43 05 08          	testb  $0x8,0x5(%ebx)
6cd4c604:	0f 85 c6 00 00 00    	jne    6cd4c6d0 <___mingw_vsnprintf+0xf7c>
6cd4c60a:	31 c0                	xor    %eax,%eax
6cd4c60c:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd4c611:	89 f7                	mov    %esi,%edi
6cd4c613:	f2 ae                	repnz scas %es:(%edi),%al
6cd4c615:	f7 d1                	not    %ecx
6cd4c617:	49                   	dec    %ecx
6cd4c618:	29 d1                	sub    %edx,%ecx
6cd4c61a:	89 4b 0c             	mov    %ecx,0xc(%ebx)
6cd4c61d:	85 c9                	test   %ecx,%ecx
6cd4c61f:	0f 88 c7 00 00 00    	js     6cd4c6ec <___mingw_vsnprintf+0xf98>
6cd4c625:	89 1c 24             	mov    %ebx,(%esp)
6cd4c628:	89 d1                	mov    %edx,%ecx
6cd4c62a:	89 f2                	mov    %esi,%edx
6cd4c62c:	8b 44 24 3c          	mov    0x3c(%esp),%eax
6cd4c630:	e8 df fa ff ff       	call   6cd4c114 <___mingw_vsnprintf+0x9c0>
6cd4c635:	eb 0d                	jmp    6cd4c644 <___mingw_vsnprintf+0xef0>
6cd4c637:	90                   	nop
6cd4c638:	89 da                	mov    %ebx,%edx
6cd4c63a:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4c63f:	e8 74 f2 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4c644:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4c647:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4c64a:	89 53 08             	mov    %edx,0x8(%ebx)
6cd4c64d:	85 c0                	test   %eax,%eax
6cd4c64f:	7f e7                	jg     6cd4c638 <___mingw_vsnprintf+0xee4>
6cd4c651:	89 34 24             	mov    %esi,(%esp)
6cd4c654:	e8 eb 28 00 00       	call   6cd4ef44 <___freedtoa>
6cd4c659:	83 c4 4c             	add    $0x4c,%esp
6cd4c65c:	5b                   	pop    %ebx
6cd4c65d:	5e                   	pop    %esi
6cd4c65e:	5f                   	pop    %edi
6cd4c65f:	5d                   	pop    %ebp
6cd4c660:	c3                   	ret
6cd4c661:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c664:	f6 43 05 08          	testb  $0x8,0x5(%ebx)
6cd4c668:	75 4a                	jne    6cd4c6b4 <___mingw_vsnprintf+0xf60>
6cd4c66a:	31 c0                	xor    %eax,%eax
6cd4c66c:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd4c671:	89 f7                	mov    %esi,%edi
6cd4c673:	f2 ae                	repnz scas %es:(%edi),%al
6cd4c675:	f7 d1                	not    %ecx
6cd4c677:	83 e9 02             	sub    $0x2,%ecx
6cd4c67a:	89 4b 0c             	mov    %ecx,0xc(%ebx)
6cd4c67d:	89 1c 24             	mov    %ebx,(%esp)
6cd4c680:	89 d1                	mov    %edx,%ecx
6cd4c682:	89 f2                	mov    %esi,%edx
6cd4c684:	8b 44 24 3c          	mov    0x3c(%esp),%eax
6cd4c688:	e8 a3 fc ff ff       	call   6cd4c330 <___mingw_vsnprintf+0xbdc>
6cd4c68d:	89 34 24             	mov    %esi,(%esp)
6cd4c690:	e8 af 28 00 00       	call   6cd4ef44 <___freedtoa>
6cd4c695:	83 c4 4c             	add    $0x4c,%esp
6cd4c698:	5b                   	pop    %ebx
6cd4c699:	5e                   	pop    %esi
6cd4c69a:	5f                   	pop    %edi
6cd4c69b:	5d                   	pop    %ebp
6cd4c69c:	c3                   	ret
6cd4c69d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c6a0:	c7 43 0c 01 00 00 00 	movl   $0x1,0xc(%ebx)
6cd4c6a7:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4c6ac:	e9 ee fe ff ff       	jmp    6cd4c59f <___mingw_vsnprintf+0xe4b>
6cd4c6b1:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c6b4:	ff 4b 0c             	decl   0xc(%ebx)
6cd4c6b7:	eb c4                	jmp    6cd4c67d <___mingw_vsnprintf+0xf29>
6cd4c6b9:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c6bc:	c7 43 0c 06 00 00 00 	movl   $0x6,0xc(%ebx)
6cd4c6c3:	b8 06 00 00 00       	mov    $0x6,%eax
6cd4c6c8:	e9 d2 fe ff ff       	jmp    6cd4c59f <___mingw_vsnprintf+0xe4b>
6cd4c6cd:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c6d0:	29 d0                	sub    %edx,%eax
6cd4c6d2:	89 43 0c             	mov    %eax,0xc(%ebx)
6cd4c6d5:	e9 4b ff ff ff       	jmp    6cd4c625 <___mingw_vsnprintf+0xed1>
6cd4c6da:	66 90                	xchg   %ax,%ax
6cd4c6dc:	89 d9                	mov    %ebx,%ecx
6cd4c6de:	89 c2                	mov    %eax,%edx
6cd4c6e0:	8b 44 24 3c          	mov    0x3c(%esp),%eax
6cd4c6e4:	e8 d7 f3 ff ff       	call   6cd4bac0 <___mingw_vsnprintf+0x36c>
6cd4c6e9:	eb a2                	jmp    6cd4c68d <___mingw_vsnprintf+0xf39>
6cd4c6eb:	90                   	nop
6cd4c6ec:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4c6ef:	85 c0                	test   %eax,%eax
6cd4c6f1:	0f 8e 2e ff ff ff    	jle    6cd4c625 <___mingw_vsnprintf+0xed1>
6cd4c6f7:	8d 04 01             	lea    (%ecx,%eax,1),%eax
6cd4c6fa:	89 43 08             	mov    %eax,0x8(%ebx)
6cd4c6fd:	e9 23 ff ff ff       	jmp    6cd4c625 <___mingw_vsnprintf+0xed1>
6cd4c702:	66 90                	xchg   %ax,%ax
6cd4c704:	55                   	push   %ebp
6cd4c705:	57                   	push   %edi
6cd4c706:	56                   	push   %esi
6cd4c707:	53                   	push   %ebx
6cd4c708:	83 ec 6c             	sub    $0x6c,%esp
6cd4c70b:	db ac 24 80 00 00 00 	fldt   0x80(%esp)
6cd4c712:	89 c3                	mov    %eax,%ebx
6cd4c714:	d9 c0                	fld    %st(0)
6cd4c716:	db 7c 24 50          	fstpt  0x50(%esp)
6cd4c71a:	d9 e5                	fxam
6cd4c71c:	9b df e0             	fstsw  %ax
6cd4c71f:	25 00 45 00 00       	and    $0x4500,%eax
6cd4c724:	3d 00 01 00 00       	cmp    $0x100,%eax
6cd4c729:	0f 84 6d 04 00 00    	je     6cd4cb9c <___mingw_vsnprintf+0x1448>
6cd4c72f:	8b 54 24 58          	mov    0x58(%esp),%edx
6cd4c733:	89 d6                	mov    %edx,%esi
6cd4c735:	81 e6 00 80 00 00    	and    $0x8000,%esi
6cd4c73b:	0f 85 db 01 00 00    	jne    6cd4c91c <___mingw_vsnprintf+0x11c8>
6cd4c741:	d9 e5                	fxam
6cd4c743:	9b df e0             	fstsw  %ax
6cd4c746:	dd d8                	fstp   %st(0)
6cd4c748:	25 00 45 00 00       	and    $0x4500,%eax
6cd4c74d:	3d 00 05 00 00       	cmp    $0x500,%eax
6cd4c752:	0f 84 5a 04 00 00    	je     6cd4cbb2 <___mingw_vsnprintf+0x145e>
6cd4c758:	81 e2 ff 7f 00 00    	and    $0x7fff,%edx
6cd4c75e:	0f 84 c4 01 00 00    	je     6cd4c928 <___mingw_vsnprintf+0x11d4>
6cd4c764:	81 ea ff 3f 00 00    	sub    $0x3fff,%edx
6cd4c76a:	66 89 54 24 0e       	mov    %dx,0xe(%esp)
6cd4c76f:	8b 54 24 50          	mov    0x50(%esp),%edx
6cd4c773:	8b 4c 24 54          	mov    0x54(%esp),%ecx
6cd4c777:	8b 6b 0c             	mov    0xc(%ebx),%ebp
6cd4c77a:	83 fd 0e             	cmp    $0xe,%ebp
6cd4c77d:	0f 87 9b 00 00 00    	ja     6cd4c81e <___mingw_vsnprintf+0x10ca>
6cd4c783:	81 f9 ff ff ff 7f    	cmp    $0x7fffffff,%ecx
6cd4c789:	77 16                	ja     6cd4c7a1 <___mingw_vsnprintf+0x104d>
6cd4c78b:	66 8b 44 24 0e       	mov    0xe(%esp),%ax
6cd4c790:	01 d2                	add    %edx,%edx
6cd4c792:	11 c9                	adc    %ecx,%ecx
6cd4c794:	81 f9 ff ff ff 7f    	cmp    $0x7fffffff,%ecx
6cd4c79a:	76 f4                	jbe    6cd4c790 <___mingw_vsnprintf+0x103c>
6cd4c79c:	66 89 44 24 0e       	mov    %ax,0xe(%esp)
6cd4c7a1:	89 d6                	mov    %edx,%esi
6cd4c7a3:	89 cf                	mov    %ecx,%edi
6cd4c7a5:	0f ac fe 01          	shrd   $0x1,%edi,%esi
6cd4c7a9:	d1 ef                	shr    %edi
6cd4c7ab:	89 74 24 10          	mov    %esi,0x10(%esp)
6cd4c7af:	89 7c 24 14          	mov    %edi,0x14(%esp)
6cd4c7b3:	b9 0e 00 00 00       	mov    $0xe,%ecx
6cd4c7b8:	29 e9                	sub    %ebp,%ecx
6cd4c7ba:	c1 e1 02             	shl    $0x2,%ecx
6cd4c7bd:	be 04 00 00 00       	mov    $0x4,%esi
6cd4c7c2:	31 ff                	xor    %edi,%edi
6cd4c7c4:	0f a5 f7             	shld   %cl,%esi,%edi
6cd4c7c7:	d3 e6                	shl    %cl,%esi
6cd4c7c9:	f6 c1 20             	test   $0x20,%cl
6cd4c7cc:	74 04                	je     6cd4c7d2 <___mingw_vsnprintf+0x107e>
6cd4c7ce:	89 f7                	mov    %esi,%edi
6cd4c7d0:	31 f6                	xor    %esi,%esi
6cd4c7d2:	01 74 24 10          	add    %esi,0x10(%esp)
6cd4c7d6:	11 7c 24 14          	adc    %edi,0x14(%esp)
6cd4c7da:	8b 44 24 14          	mov    0x14(%esp),%eax
6cd4c7de:	85 c0                	test   %eax,%eax
6cd4c7e0:	0f 88 ac 03 00 00    	js     6cd4cb92 <___mingw_vsnprintf+0x143e>
6cd4c7e6:	8b 44 24 10          	mov    0x10(%esp),%eax
6cd4c7ea:	8b 54 24 14          	mov    0x14(%esp),%edx
6cd4c7ee:	01 44 24 10          	add    %eax,0x10(%esp)
6cd4c7f2:	11 54 24 14          	adc    %edx,0x14(%esp)
6cd4c7f6:	ba 0f 00 00 00       	mov    $0xf,%edx
6cd4c7fb:	29 ea                	sub    %ebp,%edx
6cd4c7fd:	8d 0c 95 00 00 00 00 	lea    0x0(,%edx,4),%ecx
6cd4c804:	8b 74 24 10          	mov    0x10(%esp),%esi
6cd4c808:	8b 7c 24 14          	mov    0x14(%esp),%edi
6cd4c80c:	0f ad fe             	shrd   %cl,%edi,%esi
6cd4c80f:	d3 ef                	shr    %cl,%edi
6cd4c811:	f6 c1 20             	test   $0x20,%cl
6cd4c814:	74 04                	je     6cd4c81a <___mingw_vsnprintf+0x10c6>
6cd4c816:	89 fe                	mov    %edi,%esi
6cd4c818:	31 ff                	xor    %edi,%edi
6cd4c81a:	89 f2                	mov    %esi,%edx
6cd4c81c:	89 f9                	mov    %edi,%ecx
6cd4c81e:	89 cf                	mov    %ecx,%edi
6cd4c820:	09 d7                	or     %edx,%edi
6cd4c822:	0f 84 9d 03 00 00    	je     6cd4cbc5 <___mingw_vsnprintf+0x1471>
6cd4c828:	8b 73 04             	mov    0x4(%ebx),%esi
6cd4c82b:	89 74 24 1c          	mov    %esi,0x1c(%esp)
6cd4c82f:	89 74 24 20          	mov    %esi,0x20(%esp)
6cd4c833:	8d 7c 24 3e          	lea    0x3e(%esp),%edi
6cd4c837:	89 7c 24 24          	mov    %edi,0x24(%esp)
6cd4c83b:	89 fe                	mov    %edi,%esi
6cd4c83d:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
6cd4c841:	81 e5 00 08 00 00    	and    $0x800,%ebp
6cd4c847:	89 6c 24 2c          	mov    %ebp,0x2c(%esp)
6cd4c84b:	8a 44 24 1c          	mov    0x1c(%esp),%al
6cd4c84f:	83 e0 20             	and    $0x20,%eax
6cd4c852:	88 44 24 28          	mov    %al,0x28(%esp)
6cd4c856:	66 8b 44 24 0e       	mov    0xe(%esp),%ax
6cd4c85b:	89 5c 24 10          	mov    %ebx,0x10(%esp)
6cd4c85f:	eb 46                	jmp    6cd4c8a7 <___mingw_vsnprintf+0x1153>
6cd4c861:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c864:	8b 6c 24 10          	mov    0x10(%esp),%ebp
6cd4c868:	8b 7d 0c             	mov    0xc(%ebp),%edi
6cd4c86b:	85 ff                	test   %edi,%edi
6cd4c86d:	7e 08                	jle    6cd4c877 <___mingw_vsnprintf+0x1123>
6cd4c86f:	4f                   	dec    %edi
6cd4c870:	8b 6c 24 10          	mov    0x10(%esp),%ebp
6cd4c874:	89 7d 0c             	mov    %edi,0xc(%ebp)
6cd4c877:	0f ac ca 04          	shrd   $0x4,%ecx,%edx
6cd4c87b:	c1 e9 04             	shr    $0x4,%ecx
6cd4c87e:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
6cd4c882:	89 7c 24 20          	mov    %edi,0x20(%esp)
6cd4c886:	85 db                	test   %ebx,%ebx
6cd4c888:	74 7a                	je     6cd4c904 <___mingw_vsnprintf+0x11b0>
6cd4c88a:	83 fb 09             	cmp    $0x9,%ebx
6cd4c88d:	0f 8e 82 00 00 00    	jle    6cd4c915 <___mingw_vsnprintf+0x11c1>
6cd4c893:	83 c3 37             	add    $0x37,%ebx
6cd4c896:	0b 5c 24 28          	or     0x28(%esp),%ebx
6cd4c89a:	88 1e                	mov    %bl,(%esi)
6cd4c89c:	46                   	inc    %esi
6cd4c89d:	89 cb                	mov    %ecx,%ebx
6cd4c89f:	09 d3                	or     %edx,%ebx
6cd4c8a1:	0f 84 b9 00 00 00    	je     6cd4c960 <___mingw_vsnprintf+0x120c>
6cd4c8a7:	89 d3                	mov    %edx,%ebx
6cd4c8a9:	83 e3 0f             	and    $0xf,%ebx
6cd4c8ac:	89 dd                	mov    %ebx,%ebp
6cd4c8ae:	c1 fd 1f             	sar    $0x1f,%ebp
6cd4c8b1:	31 cd                	xor    %ecx,%ebp
6cd4c8b3:	89 d7                	mov    %edx,%edi
6cd4c8b5:	31 df                	xor    %ebx,%edi
6cd4c8b7:	09 fd                	or     %edi,%ebp
6cd4c8b9:	75 a9                	jne    6cd4c864 <___mingw_vsnprintf+0x1110>
6cd4c8bb:	3b 74 24 24          	cmp    0x24(%esp),%esi
6cd4c8bf:	77 13                	ja     6cd4c8d4 <___mingw_vsnprintf+0x1180>
6cd4c8c1:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
6cd4c8c5:	85 ff                	test   %edi,%edi
6cd4c8c7:	75 0b                	jne    6cd4c8d4 <___mingw_vsnprintf+0x1180>
6cd4c8c9:	8b 7c 24 10          	mov    0x10(%esp),%edi
6cd4c8cd:	8b 6f 0c             	mov    0xc(%edi),%ebp
6cd4c8d0:	85 ed                	test   %ebp,%ebp
6cd4c8d2:	7e 0c                	jle    6cd4c8e0 <___mingw_vsnprintf+0x118c>
6cd4c8d4:	c6 06 2e             	movb   $0x2e,(%esi)
6cd4c8d7:	46                   	inc    %esi
6cd4c8d8:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
6cd4c8dc:	89 6c 24 20          	mov    %ebp,0x20(%esp)
6cd4c8e0:	89 d7                	mov    %edx,%edi
6cd4c8e2:	83 f7 01             	xor    $0x1,%edi
6cd4c8e5:	09 cf                	or     %ecx,%edi
6cd4c8e7:	74 13                	je     6cd4c8fc <___mingw_vsnprintf+0x11a8>
6cd4c8e9:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c8ec:	48                   	dec    %eax
6cd4c8ed:	0f ac ca 01          	shrd   $0x1,%ecx,%edx
6cd4c8f1:	d1 e9                	shr    %ecx
6cd4c8f3:	89 d7                	mov    %edx,%edi
6cd4c8f5:	83 f7 01             	xor    $0x1,%edi
6cd4c8f8:	09 cf                	or     %ecx,%edi
6cd4c8fa:	75 f0                	jne    6cd4c8ec <___mingw_vsnprintf+0x1198>
6cd4c8fc:	31 d2                	xor    %edx,%edx
6cd4c8fe:	31 c9                	xor    %ecx,%ecx
6cd4c900:	85 db                	test   %ebx,%ebx
6cd4c902:	75 86                	jne    6cd4c88a <___mingw_vsnprintf+0x1136>
6cd4c904:	3b 74 24 24          	cmp    0x24(%esp),%esi
6cd4c908:	77 0b                	ja     6cd4c915 <___mingw_vsnprintf+0x11c1>
6cd4c90a:	8b 6c 24 10          	mov    0x10(%esp),%ebp
6cd4c90e:	8b 7d 0c             	mov    0xc(%ebp),%edi
6cd4c911:	85 ff                	test   %edi,%edi
6cd4c913:	78 88                	js     6cd4c89d <___mingw_vsnprintf+0x1149>
6cd4c915:	83 c3 30             	add    $0x30,%ebx
6cd4c918:	eb 80                	jmp    6cd4c89a <___mingw_vsnprintf+0x1146>
6cd4c91a:	66 90                	xchg   %ax,%ax
6cd4c91c:	81 4b 04 80 00 00 00 	orl    $0x80,0x4(%ebx)
6cd4c923:	e9 19 fe ff ff       	jmp    6cd4c741 <___mingw_vsnprintf+0xfed>
6cd4c928:	8b 54 24 50          	mov    0x50(%esp),%edx
6cd4c92c:	8b 4c 24 54          	mov    0x54(%esp),%ecx
6cd4c930:	89 c8                	mov    %ecx,%eax
6cd4c932:	09 d0                	or     %edx,%eax
6cd4c934:	0f 84 f2 01 00 00    	je     6cd4cb2c <___mingw_vsnprintf+0x13d8>
6cd4c93a:	85 c9                	test   %ecx,%ecx
6cd4c93c:	0f 88 c2 02 00 00    	js     6cd4cc04 <___mingw_vsnprintf+0x14b0>
6cd4c942:	be 01 c0 ff ff       	mov    $0xffffc001,%esi
6cd4c947:	90                   	nop
6cd4c948:	01 d2                	add    %edx,%edx
6cd4c94a:	11 c9                	adc    %ecx,%ecx
6cd4c94c:	89 f0                	mov    %esi,%eax
6cd4c94e:	4e                   	dec    %esi
6cd4c94f:	85 c9                	test   %ecx,%ecx
6cd4c951:	79 f5                	jns    6cd4c948 <___mingw_vsnprintf+0x11f4>
6cd4c953:	66 89 44 24 0e       	mov    %ax,0xe(%esp)
6cd4c958:	e9 1a fe ff ff       	jmp    6cd4c777 <___mingw_vsnprintf+0x1023>
6cd4c95d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4c960:	66 89 44 24 0e       	mov    %ax,0xe(%esp)
6cd4c965:	8b 5c 24 10          	mov    0x10(%esp),%ebx
6cd4c969:	3b 74 24 24          	cmp    0x24(%esp),%esi
6cd4c96d:	0f 84 8c 02 00 00    	je     6cd4cbff <___mingw_vsnprintf+0x14ab>
6cd4c973:	8b 6b 08             	mov    0x8(%ebx),%ebp
6cd4c976:	89 6c 24 28          	mov    %ebp,0x28(%esp)
6cd4c97a:	85 ed                	test   %ebp,%ebp
6cd4c97c:	0f 8e 8f 01 00 00    	jle    6cd4cb11 <___mingw_vsnprintf+0x13bd>
6cd4c982:	89 f2                	mov    %esi,%edx
6cd4c984:	2b 54 24 24          	sub    0x24(%esp),%edx
6cd4c988:	0f bf 4c 24 0e       	movswl 0xe(%esp),%ecx
6cd4c98d:	89 4c 24 10          	mov    %ecx,0x10(%esp)
6cd4c991:	8b 43 0c             	mov    0xc(%ebx),%eax
6cd4c994:	85 c0                	test   %eax,%eax
6cd4c996:	7e 02                	jle    6cd4c99a <___mingw_vsnprintf+0x1246>
6cd4c998:	01 c2                	add    %eax,%edx
6cd4c99a:	8b 44 24 1c          	mov    0x1c(%esp),%eax
6cd4c99e:	25 c0 01 00 00       	and    $0x1c0,%eax
6cd4c9a3:	83 f8 01             	cmp    $0x1,%eax
6cd4c9a6:	19 c0                	sbb    %eax,%eax
6cd4c9a8:	8d 6c 02 06          	lea    0x6(%edx,%eax,1),%ebp
6cd4c9ac:	b9 67 66 66 66       	mov    $0x66666667,%ecx
6cd4c9b1:	8b 44 24 10          	mov    0x10(%esp),%eax
6cd4c9b5:	f7 e9                	imul   %ecx
6cd4c9b7:	89 d1                	mov    %edx,%ecx
6cd4c9b9:	c1 f9 02             	sar    $0x2,%ecx
6cd4c9bc:	8b 44 24 10          	mov    0x10(%esp),%eax
6cd4c9c0:	c1 f8 1f             	sar    $0x1f,%eax
6cd4c9c3:	29 c1                	sub    %eax,%ecx
6cd4c9c5:	0f 84 2a 02 00 00    	je     6cd4cbf5 <___mingw_vsnprintf+0x14a1>
6cd4c9cb:	bf 02 00 00 00       	mov    $0x2,%edi
6cd4c9d0:	45                   	inc    %ebp
6cd4c9d1:	47                   	inc    %edi
6cd4c9d2:	b8 67 66 66 66       	mov    $0x66666667,%eax
6cd4c9d7:	f7 e9                	imul   %ecx
6cd4c9d9:	c1 fa 02             	sar    $0x2,%edx
6cd4c9dc:	c1 f9 1f             	sar    $0x1f,%ecx
6cd4c9df:	29 ca                	sub    %ecx,%edx
6cd4c9e1:	89 d1                	mov    %edx,%ecx
6cd4c9e3:	75 eb                	jne    6cd4c9d0 <___mingw_vsnprintf+0x127c>
6cd4c9e5:	3b 6c 24 28          	cmp    0x28(%esp),%ebp
6cd4c9e9:	0f 8d 05 01 00 00    	jge    6cd4caf4 <___mingw_vsnprintf+0x13a0>
6cd4c9ef:	8b 44 24 28          	mov    0x28(%esp),%eax
6cd4c9f3:	29 e8                	sub    %ebp,%eax
6cd4c9f5:	89 43 08             	mov    %eax,0x8(%ebx)
6cd4c9f8:	f7 44 24 1c 00 06 00 	testl  $0x600,0x1c(%esp)
6cd4c9ff:	00 
6cd4ca00:	0f 84 32 01 00 00    	je     6cd4cb38 <___mingw_vsnprintf+0x13e4>
6cd4ca06:	0f bf ff             	movswl %di,%edi
6cd4ca09:	f6 44 24 20 80       	testb  $0x80,0x20(%esp)
6cd4ca0e:	0f 85 ec 00 00 00    	jne    6cd4cb00 <___mingw_vsnprintf+0x13ac>
6cd4ca14:	f7 44 24 20 00 01 00 	testl  $0x100,0x20(%esp)
6cd4ca1b:	00 
6cd4ca1c:	0f 85 4e 01 00 00    	jne    6cd4cb70 <___mingw_vsnprintf+0x141c>
6cd4ca22:	f6 44 24 20 40       	testb  $0x40,0x20(%esp)
6cd4ca27:	0f 85 54 01 00 00    	jne    6cd4cb81 <___mingw_vsnprintf+0x142d>
6cd4ca2d:	89 da                	mov    %ebx,%edx
6cd4ca2f:	b8 30 00 00 00       	mov    $0x30,%eax
6cd4ca34:	e8 7f ee ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4ca39:	8b 43 04             	mov    0x4(%ebx),%eax
6cd4ca3c:	83 e0 20             	and    $0x20,%eax
6cd4ca3f:	83 c8 58             	or     $0x58,%eax
6cd4ca42:	89 da                	mov    %ebx,%edx
6cd4ca44:	e8 6f ee ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4ca49:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4ca4c:	85 c0                	test   %eax,%eax
6cd4ca4e:	7e 25                	jle    6cd4ca75 <___mingw_vsnprintf+0x1321>
6cd4ca50:	f6 43 05 02          	testb  $0x2,0x5(%ebx)
6cd4ca54:	74 1f                	je     6cd4ca75 <___mingw_vsnprintf+0x1321>
6cd4ca56:	48                   	dec    %eax
6cd4ca57:	89 43 08             	mov    %eax,0x8(%ebx)
6cd4ca5a:	66 90                	xchg   %ax,%ax
6cd4ca5c:	89 da                	mov    %ebx,%edx
6cd4ca5e:	b8 30 00 00 00       	mov    $0x30,%eax
6cd4ca63:	e8 50 ee ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4ca68:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4ca6b:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4ca6e:	89 53 08             	mov    %edx,0x8(%ebx)
6cd4ca71:	85 c0                	test   %eax,%eax
6cd4ca73:	7f e7                	jg     6cd4ca5c <___mingw_vsnprintf+0x1308>
6cd4ca75:	3b 74 24 24          	cmp    0x24(%esp),%esi
6cd4ca79:	76 35                	jbe    6cd4cab0 <___mingw_vsnprintf+0x135c>
6cd4ca7b:	8b 6c 24 24          	mov    0x24(%esp),%ebp
6cd4ca7f:	eb 0e                	jmp    6cd4ca8f <___mingw_vsnprintf+0x133b>
6cd4ca81:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ca84:	89 da                	mov    %ebx,%edx
6cd4ca86:	e8 2d ee ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4ca8b:	39 ee                	cmp    %ebp,%esi
6cd4ca8d:	76 21                	jbe    6cd4cab0 <___mingw_vsnprintf+0x135c>
6cd4ca8f:	4e                   	dec    %esi
6cd4ca90:	0f be 06             	movsbl (%esi),%eax
6cd4ca93:	83 f8 2e             	cmp    $0x2e,%eax
6cd4ca96:	75 ec                	jne    6cd4ca84 <___mingw_vsnprintf+0x1330>
6cd4ca98:	89 d8                	mov    %ebx,%eax
6cd4ca9a:	e8 81 f5 ff ff       	call   6cd4c020 <___mingw_vsnprintf+0x8cc>
6cd4ca9f:	eb ea                	jmp    6cd4ca8b <___mingw_vsnprintf+0x1337>
6cd4caa1:	8d 76 00             	lea    0x0(%esi),%esi
6cd4caa4:	89 da                	mov    %ebx,%edx
6cd4caa6:	b8 30 00 00 00       	mov    $0x30,%eax
6cd4caab:	e8 08 ee ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4cab0:	8b 43 0c             	mov    0xc(%ebx),%eax
6cd4cab3:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4cab6:	89 53 0c             	mov    %edx,0xc(%ebx)
6cd4cab9:	85 c0                	test   %eax,%eax
6cd4cabb:	7f e7                	jg     6cd4caa4 <___mingw_vsnprintf+0x1350>
6cd4cabd:	8b 43 04             	mov    0x4(%ebx),%eax
6cd4cac0:	83 e0 20             	and    $0x20,%eax
6cd4cac3:	83 c8 50             	or     $0x50,%eax
6cd4cac6:	89 da                	mov    %ebx,%edx
6cd4cac8:	e8 eb ed ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4cacd:	01 7b 08             	add    %edi,0x8(%ebx)
6cd4cad0:	81 4b 04 c0 01 00 00 	orl    $0x1c0,0x4(%ebx)
6cd4cad7:	8b 74 24 10          	mov    0x10(%esp),%esi
6cd4cadb:	89 f7                	mov    %esi,%edi
6cd4cadd:	c1 ff 1f             	sar    $0x1f,%edi
6cd4cae0:	89 f0                	mov    %esi,%eax
6cd4cae2:	89 fa                	mov    %edi,%edx
6cd4cae4:	89 d9                	mov    %ebx,%ecx
6cd4cae6:	e8 5d f0 ff ff       	call   6cd4bb48 <___mingw_vsnprintf+0x3f4>
6cd4caeb:	83 c4 6c             	add    $0x6c,%esp
6cd4caee:	5b                   	pop    %ebx
6cd4caef:	5e                   	pop    %esi
6cd4caf0:	5f                   	pop    %edi
6cd4caf1:	5d                   	pop    %ebp
6cd4caf2:	c3                   	ret
6cd4caf3:	90                   	nop
6cd4caf4:	c7 43 08 ff ff ff ff 	movl   $0xffffffff,0x8(%ebx)
6cd4cafb:	e9 06 ff ff ff       	jmp    6cd4ca06 <___mingw_vsnprintf+0x12b2>
6cd4cb00:	89 da                	mov    %ebx,%edx
6cd4cb02:	b8 2d 00 00 00       	mov    $0x2d,%eax
6cd4cb07:	e8 ac ed ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4cb0c:	e9 1c ff ff ff       	jmp    6cd4ca2d <___mingw_vsnprintf+0x12d9>
6cd4cb11:	8b 44 24 1c          	mov    0x1c(%esp),%eax
6cd4cb15:	89 44 24 20          	mov    %eax,0x20(%esp)
6cd4cb19:	bf 02 00 00 00       	mov    $0x2,%edi
6cd4cb1e:	0f bf 54 24 0e       	movswl 0xe(%esp),%edx
6cd4cb23:	89 54 24 10          	mov    %edx,0x10(%esp)
6cd4cb27:	e9 dd fe ff ff       	jmp    6cd4ca09 <___mingw_vsnprintf+0x12b5>
6cd4cb2c:	66 c7 44 24 0e 00 00 	movw   $0x0,0xe(%esp)
6cd4cb33:	e9 3f fc ff ff       	jmp    6cd4c777 <___mingw_vsnprintf+0x1023>
6cd4cb38:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4cb3b:	89 53 08             	mov    %edx,0x8(%ebx)
6cd4cb3e:	85 c0                	test   %eax,%eax
6cd4cb40:	0f 8e c0 fe ff ff    	jle    6cd4ca06 <___mingw_vsnprintf+0x12b2>
6cd4cb46:	66 90                	xchg   %ax,%ax
6cd4cb48:	89 da                	mov    %ebx,%edx
6cd4cb4a:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4cb4f:	e8 64 ed ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4cb54:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4cb57:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4cb5a:	89 53 08             	mov    %edx,0x8(%ebx)
6cd4cb5d:	85 c0                	test   %eax,%eax
6cd4cb5f:	7f e7                	jg     6cd4cb48 <___mingw_vsnprintf+0x13f4>
6cd4cb61:	8b 53 04             	mov    0x4(%ebx),%edx
6cd4cb64:	89 54 24 20          	mov    %edx,0x20(%esp)
6cd4cb68:	0f bf ff             	movswl %di,%edi
6cd4cb6b:	e9 99 fe ff ff       	jmp    6cd4ca09 <___mingw_vsnprintf+0x12b5>
6cd4cb70:	89 da                	mov    %ebx,%edx
6cd4cb72:	b8 2b 00 00 00       	mov    $0x2b,%eax
6cd4cb77:	e8 3c ed ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4cb7c:	e9 ac fe ff ff       	jmp    6cd4ca2d <___mingw_vsnprintf+0x12d9>
6cd4cb81:	89 da                	mov    %ebx,%edx
6cd4cb83:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4cb88:	e8 2b ed ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4cb8d:	e9 9b fe ff ff       	jmp    6cd4ca2d <___mingw_vsnprintf+0x12d9>
6cd4cb92:	66 ff 44 24 0e       	incw   0xe(%esp)
6cd4cb97:	e9 5a fc ff ff       	jmp    6cd4c7f6 <___mingw_vsnprintf+0x10a2>
6cd4cb9c:	dd d8                	fstp   %st(0)
6cd4cb9e:	89 d9                	mov    %ebx,%ecx
6cd4cba0:	ba 98 47 d5 6c       	mov    $0x6cd54798,%edx
6cd4cba5:	66 31 c0             	xor    %ax,%ax
6cd4cba8:	e8 13 ef ff ff       	call   6cd4bac0 <___mingw_vsnprintf+0x36c>
6cd4cbad:	e9 39 ff ff ff       	jmp    6cd4caeb <___mingw_vsnprintf+0x1397>
6cd4cbb2:	89 d9                	mov    %ebx,%ecx
6cd4cbb4:	ba 9c 47 d5 6c       	mov    $0x6cd5479c,%edx
6cd4cbb9:	89 f0                	mov    %esi,%eax
6cd4cbbb:	e8 00 ef ff ff       	call   6cd4bac0 <___mingw_vsnprintf+0x36c>
6cd4cbc0:	e9 26 ff ff ff       	jmp    6cd4caeb <___mingw_vsnprintf+0x1397>
6cd4cbc5:	8b 43 04             	mov    0x4(%ebx),%eax
6cd4cbc8:	89 44 24 1c          	mov    %eax,0x1c(%esp)
6cd4cbcc:	8d 54 24 3e          	lea    0x3e(%esp),%edx
6cd4cbd0:	89 54 24 24          	mov    %edx,0x24(%esp)
6cd4cbd4:	85 ed                	test   %ebp,%ebp
6cd4cbd6:	7e 38                	jle    6cd4cc10 <___mingw_vsnprintf+0x14bc>
6cd4cbd8:	c6 44 24 3e 2e       	movb   $0x2e,0x3e(%esp)
6cd4cbdd:	8d 74 24 40          	lea    0x40(%esp),%esi
6cd4cbe1:	8d 54 24 3f          	lea    0x3f(%esp),%edx
6cd4cbe5:	c6 02 30             	movb   $0x30,(%edx)
6cd4cbe8:	8b 7c 24 1c          	mov    0x1c(%esp),%edi
6cd4cbec:	89 7c 24 20          	mov    %edi,0x20(%esp)
6cd4cbf0:	e9 7e fd ff ff       	jmp    6cd4c973 <___mingw_vsnprintf+0x121f>
6cd4cbf5:	bf 02 00 00 00       	mov    $0x2,%edi
6cd4cbfa:	e9 e6 fd ff ff       	jmp    6cd4c9e5 <___mingw_vsnprintf+0x1291>
6cd4cbff:	8b 6b 0c             	mov    0xc(%ebx),%ebp
6cd4cc02:	eb d0                	jmp    6cd4cbd4 <___mingw_vsnprintf+0x1480>
6cd4cc04:	66 c7 44 24 0e 02 c0 	movw   $0xc002,0xe(%esp)
6cd4cc0b:	e9 67 fb ff ff       	jmp    6cd4c777 <___mingw_vsnprintf+0x1023>
6cd4cc10:	f7 44 24 1c 00 08 00 	testl  $0x800,0x1c(%esp)
6cd4cc17:	00 
6cd4cc18:	75 be                	jne    6cd4cbd8 <___mingw_vsnprintf+0x1484>
6cd4cc1a:	8d 74 24 3f          	lea    0x3f(%esp),%esi
6cd4cc1e:	8b 54 24 24          	mov    0x24(%esp),%edx
6cd4cc22:	eb c1                	jmp    6cd4cbe5 <___mingw_vsnprintf+0x1491>

6cd4cc24 <___mingw_pformat>:
6cd4cc24:	55                   	push   %ebp
6cd4cc25:	57                   	push   %edi
6cd4cc26:	56                   	push   %esi
6cd4cc27:	53                   	push   %ebx
6cd4cc28:	83 ec 7c             	sub    $0x7c,%esp
6cd4cc2b:	8b b4 24 9c 00 00 00 	mov    0x9c(%esp),%esi
6cd4cc32:	8b ac 24 a0 00 00 00 	mov    0xa0(%esp),%ebp
6cd4cc39:	81 a4 24 90 00 00 00 	andl   $0x3000,0x90(%esp)
6cd4cc40:	00 30 00 00 
6cd4cc44:	c7 04 24 b5 47 d5 6c 	movl   $0x6cd547b5,(%esp)
6cd4cc4b:	e8 dc 31 00 00       	call   6cd4fe2c <_getenv>
6cd4cc50:	85 c0                	test   %eax,%eax
6cd4cc52:	74 0f                	je     6cd4cc63 <___mingw_pformat+0x3f>
6cd4cc54:	0f be 00             	movsbl (%eax),%eax
6cd4cc57:	83 e8 30             	sub    $0x30,%eax
6cd4cc5a:	83 f8 02             	cmp    $0x2,%eax
6cd4cc5d:	0f 86 89 01 00 00    	jbe    6cd4cdec <___mingw_pformat+0x1c8>
6cd4cc63:	e8 cc 31 00 00       	call   6cd4fe34 <__get_output_format>
6cd4cc68:	83 e0 01             	and    $0x1,%eax
6cd4cc6b:	f7 d8                	neg    %eax
6cd4cc6d:	83 c0 03             	add    $0x3,%eax
6cd4cc70:	8b 94 24 94 00 00 00 	mov    0x94(%esp),%edx
6cd4cc77:	89 54 24 3c          	mov    %edx,0x3c(%esp)
6cd4cc7b:	8b 94 24 90 00 00 00 	mov    0x90(%esp),%edx
6cd4cc82:	89 54 24 40          	mov    %edx,0x40(%esp)
6cd4cc86:	c7 44 24 44 ff ff ff 	movl   $0xffffffff,0x44(%esp)
6cd4cc8d:	ff 
6cd4cc8e:	c7 44 24 48 ff ff ff 	movl   $0xffffffff,0x48(%esp)
6cd4cc95:	ff 
6cd4cc96:	c7 44 24 4c fd ff ff 	movl   $0xfffffffd,0x4c(%esp)
6cd4cc9d:	ff 
6cd4cc9e:	66 c7 44 24 50 00 00 	movw   $0x0,0x50(%esp)
6cd4cca5:	c7 44 24 54 00 00 00 	movl   $0x0,0x54(%esp)
6cd4ccac:	00 
6cd4ccad:	8b 94 24 98 00 00 00 	mov    0x98(%esp),%edx
6cd4ccb4:	89 54 24 58          	mov    %edx,0x58(%esp)
6cd4ccb8:	89 44 24 5c          	mov    %eax,0x5c(%esp)
6cd4ccbc:	8a 06                	mov    (%esi),%al
6cd4ccbe:	8b 8c 24 90 00 00 00 	mov    0x90(%esp),%ecx
6cd4ccc5:	80 cd 02             	or     $0x2,%ch
6cd4ccc8:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
6cd4cccc:	0f be c0             	movsbl %al,%eax
6cd4cccf:	85 c0                	test   %eax,%eax
6cd4ccd1:	0f 84 b9 00 00 00    	je     6cd4cd90 <___mingw_pformat+0x16c>
6cd4ccd7:	46                   	inc    %esi
6cd4ccd8:	83 f8 25             	cmp    $0x25,%eax
6cd4ccdb:	0f 85 bb 00 00 00    	jne    6cd4cd9c <___mingw_pformat+0x178>
6cd4cce1:	8b 84 24 90 00 00 00 	mov    0x90(%esp),%eax
6cd4cce8:	89 44 24 40          	mov    %eax,0x40(%esp)
6cd4ccec:	c7 44 24 48 ff ff ff 	movl   $0xffffffff,0x48(%esp)
6cd4ccf3:	ff 
6cd4ccf4:	c7 44 24 44 ff ff ff 	movl   $0xffffffff,0x44(%esp)
6cd4ccfb:	ff 
6cd4ccfc:	8a 16                	mov    (%esi),%dl
6cd4ccfe:	89 f3                	mov    %esi,%ebx
6cd4cd00:	8d 4c 24 44          	lea    0x44(%esp),%ecx
6cd4cd04:	89 4c 24 28          	mov    %ecx,0x28(%esp)
6cd4cd08:	31 ff                	xor    %edi,%edi
6cd4cd0a:	31 c9                	xor    %ecx,%ecx
6cd4cd0c:	84 d2                	test   %dl,%dl
6cd4cd0e:	74 70                	je     6cd4cd80 <___mingw_pformat+0x15c>
6cd4cd10:	0f be c2             	movsbl %dl,%eax
6cd4cd13:	43                   	inc    %ebx
6cd4cd14:	83 ea 20             	sub    $0x20,%edx
6cd4cd17:	80 fa 5a             	cmp    $0x5a,%dl
6cd4cd1a:	0f 86 8c 00 00 00    	jbe    6cd4cdac <___mingw_pformat+0x188>
6cd4cd20:	83 f9 04             	cmp    $0x4,%ecx
6cd4cd23:	0f 84 dc 06 00 00    	je     6cd4d405 <___mingw_pformat+0x7e1>
6cd4cd29:	83 f8 39             	cmp    $0x39,%eax
6cd4cd2c:	0f 8f d3 06 00 00    	jg     6cd4d405 <___mingw_pformat+0x7e1>
6cd4cd32:	83 f8 2f             	cmp    $0x2f,%eax
6cd4cd35:	0f 8e ca 06 00 00    	jle    6cd4d405 <___mingw_pformat+0x7e1>
6cd4cd3b:	85 c9                	test   %ecx,%ecx
6cd4cd3d:	0f 84 35 05 00 00    	je     6cd4d278 <___mingw_pformat+0x654>
6cd4cd43:	83 f9 02             	cmp    $0x2,%ecx
6cd4cd46:	0f 84 e3 05 00 00    	je     6cd4d32f <___mingw_pformat+0x70b>
6cd4cd4c:	8b 54 24 28          	mov    0x28(%esp),%edx
6cd4cd50:	85 d2                	test   %edx,%edx
6cd4cd52:	74 23                	je     6cd4cd77 <___mingw_pformat+0x153>
6cd4cd54:	8b 54 24 28          	mov    0x28(%esp),%edx
6cd4cd58:	8b 12                	mov    (%edx),%edx
6cd4cd5a:	89 54 24 1c          	mov    %edx,0x1c(%esp)
6cd4cd5e:	85 d2                	test   %edx,%edx
6cd4cd60:	0f 88 d3 05 00 00    	js     6cd4d339 <___mingw_pformat+0x715>
6cd4cd66:	8b 54 24 1c          	mov    0x1c(%esp),%edx
6cd4cd6a:	8d 14 92             	lea    (%edx,%edx,4),%edx
6cd4cd6d:	8d 44 50 d0          	lea    -0x30(%eax,%edx,2),%eax
6cd4cd71:	8b 54 24 28          	mov    0x28(%esp),%edx
6cd4cd75:	89 02                	mov    %eax,(%edx)
6cd4cd77:	8a 13                	mov    (%ebx),%dl
6cd4cd79:	84 d2                	test   %dl,%dl
6cd4cd7b:	75 93                	jne    6cd4cd10 <___mingw_pformat+0xec>
6cd4cd7d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4cd80:	89 de                	mov    %ebx,%esi
6cd4cd82:	31 c0                	xor    %eax,%eax
6cd4cd84:	0f be c0             	movsbl %al,%eax
6cd4cd87:	85 c0                	test   %eax,%eax
6cd4cd89:	0f 85 48 ff ff ff    	jne    6cd4ccd7 <___mingw_pformat+0xb3>
6cd4cd8f:	90                   	nop
6cd4cd90:	8b 44 24 54          	mov    0x54(%esp),%eax
6cd4cd94:	83 c4 7c             	add    $0x7c,%esp
6cd4cd97:	5b                   	pop    %ebx
6cd4cd98:	5e                   	pop    %esi
6cd4cd99:	5f                   	pop    %edi
6cd4cd9a:	5d                   	pop    %ebp
6cd4cd9b:	c3                   	ret
6cd4cd9c:	8d 54 24 3c          	lea    0x3c(%esp),%edx
6cd4cda0:	e8 13 eb ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4cda5:	8a 06                	mov    (%esi),%al
6cd4cda7:	e9 20 ff ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4cdac:	0f b6 d2             	movzbl %dl,%edx
6cd4cdaf:	ff 24 95 cc 47 d5 6c 	jmp    *0x6cd547cc(,%edx,4)
6cd4cdb6:	66 90                	xchg   %ax,%ax
6cd4cdb8:	8a 13                	mov    (%ebx),%dl
6cd4cdba:	bf 02 00 00 00       	mov    $0x2,%edi
6cd4cdbf:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4cdc4:	e9 43 ff ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4cdc9:	8d 76 00             	lea    0x0(%esi),%esi
6cd4cdcc:	80 3b 6c             	cmpb   $0x6c,(%ebx)
6cd4cdcf:	0f 84 e5 05 00 00    	je     6cd4d3ba <___mingw_pformat+0x796>
6cd4cdd5:	bf 02 00 00 00       	mov    $0x2,%edi
6cd4cdda:	83 4c 24 40 04       	orl    $0x4,0x40(%esp)
6cd4cddf:	8a 13                	mov    (%ebx),%dl
6cd4cde1:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4cde6:	e9 21 ff ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4cdeb:	90                   	nop
6cd4cdec:	b8 02 00 00 00       	mov    $0x2,%eax
6cd4cdf1:	e9 7a fe ff ff       	jmp    6cd4cc70 <___mingw_pformat+0x4c>
6cd4cdf6:	66 90                	xchg   %ax,%ax
6cd4cdf8:	85 c9                	test   %ecx,%ecx
6cd4cdfa:	75 11                	jne    6cd4ce0d <___mingw_pformat+0x1e9>
6cd4cdfc:	8b 84 24 90 00 00 00 	mov    0x90(%esp),%eax
6cd4ce03:	39 44 24 40          	cmp    %eax,0x40(%esp)
6cd4ce07:	0f 84 e3 05 00 00    	je     6cd4d3f0 <___mingw_pformat+0x7cc>
6cd4ce0d:	8d 75 04             	lea    0x4(%ebp),%esi
6cd4ce10:	8b 55 00             	mov    0x0(%ebp),%edx
6cd4ce13:	31 c9                	xor    %ecx,%ecx
6cd4ce15:	89 54 24 60          	mov    %edx,0x60(%esp)
6cd4ce19:	89 4c 24 64          	mov    %ecx,0x64(%esp)
6cd4ce1d:	8d 6c 24 3c          	lea    0x3c(%esp),%ebp
6cd4ce21:	89 2c 24             	mov    %ebp,(%esp)
6cd4ce24:	b8 78 00 00 00       	mov    $0x78,%eax
6cd4ce29:	e8 82 ef ff ff       	call   6cd4bdb0 <___mingw_vsnprintf+0x65c>
6cd4ce2e:	8a 03                	mov    (%ebx),%al
6cd4ce30:	89 f5                	mov    %esi,%ebp
6cd4ce32:	89 de                	mov    %ebx,%esi
6cd4ce34:	e9 93 fe ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4ce39:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ce3c:	83 ff 04             	cmp    $0x4,%edi
6cd4ce3f:	0f 84 04 05 00 00    	je     6cd4d349 <___mingw_pformat+0x725>
6cd4ce45:	83 ff 01             	cmp    $0x1,%edi
6cd4ce48:	0f 84 cb 04 00 00    	je     6cd4d319 <___mingw_pformat+0x6f5>
6cd4ce4e:	83 ff 02             	cmp    $0x2,%edi
6cd4ce51:	74 09                	je     6cd4ce5c <___mingw_pformat+0x238>
6cd4ce53:	83 ff 03             	cmp    $0x3,%edi
6cd4ce56:	0f 84 20 06 00 00    	je     6cd4d47c <___mingw_pformat+0x858>
6cd4ce5c:	8b 45 00             	mov    0x0(%ebp),%eax
6cd4ce5f:	8b 54 24 54          	mov    0x54(%esp),%edx
6cd4ce63:	89 10                	mov    %edx,(%eax)
6cd4ce65:	8a 03                	mov    (%ebx),%al
6cd4ce67:	83 c5 04             	add    $0x4,%ebp
6cd4ce6a:	89 de                	mov    %ebx,%esi
6cd4ce6c:	e9 5b fe ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4ce71:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ce74:	8a 13                	mov    (%ebx),%dl
6cd4ce76:	bf 03 00 00 00       	mov    $0x3,%edi
6cd4ce7b:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4ce80:	e9 87 fe ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4ce85:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ce88:	8a 13                	mov    (%ebx),%dl
6cd4ce8a:	80 fa 68             	cmp    $0x68,%dl
6cd4ce8d:	0f 84 15 05 00 00    	je     6cd4d3a8 <___mingw_pformat+0x784>
6cd4ce93:	bf 01 00 00 00       	mov    $0x1,%edi
6cd4ce98:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4ce9d:	e9 6a fe ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4cea2:	66 90                	xchg   %ax,%ax
6cd4cea4:	8b 44 24 40          	mov    0x40(%esp),%eax
6cd4cea8:	83 c8 20             	or     $0x20,%eax
6cd4ceab:	89 44 24 40          	mov    %eax,0x40(%esp)
6cd4ceaf:	a8 04                	test   $0x4,%al
6cd4ceb1:	0f 84 e5 02 00 00    	je     6cd4d19c <___mingw_pformat+0x578>
6cd4ceb7:	8d 75 0c             	lea    0xc(%ebp),%esi
6cd4ceba:	8b 45 00             	mov    0x0(%ebp),%eax
6cd4cebd:	8b 55 04             	mov    0x4(%ebp),%edx
6cd4cec0:	8b 4d 08             	mov    0x8(%ebp),%ecx
6cd4cec3:	89 04 24             	mov    %eax,(%esp)
6cd4cec6:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4ceca:	89 4c 24 08          	mov    %ecx,0x8(%esp)
6cd4cece:	8d 44 24 3c          	lea    0x3c(%esp),%eax
6cd4ced2:	e8 ad f6 ff ff       	call   6cd4c584 <___mingw_vsnprintf+0xe30>
6cd4ced7:	8a 03                	mov    (%ebx),%al
6cd4ced9:	89 f5                	mov    %esi,%ebp
6cd4cedb:	89 de                	mov    %ebx,%esi
6cd4cedd:	e9 ea fd ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4cee2:	66 90                	xchg   %ax,%ax
6cd4cee4:	8b 44 24 40          	mov    0x40(%esp),%eax
6cd4cee8:	83 c8 20             	or     $0x20,%eax
6cd4ceeb:	89 44 24 40          	mov    %eax,0x40(%esp)
6cd4ceef:	a8 04                	test   $0x4,%al
6cd4cef1:	0f 84 c1 02 00 00    	je     6cd4d1b8 <___mingw_pformat+0x594>
6cd4cef7:	8d 75 0c             	lea    0xc(%ebp),%esi
6cd4cefa:	8b 45 00             	mov    0x0(%ebp),%eax
6cd4cefd:	8b 55 04             	mov    0x4(%ebp),%edx
6cd4cf00:	8b 4d 08             	mov    0x8(%ebp),%ecx
6cd4cf03:	89 04 24             	mov    %eax,(%esp)
6cd4cf06:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4cf0a:	89 4c 24 08          	mov    %ecx,0x8(%esp)
6cd4cf0e:	8d 44 24 3c          	lea    0x3c(%esp),%eax
6cd4cf12:	e8 95 f5 ff ff       	call   6cd4c4ac <___mingw_vsnprintf+0xd58>
6cd4cf17:	8a 03                	mov    (%ebx),%al
6cd4cf19:	89 f5                	mov    %esi,%ebp
6cd4cf1b:	89 de                	mov    %ebx,%esi
6cd4cf1d:	e9 aa fd ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4cf22:	66 90                	xchg   %ax,%ax
6cd4cf24:	8b 44 24 40          	mov    0x40(%esp),%eax
6cd4cf28:	83 c8 20             	or     $0x20,%eax
6cd4cf2b:	89 44 24 40          	mov    %eax,0x40(%esp)
6cd4cf2f:	a8 04                	test   $0x4,%al
6cd4cf31:	0f 84 e9 02 00 00    	je     6cd4d220 <___mingw_pformat+0x5fc>
6cd4cf37:	8d 75 0c             	lea    0xc(%ebp),%esi
6cd4cf3a:	8b 45 00             	mov    0x0(%ebp),%eax
6cd4cf3d:	8b 55 04             	mov    0x4(%ebp),%edx
6cd4cf40:	8b 4d 08             	mov    0x8(%ebp),%ecx
6cd4cf43:	89 04 24             	mov    %eax,(%esp)
6cd4cf46:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4cf4a:	89 4c 24 08          	mov    %ecx,0x8(%esp)
6cd4cf4e:	8d 44 24 3c          	lea    0x3c(%esp),%eax
6cd4cf52:	e8 ad f7 ff ff       	call   6cd4c704 <___mingw_vsnprintf+0xfb0>
6cd4cf57:	8a 03                	mov    (%ebx),%al
6cd4cf59:	89 f5                	mov    %esi,%ebp
6cd4cf5b:	89 de                	mov    %ebx,%esi
6cd4cf5d:	e9 6a fd ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4cf62:	66 90                	xchg   %ax,%ax
6cd4cf64:	81 4c 24 40 80 00 00 	orl    $0x80,0x40(%esp)
6cd4cf6b:	00 
6cd4cf6c:	83 ff 03             	cmp    $0x3,%edi
6cd4cf6f:	0f 84 e9 03 00 00    	je     6cd4d35e <___mingw_pformat+0x73a>
6cd4cf75:	83 ff 02             	cmp    $0x2,%edi
6cd4cf78:	0f 84 83 03 00 00    	je     6cd4d301 <___mingw_pformat+0x6dd>
6cd4cf7e:	8d 55 04             	lea    0x4(%ebp),%edx
6cd4cf81:	8b 45 00             	mov    0x0(%ebp),%eax
6cd4cf84:	89 44 24 60          	mov    %eax,0x60(%esp)
6cd4cf88:	89 c5                	mov    %eax,%ebp
6cd4cf8a:	c1 fd 1f             	sar    $0x1f,%ebp
6cd4cf8d:	89 6c 24 64          	mov    %ebp,0x64(%esp)
6cd4cf91:	83 ff 01             	cmp    $0x1,%edi
6cd4cf94:	0f 84 b1 04 00 00    	je     6cd4d44b <___mingw_pformat+0x827>
6cd4cf9a:	83 ff 04             	cmp    $0x4,%edi
6cd4cf9d:	0f 84 f6 04 00 00    	je     6cd4d499 <___mingw_pformat+0x875>
6cd4cfa3:	89 d5                	mov    %edx,%ebp
6cd4cfa5:	8d 4c 24 3c          	lea    0x3c(%esp),%ecx
6cd4cfa9:	8b 44 24 60          	mov    0x60(%esp),%eax
6cd4cfad:	8b 54 24 64          	mov    0x64(%esp),%edx
6cd4cfb1:	e8 92 eb ff ff       	call   6cd4bb48 <___mingw_vsnprintf+0x3f4>
6cd4cfb6:	8a 03                	mov    (%ebx),%al
6cd4cfb8:	89 de                	mov    %ebx,%esi
6cd4cfba:	e9 0d fd ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4cfbf:	90                   	nop
6cd4cfc0:	8a 13                	mov    (%ebx),%dl
6cd4cfc2:	80 fa 36             	cmp    $0x36,%dl
6cd4cfc5:	0f 84 a9 03 00 00    	je     6cd4d374 <___mingw_pformat+0x750>
6cd4cfcb:	80 fa 33             	cmp    $0x33,%dl
6cd4cfce:	0f 84 fd 02 00 00    	je     6cd4d2d1 <___mingw_pformat+0x6ad>
6cd4cfd4:	bf 02 00 00 00       	mov    $0x2,%edi
6cd4cfd9:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4cfde:	e9 29 fd ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4cfe3:	90                   	nop
6cd4cfe4:	83 ff 03             	cmp    $0x3,%edi
6cd4cfe7:	0f 84 a5 03 00 00    	je     6cd4d392 <___mingw_pformat+0x76e>
6cd4cfed:	83 ff 02             	cmp    $0x2,%edi
6cd4cff0:	0f 84 f4 02 00 00    	je     6cd4d2ea <___mingw_pformat+0x6c6>
6cd4cff6:	8d 55 04             	lea    0x4(%ebp),%edx
6cd4cff9:	8b 4d 00             	mov    0x0(%ebp),%ecx
6cd4cffc:	89 4c 24 60          	mov    %ecx,0x60(%esp)
6cd4d000:	c7 44 24 64 00 00 00 	movl   $0x0,0x64(%esp)
6cd4d007:	00 
6cd4d008:	83 ff 01             	cmp    $0x1,%edi
6cd4d00b:	0f 84 22 04 00 00    	je     6cd4d433 <___mingw_pformat+0x80f>
6cd4d011:	83 ff 04             	cmp    $0x4,%edi
6cd4d014:	0f 84 4a 04 00 00    	je     6cd4d464 <___mingw_pformat+0x840>
6cd4d01a:	89 d5                	mov    %edx,%ebp
6cd4d01c:	83 f8 75             	cmp    $0x75,%eax
6cd4d01f:	74 84                	je     6cd4cfa5 <___mingw_pformat+0x381>
6cd4d021:	8d 54 24 3c          	lea    0x3c(%esp),%edx
6cd4d025:	89 14 24             	mov    %edx,(%esp)
6cd4d028:	8b 54 24 60          	mov    0x60(%esp),%edx
6cd4d02c:	8b 4c 24 64          	mov    0x64(%esp),%ecx
6cd4d030:	e8 7b ed ff ff       	call   6cd4bdb0 <___mingw_vsnprintf+0x65c>
6cd4d035:	8a 03                	mov    (%ebx),%al
6cd4d037:	89 de                	mov    %ebx,%esi
6cd4d039:	e9 8e fc ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4d03e:	66 90                	xchg   %ax,%ax
6cd4d040:	8b 44 24 40          	mov    0x40(%esp),%eax
6cd4d044:	83 c8 20             	or     $0x20,%eax
6cd4d047:	89 44 24 40          	mov    %eax,0x40(%esp)
6cd4d04b:	a8 04                	test   $0x4,%al
6cd4d04d:	0f 84 81 01 00 00    	je     6cd4d1d4 <___mingw_pformat+0x5b0>
6cd4d053:	8d 75 0c             	lea    0xc(%ebp),%esi
6cd4d056:	8b 45 00             	mov    0x0(%ebp),%eax
6cd4d059:	8b 55 04             	mov    0x4(%ebp),%edx
6cd4d05c:	8b 4d 08             	mov    0x8(%ebp),%ecx
6cd4d05f:	89 04 24             	mov    %eax,(%esp)
6cd4d062:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4d066:	89 4c 24 08          	mov    %ecx,0x8(%esp)
6cd4d06a:	8d 44 24 3c          	lea    0x3c(%esp),%eax
6cd4d06e:	e8 89 f3 ff ff       	call   6cd4c3fc <___mingw_vsnprintf+0xca8>
6cd4d073:	8a 03                	mov    (%ebx),%al
6cd4d075:	89 f5                	mov    %esi,%ebp
6cd4d077:	89 de                	mov    %ebx,%esi
6cd4d079:	e9 4e fc ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4d07e:	66 90                	xchg   %ax,%ax
6cd4d080:	89 e8                	mov    %ebp,%eax
6cd4d082:	c7 44 24 48 ff ff ff 	movl   $0xffffffff,0x48(%esp)
6cd4d089:	ff 
6cd4d08a:	83 ef 02             	sub    $0x2,%edi
6cd4d08d:	83 ff 01             	cmp    $0x1,%edi
6cd4d090:	0f 86 56 01 00 00    	jbe    6cd4d1ec <___mingw_pformat+0x5c8>
6cd4d096:	83 c5 04             	add    $0x4,%ebp
6cd4d099:	8b 00                	mov    (%eax),%eax
6cd4d09b:	88 44 24 60          	mov    %al,0x60(%esp)
6cd4d09f:	8d 4c 24 3c          	lea    0x3c(%esp),%ecx
6cd4d0a3:	ba 01 00 00 00       	mov    $0x1,%edx
6cd4d0a8:	8d 44 24 60          	lea    0x60(%esp),%eax
6cd4d0ac:	e8 67 e9 ff ff       	call   6cd4ba18 <___mingw_vsnprintf+0x2c4>
6cd4d0b1:	8a 03                	mov    (%ebx),%al
6cd4d0b3:	89 de                	mov    %ebx,%esi
6cd4d0b5:	e9 12 fc ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4d0ba:	66 90                	xchg   %ax,%ax
6cd4d0bc:	89 e8                	mov    %ebp,%eax
6cd4d0be:	83 ef 02             	sub    $0x2,%edi
6cd4d0c1:	83 ff 01             	cmp    $0x1,%edi
6cd4d0c4:	0f 86 ba 01 00 00    	jbe    6cd4d284 <___mingw_pformat+0x660>
6cd4d0ca:	83 c5 04             	add    $0x4,%ebp
6cd4d0cd:	8b 30                	mov    (%eax),%esi
6cd4d0cf:	85 f6                	test   %esi,%esi
6cd4d0d1:	0f 84 0a 03 00 00    	je     6cd4d3e1 <___mingw_pformat+0x7bd>
6cd4d0d7:	b9 ff ff ff ff       	mov    $0xffffffff,%ecx
6cd4d0dc:	89 f7                	mov    %esi,%edi
6cd4d0de:	31 c0                	xor    %eax,%eax
6cd4d0e0:	f2 ae                	repnz scas %es:(%edi),%al
6cd4d0e2:	f7 d1                	not    %ecx
6cd4d0e4:	8d 51 ff             	lea    -0x1(%ecx),%edx
6cd4d0e7:	89 f0                	mov    %esi,%eax
6cd4d0e9:	8d 4c 24 3c          	lea    0x3c(%esp),%ecx
6cd4d0ed:	e8 26 e9 ff ff       	call   6cd4ba18 <___mingw_vsnprintf+0x2c4>
6cd4d0f2:	8a 03                	mov    (%ebx),%al
6cd4d0f4:	89 de                	mov    %ebx,%esi
6cd4d0f6:	e9 d1 fb ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4d0fb:	90                   	nop
6cd4d0fc:	85 c9                	test   %ecx,%ecx
6cd4d0fe:	0f 85 73 fc ff ff    	jne    6cd4cd77 <___mingw_pformat+0x153>
6cd4d104:	83 4c 24 40 40       	orl    $0x40,0x40(%esp)
6cd4d109:	8a 13                	mov    (%ebx),%dl
6cd4d10b:	e9 fc fb ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d110:	85 c9                	test   %ecx,%ecx
6cd4d112:	0f 85 5f fc ff ff    	jne    6cd4cd77 <___mingw_pformat+0x153>
6cd4d118:	81 4c 24 40 00 01 00 	orl    $0x100,0x40(%esp)
6cd4d11f:	00 
6cd4d120:	8a 13                	mov    (%ebx),%dl
6cd4d122:	e9 e5 fb ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d127:	90                   	nop
6cd4d128:	8b 44 24 28          	mov    0x28(%esp),%eax
6cd4d12c:	85 c0                	test   %eax,%eax
6cd4d12e:	0f 84 1d 01 00 00    	je     6cd4d251 <___mingw_pformat+0x62d>
6cd4d134:	85 c9                	test   %ecx,%ecx
6cd4d136:	0f 85 78 01 00 00    	jne    6cd4d2b4 <___mingw_pformat+0x690>
6cd4d13c:	8d 45 04             	lea    0x4(%ebp),%eax
6cd4d13f:	8b 55 00             	mov    0x0(%ebp),%edx
6cd4d142:	8b 6c 24 28          	mov    0x28(%esp),%ebp
6cd4d146:	89 55 00             	mov    %edx,0x0(%ebp)
6cd4d149:	85 d2                	test   %edx,%edx
6cd4d14b:	0f 88 c9 02 00 00    	js     6cd4d41a <___mingw_pformat+0x7f6>
6cd4d151:	8a 13                	mov    (%ebx),%dl
6cd4d153:	89 c5                	mov    %eax,%ebp
6cd4d155:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
6cd4d15c:	00 
6cd4d15d:	e9 aa fb ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d162:	66 90                	xchg   %ax,%ax
6cd4d164:	8d 54 24 3c          	lea    0x3c(%esp),%edx
6cd4d168:	e8 4b e7 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4d16d:	8a 03                	mov    (%ebx),%al
6cd4d16f:	89 de                	mov    %ebx,%esi
6cd4d171:	e9 56 fb ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4d176:	66 90                	xchg   %ax,%ax
6cd4d178:	85 c9                	test   %ecx,%ecx
6cd4d17a:	0f 85 f7 fb ff ff    	jne    6cd4cd77 <___mingw_pformat+0x153>
6cd4d180:	81 4c 24 40 00 08 00 	orl    $0x800,0x40(%esp)
6cd4d187:	00 
6cd4d188:	8a 13                	mov    (%ebx),%dl
6cd4d18a:	e9 7d fb ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d18f:	90                   	nop
6cd4d190:	8b 44 24 40          	mov    0x40(%esp),%eax
6cd4d194:	a8 04                	test   $0x4,%al
6cd4d196:	0f 85 1b fd ff ff    	jne    6cd4ceb7 <___mingw_pformat+0x293>
6cd4d19c:	8d 75 08             	lea    0x8(%ebp),%esi
6cd4d19f:	dd 45 00             	fldl   0x0(%ebp)
6cd4d1a2:	db 3c 24             	fstpt  (%esp)
6cd4d1a5:	e9 24 fd ff ff       	jmp    6cd4cece <___mingw_pformat+0x2aa>
6cd4d1aa:	66 90                	xchg   %ax,%ax
6cd4d1ac:	8b 44 24 40          	mov    0x40(%esp),%eax
6cd4d1b0:	a8 04                	test   $0x4,%al
6cd4d1b2:	0f 85 3f fd ff ff    	jne    6cd4cef7 <___mingw_pformat+0x2d3>
6cd4d1b8:	8d 75 08             	lea    0x8(%ebp),%esi
6cd4d1bb:	dd 45 00             	fldl   0x0(%ebp)
6cd4d1be:	db 3c 24             	fstpt  (%esp)
6cd4d1c1:	e9 48 fd ff ff       	jmp    6cd4cf0e <___mingw_pformat+0x2ea>
6cd4d1c6:	66 90                	xchg   %ax,%ax
6cd4d1c8:	8b 44 24 40          	mov    0x40(%esp),%eax
6cd4d1cc:	a8 04                	test   $0x4,%al
6cd4d1ce:	0f 85 7f fe ff ff    	jne    6cd4d053 <___mingw_pformat+0x42f>
6cd4d1d4:	8d 75 08             	lea    0x8(%ebp),%esi
6cd4d1d7:	dd 45 00             	fldl   0x0(%ebp)
6cd4d1da:	db 3c 24             	fstpt  (%esp)
6cd4d1dd:	e9 88 fe ff ff       	jmp    6cd4d06a <___mingw_pformat+0x446>
6cd4d1e2:	66 90                	xchg   %ax,%ax
6cd4d1e4:	c7 44 24 48 ff ff ff 	movl   $0xffffffff,0x48(%esp)
6cd4d1eb:	ff 
6cd4d1ec:	8d 75 04             	lea    0x4(%ebp),%esi
6cd4d1ef:	8b 45 00             	mov    0x0(%ebp),%eax
6cd4d1f2:	66 89 44 24 6e       	mov    %ax,0x6e(%esp)
6cd4d1f7:	8d 4c 24 3c          	lea    0x3c(%esp),%ecx
6cd4d1fb:	ba 01 00 00 00       	mov    $0x1,%edx
6cd4d200:	8d 44 24 6e          	lea    0x6e(%esp),%eax
6cd4d204:	e8 03 e7 ff ff       	call   6cd4b90c <___mingw_vsnprintf+0x1b8>
6cd4d209:	8a 03                	mov    (%ebx),%al
6cd4d20b:	89 f5                	mov    %esi,%ebp
6cd4d20d:	89 de                	mov    %ebx,%esi
6cd4d20f:	e9 b8 fa ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4d214:	8b 44 24 40          	mov    0x40(%esp),%eax
6cd4d218:	a8 04                	test   $0x4,%al
6cd4d21a:	0f 85 17 fd ff ff    	jne    6cd4cf37 <___mingw_pformat+0x313>
6cd4d220:	8d 75 08             	lea    0x8(%ebp),%esi
6cd4d223:	dd 45 00             	fldl   0x0(%ebp)
6cd4d226:	db 3c 24             	fstpt  (%esp)
6cd4d229:	e9 20 fd ff ff       	jmp    6cd4cf4e <___mingw_pformat+0x32a>
6cd4d22e:	66 90                	xchg   %ax,%ax
6cd4d230:	85 c9                	test   %ecx,%ecx
6cd4d232:	0f 85 e8 fa ff ff    	jne    6cd4cd20 <___mingw_pformat+0xfc>
6cd4d238:	81 4c 24 40 00 02 00 	orl    $0x200,0x40(%esp)
6cd4d23f:	00 
6cd4d240:	8a 13                	mov    (%ebx),%dl
6cd4d242:	e9 c5 fa ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d247:	90                   	nop
6cd4d248:	83 f9 01             	cmp    $0x1,%ecx
6cd4d24b:	0f 86 74 01 00 00    	jbe    6cd4d3c5 <___mingw_pformat+0x7a1>
6cd4d251:	8a 13                	mov    (%ebx),%dl
6cd4d253:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4d258:	e9 af fa ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d25d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4d260:	85 c9                	test   %ecx,%ecx
6cd4d262:	0f 85 0f fb ff ff    	jne    6cd4cd77 <___mingw_pformat+0x153>
6cd4d268:	81 4c 24 40 00 04 00 	orl    $0x400,0x40(%esp)
6cd4d26f:	00 
6cd4d270:	8a 13                	mov    (%ebx),%dl
6cd4d272:	e9 95 fa ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d277:	90                   	nop
6cd4d278:	b9 01 00 00 00       	mov    $0x1,%ecx
6cd4d27d:	e9 ca fa ff ff       	jmp    6cd4cd4c <___mingw_pformat+0x128>
6cd4d282:	66 90                	xchg   %ax,%ax
6cd4d284:	8d 7d 04             	lea    0x4(%ebp),%edi
6cd4d287:	8b 75 00             	mov    0x0(%ebp),%esi
6cd4d28a:	85 f6                	test   %esi,%esi
6cd4d28c:	0f 84 20 02 00 00    	je     6cd4d4b2 <___mingw_pformat+0x88e>
6cd4d292:	89 34 24             	mov    %esi,(%esp)
6cd4d295:	e8 9e 2b 00 00       	call   6cd4fe38 <_wcslen>
6cd4d29a:	8d 4c 24 3c          	lea    0x3c(%esp),%ecx
6cd4d29e:	89 c2                	mov    %eax,%edx
6cd4d2a0:	89 f0                	mov    %esi,%eax
6cd4d2a2:	e8 65 e6 ff ff       	call   6cd4b90c <___mingw_vsnprintf+0x1b8>
6cd4d2a7:	8a 03                	mov    (%ebx),%al
6cd4d2a9:	89 fd                	mov    %edi,%ebp
6cd4d2ab:	89 de                	mov    %ebx,%esi
6cd4d2ad:	e9 1a fa ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4d2b2:	66 90                	xchg   %ax,%ax
6cd4d2b4:	83 f9 02             	cmp    $0x2,%ecx
6cd4d2b7:	0f 84 7f fe ff ff    	je     6cd4d13c <___mingw_pformat+0x518>
6cd4d2bd:	8a 13                	mov    (%ebx),%dl
6cd4d2bf:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
6cd4d2c6:	00 
6cd4d2c7:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4d2cc:	e9 3b fa ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d2d1:	80 7b 01 32          	cmpb   $0x32,0x1(%ebx)
6cd4d2d5:	0f 84 e1 01 00 00    	je     6cd4d4bc <___mingw_pformat+0x898>
6cd4d2db:	bf 02 00 00 00       	mov    $0x2,%edi
6cd4d2e0:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4d2e5:	e9 26 fa ff ff       	jmp    6cd4cd10 <___mingw_pformat+0xec>
6cd4d2ea:	8b 55 00             	mov    0x0(%ebp),%edx
6cd4d2ed:	89 54 24 60          	mov    %edx,0x60(%esp)
6cd4d2f1:	c7 44 24 64 00 00 00 	movl   $0x0,0x64(%esp)
6cd4d2f8:	00 
6cd4d2f9:	83 c5 04             	add    $0x4,%ebp
6cd4d2fc:	e9 1b fd ff ff       	jmp    6cd4d01c <___mingw_pformat+0x3f8>
6cd4d301:	8b 45 00             	mov    0x0(%ebp),%eax
6cd4d304:	89 44 24 60          	mov    %eax,0x60(%esp)
6cd4d308:	89 c1                	mov    %eax,%ecx
6cd4d30a:	c1 f9 1f             	sar    $0x1f,%ecx
6cd4d30d:	89 4c 24 64          	mov    %ecx,0x64(%esp)
6cd4d311:	83 c5 04             	add    $0x4,%ebp
6cd4d314:	e9 8c fc ff ff       	jmp    6cd4cfa5 <___mingw_pformat+0x381>
6cd4d319:	8b 45 00             	mov    0x0(%ebp),%eax
6cd4d31c:	8b 54 24 54          	mov    0x54(%esp),%edx
6cd4d320:	66 89 10             	mov    %dx,(%eax)
6cd4d323:	8a 03                	mov    (%ebx),%al
6cd4d325:	83 c5 04             	add    $0x4,%ebp
6cd4d328:	89 de                	mov    %ebx,%esi
6cd4d32a:	e9 9d f9 ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4d32f:	b9 03 00 00 00       	mov    $0x3,%ecx
6cd4d334:	e9 13 fa ff ff       	jmp    6cd4cd4c <___mingw_pformat+0x128>
6cd4d339:	83 e8 30             	sub    $0x30,%eax
6cd4d33c:	8b 54 24 28          	mov    0x28(%esp),%edx
6cd4d340:	89 02                	mov    %eax,(%edx)
6cd4d342:	8a 13                	mov    (%ebx),%dl
6cd4d344:	e9 c3 f9 ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d349:	8b 45 00             	mov    0x0(%ebp),%eax
6cd4d34c:	8b 54 24 54          	mov    0x54(%esp),%edx
6cd4d350:	88 10                	mov    %dl,(%eax)
6cd4d352:	8a 03                	mov    (%ebx),%al
6cd4d354:	83 c5 04             	add    $0x4,%ebp
6cd4d357:	89 de                	mov    %ebx,%esi
6cd4d359:	e9 6e f9 ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4d35e:	8b 45 00             	mov    0x0(%ebp),%eax
6cd4d361:	8b 55 04             	mov    0x4(%ebp),%edx
6cd4d364:	89 44 24 60          	mov    %eax,0x60(%esp)
6cd4d368:	89 54 24 64          	mov    %edx,0x64(%esp)
6cd4d36c:	83 c5 08             	add    $0x8,%ebp
6cd4d36f:	e9 31 fc ff ff       	jmp    6cd4cfa5 <___mingw_pformat+0x381>
6cd4d374:	80 7b 01 34          	cmpb   $0x34,0x1(%ebx)
6cd4d378:	0f 85 5d ff ff ff    	jne    6cd4d2db <___mingw_pformat+0x6b7>
6cd4d37e:	83 c3 02             	add    $0x2,%ebx
6cd4d381:	8a 13                	mov    (%ebx),%dl
6cd4d383:	bf 03 00 00 00       	mov    $0x3,%edi
6cd4d388:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4d38d:	e9 7a f9 ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d392:	8b 55 00             	mov    0x0(%ebp),%edx
6cd4d395:	8b 4d 04             	mov    0x4(%ebp),%ecx
6cd4d398:	89 54 24 60          	mov    %edx,0x60(%esp)
6cd4d39c:	89 4c 24 64          	mov    %ecx,0x64(%esp)
6cd4d3a0:	83 c5 08             	add    $0x8,%ebp
6cd4d3a3:	e9 74 fc ff ff       	jmp    6cd4d01c <___mingw_pformat+0x3f8>
6cd4d3a8:	43                   	inc    %ebx
6cd4d3a9:	8a 13                	mov    (%ebx),%dl
6cd4d3ab:	bf 04 00 00 00       	mov    $0x4,%edi
6cd4d3b0:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4d3b5:	e9 52 f9 ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d3ba:	43                   	inc    %ebx
6cd4d3bb:	bf 03 00 00 00       	mov    $0x3,%edi
6cd4d3c0:	e9 15 fa ff ff       	jmp    6cd4cdda <___mingw_pformat+0x1b6>
6cd4d3c5:	c7 44 24 48 00 00 00 	movl   $0x0,0x48(%esp)
6cd4d3cc:	00 
6cd4d3cd:	8a 13                	mov    (%ebx),%dl
6cd4d3cf:	8d 44 24 48          	lea    0x48(%esp),%eax
6cd4d3d3:	89 44 24 28          	mov    %eax,0x28(%esp)
6cd4d3d7:	b9 02 00 00 00       	mov    $0x2,%ecx
6cd4d3dc:	e9 2b f9 ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d3e1:	ba 06 00 00 00       	mov    $0x6,%edx
6cd4d3e6:	b8 ae 47 d5 6c       	mov    $0x6cd547ae,%eax
6cd4d3eb:	e9 f9 fc ff ff       	jmp    6cd4d0e9 <___mingw_pformat+0x4c5>
6cd4d3f0:	8b 54 24 2c          	mov    0x2c(%esp),%edx
6cd4d3f4:	89 54 24 40          	mov    %edx,0x40(%esp)
6cd4d3f8:	c7 44 24 48 08 00 00 	movl   $0x8,0x48(%esp)
6cd4d3ff:	00 
6cd4d400:	e9 08 fa ff ff       	jmp    6cd4ce0d <___mingw_pformat+0x1e9>
6cd4d405:	8d 54 24 3c          	lea    0x3c(%esp),%edx
6cd4d409:	b8 25 00 00 00       	mov    $0x25,%eax
6cd4d40e:	e8 a5 e4 ff ff       	call   6cd4b8b8 <___mingw_vsnprintf+0x164>
6cd4d413:	8a 06                	mov    (%esi),%al
6cd4d415:	e9 b2 f8 ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4d41a:	85 c9                	test   %ecx,%ecx
6cd4d41c:	0f 85 ae 00 00 00    	jne    6cd4d4d0 <___mingw_pformat+0x8ac>
6cd4d422:	81 4c 24 40 00 04 00 	orl    $0x400,0x40(%esp)
6cd4d429:	00 
6cd4d42a:	f7 5c 24 44          	negl   0x44(%esp)
6cd4d42e:	e9 1e fd ff ff       	jmp    6cd4d151 <___mingw_pformat+0x52d>
6cd4d433:	0f b7 4c 24 60       	movzwl 0x60(%esp),%ecx
6cd4d438:	89 4c 24 60          	mov    %ecx,0x60(%esp)
6cd4d43c:	c7 44 24 64 00 00 00 	movl   $0x0,0x64(%esp)
6cd4d443:	00 
6cd4d444:	89 d5                	mov    %edx,%ebp
6cd4d446:	e9 d1 fb ff ff       	jmp    6cd4d01c <___mingw_pformat+0x3f8>
6cd4d44b:	0f bf 44 24 60       	movswl 0x60(%esp),%eax
6cd4d450:	89 44 24 60          	mov    %eax,0x60(%esp)
6cd4d454:	89 c1                	mov    %eax,%ecx
6cd4d456:	c1 f9 1f             	sar    $0x1f,%ecx
6cd4d459:	89 4c 24 64          	mov    %ecx,0x64(%esp)
6cd4d45d:	89 d5                	mov    %edx,%ebp
6cd4d45f:	e9 41 fb ff ff       	jmp    6cd4cfa5 <___mingw_pformat+0x381>
6cd4d464:	0f b6 4c 24 60       	movzbl 0x60(%esp),%ecx
6cd4d469:	89 4c 24 60          	mov    %ecx,0x60(%esp)
6cd4d46d:	c7 44 24 64 00 00 00 	movl   $0x0,0x64(%esp)
6cd4d474:	00 
6cd4d475:	89 d5                	mov    %edx,%ebp
6cd4d477:	e9 a0 fb ff ff       	jmp    6cd4d01c <___mingw_pformat+0x3f8>
6cd4d47c:	8b 45 00             	mov    0x0(%ebp),%eax
6cd4d47f:	8b 54 24 54          	mov    0x54(%esp),%edx
6cd4d483:	89 10                	mov    %edx,(%eax)
6cd4d485:	89 d1                	mov    %edx,%ecx
6cd4d487:	c1 f9 1f             	sar    $0x1f,%ecx
6cd4d48a:	89 48 04             	mov    %ecx,0x4(%eax)
6cd4d48d:	8a 03                	mov    (%ebx),%al
6cd4d48f:	83 c5 04             	add    $0x4,%ebp
6cd4d492:	89 de                	mov    %ebx,%esi
6cd4d494:	e9 33 f8 ff ff       	jmp    6cd4cccc <___mingw_pformat+0xa8>
6cd4d499:	0f be 44 24 60       	movsbl 0x60(%esp),%eax
6cd4d49e:	89 44 24 60          	mov    %eax,0x60(%esp)
6cd4d4a2:	89 c5                	mov    %eax,%ebp
6cd4d4a4:	c1 fd 1f             	sar    $0x1f,%ebp
6cd4d4a7:	89 6c 24 64          	mov    %ebp,0x64(%esp)
6cd4d4ab:	89 d5                	mov    %edx,%ebp
6cd4d4ad:	e9 f3 fa ff ff       	jmp    6cd4cfa5 <___mingw_pformat+0x381>
6cd4d4b2:	be a0 47 d5 6c       	mov    $0x6cd547a0,%esi
6cd4d4b7:	e9 d6 fd ff ff       	jmp    6cd4d292 <___mingw_pformat+0x66e>
6cd4d4bc:	83 c3 02             	add    $0x2,%ebx
6cd4d4bf:	8a 13                	mov    (%ebx),%dl
6cd4d4c1:	bf 02 00 00 00       	mov    $0x2,%edi
6cd4d4c6:	b9 04 00 00 00       	mov    $0x4,%ecx
6cd4d4cb:	e9 3c f8 ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d4d0:	c7 44 24 48 ff ff ff 	movl   $0xffffffff,0x48(%esp)
6cd4d4d7:	ff 
6cd4d4d8:	8a 13                	mov    (%ebx),%dl
6cd4d4da:	89 c5                	mov    %eax,%ebp
6cd4d4dc:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
6cd4d4e3:	00 
6cd4d4e4:	e9 23 f8 ff ff       	jmp    6cd4cd0c <___mingw_pformat+0xe8>
6cd4d4e9:	90                   	nop
6cd4d4ea:	90                   	nop
6cd4d4eb:	90                   	nop

6cd4d4ec <___gdtoa>:
6cd4d4ec:	55                   	push   %ebp
6cd4d4ed:	57                   	push   %edi
6cd4d4ee:	56                   	push   %esi
6cd4d4ef:	53                   	push   %ebx
6cd4d4f0:	81 ec 8c 00 00 00    	sub    $0x8c,%esp
6cd4d4f6:	8b 94 24 ac 00 00 00 	mov    0xac(%esp),%edx
6cd4d4fd:	8b 02                	mov    (%edx),%eax
6cd4d4ff:	89 c6                	mov    %eax,%esi
6cd4d501:	83 e6 cf             	and    $0xffffffcf,%esi
6cd4d504:	89 32                	mov    %esi,(%edx)
6cd4d506:	83 e0 07             	and    $0x7,%eax
6cd4d509:	83 f8 04             	cmp    $0x4,%eax
6cd4d50c:	76 1a                	jbe    6cd4d528 <___gdtoa+0x3c>
6cd4d50e:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
6cd4d515:	00 
6cd4d516:	8b 44 24 14          	mov    0x14(%esp),%eax
6cd4d51a:	81 c4 8c 00 00 00    	add    $0x8c,%esp
6cd4d520:	5b                   	pop    %ebx
6cd4d521:	5e                   	pop    %esi
6cd4d522:	5f                   	pop    %edi
6cd4d523:	5d                   	pop    %ebp
6cd4d524:	c3                   	ret
6cd4d525:	8d 76 00             	lea    0x0(%esi),%esi
6cd4d528:	ff 24 85 48 49 d5 6c 	jmp    *0x6cd54948(,%eax,4)
6cd4d52f:	90                   	nop
6cd4d530:	8b 8c 24 a0 00 00 00 	mov    0xa0(%esp),%ecx
6cd4d537:	8b 39                	mov    (%ecx),%edi
6cd4d539:	83 ff 20             	cmp    $0x20,%edi
6cd4d53c:	0f 8f 56 01 00 00    	jg     6cd4d698 <___gdtoa+0x1ac>
6cd4d542:	31 d2                	xor    %edx,%edx
6cd4d544:	89 14 24             	mov    %edx,(%esp)
6cd4d547:	e8 7c 1d 00 00       	call   6cd4f2c8 <___Balloc_D2A>
6cd4d54c:	89 c3                	mov    %eax,%ebx
6cd4d54e:	8d 47 ff             	lea    -0x1(%edi),%eax
6cd4d551:	c1 f8 05             	sar    $0x5,%eax
6cd4d554:	8b 94 24 a8 00 00 00 	mov    0xa8(%esp),%edx
6cd4d55b:	8d 2c 82             	lea    (%edx,%eax,4),%ebp
6cd4d55e:	8d 4b 14             	lea    0x14(%ebx),%ecx
6cd4d561:	89 4c 24 14          	mov    %ecx,0x14(%esp)
6cd4d565:	89 ca                	mov    %ecx,%edx
6cd4d567:	8b 84 24 a8 00 00 00 	mov    0xa8(%esp),%eax
6cd4d56e:	66 90                	xchg   %ax,%ax
6cd4d570:	8b 08                	mov    (%eax),%ecx
6cd4d572:	89 0a                	mov    %ecx,(%edx)
6cd4d574:	83 c2 04             	add    $0x4,%edx
6cd4d577:	83 c0 04             	add    $0x4,%eax
6cd4d57a:	39 c5                	cmp    %eax,%ebp
6cd4d57c:	73 f2                	jae    6cd4d570 <___gdtoa+0x84>
6cd4d57e:	2b 54 24 14          	sub    0x14(%esp),%edx
6cd4d582:	c1 fa 02             	sar    $0x2,%edx
6cd4d585:	eb 03                	jmp    6cd4d58a <___gdtoa+0x9e>
6cd4d587:	90                   	nop
6cd4d588:	89 c2                	mov    %eax,%edx
6cd4d58a:	8d 42 ff             	lea    -0x1(%edx),%eax
6cd4d58d:	8b 4c 83 14          	mov    0x14(%ebx,%eax,4),%ecx
6cd4d591:	85 c9                	test   %ecx,%ecx
6cd4d593:	0f 85 2b 02 00 00    	jne    6cd4d7c4 <___gdtoa+0x2d8>
6cd4d599:	85 c0                	test   %eax,%eax
6cd4d59b:	75 eb                	jne    6cd4d588 <___gdtoa+0x9c>
6cd4d59d:	c7 43 10 00 00 00 00 	movl   $0x0,0x10(%ebx)
6cd4d5a4:	31 ed                	xor    %ebp,%ebp
6cd4d5a6:	89 1c 24             	mov    %ebx,(%esp)
6cd4d5a9:	e8 6a 27 00 00       	call   6cd4fd18 <___trailz_D2A>
6cd4d5ae:	89 44 24 7c          	mov    %eax,0x7c(%esp)
6cd4d5b2:	85 c0                	test   %eax,%eax
6cd4d5b4:	0f 85 e6 01 00 00    	jne    6cd4d7a0 <___gdtoa+0x2b4>
6cd4d5ba:	8b 8c 24 a4 00 00 00 	mov    0xa4(%esp),%ecx
6cd4d5c1:	89 4c 24 3c          	mov    %ecx,0x3c(%esp)
6cd4d5c5:	8b 43 10             	mov    0x10(%ebx),%eax
6cd4d5c8:	85 c0                	test   %eax,%eax
6cd4d5ca:	0f 85 dc 00 00 00    	jne    6cd4d6ac <___gdtoa+0x1c0>
6cd4d5d0:	89 1c 24             	mov    %ebx,(%esp)
6cd4d5d3:	e8 a0 1d 00 00       	call   6cd4f378 <___Bfree_D2A>
6cd4d5d8:	8b b4 24 b8 00 00 00 	mov    0xb8(%esp),%esi
6cd4d5df:	c7 06 01 00 00 00    	movl   $0x1,(%esi)
6cd4d5e5:	c7 44 24 08 01 00 00 	movl   $0x1,0x8(%esp)
6cd4d5ec:	00 
6cd4d5ed:	8b 84 24 bc 00 00 00 	mov    0xbc(%esp),%eax
6cd4d5f4:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4d5f8:	c7 04 24 45 49 d5 6c 	movl   $0x6cd54945,(%esp)
6cd4d5ff:	e8 00 19 00 00       	call   6cd4ef04 <___nrv_alloc_D2A>
6cd4d604:	89 44 24 14          	mov    %eax,0x14(%esp)
6cd4d608:	8b 44 24 14          	mov    0x14(%esp),%eax
6cd4d60c:	81 c4 8c 00 00 00    	add    $0x8c,%esp
6cd4d612:	5b                   	pop    %ebx
6cd4d613:	5e                   	pop    %esi
6cd4d614:	5f                   	pop    %edi
6cd4d615:	5d                   	pop    %ebp
6cd4d616:	c3                   	ret
6cd4d617:	90                   	nop
6cd4d618:	8b 84 24 b8 00 00 00 	mov    0xb8(%esp),%eax
6cd4d61f:	c7 00 00 80 ff ff    	movl   $0xffff8000,(%eax)
6cd4d625:	c7 44 24 08 03 00 00 	movl   $0x3,0x8(%esp)
6cd4d62c:	00 
6cd4d62d:	8b 94 24 bc 00 00 00 	mov    0xbc(%esp),%edx
6cd4d634:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4d638:	c7 04 24 41 49 d5 6c 	movl   $0x6cd54941,(%esp)
6cd4d63f:	e8 c0 18 00 00       	call   6cd4ef04 <___nrv_alloc_D2A>
6cd4d644:	89 44 24 14          	mov    %eax,0x14(%esp)
6cd4d648:	8b 44 24 14          	mov    0x14(%esp),%eax
6cd4d64c:	81 c4 8c 00 00 00    	add    $0x8c,%esp
6cd4d652:	5b                   	pop    %ebx
6cd4d653:	5e                   	pop    %esi
6cd4d654:	5f                   	pop    %edi
6cd4d655:	5d                   	pop    %ebp
6cd4d656:	c3                   	ret
6cd4d657:	90                   	nop
6cd4d658:	8b 8c 24 b8 00 00 00 	mov    0xb8(%esp),%ecx
6cd4d65f:	c7 01 00 80 ff ff    	movl   $0xffff8000,(%ecx)
6cd4d665:	c7 44 24 08 08 00 00 	movl   $0x8,0x8(%esp)
6cd4d66c:	00 
6cd4d66d:	8b b4 24 bc 00 00 00 	mov    0xbc(%esp),%esi
6cd4d674:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4d678:	c7 04 24 38 49 d5 6c 	movl   $0x6cd54938,(%esp)
6cd4d67f:	e8 80 18 00 00       	call   6cd4ef04 <___nrv_alloc_D2A>
6cd4d684:	89 44 24 14          	mov    %eax,0x14(%esp)
6cd4d688:	8b 44 24 14          	mov    0x14(%esp),%eax
6cd4d68c:	81 c4 8c 00 00 00    	add    $0x8c,%esp
6cd4d692:	5b                   	pop    %ebx
6cd4d693:	5e                   	pop    %esi
6cd4d694:	5f                   	pop    %edi
6cd4d695:	5d                   	pop    %ebp
6cd4d696:	c3                   	ret
6cd4d697:	90                   	nop
6cd4d698:	31 d2                	xor    %edx,%edx
6cd4d69a:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4d69f:	90                   	nop
6cd4d6a0:	d1 e0                	shl    %eax
6cd4d6a2:	42                   	inc    %edx
6cd4d6a3:	39 c7                	cmp    %eax,%edi
6cd4d6a5:	7f f9                	jg     6cd4d6a0 <___gdtoa+0x1b4>
6cd4d6a7:	e9 98 fe ff ff       	jmp    6cd4d544 <___gdtoa+0x58>
6cd4d6ac:	8d 44 24 7c          	lea    0x7c(%esp),%eax
6cd4d6b0:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4d6b4:	89 1c 24             	mov    %ebx,(%esp)
6cd4d6b7:	e8 6c 23 00 00       	call   6cd4fa28 <___b2d_D2A>
6cd4d6bc:	dd 5c 24 28          	fstpl  0x28(%esp)
6cd4d6c0:	8b 4c 24 3c          	mov    0x3c(%esp),%ecx
6cd4d6c4:	8d 54 29 ff          	lea    -0x1(%ecx,%ebp,1),%edx
6cd4d6c8:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
6cd4d6cc:	81 e1 ff ff 0f 00    	and    $0xfffff,%ecx
6cd4d6d2:	81 c9 00 00 f0 3f    	or     $0x3ff00000,%ecx
6cd4d6d8:	89 4c 24 2c          	mov    %ecx,0x2c(%esp)
6cd4d6dc:	dd 44 24 28          	fldl   0x28(%esp)
6cd4d6e0:	d8 25 5c 49 d5 6c    	fsubs  0x6cd5495c
6cd4d6e6:	dc 0d 60 49 d5 6c    	fmull  0x6cd54960
6cd4d6ec:	dc 05 68 49 d5 6c    	faddl  0x6cd54968
6cd4d6f2:	dd 05 70 49 d5 6c    	fldl   0x6cd54970
6cd4d6f8:	52                   	push   %edx
6cd4d6f9:	da 0c 24             	fimull (%esp)
6cd4d6fc:	83 c4 04             	add    $0x4,%esp
6cd4d6ff:	de c1                	faddp  %st,%st(1)
6cd4d701:	89 d0                	mov    %edx,%eax
6cd4d703:	85 d2                	test   %edx,%edx
6cd4d705:	0f 88 6d 0a 00 00    	js     6cd4e178 <___gdtoa+0xc8c>
6cd4d70b:	2d 35 04 00 00       	sub    $0x435,%eax
6cd4d710:	85 c0                	test   %eax,%eax
6cd4d712:	7e 0f                	jle    6cd4d723 <___gdtoa+0x237>
6cd4d714:	dd 05 78 49 d5 6c    	fldl   0x6cd54978
6cd4d71a:	50                   	push   %eax
6cd4d71b:	da 0c 24             	fimull (%esp)
6cd4d71e:	83 c4 04             	add    $0x4,%esp
6cd4d721:	de c1                	faddp  %st,%st(1)
6cd4d723:	d9 7c 24 6e          	fnstcw 0x6e(%esp)
6cd4d727:	66 8b 44 24 6e       	mov    0x6e(%esp),%ax
6cd4d72c:	b4 0c                	mov    $0xc,%ah
6cd4d72e:	66 89 44 24 6c       	mov    %ax,0x6c(%esp)
6cd4d733:	d9 6c 24 6c          	fldcw  0x6c(%esp)
6cd4d737:	db 54 24 34          	fistl  0x34(%esp)
6cd4d73b:	d9 6c 24 6e          	fldcw  0x6e(%esp)
6cd4d73f:	d9 ee                	fldz
6cd4d741:	dd e9                	fucomp %st(1)
6cd4d743:	df e0                	fnstsw %ax
6cd4d745:	f6 c4 45             	test   $0x45,%ah
6cd4d748:	75 16                	jne    6cd4d760 <___gdtoa+0x274>
6cd4d74a:	db 44 24 34          	fildl  0x34(%esp)
6cd4d74e:	da e9                	fucompp
6cd4d750:	df e0                	fnstsw %ax
6cd4d752:	80 e4 45             	and    $0x45,%ah
6cd4d755:	80 fc 40             	cmp    $0x40,%ah
6cd4d758:	0f 85 8e 08 00 00    	jne    6cd4dfec <___gdtoa+0xb00>
6cd4d75e:	eb 02                	jmp    6cd4d762 <___gdtoa+0x276>
6cd4d760:	dd d8                	fstp   %st(0)
6cd4d762:	89 d0                	mov    %edx,%eax
6cd4d764:	c1 e0 14             	shl    $0x14,%eax
6cd4d767:	01 c8                	add    %ecx,%eax
6cd4d769:	89 44 24 2c          	mov    %eax,0x2c(%esp)
6cd4d76d:	83 7c 24 34 16       	cmpl   $0x16,0x34(%esp)
6cd4d772:	77 68                	ja     6cd4d7dc <___gdtoa+0x2f0>
6cd4d774:	8b 44 24 34          	mov    0x34(%esp),%eax
6cd4d778:	dd 04 c5 20 4a d5 6c 	fldl   0x6cd54a20(,%eax,8)
6cd4d77f:	dd 44 24 28          	fldl   0x28(%esp)
6cd4d783:	d9 c9                	fxch   %st(1)
6cd4d785:	da e9                	fucompp
6cd4d787:	df e0                	fnstsw %ax
6cd4d789:	f6 c4 45             	test   $0x45,%ah
6cd4d78c:	0f 85 4a 08 00 00    	jne    6cd4dfdc <___gdtoa+0xaf0>
6cd4d792:	ff 4c 24 34          	decl   0x34(%esp)
6cd4d796:	c7 44 24 5c 00 00 00 	movl   $0x0,0x5c(%esp)
6cd4d79d:	00 
6cd4d79e:	eb 44                	jmp    6cd4d7e4 <___gdtoa+0x2f8>
6cd4d7a0:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4d7a4:	89 1c 24             	mov    %ebx,(%esp)
6cd4d7a7:	e8 78 24 00 00       	call   6cd4fc24 <___rshift_D2A>
6cd4d7ac:	8b 44 24 7c          	mov    0x7c(%esp),%eax
6cd4d7b0:	8b 94 24 a4 00 00 00 	mov    0xa4(%esp),%edx
6cd4d7b7:	01 c2                	add    %eax,%edx
6cd4d7b9:	89 54 24 3c          	mov    %edx,0x3c(%esp)
6cd4d7bd:	29 c5                	sub    %eax,%ebp
6cd4d7bf:	e9 01 fe ff ff       	jmp    6cd4d5c5 <___gdtoa+0xd9>
6cd4d7c4:	89 53 10             	mov    %edx,0x10(%ebx)
6cd4d7c7:	0f bd 44 93 10       	bsr    0x10(%ebx,%edx,4),%eax
6cd4d7cc:	83 f0 1f             	xor    $0x1f,%eax
6cd4d7cf:	89 d5                	mov    %edx,%ebp
6cd4d7d1:	c1 e5 05             	shl    $0x5,%ebp
6cd4d7d4:	29 c5                	sub    %eax,%ebp
6cd4d7d6:	e9 cb fd ff ff       	jmp    6cd4d5a6 <___gdtoa+0xba>
6cd4d7db:	90                   	nop
6cd4d7dc:	c7 44 24 5c 01 00 00 	movl   $0x1,0x5c(%esp)
6cd4d7e3:	00 
6cd4d7e4:	8d 45 ff             	lea    -0x1(%ebp),%eax
6cd4d7e7:	29 d0                	sub    %edx,%eax
6cd4d7e9:	0f 88 ad 08 00 00    	js     6cd4e09c <___gdtoa+0xbb0>
6cd4d7ef:	89 44 24 30          	mov    %eax,0x30(%esp)
6cd4d7f3:	c7 44 24 44 00 00 00 	movl   $0x0,0x44(%esp)
6cd4d7fa:	00 
6cd4d7fb:	8b 4c 24 34          	mov    0x34(%esp),%ecx
6cd4d7ff:	85 c9                	test   %ecx,%ecx
6cd4d801:	0f 88 a9 08 00 00    	js     6cd4e0b0 <___gdtoa+0xbc4>
6cd4d807:	8b 54 24 34          	mov    0x34(%esp),%edx
6cd4d80b:	01 54 24 30          	add    %edx,0x30(%esp)
6cd4d80f:	89 54 24 4c          	mov    %edx,0x4c(%esp)
6cd4d813:	c7 44 24 48 00 00 00 	movl   $0x0,0x48(%esp)
6cd4d81a:	00 
6cd4d81b:	83 bc 24 b0 00 00 00 	cmpl   $0x9,0xb0(%esp)
6cd4d822:	09 
6cd4d823:	0f 87 3b 03 00 00    	ja     6cd4db64 <___gdtoa+0x678>
6cd4d829:	83 bc 24 b0 00 00 00 	cmpl   $0x5,0xb0(%esp)
6cd4d830:	05 
6cd4d831:	0f 8e ac 10 00 00    	jle    6cd4e8e3 <___gdtoa+0x13f7>
6cd4d837:	83 ac 24 b0 00 00 00 	subl   $0x4,0xb0(%esp)
6cd4d83e:	04 
6cd4d83f:	c7 44 24 60 00 00 00 	movl   $0x0,0x60(%esp)
6cd4d846:	00 
6cd4d847:	83 bc 24 b0 00 00 00 	cmpl   $0x3,0xb0(%esp)
6cd4d84e:	03 
6cd4d84f:	0f 84 ce 07 00 00    	je     6cd4e023 <___gdtoa+0xb37>
6cd4d855:	0f 8f 24 09 00 00    	jg     6cd4e17f <___gdtoa+0xc93>
6cd4d85b:	83 bc 24 b0 00 00 00 	cmpl   $0x2,0xb0(%esp)
6cd4d862:	02 
6cd4d863:	0f 85 0e 03 00 00    	jne    6cd4db77 <___gdtoa+0x68b>
6cd4d869:	c7 44 24 58 00 00 00 	movl   $0x0,0x58(%esp)
6cd4d870:	00 
6cd4d871:	8b 94 24 b4 00 00 00 	mov    0xb4(%esp),%edx
6cd4d878:	85 d2                	test   %edx,%edx
6cd4d87a:	0f 8e a6 0b 00 00    	jle    6cd4e426 <___gdtoa+0xf3a>
6cd4d880:	8b 84 24 b4 00 00 00 	mov    0xb4(%esp),%eax
6cd4d887:	89 44 24 7c          	mov    %eax,0x7c(%esp)
6cd4d88b:	89 44 24 50          	mov    %eax,0x50(%esp)
6cd4d88f:	89 44 24 64          	mov    %eax,0x64(%esp)
6cd4d893:	89 44 24 38          	mov    %eax,0x38(%esp)
6cd4d897:	89 04 24             	mov    %eax,(%esp)
6cd4d89a:	e8 31 16 00 00       	call   6cd4eed0 <___rv_alloc_D2A>
6cd4d89f:	89 44 24 14          	mov    %eax,0x14(%esp)
6cd4d8a3:	8b 94 24 a0 00 00 00 	mov    0xa0(%esp),%edx
6cd4d8aa:	8b 42 0c             	mov    0xc(%edx),%eax
6cd4d8ad:	48                   	dec    %eax
6cd4d8ae:	89 44 24 40          	mov    %eax,0x40(%esp)
6cd4d8b2:	83 f8 00             	cmp    $0x0,%eax
6cd4d8b5:	74 0f                	je     6cd4d8c6 <___gdtoa+0x3da>
6cd4d8b7:	0f 8c 99 07 00 00    	jl     6cd4e056 <___gdtoa+0xb6a>
6cd4d8bd:	83 e6 08             	and    $0x8,%esi
6cd4d8c0:	0f 85 02 07 00 00    	jne    6cd4dfc8 <___gdtoa+0xadc>
6cd4d8c6:	83 7c 24 50 0e       	cmpl   $0xe,0x50(%esp)
6cd4d8cb:	0f 87 8b 01 00 00    	ja     6cd4da5c <___gdtoa+0x570>
6cd4d8d1:	8b 44 24 60          	mov    0x60(%esp),%eax
6cd4d8d5:	85 c0                	test   %eax,%eax
6cd4d8d7:	0f 84 7f 01 00 00    	je     6cd4da5c <___gdtoa+0x570>
6cd4d8dd:	8b 74 24 40          	mov    0x40(%esp),%esi
6cd4d8e1:	85 f6                	test   %esi,%esi
6cd4d8e3:	0f 85 73 01 00 00    	jne    6cd4da5c <___gdtoa+0x570>
6cd4d8e9:	8b 4c 24 34          	mov    0x34(%esp),%ecx
6cd4d8ed:	85 c9                	test   %ecx,%ecx
6cd4d8ef:	0f 85 67 01 00 00    	jne    6cd4da5c <___gdtoa+0x570>
6cd4d8f5:	c7 44 24 7c 00 00 00 	movl   $0x0,0x7c(%esp)
6cd4d8fc:	00 
6cd4d8fd:	dd 44 24 28          	fldl   0x28(%esp)
6cd4d901:	8b 54 24 5c          	mov    0x5c(%esp),%edx
6cd4d905:	85 d2                	test   %edx,%edx
6cd4d907:	0f 84 1c 0d 00 00    	je     6cd4e629 <___gdtoa+0x113d>
6cd4d90d:	d9 e8                	fld1
6cd4d90f:	dd e9                	fucomp %st(1)
6cd4d911:	df e0                	fnstsw %ax
6cd4d913:	f6 c4 45             	test   $0x45,%ah
6cd4d916:	0f 85 0d 0d 00 00    	jne    6cd4e629 <___gdtoa+0x113d>
6cd4d91c:	83 7c 24 38 00       	cmpl   $0x0,0x38(%esp)
6cd4d921:	0f 84 61 0f 00 00    	je     6cd4e888 <___gdtoa+0x139c>
6cd4d927:	83 7c 24 64 00       	cmpl   $0x0,0x64(%esp)
6cd4d92c:	0f 8e 23 01 00 00    	jle    6cd4da55 <___gdtoa+0x569>
6cd4d932:	d9 c0                	fld    %st(0)
6cd4d934:	d8 0d 8c 49 d5 6c    	fmuls  0x6cd5498c
6cd4d93a:	dd 54 24 28          	fstl   0x28(%esp)
6cd4d93e:	d9 c0                	fld    %st(0)
6cd4d940:	d8 0d 90 49 d5 6c    	fmuls  0x6cd54990
6cd4d946:	d8 05 94 49 d5 6c    	fadds  0x6cd54994
6cd4d94c:	dd 5c 24 50          	fstpl  0x50(%esp)
6cd4d950:	81 6c 24 54 00 00 40 	subl   $0x3400000,0x54(%esp)
6cd4d957:	03 
6cd4d958:	8b 54 24 64          	mov    0x64(%esp),%edx
6cd4d95c:	83 c9 ff             	or     $0xffffffff,%ecx
6cd4d95f:	8b 74 24 58          	mov    0x58(%esp),%esi
6cd4d963:	85 f6                	test   %esi,%esi
6cd4d965:	0f 84 a7 0d 00 00    	je     6cd4e712 <___gdtoa+0x1226>
6cd4d96b:	dd 44 24 50          	fldl   0x50(%esp)
6cd4d96f:	d9 05 9c 49 d5 6c    	flds   0x6cd5499c
6cd4d975:	dc 34 d5 18 4a d5 6c 	fdivl  0x6cd54a18(,%edx,8)
6cd4d97c:	de e1                	fsubp  %st,%st(1)
6cd4d97e:	d9 c9                	fxch   %st(1)
6cd4d980:	c7 44 24 7c 00 00 00 	movl   $0x0,0x7c(%esp)
6cd4d987:	00 
6cd4d988:	d9 7c 24 6e          	fnstcw 0x6e(%esp)
6cd4d98c:	66 8b 44 24 6e       	mov    0x6e(%esp),%ax
6cd4d991:	b4 0c                	mov    $0xc,%ah
6cd4d993:	66 89 44 24 6c       	mov    %ax,0x6c(%esp)
6cd4d998:	d9 6c 24 6c          	fldcw  0x6c(%esp)
6cd4d99c:	db 54 24 68          	fistl  0x68(%esp)
6cd4d9a0:	d9 6c 24 6e          	fldcw  0x6e(%esp)
6cd4d9a4:	8b 44 24 68          	mov    0x68(%esp),%eax
6cd4d9a8:	50                   	push   %eax
6cd4d9a9:	da 24 24             	fisubl (%esp)
6cd4d9ac:	d9 c9                	fxch   %st(1)
6cd4d9ae:	83 c4 04             	add    $0x4,%esp
6cd4d9b1:	83 c0 30             	add    $0x30,%eax
6cd4d9b4:	8b 74 24 14          	mov    0x14(%esp),%esi
6cd4d9b8:	88 06                	mov    %al,(%esi)
6cd4d9ba:	8b 74 24 14          	mov    0x14(%esp),%esi
6cd4d9be:	46                   	inc    %esi
6cd4d9bf:	dd e1                	fucom  %st(1)
6cd4d9c1:	df e0                	fnstsw %ax
6cd4d9c3:	f6 c4 45             	test   $0x45,%ah
6cd4d9c6:	0f 84 8f 0e 00 00    	je     6cd4e85b <___gdtoa+0x136f>
6cd4d9cc:	d9 c1                	fld    %st(1)
6cd4d9ce:	d8 2d 88 49 d5 6c    	fsubrs 0x6cd54988
6cd4d9d4:	d9 c9                	fxch   %st(1)
6cd4d9d6:	dd e1                	fucom  %st(1)
6cd4d9d8:	df e0                	fnstsw %ax
6cd4d9da:	dd d9                	fstp   %st(1)
6cd4d9dc:	f6 c4 45             	test   $0x45,%ah
6cd4d9df:	0f 84 ed 0d 00 00    	je     6cd4e7d2 <___gdtoa+0x12e6>
6cd4d9e5:	d9 05 8c 49 d5 6c    	flds   0x6cd5498c
6cd4d9eb:	eb 51                	jmp    6cd4da3e <___gdtoa+0x552>
6cd4d9ed:	d9 c0                	fld    %st(0)
6cd4d9ef:	dc ca                	fmul   %st,%st(2)
6cd4d9f1:	de cb                	fmulp  %st,%st(3)
6cd4d9f3:	d9 ca                	fxch   %st(2)
6cd4d9f5:	d9 6c 24 6c          	fldcw  0x6c(%esp)
6cd4d9f9:	db 54 24 68          	fistl  0x68(%esp)
6cd4d9fd:	d9 6c 24 6e          	fldcw  0x6e(%esp)
6cd4da01:	8b 44 24 68          	mov    0x68(%esp),%eax
6cd4da05:	50                   	push   %eax
6cd4da06:	da 24 24             	fisubl (%esp)
6cd4da09:	d9 c9                	fxch   %st(1)
6cd4da0b:	83 c4 04             	add    $0x4,%esp
6cd4da0e:	83 c0 30             	add    $0x30,%eax
6cd4da11:	88 06                	mov    %al,(%esi)
6cd4da13:	46                   	inc    %esi
6cd4da14:	dd e1                	fucom  %st(1)
6cd4da16:	df e0                	fnstsw %ax
6cd4da18:	f6 c4 45             	test   $0x45,%ah
6cd4da1b:	0f 84 40 0e 00 00    	je     6cd4e861 <___gdtoa+0x1375>
6cd4da21:	d9 c1                	fld    %st(1)
6cd4da23:	d8 2d 88 49 d5 6c    	fsubrs 0x6cd54988
6cd4da29:	d9 c9                	fxch   %st(1)
6cd4da2b:	dd e1                	fucom  %st(1)
6cd4da2d:	df e0                	fnstsw %ax
6cd4da2f:	dd d9                	fstp   %st(1)
6cd4da31:	f6 c4 45             	test   $0x45,%ah
6cd4da34:	0f 84 a0 0d 00 00    	je     6cd4e7da <___gdtoa+0x12ee>
6cd4da3a:	d9 c9                	fxch   %st(1)
6cd4da3c:	d9 ca                	fxch   %st(2)
6cd4da3e:	8b 44 24 7c          	mov    0x7c(%esp),%eax
6cd4da42:	40                   	inc    %eax
6cd4da43:	89 44 24 7c          	mov    %eax,0x7c(%esp)
6cd4da47:	39 c2                	cmp    %eax,%edx
6cd4da49:	7f a2                	jg     6cd4d9ed <___gdtoa+0x501>
6cd4da4b:	dd d8                	fstp   %st(0)
6cd4da4d:	dd d8                	fstp   %st(0)
6cd4da4f:	dd d8                	fstp   %st(0)
6cd4da51:	eb 02                	jmp    6cd4da55 <___gdtoa+0x569>
6cd4da53:	dd d8                	fstp   %st(0)
6cd4da55:	dd 5c 24 28          	fstpl  0x28(%esp)
6cd4da59:	8d 76 00             	lea    0x0(%esi),%esi
6cd4da5c:	8b 44 24 3c          	mov    0x3c(%esp),%eax
6cd4da60:	85 c0                	test   %eax,%eax
6cd4da62:	0f 88 64 01 00 00    	js     6cd4dbcc <___gdtoa+0x6e0>
6cd4da68:	83 7c 24 34 0e       	cmpl   $0xe,0x34(%esp)
6cd4da6d:	0f 8f 59 01 00 00    	jg     6cd4dbcc <___gdtoa+0x6e0>
6cd4da73:	8b 44 24 34          	mov    0x34(%esp),%eax
6cd4da77:	dd 04 c5 20 4a d5 6c 	fldl   0x6cd54a20(,%eax,8)
6cd4da7e:	8b ac 24 b4 00 00 00 	mov    0xb4(%esp),%ebp
6cd4da85:	85 ed                	test   %ebp,%ebp
6cd4da87:	0f 88 3b 09 00 00    	js     6cd4e3c8 <___gdtoa+0xedc>
6cd4da8d:	c7 44 24 7c 01 00 00 	movl   $0x1,0x7c(%esp)
6cd4da94:	00 
6cd4da95:	dd 44 24 28          	fldl   0x28(%esp)
6cd4da99:	d9 c0                	fld    %st(0)
6cd4da9b:	d8 f2                	fdiv   %st(2),%st
6cd4da9d:	d9 7c 24 6e          	fnstcw 0x6e(%esp)
6cd4daa1:	66 8b 44 24 6e       	mov    0x6e(%esp),%ax
6cd4daa6:	b4 0c                	mov    $0xc,%ah
6cd4daa8:	66 89 44 24 6c       	mov    %ax,0x6c(%esp)
6cd4daad:	d9 6c 24 6c          	fldcw  0x6c(%esp)
6cd4dab1:	db 5c 24 68          	fistpl 0x68(%esp)
6cd4dab5:	d9 6c 24 6e          	fldcw  0x6e(%esp)
6cd4dab9:	8b 54 24 68          	mov    0x68(%esp),%edx
6cd4dabd:	d9 c1                	fld    %st(1)
6cd4dabf:	52                   	push   %edx
6cd4dac0:	da 0c 24             	fimull (%esp)
6cd4dac3:	83 c4 04             	add    $0x4,%esp
6cd4dac6:	de e9                	fsubrp %st,%st(1)
6cd4dac8:	8d 42 30             	lea    0x30(%edx),%eax
6cd4dacb:	8b 4c 24 14          	mov    0x14(%esp),%ecx
6cd4dacf:	88 01                	mov    %al,(%ecx)
6cd4dad1:	89 ce                	mov    %ecx,%esi
6cd4dad3:	46                   	inc    %esi
6cd4dad4:	d9 ee                	fldz
6cd4dad6:	d9 c9                	fxch   %st(1)
6cd4dad8:	dd e1                	fucom  %st(1)
6cd4dada:	df e0                	fnstsw %ax
6cd4dadc:	dd d9                	fstp   %st(1)
6cd4dade:	80 e4 45             	and    $0x45,%ah
6cd4dae1:	80 fc 40             	cmp    $0x40,%ah
6cd4dae4:	74 6c                	je     6cd4db52 <___gdtoa+0x666>
6cd4dae6:	8b 44 24 7c          	mov    0x7c(%esp),%eax
6cd4daea:	39 44 24 38          	cmp    %eax,0x38(%esp)
6cd4daee:	0f 84 71 07 00 00    	je     6cd4e265 <___gdtoa+0xd79>
6cd4daf4:	d9 05 8c 49 d5 6c    	flds   0x6cd5498c
6cd4dafa:	8b 4c 24 38          	mov    0x38(%esp),%ecx
6cd4dafe:	eb 0c                	jmp    6cd4db0c <___gdtoa+0x620>
6cd4db00:	8b 44 24 7c          	mov    0x7c(%esp),%eax
6cd4db04:	39 c1                	cmp    %eax,%ecx
6cd4db06:	0f 84 57 07 00 00    	je     6cd4e263 <___gdtoa+0xd77>
6cd4db0c:	40                   	inc    %eax
6cd4db0d:	89 44 24 7c          	mov    %eax,0x7c(%esp)
6cd4db11:	dc c9                	fmul   %st,%st(1)
6cd4db13:	d9 c1                	fld    %st(1)
6cd4db15:	d8 f3                	fdiv   %st(3),%st
6cd4db17:	d9 6c 24 6c          	fldcw  0x6c(%esp)
6cd4db1b:	db 5c 24 68          	fistpl 0x68(%esp)
6cd4db1f:	d9 6c 24 6e          	fldcw  0x6e(%esp)
6cd4db23:	8b 54 24 68          	mov    0x68(%esp),%edx
6cd4db27:	d9 c2                	fld    %st(2)
6cd4db29:	52                   	push   %edx
6cd4db2a:	da 0c 24             	fimull (%esp)
6cd4db2d:	83 c4 04             	add    $0x4,%esp
6cd4db30:	de ea                	fsubrp %st,%st(2)
6cd4db32:	8d 42 30             	lea    0x30(%edx),%eax
6cd4db35:	88 06                	mov    %al,(%esi)
6cd4db37:	46                   	inc    %esi
6cd4db38:	d9 ee                	fldz
6cd4db3a:	d9 ca                	fxch   %st(2)
6cd4db3c:	dd e2                	fucom  %st(2)
6cd4db3e:	df e0                	fnstsw %ax
6cd4db40:	dd da                	fstp   %st(2)
6cd4db42:	80 e4 45             	and    $0x45,%ah
6cd4db45:	80 fc 40             	cmp    $0x40,%ah
6cd4db48:	75 b6                	jne    6cd4db00 <___gdtoa+0x614>
6cd4db4a:	dd d8                	fstp   %st(0)
6cd4db4c:	dd d8                	fstp   %st(0)
6cd4db4e:	dd d8                	fstp   %st(0)
6cd4db50:	eb 04                	jmp    6cd4db56 <___gdtoa+0x66a>
6cd4db52:	dd d8                	fstp   %st(0)
6cd4db54:	dd d8                	fstp   %st(0)
6cd4db56:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
6cd4db5d:	00 
6cd4db5e:	e9 c3 03 00 00       	jmp    6cd4df26 <___gdtoa+0xa3a>
6cd4db63:	90                   	nop
6cd4db64:	c7 44 24 60 01 00 00 	movl   $0x1,0x60(%esp)
6cd4db6b:	00 
6cd4db6c:	c7 84 24 b0 00 00 00 	movl   $0x0,0xb0(%esp)
6cd4db73:	00 00 00 00 
6cd4db77:	dd 05 80 49 d5 6c    	fldl   0x6cd54980
6cd4db7d:	57                   	push   %edi
6cd4db7e:	da 0c 24             	fimull (%esp)
6cd4db81:	83 c4 04             	add    $0x4,%esp
6cd4db84:	d9 6c 24 6c          	fldcw  0x6c(%esp)
6cd4db88:	db 5c 24 68          	fistpl 0x68(%esp)
6cd4db8c:	d9 6c 24 6e          	fldcw  0x6e(%esp)
6cd4db90:	8b 44 24 68          	mov    0x68(%esp),%eax
6cd4db94:	83 c0 03             	add    $0x3,%eax
6cd4db97:	89 44 24 7c          	mov    %eax,0x7c(%esp)
6cd4db9b:	c7 44 24 50 ff ff ff 	movl   $0xffffffff,0x50(%esp)
6cd4dba2:	ff 
6cd4dba3:	c7 44 24 58 01 00 00 	movl   $0x1,0x58(%esp)
6cd4dbaa:	00 
6cd4dbab:	c7 44 24 64 ff ff ff 	movl   $0xffffffff,0x64(%esp)
6cd4dbb2:	ff 
6cd4dbb3:	c7 44 24 38 ff ff ff 	movl   $0xffffffff,0x38(%esp)
6cd4dbba:	ff 
6cd4dbbb:	c7 84 24 b4 00 00 00 	movl   $0x0,0xb4(%esp)
6cd4dbc2:	00 00 00 00 
6cd4dbc6:	e9 cc fc ff ff       	jmp    6cd4d897 <___gdtoa+0x3ab>
6cd4dbcb:	90                   	nop
6cd4dbcc:	8b 74 24 58          	mov    0x58(%esp),%esi
6cd4dbd0:	85 f6                	test   %esi,%esi
6cd4dbd2:	0f 85 98 03 00 00    	jne    6cd4df70 <___gdtoa+0xa84>
6cd4dbd8:	8b 74 24 48          	mov    0x48(%esp),%esi
6cd4dbdc:	8b 7c 24 44          	mov    0x44(%esp),%edi
6cd4dbe0:	c7 44 24 3c 00 00 00 	movl   $0x0,0x3c(%esp)
6cd4dbe7:	00 
6cd4dbe8:	85 ff                	test   %edi,%edi
6cd4dbea:	74 20                	je     6cd4dc0c <___gdtoa+0x720>
6cd4dbec:	8b 4c 24 30          	mov    0x30(%esp),%ecx
6cd4dbf0:	85 c9                	test   %ecx,%ecx
6cd4dbf2:	7e 18                	jle    6cd4dc0c <___gdtoa+0x720>
6cd4dbf4:	8b 44 24 30          	mov    0x30(%esp),%eax
6cd4dbf8:	39 f8                	cmp    %edi,%eax
6cd4dbfa:	7e 02                	jle    6cd4dbfe <___gdtoa+0x712>
6cd4dbfc:	89 f8                	mov    %edi,%eax
6cd4dbfe:	89 44 24 7c          	mov    %eax,0x7c(%esp)
6cd4dc02:	29 44 24 44          	sub    %eax,0x44(%esp)
6cd4dc06:	29 c7                	sub    %eax,%edi
6cd4dc08:	29 44 24 30          	sub    %eax,0x30(%esp)
6cd4dc0c:	8b 54 24 48          	mov    0x48(%esp),%edx
6cd4dc10:	85 d2                	test   %edx,%edx
6cd4dc12:	7e 4e                	jle    6cd4dc62 <___gdtoa+0x776>
6cd4dc14:	8b 44 24 58          	mov    0x58(%esp),%eax
6cd4dc18:	85 c0                	test   %eax,%eax
6cd4dc1a:	0f 84 6d 06 00 00    	je     6cd4e28d <___gdtoa+0xda1>
6cd4dc20:	85 f6                	test   %esi,%esi
6cd4dc22:	7e 32                	jle    6cd4dc56 <___gdtoa+0x76a>
6cd4dc24:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4dc28:	8b 54 24 3c          	mov    0x3c(%esp),%edx
6cd4dc2c:	89 14 24             	mov    %edx,(%esp)
6cd4dc2f:	e8 24 1a 00 00       	call   6cd4f658 <___pow5mult_D2A>
6cd4dc34:	89 44 24 3c          	mov    %eax,0x3c(%esp)
6cd4dc38:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd4dc3c:	89 04 24             	mov    %eax,(%esp)
6cd4dc3f:	e8 9c 18 00 00       	call   6cd4f4e0 <___mult_D2A>
6cd4dc44:	89 1c 24             	mov    %ebx,(%esp)
6cd4dc47:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd4dc4b:	e8 28 17 00 00       	call   6cd4f378 <___Bfree_D2A>
6cd4dc50:	8b 44 24 10          	mov    0x10(%esp),%eax
6cd4dc54:	89 c3                	mov    %eax,%ebx
6cd4dc56:	8b 44 24 48          	mov    0x48(%esp),%eax
6cd4dc5a:	29 f0                	sub    %esi,%eax
6cd4dc5c:	0f 85 d4 07 00 00    	jne    6cd4e436 <___gdtoa+0xf4a>
6cd4dc62:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
6cd4dc69:	e8 4a 18 00 00       	call   6cd4f4b8 <___i2b_D2A>
6cd4dc6e:	89 44 24 28          	mov    %eax,0x28(%esp)
6cd4dc72:	8b 74 24 4c          	mov    0x4c(%esp),%esi
6cd4dc76:	85 f6                	test   %esi,%esi
6cd4dc78:	7e 14                	jle    6cd4dc8e <___gdtoa+0x7a2>
6cd4dc7a:	8b 74 24 4c          	mov    0x4c(%esp),%esi
6cd4dc7e:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4dc82:	89 04 24             	mov    %eax,(%esp)
6cd4dc85:	e8 ce 19 00 00       	call   6cd4f658 <___pow5mult_D2A>
6cd4dc8a:	89 44 24 28          	mov    %eax,0x28(%esp)
6cd4dc8e:	83 bc 24 b0 00 00 00 	cmpl   $0x1,0xb0(%esp)
6cd4dc95:	01 
6cd4dc96:	0f 8e 59 03 00 00    	jle    6cd4dff5 <___gdtoa+0xb09>
6cd4dc9c:	31 ed                	xor    %ebp,%ebp
6cd4dc9e:	8b 4c 24 4c          	mov    0x4c(%esp),%ecx
6cd4dca2:	85 c9                	test   %ecx,%ecx
6cd4dca4:	0f 84 de 03 00 00    	je     6cd4e088 <___gdtoa+0xb9c>
6cd4dcaa:	8b 4c 24 28          	mov    0x28(%esp),%ecx
6cd4dcae:	8b 41 10             	mov    0x10(%ecx),%eax
6cd4dcb1:	0f bd 44 81 10       	bsr    0x10(%ecx,%eax,4),%eax
6cd4dcb6:	83 f0 1f             	xor    $0x1f,%eax
6cd4dcb9:	2b 44 24 30          	sub    0x30(%esp),%eax
6cd4dcbd:	8d 70 fc             	lea    -0x4(%eax),%esi
6cd4dcc0:	83 e6 1f             	and    $0x1f,%esi
6cd4dcc3:	89 74 24 7c          	mov    %esi,0x7c(%esp)
6cd4dcc7:	8b 44 24 44          	mov    0x44(%esp),%eax
6cd4dccb:	8d 04 06             	lea    (%esi,%eax,1),%eax
6cd4dcce:	85 c0                	test   %eax,%eax
6cd4dcd0:	0f 8e be 03 00 00    	jle    6cd4e094 <___gdtoa+0xba8>
6cd4dcd6:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4dcda:	89 1c 24             	mov    %ebx,(%esp)
6cd4dcdd:	e8 8e 1a 00 00       	call   6cd4f770 <___lshift_D2A>
6cd4dce2:	89 c3                	mov    %eax,%ebx
6cd4dce4:	8b 44 24 7c          	mov    0x7c(%esp),%eax
6cd4dce8:	03 44 24 30          	add    0x30(%esp),%eax
6cd4dcec:	85 c0                	test   %eax,%eax
6cd4dcee:	7e 14                	jle    6cd4dd04 <___gdtoa+0x818>
6cd4dcf0:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4dcf4:	8b 44 24 28          	mov    0x28(%esp),%eax
6cd4dcf8:	89 04 24             	mov    %eax,(%esp)
6cd4dcfb:	e8 70 1a 00 00       	call   6cd4f770 <___lshift_D2A>
6cd4dd00:	89 44 24 28          	mov    %eax,0x28(%esp)
6cd4dd04:	8b 54 24 5c          	mov    0x5c(%esp),%edx
6cd4dd08:	85 d2                	test   %edx,%edx
6cd4dd0a:	0f 85 98 04 00 00    	jne    6cd4e1a8 <___gdtoa+0xcbc>
6cd4dd10:	8b 4c 24 38          	mov    0x38(%esp),%ecx
6cd4dd14:	85 c9                	test   %ecx,%ecx
6cd4dd16:	0f 8e dc 04 00 00    	jle    6cd4e1f8 <___gdtoa+0xd0c>
6cd4dd1c:	8b 44 24 58          	mov    0x58(%esp),%eax
6cd4dd20:	85 c0                	test   %eax,%eax
6cd4dd22:	0f 84 a4 03 00 00    	je     6cd4e0cc <___gdtoa+0xbe0>
6cd4dd28:	01 fe                	add    %edi,%esi
6cd4dd2a:	85 f6                	test   %esi,%esi
6cd4dd2c:	7e 14                	jle    6cd4dd42 <___gdtoa+0x856>
6cd4dd2e:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4dd32:	8b 54 24 3c          	mov    0x3c(%esp),%edx
6cd4dd36:	89 14 24             	mov    %edx,(%esp)
6cd4dd39:	e8 32 1a 00 00       	call   6cd4f770 <___lshift_D2A>
6cd4dd3e:	89 44 24 3c          	mov    %eax,0x3c(%esp)
6cd4dd42:	85 ed                	test   %ebp,%ebp
6cd4dd44:	0f 85 da 07 00 00    	jne    6cd4e524 <___gdtoa+0x1038>
6cd4dd4a:	8b 6c 24 3c          	mov    0x3c(%esp),%ebp
6cd4dd4e:	c7 44 24 7c 01 00 00 	movl   $0x1,0x7c(%esp)
6cd4dd55:	00 
6cd4dd56:	8b 74 24 14          	mov    0x14(%esp),%esi
6cd4dd5a:	8b 7c 24 3c          	mov    0x3c(%esp),%edi
6cd4dd5e:	89 74 24 18          	mov    %esi,0x18(%esp)
6cd4dd62:	e9 bc 00 00 00       	jmp    6cd4de23 <___gdtoa+0x937>
6cd4dd67:	90                   	nop
6cd4dd68:	89 04 24             	mov    %eax,(%esp)
6cd4dd6b:	e8 08 16 00 00       	call   6cd4f378 <___Bfree_D2A>
6cd4dd70:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4dd75:	83 7c 24 30 00       	cmpl   $0x0,0x30(%esp)
6cd4dd7a:	0f 8c 37 05 00 00    	jl     6cd4e2b7 <___gdtoa+0xdcb>
6cd4dd80:	75 1b                	jne    6cd4dd9d <___gdtoa+0x8b1>
6cd4dd82:	8b 8c 24 b0 00 00 00 	mov    0xb0(%esp),%ecx
6cd4dd89:	85 c9                	test   %ecx,%ecx
6cd4dd8b:	75 10                	jne    6cd4dd9d <___gdtoa+0x8b1>
6cd4dd8d:	8b b4 24 a8 00 00 00 	mov    0xa8(%esp),%esi
6cd4dd94:	f6 06 01             	testb  $0x1,(%esi)
6cd4dd97:	0f 84 1a 05 00 00    	je     6cd4e2b7 <___gdtoa+0xdcb>
6cd4dd9d:	85 c0                	test   %eax,%eax
6cd4dd9f:	7e 0b                	jle    6cd4ddac <___gdtoa+0x8c0>
6cd4dda1:	83 7c 24 40 02       	cmpl   $0x2,0x40(%esp)
6cd4dda6:	0f 85 c8 07 00 00    	jne    6cd4e574 <___gdtoa+0x1088>
6cd4ddac:	8a 4c 24 1c          	mov    0x1c(%esp),%cl
6cd4ddb0:	8b 74 24 18          	mov    0x18(%esp),%esi
6cd4ddb4:	88 0e                	mov    %cl,(%esi)
6cd4ddb6:	46                   	inc    %esi
6cd4ddb7:	89 74 24 18          	mov    %esi,0x18(%esp)
6cd4ddbb:	8b 44 24 38          	mov    0x38(%esp),%eax
6cd4ddbf:	39 44 24 7c          	cmp    %eax,0x7c(%esp)
6cd4ddc3:	0f 84 d3 06 00 00    	je     6cd4e49c <___gdtoa+0xfb0>
6cd4ddc9:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4ddd0:	00 
6cd4ddd1:	c7 44 24 04 0a 00 00 	movl   $0xa,0x4(%esp)
6cd4ddd8:	00 
6cd4ddd9:	89 1c 24             	mov    %ebx,(%esp)
6cd4dddc:	e8 e3 15 00 00       	call   6cd4f3c4 <___multadd_D2A>
6cd4dde1:	89 c3                	mov    %eax,%ebx
6cd4dde3:	39 ef                	cmp    %ebp,%edi
6cd4dde5:	0f 84 79 02 00 00    	je     6cd4e064 <___gdtoa+0xb78>
6cd4ddeb:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4ddf2:	00 
6cd4ddf3:	c7 44 24 04 0a 00 00 	movl   $0xa,0x4(%esp)
6cd4ddfa:	00 
6cd4ddfb:	89 3c 24             	mov    %edi,(%esp)
6cd4ddfe:	e8 c1 15 00 00       	call   6cd4f3c4 <___multadd_D2A>
6cd4de03:	89 c7                	mov    %eax,%edi
6cd4de05:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4de0c:	00 
6cd4de0d:	c7 44 24 04 0a 00 00 	movl   $0xa,0x4(%esp)
6cd4de14:	00 
6cd4de15:	89 2c 24             	mov    %ebp,(%esp)
6cd4de18:	e8 a7 15 00 00       	call   6cd4f3c4 <___multadd_D2A>
6cd4de1d:	89 c5                	mov    %eax,%ebp
6cd4de1f:	ff 44 24 7c          	incl   0x7c(%esp)
6cd4de23:	8b 44 24 28          	mov    0x28(%esp),%eax
6cd4de27:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4de2b:	89 1c 24             	mov    %ebx,(%esp)
6cd4de2e:	e8 39 11 00 00       	call   6cd4ef6c <___quorem_D2A>
6cd4de33:	89 44 24 24          	mov    %eax,0x24(%esp)
6cd4de37:	83 c0 30             	add    $0x30,%eax
6cd4de3a:	89 44 24 1c          	mov    %eax,0x1c(%esp)
6cd4de3e:	89 7c 24 04          	mov    %edi,0x4(%esp)
6cd4de42:	89 1c 24             	mov    %ebx,(%esp)
6cd4de45:	e8 16 1a 00 00       	call   6cd4f860 <___cmp_D2A>
6cd4de4a:	89 44 24 30          	mov    %eax,0x30(%esp)
6cd4de4e:	89 6c 24 04          	mov    %ebp,0x4(%esp)
6cd4de52:	8b 54 24 28          	mov    0x28(%esp),%edx
6cd4de56:	89 14 24             	mov    %edx,(%esp)
6cd4de59:	e8 4a 1a 00 00       	call   6cd4f8a8 <___diff_D2A>
6cd4de5e:	89 c6                	mov    %eax,%esi
6cd4de60:	8b 48 0c             	mov    0xc(%eax),%ecx
6cd4de63:	85 c9                	test   %ecx,%ecx
6cd4de65:	0f 85 fd fe ff ff    	jne    6cd4dd68 <___gdtoa+0x87c>
6cd4de6b:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4de6f:	89 1c 24             	mov    %ebx,(%esp)
6cd4de72:	e8 e9 19 00 00       	call   6cd4f860 <___cmp_D2A>
6cd4de77:	89 34 24             	mov    %esi,(%esp)
6cd4de7a:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd4de7e:	e8 f5 14 00 00       	call   6cd4f378 <___Bfree_D2A>
6cd4de83:	8b 44 24 10          	mov    0x10(%esp),%eax
6cd4de87:	85 c0                	test   %eax,%eax
6cd4de89:	0f 85 e6 fe ff ff    	jne    6cd4dd75 <___gdtoa+0x889>
6cd4de8f:	8b 94 24 b0 00 00 00 	mov    0xb0(%esp),%edx
6cd4de96:	85 d2                	test   %edx,%edx
6cd4de98:	0f 85 d7 fe ff ff    	jne    6cd4dd75 <___gdtoa+0x889>
6cd4de9e:	8b 8c 24 a8 00 00 00 	mov    0xa8(%esp),%ecx
6cd4dea5:	f6 01 01             	testb  $0x1,(%ecx)
6cd4dea8:	0f 85 c7 fe ff ff    	jne    6cd4dd75 <___gdtoa+0x889>
6cd4deae:	8b 74 24 40          	mov    0x40(%esp),%esi
6cd4deb2:	85 f6                	test   %esi,%esi
6cd4deb4:	0f 85 bb fe ff ff    	jne    6cd4dd75 <___gdtoa+0x889>
6cd4deba:	8b 74 24 18          	mov    0x18(%esp),%esi
6cd4debe:	83 7c 24 1c 39       	cmpl   $0x39,0x1c(%esp)
6cd4dec3:	0f 84 d4 07 00 00    	je     6cd4e69d <___gdtoa+0x11b1>
6cd4dec9:	83 7c 24 30 00       	cmpl   $0x0,0x30(%esp)
6cd4dece:	0f 8e cf 09 00 00    	jle    6cd4e8a3 <___gdtoa+0x13b7>
6cd4ded4:	8b 54 24 24          	mov    0x24(%esp),%edx
6cd4ded8:	83 c2 31             	add    $0x31,%edx
6cd4dedb:	89 54 24 1c          	mov    %edx,0x1c(%esp)
6cd4dedf:	c7 44 24 20 20 00 00 	movl   $0x20,0x20(%esp)
6cd4dee6:	00 
6cd4dee7:	8a 4c 24 1c          	mov    0x1c(%esp),%cl
6cd4deeb:	88 0e                	mov    %cl,(%esi)
6cd4deed:	46                   	inc    %esi
6cd4deee:	89 6c 24 3c          	mov    %ebp,0x3c(%esp)
6cd4def2:	66 90                	xchg   %ax,%ax
6cd4def4:	8b 44 24 28          	mov    0x28(%esp),%eax
6cd4def8:	89 04 24             	mov    %eax,(%esp)
6cd4defb:	e8 78 14 00 00       	call   6cd4f378 <___Bfree_D2A>
6cd4df00:	8b 54 24 3c          	mov    0x3c(%esp),%edx
6cd4df04:	85 d2                	test   %edx,%edx
6cd4df06:	74 1e                	je     6cd4df26 <___gdtoa+0xa3a>
6cd4df08:	85 ff                	test   %edi,%edi
6cd4df0a:	74 0e                	je     6cd4df1a <___gdtoa+0xa2e>
6cd4df0c:	3b 7c 24 3c          	cmp    0x3c(%esp),%edi
6cd4df10:	74 08                	je     6cd4df1a <___gdtoa+0xa2e>
6cd4df12:	89 3c 24             	mov    %edi,(%esp)
6cd4df15:	e8 5e 14 00 00       	call   6cd4f378 <___Bfree_D2A>
6cd4df1a:	8b 54 24 3c          	mov    0x3c(%esp),%edx
6cd4df1e:	89 14 24             	mov    %edx,(%esp)
6cd4df21:	e8 52 14 00 00       	call   6cd4f378 <___Bfree_D2A>
6cd4df26:	89 1c 24             	mov    %ebx,(%esp)
6cd4df29:	e8 4a 14 00 00       	call   6cd4f378 <___Bfree_D2A>
6cd4df2e:	c6 06 00             	movb   $0x0,(%esi)
6cd4df31:	8b 44 24 34          	mov    0x34(%esp),%eax
6cd4df35:	40                   	inc    %eax
6cd4df36:	8b 8c 24 b8 00 00 00 	mov    0xb8(%esp),%ecx
6cd4df3d:	89 01                	mov    %eax,(%ecx)
6cd4df3f:	8b 84 24 bc 00 00 00 	mov    0xbc(%esp),%eax
6cd4df46:	85 c0                	test   %eax,%eax
6cd4df48:	74 09                	je     6cd4df53 <___gdtoa+0xa67>
6cd4df4a:	8b 84 24 bc 00 00 00 	mov    0xbc(%esp),%eax
6cd4df51:	89 30                	mov    %esi,(%eax)
6cd4df53:	8b 4c 24 20          	mov    0x20(%esp),%ecx
6cd4df57:	8b 94 24 ac 00 00 00 	mov    0xac(%esp),%edx
6cd4df5e:	09 0a                	or     %ecx,(%edx)
6cd4df60:	8b 44 24 14          	mov    0x14(%esp),%eax
6cd4df64:	81 c4 8c 00 00 00    	add    $0x8c,%esp
6cd4df6a:	5b                   	pop    %ebx
6cd4df6b:	5e                   	pop    %esi
6cd4df6c:	5f                   	pop    %edi
6cd4df6d:	5d                   	pop    %ebp
6cd4df6e:	c3                   	ret
6cd4df6f:	90                   	nop
6cd4df70:	83 bc 24 b0 00 00 00 	cmpl   $0x1,0xb0(%esp)
6cd4df77:	01 
6cd4df78:	0f 8e e5 04 00 00    	jle    6cd4e463 <___gdtoa+0xf77>
6cd4df7e:	8b 44 24 38          	mov    0x38(%esp),%eax
6cd4df82:	48                   	dec    %eax
6cd4df83:	39 44 24 48          	cmp    %eax,0x48(%esp)
6cd4df87:	0f 8c 17 03 00 00    	jl     6cd4e2a4 <___gdtoa+0xdb8>
6cd4df8d:	8b 74 24 48          	mov    0x48(%esp),%esi
6cd4df91:	29 c6                	sub    %eax,%esi
6cd4df93:	8b 44 24 38          	mov    0x38(%esp),%eax
6cd4df97:	89 44 24 7c          	mov    %eax,0x7c(%esp)
6cd4df9b:	85 c0                	test   %eax,%eax
6cd4df9d:	0f 88 71 06 00 00    	js     6cd4e614 <___gdtoa+0x1128>
6cd4dfa3:	8b 44 24 38          	mov    0x38(%esp),%eax
6cd4dfa7:	8b 7c 24 44          	mov    0x44(%esp),%edi
6cd4dfab:	01 44 24 44          	add    %eax,0x44(%esp)
6cd4dfaf:	01 44 24 30          	add    %eax,0x30(%esp)
6cd4dfb3:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
6cd4dfba:	e8 f9 14 00 00       	call   6cd4f4b8 <___i2b_D2A>
6cd4dfbf:	89 44 24 3c          	mov    %eax,0x3c(%esp)
6cd4dfc3:	e9 20 fc ff ff       	jmp    6cd4dbe8 <___gdtoa+0x6fc>
6cd4dfc8:	b8 03 00 00 00       	mov    $0x3,%eax
6cd4dfcd:	2b 44 24 40          	sub    0x40(%esp),%eax
6cd4dfd1:	89 44 24 40          	mov    %eax,0x40(%esp)
6cd4dfd5:	e9 ec f8 ff ff       	jmp    6cd4d8c6 <___gdtoa+0x3da>
6cd4dfda:	66 90                	xchg   %ax,%ax
6cd4dfdc:	c7 44 24 5c 00 00 00 	movl   $0x0,0x5c(%esp)
6cd4dfe3:	00 
6cd4dfe4:	e9 fb f7 ff ff       	jmp    6cd4d7e4 <___gdtoa+0x2f8>
6cd4dfe9:	8d 76 00             	lea    0x0(%esi),%esi
6cd4dfec:	ff 4c 24 34          	decl   0x34(%esp)
6cd4dff0:	e9 6d f7 ff ff       	jmp    6cd4d762 <___gdtoa+0x276>
6cd4dff5:	83 fd 01             	cmp    $0x1,%ebp
6cd4dff8:	0f 85 9e fc ff ff    	jne    6cd4dc9c <___gdtoa+0x7b0>
6cd4dffe:	8b 94 24 a0 00 00 00 	mov    0xa0(%esp),%edx
6cd4e005:	8b 42 04             	mov    0x4(%edx),%eax
6cd4e008:	40                   	inc    %eax
6cd4e009:	39 84 24 a4 00 00 00 	cmp    %eax,0xa4(%esp)
6cd4e010:	0f 8e 86 fc ff ff    	jle    6cd4dc9c <___gdtoa+0x7b0>
6cd4e016:	ff 44 24 44          	incl   0x44(%esp)
6cd4e01a:	ff 44 24 30          	incl   0x30(%esp)
6cd4e01e:	e9 7b fc ff ff       	jmp    6cd4dc9e <___gdtoa+0x7b2>
6cd4e023:	c7 44 24 58 00 00 00 	movl   $0x0,0x58(%esp)
6cd4e02a:	00 
6cd4e02b:	8b 54 24 34          	mov    0x34(%esp),%edx
6cd4e02f:	03 94 24 b4 00 00 00 	add    0xb4(%esp),%edx
6cd4e036:	89 54 24 64          	mov    %edx,0x64(%esp)
6cd4e03a:	42                   	inc    %edx
6cd4e03b:	89 54 24 38          	mov    %edx,0x38(%esp)
6cd4e03f:	89 54 24 7c          	mov    %edx,0x7c(%esp)
6cd4e043:	85 d2                	test   %edx,%edx
6cd4e045:	0f 8e fe 03 00 00    	jle    6cd4e449 <___gdtoa+0xf5d>
6cd4e04b:	89 54 24 50          	mov    %edx,0x50(%esp)
6cd4e04f:	89 d0                	mov    %edx,%eax
6cd4e051:	e9 41 f8 ff ff       	jmp    6cd4d897 <___gdtoa+0x3ab>
6cd4e056:	c7 44 24 40 02 00 00 	movl   $0x2,0x40(%esp)
6cd4e05d:	00 
6cd4e05e:	e9 5a f8 ff ff       	jmp    6cd4d8bd <___gdtoa+0x3d1>
6cd4e063:	90                   	nop
6cd4e064:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4e06b:	00 
6cd4e06c:	c7 44 24 04 0a 00 00 	movl   $0xa,0x4(%esp)
6cd4e073:	00 
6cd4e074:	89 3c 24             	mov    %edi,(%esp)
6cd4e077:	e8 48 13 00 00       	call   6cd4f3c4 <___multadd_D2A>
6cd4e07c:	89 c7                	mov    %eax,%edi
6cd4e07e:	89 c5                	mov    %eax,%ebp
6cd4e080:	e9 9a fd ff ff       	jmp    6cd4de1f <___gdtoa+0x933>
6cd4e085:	8d 76 00             	lea    0x0(%esi),%esi
6cd4e088:	b8 1f 00 00 00       	mov    $0x1f,%eax
6cd4e08d:	e9 27 fc ff ff       	jmp    6cd4dcb9 <___gdtoa+0x7cd>
6cd4e092:	66 90                	xchg   %ax,%ax
6cd4e094:	89 f0                	mov    %esi,%eax
6cd4e096:	e9 4d fc ff ff       	jmp    6cd4dce8 <___gdtoa+0x7fc>
6cd4e09b:	90                   	nop
6cd4e09c:	f7 d8                	neg    %eax
6cd4e09e:	89 44 24 44          	mov    %eax,0x44(%esp)
6cd4e0a2:	c7 44 24 30 00 00 00 	movl   $0x0,0x30(%esp)
6cd4e0a9:	00 
6cd4e0aa:	e9 4c f7 ff ff       	jmp    6cd4d7fb <___gdtoa+0x30f>
6cd4e0af:	90                   	nop
6cd4e0b0:	8b 4c 24 34          	mov    0x34(%esp),%ecx
6cd4e0b4:	29 4c 24 44          	sub    %ecx,0x44(%esp)
6cd4e0b8:	f7 d9                	neg    %ecx
6cd4e0ba:	89 4c 24 48          	mov    %ecx,0x48(%esp)
6cd4e0be:	c7 44 24 4c 00 00 00 	movl   $0x0,0x4c(%esp)
6cd4e0c5:	00 
6cd4e0c6:	e9 50 f7 ff ff       	jmp    6cd4d81b <___gdtoa+0x32f>
6cd4e0cb:	90                   	nop
6cd4e0cc:	c7 44 24 7c 01 00 00 	movl   $0x1,0x7c(%esp)
6cd4e0d3:	00 
6cd4e0d4:	8b 74 24 14          	mov    0x14(%esp),%esi
6cd4e0d8:	8b 7c 24 38          	mov    0x38(%esp),%edi
6cd4e0dc:	8b 6c 24 28          	mov    0x28(%esp),%ebp
6cd4e0e0:	eb 20                	jmp    6cd4e102 <___gdtoa+0xc16>
6cd4e0e2:	66 90                	xchg   %ax,%ax
6cd4e0e4:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4e0eb:	00 
6cd4e0ec:	c7 44 24 04 0a 00 00 	movl   $0xa,0x4(%esp)
6cd4e0f3:	00 
6cd4e0f4:	89 1c 24             	mov    %ebx,(%esp)
6cd4e0f7:	e8 c8 12 00 00       	call   6cd4f3c4 <___multadd_D2A>
6cd4e0fc:	89 c3                	mov    %eax,%ebx
6cd4e0fe:	ff 44 24 7c          	incl   0x7c(%esp)
6cd4e102:	89 6c 24 04          	mov    %ebp,0x4(%esp)
6cd4e106:	89 1c 24             	mov    %ebx,(%esp)
6cd4e109:	e8 5e 0e 00 00       	call   6cd4ef6c <___quorem_D2A>
6cd4e10e:	83 c0 30             	add    $0x30,%eax
6cd4e111:	88 06                	mov    %al,(%esi)
6cd4e113:	46                   	inc    %esi
6cd4e114:	3b 7c 24 7c          	cmp    0x7c(%esp),%edi
6cd4e118:	7f ca                	jg     6cd4e0e4 <___gdtoa+0xbf8>
6cd4e11a:	89 44 24 1c          	mov    %eax,0x1c(%esp)
6cd4e11e:	31 ff                	xor    %edi,%edi
6cd4e120:	8b 6c 24 40          	mov    0x40(%esp),%ebp
6cd4e124:	85 ed                	test   %ebp,%ebp
6cd4e126:	0f 84 3d 02 00 00    	je     6cd4e369 <___gdtoa+0xe7d>
6cd4e12c:	83 7c 24 40 02       	cmpl   $0x2,0x40(%esp)
6cd4e131:	0f 84 6a 02 00 00    	je     6cd4e3a1 <___gdtoa+0xeb5>
6cd4e137:	83 7b 10 01          	cmpl   $0x1,0x10(%ebx)
6cd4e13b:	0f 8e 37 05 00 00    	jle    6cd4e678 <___gdtoa+0x118c>
6cd4e141:	8b 4c 24 14          	mov    0x14(%esp),%ecx
6cd4e145:	eb 03                	jmp    6cd4e14a <___gdtoa+0xc5e>
6cd4e147:	90                   	nop
6cd4e148:	89 c6                	mov    %eax,%esi
6cd4e14a:	8d 46 ff             	lea    -0x1(%esi),%eax
6cd4e14d:	8a 56 ff             	mov    -0x1(%esi),%dl
6cd4e150:	80 fa 39             	cmp    $0x39,%dl
6cd4e153:	0f 85 0b 04 00 00    	jne    6cd4e564 <___gdtoa+0x1078>
6cd4e159:	39 c8                	cmp    %ecx,%eax
6cd4e15b:	75 eb                	jne    6cd4e148 <___gdtoa+0xc5c>
6cd4e15d:	ff 44 24 34          	incl   0x34(%esp)
6cd4e161:	8b 4c 24 14          	mov    0x14(%esp),%ecx
6cd4e165:	c6 01 31             	movb   $0x31,(%ecx)
6cd4e168:	c7 44 24 20 20 00 00 	movl   $0x20,0x20(%esp)
6cd4e16f:	00 
6cd4e170:	e9 7f fd ff ff       	jmp    6cd4def4 <___gdtoa+0xa08>
6cd4e175:	8d 76 00             	lea    0x0(%esi),%esi
6cd4e178:	f7 d8                	neg    %eax
6cd4e17a:	e9 8c f5 ff ff       	jmp    6cd4d70b <___gdtoa+0x21f>
6cd4e17f:	83 bc 24 b0 00 00 00 	cmpl   $0x4,0xb0(%esp)
6cd4e186:	04 
6cd4e187:	0f 84 cf 01 00 00    	je     6cd4e35c <___gdtoa+0xe70>
6cd4e18d:	83 bc 24 b0 00 00 00 	cmpl   $0x5,0xb0(%esp)
6cd4e194:	05 
6cd4e195:	0f 85 dc f9 ff ff    	jne    6cd4db77 <___gdtoa+0x68b>
6cd4e19b:	c7 44 24 58 01 00 00 	movl   $0x1,0x58(%esp)
6cd4e1a2:	00 
6cd4e1a3:	e9 83 fe ff ff       	jmp    6cd4e02b <___gdtoa+0xb3f>
6cd4e1a8:	8b 54 24 28          	mov    0x28(%esp),%edx
6cd4e1ac:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4e1b0:	89 1c 24             	mov    %ebx,(%esp)
6cd4e1b3:	e8 a8 16 00 00       	call   6cd4f860 <___cmp_D2A>
6cd4e1b8:	85 c0                	test   %eax,%eax
6cd4e1ba:	0f 89 50 fb ff ff    	jns    6cd4dd10 <___gdtoa+0x824>
6cd4e1c0:	ff 4c 24 34          	decl   0x34(%esp)
6cd4e1c4:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4e1cb:	00 
6cd4e1cc:	c7 44 24 04 0a 00 00 	movl   $0xa,0x4(%esp)
6cd4e1d3:	00 
6cd4e1d4:	89 1c 24             	mov    %ebx,(%esp)
6cd4e1d7:	e8 e8 11 00 00       	call   6cd4f3c4 <___multadd_D2A>
6cd4e1dc:	89 c3                	mov    %eax,%ebx
6cd4e1de:	8b 44 24 58          	mov    0x58(%esp),%eax
6cd4e1e2:	85 c0                	test   %eax,%eax
6cd4e1e4:	0f 85 2d 06 00 00    	jne    6cd4e817 <___gdtoa+0x132b>
6cd4e1ea:	8b 54 24 64          	mov    0x64(%esp),%edx
6cd4e1ee:	89 54 24 38          	mov    %edx,0x38(%esp)
6cd4e1f2:	e9 19 fb ff ff       	jmp    6cd4dd10 <___gdtoa+0x824>
6cd4e1f7:	90                   	nop
6cd4e1f8:	83 bc 24 b0 00 00 00 	cmpl   $0x2,0xb0(%esp)
6cd4e1ff:	02 
6cd4e200:	0f 8e 16 fb ff ff    	jle    6cd4dd1c <___gdtoa+0x830>
6cd4e206:	8b 54 24 38          	mov    0x38(%esp),%edx
6cd4e20a:	85 d2                	test   %edx,%edx
6cd4e20c:	0f 85 f4 01 00 00    	jne    6cd4e406 <___gdtoa+0xf1a>
6cd4e212:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4e219:	00 
6cd4e21a:	c7 44 24 04 05 00 00 	movl   $0x5,0x4(%esp)
6cd4e221:	00 
6cd4e222:	8b 4c 24 28          	mov    0x28(%esp),%ecx
6cd4e226:	89 0c 24             	mov    %ecx,(%esp)
6cd4e229:	e8 96 11 00 00       	call   6cd4f3c4 <___multadd_D2A>
6cd4e22e:	89 44 24 28          	mov    %eax,0x28(%esp)
6cd4e232:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4e236:	89 1c 24             	mov    %ebx,(%esp)
6cd4e239:	e8 22 16 00 00       	call   6cd4f860 <___cmp_D2A>
6cd4e23e:	85 c0                	test   %eax,%eax
6cd4e240:	0f 8e c0 01 00 00    	jle    6cd4e406 <___gdtoa+0xf1a>
6cd4e246:	8b 44 24 14          	mov    0x14(%esp),%eax
6cd4e24a:	c6 00 31             	movb   $0x31,(%eax)
6cd4e24d:	89 c6                	mov    %eax,%esi
6cd4e24f:	46                   	inc    %esi
6cd4e250:	ff 44 24 34          	incl   0x34(%esp)
6cd4e254:	31 ff                	xor    %edi,%edi
6cd4e256:	c7 44 24 20 20 00 00 	movl   $0x20,0x20(%esp)
6cd4e25d:	00 
6cd4e25e:	e9 91 fc ff ff       	jmp    6cd4def4 <___gdtoa+0xa08>
6cd4e263:	dd d8                	fstp   %st(0)
6cd4e265:	8b 7c 24 40          	mov    0x40(%esp),%edi
6cd4e269:	85 ff                	test   %edi,%edi
6cd4e26b:	0f 84 38 02 00 00    	je     6cd4e4a9 <___gdtoa+0xfbd>
6cd4e271:	dd d8                	fstp   %st(0)
6cd4e273:	dd d8                	fstp   %st(0)
6cd4e275:	83 7c 24 40 01       	cmpl   $0x1,0x40(%esp)
6cd4e27a:	0f 84 59 02 00 00    	je     6cd4e4d9 <___gdtoa+0xfed>
6cd4e280:	c7 44 24 20 10 00 00 	movl   $0x10,0x20(%esp)
6cd4e287:	00 
6cd4e288:	e9 99 fc ff ff       	jmp    6cd4df26 <___gdtoa+0xa3a>
6cd4e28d:	8b 4c 24 48          	mov    0x48(%esp),%ecx
6cd4e291:	89 4c 24 04          	mov    %ecx,0x4(%esp)
6cd4e295:	89 1c 24             	mov    %ebx,(%esp)
6cd4e298:	e8 bb 13 00 00       	call   6cd4f658 <___pow5mult_D2A>
6cd4e29d:	89 c3                	mov    %eax,%ebx
6cd4e29f:	e9 be f9 ff ff       	jmp    6cd4dc62 <___gdtoa+0x776>
6cd4e2a4:	2b 44 24 48          	sub    0x48(%esp),%eax
6cd4e2a8:	01 44 24 4c          	add    %eax,0x4c(%esp)
6cd4e2ac:	01 44 24 48          	add    %eax,0x48(%esp)
6cd4e2b0:	31 f6                	xor    %esi,%esi
6cd4e2b2:	e9 dc fc ff ff       	jmp    6cd4df93 <___gdtoa+0xaa7>
6cd4e2b7:	8b 74 24 18          	mov    0x18(%esp),%esi
6cd4e2bb:	8b 54 24 40          	mov    0x40(%esp),%edx
6cd4e2bf:	85 d2                	test   %edx,%edx
6cd4e2c1:	0f 84 df 02 00 00    	je     6cd4e5a6 <___gdtoa+0x10ba>
6cd4e2c7:	83 7b 10 01          	cmpl   $0x1,0x10(%ebx)
6cd4e2cb:	0f 8e cb 02 00 00    	jle    6cd4e59c <___gdtoa+0x10b0>
6cd4e2d1:	83 7c 24 40 02       	cmpl   $0x2,0x40(%esp)
6cd4e2d6:	0f 84 20 03 00 00    	je     6cd4e5fc <___gdtoa+0x1110>
6cd4e2dc:	89 7c 24 20          	mov    %edi,0x20(%esp)
6cd4e2e0:	eb 35                	jmp    6cd4e317 <___gdtoa+0xe2b>
6cd4e2e2:	66 90                	xchg   %ax,%ax
6cd4e2e4:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4e2eb:	00 
6cd4e2ec:	c7 44 24 04 0a 00 00 	movl   $0xa,0x4(%esp)
6cd4e2f3:	00 
6cd4e2f4:	89 1c 24             	mov    %ebx,(%esp)
6cd4e2f7:	e8 c8 10 00 00       	call   6cd4f3c4 <___multadd_D2A>
6cd4e2fc:	89 c3                	mov    %eax,%ebx
6cd4e2fe:	8b 54 24 28          	mov    0x28(%esp),%edx
6cd4e302:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4e306:	89 04 24             	mov    %eax,(%esp)
6cd4e309:	e8 5e 0c 00 00       	call   6cd4ef6c <___quorem_D2A>
6cd4e30e:	83 c0 30             	add    $0x30,%eax
6cd4e311:	89 44 24 1c          	mov    %eax,0x1c(%esp)
6cd4e315:	89 fd                	mov    %edi,%ebp
6cd4e317:	89 6c 24 04          	mov    %ebp,0x4(%esp)
6cd4e31b:	8b 4c 24 28          	mov    0x28(%esp),%ecx
6cd4e31f:	89 0c 24             	mov    %ecx,(%esp)
6cd4e322:	e8 39 15 00 00       	call   6cd4f860 <___cmp_D2A>
6cd4e327:	85 c0                	test   %eax,%eax
6cd4e329:	0f 8e 7f 03 00 00    	jle    6cd4e6ae <___gdtoa+0x11c2>
6cd4e32f:	8a 44 24 1c          	mov    0x1c(%esp),%al
6cd4e333:	88 06                	mov    %al,(%esi)
6cd4e335:	46                   	inc    %esi
6cd4e336:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4e33d:	00 
6cd4e33e:	c7 44 24 04 0a 00 00 	movl   $0xa,0x4(%esp)
6cd4e345:	00 
6cd4e346:	89 2c 24             	mov    %ebp,(%esp)
6cd4e349:	e8 76 10 00 00       	call   6cd4f3c4 <___multadd_D2A>
6cd4e34e:	89 c7                	mov    %eax,%edi
6cd4e350:	39 6c 24 20          	cmp    %ebp,0x20(%esp)
6cd4e354:	75 8e                	jne    6cd4e2e4 <___gdtoa+0xdf8>
6cd4e356:	89 44 24 20          	mov    %eax,0x20(%esp)
6cd4e35a:	eb 88                	jmp    6cd4e2e4 <___gdtoa+0xdf8>
6cd4e35c:	c7 44 24 58 01 00 00 	movl   $0x1,0x58(%esp)
6cd4e363:	00 
6cd4e364:	e9 08 f5 ff ff       	jmp    6cd4d871 <___gdtoa+0x385>
6cd4e369:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd4e370:	00 
6cd4e371:	89 1c 24             	mov    %ebx,(%esp)
6cd4e374:	e8 f7 13 00 00       	call   6cd4f770 <___lshift_D2A>
6cd4e379:	89 c3                	mov    %eax,%ebx
6cd4e37b:	8b 54 24 28          	mov    0x28(%esp),%edx
6cd4e37f:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4e383:	89 04 24             	mov    %eax,(%esp)
6cd4e386:	e8 d5 14 00 00       	call   6cd4f860 <___cmp_D2A>
6cd4e38b:	83 f8 00             	cmp    $0x0,%eax
6cd4e38e:	0f 8f ad fd ff ff    	jg     6cd4e141 <___gdtoa+0xc55>
6cd4e394:	75 0b                	jne    6cd4e3a1 <___gdtoa+0xeb5>
6cd4e396:	f6 44 24 1c 01       	testb  $0x1,0x1c(%esp)
6cd4e39b:	0f 85 a0 fd ff ff    	jne    6cd4e141 <___gdtoa+0xc55>
6cd4e3a1:	83 7b 10 01          	cmpl   $0x1,0x10(%ebx)
6cd4e3a5:	0f 8e 99 04 00 00    	jle    6cd4e844 <___gdtoa+0x1358>
6cd4e3ab:	c7 44 24 20 10 00 00 	movl   $0x10,0x20(%esp)
6cd4e3b2:	00 
6cd4e3b3:	eb 05                	jmp    6cd4e3ba <___gdtoa+0xece>
6cd4e3b5:	8d 76 00             	lea    0x0(%esi),%esi
6cd4e3b8:	89 c6                	mov    %eax,%esi
6cd4e3ba:	8d 46 ff             	lea    -0x1(%esi),%eax
6cd4e3bd:	80 7e ff 30          	cmpb   $0x30,-0x1(%esi)
6cd4e3c1:	74 f5                	je     6cd4e3b8 <___gdtoa+0xecc>
6cd4e3c3:	e9 2c fb ff ff       	jmp    6cd4def4 <___gdtoa+0xa08>
6cd4e3c8:	83 7c 24 38 00       	cmpl   $0x0,0x38(%esp)
6cd4e3cd:	0f 8f ba f6 ff ff    	jg     6cd4da8d <___gdtoa+0x5a1>
6cd4e3d3:	75 1b                	jne    6cd4e3f0 <___gdtoa+0xf04>
6cd4e3d5:	d8 0d 98 49 d5 6c    	fmuls  0x6cd54998
6cd4e3db:	dd 44 24 28          	fldl   0x28(%esp)
6cd4e3df:	d9 c9                	fxch   %st(1)
6cd4e3e1:	da e9                	fucompp
6cd4e3e3:	df e0                	fnstsw %ax
6cd4e3e5:	f6 c4 05             	test   $0x5,%ah
6cd4e3e8:	0f 85 ef 02 00 00    	jne    6cd4e6dd <___gdtoa+0x11f1>
6cd4e3ee:	eb 06                	jmp    6cd4e3f6 <___gdtoa+0xf0a>
6cd4e3f0:	dd d8                	fstp   %st(0)
6cd4e3f2:	eb 02                	jmp    6cd4e3f6 <___gdtoa+0xf0a>
6cd4e3f4:	dd d8                	fstp   %st(0)
6cd4e3f6:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
6cd4e3fd:	00 
6cd4e3fe:	c7 44 24 3c 00 00 00 	movl   $0x0,0x3c(%esp)
6cd4e405:	00 
6cd4e406:	8b b4 24 b4 00 00 00 	mov    0xb4(%esp),%esi
6cd4e40d:	f7 d6                	not    %esi
6cd4e40f:	89 74 24 34          	mov    %esi,0x34(%esp)
6cd4e413:	8b 74 24 14          	mov    0x14(%esp),%esi
6cd4e417:	31 ff                	xor    %edi,%edi
6cd4e419:	c7 44 24 20 10 00 00 	movl   $0x10,0x20(%esp)
6cd4e420:	00 
6cd4e421:	e9 ce fa ff ff       	jmp    6cd4def4 <___gdtoa+0xa08>
6cd4e426:	c7 84 24 b4 00 00 00 	movl   $0x1,0xb4(%esp)
6cd4e42d:	01 00 00 00 
6cd4e431:	e9 4a f4 ff ff       	jmp    6cd4d880 <___gdtoa+0x394>
6cd4e436:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4e43a:	89 1c 24             	mov    %ebx,(%esp)
6cd4e43d:	e8 16 12 00 00       	call   6cd4f658 <___pow5mult_D2A>
6cd4e442:	89 c3                	mov    %eax,%ebx
6cd4e444:	e9 19 f8 ff ff       	jmp    6cd4dc62 <___gdtoa+0x776>
6cd4e449:	c7 44 24 7c 01 00 00 	movl   $0x1,0x7c(%esp)
6cd4e450:	00 
6cd4e451:	8b 4c 24 38          	mov    0x38(%esp),%ecx
6cd4e455:	89 4c 24 50          	mov    %ecx,0x50(%esp)
6cd4e459:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4e45e:	e9 34 f4 ff ff       	jmp    6cd4d897 <___gdtoa+0x3ab>
6cd4e463:	29 ef                	sub    %ebp,%edi
6cd4e465:	8b 8c 24 a0 00 00 00 	mov    0xa0(%esp),%ecx
6cd4e46c:	8b 51 04             	mov    0x4(%ecx),%edx
6cd4e46f:	8d 47 01             	lea    0x1(%edi),%eax
6cd4e472:	89 44 24 7c          	mov    %eax,0x7c(%esp)
6cd4e476:	8b 4c 24 3c          	mov    0x3c(%esp),%ecx
6cd4e47a:	29 f9                	sub    %edi,%ecx
6cd4e47c:	39 d1                	cmp    %edx,%ecx
6cd4e47e:	0f 8d 0c 02 00 00    	jge    6cd4e690 <___gdtoa+0x11a4>
6cd4e484:	8b 44 24 3c          	mov    0x3c(%esp),%eax
6cd4e488:	29 d0                	sub    %edx,%eax
6cd4e48a:	40                   	inc    %eax
6cd4e48b:	89 44 24 7c          	mov    %eax,0x7c(%esp)
6cd4e48f:	8b 74 24 48          	mov    0x48(%esp),%esi
6cd4e493:	8b 7c 24 44          	mov    0x44(%esp),%edi
6cd4e497:	e9 0f fb ff ff       	jmp    6cd4dfab <___gdtoa+0xabf>
6cd4e49c:	8b 74 24 18          	mov    0x18(%esp),%esi
6cd4e4a0:	89 6c 24 3c          	mov    %ebp,0x3c(%esp)
6cd4e4a4:	e9 77 fc ff ff       	jmp    6cd4e120 <___gdtoa+0xc34>
6cd4e4a9:	d8 c0                	fadd   %st(0),%st
6cd4e4ab:	dd e1                	fucom  %st(1)
6cd4e4ad:	df e0                	fnstsw %ax
6cd4e4af:	f6 c4 45             	test   $0x45,%ah
6cd4e4b2:	74 21                	je     6cd4e4d5 <___gdtoa+0xfe9>
6cd4e4b4:	d9 c9                	fxch   %st(1)
6cd4e4b6:	da e9                	fucompp
6cd4e4b8:	df e0                	fnstsw %ax
6cd4e4ba:	80 e4 45             	and    $0x45,%ah
6cd4e4bd:	80 f4 40             	xor    $0x40,%ah
6cd4e4c0:	0f 85 3f 02 00 00    	jne    6cd4e705 <___gdtoa+0x1219>
6cd4e4c6:	c7 44 24 20 10 00 00 	movl   $0x10,0x20(%esp)
6cd4e4cd:	00 
6cd4e4ce:	80 e2 01             	and    $0x1,%dl
6cd4e4d1:	74 43                	je     6cd4e516 <___gdtoa+0x102a>
6cd4e4d3:	eb 04                	jmp    6cd4e4d9 <___gdtoa+0xfed>
6cd4e4d5:	dd d8                	fstp   %st(0)
6cd4e4d7:	dd d8                	fstp   %st(0)
6cd4e4d9:	8b 4c 24 14          	mov    0x14(%esp),%ecx
6cd4e4dd:	eb 03                	jmp    6cd4e4e2 <___gdtoa+0xff6>
6cd4e4df:	90                   	nop
6cd4e4e0:	89 c6                	mov    %eax,%esi
6cd4e4e2:	8d 46 ff             	lea    -0x1(%esi),%eax
6cd4e4e5:	8a 56 ff             	mov    -0x1(%esi),%dl
6cd4e4e8:	80 fa 39             	cmp    $0x39,%dl
6cd4e4eb:	0f 85 0e 02 00 00    	jne    6cd4e6ff <___gdtoa+0x1213>
6cd4e4f1:	39 c8                	cmp    %ecx,%eax
6cd4e4f3:	75 eb                	jne    6cd4e4e0 <___gdtoa+0xff4>
6cd4e4f5:	ff 44 24 34          	incl   0x34(%esp)
6cd4e4f9:	8b 54 24 14          	mov    0x14(%esp),%edx
6cd4e4fd:	c6 02 30             	movb   $0x30,(%edx)
6cd4e500:	b2 31                	mov    $0x31,%dl
6cd4e502:	88 10                	mov    %dl,(%eax)
6cd4e504:	c7 44 24 20 20 00 00 	movl   $0x20,0x20(%esp)
6cd4e50b:	00 
6cd4e50c:	e9 15 fa ff ff       	jmp    6cd4df26 <___gdtoa+0xa3a>
6cd4e511:	8d 76 00             	lea    0x0(%esi),%esi
6cd4e514:	89 c6                	mov    %eax,%esi
6cd4e516:	8d 46 ff             	lea    -0x1(%esi),%eax
6cd4e519:	80 7e ff 30          	cmpb   $0x30,-0x1(%esi)
6cd4e51d:	74 f5                	je     6cd4e514 <___gdtoa+0x1028>
6cd4e51f:	e9 02 fa ff ff       	jmp    6cd4df26 <___gdtoa+0xa3a>
6cd4e524:	8b 4c 24 3c          	mov    0x3c(%esp),%ecx
6cd4e528:	8b 41 04             	mov    0x4(%ecx),%eax
6cd4e52b:	89 04 24             	mov    %eax,(%esp)
6cd4e52e:	e8 95 0d 00 00       	call   6cd4f2c8 <___Balloc_D2A>
6cd4e533:	89 c2                	mov    %eax,%edx
6cd4e535:	8d 68 0c             	lea    0xc(%eax),%ebp
6cd4e538:	8b 74 24 3c          	mov    0x3c(%esp),%esi
6cd4e53c:	8b 46 10             	mov    0x10(%esi),%eax
6cd4e53f:	8d 0c 85 08 00 00 00 	lea    0x8(,%eax,4),%ecx
6cd4e546:	83 c6 0c             	add    $0xc,%esi
6cd4e549:	89 ef                	mov    %ebp,%edi
6cd4e54b:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd4e54d:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd4e554:	00 
6cd4e555:	89 14 24             	mov    %edx,(%esp)
6cd4e558:	e8 13 12 00 00       	call   6cd4f770 <___lshift_D2A>
6cd4e55d:	89 c5                	mov    %eax,%ebp
6cd4e55f:	e9 ea f7 ff ff       	jmp    6cd4dd4e <___gdtoa+0x862>
6cd4e564:	42                   	inc    %edx
6cd4e565:	88 10                	mov    %dl,(%eax)
6cd4e567:	c7 44 24 20 20 00 00 	movl   $0x20,0x20(%esp)
6cd4e56e:	00 
6cd4e56f:	e9 80 f9 ff ff       	jmp    6cd4def4 <___gdtoa+0xa08>
6cd4e574:	8b 74 24 18          	mov    0x18(%esp),%esi
6cd4e578:	83 7c 24 1c 39       	cmpl   $0x39,0x1c(%esp)
6cd4e57d:	0f 84 1a 01 00 00    	je     6cd4e69d <___gdtoa+0x11b1>
6cd4e583:	8a 44 24 1c          	mov    0x1c(%esp),%al
6cd4e587:	40                   	inc    %eax
6cd4e588:	88 06                	mov    %al,(%esi)
6cd4e58a:	46                   	inc    %esi
6cd4e58b:	89 6c 24 3c          	mov    %ebp,0x3c(%esp)
6cd4e58f:	c7 44 24 20 20 00 00 	movl   $0x20,0x20(%esp)
6cd4e596:	00 
6cd4e597:	e9 58 f9 ff ff       	jmp    6cd4def4 <___gdtoa+0xa08>
6cd4e59c:	83 7b 14 00          	cmpl   $0x0,0x14(%ebx)
6cd4e5a0:	0f 85 2b fd ff ff    	jne    6cd4e2d1 <___gdtoa+0xde5>
6cd4e5a6:	85 c0                	test   %eax,%eax
6cd4e5a8:	0f 8e 1c 01 00 00    	jle    6cd4e6ca <___gdtoa+0x11de>
6cd4e5ae:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd4e5b5:	00 
6cd4e5b6:	89 1c 24             	mov    %ebx,(%esp)
6cd4e5b9:	e8 b2 11 00 00       	call   6cd4f770 <___lshift_D2A>
6cd4e5be:	89 c3                	mov    %eax,%ebx
6cd4e5c0:	8b 44 24 28          	mov    0x28(%esp),%eax
6cd4e5c4:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4e5c8:	89 1c 24             	mov    %ebx,(%esp)
6cd4e5cb:	e8 90 12 00 00       	call   6cd4f860 <___cmp_D2A>
6cd4e5d0:	83 f8 00             	cmp    $0x0,%eax
6cd4e5d3:	0f 8e 20 02 00 00    	jle    6cd4e7f9 <___gdtoa+0x130d>
6cd4e5d9:	83 7c 24 1c 39       	cmpl   $0x39,0x1c(%esp)
6cd4e5de:	0f 84 b9 00 00 00    	je     6cd4e69d <___gdtoa+0x11b1>
6cd4e5e4:	ff 44 24 1c          	incl   0x1c(%esp)
6cd4e5e8:	c7 44 24 20 20 00 00 	movl   $0x20,0x20(%esp)
6cd4e5ef:	00 
6cd4e5f0:	83 7b 10 01          	cmpl   $0x1,0x10(%ebx)
6cd4e5f4:	7f 06                	jg     6cd4e5fc <___gdtoa+0x1110>
6cd4e5f6:	83 7b 14 00          	cmpl   $0x0,0x14(%ebx)
6cd4e5fa:	74 08                	je     6cd4e604 <___gdtoa+0x1118>
6cd4e5fc:	c7 44 24 20 10 00 00 	movl   $0x10,0x20(%esp)
6cd4e603:	00 
6cd4e604:	8a 54 24 1c          	mov    0x1c(%esp),%dl
6cd4e608:	88 16                	mov    %dl,(%esi)
6cd4e60a:	46                   	inc    %esi
6cd4e60b:	89 6c 24 3c          	mov    %ebp,0x3c(%esp)
6cd4e60f:	e9 e0 f8 ff ff       	jmp    6cd4def4 <___gdtoa+0xa08>
6cd4e614:	8b 7c 24 44          	mov    0x44(%esp),%edi
6cd4e618:	29 c7                	sub    %eax,%edi
6cd4e61a:	c7 44 24 7c 00 00 00 	movl   $0x0,0x7c(%esp)
6cd4e621:	00 
6cd4e622:	31 c0                	xor    %eax,%eax
6cd4e624:	e9 82 f9 ff ff       	jmp    6cd4dfab <___gdtoa+0xabf>
6cd4e629:	d9 c0                	fld    %st(0)
6cd4e62b:	d8 c1                	fadd   %st(1),%st
6cd4e62d:	d8 05 94 49 d5 6c    	fadds  0x6cd54994
6cd4e633:	dd 5c 24 50          	fstpl  0x50(%esp)
6cd4e637:	81 6c 24 54 00 00 40 	subl   $0x3400000,0x54(%esp)
6cd4e63e:	03 
6cd4e63f:	8b 44 24 38          	mov    0x38(%esp),%eax
6cd4e643:	85 c0                	test   %eax,%eax
6cd4e645:	0f 85 a7 00 00 00    	jne    6cd4e6f2 <___gdtoa+0x1206>
6cd4e64b:	d9 c0                	fld    %st(0)
6cd4e64d:	d8 25 98 49 d5 6c    	fsubs  0x6cd54998
6cd4e653:	dd 44 24 50          	fldl   0x50(%esp)
6cd4e657:	d9 c9                	fxch   %st(1)
6cd4e659:	dd e1                	fucom  %st(1)
6cd4e65b:	df e0                	fnstsw %ax
6cd4e65d:	f6 c4 45             	test   $0x45,%ah
6cd4e660:	74 75                	je     6cd4e6d7 <___gdtoa+0x11eb>
6cd4e662:	d9 c9                	fxch   %st(1)
6cd4e664:	d9 e0                	fchs
6cd4e666:	da e9                	fucompp
6cd4e668:	df e0                	fnstsw %ax
6cd4e66a:	f6 c4 45             	test   $0x45,%ah
6cd4e66d:	0f 84 81 fd ff ff    	je     6cd4e3f4 <___gdtoa+0xf08>
6cd4e673:	e9 dd f3 ff ff       	jmp    6cd4da55 <___gdtoa+0x569>
6cd4e678:	8b 4b 14             	mov    0x14(%ebx),%ecx
6cd4e67b:	85 c9                	test   %ecx,%ecx
6cd4e67d:	0f 85 be fa ff ff    	jne    6cd4e141 <___gdtoa+0xc55>
6cd4e683:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
6cd4e68a:	00 
6cd4e68b:	e9 2a fd ff ff       	jmp    6cd4e3ba <___gdtoa+0xece>
6cd4e690:	8b 74 24 48          	mov    0x48(%esp),%esi
6cd4e694:	8b 7c 24 44          	mov    0x44(%esp),%edi
6cd4e698:	e9 0e f9 ff ff       	jmp    6cd4dfab <___gdtoa+0xabf>
6cd4e69d:	89 6c 24 3c          	mov    %ebp,0x3c(%esp)
6cd4e6a1:	c6 06 39             	movb   $0x39,(%esi)
6cd4e6a4:	46                   	inc    %esi
6cd4e6a5:	8b 4c 24 14          	mov    0x14(%esp),%ecx
6cd4e6a9:	e9 9c fa ff ff       	jmp    6cd4e14a <___gdtoa+0xc5e>
6cd4e6ae:	8b 7c 24 20          	mov    0x20(%esp),%edi
6cd4e6b2:	83 7c 24 1c 39       	cmpl   $0x39,0x1c(%esp)
6cd4e6b7:	74 e4                	je     6cd4e69d <___gdtoa+0x11b1>
6cd4e6b9:	ff 44 24 1c          	incl   0x1c(%esp)
6cd4e6bd:	c7 44 24 20 20 00 00 	movl   $0x20,0x20(%esp)
6cd4e6c4:	00 
6cd4e6c5:	e9 3a ff ff ff       	jmp    6cd4e604 <___gdtoa+0x1118>
6cd4e6ca:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
6cd4e6d1:	00 
6cd4e6d2:	e9 19 ff ff ff       	jmp    6cd4e5f0 <___gdtoa+0x1104>
6cd4e6d7:	dd d8                	fstp   %st(0)
6cd4e6d9:	dd d8                	fstp   %st(0)
6cd4e6db:	dd d8                	fstp   %st(0)
6cd4e6dd:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
6cd4e6e4:	00 
6cd4e6e5:	c7 44 24 3c 00 00 00 	movl   $0x0,0x3c(%esp)
6cd4e6ec:	00 
6cd4e6ed:	e9 54 fb ff ff       	jmp    6cd4e246 <___gdtoa+0xd5a>
6cd4e6f2:	d9 c0                	fld    %st(0)
6cd4e6f4:	31 c9                	xor    %ecx,%ecx
6cd4e6f6:	8b 54 24 38          	mov    0x38(%esp),%edx
6cd4e6fa:	e9 60 f2 ff ff       	jmp    6cd4d95f <___gdtoa+0x473>
6cd4e6ff:	42                   	inc    %edx
6cd4e700:	e9 fd fd ff ff       	jmp    6cd4e502 <___gdtoa+0x1016>
6cd4e705:	c7 44 24 20 10 00 00 	movl   $0x10,0x20(%esp)
6cd4e70c:	00 
6cd4e70d:	e9 04 fe ff ff       	jmp    6cd4e516 <___gdtoa+0x102a>
6cd4e712:	dd 44 24 50          	fldl   0x50(%esp)
6cd4e716:	dc 0c d5 18 4a d5 6c 	fmull  0x6cd54a18(,%edx,8)
6cd4e71d:	c7 44 24 7c 01 00 00 	movl   $0x1,0x7c(%esp)
6cd4e724:	00 
6cd4e725:	dd 44 24 28          	fldl   0x28(%esp)
6cd4e729:	8b 74 24 14          	mov    0x14(%esp),%esi
6cd4e72d:	d9 05 8c 49 d5 6c    	flds   0x6cd5498c
6cd4e733:	d9 cb                	fxch   %st(3)
6cd4e735:	d9 7c 24 6e          	fnstcw 0x6e(%esp)
6cd4e739:	66 8b 44 24 6e       	mov    0x6e(%esp),%ax
6cd4e73e:	b4 0c                	mov    $0xc,%ah
6cd4e740:	66 89 44 24 6c       	mov    %ax,0x6c(%esp)
6cd4e745:	eb 09                	jmp    6cd4e750 <___gdtoa+0x1264>
6cd4e747:	40                   	inc    %eax
6cd4e748:	89 44 24 7c          	mov    %eax,0x7c(%esp)
6cd4e74c:	d8 ca                	fmul   %st(2),%st
6cd4e74e:	d9 c0                	fld    %st(0)
6cd4e750:	d9 6c 24 6c          	fldcw  0x6c(%esp)
6cd4e754:	db 54 24 68          	fistl  0x68(%esp)
6cd4e758:	d9 6c 24 6e          	fldcw  0x6e(%esp)
6cd4e75c:	8b 44 24 68          	mov    0x68(%esp),%eax
6cd4e760:	85 c0                	test   %eax,%eax
6cd4e762:	74 0b                	je     6cd4e76f <___gdtoa+0x1283>
6cd4e764:	dd d9                	fstp   %st(1)
6cd4e766:	50                   	push   %eax
6cd4e767:	da 24 24             	fisubl (%esp)
6cd4e76a:	83 c4 04             	add    $0x4,%esp
6cd4e76d:	eb 02                	jmp    6cd4e771 <___gdtoa+0x1285>
6cd4e76f:	dd d8                	fstp   %st(0)
6cd4e771:	83 c0 30             	add    $0x30,%eax
6cd4e774:	88 06                	mov    %al,(%esi)
6cd4e776:	46                   	inc    %esi
6cd4e777:	8b 44 24 7c          	mov    0x7c(%esp),%eax
6cd4e77b:	39 d0                	cmp    %edx,%eax
6cd4e77d:	75 c8                	jne    6cd4e747 <___gdtoa+0x125b>
6cd4e77f:	dd da                	fstp   %st(2)
6cd4e781:	d9 c9                	fxch   %st(1)
6cd4e783:	d9 05 9c 49 d5 6c    	flds   0x6cd5499c
6cd4e789:	d9 c2                	fld    %st(2)
6cd4e78b:	d8 c1                	fadd   %st(1),%st
6cd4e78d:	d9 ca                	fxch   %st(2)
6cd4e78f:	dd e2                	fucom  %st(2)
6cd4e791:	df e0                	fnstsw %ax
6cd4e793:	dd da                	fstp   %st(2)
6cd4e795:	f6 c4 45             	test   $0x45,%ah
6cd4e798:	74 4a                	je     6cd4e7e4 <___gdtoa+0x12f8>
6cd4e79a:	de e2                	fsubp  %st,%st(2)
6cd4e79c:	d9 c9                	fxch   %st(1)
6cd4e79e:	dd e9                	fucomp %st(1)
6cd4e7a0:	df e0                	fnstsw %ax
6cd4e7a2:	f6 c4 45             	test   $0x45,%ah
6cd4e7a5:	0f 85 a8 f2 ff ff    	jne    6cd4da53 <___gdtoa+0x567>
6cd4e7ab:	dd d9                	fstp   %st(1)
6cd4e7ad:	d9 ee                	fldz
6cd4e7af:	d9 c9                	fxch   %st(1)
6cd4e7b1:	da e9                	fucompp
6cd4e7b3:	df e0                	fnstsw %ax
6cd4e7b5:	80 e4 45             	and    $0x45,%ah
6cd4e7b8:	80 f4 40             	xor    $0x40,%ah
6cd4e7bb:	0f 84 08 01 00 00    	je     6cd4e8c9 <___gdtoa+0x13dd>
6cd4e7c1:	89 4c 24 34          	mov    %ecx,0x34(%esp)
6cd4e7c5:	c7 44 24 20 10 00 00 	movl   $0x10,0x20(%esp)
6cd4e7cc:	00 
6cd4e7cd:	e9 44 fd ff ff       	jmp    6cd4e516 <___gdtoa+0x102a>
6cd4e7d2:	dd d8                	fstp   %st(0)
6cd4e7d4:	dd d8                	fstp   %st(0)
6cd4e7d6:	dd d8                	fstp   %st(0)
6cd4e7d8:	eb 12                	jmp    6cd4e7ec <___gdtoa+0x1300>
6cd4e7da:	dd d8                	fstp   %st(0)
6cd4e7dc:	dd d8                	fstp   %st(0)
6cd4e7de:	dd d8                	fstp   %st(0)
6cd4e7e0:	dd d8                	fstp   %st(0)
6cd4e7e2:	eb 08                	jmp    6cd4e7ec <___gdtoa+0x1300>
6cd4e7e4:	dd d8                	fstp   %st(0)
6cd4e7e6:	dd d8                	fstp   %st(0)
6cd4e7e8:	dd d8                	fstp   %st(0)
6cd4e7ea:	dd d8                	fstp   %st(0)
6cd4e7ec:	89 4c 24 34          	mov    %ecx,0x34(%esp)
6cd4e7f0:	8b 4c 24 14          	mov    0x14(%esp),%ecx
6cd4e7f4:	e9 e9 fc ff ff       	jmp    6cd4e4e2 <___gdtoa+0xff6>
6cd4e7f9:	c7 44 24 20 20 00 00 	movl   $0x20,0x20(%esp)
6cd4e800:	00 
6cd4e801:	0f 85 e9 fd ff ff    	jne    6cd4e5f0 <___gdtoa+0x1104>
6cd4e807:	f6 44 24 1c 01       	testb  $0x1,0x1c(%esp)
6cd4e80c:	0f 84 de fd ff ff    	je     6cd4e5f0 <___gdtoa+0x1104>
6cd4e812:	e9 c2 fd ff ff       	jmp    6cd4e5d9 <___gdtoa+0x10ed>
6cd4e817:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4e81e:	00 
6cd4e81f:	c7 44 24 04 0a 00 00 	movl   $0xa,0x4(%esp)
6cd4e826:	00 
6cd4e827:	8b 4c 24 3c          	mov    0x3c(%esp),%ecx
6cd4e82b:	89 0c 24             	mov    %ecx,(%esp)
6cd4e82e:	e8 91 0b 00 00       	call   6cd4f3c4 <___multadd_D2A>
6cd4e833:	89 44 24 3c          	mov    %eax,0x3c(%esp)
6cd4e837:	8b 44 24 64          	mov    0x64(%esp),%eax
6cd4e83b:	89 44 24 38          	mov    %eax,0x38(%esp)
6cd4e83f:	e9 cc f4 ff ff       	jmp    6cd4dd10 <___gdtoa+0x824>
6cd4e844:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
6cd4e84b:	00 
6cd4e84c:	83 7b 14 00          	cmpl   $0x0,0x14(%ebx)
6cd4e850:	0f 85 55 fb ff ff    	jne    6cd4e3ab <___gdtoa+0xebf>
6cd4e856:	e9 5f fb ff ff       	jmp    6cd4e3ba <___gdtoa+0xece>
6cd4e85b:	dd d8                	fstp   %st(0)
6cd4e85d:	dd d9                	fstp   %st(1)
6cd4e85f:	eb 06                	jmp    6cd4e867 <___gdtoa+0x137b>
6cd4e861:	dd d8                	fstp   %st(0)
6cd4e863:	dd d9                	fstp   %st(1)
6cd4e865:	dd d9                	fstp   %st(1)
6cd4e867:	d9 ee                	fldz
6cd4e869:	d9 c9                	fxch   %st(1)
6cd4e86b:	da e9                	fucompp
6cd4e86d:	df e0                	fnstsw %ax
6cd4e86f:	80 e4 45             	and    $0x45,%ah
6cd4e872:	80 f4 40             	xor    $0x40,%ah
6cd4e875:	75 63                	jne    6cd4e8da <___gdtoa+0x13ee>
6cd4e877:	89 4c 24 34          	mov    %ecx,0x34(%esp)
6cd4e87b:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
6cd4e882:	00 
6cd4e883:	e9 9e f6 ff ff       	jmp    6cd4df26 <___gdtoa+0xa3a>
6cd4e888:	d9 c0                	fld    %st(0)
6cd4e88a:	d8 c1                	fadd   %st(1),%st
6cd4e88c:	d8 05 94 49 d5 6c    	fadds  0x6cd54994
6cd4e892:	dd 5c 24 50          	fstpl  0x50(%esp)
6cd4e896:	81 6c 24 54 00 00 40 	subl   $0x3400000,0x54(%esp)
6cd4e89d:	03 
6cd4e89e:	e9 a8 fd ff ff       	jmp    6cd4e64b <___gdtoa+0x115f>
6cd4e8a3:	c7 44 24 20 10 00 00 	movl   $0x10,0x20(%esp)
6cd4e8aa:	00 
6cd4e8ab:	83 7b 10 01          	cmpl   $0x1,0x10(%ebx)
6cd4e8af:	0f 8f 32 f6 ff ff    	jg     6cd4dee7 <___gdtoa+0x9fb>
6cd4e8b5:	83 7b 14 01          	cmpl   $0x1,0x14(%ebx)
6cd4e8b9:	19 c0                	sbb    %eax,%eax
6cd4e8bb:	f7 d0                	not    %eax
6cd4e8bd:	83 e0 10             	and    $0x10,%eax
6cd4e8c0:	89 44 24 20          	mov    %eax,0x20(%esp)
6cd4e8c4:	e9 1e f6 ff ff       	jmp    6cd4dee7 <___gdtoa+0x9fb>
6cd4e8c9:	89 4c 24 34          	mov    %ecx,0x34(%esp)
6cd4e8cd:	c7 44 24 20 00 00 00 	movl   $0x0,0x20(%esp)
6cd4e8d4:	00 
6cd4e8d5:	e9 3c fc ff ff       	jmp    6cd4e516 <___gdtoa+0x102a>
6cd4e8da:	89 4c 24 34          	mov    %ecx,0x34(%esp)
6cd4e8de:	e9 9d f9 ff ff       	jmp    6cd4e280 <___gdtoa+0xd94>
6cd4e8e3:	c7 44 24 60 01 00 00 	movl   $0x1,0x60(%esp)
6cd4e8ea:	00 
6cd4e8eb:	e9 57 ef ff ff       	jmp    6cd4d847 <___gdtoa+0x35b>
6cd4e8f0:	83 ec 4c             	sub    $0x4c,%esp
6cd4e8f3:	66 89 54 24 2c       	mov    %dx,0x2c(%esp)
6cd4e8f8:	85 c9                	test   %ecx,%ecx
6cd4e8fa:	75 14                	jne    6cd4e910 <___gdtoa+0x1424>
6cd4e8fc:	66 81 fa ff 00       	cmp    $0xff,%dx
6cd4e901:	77 60                	ja     6cd4e963 <___gdtoa+0x1477>
6cd4e903:	88 10                	mov    %dl,(%eax)
6cd4e905:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4e90a:	83 c4 4c             	add    $0x4c,%esp
6cd4e90d:	c3                   	ret
6cd4e90e:	66 90                	xchg   %ax,%ax
6cd4e910:	c7 44 24 3c 00 00 00 	movl   $0x0,0x3c(%esp)
6cd4e917:	00 
6cd4e918:	8d 54 24 3c          	lea    0x3c(%esp),%edx
6cd4e91c:	89 54 24 1c          	mov    %edx,0x1c(%esp)
6cd4e920:	c7 44 24 18 00 00 00 	movl   $0x0,0x18(%esp)
6cd4e927:	00 
6cd4e928:	8b 54 24 50          	mov    0x50(%esp),%edx
6cd4e92c:	89 54 24 14          	mov    %edx,0x14(%esp)
6cd4e930:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd4e934:	c7 44 24 0c 01 00 00 	movl   $0x1,0xc(%esp)
6cd4e93b:	00 
6cd4e93c:	8d 44 24 2c          	lea    0x2c(%esp),%eax
6cd4e940:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4e944:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd4e94b:	00 
6cd4e94c:	89 0c 24             	mov    %ecx,(%esp)
6cd4e94f:	e8 54 15 00 00       	call   6cd4fea8 <_WideCharToMultiByte@32>
6cd4e954:	83 ec 20             	sub    $0x20,%esp
6cd4e957:	85 c0                	test   %eax,%eax
6cd4e959:	74 08                	je     6cd4e963 <___gdtoa+0x1477>
6cd4e95b:	8b 54 24 3c          	mov    0x3c(%esp),%edx
6cd4e95f:	85 d2                	test   %edx,%edx
6cd4e961:	74 a7                	je     6cd4e90a <___gdtoa+0x141e>
6cd4e963:	e8 0c 14 00 00       	call   6cd4fd74 <__errno>
6cd4e968:	c7 00 2a 00 00 00    	movl   $0x2a,(%eax)
6cd4e96e:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
6cd4e973:	eb 95                	jmp    6cd4e90a <___gdtoa+0x141e>
6cd4e975:	8d 76 00             	lea    0x0(%esi),%esi

6cd4e978 <_wcrtomb>:
6cd4e978:	57                   	push   %edi
6cd4e979:	56                   	push   %esi
6cd4e97a:	53                   	push   %ebx
6cd4e97b:	83 ec 20             	sub    $0x20,%esp
6cd4e97e:	8b 5c 24 30          	mov    0x30(%esp),%ebx
6cd4e982:	8b 7c 24 34          	mov    0x34(%esp),%edi
6cd4e986:	85 db                	test   %ebx,%ebx
6cd4e988:	74 52                	je     6cd4e9dc <_wcrtomb+0x64>
6cd4e98a:	a1 d8 72 d5 6c       	mov    0x6cd572d8,%eax
6cd4e98f:	8b 30                	mov    (%eax),%esi
6cd4e991:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd4e998:	00 
6cd4e999:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
6cd4e9a0:	e8 9b 14 00 00       	call   6cd4fe40 <_setlocale>
6cd4e9a5:	c7 44 24 04 2e 00 00 	movl   $0x2e,0x4(%esp)
6cd4e9ac:	00 
6cd4e9ad:	89 04 24             	mov    %eax,(%esp)
6cd4e9b0:	e8 ef 13 00 00       	call   6cd4fda4 <_strchr>
6cd4e9b5:	85 c0                	test   %eax,%eax
6cd4e9b7:	74 1f                	je     6cd4e9d8 <_wcrtomb+0x60>
6cd4e9b9:	40                   	inc    %eax
6cd4e9ba:	89 04 24             	mov    %eax,(%esp)
6cd4e9bd:	e8 2a 14 00 00       	call   6cd4fdec <_atoi>
6cd4e9c2:	89 c1                	mov    %eax,%ecx
6cd4e9c4:	0f b7 d7             	movzwl %di,%edx
6cd4e9c7:	89 34 24             	mov    %esi,(%esp)
6cd4e9ca:	89 d8                	mov    %ebx,%eax
6cd4e9cc:	e8 1f ff ff ff       	call   6cd4e8f0 <___gdtoa+0x1404>
6cd4e9d1:	83 c4 20             	add    $0x20,%esp
6cd4e9d4:	5b                   	pop    %ebx
6cd4e9d5:	5e                   	pop    %esi
6cd4e9d6:	5f                   	pop    %edi
6cd4e9d7:	c3                   	ret
6cd4e9d8:	31 c9                	xor    %ecx,%ecx
6cd4e9da:	eb e8                	jmp    6cd4e9c4 <_wcrtomb+0x4c>
6cd4e9dc:	8d 5c 24 1e          	lea    0x1e(%esp),%ebx
6cd4e9e0:	eb a8                	jmp    6cd4e98a <_wcrtomb+0x12>
6cd4e9e2:	66 90                	xchg   %ax,%ax

6cd4e9e4 <_wcsrtombs>:
6cd4e9e4:	55                   	push   %ebp
6cd4e9e5:	57                   	push   %edi
6cd4e9e6:	56                   	push   %esi
6cd4e9e7:	53                   	push   %ebx
6cd4e9e8:	83 ec 3c             	sub    $0x3c,%esp
6cd4e9eb:	8b 74 24 50          	mov    0x50(%esp),%esi
6cd4e9ef:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd4e9f6:	00 
6cd4e9f7:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
6cd4e9fe:	e8 3d 14 00 00       	call   6cd4fe40 <_setlocale>
6cd4ea03:	c7 44 24 04 2e 00 00 	movl   $0x2e,0x4(%esp)
6cd4ea0a:	00 
6cd4ea0b:	89 04 24             	mov    %eax,(%esp)
6cd4ea0e:	e8 91 13 00 00       	call   6cd4fda4 <_strchr>
6cd4ea13:	85 c0                	test   %eax,%eax
6cd4ea15:	0f 84 9d 00 00 00    	je     6cd4eab8 <_wcsrtombs+0xd4>
6cd4ea1b:	40                   	inc    %eax
6cd4ea1c:	89 04 24             	mov    %eax,(%esp)
6cd4ea1f:	e8 c8 13 00 00       	call   6cd4fdec <_atoi>
6cd4ea24:	89 44 24 1c          	mov    %eax,0x1c(%esp)
6cd4ea28:	a1 d8 72 d5 6c       	mov    0x6cd572d8,%eax
6cd4ea2d:	8b 28                	mov    (%eax),%ebp
6cd4ea2f:	8b 44 24 54          	mov    0x54(%esp),%eax
6cd4ea33:	8b 18                	mov    (%eax),%ebx
6cd4ea35:	85 db                	test   %ebx,%ebx
6cd4ea37:	0f 84 c7 00 00 00    	je     6cd4eb04 <_wcsrtombs+0x120>
6cd4ea3d:	85 f6                	test   %esi,%esi
6cd4ea3f:	0f 84 83 00 00 00    	je     6cd4eac8 <_wcsrtombs+0xe4>
6cd4ea45:	8b 4c 24 58          	mov    0x58(%esp),%ecx
6cd4ea49:	85 c9                	test   %ecx,%ecx
6cd4ea4b:	74 3e                	je     6cd4ea8b <_wcsrtombs+0xa7>
6cd4ea4d:	31 ff                	xor    %edi,%edi
6cd4ea4f:	eb 16                	jmp    6cd4ea67 <_wcsrtombs+0x83>
6cd4ea51:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ea54:	01 c7                	add    %eax,%edi
6cd4ea56:	01 c6                	add    %eax,%esi
6cd4ea58:	80 7e ff 00          	cmpb   $0x0,-0x1(%esi)
6cd4ea5c:	74 42                	je     6cd4eaa0 <_wcsrtombs+0xbc>
6cd4ea5e:	83 c3 02             	add    $0x2,%ebx
6cd4ea61:	39 7c 24 58          	cmp    %edi,0x58(%esp)
6cd4ea65:	76 29                	jbe    6cd4ea90 <_wcsrtombs+0xac>
6cd4ea67:	0f b7 13             	movzwl (%ebx),%edx
6cd4ea6a:	89 2c 24             	mov    %ebp,(%esp)
6cd4ea6d:	8b 4c 24 1c          	mov    0x1c(%esp),%ecx
6cd4ea71:	89 f0                	mov    %esi,%eax
6cd4ea73:	e8 78 fe ff ff       	call   6cd4e8f0 <___gdtoa+0x1404>
6cd4ea78:	85 c0                	test   %eax,%eax
6cd4ea7a:	7f d8                	jg     6cd4ea54 <_wcsrtombs+0x70>
6cd4ea7c:	bf ff ff ff ff       	mov    $0xffffffff,%edi
6cd4ea81:	89 f8                	mov    %edi,%eax
6cd4ea83:	83 c4 3c             	add    $0x3c,%esp
6cd4ea86:	5b                   	pop    %ebx
6cd4ea87:	5e                   	pop    %esi
6cd4ea88:	5f                   	pop    %edi
6cd4ea89:	5d                   	pop    %ebp
6cd4ea8a:	c3                   	ret
6cd4ea8b:	31 ff                	xor    %edi,%edi
6cd4ea8d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ea90:	8b 44 24 54          	mov    0x54(%esp),%eax
6cd4ea94:	89 18                	mov    %ebx,(%eax)
6cd4ea96:	89 f8                	mov    %edi,%eax
6cd4ea98:	83 c4 3c             	add    $0x3c,%esp
6cd4ea9b:	5b                   	pop    %ebx
6cd4ea9c:	5e                   	pop    %esi
6cd4ea9d:	5f                   	pop    %edi
6cd4ea9e:	5d                   	pop    %ebp
6cd4ea9f:	c3                   	ret
6cd4eaa0:	8b 44 24 54          	mov    0x54(%esp),%eax
6cd4eaa4:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
6cd4eaaa:	4f                   	dec    %edi
6cd4eaab:	89 f8                	mov    %edi,%eax
6cd4eaad:	83 c4 3c             	add    $0x3c,%esp
6cd4eab0:	5b                   	pop    %ebx
6cd4eab1:	5e                   	pop    %esi
6cd4eab2:	5f                   	pop    %edi
6cd4eab3:	5d                   	pop    %ebp
6cd4eab4:	c3                   	ret
6cd4eab5:	8d 76 00             	lea    0x0(%esi),%esi
6cd4eab8:	c7 44 24 1c 00 00 00 	movl   $0x0,0x1c(%esp)
6cd4eabf:	00 
6cd4eac0:	e9 63 ff ff ff       	jmp    6cd4ea28 <_wcsrtombs+0x44>
6cd4eac5:	8d 76 00             	lea    0x0(%esi),%esi
6cd4eac8:	8b 74 24 58          	mov    0x58(%esp),%esi
6cd4eacc:	85 f6                	test   %esi,%esi
6cd4eace:	74 34                	je     6cd4eb04 <_wcsrtombs+0x120>
6cd4ead0:	31 ff                	xor    %edi,%edi
6cd4ead2:	8d 74 24 2e          	lea    0x2e(%esp),%esi
6cd4ead6:	eb 12                	jmp    6cd4eaea <_wcsrtombs+0x106>
6cd4ead8:	01 c7                	add    %eax,%edi
6cd4eada:	80 7c 04 2d 00       	cmpb   $0x0,0x2d(%esp,%eax,1)
6cd4eadf:	74 2f                	je     6cd4eb10 <_wcsrtombs+0x12c>
6cd4eae1:	39 7c 24 58          	cmp    %edi,0x58(%esp)
6cd4eae5:	76 9a                	jbe    6cd4ea81 <_wcsrtombs+0x9d>
6cd4eae7:	83 c3 02             	add    $0x2,%ebx
6cd4eaea:	0f b7 13             	movzwl (%ebx),%edx
6cd4eaed:	89 2c 24             	mov    %ebp,(%esp)
6cd4eaf0:	8b 4c 24 1c          	mov    0x1c(%esp),%ecx
6cd4eaf4:	89 f0                	mov    %esi,%eax
6cd4eaf6:	e8 f5 fd ff ff       	call   6cd4e8f0 <___gdtoa+0x1404>
6cd4eafb:	85 c0                	test   %eax,%eax
6cd4eafd:	7f d9                	jg     6cd4ead8 <_wcsrtombs+0xf4>
6cd4eaff:	e9 78 ff ff ff       	jmp    6cd4ea7c <_wcsrtombs+0x98>
6cd4eb04:	31 ff                	xor    %edi,%edi
6cd4eb06:	89 f8                	mov    %edi,%eax
6cd4eb08:	83 c4 3c             	add    $0x3c,%esp
6cd4eb0b:	5b                   	pop    %ebx
6cd4eb0c:	5e                   	pop    %esi
6cd4eb0d:	5f                   	pop    %edi
6cd4eb0e:	5d                   	pop    %ebp
6cd4eb0f:	c3                   	ret
6cd4eb10:	4f                   	dec    %edi
6cd4eb11:	e9 6b ff ff ff       	jmp    6cd4ea81 <_wcsrtombs+0x9d>
6cd4eb16:	90                   	nop
6cd4eb17:	90                   	nop
6cd4eb18:	57                   	push   %edi
6cd4eb19:	56                   	push   %esi
6cd4eb1a:	53                   	push   %ebx
6cd4eb1b:	83 ec 40             	sub    $0x40,%esp
6cd4eb1e:	89 c3                	mov    %eax,%ebx
6cd4eb20:	8b 74 24 50          	mov    0x50(%esp),%esi
6cd4eb24:	8b 7c 24 54          	mov    0x54(%esp),%edi
6cd4eb28:	85 d2                	test   %edx,%edx
6cd4eb2a:	75 0c                	jne    6cd4eb38 <_wcsrtombs+0x154>
6cd4eb2c:	31 c0                	xor    %eax,%eax
6cd4eb2e:	83 c4 40             	add    $0x40,%esp
6cd4eb31:	5b                   	pop    %ebx
6cd4eb32:	5e                   	pop    %esi
6cd4eb33:	5f                   	pop    %edi
6cd4eb34:	c3                   	ret
6cd4eb35:	8d 76 00             	lea    0x0(%esi),%esi
6cd4eb38:	85 c9                	test   %ecx,%ecx
6cd4eb3a:	74 6c                	je     6cd4eba8 <_wcsrtombs+0x1c4>
6cd4eb3c:	8b 06                	mov    (%esi),%eax
6cd4eb3e:	89 44 24 3c          	mov    %eax,0x3c(%esp)
6cd4eb42:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
6cd4eb48:	8a 02                	mov    (%edx),%al
6cd4eb4a:	84 c0                	test   %al,%al
6cd4eb4c:	0f 84 ae 00 00 00    	je     6cd4ec00 <_wcsrtombs+0x21c>
6cd4eb52:	83 7c 24 58 01       	cmpl   $0x1,0x58(%esp)
6cd4eb57:	0f 86 af 00 00 00    	jbe    6cd4ec0c <_wcsrtombs+0x228>
6cd4eb5d:	80 7c 24 3c 00       	cmpb   $0x0,0x3c(%esp)
6cd4eb62:	74 50                	je     6cd4ebb4 <_wcsrtombs+0x1d0>
6cd4eb64:	88 44 24 3d          	mov    %al,0x3d(%esp)
6cd4eb68:	c7 44 24 14 01 00 00 	movl   $0x1,0x14(%esp)
6cd4eb6f:	00 
6cd4eb70:	89 5c 24 10          	mov    %ebx,0x10(%esp)
6cd4eb74:	c7 44 24 0c 02 00 00 	movl   $0x2,0xc(%esp)
6cd4eb7b:	00 
6cd4eb7c:	8d 44 24 3c          	lea    0x3c(%esp),%eax
6cd4eb80:	89 44 24 08          	mov    %eax,0x8(%esp)
6cd4eb84:	c7 44 24 04 08 00 00 	movl   $0x8,0x4(%esp)
6cd4eb8b:	00 
6cd4eb8c:	89 3c 24             	mov    %edi,(%esp)
6cd4eb8f:	e8 1c 13 00 00       	call   6cd4feb0 <_MultiByteToWideChar@24>
6cd4eb94:	83 ec 18             	sub    $0x18,%esp
6cd4eb97:	85 c0                	test   %eax,%eax
6cd4eb99:	0f 84 ba 00 00 00    	je     6cd4ec59 <_wcsrtombs+0x275>
6cd4eb9f:	b8 02 00 00 00       	mov    $0x2,%eax
6cd4eba4:	eb 88                	jmp    6cd4eb2e <_wcsrtombs+0x14a>
6cd4eba6:	66 90                	xchg   %ax,%ax
6cd4eba8:	b8 fe ff ff ff       	mov    $0xfffffffe,%eax
6cd4ebad:	e9 7c ff ff ff       	jmp    6cd4eb2e <_wcsrtombs+0x14a>
6cd4ebb2:	66 90                	xchg   %ax,%ax
6cd4ebb4:	0f b6 c0             	movzbl %al,%eax
6cd4ebb7:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4ebbb:	89 3c 24             	mov    %edi,(%esp)
6cd4ebbe:	89 54 24 2c          	mov    %edx,0x2c(%esp)
6cd4ebc2:	89 4c 24 28          	mov    %ecx,0x28(%esp)
6cd4ebc6:	e8 ed 12 00 00       	call   6cd4feb8 <_IsDBCSLeadByteEx@8>
6cd4ebcb:	83 ec 08             	sub    $0x8,%esp
6cd4ebce:	85 c0                	test   %eax,%eax
6cd4ebd0:	8b 54 24 2c          	mov    0x2c(%esp),%edx
6cd4ebd4:	8b 4c 24 28          	mov    0x28(%esp),%ecx
6cd4ebd8:	74 32                	je     6cd4ec0c <_wcsrtombs+0x228>
6cd4ebda:	83 f9 01             	cmp    $0x1,%ecx
6cd4ebdd:	0f 86 89 00 00 00    	jbe    6cd4ec6c <_wcsrtombs+0x288>
6cd4ebe3:	c7 44 24 14 01 00 00 	movl   $0x1,0x14(%esp)
6cd4ebea:	00 
6cd4ebeb:	89 5c 24 10          	mov    %ebx,0x10(%esp)
6cd4ebef:	c7 44 24 0c 02 00 00 	movl   $0x2,0xc(%esp)
6cd4ebf6:	00 
6cd4ebf7:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4ebfb:	eb 87                	jmp    6cd4eb84 <_wcsrtombs+0x1a0>
6cd4ebfd:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ec00:	66 c7 03 00 00       	movw   $0x0,(%ebx)
6cd4ec05:	31 c0                	xor    %eax,%eax
6cd4ec07:	e9 22 ff ff ff       	jmp    6cd4eb2e <_wcsrtombs+0x14a>
6cd4ec0c:	85 ff                	test   %edi,%edi
6cd4ec0e:	75 10                	jne    6cd4ec20 <_wcsrtombs+0x23c>
6cd4ec10:	0f b6 02             	movzbl (%edx),%eax
6cd4ec13:	66 89 03             	mov    %ax,(%ebx)
6cd4ec16:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4ec1b:	e9 0e ff ff ff       	jmp    6cd4eb2e <_wcsrtombs+0x14a>
6cd4ec20:	c7 44 24 14 01 00 00 	movl   $0x1,0x14(%esp)
6cd4ec27:	00 
6cd4ec28:	89 5c 24 10          	mov    %ebx,0x10(%esp)
6cd4ec2c:	c7 44 24 0c 01 00 00 	movl   $0x1,0xc(%esp)
6cd4ec33:	00 
6cd4ec34:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4ec38:	c7 44 24 04 08 00 00 	movl   $0x8,0x4(%esp)
6cd4ec3f:	00 
6cd4ec40:	89 3c 24             	mov    %edi,(%esp)
6cd4ec43:	e8 68 12 00 00       	call   6cd4feb0 <_MultiByteToWideChar@24>
6cd4ec48:	83 ec 18             	sub    $0x18,%esp
6cd4ec4b:	85 c0                	test   %eax,%eax
6cd4ec4d:	74 0a                	je     6cd4ec59 <_wcsrtombs+0x275>
6cd4ec4f:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4ec54:	e9 d5 fe ff ff       	jmp    6cd4eb2e <_wcsrtombs+0x14a>
6cd4ec59:	e8 16 11 00 00       	call   6cd4fd74 <__errno>
6cd4ec5e:	c7 00 2a 00 00 00    	movl   $0x2a,(%eax)
6cd4ec64:	83 c8 ff             	or     $0xffffffff,%eax
6cd4ec67:	e9 c2 fe ff ff       	jmp    6cd4eb2e <_wcsrtombs+0x14a>
6cd4ec6c:	8a 02                	mov    (%edx),%al
6cd4ec6e:	88 06                	mov    %al,(%esi)
6cd4ec70:	b8 fe ff ff ff       	mov    $0xfffffffe,%eax
6cd4ec75:	e9 b4 fe ff ff       	jmp    6cd4eb2e <_wcsrtombs+0x14a>
6cd4ec7a:	66 90                	xchg   %ax,%ax

6cd4ec7c <_mbrtowc>:
6cd4ec7c:	57                   	push   %edi
6cd4ec7d:	56                   	push   %esi
6cd4ec7e:	53                   	push   %ebx
6cd4ec7f:	83 ec 20             	sub    $0x20,%esp
6cd4ec82:	8b 5c 24 30          	mov    0x30(%esp),%ebx
6cd4ec86:	8b 74 24 3c          	mov    0x3c(%esp),%esi
6cd4ec8a:	66 c7 44 24 1e 00 00 	movw   $0x0,0x1e(%esp)
6cd4ec91:	85 db                	test   %ebx,%ebx
6cd4ec93:	74 6f                	je     6cd4ed04 <_mbrtowc+0x88>
6cd4ec95:	a1 d8 72 d5 6c       	mov    0x6cd572d8,%eax
6cd4ec9a:	8b 38                	mov    (%eax),%edi
6cd4ec9c:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd4eca3:	00 
6cd4eca4:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
6cd4ecab:	e8 90 11 00 00       	call   6cd4fe40 <_setlocale>
6cd4ecb0:	c7 44 24 04 2e 00 00 	movl   $0x2e,0x4(%esp)
6cd4ecb7:	00 
6cd4ecb8:	89 04 24             	mov    %eax,(%esp)
6cd4ecbb:	e8 e4 10 00 00       	call   6cd4fda4 <_strchr>
6cd4ecc0:	85 c0                	test   %eax,%eax
6cd4ecc2:	74 30                	je     6cd4ecf4 <_mbrtowc+0x78>
6cd4ecc4:	40                   	inc    %eax
6cd4ecc5:	89 04 24             	mov    %eax,(%esp)
6cd4ecc8:	e8 1f 11 00 00       	call   6cd4fdec <_atoi>
6cd4eccd:	85 f6                	test   %esi,%esi
6cd4eccf:	74 29                	je     6cd4ecfa <_mbrtowc+0x7e>
6cd4ecd1:	89 7c 24 08          	mov    %edi,0x8(%esp)
6cd4ecd5:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4ecd9:	89 34 24             	mov    %esi,(%esp)
6cd4ecdc:	8b 4c 24 38          	mov    0x38(%esp),%ecx
6cd4ece0:	8b 54 24 34          	mov    0x34(%esp),%edx
6cd4ece4:	89 d8                	mov    %ebx,%eax
6cd4ece6:	e8 2d fe ff ff       	call   6cd4eb18 <_wcsrtombs+0x134>
6cd4eceb:	83 c4 20             	add    $0x20,%esp
6cd4ecee:	5b                   	pop    %ebx
6cd4ecef:	5e                   	pop    %esi
6cd4ecf0:	5f                   	pop    %edi
6cd4ecf1:	c3                   	ret
6cd4ecf2:	66 90                	xchg   %ax,%ax
6cd4ecf4:	31 c0                	xor    %eax,%eax
6cd4ecf6:	85 f6                	test   %esi,%esi
6cd4ecf8:	75 d7                	jne    6cd4ecd1 <_mbrtowc+0x55>
6cd4ecfa:	be 30 51 d5 6c       	mov    $0x6cd55130,%esi
6cd4ecff:	eb d0                	jmp    6cd4ecd1 <_mbrtowc+0x55>
6cd4ed01:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ed04:	8d 5c 24 1e          	lea    0x1e(%esp),%ebx
6cd4ed08:	eb 8b                	jmp    6cd4ec95 <_mbrtowc+0x19>
6cd4ed0a:	66 90                	xchg   %ax,%ax

6cd4ed0c <_mbsrtowcs>:
6cd4ed0c:	55                   	push   %ebp
6cd4ed0d:	57                   	push   %edi
6cd4ed0e:	56                   	push   %esi
6cd4ed0f:	53                   	push   %ebx
6cd4ed10:	83 ec 3c             	sub    $0x3c,%esp
6cd4ed13:	8b 7c 24 50          	mov    0x50(%esp),%edi
6cd4ed17:	8b 74 24 54          	mov    0x54(%esp),%esi
6cd4ed1b:	8b 44 24 5c          	mov    0x5c(%esp),%eax
6cd4ed1f:	85 c0                	test   %eax,%eax
6cd4ed21:	0f 84 d1 00 00 00    	je     6cd4edf8 <_mbsrtowcs+0xec>
6cd4ed27:	89 44 24 18          	mov    %eax,0x18(%esp)
6cd4ed2b:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd4ed32:	00 
6cd4ed33:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
6cd4ed3a:	e8 01 11 00 00       	call   6cd4fe40 <_setlocale>
6cd4ed3f:	c7 44 24 04 2e 00 00 	movl   $0x2e,0x4(%esp)
6cd4ed46:	00 
6cd4ed47:	89 04 24             	mov    %eax,(%esp)
6cd4ed4a:	e8 55 10 00 00       	call   6cd4fda4 <_strchr>
6cd4ed4f:	85 c0                	test   %eax,%eax
6cd4ed51:	0f 84 91 00 00 00    	je     6cd4ede8 <_mbsrtowcs+0xdc>
6cd4ed57:	40                   	inc    %eax
6cd4ed58:	89 04 24             	mov    %eax,(%esp)
6cd4ed5b:	e8 8c 10 00 00       	call   6cd4fdec <_atoi>
6cd4ed60:	89 44 24 1c          	mov    %eax,0x1c(%esp)
6cd4ed64:	a1 d8 72 d5 6c       	mov    0x6cd572d8,%eax
6cd4ed69:	8b 28                	mov    (%eax),%ebp
6cd4ed6b:	85 f6                	test   %esi,%esi
6cd4ed6d:	74 6d                	je     6cd4eddc <_mbsrtowcs+0xd0>
6cd4ed6f:	8b 16                	mov    (%esi),%edx
6cd4ed71:	85 d2                	test   %edx,%edx
6cd4ed73:	74 67                	je     6cd4eddc <_mbsrtowcs+0xd0>
6cd4ed75:	85 ff                	test   %edi,%edi
6cd4ed77:	0f 84 8b 00 00 00    	je     6cd4ee08 <_mbsrtowcs+0xfc>
6cd4ed7d:	8b 4c 24 58          	mov    0x58(%esp),%ecx
6cd4ed81:	85 c9                	test   %ecx,%ecx
6cd4ed83:	74 57                	je     6cd4eddc <_mbsrtowcs+0xd0>
6cd4ed85:	31 db                	xor    %ebx,%ebx
6cd4ed87:	eb 14                	jmp    6cd4ed9d <_mbsrtowcs+0x91>
6cd4ed89:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ed8c:	8b 16                	mov    (%esi),%edx
6cd4ed8e:	01 c2                	add    %eax,%edx
6cd4ed90:	89 16                	mov    %edx,(%esi)
6cd4ed92:	01 c3                	add    %eax,%ebx
6cd4ed94:	39 5c 24 58          	cmp    %ebx,0x58(%esp)
6cd4ed98:	76 37                	jbe    6cd4edd1 <_mbsrtowcs+0xc5>
6cd4ed9a:	83 c7 02             	add    $0x2,%edi
6cd4ed9d:	8b 4c 24 58          	mov    0x58(%esp),%ecx
6cd4eda1:	29 d9                	sub    %ebx,%ecx
6cd4eda3:	89 6c 24 08          	mov    %ebp,0x8(%esp)
6cd4eda7:	8b 44 24 1c          	mov    0x1c(%esp),%eax
6cd4edab:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4edaf:	8b 44 24 18          	mov    0x18(%esp),%eax
6cd4edb3:	89 04 24             	mov    %eax,(%esp)
6cd4edb6:	89 f8                	mov    %edi,%eax
6cd4edb8:	e8 5b fd ff ff       	call   6cd4eb18 <_wcsrtombs+0x134>
6cd4edbd:	85 c0                	test   %eax,%eax
6cd4edbf:	7f cb                	jg     6cd4ed8c <_mbsrtowcs+0x80>
6cd4edc1:	3b 5c 24 58          	cmp    0x58(%esp),%ebx
6cd4edc5:	73 0a                	jae    6cd4edd1 <_mbsrtowcs+0xc5>
6cd4edc7:	85 c0                	test   %eax,%eax
6cd4edc9:	75 06                	jne    6cd4edd1 <_mbsrtowcs+0xc5>
6cd4edcb:	c7 06 00 00 00 00    	movl   $0x0,(%esi)
6cd4edd1:	89 d8                	mov    %ebx,%eax
6cd4edd3:	83 c4 3c             	add    $0x3c,%esp
6cd4edd6:	5b                   	pop    %ebx
6cd4edd7:	5e                   	pop    %esi
6cd4edd8:	5f                   	pop    %edi
6cd4edd9:	5d                   	pop    %ebp
6cd4edda:	c3                   	ret
6cd4eddb:	90                   	nop
6cd4eddc:	31 db                	xor    %ebx,%ebx
6cd4edde:	89 d8                	mov    %ebx,%eax
6cd4ede0:	83 c4 3c             	add    $0x3c,%esp
6cd4ede3:	5b                   	pop    %ebx
6cd4ede4:	5e                   	pop    %esi
6cd4ede5:	5f                   	pop    %edi
6cd4ede6:	5d                   	pop    %ebp
6cd4ede7:	c3                   	ret
6cd4ede8:	c7 44 24 1c 00 00 00 	movl   $0x0,0x1c(%esp)
6cd4edef:	00 
6cd4edf0:	e9 6f ff ff ff       	jmp    6cd4ed64 <_mbsrtowcs+0x58>
6cd4edf5:	8d 76 00             	lea    0x0(%esi),%esi
6cd4edf8:	c7 44 24 18 2c 51 d5 	movl   $0x6cd5512c,0x18(%esp)
6cd4edff:	6c 
6cd4ee00:	e9 26 ff ff ff       	jmp    6cd4ed2b <_mbsrtowcs+0x1f>
6cd4ee05:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ee08:	66 c7 44 24 2e 00 00 	movw   $0x0,0x2e(%esp)
6cd4ee0f:	8b 44 24 58          	mov    0x58(%esp),%eax
6cd4ee13:	85 c0                	test   %eax,%eax
6cd4ee15:	74 c5                	je     6cd4eddc <_mbsrtowcs+0xd0>
6cd4ee17:	31 db                	xor    %ebx,%ebx
6cd4ee19:	8d 7c 24 2e          	lea    0x2e(%esp),%edi
6cd4ee1d:	eb 0f                	jmp    6cd4ee2e <_mbsrtowcs+0x122>
6cd4ee1f:	90                   	nop
6cd4ee20:	8b 16                	mov    (%esi),%edx
6cd4ee22:	01 c2                	add    %eax,%edx
6cd4ee24:	89 16                	mov    %edx,(%esi)
6cd4ee26:	01 c3                	add    %eax,%ebx
6cd4ee28:	39 5c 24 58          	cmp    %ebx,0x58(%esp)
6cd4ee2c:	76 a3                	jbe    6cd4edd1 <_mbsrtowcs+0xc5>
6cd4ee2e:	89 6c 24 08          	mov    %ebp,0x8(%esp)
6cd4ee32:	8b 44 24 1c          	mov    0x1c(%esp),%eax
6cd4ee36:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4ee3a:	8b 44 24 18          	mov    0x18(%esp),%eax
6cd4ee3e:	89 04 24             	mov    %eax,(%esp)
6cd4ee41:	89 e9                	mov    %ebp,%ecx
6cd4ee43:	89 f8                	mov    %edi,%eax
6cd4ee45:	e8 ce fc ff ff       	call   6cd4eb18 <_wcsrtombs+0x134>
6cd4ee4a:	85 c0                	test   %eax,%eax
6cd4ee4c:	7f d2                	jg     6cd4ee20 <_mbsrtowcs+0x114>
6cd4ee4e:	eb 81                	jmp    6cd4edd1 <_mbsrtowcs+0xc5>

6cd4ee50 <_mbrlen>:
6cd4ee50:	56                   	push   %esi
6cd4ee51:	53                   	push   %ebx
6cd4ee52:	83 ec 24             	sub    $0x24,%esp
6cd4ee55:	8b 5c 24 38          	mov    0x38(%esp),%ebx
6cd4ee59:	66 c7 44 24 1e 00 00 	movw   $0x0,0x1e(%esp)
6cd4ee60:	a1 d8 72 d5 6c       	mov    0x6cd572d8,%eax
6cd4ee65:	8b 30                	mov    (%eax),%esi
6cd4ee67:	c7 44 24 04 00 00 00 	movl   $0x0,0x4(%esp)
6cd4ee6e:	00 
6cd4ee6f:	c7 04 24 02 00 00 00 	movl   $0x2,(%esp)
6cd4ee76:	e8 c5 0f 00 00       	call   6cd4fe40 <_setlocale>
6cd4ee7b:	c7 44 24 04 2e 00 00 	movl   $0x2e,0x4(%esp)
6cd4ee82:	00 
6cd4ee83:	89 04 24             	mov    %eax,(%esp)
6cd4ee86:	e8 19 0f 00 00       	call   6cd4fda4 <_strchr>
6cd4ee8b:	85 c0                	test   %eax,%eax
6cd4ee8d:	74 31                	je     6cd4eec0 <_mbrlen+0x70>
6cd4ee8f:	40                   	inc    %eax
6cd4ee90:	89 04 24             	mov    %eax,(%esp)
6cd4ee93:	e8 54 0f 00 00       	call   6cd4fdec <_atoi>
6cd4ee98:	89 c2                	mov    %eax,%edx
6cd4ee9a:	85 db                	test   %ebx,%ebx
6cd4ee9c:	74 28                	je     6cd4eec6 <_mbrlen+0x76>
6cd4ee9e:	8d 44 24 1e          	lea    0x1e(%esp),%eax
6cd4eea2:	89 74 24 08          	mov    %esi,0x8(%esp)
6cd4eea6:	89 54 24 04          	mov    %edx,0x4(%esp)
6cd4eeaa:	89 1c 24             	mov    %ebx,(%esp)
6cd4eead:	8b 4c 24 34          	mov    0x34(%esp),%ecx
6cd4eeb1:	8b 54 24 30          	mov    0x30(%esp),%edx
6cd4eeb5:	e8 5e fc ff ff       	call   6cd4eb18 <_wcsrtombs+0x134>
6cd4eeba:	83 c4 24             	add    $0x24,%esp
6cd4eebd:	5b                   	pop    %ebx
6cd4eebe:	5e                   	pop    %esi
6cd4eebf:	c3                   	ret
6cd4eec0:	31 d2                	xor    %edx,%edx
6cd4eec2:	85 db                	test   %ebx,%ebx
6cd4eec4:	75 d8                	jne    6cd4ee9e <_mbrlen+0x4e>
6cd4eec6:	bb 28 51 d5 6c       	mov    $0x6cd55128,%ebx
6cd4eecb:	eb d1                	jmp    6cd4ee9e <_mbrlen+0x4e>
6cd4eecd:	90                   	nop
6cd4eece:	90                   	nop
6cd4eecf:	90                   	nop

6cd4eed0 <___rv_alloc_D2A>:
6cd4eed0:	53                   	push   %ebx
6cd4eed1:	83 ec 18             	sub    $0x18,%esp
6cd4eed4:	8b 4c 24 20          	mov    0x20(%esp),%ecx
6cd4eed8:	83 f9 13             	cmp    $0x13,%ecx
6cd4eedb:	76 23                	jbe    6cd4ef00 <___rv_alloc_D2A+0x30>
6cd4eedd:	31 db                	xor    %ebx,%ebx
6cd4eedf:	b8 04 00 00 00       	mov    $0x4,%eax
6cd4eee4:	43                   	inc    %ebx
6cd4eee5:	d1 e0                	shl    %eax
6cd4eee7:	8d 50 10             	lea    0x10(%eax),%edx
6cd4eeea:	39 ca                	cmp    %ecx,%edx
6cd4eeec:	76 f6                	jbe    6cd4eee4 <___rv_alloc_D2A+0x14>
6cd4eeee:	89 1c 24             	mov    %ebx,(%esp)
6cd4eef1:	e8 d2 03 00 00       	call   6cd4f2c8 <___Balloc_D2A>
6cd4eef6:	89 18                	mov    %ebx,(%eax)
6cd4eef8:	83 c0 04             	add    $0x4,%eax
6cd4eefb:	83 c4 18             	add    $0x18,%esp
6cd4eefe:	5b                   	pop    %ebx
6cd4eeff:	c3                   	ret
6cd4ef00:	31 db                	xor    %ebx,%ebx
6cd4ef02:	eb ea                	jmp    6cd4eeee <___rv_alloc_D2A+0x1e>

6cd4ef04 <___nrv_alloc_D2A>:
6cd4ef04:	56                   	push   %esi
6cd4ef05:	53                   	push   %ebx
6cd4ef06:	83 ec 14             	sub    $0x14,%esp
6cd4ef09:	8b 5c 24 20          	mov    0x20(%esp),%ebx
6cd4ef0d:	8b 74 24 24          	mov    0x24(%esp),%esi
6cd4ef11:	8b 44 24 28          	mov    0x28(%esp),%eax
6cd4ef15:	89 04 24             	mov    %eax,(%esp)
6cd4ef18:	e8 b3 ff ff ff       	call   6cd4eed0 <___rv_alloc_D2A>
6cd4ef1d:	8a 13                	mov    (%ebx),%dl
6cd4ef1f:	88 10                	mov    %dl,(%eax)
6cd4ef21:	84 d2                	test   %dl,%dl
6cd4ef23:	74 19                	je     6cd4ef3e <___nrv_alloc_D2A+0x3a>
6cd4ef25:	43                   	inc    %ebx
6cd4ef26:	89 c2                	mov    %eax,%edx
6cd4ef28:	42                   	inc    %edx
6cd4ef29:	8a 0b                	mov    (%ebx),%cl
6cd4ef2b:	88 0a                	mov    %cl,(%edx)
6cd4ef2d:	43                   	inc    %ebx
6cd4ef2e:	84 c9                	test   %cl,%cl
6cd4ef30:	75 f6                	jne    6cd4ef28 <___nrv_alloc_D2A+0x24>
6cd4ef32:	85 f6                	test   %esi,%esi
6cd4ef34:	74 02                	je     6cd4ef38 <___nrv_alloc_D2A+0x34>
6cd4ef36:	89 16                	mov    %edx,(%esi)
6cd4ef38:	83 c4 14             	add    $0x14,%esp
6cd4ef3b:	5b                   	pop    %ebx
6cd4ef3c:	5e                   	pop    %esi
6cd4ef3d:	c3                   	ret
6cd4ef3e:	89 c2                	mov    %eax,%edx
6cd4ef40:	eb f0                	jmp    6cd4ef32 <___nrv_alloc_D2A+0x2e>
6cd4ef42:	66 90                	xchg   %ax,%ax

6cd4ef44 <___freedtoa>:
6cd4ef44:	83 ec 0c             	sub    $0xc,%esp
6cd4ef47:	8b 54 24 10          	mov    0x10(%esp),%edx
6cd4ef4b:	8d 42 fc             	lea    -0x4(%edx),%eax
6cd4ef4e:	8b 4a fc             	mov    -0x4(%edx),%ecx
6cd4ef51:	89 48 04             	mov    %ecx,0x4(%eax)
6cd4ef54:	ba 01 00 00 00       	mov    $0x1,%edx
6cd4ef59:	d3 e2                	shl    %cl,%edx
6cd4ef5b:	89 50 08             	mov    %edx,0x8(%eax)
6cd4ef5e:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd4ef62:	83 c4 0c             	add    $0xc,%esp
6cd4ef65:	e9 0e 04 00 00       	jmp    6cd4f378 <___Bfree_D2A>
6cd4ef6a:	66 90                	xchg   %ax,%ax

6cd4ef6c <___quorem_D2A>:
6cd4ef6c:	55                   	push   %ebp
6cd4ef6d:	57                   	push   %edi
6cd4ef6e:	56                   	push   %esi
6cd4ef6f:	53                   	push   %ebx
6cd4ef70:	83 ec 6c             	sub    $0x6c,%esp
6cd4ef73:	8b 94 24 84 00 00 00 	mov    0x84(%esp),%edx
6cd4ef7a:	8b 42 10             	mov    0x10(%edx),%eax
6cd4ef7d:	8b ac 24 80 00 00 00 	mov    0x80(%esp),%ebp
6cd4ef84:	3b 45 10             	cmp    0x10(%ebp),%eax
6cd4ef87:	0f 8f 17 02 00 00    	jg     6cd4f1a4 <___quorem_D2A+0x238>
6cd4ef8d:	89 d3                	mov    %edx,%ebx
6cd4ef8f:	83 c3 14             	add    $0x14,%ebx
6cd4ef92:	8d 50 ff             	lea    -0x1(%eax),%edx
6cd4ef95:	89 54 24 54          	mov    %edx,0x54(%esp)
6cd4ef99:	83 c0 03             	add    $0x3,%eax
6cd4ef9c:	8b ac 24 84 00 00 00 	mov    0x84(%esp),%ebp
6cd4efa3:	8d 6c 85 04          	lea    0x4(%ebp,%eax,4),%ebp
6cd4efa7:	89 6c 24 44          	mov    %ebp,0x44(%esp)
6cd4efab:	8b 94 24 80 00 00 00 	mov    0x80(%esp),%edx
6cd4efb2:	83 c2 14             	add    $0x14,%edx
6cd4efb5:	89 54 24 58          	mov    %edx,0x58(%esp)
6cd4efb9:	8b ac 24 84 00 00 00 	mov    0x84(%esp),%ebp
6cd4efc0:	8b 4c 85 04          	mov    0x4(%ebp,%eax,4),%ecx
6cd4efc4:	41                   	inc    %ecx
6cd4efc5:	8b 94 24 80 00 00 00 	mov    0x80(%esp),%edx
6cd4efcc:	8b 44 82 04          	mov    0x4(%edx,%eax,4),%eax
6cd4efd0:	31 d2                	xor    %edx,%edx
6cd4efd2:	f7 f1                	div    %ecx
6cd4efd4:	89 44 24 50          	mov    %eax,0x50(%esp)
6cd4efd8:	89 44 24 5c          	mov    %eax,0x5c(%esp)
6cd4efdc:	85 c0                	test   %eax,%eax
6cd4efde:	0f 84 f0 00 00 00    	je     6cd4f0d4 <___quorem_D2A+0x168>
6cd4efe4:	89 de                	mov    %ebx,%esi
6cd4efe6:	8b 4c 24 58          	mov    0x58(%esp),%ecx
6cd4efea:	c7 44 24 48 00 00 00 	movl   $0x0,0x48(%esp)
6cd4eff1:	00 
6cd4eff2:	c7 44 24 4c 00 00 00 	movl   $0x0,0x4c(%esp)
6cd4eff9:	00 
6cd4effa:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
6cd4f001:	00 
6cd4f002:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%esp)
6cd4f009:	00 
6cd4f00a:	66 90                	xchg   %ax,%ax
6cd4f00c:	8b 44 24 50          	mov    0x50(%esp),%eax
6cd4f010:	f7 26                	mull   (%esi)
6cd4f012:	89 44 24 18          	mov    %eax,0x18(%esp)
6cd4f016:	89 54 24 1c          	mov    %edx,0x1c(%esp)
6cd4f01a:	8b 44 24 48          	mov    0x48(%esp),%eax
6cd4f01e:	8b 54 24 4c          	mov    0x4c(%esp),%edx
6cd4f022:	01 44 24 18          	add    %eax,0x18(%esp)
6cd4f026:	11 54 24 1c          	adc    %edx,0x1c(%esp)
6cd4f02a:	83 c6 04             	add    $0x4,%esi
6cd4f02d:	8b 44 24 18          	mov    0x18(%esp),%eax
6cd4f031:	8b 54 24 1c          	mov    0x1c(%esp),%edx
6cd4f035:	89 d0                	mov    %edx,%eax
6cd4f037:	31 d2                	xor    %edx,%edx
6cd4f039:	89 44 24 48          	mov    %eax,0x48(%esp)
6cd4f03d:	89 54 24 4c          	mov    %edx,0x4c(%esp)
6cd4f041:	8b 39                	mov    (%ecx),%edi
6cd4f043:	31 ed                	xor    %ebp,%ebp
6cd4f045:	8b 54 24 18          	mov    0x18(%esp),%edx
6cd4f049:	89 54 24 38          	mov    %edx,0x38(%esp)
6cd4f04d:	c7 44 24 3c 00 00 00 	movl   $0x0,0x3c(%esp)
6cd4f054:	00 
6cd4f055:	2b 7c 24 38          	sub    0x38(%esp),%edi
6cd4f059:	1b 6c 24 3c          	sbb    0x3c(%esp),%ebp
6cd4f05d:	2b 7c 24 28          	sub    0x28(%esp),%edi
6cd4f061:	1b 6c 24 2c          	sbb    0x2c(%esp),%ebp
6cd4f065:	89 e8                	mov    %ebp,%eax
6cd4f067:	83 e0 01             	and    $0x1,%eax
6cd4f06a:	89 44 24 28          	mov    %eax,0x28(%esp)
6cd4f06e:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%esp)
6cd4f075:	00 
6cd4f076:	89 39                	mov    %edi,(%ecx)
6cd4f078:	83 c1 04             	add    $0x4,%ecx
6cd4f07b:	39 74 24 44          	cmp    %esi,0x44(%esp)
6cd4f07f:	73 8b                	jae    6cd4f00c <___quorem_D2A+0xa0>
6cd4f081:	8b 44 24 54          	mov    0x54(%esp),%eax
6cd4f085:	83 c0 04             	add    $0x4,%eax
6cd4f088:	8b ac 24 80 00 00 00 	mov    0x80(%esp),%ebp
6cd4f08f:	8b 4c 85 04          	mov    0x4(%ebp,%eax,4),%ecx
6cd4f093:	85 c9                	test   %ecx,%ecx
6cd4f095:	75 3d                	jne    6cd4f0d4 <___quorem_D2A+0x168>
6cd4f097:	8d 44 85 00          	lea    0x0(%ebp,%eax,4),%eax
6cd4f09b:	39 44 24 58          	cmp    %eax,0x58(%esp)
6cd4f09f:	73 25                	jae    6cd4f0c6 <___quorem_D2A+0x15a>
6cd4f0a1:	8b 10                	mov    (%eax),%edx
6cd4f0a3:	85 d2                	test   %edx,%edx
6cd4f0a5:	75 1f                	jne    6cd4f0c6 <___quorem_D2A+0x15a>
6cd4f0a7:	8b 4c 24 58          	mov    0x58(%esp),%ecx
6cd4f0ab:	8b 54 24 54          	mov    0x54(%esp),%edx
6cd4f0af:	eb 09                	jmp    6cd4f0ba <___quorem_D2A+0x14e>
6cd4f0b1:	8d 76 00             	lea    0x0(%esi),%esi
6cd4f0b4:	8b 28                	mov    (%eax),%ebp
6cd4f0b6:	85 ed                	test   %ebp,%ebp
6cd4f0b8:	75 08                	jne    6cd4f0c2 <___quorem_D2A+0x156>
6cd4f0ba:	4a                   	dec    %edx
6cd4f0bb:	83 e8 04             	sub    $0x4,%eax
6cd4f0be:	39 c1                	cmp    %eax,%ecx
6cd4f0c0:	72 f2                	jb     6cd4f0b4 <___quorem_D2A+0x148>
6cd4f0c2:	89 54 24 54          	mov    %edx,0x54(%esp)
6cd4f0c6:	8b 54 24 54          	mov    0x54(%esp),%edx
6cd4f0ca:	8b 84 24 80 00 00 00 	mov    0x80(%esp),%eax
6cd4f0d1:	89 50 10             	mov    %edx,0x10(%eax)
6cd4f0d4:	8b ac 24 84 00 00 00 	mov    0x84(%esp),%ebp
6cd4f0db:	89 6c 24 04          	mov    %ebp,0x4(%esp)
6cd4f0df:	8b 84 24 80 00 00 00 	mov    0x80(%esp),%eax
6cd4f0e6:	89 04 24             	mov    %eax,(%esp)
6cd4f0e9:	e8 72 07 00 00       	call   6cd4f860 <___cmp_D2A>
6cd4f0ee:	85 c0                	test   %eax,%eax
6cd4f0f0:	0f 88 a2 00 00 00    	js     6cd4f198 <___quorem_D2A+0x22c>
6cd4f0f6:	8b 54 24 50          	mov    0x50(%esp),%edx
6cd4f0fa:	42                   	inc    %edx
6cd4f0fb:	89 54 24 5c          	mov    %edx,0x5c(%esp)
6cd4f0ff:	8b 4c 24 58          	mov    0x58(%esp),%ecx
6cd4f103:	31 f6                	xor    %esi,%esi
6cd4f105:	31 ff                	xor    %edi,%edi
6cd4f107:	90                   	nop
6cd4f108:	8b 03                	mov    (%ebx),%eax
6cd4f10a:	31 d2                	xor    %edx,%edx
6cd4f10c:	89 44 24 28          	mov    %eax,0x28(%esp)
6cd4f110:	89 54 24 2c          	mov    %edx,0x2c(%esp)
6cd4f114:	83 c3 04             	add    $0x4,%ebx
6cd4f117:	8b 01                	mov    (%ecx),%eax
6cd4f119:	31 d2                	xor    %edx,%edx
6cd4f11b:	8b 6c 24 28          	mov    0x28(%esp),%ebp
6cd4f11f:	89 6c 24 30          	mov    %ebp,0x30(%esp)
6cd4f123:	c7 44 24 34 00 00 00 	movl   $0x0,0x34(%esp)
6cd4f12a:	00 
6cd4f12b:	2b 44 24 30          	sub    0x30(%esp),%eax
6cd4f12f:	1b 54 24 34          	sbb    0x34(%esp),%edx
6cd4f133:	29 f0                	sub    %esi,%eax
6cd4f135:	19 fa                	sbb    %edi,%edx
6cd4f137:	89 d6                	mov    %edx,%esi
6cd4f139:	83 e6 01             	and    $0x1,%esi
6cd4f13c:	31 ff                	xor    %edi,%edi
6cd4f13e:	89 01                	mov    %eax,(%ecx)
6cd4f140:	83 c1 04             	add    $0x4,%ecx
6cd4f143:	39 5c 24 44          	cmp    %ebx,0x44(%esp)
6cd4f147:	73 bf                	jae    6cd4f108 <___quorem_D2A+0x19c>
6cd4f149:	8b 44 24 54          	mov    0x54(%esp),%eax
6cd4f14d:	83 c0 04             	add    $0x4,%eax
6cd4f150:	8b 94 24 80 00 00 00 	mov    0x80(%esp),%edx
6cd4f157:	8b 7c 82 04          	mov    0x4(%edx,%eax,4),%edi
6cd4f15b:	85 ff                	test   %edi,%edi
6cd4f15d:	75 39                	jne    6cd4f198 <___quorem_D2A+0x22c>
6cd4f15f:	8d 04 82             	lea    (%edx,%eax,4),%eax
6cd4f162:	39 44 24 58          	cmp    %eax,0x58(%esp)
6cd4f166:	73 22                	jae    6cd4f18a <___quorem_D2A+0x21e>
6cd4f168:	8b 30                	mov    (%eax),%esi
6cd4f16a:	85 f6                	test   %esi,%esi
6cd4f16c:	75 1c                	jne    6cd4f18a <___quorem_D2A+0x21e>
6cd4f16e:	8b 4c 24 58          	mov    0x58(%esp),%ecx
6cd4f172:	8b 54 24 54          	mov    0x54(%esp),%edx
6cd4f176:	eb 06                	jmp    6cd4f17e <___quorem_D2A+0x212>
6cd4f178:	8b 18                	mov    (%eax),%ebx
6cd4f17a:	85 db                	test   %ebx,%ebx
6cd4f17c:	75 08                	jne    6cd4f186 <___quorem_D2A+0x21a>
6cd4f17e:	4a                   	dec    %edx
6cd4f17f:	83 e8 04             	sub    $0x4,%eax
6cd4f182:	39 c1                	cmp    %eax,%ecx
6cd4f184:	72 f2                	jb     6cd4f178 <___quorem_D2A+0x20c>
6cd4f186:	89 54 24 54          	mov    %edx,0x54(%esp)
6cd4f18a:	8b 44 24 54          	mov    0x54(%esp),%eax
6cd4f18e:	8b ac 24 80 00 00 00 	mov    0x80(%esp),%ebp
6cd4f195:	89 45 10             	mov    %eax,0x10(%ebp)
6cd4f198:	8b 44 24 5c          	mov    0x5c(%esp),%eax
6cd4f19c:	83 c4 6c             	add    $0x6c,%esp
6cd4f19f:	5b                   	pop    %ebx
6cd4f1a0:	5e                   	pop    %esi
6cd4f1a1:	5f                   	pop    %edi
6cd4f1a2:	5d                   	pop    %ebp
6cd4f1a3:	c3                   	ret
6cd4f1a4:	31 c0                	xor    %eax,%eax
6cd4f1a6:	83 c4 6c             	add    $0x6c,%esp
6cd4f1a9:	5b                   	pop    %ebx
6cd4f1aa:	5e                   	pop    %esi
6cd4f1ab:	5f                   	pop    %edi
6cd4f1ac:	5d                   	pop    %ebp
6cd4f1ad:	c3                   	ret
6cd4f1ae:	90                   	nop
6cd4f1af:	90                   	nop
6cd4f1b0:	53                   	push   %ebx
6cd4f1b1:	83 ec 18             	sub    $0x18,%esp
6cd4f1b4:	89 c3                	mov    %eax,%ebx
6cd4f1b6:	a1 44 51 d5 6c       	mov    0x6cd55144,%eax
6cd4f1bb:	83 f8 02             	cmp    $0x2,%eax
6cd4f1be:	74 74                	je     6cd4f234 <___quorem_D2A+0x2c8>
6cd4f1c0:	85 c0                	test   %eax,%eax
6cd4f1c2:	75 16                	jne    6cd4f1da <___quorem_D2A+0x26e>
6cd4f1c4:	eb 23                	jmp    6cd4f1e9 <___quorem_D2A+0x27d>
6cd4f1c6:	66 90                	xchg   %ax,%ax
6cd4f1c8:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
6cd4f1cf:	e8 ec 0c 00 00       	call   6cd4fec0 <_Sleep@4>
6cd4f1d4:	52                   	push   %edx
6cd4f1d5:	a1 44 51 d5 6c       	mov    0x6cd55144,%eax
6cd4f1da:	83 f8 01             	cmp    $0x1,%eax
6cd4f1dd:	74 e9                	je     6cd4f1c8 <___quorem_D2A+0x25c>
6cd4f1df:	83 f8 02             	cmp    $0x2,%eax
6cd4f1e2:	74 50                	je     6cd4f234 <___quorem_D2A+0x2c8>
6cd4f1e4:	83 c4 18             	add    $0x18,%esp
6cd4f1e7:	5b                   	pop    %ebx
6cd4f1e8:	c3                   	ret
6cd4f1e9:	c7 44 24 04 01 00 00 	movl   $0x1,0x4(%esp)
6cd4f1f0:	00 
6cd4f1f1:	c7 04 24 44 51 d5 6c 	movl   $0x6cd55144,(%esp)
6cd4f1f8:	e8 cb 0c 00 00       	call   6cd4fec8 <_InterlockedExchange@8>
6cd4f1fd:	83 ec 08             	sub    $0x8,%esp
6cd4f200:	85 c0                	test   %eax,%eax
6cd4f202:	75 48                	jne    6cd4f24c <___quorem_D2A+0x2e0>
6cd4f204:	c7 04 24 60 51 d5 6c 	movl   $0x6cd55160,(%esp)
6cd4f20b:	e8 90 0c 00 00       	call   6cd4fea0 <_InitializeCriticalSection@4>
6cd4f210:	50                   	push   %eax
6cd4f211:	c7 04 24 78 51 d5 6c 	movl   $0x6cd55178,(%esp)
6cd4f218:	e8 83 0c 00 00       	call   6cd4fea0 <_InitializeCriticalSection@4>
6cd4f21d:	51                   	push   %ecx
6cd4f21e:	c7 04 24 60 f2 d4 6c 	movl   $0x6cd4f260,(%esp)
6cd4f225:	e8 0e 1f ff ff       	call   6cd41138 <_atexit>
6cd4f22a:	c7 05 44 51 d5 6c 02 	movl   $0x2,0x6cd55144
6cd4f231:	00 00 00 
6cd4f234:	8d 04 5b             	lea    (%ebx,%ebx,2),%eax
6cd4f237:	8d 04 c5 60 51 d5 6c 	lea    0x6cd55160(,%eax,8),%eax
6cd4f23e:	89 04 24             	mov    %eax,(%esp)
6cd4f241:	e8 32 0c 00 00       	call   6cd4fe78 <_EnterCriticalSection@4>
6cd4f246:	50                   	push   %eax
6cd4f247:	83 c4 18             	add    $0x18,%esp
6cd4f24a:	5b                   	pop    %ebx
6cd4f24b:	c3                   	ret
6cd4f24c:	83 f8 02             	cmp    $0x2,%eax
6cd4f24f:	75 84                	jne    6cd4f1d5 <___quorem_D2A+0x269>
6cd4f251:	c7 05 44 51 d5 6c 02 	movl   $0x2,0x6cd55144
6cd4f258:	00 00 00 
6cd4f25b:	eb d7                	jmp    6cd4f234 <___quorem_D2A+0x2c8>
6cd4f25d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4f260:	83 ec 1c             	sub    $0x1c,%esp
6cd4f263:	c7 44 24 04 03 00 00 	movl   $0x3,0x4(%esp)
6cd4f26a:	00 
6cd4f26b:	c7 04 24 44 51 d5 6c 	movl   $0x6cd55144,(%esp)
6cd4f272:	e8 51 0c 00 00       	call   6cd4fec8 <_InterlockedExchange@8>
6cd4f277:	83 ec 08             	sub    $0x8,%esp
6cd4f27a:	83 f8 02             	cmp    $0x2,%eax
6cd4f27d:	75 1a                	jne    6cd4f299 <___quorem_D2A+0x32d>
6cd4f27f:	c7 04 24 60 51 d5 6c 	movl   $0x6cd55160,(%esp)
6cd4f286:	e8 0d 0c 00 00       	call   6cd4fe98 <_DeleteCriticalSection@4>
6cd4f28b:	51                   	push   %ecx
6cd4f28c:	c7 04 24 78 51 d5 6c 	movl   $0x6cd55178,(%esp)
6cd4f293:	e8 00 0c 00 00       	call   6cd4fe98 <_DeleteCriticalSection@4>
6cd4f298:	52                   	push   %edx
6cd4f299:	83 c4 1c             	add    $0x1c,%esp
6cd4f29c:	c3                   	ret
6cd4f29d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4f2a0:	83 ec 1c             	sub    $0x1c,%esp
6cd4f2a3:	83 3d 44 51 d5 6c 02 	cmpl   $0x2,0x6cd55144
6cd4f2aa:	74 04                	je     6cd4f2b0 <___quorem_D2A+0x344>
6cd4f2ac:	83 c4 1c             	add    $0x1c,%esp
6cd4f2af:	c3                   	ret
6cd4f2b0:	8d 04 40             	lea    (%eax,%eax,2),%eax
6cd4f2b3:	8d 04 c5 60 51 d5 6c 	lea    0x6cd55160(,%eax,8),%eax
6cd4f2ba:	89 04 24             	mov    %eax,(%esp)
6cd4f2bd:	e8 ce 0b 00 00       	call   6cd4fe90 <_LeaveCriticalSection@4>
6cd4f2c2:	50                   	push   %eax
6cd4f2c3:	83 c4 1c             	add    $0x1c,%esp
6cd4f2c6:	c3                   	ret
6cd4f2c7:	90                   	nop

6cd4f2c8 <___Balloc_D2A>:
6cd4f2c8:	57                   	push   %edi
6cd4f2c9:	56                   	push   %esi
6cd4f2ca:	53                   	push   %ebx
6cd4f2cb:	83 ec 10             	sub    $0x10,%esp
6cd4f2ce:	8b 7c 24 20          	mov    0x20(%esp),%edi
6cd4f2d2:	31 c0                	xor    %eax,%eax
6cd4f2d4:	e8 d7 fe ff ff       	call   6cd4f1b0 <___quorem_D2A+0x244>
6cd4f2d9:	83 ff 09             	cmp    $0x9,%edi
6cd4f2dc:	7f 16                	jg     6cd4f2f4 <___Balloc_D2A+0x2c>
6cd4f2de:	8b 34 bd a0 51 d5 6c 	mov    0x6cd551a0(,%edi,4),%esi
6cd4f2e5:	85 f6                	test   %esi,%esi
6cd4f2e7:	74 53                	je     6cd4f33c <___Balloc_D2A+0x74>
6cd4f2e9:	8b 06                	mov    (%esi),%eax
6cd4f2eb:	89 04 bd a0 51 d5 6c 	mov    %eax,0x6cd551a0(,%edi,4)
6cd4f2f2:	eb 2a                	jmp    6cd4f31e <___Balloc_D2A+0x56>
6cd4f2f4:	bb 01 00 00 00       	mov    $0x1,%ebx
6cd4f2f9:	89 f9                	mov    %edi,%ecx
6cd4f2fb:	d3 e3                	shl    %cl,%ebx
6cd4f2fd:	8d 04 9d 1b 00 00 00 	lea    0x1b(,%ebx,4),%eax
6cd4f304:	c1 e8 03             	shr    $0x3,%eax
6cd4f307:	c1 e0 03             	shl    $0x3,%eax
6cd4f30a:	89 04 24             	mov    %eax,(%esp)
6cd4f30d:	e8 5a 0a 00 00       	call   6cd4fd6c <_malloc>
6cd4f312:	89 c6                	mov    %eax,%esi
6cd4f314:	85 c0                	test   %eax,%eax
6cd4f316:	74 1b                	je     6cd4f333 <___Balloc_D2A+0x6b>
6cd4f318:	89 7e 04             	mov    %edi,0x4(%esi)
6cd4f31b:	89 5e 08             	mov    %ebx,0x8(%esi)
6cd4f31e:	31 c0                	xor    %eax,%eax
6cd4f320:	e8 7b ff ff ff       	call   6cd4f2a0 <___quorem_D2A+0x334>
6cd4f325:	c7 46 10 00 00 00 00 	movl   $0x0,0x10(%esi)
6cd4f32c:	c7 46 0c 00 00 00 00 	movl   $0x0,0xc(%esi)
6cd4f333:	89 f0                	mov    %esi,%eax
6cd4f335:	83 c4 10             	add    $0x10,%esp
6cd4f338:	5b                   	pop    %ebx
6cd4f339:	5e                   	pop    %esi
6cd4f33a:	5f                   	pop    %edi
6cd4f33b:	c3                   	ret
6cd4f33c:	bb 01 00 00 00       	mov    $0x1,%ebx
6cd4f341:	89 f9                	mov    %edi,%ecx
6cd4f343:	d3 e3                	shl    %cl,%ebx
6cd4f345:	8d 04 9d 1b 00 00 00 	lea    0x1b(,%ebx,4),%eax
6cd4f34c:	c1 e8 03             	shr    $0x3,%eax
6cd4f34f:	8b 35 fc 10 d5 6c    	mov    0x6cd510fc,%esi
6cd4f355:	89 f2                	mov    %esi,%edx
6cd4f357:	81 ea e0 51 d5 6c    	sub    $0x6cd551e0,%edx
6cd4f35d:	c1 fa 03             	sar    $0x3,%edx
6cd4f360:	8d 14 10             	lea    (%eax,%edx,1),%edx
6cd4f363:	81 fa 20 01 00 00    	cmp    $0x120,%edx
6cd4f369:	77 9c                	ja     6cd4f307 <___Balloc_D2A+0x3f>
6cd4f36b:	8d 04 c6             	lea    (%esi,%eax,8),%eax
6cd4f36e:	a3 fc 10 d5 6c       	mov    %eax,0x6cd510fc
6cd4f373:	eb a3                	jmp    6cd4f318 <___Balloc_D2A+0x50>
6cd4f375:	8d 76 00             	lea    0x0(%esi),%esi

6cd4f378 <___Bfree_D2A>:
6cd4f378:	53                   	push   %ebx
6cd4f379:	83 ec 08             	sub    $0x8,%esp
6cd4f37c:	8b 5c 24 10          	mov    0x10(%esp),%ebx
6cd4f380:	85 db                	test   %ebx,%ebx
6cd4f382:	74 38                	je     6cd4f3bc <___Bfree_D2A+0x44>
6cd4f384:	83 7b 04 09          	cmpl   $0x9,0x4(%ebx)
6cd4f388:	7f 26                	jg     6cd4f3b0 <___Bfree_D2A+0x38>
6cd4f38a:	31 c0                	xor    %eax,%eax
6cd4f38c:	e8 1f fe ff ff       	call   6cd4f1b0 <___quorem_D2A+0x244>
6cd4f391:	8b 43 04             	mov    0x4(%ebx),%eax
6cd4f394:	8b 14 85 a0 51 d5 6c 	mov    0x6cd551a0(,%eax,4),%edx
6cd4f39b:	89 13                	mov    %edx,(%ebx)
6cd4f39d:	89 1c 85 a0 51 d5 6c 	mov    %ebx,0x6cd551a0(,%eax,4)
6cd4f3a4:	31 c0                	xor    %eax,%eax
6cd4f3a6:	83 c4 08             	add    $0x8,%esp
6cd4f3a9:	5b                   	pop    %ebx
6cd4f3aa:	e9 f1 fe ff ff       	jmp    6cd4f2a0 <___quorem_D2A+0x334>
6cd4f3af:	90                   	nop
6cd4f3b0:	83 c4 08             	add    $0x8,%esp
6cd4f3b3:	5b                   	pop    %ebx
6cd4f3b4:	e9 a3 09 00 00       	jmp    6cd4fd5c <_free>
6cd4f3b9:	8d 76 00             	lea    0x0(%esi),%esi
6cd4f3bc:	83 c4 08             	add    $0x8,%esp
6cd4f3bf:	5b                   	pop    %ebx
6cd4f3c0:	c3                   	ret
6cd4f3c1:	8d 76 00             	lea    0x0(%esi),%esi

6cd4f3c4 <___multadd_D2A>:
6cd4f3c4:	55                   	push   %ebp
6cd4f3c5:	57                   	push   %edi
6cd4f3c6:	56                   	push   %esi
6cd4f3c7:	53                   	push   %ebx
6cd4f3c8:	83 ec 3c             	sub    $0x3c,%esp
6cd4f3cb:	8b 44 24 50          	mov    0x50(%esp),%eax
6cd4f3cf:	8b 40 10             	mov    0x10(%eax),%eax
6cd4f3d2:	89 44 24 24          	mov    %eax,0x24(%esp)
6cd4f3d6:	8b 5c 24 50          	mov    0x50(%esp),%ebx
6cd4f3da:	83 c3 14             	add    $0x14,%ebx
6cd4f3dd:	8b 44 24 58          	mov    0x58(%esp),%eax
6cd4f3e1:	89 44 24 28          	mov    %eax,0x28(%esp)
6cd4f3e5:	99                   	cltd
6cd4f3e6:	89 54 24 2c          	mov    %edx,0x2c(%esp)
6cd4f3ea:	8b 7c 24 54          	mov    0x54(%esp),%edi
6cd4f3ee:	89 fd                	mov    %edi,%ebp
6cd4f3f0:	c1 fd 1f             	sar    $0x1f,%ebp
6cd4f3f3:	31 c9                	xor    %ecx,%ecx
6cd4f3f5:	89 7c 24 18          	mov    %edi,0x18(%esp)
6cd4f3f9:	89 6c 24 1c          	mov    %ebp,0x1c(%esp)
6cd4f3fd:	8b 74 24 28          	mov    0x28(%esp),%esi
6cd4f401:	8b 7c 24 2c          	mov    0x2c(%esp),%edi
6cd4f405:	8d 76 00             	lea    0x0(%esi),%esi
6cd4f408:	8b 04 8b             	mov    (%ebx,%ecx,4),%eax
6cd4f40b:	8b 6c 24 1c          	mov    0x1c(%esp),%ebp
6cd4f40f:	0f af e8             	imul   %eax,%ebp
6cd4f412:	f7 64 24 18          	mull   0x18(%esp)
6cd4f416:	8d 54 15 00          	lea    0x0(%ebp,%edx,1),%edx
6cd4f41a:	01 f0                	add    %esi,%eax
6cd4f41c:	11 fa                	adc    %edi,%edx
6cd4f41e:	89 c6                	mov    %eax,%esi
6cd4f420:	89 d7                	mov    %edx,%edi
6cd4f422:	89 fe                	mov    %edi,%esi
6cd4f424:	31 ff                	xor    %edi,%edi
6cd4f426:	89 04 8b             	mov    %eax,(%ebx,%ecx,4)
6cd4f429:	41                   	inc    %ecx
6cd4f42a:	39 4c 24 24          	cmp    %ecx,0x24(%esp)
6cd4f42e:	7f d8                	jg     6cd4f408 <___multadd_D2A+0x44>
6cd4f430:	89 74 24 28          	mov    %esi,0x28(%esp)
6cd4f434:	89 7c 24 2c          	mov    %edi,0x2c(%esp)
6cd4f438:	8b 4c 24 2c          	mov    0x2c(%esp),%ecx
6cd4f43c:	0b 4c 24 28          	or     0x28(%esp),%ecx
6cd4f440:	74 23                	je     6cd4f465 <___multadd_D2A+0xa1>
6cd4f442:	8b 44 24 24          	mov    0x24(%esp),%eax
6cd4f446:	8b 5c 24 50          	mov    0x50(%esp),%ebx
6cd4f44a:	3b 43 08             	cmp    0x8(%ebx),%eax
6cd4f44d:	7d 22                	jge    6cd4f471 <___multadd_D2A+0xad>
6cd4f44f:	8b 5c 24 28          	mov    0x28(%esp),%ebx
6cd4f453:	8b 54 24 24          	mov    0x24(%esp),%edx
6cd4f457:	8b 4c 24 50          	mov    0x50(%esp),%ecx
6cd4f45b:	89 5c 91 14          	mov    %ebx,0x14(%ecx,%edx,4)
6cd4f45f:	89 d0                	mov    %edx,%eax
6cd4f461:	40                   	inc    %eax
6cd4f462:	89 41 10             	mov    %eax,0x10(%ecx)
6cd4f465:	8b 44 24 50          	mov    0x50(%esp),%eax
6cd4f469:	83 c4 3c             	add    $0x3c,%esp
6cd4f46c:	5b                   	pop    %ebx
6cd4f46d:	5e                   	pop    %esi
6cd4f46e:	5f                   	pop    %edi
6cd4f46f:	5d                   	pop    %ebp
6cd4f470:	c3                   	ret
6cd4f471:	8b 43 04             	mov    0x4(%ebx),%eax
6cd4f474:	40                   	inc    %eax
6cd4f475:	89 04 24             	mov    %eax,(%esp)
6cd4f478:	e8 4b fe ff ff       	call   6cd4f2c8 <___Balloc_D2A>
6cd4f47d:	85 c0                	test   %eax,%eax
6cd4f47f:	74 2c                	je     6cd4f4ad <___multadd_D2A+0xe9>
6cd4f481:	8d 50 0c             	lea    0xc(%eax),%edx
6cd4f484:	8b 4b 10             	mov    0x10(%ebx),%ecx
6cd4f487:	8d 0c 8d 08 00 00 00 	lea    0x8(,%ecx,4),%ecx
6cd4f48e:	89 de                	mov    %ebx,%esi
6cd4f490:	83 c6 0c             	add    $0xc,%esi
6cd4f493:	89 d7                	mov    %edx,%edi
6cd4f495:	f3 a4                	rep movsb %ds:(%esi),%es:(%edi)
6cd4f497:	89 1c 24             	mov    %ebx,(%esp)
6cd4f49a:	89 44 24 14          	mov    %eax,0x14(%esp)
6cd4f49e:	e8 d5 fe ff ff       	call   6cd4f378 <___Bfree_D2A>
6cd4f4a3:	8b 44 24 14          	mov    0x14(%esp),%eax
6cd4f4a7:	89 44 24 50          	mov    %eax,0x50(%esp)
6cd4f4ab:	eb a2                	jmp    6cd4f44f <___multadd_D2A+0x8b>
6cd4f4ad:	c7 44 24 50 00 00 00 	movl   $0x0,0x50(%esp)
6cd4f4b4:	00 
6cd4f4b5:	eb ae                	jmp    6cd4f465 <___multadd_D2A+0xa1>
6cd4f4b7:	90                   	nop

6cd4f4b8 <___i2b_D2A>:
6cd4f4b8:	83 ec 1c             	sub    $0x1c,%esp
6cd4f4bb:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
6cd4f4c2:	e8 01 fe ff ff       	call   6cd4f2c8 <___Balloc_D2A>
6cd4f4c7:	85 c0                	test   %eax,%eax
6cd4f4c9:	74 0e                	je     6cd4f4d9 <___i2b_D2A+0x21>
6cd4f4cb:	8b 54 24 20          	mov    0x20(%esp),%edx
6cd4f4cf:	89 50 14             	mov    %edx,0x14(%eax)
6cd4f4d2:	c7 40 10 01 00 00 00 	movl   $0x1,0x10(%eax)
6cd4f4d9:	83 c4 1c             	add    $0x1c,%esp
6cd4f4dc:	c3                   	ret
6cd4f4dd:	8d 76 00             	lea    0x0(%esi),%esi

6cd4f4e0 <___mult_D2A>:
6cd4f4e0:	55                   	push   %ebp
6cd4f4e1:	57                   	push   %edi
6cd4f4e2:	56                   	push   %esi
6cd4f4e3:	53                   	push   %ebx
6cd4f4e4:	83 ec 5c             	sub    $0x5c,%esp
6cd4f4e7:	8b 74 24 70          	mov    0x70(%esp),%esi
6cd4f4eb:	8b 7c 24 74          	mov    0x74(%esp),%edi
6cd4f4ef:	8b 6e 10             	mov    0x10(%esi),%ebp
6cd4f4f2:	8b 5f 10             	mov    0x10(%edi),%ebx
6cd4f4f5:	39 dd                	cmp    %ebx,%ebp
6cd4f4f7:	7d 0c                	jge    6cd4f505 <___mult_D2A+0x25>
6cd4f4f9:	89 e8                	mov    %ebp,%eax
6cd4f4fb:	89 dd                	mov    %ebx,%ebp
6cd4f4fd:	89 c3                	mov    %eax,%ebx
6cd4f4ff:	89 f0                	mov    %esi,%eax
6cd4f501:	89 fe                	mov    %edi,%esi
6cd4f503:	89 c7                	mov    %eax,%edi
6cd4f505:	8b 46 04             	mov    0x4(%esi),%eax
6cd4f508:	8d 54 1d 00          	lea    0x0(%ebp,%ebx,1),%edx
6cd4f50c:	89 54 24 40          	mov    %edx,0x40(%esp)
6cd4f510:	3b 56 08             	cmp    0x8(%esi),%edx
6cd4f513:	7e 01                	jle    6cd4f516 <___mult_D2A+0x36>
6cd4f515:	40                   	inc    %eax
6cd4f516:	89 04 24             	mov    %eax,(%esp)
6cd4f519:	e8 aa fd ff ff       	call   6cd4f2c8 <___Balloc_D2A>
6cd4f51e:	89 44 24 44          	mov    %eax,0x44(%esp)
6cd4f522:	85 c0                	test   %eax,%eax
6cd4f524:	0f 84 1f 01 00 00    	je     6cd4f649 <___mult_D2A+0x169>
6cd4f52a:	89 c2                	mov    %eax,%edx
6cd4f52c:	83 c2 14             	add    $0x14,%edx
6cd4f52f:	8b 4c 24 40          	mov    0x40(%esp),%ecx
6cd4f533:	8d 4c 88 14          	lea    0x14(%eax,%ecx,4),%ecx
6cd4f537:	89 4c 24 4c          	mov    %ecx,0x4c(%esp)
6cd4f53b:	39 ca                	cmp    %ecx,%edx
6cd4f53d:	73 12                	jae    6cd4f551 <___mult_D2A+0x71>
6cd4f53f:	89 d0                	mov    %edx,%eax
6cd4f541:	8d 76 00             	lea    0x0(%esi),%esi
6cd4f544:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
6cd4f54a:	83 c0 04             	add    $0x4,%eax
6cd4f54d:	39 c1                	cmp    %eax,%ecx
6cd4f54f:	77 f3                	ja     6cd4f544 <___mult_D2A+0x64>
6cd4f551:	8d 46 14             	lea    0x14(%esi),%eax
6cd4f554:	89 44 24 48          	mov    %eax,0x48(%esp)
6cd4f558:	8d 74 ae 14          	lea    0x14(%esi,%ebp,4),%esi
6cd4f55c:	89 74 24 34          	mov    %esi,0x34(%esp)
6cd4f560:	8d 4f 14             	lea    0x14(%edi),%ecx
6cd4f563:	89 4c 24 30          	mov    %ecx,0x30(%esp)
6cd4f567:	8d 7c 9f 14          	lea    0x14(%edi,%ebx,4),%edi
6cd4f56b:	89 7c 24 3c          	mov    %edi,0x3c(%esp)
6cd4f56f:	39 f9                	cmp    %edi,%ecx
6cd4f571:	0f 83 95 00 00 00    	jae    6cd4f60c <___mult_D2A+0x12c>
6cd4f577:	89 54 24 38          	mov    %edx,0x38(%esp)
6cd4f57b:	90                   	nop
6cd4f57c:	8b 44 24 30          	mov    0x30(%esp),%eax
6cd4f580:	8b 28                	mov    (%eax),%ebp
6cd4f582:	83 c0 04             	add    $0x4,%eax
6cd4f585:	89 44 24 30          	mov    %eax,0x30(%esp)
6cd4f589:	85 ed                	test   %ebp,%ebp
6cd4f58b:	74 6b                	je     6cd4f5f8 <___mult_D2A+0x118>
6cd4f58d:	8b 4c 24 38          	mov    0x38(%esp),%ecx
6cd4f591:	8b 5c 24 48          	mov    0x48(%esp),%ebx
6cd4f595:	c7 44 24 28 00 00 00 	movl   $0x0,0x28(%esp)
6cd4f59c:	00 
6cd4f59d:	c7 44 24 2c 00 00 00 	movl   $0x0,0x2c(%esp)
6cd4f5a4:	00 
6cd4f5a5:	8d 76 00             	lea    0x0(%esi),%esi
6cd4f5a8:	89 e8                	mov    %ebp,%eax
6cd4f5aa:	f7 23                	mull   (%ebx)
6cd4f5ac:	89 44 24 18          	mov    %eax,0x18(%esp)
6cd4f5b0:	89 54 24 1c          	mov    %edx,0x1c(%esp)
6cd4f5b4:	8b 31                	mov    (%ecx),%esi
6cd4f5b6:	31 ff                	xor    %edi,%edi
6cd4f5b8:	01 74 24 18          	add    %esi,0x18(%esp)
6cd4f5bc:	11 7c 24 1c          	adc    %edi,0x1c(%esp)
6cd4f5c0:	8b 44 24 28          	mov    0x28(%esp),%eax
6cd4f5c4:	8b 54 24 2c          	mov    0x2c(%esp),%edx
6cd4f5c8:	01 44 24 18          	add    %eax,0x18(%esp)
6cd4f5cc:	11 54 24 1c          	adc    %edx,0x1c(%esp)
6cd4f5d0:	83 c3 04             	add    $0x4,%ebx
6cd4f5d3:	8b 44 24 18          	mov    0x18(%esp),%eax
6cd4f5d7:	8b 54 24 1c          	mov    0x1c(%esp),%edx
6cd4f5db:	89 d0                	mov    %edx,%eax
6cd4f5dd:	31 d2                	xor    %edx,%edx
6cd4f5df:	89 44 24 28          	mov    %eax,0x28(%esp)
6cd4f5e3:	89 54 24 2c          	mov    %edx,0x2c(%esp)
6cd4f5e7:	8b 54 24 18          	mov    0x18(%esp),%edx
6cd4f5eb:	89 11                	mov    %edx,(%ecx)
6cd4f5ed:	83 c1 04             	add    $0x4,%ecx
6cd4f5f0:	39 5c 24 34          	cmp    %ebx,0x34(%esp)
6cd4f5f4:	77 b2                	ja     6cd4f5a8 <___mult_D2A+0xc8>
6cd4f5f6:	89 01                	mov    %eax,(%ecx)
6cd4f5f8:	8b 4c 24 30          	mov    0x30(%esp),%ecx
6cd4f5fc:	39 4c 24 3c          	cmp    %ecx,0x3c(%esp)
6cd4f600:	76 0a                	jbe    6cd4f60c <___mult_D2A+0x12c>
6cd4f602:	83 44 24 38 04       	addl   $0x4,0x38(%esp)
6cd4f607:	e9 70 ff ff ff       	jmp    6cd4f57c <___mult_D2A+0x9c>
6cd4f60c:	8b 74 24 40          	mov    0x40(%esp),%esi
6cd4f610:	85 f6                	test   %esi,%esi
6cd4f612:	7e 2a                	jle    6cd4f63e <___mult_D2A+0x15e>
6cd4f614:	8b 44 24 4c          	mov    0x4c(%esp),%eax
6cd4f618:	83 e8 04             	sub    $0x4,%eax
6cd4f61b:	8b 54 24 4c          	mov    0x4c(%esp),%edx
6cd4f61f:	8b 5a fc             	mov    -0x4(%edx),%ebx
6cd4f622:	85 db                	test   %ebx,%ebx
6cd4f624:	75 18                	jne    6cd4f63e <___mult_D2A+0x15e>
6cd4f626:	8b 54 24 40          	mov    0x40(%esp),%edx
6cd4f62a:	eb 09                	jmp    6cd4f635 <___mult_D2A+0x155>
6cd4f62c:	83 e8 04             	sub    $0x4,%eax
6cd4f62f:	8b 08                	mov    (%eax),%ecx
6cd4f631:	85 c9                	test   %ecx,%ecx
6cd4f633:	75 05                	jne    6cd4f63a <___mult_D2A+0x15a>
6cd4f635:	4a                   	dec    %edx
6cd4f636:	85 d2                	test   %edx,%edx
6cd4f638:	7f f2                	jg     6cd4f62c <___mult_D2A+0x14c>
6cd4f63a:	89 54 24 40          	mov    %edx,0x40(%esp)
6cd4f63e:	8b 44 24 40          	mov    0x40(%esp),%eax
6cd4f642:	8b 4c 24 44          	mov    0x44(%esp),%ecx
6cd4f646:	89 41 10             	mov    %eax,0x10(%ecx)
6cd4f649:	8b 44 24 44          	mov    0x44(%esp),%eax
6cd4f64d:	83 c4 5c             	add    $0x5c,%esp
6cd4f650:	5b                   	pop    %ebx
6cd4f651:	5e                   	pop    %esi
6cd4f652:	5f                   	pop    %edi
6cd4f653:	5d                   	pop    %ebp
6cd4f654:	c3                   	ret
6cd4f655:	8d 76 00             	lea    0x0(%esi),%esi

6cd4f658 <___pow5mult_D2A>:
6cd4f658:	55                   	push   %ebp
6cd4f659:	57                   	push   %edi
6cd4f65a:	56                   	push   %esi
6cd4f65b:	53                   	push   %ebx
6cd4f65c:	83 ec 1c             	sub    $0x1c,%esp
6cd4f65f:	8b 7c 24 30          	mov    0x30(%esp),%edi
6cd4f663:	8b 5c 24 34          	mov    0x34(%esp),%ebx
6cd4f667:	89 d8                	mov    %ebx,%eax
6cd4f669:	83 e0 03             	and    $0x3,%eax
6cd4f66c:	75 74                	jne    6cd4f6e2 <___pow5mult_D2A+0x8a>
6cd4f66e:	c1 fb 02             	sar    $0x2,%ebx
6cd4f671:	74 65                	je     6cd4f6d8 <___pow5mult_D2A+0x80>
6cd4f673:	8b 35 40 51 d5 6c    	mov    0x6cd55140,%esi
6cd4f679:	85 f6                	test   %esi,%esi
6cd4f67b:	75 09                	jne    6cd4f686 <___pow5mult_D2A+0x2e>
6cd4f67d:	e9 87 00 00 00       	jmp    6cd4f709 <___pow5mult_D2A+0xb1>
6cd4f682:	66 90                	xchg   %ax,%ax
6cd4f684:	89 c6                	mov    %eax,%esi
6cd4f686:	f6 c3 01             	test   $0x1,%bl
6cd4f689:	75 2d                	jne    6cd4f6b8 <___pow5mult_D2A+0x60>
6cd4f68b:	d1 fb                	sar    %ebx
6cd4f68d:	74 49                	je     6cd4f6d8 <___pow5mult_D2A+0x80>
6cd4f68f:	8b 06                	mov    (%esi),%eax
6cd4f691:	85 c0                	test   %eax,%eax
6cd4f693:	75 ef                	jne    6cd4f684 <___pow5mult_D2A+0x2c>
6cd4f695:	b0 01                	mov    $0x1,%al
6cd4f697:	e8 14 fb ff ff       	call   6cd4f1b0 <___quorem_D2A+0x244>
6cd4f69c:	8b 2e                	mov    (%esi),%ebp
6cd4f69e:	85 ed                	test   %ebp,%ebp
6cd4f6a0:	0f 84 8a 00 00 00    	je     6cd4f730 <___pow5mult_D2A+0xd8>
6cd4f6a6:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4f6ab:	e8 f0 fb ff ff       	call   6cd4f2a0 <___quorem_D2A+0x334>
6cd4f6b0:	89 ee                	mov    %ebp,%esi
6cd4f6b2:	f6 c3 01             	test   $0x1,%bl
6cd4f6b5:	74 d4                	je     6cd4f68b <___pow5mult_D2A+0x33>
6cd4f6b7:	90                   	nop
6cd4f6b8:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4f6bc:	89 3c 24             	mov    %edi,(%esp)
6cd4f6bf:	e8 1c fe ff ff       	call   6cd4f4e0 <___mult_D2A>
6cd4f6c4:	89 c5                	mov    %eax,%ebp
6cd4f6c6:	85 c0                	test   %eax,%eax
6cd4f6c8:	74 62                	je     6cd4f72c <___pow5mult_D2A+0xd4>
6cd4f6ca:	89 3c 24             	mov    %edi,(%esp)
6cd4f6cd:	e8 a6 fc ff ff       	call   6cd4f378 <___Bfree_D2A>
6cd4f6d2:	89 ef                	mov    %ebp,%edi
6cd4f6d4:	d1 fb                	sar    %ebx
6cd4f6d6:	75 b7                	jne    6cd4f68f <___pow5mult_D2A+0x37>
6cd4f6d8:	89 f8                	mov    %edi,%eax
6cd4f6da:	83 c4 1c             	add    $0x1c,%esp
6cd4f6dd:	5b                   	pop    %ebx
6cd4f6de:	5e                   	pop    %esi
6cd4f6df:	5f                   	pop    %edi
6cd4f6e0:	5d                   	pop    %ebp
6cd4f6e1:	c3                   	ret
6cd4f6e2:	c7 44 24 08 00 00 00 	movl   $0x0,0x8(%esp)
6cd4f6e9:	00 
6cd4f6ea:	8b 04 85 d4 4a d5 6c 	mov    0x6cd54ad4(,%eax,4),%eax
6cd4f6f1:	89 44 24 04          	mov    %eax,0x4(%esp)
6cd4f6f5:	89 3c 24             	mov    %edi,(%esp)
6cd4f6f8:	e8 c7 fc ff ff       	call   6cd4f3c4 <___multadd_D2A>
6cd4f6fd:	89 c7                	mov    %eax,%edi
6cd4f6ff:	85 c0                	test   %eax,%eax
6cd4f701:	0f 85 67 ff ff ff    	jne    6cd4f66e <___pow5mult_D2A+0x16>
6cd4f707:	eb cf                	jmp    6cd4f6d8 <___pow5mult_D2A+0x80>
6cd4f709:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4f70e:	e8 9d fa ff ff       	call   6cd4f1b0 <___quorem_D2A+0x244>
6cd4f713:	8b 35 40 51 d5 6c    	mov    0x6cd55140,%esi
6cd4f719:	85 f6                	test   %esi,%esi
6cd4f71b:	74 32                	je     6cd4f74f <___pow5mult_D2A+0xf7>
6cd4f71d:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4f722:	e8 79 fb ff ff       	call   6cd4f2a0 <___quorem_D2A+0x334>
6cd4f727:	e9 5a ff ff ff       	jmp    6cd4f686 <___pow5mult_D2A+0x2e>
6cd4f72c:	31 ff                	xor    %edi,%edi
6cd4f72e:	eb a8                	jmp    6cd4f6d8 <___pow5mult_D2A+0x80>
6cd4f730:	89 74 24 04          	mov    %esi,0x4(%esp)
6cd4f734:	89 34 24             	mov    %esi,(%esp)
6cd4f737:	e8 a4 fd ff ff       	call   6cd4f4e0 <___mult_D2A>
6cd4f73c:	89 c5                	mov    %eax,%ebp
6cd4f73e:	89 06                	mov    %eax,(%esi)
6cd4f740:	85 c0                	test   %eax,%eax
6cd4f742:	74 e8                	je     6cd4f72c <___pow5mult_D2A+0xd4>
6cd4f744:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
6cd4f74a:	e9 57 ff ff ff       	jmp    6cd4f6a6 <___pow5mult_D2A+0x4e>
6cd4f74f:	c7 04 24 71 02 00 00 	movl   $0x271,(%esp)
6cd4f756:	e8 5d fd ff ff       	call   6cd4f4b8 <___i2b_D2A>
6cd4f75b:	89 c6                	mov    %eax,%esi
6cd4f75d:	a3 40 51 d5 6c       	mov    %eax,0x6cd55140
6cd4f762:	85 c0                	test   %eax,%eax
6cd4f764:	74 c6                	je     6cd4f72c <___pow5mult_D2A+0xd4>
6cd4f766:	c7 00 00 00 00 00    	movl   $0x0,(%eax)
6cd4f76c:	eb af                	jmp    6cd4f71d <___pow5mult_D2A+0xc5>
6cd4f76e:	66 90                	xchg   %ax,%ax

6cd4f770 <___lshift_D2A>:
6cd4f770:	55                   	push   %ebp
6cd4f771:	57                   	push   %edi
6cd4f772:	56                   	push   %esi
6cd4f773:	53                   	push   %ebx
6cd4f774:	83 ec 2c             	sub    $0x2c,%esp
6cd4f777:	8b 5c 24 40          	mov    0x40(%esp),%ebx
6cd4f77b:	8b 7c 24 44          	mov    0x44(%esp),%edi
6cd4f77f:	89 fe                	mov    %edi,%esi
6cd4f781:	c1 fe 05             	sar    $0x5,%esi
6cd4f784:	8b 53 04             	mov    0x4(%ebx),%edx
6cd4f787:	8b 43 10             	mov    0x10(%ebx),%eax
6cd4f78a:	8d 6c 06 01          	lea    0x1(%esi,%eax,1),%ebp
6cd4f78e:	8b 43 08             	mov    0x8(%ebx),%eax
6cd4f791:	39 c5                	cmp    %eax,%ebp
6cd4f793:	7e 0a                	jle    6cd4f79f <___lshift_D2A+0x2f>
6cd4f795:	8d 76 00             	lea    0x0(%esi),%esi
6cd4f798:	42                   	inc    %edx
6cd4f799:	d1 e0                	shl    %eax
6cd4f79b:	39 c5                	cmp    %eax,%ebp
6cd4f79d:	7f f9                	jg     6cd4f798 <___lshift_D2A+0x28>
6cd4f79f:	89 14 24             	mov    %edx,(%esp)
6cd4f7a2:	e8 21 fb ff ff       	call   6cd4f2c8 <___Balloc_D2A>
6cd4f7a7:	89 44 24 10          	mov    %eax,0x10(%esp)
6cd4f7ab:	85 c0                	test   %eax,%eax
6cd4f7ad:	74 7f                	je     6cd4f82e <___lshift_D2A+0xbe>
6cd4f7af:	83 c0 14             	add    $0x14,%eax
6cd4f7b2:	85 f6                	test   %esi,%esi
6cd4f7b4:	7e 16                	jle    6cd4f7cc <___lshift_D2A+0x5c>
6cd4f7b6:	31 d2                	xor    %edx,%edx
6cd4f7b8:	c7 04 90 00 00 00 00 	movl   $0x0,(%eax,%edx,4)
6cd4f7bf:	42                   	inc    %edx
6cd4f7c0:	39 f2                	cmp    %esi,%edx
6cd4f7c2:	75 f4                	jne    6cd4f7b8 <___lshift_D2A+0x48>
6cd4f7c4:	8b 4c 24 10          	mov    0x10(%esp),%ecx
6cd4f7c8:	8d 44 91 14          	lea    0x14(%ecx,%edx,4),%eax
6cd4f7cc:	8d 53 14             	lea    0x14(%ebx),%edx
6cd4f7cf:	8b 4b 10             	mov    0x10(%ebx),%ecx
6cd4f7d2:	8d 4c 8b 14          	lea    0x14(%ebx,%ecx,4),%ecx
6cd4f7d6:	89 4c 24 14          	mov    %ecx,0x14(%esp)
6cd4f7da:	83 e7 1f             	and    $0x1f,%edi
6cd4f7dd:	89 7c 24 18          	mov    %edi,0x18(%esp)
6cd4f7e1:	74 59                	je     6cd4f83c <___lshift_D2A+0xcc>
6cd4f7e3:	c7 44 24 1c 20 00 00 	movl   $0x20,0x1c(%esp)
6cd4f7ea:	00 
6cd4f7eb:	29 7c 24 1c          	sub    %edi,0x1c(%esp)
6cd4f7ef:	31 ff                	xor    %edi,%edi
6cd4f7f1:	89 de                	mov    %ebx,%esi
6cd4f7f3:	90                   	nop
6cd4f7f4:	8b 1a                	mov    (%edx),%ebx
6cd4f7f6:	8a 4c 24 18          	mov    0x18(%esp),%cl
6cd4f7fa:	d3 e3                	shl    %cl,%ebx
6cd4f7fc:	09 fb                	or     %edi,%ebx
6cd4f7fe:	89 18                	mov    %ebx,(%eax)
6cd4f800:	83 c0 04             	add    $0x4,%eax
6cd4f803:	8b 3a                	mov    (%edx),%edi
6cd4f805:	8a 4c 24 1c          	mov    0x1c(%esp),%cl
6cd4f809:	d3 ef                	shr    %cl,%edi
6cd4f80b:	83 c2 04             	add    $0x4,%edx
6cd4f80e:	39 54 24 14          	cmp    %edx,0x14(%esp)
6cd4f812:	77 e0                	ja     6cd4f7f4 <___lshift_D2A+0x84>
6cd4f814:	89 f3                	mov    %esi,%ebx
6cd4f816:	89 38                	mov    %edi,(%eax)
6cd4f818:	83 ff 01             	cmp    $0x1,%edi
6cd4f81b:	83 dd ff             	sbb    $0xffffffff,%ebp
6cd4f81e:	4d                   	dec    %ebp
6cd4f81f:	8b 44 24 10          	mov    0x10(%esp),%eax
6cd4f823:	89 68 10             	mov    %ebp,0x10(%eax)
6cd4f826:	89 1c 24             	mov    %ebx,(%esp)
6cd4f829:	e8 4a fb ff ff       	call   6cd4f378 <___Bfree_D2A>
6cd4f82e:	8b 44 24 10          	mov    0x10(%esp),%eax
6cd4f832:	83 c4 2c             	add    $0x2c,%esp
6cd4f835:	5b                   	pop    %ebx
6cd4f836:	5e                   	pop    %esi
6cd4f837:	5f                   	pop    %edi
6cd4f838:	5d                   	pop    %ebp
6cd4f839:	c3                   	ret
6cd4f83a:	66 90                	xchg   %ax,%ax
6cd4f83c:	8b 74 24 14          	mov    0x14(%esp),%esi
6cd4f840:	8b 0a                	mov    (%edx),%ecx
6cd4f842:	89 08                	mov    %ecx,(%eax)
6cd4f844:	83 c0 04             	add    $0x4,%eax
6cd4f847:	83 c2 04             	add    $0x4,%edx
6cd4f84a:	39 d6                	cmp    %edx,%esi
6cd4f84c:	77 f2                	ja     6cd4f840 <___lshift_D2A+0xd0>
6cd4f84e:	4d                   	dec    %ebp
6cd4f84f:	8b 44 24 10          	mov    0x10(%esp),%eax
6cd4f853:	89 68 10             	mov    %ebp,0x10(%eax)
6cd4f856:	89 1c 24             	mov    %ebx,(%esp)
6cd4f859:	e8 1a fb ff ff       	call   6cd4f378 <___Bfree_D2A>
6cd4f85e:	eb ce                	jmp    6cd4f82e <___lshift_D2A+0xbe>

6cd4f860 <___cmp_D2A>:
6cd4f860:	57                   	push   %edi
6cd4f861:	56                   	push   %esi
6cd4f862:	53                   	push   %ebx
6cd4f863:	8b 4c 24 10          	mov    0x10(%esp),%ecx
6cd4f867:	8b 74 24 14          	mov    0x14(%esp),%esi
6cd4f86b:	8b 41 10             	mov    0x10(%ecx),%eax
6cd4f86e:	8b 56 10             	mov    0x10(%esi),%edx
6cd4f871:	29 d0                	sub    %edx,%eax
6cd4f873:	75 23                	jne    6cd4f898 <___cmp_D2A+0x38>
6cd4f875:	8d 59 14             	lea    0x14(%ecx),%ebx
6cd4f878:	8d 3c 95 10 00 00 00 	lea    0x10(,%edx,4),%edi
6cd4f87f:	8d 54 39 04          	lea    0x4(%ecx,%edi,1),%edx
6cd4f883:	8d 4c 3e 04          	lea    0x4(%esi,%edi,1),%ecx
6cd4f887:	90                   	nop
6cd4f888:	83 ea 04             	sub    $0x4,%edx
6cd4f88b:	83 e9 04             	sub    $0x4,%ecx
6cd4f88e:	8b 31                	mov    (%ecx),%esi
6cd4f890:	39 32                	cmp    %esi,(%edx)
6cd4f892:	75 08                	jne    6cd4f89c <___cmp_D2A+0x3c>
6cd4f894:	39 d3                	cmp    %edx,%ebx
6cd4f896:	72 f0                	jb     6cd4f888 <___cmp_D2A+0x28>
6cd4f898:	5b                   	pop    %ebx
6cd4f899:	5e                   	pop    %esi
6cd4f89a:	5f                   	pop    %edi
6cd4f89b:	c3                   	ret
6cd4f89c:	19 c0                	sbb    %eax,%eax
6cd4f89e:	83 c8 01             	or     $0x1,%eax
6cd4f8a1:	5b                   	pop    %ebx
6cd4f8a2:	5e                   	pop    %esi
6cd4f8a3:	5f                   	pop    %edi
6cd4f8a4:	c3                   	ret
6cd4f8a5:	8d 76 00             	lea    0x0(%esi),%esi

6cd4f8a8 <___diff_D2A>:
6cd4f8a8:	55                   	push   %ebp
6cd4f8a9:	57                   	push   %edi
6cd4f8aa:	56                   	push   %esi
6cd4f8ab:	53                   	push   %ebx
6cd4f8ac:	83 ec 4c             	sub    $0x4c,%esp
6cd4f8af:	8b 74 24 60          	mov    0x60(%esp),%esi
6cd4f8b3:	8b 5c 24 64          	mov    0x64(%esp),%ebx
6cd4f8b7:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd4f8bb:	89 34 24             	mov    %esi,(%esp)
6cd4f8be:	e8 9d ff ff ff       	call   6cd4f860 <___cmp_D2A>
6cd4f8c3:	83 f8 00             	cmp    $0x0,%eax
6cd4f8c6:	0f 84 1c 01 00 00    	je     6cd4f9e8 <___diff_D2A+0x140>
6cd4f8cc:	0f 8c 46 01 00 00    	jl     6cd4fa18 <___diff_D2A+0x170>
6cd4f8d2:	31 ff                	xor    %edi,%edi
6cd4f8d4:	8b 46 04             	mov    0x4(%esi),%eax
6cd4f8d7:	89 04 24             	mov    %eax,(%esp)
6cd4f8da:	e8 e9 f9 ff ff       	call   6cd4f2c8 <___Balloc_D2A>
6cd4f8df:	89 44 24 34          	mov    %eax,0x34(%esp)
6cd4f8e3:	85 c0                	test   %eax,%eax
6cd4f8e5:	0f 84 ee 00 00 00    	je     6cd4f9d9 <___diff_D2A+0x131>
6cd4f8eb:	89 78 0c             	mov    %edi,0xc(%eax)
6cd4f8ee:	8b 46 10             	mov    0x10(%esi),%eax
6cd4f8f1:	89 44 24 38          	mov    %eax,0x38(%esp)
6cd4f8f5:	8d 6e 14             	lea    0x14(%esi),%ebp
6cd4f8f8:	8d 74 86 14          	lea    0x14(%esi,%eax,4),%esi
6cd4f8fc:	89 74 24 3c          	mov    %esi,0x3c(%esp)
6cd4f900:	8d 73 14             	lea    0x14(%ebx),%esi
6cd4f903:	8b 43 10             	mov    0x10(%ebx),%eax
6cd4f906:	8d 5c 83 14          	lea    0x14(%ebx,%eax,4),%ebx
6cd4f90a:	8b 7c 24 34          	mov    0x34(%esp),%edi
6cd4f90e:	83 c7 14             	add    $0x14,%edi
6cd4f911:	31 c0                	xor    %eax,%eax
6cd4f913:	31 d2                	xor    %edx,%edx
6cd4f915:	89 74 24 1c          	mov    %esi,0x1c(%esp)
6cd4f919:	89 44 24 20          	mov    %eax,0x20(%esp)
6cd4f91d:	89 54 24 24          	mov    %edx,0x24(%esp)
6cd4f921:	89 5c 24 18          	mov    %ebx,0x18(%esp)
6cd4f925:	8d 76 00             	lea    0x0(%esi),%esi
6cd4f928:	8b 55 00             	mov    0x0(%ebp),%edx
6cd4f92b:	31 c9                	xor    %ecx,%ecx
6cd4f92d:	8b 74 24 1c          	mov    0x1c(%esp),%esi
6cd4f931:	8b 1e                	mov    (%esi),%ebx
6cd4f933:	31 f6                	xor    %esi,%esi
6cd4f935:	29 da                	sub    %ebx,%edx
6cd4f937:	19 f1                	sbb    %esi,%ecx
6cd4f939:	2b 54 24 20          	sub    0x20(%esp),%edx
6cd4f93d:	1b 4c 24 24          	sbb    0x24(%esp),%ecx
6cd4f941:	83 c5 04             	add    $0x4,%ebp
6cd4f944:	83 44 24 1c 04       	addl   $0x4,0x1c(%esp)
6cd4f949:	89 c8                	mov    %ecx,%eax
6cd4f94b:	83 e0 01             	and    $0x1,%eax
6cd4f94e:	89 44 24 20          	mov    %eax,0x20(%esp)
6cd4f952:	c7 44 24 24 00 00 00 	movl   $0x0,0x24(%esp)
6cd4f959:	00 
6cd4f95a:	89 17                	mov    %edx,(%edi)
6cd4f95c:	83 c7 04             	add    $0x4,%edi
6cd4f95f:	8b 44 24 1c          	mov    0x1c(%esp),%eax
6cd4f963:	39 44 24 18          	cmp    %eax,0x18(%esp)
6cd4f967:	77 bf                	ja     6cd4f928 <___diff_D2A+0x80>
6cd4f969:	8b 44 24 20          	mov    0x20(%esp),%eax
6cd4f96d:	8b 54 24 24          	mov    0x24(%esp),%edx
6cd4f971:	39 6c 24 3c          	cmp    %ebp,0x3c(%esp)
6cd4f975:	76 3b                	jbe    6cd4f9b2 <___diff_D2A+0x10a>
6cd4f977:	89 e9                	mov    %ebp,%ecx
6cd4f979:	f7 d1                	not    %ecx
6cd4f97b:	8b 5c 24 3c          	mov    0x3c(%esp),%ebx
6cd4f97f:	01 d9                	add    %ebx,%ecx
6cd4f981:	c1 e9 02             	shr    $0x2,%ecx
6cd4f984:	41                   	inc    %ecx
6cd4f985:	89 4c 24 20          	mov    %ecx,0x20(%esp)
6cd4f989:	31 c9                	xor    %ecx,%ecx
6cd4f98b:	89 6c 24 28          	mov    %ebp,0x28(%esp)
6cd4f98f:	90                   	nop
6cd4f990:	8b 6c 24 28          	mov    0x28(%esp),%ebp
6cd4f994:	8b 5c 8d 00          	mov    0x0(%ebp,%ecx,4),%ebx
6cd4f998:	31 f6                	xor    %esi,%esi
6cd4f99a:	29 c3                	sub    %eax,%ebx
6cd4f99c:	19 d6                	sbb    %edx,%esi
6cd4f99e:	89 f0                	mov    %esi,%eax
6cd4f9a0:	83 e0 01             	and    $0x1,%eax
6cd4f9a3:	31 d2                	xor    %edx,%edx
6cd4f9a5:	89 1c 8f             	mov    %ebx,(%edi,%ecx,4)
6cd4f9a8:	41                   	inc    %ecx
6cd4f9a9:	3b 4c 24 20          	cmp    0x20(%esp),%ecx
6cd4f9ad:	75 e1                	jne    6cd4f990 <___diff_D2A+0xe8>
6cd4f9af:	8d 3c 8f             	lea    (%edi,%ecx,4),%edi
6cd4f9b2:	8d 47 fc             	lea    -0x4(%edi),%eax
6cd4f9b5:	8b 6f fc             	mov    -0x4(%edi),%ebp
6cd4f9b8:	85 ed                	test   %ebp,%ebp
6cd4f9ba:	75 12                	jne    6cd4f9ce <___diff_D2A+0x126>
6cd4f9bc:	8b 54 24 38          	mov    0x38(%esp),%edx
6cd4f9c0:	4a                   	dec    %edx
6cd4f9c1:	83 e8 04             	sub    $0x4,%eax
6cd4f9c4:	8b 38                	mov    (%eax),%edi
6cd4f9c6:	85 ff                	test   %edi,%edi
6cd4f9c8:	74 f6                	je     6cd4f9c0 <___diff_D2A+0x118>
6cd4f9ca:	89 54 24 38          	mov    %edx,0x38(%esp)
6cd4f9ce:	8b 54 24 38          	mov    0x38(%esp),%edx
6cd4f9d2:	8b 44 24 34          	mov    0x34(%esp),%eax
6cd4f9d6:	89 50 10             	mov    %edx,0x10(%eax)
6cd4f9d9:	8b 44 24 34          	mov    0x34(%esp),%eax
6cd4f9dd:	83 c4 4c             	add    $0x4c,%esp
6cd4f9e0:	5b                   	pop    %ebx
6cd4f9e1:	5e                   	pop    %esi
6cd4f9e2:	5f                   	pop    %edi
6cd4f9e3:	5d                   	pop    %ebp
6cd4f9e4:	c3                   	ret
6cd4f9e5:	8d 76 00             	lea    0x0(%esi),%esi
6cd4f9e8:	c7 04 24 00 00 00 00 	movl   $0x0,(%esp)
6cd4f9ef:	e8 d4 f8 ff ff       	call   6cd4f2c8 <___Balloc_D2A>
6cd4f9f4:	89 44 24 34          	mov    %eax,0x34(%esp)
6cd4f9f8:	85 c0                	test   %eax,%eax
6cd4f9fa:	74 dd                	je     6cd4f9d9 <___diff_D2A+0x131>
6cd4f9fc:	c7 40 10 01 00 00 00 	movl   $0x1,0x10(%eax)
6cd4fa03:	c7 40 14 00 00 00 00 	movl   $0x0,0x14(%eax)
6cd4fa0a:	8b 44 24 34          	mov    0x34(%esp),%eax
6cd4fa0e:	83 c4 4c             	add    $0x4c,%esp
6cd4fa11:	5b                   	pop    %ebx
6cd4fa12:	5e                   	pop    %esi
6cd4fa13:	5f                   	pop    %edi
6cd4fa14:	5d                   	pop    %ebp
6cd4fa15:	c3                   	ret
6cd4fa16:	66 90                	xchg   %ax,%ax
6cd4fa18:	89 f0                	mov    %esi,%eax
6cd4fa1a:	89 de                	mov    %ebx,%esi
6cd4fa1c:	89 c3                	mov    %eax,%ebx
6cd4fa1e:	bf 01 00 00 00       	mov    $0x1,%edi
6cd4fa23:	e9 ac fe ff ff       	jmp    6cd4f8d4 <___diff_D2A+0x2c>

6cd4fa28 <___b2d_D2A>:
6cd4fa28:	55                   	push   %ebp
6cd4fa29:	57                   	push   %edi
6cd4fa2a:	56                   	push   %esi
6cd4fa2b:	53                   	push   %ebx
6cd4fa2c:	83 ec 1c             	sub    $0x1c,%esp
6cd4fa2f:	8b 44 24 30          	mov    0x30(%esp),%eax
6cd4fa33:	8d 50 14             	lea    0x14(%eax),%edx
6cd4fa36:	89 54 24 08          	mov    %edx,0x8(%esp)
6cd4fa3a:	8b 50 10             	mov    0x10(%eax),%edx
6cd4fa3d:	8d 54 90 10          	lea    0x10(%eax,%edx,4),%edx
6cd4fa41:	89 d5                	mov    %edx,%ebp
6cd4fa43:	8b 3a                	mov    (%edx),%edi
6cd4fa45:	0f bd c7             	bsr    %edi,%eax
6cd4fa48:	83 f0 1f             	xor    $0x1f,%eax
6cd4fa4b:	b9 20 00 00 00       	mov    $0x20,%ecx
6cd4fa50:	29 c1                	sub    %eax,%ecx
6cd4fa52:	8b 5c 24 34          	mov    0x34(%esp),%ebx
6cd4fa56:	89 0b                	mov    %ecx,(%ebx)
6cd4fa58:	83 f8 0a             	cmp    $0xa,%eax
6cd4fa5b:	7f 3f                	jg     6cd4fa9c <___b2d_D2A+0x74>
6cd4fa5d:	b9 0b 00 00 00       	mov    $0xb,%ecx
6cd4fa62:	29 c1                	sub    %eax,%ecx
6cd4fa64:	89 fd                	mov    %edi,%ebp
6cd4fa66:	d3 ed                	shr    %cl,%ebp
6cd4fa68:	89 ee                	mov    %ebp,%esi
6cd4fa6a:	81 ce 00 00 f0 3f    	or     $0x3ff00000,%esi
6cd4fa70:	39 54 24 08          	cmp    %edx,0x8(%esp)
6cd4fa74:	0f 83 9a 00 00 00    	jae    6cd4fb14 <___b2d_D2A+0xec>
6cd4fa7a:	8b 52 fc             	mov    -0x4(%edx),%edx
6cd4fa7d:	d3 ea                	shr    %cl,%edx
6cd4fa7f:	8d 48 15             	lea    0x15(%eax),%ecx
6cd4fa82:	d3 e7                	shl    %cl,%edi
6cd4fa84:	89 d3                	mov    %edx,%ebx
6cd4fa86:	09 fb                	or     %edi,%ebx
6cd4fa88:	89 5c 24 08          	mov    %ebx,0x8(%esp)
6cd4fa8c:	89 74 24 0c          	mov    %esi,0xc(%esp)
6cd4fa90:	dd 44 24 08          	fldl   0x8(%esp)
6cd4fa94:	83 c4 1c             	add    $0x1c,%esp
6cd4fa97:	5b                   	pop    %ebx
6cd4fa98:	5e                   	pop    %esi
6cd4fa99:	5f                   	pop    %edi
6cd4fa9a:	5d                   	pop    %ebp
6cd4fa9b:	c3                   	ret
6cd4fa9c:	39 54 24 08          	cmp    %edx,0x8(%esp)
6cd4faa0:	72 4e                	jb     6cd4faf0 <___b2d_D2A+0xc8>
6cd4faa2:	c7 44 24 14 00 00 00 	movl   $0x0,0x14(%esp)
6cd4faa9:	00 
6cd4faaa:	89 c2                	mov    %eax,%edx
6cd4faac:	83 ea 0b             	sub    $0xb,%edx
6cd4faaf:	74 50                	je     6cd4fb01 <___b2d_D2A+0xd9>
6cd4fab1:	b8 20 00 00 00       	mov    $0x20,%eax
6cd4fab6:	29 d0                	sub    %edx,%eax
6cd4fab8:	88 d1                	mov    %dl,%cl
6cd4faba:	d3 e7                	shl    %cl,%edi
6cd4fabc:	81 cf 00 00 f0 3f    	or     $0x3ff00000,%edi
6cd4fac2:	8b 5c 24 14          	mov    0x14(%esp),%ebx
6cd4fac6:	88 c1                	mov    %al,%cl
6cd4fac8:	d3 eb                	shr    %cl,%ebx
6cd4faca:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd4face:	8b 74 24 04          	mov    0x4(%esp),%esi
6cd4fad2:	09 fe                	or     %edi,%esi
6cd4fad4:	3b 6c 24 08          	cmp    0x8(%esp),%ebp
6cd4fad8:	76 42                	jbe    6cd4fb1c <___b2d_D2A+0xf4>
6cd4fada:	8b 7d fc             	mov    -0x4(%ebp),%edi
6cd4fadd:	d3 ef                	shr    %cl,%edi
6cd4fadf:	8b 44 24 14          	mov    0x14(%esp),%eax
6cd4fae3:	88 d1                	mov    %dl,%cl
6cd4fae5:	d3 e0                	shl    %cl,%eax
6cd4fae7:	89 fb                	mov    %edi,%ebx
6cd4fae9:	09 c3                	or     %eax,%ebx
6cd4faeb:	eb 9b                	jmp    6cd4fa88 <___b2d_D2A+0x60>
6cd4faed:	8d 76 00             	lea    0x0(%esi),%esi
6cd4faf0:	83 ed 04             	sub    $0x4,%ebp
6cd4faf3:	8b 52 fc             	mov    -0x4(%edx),%edx
6cd4faf6:	89 54 24 14          	mov    %edx,0x14(%esp)
6cd4fafa:	89 c2                	mov    %eax,%edx
6cd4fafc:	83 ea 0b             	sub    $0xb,%edx
6cd4faff:	75 b0                	jne    6cd4fab1 <___b2d_D2A+0x89>
6cd4fb01:	89 fe                	mov    %edi,%esi
6cd4fb03:	81 ce 00 00 f0 3f    	or     $0x3ff00000,%esi
6cd4fb09:	8b 5c 24 14          	mov    0x14(%esp),%ebx
6cd4fb0d:	e9 76 ff ff ff       	jmp    6cd4fa88 <___b2d_D2A+0x60>
6cd4fb12:	66 90                	xchg   %ax,%ax
6cd4fb14:	31 d2                	xor    %edx,%edx
6cd4fb16:	e9 64 ff ff ff       	jmp    6cd4fa7f <___b2d_D2A+0x57>
6cd4fb1b:	90                   	nop
6cd4fb1c:	31 ff                	xor    %edi,%edi
6cd4fb1e:	eb bf                	jmp    6cd4fadf <___b2d_D2A+0xb7>

6cd4fb20 <___d2b_D2A>:
6cd4fb20:	55                   	push   %ebp
6cd4fb21:	57                   	push   %edi
6cd4fb22:	56                   	push   %esi
6cd4fb23:	53                   	push   %ebx
6cd4fb24:	83 ec 1c             	sub    $0x1c,%esp
6cd4fb27:	8b 7c 24 30          	mov    0x30(%esp),%edi
6cd4fb2b:	8b 6c 24 34          	mov    0x34(%esp),%ebp
6cd4fb2f:	c7 04 24 01 00 00 00 	movl   $0x1,(%esp)
6cd4fb36:	e8 8d f7 ff ff       	call   6cd4f2c8 <___Balloc_D2A>
6cd4fb3b:	85 c0                	test   %eax,%eax
6cd4fb3d:	74 71                	je     6cd4fbb0 <___d2b_D2A+0x90>
6cd4fb3f:	89 ee                	mov    %ebp,%esi
6cd4fb41:	89 eb                	mov    %ebp,%ebx
6cd4fb43:	81 e3 ff ff 0f 00    	and    $0xfffff,%ebx
6cd4fb49:	81 e6 ff ff ff 7f    	and    $0x7fffffff,%esi
6cd4fb4f:	c1 ee 14             	shr    $0x14,%esi
6cd4fb52:	74 06                	je     6cd4fb5a <___d2b_D2A+0x3a>
6cd4fb54:	81 cb 00 00 10 00    	or     $0x100000,%ebx
6cd4fb5a:	85 ff                	test   %edi,%edi
6cd4fb5c:	74 5a                	je     6cd4fbb8 <___d2b_D2A+0x98>
6cd4fb5e:	0f bc d7             	bsf    %edi,%edx
6cd4fb61:	88 d1                	mov    %dl,%cl
6cd4fb63:	d3 ef                	shr    %cl,%edi
6cd4fb65:	85 d2                	test   %edx,%edx
6cd4fb67:	0f 84 8f 00 00 00    	je     6cd4fbfc <___d2b_D2A+0xdc>
6cd4fb6d:	b9 20 00 00 00       	mov    $0x20,%ecx
6cd4fb72:	29 d1                	sub    %edx,%ecx
6cd4fb74:	89 dd                	mov    %ebx,%ebp
6cd4fb76:	d3 e5                	shl    %cl,%ebp
6cd4fb78:	89 e9                	mov    %ebp,%ecx
6cd4fb7a:	09 f9                	or     %edi,%ecx
6cd4fb7c:	89 48 14             	mov    %ecx,0x14(%eax)
6cd4fb7f:	88 d1                	mov    %dl,%cl
6cd4fb81:	d3 eb                	shr    %cl,%ebx
6cd4fb83:	89 58 18             	mov    %ebx,0x18(%eax)
6cd4fb86:	83 fb 01             	cmp    $0x1,%ebx
6cd4fb89:	19 c9                	sbb    %ecx,%ecx
6cd4fb8b:	83 c1 02             	add    $0x2,%ecx
6cd4fb8e:	89 48 10             	mov    %ecx,0x10(%eax)
6cd4fb91:	85 f6                	test   %esi,%esi
6cd4fb93:	74 3e                	je     6cd4fbd3 <___d2b_D2A+0xb3>
6cd4fb95:	8d 8c 32 cd fb ff ff 	lea    -0x433(%edx,%esi,1),%ecx
6cd4fb9c:	8b 5c 24 38          	mov    0x38(%esp),%ebx
6cd4fba0:	89 0b                	mov    %ecx,(%ebx)
6cd4fba2:	b9 35 00 00 00       	mov    $0x35,%ecx
6cd4fba7:	29 d1                	sub    %edx,%ecx
6cd4fba9:	8b 6c 24 3c          	mov    0x3c(%esp),%ebp
6cd4fbad:	89 4d 00             	mov    %ecx,0x0(%ebp)
6cd4fbb0:	83 c4 1c             	add    $0x1c,%esp
6cd4fbb3:	5b                   	pop    %ebx
6cd4fbb4:	5e                   	pop    %esi
6cd4fbb5:	5f                   	pop    %edi
6cd4fbb6:	5d                   	pop    %ebp
6cd4fbb7:	c3                   	ret
6cd4fbb8:	0f bc cb             	bsf    %ebx,%ecx
6cd4fbbb:	d3 eb                	shr    %cl,%ebx
6cd4fbbd:	89 58 14             	mov    %ebx,0x14(%eax)
6cd4fbc0:	c7 40 10 01 00 00 00 	movl   $0x1,0x10(%eax)
6cd4fbc7:	8d 51 20             	lea    0x20(%ecx),%edx
6cd4fbca:	b9 01 00 00 00       	mov    $0x1,%ecx
6cd4fbcf:	85 f6                	test   %esi,%esi
6cd4fbd1:	75 c2                	jne    6cd4fb95 <___d2b_D2A+0x75>
6cd4fbd3:	81 ea 32 04 00 00    	sub    $0x432,%edx
6cd4fbd9:	8b 5c 24 38          	mov    0x38(%esp),%ebx
6cd4fbdd:	89 13                	mov    %edx,(%ebx)
6cd4fbdf:	0f bd 54 88 10       	bsr    0x10(%eax,%ecx,4),%edx
6cd4fbe4:	83 f2 1f             	xor    $0x1f,%edx
6cd4fbe7:	c1 e1 05             	shl    $0x5,%ecx
6cd4fbea:	29 d1                	sub    %edx,%ecx
6cd4fbec:	8b 6c 24 3c          	mov    0x3c(%esp),%ebp
6cd4fbf0:	89 4d 00             	mov    %ecx,0x0(%ebp)
6cd4fbf3:	83 c4 1c             	add    $0x1c,%esp
6cd4fbf6:	5b                   	pop    %ebx
6cd4fbf7:	5e                   	pop    %esi
6cd4fbf8:	5f                   	pop    %edi
6cd4fbf9:	5d                   	pop    %ebp
6cd4fbfa:	c3                   	ret
6cd4fbfb:	90                   	nop
6cd4fbfc:	89 78 14             	mov    %edi,0x14(%eax)
6cd4fbff:	eb 82                	jmp    6cd4fb83 <___d2b_D2A+0x63>
6cd4fc01:	8d 76 00             	lea    0x0(%esi),%esi

6cd4fc04 <___strcp_D2A>:
6cd4fc04:	8b 44 24 04          	mov    0x4(%esp),%eax
6cd4fc08:	8b 54 24 08          	mov    0x8(%esp),%edx
6cd4fc0c:	8a 0a                	mov    (%edx),%cl
6cd4fc0e:	88 08                	mov    %cl,(%eax)
6cd4fc10:	84 c9                	test   %cl,%cl
6cd4fc12:	74 0e                	je     6cd4fc22 <___strcp_D2A+0x1e>
6cd4fc14:	42                   	inc    %edx
6cd4fc15:	8d 76 00             	lea    0x0(%esi),%esi
6cd4fc18:	40                   	inc    %eax
6cd4fc19:	8a 0a                	mov    (%edx),%cl
6cd4fc1b:	88 08                	mov    %cl,(%eax)
6cd4fc1d:	42                   	inc    %edx
6cd4fc1e:	84 c9                	test   %cl,%cl
6cd4fc20:	75 f6                	jne    6cd4fc18 <___strcp_D2A+0x14>
6cd4fc22:	c3                   	ret
6cd4fc23:	90                   	nop

6cd4fc24 <___rshift_D2A>:
6cd4fc24:	55                   	push   %ebp
6cd4fc25:	57                   	push   %edi
6cd4fc26:	56                   	push   %esi
6cd4fc27:	53                   	push   %ebx
6cd4fc28:	83 ec 10             	sub    $0x10,%esp
6cd4fc2b:	8b 6c 24 24          	mov    0x24(%esp),%ebp
6cd4fc2f:	8b 5c 24 28          	mov    0x28(%esp),%ebx
6cd4fc33:	8d 7d 14             	lea    0x14(%ebp),%edi
6cd4fc36:	89 f8                	mov    %edi,%eax
6cd4fc38:	89 d9                	mov    %ebx,%ecx
6cd4fc3a:	c1 f9 05             	sar    $0x5,%ecx
6cd4fc3d:	8b 55 10             	mov    0x10(%ebp),%edx
6cd4fc40:	39 d1                	cmp    %edx,%ecx
6cd4fc42:	0f 8d 84 00 00 00    	jge    6cd4fccc <___rshift_D2A+0xa8>
6cd4fc48:	8d 54 95 10          	lea    0x10(%ebp,%edx,4),%edx
6cd4fc4c:	89 14 24             	mov    %edx,(%esp)
6cd4fc4f:	83 c2 04             	add    $0x4,%edx
6cd4fc52:	89 54 24 0c          	mov    %edx,0xc(%esp)
6cd4fc56:	83 c1 04             	add    $0x4,%ecx
6cd4fc59:	8d 54 8d 00          	lea    0x0(%ebp,%ecx,4),%edx
6cd4fc5d:	8d 72 04             	lea    0x4(%edx),%esi
6cd4fc60:	83 e3 1f             	and    $0x1f,%ebx
6cd4fc63:	89 5c 24 04          	mov    %ebx,0x4(%esp)
6cd4fc67:	74 7f                	je     6cd4fce8 <___rshift_D2A+0xc4>
6cd4fc69:	c7 44 24 08 20 00 00 	movl   $0x20,0x8(%esp)
6cd4fc70:	00 
6cd4fc71:	8b 5c 24 04          	mov    0x4(%esp),%ebx
6cd4fc75:	29 5c 24 08          	sub    %ebx,0x8(%esp)
6cd4fc79:	8b 5c 8d 04          	mov    0x4(%ebp,%ecx,4),%ebx
6cd4fc7d:	8a 4c 24 04          	mov    0x4(%esp),%cl
6cd4fc81:	d3 eb                	shr    %cl,%ebx
6cd4fc83:	8d 4a 08             	lea    0x8(%edx),%ecx
6cd4fc86:	39 4c 24 0c          	cmp    %ecx,0xc(%esp)
6cd4fc8a:	76 37                	jbe    6cd4fcc3 <___rshift_D2A+0x9f>
6cd4fc8c:	8b 04 24             	mov    (%esp),%eax
6cd4fc8f:	29 d0                	sub    %edx,%eax
6cd4fc91:	83 e8 05             	sub    $0x5,%eax
6cd4fc94:	c1 e8 02             	shr    $0x2,%eax
6cd4fc97:	40                   	inc    %eax
6cd4fc98:	89 04 24             	mov    %eax,(%esp)
6cd4fc9b:	31 c0                	xor    %eax,%eax
6cd4fc9d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4fca0:	8b 54 86 04          	mov    0x4(%esi,%eax,4),%edx
6cd4fca4:	8a 4c 24 08          	mov    0x8(%esp),%cl
6cd4fca8:	d3 e2                	shl    %cl,%edx
6cd4fcaa:	09 da                	or     %ebx,%edx
6cd4fcac:	89 14 87             	mov    %edx,(%edi,%eax,4)
6cd4fcaf:	8b 5c 86 04          	mov    0x4(%esi,%eax,4),%ebx
6cd4fcb3:	8a 4c 24 04          	mov    0x4(%esp),%cl
6cd4fcb7:	d3 eb                	shr    %cl,%ebx
6cd4fcb9:	40                   	inc    %eax
6cd4fcba:	3b 04 24             	cmp    (%esp),%eax
6cd4fcbd:	75 e1                	jne    6cd4fca0 <___rshift_D2A+0x7c>
6cd4fcbf:	8d 44 85 14          	lea    0x14(%ebp,%eax,4),%eax
6cd4fcc3:	89 18                	mov    %ebx,(%eax)
6cd4fcc5:	85 db                	test   %ebx,%ebx
6cd4fcc7:	75 47                	jne    6cd4fd10 <___rshift_D2A+0xec>
6cd4fcc9:	8d 76 00             	lea    0x0(%esi),%esi
6cd4fccc:	29 f8                	sub    %edi,%eax
6cd4fcce:	c1 f8 02             	sar    $0x2,%eax
6cd4fcd1:	89 45 10             	mov    %eax,0x10(%ebp)
6cd4fcd4:	85 c0                	test   %eax,%eax
6cd4fcd6:	75 07                	jne    6cd4fcdf <___rshift_D2A+0xbb>
6cd4fcd8:	c7 45 14 00 00 00 00 	movl   $0x0,0x14(%ebp)
6cd4fcdf:	83 c4 10             	add    $0x10,%esp
6cd4fce2:	5b                   	pop    %ebx
6cd4fce3:	5e                   	pop    %esi
6cd4fce4:	5f                   	pop    %edi
6cd4fce5:	5d                   	pop    %ebp
6cd4fce6:	c3                   	ret
6cd4fce7:	90                   	nop
6cd4fce8:	39 74 24 0c          	cmp    %esi,0xc(%esp)
6cd4fcec:	76 de                	jbe    6cd4fccc <___rshift_D2A+0xa8>
6cd4fcee:	f7 d2                	not    %edx
6cd4fcf0:	8b 1c 24             	mov    (%esp),%ebx
6cd4fcf3:	8d 0c 1a             	lea    (%edx,%ebx,1),%ecx
6cd4fcf6:	c1 e9 02             	shr    $0x2,%ecx
6cd4fcf9:	41                   	inc    %ecx
6cd4fcfa:	31 c0                	xor    %eax,%eax
6cd4fcfc:	8b 14 86             	mov    (%esi,%eax,4),%edx
6cd4fcff:	89 14 87             	mov    %edx,(%edi,%eax,4)
6cd4fd02:	40                   	inc    %eax
6cd4fd03:	39 c8                	cmp    %ecx,%eax
6cd4fd05:	75 f5                	jne    6cd4fcfc <___rshift_D2A+0xd8>
6cd4fd07:	8d 44 85 14          	lea    0x14(%ebp,%eax,4),%eax
6cd4fd0b:	eb bf                	jmp    6cd4fccc <___rshift_D2A+0xa8>
6cd4fd0d:	8d 76 00             	lea    0x0(%esi),%esi
6cd4fd10:	83 c0 04             	add    $0x4,%eax
6cd4fd13:	eb b7                	jmp    6cd4fccc <___rshift_D2A+0xa8>
6cd4fd15:	8d 76 00             	lea    0x0(%esi),%esi

6cd4fd18 <___trailz_D2A>:
6cd4fd18:	53                   	push   %ebx
6cd4fd19:	8b 44 24 08          	mov    0x8(%esp),%eax
6cd4fd1d:	8d 50 14             	lea    0x14(%eax),%edx
6cd4fd20:	8b 48 10             	mov    0x10(%eax),%ecx
6cd4fd23:	8d 5c 88 14          	lea    0x14(%eax,%ecx,4),%ebx
6cd4fd27:	39 da                	cmp    %ebx,%edx
6cd4fd29:	73 2c                	jae    6cd4fd57 <___trailz_D2A+0x3f>
6cd4fd2b:	8b 48 14             	mov    0x14(%eax),%ecx
6cd4fd2e:	85 c9                	test   %ecx,%ecx
6cd4fd30:	75 18                	jne    6cd4fd4a <___trailz_D2A+0x32>
6cd4fd32:	31 c0                	xor    %eax,%eax
6cd4fd34:	eb 08                	jmp    6cd4fd3e <___trailz_D2A+0x26>
6cd4fd36:	66 90                	xchg   %ax,%ax
6cd4fd38:	8b 0a                	mov    (%edx),%ecx
6cd4fd3a:	85 c9                	test   %ecx,%ecx
6cd4fd3c:	75 12                	jne    6cd4fd50 <___trailz_D2A+0x38>
6cd4fd3e:	83 c0 20             	add    $0x20,%eax
6cd4fd41:	83 c2 04             	add    $0x4,%edx
6cd4fd44:	39 d3                	cmp    %edx,%ebx
6cd4fd46:	77 f0                	ja     6cd4fd38 <___trailz_D2A+0x20>
6cd4fd48:	5b                   	pop    %ebx
6cd4fd49:	c3                   	ret
6cd4fd4a:	8b 48 14             	mov    0x14(%eax),%ecx
6cd4fd4d:	31 c0                	xor    %eax,%eax
6cd4fd4f:	90                   	nop
6cd4fd50:	0f bc c9             	bsf    %ecx,%ecx
6cd4fd53:	01 c8                	add    %ecx,%eax
6cd4fd55:	5b                   	pop    %ebx
6cd4fd56:	c3                   	ret
6cd4fd57:	31 c0                	xor    %eax,%eax
6cd4fd59:	5b                   	pop    %ebx
6cd4fd5a:	c3                   	ret
6cd4fd5b:	90                   	nop

6cd4fd5c <_free>:
6cd4fd5c:	ff 25 fc 72 d5 6c    	jmp    *0x6cd572fc
6cd4fd62:	90                   	nop
6cd4fd63:	90                   	nop

6cd4fd64 <_fflush>:
6cd4fd64:	ff 25 f4 72 d5 6c    	jmp    *0x6cd572f4
6cd4fd6a:	90                   	nop
6cd4fd6b:	90                   	nop

6cd4fd6c <_malloc>:
6cd4fd6c:	ff 25 10 73 d5 6c    	jmp    *0x6cd57310
6cd4fd72:	90                   	nop
6cd4fd73:	90                   	nop

6cd4fd74 <__errno>:
6cd4fd74:	ff 25 dc 72 d5 6c    	jmp    *0x6cd572dc
6cd4fd7a:	90                   	nop
6cd4fd7b:	90                   	nop

6cd4fd7c <___dllonexit>:
6cd4fd7c:	ff 25 d4 72 d5 6c    	jmp    *0x6cd572d4
6cd4fd82:	90                   	nop
6cd4fd83:	90                   	nop

6cd4fd84 <_memcmp>:
6cd4fd84:	ff 25 14 73 d5 6c    	jmp    *0x6cd57314
6cd4fd8a:	90                   	nop
6cd4fd8b:	90                   	nop

6cd4fd8c <_sprintf>:
6cd4fd8c:	ff 25 1c 73 d5 6c    	jmp    *0x6cd5731c
6cd4fd92:	90                   	nop
6cd4fd93:	90                   	nop

6cd4fd94 <_strcat>:
6cd4fd94:	ff 25 24 73 d5 6c    	jmp    *0x6cd57324
6cd4fd9a:	90                   	nop
6cd4fd9b:	90                   	nop

6cd4fd9c <_sscanf>:
6cd4fd9c:	ff 25 20 73 d5 6c    	jmp    *0x6cd57320
6cd4fda2:	90                   	nop
6cd4fda3:	90                   	nop

6cd4fda4 <_strchr>:
6cd4fda4:	ff 25 28 73 d5 6c    	jmp    *0x6cd57328
6cd4fdaa:	90                   	nop
6cd4fdab:	90                   	nop

6cd4fdac <_strcpy>:
6cd4fdac:	ff 25 2c 73 d5 6c    	jmp    *0x6cd5732c
6cd4fdb2:	90                   	nop
6cd4fdb3:	90                   	nop

6cd4fdb4 <_strstr>:
6cd4fdb4:	ff 25 34 73 d5 6c    	jmp    *0x6cd57334
6cd4fdba:	90                   	nop
6cd4fdbb:	90                   	nop

6cd4fdbc <_tolower>:
6cd4fdbc:	ff 25 44 73 d5 6c    	jmp    *0x6cd57344
6cd4fdc2:	90                   	nop
6cd4fdc3:	90                   	nop

6cd4fdc4 <_time>:
6cd4fdc4:	ff 25 40 73 d5 6c    	jmp    *0x6cd57340
6cd4fdca:	90                   	nop
6cd4fdcb:	90                   	nop

6cd4fdcc <_strncpy>:
6cd4fdcc:	ff 25 30 73 d5 6c    	jmp    *0x6cd57330
6cd4fdd2:	90                   	nop
6cd4fdd3:	90                   	nop

6cd4fdd4 <_ldexp>:
6cd4fdd4:	ff 25 08 73 d5 6c    	jmp    *0x6cd57308
6cd4fdda:	90                   	nop
6cd4fddb:	90                   	nop

6cd4fddc <_strtoul>:
6cd4fddc:	ff 25 3c 73 d5 6c    	jmp    *0x6cd5733c
6cd4fde2:	90                   	nop
6cd4fde3:	90                   	nop

6cd4fde4 <_strtok>:
6cd4fde4:	ff 25 38 73 d5 6c    	jmp    *0x6cd57338
6cd4fdea:	90                   	nop
6cd4fdeb:	90                   	nop

6cd4fdec <_atoi>:
6cd4fdec:	ff 25 ec 72 d5 6c    	jmp    *0x6cd572ec
6cd4fdf2:	90                   	nop
6cd4fdf3:	90                   	nop

6cd4fdf4 <__snprintf>:
6cd4fdf4:	ff 25 e4 72 d5 6c    	jmp    *0x6cd572e4
6cd4fdfa:	90                   	nop
6cd4fdfb:	90                   	nop

6cd4fdfc <_fwrite>:
6cd4fdfc:	ff 25 00 73 d5 6c    	jmp    *0x6cd57300
6cd4fe02:	90                   	nop
6cd4fe03:	90                   	nop

6cd4fe04 <_vfprintf>:
6cd4fe04:	ff 25 48 73 d5 6c    	jmp    *0x6cd57348
6cd4fe0a:	90                   	nop
6cd4fe0b:	90                   	nop

6cd4fe0c <_abort>:
6cd4fe0c:	ff 25 e8 72 d5 6c    	jmp    *0x6cd572e8
6cd4fe12:	90                   	nop
6cd4fe13:	90                   	nop

6cd4fe14 <_calloc>:
6cd4fe14:	ff 25 f0 72 d5 6c    	jmp    *0x6cd572f0
6cd4fe1a:	90                   	nop
6cd4fe1b:	90                   	nop

6cd4fe1c <_fputc>:
6cd4fe1c:	ff 25 f8 72 d5 6c    	jmp    *0x6cd572f8
6cd4fe22:	90                   	nop
6cd4fe23:	90                   	nop

6cd4fe24 <_localeconv>:
6cd4fe24:	ff 25 0c 73 d5 6c    	jmp    *0x6cd5730c
6cd4fe2a:	90                   	nop
6cd4fe2b:	90                   	nop

6cd4fe2c <_getenv>:
6cd4fe2c:	ff 25 04 73 d5 6c    	jmp    *0x6cd57304
6cd4fe32:	90                   	nop
6cd4fe33:	90                   	nop

6cd4fe34 <__get_output_format>:
6cd4fe34:	31 c0                	xor    %eax,%eax
6cd4fe36:	c3                   	ret
6cd4fe37:	90                   	nop

6cd4fe38 <_wcslen>:
6cd4fe38:	ff 25 4c 73 d5 6c    	jmp    *0x6cd5734c
6cd4fe3e:	90                   	nop
6cd4fe3f:	90                   	nop

6cd4fe40 <_setlocale>:
6cd4fe40:	ff 25 18 73 d5 6c    	jmp    *0x6cd57318
6cd4fe46:	90                   	nop
6cd4fe47:	90                   	nop

6cd4fe48 <_GetModuleHandleA@4>:
6cd4fe48:	ff 25 90 72 d5 6c    	jmp    *0x6cd57290
6cd4fe4e:	90                   	nop
6cd4fe4f:	90                   	nop

6cd4fe50 <_GetProcAddress@8>:
6cd4fe50:	ff 25 94 72 d5 6c    	jmp    *0x6cd57294
6cd4fe56:	90                   	nop
6cd4fe57:	90                   	nop

6cd4fe58 <_SearchPathA@24>:
6cd4fe58:	ff 25 b0 72 d5 6c    	jmp    *0x6cd572b0
6cd4fe5e:	90                   	nop
6cd4fe5f:	90                   	nop

6cd4fe60 <_GetVolumeInformationA@32>:
6cd4fe60:	ff 25 98 72 d5 6c    	jmp    *0x6cd57298
6cd4fe66:	90                   	nop
6cd4fe67:	90                   	nop

6cd4fe68 <_VirtualQuery@12>:
6cd4fe68:	ff 25 c0 72 d5 6c    	jmp    *0x6cd572c0
6cd4fe6e:	90                   	nop
6cd4fe6f:	90                   	nop

6cd4fe70 <_VirtualProtect@16>:
6cd4fe70:	ff 25 bc 72 d5 6c    	jmp    *0x6cd572bc
6cd4fe76:	90                   	nop
6cd4fe77:	90                   	nop

6cd4fe78 <_EnterCriticalSection@4>:
6cd4fe78:	ff 25 88 72 d5 6c    	jmp    *0x6cd57288
6cd4fe7e:	90                   	nop
6cd4fe7f:	90                   	nop

6cd4fe80 <_TlsGetValue@4>:
6cd4fe80:	ff 25 b8 72 d5 6c    	jmp    *0x6cd572b8
6cd4fe86:	90                   	nop
6cd4fe87:	90                   	nop

6cd4fe88 <_GetLastError@0>:
6cd4fe88:	ff 25 8c 72 d5 6c    	jmp    *0x6cd5728c
6cd4fe8e:	90                   	nop
6cd4fe8f:	90                   	nop

6cd4fe90 <_LeaveCriticalSection@4>:
6cd4fe90:	ff 25 a8 72 d5 6c    	jmp    *0x6cd572a8
6cd4fe96:	90                   	nop
6cd4fe97:	90                   	nop

6cd4fe98 <_DeleteCriticalSection@4>:
6cd4fe98:	ff 25 84 72 d5 6c    	jmp    *0x6cd57284
6cd4fe9e:	90                   	nop
6cd4fe9f:	90                   	nop

6cd4fea0 <_InitializeCriticalSection@4>:
6cd4fea0:	ff 25 9c 72 d5 6c    	jmp    *0x6cd5729c
6cd4fea6:	90                   	nop
6cd4fea7:	90                   	nop

6cd4fea8 <_WideCharToMultiByte@32>:
6cd4fea8:	ff 25 c4 72 d5 6c    	jmp    *0x6cd572c4
6cd4feae:	90                   	nop
6cd4feaf:	90                   	nop

6cd4feb0 <_MultiByteToWideChar@24>:
6cd4feb0:	ff 25 ac 72 d5 6c    	jmp    *0x6cd572ac
6cd4feb6:	90                   	nop
6cd4feb7:	90                   	nop

6cd4feb8 <_IsDBCSLeadByteEx@8>:
6cd4feb8:	ff 25 a4 72 d5 6c    	jmp    *0x6cd572a4
6cd4febe:	90                   	nop
6cd4febf:	90                   	nop

6cd4fec0 <_Sleep@4>:
6cd4fec0:	ff 25 b4 72 d5 6c    	jmp    *0x6cd572b4
6cd4fec6:	90                   	nop
6cd4fec7:	90                   	nop

6cd4fec8 <_InterlockedExchange@8>:
6cd4fec8:	ff 25 a0 72 d5 6c    	jmp    *0x6cd572a0
6cd4fece:	90                   	nop
6cd4fecf:	90                   	nop

6cd4fed0 <___umoddi3>:
6cd4fed0:	55                   	push   %ebp
6cd4fed1:	89 e5                	mov    %esp,%ebp
6cd4fed3:	57                   	push   %edi
6cd4fed4:	56                   	push   %esi
6cd4fed5:	53                   	push   %ebx
6cd4fed6:	83 ec 2c             	sub    $0x2c,%esp
6cd4fed9:	8b 45 08             	mov    0x8(%ebp),%eax
6cd4fedc:	8b 4d 10             	mov    0x10(%ebp),%ecx
6cd4fedf:	89 45 dc             	mov    %eax,-0x24(%ebp)
6cd4fee2:	8b 5d 0c             	mov    0xc(%ebp),%ebx
6cd4fee5:	89 4d e4             	mov    %ecx,-0x1c(%ebp)
6cd4fee8:	8b 7d 14             	mov    0x14(%ebp),%edi
6cd4feeb:	89 c6                	mov    %eax,%esi
6cd4feed:	89 da                	mov    %ebx,%edx
6cd4feef:	85 ff                	test   %edi,%edi
6cd4fef1:	75 19                	jne    6cd4ff0c <___umoddi3+0x3c>
6cd4fef3:	39 d9                	cmp    %ebx,%ecx
6cd4fef5:	0f 86 9d 00 00 00    	jbe    6cd4ff98 <___umoddi3+0xc8>
6cd4fefb:	f7 f1                	div    %ecx
6cd4fefd:	89 d0                	mov    %edx,%eax
6cd4feff:	31 d2                	xor    %edx,%edx
6cd4ff01:	83 c4 2c             	add    $0x2c,%esp
6cd4ff04:	5b                   	pop    %ebx
6cd4ff05:	5e                   	pop    %esi
6cd4ff06:	5f                   	pop    %edi
6cd4ff07:	c9                   	leave
6cd4ff08:	c3                   	ret
6cd4ff09:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ff0c:	39 df                	cmp    %ebx,%edi
6cd4ff0e:	0f 87 a4 00 00 00    	ja     6cd4ffb8 <___umoddi3+0xe8>
6cd4ff14:	0f bd c7             	bsr    %edi,%eax
6cd4ff17:	83 f0 1f             	xor    $0x1f,%eax
6cd4ff1a:	89 45 e0             	mov    %eax,-0x20(%ebp)
6cd4ff1d:	0f 84 a1 00 00 00    	je     6cd4ffc4 <___umoddi3+0xf4>
6cd4ff23:	8a 4d e0             	mov    -0x20(%ebp),%cl
6cd4ff26:	d3 e7                	shl    %cl,%edi
6cd4ff28:	be 20 00 00 00       	mov    $0x20,%esi
6cd4ff2d:	2b 75 e0             	sub    -0x20(%ebp),%esi
6cd4ff30:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd4ff33:	89 f1                	mov    %esi,%ecx
6cd4ff35:	d3 e8                	shr    %cl,%eax
6cd4ff37:	09 f8                	or     %edi,%eax
6cd4ff39:	89 45 d8             	mov    %eax,-0x28(%ebp)
6cd4ff3c:	8b 45 e4             	mov    -0x1c(%ebp),%eax
6cd4ff3f:	8a 4d e0             	mov    -0x20(%ebp),%cl
6cd4ff42:	d3 e0                	shl    %cl,%eax
6cd4ff44:	89 45 e4             	mov    %eax,-0x1c(%ebp)
6cd4ff47:	89 da                	mov    %ebx,%edx
6cd4ff49:	d3 e2                	shl    %cl,%edx
6cd4ff4b:	8b 45 dc             	mov    -0x24(%ebp),%eax
6cd4ff4e:	d3 e0                	shl    %cl,%eax
6cd4ff50:	89 45 d4             	mov    %eax,-0x2c(%ebp)
6cd4ff53:	8b 45 dc             	mov    -0x24(%ebp),%eax
6cd4ff56:	89 f1                	mov    %esi,%ecx
6cd4ff58:	d3 e8                	shr    %cl,%eax
6cd4ff5a:	09 d0                	or     %edx,%eax
6cd4ff5c:	d3 eb                	shr    %cl,%ebx
6cd4ff5e:	89 da                	mov    %ebx,%edx
6cd4ff60:	f7 75 d8             	divl   -0x28(%ebp)
6cd4ff63:	89 d3                	mov    %edx,%ebx
6cd4ff65:	f7 65 e4             	mull   -0x1c(%ebp)
6cd4ff68:	89 d7                	mov    %edx,%edi
6cd4ff6a:	89 c1                	mov    %eax,%ecx
6cd4ff6c:	39 d3                	cmp    %edx,%ebx
6cd4ff6e:	72 6c                	jb     6cd4ffdc <___umoddi3+0x10c>
6cd4ff70:	74 76                	je     6cd4ffe8 <___umoddi3+0x118>
6cd4ff72:	8b 45 d4             	mov    -0x2c(%ebp),%eax
6cd4ff75:	29 c8                	sub    %ecx,%eax
6cd4ff77:	19 d3                	sbb    %edx,%ebx
6cd4ff79:	8a 4d e0             	mov    -0x20(%ebp),%cl
6cd4ff7c:	d3 e8                	shr    %cl,%eax
6cd4ff7e:	89 da                	mov    %ebx,%edx
6cd4ff80:	89 f1                	mov    %esi,%ecx
6cd4ff82:	d3 e2                	shl    %cl,%edx
6cd4ff84:	09 d0                	or     %edx,%eax
6cd4ff86:	89 da                	mov    %ebx,%edx
6cd4ff88:	8a 4d e0             	mov    -0x20(%ebp),%cl
6cd4ff8b:	d3 ea                	shr    %cl,%edx
6cd4ff8d:	83 c4 2c             	add    $0x2c,%esp
6cd4ff90:	5b                   	pop    %ebx
6cd4ff91:	5e                   	pop    %esi
6cd4ff92:	5f                   	pop    %edi
6cd4ff93:	c9                   	leave
6cd4ff94:	c3                   	ret
6cd4ff95:	8d 76 00             	lea    0x0(%esi),%esi
6cd4ff98:	85 c9                	test   %ecx,%ecx
6cd4ff9a:	75 0b                	jne    6cd4ffa7 <___umoddi3+0xd7>
6cd4ff9c:	b8 01 00 00 00       	mov    $0x1,%eax
6cd4ffa1:	31 d2                	xor    %edx,%edx
6cd4ffa3:	f7 f1                	div    %ecx
6cd4ffa5:	89 c1                	mov    %eax,%ecx
6cd4ffa7:	89 d8                	mov    %ebx,%eax
6cd4ffa9:	31 d2                	xor    %edx,%edx
6cd4ffab:	f7 f1                	div    %ecx
6cd4ffad:	89 f0                	mov    %esi,%eax
6cd4ffaf:	f7 f1                	div    %ecx
6cd4ffb1:	e9 47 ff ff ff       	jmp    6cd4fefd <___umoddi3+0x2d>
6cd4ffb6:	66 90                	xchg   %ax,%ax
6cd4ffb8:	89 da                	mov    %ebx,%edx
6cd4ffba:	83 c4 2c             	add    $0x2c,%esp
6cd4ffbd:	5b                   	pop    %ebx
6cd4ffbe:	5e                   	pop    %esi
6cd4ffbf:	5f                   	pop    %edi
6cd4ffc0:	c9                   	leave
6cd4ffc1:	c3                   	ret
6cd4ffc2:	66 90                	xchg   %ax,%ax
6cd4ffc4:	39 df                	cmp    %ebx,%edi
6cd4ffc6:	72 04                	jb     6cd4ffcc <___umoddi3+0xfc>
6cd4ffc8:	39 f1                	cmp    %esi,%ecx
6cd4ffca:	77 06                	ja     6cd4ffd2 <___umoddi3+0x102>
6cd4ffcc:	89 da                	mov    %ebx,%edx
6cd4ffce:	29 ce                	sub    %ecx,%esi
6cd4ffd0:	19 fa                	sbb    %edi,%edx
6cd4ffd2:	89 f0                	mov    %esi,%eax
6cd4ffd4:	83 c4 2c             	add    $0x2c,%esp
6cd4ffd7:	5b                   	pop    %ebx
6cd4ffd8:	5e                   	pop    %esi
6cd4ffd9:	5f                   	pop    %edi
6cd4ffda:	c9                   	leave
6cd4ffdb:	c3                   	ret
6cd4ffdc:	89 fa                	mov    %edi,%edx
6cd4ffde:	89 c1                	mov    %eax,%ecx
6cd4ffe0:	2b 4d e4             	sub    -0x1c(%ebp),%ecx
6cd4ffe3:	1b 55 d8             	sbb    -0x28(%ebp),%edx
6cd4ffe6:	eb 8a                	jmp    6cd4ff72 <___umoddi3+0xa2>
6cd4ffe8:	39 45 d4             	cmp    %eax,-0x2c(%ebp)
6cd4ffeb:	72 ef                	jb     6cd4ffdc <___umoddi3+0x10c>
6cd4ffed:	89 da                	mov    %ebx,%edx
6cd4ffef:	eb 81                	jmp    6cd4ff72 <___umoddi3+0xa2>
6cd4fff1:	90                   	nop
6cd4fff2:	90                   	nop
6cd4fff3:	90                   	nop

6cd4fff4 <___udivdi3>:
6cd4fff4:	55                   	push   %ebp
6cd4fff5:	89 e5                	mov    %esp,%ebp
6cd4fff7:	57                   	push   %edi
6cd4fff8:	56                   	push   %esi
6cd4fff9:	53                   	push   %ebx
6cd4fffa:	83 ec 1c             	sub    $0x1c,%esp
6cd4fffd:	8b 7d 08             	mov    0x8(%ebp),%edi
6cd50000:	8b 4d 10             	mov    0x10(%ebp),%ecx
6cd50003:	89 7d e4             	mov    %edi,-0x1c(%ebp)
6cd50006:	8b 5d 0c             	mov    0xc(%ebp),%ebx
6cd50009:	89 ce                	mov    %ecx,%esi
6cd5000b:	8b 45 14             	mov    0x14(%ebp),%eax
6cd5000e:	85 c0                	test   %eax,%eax
6cd50010:	75 2e                	jne    6cd50040 <___udivdi3+0x4c>
6cd50012:	39 d9                	cmp    %ebx,%ecx
6cd50014:	77 56                	ja     6cd5006c <___udivdi3+0x78>
6cd50016:	85 c9                	test   %ecx,%ecx
6cd50018:	75 0b                	jne    6cd50025 <___udivdi3+0x31>
6cd5001a:	b8 01 00 00 00       	mov    $0x1,%eax
6cd5001f:	31 d2                	xor    %edx,%edx
6cd50021:	f7 f1                	div    %ecx
6cd50023:	89 c1                	mov    %eax,%ecx
6cd50025:	31 d2                	xor    %edx,%edx
6cd50027:	89 d8                	mov    %ebx,%eax
6cd50029:	f7 f1                	div    %ecx
6cd5002b:	89 c3                	mov    %eax,%ebx
6cd5002d:	89 f8                	mov    %edi,%eax
6cd5002f:	f7 f1                	div    %ecx
6cd50031:	89 c7                	mov    %eax,%edi
6cd50033:	89 f8                	mov    %edi,%eax
6cd50035:	89 da                	mov    %ebx,%edx
6cd50037:	83 c4 1c             	add    $0x1c,%esp
6cd5003a:	5b                   	pop    %ebx
6cd5003b:	5e                   	pop    %esi
6cd5003c:	5f                   	pop    %edi
6cd5003d:	c9                   	leave
6cd5003e:	c3                   	ret
6cd5003f:	90                   	nop
6cd50040:	39 d8                	cmp    %ebx,%eax
6cd50042:	77 18                	ja     6cd5005c <___udivdi3+0x68>
6cd50044:	0f bd f8             	bsr    %eax,%edi
6cd50047:	83 f7 1f             	xor    $0x1f,%edi
6cd5004a:	75 38                	jne    6cd50084 <___udivdi3+0x90>
6cd5004c:	39 d8                	cmp    %ebx,%eax
6cd5004e:	0f 82 84 00 00 00    	jb     6cd500d8 <___udivdi3+0xe4>
6cd50054:	3b 4d e4             	cmp    -0x1c(%ebp),%ecx
6cd50057:	76 7f                	jbe    6cd500d8 <___udivdi3+0xe4>
6cd50059:	8d 76 00             	lea    0x0(%esi),%esi
6cd5005c:	31 db                	xor    %ebx,%ebx
6cd5005e:	31 ff                	xor    %edi,%edi
6cd50060:	89 f8                	mov    %edi,%eax
6cd50062:	89 da                	mov    %ebx,%edx
6cd50064:	83 c4 1c             	add    $0x1c,%esp
6cd50067:	5b                   	pop    %ebx
6cd50068:	5e                   	pop    %esi
6cd50069:	5f                   	pop    %edi
6cd5006a:	c9                   	leave
6cd5006b:	c3                   	ret
6cd5006c:	89 da                	mov    %ebx,%edx
6cd5006e:	89 f8                	mov    %edi,%eax
6cd50070:	f7 f1                	div    %ecx
6cd50072:	89 c7                	mov    %eax,%edi
6cd50074:	31 db                	xor    %ebx,%ebx
6cd50076:	89 f8                	mov    %edi,%eax
6cd50078:	89 da                	mov    %ebx,%edx
6cd5007a:	83 c4 1c             	add    $0x1c,%esp
6cd5007d:	5b                   	pop    %ebx
6cd5007e:	5e                   	pop    %esi
6cd5007f:	5f                   	pop    %edi
6cd50080:	c9                   	leave
6cd50081:	c3                   	ret
6cd50082:	66 90                	xchg   %ax,%ax
6cd50084:	89 f9                	mov    %edi,%ecx
6cd50086:	d3 e0                	shl    %cl,%eax
6cd50088:	89 45 dc             	mov    %eax,-0x24(%ebp)
6cd5008b:	b8 20 00 00 00       	mov    $0x20,%eax
6cd50090:	29 f8                	sub    %edi,%eax
6cd50092:	89 f2                	mov    %esi,%edx
6cd50094:	88 c1                	mov    %al,%cl
6cd50096:	d3 ea                	shr    %cl,%edx
6cd50098:	8b 4d dc             	mov    -0x24(%ebp),%ecx
6cd5009b:	09 ca                	or     %ecx,%edx
6cd5009d:	89 55 e0             	mov    %edx,-0x20(%ebp)
6cd500a0:	89 f9                	mov    %edi,%ecx
6cd500a2:	d3 e6                	shl    %cl,%esi
6cd500a4:	89 75 dc             	mov    %esi,-0x24(%ebp)
6cd500a7:	89 de                	mov    %ebx,%esi
6cd500a9:	88 c1                	mov    %al,%cl
6cd500ab:	d3 ee                	shr    %cl,%esi
6cd500ad:	89 da                	mov    %ebx,%edx
6cd500af:	89 f9                	mov    %edi,%ecx
6cd500b1:	d3 e2                	shl    %cl,%edx
6cd500b3:	8b 5d e4             	mov    -0x1c(%ebp),%ebx
6cd500b6:	88 c1                	mov    %al,%cl
6cd500b8:	d3 eb                	shr    %cl,%ebx
6cd500ba:	09 d3                	or     %edx,%ebx
6cd500bc:	89 d8                	mov    %ebx,%eax
6cd500be:	89 f2                	mov    %esi,%edx
6cd500c0:	f7 75 e0             	divl   -0x20(%ebp)
6cd500c3:	89 d1                	mov    %edx,%ecx
6cd500c5:	89 c3                	mov    %eax,%ebx
6cd500c7:	f7 65 dc             	mull   -0x24(%ebp)
6cd500ca:	39 d1                	cmp    %edx,%ecx
6cd500cc:	72 2a                	jb     6cd500f8 <___udivdi3+0x104>
6cd500ce:	74 1c                	je     6cd500ec <___udivdi3+0xf8>
6cd500d0:	89 df                	mov    %ebx,%edi
6cd500d2:	31 db                	xor    %ebx,%ebx
6cd500d4:	eb 8a                	jmp    6cd50060 <___udivdi3+0x6c>
6cd500d6:	66 90                	xchg   %ax,%ax
6cd500d8:	31 db                	xor    %ebx,%ebx
6cd500da:	bf 01 00 00 00       	mov    $0x1,%edi
6cd500df:	89 f8                	mov    %edi,%eax
6cd500e1:	89 da                	mov    %ebx,%edx
6cd500e3:	83 c4 1c             	add    $0x1c,%esp
6cd500e6:	5b                   	pop    %ebx
6cd500e7:	5e                   	pop    %esi
6cd500e8:	5f                   	pop    %edi
6cd500e9:	c9                   	leave
6cd500ea:	c3                   	ret
6cd500eb:	90                   	nop
6cd500ec:	8b 55 e4             	mov    -0x1c(%ebp),%edx
6cd500ef:	89 f9                	mov    %edi,%ecx
6cd500f1:	d3 e2                	shl    %cl,%edx
6cd500f3:	39 c2                	cmp    %eax,%edx
6cd500f5:	73 d9                	jae    6cd500d0 <___udivdi3+0xdc>
6cd500f7:	90                   	nop
6cd500f8:	8d 7b ff             	lea    -0x1(%ebx),%edi
6cd500fb:	31 db                	xor    %ebx,%ebx
6cd500fd:	e9 5e ff ff ff       	jmp    6cd50060 <___udivdi3+0x6c>
6cd50102:	90                   	nop
6cd50103:	90                   	nop
6cd50104:	55                   	push   %ebp
6cd50105:	89 e5                	mov    %esp,%ebp
6cd50107:	83 ec 18             	sub    $0x18,%esp
6cd5010a:	e8 75 10 ff ff       	call   6cd41184 <___gcc_register_frame>
6cd5010f:	c7 04 24 d0 11 d4 6c 	movl   $0x6cd411d0,(%esp)
6cd50116:	e8 1d 10 ff ff       	call   6cd41138 <_atexit>
6cd5011b:	c9                   	leave
6cd5011c:	c3                   	ret
6cd5011d:	90                   	nop
6cd5011e:	90                   	nop
6cd5011f:	90                   	nop

6cd50120 <__CTOR_LIST__>:
6cd50120:	ff                   	(bad)
6cd50121:	ff                   	(bad)
6cd50122:	ff                   	(bad)
6cd50123:	ff 04 01             	incl   (%ecx,%eax,1)
6cd50126:	d5 6c                	aad    $0x6c
6cd50128:	00 00                	add    %al,(%eax)
	...

6cd5012c <__DTOR_LIST__>:
6cd5012c:	ff                   	(bad)
6cd5012d:	ff                   	(bad)
6cd5012e:	ff                   	(bad)
6cd5012f:	ff 00                	incl   (%eax)
6cd50131:	00 00                	add    %al,(%eax)
	...
