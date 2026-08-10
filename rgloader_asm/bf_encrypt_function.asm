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
