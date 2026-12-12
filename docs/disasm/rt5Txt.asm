
D:\Desktop\cs\test.dll:	file format coff-x86-64

Disassembly of section .rt5Txt:

00000001812f0000 <.rt5Txt>:
1812f0000: 48 83 ec 28                 	subq	$0x28, %rsp
1812f0004: 0f 29 7c 24 10              	movaps	%xmm7, 0x10(%rsp)
1812f0009: 0f 29 34 24                 	movaps	%xmm6, (%rsp)
1812f000d: f2 0f 10 02                 	movsd	(%rdx), %xmm0
1812f0011: f2 0f 10 49 08              	movsd	0x8(%rcx), %xmm1
1812f0016: 0f 28 d0                    	movaps	%xmm0, %xmm2
1812f0019: 0f 16 d1                    	movlhps	%xmm1, %xmm2            # xmm2 = xmm2[0],xmm1[0]
1812f001c: f2 0f 10 1d dc 1f 00 00     	movsd	0x1fdc(%rip), %xmm3     # 0x1812f2000
1812f0024: 0f c2 da 01                 	cmpltps	%xmm2, %xmm3
1812f0028: 0f c2 15 e0 1f 00 00 01     	cmpltps	0x1fe0(%rip), %xmm2     # 0x1812f2010
1812f0030: 66 0f 6b d3                 	packssdw	%xmm3, %xmm2
1812f0034: 66 0f 63 d2                 	packsswb	%xmm2, %xmm2
1812f0038: 66 0f d7 c2                 	pmovmskb	%xmm2, %eax
1812f003c: 3c ff                       	cmpb	$-0x1, %al
1812f003e: 0f 85 c4 00 00 00           	jne	0x1812f0108 <.rt5Txt+0x108>
1812f0044: f3 0f 10 19                 	movss	(%rcx), %xmm3
1812f0048: 0f 28 25 d1 1f 00 00        	movaps	0x1fd1(%rip), %xmm4     # 0x1812f2020
1812f004f: 0f 54 e3                    	andps	%xmm3, %xmm4
1812f0052: f3 0f 10 15 d6 1f 00 00     	movss	0x1fd6(%rip), %xmm2     # 0x1812f2030
1812f005a: 0f 2e d4                    	ucomiss	%xmm4, %xmm2
1812f005d: 0f 86 a5 00 00 00           	jbe	0x1812f0108 <.rt5Txt+0x108>
1812f0063: f3 0f 10 61 04              	movss	0x4(%rcx), %xmm4
1812f0068: 0f 28 2d b1 1f 00 00        	movaps	0x1fb1(%rip), %xmm5     # 0x1812f2020
1812f006f: 0f 54 ec                    	andps	%xmm4, %xmm5
1812f0072: 0f 2e d5                    	ucomiss	%xmm5, %xmm2
1812f0075: 0f 86 8d 00 00 00           	jbe	0x1812f0108 <.rt5Txt+0x108>
1812f007b: f3 0f 10 52 04              	movss	0x4(%rdx), %xmm2
1812f0080: f3 0f 10 2d ac 1f 00 00     	movss	0x1fac(%rip), %xmm5     # 0x1812f2034
1812f0088: 0f 28 f1                    	movaps	%xmm1, %xmm6
1812f008b: f3 0f 5e f5                 	divss	%xmm5, %xmm6
1812f008f: f3 0f 10 2d a1 1f 00 00     	movss	0x1fa1(%rip), %xmm5     # 0x1812f2038
1812f0097: f3 0f 5f ee                 	maxss	%xmm6, %xmm5
1812f009b: f3 0f 10 35 99 1f 00 00     	movss	0x1f99(%rip), %xmm6     # 0x1812f203c
1812f00a3: f3 0f 5d f5                 	minss	%xmm5, %xmm6
1812f00a7: f3 0f 58 61 0c              	addss	0xc(%rcx), %xmm4
1812f00ac: f3 0f 10 2d 8c 1f 00 00     	movss	0x1f8c(%rip), %xmm5     # 0x1812f2040
1812f00b4: 0f 28 fe                    	movaps	%xmm6, %xmm7
1812f00b7: f3 0f 59 fd                 	mulss	%xmm5, %xmm7
1812f00bb: f3 0f 58 fc                 	addss	%xmm4, %xmm7
1812f00bf: 0f 28 e5                    	movaps	%xmm5, %xmm4
1812f00c2: f3 0f 5f e7                 	maxss	%xmm7, %xmm4
1812f00c6: f3 0f 5c d4                 	subss	%xmm4, %xmm2
1812f00ca: f3 0f 58 15 72 1f 00 00     	addss	0x1f72(%rip), %xmm2     # 0x1812f2044
1812f00d2: 0f 2e 15 6f 1f 00 00        	ucomiss	0x1f6f(%rip), %xmm2     # 0x1812f2048
1812f00d9: 72 2d                       	jb	0x1812f0108 <.rt5Txt+0x108>
1812f00db: f3 0f 59 35 69 1f 00 00     	mulss	0x1f69(%rip), %xmm6     # 0x1812f204c
1812f00e3: f3 0f 10 3d 65 1f 00 00     	movss	0x1f65(%rip), %xmm7     # 0x1812f2050
1812f00eb: f3 0f 58 f8                 	addss	%xmm0, %xmm7
1812f00ef: f3 0f 5d fe                 	minss	%xmm6, %xmm7
1812f00f3: f3 0f 59 15 59 1f 00 00     	mulss	0x1f59(%rip), %xmm2     # 0x1812f2054
1812f00fb: f3 0f 5d d7                 	minss	%xmm7, %xmm2
1812f00ff: 0f 2e 15 52 1f 00 00        	ucomiss	0x1f52(%rip), %xmm2     # 0x1812f2058
1812f0106: 73 10                       	jae	0x1812f0118 <.rt5Txt+0x118>
1812f0108: 31 c0                       	xorl	%eax, %eax
1812f010a: 0f 28 34 24                 	movaps	(%rsp), %xmm6
1812f010e: 0f 28 7c 24 10              	movaps	0x10(%rsp), %xmm7
1812f0113: 48 83 c4 28                 	addq	$0x28, %rsp
1812f0117: c3                          	retq
1812f0118: f3 0f 5c ca                 	subss	%xmm2, %xmm1
1812f011c: f3 0f 59 0d 14 1f 00 00     	mulss	0x1f14(%rip), %xmm1     # 0x1812f2038
1812f0124: f3 0f 58 cb                 	addss	%xmm3, %xmm1
1812f0128: f3 0f 5f e9                 	maxss	%xmm1, %xmm5
1812f012c: 0f 28 ca                    	movaps	%xmm2, %xmm1
1812f012f: f3 0f 58 cd                 	addss	%xmm5, %xmm1
1812f0133: f3 0f 58 05 09 1f 00 00     	addss	0x1f09(%rip), %xmm0     # 0x1812f2044
1812f013b: 0f 28 d8                    	movaps	%xmm0, %xmm3
1812f013e: f3 0f 5c da                 	subss	%xmm2, %xmm3
1812f0142: f3 0f c2 c1 01              	cmpltss	%xmm1, %xmm0
1812f0147: 0f 54 d8                    	andps	%xmm0, %xmm3
1812f014a: 0f 55 c5                    	andnps	%xmm5, %xmm0
1812f014d: 0f 56 c3                    	orps	%xmm3, %xmm0
1812f0150: f3 41 0f 11 00              	movss	%xmm0, (%r8)
1812f0155: f3 41 0f 11 60 04           	movss	%xmm4, 0x4(%r8)
1812f015b: f3 41 0f 11 50 08           	movss	%xmm2, 0x8(%r8)
1812f0161: f3 0f 5e 15 eb 1e 00 00     	divss	0x1eeb(%rip), %xmm2     # 0x1812f2054
1812f0169: f3 41 0f 11 50 0c           	movss	%xmm2, 0xc(%r8)
1812f016f: b0 01                       	movb	$0x1, %al
1812f0171: eb 97                       	jmp	0x1812f010a <.rt5Txt+0x10a>
1812f0173: 41 57                       	pushq	%r15
1812f0175: 41 56                       	pushq	%r14
1812f0177: 41 55                       	pushq	%r13
1812f0179: 41 54                       	pushq	%r12
1812f017b: 56                          	pushq	%rsi
1812f017c: 57                          	pushq	%rdi
1812f017d: 55                          	pushq	%rbp
1812f017e: 53                          	pushq	%rbx
1812f017f: 48 81 ec 18 01 00 00        	subq	$0x118, %rsp            # imm = 0x118
1812f0186: 0f 29 bc 24 00 01 00 00     	movaps	%xmm7, 0x100(%rsp)
1812f018e: 0f 29 b4 24 f0 00 00 00     	movaps	%xmm6, 0xf0(%rsp)
1812f0196: 48 8b b9 50 0a ca 00        	movq	0xca0a50(%rcx), %rdi
1812f019d: 48 85 ff                    	testq	%rdi, %rdi
1812f01a0: 0f 84 ba 02 00 00           	je	0x1812f0460 <.rt5Txt+0x460>
1812f01a6: 48 8b 87 f8 14 00 00        	movq	0x14f8(%rdi), %rax
1812f01ad: 48 85 c0                    	testq	%rax, %rax
1812f01b0: 0f 84 aa 02 00 00           	je	0x1812f0460 <.rt5Txt+0x460>
1812f01b6: 80 b9 90 a1 91 00 00        	cmpb	$0x0, 0x91a190(%rcx)
1812f01bd: e9 9e 02 00 00              	jmp	0x1812f0460 <.rt5Txt+0x460>
1812f01c2: 90                          	nop
1812f01c3: f2 0f 10 78 28              	movsd	0x28(%rax), %xmm7
1812f01c8: f3 0f 7e 40 30              	movq	0x30(%rax), %xmm0
1812f01cd: 66 0f d6 44 24 68           	movq	%xmm0, 0x68(%rsp)
1812f01d3: 4c 8d b9 b0 75 3e 00        	leaq	0x3e75b0(%rcx), %r15
1812f01da: 49 89 cd                    	movq	%rcx, %r13
1812f01dd: 41 ff d7                    	callq	*%r15
1812f01e0: 49 83 bd 10 1a ca 00 00     	cmpq	$0x0, 0xca1a10(%r13)
1812f01e8: 0f 84 4e 02 00 00           	je	0x1812f043c <.rt5Txt+0x43c>
1812f01ee: 48 8b 87 58 20 00 00        	movq	0x2058(%rdi), %rax
1812f01f5: 48 85 c0                    	testq	%rax, %rax
1812f01f8: 0f 84 3e 02 00 00           	je	0x1812f043c <.rt5Txt+0x43c>
1812f01fe: 48 8b 00                    	movq	(%rax), %rax
1812f0201: 48 85 c0                    	testq	%rax, %rax
1812f0204: 0f 84 32 02 00 00           	je	0x1812f043c <.rt5Txt+0x43c>
1812f020a: f2 0f 10 70 08              	movsd	0x8(%rax), %xmm6
1812f020f: f3 0f 7e 40 10              	movq	0x10(%rax), %xmm0
1812f0214: 48 8d 94 24 98 00 00 00     	leaq	0x98(%rsp), %rdx
1812f021c: 66 0f d6 02                 	movq	%xmm0, (%rdx)
1812f0220: 0f 5c fe                    	subps	%xmm6, %xmm7
1812f0223: 48 8d 4c 24 60              	leaq	0x60(%rsp), %rcx
1812f0228: 0f 13 39                    	movlps	%xmm7, (%rcx)
1812f022b: 4c 8d 44 24 50              	leaq	0x50(%rsp), %r8
1812f0230: e8 cb fd ff ff              	callq	0x1812f0000 <.rt5Txt>
1812f0235: 84 c0                       	testb	%al, %al
1812f0237: 0f 84 ff 01 00 00           	je	0x1812f043c <.rt5Txt+0x43c>
1812f023d: f2 0f 10 7c 24 50           	movsd	0x50(%rsp), %xmm7
1812f0243: 0f 10 05 8e 53 02 00        	movups	0x2538e(%rip), %xmm0    # 0x1813155d8
1812f024a: 48 8d 94 24 d0 00 00 00     	leaq	0xd0(%rsp), %rdx
1812f0252: 0f 29 42 10                 	movaps	%xmm0, 0x10(%rdx)
1812f0256: f3 0f 6f 05 6a 53 02 00     	movdqu	0x2536a(%rip), %xmm0    # 0x1813155c8
1812f025e: 66 0f 7f 02                 	movdqa	%xmm0, (%rdx)
1812f0262: 66 0f ef c0                 	pxor	%xmm0, %xmm0
1812f0266: 48 8d b4 24 a0 00 00 00     	leaq	0xa0(%rsp), %rsi
1812f026e: 66 0f 7f 06                 	movdqa	%xmm0, (%rsi)
1812f0272: 48 c7 46 10 00 00 00 00     	movq	$0x0, 0x10(%rsi)
1812f027a: 49 8d 85 70 ef 39 00        	leaq	0x39ef70(%r13), %rax
1812f0281: c7 44 24 28 f0 00 00 00     	movl	$0xf0, 0x28(%rsp)
1812f0289: c7 44 24 20 68 01 00 00     	movl	$0x168, 0x20(%rsp)      # imm = 0x168
1812f0291: 4c 8d 05 f8 1d 00 00        	leaq	0x1df8(%rip), %r8       # 0x1812f2090
1812f0298: 41 b9 b8 34 02 00           	movl	$0x234b8, %r9d          # imm = 0x234B8
1812f029e: 48 89 f1                    	movq	%rsi, %rcx
1812f02a1: ff d0                       	callq	*%rax
1812f02a3: 48 83 3e 00                 	cmpq	$0x0, (%rsi)
1812f02a7: 0f 84 8f 01 00 00           	je	0x1812f043c <.rt5Txt+0x43c>
1812f02ad: 80 8f 38 1f 00 00 03        	orb	$0x3, 0x1f38(%rdi)
1812f02b4: 0f 58 f7                    	addps	%xmm7, %xmm6
1812f02b7: f3 0f 7e c6                 	movq	%xmm6, %xmm0            # xmm0 = xmm6[0],zero
1812f02bb: f3 0f 7f 87 48 1f 00 00     	movdqu	%xmm0, 0x1f48(%rdi)
1812f02c3: b8 01 00 00 00              	movl	$0x1, %eax
1812f02c8: 89 87 3c 1f 00 00           	movl	%eax, 0x1f3c(%rdi)
1812f02ce: f2 0f 10 74 24 58           	movsd	0x58(%rsp), %xmm6
1812f02d4: f2 0f 11 b7 58 1f 00 00     	movsd	%xmm6, 0x1f58(%rdi)
1812f02dc: 89 87 40 1f 00 00           	movl	%eax, 0x1f40(%rdi)
1812f02e2: 48 8d b4 24 90 00 00 00     	leaq	0x90(%rsp), %rsi
1812f02ea: 48 c7 06 00 00 00 00        	movq	$0x0, (%rsi)
1812f02f1: 49 8d 85 a0 89 3d 00        	leaq	0x3d89a0(%r13), %rax
1812f02f8: b9 02 00 00 00              	movl	$0x2, %ecx
1812f02fd: 48 89 f2                    	movq	%rsi, %rdx
1812f0300: ff d0                       	callq	*%rax
1812f0302: 49 8d 85 20 4f 3e 00        	leaq	0x3e4f20(%r13), %rax
1812f0309: 48 8d 0d 38 52 02 00        	leaq	0x25238(%rip), %rcx     # 0x181315548
1812f0310: 31 d2                       	xorl	%edx, %edx
1812f0312: 41 b8 bf 31 03 00           	movl	$0x331bf, %r8d          # imm = 0x331BF
1812f0318: ff d0                       	callq	*%rax
1812f031a: 89 c3                       	movl	%eax, %ebx
1812f031c: 49 8d 85 40 8a 3d 00        	leaq	0x3d8a40(%r13), %rax
1812f0323: b9 01 00 00 00              	movl	$0x1, %ecx
1812f0328: ff d0                       	callq	*%rax
1812f032a: 84 db                       	testb	%bl, %bl
1812f032c: 0f 84 07 01 00 00           	je	0x1812f0439 <.rt5Txt+0x439>
1812f0332: 4c 8b a7 f8 14 00 00        	movq	0x14f8(%rdi), %r12
1812f0339: f2 41 0f 10 44 24 28        	movsd	0x28(%r12), %xmm0
1812f0340: 48 8d 44 24 48              	leaq	0x48(%rsp), %rax
1812f0345: f2 0f 11 00                 	movsd	%xmm0, (%rax)
1812f0349: 4c 8d b4 24 88 00 00 00     	leaq	0x88(%rsp), %r14
1812f0351: 41 0f 13 36                 	movlps	%xmm6, (%r14)
1812f0355: 0f 58 f0                    	addps	%xmm0, %xmm6
1812f0358: 48 8d 9c 24 80 00 00 00     	leaq	0x80(%rsp), %rbx
1812f0360: 0f 13 33                    	movlps	%xmm6, (%rbx)
1812f0363: 48 b8 00 00 80 3f 00 00 80 3f       	movabsq	$0x3f8000003f800000, %rax # imm = 0x3F8000003F800000
1812f036d: 48 8d 7c 24 78              	leaq	0x78(%rsp), %rdi
1812f0372: 48 89 07                    	movq	%rax, (%rdi)
1812f0375: f2 41 0f 11 84 24 18 01 00 00       	movsd	%xmm0, 0x118(%r12)
1812f037f: 41 c6 84 24 59 01 00 00 01  	movb	$0x1, 0x159(%r12)
1812f0388: 49 8d 85 30 5e 41 00        	leaq	0x415e30(%r13), %rax
1812f038f: 48 8d 0d c5 51 02 00        	leaq	0x251c5(%rip), %rcx     # 0x18131555b
1812f0396: 4c 89 f2                    	movq	%r14, %rdx
1812f0399: 45 31 c0                    	xorl	%r8d, %r8d
1812f039c: ff d0                       	callq	*%rax
1812f039e: 89 c5                       	movl	%eax, %ebp
1812f03a0: 48 8d 94 24 c0 00 00 00     	leaq	0xc0(%rsp), %rdx
1812f03a8: 48 c7 02 00 00 00 00        	movq	$0x0, (%rdx)
1812f03af: 48 8b 84 24 a0 00 00 00     	movq	0xa0(%rsp), %rax
1812f03b7: 48 89 42 08                 	movq	%rax, 0x8(%rdx)
1812f03bb: 49 8d 85 c0 eb 3f 00        	leaq	0x3febc0(%r13), %rax
1812f03c2: 49 8b 8c 24 c8 02 00 00     	movq	0x2c8(%r12), %rcx
1812f03ca: f3 41 0f 10 06              	movss	(%r14), %xmm0
1812f03cf: f3 0f 59 05 85 1c 00 00     	mulss	0x1c85(%rip), %xmm0     # 0x1812f205c
1812f03d7: f3 0f 5e 05 81 1c 00 00     	divss	0x1c81(%rip), %xmm0     # 0x1812f2060
1812f03df: f3 0f 11 44 24 38           	movss	%xmm0, 0x38(%rsp)
1812f03e5: 48 89 7c 24 28              	movq	%rdi, 0x28(%rsp)
1812f03ea: 48 89 74 24 20              	movq	%rsi, 0x20(%rsp)
1812f03ef: c7 44 24 40 00 00 00 00     	movl	$0x0, 0x40(%rsp)
1812f03f7: c7 44 24 30 ff ff ff ff     	movl	$0xffffffff, 0x30(%rsp) # imm = 0xFFFFFFFF
1812f03ff: 4c 8d 44 24 48              	leaq	0x48(%rsp), %r8
1812f0404: 49 89 d9                    	movq	%rbx, %r9
1812f0407: ff d0                       	callq	*%rax
1812f0409: 40 84 ed                    	testb	%bpl, %bpl
1812f040c: 74 2b                       	je	0x1812f0439 <.rt5Txt+0x439>
1812f040e: c7 44 24 28 01 00 00 00     	movl	$0x1, 0x28(%rsp)
1812f0416: 48 c7 44 24 20 00 00 00 00  	movq	$0x0, 0x20(%rsp)
1812f041f: 48 8d 15 43 51 02 00        	leaq	0x25143(%rip), %rdx     # 0x181315569
1812f0426: 4c 8d 05 43 51 02 00        	leaq	0x25143(%rip), %r8      # 0x181315570
1812f042d: 31 c9                       	xorl	%ecx, %ecx
1812f042f: 45 31 c9                    	xorl	%r9d, %r9d
1812f0432: 41 ff 95 20 b6 56 00        	callq	*0x56b620(%r13)
1812f0439: 41 ff d7                    	callq	*%r15
1812f043c: 0f 28 b4 24 f0 00 00 00     	movaps	0xf0(%rsp), %xmm6
1812f0444: 0f 28 bc 24 00 01 00 00     	movaps	0x100(%rsp), %xmm7
1812f044c: 48 81 c4 18 01 00 00        	addq	$0x118, %rsp            # imm = 0x118
1812f0453: 5b                          	popq	%rbx
1812f0454: 5d                          	popq	%rbp
1812f0455: 5f                          	popq	%rdi
1812f0456: 5e                          	popq	%rsi
1812f0457: 41 5c                       	popq	%r12
1812f0459: 41 5d                       	popq	%r13
1812f045b: 41 5e                       	popq	%r14
1812f045d: 41 5f                       	popq	%r15
1812f045f: c3                          	retq
1812f0460: 48 81 c1 b0 75 3e 00        	addq	$0x3e75b0, %rcx         # imm = 0x3E75B0
1812f0467: 0f 28 b4 24 f0 00 00 00     	movaps	0xf0(%rsp), %xmm6
1812f046f: 0f 28 bc 24 00 01 00 00     	movaps	0x100(%rsp), %xmm7
1812f0477: 48 81 c4 18 01 00 00        	addq	$0x118, %rsp            # imm = 0x118
1812f047e: 5b                          	popq	%rbx
1812f047f: 5d                          	popq	%rbp
1812f0480: 5f                          	popq	%rdi
1812f0481: 5e                          	popq	%rsi
1812f0482: 41 5c                       	popq	%r12
1812f0484: 41 5d                       	popq	%r13
1812f0486: 41 5e                       	popq	%r14
1812f0488: 41 5f                       	popq	%r15
1812f048a: 48 ff e1                    	jmpq	*%rcx
1812f048d: 48 83 ec 78                 	subq	$0x78, %rsp
1812f0491: 48 83 b9 10 1a ca 00 00     	cmpq	$0x0, 0xca1a10(%rcx)
1812f0499: eb 56                       	jmp	0x1812f04f1 <.rt5Txt+0x4f1>
1812f049b: 48 89 c8                    	movq	%rcx, %rax
1812f049e: 0f 10 05 33 51 02 00        	movups	0x25133(%rip), %xmm0    # 0x1813155d8
1812f04a5: 48 8d 54 24 50              	leaq	0x50(%rsp), %rdx
1812f04aa: 0f 29 42 10                 	movaps	%xmm0, 0x10(%rdx)
1812f04ae: 0f 10 05 13 51 02 00        	movups	0x25113(%rip), %xmm0    # 0x1813155c8
1812f04b5: 0f 29 02                    	movaps	%xmm0, (%rdx)
1812f04b8: 0f 57 c0                    	xorps	%xmm0, %xmm0
1812f04bb: 48 8d 4c 24 30              	leaq	0x30(%rsp), %rcx
1812f04c0: 0f 29 01                    	movaps	%xmm0, (%rcx)
1812f04c3: 48 c7 41 10 00 00 00 00     	movq	$0x0, 0x10(%rcx)
1812f04cb: 48 05 70 ef 39 00           	addq	$0x39ef70, %rax         # imm = 0x39EF70
1812f04d1: c7 44 24 28 f0 00 00 00     	movl	$0xf0, 0x28(%rsp)
1812f04d9: c7 44 24 20 68 01 00 00     	movl	$0x168, 0x20(%rsp)      # imm = 0x168
1812f04e1: 4c 8d 05 a8 1b 00 00        	leaq	0x1ba8(%rip), %r8       # 0x1812f2090
1812f04e8: 41 b9 b8 34 02 00           	movl	$0x234b8, %r9d          # imm = 0x234B8
1812f04ee: ff d0                       	callq	*%rax
1812f04f0: 90                          	nop
1812f04f1: 48 83 c4 78                 	addq	$0x78, %rsp
1812f04f5: c3                          	retq
1812f04f6: b8 01 00 00 00              	movl	$0x1, %eax
1812f04fb: c3                          	retq
1812f04fc: 56                          	pushq	%rsi
1812f04fd: 48 83 ec 20                 	subq	$0x20, %rsp
1812f0501: 49 89 c8                    	movq	%rcx, %r8
1812f0504: 48 8b 81 68 23 11 01        	movq	0x1112368(%rcx), %rax
1812f050b: 48 8d 48 ff                 	leaq	-0x1(%rax), %rcx
1812f050f: 48 39 d1                    	cmpq	%rdx, %rcx
1812f0512: 0f 83 91 00 00 00           	jae	0x1812f05a9 <.rt5Txt+0x5a9>
1812f0518: 4d 8b 88 70 23 11 01        	movq	0x1112370(%r8), %r9
1812f051f: 49 39 c1                    	cmpq	%rax, %r9
1812f0522: 0f 86 81 00 00 00           	jbe	0x1812f05a9 <.rt5Txt+0x5a9>
1812f0528: 48 89 d6                    	movq	%rdx, %rsi
1812f052b: 49 29 d1                    	subq	%rdx, %r9
1812f052e: 76 79                       	jbe	0x1812f05a9 <.rt5Txt+0x5a9>
1812f0530: 48 89 f1                    	movq	%rsi, %rcx
1812f0533: 48 29 c1                    	subq	%rax, %rcx
1812f0536: 48 89 c8                    	movq	%rcx, %rax
1812f0539: 48 c1 e8 04                 	shrq	$0x4, %rax
1812f053d: 48 ba 4f 1a 5e 1f b5 91 30 10       	movabsq	$0x103091b51f5e1a4f, %rdx # imm = 0x103091B51F5E1A4F
1812f0547: 48 f7 e2                    	mulq	%rdx
1812f054a: 48 81 f9 ff ff e7 07        	cmpq	$0x7e7ffff, %rcx        # imm = 0x7E7FFFF
1812f0551: 77 56                       	ja	0x1812f05a9 <.rt5Txt+0x5a9>
1812f0553: 48 c1 ea 04                 	shrq	$0x4, %rdx
1812f0557: 48 69 c2 d0 0f 00 00        	imulq	$0xfd0, %rdx, %rax      # imm = 0xFD0
1812f055e: 48 89 ca                    	movq	%rcx, %rdx
1812f0561: 48 29 c2                    	subq	%rax, %rdx
1812f0564: 75 43                       	jne	0x1812f05a9 <.rt5Txt+0x5a9>
1812f0566: 49 81 f9 d0 0f 00 00        	cmpq	$0xfd0, %r9             # imm = 0xFD0
1812f056d: 72 3a                       	jb	0x1812f05a9 <.rt5Txt+0x5a9>
1812f056f: b8 a9 8d 84 81              	movl	$0x81848da9, %eax       # imm = 0x81848DA9
1812f0574: 48 0f af c8                 	imulq	%rax, %rcx
1812f0578: 48 c1 e9 2b                 	shrq	$0x2b, %rcx
1812f057c: 8b 05 7e 6a 02 00           	movl	0x26a7e(%rip), %eax     # 0x181317000
1812f0582: 48 8d 15 97 6a 02 00        	leaq	0x26a97(%rip), %rdx     # 0x181317020
1812f0589: 39 04 8a                    	cmpl	%eax, (%rdx,%rcx,4)
1812f058c: 74 1b                       	je	0x1812f05a9 <.rt5Txt+0x5a9>
1812f058e: 89 04 8a                    	movl	%eax, (%rdx,%rcx,4)
1812f0591: 49 81 c0 70 76 46 00        	addq	$0x467670, %r8          # imm = 0x467670
1812f0598: 48 89 f1                    	movq	%rsi, %rcx
1812f059b: 41 ff d0                    	callq	*%r8
1812f059e: 48 c7 86 10 0f 00 00 00 00 00 00    	movq	$0x0, 0xf10(%rsi)
1812f05a9: 48 83 c4 20                 	addq	$0x20, %rsp
1812f05ad: 5e                          	popq	%rsi
1812f05ae: c3                          	retq
1812f05af: 41 57                       	pushq	%r15
1812f05b1: 41 56                       	pushq	%r14
1812f05b3: 41 55                       	pushq	%r13
1812f05b5: 41 54                       	pushq	%r12
1812f05b7: 56                          	pushq	%rsi
1812f05b8: 57                          	pushq	%rdi
1812f05b9: 55                          	pushq	%rbp
1812f05ba: 53                          	pushq	%rbx
1812f05bb: 48 83 ec 38                 	subq	$0x38, %rsp
1812f05bf: 45 31 ff                    	xorl	%r15d, %r15d
1812f05c2: 41 81 f8 ff 00 00 00        	cmpl	$0xff, %r8d
1812f05c9: 77 6b                       	ja	0x1812f0636 <.rt5Txt+0x636>
1812f05cb: 48 89 d3                    	movq	%rdx, %rbx
1812f05ce: 48 81 fa 00 00 01 00        	cmpq	$0x10000, %rdx          # imm = 0x10000
1812f05d5: 72 5f                       	jb	0x1812f0636 <.rt5Txt+0x636>
1812f05d7: 48 89 d8                    	movq	%rbx, %rax
1812f05da: 48 c1 e8 11                 	shrq	$0x11, %rax
1812f05de: 48 3d fe ff ff 3f           	cmpq	$0x3ffffffe, %rax       # imm = 0x3FFFFFFE
1812f05e4: 77 50                       	ja	0x1812f0636 <.rt5Txt+0x636>
1812f05e6: 44 89 ce                    	movl	%r9d, %esi
1812f05e9: 44 89 c7                    	movl	%r8d, %edi
1812f05ec: 49 89 ce                    	movq	%rcx, %r14
1812f05ef: 8d 47 0c                    	leal	0xc(%rdi), %eax
1812f05f2: 41 39 c1                    	cmpl	%eax, %r9d
1812f05f5: 0f 95 c0                    	setne	%al
1812f05f8: 41 81 f9 00 01 00 00        	cmpl	$0x100, %r9d            # imm = 0x100
1812f05ff: 0f 93 c1                    	setae	%cl
1812f0602: 08 c1                       	orb	%al, %cl
1812f0604: 74 05                       	je	0x1812f060b <.rt5Txt+0x60b>
1812f0606: 45 31 ff                    	xorl	%r15d, %r15d
1812f0609: eb 2b                       	jmp	0x1812f0636 <.rt5Txt+0x636>
1812f060b: 8b 05 0f 6a 04 00           	movl	0x46a0f(%rip), %eax     # 0x181337020
1812f0611: 83 f8 02                    	cmpl	$0x2, %eax
1812f0614: 75 34                       	jne	0x1812f064a <.rt5Txt+0x64a>
1812f0616: 48 3b 1d 0b 6a 04 00        	cmpq	0x46a0b(%rip), %rbx     # 0x181337028
1812f061d: 75 2b                       	jne	0x1812f064a <.rt5Txt+0x64a>
1812f061f: 3b 3d 0b 6a 04 00           	cmpl	0x46a0b(%rip), %edi     # 0x181337030
1812f0625: 75 23                       	jne	0x1812f064a <.rt5Txt+0x64a>
1812f0627: 3b 35 07 6a 04 00           	cmpl	0x46a07(%rip), %esi     # 0x181337034
1812f062d: 75 1b                       	jne	0x1812f064a <.rt5Txt+0x64a>
1812f062f: 4c 8b 3d 02 6a 04 00        	movq	0x46a02(%rip), %r15     # 0x181337038
1812f0636: 4c 89 f8                    	movq	%r15, %rax
1812f0639: 48 83 c4 38                 	addq	$0x38, %rsp
1812f063d: 5b                          	popq	%rbx
1812f063e: 5d                          	popq	%rbp
1812f063f: 5f                          	popq	%rdi
1812f0640: 5e                          	popq	%rsi
1812f0641: 41 5c                       	popq	%r12
1812f0643: 41 5d                       	popq	%r13
1812f0645: 41 5e                       	popq	%r14
1812f0647: 41 5f                       	popq	%r15
1812f0649: c3                          	retq
1812f064a: f0                          	lock
1812f064b: 48 ff 05 ae 6a 04 00        	incq	0x46aae(%rip)           # 0x181337100
1812f0652: 49 81 c6 00 12 01 00        	addq	$0x11200, %r14          # imm = 0x11200
1812f0659: 48 89 d9                    	movq	%rbx, %rcx
1812f065c: 41 ff d6                    	callq	*%r14
1812f065f: 0f b7 c0                    	movzwl	%ax, %eax
1812f0662: 3d 4d 5a 00 00              	cmpl	$0x5a4d, %eax           # imm = 0x5A4D
1812f0667: 75 9d                       	jne	0x1812f0606 <.rt5Txt+0x606>
1812f0669: 48 8d 4b 3c                 	leaq	0x3c(%rbx), %rcx
1812f066d: 41 ff d6                    	callq	*%r14
1812f0670: 3d 00 10 00 00              	cmpl	$0x1000, %eax           # imm = 0x1000
1812f0675: 77 8f                       	ja	0x1812f0606 <.rt5Txt+0x606>
1812f0677: 41 89 c7                    	movl	%eax, %r15d
1812f067a: 41 89 c4                    	movl	%eax, %r12d
1812f067d: 49 01 dc                    	addq	%rbx, %r12
1812f0680: 4c 89 e1                    	movq	%r12, %rcx
1812f0683: 41 ff d6                    	callq	*%r14
1812f0686: 3d 50 45 00 00              	cmpl	$0x4550, %eax           # imm = 0x4550
1812f068b: 0f 85 75 ff ff ff           	jne	0x1812f0606 <.rt5Txt+0x606>
1812f0691: 49 8d 4c 24 04              	leaq	0x4(%r12), %rcx
1812f0696: 41 ff d6                    	callq	*%r14
1812f0699: 41 89 c5                    	movl	%eax, %r13d
1812f069c: 89 c5                       	movl	%eax, %ebp
1812f069e: c1 ed 10                    	shrl	$0x10, %ebp
1812f06a1: 49 8d 4c 24 14              	leaq	0x14(%r12), %rcx
1812f06a6: 41 ff d6                    	callq	*%r14
1812f06a9: 0f b7 c0                    	movzwl	%ax, %eax
1812f06ac: 48 89 44 24 20              	movq	%rax, 0x20(%rsp)
1812f06b1: 49 83 c4 50                 	addq	$0x50, %r12
1812f06b5: 4c 89 e1                    	movq	%r12, %rcx
1812f06b8: 41 ff d6                    	callq	*%r14
1812f06bb: 4c 8b 44 24 20              	movq	0x20(%rsp), %r8
1812f06c0: 85 ed                       	testl	%ebp, %ebp
1812f06c2: 0f 94 c2                    	sete	%dl
1812f06c5: 41 81 fd 00 00 61 00        	cmpl	$0x610000, %r13d        # imm = 0x610000
1812f06cc: 0f 93 c1                    	setae	%cl
1812f06cf: 08 d1                       	orb	%dl, %cl
1812f06d1: 41 8d 90 ff fc ff ff        	leal	-0x301(%r8), %edx
1812f06d8: 81 fa 6f fd ff ff           	cmpl	$0xfffffd6f, %edx       # imm = 0xFFFFFD6F
1812f06de: 0f 92 c2                    	setb	%dl
1812f06e1: 08 ca                       	orb	%cl, %dl
1812f06e3: 3d 00 10 00 00              	cmpl	$0x1000, %eax           # imm = 0x1000
1812f06e8: 0f 92 c1                    	setb	%cl
1812f06eb: 08 d1                       	orb	%dl, %cl
1812f06ed: 0f 85 13 ff ff ff           	jne	0x1812f0606 <.rt5Txt+0x606>
1812f06f3: 45 01 f8                    	addl	%r15d, %r8d
1812f06f6: 41 83 c0 18                 	addl	$0x18, %r8d
1812f06fa: 89 c1                       	movl	%eax, %ecx
1812f06fc: 44 29 c1                    	subl	%r8d, %ecx
1812f06ff: 0f 82 01 ff ff ff           	jb	0x1812f0606 <.rt5Txt+0x606>
1812f0705: 8d 14 ed 00 00 00 00        	leal	(,%rbp,8), %edx
1812f070c: 8d 14 92                    	leal	(%rdx,%rdx,4), %edx
1812f070f: 39 ca                       	cmpl	%ecx, %edx
1812f0711: 0f 87 ef fe ff ff           	ja	0x1812f0606 <.rt5Txt+0x606>
1812f0717: 89 44 24 2c                 	movl	%eax, 0x2c(%rsp)
1812f071b: 44 89 c0                    	movl	%r8d, %eax
1812f071e: 48 01 d8                    	addq	%rbx, %rax
1812f0721: 48 89 44 24 20              	movq	%rax, 0x20(%rsp)
1812f0726: 89 e8                       	movl	%ebp, %eax
1812f0728: 48 89 44 24 30              	movq	%rax, 0x30(%rsp)
1812f072d: 45 31 ff                    	xorl	%r15d, %r15d
1812f0730: 45 31 e4                    	xorl	%r12d, %r12d
1812f0733: 31 ed                       	xorl	%ebp, %ebp
1812f0735: 4b 8d 04 a4                 	leaq	(%r12,%r12,4), %rax
1812f0739: 48 8b 4c 24 20              	movq	0x20(%rsp), %rcx
1812f073e: 4c 8d 2c c1                 	leaq	(%rcx,%rax,8), %r13
1812f0742: 4c 89 e9                    	movq	%r13, %rcx
1812f0745: 41 ff d6                    	callq	*%r14
1812f0748: 3d 2e 74 65 78              	cmpl	$0x7865742e, %eax       # imm = 0x7865742E
1812f074d: 0f 85 f1 00 00 00           	jne	0x1812f0844 <.rt5Txt+0x844>
1812f0753: 49 8d 4d 24                 	leaq	0x24(%r13), %rcx
1812f0757: 41 ff d6                    	callq	*%r14
1812f075a: 0f ba e0 1d                 	btl	$0x1d, %eax
1812f075e: 0f 83 e0 00 00 00           	jae	0x1812f0844 <.rt5Txt+0x844>
1812f0764: 49 8d 4d 08                 	leaq	0x8(%r13), %rcx
1812f0768: 41 ff d6                    	callq	*%r14
1812f076b: 49 83 c5 0c                 	addq	$0xc, %r13
1812f076f: 4c 89 e9                    	movq	%r13, %rcx
1812f0772: 49 89 c5                    	movq	%rax, %r13
1812f0775: 41 ff d6                    	callq	*%r14
1812f0778: 41 8d 8d ff ff ff fb        	leal	-0x4000001(%r13), %ecx
1812f077f: 81 f9 ff 00 00 fc           	cmpl	$0xfc0000ff, %ecx       # imm = 0xFC0000FF
1812f0785: 0f 82 ab fe ff ff           	jb	0x1812f0636 <.rt5Txt+0x636>
1812f078b: 8b 4c 24 2c                 	movl	0x2c(%rsp), %ecx
1812f078f: 39 c1                       	cmpl	%eax, %ecx
1812f0791: 0f 86 9f fe ff ff           	jbe	0x1812f0636 <.rt5Txt+0x636>
1812f0797: 29 c1                       	subl	%eax, %ecx
1812f0799: 41 39 cd                    	cmpl	%ecx, %r13d
1812f079c: 4c 8d 1d 4d 4e 02 00        	leaq	0x24e4d(%rip), %r11     # 0x1813155f0
1812f07a3: 0f 87 8d fe ff ff           	ja	0x1812f0636 <.rt5Txt+0x636>
1812f07a9: 41 81 fd 01 01 00 00        	cmpl	$0x101, %r13d           # imm = 0x101
1812f07b0: 0f 82 8e 00 00 00           	jb	0x1812f0844 <.rt5Txt+0x844>
1812f07b6: 89 c0                       	movl	%eax, %eax
1812f07b8: 48 01 d8                    	addq	%rbx, %rax
1812f07bb: 41 81 c5 00 ff ff ff        	addl	$0xffffff00, %r13d      # imm = 0xFFFFFF00
1812f07c2: 48 89 c1                    	movq	%rax, %rcx
1812f07c5: 31 d2                       	xorl	%edx, %edx
1812f07c7: 49 89 e8                    	movq	%rbp, %r8
1812f07ca: 80 3c 10 40                 	cmpb	$0x40, (%rax,%rdx)
1812f07ce: 75 63                       	jne	0x1812f0833 <.rt5Txt+0x833>
1812f07d0: 48 8d 2c 10                 	leaq	(%rax,%rdx), %rbp
1812f07d4: 80 7d 01 53                 	cmpb	$0x53, 0x1(%rbp)
1812f07d8: 75 59                       	jne	0x1812f0833 <.rt5Txt+0x833>
1812f07da: 45 31 c9                    	xorl	%r9d, %r9d
1812f07dd: 46 8a 14 09                 	movb	(%rcx,%r9), %r10b
1812f07e1: 47 3a 14 19                 	cmpb	(%r9,%r11), %r10b
1812f07e5: 75 4c                       	jne	0x1812f0833 <.rt5Txt+0x833>
1812f07e7: 49 ff c1                    	incq	%r9
1812f07ea: 49 83 f9 11                 	cmpq	$0x11, %r9
1812f07ee: 75 ed                       	jne	0x1812f07dd <.rt5Txt+0x7dd>
1812f07f0: 44 0f b6 4d 11              	movzbl	0x11(%rbp), %r9d
1812f07f5: 44 39 cf                    	cmpl	%r9d, %edi
1812f07f8: 75 39                       	jne	0x1812f0833 <.rt5Txt+0x833>
1812f07fa: 80 7d 12 0f                 	cmpb	$0xf, 0x12(%rbp)
1812f07fe: 75 33                       	jne	0x1812f0833 <.rt5Txt+0x833>
1812f0800: 80 7d 13 2e                 	cmpb	$0x2e, 0x13(%rbp)
1812f0804: 75 2d                       	jne	0x1812f0833 <.rt5Txt+0x833>
1812f0806: 80 7d 14 c1                 	cmpb	$-0x3f, 0x14(%rbp)
1812f080a: 75 27                       	jne	0x1812f0833 <.rt5Txt+0x833>
1812f080c: 80 7d 3f 48                 	cmpb	$0x48, 0x3f(%rbp)
1812f0810: 75 21                       	jne	0x1812f0833 <.rt5Txt+0x833>
1812f0812: 80 7d 40 83                 	cmpb	$-0x7d, 0x40(%rbp)
1812f0816: 75 1b                       	jne	0x1812f0833 <.rt5Txt+0x833>
1812f0818: 80 7d 41 c1                 	cmpb	$-0x3f, 0x41(%rbp)
1812f081c: 75 15                       	jne	0x1812f0833 <.rt5Txt+0x833>
1812f081e: 44 0f b6 4d 42              	movzbl	0x42(%rbp), %r9d
1812f0823: 44 39 ce                    	cmpl	%r9d, %esi
1812f0826: 75 0b                       	jne	0x1812f0833 <.rt5Txt+0x833>
1812f0828: 4d 85 c0                    	testq	%r8, %r8
1812f082b: 0f 85 05 fe ff ff           	jne	0x1812f0636 <.rt5Txt+0x636>
1812f0831: eb 03                       	jmp	0x1812f0836 <.rt5Txt+0x836>
1812f0833: 4c 89 c5                    	movq	%r8, %rbp
1812f0836: 48 ff c2                    	incq	%rdx
1812f0839: 48 ff c1                    	incq	%rcx
1812f083c: 49 89 e8                    	movq	%rbp, %r8
1812f083f: 4c 39 ea                    	cmpq	%r13, %rdx
1812f0842: 75 86                       	jne	0x1812f07ca <.rt5Txt+0x7ca>
1812f0844: 49 ff c4                    	incq	%r12
1812f0847: 4c 3b 64 24 30              	cmpq	0x30(%rsp), %r12
1812f084c: 0f 85 e3 fe ff ff           	jne	0x1812f0735 <.rt5Txt+0x735>
1812f0852: 48 85 ed                    	testq	%rbp, %rbp
1812f0855: 0f 84 ab fd ff ff           	je	0x1812f0606 <.rt5Txt+0x606>
1812f085b: b9 01 00 00 00              	movl	$0x1, %ecx
1812f0860: 31 c0                       	xorl	%eax, %eax
1812f0862: f0                          	lock
1812f0863: 0f b1 0d b6 67 04 00        	cmpxchgl	%ecx, 0x467b6(%rip)     # 0x181337020
1812f086a: 75 24                       	jne	0x1812f0890 <.rt5Txt+0x890>
1812f086c: 48 89 1d b5 67 04 00        	movq	%rbx, 0x467b5(%rip)     # 0x181337028
1812f0873: 89 3d b7 67 04 00           	movl	%edi, 0x467b7(%rip)     # 0x181337030
1812f0879: 89 35 b5 67 04 00           	movl	%esi, 0x467b5(%rip)     # 0x181337034
1812f087f: 48 89 2d b2 67 04 00        	movq	%rbp, 0x467b2(%rip)     # 0x181337038
1812f0886: c7 05 90 67 04 00 02 00 00 00       	movl	$0x2, 0x46790(%rip) # 0x181337020
1812f0890: 49 89 ef                    	movq	%rbp, %r15
1812f0893: e9 9e fd ff ff              	jmp	0x1812f0636 <.rt5Txt+0x636>
1812f0898: 41 57                       	pushq	%r15
1812f089a: 41 56                       	pushq	%r14
1812f089c: 41 55                       	pushq	%r13
1812f089e: 41 54                       	pushq	%r12
1812f08a0: 56                          	pushq	%rsi
1812f08a1: 57                          	pushq	%rdi
1812f08a2: 55                          	pushq	%rbp
1812f08a3: 53                          	pushq	%rbx
1812f08a4: 48 83 ec 78                 	subq	$0x78, %rsp
1812f08a8: 44 0f 29 44 24 60           	movaps	%xmm8, 0x60(%rsp)
1812f08ae: 0f 29 7c 24 50              	movaps	%xmm7, 0x50(%rsp)
1812f08b3: 0f 29 74 24 40              	movaps	%xmm6, 0x40(%rsp)
1812f08b8: 48 89 cb                    	movq	%rcx, %rbx
1812f08bb: 49 bd 00 00 fd ff ff 7f 00 00       	movabsq	$0x7ffffffd0000, %r13 # imm = 0x7FFFFFFD0000
1812f08c5: 41 c7 40 40 00 00 00 00     	movl	$0x0, 0x40(%r8)
1812f08cd: b8 00 00 01 00              	movl	$0x10000, %eax          # imm = 0x10000
1812f08d2: 48 39 c2                    	cmpq	%rax, %rdx
1812f08d5: 0f 92 c1                    	setb	%cl
1812f08d8: 4c 01 e8                    	addq	%r13, %rax
1812f08db: 48 39 c2                    	cmpq	%rax, %rdx
1812f08de: 0f 93 c0                    	setae	%al
1812f08e1: 08 c8                       	orb	%cl, %al
1812f08e3: 0f 85 e8 01 00 00           	jne	0x1812f0ad1 <.rt5Txt+0xad1>
1812f08e9: 48 89 d7                    	movq	%rdx, %rdi
1812f08ec: 48 3b 93 f8 89 10 01        	cmpq	0x11089f8(%rbx), %rdx
1812f08f3: 0f 85 d8 01 00 00           	jne	0x1812f0ad1 <.rt5Txt+0xad1>
1812f08f9: f0                          	lock
1812f08fa: 48 ff 05 cf 67 04 00        	incq	0x467cf(%rip)           # 0x1813370d0
1812f0901: 8b ab f0 09 ca 00           	movl	0xca09f0(%rbx), %ebp
1812f0907: 8d 85 00 00 ff ff           	leal	-0x10000(%rbp), %eax
1812f090d: 3d 01 00 ff ff              	cmpl	$0xffff0001, %eax       # imm = 0xFFFF0001
1812f0912: 0f 82 b9 01 00 00           	jb	0x1812f0ad1 <.rt5Txt+0xad1>
1812f0918: 4c 89 c6                    	movq	%r8, %rsi
1812f091b: 48 8d 0c 2f                 	leaq	(%rdi,%rbp), %rcx
1812f091f: 48 8d 83 00 12 01 00        	leaq	0x11200(%rbx), %rax
1812f0926: ff d0                       	callq	*%rax
1812f0928: 05 17 fc ff ff              	addl	$0xfffffc17, %eax       # imm = 0xFFFFFC17
1812f092d: 3d 18 fc ff ff              	cmpl	$0xfffffc18, %eax       # imm = 0xFFFFFC18
1812f0932: 0f 82 99 01 00 00           	jb	0x1812f0ad1 <.rt5Txt+0xad1>
1812f0938: 4c 8d b3 f0 ea 38 00        	leaq	0x38eaf0(%rbx), %r14
1812f093f: 48 8d 0d bb 4c 02 00        	leaq	0x24cbb(%rip), %rcx     # 0x181315601
1812f0946: 48 8d 15 c1 4c 02 00        	leaq	0x24cc1(%rip), %rdx     # 0x18131560e
1812f094d: 41 ff d6                    	callq	*%r14
1812f0950: 41 89 c7                    	movl	%eax, %r15d
1812f0953: 4c 8d 25 c1 4c 02 00        	leaq	0x24cc1(%rip), %r12     # 0x18131561b
1812f095a: 48 8d 15 cd 4c 02 00        	leaq	0x24ccd(%rip), %rdx     # 0x18131562e
1812f0961: 4c 89 e1                    	movq	%r12, %rcx
1812f0964: 41 ff d6                    	callq	*%r14
1812f0967: 4d 89 f0                    	movq	%r14, %r8
1812f096a: 41 89 c6                    	movl	%eax, %r14d
1812f096d: 48 8d 15 c4 4c 02 00        	leaq	0x24cc4(%rip), %rdx     # 0x181315638
1812f0974: 4c 89 e1                    	movq	%r12, %rcx
1812f0977: 41 ff d0                    	callq	*%r8
1812f097a: 89 c2                       	movl	%eax, %edx
1812f097c: 4c 89 7c 24 30              	movq	%r15, 0x30(%rsp)
1812f0981: 41 8d 47 ff                 	leal	-0x1(%r15), %eax
1812f0985: 3d ff ff 00 00              	cmpl	$0xffff, %eax           # imm = 0xFFFF
1812f098a: 0f 92 c0                    	setb	%al
1812f098d: 41 8d 4e ff                 	leal	-0x1(%r14), %ecx
1812f0991: 81 f9 ff 0f 00 00           	cmpl	$0xfff, %ecx            # imm = 0xFFF
1812f0997: 0f 92 c1                    	setb	%cl
1812f099a: 20 c1                       	andb	%al, %cl
1812f099c: 41 8d 46 0c                 	leal	0xc(%r14), %eax
1812f09a0: 89 54 24 24                 	movl	%edx, 0x24(%rsp)
1812f09a4: 39 c2                       	cmpl	%eax, %edx
1812f09a6: 0f 94 c0                    	sete	%al
1812f09a9: 20 c8                       	andb	%cl, %al
1812f09ab: 3c 01                       	cmpb	$0x1, %al
1812f09ad: 0f 85 1e 01 00 00           	jne	0x1812f0ad1 <.rt5Txt+0xad1>
1812f09b3: 4d 89 f7                    	movq	%r14, %r15
1812f09b6: 8b 4c 24 30                 	movl	0x30(%rsp), %ecx
1812f09ba: 48 01 f9                    	addq	%rdi, %rcx
1812f09bd: 4c 8d b3 a0 f3 00 00        	leaq	0xf3a0(%rbx), %r14
1812f09c4: 41 ff d6                    	callq	*%r14
1812f09c7: 48 89 44 24 28              	movq	%rax, 0x28(%rsp)
1812f09cc: 48 05 00 00 ff ff           	addq	$-0x10000, %rax         # imm = 0xFFFF0000
1812f09d2: 4c 39 e8                    	cmpq	%r13, %rax
1812f09d5: 0f 83 f6 00 00 00           	jae	0x1812f0ad1 <.rt5Txt+0xad1>
1812f09db: 48 8b 44 24 28              	movq	0x28(%rsp), %rax
1812f09e0: 48 8d 48 08                 	leaq	0x8(%rax), %rcx
1812f09e4: 41 ff d6                    	callq	*%r14
1812f09e7: 48 39 f8                    	cmpq	%rdi, %rax
1812f09ea: 0f 85 e1 00 00 00           	jne	0x1812f0ad1 <.rt5Txt+0xad1>
1812f09f0: 48 8d 0d 4b 4c 02 00        	leaq	0x24c4b(%rip), %rcx     # 0x181315642
1812f09f7: ff 93 80 b1 56 00           	callq	*0x56b180(%rbx)
1812f09fd: 48 89 d9                    	movq	%rbx, %rcx
1812f0a00: 48 89 c2                    	movq	%rax, %rdx
1812f0a03: 45 89 f8                    	movl	%r15d, %r8d
1812f0a06: 44 8b 74 24 24              	movl	0x24(%rsp), %r14d
1812f0a0b: 45 89 f1                    	movl	%r14d, %r9d
1812f0a0e: e8 9c fb ff ff              	callq	0x1812f05af <.rt5Txt+0x5af>
1812f0a13: 48 85 c0                    	testq	%rax, %rax
1812f0a16: 0f 84 aa 00 00 00           	je	0x1812f0ac6 <.rt5Txt+0xac6>
1812f0a1c: 48 89 44 24 38              	movq	%rax, 0x38(%rsp)
1812f0a21: 45 89 fd                    	movl	%r15d, %r13d
1812f0a24: 48 8b 44 24 28              	movq	0x28(%rsp), %rax
1812f0a29: 49 01 c5                    	addq	%rax, %r13
1812f0a2c: 48 81 c3 d0 f3 00 00        	addq	$0xf3d0, %rbx           # imm = 0xF3D0
1812f0a33: 45 89 f4                    	movl	%r14d, %r12d
1812f0a36: 49 01 c4                    	addq	%rax, %r12
1812f0a39: 41 be 0d 00 00 00           	movl	$0xd, %r14d
1812f0a3f: f3 0f 10 3d 1d 16 00 00     	movss	0x161d(%rip), %xmm7     # 0x1812f2064
1812f0a47: f3 44 0f 10 05 18 16 00 00  	movss	0x1618(%rip), %xmm8     # 0x1812f2068
1812f0a50: 4c 89 e9                    	movq	%r13, %rcx
1812f0a53: ff d3                       	callq	*%rbx
1812f0a55: 0f 28 f0                    	movaps	%xmm0, %xmm6
1812f0a58: 4c 89 e1                    	movq	%r12, %rcx
1812f0a5b: ff d3                       	callq	*%rbx
1812f0a5d: 0f 2e f7                    	ucomiss	%xmm7, %xmm6
1812f0a60: 72 6f                       	jb	0x1812f0ad1 <.rt5Txt+0xad1>
1812f0a62: 44 0f 2e c0                 	ucomiss	%xmm0, %xmm8
1812f0a66: 72 69                       	jb	0x1812f0ad1 <.rt5Txt+0xad1>
1812f0a68: 0f 2e c6                    	ucomiss	%xmm6, %xmm0
1812f0a6b: 76 64                       	jbe	0x1812f0ad1 <.rt5Txt+0xad1>
1812f0a6d: f3 42 0f 11 74 b6 f4        	movss	%xmm6, -0xc(%rsi,%r14,4)
1812f0a74: f3 42 0f 11 04 b6           	movss	%xmm0, (%rsi,%r14,4)
1812f0a7a: 49 83 c4 04                 	addq	$0x4, %r12
1812f0a7e: 49 83 c5 04                 	addq	$0x4, %r13
1812f0a82: 49 ff c6                    	incq	%r14
1812f0a85: 49 83 fe 10                 	cmpq	$0x10, %r14
1812f0a89: 75 c5                       	jne	0x1812f0a50 <.rt5Txt+0xa50>
1812f0a8b: 48 89 3e                    	movq	%rdi, (%rsi)
1812f0a8e: 48 8b 44 24 28              	movq	0x28(%rsp), %rax
1812f0a93: 48 89 46 08                 	movq	%rax, 0x8(%rsi)
1812f0a97: 48 8b 44 24 38              	movq	0x38(%rsp), %rax
1812f0a9c: 48 89 46 10                 	movq	%rax, 0x10(%rsi)
1812f0aa0: 48 8b 44 24 30              	movq	0x30(%rsp), %rax
1812f0aa5: 89 46 18                    	movl	%eax, 0x18(%rsi)
1812f0aa8: 44 89 7e 1c                 	movl	%r15d, 0x1c(%rsi)
1812f0aac: 8b 44 24 24                 	movl	0x24(%rsp), %eax
1812f0ab0: 89 46 20                    	movl	%eax, 0x20(%rsi)
1812f0ab3: 89 6e 24                    	movl	%ebp, 0x24(%rsi)
1812f0ab6: c7 46 40 01 00 00 00        	movl	$0x1, 0x40(%rsi)
1812f0abd: 48 8d 05 14 66 04 00        	leaq	0x46614(%rip), %rax     # 0x1813370d8
1812f0ac4: eb 07                       	jmp	0x1812f0acd <.rt5Txt+0xacd>
1812f0ac6: 48 8d 05 2b 66 04 00        	leaq	0x4662b(%rip), %rax     # 0x1813370f8
1812f0acd: f0                          	lock
1812f0ace: 48 ff 00                    	incq	(%rax)
1812f0ad1: 0f 28 74 24 40              	movaps	0x40(%rsp), %xmm6
1812f0ad6: 0f 28 7c 24 50              	movaps	0x50(%rsp), %xmm7
1812f0adb: 44 0f 28 44 24 60           	movaps	0x60(%rsp), %xmm8
1812f0ae1: 48 83 c4 78                 	addq	$0x78, %rsp
1812f0ae5: 5b                          	popq	%rbx
1812f0ae6: 5d                          	popq	%rbp
1812f0ae7: 5f                          	popq	%rdi
1812f0ae8: 5e                          	popq	%rsi
1812f0ae9: 41 5c                       	popq	%r12
1812f0aeb: 41 5d                       	popq	%r13
1812f0aed: 41 5e                       	popq	%r14
1812f0aef: 41 5f                       	popq	%r15
1812f0af1: c3                          	retq
1812f0af2: 41 57                       	pushq	%r15
1812f0af4: 41 56                       	pushq	%r14
1812f0af6: 41 55                       	pushq	%r13
1812f0af8: 41 54                       	pushq	%r12
1812f0afa: 56                          	pushq	%rsi
1812f0afb: 57                          	pushq	%rdi
1812f0afc: 55                          	pushq	%rbp
1812f0afd: 53                          	pushq	%rbx
1812f0afe: 48 83 ec 28                 	subq	$0x28, %rsp
1812f0b02: 83 7a 40 00                 	cmpl	$0x0, 0x40(%rdx)
1812f0b06: 0f 84 f1 00 00 00           	je	0x1812f0bfd <.rt5Txt+0xbfd>
1812f0b0c: 48 89 d6                    	movq	%rdx, %rsi
1812f0b0f: 48 89 cf                    	movq	%rcx, %rdi
1812f0b12: 48 8b 0a                    	movq	(%rdx), %rcx
1812f0b15: 48 8d 1d d4 65 04 00        	leaq	0x465d4(%rip), %rbx     # 0x1813370f0
1812f0b1c: 48 3b 8f f8 89 10 01        	cmpq	0x11089f8(%rdi), %rcx
1812f0b23: 0f 85 d0 00 00 00           	jne	0x1812f0bf9 <.rt5Txt+0xbf9>
1812f0b29: 8b 46 18                    	movl	0x18(%rsi), %eax
1812f0b2c: 48 01 c1                    	addq	%rax, %rcx
1812f0b2f: 4c 8d b7 a0 f3 00 00        	leaq	0xf3a0(%rdi), %r14
1812f0b36: 41 ff d6                    	callq	*%r14
1812f0b39: 48 8b 4e 08                 	movq	0x8(%rsi), %rcx
1812f0b3d: 48 39 c8                    	cmpq	%rcx, %rax
1812f0b40: 0f 85 b3 00 00 00           	jne	0x1812f0bf9 <.rt5Txt+0xbf9>
1812f0b46: 48 83 c1 08                 	addq	$0x8, %rcx
1812f0b4a: 41 ff d6                    	callq	*%r14
1812f0b4d: 48 8b 0e                    	movq	(%rsi), %rcx
1812f0b50: 48 39 c8                    	cmpq	%rcx, %rax
1812f0b53: 0f 85 a0 00 00 00           	jne	0x1812f0bf9 <.rt5Txt+0xbf9>
1812f0b59: 8b 46 24                    	movl	0x24(%rsi), %eax
1812f0b5c: 48 01 c1                    	addq	%rax, %rcx
1812f0b5f: 48 81 c7 00 12 01 00        	addq	$0x11200, %rdi          # imm = 0x11200
1812f0b66: ff d7                       	callq	*%rdi
1812f0b68: 05 17 fc ff ff              	addl	$0xfffffc17, %eax       # imm = 0xFFFFFC17
1812f0b6d: 3d 18 fc ff ff              	cmpl	$0xfffffc18, %eax       # imm = 0xFFFFFC18
1812f0b72: 0f 82 81 00 00 00           	jb	0x1812f0bf9 <.rt5Txt+0xbf9>
1812f0b78: 4c 8d 76 34                 	leaq	0x34(%rsi), %r14
1812f0b7c: 31 c0                       	xorl	%eax, %eax
1812f0b7e: 45 31 ff                    	xorl	%r15d, %r15d
1812f0b81: 4c 8d 2c 85 00 00 00 00     	leaq	(,%rax,4), %r13
1812f0b89: 49 89 c4                    	movq	%rax, %r12
1812f0b8c: 42 8b 5c a6 28              	movl	0x28(%rsi,%r12,4), %ebx
1812f0b91: 42 8b 6c a6 34              	movl	0x34(%rsi,%r12,4), %ebp
1812f0b96: 8b 4e 1c                    	movl	0x1c(%rsi), %ecx
1812f0b99: 48 03 4e 08                 	addq	0x8(%rsi), %rcx
1812f0b9d: 4c 01 e9                    	addq	%r13, %rcx
1812f0ba0: ff d7                       	callq	*%rdi
1812f0ba2: 39 d8                       	cmpl	%ebx, %eax
1812f0ba4: 75 1f                       	jne	0x1812f0bc5 <.rt5Txt+0xbc5>
1812f0ba6: 8b 4e 20                    	movl	0x20(%rsi), %ecx
1812f0ba9: 48 03 4e 08                 	addq	0x8(%rsi), %rcx
1812f0bad: 4c 01 e9                    	addq	%r13, %rcx
1812f0bb0: ff d7                       	callq	*%rdi
1812f0bb2: 39 e8                       	cmpl	%ebp, %eax
1812f0bb4: 75 0f                       	jne	0x1812f0bc5 <.rt5Txt+0xbc5>
1812f0bb6: 49 ff c4                    	incq	%r12
1812f0bb9: 49 83 c5 04                 	addq	$0x4, %r13
1812f0bbd: 49 83 fc 03                 	cmpq	$0x3, %r12
1812f0bc1: 75 c9                       	jne	0x1812f0b8c <.rt5Txt+0xb8c>
1812f0bc3: eb 10                       	jmp	0x1812f0bd5 <.rt5Txt+0xbd5>
1812f0bc5: 49 8d 44 24 01              	leaq	0x1(%r12), %rax
1812f0bca: 41 b7 01                    	movb	$0x1, %r15b
1812f0bcd: 49 83 fc 02                 	cmpq	$0x2, %r12
1812f0bd1: 75 ae                       	jne	0x1812f0b81 <.rt5Txt+0xb81>
1812f0bd3: eb 06                       	jmp	0x1812f0bdb <.rt5Txt+0xbdb>
1812f0bd5: 41 f6 c7 01                 	testb	$0x1, %r15b
1812f0bd9: 74 17                       	je	0x1812f0bf2 <.rt5Txt+0xbf2>
1812f0bdb: 48 8b 4e 08                 	movq	0x8(%rsi), %rcx
1812f0bdf: 48 8d 56 28                 	leaq	0x28(%rsi), %rdx
1812f0be3: 4d 89 f0                    	movq	%r14, %r8
1812f0be6: ff 56 10                    	callq	*0x10(%rsi)
1812f0be9: 48 8d 1d f0 64 04 00        	leaq	0x464f0(%rip), %rbx     # 0x1813370e0
1812f0bf0: eb 07                       	jmp	0x1812f0bf9 <.rt5Txt+0xbf9>
1812f0bf2: 48 8d 1d ef 64 04 00        	leaq	0x464ef(%rip), %rbx     # 0x1813370e8
1812f0bf9: f0                          	lock
1812f0bfa: 48 ff 03                    	incq	(%rbx)
1812f0bfd: 48 83 c4 28                 	addq	$0x28, %rsp
1812f0c01: 5b                          	popq	%rbx
1812f0c02: 5d                          	popq	%rbp
1812f0c03: 5f                          	popq	%rdi
1812f0c04: 5e                          	popq	%rsi
1812f0c05: 41 5c                       	popq	%r12
1812f0c07: 41 5d                       	popq	%r13
1812f0c09: 41 5e                       	popq	%r14
1812f0c0b: 41 5f                       	popq	%r15
1812f0c0d: c3                          	retq
1812f0c0e: 8a 81 f0 09 92 00           	movb	0x9209f0(%rcx), %al
1812f0c14: 80 b9 1c 22 96 00 00        	cmpb	$0x0, 0x96221c(%rcx)
1812f0c1b: 74 1e                       	je	0x1812f0c3b <.rt5Txt+0xc3b>
1812f0c1d: 80 b9 c4 1a cd 00 00        	cmpb	$0x0, 0xcd1ac4(%rcx)
1812f0c24: 74 15                       	je	0x1812f0c3b <.rt5Txt+0xc3b>
1812f0c26: 80 b9 e0 a1 91 00 00        	cmpb	$0x0, 0x91a1e0(%rcx)
1812f0c2d: 75 17                       	jne	0x1812f0c46 <.rt5Txt+0xc46>
1812f0c2f: 80 b9 0c bb 91 00 00        	cmpb	$0x0, 0x91bb0c(%rcx)
1812f0c36: 0f 95 c2                    	setne	%dl
1812f0c39: eb 02                       	jmp	0x1812f0c3d <.rt5Txt+0xc3d>
1812f0c3b: 31 d2                       	xorl	%edx, %edx
1812f0c3d: 84 c0                       	testb	%al, %al
1812f0c3f: 75 05                       	jne	0x1812f0c46 <.rt5Txt+0xc46>
1812f0c41: 84 d2                       	testb	%dl, %dl
1812f0c43: 75 01                       	jne	0x1812f0c46 <.rt5Txt+0xc46>
1812f0c45: c3                          	retq
1812f0c46: 48 81 c1 20 b9 1c 01        	addq	$0x11cb920, %rcx        # imm = 0x11CB920
1812f0c4d: 48 ff e1                    	jmpq	*%rcx
1812f0c50: 41 57                       	pushq	%r15
1812f0c52: 41 56                       	pushq	%r14
1812f0c54: 41 55                       	pushq	%r13
1812f0c56: 41 54                       	pushq	%r12
1812f0c58: 56                          	pushq	%rsi
1812f0c59: 57                          	pushq	%rdi
1812f0c5a: 55                          	pushq	%rbp
1812f0c5b: 53                          	pushq	%rbx
1812f0c5c: 48 83 ec 48                 	subq	$0x48, %rsp
1812f0c60: 4c 89 c6                    	movq	%r8, %rsi
1812f0c63: 48 89 d7                    	movq	%rdx, %rdi
1812f0c66: 48 89 cb                    	movq	%rcx, %rbx
1812f0c69: 4c 8b b1 f8 89 10 01        	movq	0x11089f8(%rcx), %r14
1812f0c70: 4c 39 f2                    	cmpq	%r14, %rdx
1812f0c73: 74 12                       	je	0x1812f0c87 <.rt5Txt+0xc87>
1812f0c75: b0 01                       	movb	$0x1, %al
1812f0c77: 80 bb e0 a1 91 00 00        	cmpb	$0x0, 0x91a1e0(%rbx)
1812f0c7e: 75 13                       	jne	0x1812f0c93 <.rt5Txt+0xc93>
1812f0c80: b8 0c bb 91 00              	movl	$0x91bb0c, %eax         # imm = 0x91BB0C
1812f0c85: eb 05                       	jmp	0x1812f0c8c <.rt5Txt+0xc8c>
1812f0c87: b8 f0 09 92 00              	movl	$0x9209f0, %eax         # imm = 0x9209F0
1812f0c8c: 80 3c 03 00                 	cmpb	$0x0, (%rbx,%rax)
1812f0c90: 0f 95 c0                    	setne	%al
1812f0c93: 4c 8d 83 a0 40 3a 00        	leaq	0x3a40a0(%rbx), %r8
1812f0c9a: 45 84 c9                    	testb	%r9b, %r9b
1812f0c9d: 0f 84 e8 01 00 00           	je	0x1812f0e8b <.rt5Txt+0xe8b>
1812f0ca3: 84 c0                       	testb	%al, %al
1812f0ca5: 0f 84 e0 01 00 00           	je	0x1812f0e8b <.rt5Txt+0xe8b>
1812f0cab: 49 bc 00 00 fd ff ff 7f 00 00       	movabsq	$0x7ffffffd0000, %r12 # imm = 0x7FFFFFFD0000
1812f0cb5: b8 00 00 01 00              	movl	$0x10000, %eax          # imm = 0x10000
1812f0cba: 48 39 c7                    	cmpq	%rax, %rdi
1812f0cbd: 0f 93 c1                    	setae	%cl
1812f0cc0: 4c 01 e0                    	addq	%r12, %rax
1812f0cc3: 48 39 c7                    	cmpq	%rax, %rdi
1812f0cc6: 0f 92 c0                    	setb	%al
1812f0cc9: 84 c1                       	testb	%al, %cl
1812f0ccb: 0f 84 ba 01 00 00           	je	0x1812f0e8b <.rt5Txt+0xe8b>
1812f0cd1: f0                          	lock
1812f0cd2: 48 ff 05 37 64 04 00        	incq	0x46437(%rip)           # 0x181337110
1812f0cd9: 81 bb f8 09 ca 00 30 03 00 00       	cmpl	$0x330, 0xca09f8(%rbx) # imm = 0x330
1812f0ce3: 0f 85 9a 01 00 00           	jne	0x1812f0e83 <.rt5Txt+0xe83>
1812f0ce9: 81 bb 18 8b 10 01 40 01 00 00       	cmpl	$0x140, 0x1108b18(%rbx) # imm = 0x140
1812f0cf3: 0f 85 8a 01 00 00           	jne	0x1812f0e83 <.rt5Txt+0xe83>
1812f0cf9: 81 bb 1c 8b 10 01 a0 00 00 00       	cmpl	$0xa0, 0x1108b1c(%rbx)
1812f0d03: 0f 85 7a 01 00 00           	jne	0x1812f0e83 <.rt5Txt+0xe83>
1812f0d09: 8b 8b f0 09 ca 00           	movl	0xca09f0(%rbx), %ecx
1812f0d0f: 8d 81 00 00 ff ff           	leal	-0x10000(%rcx), %eax
1812f0d15: 3d 01 00 ff ff              	cmpl	$0xffff0001, %eax       # imm = 0xFFFF0001
1812f0d1a: 0f 82 6b 01 00 00           	jb	0x1812f0e8b <.rt5Txt+0xe8b>
1812f0d20: 48 01 f9                    	addq	%rdi, %rcx
1812f0d23: 48 8d 83 00 12 01 00        	leaq	0x11200(%rbx), %rax
1812f0d2a: 4d 89 c5                    	movq	%r8, %r13
1812f0d2d: ff d0                       	callq	*%rax
1812f0d2f: 4d 89 e8                    	movq	%r13, %r8
1812f0d32: 85 c0                       	testl	%eax, %eax
1812f0d34: 0f 84 51 01 00 00           	je	0x1812f0e8b <.rt5Txt+0xe8b>
1812f0d3a: 48 8d 8f 30 03 00 00        	leaq	0x330(%rdi), %rcx
1812f0d41: 48 8d ab a0 f3 00 00        	leaq	0xf3a0(%rbx), %rbp
1812f0d48: ff d5                       	callq	*%rbp
1812f0d4a: 49 89 c7                    	movq	%rax, %r15
1812f0d4d: 48 05 00 00 ff ff           	addq	$-0x10000, %rax         # imm = 0xFFFF0000
1812f0d53: 4c 39 e0                    	cmpq	%r12, %rax
1812f0d56: 0f 83 50 01 00 00           	jae	0x1812f0eac <.rt5Txt+0xeac>
1812f0d5c: 49 8d 4f 30                 	leaq	0x30(%r15), %rcx
1812f0d60: 48 89 4c 24 40              	movq	%rcx, 0x40(%rsp)
1812f0d65: ff d5                       	callq	*%rbp
1812f0d67: 48 39 f8                    	cmpq	%rdi, %rax
1812f0d6a: 0f 85 3c 01 00 00           	jne	0x1812f0eac <.rt5Txt+0xeac>
1812f0d70: 48 89 44 24 38              	movq	%rax, 0x38(%rsp)
1812f0d75: 48 8b 8b 60 21 96 00        	movq	0x962160(%rbx), %rcx
1812f0d7c: 48 8d 81 00 00 ff ff        	leaq	-0x10000(%rcx), %rax
1812f0d83: 4c 39 e0                    	cmpq	%r12, %rax
1812f0d86: 0f 83 18 01 00 00           	jae	0x1812f0ea4 <.rt5Txt+0xea4>
1812f0d8c: 48 89 4c 24 28              	movq	%rcx, 0x28(%rsp)
1812f0d91: 48 8b 4c 24 28              	movq	0x28(%rsp), %rcx
1812f0d96: ff d5                       	callq	*%rbp
1812f0d98: 48 b9 48 89 4c 24 08 55 53 56       	movabsq	$0x56535508244c8948, %rcx # imm = 0x56535508244C8948
1812f0da2: 48 39 c8                    	cmpq	%rcx, %rax
1812f0da5: 0f 85 f9 00 00 00           	jne	0x1812f0ea4 <.rt5Txt+0xea4>
1812f0dab: 48 8b 44 24 28              	movq	0x28(%rsp), %rax
1812f0db0: 48 8d 48 08                 	leaq	0x8(%rax), %rcx
1812f0db4: ff d5                       	callq	*%rbp
1812f0db6: 48 b9 57 41 54 41 55 41 56 41       	movabsq	$0x4156415541544157, %rcx # imm = 0x4156415541544157
1812f0dc0: 48 39 c8                    	cmpq	%rcx, %rax
1812f0dc3: 0f 85 db 00 00 00           	jne	0x1812f0ea4 <.rt5Txt+0xea4>
1812f0dc9: 49 8d 8f e0 01 00 00        	leaq	0x1e0(%r15), %rcx
1812f0dd0: 48 89 4c 24 30              	movq	%rcx, 0x30(%rsp)
1812f0dd5: ff d5                       	callq	*%rbp
1812f0dd7: 48 8d 88 00 00 ff ff        	leaq	-0x10000(%rax), %rcx
1812f0dde: 4c 39 e1                    	cmpq	%r12, %rcx
1812f0de1: 0f 83 c5 00 00 00           	jae	0x1812f0eac <.rt5Txt+0xeac>
1812f0de7: 48 89 44 24 20              	movq	%rax, 0x20(%rsp)
1812f0dec: 48 8b 4c 24 20              	movq	0x20(%rsp), %rcx
1812f0df1: ff d5                       	callq	*%rbp
1812f0df3: 48 8d 88 00 00 ff ff        	leaq	-0x10000(%rax), %rcx
1812f0dfa: 4c 39 e1                    	cmpq	%r12, %rcx
1812f0dfd: 0f 83 a9 00 00 00           	jae	0x1812f0eac <.rt5Txt+0xeac>
1812f0e03: 49 89 c4                    	movq	%rax, %r12
1812f0e06: 48 8d 88 78 01 00 00        	leaq	0x178(%rax), %rcx
1812f0e0d: 48 8d 83 00 12 01 00        	leaq	0x11200(%rbx), %rax
1812f0e14: ff d0                       	callq	*%rax
1812f0e16: b9 ff fe ff ff              	movl	$0xfffffeff, %ecx       # imm = 0xFFFFFEFF
1812f0e1b: 01 c8                       	addl	%ecx, %eax
1812f0e1d: 39 c8                       	cmpl	%ecx, %eax
1812f0e1f: 0f 86 87 00 00 00           	jbe	0x1812f0eac <.rt5Txt+0xeac>
1812f0e25: 4c 89 f9                    	movq	%r15, %rcx
1812f0e28: ba 00 01 00 00              	movl	$0x100, %edx            # imm = 0x100
1812f0e2d: ff 54 24 28                 	callq	*0x28(%rsp)
1812f0e31: 31 c0                       	xorl	%eax, %eax
1812f0e33: 4c 39 f7                    	cmpq	%r14, %rdi
1812f0e36: 0f 95 c0                    	setne	%al
1812f0e39: 48 8d 0d d0 62 04 00        	leaq	0x462d0(%rip), %rcx     # 0x181337110
1812f0e40: f0                          	lock
1812f0e41: 48 ff 44 c1 08              	incq	0x8(%rcx,%rax,8)
1812f0e46: 4c 39 f7                    	cmpq	%r14, %rdi
1812f0e49: 74 7d                       	je	0x1812f0ec8 <.rt5Txt+0xec8>
1812f0e4b: 48 8d 8f 30 03 00 00        	leaq	0x330(%rdi), %rcx
1812f0e52: ff d5                       	callq	*%rbp
1812f0e54: 4c 39 f8                    	cmpq	%r15, %rax
1812f0e57: 75 7c                       	jne	0x1812f0ed5 <.rt5Txt+0xed5>
1812f0e59: 48 8b 4c 24 40              	movq	0x40(%rsp), %rcx
1812f0e5e: ff d5                       	callq	*%rbp
1812f0e60: 48 3b 44 24 38              	cmpq	0x38(%rsp), %rax
1812f0e65: 75 6e                       	jne	0x1812f0ed5 <.rt5Txt+0xed5>
1812f0e67: 48 8b 4c 24 30              	movq	0x30(%rsp), %rcx
1812f0e6c: ff d5                       	callq	*%rbp
1812f0e6e: 48 3b 44 24 20              	cmpq	0x20(%rsp), %rax
1812f0e73: 75 60                       	jne	0x1812f0ed5 <.rt5Txt+0xed5>
1812f0e75: 48 8b 4c 24 20              	movq	0x20(%rsp), %rcx
1812f0e7a: ff d5                       	callq	*%rbp
1812f0e7c: 4c 39 e0                    	cmpq	%r12, %rax
1812f0e7f: 74 2b                       	je	0x1812f0eac <.rt5Txt+0xeac>
1812f0e81: eb 52                       	jmp	0x1812f0ed5 <.rt5Txt+0xed5>
1812f0e83: f0                          	lock
1812f0e84: 48 ff 05 9d 62 04 00        	incq	0x4629d(%rip)           # 0x181337128
1812f0e8b: 48 89 f9                    	movq	%rdi, %rcx
1812f0e8e: 48 89 f2                    	movq	%rsi, %rdx
1812f0e91: 48 83 c4 48                 	addq	$0x48, %rsp
1812f0e95: 5b                          	popq	%rbx
1812f0e96: 5d                          	popq	%rbp
1812f0e97: 5f                          	popq	%rdi
1812f0e98: 5e                          	popq	%rsi
1812f0e99: 41 5c                       	popq	%r12
1812f0e9b: 41 5d                       	popq	%r13
1812f0e9d: 41 5e                       	popq	%r14
1812f0e9f: 41 5f                       	popq	%r15
1812f0ea1: 49 ff e0                    	jmpq	*%r8
1812f0ea4: f0                          	lock
1812f0ea5: 48 ff 05 7c 62 04 00        	incq	0x4627c(%rip)           # 0x181337128
1812f0eac: 48 89 f9                    	movq	%rdi, %rcx
1812f0eaf: 48 89 f2                    	movq	%rsi, %rdx
1812f0eb2: 4c 89 e8                    	movq	%r13, %rax
1812f0eb5: 48 83 c4 48                 	addq	$0x48, %rsp
1812f0eb9: 5b                          	popq	%rbx
1812f0eba: 5d                          	popq	%rbp
1812f0ebb: 5f                          	popq	%rdi
1812f0ebc: 5e                          	popq	%rsi
1812f0ebd: 41 5c                       	popq	%r12
1812f0ebf: 41 5d                       	popq	%r13
1812f0ec1: 41 5e                       	popq	%r14
1812f0ec3: 41 5f                       	popq	%r15
1812f0ec5: 48 ff e0                    	jmpq	*%rax
1812f0ec8: 48 3b bb f8 89 10 01        	cmpq	0x11089f8(%rbx), %rdi
1812f0ecf: 0f 84 76 ff ff ff           	je	0x1812f0e4b <.rt5Txt+0xe4b>
1812f0ed5: f0                          	lock
1812f0ed6: 48 ff 05 53 62 04 00        	incq	0x46253(%rip)           # 0x181337130
1812f0edd: 31 c0                       	xorl	%eax, %eax
1812f0edf: 48 83 c4 48                 	addq	$0x48, %rsp
1812f0ee3: 5b                          	popq	%rbx
1812f0ee4: 5d                          	popq	%rbp
1812f0ee5: 5f                          	popq	%rdi
1812f0ee6: 5e                          	popq	%rsi
1812f0ee7: 41 5c                       	popq	%r12
1812f0ee9: 41 5d                       	popq	%r13
1812f0eeb: 41 5e                       	popq	%r14
1812f0eed: 41 5f                       	popq	%r15
1812f0eef: c3                          	retq
1812f0ef0: 41 57                       	pushq	%r15
1812f0ef2: 41 56                       	pushq	%r14
1812f0ef4: 41 54                       	pushq	%r12
1812f0ef6: 56                          	pushq	%rsi
1812f0ef7: 57                          	pushq	%rdi
1812f0ef8: 53                          	pushq	%rbx
1812f0ef9: 48 81 ec 98 00 00 00        	subq	$0x98, %rsp
1812f0f00: 44 0f 29 94 24 80 00 00 00  	movaps	%xmm10, 0x80(%rsp)
1812f0f09: 44 0f 29 4c 24 70           	movaps	%xmm9, 0x70(%rsp)
1812f0f0f: 44 0f 29 44 24 60           	movaps	%xmm8, 0x60(%rsp)
1812f0f15: 0f 29 7c 24 50              	movaps	%xmm7, 0x50(%rsp)
1812f0f1a: 0f 29 74 24 40              	movaps	%xmm6, 0x40(%rsp)
1812f0f1f: 48 89 d7                    	movq	%rdx, %rdi
1812f0f22: 48 89 ce                    	movq	%rcx, %rsi
1812f0f25: 48 8b 81 50 0a ca 00        	movq	0xca0a50(%rcx), %rax
1812f0f2c: 48 8b 98 f8 14 00 00        	movq	0x14f8(%rax), %rbx
1812f0f33: f3 0f 10 b3 18 01 00 00     	movss	0x118(%rbx), %xmm6
1812f0f3b: f3 44 0f 10 83 1c 01 00 00  	movss	0x11c(%rbx), %xmm8
1812f0f44: f3 44 0f 10 8b 80 02 00 00  	movss	0x280(%rbx), %xmm9
1812f0f4d: eb 0f                       	jmp	0x1812f0f5e <.rt5Txt+0xf5e>
1812f0f4f: 90                          	nop
1812f0f50: 90                          	nop
1812f0f51: 90                          	nop
1812f0f52: 90                          	nop
1812f0f53: 90                          	nop
1812f0f54: 90                          	nop
1812f0f55: 90                          	nop
1812f0f56: 90                          	nop
1812f0f57: 90                          	nop
1812f0f58: 90                          	nop
1812f0f59: 90                          	nop
1812f0f5a: 90                          	nop
1812f0f5b: 90                          	nop
1812f0f5c: 90                          	nop
1812f0f5d: 90                          	nop
1812f0f5e: 31 c0                       	xorl	%eax, %eax
1812f0f60: 4c 8d 35 d9 60 04 00        	leaq	0x460d9(%rip), %r14     # 0x181337040
1812f0f67: 8a 0c 07                    	movb	(%rdi,%rax), %cl
1812f0f6a: 42 88 0c 30                 	movb	%cl, (%rax,%r14)
1812f0f6e: 48 ff c0                    	incq	%rax
1812f0f71: 48 3d 80 00 00 00           	cmpq	$0x80, %rax
1812f0f77: 75 ee                       	jne	0x1812f0f67 <.rt5Txt+0xf67>
1812f0f79: eb 39                       	jmp	0x1812f0fb4 <.rt5Txt+0xfb4>
1812f0f7b: 90                          	nop
1812f0f7c: 90                          	nop
1812f0f7d: 90                          	nop
1812f0f7e: 90                          	nop
1812f0f7f: 90                          	nop
1812f0f80: 90                          	nop
1812f0f81: 90                          	nop
1812f0f82: 90                          	nop
1812f0f83: 90                          	nop
1812f0f84: 90                          	nop
1812f0f85: 90                          	nop
1812f0f86: 90                          	nop
1812f0f87: 90                          	nop
1812f0f88: 90                          	nop
1812f0f89: 90                          	nop
1812f0f8a: 90                          	nop
1812f0f8b: 90                          	nop
1812f0f8c: 90                          	nop
1812f0f8d: 90                          	nop
1812f0f8e: 90                          	nop
1812f0f8f: 90                          	nop
1812f0f90: 90                          	nop
1812f0f91: 90                          	nop
1812f0f92: 90                          	nop
1812f0f93: 90                          	nop
1812f0f94: 90                          	nop
1812f0f95: 90                          	nop
1812f0f96: 90                          	nop
1812f0f97: 90                          	nop
1812f0f98: 90                          	nop
1812f0f99: 90                          	nop
1812f0f9a: 90                          	nop
1812f0f9b: 90                          	nop
1812f0f9c: 90                          	nop
1812f0f9d: 90                          	nop
1812f0f9e: 90                          	nop
1812f0f9f: 90                          	nop
1812f0fa0: 90                          	nop
1812f0fa1: 90                          	nop
1812f0fa2: 90                          	nop
1812f0fa3: 90                          	nop
1812f0fa4: 90                          	nop
1812f0fa5: 90                          	nop
1812f0fa6: 90                          	nop
1812f0fa7: 90                          	nop
1812f0fa8: 90                          	nop
1812f0fa9: 90                          	nop
1812f0faa: 90                          	nop
1812f0fab: 90                          	nop
1812f0fac: 90                          	nop
1812f0fad: 90                          	nop
1812f0fae: 90                          	nop
1812f0faf: 90                          	nop
1812f0fb0: 90                          	nop
1812f0fb1: 90                          	nop
1812f0fb2: 90                          	nop
1812f0fb3: 90                          	nop
1812f0fb4: 41 0f 28 f9                 	movaps	%xmm9, %xmm7
1812f0fb8: f3 0f 5c fe                 	subss	%xmm6, %xmm7
1812f0fbc: f3 0f 5c 3d b8 b9 5b ff     	subss	-0xa44648(%rip), %xmm7  # 0x1808ac97c
1812f0fc4: f3 0f 5c 3d 84 b7 5b ff     	subss	-0xa4487c(%rip), %xmm7  # 0x1808ac750
1812f0fcc: f3 0f 5f 3d a8 10 00 00     	maxss	0x10a8(%rip), %xmm7     # 0x1812f207c
1812f0fd4: 90                          	nop
1812f0fd5: c6 05 e3 60 04 00 00        	movb	$0x0, 0x460e3(%rip)     # 0x1813370bf
1812f0fdc: 48 8d 86 e0 89 3e 00        	leaq	0x3e89e0(%rsi), %rax
1812f0fe3: 48 8d 0d 7c 46 02 00        	leaq	0x2467c(%rip), %rcx     # 0x181315666
1812f0fea: ff d0                       	callq	*%rax
1812f0fec: 48 b8 00 00 c0 40 00 00 40 40       	movabsq	$0x4040000040c00000, %rax # imm = 0x4040000040C00000
1812f0ff6: 48 8d 54 24 38              	leaq	0x38(%rsp), %rdx
1812f0ffb: 48 89 02                    	movq	%rax, (%rdx)
1812f0ffe: 48 8d 86 a0 89 3d 00        	leaq	0x3d89a0(%rsi), %rax
1812f1005: b9 0b 00 00 00              	movl	$0xb, %ecx
1812f100a: ff d0                       	callq	*%rax
1812f100c: 48 8d 86 00 c0 1c 01        	leaq	0x11cc000(%rsi), %rax
1812f1013: f3 0f 11 7c 24 20           	movss	%xmm7, 0x20(%rsp)
1812f1019: c7 44 24 28 00 00 00 00     	movl	$0x0, 0x28(%rsp)
1812f1021: 48 8d 15 53 46 02 00        	leaq	0x24653(%rip), %rdx     # 0x18131567b
1812f1028: 45 31 ff                    	xorl	%r15d, %r15d
1812f102b: 31 c9                       	xorl	%ecx, %ecx
1812f102d: 45 31 c0                    	xorl	%r8d, %r8d
1812f1030: 45 31 c9                    	xorl	%r9d, %r9d
1812f1033: ff d0                       	callq	*%rax
1812f1035: 48 8d 86 40 8a 3d 00        	leaq	0x3d8a40(%rsi), %rax
1812f103c: b9 01 00 00 00              	movl	$0x1, %ecx
1812f1041: ff d0                       	callq	*%rax
1812f1043: 43 8a 04 37                 	movb	(%r15,%r14), %al
1812f1047: 42 88 04 3f                 	movb	%al, (%rdi,%r15)
1812f104b: 49 ff c7                    	incq	%r15
1812f104e: 49 81 ff 80 00 00 00        	cmpq	$0x80, %r15
1812f1055: 75 ec                       	jne	0x1812f1043 <.rt5Txt+0x1043>
1812f1057: f3 0f 10 bb 1c 01 00 00     	movss	0x11c(%rbx), %xmm7
1812f105f: 41 0f 28 c1                 	movaps	%xmm9, %xmm0
1812f1063: f3 0f 5c 05 11 b9 5b ff     	subss	-0xa446ef(%rip), %xmm0  # 0x1808ac97c
1812f106b: 90                          	nop
1812f106c: 90                          	nop
1812f106d: 90                          	nop
1812f106e: 90                          	nop
1812f106f: 90                          	nop
1812f1070: 90                          	nop
1812f1071: 48 8b 86 50 0a ca 00        	movq	0xca0a50(%rsi), %rax
1812f1078: 48 8b 80 f8 14 00 00        	movq	0x14f8(%rax), %rax
1812f107f: f3 0f 11 80 18 01 00 00     	movss	%xmm0, 0x118(%rax)
1812f1087: f3 44 0f 11 80 1c 01 00 00  	movss	%xmm8, 0x11c(%rax)
1812f1090: c6 80 59 01 00 00 01        	movb	$0x1, 0x159(%rax)
1812f1097: 48 8d 86 f0 87 32 00        	leaq	0x3287f0(%rsi), %rax
1812f109e: 48 8d 15 ca 46 02 00        	leaq	0x246ca(%rip), %rdx     # 0x18131576f
1812f10a5: 80 3d 14 60 04 00 00        	cmpb	$0x0, 0x46014(%rip)     # 0x1813370c0
1812f10ac: 48 8d 0d c8 46 02 00        	leaq	0x246c8(%rip), %rcx     # 0x18131577b
1812f10b3: 48 0f 45 ca                 	cmovneq	%rdx, %rcx
1812f10b7: 8b 96 38 0f 96 00           	movl	0x960f38(%rsi), %edx
1812f10bd: 89 54 24 20                 	movl	%edx, 0x20(%rsp)
1812f10c1: c6 44 24 28 00              	movb	$0x0, 0x28(%rsp)
1812f10c6: 48 8d 15 ba 46 02 00        	leaq	0x246ba(%rip), %rdx     # 0x181315787
1812f10cd: 4c 8d 05 bc 45 02 00        	leaq	0x245bc(%rip), %r8      # 0x181315690
1812f10d4: 45 31 c9                    	xorl	%r9d, %r9d
1812f10d7: ff d0                       	callq	*%rax
1812f10d9: 84 c0                       	testb	%al, %al
1812f10db: 74 07                       	je	0x1812f10e4 <.rt5Txt+0x10e4>
1812f10dd: 80 35 dc 5f 04 00 01        	xorb	$0x1, 0x45fdc(%rip)     # 0x1813370c0
1812f10e4: 48 8d 86 00 8b 3e 00        	leaq	0x3e8b00(%rsi), %rax
1812f10eb: ff d0                       	callq	*%rax
1812f10ed: 48 8d 86 0d 11 20 01        	leaq	0x120110d(%rsi), %rax
1812f10f4: ff d0                       	callq	*%rax
1812f10f6: 89 c7                       	movl	%eax, %edi
1812f10f8: 8d 47 fe                    	leal	-0x2(%rdi), %eax
1812f10fb: 3d fe 01 00 00              	cmpl	$0x1fe, %eax            # imm = 0x1FE
1812f1100: 0f 87 bf 00 00 00           	ja	0x1812f11c5 <.rt5Txt+0x11c5>
1812f1106: 4c 8d a6 14 11 20 01        	leaq	0x1201114(%rsi), %r12
1812f110d: 45 31 ff                    	xorl	%r15d, %r15d
1812f1110: 31 c9                       	xorl	%ecx, %ecx
1812f1112: 41 ff d4                    	callq	*%r12
1812f1115: 49 89 c6                    	movq	%rax, %r14
1812f1118: 8d 5f ff                    	leal	-0x1(%rdi), %ebx
1812f111b: 89 d9                       	movl	%ebx, %ecx
1812f111d: 41 ff d4                    	callq	*%r12
1812f1120: 43 0f b6 14 3e              	movzbl	(%r14,%r15), %edx
1812f1125: 8d 4a bf                    	leal	-0x41(%rdx), %ecx
1812f1128: 44 8d 42 20                 	leal	0x20(%rdx), %r8d
1812f112c: 80 f9 1a                    	cmpb	$0x1a, %cl
1812f112f: 41 0f b6 c8                 	movzbl	%r8b, %ecx
1812f1133: 0f 43 ca                    	cmovael	%edx, %ecx
1812f1136: 46 0f b6 04 38              	movzbl	(%rax,%r15), %r8d
1812f113b: 41 8d 50 bf                 	leal	-0x41(%r8), %edx
1812f113f: 45 8d 48 20                 	leal	0x20(%r8), %r9d
1812f1143: 80 fa 1a                    	cmpb	$0x1a, %dl
1812f1146: 41 0f b6 d1                 	movzbl	%r9b, %edx
1812f114a: 41 0f 43 d0                 	cmovael	%r8d, %edx
1812f114e: 84 c9                       	testb	%cl, %cl
1812f1150: 74 14                       	je	0x1812f1166 <.rt5Txt+0x1166>
1812f1152: 38 d1                       	cmpb	%dl, %cl
1812f1154: 75 10                       	jne	0x1812f1166 <.rt5Txt+0x1166>
1812f1156: 49 ff c7                    	incq	%r15
1812f1159: 49 81 ff 80 00 00 00        	cmpq	$0x80, %r15
1812f1160: 75 be                       	jne	0x1812f1120 <.rt5Txt+0x1120>
1812f1162: 31 c0                       	xorl	%eax, %eax
1812f1164: eb 08                       	jmp	0x1812f116e <.rt5Txt+0x116e>
1812f1166: 0f b6 d2                    	movzbl	%dl, %edx
1812f1169: 0f b6 c1                    	movzbl	%cl, %eax
1812f116c: 29 d0                       	subl	%edx, %eax
1812f116e: 31 c9                       	xorl	%ecx, %ecx
1812f1170: 31 d2                       	xorl	%edx, %edx
1812f1172: 85 c0                       	testl	%eax, %eax
1812f1174: 0f 99 c1                    	setns	%cl
1812f1177: 0f 9e c2                    	setle	%dl
1812f117a: 80 3d 3f 5f 04 00 00        	cmpb	$0x0, 0x45f3f(%rip)     # 0x1813370c0
1812f1181: 0f 45 d1                    	cmovnel	%ecx, %edx
1812f1184: 84 d2                       	testb	%dl, %dl
1812f1186: 75 3d                       	jne	0x1812f11c5 <.rt5Txt+0x11c5>
1812f1188: d1 ef                       	shrl	%edi
1812f118a: 74 39                       	je	0x1812f11c5 <.rt5Txt+0x11c5>
1812f118c: 45 31 f6                    	xorl	%r14d, %r14d
1812f118f: 44 89 f1                    	movl	%r14d, %ecx
1812f1192: 41 ff d4                    	callq	*%r12
1812f1195: 49 89 c7                    	movq	%rax, %r15
1812f1198: 89 d9                       	movl	%ebx, %ecx
1812f119a: 44 29 f1                    	subl	%r14d, %ecx
1812f119d: 41 ff d4                    	callq	*%r12
1812f11a0: 31 c9                       	xorl	%ecx, %ecx
1812f11a2: 41 8a 14 0f                 	movb	(%r15,%rcx), %dl
1812f11a6: 44 8a 04 08                 	movb	(%rax,%rcx), %r8b
1812f11aa: 45 88 04 0f                 	movb	%r8b, (%r15,%rcx)
1812f11ae: 88 14 08                    	movb	%dl, (%rax,%rcx)
1812f11b1: 48 ff c1                    	incq	%rcx
1812f11b4: 48 81 f9 80 00 00 00        	cmpq	$0x80, %rcx
1812f11bb: 75 e5                       	jne	0x1812f11a2 <.rt5Txt+0x11a2>
1812f11bd: 41 ff c6                    	incl	%r14d
1812f11c0: 41 39 fe                    	cmpl	%edi, %r14d
1812f11c3: 75 ca                       	jne	0x1812f118f <.rt5Txt+0x118f>
1812f11c5: 48 8b 86 50 0a ca 00        	movq	0xca0a50(%rsi), %rax
1812f11cc: 48 8b 80 f8 14 00 00        	movq	0x14f8(%rax), %rax
1812f11d3: f3 0f 11 b0 18 01 00 00     	movss	%xmm6, 0x118(%rax)
1812f11db: f3 0f 11 b8 1c 01 00 00     	movss	%xmm7, 0x11c(%rax)
1812f11e3: c6 80 59 01 00 00 01        	movb	$0x1, 0x159(%rax)
1812f11ea: 0f 28 74 24 40              	movaps	0x40(%rsp), %xmm6
1812f11ef: 0f 28 7c 24 50              	movaps	0x50(%rsp), %xmm7
1812f11f4: 44 0f 28 44 24 60           	movaps	0x60(%rsp), %xmm8
1812f11fa: 44 0f 28 4c 24 70           	movaps	0x70(%rsp), %xmm9
1812f1200: 44 0f 28 94 24 80 00 00 00  	movaps	0x80(%rsp), %xmm10
1812f1209: 48 81 c4 98 00 00 00        	addq	$0x98, %rsp
1812f1210: 5b                          	popq	%rbx
1812f1211: 5f                          	popq	%rdi
1812f1212: 5e                          	popq	%rsi
1812f1213: 41 5c                       	popq	%r12
1812f1215: 41 5e                       	popq	%r14
1812f1217: 41 5f                       	popq	%r15
1812f1219: c3                          	retq
1812f121a: 48 83 ec 38                 	subq	$0x38, %rsp
1812f121e: 44 8b 54 24 60              	movl	0x60(%rsp), %r10d
1812f1223: 41 81 fa 00 00 00 01        	cmpl	$0x1000000, %r10d       # imm = 0x1000000
1812f122a: 72 69                       	jb	0x1812f1295 <.rt5Txt+0x1295>
1812f122c: 48 89 c8                    	movq	%rcx, %rax
1812f122f: f3 41 0f 10 41 04           	movss	0x4(%r9), %xmm0
1812f1235: f3 41 0f 5c 40 04           	subss	0x4(%r8), %xmm0
1812f123b: f3 0f 10 0d 41 0e 00 00     	movss	0xe41(%rip), %xmm1      # 0x1812f2084
1812f1243: f3 0f 59 c8                 	mulss	%xmm0, %xmm1
1812f1247: 0f 57 d2                    	xorps	%xmm2, %xmm2
1812f124a: f3 0f c2 d0 01              	cmpltss	%xmm0, %xmm2
1812f124f: f3 0f c2 05 30 0e 00 00 01  	cmpltss	0xe30(%rip), %xmm0      # 0x1812f2088
1812f1258: 0f 54 c8                    	andps	%xmm0, %xmm1
1812f125b: f3 0f 10 1d 29 0e 00 00     	movss	0xe29(%rip), %xmm3      # 0x1812f208c
1812f1263: 0f 55 c3                    	andnps	%xmm3, %xmm0
1812f1266: 0f 56 c1                    	orps	%xmm1, %xmm0
1812f1269: 0f 54 c2                    	andps	%xmm2, %xmm0
1812f126c: 0f 55 d3                    	andnps	%xmm3, %xmm2
1812f126f: 0f 56 d0                    	orps	%xmm0, %xmm2
1812f1272: 48 05 90 e5 3f 00           	addq	$0x3fe590, %rax         # imm = 0x3FE590
1812f1278: f3 0f 11 54 24 20           	movss	%xmm2, 0x20(%rsp)
1812f127e: c7 44 24 28 f0 00 00 00     	movl	$0xf0, 0x28(%rsp)
1812f1286: 48 89 d1                    	movq	%rdx, %rcx
1812f1289: 4c 89 c2                    	movq	%r8, %rdx
1812f128c: 4d 89 c8                    	movq	%r9, %r8
1812f128f: 45 89 d1                    	movl	%r10d, %r9d
1812f1292: ff d0                       	callq	*%rax
1812f1294: 90                          	nop
1812f1295: 48 83 c4 38                 	addq	$0x38, %rsp
1812f1299: c3                          	retq
