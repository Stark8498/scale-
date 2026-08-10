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
