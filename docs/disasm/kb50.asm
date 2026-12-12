
D:\Desktop\cs\test.dll:	file format coff-x86-64

Disassembly of section .kb50:

0000000181339000 <.kb50>:
181339000: 41 57                       	pushq	%r15
181339002: 41 56                       	pushq	%r14
181339004: 41 55                       	pushq	%r13
181339006: 41 54                       	pushq	%r12
181339008: 56                          	pushq	%rsi
181339009: 57                          	pushq	%rdi
18133900a: 55                          	pushq	%rbp
18133900b: 53                          	pushq	%rbx
18133900c: 48 83 ec 48                 	subq	$0x48, %rsp
181339010: 4d 89 ca                    	movq	%r9, %r10
181339013: 44 89 c6                    	movl	%r8d, %esi
181339016: 49 89 d7                    	movq	%rdx, %r15
181339019: 49 89 cb                    	movq	%rcx, %r11
18133901c: 8a 99 90 a1 91 00           	movb	0x91a190(%rcx), %bl
181339022: 84 db                       	testb	%bl, %bl
181339024: 40 0f 95 c7                 	setne	%dil
181339028: 48 39 15 d1 2f 00 00        	cmpq	%rdx, 0x2fd1(%rip)      # 0x18133c000
18133902f: 74 47                       	je	0x181339078 <.kb50+0x78>
181339031: 48 8d 05 d8 30 00 00        	leaq	0x30d8(%rip), %rax      # 0x18133c110
181339038: 31 c9                       	xorl	%ecx, %ecx
18133903a: 48 8d 15 cf 2f 00 00        	leaq	0x2fcf(%rip), %rdx      # 0x18133c010
181339041: 45 31 c0                    	xorl	%r8d, %r8d
181339044: 4c 8d 0d c5 38 00 00        	leaq	0x38c5(%rip), %r9       # 0x18133c910
18133904b: 44 88 04 11                 	movb	%r8b, (%rcx,%rdx)
18133904f: 48 c7 00 00 00 00 00        	movq	$0x0, (%rax)
181339056: 46 88 04 09                 	movb	%r8b, (%rcx,%r9)
18133905a: 48 ff c1                    	incq	%rcx
18133905d: 48 83 c0 08                 	addq	$0x8, %rax
181339061: 48 81 f9 00 01 00 00        	cmpq	$0x100, %rcx            # imm = 0x100
181339068: 75 e1                       	jne	0x18133904b <.kb50+0x4b>
18133906a: 4c 89 3d 8f 2f 00 00        	movq	%r15, 0x2f8f(%rip)      # 0x18133c000
181339071: c6 05 90 2f 00 00 00        	movb	$0x0, 0x2f90(%rip)      # 0x18133c008
181339078: 4c 8b 84 24 b0 00 00 00     	movq	0xb0(%rsp), %r8
181339080: 80 3d 82 2f 00 00 00        	cmpb	$0x0, 0x2f82(%rip)      # 0x18133c009
181339087: 0f 85 97 01 00 00           	jne	0x181339224 <.kb50+0x224>
18133908d: 84 db                       	testb	%bl, %bl
18133908f: 0f 84 f1 00 00 00           	je	0x181339186 <.kb50+0x186>
181339095: 80 3d 6c 2f 00 00 00        	cmpb	$0x0, 0x2f6c(%rip)      # 0x18133c008
18133909c: 0f 85 e4 00 00 00           	jne	0x181339186 <.kb50+0x186>
1813390a2: 40 88 7c 24 32              	movb	%dil, 0x32(%rsp)
1813390a7: 88 5c 24 33                 	movb	%bl, 0x33(%rsp)
1813390ab: 89 74 24 34                 	movl	%esi, 0x34(%rsp)
1813390af: 4c 89 54 24 40              	movq	%r10, 0x40(%rsp)
1813390b4: b0 01                       	movb	$0x1, %al
1813390b6: 88 05 4c 2f 00 00           	movb	%al, 0x2f4c(%rip)       # 0x18133c008
1813390bc: 88 05 47 2f 00 00           	movb	%al, 0x2f47(%rip)       # 0x18133c009
1813390c2: 4d 8b a3 58 1e cd 00        	movq	0xcd1e58(%r11), %r12
1813390c9: 4c 89 5c 24 38              	movq	%r11, 0x38(%rsp)
1813390ce: 4d 8b b3 a0 b6 56 00        	movq	0x56b6a0(%r11), %r14
1813390d5: 4d 85 e4                    	testq	%r12, %r12
1813390d8: 0f 95 c0                    	setne	%al
1813390db: 4d 85 f6                    	testq	%r14, %r14
1813390de: 0f 95 c3                    	setne	%bl
1813390e1: 20 c3                       	andb	%al, %bl
1813390e3: 48 8d 35 26 30 00 00        	leaq	0x3026(%rip), %rsi      # 0x18133c110
1813390ea: 45 31 ed                    	xorl	%r13d, %r13d
1813390ed: 48 8d 2d 1c 2f 00 00        	leaq	0x2f1c(%rip), %rbp      # 0x18133c010
1813390f4: 48 8d 3d 15 38 00 00        	leaq	0x3815(%rip), %rdi      # 0x18133c910
1813390fb: 41 80 7c 2d 00 00           	cmpb	$0x0, (%r13,%rbp)
181339101: 74 46                       	je	0x181339149 <.kb50+0x149>
181339103: 48 8b 06                    	movq	(%rsi), %rax
181339106: 41 8a 4c 3d 00              	movb	(%r13,%rdi), %cl
18133910b: 41 c6 44 2d 00 00           	movb	$0x0, (%r13,%rbp)
181339111: 84 db                       	testb	%bl, %bl
181339113: 74 34                       	je	0x181339149 <.kb50+0x149>
181339115: 31 d2                       	xorl	%edx, %edx
181339117: 84 c9                       	testb	%cl, %cl
181339119: 0f 95 c2                    	setne	%dl
18133911c: 44 8d 04 95 01 01 00 00     	leal	0x101(,%rdx,4), %r8d
181339124: 25 00 00 ff 21              	andl	$0x21ff0000, %eax       # imm = 0x21FF0000
181339129: b9 01 00 00 c0              	movl	$0xc0000001, %ecx       # imm = 0xC0000001
18133912e: 48 09 c8                    	orq	%rcx, %rax
181339131: 48 89 44 24 20              	movq	%rax, 0x20(%rsp)
181339136: 4c 89 e1                    	movq	%r12, %rcx
181339139: 4c 89 fa                    	movq	%r15, %rdx
18133913c: 4d 89 e9                    	movq	%r13, %r9
18133913f: 41 ff d6                    	callq	*%r14
181339142: 48 ff 05 cf 38 00 00        	incq	0x38cf(%rip)            # 0x18133ca18
181339149: 49 ff c5                    	incq	%r13
18133914c: 48 83 c6 08                 	addq	$0x8, %rsi
181339150: 49 81 fd 00 01 00 00        	cmpq	$0x100, %r13            # imm = 0x100
181339157: 75 a2                       	jne	0x1813390fb <.kb50+0xfb>
181339159: c6 05 a9 2e 00 00 00        	movb	$0x0, 0x2ea9(%rip)      # 0x18133c009
181339160: 48 ff 05 a9 38 00 00        	incq	0x38a9(%rip)            # 0x18133ca10
181339167: 4c 8b 54 24 40              	movq	0x40(%rsp), %r10
18133916c: 4c 8b 5c 24 38              	movq	0x38(%rsp), %r11
181339171: 8b 74 24 34                 	movl	0x34(%rsp), %esi
181339175: 4c 8b 84 24 b0 00 00 00     	movq	0xb0(%rsp), %r8
18133917d: 8a 5c 24 33                 	movb	0x33(%rsp), %bl
181339181: 40 8a 7c 24 32              	movb	0x32(%rsp), %dil
181339186: 40 88 3d 7b 2e 00 00        	movb	%dil, 0x2e7b(%rip)      # 0x18133c008
18133918d: 83 fe 08                    	cmpl	$0x8, %esi
181339190: 74 10                       	je	0x1813391a2 <.kb50+0x1a2>
181339192: 83 fe 1c                    	cmpl	$0x1c, %esi
181339195: 0f 95 c0                    	setne	%al
181339198: 4d 85 d2                    	testq	%r10, %r10
18133919b: 0f 95 c1                    	setne	%cl
18133919e: 08 c1                       	orb	%al, %cl
1813391a0: 75 38                       	jne	0x1813391da <.kb50+0x1da>
1813391a2: 48 8d 05 67 2f 00 00        	leaq	0x2f67(%rip), %rax      # 0x18133c110
1813391a9: 31 c9                       	xorl	%ecx, %ecx
1813391ab: 48 8d 15 5e 2e 00 00        	leaq	0x2e5e(%rip), %rdx      # 0x18133c010
1813391b2: 31 ff                       	xorl	%edi, %edi
1813391b4: 4c 8d 0d 55 37 00 00        	leaq	0x3755(%rip), %r9       # 0x18133c910
1813391bb: 40 88 3c 11                 	movb	%dil, (%rcx,%rdx)
1813391bf: 48 c7 00 00 00 00 00        	movq	$0x0, (%rax)
1813391c6: 42 88 3c 09                 	movb	%dil, (%rcx,%r9)
1813391ca: 48 ff c1                    	incq	%rcx
1813391cd: 48 83 c0 08                 	addq	$0x8, %rax
1813391d1: 48 81 f9 00 01 00 00        	cmpq	$0x100, %rcx            # imm = 0x100
1813391d8: 75 e1                       	jne	0x1813391bb <.kb50+0x1bb>
1813391da: 84 db                       	testb	%bl, %bl
1813391dc: 0f 95 c0                    	setne	%al
1813391df: 49 81 fa 00 01 00 00        	cmpq	$0x100, %r10            # imm = 0x100
1813391e6: 0f 93 c1                    	setae	%cl
1813391e9: 08 c1                       	orb	%al, %cl
1813391eb: 75 37                       	jne	0x181339224 <.kb50+0x224>
1813391ed: 89 f0                       	movl	%esi, %eax
1813391ef: 83 c8 04                    	orl	$0x4, %eax
1813391f2: 3d 04 01 00 00              	cmpl	$0x104, %eax            # imm = 0x104
1813391f7: 75 52                       	jne	0x18133924b <.kb50+0x24b>
1813391f9: 81 fe 04 01 00 00           	cmpl	$0x104, %esi            # imm = 0x104
1813391ff: 0f 94 c0                    	sete	%al
181339202: 48 8d 0d 07 2e 00 00        	leaq	0x2e07(%rip), %rcx      # 0x18133c010
181339209: 41 c6 04 0a 01              	movb	$0x1, (%r10,%rcx)
18133920e: 48 8d 0d fb 2e 00 00        	leaq	0x2efb(%rip), %rcx      # 0x18133c110
181339215: 4e 89 04 d1                 	movq	%r8, (%rcx,%r10,8)
181339219: 48 8d 0d f0 36 00 00        	leaq	0x36f0(%rip), %rcx      # 0x18133c910
181339220: 42 88 04 11                 	movb	%al, (%rcx,%r10)
181339224: 49 81 c3 a0 e6 1b 01        	addq	$0x11be6a0, %r11        # imm = 0x11BE6A0
18133922b: 89 f1                       	movl	%esi, %ecx
18133922d: 4c 89 d2                    	movq	%r10, %rdx
181339230: 41 ff d3                    	callq	*%r11
181339233: 48 ff 05 e6 37 00 00        	incq	0x37e6(%rip)            # 0x18133ca20
18133923a: 48 83 c4 48                 	addq	$0x48, %rsp
18133923e: 5b                          	popq	%rbx
18133923f: 5d                          	popq	%rbp
181339240: 5f                          	popq	%rdi
181339241: 5e                          	popq	%rsi
181339242: 41 5c                       	popq	%r12
181339244: 41 5d                       	popq	%r13
181339246: 41 5e                       	popq	%r14
181339248: 41 5f                       	popq	%r15
18133924a: c3                          	retq
18133924b: 89 f0                       	movl	%esi, %eax
18133924d: 83 e0 fb                    	andl	$-0x5, %eax
181339250: 3d 01 01 00 00              	cmpl	$0x101, %eax            # imm = 0x101
181339255: 75 cd                       	jne	0x181339224 <.kb50+0x224>
181339257: 48 8d 0d b2 2d 00 00        	leaq	0x2db2(%rip), %rcx      # 0x18133c010
18133925e: 31 c0                       	xorl	%eax, %eax
181339260: eb be                       	jmp	0x181339220 <.kb50+0x220>
