
.\main.exe:     file format pei-x86-64


Disassembly of section .text:

0000000000401000 <__mingw_invalidParameterHandler>:
  401000:	c3                   	retq   
  401001:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  401006:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40100d:	00 00 00 

0000000000401010 <pre_c_init>:
  401010:	48 83 ec 28          	sub    $0x28,%rsp
  401014:	48 8b 05 a5 74 00 00 	mov    0x74a5(%rip),%rax        # 4084c0 <.refptr.mingw_initltsdrot_force>
  40101b:	31 d2                	xor    %edx,%edx
  40101d:	c7 00 01 00 00 00    	movl   $0x1,(%rax)
  401023:	48 8b 05 a6 74 00 00 	mov    0x74a6(%rip),%rax        # 4084d0 <.refptr.mingw_initltsdyn_force>
  40102a:	c7 00 01 00 00 00    	movl   $0x1,(%rax)
  401030:	48 8b 05 a9 74 00 00 	mov    0x74a9(%rip),%rax        # 4084e0 <.refptr.mingw_initltssuo_force>
  401037:	c7 00 01 00 00 00    	movl   $0x1,(%rax)
  40103d:	48 8b 05 6c 74 00 00 	mov    0x746c(%rip),%rax        # 4084b0 <.refptr.mingw_initcharmax>
  401044:	c7 00 01 00 00 00    	movl   $0x1,(%rax)
  40104a:	48 8b 05 4f 73 00 00 	mov    0x734f(%rip),%rax        # 4083a0 <.refptr.__image_base__>
  401051:	66 81 38 4d 5a       	cmpw   $0x5a4d,(%rax)
  401056:	74 58                	je     4010b0 <pre_c_init+0xa0>
  401058:	48 8b 05 41 74 00 00 	mov    0x7441(%rip),%rax        # 4084a0 <.refptr.mingw_app_type>
  40105f:	89 15 a3 9f 00 00    	mov    %edx,0x9fa3(%rip)        # 40b008 <managedapp>
  401065:	8b 00                	mov    (%rax),%eax
  401067:	85 c0                	test   %eax,%eax
  401069:	74 35                	je     4010a0 <pre_c_init+0x90>
  40106b:	b9 02 00 00 00       	mov    $0x2,%ecx
  401070:	e8 cb 1d 00 00       	callq  402e40 <__set_app_type>
  401075:	e8 36 1e 00 00       	callq  402eb0 <__p__fmode>
  40107a:	48 8b 15 df 73 00 00 	mov    0x73df(%rip),%rdx        # 408460 <.refptr._fmode>
  401081:	8b 12                	mov    (%rdx),%edx
  401083:	89 10                	mov    %edx,(%rax)
  401085:	e8 36 09 00 00       	callq  4019c0 <_setargv>
  40108a:	48 8b 05 8f 72 00 00 	mov    0x728f(%rip),%rax        # 408320 <.refptr._MINGW_INSTALL_DEBUG_MATHERR>
  401091:	83 38 01             	cmpl   $0x1,(%rax)
  401094:	74 5a                	je     4010f0 <pre_c_init+0xe0>
  401096:	31 c0                	xor    %eax,%eax
  401098:	48 83 c4 28          	add    $0x28,%rsp
  40109c:	c3                   	retq   
  40109d:	0f 1f 00             	nopl   (%rax)
  4010a0:	b9 01 00 00 00       	mov    $0x1,%ecx
  4010a5:	e8 96 1d 00 00       	callq  402e40 <__set_app_type>
  4010aa:	eb c9                	jmp    401075 <pre_c_init+0x65>
  4010ac:	0f 1f 40 00          	nopl   0x0(%rax)
  4010b0:	48 63 48 3c          	movslq 0x3c(%rax),%rcx
  4010b4:	48 01 c8             	add    %rcx,%rax
  4010b7:	81 38 50 45 00 00    	cmpl   $0x4550,(%rax)
  4010bd:	75 99                	jne    401058 <pre_c_init+0x48>
  4010bf:	0f b7 48 18          	movzwl 0x18(%rax),%ecx
  4010c3:	66 81 f9 0b 01       	cmp    $0x10b,%cx
  4010c8:	74 39                	je     401103 <pre_c_init+0xf3>
  4010ca:	66 81 f9 0b 02       	cmp    $0x20b,%cx
  4010cf:	75 87                	jne    401058 <pre_c_init+0x48>
  4010d1:	83 b8 84 00 00 00 0e 	cmpl   $0xe,0x84(%rax)
  4010d8:	0f 86 7a ff ff ff    	jbe    401058 <pre_c_init+0x48>
  4010de:	8b 88 f8 00 00 00    	mov    0xf8(%rax),%ecx
  4010e4:	31 d2                	xor    %edx,%edx
  4010e6:	85 c9                	test   %ecx,%ecx
  4010e8:	0f 95 c2             	setne  %dl
  4010eb:	e9 68 ff ff ff       	jmpq   401058 <pre_c_init+0x48>
  4010f0:	48 8d 0d d9 0b 00 00 	lea    0xbd9(%rip),%rcx        # 401cd0 <_matherr>
  4010f7:	e8 c4 0b 00 00       	callq  401cc0 <__mingw_setusermatherr>
  4010fc:	31 c0                	xor    %eax,%eax
  4010fe:	48 83 c4 28          	add    $0x28,%rsp
  401102:	c3                   	retq   
  401103:	83 78 74 0e          	cmpl   $0xe,0x74(%rax)
  401107:	0f 86 4b ff ff ff    	jbe    401058 <pre_c_init+0x48>
  40110d:	44 8b 80 e8 00 00 00 	mov    0xe8(%rax),%r8d
  401114:	31 d2                	xor    %edx,%edx
  401116:	45 85 c0             	test   %r8d,%r8d
  401119:	0f 95 c2             	setne  %dl
  40111c:	e9 37 ff ff ff       	jmpq   401058 <pre_c_init+0x48>
  401121:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  401126:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40112d:	00 00 00 

0000000000401130 <pre_cpp_init>:
  401130:	48 83 ec 38          	sub    $0x38,%rsp
  401134:	48 8b 05 55 73 00 00 	mov    0x7355(%rip),%rax        # 408490 <.refptr._newmode>
  40113b:	4c 8d 05 ce 9e 00 00 	lea    0x9ece(%rip),%r8        # 40b010 <envp>
  401142:	48 8d 15 cf 9e 00 00 	lea    0x9ecf(%rip),%rdx        # 40b018 <argv>
  401149:	48 8d 0d d0 9e 00 00 	lea    0x9ed0(%rip),%rcx        # 40b020 <argc>
  401150:	8b 00                	mov    (%rax),%eax
  401152:	89 05 a8 9e 00 00    	mov    %eax,0x9ea8(%rip)        # 40b000 <__bss_start__>
  401158:	48 8d 05 a1 9e 00 00 	lea    0x9ea1(%rip),%rax        # 40b000 <__bss_start__>
  40115f:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
  401164:	48 8b 05 e5 72 00 00 	mov    0x72e5(%rip),%rax        # 408450 <.refptr._dowildcard>
  40116b:	44 8b 08             	mov    (%rax),%r9d
  40116e:	e8 dd 1c 00 00       	callq  402e50 <__getmainargs>
  401173:	90                   	nop
  401174:	48 83 c4 38          	add    $0x38,%rsp
  401178:	c3                   	retq   
  401179:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)

0000000000401180 <__tmainCRTStartup>:
  401180:	41 55                	push   %r13
  401182:	41 54                	push   %r12
  401184:	55                   	push   %rbp
  401185:	57                   	push   %rdi
  401186:	56                   	push   %rsi
  401187:	53                   	push   %rbx
  401188:	48 81 ec 98 00 00 00 	sub    $0x98,%rsp
  40118f:	31 c0                	xor    %eax,%eax
  401191:	b9 0d 00 00 00       	mov    $0xd,%ecx
  401196:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
  40119b:	48 89 d7             	mov    %rdx,%rdi
  40119e:	f3 48 ab             	rep stos %rax,%es:(%rdi)
  4011a1:	48 8b 3d f8 72 00 00 	mov    0x72f8(%rip),%rdi        # 4084a0 <.refptr.mingw_app_type>
  4011a8:	44 8b 0f             	mov    (%rdi),%r9d
  4011ab:	45 85 c9             	test   %r9d,%r9d
  4011ae:	0f 85 bc 02 00 00    	jne    401470 <__tmainCRTStartup+0x2f0>
  4011b4:	65 48 8b 04 25 30 00 	mov    %gs:0x30,%rax
  4011bb:	00 00 
  4011bd:	48 8b 1d 2c 72 00 00 	mov    0x722c(%rip),%rbx        # 4083f0 <.refptr.__native_startup_lock>
  4011c4:	31 ed                	xor    %ebp,%ebp
  4011c6:	48 8b 70 08          	mov    0x8(%rax),%rsi
  4011ca:	4c 8b 25 8b b1 05 00 	mov    0x5b18b(%rip),%r12        # 45c35c <__imp_Sleep>
  4011d1:	eb 11                	jmp    4011e4 <__tmainCRTStartup+0x64>
  4011d3:	48 39 c6             	cmp    %rax,%rsi
  4011d6:	0f 84 34 02 00 00    	je     401410 <__tmainCRTStartup+0x290>
  4011dc:	b9 e8 03 00 00       	mov    $0x3e8,%ecx
  4011e1:	41 ff d4             	callq  *%r12
  4011e4:	48 89 e8             	mov    %rbp,%rax
  4011e7:	f0 48 0f b1 33       	lock cmpxchg %rsi,(%rbx)
  4011ec:	48 85 c0             	test   %rax,%rax
  4011ef:	75 e2                	jne    4011d3 <__tmainCRTStartup+0x53>
  4011f1:	48 8b 35 08 72 00 00 	mov    0x7208(%rip),%rsi        # 408400 <.refptr.__native_startup_state>
  4011f8:	31 ed                	xor    %ebp,%ebp
  4011fa:	8b 06                	mov    (%rsi),%eax
  4011fc:	83 f8 01             	cmp    $0x1,%eax
  4011ff:	0f 84 22 02 00 00    	je     401427 <__tmainCRTStartup+0x2a7>
  401205:	8b 06                	mov    (%rsi),%eax
  401207:	85 c0                	test   %eax,%eax
  401209:	0f 84 71 02 00 00    	je     401480 <__tmainCRTStartup+0x300>
  40120f:	c7 05 eb 9d 00 00 01 	movl   $0x1,0x9deb(%rip)        # 40b004 <has_cctor>
  401216:	00 00 00 
  401219:	8b 06                	mov    (%rsi),%eax
  40121b:	83 f8 01             	cmp    $0x1,%eax
  40121e:	0f 84 18 02 00 00    	je     40143c <__tmainCRTStartup+0x2bc>
  401224:	85 ed                	test   %ebp,%ebp
  401226:	0f 84 31 02 00 00    	je     40145d <__tmainCRTStartup+0x2dd>
  40122c:	48 8b 05 5d 71 00 00 	mov    0x715d(%rip),%rax        # 408390 <.refptr.__dyn_tls_init_callback>
  401233:	48 8b 00             	mov    (%rax),%rax
  401236:	48 85 c0             	test   %rax,%rax
  401239:	74 0c                	je     401247 <__tmainCRTStartup+0xc7>
  40123b:	45 31 c0             	xor    %r8d,%r8d
  40123e:	ba 02 00 00 00       	mov    $0x2,%edx
  401243:	31 c9                	xor    %ecx,%ecx
  401245:	ff d0                	callq  *%rax
  401247:	e8 84 0d 00 00       	callq  401fd0 <_pei386_runtime_relocator>
  40124c:	48 8d 0d cd 12 00 00 	lea    0x12cd(%rip),%rcx        # 402520 <_gnu_exception_handler>
  401253:	ff 15 fb b0 05 00    	callq  *0x5b0fb(%rip)        # 45c354 <__imp_SetUnhandledExceptionFilter>
  401259:	48 8b 15 80 71 00 00 	mov    0x7180(%rip),%rdx        # 4083e0 <.refptr.__mingw_oldexcpt_handler>
  401260:	48 89 02             	mov    %rax,(%rdx)
  401263:	e8 c8 11 00 00       	callq  402430 <__mingw_init_ehandler>
  401268:	48 8d 0d 91 fd ff ff 	lea    -0x26f(%rip),%rcx        # 401000 <__mingw_invalidParameterHandler>
  40126f:	e8 1c 1c 00 00       	callq  402e90 <_set_invalid_parameter_handler>
  401274:	e8 57 0b 00 00       	callq  401dd0 <_fpreset>
  401279:	48 8b 05 20 71 00 00 	mov    0x7120(%rip),%rax        # 4083a0 <.refptr.__image_base__>
  401280:	48 89 05 01 a7 05 00 	mov    %rax,0x5a701(%rip)        # 45b988 <__mingw_winmain_hInstance>
  401287:	e8 14 1c 00 00       	callq  402ea0 <__p__acmdln>
  40128c:	31 c9                	xor    %ecx,%ecx
  40128e:	48 8b 00             	mov    (%rax),%rax
  401291:	48 85 c0             	test   %rax,%rax
  401294:	75 1c                	jne    4012b2 <__tmainCRTStartup+0x132>
  401296:	eb 5f                	jmp    4012f7 <__tmainCRTStartup+0x177>
  401298:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40129f:	00 
  4012a0:	84 d2                	test   %dl,%dl
  4012a2:	74 2c                	je     4012d0 <__tmainCRTStartup+0x150>
  4012a4:	83 e1 01             	and    $0x1,%ecx
  4012a7:	74 27                	je     4012d0 <__tmainCRTStartup+0x150>
  4012a9:	b9 01 00 00 00       	mov    $0x1,%ecx
  4012ae:	48 83 c0 01          	add    $0x1,%rax
  4012b2:	0f b6 10             	movzbl (%rax),%edx
  4012b5:	80 fa 20             	cmp    $0x20,%dl
  4012b8:	7e e6                	jle    4012a0 <__tmainCRTStartup+0x120>
  4012ba:	41 89 c8             	mov    %ecx,%r8d
  4012bd:	41 83 f0 01          	xor    $0x1,%r8d
  4012c1:	80 fa 22             	cmp    $0x22,%dl
  4012c4:	41 0f 44 c8          	cmove  %r8d,%ecx
  4012c8:	eb e4                	jmp    4012ae <__tmainCRTStartup+0x12e>
  4012ca:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4012d0:	84 d2                	test   %dl,%dl
  4012d2:	75 11                	jne    4012e5 <__tmainCRTStartup+0x165>
  4012d4:	eb 1a                	jmp    4012f0 <__tmainCRTStartup+0x170>
  4012d6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4012dd:	00 00 00 
  4012e0:	80 fa 20             	cmp    $0x20,%dl
  4012e3:	7f 0b                	jg     4012f0 <__tmainCRTStartup+0x170>
  4012e5:	48 83 c0 01          	add    $0x1,%rax
  4012e9:	0f b6 10             	movzbl (%rax),%edx
  4012ec:	84 d2                	test   %dl,%dl
  4012ee:	75 f0                	jne    4012e0 <__tmainCRTStartup+0x160>
  4012f0:	48 89 05 89 a6 05 00 	mov    %rax,0x5a689(%rip)        # 45b980 <__mingw_winmain_lpCmdLine>
  4012f7:	44 8b 07             	mov    (%rdi),%r8d
  4012fa:	45 85 c0             	test   %r8d,%r8d
  4012fd:	74 16                	je     401315 <__tmainCRTStartup+0x195>
  4012ff:	f6 44 24 5c 01       	testb  $0x1,0x5c(%rsp)
  401304:	b8 0a 00 00 00       	mov    $0xa,%eax
  401309:	0f 85 f1 00 00 00    	jne    401400 <__tmainCRTStartup+0x280>
  40130f:	89 05 eb 5c 00 00    	mov    %eax,0x5ceb(%rip)        # 407000 <__data_start__>
  401315:	8b 1d 05 9d 00 00    	mov    0x9d05(%rip),%ebx        # 40b020 <argc>
  40131b:	44 8d 63 01          	lea    0x1(%rbx),%r12d
  40131f:	4d 63 e4             	movslq %r12d,%r12
  401322:	49 c1 e4 03          	shl    $0x3,%r12
  401326:	4c 89 e1             	mov    %r12,%rcx
  401329:	e8 b2 1a 00 00       	callq  402de0 <malloc>
  40132e:	85 db                	test   %ebx,%ebx
  401330:	48 8b 3d e1 9c 00 00 	mov    0x9ce1(%rip),%rdi        # 40b018 <argv>
  401337:	48 89 c5             	mov    %rax,%rbp
  40133a:	7e 4b                	jle    401387 <__tmainCRTStartup+0x207>
  40133c:	8d 43 ff             	lea    -0x1(%rbx),%eax
  40133f:	31 db                	xor    %ebx,%ebx
  401341:	4c 8d 2c c5 08 00 00 	lea    0x8(,%rax,8),%r13
  401348:	00 
  401349:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  401350:	48 8b 0c 1f          	mov    (%rdi,%rbx,1),%rcx
  401354:	e8 67 1a 00 00       	callq  402dc0 <strlen>
  401359:	48 8d 70 01          	lea    0x1(%rax),%rsi
  40135d:	48 89 f1             	mov    %rsi,%rcx
  401360:	e8 7b 1a 00 00       	callq  402de0 <malloc>
  401365:	49 89 f0             	mov    %rsi,%r8
  401368:	48 89 44 1d 00       	mov    %rax,0x0(%rbp,%rbx,1)
  40136d:	48 8b 14 1f          	mov    (%rdi,%rbx,1),%rdx
  401371:	48 89 c1             	mov    %rax,%rcx
  401374:	48 83 c3 08          	add    $0x8,%rbx
  401378:	e8 5b 1a 00 00       	callq  402dd8 <memcpy>
  40137d:	49 39 dd             	cmp    %rbx,%r13
  401380:	75 ce                	jne    401350 <__tmainCRTStartup+0x1d0>
  401382:	4a 8d 44 25 f8       	lea    -0x8(%rbp,%r12,1),%rax
  401387:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
  40138e:	48 89 2d 83 9c 00 00 	mov    %rbp,0x9c83(%rip)        # 40b018 <argv>
  401395:	e8 f6 05 00 00       	callq  401990 <__main>
  40139a:	48 8b 05 0f 70 00 00 	mov    0x700f(%rip),%rax        # 4083b0 <.refptr.__imp___initenv>
  4013a1:	48 8b 15 68 9c 00 00 	mov    0x9c68(%rip),%rdx        # 40b010 <envp>
  4013a8:	8b 0d 72 9c 00 00    	mov    0x9c72(%rip),%ecx        # 40b020 <argc>
  4013ae:	48 8b 00             	mov    (%rax),%rax
  4013b1:	48 89 10             	mov    %rdx,(%rax)
  4013b4:	4c 8b 05 55 9c 00 00 	mov    0x9c55(%rip),%r8        # 40b010 <envp>
  4013bb:	48 8b 15 56 9c 00 00 	mov    0x9c56(%rip),%rdx        # 40b018 <argv>
  4013c2:	e8 0c 02 00 00       	callq  4015d3 <main>
  4013c7:	8b 0d 3b 9c 00 00    	mov    0x9c3b(%rip),%ecx        # 40b008 <managedapp>
  4013cd:	89 05 39 9c 00 00    	mov    %eax,0x9c39(%rip)        # 40b00c <mainret>
  4013d3:	85 c9                	test   %ecx,%ecx
  4013d5:	0f 84 c3 00 00 00    	je     40149e <__tmainCRTStartup+0x31e>
  4013db:	8b 15 23 9c 00 00    	mov    0x9c23(%rip),%edx        # 40b004 <has_cctor>
  4013e1:	85 d2                	test   %edx,%edx
  4013e3:	75 0b                	jne    4013f0 <__tmainCRTStartup+0x270>
  4013e5:	e8 3e 1a 00 00       	callq  402e28 <_cexit>
  4013ea:	8b 05 1c 9c 00 00    	mov    0x9c1c(%rip),%eax        # 40b00c <mainret>
  4013f0:	48 81 c4 98 00 00 00 	add    $0x98,%rsp
  4013f7:	5b                   	pop    %rbx
  4013f8:	5e                   	pop    %rsi
  4013f9:	5f                   	pop    %rdi
  4013fa:	5d                   	pop    %rbp
  4013fb:	41 5c                	pop    %r12
  4013fd:	41 5d                	pop    %r13
  4013ff:	c3                   	retq   
  401400:	0f b7 44 24 60       	movzwl 0x60(%rsp),%eax
  401405:	e9 05 ff ff ff       	jmpq   40130f <__tmainCRTStartup+0x18f>
  40140a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401410:	48 8b 35 e9 6f 00 00 	mov    0x6fe9(%rip),%rsi        # 408400 <.refptr.__native_startup_state>
  401417:	bd 01 00 00 00       	mov    $0x1,%ebp
  40141c:	8b 06                	mov    (%rsi),%eax
  40141e:	83 f8 01             	cmp    $0x1,%eax
  401421:	0f 85 de fd ff ff    	jne    401205 <__tmainCRTStartup+0x85>
  401427:	b9 1f 00 00 00       	mov    $0x1f,%ecx
  40142c:	e8 ff 19 00 00       	callq  402e30 <_amsg_exit>
  401431:	8b 06                	mov    (%rsi),%eax
  401433:	83 f8 01             	cmp    $0x1,%eax
  401436:	0f 85 e8 fd ff ff    	jne    401224 <__tmainCRTStartup+0xa4>
  40143c:	48 8b 15 dd 6f 00 00 	mov    0x6fdd(%rip),%rdx        # 408420 <.refptr.__xc_z>
  401443:	48 8b 0d c6 6f 00 00 	mov    0x6fc6(%rip),%rcx        # 408410 <.refptr.__xc_a>
  40144a:	e8 d1 19 00 00       	callq  402e20 <_initterm>
  40144f:	85 ed                	test   %ebp,%ebp
  401451:	c7 06 02 00 00 00    	movl   $0x2,(%rsi)
  401457:	0f 85 cf fd ff ff    	jne    40122c <__tmainCRTStartup+0xac>
  40145d:	31 c0                	xor    %eax,%eax
  40145f:	48 87 03             	xchg   %rax,(%rbx)
  401462:	e9 c5 fd ff ff       	jmpq   40122c <__tmainCRTStartup+0xac>
  401467:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  40146e:	00 00 
  401470:	48 89 d1             	mov    %rdx,%rcx
  401473:	ff 15 8b ae 05 00    	callq  *0x5ae8b(%rip)        # 45c304 <__imp_GetStartupInfoA>
  401479:	e9 36 fd ff ff       	jmpq   4011b4 <__tmainCRTStartup+0x34>
  40147e:	66 90                	xchg   %ax,%ax
  401480:	48 8b 15 b9 6f 00 00 	mov    0x6fb9(%rip),%rdx        # 408440 <.refptr.__xi_z>
  401487:	c7 06 01 00 00 00    	movl   $0x1,(%rsi)
  40148d:	48 8b 0d 9c 6f 00 00 	mov    0x6f9c(%rip),%rcx        # 408430 <.refptr.__xi_a>
  401494:	e8 87 19 00 00       	callq  402e20 <_initterm>
  401499:	e9 7b fd ff ff       	jmpq   401219 <__tmainCRTStartup+0x99>
  40149e:	89 c1                	mov    %eax,%ecx
  4014a0:	e8 5b 19 00 00       	callq  402e00 <exit>
  4014a5:	90                   	nop
  4014a6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4014ad:	00 00 00 

00000000004014b0 <WinMainCRTStartup>:
  4014b0:	48 83 ec 28          	sub    $0x28,%rsp

00000000004014b4 <.l_startw>:
  4014b4:	48 8b 05 e5 6f 00 00 	mov    0x6fe5(%rip),%rax        # 4084a0 <.refptr.mingw_app_type>
  4014bb:	c7 00 01 00 00 00    	movl   $0x1,(%rax)
  4014c1:	e8 0a 05 00 00       	callq  4019d0 <__security_init_cookie>
  4014c6:	e8 b5 fc ff ff       	callq  401180 <__tmainCRTStartup>
  4014cb:	90                   	nop

00000000004014cc <.l_endw>:
  4014cc:	90                   	nop
  4014cd:	48 83 c4 28          	add    $0x28,%rsp
  4014d1:	c3                   	retq   
  4014d2:	0f 1f 40 00          	nopl   0x0(%rax)
  4014d6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4014dd:	00 00 00 

00000000004014e0 <mainCRTStartup>:
  4014e0:	48 83 ec 28          	sub    $0x28,%rsp

00000000004014e4 <.l_start>:
  4014e4:	48 8b 05 b5 6f 00 00 	mov    0x6fb5(%rip),%rax        # 4084a0 <.refptr.mingw_app_type>
  4014eb:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
  4014f1:	e8 da 04 00 00       	callq  4019d0 <__security_init_cookie>
  4014f6:	e8 85 fc ff ff       	callq  401180 <__tmainCRTStartup>
  4014fb:	90                   	nop

00000000004014fc <.l_end>:
  4014fc:	90                   	nop
  4014fd:	48 83 c4 28          	add    $0x28,%rsp
  401501:	c3                   	retq   
  401502:	0f 1f 40 00          	nopl   0x0(%rax)
  401506:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40150d:	00 00 00 

0000000000401510 <atexit>:
  401510:	48 83 ec 28          	sub    $0x28,%rsp
  401514:	e8 ff 18 00 00       	callq  402e18 <_onexit>
  401519:	48 85 c0             	test   %rax,%rax
  40151c:	0f 94 c0             	sete   %al
  40151f:	0f b6 c0             	movzbl %al,%eax
  401522:	f7 d8                	neg    %eax
  401524:	48 83 c4 28          	add    $0x28,%rsp
  401528:	c3                   	retq   
  401529:	90                   	nop
  40152a:	90                   	nop
  40152b:	90                   	nop
  40152c:	90                   	nop
  40152d:	90                   	nop
  40152e:	90                   	nop
  40152f:	90                   	nop

0000000000401530 <__gcc_register_frame>:
  401530:	48 8d 0d 09 00 00 00 	lea    0x9(%rip),%rcx        # 401540 <__gcc_deregister_frame>
  401537:	e9 d4 ff ff ff       	jmpq   401510 <atexit>
  40153c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401540 <__gcc_deregister_frame>:
  401540:	c3                   	retq   
  401541:	90                   	nop
  401542:	90                   	nop
  401543:	90                   	nop
  401544:	90                   	nop
  401545:	90                   	nop
  401546:	90                   	nop
  401547:	90                   	nop
  401548:	90                   	nop
  401549:	90                   	nop
  40154a:	90                   	nop
  40154b:	90                   	nop
  40154c:	90                   	nop
  40154d:	90                   	nop
  40154e:	90                   	nop
  40154f:	90                   	nop

0000000000401550 <_Z2inv>:
  401550:	55                   	push   %rbp
  401551:	48 89 e5             	mov    %rsp,%rbp
  401554:	48 83 ec 30          	sub    $0x30,%rsp
  401558:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
  40155f:	81 7d fc 9f 86 01 00 	cmpl   $0x1869f,-0x4(%rbp)
  401566:	7f 1a                	jg     401582 <_Z2inv+0x32>
  401568:	8b 45 fc             	mov    -0x4(%rbp),%eax
  40156b:	48 98                	cltq   
  40156d:	48 89 c2             	mov    %rax,%rdx
  401570:	48 8d 0d c9 9a 00 00 	lea    0x9ac9(%rip),%rcx        # 40b040 <q>
  401577:	e8 14 1b 00 00       	callq  403090 <_ZN8my_queueIxE4pushEx>
  40157c:	83 45 fc 01          	addl   $0x1,-0x4(%rbp)
  401580:	eb dd                	jmp    40155f <_Z2inv+0xf>
  401582:	90                   	nop
  401583:	48 83 c4 30          	add    $0x30,%rsp
  401587:	5d                   	pop    %rbp
  401588:	c3                   	retq   

0000000000401589 <_Z3addv>:
  401589:	55                   	push   %rbp
  40158a:	48 89 e5             	mov    %rsp,%rbp
  40158d:	48 83 ec 30          	sub    $0x30,%rsp
  401591:	0f b6 05 c0 9a 05 00 	movzbl 0x59ac0(%rip),%eax        # 45b058 <finish>
  401598:	84 c0                	test   %al,%al
  40159a:	75 30                	jne    4015cc <_Z3addv+0x43>
  40159c:	48 8d 45 f0          	lea    -0x10(%rbp),%rax
  4015a0:	48 8d 15 99 9a 00 00 	lea    0x9a99(%rip),%rdx        # 40b040 <q>
  4015a7:	48 89 c1             	mov    %rax,%rcx
  4015aa:	e8 e1 19 00 00       	callq  402f90 <_ZN8my_queueIxE3getEv>
  4015af:	0f b6 45 f8          	movzbl -0x8(%rbp),%eax
  4015b3:	84 c0                	test   %al,%al
  4015b5:	74 da                	je     401591 <_Z3addv+0x8>
  4015b7:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  4015bb:	48 89 c2             	mov    %rax,%rdx
  4015be:	48 8d 0d 83 9a 05 00 	lea    0x59a83(%rip),%rcx        # 45b048 <ans>
  4015c5:	e8 26 2d 00 00       	callq  4042f0 <_ZNSt13__atomic_baseIxEpLEx>
  4015ca:	eb c5                	jmp    401591 <_Z3addv+0x8>
  4015cc:	90                   	nop
  4015cd:	48 83 c4 30          	add    $0x30,%rsp
  4015d1:	5d                   	pop    %rbp
  4015d2:	c3                   	retq   

00000000004015d3 <main>:
  4015d3:	55                   	push   %rbp
  4015d4:	53                   	push   %rbx
  4015d5:	48 83 ec 68          	sub    $0x68,%rsp
  4015d9:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  4015e0:	00 
  4015e1:	e8 aa 03 00 00       	callq  401990 <__main>
  4015e6:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
  4015ea:	48 89 c1             	mov    %rax,%rcx
  4015ed:	e8 7e 42 00 00       	callq  405870 <_ZNSt6vectorISt6threadSaIS0_EEC1Ev>
  4015f2:	48 8d 45 a8          	lea    -0x58(%rbp),%rax
  4015f6:	48 8d 15 8c ff ff ff 	lea    -0x74(%rip),%rdx        # 401589 <_Z3addv>
  4015fd:	48 89 c1             	mov    %rax,%rcx
  401600:	e8 2b 3e 00 00       	callq  405430 <_ZNSt6threadC1IRFvvEJEEEOT_DpOT0_>
  401605:	c7 45 d0 01 00 00 00 	movl   $0x1,-0x30(%rbp)
  40160c:	c7 45 dc 00 00 00 00 	movl   $0x0,-0x24(%rbp)
  401613:	83 7d dc 00          	cmpl   $0x0,-0x24(%rbp)
  401617:	7f 35                	jg     40164e <main+0x7b>
  401619:	48 8d 45 c8          	lea    -0x38(%rbp),%rax
  40161d:	48 8d 15 2c ff ff ff 	lea    -0xd4(%rip),%rdx        # 401550 <_Z2inv>
  401624:	48 89 c1             	mov    %rax,%rcx
  401627:	e8 04 3e 00 00       	callq  405430 <_ZNSt6threadC1IRFvvEJEEEOT_DpOT0_>
  40162c:	48 8d 55 c8          	lea    -0x38(%rbp),%rdx
  401630:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
  401634:	48 89 c1             	mov    %rax,%rcx
  401637:	e8 04 42 00 00       	callq  405840 <_ZNSt6vectorISt6threadSaIS0_EE9push_backEOS0_>
  40163c:	48 8d 45 c8          	lea    -0x38(%rbp),%rax
  401640:	48 89 c1             	mov    %rax,%rcx
  401643:	e8 88 3e 00 00       	callq  4054d0 <_ZNSt6threadD1Ev>
  401648:	83 45 dc 01          	addl   $0x1,-0x24(%rbp)
  40164c:	eb c5                	jmp    401613 <main+0x40>
  40164e:	c7 45 d8 00 00 00 00 	movl   $0x0,-0x28(%rbp)
  401655:	83 7d d8 00          	cmpl   $0x0,-0x28(%rbp)
  401659:	7f 20                	jg     40167b <main+0xa8>
  40165b:	8b 45 d8             	mov    -0x28(%rbp),%eax
  40165e:	48 63 d0             	movslq %eax,%rdx
  401661:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
  401665:	48 89 c1             	mov    %rax,%rcx
  401668:	e8 73 42 00 00       	callq  4058e0 <_ZNSt6vectorISt6threadSaIS0_EEixEy>
  40166d:	48 89 c1             	mov    %rax,%rcx
  401670:	e8 4b 02 00 00       	callq  4018c0 <_ZNSt6thread4joinEv>
  401675:	83 45 d8 01          	addl   $0x1,-0x28(%rbp)
  401679:	eb da                	jmp    401655 <main+0x82>
  40167b:	b9 e8 03 00 00       	mov    $0x3e8,%ecx
  401680:	48 8b 05 d5 ac 05 00 	mov    0x5acd5(%rip),%rax        # 45c35c <__imp_Sleep>
  401687:	ff d0                	callq  *%rax
  401689:	c6 05 c8 99 05 00 01 	movb   $0x1,0x599c8(%rip)        # 45b058 <finish>
  401690:	48 8d 45 a8          	lea    -0x58(%rbp),%rax
  401694:	48 89 c1             	mov    %rax,%rcx
  401697:	e8 24 02 00 00       	callq  4018c0 <_ZNSt6thread4joinEv>
  40169c:	48 8d 0d a5 99 05 00 	lea    0x599a5(%rip),%rcx        # 45b048 <ans>
  4016a3:	e8 e8 1e 00 00       	callq  403590 <_ZNKSt13__atomic_baseIxEcvxEv>
  4016a8:	48 89 c2             	mov    %rax,%rdx
  4016ab:	48 8b 0d 7e 6c 00 00 	mov    0x6c7e(%rip),%rcx        # 408330 <__fu3__ZSt4cout>
  4016b2:	e8 19 02 00 00       	callq  4018d0 <_ZNSolsEx>
  4016b7:	48 8b 15 82 6c 00 00 	mov    0x6c82(%rip),%rdx        # 408340 <.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_>
  4016be:	48 89 c1             	mov    %rax,%rcx
  4016c1:	e8 12 02 00 00       	callq  4018d8 <_ZNSolsEPFRSoS_E>
  4016c6:	c7 45 d4 00 00 00 00 	movl   $0x0,-0x2c(%rbp)
  4016cd:	81 7d d4 9f 86 01 00 	cmpl   $0x1869f,-0x2c(%rbp)
  4016d4:	7f 1a                	jg     4016f0 <main+0x11d>
  4016d6:	8b 45 d4             	mov    -0x2c(%rbp),%eax
  4016d9:	48 98                	cltq   
  4016db:	48 89 c2             	mov    %rax,%rdx
  4016de:	48 8d 0d 6b 99 05 00 	lea    0x5996b(%rip),%rcx        # 45b050 <ans_check>
  4016e5:	e8 06 2c 00 00       	callq  4042f0 <_ZNSt13__atomic_baseIxEpLEx>
  4016ea:	83 45 d4 01          	addl   $0x1,-0x2c(%rbp)
  4016ee:	eb dd                	jmp    4016cd <main+0xfa>
  4016f0:	48 8d 0d 59 99 05 00 	lea    0x59959(%rip),%rcx        # 45b050 <ans_check>
  4016f7:	e8 94 1e 00 00       	callq  403590 <_ZNKSt13__atomic_baseIxEcvxEv>
  4016fc:	48 89 c2             	mov    %rax,%rdx
  4016ff:	48 8d 0d 4a 99 05 00 	lea    0x5994a(%rip),%rcx        # 45b050 <ans_check>
  401706:	e8 85 2b 00 00       	callq  404290 <_ZNSt13__atomic_baseIxEaSEx>
  40170b:	48 8d 0d 3e 99 05 00 	lea    0x5993e(%rip),%rcx        # 45b050 <ans_check>
  401712:	e8 79 1e 00 00       	callq  403590 <_ZNKSt13__atomic_baseIxEcvxEv>
  401717:	48 89 c2             	mov    %rax,%rdx
  40171a:	48 8b 0d 0f 6c 00 00 	mov    0x6c0f(%rip),%rcx        # 408330 <__fu3__ZSt4cout>
  401721:	e8 aa 01 00 00       	callq  4018d0 <_ZNSolsEx>
  401726:	48 8b 15 13 6c 00 00 	mov    0x6c13(%rip),%rdx        # 408340 <.refptr._ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_>
  40172d:	48 89 c1             	mov    %rax,%rcx
  401730:	e8 a3 01 00 00       	callq  4018d8 <_ZNSolsEPFRSoS_E>
  401735:	bb 00 00 00 00       	mov    $0x0,%ebx
  40173a:	48 8d 45 a8          	lea    -0x58(%rbp),%rax
  40173e:	48 89 c1             	mov    %rax,%rcx
  401741:	e8 8a 3d 00 00       	callq  4054d0 <_ZNSt6threadD1Ev>
  401746:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
  40174a:	48 89 c1             	mov    %rax,%rcx
  40174d:	e8 3e 41 00 00       	callq  405890 <_ZNSt6vectorISt6threadSaIS0_EED1Ev>
  401752:	89 d8                	mov    %ebx,%eax
  401754:	eb 3c                	jmp    401792 <main+0x1bf>
  401756:	48 89 c3             	mov    %rax,%rbx
  401759:	48 8d 45 c8          	lea    -0x38(%rbp),%rax
  40175d:	48 89 c1             	mov    %rax,%rcx
  401760:	e8 6b 3d 00 00       	callq  4054d0 <_ZNSt6threadD1Ev>
  401765:	eb 03                	jmp    40176a <main+0x197>
  401767:	48 89 c3             	mov    %rax,%rbx
  40176a:	48 8d 45 a8          	lea    -0x58(%rbp),%rax
  40176e:	48 89 c1             	mov    %rax,%rcx
  401771:	e8 5a 3d 00 00       	callq  4054d0 <_ZNSt6threadD1Ev>
  401776:	eb 03                	jmp    40177b <main+0x1a8>
  401778:	48 89 c3             	mov    %rax,%rbx
  40177b:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
  40177f:	48 89 c1             	mov    %rax,%rcx
  401782:	e8 09 41 00 00       	callq  405890 <_ZNSt6vectorISt6threadSaIS0_EED1Ev>
  401787:	48 89 d8             	mov    %rbx,%rax
  40178a:	48 89 c1             	mov    %rax,%rcx
  40178d:	e8 ce 15 00 00       	callq  402d60 <_Unwind_Resume>
  401792:	48 83 c4 68          	add    $0x68,%rsp
  401796:	5b                   	pop    %rbx
  401797:	5d                   	pop    %rbp
  401798:	c3                   	retq   

0000000000401799 <__tcf_0>:
  401799:	55                   	push   %rbp
  40179a:	48 89 e5             	mov    %rsp,%rbp
  40179d:	48 83 ec 20          	sub    $0x20,%rsp
  4017a1:	48 8d 0d b1 98 05 00 	lea    0x598b1(%rip),%rcx        # 45b059 <_ZStL8__ioinit>
  4017a8:	e8 fb 00 00 00       	callq  4018a8 <_ZNSt8ios_base4InitD1Ev>
  4017ad:	90                   	nop
  4017ae:	48 83 c4 20          	add    $0x20,%rsp
  4017b2:	5d                   	pop    %rbp
  4017b3:	c3                   	retq   

00000000004017b4 <__tcf_1>:
  4017b4:	55                   	push   %rbp
  4017b5:	48 89 e5             	mov    %rsp,%rbp
  4017b8:	48 83 ec 20          	sub    $0x20,%rsp
  4017bc:	48 8d 0d 7d 98 00 00 	lea    0x987d(%rip),%rcx        # 40b040 <q>
  4017c3:	e8 58 19 00 00       	callq  403120 <_ZN8my_queueIxED1Ev>
  4017c8:	90                   	nop
  4017c9:	48 83 c4 20          	add    $0x20,%rsp
  4017cd:	5d                   	pop    %rbp
  4017ce:	c3                   	retq   

00000000004017cf <_Z41__static_initialization_and_destruction_0ii>:
  4017cf:	55                   	push   %rbp
  4017d0:	48 89 e5             	mov    %rsp,%rbp
  4017d3:	48 83 ec 20          	sub    $0x20,%rsp
  4017d7:	89 4d 10             	mov    %ecx,0x10(%rbp)
  4017da:	89 55 18             	mov    %edx,0x18(%rbp)
  4017dd:	83 7d 10 01          	cmpl   $0x1,0x10(%rbp)
  4017e1:	75 39                	jne    40181c <_Z41__static_initialization_and_destruction_0ii+0x4d>
  4017e3:	81 7d 18 ff ff 00 00 	cmpl   $0xffff,0x18(%rbp)
  4017ea:	75 30                	jne    40181c <_Z41__static_initialization_and_destruction_0ii+0x4d>
  4017ec:	48 8d 0d 66 98 05 00 	lea    0x59866(%rip),%rcx        # 45b059 <_ZStL8__ioinit>
  4017f3:	e8 b8 00 00 00       	callq  4018b0 <_ZNSt8ios_base4InitC1Ev>
  4017f8:	48 8d 0d 9a ff ff ff 	lea    -0x66(%rip),%rcx        # 401799 <__tcf_0>
  4017ff:	e8 0c fd ff ff       	callq  401510 <atexit>
  401804:	48 8d 0d 35 98 00 00 	lea    0x9835(%rip),%rcx        # 40b040 <q>
  40180b:	e8 e0 18 00 00       	callq  4030f0 <_ZN8my_queueIxEC1Ev>
  401810:	48 8d 0d 9d ff ff ff 	lea    -0x63(%rip),%rcx        # 4017b4 <__tcf_1>
  401817:	e8 f4 fc ff ff       	callq  401510 <atexit>
  40181c:	90                   	nop
  40181d:	48 83 c4 20          	add    $0x20,%rsp
  401821:	5d                   	pop    %rbp
  401822:	c3                   	retq   

0000000000401823 <_GLOBAL__sub_I_q>:
  401823:	55                   	push   %rbp
  401824:	48 89 e5             	mov    %rsp,%rbp
  401827:	48 83 ec 20          	sub    $0x20,%rsp
  40182b:	ba ff ff 00 00       	mov    $0xffff,%edx
  401830:	b9 01 00 00 00       	mov    $0x1,%ecx
  401835:	e8 95 ff ff ff       	callq  4017cf <_Z41__static_initialization_and_destruction_0ii>
  40183a:	90                   	nop
  40183b:	48 83 c4 20          	add    $0x20,%rsp
  40183f:	5d                   	pop    %rbp
  401840:	c3                   	retq   
  401841:	90                   	nop
  401842:	90                   	nop
  401843:	90                   	nop
  401844:	90                   	nop
  401845:	90                   	nop
  401846:	90                   	nop
  401847:	90                   	nop
  401848:	90                   	nop
  401849:	90                   	nop
  40184a:	90                   	nop
  40184b:	90                   	nop
  40184c:	90                   	nop
  40184d:	90                   	nop
  40184e:	90                   	nop
  40184f:	90                   	nop

0000000000401850 <__gxx_personality_seh0>:
  401850:	ff 25 be ac 05 00    	jmpq   *0x5acbe(%rip)        # 45c514 <__imp___gxx_personality_seh0>
  401856:	90                   	nop
  401857:	90                   	nop

0000000000401858 <__cxa_rethrow>:
  401858:	ff 25 ae ac 05 00    	jmpq   *0x5acae(%rip)        # 45c50c <__imp___cxa_rethrow>
  40185e:	90                   	nop
  40185f:	90                   	nop

0000000000401860 <__cxa_end_catch>:
  401860:	ff 25 9e ac 05 00    	jmpq   *0x5ac9e(%rip)        # 45c504 <__imp___cxa_end_catch>
  401866:	90                   	nop
  401867:	90                   	nop

0000000000401868 <__cxa_begin_catch>:
  401868:	ff 25 8e ac 05 00    	jmpq   *0x5ac8e(%rip)        # 45c4fc <__imp___cxa_begin_catch>
  40186e:	90                   	nop
  40186f:	90                   	nop

0000000000401870 <_Znwy>:
  401870:	ff 25 7e ac 05 00    	jmpq   *0x5ac7e(%rip)        # 45c4f4 <__imp__Znwy>
  401876:	90                   	nop
  401877:	90                   	nop

0000000000401878 <_ZdlPvy>:
  401878:	ff 25 6e ac 05 00    	jmpq   *0x5ac6e(%rip)        # 45c4ec <__imp__ZdlPvy>
  40187e:	90                   	nop
  40187f:	90                   	nop

0000000000401880 <_ZdlPv>:
  401880:	ff 25 5e ac 05 00    	jmpq   *0x5ac5e(%rip)        # 45c4e4 <__imp__ZdlPv>
  401886:	90                   	nop
  401887:	90                   	nop

0000000000401888 <_ZSt9terminatev>:
  401888:	ff 25 36 ac 05 00    	jmpq   *0x5ac36(%rip)        # 45c4c4 <__imp__ZSt9terminatev>
  40188e:	90                   	nop
  40188f:	90                   	nop

0000000000401890 <_ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_>:
  401890:	ff 25 26 ac 05 00    	jmpq   *0x5ac26(%rip)        # 45c4bc <__imp__ZSt4endlIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_>
  401896:	90                   	nop
  401897:	90                   	nop

0000000000401898 <_ZSt20__throw_length_errorPKc>:
  401898:	ff 25 0e ac 05 00    	jmpq   *0x5ac0e(%rip)        # 45c4ac <__imp__ZSt20__throw_length_errorPKc>
  40189e:	90                   	nop
  40189f:	90                   	nop

00000000004018a0 <_ZSt17__throw_bad_allocv>:
  4018a0:	ff 25 fe ab 05 00    	jmpq   *0x5abfe(%rip)        # 45c4a4 <__imp__ZSt17__throw_bad_allocv>
  4018a6:	90                   	nop
  4018a7:	90                   	nop

00000000004018a8 <_ZNSt8ios_base4InitD1Ev>:
  4018a8:	ff 25 ee ab 05 00    	jmpq   *0x5abee(%rip)        # 45c49c <__imp__ZNSt8ios_base4InitD1Ev>
  4018ae:	90                   	nop
  4018af:	90                   	nop

00000000004018b0 <_ZNSt8ios_base4InitC1Ev>:
  4018b0:	ff 25 de ab 05 00    	jmpq   *0x5abde(%rip)        # 45c494 <__imp__ZNSt8ios_base4InitC1Ev>
  4018b6:	90                   	nop
  4018b7:	90                   	nop

00000000004018b8 <_ZNSt6thread6_StateD2Ev>:
  4018b8:	ff 25 ce ab 05 00    	jmpq   *0x5abce(%rip)        # 45c48c <__imp__ZNSt6thread6_StateD2Ev>
  4018be:	90                   	nop
  4018bf:	90                   	nop

00000000004018c0 <_ZNSt6thread4joinEv>:
  4018c0:	ff 25 be ab 05 00    	jmpq   *0x5abbe(%rip)        # 45c484 <__imp__ZNSt6thread4joinEv>
  4018c6:	90                   	nop
  4018c7:	90                   	nop

00000000004018c8 <_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE>:
  4018c8:	ff 25 ae ab 05 00    	jmpq   *0x5abae(%rip)        # 45c47c <__imp__ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE>
  4018ce:	90                   	nop
  4018cf:	90                   	nop

00000000004018d0 <_ZNSolsEx>:
  4018d0:	ff 25 9e ab 05 00    	jmpq   *0x5ab9e(%rip)        # 45c474 <__imp__ZNSolsEx>
  4018d6:	90                   	nop
  4018d7:	90                   	nop

00000000004018d8 <_ZNSolsEPFRSoS_E>:
  4018d8:	ff 25 8e ab 05 00    	jmpq   *0x5ab8e(%rip)        # 45c46c <__imp__ZNSolsEPFRSoS_E>
  4018de:	90                   	nop
  4018df:	90                   	nop

00000000004018e0 <__do_global_dtors>:
  4018e0:	48 83 ec 28          	sub    $0x28,%rsp
  4018e4:	48 8b 05 25 57 00 00 	mov    0x5725(%rip),%rax        # 407010 <p.93846>
  4018eb:	48 8b 00             	mov    (%rax),%rax
  4018ee:	48 85 c0             	test   %rax,%rax
  4018f1:	74 1d                	je     401910 <__do_global_dtors+0x30>
  4018f3:	ff d0                	callq  *%rax
  4018f5:	48 8b 05 14 57 00 00 	mov    0x5714(%rip),%rax        # 407010 <p.93846>
  4018fc:	48 8d 50 08          	lea    0x8(%rax),%rdx
  401900:	48 8b 40 08          	mov    0x8(%rax),%rax
  401904:	48 89 15 05 57 00 00 	mov    %rdx,0x5705(%rip)        # 407010 <p.93846>
  40190b:	48 85 c0             	test   %rax,%rax
  40190e:	75 e3                	jne    4018f3 <__do_global_dtors+0x13>
  401910:	48 83 c4 28          	add    $0x28,%rsp
  401914:	c3                   	retq   
  401915:	90                   	nop
  401916:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40191d:	00 00 00 

0000000000401920 <__do_global_ctors>:
  401920:	56                   	push   %rsi
  401921:	53                   	push   %rbx
  401922:	48 83 ec 28          	sub    $0x28,%rsp
  401926:	48 8b 0d 33 6a 00 00 	mov    0x6a33(%rip),%rcx        # 408360 <.refptr.__CTOR_LIST__>
  40192d:	48 8b 11             	mov    (%rcx),%rdx
  401930:	83 fa ff             	cmp    $0xffffffff,%edx
  401933:	89 d0                	mov    %edx,%eax
  401935:	74 39                	je     401970 <__do_global_ctors+0x50>
  401937:	85 c0                	test   %eax,%eax
  401939:	74 20                	je     40195b <__do_global_ctors+0x3b>
  40193b:	89 c2                	mov    %eax,%edx
  40193d:	83 e8 01             	sub    $0x1,%eax
  401940:	48 8d 1c d1          	lea    (%rcx,%rdx,8),%rbx
  401944:	48 29 c2             	sub    %rax,%rdx
  401947:	48 8d 74 d1 f8       	lea    -0x8(%rcx,%rdx,8),%rsi
  40194c:	0f 1f 40 00          	nopl   0x0(%rax)
  401950:	ff 13                	callq  *(%rbx)
  401952:	48 83 eb 08          	sub    $0x8,%rbx
  401956:	48 39 f3             	cmp    %rsi,%rbx
  401959:	75 f5                	jne    401950 <__do_global_ctors+0x30>
  40195b:	48 8d 0d 7e ff ff ff 	lea    -0x82(%rip),%rcx        # 4018e0 <__do_global_dtors>
  401962:	48 83 c4 28          	add    $0x28,%rsp
  401966:	5b                   	pop    %rbx
  401967:	5e                   	pop    %rsi
  401968:	e9 a3 fb ff ff       	jmpq   401510 <atexit>
  40196d:	0f 1f 00             	nopl   (%rax)
  401970:	31 c0                	xor    %eax,%eax
  401972:	eb 02                	jmp    401976 <__do_global_ctors+0x56>
  401974:	89 d0                	mov    %edx,%eax
  401976:	44 8d 40 01          	lea    0x1(%rax),%r8d
  40197a:	4a 83 3c c1 00       	cmpq   $0x0,(%rcx,%r8,8)
  40197f:	4c 89 c2             	mov    %r8,%rdx
  401982:	75 f0                	jne    401974 <__do_global_ctors+0x54>
  401984:	eb b1                	jmp    401937 <__do_global_ctors+0x17>
  401986:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40198d:	00 00 00 

0000000000401990 <__main>:
  401990:	8b 05 ca 96 05 00    	mov    0x596ca(%rip),%eax        # 45b060 <initialized>
  401996:	85 c0                	test   %eax,%eax
  401998:	74 06                	je     4019a0 <__main+0x10>
  40199a:	c3                   	retq   
  40199b:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4019a0:	c7 05 b6 96 05 00 01 	movl   $0x1,0x596b6(%rip)        # 45b060 <initialized>
  4019a7:	00 00 00 
  4019aa:	e9 71 ff ff ff       	jmpq   401920 <__do_global_ctors>
  4019af:	90                   	nop

00000000004019b0 <my_lconv_init>:
  4019b0:	48 ff 25 fd a9 05 00 	rex.W jmpq *0x5a9fd(%rip)        # 45c3b4 <__imp___lconv_init>
  4019b7:	90                   	nop
  4019b8:	90                   	nop
  4019b9:	90                   	nop
  4019ba:	90                   	nop
  4019bb:	90                   	nop
  4019bc:	90                   	nop
  4019bd:	90                   	nop
  4019be:	90                   	nop
  4019bf:	90                   	nop

00000000004019c0 <_setargv>:
  4019c0:	31 c0                	xor    %eax,%eax
  4019c2:	c3                   	retq   
  4019c3:	90                   	nop
  4019c4:	90                   	nop
  4019c5:	90                   	nop
  4019c6:	90                   	nop
  4019c7:	90                   	nop
  4019c8:	90                   	nop
  4019c9:	90                   	nop
  4019ca:	90                   	nop
  4019cb:	90                   	nop
  4019cc:	90                   	nop
  4019cd:	90                   	nop
  4019ce:	90                   	nop
  4019cf:	90                   	nop

00000000004019d0 <__security_init_cookie>:
  4019d0:	41 54                	push   %r12
  4019d2:	55                   	push   %rbp
  4019d3:	57                   	push   %rdi
  4019d4:	56                   	push   %rsi
  4019d5:	53                   	push   %rbx
  4019d6:	48 83 ec 30          	sub    $0x30,%rsp
  4019da:	48 8b 1d cf 56 00 00 	mov    0x56cf(%rip),%rbx        # 4070b0 <__security_cookie>
  4019e1:	48 b8 32 a2 df 2d 99 	movabs $0x2b992ddfa232,%rax
  4019e8:	2b 00 00 
  4019eb:	48 39 c3             	cmp    %rax,%rbx
  4019ee:	48 c7 44 24 20 00 00 	movq   $0x0,0x20(%rsp)
  4019f5:	00 00 
  4019f7:	74 17                	je     401a10 <__security_init_cookie+0x40>
  4019f9:	48 f7 d3             	not    %rbx
  4019fc:	48 89 1d bd 56 00 00 	mov    %rbx,0x56bd(%rip)        # 4070c0 <__security_cookie_complement>
  401a03:	48 83 c4 30          	add    $0x30,%rsp
  401a07:	5b                   	pop    %rbx
  401a08:	5e                   	pop    %rsi
  401a09:	5f                   	pop    %rdi
  401a0a:	5d                   	pop    %rbp
  401a0b:	41 5c                	pop    %r12
  401a0d:	c3                   	retq   
  401a0e:	66 90                	xchg   %ax,%ax
  401a10:	48 8d 4c 24 20       	lea    0x20(%rsp),%rcx
  401a15:	ff 15 f1 a8 05 00    	callq  *0x5a8f1(%rip)        # 45c30c <__imp_GetSystemTimeAsFileTime>
  401a1b:	48 8b 74 24 20       	mov    0x20(%rsp),%rsi
  401a20:	ff 15 c6 a8 05 00    	callq  *0x5a8c6(%rip)        # 45c2ec <__imp_GetCurrentProcessId>
  401a26:	41 89 c4             	mov    %eax,%r12d
  401a29:	ff 15 c5 a8 05 00    	callq  *0x5a8c5(%rip)        # 45c2f4 <__imp_GetCurrentThreadId>
  401a2f:	89 c5                	mov    %eax,%ebp
  401a31:	ff 15 dd a8 05 00    	callq  *0x5a8dd(%rip)        # 45c314 <__imp_GetTickCount>
  401a37:	48 8d 4c 24 28       	lea    0x28(%rsp),%rcx
  401a3c:	89 c7                	mov    %eax,%edi
  401a3e:	ff 15 e8 a8 05 00    	callq  *0x5a8e8(%rip)        # 45c32c <__imp_QueryPerformanceCounter>
  401a44:	48 33 74 24 28       	xor    0x28(%rsp),%rsi
  401a49:	44 89 e0             	mov    %r12d,%eax
  401a4c:	48 ba ff ff ff ff ff 	movabs $0xffffffffffff,%rdx
  401a53:	ff 00 00 
  401a56:	48 31 f0             	xor    %rsi,%rax
  401a59:	89 ee                	mov    %ebp,%esi
  401a5b:	48 31 c6             	xor    %rax,%rsi
  401a5e:	89 f8                	mov    %edi,%eax
  401a60:	48 31 f0             	xor    %rsi,%rax
  401a63:	48 21 d0             	and    %rdx,%rax
  401a66:	48 39 d8             	cmp    %rbx,%rax
  401a69:	74 25                	je     401a90 <__security_init_cookie+0xc0>
  401a6b:	48 89 c2             	mov    %rax,%rdx
  401a6e:	48 f7 d2             	not    %rdx
  401a71:	48 89 05 38 56 00 00 	mov    %rax,0x5638(%rip)        # 4070b0 <__security_cookie>
  401a78:	48 89 15 41 56 00 00 	mov    %rdx,0x5641(%rip)        # 4070c0 <__security_cookie_complement>
  401a7f:	48 83 c4 30          	add    $0x30,%rsp
  401a83:	5b                   	pop    %rbx
  401a84:	5e                   	pop    %rsi
  401a85:	5f                   	pop    %rdi
  401a86:	5d                   	pop    %rbp
  401a87:	41 5c                	pop    %r12
  401a89:	c3                   	retq   
  401a8a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  401a90:	48 ba cc 5d 20 d2 66 	movabs $0xffffd466d2205dcc,%rdx
  401a97:	d4 ff ff 
  401a9a:	48 b8 33 a2 df 2d 99 	movabs $0x2b992ddfa233,%rax
  401aa1:	2b 00 00 
  401aa4:	eb cb                	jmp    401a71 <__security_init_cookie+0xa1>
  401aa6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  401aad:	00 00 00 

0000000000401ab0 <__report_gsfailure>:
  401ab0:	55                   	push   %rbp
  401ab1:	56                   	push   %rsi
  401ab2:	53                   	push   %rbx
  401ab3:	48 89 e5             	mov    %rsp,%rbp
  401ab6:	48 83 ec 70          	sub    $0x70,%rsp
  401aba:	48 89 ce             	mov    %rcx,%rsi
  401abd:	48 8d 0d bc 95 05 00 	lea    0x595bc(%rip),%rcx        # 45b080 <GS_ContextRecord>
  401ac4:	ff 15 72 a8 05 00    	callq  *0x5a872(%rip)        # 45c33c <__imp_RtlCaptureContext>
  401aca:	48 8b 1d a7 96 05 00 	mov    0x596a7(%rip),%rbx        # 45b178 <GS_ContextRecord+0xf8>
  401ad1:	48 8d 55 d8          	lea    -0x28(%rbp),%rdx
  401ad5:	45 31 c0             	xor    %r8d,%r8d
  401ad8:	48 89 d9             	mov    %rbx,%rcx
  401adb:	ff 15 63 a8 05 00    	callq  *0x5a863(%rip)        # 45c344 <__imp_RtlLookupFunctionEntry>
  401ae1:	48 85 c0             	test   %rax,%rax
  401ae4:	0f 84 a3 00 00 00    	je     401b8d <__report_gsfailure+0xdd>
  401aea:	48 8d 55 e0          	lea    -0x20(%rbp),%rdx
  401aee:	49 89 c1             	mov    %rax,%r9
  401af1:	49 89 d8             	mov    %rbx,%r8
  401af4:	48 c7 44 24 38 00 00 	movq   $0x0,0x38(%rsp)
  401afb:	00 00 
  401afd:	48 8d 0d 7c 95 05 00 	lea    0x5957c(%rip),%rcx        # 45b080 <GS_ContextRecord>
  401b04:	48 89 54 24 30       	mov    %rdx,0x30(%rsp)
  401b09:	48 8d 55 e8          	lea    -0x18(%rbp),%rdx
  401b0d:	48 89 4c 24 20       	mov    %rcx,0x20(%rsp)
  401b12:	31 c9                	xor    %ecx,%ecx
  401b14:	48 89 54 24 28       	mov    %rdx,0x28(%rsp)
  401b19:	48 8b 55 d8          	mov    -0x28(%rbp),%rdx
  401b1d:	ff 15 29 a8 05 00    	callq  *0x5a829(%rip)        # 45c34c <__imp_RtlVirtualUnwind>
  401b23:	48 8b 05 4e 96 05 00 	mov    0x5964e(%rip),%rax        # 45b178 <GS_ContextRecord+0xf8>
  401b2a:	31 c9                	xor    %ecx,%ecx
  401b2c:	48 89 35 cd 95 05 00 	mov    %rsi,0x595cd(%rip)        # 45b100 <GS_ContextRecord+0x80>
  401b33:	48 89 05 36 9a 05 00 	mov    %rax,0x59a36(%rip)        # 45b570 <GS_ExceptionRecord+0x10>
  401b3a:	48 b8 09 04 00 c0 01 	movabs $0x1c0000409,%rax
  401b41:	00 00 00 
  401b44:	48 89 05 15 9a 05 00 	mov    %rax,0x59a15(%rip)        # 45b560 <GS_ExceptionRecord>
  401b4b:	48 8b 05 5e 55 00 00 	mov    0x555e(%rip),%rax        # 4070b0 <__security_cookie>
  401b52:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
  401b56:	48 8b 05 63 55 00 00 	mov    0x5563(%rip),%rax        # 4070c0 <__security_cookie_complement>
  401b5d:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  401b61:	ff 15 ed a7 05 00    	callq  *0x5a7ed(%rip)        # 45c354 <__imp_SetUnhandledExceptionFilter>
  401b67:	48 8d 0d c2 64 00 00 	lea    0x64c2(%rip),%rcx        # 408030 <GS_ExceptionPointers>
  401b6e:	ff 15 00 a8 05 00    	callq  *0x5a800(%rip)        # 45c374 <__imp_UnhandledExceptionFilter>
  401b74:	ff 15 6a a7 05 00    	callq  *0x5a76a(%rip)        # 45c2e4 <__imp_GetCurrentProcess>
  401b7a:	ba 09 04 00 c0       	mov    $0xc0000409,%edx
  401b7f:	48 89 c1             	mov    %rax,%rcx
  401b82:	ff 15 dc a7 05 00    	callq  *0x5a7dc(%rip)        # 45c364 <__imp_TerminateProcess>
  401b88:	e8 83 12 00 00       	callq  402e10 <abort>
  401b8d:	48 8b 45 18          	mov    0x18(%rbp),%rax
  401b91:	48 89 05 e0 95 05 00 	mov    %rax,0x595e0(%rip)        # 45b178 <GS_ContextRecord+0xf8>
  401b98:	48 8d 45 08          	lea    0x8(%rbp),%rax
  401b9c:	48 89 05 75 95 05 00 	mov    %rax,0x59575(%rip)        # 45b118 <GS_ContextRecord+0x98>
  401ba3:	e9 7b ff ff ff       	jmpq   401b23 <__report_gsfailure+0x73>
  401ba8:	90                   	nop
  401ba9:	90                   	nop
  401baa:	90                   	nop
  401bab:	90                   	nop
  401bac:	90                   	nop
  401bad:	90                   	nop
  401bae:	90                   	nop
  401baf:	90                   	nop

0000000000401bb0 <__dyn_tls_dtor>:
  401bb0:	48 83 ec 28          	sub    $0x28,%rsp
  401bb4:	83 fa 03             	cmp    $0x3,%edx
  401bb7:	74 17                	je     401bd0 <__dyn_tls_dtor+0x20>
  401bb9:	85 d2                	test   %edx,%edx
  401bbb:	74 13                	je     401bd0 <__dyn_tls_dtor+0x20>
  401bbd:	b8 01 00 00 00       	mov    $0x1,%eax
  401bc2:	48 83 c4 28          	add    $0x28,%rsp
  401bc6:	c3                   	retq   
  401bc7:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  401bce:	00 00 
  401bd0:	e8 cb 0c 00 00       	callq  4028a0 <__mingw_TLScallback>
  401bd5:	b8 01 00 00 00       	mov    $0x1,%eax
  401bda:	48 83 c4 28          	add    $0x28,%rsp
  401bde:	c3                   	retq   
  401bdf:	90                   	nop

0000000000401be0 <__dyn_tls_init>:
  401be0:	56                   	push   %rsi
  401be1:	53                   	push   %rbx
  401be2:	48 83 ec 28          	sub    $0x28,%rsp
  401be6:	48 8b 05 23 67 00 00 	mov    0x6723(%rip),%rax        # 408310 <.refptr._CRT_MT>
  401bed:	83 38 02             	cmpl   $0x2,(%rax)
  401bf0:	74 06                	je     401bf8 <__dyn_tls_init+0x18>
  401bf2:	c7 00 02 00 00 00    	movl   $0x2,(%rax)
  401bf8:	83 fa 02             	cmp    $0x2,%edx
  401bfb:	74 13                	je     401c10 <__dyn_tls_init+0x30>
  401bfd:	83 fa 01             	cmp    $0x1,%edx
  401c00:	74 40                	je     401c42 <__dyn_tls_init+0x62>
  401c02:	b8 01 00 00 00       	mov    $0x1,%eax
  401c07:	48 83 c4 28          	add    $0x28,%rsp
  401c0b:	5b                   	pop    %rbx
  401c0c:	5e                   	pop    %rsi
  401c0d:	c3                   	retq   
  401c0e:	66 90                	xchg   %ax,%ax
  401c10:	48 8d 1d 49 b4 05 00 	lea    0x5b449(%rip),%rbx        # 45d060 <__xd_z>
  401c17:	48 8d 35 42 b4 05 00 	lea    0x5b442(%rip),%rsi        # 45d060 <__xd_z>
  401c1e:	48 39 de             	cmp    %rbx,%rsi
  401c21:	74 df                	je     401c02 <__dyn_tls_init+0x22>
  401c23:	48 8b 03             	mov    (%rbx),%rax
  401c26:	48 85 c0             	test   %rax,%rax
  401c29:	74 02                	je     401c2d <__dyn_tls_init+0x4d>
  401c2b:	ff d0                	callq  *%rax
  401c2d:	48 83 c3 08          	add    $0x8,%rbx
  401c31:	48 39 de             	cmp    %rbx,%rsi
  401c34:	75 ed                	jne    401c23 <__dyn_tls_init+0x43>
  401c36:	b8 01 00 00 00       	mov    $0x1,%eax
  401c3b:	48 83 c4 28          	add    $0x28,%rsp
  401c3f:	5b                   	pop    %rbx
  401c40:	5e                   	pop    %rsi
  401c41:	c3                   	retq   
  401c42:	e8 59 0c 00 00       	callq  4028a0 <__mingw_TLScallback>
  401c47:	b8 01 00 00 00       	mov    $0x1,%eax
  401c4c:	48 83 c4 28          	add    $0x28,%rsp
  401c50:	5b                   	pop    %rbx
  401c51:	5e                   	pop    %rsi
  401c52:	c3                   	retq   
  401c53:	0f 1f 00             	nopl   (%rax)
  401c56:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  401c5d:	00 00 00 

0000000000401c60 <__tlregdtor>:
  401c60:	31 c0                	xor    %eax,%eax
  401c62:	c3                   	retq   
  401c63:	90                   	nop
  401c64:	90                   	nop
  401c65:	90                   	nop
  401c66:	90                   	nop
  401c67:	90                   	nop
  401c68:	90                   	nop
  401c69:	90                   	nop
  401c6a:	90                   	nop
  401c6b:	90                   	nop
  401c6c:	90                   	nop
  401c6d:	90                   	nop
  401c6e:	90                   	nop
  401c6f:	90                   	nop

0000000000401c70 <__mingw_raise_matherr>:
  401c70:	48 83 ec 58          	sub    $0x58,%rsp
  401c74:	48 8b 05 a5 99 05 00 	mov    0x599a5(%rip),%rax        # 45b620 <stUserMathErr>
  401c7b:	48 85 c0             	test   %rax,%rax
  401c7e:	74 2c                	je     401cac <__mingw_raise_matherr+0x3c>
  401c80:	f2 0f 10 84 24 80 00 	movsd  0x80(%rsp),%xmm0
  401c87:	00 00 
  401c89:	89 4c 24 20          	mov    %ecx,0x20(%rsp)
  401c8d:	48 8d 4c 24 20       	lea    0x20(%rsp),%rcx
  401c92:	48 89 54 24 28       	mov    %rdx,0x28(%rsp)
  401c97:	f2 0f 11 54 24 30    	movsd  %xmm2,0x30(%rsp)
  401c9d:	f2 0f 11 5c 24 38    	movsd  %xmm3,0x38(%rsp)
  401ca3:	f2 0f 11 44 24 40    	movsd  %xmm0,0x40(%rsp)
  401ca9:	ff d0                	callq  *%rax
  401cab:	90                   	nop
  401cac:	48 83 c4 58          	add    $0x58,%rsp
  401cb0:	c3                   	retq   
  401cb1:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  401cb6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  401cbd:	00 00 00 

0000000000401cc0 <__mingw_setusermatherr>:
  401cc0:	48 89 0d 59 99 05 00 	mov    %rcx,0x59959(%rip)        # 45b620 <stUserMathErr>
  401cc7:	e9 6c 11 00 00       	jmpq   402e38 <__setusermatherr>
  401ccc:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000401cd0 <_matherr>:
  401cd0:	56                   	push   %rsi
  401cd1:	53                   	push   %rbx
  401cd2:	48 83 ec 78          	sub    $0x78,%rsp
  401cd6:	0f 29 74 24 40       	movaps %xmm6,0x40(%rsp)
  401cdb:	0f 29 7c 24 50       	movaps %xmm7,0x50(%rsp)
  401ce0:	44 0f 29 44 24 60    	movaps %xmm8,0x60(%rsp)
  401ce6:	83 39 06             	cmpl   $0x6,(%rcx)
  401ce9:	0f 87 d1 00 00 00    	ja     401dc0 <_matherr+0xf0>
  401cef:	8b 01                	mov    (%rcx),%eax
  401cf1:	48 8d 15 cc 64 00 00 	lea    0x64cc(%rip),%rdx        # 4081c4 <.rdata+0x124>
  401cf8:	48 63 04 82          	movslq (%rdx,%rax,4),%rax
  401cfc:	48 01 d0             	add    %rdx,%rax
  401cff:	ff e0                	jmpq   *%rax
  401d01:	48 8d 1d 98 63 00 00 	lea    0x6398(%rip),%rbx        # 4080a0 <.rdata>
  401d08:	48 8b 71 08          	mov    0x8(%rcx),%rsi
  401d0c:	f2 44 0f 10 41 20    	movsd  0x20(%rcx),%xmm8
  401d12:	f2 0f 10 79 18       	movsd  0x18(%rcx),%xmm7
  401d17:	f2 0f 10 71 10       	movsd  0x10(%rcx),%xmm6
  401d1c:	b9 02 00 00 00       	mov    $0x2,%ecx
  401d21:	e8 3a 11 00 00       	callq  402e60 <__acrt_iob_func>
  401d26:	f2 44 0f 11 44 24 30 	movsd  %xmm8,0x30(%rsp)
  401d2d:	49 89 f1             	mov    %rsi,%r9
  401d30:	49 89 d8             	mov    %rbx,%r8
  401d33:	f2 0f 11 7c 24 28    	movsd  %xmm7,0x28(%rsp)
  401d39:	48 8d 15 58 64 00 00 	lea    0x6458(%rip),%rdx        # 408198 <.rdata+0xf8>
  401d40:	48 89 c1             	mov    %rax,%rcx
  401d43:	f2 0f 11 74 24 20    	movsd  %xmm6,0x20(%rsp)
  401d49:	e8 aa 10 00 00       	callq  402df8 <fprintf>
  401d4e:	90                   	nop
  401d4f:	0f 28 74 24 40       	movaps 0x40(%rsp),%xmm6
  401d54:	31 c0                	xor    %eax,%eax
  401d56:	0f 28 7c 24 50       	movaps 0x50(%rsp),%xmm7
  401d5b:	44 0f 28 44 24 60    	movaps 0x60(%rsp),%xmm8
  401d61:	48 83 c4 78          	add    $0x78,%rsp
  401d65:	5b                   	pop    %rbx
  401d66:	5e                   	pop    %rsi
  401d67:	c3                   	retq   
  401d68:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  401d6f:	00 
  401d70:	48 8d 1d 48 63 00 00 	lea    0x6348(%rip),%rbx        # 4080bf <.rdata+0x1f>
  401d77:	eb 8f                	jmp    401d08 <_matherr+0x38>
  401d79:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  401d80:	48 8d 1d 59 63 00 00 	lea    0x6359(%rip),%rbx        # 4080e0 <.rdata+0x40>
  401d87:	e9 7c ff ff ff       	jmpq   401d08 <_matherr+0x38>
  401d8c:	0f 1f 40 00          	nopl   0x0(%rax)
  401d90:	48 8d 1d b9 63 00 00 	lea    0x63b9(%rip),%rbx        # 408150 <.rdata+0xb0>
  401d97:	e9 6c ff ff ff       	jmpq   401d08 <_matherr+0x38>
  401d9c:	0f 1f 40 00          	nopl   0x0(%rax)
  401da0:	48 8d 1d 81 63 00 00 	lea    0x6381(%rip),%rbx        # 408128 <.rdata+0x88>
  401da7:	e9 5c ff ff ff       	jmpq   401d08 <_matherr+0x38>
  401dac:	0f 1f 40 00          	nopl   0x0(%rax)
  401db0:	48 8d 1d 49 63 00 00 	lea    0x6349(%rip),%rbx        # 408100 <.rdata+0x60>
  401db7:	e9 4c ff ff ff       	jmpq   401d08 <_matherr+0x38>
  401dbc:	0f 1f 40 00          	nopl   0x0(%rax)
  401dc0:	48 8d 1d bf 63 00 00 	lea    0x63bf(%rip),%rbx        # 408186 <.rdata+0xe6>
  401dc7:	e9 3c ff ff ff       	jmpq   401d08 <_matherr+0x38>
  401dcc:	90                   	nop
  401dcd:	90                   	nop
  401dce:	90                   	nop
  401dcf:	90                   	nop

0000000000401dd0 <_fpreset>:
  401dd0:	db e3                	fninit 
  401dd2:	c3                   	retq   
  401dd3:	90                   	nop
  401dd4:	90                   	nop
  401dd5:	90                   	nop
  401dd6:	90                   	nop
  401dd7:	90                   	nop
  401dd8:	90                   	nop
  401dd9:	90                   	nop
  401dda:	90                   	nop
  401ddb:	90                   	nop
  401ddc:	90                   	nop
  401ddd:	90                   	nop
  401dde:	90                   	nop
  401ddf:	90                   	nop

0000000000401de0 <_decode_pointer>:
  401de0:	48 89 c8             	mov    %rcx,%rax
  401de3:	c3                   	retq   
  401de4:	66 90                	xchg   %ax,%ax
  401de6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  401ded:	00 00 00 

0000000000401df0 <_encode_pointer>:
  401df0:	48 89 c8             	mov    %rcx,%rax
  401df3:	c3                   	retq   
  401df4:	90                   	nop
  401df5:	90                   	nop
  401df6:	90                   	nop
  401df7:	90                   	nop
  401df8:	90                   	nop
  401df9:	90                   	nop
  401dfa:	90                   	nop
  401dfb:	90                   	nop
  401dfc:	90                   	nop
  401dfd:	90                   	nop
  401dfe:	90                   	nop
  401dff:	90                   	nop

0000000000401e00 <__write_memory.part.0>:
  401e00:	41 54                	push   %r12
  401e02:	55                   	push   %rbp
  401e03:	57                   	push   %rdi
  401e04:	56                   	push   %rsi
  401e05:	53                   	push   %rbx
  401e06:	48 83 ec 50          	sub    $0x50,%rsp
  401e0a:	48 63 35 33 98 05 00 	movslq 0x59833(%rip),%rsi        # 45b644 <maxSections>
  401e11:	85 f6                	test   %esi,%esi
  401e13:	48 89 cb             	mov    %rcx,%rbx
  401e16:	48 89 d5             	mov    %rdx,%rbp
  401e19:	4c 89 c7             	mov    %r8,%rdi
  401e1c:	0f 8e 66 01 00 00    	jle    401f88 <__write_memory.part.0+0x188>
  401e22:	48 8b 05 1f 98 05 00 	mov    0x5981f(%rip),%rax        # 45b648 <the_secs>
  401e29:	31 c9                	xor    %ecx,%ecx
  401e2b:	48 83 c0 18          	add    $0x18,%rax
  401e2f:	90                   	nop
  401e30:	48 8b 10             	mov    (%rax),%rdx
  401e33:	48 39 d3             	cmp    %rdx,%rbx
  401e36:	72 14                	jb     401e4c <__write_memory.part.0+0x4c>
  401e38:	4c 8b 40 08          	mov    0x8(%rax),%r8
  401e3c:	45 8b 40 08          	mov    0x8(%r8),%r8d
  401e40:	4c 01 c2             	add    %r8,%rdx
  401e43:	48 39 d3             	cmp    %rdx,%rbx
  401e46:	0f 82 89 00 00 00    	jb     401ed5 <__write_memory.part.0+0xd5>
  401e4c:	83 c1 01             	add    $0x1,%ecx
  401e4f:	48 83 c0 28          	add    $0x28,%rax
  401e53:	39 f1                	cmp    %esi,%ecx
  401e55:	75 d9                	jne    401e30 <__write_memory.part.0+0x30>
  401e57:	48 89 d9             	mov    %rbx,%rcx
  401e5a:	e8 41 0c 00 00       	callq  402aa0 <__mingw_GetSectionForAddress>
  401e5f:	48 85 c0             	test   %rax,%rax
  401e62:	49 89 c4             	mov    %rax,%r12
  401e65:	0f 84 52 01 00 00    	je     401fbd <__write_memory.part.0+0x1bd>
  401e6b:	48 8b 05 d6 97 05 00 	mov    0x597d6(%rip),%rax        # 45b648 <the_secs>
  401e72:	48 8d 34 b6          	lea    (%rsi,%rsi,4),%rsi
  401e76:	48 c1 e6 03          	shl    $0x3,%rsi
  401e7a:	48 01 f0             	add    %rsi,%rax
  401e7d:	4c 89 60 20          	mov    %r12,0x20(%rax)
  401e81:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
  401e87:	e8 44 0d 00 00       	callq  402bd0 <_GetPEImageBase>
  401e8c:	41 8b 4c 24 0c       	mov    0xc(%r12),%ecx
  401e91:	48 8d 54 24 20       	lea    0x20(%rsp),%rdx
  401e96:	41 b8 30 00 00 00    	mov    $0x30,%r8d
  401e9c:	48 01 c1             	add    %rax,%rcx
  401e9f:	48 8b 05 a2 97 05 00 	mov    0x597a2(%rip),%rax        # 45b648 <the_secs>
  401ea6:	48 89 4c 30 18       	mov    %rcx,0x18(%rax,%rsi,1)
  401eab:	ff 15 d3 a4 05 00    	callq  *0x5a4d3(%rip)        # 45c384 <__imp_VirtualQuery>
  401eb1:	48 85 c0             	test   %rax,%rax
  401eb4:	0f 84 e6 00 00 00    	je     401fa0 <__write_memory.part.0+0x1a0>
  401eba:	8b 44 24 44          	mov    0x44(%rsp),%eax
  401ebe:	8d 50 fc             	lea    -0x4(%rax),%edx
  401ec1:	83 e2 fb             	and    $0xfffffffb,%edx
  401ec4:	74 08                	je     401ece <__write_memory.part.0+0xce>
  401ec6:	83 e8 40             	sub    $0x40,%eax
  401ec9:	83 e0 bf             	and    $0xffffffbf,%eax
  401ecc:	75 62                	jne    401f30 <__write_memory.part.0+0x130>
  401ece:	83 05 6f 97 05 00 01 	addl   $0x1,0x5976f(%rip)        # 45b644 <maxSections>
  401ed5:	83 ff 08             	cmp    $0x8,%edi
  401ed8:	73 29                	jae    401f03 <__write_memory.part.0+0x103>
  401eda:	40 f6 c7 04          	test   $0x4,%dil
  401ede:	0f 85 90 00 00 00    	jne    401f74 <__write_memory.part.0+0x174>
  401ee4:	85 ff                	test   %edi,%edi
  401ee6:	74 10                	je     401ef8 <__write_memory.part.0+0xf8>
  401ee8:	0f b6 45 00          	movzbl 0x0(%rbp),%eax
  401eec:	40 f6 c7 02          	test   $0x2,%dil
  401ef0:	88 03                	mov    %al,(%rbx)
  401ef2:	0f 85 97 00 00 00    	jne    401f8f <__write_memory.part.0+0x18f>
  401ef8:	48 83 c4 50          	add    $0x50,%rsp
  401efc:	5b                   	pop    %rbx
  401efd:	5e                   	pop    %rsi
  401efe:	5f                   	pop    %rdi
  401eff:	5d                   	pop    %rbp
  401f00:	41 5c                	pop    %r12
  401f02:	c3                   	retq   
  401f03:	89 f8                	mov    %edi,%eax
  401f05:	83 ef 01             	sub    $0x1,%edi
  401f08:	48 8b 54 05 f8       	mov    -0x8(%rbp,%rax,1),%rdx
  401f0d:	83 ff 08             	cmp    $0x8,%edi
  401f10:	48 89 54 03 f8       	mov    %rdx,-0x8(%rbx,%rax,1)
  401f15:	72 e1                	jb     401ef8 <__write_memory.part.0+0xf8>
  401f17:	83 e7 f8             	and    $0xfffffff8,%edi
  401f1a:	31 c0                	xor    %eax,%eax
  401f1c:	89 c2                	mov    %eax,%edx
  401f1e:	83 c0 08             	add    $0x8,%eax
  401f21:	48 8b 4c 15 00       	mov    0x0(%rbp,%rdx,1),%rcx
  401f26:	39 f8                	cmp    %edi,%eax
  401f28:	48 89 0c 13          	mov    %rcx,(%rbx,%rdx,1)
  401f2c:	72 ee                	jb     401f1c <__write_memory.part.0+0x11c>
  401f2e:	eb c8                	jmp    401ef8 <__write_memory.part.0+0xf8>
  401f30:	48 03 35 11 97 05 00 	add    0x59711(%rip),%rsi        # 45b648 <the_secs>
  401f37:	41 b8 40 00 00 00    	mov    $0x40,%r8d
  401f3d:	48 8b 4c 24 20       	mov    0x20(%rsp),%rcx
  401f42:	48 8b 54 24 38       	mov    0x38(%rsp),%rdx
  401f47:	49 89 f1             	mov    %rsi,%r9
  401f4a:	48 89 4e 08          	mov    %rcx,0x8(%rsi)
  401f4e:	48 89 56 10          	mov    %rdx,0x10(%rsi)
  401f52:	ff 15 24 a4 05 00    	callq  *0x5a424(%rip)        # 45c37c <__imp_VirtualProtect>
  401f58:	85 c0                	test   %eax,%eax
  401f5a:	0f 85 6e ff ff ff    	jne    401ece <__write_memory.part.0+0xce>
  401f60:	ff 15 96 a3 05 00    	callq  *0x5a396(%rip)        # 45c2fc <__imp_GetLastError>
  401f66:	48 8d 0d eb 62 00 00 	lea    0x62eb(%rip),%rcx        # 408258 <.rdata+0x78>
  401f6d:	89 c2                	mov    %eax,%edx
  401f6f:	e8 bc 41 00 00       	callq  406130 <__report_error>
  401f74:	8b 45 00             	mov    0x0(%rbp),%eax
  401f77:	89 ff                	mov    %edi,%edi
  401f79:	89 03                	mov    %eax,(%rbx)
  401f7b:	8b 44 3d fc          	mov    -0x4(%rbp,%rdi,1),%eax
  401f7f:	89 44 3b fc          	mov    %eax,-0x4(%rbx,%rdi,1)
  401f83:	e9 70 ff ff ff       	jmpq   401ef8 <__write_memory.part.0+0xf8>
  401f88:	31 f6                	xor    %esi,%esi
  401f8a:	e9 c8 fe ff ff       	jmpq   401e57 <__write_memory.part.0+0x57>
  401f8f:	89 ff                	mov    %edi,%edi
  401f91:	0f b7 44 3d fe       	movzwl -0x2(%rbp,%rdi,1),%eax
  401f96:	66 89 44 3b fe       	mov    %ax,-0x2(%rbx,%rdi,1)
  401f9b:	e9 58 ff ff ff       	jmpq   401ef8 <__write_memory.part.0+0xf8>
  401fa0:	48 8b 05 a1 96 05 00 	mov    0x596a1(%rip),%rax        # 45b648 <the_secs>
  401fa7:	48 8d 0d 72 62 00 00 	lea    0x6272(%rip),%rcx        # 408220 <.rdata+0x40>
  401fae:	41 8b 54 24 08       	mov    0x8(%r12),%edx
  401fb3:	4c 8b 44 30 18       	mov    0x18(%rax,%rsi,1),%r8
  401fb8:	e8 73 41 00 00       	callq  406130 <__report_error>
  401fbd:	48 8d 0d 3c 62 00 00 	lea    0x623c(%rip),%rcx        # 408200 <.rdata+0x20>
  401fc4:	48 89 da             	mov    %rbx,%rdx
  401fc7:	e8 64 41 00 00       	callq  406130 <__report_error>
  401fcc:	90                   	nop
  401fcd:	0f 1f 00             	nopl   (%rax)

0000000000401fd0 <_pei386_runtime_relocator>:
  401fd0:	55                   	push   %rbp
  401fd1:	41 57                	push   %r15
  401fd3:	41 56                	push   %r14
  401fd5:	41 55                	push   %r13
  401fd7:	41 54                	push   %r12
  401fd9:	57                   	push   %rdi
  401fda:	56                   	push   %rsi
  401fdb:	53                   	push   %rbx
  401fdc:	48 83 ec 38          	sub    $0x38,%rsp
  401fe0:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  401fe7:	00 
  401fe8:	8b 1d 52 96 05 00    	mov    0x59652(%rip),%ebx        # 45b640 <was_init.95174>
  401fee:	85 db                	test   %ebx,%ebx
  401ff0:	74 11                	je     402003 <_pei386_runtime_relocator+0x33>
  401ff2:	48 8d 65 b8          	lea    -0x48(%rbp),%rsp
  401ff6:	5b                   	pop    %rbx
  401ff7:	5e                   	pop    %rsi
  401ff8:	5f                   	pop    %rdi
  401ff9:	41 5c                	pop    %r12
  401ffb:	41 5d                	pop    %r13
  401ffd:	41 5e                	pop    %r14
  401fff:	41 5f                	pop    %r15
  402001:	5d                   	pop    %rbp
  402002:	c3                   	retq   
  402003:	c7 05 33 96 05 00 01 	movl   $0x1,0x59633(%rip)        # 45b640 <was_init.95174>
  40200a:	00 00 00 
  40200d:	e8 0e 0b 00 00       	callq  402b20 <__mingw_GetSectionCount>
  402012:	48 98                	cltq   
  402014:	48 8d 04 80          	lea    (%rax,%rax,4),%rax
  402018:	48 8d 04 c5 1e 00 00 	lea    0x1e(,%rax,8),%rax
  40201f:	00 
  402020:	48 83 e0 f0          	and    $0xfffffffffffffff0,%rax
  402024:	e8 47 0d 00 00       	callq  402d70 <___chkstk_ms>
  402029:	4c 8b 25 40 63 00 00 	mov    0x6340(%rip),%r12        # 408370 <.refptr.__RUNTIME_PSEUDO_RELOC_LIST_END__>
  402030:	c7 05 0a 96 05 00 00 	movl   $0x0,0x5960a(%rip)        # 45b644 <maxSections>
  402037:	00 00 00 
  40203a:	48 8b 35 3f 63 00 00 	mov    0x633f(%rip),%rsi        # 408380 <.refptr.__RUNTIME_PSEUDO_RELOC_LIST__>
  402041:	48 29 c4             	sub    %rax,%rsp
  402044:	48 8d 44 24 20       	lea    0x20(%rsp),%rax
  402049:	48 89 05 f8 95 05 00 	mov    %rax,0x595f8(%rip)        # 45b648 <the_secs>
  402050:	4c 89 e0             	mov    %r12,%rax
  402053:	48 29 f0             	sub    %rsi,%rax
  402056:	48 83 f8 07          	cmp    $0x7,%rax
  40205a:	7e 96                	jle    401ff2 <_pei386_runtime_relocator+0x22>
  40205c:	48 83 f8 0b          	cmp    $0xb,%rax
  402060:	8b 16                	mov    (%rsi),%edx
  402062:	0f 8e c8 00 00 00    	jle    402130 <_pei386_runtime_relocator+0x160>
  402068:	85 d2                	test   %edx,%edx
  40206a:	0f 84 a4 00 00 00    	je     402114 <_pei386_runtime_relocator+0x144>
  402070:	4c 39 e6             	cmp    %r12,%rsi
  402073:	0f 83 79 ff ff ff    	jae    401ff2 <_pei386_runtime_relocator+0x22>
  402079:	4c 8d 76 08          	lea    0x8(%rsi),%r14
  40207d:	49 83 c4 07          	add    $0x7,%r12
  402081:	4c 8b 2d 18 63 00 00 	mov    0x6318(%rip),%r13        # 4083a0 <.refptr.__image_base__>
  402088:	48 8d 7d a8          	lea    -0x58(%rbp),%rdi
  40208c:	4d 29 f4             	sub    %r14,%r12
  40208f:	49 c1 ec 03          	shr    $0x3,%r12
  402093:	4e 8d 64 e6 08       	lea    0x8(%rsi,%r12,8),%r12
  402098:	eb 0a                	jmp    4020a4 <_pei386_runtime_relocator+0xd4>
  40209a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4020a0:	49 83 c6 08          	add    $0x8,%r14
  4020a4:	8b 4e 04             	mov    0x4(%rsi),%ecx
  4020a7:	41 b8 04 00 00 00    	mov    $0x4,%r8d
  4020ad:	48 89 fa             	mov    %rdi,%rdx
  4020b0:	8b 06                	mov    (%rsi),%eax
  4020b2:	4c 89 f6             	mov    %r14,%rsi
  4020b5:	4c 01 e9             	add    %r13,%rcx
  4020b8:	03 01                	add    (%rcx),%eax
  4020ba:	89 45 a8             	mov    %eax,-0x58(%rbp)
  4020bd:	e8 3e fd ff ff       	callq  401e00 <__write_memory.part.0>
  4020c2:	4d 39 e6             	cmp    %r12,%r14
  4020c5:	75 d9                	jne    4020a0 <_pei386_runtime_relocator+0xd0>
  4020c7:	8b 05 77 95 05 00    	mov    0x59577(%rip),%eax        # 45b644 <maxSections>
  4020cd:	31 f6                	xor    %esi,%esi
  4020cf:	4c 8b 25 a6 a2 05 00 	mov    0x5a2a6(%rip),%r12        # 45c37c <__imp_VirtualProtect>
  4020d6:	85 c0                	test   %eax,%eax
  4020d8:	0f 8e 14 ff ff ff    	jle    401ff2 <_pei386_runtime_relocator+0x22>
  4020de:	66 90                	xchg   %ax,%ax
  4020e0:	48 8b 05 61 95 05 00 	mov    0x59561(%rip),%rax        # 45b648 <the_secs>
  4020e7:	48 01 f0             	add    %rsi,%rax
  4020ea:	44 8b 00             	mov    (%rax),%r8d
  4020ed:	45 85 c0             	test   %r8d,%r8d
  4020f0:	74 0e                	je     402100 <_pei386_runtime_relocator+0x130>
  4020f2:	48 8b 50 10          	mov    0x10(%rax),%rdx
  4020f6:	49 89 f9             	mov    %rdi,%r9
  4020f9:	48 8b 48 08          	mov    0x8(%rax),%rcx
  4020fd:	41 ff d4             	callq  *%r12
  402100:	83 c3 01             	add    $0x1,%ebx
  402103:	48 83 c6 28          	add    $0x28,%rsi
  402107:	3b 1d 37 95 05 00    	cmp    0x59537(%rip),%ebx        # 45b644 <maxSections>
  40210d:	7c d1                	jl     4020e0 <_pei386_runtime_relocator+0x110>
  40210f:	e9 de fe ff ff       	jmpq   401ff2 <_pei386_runtime_relocator+0x22>
  402114:	8b 4e 04             	mov    0x4(%rsi),%ecx
  402117:	85 c9                	test   %ecx,%ecx
  402119:	0f 85 51 ff ff ff    	jne    402070 <_pei386_runtime_relocator+0xa0>
  40211f:	8b 56 08             	mov    0x8(%rsi),%edx
  402122:	85 d2                	test   %edx,%edx
  402124:	75 1d                	jne    402143 <_pei386_runtime_relocator+0x173>
  402126:	8b 56 0c             	mov    0xc(%rsi),%edx
  402129:	48 83 c6 0c          	add    $0xc,%rsi
  40212d:	0f 1f 00             	nopl   (%rax)
  402130:	85 d2                	test   %edx,%edx
  402132:	0f 85 38 ff ff ff    	jne    402070 <_pei386_runtime_relocator+0xa0>
  402138:	8b 46 04             	mov    0x4(%rsi),%eax
  40213b:	85 c0                	test   %eax,%eax
  40213d:	0f 85 2d ff ff ff    	jne    402070 <_pei386_runtime_relocator+0xa0>
  402143:	8b 56 08             	mov    0x8(%rsi),%edx
  402146:	83 fa 01             	cmp    $0x1,%edx
  402149:	0f 85 2f 01 00 00    	jne    40227e <_pei386_runtime_relocator+0x2ae>
  40214f:	4c 8b 2d 4a 62 00 00 	mov    0x624a(%rip),%r13        # 4083a0 <.refptr.__image_base__>
  402156:	48 83 c6 0c          	add    $0xc,%rsi
  40215a:	49 bf 00 00 00 00 ff 	movabs $0xffffffff00000000,%r15
  402161:	ff ff ff 
  402164:	4c 8d 75 a8          	lea    -0x58(%rbp),%r14
  402168:	4c 39 e6             	cmp    %r12,%rsi
  40216b:	72 48                	jb     4021b5 <_pei386_runtime_relocator+0x1e5>
  40216d:	e9 80 fe ff ff       	jmpq   401ff2 <_pei386_runtime_relocator+0x22>
  402172:	0f 86 b8 00 00 00    	jbe    402230 <_pei386_runtime_relocator+0x260>
  402178:	83 fa 20             	cmp    $0x20,%edx
  40217b:	0f 84 7f 00 00 00    	je     402200 <_pei386_runtime_relocator+0x230>
  402181:	83 fa 40             	cmp    $0x40,%edx
  402184:	0f 85 e0 00 00 00    	jne    40226a <_pei386_runtime_relocator+0x29a>
  40218a:	48 8b 11             	mov    (%rcx),%rdx
  40218d:	41 b8 08 00 00 00    	mov    $0x8,%r8d
  402193:	4c 89 f7             	mov    %r14,%rdi
  402196:	48 29 c2             	sub    %rax,%rdx
  402199:	4c 01 ca             	add    %r9,%rdx
  40219c:	48 89 55 a8          	mov    %rdx,-0x58(%rbp)
  4021a0:	4c 89 f2             	mov    %r14,%rdx
  4021a3:	e8 58 fc ff ff       	callq  401e00 <__write_memory.part.0>
  4021a8:	48 83 c6 0c          	add    $0xc,%rsi
  4021ac:	4c 39 e6             	cmp    %r12,%rsi
  4021af:	0f 83 12 ff ff ff    	jae    4020c7 <_pei386_runtime_relocator+0xf7>
  4021b5:	8b 4e 04             	mov    0x4(%rsi),%ecx
  4021b8:	8b 06                	mov    (%rsi),%eax
  4021ba:	0f b6 56 08          	movzbl 0x8(%rsi),%edx
  4021be:	4c 01 e9             	add    %r13,%rcx
  4021c1:	4c 01 e8             	add    %r13,%rax
  4021c4:	83 fa 10             	cmp    $0x10,%edx
  4021c7:	4c 8b 08             	mov    (%rax),%r9
  4021ca:	75 a6                	jne    402172 <_pei386_runtime_relocator+0x1a2>
  4021cc:	44 0f b7 01          	movzwl (%rcx),%r8d
  4021d0:	4c 89 f2             	mov    %r14,%rdx
  4021d3:	4c 89 f7             	mov    %r14,%rdi
  4021d6:	4d 89 c2             	mov    %r8,%r10
  4021d9:	49 81 ca 00 00 ff ff 	or     $0xffffffffffff0000,%r10
  4021e0:	66 45 85 c0          	test   %r8w,%r8w
  4021e4:	4d 0f 48 c2          	cmovs  %r10,%r8
  4021e8:	49 29 c0             	sub    %rax,%r8
  4021eb:	4d 01 c8             	add    %r9,%r8
  4021ee:	4c 89 45 a8          	mov    %r8,-0x58(%rbp)
  4021f2:	41 b8 02 00 00 00    	mov    $0x2,%r8d
  4021f8:	e8 03 fc ff ff       	callq  401e00 <__write_memory.part.0>
  4021fd:	eb a9                	jmp    4021a8 <_pei386_runtime_relocator+0x1d8>
  4021ff:	90                   	nop
  402200:	8b 11                	mov    (%rcx),%edx
  402202:	4c 89 f7             	mov    %r14,%rdi
  402205:	49 89 d0             	mov    %rdx,%r8
  402208:	4c 09 fa             	or     %r15,%rdx
  40220b:	45 85 c0             	test   %r8d,%r8d
  40220e:	49 0f 49 d0          	cmovns %r8,%rdx
  402212:	41 b8 04 00 00 00    	mov    $0x4,%r8d
  402218:	48 29 c2             	sub    %rax,%rdx
  40221b:	4c 01 ca             	add    %r9,%rdx
  40221e:	48 89 55 a8          	mov    %rdx,-0x58(%rbp)
  402222:	4c 89 f2             	mov    %r14,%rdx
  402225:	e8 d6 fb ff ff       	callq  401e00 <__write_memory.part.0>
  40222a:	e9 79 ff ff ff       	jmpq   4021a8 <_pei386_runtime_relocator+0x1d8>
  40222f:	90                   	nop
  402230:	83 fa 08             	cmp    $0x8,%edx
  402233:	75 35                	jne    40226a <_pei386_runtime_relocator+0x29a>
  402235:	44 0f b6 01          	movzbl (%rcx),%r8d
  402239:	4c 89 f2             	mov    %r14,%rdx
  40223c:	4c 89 f7             	mov    %r14,%rdi
  40223f:	4d 89 c2             	mov    %r8,%r10
  402242:	49 81 ca 00 ff ff ff 	or     $0xffffffffffffff00,%r10
  402249:	45 84 c0             	test   %r8b,%r8b
  40224c:	4d 0f 48 c2          	cmovs  %r10,%r8
  402250:	49 29 c0             	sub    %rax,%r8
  402253:	4d 01 c8             	add    %r9,%r8
  402256:	4c 89 45 a8          	mov    %r8,-0x58(%rbp)
  40225a:	41 b8 01 00 00 00    	mov    $0x1,%r8d
  402260:	e8 9b fb ff ff       	callq  401e00 <__write_memory.part.0>
  402265:	e9 3e ff ff ff       	jmpq   4021a8 <_pei386_runtime_relocator+0x1d8>
  40226a:	48 8d 0d 47 60 00 00 	lea    0x6047(%rip),%rcx        # 4082b8 <.rdata+0xd8>
  402271:	48 c7 45 a8 00 00 00 	movq   $0x0,-0x58(%rbp)
  402278:	00 
  402279:	e8 b2 3e 00 00       	callq  406130 <__report_error>
  40227e:	48 8d 0d fb 5f 00 00 	lea    0x5ffb(%rip),%rcx        # 408280 <.rdata+0xa0>
  402285:	e8 a6 3e 00 00       	callq  406130 <__report_error>
  40228a:	90                   	nop
  40228b:	90                   	nop
  40228c:	90                   	nop
  40228d:	90                   	nop
  40228e:	90                   	nop
  40228f:	90                   	nop

0000000000402290 <__mingw_SEH_error_handler>:
  402290:	48 83 ec 28          	sub    $0x28,%rsp
  402294:	8b 01                	mov    (%rcx),%eax
  402296:	3d 91 00 00 c0       	cmp    $0xc0000091,%eax
  40229b:	77 63                	ja     402300 <__mingw_SEH_error_handler+0x70>
  40229d:	3d 8d 00 00 c0       	cmp    $0xc000008d,%eax
  4022a2:	73 7b                	jae    40231f <__mingw_SEH_error_handler+0x8f>
  4022a4:	3d 08 00 00 c0       	cmp    $0xc0000008,%eax
  4022a9:	0f 84 05 01 00 00    	je     4023b4 <__mingw_SEH_error_handler+0x124>
  4022af:	0f 87 cb 00 00 00    	ja     402380 <__mingw_SEH_error_handler+0xf0>
  4022b5:	3d 02 00 00 80       	cmp    $0x80000002,%eax
  4022ba:	0f 84 f4 00 00 00    	je     4023b4 <__mingw_SEH_error_handler+0x124>
  4022c0:	3d 05 00 00 c0       	cmp    $0xc0000005,%eax
  4022c5:	0f 85 c3 00 00 00    	jne    40238e <__mingw_SEH_error_handler+0xfe>
  4022cb:	31 d2                	xor    %edx,%edx
  4022cd:	b9 0b 00 00 00       	mov    $0xb,%ecx
  4022d2:	e8 f1 0a 00 00       	callq  402dc8 <signal>
  4022d7:	48 83 f8 01          	cmp    $0x1,%rax
  4022db:	0f 84 2f 01 00 00    	je     402410 <__mingw_SEH_error_handler+0x180>
  4022e1:	48 85 c0             	test   %rax,%rax
  4022e4:	0f 84 3c 01 00 00    	je     402426 <__mingw_SEH_error_handler+0x196>
  4022ea:	b9 0b 00 00 00       	mov    $0xb,%ecx
  4022ef:	ff d0                	callq  *%rax
  4022f1:	31 c0                	xor    %eax,%eax
  4022f3:	48 83 c4 28          	add    $0x28,%rsp
  4022f7:	c3                   	retq   
  4022f8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4022ff:	00 
  402300:	3d 94 00 00 c0       	cmp    $0xc0000094,%eax
  402305:	0f 84 b5 00 00 00    	je     4023c0 <__mingw_SEH_error_handler+0x130>
  40230b:	77 37                	ja     402344 <__mingw_SEH_error_handler+0xb4>
  40230d:	3d 92 00 00 c0       	cmp    $0xc0000092,%eax
  402312:	0f 84 9c 00 00 00    	je     4023b4 <__mingw_SEH_error_handler+0x124>
  402318:	3d 93 00 00 c0       	cmp    $0xc0000093,%eax
  40231d:	75 6f                	jne    40238e <__mingw_SEH_error_handler+0xfe>
  40231f:	31 d2                	xor    %edx,%edx
  402321:	b9 08 00 00 00       	mov    $0x8,%ecx
  402326:	e8 9d 0a 00 00       	callq  402dc8 <signal>
  40232b:	48 83 f8 01          	cmp    $0x1,%rax
  40232f:	74 6f                	je     4023a0 <__mingw_SEH_error_handler+0x110>
  402331:	48 85 c0             	test   %rax,%rax
  402334:	74 58                	je     40238e <__mingw_SEH_error_handler+0xfe>
  402336:	b9 08 00 00 00       	mov    $0x8,%ecx
  40233b:	ff d0                	callq  *%rax
  40233d:	31 c0                	xor    %eax,%eax
  40233f:	48 83 c4 28          	add    $0x28,%rsp
  402343:	c3                   	retq   
  402344:	3d 95 00 00 c0       	cmp    $0xc0000095,%eax
  402349:	74 69                	je     4023b4 <__mingw_SEH_error_handler+0x124>
  40234b:	3d 96 00 00 c0       	cmp    $0xc0000096,%eax
  402350:	75 3c                	jne    40238e <__mingw_SEH_error_handler+0xfe>
  402352:	31 d2                	xor    %edx,%edx
  402354:	b9 04 00 00 00       	mov    $0x4,%ecx
  402359:	e8 6a 0a 00 00       	callq  402dc8 <signal>
  40235e:	48 83 f8 01          	cmp    $0x1,%rax
  402362:	0f 84 88 00 00 00    	je     4023f0 <__mingw_SEH_error_handler+0x160>
  402368:	48 85 c0             	test   %rax,%rax
  40236b:	0f 84 b5 00 00 00    	je     402426 <__mingw_SEH_error_handler+0x196>
  402371:	b9 04 00 00 00       	mov    $0x4,%ecx
  402376:	ff d0                	callq  *%rax
  402378:	31 c0                	xor    %eax,%eax
  40237a:	48 83 c4 28          	add    $0x28,%rsp
  40237e:	c3                   	retq   
  40237f:	90                   	nop
  402380:	3d 1d 00 00 c0       	cmp    $0xc000001d,%eax
  402385:	74 cb                	je     402352 <__mingw_SEH_error_handler+0xc2>
  402387:	3d 8c 00 00 c0       	cmp    $0xc000008c,%eax
  40238c:	74 26                	je     4023b4 <__mingw_SEH_error_handler+0x124>
  40238e:	b8 01 00 00 00       	mov    $0x1,%eax
  402393:	48 83 c4 28          	add    $0x28,%rsp
  402397:	c3                   	retq   
  402398:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40239f:	00 
  4023a0:	ba 01 00 00 00       	mov    $0x1,%edx
  4023a5:	b9 08 00 00 00       	mov    $0x8,%ecx
  4023aa:	e8 19 0a 00 00       	callq  402dc8 <signal>
  4023af:	e8 1c fa ff ff       	callq  401dd0 <_fpreset>
  4023b4:	31 c0                	xor    %eax,%eax
  4023b6:	48 83 c4 28          	add    $0x28,%rsp
  4023ba:	c3                   	retq   
  4023bb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4023c0:	31 d2                	xor    %edx,%edx
  4023c2:	b9 08 00 00 00       	mov    $0x8,%ecx
  4023c7:	e8 fc 09 00 00       	callq  402dc8 <signal>
  4023cc:	48 83 f8 01          	cmp    $0x1,%rax
  4023d0:	0f 85 5b ff ff ff    	jne    402331 <__mingw_SEH_error_handler+0xa1>
  4023d6:	ba 01 00 00 00       	mov    $0x1,%edx
  4023db:	b9 08 00 00 00       	mov    $0x8,%ecx
  4023e0:	e8 e3 09 00 00       	callq  402dc8 <signal>
  4023e5:	31 c0                	xor    %eax,%eax
  4023e7:	e9 07 ff ff ff       	jmpq   4022f3 <__mingw_SEH_error_handler+0x63>
  4023ec:	0f 1f 40 00          	nopl   0x0(%rax)
  4023f0:	ba 01 00 00 00       	mov    $0x1,%edx
  4023f5:	b9 04 00 00 00       	mov    $0x4,%ecx
  4023fa:	e8 c9 09 00 00       	callq  402dc8 <signal>
  4023ff:	31 c0                	xor    %eax,%eax
  402401:	e9 ed fe ff ff       	jmpq   4022f3 <__mingw_SEH_error_handler+0x63>
  402406:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  40240d:	00 00 00 
  402410:	ba 01 00 00 00       	mov    $0x1,%edx
  402415:	b9 0b 00 00 00       	mov    $0xb,%ecx
  40241a:	e8 a9 09 00 00       	callq  402dc8 <signal>
  40241f:	31 c0                	xor    %eax,%eax
  402421:	e9 cd fe ff ff       	jmpq   4022f3 <__mingw_SEH_error_handler+0x63>
  402426:	b8 04 00 00 00       	mov    $0x4,%eax
  40242b:	e9 c3 fe ff ff       	jmpq   4022f3 <__mingw_SEH_error_handler+0x63>

0000000000402430 <__mingw_init_ehandler>:
  402430:	41 54                	push   %r12
  402432:	55                   	push   %rbp
  402433:	57                   	push   %rdi
  402434:	56                   	push   %rsi
  402435:	53                   	push   %rbx
  402436:	48 83 ec 20          	sub    $0x20,%rsp
  40243a:	e8 91 07 00 00       	callq  402bd0 <_GetPEImageBase>
  40243f:	48 89 c5             	mov    %rax,%rbp
  402442:	8b 05 20 92 05 00    	mov    0x59220(%rip),%eax        # 45b668 <was_here.95013>
  402448:	85 c0                	test   %eax,%eax
  40244a:	75 25                	jne    402471 <__mingw_init_ehandler+0x41>
  40244c:	48 85 ed             	test   %rbp,%rbp
  40244f:	74 20                	je     402471 <__mingw_init_ehandler+0x41>
  402451:	48 8d 0d 98 5e 00 00 	lea    0x5e98(%rip),%rcx        # 4082f0 <.rdata>
  402458:	c7 05 06 92 05 00 01 	movl   $0x1,0x59206(%rip)        # 45b668 <was_here.95013>
  40245f:	00 00 00 
  402462:	e8 a9 05 00 00       	callq  402a10 <_FindPESectionByName>
  402467:	48 85 c0             	test   %rax,%rax
  40246a:	74 14                	je     402480 <__mingw_init_ehandler+0x50>
  40246c:	b8 01 00 00 00       	mov    $0x1,%eax
  402471:	48 83 c4 20          	add    $0x20,%rsp
  402475:	5b                   	pop    %rbx
  402476:	5e                   	pop    %rsi
  402477:	5f                   	pop    %rdi
  402478:	5d                   	pop    %rbp
  402479:	41 5c                	pop    %r12
  40247b:	c3                   	retq   
  40247c:	0f 1f 40 00          	nopl   0x0(%rax)
  402480:	48 8d 1d f9 92 05 00 	lea    0x592f9(%rip),%rbx        # 45b780 <emu_pdata>
  402487:	b9 30 00 00 00       	mov    $0x30,%ecx
  40248c:	31 f6                	xor    %esi,%esi
  40248e:	48 8d 15 eb 91 05 00 	lea    0x591eb(%rip),%rdx        # 45b680 <emu_xdata>
  402495:	48 89 df             	mov    %rbx,%rdi
  402498:	f3 48 ab             	rep stos %rax,%es:(%rdi)
  40249b:	4c 8d 25 ee fd ff ff 	lea    -0x212(%rip),%r12        # 402290 <__mingw_SEH_error_handler>
  4024a2:	b9 20 00 00 00       	mov    $0x20,%ecx
  4024a7:	48 89 d7             	mov    %rdx,%rdi
  4024aa:	f3 48 ab             	rep stos %rax,%es:(%rdi)
  4024ad:	49 29 ec             	sub    %rbp,%r12
  4024b0:	48 89 d7             	mov    %rdx,%rdi
  4024b3:	eb 2e                	jmp    4024e3 <__mingw_init_ehandler+0xb3>
  4024b5:	c6 07 09             	movb   $0x9,(%rdi)
  4024b8:	48 83 c6 01          	add    $0x1,%rsi
  4024bc:	48 83 c3 0c          	add    $0xc,%rbx
  4024c0:	44 89 67 04          	mov    %r12d,0x4(%rdi)
  4024c4:	8b 48 0c             	mov    0xc(%rax),%ecx
  4024c7:	89 4b f4             	mov    %ecx,-0xc(%rbx)
  4024ca:	03 48 08             	add    0x8(%rax),%ecx
  4024cd:	48 89 f8             	mov    %rdi,%rax
  4024d0:	48 83 c7 08          	add    $0x8,%rdi
  4024d4:	48 29 e8             	sub    %rbp,%rax
  4024d7:	89 43 fc             	mov    %eax,-0x4(%rbx)
  4024da:	89 4b f8             	mov    %ecx,-0x8(%rbx)
  4024dd:	48 83 fe 20          	cmp    $0x20,%rsi
  4024e1:	74 32                	je     402515 <__mingw_init_ehandler+0xe5>
  4024e3:	48 89 f1             	mov    %rsi,%rcx
  4024e6:	e8 75 06 00 00       	callq  402b60 <_FindPESectionExec>
  4024eb:	48 85 c0             	test   %rax,%rax
  4024ee:	75 c5                	jne    4024b5 <__mingw_init_ehandler+0x85>
  4024f0:	48 85 f6             	test   %rsi,%rsi
  4024f3:	89 f2                	mov    %esi,%edx
  4024f5:	0f 84 71 ff ff ff    	je     40246c <__mingw_init_ehandler+0x3c>
  4024fb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  402500:	48 8d 0d 79 92 05 00 	lea    0x59279(%rip),%rcx        # 45b780 <emu_pdata>
  402507:	49 89 e8             	mov    %rbp,%r8
  40250a:	ff 15 24 9e 05 00    	callq  *0x59e24(%rip)        # 45c334 <__imp_RtlAddFunctionTable>
  402510:	e9 57 ff ff ff       	jmpq   40246c <__mingw_init_ehandler+0x3c>
  402515:	ba 20 00 00 00       	mov    $0x20,%edx
  40251a:	eb e4                	jmp    402500 <__mingw_init_ehandler+0xd0>
  40251c:	0f 1f 40 00          	nopl   0x0(%rax)

0000000000402520 <_gnu_exception_handler>:
  402520:	53                   	push   %rbx
  402521:	48 83 ec 20          	sub    $0x20,%rsp
  402525:	48 8b 11             	mov    (%rcx),%rdx
  402528:	8b 02                	mov    (%rdx),%eax
  40252a:	48 89 cb             	mov    %rcx,%rbx
  40252d:	89 c1                	mov    %eax,%ecx
  40252f:	81 e1 ff ff ff 20    	and    $0x20ffffff,%ecx
  402535:	81 f9 43 43 47 20    	cmp    $0x20474343,%ecx
  40253b:	0f 84 bf 00 00 00    	je     402600 <_gnu_exception_handler+0xe0>
  402541:	3d 91 00 00 c0       	cmp    $0xc0000091,%eax
  402546:	77 68                	ja     4025b0 <_gnu_exception_handler+0x90>
  402548:	3d 8d 00 00 c0       	cmp    $0xc000008d,%eax
  40254d:	73 7c                	jae    4025cb <_gnu_exception_handler+0xab>
  40254f:	3d 08 00 00 c0       	cmp    $0xc0000008,%eax
  402554:	0f 84 b0 00 00 00    	je     40260a <_gnu_exception_handler+0xea>
  40255a:	0f 87 f4 00 00 00    	ja     402654 <_gnu_exception_handler+0x134>
  402560:	3d 02 00 00 80       	cmp    $0x80000002,%eax
  402565:	0f 84 9f 00 00 00    	je     40260a <_gnu_exception_handler+0xea>
  40256b:	3d 05 00 00 c0       	cmp    $0xc0000005,%eax
  402570:	75 1f                	jne    402591 <_gnu_exception_handler+0x71>
  402572:	31 d2                	xor    %edx,%edx
  402574:	b9 0b 00 00 00       	mov    $0xb,%ecx
  402579:	e8 4a 08 00 00       	callq  402dc8 <signal>
  40257e:	48 83 f8 01          	cmp    $0x1,%rax
  402582:	0f 84 51 01 00 00    	je     4026d9 <_gnu_exception_handler+0x1b9>
  402588:	48 85 c0             	test   %rax,%rax
  40258b:	0f 85 0f 01 00 00    	jne    4026a0 <_gnu_exception_handler+0x180>
  402591:	48 8b 05 c8 90 05 00 	mov    0x590c8(%rip),%rax        # 45b660 <__mingw_oldexcpt_handler>
  402598:	48 85 c0             	test   %rax,%rax
  40259b:	0f 84 10 01 00 00    	je     4026b1 <_gnu_exception_handler+0x191>
  4025a1:	48 89 d9             	mov    %rbx,%rcx
  4025a4:	48 83 c4 20          	add    $0x20,%rsp
  4025a8:	5b                   	pop    %rbx
  4025a9:	48 ff e0             	rex.W jmpq *%rax
  4025ac:	0f 1f 40 00          	nopl   0x0(%rax)
  4025b0:	3d 94 00 00 c0       	cmp    $0xc0000094,%eax
  4025b5:	0f 84 b5 00 00 00    	je     402670 <_gnu_exception_handler+0x150>
  4025bb:	77 58                	ja     402615 <_gnu_exception_handler+0xf5>
  4025bd:	3d 92 00 00 c0       	cmp    $0xc0000092,%eax
  4025c2:	74 46                	je     40260a <_gnu_exception_handler+0xea>
  4025c4:	3d 93 00 00 c0       	cmp    $0xc0000093,%eax
  4025c9:	75 c6                	jne    402591 <_gnu_exception_handler+0x71>
  4025cb:	31 d2                	xor    %edx,%edx
  4025cd:	b9 08 00 00 00       	mov    $0x8,%ecx
  4025d2:	e8 f1 07 00 00       	callq  402dc8 <signal>
  4025d7:	48 83 f8 01          	cmp    $0x1,%rax
  4025db:	0f 84 df 00 00 00    	je     4026c0 <_gnu_exception_handler+0x1a0>
  4025e1:	48 85 c0             	test   %rax,%rax
  4025e4:	74 ab                	je     402591 <_gnu_exception_handler+0x71>
  4025e6:	b9 08 00 00 00       	mov    $0x8,%ecx
  4025eb:	ff d0                	callq  *%rax
  4025ed:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4025f2:	48 83 c4 20          	add    $0x20,%rsp
  4025f6:	5b                   	pop    %rbx
  4025f7:	c3                   	retq   
  4025f8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4025ff:	00 
  402600:	f6 42 04 01          	testb  $0x1,0x4(%rdx)
  402604:	0f 85 37 ff ff ff    	jne    402541 <_gnu_exception_handler+0x21>
  40260a:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40260f:	48 83 c4 20          	add    $0x20,%rsp
  402613:	5b                   	pop    %rbx
  402614:	c3                   	retq   
  402615:	3d 95 00 00 c0       	cmp    $0xc0000095,%eax
  40261a:	74 ee                	je     40260a <_gnu_exception_handler+0xea>
  40261c:	3d 96 00 00 c0       	cmp    $0xc0000096,%eax
  402621:	0f 85 6a ff ff ff    	jne    402591 <_gnu_exception_handler+0x71>
  402627:	31 d2                	xor    %edx,%edx
  402629:	b9 04 00 00 00       	mov    $0x4,%ecx
  40262e:	e8 95 07 00 00       	callq  402dc8 <signal>
  402633:	48 83 f8 01          	cmp    $0x1,%rax
  402637:	0f 84 b3 00 00 00    	je     4026f0 <_gnu_exception_handler+0x1d0>
  40263d:	48 85 c0             	test   %rax,%rax
  402640:	0f 84 4b ff ff ff    	je     402591 <_gnu_exception_handler+0x71>
  402646:	b9 04 00 00 00       	mov    $0x4,%ecx
  40264b:	ff d0                	callq  *%rax
  40264d:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  402652:	eb 9e                	jmp    4025f2 <_gnu_exception_handler+0xd2>
  402654:	3d 1d 00 00 c0       	cmp    $0xc000001d,%eax
  402659:	74 cc                	je     402627 <_gnu_exception_handler+0x107>
  40265b:	3d 8c 00 00 c0       	cmp    $0xc000008c,%eax
  402660:	0f 85 2b ff ff ff    	jne    402591 <_gnu_exception_handler+0x71>
  402666:	eb a2                	jmp    40260a <_gnu_exception_handler+0xea>
  402668:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40266f:	00 
  402670:	31 d2                	xor    %edx,%edx
  402672:	b9 08 00 00 00       	mov    $0x8,%ecx
  402677:	e8 4c 07 00 00       	callq  402dc8 <signal>
  40267c:	48 83 f8 01          	cmp    $0x1,%rax
  402680:	0f 85 5b ff ff ff    	jne    4025e1 <_gnu_exception_handler+0xc1>
  402686:	ba 01 00 00 00       	mov    $0x1,%edx
  40268b:	b9 08 00 00 00       	mov    $0x8,%ecx
  402690:	e8 33 07 00 00       	callq  402dc8 <signal>
  402695:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  40269a:	e9 53 ff ff ff       	jmpq   4025f2 <_gnu_exception_handler+0xd2>
  40269f:	90                   	nop
  4026a0:	b9 0b 00 00 00       	mov    $0xb,%ecx
  4026a5:	ff d0                	callq  *%rax
  4026a7:	b8 ff ff ff ff       	mov    $0xffffffff,%eax
  4026ac:	e9 41 ff ff ff       	jmpq   4025f2 <_gnu_exception_handler+0xd2>
  4026b1:	31 c0                	xor    %eax,%eax
  4026b3:	e9 3a ff ff ff       	jmpq   4025f2 <_gnu_exception_handler+0xd2>
  4026b8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  4026bf:	00 
  4026c0:	ba 01 00 00 00       	mov    $0x1,%edx
  4026c5:	b9 08 00 00 00       	mov    $0x8,%ecx
  4026ca:	e8 f9 06 00 00       	callq  402dc8 <signal>
  4026cf:	e8 fc f6 ff ff       	callq  401dd0 <_fpreset>
  4026d4:	e9 31 ff ff ff       	jmpq   40260a <_gnu_exception_handler+0xea>
  4026d9:	ba 01 00 00 00       	mov    $0x1,%edx
  4026de:	b9 0b 00 00 00       	mov    $0xb,%ecx
  4026e3:	e8 e0 06 00 00       	callq  402dc8 <signal>
  4026e8:	83 c8 ff             	or     $0xffffffff,%eax
  4026eb:	e9 02 ff ff ff       	jmpq   4025f2 <_gnu_exception_handler+0xd2>
  4026f0:	ba 01 00 00 00       	mov    $0x1,%edx
  4026f5:	b9 04 00 00 00       	mov    $0x4,%ecx
  4026fa:	e8 c9 06 00 00       	callq  402dc8 <signal>
  4026ff:	83 c8 ff             	or     $0xffffffff,%eax
  402702:	e9 eb fe ff ff       	jmpq   4025f2 <_gnu_exception_handler+0xd2>
  402707:	90                   	nop
  402708:	90                   	nop
  402709:	90                   	nop
  40270a:	90                   	nop
  40270b:	90                   	nop
  40270c:	90                   	nop
  40270d:	90                   	nop
  40270e:	90                   	nop
  40270f:	90                   	nop

0000000000402710 <__mingwthr_run_key_dtors.part.0>:
  402710:	55                   	push   %rbp
  402711:	57                   	push   %rdi
  402712:	56                   	push   %rsi
  402713:	53                   	push   %rbx
  402714:	48 83 ec 28          	sub    $0x28,%rsp
  402718:	48 8d 0d 01 92 05 00 	lea    0x59201(%rip),%rcx        # 45b920 <__mingwthr_cs>
  40271f:	ff 15 b7 9b 05 00    	callq  *0x59bb7(%rip)        # 45c2dc <__imp_EnterCriticalSection>
  402725:	48 8b 1d d4 91 05 00 	mov    0x591d4(%rip),%rbx        # 45b900 <key_dtor_list>
  40272c:	48 85 db             	test   %rbx,%rbx
  40272f:	74 33                	je     402764 <__mingwthr_run_key_dtors.part.0+0x54>
  402731:	48 8b 2d 34 9c 05 00 	mov    0x59c34(%rip),%rbp        # 45c36c <__imp_TlsGetValue>
  402738:	48 8b 3d bd 9b 05 00 	mov    0x59bbd(%rip),%rdi        # 45c2fc <__imp_GetLastError>
  40273f:	90                   	nop
  402740:	8b 0b                	mov    (%rbx),%ecx
  402742:	ff d5                	callq  *%rbp
  402744:	48 89 c6             	mov    %rax,%rsi
  402747:	ff d7                	callq  *%rdi
  402749:	85 c0                	test   %eax,%eax
  40274b:	75 0e                	jne    40275b <__mingwthr_run_key_dtors.part.0+0x4b>
  40274d:	48 85 f6             	test   %rsi,%rsi
  402750:	74 09                	je     40275b <__mingwthr_run_key_dtors.part.0+0x4b>
  402752:	48 8b 43 08          	mov    0x8(%rbx),%rax
  402756:	48 89 f1             	mov    %rsi,%rcx
  402759:	ff d0                	callq  *%rax
  40275b:	48 8b 5b 10          	mov    0x10(%rbx),%rbx
  40275f:	48 85 db             	test   %rbx,%rbx
  402762:	75 dc                	jne    402740 <__mingwthr_run_key_dtors.part.0+0x30>
  402764:	48 8d 0d b5 91 05 00 	lea    0x591b5(%rip),%rcx        # 45b920 <__mingwthr_cs>
  40276b:	48 83 c4 28          	add    $0x28,%rsp
  40276f:	5b                   	pop    %rbx
  402770:	5e                   	pop    %rsi
  402771:	5f                   	pop    %rdi
  402772:	5d                   	pop    %rbp
  402773:	48 ff 25 aa 9b 05 00 	rex.W jmpq *0x59baa(%rip)        # 45c324 <__imp_LeaveCriticalSection>
  40277a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)

0000000000402780 <___w64_mingwthr_add_key_dtor>:
  402780:	55                   	push   %rbp
  402781:	57                   	push   %rdi
  402782:	56                   	push   %rsi
  402783:	53                   	push   %rbx
  402784:	48 83 ec 28          	sub    $0x28,%rsp
  402788:	8b 05 7a 91 05 00    	mov    0x5917a(%rip),%eax        # 45b908 <__mingwthr_cs_init>
  40278e:	31 f6                	xor    %esi,%esi
  402790:	85 c0                	test   %eax,%eax
  402792:	89 cd                	mov    %ecx,%ebp
  402794:	48 89 d7             	mov    %rdx,%rdi
  402797:	75 0b                	jne    4027a4 <___w64_mingwthr_add_key_dtor+0x24>
  402799:	89 f0                	mov    %esi,%eax
  40279b:	48 83 c4 28          	add    $0x28,%rsp
  40279f:	5b                   	pop    %rbx
  4027a0:	5e                   	pop    %rsi
  4027a1:	5f                   	pop    %rdi
  4027a2:	5d                   	pop    %rbp
  4027a3:	c3                   	retq   
  4027a4:	ba 18 00 00 00       	mov    $0x18,%edx
  4027a9:	b9 01 00 00 00       	mov    $0x1,%ecx
  4027ae:	e8 55 06 00 00       	callq  402e08 <calloc>
  4027b3:	48 85 c0             	test   %rax,%rax
  4027b6:	48 89 c3             	mov    %rax,%rbx
  4027b9:	74 3d                	je     4027f8 <___w64_mingwthr_add_key_dtor+0x78>
  4027bb:	89 28                	mov    %ebp,(%rax)
  4027bd:	48 8d 0d 5c 91 05 00 	lea    0x5915c(%rip),%rcx        # 45b920 <__mingwthr_cs>
  4027c4:	48 89 78 08          	mov    %rdi,0x8(%rax)
  4027c8:	ff 15 0e 9b 05 00    	callq  *0x59b0e(%rip)        # 45c2dc <__imp_EnterCriticalSection>
  4027ce:	48 8b 05 2b 91 05 00 	mov    0x5912b(%rip),%rax        # 45b900 <key_dtor_list>
  4027d5:	48 8d 0d 44 91 05 00 	lea    0x59144(%rip),%rcx        # 45b920 <__mingwthr_cs>
  4027dc:	48 89 1d 1d 91 05 00 	mov    %rbx,0x5911d(%rip)        # 45b900 <key_dtor_list>
  4027e3:	48 89 43 10          	mov    %rax,0x10(%rbx)
  4027e7:	ff 15 37 9b 05 00    	callq  *0x59b37(%rip)        # 45c324 <__imp_LeaveCriticalSection>
  4027ed:	89 f0                	mov    %esi,%eax
  4027ef:	48 83 c4 28          	add    $0x28,%rsp
  4027f3:	5b                   	pop    %rbx
  4027f4:	5e                   	pop    %rsi
  4027f5:	5f                   	pop    %rdi
  4027f6:	5d                   	pop    %rbp
  4027f7:	c3                   	retq   
  4027f8:	be ff ff ff ff       	mov    $0xffffffff,%esi
  4027fd:	eb 9a                	jmp    402799 <___w64_mingwthr_add_key_dtor+0x19>
  4027ff:	90                   	nop

0000000000402800 <___w64_mingwthr_remove_key_dtor>:
  402800:	53                   	push   %rbx
  402801:	48 83 ec 20          	sub    $0x20,%rsp
  402805:	8b 05 fd 90 05 00    	mov    0x590fd(%rip),%eax        # 45b908 <__mingwthr_cs_init>
  40280b:	85 c0                	test   %eax,%eax
  40280d:	89 cb                	mov    %ecx,%ebx
  40280f:	75 0f                	jne    402820 <___w64_mingwthr_remove_key_dtor+0x20>
  402811:	31 c0                	xor    %eax,%eax
  402813:	48 83 c4 20          	add    $0x20,%rsp
  402817:	5b                   	pop    %rbx
  402818:	c3                   	retq   
  402819:	0f 1f 80 00 00 00 00 	nopl   0x0(%rax)
  402820:	48 8d 0d f9 90 05 00 	lea    0x590f9(%rip),%rcx        # 45b920 <__mingwthr_cs>
  402827:	ff 15 af 9a 05 00    	callq  *0x59aaf(%rip)        # 45c2dc <__imp_EnterCriticalSection>
  40282d:	48 8b 05 cc 90 05 00 	mov    0x590cc(%rip),%rax        # 45b900 <key_dtor_list>
  402834:	48 85 c0             	test   %rax,%rax
  402837:	74 1a                	je     402853 <___w64_mingwthr_remove_key_dtor+0x53>
  402839:	8b 10                	mov    (%rax),%edx
  40283b:	39 d3                	cmp    %edx,%ebx
  40283d:	75 0b                	jne    40284a <___w64_mingwthr_remove_key_dtor+0x4a>
  40283f:	eb 4f                	jmp    402890 <___w64_mingwthr_remove_key_dtor+0x90>
  402841:	8b 11                	mov    (%rcx),%edx
  402843:	39 da                	cmp    %ebx,%edx
  402845:	74 29                	je     402870 <___w64_mingwthr_remove_key_dtor+0x70>
  402847:	48 89 c8             	mov    %rcx,%rax
  40284a:	48 8b 48 10          	mov    0x10(%rax),%rcx
  40284e:	48 85 c9             	test   %rcx,%rcx
  402851:	75 ee                	jne    402841 <___w64_mingwthr_remove_key_dtor+0x41>
  402853:	48 8d 0d c6 90 05 00 	lea    0x590c6(%rip),%rcx        # 45b920 <__mingwthr_cs>
  40285a:	ff 15 c4 9a 05 00    	callq  *0x59ac4(%rip)        # 45c324 <__imp_LeaveCriticalSection>
  402860:	31 c0                	xor    %eax,%eax
  402862:	48 83 c4 20          	add    $0x20,%rsp
  402866:	5b                   	pop    %rbx
  402867:	c3                   	retq   
  402868:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  40286f:	00 
  402870:	48 8b 51 10          	mov    0x10(%rcx),%rdx
  402874:	48 89 50 10          	mov    %rdx,0x10(%rax)
  402878:	e8 73 05 00 00       	callq  402df0 <free>
  40287d:	48 8d 0d 9c 90 05 00 	lea    0x5909c(%rip),%rcx        # 45b920 <__mingwthr_cs>
  402884:	ff 15 9a 9a 05 00    	callq  *0x59a9a(%rip)        # 45c324 <__imp_LeaveCriticalSection>
  40288a:	eb d4                	jmp    402860 <___w64_mingwthr_remove_key_dtor+0x60>
  40288c:	0f 1f 40 00          	nopl   0x0(%rax)
  402890:	48 8b 50 10          	mov    0x10(%rax),%rdx
  402894:	48 89 c1             	mov    %rax,%rcx
  402897:	48 89 15 62 90 05 00 	mov    %rdx,0x59062(%rip)        # 45b900 <key_dtor_list>
  40289e:	eb d8                	jmp    402878 <___w64_mingwthr_remove_key_dtor+0x78>

00000000004028a0 <__mingw_TLScallback>:
  4028a0:	53                   	push   %rbx
  4028a1:	48 83 ec 20          	sub    $0x20,%rsp
  4028a5:	83 fa 01             	cmp    $0x1,%edx
  4028a8:	0f 84 92 00 00 00    	je     402940 <__mingw_TLScallback+0xa0>
  4028ae:	72 30                	jb     4028e0 <__mingw_TLScallback+0x40>
  4028b0:	83 fa 02             	cmp    $0x2,%edx
  4028b3:	74 1b                	je     4028d0 <__mingw_TLScallback+0x30>
  4028b5:	83 fa 03             	cmp    $0x3,%edx
  4028b8:	75 1b                	jne    4028d5 <__mingw_TLScallback+0x35>
  4028ba:	8b 05 48 90 05 00    	mov    0x59048(%rip),%eax        # 45b908 <__mingwthr_cs_init>
  4028c0:	85 c0                	test   %eax,%eax
  4028c2:	74 11                	je     4028d5 <__mingw_TLScallback+0x35>
  4028c4:	e8 47 fe ff ff       	callq  402710 <__mingwthr_run_key_dtors.part.0>
  4028c9:	eb 0a                	jmp    4028d5 <__mingw_TLScallback+0x35>
  4028cb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  4028d0:	e8 fb f4 ff ff       	callq  401dd0 <_fpreset>
  4028d5:	b8 01 00 00 00       	mov    $0x1,%eax
  4028da:	48 83 c4 20          	add    $0x20,%rsp
  4028de:	5b                   	pop    %rbx
  4028df:	c3                   	retq   
  4028e0:	8b 05 22 90 05 00    	mov    0x59022(%rip),%eax        # 45b908 <__mingwthr_cs_init>
  4028e6:	85 c0                	test   %eax,%eax
  4028e8:	0f 85 82 00 00 00    	jne    402970 <__mingw_TLScallback+0xd0>
  4028ee:	8b 05 14 90 05 00    	mov    0x59014(%rip),%eax        # 45b908 <__mingwthr_cs_init>
  4028f4:	83 f8 01             	cmp    $0x1,%eax
  4028f7:	75 dc                	jne    4028d5 <__mingw_TLScallback+0x35>
  4028f9:	48 8b 0d 00 90 05 00 	mov    0x59000(%rip),%rcx        # 45b900 <key_dtor_list>
  402900:	48 85 c9             	test   %rcx,%rcx
  402903:	74 11                	je     402916 <__mingw_TLScallback+0x76>
  402905:	48 8b 59 10          	mov    0x10(%rcx),%rbx
  402909:	e8 e2 04 00 00       	callq  402df0 <free>
  40290e:	48 85 db             	test   %rbx,%rbx
  402911:	48 89 d9             	mov    %rbx,%rcx
  402914:	75 ef                	jne    402905 <__mingw_TLScallback+0x65>
  402916:	48 8d 0d 03 90 05 00 	lea    0x59003(%rip),%rcx        # 45b920 <__mingwthr_cs>
  40291d:	48 c7 05 d8 8f 05 00 	movq   $0x0,0x58fd8(%rip)        # 45b900 <key_dtor_list>
  402924:	00 00 00 00 
  402928:	c7 05 d6 8f 05 00 00 	movl   $0x0,0x58fd6(%rip)        # 45b908 <__mingwthr_cs_init>
  40292f:	00 00 00 
  402932:	ff 15 9c 99 05 00    	callq  *0x5999c(%rip)        # 45c2d4 <__imp_DeleteCriticalSection>
  402938:	eb 9b                	jmp    4028d5 <__mingw_TLScallback+0x35>
  40293a:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  402940:	8b 05 c2 8f 05 00    	mov    0x58fc2(%rip),%eax        # 45b908 <__mingwthr_cs_init>
  402946:	85 c0                	test   %eax,%eax
  402948:	74 16                	je     402960 <__mingw_TLScallback+0xc0>
  40294a:	c7 05 b4 8f 05 00 01 	movl   $0x1,0x58fb4(%rip)        # 45b908 <__mingwthr_cs_init>
  402951:	00 00 00 
  402954:	b8 01 00 00 00       	mov    $0x1,%eax
  402959:	48 83 c4 20          	add    $0x20,%rsp
  40295d:	5b                   	pop    %rbx
  40295e:	c3                   	retq   
  40295f:	90                   	nop
  402960:	48 8d 0d b9 8f 05 00 	lea    0x58fb9(%rip),%rcx        # 45b920 <__mingwthr_cs>
  402967:	ff 15 af 99 05 00    	callq  *0x599af(%rip)        # 45c31c <__imp_InitializeCriticalSection>
  40296d:	eb db                	jmp    40294a <__mingw_TLScallback+0xaa>
  40296f:	90                   	nop
  402970:	e8 9b fd ff ff       	callq  402710 <__mingwthr_run_key_dtors.part.0>
  402975:	e9 74 ff ff ff       	jmpq   4028ee <__mingw_TLScallback+0x4e>
  40297a:	90                   	nop
  40297b:	90                   	nop
  40297c:	90                   	nop
  40297d:	90                   	nop
  40297e:	90                   	nop
  40297f:	90                   	nop

0000000000402980 <_ValidateImageBase.part.0>:
  402980:	48 63 41 3c          	movslq 0x3c(%rcx),%rax
  402984:	48 01 c1             	add    %rax,%rcx
  402987:	31 c0                	xor    %eax,%eax
  402989:	81 39 50 45 00 00    	cmpl   $0x4550,(%rcx)
  40298f:	74 01                	je     402992 <_ValidateImageBase.part.0+0x12>
  402991:	c3                   	retq   
  402992:	31 c0                	xor    %eax,%eax
  402994:	66 81 79 18 0b 02    	cmpw   $0x20b,0x18(%rcx)
  40299a:	0f 94 c0             	sete   %al
  40299d:	c3                   	retq   
  40299e:	66 90                	xchg   %ax,%ax

00000000004029a0 <_ValidateImageBase>:
  4029a0:	66 81 39 4d 5a       	cmpw   $0x5a4d,(%rcx)
  4029a5:	74 09                	je     4029b0 <_ValidateImageBase+0x10>
  4029a7:	31 c0                	xor    %eax,%eax
  4029a9:	c3                   	retq   
  4029aa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  4029b0:	eb ce                	jmp    402980 <_ValidateImageBase.part.0>
  4029b2:	0f 1f 40 00          	nopl   0x0(%rax)
  4029b6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  4029bd:	00 00 00 

00000000004029c0 <_FindPESection>:
  4029c0:	48 63 41 3c          	movslq 0x3c(%rcx),%rax
  4029c4:	48 01 c1             	add    %rax,%rcx
  4029c7:	0f b7 41 14          	movzwl 0x14(%rcx),%eax
  4029cb:	48 8d 44 01 18       	lea    0x18(%rcx,%rax,1),%rax
  4029d0:	0f b7 49 06          	movzwl 0x6(%rcx),%ecx
  4029d4:	85 c9                	test   %ecx,%ecx
  4029d6:	74 29                	je     402a01 <_FindPESection+0x41>
  4029d8:	83 e9 01             	sub    $0x1,%ecx
  4029db:	48 8d 0c 89          	lea    (%rcx,%rcx,4),%rcx
  4029df:	4c 8d 4c c8 28       	lea    0x28(%rax,%rcx,8),%r9
  4029e4:	44 8b 40 0c          	mov    0xc(%rax),%r8d
  4029e8:	49 39 d0             	cmp    %rdx,%r8
  4029eb:	4c 89 c1             	mov    %r8,%rcx
  4029ee:	77 08                	ja     4029f8 <_FindPESection+0x38>
  4029f0:	03 48 08             	add    0x8(%rax),%ecx
  4029f3:	48 39 d1             	cmp    %rdx,%rcx
  4029f6:	77 0b                	ja     402a03 <_FindPESection+0x43>
  4029f8:	48 83 c0 28          	add    $0x28,%rax
  4029fc:	4c 39 c8             	cmp    %r9,%rax
  4029ff:	75 e3                	jne    4029e4 <_FindPESection+0x24>
  402a01:	31 c0                	xor    %eax,%eax
  402a03:	c3                   	retq   
  402a04:	66 90                	xchg   %ax,%ax
  402a06:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  402a0d:	00 00 00 

0000000000402a10 <_FindPESectionByName>:
  402a10:	57                   	push   %rdi
  402a11:	56                   	push   %rsi
  402a12:	53                   	push   %rbx
  402a13:	48 83 ec 20          	sub    $0x20,%rsp
  402a17:	48 89 ce             	mov    %rcx,%rsi
  402a1a:	e8 a1 03 00 00       	callq  402dc0 <strlen>
  402a1f:	48 83 f8 08          	cmp    $0x8,%rax
  402a23:	77 6b                	ja     402a90 <_FindPESectionByName+0x80>
  402a25:	48 8b 15 74 59 00 00 	mov    0x5974(%rip),%rdx        # 4083a0 <.refptr.__image_base__>
  402a2c:	66 81 3a 4d 5a       	cmpw   $0x5a4d,(%rdx)
  402a31:	75 5d                	jne    402a90 <_FindPESectionByName+0x80>
  402a33:	48 89 d1             	mov    %rdx,%rcx
  402a36:	e8 45 ff ff ff       	callq  402980 <_ValidateImageBase.part.0>
  402a3b:	85 c0                	test   %eax,%eax
  402a3d:	74 51                	je     402a90 <_FindPESectionByName+0x80>
  402a3f:	48 63 4a 3c          	movslq 0x3c(%rdx),%rcx
  402a43:	48 01 d1             	add    %rdx,%rcx
  402a46:	0f b7 41 14          	movzwl 0x14(%rcx),%eax
  402a4a:	48 8d 5c 01 18       	lea    0x18(%rcx,%rax,1),%rbx
  402a4f:	0f b7 41 06          	movzwl 0x6(%rcx),%eax
  402a53:	85 c0                	test   %eax,%eax
  402a55:	74 39                	je     402a90 <_FindPESectionByName+0x80>
  402a57:	83 e8 01             	sub    $0x1,%eax
  402a5a:	48 8d 04 80          	lea    (%rax,%rax,4),%rax
  402a5e:	48 8d 7c c3 28       	lea    0x28(%rbx,%rax,8),%rdi
  402a63:	eb 09                	jmp    402a6e <_FindPESectionByName+0x5e>
  402a65:	48 83 c3 28          	add    $0x28,%rbx
  402a69:	48 39 fb             	cmp    %rdi,%rbx
  402a6c:	74 22                	je     402a90 <_FindPESectionByName+0x80>
  402a6e:	41 b8 08 00 00 00    	mov    $0x8,%r8d
  402a74:	48 89 f2             	mov    %rsi,%rdx
  402a77:	48 89 d9             	mov    %rbx,%rcx
  402a7a:	e8 39 03 00 00       	callq  402db8 <strncmp>
  402a7f:	85 c0                	test   %eax,%eax
  402a81:	75 e2                	jne    402a65 <_FindPESectionByName+0x55>
  402a83:	48 89 d8             	mov    %rbx,%rax
  402a86:	48 83 c4 20          	add    $0x20,%rsp
  402a8a:	5b                   	pop    %rbx
  402a8b:	5e                   	pop    %rsi
  402a8c:	5f                   	pop    %rdi
  402a8d:	c3                   	retq   
  402a8e:	66 90                	xchg   %ax,%ax
  402a90:	31 db                	xor    %ebx,%ebx
  402a92:	48 89 d8             	mov    %rbx,%rax
  402a95:	48 83 c4 20          	add    $0x20,%rsp
  402a99:	5b                   	pop    %rbx
  402a9a:	5e                   	pop    %rsi
  402a9b:	5f                   	pop    %rdi
  402a9c:	c3                   	retq   
  402a9d:	0f 1f 00             	nopl   (%rax)

0000000000402aa0 <__mingw_GetSectionForAddress>:
  402aa0:	48 83 ec 28          	sub    $0x28,%rsp
  402aa4:	4c 8b 05 f5 58 00 00 	mov    0x58f5(%rip),%r8        # 4083a0 <.refptr.__image_base__>
  402aab:	66 41 81 38 4d 5a    	cmpw   $0x5a4d,(%r8)
  402ab1:	48 89 ca             	mov    %rcx,%rdx
  402ab4:	75 57                	jne    402b0d <__mingw_GetSectionForAddress+0x6d>
  402ab6:	4c 89 c1             	mov    %r8,%rcx
  402ab9:	e8 c2 fe ff ff       	callq  402980 <_ValidateImageBase.part.0>
  402abe:	85 c0                	test   %eax,%eax
  402ac0:	74 4b                	je     402b0d <__mingw_GetSectionForAddress+0x6d>
  402ac2:	49 63 40 3c          	movslq 0x3c(%r8),%rax
  402ac6:	48 89 d1             	mov    %rdx,%rcx
  402ac9:	4c 29 c1             	sub    %r8,%rcx
  402acc:	49 01 c0             	add    %rax,%r8
  402acf:	41 0f b7 50 06       	movzwl 0x6(%r8),%edx
  402ad4:	41 0f b7 40 14       	movzwl 0x14(%r8),%eax
  402ad9:	85 d2                	test   %edx,%edx
  402adb:	49 8d 44 00 18       	lea    0x18(%r8,%rax,1),%rax
  402ae0:	74 2b                	je     402b0d <__mingw_GetSectionForAddress+0x6d>
  402ae2:	83 ea 01             	sub    $0x1,%edx
  402ae5:	48 8d 14 92          	lea    (%rdx,%rdx,4),%rdx
  402ae9:	4c 8d 4c d0 28       	lea    0x28(%rax,%rdx,8),%r9
  402aee:	66 90                	xchg   %ax,%ax
  402af0:	44 8b 40 0c          	mov    0xc(%rax),%r8d
  402af4:	4c 39 c1             	cmp    %r8,%rcx
  402af7:	4c 89 c2             	mov    %r8,%rdx
  402afa:	72 08                	jb     402b04 <__mingw_GetSectionForAddress+0x64>
  402afc:	03 50 08             	add    0x8(%rax),%edx
  402aff:	48 39 d1             	cmp    %rdx,%rcx
  402b02:	72 0b                	jb     402b0f <__mingw_GetSectionForAddress+0x6f>
  402b04:	48 83 c0 28          	add    $0x28,%rax
  402b08:	4c 39 c8             	cmp    %r9,%rax
  402b0b:	75 e3                	jne    402af0 <__mingw_GetSectionForAddress+0x50>
  402b0d:	31 c0                	xor    %eax,%eax
  402b0f:	48 83 c4 28          	add    $0x28,%rsp
  402b13:	c3                   	retq   
  402b14:	66 90                	xchg   %ax,%ax
  402b16:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  402b1d:	00 00 00 

0000000000402b20 <__mingw_GetSectionCount>:
  402b20:	48 83 ec 28          	sub    $0x28,%rsp
  402b24:	48 8b 15 75 58 00 00 	mov    0x5875(%rip),%rdx        # 4083a0 <.refptr.__image_base__>
  402b2b:	45 31 c0             	xor    %r8d,%r8d
  402b2e:	66 81 3a 4d 5a       	cmpw   $0x5a4d,(%rdx)
  402b33:	74 0b                	je     402b40 <__mingw_GetSectionCount+0x20>
  402b35:	44 89 c0             	mov    %r8d,%eax
  402b38:	48 83 c4 28          	add    $0x28,%rsp
  402b3c:	c3                   	retq   
  402b3d:	0f 1f 00             	nopl   (%rax)
  402b40:	48 89 d1             	mov    %rdx,%rcx
  402b43:	e8 38 fe ff ff       	callq  402980 <_ValidateImageBase.part.0>
  402b48:	85 c0                	test   %eax,%eax
  402b4a:	74 e9                	je     402b35 <__mingw_GetSectionCount+0x15>
  402b4c:	48 63 42 3c          	movslq 0x3c(%rdx),%rax
  402b50:	44 0f b7 44 10 06    	movzwl 0x6(%rax,%rdx,1),%r8d
  402b56:	44 89 c0             	mov    %r8d,%eax
  402b59:	48 83 c4 28          	add    $0x28,%rsp
  402b5d:	c3                   	retq   
  402b5e:	66 90                	xchg   %ax,%ax

0000000000402b60 <_FindPESectionExec>:
  402b60:	48 83 ec 28          	sub    $0x28,%rsp
  402b64:	4c 8b 05 35 58 00 00 	mov    0x5835(%rip),%r8        # 4083a0 <.refptr.__image_base__>
  402b6b:	66 41 81 38 4d 5a    	cmpw   $0x5a4d,(%r8)
  402b71:	48 89 ca             	mov    %rcx,%rdx
  402b74:	75 52                	jne    402bc8 <_FindPESectionExec+0x68>
  402b76:	4c 89 c1             	mov    %r8,%rcx
  402b79:	e8 02 fe ff ff       	callq  402980 <_ValidateImageBase.part.0>
  402b7e:	85 c0                	test   %eax,%eax
  402b80:	74 46                	je     402bc8 <_FindPESectionExec+0x68>
  402b82:	49 63 48 3c          	movslq 0x3c(%r8),%rcx
  402b86:	4c 01 c1             	add    %r8,%rcx
  402b89:	0f b7 41 14          	movzwl 0x14(%rcx),%eax
  402b8d:	48 8d 44 01 18       	lea    0x18(%rcx,%rax,1),%rax
  402b92:	0f b7 49 06          	movzwl 0x6(%rcx),%ecx
  402b96:	85 c9                	test   %ecx,%ecx
  402b98:	74 2e                	je     402bc8 <_FindPESectionExec+0x68>
  402b9a:	83 e9 01             	sub    $0x1,%ecx
  402b9d:	48 8d 0c 89          	lea    (%rcx,%rcx,4),%rcx
  402ba1:	48 8d 4c c8 28       	lea    0x28(%rax,%rcx,8),%rcx
  402ba6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  402bad:	00 00 00 
  402bb0:	f6 40 27 20          	testb  $0x20,0x27(%rax)
  402bb4:	74 09                	je     402bbf <_FindPESectionExec+0x5f>
  402bb6:	48 85 d2             	test   %rdx,%rdx
  402bb9:	74 0f                	je     402bca <_FindPESectionExec+0x6a>
  402bbb:	48 83 ea 01          	sub    $0x1,%rdx
  402bbf:	48 83 c0 28          	add    $0x28,%rax
  402bc3:	48 39 c8             	cmp    %rcx,%rax
  402bc6:	75 e8                	jne    402bb0 <_FindPESectionExec+0x50>
  402bc8:	31 c0                	xor    %eax,%eax
  402bca:	48 83 c4 28          	add    $0x28,%rsp
  402bce:	c3                   	retq   
  402bcf:	90                   	nop

0000000000402bd0 <_GetPEImageBase>:
  402bd0:	48 83 ec 28          	sub    $0x28,%rsp
  402bd4:	48 8b 15 c5 57 00 00 	mov    0x57c5(%rip),%rdx        # 4083a0 <.refptr.__image_base__>
  402bdb:	66 81 3a 4d 5a       	cmpw   $0x5a4d,(%rdx)
  402be0:	75 1e                	jne    402c00 <_GetPEImageBase+0x30>
  402be2:	48 89 d1             	mov    %rdx,%rcx
  402be5:	e8 96 fd ff ff       	callq  402980 <_ValidateImageBase.part.0>
  402bea:	85 c0                	test   %eax,%eax
  402bec:	b8 00 00 00 00       	mov    $0x0,%eax
  402bf1:	48 0f 45 c2          	cmovne %rdx,%rax
  402bf5:	48 83 c4 28          	add    $0x28,%rsp
  402bf9:	c3                   	retq   
  402bfa:	66 0f 1f 44 00 00    	nopw   0x0(%rax,%rax,1)
  402c00:	31 c0                	xor    %eax,%eax
  402c02:	48 83 c4 28          	add    $0x28,%rsp
  402c06:	c3                   	retq   
  402c07:	66 0f 1f 84 00 00 00 	nopw   0x0(%rax,%rax,1)
  402c0e:	00 00 

0000000000402c10 <_IsNonwritableInCurrentImage>:
  402c10:	48 83 ec 28          	sub    $0x28,%rsp
  402c14:	4c 8b 05 85 57 00 00 	mov    0x5785(%rip),%r8        # 4083a0 <.refptr.__image_base__>
  402c1b:	31 c0                	xor    %eax,%eax
  402c1d:	66 41 81 38 4d 5a    	cmpw   $0x5a4d,(%r8)
  402c23:	48 89 ca             	mov    %rcx,%rdx
  402c26:	74 08                	je     402c30 <_IsNonwritableInCurrentImage+0x20>
  402c28:	48 83 c4 28          	add    $0x28,%rsp
  402c2c:	c3                   	retq   
  402c2d:	0f 1f 00             	nopl   (%rax)
  402c30:	4c 89 c1             	mov    %r8,%rcx
  402c33:	e8 48 fd ff ff       	callq  402980 <_ValidateImageBase.part.0>
  402c38:	85 c0                	test   %eax,%eax
  402c3a:	74 ec                	je     402c28 <_IsNonwritableInCurrentImage+0x18>
  402c3c:	49 63 40 3c          	movslq 0x3c(%r8),%rax
  402c40:	48 89 d1             	mov    %rdx,%rcx
  402c43:	4c 29 c1             	sub    %r8,%rcx
  402c46:	49 01 c0             	add    %rax,%r8
  402c49:	41 0f b7 50 06       	movzwl 0x6(%r8),%edx
  402c4e:	41 0f b7 40 14       	movzwl 0x14(%r8),%eax
  402c53:	85 d2                	test   %edx,%edx
  402c55:	49 8d 44 00 18       	lea    0x18(%r8,%rax,1),%rax
  402c5a:	74 31                	je     402c8d <_IsNonwritableInCurrentImage+0x7d>
  402c5c:	83 ea 01             	sub    $0x1,%edx
  402c5f:	48 8d 14 92          	lea    (%rdx,%rdx,4),%rdx
  402c63:	4c 8d 4c d0 28       	lea    0x28(%rax,%rdx,8),%r9
  402c68:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  402c6f:	00 
  402c70:	44 8b 40 0c          	mov    0xc(%rax),%r8d
  402c74:	4c 39 c1             	cmp    %r8,%rcx
  402c77:	4c 89 c2             	mov    %r8,%rdx
  402c7a:	72 08                	jb     402c84 <_IsNonwritableInCurrentImage+0x74>
  402c7c:	03 50 08             	add    0x8(%rax),%edx
  402c7f:	48 39 d1             	cmp    %rdx,%rcx
  402c82:	72 10                	jb     402c94 <_IsNonwritableInCurrentImage+0x84>
  402c84:	48 83 c0 28          	add    $0x28,%rax
  402c88:	4c 39 c8             	cmp    %r9,%rax
  402c8b:	75 e3                	jne    402c70 <_IsNonwritableInCurrentImage+0x60>
  402c8d:	31 c0                	xor    %eax,%eax
  402c8f:	48 83 c4 28          	add    $0x28,%rsp
  402c93:	c3                   	retq   
  402c94:	8b 40 24             	mov    0x24(%rax),%eax
  402c97:	f7 d0                	not    %eax
  402c99:	c1 e8 1f             	shr    $0x1f,%eax
  402c9c:	48 83 c4 28          	add    $0x28,%rsp
  402ca0:	c3                   	retq   
  402ca1:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
  402ca6:	66 2e 0f 1f 84 00 00 	nopw   %cs:0x0(%rax,%rax,1)
  402cad:	00 00 00 

0000000000402cb0 <__mingw_enum_import_library_names>:
  402cb0:	48 83 ec 28          	sub    $0x28,%rsp
  402cb4:	4c 8b 1d e5 56 00 00 	mov    0x56e5(%rip),%r11        # 4083a0 <.refptr.__image_base__>
  402cbb:	66 41 81 3b 4d 5a    	cmpw   $0x5a4d,(%r11)
  402cc1:	41 89 c9             	mov    %ecx,%r9d
  402cc4:	75 58                	jne    402d1e <__mingw_enum_import_library_names+0x6e>
  402cc6:	4c 89 d9             	mov    %r11,%rcx
  402cc9:	e8 b2 fc ff ff       	callq  402980 <_ValidateImageBase.part.0>
  402cce:	85 c0                	test   %eax,%eax
  402cd0:	74 4c                	je     402d1e <__mingw_enum_import_library_names+0x6e>
  402cd2:	49 63 43 3c          	movslq 0x3c(%r11),%rax
  402cd6:	4c 01 d8             	add    %r11,%rax
  402cd9:	8b 90 90 00 00 00    	mov    0x90(%rax),%edx
  402cdf:	85 d2                	test   %edx,%edx
  402ce1:	74 3b                	je     402d1e <__mingw_enum_import_library_names+0x6e>
  402ce3:	0f b7 48 14          	movzwl 0x14(%rax),%ecx
  402ce7:	48 8d 4c 08 18       	lea    0x18(%rax,%rcx,1),%rcx
  402cec:	0f b7 40 06          	movzwl 0x6(%rax),%eax
  402cf0:	85 c0                	test   %eax,%eax
  402cf2:	74 2a                	je     402d1e <__mingw_enum_import_library_names+0x6e>
  402cf4:	83 e8 01             	sub    $0x1,%eax
  402cf7:	48 8d 04 80          	lea    (%rax,%rax,4),%rax
  402cfb:	48 8d 44 c1 28       	lea    0x28(%rcx,%rax,8),%rax
  402d00:	44 8b 51 0c          	mov    0xc(%rcx),%r10d
  402d04:	4c 39 d2             	cmp    %r10,%rdx
  402d07:	4d 89 d0             	mov    %r10,%r8
  402d0a:	72 09                	jb     402d15 <__mingw_enum_import_library_names+0x65>
  402d0c:	44 03 41 08          	add    0x8(%rcx),%r8d
  402d10:	4c 39 c2             	cmp    %r8,%rdx
  402d13:	72 10                	jb     402d25 <__mingw_enum_import_library_names+0x75>
  402d15:	48 83 c1 28          	add    $0x28,%rcx
  402d19:	48 39 c1             	cmp    %rax,%rcx
  402d1c:	75 e2                	jne    402d00 <__mingw_enum_import_library_names+0x50>
  402d1e:	31 c0                	xor    %eax,%eax
  402d20:	48 83 c4 28          	add    $0x28,%rsp
  402d24:	c3                   	retq   
  402d25:	4c 01 da             	add    %r11,%rdx
  402d28:	75 0e                	jne    402d38 <__mingw_enum_import_library_names+0x88>
  402d2a:	eb f2                	jmp    402d1e <__mingw_enum_import_library_names+0x6e>
  402d2c:	0f 1f 40 00          	nopl   0x0(%rax)
  402d30:	41 83 e9 01          	sub    $0x1,%r9d
  402d34:	48 83 c2 14          	add    $0x14,%rdx
  402d38:	8b 4a 04             	mov    0x4(%rdx),%ecx
  402d3b:	85 c9                	test   %ecx,%ecx
  402d3d:	75 07                	jne    402d46 <__mingw_enum_import_library_names+0x96>
  402d3f:	8b 42 0c             	mov    0xc(%rdx),%eax
  402d42:	85 c0                	test   %eax,%eax
  402d44:	74 d8                	je     402d1e <__mingw_enum_import_library_names+0x6e>
  402d46:	45 85 c9             	test   %r9d,%r9d
  402d49:	7f e5                	jg     402d30 <__mingw_enum_import_library_names+0x80>
  402d4b:	8b 42 0c             	mov    0xc(%rdx),%eax
  402d4e:	4c 01 d8             	add    %r11,%rax
  402d51:	48 83 c4 28          	add    $0x28,%rsp
  402d55:	c3                   	retq   
  402d56:	90                   	nop
  402d57:	90                   	nop
  402d58:	90                   	nop
  402d59:	90                   	nop
  402d5a:	90                   	nop
  402d5b:	90                   	nop
  402d5c:	90                   	nop
  402d5d:	90                   	nop
  402d5e:	90                   	nop
  402d5f:	90                   	nop

0000000000402d60 <_Unwind_Resume>:
  402d60:	ff 25 5e 95 05 00    	jmpq   *0x5955e(%rip)        # 45c2c4 <__IAT_start__>
  402d66:	90                   	nop
  402d67:	90                   	nop
  402d68:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  402d6f:	00 

0000000000402d70 <___chkstk_ms>:
  402d70:	51                   	push   %rcx
  402d71:	50                   	push   %rax
  402d72:	48 3d 00 10 00 00    	cmp    $0x1000,%rax
  402d78:	48 8d 4c 24 18       	lea    0x18(%rsp),%rcx
  402d7d:	72 19                	jb     402d98 <___chkstk_ms+0x28>
  402d7f:	48 81 e9 00 10 00 00 	sub    $0x1000,%rcx
  402d86:	48 83 09 00          	orq    $0x0,(%rcx)
  402d8a:	48 2d 00 10 00 00    	sub    $0x1000,%rax
  402d90:	48 3d 00 10 00 00    	cmp    $0x1000,%rax
  402d96:	77 e7                	ja     402d7f <___chkstk_ms+0xf>
  402d98:	48 29 c1             	sub    %rax,%rcx
  402d9b:	48 83 09 00          	orq    $0x0,(%rcx)
  402d9f:	58                   	pop    %rax
  402da0:	59                   	pop    %rcx
  402da1:	c3                   	retq   
  402da2:	90                   	nop
  402da3:	90                   	nop
  402da4:	90                   	nop
  402da5:	90                   	nop
  402da6:	90                   	nop
  402da7:	90                   	nop
  402da8:	90                   	nop
  402da9:	90                   	nop
  402daa:	90                   	nop
  402dab:	90                   	nop
  402dac:	90                   	nop
  402dad:	90                   	nop
  402dae:	90                   	nop
  402daf:	90                   	nop

0000000000402db0 <vfprintf>:
  402db0:	ff 25 a6 96 05 00    	jmpq   *0x596a6(%rip)        # 45c45c <__imp_vfprintf>
  402db6:	90                   	nop
  402db7:	90                   	nop

0000000000402db8 <strncmp>:
  402db8:	ff 25 96 96 05 00    	jmpq   *0x59696(%rip)        # 45c454 <__imp_strncmp>
  402dbe:	90                   	nop
  402dbf:	90                   	nop

0000000000402dc0 <strlen>:
  402dc0:	ff 25 86 96 05 00    	jmpq   *0x59686(%rip)        # 45c44c <__imp_strlen>
  402dc6:	90                   	nop
  402dc7:	90                   	nop

0000000000402dc8 <signal>:
  402dc8:	ff 25 76 96 05 00    	jmpq   *0x59676(%rip)        # 45c444 <__imp_signal>
  402dce:	90                   	nop
  402dcf:	90                   	nop

0000000000402dd0 <memmove>:
  402dd0:	ff 25 66 96 05 00    	jmpq   *0x59666(%rip)        # 45c43c <__imp_memmove>
  402dd6:	90                   	nop
  402dd7:	90                   	nop

0000000000402dd8 <memcpy>:
  402dd8:	ff 25 56 96 05 00    	jmpq   *0x59656(%rip)        # 45c434 <__imp_memcpy>
  402dde:	90                   	nop
  402ddf:	90                   	nop

0000000000402de0 <malloc>:
  402de0:	ff 25 46 96 05 00    	jmpq   *0x59646(%rip)        # 45c42c <__imp_malloc>
  402de6:	90                   	nop
  402de7:	90                   	nop

0000000000402de8 <fwrite>:
  402de8:	ff 25 36 96 05 00    	jmpq   *0x59636(%rip)        # 45c424 <__imp_fwrite>
  402dee:	90                   	nop
  402def:	90                   	nop

0000000000402df0 <free>:
  402df0:	ff 25 26 96 05 00    	jmpq   *0x59626(%rip)        # 45c41c <__imp_free>
  402df6:	90                   	nop
  402df7:	90                   	nop

0000000000402df8 <fprintf>:
  402df8:	ff 25 16 96 05 00    	jmpq   *0x59616(%rip)        # 45c414 <__imp_fprintf>
  402dfe:	90                   	nop
  402dff:	90                   	nop

0000000000402e00 <exit>:
  402e00:	ff 25 06 96 05 00    	jmpq   *0x59606(%rip)        # 45c40c <__imp_exit>
  402e06:	90                   	nop
  402e07:	90                   	nop

0000000000402e08 <calloc>:
  402e08:	ff 25 f6 95 05 00    	jmpq   *0x595f6(%rip)        # 45c404 <__imp_calloc>
  402e0e:	90                   	nop
  402e0f:	90                   	nop

0000000000402e10 <abort>:
  402e10:	ff 25 e6 95 05 00    	jmpq   *0x595e6(%rip)        # 45c3fc <__imp_abort>
  402e16:	90                   	nop
  402e17:	90                   	nop

0000000000402e18 <_onexit>:
  402e18:	ff 25 d6 95 05 00    	jmpq   *0x595d6(%rip)        # 45c3f4 <__imp__onexit>
  402e1e:	90                   	nop
  402e1f:	90                   	nop

0000000000402e20 <_initterm>:
  402e20:	ff 25 c6 95 05 00    	jmpq   *0x595c6(%rip)        # 45c3ec <__imp__initterm>
  402e26:	90                   	nop
  402e27:	90                   	nop

0000000000402e28 <_cexit>:
  402e28:	ff 25 ae 95 05 00    	jmpq   *0x595ae(%rip)        # 45c3dc <__imp__cexit>
  402e2e:	90                   	nop
  402e2f:	90                   	nop

0000000000402e30 <_amsg_exit>:
  402e30:	ff 25 9e 95 05 00    	jmpq   *0x5959e(%rip)        # 45c3d4 <__imp__amsg_exit>
  402e36:	90                   	nop
  402e37:	90                   	nop

0000000000402e38 <__setusermatherr>:
  402e38:	ff 25 86 95 05 00    	jmpq   *0x59586(%rip)        # 45c3c4 <__imp___setusermatherr>
  402e3e:	90                   	nop
  402e3f:	90                   	nop

0000000000402e40 <__set_app_type>:
  402e40:	ff 25 76 95 05 00    	jmpq   *0x59576(%rip)        # 45c3bc <__imp___set_app_type>
  402e46:	90                   	nop
  402e47:	90                   	nop

0000000000402e48 <__lconv_init>:
  402e48:	ff 25 66 95 05 00    	jmpq   *0x59566(%rip)        # 45c3b4 <__imp___lconv_init>
  402e4e:	90                   	nop
  402e4f:	90                   	nop

0000000000402e50 <__getmainargs>:
  402e50:	ff 25 46 95 05 00    	jmpq   *0x59546(%rip)        # 45c39c <__imp___getmainargs>
  402e56:	90                   	nop
  402e57:	90                   	nop

0000000000402e58 <__C_specific_handler>:
  402e58:	ff 25 36 95 05 00    	jmpq   *0x59536(%rip)        # 45c394 <__imp___C_specific_handler>
  402e5e:	90                   	nop
  402e5f:	90                   	nop

0000000000402e60 <__acrt_iob_func>:
  402e60:	53                   	push   %rbx
  402e61:	48 83 ec 20          	sub    $0x20,%rsp
  402e65:	89 cb                	mov    %ecx,%ebx
  402e67:	e8 54 00 00 00       	callq  402ec0 <__iob_func>
  402e6c:	89 d9                	mov    %ebx,%ecx
  402e6e:	48 8d 14 49          	lea    (%rcx,%rcx,2),%rdx
  402e72:	48 c1 e2 04          	shl    $0x4,%rdx
  402e76:	48 01 d0             	add    %rdx,%rax
  402e79:	48 83 c4 20          	add    $0x20,%rsp
  402e7d:	5b                   	pop    %rbx
  402e7e:	c3                   	retq   
  402e7f:	90                   	nop

0000000000402e80 <_get_invalid_parameter_handler>:
  402e80:	48 8b 05 e9 8a 05 00 	mov    0x58ae9(%rip),%rax        # 45b970 <handler>
  402e87:	c3                   	retq   
  402e88:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  402e8f:	00 

0000000000402e90 <_set_invalid_parameter_handler>:
  402e90:	48 89 c8             	mov    %rcx,%rax
  402e93:	48 87 05 d6 8a 05 00 	xchg   %rax,0x58ad6(%rip)        # 45b970 <handler>
  402e9a:	c3                   	retq   
  402e9b:	90                   	nop
  402e9c:	90                   	nop
  402e9d:	90                   	nop
  402e9e:	90                   	nop
  402e9f:	90                   	nop

0000000000402ea0 <__p__acmdln>:
  402ea0:	48 8b 05 19 55 00 00 	mov    0x5519(%rip),%rax        # 4083c0 <.refptr.__imp__acmdln>
  402ea7:	48 8b 00             	mov    (%rax),%rax
  402eaa:	c3                   	retq   
  402eab:	90                   	nop
  402eac:	90                   	nop
  402ead:	90                   	nop
  402eae:	90                   	nop
  402eaf:	90                   	nop

0000000000402eb0 <__p__fmode>:
  402eb0:	48 8b 05 19 55 00 00 	mov    0x5519(%rip),%rax        # 4083d0 <.refptr.__imp__fmode>
  402eb7:	48 8b 00             	mov    (%rax),%rax
  402eba:	c3                   	retq   
  402ebb:	90                   	nop
  402ebc:	90                   	nop
  402ebd:	90                   	nop
  402ebe:	90                   	nop
  402ebf:	90                   	nop

0000000000402ec0 <__iob_func>:
  402ec0:	ff 25 e6 94 05 00    	jmpq   *0x594e6(%rip)        # 45c3ac <__imp___iob_func>
  402ec6:	90                   	nop
  402ec7:	90                   	nop
  402ec8:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  402ecf:	00 

0000000000402ed0 <VirtualQuery>:
  402ed0:	ff 25 ae 94 05 00    	jmpq   *0x594ae(%rip)        # 45c384 <__imp_VirtualQuery>
  402ed6:	90                   	nop
  402ed7:	90                   	nop

0000000000402ed8 <VirtualProtect>:
  402ed8:	ff 25 9e 94 05 00    	jmpq   *0x5949e(%rip)        # 45c37c <__imp_VirtualProtect>
  402ede:	90                   	nop
  402edf:	90                   	nop

0000000000402ee0 <UnhandledExceptionFilter>:
  402ee0:	ff 25 8e 94 05 00    	jmpq   *0x5948e(%rip)        # 45c374 <__imp_UnhandledExceptionFilter>
  402ee6:	90                   	nop
  402ee7:	90                   	nop

0000000000402ee8 <TlsGetValue>:
  402ee8:	ff 25 7e 94 05 00    	jmpq   *0x5947e(%rip)        # 45c36c <__imp_TlsGetValue>
  402eee:	90                   	nop
  402eef:	90                   	nop

0000000000402ef0 <TerminateProcess>:
  402ef0:	ff 25 6e 94 05 00    	jmpq   *0x5946e(%rip)        # 45c364 <__imp_TerminateProcess>
  402ef6:	90                   	nop
  402ef7:	90                   	nop

0000000000402ef8 <Sleep>:
  402ef8:	ff 25 5e 94 05 00    	jmpq   *0x5945e(%rip)        # 45c35c <__imp_Sleep>
  402efe:	90                   	nop
  402eff:	90                   	nop

0000000000402f00 <SetUnhandledExceptionFilter>:
  402f00:	ff 25 4e 94 05 00    	jmpq   *0x5944e(%rip)        # 45c354 <__imp_SetUnhandledExceptionFilter>
  402f06:	90                   	nop
  402f07:	90                   	nop

0000000000402f08 <RtlVirtualUnwind>:
  402f08:	ff 25 3e 94 05 00    	jmpq   *0x5943e(%rip)        # 45c34c <__imp_RtlVirtualUnwind>
  402f0e:	90                   	nop
  402f0f:	90                   	nop

0000000000402f10 <RtlLookupFunctionEntry>:
  402f10:	ff 25 2e 94 05 00    	jmpq   *0x5942e(%rip)        # 45c344 <__imp_RtlLookupFunctionEntry>
  402f16:	90                   	nop
  402f17:	90                   	nop

0000000000402f18 <RtlCaptureContext>:
  402f18:	ff 25 1e 94 05 00    	jmpq   *0x5941e(%rip)        # 45c33c <__imp_RtlCaptureContext>
  402f1e:	90                   	nop
  402f1f:	90                   	nop

0000000000402f20 <RtlAddFunctionTable>:
  402f20:	ff 25 0e 94 05 00    	jmpq   *0x5940e(%rip)        # 45c334 <__imp_RtlAddFunctionTable>
  402f26:	90                   	nop
  402f27:	90                   	nop

0000000000402f28 <QueryPerformanceCounter>:
  402f28:	ff 25 fe 93 05 00    	jmpq   *0x593fe(%rip)        # 45c32c <__imp_QueryPerformanceCounter>
  402f2e:	90                   	nop
  402f2f:	90                   	nop

0000000000402f30 <LeaveCriticalSection>:
  402f30:	ff 25 ee 93 05 00    	jmpq   *0x593ee(%rip)        # 45c324 <__imp_LeaveCriticalSection>
  402f36:	90                   	nop
  402f37:	90                   	nop

0000000000402f38 <InitializeCriticalSection>:
  402f38:	ff 25 de 93 05 00    	jmpq   *0x593de(%rip)        # 45c31c <__imp_InitializeCriticalSection>
  402f3e:	90                   	nop
  402f3f:	90                   	nop

0000000000402f40 <GetTickCount>:
  402f40:	ff 25 ce 93 05 00    	jmpq   *0x593ce(%rip)        # 45c314 <__imp_GetTickCount>
  402f46:	90                   	nop
  402f47:	90                   	nop

0000000000402f48 <GetSystemTimeAsFileTime>:
  402f48:	ff 25 be 93 05 00    	jmpq   *0x593be(%rip)        # 45c30c <__imp_GetSystemTimeAsFileTime>
  402f4e:	90                   	nop
  402f4f:	90                   	nop

0000000000402f50 <GetStartupInfoA>:
  402f50:	ff 25 ae 93 05 00    	jmpq   *0x593ae(%rip)        # 45c304 <__imp_GetStartupInfoA>
  402f56:	90                   	nop
  402f57:	90                   	nop

0000000000402f58 <GetLastError>:
  402f58:	ff 25 9e 93 05 00    	jmpq   *0x5939e(%rip)        # 45c2fc <__imp_GetLastError>
  402f5e:	90                   	nop
  402f5f:	90                   	nop

0000000000402f60 <GetCurrentThreadId>:
  402f60:	ff 25 8e 93 05 00    	jmpq   *0x5938e(%rip)        # 45c2f4 <__imp_GetCurrentThreadId>
  402f66:	90                   	nop
  402f67:	90                   	nop

0000000000402f68 <GetCurrentProcessId>:
  402f68:	ff 25 7e 93 05 00    	jmpq   *0x5937e(%rip)        # 45c2ec <__imp_GetCurrentProcessId>
  402f6e:	90                   	nop
  402f6f:	90                   	nop

0000000000402f70 <GetCurrentProcess>:
  402f70:	ff 25 6e 93 05 00    	jmpq   *0x5936e(%rip)        # 45c2e4 <__imp_GetCurrentProcess>
  402f76:	90                   	nop
  402f77:	90                   	nop

0000000000402f78 <EnterCriticalSection>:
  402f78:	ff 25 5e 93 05 00    	jmpq   *0x5935e(%rip)        # 45c2dc <__imp_EnterCriticalSection>
  402f7e:	90                   	nop
  402f7f:	90                   	nop

0000000000402f80 <DeleteCriticalSection>:
  402f80:	ff 25 4e 93 05 00    	jmpq   *0x5934e(%rip)        # 45c2d4 <__imp_DeleteCriticalSection>
  402f86:	90                   	nop
  402f87:	90                   	nop
  402f88:	0f 1f 84 00 00 00 00 	nopl   0x0(%rax,%rax,1)
  402f8f:	00 

0000000000402f90 <_ZN8my_queueIxE3getEv>:
  402f90:	55                   	push   %rbp
  402f91:	53                   	push   %rbx
  402f92:	48 83 ec 48          	sub    $0x48,%rsp
  402f96:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  402f9d:	00 
  402f9e:	48 89 4d e0          	mov    %rcx,-0x20(%rbp)
  402fa2:	48 89 55 e8          	mov    %rdx,-0x18(%rbp)
  402fa6:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  402faa:	48 83 c0 04          	add    $0x4,%rax
  402fae:	48 89 c1             	mov    %rax,%rcx
  402fb1:	e8 9a 05 00 00       	callq  403550 <_ZNKSt13__atomic_baseIiEcviEv>
  402fb6:	89 c3                	mov    %eax,%ebx
  402fb8:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  402fbc:	48 89 c1             	mov    %rax,%rcx
  402fbf:	e8 8c 05 00 00       	callq  403550 <_ZNKSt13__atomic_baseIiEcviEv>
  402fc4:	39 c3                	cmp    %eax,%ebx
  402fc6:	0f 9d c0             	setge  %al
  402fc9:	84 c0                	test   %al,%al
  402fcb:	74 29                	je     402ff6 <_ZN8my_queueIxE3getEv+0x66>
  402fcd:	c6 45 af 00          	movb   $0x0,-0x51(%rbp)
  402fd1:	48 c7 45 b0 00 00 00 	movq   $0x0,-0x50(%rbp)
  402fd8:	00 
  402fd9:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
  402fdd:	48 8d 55 af          	lea    -0x51(%rbp),%rdx
  402fe1:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
  402fe5:	49 89 d0             	mov    %rdx,%r8
  402fe8:	48 89 c2             	mov    %rax,%rdx
  402feb:	e8 20 30 00 00       	callq  406010 <_ZSt9make_pairIxbESt4pairINSt17__decay_and_stripIT_E6__typeENS1_IT0_E6__typeEEOS2_OS5_>
  402ff0:	90                   	nop
  402ff1:	e9 85 00 00 00       	jmpq   40307b <_ZN8my_queueIxE3getEv+0xeb>
  402ff6:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  402ffa:	48 83 c0 04          	add    $0x4,%rax
  402ffe:	ba 00 00 00 00       	mov    $0x0,%edx
  403003:	48 89 c1             	mov    %rax,%rcx
  403006:	e8 45 12 00 00       	callq  404250 <_ZNSt13__atomic_baseIiEppEi>
  40300b:	89 45 bc             	mov    %eax,-0x44(%rbp)
  40300e:	8b 45 bc             	mov    -0x44(%rbp),%eax
  403011:	48 98                	cltq   
  403013:	25 ff 0f 00 00       	and    $0xfff,%eax
  403018:	48 89 c2             	mov    %rax,%rdx
  40301b:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  40301f:	48 83 c0 08          	add    $0x8,%rax
  403023:	48 89 c1             	mov    %rax,%rcx
  403026:	e8 f5 19 00 00       	callq  404a20 <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EEixEy>
  40302b:	48 89 c1             	mov    %rax,%rcx
  40302e:	e8 3d 20 00 00       	callq  405070 <_ZNSt5queueIxSt5dequeIxSaIxEEE5frontEv>
  403033:	48 8b 00             	mov    (%rax),%rax
  403036:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
  40303a:	8b 45 bc             	mov    -0x44(%rbp),%eax
  40303d:	48 98                	cltq   
  40303f:	25 ff 0f 00 00       	and    $0xfff,%eax
  403044:	48 89 c2             	mov    %rax,%rdx
  403047:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  40304b:	48 83 c0 08          	add    $0x8,%rax
  40304f:	48 89 c1             	mov    %rax,%rcx
  403052:	e8 c9 19 00 00       	callq  404a20 <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EEixEy>
  403057:	48 89 c1             	mov    %rax,%rcx
  40305a:	e8 c1 1f 00 00       	callq  405020 <_ZNSt5queueIxSt5dequeIxSaIxEEE3popEv>
  40305f:	c6 45 bb 01          	movb   $0x1,-0x45(%rbp)
  403063:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
  403067:	48 8d 55 bb          	lea    -0x45(%rbp),%rdx
  40306b:	48 8d 45 a0          	lea    -0x60(%rbp),%rax
  40306f:	49 89 d0             	mov    %rdx,%r8
  403072:	48 89 c2             	mov    %rax,%rdx
  403075:	e8 46 2f 00 00       	callq  405fc0 <_ZSt9make_pairIRxbESt4pairINSt17__decay_and_stripIT_E6__typeENS2_IT0_E6__typeEEOS3_OS6_>
  40307a:	90                   	nop
  40307b:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
  40307f:	48 83 c4 48          	add    $0x48,%rsp
  403083:	5b                   	pop    %rbx
  403084:	5d                   	pop    %rbp
  403085:	c3                   	retq   
  403086:	90                   	nop
  403087:	90                   	nop
  403088:	90                   	nop
  403089:	90                   	nop
  40308a:	90                   	nop
  40308b:	90                   	nop
  40308c:	90                   	nop
  40308d:	90                   	nop
  40308e:	90                   	nop
  40308f:	90                   	nop

0000000000403090 <_ZN8my_queueIxE4pushEx>:
  403090:	55                   	push   %rbp
  403091:	48 89 e5             	mov    %rsp,%rbp
  403094:	48 83 ec 30          	sub    $0x30,%rsp
  403098:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40309c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4030a0:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4030a4:	ba 00 00 00 00       	mov    $0x0,%edx
  4030a9:	48 89 c1             	mov    %rax,%rcx
  4030ac:	e8 9f 11 00 00       	callq  404250 <_ZNSt13__atomic_baseIiEppEi>
  4030b1:	89 45 fc             	mov    %eax,-0x4(%rbp)
  4030b4:	8b 45 fc             	mov    -0x4(%rbp),%eax
  4030b7:	48 98                	cltq   
  4030b9:	25 ff 0f 00 00       	and    $0xfff,%eax
  4030be:	48 89 c2             	mov    %rax,%rdx
  4030c1:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4030c5:	48 83 c0 08          	add    $0x8,%rax
  4030c9:	48 89 c1             	mov    %rax,%rcx
  4030cc:	e8 4f 19 00 00       	callq  404a20 <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EEixEy>
  4030d1:	48 89 c1             	mov    %rax,%rcx
  4030d4:	48 8d 45 18          	lea    0x18(%rbp),%rax
  4030d8:	48 89 c2             	mov    %rax,%rdx
  4030db:	e8 60 1f 00 00       	callq  405040 <_ZNSt5queueIxSt5dequeIxSaIxEEE4pushERKx>
  4030e0:	90                   	nop
  4030e1:	48 83 c4 30          	add    $0x30,%rsp
  4030e5:	5d                   	pop    %rbp
  4030e6:	c3                   	retq   
  4030e7:	90                   	nop
  4030e8:	90                   	nop
  4030e9:	90                   	nop
  4030ea:	90                   	nop
  4030eb:	90                   	nop
  4030ec:	90                   	nop
  4030ed:	90                   	nop
  4030ee:	90                   	nop
  4030ef:	90                   	nop

00000000004030f0 <_ZN8my_queueIxEC1Ev>:
  4030f0:	55                   	push   %rbp
  4030f1:	48 89 e5             	mov    %rsp,%rbp
  4030f4:	48 83 ec 20          	sub    $0x20,%rsp
  4030f8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4030fc:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403100:	48 83 c0 08          	add    $0x8,%rax
  403104:	48 89 c1             	mov    %rax,%rcx
  403107:	e8 34 18 00 00       	callq  404940 <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EEC1Ev>
  40310c:	90                   	nop
  40310d:	48 83 c4 20          	add    $0x20,%rsp
  403111:	5d                   	pop    %rbp
  403112:	c3                   	retq   
  403113:	90                   	nop
  403114:	90                   	nop
  403115:	90                   	nop
  403116:	90                   	nop
  403117:	90                   	nop
  403118:	90                   	nop
  403119:	90                   	nop
  40311a:	90                   	nop
  40311b:	90                   	nop
  40311c:	90                   	nop
  40311d:	90                   	nop
  40311e:	90                   	nop
  40311f:	90                   	nop

0000000000403120 <_ZN8my_queueIxED1Ev>:
  403120:	55                   	push   %rbp
  403121:	48 89 e5             	mov    %rsp,%rbp
  403124:	48 83 ec 20          	sub    $0x20,%rsp
  403128:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40312c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403130:	48 83 c0 08          	add    $0x8,%rax
  403134:	48 89 c1             	mov    %rax,%rcx
  403137:	e8 94 18 00 00       	callq  4049d0 <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EED1Ev>
  40313c:	90                   	nop
  40313d:	48 83 c4 20          	add    $0x20,%rsp
  403141:	5d                   	pop    %rbp
  403142:	c3                   	retq   
  403143:	90                   	nop
  403144:	90                   	nop
  403145:	90                   	nop
  403146:	90                   	nop
  403147:	90                   	nop
  403148:	90                   	nop
  403149:	90                   	nop
  40314a:	90                   	nop
  40314b:	90                   	nop
  40314c:	90                   	nop
  40314d:	90                   	nop
  40314e:	90                   	nop
  40314f:	90                   	nop

0000000000403150 <_ZN9__gnu_cxx13new_allocatorIPxE10deallocateEPS1_y>:
  403150:	55                   	push   %rbp
  403151:	48 89 e5             	mov    %rsp,%rbp
  403154:	48 83 ec 20          	sub    $0x20,%rsp
  403158:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40315c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403160:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  403164:	48 8b 45 18          	mov    0x18(%rbp),%rax
  403168:	48 89 c1             	mov    %rax,%rcx
  40316b:	e8 10 e7 ff ff       	callq  401880 <_ZdlPv>
  403170:	90                   	nop
  403171:	48 83 c4 20          	add    $0x20,%rsp
  403175:	5d                   	pop    %rbp
  403176:	c3                   	retq   
  403177:	90                   	nop
  403178:	90                   	nop
  403179:	90                   	nop
  40317a:	90                   	nop
  40317b:	90                   	nop
  40317c:	90                   	nop
  40317d:	90                   	nop
  40317e:	90                   	nop
  40317f:	90                   	nop

0000000000403180 <_ZN9__gnu_cxx13new_allocatorIPxE8allocateEyPKv>:
  403180:	55                   	push   %rbp
  403181:	48 89 e5             	mov    %rsp,%rbp
  403184:	48 83 ec 20          	sub    $0x20,%rsp
  403188:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40318c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403190:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  403194:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403198:	e8 e3 02 00 00       	callq  403480 <_ZNK9__gnu_cxx13new_allocatorIPxE8max_sizeEv>
  40319d:	48 39 45 18          	cmp    %rax,0x18(%rbp)
  4031a1:	0f 97 c0             	seta   %al
  4031a4:	84 c0                	test   %al,%al
  4031a6:	74 05                	je     4031ad <_ZN9__gnu_cxx13new_allocatorIPxE8allocateEyPKv+0x2d>
  4031a8:	e8 f3 e6 ff ff       	callq  4018a0 <_ZSt17__throw_bad_allocv>
  4031ad:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4031b1:	48 c1 e0 03          	shl    $0x3,%rax
  4031b5:	48 89 c1             	mov    %rax,%rcx
  4031b8:	e8 b3 e6 ff ff       	callq  401870 <_Znwy>
  4031bd:	48 83 c4 20          	add    $0x20,%rsp
  4031c1:	5d                   	pop    %rbp
  4031c2:	c3                   	retq   
  4031c3:	90                   	nop
  4031c4:	90                   	nop
  4031c5:	90                   	nop
  4031c6:	90                   	nop
  4031c7:	90                   	nop
  4031c8:	90                   	nop
  4031c9:	90                   	nop
  4031ca:	90                   	nop
  4031cb:	90                   	nop
  4031cc:	90                   	nop
  4031cd:	90                   	nop
  4031ce:	90                   	nop
  4031cf:	90                   	nop

00000000004031d0 <_ZN9__gnu_cxx13new_allocatorIPxEC2Ev>:
  4031d0:	55                   	push   %rbp
  4031d1:	48 89 e5             	mov    %rsp,%rbp
  4031d4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4031d8:	90                   	nop
  4031d9:	5d                   	pop    %rbp
  4031da:	c3                   	retq   
  4031db:	90                   	nop
  4031dc:	90                   	nop
  4031dd:	90                   	nop
  4031de:	90                   	nop
  4031df:	90                   	nop

00000000004031e0 <_ZN9__gnu_cxx13new_allocatorIPxED2Ev>:
  4031e0:	55                   	push   %rbp
  4031e1:	48 89 e5             	mov    %rsp,%rbp
  4031e4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4031e8:	90                   	nop
  4031e9:	5d                   	pop    %rbp
  4031ea:	c3                   	retq   
  4031eb:	90                   	nop
  4031ec:	90                   	nop
  4031ed:	90                   	nop
  4031ee:	90                   	nop
  4031ef:	90                   	nop

00000000004031f0 <_ZN9__gnu_cxx13new_allocatorISt6threadE10deallocateEPS1_y>:
  4031f0:	55                   	push   %rbp
  4031f1:	48 89 e5             	mov    %rsp,%rbp
  4031f4:	48 83 ec 20          	sub    $0x20,%rsp
  4031f8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4031fc:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403200:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  403204:	48 8b 45 18          	mov    0x18(%rbp),%rax
  403208:	48 89 c1             	mov    %rax,%rcx
  40320b:	e8 70 e6 ff ff       	callq  401880 <_ZdlPv>
  403210:	90                   	nop
  403211:	48 83 c4 20          	add    $0x20,%rsp
  403215:	5d                   	pop    %rbp
  403216:	c3                   	retq   
  403217:	90                   	nop
  403218:	90                   	nop
  403219:	90                   	nop
  40321a:	90                   	nop
  40321b:	90                   	nop
  40321c:	90                   	nop
  40321d:	90                   	nop
  40321e:	90                   	nop
  40321f:	90                   	nop

0000000000403220 <_ZN9__gnu_cxx13new_allocatorISt6threadE7destroyIS1_EEvPT_>:
  403220:	55                   	push   %rbp
  403221:	48 89 e5             	mov    %rsp,%rbp
  403224:	48 83 ec 20          	sub    $0x20,%rsp
  403228:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40322c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403230:	48 8b 45 18          	mov    0x18(%rbp),%rax
  403234:	48 89 c1             	mov    %rax,%rcx
  403237:	e8 94 22 00 00       	callq  4054d0 <_ZNSt6threadD1Ev>
  40323c:	90                   	nop
  40323d:	48 83 c4 20          	add    $0x20,%rsp
  403241:	5d                   	pop    %rbp
  403242:	c3                   	retq   
  403243:	90                   	nop
  403244:	90                   	nop
  403245:	90                   	nop
  403246:	90                   	nop
  403247:	90                   	nop
  403248:	90                   	nop
  403249:	90                   	nop
  40324a:	90                   	nop
  40324b:	90                   	nop
  40324c:	90                   	nop
  40324d:	90                   	nop
  40324e:	90                   	nop
  40324f:	90                   	nop

0000000000403250 <_ZN9__gnu_cxx13new_allocatorISt6threadE8allocateEyPKv>:
  403250:	55                   	push   %rbp
  403251:	48 89 e5             	mov    %rsp,%rbp
  403254:	48 83 ec 20          	sub    $0x20,%rsp
  403258:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40325c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403260:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  403264:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403268:	e8 33 02 00 00       	callq  4034a0 <_ZNK9__gnu_cxx13new_allocatorISt6threadE8max_sizeEv>
  40326d:	48 39 45 18          	cmp    %rax,0x18(%rbp)
  403271:	0f 97 c0             	seta   %al
  403274:	84 c0                	test   %al,%al
  403276:	74 05                	je     40327d <_ZN9__gnu_cxx13new_allocatorISt6threadE8allocateEyPKv+0x2d>
  403278:	e8 23 e6 ff ff       	callq  4018a0 <_ZSt17__throw_bad_allocv>
  40327d:	48 8b 45 18          	mov    0x18(%rbp),%rax
  403281:	48 c1 e0 03          	shl    $0x3,%rax
  403285:	48 89 c1             	mov    %rax,%rcx
  403288:	e8 e3 e5 ff ff       	callq  401870 <_Znwy>
  40328d:	48 83 c4 20          	add    $0x20,%rsp
  403291:	5d                   	pop    %rbp
  403292:	c3                   	retq   
  403293:	90                   	nop
  403294:	90                   	nop
  403295:	90                   	nop
  403296:	90                   	nop
  403297:	90                   	nop
  403298:	90                   	nop
  403299:	90                   	nop
  40329a:	90                   	nop
  40329b:	90                   	nop
  40329c:	90                   	nop
  40329d:	90                   	nop
  40329e:	90                   	nop
  40329f:	90                   	nop

00000000004032a0 <_ZN9__gnu_cxx13new_allocatorISt6threadE9constructIS1_JS1_EEEvPT_DpOT0_>:
  4032a0:	55                   	push   %rbp
  4032a1:	53                   	push   %rbx
  4032a2:	48 83 ec 28          	sub    $0x28,%rsp
  4032a6:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  4032ad:	00 
  4032ae:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  4032b2:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  4032b6:	4c 89 45 d0          	mov    %r8,-0x30(%rbp)
  4032ba:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
  4032be:	48 89 c1             	mov    %rax,%rcx
  4032c1:	e8 1a 2c 00 00       	callq  405ee0 <_ZSt7forwardISt6threadEOT_RNSt16remove_referenceIS1_E4typeE>
  4032c6:	48 89 c3             	mov    %rax,%rbx
  4032c9:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  4032cd:	48 89 c2             	mov    %rax,%rdx
  4032d0:	b9 08 00 00 00       	mov    $0x8,%ecx
  4032d5:	e8 36 2e 00 00       	callq  406110 <_ZnwyPv>
  4032da:	48 89 da             	mov    %rbx,%rdx
  4032dd:	48 89 c1             	mov    %rax,%rcx
  4032e0:	e8 0b 21 00 00       	callq  4053f0 <_ZNSt6threadC1EOS_>
  4032e5:	90                   	nop
  4032e6:	48 83 c4 28          	add    $0x28,%rsp
  4032ea:	5b                   	pop    %rbx
  4032eb:	5d                   	pop    %rbp
  4032ec:	c3                   	retq   
  4032ed:	90                   	nop
  4032ee:	90                   	nop
  4032ef:	90                   	nop

00000000004032f0 <_ZN9__gnu_cxx13new_allocatorISt6threadEC2Ev>:
  4032f0:	55                   	push   %rbp
  4032f1:	48 89 e5             	mov    %rsp,%rbp
  4032f4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4032f8:	90                   	nop
  4032f9:	5d                   	pop    %rbp
  4032fa:	c3                   	retq   
  4032fb:	90                   	nop
  4032fc:	90                   	nop
  4032fd:	90                   	nop
  4032fe:	90                   	nop
  4032ff:	90                   	nop

0000000000403300 <_ZN9__gnu_cxx13new_allocatorISt6threadED2Ev>:
  403300:	55                   	push   %rbp
  403301:	48 89 e5             	mov    %rsp,%rbp
  403304:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403308:	90                   	nop
  403309:	5d                   	pop    %rbp
  40330a:	c3                   	retq   
  40330b:	90                   	nop
  40330c:	90                   	nop
  40330d:	90                   	nop
  40330e:	90                   	nop
  40330f:	90                   	nop

0000000000403310 <_ZN9__gnu_cxx13new_allocatorIxE10deallocateEPxy>:
  403310:	55                   	push   %rbp
  403311:	48 89 e5             	mov    %rsp,%rbp
  403314:	48 83 ec 20          	sub    $0x20,%rsp
  403318:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40331c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403320:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  403324:	48 8b 45 18          	mov    0x18(%rbp),%rax
  403328:	48 89 c1             	mov    %rax,%rcx
  40332b:	e8 50 e5 ff ff       	callq  401880 <_ZdlPv>
  403330:	90                   	nop
  403331:	48 83 c4 20          	add    $0x20,%rsp
  403335:	5d                   	pop    %rbp
  403336:	c3                   	retq   
  403337:	90                   	nop
  403338:	90                   	nop
  403339:	90                   	nop
  40333a:	90                   	nop
  40333b:	90                   	nop
  40333c:	90                   	nop
  40333d:	90                   	nop
  40333e:	90                   	nop
  40333f:	90                   	nop

0000000000403340 <_ZN9__gnu_cxx13new_allocatorIxE7destroyIxEEvPT_>:
  403340:	55                   	push   %rbp
  403341:	48 89 e5             	mov    %rsp,%rbp
  403344:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403348:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  40334c:	90                   	nop
  40334d:	5d                   	pop    %rbp
  40334e:	c3                   	retq   
  40334f:	90                   	nop

0000000000403350 <_ZN9__gnu_cxx13new_allocatorIxE8allocateEyPKv>:
  403350:	55                   	push   %rbp
  403351:	48 89 e5             	mov    %rsp,%rbp
  403354:	48 83 ec 20          	sub    $0x20,%rsp
  403358:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40335c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403360:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  403364:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403368:	e8 53 01 00 00       	callq  4034c0 <_ZNK9__gnu_cxx13new_allocatorIxE8max_sizeEv>
  40336d:	48 39 45 18          	cmp    %rax,0x18(%rbp)
  403371:	0f 97 c0             	seta   %al
  403374:	84 c0                	test   %al,%al
  403376:	74 05                	je     40337d <_ZN9__gnu_cxx13new_allocatorIxE8allocateEyPKv+0x2d>
  403378:	e8 23 e5 ff ff       	callq  4018a0 <_ZSt17__throw_bad_allocv>
  40337d:	48 8b 45 18          	mov    0x18(%rbp),%rax
  403381:	48 c1 e0 03          	shl    $0x3,%rax
  403385:	48 89 c1             	mov    %rax,%rcx
  403388:	e8 e3 e4 ff ff       	callq  401870 <_Znwy>
  40338d:	48 83 c4 20          	add    $0x20,%rsp
  403391:	5d                   	pop    %rbp
  403392:	c3                   	retq   
  403393:	90                   	nop
  403394:	90                   	nop
  403395:	90                   	nop
  403396:	90                   	nop
  403397:	90                   	nop
  403398:	90                   	nop
  403399:	90                   	nop
  40339a:	90                   	nop
  40339b:	90                   	nop
  40339c:	90                   	nop
  40339d:	90                   	nop
  40339e:	90                   	nop
  40339f:	90                   	nop

00000000004033a0 <_ZN9__gnu_cxx13new_allocatorIxE9constructIxJRKxEEEvPT_DpOT0_>:
  4033a0:	55                   	push   %rbp
  4033a1:	53                   	push   %rbx
  4033a2:	48 83 ec 28          	sub    $0x28,%rsp
  4033a6:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  4033ad:	00 
  4033ae:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  4033b2:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  4033b6:	4c 89 45 d0          	mov    %r8,-0x30(%rbp)
  4033ba:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
  4033be:	48 89 c1             	mov    %rax,%rcx
  4033c1:	e8 fa 2a 00 00       	callq  405ec0 <_ZSt7forwardIRKxEOT_RNSt16remove_referenceIS2_E4typeE>
  4033c6:	48 8b 18             	mov    (%rax),%rbx
  4033c9:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  4033cd:	48 89 c2             	mov    %rax,%rdx
  4033d0:	b9 08 00 00 00       	mov    $0x8,%ecx
  4033d5:	e8 36 2d 00 00       	callq  406110 <_ZnwyPv>
  4033da:	48 89 18             	mov    %rbx,(%rax)
  4033dd:	90                   	nop
  4033de:	48 83 c4 28          	add    $0x28,%rsp
  4033e2:	5b                   	pop    %rbx
  4033e3:	5d                   	pop    %rbp
  4033e4:	c3                   	retq   
  4033e5:	90                   	nop
  4033e6:	90                   	nop
  4033e7:	90                   	nop
  4033e8:	90                   	nop
  4033e9:	90                   	nop
  4033ea:	90                   	nop
  4033eb:	90                   	nop
  4033ec:	90                   	nop
  4033ed:	90                   	nop
  4033ee:	90                   	nop
  4033ef:	90                   	nop

00000000004033f0 <_ZN9__gnu_cxx13new_allocatorIxEC2Ev>:
  4033f0:	55                   	push   %rbp
  4033f1:	48 89 e5             	mov    %rsp,%rbp
  4033f4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4033f8:	90                   	nop
  4033f9:	5d                   	pop    %rbp
  4033fa:	c3                   	retq   
  4033fb:	90                   	nop
  4033fc:	90                   	nop
  4033fd:	90                   	nop
  4033fe:	90                   	nop
  4033ff:	90                   	nop

0000000000403400 <_ZN9__gnu_cxx13new_allocatorIxED2Ev>:
  403400:	55                   	push   %rbp
  403401:	48 89 e5             	mov    %rsp,%rbp
  403404:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403408:	90                   	nop
  403409:	5d                   	pop    %rbp
  40340a:	c3                   	retq   
  40340b:	90                   	nop
  40340c:	90                   	nop
  40340d:	90                   	nop
  40340e:	90                   	nop
  40340f:	90                   	nop

0000000000403410 <_ZN9__gnu_cxx17__normal_iteratorIPSt6threadSt6vectorIS1_SaIS1_EEEC1ERKS2_>:
  403410:	55                   	push   %rbp
  403411:	48 89 e5             	mov    %rsp,%rbp
  403414:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403418:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  40341c:	48 8b 45 18          	mov    0x18(%rbp),%rax
  403420:	48 8b 10             	mov    (%rax),%rdx
  403423:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403427:	48 89 10             	mov    %rdx,(%rax)
  40342a:	90                   	nop
  40342b:	5d                   	pop    %rbp
  40342c:	c3                   	retq   
  40342d:	90                   	nop
  40342e:	90                   	nop
  40342f:	90                   	nop

0000000000403430 <_ZN9__gnu_cxxmiIPSt6threadSt6vectorIS1_SaIS1_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKS9_SC_>:
  403430:	55                   	push   %rbp
  403431:	53                   	push   %rbx
  403432:	48 83 ec 28          	sub    $0x28,%rsp
  403436:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  40343d:	00 
  40343e:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  403442:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  403446:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  40344a:	e8 91 00 00 00       	callq  4034e0 <_ZNK9__gnu_cxx17__normal_iteratorIPSt6threadSt6vectorIS1_SaIS1_EEE4baseEv>
  40344f:	48 8b 18             	mov    (%rax),%rbx
  403452:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  403456:	48 89 c1             	mov    %rax,%rcx
  403459:	e8 82 00 00 00       	callq  4034e0 <_ZNK9__gnu_cxx17__normal_iteratorIPSt6threadSt6vectorIS1_SaIS1_EEE4baseEv>
  40345e:	48 8b 00             	mov    (%rax),%rax
  403461:	48 29 c3             	sub    %rax,%rbx
  403464:	48 89 d8             	mov    %rbx,%rax
  403467:	48 c1 f8 03          	sar    $0x3,%rax
  40346b:	48 83 c4 28          	add    $0x28,%rsp
  40346f:	5b                   	pop    %rbx
  403470:	5d                   	pop    %rbp
  403471:	c3                   	retq   
  403472:	90                   	nop
  403473:	90                   	nop
  403474:	90                   	nop
  403475:	90                   	nop
  403476:	90                   	nop
  403477:	90                   	nop
  403478:	90                   	nop
  403479:	90                   	nop
  40347a:	90                   	nop
  40347b:	90                   	nop
  40347c:	90                   	nop
  40347d:	90                   	nop
  40347e:	90                   	nop
  40347f:	90                   	nop

0000000000403480 <_ZNK9__gnu_cxx13new_allocatorIPxE8max_sizeEv>:
  403480:	55                   	push   %rbp
  403481:	48 89 e5             	mov    %rsp,%rbp
  403484:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403488:	48 b8 ff ff ff ff ff 	movabs $0x1fffffffffffffff,%rax
  40348f:	ff ff 1f 
  403492:	5d                   	pop    %rbp
  403493:	c3                   	retq   
  403494:	90                   	nop
  403495:	90                   	nop
  403496:	90                   	nop
  403497:	90                   	nop
  403498:	90                   	nop
  403499:	90                   	nop
  40349a:	90                   	nop
  40349b:	90                   	nop
  40349c:	90                   	nop
  40349d:	90                   	nop
  40349e:	90                   	nop
  40349f:	90                   	nop

00000000004034a0 <_ZNK9__gnu_cxx13new_allocatorISt6threadE8max_sizeEv>:
  4034a0:	55                   	push   %rbp
  4034a1:	48 89 e5             	mov    %rsp,%rbp
  4034a4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4034a8:	48 b8 ff ff ff ff ff 	movabs $0x1fffffffffffffff,%rax
  4034af:	ff ff 1f 
  4034b2:	5d                   	pop    %rbp
  4034b3:	c3                   	retq   
  4034b4:	90                   	nop
  4034b5:	90                   	nop
  4034b6:	90                   	nop
  4034b7:	90                   	nop
  4034b8:	90                   	nop
  4034b9:	90                   	nop
  4034ba:	90                   	nop
  4034bb:	90                   	nop
  4034bc:	90                   	nop
  4034bd:	90                   	nop
  4034be:	90                   	nop
  4034bf:	90                   	nop

00000000004034c0 <_ZNK9__gnu_cxx13new_allocatorIxE8max_sizeEv>:
  4034c0:	55                   	push   %rbp
  4034c1:	48 89 e5             	mov    %rsp,%rbp
  4034c4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4034c8:	48 b8 ff ff ff ff ff 	movabs $0x1fffffffffffffff,%rax
  4034cf:	ff ff 1f 
  4034d2:	5d                   	pop    %rbp
  4034d3:	c3                   	retq   
  4034d4:	90                   	nop
  4034d5:	90                   	nop
  4034d6:	90                   	nop
  4034d7:	90                   	nop
  4034d8:	90                   	nop
  4034d9:	90                   	nop
  4034da:	90                   	nop
  4034db:	90                   	nop
  4034dc:	90                   	nop
  4034dd:	90                   	nop
  4034de:	90                   	nop
  4034df:	90                   	nop

00000000004034e0 <_ZNK9__gnu_cxx17__normal_iteratorIPSt6threadSt6vectorIS1_SaIS1_EEE4baseEv>:
  4034e0:	55                   	push   %rbp
  4034e1:	48 89 e5             	mov    %rsp,%rbp
  4034e4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4034e8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4034ec:	5d                   	pop    %rbp
  4034ed:	c3                   	retq   
  4034ee:	90                   	nop
  4034ef:	90                   	nop

00000000004034f0 <_ZNKSt11_Deque_baseIxSaIxEE19_M_get_Tp_allocatorEv>:
  4034f0:	55                   	push   %rbp
  4034f1:	48 89 e5             	mov    %rsp,%rbp
  4034f4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4034f8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4034fc:	5d                   	pop    %rbp
  4034fd:	c3                   	retq   
  4034fe:	90                   	nop
  4034ff:	90                   	nop

0000000000403500 <_ZNKSt11_Deque_baseIxSaIxEE20_M_get_map_allocatorEv>:
  403500:	55                   	push   %rbp
  403501:	48 89 e5             	mov    %rsp,%rbp
  403504:	48 83 ec 20          	sub    $0x20,%rsp
  403508:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40350c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403510:	48 8b 45 18          	mov    0x18(%rbp),%rax
  403514:	48 89 c1             	mov    %rax,%rcx
  403517:	e8 d4 ff ff ff       	callq  4034f0 <_ZNKSt11_Deque_baseIxSaIxEE19_M_get_Tp_allocatorEv>
  40351c:	48 89 c2             	mov    %rax,%rdx
  40351f:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403523:	e8 a8 02 00 00       	callq  4037d0 <_ZNSaIPxEC1IxEERKSaIT_E>
  403528:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40352c:	48 83 c4 20          	add    $0x20,%rsp
  403530:	5d                   	pop    %rbp
  403531:	c3                   	retq   
  403532:	90                   	nop
  403533:	90                   	nop
  403534:	90                   	nop
  403535:	90                   	nop
  403536:	90                   	nop
  403537:	90                   	nop
  403538:	90                   	nop
  403539:	90                   	nop
  40353a:	90                   	nop
  40353b:	90                   	nop
  40353c:	90                   	nop
  40353d:	90                   	nop
  40353e:	90                   	nop
  40353f:	90                   	nop

0000000000403540 <_ZNKSt12_Vector_baseISt6threadSaIS0_EE19_M_get_Tp_allocatorEv>:
  403540:	55                   	push   %rbp
  403541:	48 89 e5             	mov    %rsp,%rbp
  403544:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403548:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40354c:	5d                   	pop    %rbp
  40354d:	c3                   	retq   
  40354e:	90                   	nop
  40354f:	90                   	nop

0000000000403550 <_ZNKSt13__atomic_baseIiEcviEv>:
  403550:	55                   	push   %rbp
  403551:	48 89 e5             	mov    %rsp,%rbp
  403554:	48 83 ec 30          	sub    $0x30,%rsp
  403558:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40355c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403560:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  403564:	c7 45 f4 05 00 00 00 	movl   $0x5,-0xc(%rbp)
  40356b:	8b 45 f4             	mov    -0xc(%rbp),%eax
  40356e:	ba ff ff 00 00       	mov    $0xffff,%edx
  403573:	89 c1                	mov    %eax,%ecx
  403575:	e8 e6 2a 00 00       	callq  406060 <_ZStanSt12memory_orderSt23__memory_order_modifier>
  40357a:	89 45 f0             	mov    %eax,-0x10(%rbp)
  40357d:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  403581:	8b 00                	mov    (%rax),%eax
  403583:	90                   	nop
  403584:	48 83 c4 30          	add    $0x30,%rsp
  403588:	5d                   	pop    %rbp
  403589:	c3                   	retq   
  40358a:	90                   	nop
  40358b:	90                   	nop
  40358c:	90                   	nop
  40358d:	90                   	nop
  40358e:	90                   	nop
  40358f:	90                   	nop

0000000000403590 <_ZNKSt13__atomic_baseIxEcvxEv>:
  403590:	55                   	push   %rbp
  403591:	48 89 e5             	mov    %rsp,%rbp
  403594:	48 83 ec 30          	sub    $0x30,%rsp
  403598:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40359c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4035a0:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  4035a4:	c7 45 f4 05 00 00 00 	movl   $0x5,-0xc(%rbp)
  4035ab:	8b 45 f4             	mov    -0xc(%rbp),%eax
  4035ae:	ba ff ff 00 00       	mov    $0xffff,%edx
  4035b3:	89 c1                	mov    %eax,%ecx
  4035b5:	e8 a6 2a 00 00       	callq  406060 <_ZStanSt12memory_orderSt23__memory_order_modifier>
  4035ba:	89 45 f0             	mov    %eax,-0x10(%rbp)
  4035bd:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4035c1:	48 8b 00             	mov    (%rax),%rax
  4035c4:	90                   	nop
  4035c5:	48 83 c4 30          	add    $0x30,%rsp
  4035c9:	5d                   	pop    %rbp
  4035ca:	c3                   	retq   
  4035cb:	90                   	nop
  4035cc:	90                   	nop
  4035cd:	90                   	nop
  4035ce:	90                   	nop
  4035cf:	90                   	nop

00000000004035d0 <_ZNKSt13move_iteratorIPSt6threadE4baseEv>:
  4035d0:	55                   	push   %rbp
  4035d1:	48 89 e5             	mov    %rsp,%rbp
  4035d4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4035d8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4035dc:	48 8b 00             	mov    (%rax),%rax
  4035df:	5d                   	pop    %rbp
  4035e0:	c3                   	retq   
  4035e1:	90                   	nop
  4035e2:	90                   	nop
  4035e3:	90                   	nop
  4035e4:	90                   	nop
  4035e5:	90                   	nop
  4035e6:	90                   	nop
  4035e7:	90                   	nop
  4035e8:	90                   	nop
  4035e9:	90                   	nop
  4035ea:	90                   	nop
  4035eb:	90                   	nop
  4035ec:	90                   	nop
  4035ed:	90                   	nop
  4035ee:	90                   	nop
  4035ef:	90                   	nop

00000000004035f0 <_ZNKSt13move_iteratorIPSt6threadEdeEv>:
  4035f0:	55                   	push   %rbp
  4035f1:	48 89 e5             	mov    %rsp,%rbp
  4035f4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4035f8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4035fc:	48 8b 00             	mov    (%rax),%rax
  4035ff:	5d                   	pop    %rbp
  403600:	c3                   	retq   
  403601:	90                   	nop
  403602:	90                   	nop
  403603:	90                   	nop
  403604:	90                   	nop
  403605:	90                   	nop
  403606:	90                   	nop
  403607:	90                   	nop
  403608:	90                   	nop
  403609:	90                   	nop
  40360a:	90                   	nop
  40360b:	90                   	nop
  40360c:	90                   	nop
  40360d:	90                   	nop
  40360e:	90                   	nop
  40360f:	90                   	nop

0000000000403610 <_ZNKSt14default_deleteINSt6thread6_StateEEclEPS1_>:
  403610:	55                   	push   %rbp
  403611:	48 89 e5             	mov    %rsp,%rbp
  403614:	48 83 ec 20          	sub    $0x20,%rsp
  403618:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40361c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403620:	48 83 7d 18 00       	cmpq   $0x0,0x18(%rbp)
  403625:	74 17                	je     40363e <_ZNKSt14default_deleteINSt6thread6_StateEEclEPS1_+0x2e>
  403627:	48 8b 45 18          	mov    0x18(%rbp),%rax
  40362b:	48 8b 00             	mov    (%rax),%rax
  40362e:	48 83 c0 08          	add    $0x8,%rax
  403632:	48 8b 00             	mov    (%rax),%rax
  403635:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  403639:	48 89 d1             	mov    %rdx,%rcx
  40363c:	ff d0                	callq  *%rax
  40363e:	90                   	nop
  40363f:	48 83 c4 20          	add    $0x20,%rsp
  403643:	5d                   	pop    %rbp
  403644:	c3                   	retq   
  403645:	90                   	nop
  403646:	90                   	nop
  403647:	90                   	nop
  403648:	90                   	nop
  403649:	90                   	nop
  40364a:	90                   	nop
  40364b:	90                   	nop
  40364c:	90                   	nop
  40364d:	90                   	nop
  40364e:	90                   	nop
  40364f:	90                   	nop

0000000000403650 <_ZNKSt15_Deque_iteratorIxRxPxEdeEv>:
  403650:	55                   	push   %rbp
  403651:	48 89 e5             	mov    %rsp,%rbp
  403654:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403658:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40365c:	48 8b 00             	mov    (%rax),%rax
  40365f:	5d                   	pop    %rbp
  403660:	c3                   	retq   
  403661:	90                   	nop
  403662:	90                   	nop
  403663:	90                   	nop
  403664:	90                   	nop
  403665:	90                   	nop
  403666:	90                   	nop
  403667:	90                   	nop
  403668:	90                   	nop
  403669:	90                   	nop
  40366a:	90                   	nop
  40366b:	90                   	nop
  40366c:	90                   	nop
  40366d:	90                   	nop
  40366e:	90                   	nop
  40366f:	90                   	nop

0000000000403670 <_ZNKSt6thread8joinableEv>:
  403670:	55                   	push   %rbp
  403671:	48 89 e5             	mov    %rsp,%rbp
  403674:	48 83 ec 30          	sub    $0x30,%rsp
  403678:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40367c:	48 8d 45 f8          	lea    -0x8(%rbp),%rax
  403680:	48 89 c1             	mov    %rax,%rcx
  403683:	e8 68 1c 00 00       	callq  4052f0 <_ZNSt6thread2idC1Ev>
  403688:	48 8b 55 f8          	mov    -0x8(%rbp),%rdx
  40368c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403690:	48 8b 08             	mov    (%rax),%rcx
  403693:	e8 28 2a 00 00       	callq  4060c0 <_ZSteqNSt6thread2idES0_>
  403698:	83 f0 01             	xor    $0x1,%eax
  40369b:	48 83 c4 30          	add    $0x30,%rsp
  40369f:	5d                   	pop    %rbp
  4036a0:	c3                   	retq   
  4036a1:	90                   	nop
  4036a2:	90                   	nop
  4036a3:	90                   	nop
  4036a4:	90                   	nop
  4036a5:	90                   	nop
  4036a6:	90                   	nop
  4036a7:	90                   	nop
  4036a8:	90                   	nop
  4036a9:	90                   	nop
  4036aa:	90                   	nop
  4036ab:	90                   	nop
  4036ac:	90                   	nop
  4036ad:	90                   	nop
  4036ae:	90                   	nop
  4036af:	90                   	nop

00000000004036b0 <_ZNKSt6vectorISt6threadSaIS0_EE12_M_check_lenEyPKc>:
  4036b0:	55                   	push   %rbp
  4036b1:	53                   	push   %rbx
  4036b2:	48 83 ec 38          	sub    $0x38,%rsp
  4036b6:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  4036bd:	00 
  4036be:	48 89 4d d0          	mov    %rcx,-0x30(%rbp)
  4036c2:	48 89 55 d8          	mov    %rdx,-0x28(%rbp)
  4036c6:	4c 89 45 e0          	mov    %r8,-0x20(%rbp)
  4036ca:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  4036ce:	e8 cd 00 00 00       	callq  4037a0 <_ZNKSt6vectorISt6threadSaIS0_EE8max_sizeEv>
  4036d3:	48 89 c3             	mov    %rax,%rbx
  4036d6:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  4036da:	e8 91 00 00 00       	callq  403770 <_ZNKSt6vectorISt6threadSaIS0_EE4sizeEv>
  4036df:	48 29 c3             	sub    %rax,%rbx
  4036e2:	48 89 da             	mov    %rbx,%rdx
  4036e5:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
  4036e9:	48 39 c2             	cmp    %rax,%rdx
  4036ec:	0f 92 c0             	setb   %al
  4036ef:	84 c0                	test   %al,%al
  4036f1:	74 0c                	je     4036ff <_ZNKSt6vectorISt6threadSaIS0_EE12_M_check_lenEyPKc+0x4f>
  4036f3:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
  4036f7:	48 89 c1             	mov    %rax,%rcx
  4036fa:	e8 99 e1 ff ff       	callq  401898 <_ZSt20__throw_length_errorPKc>
  4036ff:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  403703:	e8 68 00 00 00       	callq  403770 <_ZNKSt6vectorISt6threadSaIS0_EE4sizeEv>
  403708:	48 89 c3             	mov    %rax,%rbx
  40370b:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  40370f:	e8 5c 00 00 00       	callq  403770 <_ZNKSt6vectorISt6threadSaIS0_EE4sizeEv>
  403714:	48 89 45 a0          	mov    %rax,-0x60(%rbp)
  403718:	48 8d 55 d8          	lea    -0x28(%rbp),%rdx
  40371c:	48 8d 45 a0          	lea    -0x60(%rbp),%rax
  403720:	48 89 c1             	mov    %rax,%rcx
  403723:	e8 48 26 00 00       	callq  405d70 <_ZSt3maxIyERKT_S2_S2_>
  403728:	48 8b 00             	mov    (%rax),%rax
  40372b:	48 01 d8             	add    %rbx,%rax
  40372e:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
  403732:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  403736:	e8 35 00 00 00       	callq  403770 <_ZNKSt6vectorISt6threadSaIS0_EE4sizeEv>
  40373b:	48 39 45 a8          	cmp    %rax,-0x58(%rbp)
  40373f:	72 0f                	jb     403750 <_ZNKSt6vectorISt6threadSaIS0_EE12_M_check_lenEyPKc+0xa0>
  403741:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  403745:	e8 56 00 00 00       	callq  4037a0 <_ZNKSt6vectorISt6threadSaIS0_EE8max_sizeEv>
  40374a:	48 39 45 a8          	cmp    %rax,-0x58(%rbp)
  40374e:	76 0b                	jbe    40375b <_ZNKSt6vectorISt6threadSaIS0_EE12_M_check_lenEyPKc+0xab>
  403750:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  403754:	e8 47 00 00 00       	callq  4037a0 <_ZNKSt6vectorISt6threadSaIS0_EE8max_sizeEv>
  403759:	eb 04                	jmp    40375f <_ZNKSt6vectorISt6threadSaIS0_EE12_M_check_lenEyPKc+0xaf>
  40375b:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  40375f:	48 83 c4 38          	add    $0x38,%rsp
  403763:	5b                   	pop    %rbx
  403764:	5d                   	pop    %rbp
  403765:	c3                   	retq   
  403766:	90                   	nop
  403767:	90                   	nop
  403768:	90                   	nop
  403769:	90                   	nop
  40376a:	90                   	nop
  40376b:	90                   	nop
  40376c:	90                   	nop
  40376d:	90                   	nop
  40376e:	90                   	nop
  40376f:	90                   	nop

0000000000403770 <_ZNKSt6vectorISt6threadSaIS0_EE4sizeEv>:
  403770:	55                   	push   %rbp
  403771:	48 89 e5             	mov    %rsp,%rbp
  403774:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403778:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40377c:	48 8b 50 08          	mov    0x8(%rax),%rdx
  403780:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403784:	48 8b 00             	mov    (%rax),%rax
  403787:	48 29 c2             	sub    %rax,%rdx
  40378a:	48 89 d0             	mov    %rdx,%rax
  40378d:	48 c1 f8 03          	sar    $0x3,%rax
  403791:	5d                   	pop    %rbp
  403792:	c3                   	retq   
  403793:	90                   	nop
  403794:	90                   	nop
  403795:	90                   	nop
  403796:	90                   	nop
  403797:	90                   	nop
  403798:	90                   	nop
  403799:	90                   	nop
  40379a:	90                   	nop
  40379b:	90                   	nop
  40379c:	90                   	nop
  40379d:	90                   	nop
  40379e:	90                   	nop
  40379f:	90                   	nop

00000000004037a0 <_ZNKSt6vectorISt6threadSaIS0_EE8max_sizeEv>:
  4037a0:	55                   	push   %rbp
  4037a1:	48 89 e5             	mov    %rsp,%rbp
  4037a4:	48 83 ec 20          	sub    $0x20,%rsp
  4037a8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4037ac:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4037b0:	48 89 c1             	mov    %rax,%rcx
  4037b3:	e8 88 fd ff ff       	callq  403540 <_ZNKSt12_Vector_baseISt6threadSaIS0_EE19_M_get_Tp_allocatorEv>
  4037b8:	48 89 c1             	mov    %rax,%rcx
  4037bb:	e8 70 0e 00 00       	callq  404630 <_ZNSt16allocator_traitsISaISt6threadEE8max_sizeERKS1_>
  4037c0:	48 83 c4 20          	add    $0x20,%rsp
  4037c4:	5d                   	pop    %rbp
  4037c5:	c3                   	retq   
  4037c6:	90                   	nop
  4037c7:	90                   	nop
  4037c8:	90                   	nop
  4037c9:	90                   	nop
  4037ca:	90                   	nop
  4037cb:	90                   	nop
  4037cc:	90                   	nop
  4037cd:	90                   	nop
  4037ce:	90                   	nop
  4037cf:	90                   	nop

00000000004037d0 <_ZNSaIPxEC1IxEERKSaIT_E>:
  4037d0:	55                   	push   %rbp
  4037d1:	48 89 e5             	mov    %rsp,%rbp
  4037d4:	48 83 ec 20          	sub    $0x20,%rsp
  4037d8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4037dc:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4037e0:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4037e4:	e8 e7 f9 ff ff       	callq  4031d0 <_ZN9__gnu_cxx13new_allocatorIPxEC2Ev>
  4037e9:	90                   	nop
  4037ea:	48 83 c4 20          	add    $0x20,%rsp
  4037ee:	5d                   	pop    %rbp
  4037ef:	c3                   	retq   

00000000004037f0 <_ZNSaIPxED1Ev>:
  4037f0:	55                   	push   %rbp
  4037f1:	48 89 e5             	mov    %rsp,%rbp
  4037f4:	48 83 ec 20          	sub    $0x20,%rsp
  4037f8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4037fc:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403800:	e8 db f9 ff ff       	callq  4031e0 <_ZN9__gnu_cxx13new_allocatorIPxED2Ev>
  403805:	90                   	nop
  403806:	48 83 c4 20          	add    $0x20,%rsp
  40380a:	5d                   	pop    %rbp
  40380b:	c3                   	retq   
  40380c:	90                   	nop
  40380d:	90                   	nop
  40380e:	90                   	nop
  40380f:	90                   	nop

0000000000403810 <_ZNSaISt6threadEC2Ev>:
  403810:	55                   	push   %rbp
  403811:	48 89 e5             	mov    %rsp,%rbp
  403814:	48 83 ec 20          	sub    $0x20,%rsp
  403818:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40381c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403820:	e8 cb fa ff ff       	callq  4032f0 <_ZN9__gnu_cxx13new_allocatorISt6threadEC2Ev>
  403825:	90                   	nop
  403826:	48 83 c4 20          	add    $0x20,%rsp
  40382a:	5d                   	pop    %rbp
  40382b:	c3                   	retq   
  40382c:	90                   	nop
  40382d:	90                   	nop
  40382e:	90                   	nop
  40382f:	90                   	nop

0000000000403830 <_ZNSaISt6threadED2Ev>:
  403830:	55                   	push   %rbp
  403831:	48 89 e5             	mov    %rsp,%rbp
  403834:	48 83 ec 20          	sub    $0x20,%rsp
  403838:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40383c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403840:	e8 bb fa ff ff       	callq  403300 <_ZN9__gnu_cxx13new_allocatorISt6threadED2Ev>
  403845:	90                   	nop
  403846:	48 83 c4 20          	add    $0x20,%rsp
  40384a:	5d                   	pop    %rbp
  40384b:	c3                   	retq   
  40384c:	90                   	nop
  40384d:	90                   	nop
  40384e:	90                   	nop
  40384f:	90                   	nop

0000000000403850 <_ZNSaIxEC2Ev>:
  403850:	55                   	push   %rbp
  403851:	48 89 e5             	mov    %rsp,%rbp
  403854:	48 83 ec 20          	sub    $0x20,%rsp
  403858:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40385c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403860:	e8 8b fb ff ff       	callq  4033f0 <_ZN9__gnu_cxx13new_allocatorIxEC2Ev>
  403865:	90                   	nop
  403866:	48 83 c4 20          	add    $0x20,%rsp
  40386a:	5d                   	pop    %rbp
  40386b:	c3                   	retq   
  40386c:	90                   	nop
  40386d:	90                   	nop
  40386e:	90                   	nop
  40386f:	90                   	nop

0000000000403870 <_ZNSaIxED2Ev>:
  403870:	55                   	push   %rbp
  403871:	48 89 e5             	mov    %rsp,%rbp
  403874:	48 83 ec 20          	sub    $0x20,%rsp
  403878:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40387c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403880:	e8 7b fb ff ff       	callq  403400 <_ZN9__gnu_cxx13new_allocatorIxED2Ev>
  403885:	90                   	nop
  403886:	48 83 c4 20          	add    $0x20,%rsp
  40388a:	5d                   	pop    %rbp
  40388b:	c3                   	retq   
  40388c:	90                   	nop
  40388d:	90                   	nop
  40388e:	90                   	nop
  40388f:	90                   	nop

0000000000403890 <_ZNSt10_Head_baseILy0EPFvvELb0EE7_M_headERS2_>:
  403890:	55                   	push   %rbp
  403891:	48 89 e5             	mov    %rsp,%rbp
  403894:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403898:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40389c:	5d                   	pop    %rbp
  40389d:	c3                   	retq   
  40389e:	90                   	nop
  40389f:	90                   	nop

00000000004038a0 <_ZNSt10_Head_baseILy0EPFvvELb0EEC2ERKS1_>:
  4038a0:	55                   	push   %rbp
  4038a1:	48 89 e5             	mov    %rsp,%rbp
  4038a4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4038a8:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4038ac:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4038b0:	48 8b 10             	mov    (%rax),%rdx
  4038b3:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4038b7:	48 89 10             	mov    %rdx,(%rax)
  4038ba:	90                   	nop
  4038bb:	5d                   	pop    %rbp
  4038bc:	c3                   	retq   
  4038bd:	90                   	nop
  4038be:	90                   	nop
  4038bf:	90                   	nop

00000000004038c0 <_ZNSt10_Head_baseILy0EPFvvELb0EEC2IS1_EEOT_>:
  4038c0:	55                   	push   %rbp
  4038c1:	48 89 e5             	mov    %rsp,%rbp
  4038c4:	48 83 ec 20          	sub    $0x20,%rsp
  4038c8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4038cc:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4038d0:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4038d4:	48 89 c1             	mov    %rax,%rcx
  4038d7:	e8 c4 25 00 00       	callq  405ea0 <_ZSt7forwardIPFvvEEOT_RNSt16remove_referenceIS2_E4typeE>
  4038dc:	48 8b 10             	mov    (%rax),%rdx
  4038df:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4038e3:	48 89 10             	mov    %rdx,(%rax)
  4038e6:	90                   	nop
  4038e7:	48 83 c4 20          	add    $0x20,%rsp
  4038eb:	5d                   	pop    %rbp
  4038ec:	c3                   	retq   
  4038ed:	90                   	nop
  4038ee:	90                   	nop
  4038ef:	90                   	nop

00000000004038f0 <_ZNSt10_Head_baseILy0EPNSt6thread6_StateELb0EE7_M_headERS3_>:
  4038f0:	55                   	push   %rbp
  4038f1:	48 89 e5             	mov    %rsp,%rbp
  4038f4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4038f8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4038fc:	5d                   	pop    %rbp
  4038fd:	c3                   	retq   
  4038fe:	90                   	nop
  4038ff:	90                   	nop

0000000000403900 <_ZNSt10_Head_baseILy0EPNSt6thread6_StateELb0EEC2Ev>:
  403900:	55                   	push   %rbp
  403901:	48 89 e5             	mov    %rsp,%rbp
  403904:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403908:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40390c:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
  403913:	90                   	nop
  403914:	5d                   	pop    %rbp
  403915:	c3                   	retq   
  403916:	90                   	nop
  403917:	90                   	nop
  403918:	90                   	nop
  403919:	90                   	nop
  40391a:	90                   	nop
  40391b:	90                   	nop
  40391c:	90                   	nop
  40391d:	90                   	nop
  40391e:	90                   	nop
  40391f:	90                   	nop

0000000000403920 <_ZNSt10_Head_baseILy1ESt14default_deleteINSt6thread6_StateEELb1EE7_M_headERS4_>:
  403920:	55                   	push   %rbp
  403921:	48 89 e5             	mov    %rsp,%rbp
  403924:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403928:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40392c:	5d                   	pop    %rbp
  40392d:	c3                   	retq   
  40392e:	90                   	nop
  40392f:	90                   	nop

0000000000403930 <_ZNSt10_Head_baseILy1ESt14default_deleteINSt6thread6_StateEELb1EEC2Ev>:
  403930:	55                   	push   %rbp
  403931:	48 89 e5             	mov    %rsp,%rbp
  403934:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403938:	90                   	nop
  403939:	5d                   	pop    %rbp
  40393a:	c3                   	retq   
  40393b:	90                   	nop
  40393c:	90                   	nop
  40393d:	90                   	nop
  40393e:	90                   	nop
  40393f:	90                   	nop

0000000000403940 <_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EE11get_deleterEv>:
  403940:	55                   	push   %rbp
  403941:	48 89 e5             	mov    %rsp,%rbp
  403944:	48 83 ec 20          	sub    $0x20,%rsp
  403948:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40394c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403950:	48 89 c1             	mov    %rax,%rcx
  403953:	e8 48 0b 00 00       	callq  4044a0 <_ZNSt15__uniq_ptr_implINSt6thread6_StateESt14default_deleteIS1_EE10_M_deleterEv>
  403958:	48 83 c4 20          	add    $0x20,%rsp
  40395c:	5d                   	pop    %rbp
  40395d:	c3                   	retq   
  40395e:	90                   	nop
  40395f:	90                   	nop

0000000000403960 <_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EEC1IS3_vEEPS1_>:
  403960:	55                   	push   %rbp
  403961:	48 89 e5             	mov    %rsp,%rbp
  403964:	48 83 ec 20          	sub    $0x20,%rsp
  403968:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40396c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403970:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403974:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  403978:	48 89 c1             	mov    %rax,%rcx
  40397b:	e8 60 0b 00 00       	callq  4044e0 <_ZNSt15__uniq_ptr_implINSt6thread6_StateESt14default_deleteIS1_EEC1EPS1_>
  403980:	90                   	nop
  403981:	48 83 c4 20          	add    $0x20,%rsp
  403985:	5d                   	pop    %rbp
  403986:	c3                   	retq   
  403987:	90                   	nop
  403988:	90                   	nop
  403989:	90                   	nop
  40398a:	90                   	nop
  40398b:	90                   	nop
  40398c:	90                   	nop
  40398d:	90                   	nop
  40398e:	90                   	nop
  40398f:	90                   	nop

0000000000403990 <_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev>:
  403990:	55                   	push   %rbp
  403991:	48 89 e5             	mov    %rsp,%rbp
  403994:	48 83 ec 30          	sub    $0x30,%rsp
  403998:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40399c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4039a0:	48 89 c1             	mov    %rax,%rcx
  4039a3:	e8 18 0b 00 00       	callq  4044c0 <_ZNSt15__uniq_ptr_implINSt6thread6_StateESt14default_deleteIS1_EE6_M_ptrEv>
  4039a8:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  4039ac:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4039b0:	48 8b 00             	mov    (%rax),%rax
  4039b3:	48 85 c0             	test   %rax,%rax
  4039b6:	74 1b                	je     4039d3 <_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev+0x43>
  4039b8:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4039bc:	e8 7f ff ff ff       	callq  403940 <_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EE11get_deleterEv>
  4039c1:	48 89 c1             	mov    %rax,%rcx
  4039c4:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4039c8:	48 8b 00             	mov    (%rax),%rax
  4039cb:	48 89 c2             	mov    %rax,%rdx
  4039ce:	e8 3d fc ff ff       	callq  403610 <_ZNKSt14default_deleteINSt6thread6_StateEEclEPS1_>
  4039d3:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4039d7:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
  4039de:	90                   	nop
  4039df:	48 83 c4 30          	add    $0x30,%rsp
  4039e3:	5d                   	pop    %rbp
  4039e4:	c3                   	retq   
  4039e5:	90                   	nop
  4039e6:	90                   	nop
  4039e7:	90                   	nop
  4039e8:	90                   	nop
  4039e9:	90                   	nop
  4039ea:	90                   	nop
  4039eb:	90                   	nop
  4039ec:	90                   	nop
  4039ed:	90                   	nop
  4039ee:	90                   	nop
  4039ef:	90                   	nop

00000000004039f0 <_ZNSt11_Deque_baseIxSaIxEE11_Deque_implC1Ev>:
  4039f0:	55                   	push   %rbp
  4039f1:	48 89 e5             	mov    %rsp,%rbp
  4039f4:	48 83 ec 20          	sub    $0x20,%rsp
  4039f8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4039fc:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403a00:	e8 4b fe ff ff       	callq  403850 <_ZNSaIxEC2Ev>
  403a05:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403a09:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
  403a10:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403a14:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  403a1b:	00 
  403a1c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403a20:	48 83 c0 10          	add    $0x10,%rax
  403a24:	48 89 c1             	mov    %rax,%rcx
  403a27:	e8 34 0a 00 00       	callq  404460 <_ZNSt15_Deque_iteratorIxRxPxEC1Ev>
  403a2c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403a30:	48 83 c0 30          	add    $0x30,%rax
  403a34:	48 89 c1             	mov    %rax,%rcx
  403a37:	e8 24 0a 00 00       	callq  404460 <_ZNSt15_Deque_iteratorIxRxPxEC1Ev>
  403a3c:	90                   	nop
  403a3d:	48 83 c4 20          	add    $0x20,%rsp
  403a41:	5d                   	pop    %rbp
  403a42:	c3                   	retq   
  403a43:	90                   	nop
  403a44:	90                   	nop
  403a45:	90                   	nop
  403a46:	90                   	nop
  403a47:	90                   	nop
  403a48:	90                   	nop
  403a49:	90                   	nop
  403a4a:	90                   	nop
  403a4b:	90                   	nop
  403a4c:	90                   	nop
  403a4d:	90                   	nop
  403a4e:	90                   	nop
  403a4f:	90                   	nop

0000000000403a50 <_ZNSt11_Deque_baseIxSaIxEE11_Deque_implD1Ev>:
  403a50:	55                   	push   %rbp
  403a51:	48 89 e5             	mov    %rsp,%rbp
  403a54:	48 83 ec 20          	sub    $0x20,%rsp
  403a58:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403a5c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403a60:	e8 0b fe ff ff       	callq  403870 <_ZNSaIxED2Ev>
  403a65:	90                   	nop
  403a66:	48 83 c4 20          	add    $0x20,%rsp
  403a6a:	5d                   	pop    %rbp
  403a6b:	c3                   	retq   
  403a6c:	90                   	nop
  403a6d:	90                   	nop
  403a6e:	90                   	nop
  403a6f:	90                   	nop

0000000000403a70 <_ZNSt11_Deque_baseIxSaIxEE15_M_allocate_mapEy>:
  403a70:	55                   	push   %rbp
  403a71:	53                   	push   %rbx
  403a72:	48 83 ec 38          	sub    $0x38,%rsp
  403a76:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  403a7d:	00 
  403a7e:	48 89 4d d0          	mov    %rcx,-0x30(%rbp)
  403a82:	48 89 55 d8          	mov    %rdx,-0x28(%rbp)
  403a86:	48 8d 45 af          	lea    -0x51(%rbp),%rax
  403a8a:	48 8b 55 d0          	mov    -0x30(%rbp),%rdx
  403a8e:	48 89 c1             	mov    %rax,%rcx
  403a91:	e8 6a fa ff ff       	callq  403500 <_ZNKSt11_Deque_baseIxSaIxEE20_M_get_map_allocatorEv>
  403a96:	48 8b 55 d8          	mov    -0x28(%rbp),%rdx
  403a9a:	48 8d 45 af          	lea    -0x51(%rbp),%rax
  403a9e:	48 89 c1             	mov    %rax,%rcx
  403aa1:	e8 ba 0a 00 00       	callq  404560 <_ZNSt16allocator_traitsISaIPxEE8allocateERS1_y>
  403aa6:	48 89 c3             	mov    %rax,%rbx
  403aa9:	90                   	nop
  403aaa:	48 8d 45 af          	lea    -0x51(%rbp),%rax
  403aae:	48 89 c1             	mov    %rax,%rcx
  403ab1:	e8 3a fd ff ff       	callq  4037f0 <_ZNSaIPxED1Ev>
  403ab6:	48 89 d8             	mov    %rbx,%rax
  403ab9:	eb 1a                	jmp    403ad5 <_ZNSt11_Deque_baseIxSaIxEE15_M_allocate_mapEy+0x65>
  403abb:	48 89 c3             	mov    %rax,%rbx
  403abe:	48 8d 45 af          	lea    -0x51(%rbp),%rax
  403ac2:	48 89 c1             	mov    %rax,%rcx
  403ac5:	e8 26 fd ff ff       	callq  4037f0 <_ZNSaIPxED1Ev>
  403aca:	48 89 d8             	mov    %rbx,%rax
  403acd:	48 89 c1             	mov    %rax,%rcx
  403ad0:	e8 8b f2 ff ff       	callq  402d60 <_Unwind_Resume>
  403ad5:	48 83 c4 38          	add    $0x38,%rsp
  403ad9:	5b                   	pop    %rbx
  403ada:	5d                   	pop    %rbp
  403adb:	c3                   	retq   
  403adc:	90                   	nop
  403add:	90                   	nop
  403ade:	90                   	nop
  403adf:	90                   	nop

0000000000403ae0 <_ZNSt11_Deque_baseIxSaIxEE15_M_create_nodesEPPxS3_>:
  403ae0:	55                   	push   %rbp
  403ae1:	53                   	push   %rbx
  403ae2:	48 83 ec 38          	sub    $0x38,%rsp
  403ae6:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  403aed:	00 
  403aee:	48 89 4d d0          	mov    %rcx,-0x30(%rbp)
  403af2:	48 89 55 d8          	mov    %rdx,-0x28(%rbp)
  403af6:	4c 89 45 e0          	mov    %r8,-0x20(%rbp)
  403afa:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
  403afe:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
  403b02:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  403b06:	48 3b 45 e0          	cmp    -0x20(%rbp),%rax
  403b0a:	73 51                	jae    403b5d <_ZNSt11_Deque_baseIxSaIxEE15_M_create_nodesEPPxS3_+0x7d>
  403b0c:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  403b10:	e8 5b 00 00 00       	callq  403b70 <_ZNSt11_Deque_baseIxSaIxEE16_M_allocate_nodeEv>
  403b15:	48 89 c2             	mov    %rax,%rdx
  403b18:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  403b1c:	48 89 10             	mov    %rdx,(%rax)
  403b1f:	48 83 45 a8 08       	addq   $0x8,-0x58(%rbp)
  403b24:	eb dc                	jmp    403b02 <_ZNSt11_Deque_baseIxSaIxEE15_M_create_nodesEPPxS3_+0x22>
  403b26:	48 89 c1             	mov    %rax,%rcx
  403b29:	e8 3a dd ff ff       	callq  401868 <__cxa_begin_catch>
  403b2e:	48 8b 55 a8          	mov    -0x58(%rbp),%rdx
  403b32:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
  403b36:	49 89 d0             	mov    %rdx,%r8
  403b39:	48 89 c2             	mov    %rax,%rdx
  403b3c:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  403b40:	e8 5b 00 00 00       	callq  403ba0 <_ZNSt11_Deque_baseIxSaIxEE16_M_destroy_nodesEPPxS3_>
  403b45:	e8 0e dd ff ff       	callq  401858 <__cxa_rethrow>
  403b4a:	48 89 c3             	mov    %rax,%rbx
  403b4d:	e8 0e dd ff ff       	callq  401860 <__cxa_end_catch>
  403b52:	48 89 d8             	mov    %rbx,%rax
  403b55:	48 89 c1             	mov    %rax,%rcx
  403b58:	e8 03 f2 ff ff       	callq  402d60 <_Unwind_Resume>
  403b5d:	90                   	nop
  403b5e:	48 83 c4 38          	add    $0x38,%rsp
  403b62:	5b                   	pop    %rbx
  403b63:	5d                   	pop    %rbp
  403b64:	c3                   	retq   
  403b65:	90                   	nop
  403b66:	90                   	nop
  403b67:	90                   	nop
  403b68:	90                   	nop
  403b69:	90                   	nop
  403b6a:	90                   	nop
  403b6b:	90                   	nop
  403b6c:	90                   	nop
  403b6d:	90                   	nop
  403b6e:	90                   	nop
  403b6f:	90                   	nop

0000000000403b70 <_ZNSt11_Deque_baseIxSaIxEE16_M_allocate_nodeEv>:
  403b70:	55                   	push   %rbp
  403b71:	48 89 e5             	mov    %rsp,%rbp
  403b74:	48 83 ec 20          	sub    $0x20,%rsp
  403b78:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403b7c:	b9 08 00 00 00       	mov    $0x8,%ecx
  403b81:	e8 7a 1f 00 00       	callq  405b00 <_ZSt16__deque_buf_sizey>
  403b86:	48 89 c2             	mov    %rax,%rdx
  403b89:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403b8d:	48 89 c1             	mov    %rax,%rcx
  403b90:	e8 6b 0b 00 00       	callq  404700 <_ZNSt16allocator_traitsISaIxEE8allocateERS0_y>
  403b95:	48 83 c4 20          	add    $0x20,%rsp
  403b99:	5d                   	pop    %rbp
  403b9a:	c3                   	retq   
  403b9b:	90                   	nop
  403b9c:	90                   	nop
  403b9d:	90                   	nop
  403b9e:	90                   	nop
  403b9f:	90                   	nop

0000000000403ba0 <_ZNSt11_Deque_baseIxSaIxEE16_M_destroy_nodesEPPxS3_>:
  403ba0:	55                   	push   %rbp
  403ba1:	48 89 e5             	mov    %rsp,%rbp
  403ba4:	48 83 ec 30          	sub    $0x30,%rsp
  403ba8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403bac:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403bb0:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  403bb4:	48 8b 45 18          	mov    0x18(%rbp),%rax
  403bb8:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  403bbc:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  403bc0:	48 3b 45 20          	cmp    0x20(%rbp),%rax
  403bc4:	73 1a                	jae    403be0 <_ZNSt11_Deque_baseIxSaIxEE16_M_destroy_nodesEPPxS3_+0x40>
  403bc6:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  403bca:	48 8b 00             	mov    (%rax),%rax
  403bcd:	48 89 c2             	mov    %rax,%rdx
  403bd0:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403bd4:	e8 17 02 00 00       	callq  403df0 <_ZNSt11_Deque_baseIxSaIxEE18_M_deallocate_nodeEPx>
  403bd9:	48 83 45 f8 08       	addq   $0x8,-0x8(%rbp)
  403bde:	eb dc                	jmp    403bbc <_ZNSt11_Deque_baseIxSaIxEE16_M_destroy_nodesEPPxS3_+0x1c>
  403be0:	90                   	nop
  403be1:	48 83 c4 30          	add    $0x30,%rsp
  403be5:	5d                   	pop    %rbp
  403be6:	c3                   	retq   
  403be7:	90                   	nop
  403be8:	90                   	nop
  403be9:	90                   	nop
  403bea:	90                   	nop
  403beb:	90                   	nop
  403bec:	90                   	nop
  403bed:	90                   	nop
  403bee:	90                   	nop
  403bef:	90                   	nop

0000000000403bf0 <_ZNSt11_Deque_baseIxSaIxEE17_M_deallocate_mapEPPxy>:
  403bf0:	55                   	push   %rbp
  403bf1:	48 89 e5             	mov    %rsp,%rbp
  403bf4:	48 83 ec 30          	sub    $0x30,%rsp
  403bf8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403bfc:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403c00:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  403c04:	48 8d 45 ff          	lea    -0x1(%rbp),%rax
  403c08:	48 8b 55 10          	mov    0x10(%rbp),%rdx
  403c0c:	48 89 c1             	mov    %rax,%rcx
  403c0f:	e8 ec f8 ff ff       	callq  403500 <_ZNKSt11_Deque_baseIxSaIxEE20_M_get_map_allocatorEv>
  403c14:	48 8b 4d 20          	mov    0x20(%rbp),%rcx
  403c18:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  403c1c:	48 8d 45 ff          	lea    -0x1(%rbp),%rax
  403c20:	49 89 c8             	mov    %rcx,%r8
  403c23:	48 89 c1             	mov    %rax,%rcx
  403c26:	e8 f5 08 00 00       	callq  404520 <_ZNSt16allocator_traitsISaIPxEE10deallocateERS1_PS0_y>
  403c2b:	48 8d 45 ff          	lea    -0x1(%rbp),%rax
  403c2f:	48 89 c1             	mov    %rax,%rcx
  403c32:	e8 b9 fb ff ff       	callq  4037f0 <_ZNSaIPxED1Ev>
  403c37:	90                   	nop
  403c38:	48 83 c4 30          	add    $0x30,%rsp
  403c3c:	5d                   	pop    %rbp
  403c3d:	c3                   	retq   
  403c3e:	90                   	nop
  403c3f:	90                   	nop

0000000000403c40 <_ZNSt11_Deque_baseIxSaIxEE17_M_initialize_mapEy>:
  403c40:	55                   	push   %rbp
  403c41:	53                   	push   %rbx
  403c42:	48 83 ec 58          	sub    $0x58,%rsp
  403c46:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  403c4d:	00 
  403c4e:	48 89 4d f0          	mov    %rcx,-0x10(%rbp)
  403c52:	48 89 55 f8          	mov    %rdx,-0x8(%rbp)
  403c56:	b9 08 00 00 00       	mov    $0x8,%ecx
  403c5b:	e8 a0 1e 00 00       	callq  405b00 <_ZSt16__deque_buf_sizey>
  403c60:	48 89 c3             	mov    %rax,%rbx
  403c63:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  403c67:	ba 00 00 00 00       	mov    $0x0,%edx
  403c6c:	48 f7 f3             	div    %rbx
  403c6f:	48 83 c0 01          	add    $0x1,%rax
  403c73:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
  403c77:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  403c7b:	48 83 c0 02          	add    $0x2,%rax
  403c7f:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
  403c83:	48 c7 45 b0 08 00 00 	movq   $0x8,-0x50(%rbp)
  403c8a:	00 
  403c8b:	48 8d 55 a8          	lea    -0x58(%rbp),%rdx
  403c8f:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
  403c93:	48 89 c1             	mov    %rax,%rcx
  403c96:	e8 d5 20 00 00       	callq  405d70 <_ZSt3maxIyERKT_S2_S2_>
  403c9b:	48 8b 10             	mov    (%rax),%rdx
  403c9e:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403ca2:	48 89 50 08          	mov    %rdx,0x8(%rax)
  403ca6:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403caa:	48 8b 40 08          	mov    0x8(%rax),%rax
  403cae:	48 89 c2             	mov    %rax,%rdx
  403cb1:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
  403cb5:	e8 b6 fd ff ff       	callq  403a70 <_ZNSt11_Deque_baseIxSaIxEE15_M_allocate_mapEy>
  403cba:	48 89 c2             	mov    %rax,%rdx
  403cbd:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403cc1:	48 89 10             	mov    %rdx,(%rax)
  403cc4:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403cc8:	48 8b 10             	mov    (%rax),%rdx
  403ccb:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403ccf:	48 8b 40 08          	mov    0x8(%rax),%rax
  403cd3:	48 2b 45 c8          	sub    -0x38(%rbp),%rax
  403cd7:	48 d1 e8             	shr    %rax
  403cda:	48 c1 e0 03          	shl    $0x3,%rax
  403cde:	48 01 d0             	add    %rdx,%rax
  403ce1:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
  403ce5:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  403ce9:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
  403cf0:	00 
  403cf1:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  403cf5:	48 01 d0             	add    %rdx,%rax
  403cf8:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
  403cfc:	48 8b 55 b8          	mov    -0x48(%rbp),%rdx
  403d00:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  403d04:	49 89 d0             	mov    %rdx,%r8
  403d07:	48 89 c2             	mov    %rax,%rdx
  403d0a:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
  403d0e:	e8 cd fd ff ff       	callq  403ae0 <_ZNSt11_Deque_baseIxSaIxEE15_M_create_nodesEPPxS3_>
  403d13:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403d17:	48 83 c0 10          	add    $0x10,%rax
  403d1b:	48 8b 55 c0          	mov    -0x40(%rbp),%rdx
  403d1f:	48 89 c1             	mov    %rax,%rcx
  403d22:	e8 69 06 00 00       	callq  404390 <_ZNSt15_Deque_iteratorIxRxPxE11_M_set_nodeEPS1_>
  403d27:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403d2b:	48 83 c0 30          	add    $0x30,%rax
  403d2f:	48 8b 55 b8          	mov    -0x48(%rbp),%rdx
  403d33:	48 83 ea 08          	sub    $0x8,%rdx
  403d37:	48 89 c1             	mov    %rax,%rcx
  403d3a:	e8 51 06 00 00       	callq  404390 <_ZNSt15_Deque_iteratorIxRxPxE11_M_set_nodeEPS1_>
  403d3f:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403d43:	48 8b 50 18          	mov    0x18(%rax),%rdx
  403d47:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403d4b:	48 89 50 10          	mov    %rdx,0x10(%rax)
  403d4f:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403d53:	48 8b 58 38          	mov    0x38(%rax),%rbx
  403d57:	b9 08 00 00 00       	mov    $0x8,%ecx
  403d5c:	e8 9f 1d 00 00       	callq  405b00 <_ZSt16__deque_buf_sizey>
  403d61:	48 89 c1             	mov    %rax,%rcx
  403d64:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  403d68:	ba 00 00 00 00       	mov    $0x0,%edx
  403d6d:	48 f7 f1             	div    %rcx
  403d70:	48 89 d0             	mov    %rdx,%rax
  403d73:	48 c1 e0 03          	shl    $0x3,%rax
  403d77:	48 8d 14 03          	lea    (%rbx,%rax,1),%rdx
  403d7b:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403d7f:	48 89 50 30          	mov    %rdx,0x30(%rax)
  403d83:	eb 56                	jmp    403ddb <_ZNSt11_Deque_baseIxSaIxEE17_M_initialize_mapEy+0x19b>
  403d85:	48 89 c1             	mov    %rax,%rcx
  403d88:	e8 db da ff ff       	callq  401868 <__cxa_begin_catch>
  403d8d:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403d91:	48 8b 50 08          	mov    0x8(%rax),%rdx
  403d95:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403d99:	48 8b 00             	mov    (%rax),%rax
  403d9c:	49 89 d0             	mov    %rdx,%r8
  403d9f:	48 89 c2             	mov    %rax,%rdx
  403da2:	48 8b 4d f0          	mov    -0x10(%rbp),%rcx
  403da6:	e8 45 fe ff ff       	callq  403bf0 <_ZNSt11_Deque_baseIxSaIxEE17_M_deallocate_mapEPPxy>
  403dab:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403daf:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
  403db6:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  403dba:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  403dc1:	00 
  403dc2:	e8 91 da ff ff       	callq  401858 <__cxa_rethrow>
  403dc7:	48 89 c3             	mov    %rax,%rbx
  403dca:	e8 91 da ff ff       	callq  401860 <__cxa_end_catch>
  403dcf:	48 89 d8             	mov    %rbx,%rax
  403dd2:	48 89 c1             	mov    %rax,%rcx
  403dd5:	e8 86 ef ff ff       	callq  402d60 <_Unwind_Resume>
  403dda:	90                   	nop
  403ddb:	48 83 c4 58          	add    $0x58,%rsp
  403ddf:	5b                   	pop    %rbx
  403de0:	5d                   	pop    %rbp
  403de1:	c3                   	retq   
  403de2:	90                   	nop
  403de3:	90                   	nop
  403de4:	90                   	nop
  403de5:	90                   	nop
  403de6:	90                   	nop
  403de7:	90                   	nop
  403de8:	90                   	nop
  403de9:	90                   	nop
  403dea:	90                   	nop
  403deb:	90                   	nop
  403dec:	90                   	nop
  403ded:	90                   	nop
  403dee:	90                   	nop
  403def:	90                   	nop

0000000000403df0 <_ZNSt11_Deque_baseIxSaIxEE18_M_deallocate_nodeEPx>:
  403df0:	55                   	push   %rbp
  403df1:	48 89 e5             	mov    %rsp,%rbp
  403df4:	48 83 ec 20          	sub    $0x20,%rsp
  403df8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403dfc:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403e00:	b9 08 00 00 00       	mov    $0x8,%ecx
  403e05:	e8 f6 1c 00 00       	callq  405b00 <_ZSt16__deque_buf_sizey>
  403e0a:	48 89 c1             	mov    %rax,%rcx
  403e0d:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403e11:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  403e15:	49 89 c8             	mov    %rcx,%r8
  403e18:	48 89 c1             	mov    %rax,%rcx
  403e1b:	e8 70 08 00 00       	callq  404690 <_ZNSt16allocator_traitsISaIxEE10deallocateERS0_Pxy>
  403e20:	90                   	nop
  403e21:	48 83 c4 20          	add    $0x20,%rsp
  403e25:	5d                   	pop    %rbp
  403e26:	c3                   	retq   
  403e27:	90                   	nop
  403e28:	90                   	nop
  403e29:	90                   	nop
  403e2a:	90                   	nop
  403e2b:	90                   	nop
  403e2c:	90                   	nop
  403e2d:	90                   	nop
  403e2e:	90                   	nop
  403e2f:	90                   	nop

0000000000403e30 <_ZNSt11_Deque_baseIxSaIxEE19_M_get_Tp_allocatorEv>:
  403e30:	55                   	push   %rbp
  403e31:	48 89 e5             	mov    %rsp,%rbp
  403e34:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403e38:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403e3c:	5d                   	pop    %rbp
  403e3d:	c3                   	retq   
  403e3e:	90                   	nop
  403e3f:	90                   	nop

0000000000403e40 <_ZNSt11_Deque_baseIxSaIxEEC2Ev>:
  403e40:	55                   	push   %rbp
  403e41:	53                   	push   %rbx
  403e42:	48 83 ec 28          	sub    $0x28,%rsp
  403e46:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  403e4d:	00 
  403e4e:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  403e52:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  403e56:	48 89 c1             	mov    %rax,%rcx
  403e59:	e8 92 fb ff ff       	callq  4039f0 <_ZNSt11_Deque_baseIxSaIxEE11_Deque_implC1Ev>
  403e5e:	ba 00 00 00 00       	mov    $0x0,%edx
  403e63:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  403e67:	e8 d4 fd ff ff       	callq  403c40 <_ZNSt11_Deque_baseIxSaIxEE17_M_initialize_mapEy>
  403e6c:	eb 1b                	jmp    403e89 <_ZNSt11_Deque_baseIxSaIxEEC2Ev+0x49>
  403e6e:	48 89 c3             	mov    %rax,%rbx
  403e71:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  403e75:	48 89 c1             	mov    %rax,%rcx
  403e78:	e8 d3 fb ff ff       	callq  403a50 <_ZNSt11_Deque_baseIxSaIxEE11_Deque_implD1Ev>
  403e7d:	48 89 d8             	mov    %rbx,%rax
  403e80:	48 89 c1             	mov    %rax,%rcx
  403e83:	e8 d8 ee ff ff       	callq  402d60 <_Unwind_Resume>
  403e88:	90                   	nop
  403e89:	48 83 c4 28          	add    $0x28,%rsp
  403e8d:	5b                   	pop    %rbx
  403e8e:	5d                   	pop    %rbp
  403e8f:	c3                   	retq   

0000000000403e90 <_ZNSt11_Deque_baseIxSaIxEED2Ev>:
  403e90:	55                   	push   %rbp
  403e91:	48 89 e5             	mov    %rsp,%rbp
  403e94:	48 83 ec 20          	sub    $0x20,%rsp
  403e98:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403e9c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403ea0:	48 8b 00             	mov    (%rax),%rax
  403ea3:	48 85 c0             	test   %rax,%rax
  403ea6:	74 41                	je     403ee9 <_ZNSt11_Deque_baseIxSaIxEED2Ev+0x59>
  403ea8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403eac:	48 8b 40 48          	mov    0x48(%rax),%rax
  403eb0:	48 8d 50 08          	lea    0x8(%rax),%rdx
  403eb4:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403eb8:	48 8b 40 28          	mov    0x28(%rax),%rax
  403ebc:	49 89 d0             	mov    %rdx,%r8
  403ebf:	48 89 c2             	mov    %rax,%rdx
  403ec2:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403ec6:	e8 d5 fc ff ff       	callq  403ba0 <_ZNSt11_Deque_baseIxSaIxEE16_M_destroy_nodesEPPxS3_>
  403ecb:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403ecf:	48 8b 50 08          	mov    0x8(%rax),%rdx
  403ed3:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403ed7:	48 8b 00             	mov    (%rax),%rax
  403eda:	49 89 d0             	mov    %rdx,%r8
  403edd:	48 89 c2             	mov    %rax,%rdx
  403ee0:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403ee4:	e8 07 fd ff ff       	callq  403bf0 <_ZNSt11_Deque_baseIxSaIxEE17_M_deallocate_mapEPPxy>
  403ee9:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403eed:	48 89 c1             	mov    %rax,%rcx
  403ef0:	e8 5b fb ff ff       	callq  403a50 <_ZNSt11_Deque_baseIxSaIxEE11_Deque_implD1Ev>
  403ef5:	90                   	nop
  403ef6:	48 83 c4 20          	add    $0x20,%rsp
  403efa:	5d                   	pop    %rbp
  403efb:	c3                   	retq   
  403efc:	90                   	nop
  403efd:	90                   	nop
  403efe:	90                   	nop
  403eff:	90                   	nop

0000000000403f00 <_ZNSt11_Tuple_implILy0EJPFvvEEE7_M_headERS2_>:
  403f00:	55                   	push   %rbp
  403f01:	48 89 e5             	mov    %rsp,%rbp
  403f04:	48 83 ec 20          	sub    $0x20,%rsp
  403f08:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403f0c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403f10:	48 89 c1             	mov    %rax,%rcx
  403f13:	e8 78 f9 ff ff       	callq  403890 <_ZNSt10_Head_baseILy0EPFvvELb0EE7_M_headERS2_>
  403f18:	48 83 c4 20          	add    $0x20,%rsp
  403f1c:	5d                   	pop    %rbp
  403f1d:	c3                   	retq   
  403f1e:	90                   	nop
  403f1f:	90                   	nop

0000000000403f20 <_ZNSt11_Tuple_implILy0EJPFvvEEEC2EOS2_>:
  403f20:	55                   	push   %rbp
  403f21:	53                   	push   %rbx
  403f22:	48 83 ec 28          	sub    $0x28,%rsp
  403f26:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  403f2d:	00 
  403f2e:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  403f32:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  403f36:	48 8b 5d c0          	mov    -0x40(%rbp),%rbx
  403f3a:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  403f3e:	48 89 c1             	mov    %rax,%rcx
  403f41:	e8 ba ff ff ff       	callq  403f00 <_ZNSt11_Tuple_implILy0EJPFvvEEE7_M_headERS2_>
  403f46:	48 89 c1             	mov    %rax,%rcx
  403f49:	e8 52 1f 00 00       	callq  405ea0 <_ZSt7forwardIPFvvEEOT_RNSt16remove_referenceIS2_E4typeE>
  403f4e:	48 89 c2             	mov    %rax,%rdx
  403f51:	48 89 d9             	mov    %rbx,%rcx
  403f54:	e8 67 f9 ff ff       	callq  4038c0 <_ZNSt10_Head_baseILy0EPFvvELb0EEC2IS1_EEOT_>
  403f59:	90                   	nop
  403f5a:	48 83 c4 28          	add    $0x28,%rsp
  403f5e:	5b                   	pop    %rbx
  403f5f:	5d                   	pop    %rbp
  403f60:	c3                   	retq   
  403f61:	90                   	nop
  403f62:	90                   	nop
  403f63:	90                   	nop
  403f64:	90                   	nop
  403f65:	90                   	nop
  403f66:	90                   	nop
  403f67:	90                   	nop
  403f68:	90                   	nop
  403f69:	90                   	nop
  403f6a:	90                   	nop
  403f6b:	90                   	nop
  403f6c:	90                   	nop
  403f6d:	90                   	nop
  403f6e:	90                   	nop
  403f6f:	90                   	nop

0000000000403f70 <_ZNSt11_Tuple_implILy0EJPFvvEEEC2ERKS1_>:
  403f70:	55                   	push   %rbp
  403f71:	48 89 e5             	mov    %rsp,%rbp
  403f74:	48 83 ec 20          	sub    $0x20,%rsp
  403f78:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403f7c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  403f80:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403f84:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  403f88:	48 89 c1             	mov    %rax,%rcx
  403f8b:	e8 10 f9 ff ff       	callq  4038a0 <_ZNSt10_Head_baseILy0EPFvvELb0EEC2ERKS1_>
  403f90:	90                   	nop
  403f91:	48 83 c4 20          	add    $0x20,%rsp
  403f95:	5d                   	pop    %rbp
  403f96:	c3                   	retq   
  403f97:	90                   	nop
  403f98:	90                   	nop
  403f99:	90                   	nop
  403f9a:	90                   	nop
  403f9b:	90                   	nop
  403f9c:	90                   	nop
  403f9d:	90                   	nop
  403f9e:	90                   	nop
  403f9f:	90                   	nop

0000000000403fa0 <_ZNSt11_Tuple_implILy0EJPNSt6thread6_StateESt14default_deleteIS1_EEE7_M_headERS5_>:
  403fa0:	55                   	push   %rbp
  403fa1:	48 89 e5             	mov    %rsp,%rbp
  403fa4:	48 83 ec 20          	sub    $0x20,%rsp
  403fa8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403fac:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403fb0:	48 89 c1             	mov    %rax,%rcx
  403fb3:	e8 38 f9 ff ff       	callq  4038f0 <_ZNSt10_Head_baseILy0EPNSt6thread6_StateELb0EE7_M_headERS3_>
  403fb8:	48 83 c4 20          	add    $0x20,%rsp
  403fbc:	5d                   	pop    %rbp
  403fbd:	c3                   	retq   
  403fbe:	90                   	nop
  403fbf:	90                   	nop

0000000000403fc0 <_ZNSt11_Tuple_implILy0EJPNSt6thread6_StateESt14default_deleteIS1_EEEC2Ev>:
  403fc0:	55                   	push   %rbp
  403fc1:	48 89 e5             	mov    %rsp,%rbp
  403fc4:	48 83 ec 20          	sub    $0x20,%rsp
  403fc8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403fcc:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  403fd0:	e8 3b 00 00 00       	callq  404010 <_ZNSt11_Tuple_implILy1EJSt14default_deleteINSt6thread6_StateEEEEC2Ev>
  403fd5:	48 8b 45 10          	mov    0x10(%rbp),%rax
  403fd9:	48 89 c1             	mov    %rax,%rcx
  403fdc:	e8 1f f9 ff ff       	callq  403900 <_ZNSt10_Head_baseILy0EPNSt6thread6_StateELb0EEC2Ev>
  403fe1:	90                   	nop
  403fe2:	48 83 c4 20          	add    $0x20,%rsp
  403fe6:	5d                   	pop    %rbp
  403fe7:	c3                   	retq   
  403fe8:	90                   	nop
  403fe9:	90                   	nop
  403fea:	90                   	nop
  403feb:	90                   	nop
  403fec:	90                   	nop
  403fed:	90                   	nop
  403fee:	90                   	nop
  403fef:	90                   	nop

0000000000403ff0 <_ZNSt11_Tuple_implILy1EJSt14default_deleteINSt6thread6_StateEEEE7_M_headERS4_>:
  403ff0:	55                   	push   %rbp
  403ff1:	48 89 e5             	mov    %rsp,%rbp
  403ff4:	48 83 ec 20          	sub    $0x20,%rsp
  403ff8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  403ffc:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404000:	e8 1b f9 ff ff       	callq  403920 <_ZNSt10_Head_baseILy1ESt14default_deleteINSt6thread6_StateEELb1EE7_M_headERS4_>
  404005:	48 83 c4 20          	add    $0x20,%rsp
  404009:	5d                   	pop    %rbp
  40400a:	c3                   	retq   
  40400b:	90                   	nop
  40400c:	90                   	nop
  40400d:	90                   	nop
  40400e:	90                   	nop
  40400f:	90                   	nop

0000000000404010 <_ZNSt11_Tuple_implILy1EJSt14default_deleteINSt6thread6_StateEEEEC2Ev>:
  404010:	55                   	push   %rbp
  404011:	48 89 e5             	mov    %rsp,%rbp
  404014:	48 83 ec 20          	sub    $0x20,%rsp
  404018:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40401c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404020:	e8 0b f9 ff ff       	callq  403930 <_ZNSt10_Head_baseILy1ESt14default_deleteINSt6thread6_StateEELb1EEC2Ev>
  404025:	90                   	nop
  404026:	48 83 c4 20          	add    $0x20,%rsp
  40402a:	5d                   	pop    %rbp
  40402b:	c3                   	retq   
  40402c:	90                   	nop
  40402d:	90                   	nop
  40402e:	90                   	nop
  40402f:	90                   	nop

0000000000404030 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIPxEEPT_PKS4_S7_S5_>:
  404030:	55                   	push   %rbp
  404031:	48 89 e5             	mov    %rsp,%rbp
  404034:	48 83 ec 30          	sub    $0x30,%rsp
  404038:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40403c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404040:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  404044:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404048:	48 2b 45 10          	sub    0x10(%rbp),%rax
  40404c:	48 c1 f8 03          	sar    $0x3,%rax
  404050:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  404054:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
  404059:	74 1f                	je     40407a <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIPxEEPT_PKS4_S7_S5_+0x4a>
  40405b:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  40405f:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
  404066:	00 
  404067:	48 8b 45 20          	mov    0x20(%rbp),%rax
  40406b:	49 89 d0             	mov    %rdx,%r8
  40406e:	48 8b 55 10          	mov    0x10(%rbp),%rdx
  404072:	48 89 c1             	mov    %rax,%rcx
  404075:	e8 56 ed ff ff       	callq  402dd0 <memmove>
  40407a:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  40407e:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
  404085:	00 
  404086:	48 8b 45 20          	mov    0x20(%rbp),%rax
  40408a:	48 01 d0             	add    %rdx,%rax
  40408d:	48 83 c4 30          	add    $0x30,%rsp
  404091:	5d                   	pop    %rbp
  404092:	c3                   	retq   
  404093:	90                   	nop
  404094:	90                   	nop
  404095:	90                   	nop
  404096:	90                   	nop
  404097:	90                   	nop
  404098:	90                   	nop
  404099:	90                   	nop
  40409a:	90                   	nop
  40409b:	90                   	nop
  40409c:	90                   	nop
  40409d:	90                   	nop
  40409e:	90                   	nop
  40409f:	90                   	nop

00000000004040a0 <_ZNSt12_Destroy_auxILb0EE9__destroyIPSt6threadEEvT_S4_>:
  4040a0:	55                   	push   %rbp
  4040a1:	48 89 e5             	mov    %rsp,%rbp
  4040a4:	48 83 ec 20          	sub    $0x20,%rsp
  4040a8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4040ac:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4040b0:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4040b4:	48 3b 45 18          	cmp    0x18(%rbp),%rax
  4040b8:	74 18                	je     4040d2 <_ZNSt12_Destroy_auxILb0EE9__destroyIPSt6threadEEvT_S4_+0x32>
  4040ba:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4040be:	e8 8d 18 00 00       	callq  405950 <_ZSt11__addressofISt6threadEPT_RS1_>
  4040c3:	48 89 c1             	mov    %rax,%rcx
  4040c6:	e8 a5 1e 00 00       	callq  405f70 <_ZSt8_DestroyISt6threadEvPT_>
  4040cb:	48 83 45 10 08       	addq   $0x8,0x10(%rbp)
  4040d0:	eb de                	jmp    4040b0 <_ZNSt12_Destroy_auxILb0EE9__destroyIPSt6threadEEvT_S4_+0x10>
  4040d2:	90                   	nop
  4040d3:	48 83 c4 20          	add    $0x20,%rsp
  4040d7:	5d                   	pop    %rbp
  4040d8:	c3                   	retq   
  4040d9:	90                   	nop
  4040da:	90                   	nop
  4040db:	90                   	nop
  4040dc:	90                   	nop
  4040dd:	90                   	nop
  4040de:	90                   	nop
  4040df:	90                   	nop

00000000004040e0 <_ZNSt12_Vector_baseISt6threadSaIS0_EE11_M_allocateEy>:
  4040e0:	55                   	push   %rbp
  4040e1:	48 89 e5             	mov    %rsp,%rbp
  4040e4:	48 83 ec 20          	sub    $0x20,%rsp
  4040e8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4040ec:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4040f0:	48 83 7d 18 00       	cmpq   $0x0,0x18(%rbp)
  4040f5:	74 12                	je     404109 <_ZNSt12_Vector_baseISt6threadSaIS0_EE11_M_allocateEy+0x29>
  4040f7:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4040fb:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  4040ff:	48 89 c1             	mov    %rax,%rcx
  404102:	e8 f9 04 00 00       	callq  404600 <_ZNSt16allocator_traitsISaISt6threadEE8allocateERS1_y>
  404107:	eb 05                	jmp    40410e <_ZNSt12_Vector_baseISt6threadSaIS0_EE11_M_allocateEy+0x2e>
  404109:	b8 00 00 00 00       	mov    $0x0,%eax
  40410e:	48 83 c4 20          	add    $0x20,%rsp
  404112:	5d                   	pop    %rbp
  404113:	c3                   	retq   
  404114:	90                   	nop
  404115:	90                   	nop
  404116:	90                   	nop
  404117:	90                   	nop
  404118:	90                   	nop
  404119:	90                   	nop
  40411a:	90                   	nop
  40411b:	90                   	nop
  40411c:	90                   	nop
  40411d:	90                   	nop
  40411e:	90                   	nop
  40411f:	90                   	nop

0000000000404120 <_ZNSt12_Vector_baseISt6threadSaIS0_EE12_Vector_implC1Ev>:
  404120:	55                   	push   %rbp
  404121:	48 89 e5             	mov    %rsp,%rbp
  404124:	48 83 ec 20          	sub    $0x20,%rsp
  404128:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40412c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404130:	e8 db f6 ff ff       	callq  403810 <_ZNSaISt6threadEC2Ev>
  404135:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404139:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
  404140:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404144:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  40414b:	00 
  40414c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404150:	48 c7 40 10 00 00 00 	movq   $0x0,0x10(%rax)
  404157:	00 
  404158:	90                   	nop
  404159:	48 83 c4 20          	add    $0x20,%rsp
  40415d:	5d                   	pop    %rbp
  40415e:	c3                   	retq   
  40415f:	90                   	nop

0000000000404160 <_ZNSt12_Vector_baseISt6threadSaIS0_EE12_Vector_implD1Ev>:
  404160:	55                   	push   %rbp
  404161:	48 89 e5             	mov    %rsp,%rbp
  404164:	48 83 ec 20          	sub    $0x20,%rsp
  404168:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40416c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404170:	e8 bb f6 ff ff       	callq  403830 <_ZNSaISt6threadED2Ev>
  404175:	90                   	nop
  404176:	48 83 c4 20          	add    $0x20,%rsp
  40417a:	5d                   	pop    %rbp
  40417b:	c3                   	retq   
  40417c:	90                   	nop
  40417d:	90                   	nop
  40417e:	90                   	nop
  40417f:	90                   	nop

0000000000404180 <_ZNSt12_Vector_baseISt6threadSaIS0_EE13_M_deallocateEPS0_y>:
  404180:	55                   	push   %rbp
  404181:	48 89 e5             	mov    %rsp,%rbp
  404184:	48 83 ec 20          	sub    $0x20,%rsp
  404188:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40418c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404190:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  404194:	48 83 7d 18 00       	cmpq   $0x0,0x18(%rbp)
  404199:	74 17                	je     4041b2 <_ZNSt12_Vector_baseISt6threadSaIS0_EE13_M_deallocateEPS0_y+0x32>
  40419b:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40419f:	48 8b 4d 20          	mov    0x20(%rbp),%rcx
  4041a3:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  4041a7:	49 89 c8             	mov    %rcx,%r8
  4041aa:	48 89 c1             	mov    %rax,%rcx
  4041ad:	e8 de 03 00 00       	callq  404590 <_ZNSt16allocator_traitsISaISt6threadEE10deallocateERS1_PS0_y>
  4041b2:	90                   	nop
  4041b3:	48 83 c4 20          	add    $0x20,%rsp
  4041b7:	5d                   	pop    %rbp
  4041b8:	c3                   	retq   
  4041b9:	90                   	nop
  4041ba:	90                   	nop
  4041bb:	90                   	nop
  4041bc:	90                   	nop
  4041bd:	90                   	nop
  4041be:	90                   	nop
  4041bf:	90                   	nop

00000000004041c0 <_ZNSt12_Vector_baseISt6threadSaIS0_EE19_M_get_Tp_allocatorEv>:
  4041c0:	55                   	push   %rbp
  4041c1:	48 89 e5             	mov    %rsp,%rbp
  4041c4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4041c8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4041cc:	5d                   	pop    %rbp
  4041cd:	c3                   	retq   
  4041ce:	90                   	nop
  4041cf:	90                   	nop

00000000004041d0 <_ZNSt12_Vector_baseISt6threadSaIS0_EEC2Ev>:
  4041d0:	55                   	push   %rbp
  4041d1:	48 89 e5             	mov    %rsp,%rbp
  4041d4:	48 83 ec 20          	sub    $0x20,%rsp
  4041d8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4041dc:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4041e0:	48 89 c1             	mov    %rax,%rcx
  4041e3:	e8 38 ff ff ff       	callq  404120 <_ZNSt12_Vector_baseISt6threadSaIS0_EE12_Vector_implC1Ev>
  4041e8:	90                   	nop
  4041e9:	48 83 c4 20          	add    $0x20,%rsp
  4041ed:	5d                   	pop    %rbp
  4041ee:	c3                   	retq   
  4041ef:	90                   	nop

00000000004041f0 <_ZNSt12_Vector_baseISt6threadSaIS0_EED2Ev>:
  4041f0:	55                   	push   %rbp
  4041f1:	48 89 e5             	mov    %rsp,%rbp
  4041f4:	48 83 ec 20          	sub    $0x20,%rsp
  4041f8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4041fc:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404200:	48 8b 50 10          	mov    0x10(%rax),%rdx
  404204:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404208:	48 8b 00             	mov    (%rax),%rax
  40420b:	48 29 c2             	sub    %rax,%rdx
  40420e:	48 89 d0             	mov    %rdx,%rax
  404211:	48 c1 f8 03          	sar    $0x3,%rax
  404215:	48 89 c2             	mov    %rax,%rdx
  404218:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40421c:	48 8b 00             	mov    (%rax),%rax
  40421f:	49 89 d0             	mov    %rdx,%r8
  404222:	48 89 c2             	mov    %rax,%rdx
  404225:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404229:	e8 52 ff ff ff       	callq  404180 <_ZNSt12_Vector_baseISt6threadSaIS0_EE13_M_deallocateEPS0_y>
  40422e:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404232:	48 89 c1             	mov    %rax,%rcx
  404235:	e8 26 ff ff ff       	callq  404160 <_ZNSt12_Vector_baseISt6threadSaIS0_EE12_Vector_implD1Ev>
  40423a:	90                   	nop
  40423b:	48 83 c4 20          	add    $0x20,%rsp
  40423f:	5d                   	pop    %rbp
  404240:	c3                   	retq   
  404241:	90                   	nop
  404242:	90                   	nop
  404243:	90                   	nop
  404244:	90                   	nop
  404245:	90                   	nop
  404246:	90                   	nop
  404247:	90                   	nop
  404248:	90                   	nop
  404249:	90                   	nop
  40424a:	90                   	nop
  40424b:	90                   	nop
  40424c:	90                   	nop
  40424d:	90                   	nop
  40424e:	90                   	nop
  40424f:	90                   	nop

0000000000404250 <_ZNSt13__atomic_baseIiEppEi>:
  404250:	55                   	push   %rbp
  404251:	48 89 e5             	mov    %rsp,%rbp
  404254:	48 83 ec 10          	sub    $0x10,%rsp
  404258:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40425c:	89 55 18             	mov    %edx,0x18(%rbp)
  40425f:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404263:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  404267:	c7 45 f4 01 00 00 00 	movl   $0x1,-0xc(%rbp)
  40426e:	c7 45 f0 05 00 00 00 	movl   $0x5,-0x10(%rbp)
  404275:	8b 55 f4             	mov    -0xc(%rbp),%edx
  404278:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  40427c:	f0 0f c1 10          	lock xadd %edx,(%rax)
  404280:	89 d0                	mov    %edx,%eax
  404282:	90                   	nop
  404283:	48 83 c4 10          	add    $0x10,%rsp
  404287:	5d                   	pop    %rbp
  404288:	c3                   	retq   
  404289:	90                   	nop
  40428a:	90                   	nop
  40428b:	90                   	nop
  40428c:	90                   	nop
  40428d:	90                   	nop
  40428e:	90                   	nop
  40428f:	90                   	nop

0000000000404290 <_ZNSt13__atomic_baseIxEaSEx>:
  404290:	55                   	push   %rbp
  404291:	48 89 e5             	mov    %rsp,%rbp
  404294:	48 83 ec 40          	sub    $0x40,%rsp
  404298:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40429c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4042a0:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4042a4:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  4042a8:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4042ac:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
  4042b0:	c7 45 ec 05 00 00 00 	movl   $0x5,-0x14(%rbp)
  4042b7:	8b 45 ec             	mov    -0x14(%rbp),%eax
  4042ba:	ba ff ff 00 00       	mov    $0xffff,%edx
  4042bf:	89 c1                	mov    %eax,%ecx
  4042c1:	e8 9a 1d 00 00       	callq  406060 <_ZStanSt12memory_orderSt23__memory_order_modifier>
  4042c6:	89 45 e8             	mov    %eax,-0x18(%rbp)
  4042c9:	48 8b 55 f0          	mov    -0x10(%rbp),%rdx
  4042cd:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4042d1:	48 89 10             	mov    %rdx,(%rax)
  4042d4:	0f ae f0             	mfence 
  4042d7:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4042db:	48 83 c4 40          	add    $0x40,%rsp
  4042df:	5d                   	pop    %rbp
  4042e0:	c3                   	retq   
  4042e1:	90                   	nop
  4042e2:	90                   	nop
  4042e3:	90                   	nop
  4042e4:	90                   	nop
  4042e5:	90                   	nop
  4042e6:	90                   	nop
  4042e7:	90                   	nop
  4042e8:	90                   	nop
  4042e9:	90                   	nop
  4042ea:	90                   	nop
  4042eb:	90                   	nop
  4042ec:	90                   	nop
  4042ed:	90                   	nop
  4042ee:	90                   	nop
  4042ef:	90                   	nop

00000000004042f0 <_ZNSt13__atomic_baseIxEpLEx>:
  4042f0:	55                   	push   %rbp
  4042f1:	48 89 e5             	mov    %rsp,%rbp
  4042f4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4042f8:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4042fc:	48 8b 4d 18          	mov    0x18(%rbp),%rcx
  404300:	48 8b 55 10          	mov    0x10(%rbp),%rdx
  404304:	48 89 c8             	mov    %rcx,%rax
  404307:	f0 48 0f c1 02       	lock xadd %rax,(%rdx)
  40430c:	48 01 c8             	add    %rcx,%rax
  40430f:	5d                   	pop    %rbp
  404310:	c3                   	retq   
  404311:	90                   	nop
  404312:	90                   	nop
  404313:	90                   	nop
  404314:	90                   	nop
  404315:	90                   	nop
  404316:	90                   	nop
  404317:	90                   	nop
  404318:	90                   	nop
  404319:	90                   	nop
  40431a:	90                   	nop
  40431b:	90                   	nop
  40431c:	90                   	nop
  40431d:	90                   	nop
  40431e:	90                   	nop
  40431f:	90                   	nop

0000000000404320 <_ZNSt13move_iteratorIPSt6threadEC1ES1_>:
  404320:	55                   	push   %rbp
  404321:	48 89 e5             	mov    %rsp,%rbp
  404324:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404328:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  40432c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404330:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  404334:	48 89 10             	mov    %rdx,(%rax)
  404337:	90                   	nop
  404338:	5d                   	pop    %rbp
  404339:	c3                   	retq   
  40433a:	90                   	nop
  40433b:	90                   	nop
  40433c:	90                   	nop
  40433d:	90                   	nop
  40433e:	90                   	nop
  40433f:	90                   	nop

0000000000404340 <_ZNSt13move_iteratorIPSt6threadEppEv>:
  404340:	55                   	push   %rbp
  404341:	48 89 e5             	mov    %rsp,%rbp
  404344:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404348:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40434c:	48 8b 00             	mov    (%rax),%rax
  40434f:	48 8d 50 08          	lea    0x8(%rax),%rdx
  404353:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404357:	48 89 10             	mov    %rdx,(%rax)
  40435a:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40435e:	5d                   	pop    %rbp
  40435f:	c3                   	retq   

0000000000404360 <_ZNSt14__array_traitsISt5queueIxSt5dequeIxSaIxEEELy4096EE6_S_refERA4096_KS4_y>:
  404360:	55                   	push   %rbp
  404361:	48 89 e5             	mov    %rsp,%rbp
  404364:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404368:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  40436c:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  404370:	48 89 d0             	mov    %rdx,%rax
  404373:	48 c1 e0 02          	shl    $0x2,%rax
  404377:	48 01 d0             	add    %rdx,%rax
  40437a:	48 c1 e0 04          	shl    $0x4,%rax
  40437e:	48 8b 55 10          	mov    0x10(%rbp),%rdx
  404382:	48 01 d0             	add    %rdx,%rax
  404385:	5d                   	pop    %rbp
  404386:	c3                   	retq   
  404387:	90                   	nop
  404388:	90                   	nop
  404389:	90                   	nop
  40438a:	90                   	nop
  40438b:	90                   	nop
  40438c:	90                   	nop
  40438d:	90                   	nop
  40438e:	90                   	nop
  40438f:	90                   	nop

0000000000404390 <_ZNSt15_Deque_iteratorIxRxPxE11_M_set_nodeEPS1_>:
  404390:	55                   	push   %rbp
  404391:	53                   	push   %rbx
  404392:	48 83 ec 28          	sub    $0x28,%rsp
  404396:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  40439d:	00 
  40439e:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  4043a2:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  4043a6:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  4043aa:	48 8b 55 c8          	mov    -0x38(%rbp),%rdx
  4043ae:	48 89 50 18          	mov    %rdx,0x18(%rax)
  4043b2:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  4043b6:	48 8b 10             	mov    (%rax),%rdx
  4043b9:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  4043bd:	48 89 50 08          	mov    %rdx,0x8(%rax)
  4043c1:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  4043c5:	48 8b 58 08          	mov    0x8(%rax),%rbx
  4043c9:	e8 22 00 00 00       	callq  4043f0 <_ZNSt15_Deque_iteratorIxRxPxE14_S_buffer_sizeEv>
  4043ce:	48 c1 e0 03          	shl    $0x3,%rax
  4043d2:	48 8d 14 03          	lea    (%rbx,%rax,1),%rdx
  4043d6:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  4043da:	48 89 50 10          	mov    %rdx,0x10(%rax)
  4043de:	90                   	nop
  4043df:	48 83 c4 28          	add    $0x28,%rsp
  4043e3:	5b                   	pop    %rbx
  4043e4:	5d                   	pop    %rbp
  4043e5:	c3                   	retq   
  4043e6:	90                   	nop
  4043e7:	90                   	nop
  4043e8:	90                   	nop
  4043e9:	90                   	nop
  4043ea:	90                   	nop
  4043eb:	90                   	nop
  4043ec:	90                   	nop
  4043ed:	90                   	nop
  4043ee:	90                   	nop
  4043ef:	90                   	nop

00000000004043f0 <_ZNSt15_Deque_iteratorIxRxPxE14_S_buffer_sizeEv>:
  4043f0:	55                   	push   %rbp
  4043f1:	48 89 e5             	mov    %rsp,%rbp
  4043f4:	48 83 ec 20          	sub    $0x20,%rsp
  4043f8:	b9 08 00 00 00       	mov    $0x8,%ecx
  4043fd:	e8 fe 16 00 00       	callq  405b00 <_ZSt16__deque_buf_sizey>
  404402:	48 83 c4 20          	add    $0x20,%rsp
  404406:	5d                   	pop    %rbp
  404407:	c3                   	retq   
  404408:	90                   	nop
  404409:	90                   	nop
  40440a:	90                   	nop
  40440b:	90                   	nop
  40440c:	90                   	nop
  40440d:	90                   	nop
  40440e:	90                   	nop
  40440f:	90                   	nop

0000000000404410 <_ZNSt15_Deque_iteratorIxRxPxEC1ERKS2_>:
  404410:	55                   	push   %rbp
  404411:	48 89 e5             	mov    %rsp,%rbp
  404414:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404418:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  40441c:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404420:	48 8b 10             	mov    (%rax),%rdx
  404423:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404427:	48 89 10             	mov    %rdx,(%rax)
  40442a:	48 8b 45 18          	mov    0x18(%rbp),%rax
  40442e:	48 8b 50 08          	mov    0x8(%rax),%rdx
  404432:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404436:	48 89 50 08          	mov    %rdx,0x8(%rax)
  40443a:	48 8b 45 18          	mov    0x18(%rbp),%rax
  40443e:	48 8b 50 10          	mov    0x10(%rax),%rdx
  404442:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404446:	48 89 50 10          	mov    %rdx,0x10(%rax)
  40444a:	48 8b 45 18          	mov    0x18(%rbp),%rax
  40444e:	48 8b 50 18          	mov    0x18(%rax),%rdx
  404452:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404456:	48 89 50 18          	mov    %rdx,0x18(%rax)
  40445a:	90                   	nop
  40445b:	5d                   	pop    %rbp
  40445c:	c3                   	retq   
  40445d:	90                   	nop
  40445e:	90                   	nop
  40445f:	90                   	nop

0000000000404460 <_ZNSt15_Deque_iteratorIxRxPxEC1Ev>:
  404460:	55                   	push   %rbp
  404461:	48 89 e5             	mov    %rsp,%rbp
  404464:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404468:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40446c:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
  404473:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404477:	48 c7 40 08 00 00 00 	movq   $0x0,0x8(%rax)
  40447e:	00 
  40447f:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404483:	48 c7 40 10 00 00 00 	movq   $0x0,0x10(%rax)
  40448a:	00 
  40448b:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40448f:	48 c7 40 18 00 00 00 	movq   $0x0,0x18(%rax)
  404496:	00 
  404497:	90                   	nop
  404498:	5d                   	pop    %rbp
  404499:	c3                   	retq   
  40449a:	90                   	nop
  40449b:	90                   	nop
  40449c:	90                   	nop
  40449d:	90                   	nop
  40449e:	90                   	nop
  40449f:	90                   	nop

00000000004044a0 <_ZNSt15__uniq_ptr_implINSt6thread6_StateESt14default_deleteIS1_EE10_M_deleterEv>:
  4044a0:	55                   	push   %rbp
  4044a1:	48 89 e5             	mov    %rsp,%rbp
  4044a4:	48 83 ec 20          	sub    $0x20,%rsp
  4044a8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4044ac:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4044b0:	48 89 c1             	mov    %rax,%rcx
  4044b3:	e8 98 18 00 00       	callq  405d50 <_ZSt3getILy1EJPNSt6thread6_StateESt14default_deleteIS1_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS9_>
  4044b8:	48 83 c4 20          	add    $0x20,%rsp
  4044bc:	5d                   	pop    %rbp
  4044bd:	c3                   	retq   
  4044be:	90                   	nop
  4044bf:	90                   	nop

00000000004044c0 <_ZNSt15__uniq_ptr_implINSt6thread6_StateESt14default_deleteIS1_EE6_M_ptrEv>:
  4044c0:	55                   	push   %rbp
  4044c1:	48 89 e5             	mov    %rsp,%rbp
  4044c4:	48 83 ec 20          	sub    $0x20,%rsp
  4044c8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4044cc:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4044d0:	48 89 c1             	mov    %rax,%rcx
  4044d3:	e8 58 18 00 00       	callq  405d30 <_ZSt3getILy0EJPNSt6thread6_StateESt14default_deleteIS1_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS9_>
  4044d8:	48 83 c4 20          	add    $0x20,%rsp
  4044dc:	5d                   	pop    %rbp
  4044dd:	c3                   	retq   
  4044de:	90                   	nop
  4044df:	90                   	nop

00000000004044e0 <_ZNSt15__uniq_ptr_implINSt6thread6_StateESt14default_deleteIS1_EEC1EPS1_>:
  4044e0:	55                   	push   %rbp
  4044e1:	48 89 e5             	mov    %rsp,%rbp
  4044e4:	48 83 ec 20          	sub    $0x20,%rsp
  4044e8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4044ec:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4044f0:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4044f4:	48 89 c1             	mov    %rax,%rcx
  4044f7:	e8 34 0c 00 00       	callq  405130 <_ZNSt5tupleIJPNSt6thread6_StateESt14default_deleteIS1_EEEC1IS2_S4_Lb1EEEv>
  4044fc:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404500:	e8 bb ff ff ff       	callq  4044c0 <_ZNSt15__uniq_ptr_implINSt6thread6_StateESt14default_deleteIS1_EE6_M_ptrEv>
  404505:	48 89 c2             	mov    %rax,%rdx
  404508:	48 8b 45 18          	mov    0x18(%rbp),%rax
  40450c:	48 89 02             	mov    %rax,(%rdx)
  40450f:	90                   	nop
  404510:	48 83 c4 20          	add    $0x20,%rsp
  404514:	5d                   	pop    %rbp
  404515:	c3                   	retq   
  404516:	90                   	nop
  404517:	90                   	nop
  404518:	90                   	nop
  404519:	90                   	nop
  40451a:	90                   	nop
  40451b:	90                   	nop
  40451c:	90                   	nop
  40451d:	90                   	nop
  40451e:	90                   	nop
  40451f:	90                   	nop

0000000000404520 <_ZNSt16allocator_traitsISaIPxEE10deallocateERS1_PS0_y>:
  404520:	55                   	push   %rbp
  404521:	48 89 e5             	mov    %rsp,%rbp
  404524:	48 83 ec 20          	sub    $0x20,%rsp
  404528:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40452c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404530:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  404534:	48 8b 55 20          	mov    0x20(%rbp),%rdx
  404538:	48 8b 45 18          	mov    0x18(%rbp),%rax
  40453c:	49 89 d0             	mov    %rdx,%r8
  40453f:	48 89 c2             	mov    %rax,%rdx
  404542:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404546:	e8 05 ec ff ff       	callq  403150 <_ZN9__gnu_cxx13new_allocatorIPxE10deallocateEPS1_y>
  40454b:	90                   	nop
  40454c:	48 83 c4 20          	add    $0x20,%rsp
  404550:	5d                   	pop    %rbp
  404551:	c3                   	retq   
  404552:	90                   	nop
  404553:	90                   	nop
  404554:	90                   	nop
  404555:	90                   	nop
  404556:	90                   	nop
  404557:	90                   	nop
  404558:	90                   	nop
  404559:	90                   	nop
  40455a:	90                   	nop
  40455b:	90                   	nop
  40455c:	90                   	nop
  40455d:	90                   	nop
  40455e:	90                   	nop
  40455f:	90                   	nop

0000000000404560 <_ZNSt16allocator_traitsISaIPxEE8allocateERS1_y>:
  404560:	55                   	push   %rbp
  404561:	48 89 e5             	mov    %rsp,%rbp
  404564:	48 83 ec 20          	sub    $0x20,%rsp
  404568:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40456c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404570:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404574:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  40457a:	48 89 c2             	mov    %rax,%rdx
  40457d:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404581:	e8 fa eb ff ff       	callq  403180 <_ZN9__gnu_cxx13new_allocatorIPxE8allocateEyPKv>
  404586:	48 83 c4 20          	add    $0x20,%rsp
  40458a:	5d                   	pop    %rbp
  40458b:	c3                   	retq   
  40458c:	90                   	nop
  40458d:	90                   	nop
  40458e:	90                   	nop
  40458f:	90                   	nop

0000000000404590 <_ZNSt16allocator_traitsISaISt6threadEE10deallocateERS1_PS0_y>:
  404590:	55                   	push   %rbp
  404591:	48 89 e5             	mov    %rsp,%rbp
  404594:	48 83 ec 20          	sub    $0x20,%rsp
  404598:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40459c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4045a0:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  4045a4:	48 8b 55 20          	mov    0x20(%rbp),%rdx
  4045a8:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4045ac:	49 89 d0             	mov    %rdx,%r8
  4045af:	48 89 c2             	mov    %rax,%rdx
  4045b2:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4045b6:	e8 35 ec ff ff       	callq  4031f0 <_ZN9__gnu_cxx13new_allocatorISt6threadE10deallocateEPS1_y>
  4045bb:	90                   	nop
  4045bc:	48 83 c4 20          	add    $0x20,%rsp
  4045c0:	5d                   	pop    %rbp
  4045c1:	c3                   	retq   
  4045c2:	90                   	nop
  4045c3:	90                   	nop
  4045c4:	90                   	nop
  4045c5:	90                   	nop
  4045c6:	90                   	nop
  4045c7:	90                   	nop
  4045c8:	90                   	nop
  4045c9:	90                   	nop
  4045ca:	90                   	nop
  4045cb:	90                   	nop
  4045cc:	90                   	nop
  4045cd:	90                   	nop
  4045ce:	90                   	nop
  4045cf:	90                   	nop

00000000004045d0 <_ZNSt16allocator_traitsISaISt6threadEE7destroyIS0_EEvRS1_PT_>:
  4045d0:	55                   	push   %rbp
  4045d1:	48 89 e5             	mov    %rsp,%rbp
  4045d4:	48 83 ec 20          	sub    $0x20,%rsp
  4045d8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4045dc:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4045e0:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4045e4:	48 89 c2             	mov    %rax,%rdx
  4045e7:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4045eb:	e8 30 ec ff ff       	callq  403220 <_ZN9__gnu_cxx13new_allocatorISt6threadE7destroyIS1_EEvPT_>
  4045f0:	90                   	nop
  4045f1:	48 83 c4 20          	add    $0x20,%rsp
  4045f5:	5d                   	pop    %rbp
  4045f6:	c3                   	retq   
  4045f7:	90                   	nop
  4045f8:	90                   	nop
  4045f9:	90                   	nop
  4045fa:	90                   	nop
  4045fb:	90                   	nop
  4045fc:	90                   	nop
  4045fd:	90                   	nop
  4045fe:	90                   	nop
  4045ff:	90                   	nop

0000000000404600 <_ZNSt16allocator_traitsISaISt6threadEE8allocateERS1_y>:
  404600:	55                   	push   %rbp
  404601:	48 89 e5             	mov    %rsp,%rbp
  404604:	48 83 ec 20          	sub    $0x20,%rsp
  404608:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40460c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404610:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404614:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  40461a:	48 89 c2             	mov    %rax,%rdx
  40461d:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404621:	e8 2a ec ff ff       	callq  403250 <_ZN9__gnu_cxx13new_allocatorISt6threadE8allocateEyPKv>
  404626:	48 83 c4 20          	add    $0x20,%rsp
  40462a:	5d                   	pop    %rbp
  40462b:	c3                   	retq   
  40462c:	90                   	nop
  40462d:	90                   	nop
  40462e:	90                   	nop
  40462f:	90                   	nop

0000000000404630 <_ZNSt16allocator_traitsISaISt6threadEE8max_sizeERKS1_>:
  404630:	55                   	push   %rbp
  404631:	48 89 e5             	mov    %rsp,%rbp
  404634:	48 83 ec 20          	sub    $0x20,%rsp
  404638:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40463c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404640:	e8 5b ee ff ff       	callq  4034a0 <_ZNK9__gnu_cxx13new_allocatorISt6threadE8max_sizeEv>
  404645:	48 83 c4 20          	add    $0x20,%rsp
  404649:	5d                   	pop    %rbp
  40464a:	c3                   	retq   
  40464b:	90                   	nop
  40464c:	90                   	nop
  40464d:	90                   	nop
  40464e:	90                   	nop
  40464f:	90                   	nop

0000000000404650 <_ZNSt16allocator_traitsISaISt6threadEE9constructIS0_JS0_EEEvRS1_PT_DpOT0_>:
  404650:	55                   	push   %rbp
  404651:	48 89 e5             	mov    %rsp,%rbp
  404654:	48 83 ec 20          	sub    $0x20,%rsp
  404658:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40465c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404660:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  404664:	48 8b 45 20          	mov    0x20(%rbp),%rax
  404668:	48 89 c1             	mov    %rax,%rcx
  40466b:	e8 70 18 00 00       	callq  405ee0 <_ZSt7forwardISt6threadEOT_RNSt16remove_referenceIS1_E4typeE>
  404670:	48 89 c2             	mov    %rax,%rdx
  404673:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404677:	49 89 d0             	mov    %rdx,%r8
  40467a:	48 89 c2             	mov    %rax,%rdx
  40467d:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404681:	e8 1a ec ff ff       	callq  4032a0 <_ZN9__gnu_cxx13new_allocatorISt6threadE9constructIS1_JS1_EEEvPT_DpOT0_>
  404686:	90                   	nop
  404687:	48 83 c4 20          	add    $0x20,%rsp
  40468b:	5d                   	pop    %rbp
  40468c:	c3                   	retq   
  40468d:	90                   	nop
  40468e:	90                   	nop
  40468f:	90                   	nop

0000000000404690 <_ZNSt16allocator_traitsISaIxEE10deallocateERS0_Pxy>:
  404690:	55                   	push   %rbp
  404691:	48 89 e5             	mov    %rsp,%rbp
  404694:	48 83 ec 20          	sub    $0x20,%rsp
  404698:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40469c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4046a0:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  4046a4:	48 8b 55 20          	mov    0x20(%rbp),%rdx
  4046a8:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4046ac:	49 89 d0             	mov    %rdx,%r8
  4046af:	48 89 c2             	mov    %rax,%rdx
  4046b2:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4046b6:	e8 55 ec ff ff       	callq  403310 <_ZN9__gnu_cxx13new_allocatorIxE10deallocateEPxy>
  4046bb:	90                   	nop
  4046bc:	48 83 c4 20          	add    $0x20,%rsp
  4046c0:	5d                   	pop    %rbp
  4046c1:	c3                   	retq   
  4046c2:	90                   	nop
  4046c3:	90                   	nop
  4046c4:	90                   	nop
  4046c5:	90                   	nop
  4046c6:	90                   	nop
  4046c7:	90                   	nop
  4046c8:	90                   	nop
  4046c9:	90                   	nop
  4046ca:	90                   	nop
  4046cb:	90                   	nop
  4046cc:	90                   	nop
  4046cd:	90                   	nop
  4046ce:	90                   	nop
  4046cf:	90                   	nop

00000000004046d0 <_ZNSt16allocator_traitsISaIxEE7destroyIxEEvRS0_PT_>:
  4046d0:	55                   	push   %rbp
  4046d1:	48 89 e5             	mov    %rsp,%rbp
  4046d4:	48 83 ec 20          	sub    $0x20,%rsp
  4046d8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4046dc:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4046e0:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4046e4:	48 89 c2             	mov    %rax,%rdx
  4046e7:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4046eb:	e8 50 ec ff ff       	callq  403340 <_ZN9__gnu_cxx13new_allocatorIxE7destroyIxEEvPT_>
  4046f0:	90                   	nop
  4046f1:	48 83 c4 20          	add    $0x20,%rsp
  4046f5:	5d                   	pop    %rbp
  4046f6:	c3                   	retq   
  4046f7:	90                   	nop
  4046f8:	90                   	nop
  4046f9:	90                   	nop
  4046fa:	90                   	nop
  4046fb:	90                   	nop
  4046fc:	90                   	nop
  4046fd:	90                   	nop
  4046fe:	90                   	nop
  4046ff:	90                   	nop

0000000000404700 <_ZNSt16allocator_traitsISaIxEE8allocateERS0_y>:
  404700:	55                   	push   %rbp
  404701:	48 89 e5             	mov    %rsp,%rbp
  404704:	48 83 ec 20          	sub    $0x20,%rsp
  404708:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40470c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404710:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404714:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  40471a:	48 89 c2             	mov    %rax,%rdx
  40471d:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404721:	e8 2a ec ff ff       	callq  403350 <_ZN9__gnu_cxx13new_allocatorIxE8allocateEyPKv>
  404726:	48 83 c4 20          	add    $0x20,%rsp
  40472a:	5d                   	pop    %rbp
  40472b:	c3                   	retq   
  40472c:	90                   	nop
  40472d:	90                   	nop
  40472e:	90                   	nop
  40472f:	90                   	nop

0000000000404730 <_ZNSt16allocator_traitsISaIxEE9constructIxJRKxEEEvRS0_PT_DpOT0_>:
  404730:	55                   	push   %rbp
  404731:	48 89 e5             	mov    %rsp,%rbp
  404734:	48 83 ec 20          	sub    $0x20,%rsp
  404738:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40473c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404740:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  404744:	48 8b 45 20          	mov    0x20(%rbp),%rax
  404748:	48 89 c1             	mov    %rax,%rcx
  40474b:	e8 70 17 00 00       	callq  405ec0 <_ZSt7forwardIRKxEOT_RNSt16remove_referenceIS2_E4typeE>
  404750:	48 89 c2             	mov    %rax,%rdx
  404753:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404757:	49 89 d0             	mov    %rdx,%r8
  40475a:	48 89 c2             	mov    %rax,%rdx
  40475d:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404761:	e8 3a ec ff ff       	callq  4033a0 <_ZN9__gnu_cxx13new_allocatorIxE9constructIxJRKxEEEvPT_DpOT0_>
  404766:	90                   	nop
  404767:	48 83 c4 20          	add    $0x20,%rsp
  40476b:	5d                   	pop    %rbp
  40476c:	c3                   	retq   
  40476d:	90                   	nop
  40476e:	90                   	nop
  40476f:	90                   	nop

0000000000404770 <_ZNSt20__copy_move_backwardILb0ELb1ESt26random_access_iterator_tagE13__copy_move_bIPxEEPT_PKS4_S7_S5_>:
  404770:	55                   	push   %rbp
  404771:	48 89 e5             	mov    %rsp,%rbp
  404774:	48 83 ec 30          	sub    $0x30,%rsp
  404778:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40477c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404780:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  404784:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404788:	48 2b 45 10          	sub    0x10(%rbp),%rax
  40478c:	48 c1 f8 03          	sar    $0x3,%rax
  404790:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  404794:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
  404799:	74 30                	je     4047cb <_ZNSt20__copy_move_backwardILb0ELb1ESt26random_access_iterator_tagE13__copy_move_bIPxEEPT_PKS4_S7_S5_+0x5b>
  40479b:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  40479f:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
  4047a6:	00 
  4047a7:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4047ab:	48 c1 e0 03          	shl    $0x3,%rax
  4047af:	48 f7 d8             	neg    %rax
  4047b2:	48 89 c1             	mov    %rax,%rcx
  4047b5:	48 8b 45 20          	mov    0x20(%rbp),%rax
  4047b9:	48 01 c8             	add    %rcx,%rax
  4047bc:	49 89 d0             	mov    %rdx,%r8
  4047bf:	48 8b 55 10          	mov    0x10(%rbp),%rdx
  4047c3:	48 89 c1             	mov    %rax,%rcx
  4047c6:	e8 05 e6 ff ff       	callq  402dd0 <memmove>
  4047cb:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  4047cf:	48 c1 e0 03          	shl    $0x3,%rax
  4047d3:	48 f7 d8             	neg    %rax
  4047d6:	48 89 c2             	mov    %rax,%rdx
  4047d9:	48 8b 45 20          	mov    0x20(%rbp),%rax
  4047dd:	48 01 d0             	add    %rdx,%rax
  4047e0:	48 83 c4 30          	add    $0x30,%rsp
  4047e4:	5d                   	pop    %rbp
  4047e5:	c3                   	retq   
  4047e6:	90                   	nop
  4047e7:	90                   	nop
  4047e8:	90                   	nop
  4047e9:	90                   	nop
  4047ea:	90                   	nop
  4047eb:	90                   	nop
  4047ec:	90                   	nop
  4047ed:	90                   	nop
  4047ee:	90                   	nop
  4047ef:	90                   	nop

00000000004047f0 <_ZNSt20__uninitialized_copyILb0EE13__uninit_copyISt13move_iteratorIPSt6threadES4_EET0_T_S7_S6_>:
  4047f0:	55                   	push   %rbp
  4047f1:	53                   	push   %rbx
  4047f2:	48 83 ec 38          	sub    $0x38,%rsp
  4047f6:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  4047fd:	00 
  4047fe:	48 89 4d d0          	mov    %rcx,-0x30(%rbp)
  404802:	48 89 55 d8          	mov    %rdx,-0x28(%rbp)
  404806:	4c 89 45 e0          	mov    %r8,-0x20(%rbp)
  40480a:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
  40480e:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
  404812:	48 8d 45 d8          	lea    -0x28(%rbp),%rax
  404816:	48 89 c2             	mov    %rax,%rdx
  404819:	48 8d 4d d0          	lea    -0x30(%rbp),%rcx
  40481d:	e8 be 18 00 00       	callq  4060e0 <_ZStneIPSt6threadEbRKSt13move_iteratorIT_ES6_>
  404822:	84 c0                	test   %al,%al
  404824:	74 33                	je     404859 <_ZNSt20__uninitialized_copyILb0EE13__uninit_copyISt13move_iteratorIPSt6threadES4_EET0_T_S7_S6_+0x69>
  404826:	48 8d 4d d0          	lea    -0x30(%rbp),%rcx
  40482a:	e8 c1 ed ff ff       	callq  4035f0 <_ZNKSt13move_iteratorIPSt6threadEdeEv>
  40482f:	48 89 c3             	mov    %rax,%rbx
  404832:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  404836:	48 89 c1             	mov    %rax,%rcx
  404839:	e8 12 11 00 00       	callq  405950 <_ZSt11__addressofISt6threadEPT_RS1_>
  40483e:	48 89 da             	mov    %rbx,%rdx
  404841:	48 89 c1             	mov    %rax,%rcx
  404844:	e8 b7 10 00 00       	callq  405900 <_ZSt10_ConstructISt6threadJS0_EEvPT_DpOT0_>
  404849:	48 8d 4d d0          	lea    -0x30(%rbp),%rcx
  40484d:	e8 ee fa ff ff       	callq  404340 <_ZNSt13move_iteratorIPSt6threadEppEv>
  404852:	48 83 45 a8 08       	addq   $0x8,-0x58(%rbp)
  404857:	eb b9                	jmp    404812 <_ZNSt20__uninitialized_copyILb0EE13__uninit_copyISt13move_iteratorIPSt6threadES4_EET0_T_S7_S6_+0x22>
  404859:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  40485d:	eb 30                	jmp    40488f <_ZNSt20__uninitialized_copyILb0EE13__uninit_copyISt13move_iteratorIPSt6threadES4_EET0_T_S7_S6_+0x9f>
  40485f:	48 89 c1             	mov    %rax,%rcx
  404862:	e8 01 d0 ff ff       	callq  401868 <__cxa_begin_catch>
  404867:	48 8b 55 a8          	mov    -0x58(%rbp),%rdx
  40486b:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
  40486f:	48 89 c1             	mov    %rax,%rcx
  404872:	e8 99 16 00 00       	callq  405f10 <_ZSt8_DestroyIPSt6threadEvT_S2_>
  404877:	e8 dc cf ff ff       	callq  401858 <__cxa_rethrow>
  40487c:	48 89 c3             	mov    %rax,%rbx
  40487f:	e8 dc cf ff ff       	callq  401860 <__cxa_end_catch>
  404884:	48 89 d8             	mov    %rbx,%rax
  404887:	48 89 c1             	mov    %rax,%rcx
  40488a:	e8 d1 e4 ff ff       	callq  402d60 <_Unwind_Resume>
  40488f:	48 83 c4 38          	add    $0x38,%rsp
  404893:	5b                   	pop    %rbx
  404894:	5d                   	pop    %rbp
  404895:	c3                   	retq   
  404896:	90                   	nop
  404897:	90                   	nop
  404898:	90                   	nop
  404899:	90                   	nop
  40489a:	90                   	nop
  40489b:	90                   	nop
  40489c:	90                   	nop
  40489d:	90                   	nop
  40489e:	90                   	nop
  40489f:	90                   	nop

00000000004048a0 <_ZNSt4pairIxbEC1IRxbLb1EEEOT_OT0_>:
  4048a0:	55                   	push   %rbp
  4048a1:	48 89 e5             	mov    %rsp,%rbp
  4048a4:	48 83 ec 20          	sub    $0x20,%rsp
  4048a8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4048ac:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4048b0:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  4048b4:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4048b8:	48 89 c1             	mov    %rax,%rcx
  4048bb:	e8 10 16 00 00       	callq  405ed0 <_ZSt7forwardIRxEOT_RNSt16remove_referenceIS1_E4typeE>
  4048c0:	48 8b 10             	mov    (%rax),%rdx
  4048c3:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4048c7:	48 89 10             	mov    %rdx,(%rax)
  4048ca:	48 8b 45 20          	mov    0x20(%rbp),%rax
  4048ce:	48 89 c1             	mov    %rax,%rcx
  4048d1:	e8 1a 16 00 00       	callq  405ef0 <_ZSt7forwardIbEOT_RNSt16remove_referenceIS0_E4typeE>
  4048d6:	0f b6 00             	movzbl (%rax),%eax
  4048d9:	48 8b 55 10          	mov    0x10(%rbp),%rdx
  4048dd:	88 42 08             	mov    %al,0x8(%rdx)
  4048e0:	90                   	nop
  4048e1:	48 83 c4 20          	add    $0x20,%rsp
  4048e5:	5d                   	pop    %rbp
  4048e6:	c3                   	retq   
  4048e7:	90                   	nop
  4048e8:	90                   	nop
  4048e9:	90                   	nop
  4048ea:	90                   	nop
  4048eb:	90                   	nop
  4048ec:	90                   	nop
  4048ed:	90                   	nop
  4048ee:	90                   	nop
  4048ef:	90                   	nop

00000000004048f0 <_ZNSt4pairIxbEC1IxbLb1EEEOT_OT0_>:
  4048f0:	55                   	push   %rbp
  4048f1:	48 89 e5             	mov    %rsp,%rbp
  4048f4:	48 83 ec 20          	sub    $0x20,%rsp
  4048f8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4048fc:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404900:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  404904:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404908:	48 89 c1             	mov    %rax,%rcx
  40490b:	e8 f0 15 00 00       	callq  405f00 <_ZSt7forwardIxEOT_RNSt16remove_referenceIS0_E4typeE>
  404910:	48 8b 10             	mov    (%rax),%rdx
  404913:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404917:	48 89 10             	mov    %rdx,(%rax)
  40491a:	48 8b 45 20          	mov    0x20(%rbp),%rax
  40491e:	48 89 c1             	mov    %rax,%rcx
  404921:	e8 ca 15 00 00       	callq  405ef0 <_ZSt7forwardIbEOT_RNSt16remove_referenceIS0_E4typeE>
  404926:	0f b6 00             	movzbl (%rax),%eax
  404929:	48 8b 55 10          	mov    0x10(%rbp),%rdx
  40492d:	88 42 08             	mov    %al,0x8(%rdx)
  404930:	90                   	nop
  404931:	48 83 c4 20          	add    $0x20,%rsp
  404935:	5d                   	pop    %rbp
  404936:	c3                   	retq   
  404937:	90                   	nop
  404938:	90                   	nop
  404939:	90                   	nop
  40493a:	90                   	nop
  40493b:	90                   	nop
  40493c:	90                   	nop
  40493d:	90                   	nop
  40493e:	90                   	nop
  40493f:	90                   	nop

0000000000404940 <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EEC1Ev>:
  404940:	55                   	push   %rbp
  404941:	57                   	push   %rdi
  404942:	56                   	push   %rsi
  404943:	53                   	push   %rbx
  404944:	48 83 ec 28          	sub    $0x28,%rsp
  404948:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  40494f:	00 
  404950:	48 89 4d d0          	mov    %rcx,-0x30(%rbp)
  404954:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
  404958:	bb ff 0f 00 00       	mov    $0xfff,%ebx
  40495d:	48 89 f7             	mov    %rsi,%rdi
  404960:	48 85 db             	test   %rbx,%rbx
  404963:	78 55                	js     4049ba <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EEC1Ev+0x7a>
  404965:	48 89 f9             	mov    %rdi,%rcx
  404968:	e8 23 07 00 00       	callq  405090 <_ZNSt5queueIxSt5dequeIxSaIxEEEC1IS2_vEEv>
  40496d:	48 83 c7 50          	add    $0x50,%rdi
  404971:	48 83 eb 01          	sub    $0x1,%rbx
  404975:	eb e9                	jmp    404960 <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EEC1Ev+0x20>
  404977:	48 89 c7             	mov    %rax,%rdi
  40497a:	48 85 f6             	test   %rsi,%rsi
  40497d:	74 30                	je     4049af <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EEC1Ev+0x6f>
  40497f:	b8 ff 0f 00 00       	mov    $0xfff,%eax
  404984:	48 29 d8             	sub    %rbx,%rax
  404987:	48 89 c2             	mov    %rax,%rdx
  40498a:	48 89 d0             	mov    %rdx,%rax
  40498d:	48 c1 e0 02          	shl    $0x2,%rax
  404991:	48 01 d0             	add    %rdx,%rax
  404994:	48 c1 e0 04          	shl    $0x4,%rax
  404998:	48 8d 1c 06          	lea    (%rsi,%rax,1),%rbx
  40499c:	48 39 f3             	cmp    %rsi,%rbx
  40499f:	74 0e                	je     4049af <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EEC1Ev+0x6f>
  4049a1:	48 83 eb 50          	sub    $0x50,%rbx
  4049a5:	48 89 d9             	mov    %rbx,%rcx
  4049a8:	e8 03 07 00 00       	callq  4050b0 <_ZNSt5queueIxSt5dequeIxSaIxEEED1Ev>
  4049ad:	eb ed                	jmp    40499c <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EEC1Ev+0x5c>
  4049af:	48 89 f8             	mov    %rdi,%rax
  4049b2:	48 89 c1             	mov    %rax,%rcx
  4049b5:	e8 a6 e3 ff ff       	callq  402d60 <_Unwind_Resume>
  4049ba:	90                   	nop
  4049bb:	48 83 c4 28          	add    $0x28,%rsp
  4049bf:	5b                   	pop    %rbx
  4049c0:	5e                   	pop    %rsi
  4049c1:	5f                   	pop    %rdi
  4049c2:	5d                   	pop    %rbp
  4049c3:	c3                   	retq   
  4049c4:	90                   	nop
  4049c5:	90                   	nop
  4049c6:	90                   	nop
  4049c7:	90                   	nop
  4049c8:	90                   	nop
  4049c9:	90                   	nop
  4049ca:	90                   	nop
  4049cb:	90                   	nop
  4049cc:	90                   	nop
  4049cd:	90                   	nop
  4049ce:	90                   	nop
  4049cf:	90                   	nop

00000000004049d0 <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EED1Ev>:
  4049d0:	55                   	push   %rbp
  4049d1:	53                   	push   %rbx
  4049d2:	48 83 ec 28          	sub    $0x28,%rsp
  4049d6:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  4049dd:	00 
  4049de:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  4049e2:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  4049e6:	48 85 c0             	test   %rax,%rax
  4049e9:	74 22                	je     404a0d <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EED1Ev+0x3d>
  4049eb:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  4049ef:	48 8d 98 00 00 05 00 	lea    0x50000(%rax),%rbx
  4049f6:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  4049fa:	48 39 c3             	cmp    %rax,%rbx
  4049fd:	74 0e                	je     404a0d <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EED1Ev+0x3d>
  4049ff:	48 83 eb 50          	sub    $0x50,%rbx
  404a03:	48 89 d9             	mov    %rbx,%rcx
  404a06:	e8 a5 06 00 00       	callq  4050b0 <_ZNSt5queueIxSt5dequeIxSaIxEEED1Ev>
  404a0b:	eb e9                	jmp    4049f6 <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EED1Ev+0x26>
  404a0d:	90                   	nop
  404a0e:	48 83 c4 28          	add    $0x28,%rsp
  404a12:	5b                   	pop    %rbx
  404a13:	5d                   	pop    %rbp
  404a14:	c3                   	retq   
  404a15:	90                   	nop
  404a16:	90                   	nop
  404a17:	90                   	nop
  404a18:	90                   	nop
  404a19:	90                   	nop
  404a1a:	90                   	nop
  404a1b:	90                   	nop
  404a1c:	90                   	nop
  404a1d:	90                   	nop
  404a1e:	90                   	nop
  404a1f:	90                   	nop

0000000000404a20 <_ZNSt5arrayISt5queueIxSt5dequeIxSaIxEEELy4096EEixEy>:
  404a20:	55                   	push   %rbp
  404a21:	48 89 e5             	mov    %rsp,%rbp
  404a24:	48 83 ec 20          	sub    $0x20,%rsp
  404a28:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404a2c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404a30:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404a34:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  404a38:	48 89 c1             	mov    %rax,%rcx
  404a3b:	e8 20 f9 ff ff       	callq  404360 <_ZNSt14__array_traitsISt5queueIxSt5dequeIxSaIxEEELy4096EE6_S_refERA4096_KS4_y>
  404a40:	48 83 c4 20          	add    $0x20,%rsp
  404a44:	5d                   	pop    %rbp
  404a45:	c3                   	retq   
  404a46:	90                   	nop
  404a47:	90                   	nop
  404a48:	90                   	nop
  404a49:	90                   	nop
  404a4a:	90                   	nop
  404a4b:	90                   	nop
  404a4c:	90                   	nop
  404a4d:	90                   	nop
  404a4e:	90                   	nop
  404a4f:	90                   	nop

0000000000404a50 <_ZNSt5dequeIxSaIxEE15_M_destroy_dataESt15_Deque_iteratorIxRxPxES5_RKS0_>:
  404a50:	55                   	push   %rbp
  404a51:	48 89 e5             	mov    %rsp,%rbp
  404a54:	48 83 ec 40          	sub    $0x40,%rsp
  404a58:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404a5c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404a60:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  404a64:	4c 89 4d 28          	mov    %r9,0x28(%rbp)
  404a68:	90                   	nop
  404a69:	48 83 c4 40          	add    $0x40,%rsp
  404a6d:	5d                   	pop    %rbp
  404a6e:	c3                   	retq   
  404a6f:	90                   	nop

0000000000404a70 <_ZNSt5dequeIxSaIxEE16_M_pop_front_auxEv>:
  404a70:	55                   	push   %rbp
  404a71:	53                   	push   %rbx
  404a72:	48 83 ec 28          	sub    $0x28,%rsp
  404a76:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  404a7d:	00 
  404a7e:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  404a82:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404a86:	48 8b 58 10          	mov    0x10(%rax),%rbx
  404a8a:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404a8e:	48 89 c1             	mov    %rax,%rcx
  404a91:	e8 9a f3 ff ff       	callq  403e30 <_ZNSt11_Deque_baseIxSaIxEE19_M_get_Tp_allocatorEv>
  404a96:	48 89 da             	mov    %rbx,%rdx
  404a99:	48 89 c1             	mov    %rax,%rcx
  404a9c:	e8 2f fc ff ff       	callq  4046d0 <_ZNSt16allocator_traitsISaIxEE7destroyIxEEvRS0_PT_>
  404aa1:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404aa5:	48 8b 55 c0          	mov    -0x40(%rbp),%rdx
  404aa9:	48 8b 52 18          	mov    0x18(%rdx),%rdx
  404aad:	48 89 c1             	mov    %rax,%rcx
  404ab0:	e8 3b f3 ff ff       	callq  403df0 <_ZNSt11_Deque_baseIxSaIxEE18_M_deallocate_nodeEPx>
  404ab5:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404ab9:	48 83 c0 10          	add    $0x10,%rax
  404abd:	48 8b 55 c0          	mov    -0x40(%rbp),%rdx
  404ac1:	48 8b 52 28          	mov    0x28(%rdx),%rdx
  404ac5:	48 83 c2 08          	add    $0x8,%rdx
  404ac9:	48 89 c1             	mov    %rax,%rcx
  404acc:	e8 bf f8 ff ff       	callq  404390 <_ZNSt15_Deque_iteratorIxRxPxE11_M_set_nodeEPS1_>
  404ad1:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404ad5:	48 8b 50 18          	mov    0x18(%rax),%rdx
  404ad9:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404add:	48 89 50 10          	mov    %rdx,0x10(%rax)
  404ae1:	90                   	nop
  404ae2:	48 83 c4 28          	add    $0x28,%rsp
  404ae6:	5b                   	pop    %rbx
  404ae7:	5d                   	pop    %rbp
  404ae8:	c3                   	retq   
  404ae9:	90                   	nop
  404aea:	90                   	nop
  404aeb:	90                   	nop
  404aec:	90                   	nop
  404aed:	90                   	nop
  404aee:	90                   	nop
  404aef:	90                   	nop

0000000000404af0 <_ZNSt5dequeIxSaIxEE16_M_push_back_auxIJRKxEEEvDpOT_>:
  404af0:	55                   	push   %rbp
  404af1:	53                   	push   %rbx
  404af2:	48 83 ec 28          	sub    $0x28,%rsp
  404af6:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  404afd:	00 
  404afe:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  404b02:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  404b06:	ba 01 00 00 00       	mov    $0x1,%edx
  404b0b:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  404b0f:	e8 9c 02 00 00       	callq  404db0 <_ZNSt5dequeIxSaIxEE22_M_reserve_map_at_backEy>
  404b14:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404b18:	48 8b 55 c0          	mov    -0x40(%rbp),%rdx
  404b1c:	48 8b 52 48          	mov    0x48(%rdx),%rdx
  404b20:	48 8d 5a 08          	lea    0x8(%rdx),%rbx
  404b24:	48 89 c1             	mov    %rax,%rcx
  404b27:	e8 44 f0 ff ff       	callq  403b70 <_ZNSt11_Deque_baseIxSaIxEE16_M_allocate_nodeEv>
  404b2c:	48 89 03             	mov    %rax,(%rbx)
  404b2f:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  404b33:	48 89 c1             	mov    %rax,%rcx
  404b36:	e8 85 13 00 00       	callq  405ec0 <_ZSt7forwardIRKxEOT_RNSt16remove_referenceIS2_E4typeE>
  404b3b:	48 89 c1             	mov    %rax,%rcx
  404b3e:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404b42:	48 8b 50 30          	mov    0x30(%rax),%rdx
  404b46:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404b4a:	49 89 c8             	mov    %rcx,%r8
  404b4d:	48 89 c1             	mov    %rax,%rcx
  404b50:	e8 db fb ff ff       	callq  404730 <_ZNSt16allocator_traitsISaIxEE9constructIxJRKxEEEvRS0_PT_DpOT0_>
  404b55:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404b59:	48 83 c0 30          	add    $0x30,%rax
  404b5d:	48 8b 55 c0          	mov    -0x40(%rbp),%rdx
  404b61:	48 8b 52 48          	mov    0x48(%rdx),%rdx
  404b65:	48 83 c2 08          	add    $0x8,%rdx
  404b69:	48 89 c1             	mov    %rax,%rcx
  404b6c:	e8 1f f8 ff ff       	callq  404390 <_ZNSt15_Deque_iteratorIxRxPxE11_M_set_nodeEPS1_>
  404b71:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404b75:	48 8b 50 38          	mov    0x38(%rax),%rdx
  404b79:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404b7d:	48 89 50 30          	mov    %rdx,0x30(%rax)
  404b81:	90                   	nop
  404b82:	48 83 c4 28          	add    $0x28,%rsp
  404b86:	5b                   	pop    %rbx
  404b87:	5d                   	pop    %rbp
  404b88:	c3                   	retq   
  404b89:	90                   	nop
  404b8a:	90                   	nop
  404b8b:	90                   	nop
  404b8c:	90                   	nop
  404b8d:	90                   	nop
  404b8e:	90                   	nop
  404b8f:	90                   	nop

0000000000404b90 <_ZNSt5dequeIxSaIxEE17_M_reallocate_mapEyb>:
  404b90:	55                   	push   %rbp
  404b91:	53                   	push   %rbx
  404b92:	48 83 ec 58          	sub    $0x58,%rsp
  404b96:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  404b9d:	00 
  404b9e:	48 89 4d f0          	mov    %rcx,-0x10(%rbp)
  404ba2:	48 89 55 f8          	mov    %rdx,-0x8(%rbp)
  404ba6:	44 89 c0             	mov    %r8d,%eax
  404ba9:	88 45 00             	mov    %al,0x0(%rbp)
  404bac:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404bb0:	48 8b 50 48          	mov    0x48(%rax),%rdx
  404bb4:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404bb8:	48 8b 40 28          	mov    0x28(%rax),%rax
  404bbc:	48 29 c2             	sub    %rax,%rdx
  404bbf:	48 89 d0             	mov    %rdx,%rax
  404bc2:	48 c1 f8 03          	sar    $0x3,%rax
  404bc6:	48 83 c0 01          	add    $0x1,%rax
  404bca:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
  404bce:	48 8b 55 f8          	mov    -0x8(%rbp),%rdx
  404bd2:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404bd6:	48 01 d0             	add    %rdx,%rax
  404bd9:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
  404bdd:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404be1:	48 8b 50 08          	mov    0x8(%rax),%rdx
  404be5:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
  404be9:	48 01 c0             	add    %rax,%rax
  404bec:	48 39 c2             	cmp    %rax,%rdx
  404bef:	0f 86 ab 00 00 00    	jbe    404ca0 <_ZNSt5dequeIxSaIxEE17_M_reallocate_mapEyb+0x110>
  404bf5:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404bf9:	48 8b 10             	mov    (%rax),%rdx
  404bfc:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404c00:	48 8b 40 08          	mov    0x8(%rax),%rax
  404c04:	48 2b 45 b8          	sub    -0x48(%rbp),%rax
  404c08:	48 d1 e8             	shr    %rax
  404c0b:	48 8d 0c c5 00 00 00 	lea    0x0(,%rax,8),%rcx
  404c12:	00 
  404c13:	80 7d 00 00          	cmpb   $0x0,0x0(%rbp)
  404c17:	74 0a                	je     404c23 <_ZNSt5dequeIxSaIxEE17_M_reallocate_mapEyb+0x93>
  404c19:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  404c1d:	48 c1 e0 03          	shl    $0x3,%rax
  404c21:	eb 05                	jmp    404c28 <_ZNSt5dequeIxSaIxEE17_M_reallocate_mapEyb+0x98>
  404c23:	b8 00 00 00 00       	mov    $0x0,%eax
  404c28:	48 01 c8             	add    %rcx,%rax
  404c2b:	48 01 d0             	add    %rdx,%rax
  404c2e:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
  404c32:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404c36:	48 8b 40 28          	mov    0x28(%rax),%rax
  404c3a:	48 39 45 c8          	cmp    %rax,-0x38(%rbp)
  404c3e:	73 28                	jae    404c68 <_ZNSt5dequeIxSaIxEE17_M_reallocate_mapEyb+0xd8>
  404c40:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404c44:	48 8b 40 48          	mov    0x48(%rax),%rax
  404c48:	48 8d 50 08          	lea    0x8(%rax),%rdx
  404c4c:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404c50:	48 8b 40 28          	mov    0x28(%rax),%rax
  404c54:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
  404c58:	49 89 c8             	mov    %rcx,%r8
  404c5b:	48 89 c1             	mov    %rax,%rcx
  404c5e:	e8 3d 11 00 00       	callq  405da0 <_ZSt4copyIPPxS1_ET0_T_S3_S2_>
  404c63:	e9 04 01 00 00       	jmpq   404d6c <_ZNSt5dequeIxSaIxEE17_M_reallocate_mapEyb+0x1dc>
  404c68:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  404c6c:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
  404c73:	00 
  404c74:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  404c78:	48 8d 0c 02          	lea    (%rdx,%rax,1),%rcx
  404c7c:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404c80:	48 8b 40 48          	mov    0x48(%rax),%rax
  404c84:	48 8d 50 08          	lea    0x8(%rax),%rdx
  404c88:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404c8c:	48 8b 40 28          	mov    0x28(%rax),%rax
  404c90:	49 89 c8             	mov    %rcx,%r8
  404c93:	48 89 c1             	mov    %rax,%rcx
  404c96:	e8 b5 0d 00 00       	callq  405a50 <_ZSt13copy_backwardIPPxS1_ET0_T_S3_S2_>
  404c9b:	e9 cc 00 00 00       	jmpq   404d6c <_ZNSt5dequeIxSaIxEE17_M_reallocate_mapEyb+0x1dc>
  404ca0:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404ca4:	48 8b 58 08          	mov    0x8(%rax),%rbx
  404ca8:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404cac:	48 8d 48 08          	lea    0x8(%rax),%rcx
  404cb0:	48 8d 45 f8          	lea    -0x8(%rbp),%rax
  404cb4:	48 89 c2             	mov    %rax,%rdx
  404cb7:	e8 b4 10 00 00       	callq  405d70 <_ZSt3maxIyERKT_S2_S2_>
  404cbc:	48 8b 00             	mov    (%rax),%rax
  404cbf:	48 01 d8             	add    %rbx,%rax
  404cc2:	48 83 c0 02          	add    $0x2,%rax
  404cc6:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
  404cca:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404cce:	48 8b 55 b0          	mov    -0x50(%rbp),%rdx
  404cd2:	48 89 c1             	mov    %rax,%rcx
  404cd5:	e8 96 ed ff ff       	callq  403a70 <_ZNSt11_Deque_baseIxSaIxEE15_M_allocate_mapEy>
  404cda:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
  404cde:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
  404ce2:	48 2b 45 b8          	sub    -0x48(%rbp),%rax
  404ce6:	48 d1 e8             	shr    %rax
  404ce9:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
  404cf0:	00 
  404cf1:	80 7d 00 00          	cmpb   $0x0,0x0(%rbp)
  404cf5:	74 0a                	je     404d01 <_ZNSt5dequeIxSaIxEE17_M_reallocate_mapEyb+0x171>
  404cf7:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  404cfb:	48 c1 e0 03          	shl    $0x3,%rax
  404cff:	eb 05                	jmp    404d06 <_ZNSt5dequeIxSaIxEE17_M_reallocate_mapEyb+0x176>
  404d01:	b8 00 00 00 00       	mov    $0x0,%eax
  404d06:	48 01 c2             	add    %rax,%rdx
  404d09:	48 8b 45 a8          	mov    -0x58(%rbp),%rax
  404d0d:	48 01 d0             	add    %rdx,%rax
  404d10:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
  404d14:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404d18:	48 8b 40 48          	mov    0x48(%rax),%rax
  404d1c:	48 8d 50 08          	lea    0x8(%rax),%rdx
  404d20:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404d24:	48 8b 40 28          	mov    0x28(%rax),%rax
  404d28:	48 8b 4d c8          	mov    -0x38(%rbp),%rcx
  404d2c:	49 89 c8             	mov    %rcx,%r8
  404d2f:	48 89 c1             	mov    %rax,%rcx
  404d32:	e8 69 10 00 00       	callq  405da0 <_ZSt4copyIPPxS1_ET0_T_S3_S2_>
  404d37:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404d3b:	48 8b 55 f0          	mov    -0x10(%rbp),%rdx
  404d3f:	48 8b 4a 08          	mov    0x8(%rdx),%rcx
  404d43:	48 8b 55 f0          	mov    -0x10(%rbp),%rdx
  404d47:	48 8b 12             	mov    (%rdx),%rdx
  404d4a:	49 89 c8             	mov    %rcx,%r8
  404d4d:	48 89 c1             	mov    %rax,%rcx
  404d50:	e8 9b ee ff ff       	callq  403bf0 <_ZNSt11_Deque_baseIxSaIxEE17_M_deallocate_mapEPPxy>
  404d55:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404d59:	48 8b 55 a8          	mov    -0x58(%rbp),%rdx
  404d5d:	48 89 10             	mov    %rdx,(%rax)
  404d60:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404d64:	48 8b 55 b0          	mov    -0x50(%rbp),%rdx
  404d68:	48 89 50 08          	mov    %rdx,0x8(%rax)
  404d6c:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404d70:	48 83 c0 10          	add    $0x10,%rax
  404d74:	48 8b 55 c8          	mov    -0x38(%rbp),%rdx
  404d78:	48 89 c1             	mov    %rax,%rcx
  404d7b:	e8 10 f6 ff ff       	callq  404390 <_ZNSt15_Deque_iteratorIxRxPxE11_M_set_nodeEPS1_>
  404d80:	48 8b 45 f0          	mov    -0x10(%rbp),%rax
  404d84:	48 83 c0 30          	add    $0x30,%rax
  404d88:	48 8b 55 c0          	mov    -0x40(%rbp),%rdx
  404d8c:	48 c1 e2 03          	shl    $0x3,%rdx
  404d90:	48 8d 4a f8          	lea    -0x8(%rdx),%rcx
  404d94:	48 8b 55 c8          	mov    -0x38(%rbp),%rdx
  404d98:	48 01 ca             	add    %rcx,%rdx
  404d9b:	48 89 c1             	mov    %rax,%rcx
  404d9e:	e8 ed f5 ff ff       	callq  404390 <_ZNSt15_Deque_iteratorIxRxPxE11_M_set_nodeEPS1_>
  404da3:	90                   	nop
  404da4:	48 83 c4 58          	add    $0x58,%rsp
  404da8:	5b                   	pop    %rbx
  404da9:	5d                   	pop    %rbp
  404daa:	c3                   	retq   
  404dab:	90                   	nop
  404dac:	90                   	nop
  404dad:	90                   	nop
  404dae:	90                   	nop
  404daf:	90                   	nop

0000000000404db0 <_ZNSt5dequeIxSaIxEE22_M_reserve_map_at_backEy>:
  404db0:	55                   	push   %rbp
  404db1:	48 89 e5             	mov    %rsp,%rbp
  404db4:	48 83 ec 20          	sub    $0x20,%rsp
  404db8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404dbc:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404dc0:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404dc4:	48 8d 50 01          	lea    0x1(%rax),%rdx
  404dc8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404dcc:	48 8b 48 08          	mov    0x8(%rax),%rcx
  404dd0:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404dd4:	4c 8b 40 48          	mov    0x48(%rax),%r8
  404dd8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404ddc:	48 8b 00             	mov    (%rax),%rax
  404ddf:	49 29 c0             	sub    %rax,%r8
  404de2:	4c 89 c0             	mov    %r8,%rax
  404de5:	48 c1 f8 03          	sar    $0x3,%rax
  404de9:	48 29 c1             	sub    %rax,%rcx
  404dec:	48 89 c8             	mov    %rcx,%rax
  404def:	48 39 c2             	cmp    %rax,%rdx
  404df2:	76 16                	jbe    404e0a <_ZNSt5dequeIxSaIxEE22_M_reserve_map_at_backEy+0x5a>
  404df4:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404df8:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  404dfe:	48 89 c2             	mov    %rax,%rdx
  404e01:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404e05:	e8 86 fd ff ff       	callq  404b90 <_ZNSt5dequeIxSaIxEE17_M_reallocate_mapEyb>
  404e0a:	90                   	nop
  404e0b:	48 83 c4 20          	add    $0x20,%rsp
  404e0f:	5d                   	pop    %rbp
  404e10:	c3                   	retq   
  404e11:	90                   	nop
  404e12:	90                   	nop
  404e13:	90                   	nop
  404e14:	90                   	nop
  404e15:	90                   	nop
  404e16:	90                   	nop
  404e17:	90                   	nop
  404e18:	90                   	nop
  404e19:	90                   	nop
  404e1a:	90                   	nop
  404e1b:	90                   	nop
  404e1c:	90                   	nop
  404e1d:	90                   	nop
  404e1e:	90                   	nop
  404e1f:	90                   	nop

0000000000404e20 <_ZNSt5dequeIxSaIxEE3endEv>:
  404e20:	55                   	push   %rbp
  404e21:	48 89 e5             	mov    %rsp,%rbp
  404e24:	48 83 ec 20          	sub    $0x20,%rsp
  404e28:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404e2c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404e30:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404e34:	48 83 c0 30          	add    $0x30,%rax
  404e38:	48 89 c2             	mov    %rax,%rdx
  404e3b:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404e3f:	e8 cc f5 ff ff       	callq  404410 <_ZNSt15_Deque_iteratorIxRxPxEC1ERKS2_>
  404e44:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404e48:	48 83 c4 20          	add    $0x20,%rsp
  404e4c:	5d                   	pop    %rbp
  404e4d:	c3                   	retq   
  404e4e:	90                   	nop
  404e4f:	90                   	nop

0000000000404e50 <_ZNSt5dequeIxSaIxEE5beginEv>:
  404e50:	55                   	push   %rbp
  404e51:	48 89 e5             	mov    %rsp,%rbp
  404e54:	48 83 ec 20          	sub    $0x20,%rsp
  404e58:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404e5c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404e60:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404e64:	48 83 c0 10          	add    $0x10,%rax
  404e68:	48 89 c2             	mov    %rax,%rdx
  404e6b:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404e6f:	e8 9c f5 ff ff       	callq  404410 <_ZNSt15_Deque_iteratorIxRxPxEC1ERKS2_>
  404e74:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404e78:	48 83 c4 20          	add    $0x20,%rsp
  404e7c:	5d                   	pop    %rbp
  404e7d:	c3                   	retq   
  404e7e:	90                   	nop
  404e7f:	90                   	nop

0000000000404e80 <_ZNSt5dequeIxSaIxEE5frontEv>:
  404e80:	55                   	push   %rbp
  404e81:	48 89 e5             	mov    %rsp,%rbp
  404e84:	48 83 ec 40          	sub    $0x40,%rsp
  404e88:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404e8c:	48 8d 45 e0          	lea    -0x20(%rbp),%rax
  404e90:	48 8b 55 10          	mov    0x10(%rbp),%rdx
  404e94:	48 89 c1             	mov    %rax,%rcx
  404e97:	e8 b4 ff ff ff       	callq  404e50 <_ZNSt5dequeIxSaIxEE5beginEv>
  404e9c:	48 8d 45 e0          	lea    -0x20(%rbp),%rax
  404ea0:	48 89 c1             	mov    %rax,%rcx
  404ea3:	e8 a8 e7 ff ff       	callq  403650 <_ZNKSt15_Deque_iteratorIxRxPxEdeEv>
  404ea8:	90                   	nop
  404ea9:	48 83 c4 40          	add    $0x40,%rsp
  404ead:	5d                   	pop    %rbp
  404eae:	c3                   	retq   
  404eaf:	90                   	nop

0000000000404eb0 <_ZNSt5dequeIxSaIxEE9pop_frontEv>:
  404eb0:	55                   	push   %rbp
  404eb1:	48 89 e5             	mov    %rsp,%rbp
  404eb4:	48 83 ec 20          	sub    $0x20,%rsp
  404eb8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404ebc:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404ec0:	48 8b 50 10          	mov    0x10(%rax),%rdx
  404ec4:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404ec8:	48 8b 40 20          	mov    0x20(%rax),%rax
  404ecc:	48 83 e8 08          	sub    $0x8,%rax
  404ed0:	48 39 c2             	cmp    %rax,%rdx
  404ed3:	74 2a                	je     404eff <_ZNSt5dequeIxSaIxEE9pop_frontEv+0x4f>
  404ed5:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404ed9:	48 8b 50 10          	mov    0x10(%rax),%rdx
  404edd:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404ee1:	48 89 c1             	mov    %rax,%rcx
  404ee4:	e8 e7 f7 ff ff       	callq  4046d0 <_ZNSt16allocator_traitsISaIxEE7destroyIxEEvRS0_PT_>
  404ee9:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404eed:	48 8b 40 10          	mov    0x10(%rax),%rax
  404ef1:	48 8d 50 08          	lea    0x8(%rax),%rdx
  404ef5:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404ef9:	48 89 50 10          	mov    %rdx,0x10(%rax)
  404efd:	eb 09                	jmp    404f08 <_ZNSt5dequeIxSaIxEE9pop_frontEv+0x58>
  404eff:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404f03:	e8 68 fb ff ff       	callq  404a70 <_ZNSt5dequeIxSaIxEE16_M_pop_front_auxEv>
  404f08:	90                   	nop
  404f09:	48 83 c4 20          	add    $0x20,%rsp
  404f0d:	5d                   	pop    %rbp
  404f0e:	c3                   	retq   
  404f0f:	90                   	nop

0000000000404f10 <_ZNSt5dequeIxSaIxEE9push_backERKx>:
  404f10:	55                   	push   %rbp
  404f11:	48 89 e5             	mov    %rsp,%rbp
  404f14:	48 83 ec 20          	sub    $0x20,%rsp
  404f18:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404f1c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  404f20:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404f24:	48 8b 50 30          	mov    0x30(%rax),%rdx
  404f28:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404f2c:	48 8b 40 40          	mov    0x40(%rax),%rax
  404f30:	48 83 e8 08          	sub    $0x8,%rax
  404f34:	48 39 c2             	cmp    %rax,%rdx
  404f37:	74 31                	je     404f6a <_ZNSt5dequeIxSaIxEE9push_backERKx+0x5a>
  404f39:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404f3d:	48 8b 50 30          	mov    0x30(%rax),%rdx
  404f41:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404f45:	48 8b 4d 18          	mov    0x18(%rbp),%rcx
  404f49:	49 89 c8             	mov    %rcx,%r8
  404f4c:	48 89 c1             	mov    %rax,%rcx
  404f4f:	e8 dc f7 ff ff       	callq  404730 <_ZNSt16allocator_traitsISaIxEE9constructIxJRKxEEEvRS0_PT_DpOT0_>
  404f54:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404f58:	48 8b 40 30          	mov    0x30(%rax),%rax
  404f5c:	48 8d 50 08          	lea    0x8(%rax),%rdx
  404f60:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404f64:	48 89 50 30          	mov    %rdx,0x30(%rax)
  404f68:	eb 10                	jmp    404f7a <_ZNSt5dequeIxSaIxEE9push_backERKx+0x6a>
  404f6a:	48 8b 45 18          	mov    0x18(%rbp),%rax
  404f6e:	48 89 c2             	mov    %rax,%rdx
  404f71:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  404f75:	e8 76 fb ff ff       	callq  404af0 <_ZNSt5dequeIxSaIxEE16_M_push_back_auxIJRKxEEEvDpOT_>
  404f7a:	90                   	nop
  404f7b:	48 83 c4 20          	add    $0x20,%rsp
  404f7f:	5d                   	pop    %rbp
  404f80:	c3                   	retq   
  404f81:	90                   	nop
  404f82:	90                   	nop
  404f83:	90                   	nop
  404f84:	90                   	nop
  404f85:	90                   	nop
  404f86:	90                   	nop
  404f87:	90                   	nop
  404f88:	90                   	nop
  404f89:	90                   	nop
  404f8a:	90                   	nop
  404f8b:	90                   	nop
  404f8c:	90                   	nop
  404f8d:	90                   	nop
  404f8e:	90                   	nop
  404f8f:	90                   	nop

0000000000404f90 <_ZNSt5dequeIxSaIxEEC1Ev>:
  404f90:	55                   	push   %rbp
  404f91:	48 89 e5             	mov    %rsp,%rbp
  404f94:	48 83 ec 20          	sub    $0x20,%rsp
  404f98:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  404f9c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  404fa0:	48 89 c1             	mov    %rax,%rcx
  404fa3:	e8 98 ee ff ff       	callq  403e40 <_ZNSt11_Deque_baseIxSaIxEEC2Ev>
  404fa8:	90                   	nop
  404fa9:	48 83 c4 20          	add    $0x20,%rsp
  404fad:	5d                   	pop    %rbp
  404fae:	c3                   	retq   
  404faf:	90                   	nop

0000000000404fb0 <_ZNSt5dequeIxSaIxEED1Ev>:
  404fb0:	55                   	push   %rbp
  404fb1:	53                   	push   %rbx
  404fb2:	48 83 ec 68          	sub    $0x68,%rsp
  404fb6:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  404fbd:	00 
  404fbe:	48 89 4d 00          	mov    %rcx,0x0(%rbp)
  404fc2:	48 8b 45 00          	mov    0x0(%rbp),%rax
  404fc6:	48 89 c1             	mov    %rax,%rcx
  404fc9:	e8 62 ee ff ff       	callq  403e30 <_ZNSt11_Deque_baseIxSaIxEE19_M_get_Tp_allocatorEv>
  404fce:	48 89 c3             	mov    %rax,%rbx
  404fd1:	48 8d 45 a0          	lea    -0x60(%rbp),%rax
  404fd5:	48 8b 55 00          	mov    0x0(%rbp),%rdx
  404fd9:	48 89 c1             	mov    %rax,%rcx
  404fdc:	e8 3f fe ff ff       	callq  404e20 <_ZNSt5dequeIxSaIxEE3endEv>
  404fe1:	48 8d 45 c0          	lea    -0x40(%rbp),%rax
  404fe5:	48 8b 55 00          	mov    0x0(%rbp),%rdx
  404fe9:	48 89 c1             	mov    %rax,%rcx
  404fec:	e8 5f fe ff ff       	callq  404e50 <_ZNSt5dequeIxSaIxEE5beginEv>
  404ff1:	48 8d 55 a0          	lea    -0x60(%rbp),%rdx
  404ff5:	48 8d 45 c0          	lea    -0x40(%rbp),%rax
  404ff9:	49 89 d9             	mov    %rbx,%r9
  404ffc:	49 89 d0             	mov    %rdx,%r8
  404fff:	48 89 c2             	mov    %rax,%rdx
  405002:	48 8b 4d 00          	mov    0x0(%rbp),%rcx
  405006:	e8 45 fa ff ff       	callq  404a50 <_ZNSt5dequeIxSaIxEE15_M_destroy_dataESt15_Deque_iteratorIxRxPxES5_RKS0_>
  40500b:	48 8b 45 00          	mov    0x0(%rbp),%rax
  40500f:	48 89 c1             	mov    %rax,%rcx
  405012:	e8 79 ee ff ff       	callq  403e90 <_ZNSt11_Deque_baseIxSaIxEED2Ev>
  405017:	90                   	nop
  405018:	48 83 c4 68          	add    $0x68,%rsp
  40501c:	5b                   	pop    %rbx
  40501d:	5d                   	pop    %rbp
  40501e:	c3                   	retq   
  40501f:	90                   	nop

0000000000405020 <_ZNSt5queueIxSt5dequeIxSaIxEEE3popEv>:
  405020:	55                   	push   %rbp
  405021:	48 89 e5             	mov    %rsp,%rbp
  405024:	48 83 ec 20          	sub    $0x20,%rsp
  405028:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40502c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405030:	48 89 c1             	mov    %rax,%rcx
  405033:	e8 78 fe ff ff       	callq  404eb0 <_ZNSt5dequeIxSaIxEE9pop_frontEv>
  405038:	90                   	nop
  405039:	48 83 c4 20          	add    $0x20,%rsp
  40503d:	5d                   	pop    %rbp
  40503e:	c3                   	retq   
  40503f:	90                   	nop

0000000000405040 <_ZNSt5queueIxSt5dequeIxSaIxEEE4pushERKx>:
  405040:	55                   	push   %rbp
  405041:	48 89 e5             	mov    %rsp,%rbp
  405044:	48 83 ec 20          	sub    $0x20,%rsp
  405048:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40504c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  405050:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405054:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  405058:	48 89 c1             	mov    %rax,%rcx
  40505b:	e8 b0 fe ff ff       	callq  404f10 <_ZNSt5dequeIxSaIxEE9push_backERKx>
  405060:	90                   	nop
  405061:	48 83 c4 20          	add    $0x20,%rsp
  405065:	5d                   	pop    %rbp
  405066:	c3                   	retq   
  405067:	90                   	nop
  405068:	90                   	nop
  405069:	90                   	nop
  40506a:	90                   	nop
  40506b:	90                   	nop
  40506c:	90                   	nop
  40506d:	90                   	nop
  40506e:	90                   	nop
  40506f:	90                   	nop

0000000000405070 <_ZNSt5queueIxSt5dequeIxSaIxEEE5frontEv>:
  405070:	55                   	push   %rbp
  405071:	48 89 e5             	mov    %rsp,%rbp
  405074:	48 83 ec 20          	sub    $0x20,%rsp
  405078:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40507c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405080:	48 89 c1             	mov    %rax,%rcx
  405083:	e8 f8 fd ff ff       	callq  404e80 <_ZNSt5dequeIxSaIxEE5frontEv>
  405088:	48 83 c4 20          	add    $0x20,%rsp
  40508c:	5d                   	pop    %rbp
  40508d:	c3                   	retq   
  40508e:	90                   	nop
  40508f:	90                   	nop

0000000000405090 <_ZNSt5queueIxSt5dequeIxSaIxEEEC1IS2_vEEv>:
  405090:	55                   	push   %rbp
  405091:	48 89 e5             	mov    %rsp,%rbp
  405094:	48 83 ec 20          	sub    $0x20,%rsp
  405098:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40509c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4050a0:	48 89 c1             	mov    %rax,%rcx
  4050a3:	e8 e8 fe ff ff       	callq  404f90 <_ZNSt5dequeIxSaIxEEC1Ev>
  4050a8:	90                   	nop
  4050a9:	48 83 c4 20          	add    $0x20,%rsp
  4050ad:	5d                   	pop    %rbp
  4050ae:	c3                   	retq   
  4050af:	90                   	nop

00000000004050b0 <_ZNSt5queueIxSt5dequeIxSaIxEEED1Ev>:
  4050b0:	55                   	push   %rbp
  4050b1:	48 89 e5             	mov    %rsp,%rbp
  4050b4:	48 83 ec 20          	sub    $0x20,%rsp
  4050b8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4050bc:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4050c0:	48 89 c1             	mov    %rax,%rcx
  4050c3:	e8 e8 fe ff ff       	callq  404fb0 <_ZNSt5dequeIxSaIxEED1Ev>
  4050c8:	90                   	nop
  4050c9:	48 83 c4 20          	add    $0x20,%rsp
  4050cd:	5d                   	pop    %rbp
  4050ce:	c3                   	retq   
  4050cf:	90                   	nop

00000000004050d0 <_ZNSt5tupleIJPFvvEEEC1EOS2_>:
  4050d0:	55                   	push   %rbp
  4050d1:	48 89 e5             	mov    %rsp,%rbp
  4050d4:	48 83 ec 20          	sub    $0x20,%rsp
  4050d8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4050dc:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4050e0:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4050e4:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  4050e8:	48 89 c1             	mov    %rax,%rcx
  4050eb:	e8 30 ee ff ff       	callq  403f20 <_ZNSt11_Tuple_implILy0EJPFvvEEEC2EOS2_>
  4050f0:	90                   	nop
  4050f1:	48 83 c4 20          	add    $0x20,%rsp
  4050f5:	5d                   	pop    %rbp
  4050f6:	c3                   	retq   
  4050f7:	90                   	nop
  4050f8:	90                   	nop
  4050f9:	90                   	nop
  4050fa:	90                   	nop
  4050fb:	90                   	nop
  4050fc:	90                   	nop
  4050fd:	90                   	nop
  4050fe:	90                   	nop
  4050ff:	90                   	nop

0000000000405100 <_ZNSt5tupleIJPFvvEEEC1IvLb1EEERKS1_>:
  405100:	55                   	push   %rbp
  405101:	48 89 e5             	mov    %rsp,%rbp
  405104:	48 83 ec 20          	sub    $0x20,%rsp
  405108:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40510c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  405110:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405114:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  405118:	48 89 c1             	mov    %rax,%rcx
  40511b:	e8 50 ee ff ff       	callq  403f70 <_ZNSt11_Tuple_implILy0EJPFvvEEEC2ERKS1_>
  405120:	90                   	nop
  405121:	48 83 c4 20          	add    $0x20,%rsp
  405125:	5d                   	pop    %rbp
  405126:	c3                   	retq   
  405127:	90                   	nop
  405128:	90                   	nop
  405129:	90                   	nop
  40512a:	90                   	nop
  40512b:	90                   	nop
  40512c:	90                   	nop
  40512d:	90                   	nop
  40512e:	90                   	nop
  40512f:	90                   	nop

0000000000405130 <_ZNSt5tupleIJPNSt6thread6_StateESt14default_deleteIS1_EEEC1IS2_S4_Lb1EEEv>:
  405130:	55                   	push   %rbp
  405131:	48 89 e5             	mov    %rsp,%rbp
  405134:	48 83 ec 20          	sub    $0x20,%rsp
  405138:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40513c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405140:	48 89 c1             	mov    %rax,%rcx
  405143:	e8 78 ee ff ff       	callq  403fc0 <_ZNSt11_Tuple_implILy0EJPNSt6thread6_StateESt14default_deleteIS1_EEEC2Ev>
  405148:	90                   	nop
  405149:	48 83 c4 20          	add    $0x20,%rsp
  40514d:	5d                   	pop    %rbp
  40514e:	c3                   	retq   
  40514f:	90                   	nop

0000000000405150 <_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFvvEEEEEE6_M_runEv>:
  405150:	55                   	push   %rbp
  405151:	48 89 e5             	mov    %rsp,%rbp
  405154:	48 83 ec 20          	sub    $0x20,%rsp
  405158:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40515c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405160:	48 83 c0 08          	add    $0x8,%rax
  405164:	48 89 c1             	mov    %rax,%rcx
  405167:	e8 64 02 00 00       	callq  4053d0 <_ZNSt6thread8_InvokerISt5tupleIJPFvvEEEEclEv>
  40516c:	90                   	nop
  40516d:	48 83 c4 20          	add    $0x20,%rsp
  405171:	5d                   	pop    %rbp
  405172:	c3                   	retq   
  405173:	90                   	nop
  405174:	90                   	nop
  405175:	90                   	nop
  405176:	90                   	nop
  405177:	90                   	nop
  405178:	90                   	nop
  405179:	90                   	nop
  40517a:	90                   	nop
  40517b:	90                   	nop
  40517c:	90                   	nop
  40517d:	90                   	nop
  40517e:	90                   	nop
  40517f:	90                   	nop

0000000000405180 <_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFvvEEEEEEC1EOS6_>:
  405180:	55                   	push   %rbp
  405181:	53                   	push   %rbx
  405182:	48 83 ec 28          	sub    $0x28,%rsp
  405186:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  40518d:	00 
  40518e:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  405192:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  405196:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  40519a:	48 89 c1             	mov    %rax,%rcx
  40519d:	e8 9e 01 00 00       	callq  405340 <_ZNSt6thread6_StateC2Ev>
  4051a2:	48 8d 15 e7 33 00 00 	lea    0x33e7(%rip),%rdx        # 408590 <_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFvvEEEEEEE+0x10>
  4051a9:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  4051ad:	48 89 10             	mov    %rdx,(%rax)
  4051b0:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  4051b4:	48 8d 58 08          	lea    0x8(%rax),%rbx
  4051b8:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  4051bc:	48 89 c1             	mov    %rax,%rcx
  4051bf:	e8 bc 0c 00 00       	callq  405e80 <_ZSt7forwardINSt6thread8_InvokerISt5tupleIJPFvvEEEEEEOT_RNSt16remove_referenceIS7_E4typeE>
  4051c4:	48 89 c2             	mov    %rax,%rdx
  4051c7:	48 89 d9             	mov    %rbx,%rcx
  4051ca:	e8 d1 01 00 00       	callq  4053a0 <_ZNSt6thread8_InvokerISt5tupleIJPFvvEEEEC1EOS5_>
  4051cf:	90                   	nop
  4051d0:	48 83 c4 28          	add    $0x28,%rsp
  4051d4:	5b                   	pop    %rbx
  4051d5:	5d                   	pop    %rbp
  4051d6:	c3                   	retq   
  4051d7:	90                   	nop
  4051d8:	90                   	nop
  4051d9:	90                   	nop
  4051da:	90                   	nop
  4051db:	90                   	nop
  4051dc:	90                   	nop
  4051dd:	90                   	nop
  4051de:	90                   	nop
  4051df:	90                   	nop

00000000004051e0 <_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFvvEEEEEED0Ev>:
  4051e0:	55                   	push   %rbp
  4051e1:	48 89 e5             	mov    %rsp,%rbp
  4051e4:	48 83 ec 20          	sub    $0x20,%rsp
  4051e8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4051ec:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4051f0:	e8 1b 00 00 00       	callq  405210 <_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFvvEEEEEED1Ev>
  4051f5:	ba 10 00 00 00       	mov    $0x10,%edx
  4051fa:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4051fe:	e8 75 c6 ff ff       	callq  401878 <_ZdlPvy>
  405203:	90                   	nop
  405204:	48 83 c4 20          	add    $0x20,%rsp
  405208:	5d                   	pop    %rbp
  405209:	c3                   	retq   
  40520a:	90                   	nop
  40520b:	90                   	nop
  40520c:	90                   	nop
  40520d:	90                   	nop
  40520e:	90                   	nop
  40520f:	90                   	nop

0000000000405210 <_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFvvEEEEEED1Ev>:
  405210:	55                   	push   %rbp
  405211:	48 89 e5             	mov    %rsp,%rbp
  405214:	48 83 ec 20          	sub    $0x20,%rsp
  405218:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40521c:	48 8d 15 6d 33 00 00 	lea    0x336d(%rip),%rdx        # 408590 <_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFvvEEEEEEE+0x10>
  405223:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405227:	48 89 10             	mov    %rdx,(%rax)
  40522a:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40522e:	48 89 c1             	mov    %rax,%rcx
  405231:	e8 82 c6 ff ff       	callq  4018b8 <_ZNSt6thread6_StateD2Ev>
  405236:	90                   	nop
  405237:	48 83 c4 20          	add    $0x20,%rsp
  40523b:	5d                   	pop    %rbp
  40523c:	c3                   	retq   
  40523d:	90                   	nop
  40523e:	90                   	nop
  40523f:	90                   	nop

0000000000405240 <_ZNSt6thread13_S_make_stateINS_8_InvokerISt5tupleIJPFvvEEEEEEESt10unique_ptrINS_6_StateESt14default_deleteIS8_EEOT_>:
  405240:	55                   	push   %rbp
  405241:	56                   	push   %rsi
  405242:	53                   	push   %rbx
  405243:	48 89 e5             	mov    %rsp,%rbp
  405246:	48 83 ec 20          	sub    $0x20,%rsp
  40524a:	48 89 4d 20          	mov    %rcx,0x20(%rbp)
  40524e:	48 89 55 28          	mov    %rdx,0x28(%rbp)
  405252:	48 8b 45 28          	mov    0x28(%rbp),%rax
  405256:	48 89 c1             	mov    %rax,%rcx
  405259:	e8 22 0c 00 00       	callq  405e80 <_ZSt7forwardINSt6thread8_InvokerISt5tupleIJPFvvEEEEEEOT_RNSt16remove_referenceIS7_E4typeE>
  40525e:	48 89 c6             	mov    %rax,%rsi
  405261:	b9 10 00 00 00       	mov    $0x10,%ecx
  405266:	e8 05 c6 ff ff       	callq  401870 <_Znwy>
  40526b:	48 89 c3             	mov    %rax,%rbx
  40526e:	48 89 f2             	mov    %rsi,%rdx
  405271:	48 89 d9             	mov    %rbx,%rcx
  405274:	e8 07 ff ff ff       	callq  405180 <_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFvvEEEEEEC1EOS6_>
  405279:	48 89 da             	mov    %rbx,%rdx
  40527c:	48 8b 4d 20          	mov    0x20(%rbp),%rcx
  405280:	e8 db e6 ff ff       	callq  403960 <_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EEC1IS3_vEEPS1_>
  405285:	48 8b 45 20          	mov    0x20(%rbp),%rax
  405289:	48 83 c4 20          	add    $0x20,%rsp
  40528d:	5b                   	pop    %rbx
  40528e:	5e                   	pop    %rsi
  40528f:	5d                   	pop    %rbp
  405290:	c3                   	retq   
  405291:	90                   	nop
  405292:	90                   	nop
  405293:	90                   	nop
  405294:	90                   	nop
  405295:	90                   	nop
  405296:	90                   	nop
  405297:	90                   	nop
  405298:	90                   	nop
  405299:	90                   	nop
  40529a:	90                   	nop
  40529b:	90                   	nop
  40529c:	90                   	nop
  40529d:	90                   	nop
  40529e:	90                   	nop
  40529f:	90                   	nop

00000000004052a0 <_ZNSt6thread14__make_invokerIRFvvEJEEENS_8_InvokerISt5tupleIJNSt5decayIT_E4typeEDpNS5_IT0_E4typeEEEEEOS6_DpOS9_>:
  4052a0:	55                   	push   %rbp
  4052a1:	53                   	push   %rbx
  4052a2:	48 83 ec 38          	sub    $0x38,%rsp
  4052a6:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  4052ad:	00 
  4052ae:	48 89 4d d0          	mov    %rcx,-0x30(%rbp)
  4052b2:	48 89 55 d8          	mov    %rdx,-0x28(%rbp)
  4052b6:	48 8b 5d d0          	mov    -0x30(%rbp),%rbx
  4052ba:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
  4052be:	48 89 c1             	mov    %rax,%rcx
  4052c1:	e8 ea 0b 00 00       	callq  405eb0 <_ZSt7forwardIRFvvEEOT_RNSt16remove_referenceIS2_E4typeE>
  4052c6:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
  4052ca:	48 8d 45 a8          	lea    -0x58(%rbp),%rax
  4052ce:	48 89 c2             	mov    %rax,%rdx
  4052d1:	48 89 d9             	mov    %rbx,%rcx
  4052d4:	e8 27 fe ff ff       	callq  405100 <_ZNSt5tupleIJPFvvEEEC1IvLb1EEERKS1_>
  4052d9:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
  4052dd:	48 83 c4 38          	add    $0x38,%rsp
  4052e1:	5b                   	pop    %rbx
  4052e2:	5d                   	pop    %rbp
  4052e3:	c3                   	retq   
  4052e4:	90                   	nop
  4052e5:	90                   	nop
  4052e6:	90                   	nop
  4052e7:	90                   	nop
  4052e8:	90                   	nop
  4052e9:	90                   	nop
  4052ea:	90                   	nop
  4052eb:	90                   	nop
  4052ec:	90                   	nop
  4052ed:	90                   	nop
  4052ee:	90                   	nop
  4052ef:	90                   	nop

00000000004052f0 <_ZNSt6thread2idC1Ev>:
  4052f0:	55                   	push   %rbp
  4052f1:	48 89 e5             	mov    %rsp,%rbp
  4052f4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4052f8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4052fc:	48 c7 00 00 00 00 00 	movq   $0x0,(%rax)
  405303:	90                   	nop
  405304:	5d                   	pop    %rbp
  405305:	c3                   	retq   
  405306:	90                   	nop
  405307:	90                   	nop
  405308:	90                   	nop
  405309:	90                   	nop
  40530a:	90                   	nop
  40530b:	90                   	nop
  40530c:	90                   	nop
  40530d:	90                   	nop
  40530e:	90                   	nop
  40530f:	90                   	nop

0000000000405310 <_ZNSt6thread4swapERS_>:
  405310:	55                   	push   %rbp
  405311:	48 89 e5             	mov    %rsp,%rbp
  405314:	48 83 ec 20          	sub    $0x20,%rsp
  405318:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40531c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  405320:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  405324:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405328:	48 89 c1             	mov    %rax,%rcx
  40532b:	e8 f0 0a 00 00       	callq  405e20 <_ZSt4swapINSt6thread2idEENSt9enable_ifIXsrSt6__and_IJSt6__not_ISt15__is_tuple_likeIT_EESt21is_move_constructibleIS6_ESt18is_move_assignableIS6_EEE5valueEvE4typeERS6_SG_>
  405330:	90                   	nop
  405331:	48 83 c4 20          	add    $0x20,%rsp
  405335:	5d                   	pop    %rbp
  405336:	c3                   	retq   
  405337:	90                   	nop
  405338:	90                   	nop
  405339:	90                   	nop
  40533a:	90                   	nop
  40533b:	90                   	nop
  40533c:	90                   	nop
  40533d:	90                   	nop
  40533e:	90                   	nop
  40533f:	90                   	nop

0000000000405340 <_ZNSt6thread6_StateC2Ev>:
  405340:	55                   	push   %rbp
  405341:	48 89 e5             	mov    %rsp,%rbp
  405344:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405348:	48 8b 05 01 30 00 00 	mov    0x3001(%rip),%rax        # 408350 <__fu2__ZTVNSt6thread6_StateE>
  40534f:	48 8d 50 10          	lea    0x10(%rax),%rdx
  405353:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405357:	48 89 10             	mov    %rdx,(%rax)
  40535a:	90                   	nop
  40535b:	5d                   	pop    %rbp
  40535c:	c3                   	retq   
  40535d:	90                   	nop
  40535e:	90                   	nop
  40535f:	90                   	nop

0000000000405360 <_ZNSt6thread8_InvokerISt5tupleIJPFvvEEEE9_M_invokeIJLy0EEEEDTcl8__invokespcl10_S_declvalIXT_EEEEESt12_Index_tupleIJXspT_EEE>:
  405360:	55                   	push   %rbp
  405361:	48 89 e5             	mov    %rsp,%rbp
  405364:	48 83 ec 20          	sub    $0x20,%rsp
  405368:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40536c:	88 55 18             	mov    %dl,0x18(%rbp)
  40536f:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405373:	48 89 c1             	mov    %rax,%rcx
  405376:	e8 85 0a 00 00       	callq  405e00 <_ZSt4moveIRSt5tupleIJPFvvEEEEONSt16remove_referenceIT_E4typeEOS6_>
  40537b:	48 89 c1             	mov    %rax,%rcx
  40537e:	e8 5d 09 00 00       	callq  405ce0 <_ZSt3getILy0EJPFvvEEEONSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeEOS6_>
  405383:	48 89 c1             	mov    %rax,%rcx
  405386:	e8 05 0c 00 00       	callq  405f90 <_ZSt8__invokeIPFvvEJEENSt15__invoke_resultIT_JDpT0_EE4typeEOS3_DpOS4_>
  40538b:	90                   	nop
  40538c:	48 83 c4 20          	add    $0x20,%rsp
  405390:	5d                   	pop    %rbp
  405391:	c3                   	retq   
  405392:	90                   	nop
  405393:	90                   	nop
  405394:	90                   	nop
  405395:	90                   	nop
  405396:	90                   	nop
  405397:	90                   	nop
  405398:	90                   	nop
  405399:	90                   	nop
  40539a:	90                   	nop
  40539b:	90                   	nop
  40539c:	90                   	nop
  40539d:	90                   	nop
  40539e:	90                   	nop
  40539f:	90                   	nop

00000000004053a0 <_ZNSt6thread8_InvokerISt5tupleIJPFvvEEEEC1EOS5_>:
  4053a0:	55                   	push   %rbp
  4053a1:	48 89 e5             	mov    %rsp,%rbp
  4053a4:	48 83 ec 20          	sub    $0x20,%rsp
  4053a8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4053ac:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4053b0:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4053b4:	48 8b 55 18          	mov    0x18(%rbp),%rdx
  4053b8:	48 89 c1             	mov    %rax,%rcx
  4053bb:	e8 10 fd ff ff       	callq  4050d0 <_ZNSt5tupleIJPFvvEEEC1EOS2_>
  4053c0:	90                   	nop
  4053c1:	48 83 c4 20          	add    $0x20,%rsp
  4053c5:	5d                   	pop    %rbp
  4053c6:	c3                   	retq   
  4053c7:	90                   	nop
  4053c8:	90                   	nop
  4053c9:	90                   	nop
  4053ca:	90                   	nop
  4053cb:	90                   	nop
  4053cc:	90                   	nop
  4053cd:	90                   	nop
  4053ce:	90                   	nop
  4053cf:	90                   	nop

00000000004053d0 <_ZNSt6thread8_InvokerISt5tupleIJPFvvEEEEclEv>:
  4053d0:	55                   	push   %rbp
  4053d1:	48 89 e5             	mov    %rsp,%rbp
  4053d4:	48 83 ec 30          	sub    $0x30,%rsp
  4053d8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4053dc:	89 c2                	mov    %eax,%edx
  4053de:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4053e2:	e8 79 ff ff ff       	callq  405360 <_ZNSt6thread8_InvokerISt5tupleIJPFvvEEEE9_M_invokeIJLy0EEEEDTcl8__invokespcl10_S_declvalIXT_EEEEESt12_Index_tupleIJXspT_EEE>
  4053e7:	90                   	nop
  4053e8:	48 83 c4 30          	add    $0x30,%rsp
  4053ec:	5d                   	pop    %rbp
  4053ed:	c3                   	retq   
  4053ee:	90                   	nop
  4053ef:	90                   	nop

00000000004053f0 <_ZNSt6threadC1EOS_>:
  4053f0:	55                   	push   %rbp
  4053f1:	48 89 e5             	mov    %rsp,%rbp
  4053f4:	48 83 ec 20          	sub    $0x20,%rsp
  4053f8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4053fc:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  405400:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405404:	48 89 c1             	mov    %rax,%rcx
  405407:	e8 e4 fe ff ff       	callq  4052f0 <_ZNSt6thread2idC1Ev>
  40540c:	48 8b 45 18          	mov    0x18(%rbp),%rax
  405410:	48 89 c2             	mov    %rax,%rdx
  405413:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405417:	e8 f4 fe ff ff       	callq  405310 <_ZNSt6thread4swapERS_>
  40541c:	90                   	nop
  40541d:	48 83 c4 20          	add    $0x20,%rsp
  405421:	5d                   	pop    %rbp
  405422:	c3                   	retq   
  405423:	90                   	nop
  405424:	90                   	nop
  405425:	90                   	nop
  405426:	90                   	nop
  405427:	90                   	nop
  405428:	90                   	nop
  405429:	90                   	nop
  40542a:	90                   	nop
  40542b:	90                   	nop
  40542c:	90                   	nop
  40542d:	90                   	nop
  40542e:	90                   	nop
  40542f:	90                   	nop

0000000000405430 <_ZNSt6threadC1IRFvvEJEEEOT_DpOT0_>:
  405430:	55                   	push   %rbp
  405431:	53                   	push   %rbx
  405432:	48 83 ec 48          	sub    $0x48,%rsp
  405436:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  40543d:	00 
  40543e:	48 89 4d e0          	mov    %rcx,-0x20(%rbp)
  405442:	48 89 55 e8          	mov    %rdx,-0x18(%rbp)
  405446:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
  40544a:	48 89 c1             	mov    %rax,%rcx
  40544d:	e8 9e fe ff ff       	callq  4052f0 <_ZNSt6thread2idC1Ev>
  405452:	48 c7 45 b8 00 00 00 	movq   $0x0,-0x48(%rbp)
  405459:	00 
  40545a:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
  40545e:	48 89 c1             	mov    %rax,%rcx
  405461:	e8 4a 0a 00 00       	callq  405eb0 <_ZSt7forwardIRFvvEEOT_RNSt16remove_referenceIS2_E4typeE>
  405466:	48 89 c2             	mov    %rax,%rdx
  405469:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
  40546d:	48 89 c1             	mov    %rax,%rcx
  405470:	e8 2b fe ff ff       	callq  4052a0 <_ZNSt6thread14__make_invokerIRFvvEJEEENS_8_InvokerISt5tupleIJNSt5decayIT_E4typeEDpNS5_IT0_E4typeEEEEEOS6_DpOS9_>
  405475:	48 8d 45 a8          	lea    -0x58(%rbp),%rax
  405479:	48 8d 55 b0          	lea    -0x50(%rbp),%rdx
  40547d:	48 89 c1             	mov    %rax,%rcx
  405480:	e8 bb fd ff ff       	callq  405240 <_ZNSt6thread13_S_make_stateINS_8_InvokerISt5tupleIJPFvvEEEEEEESt10unique_ptrINS_6_StateESt14default_deleteIS8_EEOT_>
  405485:	48 8d 45 a8          	lea    -0x58(%rbp),%rax
  405489:	41 b8 00 00 00 00    	mov    $0x0,%r8d
  40548f:	48 89 c2             	mov    %rax,%rdx
  405492:	48 8b 4d e0          	mov    -0x20(%rbp),%rcx
  405496:	e8 2d c4 ff ff       	callq  4018c8 <_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE>
  40549b:	48 8d 45 a8          	lea    -0x58(%rbp),%rax
  40549f:	48 89 c1             	mov    %rax,%rcx
  4054a2:	e8 e9 e4 ff ff       	callq  403990 <_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev>
  4054a7:	eb 1b                	jmp    4054c4 <_ZNSt6threadC1IRFvvEJEEEOT_DpOT0_+0x94>
  4054a9:	48 89 c3             	mov    %rax,%rbx
  4054ac:	48 8d 45 a8          	lea    -0x58(%rbp),%rax
  4054b0:	48 89 c1             	mov    %rax,%rcx
  4054b3:	e8 d8 e4 ff ff       	callq  403990 <_ZNSt10unique_ptrINSt6thread6_StateESt14default_deleteIS1_EED1Ev>
  4054b8:	48 89 d8             	mov    %rbx,%rax
  4054bb:	48 89 c1             	mov    %rax,%rcx
  4054be:	e8 9d d8 ff ff       	callq  402d60 <_Unwind_Resume>
  4054c3:	90                   	nop
  4054c4:	48 83 c4 48          	add    $0x48,%rsp
  4054c8:	5b                   	pop    %rbx
  4054c9:	5d                   	pop    %rbp
  4054ca:	c3                   	retq   
  4054cb:	90                   	nop
  4054cc:	90                   	nop
  4054cd:	90                   	nop
  4054ce:	90                   	nop
  4054cf:	90                   	nop

00000000004054d0 <_ZNSt6threadD1Ev>:
  4054d0:	55                   	push   %rbp
  4054d1:	48 89 e5             	mov    %rsp,%rbp
  4054d4:	48 83 ec 20          	sub    $0x20,%rsp
  4054d8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4054dc:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4054e0:	e8 8b e1 ff ff       	callq  403670 <_ZNKSt6thread8joinableEv>
  4054e5:	84 c0                	test   %al,%al
  4054e7:	74 05                	je     4054ee <_ZNSt6threadD1Ev+0x1e>
  4054e9:	e8 9a c3 ff ff       	callq  401888 <_ZSt9terminatev>
  4054ee:	90                   	nop
  4054ef:	48 83 c4 20          	add    $0x20,%rsp
  4054f3:	5d                   	pop    %rbp
  4054f4:	c3                   	retq   
  4054f5:	90                   	nop
  4054f6:	90                   	nop
  4054f7:	90                   	nop
  4054f8:	90                   	nop
  4054f9:	90                   	nop
  4054fa:	90                   	nop
  4054fb:	90                   	nop
  4054fc:	90                   	nop
  4054fd:	90                   	nop
  4054fe:	90                   	nop
  4054ff:	90                   	nop

0000000000405500 <_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJS0_EEEvDpOT_>:
  405500:	55                   	push   %rbp
  405501:	53                   	push   %rbx
  405502:	48 83 ec 28          	sub    $0x28,%rsp
  405506:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  40550d:	00 
  40550e:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  405512:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  405516:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  40551a:	48 8b 50 08          	mov    0x8(%rax),%rdx
  40551e:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  405522:	48 8b 40 10          	mov    0x10(%rax),%rax
  405526:	48 39 c2             	cmp    %rax,%rdx
  405529:	74 3c                	je     405567 <_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJS0_EEEvDpOT_+0x67>
  40552b:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  40552f:	48 89 c1             	mov    %rax,%rcx
  405532:	e8 a9 09 00 00       	callq  405ee0 <_ZSt7forwardISt6threadEOT_RNSt16remove_referenceIS1_E4typeE>
  405537:	48 89 c1             	mov    %rax,%rcx
  40553a:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  40553e:	48 8b 50 08          	mov    0x8(%rax),%rdx
  405542:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  405546:	49 89 c8             	mov    %rcx,%r8
  405549:	48 89 c1             	mov    %rax,%rcx
  40554c:	e8 ff f0 ff ff       	callq  404650 <_ZNSt16allocator_traitsISaISt6threadEE9constructIS0_JS0_EEEvRS1_PT_DpOT0_>
  405551:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  405555:	48 8b 40 08          	mov    0x8(%rax),%rax
  405559:	48 8d 50 08          	lea    0x8(%rax),%rdx
  40555d:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  405561:	48 89 50 08          	mov    %rdx,0x8(%rax)
  405565:	eb 27                	jmp    40558e <_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJS0_EEEvDpOT_+0x8e>
  405567:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  40556b:	48 89 c1             	mov    %rax,%rcx
  40556e:	e8 6d 09 00 00       	callq  405ee0 <_ZSt7forwardISt6threadEOT_RNSt16remove_referenceIS1_E4typeE>
  405573:	48 89 c3             	mov    %rax,%rbx
  405576:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  40557a:	e8 61 02 00 00       	callq  4057e0 <_ZNSt6vectorISt6threadSaIS0_EE3endEv>
  40557f:	49 89 d8             	mov    %rbx,%r8
  405582:	48 89 c2             	mov    %rax,%rdx
  405585:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  405589:	e8 12 00 00 00       	callq  4055a0 <_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_>
  40558e:	90                   	nop
  40558f:	48 83 c4 28          	add    $0x28,%rsp
  405593:	5b                   	pop    %rbx
  405594:	5d                   	pop    %rbp
  405595:	c3                   	retq   
  405596:	90                   	nop
  405597:	90                   	nop
  405598:	90                   	nop
  405599:	90                   	nop
  40559a:	90                   	nop
  40559b:	90                   	nop
  40559c:	90                   	nop
  40559d:	90                   	nop
  40559e:	90                   	nop
  40559f:	90                   	nop

00000000004055a0 <_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_>:
  4055a0:	55                   	push   %rbp
  4055a1:	53                   	push   %rbx
  4055a2:	48 83 ec 68          	sub    $0x68,%rsp
  4055a6:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  4055ad:	00 
  4055ae:	48 89 4d 00          	mov    %rcx,0x0(%rbp)
  4055b2:	48 89 55 08          	mov    %rdx,0x8(%rbp)
  4055b6:	4c 89 45 10          	mov    %r8,0x10(%rbp)
  4055ba:	4c 8d 05 4c 2a 00 00 	lea    0x2a4c(%rip),%r8        # 40800d <_ZStL10adopt_lock+0x1>
  4055c1:	ba 01 00 00 00       	mov    $0x1,%edx
  4055c6:	48 8b 4d 00          	mov    0x0(%rbp),%rcx
  4055ca:	e8 e1 e0 ff ff       	callq  4036b0 <_ZNKSt6vectorISt6threadSaIS0_EE12_M_check_lenEyPKc>
  4055cf:	48 89 45 d0          	mov    %rax,-0x30(%rbp)
  4055d3:	48 8b 45 00          	mov    0x0(%rbp),%rax
  4055d7:	48 8b 00             	mov    (%rax),%rax
  4055da:	48 89 45 c8          	mov    %rax,-0x38(%rbp)
  4055de:	48 8b 45 00          	mov    0x0(%rbp),%rax
  4055e2:	48 8b 40 08          	mov    0x8(%rax),%rax
  4055e6:	48 89 45 c0          	mov    %rax,-0x40(%rbp)
  4055ea:	48 8b 4d 00          	mov    0x0(%rbp),%rcx
  4055ee:	e8 1d 02 00 00       	callq  405810 <_ZNSt6vectorISt6threadSaIS0_EE5beginEv>
  4055f3:	48 89 45 a8          	mov    %rax,-0x58(%rbp)
  4055f7:	48 8d 55 a8          	lea    -0x58(%rbp),%rdx
  4055fb:	48 8d 45 08          	lea    0x8(%rbp),%rax
  4055ff:	48 89 c1             	mov    %rax,%rcx
  405602:	e8 29 de ff ff       	callq  403430 <_ZN9__gnu_cxxmiIPSt6threadSt6vectorIS1_SaIS1_EEEENS_17__normal_iteratorIT_T0_E15difference_typeERKS9_SC_>
  405607:	48 89 45 b8          	mov    %rax,-0x48(%rbp)
  40560b:	48 8b 45 00          	mov    0x0(%rbp),%rax
  40560f:	48 8b 55 d0          	mov    -0x30(%rbp),%rdx
  405613:	48 89 c1             	mov    %rax,%rcx
  405616:	e8 c5 ea ff ff       	callq  4040e0 <_ZNSt12_Vector_baseISt6threadSaIS0_EE11_M_allocateEy>
  40561b:	48 89 45 b0          	mov    %rax,-0x50(%rbp)
  40561f:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
  405623:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
  405627:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40562b:	48 89 c1             	mov    %rax,%rcx
  40562e:	e8 ad 08 00 00       	callq  405ee0 <_ZSt7forwardISt6threadEOT_RNSt16remove_referenceIS1_E4typeE>
  405633:	48 89 c1             	mov    %rax,%rcx
  405636:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
  40563a:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
  405641:	00 
  405642:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
  405646:	48 01 c2             	add    %rax,%rdx
  405649:	48 8b 45 00          	mov    0x0(%rbp),%rax
  40564d:	49 89 c8             	mov    %rcx,%r8
  405650:	48 89 c1             	mov    %rax,%rcx
  405653:	e8 f8 ef ff ff       	callq  404650 <_ZNSt16allocator_traitsISaISt6threadEE9constructIS0_JS0_EEEvRS1_PT_DpOT0_>
  405658:	48 c7 45 d8 00 00 00 	movq   $0x0,-0x28(%rbp)
  40565f:	00 
  405660:	48 8b 45 00          	mov    0x0(%rbp),%rax
  405664:	48 89 c1             	mov    %rax,%rcx
  405667:	e8 54 eb ff ff       	callq  4041c0 <_ZNSt12_Vector_baseISt6threadSaIS0_EE19_M_get_Tp_allocatorEv>
  40566c:	48 89 c3             	mov    %rax,%rbx
  40566f:	48 8d 45 08          	lea    0x8(%rbp),%rax
  405673:	48 89 c1             	mov    %rax,%rcx
  405676:	e8 65 de ff ff       	callq  4034e0 <_ZNK9__gnu_cxx17__normal_iteratorIPSt6threadSt6vectorIS1_SaIS1_EEE4baseEv>
  40567b:	48 8b 10             	mov    (%rax),%rdx
  40567e:	48 8b 4d b0          	mov    -0x50(%rbp),%rcx
  405682:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  405686:	49 89 d9             	mov    %rbx,%r9
  405689:	49 89 c8             	mov    %rcx,%r8
  40568c:	48 89 c1             	mov    %rax,%rcx
  40568f:	e8 ec 05 00 00       	callq  405c80 <_ZSt34__uninitialized_move_if_noexcept_aIPSt6threadS1_SaIS0_EET0_T_S4_S3_RT1_>
  405694:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
  405698:	48 83 45 d8 08       	addq   $0x8,-0x28(%rbp)
  40569d:	48 8b 45 00          	mov    0x0(%rbp),%rax
  4056a1:	48 89 c1             	mov    %rax,%rcx
  4056a4:	e8 17 eb ff ff       	callq  4041c0 <_ZNSt12_Vector_baseISt6threadSaIS0_EE19_M_get_Tp_allocatorEv>
  4056a9:	48 89 c3             	mov    %rax,%rbx
  4056ac:	48 8d 45 08          	lea    0x8(%rbp),%rax
  4056b0:	48 89 c1             	mov    %rax,%rcx
  4056b3:	e8 28 de ff ff       	callq  4034e0 <_ZNK9__gnu_cxx17__normal_iteratorIPSt6threadSt6vectorIS1_SaIS1_EEE4baseEv>
  4056b8:	48 8b 00             	mov    (%rax),%rax
  4056bb:	48 8b 4d d8          	mov    -0x28(%rbp),%rcx
  4056bf:	48 8b 55 c0          	mov    -0x40(%rbp),%rdx
  4056c3:	49 89 d9             	mov    %rbx,%r9
  4056c6:	49 89 c8             	mov    %rcx,%r8
  4056c9:	48 89 c1             	mov    %rax,%rcx
  4056cc:	e8 af 05 00 00       	callq  405c80 <_ZSt34__uninitialized_move_if_noexcept_aIPSt6threadS1_SaIS0_EET0_T_S4_S3_RT1_>
  4056d1:	48 89 45 d8          	mov    %rax,-0x28(%rbp)
  4056d5:	48 8b 45 00          	mov    0x0(%rbp),%rax
  4056d9:	48 89 c1             	mov    %rax,%rcx
  4056dc:	e8 df ea ff ff       	callq  4041c0 <_ZNSt12_Vector_baseISt6threadSaIS0_EE19_M_get_Tp_allocatorEv>
  4056e1:	48 89 c1             	mov    %rax,%rcx
  4056e4:	48 8b 55 c0          	mov    -0x40(%rbp),%rdx
  4056e8:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  4056ec:	49 89 c8             	mov    %rcx,%r8
  4056ef:	48 89 c1             	mov    %rax,%rcx
  4056f2:	e8 49 08 00 00       	callq  405f40 <_ZSt8_DestroyIPSt6threadS0_EvT_S2_RSaIT0_E>
  4056f7:	48 8b 45 00          	mov    0x0(%rbp),%rax
  4056fb:	48 8b 55 00          	mov    0x0(%rbp),%rdx
  4056ff:	48 8b 52 10          	mov    0x10(%rdx),%rdx
  405703:	48 2b 55 c8          	sub    -0x38(%rbp),%rdx
  405707:	48 c1 fa 03          	sar    $0x3,%rdx
  40570b:	48 89 d1             	mov    %rdx,%rcx
  40570e:	48 8b 55 c8          	mov    -0x38(%rbp),%rdx
  405712:	49 89 c8             	mov    %rcx,%r8
  405715:	48 89 c1             	mov    %rax,%rcx
  405718:	e8 63 ea ff ff       	callq  404180 <_ZNSt12_Vector_baseISt6threadSaIS0_EE13_M_deallocateEPS0_y>
  40571d:	48 8b 45 00          	mov    0x0(%rbp),%rax
  405721:	48 8b 55 b0          	mov    -0x50(%rbp),%rdx
  405725:	48 89 10             	mov    %rdx,(%rax)
  405728:	48 8b 45 00          	mov    0x0(%rbp),%rax
  40572c:	48 8b 55 d8          	mov    -0x28(%rbp),%rdx
  405730:	48 89 50 08          	mov    %rdx,0x8(%rax)
  405734:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
  405738:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
  40573f:	00 
  405740:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
  405744:	48 01 c2             	add    %rax,%rdx
  405747:	48 8b 45 00          	mov    0x0(%rbp),%rax
  40574b:	48 89 50 10          	mov    %rdx,0x10(%rax)
  40574f:	e9 82 00 00 00       	jmpq   4057d6 <_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_+0x236>
  405754:	48 89 c1             	mov    %rax,%rcx
  405757:	e8 0c c1 ff ff       	callq  401868 <__cxa_begin_catch>
  40575c:	48 83 7d d8 00       	cmpq   $0x0,-0x28(%rbp)
  405761:	75 21                	jne    405784 <_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_+0x1e4>
  405763:	48 8b 45 b8          	mov    -0x48(%rbp),%rax
  405767:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
  40576e:	00 
  40576f:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
  405773:	48 01 c2             	add    %rax,%rdx
  405776:	48 8b 45 00          	mov    0x0(%rbp),%rax
  40577a:	48 89 c1             	mov    %rax,%rcx
  40577d:	e8 4e ee ff ff       	callq  4045d0 <_ZNSt16allocator_traitsISaISt6threadEE7destroyIS0_EEvRS1_PT_>
  405782:	eb 22                	jmp    4057a6 <_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJS0_EEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_+0x206>
  405784:	48 8b 45 00          	mov    0x0(%rbp),%rax
  405788:	48 89 c1             	mov    %rax,%rcx
  40578b:	e8 30 ea ff ff       	callq  4041c0 <_ZNSt12_Vector_baseISt6threadSaIS0_EE19_M_get_Tp_allocatorEv>
  405790:	48 89 c1             	mov    %rax,%rcx
  405793:	48 8b 55 d8          	mov    -0x28(%rbp),%rdx
  405797:	48 8b 45 b0          	mov    -0x50(%rbp),%rax
  40579b:	49 89 c8             	mov    %rcx,%r8
  40579e:	48 89 c1             	mov    %rax,%rcx
  4057a1:	e8 9a 07 00 00       	callq  405f40 <_ZSt8_DestroyIPSt6threadS0_EvT_S2_RSaIT0_E>
  4057a6:	48 8b 45 00          	mov    0x0(%rbp),%rax
  4057aa:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  4057ae:	48 8b 55 b0          	mov    -0x50(%rbp),%rdx
  4057b2:	49 89 c8             	mov    %rcx,%r8
  4057b5:	48 89 c1             	mov    %rax,%rcx
  4057b8:	e8 c3 e9 ff ff       	callq  404180 <_ZNSt12_Vector_baseISt6threadSaIS0_EE13_M_deallocateEPS0_y>
  4057bd:	e8 96 c0 ff ff       	callq  401858 <__cxa_rethrow>
  4057c2:	48 89 c3             	mov    %rax,%rbx
  4057c5:	e8 96 c0 ff ff       	callq  401860 <__cxa_end_catch>
  4057ca:	48 89 d8             	mov    %rbx,%rax
  4057cd:	48 89 c1             	mov    %rax,%rcx
  4057d0:	e8 8b d5 ff ff       	callq  402d60 <_Unwind_Resume>
  4057d5:	90                   	nop
  4057d6:	48 83 c4 68          	add    $0x68,%rsp
  4057da:	5b                   	pop    %rbx
  4057db:	5d                   	pop    %rbp
  4057dc:	c3                   	retq   
  4057dd:	90                   	nop
  4057de:	90                   	nop
  4057df:	90                   	nop

00000000004057e0 <_ZNSt6vectorISt6threadSaIS0_EE3endEv>:
  4057e0:	55                   	push   %rbp
  4057e1:	48 89 e5             	mov    %rsp,%rbp
  4057e4:	48 83 ec 30          	sub    $0x30,%rsp
  4057e8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4057ec:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4057f0:	48 8d 50 08          	lea    0x8(%rax),%rdx
  4057f4:	48 8d 45 f8          	lea    -0x8(%rbp),%rax
  4057f8:	48 89 c1             	mov    %rax,%rcx
  4057fb:	e8 10 dc ff ff       	callq  403410 <_ZN9__gnu_cxx17__normal_iteratorIPSt6threadSt6vectorIS1_SaIS1_EEEC1ERKS2_>
  405800:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  405804:	48 83 c4 30          	add    $0x30,%rsp
  405808:	5d                   	pop    %rbp
  405809:	c3                   	retq   
  40580a:	90                   	nop
  40580b:	90                   	nop
  40580c:	90                   	nop
  40580d:	90                   	nop
  40580e:	90                   	nop
  40580f:	90                   	nop

0000000000405810 <_ZNSt6vectorISt6threadSaIS0_EE5beginEv>:
  405810:	55                   	push   %rbp
  405811:	48 89 e5             	mov    %rsp,%rbp
  405814:	48 83 ec 30          	sub    $0x30,%rsp
  405818:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40581c:	48 8b 55 10          	mov    0x10(%rbp),%rdx
  405820:	48 8d 45 f8          	lea    -0x8(%rbp),%rax
  405824:	48 89 c1             	mov    %rax,%rcx
  405827:	e8 e4 db ff ff       	callq  403410 <_ZN9__gnu_cxx17__normal_iteratorIPSt6threadSt6vectorIS1_SaIS1_EEEC1ERKS2_>
  40582c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  405830:	48 83 c4 30          	add    $0x30,%rsp
  405834:	5d                   	pop    %rbp
  405835:	c3                   	retq   
  405836:	90                   	nop
  405837:	90                   	nop
  405838:	90                   	nop
  405839:	90                   	nop
  40583a:	90                   	nop
  40583b:	90                   	nop
  40583c:	90                   	nop
  40583d:	90                   	nop
  40583e:	90                   	nop
  40583f:	90                   	nop

0000000000405840 <_ZNSt6vectorISt6threadSaIS0_EE9push_backEOS0_>:
  405840:	55                   	push   %rbp
  405841:	48 89 e5             	mov    %rsp,%rbp
  405844:	48 83 ec 20          	sub    $0x20,%rsp
  405848:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40584c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  405850:	48 8b 45 18          	mov    0x18(%rbp),%rax
  405854:	48 89 c1             	mov    %rax,%rcx
  405857:	e8 b4 05 00 00       	callq  405e10 <_ZSt4moveIRSt6threadEONSt16remove_referenceIT_E4typeEOS3_>
  40585c:	48 89 c2             	mov    %rax,%rdx
  40585f:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405863:	e8 98 fc ff ff       	callq  405500 <_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJS0_EEEvDpOT_>
  405868:	90                   	nop
  405869:	48 83 c4 20          	add    $0x20,%rsp
  40586d:	5d                   	pop    %rbp
  40586e:	c3                   	retq   
  40586f:	90                   	nop

0000000000405870 <_ZNSt6vectorISt6threadSaIS0_EEC1Ev>:
  405870:	55                   	push   %rbp
  405871:	48 89 e5             	mov    %rsp,%rbp
  405874:	48 83 ec 20          	sub    $0x20,%rsp
  405878:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40587c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405880:	48 89 c1             	mov    %rax,%rcx
  405883:	e8 48 e9 ff ff       	callq  4041d0 <_ZNSt12_Vector_baseISt6threadSaIS0_EEC2Ev>
  405888:	90                   	nop
  405889:	48 83 c4 20          	add    $0x20,%rsp
  40588d:	5d                   	pop    %rbp
  40588e:	c3                   	retq   
  40588f:	90                   	nop

0000000000405890 <_ZNSt6vectorISt6threadSaIS0_EED1Ev>:
  405890:	55                   	push   %rbp
  405891:	48 89 e5             	mov    %rsp,%rbp
  405894:	48 83 ec 20          	sub    $0x20,%rsp
  405898:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40589c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4058a0:	48 89 c1             	mov    %rax,%rcx
  4058a3:	e8 18 e9 ff ff       	callq  4041c0 <_ZNSt12_Vector_baseISt6threadSaIS0_EE19_M_get_Tp_allocatorEv>
  4058a8:	48 89 c1             	mov    %rax,%rcx
  4058ab:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4058af:	48 8b 50 08          	mov    0x8(%rax),%rdx
  4058b3:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4058b7:	48 8b 00             	mov    (%rax),%rax
  4058ba:	49 89 c8             	mov    %rcx,%r8
  4058bd:	48 89 c1             	mov    %rax,%rcx
  4058c0:	e8 7b 06 00 00       	callq  405f40 <_ZSt8_DestroyIPSt6threadS0_EvT_S2_RSaIT0_E>
  4058c5:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4058c9:	48 89 c1             	mov    %rax,%rcx
  4058cc:	e8 1f e9 ff ff       	callq  4041f0 <_ZNSt12_Vector_baseISt6threadSaIS0_EED2Ev>
  4058d1:	90                   	nop
  4058d2:	48 83 c4 20          	add    $0x20,%rsp
  4058d6:	5d                   	pop    %rbp
  4058d7:	c3                   	retq   
  4058d8:	90                   	nop
  4058d9:	90                   	nop
  4058da:	90                   	nop
  4058db:	90                   	nop
  4058dc:	90                   	nop
  4058dd:	90                   	nop
  4058de:	90                   	nop
  4058df:	90                   	nop

00000000004058e0 <_ZNSt6vectorISt6threadSaIS0_EEixEy>:
  4058e0:	55                   	push   %rbp
  4058e1:	48 89 e5             	mov    %rsp,%rbp
  4058e4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4058e8:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4058ec:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4058f0:	48 8b 10             	mov    (%rax),%rdx
  4058f3:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4058f7:	48 c1 e0 03          	shl    $0x3,%rax
  4058fb:	48 01 d0             	add    %rdx,%rax
  4058fe:	5d                   	pop    %rbp
  4058ff:	c3                   	retq   

0000000000405900 <_ZSt10_ConstructISt6threadJS0_EEvPT_DpOT0_>:
  405900:	55                   	push   %rbp
  405901:	53                   	push   %rbx
  405902:	48 83 ec 28          	sub    $0x28,%rsp
  405906:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  40590d:	00 
  40590e:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  405912:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  405916:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  40591a:	48 89 c1             	mov    %rax,%rcx
  40591d:	e8 be 05 00 00       	callq  405ee0 <_ZSt7forwardISt6threadEOT_RNSt16remove_referenceIS1_E4typeE>
  405922:	48 89 c3             	mov    %rax,%rbx
  405925:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  405929:	48 89 c2             	mov    %rax,%rdx
  40592c:	b9 08 00 00 00       	mov    $0x8,%ecx
  405931:	e8 da 07 00 00       	callq  406110 <_ZnwyPv>
  405936:	48 89 da             	mov    %rbx,%rdx
  405939:	48 89 c1             	mov    %rax,%rcx
  40593c:	e8 af fa ff ff       	callq  4053f0 <_ZNSt6threadC1EOS_>
  405941:	90                   	nop
  405942:	48 83 c4 28          	add    $0x28,%rsp
  405946:	5b                   	pop    %rbx
  405947:	5d                   	pop    %rbp
  405948:	c3                   	retq   
  405949:	90                   	nop
  40594a:	90                   	nop
  40594b:	90                   	nop
  40594c:	90                   	nop
  40594d:	90                   	nop
  40594e:	90                   	nop
  40594f:	90                   	nop

0000000000405950 <_ZSt11__addressofISt6threadEPT_RS1_>:
  405950:	55                   	push   %rbp
  405951:	48 89 e5             	mov    %rsp,%rbp
  405954:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405958:	48 8b 45 10          	mov    0x10(%rbp),%rax
  40595c:	5d                   	pop    %rbp
  40595d:	c3                   	retq   
  40595e:	90                   	nop
  40595f:	90                   	nop

0000000000405960 <_ZSt12__get_helperILy0EPFvvEJEERT0_RSt11_Tuple_implIXT_EJS2_DpT1_EE>:
  405960:	55                   	push   %rbp
  405961:	48 89 e5             	mov    %rsp,%rbp
  405964:	48 83 ec 20          	sub    $0x20,%rsp
  405968:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40596c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405970:	e8 8b e5 ff ff       	callq  403f00 <_ZNSt11_Tuple_implILy0EJPFvvEEE7_M_headERS2_>
  405975:	48 83 c4 20          	add    $0x20,%rsp
  405979:	5d                   	pop    %rbp
  40597a:	c3                   	retq   
  40597b:	90                   	nop
  40597c:	90                   	nop
  40597d:	90                   	nop
  40597e:	90                   	nop
  40597f:	90                   	nop

0000000000405980 <_ZSt12__get_helperILy0EPNSt6thread6_StateEJSt14default_deleteIS1_EEERT0_RSt11_Tuple_implIXT_EJS5_DpT1_EE>:
  405980:	55                   	push   %rbp
  405981:	48 89 e5             	mov    %rsp,%rbp
  405984:	48 83 ec 20          	sub    $0x20,%rsp
  405988:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  40598c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405990:	e8 0b e6 ff ff       	callq  403fa0 <_ZNSt11_Tuple_implILy0EJPNSt6thread6_StateESt14default_deleteIS1_EEE7_M_headERS5_>
  405995:	48 83 c4 20          	add    $0x20,%rsp
  405999:	5d                   	pop    %rbp
  40599a:	c3                   	retq   
  40599b:	90                   	nop
  40599c:	90                   	nop
  40599d:	90                   	nop
  40599e:	90                   	nop
  40599f:	90                   	nop

00000000004059a0 <_ZSt12__get_helperILy1ESt14default_deleteINSt6thread6_StateEEJEERT0_RSt11_Tuple_implIXT_EJS4_DpT1_EE>:
  4059a0:	55                   	push   %rbp
  4059a1:	48 89 e5             	mov    %rsp,%rbp
  4059a4:	48 83 ec 20          	sub    $0x20,%rsp
  4059a8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4059ac:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4059b0:	e8 3b e6 ff ff       	callq  403ff0 <_ZNSt11_Tuple_implILy1EJSt14default_deleteINSt6thread6_StateEEEE7_M_headERS4_>
  4059b5:	48 83 c4 20          	add    $0x20,%rsp
  4059b9:	5d                   	pop    %rbp
  4059ba:	c3                   	retq   
  4059bb:	90                   	nop
  4059bc:	90                   	nop
  4059bd:	90                   	nop
  4059be:	90                   	nop
  4059bf:	90                   	nop

00000000004059c0 <_ZSt12__miter_baseIPPxET_S2_>:
  4059c0:	55                   	push   %rbp
  4059c1:	48 89 e5             	mov    %rsp,%rbp
  4059c4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4059c8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4059cc:	5d                   	pop    %rbp
  4059cd:	c3                   	retq   
  4059ce:	90                   	nop
  4059cf:	90                   	nop

00000000004059d0 <_ZSt12__niter_baseIPPxET_S2_>:
  4059d0:	55                   	push   %rbp
  4059d1:	48 89 e5             	mov    %rsp,%rbp
  4059d4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4059d8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  4059dc:	5d                   	pop    %rbp
  4059dd:	c3                   	retq   
  4059de:	90                   	nop
  4059df:	90                   	nop

00000000004059e0 <_ZSt13__copy_move_aILb0EPPxS1_ET1_T0_S3_S2_>:
  4059e0:	55                   	push   %rbp
  4059e1:	48 89 e5             	mov    %rsp,%rbp
  4059e4:	48 83 ec 30          	sub    $0x30,%rsp
  4059e8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4059ec:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4059f0:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  4059f4:	c6 45 ff 01          	movb   $0x1,-0x1(%rbp)
  4059f8:	48 8b 55 20          	mov    0x20(%rbp),%rdx
  4059fc:	48 8b 45 18          	mov    0x18(%rbp),%rax
  405a00:	49 89 d0             	mov    %rdx,%r8
  405a03:	48 89 c2             	mov    %rax,%rdx
  405a06:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405a0a:	e8 21 e6 ff ff       	callq  404030 <_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIPxEEPT_PKS4_S7_S5_>
  405a0f:	48 83 c4 30          	add    $0x30,%rsp
  405a13:	5d                   	pop    %rbp
  405a14:	c3                   	retq   
  405a15:	90                   	nop
  405a16:	90                   	nop
  405a17:	90                   	nop
  405a18:	90                   	nop
  405a19:	90                   	nop
  405a1a:	90                   	nop
  405a1b:	90                   	nop
  405a1c:	90                   	nop
  405a1d:	90                   	nop
  405a1e:	90                   	nop
  405a1f:	90                   	nop

0000000000405a20 <_ZSt13__invoke_implIvPFvvEJEET_St14__invoke_otherOT0_DpOT1_>:
  405a20:	55                   	push   %rbp
  405a21:	48 89 e5             	mov    %rsp,%rbp
  405a24:	48 83 ec 20          	sub    $0x20,%rsp
  405a28:	88 4d 10             	mov    %cl,0x10(%rbp)
  405a2b:	48 89 55 10          	mov    %rdx,0x10(%rbp)
  405a2f:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405a33:	e8 68 04 00 00       	callq  405ea0 <_ZSt7forwardIPFvvEEOT_RNSt16remove_referenceIS2_E4typeE>
  405a38:	48 8b 00             	mov    (%rax),%rax
  405a3b:	ff d0                	callq  *%rax
  405a3d:	90                   	nop
  405a3e:	48 83 c4 20          	add    $0x20,%rsp
  405a42:	5d                   	pop    %rbp
  405a43:	c3                   	retq   
  405a44:	90                   	nop
  405a45:	90                   	nop
  405a46:	90                   	nop
  405a47:	90                   	nop
  405a48:	90                   	nop
  405a49:	90                   	nop
  405a4a:	90                   	nop
  405a4b:	90                   	nop
  405a4c:	90                   	nop
  405a4d:	90                   	nop
  405a4e:	90                   	nop
  405a4f:	90                   	nop

0000000000405a50 <_ZSt13copy_backwardIPPxS1_ET0_T_S3_S2_>:
  405a50:	55                   	push   %rbp
  405a51:	53                   	push   %rbx
  405a52:	48 83 ec 28          	sub    $0x28,%rsp
  405a56:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  405a5d:	00 
  405a5e:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  405a62:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  405a66:	4c 89 45 d0          	mov    %r8,-0x30(%rbp)
  405a6a:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  405a6e:	48 89 c1             	mov    %rax,%rcx
  405a71:	e8 4a ff ff ff       	callq  4059c0 <_ZSt12__miter_baseIPPxET_S2_>
  405a76:	48 89 c3             	mov    %rax,%rbx
  405a79:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  405a7d:	e8 3e ff ff ff       	callq  4059c0 <_ZSt12__miter_baseIPPxET_S2_>
  405a82:	48 89 c1             	mov    %rax,%rcx
  405a85:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
  405a89:	49 89 c0             	mov    %rax,%r8
  405a8c:	48 89 da             	mov    %rbx,%rdx
  405a8f:	e8 5c 01 00 00       	callq  405bf0 <_ZSt23__copy_move_backward_a2ILb0EPPxS1_ET1_T0_S3_S2_>
  405a94:	48 83 c4 28          	add    $0x28,%rsp
  405a98:	5b                   	pop    %rbx
  405a99:	5d                   	pop    %rbp
  405a9a:	c3                   	retq   
  405a9b:	90                   	nop
  405a9c:	90                   	nop
  405a9d:	90                   	nop
  405a9e:	90                   	nop
  405a9f:	90                   	nop

0000000000405aa0 <_ZSt14__copy_move_a2ILb0EPPxS1_ET1_T0_S3_S2_>:
  405aa0:	55                   	push   %rbp
  405aa1:	56                   	push   %rsi
  405aa2:	53                   	push   %rbx
  405aa3:	48 89 e5             	mov    %rsp,%rbp
  405aa6:	48 83 ec 20          	sub    $0x20,%rsp
  405aaa:	48 89 4d 20          	mov    %rcx,0x20(%rbp)
  405aae:	48 89 55 28          	mov    %rdx,0x28(%rbp)
  405ab2:	4c 89 45 30          	mov    %r8,0x30(%rbp)
  405ab6:	48 8b 45 30          	mov    0x30(%rbp),%rax
  405aba:	48 89 c1             	mov    %rax,%rcx
  405abd:	e8 0e ff ff ff       	callq  4059d0 <_ZSt12__niter_baseIPPxET_S2_>
  405ac2:	48 89 c6             	mov    %rax,%rsi
  405ac5:	48 8b 45 28          	mov    0x28(%rbp),%rax
  405ac9:	48 89 c1             	mov    %rax,%rcx
  405acc:	e8 ff fe ff ff       	callq  4059d0 <_ZSt12__niter_baseIPPxET_S2_>
  405ad1:	48 89 c3             	mov    %rax,%rbx
  405ad4:	48 8b 4d 20          	mov    0x20(%rbp),%rcx
  405ad8:	e8 f3 fe ff ff       	callq  4059d0 <_ZSt12__niter_baseIPPxET_S2_>
  405add:	49 89 f0             	mov    %rsi,%r8
  405ae0:	48 89 da             	mov    %rbx,%rdx
  405ae3:	48 89 c1             	mov    %rax,%rcx
  405ae6:	e8 f5 fe ff ff       	callq  4059e0 <_ZSt13__copy_move_aILb0EPPxS1_ET1_T0_S3_S2_>
  405aeb:	48 83 c4 20          	add    $0x20,%rsp
  405aef:	5b                   	pop    %rbx
  405af0:	5e                   	pop    %rsi
  405af1:	5d                   	pop    %rbp
  405af2:	c3                   	retq   
  405af3:	90                   	nop
  405af4:	90                   	nop
  405af5:	90                   	nop
  405af6:	90                   	nop
  405af7:	90                   	nop
  405af8:	90                   	nop
  405af9:	90                   	nop
  405afa:	90                   	nop
  405afb:	90                   	nop
  405afc:	90                   	nop
  405afd:	90                   	nop
  405afe:	90                   	nop
  405aff:	90                   	nop

0000000000405b00 <_ZSt16__deque_buf_sizey>:
  405b00:	55                   	push   %rbp
  405b01:	48 89 e5             	mov    %rsp,%rbp
  405b04:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405b08:	48 81 7d 10 ff 01 00 	cmpq   $0x1ff,0x10(%rbp)
  405b0f:	00 
  405b10:	77 10                	ja     405b22 <_ZSt16__deque_buf_sizey+0x22>
  405b12:	b8 00 02 00 00       	mov    $0x200,%eax
  405b17:	ba 00 00 00 00       	mov    $0x0,%edx
  405b1c:	48 f7 75 10          	divq   0x10(%rbp)
  405b20:	eb 05                	jmp    405b27 <_ZSt16__deque_buf_sizey+0x27>
  405b22:	b8 01 00 00 00       	mov    $0x1,%eax
  405b27:	5d                   	pop    %rbp
  405b28:	c3                   	retq   
  405b29:	90                   	nop
  405b2a:	90                   	nop
  405b2b:	90                   	nop
  405b2c:	90                   	nop
  405b2d:	90                   	nop
  405b2e:	90                   	nop
  405b2f:	90                   	nop

0000000000405b30 <_ZSt18uninitialized_copyISt13move_iteratorIPSt6threadES2_ET0_T_S5_S4_>:
  405b30:	55                   	push   %rbp
  405b31:	48 89 e5             	mov    %rsp,%rbp
  405b34:	48 83 ec 30          	sub    $0x30,%rsp
  405b38:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405b3c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  405b40:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  405b44:	c6 45 ff 01          	movb   $0x1,-0x1(%rbp)
  405b48:	48 8b 55 20          	mov    0x20(%rbp),%rdx
  405b4c:	48 8b 45 18          	mov    0x18(%rbp),%rax
  405b50:	49 89 d0             	mov    %rdx,%r8
  405b53:	48 89 c2             	mov    %rax,%rdx
  405b56:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405b5a:	e8 91 ec ff ff       	callq  4047f0 <_ZNSt20__uninitialized_copyILb0EE13__uninit_copyISt13move_iteratorIPSt6threadES4_EET0_T_S7_S6_>
  405b5f:	48 83 c4 30          	add    $0x30,%rsp
  405b63:	5d                   	pop    %rbp
  405b64:	c3                   	retq   
  405b65:	90                   	nop
  405b66:	90                   	nop
  405b67:	90                   	nop
  405b68:	90                   	nop
  405b69:	90                   	nop
  405b6a:	90                   	nop
  405b6b:	90                   	nop
  405b6c:	90                   	nop
  405b6d:	90                   	nop
  405b6e:	90                   	nop
  405b6f:	90                   	nop

0000000000405b70 <_ZSt22__copy_move_backward_aILb0EPPxS1_ET1_T0_S3_S2_>:
  405b70:	55                   	push   %rbp
  405b71:	48 89 e5             	mov    %rsp,%rbp
  405b74:	48 83 ec 30          	sub    $0x30,%rsp
  405b78:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405b7c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  405b80:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  405b84:	c6 45 ff 01          	movb   $0x1,-0x1(%rbp)
  405b88:	48 8b 55 20          	mov    0x20(%rbp),%rdx
  405b8c:	48 8b 45 18          	mov    0x18(%rbp),%rax
  405b90:	49 89 d0             	mov    %rdx,%r8
  405b93:	48 89 c2             	mov    %rax,%rdx
  405b96:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405b9a:	e8 d1 eb ff ff       	callq  404770 <_ZNSt20__copy_move_backwardILb0ELb1ESt26random_access_iterator_tagE13__copy_move_bIPxEEPT_PKS4_S7_S5_>
  405b9f:	48 83 c4 30          	add    $0x30,%rsp
  405ba3:	5d                   	pop    %rbp
  405ba4:	c3                   	retq   
  405ba5:	90                   	nop
  405ba6:	90                   	nop
  405ba7:	90                   	nop
  405ba8:	90                   	nop
  405ba9:	90                   	nop
  405baa:	90                   	nop
  405bab:	90                   	nop
  405bac:	90                   	nop
  405bad:	90                   	nop
  405bae:	90                   	nop
  405baf:	90                   	nop

0000000000405bb0 <_ZSt22__uninitialized_copy_aISt13move_iteratorIPSt6threadES2_S1_ET0_T_S5_S4_RSaIT1_E>:
  405bb0:	55                   	push   %rbp
  405bb1:	48 89 e5             	mov    %rsp,%rbp
  405bb4:	48 83 ec 20          	sub    $0x20,%rsp
  405bb8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405bbc:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  405bc0:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  405bc4:	4c 89 4d 28          	mov    %r9,0x28(%rbp)
  405bc8:	48 8b 55 20          	mov    0x20(%rbp),%rdx
  405bcc:	48 8b 45 18          	mov    0x18(%rbp),%rax
  405bd0:	49 89 d0             	mov    %rdx,%r8
  405bd3:	48 89 c2             	mov    %rax,%rdx
  405bd6:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405bda:	e8 51 ff ff ff       	callq  405b30 <_ZSt18uninitialized_copyISt13move_iteratorIPSt6threadES2_ET0_T_S5_S4_>
  405bdf:	48 83 c4 20          	add    $0x20,%rsp
  405be3:	5d                   	pop    %rbp
  405be4:	c3                   	retq   
  405be5:	90                   	nop
  405be6:	90                   	nop
  405be7:	90                   	nop
  405be8:	90                   	nop
  405be9:	90                   	nop
  405bea:	90                   	nop
  405beb:	90                   	nop
  405bec:	90                   	nop
  405bed:	90                   	nop
  405bee:	90                   	nop
  405bef:	90                   	nop

0000000000405bf0 <_ZSt23__copy_move_backward_a2ILb0EPPxS1_ET1_T0_S3_S2_>:
  405bf0:	55                   	push   %rbp
  405bf1:	56                   	push   %rsi
  405bf2:	53                   	push   %rbx
  405bf3:	48 89 e5             	mov    %rsp,%rbp
  405bf6:	48 83 ec 20          	sub    $0x20,%rsp
  405bfa:	48 89 4d 20          	mov    %rcx,0x20(%rbp)
  405bfe:	48 89 55 28          	mov    %rdx,0x28(%rbp)
  405c02:	4c 89 45 30          	mov    %r8,0x30(%rbp)
  405c06:	48 8b 45 30          	mov    0x30(%rbp),%rax
  405c0a:	48 89 c1             	mov    %rax,%rcx
  405c0d:	e8 be fd ff ff       	callq  4059d0 <_ZSt12__niter_baseIPPxET_S2_>
  405c12:	48 89 c6             	mov    %rax,%rsi
  405c15:	48 8b 45 28          	mov    0x28(%rbp),%rax
  405c19:	48 89 c1             	mov    %rax,%rcx
  405c1c:	e8 af fd ff ff       	callq  4059d0 <_ZSt12__niter_baseIPPxET_S2_>
  405c21:	48 89 c3             	mov    %rax,%rbx
  405c24:	48 8b 4d 20          	mov    0x20(%rbp),%rcx
  405c28:	e8 a3 fd ff ff       	callq  4059d0 <_ZSt12__niter_baseIPPxET_S2_>
  405c2d:	49 89 f0             	mov    %rsi,%r8
  405c30:	48 89 da             	mov    %rbx,%rdx
  405c33:	48 89 c1             	mov    %rax,%rcx
  405c36:	e8 35 ff ff ff       	callq  405b70 <_ZSt22__copy_move_backward_aILb0EPPxS1_ET1_T0_S3_S2_>
  405c3b:	48 83 c4 20          	add    $0x20,%rsp
  405c3f:	5b                   	pop    %rbx
  405c40:	5e                   	pop    %rsi
  405c41:	5d                   	pop    %rbp
  405c42:	c3                   	retq   
  405c43:	90                   	nop
  405c44:	90                   	nop
  405c45:	90                   	nop
  405c46:	90                   	nop
  405c47:	90                   	nop
  405c48:	90                   	nop
  405c49:	90                   	nop
  405c4a:	90                   	nop
  405c4b:	90                   	nop
  405c4c:	90                   	nop
  405c4d:	90                   	nop
  405c4e:	90                   	nop
  405c4f:	90                   	nop

0000000000405c50 <_ZSt32__make_move_if_noexcept_iteratorISt6threadSt13move_iteratorIPS0_EET0_PT_>:
  405c50:	55                   	push   %rbp
  405c51:	48 89 e5             	mov    %rsp,%rbp
  405c54:	48 83 ec 30          	sub    $0x30,%rsp
  405c58:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405c5c:	48 8d 45 f8          	lea    -0x8(%rbp),%rax
  405c60:	48 8b 55 10          	mov    0x10(%rbp),%rdx
  405c64:	48 89 c1             	mov    %rax,%rcx
  405c67:	e8 b4 e6 ff ff       	callq  404320 <_ZNSt13move_iteratorIPSt6threadEC1ES1_>
  405c6c:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
  405c70:	48 83 c4 30          	add    $0x30,%rsp
  405c74:	5d                   	pop    %rbp
  405c75:	c3                   	retq   
  405c76:	90                   	nop
  405c77:	90                   	nop
  405c78:	90                   	nop
  405c79:	90                   	nop
  405c7a:	90                   	nop
  405c7b:	90                   	nop
  405c7c:	90                   	nop
  405c7d:	90                   	nop
  405c7e:	90                   	nop
  405c7f:	90                   	nop

0000000000405c80 <_ZSt34__uninitialized_move_if_noexcept_aIPSt6threadS1_SaIS0_EET0_T_S4_S3_RT1_>:
  405c80:	55                   	push   %rbp
  405c81:	53                   	push   %rbx
  405c82:	48 83 ec 28          	sub    $0x28,%rsp
  405c86:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  405c8d:	00 
  405c8e:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  405c92:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  405c96:	4c 89 45 d0          	mov    %r8,-0x30(%rbp)
  405c9a:	4c 89 4d d8          	mov    %r9,-0x28(%rbp)
  405c9e:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  405ca2:	48 89 c1             	mov    %rax,%rcx
  405ca5:	e8 a6 ff ff ff       	callq  405c50 <_ZSt32__make_move_if_noexcept_iteratorISt6threadSt13move_iteratorIPS0_EET0_PT_>
  405caa:	48 89 c3             	mov    %rax,%rbx
  405cad:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  405cb1:	e8 9a ff ff ff       	callq  405c50 <_ZSt32__make_move_if_noexcept_iteratorISt6threadSt13move_iteratorIPS0_EET0_PT_>
  405cb6:	48 89 c1             	mov    %rax,%rcx
  405cb9:	48 8b 55 d8          	mov    -0x28(%rbp),%rdx
  405cbd:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
  405cc1:	49 89 d1             	mov    %rdx,%r9
  405cc4:	49 89 c0             	mov    %rax,%r8
  405cc7:	48 89 da             	mov    %rbx,%rdx
  405cca:	e8 e1 fe ff ff       	callq  405bb0 <_ZSt22__uninitialized_copy_aISt13move_iteratorIPSt6threadES2_S1_ET0_T_S5_S4_RSaIT1_E>
  405ccf:	48 83 c4 28          	add    $0x28,%rsp
  405cd3:	5b                   	pop    %rbx
  405cd4:	5d                   	pop    %rbp
  405cd5:	c3                   	retq   
  405cd6:	90                   	nop
  405cd7:	90                   	nop
  405cd8:	90                   	nop
  405cd9:	90                   	nop
  405cda:	90                   	nop
  405cdb:	90                   	nop
  405cdc:	90                   	nop
  405cdd:	90                   	nop
  405cde:	90                   	nop
  405cdf:	90                   	nop

0000000000405ce0 <_ZSt3getILy0EJPFvvEEEONSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeEOS6_>:
  405ce0:	55                   	push   %rbp
  405ce1:	48 89 e5             	mov    %rsp,%rbp
  405ce4:	48 83 ec 20          	sub    $0x20,%rsp
  405ce8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405cec:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405cf0:	e8 1b 00 00 00       	callq  405d10 <_ZSt3getILy0EJPFvvEEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS6_>
  405cf5:	48 89 c1             	mov    %rax,%rcx
  405cf8:	e8 93 01 00 00       	callq  405e90 <_ZSt7forwardIOPFvvEEOT_RNSt16remove_referenceIS3_E4typeE>
  405cfd:	48 83 c4 20          	add    $0x20,%rsp
  405d01:	5d                   	pop    %rbp
  405d02:	c3                   	retq   
  405d03:	90                   	nop
  405d04:	90                   	nop
  405d05:	90                   	nop
  405d06:	90                   	nop
  405d07:	90                   	nop
  405d08:	90                   	nop
  405d09:	90                   	nop
  405d0a:	90                   	nop
  405d0b:	90                   	nop
  405d0c:	90                   	nop
  405d0d:	90                   	nop
  405d0e:	90                   	nop
  405d0f:	90                   	nop

0000000000405d10 <_ZSt3getILy0EJPFvvEEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS6_>:
  405d10:	55                   	push   %rbp
  405d11:	48 89 e5             	mov    %rsp,%rbp
  405d14:	48 83 ec 20          	sub    $0x20,%rsp
  405d18:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405d1c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405d20:	48 89 c1             	mov    %rax,%rcx
  405d23:	e8 38 fc ff ff       	callq  405960 <_ZSt12__get_helperILy0EPFvvEJEERT0_RSt11_Tuple_implIXT_EJS2_DpT1_EE>
  405d28:	48 83 c4 20          	add    $0x20,%rsp
  405d2c:	5d                   	pop    %rbp
  405d2d:	c3                   	retq   
  405d2e:	90                   	nop
  405d2f:	90                   	nop

0000000000405d30 <_ZSt3getILy0EJPNSt6thread6_StateESt14default_deleteIS1_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS9_>:
  405d30:	55                   	push   %rbp
  405d31:	48 89 e5             	mov    %rsp,%rbp
  405d34:	48 83 ec 20          	sub    $0x20,%rsp
  405d38:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405d3c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405d40:	48 89 c1             	mov    %rax,%rcx
  405d43:	e8 38 fc ff ff       	callq  405980 <_ZSt12__get_helperILy0EPNSt6thread6_StateEJSt14default_deleteIS1_EEERT0_RSt11_Tuple_implIXT_EJS5_DpT1_EE>
  405d48:	48 83 c4 20          	add    $0x20,%rsp
  405d4c:	5d                   	pop    %rbp
  405d4d:	c3                   	retq   
  405d4e:	90                   	nop
  405d4f:	90                   	nop

0000000000405d50 <_ZSt3getILy1EJPNSt6thread6_StateESt14default_deleteIS1_EEERNSt13tuple_elementIXT_ESt5tupleIJDpT0_EEE4typeERS9_>:
  405d50:	55                   	push   %rbp
  405d51:	48 89 e5             	mov    %rsp,%rbp
  405d54:	48 83 ec 20          	sub    $0x20,%rsp
  405d58:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405d5c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405d60:	e8 3b fc ff ff       	callq  4059a0 <_ZSt12__get_helperILy1ESt14default_deleteINSt6thread6_StateEEJEERT0_RSt11_Tuple_implIXT_EJS4_DpT1_EE>
  405d65:	48 83 c4 20          	add    $0x20,%rsp
  405d69:	5d                   	pop    %rbp
  405d6a:	c3                   	retq   
  405d6b:	90                   	nop
  405d6c:	90                   	nop
  405d6d:	90                   	nop
  405d6e:	90                   	nop
  405d6f:	90                   	nop

0000000000405d70 <_ZSt3maxIyERKT_S2_S2_>:
  405d70:	55                   	push   %rbp
  405d71:	48 89 e5             	mov    %rsp,%rbp
  405d74:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405d78:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  405d7c:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405d80:	48 8b 10             	mov    (%rax),%rdx
  405d83:	48 8b 45 18          	mov    0x18(%rbp),%rax
  405d87:	48 8b 00             	mov    (%rax),%rax
  405d8a:	48 39 c2             	cmp    %rax,%rdx
  405d8d:	73 06                	jae    405d95 <_ZSt3maxIyERKT_S2_S2_+0x25>
  405d8f:	48 8b 45 18          	mov    0x18(%rbp),%rax
  405d93:	eb 04                	jmp    405d99 <_ZSt3maxIyERKT_S2_S2_+0x29>
  405d95:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405d99:	5d                   	pop    %rbp
  405d9a:	c3                   	retq   
  405d9b:	90                   	nop
  405d9c:	90                   	nop
  405d9d:	90                   	nop
  405d9e:	90                   	nop
  405d9f:	90                   	nop

0000000000405da0 <_ZSt4copyIPPxS1_ET0_T_S3_S2_>:
  405da0:	55                   	push   %rbp
  405da1:	53                   	push   %rbx
  405da2:	48 83 ec 28          	sub    $0x28,%rsp
  405da6:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  405dad:	00 
  405dae:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  405db2:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  405db6:	4c 89 45 d0          	mov    %r8,-0x30(%rbp)
  405dba:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  405dbe:	48 89 c1             	mov    %rax,%rcx
  405dc1:	e8 fa fb ff ff       	callq  4059c0 <_ZSt12__miter_baseIPPxET_S2_>
  405dc6:	48 89 c3             	mov    %rax,%rbx
  405dc9:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  405dcd:	e8 ee fb ff ff       	callq  4059c0 <_ZSt12__miter_baseIPPxET_S2_>
  405dd2:	48 89 c1             	mov    %rax,%rcx
  405dd5:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
  405dd9:	49 89 c0             	mov    %rax,%r8
  405ddc:	48 89 da             	mov    %rbx,%rdx
  405ddf:	e8 bc fc ff ff       	callq  405aa0 <_ZSt14__copy_move_a2ILb0EPPxS1_ET1_T0_S3_S2_>
  405de4:	48 83 c4 28          	add    $0x28,%rsp
  405de8:	5b                   	pop    %rbx
  405de9:	5d                   	pop    %rbp
  405dea:	c3                   	retq   
  405deb:	90                   	nop
  405dec:	90                   	nop
  405ded:	90                   	nop
  405dee:	90                   	nop
  405def:	90                   	nop

0000000000405df0 <_ZSt4moveIRNSt6thread2idEEONSt16remove_referenceIT_E4typeEOS4_>:
  405df0:	55                   	push   %rbp
  405df1:	48 89 e5             	mov    %rsp,%rbp
  405df4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405df8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405dfc:	5d                   	pop    %rbp
  405dfd:	c3                   	retq   
  405dfe:	90                   	nop
  405dff:	90                   	nop

0000000000405e00 <_ZSt4moveIRSt5tupleIJPFvvEEEEONSt16remove_referenceIT_E4typeEOS6_>:
  405e00:	55                   	push   %rbp
  405e01:	48 89 e5             	mov    %rsp,%rbp
  405e04:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405e08:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405e0c:	5d                   	pop    %rbp
  405e0d:	c3                   	retq   
  405e0e:	90                   	nop
  405e0f:	90                   	nop

0000000000405e10 <_ZSt4moveIRSt6threadEONSt16remove_referenceIT_E4typeEOS3_>:
  405e10:	55                   	push   %rbp
  405e11:	48 89 e5             	mov    %rsp,%rbp
  405e14:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405e18:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405e1c:	5d                   	pop    %rbp
  405e1d:	c3                   	retq   
  405e1e:	90                   	nop
  405e1f:	90                   	nop

0000000000405e20 <_ZSt4swapINSt6thread2idEENSt9enable_ifIXsrSt6__and_IJSt6__not_ISt15__is_tuple_likeIT_EESt21is_move_constructibleIS6_ESt18is_move_assignableIS6_EEE5valueEvE4typeERS6_SG_>:
  405e20:	55                   	push   %rbp
  405e21:	48 89 e5             	mov    %rsp,%rbp
  405e24:	48 83 ec 30          	sub    $0x30,%rsp
  405e28:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405e2c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  405e30:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405e34:	e8 b7 ff ff ff       	callq  405df0 <_ZSt4moveIRNSt6thread2idEEONSt16remove_referenceIT_E4typeEOS4_>
  405e39:	48 8b 00             	mov    (%rax),%rax
  405e3c:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  405e40:	48 8b 45 18          	mov    0x18(%rbp),%rax
  405e44:	48 89 c1             	mov    %rax,%rcx
  405e47:	e8 a4 ff ff ff       	callq  405df0 <_ZSt4moveIRNSt6thread2idEEONSt16remove_referenceIT_E4typeEOS4_>
  405e4c:	48 89 c2             	mov    %rax,%rdx
  405e4f:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405e53:	48 8b 12             	mov    (%rdx),%rdx
  405e56:	48 89 10             	mov    %rdx,(%rax)
  405e59:	48 8d 45 f8          	lea    -0x8(%rbp),%rax
  405e5d:	48 89 c1             	mov    %rax,%rcx
  405e60:	e8 8b ff ff ff       	callq  405df0 <_ZSt4moveIRNSt6thread2idEEONSt16remove_referenceIT_E4typeEOS4_>
  405e65:	48 89 c2             	mov    %rax,%rdx
  405e68:	48 8b 45 18          	mov    0x18(%rbp),%rax
  405e6c:	48 8b 12             	mov    (%rdx),%rdx
  405e6f:	48 89 10             	mov    %rdx,(%rax)
  405e72:	90                   	nop
  405e73:	48 83 c4 30          	add    $0x30,%rsp
  405e77:	5d                   	pop    %rbp
  405e78:	c3                   	retq   
  405e79:	90                   	nop
  405e7a:	90                   	nop
  405e7b:	90                   	nop
  405e7c:	90                   	nop
  405e7d:	90                   	nop
  405e7e:	90                   	nop
  405e7f:	90                   	nop

0000000000405e80 <_ZSt7forwardINSt6thread8_InvokerISt5tupleIJPFvvEEEEEEOT_RNSt16remove_referenceIS7_E4typeE>:
  405e80:	55                   	push   %rbp
  405e81:	48 89 e5             	mov    %rsp,%rbp
  405e84:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405e88:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405e8c:	5d                   	pop    %rbp
  405e8d:	c3                   	retq   
  405e8e:	90                   	nop
  405e8f:	90                   	nop

0000000000405e90 <_ZSt7forwardIOPFvvEEOT_RNSt16remove_referenceIS3_E4typeE>:
  405e90:	55                   	push   %rbp
  405e91:	48 89 e5             	mov    %rsp,%rbp
  405e94:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405e98:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405e9c:	5d                   	pop    %rbp
  405e9d:	c3                   	retq   
  405e9e:	90                   	nop
  405e9f:	90                   	nop

0000000000405ea0 <_ZSt7forwardIPFvvEEOT_RNSt16remove_referenceIS2_E4typeE>:
  405ea0:	55                   	push   %rbp
  405ea1:	48 89 e5             	mov    %rsp,%rbp
  405ea4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405ea8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405eac:	5d                   	pop    %rbp
  405ead:	c3                   	retq   
  405eae:	90                   	nop
  405eaf:	90                   	nop

0000000000405eb0 <_ZSt7forwardIRFvvEEOT_RNSt16remove_referenceIS2_E4typeE>:
  405eb0:	55                   	push   %rbp
  405eb1:	48 89 e5             	mov    %rsp,%rbp
  405eb4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405eb8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405ebc:	5d                   	pop    %rbp
  405ebd:	c3                   	retq   
  405ebe:	90                   	nop
  405ebf:	90                   	nop

0000000000405ec0 <_ZSt7forwardIRKxEOT_RNSt16remove_referenceIS2_E4typeE>:
  405ec0:	55                   	push   %rbp
  405ec1:	48 89 e5             	mov    %rsp,%rbp
  405ec4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405ec8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405ecc:	5d                   	pop    %rbp
  405ecd:	c3                   	retq   
  405ece:	90                   	nop
  405ecf:	90                   	nop

0000000000405ed0 <_ZSt7forwardIRxEOT_RNSt16remove_referenceIS1_E4typeE>:
  405ed0:	55                   	push   %rbp
  405ed1:	48 89 e5             	mov    %rsp,%rbp
  405ed4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405ed8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405edc:	5d                   	pop    %rbp
  405edd:	c3                   	retq   
  405ede:	90                   	nop
  405edf:	90                   	nop

0000000000405ee0 <_ZSt7forwardISt6threadEOT_RNSt16remove_referenceIS1_E4typeE>:
  405ee0:	55                   	push   %rbp
  405ee1:	48 89 e5             	mov    %rsp,%rbp
  405ee4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405ee8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405eec:	5d                   	pop    %rbp
  405eed:	c3                   	retq   
  405eee:	90                   	nop
  405eef:	90                   	nop

0000000000405ef0 <_ZSt7forwardIbEOT_RNSt16remove_referenceIS0_E4typeE>:
  405ef0:	55                   	push   %rbp
  405ef1:	48 89 e5             	mov    %rsp,%rbp
  405ef4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405ef8:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405efc:	5d                   	pop    %rbp
  405efd:	c3                   	retq   
  405efe:	90                   	nop
  405eff:	90                   	nop

0000000000405f00 <_ZSt7forwardIxEOT_RNSt16remove_referenceIS0_E4typeE>:
  405f00:	55                   	push   %rbp
  405f01:	48 89 e5             	mov    %rsp,%rbp
  405f04:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405f08:	48 8b 45 10          	mov    0x10(%rbp),%rax
  405f0c:	5d                   	pop    %rbp
  405f0d:	c3                   	retq   
  405f0e:	90                   	nop
  405f0f:	90                   	nop

0000000000405f10 <_ZSt8_DestroyIPSt6threadEvT_S2_>:
  405f10:	55                   	push   %rbp
  405f11:	48 89 e5             	mov    %rsp,%rbp
  405f14:	48 83 ec 20          	sub    $0x20,%rsp
  405f18:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405f1c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  405f20:	48 8b 45 18          	mov    0x18(%rbp),%rax
  405f24:	48 89 c2             	mov    %rax,%rdx
  405f27:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405f2b:	e8 70 e1 ff ff       	callq  4040a0 <_ZNSt12_Destroy_auxILb0EE9__destroyIPSt6threadEEvT_S4_>
  405f30:	90                   	nop
  405f31:	48 83 c4 20          	add    $0x20,%rsp
  405f35:	5d                   	pop    %rbp
  405f36:	c3                   	retq   
  405f37:	90                   	nop
  405f38:	90                   	nop
  405f39:	90                   	nop
  405f3a:	90                   	nop
  405f3b:	90                   	nop
  405f3c:	90                   	nop
  405f3d:	90                   	nop
  405f3e:	90                   	nop
  405f3f:	90                   	nop

0000000000405f40 <_ZSt8_DestroyIPSt6threadS0_EvT_S2_RSaIT0_E>:
  405f40:	55                   	push   %rbp
  405f41:	48 89 e5             	mov    %rsp,%rbp
  405f44:	48 83 ec 20          	sub    $0x20,%rsp
  405f48:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405f4c:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  405f50:	4c 89 45 20          	mov    %r8,0x20(%rbp)
  405f54:	48 8b 45 18          	mov    0x18(%rbp),%rax
  405f58:	48 89 c2             	mov    %rax,%rdx
  405f5b:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405f5f:	e8 ac ff ff ff       	callq  405f10 <_ZSt8_DestroyIPSt6threadEvT_S2_>
  405f64:	90                   	nop
  405f65:	48 83 c4 20          	add    $0x20,%rsp
  405f69:	5d                   	pop    %rbp
  405f6a:	c3                   	retq   
  405f6b:	90                   	nop
  405f6c:	90                   	nop
  405f6d:	90                   	nop
  405f6e:	90                   	nop
  405f6f:	90                   	nop

0000000000405f70 <_ZSt8_DestroyISt6threadEvPT_>:
  405f70:	55                   	push   %rbp
  405f71:	48 89 e5             	mov    %rsp,%rbp
  405f74:	48 83 ec 20          	sub    $0x20,%rsp
  405f78:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  405f7c:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  405f80:	e8 4b f5 ff ff       	callq  4054d0 <_ZNSt6threadD1Ev>
  405f85:	90                   	nop
  405f86:	48 83 c4 20          	add    $0x20,%rsp
  405f8a:	5d                   	pop    %rbp
  405f8b:	c3                   	retq   
  405f8c:	90                   	nop
  405f8d:	90                   	nop
  405f8e:	90                   	nop
  405f8f:	90                   	nop

0000000000405f90 <_ZSt8__invokeIPFvvEJEENSt15__invoke_resultIT_JDpT0_EE4typeEOS3_DpOS4_>:
  405f90:	55                   	push   %rbp
  405f91:	53                   	push   %rbx
  405f92:	48 83 ec 38          	sub    $0x38,%rsp
  405f96:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  405f9d:	00 
  405f9e:	48 89 4d d0          	mov    %rcx,-0x30(%rbp)
  405fa2:	48 8b 4d d0          	mov    -0x30(%rbp),%rcx
  405fa6:	e8 f5 fe ff ff       	callq  405ea0 <_ZSt7forwardIPFvvEEOT_RNSt16remove_referenceIS2_E4typeE>
  405fab:	48 89 c2             	mov    %rax,%rdx
  405fae:	89 d9                	mov    %ebx,%ecx
  405fb0:	e8 6b fa ff ff       	callq  405a20 <_ZSt13__invoke_implIvPFvvEJEET_St14__invoke_otherOT0_DpOT1_>
  405fb5:	90                   	nop
  405fb6:	48 83 c4 38          	add    $0x38,%rsp
  405fba:	5b                   	pop    %rbx
  405fbb:	5d                   	pop    %rbp
  405fbc:	c3                   	retq   
  405fbd:	90                   	nop
  405fbe:	90                   	nop
  405fbf:	90                   	nop

0000000000405fc0 <_ZSt9make_pairIRxbESt4pairINSt17__decay_and_stripIT_E6__typeENS2_IT0_E6__typeEEOS3_OS6_>:
  405fc0:	55                   	push   %rbp
  405fc1:	53                   	push   %rbx
  405fc2:	48 83 ec 28          	sub    $0x28,%rsp
  405fc6:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  405fcd:	00 
  405fce:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  405fd2:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  405fd6:	4c 89 45 d0          	mov    %r8,-0x30(%rbp)
  405fda:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
  405fde:	48 89 c1             	mov    %rax,%rcx
  405fe1:	e8 0a ff ff ff       	callq  405ef0 <_ZSt7forwardIbEOT_RNSt16remove_referenceIS0_E4typeE>
  405fe6:	48 89 c3             	mov    %rax,%rbx
  405fe9:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  405fed:	48 89 c1             	mov    %rax,%rcx
  405ff0:	e8 db fe ff ff       	callq  405ed0 <_ZSt7forwardIRxEOT_RNSt16remove_referenceIS1_E4typeE>
  405ff5:	49 89 d8             	mov    %rbx,%r8
  405ff8:	48 89 c2             	mov    %rax,%rdx
  405ffb:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  405fff:	e8 9c e8 ff ff       	callq  4048a0 <_ZNSt4pairIxbEC1IRxbLb1EEEOT_OT0_>
  406004:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  406008:	48 83 c4 28          	add    $0x28,%rsp
  40600c:	5b                   	pop    %rbx
  40600d:	5d                   	pop    %rbp
  40600e:	c3                   	retq   
  40600f:	90                   	nop

0000000000406010 <_ZSt9make_pairIxbESt4pairINSt17__decay_and_stripIT_E6__typeENS1_IT0_E6__typeEEOS2_OS5_>:
  406010:	55                   	push   %rbp
  406011:	53                   	push   %rbx
  406012:	48 83 ec 28          	sub    $0x28,%rsp
  406016:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  40601d:	00 
  40601e:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  406022:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  406026:	4c 89 45 d0          	mov    %r8,-0x30(%rbp)
  40602a:	48 8b 45 d0          	mov    -0x30(%rbp),%rax
  40602e:	48 89 c1             	mov    %rax,%rcx
  406031:	e8 ba fe ff ff       	callq  405ef0 <_ZSt7forwardIbEOT_RNSt16remove_referenceIS0_E4typeE>
  406036:	48 89 c3             	mov    %rax,%rbx
  406039:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  40603d:	48 89 c1             	mov    %rax,%rcx
  406040:	e8 bb fe ff ff       	callq  405f00 <_ZSt7forwardIxEOT_RNSt16remove_referenceIS0_E4typeE>
  406045:	49 89 d8             	mov    %rbx,%r8
  406048:	48 89 c2             	mov    %rax,%rdx
  40604b:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  40604f:	e8 9c e8 ff ff       	callq  4048f0 <_ZNSt4pairIxbEC1IxbLb1EEEOT_OT0_>
  406054:	48 8b 45 c0          	mov    -0x40(%rbp),%rax
  406058:	48 83 c4 28          	add    $0x28,%rsp
  40605c:	5b                   	pop    %rbx
  40605d:	5d                   	pop    %rbp
  40605e:	c3                   	retq   
  40605f:	90                   	nop

0000000000406060 <_ZStanSt12memory_orderSt23__memory_order_modifier>:
  406060:	55                   	push   %rbp
  406061:	48 89 e5             	mov    %rsp,%rbp
  406064:	89 4d 10             	mov    %ecx,0x10(%rbp)
  406067:	89 55 18             	mov    %edx,0x18(%rbp)
  40606a:	8b 55 10             	mov    0x10(%rbp),%edx
  40606d:	8b 45 18             	mov    0x18(%rbp),%eax
  406070:	21 d0                	and    %edx,%eax
  406072:	5d                   	pop    %rbp
  406073:	c3                   	retq   
  406074:	90                   	nop
  406075:	90                   	nop
  406076:	90                   	nop
  406077:	90                   	nop
  406078:	90                   	nop
  406079:	90                   	nop
  40607a:	90                   	nop
  40607b:	90                   	nop
  40607c:	90                   	nop
  40607d:	90                   	nop
  40607e:	90                   	nop
  40607f:	90                   	nop

0000000000406080 <_ZSteqIPSt6threadEbRKSt13move_iteratorIT_ES6_>:
  406080:	55                   	push   %rbp
  406081:	53                   	push   %rbx
  406082:	48 83 ec 28          	sub    $0x28,%rsp
  406086:	48 8d ac 24 80 00 00 	lea    0x80(%rsp),%rbp
  40608d:	00 
  40608e:	48 89 4d c0          	mov    %rcx,-0x40(%rbp)
  406092:	48 89 55 c8          	mov    %rdx,-0x38(%rbp)
  406096:	48 8b 4d c0          	mov    -0x40(%rbp),%rcx
  40609a:	e8 31 d5 ff ff       	callq  4035d0 <_ZNKSt13move_iteratorIPSt6threadE4baseEv>
  40609f:	48 89 c3             	mov    %rax,%rbx
  4060a2:	48 8b 45 c8          	mov    -0x38(%rbp),%rax
  4060a6:	48 89 c1             	mov    %rax,%rcx
  4060a9:	e8 22 d5 ff ff       	callq  4035d0 <_ZNKSt13move_iteratorIPSt6threadE4baseEv>
  4060ae:	48 39 c3             	cmp    %rax,%rbx
  4060b1:	0f 94 c0             	sete   %al
  4060b4:	48 83 c4 28          	add    $0x28,%rsp
  4060b8:	5b                   	pop    %rbx
  4060b9:	5d                   	pop    %rbp
  4060ba:	c3                   	retq   
  4060bb:	90                   	nop
  4060bc:	90                   	nop
  4060bd:	90                   	nop
  4060be:	90                   	nop
  4060bf:	90                   	nop

00000000004060c0 <_ZSteqNSt6thread2idES0_>:
  4060c0:	55                   	push   %rbp
  4060c1:	48 89 e5             	mov    %rsp,%rbp
  4060c4:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4060c8:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4060cc:	48 8b 55 10          	mov    0x10(%rbp),%rdx
  4060d0:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4060d4:	48 39 c2             	cmp    %rax,%rdx
  4060d7:	0f 94 c0             	sete   %al
  4060da:	5d                   	pop    %rbp
  4060db:	c3                   	retq   
  4060dc:	90                   	nop
  4060dd:	90                   	nop
  4060de:	90                   	nop
  4060df:	90                   	nop

00000000004060e0 <_ZStneIPSt6threadEbRKSt13move_iteratorIT_ES6_>:
  4060e0:	55                   	push   %rbp
  4060e1:	48 89 e5             	mov    %rsp,%rbp
  4060e4:	48 83 ec 20          	sub    $0x20,%rsp
  4060e8:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  4060ec:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  4060f0:	48 8b 45 18          	mov    0x18(%rbp),%rax
  4060f4:	48 89 c2             	mov    %rax,%rdx
  4060f7:	48 8b 4d 10          	mov    0x10(%rbp),%rcx
  4060fb:	e8 80 ff ff ff       	callq  406080 <_ZSteqIPSt6threadEbRKSt13move_iteratorIT_ES6_>
  406100:	83 f0 01             	xor    $0x1,%eax
  406103:	48 83 c4 20          	add    $0x20,%rsp
  406107:	5d                   	pop    %rbp
  406108:	c3                   	retq   
  406109:	90                   	nop
  40610a:	90                   	nop
  40610b:	90                   	nop
  40610c:	90                   	nop
  40610d:	90                   	nop
  40610e:	90                   	nop
  40610f:	90                   	nop

0000000000406110 <_ZnwyPv>:
  406110:	55                   	push   %rbp
  406111:	48 89 e5             	mov    %rsp,%rbp
  406114:	48 89 4d 10          	mov    %rcx,0x10(%rbp)
  406118:	48 89 55 18          	mov    %rdx,0x18(%rbp)
  40611c:	48 8b 45 18          	mov    0x18(%rbp),%rax
  406120:	5d                   	pop    %rbp
  406121:	c3                   	retq   
  406122:	90                   	nop
  406123:	90                   	nop
  406124:	90                   	nop
  406125:	90                   	nop
  406126:	90                   	nop
  406127:	90                   	nop
  406128:	90                   	nop
  406129:	90                   	nop
  40612a:	90                   	nop
  40612b:	90                   	nop
  40612c:	90                   	nop
  40612d:	90                   	nop
  40612e:	90                   	nop
  40612f:	90                   	nop

0000000000406130 <__report_error>:
  406130:	56                   	push   %rsi
  406131:	53                   	push   %rbx
  406132:	48 83 ec 38          	sub    $0x38,%rsp
  406136:	48 8d 44 24 58       	lea    0x58(%rsp),%rax
  40613b:	48 89 cb             	mov    %rcx,%rbx
  40613e:	b9 02 00 00 00       	mov    $0x2,%ecx
  406143:	48 89 54 24 58       	mov    %rdx,0x58(%rsp)
  406148:	4c 89 44 24 60       	mov    %r8,0x60(%rsp)
  40614d:	4c 89 4c 24 68       	mov    %r9,0x68(%rsp)
  406152:	48 89 44 24 28       	mov    %rax,0x28(%rsp)
  406157:	e8 04 cd ff ff       	callq  402e60 <__acrt_iob_func>
  40615c:	41 b8 1b 00 00 00    	mov    $0x1b,%r8d
  406162:	ba 01 00 00 00       	mov    $0x1,%edx
  406167:	48 8d 0d 72 20 00 00 	lea    0x2072(%rip),%rcx        # 4081e0 <.rdata>
  40616e:	49 89 c1             	mov    %rax,%r9
  406171:	e8 72 cc ff ff       	callq  402de8 <fwrite>
  406176:	48 8b 74 24 28       	mov    0x28(%rsp),%rsi
  40617b:	b9 02 00 00 00       	mov    $0x2,%ecx
  406180:	e8 db cc ff ff       	callq  402e60 <__acrt_iob_func>
  406185:	48 89 da             	mov    %rbx,%rdx
  406188:	48 89 c1             	mov    %rax,%rcx
  40618b:	49 89 f0             	mov    %rsi,%r8
  40618e:	e8 1d cc ff ff       	callq  402db0 <vfprintf>
  406193:	e8 78 cc ff ff       	callq  402e10 <abort>
  406198:	90                   	nop
  406199:	90                   	nop
  40619a:	90                   	nop
  40619b:	90                   	nop
  40619c:	90                   	nop
  40619d:	90                   	nop
  40619e:	90                   	nop
  40619f:	90                   	nop

00000000004061a0 <register_frame_ctor>:
  4061a0:	e9 8b b3 ff ff       	jmpq   401530 <__gcc_register_frame>
  4061a5:	90                   	nop
  4061a6:	90                   	nop
  4061a7:	90                   	nop
  4061a8:	90                   	nop
  4061a9:	90                   	nop
  4061aa:	90                   	nop
  4061ab:	90                   	nop
  4061ac:	90                   	nop
  4061ad:	90                   	nop
  4061ae:	90                   	nop
  4061af:	90                   	nop

00000000004061b0 <__CTOR_LIST__>:
  4061b0:	ff                   	(bad)  
  4061b1:	ff                   	(bad)  
  4061b2:	ff                   	(bad)  
  4061b3:	ff                   	(bad)  
  4061b4:	ff                   	(bad)  
  4061b5:	ff                   	(bad)  
  4061b6:	ff                   	(bad)  
  4061b7:	ff                   	.byte 0xff

00000000004061b8 <.ctors>:
  4061b8:	23 18                	and    (%rax),%ebx
  4061ba:	40 00 00             	add    %al,(%rax)
  4061bd:	00 00                	add    %al,(%rax)
	...

00000000004061c0 <.ctors.65535>:
  4061c0:	a0 61 40 00 00 00 00 	movabs 0x4061,%al
  4061c7:	00 00 
  4061c9:	00 00                	add    %al,(%rax)
  4061cb:	00 00                	add    %al,(%rax)
  4061cd:	00 00                	add    %al,(%rax)
	...

00000000004061d0 <__DTOR_LIST__>:
  4061d0:	ff                   	(bad)  
  4061d1:	ff                   	(bad)  
  4061d2:	ff                   	(bad)  
  4061d3:	ff                   	(bad)  
  4061d4:	ff                   	(bad)  
  4061d5:	ff                   	(bad)  
  4061d6:	ff                   	(bad)  
  4061d7:	ff 00                	incl   (%rax)
  4061d9:	00 00                	add    %al,(%rax)
  4061db:	00 00                	add    %al,(%rax)
  4061dd:	00 00                	add    %al,(%rax)
	...
