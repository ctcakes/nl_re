
D:\Desktop\cs\test.dll:	file format coff-x86-64

Disassembly of section .helpTxt:

000000018133e000 <.helpTxt>:
18133e000: 8b 05 fa 4f 01 00           	movl	0x14ffa(%rip), %eax     # 0x181353000
18133e006: 4c 8b c9                    	movq	%rcx, %r9
18133e009: 48 8d 0d f0 4f 01 00        	leaq	0x14ff0(%rip), %rcx     # 0x181353000
18133e010: 4c 8b d9                    	movq	%rcx, %r11
18133e013: 4c 2b d8                    	subq	%rax, %r11
18133e016: 4d 8b 93 e0 9f cf 00        	movq	0xcf9fe0(%r11), %r10
18133e01d: 4d 3b 93 e8 9f cf 00        	cmpq	0xcf9fe8(%r11), %r10
18133e024: 75 20                       	jne	0x18133e046 <.helpTxt+0x46>
18133e026: 8b 05 d4 4f 01 00           	movl	0x14fd4(%rip), %eax     # 0x181353000
18133e02c: 4d 8b c1                    	movq	%r9, %r8
18133e02f: 48 2b c8                    	subq	%rax, %rcx
18133e032: 49 8b d2                    	movq	%r10, %rdx
18133e035: 48 8d 81 30 c5 08 00        	leaq	0x8c530(%rcx), %rax
18133e03c: 49 8d 8b d8 9f cf 00        	leaq	0xcf9fd8(%r11), %rcx
18133e043: 48 ff e0                    	jmpq	*%rax
18133e046: 49 8b c2                    	movq	%r10, %rax
18133e049: ba 09 00 00 00              	movl	$0x9, %edx
18133e04e: 66 90                       	nop
18133e050: 49 8b 09                    	movq	(%r9), %rcx
18133e053: 4d 8d 49 08                 	leaq	0x8(%r9), %r9
18133e057: 48 89 08                    	movq	%rcx, (%rax)
18133e05a: 48 8d 40 08                 	leaq	0x8(%rax), %rax
18133e05e: 48 83 ea 01                 	subq	$0x1, %rdx
18133e062: 75 ec                       	jne	0x18133e050 <.helpTxt+0x50>
18133e064: 49 8d 42 48                 	leaq	0x48(%r10), %rax
18133e068: 49 89 83 e0 9f cf 00        	movq	%rax, 0xcf9fe0(%r11)
18133e06f: c3                          	retq
18133e070: 48 39 15 a1 4f 01 00        	cmpq	%rdx, 0x14fa1(%rip)     # 0x181353018
18133e077: 75 22                       	jne	0x18133e09b <.helpTxt+0x9b>
18133e079: 48 8b 05 a0 4f 01 00        	movq	0x14fa0(%rip), %rax     # 0x181353020
18133e080: 49 3b c0                    	cmpq	%r8, %rax
18133e083: 75 16                       	jne	0x18133e09b <.helpTxt+0x9b>
18133e085: 48 39 0d 84 4f 01 00        	cmpq	%rcx, 0x14f84(%rip)     # 0x181353010
18133e08c: 74 08                       	je	0x18133e096 <.helpTxt+0x96>
18133e08e: 48 8d 05 bb 31 01 00        	leaq	0x131bb(%rip), %rax     # 0x181351250
18133e095: c3                          	retq
18133e096: 49 3b c0                    	cmpq	%r8, %rax
18133e099: 74 0e                       	je	0x18133e0a9 <.helpTxt+0xa9>
18133e09b: c6 05 6c 4f 01 00 00        	movb	$0x0, 0x14f6c(%rip)     # 0x18135300e
18133e0a2: c6 05 66 4f 01 00 00        	movb	$0x0, 0x14f66(%rip)     # 0x18135300f
18133e0a9: 48 89 15 68 4f 01 00        	movq	%rdx, 0x14f68(%rip)     # 0x181353018
18133e0b0: 33 c0                       	xorl	%eax, %eax
18133e0b2: 4c 89 05 67 4f 01 00        	movq	%r8, 0x14f67(%rip)      # 0x181353020
18133e0b9: 48 89 0d 50 4f 01 00        	movq	%rcx, 0x14f50(%rip)     # 0x181353010
18133e0c0: c6 05 45 4f 01 00 01        	movb	$0x1, 0x14f45(%rip)     # 0x18135300c
18133e0c7: c3                          	retq
18133e0c8: cc                          	int3
18133e0c9: cc                          	int3
18133e0ca: cc                          	int3
18133e0cb: cc                          	int3
18133e0cc: cc                          	int3
18133e0cd: cc                          	int3
18133e0ce: cc                          	int3
18133e0cf: cc                          	int3
18133e0d0: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
18133e0d5: 57                          	pushq	%rdi
18133e0d6: 48 83 ec 20                 	subq	$0x20, %rsp
18133e0da: 44 8b 05 1f 4f 01 00        	movl	0x14f1f(%rip), %r8d     # 0x181353000
18133e0e1: 48 8d 3d 18 4f 01 00        	leaq	0x14f18(%rip), %rdi     # 0x181353000
18133e0e8: 48 8b da                    	movq	%rdx, %rbx
18133e0eb: 48 8b c7                    	movq	%rdi, %rax
18133e0ee: 49 2b c0                    	subq	%r8, %rax
18133e0f1: ba 01 00 00 00              	movl	$0x1, %edx
18133e0f6: 48 05 80 e6 47 00           	addq	$0x47e680, %rax         # imm = 0x47E680
18133e0fc: 4c 8d 05 6d 31 01 00        	leaq	0x1316d(%rip), %r8      # 0x181351270
18133e103: ff d0                       	callq	*%rax
18133e105: 49 bb ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %r11 # imm = 0x7FFFFFFDFFFF
18133e10f: 48 8d 88 00 00 ff ff        	leaq	-0x10000(%rax), %rcx
18133e116: 49 3b cb                    	cmpq	%r11, %rcx
18133e119: 76 12                       	jbe	0x18133e12d <.helpTxt+0x12d>
18133e11b: 48 8d 05 56 31 01 00        	leaq	0x13156(%rip), %rax     # 0x181351278
18133e122: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133e127: 48 83 c4 20                 	addq	$0x20, %rsp
18133e12b: 5f                          	popq	%rdi
18133e12c: c3                          	retq
18133e12d: 48 8b 00                    	movq	(%rax), %rax
18133e130: 48 89 03                    	movq	%rax, (%rbx)
18133e133: 48 05 00 00 ff ff           	addq	$-0x10000, %rax         # imm = 0xFFFF0000
18133e139: 49 3b c3                    	cmpq	%r11, %rax
18133e13c: 0f 87 0d 01 00 00           	ja	0x18133e24f <.helpTxt+0x24f>
18133e142: 8b 05 b8 4e 01 00           	movl	0x14eb8(%rip), %eax     # 0x181353000
18133e148: 48 8b 0b                    	movq	(%rbx), %rcx
18133e14b: 48 2b f8                    	subq	%rax, %rdi
18133e14e: 48 3b 8f 10 fa cc 00        	cmpq	0xccfa10(%rdi), %rcx
18133e155: 0f 85 f4 00 00 00           	jne	0x18133e24f <.helpTxt+0x24f>
18133e15b: 48 8b 51 40                 	movq	0x40(%rcx), %rdx
18133e15f: 48 89 53 08                 	movq	%rdx, 0x8(%rbx)
18133e163: 48 8d 82 00 00 ff ff        	leaq	-0x10000(%rdx), %rax
18133e16a: 49 3b c3                    	cmpq	%r11, %rax
18133e16d: 76 12                       	jbe	0x18133e181 <.helpTxt+0x181>
18133e16f: 48 8d 05 4a 31 01 00        	leaq	0x1314a(%rip), %rax     # 0x1813512c0
18133e176: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133e17b: 48 83 c4 20                 	addq	$0x20, %rsp
18133e17f: 5f                          	popq	%rdi
18133e180: c3                          	retq
18133e181: 48 8b 42 40                 	movq	0x40(%rdx), %rax
18133e185: 48 89 43 10                 	movq	%rax, 0x10(%rbx)
18133e189: 48 05 00 00 ff ff           	addq	$-0x10000, %rax         # imm = 0xFFFF0000
18133e18f: 49 3b c3                    	cmpq	%r11, %rax
18133e192: 76 12                       	jbe	0x18133e1a6 <.helpTxt+0x1a6>
18133e194: 48 8d 05 45 31 01 00        	leaq	0x13145(%rip), %rax     # 0x1813512e0
18133e19b: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133e1a0: 48 83 c4 20                 	addq	$0x20, %rsp
18133e1a4: 5f                          	popq	%rdi
18133e1a5: c3                          	retq
18133e1a6: 44 8b 49 30                 	movl	0x30(%rcx), %r9d
18133e1aa: 44 89 4b 28                 	movl	%r9d, 0x28(%rbx)
18133e1ae: 4c 8b 51 38                 	movq	0x38(%rcx), %r10
18133e1b2: 4c 89 53 18                 	movq	%r10, 0x18(%rbx)
18133e1b6: 48 8b 41 08                 	movq	0x8(%rcx), %rax
18133e1ba: 48 89 43 20                 	movq	%rax, 0x20(%rbx)
18133e1be: 41 81 f9 00 01 00 00        	cmpl	$0x100, %r9d            # imm = 0x100
18133e1c5: 77 76                       	ja	0x18133e23d <.helpTxt+0x23d>
18133e1c7: 45 85 c9                    	testl	%r9d, %r9d
18133e1ca: 74 1e                       	je	0x18133e1ea <.helpTxt+0x1ea>
18133e1cc: 49 8d 82 00 00 ff ff        	leaq	-0x10000(%r10), %rax
18133e1d3: 49 3b c3                    	cmpq	%r11, %rax
18133e1d6: 76 12                       	jbe	0x18133e1ea <.helpTxt+0x1ea>
18133e1d8: 48 8d 05 41 31 01 00        	leaq	0x13141(%rip), %rax     # 0x181351320
18133e1df: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133e1e4: 48 83 c4 20                 	addq	$0x20, %rsp
18133e1e8: 5f                          	popq	%rdi
18133e1e9: c3                          	retq
18133e1ea: 33 d2                       	xorl	%edx, %edx
18133e1ec: 45 85 c9                    	testl	%r9d, %r9d
18133e1ef: 7e 2d                       	jle	0x18133e21e <.helpTxt+0x21e>
18133e1f1: 8d 04 d5 08 00 00 00        	leal	0x8(,%rdx,8), %eax
18133e1f8: 4e 8b 04 10                 	movq	(%rax,%r10), %r8
18133e1fc: 49 8d 80 00 00 ff ff        	leaq	-0x10000(%r8), %rax
18133e203: 49 3b c3                    	cmpq	%r11, %rax
18133e206: 77 23                       	ja	0x18133e22b <.helpTxt+0x22b>
18133e208: 49 8b 40 18                 	movq	0x18(%r8), %rax
18133e20c: 48 2d 00 00 01 00           	subq	$0x10000, %rax          # imm = 0x10000
18133e212: 49 3b c3                    	cmpq	%r11, %rax
18133e215: 77 14                       	ja	0x18133e22b <.helpTxt+0x22b>
18133e217: ff c2                       	incl	%edx
18133e219: 41 3b d1                    	cmpl	%r9d, %edx
18133e21c: 7c d3                       	jl	0x18133e1f1 <.helpTxt+0x1f1>
18133e21e: 33 c0                       	xorl	%eax, %eax
18133e220: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133e225: 48 83 c4 20                 	addq	$0x20, %rsp
18133e229: 5f                          	popq	%rdi
18133e22a: c3                          	retq
18133e22b: 48 8d 05 0e 31 01 00        	leaq	0x1310e(%rip), %rax     # 0x181351340
18133e232: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133e237: 48 83 c4 20                 	addq	$0x20, %rsp
18133e23b: 5f                          	popq	%rdi
18133e23c: c3                          	retq
18133e23d: 48 8d 05 bc 30 01 00        	leaq	0x130bc(%rip), %rax     # 0x181351300
18133e244: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133e249: 48 83 c4 20                 	addq	$0x20, %rsp
18133e24d: 5f                          	popq	%rdi
18133e24e: c3                          	retq
18133e24f: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133e254: 48 8d 05 45 30 01 00        	leaq	0x13045(%rip), %rax     # 0x1813512a0
18133e25b: 48 83 c4 20                 	addq	$0x20, %rsp
18133e25f: 5f                          	popq	%rdi
18133e260: c3                          	retq
18133e261: cc                          	int3
18133e262: cc                          	int3
18133e263: cc                          	int3
18133e264: cc                          	int3
18133e265: cc                          	int3
18133e266: cc                          	int3
18133e267: cc                          	int3
18133e268: cc                          	int3
18133e269: cc                          	int3
18133e26a: cc                          	int3
18133e26b: cc                          	int3
18133e26c: cc                          	int3
18133e26d: cc                          	int3
18133e26e: cc                          	int3
18133e26f: cc                          	int3
18133e270: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
18133e275: 48 89 74 24 10              	movq	%rsi, 0x10(%rsp)
18133e27a: 57                          	pushq	%rdi
18133e27b: 48 83 ec 20                 	subq	$0x20, %rsp
18133e27f: 44 8b 05 7a 4d 01 00        	movl	0x14d7a(%rip), %r8d     # 0x181353000
18133e286: 48 8d 1d 73 4d 01 00        	leaq	0x14d73(%rip), %rbx     # 0x181353000
18133e28d: 48 8b c3                    	movq	%rbx, %rax
18133e290: 48 8b fa                    	movq	%rdx, %rdi
18133e293: 49 2b c0                    	subq	%r8, %rax
18133e296: 48 8b f1                    	movq	%rcx, %rsi
18133e299: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133e29f: ff d0                       	callq	*%rax
18133e2a1: 8b 05 59 4d 01 00           	movl	0x14d59(%rip), %eax     # 0x181353000
18133e2a7: 48 8b d7                    	movq	%rdi, %rdx
18133e2aa: 48 2b d8                    	subq	%rax, %rbx
18133e2ad: 48 8b ce                    	movq	%rsi, %rcx
18133e2b0: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
18133e2b7: ff d0                       	callq	*%rax
18133e2b9: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133e2be: b8 02 00 00 00              	movl	$0x2, %eax
18133e2c3: 48 8b 74 24 38              	movq	0x38(%rsp), %rsi
18133e2c8: 48 83 c4 20                 	addq	$0x20, %rsp
18133e2cc: 5f                          	popq	%rdi
18133e2cd: c3                          	retq
18133e2ce: cc                          	int3
18133e2cf: cc                          	int3
18133e2d0: 89 54 24 10                 	movl	%edx, 0x10(%rsp)
18133e2d4: 55                          	pushq	%rbp
18133e2d5: 53                          	pushq	%rbx
18133e2d6: 56                          	pushq	%rsi
18133e2d7: 57                          	pushq	%rdi
18133e2d8: 48 8d ac 24 18 fc ff ff     	leaq	-0x3e8(%rsp), %rbp
18133e2e0: 48 81 ec e8 04 00 00        	subq	$0x4e8, %rsp            # imm = 0x4E8
18133e2e7: 0f 57 c0                    	xorps	%xmm0, %xmm0
18133e2ea: 48 8d 95 60 01 00 00        	leaq	0x160(%rbp), %rdx
18133e2f1: 0f 11 85 60 01 00 00        	movups	%xmm0, 0x160(%rbp)
18133e2f8: 48 8b f1                    	movq	%rcx, %rsi
18133e2fb: 0f 11 85 70 01 00 00        	movups	%xmm0, 0x170(%rbp)
18133e302: 0f 11 85 80 01 00 00        	movups	%xmm0, 0x180(%rbp)
18133e309: e8 c2 fd ff ff              	callq	0x18133e0d0 <.helpTxt+0xd0>
18133e30e: 48 8d 3d eb 4c 01 00        	leaq	0x14ceb(%rip), %rdi     # 0x181353000
18133e315: 48 8b d8                    	movq	%rax, %rbx
18133e318: 48 85 c0                    	testq	%rax, %rax
18133e31b: 74 41                       	je	0x18133e35e <.helpTxt+0x35e>
18133e31d: 8b 15 dd 4c 01 00           	movl	0x14cdd(%rip), %edx     # 0x181353000
18133e323: 48 8b cf                    	movq	%rdi, %rcx
18133e326: 48 2b ca                    	subq	%rdx, %rcx
18133e329: 48 8d 91 d0 f4 47 00        	leaq	0x47f4d0(%rcx), %rdx
18133e330: 48 8b ce                    	movq	%rsi, %rcx
18133e333: ff d2                       	callq	*%rdx
18133e335: 8b 0d c5 4c 01 00           	movl	0x14cc5(%rip), %ecx     # 0x181353000
18133e33b: 48 8b d3                    	movq	%rbx, %rdx
18133e33e: 48 2b f9                    	subq	%rcx, %rdi
18133e341: 48 8b ce                    	movq	%rsi, %rcx
18133e344: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133e34b: ff d0                       	callq	*%rax
18133e34d: b8 02 00 00 00              	movl	$0x2, %eax
18133e352: 48 81 c4 e8 04 00 00        	addq	$0x4e8, %rsp            # imm = 0x4E8
18133e359: 5f                          	popq	%rdi
18133e35a: 5e                          	popq	%rsi
18133e35b: 5b                          	popq	%rbx
18133e35c: 5d                          	popq	%rbp
18133e35d: c3                          	retq
18133e35e: 8b 0d 9c 4c 01 00           	movl	0x14c9c(%rip), %ecx     # 0x181353000
18133e364: 48 8b c7                    	movq	%rdi, %rax
18133e367: 48 2b c1                    	subq	%rcx, %rax
18133e36a: 83 b8 1c fa cc 00 00        	cmpl	$0x0, 0xccfa1c(%rax)
18133e371: 7f 44                       	jg	0x18133e3b7 <.helpTxt+0x3b7>
18133e373: 8b 0d 87 4c 01 00           	movl	0x14c87(%rip), %ecx     # 0x181353000
18133e379: 48 8b c7                    	movq	%rdi, %rax
18133e37c: 48 2b c1                    	subq	%rcx, %rax
18133e37f: 48 8b ce                    	movq	%rsi, %rcx
18133e382: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133e388: ff d0                       	callq	*%rax
18133e38a: 8b 05 70 4c 01 00           	movl	0x14c70(%rip), %eax     # 0x181353000
18133e390: 48 8d 15 69 31 01 00        	leaq	0x13169(%rip), %rdx     # 0x181351500
18133e397: 48 2b f8                    	subq	%rax, %rdi
18133e39a: 48 8b ce                    	movq	%rsi, %rcx
18133e39d: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133e3a4: ff d0                       	callq	*%rax
18133e3a6: b8 02 00 00 00              	movl	$0x2, %eax
18133e3ab: 48 81 c4 e8 04 00 00        	addq	$0x4e8, %rsp            # imm = 0x4E8
18133e3b2: 5f                          	popq	%rdi
18133e3b3: 5e                          	popq	%rsi
18133e3b4: 5b                          	popq	%rbx
18133e3b5: 5d                          	popq	%rbp
18133e3b6: c3                          	retq
18133e3b7: 8b 05 43 4c 01 00           	movl	0x14c43(%rip), %eax     # 0x181353000
18133e3bd: 4c 89 a4 24 10 05 00 00     	movq	%r12, 0x510(%rsp)
18133e3c5: 4c 8b e7                    	movq	%rdi, %r12
18133e3c8: 4c 2b e0                    	subq	%rax, %r12
18133e3cb: 4c 89 b4 24 d8 04 00 00     	movq	%r14, 0x4d8(%rsp)
18133e3d3: 49 81 c4 40 e1 47 00        	addq	$0x47e140, %r12         # imm = 0x47E140
18133e3da: 4c 89 bc 24 d0 04 00 00     	movq	%r15, 0x4d0(%rsp)
18133e3e2: 45 33 ff                    	xorl	%r15d, %r15d
18133e3e5: 4c 8d 75 98                 	leaq	-0x68(%rbp), %r14
18133e3e9: 41 8b df                    	movl	%r15d, %ebx
18133e3ec: 0f 1f 40 00                 	nopl	(%rax)
18133e3f0: 8d 53 02                    	leal	0x2(%rbx), %edx
18133e3f3: 48 8b ce                    	movq	%rsi, %rcx
18133e3f6: 41 ff d4                    	callq	*%r12
18133e3f9: 0f 57 c9                    	xorps	%xmm1, %xmm1
18133e3fc: f2 0f 5a c8                 	cvtsd2ss	%xmm0, %xmm1
18133e400: 66 0f 7e c8                 	movd	%xmm1, %eax
18133e404: f3 41 0f 11 0e              	movss	%xmm1, (%r14)
18133e409: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
18133e40e: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
18133e413: 0f 84 b9 09 00 00           	je	0x18133edd2 <.helpTxt+0xdd2>
18133e419: ff c3                       	incl	%ebx
18133e41b: 49 83 c6 04                 	addq	$0x4, %r14
18133e41f: 83 fb 0d                    	cmpl	$0xd, %ebx
18133e422: 7c cc                       	jl	0x18133e3f0 <.helpTxt+0x3f0>
18133e424: f3 0f 10 4d 98              	movss	-0x68(%rbp), %xmm1
18133e429: f3 44 0f 2c f1              	cvttss2si	%xmm1, %r14d
18133e42e: 66 41 0f 6e c6              	movd	%r14d, %xmm0
18133e433: 0f 5b c0                    	cvtdq2ps	%xmm0, %xmm0
18133e436: 0f 2e c8                    	ucomiss	%xmm0, %xmm1
18133e439: 0f 8a 56 09 00 00           	jp	0x18133ed95 <.helpTxt+0xd95>
18133e43f: 0f 85 50 09 00 00           	jne	0x18133ed95 <.helpTxt+0xd95>
18133e445: 41 8d 46 d5                 	leal	-0x2b(%r14), %eax
18133e449: 83 f8 05                    	cmpl	$0x5, %eax
18133e44c: 0f 87 43 09 00 00           	ja	0x18133ed95 <.helpTxt+0xd95>
18133e452: f3 0f 10 15 42 34 01 00     	movss	0x13442(%rip), %xmm2    # 0x18135189c
18133e45a: 48 8d 4d 9c                 	leaq	-0x64(%rbp), %rcx
18133e45e: f3 0f 10 0d 1a 34 01 00     	movss	0x1341a(%rip), %xmm1    # 0x181351880
18133e466: b8 01 00 00 00              	movl	$0x1, %eax
18133e46b: 0f 1f 44 00 00              	nopl	(%rax,%rax)
18133e470: f3 0f 10 01                 	movss	(%rcx), %xmm0
18133e474: 0f 2f d0                    	comiss	%xmm0, %xmm2
18133e477: 0f 87 db 08 00 00           	ja	0x18133ed58 <.helpTxt+0xd58>
18133e47d: 0f 2f c1                    	comiss	%xmm1, %xmm0
18133e480: 0f 87 d2 08 00 00           	ja	0x18133ed58 <.helpTxt+0xd58>
18133e486: ff c0                       	incl	%eax
18133e488: 48 83 c1 04                 	addq	$0x4, %rcx
18133e48c: 83 f8 03                    	cmpl	$0x3, %eax
18133e48f: 7e df                       	jle	0x18133e470 <.helpTxt+0x470>
18133e491: f3 0f 10 15 ff 33 01 00     	movss	0x133ff(%rip), %xmm2    # 0x181351898
18133e499: 48 8d 4d a8                 	leaq	-0x58(%rbp), %rcx
18133e49d: f3 0f 10 0d cf 33 01 00     	movss	0x133cf(%rip), %xmm1    # 0x181351874
18133e4a5: b8 04 00 00 00              	movl	$0x4, %eax
18133e4aa: 66 0f 1f 44 00 00           	nopw	(%rax,%rax)
18133e4b0: f3 0f 10 01                 	movss	(%rcx), %xmm0
18133e4b4: 0f 2f d0                    	comiss	%xmm0, %xmm2
18133e4b7: 0f 87 5e 08 00 00           	ja	0x18133ed1b <.helpTxt+0xd1b>
18133e4bd: 0f 2f c1                    	comiss	%xmm1, %xmm0
18133e4c0: 0f 87 55 08 00 00           	ja	0x18133ed1b <.helpTxt+0xd1b>
18133e4c6: ff c0                       	incl	%eax
18133e4c8: 48 83 c1 04                 	addq	$0x4, %rcx
18133e4cc: 83 f8 06                    	cmpl	$0x6, %eax
18133e4cf: 7e df                       	jle	0x18133e4b0 <.helpTxt+0x4b0>
18133e4d1: 44 0f 29 8c 24 90 04 00 00  	movaps	%xmm9, 0x490(%rsp)
18133e4da: 45 0f 57 c9                 	xorps	%xmm9, %xmm9
18133e4de: 44 0f 29 94 24 80 04 00 00  	movaps	%xmm10, 0x480(%rsp)
18133e4e7: f3 44 0f 10 55 b4           	movss	-0x4c(%rbp), %xmm10
18133e4ed: 45 0f 2f ca                 	comiss	%xmm10, %xmm9
18133e4f1: 44 0f 29 b4 24 40 04 00 00  	movaps	%xmm14, 0x440(%rsp)
18133e4fa: 44 0f 29 bc 24 30 04 00 00  	movaps	%xmm15, 0x430(%rsp)
18133e503: 0f 83 d5 07 00 00           	jae	0x18133ecde <.helpTxt+0xcde>
18133e509: 44 0f 2f 15 67 33 01 00     	comiss	0x13367(%rip), %xmm10   # 0x181351878
18133e511: 0f 87 c7 07 00 00           	ja	0x18133ecde <.helpTxt+0xcde>
18133e517: f3 0f 10 05 69 33 01 00     	movss	0x13369(%rip), %xmm0    # 0x181351888
18133e51f: f3 44 0f 10 7d b8           	movss	-0x48(%rbp), %xmm15
18133e525: 41 0f 2f c7                 	comiss	%xmm15, %xmm0
18133e529: 0f 87 af 07 00 00           	ja	0x18133ecde <.helpTxt+0xcde>
18133e52f: 44 0f 2f 3d e5 32 01 00     	comiss	0x132e5(%rip), %xmm15   # 0x18135181c
18133e537: 0f 87 a1 07 00 00           	ja	0x18133ecde <.helpTxt+0xcde>
18133e53d: f3 44 0f 10 75 bc           	movss	-0x44(%rbp), %xmm14
18133e543: 45 0f 2f ce                 	comiss	%xmm14, %xmm9
18133e547: 0f 83 91 07 00 00           	jae	0x18133ecde <.helpTxt+0xcde>
18133e54d: 44 0f 2f 35 07 33 01 00     	comiss	0x13307(%rip), %xmm14   # 0x18135185c
18133e555: 0f 87 83 07 00 00           	ja	0x18133ecde <.helpTxt+0xcde>
18133e55b: 8b 0d 9f 4a 01 00           	movl	0x14a9f(%rip), %ecx     # 0x181353000
18133e561: 48 8b c7                    	movq	%rdi, %rax
18133e564: 48 2b c1                    	subq	%rcx, %rax
18133e567: 4c 89 ac 24 e0 04 00 00     	movq	%r13, 0x4e0(%rsp)
18133e56f: 48 05 60 0b 3a 00           	addq	$0x3a0b60, %rax         # imm = 0x3A0B60
18133e575: 4c 89 bd 28 04 00 00        	movq	%r15, 0x428(%rbp)
18133e57c: 48 8d 8d 28 04 00 00        	leaq	0x428(%rbp), %rcx
18133e583: ff d0                       	callq	*%rax
18133e585: 48 8b 85 28 04 00 00        	movq	0x428(%rbp), %rax
18133e58c: 48 bb ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rbx # imm = 0x7FFFFFFDFFFF
18133e596: 48 05 00 00 ff ff           	addq	$-0x10000, %rax         # imm = 0xFFFF0000
18133e59c: 48 3b c3                    	cmpq	%rbx, %rax
18133e59f: 0f 87 25 07 00 00           	ja	0x18133ecca <.helpTxt+0xcca>
18133e5a5: 8b 0d 55 4a 01 00           	movl	0x14a55(%rip), %ecx     # 0x181353000
18133e5ab: 48 8b c7                    	movq	%rdi, %rax
18133e5ae: 48 2b c1                    	subq	%rcx, %rax
18133e5b1: 48 8d 8d 28 04 00 00        	leaq	0x428(%rbp), %rcx
18133e5b8: 48 05 50 0c 3a 00           	addq	$0x3a0c50, %rax         # imm = 0x3A0C50
18133e5be: ff d0                       	callq	*%rax
18133e5c0: 4c 8b e8                    	movq	%rax, %r13
18133e5c3: 48 8d 88 00 00 ff ff        	leaq	-0x10000(%rax), %rcx
18133e5ca: 48 3b cb                    	cmpq	%rbx, %rcx
18133e5cd: 0f 87 f7 06 00 00           	ja	0x18133ecca <.helpTxt+0xcca>
18133e5d3: 44 0f 29 9c 24 70 04 00 00  	movaps	%xmm11, 0x470(%rsp)
18133e5dc: f3 44 0f 10 5d c0           	movss	-0x40(%rbp), %xmm11
18133e5e2: 44 0f 29 a4 24 60 04 00 00  	movaps	%xmm12, 0x460(%rsp)
18133e5eb: 41 0f 28 d3                 	movaps	%xmm11, %xmm2
18133e5ef: f3 44 0f 10 65 c4           	movss	-0x3c(%rbp), %xmm12
18133e5f5: f3 41 0f 59 d3              	mulss	%xmm11, %xmm2
18133e5fa: 41 0f 28 c4                 	movaps	%xmm12, %xmm0
18133e5fe: f3 41 0f 59 c4              	mulss	%xmm12, %xmm0
18133e603: f3 41 0f 58 d1              	addss	%xmm9, %xmm2
18133e608: 44 0f 29 ac 24 50 04 00 00  	movaps	%xmm13, 0x450(%rsp)
18133e611: f3 44 0f 10 6d c8           	movss	-0x38(%rbp), %xmm13
18133e617: 41 0f 28 cd                 	movaps	%xmm13, %xmm1
18133e61b: f3 41 0f 59 cd              	mulss	%xmm13, %xmm1
18133e620: f3 0f 58 d0                 	addss	%xmm0, %xmm2
18133e624: f3 0f 10 05 ec 31 01 00     	movss	0x131ec(%rip), %xmm0    # 0x181351818
18133e62c: f3 0f 58 d1                 	addss	%xmm1, %xmm2
18133e630: 0f 2f c2                    	comiss	%xmm2, %xmm0
18133e633: 0f 87 54 06 00 00           	ja	0x18133ec8d <.helpTxt+0xc8d>
18133e639: 0f 2f 15 e0 31 01 00        	comiss	0x131e0(%rip), %xmm2    # 0x181351820
18133e640: 0f 87 47 06 00 00           	ja	0x18133ec8d <.helpTxt+0xc8d>
18133e646: 44 8b a5 18 04 00 00        	movl	0x418(%rbp), %r12d
18133e64d: f3 0f 10 0d db 31 01 00     	movss	0x131db(%rip), %xmm1    # 0x181351830
18133e655: 44 0f 29 84 24 a0 04 00 00  	movaps	%xmm8, 0x4a0(%rsp)
18133e65e: f3 44 0f 10 45 a4           	movss	-0x5c(%rbp), %xmm8
18133e664: 0f 29 b4 24 c0 04 00 00     	movaps	%xmm6, 0x4c0(%rsp)
18133e66c: f3 0f 10 75 9c              	movss	-0x64(%rbp), %xmm6
18133e671: 0f 29 bc 24 b0 04 00 00     	movaps	%xmm7, 0x4b0(%rsp)
18133e679: f3 0f 10 7d a0              	movss	-0x60(%rbp), %xmm7
18133e67e: f3 0f 11 7c 24 74           	movss	%xmm7, 0x74(%rsp)
18133e684: f3 0f 11 74 24 70           	movss	%xmm6, 0x70(%rsp)
18133e68a: f3 44 0f 11 44 24 78        	movss	%xmm8, 0x78(%rsp)
18133e691: 45 85 e4                    	testl	%r12d, %r12d
18133e694: 74 27                       	je	0x18133e6bd <.helpTxt+0x6bd>
18133e696: f3 0f 10 0d a2 31 01 00     	movss	0x131a2(%rip), %xmm1    # 0x181351840
18133e69e: f3 0f 11 4c 24 50           	movss	%xmm1, 0x50(%rsp)
18133e6a4: 0f 28 c1                    	movaps	%xmm1, %xmm0
18133e6a7: f3 0f 11 4c 24 54           	movss	%xmm1, 0x54(%rsp)
18133e6ad: f3 0f 11 4c 24 58           	movss	%xmm1, 0x58(%rsp)
18133e6b3: f3 0f 10 0d 9d 31 01 00     	movss	0x1319d(%rip), %xmm1    # 0x181351858
18133e6bb: eb 1d                       	jmp	0x18133e6da <.helpTxt+0x6da>
18133e6bd: f3 0f 11 4c 24 50           	movss	%xmm1, 0x50(%rsp)
18133e6c3: 0f 28 c1                    	movaps	%xmm1, %xmm0
18133e6c6: f3 0f 11 4c 24 54           	movss	%xmm1, 0x54(%rsp)
18133e6cc: f3 0f 11 4c 24 58           	movss	%xmm1, 0x58(%rsp)
18133e6d2: f3 0f 10 0d 86 31 01 00     	movss	0x13186(%rip), %xmm1    # 0x181351860
18133e6da: 0f 57 05 bf 31 01 00        	xorps	0x131bf(%rip), %xmm0    # 0x1813518a0
18133e6e1: f3 0f 11 44 24 60           	movss	%xmm0, 0x60(%rsp)
18133e6e7: f3 0f 11 44 24 64           	movss	%xmm0, 0x64(%rsp)
18133e6ed: f3 0f 11 44 24 68           	movss	%xmm0, 0x68(%rsp)
18133e6f3: 41 0f 28 c3                 	movaps	%xmm11, %xmm0
18133e6f7: f3 0f 59 c1                 	mulss	%xmm1, %xmm0
18133e6fb: f3 0f 58 c6                 	addss	%xmm6, %xmm0
18133e6ff: f3 0f 11 45 88              	movss	%xmm0, -0x78(%rbp)
18133e704: 41 0f 28 c4                 	movaps	%xmm12, %xmm0
18133e708: f3 0f 59 c1                 	mulss	%xmm1, %xmm0
18133e70c: f3 0f 58 c7                 	addss	%xmm7, %xmm0
18133e710: f3 0f 11 45 8c              	movss	%xmm0, -0x74(%rbp)
18133e715: 41 0f 28 c5                 	movaps	%xmm13, %xmm0
18133e719: f3 0f 59 c1                 	mulss	%xmm1, %xmm0
18133e71d: 0f 57 c9                    	xorps	%xmm1, %xmm1
18133e720: 0f 11 4d e0                 	movups	%xmm1, -0x20(%rbp)
18133e724: c7 45 e0 00 00 80 3f        	movl	$0x3f800000, -0x20(%rbp) # imm = 0x3F800000
18133e72b: f3 41 0f 58 c0              	addss	%xmm8, %xmm0
18133e730: 0f 11 4d f0                 	movups	%xmm1, -0x10(%rbp)
18133e734: 0f 11 4d 00                 	movups	%xmm1, (%rbp)
18133e738: f3 0f 11 45 90              	movss	%xmm0, -0x70(%rbp)
18133e73d: 0f 11 4d 10                 	movups	%xmm1, 0x10(%rbp)
18133e741: 41 83 fc 02                 	cmpl	$0x2, %r12d
18133e745: 75 15                       	jne	0x18133e75c <.helpTxt+0x75c>
18133e747: f3 0f 11 75 e4              	movss	%xmm6, -0x1c(%rbp)
18133e74c: f3 0f 11 7d e8              	movss	%xmm7, -0x18(%rbp)
18133e751: f3 44 0f 11 45 ec           	movss	%xmm8, -0x14(%rbp)
18133e757: e9 9b 00 00 00              	jmp	0x18133e7f7 <.helpTxt+0x7f7>
18133e75c: 8b 0d 9e 48 01 00           	movl	0x1489e(%rip), %ecx     # 0x181353000
18133e762: 4c 8d 4c 24 50              	leaq	0x50(%rsp), %r9
18133e767: 4c 89 7c 24 48              	movq	%r15, 0x48(%rsp)
18133e76c: 4c 8d 44 24 60              	leaq	0x60(%rsp), %r8
18133e771: 48 8b c7                    	movq	%rdi, %rax
18133e774: 48 8d 55 88                 	leaq	-0x78(%rbp), %rdx
18133e778: 48 2b c1                    	subq	%rcx, %rax
18133e77b: 8b 0d 7f 48 01 00           	movl	0x1487f(%rip), %ecx     # 0x181353000
18133e781: 48 8b 98 60 9d cf 00        	movq	0xcf9d60(%rax), %rbx
18133e788: 48 8b c7                    	movq	%rdi, %rax
18133e78b: 48 2b c1                    	subq	%rcx, %rax
18133e78e: 48 8d 4d e0                 	leaq	-0x20(%rbp), %rcx
18133e792: 48 89 4c 24 40              	movq	%rcx, 0x40(%rsp)
18133e797: 48 05 00 ed 2a 00           	addq	$0x2aed00, %rax         # imm = 0x2AED00
18133e79d: c6 44 24 38 0f              	movb	$0xf, 0x38(%rsp)
18133e7a2: 48 b9 01 30 0c 00 02 00 00 00       	movabsq	$0x2000c3001, %rcx # imm = 0x2000C3001
18133e7ac: c6 44 24 30 04              	movb	$0x4, 0x30(%rsp)
18133e7b1: 48 89 4c 24 28              	movq	%rcx, 0x28(%rsp)
18133e7b6: 48 8d 4c 24 70              	leaq	0x70(%rsp), %rcx
18133e7bb: 4c 89 6c 24 20              	movq	%r13, 0x20(%rsp)
18133e7c0: ff d0                       	callq	*%rax
18133e7c2: 8b 15 38 48 01 00           	movl	0x14838(%rip), %edx     # 0x181353000
18133e7c8: 48 8b cf                    	movq	%rdi, %rcx
18133e7cb: 48 2b ca                    	subq	%rdx, %rcx
18133e7ce: 48 89 99 60 9d cf 00        	movq	%rbx, 0xcf9d60(%rcx)
18133e7d5: 84 c0                       	testb	%al, %al
18133e7d7: 0f 84 9c 04 00 00           	je	0x18133ec79 <.helpTxt+0xc79>
18133e7dd: 44 38 7d 0d                 	cmpb	%r15b, 0xd(%rbp)
18133e7e1: 0f 85 92 04 00 00           	jne	0x18133ec79 <.helpTxt+0xc79>
18133e7e7: f3 44 0f 10 45 ec           	movss	-0x14(%rbp), %xmm8
18133e7ed: f3 0f 10 7d e8              	movss	-0x18(%rbp), %xmm7
18133e7f2: f3 0f 10 75 e4              	movss	-0x1c(%rbp), %xmm6
18133e7f7: 33 d2                       	xorl	%edx, %edx
18133e7f9: 48 8d 4d 20                 	leaq	0x20(%rbp), %rcx
18133e7fd: 41 b8 40 01 00 00           	movl	$0x140, %r8d            # imm = 0x140
18133e803: e8 48 2d 00 00              	callq	0x181341550 <.helpTxt+0x3550>
18133e808: 33 d2                       	xorl	%edx, %edx
18133e80a: 48 8d 8d 90 01 00 00        	leaq	0x190(%rbp), %rcx
18133e811: 41 b8 a0 01 00 00           	movl	$0x1a0, %r8d            # imm = 0x1A0
18133e817: e8 34 2d 00 00              	callq	0x181341550 <.helpTxt+0x3550>
18133e81c: f3 0f 10 45 a8              	movss	-0x58(%rbp), %xmm0
18133e821: f3 0f 11 45 30              	movss	%xmm0, 0x30(%rbp)
18133e826: f3 0f 10 45 ac              	movss	-0x54(%rbp), %xmm0
18133e82b: f3 0f 11 45 34              	movss	%xmm0, 0x34(%rbp)
18133e830: 44 89 75 20                 	movl	%r14d, 0x20(%rbp)
18133e834: 45 85 e4                    	testl	%r12d, %r12d
18133e837: 74 0c                       	je	0x18133e845 <.helpTxt+0x845>
18133e839: f3 41 0f 5c f1              	subss	%xmm9, %xmm6
18133e83e: f3 41 0f 5c f9              	subss	%xmm9, %xmm7
18133e843: eb 25                       	jmp	0x18133e86a <.helpTxt+0x86a>
18133e845: f3 0f 10 0d 03 30 01 00     	movss	0x13003(%rip), %xmm1    # 0x181351850
18133e84d: f3 44 0f 59 d9              	mulss	%xmm1, %xmm11
18133e852: f3 44 0f 59 e1              	mulss	%xmm1, %xmm12
18133e857: f3 44 0f 59 e9              	mulss	%xmm1, %xmm13
18133e85c: f3 41 0f 5c f3              	subss	%xmm11, %xmm6
18133e861: f3 41 0f 5c fc              	subss	%xmm12, %xmm7
18133e866: 45 0f 28 cd                 	movaps	%xmm13, %xmm9
18133e86a: f3 44 0f 59 15 9d 2f 01 00  	mulss	0x12f9d(%rip), %xmm10   # 0x181351810
18133e873: f3 45 0f 5c c1              	subss	%xmm9, %xmm8
18133e878: c7 45 4c cd cc 4c 3e        	movl	$0x3e4ccccd, 0x4c(%rbp) # imm = 0x3E4CCCCD
18133e87f: f3 0f 10 45 b0              	movss	-0x50(%rbp), %xmm0
18133e884: f3 0f 11 7d 28              	movss	%xmm7, 0x28(%rbp)
18133e889: f3 0f 11 75 24              	movss	%xmm6, 0x24(%rbp)
18133e88e: f3 44 0f 11 45 2c           	movss	%xmm8, 0x2c(%rbp)
18133e894: f3 0f 11 45 38              	movss	%xmm0, 0x38(%rbp)
18133e899: f3 44 0f 11 55 48           	movss	%xmm10, 0x48(%rbp)
18133e89f: f3 44 0f 11 7d 54           	movss	%xmm15, 0x54(%rbp)
18133e8a5: f3 44 0f 11 75 5c           	movss	%xmm14, 0x5c(%rbp)
18133e8ab: c7 45 50 66 66 e6 3e        	movl	$0x3ee66666, 0x50(%rbp) # imm = 0x3EE66666
18133e8b2: c7 45 64 00 00 80 bf        	movl	$0xbf800000, 0x64(%rbp) # imm = 0xBF800000
18133e8b9: 41 83 fe 2f                 	cmpl	$0x2f, %r14d
18133e8bd: 75 07                       	jne	0x18133e8c6 <.helpTxt+0x8c6>
18133e8bf: c7 45 60 00 00 00 40        	movl	$0x40000000, 0x60(%rbp) # imm = 0x40000000
18133e8c6: 8b 0d 34 47 01 00           	movl	0x14734(%rip), %ecx     # 0x181353000
18133e8cc: 48 8d 55 20                 	leaq	0x20(%rbp), %rdx
18133e8d0: 48 b8 01 30 00 00 02 00 00 00       	movabsq	$0x200003001, %rax # imm = 0x200003001
18133e8da: 4c 89 ad 98 00 00 00        	movq	%r13, 0x98(%rbp)
18133e8e1: 48 89 85 38 01 00 00        	movq	%rax, 0x138(%rbp)
18133e8e8: 48 b8 00 00 10 00 80 00 00 00       	movabsq	$0x8000100000, %rax # imm = 0x8000100000
18133e8f2: 48 89 85 40 01 00 00        	movq	%rax, 0x140(%rbp)
18133e8f9: 48 8b c7                    	movq	%rdi, %rax
18133e8fc: 48 2b c1                    	subq	%rcx, %rax
18133e8ff: c7 85 fc 00 00 00 ff ff ff ff       	movl	$0xffffffff, 0xfc(%rbp) # imm = 0xFFFFFFFF
18133e909: 8b 0d f1 46 01 00           	movl	0x146f1(%rip), %ecx     # 0x181353000
18133e90f: c6 85 50 01 00 00 10        	movb	$0x10, 0x150(%rbp)
18133e916: 48 8b 98 60 9d cf 00        	movq	0xcf9d60(%rax), %rbx
18133e91d: 48 8b c7                    	movq	%rdi, %rax
18133e920: 48 2b c1                    	subq	%rcx, %rax
18133e923: 48 8d 8d 90 01 00 00        	leaq	0x190(%rbp), %rcx
18133e92a: 48 05 e0 64 24 00           	addq	$0x2464e0, %rax         # imm = 0x2464E0
18133e930: ff d0                       	callq	*%rax
18133e932: 8b 0d c8 46 01 00           	movl	0x146c8(%rip), %ecx     # 0x181353000
18133e938: 48 8b c7                    	movq	%rdi, %rax
18133e93b: 48 2b c1                    	subq	%rcx, %rax
18133e93e: 49 b9 ab aa aa aa aa aa aa aa       	movabsq	$-0x5555555555555555, %r9 # imm = 0xAAAAAAAAAAAAAAAB
18133e948: 48 89 98 60 9d cf 00        	movq	%rbx, 0xcf9d60(%rax)
18133e94f: 4c 8b ad 90 01 00 00        	movq	0x190(%rbp), %r13
18133e956: 4c 8b 85 98 01 00 00        	movq	0x198(%rbp), %r8
18133e95d: 4d 3b c5                    	cmpq	%r13, %r8
18133e960: 72 15                       	jb	0x18133e977 <.helpTxt+0x977>
18133e962: 49 8b c8                    	movq	%r8, %rcx
18133e965: 49 8b c1                    	movq	%r9, %rax
18133e968: 49 2b cd                    	subq	%r13, %rcx
18133e96b: 48 f7 e1                    	mulq	%rcx
18133e96e: 48 8b da                    	movq	%rdx, %rbx
18133e971: 48 c1 eb 03                 	shrq	$0x3, %rbx
18133e975: eb 03                       	jmp	0x18133e97a <.helpTxt+0x97a>
18133e977: 49 8b df                    	movq	%r15, %rbx
18133e97a: 49 8d 8d 00 00 ff ff        	leaq	-0x10000(%r13), %rcx
18133e981: 48 89 5d d8                 	movq	%rbx, -0x28(%rbp)
18133e985: 48 b8 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rax # imm = 0x7FFFFFFDFFFF
18133e98f: 48 3b c8                    	cmpq	%rax, %rcx
18133e992: 0f 87 89 02 00 00           	ja	0x18133ec21 <.helpTxt+0xc21>
18133e998: 48 8d 4b fe                 	leaq	-0x2(%rbx), %rcx
18133e99c: 48 81 f9 fe 0f 00 00        	cmpq	$0xffe, %rcx            # imm = 0xFFE
18133e9a3: 0f 87 78 02 00 00           	ja	0x18133ec21 <.helpTxt+0xc21>
18133e9a9: 4d 2b c5                    	subq	%r13, %r8
18133e9ac: 49 8b c1                    	movq	%r9, %rax
18133e9af: 49 f7 e0                    	mulq	%r8
18133e9b2: 48 c1 ea 03                 	shrq	$0x3, %rdx
18133e9b6: 48 8d 04 52                 	leaq	(%rdx,%rdx,2), %rax
18133e9ba: 48 c1 e0 02                 	shlq	$0x2, %rax
18133e9be: 4c 3b c0                    	cmpq	%rax, %r8
18133e9c1: 0f 85 5a 02 00 00           	jne	0x18133ec21 <.helpTxt+0xc21>
18133e9c7: 44 38 bd 88 00 00 00        	cmpb	%r15b, 0x88(%rbp)
18133e9ce: 0f 85 4d 02 00 00           	jne	0x18133ec21 <.helpTxt+0xc21>
18133e9d4: 4c 8d 04 5b                 	leaq	(%rbx,%rbx,2), %r8
18133e9d8: 49 8b d7                    	movq	%r15, %rdx
18133e9db: 4d 85 c0                    	testq	%r8, %r8
18133e9de: 74 23                       	je	0x18133ea03 <.helpTxt+0xa03>
18133e9e0: 8d 04 95 00 00 00 00        	leal	(,%rdx,4), %eax
18133e9e7: 42 8b 04 28                 	movl	(%rax,%r13), %eax
18133e9eb: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
18133e9f0: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
18133e9f5: 0f 84 26 02 00 00           	je	0x18133ec21 <.helpTxt+0xc21>
18133e9fb: 48 ff c2                    	incq	%rdx
18133e9fe: 49 3b d0                    	cmpq	%r8, %rdx
18133ea01: 72 dd                       	jb	0x18133e9e0 <.helpTxt+0x9e0>
18133ea03: 8b 05 f7 45 01 00           	movl	0x145f7(%rip), %eax     # 0x181353000
18133ea09: 4c 8b cf                    	movq	%rdi, %r9
18133ea0c: 4c 2b c8                    	subq	%rax, %r9
18133ea0f: 4c 8b e7                    	movq	%rdi, %r12
18133ea12: 8b 05 e8 45 01 00           	movl	0x145e8(%rip), %eax     # 0x181353000
18133ea18: 49 81 c1 f0 e8 47 00        	addq	$0x47e8f0, %r9          # imm = 0x47E8F0
18133ea1f: 4c 2b e0                    	subq	%rax, %r12
18133ea22: 4c 89 4d 80                 	movq	%r9, -0x80(%rbp)
18133ea26: 45 33 c0                    	xorl	%r8d, %r8d
18133ea29: 8b d3                       	movl	%ebx, %edx
18133ea2b: 48 8b ce                    	movq	%rsi, %rcx
18133ea2e: 49 81 c4 e0 f7 47 00        	addq	$0x47f7e0, %r12         # imm = 0x47F7E0
18133ea35: 41 ff d1                    	callq	*%r9
18133ea38: 4c 89 7d d0                 	movq	%r15, -0x30(%rbp)
18133ea3c: 4d 8b f7                    	movq	%r15, %r14
18133ea3f: 48 85 db                    	testq	%rbx, %rbx
18133ea42: 0f 84 8d 00 00 00           	je	0x18133ead5 <.helpTxt+0xad5>
18133ea48: 0f 1f 84 00 00 00 00 00     	nopl	(%rax,%rax)
18133ea50: 45 33 c0                    	xorl	%r8d, %r8d
18133ea53: ba 03 00 00 00              	movl	$0x3, %edx
18133ea58: 48 8b ce                    	movq	%rsi, %rcx
18133ea5b: ff 55 80                    	callq	*-0x80(%rbp)
18133ea5e: bb 01 00 00 00              	movl	$0x1, %ebx
18133ea63: 47 8d 34 76                 	leal	(%r14,%r14,2), %r14d
18133ea67: 41 bf 03 00 00 00           	movl	$0x3, %r15d
18133ea6d: 0f 1f 00                    	nopl	(%rax)
18133ea70: 8b 0d 8a 45 01 00           	movl	0x1458a(%rip), %ecx     # 0x181353000
18133ea76: 41 8d 04 1e                 	leal	(%r14,%rbx), %eax
18133ea7a: 8d 04 85 fc ff ff ff        	leal	-0x4(,%rax,4), %eax
18133ea81: f3 42 0f 10 0c 28           	movss	(%rax,%r13), %xmm1
18133ea87: 48 8b c7                    	movq	%rdi, %rax
18133ea8a: 48 2b c1                    	subq	%rcx, %rax
18133ea8d: 48 8b ce                    	movq	%rsi, %rcx
18133ea90: 0f 5a c9                    	cvtps2pd	%xmm1, %xmm1
18133ea93: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
18133ea99: ff d0                       	callq	*%rax
18133ea9b: 44 8b c3                    	movl	%ebx, %r8d
18133ea9e: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
18133eaa3: 48 8b ce                    	movq	%rsi, %rcx
18133eaa6: 41 ff d4                    	callq	*%r12
18133eaa9: ff c3                       	incl	%ebx
18133eaab: 49 83 ef 01                 	subq	$0x1, %r15
18133eaaf: 75 bf                       	jne	0x18133ea70 <.helpTxt+0xa70>
18133eab1: 4c 8b 75 d0                 	movq	-0x30(%rbp), %r14
18133eab5: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
18133eaba: 48 8b ce                    	movq	%rsi, %rcx
18133eabd: 45 8d 46 01                 	leal	0x1(%r14), %r8d
18133eac1: 41 ff d4                    	callq	*%r12
18133eac4: 49 ff c6                    	incq	%r14
18133eac7: 4c 89 75 d0                 	movq	%r14, -0x30(%rbp)
18133eacb: 4c 3b 75 d8                 	cmpq	-0x28(%rbp), %r14
18133eacf: 0f 82 7b ff ff ff           	jb	0x18133ea50 <.helpTxt+0xa50>
18133ead5: 8b 0d 25 45 01 00           	movl	0x14525(%rip), %ecx     # 0x181353000
18133eadb: 41 8b d7                    	movl	%r15d, %edx
18133eade: 48 8b c7                    	movq	%rdi, %rax
18133eae1: 48 2b c1                    	subq	%rcx, %rax
18133eae4: 48 8b ce                    	movq	%rsi, %rcx
18133eae7: 80 7d 73 00                 	cmpb	$0x0, 0x73(%rbp)
18133eaeb: 0f 95 c2                    	setne	%dl
18133eaee: 48 05 70 f2 47 00           	addq	$0x47f270, %rax         # imm = 0x47F270
18133eaf4: ff d0                       	callq	*%rax
18133eaf6: 4c 8b ad c0 01 00 00        	movq	0x1c0(%rbp), %r13
18133eafd: 4c 8b b5 c8 01 00 00        	movq	0x1c8(%rbp), %r14
18133eb04: 4d 3b f5                    	cmpq	%r13, %r14
18133eb07: 72 6b                       	jb	0x18133eb74 <.helpTxt+0xb74>
18133eb09: 4d 2b f5                    	subq	%r13, %r14
18133eb0c: 49 c1 ee 03                 	shrq	$0x3, %r14
18133eb10: 49 81 fe 00 10 00 00        	cmpq	$0x1000, %r14           # imm = 0x1000
18133eb17: 77 5b                       	ja	0x18133eb74 <.helpTxt+0xb74>
18133eb19: 45 33 c0                    	xorl	%r8d, %r8d
18133eb1c: 41 8b d6                    	movl	%r14d, %edx
18133eb1f: 48 8b ce                    	movq	%rsi, %rcx
18133eb22: ff 55 80                    	callq	*-0x80(%rbp)
18133eb25: 45 85 f6                    	testl	%r14d, %r14d
18133eb28: 7e 55                       	jle	0x18133eb7f <.helpTxt+0xb7f>
18133eb2a: 66 0f 1f 44 00 00           	nopw	(%rax,%rax)
18133eb30: 8b 0d ca 44 01 00           	movl	0x144ca(%rip), %ecx     # 0x181353000
18133eb36: 42 8d 04 fd 00 00 00 00     	leal	(,%r15,8), %eax
18133eb3e: 42 8b 14 28                 	movl	(%rax,%r13), %edx
18133eb42: 48 8b c7                    	movq	%rdi, %rax
18133eb45: 48 2b c1                    	subq	%rcx, %rax
18133eb48: ff c2                       	incl	%edx
18133eb4a: 48 05 d0 f3 47 00           	addq	$0x47f3d0, %rax         # imm = 0x47F3D0
18133eb50: 48 63 d2                    	movslq	%edx, %rdx
18133eb53: 48 8b ce                    	movq	%rsi, %rcx
18133eb56: ff d0                       	callq	*%rax
18133eb58: 41 8d 5f 01                 	leal	0x1(%r15), %ebx
18133eb5c: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
18133eb61: 44 8b c3                    	movl	%ebx, %r8d
18133eb64: 48 8b ce                    	movq	%rsi, %rcx
18133eb67: 41 ff d4                    	callq	*%r12
18133eb6a: 44 8b fb                    	movl	%ebx, %r15d
18133eb6d: 41 3b de                    	cmpl	%r14d, %ebx
18133eb70: 7c be                       	jl	0x18133eb30 <.helpTxt+0xb30>
18133eb72: eb 0b                       	jmp	0x18133eb7f <.helpTxt+0xb7f>
18133eb74: 45 33 c0                    	xorl	%r8d, %r8d
18133eb77: 33 d2                       	xorl	%edx, %edx
18133eb79: 48 8b ce                    	movq	%rsi, %rcx
18133eb7c: ff 55 80                    	callq	*-0x80(%rbp)
18133eb7f: 8b 0d 7b 44 01 00           	movl	0x1447b(%rip), %ecx     # 0x181353000
18133eb85: 48 2b f9                    	subq	%rcx, %rdi
18133eb88: 48 8d 8d 90 01 00 00        	leaq	0x190(%rbp), %rcx
18133eb8f: 48 8d 97 10 18 24 00        	leaq	0x241810(%rdi), %rdx
18133eb96: ff d2                       	callq	*%rdx
18133eb98: b8 03 00 00 00              	movl	$0x3, %eax
18133eb9d: 0f 28 b4 24 c0 04 00 00     	movaps	0x4c0(%rsp), %xmm6
18133eba5: 0f 28 bc 24 b0 04 00 00     	movaps	0x4b0(%rsp), %xmm7
18133ebad: 44 0f 28 84 24 a0 04 00 00  	movaps	0x4a0(%rsp), %xmm8
18133ebb6: 44 0f 28 9c 24 70 04 00 00  	movaps	0x470(%rsp), %xmm11
18133ebbf: 44 0f 28 a4 24 60 04 00 00  	movaps	0x460(%rsp), %xmm12
18133ebc8: 44 0f 28 ac 24 50 04 00 00  	movaps	0x450(%rsp), %xmm13
18133ebd1: 4c 8b ac 24 e0 04 00 00     	movq	0x4e0(%rsp), %r13
18133ebd9: 44 0f 28 b4 24 40 04 00 00  	movaps	0x440(%rsp), %xmm14
18133ebe2: 44 0f 28 bc 24 30 04 00 00  	movaps	0x430(%rsp), %xmm15
18133ebeb: 44 0f 28 8c 24 90 04 00 00  	movaps	0x490(%rsp), %xmm9
18133ebf4: 44 0f 28 94 24 80 04 00 00  	movaps	0x480(%rsp), %xmm10
18133ebfd: 4c 8b b4 24 d8 04 00 00     	movq	0x4d8(%rsp), %r14
18133ec05: 4c 8b a4 24 10 05 00 00     	movq	0x510(%rsp), %r12
18133ec0d: 4c 8b bc 24 d0 04 00 00     	movq	0x4d0(%rsp), %r15
18133ec15: 48 81 c4 e8 04 00 00        	addq	$0x4e8, %rsp            # imm = 0x4E8
18133ec1c: 5f                          	popq	%rdi
18133ec1d: 5e                          	popq	%rsi
18133ec1e: 5b                          	popq	%rbx
18133ec1f: 5d                          	popq	%rbp
18133ec20: c3                          	retq
18133ec21: 8b 0d d9 43 01 00           	movl	0x143d9(%rip), %ecx     # 0x181353000
18133ec27: 48 8b c7                    	movq	%rdi, %rax
18133ec2a: 48 2b c1                    	subq	%rcx, %rax
18133ec2d: 48 8d 8d 90 01 00 00        	leaq	0x190(%rbp), %rcx
18133ec34: 48 05 10 18 24 00           	addq	$0x241810, %rax         # imm = 0x241810
18133ec3a: ff d0                       	callq	*%rax
18133ec3c: 8b 0d be 43 01 00           	movl	0x143be(%rip), %ecx     # 0x181353000
18133ec42: 48 8b c7                    	movq	%rdi, %rax
18133ec45: 48 2b c1                    	subq	%rcx, %rax
18133ec48: 48 8b ce                    	movq	%rsi, %rcx
18133ec4b: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133ec51: ff d0                       	callq	*%rax
18133ec53: 8b 05 a7 43 01 00           	movl	0x143a7(%rip), %eax     # 0x181353000
18133ec59: 48 8d 15 88 29 01 00        	leaq	0x12988(%rip), %rdx     # 0x1813515e8
18133ec60: 48 2b f8                    	subq	%rax, %rdi
18133ec63: 48 8b ce                    	movq	%rsi, %rcx
18133ec66: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133ec6d: ff d0                       	callq	*%rax
18133ec6f: b8 02 00 00 00              	movl	$0x2, %eax
18133ec74: e9 24 ff ff ff              	jmp	0x18133eb9d <.helpTxt+0xb9d>
18133ec79: 48 8d 15 50 29 01 00        	leaq	0x12950(%rip), %rdx     # 0x1813515d0
18133ec80: 48 8b ce                    	movq	%rsi, %rcx
18133ec83: e8 e8 f5 ff ff              	callq	0x18133e270 <.helpTxt+0x270>
18133ec88: e9 10 ff ff ff              	jmp	0x18133eb9d <.helpTxt+0xb9d>
18133ec8d: 8b 0d 6d 43 01 00           	movl	0x1436d(%rip), %ecx     # 0x181353000
18133ec93: 48 8b c7                    	movq	%rdi, %rax
18133ec96: 48 2b c1                    	subq	%rcx, %rax
18133ec99: 48 8b ce                    	movq	%rsi, %rcx
18133ec9c: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133eca2: ff d0                       	callq	*%rax
18133eca4: 8b 05 56 43 01 00           	movl	0x14356(%rip), %eax     # 0x181353000
18133ecaa: 48 8d 15 07 29 01 00        	leaq	0x12907(%rip), %rdx     # 0x1813515b8
18133ecb1: 48 2b f8                    	subq	%rax, %rdi
18133ecb4: 48 8b ce                    	movq	%rsi, %rcx
18133ecb7: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133ecbe: ff d0                       	callq	*%rax
18133ecc0: b8 02 00 00 00              	movl	$0x2, %eax
18133ecc5: e9 ec fe ff ff              	jmp	0x18133ebb6 <.helpTxt+0xbb6>
18133ecca: 48 8d 15 ef 26 01 00        	leaq	0x126ef(%rip), %rdx     # 0x1813513c0
18133ecd1: 48 8b ce                    	movq	%rsi, %rcx
18133ecd4: e8 97 f5 ff ff              	callq	0x18133e270 <.helpTxt+0x270>
18133ecd9: e9 f3 fe ff ff              	jmp	0x18133ebd1 <.helpTxt+0xbd1>
18133ecde: 8b 0d 1c 43 01 00           	movl	0x1431c(%rip), %ecx     # 0x181353000
18133ece4: 48 8b c7                    	movq	%rdi, %rax
18133ece7: 48 2b c1                    	subq	%rcx, %rax
18133ecea: 48 8b ce                    	movq	%rsi, %rcx
18133eced: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133ecf3: ff d0                       	callq	*%rax
18133ecf5: 8b 05 05 43 01 00           	movl	0x14305(%rip), %eax     # 0x181353000
18133ecfb: 48 8d 15 96 28 01 00        	leaq	0x12896(%rip), %rdx     # 0x181351598
18133ed02: 48 2b f8                    	subq	%rax, %rdi
18133ed05: 48 8b ce                    	movq	%rsi, %rcx
18133ed08: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133ed0f: ff d0                       	callq	*%rax
18133ed11: b8 02 00 00 00              	movl	$0x2, %eax
18133ed16: e9 be fe ff ff              	jmp	0x18133ebd9 <.helpTxt+0xbd9>
18133ed1b: 8b 0d df 42 01 00           	movl	0x142df(%rip), %ecx     # 0x181353000
18133ed21: 48 8b c7                    	movq	%rdi, %rax
18133ed24: 48 2b c1                    	subq	%rcx, %rax
18133ed27: 48 8b ce                    	movq	%rsi, %rcx
18133ed2a: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133ed30: ff d0                       	callq	*%rax
18133ed32: 8b 05 c8 42 01 00           	movl	0x142c8(%rip), %eax     # 0x181353000
18133ed38: 48 8d 15 41 28 01 00        	leaq	0x12841(%rip), %rdx     # 0x181351580
18133ed3f: 48 2b f8                    	subq	%rax, %rdi
18133ed42: 48 8b ce                    	movq	%rsi, %rcx
18133ed45: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133ed4c: ff d0                       	callq	*%rax
18133ed4e: b8 02 00 00 00              	movl	$0x2, %eax
18133ed53: e9 a5 fe ff ff              	jmp	0x18133ebfd <.helpTxt+0xbfd>
18133ed58: 8b 0d a2 42 01 00           	movl	0x142a2(%rip), %ecx     # 0x181353000
18133ed5e: 48 8b c7                    	movq	%rdi, %rax
18133ed61: 48 2b c1                    	subq	%rcx, %rax
18133ed64: 48 8b ce                    	movq	%rsi, %rcx
18133ed67: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133ed6d: ff d0                       	callq	*%rax
18133ed6f: 8b 05 8b 42 01 00           	movl	0x1428b(%rip), %eax     # 0x181353000
18133ed75: 48 8d 15 ec 27 01 00        	leaq	0x127ec(%rip), %rdx     # 0x181351568
18133ed7c: 48 2b f8                    	subq	%rax, %rdi
18133ed7f: 48 8b ce                    	movq	%rsi, %rcx
18133ed82: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133ed89: ff d0                       	callq	*%rax
18133ed8b: b8 02 00 00 00              	movl	$0x2, %eax
18133ed90: e9 68 fe ff ff              	jmp	0x18133ebfd <.helpTxt+0xbfd>
18133ed95: 8b 0d 65 42 01 00           	movl	0x14265(%rip), %ecx     # 0x181353000
18133ed9b: 48 8b c7                    	movq	%rdi, %rax
18133ed9e: 48 2b c1                    	subq	%rcx, %rax
18133eda1: 48 8b ce                    	movq	%rsi, %rcx
18133eda4: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133edaa: ff d0                       	callq	*%rax
18133edac: 8b 05 4e 42 01 00           	movl	0x1424e(%rip), %eax     # 0x181353000
18133edb2: 48 8d 15 8f 27 01 00        	leaq	0x1278f(%rip), %rdx     # 0x181351548
18133edb9: 48 2b f8                    	subq	%rax, %rdi
18133edbc: 48 8b ce                    	movq	%rsi, %rcx
18133edbf: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133edc6: ff d0                       	callq	*%rax
18133edc8: b8 02 00 00 00              	movl	$0x2, %eax
18133edcd: e9 2b fe ff ff              	jmp	0x18133ebfd <.helpTxt+0xbfd>
18133edd2: 8b 0d 28 42 01 00           	movl	0x14228(%rip), %ecx     # 0x181353000
18133edd8: 48 8b c7                    	movq	%rdi, %rax
18133eddb: 48 2b c1                    	subq	%rcx, %rax
18133edde: 48 8b ce                    	movq	%rsi, %rcx
18133ede1: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133ede7: ff d0                       	callq	*%rax
18133ede9: 8b 05 11 42 01 00           	movl	0x14211(%rip), %eax     # 0x181353000
18133edef: 48 8d 15 32 27 01 00        	leaq	0x12732(%rip), %rdx     # 0x181351528
18133edf6: 48 2b f8                    	subq	%rax, %rdi
18133edf9: 48 8b ce                    	movq	%rsi, %rcx
18133edfc: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133ee03: ff d0                       	callq	*%rax
18133ee05: b8 02 00 00 00              	movl	$0x2, %eax
18133ee0a: e9 ee fd ff ff              	jmp	0x18133ebfd <.helpTxt+0xbfd>
18133ee0f: cc                          	int3
18133ee10: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
18133ee15: 57                          	pushq	%rdi
18133ee16: 48 83 ec 20                 	subq	$0x20, %rsp
18133ee1a: 8b 15 e0 41 01 00           	movl	0x141e0(%rip), %edx     # 0x181353000
18133ee20: 4c 8d 05 d9 41 01 00        	leaq	0x141d9(%rip), %r8      # 0x181353000
18133ee27: 49 8b c0                    	movq	%r8, %rax
18133ee2a: 48 bf ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rdi # imm = 0x7FFFFFFDFFFF
18133ee34: 48 2b c2                    	subq	%rdx, %rax
18133ee37: 48 8b d9                    	movq	%rcx, %rbx
18133ee3a: 48 8b 90 50 31 9f 00        	movq	0x9f3150(%rax), %rdx
18133ee41: 48 8d 82 00 00 ff ff        	leaq	-0x10000(%rdx), %rax
18133ee48: 48 3b c7                    	cmpq	%rdi, %rax
18133ee4b: 76 1c                       	jbe	0x18133ee69 <.helpTxt+0xe69>
18133ee4d: 8b 05 ad 41 01 00           	movl	0x141ad(%rip), %eax     # 0x181353000
18133ee53: 48 8d 0d ae 27 01 00        	leaq	0x127ae(%rip), %rcx     # 0x181351608
18133ee5a: 4c 2b c0                    	subq	%rax, %r8
18133ee5d: 49 8d 80 70 4b 26 00        	leaq	0x264b70(%r8), %rax
18133ee64: ff d0                       	callq	*%rax
18133ee66: 48 8b d0                    	movq	%rax, %rdx
18133ee69: 48 8d 8a 00 00 ff ff        	leaq	-0x10000(%rdx), %rcx
18133ee70: 48 3b cf                    	cmpq	%rdi, %rcx
18133ee73: 77 1c                       	ja	0x18133ee91 <.helpTxt+0xe91>
18133ee75: 0f b6 42 58                 	movzbl	0x58(%rdx), %eax
18133ee79: 3c 01                       	cmpb	$0x1, %al
18133ee7b: 77 14                       	ja	0x18133ee91 <.helpTxt+0xe91>
18133ee7d: 84 c0                       	testb	%al, %al
18133ee7f: 0f 95 c0                    	setne	%al
18133ee82: 88 03                       	movb	%al, (%rbx)
18133ee84: b0 01                       	movb	$0x1, %al
18133ee86: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133ee8b: 48 83 c4 20                 	addq	$0x20, %rsp
18133ee8f: 5f                          	popq	%rdi
18133ee90: c3                          	retq
18133ee91: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133ee96: 32 c0                       	xorb	%al, %al
18133ee98: 48 83 c4 20                 	addq	$0x20, %rsp
18133ee9c: 5f                          	popq	%rdi
18133ee9d: c3                          	retq
18133ee9e: cc                          	int3
18133ee9f: cc                          	int3
18133eea0: 48 8b c4                    	movq	%rsp, %rax
18133eea3: 55                          	pushq	%rbp
18133eea4: 57                          	pushq	%rdi
18133eea5: 48 8d 68 a9                 	leaq	-0x57(%rax), %rbp
18133eea9: 48 81 ec f8 00 00 00        	subq	$0xf8, %rsp
18133eeb0: 4c 8b 5a 40                 	movq	0x40(%rdx), %r11
18133eeb4: 48 8d 3d 45 41 01 00        	leaq	0x14145(%rip), %rdi     # 0x181353000
18133eebb: 48 89 58 08                 	movq	%rbx, 0x8(%rax)
18133eebf: 48 8b d9                    	movq	%rcx, %rbx
18133eec2: 48 89 70 10                 	movq	%rsi, 0x10(%rax)
18133eec6: 41 0f b6 f0                 	movzbl	%r8b, %esi
18133eeca: 4c 89 60 18                 	movq	%r12, 0x18(%rax)
18133eece: 4c 8b c7                    	movq	%rdi, %r8
18133eed1: 4c 89 70 e0                 	movq	%r14, -0x20(%rax)
18133eed5: 45 0f b6 e1                 	movzbl	%r9b, %r12d
18133eed9: 4c 89 78 d8                 	movq	%r15, -0x28(%rax)
18133eedd: 4c 8b fa                    	movq	%rdx, %r15
18133eee0: 0f 29 70 c8                 	movaps	%xmm6, -0x38(%rax)
18133eee4: 0f 29 78 b8                 	movaps	%xmm7, -0x48(%rax)
18133eee8: 8b 05 12 41 01 00           	movl	0x14112(%rip), %eax     # 0x181353000
18133eeee: 4c 2b c0                    	subq	%rax, %r8
18133eef1: 41 8b 43 18                 	movl	0x18(%r11), %eax
18133eef5: 41 89 80 a0 9f cf 00        	movl	%eax, 0xcf9fa0(%r8)
18133eefc: 41 8b 43 1c                 	movl	0x1c(%r11), %eax
18133ef00: 41 89 80 a4 9f cf 00        	movl	%eax, 0xcf9fa4(%r8)
18133ef07: 41 8b 43 20                 	movl	0x20(%r11), %eax
18133ef0b: 41 89 80 a8 9f cf 00        	movl	%eax, 0xcf9fa8(%r8)
18133ef12: 8b 42 58                    	movl	0x58(%rdx), %eax
18133ef15: 41 89 80 ac 9f cf 00        	movl	%eax, 0xcf9fac(%r8)
18133ef1c: 8b 42 5c                    	movl	0x5c(%rdx), %eax
18133ef1f: 41 89 80 b0 9f cf 00        	movl	%eax, 0xcf9fb0(%r8)
18133ef26: 8b 42 60                    	movl	0x60(%rdx), %eax
18133ef29: 41 89 80 b4 9f cf 00        	movl	%eax, 0xcf9fb4(%r8)
18133ef30: 48 8b c7                    	movq	%rdi, %rax
18133ef33: 48 8b 51 60                 	movq	0x60(%rcx), %rdx
18133ef37: 8b 0d c3 40 01 00           	movl	0x140c3(%rip), %ecx     # 0x181353000
18133ef3d: 48 2b c1                    	subq	%rcx, %rax
18133ef40: 48 89 90 c8 9f cf 00        	movq	%rdx, 0xcf9fc8(%rax)
18133ef47: 48 8b c7                    	movq	%rdi, %rax
18133ef4a: 8b 0d b0 40 01 00           	movl	0x140b0(%rip), %ecx     # 0x181353000
18133ef50: 48 8b 53 68                 	movq	0x68(%rbx), %rdx
18133ef54: 48 2b c1                    	subq	%rcx, %rax
18133ef57: f3 0f 10 15 ed 40 01 00     	movss	0x140ed(%rip), %xmm2    # 0x18135304c
18133ef5f: 48 89 90 d0 9f cf 00        	movq	%rdx, 0xcf9fd0(%rax)
18133ef66: 40 84 f6                    	testb	%sil, %sil
18133ef69: 74 25                       	je	0x18133ef90 <.helpTxt+0xf90>
18133ef6b: f3 0f 10 05 dd 40 01 00     	movss	0x140dd(%rip), %xmm0    # 0x181353050
18133ef73: f3 41 0f 11 80 b8 9f cf 00  	movss	%xmm0, 0xcf9fb8(%r8)
18133ef7c: f3 41 0f 11 90 bc 9f cf 00  	movss	%xmm2, 0xcf9fbc(%r8)
18133ef85: 41 c7 80 c0 9f cf 00 00 00 00 00    	movl	$0x0, 0xcf9fc0(%r8)
18133ef90: 0f b6 5d 7f                 	movzbl	0x7f(%rbp), %ebx
18133ef94: 0f 57 f6                    	xorps	%xmm6, %xmm6
18133ef97: f3 0f 10 3d 7d 28 01 00     	movss	0x1287d(%rip), %xmm7    # 0x18135181c
18133ef9f: 84 db                       	testb	%bl, %bl
18133efa1: 74 4e                       	je	0x18133eff1 <.helpTxt+0xff1>
18133efa3: f3 0f 10 05 b1 40 01 00     	movss	0x140b1(%rip), %xmm0    # 0x18135305c
18133efab: 0f 2f c6                    	comiss	%xmm6, %xmm0
18133efae: 76 05                       	jbe	0x18133efb5 <.helpTxt+0xfb5>
18133efb0: 0f 28 cf                    	movaps	%xmm7, %xmm1
18133efb3: eb 03                       	jmp	0x18133efb8 <.helpTxt+0xfb8>
18133efb5: 0f 57 c9                    	xorps	%xmm1, %xmm1
18133efb8: 0f 2e c7                    	ucomiss	%xmm7, %xmm0
18133efbb: f3 0f 10 15 95 40 01 00     	movss	0x14095(%rip), %xmm2    # 0x181353058
18133efc3: 0f 57 db                    	xorps	%xmm3, %xmm3
18133efc6: 7a 07                       	jp	0x18133efcf <.helpTxt+0xfcf>
18133efc8: 75 05                       	jne	0x18133efcf <.helpTxt+0xfcf>
18133efca: 0f 28 c7                    	movaps	%xmm7, %xmm0
18133efcd: eb 03                       	jmp	0x18133efd2 <.helpTxt+0xfd2>
18133efcf: 0f 57 c0                    	xorps	%xmm0, %xmm0
18133efd2: f3 41 0f 11 80 ac 9f cf 00  	movss	%xmm0, 0xcf9fac(%r8)
18133efdb: f3 41 0f 11 90 bc 9f cf 00  	movss	%xmm2, 0xcf9fbc(%r8)
18133efe4: 41 c7 80 b0 9f cf 00 00 00 00 00    	movl	$0x0, 0xcf9fb0(%r8)
18133efef: eb 10                       	jmp	0x18133f001 <.helpTxt+0x1001>
18133eff1: f3 0f 10 0d 4b 40 01 00     	movss	0x1404b(%rip), %xmm1    # 0x181353044
18133eff9: f3 0f 10 1d 47 40 01 00     	movss	0x14047(%rip), %xmm3    # 0x181353048
18133f001: 8b 05 f9 3f 01 00           	movl	0x13ff9(%rip), %eax     # 0x181353000
18133f007: 4c 8b c7                    	movq	%rdi, %r8
18133f00a: 4c 2b c0                    	subq	%rax, %r8
18133f00d: 48 8b d7                    	movq	%rdi, %rdx
18133f010: 8b 05 ea 3f 01 00           	movl	0x13fea(%rip), %eax     # 0x181353000
18133f016: 48 2b d0                    	subq	%rax, %rdx
18133f019: 49 8b 80 d8 9f cf 00        	movq	0xcf9fd8(%r8), %rax
18133f020: 48 89 82 e0 9f cf 00        	movq	%rax, 0xcf9fe0(%rdx)
18133f027: 40 84 f6                    	testb	%sil, %sil
18133f02a: 0f 84 f0 00 00 00           	je	0x18133f120 <.helpTxt+0x1120>
18133f030: 0f 57 c0                    	xorps	%xmm0, %xmm0
18133f033: 33 c0                       	xorl	%eax, %eax
18133f035: 0f 11 44 24 30              	movups	%xmm0, 0x30(%rsp)
18133f03a: 48 89 45 af                 	movq	%rax, -0x51(%rbp)
18133f03e: 4c 8b d7                    	movq	%rdi, %r10
18133f041: 8b 05 b9 3f 01 00           	movl	0x13fb9(%rip), %eax     # 0x181353000
18133f047: 0f 11 45 9f                 	movups	%xmm0, -0x61(%rbp)
18133f04b: 4c 2b d0                    	subq	%rax, %r10
18133f04e: c6 45 af 01                 	movb	$0x1, -0x51(%rbp)
18133f052: 0f 11 45 8f                 	movups	%xmm0, -0x71(%rbp)
18133f056: c6 45 8f 01                 	movb	$0x1, -0x71(%rbp)
18133f05a: 0f 11 44 24 20              	movups	%xmm0, 0x20(%rsp)
18133f05f: f3 0f 10 05 e9 3f 01 00     	movss	0x13fe9(%rip), %xmm0    # 0x181353050
18133f067: f3 0f 11 45 83              	movss	%xmm0, -0x7d(%rbp)
18133f06c: f3 0f 11 55 87              	movss	%xmm2, -0x79(%rbp)
18133f071: f3 0f 11 4d a3              	movss	%xmm1, -0x5d(%rbp)
18133f076: f3 0f 11 5d a7              	movss	%xmm3, -0x59(%rbp)
18133f07b: 4d 8b 8a e0 9f cf 00        	movq	0xcf9fe0(%r10), %r9
18133f082: 49 8b d1                    	movq	%r9, %rdx
18133f085: 4d 3b 8a e8 9f cf 00        	cmpq	0xcf9fe8(%r10), %r9
18133f08c: 75 23                       	jne	0x18133f0b1 <.helpTxt+0x10b1>
18133f08e: 44 8b 05 6b 3f 01 00        	movl	0x13f6b(%rip), %r8d     # 0x181353000
18133f095: 49 8d 8a d8 9f cf 00        	leaq	0xcf9fd8(%r10), %rcx
18133f09c: 48 8b c7                    	movq	%rdi, %rax
18133f09f: 49 2b c0                    	subq	%r8, %rax
18133f0a2: 4c 8d 44 24 20              	leaq	0x20(%rsp), %r8
18133f0a7: 48 05 30 c5 08 00           	addq	$0x8c530, %rax          # imm = 0x8C530
18133f0ad: ff d0                       	callq	*%rax
18133f0af: eb 2e                       	jmp	0x18133f0df <.helpTxt+0x10df>
18133f0b1: 48 8d 4c 24 20              	leaq	0x20(%rsp), %rcx
18133f0b6: 41 b8 09 00 00 00           	movl	$0x9, %r8d
18133f0bc: 0f 1f 40 00                 	nopl	(%rax)
18133f0c0: 48 8b 01                    	movq	(%rcx), %rax
18133f0c3: 48 8d 49 08                 	leaq	0x8(%rcx), %rcx
18133f0c7: 48 89 02                    	movq	%rax, (%rdx)
18133f0ca: 48 8d 52 08                 	leaq	0x8(%rdx), %rdx
18133f0ce: 49 83 e8 01                 	subq	$0x1, %r8
18133f0d2: 75 ec                       	jne	0x18133f0c0 <.helpTxt+0x10c0>
18133f0d4: 49 8d 41 48                 	leaq	0x48(%r9), %rax
18133f0d8: 49 89 82 e0 9f cf 00        	movq	%rax, 0xcf9fe0(%r10)
18133f0df: 84 db                       	testb	%bl, %bl
18133f0e1: 74 3d                       	je	0x18133f120 <.helpTxt+0x1120>
18133f0e3: f3 0f 10 0d 71 3f 01 00     	movss	0x13f71(%rip), %xmm1    # 0x18135305c
18133f0eb: 0f 2f ce                    	comiss	%xmm6, %xmm1
18133f0ee: 76 30                       	jbe	0x18133f120 <.helpTxt+0x1120>
18133f0f0: 0f 2f f9                    	comiss	%xmm1, %xmm7
18133f0f3: 76 2b                       	jbe	0x18133f120 <.helpTxt+0x1120>
18133f0f5: 0f 57 c0                    	xorps	%xmm0, %xmm0
18133f0f8: 48 8d 4d bf                 	leaq	-0x41(%rbp), %rcx
18133f0fc: 33 c0                       	xorl	%eax, %eax
18133f0fe: 0f 11 45 bf                 	movups	%xmm0, -0x41(%rbp)
18133f102: 48 89 45 ff                 	movq	%rax, -0x1(%rbp)
18133f106: f3 0f 11 4d bf              	movss	%xmm1, -0x41(%rbp)
18133f10b: c6 45 ff 01                 	movb	$0x1, -0x1(%rbp)
18133f10f: 0f 11 45 cf                 	movups	%xmm0, -0x31(%rbp)
18133f113: 0f 11 45 df                 	movups	%xmm0, -0x21(%rbp)
18133f117: 0f 11 45 ef                 	movups	%xmm0, -0x11(%rbp)
18133f11b: e8 e0 ee ff ff              	callq	0x18133e000 <.helpTxt>
18133f120: 45 8b 77 20                 	movl	0x20(%r15), %r14d
18133f124: 4d 8b 7f 28                 	movq	0x28(%r15), %r15
18133f128: 0f 28 bc 24 c0 00 00 00     	movaps	0xc0(%rsp), %xmm7
18133f130: 0f 28 b4 24 d0 00 00 00     	movaps	0xd0(%rsp), %xmm6
18133f138: 41 81 fe 00 01 00 00        	cmpl	$0x100, %r14d           # imm = 0x100
18133f13f: 0f 87 8d 01 00 00           	ja	0x18133f2d2 <.helpTxt+0x12d2>
18133f145: 4c 89 ac 24 f0 00 00 00     	movq	%r13, 0xf0(%rsp)
18133f14d: 49 bd ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %r13 # imm = 0x7FFFFFFDFFFF
18133f157: 45 85 f6                    	testl	%r14d, %r14d
18133f15a: 74 10                       	je	0x18133f16c <.helpTxt+0x116c>
18133f15c: 49 8d 87 00 00 ff ff        	leaq	-0x10000(%r15), %rax
18133f163: 49 3b c5                    	cmpq	%r13, %rax
18133f166: 0f 87 5e 01 00 00           	ja	0x18133f2ca <.helpTxt+0x12ca>
18133f16c: 33 db                       	xorl	%ebx, %ebx
18133f16e: 45 85 f6                    	testl	%r14d, %r14d
18133f171: 0f 8e 53 01 00 00           	jle	0x18133f2ca <.helpTxt+0x12ca>
18133f177: 66 0f 1f 84 00 00 00 00 00  	nopw	(%rax,%rax)
18133f180: 8d 04 dd 08 00 00 00        	leal	0x8(,%rbx,8), %eax
18133f187: 4a 8b 14 38                 	movq	(%rax,%r15), %rdx
18133f18b: 48 8d 82 00 00 ff ff        	leaq	-0x10000(%rdx), %rax
18133f192: 49 3b c5                    	cmpq	%r13, %rax
18133f195: 0f 87 24 01 00 00           	ja	0x18133f2bf <.helpTxt+0x12bf>
18133f19b: 8b 4a 10                    	movl	0x10(%rdx), %ecx
18133f19e: f6 c1 01                    	testb	$0x1, %cl
18133f1a1: 74 06                       	je	0x18133f1a9 <.helpTxt+0x11a9>
18133f1a3: 48 8b 42 18                 	movq	0x18(%rdx), %rax
18133f1a7: eb 02                       	jmp	0x18133f1ab <.helpTxt+0x11ab>
18133f1a9: 33 c0                       	xorl	%eax, %eax
18133f1ab: 40 84 f6                    	testb	%sil, %sil
18133f1ae: 74 15                       	je	0x18133f1c5 <.helpTxt+0x11c5>
18133f1b0: 48 85 c0                    	testq	%rax, %rax
18133f1b3: 0f 84 06 01 00 00           	je	0x18133f2bf <.helpTxt+0x12bf>
18133f1b9: 48 a9 18 06 00 00           	testq	$0x618, %rax            # imm = 0x618
18133f1bf: 0f 85 fa 00 00 00           	jne	0x18133f2bf <.helpTxt+0x12bf>
18133f1c5: 0f 57 c0                    	xorps	%xmm0, %xmm0
18133f1c8: 45 33 c0                    	xorl	%r8d, %r8d
18133f1cb: 0f 11 44 24 20              	movups	%xmm0, 0x20(%rsp)
18133f1d0: 4c 89 45 af                 	movq	%r8, -0x51(%rbp)
18133f1d4: 0f 11 44 24 30              	movups	%xmm0, 0x30(%rsp)
18133f1d9: 0f 11 45 8f                 	movups	%xmm0, -0x71(%rbp)
18133f1dd: 0f 11 45 9f                 	movups	%xmm0, -0x61(%rbp)
18133f1e1: f3 0f 10 42 24              	movss	0x24(%rdx), %xmm0
18133f1e6: 48 89 44 24 28              	movq	%rax, 0x28(%rsp)
18133f1eb: f3 0f 11 44 24 20           	movss	%xmm0, 0x20(%rsp)
18133f1f1: 0f b6 42 20                 	movzbl	0x20(%rdx), %eax
18133f1f5: 88 44 24 30                 	movb	%al, 0x30(%rsp)
18133f1f9: 40 0f b6 c6                 	movzbl	%sil, %eax
18133f1fd: 34 01                       	xorb	$0x1, %al
18133f1ff: 88 45 b1                    	movb	%al, -0x4f(%rbp)
18133f202: 40 84 f6                    	testb	%sil, %sil
18133f205: 75 3f                       	jne	0x18133f246 <.helpTxt+0x1246>
18133f207: f6 c1 18                    	testb	$0x18, %cl
18133f20a: 74 18                       	je	0x18133f224 <.helpTxt+0x1224>
18133f20c: f3 0f 10 42 28              	movss	0x28(%rdx), %xmm0
18133f211: f3 0f 11 45 a3              	movss	%xmm0, -0x5d(%rbp)
18133f216: f3 0f 10 4a 2c              	movss	0x2c(%rdx), %xmm1
18133f21b: f3 0f 11 4d a7              	movss	%xmm1, -0x59(%rbp)
18133f220: c6 45 af 01                 	movb	$0x1, -0x51(%rbp)
18133f224: 45 84 e4                    	testb	%r12b, %r12b
18133f227: 75 1d                       	jne	0x18133f246 <.helpTxt+0x1246>
18133f229: f6 c1 60                    	testb	$0x60, %cl
18133f22c: 74 18                       	je	0x18133f246 <.helpTxt+0x1246>
18133f22e: f3 0f 10 42 30              	movss	0x30(%rdx), %xmm0
18133f233: f3 0f 11 45 93              	movss	%xmm0, -0x6d(%rbp)
18133f238: f3 0f 10 4a 34              	movss	0x34(%rdx), %xmm1
18133f23d: f3 0f 11 4d 97              	movss	%xmm1, -0x69(%rbp)
18133f242: c6 45 9f 01                 	movb	$0x1, -0x61(%rbp)
18133f246: 8b 05 b4 3d 01 00           	movl	0x13db4(%rip), %eax     # 0x181353000
18133f24c: 4c 8b d7                    	movq	%rdi, %r10
18133f24f: 4c 2b d0                    	subq	%rax, %r10
18133f252: 4d 8b 8a e0 9f cf 00        	movq	0xcf9fe0(%r10), %r9
18133f259: 49 8b d1                    	movq	%r9, %rdx
18133f25c: 4d 3b 8a e8 9f cf 00        	cmpq	0xcf9fe8(%r10), %r9
18133f263: 75 23                       	jne	0x18133f288 <.helpTxt+0x1288>
18133f265: 44 8b 05 94 3d 01 00        	movl	0x13d94(%rip), %r8d     # 0x181353000
18133f26c: 49 8d 8a d8 9f cf 00        	leaq	0xcf9fd8(%r10), %rcx
18133f273: 48 8b c7                    	movq	%rdi, %rax
18133f276: 49 2b c0                    	subq	%r8, %rax
18133f279: 4c 8d 44 24 20              	leaq	0x20(%rsp), %r8
18133f27e: 48 05 30 c5 08 00           	addq	$0x8c530, %rax          # imm = 0x8C530
18133f284: ff d0                       	callq	*%rax
18133f286: eb 37                       	jmp	0x18133f2bf <.helpTxt+0x12bf>
18133f288: 48 8d 4c 24 20              	leaq	0x20(%rsp), %rcx
18133f28d: 41 b8 09 00 00 00           	movl	$0x9, %r8d
18133f293: 0f 1f 40 00                 	nopl	(%rax)
18133f297: 66 0f 1f 84 00 00 00 00 00  	nopw	(%rax,%rax)
18133f2a0: 48 8b 01                    	movq	(%rcx), %rax
18133f2a3: 48 8d 49 08                 	leaq	0x8(%rcx), %rcx
18133f2a7: 48 89 02                    	movq	%rax, (%rdx)
18133f2aa: 48 8d 52 08                 	leaq	0x8(%rdx), %rdx
18133f2ae: 49 83 e8 01                 	subq	$0x1, %r8
18133f2b2: 75 ec                       	jne	0x18133f2a0 <.helpTxt+0x12a0>
18133f2b4: 49 8d 41 48                 	leaq	0x48(%r9), %rax
18133f2b8: 49 89 82 e0 9f cf 00        	movq	%rax, 0xcf9fe0(%r10)
18133f2bf: ff c3                       	incl	%ebx
18133f2c1: 41 3b de                    	cmpl	%r14d, %ebx
18133f2c4: 0f 8c b6 fe ff ff           	jl	0x18133f180 <.helpTxt+0x1180>
18133f2ca: 4c 8b ac 24 f0 00 00 00     	movq	0xf0(%rsp), %r13
18133f2d2: 4c 8b bc 24 e0 00 00 00     	movq	0xe0(%rsp), %r15
18133f2da: 40 84 f6                    	testb	%sil, %sil
18133f2dd: 48 8b b4 24 18 01 00 00     	movq	0x118(%rsp), %rsi
18133f2e5: 4c 8b b4 24 e8 00 00 00     	movq	0xe8(%rsp), %r14
18133f2ed: 4c 8b a4 24 20 01 00 00     	movq	0x120(%rsp), %r12
18133f2f5: 48 8b 9c 24 10 01 00 00     	movq	0x110(%rsp), %rbx
18133f2fd: 75 38                       	jne	0x18133f337 <.helpTxt+0x1337>
18133f2ff: 8b 05 fb 3c 01 00           	movl	0x13cfb(%rip), %eax     # 0x181353000
18133f305: 48 8b d7                    	movq	%rdi, %rdx
18133f308: 48 2b d0                    	subq	%rax, %rdx
18133f30b: 48 8b cf                    	movq	%rdi, %rcx
18133f30e: 8b 05 ec 3c 01 00           	movl	0x13cec(%rip), %eax     # 0x181353000
18133f314: 48 81 c2 88 35 9f 00        	addq	$0x9f3588, %rdx         # imm = 0x9F3588
18133f31b: 48 2b c8                    	subq	%rax, %rcx
18133f31e: 8b 05 dc 3c 01 00           	movl	0x13cdc(%rip), %eax     # 0x181353000
18133f324: 48 2b f8                    	subq	%rax, %rdi
18133f327: 48 81 c1 a0 9f cf 00        	addq	$0xcf9fa0, %rcx         # imm = 0xCF9FA0
18133f32e: 48 8d 87 c0 f6 1e 00        	leaq	0x1ef6c0(%rdi), %rax
18133f335: ff d0                       	callq	*%rax
18133f337: 48 81 c4 f8 00 00 00        	addq	$0xf8, %rsp
18133f33e: 5f                          	popq	%rdi
18133f33f: 5d                          	popq	%rbp
18133f340: c3                          	retq
18133f341: cc                          	int3
18133f342: cc                          	int3
18133f343: cc                          	int3
18133f344: cc                          	int3
18133f345: cc                          	int3
18133f346: cc                          	int3
18133f347: cc                          	int3
18133f348: cc                          	int3
18133f349: cc                          	int3
18133f34a: cc                          	int3
18133f34b: cc                          	int3
18133f34c: cc                          	int3
18133f34d: cc                          	int3
18133f34e: cc                          	int3
18133f34f: cc                          	int3
18133f350: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
18133f355: 48 89 74 24 10              	movq	%rsi, 0x10(%rsp)
18133f35a: 57                          	pushq	%rdi
18133f35b: 48 83 ec 70                 	subq	$0x70, %rsp
18133f35f: 0f 57 c0                    	xorps	%xmm0, %xmm0
18133f362: 48 8d 54 24 20              	leaq	0x20(%rsp), %rdx
18133f367: 0f 11 44 24 20              	movups	%xmm0, 0x20(%rsp)
18133f36c: 48 8b f1                    	movq	%rcx, %rsi
18133f36f: 0f 11 44 24 30              	movups	%xmm0, 0x30(%rsp)
18133f374: 0f 11 44 24 40              	movups	%xmm0, 0x40(%rsp)
18133f379: e8 52 ed ff ff              	callq	0x18133e0d0 <.helpTxt+0xd0>
18133f37e: 48 8d 3d 7b 3c 01 00        	leaq	0x13c7b(%rip), %rdi     # 0x181353000
18133f385: 48 8b d8                    	movq	%rax, %rbx
18133f388: 48 8b ce                    	movq	%rsi, %rcx
18133f38b: 48 85 c0                    	testq	%rax, %rax
18133f38e: 74 45                       	je	0x18133f3d5 <.helpTxt+0x13d5>
18133f390: 44 8b 05 69 3c 01 00        	movl	0x13c69(%rip), %r8d     # 0x181353000
18133f397: 48 8b d7                    	movq	%rdi, %rdx
18133f39a: 49 2b d0                    	subq	%r8, %rdx
18133f39d: 48 81 c2 d0 f4 47 00        	addq	$0x47f4d0, %rdx         # imm = 0x47F4D0
18133f3a4: ff d2                       	callq	*%rdx
18133f3a6: 8b 0d 54 3c 01 00           	movl	0x13c54(%rip), %ecx     # 0x181353000
18133f3ac: 48 8b d3                    	movq	%rbx, %rdx
18133f3af: 48 2b f9                    	subq	%rcx, %rdi
18133f3b2: 48 8b ce                    	movq	%rsi, %rcx
18133f3b5: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133f3bc: ff d0                       	callq	*%rax
18133f3be: b8 02 00 00 00              	movl	$0x2, %eax
18133f3c3: 4c 8d 5c 24 70              	leaq	0x70(%rsp), %r11
18133f3c8: 49 8b 5b 10                 	movq	0x10(%r11), %rbx
18133f3cc: 49 8b 73 18                 	movq	0x18(%r11), %rsi
18133f3d0: 49 8b e3                    	movq	%r11, %rsp
18133f3d3: 5f                          	popq	%rdi
18133f3d4: c3                          	retq
18133f3d5: 8b 05 25 3c 01 00           	movl	0x13c25(%rip), %eax     # 0x181353000
18133f3db: 48 8b df                    	movq	%rdi, %rbx
18133f3de: 48 2b d8                    	subq	%rax, %rbx
18133f3e1: 0f 29 74 24 60              	movaps	%xmm6, 0x60(%rsp)
18133f3e6: 48 81 c3 40 e1 47 00        	addq	$0x47e140, %rbx         # imm = 0x47E140
18133f3ed: 0f 29 7c 24 50              	movaps	%xmm7, 0x50(%rsp)
18133f3f2: ba 02 00 00 00              	movl	$0x2, %edx
18133f3f7: ff d3                       	callq	*%rbx
18133f3f9: ba 03 00 00 00              	movl	$0x3, %edx
18133f3fe: 48 8b ce                    	movq	%rsi, %rcx
18133f401: 0f 28 f8                    	movaps	%xmm0, %xmm7
18133f404: ff d3                       	callq	*%rbx
18133f406: ba 04 00 00 00              	movl	$0x4, %edx
18133f40b: 48 8b ce                    	movq	%rsi, %rcx
18133f40e: 0f 28 f0                    	movaps	%xmm0, %xmm6
18133f411: ff d3                       	callq	*%rbx
18133f413: 0f 57 db                    	xorps	%xmm3, %xmm3
18133f416: 0f 28 d0                    	movaps	%xmm0, %xmm2
18133f419: 66 0f 2f fb                 	comisd	%xmm3, %xmm7
18133f41d: 0f 82 c2 01 00 00           	jb	0x18133f5e5 <.helpTxt+0x15e5>
18133f423: f2 0f 10 0d 1d 24 01 00     	movsd	0x1241d(%rip), %xmm1    # 0x181351848
18133f42b: 66 0f 2f cf                 	comisd	%xmm7, %xmm1
18133f42f: 0f 82 b0 01 00 00           	jb	0x18133f5e5 <.helpTxt+0x15e5>
18133f435: f2 0f 2c cf                 	cvttsd2si	%xmm7, %ecx
18133f439: 66 0f 6e c9                 	movd	%ecx, %xmm1
18133f43d: f3 0f e6 c9                 	cvtdq2pd	%xmm1, %xmm1
18133f441: 66 0f 2e f9                 	ucomisd	%xmm1, %xmm7
18133f445: 0f 8a 9a 01 00 00           	jp	0x18133f5e5 <.helpTxt+0x15e5>
18133f44b: 0f 85 94 01 00 00           	jne	0x18133f5e5 <.helpTxt+0x15e5>
18133f451: 66 0f 2f f3                 	comisd	%xmm3, %xmm6
18133f455: 0f 82 79 01 00 00           	jb	0x18133f5d4 <.helpTxt+0x15d4>
18133f45b: f2 0f 10 05 d5 23 01 00     	movsd	0x123d5(%rip), %xmm0    # 0x181351838
18133f463: 66 0f 2f c6                 	comisd	%xmm6, %xmm0
18133f467: 0f 82 67 01 00 00           	jb	0x18133f5d4 <.helpTxt+0x15d4>
18133f46d: f2 0f 2c c6                 	cvttsd2si	%xmm6, %eax
18133f471: 66 0f 6e c0                 	movd	%eax, %xmm0
18133f475: f3 0f e6 c0                 	cvtdq2pd	%xmm0, %xmm0
18133f479: 66 0f 2e f0                 	ucomisd	%xmm0, %xmm6
18133f47d: 0f 8a 51 01 00 00           	jp	0x18133f5d4 <.helpTxt+0x15d4>
18133f483: 0f 85 4b 01 00 00           	jne	0x18133f5d4 <.helpTxt+0x15d4>
18133f489: 66 0f 2e f3                 	ucomisd	%xmm3, %xmm6
18133f48d: f2 0f 10 0d 93 23 01 00     	movsd	0x12393(%rip), %xmm1    # 0x181351828
18133f495: 7a 02                       	jp	0x18133f499 <.helpTxt+0x1499>
18133f497: 74 4a                       	je	0x18133f4e3 <.helpTxt+0x14e3>
18133f499: 66 0f 2f d3                 	comisd	%xmm3, %xmm2
18133f49d: 0f 82 20 01 00 00           	jb	0x18133f5c3 <.helpTxt+0x15c3>
18133f4a3: 66 0f 2e f1                 	ucomisd	%xmm1, %xmm6
18133f4a7: 7a 07                       	jp	0x18133f4b0 <.helpTxt+0x14b0>
18133f4a9: b8 07 00 00 00              	movl	$0x7, %eax
18133f4ae: 74 05                       	je	0x18133f4b5 <.helpTxt+0x14b5>
18133f4b0: b8 01 00 00 00              	movl	$0x1, %eax
18133f4b5: 66 0f 6e c0                 	movd	%eax, %xmm0
18133f4b9: f3 0f e6 c0                 	cvtdq2pd	%xmm0, %xmm0
18133f4bd: 66 0f 2f c2                 	comisd	%xmm2, %xmm0
18133f4c1: 0f 82 fc 00 00 00           	jb	0x18133f5c3 <.helpTxt+0x15c3>
18133f4c7: f2 0f 2c c2                 	cvttsd2si	%xmm2, %eax
18133f4cb: 66 0f 6e c0                 	movd	%eax, %xmm0
18133f4cf: f3 0f e6 c0                 	cvtdq2pd	%xmm0, %xmm0
18133f4d3: 66 0f 2e d0                 	ucomisd	%xmm0, %xmm2
18133f4d7: 0f 8a e6 00 00 00           	jp	0x18133f5c3 <.helpTxt+0x15c3>
18133f4dd: 0f 85 e0 00 00 00           	jne	0x18133f5c3 <.helpTxt+0x15c3>
18133f4e3: 4c 8b 5c 24 20              	movq	0x20(%rsp), %r11
18133f4e8: 41 ba 01 00 00 00           	movl	$0x1, %r10d
18133f4ee: 49 d3 e2                    	shlq	%cl, %r10
18133f4f1: 41 b9 00 00 00 00           	movl	$0x0, %r9d
18133f4f7: 49 8b c2                    	movq	%r10, %rax
18133f4fa: 49 23 43 70                 	andq	0x70(%r11), %rax
18133f4fe: 49 8b 5b 60                 	movq	0x60(%r11), %rbx
18133f502: 48 f7 d8                    	negq	%rax
18133f505: 49 8b 43 68                 	movq	0x68(%r11), %rax
18133f509: 45 1b c0                    	sbbl	%r8d, %r8d
18133f50c: 49 23 c2                    	andq	%r10, %rax
18133f50f: 41 83 e0 04                 	andl	$0x4, %r8d
18133f513: 48 f7 d8                    	negq	%rax
18133f516: 41 8b c1                    	movl	%r9d, %eax
18133f519: 1b c9                       	sbbl	%ecx, %ecx
18133f51b: 83 e1 02                    	andl	$0x2, %ecx
18133f51e: 44 0b c1                    	orl	%ecx, %r8d
18133f521: 49 85 da                    	testq	%rbx, %r10
18133f524: 0f 95 c0                    	setne	%al
18133f527: 44 0b c0                    	orl	%eax, %r8d
18133f52a: 66 0f 2e f3                 	ucomisd	%xmm3, %xmm6
18133f52e: 7a 02                       	jp	0x18133f532 <.helpTxt+0x1532>
18133f530: 74 71                       	je	0x18133f5a3 <.helpTxt+0x15a3>
18133f532: 66 0f 2e f1                 	ucomisd	%xmm1, %xmm6
18133f536: f2 0f 2c c2                 	cvttsd2si	%xmm2, %eax
18133f53a: 7a 07                       	jp	0x18133f543 <.helpTxt+0x1543>
18133f53c: 75 05                       	jne	0x18133f543 <.helpTxt+0x1543>
18133f53e: 44 8b c0                    	movl	%eax, %r8d
18133f541: eb 13                       	jmp	0x18133f556 <.helpTxt+0x1556>
18133f543: 42 8d 04 40                 	leal	(%rax,%r8,2), %eax
18133f547: 48 63 c8                    	movslq	%eax, %rcx
18133f54a: 48 8d 05 bf 21 01 00        	leaq	0x121bf(%rip), %rax     # 0x181351710
18133f551: 44 0f b6 04 01              	movzbl	(%rcx,%rax), %r8d
18133f556: 41 f6 c0 01                 	testb	$0x1, %r8b
18133f55a: 49 8b c9                    	movq	%r9, %rcx
18133f55d: 49 8b d2                    	movq	%r10, %rdx
18133f560: 49 0f 45 ca                 	cmovneq	%r10, %rcx
18133f564: 48 f7 d2                    	notq	%rdx
18133f567: 48 8b c2                    	movq	%rdx, %rax
18133f56a: 48 23 c3                    	andq	%rbx, %rax
18133f56d: 48 0b c8                    	orq	%rax, %rcx
18133f570: 48 8b c2                    	movq	%rdx, %rax
18133f573: 49 89 4b 60                 	movq	%rcx, 0x60(%r11)
18133f577: 41 f6 c0 02                 	testb	$0x2, %r8b
18133f57b: 49 8b c9                    	movq	%r9, %rcx
18133f57e: 49 0f 45 ca                 	cmovneq	%r10, %rcx
18133f582: 49 23 43 68                 	andq	0x68(%r11), %rax
18133f586: 48 0b c8                    	orq	%rax, %rcx
18133f589: 49 89 4b 68                 	movq	%rcx, 0x68(%r11)
18133f58d: 41 f6 c0 04                 	testb	$0x4, %r8b
18133f591: 49 8b 4b 70                 	movq	0x70(%r11), %rcx
18133f595: 4d 0f 45 ca                 	cmovneq	%r10, %r9
18133f599: 48 23 ca                    	andq	%rdx, %rcx
18133f59c: 4c 0b c9                    	orq	%rcx, %r9
18133f59f: 4d 89 4b 70                 	movq	%r9, 0x70(%r11)
18133f5a3: 8b 0d 57 3a 01 00           	movl	0x13a57(%rip), %ecx     # 0x181353000
18133f5a9: 48 2b f9                    	subq	%rcx, %rdi
18133f5ac: 49 63 d0                    	movslq	%r8d, %rdx
18133f5af: 48 8b ce                    	movq	%rsi, %rcx
18133f5b2: 4c 8d 87 d0 f3 47 00        	leaq	0x47f3d0(%rdi), %r8
18133f5b9: 41 ff d0                    	callq	*%r8
18133f5bc: b8 01 00 00 00              	movl	$0x1, %eax
18133f5c1: eb 5a                       	jmp	0x18133f61d <.helpTxt+0x161d>
18133f5c3: 48 8d 15 9e 21 01 00        	leaq	0x1219e(%rip), %rdx     # 0x181351768
18133f5ca: 48 8b ce                    	movq	%rsi, %rcx
18133f5cd: e8 9e ec ff ff              	callq	0x18133e270 <.helpTxt+0x270>
18133f5d2: eb 49                       	jmp	0x18133f61d <.helpTxt+0x161d>
18133f5d4: 48 8d 15 6d 21 01 00        	leaq	0x1216d(%rip), %rdx     # 0x181351748
18133f5db: 48 8b ce                    	movq	%rsi, %rcx
18133f5de: e8 8d ec ff ff              	callq	0x18133e270 <.helpTxt+0x270>
18133f5e3: eb 38                       	jmp	0x18133f61d <.helpTxt+0x161d>
18133f5e5: 8b 0d 15 3a 01 00           	movl	0x13a15(%rip), %ecx     # 0x181353000
18133f5eb: 48 8b c7                    	movq	%rdi, %rax
18133f5ee: 48 2b c1                    	subq	%rcx, %rax
18133f5f1: 48 8b ce                    	movq	%rsi, %rcx
18133f5f4: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133f5fa: ff d0                       	callq	*%rax
18133f5fc: 8b 05 fe 39 01 00           	movl	0x139fe(%rip), %eax     # 0x181353000
18133f602: 48 8d 15 17 21 01 00        	leaq	0x12117(%rip), %rdx     # 0x181351720
18133f609: 48 2b f8                    	subq	%rax, %rdi
18133f60c: 48 8b ce                    	movq	%rsi, %rcx
18133f60f: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133f616: ff d0                       	callq	*%rax
18133f618: b8 02 00 00 00              	movl	$0x2, %eax
18133f61d: 0f 28 74 24 60              	movaps	0x60(%rsp), %xmm6
18133f622: 4c 8d 5c 24 70              	leaq	0x70(%rsp), %r11
18133f627: 49 8b 5b 10                 	movq	0x10(%r11), %rbx
18133f62b: 49 8b 73 18                 	movq	0x18(%r11), %rsi
18133f62f: 0f 28 7c 24 50              	movaps	0x50(%rsp), %xmm7
18133f634: 49 8b e3                    	movq	%r11, %rsp
18133f637: 5f                          	popq	%rdi
18133f638: c3                          	retq
18133f639: cc                          	int3
18133f63a: cc                          	int3
18133f63b: cc                          	int3
18133f63c: cc                          	int3
18133f63d: cc                          	int3
18133f63e: cc                          	int3
18133f63f: cc                          	int3
18133f640: 40 53                       	pushq	%rbx
18133f642: 48 83 ec 20                 	subq	$0x20, %rsp
18133f646: 8b 15 b4 39 01 00           	movl	0x139b4(%rip), %edx     # 0x181353000
18133f64c: 48 8d 05 ad 39 01 00        	leaq	0x139ad(%rip), %rax     # 0x181353000
18133f653: 48 2b c2                    	subq	%rdx, %rax
18133f656: 48 8b d9                    	movq	%rcx, %rbx
18133f659: 48 05 f0 fb 47 00           	addq	$0x47fbf0, %rax         # imm = 0x47FBF0
18133f65f: ba 0f 00 00 00              	movl	$0xf, %edx
18133f664: ff d0                       	callq	*%rax
18133f666: 33 d2                       	xorl	%edx, %edx
18133f668: 48 8b cb                    	movq	%rbx, %rcx
18133f66b: 85 c0                       	testl	%eax, %eax
18133f66d: 0f 95 c2                    	setne	%dl
18133f670: ff c2                       	incl	%edx
18133f672: 48 83 c4 20                 	addq	$0x20, %rsp
18133f676: 5b                          	popq	%rbx
18133f677: e9 54 ec ff ff              	jmp	0x18133e2d0 <.helpTxt+0x2d0>
18133f67c: cc                          	int3
18133f67d: cc                          	int3
18133f67e: cc                          	int3
18133f67f: cc                          	int3
18133f680: 40 53                       	pushq	%rbx
18133f682: 48 83 ec 20                 	subq	$0x20, %rsp
18133f686: 8b 0d 74 39 01 00           	movl	0x13974(%rip), %ecx     # 0x181353000
18133f68c: 4c 8d 05 6d 39 01 00        	leaq	0x1396d(%rip), %r8      # 0x181353000
18133f693: 49 8b c0                    	movq	%r8, %rax
18133f696: 48 bb ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rbx # imm = 0x7FFFFFFDFFFF
18133f6a0: 48 2b c1                    	subq	%rcx, %rax
18133f6a3: 48 8b 90 50 31 9f 00        	movq	0x9f3150(%rax), %rdx
18133f6aa: 48 8d 82 00 00 ff ff        	leaq	-0x10000(%rdx), %rax
18133f6b1: 48 3b c3                    	cmpq	%rbx, %rax
18133f6b4: 76 1c                       	jbe	0x18133f6d2 <.helpTxt+0x16d2>
18133f6b6: 8b 05 44 39 01 00           	movl	0x13944(%rip), %eax     # 0x181353000
18133f6bc: 48 8d 0d 45 1f 01 00        	leaq	0x11f45(%rip), %rcx     # 0x181351608
18133f6c3: 4c 2b c0                    	subq	%rax, %r8
18133f6c6: 49 8d 80 70 4b 26 00        	leaq	0x264b70(%r8), %rax
18133f6cd: ff d0                       	callq	*%rax
18133f6cf: 48 8b d0                    	movq	%rax, %rdx
18133f6d2: 48 8d 8a 00 00 ff ff        	leaq	-0x10000(%rdx), %rcx
18133f6d9: 48 3b cb                    	cmpq	%rbx, %rcx
18133f6dc: 77 14                       	ja	0x18133f6f2 <.helpTxt+0x16f2>
18133f6de: 0f b6 42 58                 	movzbl	0x58(%rdx), %eax
18133f6e2: 3c 01                       	cmpb	$0x1, %al
18133f6e4: 77 0c                       	ja	0x18133f6f2 <.helpTxt+0x16f2>
18133f6e6: 84 c0                       	testb	%al, %al
18133f6e8: 74 08                       	je	0x18133f6f2 <.helpTxt+0x16f2>
18133f6ea: b0 01                       	movb	$0x1, %al
18133f6ec: 48 83 c4 20                 	addq	$0x20, %rsp
18133f6f0: 5b                          	popq	%rbx
18133f6f1: c3                          	retq
18133f6f2: 32 c0                       	xorb	%al, %al
18133f6f4: 48 83 c4 20                 	addq	$0x20, %rsp
18133f6f8: 5b                          	popq	%rbx
18133f6f9: c3                          	retq
18133f6fa: cc                          	int3
18133f6fb: cc                          	int3
18133f6fc: cc                          	int3
18133f6fd: cc                          	int3
18133f6fe: cc                          	int3
18133f6ff: cc                          	int3
18133f700: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
18133f705: 48 89 74 24 10              	movq	%rsi, 0x10(%rsp)
18133f70a: 57                          	pushq	%rdi
18133f70b: 48 83 ec 20                 	subq	$0x20, %rsp
18133f70f: 8b 15 eb 38 01 00           	movl	0x138eb(%rip), %edx     # 0x181353000
18133f715: 48 8d 1d e4 38 01 00        	leaq	0x138e4(%rip), %rbx     # 0x181353000
18133f71c: 48 8b c3                    	movq	%rbx, %rax
18133f71f: 48 be ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rsi # imm = 0x7FFFFFFDFFFF
18133f729: 48 2b c2                    	subq	%rdx, %rax
18133f72c: 48 8b f9                    	movq	%rcx, %rdi
18133f72f: 48 8b 90 50 31 9f 00        	movq	0x9f3150(%rax), %rdx
18133f736: 48 8d 82 00 00 ff ff        	leaq	-0x10000(%rdx), %rax
18133f73d: 48 3b c6                    	cmpq	%rsi, %rax
18133f740: 76 1e                       	jbe	0x18133f760 <.helpTxt+0x1760>
18133f742: 8b 0d b8 38 01 00           	movl	0x138b8(%rip), %ecx     # 0x181353000
18133f748: 48 8b c3                    	movq	%rbx, %rax
18133f74b: 48 2b c1                    	subq	%rcx, %rax
18133f74e: 48 8d 0d b3 1e 01 00        	leaq	0x11eb3(%rip), %rcx     # 0x181351608
18133f755: 48 05 70 4b 26 00           	addq	$0x264b70, %rax         # imm = 0x264B70
18133f75b: ff d0                       	callq	*%rax
18133f75d: 48 8b d0                    	movq	%rax, %rdx
18133f760: 48 8d 8a 00 00 ff ff        	leaq	-0x10000(%rdx), %rcx
18133f767: 48 3b ce                    	cmpq	%rsi, %rcx
18133f76a: 77 39                       	ja	0x18133f7a5 <.helpTxt+0x17a5>
18133f76c: 0f b6 42 58                 	movzbl	0x58(%rdx), %eax
18133f770: 3c 01                       	cmpb	$0x1, %al
18133f772: 77 31                       	ja	0x18133f7a5 <.helpTxt+0x17a5>
18133f774: 33 d2                       	xorl	%edx, %edx
18133f776: 48 8b cf                    	movq	%rdi, %rcx
18133f779: 84 c0                       	testb	%al, %al
18133f77b: 8b 05 7f 38 01 00           	movl	0x1387f(%rip), %eax     # 0x181353000
18133f781: 0f 95 c2                    	setne	%dl
18133f784: 48 2b d8                    	subq	%rax, %rbx
18133f787: 48 8d 83 70 f2 47 00        	leaq	0x47f270(%rbx), %rax
18133f78e: ff d0                       	callq	*%rax
18133f790: b8 01 00 00 00              	movl	$0x1, %eax
18133f795: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133f79a: 48 8b 74 24 38              	movq	0x38(%rsp), %rsi
18133f79f: 48 83 c4 20                 	addq	$0x20, %rsp
18133f7a3: 5f                          	popq	%rdi
18133f7a4: c3                          	retq
18133f7a5: 8b 0d 55 38 01 00           	movl	0x13855(%rip), %ecx     # 0x181353000
18133f7ab: 48 8b c3                    	movq	%rbx, %rax
18133f7ae: 48 2b c1                    	subq	%rcx, %rax
18133f7b1: 48 8b cf                    	movq	%rdi, %rcx
18133f7b4: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133f7ba: ff d0                       	callq	*%rax
18133f7bc: 8b 05 3e 38 01 00           	movl	0x1383e(%rip), %eax     # 0x181353000
18133f7c2: 48 8d 15 5f 1e 01 00        	leaq	0x11e5f(%rip), %rdx     # 0x181351628
18133f7c9: 48 2b d8                    	subq	%rax, %rbx
18133f7cc: 48 8b cf                    	movq	%rdi, %rcx
18133f7cf: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
18133f7d6: ff d0                       	callq	*%rax
18133f7d8: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
18133f7dd: b8 02 00 00 00              	movl	$0x2, %eax
18133f7e2: 48 8b 74 24 38              	movq	0x38(%rsp), %rsi
18133f7e7: 48 83 c4 20                 	addq	$0x20, %rsp
18133f7eb: 5f                          	popq	%rdi
18133f7ec: c3                          	retq
18133f7ed: cc                          	int3
18133f7ee: cc                          	int3
18133f7ef: cc                          	int3
18133f7f0: 40 55                       	pushq	%rbp
18133f7f2: 53                          	pushq	%rbx
18133f7f3: 56                          	pushq	%rsi
18133f7f4: 57                          	pushq	%rdi
18133f7f5: 48 8d 6c 24 e8              	leaq	-0x18(%rsp), %rbp
18133f7fa: 48 81 ec 18 01 00 00        	subq	$0x118, %rsp            # imm = 0x118
18133f801: 0f 57 c0                    	xorps	%xmm0, %xmm0
18133f804: 48 8d 55 d0                 	leaq	-0x30(%rbp), %rdx
18133f808: 0f 11 45 d0                 	movups	%xmm0, -0x30(%rbp)
18133f80c: 48 8b f1                    	movq	%rcx, %rsi
18133f80f: 0f 11 45 e0                 	movups	%xmm0, -0x20(%rbp)
18133f813: 0f 11 45 f0                 	movups	%xmm0, -0x10(%rbp)
18133f817: e8 b4 e8 ff ff              	callq	0x18133e0d0 <.helpTxt+0xd0>
18133f81c: 8b 0d de 37 01 00           	movl	0x137de(%rip), %ecx     # 0x181353000
18133f822: 48 8b d8                    	movq	%rax, %rbx
18133f825: 48 8d 3d d4 37 01 00        	leaq	0x137d4(%rip), %rdi     # 0x181353000
18133f82c: 48 85 c0                    	testq	%rax, %rax
18133f82f: 74 3b                       	je	0x18133f86c <.helpTxt+0x186c>
18133f831: 48 8b d7                    	movq	%rdi, %rdx
18133f834: 48 2b d1                    	subq	%rcx, %rdx
18133f837: 48 8b ce                    	movq	%rsi, %rcx
18133f83a: 48 81 c2 d0 f4 47 00        	addq	$0x47f4d0, %rdx         # imm = 0x47F4D0
18133f841: ff d2                       	callq	*%rdx
18133f843: 8b 0d b7 37 01 00           	movl	0x137b7(%rip), %ecx     # 0x181353000
18133f849: 48 8b d3                    	movq	%rbx, %rdx
18133f84c: 48 2b f9                    	subq	%rcx, %rdi
18133f84f: 48 8b ce                    	movq	%rsi, %rcx
18133f852: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133f859: ff d0                       	callq	*%rax
18133f85b: b8 02 00 00 00              	movl	$0x2, %eax
18133f860: 48 81 c4 18 01 00 00        	addq	$0x118, %rsp            # imm = 0x118
18133f867: 5f                          	popq	%rdi
18133f868: 5e                          	popq	%rsi
18133f869: 5b                          	popq	%rbx
18133f86a: 5d                          	popq	%rbp
18133f86b: c3                          	retq
18133f86c: 48 8b c7                    	movq	%rdi, %rax
18133f86f: 48 2b c1                    	subq	%rcx, %rax
18133f872: 83 b8 1c fa cc 00 00        	cmpl	$0x0, 0xccfa1c(%rax)
18133f879: 7f 44                       	jg	0x18133f8bf <.helpTxt+0x18bf>
18133f87b: 8b 0d 7f 37 01 00           	movl	0x1377f(%rip), %ecx     # 0x181353000
18133f881: 48 8b c7                    	movq	%rdi, %rax
18133f884: 48 2b c1                    	subq	%rcx, %rax
18133f887: 48 8b ce                    	movq	%rsi, %rcx
18133f88a: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133f890: ff d0                       	callq	*%rax
18133f892: 8b 05 68 37 01 00           	movl	0x13768(%rip), %eax     # 0x181353000
18133f898: 48 8d 15 b1 1d 01 00        	leaq	0x11db1(%rip), %rdx     # 0x181351650
18133f89f: 48 2b f8                    	subq	%rax, %rdi
18133f8a2: 48 8b ce                    	movq	%rsi, %rcx
18133f8a5: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133f8ac: ff d0                       	callq	*%rax
18133f8ae: b8 02 00 00 00              	movl	$0x2, %eax
18133f8b3: 48 81 c4 18 01 00 00        	addq	$0x118, %rsp            # imm = 0x118
18133f8ba: 5f                          	popq	%rdi
18133f8bb: 5e                          	popq	%rsi
18133f8bc: 5b                          	popq	%rbx
18133f8bd: 5d                          	popq	%rbp
18133f8be: c3                          	retq
18133f8bf: 8b 05 3b 37 01 00           	movl	0x1373b(%rip), %eax     # 0x181353000
18133f8c5: 4c 89 a4 24 40 01 00 00     	movq	%r12, 0x140(%rsp)
18133f8cd: 4c 8b e7                    	movq	%rdi, %r12
18133f8d0: 4c 2b e0                    	subq	%rax, %r12
18133f8d3: 4c 89 b4 24 50 01 00 00     	movq	%r14, 0x150(%rsp)
18133f8db: 49 81 c4 40 e1 47 00        	addq	$0x47e140, %r12         # imm = 0x47E140
18133f8e2: 4c 89 bc 24 10 01 00 00     	movq	%r15, 0x110(%rsp)
18133f8ea: 45 33 ff                    	xorl	%r15d, %r15d
18133f8ed: 4c 8d 74 24 70              	leaq	0x70(%rsp), %r14
18133f8f2: 41 8b df                    	movl	%r15d, %ebx
18133f8f5: 8d 53 02                    	leal	0x2(%rbx), %edx
18133f8f8: 48 8b ce                    	movq	%rsi, %rcx
18133f8fb: 41 ff d4                    	callq	*%r12
18133f8fe: 0f 57 c9                    	xorps	%xmm1, %xmm1
18133f901: f2 0f 5a c8                 	cvtsd2ss	%xmm0, %xmm1
18133f905: 66 0f 7e c8                 	movd	%xmm1, %eax
18133f909: f3 41 0f 11 0e              	movss	%xmm1, (%r14)
18133f90e: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
18133f913: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
18133f918: 0f 84 05 04 00 00           	je	0x18133fd23 <.helpTxt+0x1d23>
18133f91e: ff c3                       	incl	%ebx
18133f920: 49 83 c6 04                 	addq	$0x4, %r14
18133f924: 83 fb 08                    	cmpl	$0x8, %ebx
18133f927: 7c cc                       	jl	0x18133f8f5 <.helpTxt+0x18f5>
18133f929: f3 0f 10 15 6b 1f 01 00     	movss	0x11f6b(%rip), %xmm2    # 0x18135189c
18133f931: 48 8d 4c 24 70              	leaq	0x70(%rsp), %rcx
18133f936: f3 0f 10 0d 42 1f 01 00     	movss	0x11f42(%rip), %xmm1    # 0x181351880
18133f93e: 41 8b c7                    	movl	%r15d, %eax
18133f941: f3 0f 10 01                 	movss	(%rcx), %xmm0
18133f945: 0f 2f d0                    	comiss	%xmm0, %xmm2
18133f948: 0f 87 98 03 00 00           	ja	0x18133fce6 <.helpTxt+0x1ce6>
18133f94e: 0f 2f c1                    	comiss	%xmm1, %xmm0
18133f951: 0f 87 8f 03 00 00           	ja	0x18133fce6 <.helpTxt+0x1ce6>
18133f957: ff c0                       	incl	%eax
18133f959: 48 83 c1 04                 	addq	$0x4, %rcx
18133f95d: 83 f8 06                    	cmpl	$0x6, %eax
18133f960: 7c df                       	jl	0x18133f941 <.helpTxt+0x1941>
18133f962: f3 0f 10 45 88              	movss	-0x78(%rbp), %xmm0
18133f967: 0f 29 b4 24 00 01 00 00     	movaps	%xmm6, 0x100(%rsp)
18133f96f: 0f 57 f6                    	xorps	%xmm6, %xmm6
18133f972: 0f 2f f0                    	comiss	%xmm0, %xmm6
18133f975: 0f 87 38 03 00 00           	ja	0x18133fcb3 <.helpTxt+0x1cb3>
18133f97b: 0f 2f 05 d6 1e 01 00        	comiss	0x11ed6(%rip), %xmm0    # 0x181351858
18133f982: 0f 87 2b 03 00 00           	ja	0x18133fcb3 <.helpTxt+0x1cb3>
18133f988: f3 0f 10 45 8c              	movss	-0x74(%rbp), %xmm0
18133f98d: 0f 2e c6                    	ucomiss	%xmm6, %xmm0
18133f990: 7a 02                       	jp	0x18133f994 <.helpTxt+0x1994>
18133f992: 74 13                       	je	0x18133f9a7 <.helpTxt+0x19a7>
18133f994: 0f 2e 05 81 1e 01 00        	ucomiss	0x11e81(%rip), %xmm0    # 0x18135181c
18133f99b: 0f 8a 12 03 00 00           	jp	0x18133fcb3 <.helpTxt+0x1cb3>
18133f9a1: 0f 85 0c 03 00 00           	jne	0x18133fcb3 <.helpTxt+0x1cb3>
18133f9a7: 8b 0d 53 36 01 00           	movl	0x13653(%rip), %ecx     # 0x181353000
18133f9ad: 48 8b c7                    	movq	%rdi, %rax
18133f9b0: 48 2b c1                    	subq	%rcx, %rax
18133f9b3: 4c 89 7d 48                 	movq	%r15, 0x48(%rbp)
18133f9b7: 48 05 60 0b 3a 00           	addq	$0x3a0b60, %rax         # imm = 0x3A0B60
18133f9bd: 48 8d 4d 48                 	leaq	0x48(%rbp), %rcx
18133f9c1: ff d0                       	callq	*%rax
18133f9c3: 48 8b 45 48                 	movq	0x48(%rbp), %rax
18133f9c7: 48 bb ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rbx # imm = 0x7FFFFFFDFFFF
18133f9d1: 48 05 00 00 ff ff           	addq	$-0x10000, %rax         # imm = 0xFFFF0000
18133f9d7: 48 3b c3                    	cmpq	%rbx, %rax
18133f9da: 0f 87 a0 02 00 00           	ja	0x18133fc80 <.helpTxt+0x1c80>
18133f9e0: 8b 0d 1a 36 01 00           	movl	0x1361a(%rip), %ecx     # 0x181353000
18133f9e6: 48 8b c7                    	movq	%rdi, %rax
18133f9e9: 48 2b c1                    	subq	%rcx, %rax
18133f9ec: 48 8d 4d 48                 	leaq	0x48(%rbp), %rcx
18133f9f0: 48 05 50 0c 3a 00           	addq	$0x3a0c50, %rax         # imm = 0x3A0C50
18133f9f6: ff d0                       	callq	*%rax
18133f9f8: 4c 8b c0                    	movq	%rax, %r8
18133f9fb: 48 8d 88 00 00 ff ff        	leaq	-0x10000(%rax), %rcx
18133fa02: 48 3b cb                    	cmpq	%rbx, %rcx
18133fa05: 0f 87 75 02 00 00           	ja	0x18133fc80 <.helpTxt+0x1c80>
18133fa0b: f3 0f 10 4d 88              	movss	-0x78(%rbp), %xmm1
18133fa10: 0f 28 c1                    	movaps	%xmm1, %xmm0
18133fa13: f3 0f 11 4c 24 50           	movss	%xmm1, 0x50(%rsp)
18133fa19: 0f 57 05 80 1e 01 00        	xorps	0x11e80(%rip), %xmm0    # 0x1813518a0
18133fa20: f3 0f 11 44 24 60           	movss	%xmm0, 0x60(%rsp)
18133fa26: f3 0f 11 44 24 64           	movss	%xmm0, 0x64(%rsp)
18133fa2c: f3 0f 11 44 24 68           	movss	%xmm0, 0x68(%rsp)
18133fa32: 0f 57 c0                    	xorps	%xmm0, %xmm0
18133fa35: 0f 11 45 90                 	movups	%xmm0, -0x70(%rbp)
18133fa39: c7 45 90 00 00 80 3f        	movl	$0x3f800000, -0x70(%rbp) # imm = 0x3F800000
18133fa40: 0f 11 45 a0                 	movups	%xmm0, -0x60(%rbp)
18133fa44: 0f 11 45 b0                 	movups	%xmm0, -0x50(%rbp)
18133fa48: 0f 11 45 c0                 	movups	%xmm0, -0x40(%rbp)
18133fa4c: f3 0f 10 45 8c              	movss	-0x74(%rbp), %xmm0
18133fa51: 0f 2e c6                    	ucomiss	%xmm6, %xmm0
18133fa54: f3 0f 11 4c 24 54           	movss	%xmm1, 0x54(%rsp)
18133fa5a: f3 0f 11 4c 24 58           	movss	%xmm1, 0x58(%rsp)
18133fa60: 7a 0c                       	jp	0x18133fa6e <.helpTxt+0x1a6e>
18133fa62: 48 ba 01 30 0c 00 02 00 00 00       	movabsq	$0x2000c3001, %rdx # imm = 0x2000C3001
18133fa6c: 74 0a                       	je	0x18133fa78 <.helpTxt+0x1a78>
18133fa6e: 48 ba 01 30 00 00 02 00 00 00       	movabsq	$0x200003001, %rdx # imm = 0x200003001
18133fa78: 8b 0d 82 35 01 00           	movl	0x13582(%rip), %ecx     # 0x181353000
18133fa7e: 4c 8d 4c 24 50              	leaq	0x50(%rsp), %r9
18133fa83: 4c 89 7c 24 48              	movq	%r15, 0x48(%rsp)
18133fa88: 48 8b c7                    	movq	%rdi, %rax
18133fa8b: 48 2b c1                    	subq	%rcx, %rax
18133fa8e: 8b 0d 6c 35 01 00           	movl	0x1356c(%rip), %ecx     # 0x181353000
18133fa94: 48 8b 98 60 9d cf 00        	movq	0xcf9d60(%rax), %rbx
18133fa9b: 48 8b c7                    	movq	%rdi, %rax
18133fa9e: 48 2b c1                    	subq	%rcx, %rax
18133faa1: 48 8d 4d 90                 	leaq	-0x70(%rbp), %rcx
18133faa5: 48 89 4c 24 40              	movq	%rcx, 0x40(%rsp)
18133faaa: 48 05 00 ed 2a 00           	addq	$0x2aed00, %rax         # imm = 0x2AED00
18133fab0: c6 44 24 38 0f              	movb	$0xf, 0x38(%rsp)
18133fab5: 48 8d 4c 24 70              	leaq	0x70(%rsp), %rcx
18133faba: c6 44 24 30 04              	movb	$0x4, 0x30(%rsp)
18133fabf: 48 89 54 24 28              	movq	%rdx, 0x28(%rsp)
18133fac4: 48 8d 54 24 7c              	leaq	0x7c(%rsp), %rdx
18133fac9: 4c 89 44 24 20              	movq	%r8, 0x20(%rsp)
18133face: 4c 8d 44 24 60              	leaq	0x60(%rsp), %r8
18133fad3: ff d0                       	callq	*%rax
18133fad5: 8b 15 25 35 01 00           	movl	0x13525(%rip), %edx     # 0x181353000
18133fadb: 48 8b cf                    	movq	%rdi, %rcx
18133fade: 48 2b ca                    	subq	%rdx, %rcx
18133fae1: 48 89 99 60 9d cf 00        	movq	%rbx, 0xcf9d60(%rcx)
18133fae8: 84 c0                       	testb	%al, %al
18133faea: 75 64                       	jne	0x18133fb50 <.helpTxt+0x1b50>
18133faec: 8b 0d 0e 35 01 00           	movl	0x1350e(%rip), %ecx     # 0x181353000
18133faf2: 48 8b c7                    	movq	%rdi, %rax
18133faf5: 48 2b c1                    	subq	%rcx, %rax
18133faf8: 48 8b ce                    	movq	%rsi, %rcx
18133fafb: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133fb01: ff d0                       	callq	*%rax
18133fb03: 8b 05 f7 34 01 00           	movl	0x134f7(%rip), %eax     # 0x181353000
18133fb09: 48 8d 15 a0 1b 01 00        	leaq	0x11ba0(%rip), %rdx     # 0x1813516b0
18133fb10: 48 2b f8                    	subq	%rax, %rdi
18133fb13: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133fb1a: 48 8b ce                    	movq	%rsi, %rcx
18133fb1d: ff d0                       	callq	*%rax
18133fb1f: b8 02 00 00 00              	movl	$0x2, %eax
18133fb24: 0f 28 b4 24 00 01 00 00     	movaps	0x100(%rsp), %xmm6
18133fb2c: 4c 8b b4 24 50 01 00 00     	movq	0x150(%rsp), %r14
18133fb34: 4c 8b a4 24 40 01 00 00     	movq	0x140(%rsp), %r12
18133fb3c: 4c 8b bc 24 10 01 00 00     	movq	0x110(%rsp), %r15
18133fb44: 48 81 c4 18 01 00 00        	addq	$0x118, %rsp            # imm = 0x118
18133fb4b: 5f                          	popq	%rdi
18133fb4c: 5e                          	popq	%rsi
18133fb4d: 5b                          	popq	%rbx
18133fb4e: 5d                          	popq	%rbp
18133fb4f: c3                          	retq
18133fb50: f3 0f 10 45 90              	movss	-0x70(%rbp), %xmm0
18133fb55: 66 0f 7e c0                 	movd	%xmm0, %eax
18133fb59: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
18133fb5e: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
18133fb63: 0f 84 e4 00 00 00           	je	0x18133fc4d <.helpTxt+0x1c4d>
18133fb69: 0f 2f f0                    	comiss	%xmm0, %xmm6
18133fb6c: 0f 87 db 00 00 00           	ja	0x18133fc4d <.helpTxt+0x1c4d>
18133fb72: 0f 2f 05 a3 1c 01 00        	comiss	0x11ca3(%rip), %xmm0    # 0x18135181c
18133fb79: 0f 87 ce 00 00 00           	ja	0x18133fc4d <.helpTxt+0x1c4d>
18133fb7f: 41 8b d7                    	movl	%r15d, %edx
18133fb82: 0f 1f 40 00                 	nopl	(%rax)
18133fb86: 66 66 0f 1f 84 00 00 00 00 00       	nopw	(%rax,%rax)
18133fb90: 8d 04 95 04 00 00 00        	leal	0x4(,%rdx,4), %eax
18133fb97: 8b 44 05 90                 	movl	-0x70(%rbp,%rax), %eax
18133fb9b: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
18133fba0: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
18133fba5: 0f 84 8e 00 00 00           	je	0x18133fc39 <.helpTxt+0x1c39>
18133fbab: ff c2                       	incl	%edx
18133fbad: 83 fa 06                    	cmpl	$0x6, %edx
18133fbb0: 7c de                       	jl	0x18133fb90 <.helpTxt+0x1b90>
18133fbb2: 8b 0d 48 34 01 00           	movl	0x13448(%rip), %ecx     # 0x181353000
18133fbb8: 48 8b c7                    	movq	%rdi, %rax
18133fbbb: f3 0f 10 4d 90              	movss	-0x70(%rbp), %xmm1
18133fbc0: 48 2b c1                    	subq	%rcx, %rax
18133fbc3: 0f 5a c9                    	cvtps2pd	%xmm1, %xmm1
18133fbc6: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
18133fbcc: 48 8b ce                    	movq	%rsi, %rcx
18133fbcf: ff d0                       	callq	*%rax
18133fbd1: 41 8b df                    	movl	%r15d, %ebx
18133fbd4: 0f 1f 40 00                 	nopl	(%rax)
18133fbd8: 0f 1f 84 00 00 00 00 00     	nopl	(%rax,%rax)
18133fbe0: 8b 05 1a 34 01 00           	movl	0x1341a(%rip), %eax     # 0x181353000
18133fbe6: 48 8b d7                    	movq	%rdi, %rdx
18133fbe9: 48 2b d0                    	subq	%rax, %rdx
18133fbec: 48 8b ce                    	movq	%rsi, %rcx
18133fbef: 8d 04 9d 04 00 00 00        	leal	0x4(,%rbx,4), %eax
18133fbf6: f3 0f 10 4c 05 90           	movss	-0x70(%rbp,%rax), %xmm1
18133fbfc: 0f 5a c9                    	cvtps2pd	%xmm1, %xmm1
18133fbff: 48 8d 82 f0 f4 47 00        	leaq	0x47f4f0(%rdx), %rax
18133fc06: ff d0                       	callq	*%rax
18133fc08: ff c3                       	incl	%ebx
18133fc0a: 83 fb 06                    	cmpl	$0x6, %ebx
18133fc0d: 7c d1                       	jl	0x18133fbe0 <.helpTxt+0x1be0>
18133fc0f: 8b 05 eb 33 01 00           	movl	0x133eb(%rip), %eax     # 0x181353000
18133fc15: 48 8b ce                    	movq	%rsi, %rcx
18133fc18: 48 2b f8                    	subq	%rax, %rdi
18133fc1b: 44 38 7d bd                 	cmpb	%r15b, -0x43(%rbp)
18133fc1f: 41 0f 95 c7                 	setne	%r15b
18133fc23: 41 8b d7                    	movl	%r15d, %edx
18133fc26: 48 8d 87 70 f2 47 00        	leaq	0x47f270(%rdi), %rax
18133fc2d: ff d0                       	callq	*%rax
18133fc2f: b8 08 00 00 00              	movl	$0x8, %eax
18133fc34: e9 eb fe ff ff              	jmp	0x18133fb24 <.helpTxt+0x1b24>
18133fc39: 48 8d 15 b0 1a 01 00        	leaq	0x11ab0(%rip), %rdx     # 0x1813516f0
18133fc40: 48 8b ce                    	movq	%rsi, %rcx
18133fc43: e8 28 e6 ff ff              	callq	0x18133e270 <.helpTxt+0x270>
18133fc48: e9 d7 fe ff ff              	jmp	0x18133fb24 <.helpTxt+0x1b24>
18133fc4d: 8b 0d ad 33 01 00           	movl	0x133ad(%rip), %ecx     # 0x181353000
18133fc53: 48 8b c7                    	movq	%rdi, %rax
18133fc56: 48 2b c1                    	subq	%rcx, %rax
18133fc59: 48 8b ce                    	movq	%rsi, %rcx
18133fc5c: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133fc62: ff d0                       	callq	*%rax
18133fc64: 8b 05 96 33 01 00           	movl	0x13396(%rip), %eax     # 0x181353000
18133fc6a: 48 8d 15 5f 1a 01 00        	leaq	0x11a5f(%rip), %rdx     # 0x1813516d0
18133fc71: 48 2b f8                    	subq	%rax, %rdi
18133fc74: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133fc7b: e9 9a fe ff ff              	jmp	0x18133fb1a <.helpTxt+0x1b1a>
18133fc80: 8b 0d 7a 33 01 00           	movl	0x1337a(%rip), %ecx     # 0x181353000
18133fc86: 48 8b c7                    	movq	%rdi, %rax
18133fc89: 48 2b c1                    	subq	%rcx, %rax
18133fc8c: 48 8b ce                    	movq	%rsi, %rcx
18133fc8f: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133fc95: ff d0                       	callq	*%rax
18133fc97: 8b 05 63 33 01 00           	movl	0x13363(%rip), %eax     # 0x181353000
18133fc9d: 48 8d 15 1c 17 01 00        	leaq	0x1171c(%rip), %rdx     # 0x1813513c0
18133fca4: 48 2b f8                    	subq	%rax, %rdi
18133fca7: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133fcae: e9 67 fe ff ff              	jmp	0x18133fb1a <.helpTxt+0x1b1a>
18133fcb3: 8b 0d 47 33 01 00           	movl	0x13347(%rip), %ecx     # 0x181353000
18133fcb9: 48 8b c7                    	movq	%rdi, %rax
18133fcbc: 48 2b c1                    	subq	%rcx, %rax
18133fcbf: 48 8b ce                    	movq	%rsi, %rcx
18133fcc2: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133fcc8: ff d0                       	callq	*%rax
18133fcca: 8b 05 30 33 01 00           	movl	0x13330(%rip), %eax     # 0x181353000
18133fcd0: 48 8d 15 b9 19 01 00        	leaq	0x119b9(%rip), %rdx     # 0x181351690
18133fcd7: 48 2b f8                    	subq	%rax, %rdi
18133fcda: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133fce1: e9 34 fe ff ff              	jmp	0x18133fb1a <.helpTxt+0x1b1a>
18133fce6: 8b 0d 14 33 01 00           	movl	0x13314(%rip), %ecx     # 0x181353000
18133fcec: 48 8b c7                    	movq	%rdi, %rax
18133fcef: 48 2b c1                    	subq	%rcx, %rax
18133fcf2: 48 8b ce                    	movq	%rsi, %rcx
18133fcf5: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133fcfb: ff d0                       	callq	*%rax
18133fcfd: 8b 05 fd 32 01 00           	movl	0x132fd(%rip), %eax     # 0x181353000
18133fd03: 48 8d 15 5e 18 01 00        	leaq	0x1185e(%rip), %rdx     # 0x181351568
18133fd0a: 48 2b f8                    	subq	%rax, %rdi
18133fd0d: 48 8b ce                    	movq	%rsi, %rcx
18133fd10: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133fd17: ff d0                       	callq	*%rax
18133fd19: b8 02 00 00 00              	movl	$0x2, %eax
18133fd1e: e9 09 fe ff ff              	jmp	0x18133fb2c <.helpTxt+0x1b2c>
18133fd23: 8b 0d d7 32 01 00           	movl	0x132d7(%rip), %ecx     # 0x181353000
18133fd29: 48 8b c7                    	movq	%rdi, %rax
18133fd2c: 48 2b c1                    	subq	%rcx, %rax
18133fd2f: 48 8b ce                    	movq	%rsi, %rcx
18133fd32: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133fd38: ff d0                       	callq	*%rax
18133fd3a: 8b 05 c0 32 01 00           	movl	0x132c0(%rip), %eax     # 0x181353000
18133fd40: 48 8d 15 31 19 01 00        	leaq	0x11931(%rip), %rdx     # 0x181351678
18133fd47: 48 2b f8                    	subq	%rax, %rdi
18133fd4a: 48 8b ce                    	movq	%rsi, %rcx
18133fd4d: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133fd54: ff d0                       	callq	*%rax
18133fd56: b8 02 00 00 00              	movl	$0x2, %eax
18133fd5b: e9 cc fd ff ff              	jmp	0x18133fb2c <.helpTxt+0x1b2c>
18133fd60: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
18133fd65: 48 89 74 24 10              	movq	%rsi, 0x10(%rsp)
18133fd6a: 57                          	pushq	%rdi
18133fd6b: 48 83 ec 70                 	subq	$0x70, %rsp
18133fd6f: 0f 57 c0                    	xorps	%xmm0, %xmm0
18133fd72: 48 8d 54 24 20              	leaq	0x20(%rsp), %rdx
18133fd77: 0f 11 44 24 20              	movups	%xmm0, 0x20(%rsp)
18133fd7c: 48 8b f1                    	movq	%rcx, %rsi
18133fd7f: 0f 11 44 24 30              	movups	%xmm0, 0x30(%rsp)
18133fd84: 0f 11 44 24 40              	movups	%xmm0, 0x40(%rsp)
18133fd89: e8 42 e3 ff ff              	callq	0x18133e0d0 <.helpTxt+0xd0>
18133fd8e: 48 8d 3d 6b 32 01 00        	leaq	0x1326b(%rip), %rdi     # 0x181353000
18133fd95: 48 8b d8                    	movq	%rax, %rbx
18133fd98: 48 8b ce                    	movq	%rsi, %rcx
18133fd9b: 48 85 c0                    	testq	%rax, %rax
18133fd9e: 74 45                       	je	0x18133fde5 <.helpTxt+0x1de5>
18133fda0: 44 8b 05 59 32 01 00        	movl	0x13259(%rip), %r8d     # 0x181353000
18133fda7: 48 8b d7                    	movq	%rdi, %rdx
18133fdaa: 49 2b d0                    	subq	%r8, %rdx
18133fdad: 48 81 c2 d0 f4 47 00        	addq	$0x47f4d0, %rdx         # imm = 0x47F4D0
18133fdb4: ff d2                       	callq	*%rdx
18133fdb6: 8b 0d 44 32 01 00           	movl	0x13244(%rip), %ecx     # 0x181353000
18133fdbc: 48 8b d3                    	movq	%rbx, %rdx
18133fdbf: 48 2b f9                    	subq	%rcx, %rdi
18133fdc2: 48 8b ce                    	movq	%rsi, %rcx
18133fdc5: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
18133fdcc: ff d0                       	callq	*%rax
18133fdce: b8 02 00 00 00              	movl	$0x2, %eax
18133fdd3: 4c 8d 5c 24 70              	leaq	0x70(%rsp), %r11
18133fdd8: 49 8b 5b 10                 	movq	0x10(%r11), %rbx
18133fddc: 49 8b 73 18                 	movq	0x18(%r11), %rsi
18133fde0: 49 8b e3                    	movq	%r11, %rsp
18133fde3: 5f                          	popq	%rdi
18133fde4: c3                          	retq
18133fde5: 8b 05 15 32 01 00           	movl	0x13215(%rip), %eax     # 0x181353000
18133fdeb: 48 8b df                    	movq	%rdi, %rbx
18133fdee: 48 2b d8                    	subq	%rax, %rbx
18133fdf1: 0f 29 74 24 60              	movaps	%xmm6, 0x60(%rsp)
18133fdf6: 48 81 c3 40 e1 47 00        	addq	$0x47e140, %rbx         # imm = 0x47E140
18133fdfd: 0f 29 7c 24 50              	movaps	%xmm7, 0x50(%rsp)
18133fe02: ba 02 00 00 00              	movl	$0x2, %edx
18133fe07: ff d3                       	callq	*%rbx
18133fe09: 0f 57 ff                    	xorps	%xmm7, %xmm7
18133fe0c: ba 03 00 00 00              	movl	$0x3, %edx
18133fe11: 48 8b ce                    	movq	%rsi, %rcx
18133fe14: f2 0f 5a f8                 	cvtsd2ss	%xmm0, %xmm7
18133fe18: ff d3                       	callq	*%rbx
18133fe1a: 66 0f 7e f8                 	movd	%xmm7, %eax
18133fe1e: 0f 57 f6                    	xorps	%xmm6, %xmm6
18133fe21: f2 0f 5a f0                 	cvtsd2ss	%xmm0, %xmm6
18133fe25: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
18133fe2a: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
18133fe2f: 0f 84 b1 01 00 00           	je	0x18133ffe6 <.helpTxt+0x1fe6>
18133fe35: 66 0f 7e f0                 	movd	%xmm6, %eax
18133fe39: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
18133fe3e: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
18133fe43: 0f 84 9d 01 00 00           	je	0x18133ffe6 <.helpTxt+0x1fe6>
18133fe49: f3 0f 10 05 3b 1a 01 00     	movss	0x11a3b(%rip), %xmm0    # 0x18135188c
18133fe51: 0f 2f c7                    	comiss	%xmm7, %xmm0
18133fe54: 0f 87 8c 01 00 00           	ja	0x18133ffe6 <.helpTxt+0x1fe6>
18133fe5a: 0f 2f 3d 03 1a 01 00        	comiss	0x11a03(%rip), %xmm7    # 0x181351864
18133fe61: 0f 87 7f 01 00 00           	ja	0x18133ffe6 <.helpTxt+0x1fe6>
18133fe67: f3 0f 10 05 25 1a 01 00     	movss	0x11a25(%rip), %xmm0    # 0x181351894
18133fe6f: 0f 2f c6                    	comiss	%xmm6, %xmm0
18133fe72: 0f 87 6e 01 00 00           	ja	0x18133ffe6 <.helpTxt+0x1fe6>
18133fe78: 0f 2f 35 ed 19 01 00        	comiss	0x119ed(%rip), %xmm6    # 0x18135186c
18133fe7f: 0f 87 61 01 00 00           	ja	0x18133ffe6 <.helpTxt+0x1fe6>
18133fe85: 8b 0d 75 31 01 00           	movl	0x13175(%rip), %ecx     # 0x181353000
18133fe8b: 48 8b c7                    	movq	%rdi, %rax
18133fe8e: 48 2b c1                    	subq	%rcx, %rax
18133fe91: ba 04 00 00 00              	movl	$0x4, %edx
18133fe96: 48 05 f0 fb 47 00           	addq	$0x47fbf0, %rax         # imm = 0x47FBF0
18133fe9c: 48 8b ce                    	movq	%rsi, %rcx
18133fe9f: ff d0                       	callq	*%rax
18133fea1: 45 33 c9                    	xorl	%r9d, %r9d
18133fea4: 8b d8                       	movl	%eax, %ebx
18133fea6: 85 c0                       	testl	%eax, %eax
18133fea8: 74 6b                       	je	0x18133ff15 <.helpTxt+0x1f15>
18133feaa: 8b 15 50 31 01 00           	movl	0x13150(%rip), %edx     # 0x181353000
18133feb0: 48 8b cf                    	movq	%rdi, %rcx
18133feb3: 48 2b ca                    	subq	%rdx, %rcx
18133feb6: 4c 39 89 70 21 96 00        	cmpq	%r9, 0x962170(%rcx)
18133febd: 74 42                       	je	0x18133ff01 <.helpTxt+0x1f01>
18133febf: 8b 05 3b 31 01 00           	movl	0x1313b(%rip), %eax     # 0x181353000
18133fec5: 48 8b cf                    	movq	%rdi, %rcx
18133fec8: 48 2b c8                    	subq	%rax, %rcx
18133fecb: 4c 39 89 38 1a 96 00        	cmpq	%r9, 0x961a38(%rcx)
18133fed2: 74 2d                       	je	0x18133ff01 <.helpTxt+0x1f01>
18133fed4: 8b 0d 26 31 01 00           	movl	0x13126(%rip), %ecx     # 0x181353000
18133feda: 48 8b c7                    	movq	%rdi, %rax
18133fedd: 48 2b c1                    	subq	%rcx, %rax
18133fee0: 48 05 80 45 26 00           	addq	$0x264580, %rax         # imm = 0x264580
18133fee6: ff d0                       	callq	*%rax
18133fee8: 4c 8b c8                    	movq	%rax, %r9
18133feeb: 48 8d 88 00 00 ff ff        	leaq	-0x10000(%rax), %rcx
18133fef2: 48 b8 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rax # imm = 0x7FFFFFFDFFFF
18133fefc: 48 3b c8                    	cmpq	%rax, %rcx
18133feff: 76 14                       	jbe	0x18133ff15 <.helpTxt+0x1f15>
18133ff01: 48 8d 15 80 14 01 00        	leaq	0x11480(%rip), %rdx     # 0x181351388
18133ff08: 48 8b ce                    	movq	%rsi, %rcx
18133ff0b: e8 60 e3 ff ff              	callq	0x18133e270 <.helpTxt+0x270>
18133ff10: e9 09 01 00 00              	jmp	0x18134001e <.helpTxt+0x201e>
18133ff15: 4c 8b 44 24 40              	movq	0x40(%rsp), %r8
18133ff1a: 48 8b ce                    	movq	%rsi, %rcx
18133ff1d: 48 8b 54 24 20              	movq	0x20(%rsp), %rdx
18133ff22: e8 49 e1 ff ff              	callq	0x18133e070 <.helpTxt+0x70>
18133ff27: 48 85 c0                    	testq	%rax, %rax
18133ff2a: 74 0d                       	je	0x18133ff39 <.helpTxt+0x1f39>
18133ff2c: 48 8b d0                    	movq	%rax, %rdx
18133ff2f: e8 3c e3 ff ff              	callq	0x18133e270 <.helpTxt+0x270>
18133ff34: e9 e5 00 00 00              	jmp	0x18134001e <.helpTxt+0x201e>
18133ff39: 48 8b 44 24 30              	movq	0x30(%rsp), %rax
18133ff3e: 45 33 c0                    	xorl	%r8d, %r8d
18133ff41: 4c 63 54 24 48              	movslq	0x48(%rsp), %r10
18133ff46: c6 05 c2 30 01 00 01        	movb	$0x1, 0x130c2(%rip)     # 0x18135300f
18133ff4d: f3 0f 11 78 18              	movss	%xmm7, 0x18(%rax)
18133ff52: f3 0f 11 70 1c              	movss	%xmm6, 0x1c(%rax)
18133ff57: 83 48 10 03                 	orl	$0x3, 0x10(%rax)
18133ff5b: 48 8b 44 24 28              	movq	0x28(%rsp), %rax
18133ff60: 83 48 10 04                 	orl	$0x4, 0x10(%rax)
18133ff64: 45 85 d2                    	testl	%r10d, %r10d
18133ff67: 7e 31                       	jle	0x18133ff9a <.helpTxt+0x1f9a>
18133ff69: 4c 8b 5c 24 38              	movq	0x38(%rsp), %r11
18133ff6e: 66 90                       	nop
18133ff70: 42 8d 04 c5 08 00 00 00     	leal	0x8(,%r8,8), %eax
18133ff78: 41 ff c0                    	incl	%r8d
18133ff7b: 4a 8b 14 18                 	movq	(%rax,%r11), %rdx
18133ff7f: 48 8b 42 18                 	movq	0x18(%rdx), %rax
18133ff83: 83 48 10 03                 	orl	$0x3, 0x10(%rax)
18133ff87: f3 0f 11 78 18              	movss	%xmm7, 0x18(%rax)
18133ff8c: f3 0f 11 70 1c              	movss	%xmm6, 0x1c(%rax)
18133ff91: 83 4a 10 01                 	orl	$0x1, 0x10(%rdx)
18133ff95: 45 3b c2                    	cmpl	%r10d, %r8d
18133ff98: 7c d6                       	jl	0x18133ff70 <.helpTxt+0x1f70>
18133ff9a: 8b 0d 60 30 01 00           	movl	0x13060(%rip), %ecx     # 0x181353000
18133ffa0: 48 8b c7                    	movq	%rdi, %rax
18133ffa3: 48 2b c1                    	subq	%rcx, %rax
18133ffa6: c7 80 98 b0 ce 00 02 00 00 00       	movl	$0x2, 0xceb098(%rax)
18133ffb0: 85 db                       	testl	%ebx, %ebx
18133ffb2: 74 13                       	je	0x18133ffc7 <.helpTxt+0x1fc7>
18133ffb4: f3 41 0f 11 39              	movss	%xmm7, (%r9)
18133ffb9: f3 41 0f 11 71 04           	movss	%xmm6, 0x4(%r9)
18133ffbf: 41 c7 41 08 00 00 00 00     	movl	$0x0, 0x8(%r9)
18133ffc7: 8b 05 33 30 01 00           	movl	0x13033(%rip), %eax     # 0x181353000
18133ffcd: 49 8b d2                    	movq	%r10, %rdx
18133ffd0: 48 2b f8                    	subq	%rax, %rdi
18133ffd3: 48 8b ce                    	movq	%rsi, %rcx
18133ffd6: 48 8d 87 d0 f3 47 00        	leaq	0x47f3d0(%rdi), %rax
18133ffdd: ff d0                       	callq	*%rax
18133ffdf: b8 01 00 00 00              	movl	$0x1, %eax
18133ffe4: eb 38                       	jmp	0x18134001e <.helpTxt+0x201e>
18133ffe6: 8b 0d 14 30 01 00           	movl	0x13014(%rip), %ecx     # 0x181353000
18133ffec: 48 8b c7                    	movq	%rdi, %rax
18133ffef: 48 2b c1                    	subq	%rcx, %rax
18133fff2: 48 8b ce                    	movq	%rsi, %rcx
18133fff5: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18133fffb: ff d0                       	callq	*%rax
18133fffd: 8b 05 fd 2f 01 00           	movl	0x12ffd(%rip), %eax     # 0x181353000
181340003: 48 8d 15 5e 13 01 00        	leaq	0x1135e(%rip), %rdx     # 0x181351368
18134000a: 48 2b f8                    	subq	%rax, %rdi
18134000d: 48 8b ce                    	movq	%rsi, %rcx
181340010: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
181340017: ff d0                       	callq	*%rax
181340019: b8 02 00 00 00              	movl	$0x2, %eax
18134001e: 0f 28 74 24 60              	movaps	0x60(%rsp), %xmm6
181340023: 4c 8d 5c 24 70              	leaq	0x70(%rsp), %r11
181340028: 49 8b 5b 10                 	movq	0x10(%r11), %rbx
18134002c: 49 8b 73 18                 	movq	0x18(%r11), %rsi
181340030: 0f 28 7c 24 50              	movaps	0x50(%rsp), %xmm7
181340035: 49 8b e3                    	movq	%r11, %rsp
181340038: 5f                          	popq	%rdi
181340039: c3                          	retq
18134003a: cc                          	int3
18134003b: cc                          	int3
18134003c: cc                          	int3
18134003d: cc                          	int3
18134003e: cc                          	int3
18134003f: cc                          	int3
181340040: 40 53                       	pushq	%rbx
181340042: 55                          	pushq	%rbp
181340043: 56                          	pushq	%rsi
181340044: 48 83 ec 50                 	subq	$0x50, %rsp
181340048: 33 db                       	xorl	%ebx, %ebx
18134004a: 48 8b f1                    	movq	%rcx, %rsi
18134004d: 38 1d b9 2f 01 00           	cmpb	%bl, 0x12fb9(%rip)      # 0x18135300c
181340053: 48 ba ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rdx # imm = 0x7FFFFFFDFFFF
18134005d: 74 58                       	je	0x1813400b7 <.helpTxt+0x20b7>
18134005f: 48 3b 0d b2 2f 01 00        	cmpq	0x12fb2(%rip), %rcx     # 0x181353018
181340066: 75 4f                       	jne	0x1813400b7 <.helpTxt+0x20b7>
181340068: 48 81 c1 00 00 ff ff        	addq	$-0x10000, %rcx         # imm = 0xFFFF0000
18134006f: 48 3b ca                    	cmpq	%rdx, %rcx
181340072: 77 43                       	ja	0x1813400b7 <.helpTxt+0x20b7>
181340074: 48 8b 05 a5 2f 01 00        	movq	0x12fa5(%rip), %rax     # 0x181353020
18134007b: 48 39 46 08                 	cmpq	%rax, 0x8(%rsi)
18134007f: 75 36                       	jne	0x1813400b7 <.helpTxt+0x20b7>
181340081: 38 1d 87 2f 01 00           	cmpb	%bl, 0x12f87(%rip)      # 0x18135300e
181340087: b0 01                       	movb	$0x1, %al
181340089: 74 06                       	je	0x181340091 <.helpTxt+0x2091>
18134008b: 44 0f b6 c0                 	movzbl	%al, %r8d
18134008f: eb 03                       	jmp	0x181340094 <.helpTxt+0x2094>
181340091: 45 32 c0                    	xorb	%r8b, %r8b
181340094: 38 1d 75 2f 01 00           	cmpb	%bl, 0x12f75(%rip)      # 0x18135300f
18134009a: 74 27                       	je	0x1813400c3 <.helpTxt+0x20c3>
18134009c: 48 8b 6e 40                 	movq	0x40(%rsi), %rbp
1813400a0: 41 b1 01                    	movb	$0x1, %r9b
1813400a3: 88 1d 63 2f 01 00           	movb	%bl, 0x12f63(%rip)      # 0x18135300c
1813400a9: 88 1d 5f 2f 01 00           	movb	%bl, 0x12f5f(%rip)      # 0x18135300e
1813400af: 88 1d 5a 2f 01 00           	movb	%bl, 0x12f5a(%rip)      # 0x18135300f
1813400b5: eb 2f                       	jmp	0x1813400e6 <.helpTxt+0x20e6>
1813400b7: 32 c0                       	xorb	%al, %al
1813400b9: 48 8d 8e 00 00 ff ff        	leaq	-0x10000(%rsi), %rcx
1813400c0: 45 32 c0                    	xorb	%r8b, %r8b
1813400c3: 45 32 c9                    	xorb	%r9b, %r9b
1813400c6: 88 1d 40 2f 01 00           	movb	%bl, 0x12f40(%rip)      # 0x18135300c
1813400cc: 88 1d 3c 2f 01 00           	movb	%bl, 0x12f3c(%rip)      # 0x18135300e
1813400d2: 88 1d 37 2f 01 00           	movb	%bl, 0x12f37(%rip)      # 0x18135300f
1813400d8: 48 3b ca                    	cmpq	%rdx, %rcx
1813400db: 77 06                       	ja	0x1813400e3 <.helpTxt+0x20e3>
1813400dd: 48 8b 6e 40                 	movq	0x40(%rsi), %rbp
1813400e1: eb 03                       	jmp	0x1813400e6 <.helpTxt+0x20e6>
1813400e3: 48 8b eb                    	movq	%rbx, %rbp
1813400e6: 48 89 7c 24 70              	movq	%rdi, 0x70(%rsp)
1813400eb: 4c 89 7c 24 40              	movq	%r15, 0x40(%rsp)
1813400f0: 84 c0                       	testb	%al, %al
1813400f2: 0f 84 f3 03 00 00           	je	0x1813404eb <.helpTxt+0x24eb>
1813400f8: 48 8d 85 00 00 ff ff        	leaq	-0x10000(%rbp), %rax
1813400ff: 48 3b c2                    	cmpq	%rdx, %rax
181340102: 0f 87 e3 03 00 00           	ja	0x1813404eb <.helpTxt+0x24eb>
181340108: 4c 8b 7d 40                 	movq	0x40(%rbp), %r15
18134010c: 49 8d 87 00 00 ff ff        	leaq	-0x10000(%r15), %rax
181340113: 48 3b c2                    	cmpq	%rdx, %rax
181340116: 0f 87 cf 03 00 00           	ja	0x1813404eb <.helpTxt+0x24eb>
18134011c: 4c 89 64 24 78              	movq	%r12, 0x78(%rsp)
181340121: 48 8d 3d d8 2e 01 00        	leaq	0x12ed8(%rip), %rdi     # 0x181353000
181340128: 4c 89 ac 24 80 00 00 00     	movq	%r13, 0x80(%rsp)
181340130: 4c 89 74 24 48              	movq	%r14, 0x48(%rsp)
181340135: 0f 29 74 24 30              	movaps	%xmm6, 0x30(%rsp)
18134013a: 0f 57 f6                    	xorps	%xmm6, %xmm6
18134013d: 45 84 c0                    	testb	%r8b, %r8b
181340140: 74 75                       	je	0x1813401b7 <.helpTxt+0x21b7>
181340142: 38 1d 0c 2f 01 00           	cmpb	%bl, 0x12f0c(%rip)      # 0x181353054
181340148: 74 6d                       	je	0x1813401b7 <.helpTxt+0x21b7>
18134014a: 8b 0d b0 2e 01 00           	movl	0x12eb0(%rip), %ecx     # 0x181353000
181340150: 48 8b c7                    	movq	%rdi, %rax
181340153: 48 2b c1                    	subq	%rcx, %rax
181340156: 38 98 88 35 9f 00           	cmpb	%bl, 0x9f3588(%rax)
18134015c: 74 59                       	je	0x1813401b7 <.helpTxt+0x21b7>
18134015e: 8b 0d 9c 2e 01 00           	movl	0x12e9c(%rip), %ecx     # 0x181353000
181340164: 48 8b c7                    	movq	%rdi, %rax
181340167: 48 2b c1                    	subq	%rcx, %rax
18134016a: 38 98 89 35 9f 00           	cmpb	%bl, 0x9f3589(%rax)
181340170: 74 45                       	je	0x1813401b7 <.helpTxt+0x21b7>
181340172: 8b 0d 88 2e 01 00           	movl	0x12e88(%rip), %ecx     # 0x181353000
181340178: 48 8b c7                    	movq	%rdi, %rax
18134017b: 48 2b c1                    	subq	%rcx, %rax
18134017e: 83 b8 8c 35 9f 00 02        	cmpl	$0x2, 0x9f358c(%rax)
181340185: 75 30                       	jne	0x1813401b7 <.helpTxt+0x21b7>
181340187: f3 41 0f 10 47 20           	movss	0x20(%r15), %xmm0
18134018d: 0f 2e c6                    	ucomiss	%xmm6, %xmm0
181340190: 7a 25                       	jp	0x1813401b7 <.helpTxt+0x21b7>
181340192: 75 23                       	jne	0x1813401b7 <.helpTxt+0x21b7>
181340194: f3 0f 10 0d b4 2e 01 00     	movss	0x12eb4(%rip), %xmm1    # 0x181353050
18134019c: 0f 2f 0d ed 16 01 00        	comiss	0x116ed(%rip), %xmm1    # 0x181351890
1813401a3: 76 12                       	jbe	0x1813401b7 <.helpTxt+0x21b7>
1813401a5: f3 0f 10 05 bb 16 01 00     	movss	0x116bb(%rip), %xmm0    # 0x181351868
1813401ad: 0f 2f c1                    	comiss	%xmm1, %xmm0
1813401b0: 76 05                       	jbe	0x1813401b7 <.helpTxt+0x21b7>
1813401b2: 41 b6 01                    	movb	$0x1, %r14b
1813401b5: eb 03                       	jmp	0x1813401ba <.helpTxt+0x21ba>
1813401b7: 45 32 f6                    	xorb	%r14b, %r14b
1813401ba: 48 8b d5                    	movq	%rbp, %rdx
1813401bd: 44 88 74 24 20              	movb	%r14b, 0x20(%rsp)
1813401c2: 48 8b ce                    	movq	%rsi, %rcx
1813401c5: e8 d6 ec ff ff              	callq	0x18133eea0 <.helpTxt+0xea0>
1813401ca: 8b 0d 30 2e 01 00           	movl	0x12e30(%rip), %ecx     # 0x181353000
1813401d0: 48 8b c7                    	movq	%rdi, %rax
1813401d3: 48 2b c1                    	subq	%rcx, %rax
1813401d6: 8b 0d 24 2e 01 00           	movl	0x12e24(%rip), %ecx     # 0x181353000
1813401dc: 44 0f b6 a0 8a 35 9f 00     	movzbl	0x9f358a(%rax), %r12d
1813401e4: 48 8b c7                    	movq	%rdi, %rax
1813401e7: 48 2b c1                    	subq	%rcx, %rax
1813401ea: 4c 8b a8 98 35 9f 00        	movq	0x9f3598(%rax), %r13
1813401f1: 45 84 f6                    	testb	%r14b, %r14b
1813401f4: 0f 84 88 00 00 00           	je	0x181340282 <.helpTxt+0x2282>
1813401fa: 8b 0d 00 2e 01 00           	movl	0x12e00(%rip), %ecx     # 0x181353000
181340200: 48 8b c7                    	movq	%rdi, %rax
181340203: f3 0f 10 25 09 16 01 00     	movss	0x11609(%rip), %xmm4    # 0x181351814
18134020b: 48 2b c1                    	subq	%rcx, %rax
18134020e: f3 0f 10 05 06 16 01 00     	movss	0x11606(%rip), %xmm0    # 0x18135181c
181340216: f3 0f 10 1d 66 16 01 00     	movss	0x11666(%rip), %xmm3    # 0x181351884
18134021e: f3 0f 10 15 62 16 01 00     	movss	0x11662(%rip), %xmm2    # 0x181351888
181340226: c6 80 8a 35 9f 00 01        	movb	$0x1, 0x9f358a(%rax)
18134022d: 48 8b c7                    	movq	%rdi, %rax
181340230: 8b 0d ca 2d 01 00           	movl	0x12dca(%rip), %ecx     # 0x181353000
181340236: 48 2b c1                    	subq	%rcx, %rax
181340239: f3 0f 10 88 98 35 9f 00     	movss	0x9f3598(%rax), %xmm1
181340241: 0f 2f cc                    	comiss	%xmm4, %xmm1
181340244: 72 05                       	jb	0x18134024b <.helpTxt+0x224b>
181340246: 0f 28 c8                    	movaps	%xmm0, %xmm1
181340249: eb 0d                       	jmp	0x181340258 <.helpTxt+0x2258>
18134024b: 0f 2f d9                    	comiss	%xmm1, %xmm3
18134024e: 72 05                       	jb	0x181340255 <.helpTxt+0x2255>
181340250: 0f 28 ca                    	movaps	%xmm2, %xmm1
181340253: eb 03                       	jmp	0x181340258 <.helpTxt+0x2258>
181340255: 0f 57 c9                    	xorps	%xmm1, %xmm1
181340258: f3 0f 11 88 98 35 9f 00     	movss	%xmm1, 0x9f3598(%rax)
181340260: f3 0f 10 88 9c 35 9f 00     	movss	0x9f359c(%rax), %xmm1
181340268: 0f 2f cc                    	comiss	%xmm4, %xmm1
18134026b: 73 0d                       	jae	0x18134027a <.helpTxt+0x227a>
18134026d: 0f 2f d9                    	comiss	%xmm1, %xmm3
181340270: 72 05                       	jb	0x181340277 <.helpTxt+0x2277>
181340272: 0f 28 c2                    	movaps	%xmm2, %xmm0
181340275: eb 03                       	jmp	0x18134027a <.helpTxt+0x227a>
181340277: 0f 57 c0                    	xorps	%xmm0, %xmm0
18134027a: f3 0f 11 80 9c 35 9f 00     	movss	%xmm0, 0x9f359c(%rax)
181340282: 8b 0d 78 2d 01 00           	movl	0x12d78(%rip), %ecx     # 0x181353000
181340288: 48 8b c7                    	movq	%rdi, %rax
18134028b: 48 2b c1                    	subq	%rcx, %rax
18134028e: 48 8b ce                    	movq	%rsi, %rcx
181340291: 48 05 80 78 26 00           	addq	$0x267880, %rax         # imm = 0x267880
181340297: ff d0                       	callq	*%rax
181340299: 0f 28 74 24 30              	movaps	0x30(%rsp), %xmm6
18134029e: 45 84 f6                    	testb	%r14b, %r14b
1813402a1: 74 23                       	je	0x1813402c6 <.helpTxt+0x22c6>
1813402a3: 8b 0d 57 2d 01 00           	movl	0x12d57(%rip), %ecx     # 0x181353000
1813402a9: 48 8b c7                    	movq	%rdi, %rax
1813402ac: 48 2b c1                    	subq	%rcx, %rax
1813402af: 44 88 a0 8a 35 9f 00        	movb	%r12b, 0x9f358a(%rax)
1813402b6: 8b 05 44 2d 01 00           	movl	0x12d44(%rip), %eax     # 0x181353000
1813402bc: 48 2b f8                    	subq	%rax, %rdi
1813402bf: 4c 89 af 98 35 9f 00        	movq	%r13, 0x9f3598(%rdi)
1813402c6: f3 0f 10 45 58              	movss	0x58(%rbp), %xmm0
1813402cb: f3 41 0f 10 5f 18           	movss	0x18(%r15), %xmm3
1813402d1: f3 41 0f 10 57 1c           	movss	0x1c(%r15), %xmm2
1813402d7: 44 8b 55 20                 	movl	0x20(%rbp), %r10d
1813402db: 48 8b 46 08                 	movq	0x8(%rsi), %rax
1813402df: f3 0f 10 4d 5c              	movss	0x5c(%rbp), %xmm1
1813402e4: 4c 8b 4d 28                 	movq	0x28(%rbp), %r9
1813402e8: 4c 8b ac 24 80 00 00 00     	movq	0x80(%rsp), %r13
1813402f0: 4c 8b 64 24 78              	movq	0x78(%rsp), %r12
1813402f5: f3 0f 11 05 3b 2d 01 00     	movss	%xmm0, 0x12d3b(%rip)    # 0x181353038
1813402fd: f3 0f 10 05 53 2d 01 00     	movss	0x12d53(%rip), %xmm0    # 0x181353058
181340305: 44 88 35 49 2d 01 00        	movb	%r14b, 0x12d49(%rip)    # 0x181353055
18134030c: 4c 8b 74 24 48              	movq	0x48(%rsp), %r14
181340311: f3 0f 11 05 4f 2d 01 00     	movss	%xmm0, 0x12d4f(%rip)    # 0x181353068
181340319: f3 0f 11 1d 0f 2d 01 00     	movss	%xmm3, 0x12d0f(%rip)    # 0x181353030
181340321: f3 0f 11 15 0b 2d 01 00     	movss	%xmm2, 0x12d0b(%rip)    # 0x181353034
181340329: f3 0f 11 0d 0b 2d 01 00     	movss	%xmm1, 0x12d0b(%rip)    # 0x18135303c
181340331: f3 0f 11 1d 27 2d 01 00     	movss	%xmm3, 0x12d27(%rip)    # 0x181353060
181340339: f3 0f 11 15 23 2d 01 00     	movss	%xmm2, 0x12d23(%rip)    # 0x181353064
181340341: 48 89 05 e0 2c 01 00        	movq	%rax, 0x12ce0(%rip)     # 0x181353028
181340348: 44 89 15 f1 2c 01 00        	movl	%r10d, 0x12cf1(%rip)    # 0x181353040
18134034f: c6 05 b7 2c 01 00 01        	movb	$0x1, 0x12cb7(%rip)     # 0x18135300d
181340356: 41 81 fa 00 01 00 00        	cmpl	$0x100, %r10d           # imm = 0x100
18134035d: 0f 87 a3 01 00 00           	ja	0x181340506 <.helpTxt+0x2506>
181340363: 49 8d 81 00 00 ff ff        	leaq	-0x10000(%r9), %rax
18134036a: 48 bf ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rdi # imm = 0x7FFFFFFDFFFF
181340374: 48 3b c7                    	cmpq	%rdi, %rax
181340377: 0f 87 89 01 00 00           	ja	0x181340506 <.helpTxt+0x2506>
18134037d: 41 83 fa 04                 	cmpl	$0x4, %r10d
181340381: 0f 8c 0d 01 00 00           	jl	0x181340494 <.helpTxt+0x2494>
181340387: 45 8d 5a fd                 	leal	-0x3(%r10), %r11d
18134038b: 41 b8 03 00 00 00           	movl	$0x3, %r8d
181340391: 8d 04 dd 08 00 00 00        	leal	0x8(,%rbx,8), %eax
181340398: 4a 8b 14 08                 	movq	(%rax,%r9), %rdx
18134039c: 48 8d 82 00 00 ff ff        	leaq	-0x10000(%rdx), %rax
1813403a3: 48 3b c7                    	cmpq	%rdi, %rax
1813403a6: 77 25                       	ja	0x1813403cd <.helpTxt+0x23cd>
1813403a8: 8b 42 10                    	movl	0x10(%rdx), %eax
1813403ab: a8 20                       	testb	$0x20, %al
1813403ad: 74 0d                       	je	0x1813403bc <.helpTxt+0x23bc>
1813403af: f3 0f 58 5a 30              	addss	0x30(%rdx), %xmm3
1813403b4: f3 0f 11 1d a4 2c 01 00     	movss	%xmm3, 0x12ca4(%rip)    # 0x181353060
1813403bc: a8 40                       	testb	$0x40, %al
1813403be: 74 0d                       	je	0x1813403cd <.helpTxt+0x23cd>
1813403c0: f3 0f 58 52 34              	addss	0x34(%rdx), %xmm2
1813403c5: f3 0f 11 15 97 2c 01 00     	movss	%xmm2, 0x12c97(%rip)    # 0x181353064
1813403cd: 42 8d 04 c5 f8 ff ff ff     	leal	-0x8(,%r8,8), %eax
1813403d5: 4a 8b 14 08                 	movq	(%rax,%r9), %rdx
1813403d9: 48 8d 82 00 00 ff ff        	leaq	-0x10000(%rdx), %rax
1813403e0: 48 3b c7                    	cmpq	%rdi, %rax
1813403e3: 77 25                       	ja	0x18134040a <.helpTxt+0x240a>
1813403e5: 8b 42 10                    	movl	0x10(%rdx), %eax
1813403e8: a8 20                       	testb	$0x20, %al
1813403ea: 74 0d                       	je	0x1813403f9 <.helpTxt+0x23f9>
1813403ec: f3 0f 58 5a 30              	addss	0x30(%rdx), %xmm3
1813403f1: f3 0f 11 1d 67 2c 01 00     	movss	%xmm3, 0x12c67(%rip)    # 0x181353060
1813403f9: a8 40                       	testb	$0x40, %al
1813403fb: 74 0d                       	je	0x18134040a <.helpTxt+0x240a>
1813403fd: f3 0f 58 52 34              	addss	0x34(%rdx), %xmm2
181340402: f3 0f 11 15 5a 2c 01 00     	movss	%xmm2, 0x12c5a(%rip)    # 0x181353064
18134040a: 42 8d 04 c5 00 00 00 00     	leal	(,%r8,8), %eax
181340412: 4a 8b 14 08                 	movq	(%rax,%r9), %rdx
181340416: 48 8d 82 00 00 ff ff        	leaq	-0x10000(%rdx), %rax
18134041d: 48 3b c7                    	cmpq	%rdi, %rax
181340420: 77 25                       	ja	0x181340447 <.helpTxt+0x2447>
181340422: 8b 42 10                    	movl	0x10(%rdx), %eax
181340425: a8 20                       	testb	$0x20, %al
181340427: 74 0d                       	je	0x181340436 <.helpTxt+0x2436>
181340429: f3 0f 58 5a 30              	addss	0x30(%rdx), %xmm3
18134042e: f3 0f 11 1d 2a 2c 01 00     	movss	%xmm3, 0x12c2a(%rip)    # 0x181353060
181340436: a8 40                       	testb	$0x40, %al
181340438: 74 0d                       	je	0x181340447 <.helpTxt+0x2447>
18134043a: f3 0f 58 52 34              	addss	0x34(%rdx), %xmm2
18134043f: f3 0f 11 15 1d 2c 01 00     	movss	%xmm2, 0x12c1d(%rip)    # 0x181353064
181340447: 42 8d 04 c5 08 00 00 00     	leal	0x8(,%r8,8), %eax
18134044f: 4a 8b 14 08                 	movq	(%rax,%r9), %rdx
181340453: 48 8d 82 00 00 ff ff        	leaq	-0x10000(%rdx), %rax
18134045a: 48 3b c7                    	cmpq	%rdi, %rax
18134045d: 77 25                       	ja	0x181340484 <.helpTxt+0x2484>
18134045f: 8b 42 10                    	movl	0x10(%rdx), %eax
181340462: a8 20                       	testb	$0x20, %al
181340464: 74 0d                       	je	0x181340473 <.helpTxt+0x2473>
181340466: f3 0f 58 5a 30              	addss	0x30(%rdx), %xmm3
18134046b: f3 0f 11 1d ed 2b 01 00     	movss	%xmm3, 0x12bed(%rip)    # 0x181353060
181340473: a8 40                       	testb	$0x40, %al
181340475: 74 0d                       	je	0x181340484 <.helpTxt+0x2484>
181340477: f3 0f 58 52 34              	addss	0x34(%rdx), %xmm2
18134047c: f3 0f 11 15 e0 2b 01 00     	movss	%xmm2, 0x12be0(%rip)    # 0x181353064
181340484: 83 c3 04                    	addl	$0x4, %ebx
181340487: 41 83 c0 04                 	addl	$0x4, %r8d
18134048b: 41 3b db                    	cmpl	%r11d, %ebx
18134048e: 0f 8c fd fe ff ff           	jl	0x181340391 <.helpTxt+0x2391>
181340494: 41 3b da                    	cmpl	%r10d, %ebx
181340497: 7d 6d                       	jge	0x181340506 <.helpTxt+0x2506>
181340499: 48 ba ff ff fe ff ff 7f 00 00       	movabsq	$0x7ffffffeffff, %rdx # imm = 0x7FFFFFFEFFFF
1813404a3: 8d 04 dd 08 00 00 00        	leal	0x8(,%rbx,8), %eax
1813404aa: 4a 8b 04 08                 	movq	(%rax,%r9), %rax
1813404ae: 48 3d 00 00 01 00           	cmpq	$0x10000, %rax          # imm = 0x10000
1813404b4: 72 2c                       	jb	0x1813404e2 <.helpTxt+0x24e2>
1813404b6: 48 3b c2                    	cmpq	%rdx, %rax
1813404b9: 77 27                       	ja	0x1813404e2 <.helpTxt+0x24e2>
1813404bb: 8b 48 10                    	movl	0x10(%rax), %ecx
1813404be: f6 c1 20                    	testb	$0x20, %cl
1813404c1: 74 0d                       	je	0x1813404d0 <.helpTxt+0x24d0>
1813404c3: f3 0f 58 58 30              	addss	0x30(%rax), %xmm3
1813404c8: f3 0f 11 1d 90 2b 01 00     	movss	%xmm3, 0x12b90(%rip)    # 0x181353060
1813404d0: f6 c1 40                    	testb	$0x40, %cl
1813404d3: 74 0d                       	je	0x1813404e2 <.helpTxt+0x24e2>
1813404d5: f3 0f 58 50 34              	addss	0x34(%rax), %xmm2
1813404da: f3 0f 11 15 82 2b 01 00     	movss	%xmm2, 0x12b82(%rip)    # 0x181353064
1813404e2: ff c3                       	incl	%ebx
1813404e4: 41 3b da                    	cmpl	%r10d, %ebx
1813404e7: 7c ba                       	jl	0x1813404a3 <.helpTxt+0x24a3>
1813404e9: eb 1b                       	jmp	0x181340506 <.helpTxt+0x2506>
1813404eb: 8b 0d 0f 2b 01 00           	movl	0x12b0f(%rip), %ecx     # 0x181353000
1813404f1: 48 8d 05 08 2b 01 00        	leaq	0x12b08(%rip), %rax     # 0x181353000
1813404f8: 48 2b c1                    	subq	%rcx, %rax
1813404fb: 48 8b ce                    	movq	%rsi, %rcx
1813404fe: 48 05 80 78 26 00           	addq	$0x267880, %rax         # imm = 0x267880
181340504: ff d0                       	callq	*%rax
181340506: 4c 8b 7c 24 40              	movq	0x40(%rsp), %r15
18134050b: 48 8b 7c 24 70              	movq	0x70(%rsp), %rdi
181340510: 48 83 c4 50                 	addq	$0x50, %rsp
181340514: 5e                          	popq	%rsi
181340515: 5d                          	popq	%rbp
181340516: 5b                          	popq	%rbx
181340517: c3                          	retq
181340518: cc                          	int3
181340519: cc                          	int3
18134051a: cc                          	int3
18134051b: cc                          	int3
18134051c: cc                          	int3
18134051d: cc                          	int3
18134051e: cc                          	int3
18134051f: cc                          	int3
181340520: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
181340525: 48 89 74 24 18              	movq	%rsi, 0x18(%rsp)
18134052a: 57                          	pushq	%rdi
18134052b: 48 83 ec 50                 	subq	$0x50, %rsp
18134052f: 0f 57 c0                    	xorps	%xmm0, %xmm0
181340532: 48 8d 54 24 20              	leaq	0x20(%rsp), %rdx
181340537: 0f 11 44 24 20              	movups	%xmm0, 0x20(%rsp)
18134053c: 48 8b f9                    	movq	%rcx, %rdi
18134053f: 0f 11 44 24 30              	movups	%xmm0, 0x30(%rsp)
181340544: 0f 11 44 24 40              	movups	%xmm0, 0x40(%rsp)
181340549: e8 82 db ff ff              	callq	0x18133e0d0 <.helpTxt+0xd0>
18134054e: 48 8d 1d ab 2a 01 00        	leaq	0x12aab(%rip), %rbx     # 0x181353000
181340555: 48 8b f0                    	movq	%rax, %rsi
181340558: 48 85 c0                    	testq	%rax, %rax
18134055b: 74 46                       	je	0x1813405a3 <.helpTxt+0x25a3>
18134055d: 44 8b 05 9c 2a 01 00        	movl	0x12a9c(%rip), %r8d     # 0x181353000
181340564: 48 8b d3                    	movq	%rbx, %rdx
181340567: 49 2b d0                    	subq	%r8, %rdx
18134056a: 48 8b cf                    	movq	%rdi, %rcx
18134056d: 48 81 c2 d0 f4 47 00        	addq	$0x47f4d0, %rdx         # imm = 0x47F4D0
181340574: ff d2                       	callq	*%rdx
181340576: 8b 0d 84 2a 01 00           	movl	0x12a84(%rip), %ecx     # 0x181353000
18134057c: 48 8b d6                    	movq	%rsi, %rdx
18134057f: 48 2b d9                    	subq	%rcx, %rbx
181340582: 48 8b cf                    	movq	%rdi, %rcx
181340585: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
18134058c: ff d0                       	callq	*%rax
18134058e: b8 02 00 00 00              	movl	$0x2, %eax
181340593: 48 8b 5c 24 60              	movq	0x60(%rsp), %rbx
181340598: 48 8b 74 24 70              	movq	0x70(%rsp), %rsi
18134059d: 48 83 c4 50                 	addq	$0x50, %rsp
1813405a1: 5f                          	popq	%rdi
1813405a2: c3                          	retq
1813405a3: 8b 0d 57 2a 01 00           	movl	0x12a57(%rip), %ecx     # 0x181353000
1813405a9: 48 8b c3                    	movq	%rbx, %rax
1813405ac: 48 2b c1                    	subq	%rcx, %rax
1813405af: 83 b8 1c fa cc 00 00        	cmpl	$0x0, 0xccfa1c(%rax)
1813405b6: 7f 48                       	jg	0x181340600 <.helpTxt+0x2600>
1813405b8: 8b 0d 42 2a 01 00           	movl	0x12a42(%rip), %ecx     # 0x181353000
1813405be: 48 8b c3                    	movq	%rbx, %rax
1813405c1: 48 2b c1                    	subq	%rcx, %rax
1813405c4: 48 8b cf                    	movq	%rdi, %rcx
1813405c7: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
1813405cd: ff d0                       	callq	*%rax
1813405cf: 8b 05 2b 2a 01 00           	movl	0x12a2b(%rip), %eax     # 0x181353000
1813405d5: 48 8d 15 24 0f 01 00        	leaq	0x10f24(%rip), %rdx     # 0x181351500
1813405dc: 48 2b d8                    	subq	%rax, %rbx
1813405df: 48 8b cf                    	movq	%rdi, %rcx
1813405e2: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
1813405e9: ff d0                       	callq	*%rax
1813405eb: b8 02 00 00 00              	movl	$0x2, %eax
1813405f0: 48 8b 5c 24 60              	movq	0x60(%rsp), %rbx
1813405f5: 48 8b 74 24 70              	movq	0x70(%rsp), %rsi
1813405fa: 48 83 c4 50                 	addq	$0x50, %rsp
1813405fe: 5f                          	popq	%rdi
1813405ff: c3                          	retq
181340600: 48 8d 4c 24 68              	leaq	0x68(%rsp), %rcx
181340605: c6 44 24 68 00              	movb	$0x0, 0x68(%rsp)
18134060a: e8 01 e8 ff ff              	callq	0x18133ee10 <.helpTxt+0xe10>
18134060f: 84 c0                       	testb	%al, %al
181340611: 75 48                       	jne	0x18134065b <.helpTxt+0x265b>
181340613: 8b 0d e7 29 01 00           	movl	0x129e7(%rip), %ecx     # 0x181353000
181340619: 48 8b c3                    	movq	%rbx, %rax
18134061c: 48 2b c1                    	subq	%rcx, %rax
18134061f: 48 8b cf                    	movq	%rdi, %rcx
181340622: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181340628: ff d0                       	callq	*%rax
18134062a: 8b 05 d0 29 01 00           	movl	0x129d0(%rip), %eax     # 0x181353000
181340630: 48 8d 15 f1 0f 01 00        	leaq	0x10ff1(%rip), %rdx     # 0x181351628
181340637: 48 2b d8                    	subq	%rax, %rbx
18134063a: 48 8b cf                    	movq	%rdi, %rcx
18134063d: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
181340644: ff d0                       	callq	*%rax
181340646: b8 02 00 00 00              	movl	$0x2, %eax
18134064b: 48 8b 5c 24 60              	movq	0x60(%rsp), %rbx
181340650: 48 8b 74 24 70              	movq	0x70(%rsp), %rsi
181340655: 48 83 c4 50                 	addq	$0x50, %rsp
181340659: 5f                          	popq	%rdi
18134065a: c3                          	retq
18134065b: 33 d2                       	xorl	%edx, %edx
18134065d: 48 8b cf                    	movq	%rdi, %rcx
181340660: 38 54 24 68                 	cmpb	%dl, 0x68(%rsp)
181340664: 0f 95 c2                    	setne	%dl
181340667: ff c2                       	incl	%edx
181340669: 48 8b 5c 24 60              	movq	0x60(%rsp), %rbx
18134066e: 48 8b 74 24 70              	movq	0x70(%rsp), %rsi
181340673: 48 83 c4 50                 	addq	$0x50, %rsp
181340677: 5f                          	popq	%rdi
181340678: e9 53 dc ff ff              	jmp	0x18133e2d0 <.helpTxt+0x2d0>
18134067d: cc                          	int3
18134067e: cc                          	int3
18134067f: cc                          	int3
181340680: 48 89 5c 24 10              	movq	%rbx, 0x10(%rsp)
181340685: 48 89 6c 24 18              	movq	%rbp, 0x18(%rsp)
18134068a: 57                          	pushq	%rdi
18134068b: 48 83 ec 60                 	subq	$0x60, %rsp
18134068f: 0f 57 c0                    	xorps	%xmm0, %xmm0
181340692: 48 8d 54 24 20              	leaq	0x20(%rsp), %rdx
181340697: 0f 11 44 24 20              	movups	%xmm0, 0x20(%rsp)
18134069c: 48 8b e9                    	movq	%rcx, %rbp
18134069f: 0f 11 44 24 30              	movups	%xmm0, 0x30(%rsp)
1813406a4: 0f 11 44 24 40              	movups	%xmm0, 0x40(%rsp)
1813406a9: e8 22 da ff ff              	callq	0x18133e0d0 <.helpTxt+0xd0>
1813406ae: 48 8b d8                    	movq	%rax, %rbx
1813406b1: 48 85 c0                    	testq	%rax, %rax
1813406b4: 74 50                       	je	0x181340706 <.helpTxt+0x2706>
1813406b6: 44 8b 05 43 29 01 00        	movl	0x12943(%rip), %r8d     # 0x181353000
1813406bd: 48 8d 3d 3c 29 01 00        	leaq	0x1293c(%rip), %rdi     # 0x181353000
1813406c4: 48 8b d7                    	movq	%rdi, %rdx
1813406c7: 48 8b cd                    	movq	%rbp, %rcx
1813406ca: 49 2b d0                    	subq	%r8, %rdx
1813406cd: 48 81 c2 d0 f4 47 00        	addq	$0x47f4d0, %rdx         # imm = 0x47F4D0
1813406d4: ff d2                       	callq	*%rdx
1813406d6: 8b 0d 24 29 01 00           	movl	0x12924(%rip), %ecx     # 0x181353000
1813406dc: 48 8b d3                    	movq	%rbx, %rdx
1813406df: 48 2b f9                    	subq	%rcx, %rdi
1813406e2: 48 8b cd                    	movq	%rbp, %rcx
1813406e5: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
1813406ec: ff d0                       	callq	*%rax
1813406ee: b8 02 00 00 00              	movl	$0x2, %eax
1813406f3: 48 8b 5c 24 78              	movq	0x78(%rsp), %rbx
1813406f8: 48 8b ac 24 80 00 00 00     	movq	0x80(%rsp), %rbp
181340700: 48 83 c4 60                 	addq	$0x60, %rsp
181340704: 5f                          	popq	%rdi
181340705: c3                          	retq
181340706: 48 8b 44 24 30              	movq	0x30(%rsp), %rax
18134070b: 33 d2                       	xorl	%edx, %edx
18134070d: 48 63 5c 24 48              	movslq	0x48(%rsp), %rbx
181340712: 48 89 74 24 70              	movq	%rsi, 0x70(%rsp)
181340717: 40 b6 01                    	movb	$0x1, %sil
18134071a: 0f 29 74 24 50              	movaps	%xmm6, 0x50(%rsp)
18134071f: f3 0f 10 48 18              	movss	0x18(%rax), %xmm1
181340724: f3 0f 10 70 1c              	movss	0x1c(%rax), %xmm6
181340729: 85 db                       	testl	%ebx, %ebx
18134072b: 7e 43                       	jle	0x181340770 <.helpTxt+0x2770>
18134072d: 4c 8b 44 24 38              	movq	0x38(%rsp), %r8
181340732: 0f 1f 40 00                 	nopl	(%rax)
181340736: 66 66 0f 1f 84 00 00 00 00 00       	nopw	(%rax,%rax)
181340740: 8d 04 d5 08 00 00 00        	leal	0x8(,%rdx,8), %eax
181340747: 4a 8b 04 00                 	movq	(%rax,%r8), %rax
18134074b: 48 8b 48 18                 	movq	0x18(%rax), %rcx
18134074f: f3 0f 10 41 18              	movss	0x18(%rcx), %xmm0
181340754: 0f 2e c1                    	ucomiss	%xmm1, %xmm0
181340757: 7a 0e                       	jp	0x181340767 <.helpTxt+0x2767>
181340759: 75 0c                       	jne	0x181340767 <.helpTxt+0x2767>
18134075b: f3 0f 10 41 1c              	movss	0x1c(%rcx), %xmm0
181340760: 0f 2e c6                    	ucomiss	%xmm6, %xmm0
181340763: 7a 02                       	jp	0x181340767 <.helpTxt+0x2767>
181340765: 74 03                       	je	0x18134076a <.helpTxt+0x276a>
181340767: 40 32 f6                    	xorb	%sil, %sil
18134076a: ff c2                       	incl	%edx
18134076c: 3b d3                       	cmpl	%ebx, %edx
18134076e: 7c d0                       	jl	0x181340740 <.helpTxt+0x2740>
181340770: 8b 0d 8a 28 01 00           	movl	0x1288a(%rip), %ecx     # 0x181353000
181340776: 48 8d 3d 83 28 01 00        	leaq	0x12883(%rip), %rdi     # 0x181353000
18134077d: f3 0f 5a c9                 	cvtss2sd	%xmm1, %xmm1
181340781: 48 8b c7                    	movq	%rdi, %rax
181340784: 48 2b c1                    	subq	%rcx, %rax
181340787: 48 8b cd                    	movq	%rbp, %rcx
18134078a: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
181340790: ff d0                       	callq	*%rax
181340792: 8b 0d 68 28 01 00           	movl	0x12868(%rip), %ecx     # 0x181353000
181340798: 0f 57 c9                    	xorps	%xmm1, %xmm1
18134079b: f3 0f 5a ce                 	cvtss2sd	%xmm6, %xmm1
18134079f: 48 8b c7                    	movq	%rdi, %rax
1813407a2: 48 2b c1                    	subq	%rcx, %rax
1813407a5: 48 8b cd                    	movq	%rbp, %rcx
1813407a8: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
1813407ae: ff d0                       	callq	*%rax
1813407b0: 8b 0d 4a 28 01 00           	movl	0x1284a(%rip), %ecx     # 0x181353000
1813407b6: 48 8b c7                    	movq	%rdi, %rax
1813407b9: 48 2b c1                    	subq	%rcx, %rax
1813407bc: 48 8b d3                    	movq	%rbx, %rdx
1813407bf: 48 05 d0 f3 47 00           	addq	$0x47f3d0, %rax         # imm = 0x47F3D0
1813407c5: 48 8b cd                    	movq	%rbp, %rcx
1813407c8: ff d0                       	callq	*%rax
1813407ca: 8b 05 30 28 01 00           	movl	0x12830(%rip), %eax     # 0x181353000
1813407d0: 48 8b cd                    	movq	%rbp, %rcx
1813407d3: 48 2b f8                    	subq	%rax, %rdi
1813407d6: 40 0f b6 d6                 	movzbl	%sil, %edx
1813407da: 48 8d 87 70 f2 47 00        	leaq	0x47f270(%rdi), %rax
1813407e1: ff d0                       	callq	*%rax
1813407e3: 0f 28 74 24 50              	movaps	0x50(%rsp), %xmm6
1813407e8: b8 04 00 00 00              	movl	$0x4, %eax
1813407ed: 48 8b 74 24 70              	movq	0x70(%rsp), %rsi
1813407f2: 48 8b 5c 24 78              	movq	0x78(%rsp), %rbx
1813407f7: 48 8b ac 24 80 00 00 00     	movq	0x80(%rsp), %rbp
1813407ff: 48 83 c4 60                 	addq	$0x60, %rsp
181340803: 5f                          	popq	%rdi
181340804: c3                          	retq
181340805: cc                          	int3
181340806: cc                          	int3
181340807: cc                          	int3
181340808: cc                          	int3
181340809: cc                          	int3
18134080a: cc                          	int3
18134080b: cc                          	int3
18134080c: cc                          	int3
18134080d: cc                          	int3
18134080e: cc                          	int3
18134080f: cc                          	int3
181340810: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
181340815: 57                          	pushq	%rdi
181340816: 48 83 ec 20                 	subq	$0x20, %rsp
18134081a: 80 3d ec 27 01 00 00        	cmpb	$0x0, 0x127ec(%rip)     # 0x18135300d
181340821: 48 8b f9                    	movq	%rcx, %rdi
181340824: 75 28                       	jne	0x18134084e <.helpTxt+0x284e>
181340826: 8b 15 d4 27 01 00           	movl	0x127d4(%rip), %edx     # 0x181353000
18134082c: 48 8d 05 cd 27 01 00        	leaq	0x127cd(%rip), %rax     # 0x181353000
181340833: 48 2b c2                    	subq	%rdx, %rax
181340836: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18134083c: ff d0                       	callq	*%rax
18134083e: b8 01 00 00 00              	movl	$0x1, %eax
181340843: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
181340848: 48 83 c4 20                 	addq	$0x20, %rsp
18134084c: 5f                          	popq	%rdi
18134084d: c3                          	retq
18134084e: 8b 0d ac 27 01 00           	movl	0x127ac(%rip), %ecx     # 0x181353000
181340854: 48 8d 1d a5 27 01 00        	leaq	0x127a5(%rip), %rbx     # 0x181353000
18134085b: 48 63 15 c6 27 01 00        	movslq	0x127c6(%rip), %rdx     # 0x181353028
181340862: 48 8b c3                    	movq	%rbx, %rax
181340865: 48 2b c1                    	subq	%rcx, %rax
181340868: 48 8b cf                    	movq	%rdi, %rcx
18134086b: 48 05 d0 f3 47 00           	addq	$0x47f3d0, %rax         # imm = 0x47F3D0
181340871: ff d0                       	callq	*%rax
181340873: 8b 0d 87 27 01 00           	movl	0x12787(%rip), %ecx     # 0x181353000
181340879: 48 8b c3                    	movq	%rbx, %rax
18134087c: f3 0f 10 0d ac 27 01 00     	movss	0x127ac(%rip), %xmm1    # 0x181353030
181340884: 48 2b c1                    	subq	%rcx, %rax
181340887: 0f 5a c9                    	cvtps2pd	%xmm1, %xmm1
18134088a: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
181340890: 48 8b cf                    	movq	%rdi, %rcx
181340893: ff d0                       	callq	*%rax
181340895: 8b 0d 65 27 01 00           	movl	0x12765(%rip), %ecx     # 0x181353000
18134089b: 48 8b c3                    	movq	%rbx, %rax
18134089e: f3 0f 10 0d 8e 27 01 00     	movss	0x1278e(%rip), %xmm1    # 0x181353034
1813408a6: 48 2b c1                    	subq	%rcx, %rax
1813408a9: 0f 5a c9                    	cvtps2pd	%xmm1, %xmm1
1813408ac: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
1813408b2: 48 8b cf                    	movq	%rdi, %rcx
1813408b5: ff d0                       	callq	*%rax
1813408b7: 8b 0d 43 27 01 00           	movl	0x12743(%rip), %ecx     # 0x181353000
1813408bd: 48 8b c3                    	movq	%rbx, %rax
1813408c0: f3 0f 10 0d 70 27 01 00     	movss	0x12770(%rip), %xmm1    # 0x181353038
1813408c8: 48 2b c1                    	subq	%rcx, %rax
1813408cb: 0f 5a c9                    	cvtps2pd	%xmm1, %xmm1
1813408ce: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
1813408d4: 48 8b cf                    	movq	%rdi, %rcx
1813408d7: ff d0                       	callq	*%rax
1813408d9: 8b 0d 21 27 01 00           	movl	0x12721(%rip), %ecx     # 0x181353000
1813408df: 48 8b c3                    	movq	%rbx, %rax
1813408e2: f3 0f 10 0d 52 27 01 00     	movss	0x12752(%rip), %xmm1    # 0x18135303c
1813408ea: 48 2b c1                    	subq	%rcx, %rax
1813408ed: 0f 5a c9                    	cvtps2pd	%xmm1, %xmm1
1813408f0: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
1813408f6: 48 8b cf                    	movq	%rdi, %rcx
1813408f9: ff d0                       	callq	*%rax
1813408fb: 8b 0d ff 26 01 00           	movl	0x126ff(%rip), %ecx     # 0x181353000
181340901: 48 8b c3                    	movq	%rbx, %rax
181340904: 48 63 15 35 27 01 00        	movslq	0x12735(%rip), %rdx     # 0x181353040
18134090b: 48 2b c1                    	subq	%rcx, %rax
18134090e: 48 05 d0 f3 47 00           	addq	$0x47f3d0, %rax         # imm = 0x47F3D0
181340914: 48 8b cf                    	movq	%rdi, %rcx
181340917: ff d0                       	callq	*%rax
181340919: 8b 0d e1 26 01 00           	movl	0x126e1(%rip), %ecx     # 0x181353000
18134091f: 48 8b c3                    	movq	%rbx, %rax
181340922: f3 0f 10 0d 36 27 01 00     	movss	0x12736(%rip), %xmm1    # 0x181353060
18134092a: 48 2b c1                    	subq	%rcx, %rax
18134092d: 0f 5a c9                    	cvtps2pd	%xmm1, %xmm1
181340930: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
181340936: 48 8b cf                    	movq	%rdi, %rcx
181340939: ff d0                       	callq	*%rax
18134093b: 8b 0d bf 26 01 00           	movl	0x126bf(%rip), %ecx     # 0x181353000
181340941: 48 8b c3                    	movq	%rbx, %rax
181340944: f3 0f 10 0d 18 27 01 00     	movss	0x12718(%rip), %xmm1    # 0x181353064
18134094c: 48 2b c1                    	subq	%rcx, %rax
18134094f: 0f 5a c9                    	cvtps2pd	%xmm1, %xmm1
181340952: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
181340958: 48 8b cf                    	movq	%rdi, %rcx
18134095b: ff d0                       	callq	*%rax
18134095d: 8b 0d 9d 26 01 00           	movl	0x1269d(%rip), %ecx     # 0x181353000
181340963: 48 8b c3                    	movq	%rbx, %rax
181340966: f3 0f 10 0d fa 26 01 00     	movss	0x126fa(%rip), %xmm1    # 0x181353068
18134096e: 48 2b c1                    	subq	%rcx, %rax
181340971: 0f 5a c9                    	cvtps2pd	%xmm1, %xmm1
181340974: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
18134097a: 48 8b cf                    	movq	%rdi, %rcx
18134097d: ff d0                       	callq	*%rax
18134097f: 8b 05 7b 26 01 00           	movl	0x1267b(%rip), %eax     # 0x181353000
181340985: 48 8b cf                    	movq	%rdi, %rcx
181340988: 0f b6 15 c6 26 01 00        	movzbl	0x126c6(%rip), %edx     # 0x181353055
18134098f: 48 2b d8                    	subq	%rax, %rbx
181340992: 48 8d 83 70 f2 47 00        	leaq	0x47f270(%rbx), %rax
181340999: ff d0                       	callq	*%rax
18134099b: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
1813409a0: b8 0a 00 00 00              	movl	$0xa, %eax
1813409a5: 48 83 c4 20                 	addq	$0x20, %rsp
1813409a9: 5f                          	popq	%rdi
1813409aa: c3                          	retq
1813409ab: cc                          	int3
1813409ac: cc                          	int3
1813409ad: cc                          	int3
1813409ae: cc                          	int3
1813409af: cc                          	int3
1813409b0: 40 53                       	pushq	%rbx
1813409b2: 56                          	pushq	%rsi
1813409b3: 57                          	pushq	%rdi
1813409b4: 48 81 ec 90 00 00 00        	subq	$0x90, %rsp
1813409bb: 0f 57 c0                    	xorps	%xmm0, %xmm0
1813409be: 48 8d 54 24 20              	leaq	0x20(%rsp), %rdx
1813409c3: 0f 11 44 24 20              	movups	%xmm0, 0x20(%rsp)
1813409c8: 48 8b f9                    	movq	%rcx, %rdi
1813409cb: 0f 11 44 24 30              	movups	%xmm0, 0x30(%rsp)
1813409d0: 0f 11 44 24 40              	movups	%xmm0, 0x40(%rsp)
1813409d5: e8 f6 d6 ff ff              	callq	0x18133e0d0 <.helpTxt+0xd0>
1813409da: 48 8d 1d 1f 26 01 00        	leaq	0x1261f(%rip), %rbx     # 0x181353000
1813409e1: 48 8b f0                    	movq	%rax, %rsi
1813409e4: 48 85 c0                    	testq	%rax, %rax
1813409e7: 74 41                       	je	0x181340a2a <.helpTxt+0x2a2a>
1813409e9: 44 8b 05 10 26 01 00        	movl	0x12610(%rip), %r8d     # 0x181353000
1813409f0: 48 8b d3                    	movq	%rbx, %rdx
1813409f3: 49 2b d0                    	subq	%r8, %rdx
1813409f6: 48 8b cf                    	movq	%rdi, %rcx
1813409f9: 48 81 c2 d0 f4 47 00        	addq	$0x47f4d0, %rdx         # imm = 0x47F4D0
181340a00: ff d2                       	callq	*%rdx
181340a02: 8b 0d f8 25 01 00           	movl	0x125f8(%rip), %ecx     # 0x181353000
181340a08: 48 8b d6                    	movq	%rsi, %rdx
181340a0b: 48 2b d9                    	subq	%rcx, %rbx
181340a0e: 48 8b cf                    	movq	%rdi, %rcx
181340a11: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
181340a18: ff d0                       	callq	*%rax
181340a1a: b8 02 00 00 00              	movl	$0x2, %eax
181340a1f: 48 81 c4 90 00 00 00        	addq	$0x90, %rsp
181340a26: 5f                          	popq	%rdi
181340a27: 5e                          	popq	%rsi
181340a28: 5b                          	popq	%rbx
181340a29: c3                          	retq
181340a2a: 8b 0d d0 25 01 00           	movl	0x125d0(%rip), %ecx     # 0x181353000
181340a30: 48 8b c3                    	movq	%rbx, %rax
181340a33: 48 2b c1                    	subq	%rcx, %rax
181340a36: 48 c7 84 24 b8 00 00 00 00 00 00 00 	movq	$0x0, 0xb8(%rsp)
181340a42: 48 05 60 0b 3a 00           	addq	$0x3a0b60, %rax         # imm = 0x3A0B60
181340a48: 48 8d 8c 24 b8 00 00 00     	leaq	0xb8(%rsp), %rcx
181340a50: ff d0                       	callq	*%rax
181340a52: 48 8b 84 24 b8 00 00 00     	movq	0xb8(%rsp), %rax
181340a5a: 48 be ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rsi # imm = 0x7FFFFFFDFFFF
181340a64: 8b 0d 96 25 01 00           	movl	0x12596(%rip), %ecx     # 0x181353000
181340a6a: 48 05 00 00 ff ff           	addq	$-0x10000, %rax         # imm = 0xFFFF0000
181340a70: 48 3b c6                    	cmpq	%rsi, %rax
181340a73: 48 8b c3                    	movq	%rbx, %rax
181340a76: 76 3a                       	jbe	0x181340ab2 <.helpTxt+0x2ab2>
181340a78: 48 2b c1                    	subq	%rcx, %rax
181340a7b: 48 8b cf                    	movq	%rdi, %rcx
181340a7e: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181340a84: ff d0                       	callq	*%rax
181340a86: 8b 05 74 25 01 00           	movl	0x12574(%rip), %eax     # 0x181353000
181340a8c: 48 8d 15 0d 09 01 00        	leaq	0x1090d(%rip), %rdx     # 0x1813513a0
181340a93: 48 2b d8                    	subq	%rax, %rbx
181340a96: 48 8b cf                    	movq	%rdi, %rcx
181340a99: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
181340aa0: ff d0                       	callq	*%rax
181340aa2: b8 02 00 00 00              	movl	$0x2, %eax
181340aa7: 48 81 c4 90 00 00 00        	addq	$0x90, %rsp
181340aae: 5f                          	popq	%rdi
181340aaf: 5e                          	popq	%rsi
181340ab0: 5b                          	popq	%rbx
181340ab1: c3                          	retq
181340ab2: 48 2b c1                    	subq	%rcx, %rax
181340ab5: 48 89 ac 24 b0 00 00 00     	movq	%rbp, 0xb0(%rsp)
181340abd: 48 05 50 0c 3a 00           	addq	$0x3a0c50, %rax         # imm = 0x3A0C50
181340ac3: 48 8d 8c 24 b8 00 00 00     	leaq	0xb8(%rsp), %rcx
181340acb: ff d0                       	callq	*%rax
181340acd: 48 8b e8                    	movq	%rax, %rbp
181340ad0: 48 8d 88 00 00 ff ff        	leaq	-0x10000(%rax), %rcx
181340ad7: 48 8b c3                    	movq	%rbx, %rax
181340ada: 48 3b ce                    	cmpq	%rsi, %rcx
181340add: 8b 0d 1d 25 01 00           	movl	0x1251d(%rip), %ecx     # 0x181353000
181340ae3: 76 34                       	jbe	0x181340b19 <.helpTxt+0x2b19>
181340ae5: 48 2b c1                    	subq	%rcx, %rax
181340ae8: 48 8b cf                    	movq	%rdi, %rcx
181340aeb: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181340af1: ff d0                       	callq	*%rax
181340af3: 8b 05 07 25 01 00           	movl	0x12507(%rip), %eax     # 0x181353000
181340af9: 48 8d 15 c0 08 01 00        	leaq	0x108c0(%rip), %rdx     # 0x1813513c0
181340b00: 48 2b d8                    	subq	%rax, %rbx
181340b03: 48 8b cf                    	movq	%rdi, %rcx
181340b06: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
181340b0d: ff d0                       	callq	*%rax
181340b0f: b8 02 00 00 00              	movl	$0x2, %eax
181340b14: e9 c2 02 00 00              	jmp	0x181340ddb <.helpTxt+0x2ddb>
181340b19: 48 2b c1                    	subq	%rcx, %rax
181340b1c: 4c 89 a4 24 c0 00 00 00     	movq	%r12, 0xc0(%rsp)
181340b24: 8b 0d d6 24 01 00           	movl	0x124d6(%rip), %ecx     # 0x181353000
181340b2a: 48 8b f3                    	movq	%rbx, %rsi
181340b2d: 4c 89 ac 24 c8 00 00 00     	movq	%r13, 0xc8(%rsp)
181340b35: 4c 89 b4 24 88 00 00 00     	movq	%r14, 0x88(%rsp)
181340b3d: 44 8b b0 70 09 ca 00        	movl	0xca0970(%rax), %r14d
181340b44: 48 8b c3                    	movq	%rbx, %rax
181340b47: 48 2b c1                    	subq	%rcx, %rax
181340b4a: 4c 89 bc 24 80 00 00 00     	movq	%r15, 0x80(%rsp)
181340b52: 8b 0d a8 24 01 00           	movl	0x124a8(%rip), %ecx     # 0x181353000
181340b58: 44 8b b8 a8 09 ca 00        	movl	0xca09a8(%rax), %r15d
181340b5f: 48 8b c3                    	movq	%rbx, %rax
181340b62: 48 2b c1                    	subq	%rcx, %rax
181340b65: 8b 0d 95 24 01 00           	movl	0x12495(%rip), %ecx     # 0x181353000
181340b6b: 44 8b a0 a0 09 ca 00        	movl	0xca09a0(%rax), %r12d
181340b72: 48 8b c3                    	movq	%rbx, %rax
181340b75: 48 2b c1                    	subq	%rcx, %rax
181340b78: 44 8b a8 9c 09 ca 00        	movl	0xca099c(%rax), %r13d
181340b7f: 8b 05 7b 24 01 00           	movl	0x1247b(%rip), %eax     # 0x181353000
181340b85: 48 2b f0                    	subq	%rax, %rsi
181340b88: 8b 05 de 24 01 00           	movl	0x124de(%rip), %eax     # 0x18135306c
181340b8e: 48 81 c6 f0 ea 38 00        	addq	$0x38eaf0, %rsi         # imm = 0x38EAF0
181340b95: 85 c0                       	testl	%eax, %eax
181340b97: 75 16                       	jne	0x181340baf <.helpTxt+0x2baf>
181340b99: 48 8d 15 38 08 01 00        	leaq	0x10838(%rip), %rdx     # 0x1813513d8
181340ba0: 48 8d 0d 41 08 01 00        	leaq	0x10841(%rip), %rcx     # 0x1813513e8
181340ba7: ff d6                       	callq	*%rsi
181340ba9: 89 05 bd 24 01 00           	movl	%eax, 0x124bd(%rip)     # 0x18135306c
181340baf: 8b 0d bb 24 01 00           	movl	0x124bb(%rip), %ecx     # 0x181353070
181340bb5: 85 c9                       	testl	%ecx, %ecx
181340bb7: 75 1e                       	jne	0x181340bd7 <.helpTxt+0x2bd7>
181340bb9: 48 8d 15 48 08 01 00        	leaq	0x10848(%rip), %rdx     # 0x181351408
181340bc0: 48 8d 0d 59 08 01 00        	leaq	0x10859(%rip), %rcx     # 0x181351420
181340bc7: ff d6                       	callq	*%rsi
181340bc9: 8b c8                       	movl	%eax, %ecx
181340bcb: 89 05 9f 24 01 00           	movl	%eax, 0x1249f(%rip)     # 0x181353070
181340bd1: 8b 05 95 24 01 00           	movl	0x12495(%rip), %eax     # 0x18135306c
181340bd7: 45 85 f6                    	testl	%r14d, %r14d
181340bda: 0f 84 1f 02 00 00           	je	0x181340dff <.helpTxt+0x2dff>
181340be0: 45 85 ff                    	testl	%r15d, %r15d
181340be3: 0f 84 16 02 00 00           	je	0x181340dff <.helpTxt+0x2dff>
181340be9: 45 85 e4                    	testl	%r12d, %r12d
181340bec: 0f 84 0d 02 00 00           	je	0x181340dff <.helpTxt+0x2dff>
181340bf2: 45 85 ed                    	testl	%r13d, %r13d
181340bf5: 0f 84 04 02 00 00           	je	0x181340dff <.helpTxt+0x2dff>
181340bfb: 85 c0                       	testl	%eax, %eax
181340bfd: 0f 84 fc 01 00 00           	je	0x181340dff <.helpTxt+0x2dff>
181340c03: 85 c9                       	testl	%ecx, %ecx
181340c05: 0f 84 f4 01 00 00           	je	0x181340dff <.helpTxt+0x2dff>
181340c0b: 49 8b 34 2e                 	movq	(%r14,%rbp), %rsi
181340c0f: 48 ba ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rdx # imm = 0x7FFFFFFDFFFF
181340c19: 48 8d 86 00 00 ff ff        	leaq	-0x10000(%rsi), %rax
181340c20: 48 3b c2                    	cmpq	%rdx, %rax
181340c23: 76 14                       	jbe	0x181340c39 <.helpTxt+0x2c39>
181340c25: 48 8d 15 24 08 01 00        	leaq	0x10824(%rip), %rdx     # 0x181351450
181340c2c: 48 8b cf                    	movq	%rdi, %rcx
181340c2f: e8 3c d6 ff ff              	callq	0x18133e270 <.helpTxt+0x270>
181340c34: e9 82 01 00 00              	jmp	0x181340dbb <.helpTxt+0x2dbb>
181340c39: f3 41 0f 10 0c 37           	movss	(%r15,%rsi), %xmm1
181340c3f: 0f 29 74 24 70              	movaps	%xmm6, 0x70(%rsp)
181340c44: f3 41 0f 10 74 35 00        	movss	(%r13,%rsi), %xmm6
181340c4b: 8b c1                       	movl	%ecx, %eax
181340c4d: 0f 29 7c 24 60              	movaps	%xmm7, 0x60(%rsp)
181340c52: f3 41 0f 10 3c 34           	movss	(%r12,%rsi), %xmm7
181340c58: 44 0f 29 44 24 50           	movaps	%xmm8, 0x50(%rsp)
181340c5e: f3 44 0f 10 04 28           	movss	(%rax,%rbp), %xmm8
181340c64: 66 0f 7e c8                 	movd	%xmm1, %eax
181340c68: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
181340c6d: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
181340c72: 0f 84 76 01 00 00           	je	0x181340dee <.helpTxt+0x2dee>
181340c78: 0f 57 c0                    	xorps	%xmm0, %xmm0
181340c7b: 0f 2f c1                    	comiss	%xmm1, %xmm0
181340c7e: 0f 87 6a 01 00 00           	ja	0x181340dee <.helpTxt+0x2dee>
181340c84: 0f 2f 0d 95 0b 01 00        	comiss	0x10b95(%rip), %xmm1    # 0x181351820
181340c8b: 0f 87 5d 01 00 00           	ja	0x181340dee <.helpTxt+0x2dee>
181340c91: 66 0f 7e f8                 	movd	%xmm7, %eax
181340c95: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
181340c9a: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
181340c9f: 0f 84 49 01 00 00           	je	0x181340dee <.helpTxt+0x2dee>
181340ca5: 0f 2f c7                    	comiss	%xmm7, %xmm0
181340ca8: 0f 87 40 01 00 00           	ja	0x181340dee <.helpTxt+0x2dee>
181340cae: 0f 2f 3d bb 0b 01 00        	comiss	0x10bbb(%rip), %xmm7    # 0x181351870
181340cb5: 0f 87 33 01 00 00           	ja	0x181340dee <.helpTxt+0x2dee>
181340cbb: 66 44 0f 7e c0              	movd	%xmm8, %eax
181340cc0: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
181340cc5: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
181340cca: 0f 84 1e 01 00 00           	je	0x181340dee <.helpTxt+0x2dee>
181340cd0: 41 0f 2f c0                 	comiss	%xmm8, %xmm0
181340cd4: 0f 87 14 01 00 00           	ja	0x181340dee <.helpTxt+0x2dee>
181340cda: 44 0f 2f 05 72 0b 01 00     	comiss	0x10b72(%rip), %xmm8    # 0x181351854
181340ce2: 0f 87 06 01 00 00           	ja	0x181340dee <.helpTxt+0x2dee>
181340ce8: 66 0f 7e f0                 	movd	%xmm6, %eax
181340cec: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
181340cf1: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
181340cf6: 0f 84 f2 00 00 00           	je	0x181340dee <.helpTxt+0x2dee>
181340cfc: 0f 2f c6                    	comiss	%xmm6, %xmm0
181340cff: 0f 83 e9 00 00 00           	jae	0x181340dee <.helpTxt+0x2dee>
181340d05: 0f 2f 35 70 0b 01 00        	comiss	0x10b70(%rip), %xmm6    # 0x18135187c
181340d0c: 0f 87 dc 00 00 00           	ja	0x181340dee <.helpTxt+0x2dee>
181340d12: 8b 0d e8 22 01 00           	movl	0x122e8(%rip), %ecx     # 0x181353000
181340d18: 48 8b c3                    	movq	%rbx, %rax
181340d1b: 48 2b c1                    	subq	%rcx, %rax
181340d1e: 48 8b cf                    	movq	%rdi, %rcx
181340d21: 0f 5a c9                    	cvtps2pd	%xmm1, %xmm1
181340d24: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
181340d2a: ff d0                       	callq	*%rax
181340d2c: 8b 05 3a 23 01 00           	movl	0x1233a(%rip), %eax     # 0x18135306c
181340d32: ba 00 00 00 00              	movl	$0x0, %edx
181340d37: 8b 0d c3 22 01 00           	movl	0x122c3(%rip), %ecx     # 0x181353000
181340d3d: 44 0f b6 04 30              	movzbl	(%rax,%rsi), %r8d
181340d42: 48 8b c3                    	movq	%rbx, %rax
181340d45: 48 2b c1                    	subq	%rcx, %rax
181340d48: 48 8b cf                    	movq	%rdi, %rcx
181340d4b: 45 84 c0                    	testb	%r8b, %r8b
181340d4e: 0f 95 c2                    	setne	%dl
181340d51: 48 05 70 f2 47 00           	addq	$0x47f270, %rax         # imm = 0x47F270
181340d57: ff d0                       	callq	*%rax
181340d59: 8b 0d a1 22 01 00           	movl	0x122a1(%rip), %ecx     # 0x181353000
181340d5f: 48 8b c3                    	movq	%rbx, %rax
181340d62: 48 2b c1                    	subq	%rcx, %rax
181340d65: 48 8b cf                    	movq	%rdi, %rcx
181340d68: 0f 5a cf                    	cvtps2pd	%xmm7, %xmm1
181340d6b: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
181340d71: ff d0                       	callq	*%rax
181340d73: 8b 0d 87 22 01 00           	movl	0x12287(%rip), %ecx     # 0x181353000
181340d79: 48 8b c3                    	movq	%rbx, %rax
181340d7c: 48 2b c1                    	subq	%rcx, %rax
181340d7f: 48 8b cf                    	movq	%rdi, %rcx
181340d82: 41 0f 5a c8                 	cvtps2pd	%xmm8, %xmm1
181340d86: 48 05 f0 f4 47 00           	addq	$0x47f4f0, %rax         # imm = 0x47F4F0
181340d8c: ff d0                       	callq	*%rax
181340d8e: 8b 05 6c 22 01 00           	movl	0x1226c(%rip), %eax     # 0x181353000
181340d94: 48 8b cf                    	movq	%rdi, %rcx
181340d97: 48 2b d8                    	subq	%rax, %rbx
181340d9a: 0f 5a ce                    	cvtps2pd	%xmm6, %xmm1
181340d9d: 48 8d 83 f0 f4 47 00        	leaq	0x47f4f0(%rbx), %rax
181340da4: ff d0                       	callq	*%rax
181340da6: b8 05 00 00 00              	movl	$0x5, %eax
181340dab: 0f 28 7c 24 60              	movaps	0x60(%rsp), %xmm7
181340db0: 0f 28 74 24 70              	movaps	0x70(%rsp), %xmm6
181340db5: 44 0f 28 44 24 50           	movaps	0x50(%rsp), %xmm8
181340dbb: 4c 8b b4 24 88 00 00 00     	movq	0x88(%rsp), %r14
181340dc3: 4c 8b ac 24 c8 00 00 00     	movq	0xc8(%rsp), %r13
181340dcb: 4c 8b a4 24 c0 00 00 00     	movq	0xc0(%rsp), %r12
181340dd3: 4c 8b bc 24 80 00 00 00     	movq	0x80(%rsp), %r15
181340ddb: 48 8b ac 24 b0 00 00 00     	movq	0xb0(%rsp), %rbp
181340de3: 48 81 c4 90 00 00 00        	addq	$0x90, %rsp
181340dea: 5f                          	popq	%rdi
181340deb: 5e                          	popq	%rsi
181340dec: 5b                          	popq	%rbx
181340ded: c3                          	retq
181340dee: 48 8d 15 7b 06 01 00        	leaq	0x1067b(%rip), %rdx     # 0x181351470
181340df5: 48 8b cf                    	movq	%rdi, %rcx
181340df8: e8 73 d4 ff ff              	callq	0x18133e270 <.helpTxt+0x270>
181340dfd: eb ac                       	jmp	0x181340dab <.helpTxt+0x2dab>
181340dff: 8b 0d fb 21 01 00           	movl	0x121fb(%rip), %ecx     # 0x181353000
181340e05: 48 8b c3                    	movq	%rbx, %rax
181340e08: 48 2b c1                    	subq	%rcx, %rax
181340e0b: 48 8b cf                    	movq	%rdi, %rcx
181340e0e: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181340e14: ff d0                       	callq	*%rax
181340e16: 8b 05 e4 21 01 00           	movl	0x121e4(%rip), %eax     # 0x181353000
181340e1c: 48 8d 15 0d 06 01 00        	leaq	0x1060d(%rip), %rdx     # 0x181351430
181340e23: 48 2b d8                    	subq	%rax, %rbx
181340e26: 48 8b cf                    	movq	%rdi, %rcx
181340e29: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
181340e30: ff d0                       	callq	*%rax
181340e32: b8 02 00 00 00              	movl	$0x2, %eax
181340e37: eb 82                       	jmp	0x181340dbb <.helpTxt+0x2dbb>
181340e39: cc                          	int3
181340e3a: cc                          	int3
181340e3b: cc                          	int3
181340e3c: cc                          	int3
181340e3d: cc                          	int3
181340e3e: cc                          	int3
181340e3f: cc                          	int3
181340e40: 48 89 5c 24 10              	movq	%rbx, 0x10(%rsp)
181340e45: 48 89 74 24 18              	movq	%rsi, 0x18(%rsp)
181340e4a: 57                          	pushq	%rdi
181340e4b: 48 81 ec c0 00 00 00        	subq	$0xc0, %rsp
181340e52: 0f 57 c0                    	xorps	%xmm0, %xmm0
181340e55: 48 8d 54 24 20              	leaq	0x20(%rsp), %rdx
181340e5a: 0f 11 44 24 20              	movups	%xmm0, 0x20(%rsp)
181340e5f: 48 8b d9                    	movq	%rcx, %rbx
181340e62: 0f 11 44 24 30              	movups	%xmm0, 0x30(%rsp)
181340e67: 0f 11 44 24 40              	movups	%xmm0, 0x40(%rsp)
181340e6c: e8 5f d2 ff ff              	callq	0x18133e0d0 <.helpTxt+0xd0>
181340e71: 48 8d 3d 88 21 01 00        	leaq	0x12188(%rip), %rdi     # 0x181353000
181340e78: 48 8b f0                    	movq	%rax, %rsi
181340e7b: 48 8b cb                    	movq	%rbx, %rcx
181340e7e: 48 85 c0                    	testq	%rax, %rax
181340e81: 74 38                       	je	0x181340ebb <.helpTxt+0x2ebb>
181340e83: 44 8b 05 76 21 01 00        	movl	0x12176(%rip), %r8d     # 0x181353000
181340e8a: 48 8b d7                    	movq	%rdi, %rdx
181340e8d: 49 2b d0                    	subq	%r8, %rdx
181340e90: 48 81 c2 d0 f4 47 00        	addq	$0x47f4d0, %rdx         # imm = 0x47F4D0
181340e97: ff d2                       	callq	*%rdx
181340e99: 8b 0d 61 21 01 00           	movl	0x12161(%rip), %ecx     # 0x181353000
181340e9f: 48 8b d6                    	movq	%rsi, %rdx
181340ea2: 48 2b f9                    	subq	%rcx, %rdi
181340ea5: 48 8b cb                    	movq	%rbx, %rcx
181340ea8: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
181340eaf: ff d0                       	callq	*%rax
181340eb1: b8 02 00 00 00              	movl	$0x2, %eax
181340eb6: e9 3f 02 00 00              	jmp	0x1813410fa <.helpTxt+0x30fa>
181340ebb: 8b 05 3f 21 01 00           	movl	0x1213f(%rip), %eax     # 0x181353000
181340ec1: 48 8b f7                    	movq	%rdi, %rsi
181340ec4: 48 2b f0                    	subq	%rax, %rsi
181340ec7: 0f 29 b4 24 b0 00 00 00     	movaps	%xmm6, 0xb0(%rsp)
181340ecf: 48 81 c6 40 e1 47 00        	addq	$0x47e140, %rsi         # imm = 0x47E140
181340ed6: 44 0f 29 84 24 90 00 00 00  	movaps	%xmm8, 0x90(%rsp)
181340edf: ba 02 00 00 00              	movl	$0x2, %edx
181340ee4: ff d6                       	callq	*%rsi
181340ee6: 45 0f 57 c0                 	xorps	%xmm8, %xmm8
181340eea: ba 03 00 00 00              	movl	$0x3, %edx
181340eef: 48 8b cb                    	movq	%rbx, %rcx
181340ef2: f2 44 0f 5a c0              	cvtsd2ss	%xmm0, %xmm8
181340ef7: ff d6                       	callq	*%rsi
181340ef9: 66 44 0f 7e c0              	movd	%xmm8, %eax
181340efe: 0f 57 f6                    	xorps	%xmm6, %xmm6
181340f01: f2 0f 5a f0                 	cvtsd2ss	%xmm0, %xmm6
181340f05: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
181340f0a: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
181340f0f: 0f 84 f3 02 00 00           	je	0x181341208 <.helpTxt+0x3208>
181340f15: 66 0f 7e f0                 	movd	%xmm6, %eax
181340f19: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
181340f1e: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
181340f23: 0f 84 df 02 00 00           	je	0x181341208 <.helpTxt+0x3208>
181340f29: f3 0f 10 05 57 09 01 00     	movss	0x10957(%rip), %xmm0    # 0x181351888
181340f31: 41 0f 2f c0                 	comiss	%xmm8, %xmm0
181340f35: 0f 87 cd 02 00 00           	ja	0x181341208 <.helpTxt+0x3208>
181340f3b: 44 0f 2f 05 d9 08 01 00     	comiss	0x108d9(%rip), %xmm8    # 0x18135181c
181340f43: 0f 87 bf 02 00 00           	ja	0x181341208 <.helpTxt+0x3208>
181340f49: 0f 2f c6                    	comiss	%xmm6, %xmm0
181340f4c: 0f 87 b6 02 00 00           	ja	0x181341208 <.helpTxt+0x3208>
181340f52: 0f 2f 35 c3 08 01 00        	comiss	0x108c3(%rip), %xmm6    # 0x18135181c
181340f59: 0f 87 a9 02 00 00           	ja	0x181341208 <.helpTxt+0x3208>
181340f5f: 44 0f 29 94 24 80 00 00 00  	movaps	%xmm10, 0x80(%rsp)
181340f68: ba 05 00 00 00              	movl	$0x5, %edx
181340f6d: 44 0f 29 64 24 60           	movaps	%xmm12, 0x60(%rsp)
181340f73: 48 8b cb                    	movq	%rbx, %rcx
181340f76: 44 0f 29 74 24 50           	movaps	%xmm14, 0x50(%rsp)
181340f7c: ff d6                       	callq	*%rsi
181340f7e: 45 0f 57 e4                 	xorps	%xmm12, %xmm12
181340f82: ba 06 00 00 00              	movl	$0x6, %edx
181340f87: 48 8b cb                    	movq	%rbx, %rcx
181340f8a: f2 44 0f 5a e0              	cvtsd2ss	%xmm0, %xmm12
181340f8f: ff d6                       	callq	*%rsi
181340f91: 66 44 0f 7e e0              	movd	%xmm12, %eax
181340f96: 45 0f 57 d2                 	xorps	%xmm10, %xmm10
181340f9a: f2 44 0f 5a d0              	cvtsd2ss	%xmm0, %xmm10
181340f9f: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
181340fa4: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
181340fa9: 0f 84 45 02 00 00           	je	0x1813411f4 <.helpTxt+0x31f4>
181340faf: f3 44 0f 10 35 dc 08 01 00  	movss	0x108dc(%rip), %xmm14   # 0x181351894
181340fb8: 45 0f 2f f4                 	comiss	%xmm12, %xmm14
181340fbc: 0f 87 32 02 00 00           	ja	0x1813411f4 <.helpTxt+0x31f4>
181340fc2: 44 0f 2f 25 a2 08 01 00     	comiss	0x108a2(%rip), %xmm12   # 0x18135186c
181340fca: 0f 87 24 02 00 00           	ja	0x1813411f4 <.helpTxt+0x31f4>
181340fd0: 66 44 0f 7e d0              	movd	%xmm10, %eax
181340fd5: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
181340fda: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
181340fdf: 0f 84 fb 01 00 00           	je	0x1813411e0 <.helpTxt+0x31e0>
181340fe5: f3 0f 10 05 a3 08 01 00     	movss	0x108a3(%rip), %xmm0    # 0x181351890
181340fed: 41 0f 2f c2                 	comiss	%xmm10, %xmm0
181340ff1: 0f 87 e9 01 00 00           	ja	0x1813411e0 <.helpTxt+0x31e0>
181340ff7: 44 0f 2f 15 69 08 01 00     	comiss	0x10869(%rip), %xmm10   # 0x181351868
181340fff: 0f 87 db 01 00 00           	ja	0x1813411e0 <.helpTxt+0x31e0>
181341005: 8b 0d f5 1f 01 00           	movl	0x11ff5(%rip), %ecx     # 0x181353000
18134100b: 48 8b c7                    	movq	%rdi, %rax
18134100e: 48 2b c1                    	subq	%rcx, %rax
181341011: 48 89 ac 24 d0 00 00 00     	movq	%rbp, 0xd0(%rsp)
181341019: 0f 29 bc 24 a0 00 00 00     	movaps	%xmm7, 0xa0(%rsp)
181341021: 48 05 f0 fb 47 00           	addq	$0x47fbf0, %rax         # imm = 0x47FBF0
181341027: ba 09 00 00 00              	movl	$0x9, %edx
18134102c: 44 0f 29 5c 24 70           	movaps	%xmm11, 0x70(%rsp)
181341032: 48 8b cb                    	movq	%rbx, %rcx
181341035: ff d0                       	callq	*%rax
181341037: 85 c0                       	testl	%eax, %eax
181341039: 0f 57 ff                    	xorps	%xmm7, %xmm7
18134103c: 45 0f 57 db                 	xorps	%xmm11, %xmm11
181341040: 0f 57 c0                    	xorps	%xmm0, %xmm0
181341043: 40 0f 95 c5                 	setne	%bpl
181341047: 85 c0                       	testl	%eax, %eax
181341049: 0f 84 c0 00 00 00           	je	0x18134110f <.helpTxt+0x310f>
18134104f: ba 07 00 00 00              	movl	$0x7, %edx
181341054: 48 8b cb                    	movq	%rbx, %rcx
181341057: ff d6                       	callq	*%rsi
181341059: 45 0f 57 db                 	xorps	%xmm11, %xmm11
18134105d: ba 08 00 00 00              	movl	$0x8, %edx
181341062: 48 8b cb                    	movq	%rbx, %rcx
181341065: f2 44 0f 5a d8              	cvtsd2ss	%xmm0, %xmm11
18134106a: ff d6                       	callq	*%rsi
18134106c: 66 44 0f 7e d8              	movd	%xmm11, %eax
181341071: f2 0f 5a c0                 	cvtsd2ss	%xmm0, %xmm0
181341075: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
18134107a: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
18134107f: 74 2e                       	je	0x1813410af <.helpTxt+0x30af>
181341081: 45 0f 2f f3                 	comiss	%xmm11, %xmm14
181341085: 77 28                       	ja	0x1813410af <.helpTxt+0x30af>
181341087: 44 0f 2f 1d dd 07 01 00     	comiss	0x107dd(%rip), %xmm11   # 0x18135186c
18134108f: 77 1e                       	ja	0x1813410af <.helpTxt+0x30af>
181341091: 66 0f 7e c0                 	movd	%xmm0, %eax
181341095: 25 00 00 80 7f              	andl	$0x7f800000, %eax       # imm = 0x7F800000
18134109a: 3d 00 00 80 7f              	cmpl	$0x7f800000, %eax       # imm = 0x7F800000
18134109f: 74 0e                       	je	0x1813410af <.helpTxt+0x30af>
1813410a1: 0f 2f f8                    	comiss	%xmm0, %xmm7
1813410a4: 77 09                       	ja	0x1813410af <.helpTxt+0x30af>
1813410a6: 0f 2f 05 6f 07 01 00        	comiss	0x1076f(%rip), %xmm0    # 0x18135181c
1813410ad: 76 60                       	jbe	0x18134110f <.helpTxt+0x310f>
1813410af: 48 8d 15 2a 04 01 00        	leaq	0x1042a(%rip), %rdx     # 0x1813514e0
1813410b6: 48 8b cb                    	movq	%rbx, %rcx
1813410b9: e8 b2 d1 ff ff              	callq	0x18133e270 <.helpTxt+0x270>
1813410be: 0f 28 bc 24 a0 00 00 00     	movaps	0xa0(%rsp), %xmm7
1813410c6: 44 0f 28 5c 24 70           	movaps	0x70(%rsp), %xmm11
1813410cc: 48 8b ac 24 d0 00 00 00     	movq	0xd0(%rsp), %rbp
1813410d4: 44 0f 28 74 24 50           	movaps	0x50(%rsp), %xmm14
1813410da: 44 0f 28 94 24 80 00 00 00  	movaps	0x80(%rsp), %xmm10
1813410e3: 44 0f 28 64 24 60           	movaps	0x60(%rsp), %xmm12
1813410e9: 0f 28 b4 24 b0 00 00 00     	movaps	0xb0(%rsp), %xmm6
1813410f1: 44 0f 28 84 24 90 00 00 00  	movaps	0x90(%rsp), %xmm8
1813410fa: 4c 8d 9c 24 c0 00 00 00     	leaq	0xc0(%rsp), %r11
181341102: 49 8b 5b 18                 	movq	0x18(%r11), %rbx
181341106: 49 8b 73 20                 	movq	0x20(%r11), %rsi
18134110a: 49 8b e3                    	movq	%r11, %rsp
18134110d: 5f                          	popq	%rdi
18134110e: c3                          	retq
18134110f: 4c 8b 44 24 40              	movq	0x40(%rsp), %r8
181341114: 48 8b cb                    	movq	%rbx, %rcx
181341117: 48 8b 54 24 20              	movq	0x20(%rsp), %rdx
18134111c: e8 4f cf ff ff              	callq	0x18133e070 <.helpTxt+0x70>
181341121: 48 85 c0                    	testq	%rax, %rax
181341124: 74 05                       	je	0x18134112b <.helpTxt+0x312b>
181341126: 48 8b d0                    	movq	%rax, %rdx
181341129: eb 8e                       	jmp	0x1813410b9 <.helpTxt+0x30b9>
18134112b: 48 8b 44 24 28              	movq	0x28(%rsp), %rax
181341130: f3 44 0f 11 05 0b 1f 01 00  	movss	%xmm8, 0x11f0b(%rip)    # 0x181353044
181341139: f3 0f 11 35 07 1f 01 00     	movss	%xmm6, 0x11f07(%rip)    # 0x181353048
181341141: f3 44 0f 11 25 02 1f 01 00  	movss	%xmm12, 0x11f02(%rip)   # 0x18135304c
18134114a: f3 44 0f 11 40 58           	movss	%xmm8, 0x58(%rax)
181341150: f3 0f 11 70 5c              	movss	%xmm6, 0x5c(%rax)
181341155: 81 48 10 c0 00 00 00        	orl	$0xc0, 0x10(%rax)
18134115c: 48 8b 42 60                 	movq	0x60(%rdx), %rax
181341160: 48 25 e7 f9 ff ff           	andq	$-0x619, %rax           # imm = 0xF9E7
181341166: f3 44 0f 11 15 e1 1e 01 00  	movss	%xmm10, 0x11ee1(%rip)   # 0x181353050
18134116f: 44 0f 2f c7                 	comiss	%xmm7, %xmm8
181341173: c6 05 94 1e 01 00 01        	movb	$0x1, 0x11e94(%rip)     # 0x18135300e
18134117a: 40 88 2d d3 1e 01 00        	movb	%bpl, 0x11ed3(%rip)     # 0x181353054
181341181: f3 44 0f 11 1d ce 1e 01 00  	movss	%xmm11, 0x11ece(%rip)   # 0x181353058
18134118a: f3 0f 11 05 ca 1e 01 00     	movss	%xmm0, 0x11eca(%rip)    # 0x18135305c
181341192: 76 06                       	jbe	0x18134119a <.helpTxt+0x319a>
181341194: 48 83 c8 08                 	orq	$0x8, %rax
181341198: eb 0a                       	jmp	0x1813411a4 <.helpTxt+0x31a4>
18134119a: 41 0f 2f f8                 	comiss	%xmm8, %xmm7
18134119e: 76 04                       	jbe	0x1813411a4 <.helpTxt+0x31a4>
1813411a0: 48 83 c8 10                 	orq	$0x10, %rax
1813411a4: 0f 2f f7                    	comiss	%xmm7, %xmm6
1813411a7: 76 07                       	jbe	0x1813411b0 <.helpTxt+0x31b0>
1813411a9: 48 0f ba e8 09              	btsq	$0x9, %rax
1813411ae: eb 0a                       	jmp	0x1813411ba <.helpTxt+0x31ba>
1813411b0: 0f 2f fe                    	comiss	%xmm6, %xmm7
1813411b3: 76 05                       	jbe	0x1813411ba <.helpTxt+0x31ba>
1813411b5: 48 0f ba e8 0a              	btsq	$0xa, %rax
1813411ba: 48 89 42 60                 	movq	%rax, 0x60(%rdx)
1813411be: ba 01 00 00 00              	movl	$0x1, %edx
1813411c3: 8b 05 37 1e 01 00           	movl	0x11e37(%rip), %eax     # 0x181353000
1813411c9: 48 2b f8                    	subq	%rax, %rdi
1813411cc: 4c 8d 87 70 f2 47 00        	leaq	0x47f270(%rdi), %r8
1813411d3: 41 ff d0                    	callq	*%r8
1813411d6: b8 01 00 00 00              	movl	$0x1, %eax
1813411db: e9 de fe ff ff              	jmp	0x1813410be <.helpTxt+0x30be>
1813411e0: 48 8d 15 d9 02 01 00        	leaq	0x102d9(%rip), %rdx     # 0x1813514c0
1813411e7: 48 8b cb                    	movq	%rbx, %rcx
1813411ea: e8 81 d0 ff ff              	callq	0x18133e270 <.helpTxt+0x270>
1813411ef: e9 e0 fe ff ff              	jmp	0x1813410d4 <.helpTxt+0x30d4>
1813411f4: 48 8d 15 ad 02 01 00        	leaq	0x102ad(%rip), %rdx     # 0x1813514a8
1813411fb: 48 8b cb                    	movq	%rbx, %rcx
1813411fe: e8 6d d0 ff ff              	callq	0x18133e270 <.helpTxt+0x270>
181341203: e9 cc fe ff ff              	jmp	0x1813410d4 <.helpTxt+0x30d4>
181341208: 8b 0d f2 1d 01 00           	movl	0x11df2(%rip), %ecx     # 0x181353000
18134120e: 48 8b c7                    	movq	%rdi, %rax
181341211: 48 2b c1                    	subq	%rcx, %rax
181341214: 48 8b cb                    	movq	%rbx, %rcx
181341217: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18134121d: ff d0                       	callq	*%rax
18134121f: 8b 05 db 1d 01 00           	movl	0x11ddb(%rip), %eax     # 0x181353000
181341225: 48 8d 15 5c 02 01 00        	leaq	0x1025c(%rip), %rdx     # 0x181351488
18134122c: 48 2b f8                    	subq	%rax, %rdi
18134122f: 48 8b cb                    	movq	%rbx, %rcx
181341232: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
181341239: ff d0                       	callq	*%rax
18134123b: b8 02 00 00 00              	movl	$0x2, %eax
181341240: e9 a4 fe ff ff              	jmp	0x1813410e9 <.helpTxt+0x30e9>
181341245: cc                          	int3
181341246: cc                          	int3
181341247: cc                          	int3
181341248: cc                          	int3
181341249: cc                          	int3
18134124a: cc                          	int3
18134124b: cc                          	int3
18134124c: cc                          	int3
18134124d: cc                          	int3
18134124e: cc                          	int3
18134124f: cc                          	int3
181341250: 48 89 5c 24 18              	movq	%rbx, 0x18(%rsp)
181341255: 48 89 6c 24 20              	movq	%rbp, 0x20(%rsp)
18134125a: 56                          	pushq	%rsi
18134125b: 48 83 ec 20                 	subq	$0x20, %rsp
18134125f: 8b 15 9b 1d 01 00           	movl	0x11d9b(%rip), %edx     # 0x181353000
181341265: 48 8d 2d 94 1d 01 00        	leaq	0x11d94(%rip), %rbp     # 0x181353000
18134126c: 48 8b c5                    	movq	%rbp, %rax
18134126f: 48 8b d9                    	movq	%rcx, %rbx
181341272: 48 2b c2                    	subq	%rdx, %rax
181341275: 48 05 b0 41 06 00           	addq	$0x641b0, %rax          # imm = 0x641B0
18134127b: ff d0                       	callq	*%rax
18134127d: 48 8b 73 40                 	movq	0x40(%rbx), %rsi
181341281: 48 b9 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rcx # imm = 0x7FFFFFFDFFFF
18134128b: 48 8d 86 00 00 ff ff        	leaq	-0x10000(%rsi), %rax
181341292: 48 3b c1                    	cmpq	%rcx, %rax
181341295: 0f 87 a4 02 00 00           	ja	0x18134153f <.helpTxt+0x353f>
18134129b: 8b 05 5f 1d 01 00           	movl	0x11d5f(%rip), %eax     # 0x181353000
1813412a1: 48 8b dd                    	movq	%rbp, %rbx
1813412a4: 48 2b d8                    	subq	%rax, %rbx
1813412a7: 48 89 7c 24 30              	movq	%rdi, 0x30(%rsp)
1813412ac: 8b 05 4e 1d 01 00           	movl	0x11d4e(%rip), %eax     # 0x181353000
1813412b2: 48 8b fd                    	movq	%rbp, %rdi
1813412b5: 48 2b f8                    	subq	%rax, %rdi
1813412b8: 4c 89 74 24 38              	movq	%r14, 0x38(%rsp)
1813412bd: 8b 05 3d 1d 01 00           	movl	0x11d3d(%rip), %eax     # 0x181353000
1813412c3: 4c 8b f5                    	movq	%rbp, %r14
1813412c6: 4c 2b f0                    	subq	%rax, %r14
1813412c9: 48 81 c3 f0 e8 47 00        	addq	$0x47e8f0, %rbx         # imm = 0x47E8F0
1813412d0: 33 d2                       	xorl	%edx, %edx
1813412d2: 41 b8 08 00 00 00           	movl	$0x8, %r8d
1813412d8: 48 8b ce                    	movq	%rsi, %rcx
1813412db: 49 81 c6 e0 f8 47 00        	addq	$0x47f8e0, %r14         # imm = 0x47F8E0
1813412e2: 48 81 c7 b0 f2 47 00        	addq	$0x47f2b0, %rdi         # imm = 0x47F2B0
1813412e9: ff d3                       	callq	*%rbx
1813412eb: 45 33 c0                    	xorl	%r8d, %r8d
1813412ee: 48 8d 15 6b ea ff ff        	leaq	-0x1595(%rip), %rdx     # 0x18133fd60 <.helpTxt+0x1d60>
1813412f5: 48 8b ce                    	movq	%rsi, %rcx
1813412f8: ff d7                       	callq	*%rdi
1813412fa: 4c 8d 05 7f 04 01 00        	leaq	0x1047f(%rip), %r8      # 0x181351780
181341301: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181341306: 48 8b ce                    	movq	%rsi, %rcx
181341309: 41 ff d6                    	callq	*%r14
18134130c: 45 33 c0                    	xorl	%r8d, %r8d
18134130f: 48 8d 15 6a f3 ff ff        	leaq	-0xc96(%rip), %rdx      # 0x181340680 <.helpTxt+0x2680>
181341316: 48 8b ce                    	movq	%rsi, %rcx
181341319: ff d7                       	callq	*%rdi
18134131b: 4c 8d 05 66 04 01 00        	leaq	0x10466(%rip), %r8      # 0x181351788
181341322: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181341327: 48 8b ce                    	movq	%rsi, %rcx
18134132a: 41 ff d6                    	callq	*%r14
18134132d: 45 33 c0                    	xorl	%r8d, %r8d
181341330: 48 8d 15 79 f6 ff ff        	leaq	-0x987(%rip), %rdx      # 0x1813409b0 <.helpTxt+0x29b0>
181341337: 48 8b ce                    	movq	%rsi, %rcx
18134133a: ff d7                       	callq	*%rdi
18134133c: 4c 8d 05 55 04 01 00        	leaq	0x10455(%rip), %r8      # 0x181351798
181341343: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181341348: 48 8b ce                    	movq	%rsi, %rcx
18134134b: 41 ff d6                    	callq	*%r14
18134134e: 45 33 c0                    	xorl	%r8d, %r8d
181341351: 48 8d 15 e8 fa ff ff        	leaq	-0x518(%rip), %rdx      # 0x181340e40 <.helpTxt+0x2e40>
181341358: 48 8b ce                    	movq	%rsi, %rcx
18134135b: ff d7                       	callq	*%rdi
18134135d: 4c 8d 05 3c 04 01 00        	leaq	0x1043c(%rip), %r8      # 0x1813517a0
181341364: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181341369: 48 8b ce                    	movq	%rsi, %rcx
18134136c: 41 ff d6                    	callq	*%r14
18134136f: 45 33 c0                    	xorl	%r8d, %r8d
181341372: 48 8d 15 97 f4 ff ff        	leaq	-0xb69(%rip), %rdx      # 0x181340810 <.helpTxt+0x2810>
181341379: 48 8b ce                    	movq	%rsi, %rcx
18134137c: ff d7                       	callq	*%rdi
18134137e: 4c 8d 05 23 04 01 00        	leaq	0x10423(%rip), %r8      # 0x1813517a8
181341385: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
18134138a: 48 8b ce                    	movq	%rsi, %rcx
18134138d: 41 ff d6                    	callq	*%r14
181341390: 45 33 c0                    	xorl	%r8d, %r8d
181341393: 48 8d 15 86 f1 ff ff        	leaq	-0xe7a(%rip), %rdx      # 0x181340520 <.helpTxt+0x2520>
18134139a: 48 8b ce                    	movq	%rsi, %rcx
18134139d: ff d7                       	callq	*%rdi
18134139f: 4c 8d 05 12 04 01 00        	leaq	0x10412(%rip), %r8      # 0x1813517b8
1813413a6: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813413ab: 48 8b ce                    	movq	%rsi, %rcx
1813413ae: 41 ff d6                    	callq	*%r14
1813413b1: 4c 8d 05 08 04 01 00        	leaq	0x10408(%rip), %r8      # 0x1813517c0
1813413b8: ba ee d8 ff ff              	movl	$0xffffd8ee, %edx       # imm = 0xFFFFD8EE
1813413bd: 48 8b ce                    	movq	%rsi, %rcx
1813413c0: 41 ff d6                    	callq	*%r14
1813413c3: 33 d2                       	xorl	%edx, %edx
1813413c5: 41 b8 01 00 00 00           	movl	$0x1, %r8d
1813413cb: 48 8b ce                    	movq	%rsi, %rcx
1813413ce: ff d3                       	callq	*%rbx
1813413d0: 45 33 c0                    	xorl	%r8d, %r8d
1813413d3: 48 8d 15 76 df ff ff        	leaq	-0x208a(%rip), %rdx     # 0x18133f350 <.helpTxt+0x1350>
1813413da: 48 8b ce                    	movq	%rsi, %rcx
1813413dd: ff d7                       	callq	*%rdi
1813413df: 4c 8d 05 e2 03 01 00        	leaq	0x103e2(%rip), %r8      # 0x1813517c8
1813413e6: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813413eb: 48 8b ce                    	movq	%rsi, %rcx
1813413ee: 41 ff d6                    	callq	*%r14
1813413f1: 4c 8d 05 d8 03 01 00        	leaq	0x103d8(%rip), %r8      # 0x1813517d0
1813413f8: ba ee d8 ff ff              	movl	$0xffffd8ee, %edx       # imm = 0xFFFFD8EE
1813413fd: 48 8b ce                    	movq	%rsi, %rcx
181341400: 41 ff d6                    	callq	*%r14
181341403: 33 d2                       	xorl	%edx, %edx
181341405: 41 b8 03 00 00 00           	movl	$0x3, %r8d
18134140b: 48 8b ce                    	movq	%rsi, %rcx
18134140e: ff d3                       	callq	*%rbx
181341410: 45 33 c0                    	xorl	%r8d, %r8d
181341413: 48 8d 15 26 e2 ff ff        	leaq	-0x1dda(%rip), %rdx     # 0x18133f640 <.helpTxt+0x1640>
18134141a: 48 8b ce                    	movq	%rsi, %rcx
18134141d: ff d7                       	callq	*%rdi
18134141f: 4c 8d 05 92 03 01 00        	leaq	0x10392(%rip), %r8      # 0x1813517b8
181341426: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
18134142b: 48 8b ce                    	movq	%rsi, %rcx
18134142e: 41 ff d6                    	callq	*%r14
181341431: 45 33 c0                    	xorl	%r8d, %r8d
181341434: 48 8d 15 b5 e3 ff ff        	leaq	-0x1c4b(%rip), %rdx     # 0x18133f7f0 <.helpTxt+0x17f0>
18134143b: 48 8b ce                    	movq	%rsi, %rcx
18134143e: ff d7                       	callq	*%rdi
181341440: 4c 8d 05 99 03 01 00        	leaq	0x10399(%rip), %r8      # 0x1813517e0
181341447: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
18134144c: 48 8b ce                    	movq	%rsi, %rcx
18134144f: 41 ff d6                    	callq	*%r14
181341452: 45 33 c0                    	xorl	%r8d, %r8d
181341455: 48 8d 15 a4 e2 ff ff        	leaq	-0x1d5c(%rip), %rdx     # 0x18133f700 <.helpTxt+0x1700>
18134145c: 48 8b ce                    	movq	%rsi, %rcx
18134145f: ff d7                       	callq	*%rdi
181341461: 4c 8d 05 80 03 01 00        	leaq	0x10380(%rip), %r8      # 0x1813517e8
181341468: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
18134146d: 48 8b ce                    	movq	%rsi, %rcx
181341470: 41 ff d6                    	callq	*%r14
181341473: 4c 8d 05 76 03 01 00        	leaq	0x10376(%rip), %r8      # 0x1813517f0
18134147a: ba ee d8 ff ff              	movl	$0xffffd8ee, %edx       # imm = 0xFFFFD8EE
18134147f: 48 8b ce                    	movq	%rsi, %rcx
181341482: 41 ff d6                    	callq	*%r14
181341485: 8b 0d 75 1b 01 00           	movl	0x11b75(%rip), %ecx     # 0x181353000
18134148b: 48 8d 15 6e 5b 00 00        	leaq	0x5b6e(%rip), %rdx      # 0x181347000
181341492: 48 8b c5                    	movq	%rbp, %rax
181341495: 48 2b c1                    	subq	%rcx, %rax
181341498: 48 8b ce                    	movq	%rsi, %rcx
18134149b: 48 05 70 2e 48 00           	addq	$0x482e70, %rax         # imm = 0x482E70
1813414a1: ff d0                       	callq	*%rax
1813414a3: 48 8b 7c 24 30              	movq	0x30(%rsp), %rdi
1813414a8: 85 c0                       	testl	%eax, %eax
1813414aa: 75 23                       	jne	0x1813414cf <.helpTxt+0x34cf>
1813414ac: 8b 0d 4e 1b 01 00           	movl	0x11b4e(%rip), %ecx     # 0x181353000
1813414b2: 48 8b c5                    	movq	%rbp, %rax
1813414b5: 48 2b c1                    	subq	%rcx, %rax
1813414b8: 45 33 c9                    	xorl	%r9d, %r9d
1813414bb: 48 05 90 f1 47 00           	addq	$0x47f190, %rax         # imm = 0x47F190
1813414c1: 45 33 c0                    	xorl	%r8d, %r8d
1813414c4: 33 d2                       	xorl	%edx, %edx
1813414c6: 48 8b ce                    	movq	%rsi, %rcx
1813414c9: ff d0                       	callq	*%rax
1813414cb: 85 c0                       	testl	%eax, %eax
1813414cd: 74 6b                       	je	0x18134153a <.helpTxt+0x353a>
1813414cf: 8b 0d 2b 1b 01 00           	movl	0x11b2b(%rip), %ecx     # 0x181353000
1813414d5: 4c 8d 05 e4 02 01 00        	leaq	0x102e4(%rip), %r8      # 0x1813517c0
1813414dc: 48 8b c5                    	movq	%rbp, %rax
1813414df: ba ee d8 ff ff              	movl	$0xffffd8ee, %edx       # imm = 0xFFFFD8EE
1813414e4: 48 2b c1                    	subq	%rcx, %rax
1813414e7: 48 8b ce                    	movq	%rsi, %rcx
1813414ea: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
1813414f0: ff d0                       	callq	*%rax
1813414f2: 8b 0d 08 1b 01 00           	movl	0x11b08(%rip), %ecx     # 0x181353000
1813414f8: 48 8b c5                    	movq	%rbp, %rax
1813414fb: 48 2b c1                    	subq	%rcx, %rax
1813414fe: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181341503: 48 05 10 f6 47 00           	addq	$0x47f610, %rax         # imm = 0x47F610
181341509: 48 8b ce                    	movq	%rsi, %rcx
18134150c: ff d0                       	callq	*%rax
18134150e: 4c 8d 05 e3 02 01 00        	leaq	0x102e3(%rip), %r8      # 0x1813517f8
181341515: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
18134151a: 48 8b ce                    	movq	%rsi, %rcx
18134151d: 41 ff d6                    	callq	*%r14
181341520: 8b 05 da 1a 01 00           	movl	0x11ada(%rip), %eax     # 0x181353000
181341526: ba fd ff ff ff              	movl	$0xfffffffd, %edx       # imm = 0xFFFFFFFD
18134152b: 48 2b e8                    	subq	%rax, %rbp
18134152e: 48 8b ce                    	movq	%rsi, %rcx
181341531: 48 8d 85 50 fb 47 00        	leaq	0x47fb50(%rbp), %rax
181341538: ff d0                       	callq	*%rax
18134153a: 4c 8b 74 24 38              	movq	0x38(%rsp), %r14
18134153f: 48 8b 5c 24 40              	movq	0x40(%rsp), %rbx
181341544: 48 8b 6c 24 48              	movq	0x48(%rsp), %rbp
181341549: 48 83 c4 20                 	addq	$0x20, %rsp
18134154d: 5e                          	popq	%rsi
18134154e: c3                          	retq
18134154f: cc                          	int3
181341550: 33 c0                       	xorl	%eax, %eax
181341552: 4d 85 c0                    	testq	%r8, %r8
181341555: 74 14                       	je	0x18134156b <.helpTxt+0x356b>
181341557: 66 0f 1f 84 00 00 00 00 00  	nopw	(%rax,%rax)
181341560: 88 14 08                    	movb	%dl, (%rax,%rcx)
181341563: 48 ff c0                    	incq	%rax
181341566: 49 3b c0                    	cmpq	%r8, %rax
181341569: 72 f5                       	jb	0x181341560 <.helpTxt+0x3560>
18134156b: 48 8b c1                    	movq	%rcx, %rax
18134156e: c3                          	retq
		...
18134157f: 00 48 83                    	addb	%cl, -0x7d(%rax)
181341582: ec                          	inb	%dx, %al
181341583: 28 e8                       	subb	%ch, %al
181341585: 77 9e                       	ja	0x181341525 <.helpTxt+0x3525>
181341587: e8 ff 48 83 78              	callq	0x1f9b75e8b <NLUpdateProfile+0x77f0cd5b>
18134158c: 10 08                       	adcb	%cl, (%rax)
18134158e: 75 13                       	jne	0x1813415a3 <.helpTxt+0x35a3>
181341590: 48 b9 41 4e 54 49 20 41 49 4d       	movabsq	$0x4d49412049544e41, %rcx # imm = 0x4D49412049544E41
18134159a: 48 39 08                    	cmpq	%rcx, (%rax)
18134159d: 75 04                       	jne	0x1813415a3 <.helpTxt+0x35a3>
18134159f: c6 40 04 2d                 	movb	$0x2d, 0x4(%rax)
1813415a3: 48 83 c4 28                 	addq	$0x28, %rsp
1813415a7: c3                          	retq
		...
1813415e0: 48 8d 0d 31 05 99 ff        	leaq	-0x66facf(%rip), %rcx   # 0x180cd1b18
1813415e7: 8b 41 08                    	movl	0x8(%rcx), %eax
1813415ea: 2b 01                       	subl	(%rcx), %eax
1813415ec: 83 f8 01                    	cmpl	$0x1, %eax
1813415ef: 7e 0b                       	jle	0x1813415fc <.helpTxt+0x35fc>
1813415f1: 8b 41 0c                    	movl	0xc(%rcx), %eax
1813415f4: 2b 41 04                    	subl	0x4(%rcx), %eax
1813415f7: 83 f8 01                    	cmpl	$0x1, %eax
1813415fa: 7f 02                       	jg	0x1813415fe <.helpTxt+0x35fe>
1813415fc: 31 c9                       	xorl	%ecx, %ecx
1813415fe: c3                          	retq
		...
18134163f: 00 48 83                    	addb	%cl, -0x7d(%rax)
181341642: ec                          	inb	%dx, %al
181341643: 28 c6                       	subb	%al, %dh
181341645: 05 b5 4e dd ff              	addl	$0xffdd4eb5, %eax       # imm = 0xFFDD4EB5
18134164a: 00 c7                       	addb	%al, %bh
18134164c: 05 b3 e9 e9 ff              	addl	$0xffe9e9b3, %eax       # imm = 0xFFE9E9B3
181341651: ff ff                       	<unknown>
181341653: ff ff                       	<unknown>
181341655: ff 15 cd a0 22 ff           	callq	*-0xdd5f33(%rip)        # 0x18056b728
18134165b: 48 85 c0                    	testq	%rax, %rax
18134165e: 74 0f                       	je	0x18134166f <.helpTxt+0x366f>
181341660: 48 3b 05 71 63 dc ff        	cmpq	-0x239c8f(%rip), %rax   # 0x1811079d8
181341667: 75 06                       	jne	0x18134166f <.helpTxt+0x366f>
181341669: ff 15 01 a1 22 ff           	callq	*-0xdd5eff(%rip)        # 0x18056b770
18134166f: c6 05 a9 27 98 ff 00        	movb	$0x0, -0x67d857(%rip)   # 0x180cc3e1f
181341676: 48 83 c4 28                 	addq	$0x28, %rsp
18134167a: c3                          	retq
		...
1813416bf: 00 41 bb                    	addb	%al, -0x45(%rcx)
1813416c2: 01 00                       	addl	%eax, (%rax)
1813416c4: 00 00                       	addb	%al, (%rax)
1813416c6: eb 38                       	jmp	0x181341700 <.helpTxt+0x3700>
		...
1813416d0: 41 bb 02 00 00 00           	movl	$0x2, %r11d
1813416d6: eb 28                       	jmp	0x181341700 <.helpTxt+0x3700>
		...
181341700: 66 0f 7e c2                 	movd	%xmm0, %edx
181341704: 89 d0                       	movl	%edx, %eax
181341706: 25 ff ff ff 7f              	andl	$0x7fffffff, %eax       # imm = 0x7FFFFFFF
18134170b: 3d 00 00 80 47              	cmpl	$0x47800000, %eax       # imm = 0x47800000
181341710: 0f 83 99 00 00 00           	jae	0x1813417af <.helpTxt+0x37af>
181341716: 45 31 d2                    	xorl	%r10d, %r10d
181341719: 65 45 8b 52 48              	movl	%gs:0x48(%r10), %r10d
18134171e: 44 89 d1                    	movl	%r10d, %ecx
181341721: c1 e9 02                    	shrl	$0x2, %ecx
181341724: 83 e1 3f                    	andl	$0x3f, %ecx
181341727: c1 e1 05                    	shll	$0x5, %ecx
18134172a: 4c 8d 0d cf 18 02 00        	leaq	0x218cf(%rip), %r9      # 0x181363000
181341731: 49 01 c9                    	addq	%rcx, %r9
181341734: 41 8b 01                    	movl	(%r9), %eax
181341737: 44 39 d0                    	cmpl	%r10d, %eax
18134173a: 74 0b                       	je	0x181341747 <.helpTxt+0x3747>
18134173c: 85 c0                       	testl	%eax, %eax
18134173e: 75 6f                       	jne	0x1813417af <.helpTxt+0x37af>
181341740: f0                          	lock
181341741: 45 0f b1 11                 	cmpxchgl	%r10d, (%r9)
181341745: 75 68                       	jne	0x1813417af <.helpTxt+0x37af>
181341747: 41 39 51 08                 	cmpl	%edx, 0x8(%r9)
18134174b: 75 0e                       	jne	0x18134175b <.helpTxt+0x375b>
18134174d: 45 85 59 04                 	testl	%r11d, 0x4(%r9)
181341751: 74 14                       	je	0x181341767 <.helpTxt+0x3767>
181341753: f3 43 0f 10 44 99 0c        	movss	0xc(%r9,%r11,4), %xmm0
18134175a: c3                          	retq
18134175b: 41 89 51 08                 	movl	%edx, 0x8(%r9)
18134175f: 41 c7 41 04 00 00 00 00     	movl	$0x0, 0x4(%r9)
181341767: 48 83 ec 38                 	subq	$0x38, %rsp
18134176b: 4c 89 4c 24 20              	movq	%r9, 0x20(%rsp)
181341770: 89 54 24 28                 	movl	%edx, 0x28(%rsp)
181341774: 44 89 5c 24 2c              	movl	%r11d, 0x2c(%rsp)
181341779: 41 83 fb 01                 	cmpl	$0x1, %r11d
18134177d: 75 07                       	jne	0x181341786 <.helpTxt+0x3786>
18134177f: e8 0c 60 1d ff              	callq	0x180517790 <wscanf_s+0x93c30>
181341784: eb 05                       	jmp	0x18134178b <.helpTxt+0x378b>
181341786: e8 75 5a 1d ff              	callq	0x180517200 <wscanf_s+0x936a0>
18134178b: 4c 8b 4c 24 20              	movq	0x20(%rsp), %r9
181341790: 8b 54 24 28                 	movl	0x28(%rsp), %edx
181341794: 41 39 51 08                 	cmpl	%edx, 0x8(%r9)
181341798: 75 10                       	jne	0x1813417aa <.helpTxt+0x37aa>
18134179a: 44 8b 5c 24 2c              	movl	0x2c(%rsp), %r11d
18134179f: f3 43 0f 11 44 99 0c        	movss	%xmm0, 0xc(%r9,%r11,4)
1813417a6: 45 09 59 04                 	orl	%r11d, 0x4(%r9)
1813417aa: 48 83 c4 38                 	addq	$0x38, %rsp
1813417ae: c3                          	retq
1813417af: 41 83 fb 01                 	cmpl	$0x1, %r11d
1813417b3: 75 05                       	jne	0x1813417ba <.helpTxt+0x37ba>
1813417b5: e9 d6 5f 1d ff              	jmp	0x180517790 <wscanf_s+0x93c30>
1813417ba: e9 41 5a 1d ff              	jmp	0x180517200 <wscanf_s+0x936a0>
		...
18134185f: 00 48 8b                    	addb	%cl, -0x75(%rax)
181341862: 44 24 48                    	andb	$0x48, %al
181341865: 8b 40 14                    	movl	0x14(%rax), %eax
181341868: 85 c0                       	testl	%eax, %eax
18134186a: 74 06                       	je	0x181341872 <.helpTxt+0x3872>
18134186c: 48 05 00 e1 0b 5e           	addq	$0x5e0be100, %rax       # imm = 0x5E0BE100
181341872: 48 89 05 a7 32 02 00        	movq	%rax, 0x232a7(%rip)     # 0x181364b20
181341879: 31 c0                       	xorl	%eax, %eax
18134187b: 87 05 97 b7 ea ff           	xchgl	%eax, -0x154869(%rip)   # 0x1811ed018
181341881: c3                          	retq
		...
18134189e: 00 00                       	addb	%al, (%rax)
1813418a0: 48 81 ec d8 00 00 00        	subq	$0xd8, %rsp
1813418a7: 48 89 4c 24 28              	movq	%rcx, 0x28(%rsp)
1813418ac: 48 89 54 24 30              	movq	%rdx, 0x30(%rsp)
1813418b1: 4c 89 44 24 38              	movq	%r8, 0x38(%rsp)
1813418b6: 4c 89 4c 24 40              	movq	%r9, 0x40(%rsp)
1813418bb: 4c 89 54 24 48              	movq	%r10, 0x48(%rsp)
1813418c0: 4c 89 5c 24 50              	movq	%r11, 0x50(%rsp)
1813418c5: 0f 29 44 24 60              	movaps	%xmm0, 0x60(%rsp)
1813418ca: 0f 29 4c 24 70              	movaps	%xmm1, 0x70(%rsp)
1813418cf: 0f 29 94 24 80 00 00 00     	movaps	%xmm2, 0x80(%rsp)
1813418d7: 0f 29 9c 24 90 00 00 00     	movaps	%xmm3, 0x90(%rsp)
1813418df: 0f 29 a4 24 a0 00 00 00     	movaps	%xmm4, 0xa0(%rsp)
1813418e7: 0f 29 ac 24 b0 00 00 00     	movaps	%xmm5, 0xb0(%rsp)
1813418ef: e8 dc 00 00 00              	callq	0x1813419d0 <.helpTxt+0x39d0>
1813418f4: 48 85 c0                    	testq	%rax, %rax
1813418f7: 75 79                       	jne	0x181341972 <.helpTxt+0x3972>
1813418f9: 48 8d 4c 24 20              	leaq	0x20(%rsp), %rcx
1813418fe: ff 15 9c 99 22 ff           	callq	*-0xdd6664(%rip)        # 0x18056b2a0
181341904: 48 8b 44 24 20              	movq	0x20(%rsp), %rax
181341909: 48 b9 00 80 3e d5 de b1 9d 01       	movabsq	$0x19db1ded53e8000, %rcx # imm = 0x19DB1DED53E8000
181341913: 48 29 c8                    	subq	%rcx, %rax
181341916: 31 d2                       	xorl	%edx, %edx
181341918: b9 80 96 98 00              	movl	$0x989680, %ecx         # imm = 0x989680
18134191d: 48 f7 f1                    	divq	%rcx
181341920: 48 8b 0d f9 31 02 00        	movq	0x231f9(%rip), %rcx     # 0x181364b20
181341927: 48 29 c1                    	subq	%rax, %rcx
18134192a: 7e 3f                       	jle	0x18134196b <.helpTxt+0x396b>
18134192c: 48 8d 81 7f 51 01 00        	leaq	0x1517f(%rcx), %rax
181341933: 31 d2                       	xorl	%edx, %edx
181341935: b9 80 51 01 00              	movl	$0x15180, %ecx          # imm = 0x15180
18134193a: 48 f7 f1                    	divq	%rcx
18134193d: 4c 8d 05 1c 32 02 00        	leaq	0x2321c(%rip), %r8      # 0x181364b60
181341944: 83 f8 01                    	cmpl	$0x1, %eax
181341947: 75 07                       	jne	0x181341950 <.helpTxt+0x3950>
181341949: 4c 8d 05 b0 34 02 00        	leaq	0x234b0(%rip), %r8      # 0x181364e00
181341950: b9 0a 00 00 00              	movl	$0xa, %ecx
181341955: 31 d2                       	xorl	%edx, %edx
181341957: f7 f1                       	divl	%ecx
181341959: 80 c2 30                    	addb	$0x30, %dl
18134195c: 49 ff c8                    	decq	%r8
18134195f: 41 88 10                    	movb	%dl, (%r8)
181341962: 85 c0                       	testl	%eax, %eax
181341964: 75 ef                       	jne	0x181341955 <.helpTxt+0x3955>
181341966: 4c 89 c0                    	movq	%r8, %rax
181341969: eb 07                       	jmp	0x181341972 <.helpTxt+0x3972>
18134196b: 48 8d 05 c6 00 00 00        	leaq	0xc6(%rip), %rax        # 0x181341a38 <.helpTxt+0x3a38>
181341972: 48 8b 4c 24 28              	movq	0x28(%rsp), %rcx
181341977: 48 8b 54 24 30              	movq	0x30(%rsp), %rdx
18134197c: 4c 8b 44 24 38              	movq	0x38(%rsp), %r8
181341981: 4c 8b 4c 24 40              	movq	0x40(%rsp), %r9
181341986: 4c 8b 54 24 48              	movq	0x48(%rsp), %r10
18134198b: 4c 8b 5c 24 50              	movq	0x50(%rsp), %r11
181341990: 0f 28 44 24 60              	movaps	0x60(%rsp), %xmm0
181341995: 0f 28 4c 24 70              	movaps	0x70(%rsp), %xmm1
18134199a: 0f 28 94 24 80 00 00 00     	movaps	0x80(%rsp), %xmm2
1813419a2: 0f 28 9c 24 90 00 00 00     	movaps	0x90(%rsp), %xmm3
1813419aa: 0f 28 a4 24 a0 00 00 00     	movaps	0xa0(%rsp), %xmm4
1813419b2: 0f 28 ac 24 b0 00 00 00     	movaps	0xb0(%rsp), %xmm5
1813419ba: 48 81 c4 d8 00 00 00        	addq	$0xd8, %rsp
1813419c1: c3                          	retq
		...
1813419ce: 00 00                       	addb	%al, (%rax)
1813419d0: 48 8b 05 49 31 02 00        	movq	0x23149(%rip), %rax     # 0x181364b20
1813419d7: 48 85 c0                    	testq	%rax, %rax
1813419da: 74 12                       	je	0x1813419ee <.helpTxt+0x39ee>
1813419dc: 48 b9 ff e0 0b 5e 01 00 00 00       	movabsq	$0x15e0be0ff, %rcx # imm = 0x15E0BE0FF
1813419e6: 48 39 c8                    	cmpq	%rcx, %rax
1813419e9: 74 0b                       	je	0x1813419f6 <.helpTxt+0x39f6>
1813419eb: 31 c0                       	xorl	%eax, %eax
1813419ed: c3                          	retq
1813419ee: 48 8d 05 2b 5d 42 ff        	leaq	-0xbda2d5(%rip), %rax   # 0x180767720
1813419f5: c3                          	retq
1813419f6: 48 8d 05 33 00 00 00        	leaq	0x33(%rip), %rax        # 0x181341a30 <.helpTxt+0x3a30>
1813419fd: c3                          	retq
		...
181341a2e: 00 00                       	addb	%al, (%rax)
181341a30: 55                          	pushq	%rbp
181341a31: 6e                          	outsb	(%rsi), %dx
181341a32: 6b 6e 6f 77                 	imull	$0x77, 0x6f(%rsi), %ebp
181341a36: 6e                          	outsb	(%rsi), %dx
181341a37: 00 45 78                    	addb	%al, 0x78(%rbp)
181341a3a: 70 69                       	jo	0x181341aa5 <.helpTxt+0x3aa5>
181341a3c: 72 65                       	jb	0x181341aa3 <.helpTxt+0x3aa3>
181341a3e: 64 00 00                    	addb	%al, %fs:(%rax)
		...
181341afd: 00 00                       	addb	%al, (%rax)
181341aff: 00 48 81                    	addb	%cl, -0x7f(%rax)
181341b02: ec                          	inb	%dx, %al
181341b03: f8                          	clc
181341b04: 00 00                       	addb	%al, (%rax)
181341b06: 00 48 89                    	addb	%cl, -0x77(%rax)
181341b09: 4c 24 60                    	andb	$0x60, %al
181341b0c: 48 89 54 24 68              	movq	%rdx, 0x68(%rsp)
181341b11: 4c 89 44 24 70              	movq	%r8, 0x70(%rsp)
181341b16: 4c 89 4c 24 78              	movq	%r9, 0x78(%rsp)
181341b1b: 4c 89 94 24 80 00 00 00     	movq	%r10, 0x80(%rsp)
181341b23: 4c 89 9c 24 88 00 00 00     	movq	%r11, 0x88(%rsp)
181341b2b: 0f 29 84 24 90 00 00 00     	movaps	%xmm0, 0x90(%rsp)
181341b33: 0f 29 8c 24 a0 00 00 00     	movaps	%xmm1, 0xa0(%rsp)
181341b3b: 0f 29 94 24 b0 00 00 00     	movaps	%xmm2, 0xb0(%rsp)
181341b43: 0f 29 9c 24 c0 00 00 00     	movaps	%xmm3, 0xc0(%rsp)
181341b4b: 0f 29 a4 24 d0 00 00 00     	movaps	%xmm4, 0xd0(%rsp)
181341b53: 0f 29 ac 24 e0 00 00 00     	movaps	%xmm5, 0xe0(%rsp)
181341b5b: f3 45 0f 58 c8              	addss	%xmm8, %xmm9
181341b60: 48 8b 45 38                 	movq	0x38(%rbp), %rax
181341b64: 48 83 c0 04                 	addq	$0x4, %rax
181341b68: 48 3b 85 80 00 00 00        	cmpq	0x80(%rbp), %rax
181341b6f: 73 6f                       	jae	0x181341be0 <.helpTxt+0x3be0>
181341b71: f3 0f 10 45 88              	movss	-0x78(%rbp), %xmm0
181341b76: f3 0f 11 44 24 40           	movss	%xmm0, 0x40(%rsp)
181341b7c: f3 0f 10 45 c0              	movss	-0x40(%rbp), %xmm0
181341b81: f3 0f 11 44 24 48           	movss	%xmm0, 0x48(%rsp)
181341b87: 41 0f 28 c0                 	movaps	%xmm8, %xmm0
181341b8b: f3 0f 59 05 dd 2f 02 00     	mulss	0x22fdd(%rip), %xmm0    # 0x181364b70
181341b93: 41 0f 28 c9                 	movaps	%xmm9, %xmm1
181341b97: f3 0f 5c c8                 	subss	%xmm0, %xmm1
181341b9b: f3 0f 11 4c 24 44           	movss	%xmm1, 0x44(%rsp)
181341ba1: f3 0f 11 4c 24 4c           	movss	%xmm1, 0x4c(%rsp)
181341ba7: 44 8b 0d 9a f3 61 ff        	movl	-0x9e0c66(%rip), %r9d   # 0x180960f48
181341bae: 41 f7 c1 00 00 00 ff        	testl	$0xff000000, %r9d       # imm = 0xFF000000
181341bb5: 74 29                       	je	0x181341be0 <.helpTxt+0x3be0>
181341bb7: f3 0f 10 05 8d a7 56 ff     	movss	-0xa95873(%rip), %xmm0  # 0x1808ac34c
181341bbf: f3 0f 11 44 24 20           	movss	%xmm0, 0x20(%rsp)
181341bc5: c7 44 24 28 00 00 00 00     	movl	$0x0, 0x28(%rsp)
181341bcd: 41 b8 02 00 00 00           	movl	$0x2, %r8d
181341bd3: 48 8d 54 24 40              	leaq	0x40(%rsp), %rdx
181341bd8: 4c 89 e9                    	movq	%r13, %rcx
181341bdb: e8 20 aa 0b ff              	callq	0x1803fc600 <_vsnprintf+0x26330>
181341be0: 48 8b 4c 24 60              	movq	0x60(%rsp), %rcx
181341be5: 48 8b 54 24 68              	movq	0x68(%rsp), %rdx
181341bea: 4c 8b 44 24 70              	movq	0x70(%rsp), %r8
181341bef: 4c 8b 4c 24 78              	movq	0x78(%rsp), %r9
181341bf4: 4c 8b 94 24 80 00 00 00     	movq	0x80(%rsp), %r10
181341bfc: 4c 8b 9c 24 88 00 00 00     	movq	0x88(%rsp), %r11
181341c04: 0f 28 84 24 90 00 00 00     	movaps	0x90(%rsp), %xmm0
181341c0c: 0f 28 8c 24 a0 00 00 00     	movaps	0xa0(%rsp), %xmm1
181341c14: 0f 28 94 24 b0 00 00 00     	movaps	0xb0(%rsp), %xmm2
181341c1c: 0f 28 9c 24 c0 00 00 00     	movaps	0xc0(%rsp), %xmm3
181341c24: 0f 28 a4 24 d0 00 00 00     	movaps	0xd0(%rsp), %xmm4
181341c2c: 0f 28 ac 24 e0 00 00 00     	movaps	0xe0(%rsp), %xmm5
181341c34: 48 81 c4 f8 00 00 00        	addq	$0xf8, %rsp
181341c3b: c3                          	retq
		...
181341d40: 48 83 ec 38                 	subq	$0x38, %rsp
181341d44: 48 8b 05 05 ed 95 ff        	movq	-0x6a12fb(%rip), %rax   # 0x180ca0a50
181341d4b: 48 89 44 24 20              	movq	%rax, 0x20(%rsp)
181341d50: 48 85 c0                    	testq	%rax, %rax
181341d53: 74 17                       	je	0x181341d6c <.helpTxt+0x3d6c>
181341d55: 4c 8b 90 20 01 00 00        	movq	0x120(%rax), %r10
181341d5c: 4c 89 54 24 28              	movq	%r10, 0x28(%rsp)
181341d61: 48 c7 80 20 01 00 00 00 00 00 00    	movq	$0x0, 0x120(%rax)
181341d6c: e8 4f 63 fd fe              	callq	0x1803180c0 <fprintf+0x65f60>
181341d71: 4c 8b 54 24 20              	movq	0x20(%rsp), %r10
181341d76: 4d 85 d2                    	testq	%r10, %r10
181341d79: 74 0c                       	je	0x181341d87 <.helpTxt+0x3d87>
181341d7b: 4c 8b 5c 24 28              	movq	0x28(%rsp), %r11
181341d80: 4d 89 9a 20 01 00 00        	movq	%r11, 0x120(%r10)
181341d87: 48 83 c4 38                 	addq	$0x38, %rsp
181341d8b: c3                          	retq
		...
181341de0: 48 83 ec 28                 	subq	$0x28, %rsp
181341de4: 48 89 4c 24 20              	movq	%rcx, 0x20(%rsp)
181341de9: e8 b2 41 fd fe              	callq	0x180315fa0 <fprintf+0x63e40>
181341dee: 48 85 c0                    	testq	%rax, %rax
181341df1: 74 11                       	je	0x181341e04 <.helpTxt+0x3e04>
181341df3: 48 8b 50 08                 	movq	0x8(%rax), %rdx
181341df7: 48 2b 10                    	subq	(%rax), %rdx
181341dfa: 48 83 fa 20                 	cmpq	$0x20, %rdx
181341dfe: 0f 87 d5 00 00 00           	ja	0x181341ed9 <.helpTxt+0x3ed9>
181341e04: 4c 8b 54 24 20              	movq	0x20(%rsp), %r10
181341e09: 49 83 7a 10 16              	cmpq	$0x16, 0x10(%r10)
181341e0e: 0f 82 c3 00 00 00           	jb	0x181341ed7 <.helpTxt+0x3ed7>
181341e14: 49 83 7a 18 0f              	cmpq	$0xf, 0x18(%r10)
181341e19: 4d 0f 47 12                 	cmovaq	(%r10), %r10
181341e1d: 49 bb 72 61 67 65 62 6f 74 2e       	movabsq	$0x2e746f6265676172, %r11 # imm = 0x2E746F6265676172
181341e27: 4d 39 1a                    	cmpq	%r11, (%r10)
181341e2a: 0f 85 a7 00 00 00           	jne	0x181341ed7 <.helpTxt+0x3ed7>
181341e30: 49 bb 73 65 6c 65 63 74 69 6f       	movabsq	$0x6f697463656c6573, %r11 # imm = 0x6F697463656C6573
181341e3a: 4d 39 5a 08                 	cmpq	%r11, 0x8(%r10)
181341e3e: 0f 85 93 00 00 00           	jne	0x181341ed7 <.helpTxt+0x3ed7>
181341e44: 66 41 81 7a 10 6e 2e        	cmpw	$0x2e6e, 0x10(%r10)     # imm = 0x2E6E
181341e4b: 0f 85 86 00 00 00           	jne	0x181341ed7 <.helpTxt+0x3ed7>
181341e51: 41 80 7a 12 67              	cmpb	$0x67, 0x12(%r10)
181341e56: 75 7f                       	jne	0x181341ed7 <.helpTxt+0x3ed7>
181341e58: 49 8d 52 13                 	leaq	0x13(%r10), %rdx
181341e5c: 0f b6 0a                    	movzbl	(%rdx), %ecx
181341e5f: 83 e9 30                    	subl	$0x30, %ecx
181341e62: 83 f9 09                    	cmpl	$0x9, %ecx
181341e65: 77 70                       	ja	0x181341ed7 <.helpTxt+0x3ed7>
181341e67: 48 ff c2                    	incq	%rdx
181341e6a: 80 3a 2e                    	cmpb	$0x2e, (%rdx)
181341e6d: 74 13                       	je	0x181341e82 <.helpTxt+0x3e82>
181341e6f: 0f b6 0a                    	movzbl	(%rdx), %ecx
181341e72: 83 e9 30                    	subl	$0x30, %ecx
181341e75: 83 f9 09                    	cmpl	$0x9, %ecx
181341e78: 77 5d                       	ja	0x181341ed7 <.helpTxt+0x3ed7>
181341e7a: 48 ff c2                    	incq	%rdx
181341e7d: 80 3a 2e                    	cmpb	$0x2e, (%rdx)
181341e80: 75 55                       	jne	0x181341ed7 <.helpTxt+0x3ed7>
181341e82: 48 ff c2                    	incq	%rdx
181341e85: 4c 8d 05 74 2d 02 00        	leaq	0x22d74(%rip), %r8      # 0x181364c00
181341e8c: 41 b9 04 00 00 00           	movl	$0x4, %r9d
181341e92: 49 bb 66 6f 72 63 65 5f 73 68       	movabsq	$0x68735f6563726f66, %r11 # imm = 0x68735F6563726F66
181341e9c: 4c 39 1a                    	cmpq	%r11, (%rdx)
181341e9f: 75 1b                       	jne	0x181341ebc <.helpTxt+0x3ebc>
181341ea1: 66 81 7a 08 6f 74           	cmpw	$0x746f, 0x8(%rdx)      # imm = 0x746F
181341ea7: 75 13                       	jne	0x181341ebc <.helpTxt+0x3ebc>
181341ea9: 80 7a 0a 00                 	cmpb	$0x0, 0xa(%rdx)
181341ead: 75 0d                       	jne	0x181341ebc <.helpTxt+0x3ebc>
181341eaf: 4c 8d 05 ca 2d 02 00        	leaq	0x22dca(%rip), %r8      # 0x181364c80
181341eb6: 41 b9 05 00 00 00           	movl	$0x5, %r9d
181341ebc: 48 8d 05 7d 2e 02 00        	leaq	0x22e7d(%rip), %rax     # 0x181364d40
181341ec3: 4c 89 00                    	movq	%r8, (%rax)
181341ec6: 41 c1 e1 05                 	shll	$0x5, %r9d
181341eca: 4d 01 c8                    	addq	%r9, %r8
181341ecd: 4c 89 40 08                 	movq	%r8, 0x8(%rax)
181341ed1: 4c 89 40 10                 	movq	%r8, 0x10(%rax)
181341ed5: eb 02                       	jmp	0x181341ed9 <.helpTxt+0x3ed9>
181341ed7: 31 c0                       	xorl	%eax, %eax
181341ed9: 48 83 c4 28                 	addq	$0x28, %rsp
181341edd: c3                          	retq
		...
181341f5e: 00 00                       	addb	%al, (%rax)
181341f60: 48 83 ec 28                 	subq	$0x28, %rsp
181341f64: 48 89 4c 24 20              	movq	%rcx, 0x20(%rsp)
181341f69: e8 32 f9 ff ff              	callq	0x1813418a0 <.helpTxt+0x38a0>
181341f6e: 48 89 c2                    	movq	%rax, %rdx
181341f71: 48 8b 4c 24 20              	movq	0x20(%rsp), %rcx
181341f76: e8 d5 13 cd fe              	callq	0x180013350
181341f7b: 48 83 c4 28                 	addq	$0x28, %rsp
181341f7f: c3                          	retq
		...
181342000: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
181342005: 48 89 6c 24 10              	movq	%rbp, 0x10(%rsp)
18134200a: 48 89 74 24 18              	movq	%rsi, 0x18(%rsp)
18134200f: 48 89 7c 24 20              	movq	%rdi, 0x20(%rsp)
181342014: 41 56                       	pushq	%r14
181342016: 48 83 ec 20                 	subq	$0x20, %rsp
18134201a: 8b 05 e0 ef 01 00           	movl	0x1efe0(%rip), %eax     # 0x181361000
181342020: 48 8d 2d d9 ef 01 00        	leaq	0x1efd9(%rip), %rbp     # 0x181361000
181342027: 4c 8b f1                    	movq	%rcx, %r14
18134202a: 48 8d 15 6f d3 01 00        	leaq	0x1d36f(%rip), %rdx     # 0x18135f3a0
181342031: 48 8b f5                    	movq	%rbp, %rsi
181342034: 48 8b fd                    	movq	%rbp, %rdi
181342037: 48 2b f0                    	subq	%rax, %rsi
18134203a: 48 8b dd                    	movq	%rbp, %rbx
18134203d: 8b 05 bd ef 01 00           	movl	0x1efbd(%rip), %eax     # 0x181361000
181342043: 48 81 c6 e0 f8 47 00        	addq	$0x47f8e0, %rsi         # imm = 0x47F8E0
18134204a: 48 2b f8                    	subq	%rax, %rdi
18134204d: 8b 05 ad ef 01 00           	movl	0x1efad(%rip), %eax     # 0x181361000
181342053: 8b 0d a7 ef 01 00           	movl	0x1efa7(%rip), %ecx     # 0x181361000
181342059: 48 2b d8                    	subq	%rax, %rbx
18134205c: 48 8b c5                    	movq	%rbp, %rax
18134205f: 48 81 c7 70 eb 47 00        	addq	$0x47eb70, %rdi         # imm = 0x47EB70
181342066: 48 2b c1                    	subq	%rcx, %rax
181342069: 48 81 c3 b0 f2 47 00        	addq	$0x47f2b0, %rbx         # imm = 0x47F2B0
181342070: 48 05 80 e3 47 00           	addq	$0x47e380, %rax         # imm = 0x47E380
181342076: 49 8b ce                    	movq	%r14, %rcx
181342079: ff d0                       	callq	*%rax
18134207b: 45 33 c0                    	xorl	%r8d, %r8d
18134207e: 48 8d 15 2b 21 00 00        	leaq	0x212b(%rip), %rdx      # 0x1813441b0 <.helpTxt+0x61b0>
181342085: 49 8b ce                    	movq	%r14, %rcx
181342088: ff d3                       	callq	*%rbx
18134208a: 4c 8d 05 ef d1 01 00        	leaq	0x1d1ef(%rip), %r8      # 0x18135f280
181342091: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181342096: 49 8b ce                    	movq	%r14, %rcx
181342099: ff d6                       	callq	*%rsi
18134209b: 8b 0d 5f ef 01 00           	movl	0x1ef5f(%rip), %ecx     # 0x181361000
1813420a1: 48 8b c5                    	movq	%rbp, %rax
1813420a4: 48 2b c1                    	subq	%rcx, %rax
1813420a7: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813420ac: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
1813420b2: 49 8b ce                    	movq	%r14, %rcx
1813420b5: ff d0                       	callq	*%rax
1813420b7: 4c 8d 05 ca d1 01 00        	leaq	0x1d1ca(%rip), %r8      # 0x18135f288
1813420be: ba ee d8 ff ff              	movl	$0xffffd8ee, %edx       # imm = 0xFFFFD8EE
1813420c3: 49 8b ce                    	movq	%r14, %rcx
1813420c6: ff d7                       	callq	*%rdi
1813420c8: 45 33 c0                    	xorl	%r8d, %r8d
1813420cb: 48 8d 15 9e 28 00 00        	leaq	0x289e(%rip), %rdx      # 0x181344970 <.helpTxt+0x6970>
1813420d2: 49 8b ce                    	movq	%r14, %rcx
1813420d5: ff d3                       	callq	*%rbx
1813420d7: 4c 8d 05 c2 d4 01 00        	leaq	0x1d4c2(%rip), %r8      # 0x18135f5a0
1813420de: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813420e3: 49 8b ce                    	movq	%r14, %rcx
1813420e6: ff d6                       	callq	*%rsi
1813420e8: 45 33 c0                    	xorl	%r8d, %r8d
1813420eb: 48 8d 15 de 1b 00 00        	leaq	0x1bde(%rip), %rdx      # 0x181343cd0 <.helpTxt+0x5cd0>
1813420f2: 49 8b ce                    	movq	%r14, %rcx
1813420f5: ff d3                       	callq	*%rbx
1813420f7: 4c 8d 05 b2 d4 01 00        	leaq	0x1d4b2(%rip), %r8      # 0x18135f5b0
1813420fe: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181342103: 49 8b ce                    	movq	%r14, %rcx
181342106: ff d6                       	callq	*%rsi
181342108: 45 33 c0                    	xorl	%r8d, %r8d
18134210b: 48 8d 15 2e 21 00 00        	leaq	0x212e(%rip), %rdx      # 0x181344240 <.helpTxt+0x6240>
181342112: 49 8b ce                    	movq	%r14, %rcx
181342115: ff d3                       	callq	*%rbx
181342117: 4c 8d 05 a2 d4 01 00        	leaq	0x1d4a2(%rip), %r8      # 0x18135f5c0
18134211e: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181342123: 49 8b ce                    	movq	%r14, %rcx
181342126: ff d6                       	callq	*%rsi
181342128: 45 33 c0                    	xorl	%r8d, %r8d
18134212b: 48 8d 15 2e 2c 00 00        	leaq	0x2c2e(%rip), %rdx      # 0x181344d60 <.helpTxt+0x6d60>
181342132: 49 8b ce                    	movq	%r14, %rcx
181342135: ff d3                       	callq	*%rbx
181342137: 4c 8d 05 92 d4 01 00        	leaq	0x1d492(%rip), %r8      # 0x18135f5d0
18134213e: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181342143: 49 8b ce                    	movq	%r14, %rcx
181342146: ff d6                       	callq	*%rsi
181342148: 45 33 c0                    	xorl	%r8d, %r8d
18134214b: 48 8d 15 ae 23 00 00        	leaq	0x23ae(%rip), %rdx      # 0x181344500 <.helpTxt+0x6500>
181342152: 49 8b ce                    	movq	%r14, %rcx
181342155: ff d3                       	callq	*%rbx
181342157: 4c 8d 05 82 d4 01 00        	leaq	0x1d482(%rip), %r8      # 0x18135f5e0
18134215e: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181342163: 49 8b ce                    	movq	%r14, %rcx
181342166: ff d6                       	callq	*%rsi
181342168: 45 33 c0                    	xorl	%r8d, %r8d
18134216b: 48 8d 15 de 29 00 00        	leaq	0x29de(%rip), %rdx      # 0x181344b50 <.helpTxt+0x6b50>
181342172: 49 8b ce                    	movq	%r14, %rcx
181342175: ff d3                       	callq	*%rbx
181342177: 4c 8d 05 72 d4 01 00        	leaq	0x1d472(%rip), %r8      # 0x18135f5f0
18134217e: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181342183: 49 8b ce                    	movq	%r14, %rcx
181342186: ff d6                       	callq	*%rsi
181342188: 4c 8d 05 cd d0 01 00        	leaq	0x1d0cd(%rip), %r8      # 0x18135f25c
18134218f: ba f0 d8 ff ff              	movl	$0xffffd8f0, %edx       # imm = 0xFFFFD8F0
181342194: 49 8b ce                    	movq	%r14, %rcx
181342197: ff d7                       	callq	*%rdi
181342199: 4c 8d 05 c8 d0 01 00        	leaq	0x1d0c8(%rip), %r8      # 0x18135f268
1813421a0: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
1813421a5: 49 8b ce                    	movq	%r14, %rcx
1813421a8: ff d7                       	callq	*%rdi
1813421aa: 8b 0d 50 ee 01 00           	movl	0x1ee50(%rip), %ecx     # 0x181361000
1813421b0: 48 8b c5                    	movq	%rbp, %rax
1813421b3: 48 2b c1                    	subq	%rcx, %rax
1813421b6: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813421bb: 48 05 80 f8 47 00           	addq	$0x47f880, %rax         # imm = 0x47F880
1813421c1: 49 8b ce                    	movq	%r14, %rcx
1813421c4: ff d0                       	callq	*%rax
1813421c6: 4c 8d 05 3b d4 01 00        	leaq	0x1d43b(%rip), %r8      # 0x18135f608
1813421cd: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813421d2: 49 8b ce                    	movq	%r14, %rcx
1813421d5: ff d6                       	callq	*%rsi
1813421d7: 8b 05 23 ee 01 00           	movl	0x1ee23(%rip), %eax     # 0x181361000
1813421dd: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813421e2: 48 2b e8                    	subq	%rax, %rbp
1813421e5: 49 8b ce                    	movq	%r14, %rcx
1813421e8: 48 8d 85 50 fb 47 00        	leaq	0x47fb50(%rbp), %rax
1813421ef: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
1813421f4: 48 8b 6c 24 38              	movq	0x38(%rsp), %rbp
1813421f9: 48 8b 74 24 40              	movq	0x40(%rsp), %rsi
1813421fe: 48 8b 7c 24 48              	movq	0x48(%rsp), %rdi
181342203: 48 83 c4 20                 	addq	$0x20, %rsp
181342207: 41 5e                       	popq	%r14
181342209: 48 ff e0                    	jmpq	*%rax
18134220c: cc                          	int3
18134220d: cc                          	int3
18134220e: cc                          	int3
18134220f: cc                          	int3
181342210: 44 8b d2                    	movl	%edx, %r10d
181342213: 48 8d 81 00 00 ff ff        	leaq	-0x10000(%rcx), %rax
18134221a: 48 ba ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rdx # imm = 0x7FFFFFFDFFFF
181342224: 48 3b c2                    	cmpq	%rdx, %rax
181342227: 77 68                       	ja	0x181342291 <.helpTxt+0x4291>
181342229: 4c 8b 41 68                 	movq	0x68(%rcx), %r8
18134222d: 48 8b 49 70                 	movq	0x70(%rcx), %rcx
181342231: 49 81 f8 00 00 01 00        	cmpq	$0x10000, %r8           # imm = 0x10000
181342238: 72 57                       	jb	0x181342291 <.helpTxt+0x4291>
18134223a: 48 b8 ff ff fe ff ff 7f 00 00       	movabsq	$0x7ffffffeffff, %rax # imm = 0x7FFFFFFEFFFF
181342244: 4c 3b c0                    	cmpq	%rax, %r8
181342247: 77 48                       	ja	0x181342291 <.helpTxt+0x4291>
181342249: 49 3b c8                    	cmpq	%r8, %rcx
18134224c: 72 43                       	jb	0x181342291 <.helpTxt+0x4291>
18134224e: 4c 8b c9                    	movq	%rcx, %r9
181342251: 4d 2b c8                    	subq	%r8, %r9
181342254: 49 81 f9 00 80 25 00        	cmpq	$0x258000, %r9          # imm = 0x258000
18134225b: 77 34                       	ja	0x181342291 <.helpTxt+0x4291>
18134225d: 48 b8 07 3a 6d a0 d3 06 3a 6d       	movabsq	$0x6d3a06d3a06d3a07, %rax # imm = 0x6D3A06D3A06D3A07
181342267: 49 f7 e1                    	mulq	%r9
18134226a: 48 c1 ea 08                 	shrq	$0x8, %rdx
18134226e: 48 69 c2 58 02 00 00        	imulq	$0x258, %rdx, %rax      # imm = 0x258
181342275: 4c 3b c8                    	cmpq	%rax, %r9
181342278: 75 17                       	jne	0x181342291 <.helpTxt+0x4291>
18134227a: 4c 3b c1                    	cmpq	%rcx, %r8
18134227d: 73 12                       	jae	0x181342291 <.helpTxt+0x4291>
18134227f: 90                          	nop
181342280: 45 39 10                    	cmpl	%r10d, (%r8)
181342283: 74 0f                       	je	0x181342294 <.helpTxt+0x4294>
181342285: 49 81 c0 58 02 00 00        	addq	$0x258, %r8             # imm = 0x258
18134228c: 4c 3b c1                    	cmpq	%rcx, %r8
18134228f: 72 ef                       	jb	0x181342280 <.helpTxt+0x4280>
181342291: 33 c0                       	xorl	%eax, %eax
181342293: c3                          	retq
181342294: 49 8b c0                    	movq	%r8, %rax
181342297: c3                          	retq
181342298: cc                          	int3
181342299: cc                          	int3
18134229a: cc                          	int3
18134229b: cc                          	int3
18134229c: cc                          	int3
18134229d: cc                          	int3
18134229e: cc                          	int3
18134229f: cc                          	int3
1813422a0: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
1813422a5: 48 89 74 24 10              	movq	%rsi, 0x10(%rsp)
1813422aa: 57                          	pushq	%rdi
1813422ab: 48 83 ec 20                 	subq	$0x20, %rsp
1813422af: 44 8b 05 4a ed 01 00        	movl	0x1ed4a(%rip), %r8d     # 0x181361000
1813422b6: 48 8d 1d 43 ed 01 00        	leaq	0x1ed43(%rip), %rbx     # 0x181361000
1813422bd: 48 8b c3                    	movq	%rbx, %rax
1813422c0: 48 8b fa                    	movq	%rdx, %rdi
1813422c3: 49 2b c0                    	subq	%r8, %rax
1813422c6: 48 8b f1                    	movq	%rcx, %rsi
1813422c9: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
1813422cf: ff d0                       	callq	*%rax
1813422d1: 8b 05 29 ed 01 00           	movl	0x1ed29(%rip), %eax     # 0x181361000
1813422d7: 48 8b d7                    	movq	%rdi, %rdx
1813422da: 48 2b d8                    	subq	%rax, %rbx
1813422dd: 48 8b ce                    	movq	%rsi, %rcx
1813422e0: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
1813422e7: ff d0                       	callq	*%rax
1813422e9: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
1813422ee: b8 02 00 00 00              	movl	$0x2, %eax
1813422f3: 48 8b 74 24 38              	movq	0x38(%rsp), %rsi
1813422f8: 48 83 c4 20                 	addq	$0x20, %rsp
1813422fc: 5f                          	popq	%rdi
1813422fd: c3                          	retq
1813422fe: cc                          	int3
1813422ff: cc                          	int3
181342300: 4c 8b 49 10                 	movq	0x10(%rcx), %r9
181342304: 45 8b d0                    	movl	%r8d, %r10d
181342307: 48 b9 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rcx # imm = 0x7FFFFFFDFFFF
181342311: 44 8b da                    	movl	%edx, %r11d
181342314: 49 8d 81 00 00 ff ff        	leaq	-0x10000(%r9), %rax
18134231b: 48 3b c1                    	cmpq	%rcx, %rax
18134231e: 77 6d                       	ja	0x18134238d <.helpTxt+0x438d>
181342320: 49 8b 49 68                 	movq	0x68(%r9), %rcx
181342324: 4d 8b 49 70                 	movq	0x70(%r9), %r9
181342328: 48 81 f9 00 00 01 00        	cmpq	$0x10000, %rcx          # imm = 0x10000
18134232f: 72 5c                       	jb	0x18134238d <.helpTxt+0x438d>
181342331: 48 b8 ff ff fe ff ff 7f 00 00       	movabsq	$0x7ffffffeffff, %rax # imm = 0x7FFFFFFEFFFF
18134233b: 48 3b c8                    	cmpq	%rax, %rcx
18134233e: 77 4d                       	ja	0x18134238d <.helpTxt+0x438d>
181342340: 4c 3b c9                    	cmpq	%rcx, %r9
181342343: 72 48                       	jb	0x18134238d <.helpTxt+0x438d>
181342345: 4d 8b c1                    	movq	%r9, %r8
181342348: 4c 2b c1                    	subq	%rcx, %r8
18134234b: 49 81 f8 00 80 25 00        	cmpq	$0x258000, %r8          # imm = 0x258000
181342352: 77 39                       	ja	0x18134238d <.helpTxt+0x438d>
181342354: 48 b8 07 3a 6d a0 d3 06 3a 6d       	movabsq	$0x6d3a06d3a06d3a07, %rax # imm = 0x6D3A06D3A06D3A07
18134235e: 49 f7 e0                    	mulq	%r8
181342361: 48 c1 ea 08                 	shrq	$0x8, %rdx
181342365: 48 69 c2 58 02 00 00        	imulq	$0x258, %rdx, %rax      # imm = 0x258
18134236c: 4c 3b c0                    	cmpq	%rax, %r8
18134236f: 75 1c                       	jne	0x18134238d <.helpTxt+0x438d>
181342371: 49 3b c9                    	cmpq	%r9, %rcx
181342374: 73 17                       	jae	0x18134238d <.helpTxt+0x438d>
181342376: 44 39 19                    	cmpl	%r11d, (%rcx)
181342379: 75 06                       	jne	0x181342381 <.helpTxt+0x4381>
18134237b: 44 39 51 04                 	cmpl	%r10d, 0x4(%rcx)
18134237f: 74 0f                       	je	0x181342390 <.helpTxt+0x4390>
181342381: 48 81 c1 58 02 00 00        	addq	$0x258, %rcx            # imm = 0x258
181342388: 49 3b c9                    	cmpq	%r9, %rcx
18134238b: 72 e9                       	jb	0x181342376 <.helpTxt+0x4376>
18134238d: 33 c0                       	xorl	%eax, %eax
18134238f: c3                          	retq
181342390: 48 8b c1                    	movq	%rcx, %rax
181342393: c3                          	retq
181342394: cc                          	int3
181342395: cc                          	int3
181342396: cc                          	int3
181342397: cc                          	int3
181342398: cc                          	int3
181342399: cc                          	int3
18134239a: cc                          	int3
18134239b: cc                          	int3
18134239c: cc                          	int3
18134239d: cc                          	int3
18134239e: cc                          	int3
18134239f: cc                          	int3
1813423a0: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
1813423a5: 48 89 6c 24 10              	movq	%rbp, 0x10(%rsp)
1813423aa: 48 89 74 24 18              	movq	%rsi, 0x18(%rsp)
1813423af: 57                          	pushq	%rdi
1813423b0: 48 83 ec 20                 	subq	$0x20, %rsp
1813423b4: 8b 15 46 ec 01 00           	movl	0x1ec46(%rip), %edx     # 0x181361000
1813423ba: 48 8d 3d 3f ec 01 00        	leaq	0x1ec3f(%rip), %rdi     # 0x181361000
1813423c1: 48 8b c7                    	movq	%rdi, %rax
1813423c4: 4c 8d 05 55 cc 01 00        	leaq	0x1cc55(%rip), %r8      # 0x18135f020
1813423cb: 48 2b c2                    	subq	%rdx, %rax
1813423ce: 48 8b f1                    	movq	%rcx, %rsi
1813423d1: 48 05 c0 e2 47 00           	addq	$0x47e2c0, %rax         # imm = 0x47E2C0
1813423d7: ba 01 00 00 00              	movl	$0x1, %edx
1813423dc: ff d0                       	callq	*%rax
1813423de: 48 8b d8                    	movq	%rax, %rbx
1813423e1: 48 85 c0                    	testq	%rax, %rax
1813423e4: 0f 84 93 00 00 00           	je	0x18134247d <.helpTxt+0x447d>
1813423ea: 81 38 31 50 52 47           	cmpl	$0x47525031, (%rax)     # imm = 0x47525031
1813423f0: 0f 85 87 00 00 00           	jne	0x18134247d <.helpTxt+0x447d>
1813423f6: 8b 0d 04 ec 01 00           	movl	0x1ec04(%rip), %ecx     # 0x181361000
1813423fc: 4c 8d 05 fd c8 01 00        	leaq	0x1c8fd(%rip), %r8      # 0x18135ed00
181342403: 4c 8b cf                    	movq	%rdi, %r9
181342406: ba f0 d8 ff ff              	movl	$0xffffd8f0, %edx       # imm = 0xFFFFD8F0
18134240b: 4c 2b c9                    	subq	%rcx, %r9
18134240e: 48 8b ce                    	movq	%rsi, %rcx
181342411: 49 81 c1 70 eb 47 00        	addq	$0x47eb70, %r9          # imm = 0x47EB70
181342418: 41 ff d1                    	callq	*%r9
18134241b: 8b 0d df eb 01 00           	movl	0x1ebdf(%rip), %ecx     # 0x181361000
181342421: 48 8b c7                    	movq	%rdi, %rax
181342424: 48 2b c1                    	subq	%rcx, %rax
181342427: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
18134242c: 48 05 90 fd 47 00           	addq	$0x47fd90, %rax         # imm = 0x47FD90
181342432: 48 8b ce                    	movq	%rsi, %rcx
181342435: ff d0                       	callq	*%rax
181342437: 8b 0d c3 eb 01 00           	movl	0x1ebc3(%rip), %ecx     # 0x181361000
18134243d: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181342442: 48 2b f9                    	subq	%rcx, %rdi
181342445: 48 8b e8                    	movq	%rax, %rbp
181342448: 48 8b ce                    	movq	%rsi, %rcx
18134244b: 4c 8d 87 50 fb 47 00        	leaq	0x47fb50(%rdi), %r8
181342452: 41 ff d0                    	callq	*%r8
181342455: 48 8d 8d 00 00 ff ff        	leaq	-0x10000(%rbp), %rcx
18134245c: 48 b8 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rax # imm = 0x7FFFFFFDFFFF
181342466: 48 3b c8                    	cmpq	%rax, %rcx
181342469: 77 12                       	ja	0x18134247d <.helpTxt+0x447d>
18134246b: 48 8b 43 10                 	movq	0x10(%rbx), %rax
18134246f: 48 39 85 a0 00 00 00        	cmpq	%rax, 0xa0(%rbp)
181342476: 75 05                       	jne	0x18134247d <.helpTxt+0x447d>
181342478: 48 8b c3                    	movq	%rbx, %rax
18134247b: eb 02                       	jmp	0x18134247f <.helpTxt+0x447f>
18134247d: 33 c0                       	xorl	%eax, %eax
18134247f: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
181342484: 48 8b 6c 24 38              	movq	0x38(%rsp), %rbp
181342489: 48 8b 74 24 40              	movq	0x40(%rsp), %rsi
18134248e: 48 83 c4 20                 	addq	$0x20, %rsp
181342492: 5f                          	popq	%rdi
181342493: c3                          	retq
181342494: cc                          	int3
181342495: cc                          	int3
181342496: cc                          	int3
181342497: cc                          	int3
181342498: cc                          	int3
181342499: cc                          	int3
18134249a: cc                          	int3
18134249b: cc                          	int3
18134249c: cc                          	int3
18134249d: cc                          	int3
18134249e: cc                          	int3
18134249f: cc                          	int3
1813424a0: 44 8b c2                    	movl	%edx, %r8d
1813424a3: 41 81 e0 ff 03 00 00        	andl	$0x3ff, %r8d            # imm = 0x3FF
1813424aa: 45 33 d2                    	xorl	%r10d, %r10d
1813424ad: 0f 1f 00                    	nopl	(%rax)
1813424b0: 46 8b 8c c1 20 4a 00 00     	movl	0x4a20(%rcx,%r8,8), %r9d
1813424b8: 44 3b ca                    	cmpl	%edx, %r9d
1813424bb: 74 22                       	je	0x1813424df <.helpTxt+0x44df>
1813424bd: 41 83 f9 ff                 	cmpl	$-0x1, %r9d
1813424c1: 74 16                       	je	0x1813424d9 <.helpTxt+0x44d9>
1813424c3: 41 ff c2                    	incl	%r10d
1813424c6: 41 ff c0                    	incl	%r8d
1813424c9: 41 81 e0 ff 03 00 00        	andl	$0x3ff, %r8d            # imm = 0x3FF
1813424d0: 41 81 fa 00 04 00 00        	cmpl	$0x400, %r10d           # imm = 0x400
1813424d7: 72 d7                       	jb	0x1813424b0 <.helpTxt+0x44b0>
1813424d9: b8 ff ff ff ff              	movl	$0xffffffff, %eax       # imm = 0xFFFFFFFF
1813424de: c3                          	retq
1813424df: 42 8b 84 c1 24 4a 00 00     	movl	0x4a24(%rcx,%r8,8), %eax
1813424e7: c3                          	retq
1813424e8: cc                          	int3
1813424e9: cc                          	int3
1813424ea: cc                          	int3
1813424eb: cc                          	int3
1813424ec: cc                          	int3
1813424ed: cc                          	int3
1813424ee: cc                          	int3
1813424ef: cc                          	int3
1813424f0: 48 8b 41 10                 	movq	0x10(%rcx), %rax
1813424f4: 44 8b d2                    	movl	%edx, %r10d
1813424f7: 48 8b 48 68                 	movq	0x68(%rax), %rcx
1813424fb: 4c 8b 40 70                 	movq	0x70(%rax), %r8
1813424ff: 48 81 f9 00 00 01 00        	cmpq	$0x10000, %rcx          # imm = 0x10000
181342506: 72 59                       	jb	0x181342561 <.helpTxt+0x4561>
181342508: 48 b8 ff ff fe ff ff 7f 00 00       	movabsq	$0x7ffffffeffff, %rax # imm = 0x7FFFFFFEFFFF
181342512: 48 3b c8                    	cmpq	%rax, %rcx
181342515: 77 4a                       	ja	0x181342561 <.helpTxt+0x4561>
181342517: 4c 3b c1                    	cmpq	%rcx, %r8
18134251a: 72 45                       	jb	0x181342561 <.helpTxt+0x4561>
18134251c: 4d 8b c8                    	movq	%r8, %r9
18134251f: 4c 2b c9                    	subq	%rcx, %r9
181342522: 49 81 f9 00 80 25 00        	cmpq	$0x258000, %r9          # imm = 0x258000
181342529: 77 36                       	ja	0x181342561 <.helpTxt+0x4561>
18134252b: 48 b8 07 3a 6d a0 d3 06 3a 6d       	movabsq	$0x6d3a06d3a06d3a07, %rax # imm = 0x6D3A06D3A06D3A07
181342535: 49 f7 e1                    	mulq	%r9
181342538: 48 c1 ea 08                 	shrq	$0x8, %rdx
18134253c: 48 69 c2 58 02 00 00        	imulq	$0x258, %rdx, %rax      # imm = 0x258
181342543: 4c 3b c8                    	cmpq	%rax, %r9
181342546: 75 19                       	jne	0x181342561 <.helpTxt+0x4561>
181342548: 49 3b c8                    	cmpq	%r8, %rcx
18134254b: 73 14                       	jae	0x181342561 <.helpTxt+0x4561>
18134254d: 0f 1f 00                    	nopl	(%rax)
181342550: 44 39 11                    	cmpl	%r10d, (%rcx)
181342553: 74 0f                       	je	0x181342564 <.helpTxt+0x4564>
181342555: 48 81 c1 58 02 00 00        	addq	$0x258, %rcx            # imm = 0x258
18134255c: 49 3b c8                    	cmpq	%r8, %rcx
18134255f: 72 ef                       	jb	0x181342550 <.helpTxt+0x4550>
181342561: 33 c0                       	xorl	%eax, %eax
181342563: c3                          	retq
181342564: 48 8b c1                    	movq	%rcx, %rax
181342567: c3                          	retq
181342568: cc                          	int3
181342569: cc                          	int3
18134256a: cc                          	int3
18134256b: cc                          	int3
18134256c: cc                          	int3
18134256d: cc                          	int3
18134256e: cc                          	int3
18134256f: cc                          	int3
181342570: 48 89 5c 24 10              	movq	%rbx, 0x10(%rsp)
181342575: 48 89 74 24 18              	movq	%rsi, 0x18(%rsp)
18134257a: 57                          	pushq	%rdi
18134257b: 48 83 ec 20                 	subq	$0x20, %rsp
18134257f: 8b 15 7b ea 01 00           	movl	0x1ea7b(%rip), %edx     # 0x181361000
181342585: 48 8d 3d 74 ea 01 00        	leaq	0x1ea74(%rip), %rdi     # 0x181361000
18134258c: 48 8b c7                    	movq	%rdi, %rax
18134258f: 4c 8d 05 0a ce 01 00        	leaq	0x1ce0a(%rip), %r8      # 0x18135f3a0
181342596: 48 2b c2                    	subq	%rdx, %rax
181342599: 48 8b f1                    	movq	%rcx, %rsi
18134259c: 48 05 c0 e2 47 00           	addq	$0x47e2c0, %rax         # imm = 0x47E2C0
1813425a2: ba 01 00 00 00              	movl	$0x1, %edx
1813425a7: ff d0                       	callq	*%rax
1813425a9: 48 8b d8                    	movq	%rax, %rbx
1813425ac: 48 85 c0                    	testq	%rax, %rax
1813425af: 0f 84 ab 00 00 00           	je	0x181342660 <.helpTxt+0x4660>
1813425b5: 81 38 32 4e 45 4d           	cmpl	$0x4d454e32, (%rax)     # imm = 0x4D454E32
1813425bb: 0f 85 9f 00 00 00           	jne	0x181342660 <.helpTxt+0x4660>
1813425c1: 8b 0d 39 ea 01 00           	movl	0x1ea39(%rip), %ecx     # 0x181361000
1813425c7: 4c 8d 05 32 c7 01 00        	leaq	0x1c732(%rip), %r8      # 0x18135ed00
1813425ce: 48 8b c7                    	movq	%rdi, %rax
1813425d1: 48 89 6c 24 30              	movq	%rbp, 0x30(%rsp)
1813425d6: 48 2b c1                    	subq	%rcx, %rax
1813425d9: ba f0 d8 ff ff              	movl	$0xffffd8f0, %edx       # imm = 0xFFFFD8F0
1813425de: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
1813425e4: 48 8b ce                    	movq	%rsi, %rcx
1813425e7: ff d0                       	callq	*%rax
1813425e9: 8b 0d 11 ea 01 00           	movl	0x1ea11(%rip), %ecx     # 0x181361000
1813425ef: 48 8b c7                    	movq	%rdi, %rax
1813425f2: 48 2b c1                    	subq	%rcx, %rax
1813425f5: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
1813425fa: 48 05 90 fd 47 00           	addq	$0x47fd90, %rax         # imm = 0x47FD90
181342600: 48 8b ce                    	movq	%rsi, %rcx
181342603: ff d0                       	callq	*%rax
181342605: 8b 0d f5 e9 01 00           	movl	0x1e9f5(%rip), %ecx     # 0x181361000
18134260b: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181342610: 48 2b f9                    	subq	%rcx, %rdi
181342613: 48 8b e8                    	movq	%rax, %rbp
181342616: 48 8b ce                    	movq	%rsi, %rcx
181342619: 4c 8d 87 50 fb 47 00        	leaq	0x47fb50(%rdi), %r8
181342620: 41 ff d0                    	callq	*%r8
181342623: 48 8d 8d 00 00 ff ff        	leaq	-0x10000(%rbp), %rcx
18134262a: 48 b8 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rax # imm = 0x7FFFFFFDFFFF
181342634: 48 3b c8                    	cmpq	%rax, %rcx
181342637: 77 0d                       	ja	0x181342646 <.helpTxt+0x4646>
181342639: 48 8b 43 10                 	movq	0x10(%rbx), %rax
18134263d: 48 39 85 a0 00 00 00        	cmpq	%rax, 0xa0(%rbp)
181342644: 74 02                       	je	0x181342648 <.helpTxt+0x4648>
181342646: 33 db                       	xorl	%ebx, %ebx
181342648: 48 8b 6c 24 30              	movq	0x30(%rsp), %rbp
18134264d: 48 8b c3                    	movq	%rbx, %rax
181342650: 48 8b 5c 24 38              	movq	0x38(%rsp), %rbx
181342655: 48 8b 74 24 40              	movq	0x40(%rsp), %rsi
18134265a: 48 83 c4 20                 	addq	$0x20, %rsp
18134265e: 5f                          	popq	%rdi
18134265f: c3                          	retq
181342660: 48 8b 5c 24 38              	movq	0x38(%rsp), %rbx
181342665: 33 c0                       	xorl	%eax, %eax
181342667: 48 8b 74 24 40              	movq	0x40(%rsp), %rsi
18134266c: 48 83 c4 20                 	addq	$0x20, %rsp
181342670: 5f                          	popq	%rdi
181342671: c3                          	retq
181342672: cc                          	int3
181342673: cc                          	int3
181342674: cc                          	int3
181342675: cc                          	int3
181342676: cc                          	int3
181342677: cc                          	int3
181342678: cc                          	int3
181342679: cc                          	int3
18134267a: cc                          	int3
18134267b: cc                          	int3
18134267c: cc                          	int3
18134267d: cc                          	int3
18134267e: cc                          	int3
18134267f: cc                          	int3
181342680: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
181342685: 44 8b 59 08                 	movl	0x8(%rcx), %r11d
181342689: 45 33 d2                    	xorl	%r10d, %r10d
18134268c: 48 8b d9                    	movq	%rcx, %rbx
18134268f: 45 85 db                    	testl	%r11d, %r11d
181342692: 74 2b                       	je	0x1813426bf <.helpTxt+0x46bf>
181342694: 0f 1f 40 00                 	nopl	(%rax)
181342698: 0f 1f 84 00 00 00 00 00     	nopl	(%rax,%rax)
1813426a0: 41 8b c2                    	movl	%r10d, %eax
1813426a3: 48 69 c0 c8 00 00 00        	imulq	$0xc8, %rax, %rax
1813426aa: 48 05 20 84 00 00           	addq	$0x8420, %rax           # imm = 0x8420
1813426b0: 48 03 c3                    	addq	%rbx, %rax
1813426b3: 39 10                       	cmpl	%edx, (%rax)
1813426b5: 74 44                       	je	0x1813426fb <.helpTxt+0x46fb>
1813426b7: 41 ff c2                    	incl	%r10d
1813426ba: 45 3b d3                    	cmpl	%r11d, %r10d
1813426bd: 72 e1                       	jb	0x1813426a0 <.helpTxt+0x46a0>
1813426bf: 45 84 c0                    	testb	%r8b, %r8b
1813426c2: 74 35                       	je	0x1813426f9 <.helpTxt+0x46f9>
1813426c4: 41 81 fb 00 02 00 00        	cmpl	$0x200, %r11d           # imm = 0x200
1813426cb: 73 2c                       	jae	0x1813426f9 <.helpTxt+0x46f9>
1813426cd: 49 69 c3 c8 00 00 00        	imulq	$0xc8, %r11, %rax
1813426d4: 41 8d 4b 01                 	leal	0x1(%r11), %ecx
1813426d8: 89 4b 08                    	movl	%ecx, 0x8(%rbx)
1813426db: 48 05 20 84 00 00           	addq	$0x8420, %rax           # imm = 0x8420
1813426e1: 48 03 c3                    	addq	%rbx, %rax
1813426e4: 89 10                       	movl	%edx, (%rax)
1813426e6: 66 c7 40 04 00 00           	movw	$0x0, 0x4(%rax)
1813426ec: c6 80 86 00 00 00 00        	movb	$0x0, 0x86(%rax)
1813426f3: 48 8b 5c 24 08              	movq	0x8(%rsp), %rbx
1813426f8: c3                          	retq
1813426f9: 33 c0                       	xorl	%eax, %eax
1813426fb: 48 8b 5c 24 08              	movq	0x8(%rsp), %rbx
181342700: c3                          	retq
181342701: cc                          	int3
181342702: cc                          	int3
181342703: cc                          	int3
181342704: cc                          	int3
181342705: cc                          	int3
181342706: cc                          	int3
181342707: cc                          	int3
181342708: cc                          	int3
181342709: cc                          	int3
18134270a: cc                          	int3
18134270b: cc                          	int3
18134270c: cc                          	int3
18134270d: cc                          	int3
18134270e: cc                          	int3
18134270f: cc                          	int3
181342710: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
181342715: 48 89 6c 24 10              	movq	%rbp, 0x10(%rsp)
18134271a: 48 89 74 24 18              	movq	%rsi, 0x18(%rsp)
18134271f: 48 89 7c 24 20              	movq	%rdi, 0x20(%rsp)
181342724: 41 56                       	pushq	%r14
181342726: 48 83 ec 30                 	subq	$0x30, %rsp
18134272a: 44 8b 15 cf e8 01 00        	movl	0x1e8cf(%rip), %r10d    # 0x181361000
181342731: 48 8d 3d c8 e8 01 00        	leaq	0x1e8c8(%rip), %rdi     # 0x181361000
181342738: 48 8b c7                    	movq	%rdi, %rax
18134273b: 4d 63 f1                    	movslq	%r9d, %r14
18134273e: 49 2b c2                    	subq	%r10, %rax
181342741: 49 8b d8                    	movq	%r8, %rbx
181342744: 48 05 10 fe 47 00           	addq	$0x47fe10, %rax         # imm = 0x47FE10
18134274a: 8b f2                       	movl	%edx, %esi
18134274c: 48 8b e9                    	movq	%rcx, %rbp
18134274f: ff d0                       	callq	*%rax
181342751: 83 f8 04                    	cmpl	$0x4, %eax
181342754: 75 5e                       	jne	0x1813427b4 <.helpTxt+0x47b4>
181342756: 8b 05 a4 e8 01 00           	movl	0x1e8a4(%rip), %eax     # 0x181361000
18134275c: 4c 8d 44 24 20              	leaq	0x20(%rsp), %r8
181342761: 48 2b f8                    	subq	%rax, %rdi
181342764: 48 c7 44 24 20 00 00 00 00  	movq	$0x0, 0x20(%rsp)
18134276d: 8b d6                       	movl	%esi, %edx
18134276f: 48 8b cd                    	movq	%rbp, %rcx
181342772: 48 8d 87 90 e0 47 00        	leaq	0x47e090(%rdi), %rax
181342779: ff d0                       	callq	*%rax
18134277b: 48 8b 54 24 20              	movq	0x20(%rsp), %rdx
181342780: 4c 8b c0                    	movq	%rax, %r8
181342783: 49 3b d6                    	cmpq	%r14, %rdx
181342786: 77 2c                       	ja	0x1813427b4 <.helpTxt+0x47b4>
181342788: 48 85 d2                    	testq	%rdx, %rdx
18134278b: 74 1f                       	je	0x1813427ac <.helpTxt+0x47ac>
18134278d: 48 8b cb                    	movq	%rbx, %rcx
181342790: 4c 2b c3                    	subq	%rbx, %r8
181342793: 41 0f b6 04 08              	movzbl	(%r8,%rcx), %eax
181342798: 84 c0                       	testb	%al, %al
18134279a: 74 18                       	je	0x1813427b4 <.helpTxt+0x47b4>
18134279c: 88 01                       	movb	%al, (%rcx)
18134279e: 48 ff c1                    	incq	%rcx
1813427a1: 48 8b c1                    	movq	%rcx, %rax
1813427a4: 48 2b c3                    	subq	%rbx, %rax
1813427a7: 48 3b c2                    	cmpq	%rdx, %rax
1813427aa: 72 e7                       	jb	0x181342793 <.helpTxt+0x4793>
1813427ac: c6 04 1a 00                 	movb	$0x0, (%rdx,%rbx)
1813427b0: b0 01                       	movb	$0x1, %al
1813427b2: eb 02                       	jmp	0x1813427b6 <.helpTxt+0x47b6>
1813427b4: 32 c0                       	xorb	%al, %al
1813427b6: 48 8b 5c 24 40              	movq	0x40(%rsp), %rbx
1813427bb: 48 8b 6c 24 48              	movq	0x48(%rsp), %rbp
1813427c0: 48 8b 74 24 50              	movq	0x50(%rsp), %rsi
1813427c5: 48 8b 7c 24 58              	movq	0x58(%rsp), %rdi
1813427ca: 48 83 c4 30                 	addq	$0x30, %rsp
1813427ce: 41 5e                       	popq	%r14
1813427d0: c3                          	retq
1813427d1: cc                          	int3
1813427d2: cc                          	int3
1813427d3: cc                          	int3
1813427d4: cc                          	int3
1813427d5: cc                          	int3
1813427d6: cc                          	int3
1813427d7: cc                          	int3
1813427d8: cc                          	int3
1813427d9: cc                          	int3
1813427da: cc                          	int3
1813427db: cc                          	int3
1813427dc: cc                          	int3
1813427dd: cc                          	int3
1813427de: cc                          	int3
1813427df: cc                          	int3
1813427e0: 40 56                       	pushq	%rsi
1813427e2: 57                          	pushq	%rdi
1813427e3: 48 83 ec 38                 	subq	$0x38, %rsp
1813427e7: 8b 15 13 e8 01 00           	movl	0x1e813(%rip), %edx     # 0x181361000
1813427ed: 48 8d 3d 0c e8 01 00        	leaq	0x1e80c(%rip), %rdi     # 0x181361000
1813427f4: 48 8b c7                    	movq	%rdi, %rax
1813427f7: 48 8b f1                    	movq	%rcx, %rsi
1813427fa: 48 2b c2                    	subq	%rdx, %rax
1813427fd: ba 03 00 00 00              	movl	$0x3, %edx
181342802: 48 05 10 fe 47 00           	addq	$0x47fe10, %rax         # imm = 0x47FE10
181342808: ff d0                       	callq	*%rax
18134280a: 83 f8 01                    	cmpl	$0x1, %eax
18134280d: 48 8b ce                    	movq	%rsi, %rcx
181342810: 8b 05 ea e7 01 00           	movl	0x1e7ea(%rip), %eax     # 0x181361000
181342816: 74 13                       	je	0x18134282b <.helpTxt+0x482b>
181342818: 48 2b f8                    	subq	%rax, %rdi
18134281b: 48 8d 87 60 bc 05 00        	leaq	0x5bc60(%rdi), %rax
181342822: 48 83 c4 38                 	addq	$0x38, %rsp
181342826: 5f                          	popq	%rdi
181342827: 5e                          	popq	%rsi
181342828: 48 ff e0                    	jmpq	*%rax
18134282b: 48 89 5c 24 50              	movq	%rbx, 0x50(%rsp)
181342830: ba 01 00 00 00              	movl	$0x1, %edx
181342835: 48 89 6c 24 58              	movq	%rbp, 0x58(%rsp)
18134283a: 48 8b df                    	movq	%rdi, %rbx
18134283d: 48 2b d8                    	subq	%rax, %rbx
181342840: 4c 89 74 24 28              	movq	%r14, 0x28(%rsp)
181342845: 48 81 c3 00 39 05 00        	addq	$0x53900, %rbx          # imm = 0x53900
18134284c: 4c 89 7c 24 20              	movq	%r15, 0x20(%rsp)
181342851: ff d3                       	callq	*%rbx
181342853: ba 02 00 00 00              	movl	$0x2, %edx
181342858: 48 8b ce                    	movq	%rsi, %rcx
18134285b: 4c 8b f0                    	movq	%rax, %r14
18134285e: ff d3                       	callq	*%rbx
181342860: 49 8d 8e 00 00 ff ff        	leaq	-0x10000(%r14), %rcx
181342867: 48 bd ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rbp # imm = 0x7FFFFFFDFFFF
181342871: 4c 8b f8                    	movq	%rax, %r15
181342874: 48 3b cd                    	cmpq	%rbp, %rcx
181342877: 0f 87 6d 02 00 00           	ja	0x181342aea <.helpTxt+0x4aea>
18134287d: 48 8d 88 00 00 ff ff        	leaq	-0x10000(%rax), %rcx
181342884: 48 3b cd                    	cmpq	%rbp, %rcx
181342887: 0f 87 5d 02 00 00           	ja	0x181342aea <.helpTxt+0x4aea>
18134288d: 83 78 04 00                 	cmpl	$0x0, 0x4(%rax)
181342891: 74 21                       	je	0x1813428b4 <.helpTxt+0x48b4>
181342893: 8b 05 67 e7 01 00           	movl	0x1e767(%rip), %eax     # 0x181361000
181342899: 48 8d 15 58 ca 01 00        	leaq	0x1ca58(%rip), %rdx     # 0x18135f2f8
1813428a0: 48 2b f8                    	subq	%rax, %rdi
1813428a3: 48 8b ce                    	movq	%rsi, %rcx
1813428a6: 48 8d 87 10 4c 48 00        	leaq	0x484c10(%rdi), %rax
1813428ad: ff d0                       	callq	*%rax
1813428af: e9 a7 01 00 00              	jmp	0x181342a5b <.helpTxt+0x4a5b>
1813428b4: 8b 0d 46 e7 01 00           	movl	0x1e746(%rip), %ecx     # 0x181361000
1813428ba: 4c 8d 05 3f c4 01 00        	leaq	0x1c43f(%rip), %r8      # 0x18135ed00
1813428c1: 48 8b c7                    	movq	%rdi, %rax
1813428c4: ba f0 d8 ff ff              	movl	$0xffffd8f0, %edx       # imm = 0xFFFFD8F0
1813428c9: 48 2b c1                    	subq	%rcx, %rax
1813428cc: 48 8b ce                    	movq	%rsi, %rcx
1813428cf: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
1813428d5: ff d0                       	callq	*%rax
1813428d7: 8b 0d 23 e7 01 00           	movl	0x1e723(%rip), %ecx     # 0x181361000
1813428dd: 48 8b c7                    	movq	%rdi, %rax
1813428e0: 48 2b c1                    	subq	%rcx, %rax
1813428e3: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
1813428e8: 48 05 90 fd 47 00           	addq	$0x47fd90, %rax         # imm = 0x47FD90
1813428ee: 48 8b ce                    	movq	%rsi, %rcx
1813428f1: ff d0                       	callq	*%rax
1813428f3: 8b 0d 07 e7 01 00           	movl	0x1e707(%rip), %ecx     # 0x181361000
1813428f9: 4c 8b c7                    	movq	%rdi, %r8
1813428fc: 4c 2b c1                    	subq	%rcx, %r8
1813428ff: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181342904: 49 81 c0 50 fb 47 00        	addq	$0x47fb50, %r8          # imm = 0x47FB50
18134290b: 48 8b ce                    	movq	%rsi, %rcx
18134290e: 48 8b d8                    	movq	%rax, %rbx
181342911: 41 ff d0                    	callq	*%r8
181342914: 48 8d 8b 00 00 ff ff        	leaq	-0x10000(%rbx), %rcx
18134291b: 48 3b cd                    	cmpq	%rbp, %rcx
18134291e: 0f 87 a5 01 00 00           	ja	0x181342ac9 <.helpTxt+0x4ac9>
181342924: 4c 8b 9b a0 00 00 00        	movq	0xa0(%rbx), %r11
18134292b: 41 8b 16                    	movl	(%r14), %edx
18134292e: 49 8b cb                    	movq	%r11, %rcx
181342931: e8 da f8 ff ff              	callq	0x181342210 <.helpTxt+0x4210>
181342936: 49 3b c6                    	cmpq	%r14, %rax
181342939: 0f 85 6c 01 00 00           	jne	0x181342aab <.helpTxt+0x4aab>
18134293f: 41 8b 17                    	movl	(%r15), %edx
181342942: 49 8b cb                    	movq	%r11, %rcx
181342945: e8 c6 f8 ff ff              	callq	0x181342210 <.helpTxt+0x4210>
18134294a: 49 3b c7                    	cmpq	%r15, %rax
18134294d: 0f 85 58 01 00 00           	jne	0x181342aab <.helpTxt+0x4aab>
181342953: 4c 89 64 24 60              	movq	%r12, 0x60(%rsp)
181342958: 49 8b cf                    	movq	%r15, %rcx
18134295b: 4c 89 6c 24 30              	movq	%r13, 0x30(%rsp)
181342960: 33 db                       	xorl	%ebx, %ebx
181342962: 49 bd 07 3a 6d a0 d3 06 3a 6d       	movabsq	$0x6d3a06d3a06d3a07, %r13 # imm = 0x6D3A06D3A06D3A07
18134296c: 49 bc ff ff fe ff ff 7f 00 00       	movabsq	$0x7ffffffeffff, %r12 # imm = 0x7FFFFFFEFFFF
181342976: 49 3b ce                    	cmpq	%r14, %rcx
181342979: 0f 84 0e 01 00 00           	je	0x181342a8d <.helpTxt+0x4a8d>
18134297f: 44 8b 91 d4 01 00 00        	movl	0x1d4(%rcx), %r10d
181342986: 45 85 d2                    	testl	%r10d, %r10d
181342989: 78 6a                       	js	0x1813429f5 <.helpTxt+0x49f5>
18134298b: 49 8d 83 00 00 ff ff        	leaq	-0x10000(%r11), %rax
181342992: 48 3b c5                    	cmpq	%rbp, %rax
181342995: 77 5e                       	ja	0x1813429f5 <.helpTxt+0x49f5>
181342997: 49 8b 4b 68                 	movq	0x68(%r11), %rcx
18134299b: 4d 8b 43 70                 	movq	0x70(%r11), %r8
18134299f: 48 81 f9 00 00 01 00        	cmpq	$0x10000, %rcx          # imm = 0x10000
1813429a6: 72 4d                       	jb	0x1813429f5 <.helpTxt+0x49f5>
1813429a8: 49 3b cc                    	cmpq	%r12, %rcx
1813429ab: 77 48                       	ja	0x1813429f5 <.helpTxt+0x49f5>
1813429ad: 4c 3b c1                    	cmpq	%rcx, %r8
1813429b0: 72 43                       	jb	0x1813429f5 <.helpTxt+0x49f5>
1813429b2: 4d 8b c8                    	movq	%r8, %r9
1813429b5: 4c 2b c9                    	subq	%rcx, %r9
1813429b8: 49 81 f9 00 80 25 00        	cmpq	$0x258000, %r9          # imm = 0x258000
1813429bf: 77 34                       	ja	0x1813429f5 <.helpTxt+0x49f5>
1813429c1: 49 8b c5                    	movq	%r13, %rax
1813429c4: 49 f7 e1                    	mulq	%r9
1813429c7: 48 c1 ea 08                 	shrq	$0x8, %rdx
1813429cb: 48 69 c2 58 02 00 00        	imulq	$0x258, %rdx, %rax      # imm = 0x258
1813429d2: 4c 3b c8                    	cmpq	%rax, %r9
1813429d5: 75 1e                       	jne	0x1813429f5 <.helpTxt+0x49f5>
1813429d7: 49 3b c8                    	cmpq	%r8, %rcx
1813429da: 73 19                       	jae	0x1813429f5 <.helpTxt+0x49f5>
1813429dc: 0f 1f 40 00                 	nopl	(%rax)
1813429e0: 44 39 11                    	cmpl	%r10d, (%rcx)
1813429e3: 0f 84 8d 00 00 00           	je	0x181342a76 <.helpTxt+0x4a76>
1813429e9: 48 81 c1 58 02 00 00        	addq	$0x258, %rcx            # imm = 0x258
1813429f0: 49 3b c8                    	cmpq	%r8, %rcx
1813429f3: 72 eb                       	jb	0x1813429e0 <.helpTxt+0x49e0>
1813429f5: 8b 0d 05 e6 01 00           	movl	0x1e605(%rip), %ecx     # 0x181361000
1813429fb: 48 8b c7                    	movq	%rdi, %rax
1813429fe: 48 2b c1                    	subq	%rcx, %rax
181342a01: ba 03 00 00 00              	movl	$0x3, %edx
181342a06: 48 05 f0 fb 47 00           	addq	$0x47fbf0, %rax         # imm = 0x47FBF0
181342a0c: 48 8b ce                    	movq	%rsi, %rcx
181342a0f: ff d0                       	callq	*%rax
181342a11: 41 8b 0f                    	movl	(%r15), %ecx
181342a14: 85 c0                       	testl	%eax, %eax
181342a16: 41 89 8e d4 01 00 00        	movl	%ecx, 0x1d4(%r14)
181342a1d: b8 ff ff ff ff              	movl	$0xffffffff, %eax       # imm = 0xFFFFFFFF
181342a22: b9 00 00 00 80              	movl	$0x80000000, %ecx       # imm = 0x80000000
181342a27: ba 01 00 00 00              	movl	$0x1, %edx
181342a2c: 0f 45 c8                    	cmovnel	%eax, %ecx
181342a2f: 41 89 8e d8 01 00 00        	movl	%ecx, 0x1d8(%r14)
181342a36: 8b 0d c4 e5 01 00           	movl	0x1e5c4(%rip), %ecx     # 0x181361000
181342a3c: 48 2b f9                    	subq	%rcx, %rdi
181342a3f: 48 8b ce                    	movq	%rsi, %rcx
181342a42: 4c 8d 87 10 f6 47 00        	leaq	0x47f610(%rdi), %r8
181342a49: 41 ff d0                    	callq	*%r8
181342a4c: b8 01 00 00 00              	movl	$0x1, %eax
181342a51: 4c 8b 6c 24 30              	movq	0x30(%rsp), %r13
181342a56: 4c 8b 64 24 60              	movq	0x60(%rsp), %r12
181342a5b: 4c 8b 74 24 28              	movq	0x28(%rsp), %r14
181342a60: 48 8b 6c 24 58              	movq	0x58(%rsp), %rbp
181342a65: 48 8b 5c 24 50              	movq	0x50(%rsp), %rbx
181342a6a: 4c 8b 7c 24 20              	movq	0x20(%rsp), %r15
181342a6f: 48 83 c4 38                 	addq	$0x38, %rsp
181342a73: 5f                          	popq	%rdi
181342a74: 5e                          	popq	%rsi
181342a75: c3                          	retq
181342a76: 48 85 c9                    	testq	%rcx, %rcx
181342a79: 0f 84 76 ff ff ff           	je	0x1813429f5 <.helpTxt+0x49f5>
181342a7f: ff c3                       	incl	%ebx
181342a81: 81 fb 00 10 00 00           	cmpl	$0x1000, %ebx           # imm = 0x1000
181342a87: 0f 82 e9 fe ff ff           	jb	0x181342976 <.helpTxt+0x4976>
181342a8d: 8b 05 6d e5 01 00           	movl	0x1e56d(%rip), %eax     # 0x181361000
181342a93: 48 8d 15 c6 c8 01 00        	leaq	0x1c8c6(%rip), %rdx     # 0x18135f360
181342a9a: 48 2b f8                    	subq	%rax, %rdi
181342a9d: 48 8b ce                    	movq	%rsi, %rcx
181342aa0: 48 8d 87 10 4c 48 00        	leaq	0x484c10(%rdi), %rax
181342aa7: ff d0                       	callq	*%rax
181342aa9: eb a6                       	jmp	0x181342a51 <.helpTxt+0x4a51>
181342aab: 8b 05 4f e5 01 00           	movl	0x1e54f(%rip), %eax     # 0x181361000
181342ab1: 48 8d 15 70 c8 01 00        	leaq	0x1c870(%rip), %rdx     # 0x18135f328
181342ab8: 48 2b f8                    	subq	%rax, %rdi
181342abb: 48 8b ce                    	movq	%rsi, %rcx
181342abe: 48 8d 87 10 4c 48 00        	leaq	0x484c10(%rdi), %rax
181342ac5: ff d0                       	callq	*%rax
181342ac7: eb 92                       	jmp	0x181342a5b <.helpTxt+0x4a5b>
181342ac9: 8b 05 31 e5 01 00           	movl	0x1e531(%rip), %eax     # 0x181361000
181342acf: 48 8d 15 3a c2 01 00        	leaq	0x1c23a(%rip), %rdx     # 0x18135ed10
181342ad6: 48 2b f8                    	subq	%rax, %rdi
181342ad9: 48 8b ce                    	movq	%rsi, %rcx
181342adc: 48 8d 87 10 4c 48 00        	leaq	0x484c10(%rdi), %rax
181342ae3: ff d0                       	callq	*%rax
181342ae5: e9 71 ff ff ff              	jmp	0x181342a5b <.helpTxt+0x4a5b>
181342aea: 8b 05 10 e5 01 00           	movl	0x1e510(%rip), %eax     # 0x181361000
181342af0: 48 8d 15 d9 c7 01 00        	leaq	0x1c7d9(%rip), %rdx     # 0x18135f2d0
181342af7: 48 2b f8                    	subq	%rax, %rdi
181342afa: 48 8b ce                    	movq	%rsi, %rcx
181342afd: 48 8d 87 10 4c 48 00        	leaq	0x484c10(%rdi), %rax
181342b04: ff d0                       	callq	*%rax
181342b06: e9 50 ff ff ff              	jmp	0x181342a5b <.helpTxt+0x4a5b>
181342b0b: cc                          	int3
181342b0c: cc                          	int3
181342b0d: cc                          	int3
181342b0e: cc                          	int3
181342b0f: cc                          	int3
181342b10: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
181342b15: e9 7b 52 d5 fe              	jmp	0x180097d95 <sscanf_s+0xd55>
181342b1a: c0 48 8b 41                 	rorb	$0x41, -0x75(%rax)
181342b1e: 10 41 02                    	adcb	%al, 0x2(%rcx)
181342b21: c0 4c 8b 41 08              	rorb	$0x8, 0x41(%rbx,%rcx,4)
181342b26: 44 02 c0                    	addb	%al, %r8b
181342b29: 48 8b 01                    	movq	(%rcx), %rax
181342b2c: 41 02 c0                    	addb	%r8b, %al
181342b2f: 32 c2                       	xorb	%dl, %al
181342b31: c3                          	retq
181342b32: cc                          	int3
181342b33: cc                          	int3
181342b34: cc                          	int3
181342b35: cc                          	int3
181342b36: cc                          	int3
181342b37: cc                          	int3
181342b38: cc                          	int3
181342b39: cc                          	int3
181342b3a: cc                          	int3
181342b3b: cc                          	int3
181342b3c: cc                          	int3
181342b3d: cc                          	int3
181342b3e: cc                          	int3
181342b3f: cc                          	int3
181342b40: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
181342b45: 57                          	pushq	%rdi
181342b46: 48 83 ec 20                 	subq	$0x20, %rsp
181342b4a: 48 8b f9                    	movq	%rcx, %rdi
181342b4d: 48 8d 82 00 00 ff ff        	leaq	-0x10000(%rdx), %rax
181342b54: 48 b9 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rcx # imm = 0x7FFFFFFDFFFF
181342b5e: 4c 8b da                    	movq	%rdx, %r11
181342b61: 48 3b c1                    	cmpq	%rcx, %rax
181342b64: 77 70                       	ja	0x181342bd6 <.helpTxt+0x4bd6>
181342b66: 80 ba d1 01 00 00 00        	cmpb	$0x0, 0x1d1(%rdx)
181342b6d: 74 67                       	je	0x181342bd6 <.helpTxt+0x4bd6>
181342b6f: 81 ba d8 01 00 00 00 00 00 80       	cmpl	$0x80000000, 0x1d8(%rdx) # imm = 0x80000000
181342b79: 75 46                       	jne	0x181342bc1 <.helpTxt+0x4bc1>
181342b7b: 8b 92 d4 01 00 00           	movl	0x1d4(%rdx), %edx
181342b81: 85 d2                       	testl	%edx, %edx
181342b83: 78 3c                       	js	0x181342bc1 <.helpTxt+0x4bc1>
181342b85: 48 8b cf                    	movq	%rdi, %rcx
181342b88: e8 83 f6 ff ff              	callq	0x181342210 <.helpTxt+0x4210>
181342b8d: 48 8b d8                    	movq	%rax, %rbx
181342b90: 48 85 c0                    	testq	%rax, %rax
181342b93: 74 41                       	je	0x181342bd6 <.helpTxt+0x4bd6>
181342b95: 49 3b c3                    	cmpq	%r11, %rax
181342b98: 74 3c                       	je	0x181342bd6 <.helpTxt+0x4bd6>
181342b9a: 83 78 04 00                 	cmpl	$0x0, 0x4(%rax)
181342b9e: 75 21                       	jne	0x181342bc1 <.helpTxt+0x4bc1>
181342ba0: 48 8b d0                    	movq	%rax, %rdx
181342ba3: 48 8b cf                    	movq	%rdi, %rcx
181342ba6: e8 95 ff ff ff              	callq	0x181342b40 <.helpTxt+0x4b40>
181342bab: 84 c0                       	testb	%al, %al
181342bad: 74 27                       	je	0x181342bd6 <.helpTxt+0x4bd6>
181342baf: 80 7b 68 00                 	cmpb	$0x0, 0x68(%rbx)
181342bb3: 0f 94 c0                    	sete	%al
181342bb6: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
181342bbb: 48 83 c4 20                 	addq	$0x20, %rsp
181342bbf: 5f                          	popq	%rdi
181342bc0: c3                          	retq
181342bc1: 49 8b d3                    	movq	%r11, %rdx
181342bc4: 48 8b cf                    	movq	%rdi, %rcx
181342bc7: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
181342bcc: 48 83 c4 20                 	addq	$0x20, %rsp
181342bd0: 5f                          	popq	%rdi
181342bd1: e9 3a ff ff ff              	jmp	0x181342b10 <.helpTxt+0x4b10>
181342bd6: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
181342bdb: 32 c0                       	xorb	%al, %al
181342bdd: 48 83 c4 20                 	addq	$0x20, %rsp
181342be1: 5f                          	popq	%rdi
181342be2: c3                          	retq
181342be3: cc                          	int3
181342be4: cc                          	int3
181342be5: cc                          	int3
181342be6: cc                          	int3
181342be7: cc                          	int3
181342be8: cc                          	int3
181342be9: cc                          	int3
181342bea: cc                          	int3
181342beb: cc                          	int3
181342bec: cc                          	int3
181342bed: cc                          	int3
181342bee: cc                          	int3
181342bef: cc                          	int3
181342bf0: 40 53                       	pushq	%rbx
181342bf2: 55                          	pushq	%rbp
181342bf3: 57                          	pushq	%rdi
181342bf4: 48 83 ec 20                 	subq	$0x20, %rsp
181342bf8: 48 8b f9                    	movq	%rcx, %rdi
181342bfb: e8 a0 f7 ff ff              	callq	0x1813423a0 <.helpTxt+0x43a0>
181342c00: 48 8d 2d f9 e3 01 00        	leaq	0x1e3f9(%rip), %rbp     # 0x181361000
181342c07: 48 8b d8                    	movq	%rax, %rbx
181342c0a: 48 85 c0                    	testq	%rax, %rax
181342c0d: 48 8b c5                    	movq	%rbp, %rax
181342c10: 75 3d                       	jne	0x181342c4f <.helpTxt+0x4c4f>
181342c12: 8b 15 e8 e3 01 00           	movl	0x1e3e8(%rip), %edx     # 0x181361000
181342c18: 48 8b cf                    	movq	%rdi, %rcx
181342c1b: 48 2b c2                    	subq	%rdx, %rax
181342c1e: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181342c24: ff d0                       	callq	*%rax
181342c26: 8b 05 d4 e3 01 00           	movl	0x1e3d4(%rip), %eax     # 0x181361000
181342c2c: 48 8d 15 45 c4 01 00        	leaq	0x1c445(%rip), %rdx     # 0x18135f078
181342c33: 48 2b e8                    	subq	%rax, %rbp
181342c36: 48 8b cf                    	movq	%rdi, %rcx
181342c39: 48 8d 85 30 f5 47 00        	leaq	0x47f530(%rbp), %rax
181342c40: ff d0                       	callq	*%rax
181342c42: b8 02 00 00 00              	movl	$0x2, %eax
181342c47: 48 83 c4 20                 	addq	$0x20, %rsp
181342c4b: 5f                          	popq	%rdi
181342c4c: 5d                          	popq	%rbp
181342c4d: 5b                          	popq	%rbx
181342c4e: c3                          	retq
181342c4f: 8b 0d ab e3 01 00           	movl	0x1e3ab(%rip), %ecx     # 0x181361000
181342c55: ba 02 00 00 00              	movl	$0x2, %edx
181342c5a: 48 2b c1                    	subq	%rcx, %rax
181342c5d: 48 8b cf                    	movq	%rdi, %rcx
181342c60: 48 05 40 e1 47 00           	addq	$0x47e140, %rax         # imm = 0x47E140
181342c66: ff d0                       	callq	*%rax
181342c68: 66 0f 2f 05 28 ca 01 00     	comisd	0x1ca28(%rip), %xmm0    # 0x18135f698
181342c70: 0f 82 04 02 00 00           	jb	0x181342e7a <.helpTxt+0x4e7a>
181342c76: 8b 43 04                    	movl	0x4(%rbx), %eax
181342c79: 0f 57 c9                    	xorps	%xmm1, %xmm1
181342c7c: f2 48 0f 2a c8              	cvtsi2sd	%rax, %xmm1
181342c81: 66 0f 2f c8                 	comisd	%xmm0, %xmm1
181342c85: 0f 82 ef 01 00 00           	jb	0x181342e7a <.helpTxt+0x4e7a>
181342c8b: f2 0f 2c c0                 	cvttsd2si	%xmm0, %eax
181342c8f: 66 0f 6e c8                 	movd	%eax, %xmm1
181342c93: f3 0f e6 c9                 	cvtdq2pd	%xmm1, %xmm1
181342c97: 66 0f 2e c1                 	ucomisd	%xmm1, %xmm0
181342c9b: 0f 8a d9 01 00 00           	jp	0x181342e7a <.helpTxt+0x4e7a>
181342ca1: 0f 85 d3 01 00 00           	jne	0x181342e7a <.helpTxt+0x4e7a>
181342ca7: 8b 0d 53 e3 01 00           	movl	0x1e353(%rip), %ecx     # 0x181361000
181342cad: ba 03 00 00 00              	movl	$0x3, %edx
181342cb2: 4c 89 74 24 48              	movq	%r14, 0x48(%rsp)
181342cb7: 4c 89 7c 24 50              	movq	%r15, 0x50(%rsp)
181342cbc: f2 4c 0f 2c f8              	cvttsd2si	%xmm0, %r15
181342cc1: 48 89 74 24 40              	movq	%rsi, 0x40(%rsp)
181342cc6: 41 ff cf                    	decl	%r15d
181342cc9: 41 8b c7                    	movl	%r15d, %eax
181342ccc: 4c 69 f0 28 01 00 00        	imulq	$0x128, %rax, %r14      # imm = 0x128
181342cd3: 48 8b c5                    	movq	%rbp, %rax
181342cd6: 48 2b c1                    	subq	%rcx, %rax
181342cd9: 4c 03 f3                    	addq	%rbx, %r14
181342cdc: 48 05 00 39 05 00           	addq	$0x53900, %rax          # imm = 0x53900
181342ce2: 48 8b cf                    	movq	%rdi, %rcx
181342ce5: ff d0                       	callq	*%rax
181342ce7: 4c 8b d8                    	movq	%rax, %r11
181342cea: 48 8d 88 00 00 ff ff        	leaq	-0x10000(%rax), %rcx
181342cf1: 48 b8 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rax # imm = 0x7FFFFFFDFFFF
181342cfb: 48 3b c8                    	cmpq	%rax, %rcx
181342cfe: 0f 87 6a 01 00 00           	ja	0x181342e6e <.helpTxt+0x4e6e>
181342d04: 41 8b 33                    	movl	(%r11), %esi
181342d07: 48 8b cb                    	movq	%rbx, %rcx
181342d0a: 8b d6                       	movl	%esi, %edx
181342d0c: e8 df f7 ff ff              	callq	0x1813424f0 <.helpTxt+0x44f0>
181342d11: 49 3b c3                    	cmpq	%r11, %rax
181342d14: 0f 85 54 01 00 00           	jne	0x181342e6e <.helpTxt+0x4e6e>
181342d1a: 45 8b 4e 20                 	movl	0x20(%r14), %r9d
181342d1e: 41 3b f1                    	cmpl	%r9d, %esi
181342d21: 75 26                       	jne	0x181342d49 <.helpTxt+0x4d49>
181342d23: 48 8d 15 6e c4 01 00        	leaq	0x1c46e(%rip), %rdx     # 0x18135f198
181342d2a: 48 8b cf                    	movq	%rdi, %rcx
181342d2d: e8 6e f5 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
181342d32: 48 8b 74 24 40              	movq	0x40(%rsp), %rsi
181342d37: 4c 8b 74 24 48              	movq	0x48(%rsp), %r14
181342d3c: 4c 8b 7c 24 50              	movq	0x50(%rsp), %r15
181342d41: 48 83 c4 20                 	addq	$0x20, %rsp
181342d45: 5f                          	popq	%rdi
181342d46: 5d                          	popq	%rbp
181342d47: 5b                          	popq	%rbx
181342d48: c3                          	retq
181342d49: 45 33 d2                    	xorl	%r10d, %r10d
181342d4c: 0f 1f 40 00                 	nopl	(%rax)
181342d50: 44 3b ce                    	cmpl	%esi, %r9d
181342d53: 0f 84 09 01 00 00           	je	0x181342e62 <.helpTxt+0x4e62>
181342d59: 41 8b c1                    	movl	%r9d, %eax
181342d5c: 25 ff 03 00 00              	andl	$0x3ff, %eax            # imm = 0x3FF
181342d61: 33 d2                       	xorl	%edx, %edx
181342d63: 8b 8c c3 20 4a 00 00        	movl	0x4a20(%rbx,%rax,8), %ecx
181342d6a: 41 3b c9                    	cmpl	%r9d, %ecx
181342d6d: 74 2e                       	je	0x181342d9d <.helpTxt+0x4d9d>
181342d6f: 83 f9 ff                    	cmpl	$-0x1, %ecx
181342d72: 74 11                       	je	0x181342d85 <.helpTxt+0x4d85>
181342d74: ff c2                       	incl	%edx
181342d76: ff c0                       	incl	%eax
181342d78: 25 ff 03 00 00              	andl	$0x3ff, %eax            # imm = 0x3FF
181342d7d: 81 fa 00 04 00 00           	cmpl	$0x400, %edx            # imm = 0x400
181342d83: 72 de                       	jb	0x181342d63 <.helpTxt+0x4d63>
181342d85: 8b d6                       	movl	%esi, %edx
181342d87: 48 8b cb                    	movq	%rbx, %rcx
181342d8a: e8 11 f7 ff ff              	callq	0x1813424a0 <.helpTxt+0x44a0>
181342d8f: 83 f8 ff                    	cmpl	$-0x1, %eax
181342d92: 74 3e                       	je	0x181342dd2 <.helpTxt+0x4dd2>
181342d94: 48 8d 15 55 c4 01 00        	leaq	0x1c455(%rip), %rdx     # 0x18135f1f0
181342d9b: eb 8d                       	jmp	0x181342d2a <.helpTxt+0x4d2a>
181342d9d: 8b 84 c3 24 4a 00 00        	movl	0x4a24(%rbx,%rax,8), %eax
181342da4: 83 f8 ff                    	cmpl	$-0x1, %eax
181342da7: 74 dc                       	je	0x181342d85 <.helpTxt+0x4d85>
181342da9: 48 69 c8 28 01 00 00        	imulq	$0x128, %rax, %rcx      # imm = 0x128
181342db0: 44 8b 4c 19 20              	movl	0x20(%rcx,%rbx), %r9d
181342db5: 41 83 fa 3f                 	cmpl	$0x3f, %r10d
181342db9: 74 0b                       	je	0x181342dc6 <.helpTxt+0x4dc6>
181342dbb: 41 ff c2                    	incl	%r10d
181342dbe: 41 83 fa 40                 	cmpl	$0x40, %r10d
181342dc2: 72 8c                       	jb	0x181342d50 <.helpTxt+0x4d50>
181342dc4: eb bf                       	jmp	0x181342d85 <.helpTxt+0x4d85>
181342dc6: 48 8d 15 03 c4 01 00        	leaq	0x1c403(%rip), %rdx     # 0x18135f1d0
181342dcd: e9 58 ff ff ff              	jmp	0x181342d2a <.helpTxt+0x4d2a>
181342dd2: 41 83 7e 24 40              	cmpl	$0x40, 0x24(%r14)
181342dd7: 73 7d                       	jae	0x181342e56 <.helpTxt+0x4e56>
181342dd9: 81 7b 08 00 02 00 00        	cmpl	$0x200, 0x8(%rbx)       # imm = 0x200
181342de0: 73 74                       	jae	0x181342e56 <.helpTxt+0x4e56>
181342de2: 8b ce                       	movl	%esi, %ecx
181342de4: 81 e1 ff 03 00 00           	andl	$0x3ff, %ecx            # imm = 0x3FF
181342dea: 83 bc cb 20 4a 00 00 ff     	cmpl	$-0x1, 0x4a20(%rbx,%rcx,8)
181342df2: 74 1e                       	je	0x181342e12 <.helpTxt+0x4e12>
181342df4: 0f 1f 40 00                 	nopl	(%rax)
181342df8: 0f 1f 84 00 00 00 00 00     	nopl	(%rax,%rax)
181342e00: ff c1                       	incl	%ecx
181342e02: 81 e1 ff 03 00 00           	andl	$0x3ff, %ecx            # imm = 0x3FF
181342e08: 83 bc cb 20 4a 00 00 ff     	cmpl	$-0x1, 0x4a20(%rbx,%rcx,8)
181342e10: 75 ee                       	jne	0x181342e00 <.helpTxt+0x4e00>
181342e12: 89 b4 cb 20 4a 00 00        	movl	%esi, 0x4a20(%rbx,%rcx,8)
181342e19: ba 01 00 00 00              	movl	$0x1, %edx
181342e1e: 44 89 bc cb 24 4a 00 00     	movl	%r15d, 0x4a24(%rbx,%rcx,8)
181342e26: 48 8b cf                    	movq	%rdi, %rcx
181342e29: 41 8b 46 24                 	movl	0x24(%r14), %eax
181342e2d: 41 89 74 86 28              	movl	%esi, 0x28(%r14,%rax,4)
181342e32: 41 ff 46 24                 	incl	0x24(%r14)
181342e36: ff 43 08                    	incl	0x8(%rbx)
181342e39: 8b 05 c1 e1 01 00           	movl	0x1e1c1(%rip), %eax     # 0x181361000
181342e3f: 48 2b e8                    	subq	%rax, %rbp
181342e42: 4c 8d 85 70 f2 47 00        	leaq	0x47f270(%rbp), %r8
181342e49: 41 ff d0                    	callq	*%r8
181342e4c: b8 01 00 00 00              	movl	$0x1, %eax
181342e51: e9 dc fe ff ff              	jmp	0x181342d32 <.helpTxt+0x4d32>
181342e56: 48 8d 15 bb c3 01 00        	leaq	0x1c3bb(%rip), %rdx     # 0x18135f218
181342e5d: e9 c8 fe ff ff              	jmp	0x181342d2a <.helpTxt+0x4d2a>
181342e62: 48 8d 15 4f c3 01 00        	leaq	0x1c34f(%rip), %rdx     # 0x18135f1b8
181342e69: e9 bc fe ff ff              	jmp	0x181342d2a <.helpTxt+0x4d2a>
181342e6e: 48 8d 15 fb c2 01 00        	leaq	0x1c2fb(%rip), %rdx     # 0x18135f170
181342e75: e9 b0 fe ff ff              	jmp	0x181342d2a <.helpTxt+0x4d2a>
181342e7a: 8b 0d 80 e1 01 00           	movl	0x1e180(%rip), %ecx     # 0x181361000
181342e80: 48 8b c5                    	movq	%rbp, %rax
181342e83: 48 2b c1                    	subq	%rcx, %rax
181342e86: 48 8b cf                    	movq	%rdi, %rcx
181342e89: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181342e8f: ff d0                       	callq	*%rax
181342e91: 8b 05 69 e1 01 00           	movl	0x1e169(%rip), %eax     # 0x181361000
181342e97: 48 8d 15 ba c2 01 00        	leaq	0x1c2ba(%rip), %rdx     # 0x18135f158
181342e9e: 48 2b e8                    	subq	%rax, %rbp
181342ea1: 48 8b cf                    	movq	%rdi, %rcx
181342ea4: 48 8d 85 30 f5 47 00        	leaq	0x47f530(%rbp), %rax
181342eab: ff d0                       	callq	*%rax
181342ead: b8 02 00 00 00              	movl	$0x2, %eax
181342eb2: 48 83 c4 20                 	addq	$0x20, %rsp
181342eb6: 5f                          	popq	%rdi
181342eb7: 5d                          	popq	%rbp
181342eb8: 5b                          	popq	%rbx
181342eb9: c3                          	retq
181342eba: cc                          	int3
181342ebb: cc                          	int3
181342ebc: cc                          	int3
181342ebd: cc                          	int3
181342ebe: cc                          	int3
181342ebf: cc                          	int3
181342ec0: 40 53                       	pushq	%rbx
181342ec2: 55                          	pushq	%rbp
181342ec3: 56                          	pushq	%rsi
181342ec4: 48 83 ec 60                 	subq	$0x60, %rsp
181342ec8: 48 8b e9                    	movq	%rcx, %rbp
181342ecb: e8 d0 f4 ff ff              	callq	0x1813423a0 <.helpTxt+0x43a0>
181342ed0: 48 8d 35 29 e1 01 00        	leaq	0x1e129(%rip), %rsi     # 0x181361000
181342ed7: 48 8b d8                    	movq	%rax, %rbx
181342eda: 48 85 c0                    	testq	%rax, %rax
181342edd: 48 8b c6                    	movq	%rsi, %rax
181342ee0: 75 3d                       	jne	0x181342f1f <.helpTxt+0x4f1f>
181342ee2: 8b 15 18 e1 01 00           	movl	0x1e118(%rip), %edx     # 0x181361000
181342ee8: 48 8b cd                    	movq	%rbp, %rcx
181342eeb: 48 2b c2                    	subq	%rdx, %rax
181342eee: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181342ef4: ff d0                       	callq	*%rax
181342ef6: 8b 05 04 e1 01 00           	movl	0x1e104(%rip), %eax     # 0x181361000
181342efc: 48 8d 15 75 c1 01 00        	leaq	0x1c175(%rip), %rdx     # 0x18135f078
181342f03: 48 2b f0                    	subq	%rax, %rsi
181342f06: 48 8b cd                    	movq	%rbp, %rcx
181342f09: 48 8d 86 30 f5 47 00        	leaq	0x47f530(%rsi), %rax
181342f10: ff d0                       	callq	*%rax
181342f12: b8 02 00 00 00              	movl	$0x2, %eax
181342f17: 48 83 c4 60                 	addq	$0x60, %rsp
181342f1b: 5e                          	popq	%rsi
181342f1c: 5d                          	popq	%rbp
181342f1d: 5b                          	popq	%rbx
181342f1e: c3                          	retq
181342f1f: 8b 0d db e0 01 00           	movl	0x1e0db(%rip), %ecx     # 0x181361000
181342f25: ba 02 00 00 00              	movl	$0x2, %edx
181342f2a: 48 2b c1                    	subq	%rcx, %rax
181342f2d: 4c 89 74 24 48              	movq	%r14, 0x48(%rsp)
181342f32: 48 05 00 39 05 00           	addq	$0x53900, %rax          # imm = 0x53900
181342f38: 48 8b cd                    	movq	%rbp, %rcx
181342f3b: ff d0                       	callq	*%rax
181342f3d: 4c 8b d8                    	movq	%rax, %r11
181342f40: 48 8d 88 00 00 ff ff        	leaq	-0x10000(%rax), %rcx
181342f47: 48 b8 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rax # imm = 0x7FFFFFFDFFFF
181342f51: 48 3b c8                    	cmpq	%rax, %rcx
181342f54: 0f 87 34 05 00 00           	ja	0x18134348e <.helpTxt+0x548e>
181342f5a: 41 83 7b 04 0d              	cmpl	$0xd, 0x4(%r11)
181342f5f: 0f 87 29 05 00 00           	ja	0x18134348e <.helpTxt+0x548e>
181342f65: 48 8b 4b 10                 	movq	0x10(%rbx), %rcx
181342f69: 45 8b 33                    	movl	(%r11), %r14d
181342f6c: 4c 8b 41 68                 	movq	0x68(%rcx), %r8
181342f70: 4c 8b 49 70                 	movq	0x70(%rcx), %r9
181342f74: 49 81 f8 00 00 01 00        	cmpq	$0x10000, %r8           # imm = 0x10000
181342f7b: 72 56                       	jb	0x181342fd3 <.helpTxt+0x4fd3>
181342f7d: 48 b8 ff ff fe ff ff 7f 00 00       	movabsq	$0x7ffffffeffff, %rax # imm = 0x7FFFFFFEFFFF
181342f87: 4c 3b c0                    	cmpq	%rax, %r8
181342f8a: 77 47                       	ja	0x181342fd3 <.helpTxt+0x4fd3>
181342f8c: 4d 3b c8                    	cmpq	%r8, %r9
181342f8f: 72 42                       	jb	0x181342fd3 <.helpTxt+0x4fd3>
181342f91: 49 8b c9                    	movq	%r9, %rcx
181342f94: 49 2b c8                    	subq	%r8, %rcx
181342f97: 48 81 f9 00 80 25 00        	cmpq	$0x258000, %rcx         # imm = 0x258000
181342f9e: 77 33                       	ja	0x181342fd3 <.helpTxt+0x4fd3>
181342fa0: 48 b8 07 3a 6d a0 d3 06 3a 6d       	movabsq	$0x6d3a06d3a06d3a07, %rax # imm = 0x6D3A06D3A06D3A07
181342faa: 48 f7 e1                    	mulq	%rcx
181342fad: 48 c1 ea 08                 	shrq	$0x8, %rdx
181342fb1: 48 69 c2 58 02 00 00        	imulq	$0x258, %rdx, %rax      # imm = 0x258
181342fb8: 48 3b c8                    	cmpq	%rax, %rcx
181342fbb: 75 16                       	jne	0x181342fd3 <.helpTxt+0x4fd3>
181342fbd: 4d 3b c1                    	cmpq	%r9, %r8
181342fc0: 73 11                       	jae	0x181342fd3 <.helpTxt+0x4fd3>
181342fc2: 45 39 30                    	cmpl	%r14d, (%r8)
181342fc5: 74 0f                       	je	0x181342fd6 <.helpTxt+0x4fd6>
181342fc7: 49 81 c0 58 02 00 00        	addq	$0x258, %r8             # imm = 0x258
181342fce: 4d 3b c1                    	cmpq	%r9, %r8
181342fd1: 72 ef                       	jb	0x181342fc2 <.helpTxt+0x4fc2>
181342fd3: 45 33 c0                    	xorl	%r8d, %r8d
181342fd6: 4d 3b c3                    	cmpq	%r11, %r8
181342fd9: 0f 85 af 04 00 00           	jne	0x18134348e <.helpTxt+0x548e>
181342fdf: 48 89 bc 24 80 00 00 00     	movq	%rdi, 0x80(%rsp)
181342fe7: 33 ff                       	xorl	%edi, %edi
181342fe9: 4c 89 7c 24 40              	movq	%r15, 0x40(%rsp)
181342fee: 44 8b 7b 04                 	movl	0x4(%rbx), %r15d
181342ff2: 45 85 ff                    	testl	%r15d, %r15d
181342ff5: 74 20                       	je	0x181343017 <.helpTxt+0x5017>
181342ff7: 66 0f 1f 84 00 00 00 00 00  	nopw	(%rax,%rax)
181343000: 8b c7                       	movl	%edi, %eax
181343002: 48 69 c8 28 01 00 00        	imulq	$0x128, %rax, %rcx      # imm = 0x128
181343009: 44 39 74 19 20              	cmpl	%r14d, 0x20(%rcx,%rbx)
18134300e: 74 21                       	je	0x181343031 <.helpTxt+0x5031>
181343010: ff c7                       	incl	%edi
181343012: 41 3b ff                    	cmpl	%r15d, %edi
181343015: 72 e9                       	jb	0x181343000 <.helpTxt+0x5000>
181343017: 41 83 ff 40                 	cmpl	$0x40, %r15d
18134301b: 72 4d                       	jb	0x18134306a <.helpTxt+0x506a>
18134301d: 48 8d 15 94 c0 01 00        	leaq	0x1c094(%rip), %rdx     # 0x18135f0b8
181343024: 48 8b cd                    	movq	%rbp, %rcx
181343027: e8 74 f2 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
18134302c: e9 b2 03 00 00              	jmp	0x1813433e3 <.helpTxt+0x53e3>
181343031: 83 ff ff                    	cmpl	$-0x1, %edi
181343034: 74 e1                       	je	0x181343017 <.helpTxt+0x5017>
181343036: 8b 0d c4 df 01 00           	movl	0x1dfc4(%rip), %ecx     # 0x181361000
18134303c: 48 8b c6                    	movq	%rsi, %rax
18134303f: 48 2b c1                    	subq	%rcx, %rax
181343042: 48 8b cd                    	movq	%rbp, %rcx
181343045: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18134304b: ff d0                       	callq	*%rax
18134304d: 8b 05 ad df 01 00           	movl	0x1dfad(%rip), %eax     # 0x181361000
181343053: 8d 57 01                    	leal	0x1(%rdi), %edx
181343056: 48 2b f0                    	subq	%rax, %rsi
181343059: 48 8b cd                    	movq	%rbp, %rcx
18134305c: 48 8d 86 d0 f3 47 00        	leaq	0x47f3d0(%rsi), %rax
181343063: ff d0                       	callq	*%rax
181343065: e9 74 03 00 00              	jmp	0x1813433de <.helpTxt+0x53de>
18134306a: 41 8b d6                    	movl	%r14d, %edx
18134306d: 48 8b cb                    	movq	%rbx, %rcx
181343070: 33 ff                       	xorl	%edi, %edi
181343072: e8 29 f4 ff ff              	callq	0x1813424a0 <.helpTxt+0x44a0>
181343077: 83 f8 ff                    	cmpl	$-0x1, %eax
18134307a: 74 5a                       	je	0x1813430d6 <.helpTxt+0x50d6>
18134307c: 0f 1f 40 00                 	nopl	(%rax)
181343080: 8b c0                       	movl	%eax, %eax
181343082: ff c7                       	incl	%edi
181343084: 48 69 c8 28 01 00 00        	imulq	$0x128, %rax, %rcx      # imm = 0x128
18134308b: 44 8b 4c 19 20              	movl	0x20(%rcx,%rbx), %r9d
181343090: 83 ff 08                    	cmpl	$0x8, %edi
181343093: 0f 83 79 03 00 00           	jae	0x181343412 <.helpTxt+0x5412>
181343099: 41 8b c1                    	movl	%r9d, %eax
18134309c: 25 ff 03 00 00              	andl	$0x3ff, %eax            # imm = 0x3FF
1813430a1: 33 c9                       	xorl	%ecx, %ecx
1813430a3: 0f 1f 40 00                 	nopl	(%rax)
1813430a7: 66 0f 1f 84 00 00 00 00 00  	nopw	(%rax,%rax)
1813430b0: 8b 94 c3 20 4a 00 00        	movl	0x4a20(%rbx,%rax,8), %edx
1813430b7: 41 3b d1                    	cmpl	%r9d, %edx
1813430ba: 0f 84 3d 03 00 00           	je	0x1813433fd <.helpTxt+0x53fd>
1813430c0: 83 fa ff                    	cmpl	$-0x1, %edx
1813430c3: 74 11                       	je	0x1813430d6 <.helpTxt+0x50d6>
1813430c5: ff c1                       	incl	%ecx
1813430c7: ff c0                       	incl	%eax
1813430c9: 25 ff 03 00 00              	andl	$0x3ff, %eax            # imm = 0x3FF
1813430ce: 81 f9 00 04 00 00           	cmpl	$0x400, %ecx            # imm = 0x400
1813430d4: 72 da                       	jb	0x1813430b0 <.helpTxt+0x50b0>
1813430d6: 41 b8 c5 9d 1c 81           	movl	$0x811c9dc5, %r8d       # imm = 0x811C9DC5
1813430dc: 41 ba 08 00 00 00           	movl	$0x8, %r10d
1813430e2: 41 8b d2                    	movl	%r10d, %edx
1813430e5: 45 8d 4a 10                 	leal	0x10(%r10), %r9d
1813430e9: 49 03 d3                    	addq	%r11, %rdx
1813430ec: 41 8d 41 08                 	leal	0x8(%r9), %eax
1813430f0: 4a 83 3c 18 0f              	cmpq	$0xf, (%rax,%r11)
1813430f5: 76 03                       	jbe	0x1813430fa <.helpTxt+0x50fa>
1813430f7: 48 8b 12                    	movq	(%rdx), %rdx
1813430fa: 4f 8b 0c 19                 	movq	(%r9,%r11), %r9
1813430fe: 49 81 f9 00 10 00 00        	cmpq	$0x1000, %r9            # imm = 0x1000
181343105: 0f 87 4b 03 00 00           	ja	0x181343456 <.helpTxt+0x5456>
18134310b: 33 c9                       	xorl	%ecx, %ecx
18134310d: 4d 85 c9                    	testq	%r9, %r9
181343110: 74 16                       	je	0x181343128 <.helpTxt+0x5128>
181343112: 0f b6 04 0a                 	movzbl	(%rdx,%rcx), %eax
181343116: 48 ff c1                    	incq	%rcx
181343119: 41 33 c0                    	xorl	%r8d, %eax
18134311c: 44 69 c0 93 01 00 01        	imull	$0x1000193, %eax, %r8d  # imm = 0x1000193
181343123: 49 3b c9                    	cmpq	%r9, %rcx
181343126: 72 ea                       	jb	0x181343112 <.helpTxt+0x5112>
181343128: 41 81 f0 ff 00 00 00        	xorl	$0xff, %r8d
18134312f: 41 83 c2 20                 	addl	$0x20, %r10d
181343133: 45 69 c0 93 01 00 01        	imull	$0x1000193, %r8d, %r8d  # imm = 0x1000193
18134313a: 41 83 fa 48                 	cmpl	$0x48, %r10d
18134313e: 76 a2                       	jbe	0x1813430e2 <.helpTxt+0x50e2>
181343140: 49 69 d7 28 01 00 00        	imulq	$0x128, %r15, %rdx      # imm = 0x128
181343147: 4c 89 64 24 58              	movq	%r12, 0x58(%rsp)
18134314c: 45 33 c9                    	xorl	%r9d, %r9d
18134314f: 48 03 d3                    	addq	%rbx, %rdx
181343152: 41 8b c8                    	movl	%r8d, %ecx
181343155: 83 e1 0f                    	andl	$0xf, %ecx
181343158: 4c 89 6c 24 50              	movq	%r13, 0x50(%rsp)
18134315d: 44 89 72 20                 	movl	%r14d, 0x20(%rdx)
181343161: 48 8d 82 28 01 00 00        	leaq	0x128(%rdx), %rax
181343168: 48 89 44 24 20              	movq	%rax, 0x20(%rsp)
18134316d: c7 42 24 00 00 00 00        	movl	$0x0, 0x24(%rdx)
181343174: c6 00 23                    	movb	$0x23, (%rax)
181343177: c7 82 29 01 00 00 23 67 65 61       	movl	$0x61656723, 0x129(%rdx) # imm = 0x61656723
181343181: 66 c7 82 2d 01 00 00 72 3a  	movw	$0x3a72, 0x12d(%rdx)    # imm = 0x3A72
18134318a: 0f b6 05 97 bf 01 00        	movzbl	0x1bf97(%rip), %eax     # 0x18135f128
181343191: 0f 10 05 80 bf 01 00        	movups	0x1bf80(%rip), %xmm0    # 0x18135f118
181343198: 88 44 24 38                 	movb	%al, 0x38(%rsp)
18134319c: 41 8b c0                    	movl	%r8d, %eax
18134319f: 48 c1 e8 1c                 	shrq	$0x1c, %rax
1813431a3: 0f 11 44 24 28              	movups	%xmm0, 0x28(%rsp)
1813431a8: 0f b6 7c 0c 28              	movzbl	0x28(%rsp,%rcx), %edi
1813431ad: 0f b6 44 04 28              	movzbl	0x28(%rsp,%rax), %eax
1813431b2: 88 82 2f 01 00 00           	movb	%al, 0x12f(%rdx)
1813431b8: 88 84 24 88 00 00 00        	movb	%al, 0x88(%rsp)
1813431bf: 41 8b c0                    	movl	%r8d, %eax
1813431c2: 48 c1 e8 18                 	shrq	$0x18, %rax
1813431c6: 83 e0 0f                    	andl	$0xf, %eax
1813431c9: 0f b6 44 04 28              	movzbl	0x28(%rsp,%rax), %eax
1813431ce: 88 82 30 01 00 00           	movb	%al, 0x130(%rdx)
1813431d4: 88 84 24 90 00 00 00        	movb	%al, 0x90(%rsp)
1813431db: 41 8b c0                    	movl	%r8d, %eax
1813431de: 48 c1 e8 14                 	shrq	$0x14, %rax
1813431e2: 83 e0 0f                    	andl	$0xf, %eax
1813431e5: 0f b6 44 04 28              	movzbl	0x28(%rsp,%rax), %eax
1813431ea: 88 82 31 01 00 00           	movb	%al, 0x131(%rdx)
1813431f0: 88 84 24 98 00 00 00        	movb	%al, 0x98(%rsp)
1813431f7: 41 8b c0                    	movl	%r8d, %eax
1813431fa: 48 c1 e8 10                 	shrq	$0x10, %rax
1813431fe: 83 e0 0f                    	andl	$0xf, %eax
181343201: 44 0f b6 6c 04 28           	movzbl	0x28(%rsp,%rax), %r13d
181343207: 44 88 aa 32 01 00 00        	movb	%r13b, 0x132(%rdx)
18134320e: 41 8b c0                    	movl	%r8d, %eax
181343211: 48 c1 e8 0c                 	shrq	$0xc, %rax
181343215: 83 e0 0f                    	andl	$0xf, %eax
181343218: 44 0f b6 64 04 28           	movzbl	0x28(%rsp,%rax), %r12d
18134321e: 44 88 a2 33 01 00 00        	movb	%r12b, 0x133(%rdx)
181343225: 41 8b c0                    	movl	%r8d, %eax
181343228: 48 c1 e8 08                 	shrq	$0x8, %rax
18134322c: 83 e0 0f                    	andl	$0xf, %eax
18134322f: 44 0f b6 7c 04 28           	movzbl	0x28(%rsp,%rax), %r15d
181343235: 44 88 ba 34 01 00 00        	movb	%r15b, 0x134(%rdx)
18134323c: 41 8b c0                    	movl	%r8d, %eax
18134323f: 48 c1 e8 04                 	shrq	$0x4, %rax
181343243: 83 e0 0f                    	andl	$0xf, %eax
181343246: 44 0f b6 74 04 28           	movzbl	0x28(%rsp,%rax), %r14d
18134324c: 44 88 b2 35 01 00 00        	movb	%r14b, 0x135(%rdx)
181343253: 40 88 ba 36 01 00 00        	movb	%dil, 0x136(%rdx)
18134325a: c6 82 37 01 00 00 00        	movb	$0x0, 0x137(%rdx)
181343261: 44 8b 53 04                 	movl	0x4(%rbx), %r10d
181343265: 45 85 d2                    	testl	%r10d, %r10d
181343268: 0f 84 1e 01 00 00           	je	0x18134338c <.helpTxt+0x538c>
18134326e: 66 90                       	nop
181343270: 41 8b c1                    	movl	%r9d, %eax
181343273: 4c 69 c0 28 01 00 00        	imulq	$0x128, %rax, %r8       # imm = 0x128
18134327a: 4c 03 c3                    	addq	%rbx, %r8
18134327d: 41 80 b8 28 01 00 00 23     	cmpb	$0x23, 0x128(%r8)
181343285: 0f 94 c0                    	sete	%al
181343288: 33 d2                       	xorl	%edx, %edx
18134328a: 41 80 b8 29 01 00 00 23     	cmpb	$0x23, 0x129(%r8)
181343292: 0f b6 c8                    	movzbl	%al, %ecx
181343295: 0f 44 d1                    	cmovel	%ecx, %edx
181343298: 33 c9                       	xorl	%ecx, %ecx
18134329a: 41 80 b8 2a 01 00 00 67     	cmpb	$0x67, 0x12a(%r8)
1813432a2: 0f b6 c2                    	movzbl	%dl, %eax
1813432a5: 0f 44 c8                    	cmovel	%eax, %ecx
1813432a8: 33 d2                       	xorl	%edx, %edx
1813432aa: 41 80 b8 2b 01 00 00 65     	cmpb	$0x65, 0x12b(%r8)
1813432b2: 0f b6 c1                    	movzbl	%cl, %eax
1813432b5: 0f 44 d0                    	cmovel	%eax, %edx
1813432b8: 33 c9                       	xorl	%ecx, %ecx
1813432ba: 41 80 b8 2c 01 00 00 61     	cmpb	$0x61, 0x12c(%r8)
1813432c2: 0f b6 c2                    	movzbl	%dl, %eax
1813432c5: 0f 44 c8                    	cmovel	%eax, %ecx
1813432c8: 33 d2                       	xorl	%edx, %edx
1813432ca: 41 80 b8 2d 01 00 00 72     	cmpb	$0x72, 0x12d(%r8)
1813432d2: 0f b6 c1                    	movzbl	%cl, %eax
1813432d5: 0f 44 d0                    	cmovel	%eax, %edx
1813432d8: 33 c9                       	xorl	%ecx, %ecx
1813432da: 41 80 b8 2e 01 00 00 3a     	cmpb	$0x3a, 0x12e(%r8)
1813432e2: 0f b6 c2                    	movzbl	%dl, %eax
1813432e5: 0f 44 c8                    	cmovel	%eax, %ecx
1813432e8: 33 d2                       	xorl	%edx, %edx
1813432ea: 0f b6 c1                    	movzbl	%cl, %eax
1813432ed: 0f b6 8c 24 88 00 00 00     	movzbl	0x88(%rsp), %ecx
1813432f5: 41 38 88 2f 01 00 00        	cmpb	%cl, 0x12f(%r8)
1813432fc: 0f 44 d0                    	cmovel	%eax, %edx
1813432ff: 33 c9                       	xorl	%ecx, %ecx
181343301: 0f b6 c2                    	movzbl	%dl, %eax
181343304: 0f b6 94 24 90 00 00 00     	movzbl	0x90(%rsp), %edx
18134330c: 41 38 90 30 01 00 00        	cmpb	%dl, 0x130(%r8)
181343313: 0f 44 c8                    	cmovel	%eax, %ecx
181343316: 33 d2                       	xorl	%edx, %edx
181343318: 0f b6 c1                    	movzbl	%cl, %eax
18134331b: 0f b6 8c 24 98 00 00 00     	movzbl	0x98(%rsp), %ecx
181343323: 41 38 88 31 01 00 00        	cmpb	%cl, 0x131(%r8)
18134332a: 0f 44 d0                    	cmovel	%eax, %edx
18134332d: 33 c9                       	xorl	%ecx, %ecx
18134332f: 45 38 a8 32 01 00 00        	cmpb	%r13b, 0x132(%r8)
181343336: 0f b6 c2                    	movzbl	%dl, %eax
181343339: 0f 44 c8                    	cmovel	%eax, %ecx
18134333c: 33 d2                       	xorl	%edx, %edx
18134333e: 45 38 a0 33 01 00 00        	cmpb	%r12b, 0x133(%r8)
181343345: 0f b6 c1                    	movzbl	%cl, %eax
181343348: 0f 44 d0                    	cmovel	%eax, %edx
18134334b: 33 c9                       	xorl	%ecx, %ecx
18134334d: 45 38 b8 34 01 00 00        	cmpb	%r15b, 0x134(%r8)
181343354: 0f b6 c2                    	movzbl	%dl, %eax
181343357: 0f 44 c8                    	cmovel	%eax, %ecx
18134335a: 33 d2                       	xorl	%edx, %edx
18134335c: 45 38 b0 35 01 00 00        	cmpb	%r14b, 0x135(%r8)
181343363: 0f b6 c1                    	movzbl	%cl, %eax
181343366: 0f 44 d0                    	cmovel	%eax, %edx
181343369: 33 c9                       	xorl	%ecx, %ecx
18134336b: 41 38 b8 36 01 00 00        	cmpb	%dil, 0x136(%r8)
181343372: 0f b6 c2                    	movzbl	%dl, %eax
181343375: 0f 44 c8                    	cmovel	%eax, %ecx
181343378: 84 c9                       	testb	%cl, %cl
18134337a: 0f 85 a3 00 00 00           	jne	0x181343423 <.helpTxt+0x5423>
181343380: 41 ff c1                    	incl	%r9d
181343383: 45 3b ca                    	cmpl	%r10d, %r9d
181343386: 0f 82 e4 fe ff ff           	jb	0x181343270 <.helpTxt+0x5270>
18134338c: 49 83 7b 40 0f              	cmpq	$0xf, 0x40(%r11)
181343391: 4d 8d 43 28                 	leaq	0x28(%r11), %r8
181343395: 76 03                       	jbe	0x18134339a <.helpTxt+0x539a>
181343397: 4d 8b 00                    	movq	(%r8), %r8
18134339a: 8b 0d 60 dc 01 00           	movl	0x1dc60(%rip), %ecx     # 0x181361000
1813433a0: 48 8b c6                    	movq	%rsi, %rax
1813433a3: 48 8b 54 24 20              	movq	0x20(%rsp), %rdx
1813433a8: 48 2b c1                    	subq	%rcx, %rax
1813433ab: 48 05 a0 ac 05 00           	addq	$0x5aca0, %rax          # imm = 0x5ACA0
1813433b1: 45 33 c9                    	xorl	%r9d, %r9d
1813433b4: 48 8b cd                    	movq	%rbp, %rcx
1813433b7: ff d0                       	callq	*%rax
1813433b9: ff 43 04                    	incl	0x4(%rbx)
1813433bc: 8b 05 3e dc 01 00           	movl	0x1dc3e(%rip), %eax     # 0x181361000
1813433c2: 8b 53 04                    	movl	0x4(%rbx), %edx
1813433c5: 48 2b f0                    	subq	%rax, %rsi
1813433c8: 48 8d 86 d0 f3 47 00        	leaq	0x47f3d0(%rsi), %rax
1813433cf: 48 8b cd                    	movq	%rbp, %rcx
1813433d2: ff d0                       	callq	*%rax
1813433d4: 4c 8b 6c 24 50              	movq	0x50(%rsp), %r13
1813433d9: 4c 8b 64 24 58              	movq	0x58(%rsp), %r12
1813433de: b8 02 00 00 00              	movl	$0x2, %eax
1813433e3: 48 8b bc 24 80 00 00 00     	movq	0x80(%rsp), %rdi
1813433eb: 4c 8b 7c 24 40              	movq	0x40(%rsp), %r15
1813433f0: 4c 8b 74 24 48              	movq	0x48(%rsp), %r14
1813433f5: 48 83 c4 60                 	addq	$0x60, %rsp
1813433f9: 5e                          	popq	%rsi
1813433fa: 5d                          	popq	%rbp
1813433fb: 5b                          	popq	%rbx
1813433fc: c3                          	retq
1813433fd: 8b 84 c3 24 4a 00 00        	movl	0x4a24(%rbx,%rax,8), %eax
181343404: 83 f8 ff                    	cmpl	$-0x1, %eax
181343407: 0f 85 73 fc ff ff           	jne	0x181343080 <.helpTxt+0x5080>
18134340d: e9 c4 fc ff ff              	jmp	0x1813430d6 <.helpTxt+0x50d6>
181343412: 48 8d 15 c7 bc 01 00        	leaq	0x1bcc7(%rip), %rdx     # 0x18135f0e0
181343419: 48 8b cd                    	movq	%rbp, %rcx
18134341c: e8 7f ee ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
181343421: eb c0                       	jmp	0x1813433e3 <.helpTxt+0x53e3>
181343423: 8b 0d d7 db 01 00           	movl	0x1dbd7(%rip), %ecx     # 0x181361000
181343429: 48 8b c6                    	movq	%rsi, %rax
18134342c: 48 2b c1                    	subq	%rcx, %rax
18134342f: 48 8b cd                    	movq	%rbp, %rcx
181343432: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181343438: ff d0                       	callq	*%rax
18134343a: 8b 05 c0 db 01 00           	movl	0x1dbc0(%rip), %eax     # 0x181361000
181343440: 48 8d 15 e9 bc 01 00        	leaq	0x1bce9(%rip), %rdx     # 0x18135f130
181343447: 48 2b f0                    	subq	%rax, %rsi
18134344a: 48 8d 86 30 f5 47 00        	leaq	0x47f530(%rsi), %rax
181343451: e9 79 ff ff ff              	jmp	0x1813433cf <.helpTxt+0x53cf>
181343456: 8b 0d a4 db 01 00           	movl	0x1dba4(%rip), %ecx     # 0x181361000
18134345c: 48 8b c6                    	movq	%rsi, %rax
18134345f: 48 2b c1                    	subq	%rcx, %rax
181343462: 48 8b cd                    	movq	%rbp, %rcx
181343465: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18134346b: ff d0                       	callq	*%rax
18134346d: 8b 05 8d db 01 00           	movl	0x1db8d(%rip), %eax     # 0x181361000
181343473: 48 8d 15 86 bc 01 00        	leaq	0x1bc86(%rip), %rdx     # 0x18135f100
18134347a: 48 2b f0                    	subq	%rax, %rsi
18134347d: 48 8b cd                    	movq	%rbp, %rcx
181343480: 48 8d 86 30 f5 47 00        	leaq	0x47f530(%rsi), %rax
181343487: ff d0                       	callq	*%rax
181343489: e9 50 ff ff ff              	jmp	0x1813433de <.helpTxt+0x53de>
18134348e: 8b 0d 6c db 01 00           	movl	0x1db6c(%rip), %ecx     # 0x181361000
181343494: 48 8b c6                    	movq	%rsi, %rax
181343497: 48 2b c1                    	subq	%rcx, %rax
18134349a: 48 8b cd                    	movq	%rbp, %rcx
18134349d: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
1813434a3: ff d0                       	callq	*%rax
1813434a5: 8b 05 55 db 01 00           	movl	0x1db55(%rip), %eax     # 0x181361000
1813434ab: 48 8d 15 de bb 01 00        	leaq	0x1bbde(%rip), %rdx     # 0x18135f090
1813434b2: 48 2b f0                    	subq	%rax, %rsi
1813434b5: 48 8b cd                    	movq	%rbp, %rcx
1813434b8: 48 8d 86 30 f5 47 00        	leaq	0x47f530(%rsi), %rax
1813434bf: ff d0                       	callq	*%rax
1813434c1: 4c 8b 74 24 48              	movq	0x48(%rsp), %r14
1813434c6: b8 02 00 00 00              	movl	$0x2, %eax
1813434cb: 48 83 c4 60                 	addq	$0x60, %rsp
1813434cf: 5e                          	popq	%rsi
1813434d0: 5d                          	popq	%rbp
1813434d1: 5b                          	popq	%rbx
1813434d2: c3                          	retq
1813434d3: cc                          	int3
1813434d4: cc                          	int3
1813434d5: cc                          	int3
1813434d6: cc                          	int3
1813434d7: cc                          	int3
1813434d8: cc                          	int3
1813434d9: cc                          	int3
1813434da: cc                          	int3
1813434db: cc                          	int3
1813434dc: cc                          	int3
1813434dd: cc                          	int3
1813434de: cc                          	int3
1813434df: cc                          	int3
1813434e0: e9 3b a8 fe 00              	jmp	0x18232dd20 <NLUpdateProfile+0x6c4bf0>
1813434e5: 90                          	nop
1813434e6: 48 83 ec 28                 	subq	$0x28, %rsp
1813434ea: 44 8b 05 0f db 01 00        	movl	0x1db0f(%rip), %r8d     # 0x181361000
1813434f1: 4c 8d 35 08 db 01 00        	leaq	0x1db08(%rip), %r14     # 0x181361000
1813434f8: 8b 32                       	movl	(%rdx), %esi
1813434fa: 49 8b c6                    	movq	%r14, %rax
1813434fd: 49 2b c0                    	subq	%r8, %rax
181343500: 48 8b e9                    	movq	%rcx, %rbp
181343503: 48 05 90 04 32 00           	addq	$0x320490, %rax         # imm = 0x320490
181343509: ff d0                       	callq	*%rax
18134350b: 48 8b 1d 06 db 01 00        	movq	0x1db06(%rip), %rbx     # 0x181361018
181343512: 48 85 db                    	testq	%rbx, %rbx
181343515: 0f 84 b0 01 00 00           	je	0x1813436cb <.helpTxt+0x56cb>
18134351b: 0f 1f 44 00 00              	nopl	(%rax,%rax)
181343520: 48 39 6b 10                 	cmpq	%rbp, 0x10(%rbx)
181343524: 74 13                       	je	0x181343539 <.helpTxt+0x5539>
181343526: 48 8b 5b 18                 	movq	0x18(%rbx), %rbx
18134352a: 48 85 db                    	testq	%rbx, %rbx
18134352d: 75 f1                       	jne	0x181343520 <.helpTxt+0x5520>
18134352f: 48 83 c4 28                 	addq	$0x28, %rsp
181343533: 41 5e                       	popq	%r14
181343535: 5e                          	popq	%rsi
181343536: 5d                          	popq	%rbp
181343537: 5b                          	popq	%rbx
181343538: c3                          	retq
181343539: 48 85 db                    	testq	%rbx, %rbx
18134353c: 0f 84 89 01 00 00           	je	0x1813436cb <.helpTxt+0x56cb>
181343542: 8b 53 04                    	movl	0x4(%rbx), %edx
181343545: 48 89 7c 24 50              	movq	%rdi, 0x50(%rsp)
18134354a: 33 ff                       	xorl	%edi, %edi
18134354c: 8b c7                       	movl	%edi, %eax
18134354e: 85 d2                       	testl	%edx, %edx
181343550: 0f 84 70 01 00 00           	je	0x1813436c6 <.helpTxt+0x56c6>
181343556: 48 8d 4b 20                 	leaq	0x20(%rbx), %rcx
18134355a: 66 0f 1f 44 00 00           	nopw	(%rax,%rax)
181343560: 39 31                       	cmpl	%esi, (%rcx)
181343562: 74 1c                       	je	0x181343580 <.helpTxt+0x5580>
181343564: ff c0                       	incl	%eax
181343566: 48 81 c1 28 01 00 00        	addq	$0x128, %rcx            # imm = 0x128
18134356d: 3b c2                       	cmpl	%edx, %eax
18134356f: 72 ef                       	jb	0x181343560 <.helpTxt+0x5560>
181343571: 48 8b 7c 24 50              	movq	0x50(%rsp), %rdi
181343576: 48 83 c4 28                 	addq	$0x28, %rsp
18134357a: 41 5e                       	popq	%r14
18134357c: 5e                          	popq	%rsi
18134357d: 5d                          	popq	%rbp
18134357e: 5b                          	popq	%rbx
18134357f: c3                          	retq
181343580: 83 f8 ff                    	cmpl	$-0x1, %eax
181343583: 0f 84 3d 01 00 00           	je	0x1813436c6 <.helpTxt+0x56c6>
181343589: 4c 89 7c 24 20              	movq	%r15, 0x20(%rsp)
18134358e: 4c 69 f8 28 01 00 00        	imulq	$0x128, %rax, %r15      # imm = 0x128
181343595: 4c 03 fb                    	addq	%rbx, %r15
181343598: 41 39 7f 24                 	cmpl	%edi, 0x24(%r15)
18134359c: 0f 84 1f 01 00 00           	je	0x1813436c1 <.helpTxt+0x56c1>
1813435a2: 8b d6                       	movl	%esi, %edx
1813435a4: 4c 89 6c 24 60              	movq	%r13, 0x60(%rsp)
1813435a9: 48 8b cb                    	movq	%rbx, %rcx
1813435ac: e8 3f ef ff ff              	callq	0x1813424f0 <.helpTxt+0x44f0>
1813435b1: 4c 8b e8                    	movq	%rax, %r13
1813435b4: 48 85 c0                    	testq	%rax, %rax
1813435b7: 0f 84 ff 00 00 00           	je	0x1813436bc <.helpTxt+0x56bc>
1813435bd: 44 8b 05 3c da 01 00        	movl	0x1da3c(%rip), %r8d     # 0x181361000
1813435c4: 49 8b d6                    	movq	%r14, %rdx
1813435c7: 49 2b d0                    	subq	%r8, %rdx
1813435ca: 4c 89 64 24 58              	movq	%r12, 0x58(%rsp)
1813435cf: 48 81 c2 70 8a 3e 00        	addq	$0x3e8a70, %rdx         # imm = 0x3E8A70
1813435d6: 8b ce                       	movl	%esi, %ecx
1813435d8: ff d2                       	callq	*%rdx
1813435da: 45 0f b6 a5 08 02 00 00     	movzbl	0x208(%r13), %r12d
1813435e2: 45 84 e4                    	testb	%r12b, %r12b
1813435e5: 74 16                       	je	0x1813435fd <.helpTxt+0x55fd>
1813435e7: 8b 0d 13 da 01 00           	movl	0x1da13(%rip), %ecx     # 0x181361000
1813435ed: 49 8b c6                    	movq	%r14, %rax
1813435f0: 48 2b c1                    	subq	%rcx, %rax
1813435f3: b1 01                       	movb	$0x1, %cl
1813435f5: 48 05 20 79 3e 00           	addq	$0x3e7920, %rax         # imm = 0x3E7920
1813435fb: ff d0                       	callq	*%rax
1813435fd: 49 83 7d 60 0f              	cmpq	$0xf, 0x60(%r13)
181343602: 49 8d 55 48                 	leaq	0x48(%r13), %rdx
181343606: 76 03                       	jbe	0x18134360b <.helpTxt+0x560b>
181343608: 48 8b 12                    	movq	(%rdx), %rdx
18134360b: 8b 0d ef d9 01 00           	movl	0x1d9ef(%rip), %ecx     # 0x181361000
181343611: 49 8b c6                    	movq	%r14, %rax
181343614: 48 2b c1                    	subq	%rcx, %rax
181343617: 49 8d 8f 28 01 00 00        	leaq	0x128(%r15), %rcx
18134361e: 48 05 c0 ad 2b 00           	addq	$0x2badc0, %rax         # imm = 0x2BADC0
181343624: ff d0                       	callq	*%rax
181343626: 84 c0                       	testb	%al, %al
181343628: 74 62                       	je	0x18134368c <.helpTxt+0x568c>
18134362a: 41 39 7f 24                 	cmpl	%edi, 0x24(%r15)
18134362e: 76 48                       	jbe	0x181343678 <.helpTxt+0x5678>
181343630: 41 8b 54 bf 28              	movl	0x28(%r15,%rdi,4), %edx
181343635: 48 8b cb                    	movq	%rbx, %rcx
181343638: e8 b3 ee ff ff              	callq	0x1813424f0 <.helpTxt+0x44f0>
18134363d: 48 8b f0                    	movq	%rax, %rsi
181343640: 48 85 c0                    	testq	%rax, %rax
181343643: 74 2b                       	je	0x181343670 <.helpTxt+0x5670>
181343645: 8b 0d b5 d9 01 00           	movl	0x1d9b5(%rip), %ecx     # 0x181361000
18134364b: 4d 8b c6                    	movq	%r14, %r8
18134364e: 4c 2b c1                    	subq	%rcx, %r8
181343651: 48 8b d0                    	movq	%rax, %rdx
181343654: 49 81 c0 90 7d 09 00        	addq	$0x97d90, %r8           # imm = 0x97D90
18134365b: 48 8b cd                    	movq	%rbp, %rcx
18134365e: 41 ff d0                    	callq	*%r8
181343661: 84 c0                       	testb	%al, %al
181343663: 74 0b                       	je	0x181343670 <.helpTxt+0x5670>
181343665: 48 8b d6                    	movq	%rsi, %rdx
181343668: 48 8b cd                    	movq	%rbp, %rcx
18134366b: e8 70 fe ff ff              	callq	0x1813434e0 <.helpTxt+0x54e0>
181343670: ff c7                       	incl	%edi
181343672: 41 3b 7f 24                 	cmpl	0x24(%r15), %edi
181343676: 72 b8                       	jb	0x181343630 <.helpTxt+0x5630>
181343678: 8b 0d 82 d9 01 00           	movl	0x1d982(%rip), %ecx     # 0x181361000
18134367e: 49 8b c6                    	movq	%r14, %rax
181343681: 48 2b c1                    	subq	%rcx, %rax
181343684: 48 05 80 c5 2b 00           	addq	$0x2bc580, %rax         # imm = 0x2BC580
18134368a: ff d0                       	callq	*%rax
18134368c: 45 84 e4                    	testb	%r12b, %r12b
18134368f: 4c 8b 64 24 58              	movq	0x58(%rsp), %r12
181343694: 74 14                       	je	0x1813436aa <.helpTxt+0x56aa>
181343696: 8b 0d 64 d9 01 00           	movl	0x1d964(%rip), %ecx     # 0x181361000
18134369c: 49 8b c6                    	movq	%r14, %rax
18134369f: 48 2b c1                    	subq	%rcx, %rax
1813436a2: 48 05 e0 79 3e 00           	addq	$0x3e79e0, %rax         # imm = 0x3E79E0
1813436a8: ff d0                       	callq	*%rax
1813436aa: 8b 05 50 d9 01 00           	movl	0x1d950(%rip), %eax     # 0x181361000
1813436b0: 4c 2b f0                    	subq	%rax, %r14
1813436b3: 49 8d 86 00 8b 3e 00        	leaq	0x3e8b00(%r14), %rax
1813436ba: ff d0                       	callq	*%rax
1813436bc: 4c 8b 6c 24 60              	movq	0x60(%rsp), %r13
1813436c1: 4c 8b 7c 24 20              	movq	0x20(%rsp), %r15
1813436c6: 48 8b 7c 24 50              	movq	0x50(%rsp), %rdi
1813436cb: 48 83 c4 28                 	addq	$0x28, %rsp
1813436cf: 41 5e                       	popq	%r14
1813436d1: 5e                          	popq	%rsi
1813436d2: 5d                          	popq	%rbp
1813436d3: 5b                          	popq	%rbx
1813436d4: c3                          	retq
1813436d5: cc                          	int3
1813436d6: cc                          	int3
1813436d7: cc                          	int3
1813436d8: cc                          	int3
1813436d9: cc                          	int3
1813436da: cc                          	int3
1813436db: cc                          	int3
1813436dc: cc                          	int3
1813436dd: cc                          	int3
1813436de: cc                          	int3
1813436df: cc                          	int3
1813436e0: 48 83 ec 28                 	subq	$0x28, %rsp
1813436e4: 8b 15 16 d9 01 00           	movl	0x1d916(%rip), %edx     # 0x181361000
1813436ea: 48 8d 05 0f d9 01 00        	leaq	0x1d90f(%rip), %rax     # 0x181361000
1813436f1: 48 2b c2                    	subq	%rdx, %rax
1813436f4: 4c 8d 05 25 b9 01 00        	leaq	0x1b925(%rip), %r8      # 0x18135f020
1813436fb: 48 05 c0 e2 47 00           	addq	$0x47e2c0, %rax         # imm = 0x47E2C0
181343701: ba 01 00 00 00              	movl	$0x1, %edx
181343706: ff d0                       	callq	*%rax
181343708: 48 8b d0                    	movq	%rax, %rdx
18134370b: 48 85 c0                    	testq	%rax, %rax
18134370e: 74 4f                       	je	0x18134375f <.helpTxt+0x575f>
181343710: 81 38 31 50 52 47           	cmpl	$0x47525031, (%rax)     # imm = 0x47525031
181343716: 75 47                       	jne	0x18134375f <.helpTxt+0x575f>
181343718: 48 8b 0d f9 d8 01 00        	movq	0x1d8f9(%rip), %rcx     # 0x181361018
18134371f: 4c 8d 05 f2 d8 01 00        	leaq	0x1d8f2(%rip), %r8      # 0x181361018
181343726: 48 85 c9                    	testq	%rcx, %rcx
181343729: 74 17                       	je	0x181343742 <.helpTxt+0x5742>
18134372b: 0f 1f 44 00 00              	nopl	(%rax,%rax)
181343730: 48 3b ca                    	cmpq	%rdx, %rcx
181343733: 74 0d                       	je	0x181343742 <.helpTxt+0x5742>
181343735: 4c 8d 41 18                 	leaq	0x18(%rcx), %r8
181343739: 48 8b 49 18                 	movq	0x18(%rcx), %rcx
18134373d: 48 85 c9                    	testq	%rcx, %rcx
181343740: 75 ee                       	jne	0x181343730 <.helpTxt+0x5730>
181343742: 49 39 10                    	cmpq	%rdx, (%r8)
181343745: 75 07                       	jne	0x18134374e <.helpTxt+0x574e>
181343747: 48 8b 40 18                 	movq	0x18(%rax), %rax
18134374b: 49 89 00                    	movq	%rax, (%r8)
18134374e: 33 c0                       	xorl	%eax, %eax
181343750: 89 02                       	movl	%eax, (%rdx)
181343752: 48 89 42 10                 	movq	%rax, 0x10(%rdx)
181343756: 48 89 42 18                 	movq	%rax, 0x18(%rdx)
18134375a: 48 83 c4 28                 	addq	$0x28, %rsp
18134375e: c3                          	retq
18134375f: 33 c0                       	xorl	%eax, %eax
181343761: 48 83 c4 28                 	addq	$0x28, %rsp
181343765: c3                          	retq
181343766: cc                          	int3
181343767: cc                          	int3
181343768: cc                          	int3
181343769: cc                          	int3
18134376a: cc                          	int3
18134376b: cc                          	int3
18134376c: cc                          	int3
18134376d: cc                          	int3
18134376e: cc                          	int3
18134376f: cc                          	int3
181343770: 48 89 6c 24 18              	movq	%rbp, 0x18(%rsp)
181343775: 56                          	pushq	%rsi
181343776: 48 83 ec 20                 	subq	$0x20, %rsp
18134377a: 8b 15 80 d8 01 00           	movl	0x1d880(%rip), %edx     # 0x181361000
181343780: 48 8d 35 79 d8 01 00        	leaq	0x1d879(%rip), %rsi     # 0x181361000
181343787: 48 8b c6                    	movq	%rsi, %rax
18134378a: 48 8b e9                    	movq	%rcx, %rbp
18134378d: 48 2b c2                    	subq	%rdx, %rax
181343790: ba 01 00 00 00              	movl	$0x1, %edx
181343795: 48 05 10 fe 47 00           	addq	$0x47fe10, %rax         # imm = 0x47FE10
18134379b: ff d0                       	callq	*%rax
18134379d: 83 f8 06                    	cmpl	$0x6, %eax
1813437a0: 74 43                       	je	0x1813437e5 <.helpTxt+0x57e5>
1813437a2: 8b 0d 58 d8 01 00           	movl	0x1d858(%rip), %ecx     # 0x181361000
1813437a8: 48 8b c6                    	movq	%rsi, %rax
1813437ab: 48 2b c1                    	subq	%rcx, %rax
1813437ae: 48 8b cd                    	movq	%rbp, %rcx
1813437b1: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
1813437b7: ff d0                       	callq	*%rax
1813437b9: 8b 05 41 d8 01 00           	movl	0x1d841(%rip), %eax     # 0x181361000
1813437bf: 48 8d 15 72 ba 01 00        	leaq	0x1ba72(%rip), %rdx     # 0x18135f238
1813437c6: 48 2b f0                    	subq	%rax, %rsi
1813437c9: 48 8b cd                    	movq	%rbp, %rcx
1813437cc: 48 8d 86 30 f5 47 00        	leaq	0x47f530(%rsi), %rax
1813437d3: ff d0                       	callq	*%rax
1813437d5: b8 02 00 00 00              	movl	$0x2, %eax
1813437da: 48 8b 6c 24 40              	movq	0x40(%rsp), %rbp
1813437df: 48 83 c4 20                 	addq	$0x20, %rsp
1813437e3: 5e                          	popq	%rsi
1813437e4: c3                          	retq
1813437e5: 8b 05 15 d8 01 00           	movl	0x1d815(%rip), %eax     # 0x181361000
1813437eb: 4c 8d 05 6a ba 01 00        	leaq	0x1ba6a(%rip), %r8      # 0x18135f25c
1813437f2: 48 89 5c 24 30              	movq	%rbx, 0x30(%rsp)
1813437f7: ba f0 d8 ff ff              	movl	$0xffffd8f0, %edx       # imm = 0xFFFFD8F0
1813437fc: 48 89 7c 24 38              	movq	%rdi, 0x38(%rsp)
181343801: 48 8b de                    	movq	%rsi, %rbx
181343804: 48 2b d8                    	subq	%rax, %rbx
181343807: 48 8b fe                    	movq	%rsi, %rdi
18134380a: 8b 05 f0 d7 01 00           	movl	0x1d7f0(%rip), %eax     # 0x181361000
181343810: 48 81 c3 70 eb 47 00        	addq	$0x47eb70, %rbx         # imm = 0x47EB70
181343817: 48 2b f8                    	subq	%rax, %rdi
18134381a: 48 8b cd                    	movq	%rbp, %rcx
18134381d: 48 81 c7 e0 f8 47 00        	addq	$0x47f8e0, %rdi         # imm = 0x47F8E0
181343824: ff d3                       	callq	*%rbx
181343826: 4c 8d 05 3b ba 01 00        	leaq	0x1ba3b(%rip), %r8      # 0x18135f268
18134382d: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181343832: 48 8b cd                    	movq	%rbp, %rcx
181343835: ff d3                       	callq	*%rbx
181343837: 8b 0d c3 d7 01 00           	movl	0x1d7c3(%rip), %ecx     # 0x181361000
18134383d: 48 8b c6                    	movq	%rsi, %rax
181343840: 48 2b c1                    	subq	%rcx, %rax
181343843: ba 01 00 00 00              	movl	$0x1, %edx
181343848: 48 05 10 f6 47 00           	addq	$0x47f610, %rax         # imm = 0x47F610
18134384e: 48 8b cd                    	movq	%rbp, %rcx
181343851: ff d0                       	callq	*%rax
181343853: 4c 8d 05 16 ba 01 00        	leaq	0x1ba16(%rip), %r8      # 0x18135f270
18134385a: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
18134385f: 48 8b cd                    	movq	%rbp, %rcx
181343862: ff d7                       	callq	*%rdi
181343864: 8b 0d 96 d7 01 00           	movl	0x1d796(%rip), %ecx     # 0x181361000
18134386a: 48 8b c6                    	movq	%rsi, %rax
18134386d: 48 2b c1                    	subq	%rcx, %rax
181343870: ba 01 00 00 00              	movl	$0x1, %edx
181343875: 48 05 10 f6 47 00           	addq	$0x47f610, %rax         # imm = 0x47F610
18134387b: 48 8b cd                    	movq	%rbp, %rcx
18134387e: ff d0                       	callq	*%rax
181343880: 4c 8d 05 f1 b9 01 00        	leaq	0x1b9f1(%rip), %r8      # 0x18135f278
181343887: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
18134388c: 48 8b cd                    	movq	%rbp, %rcx
18134388f: ff d7                       	callq	*%rdi
181343891: 8b 05 69 d7 01 00           	movl	0x1d769(%rip), %eax     # 0x181361000
181343897: 4c 8b c6                    	movq	%rsi, %r8
18134389a: 4c 2b c0                    	subq	%rax, %r8
18134389d: ba fd ff ff ff              	movl	$0xfffffffd, %edx       # imm = 0xFFFFFFFD
1813438a2: 49 81 c0 50 fb 47 00        	addq	$0x47fb50, %r8          # imm = 0x47FB50
1813438a9: 48 8b cd                    	movq	%rbp, %rcx
1813438ac: 41 ff d0                    	callq	*%r8
1813438af: 8b 0d 4b d7 01 00           	movl	0x1d74b(%rip), %ecx     # 0x181361000
1813438b5: ba 01 00 00 00              	movl	$0x1, %edx
1813438ba: 48 2b f1                    	subq	%rcx, %rsi
1813438bd: 48 8b cd                    	movq	%rbp, %rcx
1813438c0: 4c 8d 86 70 f2 47 00        	leaq	0x47f270(%rsi), %r8
1813438c7: 41 ff d0                    	callq	*%r8
1813438ca: 48 8b 7c 24 38              	movq	0x38(%rsp), %rdi
1813438cf: b8 01 00 00 00              	movl	$0x1, %eax
1813438d4: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
1813438d9: 48 8b 6c 24 40              	movq	0x40(%rsp), %rbp
1813438de: 48 83 c4 20                 	addq	$0x20, %rsp
1813438e2: 5e                          	popq	%rsi
1813438e3: c3                          	retq
1813438e4: cc                          	int3
1813438e5: cc                          	int3
1813438e6: cc                          	int3
1813438e7: cc                          	int3
1813438e8: cc                          	int3
1813438e9: cc                          	int3
1813438ea: cc                          	int3
1813438eb: cc                          	int3
1813438ec: cc                          	int3
1813438ed: cc                          	int3
1813438ee: cc                          	int3
1813438ef: cc                          	int3
1813438f0: 40 53                       	pushq	%rbx
1813438f2: 48 8b 05 1f d7 01 00        	movq	0x1d71f(%rip), %rax     # 0x181361018
1813438f9: 48 8b da                    	movq	%rdx, %rbx
1813438fc: 48 89 0d 0d d7 01 00        	movq	%rcx, 0x1d70d(%rip)     # 0x181361010
181343903: 4c 8b c1                    	movq	%rcx, %r8
181343906: 48 85 c0                    	testq	%rax, %rax
181343909: 74 14                       	je	0x18134391f <.helpTxt+0x591f>
18134390b: 0f 1f 44 00 00              	nopl	(%rax,%rax)
181343910: 4c 39 40 10                 	cmpq	%r8, 0x10(%rax)
181343914: 74 29                       	je	0x18134393f <.helpTxt+0x593f>
181343916: 48 8b 40 18                 	movq	0x18(%rax), %rax
18134391a: 48 85 c0                    	testq	%rax, %rax
18134391d: 75 f1                       	jne	0x181343910 <.helpTxt+0x5910>
18134391f: 8b 0d db d6 01 00           	movl	0x1d6db(%rip), %ecx     # 0x181361000
181343925: 48 8d 05 d4 d6 01 00        	leaq	0x1d6d4(%rip), %rax     # 0x181361000
18134392c: 48 2b c1                    	subq	%rcx, %rax
18134392f: 48 8b d3                    	movq	%rbx, %rdx
181343932: 48 05 90 7d 09 00           	addq	$0x97d90, %rax          # imm = 0x97D90
181343938: 49 8b c8                    	movq	%r8, %rcx
18134393b: 5b                          	popq	%rbx
18134393c: 48 ff e0                    	jmpq	*%rax
18134393f: 48 85 c0                    	testq	%rax, %rax
181343942: 74 db                       	je	0x18134391f <.helpTxt+0x591f>
181343944: 44 8b 1a                    	movl	(%rdx), %r11d
181343947: 41 8b cb                    	movl	%r11d, %ecx
18134394a: 81 e1 ff 03 00 00           	andl	$0x3ff, %ecx            # imm = 0x3FF
181343950: 45 33 d2                    	xorl	%r10d, %r10d
181343953: 8b 94 c8 20 4a 00 00        	movl	0x4a20(%rax,%rcx,8), %edx
18134395a: 41 3b d3                    	cmpl	%r11d, %edx
18134395d: 74 1b                       	je	0x18134397a <.helpTxt+0x597a>
18134395f: 83 fa ff                    	cmpl	$-0x1, %edx
181343962: 74 bb                       	je	0x18134391f <.helpTxt+0x591f>
181343964: 41 ff c2                    	incl	%r10d
181343967: ff c1                       	incl	%ecx
181343969: 81 e1 ff 03 00 00           	andl	$0x3ff, %ecx            # imm = 0x3FF
18134396f: 41 81 fa 00 04 00 00        	cmpl	$0x400, %r10d           # imm = 0x400
181343976: 72 db                       	jb	0x181343953 <.helpTxt+0x5953>
181343978: eb a5                       	jmp	0x18134391f <.helpTxt+0x591f>
18134397a: 83 bc c8 24 4a 00 00 ff     	cmpl	$-0x1, 0x4a24(%rax,%rcx,8)
181343982: 74 9b                       	je	0x18134391f <.helpTxt+0x591f>
181343984: 32 c0                       	xorb	%al, %al
181343986: 5b                          	popq	%rbx
181343987: c3                          	retq
181343988: cc                          	int3
181343989: cc                          	int3
18134398a: cc                          	int3
18134398b: cc                          	int3
18134398c: cc                          	int3
18134398d: cc                          	int3
18134398e: cc                          	int3
18134398f: cc                          	int3
181343990: 48 89 5c 24 10              	movq	%rbx, 0x10(%rsp)
181343995: 48 89 6c 24 18              	movq	%rbp, 0x18(%rsp)
18134399a: 56                          	pushq	%rsi
18134399b: 48 83 ec 20                 	subq	$0x20, %rsp
18134399f: 8b 15 5b d6 01 00           	movl	0x1d65b(%rip), %edx     # 0x181361000
1813439a5: 48 8d 1d 54 d6 01 00        	leaq	0x1d654(%rip), %rbx     # 0x181361000
1813439ac: 48 8b c3                    	movq	%rbx, %rax
1813439af: 4c 8d 05 4a b3 01 00        	leaq	0x1b34a(%rip), %r8      # 0x18135ed00
1813439b6: 48 2b c2                    	subq	%rdx, %rax
1813439b9: 48 8b e9                    	movq	%rcx, %rbp
1813439bc: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
1813439c2: ba f0 d8 ff ff              	movl	$0xffffd8f0, %edx       # imm = 0xFFFFD8F0
1813439c7: ff d0                       	callq	*%rax
1813439c9: 8b 0d 31 d6 01 00           	movl	0x1d631(%rip), %ecx     # 0x181361000
1813439cf: 48 8b c3                    	movq	%rbx, %rax
1813439d2: 48 2b c1                    	subq	%rcx, %rax
1813439d5: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
1813439da: 48 05 90 fd 47 00           	addq	$0x47fd90, %rax         # imm = 0x47FD90
1813439e0: 48 8b cd                    	movq	%rbp, %rcx
1813439e3: ff d0                       	callq	*%rax
1813439e5: 8b 0d 15 d6 01 00           	movl	0x1d615(%rip), %ecx     # 0x181361000
1813439eb: 4c 8b c3                    	movq	%rbx, %r8
1813439ee: 4c 2b c1                    	subq	%rcx, %r8
1813439f1: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813439f6: 49 81 c0 50 fb 47 00        	addq	$0x47fb50, %r8          # imm = 0x47FB50
1813439fd: 48 8b cd                    	movq	%rbp, %rcx
181343a00: 48 8b f0                    	movq	%rax, %rsi
181343a03: 41 ff d0                    	callq	*%r8
181343a06: 48 8d 8e 00 00 ff ff        	leaq	-0x10000(%rsi), %rcx
181343a0d: 48 ba ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rdx # imm = 0x7FFFFFFDFFFF
181343a17: 48 3b ca                    	cmpq	%rdx, %rcx
181343a1a: 0f 87 29 01 00 00           	ja	0x181343b49 <.helpTxt+0x5b49>
181343a20: 48 8b b6 a0 00 00 00        	movq	0xa0(%rsi), %rsi
181343a27: 48 8d 86 00 00 ff ff        	leaq	-0x10000(%rsi), %rax
181343a2e: 48 3b c2                    	cmpq	%rdx, %rax
181343a31: 0f 87 12 01 00 00           	ja	0x181343b49 <.helpTxt+0x5b49>
181343a37: 48 8b 05 da d5 01 00        	movq	0x1d5da(%rip), %rax     # 0x181361018
181343a3e: 48 85 c0                    	testq	%rax, %rax
181343a41: 74 13                       	je	0x181343a56 <.helpTxt+0x5a56>
181343a43: 48 39 70 10                 	cmpq	%rsi, 0x10(%rax)
181343a47: 0f 84 dc 00 00 00           	je	0x181343b29 <.helpTxt+0x5b29>
181343a4d: 48 8b 40 18                 	movq	0x18(%rax), %rax
181343a51: 48 85 c0                    	testq	%rax, %rax
181343a54: 75 ed                       	jne	0x181343a43 <.helpTxt+0x5a43>
181343a56: 8b 0d a4 d5 01 00           	movl	0x1d5a4(%rip), %ecx     # 0x181361000
181343a5c: 48 8b c3                    	movq	%rbx, %rax
181343a5f: 48 2b c1                    	subq	%rcx, %rax
181343a62: 48 89 7c 24 30              	movq	%rdi, 0x30(%rsp)
181343a67: 48 05 b0 ef 47 00           	addq	$0x47efb0, %rax         # imm = 0x47EFB0
181343a6d: ba 20 6a 00 00              	movl	$0x6a20, %edx           # imm = 0x6A20
181343a72: 48 8b cd                    	movq	%rbp, %rcx
181343a75: ff d0                       	callq	*%rax
181343a77: 48 8b f8                    	movq	%rax, %rdi
181343a7a: 33 c9                       	xorl	%ecx, %ecx
181343a7c: 0f 1f 40 00                 	nopl	(%rax)
181343a80: c6 04 01 00                 	movb	$0x0, (%rcx,%rax)
181343a84: 48 ff c1                    	incq	%rcx
181343a87: 48 81 f9 20 6a 00 00        	cmpq	$0x6a20, %rcx           # imm = 0x6A20
181343a8e: 72 f0                       	jb	0x181343a80 <.helpTxt+0x5a80>
181343a90: c7 00 31 50 52 47           	movl	$0x47525031, (%rax)     # imm = 0x47525031
181343a96: 48 8d 88 20 4a 00 00        	leaq	0x4a20(%rax), %rcx
181343a9d: 48 89 70 10                 	movq	%rsi, 0x10(%rax)
181343aa1: b8 00 04 00 00              	movl	$0x400, %eax            # imm = 0x400
181343aa6: 66 66 0f 1f 84 00 00 00 00 00       	nopw	(%rax,%rax)
181343ab0: c7 01 ff ff ff ff           	movl	$0xffffffff, (%rcx)     # imm = 0xFFFFFFFF
181343ab6: 48 8d 49 08                 	leaq	0x8(%rcx), %rcx
181343aba: 48 83 e8 01                 	subq	$0x1, %rax
181343abe: 75 f0                       	jne	0x181343ab0 <.helpTxt+0x5ab0>
181343ac0: 8b 0d 3a d5 01 00           	movl	0x1d53a(%rip), %ecx     # 0x181361000
181343ac6: 4c 8d 05 53 b5 01 00        	leaq	0x1b553(%rip), %r8      # 0x18135f020
181343acd: 48 8b c3                    	movq	%rbx, %rax
181343ad0: ba f0 d8 ff ff              	movl	$0xffffd8f0, %edx       # imm = 0xFFFFD8F0
181343ad5: 48 2b c1                    	subq	%rcx, %rax
181343ad8: 48 8b cd                    	movq	%rbp, %rcx
181343adb: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
181343ae1: ff d0                       	callq	*%rax
181343ae3: 8b 05 17 d5 01 00           	movl	0x1d517(%rip), %eax     # 0x181361000
181343ae9: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181343aee: 48 2b d8                    	subq	%rax, %rbx
181343af1: 48 8b cd                    	movq	%rbp, %rcx
181343af4: 48 8d 83 90 f9 47 00        	leaq	0x47f990(%rbx), %rax
181343afb: ff d0                       	callq	*%rax
181343afd: 48 8b 05 14 d5 01 00        	movq	0x1d514(%rip), %rax     # 0x181361018
181343b04: 48 89 47 18                 	movq	%rax, 0x18(%rdi)
181343b08: b8 01 00 00 00              	movl	$0x1, %eax
181343b0d: 48 89 3d 04 d5 01 00        	movq	%rdi, 0x1d504(%rip)     # 0x181361018
181343b14: 48 8b 7c 24 30              	movq	0x30(%rsp), %rdi
181343b19: 48 8b 5c 24 38              	movq	0x38(%rsp), %rbx
181343b1e: 48 8b 6c 24 40              	movq	0x40(%rsp), %rbp
181343b23: 48 83 c4 20                 	addq	$0x20, %rsp
181343b27: 5e                          	popq	%rsi
181343b28: c3                          	retq
181343b29: 8b 0d d1 d4 01 00           	movl	0x1d4d1(%rip), %ecx     # 0x181361000
181343b2f: 48 8b c3                    	movq	%rbx, %rax
181343b32: 48 2b c1                    	subq	%rcx, %rax
181343b35: 48 8b cd                    	movq	%rbp, %rcx
181343b38: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181343b3e: ff d0                       	callq	*%rax
181343b40: 48 8d 15 01 b5 01 00        	leaq	0x1b501(%rip), %rdx     # 0x18135f048
181343b47: eb 1e                       	jmp	0x181343b67 <.helpTxt+0x5b67>
181343b49: 8b 0d b1 d4 01 00           	movl	0x1d4b1(%rip), %ecx     # 0x181361000
181343b4f: 48 8b c3                    	movq	%rbx, %rax
181343b52: 48 2b c1                    	subq	%rcx, %rax
181343b55: 48 8b cd                    	movq	%rbp, %rcx
181343b58: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181343b5e: ff d0                       	callq	*%rax
181343b60: 48 8d 15 c9 b4 01 00        	leaq	0x1b4c9(%rip), %rdx     # 0x18135f030
181343b67: 8b 05 93 d4 01 00           	movl	0x1d493(%rip), %eax     # 0x181361000
181343b6d: 48 8b cd                    	movq	%rbp, %rcx
181343b70: 48 2b d8                    	subq	%rax, %rbx
181343b73: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
181343b7a: ff d0                       	callq	*%rax
181343b7c: 48 8b 5c 24 38              	movq	0x38(%rsp), %rbx
181343b81: b8 02 00 00 00              	movl	$0x2, %eax
181343b86: 48 8b 6c 24 40              	movq	0x40(%rsp), %rbp
181343b8b: 48 83 c4 20                 	addq	$0x20, %rsp
181343b8f: 5e                          	popq	%rsi
181343b90: c3                          	retq
181343b91: cc                          	int3
181343b92: cc                          	int3
181343b93: cc                          	int3
181343b94: cc                          	int3
181343b95: cc                          	int3
181343b96: cc                          	int3
181343b97: cc                          	int3
181343b98: cc                          	int3
181343b99: cc                          	int3
181343b9a: cc                          	int3
181343b9b: cc                          	int3
181343b9c: cc                          	int3
181343b9d: cc                          	int3
181343b9e: cc                          	int3
181343b9f: cc                          	int3
181343ba0: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
181343ba5: 48 89 74 24 10              	movq	%rsi, 0x10(%rsp)
181343baa: 57                          	pushq	%rdi
181343bab: 8b 05 4f d4 01 00           	movl	0x1d44f(%rip), %eax     # 0x181361000
181343bb1: 48 8d 35 48 d4 01 00        	leaq	0x1d448(%rip), %rsi     # 0x181361000
181343bb8: 48 8b de                    	movq	%rsi, %rbx
181343bbb: 48 8b f9                    	movq	%rcx, %rdi
181343bbe: 48 2b d8                    	subq	%rax, %rbx
181343bc1: 48 81 c3 38 6f 9f 00        	addq	$0x9f6f38, %rbx         # imm = 0x9F6F38
181343bc8: 48 83 7b 18 0f              	cmpq	$0xf, 0x18(%rbx)
181343bcd: 76 03                       	jbe	0x181343bd2 <.helpTxt+0x5bd2>
181343bcf: 48 8b 1b                    	movq	(%rbx), %rbx
181343bd2: 4c 8b 05 47 d4 01 00        	movq	0x1d447(%rip), %r8      # 0x181361020
181343bd9: 4d 85 c0                    	testq	%r8, %r8
181343bdc: 74 16                       	je	0x181343bf4 <.helpTxt+0x5bf4>
181343bde: 48 8b 05 2b d4 01 00        	movq	0x1d42b(%rip), %rax     # 0x181361010
181343be5: 49 39 40 10                 	cmpq	%rax, 0x10(%r8)
181343be9: 74 2a                       	je	0x181343c15 <.helpTxt+0x5c15>
181343beb: 4d 8b 40 18                 	movq	0x18(%r8), %r8
181343bef: 4d 85 c0                    	testq	%r8, %r8
181343bf2: 75 f1                       	jne	0x181343be5 <.helpTxt+0x5be5>
181343bf4: 8b 05 06 d4 01 00           	movl	0x1d406(%rip), %eax     # 0x181361000
181343bfa: 48 8b cf                    	movq	%rdi, %rcx
181343bfd: 48 2b f0                    	subq	%rax, %rsi
181343c00: 48 8d 86 f0 8d 2b 00        	leaq	0x2b8df0(%rsi), %rax
181343c07: 48 8b 5c 24 10              	movq	0x10(%rsp), %rbx
181343c0c: 48 8b 74 24 18              	movq	0x18(%rsp), %rsi
181343c11: 5f                          	popq	%rdi
181343c12: 48 ff e0                    	jmpq	*%rax
181343c15: 4d 85 c0                    	testq	%r8, %r8
181343c18: 74 da                       	je	0x181343bf4 <.helpTxt+0x5bf4>
181343c1a: 45 8b 58 04                 	movl	0x4(%r8), %r11d
181343c1e: 45 33 c9                    	xorl	%r9d, %r9d
181343c21: 45 85 db                    	testl	%r11d, %r11d
181343c24: 74 ce                       	je	0x181343bf4 <.helpTxt+0x5bf4>
181343c26: 66 66 0f 1f 84 00 00 00 00 00       	nopw	(%rax,%rax)
181343c30: 41 8b c1                    	movl	%r9d, %eax
181343c33: 4c 69 d0 08 01 00 00        	imulq	$0x108, %rax, %r10      # imm = 0x108
181343c3a: 48 8b c7                    	movq	%rdi, %rax
181343c3d: 4d 03 d0                    	addq	%r8, %r10
181343c40: 49 8d 92 a1 00 00 00        	leaq	0xa1(%r10), %rdx
181343c47: 0f b6 0a                    	movzbl	(%rdx), %ecx
181343c4a: 84 c9                       	testb	%cl, %cl
181343c4c: 74 14                       	je	0x181343c62 <.helpTxt+0x5c62>
181343c4e: 66 90                       	nop
181343c50: 3a 08                       	cmpb	(%rax), %cl
181343c52: 75 0e                       	jne	0x181343c62 <.helpTxt+0x5c62>
181343c54: 0f b6 4a 01                 	movzbl	0x1(%rdx), %ecx
181343c58: 48 ff c2                    	incq	%rdx
181343c5b: 48 ff c0                    	incq	%rax
181343c5e: 84 c9                       	testb	%cl, %cl
181343c60: 75 ee                       	jne	0x181343c50 <.helpTxt+0x5c50>
181343c62: 0f b6 00                    	movzbl	(%rax), %eax
181343c65: 38 02                       	cmpb	%al, (%rdx)
181343c67: 75 30                       	jne	0x181343c99 <.helpTxt+0x5c99>
181343c69: 41 0f b6 42 20              	movzbl	0x20(%r10), %eax
181343c6e: 49 8d 52 20                 	leaq	0x20(%r10), %rdx
181343c72: 48 8b cb                    	movq	%rbx, %rcx
181343c75: 84 c0                       	testb	%al, %al
181343c77: 74 19                       	je	0x181343c92 <.helpTxt+0x5c92>
181343c79: 0f 1f 80 00 00 00 00        	nopl	(%rax)
181343c80: 3a 01                       	cmpb	(%rcx), %al
181343c82: 75 0e                       	jne	0x181343c92 <.helpTxt+0x5c92>
181343c84: 0f b6 42 01                 	movzbl	0x1(%rdx), %eax
181343c88: 48 ff c2                    	incq	%rdx
181343c8b: 48 ff c1                    	incq	%rcx
181343c8e: 84 c0                       	testb	%al, %al
181343c90: 75 ee                       	jne	0x181343c80 <.helpTxt+0x5c80>
181343c92: 0f b6 01                    	movzbl	(%rcx), %eax
181343c95: 38 02                       	cmpb	%al, (%rdx)
181343c97: 74 0d                       	je	0x181343ca6 <.helpTxt+0x5ca6>
181343c99: 41 ff c1                    	incl	%r9d
181343c9c: 45 3b cb                    	cmpl	%r11d, %r9d
181343c9f: 72 8f                       	jb	0x181343c30 <.helpTxt+0x5c30>
181343ca1: e9 4e ff ff ff              	jmp	0x181343bf4 <.helpTxt+0x5bf4>
181343ca6: 41 8b 82 24 01 00 00        	movl	0x124(%r10), %eax
181343cad: b9 fe ff ff ff              	movl	$0xfffffffe, %ecx       # imm = 0xFFFFFFFE
181343cb2: 48 8b 5c 24 10              	movq	0x10(%rsp), %rbx
181343cb7: 85 c0                       	testl	%eax, %eax
181343cb9: 48 8b 74 24 18              	movq	0x18(%rsp), %rsi
181343cbe: 0f 48 c1                    	cmovsl	%ecx, %eax
181343cc1: 5f                          	popq	%rdi
181343cc2: c3                          	retq
181343cc3: cc                          	int3
181343cc4: cc                          	int3
181343cc5: cc                          	int3
181343cc6: cc                          	int3
181343cc7: cc                          	int3
181343cc8: cc                          	int3
181343cc9: cc                          	int3
181343cca: cc                          	int3
181343ccb: cc                          	int3
181343ccc: cc                          	int3
181343ccd: cc                          	int3
181343cce: cc                          	int3
181343ccf: cc                          	int3
181343cd0: 40 53                       	pushq	%rbx
181343cd2: 56                          	pushq	%rsi
181343cd3: 41 56                       	pushq	%r14
181343cd5: 48 81 ec b0 00 00 00        	subq	$0xb0, %rsp
181343cdc: 48 8b d9                    	movq	%rcx, %rbx
181343cdf: e8 8c e8 ff ff              	callq	0x181342570 <.helpTxt+0x4570>
181343ce4: 4c 8d 35 15 d3 01 00        	leaq	0x1d315(%rip), %r14     # 0x181361000
181343ceb: 48 8b f0                    	movq	%rax, %rsi
181343cee: 48 85 c0                    	testq	%rax, %rax
181343cf1: 49 8b c6                    	movq	%r14, %rax
181343cf4: 75 41                       	jne	0x181343d37 <.helpTxt+0x5d37>
181343cf6: 8b 15 04 d3 01 00           	movl	0x1d304(%rip), %edx     # 0x181361000
181343cfc: 48 8b cb                    	movq	%rbx, %rcx
181343cff: 48 2b c2                    	subq	%rdx, %rax
181343d02: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181343d08: ff d0                       	callq	*%rax
181343d0a: 8b 05 f0 d2 01 00           	movl	0x1d2f0(%rip), %eax     # 0x181361000
181343d10: 48 8d 15 b9 b6 01 00        	leaq	0x1b6b9(%rip), %rdx     # 0x18135f3d0
181343d17: 4c 2b f0                    	subq	%rax, %r14
181343d1a: 48 8b cb                    	movq	%rbx, %rcx
181343d1d: 49 8d 86 30 f5 47 00        	leaq	0x47f530(%r14), %rax
181343d24: ff d0                       	callq	*%rax
181343d26: b8 02 00 00 00              	movl	$0x2, %eax
181343d2b: 48 81 c4 b0 00 00 00        	addq	$0xb0, %rsp
181343d32: 41 5e                       	popq	%r14
181343d34: 5e                          	popq	%rsi
181343d35: 5b                          	popq	%rbx
181343d36: c3                          	retq
181343d37: 8b 0d c3 d2 01 00           	movl	0x1d2c3(%rip), %ecx     # 0x181361000
181343d3d: ba 02 00 00 00              	movl	$0x2, %edx
181343d42: 48 2b c1                    	subq	%rcx, %rax
181343d45: 48 89 bc 24 d8 00 00 00     	movq	%rdi, 0xd8(%rsp)
181343d4d: 48 05 00 39 05 00           	addq	$0x53900, %rax          # imm = 0x53900
181343d53: 48 8b cb                    	movq	%rbx, %rcx
181343d56: ff d0                       	callq	*%rax
181343d58: 48 8b f8                    	movq	%rax, %rdi
181343d5b: 48 b9 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rcx # imm = 0x7FFFFFFDFFFF
181343d65: 48 05 00 00 ff ff           	addq	$-0x10000, %rax         # imm = 0xFFFF0000
181343d6b: 48 3b c1                    	cmpq	%rcx, %rax
181343d6e: 8b 0d 8c d2 01 00           	movl	0x1d28c(%rip), %ecx     # 0x181361000
181343d74: 49 8b c6                    	movq	%r14, %rax
181343d77: 0f 87 ff 03 00 00           	ja	0x18134417c <.helpTxt+0x617c>
181343d7d: 48 2b c1                    	subq	%rcx, %rax
181343d80: 48 89 ac 24 d0 00 00 00     	movq	%rbp, 0xd0(%rsp)
181343d88: 48 05 40 e1 47 00           	addq	$0x47e140, %rax         # imm = 0x47E140
181343d8e: 4c 89 a4 24 e0 00 00 00     	movq	%r12, 0xe0(%rsp)
181343d96: ba 03 00 00 00              	movl	$0x3, %edx
181343d9b: 4c 89 bc 24 e8 00 00 00     	movq	%r15, 0xe8(%rsp)
181343da3: 48 8b cb                    	movq	%rbx, %rcx
181343da6: ff d0                       	callq	*%rax
181343da8: 8b 05 52 d2 01 00           	movl	0x1d252(%rip), %eax     # 0x181361000
181343dae: 49 8b d6                    	movq	%r14, %rdx
181343db1: 44 8b 7f 04                 	movl	0x4(%rdi), %r15d
181343db5: 48 2b d0                    	subq	%rax, %rdx
181343db8: 8b 05 42 d2 01 00           	movl	0x1d242(%rip), %eax     # 0x181361000
181343dbe: 4d 8b e6                    	movq	%r14, %r12
181343dc1: 4c 2b e0                    	subq	%rax, %r12
181343dc4: 4d 8b d6                    	movq	%r14, %r10
181343dc7: 8b 05 33 d2 01 00           	movl	0x1d233(%rip), %eax     # 0x181361000
181343dcd: 48 81 c2 f0 f4 47 00        	addq	$0x47f4f0, %rdx         # imm = 0x47F4F0
181343dd4: 4c 2b d0                    	subq	%rax, %r10
181343dd7: 49 81 c4 70 f2 47 00        	addq	$0x47f270, %r12         # imm = 0x47F270
181343dde: f2 0f 2c e8                 	cvttsd2si	%xmm0, %ebp
181343de2: 49 81 c2 30 f5 47 00        	addq	$0x47f530, %r10         # imm = 0x47F530
181343de9: 85 ed                       	testl	%ebp, %ebp
181343deb: 75 3e                       	jne	0x181343e2b <.helpTxt+0x5e2b>
181343ded: 0f 57 c9                    	xorps	%xmm1, %xmm1
181343df0: f2 49 0f 2a cf              	cvtsi2sd	%r15, %xmm1
181343df5: 48 8b cb                    	movq	%rbx, %rcx
181343df8: ff d2                       	callq	*%rdx
181343dfa: b8 01 00 00 00              	movl	$0x1, %eax
181343dff: 4c 8b a4 24 e0 00 00 00     	movq	0xe0(%rsp), %r12
181343e07: 48 8b ac 24 d0 00 00 00     	movq	0xd0(%rsp), %rbp
181343e0f: 4c 8b bc 24 e8 00 00 00     	movq	0xe8(%rsp), %r15
181343e17: 48 8b bc 24 d8 00 00 00     	movq	0xd8(%rsp), %rdi
181343e1f: 48 81 c4 b0 00 00 00        	addq	$0xb0, %rsp
181343e26: 41 5e                       	popq	%r14
181343e28: 5e                          	popq	%rsi
181343e29: 5b                          	popq	%rbx
181343e2a: c3                          	retq
181343e2b: 83 fd 01                    	cmpl	$0x1, %ebp
181343e2e: 75 0c                       	jne	0x181343e3c <.helpTxt+0x5e3c>
181343e30: 8b 07                       	movl	(%rdi), %eax
181343e32: 0f 57 c9                    	xorps	%xmm1, %xmm1
181343e35: f2 48 0f 2a c8              	cvtsi2sd	%rax, %xmm1
181343e3a: eb b9                       	jmp	0x181343df5 <.helpTxt+0x5df5>
181343e3c: 8d 45 fe                    	leal	-0x2(%rbp), %eax
181343e3f: 83 f8 01                    	cmpl	$0x1, %eax
181343e42: 0f 86 fa 02 00 00           	jbe	0x181344142 <.helpTxt+0x6142>
181343e48: 83 fd 04                    	cmpl	$0x4, %ebp
181343e4b: 75 65                       	jne	0x181343eb2 <.helpTxt+0x5eb2>
181343e4d: 44 8b 46 08                 	movl	0x8(%rsi), %r8d
181343e51: 33 c9                       	xorl	%ecx, %ecx
181343e53: 44 8b 0f                    	movl	(%rdi), %r9d
181343e56: 45 85 c0                    	testl	%r8d, %r8d
181343e59: 74 1f                       	je	0x181343e7a <.helpTxt+0x5e7a>
181343e5b: 0f 1f 44 00 00              	nopl	(%rax,%rax)
181343e60: 8b c1                       	movl	%ecx, %eax
181343e62: 48 69 d0 c8 00 00 00        	imulq	$0xc8, %rax, %rdx
181343e69: 44 39 8c 32 20 84 00 00     	cmpl	%r9d, 0x8420(%rdx,%rsi)
181343e71: 74 20                       	je	0x181343e93 <.helpTxt+0x5e93>
181343e73: ff c1                       	incl	%ecx
181343e75: 41 3b c8                    	cmpl	%r8d, %ecx
181343e78: 72 e6                       	jb	0x181343e60 <.helpTxt+0x5e60>
181343e7a: 48 83 7f 60 0f              	cmpq	$0xf, 0x60(%rdi)
181343e7f: 48 8d 57 48                 	leaq	0x48(%rdi), %rdx
181343e83: 76 03                       	jbe	0x181343e88 <.helpTxt+0x5e88>
181343e85: 48 8b 12                    	movq	(%rdx), %rdx
181343e88: 48 8b cb                    	movq	%rbx, %rcx
181343e8b: 41 ff d2                    	callq	*%r10
181343e8e: e9 67 ff ff ff              	jmp	0x181343dfa <.helpTxt+0x5dfa>
181343e93: 80 bc 32 24 84 00 00 00     	cmpb	$0x0, 0x8424(%rdx,%rsi)
181343e9b: 74 dd                       	je	0x181343e7a <.helpTxt+0x5e7a>
181343e9d: 48 81 c2 25 84 00 00        	addq	$0x8425, %rdx           # imm = 0x8425
181343ea4: 48 8b cb                    	movq	%rbx, %rcx
181343ea7: 48 03 d6                    	addq	%rsi, %rdx
181343eaa: 41 ff d2                    	callq	*%r10
181343ead: e9 48 ff ff ff              	jmp	0x181343dfa <.helpTxt+0x5dfa>
181343eb2: 83 fd 05                    	cmpl	$0x5, %ebp
181343eb5: 75 27                       	jne	0x181343ede <.helpTxt+0x5ede>
181343eb7: 8b 05 43 d1 01 00           	movl	0x1d143(%rip), %eax     # 0x181361000
181343ebd: 48 8b d7                    	movq	%rdi, %rdx
181343ec0: 48 8b 4e 10                 	movq	0x10(%rsi), %rcx
181343ec4: 4c 2b f0                    	subq	%rax, %r14
181343ec7: 49 8d 86 90 7d 09 00        	leaq	0x97d90(%r14), %rax
181343ece: ff d0                       	callq	*%rax
181343ed0: 0f b6 d0                    	movzbl	%al, %edx
181343ed3: 48 8b cb                    	movq	%rbx, %rcx
181343ed6: 41 ff d4                    	callq	*%r12
181343ed9: e9 1c ff ff ff              	jmp	0x181343dfa <.helpTxt+0x5dfa>
181343ede: 83 fd 06                    	cmpl	$0x6, %ebp
181343ee1: 75 18                       	jne	0x181343efb <.helpTxt+0x5efb>
181343ee3: 33 c9                       	xorl	%ecx, %ecx
181343ee5: 38 8f 08 02 00 00           	cmpb	%cl, 0x208(%rdi)
181343eeb: 0f 95 c1                    	setne	%cl
181343eee: 8b d1                       	movl	%ecx, %edx
181343ef0: 48 8b cb                    	movq	%rbx, %rcx
181343ef3: 41 ff d4                    	callq	*%r12
181343ef6: e9 ff fe ff ff              	jmp	0x181343dfa <.helpTxt+0x5dfa>
181343efb: 8d 45 f9                    	leal	-0x7(%rbp), %eax
181343efe: 83 f8 01                    	cmpl	$0x1, %eax
181343f01: 0f 86 25 01 00 00           	jbe	0x18134402c <.helpTxt+0x602c>
181343f07: 8d 45 f7                    	leal	-0x9(%rbp), %eax
181343f0a: 83 f8 01                    	cmpl	$0x1, %eax
181343f0d: 76 68                       	jbe	0x181343f77 <.helpTxt+0x5f77>
181343f0f: 83 fd 0b                    	cmpl	$0xb, %ebp
181343f12: 75 4f                       	jne	0x181343f63 <.helpTxt+0x5f63>
181343f14: 44 8b 46 08                 	movl	0x8(%rsi), %r8d
181343f18: 33 c9                       	xorl	%ecx, %ecx
181343f1a: 44 8b 0f                    	movl	(%rdi), %r9d
181343f1d: 45 85 c0                    	testl	%r8d, %r8d
181343f20: 74 1a                       	je	0x181343f3c <.helpTxt+0x5f3c>
181343f22: 8b c1                       	movl	%ecx, %eax
181343f24: 48 69 d0 c8 00 00 00        	imulq	$0xc8, %rax, %rdx
181343f2b: 44 39 8c 32 20 84 00 00     	cmpl	%r9d, 0x8420(%rdx,%rsi)
181343f33: 74 19                       	je	0x181343f4e <.helpTxt+0x5f4e>
181343f35: ff c1                       	incl	%ecx
181343f37: 41 3b c8                    	cmpl	%r8d, %ecx
181343f3a: 72 e6                       	jb	0x181343f22 <.helpTxt+0x5f22>
181343f3c: 48 8d 15 b3 b5 01 00        	leaq	0x1b5b3(%rip), %rdx     # 0x18135f4f6
181343f43: 48 8b cb                    	movq	%rbx, %rcx
181343f46: 41 ff d2                    	callq	*%r10
181343f49: e9 ac fe ff ff              	jmp	0x181343dfa <.helpTxt+0x5dfa>
181343f4e: 48 81 c2 a6 84 00 00        	addq	$0x84a6, %rdx           # imm = 0x84A6
181343f55: 48 8b cb                    	movq	%rbx, %rcx
181343f58: 48 03 d6                    	addq	%rsi, %rdx
181343f5b: 41 ff d2                    	callq	*%r10
181343f5e: e9 97 fe ff ff              	jmp	0x181343dfa <.helpTxt+0x5dfa>
181343f63: 48 8d 15 8e b5 01 00        	leaq	0x1b58e(%rip), %rdx     # 0x18135f4f8
181343f6a: 48 8b cb                    	movq	%rbx, %rcx
181343f6d: e8 2e e3 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
181343f72: e9 88 fe ff ff              	jmp	0x181343dff <.helpTxt+0x5dff>
181343f77: b8 80 00 00 00              	movl	$0x80, %eax
181343f7c: 4c 8d 44 24 20              	leaq	0x20(%rsp), %r8
181343f81: 41 b9 40 00 00 00           	movl	$0x40, %r9d
181343f87: 83 fd 09                    	cmpl	$0x9, %ebp
181343f8a: ba 04 00 00 00              	movl	$0x4, %edx
181343f8f: 48 8b cb                    	movq	%rbx, %rcx
181343f92: 44 0f 44 c8                 	cmovel	%eax, %r9d
181343f96: e8 75 e7 ff ff              	callq	0x181342710 <.helpTxt+0x4710>
181343f9b: 84 c0                       	testb	%al, %al
181343f9d: 75 14                       	jne	0x181343fb3 <.helpTxt+0x5fb3>
181343f9f: 48 8d 15 12 b5 01 00        	leaq	0x1b512(%rip), %rdx     # 0x18135f4b8
181343fa6: 48 8b cb                    	movq	%rbx, %rcx
181343fa9: e8 f2 e2 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
181343fae: e9 4c fe ff ff              	jmp	0x181343dff <.helpTxt+0x5dff>
181343fb3: 8b 17                       	movl	(%rdi), %edx
181343fb5: 41 b0 01                    	movb	$0x1, %r8b
181343fb8: 48 8b ce                    	movq	%rsi, %rcx
181343fbb: e8 c0 e6 ff ff              	callq	0x181342680 <.helpTxt+0x4680>
181343fc0: 4c 8b c0                    	movq	%rax, %r8
181343fc3: 48 85 c0                    	testq	%rax, %rax
181343fc6: 75 14                       	jne	0x181343fdc <.helpTxt+0x5fdc>
181343fc8: 48 8d 15 09 b5 01 00        	leaq	0x1b509(%rip), %rdx     # 0x18135f4d8
181343fcf: 48 8b cb                    	movq	%rbx, %rcx
181343fd2: e8 c9 e2 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
181343fd7: e9 23 fe ff ff              	jmp	0x181343dff <.helpTxt+0x5dff>
181343fdc: 83 fd 09                    	cmpl	$0x9, %ebp
181343fdf: 48 8d 54 24 20              	leaq	0x20(%rsp), %rdx
181343fe4: b9 86 00 00 00              	movl	$0x86, %ecx
181343fe9: b8 05 00 00 00              	movl	$0x5, %eax
181343fee: 0f 45 c1                    	cmovnel	%ecx, %eax
181343ff1: 4a 8d 0c 00                 	leaq	(%rax,%r8), %rcx
181343ff5: 48 2b d1                    	subq	%rcx, %rdx
181343ff8: 0f 1f 84 00 00 00 00 00     	nopl	(%rax,%rax)
181344000: 0f b6 04 0a                 	movzbl	(%rdx,%rcx), %eax
181344004: 88 01                       	movb	%al, (%rcx)
181344006: 48 8d 49 01                 	leaq	0x1(%rcx), %rcx
18134400a: 84 c0                       	testb	%al, %al
18134400c: 75 f2                       	jne	0x181344000 <.helpTxt+0x6000>
18134400e: 83 fd 09                    	cmpl	$0x9, %ebp
181344011: 0f 85 07 01 00 00           	jne	0x18134411e <.helpTxt+0x611e>
181344017: ba 01 00 00 00              	movl	$0x1, %edx
18134401c: 41 c6 40 04 01              	movb	$0x1, 0x4(%r8)
181344021: 48 8b cb                    	movq	%rbx, %rcx
181344024: 41 ff d4                    	callq	*%r12
181344027: e9 ce fd ff ff              	jmp	0x181343dfa <.helpTxt+0x5dfa>
18134402c: 41 8d 47 ff                 	leal	-0x1(%r15), %eax
181344030: 48 8b cb                    	movq	%rbx, %rcx
181344033: 83 f8 01                    	cmpl	$0x1, %eax
181344036: 76 11                       	jbe	0x181344049 <.helpTxt+0x6049>
181344038: 48 8d 15 21 b4 01 00        	leaq	0x1b421(%rip), %rdx     # 0x18135f460
18134403f: e8 5c e2 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
181344044: e9 b6 fd ff ff              	jmp	0x181343dff <.helpTxt+0x5dff>
181344049: 8b 05 b1 cf 01 00           	movl	0x1cfb1(%rip), %eax     # 0x181361000
18134404f: ba 04 00 00 00              	movl	$0x4, %edx
181344054: 4c 2b f0                    	subq	%rax, %r14
181344057: 49 8d 86 40 e1 47 00        	leaq	0x47e140(%r14), %rax
18134405e: ff d0                       	callq	*%rax
181344060: 66 0f 2f 05 58 b6 01 00     	comisd	0x1b658(%rip), %xmm0    # 0x18135f6c0
181344068: 0f 82 c0 00 00 00           	jb	0x18134412e <.helpTxt+0x612e>
18134406e: f2 0f 10 0d 32 b6 01 00     	movsd	0x1b632(%rip), %xmm1    # 0x18135f6a8
181344076: 66 0f 2f c8                 	comisd	%xmm0, %xmm1
18134407a: 0f 82 ae 00 00 00           	jb	0x18134412e <.helpTxt+0x612e>
181344080: 48 8d 47 74                 	leaq	0x74(%rdi), %rax
181344084: f2 0f 5a c0                 	cvtsd2ss	%xmm0, %xmm0
181344088: 83 fd 07                    	cmpl	$0x7, %ebp
18134408b: 75 05                       	jne	0x181344092 <.helpTxt+0x6092>
18134408d: 0f 28 c8                    	movaps	%xmm0, %xmm1
181344090: eb 09                       	jmp	0x18134409b <.helpTxt+0x609b>
181344092: f3 0f 10 08                 	movss	(%rax), %xmm1
181344096: 83 fd 08                    	cmpl	$0x8, %ebp
181344099: 74 05                       	je	0x1813440a0 <.helpTxt+0x60a0>
18134409b: f3 0f 10 47 78              	movss	0x78(%rdi), %xmm0
1813440a0: 0f 2f c1                    	comiss	%xmm1, %xmm0
1813440a3: 77 14                       	ja	0x1813440b9 <.helpTxt+0x60b9>
1813440a5: 48 8d 15 ec b3 01 00        	leaq	0x1b3ec(%rip), %rdx     # 0x18135f498
1813440ac: 48 8b cb                    	movq	%rbx, %rcx
1813440af: e8 ec e1 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
1813440b4: e9 46 fd ff ff              	jmp	0x181343dff <.helpTxt+0x5dff>
1813440b9: f3 0f 11 08                 	movss	%xmm1, (%rax)
1813440bd: f3 0f 11 47 78              	movss	%xmm0, 0x78(%rdi)
1813440c2: 41 83 ff 01                 	cmpl	$0x1, %r15d
1813440c6: 75 40                       	jne	0x181344108 <.helpTxt+0x6108>
1813440c8: 8b 47 6c                    	movl	0x6c(%rdi), %eax
1813440cb: 66 0f 6e d0                 	movd	%eax, %xmm2
1813440cf: 0f 5b d2                    	cvtdq2ps	%xmm2, %xmm2
1813440d2: 0f 2f ca                    	comiss	%xmm2, %xmm1
1813440d5: 76 15                       	jbe	0x1813440ec <.helpTxt+0x60ec>
1813440d7: f3 0f 2c c1                 	cvttss2si	%xmm1, %eax
1813440db: 41 8b d7                    	movl	%r15d, %edx
1813440de: 48 8b cb                    	movq	%rbx, %rcx
1813440e1: 89 47 6c                    	movl	%eax, 0x6c(%rdi)
1813440e4: 41 ff d4                    	callq	*%r12
1813440e7: e9 0e fd ff ff              	jmp	0x181343dfa <.helpTxt+0x5dfa>
1813440ec: 0f 2f d0                    	comiss	%xmm0, %xmm2
1813440ef: 76 04                       	jbe	0x1813440f5 <.helpTxt+0x60f5>
1813440f1: f3 0f 2c c0                 	cvttss2si	%xmm0, %eax
1813440f5: ba 01 00 00 00              	movl	$0x1, %edx
1813440fa: 89 47 6c                    	movl	%eax, 0x6c(%rdi)
1813440fd: 48 8b cb                    	movq	%rbx, %rcx
181344100: 41 ff d4                    	callq	*%r12
181344103: e9 f2 fc ff ff              	jmp	0x181343dfa <.helpTxt+0x5dfa>
181344108: f3 0f 10 57 70              	movss	0x70(%rdi), %xmm2
18134410d: 0f 2f ca                    	comiss	%xmm2, %xmm1
181344110: 77 07                       	ja	0x181344119 <.helpTxt+0x6119>
181344112: f3 0f 5d c2                 	minss	%xmm2, %xmm0
181344116: 0f 28 c8                    	movaps	%xmm0, %xmm1
181344119: f3 0f 11 4f 70              	movss	%xmm1, 0x70(%rdi)
18134411e: ba 01 00 00 00              	movl	$0x1, %edx
181344123: 48 8b cb                    	movq	%rbx, %rcx
181344126: 41 ff d4                    	callq	*%r12
181344129: e9 cc fc ff ff              	jmp	0x181343dfa <.helpTxt+0x5dfa>
18134412e: 48 8d 15 4b b3 01 00        	leaq	0x1b34b(%rip), %rdx     # 0x18135f480
181344135: 48 8b cb                    	movq	%rbx, %rcx
181344138: e8 63 e1 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
18134413d: e9 bd fc ff ff              	jmp	0x181343dff <.helpTxt+0x5dff>
181344142: 41 8d 47 ff                 	leal	-0x1(%r15), %eax
181344146: 83 f8 01                    	cmpl	$0x1, %eax
181344149: 76 14                       	jbe	0x18134415f <.helpTxt+0x615f>
18134414b: 48 8d 15 0e b3 01 00        	leaq	0x1b30e(%rip), %rdx     # 0x18135f460
181344152: 48 8b cb                    	movq	%rbx, %rcx
181344155: e8 46 e1 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
18134415a: e9 a0 fc ff ff              	jmp	0x181343dff <.helpTxt+0x5dff>
18134415f: 83 fd 02                    	cmpl	$0x2, %ebp
181344162: b8 78 00 00 00              	movl	$0x78, %eax
181344167: b9 74 00 00 00              	movl	$0x74, %ecx
18134416c: 0f 44 c1                    	cmovel	%ecx, %eax
18134416f: f3 0f 10 0c 38              	movss	(%rax,%rdi), %xmm1
181344174: 0f 5a c9                    	cvtps2pd	%xmm1, %xmm1
181344177: e9 79 fc ff ff              	jmp	0x181343df5 <.helpTxt+0x5df5>
18134417c: 48 2b c1                    	subq	%rcx, %rax
18134417f: 48 8b cb                    	movq	%rbx, %rcx
181344182: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181344188: ff d0                       	callq	*%rax
18134418a: 8b 05 70 ce 01 00           	movl	0x1ce70(%rip), %eax     # 0x181361000
181344190: 48 8d 15 b1 b2 01 00        	leaq	0x1b2b1(%rip), %rdx     # 0x18135f448
181344197: 4c 2b f0                    	subq	%rax, %r14
18134419a: 48 8b cb                    	movq	%rbx, %rcx
18134419d: 49 8d 86 30 f5 47 00        	leaq	0x47f530(%r14), %rax
1813441a4: ff d0                       	callq	*%rax
1813441a6: b8 02 00 00 00              	movl	$0x2, %eax
1813441ab: e9 67 fc ff ff              	jmp	0x181343e17 <.helpTxt+0x5e17>
1813441b0: 48 83 ec 28                 	subq	$0x28, %rsp
1813441b4: 8b 15 46 ce 01 00           	movl	0x1ce46(%rip), %edx     # 0x181361000
1813441ba: 48 8d 05 3f ce 01 00        	leaq	0x1ce3f(%rip), %rax     # 0x181361000
1813441c1: 48 2b c2                    	subq	%rdx, %rax
1813441c4: 4c 8d 05 d5 b1 01 00        	leaq	0x1b1d5(%rip), %r8      # 0x18135f3a0
1813441cb: 48 05 c0 e2 47 00           	addq	$0x47e2c0, %rax         # imm = 0x47E2C0
1813441d1: ba 01 00 00 00              	movl	$0x1, %edx
1813441d6: ff d0                       	callq	*%rax
1813441d8: 4c 8b c0                    	movq	%rax, %r8
1813441db: 48 85 c0                    	testq	%rax, %rax
1813441de: 74 51                       	je	0x181344231 <.helpTxt+0x6231>
1813441e0: 81 38 32 4e 45 4d           	cmpl	$0x4d454e32, (%rax)     # imm = 0x4D454E32
1813441e6: 75 49                       	jne	0x181344231 <.helpTxt+0x6231>
1813441e8: 48 8b 0d 31 ce 01 00        	movq	0x1ce31(%rip), %rcx     # 0x181361020
1813441ef: 48 8d 15 2a ce 01 00        	leaq	0x1ce2a(%rip), %rdx     # 0x181361020
1813441f6: 48 85 c9                    	testq	%rcx, %rcx
1813441f9: 74 17                       	je	0x181344212 <.helpTxt+0x6212>
1813441fb: 0f 1f 44 00 00              	nopl	(%rax,%rax)
181344200: 49 3b c8                    	cmpq	%r8, %rcx
181344203: 74 0d                       	je	0x181344212 <.helpTxt+0x6212>
181344205: 48 8d 51 18                 	leaq	0x18(%rcx), %rdx
181344209: 48 8b 49 18                 	movq	0x18(%rcx), %rcx
18134420d: 48 85 c9                    	testq	%rcx, %rcx
181344210: 75 ee                       	jne	0x181344200 <.helpTxt+0x6200>
181344212: 48 83 3a 00                 	cmpq	$0x0, (%rdx)
181344216: 74 07                       	je	0x18134421f <.helpTxt+0x621f>
181344218: 48 8b 40 18                 	movq	0x18(%rax), %rax
18134421c: 48 89 02                    	movq	%rax, (%rdx)
18134421f: 33 c0                       	xorl	%eax, %eax
181344221: 41 89 00                    	movl	%eax, (%r8)
181344224: 49 89 40 10                 	movq	%rax, 0x10(%r8)
181344228: 49 89 40 18                 	movq	%rax, 0x18(%r8)
18134422c: 48 83 c4 28                 	addq	$0x28, %rsp
181344230: c3                          	retq
181344231: 33 c0                       	xorl	%eax, %eax
181344233: 48 83 c4 28                 	addq	$0x28, %rsp
181344237: c3                          	retq
181344238: cc                          	int3
181344239: cc                          	int3
18134423a: cc                          	int3
18134423b: cc                          	int3
18134423c: cc                          	int3
18134423d: cc                          	int3
18134423e: cc                          	int3
18134423f: cc                          	int3
181344240: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
181344245: 48 89 74 24 10              	movq	%rsi, 0x10(%rsp)
18134424a: 57                          	pushq	%rdi
18134424b: 48 81 ec 40 01 00 00        	subq	$0x140, %rsp            # imm = 0x140
181344252: 48 8b f9                    	movq	%rcx, %rdi
181344255: e8 16 e3 ff ff              	callq	0x181342570 <.helpTxt+0x4570>
18134425a: 48 8b d8                    	movq	%rax, %rbx
18134425d: 48 8b cf                    	movq	%rdi, %rcx
181344260: 48 85 c0                    	testq	%rax, %rax
181344263: 75 27                       	jne	0x18134428c <.helpTxt+0x628c>
181344265: 8b 15 95 cd 01 00           	movl	0x1cd95(%rip), %edx     # 0x181361000
18134426b: 48 8d 35 8e cd 01 00        	leaq	0x1cd8e(%rip), %rsi     # 0x181361000
181344272: 48 8b c6                    	movq	%rsi, %rax
181344275: 48 2b c2                    	subq	%rdx, %rax
181344278: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
18134427e: ff d0                       	callq	*%rax
181344280: 48 8d 15 49 b1 01 00        	leaq	0x1b149(%rip), %rdx     # 0x18135f3d0
181344287: e9 39 02 00 00              	jmp	0x1813444c5 <.helpTxt+0x64c5>
18134428c: 41 b9 80 00 00 00           	movl	$0x80, %r9d
181344292: 4c 8d 84 24 b0 00 00 00     	leaq	0xb0(%rsp), %r8
18134429a: ba 02 00 00 00              	movl	$0x2, %edx
18134429f: e8 6c e4 ff ff              	callq	0x181342710 <.helpTxt+0x4710>
1813442a4: 84 c0                       	testb	%al, %al
1813442a6: 0f 84 f4 01 00 00           	je	0x1813444a0 <.helpTxt+0x64a0>
1813442ac: 41 b9 80 00 00 00           	movl	$0x80, %r9d
1813442b2: 4c 8d 44 24 20              	leaq	0x20(%rsp), %r8
1813442b7: ba 03 00 00 00              	movl	$0x3, %edx
1813442bc: 48 8b cf                    	movq	%rdi, %rcx
1813442bf: e8 4c e4 ff ff              	callq	0x181342710 <.helpTxt+0x4710>
1813442c4: 84 c0                       	testb	%al, %al
1813442c6: 0f 84 d4 01 00 00           	je	0x1813444a0 <.helpTxt+0x64a0>
1813442cc: 8b 0d 2e cd 01 00           	movl	0x1cd2e(%rip), %ecx     # 0x181361000
1813442d2: 48 8d 35 27 cd 01 00        	leaq	0x1cd27(%rip), %rsi     # 0x181361000
1813442d9: 48 8b c6                    	movq	%rsi, %rax
1813442dc: ba 04 00 00 00              	movl	$0x4, %edx
1813442e1: 48 2b c1                    	subq	%rcx, %rax
1813442e4: 48 8b cf                    	movq	%rdi, %rcx
1813442e7: 48 05 40 e1 47 00           	addq	$0x47e140, %rax         # imm = 0x47E140
1813442ed: ff d0                       	callq	*%rax
1813442ef: 66 0f 2e 05 c1 b3 01 00     	ucomisd	0x1b3c1(%rip), %xmm0    # 0x18135f6b8
1813442f7: 7a 02                       	jp	0x1813442fb <.helpTxt+0x62fb>
1813442f9: 74 1f                       	je	0x18134431a <.helpTxt+0x631a>
1813442fb: 0f 57 c9                    	xorps	%xmm1, %xmm1
1813442fe: 66 0f 2e c1                 	ucomisd	%xmm1, %xmm0
181344302: 7a 02                       	jp	0x181344306 <.helpTxt+0x6306>
181344304: 74 14                       	je	0x18134431a <.helpTxt+0x631a>
181344306: 66 0f 2e 05 8a b3 01 00     	ucomisd	0x1b38a(%rip), %xmm0    # 0x18135f698
18134430e: 0f 8a 7b 01 00 00           	jp	0x18134448f <.helpTxt+0x648f>
181344314: 0f 85 75 01 00 00           	jne	0x18134448f <.helpTxt+0x648f>
18134431a: 44 8b 5b 04                 	movl	0x4(%rbx), %r11d
18134431e: 45 33 c0                    	xorl	%r8d, %r8d
181344321: 45 85 db                    	testl	%r11d, %r11d
181344324: 0f 84 b0 00 00 00           	je	0x1813443da <.helpTxt+0x63da>
18134432a: 44 0f b6 8c 24 b0 00 00 00  	movzbl	0xb0(%rsp), %r9d
181344333: 44 0f b6 54 24 20           	movzbl	0x20(%rsp), %r10d
181344339: 0f 1f 80 00 00 00 00        	nopl	(%rax)
181344340: 41 8b c0                    	movl	%r8d, %eax
181344343: 48 8d 94 24 b0 00 00 00     	leaq	0xb0(%rsp), %rdx
18134434b: 48 69 c0 08 01 00 00        	imulq	$0x108, %rax, %rax      # imm = 0x108
181344352: 48 83 c0 20                 	addq	$0x20, %rax
181344356: 48 03 c3                    	addq	%rbx, %rax
181344359: 45 84 c9                    	testb	%r9b, %r9b
18134435c: 74 16                       	je	0x181344374 <.helpTxt+0x6374>
18134435e: 41 0f b6 c9                 	movzbl	%r9b, %ecx
181344362: 3a 08                       	cmpb	(%rax), %cl
181344364: 75 0e                       	jne	0x181344374 <.helpTxt+0x6374>
181344366: 0f b6 4a 01                 	movzbl	0x1(%rdx), %ecx
18134436a: 48 ff c2                    	incq	%rdx
18134436d: 48 ff c0                    	incq	%rax
181344370: 84 c9                       	testb	%cl, %cl
181344372: 75 ee                       	jne	0x181344362 <.helpTxt+0x6362>
181344374: 0f b6 00                    	movzbl	(%rax), %eax
181344377: 38 02                       	cmpb	%al, (%rdx)
181344379: 75 3e                       	jne	0x1813443b9 <.helpTxt+0x63b9>
18134437b: 41 8b c0                    	movl	%r8d, %eax
18134437e: 48 8d 54 24 20              	leaq	0x20(%rsp), %rdx
181344383: 48 69 c0 08 01 00 00        	imulq	$0x108, %rax, %rax      # imm = 0x108
18134438a: 48 05 a1 00 00 00           	addq	$0xa1, %rax
181344390: 48 03 c3                    	addq	%rbx, %rax
181344393: 45 84 d2                    	testb	%r10b, %r10b
181344396: 74 1a                       	je	0x1813443b2 <.helpTxt+0x63b2>
181344398: 41 0f b6 ca                 	movzbl	%r10b, %ecx
18134439c: 0f 1f 40 00                 	nopl	(%rax)
1813443a0: 3a 08                       	cmpb	(%rax), %cl
1813443a2: 75 0e                       	jne	0x1813443b2 <.helpTxt+0x63b2>
1813443a4: 0f b6 4a 01                 	movzbl	0x1(%rdx), %ecx
1813443a8: 48 ff c2                    	incq	%rdx
1813443ab: 48 ff c0                    	incq	%rax
1813443ae: 84 c9                       	testb	%cl, %cl
1813443b0: 75 ee                       	jne	0x1813443a0 <.helpTxt+0x63a0>
1813443b2: 0f b6 00                    	movzbl	(%rax), %eax
1813443b5: 38 02                       	cmpb	%al, (%rdx)
1813443b7: 74 0e                       	je	0x1813443c7 <.helpTxt+0x63c7>
1813443b9: 41 ff c0                    	incl	%r8d
1813443bc: 45 3b c3                    	cmpl	%r11d, %r8d
1813443bf: 0f 82 7b ff ff ff           	jb	0x181344340 <.helpTxt+0x6340>
1813443c5: eb 13                       	jmp	0x1813443da <.helpTxt+0x63da>
1813443c7: 41 8b c0                    	movl	%r8d, %eax
1813443ca: 4c 69 c0 08 01 00 00        	imulq	$0x108, %rax, %r8       # imm = 0x108
1813443d1: 49 83 c0 20                 	addq	$0x20, %r8
1813443d5: 4c 03 c3                    	addq	%rbx, %r8
1813443d8: 75 42                       	jne	0x18134441c <.helpTxt+0x641c>
1813443da: 8b 53 04                    	movl	0x4(%rbx), %edx
1813443dd: 81 fa 80 00 00 00           	cmpl	$0x80, %edx
1813443e3: 72 23                       	jb	0x181344408 <.helpTxt+0x6408>
1813443e5: 8b 0d 15 cc 01 00           	movl	0x1cc15(%rip), %ecx     # 0x181361000
1813443eb: 48 8b c6                    	movq	%rsi, %rax
1813443ee: 48 2b c1                    	subq	%rcx, %rax
1813443f1: 48 8b cf                    	movq	%rdi, %rcx
1813443f4: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
1813443fa: ff d0                       	callq	*%rax
1813443fc: 48 8d 15 1d b0 01 00        	leaq	0x1b01d(%rip), %rdx     # 0x18135f420
181344403: e9 bd 00 00 00              	jmp	0x1813444c5 <.helpTxt+0x64c5>
181344408: 4c 69 c2 08 01 00 00        	imulq	$0x108, %rdx, %r8       # imm = 0x108
18134440f: 8d 42 01                    	leal	0x1(%rdx), %eax
181344412: 49 83 c0 20                 	addq	$0x20, %r8
181344416: 89 43 04                    	movl	%eax, 0x4(%rbx)
181344419: 4c 03 c3                    	addq	%rbx, %r8
18134441c: 48 8d 94 24 b0 00 00 00     	leaq	0xb0(%rsp), %rdx
181344424: 49 8b c8                    	movq	%r8, %rcx
181344427: 49 2b d0                    	subq	%r8, %rdx
18134442a: 66 0f 1f 44 00 00           	nopw	(%rax,%rax)
181344430: 0f b6 04 11                 	movzbl	(%rcx,%rdx), %eax
181344434: 88 01                       	movb	%al, (%rcx)
181344436: 48 8d 49 01                 	leaq	0x1(%rcx), %rcx
18134443a: 84 c0                       	testb	%al, %al
18134443c: 75 f2                       	jne	0x181344430 <.helpTxt+0x6430>
18134443e: 48 8d 44 24 20              	leaq	0x20(%rsp), %rax
181344443: 49 8b d0                    	movq	%r8, %rdx
181344446: 48 2b d0                    	subq	%rax, %rdx
181344449: 48 8d 4c 24 20              	leaq	0x20(%rsp), %rcx
18134444e: 66 90                       	nop
181344450: 0f b6 01                    	movzbl	(%rcx), %eax
181344453: 88 84 11 81 00 00 00        	movb	%al, 0x81(%rcx,%rdx)
18134445a: 48 8d 49 01                 	leaq	0x1(%rcx), %rcx
18134445e: 84 c0                       	testb	%al, %al
181344460: 75 ee                       	jne	0x181344450 <.helpTxt+0x6450>
181344462: f2 0f 2c c0                 	cvttsd2si	%xmm0, %eax
181344466: ba 01 00 00 00              	movl	$0x1, %edx
18134446b: 48 8b cf                    	movq	%rdi, %rcx
18134446e: 41 89 80 04 01 00 00        	movl	%eax, 0x104(%r8)
181344475: 8b 05 85 cb 01 00           	movl	0x1cb85(%rip), %eax     # 0x181361000
18134447b: 48 2b f0                    	subq	%rax, %rsi
18134447e: 4c 8d 86 70 f2 47 00        	leaq	0x47f270(%rsi), %r8
181344485: 41 ff d0                    	callq	*%r8
181344488: b8 01 00 00 00              	movl	$0x1, %eax
18134448d: eb 50                       	jmp	0x1813444df <.helpTxt+0x64df>
18134448f: 48 8d 15 72 af 01 00        	leaq	0x1af72(%rip), %rdx     # 0x18135f408
181344496: 48 8b cf                    	movq	%rdi, %rcx
181344499: e8 02 de ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
18134449e: eb 3f                       	jmp	0x1813444df <.helpTxt+0x64df>
1813444a0: 8b 0d 5a cb 01 00           	movl	0x1cb5a(%rip), %ecx     # 0x181361000
1813444a6: 48 8d 35 53 cb 01 00        	leaq	0x1cb53(%rip), %rsi     # 0x181361000
1813444ad: 48 8b c6                    	movq	%rsi, %rax
1813444b0: 48 2b c1                    	subq	%rcx, %rax
1813444b3: 48 8b cf                    	movq	%rdi, %rcx
1813444b6: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
1813444bc: ff d0                       	callq	*%rax
1813444be: 48 8d 15 23 af 01 00        	leaq	0x1af23(%rip), %rdx     # 0x18135f3e8
1813444c5: 8b 05 35 cb 01 00           	movl	0x1cb35(%rip), %eax     # 0x181361000
1813444cb: 48 8b cf                    	movq	%rdi, %rcx
1813444ce: 48 2b f0                    	subq	%rax, %rsi
1813444d1: 48 8d 86 30 f5 47 00        	leaq	0x47f530(%rsi), %rax
1813444d8: ff d0                       	callq	*%rax
1813444da: b8 02 00 00 00              	movl	$0x2, %eax
1813444df: 4c 8d 9c 24 40 01 00 00     	leaq	0x140(%rsp), %r11
1813444e7: 49 8b 5b 10                 	movq	0x10(%r11), %rbx
1813444eb: 49 8b 73 18                 	movq	0x18(%r11), %rsi
1813444ef: 49 8b e3                    	movq	%r11, %rsp
1813444f2: 5f                          	popq	%rdi
1813444f3: c3                          	retq
1813444f4: cc                          	int3
1813444f5: cc                          	int3
1813444f6: cc                          	int3
1813444f7: cc                          	int3
1813444f8: cc                          	int3
1813444f9: cc                          	int3
1813444fa: cc                          	int3
1813444fb: cc                          	int3
1813444fc: cc                          	int3
1813444fd: cc                          	int3
1813444fe: cc                          	int3
1813444ff: cc                          	int3
181344500: 40 57                       	pushq	%rdi
181344502: 41 56                       	pushq	%r14
181344504: 41 57                       	pushq	%r15
181344506: 48 83 ec 40                 	subq	$0x40, %rsp
18134450a: 8b 15 f0 ca 01 00           	movl	0x1caf0(%rip), %edx     # 0x181361000
181344510: 48 8d 3d e9 ca 01 00        	leaq	0x1cae9(%rip), %rdi     # 0x181361000
181344517: 48 8b c7                    	movq	%rdi, %rax
18134451a: 4c 8b f1                    	movq	%rcx, %r14
18134451d: 48 2b c2                    	subq	%rdx, %rax
181344520: ba 01 00 00 00              	movl	$0x1, %edx
181344525: 48 05 00 39 05 00           	addq	$0x53900, %rax          # imm = 0x53900
18134452b: ff d0                       	callq	*%rax
18134452d: 4c 8b f8                    	movq	%rax, %r15
181344530: 48 b9 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rcx # imm = 0x7FFFFFFDFFFF
18134453a: 48 05 00 00 ff ff           	addq	$-0x10000, %rax         # imm = 0xFFFF0000
181344540: 48 3b c1                    	cmpq	%rcx, %rax
181344543: 0f 87 53 02 00 00           	ja	0x18134479c <.helpTxt+0x679c>
181344549: 48 89 6c 24 68              	movq	%rbp, 0x68(%rsp)
18134454e: 41 8b 6f 04                 	movl	0x4(%r15), %ebp
181344552: 83 fd 03                    	cmpl	$0x3, %ebp
181344555: 74 28                       	je	0x18134457f <.helpTxt+0x657f>
181344557: 83 fd 04                    	cmpl	$0x4, %ebp
18134455a: 74 23                       	je	0x18134457f <.helpTxt+0x657f>
18134455c: 83 fd 0a                    	cmpl	$0xa, %ebp
18134455f: 74 1e                       	je	0x18134457f <.helpTxt+0x657f>
181344561: 48 8d 15 f0 af 01 00        	leaq	0x1aff0(%rip), %rdx     # 0x18135f558
181344568: 49 8b ce                    	movq	%r14, %rcx
18134456b: e8 30 dd ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
181344570: 48 8b 6c 24 68              	movq	0x68(%rsp), %rbp
181344575: 48 83 c4 40                 	addq	$0x40, %rsp
181344579: 41 5f                       	popq	%r15
18134457b: 41 5e                       	popq	%r14
18134457d: 5f                          	popq	%rdi
18134457e: c3                          	retq
18134457f: 8b 0d 7b ca 01 00           	movl	0x1ca7b(%rip), %ecx     # 0x181361000
181344585: 48 8b c7                    	movq	%rdi, %rax
181344588: 48 2b c1                    	subq	%rcx, %rax
18134458b: ba 02 00 00 00              	movl	$0x2, %edx
181344590: 48 05 10 fe 47 00           	addq	$0x47fe10, %rax         # imm = 0x47FE10
181344596: 49 8b ce                    	movq	%r14, %rcx
181344599: ff d0                       	callq	*%rax
18134459b: 8b 0d 5f ca 01 00           	movl	0x1ca5f(%rip), %ecx     # 0x181361000
1813445a1: 83 f8 05                    	cmpl	$0x5, %eax
1813445a4: 48 8b c7                    	movq	%rdi, %rax
1813445a7: 74 3e                       	je	0x1813445e7 <.helpTxt+0x65e7>
1813445a9: 48 2b c1                    	subq	%rcx, %rax
1813445ac: 49 8b ce                    	movq	%r14, %rcx
1813445af: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
1813445b5: ff d0                       	callq	*%rax
1813445b7: 8b 05 43 ca 01 00           	movl	0x1ca43(%rip), %eax     # 0x181361000
1813445bd: 48 8d 15 ac af 01 00        	leaq	0x1afac(%rip), %rdx     # 0x18135f570
1813445c4: 48 2b f8                    	subq	%rax, %rdi
1813445c7: 49 8b ce                    	movq	%r14, %rcx
1813445ca: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
1813445d1: ff d0                       	callq	*%rax
1813445d3: 48 8b 6c 24 68              	movq	0x68(%rsp), %rbp
1813445d8: b8 02 00 00 00              	movl	$0x2, %eax
1813445dd: 48 83 c4 40                 	addq	$0x40, %rsp
1813445e1: 41 5f                       	popq	%r15
1813445e3: 41 5e                       	popq	%r14
1813445e5: 5f                          	popq	%rdi
1813445e6: c3                          	retq
1813445e7: 48 2b c1                    	subq	%rcx, %rax
1813445ea: 48 89 5c 24 60              	movq	%rbx, 0x60(%rsp)
1813445ef: 33 db                       	xorl	%ebx, %ebx
1813445f1: 48 89 74 24 70              	movq	%rsi, 0x70(%rsp)
1813445f6: 48 05 50 41 05 00           	addq	$0x54150, %rax          # imm = 0x54150
1813445fc: 48 89 5c 24 20              	movq	%rbx, 0x20(%rsp)
181344601: 49 8b d6                    	movq	%r14, %rdx
181344604: 48 89 5c 24 28              	movq	%rbx, 0x28(%rsp)
181344609: 48 8d 4c 24 20              	leaq	0x20(%rsp), %rcx
18134460e: 48 89 5c 24 30              	movq	%rbx, 0x30(%rsp)
181344613: ff d0                       	callq	*%rax
181344615: 48 8b 74 24 28              	movq	0x28(%rsp), %rsi
18134461a: 48 2b 74 24 20              	subq	0x20(%rsp), %rsi
18134461f: 48 c1 ee 05                 	shrq	$0x5, %rsi
181344623: 48 8d 46 ff                 	leaq	-0x1(%rsi), %rax
181344627: 48 3d ff 0f 00 00           	cmpq	$0xfff, %rax            # imm = 0xFFF
18134462d: 0f 87 16 01 00 00           	ja	0x181344749 <.helpTxt+0x6749>
181344633: 83 fd 04                    	cmpl	$0x4, %ebp
181344636: 0f 85 8a 00 00 00           	jne	0x1813446c6 <.helpTxt+0x66c6>
18134463c: 48 83 fe 20                 	cmpq	$0x20, %rsi
181344640: 0f 87 03 01 00 00           	ja	0x181344749 <.helpTxt+0x6749>
181344646: 8b 0d b4 c9 01 00           	movl	0x1c9b4(%rip), %ecx     # 0x181361000
18134464c: 48 8b c7                    	movq	%rdi, %rax
18134464f: 48 2b c1                    	subq	%rcx, %rax
181344652: 48 8b ce                    	movq	%rsi, %rcx
181344655: 48 05 c0 ce 4e 00           	addq	$0x4ecec0, %rax         # imm = 0x4ECEC0
18134465b: ff d0                       	callq	*%rax
18134465d: 49 8b 97 a8 00 00 00        	movq	0xa8(%r15), %rdx
181344664: 4c 8b c8                    	movq	%rax, %r9
181344667: 49 2b 97 a0 00 00 00        	subq	0xa0(%r15), %rdx
18134466e: 4d 8b 87 b8 00 00 00        	movq	0xb8(%r15), %r8
181344675: 48 c1 ea 05                 	shrq	$0x5, %rdx
181344679: 48 85 f6                    	testq	%rsi, %rsi
18134467c: 74 23                       	je	0x1813446a1 <.helpTxt+0x66a1>
18134467e: 66 90                       	nop
181344680: 4d 85 c0                    	testq	%r8, %r8
181344683: 74 0e                       	je	0x181344693 <.helpTxt+0x6693>
181344685: 48 3b da                    	cmpq	%rdx, %rbx
181344688: 73 09                       	jae	0x181344693 <.helpTxt+0x6693>
18134468a: 8b c3                       	movl	%ebx, %eax
18134468c: 42 0f b6 0c 00              	movzbl	(%rax,%r8), %ecx
181344691: eb 02                       	jmp	0x181344695 <.helpTxt+0x6695>
181344693: 32 c9                       	xorb	%cl, %cl
181344695: 41 88 0c 19                 	movb	%cl, (%r9,%rbx)
181344699: 48 ff c3                    	incq	%rbx
18134469c: 48 3b de                    	cmpq	%rsi, %rbx
18134469f: 72 df                       	jb	0x181344680 <.helpTxt+0x6680>
1813446a1: 4d 89 8f b8 00 00 00        	movq	%r9, 0xb8(%r15)
1813446a8: 4d 85 c0                    	testq	%r8, %r8
1813446ab: 74 29                       	je	0x1813446d6 <.helpTxt+0x66d6>
1813446ad: 8b 15 4d c9 01 00           	movl	0x1c94d(%rip), %edx     # 0x181361000
1813446b3: 48 8b c7                    	movq	%rdi, %rax
1813446b6: 48 2b c2                    	subq	%rdx, %rax
1813446b9: 49 8b c8                    	movq	%r8, %rcx
1813446bc: 48 05 80 ce 4e 00           	addq	$0x4ece80, %rax         # imm = 0x4ECE80
1813446c2: ff d0                       	callq	*%rax
1813446c4: eb 10                       	jmp	0x1813446d6 <.helpTxt+0x66d6>
1813446c6: 41 8b 47 6c                 	movl	0x6c(%r15), %eax
1813446ca: 85 c0                       	testl	%eax, %eax
1813446cc: 78 04                       	js	0x1813446d2 <.helpTxt+0x66d2>
1813446ce: 3b c6                       	cmpl	%esi, %eax
1813446d0: 7c 04                       	jl	0x1813446d6 <.helpTxt+0x66d6>
1813446d2: 41 89 5f 6c                 	movl	%ebx, 0x6c(%r15)
1813446d6: 8b 0d 24 c9 01 00           	movl	0x1c924(%rip), %ecx     # 0x181361000
1813446dc: 48 8d 54 24 20              	leaq	0x20(%rsp), %rdx
1813446e1: 48 8b c7                    	movq	%rdi, %rax
1813446e4: 48 2b c1                    	subq	%rcx, %rax
1813446e7: 49 8d 8f a0 00 00 00        	leaq	0xa0(%r15), %rcx
1813446ee: 48 05 80 73 06 00           	addq	$0x67380, %rax          # imm = 0x67380
1813446f4: ff d0                       	callq	*%rax
1813446f6: 8b 05 04 c9 01 00           	movl	0x1c904(%rip), %eax     # 0x181361000
1813446fc: 48 8d 4c 24 20              	leaq	0x20(%rsp), %rcx
181344701: 48 8b d7                    	movq	%rdi, %rdx
181344704: 48 2b d0                    	subq	%rax, %rdx
181344707: 48 81 c2 b0 88 02 00        	addq	$0x288b0, %rdx          # imm = 0x288B0
18134470e: ff d2                       	callq	*%rdx
181344710: 8b 0d ea c8 01 00           	movl	0x1c8ea(%rip), %ecx     # 0x181361000
181344716: ba 01 00 00 00              	movl	$0x1, %edx
18134471b: 48 2b f9                    	subq	%rcx, %rdi
18134471e: 49 8b ce                    	movq	%r14, %rcx
181344721: 4c 8d 87 70 f2 47 00        	leaq	0x47f270(%rdi), %r8
181344728: 41 ff d0                    	callq	*%r8
18134472b: b8 01 00 00 00              	movl	$0x1, %eax
181344730: 48 8b 5c 24 60              	movq	0x60(%rsp), %rbx
181344735: 48 8b 74 24 70              	movq	0x70(%rsp), %rsi
18134473a: 48 8b 6c 24 68              	movq	0x68(%rsp), %rbp
18134473f: 48 83 c4 40                 	addq	$0x40, %rsp
181344743: 41 5f                       	popq	%r15
181344745: 41 5e                       	popq	%r14
181344747: 5f                          	popq	%rdi
181344748: c3                          	retq
181344749: 8b 0d b1 c8 01 00           	movl	0x1c8b1(%rip), %ecx     # 0x181361000
18134474f: 48 8b c7                    	movq	%rdi, %rax
181344752: 48 2b c1                    	subq	%rcx, %rax
181344755: 48 8d 4c 24 20              	leaq	0x20(%rsp), %rcx
18134475a: 48 05 b0 88 02 00           	addq	$0x288b0, %rax          # imm = 0x288B0
181344760: ff d0                       	callq	*%rax
181344762: 8b 0d 98 c8 01 00           	movl	0x1c898(%rip), %ecx     # 0x181361000
181344768: 48 8b c7                    	movq	%rdi, %rax
18134476b: 48 2b c1                    	subq	%rcx, %rax
18134476e: 49 8b ce                    	movq	%r14, %rcx
181344771: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181344777: ff d0                       	callq	*%rax
181344779: 8b 05 81 c8 01 00           	movl	0x1c881(%rip), %eax     # 0x181361000
18134477f: 48 8d 15 02 ae 01 00        	leaq	0x1ae02(%rip), %rdx     # 0x18135f588
181344786: 48 2b f8                    	subq	%rax, %rdi
181344789: 49 8b ce                    	movq	%r14, %rcx
18134478c: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
181344793: ff d0                       	callq	*%rax
181344795: b8 02 00 00 00              	movl	$0x2, %eax
18134479a: eb 94                       	jmp	0x181344730 <.helpTxt+0x6730>
18134479c: 8b 0d 5e c8 01 00           	movl	0x1c85e(%rip), %ecx     # 0x181361000
1813447a2: 48 8b c7                    	movq	%rdi, %rax
1813447a5: 48 2b c1                    	subq	%rcx, %rax
1813447a8: 49 8b ce                    	movq	%r14, %rcx
1813447ab: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
1813447b1: ff d0                       	callq	*%rax
1813447b3: 8b 05 47 c8 01 00           	movl	0x1c847(%rip), %eax     # 0x181361000
1813447b9: 48 8d 15 88 ac 01 00        	leaq	0x1ac88(%rip), %rdx     # 0x18135f448
1813447c0: 48 2b f8                    	subq	%rax, %rdi
1813447c3: 49 8b ce                    	movq	%r14, %rcx
1813447c6: 48 8d 87 30 f5 47 00        	leaq	0x47f530(%rdi), %rax
1813447cd: ff d0                       	callq	*%rax
1813447cf: b8 02 00 00 00              	movl	$0x2, %eax
1813447d4: 48 83 c4 40                 	addq	$0x40, %rsp
1813447d8: 41 5f                       	popq	%r15
1813447da: 41 5e                       	popq	%r14
1813447dc: 5f                          	popq	%rdi
1813447dd: c3                          	retq
1813447de: cc                          	int3
1813447df: cc                          	int3
1813447e0: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
1813447e5: 48 89 6c 24 10              	movq	%rbp, 0x10(%rsp)
1813447ea: 48 89 74 24 18              	movq	%rsi, 0x18(%rsp)
1813447ef: 57                          	pushq	%rdi
1813447f0: 48 81 ec 20 02 00 00        	subq	$0x220, %rsp            # imm = 0x220
1813447f7: 44 8b 0d 02 c8 01 00        	movl	0x1c802(%rip), %r9d     # 0x181361000
1813447fe: 48 8d 2d fb c7 01 00        	leaq	0x1c7fb(%rip), %rbp     # 0x181361000
181344805: 48 8b c5                    	movq	%rbp, %rax
181344808: 49 8b f0                    	movq	%r8, %rsi
18134480b: 49 2b c1                    	subq	%r9, %rax
18134480e: 48 8b da                    	movq	%rdx, %rbx
181344811: 48 05 30 03 32 00           	addq	$0x320330, %rax         # imm = 0x320330
181344817: 48 8b f9                    	movq	%rcx, %rdi
18134481a: ff d0                       	callq	*%rax
18134481c: 4c 8b 05 fd c7 01 00        	movq	0x1c7fd(%rip), %r8      # 0x181361020
181344823: 4d 85 c0                    	testq	%r8, %r8
181344826: 0f 84 28 01 00 00           	je	0x181344954 <.helpTxt+0x6954>
18134482c: 0f 1f 40 00                 	nopl	(%rax)
181344830: 49 39 58 10                 	cmpq	%rbx, 0x10(%r8)
181344834: 74 0e                       	je	0x181344844 <.helpTxt+0x6844>
181344836: 4d 8b 40 18                 	movq	0x18(%r8), %r8
18134483a: 4d 85 c0                    	testq	%r8, %r8
18134483d: 75 f1                       	jne	0x181344830 <.helpTxt+0x6830>
18134483f: e9 10 01 00 00              	jmp	0x181344954 <.helpTxt+0x6954>
181344844: 4d 85 c0                    	testq	%r8, %r8
181344847: 0f 84 07 01 00 00           	je	0x181344954 <.helpTxt+0x6954>
18134484d: 45 8b 58 08                 	movl	0x8(%r8), %r11d
181344851: 33 d2                       	xorl	%edx, %edx
181344853: 8b 5e b8                    	movl	-0x48(%rsi), %ebx
181344856: 44 8b ca                    	movl	%edx, %r9d
181344859: 45 85 db                    	testl	%r11d, %r11d
18134485c: 0f 84 f2 00 00 00           	je	0x181344954 <.helpTxt+0x6954>
181344862: 41 8b c1                    	movl	%r9d, %eax
181344865: 4c 69 d0 c8 00 00 00        	imulq	$0xc8, %rax, %r10
18134486c: 49 81 c2 20 84 00 00        	addq	$0x8420, %r10           # imm = 0x8420
181344873: 4d 03 d0                    	addq	%r8, %r10
181344876: 41 39 1a                    	cmpl	%ebx, (%r10)
181344879: 74 0d                       	je	0x181344888 <.helpTxt+0x6888>
18134487b: 41 ff c1                    	incl	%r9d
18134487e: 45 3b cb                    	cmpl	%r11d, %r9d
181344881: 72 df                       	jb	0x181344862 <.helpTxt+0x6862>
181344883: e9 cc 00 00 00              	jmp	0x181344954 <.helpTxt+0x6954>
181344888: 4d 85 d2                    	testq	%r10, %r10
18134488b: 0f 84 c3 00 00 00           	je	0x181344954 <.helpTxt+0x6954>
181344891: 49 8d 8a 86 00 00 00        	leaq	0x86(%r10), %rcx
181344898: 41 38 52 04                 	cmpb	%dl, 0x4(%r10)
18134489c: 75 0a                       	jne	0x1813448a8 <.helpTxt+0x68a8>
18134489e: 38 11                       	cmpb	%dl, (%rcx)
1813448a0: 0f 84 ae 00 00 00           	je	0x181344954 <.helpTxt+0x6954>
1813448a6: eb 04                       	jmp	0x1813448ac <.helpTxt+0x68ac>
1813448a8: 38 11                       	cmpb	%dl, (%rcx)
1813448aa: 74 43                       	je	0x1813448ef <.helpTxt+0x68ef>
1813448ac: 4c 8d 44 24 20              	leaq	0x20(%rsp), %r8
1813448b1: 49 c7 c1 7a ff ff ff        	movq	$-0x86, %r9
1813448b8: 4d 2b c2                    	subq	%r10, %r8
1813448bb: 4d 2b ca                    	subq	%r10, %r9
1813448be: 66 90                       	nop
1813448c0: 49 8d 04 09                 	leaq	(%r9,%rcx), %rax
1813448c4: 48 3d fe 01 00 00           	cmpq	$0x1fe, %rax            # imm = 0x1FE
1813448ca: 7d 15                       	jge	0x1813448e1 <.helpTxt+0x68e1>
1813448cc: 0f b6 01                    	movzbl	(%rcx), %eax
1813448cf: ff c2                       	incl	%edx
1813448d1: 42 88 84 01 7a ff ff ff     	movb	%al, -0x86(%rcx,%r8)
1813448d9: 48 ff c1                    	incq	%rcx
1813448dc: 80 39 00                    	cmpb	$0x0, (%rcx)
1813448df: 75 df                       	jne	0x1813448c0 <.helpTxt+0x68c0>
1813448e1: 85 d2                       	testl	%edx, %edx
1813448e3: 74 0a                       	je	0x1813448ef <.helpTxt+0x68ef>
1813448e5: 48 63 c2                    	movslq	%edx, %rax
1813448e8: ff c2                       	incl	%edx
1813448ea: c6 44 04 20 20              	movb	$0x20, 0x20(%rsp,%rax)
1813448ef: 41 80 7a 04 00              	cmpb	$0x0, 0x4(%r10)
1813448f4: 74 06                       	je	0x1813448fc <.helpTxt+0x68fc>
1813448f6: 49 8d 4a 05                 	leaq	0x5(%r10), %rcx
1813448fa: eb 0f                       	jmp	0x18134490b <.helpTxt+0x690b>
1813448fc: 48 83 7f 18 0f              	cmpq	$0xf, 0x18(%rdi)
181344901: 76 05                       	jbe	0x181344908 <.helpTxt+0x6908>
181344903: 48 8b 0f                    	movq	(%rdi), %rcx
181344906: eb 03                       	jmp	0x18134490b <.helpTxt+0x690b>
181344908: 48 8b cf                    	movq	%rdi, %rcx
18134490b: 80 39 00                    	cmpb	$0x0, (%rcx)
18134490e: 74 21                       	je	0x181344931 <.helpTxt+0x6931>
181344910: 4c 63 c2                    	movslq	%edx, %r8
181344913: 49 81 f8 ff 01 00 00        	cmpq	$0x1ff, %r8             # imm = 0x1FF
18134491a: 7d 15                       	jge	0x181344931 <.helpTxt+0x6931>
18134491c: 0f b6 01                    	movzbl	(%rcx), %eax
18134491f: ff c2                       	incl	%edx
181344921: 42 88 44 04 20              	movb	%al, 0x20(%rsp,%r8)
181344926: 48 ff c1                    	incq	%rcx
181344929: 49 ff c0                    	incq	%r8
18134492c: 80 39 00                    	cmpb	$0x0, (%rcx)
18134492f: 75 e2                       	jne	0x181344913 <.helpTxt+0x6913>
181344931: 8b 05 c9 c6 01 00           	movl	0x1c6c9(%rip), %eax     # 0x181361000
181344937: 48 8b cf                    	movq	%rdi, %rcx
18134493a: 4c 63 c2                    	movslq	%edx, %r8
18134493d: 48 2b e8                    	subq	%rax, %rbp
181344940: 48 8d 54 24 20              	leaq	0x20(%rsp), %rdx
181344945: 48 8d 85 40 98 02 00        	leaq	0x29840(%rbp), %rax
18134494c: 42 c6 44 04 20 00           	movb	$0x0, 0x20(%rsp,%r8)
181344952: ff d0                       	callq	*%rax
181344954: 4c 8d 9c 24 20 02 00 00     	leaq	0x220(%rsp), %r11
18134495c: 48 8b c7                    	movq	%rdi, %rax
18134495f: 49 8b 5b 10                 	movq	0x10(%r11), %rbx
181344963: 49 8b 6b 18                 	movq	0x18(%r11), %rbp
181344967: 49 8b 73 20                 	movq	0x20(%r11), %rsi
18134496b: 49 8b e3                    	movq	%r11, %rsp
18134496e: 5f                          	popq	%rdi
18134496f: c3                          	retq
181344970: 48 89 5c 24 10              	movq	%rbx, 0x10(%rsp)
181344975: 48 89 6c 24 18              	movq	%rbp, 0x18(%rsp)
18134497a: 57                          	pushq	%rdi
18134497b: 48 83 ec 20                 	subq	$0x20, %rsp
18134497f: 8b 15 7b c6 01 00           	movl	0x1c67b(%rip), %edx     # 0x181361000
181344985: 48 8d 1d 74 c6 01 00        	leaq	0x1c674(%rip), %rbx     # 0x181361000
18134498c: 48 8b c3                    	movq	%rbx, %rax
18134498f: 4c 8d 05 6a a3 01 00        	leaq	0x1a36a(%rip), %r8      # 0x18135ed00
181344996: 48 2b c2                    	subq	%rdx, %rax
181344999: 48 8b e9                    	movq	%rcx, %rbp
18134499c: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
1813449a2: ba f0 d8 ff ff              	movl	$0xffffd8f0, %edx       # imm = 0xFFFFD8F0
1813449a7: ff d0                       	callq	*%rax
1813449a9: 8b 0d 51 c6 01 00           	movl	0x1c651(%rip), %ecx     # 0x181361000
1813449af: 48 8b c3                    	movq	%rbx, %rax
1813449b2: 48 2b c1                    	subq	%rcx, %rax
1813449b5: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
1813449ba: 48 05 90 fd 47 00           	addq	$0x47fd90, %rax         # imm = 0x47FD90
1813449c0: 48 8b cd                    	movq	%rbp, %rcx
1813449c3: ff d0                       	callq	*%rax
1813449c5: 8b 0d 35 c6 01 00           	movl	0x1c635(%rip), %ecx     # 0x181361000
1813449cb: 4c 8b c3                    	movq	%rbx, %r8
1813449ce: 4c 2b c1                    	subq	%rcx, %r8
1813449d1: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813449d6: 49 81 c0 50 fb 47 00        	addq	$0x47fb50, %r8          # imm = 0x47FB50
1813449dd: 48 8b cd                    	movq	%rbp, %rcx
1813449e0: 48 8b f8                    	movq	%rax, %rdi
1813449e3: 41 ff d0                    	callq	*%r8
1813449e6: 48 8d 8f 00 00 ff ff        	leaq	-0x10000(%rdi), %rcx
1813449ed: 48 ba ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rdx # imm = 0x7FFFFFFDFFFF
1813449f7: 48 3b ca                    	cmpq	%rdx, %rcx
1813449fa: 0f 87 03 01 00 00           	ja	0x181344b03 <.helpTxt+0x6b03>
181344a00: 48 8b bf a0 00 00 00        	movq	0xa0(%rdi), %rdi
181344a07: 48 8d 87 00 00 ff ff        	leaq	-0x10000(%rdi), %rax
181344a0e: 48 3b c2                    	cmpq	%rdx, %rax
181344a11: 0f 87 ec 00 00 00           	ja	0x181344b03 <.helpTxt+0x6b03>
181344a17: 48 8b 05 02 c6 01 00        	movq	0x1c602(%rip), %rax     # 0x181361020
181344a1e: 48 85 c0                    	testq	%rax, %rax
181344a21: 74 13                       	je	0x181344a36 <.helpTxt+0x6a36>
181344a23: 48 39 78 10                 	cmpq	%rdi, 0x10(%rax)
181344a27: 0f 84 b6 00 00 00           	je	0x181344ae3 <.helpTxt+0x6ae3>
181344a2d: 48 8b 40 18                 	movq	0x18(%rax), %rax
181344a31: 48 85 c0                    	testq	%rax, %rax
181344a34: 75 ed                       	jne	0x181344a23 <.helpTxt+0x6a23>
181344a36: 8b 0d c4 c5 01 00           	movl	0x1c5c4(%rip), %ecx     # 0x181361000
181344a3c: 48 8b c3                    	movq	%rbx, %rax
181344a3f: 48 2b c1                    	subq	%rcx, %rax
181344a42: 48 89 74 24 30              	movq	%rsi, 0x30(%rsp)
181344a47: 48 05 b0 ef 47 00           	addq	$0x47efb0, %rax         # imm = 0x47EFB0
181344a4d: ba 20 14 02 00              	movl	$0x21420, %edx          # imm = 0x21420
181344a52: 48 8b cd                    	movq	%rbp, %rcx
181344a55: ff d0                       	callq	*%rax
181344a57: 48 8b f0                    	movq	%rax, %rsi
181344a5a: 33 c0                       	xorl	%eax, %eax
181344a5c: 8b c8                       	movl	%eax, %ecx
181344a5e: 66 90                       	nop
181344a60: 48 89 04 ce                 	movq	%rax, (%rsi,%rcx,8)
181344a64: 48 ff c1                    	incq	%rcx
181344a67: 48 81 f9 84 42 00 00        	cmpq	$0x4284, %rcx           # imm = 0x4284
181344a6e: 72 f0                       	jb	0x181344a60 <.helpTxt+0x6a60>
181344a70: c7 06 32 4e 45 4d           	movl	$0x4d454e32, (%rsi)     # imm = 0x4D454E32
181344a76: 4c 8d 05 23 a9 01 00        	leaq	0x1a923(%rip), %r8      # 0x18135f3a0
181344a7d: 48 89 7e 10                 	movq	%rdi, 0x10(%rsi)
181344a81: 48 8b c3                    	movq	%rbx, %rax
181344a84: 8b 0d 76 c5 01 00           	movl	0x1c576(%rip), %ecx     # 0x181361000
181344a8a: ba f0 d8 ff ff              	movl	$0xffffd8f0, %edx       # imm = 0xFFFFD8F0
181344a8f: 48 2b c1                    	subq	%rcx, %rax
181344a92: 48 8b cd                    	movq	%rbp, %rcx
181344a95: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
181344a9b: ff d0                       	callq	*%rax
181344a9d: 8b 05 5d c5 01 00           	movl	0x1c55d(%rip), %eax     # 0x181361000
181344aa3: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181344aa8: 48 2b d8                    	subq	%rax, %rbx
181344aab: 48 8b cd                    	movq	%rbp, %rcx
181344aae: 48 8d 83 90 f9 47 00        	leaq	0x47f990(%rbx), %rax
181344ab5: ff d0                       	callq	*%rax
181344ab7: 48 8b 05 62 c5 01 00        	movq	0x1c562(%rip), %rax     # 0x181361020
181344abe: 48 89 46 18                 	movq	%rax, 0x18(%rsi)
181344ac2: b8 01 00 00 00              	movl	$0x1, %eax
181344ac7: 48 89 35 52 c5 01 00        	movq	%rsi, 0x1c552(%rip)     # 0x181361020
181344ace: 48 8b 74 24 30              	movq	0x30(%rsp), %rsi
181344ad3: 48 8b 5c 24 38              	movq	0x38(%rsp), %rbx
181344ad8: 48 8b 6c 24 40              	movq	0x40(%rsp), %rbp
181344add: 48 83 c4 20                 	addq	$0x20, %rsp
181344ae1: 5f                          	popq	%rdi
181344ae2: c3                          	retq
181344ae3: 8b 0d 17 c5 01 00           	movl	0x1c517(%rip), %ecx     # 0x181361000
181344ae9: 48 8b c3                    	movq	%rbx, %rax
181344aec: 48 2b c1                    	subq	%rcx, %rax
181344aef: 48 8b cd                    	movq	%rbp, %rcx
181344af2: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181344af8: ff d0                       	callq	*%rax
181344afa: 48 8d 15 af a8 01 00        	leaq	0x1a8af(%rip), %rdx     # 0x18135f3b0
181344b01: eb 1e                       	jmp	0x181344b21 <.helpTxt+0x6b21>
181344b03: 8b 0d f7 c4 01 00           	movl	0x1c4f7(%rip), %ecx     # 0x181361000
181344b09: 48 8b c3                    	movq	%rbx, %rax
181344b0c: 48 2b c1                    	subq	%rcx, %rax
181344b0f: 48 8b cd                    	movq	%rbp, %rcx
181344b12: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181344b18: ff d0                       	callq	*%rax
181344b1a: 48 8d 15 0f a5 01 00        	leaq	0x1a50f(%rip), %rdx     # 0x18135f030
181344b21: 8b 05 d9 c4 01 00           	movl	0x1c4d9(%rip), %eax     # 0x181361000
181344b27: 48 8b cd                    	movq	%rbp, %rcx
181344b2a: 48 2b d8                    	subq	%rax, %rbx
181344b2d: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
181344b34: ff d0                       	callq	*%rax
181344b36: 48 8b 5c 24 38              	movq	0x38(%rsp), %rbx
181344b3b: b8 02 00 00 00              	movl	$0x2, %eax
181344b40: 48 8b 6c 24 40              	movq	0x40(%rsp), %rbp
181344b45: 48 83 c4 20                 	addq	$0x20, %rsp
181344b49: 5f                          	popq	%rdi
181344b4a: c3                          	retq
181344b4b: cc                          	int3
181344b4c: cc                          	int3
181344b4d: cc                          	int3
181344b4e: cc                          	int3
181344b4f: cc                          	int3
181344b50: 48 89 5c 24 10              	movq	%rbx, 0x10(%rsp)
181344b55: 48 89 74 24 18              	movq	%rsi, 0x18(%rsp)
181344b5a: 57                          	pushq	%rdi
181344b5b: 48 83 ec 20                 	subq	$0x20, %rsp
181344b5f: 8b 15 9b c4 01 00           	movl	0x1c49b(%rip), %edx     # 0x181361000
181344b65: 48 8d 1d 94 c4 01 00        	leaq	0x1c494(%rip), %rbx     # 0x181361000
181344b6c: 48 8b c3                    	movq	%rbx, %rax
181344b6f: 4c 8d 05 a2 a2 01 00        	leaq	0x1a2a2(%rip), %r8      # 0x18135ee18
181344b76: 48 2b c2                    	subq	%rdx, %rax
181344b79: 48 8b f9                    	movq	%rcx, %rdi
181344b7c: 48 05 c0 e2 47 00           	addq	$0x47e2c0, %rax         # imm = 0x47E2C0
181344b82: ba 01 00 00 00              	movl	$0x1, %edx
181344b87: ff d0                       	callq	*%rax
181344b89: 48 8b f0                    	movq	%rax, %rsi
181344b8c: 48 85 c0                    	testq	%rax, %rax
181344b8f: 0f 84 82 01 00 00           	je	0x181344d17 <.helpTxt+0x6d17>
181344b95: 81 38 31 4b 50 4d           	cmpl	$0x4d504b31, (%rax)     # imm = 0x4D504B31
181344b9b: 0f 85 76 01 00 00           	jne	0x181344d17 <.helpTxt+0x6d17>
181344ba1: 8b 0d 59 c4 01 00           	movl	0x1c459(%rip), %ecx     # 0x181361000
181344ba7: 48 8b c3                    	movq	%rbx, %rax
181344baa: 48 2b c1                    	subq	%rcx, %rax
181344bad: 48 89 6c 24 30              	movq	%rbp, 0x30(%rsp)
181344bb2: 48 05 40 e1 47 00           	addq	$0x47e140, %rax         # imm = 0x47E140
181344bb8: ba 02 00 00 00              	movl	$0x2, %edx
181344bbd: 48 8b cf                    	movq	%rdi, %rcx
181344bc0: ff d0                       	callq	*%rax
181344bc2: 66 0f 2f 05 ce aa 01 00     	comisd	0x1aace(%rip), %xmm0    # 0x18135f698
181344bca: 0f 82 0b 01 00 00           	jb	0x181344cdb <.helpTxt+0x6cdb>
181344bd0: 8b 46 04                    	movl	0x4(%rsi), %eax
181344bd3: 0f 57 c9                    	xorps	%xmm1, %xmm1
181344bd6: f2 48 0f 2a c8              	cvtsi2sd	%rax, %xmm1
181344bdb: 66 0f 2f c8                 	comisd	%xmm0, %xmm1
181344bdf: 0f 82 f6 00 00 00           	jb	0x181344cdb <.helpTxt+0x6cdb>
181344be5: f2 0f 2c e8                 	cvttsd2si	%xmm0, %ebp
181344be9: 66 0f 6e cd                 	movd	%ebp, %xmm1
181344bed: f3 0f e6 c9                 	cvtdq2pd	%xmm1, %xmm1
181344bf1: 66 0f 2e c1                 	ucomisd	%xmm1, %xmm0
181344bf5: 0f 8a e0 00 00 00           	jp	0x181344cdb <.helpTxt+0x6cdb>
181344bfb: 0f 85 da 00 00 00           	jne	0x181344cdb <.helpTxt+0x6cdb>
181344c01: 8b 0d f9 c3 01 00           	movl	0x1c3f9(%rip), %ecx     # 0x181361000
181344c07: 48 8b c3                    	movq	%rbx, %rax
181344c0a: 48 2b c1                    	subq	%rcx, %rax
181344c0d: ba 03 00 00 00              	movl	$0x3, %edx
181344c12: 48 05 b0 3e 06 00           	addq	$0x63eb0, %rax          # imm = 0x63EB0
181344c18: 48 8b cf                    	movq	%rdi, %rcx
181344c1b: ff d0                       	callq	*%rax
181344c1d: f3 0f 10 0d 8b aa 01 00     	movss	0x1aa8b(%rip), %xmm1    # 0x18135f6b0
181344c25: 0f 57 c0                    	xorps	%xmm0, %xmm0
181344c28: 44 8b c0                    	movl	%eax, %r8d
181344c2b: 0f b6 c0                    	movzbl	%al, %eax
181344c2e: 48 63 cd                    	movslq	%ebp, %rcx
181344c31: f3 48 0f 2a c0              	cvtsi2ss	%rax, %xmm0
181344c36: 48 8d 14 8d fc ff ff ff     	leaq	-0x4(,%rcx,4), %rdx
181344c3e: 48 8d 41 43                 	leaq	0x43(%rcx), %rax
181344c42: 48 03 c0                    	addq	%rax, %rax
181344c45: f3 0f 5e c1                 	divss	%xmm1, %xmm0
181344c49: f3 0f 11 04 c6              	movss	%xmm0, (%rsi,%rax,8)
181344c4e: 0f 57 c0                    	xorps	%xmm0, %xmm0
181344c51: 41 8b c0                    	movl	%r8d, %eax
181344c54: c1 e8 08                    	shrl	$0x8, %eax
181344c57: 0f b6 c0                    	movzbl	%al, %eax
181344c5a: f3 48 0f 2a c0              	cvtsi2ss	%rax, %xmm0
181344c5f: 41 8b c0                    	movl	%r8d, %eax
181344c62: 41 c1 e8 18                 	shrl	$0x18, %r8d
181344c66: 41 8b c8                    	movl	%r8d, %ecx
181344c69: c1 e8 10                    	shrl	$0x10, %eax
181344c6c: 0f b6 c0                    	movzbl	%al, %eax
181344c6f: f3 0f 5e c1                 	divss	%xmm1, %xmm0
181344c73: f3 0f 11 84 96 44 04 00 00  	movss	%xmm0, 0x444(%rsi,%rdx,4)
181344c7c: 0f 57 c0                    	xorps	%xmm0, %xmm0
181344c7f: f3 48 0f 2a c0              	cvtsi2ss	%rax, %xmm0
181344c84: f3 0f 5e c1                 	divss	%xmm1, %xmm0
181344c88: f3 0f 11 84 96 48 04 00 00  	movss	%xmm0, 0x448(%rsi,%rdx,4)
181344c91: 0f 57 c0                    	xorps	%xmm0, %xmm0
181344c94: f3 48 0f 2a c1              	cvtsi2ss	%rcx, %xmm0
181344c99: f3 0f 5e c1                 	divss	%xmm1, %xmm0
181344c9d: f3 0f 11 84 96 4c 04 00 00  	movss	%xmm0, 0x44c(%rsi,%rdx,4)
181344ca6: ba 01 00 00 00              	movl	$0x1, %edx
181344cab: 8b 0d 4f c3 01 00           	movl	0x1c34f(%rip), %ecx     # 0x181361000
181344cb1: 48 2b d9                    	subq	%rcx, %rbx
181344cb4: 48 8b cf                    	movq	%rdi, %rcx
181344cb7: 4c 8d 83 70 f2 47 00        	leaq	0x47f270(%rbx), %r8
181344cbe: 41 ff d0                    	callq	*%r8
181344cc1: b8 01 00 00 00              	movl	$0x1, %eax
181344cc6: 48 8b 6c 24 30              	movq	0x30(%rsp), %rbp
181344ccb: 48 8b 5c 24 38              	movq	0x38(%rsp), %rbx
181344cd0: 48 8b 74 24 40              	movq	0x40(%rsp), %rsi
181344cd5: 48 83 c4 20                 	addq	$0x20, %rsp
181344cd9: 5f                          	popq	%rdi
181344cda: c3                          	retq
181344cdb: 8b 05 1f c3 01 00           	movl	0x1c31f(%rip), %eax     # 0x181361000
181344ce1: 48 8b d3                    	movq	%rbx, %rdx
181344ce4: 48 2b d0                    	subq	%rax, %rdx
181344ce7: 48 8b cf                    	movq	%rdi, %rcx
181344cea: 48 81 c2 d0 f4 47 00        	addq	$0x47f4d0, %rdx         # imm = 0x47F4D0
181344cf1: ff d2                       	callq	*%rdx
181344cf3: 8b 0d 07 c3 01 00           	movl	0x1c307(%rip), %ecx     # 0x181361000
181344cf9: 48 8d 15 40 a8 01 00        	leaq	0x1a840(%rip), %rdx     # 0x18135f540
181344d00: 48 2b d9                    	subq	%rcx, %rbx
181344d03: 48 8b cf                    	movq	%rdi, %rcx
181344d06: 4c 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %r8
181344d0d: 41 ff d0                    	callq	*%r8
181344d10: b8 02 00 00 00              	movl	$0x2, %eax
181344d15: eb af                       	jmp	0x181344cc6 <.helpTxt+0x6cc6>
181344d17: 8b 0d e3 c2 01 00           	movl	0x1c2e3(%rip), %ecx     # 0x181361000
181344d1d: 48 8b c3                    	movq	%rbx, %rax
181344d20: 48 2b c1                    	subq	%rcx, %rax
181344d23: 48 8b cf                    	movq	%rdi, %rcx
181344d26: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181344d2c: ff d0                       	callq	*%rax
181344d2e: 8b 05 cc c2 01 00           	movl	0x1c2cc(%rip), %eax     # 0x181361000
181344d34: 48 8d 15 f5 a7 01 00        	leaq	0x1a7f5(%rip), %rdx     # 0x18135f530
181344d3b: 48 2b d8                    	subq	%rax, %rbx
181344d3e: 48 8b cf                    	movq	%rdi, %rcx
181344d41: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
181344d48: ff d0                       	callq	*%rax
181344d4a: 48 8b 5c 24 38              	movq	0x38(%rsp), %rbx
181344d4f: b8 02 00 00 00              	movl	$0x2, %eax
181344d54: 48 8b 74 24 40              	movq	0x40(%rsp), %rsi
181344d59: 48 83 c4 20                 	addq	$0x20, %rsp
181344d5d: 5f                          	popq	%rdi
181344d5e: c3                          	retq
181344d5f: cc                          	int3
181344d60: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
181344d65: 57                          	pushq	%rdi
181344d66: 48 83 ec 20                 	subq	$0x20, %rsp
181344d6a: 8b 15 90 c2 01 00           	movl	0x1c290(%rip), %edx     # 0x181361000
181344d70: 48 8d 1d 89 c2 01 00        	leaq	0x1c289(%rip), %rbx     # 0x181361000
181344d77: 48 8b c3                    	movq	%rbx, %rax
181344d7a: 48 8b f9                    	movq	%rcx, %rdi
181344d7d: 48 2b c2                    	subq	%rdx, %rax
181344d80: ba 01 00 00 00              	movl	$0x1, %edx
181344d85: 48 05 10 fe 47 00           	addq	$0x47fe10, %rax         # imm = 0x47FE10
181344d8b: ff d0                       	callq	*%rax
181344d8d: 8b 0d 6d c2 01 00           	movl	0x1c26d(%rip), %ecx     # 0x181361000
181344d93: 83 f8 05                    	cmpl	$0x5, %eax
181344d96: 48 8b c3                    	movq	%rbx, %rax
181344d99: 74 3a                       	je	0x181344dd5 <.helpTxt+0x6dd5>
181344d9b: 48 2b c1                    	subq	%rcx, %rax
181344d9e: 48 8b cf                    	movq	%rdi, %rcx
181344da1: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181344da7: ff d0                       	callq	*%rax
181344da9: 8b 05 51 c2 01 00           	movl	0x1c251(%rip), %eax     # 0x181361000
181344daf: 48 8d 15 5a a7 01 00        	leaq	0x1a75a(%rip), %rdx     # 0x18135f510
181344db6: 48 2b d8                    	subq	%rax, %rbx
181344db9: 48 8b cf                    	movq	%rdi, %rcx
181344dbc: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
181344dc3: ff d0                       	callq	*%rax
181344dc5: b8 02 00 00 00              	movl	$0x2, %eax
181344dca: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
181344dcf: 48 83 c4 20                 	addq	$0x20, %rsp
181344dd3: 5f                          	popq	%rdi
181344dd4: c3                          	retq
181344dd5: 48 2b c1                    	subq	%rcx, %rax
181344dd8: ba 04 00 00 00              	movl	$0x4, %edx
181344ddd: 48 05 b0 ef 47 00           	addq	$0x47efb0, %rax         # imm = 0x47EFB0
181344de3: 48 8b cf                    	movq	%rdi, %rcx
181344de6: ff d0                       	callq	*%rax
181344de8: 4c 8b c3                    	movq	%rbx, %r8
181344deb: ba 01 00 00 00              	movl	$0x1, %edx
181344df0: 48 8b cf                    	movq	%rdi, %rcx
181344df3: c7 00 32 4e 45 4d           	movl	$0x4d454e32, (%rax)     # imm = 0x4D454E32
181344df9: 8b 05 01 c2 01 00           	movl	0x1c201(%rip), %eax     # 0x181361000
181344dff: 4c 2b c0                    	subq	%rax, %r8
181344e02: 49 81 c0 10 f6 47 00        	addq	$0x47f610, %r8          # imm = 0x47F610
181344e09: 41 ff d0                    	callq	*%r8
181344e0c: 8b 0d ee c1 01 00           	movl	0x1c1ee(%rip), %ecx     # 0x181361000
181344e12: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181344e17: 48 2b d9                    	subq	%rcx, %rbx
181344e1a: 48 8b cf                    	movq	%rdi, %rcx
181344e1d: 4c 8d 83 90 f9 47 00        	leaq	0x47f990(%rbx), %r8
181344e24: 41 ff d0                    	callq	*%r8
181344e27: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
181344e2c: b8 01 00 00 00              	movl	$0x1, %eax
181344e31: 48 83 c4 20                 	addq	$0x20, %rsp
181344e35: 5f                          	popq	%rdi
181344e36: c3                          	retq
181344e37: cc                          	int3
181344e38: cc                          	int3
181344e39: cc                          	int3
181344e3a: cc                          	int3
181344e3b: cc                          	int3
181344e3c: cc                          	int3
181344e3d: cc                          	int3
181344e3e: cc                          	int3
181344e3f: cc                          	int3
181344e40: 40 53                       	pushq	%rbx
181344e42: 55                          	pushq	%rbp
181344e43: 56                          	pushq	%rsi
181344e44: 57                          	pushq	%rdi
181344e45: 41 54                       	pushq	%r12
181344e47: 41 55                       	pushq	%r13
181344e49: 41 56                       	pushq	%r14
181344e4b: 48 83 ec 50                 	subq	$0x50, %rsp
181344e4f: 8b 05 ab c1 01 00           	movl	0x1c1ab(%rip), %eax     # 0x181361000
181344e55: 48 8d 2d a4 c1 01 00        	leaq	0x1c1a4(%rip), %rbp     # 0x181361000
181344e5c: 48 8b f1                    	movq	%rcx, %rsi
181344e5f: 48 8b fd                    	movq	%rbp, %rdi
181344e62: 48 2b f8                    	subq	%rax, %rdi
181344e65: 48 8b dd                    	movq	%rbp, %rbx
181344e68: 8b 05 92 c1 01 00           	movl	0x1c192(%rip), %eax     # 0x181361000
181344e6e: 4c 8b f5                    	movq	%rbp, %r14
181344e71: 48 2b d8                    	subq	%rax, %rbx
181344e74: 48 81 c7 10 fe 47 00        	addq	$0x47fe10, %rdi         # imm = 0x47FE10
181344e7b: 8b 05 7f c1 01 00           	movl	0x1c17f(%rip), %eax     # 0x181361000
181344e81: ba 01 00 00 00              	movl	$0x1, %edx
181344e86: 8b 0d 74 c1 01 00           	movl	0x1c174(%rip), %ecx     # 0x181361000
181344e8c: 4c 2b f0                    	subq	%rax, %r14
181344e8f: 48 8b c5                    	movq	%rbp, %rax
181344e92: 48 89 7c 24 30              	movq	%rdi, 0x30(%rsp)
181344e97: 48 2b c1                    	subq	%rcx, %rax
181344e9a: 49 81 c6 70 eb 47 00        	addq	$0x47eb70, %r14         # imm = 0x47EB70
181344ea1: 48 05 00 39 05 00           	addq	$0x53900, %rax          # imm = 0x53900
181344ea7: 4c 89 b4 24 a8 00 00 00     	movq	%r14, 0xa8(%rsp)
181344eaf: 48 8b ce                    	movq	%rsi, %rcx
181344eb2: 48 89 44 24 38              	movq	%rax, 0x38(%rsp)
181344eb7: ff d0                       	callq	*%rax
181344eb9: 4c 8b e0                    	movq	%rax, %r12
181344ebc: 49 bd ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %r13 # imm = 0x7FFFFFFDFFFF
181344ec6: 48 05 00 00 ff ff           	addq	$-0x10000, %rax         # imm = 0xFFFF0000
181344ecc: 49 3b c5                    	cmpq	%r13, %rax
181344ecf: 0f 87 d4 05 00 00           	ja	0x1813454a9 <.helpTxt+0x74a9>
181344ed5: 41 83 7c 24 04 05           	cmpl	$0x5, 0x4(%r12)
181344edb: 0f 85 c8 05 00 00           	jne	0x1813454a9 <.helpTxt+0x74a9>
181344ee1: ba 02 00 00 00              	movl	$0x2, %edx
181344ee6: 48 8b ce                    	movq	%rsi, %rcx
181344ee9: ff d7                       	callq	*%rdi
181344eeb: 83 f8 05                    	cmpl	$0x5, %eax
181344eee: 74 47                       	je	0x181344f37 <.helpTxt+0x6f37>
181344ef0: 8b 0d 0a c1 01 00           	movl	0x1c10a(%rip), %ecx     # 0x181361000
181344ef6: 48 8b c5                    	movq	%rbp, %rax
181344ef9: 48 2b c1                    	subq	%rcx, %rax
181344efc: 48 8b ce                    	movq	%rsi, %rcx
181344eff: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181344f05: ff d0                       	callq	*%rax
181344f07: 8b 05 f3 c0 01 00           	movl	0x1c0f3(%rip), %eax     # 0x181361000
181344f0d: 48 8d 15 9c 9d 01 00        	leaq	0x19d9c(%rip), %rdx     # 0x18135ecb0
181344f14: 48 2b e8                    	subq	%rax, %rbp
181344f17: 48 8b ce                    	movq	%rsi, %rcx
181344f1a: 48 8d 85 30 f5 47 00        	leaq	0x47f530(%rbp), %rax
181344f21: ff d0                       	callq	*%rax
181344f23: b8 02 00 00 00              	movl	$0x2, %eax
181344f28: 48 83 c4 50                 	addq	$0x50, %rsp
181344f2c: 41 5e                       	popq	%r14
181344f2e: 41 5d                       	popq	%r13
181344f30: 41 5c                       	popq	%r12
181344f32: 5f                          	popq	%rdi
181344f33: 5e                          	popq	%rsi
181344f34: 5d                          	popq	%rbp
181344f35: 5b                          	popq	%rbx
181344f36: c3                          	retq
181344f37: 4c 89 bc 24 90 00 00 00     	movq	%r15, 0x90(%rsp)
181344f3f: 48 8d 83 40 e1 47 00        	leaq	0x47e140(%rbx), %rax
181344f46: ba 03 00 00 00              	movl	$0x3, %edx
181344f4b: 0f 29 74 24 40              	movaps	%xmm6, 0x40(%rsp)
181344f50: 48 8b ce                    	movq	%rsi, %rcx
181344f53: ff d0                       	callq	*%rax
181344f55: 66 0f 2f 05 3b a7 01 00     	comisd	0x1a73b(%rip), %xmm0    # 0x18135f698
181344f5d: 0f 28 f0                    	movaps	%xmm0, %xmm6
181344f60: 0f 82 37 05 00 00           	jb	0x18134549d <.helpTxt+0x749d>
181344f66: f2 0f 10 0d 32 a7 01 00     	movsd	0x1a732(%rip), %xmm1    # 0x18135f6a0
181344f6e: 66 0f 2f c8                 	comisd	%xmm0, %xmm1
181344f72: 0f 82 25 05 00 00           	jb	0x18134549d <.helpTxt+0x749d>
181344f78: f2 44 0f 2c f8              	cvttsd2si	%xmm0, %r15d
181344f7d: 44 89 bc 24 a0 00 00 00     	movl	%r15d, 0xa0(%rsp)
181344f85: 66 41 0f 6e cf              	movd	%r15d, %xmm1
181344f8a: f3 0f e6 c9                 	cvtdq2pd	%xmm1, %xmm1
181344f8e: 66 0f 2e c1                 	ucomisd	%xmm1, %xmm0
181344f92: 0f 8a 05 05 00 00           	jp	0x18134549d <.helpTxt+0x749d>
181344f98: 0f 85 ff 04 00 00           	jne	0x18134549d <.helpTxt+0x749d>
181344f9e: 4c 8d 05 5b 9d 01 00        	leaq	0x19d5b(%rip), %r8      # 0x18135ed00
181344fa5: ba f0 d8 ff ff              	movl	$0xffffd8f0, %edx       # imm = 0xFFFFD8F0
181344faa: 48 8b ce                    	movq	%rsi, %rcx
181344fad: 41 ff d6                    	callq	*%r14
181344fb0: 8b 0d 4a c0 01 00           	movl	0x1c04a(%rip), %ecx     # 0x181361000
181344fb6: 48 8b c5                    	movq	%rbp, %rax
181344fb9: 48 2b c1                    	subq	%rcx, %rax
181344fbc: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181344fc1: 48 05 90 fd 47 00           	addq	$0x47fd90, %rax         # imm = 0x47FD90
181344fc7: 48 8b ce                    	movq	%rsi, %rcx
181344fca: ff d0                       	callq	*%rax
181344fcc: 8b 0d 2e c0 01 00           	movl	0x1c02e(%rip), %ecx     # 0x181361000
181344fd2: 48 8b d8                    	movq	%rax, %rbx
181344fd5: 48 8b c5                    	movq	%rbp, %rax
181344fd8: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181344fdd: 48 2b c1                    	subq	%rcx, %rax
181344fe0: 48 8b ce                    	movq	%rsi, %rcx
181344fe3: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
181344fe9: ff d0                       	callq	*%rax
181344feb: 48 8d 83 00 00 ff ff        	leaq	-0x10000(%rbx), %rax
181344ff2: 49 3b c5                    	cmpq	%r13, %rax
181344ff5: 0f 87 96 04 00 00           	ja	0x181345491 <.helpTxt+0x7491>
181344ffb: 48 8b 83 a0 00 00 00        	movq	0xa0(%rbx), %rax
181345002: 48 2d 00 00 01 00           	subq	$0x10000, %rax          # imm = 0x10000
181345008: 49 3b c5                    	cmpq	%r13, %rax
18134500b: 0f 87 80 04 00 00           	ja	0x181345491 <.helpTxt+0x7491>
181345011: 8b 0d e9 bf 01 00           	movl	0x1bfe9(%rip), %ecx     # 0x181361000
181345017: 48 8b c5                    	movq	%rbp, %rax
18134501a: 48 2b c1                    	subq	%rcx, %rax
18134501d: ba 38 0d 00 00              	movl	$0xd38, %edx            # imm = 0xD38
181345022: 48 05 b0 ef 47 00           	addq	$0x47efb0, %rax         # imm = 0x47EFB0
181345028: 48 8b ce                    	movq	%rsi, %rcx
18134502b: ff d0                       	callq	*%rax
18134502d: 48 8b f8                    	movq	%rax, %rdi
181345030: 45 33 c0                    	xorl	%r8d, %r8d
181345033: 41 8b d0                    	movl	%r8d, %edx
181345036: 89 94 24 98 00 00 00        	movl	%edx, 0x98(%rsp)
18134503d: c7 00 31 4b 50 4d           	movl	$0x4d504b31, (%rax)     # imm = 0x4D504B31
181345043: f2 48 0f 2c ce              	cvttsd2si	%xmm6, %rcx
181345048: 89 48 04                    	movl	%ecx, 0x4(%rax)
18134504b: 41 8b 04 24                 	movl	(%r12), %eax
18134504f: 89 47 08                    	movl	%eax, 0x8(%rdi)
181345052: 44 89 47 0c                 	movl	%r8d, 0xc(%rdi)
181345056: 48 8b 83 a0 00 00 00        	movq	0xa0(%rbx), %rax
18134505d: 48 89 47 10                 	movq	%rax, 0x10(%rdi)
181345061: 48 c7 87 c0 04 00 00 ff ff ff ff    	movq	$-0x1, 0x4c0(%rdi)
18134506c: 48 c7 87 c8 04 00 00 ff ff ff ff    	movq	$-0x1, 0x4c8(%rdi)
181345077: 48 c7 87 d0 04 00 00 ff ff ff ff    	movq	$-0x1, 0x4d0(%rdi)
181345082: 48 c7 87 d8 04 00 00 ff ff ff ff    	movq	$-0x1, 0x4d8(%rdi)
18134508d: c7 87 e8 08 00 00 01 00 00 00       	movl	$0x1, 0x8e8(%rdi)
181345097: c7 87 ec 08 00 00 ff ff ff ff       	movl	$0xffffffff, 0x8ec(%rdi) # imm = 0xFFFFFFFF
1813450a1: 44 89 87 f0 08 00 00        	movl	%r8d, 0x8f0(%rdi)
1813450a8: 89 8f 10 09 00 00           	movl	%ecx, 0x910(%rdi)
1813450ae: 44 88 87 30 09 00 00        	movb	%r8b, 0x930(%rdi)
1813450b5: 45 85 ff                    	testl	%r15d, %r15d
1813450b8: 0f 8e de 02 00 00           	jle	0x18134539c <.helpTxt+0x739c>
1813450be: f3 0f 10 35 ea a5 01 00     	movss	0x1a5ea(%rip), %xmm6    # 0x18135f6b0
1813450c6: 48 8d 87 48 04 00 00        	leaq	0x448(%rdi), %rax
1813450cd: 48 89 44 24 20              	movq	%rax, 0x20(%rsp)
1813450d2: 4c 8d 6f 18                 	leaq	0x18(%rdi), %r13
1813450d6: 45 8b f8                    	movl	%r8d, %r15d
1813450d9: 4c 89 44 24 28              	movq	%r8, 0x28(%rsp)
1813450de: 45 8b f0                    	movl	%r8d, %r14d
1813450e1: 8b 0d 19 bf 01 00           	movl	0x1bf19(%rip), %ecx     # 0x181361000
1813450e7: 44 8d 42 01                 	leal	0x1(%rdx), %r8d
1813450eb: 48 8b c5                    	movq	%rbp, %rax
1813450ee: ba 02 00 00 00              	movl	$0x2, %edx
1813450f3: 48 2b c1                    	subq	%rcx, %rax
1813450f6: 48 8b ce                    	movq	%rsi, %rcx
1813450f9: 48 05 f0 f6 47 00           	addq	$0x47f6f0, %rax         # imm = 0x47F6F0
1813450ff: ff d0                       	callq	*%rax
181345101: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181345106: 48 8b ce                    	movq	%rsi, %rcx
181345109: ff 54 24 30                 	callq	*0x30(%rsp)
18134510d: 48 8b ce                    	movq	%rsi, %rcx
181345110: 83 f8 05                    	cmpl	$0x5, %eax
181345113: 0f 85 27 03 00 00           	jne	0x181345440 <.helpTxt+0x7440>
181345119: 4c 8d 05 30 9c 01 00        	leaq	0x19c30(%rip), %r8      # 0x18135ed50
181345120: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181345125: ff 94 24 a8 00 00 00        	callq	*0xa8(%rsp)
18134512c: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181345131: 48 8b ce                    	movq	%rsi, %rcx
181345134: ff 54 24 38                 	callq	*0x38(%rsp)
181345138: 8b 0d c2 be 01 00           	movl	0x1bec2(%rip), %ecx     # 0x181361000
18134513e: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181345143: 48 8b d8                    	movq	%rax, %rbx
181345146: 48 8b c5                    	movq	%rbp, %rax
181345149: 48 2b c1                    	subq	%rcx, %rax
18134514c: 48 8b ce                    	movq	%rsi, %rcx
18134514f: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
181345155: ff d0                       	callq	*%rax
181345157: 48 8d 83 00 00 ff ff        	leaq	-0x10000(%rbx), %rax
18134515e: 48 b9 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rcx # imm = 0x7FFFFFFDFFFF
181345168: 48 3b c1                    	cmpq	%rcx, %rax
18134516b: 0f 87 c6 02 00 00           	ja	0x181345437 <.helpTxt+0x7437>
181345171: 83 7b 04 05                 	cmpl	$0x5, 0x4(%rbx)
181345175: 0f 85 bc 02 00 00           	jne	0x181345437 <.helpTxt+0x7437>
18134517b: 49 3b dc                    	cmpq	%r12, %rbx
18134517e: 0f 84 b3 02 00 00           	je	0x181345437 <.helpTxt+0x7437>
181345184: 8b 03                       	movl	(%rbx), %eax
181345186: 33 c9                       	xorl	%ecx, %ecx
181345188: 41 89 45 00                 	movl	%eax, (%r13)
18134518c: 4d 85 ff                    	testq	%r15, %r15
18134518f: 7e 1a                       	jle	0x1813451ab <.helpTxt+0x71ab>
181345191: 8b d0                       	movl	%eax, %edx
181345193: 48 8d 47 18                 	leaq	0x18(%rdi), %rax
181345197: 39 10                       	cmpl	%edx, (%rax)
181345199: 0f 84 33 02 00 00           	je	0x1813453d2 <.helpTxt+0x73d2>
18134519f: 48 ff c1                    	incq	%rcx
1813451a2: 48 83 c0 04                 	addq	$0x4, %rax
1813451a6: 49 3b cf                    	cmpq	%r15, %rcx
1813451a9: 7c ec                       	jl	0x181345197 <.helpTxt+0x7197>
1813451ab: 48 8b 9c 24 a8 00 00 00     	movq	0xa8(%rsp), %rbx
1813451b3: 4c 8d 05 f6 9b 01 00        	leaq	0x19bf6(%rip), %r8      # 0x18135edb0
1813451ba: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
1813451bf: 48 8b ce                    	movq	%rsi, %rcx
1813451c2: ff d3                       	callq	*%rbx
1813451c4: 8b 0d 36 be 01 00           	movl	0x1be36(%rip), %ecx     # 0x181361000
1813451ca: 48 8b c5                    	movq	%rbp, %rax
1813451cd: 48 2b c1                    	subq	%rcx, %rax
1813451d0: 45 33 c0                    	xorl	%r8d, %r8d
1813451d3: 48 05 90 e0 47 00           	addq	$0x47e090, %rax         # imm = 0x47E090
1813451d9: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
1813451de: 48 8b ce                    	movq	%rsi, %rcx
1813451e1: ff d0                       	callq	*%rax
1813451e3: 4c 8b c8                    	movq	%rax, %r9
1813451e6: 33 d2                       	xorl	%edx, %edx
1813451e8: b9 01 00 00 00              	movl	$0x1, %ecx
1813451ed: 0f 1f 00                    	nopl	(%rax)
1813451f0: 45 0f b6 44 09 ff           	movzbl	-0x1(%r9,%rcx), %r8d
1813451f6: 45 84 c0                    	testb	%r8b, %r8b
1813451f9: 74 67                       	je	0x181345262 <.helpTxt+0x7262>
1813451fb: 48 81 fa 80 00 00 00        	cmpq	$0x80, %rdx
181345202: 7d 09                       	jge	0x18134520d <.helpTxt+0x720d>
181345204: 49 8d 04 16                 	leaq	(%r14,%rdx), %rax
181345208: 44 88 44 38 38              	movb	%r8b, 0x38(%rax,%rdi)
18134520d: 45 0f b6 04 09              	movzbl	(%r9,%rcx), %r8d
181345212: 45 84 c0                    	testb	%r8b, %r8b
181345215: 0f 84 af 01 00 00           	je	0x1813453ca <.helpTxt+0x73ca>
18134521b: 48 81 f9 80 00 00 00        	cmpq	$0x80, %rcx
181345222: 73 09                       	jae	0x18134522d <.helpTxt+0x722d>
181345224: 49 8d 04 16                 	leaq	(%r14,%rdx), %rax
181345228: 44 88 44 38 39              	movb	%r8b, 0x39(%rax,%rdi)
18134522d: 45 0f b6 44 09 01           	movzbl	0x1(%r9,%rcx), %r8d
181345233: 48 8d 41 01                 	leaq	0x1(%rcx), %rax
181345237: 45 84 c0                    	testb	%r8b, %r8b
18134523a: 0f 84 82 01 00 00           	je	0x1813453c2 <.helpTxt+0x73c2>
181345240: 48 3d 80 00 00 00           	cmpq	$0x80, %rax
181345246: 7d 09                       	jge	0x181345251 <.helpTxt+0x7251>
181345248: 49 8d 04 16                 	leaq	(%r14,%rdx), %rax
18134524c: 44 88 44 38 3a              	movb	%r8b, 0x3a(%rax,%rdi)
181345251: 48 83 c2 03                 	addq	$0x3, %rdx
181345255: 48 83 c1 03                 	addq	$0x3, %rcx
181345259: 48 81 f9 82 00 00 00        	cmpq	$0x82, %rcx
181345260: 7c 8e                       	jl	0x1813451f0 <.helpTxt+0x71f0>
181345262: 48 85 d2                    	testq	%rdx, %rdx
181345265: 0f 84 92 01 00 00           	je	0x1813453fd <.helpTxt+0x73fd>
18134526b: 48 81 fa 80 00 00 00        	cmpq	$0x80, %rdx
181345272: 0f 8f 85 01 00 00           	jg	0x1813453fd <.helpTxt+0x73fd>
181345278: 49 8d 04 16                 	leaq	(%r14,%rdx), %rax
18134527c: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181345281: c6 44 38 38 00              	movb	$0x0, 0x38(%rax,%rdi)
181345286: 48 8b c5                    	movq	%rbp, %rax
181345289: 8b 0d 71 bd 01 00           	movl	0x1bd71(%rip), %ecx     # 0x181361000
18134528f: 48 2b c1                    	subq	%rcx, %rax
181345292: 48 8b ce                    	movq	%rsi, %rcx
181345295: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
18134529b: ff d0                       	callq	*%rax
18134529d: 4c 8d 05 4c 9b 01 00        	leaq	0x19b4c(%rip), %r8      # 0x18135edf0
1813452a4: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
1813452a9: 48 8b ce                    	movq	%rsi, %rcx
1813452ac: ff d3                       	callq	*%rbx
1813452ae: 8b 0d 4c bd 01 00           	movl	0x1bd4c(%rip), %ecx     # 0x181361000
1813452b4: 48 8b c5                    	movq	%rbp, %rax
1813452b7: 48 2b c1                    	subq	%rcx, %rax
1813452ba: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
1813452bf: 48 05 b0 3e 06 00           	addq	$0x63eb0, %rax          # imm = 0x63EB0
1813452c5: 48 8b ce                    	movq	%rsi, %rcx
1813452c8: ff d0                       	callq	*%rax
1813452ca: 8b 0d 30 bd 01 00           	movl	0x1bd30(%rip), %ecx     # 0x181361000
1813452d0: ba fd ff ff ff              	movl	$0xfffffffd, %edx       # imm = 0xFFFFFFFD
1813452d5: 8b d8                       	movl	%eax, %ebx
1813452d7: 48 8b c5                    	movq	%rbp, %rax
1813452da: 48 2b c1                    	subq	%rcx, %rax
1813452dd: 48 8b ce                    	movq	%rsi, %rcx
1813452e0: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
1813452e6: ff d0                       	callq	*%rax
1813452e8: 4c 8b 44 24 28              	movq	0x28(%rsp), %r8
1813452ed: 0f 57 c0                    	xorps	%xmm0, %xmm0
1813452f0: 48 8b 4c 24 20              	movq	0x20(%rsp), %rcx
1813452f5: 49 ff c7                    	incq	%r15
1813452f8: 8b 94 24 98 00 00 00        	movl	0x98(%rsp), %edx
1813452ff: 49 81 c6 81 00 00 00        	addq	$0x81, %r14
181345306: 0f b6 c3                    	movzbl	%bl, %eax
181345309: ff c2                       	incl	%edx
18134530b: 49 83 c5 04                 	addq	$0x4, %r13
18134530f: 89 94 24 98 00 00 00        	movl	%edx, 0x98(%rsp)
181345316: f3 48 0f 2a c0              	cvtsi2ss	%rax, %xmm0
18134531b: 8b c3                       	movl	%ebx, %eax
18134531d: c1 e8 08                    	shrl	$0x8, %eax
181345320: 0f b6 c0                    	movzbl	%al, %eax
181345323: f3 0f 5e c6                 	divss	%xmm6, %xmm0
181345327: f3 41 0f 11 84 38 40 04 00 00       	movss	%xmm0, 0x440(%r8,%rdi)
181345331: 0f 57 c0                    	xorps	%xmm0, %xmm0
181345334: f3 48 0f 2a c0              	cvtsi2ss	%rax, %xmm0
181345339: 8b c3                       	movl	%ebx, %eax
18134533b: c1 eb 18                    	shrl	$0x18, %ebx
18134533e: c1 e8 10                    	shrl	$0x10, %eax
181345341: 0f b6 c0                    	movzbl	%al, %eax
181345344: f3 0f 5e c6                 	divss	%xmm6, %xmm0
181345348: f3 0f 11 41 fc              	movss	%xmm0, -0x4(%rcx)
18134534d: 0f 57 c0                    	xorps	%xmm0, %xmm0
181345350: f3 48 0f 2a c0              	cvtsi2ss	%rax, %xmm0
181345355: 8b c3                       	movl	%ebx, %eax
181345357: f3 0f 5e c6                 	divss	%xmm6, %xmm0
18134535b: f3 0f 11 01                 	movss	%xmm0, (%rcx)
18134535f: 0f 57 c0                    	xorps	%xmm0, %xmm0
181345362: f3 48 0f 2a c0              	cvtsi2ss	%rax, %xmm0
181345367: 48 83 c1 10                 	addq	$0x10, %rcx
18134536b: 48 89 4c 24 20              	movq	%rcx, 0x20(%rsp)
181345370: f3 0f 5e c6                 	divss	%xmm6, %xmm0
181345374: f3 41 0f 11 84 38 4c 04 00 00       	movss	%xmm0, 0x44c(%r8,%rdi)
18134537e: 49 83 c0 10                 	addq	$0x10, %r8
181345382: 4c 89 44 24 28              	movq	%r8, 0x28(%rsp)
181345387: 3b 94 24 a0 00 00 00        	cmpl	0xa0(%rsp), %edx
18134538e: 0f 8c 4d fd ff ff           	jl	0x1813450e1 <.helpTxt+0x70e1>
181345394: 4c 8b b4 24 a8 00 00 00     	movq	0xa8(%rsp), %r14
18134539c: 8b 57 08                    	movl	0x8(%rdi), %edx
18134539f: 41 b8 05 00 00 00           	movl	$0x5, %r8d
1813453a5: 48 8b cf                    	movq	%rdi, %rcx
1813453a8: e8 53 cf ff ff              	callq	0x181342300 <.helpTxt+0x4300>
1813453ad: 48 8b ce                    	movq	%rsi, %rcx
1813453b0: 49 3b c4                    	cmpq	%r12, %rax
1813453b3: 0f 84 90 00 00 00           	je	0x181345449 <.helpTxt+0x7449>
1813453b9: 48 8d 15 38 9a 01 00        	leaq	0x19a38(%rip), %rdx     # 0x18135edf8
1813453c0: eb 1a                       	jmp	0x1813453dc <.helpTxt+0x73dc>
1813453c2: 48 8b d0                    	movq	%rax, %rdx
1813453c5: e9 98 fe ff ff              	jmp	0x181345262 <.helpTxt+0x7262>
1813453ca: 48 8b d1                    	movq	%rcx, %rdx
1813453cd: e9 99 fe ff ff              	jmp	0x18134526b <.helpTxt+0x726b>
1813453d2: 48 8d 15 af 99 01 00        	leaq	0x199af(%rip), %rdx     # 0x18135ed88
1813453d9: 48 8b ce                    	movq	%rsi, %rcx
1813453dc: e8 bf ce ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
1813453e1: 4c 8b bc 24 90 00 00 00     	movq	0x90(%rsp), %r15
1813453e9: 0f 28 74 24 40              	movaps	0x40(%rsp), %xmm6
1813453ee: 48 83 c4 50                 	addq	$0x50, %rsp
1813453f2: 41 5e                       	popq	%r14
1813453f4: 41 5d                       	popq	%r13
1813453f6: 41 5c                       	popq	%r12
1813453f8: 5f                          	popq	%rdi
1813453f9: 5e                          	popq	%rsi
1813453fa: 5d                          	popq	%rbp
1813453fb: 5b                          	popq	%rbx
1813453fc: c3                          	retq
1813453fd: 8b 0d fd bb 01 00           	movl	0x1bbfd(%rip), %ecx     # 0x181361000
181345403: 48 8b c5                    	movq	%rbp, %rax
181345406: 48 2b c1                    	subq	%rcx, %rax
181345409: 48 8b ce                    	movq	%rsi, %rcx
18134540c: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181345412: ff d0                       	callq	*%rax
181345414: 8b 05 e6 bb 01 00           	movl	0x1bbe6(%rip), %eax     # 0x181361000
18134541a: 48 8d 15 97 99 01 00        	leaq	0x19997(%rip), %rdx     # 0x18135edb8
181345421: 48 2b e8                    	subq	%rax, %rbp
181345424: 48 8b ce                    	movq	%rsi, %rcx
181345427: 48 8d 85 30 f5 47 00        	leaq	0x47f530(%rbp), %rax
18134542e: ff d0                       	callq	*%rax
181345430: b8 02 00 00 00              	movl	$0x2, %eax
181345435: eb aa                       	jmp	0x1813453e1 <.helpTxt+0x73e1>
181345437: 48 8d 15 1a 99 01 00        	leaq	0x1991a(%rip), %rdx     # 0x18135ed58
18134543e: eb 99                       	jmp	0x1813453d9 <.helpTxt+0x73d9>
181345440: 48 8d 15 e9 98 01 00        	leaq	0x198e9(%rip), %rdx     # 0x18135ed30
181345447: eb 93                       	jmp	0x1813453dc <.helpTxt+0x73dc>
181345449: 4c 8d 05 c8 99 01 00        	leaq	0x199c8(%rip), %r8      # 0x18135ee18
181345450: 49 89 bc 24 40 02 00 00     	movq	%rdi, 0x240(%r12)
181345458: ba f0 d8 ff ff              	movl	$0xffffd8f0, %edx       # imm = 0xFFFFD8F0
18134545d: 41 c7 84 24 38 02 00 00 31 4b 50 4d 	movl	$0x4d504b31, 0x238(%r12) # imm = 0x4D504B31
181345469: 41 ff d6                    	callq	*%r14
18134546c: 8b 0d 8e bb 01 00           	movl	0x1bb8e(%rip), %ecx     # 0x181361000
181345472: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181345477: 48 2b e9                    	subq	%rcx, %rbp
18134547a: 48 8b ce                    	movq	%rsi, %rcx
18134547d: 4c 8d 85 90 f9 47 00        	leaq	0x47f990(%rbp), %r8
181345484: 41 ff d0                    	callq	*%r8
181345487: b8 01 00 00 00              	movl	$0x1, %eax
18134548c: e9 50 ff ff ff              	jmp	0x1813453e1 <.helpTxt+0x73e1>
181345491: 48 8d 15 78 98 01 00        	leaq	0x19878(%rip), %rdx     # 0x18135ed10
181345498: e9 3c ff ff ff              	jmp	0x1813453d9 <.helpTxt+0x73d9>
18134549d: 48 8d 15 34 98 01 00        	leaq	0x19834(%rip), %rdx     # 0x18135ecd8
1813454a4: e9 30 ff ff ff              	jmp	0x1813453d9 <.helpTxt+0x73d9>
1813454a9: 8b 0d 51 bb 01 00           	movl	0x1bb51(%rip), %ecx     # 0x181361000
1813454af: 48 8b c5                    	movq	%rbp, %rax
1813454b2: 48 2b c1                    	subq	%rcx, %rax
1813454b5: 48 8b ce                    	movq	%rsi, %rcx
1813454b8: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
1813454be: ff d0                       	callq	*%rax
1813454c0: 8b 05 3a bb 01 00           	movl	0x1bb3a(%rip), %eax     # 0x181361000
1813454c6: 48 8d 15 b3 97 01 00        	leaq	0x197b3(%rip), %rdx     # 0x18135ec80
1813454cd: 48 2b e8                    	subq	%rax, %rbp
1813454d0: 48 8b ce                    	movq	%rsi, %rcx
1813454d3: 48 8d 85 30 f5 47 00        	leaq	0x47f530(%rbp), %rax
1813454da: ff d0                       	callq	*%rax
1813454dc: b8 02 00 00 00              	movl	$0x2, %eax
1813454e1: 48 83 c4 50                 	addq	$0x50, %rsp
1813454e5: 41 5e                       	popq	%r14
1813454e7: 41 5d                       	popq	%r13
1813454e9: 41 5c                       	popq	%r12
1813454eb: 5f                          	popq	%rdi
1813454ec: 5e                          	popq	%rsi
1813454ed: 5d                          	popq	%rbp
1813454ee: 5b                          	popq	%rbx
1813454ef: c3                          	retq
1813454f0: 41 55                       	pushq	%r13
1813454f2: 41 56                       	pushq	%r14
1813454f4: 41 57                       	pushq	%r15
1813454f6: 48 81 ec e0 04 00 00        	subq	$0x4e0, %rsp            # imm = 0x4E0
1813454fd: 8b 15 fd ba 01 00           	movl	0x1bafd(%rip), %edx     # 0x181361000
181345503: 4c 8d 3d f6 ba 01 00        	leaq	0x1baf6(%rip), %r15     # 0x181361000
18134550a: 49 8b c7                    	movq	%r15, %rax
18134550d: 4c 8d 05 04 99 01 00        	leaq	0x19904(%rip), %r8      # 0x18135ee18
181345514: 48 2b c2                    	subq	%rdx, %rax
181345517: 4c 8b f1                    	movq	%rcx, %r14
18134551a: 48 05 c0 e2 47 00           	addq	$0x47e2c0, %rax         # imm = 0x47E2C0
181345520: ba 01 00 00 00              	movl	$0x1, %edx
181345525: ff d0                       	callq	*%rax
181345527: 4c 8b e8                    	movq	%rax, %r13
18134552a: 48 85 c0                    	testq	%rax, %rax
18134552d: 0f 84 40 06 00 00           	je	0x181345b73 <.helpTxt+0x7b73>
181345533: 81 38 31 4b 50 4d           	cmpl	$0x4d504b31, (%rax)     # imm = 0x4D504B31
181345539: 0f 85 34 06 00 00           	jne	0x181345b73 <.helpTxt+0x7b73>
18134553f: 8b 0d bb ba 01 00           	movl	0x1babb(%rip), %ecx     # 0x181361000
181345545: 49 8b c7                    	movq	%r15, %rax
181345548: 48 2b c1                    	subq	%rcx, %rax
18134554b: ba 02 00 00 00              	movl	$0x2, %edx
181345550: 48 05 10 fe 47 00           	addq	$0x47fe10, %rax         # imm = 0x47FE10
181345556: 49 8b ce                    	movq	%r14, %rcx
181345559: ff d0                       	callq	*%rax
18134555b: 8b 0d 9f ba 01 00           	movl	0x1ba9f(%rip), %ecx     # 0x181361000
181345561: 83 f8 05                    	cmpl	$0x5, %eax
181345564: 49 8b c7                    	movq	%r15, %rax
181345567: 74 3d                       	je	0x1813455a6 <.helpTxt+0x75a6>
181345569: 48 2b c1                    	subq	%rcx, %rax
18134556c: 49 8b ce                    	movq	%r14, %rcx
18134556f: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181345575: ff d0                       	callq	*%rax
181345577: 8b 05 83 ba 01 00           	movl	0x1ba83(%rip), %eax     # 0x181361000
18134557d: 48 8d 15 6c 99 01 00        	leaq	0x1996c(%rip), %rdx     # 0x18135eef0
181345584: 4c 2b f8                    	subq	%rax, %r15
181345587: 49 8b ce                    	movq	%r14, %rcx
18134558a: 49 8d 87 30 f5 47 00        	leaq	0x47f530(%r15), %rax
181345591: ff d0                       	callq	*%rax
181345593: b8 02 00 00 00              	movl	$0x2, %eax
181345598: 48 81 c4 e0 04 00 00        	addq	$0x4e0, %rsp            # imm = 0x4E0
18134559f: 41 5f                       	popq	%r15
1813455a1: 41 5e                       	popq	%r14
1813455a3: 41 5d                       	popq	%r13
1813455a5: c3                          	retq
1813455a6: 48 2b c1                    	subq	%rcx, %rax
1813455a9: 4c 89 a4 24 c0 04 00 00     	movq	%r12, 0x4c0(%rsp)
1813455b1: 44 0f 29 84 24 90 04 00 00  	movaps	%xmm8, 0x490(%rsp)
1813455ba: 48 05 40 e1 47 00           	addq	$0x47e140, %rax         # imm = 0x47E140
1813455c0: 44 0f 29 8c 24 80 04 00 00  	movaps	%xmm9, 0x480(%rsp)
1813455c9: ba 03 00 00 00              	movl	$0x3, %edx
1813455ce: 49 8b ce                    	movq	%r14, %rcx
1813455d1: 48 89 84 24 10 05 00 00     	movq	%rax, 0x510(%rsp)
1813455d9: 44 0f 29 94 24 70 04 00 00  	movaps	%xmm10, 0x470(%rsp)
1813455e2: ff d0                       	callq	*%rax
1813455e4: f2 44 0f 10 0d ab a0 01 00  	movsd	0x1a0ab(%rip), %xmm9    # 0x18135f698
1813455ed: 44 0f 28 d0                 	movaps	%xmm0, %xmm10
1813455f1: 66 41 0f 2f c1              	comisd	%xmm9, %xmm0
1813455f6: 0f 82 63 05 00 00           	jb	0x181345b5f <.helpTxt+0x7b5f>
1813455fc: f2 44 0f 10 05 9b a0 01 00  	movsd	0x1a09b(%rip), %xmm8    # 0x18135f6a0
181345605: 66 44 0f 2f c0              	comisd	%xmm0, %xmm8
18134560a: 0f 82 4f 05 00 00           	jb	0x181345b5f <.helpTxt+0x7b5f>
181345610: f2 44 0f 2c e0              	cvttsd2si	%xmm0, %r12d
181345615: 66 41 0f 6e cc              	movd	%r12d, %xmm1
18134561a: f3 0f e6 c9                 	cvtdq2pd	%xmm1, %xmm1
18134561e: 66 0f 2e c1                 	ucomisd	%xmm1, %xmm0
181345622: 0f 8a 37 05 00 00           	jp	0x181345b5f <.helpTxt+0x7b5f>
181345628: 0f 85 31 05 00 00           	jne	0x181345b5f <.helpTxt+0x7b5f>
18134562e: 8b 0d cc b9 01 00           	movl	0x1b9cc(%rip), %ecx     # 0x181361000
181345634: 49 8b c7                    	movq	%r15, %rax
181345637: 48 2b c1                    	subq	%rcx, %rax
18134563a: 48 89 9c 24 00 05 00 00     	movq	%rbx, 0x500(%rsp)
181345642: 48 05 00 39 05 00           	addq	$0x53900, %rax          # imm = 0x53900
181345648: ba 04 00 00 00              	movl	$0x4, %edx
18134564d: 49 8b ce                    	movq	%r14, %rcx
181345650: ff d0                       	callq	*%rax
181345652: 48 8b d8                    	movq	%rax, %rbx
181345655: 48 89 84 24 18 05 00 00     	movq	%rax, 0x518(%rsp)
18134565d: 48 05 00 00 ff ff           	addq	$-0x10000, %rax         # imm = 0xFFFF0000
181345663: 48 b9 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rcx # imm = 0x7FFFFFFDFFFF
18134566d: 48 3b c1                    	cmpq	%rcx, %rax
181345670: 0f 87 d5 04 00 00           	ja	0x181345b4b <.helpTxt+0x7b4b>
181345676: 83 7b 04 01                 	cmpl	$0x1, 0x4(%rbx)
18134567a: 0f 85 cb 04 00 00           	jne	0x181345b4b <.helpTxt+0x7b4b>
181345680: 8b 13                       	movl	(%rbx), %edx
181345682: 41 b8 01 00 00 00           	movl	$0x1, %r8d
181345688: 49 8b cd                    	movq	%r13, %rcx
18134568b: e8 70 cc ff ff              	callq	0x181342300 <.helpTxt+0x4300>
181345690: 48 3b c3                    	cmpq	%rbx, %rax
181345693: 0f 85 b2 04 00 00           	jne	0x181345b4b <.helpTxt+0x7b4b>
181345699: 8b 0d 61 b9 01 00           	movl	0x1b961(%rip), %ecx     # 0x181361000
18134569f: 49 8b c7                    	movq	%r15, %rax
1813456a2: 48 89 ac 24 d8 04 00 00     	movq	%rbp, 0x4d8(%rsp)
1813456aa: 48 2b c1                    	subq	%rcx, %rax
1813456ad: 48 89 b4 24 d0 04 00 00     	movq	%rsi, 0x4d0(%rsp)
1813456b5: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
1813456bb: 48 89 bc 24 c8 04 00 00     	movq	%rdi, 0x4c8(%rsp)
1813456c3: 33 ed                       	xorl	%ebp, %ebp
1813456c5: 33 f6                       	xorl	%esi, %esi
1813456c7: 0f 29 b4 24 b0 04 00 00     	movaps	%xmm6, 0x4b0(%rsp)
1813456cf: 0f 29 bc 24 a0 04 00 00     	movaps	%xmm7, 0x4a0(%rsp)
1813456d7: 48 89 84 24 08 05 00 00     	movq	%rax, 0x508(%rsp)
1813456df: 45 85 e4                    	testl	%r12d, %r12d
1813456e2: 0f 8e 27 03 00 00           	jle	0x181345a0f <.helpTxt+0x7a0f>
1813456e8: 33 ff                       	xorl	%edi, %edi
1813456ea: 33 db                       	xorl	%ebx, %ebx
1813456ec: 0f 1f 40 00                 	nopl	(%rax)
1813456f0: 8b 0d 0a b9 01 00           	movl	0x1b90a(%rip), %ecx     # 0x181361000
1813456f6: 44 8d 46 01                 	leal	0x1(%rsi), %r8d
1813456fa: 49 8b c7                    	movq	%r15, %rax
1813456fd: ba 02 00 00 00              	movl	$0x2, %edx
181345702: 48 2b c1                    	subq	%rcx, %rax
181345705: 49 8b ce                    	movq	%r14, %rcx
181345708: 48 05 f0 f6 47 00           	addq	$0x47f6f0, %rax         # imm = 0x47F6F0
18134570e: ff d0                       	callq	*%rax
181345710: 8b 0d ea b8 01 00           	movl	0x1b8ea(%rip), %ecx     # 0x181361000
181345716: 49 8b c7                    	movq	%r15, %rax
181345719: 48 2b c1                    	subq	%rcx, %rax
18134571c: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181345721: 48 05 10 fe 47 00           	addq	$0x47fe10, %rax         # imm = 0x47FE10
181345727: 49 8b ce                    	movq	%r14, %rcx
18134572a: ff d0                       	callq	*%rax
18134572c: 49 8b ce                    	movq	%r14, %rcx
18134572f: 83 f8 05                    	cmpl	$0x5, %eax
181345732: 0f 85 01 03 00 00           	jne	0x181345a39 <.helpTxt+0x7a39>
181345738: 4c 8d 05 39 98 01 00        	leaq	0x19839(%rip), %r8      # 0x18135ef78
18134573f: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181345744: ff 94 24 08 05 00 00        	callq	*0x508(%rsp)
18134574b: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181345750: 49 8b ce                    	movq	%r14, %rcx
181345753: ff 94 24 10 05 00 00        	callq	*0x510(%rsp)
18134575a: 8b 0d a0 b8 01 00           	movl	0x1b8a0(%rip), %ecx     # 0x181361000
181345760: 49 8b c7                    	movq	%r15, %rax
181345763: 48 2b c1                    	subq	%rcx, %rax
181345766: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
18134576b: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
181345771: 49 8b ce                    	movq	%r14, %rcx
181345774: 0f 28 f0                    	movaps	%xmm0, %xmm6
181345777: ff d0                       	callq	*%rax
181345779: 4c 8d 05 00 98 01 00        	leaq	0x19800(%rip), %r8      # 0x18135ef80
181345780: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181345785: 49 8b ce                    	movq	%r14, %rcx
181345788: ff 94 24 08 05 00 00        	callq	*0x508(%rsp)
18134578f: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181345794: 49 8b ce                    	movq	%r14, %rcx
181345797: ff 94 24 10 05 00 00        	callq	*0x510(%rsp)
18134579e: 8b 0d 5c b8 01 00           	movl	0x1b85c(%rip), %ecx     # 0x181361000
1813457a4: 49 8b c7                    	movq	%r15, %rax
1813457a7: 48 2b c1                    	subq	%rcx, %rax
1813457aa: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813457af: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
1813457b5: 49 8b ce                    	movq	%r14, %rcx
1813457b8: 0f 28 f8                    	movaps	%xmm0, %xmm7
1813457bb: ff d0                       	callq	*%rax
1813457bd: 8d 4d 01                    	leal	0x1(%rbp), %ecx
1813457c0: 0f 57 c9                    	xorps	%xmm1, %xmm1
1813457c3: f2 48 0f 2a c9              	cvtsi2sd	%rcx, %xmm1
1813457c8: 66 0f 2e f1                 	ucomisd	%xmm1, %xmm6
1813457cc: 0f 8a 5b 02 00 00           	jp	0x181345a2d <.helpTxt+0x7a2d>
1813457d2: 0f 85 55 02 00 00           	jne	0x181345a2d <.helpTxt+0x7a2d>
1813457d8: 66 41 0f 2f f9              	comisd	%xmm9, %xmm7
1813457dd: 0f 82 4a 02 00 00           	jb	0x181345a2d <.helpTxt+0x7a2d>
1813457e3: 66 44 0f 2f c7              	comisd	%xmm7, %xmm8
1813457e8: 0f 82 3f 02 00 00           	jb	0x181345a2d <.helpTxt+0x7a2d>
1813457ee: f2 0f 2c c7                 	cvttsd2si	%xmm7, %eax
1813457f2: 66 0f 6e c0                 	movd	%eax, %xmm0
1813457f6: f3 0f e6 c0                 	cvtdq2pd	%xmm0, %xmm0
1813457fa: 66 0f 2e f8                 	ucomisd	%xmm0, %xmm7
1813457fe: 0f 8a 29 02 00 00           	jp	0x181345a2d <.helpTxt+0x7a2d>
181345804: 0f 85 23 02 00 00           	jne	0x181345a2d <.helpTxt+0x7a2d>
18134580a: 8b c5                       	movl	%ebp, %eax
18134580c: 0f 57 c9                    	xorps	%xmm1, %xmm1
18134580f: 0f 57 c0                    	xorps	%xmm0, %xmm0
181345812: f2 48 0f 2a c8              	cvtsi2sd	%rax, %xmm1
181345817: 41 8b 45 04                 	movl	0x4(%r13), %eax
18134581b: f2 48 0f 2a c0              	cvtsi2sd	%rax, %xmm0
181345820: f2 0f 58 cf                 	addsd	%xmm7, %xmm1
181345824: 66 0f 2f c8                 	comisd	%xmm0, %xmm1
181345828: 0f 87 ff 01 00 00           	ja	0x181345a2d <.helpTxt+0x7a2d>
18134582e: f2 48 0f 2c c7              	cvttsd2si	%xmm7, %rax
181345833: 89 6c bc 20                 	movl	%ebp, 0x20(%rsp,%rdi,4)
181345837: 4c 8d 05 72 95 01 00        	leaq	0x19572(%rip), %r8      # 0x18135edb0
18134583e: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181345843: 49 8b ce                    	movq	%r14, %rcx
181345846: 89 44 bc 40                 	movl	%eax, 0x40(%rsp,%rdi,4)
18134584a: 03 e8                       	addl	%eax, %ebp
18134584c: ff 94 24 08 05 00 00        	callq	*0x508(%rsp)
181345853: 8b 0d a7 b7 01 00           	movl	0x1b7a7(%rip), %ecx     # 0x181361000
181345859: 49 8b c7                    	movq	%r15, %rax
18134585c: 48 2b c1                    	subq	%rcx, %rax
18134585f: 45 33 c0                    	xorl	%r8d, %r8d
181345862: 48 05 90 e0 47 00           	addq	$0x47e090, %rax         # imm = 0x47E090
181345868: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
18134586d: 49 8b ce                    	movq	%r14, %rcx
181345870: ff d0                       	callq	*%rax
181345872: 4c 8b c0                    	movq	%rax, %r8
181345875: 33 c9                       	xorl	%ecx, %ecx
181345877: 66 0f 1f 84 00 00 00 00 00  	nopw	(%rax,%rax)
181345880: 41 0f b6 14 08              	movzbl	(%r8,%rcx), %edx
181345885: 84 d2                       	testb	%dl, %dl
181345887: 0f 84 d4 00 00 00           	je	0x181345961 <.helpTxt+0x7961>
18134588d: 48 81 f9 80 00 00 00        	cmpq	$0x80, %rcx
181345894: 73 08                       	jae	0x18134589e <.helpTxt+0x789e>
181345896: 48 8d 04 0b                 	leaq	(%rbx,%rcx), %rax
18134589a: 88 54 04 60                 	movb	%dl, 0x60(%rsp,%rax)
18134589e: 41 0f b6 54 08 01           	movzbl	0x1(%r8,%rcx), %edx
1813458a4: 84 d2                       	testb	%dl, %dl
1813458a6: 0f 84 b2 00 00 00           	je	0x18134595e <.helpTxt+0x795e>
1813458ac: 48 83 f9 7f                 	cmpq	$0x7f, %rcx
1813458b0: 73 08                       	jae	0x1813458ba <.helpTxt+0x78ba>
1813458b2: 48 8d 04 0b                 	leaq	(%rbx,%rcx), %rax
1813458b6: 88 54 04 61                 	movb	%dl, 0x61(%rsp,%rax)
1813458ba: 42 0f b6 54 01 02           	movzbl	0x2(%rcx,%r8), %edx
1813458c0: 48 8d 41 02                 	leaq	0x2(%rcx), %rax
1813458c4: 84 d2                       	testb	%dl, %dl
1813458c6: 0f 84 8d 00 00 00           	je	0x181345959 <.helpTxt+0x7959>
1813458cc: 48 3d 80 00 00 00           	cmpq	$0x80, %rax
1813458d2: 7d 08                       	jge	0x1813458dc <.helpTxt+0x78dc>
1813458d4: 48 8d 04 0b                 	leaq	(%rbx,%rcx), %rax
1813458d8: 88 54 04 62                 	movb	%dl, 0x62(%rsp,%rax)
1813458dc: 48 83 c1 03                 	addq	$0x3, %rcx
1813458e0: 48 81 f9 81 00 00 00        	cmpq	$0x81, %rcx
1813458e7: 7c 97                       	jl	0x181345880 <.helpTxt+0x7880>
1813458e9: 48 8d 15 c8 96 01 00        	leaq	0x196c8(%rip), %rdx     # 0x18135efb8
1813458f0: 49 8b ce                    	movq	%r14, %rcx
1813458f3: e8 a8 c9 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
1813458f8: 0f 28 b4 24 b0 04 00 00     	movaps	0x4b0(%rsp), %xmm6
181345900: 0f 28 bc 24 a0 04 00 00     	movaps	0x4a0(%rsp), %xmm7
181345908: 48 8b bc 24 c8 04 00 00     	movq	0x4c8(%rsp), %rdi
181345910: 48 8b b4 24 d0 04 00 00     	movq	0x4d0(%rsp), %rsi
181345918: 48 8b ac 24 d8 04 00 00     	movq	0x4d8(%rsp), %rbp
181345920: 48 8b 9c 24 00 05 00 00     	movq	0x500(%rsp), %rbx
181345928: 4c 8b a4 24 c0 04 00 00     	movq	0x4c0(%rsp), %r12
181345930: 44 0f 28 84 24 90 04 00 00  	movaps	0x490(%rsp), %xmm8
181345939: 44 0f 28 8c 24 80 04 00 00  	movaps	0x480(%rsp), %xmm9
181345942: 44 0f 28 94 24 70 04 00 00  	movaps	0x470(%rsp), %xmm10
18134594b: 48 81 c4 e0 04 00 00        	addq	$0x4e0, %rsp            # imm = 0x4E0
181345952: 41 5f                       	popq	%r15
181345954: 41 5e                       	popq	%r14
181345956: 41 5d                       	popq	%r13
181345958: c3                          	retq
181345959: 48 8b c8                    	movq	%rax, %rcx
18134595c: eb 03                       	jmp	0x181345961 <.helpTxt+0x7961>
18134595e: 48 ff c1                    	incq	%rcx
181345961: 48 85 c9                    	testq	%rcx, %rcx
181345964: 74 83                       	je	0x1813458e9 <.helpTxt+0x78e9>
181345966: 48 81 f9 80 00 00 00        	cmpq	$0x80, %rcx
18134596d: 0f 8f 76 ff ff ff           	jg	0x1813458e9 <.helpTxt+0x78e9>
181345973: 45 33 d2                    	xorl	%r10d, %r10d
181345976: 48 8d 04 19                 	leaq	(%rcx,%rbx), %rax
18134597a: c6 44 04 60 00              	movb	$0x0, 0x60(%rsp,%rax)
18134597f: 48 85 ff                    	testq	%rdi, %rdi
181345982: 7e 5a                       	jle	0x1813459de <.helpTxt+0x79de>
181345984: 45 33 c9                    	xorl	%r9d, %r9d
181345987: 4c 8b c3                    	movq	%rbx, %r8
18134598a: 66 0f 1f 44 00 00           	nopw	(%rax,%rax)
181345990: 48 8d 44 24 60              	leaq	0x60(%rsp), %rax
181345995: 33 d2                       	xorl	%edx, %edx
181345997: 49 03 c1                    	addq	%r9, %rax
18134599a: 0f b6 08                    	movzbl	(%rax), %ecx
18134599d: 84 c9                       	testb	%cl, %cl
18134599f: 74 14                       	je	0x1813459b5 <.helpTxt+0x79b5>
1813459a1: 41 3a 0c 00                 	cmpb	(%r8,%rax), %cl
1813459a5: 75 0e                       	jne	0x1813459b5 <.helpTxt+0x79b5>
1813459a7: 0f b6 48 01                 	movzbl	0x1(%rax), %ecx
1813459ab: 48 ff c0                    	incq	%rax
1813459ae: 48 ff c2                    	incq	%rdx
1813459b1: 84 c9                       	testb	%cl, %cl
1813459b3: 75 ec                       	jne	0x1813459a1 <.helpTxt+0x79a1>
1813459b5: 48 8d 04 13                 	leaq	(%rbx,%rdx), %rax
1813459b9: 0f b6 44 04 60              	movzbl	0x60(%rsp,%rax), %eax
1813459be: 49 8d 0c 11                 	leaq	(%r9,%rdx), %rcx
1813459c2: 38 44 0c 60                 	cmpb	%al, 0x60(%rsp,%rcx)
1813459c6: 74 59                       	je	0x181345a21 <.helpTxt+0x7a21>
1813459c8: 49 ff c2                    	incq	%r10
1813459cb: 49 81 e8 81 00 00 00        	subq	$0x81, %r8
1813459d2: 49 81 c1 81 00 00 00        	addq	$0x81, %r9
1813459d9: 4c 3b d7                    	cmpq	%rdi, %r10
1813459dc: 7c b2                       	jl	0x181345990 <.helpTxt+0x7990>
1813459de: 8b 0d 1c b6 01 00           	movl	0x1b61c(%rip), %ecx     # 0x181361000
1813459e4: 49 8b c7                    	movq	%r15, %rax
1813459e7: 48 2b c1                    	subq	%rcx, %rax
1813459ea: ba fd ff ff ff              	movl	$0xfffffffd, %edx       # imm = 0xFFFFFFFD
1813459ef: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
1813459f5: 49 8b ce                    	movq	%r14, %rcx
1813459f8: ff d0                       	callq	*%rax
1813459fa: ff c6                       	incl	%esi
1813459fc: 48 ff c7                    	incq	%rdi
1813459ff: 48 81 c3 81 00 00 00        	addq	$0x81, %rbx
181345a06: 41 3b f4                    	cmpl	%r12d, %esi
181345a09: 0f 8c e1 fc ff ff           	jl	0x1813456f0 <.helpTxt+0x76f0>
181345a0f: 41 3b 6d 04                 	cmpl	0x4(%r13), %ebp
181345a13: 74 30                       	je	0x181345a45 <.helpTxt+0x7a45>
181345a15: 48 8d 15 cc 95 01 00        	leaq	0x195cc(%rip), %rdx     # 0x18135efe8
181345a1c: e9 cf fe ff ff              	jmp	0x1813458f0 <.helpTxt+0x78f0>
181345a21: 48 8d 15 a8 95 01 00        	leaq	0x195a8(%rip), %rdx     # 0x18135efd0
181345a28: e9 c3 fe ff ff              	jmp	0x1813458f0 <.helpTxt+0x78f0>
181345a2d: 48 8d 15 54 95 01 00        	leaq	0x19554(%rip), %rdx     # 0x18135ef88
181345a34: e9 b7 fe ff ff              	jmp	0x1813458f0 <.helpTxt+0x78f0>
181345a39: 48 8d 15 20 95 01 00        	leaq	0x19520(%rip), %rdx     # 0x18135ef60
181345a40: e9 ae fe ff ff              	jmp	0x1813458f3 <.helpTxt+0x78f3>
181345a45: 45 85 e4                    	testl	%r12d, %r12d
181345a48: 0f 8e bb 00 00 00           	jle	0x181345b09 <.helpTxt+0x7b09>
181345a4e: 48 8d 74 24 20              	leaq	0x20(%rsp), %rsi
181345a53: 41 8b fc                    	movl	%r12d, %edi
181345a56: 49 2b f5                    	subq	%r13, %rsi
181345a59: 48 8d 6c 24 40              	leaq	0x40(%rsp), %rbp
181345a5e: 49 2b ed                    	subq	%r13, %rbp
181345a61: 4c 8d 5c 24 60              	leaq	0x60(%rsp), %r11
181345a66: 4d 8d 95 10 09 00 00        	leaq	0x910(%r13), %r10
181345a6d: 49 8d 9d 30 09 00 00        	leaq	0x930(%r13), %rbx
181345a74: 0f 1f 40 00                 	nopl	(%rax)
181345a78: 0f 1f 84 00 00 00 00 00     	nopl	(%rax,%rax)
181345a80: 42 8b 84 16 f0 f6 ff ff     	movl	-0x910(%rsi,%r10), %eax
181345a88: 33 d2                       	xorl	%edx, %edx
181345a8a: 41 0f b6 0b                 	movzbl	(%r11), %ecx
181345a8e: 41 89 42 e0                 	movl	%eax, -0x20(%r10)
181345a92: 41 8b 84 2a f0 f6 ff ff     	movl	-0x910(%r10,%rbp), %eax
181345a9a: 41 89 02                    	movl	%eax, (%r10)
181345a9d: 84 c9                       	testb	%cl, %cl
181345a9f: 74 2c                       	je	0x181345acd <.helpTxt+0x7acd>
181345aa1: 4c 8d 4c 24 60              	leaq	0x60(%rsp), %r9
181345aa6: 4d 8b c5                    	movq	%r13, %r8
181345aa9: 4d 2b c1                    	subq	%r9, %r8
181345aac: 49 8b c3                    	movq	%r11, %rax
181345aaf: 90                          	nop
181345ab0: 41 88 8c 00 30 09 00 00     	movb	%cl, 0x930(%r8,%rax)
181345ab8: 48 8d 40 01                 	leaq	0x1(%rax), %rax
181345abc: 0f b6 08                    	movzbl	(%rax), %ecx
181345abf: ff c2                       	incl	%edx
181345ac1: 84 c9                       	testb	%cl, %cl
181345ac3: 75 eb                       	jne	0x181345ab0 <.helpTxt+0x7ab0>
181345ac5: 81 fa 81 00 00 00           	cmpl	$0x81, %edx
181345acb: 7d 20                       	jge	0x181345aed <.helpTxt+0x7aed>
181345acd: 48 63 ca                    	movslq	%edx, %rcx
181345ad0: b8 81 00 00 00              	movl	$0x81, %eax
181345ad5: 48 03 cb                    	addq	%rbx, %rcx
181345ad8: 2b c2                       	subl	%edx, %eax
181345ada: 8b d0                       	movl	%eax, %edx
181345adc: 0f 1f 40 00                 	nopl	(%rax)
181345ae0: c6 01 00                    	movb	$0x0, (%rcx)
181345ae3: 48 8d 49 01                 	leaq	0x1(%rcx), %rcx
181345ae7: 48 83 ea 01                 	subq	$0x1, %rdx
181345aeb: 75 f3                       	jne	0x181345ae0 <.helpTxt+0x7ae0>
181345aed: 48 81 c3 81 00 00 00        	addq	$0x81, %rbx
181345af4: 49 83 c2 04                 	addq	$0x4, %r10
181345af8: 49 81 c3 81 00 00 00        	addq	$0x81, %r11
181345aff: 48 83 ef 01                 	subq	$0x1, %rdi
181345b03: 0f 85 77 ff ff ff           	jne	0x181345a80 <.helpTxt+0x7a80>
181345b09: f2 49 0f 2c ca              	cvttsd2si	%xmm10, %rcx
181345b0e: ba 01 00 00 00              	movl	$0x1, %edx
181345b13: 41 89 8d e8 08 00 00        	movl	%ecx, 0x8e8(%r13)
181345b1a: 48 8b 8c 24 18 05 00 00     	movq	0x518(%rsp), %rcx
181345b22: 8b 09                       	movl	(%rcx), %ecx
181345b24: 41 89 8d ec 08 00 00        	movl	%ecx, 0x8ec(%r13)
181345b2b: 8b 0d cf b4 01 00           	movl	0x1b4cf(%rip), %ecx     # 0x181361000
181345b31: 4c 2b f9                    	subq	%rcx, %r15
181345b34: 49 8b ce                    	movq	%r14, %rcx
181345b37: 4d 8d 87 70 f2 47 00        	leaq	0x47f270(%r15), %r8
181345b3e: 41 ff d0                    	callq	*%r8
181345b41: b8 01 00 00 00              	movl	$0x1, %eax
181345b46: e9 ad fd ff ff              	jmp	0x1813458f8 <.helpTxt+0x78f8>
181345b4b: 48 8d 15 de 93 01 00        	leaq	0x193de(%rip), %rdx     # 0x18135ef30
181345b52: 49 8b ce                    	movq	%r14, %rcx
181345b55: e8 46 c7 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
181345b5a: e9 c1 fd ff ff              	jmp	0x181345920 <.helpTxt+0x7920>
181345b5f: 48 8d 15 aa 93 01 00        	leaq	0x193aa(%rip), %rdx     # 0x18135ef10
181345b66: 49 8b ce                    	movq	%r14, %rcx
181345b69: e8 32 c7 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
181345b6e: e9 b5 fd ff ff              	jmp	0x181345928 <.helpTxt+0x7928>
181345b73: 8b 0d 87 b4 01 00           	movl	0x1b487(%rip), %ecx     # 0x181361000
181345b79: 49 8b c7                    	movq	%r15, %rax
181345b7c: 48 2b c1                    	subq	%rcx, %rax
181345b7f: 49 8b ce                    	movq	%r14, %rcx
181345b82: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181345b88: ff d0                       	callq	*%rax
181345b8a: 8b 05 70 b4 01 00           	movl	0x1b470(%rip), %eax     # 0x181361000
181345b90: 48 8d 15 91 92 01 00        	leaq	0x19291(%rip), %rdx     # 0x18135ee28
181345b97: 4c 2b f8                    	subq	%rax, %r15
181345b9a: 49 8b ce                    	movq	%r14, %rcx
181345b9d: 49 8d 87 30 f5 47 00        	leaq	0x47f530(%r15), %rax
181345ba4: ff d0                       	callq	*%rax
181345ba6: b8 02 00 00 00              	movl	$0x2, %eax
181345bab: 48 81 c4 e0 04 00 00        	addq	$0x4e0, %rsp            # imm = 0x4E0
181345bb2: 41 5f                       	popq	%r15
181345bb4: 41 5e                       	popq	%r14
181345bb6: 41 5d                       	popq	%r13
181345bb8: c3                          	retq
181345bb9: cc                          	int3
181345bba: cc                          	int3
181345bbb: cc                          	int3
181345bbc: cc                          	int3
181345bbd: cc                          	int3
181345bbe: cc                          	int3
181345bbf: cc                          	int3
181345bc0: 40 56                       	pushq	%rsi
181345bc2: 48 83 ec 40                 	subq	$0x40, %rsp
181345bc6: 48 8d 81 00 00 ff ff        	leaq	-0x10000(%rcx), %rax
181345bcd: 49 b8 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %r8 # imm = 0x7FFFFFFDFFFF
181345bd7: 48 8b f1                    	movq	%rcx, %rsi
181345bda: 49 3b c0                    	cmpq	%r8, %rax
181345bdd: 0f 87 c0 01 00 00           	ja	0x181345da3 <.helpTxt+0x7da3>
181345be3: 81 39 31 4b 50 4d           	cmpl	$0x4d504b31, (%rcx)     # imm = 0x4D504B31
181345be9: 0f 85 b4 01 00 00           	jne	0x181345da3 <.helpTxt+0x7da3>
181345bef: 8b 15 0b b4 01 00           	movl	0x1b40b(%rip), %edx     # 0x181361000
181345bf5: 4c 89 74 24 38              	movq	%r14, 0x38(%rsp)
181345bfa: 4c 8d 35 ff b3 01 00        	leaq	0x1b3ff(%rip), %r14     # 0x181361000
181345c01: 49 8b c6                    	movq	%r14, %rax
181345c04: 48 2b c2                    	subq	%rdx, %rax
181345c07: 48 8b 88 50 0a ca 00        	movq	0xca0a50(%rax), %rcx
181345c0e: 48 8d 81 00 00 ff ff        	leaq	-0x10000(%rcx), %rax
181345c15: 49 3b c0                    	cmpq	%r8, %rax
181345c18: 0f 87 80 01 00 00           	ja	0x181345d9e <.helpTxt+0x7d9e>
181345c1e: 48 8b 89 f8 14 00 00        	movq	0x14f8(%rcx), %rcx
181345c25: 48 8d 81 00 00 ff ff        	leaq	-0x10000(%rcx), %rax
181345c2c: 49 3b c0                    	cmpq	%r8, %rax
181345c2f: 0f 87 69 01 00 00           	ja	0x181345d9e <.helpTxt+0x7d9e>
181345c35: 48 89 7c 24 60              	movq	%rdi, 0x60(%rsp)
181345c3a: 48 8b b9 c0 01 00 00        	movq	0x1c0(%rcx), %rdi
181345c41: 48 8d 87 00 00 ff ff        	leaq	-0x10000(%rdi), %rax
181345c48: 49 3b c0                    	cmpq	%r8, %rax
181345c4b: 0f 87 48 01 00 00           	ja	0x181345d99 <.helpTxt+0x7d99>
181345c51: 8b 15 a9 b3 01 00           	movl	0x1b3a9(%rip), %edx     # 0x181361000
181345c57: 49 8b c6                    	movq	%r14, %rax
181345c5a: 48 2b c2                    	subq	%rdx, %rax
181345c5d: 48 89 5c 24 50              	movq	%rbx, 0x50(%rsp)
181345c62: 48 05 00 89 3e 00           	addq	$0x3e8900, %rax         # imm = 0x3E8900
181345c68: 48 89 6c 24 58              	movq	%rbp, 0x58(%rsp)
181345c6d: 48 8d 15 9c 93 01 00        	leaq	0x1939c(%rip), %rdx     # 0x18135f010
181345c74: ff d0                       	callq	*%rax
181345c76: 8b 96 ec 08 00 00           	movl	0x8ec(%rsi), %edx
181345c7c: 33 db                       	xorl	%ebx, %ebx
181345c7e: 8b e8                       	movl	%eax, %ebp
181345c80: 83 fa ff                    	cmpl	$-0x1, %edx
181345c83: 74 22                       	je	0x181345ca7 <.helpTxt+0x7ca7>
181345c85: 41 b8 01 00 00 00           	movl	$0x1, %r8d
181345c8b: 48 8b ce                    	movq	%rsi, %rcx
181345c8e: e8 6d c6 ff ff              	callq	0x181342300 <.helpTxt+0x4300>
181345c93: 48 85 c0                    	testq	%rax, %rax
181345c96: 0f 84 f3 00 00 00           	je	0x181345d8f <.helpTxt+0x7d8f>
181345c9c: 8b 58 6c                    	movl	0x6c(%rax), %ebx
181345c9f: 85 db                       	testl	%ebx, %ebx
181345ca1: 0f 88 e8 00 00 00           	js	0x181345d8f <.helpTxt+0x7d8f>
181345ca7: 3b 9e e8 08 00 00           	cmpl	0x8e8(%rsi), %ebx
181345cad: 0f 8d dc 00 00 00           	jge	0x181345d8f <.helpTxt+0x7d8f>
181345cb3: 8b 15 47 b3 01 00           	movl	0x1b347(%rip), %edx     # 0x181361000
181345cb9: 49 8b c6                    	movq	%r14, %rax
181345cbc: 48 2b c2                    	subq	%rdx, %rax
181345cbf: 45 33 c0                    	xorl	%r8d, %r8d
181345cc2: 48 05 60 82 3d 00           	addq	$0x3d8260, %rax         # imm = 0x3D8260
181345cc8: 8d 14 2b                    	leal	(%rbx,%rbp), %edx
181345ccb: 48 8b cf                    	movq	%rdi, %rcx
181345cce: ff d0                       	callq	*%rax
181345cd0: 85 c0                       	testl	%eax, %eax
181345cd2: 0f 88 b7 00 00 00           	js	0x181345d8f <.helpTxt+0x7d8f>
181345cd8: 8b cb                       	movl	%ebx, %ecx
181345cda: 3b 84 8e 10 09 00 00        	cmpl	0x910(%rsi,%rcx,4), %eax
181345ce1: 0f 8d a8 00 00 00           	jge	0x181345d8f <.helpTxt+0x7d8f>
181345ce7: 8b 8c 8e f0 08 00 00        	movl	0x8f0(%rsi,%rcx,4), %ecx
181345cee: 03 c8                       	addl	%eax, %ecx
181345cf0: 4c 89 7c 24 30              	movq	%r15, 0x30(%rsp)
181345cf5: 4c 63 f9                    	movslq	%ecx, %r15
181345cf8: 42 8b 94 be c0 04 00 00     	movl	0x4c0(%rsi,%r15,4), %edx
181345d00: 83 fa ff                    	cmpl	$-0x1, %edx
181345d03: 0f 84 81 00 00 00           	je	0x181345d8a <.helpTxt+0x7d8a>
181345d09: 41 b8 01 00 00 00           	movl	$0x1, %r8d
181345d0f: 48 8b ce                    	movq	%rsi, %rcx
181345d12: e8 e9 c5 ff ff              	callq	0x181342300 <.helpTxt+0x4300>
181345d17: 48 8b e8                    	movq	%rax, %rbp
181345d1a: 48 85 c0                    	testq	%rax, %rax
181345d1d: 74 6b                       	je	0x181345d8a <.helpTxt+0x7d8a>
181345d1f: 48 83 b8 98 00 00 00 0f     	cmpq	$0xf, 0x98(%rax)
181345d27: 48 8d 90 80 00 00 00        	leaq	0x80(%rax), %rdx
181345d2e: 76 03                       	jbe	0x181345d33 <.helpTxt+0x7d33>
181345d30: 48 8b 12                    	movq	(%rdx), %rdx
181345d33: f3 0f 10 40 78              	movss	0x78(%rax), %xmm0
181345d38: f3 0f 10 48 74              	movss	0x74(%rax), %xmm1
181345d3d: 8b 58 6c                    	movl	0x6c(%rax), %ebx
181345d40: 8b 05 ba b2 01 00           	movl	0x1b2ba(%rip), %eax     # 0x181361000
181345d46: 4c 2b f0                    	subq	%rax, %r14
181345d49: c7 44 24 28 00 00 00 00     	movl	$0x0, 0x28(%rsp)
181345d51: 48 89 54 24 20              	movq	%rdx, 0x20(%rsp)
181345d56: 48 8d 55 6c                 	leaq	0x6c(%rbp), %rdx
181345d5a: 49 69 cf 81 00 00 00        	imulq	$0x81, %r15, %rcx
181345d61: f3 44 0f 2c c8              	cvttss2si	%xmm0, %r9d
181345d66: 49 8d 86 10 fa 33 00        	leaq	0x33fa10(%r14), %rax
181345d6d: 48 81 c1 e0 04 00 00        	addq	$0x4e0, %rcx            # imm = 0x4E0
181345d74: 48 03 ce                    	addq	%rsi, %rcx
181345d77: f3 44 0f 2c c1              	cvttss2si	%xmm1, %r8d
181345d7c: ff d0                       	callq	*%rax
181345d7e: 3b 5d 6c                    	cmpl	0x6c(%rbp), %ebx
181345d81: 74 07                       	je	0x181345d8a <.helpTxt+0x7d8a>
181345d83: c6 85 dc 01 00 00 01        	movb	$0x1, 0x1dc(%rbp)
181345d8a: 4c 8b 7c 24 30              	movq	0x30(%rsp), %r15
181345d8f: 48 8b 6c 24 58              	movq	0x58(%rsp), %rbp
181345d94: 48 8b 5c 24 50              	movq	0x50(%rsp), %rbx
181345d99: 48 8b 7c 24 60              	movq	0x60(%rsp), %rdi
181345d9e: 4c 8b 74 24 38              	movq	0x38(%rsp), %r14
181345da3: 48 83 c4 40                 	addq	$0x40, %rsp
181345da7: 5e                          	popq	%rsi
181345da8: c3                          	retq
181345da9: cc                          	int3
181345daa: cc                          	int3
181345dab: cc                          	int3
181345dac: cc                          	int3
181345dad: cc                          	int3
181345dae: cc                          	int3
181345daf: cc                          	int3
181345db0: 48 89 5c 24 08              	movq	%rbx, 0x8(%rsp)
181345db5: 57                          	pushq	%rdi
181345db6: 48 83 ec 20                 	subq	$0x20, %rsp
181345dba: 8b 15 40 b2 01 00           	movl	0x1b240(%rip), %edx     # 0x181361000
181345dc0: 48 8d 1d 39 b2 01 00        	leaq	0x1b239(%rip), %rbx     # 0x181361000
181345dc7: 48 8b c3                    	movq	%rbx, %rax
181345dca: 4c 8d 05 47 90 01 00        	leaq	0x19047(%rip), %r8      # 0x18135ee18
181345dd1: 48 2b c2                    	subq	%rdx, %rax
181345dd4: 48 8b f9                    	movq	%rcx, %rdi
181345dd7: 48 05 c0 e2 47 00           	addq	$0x47e2c0, %rax         # imm = 0x47E2C0
181345ddd: ba 01 00 00 00              	movl	$0x1, %edx
181345de2: ff d0                       	callq	*%rax
181345de4: 48 8b d0                    	movq	%rax, %rdx
181345de7: 48 85 c0                    	testq	%rax, %rax
181345dea: 74 46                       	je	0x181345e32 <.helpTxt+0x7e32>
181345dec: 81 38 31 4b 50 4d           	cmpl	$0x4d504b31, (%rax)     # imm = 0x4D504B31
181345df2: 75 3e                       	jne	0x181345e32 <.helpTxt+0x7e32>
181345df4: 8b 40 04                    	movl	0x4(%rax), %eax
181345df7: ff c8                       	decl	%eax
181345df9: 83 f8 07                    	cmpl	$0x7, %eax
181345dfc: 77 34                       	ja	0x181345e32 <.helpTxt+0x7e32>
181345dfe: 44 8b 42 0c                 	movl	0xc(%rdx), %r8d
181345e02: c7 42 0c 00 00 00 00        	movl	$0x0, 0xc(%rdx)
181345e09: 41 8b d0                    	movl	%r8d, %edx
181345e0c: 8b 0d ee b1 01 00           	movl	0x1b1ee(%rip), %ecx     # 0x181361000
181345e12: 48 2b d9                    	subq	%rcx, %rbx
181345e15: 48 8b cf                    	movq	%rdi, %rcx
181345e18: 4c 8d 83 d0 f3 47 00        	leaq	0x47f3d0(%rbx), %r8
181345e1f: 41 ff d0                    	callq	*%r8
181345e22: b8 01 00 00 00              	movl	$0x1, %eax
181345e27: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
181345e2c: 48 83 c4 20                 	addq	$0x20, %rsp
181345e30: 5f                          	popq	%rdi
181345e31: c3                          	retq
181345e32: 8b 0d c8 b1 01 00           	movl	0x1b1c8(%rip), %ecx     # 0x181361000
181345e38: 48 8b c3                    	movq	%rbx, %rax
181345e3b: 48 2b c1                    	subq	%rcx, %rax
181345e3e: 48 8b cf                    	movq	%rdi, %rcx
181345e41: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181345e47: ff d0                       	callq	*%rax
181345e49: 8b 05 b1 b1 01 00           	movl	0x1b1b1(%rip), %eax     # 0x181361000
181345e4f: 48 8d 15 d2 8f 01 00        	leaq	0x18fd2(%rip), %rdx     # 0x18135ee28
181345e56: 48 2b d8                    	subq	%rax, %rbx
181345e59: 48 8b cf                    	movq	%rdi, %rcx
181345e5c: 48 8d 83 30 f5 47 00        	leaq	0x47f530(%rbx), %rax
181345e63: ff d0                       	callq	*%rax
181345e65: 48 8b 5c 24 30              	movq	0x30(%rsp), %rbx
181345e6a: b8 02 00 00 00              	movl	$0x2, %eax
181345e6f: 48 83 c4 20                 	addq	$0x20, %rsp
181345e73: 5f                          	popq	%rdi
181345e74: c3                          	retq
181345e75: cc                          	int3
181345e76: cc                          	int3
181345e77: cc                          	int3
181345e78: cc                          	int3
181345e79: cc                          	int3
181345e7a: cc                          	int3
181345e7b: cc                          	int3
181345e7c: cc                          	int3
181345e7d: cc                          	int3
181345e7e: cc                          	int3
181345e7f: cc                          	int3
181345e80: 40 53                       	pushq	%rbx
181345e82: 55                          	pushq	%rbp
181345e83: 56                          	pushq	%rsi
181345e84: 48 83 ec 20                 	subq	$0x20, %rsp
181345e88: 8b 15 72 b1 01 00           	movl	0x1b172(%rip), %edx     # 0x181361000
181345e8e: 48 8d 2d 6b b1 01 00        	leaq	0x1b16b(%rip), %rbp     # 0x181361000
181345e95: 48 8b c5                    	movq	%rbp, %rax
181345e98: 48 8b d9                    	movq	%rcx, %rbx
181345e9b: 48 2b c2                    	subq	%rdx, %rax
181345e9e: 48 05 50 12 34 01           	addq	$0x1341250, %rax        # imm = 0x1341250
181345ea4: ff d0                       	callq	*%rax
181345ea6: 48 8b 73 40                 	movq	0x40(%rbx), %rsi
181345eaa: 48 b9 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rcx # imm = 0x7FFFFFFDFFFF
181345eb4: 48 8d 86 00 00 ff ff        	leaq	-0x10000(%rsi), %rax
181345ebb: 48 3b c1                    	cmpq	%rcx, %rax
181345ebe: 0f 87 e9 04 00 00           	ja	0x1813463ad <.helpTxt+0x83ad>
181345ec4: 8b 05 36 b1 01 00           	movl	0x1b136(%rip), %eax     # 0x181361000
181345eca: 48 8d 15 47 8f 01 00        	leaq	0x18f47(%rip), %rdx     # 0x18135ee18
181345ed1: 8b 0d 29 b1 01 00           	movl	0x1b129(%rip), %ecx     # 0x181361000
181345ed7: 48 89 7c 24 40              	movq	%rdi, 0x40(%rsp)
181345edc: 4c 89 74 24 48              	movq	%r14, 0x48(%rsp)
181345ee1: 4c 89 7c 24 50              	movq	%r15, 0x50(%rsp)
181345ee6: 4c 8b fd                    	movq	%rbp, %r15
181345ee9: 4c 2b f8                    	subq	%rax, %r15
181345eec: 48 8b c5                    	movq	%rbp, %rax
181345eef: 48 2b c1                    	subq	%rcx, %rax
181345ef2: 49 81 c7 e0 f8 47 00        	addq	$0x47f8e0, %r15         # imm = 0x47F8E0
181345ef9: 48 05 80 e3 47 00           	addq	$0x47e380, %rax         # imm = 0x47E380
181345eff: 48 8b ce                    	movq	%rsi, %rcx
181345f02: ff d0                       	callq	*%rax
181345f04: 8b 0d f6 b0 01 00           	movl	0x1b0f6(%rip), %ecx     # 0x181361000
181345f0a: 48 8b c5                    	movq	%rbp, %rax
181345f0d: 48 2b c1                    	subq	%rcx, %rax
181345f10: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181345f15: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
181345f1b: 48 8b ce                    	movq	%rsi, %rcx
181345f1e: ff d0                       	callq	*%rax
181345f20: 8b 0d da b0 01 00           	movl	0x1b0da(%rip), %ecx     # 0x181361000
181345f26: 4c 8d 05 5b 93 01 00        	leaq	0x1935b(%rip), %r8      # 0x18135f288
181345f2d: 48 8b c5                    	movq	%rbp, %rax
181345f30: ba ee d8 ff ff              	movl	$0xffffd8ee, %edx       # imm = 0xFFFFD8EE
181345f35: 48 2b c1                    	subq	%rcx, %rax
181345f38: 48 8b ce                    	movq	%rsi, %rcx
181345f3b: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
181345f41: ff d0                       	callq	*%rax
181345f43: 8b 05 b7 b0 01 00           	movl	0x1b0b7(%rip), %eax     # 0x181361000
181345f49: 48 8d 15 f0 ee ff ff        	leaq	-0x1110(%rip), %rdx     # 0x181344e40 <.helpTxt+0x6e40>
181345f50: 48 8b dd                    	movq	%rbp, %rbx
181345f53: 45 33 c0                    	xorl	%r8d, %r8d
181345f56: 48 2b d8                    	subq	%rax, %rbx
181345f59: 48 8b ce                    	movq	%rsi, %rcx
181345f5c: 48 81 c3 b0 f2 47 00        	addq	$0x47f2b0, %rbx         # imm = 0x47F2B0
181345f63: ff d3                       	callq	*%rbx
181345f65: 4c 8d 05 ac 96 01 00        	leaq	0x196ac(%rip), %r8      # 0x18135f618
181345f6c: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181345f71: 48 8b ce                    	movq	%rsi, %rcx
181345f74: 41 ff d7                    	callq	*%r15
181345f77: 45 33 c0                    	xorl	%r8d, %r8d
181345f7a: 48 8d 15 2f fe ff ff        	leaq	-0x1d1(%rip), %rdx      # 0x181345db0 <.helpTxt+0x7db0>
181345f81: 48 8b ce                    	movq	%rsi, %rcx
181345f84: ff d3                       	callq	*%rbx
181345f86: 4c 8d 05 a3 96 01 00        	leaq	0x196a3(%rip), %r8      # 0x18135f630
181345f8d: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181345f92: 48 8b ce                    	movq	%rsi, %rcx
181345f95: 41 ff d7                    	callq	*%r15
181345f98: 8b 0d 62 b0 01 00           	movl	0x1b062(%rip), %ecx     # 0x181361000
181345f9e: 48 8b c5                    	movq	%rbp, %rax
181345fa1: 48 2b c1                    	subq	%rcx, %rax
181345fa4: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181345fa9: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
181345faf: 48 8b ce                    	movq	%rsi, %rcx
181345fb2: ff d0                       	callq	*%rax
181345fb4: 8b 0d 46 b0 01 00           	movl	0x1b046(%rip), %ecx     # 0x181361000
181345fba: 4c 8d 05 c7 92 01 00        	leaq	0x192c7(%rip), %r8      # 0x18135f288
181345fc1: 48 8b c5                    	movq	%rbp, %rax
181345fc4: ba ee d8 ff ff              	movl	$0xffffd8ee, %edx       # imm = 0xFFFFD8EE
181345fc9: 48 2b c1                    	subq	%rcx, %rax
181345fcc: 48 8b ce                    	movq	%rsi, %rcx
181345fcf: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
181345fd5: ff d0                       	callq	*%rax
181345fd7: 45 33 c0                    	xorl	%r8d, %r8d
181345fda: 48 8d 15 5f 08 00 00        	leaq	0x85f(%rip), %rdx       # 0x181346840 <.helpTxt+0x8840>
181345fe1: 48 8b ce                    	movq	%rsi, %rcx
181345fe4: ff d3                       	callq	*%rbx
181345fe6: 4c 8d 05 5b 96 01 00        	leaq	0x1965b(%rip), %r8      # 0x18135f648
181345fed: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181345ff2: 48 8b ce                    	movq	%rsi, %rcx
181345ff5: 41 ff d7                    	callq	*%r15
181345ff8: 8b 0d 02 b0 01 00           	movl	0x1b002(%rip), %ecx     # 0x181361000
181345ffe: 48 8b c5                    	movq	%rbp, %rax
181346001: 48 2b c1                    	subq	%rcx, %rax
181346004: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181346009: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
18134600f: 48 8b ce                    	movq	%rsi, %rcx
181346012: ff d0                       	callq	*%rax
181346014: 8b 0d e6 af 01 00           	movl	0x1afe6(%rip), %ecx     # 0x181361000
18134601a: 48 8b c5                    	movq	%rbp, %rax
18134601d: 48 2b c1                    	subq	%rcx, %rax
181346020: 4c 8d 05 61 92 01 00        	leaq	0x19261(%rip), %r8      # 0x18135f288
181346027: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
18134602d: ba ee d8 ff ff              	movl	$0xffffd8ee, %edx       # imm = 0xFFFFD8EE
181346032: 48 8b ce                    	movq	%rsi, %rcx
181346035: ff d0                       	callq	*%rax
181346037: 45 33 c0                    	xorl	%r8d, %r8d
18134603a: 48 8d 15 af f4 ff ff        	leaq	-0xb51(%rip), %rdx      # 0x1813454f0 <.helpTxt+0x74f0>
181346041: 48 8b ce                    	movq	%rsi, %rcx
181346044: ff d3                       	callq	*%rbx
181346046: 4c 8d 05 13 96 01 00        	leaq	0x19613(%rip), %r8      # 0x18135f660
18134604d: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181346052: 48 8b ce                    	movq	%rsi, %rcx
181346055: 41 ff d7                    	callq	*%r15
181346058: 8b 0d a2 af 01 00           	movl	0x1afa2(%rip), %ecx     # 0x181361000
18134605e: 48 8b c5                    	movq	%rbp, %rax
181346061: 48 2b c1                    	subq	%rcx, %rax
181346064: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181346069: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
18134606f: 48 8b ce                    	movq	%rsi, %rcx
181346072: ff d0                       	callq	*%rax
181346074: 8b 05 86 af 01 00           	movl	0x1af86(%rip), %eax     # 0x181361000
18134607a: 48 8d 15 9f 8f 01 00        	leaq	0x18f9f(%rip), %rdx     # 0x18135f020
181346081: 48 8b fd                    	movq	%rbp, %rdi
181346084: 48 8b dd                    	movq	%rbp, %rbx
181346087: 48 2b f8                    	subq	%rax, %rdi
18134608a: 8b 05 70 af 01 00           	movl	0x1af70(%rip), %eax     # 0x181361000
181346090: 8b 0d 6a af 01 00           	movl	0x1af6a(%rip), %ecx     # 0x181361000
181346096: 48 2b d8                    	subq	%rax, %rbx
181346099: 48 8b c5                    	movq	%rbp, %rax
18134609c: 48 81 c7 e0 f8 47 00        	addq	$0x47f8e0, %rdi         # imm = 0x47F8E0
1813460a3: 48 2b c1                    	subq	%rcx, %rax
1813460a6: 48 81 c3 b0 f2 47 00        	addq	$0x47f2b0, %rbx         # imm = 0x47F2B0
1813460ad: 48 05 80 e3 47 00           	addq	$0x47e380, %rax         # imm = 0x47E380
1813460b3: 48 8b ce                    	movq	%rsi, %rcx
1813460b6: ff d0                       	callq	*%rax
1813460b8: 45 33 c0                    	xorl	%r8d, %r8d
1813460bb: 48 8d 15 1e d6 ff ff        	leaq	-0x29e2(%rip), %rdx     # 0x1813436e0 <.helpTxt+0x56e0>
1813460c2: 48 8b ce                    	movq	%rsi, %rcx
1813460c5: ff d3                       	callq	*%rbx
1813460c7: 4c 8d 05 b2 91 01 00        	leaq	0x191b2(%rip), %r8      # 0x18135f280
1813460ce: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813460d3: 48 8b ce                    	movq	%rsi, %rcx
1813460d6: ff d7                       	callq	*%rdi
1813460d8: 8b 0d 22 af 01 00           	movl	0x1af22(%rip), %ecx     # 0x181361000
1813460de: 48 8b c5                    	movq	%rbp, %rax
1813460e1: 48 2b c1                    	subq	%rcx, %rax
1813460e4: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813460e9: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
1813460ef: 48 8b ce                    	movq	%rsi, %rcx
1813460f2: ff d0                       	callq	*%rax
1813460f4: 8b 0d 06 af 01 00           	movl	0x1af06(%rip), %ecx     # 0x181361000
1813460fa: 4c 8d 05 87 91 01 00        	leaq	0x19187(%rip), %r8      # 0x18135f288
181346101: 48 8b c5                    	movq	%rbp, %rax
181346104: ba ee d8 ff ff              	movl	$0xffffd8ee, %edx       # imm = 0xFFFFD8EE
181346109: 48 2b c1                    	subq	%rcx, %rax
18134610c: 48 8b ce                    	movq	%rsi, %rcx
18134610f: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
181346115: ff d0                       	callq	*%rax
181346117: 45 33 c0                    	xorl	%r8d, %r8d
18134611a: 48 8d 15 6f d8 ff ff        	leaq	-0x2791(%rip), %rdx     # 0x181343990 <.helpTxt+0x5990>
181346121: 48 8b ce                    	movq	%rsi, %rcx
181346124: ff d3                       	callq	*%rbx
181346126: 4c 8d 05 63 91 01 00        	leaq	0x19163(%rip), %r8      # 0x18135f290
18134612d: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181346132: 48 8b ce                    	movq	%rsi, %rcx
181346135: ff d7                       	callq	*%rdi
181346137: 45 33 c0                    	xorl	%r8d, %r8d
18134613a: 48 8d 15 7f cd ff ff        	leaq	-0x3281(%rip), %rdx     # 0x181342ec0 <.helpTxt+0x4ec0>
181346141: 48 8b ce                    	movq	%rsi, %rcx
181346144: ff d3                       	callq	*%rbx
181346146: 4c 8d 05 53 91 01 00        	leaq	0x19153(%rip), %r8      # 0x18135f2a0
18134614d: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181346152: 48 8b ce                    	movq	%rsi, %rcx
181346155: ff d7                       	callq	*%rdi
181346157: 45 33 c0                    	xorl	%r8d, %r8d
18134615a: 48 8d 15 8f ca ff ff        	leaq	-0x3571(%rip), %rdx     # 0x181342bf0 <.helpTxt+0x4bf0>
181346161: 48 8b ce                    	movq	%rsi, %rcx
181346164: ff d3                       	callq	*%rbx
181346166: 4c 8d 05 43 91 01 00        	leaq	0x19143(%rip), %r8      # 0x18135f2b0
18134616d: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181346172: 48 8b ce                    	movq	%rsi, %rcx
181346175: ff d7                       	callq	*%rdi
181346177: 45 33 c0                    	xorl	%r8d, %r8d
18134617a: 48 8d 15 ef d5 ff ff        	leaq	-0x2a11(%rip), %rdx     # 0x181343770 <.helpTxt+0x5770>
181346181: 48 8b ce                    	movq	%rsi, %rcx
181346184: ff d3                       	callq	*%rbx
181346186: 4c 8d 05 33 91 01 00        	leaq	0x19133(%rip), %r8      # 0x18135f2c0
18134618d: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181346192: 48 8b ce                    	movq	%rsi, %rcx
181346195: ff d7                       	callq	*%rdi
181346197: 8b 0d 63 ae 01 00           	movl	0x1ae63(%rip), %ecx     # 0x181361000
18134619d: 48 8b c5                    	movq	%rbp, %rax
1813461a0: 48 2b c1                    	subq	%rcx, %rax
1813461a3: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813461a8: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
1813461ae: 48 8b ce                    	movq	%rsi, %rcx
1813461b1: ff d0                       	callq	*%rax
1813461b3: 8b 05 47 ae 01 00           	movl	0x1ae47(%rip), %eax     # 0x181361000
1813461b9: 4c 8d 05 9c 90 01 00        	leaq	0x1909c(%rip), %r8      # 0x18135f25c
1813461c0: 48 8b dd                    	movq	%rbp, %rbx
1813461c3: 48 8b fd                    	movq	%rbp, %rdi
1813461c6: 48 2b d8                    	subq	%rax, %rbx
1813461c9: 4c 8b f5                    	movq	%rbp, %r14
1813461cc: 8b 05 2e ae 01 00           	movl	0x1ae2e(%rip), %eax     # 0x181361000
1813461d2: 48 81 c3 70 eb 47 00        	addq	$0x47eb70, %rbx         # imm = 0x47EB70
1813461d9: 48 2b f8                    	subq	%rax, %rdi
1813461dc: ba f0 d8 ff ff              	movl	$0xffffd8f0, %edx       # imm = 0xFFFFD8F0
1813461e1: 8b 05 19 ae 01 00           	movl	0x1ae19(%rip), %eax     # 0x181361000
1813461e7: 48 8b ce                    	movq	%rsi, %rcx
1813461ea: 4c 2b f0                    	subq	%rax, %r14
1813461ed: 48 81 c7 e0 f8 47 00        	addq	$0x47f8e0, %rdi         # imm = 0x47F8E0
1813461f4: 49 81 c6 10 fe 47 00        	addq	$0x47fe10, %r14         # imm = 0x47FE10
1813461fb: ff d3                       	callq	*%rbx
1813461fd: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181346202: 48 8b ce                    	movq	%rsi, %rcx
181346205: 41 ff d6                    	callq	*%r14
181346208: 83 f8 05                    	cmpl	$0x5, %eax
18134620b: 0f 85 b9 00 00 00           	jne	0x1813462ca <.helpTxt+0x82ca>
181346211: 4c 8d 05 50 90 01 00        	leaq	0x19050(%rip), %r8      # 0x18135f268
181346218: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
18134621d: 48 8b ce                    	movq	%rsi, %rcx
181346220: ff d3                       	callq	*%rbx
181346222: ba ff ff ff ff              	movl	$0xffffffff, %edx       # imm = 0xFFFFFFFF
181346227: 48 8b ce                    	movq	%rsi, %rcx
18134622a: 41 ff d6                    	callq	*%r14
18134622d: 8b 0d cd ad 01 00           	movl	0x1adcd(%rip), %ecx     # 0x181361000
181346233: 83 f8 05                    	cmpl	$0x5, %eax
181346236: 48 8b c5                    	movq	%rbp, %rax
181346239: 74 0a                       	je	0x181346245 <.helpTxt+0x8245>
18134623b: ba fd ff ff ff              	movl	$0xfffffffd, %edx       # imm = 0xFFFFFFFD
181346240: e9 93 00 00 00              	jmp	0x1813462d8 <.helpTxt+0x82d8>
181346245: 48 2b c1                    	subq	%rcx, %rax
181346248: 48 8d 15 91 c5 ff ff        	leaq	-0x3a6f(%rip), %rdx     # 0x1813427e0 <.helpTxt+0x47e0>
18134624f: 48 05 b0 f2 47 00           	addq	$0x47f2b0, %rax         # imm = 0x47F2B0
181346255: 45 33 c0                    	xorl	%r8d, %r8d
181346258: 48 8b ce                    	movq	%rsi, %rcx
18134625b: ff d0                       	callq	*%rax
18134625d: 4c 8d 05 14 91 01 00        	leaq	0x19114(%rip), %r8      # 0x18135f378
181346264: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181346269: 48 8b ce                    	movq	%rsi, %rcx
18134626c: ff d7                       	callq	*%rdi
18134626e: 8b 0d 8c ad 01 00           	movl	0x1ad8c(%rip), %ecx     # 0x181361000
181346274: 48 8b c5                    	movq	%rbp, %rax
181346277: 48 2b c1                    	subq	%rcx, %rax
18134627a: ba fd ff ff ff              	movl	$0xfffffffd, %edx       # imm = 0xFFFFFFFD
18134627f: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
181346285: 48 8b ce                    	movq	%rsi, %rcx
181346288: ff d0                       	callq	*%rax
18134628a: 4c 8d 05 f7 8f 01 00        	leaq	0x18ff7(%rip), %r8      # 0x18135f288
181346291: ba ee d8 ff ff              	movl	$0xffffd8ee, %edx       # imm = 0xFFFFD8EE
181346296: 48 8b ce                    	movq	%rsi, %rcx
181346299: ff d3                       	callq	*%rbx
18134629b: 8b 0d 5f ad 01 00           	movl	0x1ad5f(%rip), %ecx     # 0x181361000
1813462a1: 48 8d 15 d8 90 01 00        	leaq	0x190d8(%rip), %rdx     # 0x18135f380
1813462a8: 48 8b c5                    	movq	%rbp, %rax
1813462ab: 48 2b c1                    	subq	%rcx, %rax
1813462ae: 48 8b ce                    	movq	%rsi, %rcx
1813462b1: 48 05 30 f5 47 00           	addq	$0x47f530, %rax         # imm = 0x47F530
1813462b7: ff d0                       	callq	*%rax
1813462b9: 4c 8d 05 c8 90 01 00        	leaq	0x190c8(%rip), %r8      # 0x18135f388
1813462c0: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813462c5: 48 8b ce                    	movq	%rsi, %rcx
1813462c8: ff d7                       	callq	*%rdi
1813462ca: 8b 0d 30 ad 01 00           	movl	0x1ad30(%rip), %ecx     # 0x181361000
1813462d0: 48 8b c5                    	movq	%rbp, %rax
1813462d3: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
1813462d8: 48 2b c1                    	subq	%rcx, %rax
1813462db: 48 8b ce                    	movq	%rsi, %rcx
1813462de: 48 05 50 fb 47 00           	addq	$0x47fb50, %rax         # imm = 0x47FB50
1813462e4: ff d0                       	callq	*%rax
1813462e6: 48 8b ce                    	movq	%rsi, %rcx
1813462e9: e8 12 bd ff ff              	callq	0x181342000 <.helpTxt+0x4000>
1813462ee: 8b 0d 0c ad 01 00           	movl	0x1ad0c(%rip), %ecx     # 0x181361000
1813462f4: 48 8d 15 05 ed 00 00        	leaq	0xed05(%rip), %rdx      # 0x181355000
1813462fb: 48 8b c5                    	movq	%rbp, %rax
1813462fe: 48 2b c1                    	subq	%rcx, %rax
181346301: 48 8b ce                    	movq	%rsi, %rcx
181346304: 48 05 70 2e 48 00           	addq	$0x482e70, %rax         # imm = 0x482E70
18134630a: ff d0                       	callq	*%rax
18134630c: 4c 8b 74 24 48              	movq	0x48(%rsp), %r14
181346311: 48 8b 7c 24 40              	movq	0x40(%rsp), %rdi
181346316: 85 c0                       	testl	%eax, %eax
181346318: 75 23                       	jne	0x18134633d <.helpTxt+0x833d>
18134631a: 8b 0d e0 ac 01 00           	movl	0x1ace0(%rip), %ecx     # 0x181361000
181346320: 48 8b c5                    	movq	%rbp, %rax
181346323: 48 2b c1                    	subq	%rcx, %rax
181346326: 45 33 c9                    	xorl	%r9d, %r9d
181346329: 48 05 90 f1 47 00           	addq	$0x47f190, %rax         # imm = 0x47F190
18134632f: 45 33 c0                    	xorl	%r8d, %r8d
181346332: 33 d2                       	xorl	%edx, %edx
181346334: 48 8b ce                    	movq	%rsi, %rcx
181346337: ff d0                       	callq	*%rax
181346339: 85 c0                       	testl	%eax, %eax
18134633b: 74 6b                       	je	0x1813463a8 <.helpTxt+0x83a8>
18134633d: 8b 0d bd ac 01 00           	movl	0x1acbd(%rip), %ecx     # 0x181361000
181346343: 4c 8d 05 3e 8f 01 00        	leaq	0x18f3e(%rip), %r8      # 0x18135f288
18134634a: 48 8b c5                    	movq	%rbp, %rax
18134634d: ba ee d8 ff ff              	movl	$0xffffd8ee, %edx       # imm = 0xFFFFD8EE
181346352: 48 2b c1                    	subq	%rcx, %rax
181346355: 48 8b ce                    	movq	%rsi, %rcx
181346358: 48 05 70 eb 47 00           	addq	$0x47eb70, %rax         # imm = 0x47EB70
18134635e: ff d0                       	callq	*%rax
181346360: 8b 0d 9a ac 01 00           	movl	0x1ac9a(%rip), %ecx     # 0x181361000
181346366: 48 8b c5                    	movq	%rbp, %rax
181346369: 48 2b c1                    	subq	%rcx, %rax
18134636c: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181346371: 48 05 10 f6 47 00           	addq	$0x47f610, %rax         # imm = 0x47F610
181346377: 48 8b ce                    	movq	%rsi, %rcx
18134637a: ff d0                       	callq	*%rax
18134637c: 4c 8d 05 fd 92 01 00        	leaq	0x192fd(%rip), %r8      # 0x18135f680
181346383: ba fe ff ff ff              	movl	$0xfffffffe, %edx       # imm = 0xFFFFFFFE
181346388: 48 8b ce                    	movq	%rsi, %rcx
18134638b: 41 ff d7                    	callq	*%r15
18134638e: 8b 05 6c ac 01 00           	movl	0x1ac6c(%rip), %eax     # 0x181361000
181346394: ba fd ff ff ff              	movl	$0xfffffffd, %edx       # imm = 0xFFFFFFFD
181346399: 48 2b e8                    	subq	%rax, %rbp
18134639c: 48 8b ce                    	movq	%rsi, %rcx
18134639f: 48 8d 85 50 fb 47 00        	leaq	0x47fb50(%rbp), %rax
1813463a6: ff d0                       	callq	*%rax
1813463a8: 4c 8b 7c 24 50              	movq	0x50(%rsp), %r15
1813463ad: 48 83 c4 20                 	addq	$0x20, %rsp
1813463b1: 5e                          	popq	%rsi
1813463b2: 5d                          	popq	%rbp
1813463b3: 5b                          	popq	%rbx
1813463b4: c3                          	retq
1813463b5: cc                          	int3
1813463b6: cc                          	int3
1813463b7: cc                          	int3
1813463b8: cc                          	int3
1813463b9: cc                          	int3
1813463ba: cc                          	int3
1813463bb: cc                          	int3
1813463bc: cc                          	int3
1813463bd: cc                          	int3
1813463be: cc                          	int3
1813463bf: cc                          	int3
1813463c0: 44 88 44 24 18              	movb	%r8b, 0x18(%rsp)
1813463c5: 48 89 54 24 10              	movq	%rdx, 0x10(%rsp)
1813463ca: 48 89 4c 24 08              	movq	%rcx, 0x8(%rsp)
1813463cf: 55                          	pushq	%rbp
1813463d0: 53                          	pushq	%rbx
1813463d1: 56                          	pushq	%rsi
1813463d2: 41 54                       	pushq	%r12
1813463d4: 41 56                       	pushq	%r14
1813463d6: 41 57                       	pushq	%r15
1813463d8: 48 8d ac 24 08 fe ff ff     	leaq	-0x1f8(%rsp), %rbp
1813463e0: 48 81 ec f8 02 00 00        	subq	$0x2f8, %rsp            # imm = 0x2F8
1813463e7: 81 ba 78 01 00 00 31 4b 50 4d       	cmpl	$0x4d504b31, 0x178(%rdx) # imm = 0x4D504B31
1813463f1: 48 8d 9a 40 ff ff ff        	leaq	-0xc0(%rdx), %rbx
1813463f8: 45 0f b6 f8                 	movzbl	%r8b, %r15d
1813463fc: 4c 8b e2                    	movq	%rdx, %r12
1813463ff: 4c 8b f1                    	movq	%rcx, %r14
181346402: 74 2a                       	je	0x18134642e <.helpTxt+0x842e>
181346404: 44 8b 0d f5 ab 01 00        	movl	0x1abf5(%rip), %r9d     # 0x181361000
18134640b: 48 8d 05 ee ab 01 00        	leaq	0x1abee(%rip), %rax     # 0x181361000
181346412: 49 2b c1                    	subq	%r9, %rax
181346415: 48 05 b0 ed 2c 00           	addq	$0x2cedb0, %rax         # imm = 0x2CEDB0
18134641b: ff d0                       	callq	*%rax
18134641d: 48 81 c4 f8 02 00 00        	addq	$0x2f8, %rsp            # imm = 0x2F8
181346424: 41 5f                       	popq	%r15
181346426: 41 5e                       	popq	%r14
181346428: 41 5c                       	popq	%r12
18134642a: 5e                          	popq	%rsi
18134642b: 5b                          	popq	%rbx
18134642c: 5d                          	popq	%rbp
18134642d: c3                          	retq
18134642e: 48 89 bc 24 f0 02 00 00     	movq	%rdi, 0x2f0(%rsp)
181346436: 48 b9 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rcx # imm = 0x7FFFFFFDFFFF
181346440: 48 8b bb 40 02 00 00        	movq	0x240(%rbx), %rdi
181346447: 48 8d 87 00 00 ff ff        	leaq	-0x10000(%rdi), %rax
18134644e: 48 3b c1                    	cmpq	%rcx, %rax
181346451: 0f 87 b4 03 00 00           	ja	0x18134680b <.helpTxt+0x880b>
181346457: 81 3f 31 4b 50 4d           	cmpl	$0x4d504b31, (%rdi)     # imm = 0x4D504B31
18134645d: 0f 85 a8 03 00 00           	jne	0x18134680b <.helpTxt+0x880b>
181346463: 8b 77 04                    	movl	0x4(%rdi), %esi
181346466: 8d 46 ff                    	leal	-0x1(%rsi), %eax
181346469: 83 f8 07                    	cmpl	$0x7, %eax
18134646c: 0f 87 99 03 00 00           	ja	0x18134680b <.helpTxt+0x880b>
181346472: 8b 57 08                    	movl	0x8(%rdi), %edx
181346475: 41 b8 05 00 00 00           	movl	$0x5, %r8d
18134647b: 48 8b cf                    	movq	%rdi, %rcx
18134647e: e8 7d be ff ff              	callq	0x181342300 <.helpTxt+0x4300>
181346483: 48 3b c3                    	cmpq	%rbx, %rax
181346486: 0f 85 7f 03 00 00           	jne	0x18134680b <.helpTxt+0x880b>
18134648c: 33 db                       	xorl	%ebx, %ebx
18134648e: 4c 89 ac 24 e8 02 00 00     	movq	%r13, 0x2e8(%rsp)
181346496: 44 8b e3                    	movl	%ebx, %r12d
181346499: 85 f6                       	testl	%esi, %esi
18134649b: 0f 8e a7 00 00 00           	jle	0x181346548 <.helpTxt+0x8548>
1813464a1: 48 8d 75 a4                 	leaq	-0x5c(%rbp), %rsi
1813464a5: 4c 8d 75 28                 	leaq	0x28(%rbp), %r14
1813464a9: 4c 8d 6c 24 60              	leaq	0x60(%rsp), %r13
1813464ae: 4c 8d 7f 18                 	leaq	0x18(%rdi), %r15
1813464b2: 41 8b 17                    	movl	(%r15), %edx
1813464b5: 41 b8 05 00 00 00           	movl	$0x5, %r8d
1813464bb: 48 8b cf                    	movq	%rdi, %rcx
1813464be: e8 3d be ff ff              	callq	0x181342300 <.helpTxt+0x4300>
1813464c3: 48 85 c0                    	testq	%rax, %rax
1813464c6: 0f 84 fb 00 00 00           	je	0x1813465c7 <.helpTxt+0x85c7>
1813464cc: 4c 8d 88 c0 00 00 00        	leaq	0xc0(%rax), %r9
1813464d3: 49 89 45 00                 	movq	%rax, (%r13)
1813464d7: 4d 89 4e f8                 	movq	%r9, -0x8(%r14)
1813464db: 49 83 c7 04                 	addq	$0x4, %r15
1813464df: 4d 63 c4                    	movslq	%r12d, %r8
1813464e2: 49 83 c5 08                 	addq	$0x8, %r13
1813464e6: 49 69 d0 81 00 00 00        	imulq	$0x81, %r8, %rdx
1813464ed: 41 ff c4                    	incl	%r12d
1813464f0: 48 83 c2 38                 	addq	$0x38, %rdx
1813464f4: 48 03 d7                    	addq	%rdi, %rdx
1813464f7: 49 89 16                    	movq	%rdx, (%r14)
1813464fa: 0f b6 80 d0 00 00 00        	movzbl	0xd0(%rax), %eax
181346501: 41 88 46 08                 	movb	%al, 0x8(%r14)
181346505: 49 8d 40 44                 	leaq	0x44(%r8), %rax
181346509: 48 c1 e0 04                 	shlq	$0x4, %rax
18134650d: 48 03 c7                    	addq	%rdi, %rax
181346510: 49 89 46 10                 	movq	%rax, 0x10(%r14)
181346514: 49 83 c6 20                 	addq	$0x20, %r14
181346518: 41 8b 01                    	movl	(%r9), %eax
18134651b: 89 46 fc                    	movl	%eax, -0x4(%rsi)
18134651e: 41 8b 41 04                 	movl	0x4(%r9), %eax
181346522: 89 06                       	movl	%eax, (%rsi)
181346524: 41 8b 41 08                 	movl	0x8(%r9), %eax
181346528: 89 46 04                    	movl	%eax, 0x4(%rsi)
18134652b: 41 8b 41 0c                 	movl	0xc(%r9), %eax
18134652f: 89 46 08                    	movl	%eax, 0x8(%rsi)
181346532: 48 83 c6 10                 	addq	$0x10, %rsi
181346536: 44 3b 67 04                 	cmpl	0x4(%rdi), %r12d
18134653a: 0f 8c 72 ff ff ff           	jl	0x1813464b2 <.helpTxt+0x84b2>
181346540: 44 0f b6 bd 40 02 00 00     	movzbl	0x240(%rbp), %r15d
181346548: 89 5c 24 20                 	movl	%ebx, 0x20(%rsp)
18134654c: 4c 8d 64 24 20              	leaq	0x20(%rsp), %r12
181346551: 8b 97 ec 08 00 00           	movl	0x8ec(%rdi), %edx
181346557: 4c 8b eb                    	movq	%rbx, %r13
18134655a: 41 be 01 00 00 00           	movl	$0x1, %r14d
181346560: 83 fa ff                    	cmpl	$-0x1, %edx
181346563: 0f 84 82 00 00 00           	je	0x1813465eb <.helpTxt+0x85eb>
181346569: 45 8b c6                    	movl	%r14d, %r8d
18134656c: 48 8b cf                    	movq	%rdi, %rcx
18134656f: e8 8c bd ff ff              	callq	0x181342300 <.helpTxt+0x4300>
181346574: 4c 8b e8                    	movq	%rax, %r13
181346577: 48 85 c0                    	testq	%rax, %rax
18134657a: 75 6b                       	jne	0x1813465e7 <.helpTxt+0x85e7>
18134657c: 8b 0d 7e aa 01 00           	movl	0x1aa7e(%rip), %ecx     # 0x181361000
181346582: 48 8d 05 77 aa 01 00        	leaq	0x1aa77(%rip), %rax     # 0x181361000
181346589: 48 2b c1                    	subq	%rcx, %rax
18134658c: 45 0f b6 c7                 	movzbl	%r15b, %r8d
181346590: 48 05 b0 ed 2c 00           	addq	$0x2cedb0, %rax         # imm = 0x2CEDB0
181346596: 48 8b 95 38 02 00 00        	movq	0x238(%rbp), %rdx
18134659d: 48 8b 8d 30 02 00 00        	movq	0x230(%rbp), %rcx
1813465a4: ff d0                       	callq	*%rax
1813465a6: 4c 8b ac 24 e8 02 00 00     	movq	0x2e8(%rsp), %r13
1813465ae: 48 8b bc 24 f0 02 00 00     	movq	0x2f0(%rsp), %rdi
1813465b6: 48 81 c4 f8 02 00 00        	addq	$0x2f8, %rsp            # imm = 0x2F8
1813465bd: 41 5f                       	popq	%r15
1813465bf: 41 5e                       	popq	%r14
1813465c1: 41 5c                       	popq	%r12
1813465c3: 5e                          	popq	%rsi
1813465c4: 5b                          	popq	%rbx
1813465c5: 5d                          	popq	%rbp
1813465c6: c3                          	retq
1813465c7: 8b 0d 33 aa 01 00           	movl	0x1aa33(%rip), %ecx     # 0x181361000
1813465cd: 48 8d 05 2c aa 01 00        	leaq	0x1aa2c(%rip), %rax     # 0x181361000
1813465d4: 44 0f b6 85 40 02 00 00     	movzbl	0x240(%rbp), %r8d
1813465dc: 48 2b c1                    	subq	%rcx, %rax
1813465df: 48 05 b0 ed 2c 00           	addq	$0x2cedb0, %rax         # imm = 0x2CEDB0
1813465e5: eb af                       	jmp	0x181346596 <.helpTxt+0x8596>
1813465e7: 4c 8d 60 6c                 	leaq	0x6c(%rax), %r12
1813465eb: 8b 8f e8 08 00 00           	movl	0x8e8(%rdi), %ecx
1813465f1: 8d 41 ff                    	leal	-0x1(%rcx), %eax
1813465f4: 83 f8 07                    	cmpl	$0x7, %eax
1813465f7: 0f 87 07 02 00 00           	ja	0x181346804 <.helpTxt+0x8804>
1813465fd: 44 8b c3                    	movl	%ebx, %r8d
181346600: 85 c9                       	testl	%ecx, %ecx
181346602: 7e 76                       	jle	0x18134667a <.helpTxt+0x867a>
181346604: 48 8d 95 28 01 00 00        	leaq	0x128(%rbp), %rdx
18134660b: 4c 8d 97 10 09 00 00        	leaq	0x910(%rdi), %r10
181346612: 4c 8d 9f 30 09 00 00        	leaq	0x930(%rdi), %r11
181346619: 0f 1f 80 00 00 00 00        	nopl	(%rax)
181346620: 41 38 1b                    	cmpb	%bl, (%r11)
181346623: 74 16                       	je	0x18134663b <.helpTxt+0x863b>
181346625: 49 63 c0                    	movslq	%r8d, %rax
181346628: 4c 69 c8 81 00 00 00        	imulq	$0x81, %rax, %r9
18134662f: 49 81 c1 30 09 00 00        	addq	$0x930, %r9             # imm = 0x930
181346636: 4c 03 cf                    	addq	%rdi, %r9
181346639: eb 03                       	jmp	0x18134663e <.helpTxt+0x863e>
18134663b: 4c 8b cb                    	movq	%rbx, %r9
18134663e: 41 8b 42 e0                 	movl	-0x20(%r10), %eax
181346642: 48 8d 4d 20                 	leaq	0x20(%rbp), %rcx
181346646: 48 c1 e0 05                 	shlq	$0x5, %rax
18134664a: 41 ff c0                    	incl	%r8d
18134664d: 48 03 c8                    	addq	%rax, %rcx
181346650: 49 81 c3 81 00 00 00        	addq	$0x81, %r11
181346657: 41 8b 02                    	movl	(%r10), %eax
18134665a: 49 83 c2 04                 	addq	$0x4, %r10
18134665e: 4c 89 4a f8                 	movq	%r9, -0x8(%rdx)
181346662: 48 89 0a                    	movq	%rcx, (%rdx)
181346665: 89 42 08                    	movl	%eax, 0x8(%rdx)
181346668: 89 5a 0c                    	movl	%ebx, 0xc(%rdx)
18134666b: 48 83 c2 18                 	addq	$0x18, %rdx
18134666f: 8b 8f e8 08 00 00           	movl	0x8e8(%rdi), %ecx
181346675: 44 3b c1                    	cmpl	%ecx, %r8d
181346678: 7c a6                       	jl	0x181346620 <.helpTxt+0x8620>
18134667a: 45 8b 3c 24                 	movl	(%r12), %r15d
18134667e: 45 85 ff                    	testl	%r15d, %r15d
181346681: 78 05                       	js	0x181346688 <.helpTxt+0x8688>
181346683: 44 3b f9                    	cmpl	%ecx, %r15d
181346686: 7c 04                       	jl	0x18134668c <.helpTxt+0x868c>
181346688: 41 89 1c 24                 	movl	%ebx, (%r12)
18134668c: 48 8d 85 20 01 00 00        	leaq	0x120(%rbp), %rax
181346693: 0f 57 c0                    	xorps	%xmm0, %xmm0
181346696: 48 89 44 24 28              	movq	%rax, 0x28(%rsp)
18134669b: 8b cb                       	movl	%ebx, %ecx
18134669d: 8b 87 e8 08 00 00           	movl	0x8e8(%rdi), %eax
1813466a3: 89 44 24 30                 	movl	%eax, 0x30(%rsp)
1813466a7: 33 c0                       	xorl	%eax, %eax
1813466a9: 89 44 24 51                 	movl	%eax, 0x51(%rsp)
1813466ad: 66 89 44 24 55              	movw	%ax, 0x55(%rsp)
1813466b2: 88 44 24 57                 	movb	%al, 0x57(%rsp)
1813466b6: 89 5c 24 34                 	movl	%ebx, 0x34(%rsp)
1813466ba: 4c 89 64 24 38              	movq	%r12, 0x38(%rsp)
1813466bf: f3 0f 7f 44 24 40           	movdqu	%xmm0, 0x40(%rsp)
1813466c5: 88 5c 24 50                 	movb	%bl, 0x50(%rsp)
1813466c9: 8b 57 04                    	movl	0x4(%rdi), %edx
1813466cc: 85 d2                       	testl	%edx, %edx
1813466ce: 7e 29                       	jle	0x1813466f9 <.helpTxt+0x86f9>
1813466d0: 48 8d 87 c0 04 00 00        	leaq	0x4c0(%rdi), %rax
1813466d7: 83 38 ff                    	cmpl	$-0x1, (%rax)
1813466da: 75 0c                       	jne	0x1813466e8 <.helpTxt+0x86e8>
1813466dc: ff c1                       	incl	%ecx
1813466de: 48 83 c0 04                 	addq	$0x4, %rax
1813466e2: 3b ca                       	cmpl	%edx, %ecx
1813466e4: 7c f1                       	jl	0x1813466d7 <.helpTxt+0x86d7>
1813466e6: eb 11                       	jmp	0x1813466f9 <.helpTxt+0x86f9>
1813466e8: 48 8d 05 d1 f4 ff ff        	leaq	-0xb2f(%rip), %rax      # 0x181345bc0 <.helpTxt+0x7bc0>
1813466ef: 48 89 7c 24 48              	movq	%rdi, 0x48(%rsp)
1813466f4: 48 89 44 24 40              	movq	%rax, 0x40(%rsp)
1813466f9: 8b 0d 01 a9 01 00           	movl	0x1a901(%rip), %ecx     # 0x181361000
1813466ff: 48 8d 35 fa a8 01 00        	leaq	0x1a8fa(%rip), %rsi     # 0x181361000
181346706: 48 8b 95 30 02 00 00        	movq	0x230(%rbp), %rdx
18134670d: 48 8b c6                    	movq	%rsi, %rax
181346710: 48 2b c1                    	subq	%rcx, %rax
181346713: 48 8d 8d 48 02 00 00        	leaq	0x248(%rbp), %rcx
18134671a: 48 05 60 eb 2c 00           	addq	$0x2ceb60, %rax         # imm = 0x2CEB60
181346720: ff d0                       	callq	*%rax
181346722: 8b 05 d8 a8 01 00           	movl	0x1a8d8(%rip), %eax     # 0x181361000
181346728: 4c 8d 85 48 02 00 00        	leaq	0x248(%rbp), %r8
18134672f: 48 8b 8d 30 02 00 00        	movq	0x230(%rbp), %rcx
181346736: 48 8d 54 24 28              	leaq	0x28(%rsp), %rdx
18134673b: 48 2b f0                    	subq	%rax, %rsi
18134673e: 48 8d 86 f0 e6 2c 00        	leaq	0x2ce6f0(%rsi), %rax
181346745: ff d0                       	callq	*%rax
181346747: 4d 85 ed                    	testq	%r13, %r13
18134674a: 74 0d                       	je	0x181346759 <.helpTxt+0x8759>
18134674c: 45 3b 3c 24                 	cmpl	(%r12), %r15d
181346750: 74 07                       	je	0x181346759 <.helpTxt+0x8759>
181346752: 45 88 b5 dc 01 00 00        	movb	%r14b, 0x1dc(%r13)
181346759: 8b cb                       	movl	%ebx, %ecx
18134675b: 39 5f 04                    	cmpl	%ebx, 0x4(%rdi)
18134675e: 7e 76                       	jle	0x1813467d6 <.helpTxt+0x87d6>
181346760: 4c 8d 44 24 60              	leaq	0x60(%rsp), %r8
181346765: 48 8d 55 a4                 	leaq	-0x5c(%rbp), %rdx
181346769: 4c 8d 4d 20                 	leaq	0x20(%rbp), %r9
18134676d: 0f 1f 00                    	nopl	(%rax)
181346770: 49 8b 01                    	movq	(%r9), %rax
181346773: f3 0f 10 42 fc              	movss	-0x4(%rdx), %xmm0
181346778: 0f 2e 00                    	ucomiss	(%rax), %xmm0
18134677b: 7a 02                       	jp	0x18134677f <.helpTxt+0x877f>
18134677d: 74 03                       	je	0x181346782 <.helpTxt+0x8782>
18134677f: 0f ab cb                    	btsl	%ecx, %ebx
181346782: f3 0f 10 02                 	movss	(%rdx), %xmm0
181346786: 0f 2e 40 04                 	ucomiss	0x4(%rax), %xmm0
18134678a: 7a 02                       	jp	0x18134678e <.helpTxt+0x878e>
18134678c: 74 03                       	je	0x181346791 <.helpTxt+0x8791>
18134678e: 0f ab cb                    	btsl	%ecx, %ebx
181346791: f3 0f 10 42 04              	movss	0x4(%rdx), %xmm0
181346796: 0f 2e 40 08                 	ucomiss	0x8(%rax), %xmm0
18134679a: 7a 02                       	jp	0x18134679e <.helpTxt+0x879e>
18134679c: 74 03                       	je	0x1813467a1 <.helpTxt+0x87a1>
18134679e: 0f ab cb                    	btsl	%ecx, %ebx
1813467a1: f3 0f 10 42 08              	movss	0x8(%rdx), %xmm0
1813467a6: 0f 2e 40 0c                 	ucomiss	0xc(%rax), %xmm0
1813467aa: 7a 02                       	jp	0x1813467ae <.helpTxt+0x87ae>
1813467ac: 74 03                       	je	0x1813467b1 <.helpTxt+0x87b1>
1813467ae: 0f ab cb                    	btsl	%ecx, %ebx
1813467b1: 44 85 f3                    	testl	%r14d, %ebx
1813467b4: 74 0a                       	je	0x1813467c0 <.helpTxt+0x87c0>
1813467b6: 49 8b 00                    	movq	(%r8), %rax
1813467b9: c6 80 dc 01 00 00 01        	movb	$0x1, 0x1dc(%rax)
1813467c0: ff c1                       	incl	%ecx
1813467c2: 41 d1 c6                    	roll	%r14d
1813467c5: 49 83 c1 20                 	addq	$0x20, %r9
1813467c9: 48 83 c2 10                 	addq	$0x10, %rdx
1813467cd: 49 83 c0 08                 	addq	$0x8, %r8
1813467d1: 3b 4f 04                    	cmpl	0x4(%rdi), %ecx
1813467d4: 7c 9a                       	jl	0x181346770 <.helpTxt+0x8770>
1813467d6: 48 8b 4d 20                 	movq	0x20(%rbp), %rcx
1813467da: 48 8b 95 38 02 00 00        	movq	0x238(%rbp), %rdx
1813467e1: 8b 01                       	movl	(%rcx), %eax
1813467e3: 89 02                       	movl	%eax, (%rdx)
1813467e5: 8b 41 04                    	movl	0x4(%rcx), %eax
1813467e8: 89 42 04                    	movl	%eax, 0x4(%rdx)
1813467eb: 8b 41 08                    	movl	0x8(%rcx), %eax
1813467ee: 89 42 08                    	movl	%eax, 0x8(%rdx)
1813467f1: 8b 41 0c                    	movl	0xc(%rcx), %eax
1813467f4: 89 42 0c                    	movl	%eax, 0xc(%rdx)
1813467f7: 09 5f 0c                    	orl	%ebx, 0xc(%rdi)
1813467fa: 85 db                       	testl	%ebx, %ebx
1813467fc: 0f 95 c0                    	setne	%al
1813467ff: e9 a2 fd ff ff              	jmp	0x1813465a6 <.helpTxt+0x85a6>
181346804: 32 c0                       	xorb	%al, %al
181346806: e9 9b fd ff ff              	jmp	0x1813465a6 <.helpTxt+0x85a6>
18134680b: 8b 0d ef a7 01 00           	movl	0x1a7ef(%rip), %ecx     # 0x181361000
181346811: 48 8d 05 e8 a7 01 00        	leaq	0x1a7e8(%rip), %rax     # 0x181361000
181346818: 48 2b c1                    	subq	%rcx, %rax
18134681b: 45 0f b6 c7                 	movzbl	%r15b, %r8d
18134681f: 48 05 b0 ed 2c 00           	addq	$0x2cedb0, %rax         # imm = 0x2CEDB0
181346825: 49 8b d4                    	movq	%r12, %rdx
181346828: 49 8b ce                    	movq	%r14, %rcx
18134682b: ff d0                       	callq	*%rax
18134682d: e9 7c fd ff ff              	jmp	0x1813465ae <.helpTxt+0x85ae>
181346832: cc                          	int3
181346833: cc                          	int3
181346834: cc                          	int3
181346835: cc                          	int3
181346836: cc                          	int3
181346837: cc                          	int3
181346838: cc                          	int3
181346839: cc                          	int3
18134683a: cc                          	int3
18134683b: cc                          	int3
18134683c: cc                          	int3
18134683d: cc                          	int3
18134683e: cc                          	int3
18134683f: cc                          	int3
181346840: 40 53                       	pushq	%rbx
181346842: 55                          	pushq	%rbp
181346843: 56                          	pushq	%rsi
181346844: 48 83 ec 30                 	subq	$0x30, %rsp
181346848: 8b 15 b2 a7 01 00           	movl	0x1a7b2(%rip), %edx     # 0x181361000
18134684e: 48 8d 35 ab a7 01 00        	leaq	0x1a7ab(%rip), %rsi     # 0x181361000
181346855: 48 8b c6                    	movq	%rsi, %rax
181346858: 4c 8d 05 b9 85 01 00        	leaq	0x185b9(%rip), %r8      # 0x18135ee18
18134685f: 48 2b c2                    	subq	%rdx, %rax
181346862: 48 8b e9                    	movq	%rcx, %rbp
181346865: 48 05 c0 e2 47 00           	addq	$0x47e2c0, %rax         # imm = 0x47E2C0
18134686b: ba 01 00 00 00              	movl	$0x1, %edx
181346870: ff d0                       	callq	*%rax
181346872: 48 8b d8                    	movq	%rax, %rbx
181346875: 48 85 c0                    	testq	%rax, %rax
181346878: 0f 84 a0 02 00 00           	je	0x181346b1e <.helpTxt+0x8b1e>
18134687e: 81 38 31 4b 50 4d           	cmpl	$0x4d504b31, (%rax)     # imm = 0x4D504B31
181346884: 0f 85 94 02 00 00           	jne	0x181346b1e <.helpTxt+0x8b1e>
18134688a: 8b 0d 70 a7 01 00           	movl	0x1a770(%rip), %ecx     # 0x181361000
181346890: 48 8b c6                    	movq	%rsi, %rax
181346893: 48 2b c1                    	subq	%rcx, %rax
181346896: 0f 29 74 24 20              	movaps	%xmm6, 0x20(%rsp)
18134689b: 48 05 40 e1 47 00           	addq	$0x47e140, %rax         # imm = 0x47E140
1813468a1: ba 02 00 00 00              	movl	$0x2, %edx
1813468a6: 48 8b cd                    	movq	%rbp, %rcx
1813468a9: ff d0                       	callq	*%rax
1813468ab: 66 0f 2f 05 e5 8d 01 00     	comisd	0x18de5(%rip), %xmm0    # 0x18135f698
1813468b3: 0f 28 f0                    	movaps	%xmm0, %xmm6
1813468b6: 0f 82 1b 02 00 00           	jb	0x181346ad7 <.helpTxt+0x8ad7>
1813468bc: 8b 43 04                    	movl	0x4(%rbx), %eax
1813468bf: 0f 57 c9                    	xorps	%xmm1, %xmm1
1813468c2: f2 48 0f 2a c8              	cvtsi2sd	%rax, %xmm1
1813468c7: 66 0f 2f c8                 	comisd	%xmm0, %xmm1
1813468cb: 0f 82 06 02 00 00           	jb	0x181346ad7 <.helpTxt+0x8ad7>
1813468d1: f2 0f 2c c0                 	cvttsd2si	%xmm0, %eax
1813468d5: 66 0f 6e c8                 	movd	%eax, %xmm1
1813468d9: f3 0f e6 c9                 	cvtdq2pd	%xmm1, %xmm1
1813468dd: 66 0f 2e c1                 	ucomisd	%xmm1, %xmm0
1813468e1: 0f 8a f0 01 00 00           	jp	0x181346ad7 <.helpTxt+0x8ad7>
1813468e7: 0f 85 ea 01 00 00           	jne	0x181346ad7 <.helpTxt+0x8ad7>
1813468ed: 8b 0d 0d a7 01 00           	movl	0x1a70d(%rip), %ecx     # 0x181361000
1813468f3: 48 8b c6                    	movq	%rsi, %rax
1813468f6: 48 2b c1                    	subq	%rcx, %rax
1813468f9: 4c 89 74 24 58              	movq	%r14, 0x58(%rsp)
1813468fe: 48 05 00 39 05 00           	addq	$0x53900, %rax          # imm = 0x53900
181346904: ba 03 00 00 00              	movl	$0x3, %edx
181346909: 48 8b cd                    	movq	%rbp, %rcx
18134690c: ff d0                       	callq	*%rax
18134690e: 4c 8b f0                    	movq	%rax, %r14
181346911: 48 b9 ff ff fd ff ff 7f 00 00       	movabsq	$0x7ffffffdffff, %rcx # imm = 0x7FFFFFFDFFFF
18134691b: 48 05 00 00 ff ff           	addq	$-0x10000, %rax         # imm = 0xFFFF0000
181346921: 48 3b c1                    	cmpq	%rcx, %rax
181346924: 0f 87 99 01 00 00           	ja	0x181346ac3 <.helpTxt+0x8ac3>
18134692a: 41 83 7e 04 01              	cmpl	$0x1, 0x4(%r14)
18134692f: 0f 85 8e 01 00 00           	jne	0x181346ac3 <.helpTxt+0x8ac3>
181346935: 41 8b 16                    	movl	(%r14), %edx
181346938: 41 b8 01 00 00 00           	movl	$0x1, %r8d
18134693e: 48 8b cb                    	movq	%rbx, %rcx
181346941: e8 ba b9 ff ff              	callq	0x181342300 <.helpTxt+0x4300>
181346946: 49 3b c6                    	cmpq	%r14, %rax
181346949: 0f 85 74 01 00 00           	jne	0x181346ac3 <.helpTxt+0x8ac3>
18134694f: f2 48 0f 2c c6              	cvttsd2si	%xmm6, %rax
181346954: 48 89 7c 24 50              	movq	%rdi, 0x50(%rsp)
181346959: ff c8                       	decl	%eax
18134695b: 8b f8                       	movl	%eax, %edi
18134695d: 83 bc 83 c0 04 00 00 ff     	cmpl	$-0x1, 0x4c0(%rbx,%rax,4)
181346965: 74 26                       	je	0x18134698d <.helpTxt+0x898d>
181346967: 48 8d 15 32 85 01 00        	leaq	0x18532(%rip), %rdx     # 0x18135eea0
18134696e: 48 8b cd                    	movq	%rbp, %rcx
181346971: e8 2a b9 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
181346976: 48 8b 7c 24 50              	movq	0x50(%rsp), %rdi
18134697b: 4c 8b 74 24 58              	movq	0x58(%rsp), %r14
181346980: 0f 28 74 24 20              	movaps	0x20(%rsp), %xmm6
181346985: 48 83 c4 30                 	addq	$0x30, %rsp
181346989: 5e                          	popq	%rsi
18134698a: 5d                          	popq	%rbp
18134698b: 5b                          	popq	%rbx
18134698c: c3                          	retq
18134698d: 8b 0d 6d a6 01 00           	movl	0x1a66d(%rip), %ecx     # 0x181361000
181346993: 48 8b c6                    	movq	%rsi, %rax
181346996: 48 2b c1                    	subq	%rcx, %rax
181346999: 4c 89 7c 24 60              	movq	%r15, 0x60(%rsp)
18134699e: 48 05 90 e0 47 00           	addq	$0x47e090, %rax         # imm = 0x47E090
1813469a4: 45 33 c0                    	xorl	%r8d, %r8d
1813469a7: ba 04 00 00 00              	movl	$0x4, %edx
1813469ac: 48 8b cd                    	movq	%rbp, %rcx
1813469af: ff d0                       	callq	*%rax
1813469b1: 33 d2                       	xorl	%edx, %edx
1813469b3: 4c 8b f8                    	movq	%rax, %r15
1813469b6: 4c 8b d8                    	movq	%rax, %r11
1813469b9: 8b ca                       	movl	%edx, %ecx
1813469bb: 49 f7 d7                    	notq	%r15
1813469be: 4c 8d 50 02                 	leaq	0x2(%rax), %r10
1813469c2: 45 0f b6 4c 0a fe           	movzbl	-0x2(%r10,%rcx), %r9d
1813469c8: 4d 8d 04 0a                 	leaq	(%r10,%rcx), %r8
1813469cc: 45 84 c9                    	testb	%r9b, %r9b
1813469cf: 0f 84 8d 00 00 00           	je	0x181346a62 <.helpTxt+0x8a62>
1813469d5: 48 81 f9 80 00 00 00        	cmpq	$0x80, %rcx
1813469dc: 73 12                       	jae	0x1813469f0 <.helpTxt+0x89f0>
1813469de: 48 69 c7 81 00 00 00        	imulq	$0x81, %rdi, %rax
1813469e5: 48 03 c1                    	addq	%rcx, %rax
1813469e8: 44 88 8c 18 e0 04 00 00     	movb	%r9b, 0x4e0(%rax,%rbx)
1813469f0: 45 0f b6 48 ff              	movzbl	-0x1(%r8), %r9d
1813469f5: 45 84 c9                    	testb	%r9b, %r9b
1813469f8: 74 66                       	je	0x181346a60 <.helpTxt+0x8a60>
1813469fa: 4b 8d 04 07                 	leaq	(%r15,%r8), %rax
1813469fe: 48 3d 80 00 00 00           	cmpq	$0x80, %rax
181346a04: 7d 12                       	jge	0x181346a18 <.helpTxt+0x8a18>
181346a06: 48 69 c7 81 00 00 00        	imulq	$0x81, %rdi, %rax
181346a0d: 48 03 c1                    	addq	%rcx, %rax
181346a10: 44 88 8c 18 e1 04 00 00     	movb	%r9b, 0x4e1(%rax,%rbx)
181346a18: 45 0f b6 04 0a              	movzbl	(%r10,%rcx), %r8d
181346a1d: 45 84 c0                    	testb	%r8b, %r8b
181346a20: 74 39                       	je	0x181346a5b <.helpTxt+0x8a5b>
181346a22: 49 8b c2                    	movq	%r10, %rax
181346a25: 49 2b c3                    	subq	%r11, %rax
181346a28: 48 03 c1                    	addq	%rcx, %rax
181346a2b: 48 3d 80 00 00 00           	cmpq	$0x80, %rax
181346a31: 7d 12                       	jge	0x181346a45 <.helpTxt+0x8a45>
181346a33: 48 69 c7 81 00 00 00        	imulq	$0x81, %rdi, %rax
181346a3a: 48 03 c1                    	addq	%rcx, %rax
181346a3d: 44 88 84 18 e2 04 00 00     	movb	%r8b, 0x4e2(%rax,%rbx)
181346a45: 48 83 c1 03                 	addq	$0x3, %rcx
181346a49: 83 c2 03                    	addl	$0x3, %edx
181346a4c: 48 81 f9 81 00 00 00        	cmpq	$0x81, %rcx
181346a53: 0f 8c 69 ff ff ff           	jl	0x1813469c2 <.helpTxt+0x89c2>
181346a59: eb 07                       	jmp	0x181346a62 <.helpTxt+0x8a62>
181346a5b: 83 c2 02                    	addl	$0x2, %edx
181346a5e: eb 02                       	jmp	0x181346a62 <.helpTxt+0x8a62>
181346a60: ff c2                       	incl	%edx
181346a62: 4c 8b 7c 24 60              	movq	0x60(%rsp), %r15
181346a67: 85 d2                       	testl	%edx, %edx
181346a69: 74 4c                       	je	0x181346ab7 <.helpTxt+0x8ab7>
181346a6b: 81 fa 80 00 00 00           	cmpl	$0x80, %edx
181346a71: 7f 44                       	jg	0x181346ab7 <.helpTxt+0x8ab7>
181346a73: 48 63 d2                    	movslq	%edx, %rdx
181346a76: 48 69 cf 81 00 00 00        	imulq	$0x81, %rdi, %rcx
181346a7d: 48 03 cb                    	addq	%rbx, %rcx
181346a80: c6 84 0a e0 04 00 00 00     	movb	$0x0, 0x4e0(%rdx,%rcx)
181346a88: ba 01 00 00 00              	movl	$0x1, %edx
181346a8d: 41 8b 0e                    	movl	(%r14), %ecx
181346a90: 89 8c bb c0 04 00 00        	movl	%ecx, 0x4c0(%rbx,%rdi,4)
181346a97: 8b 0d 63 a5 01 00           	movl	0x1a563(%rip), %ecx     # 0x181361000
181346a9d: 48 2b f1                    	subq	%rcx, %rsi
181346aa0: 48 8b cd                    	movq	%rbp, %rcx
181346aa3: 4c 8d 86 70 f2 47 00        	leaq	0x47f270(%rsi), %r8
181346aaa: 41 ff d0                    	callq	*%r8
181346aad: b8 01 00 00 00              	movl	$0x1, %eax
181346ab2: e9 bf fe ff ff              	jmp	0x181346976 <.helpTxt+0x8976>
181346ab7: 48 8d 15 0a 84 01 00        	leaq	0x1840a(%rip), %rdx     # 0x18135eec8
181346abe: e9 ab fe ff ff              	jmp	0x18134696e <.helpTxt+0x896e>
181346ac3: 48 8d 15 a6 83 01 00        	leaq	0x183a6(%rip), %rdx     # 0x18135ee70
181346aca: 48 8b cd                    	movq	%rbp, %rcx
181346acd: e8 ce b7 ff ff              	callq	0x1813422a0 <.helpTxt+0x42a0>
181346ad2: e9 a4 fe ff ff              	jmp	0x18134697b <.helpTxt+0x897b>
181346ad7: 8b 05 23 a5 01 00           	movl	0x1a523(%rip), %eax     # 0x181361000
181346add: 48 8b d6                    	movq	%rsi, %rdx
181346ae0: 48 2b d0                    	subq	%rax, %rdx
181346ae3: 48 8b cd                    	movq	%rbp, %rcx
181346ae6: 48 81 c2 d0 f4 47 00        	addq	$0x47f4d0, %rdx         # imm = 0x47F4D0
181346aed: ff d2                       	callq	*%rdx
181346aef: 8b 0d 0b a5 01 00           	movl	0x1a50b(%rip), %ecx     # 0x181361000
181346af5: 48 8d 15 4c 83 01 00        	leaq	0x1834c(%rip), %rdx     # 0x18135ee48
181346afc: 48 2b f1                    	subq	%rcx, %rsi
181346aff: 48 8b cd                    	movq	%rbp, %rcx
181346b02: 4c 8d 86 30 f5 47 00        	leaq	0x47f530(%rsi), %r8
181346b09: 41 ff d0                    	callq	*%r8
181346b0c: 0f 28 74 24 20              	movaps	0x20(%rsp), %xmm6
181346b11: b8 02 00 00 00              	movl	$0x2, %eax
181346b16: 48 83 c4 30                 	addq	$0x30, %rsp
181346b1a: 5e                          	popq	%rsi
181346b1b: 5d                          	popq	%rbp
181346b1c: 5b                          	popq	%rbx
181346b1d: c3                          	retq
181346b1e: 8b 0d dc a4 01 00           	movl	0x1a4dc(%rip), %ecx     # 0x181361000
181346b24: 48 8b c6                    	movq	%rsi, %rax
181346b27: 48 2b c1                    	subq	%rcx, %rax
181346b2a: 48 8b cd                    	movq	%rbp, %rcx
181346b2d: 48 05 d0 f4 47 00           	addq	$0x47f4d0, %rax         # imm = 0x47F4D0
181346b33: ff d0                       	callq	*%rax
181346b35: 8b 05 c5 a4 01 00           	movl	0x1a4c5(%rip), %eax     # 0x181361000
181346b3b: 48 8d 15 e6 82 01 00        	leaq	0x182e6(%rip), %rdx     # 0x18135ee28
181346b42: 48 2b f0                    	subq	%rax, %rsi
181346b45: 48 8b cd                    	movq	%rbp, %rcx
181346b48: 48 8d 86 30 f5 47 00        	leaq	0x47f530(%rsi), %rax
181346b4f: ff d0                       	callq	*%rax
181346b51: b8 02 00 00 00              	movl	$0x2, %eax
181346b56: 48 83 c4 30                 	addq	$0x30, %rsp
181346b5a: 5e                          	popq	%rsi
181346b5b: 5d                          	popq	%rbp
181346b5c: 5b                          	popq	%rbx
181346b5d: c3                          	retq
		...
181346bfe: 00 00                       	addb	%al, (%rax)
181346c00: f3 0f 58 73 08              	addss	0x8(%rbx), %xmm6
181346c05: f3 0f 10 44 24 68           	movss	0x68(%rsp), %xmm0
181346c0b: f3 0f 59 05 65 df 01 00     	mulss	0x1df65(%rip), %xmm0    # 0x181364b78
181346c13: f3 0f 58 f0                 	addss	%xmm0, %xmm6
181346c17: c3                          	retq
		...
181346c30: f3 0f 10 7c 24 74           	movss	0x74(%rsp), %xmm7
181346c36: f3 0f 10 44 24 68           	movss	0x68(%rsp), %xmm0
181346c3c: f3 0f 59 05 34 df 01 00     	mulss	0x1df34(%rip), %xmm0    # 0x181364b78
181346c44: f3 44 0f 58 d8              	addss	%xmm0, %xmm11
181346c49: c3                          	retq
		...
181346c6e: 00 00                       	addb	%al, (%rax)
181346c70: 80 3d 05 61 61 ff 00        	cmpb	$0x0, -0x9e9efb(%rip)   # 0x18095cd7c
181346c77: 74 0d                       	je	0x181346c86 <.helpTxt+0x8c86>
181346c79: 8a 05 49 33 9b ff           	movb	-0x64ccb7(%rip), %al    # 0x180cf9fc8
181346c7f: 41 0a 46 70                 	orb	0x70(%r14), %al
181346c83: a8 04                       	testb	$0x4, %al
181346c85: c3                          	retq
181346c86: 31 c0                       	xorl	%eax, %eax
181346c88: c3                          	retq
		...
181346ffd: 00 00                       	addb	%al, (%rax)
181346fff: 00                          	<unknown>
