
D:\Desktop\cs\test.dll:	file format coff-x86-64

Disassembly of section .luaTxt:

00000001811ff000 <.luaTxt>:
1811ff000: 48 89 c8                    	movq	%rcx, %rax
1811ff003: 4d 85 c0                    	testq	%r8, %r8
1811ff006: 74 12                       	je	0x1811ff01a <.luaTxt+0x1a>
1811ff008: 31 c9                       	xorl	%ecx, %ecx
1811ff00a: 44 8a 0c 0a                 	movb	(%rdx,%rcx), %r9b
1811ff00e: 44 88 0c 08                 	movb	%r9b, (%rax,%rcx)
1811ff012: 48 ff c1                    	incq	%rcx
1811ff015: 49 39 c8                    	cmpq	%rcx, %r8
1811ff018: 75 f0                       	jne	0x1811ff00a <.luaTxt+0xa>
1811ff01a: c3                          	retq
1811ff01b: 48 89 c8                    	movq	%rcx, %rax
1811ff01e: 4d 85 c0                    	testq	%r8, %r8
1811ff021: 74 0d                       	je	0x1811ff030 <.luaTxt+0x30>
1811ff023: 31 c9                       	xorl	%ecx, %ecx
1811ff025: 88 14 08                    	movb	%dl, (%rax,%rcx)
1811ff028: 48 ff c1                    	incq	%rcx
1811ff02b: 49 39 c8                    	cmpq	%rcx, %r8
1811ff02e: 75 f5                       	jne	0x1811ff025 <.luaTxt+0x25>
1811ff030: c3                          	retq
1811ff031: 56                          	pushq	%rsi
1811ff032: 53                          	pushq	%rbx
1811ff033: 48 83 ec 38                 	subq	$0x38, %rsp
1811ff037: 31 d2                       	xorl	%edx, %edx
1811ff039: 80 3c 11 00                 	cmpb	$0x0, (%rcx,%rdx)
1811ff03d: 74 13                       	je	0x1811ff052 <.luaTxt+0x52>
1811ff03f: 48 ff c2                    	incq	%rdx
1811ff042: 48 81 fa 80 00 00 00        	cmpq	$0x80, %rdx
1811ff049: 75 ee                       	jne	0x1811ff039 <.luaTxt+0x39>
1811ff04b: 31 c0                       	xorl	%eax, %eax
1811ff04d: e9 28 02 00 00              	jmp	0x1811ff27a <.luaTxt+0x27a>
1811ff052: 4c 8d 42 80                 	leaq	-0x80(%rdx), %r8
1811ff056: 31 c0                       	xorl	%eax, %eax
1811ff058: 49 83 f8 81                 	cmpq	$-0x7f, %r8
1811ff05c: 0f 82 18 02 00 00           	jb	0x1811ff27a <.luaTxt+0x27a>
1811ff062: 44 0f b6 09                 	movzbl	(%rcx), %r9d
1811ff066: 41 83 f9 20                 	cmpl	$0x20, %r9d
1811ff06a: 0f 84 0a 02 00 00           	je	0x1811ff27a <.luaTxt+0x27a>
1811ff070: 41 83 f9 2e                 	cmpl	$0x2e, %r9d
1811ff074: 0f 84 00 02 00 00           	je	0x1811ff27a <.luaTxt+0x27a>
1811ff07a: 44 0f b6 44 11 ff           	movzbl	-0x1(%rcx,%rdx), %r8d
1811ff080: 41 83 f8 20                 	cmpl	$0x20, %r8d
1811ff084: 0f 84 f0 01 00 00           	je	0x1811ff27a <.luaTxt+0x27a>
1811ff08a: 41 83 f8 2e                 	cmpl	$0x2e, %r8d
1811ff08e: 0f 84 e6 01 00 00           	je	0x1811ff27a <.luaTxt+0x27a>
1811ff094: c6 44 24 34 00              	movb	$0x0, 0x34(%rsp)
1811ff099: c7 44 24 30 00 00 00 00     	movl	$0x0, 0x30(%rsp)
1811ff0a1: 45 84 c9                    	testb	%r9b, %r9b
1811ff0a4: 0f 84 78 01 00 00           	je	0x1811ff222 <.luaTxt+0x222>
1811ff0aa: 45 31 c0                    	xorl	%r8d, %r8d
1811ff0ad: 41 80 f9 2e                 	cmpb	$0x2e, %r9b
1811ff0b1: 74 2e                       	je	0x1811ff0e1 <.luaTxt+0xe1>
1811ff0b3: 49 83 f8 03                 	cmpq	$0x3, %r8
1811ff0b7: 77 28                       	ja	0x1811ff0e1 <.luaTxt+0xe1>
1811ff0b9: 41 8d 41 bf                 	leal	-0x41(%r9), %eax
1811ff0bd: 45 8d 51 20                 	leal	0x20(%r9), %r10d
1811ff0c1: 3c 1a                       	cmpb	$0x1a, %al
1811ff0c3: 41 0f b6 c1                 	movzbl	%r9b, %eax
1811ff0c7: 45 0f b6 ca                 	movzbl	%r10b, %r9d
1811ff0cb: 44 0f 43 c8                 	cmovael	%eax, %r9d
1811ff0cf: 46 88 4c 04 30              	movb	%r9b, 0x30(%rsp,%r8)
1811ff0d4: 46 8a 4c 01 01              	movb	0x1(%rcx,%r8), %r9b
1811ff0d9: 49 ff c0                    	incq	%r8
1811ff0dc: 45 84 c9                    	testb	%r9b, %r9b
1811ff0df: 75 cc                       	jne	0x1811ff0ad <.luaTxt+0xad>
1811ff0e1: 44 8a 4c 24 30              	movb	0x30(%rsp), %r9b
1811ff0e6: 31 c0                       	xorl	%eax, %eax
1811ff0e8: 45 84 c9                    	testb	%r9b, %r9b
1811ff0eb: 74 4e                       	je	0x1811ff13b <.luaTxt+0x13b>
1811ff0ed: 45 31 d2                    	xorl	%r10d, %r10d
1811ff0f0: 4c 8d 1d 51 40 00 00        	leaq	0x4051(%rip), %r11      # 0x181203148
1811ff0f7: 44 89 cb                    	movl	%r9d, %ebx
1811ff0fa: 43 3a 1c 1a                 	cmpb	(%r10,%r11), %bl
1811ff0fe: 75 17                       	jne	0x1811ff117 <.luaTxt+0x117>
1811ff100: 42 8a 5c 14 31              	movb	0x31(%rsp,%r10), %bl
1811ff105: 49 ff c2                    	incq	%r10
1811ff108: 84 db                       	testb	%bl, %bl
1811ff10a: 75 ee                       	jne	0x1811ff0fa <.luaTxt+0xfa>
1811ff10c: 43 80 3c 1a 00              	cmpb	$0x0, (%r10,%r11)
1811ff111: 0f 84 34 ff ff ff           	je	0x1811ff04b <.luaTxt+0x4b>
1811ff117: 4c 8d 15 2e 40 00 00        	leaq	0x402e(%rip), %r10      # 0x18120314c
1811ff11e: 48 8d 74 24 31              	leaq	0x31(%rsp), %rsi
1811ff123: 45 89 cb                    	movl	%r9d, %r11d
1811ff126: 45 3a 1a                    	cmpb	(%r10), %r11b
1811ff129: 75 1a                       	jne	0x1811ff145 <.luaTxt+0x145>
1811ff12b: 49 ff c2                    	incq	%r10
1811ff12e: 44 8a 1e                    	movb	(%rsi), %r11b
1811ff131: 48 ff c6                    	incq	%rsi
1811ff134: 45 84 db                    	testb	%r11b, %r11b
1811ff137: 75 ed                       	jne	0x1811ff126 <.luaTxt+0x126>
1811ff139: eb 07                       	jmp	0x1811ff142 <.luaTxt+0x142>
1811ff13b: 4c 8d 15 0a 40 00 00        	leaq	0x400a(%rip), %r10      # 0x18120314c
1811ff142: 45 31 db                    	xorl	%r11d, %r11d
1811ff145: 45 3a 1a                    	cmpb	(%r10), %r11b
1811ff148: 0f 84 2c 01 00 00           	je	0x1811ff27a <.luaTxt+0x27a>
1811ff14e: 31 c0                       	xorl	%eax, %eax
1811ff150: 45 84 c9                    	testb	%r9b, %r9b
1811ff153: 74 4e                       	je	0x1811ff1a3 <.luaTxt+0x1a3>
1811ff155: 45 31 d2                    	xorl	%r10d, %r10d
1811ff158: 4c 8d 1d f1 3f 00 00        	leaq	0x3ff1(%rip), %r11      # 0x181203150
1811ff15f: 44 89 cb                    	movl	%r9d, %ebx
1811ff162: 43 3a 1c 1a                 	cmpb	(%r10,%r11), %bl
1811ff166: 75 17                       	jne	0x1811ff17f <.luaTxt+0x17f>
1811ff168: 42 8a 5c 14 31              	movb	0x31(%rsp,%r10), %bl
1811ff16d: 49 ff c2                    	incq	%r10
1811ff170: 84 db                       	testb	%bl, %bl
1811ff172: 75 ee                       	jne	0x1811ff162 <.luaTxt+0x162>
1811ff174: 43 80 3c 1a 00              	cmpb	$0x0, (%r10,%r11)
1811ff179: 0f 84 cc fe ff ff           	je	0x1811ff04b <.luaTxt+0x4b>
1811ff17f: 4c 8d 15 ce 3f 00 00        	leaq	0x3fce(%rip), %r10      # 0x181203154
1811ff186: 48 8d 74 24 31              	leaq	0x31(%rsp), %rsi
1811ff18b: 45 89 cb                    	movl	%r9d, %r11d
1811ff18e: 45 3a 1a                    	cmpb	(%r10), %r11b
1811ff191: 75 1a                       	jne	0x1811ff1ad <.luaTxt+0x1ad>
1811ff193: 49 ff c2                    	incq	%r10
1811ff196: 44 8a 1e                    	movb	(%rsi), %r11b
1811ff199: 48 ff c6                    	incq	%rsi
1811ff19c: 45 84 db                    	testb	%r11b, %r11b
1811ff19f: 75 ed                       	jne	0x1811ff18e <.luaTxt+0x18e>
1811ff1a1: eb 07                       	jmp	0x1811ff1aa <.luaTxt+0x1aa>
1811ff1a3: 4c 8d 15 aa 3f 00 00        	leaq	0x3faa(%rip), %r10      # 0x181203154
1811ff1aa: 45 31 db                    	xorl	%r11d, %r11d
1811ff1ad: 45 3a 1a                    	cmpb	(%r10), %r11b
1811ff1b0: 0f 84 c4 00 00 00           	je	0x1811ff27a <.luaTxt+0x27a>
1811ff1b6: 41 83 f8 04                 	cmpl	$0x4, %r8d
1811ff1ba: 75 61                       	jne	0x1811ff21d <.luaTxt+0x21d>
1811ff1bc: 45 89 cb                    	movl	%r9d, %r11d
1811ff1bf: 41 80 f3 63                 	xorb	$0x63, %r11b
1811ff1c3: 44 8a 44 24 31              	movb	0x31(%rsp), %r8b
1811ff1c8: 44 8a 54 24 32              	movb	0x32(%rsp), %r10b
1811ff1cd: 44 89 c3                    	movl	%r8d, %ebx
1811ff1d0: 80 f3 6f                    	xorb	$0x6f, %bl
1811ff1d3: 44 08 db                    	orb	%r11b, %bl
1811ff1d6: 45 89 d3                    	movl	%r10d, %r11d
1811ff1d9: 41 80 f3 6d                 	xorb	$0x6d, %r11b
1811ff1dd: 41 08 db                    	orb	%bl, %r11b
1811ff1e0: 75 0d                       	jne	0x1811ff1ef <.luaTxt+0x1ef>
1811ff1e2: 44 8a 44 24 33              	movb	0x33(%rsp), %r8b
1811ff1e7: 41 80 f8 31                 	cmpb	$0x31, %r8b
1811ff1eb: 7d 2a                       	jge	0x1811ff217 <.luaTxt+0x217>
1811ff1ed: eb 2e                       	jmp	0x1811ff21d <.luaTxt+0x21d>
1811ff1ef: 41 80 f1 6c                 	xorb	$0x6c, %r9b
1811ff1f3: 41 80 f0 70                 	xorb	$0x70, %r8b
1811ff1f7: 45 08 c8                    	orb	%r9b, %r8b
1811ff1fa: 41 80 f2 74                 	xorb	$0x74, %r10b
1811ff1fe: 45 08 c2                    	orb	%r8b, %r10b
1811ff201: 41 0f 94 c1                 	sete	%r9b
1811ff205: 44 8a 44 24 33              	movb	0x33(%rsp), %r8b
1811ff20a: 41 80 f8 31                 	cmpb	$0x31, %r8b
1811ff20e: 41 0f 9d c2                 	setge	%r10b
1811ff212: 45 84 d1                    	testb	%r10b, %r9b
1811ff215: 74 06                       	je	0x1811ff21d <.luaTxt+0x21d>
1811ff217: 41 80 f8 3a                 	cmpb	$0x3a, %r8b
1811ff21b: 72 5d                       	jb	0x1811ff27a <.luaTxt+0x27a>
1811ff21d: 48 85 d2                    	testq	%rdx, %rdx
1811ff220: 74 41                       	je	0x1811ff263 <.luaTxt+0x263>
1811ff222: 31 c0                       	xorl	%eax, %eax
1811ff224: 49 b8 01 21 00 35 00 00 00 04       	movabsq	$0x400000035002101, %r8 # imm = 0x400000035002101
1811ff22e: 45 31 c9                    	xorl	%r9d, %r9d
1811ff231: 46 8a 14 09                 	movb	(%rcx,%r9), %r10b
1811ff235: 41 80 fa 20                 	cmpb	$0x20, %r10b
1811ff239: 72 3f                       	jb	0x1811ff27a <.luaTxt+0x27a>
1811ff23b: 45 0f b6 d2                 	movzbl	%r10b, %r10d
1811ff23f: 45 8d 5a de                 	leal	-0x22(%r10), %r11d
1811ff243: 41 83 fb 3a                 	cmpl	$0x3a, %r11d
1811ff247: 77 06                       	ja	0x1811ff24f <.luaTxt+0x24f>
1811ff249: 4d 0f a3 d8                 	btq	%r11, %r8
1811ff24d: 72 2b                       	jb	0x1811ff27a <.luaTxt+0x27a>
1811ff24f: 41 83 fa 7c                 	cmpl	$0x7c, %r10d
1811ff253: 74 25                       	je	0x1811ff27a <.luaTxt+0x27a>
1811ff255: 41 83 fa 7f                 	cmpl	$0x7f, %r10d
1811ff259: 74 1f                       	je	0x1811ff27a <.luaTxt+0x27a>
1811ff25b: 49 ff c1                    	incq	%r9
1811ff25e: 4c 39 ca                    	cmpq	%r9, %rdx
1811ff261: 75 ce                       	jne	0x1811ff231 <.luaTxt+0x231>
1811ff263: 48 c7 44 24 20 00 00 00 00  	movq	$0x0, 0x20(%rsp)
1811ff26c: 45 31 c0                    	xorl	%r8d, %r8d
1811ff26f: 45 31 c9                    	xorl	%r9d, %r9d
1811ff272: e8 0a 00 00 00              	callq	0x1811ff281 <.luaTxt+0x281>
1811ff277: 0f b6 c0                    	movzbl	%al, %eax
1811ff27a: 48 83 c4 38                 	addq	$0x38, %rsp
1811ff27e: 5b                          	popq	%rbx
1811ff27f: 5e                          	popq	%rsi
1811ff280: c3                          	retq
1811ff281: 41 56                       	pushq	%r14
1811ff283: 56                          	pushq	%rsi
1811ff284: 57                          	pushq	%rdi
1811ff285: 55                          	pushq	%rbp
1811ff286: 53                          	pushq	%rbx
1811ff287: 48 85 d2                    	testq	%rdx, %rdx
1811ff28a: 0f 84 47 01 00 00           	je	0x1811ff3d7 <.luaTxt+0x3d7>
1811ff290: 45 31 db                    	xorl	%r11d, %r11d
1811ff293: 45 31 d2                    	xorl	%r10d, %r10d
1811ff296: 42 0f b6 34 19              	movzbl	(%rcx,%r11), %esi
1811ff29b: 40 84 f6                    	testb	%sil, %sil
1811ff29e: 0f 88 87 00 00 00           	js	0x1811ff32b <.luaTxt+0x32b>
1811ff2a4: 49 ff c3                    	incq	%r11
1811ff2a7: 31 ff                       	xorl	%edi, %edi
1811ff2a9: 31 c0                       	xorl	%eax, %eax
1811ff2ab: 40 84 ff                    	testb	%dil, %dil
1811ff2ae: 0f 85 41 01 00 00           	jne	0x1811ff3f5 <.luaTxt+0x3f5>
1811ff2b4: 81 fe ff ff 10 00           	cmpl	$0x10ffff, %esi         # imm = 0x10FFFF
1811ff2ba: 0f 87 35 01 00 00           	ja	0x1811ff3f5 <.luaTxt+0x3f5>
1811ff2c0: 31 c0                       	xorl	%eax, %eax
1811ff2c2: 85 f6                       	testl	%esi, %esi
1811ff2c4: 0f 84 2b 01 00 00           	je	0x1811ff3f5 <.luaTxt+0x3f5>
1811ff2ca: 89 f7                       	movl	%esi, %edi
1811ff2cc: 81 e7 00 f8 1f 00           	andl	$0x1ff800, %edi         # imm = 0x1FF800
1811ff2d2: 81 ff 00 d8 00 00           	cmpl	$0xd800, %edi           # imm = 0xD800
1811ff2d8: 0f 84 17 01 00 00           	je	0x1811ff3f5 <.luaTxt+0x3f5>
1811ff2de: 4d 85 c0                    	testq	%r8, %r8
1811ff2e1: 74 65                       	je	0x1811ff348 <.luaTxt+0x348>
1811ff2e3: 81 fe 00 00 01 00           	cmpl	$0x10000, %esi          # imm = 0x10000
1811ff2e9: 4c 89 d0                    	movq	%r10, %rax
1811ff2ec: 48 83 d8 ff                 	sbbq	$-0x1, %rax
1811ff2f0: 48 ff c0                    	incq	%rax
1811ff2f3: 4c 39 c8                    	cmpq	%r9, %rax
1811ff2f6: 0f 83 d7 00 00 00           	jae	0x1811ff3d3 <.luaTxt+0x3d3>
1811ff2fc: 81 fe 00 00 01 00           	cmpl	$0x10000, %esi          # imm = 0x10000
1811ff302: 72 3c                       	jb	0x1811ff340 <.luaTxt+0x340>
1811ff304: 89 f0                       	movl	%esi, %eax
1811ff306: c1 e8 0a                    	shrl	$0xa, %eax
1811ff309: 05 c0 d7 ff ff              	addl	$0xffffd7c0, %eax       # imm = 0xFFFFD7C0
1811ff30e: 66 43 89 04 50              	movw	%ax, (%r8,%r10,2)
1811ff313: 81 e6 ff 03 00 00           	andl	$0x3ff, %esi            # imm = 0x3FF
1811ff319: 81 ce 00 dc 00 00           	orl	$0xdc00, %esi           # imm = 0xDC00
1811ff31f: 66 43 89 74 50 02           	movw	%si, 0x2(%r8,%r10,2)
1811ff325: 49 83 c2 02                 	addq	$0x2, %r10
1811ff329: eb 1d                       	jmp	0x1811ff348 <.luaTxt+0x348>
1811ff32b: 8d 46 3e                    	leal	0x3e(%rsi), %eax
1811ff32e: 3c 1e                       	cmpb	$0x1e, %al
1811ff330: 73 24                       	jae	0x1811ff356 <.luaTxt+0x356>
1811ff332: 31 c0                       	xorl	%eax, %eax
1811ff334: bf 80 00 00 00              	movl	$0x80, %edi
1811ff339: bb 1f 00 00 00              	movl	$0x1f, %ebx
1811ff33e: eb 45                       	jmp	0x1811ff385 <.luaTxt+0x385>
1811ff340: 66 43 89 34 50              	movw	%si, (%r8,%r10,2)
1811ff345: 49 ff c2                    	incq	%r10
1811ff348: 49 39 d3                    	cmpq	%rdx, %r11
1811ff34b: 0f 82 45 ff ff ff           	jb	0x1811ff296 <.luaTxt+0x296>
1811ff351: e9 84 00 00 00              	jmp	0x1811ff3da <.luaTxt+0x3da>
1811ff356: 89 f0                       	movl	%esi, %eax
1811ff358: 24 f0                       	andb	$-0x10, %al
1811ff35a: 3c e0                       	cmpb	$-0x20, %al
1811ff35c: 75 11                       	jne	0x1811ff36f <.luaTxt+0x36f>
1811ff35e: b8 01 00 00 00              	movl	$0x1, %eax
1811ff363: bf 00 08 00 00              	movl	$0x800, %edi            # imm = 0x800
1811ff368: bb 0f 00 00 00              	movl	$0xf, %ebx
1811ff36d: eb 16                       	jmp	0x1811ff385 <.luaTxt+0x385>
1811ff36f: 8d 46 10                    	leal	0x10(%rsi), %eax
1811ff372: 3c 05                       	cmpb	$0x5, %al
1811ff374: 73 5d                       	jae	0x1811ff3d3 <.luaTxt+0x3d3>
1811ff376: b8 02 00 00 00              	movl	$0x2, %eax
1811ff37b: bf 00 00 01 00              	movl	$0x10000, %edi          # imm = 0x10000
1811ff380: bb 07 00 00 00              	movl	$0x7, %ebx
1811ff385: 21 de                       	andl	%ebx, %esi
1811ff387: 89 c3                       	movl	%eax, %ebx
1811ff389: 4c 01 db                    	addq	%r11, %rbx
1811ff38c: 48 83 c3 02                 	addq	$0x2, %rbx
1811ff390: ff c0                       	incl	%eax
1811ff392: 49 ff c3                    	incq	%r11
1811ff395: 49 39 d3                    	cmpq	%rdx, %r11
1811ff398: 73 39                       	jae	0x1811ff3d3 <.luaTxt+0x3d3>
1811ff39a: 42 0f b6 2c 19              	movzbl	(%rcx,%r11), %ebp
1811ff39f: 41 89 ee                    	movl	%ebp, %r14d
1811ff3a2: 41 83 e6 c0                 	andl	$-0x40, %r14d
1811ff3a6: 41 81 fe 80 00 00 00        	cmpl	$0x80, %r14d
1811ff3ad: 75 24                       	jne	0x1811ff3d3 <.luaTxt+0x3d3>
1811ff3af: 41 89 f6                    	movl	%esi, %r14d
1811ff3b2: 41 c1 e6 06                 	shll	$0x6, %r14d
1811ff3b6: 83 e5 3f                    	andl	$0x3f, %ebp
1811ff3b9: 89 ee                       	movl	%ebp, %esi
1811ff3bb: 44 09 f6                    	orl	%r14d, %esi
1811ff3be: 49 ff c3                    	incq	%r11
1811ff3c1: ff c8                       	decl	%eax
1811ff3c3: 75 d0                       	jne	0x1811ff395 <.luaTxt+0x395>
1811ff3c5: 39 fe                       	cmpl	%edi, %esi
1811ff3c7: 40 0f 92 c7                 	setb	%dil
1811ff3cb: 49 89 db                    	movq	%rbx, %r11
1811ff3ce: e9 d6 fe ff ff              	jmp	0x1811ff2a9 <.luaTxt+0x2a9>
1811ff3d3: 31 c0                       	xorl	%eax, %eax
1811ff3d5: eb 1e                       	jmp	0x1811ff3f5 <.luaTxt+0x3f5>
1811ff3d7: 45 31 d2                    	xorl	%r10d, %r10d
1811ff3da: 48 8b 4c 24 50              	movq	0x50(%rsp), %rcx
1811ff3df: 4d 85 c0                    	testq	%r8, %r8
1811ff3e2: 74 07                       	je	0x1811ff3eb <.luaTxt+0x3eb>
1811ff3e4: 66 43 c7 04 50 00 00        	movw	$0x0, (%r8,%r10,2)
1811ff3eb: b0 01                       	movb	$0x1, %al
1811ff3ed: 48 85 c9                    	testq	%rcx, %rcx
1811ff3f0: 74 03                       	je	0x1811ff3f5 <.luaTxt+0x3f5>
1811ff3f2: 4c 89 11                    	movq	%r10, (%rcx)
1811ff3f5: 5b                          	popq	%rbx
1811ff3f6: 5d                          	popq	%rbp
1811ff3f7: 5f                          	popq	%rdi
1811ff3f8: 5e                          	popq	%rsi
1811ff3f9: 41 5e                       	popq	%r14
1811ff3fb: c3                          	retq
1811ff3fc: 48 8d 05 fd 5b 00 00        	leaq	0x5bfd(%rip), %rax      # 0x181205000
1811ff403: c3                          	retq
1811ff404: 48 83 ec 28                 	subq	$0x28, %rsp
1811ff408: 48 89 d0                    	movq	%rdx, %rax
1811ff40b: 48 89 0d ee 5b 00 00        	movq	%rcx, 0x5bee(%rip)      # 0x181205000
1811ff412: 45 85 c0                    	testl	%r8d, %r8d
1811ff415: 0f 95 c2                    	setne	%dl
1811ff418: 48 89 c1                    	movq	%rax, %rcx
1811ff41b: e8 08 00 00 00              	callq	0x1811ff428 <.luaTxt+0x428>
1811ff420: 0f b6 c0                    	movzbl	%al, %eax
1811ff423: 48 83 c4 28                 	addq	$0x28, %rsp
1811ff427: c3                          	retq
1811ff428: 41 57                       	pushq	%r15
1811ff42a: 41 56                       	pushq	%r14
1811ff42c: 41 54                       	pushq	%r12
1811ff42e: 56                          	pushq	%rsi
1811ff42f: 57                          	pushq	%rdi
1811ff430: 55                          	pushq	%rbp
1811ff431: 53                          	pushq	%rbx
1811ff432: 48 81 ec b0 04 00 00        	subq	$0x4b0, %rsp            # imm = 0x4B0
1811ff439: 89 d3                       	movl	%edx, %ebx
1811ff43b: 48 89 ca                    	movq	%rcx, %rdx
1811ff43e: 48 8d 4c 24 30              	leaq	0x30(%rsp), %rcx
1811ff443: e8 09 09 00 00              	callq	0x1811ffd51 <.luaTxt+0xd51>
1811ff448: 84 c0                       	testb	%al, %al
1811ff44a: 74 7d                       	je	0x1811ff4c9 <.luaTxt+0x4c9>
1811ff44c: c7 44 24 2c 00 00 00 00     	movl	$0x0, 0x2c(%rsp)
1811ff454: 84 db                       	testb	%bl, %bl
1811ff456: 0f 84 9e 00 00 00           	je	0x1811ff4fa <.luaTxt+0x4fa>
1811ff45c: 31 c0                       	xorl	%eax, %eax
1811ff45e: 48 8d 0d bd 42 00 00        	leaq	0x42bd(%rip), %rcx      # 0x181203722
1811ff465: 48 8d 15 94 5b 00 00        	leaq	0x5b94(%rip), %rdx      # 0x181205000
1811ff46c: 44 8a 04 08                 	movb	(%rax,%rcx), %r8b
1811ff470: 44 88 84 10 24 02 00 00     	movb	%r8b, 0x224(%rax,%rdx)
1811ff478: 48 ff c0                    	incq	%rax
1811ff47b: 48 83 f8 2e                 	cmpq	$0x2e, %rax
1811ff47f: 75 eb                       	jne	0x1811ff46c <.luaTxt+0x46c>
1811ff481: c6 05 ca 5d 00 00 00        	movb	$0x0, 0x5dca(%rip)      # 0x181205252
1811ff488: 48 c7 05 85 5d 00 00 00 00 00 00    	movq	$0x0, 0x5d85(%rip) # 0x181205218
1811ff493: c7 05 83 5d 00 00 00 00 00 00       	movl	$0x0, 0x5d83(%rip) # 0x181205220
1811ff49d: 48 8d 05 ad 42 00 00        	leaq	0x42ad(%rip), %rax      # 0x181203751
1811ff4a4: 31 ed                       	xorl	%ebp, %ebp
1811ff4a6: 45 31 c0                    	xorl	%r8d, %r8d
1811ff4a9: 42 80 7c 04 30 00           	cmpb	$0x0, 0x30(%rsp,%r8)
1811ff4af: 0f 84 90 01 00 00           	je	0x1811ff645 <.luaTxt+0x645>
1811ff4b5: 49 ff c0                    	incq	%r8
1811ff4b8: 49 83 f8 7f                 	cmpq	$0x7f, %r8
1811ff4bc: 75 eb                       	jne	0x1811ff4a9 <.luaTxt+0x4a9>
1811ff4be: 41 b8 7f 00 00 00           	movl	$0x7f, %r8d
1811ff4c4: e9 85 01 00 00              	jmp	0x1811ff64e <.luaTxt+0x64e>
1811ff4c9: 31 c0                       	xorl	%eax, %eax
1811ff4cb: 48 8d 0d cf 41 00 00        	leaq	0x41cf(%rip), %rcx      # 0x1812036a1
1811ff4d2: 48 8d 15 27 5b 00 00        	leaq	0x5b27(%rip), %rdx      # 0x181205000
1811ff4d9: 44 8a 04 08                 	movb	(%rax,%rcx), %r8b
1811ff4dd: 44 88 84 10 14 01 00 00     	movb	%r8b, 0x114(%rax,%rdx)
1811ff4e5: 48 ff c0                    	incq	%rax
1811ff4e8: 48 83 f8 14                 	cmpq	$0x14, %rax
1811ff4ec: 75 eb                       	jne	0x1811ff4d9 <.luaTxt+0x4d9>
1811ff4ee: c6 05 33 5c 00 00 00        	movb	$0x0, 0x5c33(%rip)      # 0x181205128
1811ff4f5: e9 44 01 00 00              	jmp	0x1811ff63e <.luaTxt+0x63e>
1811ff4fa: 48 8d 8c 24 b0 00 00 00     	leaq	0xb0(%rsp), %rcx
1811ff502: 48 8d 54 24 30              	leaq	0x30(%rsp), %rdx
1811ff507: e8 2d 09 00 00              	callq	0x1811ffe39 <.luaTxt+0xe39>
1811ff50c: 84 c0                       	testb	%al, %al
1811ff50e: 0f 84 fe 00 00 00           	je	0x1811ff612 <.luaTxt+0x612>
1811ff514: 48 8d 8c 24 b0 00 00 00     	leaq	0xb0(%rsp), %rcx
1811ff51c: 48 8d 54 24 2c              	leaq	0x2c(%rsp), %rdx
1811ff521: e8 af 09 00 00              	callq	0x1811ffed5 <.luaTxt+0xed5>
1811ff526: 84 c0                       	testb	%al, %al
1811ff528: 0f 84 e4 00 00 00           	je	0x1811ff612 <.luaTxt+0x612>
1811ff52e: 44 8b 7c 24 2c              	movl	0x2c(%rsp), %r15d
1811ff533: 49 83 ff 03                 	cmpq	$0x3, %r15
1811ff537: 0f 93 c0                    	setae	%al
1811ff53a: 8a 0d e5 5c 04 00           	movb	0x45ce5(%rip), %cl      # 0x181245225
1811ff540: 4c 8d 35 b9 5a 00 00        	leaq	0x5ab9(%rip), %r14      # 0x181205000
1811ff547: 80 f1 ef                    	xorb	$-0x11, %cl
1811ff54a: 8a 15 d6 5c 04 00           	movb	0x45cd6(%rip), %dl      # 0x181245226
1811ff550: 80 f2 bb                    	xorb	$-0x45, %dl
1811ff553: 08 ca                       	orb	%cl, %dl
1811ff555: 8a 0d cc 5c 04 00           	movb	0x45ccc(%rip), %cl      # 0x181245227
1811ff55b: 80 f1 bf                    	xorb	$-0x41, %cl
1811ff55e: 08 d1                       	orb	%dl, %cl
1811ff560: 40 0f 94 c5                 	sete	%bpl
1811ff564: 40 20 c5                    	andb	%al, %bpl
1811ff567: 40 0f b6 c5                 	movzbl	%bpl, %eax
1811ff56b: 44 8d 24 40                 	leal	(%rax,%rax,2), %r12d
1811ff56f: 4b 8d 3c 34                 	leaq	(%r12,%r14), %rdi
1811ff573: 48 81 c7 25 02 04 00        	addq	$0x40225, %rdi          # imm = 0x40225
1811ff57a: 44 89 fe                    	movl	%r15d, %esi
1811ff57d: 44 29 e6                    	subl	%r12d, %esi
1811ff580: 48 c7 44 24 20 00 00 00 00  	movq	$0x0, 0x20(%rsp)
1811ff589: 48 89 f9                    	movq	%rdi, %rcx
1811ff58c: 48 89 f2                    	movq	%rsi, %rdx
1811ff58f: 45 31 c0                    	xorl	%r8d, %r8d
1811ff592: 45 31 c9                    	xorl	%r9d, %r9d
1811ff595: e8 e7 fc ff ff              	callq	0x1811ff281 <.luaTxt+0x281>
1811ff59a: 84 c0                       	testb	%al, %al
1811ff59c: 0f 84 5e 01 00 00           	je	0x1811ff700 <.luaTxt+0x700>
1811ff5a2: 48 b8 25 23 22 84 e4 9c f2 cb       	movabsq	$-0x340d631b7bdddcdb, %rax # imm = 0xCBF29CE484222325
1811ff5ac: 45 85 ff                    	testl	%r15d, %r15d
1811ff5af: 74 24                       	je	0x1811ff5d5 <.luaTxt+0x5d5>
1811ff5b1: 31 c9                       	xorl	%ecx, %ecx
1811ff5b3: 48 ba b3 01 00 00 00 01 00 00       	movabsq	$0x100000001b3, %rdx # imm = 0x100000001B3
1811ff5bd: 46 0f b6 84 31 25 02 04 00  	movzbl	0x40225(%rcx,%r14), %r8d
1811ff5c6: 4c 31 c0                    	xorq	%r8, %rax
1811ff5c9: 48 0f af c2                 	imulq	%rdx, %rax
1811ff5cd: 48 ff c1                    	incq	%rcx
1811ff5d0: 49 39 cf                    	cmpq	%rcx, %r15
1811ff5d3: 75 e8                       	jne	0x1811ff5bd <.luaTxt+0x5bd>
1811ff5d5: 48 89 05 3c 5c 00 00        	movq	%rax, 0x5c3c(%rip)      # 0x181205218
1811ff5dc: 44 89 3d 3d 5c 00 00        	movl	%r15d, 0x5c3d(%rip)     # 0x181205220
1811ff5e3: 45 39 e7                    	cmpl	%r12d, %r15d
1811ff5e6: 74 15                       	je	0x1811ff5fd <.luaTxt+0x5fd>
1811ff5e8: 31 c0                       	xorl	%eax, %eax
1811ff5ea: 8a 0c 07                    	movb	(%rdi,%rax), %cl
1811ff5ed: 42 88 8c 30 24 02 00 00     	movb	%cl, 0x224(%rax,%r14)
1811ff5f5: 48 ff c0                    	incq	%rax
1811ff5f8: 48 39 c6                    	cmpq	%rax, %rsi
1811ff5fb: 75 ed                       	jne	0x1811ff5ea <.luaTxt+0x5ea>
1811ff5fd: 42 c6 84 36 24 02 00 00 00  	movb	$0x0, 0x224(%rsi,%r14)
1811ff606: 48 8d 05 71 41 00 00        	leaq	0x4171(%rip), %rax      # 0x18120377e
1811ff60d: e9 94 fe ff ff              	jmp	0x1811ff4a6 <.luaTxt+0x4a6>
1811ff612: 31 c0                       	xorl	%eax, %eax
1811ff614: 48 8d 0d 9b 40 00 00        	leaq	0x409b(%rip), %rcx      # 0x1812036b6
1811ff61b: 48 8d 15 de 59 00 00        	leaq	0x59de(%rip), %rdx      # 0x181205000
1811ff622: 44 8a 04 08                 	movb	(%rax,%rcx), %r8b
1811ff626: 44 88 84 10 14 01 00 00     	movb	%r8b, 0x114(%rax,%rdx)
1811ff62e: 48 ff c0                    	incq	%rax
1811ff631: 48 83 f8 2c                 	cmpq	$0x2c, %rax
1811ff635: 75 eb                       	jne	0x1811ff622 <.luaTxt+0x622>
1811ff637: c6 05 02 5b 00 00 00        	movb	$0x0, 0x5b02(%rip)      # 0x181205140
1811ff63e: 31 c0                       	xorl	%eax, %eax
1811ff640: e9 9d 00 00 00              	jmp	0x1811ff6e2 <.luaTxt+0x6e2>
1811ff645: 4d 85 c0                    	testq	%r8, %r8
1811ff648: 0f 84 a6 00 00 00           	je	0x1811ff6f4 <.luaTxt+0x6f4>
1811ff64e: 31 c9                       	xorl	%ecx, %ecx
1811ff650: 48 8d 15 a9 59 00 00        	leaq	0x59a9(%rip), %rdx      # 0x181205000
1811ff657: 44 8a 4c 0c 30              	movb	0x30(%rsp,%rcx), %r9b
1811ff65c: 44 88 4c 11 14              	movb	%r9b, 0x14(%rcx,%rdx)
1811ff661: 48 ff c1                    	incq	%rcx
1811ff664: 49 39 c8                    	cmpq	%rcx, %r8
1811ff667: 75 ee                       	jne	0x1811ff657 <.luaTxt+0x657>
1811ff669: 48 8d 0d 90 59 00 00        	leaq	0x5990(%rip), %rcx      # 0x181205000
1811ff670: 31 d2                       	xorl	%edx, %edx
1811ff672: 41 88 54 08 14              	movb	%dl, 0x14(%r8,%rcx)
1811ff677: 40 88 2d 8e 59 00 00        	movb	%bpl, 0x598e(%rip)      # 0x18120500c
1811ff67e: 88 1d 87 59 00 00           	movb	%bl, 0x5987(%rip)       # 0x18120500b
1811ff684: 88 1d 80 59 00 00           	movb	%bl, 0x5980(%rip)       # 0x18120500a
1811ff68a: 66 c7 05 75 59 00 00 01 01  	movw	$0x101, 0x5975(%rip)    # imm = 0x101
                                                                        # 0x181205008
1811ff693: 88 15 74 59 00 00           	movb	%dl, 0x5974(%rip)       # 0x18120500d
1811ff699: c7 05 6d 59 00 00 00 00 00 00       	movl	$0x0, 0x596d(%rip) # 0x181205010
1811ff6a3: 80 3c 10 00                 	cmpb	$0x0, (%rax,%rdx)
1811ff6a7: 74 13                       	je	0x1811ff6bc <.luaTxt+0x6bc>
1811ff6a9: 48 ff c2                    	incq	%rdx
1811ff6ac: 48 81 fa ff 00 00 00        	cmpq	$0xff, %rdx
1811ff6b3: 75 ee                       	jne	0x1811ff6a3 <.luaTxt+0x6a3>
1811ff6b5: ba ff 00 00 00              	movl	$0xff, %edx
1811ff6ba: eb 05                       	jmp	0x1811ff6c1 <.luaTxt+0x6c1>
1811ff6bc: 48 85 d2                    	testq	%rdx, %rdx
1811ff6bf: 74 3b                       	je	0x1811ff6fc <.luaTxt+0x6fc>
1811ff6c1: 45 31 c0                    	xorl	%r8d, %r8d
1811ff6c4: 46 8a 0c 00                 	movb	(%rax,%r8), %r9b
1811ff6c8: 45 88 8c 08 14 01 00 00     	movb	%r9b, 0x114(%r8,%rcx)
1811ff6d0: 49 ff c0                    	incq	%r8
1811ff6d3: 4c 39 c2                    	cmpq	%r8, %rdx
1811ff6d6: 75 ec                       	jne	0x1811ff6c4 <.luaTxt+0x6c4>
1811ff6d8: c6 84 0a 14 01 00 00 00     	movb	$0x0, 0x114(%rdx,%rcx)
1811ff6e0: b0 01                       	movb	$0x1, %al
1811ff6e2: 48 81 c4 b0 04 00 00        	addq	$0x4b0, %rsp            # imm = 0x4B0
1811ff6e9: 5b                          	popq	%rbx
1811ff6ea: 5d                          	popq	%rbp
1811ff6eb: 5f                          	popq	%rdi
1811ff6ec: 5e                          	popq	%rsi
1811ff6ed: 41 5c                       	popq	%r12
1811ff6ef: 41 5e                       	popq	%r14
1811ff6f1: 41 5f                       	popq	%r15
1811ff6f3: c3                          	retq
1811ff6f4: 45 31 c0                    	xorl	%r8d, %r8d
1811ff6f7: e9 6d ff ff ff              	jmp	0x1811ff669 <.luaTxt+0x669>
1811ff6fc: 31 d2                       	xorl	%edx, %edx
1811ff6fe: eb d8                       	jmp	0x1811ff6d8 <.luaTxt+0x6d8>
1811ff700: 31 c0                       	xorl	%eax, %eax
1811ff702: 48 8d 0d da 3f 00 00        	leaq	0x3fda(%rip), %rcx      # 0x1812036e3
1811ff709: 8a 14 08                    	movb	(%rax,%rcx), %dl
1811ff70c: 42 88 94 30 14 01 00 00     	movb	%dl, 0x114(%rax,%r14)
1811ff714: 48 ff c0                    	incq	%rax
1811ff717: 48 83 f8 3e                 	cmpq	$0x3e, %rax
1811ff71b: 75 ec                       	jne	0x1811ff709 <.luaTxt+0x709>
1811ff71d: c6 05 2e 5a 00 00 00        	movb	$0x0, 0x5a2e(%rip)      # 0x181205152
1811ff724: e9 15 ff ff ff              	jmp	0x1811ff63e <.luaTxt+0x63e>
1811ff729: 41 57                       	pushq	%r15
1811ff72b: 41 56                       	pushq	%r14
1811ff72d: 41 55                       	pushq	%r13
1811ff72f: 41 54                       	pushq	%r12
1811ff731: 56                          	pushq	%rsi
1811ff732: 57                          	pushq	%rdi
1811ff733: 55                          	pushq	%rbp
1811ff734: 53                          	pushq	%rbx
1811ff735: 48 81 ec 58 09 00 00        	subq	$0x958, %rsp            # imm = 0x958
1811ff73c: 89 d7                       	movl	%edx, %edi
1811ff73e: 48 89 ce                    	movq	%rcx, %rsi
1811ff741: 48 89 0d b8 58 00 00        	movq	%rcx, 0x58b8(%rip)      # 0x181205000
1811ff748: 48 8d 15 c5 58 00 00        	leaq	0x58c5(%rip), %rdx      # 0x181205014
1811ff74f: 48 8d 4c 24 70              	leaq	0x70(%rsp), %rcx
1811ff754: e8 f8 05 00 00              	callq	0x1811ffd51 <.luaTxt+0xd51>
1811ff759: 84 c0                       	testb	%al, %al
1811ff75b: 0f 84 d4 01 00 00           	je	0x1811ff935 <.luaTxt+0x935>
1811ff761: 48 8d 8c 24 50 05 00 00     	leaq	0x550(%rsp), %rcx
1811ff769: 48 8d 54 24 70              	leaq	0x70(%rsp), %rdx
1811ff76e: e8 c6 06 00 00              	callq	0x1811ffe39 <.luaTxt+0xe39>
1811ff773: 84 c0                       	testb	%al, %al
1811ff775: 0f 84 ba 01 00 00           	je	0x1811ff935 <.luaTxt+0x935>
1811ff77b: 45 31 ed                    	xorl	%r13d, %r13d
1811ff77e: 4c 8d 25 7b 58 00 00        	leaq	0x587b(%rip), %r12      # 0x181205000
1811ff785: 43 80 bc 25 24 02 00 00 00  	cmpb	$0x0, 0x224(%r13,%r12)
1811ff78e: 74 12                       	je	0x1811ff7a2 <.luaTxt+0x7a2>
1811ff790: 49 ff c5                    	incq	%r13
1811ff793: 49 81 fd 01 00 04 00        	cmpq	$0x40001, %r13          # imm = 0x40001
1811ff79a: 75 e9                       	jne	0x1811ff785 <.luaTxt+0x785>
1811ff79c: 41 bd 01 00 04 00           	movl	$0x40001, %r13d         # imm = 0x40001
1811ff7a2: 0f b6 05 63 58 00 00        	movzbl	0x5863(%rip), %eax      # 0x18120500c
1811ff7a9: 8d 04 40                    	leal	(%rax,%rax,2), %eax
1811ff7ac: 44 01 e8                    	addl	%r13d, %eax
1811ff7af: 3d 00 00 04 00              	cmpl	$0x40000, %eax          # imm = 0x40000
1811ff7b4: 0f 87 bd 01 00 00           	ja	0x1811ff977 <.luaTxt+0x977>
1811ff7ba: 45 89 ee                    	movl	%r13d, %r14d
1811ff7bd: 48 c7 44 24 20 00 00 00 00  	movq	$0x0, 0x20(%rsp)
1811ff7c6: 48 8d 0d 57 5a 00 00        	leaq	0x5a57(%rip), %rcx      # 0x181205224
1811ff7cd: 4c 89 f2                    	movq	%r14, %rdx
1811ff7d0: 45 31 c0                    	xorl	%r8d, %r8d
1811ff7d3: 45 31 c9                    	xorl	%r9d, %r9d
1811ff7d6: e8 a6 fa ff ff              	callq	0x1811ff281 <.luaTxt+0x281>
1811ff7db: 84 c0                       	testb	%al, %al
1811ff7dd: 0f 84 94 01 00 00           	je	0x1811ff977 <.luaTxt+0x977>
1811ff7e3: 80 3d 21 58 00 00 00        	cmpb	$0x0, 0x5821(%rip)      # 0x18120500b
1811ff7ea: 0f 84 b0 01 00 00           	je	0x1811ff9a0 <.luaTxt+0x9a0>
1811ff7f0: 48 8d 0d 09 3a 00 00        	leaq	0x3a09(%rip), %rcx      # 0x181203200
1811ff7f7: 31 db                       	xorl	%ebx, %ebx
1811ff7f9: 31 d2                       	xorl	%edx, %edx
1811ff7fb: ff 96 80 b5 56 00           	callq	*0x56b580(%rsi)
1811ff801: 48 8d 0d 18 3a 00 00        	leaq	0x3a18(%rip), %rcx      # 0x181203220
1811ff808: 31 d2                       	xorl	%edx, %edx
1811ff80a: ff 96 80 b5 56 00           	callq	*0x56b580(%rsi)
1811ff810: 0f b7 84 24 50 05 00 00     	movzwl	0x550(%rsp), %eax
1811ff818: 66 85 c0                    	testw	%ax, %ax
1811ff81b: 74 1a                       	je	0x1811ff837 <.luaTxt+0x837>
1811ff81d: 31 db                       	xorl	%ebx, %ebx
1811ff81f: 66 89 84 5c f0 00 00 00     	movw	%ax, 0xf0(%rsp,%rbx,2)
1811ff827: 0f b7 84 5c 52 05 00 00     	movzwl	0x552(%rsp,%rbx,2), %eax
1811ff82f: 48 ff c3                    	incq	%rbx
1811ff832: 66 85 c0                    	testw	%ax, %ax
1811ff835: 75 e8                       	jne	0x1811ff81f <.luaTxt+0x81f>
1811ff837: 48 8d 2c 5c                 	leaq	(%rsp,%rbx,2), %rbp
1811ff83b: 48 81 c5 0e 01 00 00        	addq	$0x10e, %rbp            # imm = 0x10E
1811ff842: b2 2e                       	movb	$0x2e, %dl
1811ff844: 48 c7 c0 f5 ff ff ff        	movq	$-0xb, %rax
1811ff84b: 48 8d 0d f6 39 00 00        	leaq	0x39f6(%rip), %rcx      # 0x181203248
1811ff852: 0f be d2                    	movsbl	%dl, %edx
1811ff855: 66 89 55 e2                 	movw	%dx, -0x1e(%rbp)
1811ff859: 8a 54 08 0c                 	movb	0xc(%rax,%rcx), %dl
1811ff85d: 48 83 c5 02                 	addq	$0x2, %rbp
1811ff861: 48 ff c0                    	incq	%rax
1811ff864: 75 ec                       	jne	0x1811ff852 <.luaTxt+0x852>
1811ff866: 4c 89 74 24 40              	movq	%r14, 0x40(%rsp)
1811ff86b: 89 7c 24 3c                 	movl	%edi, 0x3c(%rsp)
1811ff86f: ff 96 88 b1 56 00           	callq	*0x56b188(%rsi)
1811ff875: 48 c7 c1 f0 ff ff ff        	movq	$-0x10, %rcx
1811ff87c: 48 8d 1d d1 39 00 00        	leaq	0x39d1(%rip), %rbx      # 0x181203254
1811ff883: 48 89 ea                    	movq	%rbp, %rdx
1811ff886: 41 89 c0                    	movl	%eax, %r8d
1811ff889: 41 83 e0 0f                 	andl	$0xf, %r8d
1811ff88d: 45 0f be 04 18              	movsbl	(%r8,%rbx), %r8d
1811ff892: 66 44 89 02                 	movw	%r8w, (%rdx)
1811ff896: 48 c1 e8 04                 	shrq	$0x4, %rax
1811ff89a: 48 83 c2 fe                 	addq	$-0x2, %rdx
1811ff89e: 48 ff c1                    	incq	%rcx
1811ff8a1: 75 e3                       	jne	0x1811ff886 <.luaTxt+0x886>
1811ff8a3: 66 c7 45 02 2d 00           	movw	$0x2d, 0x2(%rbp)
1811ff8a9: 48 b8 2e 00 74 00 6d 00 70 00       	movabsq	$0x70006d0074002e, %rax # imm = 0x70006D0074002E
1811ff8b3: 48 89 45 06                 	movq	%rax, 0x6(%rbp)
1811ff8b7: 66 c7 45 0e 00 00           	movw	$0x0, 0xe(%rbp)
1811ff8bd: 31 ff                       	xorl	%edi, %edi
1811ff8bf: 4c 8d bc 24 f0 00 00 00     	leaq	0xf0(%rsp), %r15
1811ff8c7: 0f be 04 1f                 	movsbl	(%rdi,%rbx), %eax
1811ff8cb: 66 89 45 04                 	movw	%ax, 0x4(%rbp)
1811ff8cf: 48 c7 44 24 30 00 00 00 00  	movq	$0x0, 0x30(%rsp)
1811ff8d8: c7 44 24 28 80 00 00 00     	movl	$0x80, 0x28(%rsp)
1811ff8e0: c7 44 24 20 01 00 00 00     	movl	$0x1, 0x20(%rsp)
1811ff8e8: 4c 89 f9                    	movq	%r15, %rcx
1811ff8eb: ba 00 00 00 40              	movl	$0x40000000, %edx       # imm = 0x40000000
1811ff8f0: 45 31 c0                    	xorl	%r8d, %r8d
1811ff8f3: 45 31 c9                    	xorl	%r9d, %r9d
1811ff8f6: ff 96 48 b1 56 00           	callq	*0x56b148(%rsi)
1811ff8fc: 48 83 f8 ff                 	cmpq	$-0x1, %rax
1811ff900: 0f 85 2c 01 00 00           	jne	0x1811ffa32 <.luaTxt+0xa32>
1811ff906: 48 ff c7                    	incq	%rdi
1811ff909: 48 83 ff 10                 	cmpq	$0x10, %rdi
1811ff90d: 75 b8                       	jne	0x1811ff8c7 <.luaTxt+0x8c7>
1811ff90f: 31 c0                       	xorl	%eax, %eax
1811ff911: 48 8d 0d 4d 39 00 00        	leaq	0x394d(%rip), %rcx      # 0x181203265
1811ff918: 8a 14 08                    	movb	(%rax,%rcx), %dl
1811ff91b: 42 88 94 20 14 01 00 00     	movb	%dl, 0x114(%rax,%r12)
1811ff923: 48 ff c0                    	incq	%rax
1811ff926: 48 83 f8 26                 	cmpq	$0x26, %rax
1811ff92a: 75 ec                       	jne	0x1811ff918 <.luaTxt+0x918>
1811ff92c: c6 05 07 58 00 00 00        	movb	$0x0, 0x5807(%rip)      # 0x18120513a
1811ff933: eb 2c                       	jmp	0x1811ff961 <.luaTxt+0x961>
1811ff935: 31 c0                       	xorl	%eax, %eax
1811ff937: 48 8d 0d 1a 38 00 00        	leaq	0x381a(%rip), %rcx      # 0x181203158
1811ff93e: 48 8d 15 bb 56 00 00        	leaq	0x56bb(%rip), %rdx      # 0x181205000
1811ff945: 44 8a 04 08                 	movb	(%rax,%rcx), %r8b
1811ff949: 44 88 84 10 14 01 00 00     	movb	%r8b, 0x114(%rax,%rdx)
1811ff951: 48 ff c0                    	incq	%rax
1811ff954: 48 83 f8 3c                 	cmpq	$0x3c, %rax
1811ff958: 75 eb                       	jne	0x1811ff945 <.luaTxt+0x945>
1811ff95a: c6 05 ef 57 00 00 00        	movb	$0x0, 0x57ef(%rip)      # 0x181205150
1811ff961: 31 c0                       	xorl	%eax, %eax
1811ff963: 48 81 c4 58 09 00 00        	addq	$0x958, %rsp            # imm = 0x958
1811ff96a: 5b                          	popq	%rbx
1811ff96b: 5d                          	popq	%rbp
1811ff96c: 5f                          	popq	%rdi
1811ff96d: 5e                          	popq	%rsi
1811ff96e: 41 5c                       	popq	%r12
1811ff970: 41 5d                       	popq	%r13
1811ff972: 41 5e                       	popq	%r14
1811ff974: 41 5f                       	popq	%r15
1811ff976: c3                          	retq
1811ff977: 31 c0                       	xorl	%eax, %eax
1811ff979: 48 8d 0d 15 38 00 00        	leaq	0x3815(%rip), %rcx      # 0x181203195
1811ff980: 0f 10 04 08                 	movups	(%rax,%rcx), %xmm0
1811ff984: 42 0f 11 84 20 14 01 00 00  	movups	%xmm0, 0x114(%rax,%r12)
1811ff98d: 48 83 c0 10                 	addq	$0x10, %rax
1811ff991: 48 83 f8 30                 	cmpq	$0x30, %rax
1811ff995: 75 e9                       	jne	0x1811ff980 <.luaTxt+0x980>
1811ff997: c6 05 a6 57 00 00 00        	movb	$0x0, 0x57a6(%rip)      # 0x181205144
1811ff99e: eb c1                       	jmp	0x1811ff961 <.luaTxt+0x961>
1811ff9a0: 48 8d 8c 24 50 05 00 00     	leaq	0x550(%rsp), %rcx
1811ff9a8: 48 8d 94 24 f0 00 00 00     	leaq	0xf0(%rsp), %rdx
1811ff9b0: e8 20 05 00 00              	callq	0x1811ffed5 <.luaTxt+0xed5>
1811ff9b5: 84 c0                       	testb	%al, %al
1811ff9b7: 74 50                       	je	0x1811ffa09 <.luaTxt+0xa09>
1811ff9b9: 8b 84 24 f0 00 00 00        	movl	0xf0(%rsp), %eax
1811ff9c0: 3b 05 5a 58 00 00           	cmpl	0x585a(%rip), %eax      # 0x181205220
1811ff9c6: 75 41                       	jne	0x1811ffa09 <.luaTxt+0xa09>
1811ff9c8: 48 b9 25 23 22 84 e4 9c f2 cb       	movabsq	$-0x340d631b7bdddcdb, %rcx # imm = 0xCBF29CE484222325
1811ff9d2: 48 85 c0                    	testq	%rax, %rax
1811ff9d5: 74 25                       	je	0x1811ff9fc <.luaTxt+0x9fc>
1811ff9d7: 48 ba b3 01 00 00 00 01 00 00       	movabsq	$0x100000001b3, %rdx # imm = 0x100000001B3
1811ff9e1: 45 31 c0                    	xorl	%r8d, %r8d
1811ff9e4: 47 0f b6 8c 20 25 02 04 00  	movzbl	0x40225(%r8,%r12), %r9d
1811ff9ed: 4c 31 c9                    	xorq	%r9, %rcx
1811ff9f0: 48 0f af ca                 	imulq	%rdx, %rcx
1811ff9f4: 49 ff c0                    	incq	%r8
1811ff9f7: 4c 39 c0                    	cmpq	%r8, %rax
1811ff9fa: 75 e8                       	jne	0x1811ff9e4 <.luaTxt+0x9e4>
1811ff9fc: 48 3b 0d 15 58 00 00        	cmpq	0x5815(%rip), %rcx      # 0x181205218
1811ffa03: 0f 84 e7 fd ff ff           	je	0x1811ff7f0 <.luaTxt+0x7f0>
1811ffa09: 31 c0                       	xorl	%eax, %eax
1811ffa0b: 48 8d 0d b4 37 00 00        	leaq	0x37b4(%rip), %rcx      # 0x1812031c6
1811ffa12: 8a 14 08                    	movb	(%rax,%rcx), %dl
1811ffa15: 42 88 94 20 14 01 00 00     	movb	%dl, 0x114(%rax,%r12)
1811ffa1d: 48 ff c0                    	incq	%rax
1811ffa20: 48 83 f8 2e                 	cmpq	$0x2e, %rax
1811ffa24: 75 ec                       	jne	0x1811ffa12 <.luaTxt+0xa12>
1811ffa26: c6 05 15 57 00 00 00        	movb	$0x0, 0x5715(%rip)      # 0x181205142
1811ffa2d: e9 2f ff ff ff              	jmp	0x1811ff961 <.luaTxt+0x961>
1811ffa32: 49 89 c6                    	movq	%rax, %r14
1811ffa35: b0 01                       	movb	$0x1, %al
1811ffa37: 80 3d ce 55 00 00 01        	cmpb	$0x1, 0x55ce(%rip)      # 0x18120500c
1811ffa3e: 75 43                       	jne	0x1811ffa83 <.luaTxt+0xa83>
1811ffa40: 4c 8d 7c 24 50              	leaq	0x50(%rsp), %r15
1811ffa45: 41 c7 07 00 00 00 00        	movl	$0x0, (%r15)
1811ffa4c: 48 8d 54 24 4c              	leaq	0x4c(%rsp), %rdx
1811ffa51: c6 42 02 bf                 	movb	$-0x41, 0x2(%rdx)
1811ffa55: 66 c7 02 ef bb              	movw	$0xbbef, (%rdx)         # imm = 0xBBEF
1811ffa5a: 48 c7 44 24 20 00 00 00 00  	movq	$0x0, 0x20(%rsp)
1811ffa63: 4c 89 f1                    	movq	%r14, %rcx
1811ffa66: 41 b8 03 00 00 00           	movl	$0x3, %r8d
1811ffa6c: 4d 89 f9                    	movq	%r15, %r9
1811ffa6f: ff 96 c0 b0 56 00           	callq	*0x56b0c0(%rsi)
1811ffa75: 85 c0                       	testl	%eax, %eax
1811ffa77: 0f 95 c1                    	setne	%cl
1811ffa7a: 41 83 3f 03                 	cmpl	$0x3, (%r15)
1811ffa7e: 0f 94 c0                    	sete	%al
1811ffa81: 20 c8                       	andb	%cl, %al
1811ffa83: 45 85 ed                    	testl	%r13d, %r13d
1811ffa86: 0f 94 c1                    	sete	%cl
1811ffa89: 89 c2                       	movl	%eax, %edx
1811ffa8b: 80 f2 01                    	xorb	$0x1, %dl
1811ffa8e: 08 ca                       	orb	%cl, %dl
1811ffa90: 75 59                       	jne	0x1811ffaeb <.luaTxt+0xaeb>
1811ffa92: 31 db                       	xorl	%ebx, %ebx
1811ffa94: 4c 8d 7c 24 50              	leaq	0x50(%rsp), %r15
1811ffa99: c7 44 24 50 00 00 00 00     	movl	$0x0, 0x50(%rsp)
1811ffaa1: 89 d8                       	movl	%ebx, %eax
1811ffaa3: 4a 8d 14 20                 	leaq	(%rax,%r12), %rdx
1811ffaa7: 48 81 c2 24 02 00 00        	addq	$0x224, %rdx            # imm = 0x224
1811ffaae: 44 89 ed                    	movl	%r13d, %ebp
1811ffab1: 29 dd                       	subl	%ebx, %ebp
1811ffab3: 48 c7 44 24 20 00 00 00 00  	movq	$0x0, 0x20(%rsp)
1811ffabc: 4c 89 f1                    	movq	%r14, %rcx
1811ffabf: 41 89 e8                    	movl	%ebp, %r8d
1811ffac2: 4d 89 f9                    	movq	%r15, %r9
1811ffac5: ff 96 c0 b0 56 00           	callq	*0x56b0c0(%rsi)
1811ffacb: 85 c0                       	testl	%eax, %eax
1811ffacd: 0f 95 c2                    	setne	%dl
1811ffad0: 8b 4c 24 50                 	movl	0x50(%rsp), %ecx
1811ffad4: 8d 41 ff                    	leal	-0x1(%rcx), %eax
1811ffad7: 39 e8                       	cmpl	%ebp, %eax
1811ffad9: 0f 92 c0                    	setb	%al
1811ffadc: 20 d0                       	andb	%dl, %al
1811ffade: 3c 01                       	cmpb	$0x1, %al
1811ffae0: 75 09                       	jne	0x1811ffaeb <.luaTxt+0xaeb>
1811ffae2: 01 d9                       	addl	%ebx, %ecx
1811ffae4: 89 cb                       	movl	%ecx, %ebx
1811ffae6: 44 39 e9                    	cmpl	%r13d, %ecx
1811ffae9: 72 ae                       	jb	0x1811ffa99 <.luaTxt+0xa99>
1811ffaeb: 84 c0                       	testb	%al, %al
1811ffaed: 74 11                       	je	0x1811ffb00 <.luaTxt+0xb00>
1811ffaef: 4c 89 f1                    	movq	%r14, %rcx
1811ffaf2: ff 96 c8 b0 56 00           	callq	*0x56b0c8(%rsi)
1811ffaf8: 85 c0                       	testl	%eax, %eax
1811ffafa: 40 0f 95 c7                 	setne	%dil
1811ffafe: eb 02                       	jmp	0x1811ffb02 <.luaTxt+0xb02>
1811ffb00: 31 ff                       	xorl	%edi, %edi
1811ffb02: 4c 89 f1                    	movq	%r14, %rcx
1811ffb05: ff 96 08 b2 56 00           	callq	*0x56b208(%rsi)
1811ffb0b: 85 c0                       	testl	%eax, %eax
1811ffb0d: 74 51                       	je	0x1811ffb60 <.luaTxt+0xb60>
1811ffb0f: 40 84 ff                    	testb	%dil, %dil
1811ffb12: 74 4c                       	je	0x1811ffb60 <.luaTxt+0xb60>
1811ffb14: 44 0f b6 05 ef 54 00 00     	movzbl	0x54ef(%rip), %r8d      # 0x18120500b
1811ffb1c: 41 83 f0 09                 	xorl	$0x9, %r8d
1811ffb20: 48 8d 8c 24 f0 00 00 00     	leaq	0xf0(%rsp), %rcx
1811ffb28: 48 8d 94 24 50 05 00 00     	leaq	0x550(%rsp), %rdx
1811ffb30: ff 96 f0 b5 56 00           	callq	*0x56b5f0(%rsi)
1811ffb36: 85 c0                       	testl	%eax, %eax
1811ffb38: 74 26                       	je	0x1811ffb60 <.luaTxt+0xb60>
1811ffb3a: 0f b6 0d cb 54 00 00        	movzbl	0x54cb(%rip), %ecx      # 0x18120500c
1811ffb41: 8d 04 49                    	leal	(%rcx,%rcx,2), %eax
1811ffb44: 83 f9 01                    	cmpl	$0x1, %ecx
1811ffb47: 75 7b                       	jne	0x1811ffbc4 <.luaTxt+0xbc4>
1811ffb49: 66 c7 05 d3 56 04 00 ef bb  	movw	$0xbbef, 0x456d3(%rip)  # imm = 0xBBEF
                                                                        # 0x181245225
1811ffb52: c6 05 ce 56 04 00 bf        	movb	$-0x41, 0x456ce(%rip)   # 0x181245227
1811ffb59: b9 03 00 00 00              	movl	$0x3, %ecx
1811ffb5e: eb 66                       	jmp	0x1811ffbc6 <.luaTxt+0xbc6>
1811ffb60: 48 8b 05 99 54 00 00        	movq	0x5499(%rip), %rax      # 0x181205000
1811ffb67: 48 8d 0d 3a 3c 00 00        	leaq	0x3c3a(%rip), %rcx      # 0x1812037a8
1811ffb6e: ff 90 80 b1 56 00           	callq	*0x56b180(%rax)
1811ffb74: 4c 8b 05 85 54 00 00        	movq	0x5485(%rip), %r8       # 0x181205000
1811ffb7b: 48 8d 15 33 3c 00 00        	leaq	0x3c33(%rip), %rdx      # 0x1812037b5
1811ffb82: 48 89 c1                    	movq	%rax, %rcx
1811ffb85: 41 ff 90 b0 b1 56 00        	callq	*0x56b1b0(%r8)
1811ffb8c: 48 85 c0                    	testq	%rax, %rax
1811ffb8f: 74 0a                       	je	0x1811ffb9b <.luaTxt+0xb9b>
1811ffb91: 48 8d 8c 24 f0 00 00 00     	leaq	0xf0(%rsp), %rcx
1811ffb99: ff d0                       	callq	*%rax
1811ffb9b: 31 c0                       	xorl	%eax, %eax
1811ffb9d: 48 8d 0d eb 36 00 00        	leaq	0x36eb(%rip), %rcx      # 0x18120328f
1811ffba4: 8a 14 08                    	movb	(%rax,%rcx), %dl
1811ffba7: 42 88 94 20 14 01 00 00     	movb	%dl, 0x114(%rax,%r12)
1811ffbaf: 48 ff c0                    	incq	%rax
1811ffbb2: 48 83 f8 28                 	cmpq	$0x28, %rax
1811ffbb6: 75 ec                       	jne	0x1811ffba4 <.luaTxt+0xba4>
1811ffbb8: c6 05 7d 55 00 00 00        	movb	$0x0, 0x557d(%rip)      # 0x18120513c
1811ffbbf: e9 9d fd ff ff              	jmp	0x1811ff961 <.luaTxt+0x961>
1811ffbc4: 31 c9                       	xorl	%ecx, %ecx
1811ffbc6: 8b 7c 24 3c                 	movl	0x3c(%rsp), %edi
1811ffbca: 48 8b 54 24 40              	movq	0x40(%rsp), %rdx
1811ffbcf: 44 01 e8                    	addl	%r13d, %eax
1811ffbd2: 48 85 d2                    	testq	%rdx, %rdx
1811ffbd5: 74 20                       	je	0x1811ffbf7 <.luaTxt+0xbf7>
1811ffbd7: 4c 01 e1                    	addq	%r12, %rcx
1811ffbda: 48 81 c1 25 02 04 00        	addq	$0x40225, %rcx          # imm = 0x40225
1811ffbe1: 31 d2                       	xorl	%edx, %edx
1811ffbe3: 46 8a 84 22 24 02 00 00     	movb	0x224(%rdx,%r12), %r8b
1811ffbeb: 44 88 04 11                 	movb	%r8b, (%rcx,%rdx)
1811ffbef: 48 ff c2                    	incq	%rdx
1811ffbf2: 49 39 d5                    	cmpq	%rdx, %r13
1811ffbf5: 75 ec                       	jne	0x1811ffbe3 <.luaTxt+0xbe3>
1811ffbf7: 48 b9 25 23 22 84 e4 9c f2 cb       	movabsq	$-0x340d631b7bdddcdb, %rcx # imm = 0xCBF29CE484222325
1811ffc01: 85 c0                       	testl	%eax, %eax
1811ffc03: 74 28                       	je	0x1811ffc2d <.luaTxt+0xc2d>
1811ffc05: 48 ba b3 01 00 00 00 01 00 00       	movabsq	$0x100000001b3, %rdx # imm = 0x100000001B3
1811ffc0f: 41 89 c0                    	movl	%eax, %r8d
1811ffc12: 45 31 c9                    	xorl	%r9d, %r9d
1811ffc15: 47 0f b6 94 21 25 02 04 00  	movzbl	0x40225(%r9,%r12), %r10d
1811ffc1e: 4c 31 d1                    	xorq	%r10, %rcx
1811ffc21: 48 0f af ca                 	imulq	%rdx, %rcx
1811ffc25: 49 ff c1                    	incq	%r9
1811ffc28: 4d 39 c8                    	cmpq	%r9, %r8
1811ffc2b: 75 e8                       	jne	0x1811ffc15 <.luaTxt+0xc15>
1811ffc2d: 48 89 0d e4 55 00 00        	movq	%rcx, 0x55e4(%rip)      # 0x181205218
1811ffc34: 89 05 e6 55 00 00           	movl	%eax, 0x55e6(%rip)      # 0x181205220
1811ffc3a: 66 c7 05 c7 53 00 00 00 00  	movw	$0x0, 0x53c7(%rip)      # 0x18120500a
1811ffc43: 31 c0                       	xorl	%eax, %eax
1811ffc45: 80 7c 04 70 00              	cmpb	$0x0, 0x70(%rsp,%rax)
1811ffc4a: 74 10                       	je	0x1811ffc5c <.luaTxt+0xc5c>
1811ffc4c: 48 ff c0                    	incq	%rax
1811ffc4f: 48 83 f8 7f                 	cmpq	$0x7f, %rax
1811ffc53: 75 f0                       	jne	0x1811ffc45 <.luaTxt+0xc45>
1811ffc55: b8 7f 00 00 00              	movl	$0x7f, %eax
1811ffc5a: eb 09                       	jmp	0x1811ffc65 <.luaTxt+0xc65>
1811ffc5c: 48 85 c0                    	testq	%rax, %rax
1811ffc5f: 0f 84 e1 00 00 00           	je	0x1811ffd46 <.luaTxt+0xd46>
1811ffc65: 31 c9                       	xorl	%ecx, %ecx
1811ffc67: 8a 54 0c 70                 	movb	0x70(%rsp,%rcx), %dl
1811ffc6b: 42 88 54 21 14              	movb	%dl, 0x14(%rcx,%r12)
1811ffc70: 48 ff c1                    	incq	%rcx
1811ffc73: 48 39 c8                    	cmpq	%rcx, %rax
1811ffc76: 75 ef                       	jne	0x1811ffc67 <.luaTxt+0xc67>
1811ffc78: 31 c9                       	xorl	%ecx, %ecx
1811ffc7a: 42 88 4c 20 14              	movb	%cl, 0x14(%rax,%r12)
1811ffc7f: 88 0d 2b 57 09 00           	movb	%cl, 0x9572b(%rip)      # 0x1812953b0
1811ffc85: b8 60 9f 09 00              	movl	$0x99f60, %eax          # imm = 0x99F60
1811ffc8a: 48 03 05 6f 53 00 00        	addq	0x536f(%rip), %rax      # 0x181205000
1811ffc91: ff d0                       	callq	*%rax
1811ffc93: 85 ff                       	testl	%edi, %edi
1811ffc95: 74 39                       	je	0x1811ffcd0 <.luaTxt+0xcd0>
1811ffc97: 48 8d 15 76 53 00 00        	leaq	0x5376(%rip), %rdx      # 0x181205014
1811ffc9e: 48 8d 7c 24 50              	leaq	0x50(%rsp), %rdi
1811ffca3: 48 89 f9                    	movq	%rdi, %rcx
1811ffca6: e8 73 03 00 00              	callq	0x18120001e <.luaTxt+0x101e>
1811ffcab: 48 8d 86 f0 1a 07 00        	leaq	0x71af0(%rsi), %rax
1811ffcb2: 48 89 f9                    	movq	%rdi, %rcx
1811ffcb5: ff d0                       	callq	*%rax
1811ffcb7: 48 81 c6 50 ad 09 00        	addq	$0x9ad50, %rsi          # imm = 0x9AD50
1811ffcbe: 48 89 f9                    	movq	%rdi, %rcx
1811ffcc1: ff d6                       	callq	*%rsi
1811ffcc3: 84 c0                       	testb	%al, %al
1811ffcc5: 74 51                       	je	0x1811ffd18 <.luaTxt+0xd18>
1811ffcc7: 48 8d 05 25 36 00 00        	leaq	0x3625(%rip), %rax      # 0x1812032f3
1811ffcce: eb 07                       	jmp	0x1811ffcd7 <.luaTxt+0xcd7>
1811ffcd0: 48 8d 05 30 36 00 00        	leaq	0x3630(%rip), %rax      # 0x181203307
1811ffcd7: 31 c9                       	xorl	%ecx, %ecx
1811ffcd9: 80 3c 08 00                 	cmpb	$0x0, (%rax,%rcx)
1811ffcdd: 74 13                       	je	0x1811ffcf2 <.luaTxt+0xcf2>
1811ffcdf: 48 ff c1                    	incq	%rcx
1811ffce2: 48 81 f9 ff 00 00 00        	cmpq	$0xff, %rcx
1811ffce9: 75 ee                       	jne	0x1811ffcd9 <.luaTxt+0xcd9>
1811ffceb: b9 ff 00 00 00              	movl	$0xff, %ecx
1811ffcf0: eb 05                       	jmp	0x1811ffcf7 <.luaTxt+0xcf7>
1811ffcf2: 48 85 c9                    	testq	%rcx, %rcx
1811ffcf5: 74 56                       	je	0x1811ffd4d <.luaTxt+0xd4d>
1811ffcf7: 31 d2                       	xorl	%edx, %edx
1811ffcf9: 44 8a 04 10                 	movb	(%rax,%rdx), %r8b
1811ffcfd: 46 88 84 22 14 01 00 00     	movb	%r8b, 0x114(%rdx,%r12)
1811ffd05: 48 ff c2                    	incq	%rdx
1811ffd08: 48 39 d1                    	cmpq	%rdx, %rcx
1811ffd0b: 75 ec                       	jne	0x1811ffcf9 <.luaTxt+0xcf9>
1811ffd0d: 42 c6 84 21 14 01 00 00 00  	movb	$0x0, 0x114(%rcx,%r12)
1811ffd16: eb 24                       	jmp	0x1811ffd3c <.luaTxt+0xd3c>
1811ffd18: 31 c0                       	xorl	%eax, %eax
1811ffd1a: 48 8d 0d 97 35 00 00        	leaq	0x3597(%rip), %rcx      # 0x1812032b8
1811ffd21: 8a 14 08                    	movb	(%rax,%rcx), %dl
1811ffd24: 42 88 94 20 14 01 00 00     	movb	%dl, 0x114(%rax,%r12)
1811ffd2c: 48 ff c0                    	incq	%rax
1811ffd2f: 48 83 f8 3a                 	cmpq	$0x3a, %rax
1811ffd33: 75 ec                       	jne	0x1811ffd21 <.luaTxt+0xd21>
1811ffd35: c6 05 12 54 00 00 00        	movb	$0x0, 0x5412(%rip)      # 0x18120514e
1811ffd3c: b8 01 00 00 00              	movl	$0x1, %eax
1811ffd41: e9 1d fc ff ff              	jmp	0x1811ff963 <.luaTxt+0x963>
1811ffd46: 31 c0                       	xorl	%eax, %eax
1811ffd48: e9 2b ff ff ff              	jmp	0x1811ffc78 <.luaTxt+0xc78>
1811ffd4d: 31 c9                       	xorl	%ecx, %ecx
1811ffd4f: eb bc                       	jmp	0x1811ffd0d <.luaTxt+0xd0d>
1811ffd51: 48 83 ec 28                 	subq	$0x28, %rsp
1811ffd55: 31 c0                       	xorl	%eax, %eax
1811ffd57: 80 3c 02 00                 	cmpb	$0x0, (%rdx,%rax)
1811ffd5b: 74 0d                       	je	0x1811ffd6a <.luaTxt+0xd6a>
1811ffd5d: 48 ff c0                    	incq	%rax
1811ffd60: 48 3d 80 00 00 00           	cmpq	$0x80, %rax
1811ffd66: 75 ef                       	jne	0x1811ffd57 <.luaTxt+0xd57>
1811ffd68: eb 0a                       	jmp	0x1811ffd74 <.luaTxt+0xd74>
1811ffd6a: 4c 8d 40 80                 	leaq	-0x80(%rax), %r8
1811ffd6e: 49 83 f8 81                 	cmpq	$-0x7f, %r8
1811ffd72: 73 07                       	jae	0x1811ffd7b <.luaTxt+0xd7b>
1811ffd74: 31 c0                       	xorl	%eax, %eax
1811ffd76: e9 b1 00 00 00              	jmp	0x1811ffe2c <.luaTxt+0xe2c>
1811ffd7b: 45 31 c0                    	xorl	%r8d, %r8d
1811ffd7e: 42 80 3c 02 00              	cmpb	$0x0, (%rdx,%r8)
1811ffd83: 74 11                       	je	0x1811ffd96 <.luaTxt+0xd96>
1811ffd85: 49 ff c0                    	incq	%r8
1811ffd88: 49 83 f8 7f                 	cmpq	$0x7f, %r8
1811ffd8c: 75 f0                       	jne	0x1811ffd7e <.luaTxt+0xd7e>
1811ffd8e: 41 b8 7f 00 00 00           	movl	$0x7f, %r8d
1811ffd94: eb 09                       	jmp	0x1811ffd9f <.luaTxt+0xd9f>
1811ffd96: 4d 85 c0                    	testq	%r8, %r8
1811ffd99: 0f 84 92 00 00 00           	je	0x1811ffe31 <.luaTxt+0xe31>
1811ffd9f: 45 31 c9                    	xorl	%r9d, %r9d
1811ffda2: 46 8a 14 0a                 	movb	(%rdx,%r9), %r10b
1811ffda6: 46 88 14 09                 	movb	%r10b, (%rcx,%r9)
1811ffdaa: 49 ff c1                    	incq	%r9
1811ffdad: 4d 39 c8                    	cmpq	%r9, %r8
1811ffdb0: 75 f0                       	jne	0x1811ffda2 <.luaTxt+0xda2>
1811ffdb2: 42 c6 04 01 00              	movb	$0x0, (%rcx,%r8)
1811ffdb7: 48 83 f8 05                 	cmpq	$0x5, %rax
1811ffdbb: 72 69                       	jb	0x1811ffe26 <.luaTxt+0xe26>
1811ffdbd: 80 7c 01 fc 2e              	cmpb	$0x2e, -0x4(%rcx,%rax)
1811ffdc2: 75 62                       	jne	0x1811ffe26 <.luaTxt+0xe26>
1811ffdc4: 0f b6 54 01 fd              	movzbl	-0x3(%rcx,%rax), %edx
1811ffdc9: 44 8d 42 bf                 	leal	-0x41(%rdx), %r8d
1811ffdcd: 44 8d 4a 20                 	leal	0x20(%rdx), %r9d
1811ffdd1: 41 80 f8 1a                 	cmpb	$0x1a, %r8b
1811ffdd5: 45 0f b6 c1                 	movzbl	%r9b, %r8d
1811ffdd9: 44 0f 43 c2                 	cmovael	%edx, %r8d
1811ffddd: 41 80 f8 6c                 	cmpb	$0x6c, %r8b
1811ffde1: 75 43                       	jne	0x1811ffe26 <.luaTxt+0xe26>
1811ffde3: 0f b6 54 01 fe              	movzbl	-0x2(%rcx,%rax), %edx
1811ffde8: 44 8d 42 bf                 	leal	-0x41(%rdx), %r8d
1811ffdec: 44 8d 4a 20                 	leal	0x20(%rdx), %r9d
1811ffdf0: 41 80 f8 1a                 	cmpb	$0x1a, %r8b
1811ffdf4: 45 0f b6 c1                 	movzbl	%r9b, %r8d
1811ffdf8: 44 0f 43 c2                 	cmovael	%edx, %r8d
1811ffdfc: 41 80 f8 75                 	cmpb	$0x75, %r8b
1811ffe00: 75 24                       	jne	0x1811ffe26 <.luaTxt+0xe26>
1811ffe02: 0f b6 54 01 ff              	movzbl	-0x1(%rcx,%rax), %edx
1811ffe07: 44 8d 42 bf                 	leal	-0x41(%rdx), %r8d
1811ffe0b: 44 8d 4a 20                 	leal	0x20(%rdx), %r9d
1811ffe0f: 41 80 f8 1a                 	cmpb	$0x1a, %r8b
1811ffe13: 45 0f b6 c1                 	movzbl	%r9b, %r8d
1811ffe17: 44 0f 43 c2                 	cmovael	%edx, %r8d
1811ffe1b: 41 80 f8 61                 	cmpb	$0x61, %r8b
1811ffe1f: 75 05                       	jne	0x1811ffe26 <.luaTxt+0xe26>
1811ffe21: c6 44 01 fc 00              	movb	$0x0, -0x4(%rcx,%rax)
1811ffe26: e8 06 f2 ff ff              	callq	0x1811ff031 <.luaTxt+0x31>
1811ffe2b: 90                          	nop
1811ffe2c: 48 83 c4 28                 	addq	$0x28, %rsp
1811ffe30: c3                          	retq
1811ffe31: 45 31 c0                    	xorl	%r8d, %r8d
1811ffe34: e9 79 ff ff ff              	jmp	0x1811ffdb2 <.luaTxt+0xdb2>
1811ffe39: e9 e2 e4 a6 00              	jmp	0x181c6e320 <NLUpdateProfile+0x51f0>
1811ffe3e: 90                          	nop
1811ffe3f: 48 89 d7                    	movq	%rdx, %rdi
1811ffe42: 48 89 ce                    	movq	%rcx, %rsi
1811ffe45: 31 c0                       	xorl	%eax, %eax
1811ffe47: 48 8d 0d d2 33 00 00        	leaq	0x33d2(%rip), %rcx      # 0x181203220
1811ffe4e: 0f b7 14 08                 	movzwl	(%rax,%rcx), %edx
1811ffe52: 66 89 14 06                 	movw	%dx, (%rsi,%rax)
1811ffe56: 48 83 c0 02                 	addq	$0x2, %rax
1811ffe5a: 48 83 f8 26                 	cmpq	$0x26, %rax
1811ffe5e: 75 ee                       	jne	0x1811ffe4e <.luaTxt+0xe4e>
1811ffe60: 66 c7 46 26 5c 00           	movw	$0x5c, 0x26(%rsi)
1811ffe66: 48 89 f9                    	movq	%rdi, %rcx
1811ffe69: e8 c3 f1 ff ff              	callq	0x1811ff031 <.luaTxt+0x31>
1811ffe6e: 85 c0                       	testl	%eax, %eax
1811ffe70: 74 5a                       	je	0x1811ffecc <.luaTxt+0xecc>
1811ffe72: 31 d2                       	xorl	%edx, %edx
1811ffe74: 80 3c 17 00                 	cmpb	$0x0, (%rdi,%rdx)
1811ffe78: 74 11                       	je	0x1811ffe8b <.luaTxt+0xe8b>
1811ffe7a: 48 ff c2                    	incq	%rdx
1811ffe7d: 48 81 fa 80 00 00 00        	cmpq	$0x80, %rdx
1811ffe84: 75 ee                       	jne	0x1811ffe74 <.luaTxt+0xe74>
1811ffe86: ba 80 00 00 00              	movl	$0x80, %edx
1811ffe8b: 48 83 c6 28                 	addq	$0x28, %rsi
1811ffe8f: 48 8d 44 24 30              	leaq	0x30(%rsp), %rax
1811ffe94: 48 89 44 24 20              	movq	%rax, 0x20(%rsp)
1811ffe99: 41 b9 ec 01 00 00           	movl	$0x1ec, %r9d            # imm = 0x1EC
1811ffe9f: 48 89 f9                    	movq	%rdi, %rcx
1811ffea2: 49 89 f0                    	movq	%rsi, %r8
1811ffea5: e8 d7 f3 ff ff              	callq	0x1811ff281 <.luaTxt+0x281>
1811ffeaa: 84 c0                       	testb	%al, %al
1811ffeac: 74 1e                       	je	0x1811ffecc <.luaTxt+0xecc>
1811ffeae: 48 8b 44 24 30              	movq	0x30(%rsp), %rax
1811ffeb3: 48 b9 2e 00 6c 00 75 00 61 00       	movabsq	$0x610075006c002e, %rcx # imm = 0x610075006C002E
1811ffebd: 48 89 0c 46                 	movq	%rcx, (%rsi,%rax,2)
1811ffec1: 66 c7 44 46 08 00 00        	movw	$0x0, 0x8(%rsi,%rax,2)
1811ffec8: b0 01                       	movb	$0x1, %al
1811ffeca: eb 02                       	jmp	0x1811ffece <.luaTxt+0xece>
1811ffecc: 31 c0                       	xorl	%eax, %eax
1811ffece: 48 83 c4 38                 	addq	$0x38, %rsp
1811ffed2: 5f                          	popq	%rdi
1811ffed3: 5e                          	popq	%rsi
1811ffed4: c3                          	retq
1811ffed5: e9 76 29 35 00              	jmp	0x181552850
1811ffeda: 57                          	pushq	%rdi
1811ffedb: 55                          	pushq	%rbp
1811ffedc: 53                          	pushq	%rbx
1811ffedd: 48 83 ec 48                 	subq	$0x48, %rsp
1811ffee1: 48 89 d7                    	movq	%rdx, %rdi
1811ffee4: 48 8b 05 15 51 00 00        	movq	0x5115(%rip), %rax      # 0x181205000
1811ffeeb: 48 c7 44 24 30 00 00 00 00  	movq	$0x0, 0x30(%rsp)
1811ffef4: c7 44 24 28 80 00 00 00     	movl	$0x80, 0x28(%rsp)
1811ffefc: c7 44 24 20 03 00 00 00     	movl	$0x3, 0x20(%rsp)
1811fff04: 31 f6                       	xorl	%esi, %esi
1811fff06: ba 00 00 00 80              	movl	$0x80000000, %edx       # imm = 0x80000000
1811fff0b: 41 b8 01 00 00 00           	movl	$0x1, %r8d
1811fff11: 45 31 c9                    	xorl	%r9d, %r9d
1811fff14: ff 90 48 b1 56 00           	callq	*0x56b148(%rax)
1811fff1a: 48 83 f8 ff                 	cmpq	$-0x1, %rax
1811fff1e: 0f 84 eb 00 00 00           	je	0x18120000f <.luaTxt+0x100f>
1811fff24: 48 89 c3                    	movq	%rax, %rbx
1811fff27: 4c 8d 74 24 40              	leaq	0x40(%rsp), %r14
1811fff2c: 49 c7 06 00 00 00 00        	movq	$0x0, (%r14)
1811fff33: 48 8b 05 c6 50 00 00        	movq	0x50c6(%rip), %rax      # 0x181205000
1811fff3a: 48 89 d9                    	movq	%rbx, %rcx
1811fff3d: 4c 89 f2                    	movq	%r14, %rdx
1811fff40: ff 90 d8 b0 56 00           	callq	*0x56b0d8(%rax)
1811fff46: 85 c0                       	testl	%eax, %eax
1811fff48: 0f 95 c0                    	setne	%al
1811fff4b: 4d 8b 06                    	movq	(%r14), %r8
1811fff4e: 49 81 f8 01 00 04 00        	cmpq	$0x40001, %r8           # imm = 0x40001
1811fff55: 40 0f 92 c5                 	setb	%bpl
1811fff59: 40 20 c5                    	andb	%al, %bpl
1811fff5c: 45 85 c0                    	testl	%r8d, %r8d
1811fff5f: 0f 95 c0                    	setne	%al
1811fff62: 40 20 e8                    	andb	%bpl, %al
1811fff65: 3c 01                       	cmpb	$0x1, %al
1811fff67: 75 67                       	jne	0x1811fffd0 <.luaTxt+0xfd0>
1811fff69: 31 f6                       	xorl	%esi, %esi
1811fff6b: 4c 8d 3d 8e 50 00 00        	leaq	0x508e(%rip), %r15      # 0x181205000
1811fff72: 4c 8d 74 24 3c              	leaq	0x3c(%rsp), %r14
1811fff77: c7 44 24 3c 00 00 00 00     	movl	$0x0, 0x3c(%rsp)
1811fff7f: 48 8b 05 7a 50 00 00        	movq	0x507a(%rip), %rax      # 0x181205000
1811fff86: 89 f1                       	movl	%esi, %ecx
1811fff88: 4a 8d 14 39                 	leaq	(%rcx,%r15), %rdx
1811fff8c: 48 81 c2 25 02 04 00        	addq	$0x40225, %rdx          # imm = 0x40225
1811fff93: 41 29 f0                    	subl	%esi, %r8d
1811fff96: 48 c7 44 24 20 00 00 00 00  	movq	$0x0, 0x20(%rsp)
1811fff9f: 48 89 d9                    	movq	%rbx, %rcx
1811fffa2: 4d 89 f1                    	movq	%r14, %r9
1811fffa5: ff 90 10 b1 56 00           	callq	*0x56b110(%rax)
1811fffab: 85 c0                       	testl	%eax, %eax
1811fffad: 74 4e                       	je	0x1811ffffd <.luaTxt+0xffd>
1811fffaf: 8b 44 24 3c                 	movl	0x3c(%rsp), %eax
1811fffb3: 85 c0                       	testl	%eax, %eax
1811fffb5: 74 46                       	je	0x1811ffffd <.luaTxt+0xffd>
1811fffb7: 44 8b 44 24 40              	movl	0x40(%rsp), %r8d
1811fffbc: 44 89 c1                    	movl	%r8d, %ecx
1811fffbf: 29 f1                       	subl	%esi, %ecx
1811fffc1: 01 c6                       	addl	%eax, %esi
1811fffc3: 39 c8                       	cmpl	%ecx, %eax
1811fffc5: 40 0f 96 c5                 	setbe	%bpl
1811fffc9: 77 05                       	ja	0x1811fffd0 <.luaTxt+0xfd0>
1811fffcb: 44 39 c6                    	cmpl	%r8d, %esi
1811fffce: 72 a7                       	jb	0x1811fff77 <.luaTxt+0xf77>
1811fffd0: 48 8b 05 29 50 00 00        	movq	0x5029(%rip), %rax      # 0x181205000
1811fffd7: 48 89 d9                    	movq	%rbx, %rcx
1811fffda: ff 90 08 b2 56 00           	callq	*0x56b208(%rax)
1811fffe0: 40 84 ed                    	testb	%bpl, %bpl
1811fffe3: 74 28                       	je	0x18120000d <.luaTxt+0x100d>
1811fffe5: 89 f0                       	movl	%esi, %eax
1811fffe7: 48 8d 0d 12 50 00 00        	leaq	0x5012(%rip), %rcx      # 0x181205000
1811fffee: c6 84 08 25 02 04 00 00     	movb	$0x0, 0x40225(%rax,%rcx)
1811ffff6: 89 37                       	movl	%esi, (%rdi)
1811ffff8: 40 b6 01                    	movb	$0x1, %sil
1811ffffb: eb 12                       	jmp	0x18120000f <.luaTxt+0x100f>
1811ffffd: 48 8b 05 fc 4f 00 00        	movq	0x4ffc(%rip), %rax      # 0x181205000
181200004: 48 89 d9                    	movq	%rbx, %rcx
181200007: ff 90 08 b2 56 00           	callq	*0x56b208(%rax)
18120000d: 31 f6                       	xorl	%esi, %esi
18120000f: 89 f0                       	movl	%esi, %eax
181200011: 48 83 c4 48                 	addq	$0x48, %rsp
181200015: 5b                          	popq	%rbx
181200016: 5d                          	popq	%rbp
181200017: 5f                          	popq	%rdi
181200018: 5e                          	popq	%rsi
181200019: 41 5e                       	popq	%r14
18120001b: 41 5f                       	popq	%r15
18120001d: c3                          	retq
18120001e: 31 c0                       	xorl	%eax, %eax
181200020: c6 04 01 00                 	movb	$0x0, (%rcx,%rax)
181200024: 48 ff c0                    	incq	%rax
181200027: 48 83 f8 20                 	cmpq	$0x20, %rax
18120002b: 75 f3                       	jne	0x181200020 <.luaTxt+0x1020>
18120002d: 31 c0                       	xorl	%eax, %eax
18120002f: 80 3c 02 00                 	cmpb	$0x0, (%rdx,%rax)
181200033: 74 1a                       	je	0x18120004f <.luaTxt+0x104f>
181200035: 48 ff c0                    	incq	%rax
181200038: 48 3d 80 00 00 00           	cmpq	$0x80, %rax
18120003e: 75 ef                       	jne	0x18120002f <.luaTxt+0x102f>
181200040: b8 80 00 00 00              	movl	$0x80, %eax
181200045: 48 89 41 10                 	movq	%rax, 0x10(%rcx)
181200049: 48 89 41 18                 	movq	%rax, 0x18(%rcx)
18120004d: eb 18                       	jmp	0x181200067 <.luaTxt+0x1067>
18120004f: 48 89 41 10                 	movq	%rax, 0x10(%rcx)
181200053: 48 83 f8 10                 	cmpq	$0x10, %rax
181200057: 41 b8 0f 00 00 00           	movl	$0xf, %r8d
18120005d: 4c 0f 43 c0                 	cmovaeq	%rax, %r8
181200061: 4c 89 41 18                 	movq	%r8, 0x18(%rcx)
181200065: 72 04                       	jb	0x18120006b <.luaTxt+0x106b>
181200067: 48 89 11                    	movq	%rdx, (%rcx)
18120006a: c3                          	retq
18120006b: 48 85 c0                    	testq	%rax, %rax
18120006e: 74 13                       	je	0x181200083 <.luaTxt+0x1083>
181200070: 45 31 c0                    	xorl	%r8d, %r8d
181200073: 46 8a 0c 02                 	movb	(%rdx,%r8), %r9b
181200077: 46 88 0c 01                 	movb	%r9b, (%rcx,%r8)
18120007b: 49 ff c0                    	incq	%r8
18120007e: 4c 39 c0                    	cmpq	%r8, %rax
181200081: 75 f0                       	jne	0x181200073 <.luaTxt+0x1073>
181200083: c3                          	retq
181200084: 56                          	pushq	%rsi
181200085: 48 81 ec 10 01 00 00        	subq	$0x110, %rsp            # imm = 0x110
18120008c: 0f 29 b4 24 00 01 00 00     	movaps	%xmm6, 0x100(%rsp)
181200094: 48 89 0d 65 4f 00 00        	movq	%rcx, 0x4f65(%rip)      # 0x181205000
18120009b: 48 8b 42 10                 	movq	0x10(%rdx), %rax
18120009f: 48 8d 48 80                 	leaq	-0x80(%rax), %rcx
1812000a3: 48 83 f9 81                 	cmpq	$-0x7f, %rcx
1812000a7: 0f 82 2e 01 00 00           	jb	0x1812001db <.luaTxt+0x11db>
1812000ad: 48 83 7a 18 10              	cmpq	$0x10, 0x18(%rdx)
1812000b2: 72 03                       	jb	0x1812000b7 <.luaTxt+0x10b7>
1812000b4: 48 8b 12                    	movq	(%rdx), %rdx
1812000b7: 31 c9                       	xorl	%ecx, %ecx
1812000b9: 44 8a 04 0a                 	movb	(%rdx,%rcx), %r8b
1812000bd: 44 88 44 0c 30              	movb	%r8b, 0x30(%rsp,%rcx)
1812000c2: 48 ff c1                    	incq	%rcx
1812000c5: 48 39 c8                    	cmpq	%rcx, %rax
1812000c8: 75 ef                       	jne	0x1812000b9 <.luaTxt+0x10b9>
1812000ca: c6 44 04 30 00              	movb	$0x0, 0x30(%rsp,%rax)
1812000cf: 48 8d 4c 24 30              	leaq	0x30(%rsp), %rcx
1812000d4: e8 58 ef ff ff              	callq	0x1811ff031 <.luaTxt+0x31>
1812000d9: 85 c0                       	testl	%eax, %eax
1812000db: 0f 84 fa 00 00 00           	je	0x1812001db <.luaTxt+0x11db>
1812000e1: 48 8b 05 18 4f 00 00        	movq	0x4f18(%rip), %rax      # 0x181205000
1812000e8: 48 8b b0 50 0a ca 00        	movq	0xca0a50(%rax), %rsi
1812000ef: 48 8b 8e f8 14 00 00        	movq	0x14f8(%rsi), %rcx
1812000f6: 31 d2                       	xorl	%edx, %edx
1812000f8: 0f 10 84 16 e8 1e 00 00     	movups	0x1ee8(%rsi,%rdx), %xmm0
181200100: 0f 29 84 14 b0 00 00 00     	movaps	%xmm0, 0xb0(%rsp,%rdx)
181200108: 48 83 c2 10                 	addq	$0x10, %rdx
18120010c: 48 83 fa 50                 	cmpq	$0x50, %rdx
181200110: 75 e6                       	jne	0x1812000f8 <.luaTxt+0x10f8>
181200112: f2 0f 10 b1 18 01 00 00     	movsd	0x118(%rcx), %xmm6
18120011a: f3 0f 10 86 f8 1e 00 00     	movss	0x1ef8(%rsi), %xmm0
181200122: f3 0f 10 8e fc 1e 00 00     	movss	0x1efc(%rsi), %xmm1
18120012a: f3 0f 58 0d ce 2e 00 00     	addss	0x2ece(%rip), %xmm1     # 0x181203000
181200132: f3 0f 10 91 80 02 00 00     	movss	0x280(%rcx), %xmm2
18120013a: f3 0f 58 15 c2 2e 00 00     	addss	0x2ec2(%rip), %xmm2     # 0x181203004
181200142: f3 0f 5d d1                 	minss	%xmm1, %xmm2
181200146: f3 0f 11 91 18 01 00 00     	movss	%xmm2, 0x118(%rcx)
18120014e: f3 0f 11 81 1c 01 00 00     	movss	%xmm0, 0x11c(%rcx)
181200156: c6 81 59 01 00 00 01        	movb	$0x1, 0x159(%rcx)
18120015d: 8b 88 38 0f 96 00           	movl	0x960f38(%rax), %ecx
181200163: 48 05 f0 87 32 00           	addq	$0x3287f0, %rax         # imm = 0x3287F0
181200169: 89 4c 24 20                 	movl	%ecx, 0x20(%rsp)
18120016d: c6 44 24 28 00              	movb	$0x0, 0x28(%rsp)
181200172: 48 8d 0d 95 31 00 00        	leaq	0x3195(%rip), %rcx      # 0x18120330e
181200179: 48 8d 15 53 32 00 00        	leaq	0x3253(%rip), %rdx      # 0x1812033d3
181200180: 4c 8d 05 99 31 00 00        	leaq	0x3199(%rip), %r8       # 0x181203320
181200187: 45 31 c9                    	xorl	%r9d, %r9d
18120018a: ff d0                       	callq	*%rax
18120018c: 84 c0                       	testb	%al, %al
18120018e: 74 0c                       	je	0x18120019c <.luaTxt+0x119c>
181200190: 48 8d 4c 24 30              	leaq	0x30(%rsp), %rcx
181200195: 31 d2                       	xorl	%edx, %edx
181200197: e8 50 00 00 00              	callq	0x1812001ec <.luaTxt+0x11ec>
18120019c: 48 8b 05 5d 4e 00 00        	movq	0x4e5d(%rip), %rax      # 0x181205000
1812001a3: 48 8b 80 50 0a ca 00        	movq	0xca0a50(%rax), %rax
1812001aa: 48 8b 80 f8 14 00 00        	movq	0x14f8(%rax), %rax
1812001b1: 0f 13 b0 18 01 00 00        	movlps	%xmm6, 0x118(%rax)
1812001b8: c6 80 59 01 00 00 01        	movb	$0x1, 0x159(%rax)
1812001bf: 31 c0                       	xorl	%eax, %eax
1812001c1: 0f 28 84 04 b0 00 00 00     	movaps	0xb0(%rsp,%rax), %xmm0
1812001c9: 0f 11 84 06 e8 1e 00 00     	movups	%xmm0, 0x1ee8(%rsi,%rax)
1812001d1: 48 83 c0 10                 	addq	$0x10, %rax
1812001d5: 48 83 f8 50                 	cmpq	$0x50, %rax
1812001d9: 75 e6                       	jne	0x1812001c1 <.luaTxt+0x11c1>
1812001db: 0f 28 b4 24 00 01 00 00     	movaps	0x100(%rsp), %xmm6
1812001e3: 48 81 c4 10 01 00 00        	addq	$0x110, %rsp            # imm = 0x110
1812001ea: 5e                          	popq	%rsi
1812001eb: c3                          	retq
1812001ec: 80 3d 15 4e 00 00 01        	cmpb	$0x1, 0x4e15(%rip)      # 0x181205008
1812001f3: 0f 85 2f f2 ff ff           	jne	0x1811ff428 <.luaTxt+0x428>
1812001f9: 80 3d 0a 4e 00 00 00        	cmpb	$0x0, 0x4e0a(%rip)      # 0x18120500a
181200200: 0f 84 22 f2 ff ff           	je	0x1811ff428 <.luaTxt+0x428>
181200206: c6 05 00 4e 00 00 01        	movb	$0x1, 0x4e00(%rip)      # 0x18120500d
18120020d: 0f b6 c2                    	movzbl	%dl, %eax
181200210: ff c0                       	incl	%eax
181200212: 89 05 f8 4d 00 00           	movl	%eax, 0x4df8(%rip)      # 0x181205010
181200218: 31 c0                       	xorl	%eax, %eax
18120021a: 80 3c 01 00                 	cmpb	$0x0, (%rcx,%rax)
18120021e: 74 10                       	je	0x181200230 <.luaTxt+0x1230>
181200220: 48 ff c0                    	incq	%rax
181200223: 48 83 f8 7f                 	cmpq	$0x7f, %rax
181200227: 75 f1                       	jne	0x18120021a <.luaTxt+0x121a>
181200229: b8 7f 00 00 00              	movl	$0x7f, %eax
18120022e: eb 05                       	jmp	0x181200235 <.luaTxt+0x1235>
181200230: 48 85 c0                    	testq	%rax, %rax
181200233: 74 2d                       	je	0x181200262 <.luaTxt+0x1262>
181200235: 31 d2                       	xorl	%edx, %edx
181200237: 4c 8d 05 c2 4d 00 00        	leaq	0x4dc2(%rip), %r8       # 0x181205000
18120023e: 44 8a 0c 11                 	movb	(%rcx,%rdx), %r9b
181200242: 46 88 8c 02 94 00 00 00     	movb	%r9b, 0x94(%rdx,%r8)
18120024a: 48 ff c2                    	incq	%rdx
18120024d: 48 39 d0                    	cmpq	%rdx, %rax
181200250: 75 ec                       	jne	0x18120023e <.luaTxt+0x123e>
181200252: 48 8d 0d a7 4d 00 00        	leaq	0x4da7(%rip), %rcx      # 0x181205000
181200259: c6 84 08 94 00 00 00 00     	movb	$0x0, 0x94(%rax,%rcx)
181200261: c3                          	retq
181200262: 31 c0                       	xorl	%eax, %eax
181200264: eb ec                       	jmp	0x181200252 <.luaTxt+0x1252>
181200266: b8 01 00 00 00              	movl	$0x1, %eax
18120026b: c3                          	retq
18120026c: 41 57                       	pushq	%r15
18120026e: 41 56                       	pushq	%r14
181200270: 41 55                       	pushq	%r13
181200272: 41 54                       	pushq	%r12
181200274: 56                          	pushq	%rsi
181200275: 57                          	pushq	%rdi
181200276: 55                          	pushq	%rbp
181200277: 53                          	pushq	%rbx
181200278: 48 83 ec 58                 	subq	$0x58, %rsp
18120027c: 66 0f 7f 74 24 40           	movdqa	%xmm6, 0x40(%rsp)
181200282: 48 85 d2                    	testq	%rdx, %rdx
181200285: 74 0e                       	je	0x181200295 <.luaTxt+0x1295>
181200287: 48 89 d6                    	movq	%rdx, %rsi
18120028a: 80 3a 00                    	cmpb	$0x0, (%rdx)
18120028d: 74 06                       	je	0x181200295 <.luaTxt+0x1295>
18120028f: 80 7e 18 00                 	cmpb	$0x0, 0x18(%rsi)
181200293: 74 16                       	je	0x1812002ab <.luaTxt+0x12ab>
181200295: 0f 28 74 24 40              	movaps	0x40(%rsp), %xmm6
18120029a: 48 83 c4 58                 	addq	$0x58, %rsp
18120029e: 5b                          	popq	%rbx
18120029f: 5d                          	popq	%rbp
1812002a0: 5f                          	popq	%rdi
1812002a1: 5e                          	popq	%rsi
1812002a2: 41 5c                       	popq	%r12
1812002a4: 41 5d                       	popq	%r13
1812002a6: 41 5e                       	popq	%r14
1812002a8: 41 5f                       	popq	%r15
1812002aa: c3                          	retq
1812002ab: 8b 46 08                    	movl	0x8(%rsi), %eax
1812002ae: 85 c0                       	testl	%eax, %eax
1812002b0: 7e e3                       	jle	0x181200295 <.luaTxt+0x1295>
1812002b2: 83 7e 10 05                 	cmpl	$0x5, 0x10(%rsi)
1812002b6: 77 dd                       	ja	0x181200295 <.luaTxt+0x1295>
1812002b8: 4c 89 c7                    	movq	%r8, %rdi
1812002bb: 48 89 cb                    	movq	%rcx, %rbx
1812002be: 48 81 c1 4c 17 92 00        	addq	$0x92174c, %rcx         # imm = 0x92174C
1812002c5: ba ac 15 92 00              	movl	$0x9215ac, %edx         # imm = 0x9215AC
1812002ca: 45 31 f6                    	xorl	%r14d, %r14d
1812002cd: 41 b8 a0 01 00 00           	movl	$0x1a0, %r8d            # imm = 0x1A0
1812002d3: 39 01                       	cmpl	%eax, (%rcx)
1812002d5: 75 1c                       	jne	0x1812002f3 <.luaTxt+0x12f3>
1812002d7: 44 8b 49 04                 	movl	0x4(%rcx), %r9d
1812002db: 44 3b 4e 0c                 	cmpl	0xc(%rsi), %r9d
1812002df: 74 28                       	je	0x181200309 <.luaTxt+0x1309>
1812002e1: 4d 85 f6                    	testq	%r14, %r14
1812002e4: 75 0d                       	jne	0x1812002f3 <.luaTxt+0x12f3>
1812002e6: 45 85 c9                    	testl	%r9d, %r9d
1812002e9: 41 be 00 00 00 00           	movl	$0x0, %r14d
1812002ef: 4c 0f 48 f1                 	cmovsq	%rcx, %r14
1812002f3: 4c 01 c1                    	addq	%r8, %rcx
1812002f6: 4c 01 c2                    	addq	%r8, %rdx
1812002f9: 48 81 fa ac 19 93 00        	cmpq	$0x9319ac, %rdx         # imm = 0x9319AC
181200300: 72 d1                       	jb	0x1812002d3 <.luaTxt+0x12d3>
181200302: 4d 85 f6                    	testq	%r14, %r14
181200305: 74 8e                       	je	0x181200295 <.luaTxt+0x1295>
181200307: eb 03                       	jmp	0x18120030c <.luaTxt+0x130c>
181200309: 49 89 ce                    	movq	%rcx, %r14
18120030c: 48 8b 8b 30 1c 96 00        	movq	0x961c30(%rbx), %rcx
181200313: 48 85 c9                    	testq	%rcx, %rcx
181200316: 74 10                       	je	0x181200328 <.luaTxt+0x1328>
181200318: 48 8d 83 00 12 01 00        	leaq	0x11200(%rbx), %rax
18120031f: ff d0                       	callq	*%rax
181200321: 85 c0                       	testl	%eax, %eax
181200323: 0f 99 c0                    	setns	%al
181200326: eb 02                       	jmp	0x18120032a <.luaTxt+0x132a>
181200328: 31 c0                       	xorl	%eax, %eax
18120032a: e8 81 b7 fd ff              	callq	0x1811dbab0
18120032f: 75 36                       	jne	0x181200367 <.luaTxt+0x1367>
181200331: 90                          	nop
181200332: 90                          	nop
181200333: 48 39 3d 0e 4f 08 00        	cmpq	%rdi, 0x84f0e(%rip)     # 0x181285248
18120033a: 75 2b                       	jne	0x181200367 <.luaTxt+0x1367>
18120033c: 31 c9                       	xorl	%ecx, %ecx
18120033e: 48 8d 15 eb 4e 08 00        	leaq	0x84eeb(%rip), %rdx     # 0x181285230
181200345: 44 8b 04 11                 	movl	(%rcx,%rdx), %r8d
181200349: 44 8b 4c 0e 04              	movl	0x4(%rsi,%rcx), %r9d
18120034e: 45 39 c8                    	cmpl	%r9d, %r8d
181200351: 75 0a                       	jne	0x18120035d <.luaTxt+0x135d>
181200353: 48 83 f9 10                 	cmpq	$0x10, %rcx
181200357: 48 8d 49 04                 	leaq	0x4(%rcx), %rcx
18120035b: 75 e8                       	jne	0x181200345 <.luaTxt+0x1345>
18120035d: 45 39 c8                    	cmpl	%r9d, %r8d
181200360: 0f 94 c1                    	sete	%cl
181200363: 84 c1                       	testb	%al, %cl
181200365: 75 77                       	jne	0x1812003de <.luaTxt+0x13de>
181200367: 8b 46 10                    	movl	0x10(%rsi), %eax
18120036a: 8d 0c c0                    	leal	(%rax,%rax,8), %ecx
18120036d: 8d 0c 49                    	leal	(%rcx,%rcx,2), %ecx
181200370: 01 c1                       	addl	%eax, %ecx
181200372: 81 c1 f8 00 00 00           	addl	$0xf8, %ecx
181200378: 41 8b 0c 0e                 	movl	(%r14,%rcx), %ecx
18120037c: 85 c9                       	testl	%ecx, %ecx
18120037e: 0f 48 c8                    	cmovsl	%eax, %ecx
181200381: 89 4c 24 34                 	movl	%ecx, 0x34(%rsp)
181200385: 81 f9 ff 0f 00 00           	cmpl	$0xfff, %ecx            # imm = 0xFFF
18120038b: 0f 8f 04 ff ff ff           	jg	0x181200295 <.luaTxt+0x1295>
181200391: 48 8b 8b 30 1c 96 00        	movq	0x961c30(%rbx), %rcx
181200398: 48 85 c9                    	testq	%rcx, %rcx
18120039b: 0f 84 f4 fe ff ff           	je	0x181200295 <.luaTxt+0x1295>
1812003a1: 48 8d 83 80 32 01 00        	leaq	0x13280(%rbx), %rax
1812003a8: 48 8d 54 24 34              	leaq	0x34(%rsp), %rdx
1812003ad: ff d0                       	callq	*%rax
1812003af: e8 1c b7 fd ff              	callq	0x1811dbad0
1812003b4: 90                          	nop
1812003b5: 90                          	nop
1812003b6: 90                          	nop
1812003b7: 90                          	nop
1812003b8: 8b 54 06 04                 	movl	0x4(%rsi,%rax), %edx
1812003bc: 89 14 08                    	movl	%edx, (%rax,%rcx)
1812003bf: 48 83 c0 04                 	addq	$0x4, %rax
1812003c3: 48 83 f8 14                 	cmpq	$0x14, %rax
1812003c7: 75 ef                       	jne	0x1812003b8 <.luaTxt+0x13b8>
1812003c9: 48 89 3d 78 4e 08 00        	movq	%rdi, 0x84e78(%rip)     # 0x181285248
1812003d0: c6 05 79 4e 08 00 01        	movb	$0x1, 0x84e79(%rip)     # 0x181285250
1812003d7: c6 05 92 4e 08 00 00        	movb	$0x0, 0x84e92(%rip)     # 0x181285270
1812003de: e8 5d b6 fd ff              	callq	0x1811dba40
1812003e3: 85 c0                       	testl	%eax, %eax
1812003e5: 0f 85 76 01 00 00           	jne	0x181200561 <.luaTxt+0x1561>
1812003eb: 8b 05 eb 4f 09 00           	movl	0x94feb(%rip), %eax     # 0x1812953dc
1812003f1: 83 f8 01                    	cmpl	$0x1, %eax
1812003f4: 0f 85 9b fe ff ff           	jne	0x181200295 <.luaTxt+0x1295>
1812003fa: 80 3e 00                    	cmpb	$0x0, (%rsi)
1812003fd: 0f 84 92 fe ff ff           	je	0x181200295 <.luaTxt+0x1295>
181200403: 80 7e 18 00                 	cmpb	$0x0, 0x18(%rsi)
181200407: 0f 85 88 fe ff ff           	jne	0x181200295 <.luaTxt+0x1295>
18120040d: 83 7e 08 00                 	cmpl	$0x0, 0x8(%rsi)
181200411: 0f 8e 7e fe ff ff           	jle	0x181200295 <.luaTxt+0x1295>
181200417: 83 7e 10 05                 	cmpl	$0x5, 0x10(%rsi)
18120041b: 0f 87 74 fe ff ff           	ja	0x181200295 <.luaTxt+0x1295>
181200421: 8a 8e 80 00 00 00           	movb	0x80(%rsi), %cl
181200427: 4c 8b b3 88 1d 96 00        	movq	0x961d88(%rbx), %r14
18120042e: 31 d2                       	xorl	%edx, %edx
181200430: 48 8d 05 81 4f 09 00        	leaq	0x94f81(%rip), %rax     # 0x1812953b8
181200437: 44 8b 44 90 40              	movl	0x40(%rax,%rdx,4), %r8d
18120043c: 44 8b 4c 96 04              	movl	0x4(%rsi,%rdx,4), %r9d
181200441: 45 39 c8                    	cmpl	%r9d, %r8d
181200444: 75 0a                       	jne	0x181200450 <.luaTxt+0x1450>
181200446: 48 83 fa 04                 	cmpq	$0x4, %rdx
18120044a: 48 8d 52 01                 	leaq	0x1(%rdx), %rdx
18120044e: 75 e7                       	jne	0x181200437 <.luaTxt+0x1437>
181200450: 45 39 c8                    	cmpl	%r9d, %r8d
181200453: 0f 94 c2                    	sete	%dl
181200456: 84 c9                       	testb	%cl, %cl
181200458: 41 0f 95 c0                 	setne	%r8b
18120045c: 44 84 c2                    	testb	%r8b, %dl
18120045f: 0f 84 5b 03 00 00           	je	0x1812007c0 <.luaTxt+0x17c0>
181200465: 4d 85 f6                    	testq	%r14, %r14
181200468: 0f 84 7a 03 00 00           	je	0x1812007e8 <.luaTxt+0x17e8>
18120046e: 48 8d 83 20 12 01 00        	leaq	0x11220(%rbx), %rax
181200475: 49 8d 4e f0                 	leaq	-0x10(%r14), %rcx
181200479: ff d0                       	callq	*%rax
18120047b: 89 c5                       	movl	%eax, %ebp
18120047d: 48 81 c3 d0 f3 00 00        	addq	$0xf3d0, %rbx           # imm = 0xF3D0
181200484: 49 8d 4e f4                 	leaq	-0xc(%r14), %rcx
181200488: ff d3                       	callq	*%rbx
18120048a: 66 0f 6f f0                 	movdqa	%xmm0, %xmm6
18120048e: 49 83 c6 f8                 	addq	$-0x8, %r14
181200492: 4c 89 f1                    	movq	%r14, %rcx
181200495: ff d3                       	callq	*%rbx
181200497: 40 84 ed                    	testb	%bpl, %bpl
18120049a: 0f 84 48 03 00 00           	je	0x1812007e8 <.luaTxt+0x17e8>
1812004a0: 66 0f 7e f0                 	movd	%xmm6, %eax
1812004a4: 8d 48 ff                    	leal	-0x1(%rax), %ecx
1812004a7: 81 f9 ff ff 7f 00           	cmpl	$0x7fffff, %ecx         # imm = 0x7FFFFF
1812004ad: 0f 92 c1                    	setb	%cl
1812004b0: 89 c2                       	movl	%eax, %edx
1812004b2: 81 e2 ff ff ff 7f           	andl	$0x7fffffff, %edx       # imm = 0x7FFFFFFF
1812004b8: 41 0f 94 c0                 	sete	%r8b
1812004bc: 41 08 c8                    	orb	%cl, %r8b
1812004bf: 85 c0                       	testl	%eax, %eax
1812004c1: 0f 99 c0                    	setns	%al
1812004c4: 81 c2 00 00 80 ff           	addl	$0xff800000, %edx       # imm = 0xFF800000
1812004ca: 81 fa 00 00 00 7f           	cmpl	$0x7f000000, %edx       # imm = 0x7F000000
1812004d0: 0f 92 c1                    	setb	%cl
1812004d3: 20 c1                       	andb	%al, %cl
1812004d5: 44 08 c1                    	orb	%r8b, %cl
1812004d8: 80 f1 01                    	xorb	$0x1, %cl
1812004db: f3 0f 10 0d 25 2b 00 00     	movss	0x2b25(%rip), %xmm1     # 0x181203008
1812004e3: 0f 2e ce                    	ucomiss	%xmm6, %xmm1
1812004e6: 0f 92 c0                    	setb	%al
1812004e9: 08 c8                       	orb	%cl, %al
1812004eb: 0f 85 f7 02 00 00           	jne	0x1812007e8 <.luaTxt+0x17e8>
1812004f1: 66 0f 7e c0                 	movd	%xmm0, %eax
1812004f5: 8d 48 ff                    	leal	-0x1(%rax), %ecx
1812004f8: 81 f9 ff ff 7f 00           	cmpl	$0x7fffff, %ecx         # imm = 0x7FFFFF
1812004fe: 0f 92 c1                    	setb	%cl
181200501: 89 c2                       	movl	%eax, %edx
181200503: 81 e2 ff ff ff 7f           	andl	$0x7fffffff, %edx       # imm = 0x7FFFFFFF
181200509: 41 0f 94 c0                 	sete	%r8b
18120050d: 41 08 c8                    	orb	%cl, %r8b
181200510: 85 c0                       	testl	%eax, %eax
181200512: 0f 99 c0                    	setns	%al
181200515: 81 c2 00 00 80 ff           	addl	$0xff800000, %edx       # imm = 0xFF800000
18120051b: 81 fa 00 00 00 7f           	cmpl	$0x7f000000, %edx       # imm = 0x7F000000
181200521: 0f 92 c1                    	setb	%cl
181200524: 20 c1                       	andb	%al, %cl
181200526: 44 08 c1                    	orb	%r8b, %cl
181200529: f3 0f 10 0d db 2a 00 00     	movss	0x2adb(%rip), %xmm1     # 0x18120300c
181200531: 0f 2e c8                    	ucomiss	%xmm0, %xmm1
181200534: 0f 93 c0                    	setae	%al
181200537: 84 c8                       	testb	%cl, %al
181200539: 0f 84 a9 02 00 00           	je	0x1812007e8 <.luaTxt+0x17e8>
18120053f: 80 3d c7 4e 09 00 01        	cmpb	$0x1, 0x94ec7(%rip)     # 0x18129540d
181200546: 0f 85 f1 02 00 00           	jne	0x18120083d <.luaTxt+0x183d>
18120054c: f3 0f 10 15 bc 4e 09 00     	movss	0x94ebc(%rip), %xmm2    # 0x181295410
181200554: f3 0f 10 0d b8 4e 09 00     	movss	0x94eb8(%rip), %xmm1    # 0x181295414
18120055c: e9 f9 02 00 00              	jmp	0x18120085a <.luaTxt+0x185a>
181200561: c7 05 6d 4e 09 00 01 00 00 00       	movl	$0x1, 0x94e6d(%rip) # 0x1812953d8
18120056b: 48 89 1d 46 4e 09 00        	movq	%rbx, 0x94e46(%rip)     # 0x1812953b8
181200572: 48 8d 0d db 34 00 00        	leaq	0x34db(%rip), %rcx      # 0x181203a54
181200579: ff 93 80 b1 56 00           	callq	*0x56b180(%rbx)
18120057f: 48 85 c0                    	testq	%rax, %rax
181200582: 74 53                       	je	0x1812005d7 <.luaTxt+0x15d7>
181200584: 66 81 38 4d 5a              	cmpw	$0x5a4d, (%rax)         # imm = 0x5A4D
181200589: 75 4c                       	jne	0x1812005d7 <.luaTxt+0x15d7>
18120058b: 8b 48 3c                    	movl	0x3c(%rax), %ecx
18120058e: 48 81 f9 00 10 00 00        	cmpq	$0x1000, %rcx           # imm = 0x1000
181200595: 77 4f                       	ja	0x1812005e6 <.luaTxt+0x15e6>
181200597: 81 3c 08 50 45 00 00        	cmpl	$0x4550, (%rax,%rcx)    # imm = 0x4550
18120059e: 75 46                       	jne	0x1812005e6 <.luaTxt+0x15e6>
1812005a0: 48 01 c1                    	addq	%rax, %rcx
1812005a3: 44 0f b7 51 06              	movzwl	0x6(%rcx), %r10d
1812005a8: 49 83 fa 61                 	cmpq	$0x61, %r10
1812005ac: 41 0f 93 c0                 	setae	%r8b
1812005b0: 0f b7 51 14                 	movzwl	0x14(%rcx), %edx
1812005b4: 48 81 fa f0 00 00 00        	cmpq	$0xf0, %rdx
1812005bb: 41 0f 92 c1                 	setb	%r9b
1812005bf: 45 08 c1                    	orb	%r8b, %r9b
1812005c2: 41 80 f9 01                 	cmpb	$0x1, %r9b
1812005c6: 75 2d                       	jne	0x1812005f5 <.luaTxt+0x15f5>
1812005c8: c7 05 0a 4e 09 00 fd ff ff ff       	movl	$0xfffffffd, 0x94e0a(%rip) # imm = 0xFFFFFFFD
                                                                        # 0x1812953dc
1812005d2: e9 be fc ff ff              	jmp	0x181200295 <.luaTxt+0x1295>
1812005d7: c7 05 fb 4d 09 00 ff ff ff ff       	movl	$0xffffffff, 0x94dfb(%rip) # imm = 0xFFFFFFFF
                                                                        # 0x1812953dc
1812005e1: e9 af fc ff ff              	jmp	0x181200295 <.luaTxt+0x1295>
1812005e6: c7 05 ec 4d 09 00 fe ff ff ff       	movl	$0xfffffffe, 0x94dec(%rip) # imm = 0xFFFFFFFE
                                                                        # 0x1812953dc
1812005f0: e9 a0 fc ff ff              	jmp	0x181200295 <.luaTxt+0x1295>
1812005f5: 4d 85 d2                    	testq	%r10, %r10
1812005f8: 0f 84 26 02 00 00           	je	0x181200824 <.luaTxt+0x1824>
1812005fe: 44 8b 41 50                 	movl	0x50(%rcx), %r8d
181200602: 4c 8d 24 11                 	leaq	(%rcx,%rdx), %r12
181200606: 49 83 c4 18                 	addq	$0x18, %r12
18120060a: 48 c7 44 24 28 00 00 00 00  	movq	$0x0, 0x28(%rsp)
181200613: 41 bb 78 00 78 00           	movl	$0x780078, %r11d        # imm = 0x780078
181200619: 45 31 f6                    	xorl	%r14d, %r14d
18120061c: c7 44 24 24 00 00 00 00     	movl	$0x0, 0x24(%rsp)
181200624: 44 89 44 24 30              	movl	%r8d, 0x30(%rsp)
181200629: 4c 89 64 24 38              	movq	%r12, 0x38(%rsp)
18120062e: 48 8d 2d 2b 34 00 00        	leaq	0x342b(%rip), %rbp      # 0x181203a60
181200635: 4d 89 d1                    	movq	%r10, %r9
181200638: 4a 8d 0c f5 00 00 00 00     	leaq	(,%r14,8), %rcx
181200640: 48 8d 0c 89                 	leaq	(%rcx,%rcx,4), %rcx
181200644: 41 f6 44 0c 27 20           	testb	$0x20, 0x27(%r12,%rcx)
18120064a: 0f 84 97 00 00 00           	je	0x1812006e7 <.luaTxt+0x16e7>
181200650: 45 8b 7c 0c 08              	movl	0x8(%r12,%rcx), %r15d
181200655: 41 83 ff 32                 	cmpl	$0x32, %r15d
181200659: 0f 82 88 00 00 00           	jb	0x1812006e7 <.luaTxt+0x16e7>
18120065f: 41 8d 97 ff ff ff fb        	leal	-0x4000001(%r15), %edx
181200666: 81 fa 31 00 00 fc           	cmpl	$0xfc000031, %edx       # imm = 0xFC000031
18120066c: 72 79                       	jb	0x1812006e7 <.luaTxt+0x16e7>
18120066e: 45 8b 64 0c 0c              	movl	0xc(%r12,%rcx), %r12d
181200673: 45 39 e0                    	cmpl	%r12d, %r8d
181200676: 76 6f                       	jbe	0x1812006e7 <.luaTxt+0x16e7>
181200678: 44 89 c1                    	movl	%r8d, %ecx
18120067b: 44 29 e1                    	subl	%r12d, %ecx
18120067e: 41 39 cf                    	cmpl	%ecx, %r15d
181200681: 77 64                       	ja	0x1812006e7 <.luaTxt+0x16e7>
181200683: 49 01 c4                    	addq	%rax, %r12
181200686: 41 83 c7 cf                 	addl	$-0x31, %r15d
18120068a: 4d 89 e5                    	movq	%r12, %r13
18120068d: 45 31 c0                    	xorl	%r8d, %r8d
181200690: 43 80 3c 04 48              	cmpb	$0x48, (%r12,%r8)
181200695: 75 45                       	jne	0x1812006dc <.luaTxt+0x16dc>
181200697: 4b 8d 0c 04                 	leaq	(%r12,%r8), %rcx
18120069b: 80 79 01 8b                 	cmpb	$-0x75, 0x1(%rcx)
18120069f: 75 3b                       	jne	0x1812006dc <.luaTxt+0x16dc>
1812006a1: 80 79 02 0d                 	cmpb	$0xd, 0x2(%rcx)
1812006a5: 75 35                       	jne	0x1812006dc <.luaTxt+0x16dc>
1812006a7: 31 d2                       	xorl	%edx, %edx
1812006a9: 83 fa 16                    	cmpl	$0x16, %edx
1812006ac: 77 11                       	ja	0x1812006bf <.luaTxt+0x16bf>
1812006ae: 41 0f a3 d3                 	btl	%edx, %r11d
1812006b2: 73 0b                       	jae	0x1812006bf <.luaTxt+0x16bf>
1812006b4: 48 ff c2                    	incq	%rdx
1812006b7: 48 83 fa 32                 	cmpq	$0x32, %rdx
1812006bb: 75 ec                       	jne	0x1812006a9 <.luaTxt+0x16a9>
1812006bd: eb 0f                       	jmp	0x1812006ce <.luaTxt+0x16ce>
1812006bf: 45 8a 54 15 00              	movb	(%r13,%rdx), %r10b
1812006c4: 44 3a 14 2a                 	cmpb	(%rdx,%rbp), %r10b
1812006c8: 74 ea                       	je	0x1812006b4 <.luaTxt+0x16b4>
1812006ca: 31 d2                       	xorl	%edx, %edx
1812006cc: eb 0a                       	jmp	0x1812006d8 <.luaTxt+0x16d8>
1812006ce: ba 01 00 00 00              	movl	$0x1, %edx
1812006d3: 48 89 4c 24 28              	movq	%rcx, 0x28(%rsp)
1812006d8: 01 54 24 24                 	addl	%edx, 0x24(%rsp)
1812006dc: 49 ff c0                    	incq	%r8
1812006df: 49 ff c5                    	incq	%r13
1812006e2: 4d 39 f8                    	cmpq	%r15, %r8
1812006e5: 75 a9                       	jne	0x181200690 <.luaTxt+0x1690>
1812006e7: 49 ff c6                    	incq	%r14
1812006ea: 4d 89 ca                    	movq	%r9, %r10
1812006ed: 4d 39 ce                    	cmpq	%r9, %r14
1812006f0: 44 8b 44 24 30              	movl	0x30(%rsp), %r8d
1812006f5: 4c 8b 64 24 38              	movq	0x38(%rsp), %r12
1812006fa: 0f 85 35 ff ff ff           	jne	0x181200635 <.luaTxt+0x1635>
181200700: 83 7c 24 24 01              	cmpl	$0x1, 0x24(%rsp)
181200705: 0f 85 19 01 00 00           	jne	0x181200824 <.luaTxt+0x1824>
18120070b: 31 c0                       	xorl	%eax, %eax
18120070d: 4c 8b 44 24 28              	movq	0x28(%rsp), %r8
181200712: 41 8a 4c 00 03              	movb	0x3(%r8,%rax), %cl
181200717: 88 4c 04 20                 	movb	%cl, 0x20(%rsp,%rax)
18120071b: 48 ff c0                    	incq	%rax
18120071e: 48 83 f8 04                 	cmpq	$0x4, %rax
181200722: 75 ee                       	jne	0x181200712 <.luaTxt+0x1712>
181200724: 48 63 44 24 20              	movslq	0x20(%rsp), %rax
181200729: 49 8b 4c 00 07              	movq	0x7(%r8,%rax), %rcx
18120072e: 31 c0                       	xorl	%eax, %eax
181200730: 41 8a 54 00 13              	movb	0x13(%r8,%rax), %dl
181200735: 88 54 04 20                 	movb	%dl, 0x20(%rsp,%rax)
181200739: 48 ff c0                    	incq	%rax
18120073c: 48 83 f8 04                 	cmpq	$0x4, %rax
181200740: 75 ee                       	jne	0x181200730 <.luaTxt+0x1730>
181200742: b8 fb ff ff ff              	movl	$0xfffffffb, %eax       # imm = 0xFFFFFFFB
181200747: 48 85 c9                    	testq	%rcx, %rcx
18120074a: 0f 84 7b 01 00 00           	je	0x1812008cb <.luaTxt+0x18cb>
181200750: 48 63 54 24 20              	movslq	0x20(%rsp), %rdx
181200755: 49 8b 54 10 17              	movq	0x17(%r8,%rdx), %rdx
18120075a: 48 85 d2                    	testq	%rdx, %rdx
18120075d: 0f 84 68 01 00 00           	je	0x1812008cb <.luaTxt+0x18cb>
181200763: 48 8b 12                    	movq	(%rdx), %rdx
181200766: 48 85 d2                    	testq	%rdx, %rdx
181200769: 0f 84 5c 01 00 00           	je	0x1812008cb <.luaTxt+0x18cb>
18120076f: 4c 8b b2 78 01 00 00        	movq	0x178(%rdx), %r14
181200776: 4d 85 f6                    	testq	%r14, %r14
181200779: 0f 84 b4 00 00 00           	je	0x181200833 <.luaTxt+0x1833>
18120077f: 48 8b 44 24 28              	movq	0x28(%rsp), %rax
181200784: 48 83 c0 32                 	addq	$0x32, %rax
181200788: 48 89 05 39 4c 09 00        	movq	%rax, 0x94c39(%rip)     # 0x1812953c8
18120078f: 48 89 0d 3a 4c 09 00        	movq	%rcx, 0x94c3a(%rip)     # 0x1812953d0
181200796: 48 8d 83 f0 8d 42 00        	leaq	0x428df0(%rbx), %rax
18120079d: 48 8d 15 89 19 00 00        	leaq	0x1989(%rip), %rdx      # 0x18120212d <.luaTxt+0x312d>
1812007a4: 4c 8d 05 15 4c 09 00        	leaq	0x94c15(%rip), %r8      # 0x1812953c0
1812007ab: 4c 89 f1                    	movq	%r14, %rcx
1812007ae: ff d0                       	callq	*%rax
1812007b0: 85 c0                       	testl	%eax, %eax
1812007b2: 0f 84 f0 00 00 00           	je	0x1812008a8 <.luaTxt+0x18a8>
1812007b8: 83 c0 64                    	addl	$0x64, %eax
1812007bb: e9 0b 01 00 00              	jmp	0x1812008cb <.luaTxt+0x18cb>
1812007c0: 84 c9                       	testb	%cl, %cl
1812007c2: c6 05 44 4c 09 00 00        	movb	$0x0, 0x94c44(%rip)     # 0x18129540d
1812007c9: 0f 95 05 3c 4c 09 00        	setne	0x94c3c(%rip)           # 0x18129540c
1812007d0: 31 c9                       	xorl	%ecx, %ecx
1812007d2: 8b 54 8e 04                 	movl	0x4(%rsi,%rcx,4), %edx
1812007d6: 89 54 88 40                 	movl	%edx, 0x40(%rax,%rcx,4)
1812007da: 48 ff c1                    	incq	%rcx
1812007dd: 48 83 f9 05                 	cmpq	$0x5, %rcx
1812007e1: 75 ef                       	jne	0x1812007d2 <.luaTxt+0x17d2>
1812007e3: e9 ad fa ff ff              	jmp	0x181200295 <.luaTxt+0x1295>
1812007e8: 80 3d 1e 4c 09 00 01        	cmpb	$0x1, 0x94c1e(%rip)     # 0x18129540d
1812007ef: 0f 85 a0 fa ff ff           	jne	0x181200295 <.luaTxt+0x1295>
1812007f5: f2 0f 10 05 1b 4c 09 00     	movsd	0x94c1b(%rip), %xmm0    # 0x181295418
1812007fd: f2 0f 11 87 1c 08 00 00     	movsd	%xmm0, 0x81c(%rdi)
181200805: f3 0f 10 46 34              	movss	0x34(%rsi), %xmm0
18120080a: f3 0f 11 87 24 08 00 00     	movss	%xmm0, 0x824(%rdi)
181200812: 66 0f 6e 46 38              	movd	0x38(%rsi), %xmm0
181200817: 66 0f 7e 87 28 08 00 00     	movd	%xmm0, 0x828(%rdi)
18120081f: e9 71 fa ff ff              	jmp	0x181200295 <.luaTxt+0x1295>
181200824: c7 05 ae 4b 09 00 fc ff ff ff       	movl	$0xfffffffc, 0x94bae(%rip) # imm = 0xFFFFFFFC
                                                                        # 0x1812953dc
18120082e: e9 62 fa ff ff              	jmp	0x181200295 <.luaTxt+0x1295>
181200833: b8 fa ff ff ff              	movl	$0xfffffffa, %eax       # imm = 0xFFFFFFFA
181200838: e9 8e 00 00 00              	jmp	0x1812008cb <.luaTxt+0x18cb>
18120083d: f3 0f 11 35 cb 4b 09 00     	movss	%xmm6, 0x94bcb(%rip)    # 0x181295410
181200845: f3 0f 11 05 c7 4b 09 00     	movss	%xmm0, 0x94bc7(%rip)    # 0x181295414
18120084d: c6 05 b9 4b 09 00 01        	movb	$0x1, 0x94bb9(%rip)     # 0x18129540d
181200854: 0f 28 c8                    	movaps	%xmm0, %xmm1
181200857: 0f 28 d6                    	movaps	%xmm6, %xmm2
18120085a: f3 0f 5c f2                 	subss	%xmm2, %xmm6
18120085e: f3 0f 11 35 b2 4b 09 00     	movss	%xmm6, 0x94bb2(%rip)    # 0x181295418
181200866: f3 0f 5c c1                 	subss	%xmm1, %xmm0
18120086a: f3 0f 11 05 aa 4b 09 00     	movss	%xmm0, 0x94baa(%rip)    # 0x18129541c
181200872: f3 0f 11 b7 1c 08 00 00     	movss	%xmm6, 0x81c(%rdi)
18120087a: f3 0f 11 87 20 08 00 00     	movss	%xmm0, 0x820(%rdi)
181200882: f3 0f 10 46 34              	movss	0x34(%rsi), %xmm0
181200887: f3 0f 11 87 24 08 00 00     	movss	%xmm0, 0x824(%rdi)
18120088f: 66 0f 6e 46 38              	movd	0x38(%rsi), %xmm0
181200894: 66 0f 7e 87 28 08 00 00     	movd	%xmm0, 0x828(%rdi)
18120089c: 48 ff 05 85 4b 09 00        	incq	0x94b85(%rip)           # 0x181295428
1812008a3: e9 ed f9 ff ff              	jmp	0x181200295 <.luaTxt+0x1295>
1812008a8: 48 8d 83 b0 93 42 00        	leaq	0x4293b0(%rbx), %rax
1812008af: bd 01 00 00 00              	movl	$0x1, %ebp
1812008b4: 4c 89 f1                    	movq	%r14, %rcx
1812008b7: ba 01 00 00 00              	movl	$0x1, %edx
1812008bc: ff d0                       	callq	*%rax
1812008be: 89 c1                       	movl	%eax, %ecx
1812008c0: 8d 81 c8 00 00 00           	leal	0xc8(%rcx), %eax
1812008c6: 85 c9                       	testl	%ecx, %ecx
1812008c8: 0f 44 c5                    	cmovel	%ebp, %eax
1812008cb: 89 05 0b 4b 09 00           	movl	%eax, 0x94b0b(%rip)     # 0x1812953dc
1812008d1: e9 1b fb ff ff              	jmp	0x1812003f1 <.luaTxt+0x13f1>
1812008d6: 41 57                       	pushq	%r15
1812008d8: 41 56                       	pushq	%r14
1812008da: 56                          	pushq	%rsi
1812008db: 57                          	pushq	%rdi
1812008dc: 55                          	pushq	%rbp
1812008dd: 53                          	pushq	%rbx
1812008de: 48 83 ec 28                 	subq	$0x28, %rsp
1812008e2: 4c 89 c3                    	movq	%r8, %rbx
1812008e5: 48 89 d6                    	movq	%rdx, %rsi
1812008e8: 49 89 ce                    	movq	%rcx, %r14
1812008eb: 8b aa c0 00 00 00           	movl	0xc0(%rdx), %ebp
1812008f1: 44 8b ba cc 00 00 00        	movl	0xcc(%rdx), %r15d
1812008f8: bf ff ff ff ff              	movl	$0xffffffff, %edi       # imm = 0xFFFFFFFF
1812008fd: 80 3a 00                    	cmpb	$0x0, (%rdx)
181200900: 74 06                       	je	0x181200908 <.luaTxt+0x1908>
181200902: 80 7e 18 00                 	cmpb	$0x0, 0x18(%rsi)
181200906: 74 35                       	je	0x18120093d <.luaTxt+0x193d>
181200908: 49 81 c6 20 d4 21 00        	addq	$0x21d420, %r14         # imm = 0x21D420
18120090f: 48 89 f1                    	movq	%rsi, %rcx
181200912: 48 89 da                    	movq	%rbx, %rdx
181200915: 41 ff d6                    	callq	*%r14
181200918: 44 39 fd                    	cmpl	%r15d, %ebp
18120091b: 74 13                       	je	0x181200930 <.luaTxt+0x1930>
18120091d: 39 ae cc 00 00 00           	cmpl	%ebp, 0xcc(%rsi)
181200923: 75 0b                       	jne	0x181200930 <.luaTxt+0x1930>
181200925: 80 3e 00                    	cmpb	$0x0, (%rsi)
181200928: 74 06                       	je	0x181200930 <.luaTxt+0x1930>
18120092a: 80 7e 18 00                 	cmpb	$0x0, 0x18(%rsi)
18120092e: 74 32                       	je	0x181200962 <.luaTxt+0x1962>
181200930: 48 83 c4 28                 	addq	$0x28, %rsp
181200934: 5b                          	popq	%rbx
181200935: 5d                          	popq	%rbp
181200936: 5f                          	popq	%rdi
181200937: 5e                          	popq	%rsi
181200938: 41 5e                       	popq	%r14
18120093a: 41 5f                       	popq	%r15
18120093c: c3                          	retq
18120093d: 83 7e 08 00                 	cmpl	$0x0, 0x8(%rsi)
181200941: 7e c5                       	jle	0x181200908 <.luaTxt+0x1908>
181200943: 83 7e 10 05                 	cmpl	$0x5, 0x10(%rsi)
181200947: 77 bf                       	ja	0x181200908 <.luaTxt+0x1908>
181200949: 49 8b 8e 30 1c 96 00        	movq	0x961c30(%r14), %rcx
181200950: 48 85 c9                    	testq	%rcx, %rcx
181200953: 74 b3                       	je	0x181200908 <.luaTxt+0x1908>
181200955: 49 8d 86 00 12 01 00        	leaq	0x11200(%r14), %rax
18120095c: ff d0                       	callq	*%rax
18120095e: 89 c7                       	movl	%eax, %edi
181200960: eb a6                       	jmp	0x181200908 <.luaTxt+0x1908>
181200962: 83 7e 08 00                 	cmpl	$0x0, 0x8(%rsi)
181200966: 7e c8                       	jle	0x181200930 <.luaTxt+0x1930>
181200968: 83 7e 10 05                 	cmpl	$0x5, 0x10(%rsi)
18120096c: 77 c2                       	ja	0x181200930 <.luaTxt+0x1930>
18120096e: 81 ff ff 0f 00 00           	cmpl	$0xfff, %edi            # imm = 0xFFF
181200974: 77 ba                       	ja	0x181200930 <.luaTxt+0x1930>
181200976: 31 c0                       	xorl	%eax, %eax
181200978: 48 8d 0d b1 48 08 00        	leaq	0x848b1(%rip), %rcx     # 0x181285230
18120097f: 8b 54 86 04                 	movl	0x4(%rsi,%rax,4), %edx
181200983: 89 54 81 24                 	movl	%edx, 0x24(%rcx,%rax,4)
181200987: 48 ff c0                    	incq	%rax
18120098a: 48 83 f8 05                 	cmpq	$0x5, %rax
18120098e: 75 ef                       	jne	0x18120097f <.luaTxt+0x197f>
181200990: 89 2d d2 48 08 00           	movl	%ebp, 0x848d2(%rip)     # 0x181285268
181200996: 89 3d d0 48 08 00           	movl	%edi, 0x848d0(%rip)     # 0x18128526c
18120099c: c6 05 cd 48 08 00 01        	movb	$0x1, 0x848cd(%rip)     # 0x181285270
1812009a3: eb 8b                       	jmp	0x181200930 <.luaTxt+0x1930>
1812009a5: 56                          	pushq	%rsi
1812009a6: 57                          	pushq	%rdi
1812009a7: 48 89 c8                    	movq	%rcx, %rax
1812009aa: 48 85 d2                    	testq	%rdx, %rdx
1812009ad: 74 0b                       	je	0x1812009ba <.luaTxt+0x19ba>
1812009af: 80 3a 00                    	cmpb	$0x0, (%rdx)
1812009b2: 74 06                       	je	0x1812009ba <.luaTxt+0x19ba>
1812009b4: 80 7a 18 00                 	cmpb	$0x0, 0x18(%rdx)
1812009b8: 74 0e                       	je	0x1812009c8 <.luaTxt+0x19c8>
1812009ba: 48 05 80 ed 21 00           	addq	$0x21ed80, %rax         # imm = 0x21ED80
1812009c0: 48 89 d1                    	movq	%rdx, %rcx
1812009c3: 5f                          	popq	%rdi
1812009c4: 5e                          	popq	%rsi
1812009c5: 48 ff e0                    	jmpq	*%rax
1812009c8: 44 8b 42 08                 	movl	0x8(%rdx), %r8d
1812009cc: 45 85 c0                    	testl	%r8d, %r8d
1812009cf: 7e e9                       	jle	0x1812009ba <.luaTxt+0x19ba>
1812009d1: 8b 4a 10                    	movl	0x10(%rdx), %ecx
1812009d4: 48 83 f9 05                 	cmpq	$0x5, %rcx
1812009d8: 77 e0                       	ja	0x1812009ba <.luaTxt+0x19ba>
1812009da: 80 3d 8f 48 08 00 00        	cmpb	$0x0, 0x8488f(%rip)     # 0x181285270
1812009e1: 74 d7                       	je	0x1812009ba <.luaTxt+0x19ba>
1812009e3: 45 31 c9                    	xorl	%r9d, %r9d
1812009e6: 4c 8d 15 43 48 08 00        	leaq	0x84843(%rip), %r10     # 0x181285230
1812009ed: 47 8b 5c 8a 24              	movl	0x24(%r10,%r9,4), %r11d
1812009f2: 42 8b 74 8a 04              	movl	0x4(%rdx,%r9,4), %esi
1812009f7: 41 39 f3                    	cmpl	%esi, %r11d
1812009fa: 75 0a                       	jne	0x181200a06 <.luaTxt+0x1a06>
1812009fc: 49 83 f9 04                 	cmpq	$0x4, %r9
181200a00: 4d 8d 49 01                 	leaq	0x1(%r9), %r9
181200a04: 75 e7                       	jne	0x1812009ed <.luaTxt+0x19ed>
181200a06: 41 39 f3                    	cmpl	%esi, %r11d
181200a09: 75 af                       	jne	0x1812009ba <.luaTxt+0x19ba>
181200a0b: 44 8b 0d 56 48 08 00        	movl	0x84856(%rip), %r9d     # 0x181285268
181200a12: 44 3b 8a cc 00 00 00        	cmpl	0xcc(%rdx), %r9d
181200a19: 75 9f                       	jne	0x1812009ba <.luaTxt+0x19ba>
181200a1b: 4c 8d 90 4c 17 92 00        	leaq	0x92174c(%rax), %r10
181200a22: 41 bb ac 15 92 00           	movl	$0x9215ac, %r11d        # imm = 0x9215AC
181200a28: 45 31 c9                    	xorl	%r9d, %r9d
181200a2b: be a0 01 00 00              	movl	$0x1a0, %esi            # imm = 0x1A0
181200a30: 45 39 02                    	cmpl	%r8d, (%r10)
181200a33: 75 1a                       	jne	0x181200a4f <.luaTxt+0x1a4f>
181200a35: 41 8b 7a 04                 	movl	0x4(%r10), %edi
181200a39: 3b 7a 0c                    	cmpl	0xc(%rdx), %edi
181200a3c: 74 2b                       	je	0x181200a69 <.luaTxt+0x1a69>
181200a3e: 4d 85 c9                    	testq	%r9, %r9
181200a41: 75 0c                       	jne	0x181200a4f <.luaTxt+0x1a4f>
181200a43: 85 ff                       	testl	%edi, %edi
181200a45: 41 b9 00 00 00 00           	movl	$0x0, %r9d
181200a4b: 4d 0f 48 ca                 	cmovsq	%r10, %r9
181200a4f: 49 01 f2                    	addq	%rsi, %r10
181200a52: 49 01 f3                    	addq	%rsi, %r11
181200a55: 49 81 fb ac 19 93 00        	cmpq	$0x9319ac, %r11         # imm = 0x9319AC
181200a5c: 72 d2                       	jb	0x181200a30 <.luaTxt+0x1a30>
181200a5e: 4d 85 c9                    	testq	%r9, %r9
181200a61: 0f 84 53 ff ff ff           	je	0x1812009ba <.luaTxt+0x19ba>
181200a67: eb 03                       	jmp	0x181200a6c <.luaTxt+0x1a6c>
181200a69: 4d 89 d1                    	movq	%r10, %r9
181200a6c: 4c 8d 04 c9                 	leaq	(%rcx,%rcx,8), %r8
181200a70: 4f 8d 04 40                 	leaq	(%r8,%r8,2), %r8
181200a74: 49 01 c8                    	addq	%rcx, %r8
181200a77: 43 8b 8c 01 e0 00 00 00     	movl	0xe0(%r9,%r8), %ecx
181200a7f: 3b 4a 14                    	cmpl	0x14(%rdx), %ecx
181200a82: 0f 85 32 ff ff ff           	jne	0x1812009ba <.luaTxt+0x19ba>
181200a88: 8b 0d de 47 08 00           	movl	0x847de(%rip), %ecx     # 0x18128526c
181200a8e: e8 6d a8 fc ff              	callq	0x1811cb300
181200a93: 90                          	nop
181200a94: 90                          	nop
181200a95: 90                          	nop
181200a96: e9 1f ff ff ff              	jmp	0x1812009ba <.luaTxt+0x19ba>
181200a9b: e9 60 8a a6 00              	jmp	0x181c69500 <NLUpdateProfile+0x3d0>
181200aa0: 90                          	nop
181200aa1: 41 54                       	pushq	%r12
181200aa3: 56                          	pushq	%rsi
181200aa4: 57                          	pushq	%rdi
181200aa5: 55                          	pushq	%rbp
181200aa6: 53                          	pushq	%rbx
181200aa7: 48 81 ec a8 07 00 00        	subq	$0x7a8, %rsp            # imm = 0x7A8
181200aae: 66 0f 7f bc 24 90 07 00 00  	movdqa	%xmm7, 0x790(%rsp)
181200ab7: 66 0f 7f b4 24 80 07 00 00  	movdqa	%xmm6, 0x780(%rsp)
181200ac0: 48 89 ce                    	movq	%rcx, %rsi
181200ac3: 48 89 0d 36 45 00 00        	movq	%rcx, 0x4536(%rip)      # 0x181205000
181200aca: 48 8d 1d d7 2c 00 00        	leaq	0x2cd7(%rip), %rbx      # 0x1812037a8
181200ad1: 48 89 d9                    	movq	%rbx, %rcx
181200ad4: ff 96 80 b1 56 00           	callq	*0x56b180(%rsi)
181200ada: 4c 8b 05 1f 45 00 00        	movq	0x451f(%rip), %r8       # 0x181205000
181200ae1: 48 8d 15 fb 28 00 00        	leaq	0x28fb(%rip), %rdx      # 0x1812033e3
181200ae8: 48 89 c1                    	movq	%rax, %rcx
181200aeb: 41 ff 90 b0 b1 56 00        	callq	*0x56b1b0(%r8)
181200af2: 48 89 c7                    	movq	%rax, %rdi
181200af5: 48 8b 05 04 45 00 00        	movq	0x4504(%rip), %rax      # 0x181205000
181200afc: 48 89 d9                    	movq	%rbx, %rcx
181200aff: ff 90 80 b1 56 00           	callq	*0x56b180(%rax)
181200b05: 4c 8b 05 f4 44 00 00        	movq	0x44f4(%rip), %r8       # 0x181205000
181200b0c: 48 8d 15 df 28 00 00        	leaq	0x28df(%rip), %rdx      # 0x1812033f2
181200b13: 48 89 c1                    	movq	%rax, %rcx
181200b16: 41 ff 90 b0 b1 56 00        	callq	*0x56b1b0(%r8)
181200b1d: 49 89 c6                    	movq	%rax, %r14
181200b20: 48 8b 05 d9 44 00 00        	movq	0x44d9(%rip), %rax      # 0x181205000
181200b27: 48 89 d9                    	movq	%rbx, %rcx
181200b2a: ff 90 80 b1 56 00           	callq	*0x56b180(%rax)
181200b30: 4c 8b 05 c9 44 00 00        	movq	0x44c9(%rip), %r8       # 0x181205000
181200b37: 48 8d 15 c2 28 00 00        	leaq	0x28c2(%rip), %rdx      # 0x181203400
181200b3e: 48 89 c1                    	movq	%rax, %rcx
181200b41: 41 ff 90 b0 b1 56 00        	callq	*0x56b1b0(%r8)
181200b48: 48 85 ff                    	testq	%rdi, %rdi
181200b4b: 0f 84 5e 03 00 00           	je	0x181200eaf <.luaTxt+0x1eaf>
181200b51: 4d 85 f6                    	testq	%r14, %r14
181200b54: 0f 84 55 03 00 00           	je	0x181200eaf <.luaTxt+0x1eaf>
181200b5a: 48 89 c3                    	movq	%rax, %rbx
181200b5d: 48 85 c0                    	testq	%rax, %rax
181200b60: 0f 84 49 03 00 00           	je	0x181200eaf <.luaTxt+0x1eaf>
181200b66: 48 8d 0d 93 26 00 00        	leaq	0x2693(%rip), %rcx      # 0x181203200
181200b6d: 45 31 e4                    	xorl	%r12d, %r12d
181200b70: 31 d2                       	xorl	%edx, %edx
181200b72: ff 96 80 b5 56 00           	callq	*0x56b580(%rsi)
181200b78: 4c 8d 3d a1 26 00 00        	leaq	0x26a1(%rip), %r15      # 0x181203220
181200b7f: 4c 89 f9                    	movq	%r15, %rcx
181200b82: 31 d2                       	xorl	%edx, %edx
181200b84: 48 89 74 24 28              	movq	%rsi, 0x28(%rsp)
181200b89: ff 96 80 b5 56 00           	callq	*0x56b580(%rsi)
181200b8f: 43 0f b7 04 3c              	movzwl	(%r12,%r15), %eax
181200b94: 66 42 89 84 24 80 03 00 00  	movw	%ax, 0x380(%rsp,%r12)
181200b9d: 49 83 c4 02                 	addq	$0x2, %r12
181200ba1: 49 83 fc 26                 	cmpq	$0x26, %r12
181200ba5: 75 e8                       	jne	0x181200b8f <.luaTxt+0x1b8f>
181200ba7: 48 8d 8c 24 80 03 00 00     	leaq	0x380(%rsp), %rcx
181200baf: c7 41 26 5c 00 2a 00        	movl	$0x2a005c, 0x26(%rcx)   # imm = 0x2A005C
181200bb6: 66 c7 41 2a 00 00           	movw	$0x0, 0x2a(%rcx)
181200bbc: 48 8d 94 24 30 01 00 00     	leaq	0x130(%rsp), %rdx
181200bc4: ff d7                       	callq	*%rdi
181200bc6: c7 05 a8 46 09 00 00 00 00 00       	movl	$0x0, 0x946a8(%rip) # 0x181295278
181200bd0: c6 05 31 47 09 00 00        	movb	$0x0, 0x94731(%rip)     # 0x181295308
181200bd7: 48 83 f8 ff                 	cmpq	$-0x1, %rax
181200bdb: 0f 84 d3 04 00 00           	je	0x1812010b4 <.luaTxt+0x20b4>
181200be1: 49 89 c7                    	movq	%rax, %r15
181200be4: 66 0f ef f6                 	pxor	%xmm6, %xmm6
181200be8: 48 8d b4 24 b0 00 00 00     	leaq	0xb0(%rsp), %rsi
181200bf0: 48 8d 2d 81 46 08 00        	leaq	0x84681(%rip), %rbp     # 0x181285278
181200bf7: 66 0f 6f 3d 11 24 00 00     	movdqa	0x2411(%rip), %xmm7     # 0x181203010
181200bff: 4c 8d ac 24 30 01 00 00     	leaq	0x130(%rsp), %r13
181200c07: f6 84 24 30 01 00 00 10     	testb	$0x10, 0x130(%rsp)
181200c0f: 0f 85 83 02 00 00           	jne	0x181200e98 <.luaTxt+0x1e98>
181200c15: 31 d2                       	xorl	%edx, %edx
181200c17: 31 c0                       	xorl	%eax, %eax
181200c19: 44 0f b7 84 54 5c 01 00 00  	movzwl	0x15c(%rsp,%rdx,2), %r8d
181200c22: 45 85 c0                    	testl	%r8d, %r8d
181200c25: 0f 84 21 01 00 00           	je	0x181200d4c <.luaTxt+0x1d4c>
181200c2b: 44 89 c1                    	movl	%r8d, %ecx
181200c2e: 81 e1 00 fc 00 00           	andl	$0xfc00, %ecx           # imm = 0xFC00
181200c34: 81 f9 00 d8 00 00           	cmpl	$0xd800, %ecx           # imm = 0xD800
181200c3a: 74 2c                       	je	0x181200c68 <.luaTxt+0x1c68>
181200c3c: 81 f9 00 dc 00 00           	cmpl	$0xdc00, %ecx           # imm = 0xDC00
181200c42: 0f 84 50 02 00 00           	je	0x181200e98 <.luaTxt+0x1e98>
181200c48: 41 b9 01 00 00 00           	movl	$0x1, %r9d
181200c4e: 41 81 f8 80 00 00 00        	cmpl	$0x80, %r8d
181200c55: 72 60                       	jb	0x181200cb7 <.luaTxt+0x1cb7>
181200c57: 41 b9 02 00 00 00           	movl	$0x2, %r9d
181200c5d: 41 81 f8 00 08 00 00        	cmpl	$0x800, %r8d            # imm = 0x800
181200c64: 73 40                       	jae	0x181200ca6 <.luaTxt+0x1ca6>
181200c66: eb 4f                       	jmp	0x181200cb7 <.luaTxt+0x1cb7>
181200c68: 48 81 fa 03 01 00 00        	cmpq	$0x103, %rdx            # imm = 0x103
181200c6f: 0f 84 23 02 00 00           	je	0x181200e98 <.luaTxt+0x1e98>
181200c75: 0f b7 8c 54 5e 01 00 00     	movzwl	0x15e(%rsp,%rdx,2), %ecx
181200c7d: 44 8d 89 00 20 00 00        	leal	0x2000(%rcx), %r9d
181200c84: 45 0f b7 c9                 	movzwl	%r9w, %r9d
181200c88: 41 81 f9 00 fc 00 00        	cmpl	$0xfc00, %r9d           # imm = 0xFC00
181200c8f: 0f 82 03 02 00 00           	jb	0x181200e98 <.luaTxt+0x1e98>
181200c95: 48 ff c2                    	incq	%rdx
181200c98: 41 c1 e0 0a                 	shll	$0xa, %r8d
181200c9c: 41 01 c8                    	addl	%ecx, %r8d
181200c9f: 41 81 c0 00 24 a0 fc        	addl	$0xfca02400, %r8d       # imm = 0xFCA02400
181200ca6: 41 81 f8 00 00 01 00        	cmpl	$0x10000, %r8d          # imm = 0x10000
181200cad: 41 b9 04 00 00 00           	movl	$0x4, %r9d
181200cb3: 49 83 d9 00                 	sbbq	$0x0, %r9
181200cb7: 49 8d 0c 01                 	leaq	(%r9,%rax), %rcx
181200cbb: 48 83 f9 7f                 	cmpq	$0x7f, %rcx
181200cbf: 0f 87 d3 01 00 00           	ja	0x181200e98 <.luaTxt+0x1e98>
181200cc5: 49 83 f9 03                 	cmpq	$0x3, %r9
181200cc9: 74 1e                       	je	0x181200ce9 <.luaTxt+0x1ce9>
181200ccb: 49 83 f9 02                 	cmpq	$0x2, %r9
181200ccf: 74 10                       	je	0x181200ce1 <.luaTxt+0x1ce1>
181200cd1: 49 83 f9 01                 	cmpq	$0x1, %r9
181200cd5: 75 1a                       	jne	0x181200cf1 <.luaTxt+0x1cf1>
181200cd7: 44 88 44 04 30              	movb	%r8b, 0x30(%rsp,%rax)
181200cdc: 48 ff c0                    	incq	%rax
181200cdf: eb 5b                       	jmp	0x181200d3c <.luaTxt+0x1d3c>
181200ce1: 41 bb c0 00 00 00           	movl	$0xc0, %r11d
181200ce7: eb 0e                       	jmp	0x181200cf7 <.luaTxt+0x1cf7>
181200ce9: 41 bb e0 00 00 00           	movl	$0xe0, %r11d
181200cef: eb 06                       	jmp	0x181200cf7 <.luaTxt+0x1cf7>
181200cf1: 41 bb f0 00 00 00           	movl	$0xf0, %r11d
181200cf7: 4d 8d 51 ff                 	leaq	-0x1(%r9), %r10
181200cfb: 43 8d 0c 12                 	leal	(%r10,%r10), %ecx
181200cff: 8d 0c 49                    	leal	(%rcx,%rcx,2), %ecx
181200d02: 45 89 c4                    	movl	%r8d, %r12d
181200d05: 41 d3 ec                    	shrl	%cl, %r12d
181200d08: 45 09 dc                    	orl	%r11d, %r12d
181200d0b: 44 88 64 04 30              	movb	%r12b, 0x30(%rsp,%rax)
181200d10: 48 ff c0                    	incq	%rax
181200d13: 43 8d 0c 49                 	leal	(%r9,%r9,2), %ecx
181200d17: 8d 0c 4d f4 ff ff ff        	leal	-0xc(,%rcx,2), %ecx
181200d1e: 45 89 c1                    	movl	%r8d, %r9d
181200d21: 41 d3 e9                    	shrl	%cl, %r9d
181200d24: 41 80 e1 3f                 	andb	$0x3f, %r9b
181200d28: 41 80 c9 80                 	orb	$-0x80, %r9b
181200d2c: 44 88 4c 04 30              	movb	%r9b, 0x30(%rsp,%rax)
181200d31: 48 ff c0                    	incq	%rax
181200d34: 83 c1 fa                    	addl	$-0x6, %ecx
181200d37: 49 ff ca                    	decq	%r10
181200d3a: 75 e2                       	jne	0x181200d1e <.luaTxt+0x1d1e>
181200d3c: 48 ff c2                    	incq	%rdx
181200d3f: 48 81 fa 04 01 00 00        	cmpq	$0x104, %rdx            # imm = 0x104
181200d46: 0f 82 cd fe ff ff           	jb	0x181200c19 <.luaTxt+0x1c19>
181200d4c: c6 44 04 30 00              	movb	$0x0, 0x30(%rsp,%rax)
181200d51: 31 c9                       	xorl	%ecx, %ecx
181200d53: 66 0f 6f 44 0c 30           	movdqa	0x30(%rsp,%rcx), %xmm0
181200d59: 66 0f 74 c6                 	pcmpeqb	%xmm6, %xmm0
181200d5d: 66 0f d7 c0                 	pmovmskb	%xmm0, %eax
181200d61: 85 c0                       	testl	%eax, %eax
181200d63: 75 14                       	jne	0x181200d79 <.luaTxt+0x1d79>
181200d65: 48 83 c1 10                 	addq	$0x10, %rcx
181200d69: 48 81 f9 80 00 00 00        	cmpq	$0x80, %rcx
181200d70: 75 e1                       	jne	0x181200d53 <.luaTxt+0x1d53>
181200d72: b8 80 00 00 00              	movl	$0x80, %eax
181200d77: eb 48                       	jmp	0x181200dc1 <.luaTxt+0x1dc1>
181200d79: 66 0f db c7                 	pand	%xmm7, %xmm0
181200d7d: 66 0f 70 c8 ee              	pshufd	$0xee, %xmm0, %xmm1     # xmm1 = xmm0[2,3,2,3]
181200d82: 66 0f de c8                 	pmaxub	%xmm0, %xmm1
181200d86: 66 0f 70 c1 55              	pshufd	$0x55, %xmm1, %xmm0     # xmm0 = xmm1[1,1,1,1]
181200d8b: 66 0f de c1                 	pmaxub	%xmm1, %xmm0
181200d8f: 66 0f 6f c8                 	movdqa	%xmm0, %xmm1
181200d93: 66 0f 72 d1 10              	psrld	$0x10, %xmm1
181200d98: 66 0f de c8                 	pmaxub	%xmm0, %xmm1
181200d9c: 66 0f 6f c1                 	movdqa	%xmm1, %xmm0
181200da0: 66 0f 71 d0 08              	psrlw	$0x8, %xmm0
181200da5: 66 0f de c1                 	pmaxub	%xmm1, %xmm0
181200da9: 66 0f 7e c0                 	movd	%xmm0, %eax
181200dad: b2 10                       	movb	$0x10, %dl
181200daf: 28 c2                       	subb	%al, %dl
181200db1: 0f b6 c2                    	movzbl	%dl, %eax
181200db4: 48 01 c8                    	addq	%rcx, %rax
181200db7: 48 83 f8 05                 	cmpq	$0x5, %rax
181200dbb: 0f 82 d7 00 00 00           	jb	0x181200e98 <.luaTxt+0x1e98>
181200dc1: 80 7c 04 2c 2e              	cmpb	$0x2e, 0x2c(%rsp,%rax)
181200dc6: 0f 85 cc 00 00 00           	jne	0x181200e98 <.luaTxt+0x1e98>
181200dcc: 0f b6 4c 04 2d              	movzbl	0x2d(%rsp,%rax), %ecx
181200dd1: 8d 51 bf                    	leal	-0x41(%rcx), %edx
181200dd4: 44 8d 41 20                 	leal	0x20(%rcx), %r8d
181200dd8: 80 fa 1a                    	cmpb	$0x1a, %dl
181200ddb: 41 0f b6 d0                 	movzbl	%r8b, %edx
181200ddf: 0f 43 d1                    	cmovael	%ecx, %edx
181200de2: 80 fa 6c                    	cmpb	$0x6c, %dl
181200de5: 0f 85 ad 00 00 00           	jne	0x181200e98 <.luaTxt+0x1e98>
181200deb: 0f b6 4c 04 2e              	movzbl	0x2e(%rsp,%rax), %ecx
181200df0: 8d 51 bf                    	leal	-0x41(%rcx), %edx
181200df3: 44 8d 41 20                 	leal	0x20(%rcx), %r8d
181200df7: 80 fa 1a                    	cmpb	$0x1a, %dl
181200dfa: 41 0f b6 d0                 	movzbl	%r8b, %edx
181200dfe: 0f 43 d1                    	cmovael	%ecx, %edx
181200e01: 80 fa 75                    	cmpb	$0x75, %dl
181200e04: 0f 85 8e 00 00 00           	jne	0x181200e98 <.luaTxt+0x1e98>
181200e0a: 0f b6 4c 04 2f              	movzbl	0x2f(%rsp,%rax), %ecx
181200e0f: 8d 51 bf                    	leal	-0x41(%rcx), %edx
181200e12: 44 8d 41 20                 	leal	0x20(%rcx), %r8d
181200e16: 80 fa 1a                    	cmpb	$0x1a, %dl
181200e19: 41 0f b6 d0                 	movzbl	%r8b, %edx
181200e1d: 0f 43 d1                    	cmovael	%ecx, %edx
181200e20: 80 fa 61                    	cmpb	$0x61, %dl
181200e23: 75 73                       	jne	0x181200e98 <.luaTxt+0x1e98>
181200e25: c6 44 04 2c 00              	movb	$0x0, 0x2c(%rsp,%rax)
181200e2a: 48 89 f1                    	movq	%rsi, %rcx
181200e2d: 48 8d 54 24 30              	leaq	0x30(%rsp), %rdx
181200e32: e8 1a ef ff ff              	callq	0x1811ffd51 <.luaTxt+0xd51>
181200e37: 84 c0                       	testb	%al, %al
181200e39: 74 5d                       	je	0x181200e98 <.luaTxt+0x1e98>
181200e3b: 8b 05 37 44 09 00           	movl	0x94437(%rip), %eax     # 0x181295278
181200e41: 48 3d 00 02 00 00           	cmpq	$0x200, %rax            # imm = 0x200
181200e47: 0f 83 93 00 00 00           	jae	0x181200ee0 <.luaTxt+0x1ee0>
181200e4d: 8d 48 01                    	leal	0x1(%rax), %ecx
181200e50: 89 0d 22 44 09 00           	movl	%ecx, 0x94422(%rip)     # 0x181295278
181200e56: 48 c1 e0 07                 	shlq	$0x7, %rax
181200e5a: 48 01 e8                    	addq	%rbp, %rax
181200e5d: 31 c9                       	xorl	%ecx, %ecx
181200e5f: 80 bc 0c b0 00 00 00 00     	cmpb	$0x0, 0xb0(%rsp,%rcx)
181200e67: 74 10                       	je	0x181200e79 <.luaTxt+0x1e79>
181200e69: 48 ff c1                    	incq	%rcx
181200e6c: 48 83 f9 7f                 	cmpq	$0x7f, %rcx
181200e70: 75 ed                       	jne	0x181200e5f <.luaTxt+0x1e5f>
181200e72: b9 7f 00 00 00              	movl	$0x7f, %ecx
181200e77: eb 05                       	jmp	0x181200e7e <.luaTxt+0x1e7e>
181200e79: 48 85 c9                    	testq	%rcx, %rcx
181200e7c: 74 2d                       	je	0x181200eab <.luaTxt+0x1eab>
181200e7e: 31 d2                       	xorl	%edx, %edx
181200e80: 44 8a 84 14 b0 00 00 00     	movb	0xb0(%rsp,%rdx), %r8b
181200e88: 44 88 04 10                 	movb	%r8b, (%rax,%rdx)
181200e8c: 48 ff c2                    	incq	%rdx
181200e8f: 48 39 d1                    	cmpq	%rdx, %rcx
181200e92: 75 ec                       	jne	0x181200e80 <.luaTxt+0x1e80>
181200e94: c6 04 08 00                 	movb	$0x0, (%rax,%rcx)
181200e98: 4c 89 f9                    	movq	%r15, %rcx
181200e9b: 4c 89 ea                    	movq	%r13, %rdx
181200e9e: 41 ff d6                    	callq	*%r14
181200ea1: 85 c0                       	testl	%eax, %eax
181200ea3: 0f 85 5e fd ff ff           	jne	0x181200c07 <.luaTxt+0x1c07>
181200ea9: eb 58                       	jmp	0x181200f03 <.luaTxt+0x1f03>
181200eab: 31 c9                       	xorl	%ecx, %ecx
181200ead: eb e5                       	jmp	0x181200e94 <.luaTxt+0x1e94>
181200eaf: 31 c0                       	xorl	%eax, %eax
181200eb1: 48 8d 0d 52 25 00 00        	leaq	0x2552(%rip), %rcx      # 0x18120340a
181200eb8: 48 8d 15 b9 43 08 00        	leaq	0x843b9(%rip), %rdx     # 0x181285278
181200ebf: 44 8a 04 08                 	movb	(%rax,%rcx), %r8b
181200ec3: 44 88 84 10 90 00 01 00     	movb	%r8b, 0x10090(%rax,%rdx)
181200ecb: 48 ff c0                    	incq	%rax
181200ece: 48 83 f8 24                 	cmpq	$0x24, %rax
181200ed2: 75 eb                       	jne	0x181200ebf <.luaTxt+0x1ebf>
181200ed4: c6 05 51 44 09 00 00        	movb	$0x0, 0x94451(%rip)     # 0x18129532c
181200edb: e9 09 02 00 00              	jmp	0x1812010e9 <.luaTxt+0x20e9>
181200ee0: 31 c0                       	xorl	%eax, %eax
181200ee2: 48 8d 0d 46 25 00 00        	leaq	0x2546(%rip), %rcx      # 0x18120342f
181200ee9: 8a 14 08                    	movb	(%rax,%rcx), %dl
181200eec: 88 94 28 90 00 01 00        	movb	%dl, 0x10090(%rax,%rbp)
181200ef3: 48 ff c0                    	incq	%rax
181200ef6: 48 83 f8 1e                 	cmpq	$0x1e, %rax
181200efa: 75 ed                       	jne	0x181200ee9 <.luaTxt+0x1ee9>
181200efc: c6 05 23 44 09 00 00        	movb	$0x0, 0x94423(%rip)     # 0x181295326
181200f03: 4c 89 f9                    	movq	%r15, %rcx
181200f06: ff d3                       	callq	*%rbx
181200f08: 83 3d 69 43 09 00 02        	cmpl	$0x2, 0x94369(%rip)     # 0x181295278
181200f0f: 0f 82 9f 01 00 00           	jb	0x1812010b4 <.luaTxt+0x20b4>
181200f15: b8 01 00 00 00              	movl	$0x1, %eax
181200f1a: 48 8d 0d d7 43 08 00        	leaq	0x843d7(%rip), %rcx     # 0x1812852f8
181200f21: 48 8d 15 51 43 08 00        	leaq	0x84351(%rip), %rdx     # 0x181285279
181200f28: 45 31 c9                    	xorl	%r9d, %r9d
181200f2b: 42 80 3c 09 00              	cmpb	$0x0, (%rcx,%r9)
181200f30: 74 11                       	je	0x181200f43 <.luaTxt+0x1f43>
181200f32: 49 ff c1                    	incq	%r9
181200f35: 49 83 f9 7f                 	cmpq	$0x7f, %r9
181200f39: 75 f0                       	jne	0x181200f2b <.luaTxt+0x1f2b>
181200f3b: 41 b9 7f 00 00 00           	movl	$0x7f, %r9d
181200f41: eb 09                       	jmp	0x181200f4c <.luaTxt+0x1f4c>
181200f43: 4d 85 c9                    	testq	%r9, %r9
181200f46: 0f 84 5b 01 00 00           	je	0x1812010a7 <.luaTxt+0x20a7>
181200f4c: 45 31 d2                    	xorl	%r10d, %r10d
181200f4f: 46 8a 1c 11                 	movb	(%rcx,%r10), %r11b
181200f53: 46 88 5c 14 30              	movb	%r11b, 0x30(%rsp,%r10)
181200f58: 49 ff c2                    	incq	%r10
181200f5b: 4d 39 d1                    	cmpq	%r10, %r9
181200f5e: 75 ef                       	jne	0x181200f4f <.luaTxt+0x1f4f>
181200f60: 42 c6 44 0c 30 00           	movb	$0x0, 0x30(%rsp,%r9)
181200f66: 49 89 ca                    	movq	%rcx, %r10
181200f69: 49 89 d3                    	movq	%rdx, %r11
181200f6c: 49 89 c1                    	movq	%rax, %r9
181200f6f: 49 8d 59 ff                 	leaq	-0x1(%r9), %rbx
181200f73: 49 89 de                    	movq	%rbx, %r14
181200f76: 49 c1 e6 07                 	shlq	$0x7, %r14
181200f7a: 45 8a 3c 2e                 	movb	(%r14,%rbp), %r15b
181200f7e: 45 84 ff                    	testb	%r15b, %r15b
181200f81: 74 51                       	je	0x181200fd4 <.luaTxt+0x1fd4>
181200f83: 4d 89 dc                    	movq	%r11, %r12
181200f86: 4c 8d 74 24 30              	leaq	0x30(%rsp), %r14
181200f8b: 45 8d 6f bf                 	leal	-0x41(%r15), %r13d
181200f8f: 41 8d 77 20                 	leal	0x20(%r15), %esi
181200f93: 41 80 fd 1a                 	cmpb	$0x1a, %r13b
181200f97: 45 0f b6 ef                 	movzbl	%r15b, %r13d
181200f9b: 40 0f b6 f6                 	movzbl	%sil, %esi
181200f9f: 41 0f 43 f5                 	cmovael	%r13d, %esi
181200fa3: 45 0f b6 2e                 	movzbl	(%r14), %r13d
181200fa7: 45 8d 45 bf                 	leal	-0x41(%r13), %r8d
181200fab: 41 8d 7d 20                 	leal	0x20(%r13), %edi
181200faf: 41 80 f8 1a                 	cmpb	$0x1a, %r8b
181200fb3: 44 0f b6 c7                 	movzbl	%dil, %r8d
181200fb7: 45 0f 43 c5                 	cmovael	%r13d, %r8d
181200fbb: 44 38 c6                    	cmpb	%r8b, %sil
181200fbe: 75 1c                       	jne	0x181200fdc <.luaTxt+0x1fdc>
181200fc0: 49 ff c6                    	incq	%r14
181200fc3: 45 8a 3c 24                 	movb	(%r12), %r15b
181200fc7: 49 ff c4                    	incq	%r12
181200fca: 45 84 ff                    	testb	%r15b, %r15b
181200fcd: 75 bc                       	jne	0x181200f8b <.luaTxt+0x1f8b>
181200fcf: 45 31 ff                    	xorl	%r15d, %r15d
181200fd2: eb 08                       	jmp	0x181200fdc <.luaTxt+0x1fdc>
181200fd4: 45 31 ff                    	xorl	%r15d, %r15d
181200fd7: 4c 8d 74 24 30              	leaq	0x30(%rsp), %r14
181200fdc: 45 8d 47 bf                 	leal	-0x41(%r15), %r8d
181200fe0: 41 8d 77 20                 	leal	0x20(%r15), %esi
181200fe4: 41 80 f8 1a                 	cmpb	$0x1a, %r8b
181200fe8: 45 0f b6 c7                 	movzbl	%r15b, %r8d
181200fec: 40 0f b6 f6                 	movzbl	%sil, %esi
181200ff0: 41 0f 43 f0                 	cmovael	%r8d, %esi
181200ff4: 45 0f b6 06                 	movzbl	(%r14), %r8d
181200ff8: 41 8d 78 bf                 	leal	-0x41(%r8), %edi
181200ffc: 45 8d 70 20                 	leal	0x20(%r8), %r14d
181201000: 40 80 ff 1a                 	cmpb	$0x1a, %dil
181201004: 41 0f b6 fe                 	movzbl	%r14b, %edi
181201008: 41 0f 43 f8                 	cmovael	%r8d, %edi
18120100c: 40 38 fe                    	cmpb	%dil, %sil
18120100f: 76 34                       	jbe	0x181201045 <.luaTxt+0x2045>
181201011: 49 c7 c1 80 ff ff ff        	movq	$-0x80, %r9
181201018: f3 43 0f 6f 04 0a           	movdqu	(%r10,%r9), %xmm0
18120101e: f3 43 0f 7f 84 0a 80 00 00 00       	movdqu	%xmm0, 0x80(%r10,%r9)
181201028: 49 83 c1 10                 	addq	$0x10, %r9
18120102c: 75 ea                       	jne	0x181201018 <.luaTxt+0x2018>
18120102e: 49 83 c3 80                 	addq	$-0x80, %r11
181201032: 49 83 c2 80                 	addq	$-0x80, %r10
181201036: 49 89 d9                    	movq	%rbx, %r9
181201039: 48 85 db                    	testq	%rbx, %rbx
18120103c: 0f 85 2d ff ff ff           	jne	0x181200f6f <.luaTxt+0x1f6f>
181201042: 45 31 c9                    	xorl	%r9d, %r9d
181201045: 49 c1 e1 07                 	shlq	$0x7, %r9
181201049: 49 01 e9                    	addq	%rbp, %r9
18120104c: 45 31 d2                    	xorl	%r10d, %r10d
18120104f: 42 80 7c 14 30 00           	cmpb	$0x0, 0x30(%rsp,%r10)
181201055: 74 11                       	je	0x181201068 <.luaTxt+0x2068>
181201057: 49 ff c2                    	incq	%r10
18120105a: 49 83 fa 7f                 	cmpq	$0x7f, %r10
18120105e: 75 ef                       	jne	0x18120104f <.luaTxt+0x204f>
181201060: 41 ba 7f 00 00 00           	movl	$0x7f, %r10d
181201066: eb 05                       	jmp	0x18120106d <.luaTxt+0x206d>
181201068: 4d 85 d2                    	testq	%r10, %r10
18120106b: 74 42                       	je	0x1812010af <.luaTxt+0x20af>
18120106d: 45 31 db                    	xorl	%r11d, %r11d
181201070: 46 8a 44 1c 30              	movb	0x30(%rsp,%r11), %r8b
181201075: 47 88 04 19                 	movb	%r8b, (%r9,%r11)
181201079: 49 ff c3                    	incq	%r11
18120107c: 4d 39 da                    	cmpq	%r11, %r10
18120107f: 75 ef                       	jne	0x181201070 <.luaTxt+0x2070>
181201081: 43 c6 04 11 00              	movb	$0x0, (%r9,%r10)
181201086: 48 ff c0                    	incq	%rax
181201089: 44 8b 05 e8 41 09 00        	movl	0x941e8(%rip), %r8d     # 0x181295278
181201090: 41 b9 80 00 00 00           	movl	$0x80, %r9d
181201096: 4c 01 c9                    	addq	%r9, %rcx
181201099: 4c 01 ca                    	addq	%r9, %rdx
18120109c: 4c 39 c0                    	cmpq	%r8, %rax
18120109f: 0f 82 83 fe ff ff           	jb	0x181200f28 <.luaTxt+0x1f28>
1812010a5: eb 0d                       	jmp	0x1812010b4 <.luaTxt+0x20b4>
1812010a7: 45 31 c9                    	xorl	%r9d, %r9d
1812010aa: e9 b1 fe ff ff              	jmp	0x181200f60 <.luaTxt+0x1f60>
1812010af: 45 31 d2                    	xorl	%r10d, %r10d
1812010b2: eb cd                       	jmp	0x181201081 <.luaTxt+0x2081>
1812010b4: c6 05 f5 42 09 00 00        	movb	$0x0, 0x942f5(%rip)     # 0x1812953b0
1812010bb: b8 60 9f 09 00              	movl	$0x99f60, %eax          # imm = 0x99F60
1812010c0: 48 03 05 39 3f 00 00        	addq	0x3f39(%rip), %rax      # 0x181205000
1812010c7: ff d0                       	callq	*%rax
1812010c9: b0 01                       	movb	$0x1, %al
1812010cb: 88 05 df 42 09 00           	movb	%al, 0x942df(%rip)      # 0x1812953b0
1812010d1: 88 05 d1 42 09 00           	movb	%al, 0x942d1(%rip)      # 0x1812953a8
1812010d7: 48 8b 44 24 28              	movq	0x28(%rsp), %rax
1812010dc: ff 90 88 b1 56 00           	callq	*0x56b188(%rax)
1812010e2: 48 89 05 97 41 09 00        	movq	%rax, 0x94197(%rip)     # 0x181295280
1812010e9: 0f 28 b4 24 80 07 00 00     	movaps	0x780(%rsp), %xmm6
1812010f1: 0f 28 bc 24 90 07 00 00     	movaps	0x790(%rsp), %xmm7
1812010f9: 48 81 c4 a8 07 00 00        	addq	$0x7a8, %rsp            # imm = 0x7A8
181201100: 5b                          	popq	%rbx
181201101: 5d                          	popq	%rbp
181201102: 5f                          	popq	%rdi
181201103: 5e                          	popq	%rsi
181201104: 41 5c                       	popq	%r12
181201106: 41 5d                       	popq	%r13
181201108: 41 5e                       	popq	%r14
18120110a: 41 5f                       	popq	%r15
18120110c: c3                          	retq
18120110d: 8b 05 65 41 09 00           	movl	0x94165(%rip), %eax     # 0x181295278
181201113: c3                          	retq
181201114: 48 8d 05 5d 41 08 00        	leaq	0x8415d(%rip), %rax     # 0x181285278
18120111b: 89 ca                       	movl	%ecx, %edx
18120111d: 48 c1 e2 07                 	shlq	$0x7, %rdx
181201121: 48 01 c2                    	addq	%rax, %rdx
181201124: 31 c0                       	xorl	%eax, %eax
181201126: 3b 0d 4c 41 09 00           	cmpl	0x9414c(%rip), %ecx     # 0x181295278
18120112c: 48 0f 42 c2                 	cmovbq	%rdx, %rax
181201130: c3                          	retq
181201131: 56                          	pushq	%rsi
181201132: 57                          	pushq	%rdi
181201133: 53                          	pushq	%rbx
181201134: 48 83 ec 60                 	subq	$0x60, %rsp
181201138: 48 89 d7                    	movq	%rdx, %rdi
18120113b: 48 89 ce                    	movq	%rcx, %rsi
18120113e: 48 89 0d bb 3e 00 00        	movq	%rcx, 0x3ebb(%rip)      # 0x181205000
181201145: 48 89 d1                    	movq	%rdx, %rcx
181201148: e8 e4 de ff ff              	callq	0x1811ff031 <.luaTxt+0x31>
18120114d: 85 c0                       	testl	%eax, %eax
18120114f: 0f 84 df 00 00 00           	je	0x181201234 <.luaTxt+0x2234>
181201155: 48 8d 4c 24 20              	leaq	0x20(%rsp), %rcx
18120115a: 48 89 fa                    	movq	%rdi, %rdx
18120115d: e8 bc ee ff ff              	callq	0x18120001e <.luaTxt+0x101e>
181201162: 48 8d 5c 24 40              	leaq	0x40(%rsp), %rbx
181201167: 48 89 d9                    	movq	%rbx, %rcx
18120116a: 48 89 fa                    	movq	%rdi, %rdx
18120116d: e8 ac ee ff ff              	callq	0x18120001e <.luaTxt+0x101e>
181201172: b8 d0 9e 09 00              	movl	$0x99ed0, %eax          # imm = 0x99ED0
181201177: 48 03 05 82 3e 00 00        	addq	0x3e82(%rip), %rax      # 0x181205000
18120117e: 48 89 d9                    	movq	%rbx, %rcx
181201181: ff d0                       	callq	*%rax
181201183: 48 85 c0                    	testq	%rax, %rax
181201186: 74 69                       	je	0x1812011f1 <.luaTxt+0x21f1>
181201188: 80 78 48 00                 	cmpb	$0x0, 0x48(%rax)
18120118c: 74 63                       	je	0x1812011f1 <.luaTxt+0x21f1>
18120118e: 48 81 c6 f0 1a 07 00        	addq	$0x71af0, %rsi          # imm = 0x71AF0
181201195: 48 8d 4c 24 20              	leaq	0x20(%rsp), %rcx
18120119a: ff d6                       	callq	*%rsi
18120119c: 48 8d 74 24 40              	leaq	0x40(%rsp), %rsi
1812011a1: 48 89 f1                    	movq	%rsi, %rcx
1812011a4: 48 89 fa                    	movq	%rdi, %rdx
1812011a7: e8 72 ee ff ff              	callq	0x18120001e <.luaTxt+0x101e>
1812011ac: b8 d0 9e 09 00              	movl	$0x99ed0, %eax          # imm = 0x99ED0
1812011b1: 48 03 05 48 3e 00 00        	addq	0x3e48(%rip), %rax      # 0x181205000
1812011b8: 48 89 f1                    	movq	%rsi, %rcx
1812011bb: ff d0                       	callq	*%rax
1812011bd: 48 89 c1                    	movq	%rax, %rcx
1812011c0: b8 01 00 00 00              	movl	$0x1, %eax
1812011c5: 48 85 c9                    	testq	%rcx, %rcx
1812011c8: 74 6c                       	je	0x181201236 <.luaTxt+0x2236>
1812011ca: 48 89 ca                    	movq	%rcx, %rdx
1812011cd: c6 41 48 00                 	movb	$0x0, 0x48(%rcx)
1812011d1: 48 c7 41 60 00 00 00 00     	movq	$0x0, 0x60(%rcx)
1812011d9: 48 83 c1 50                 	addq	$0x50, %rcx
1812011dd: 48 83 7a 68 10              	cmpq	$0x10, 0x68(%rdx)
1812011e2: 72 08                       	jb	0x1812011ec <.luaTxt+0x21ec>
1812011e4: 48 8b 09                    	movq	(%rcx), %rcx
1812011e7: 48 85 c9                    	testq	%rcx, %rcx
1812011ea: 74 4a                       	je	0x181201236 <.luaTxt+0x2236>
1812011ec: c6 01 00                    	movb	$0x0, (%rcx)
1812011ef: eb 45                       	jmp	0x181201236 <.luaTxt+0x2236>
1812011f1: 48 81 c6 50 ad 09 00        	addq	$0x9ad50, %rsi          # imm = 0x9AD50
1812011f8: 48 8d 4c 24 20              	leaq	0x20(%rsp), %rcx
1812011fd: ff d6                       	callq	*%rsi
1812011ff: 84 c0                       	testb	%al, %al
181201201: 75 2c                       	jne	0x18120122f <.luaTxt+0x222f>
181201203: 31 c9                       	xorl	%ecx, %ecx
181201205: 48 8d 15 42 22 00 00        	leaq	0x2242(%rip), %rdx      # 0x18120344e
18120120c: 4c 8d 05 65 40 08 00        	leaq	0x84065(%rip), %r8      # 0x181285278
181201213: 44 8a 0c 11                 	movb	(%rcx,%rdx), %r9b
181201217: 46 88 8c 01 90 00 01 00     	movb	%r9b, 0x10090(%rcx,%r8)
18120121f: 48 ff c1                    	incq	%rcx
181201222: 48 83 f9 34                 	cmpq	$0x34, %rcx
181201226: 75 eb                       	jne	0x181201213 <.luaTxt+0x2213>
181201228: c6 05 0d 41 09 00 00        	movb	$0x0, 0x9410d(%rip)     # 0x18129533c
18120122f: 0f b6 c0                    	movzbl	%al, %eax
181201232: eb 02                       	jmp	0x181201236 <.luaTxt+0x2236>
181201234: 31 c0                       	xorl	%eax, %eax
181201236: 48 83 c4 60                 	addq	$0x60, %rsp
18120123a: 5b                          	popq	%rbx
18120123b: 5f                          	popq	%rdi
18120123c: 5e                          	popq	%rsi
18120123d: c3                          	retq
18120123e: 41 57                       	pushq	%r15
181201240: 41 56                       	pushq	%r14
181201242: 41 55                       	pushq	%r13
181201244: 41 54                       	pushq	%r12
181201246: 56                          	pushq	%rsi
181201247: 57                          	pushq	%rdi
181201248: 55                          	pushq	%rbp
181201249: 53                          	pushq	%rbx
18120124a: 48 81 ec 58 02 00 00        	subq	$0x258, %rsp            # imm = 0x258
181201251: 44 0f 29 ac 24 40 02 00 00  	movaps	%xmm13, 0x240(%rsp)
18120125a: 44 0f 29 a4 24 30 02 00 00  	movaps	%xmm12, 0x230(%rsp)
181201263: 44 0f 29 9c 24 20 02 00 00  	movaps	%xmm11, 0x220(%rsp)
18120126c: 44 0f 29 94 24 10 02 00 00  	movaps	%xmm10, 0x210(%rsp)
181201275: 44 0f 29 8c 24 00 02 00 00  	movaps	%xmm9, 0x200(%rsp)
18120127e: 44 0f 29 84 24 f0 01 00 00  	movaps	%xmm8, 0x1f0(%rsp)
181201287: 0f 29 bc 24 e0 01 00 00     	movaps	%xmm7, 0x1e0(%rsp)
18120128f: 0f 29 b4 24 d0 01 00 00     	movaps	%xmm6, 0x1d0(%rsp)
181201297: 48 89 ce                    	movq	%rcx, %rsi
18120129a: 48 89 0d 5f 3d 00 00        	movq	%rcx, 0x3d5f(%rip)      # 0x181205000
1812012a1: 48 8b b9 50 0a ca 00        	movq	0xca0a50(%rcx), %rdi
1812012a8: 48 8b 87 f8 14 00 00        	movq	0x14f8(%rdi), %rax
1812012af: 31 c9                       	xorl	%ecx, %ecx
1812012b1: 0f 10 84 0f e8 1e 00 00     	movups	0x1ee8(%rdi,%rcx), %xmm0
1812012b9: 0f 29 44 0c 70              	movaps	%xmm0, 0x70(%rsp,%rcx)
1812012be: 48 83 c1 10                 	addq	$0x10, %rcx
1812012c2: 48 83 f9 50                 	cmpq	$0x50, %rcx
1812012c6: 75 e9                       	jne	0x1812012b1 <.luaTxt+0x22b1>
1812012c8: f3 0f 10 b8 1c 01 00 00     	movss	0x11c(%rax), %xmm7
1812012d0: f2 0f 10 b0 18 01 00 00     	movsd	0x118(%rax), %xmm6
1812012d8: f3 44 0f 10 80 80 02 00 00  	movss	0x280(%rax), %xmm8
1812012e1: ff 96 88 b1 56 00           	callq	*0x56b188(%rsi)
1812012e7: 80 3d ba 40 09 00 01        	cmpb	$0x1, 0x940ba(%rip)     # 0x1812953a8
1812012ee: 75 18                       	jne	0x181201308 <.luaTxt+0x2308>
1812012f0: f6 05 b9 40 09 00 01        	testb	$0x1, 0x940b9(%rip)     # 0x1812953b0
1812012f7: 74 0f                       	je	0x181201308 <.luaTxt+0x2308>
1812012f9: 48 2b 05 80 3f 09 00        	subq	0x93f80(%rip), %rax     # 0x181295280
181201300: 48 3d e8 03 00 00           	cmpq	$0x3e8, %rax            # imm = 0x3E8
181201306: 72 08                       	jb	0x181201310 <.luaTxt+0x2310>
181201308: 48 89 f1                    	movq	%rsi, %rcx
18120130b: e8 8b f7 ff ff              	callq	0x181200a9b <.luaTxt+0x1a9b>
181201310: f3 0f 10 05 08 1d 00 00     	movss	0x1d08(%rip), %xmm0     # 0x181203020
181201318: f3 41 0f 58 c0              	addss	%xmm8, %xmm0
18120131d: 48 8b 05 dc 3c 00 00        	movq	0x3cdc(%rip), %rax      # 0x181205000
181201324: 48 8b 88 50 0a ca 00        	movq	0xca0a50(%rax), %rcx
18120132b: 48 8b 89 f8 14 00 00        	movq	0x14f8(%rcx), %rcx
181201332: f3 0f 11 81 18 01 00 00     	movss	%xmm0, 0x118(%rcx)
18120133a: f3 0f 11 b9 1c 01 00 00     	movss	%xmm7, 0x11c(%rcx)
181201342: c6 81 59 01 00 00 01        	movb	$0x1, 0x159(%rcx)
181201349: 8b 88 38 0f 96 00           	movl	0x960f38(%rax), %ecx
18120134f: 48 05 f0 87 32 00           	addq	$0x3287f0, %rax         # imm = 0x3287F0
181201355: 89 4c 24 20                 	movl	%ecx, 0x20(%rsp)
181201359: c6 44 24 28 00              	movb	$0x0, 0x28(%rsp)
18120135e: 48 8d 0d 1e 21 00 00        	leaq	0x211e(%rip), %rcx      # 0x181203483
181201365: 48 8d 15 0b 22 00 00        	leaq	0x220b(%rip), %rdx      # 0x181203577
18120136c: 4c 8d 05 2d 21 00 00        	leaq	0x212d(%rip), %r8       # 0x1812034a0
181201373: 45 31 c9                    	xorl	%r9d, %r9d
181201376: ff d0                       	callq	*%rax
181201378: 84 c0                       	testb	%al, %al
18120137a: 74 08                       	je	0x181201384 <.luaTxt+0x2384>
18120137c: 48 89 f1                    	movq	%rsi, %rcx
18120137f: e8 17 f7 ff ff              	callq	0x181200a9b <.luaTxt+0x1a9b>
181201384: f3 44 0f 58 05 97 1c 00 00  	addss	0x1c97(%rip), %xmm8     # 0x181203024
18120138d: 48 8b 05 6c 3c 00 00        	movq	0x3c6c(%rip), %rax      # 0x181205000
181201394: 48 8b 88 50 0a ca 00        	movq	0xca0a50(%rax), %rcx
18120139b: 48 8b 89 f8 14 00 00        	movq	0x14f8(%rcx), %rcx
1812013a2: f3 44 0f 11 81 18 01 00 00  	movss	%xmm8, 0x118(%rcx)
1812013ab: f3 0f 11 b9 1c 01 00 00     	movss	%xmm7, 0x11c(%rcx)
1812013b3: c6 81 59 01 00 00 01        	movb	$0x1, 0x159(%rcx)
1812013ba: 8b 88 38 0f 96 00           	movl	0x960f38(%rax), %ecx
1812013c0: 48 05 f0 87 32 00           	addq	$0x3287f0, %rax         # imm = 0x3287F0
1812013c6: 89 4c 24 20                 	movl	%ecx, 0x20(%rsp)
1812013ca: c6 44 24 28 00              	movb	$0x0, 0x28(%rsp)
1812013cf: 48 8d 0d b0 21 00 00        	leaq	0x21b0(%rip), %rcx      # 0x181203586
1812013d6: 48 8d 15 59 22 00 00        	leaq	0x2259(%rip), %rdx      # 0x181203636
1812013dd: 4c 8d 05 fc 67 56 ff        	leaq	-0xa99804(%rip), %r8    # 0x180767be0
1812013e4: 45 31 c9                    	xorl	%r9d, %r9d
1812013e7: ff d0                       	callq	*%rax
1812013e9: 84 c0                       	testb	%al, %al
1812013eb: 74 0e                       	je	0x1812013fb <.luaTxt+0x23fb>
1812013ed: 48 8d 0d 54 22 00 00        	leaq	0x2254(%rip), %rcx      # 0x181203648
1812013f4: b2 01                       	movb	$0x1, %dl
1812013f6: e8 f1 ed ff ff              	callq	0x1812001ec <.luaTxt+0x11ec>
1812013fb: 48 8b 05 fe 3b 00 00        	movq	0x3bfe(%rip), %rax      # 0x181205000
181201402: 48 8b 80 50 0a ca 00        	movq	0xca0a50(%rax), %rax
181201409: 48 8b 80 f8 14 00 00        	movq	0x14f8(%rax), %rax
181201410: 0f 58 35 19 1c 00 00        	addps	0x1c19(%rip), %xmm6     # 0x181203030
181201417: 0f 13 b0 18 01 00 00        	movlps	%xmm6, 0x118(%rax)
18120141e: c6 80 59 01 00 00 01        	movb	$0x1, 0x159(%rax)
181201425: c7 44 24 20 00 00 00 00     	movl	$0x0, 0x20(%rsp)
18120142d: 48 8d 0d 1f 22 00 00        	leaq	0x221f(%rip), %rcx      # 0x181203653
181201434: 48 8d 15 4d 3e 09 00        	leaq	0x93e4d(%rip), %rdx     # 0x181295288
18120143b: 0f 57 db                    	xorps	%xmm3, %xmm3
18120143e: 41 b8 80 00 00 00           	movl	$0x80, %r8d
181201444: e8 b7 b6 fc ff              	callq	0x1811ccb00
181201449: 8b 05 29 3e 09 00           	movl	0x93e29(%rip), %eax     # 0x181295278
18120144f: 85 c0                       	testl	%eax, %eax
181201451: 0f 84 4b 03 00 00           	je	0x1812017a2 <.luaTxt+0x27a2>
181201457: 48 89 7c 24 60              	movq	%rdi, 0x60(%rsp)
18120145c: be 01 00 00 00              	movl	$0x1, %esi
181201461: 8a 0d 21 3e 09 00           	movb	0x93e21(%rip), %cl      # 0x181295288
181201467: 0f 57 f6                    	xorps	%xmm6, %xmm6
18120146a: f3 0f 10 3d ae 1b 00 00     	movss	0x1bae(%rip), %xmm7     # 0x181203020
181201472: f3 44 0f 10 05 c5 1b 00 00  	movss	0x1bc5(%rip), %xmm8     # 0x181203040
18120147b: f3 44 0f 10 0d a0 1b 00 00  	movss	0x1ba0(%rip), %xmm9     # 0x181203024
181201484: 45 31 ff                    	xorl	%r15d, %r15d
181201487: 45 31 f6                    	xorl	%r14d, %r14d
18120148a: 4d 89 fc                    	movq	%r15, %r12
18120148d: 49 c1 e4 07                 	shlq	$0x7, %r12
181201491: 48 8d 15 e0 3d 08 00        	leaq	0x83de0(%rip), %rdx     # 0x181285278
181201498: 49 01 d4                    	addq	%rdx, %r12
18120149b: 84 c9                       	testb	%cl, %cl
18120149d: 74 78                       	je	0x181201517 <.luaTxt+0x2517>
18120149f: 45 8a 14 24                 	movb	(%r12), %r10b
1812014a3: 48 89 f2                    	movq	%rsi, %rdx
1812014a6: 4d 89 e0                    	movq	%r12, %r8
1812014a9: 45 84 d2                    	testb	%r10b, %r10b
1812014ac: 0f 84 bc 02 00 00           	je	0x18120176e <.luaTxt+0x276e>
1812014b2: 4c 8d 0d cf 3d 09 00        	leaq	0x93dcf(%rip), %r9      # 0x181295288
1812014b9: 45 8a 19                    	movb	(%r9), %r11b
1812014bc: 45 84 db                    	testb	%r11b, %r11b
1812014bf: 74 56                       	je	0x181201517 <.luaTxt+0x2517>
1812014c1: 41 8d 5a bf                 	leal	-0x41(%r10), %ebx
1812014c5: 41 8d 6a 20                 	leal	0x20(%r10), %ebp
1812014c9: 80 fb 1a                    	cmpb	$0x1a, %bl
1812014cc: 45 0f b6 d2                 	movzbl	%r10b, %r10d
1812014d0: 40 0f b6 dd                 	movzbl	%bpl, %ebx
1812014d4: 41 0f 43 da                 	cmovael	%r10d, %ebx
1812014d8: 45 8d 53 bf                 	leal	-0x41(%r11), %r10d
1812014dc: 41 8d 6b 20                 	leal	0x20(%r11), %ebp
1812014e0: 41 80 fa 1a                 	cmpb	$0x1a, %r10b
1812014e4: 45 0f b6 d3                 	movzbl	%r11b, %r10d
1812014e8: 44 0f b6 dd                 	movzbl	%bpl, %r11d
1812014ec: 45 0f 43 da                 	cmovael	%r10d, %r11d
1812014f0: 44 38 db                    	cmpb	%r11b, %bl
1812014f3: 75 16                       	jne	0x18120150b <.luaTxt+0x250b>
1812014f5: 45 8a 94 11 f0 ff fe ff     	movb	-0x10010(%r9,%rdx), %r10b
1812014fd: 49 ff c1                    	incq	%r9
181201500: 45 84 d2                    	testb	%r10b, %r10b
181201503: 75 b4                       	jne	0x1812014b9 <.luaTxt+0x24b9>
181201505: 41 80 39 00                 	cmpb	$0x0, (%r9)
181201509: 74 0c                       	je	0x181201517 <.luaTxt+0x2517>
18120150b: 45 8a 50 01                 	movb	0x1(%r8), %r10b
18120150f: 49 ff c0                    	incq	%r8
181201512: 48 ff c2                    	incq	%rdx
181201515: eb 92                       	jmp	0x1812014a9 <.luaTxt+0x24a9>
181201517: 48 8b 1d e2 3a 00 00        	movq	0x3ae2(%rip), %rbx      # 0x181205000
18120151e: 48 8b 83 50 0a ca 00        	movq	0xca0a50(%rbx), %rax
181201525: 48 8b 80 f8 14 00 00        	movq	0x14f8(%rax), %rax
18120152c: f3 44 0f 10 90 18 01 00 00  	movss	0x118(%rax), %xmm10
181201535: f3 44 0f 10 a0 1c 01 00 00  	movss	0x11c(%rax), %xmm12
18120153e: f3 44 0f 10 a8 80 02 00 00  	movss	0x280(%rax), %xmm13
181201547: 48 8d bc 24 c0 00 00 00     	leaq	0xc0(%rsp), %rdi
18120154f: 48 89 f9                    	movq	%rdi, %rcx
181201552: 4c 89 e2                    	movq	%r12, %rdx
181201555: e8 c4 ea ff ff              	callq	0x18120001e <.luaTxt+0x101e>
18120155a: 48 81 c3 d0 9e 09 00        	addq	$0x99ed0, %rbx          # imm = 0x99ED0
181201561: 48 89 f9                    	movq	%rdi, %rcx
181201564: ff d3                       	callq	*%rbx
181201566: 48 85 c0                    	testq	%rax, %rax
181201569: 48 89 74 24 68              	movq	%rsi, 0x68(%rsp)
18120156e: 44 89 74 24 5c              	movl	%r14d, 0x5c(%rsp)
181201573: 74 0a                       	je	0x18120157f <.luaTxt+0x257f>
181201575: 80 78 48 00                 	cmpb	$0x0, 0x48(%rax)
181201579: 41 0f 95 c5                 	setne	%r13b
18120157d: eb 03                       	jmp	0x181201582 <.luaTxt+0x2582>
18120157f: 45 31 ed                    	xorl	%r13d, %r13d
181201582: 48 8b 05 77 3a 00 00        	movq	0x3a77(%rip), %rax      # 0x181205000
181201589: 4c 8d 90 30 8c 32 00        	leaq	0x328c30(%rax), %r10
181201590: 8b 88 c8 0e 96 00           	movl	0x960ec8(%rax), %ecx
181201596: 8b 80 f8 0e 96 00           	movl	0x960ef8(%rax), %eax
18120159c: 89 4c 24 40                 	movl	%ecx, 0x40(%rsp)
1812015a0: 89 44 24 38                 	movl	%eax, 0x38(%rsp)
1812015a4: 0f 11 74 24 20              	movups	%xmm6, 0x20(%rsp)
1812015a9: c7 44 24 30 00 00 00 00     	movl	$0x0, 0x30(%rsp)
1812015b1: 4c 89 e1                    	movq	%r12, %rcx
1812015b4: 44 89 ea                    	movl	%r13d, %edx
1812015b7: 41 b0 01                    	movb	$0x1, %r8b
1812015ba: 45 31 c9                    	xorl	%r9d, %r9d
1812015bd: 41 ff d2                    	callq	*%r10
1812015c0: 89 c5                       	movl	%eax, %ebp
1812015c2: 48 8b 05 37 3a 00 00        	movq	0x3a37(%rip), %rax      # 0x181205000
1812015c9: 48 8b 88 50 0a ca 00        	movq	0xca0a50(%rax), %rcx
1812015d0: 48 8b 89 f8 14 00 00        	movq	0x14f8(%rcx), %rcx
1812015d7: f3 44 0f 10 99 1c 01 00 00  	movss	0x11c(%rcx), %xmm11
1812015e0: 48 05 e0 89 3e 00           	addq	$0x3e89e0, %rax         # imm = 0x3E89E0
1812015e6: 4c 89 e1                    	movq	%r12, %rcx
1812015e9: ff d0                       	callq	*%rax
1812015eb: 41 0f 28 c5                 	movaps	%xmm13, %xmm0
1812015ef: f3 0f 58 c7                 	addss	%xmm7, %xmm0
1812015f3: f3 45 0f 58 e0              	addss	%xmm8, %xmm12
1812015f8: 48 8b 05 01 3a 00 00        	movq	0x3a01(%rip), %rax      # 0x181205000
1812015ff: 48 8b 88 50 0a ca 00        	movq	0xca0a50(%rax), %rcx
181201606: 48 8b 89 f8 14 00 00        	movq	0x14f8(%rcx), %rcx
18120160d: f3 0f 11 81 18 01 00 00     	movss	%xmm0, 0x118(%rcx)
181201615: f3 44 0f 11 a1 1c 01 00 00  	movss	%xmm12, 0x11c(%rcx)
18120161e: 41 b6 01                    	movb	$0x1, %r14b
181201621: 44 88 b1 59 01 00 00        	movb	%r14b, 0x159(%rcx)
181201628: 8b 88 38 0f 96 00           	movl	0x960f38(%rax), %ecx
18120162e: be f0 87 32 00              	movl	$0x3287f0, %esi         # imm = 0x3287F0
181201633: 48 01 f0                    	addq	%rsi, %rax
181201636: 31 ff                       	xorl	%edi, %edi
181201638: 40 88 7c 24 28              	movb	%dil, 0x28(%rsp)
18120163d: 89 4c 24 20                 	movl	%ecx, 0x20(%rsp)
181201641: 48 8d 0d c6 1c 00 00        	leaq	0x1cc6(%rip), %rcx      # 0x18120330e
181201648: 48 8d 15 79 21 00 00        	leaq	0x2179(%rip), %rdx      # 0x1812037c8
18120164f: 4c 8d 05 ca 1c 00 00        	leaq	0x1cca(%rip), %r8       # 0x181203320
181201656: 45 31 c9                    	xorl	%r9d, %r9d
181201659: ff d0                       	callq	*%rax
18120165b: 89 c3                       	movl	%eax, %ebx
18120165d: f3 45 0f 58 e9              	addss	%xmm9, %xmm13
181201662: 48 8b 05 97 39 00 00        	movq	0x3997(%rip), %rax      # 0x181205000
181201669: 48 8b 88 50 0a ca 00        	movq	0xca0a50(%rax), %rcx
181201670: 48 8b 89 f8 14 00 00        	movq	0x14f8(%rcx), %rcx
181201677: f3 44 0f 11 a9 18 01 00 00  	movss	%xmm13, 0x118(%rcx)
181201680: f3 44 0f 11 a1 1c 01 00 00  	movss	%xmm12, 0x11c(%rcx)
181201689: 44 88 b1 59 01 00 00        	movb	%r14b, 0x159(%rcx)
181201690: 45 84 ed                    	testb	%r13b, %r13b
181201693: 48 8d 0d 4e 21 00 00        	leaq	0x214e(%rip), %rcx      # 0x1812037e8
18120169a: 48 8d 15 37 21 00 00        	leaq	0x2137(%rip), %rdx      # 0x1812037d8
1812016a1: 48 0f 45 ca                 	cmovneq	%rdx, %rcx
1812016a5: 4c 8d 05 a4 69 56 ff        	leaq	-0xa9965c(%rip), %r8    # 0x180768050
1812016ac: 48 8d 15 4d 21 00 00        	leaq	0x214d(%rip), %rdx      # 0x181203800
1812016b3: 4c 0f 45 c2                 	cmovneq	%rdx, %r8
1812016b7: 48 8d 15 4d 22 00 00        	leaq	0x224d(%rip), %rdx      # 0x18120390b
1812016be: 4c 8d 0d 36 22 00 00        	leaq	0x2236(%rip), %r9       # 0x1812038fb
1812016c5: 49 0f 45 d1                 	cmovneq	%r9, %rdx
1812016c9: 44 8b 88 38 0f 96 00        	movl	0x960f38(%rax), %r9d
1812016d0: 48 01 f0                    	addq	%rsi, %rax
1812016d3: 40 88 7c 24 28              	movb	%dil, 0x28(%rsp)
1812016d8: 44 89 4c 24 20              	movl	%r9d, 0x20(%rsp)
1812016dd: 45 31 c9                    	xorl	%r9d, %r9d
1812016e0: ff d0                       	callq	*%rax
1812016e2: 41 89 c5                    	movl	%eax, %r13d
1812016e5: 48 8b 05 14 39 00 00        	movq	0x3914(%rip), %rax      # 0x181205000
1812016ec: b9 00 8b 3e 00              	movl	$0x3e8b00, %ecx         # imm = 0x3E8B00
1812016f1: 48 01 c8                    	addq	%rcx, %rax
1812016f4: ff d0                       	callq	*%rax
1812016f6: 84 db                       	testb	%bl, %bl
1812016f8: 75 0e                       	jne	0x181201708 <.luaTxt+0x2708>
1812016fa: b0 01                       	movb	$0x1, %al
1812016fc: 40 30 c5                    	xorb	%al, %bpl
1812016ff: 44 08 ed                    	orb	%r13b, %bpl
181201702: 40 f6 c5 01                 	testb	$0x1, %bpl
181201706: 75 0a                       	jne	0x181201712 <.luaTxt+0x2712>
181201708: 4c 89 e1                    	movq	%r12, %rcx
18120170b: 31 d2                       	xorl	%edx, %edx
18120170d: e8 da ea ff ff              	callq	0x1812001ec <.luaTxt+0x11ec>
181201712: 41 f6 c5 01                 	testb	$0x1, %r13b
181201716: 48 8b 74 24 68              	movq	0x68(%rsp), %rsi
18120171b: 44 8b 74 24 5c              	movl	0x5c(%rsp), %r14d
181201720: 74 0f                       	je	0x181201731 <.luaTxt+0x2731>
181201722: 48 8b 0d d7 38 00 00        	movq	0x38d7(%rip), %rcx      # 0x181205000
181201729: 4c 89 e2                    	movq	%r12, %rdx
18120172c: e8 00 fa ff ff              	callq	0x181201131 <.luaTxt+0x2131>
181201731: 48 8b 05 c8 38 00 00        	movq	0x38c8(%rip), %rax      # 0x181205000
181201738: 48 8b 80 50 0a ca 00        	movq	0xca0a50(%rax), %rax
18120173f: 48 8b 80 f8 14 00 00        	movq	0x14f8(%rax), %rax
181201746: f3 44 0f 11 90 18 01 00 00  	movss	%xmm10, 0x118(%rax)
18120174f: f3 44 0f 11 98 1c 01 00 00  	movss	%xmm11, 0x11c(%rax)
181201758: c6 80 59 01 00 00 01        	movb	$0x1, 0x159(%rax)
18120175f: 41 ff c6                    	incl	%r14d
181201762: 8a 0d 20 3b 09 00           	movb	0x93b20(%rip), %cl      # 0x181295288
181201768: 8b 05 0a 3b 09 00           	movl	0x93b0a(%rip), %eax     # 0x181295278
18120176e: 49 ff c7                    	incq	%r15
181201771: 89 c2                       	movl	%eax, %edx
181201773: 48 83 ee 80                 	subq	$-0x80, %rsi
181201777: 49 39 d7                    	cmpq	%rdx, %r15
18120177a: 0f 82 0a fd ff ff           	jb	0x18120148a <.luaTxt+0x248a>
181201780: 85 c0                       	testl	%eax, %eax
181201782: 48 8d 05 da 1e 00 00        	leaq	0x1eda(%rip), %rax      # 0x181203663
181201789: 48 8d 0d fc 1e 00 00        	leaq	0x1efc(%rip), %rcx      # 0x18120368c
181201790: 48 0f 44 c8                 	cmoveq	%rax, %rcx
181201794: 48 8b 7c 24 60              	movq	0x60(%rsp), %rdi
181201799: 74 0e                       	je	0x1812017a9 <.luaTxt+0x27a9>
18120179b: 45 85 f6                    	testl	%r14d, %r14d
18120179e: 74 09                       	je	0x1812017a9 <.luaTxt+0x27a9>
1812017a0: eb 0c                       	jmp	0x1812017ae <.luaTxt+0x27ae>
1812017a2: 48 8d 0d ba 1e 00 00        	leaq	0x1eba(%rip), %rcx      # 0x181203663
1812017a9: e8 6a 05 00 00              	callq	0x181201d18 <.luaTxt+0x2d18>
1812017ae: 80 3d 53 3b 09 00 00        	cmpb	$0x0, 0x93b53(%rip)     # 0x181295308
1812017b5: 74 0c                       	je	0x1812017c3 <.luaTxt+0x27c3>
1812017b7: 48 8d 0d 4a 3b 09 00        	leaq	0x93b4a(%rip), %rcx     # 0x181295308
1812017be: e8 55 05 00 00              	callq	0x181201d18 <.luaTxt+0x2d18>
1812017c3: 48 8b 05 36 38 00 00        	movq	0x3836(%rip), %rax      # 0x181205000
1812017ca: 48 8b 80 50 0a ca 00        	movq	0xca0a50(%rax), %rax
1812017d1: 48 8b 80 f8 14 00 00        	movq	0x14f8(%rax), %rax
1812017d8: f2 0f 10 b0 18 01 00 00     	movsd	0x118(%rax), %xmm6
1812017e0: 31 c0                       	xorl	%eax, %eax
1812017e2: 0f 28 44 04 70              	movaps	0x70(%rsp,%rax), %xmm0
1812017e7: 0f 11 84 07 e8 1e 00 00     	movups	%xmm0, 0x1ee8(%rdi,%rax)
1812017ef: 48 83 c0 10                 	addq	$0x10, %rax
1812017f3: 48 83 f8 50                 	cmpq	$0x50, %rax
1812017f7: 75 e9                       	jne	0x1812017e2 <.luaTxt+0x27e2>
1812017f9: 80 3d 08 38 00 00 01        	cmpb	$0x1, 0x3808(%rip)      # 0x181205008
181201800: 0f 85 ed 03 00 00           	jne	0x181201bf3 <.luaTxt+0x2bf3>
181201806: 80 3d fc 37 00 00 01        	cmpb	$0x1, 0x37fc(%rip)      # 0x181205009
18120180d: 75 36                       	jne	0x181201845 <.luaTxt+0x2845>
18120180f: 48 8b 05 ea 37 00 00        	movq	0x37ea(%rip), %rax      # 0x181205000
181201816: 48 8b 80 50 0a ca 00        	movq	0xca0a50(%rax), %rax
18120181d: 83 88 38 1f 00 00 02        	orl	$0x2, 0x1f38(%rax)
181201824: f2 0f 10 05 24 18 00 00     	movsd	0x1824(%rip), %xmm0     # 0x181203050
18120182c: f2 0f 11 80 58 1f 00 00     	movsd	%xmm0, 0x1f58(%rax)
181201834: c7 80 40 1f 00 00 04 00 00 00       	movl	$0x4, 0x1f40(%rax)
18120183e: c6 05 c4 37 00 00 00        	movb	$0x0, 0x37c4(%rip)      # 0x181205009
181201845: 48 8d 74 24 4f              	leaq	0x4f(%rsp), %rsi
18120184a: c6 06 01                    	movb	$0x1, (%rsi)
18120184d: 48 8d 8c 24 c0 00 00 00     	leaq	0xc0(%rsp), %rcx
181201855: 31 d2                       	xorl	%edx, %edx
181201857: e8 32 07 00 00              	callq	0x181201f8e <.luaTxt+0x2f8e>
18120185c: b8 20 4f 3e 00              	movl	$0x3e4f20, %eax         # imm = 0x3E4F20
181201861: 48 03 05 98 37 00 00        	addq	0x3798(%rip), %rax      # 0x181205000
181201868: 48 8d 0d ac 20 00 00        	leaq	0x20ac(%rip), %rcx      # 0x18120391b
18120186f: 48 89 f2                    	movq	%rsi, %rdx
181201872: 41 b8 21 00 00 00           	movl	$0x21, %r8d
181201878: ff d0                       	callq	*%rax
18120187a: 80 3e 00                    	cmpb	$0x0, (%rsi)
18120187d: 75 23                       	jne	0x1812018a2 <.luaTxt+0x28a2>
18120187f: 80 3d 84 37 00 00 01        	cmpb	$0x1, 0x3784(%rip)      # 0x18120500a
181201886: 75 13                       	jne	0x18120189b <.luaTxt+0x289b>
181201888: c6 05 7e 37 00 00 01        	movb	$0x1, 0x377e(%rip)      # 0x18120500d
18120188f: c7 05 77 37 00 00 03 00 00 00       	movl	$0x3, 0x3777(%rip) # 0x181205010
181201899: eb 07                       	jmp	0x1812018a2 <.luaTxt+0x28a2>
18120189b: c6 05 66 37 00 00 00        	movb	$0x0, 0x3766(%rip)      # 0x181205008
1812018a2: 84 c0                       	testb	%al, %al
1812018a4: 0f 84 2c 03 00 00           	je	0x181201bd6 <.luaTxt+0x2bd6>
1812018aa: 48 8d 0d 8e 20 00 00        	leaq	0x208e(%rip), %rcx      # 0x18120393f
1812018b1: e8 62 04 00 00              	callq	0x181201d18 <.luaTxt+0x2d18>
1812018b6: 80 3d 50 37 00 00 01        	cmpb	$0x1, 0x3750(%rip)      # 0x18120500d
1812018bd: 0f 85 df 00 00 00           	jne	0x1812019a2 <.luaTxt+0x29a2>
1812018c3: 48 8d 0d 80 20 00 00        	leaq	0x2080(%rip), %rcx      # 0x18120394a
1812018ca: e8 49 04 00 00              	callq	0x181201d18 <.luaTxt+0x2d18>
1812018cf: 48 8d 0d 84 20 00 00        	leaq	0x2084(%rip), %rcx      # 0x18120395a
1812018d6: e8 3d 04 00 00              	callq	0x181201d18 <.luaTxt+0x2d18>
1812018db: f3 0f 10 3d d1 17 00 00     	movss	0x17d1(%rip), %xmm7     # 0x1812030b4
1812018e3: 48 8d 54 24 50              	leaq	0x50(%rsp), %rdx
1812018e8: 0f 13 3a                    	movlps	%xmm7, (%rdx)
1812018eb: b8 d0 5a 41 00              	movl	$0x415ad0, %eax         # imm = 0x415AD0
1812018f0: 48 03 05 09 37 00 00        	addq	0x3709(%rip), %rax      # 0x181205000
1812018f7: 48 8d 0d 8c 20 00 00        	leaq	0x208c(%rip), %rcx      # 0x18120398a
1812018fe: 45 31 c0                    	xorl	%r8d, %r8d
181201901: ff d0                       	callq	*%rax
181201903: 84 c0                       	testb	%al, %al
181201905: 74 17                       	je	0x18120191e <.luaTxt+0x291e>
181201907: 48 8b 0d f2 36 00 00        	movq	0x36f2(%rip), %rcx      # 0x181205000
18120190e: 31 d2                       	xorl	%edx, %edx
181201910: e8 14 de ff ff              	callq	0x1811ff729 <.luaTxt+0x729>
181201915: 85 c0                       	testl	%eax, %eax
181201917: 74 05                       	je	0x18120191e <.luaTxt+0x291e>
181201919: e8 81 07 00 00              	callq	0x18120209f <.luaTxt+0x309f>
18120191e: 80 3d e8 36 00 00 01        	cmpb	$0x1, 0x36e8(%rip)      # 0x18120500d
181201925: 75 30                       	jne	0x181201957 <.luaTxt+0x2957>
181201927: 48 8d 54 24 50              	leaq	0x50(%rsp), %rdx
18120192c: 0f 13 3a                    	movlps	%xmm7, (%rdx)
18120192f: b8 d0 5a 41 00              	movl	$0x415ad0, %eax         # imm = 0x415AD0
181201934: 48 03 05 c5 36 00 00        	addq	0x36c5(%rip), %rax      # 0x181205000
18120193b: 48 8d 0d 5a 20 00 00        	leaq	0x205a(%rip), %rcx      # 0x18120399c
181201942: 45 31 c0                    	xorl	%r8d, %r8d
181201945: ff d0                       	callq	*%rax
181201947: 84 c0                       	testb	%al, %al
181201949: 74 0c                       	je	0x181201957 <.luaTxt+0x2957>
18120194b: c6 05 b8 36 00 00 00        	movb	$0x0, 0x36b8(%rip)      # 0x18120500a
181201952: e8 48 07 00 00              	callq	0x18120209f <.luaTxt+0x309f>
181201957: 80 3d af 36 00 00 01        	cmpb	$0x1, 0x36af(%rip)      # 0x18120500d
18120195e: 0f 85 72 02 00 00           	jne	0x181201bd6 <.luaTxt+0x2bd6>
181201964: 48 8d 54 24 50              	leaq	0x50(%rsp), %rdx
181201969: 0f 13 3a                    	movlps	%xmm7, (%rdx)
18120196c: b8 d0 5a 41 00              	movl	$0x415ad0, %eax         # imm = 0x415AD0
181201971: 48 03 05 88 36 00 00        	addq	0x3688(%rip), %rax      # 0x181205000
181201978: 48 8d 0d 2d 20 00 00        	leaq	0x202d(%rip), %rcx      # 0x1812039ac
18120197f: 45 31 c0                    	xorl	%r8d, %r8d
181201982: ff d0                       	callq	*%rax
181201984: 84 c0                       	testb	%al, %al
181201986: 0f 84 4a 02 00 00           	je	0x181201bd6 <.luaTxt+0x2bd6>
18120198c: c6 05 7a 36 00 00 00        	movb	$0x0, 0x367a(%rip)      # 0x18120500d
181201993: c7 05 73 36 00 00 00 00 00 00       	movl	$0x0, 0x3673(%rip) # 0x181205010
18120199d: e9 34 02 00 00              	jmp	0x181201bd6 <.luaTxt+0x2bd6>
1812019a2: 48 8d 05 0a 20 00 00        	leaq	0x200a(%rip), %rax      # 0x1812039b3
1812019a9: 48 8d 0d 0e 20 00 00        	leaq	0x200e(%rip), %rcx      # 0x1812039be
1812019b0: 80 3d 54 36 00 00 00        	cmpb	$0x0, 0x3654(%rip)      # 0x18120500b
1812019b7: 48 0f 45 c8                 	cmovneq	%rax, %rcx
1812019bb: e8 58 03 00 00              	callq	0x181201d18 <.luaTxt+0x2d18>
1812019c0: 0f b6 05 44 36 00 00        	movzbl	0x3644(%rip), %eax      # 0x18120500b
1812019c7: 83 f0 01                    	xorl	$0x1, %eax
1812019ca: c1 e0 09                    	shll	$0x9, %eax
1812019cd: 89 44 24 20                 	movl	%eax, 0x20(%rsp)
1812019d1: 48 8d 0d f5 1f 00 00        	leaq	0x1ff5(%rip), %rcx      # 0x1812039cd
1812019d8: 48 8d 15 35 36 00 00        	leaq	0x3635(%rip), %rdx      # 0x181205014
1812019df: 0f 57 db                    	xorps	%xmm3, %xmm3
1812019e2: 41 b8 80 00 00 00           	movl	$0x80, %r8d
1812019e8: e8 9c 02 00 00              	callq	0x181201c89 <.luaTxt+0x2c89>
1812019ed: 84 c0                       	testb	%al, %al
1812019ef: 74 07                       	je	0x1812019f8 <.luaTxt+0x29f8>
1812019f1: c6 05 12 36 00 00 01        	movb	$0x1, 0x3612(%rip)      # 0x18120500a
1812019f8: 48 8b 05 01 36 00 00        	movq	0x3601(%rip), %rax      # 0x181205000
1812019ff: 48 8b 88 50 0a ca 00        	movq	0xca0a50(%rax), %rcx
181201a06: 48 8b 89 f8 14 00 00        	movq	0x14f8(%rcx), %rcx
181201a0d: f2 0f 10 b9 18 01 00 00     	movsd	0x118(%rcx), %xmm7
181201a15: f3 44 0f 10 05 42 16 00 00  	movss	0x1642(%rip), %xmm8     # 0x181203060
181201a1e: 48 8d 54 24 50              	leaq	0x50(%rsp), %rdx
181201a23: 44 0f 13 02                 	movlps	%xmm8, (%rdx)
181201a27: 48 05 d0 5a 41 00           	addq	$0x415ad0, %rax         # imm = 0x415AD0
181201a2d: 48 8d 0d ab 1f 00 00        	leaq	0x1fab(%rip), %rcx      # 0x1812039df
181201a34: 45 31 c0                    	xorl	%r8d, %r8d
181201a37: ff d0                       	callq	*%rax
181201a39: 84 c0                       	testb	%al, %al
181201a3b: 74 0e                       	je	0x181201a4b <.luaTxt+0x2a4b>
181201a3d: 48 8b 0d bc 35 00 00        	movq	0x35bc(%rip), %rcx      # 0x181205000
181201a44: 31 d2                       	xorl	%edx, %edx
181201a46: e8 de dc ff ff              	callq	0x1811ff729 <.luaTxt+0x729>
181201a4b: 48 8b 05 ae 35 00 00        	movq	0x35ae(%rip), %rax      # 0x181205000
181201a52: 48 8b 88 50 0a ca 00        	movq	0xca0a50(%rax), %rcx
181201a59: 48 8b 89 f8 14 00 00        	movq	0x14f8(%rcx), %rcx
181201a60: f2 0f 10 05 50 16 00 00     	movsd	0x1650(%rip), %xmm0     # 0x1812030b8
181201a68: 0f 58 c7                    	addps	%xmm7, %xmm0
181201a6b: 0f 13 81 18 01 00 00        	movlps	%xmm0, 0x118(%rcx)
181201a72: c6 81 59 01 00 00 01        	movb	$0x1, 0x159(%rcx)
181201a79: f3 0f 10 05 ff 15 00 00     	movss	0x15ff(%rip), %xmm0     # 0x181203080
181201a81: 48 8d 54 24 50              	leaq	0x50(%rsp), %rdx
181201a86: 0f 13 02                    	movlps	%xmm0, (%rdx)
181201a89: 48 05 d0 5a 41 00           	addq	$0x415ad0, %rax         # imm = 0x415AD0
181201a8f: 48 8d 0d 4e 1f 00 00        	leaq	0x1f4e(%rip), %rcx      # 0x1812039e4
181201a96: 45 31 c0                    	xorl	%r8d, %r8d
181201a99: ff d0                       	callq	*%rax
181201a9b: 84 c0                       	testb	%al, %al
181201a9d: 74 11                       	je	0x181201ab0 <.luaTxt+0x2ab0>
181201a9f: 48 8b 0d 5a 35 00 00        	movq	0x355a(%rip), %rcx      # 0x181205000
181201aa6: ba 01 00 00 00              	movl	$0x1, %edx
181201aab: e8 79 dc ff ff              	callq	0x1811ff729 <.luaTxt+0x729>
181201ab0: 48 8b 05 49 35 00 00        	movq	0x3549(%rip), %rax      # 0x181205000
181201ab7: 48 8b 88 50 0a ca 00        	movq	0xca0a50(%rax), %rcx
181201abe: 48 8b 89 f8 14 00 00        	movq	0x14f8(%rcx), %rcx
181201ac5: f2 0f 10 05 fb 15 00 00     	movsd	0x15fb(%rip), %xmm0     # 0x1812030c8
181201acd: 0f 58 c7                    	addps	%xmm7, %xmm0
181201ad0: 0f 13 81 18 01 00 00        	movlps	%xmm0, 0x118(%rcx)
181201ad7: c6 81 59 01 00 00 01        	movb	$0x1, 0x159(%rcx)
181201ade: 48 8d 54 24 50              	leaq	0x50(%rsp), %rdx
181201ae3: 44 0f 13 02                 	movlps	%xmm8, (%rdx)
181201ae7: 48 05 d0 5a 41 00           	addq	$0x415ad0, %rax         # imm = 0x415AD0
181201aed: 48 8d 0d fe 1e 00 00        	leaq	0x1efe(%rip), %rcx      # 0x1812039f2
181201af4: 45 31 c0                    	xorl	%r8d, %r8d
181201af7: ff d0                       	callq	*%rax
181201af9: 84 c0                       	testb	%al, %al
181201afb: 74 23                       	je	0x181201b20 <.luaTxt+0x2b20>
181201afd: 80 3d 06 35 00 00 01        	cmpb	$0x1, 0x3506(%rip)      # 0x18120500a
181201b04: 75 13                       	jne	0x181201b19 <.luaTxt+0x2b19>
181201b06: c6 05 00 35 00 00 01        	movb	$0x1, 0x3500(%rip)      # 0x18120500d
181201b0d: c7 05 f9 34 00 00 03 00 00 00       	movl	$0x3, 0x34f9(%rip) # 0x181205010
181201b17: eb 07                       	jmp	0x181201b20 <.luaTxt+0x2b20>
181201b19: c6 05 e8 34 00 00 00        	movb	$0x0, 0x34e8(%rip)      # 0x181205008
181201b20: 48 8b 05 d9 34 00 00        	movq	0x34d9(%rip), %rax      # 0x181205000
181201b27: 48 8b 80 50 0a ca 00        	movq	0xca0a50(%rax), %rax
181201b2e: 48 8b 80 f8 14 00 00        	movq	0x14f8(%rax), %rax
181201b35: 0f 58 3d 64 15 00 00        	addps	0x1564(%rip), %xmm7     # 0x1812030a0
181201b3c: 0f 13 b8 18 01 00 00        	movlps	%xmm7, 0x118(%rax)
181201b43: c6 80 59 01 00 00 01        	movb	$0x1, 0x159(%rax)
181201b4a: 80 3d c3 35 00 00 00        	cmpb	$0x0, 0x35c3(%rip)      # 0x181205114
181201b51: 74 0c                       	je	0x181201b5f <.luaTxt+0x2b5f>
181201b53: 48 8d 0d ba 35 00 00        	leaq	0x35ba(%rip), %rcx      # 0x181205114
181201b5a: e8 b9 01 00 00              	callq	0x181201d18 <.luaTxt+0x2d18>
181201b5f: 80 3d a2 34 00 00 01        	cmpb	$0x1, 0x34a2(%rip)      # 0x181205008
181201b66: 75 6e                       	jne	0x181201bd6 <.luaTxt+0x2bd6>
181201b68: 80 3d 9e 34 00 00 00        	cmpb	$0x0, 0x349e(%rip)      # 0x18120500d
181201b6f: 75 65                       	jne	0x181201bd6 <.luaTxt+0x2bd6>
181201b71: 48 8b 05 88 34 00 00        	movq	0x3488(%rip), %rax      # 0x181205000
181201b78: 48 8b 80 50 0a ca 00        	movq	0xca0a50(%rax), %rax
181201b7f: 48 8b 80 f8 14 00 00        	movq	0x14f8(%rax), %rax
181201b86: f3 0f 10 80 84 02 00 00     	movss	0x284(%rax), %xmm0
181201b8e: f3 0f 5c 80 1c 01 00 00     	subss	0x11c(%rax), %xmm0
181201b96: f3 0f 58 05 12 15 00 00     	addss	0x1512(%rip), %xmm0     # 0x1812030b0
181201b9e: f3 0f 10 1d 0e 15 00 00     	movss	0x150e(%rip), %xmm3     # 0x1812030b4
181201ba6: f3 0f 5f d8                 	maxss	%xmm0, %xmm3
181201baa: c7 44 24 20 20 00 00 04     	movl	$0x4000020, 0x20(%rsp)  # imm = 0x4000020
181201bb2: 48 8d 0d 3f 1e 00 00        	leaq	0x1e3f(%rip), %rcx      # 0x1812039f8
181201bb9: 48 8d 15 64 36 00 00        	leaq	0x3664(%rip), %rdx      # 0x181205224
181201bc0: 41 b8 01 00 04 00           	movl	$0x40001, %r8d          # imm = 0x40001
181201bc6: e8 be 00 00 00              	callq	0x181201c89 <.luaTxt+0x2c89>
181201bcb: 84 c0                       	testb	%al, %al
181201bcd: 74 07                       	je	0x181201bd6 <.luaTxt+0x2bd6>
181201bcf: c6 05 34 34 00 00 01        	movb	$0x1, 0x3434(%rip)      # 0x18120500a
181201bd6: b8 b0 75 3e 00              	movl	$0x3e75b0, %eax         # imm = 0x3E75B0
181201bdb: 48 03 05 1e 34 00 00        	addq	0x341e(%rip), %rax      # 0x181205000
181201be2: ff d0                       	callq	*%rax
181201be4: 48 8d 8c 24 c0 00 00 00     	leaq	0xc0(%rsp), %rcx
181201bec: b2 01                       	movb	$0x1, %dl
181201bee: e8 9b 03 00 00              	callq	0x181201f8e <.luaTxt+0x2f8e>
181201bf3: 48 8b 05 06 34 00 00        	movq	0x3406(%rip), %rax      # 0x181205000
181201bfa: 48 8b 80 50 0a ca 00        	movq	0xca0a50(%rax), %rax
181201c01: 48 8b 80 f8 14 00 00        	movq	0x14f8(%rax), %rax
181201c08: 0f 13 b0 18 01 00 00        	movlps	%xmm6, 0x118(%rax)
181201c0f: c6 80 59 01 00 00 01        	movb	$0x1, 0x159(%rax)
181201c16: 31 c0                       	xorl	%eax, %eax
181201c18: 0f 28 44 04 70              	movaps	0x70(%rsp,%rax), %xmm0
181201c1d: 0f 11 84 07 e8 1e 00 00     	movups	%xmm0, 0x1ee8(%rdi,%rax)
181201c25: 48 83 c0 10                 	addq	$0x10, %rax
181201c29: 48 83 f8 50                 	cmpq	$0x50, %rax
181201c2d: 75 e9                       	jne	0x181201c18 <.luaTxt+0x2c18>
181201c2f: 0f 28 b4 24 d0 01 00 00     	movaps	0x1d0(%rsp), %xmm6
181201c37: 0f 28 bc 24 e0 01 00 00     	movaps	0x1e0(%rsp), %xmm7
181201c3f: 44 0f 28 84 24 f0 01 00 00  	movaps	0x1f0(%rsp), %xmm8
181201c48: 44 0f 28 8c 24 00 02 00 00  	movaps	0x200(%rsp), %xmm9
181201c51: 44 0f 28 94 24 10 02 00 00  	movaps	0x210(%rsp), %xmm10
181201c5a: 44 0f 28 9c 24 20 02 00 00  	movaps	0x220(%rsp), %xmm11
181201c63: 44 0f 28 a4 24 30 02 00 00  	movaps	0x230(%rsp), %xmm12
181201c6c: 44 0f 28 ac 24 40 02 00 00  	movaps	0x240(%rsp), %xmm13
181201c75: 48 81 c4 58 02 00 00        	addq	$0x258, %rsp            # imm = 0x258
181201c7c: 5b                          	popq	%rbx
181201c7d: 5d                          	popq	%rbp
181201c7e: 5f                          	popq	%rdi
181201c7f: 5e                          	popq	%rsi
181201c80: 41 5c                       	popq	%r12
181201c82: 41 5d                       	popq	%r13
181201c84: 41 5e                       	popq	%r14
181201c86: 41 5f                       	popq	%r15
181201c88: c3                          	retq
181201c89: 56                          	pushq	%rsi
181201c8a: 48 83 ec 50                 	subq	$0x50, %rsp
181201c8e: 45 89 c1                    	movl	%r8d, %r9d
181201c91: 49 89 d0                    	movq	%rdx, %r8
181201c94: 44 8b 94 24 80 00 00 00     	movl	0x80(%rsp), %r10d
181201c9c: c7 44 24 48 00 00 80 bf     	movl	$0xbf800000, 0x48(%rsp) # imm = 0xBF800000
181201ca4: f3 0f 11 5c 24 4c           	movss	%xmm3, 0x4c(%rsp)
181201caa: 48 8b 05 4f 33 00 00        	movq	0x334f(%rip), %rax      # 0x181205000
181201cb1: 40 8a 31                    	movb	(%rcx), %sil
181201cb4: 40 84 f6                    	testb	%sil, %sil
181201cb7: 74 20                       	je	0x181201cd9 <.luaTxt+0x2cd9>
181201cb9: 48 8d 51 01                 	leaq	0x1(%rcx), %rdx
181201cbd: 4c 8d 1d 8f 19 00 00        	leaq	0x198f(%rip), %r11      # 0x181203653
181201cc4: 41 3a 33                    	cmpb	(%r11), %sil
181201cc7: 75 19                       	jne	0x181201ce2 <.luaTxt+0x2ce2>
181201cc9: 49 ff c3                    	incq	%r11
181201ccc: 40 8a 32                    	movb	(%rdx), %sil
181201ccf: 48 ff c2                    	incq	%rdx
181201cd2: 40 84 f6                    	testb	%sil, %sil
181201cd5: 75 ed                       	jne	0x181201cc4 <.luaTxt+0x2cc4>
181201cd7: eb 07                       	jmp	0x181201ce0 <.luaTxt+0x2ce0>
181201cd9: 4c 8d 1d 73 19 00 00        	leaq	0x1973(%rip), %r11      # 0x181203653
181201ce0: 31 f6                       	xorl	%esi, %esi
181201ce2: 48 05 70 c5 41 00           	addq	$0x41c570, %rax         # imm = 0x41C570
181201ce8: 31 d2                       	xorl	%edx, %edx
181201cea: 41 3a 33                    	cmpb	(%r11), %sil
181201ced: 4c 8d 1d cd 1a 00 00        	leaq	0x1acd(%rip), %r11      # 0x1812037c1
181201cf4: 49 0f 44 d3                 	cmoveq	%r11, %rdx
181201cf8: 0f 57 c0                    	xorps	%xmm0, %xmm0
181201cfb: 0f 11 44 24 30              	movups	%xmm0, 0x30(%rsp)
181201d00: 44 89 54 24 28              	movl	%r10d, 0x28(%rsp)
181201d05: 4c 8d 54 24 48              	leaq	0x48(%rsp), %r10
181201d0a: 4c 89 54 24 20              	movq	%r10, 0x20(%rsp)
181201d0f: ff d0                       	callq	*%rax
181201d11: 90                          	nop
181201d12: 48 83 c4 50                 	addq	$0x50, %rsp
181201d16: 5e                          	popq	%rsi
181201d17: c3                          	retq
181201d18: 48 83 ec 68                 	subq	$0x68, %rsp
181201d1c: 48 89 c8                    	movq	%rcx, %rax
181201d1f: 4c 8b 05 da 32 00 00        	movq	0x32da(%rip), %r8       # 0x181205000
181201d26: 4d 8b 88 50 0a ca 00        	movq	0xca0a50(%r8), %r9
181201d2d: 4d 8b 91 f8 14 00 00        	movq	0x14f8(%r9), %r10
181201d34: 49 8b 92 c8 02 00 00        	movq	0x2c8(%r10), %rdx
181201d3b: 49 8b 89 f0 11 00 00        	movq	0x11f0(%r9), %rcx
181201d42: f3 41 0f 10 91 00 12 00 00  	movss	0x1200(%r9), %xmm2
181201d4b: f2 41 0f 10 82 18 01 00 00  	movsd	0x118(%r10), %xmm0
181201d54: f2 0f 11 44 24 60           	movsd	%xmm0, 0x60(%rsp)
181201d5a: c7 44 24 58 00 00 00 00     	movl	$0x0, 0x58(%rsp)
181201d62: f3 0f 10 05 6e 13 00 00     	movss	0x136e(%rip), %xmm0     # 0x1812030d8
181201d6a: f3 0f 58 c2                 	addss	%xmm2, %xmm0
181201d6e: f3 0f 11 44 24 5c           	movss	%xmm0, 0x5c(%rsp)
181201d74: 48 85 c9                    	testq	%rcx, %rcx
181201d77: 74 50                       	je	0x181201dc9 <.luaTxt+0x2dc9>
181201d79: 48 85 d2                    	testq	%rdx, %rdx
181201d7c: 74 4b                       	je	0x181201dc9 <.luaTxt+0x2dc9>
181201d7e: 80 38 00                    	cmpb	$0x0, (%rax)
181201d81: 74 46                       	je	0x181201dc9 <.luaTxt+0x2dc9>
181201d83: 45 8b 88 c8 0e 96 00        	movl	0x960ec8(%r8), %r9d
181201d8a: 49 81 c0 00 a9 40 00        	addq	$0x40a900, %r8          # imm = 0x40A900
181201d91: 4c 8d 52 60                 	leaq	0x60(%rdx), %r10
181201d95: 45 31 db                    	xorl	%r11d, %r11d
181201d98: 44 89 5c 24 48              	movl	%r11d, 0x48(%rsp)
181201d9d: 44 89 5c 24 40              	movl	%r11d, 0x40(%rsp)
181201da2: 48 89 44 24 30              	movq	%rax, 0x30(%rsp)
181201da7: 4c 89 54 24 28              	movq	%r10, 0x28(%rsp)
181201dac: 44 89 4c 24 20              	movl	%r9d, 0x20(%rsp)
181201db1: 48 c7 44 24 38 00 00 00 00  	movq	$0x0, 0x38(%rsp)
181201dba: 4c 8d 4c 24 60              	leaq	0x60(%rsp), %r9
181201dbf: 41 ff d0                    	callq	*%r8
181201dc2: 4c 8b 05 37 32 00 00        	movq	0x3237(%rip), %r8       # 0x181205000
181201dc9: 49 81 c0 50 c5 3e 00        	addq	$0x3ec550, %r8          # imm = 0x3EC550
181201dd0: 48 8d 4c 24 58              	leaq	0x58(%rsp), %rcx
181201dd5: f3 0f 10 0d ff 12 00 00     	movss	0x12ff(%rip), %xmm1     # 0x1812030dc
181201ddd: 41 ff d0                    	callq	*%r8
181201de0: 90                          	nop
181201de1: 48 83 c4 68                 	addq	$0x68, %rsp
181201de5: c3                          	retq
181201de6: 48 8d 05 cb 35 09 00        	leaq	0x935cb(%rip), %rax     # 0x1812953b8
181201ded: c3                          	retq
181201dee: 56                          	pushq	%rsi
181201def: 53                          	pushq	%rbx
181201df0: 48 83 ec 28                 	subq	$0x28, %rsp
181201df4: 48 89 ce                    	movq	%rcx, %rsi
181201df7: 48 8d 81 30 5e 41 00        	leaq	0x415e30(%rcx), %rax
181201dfe: 48 89 d1                    	movq	%rdx, %rcx
181201e01: 4c 89 c2                    	movq	%r8, %rdx
181201e04: 45 89 c8                    	movl	%r9d, %r8d
181201e07: ff d0                       	callq	*%rax
181201e09: 89 c3                       	movl	%eax, %ebx
181201e0b: 48 8b 86 50 0a ca 00        	movq	0xca0a50(%rsi), %rax
181201e12: 48 85 c0                    	testq	%rax, %rax
181201e15: 74 22                       	je	0x181201e39 <.luaTxt+0x2e39>
181201e17: 48 89 35 9a 35 09 00        	movq	%rsi, 0x9359a(%rip)     # 0x1812953b8
181201e1e: 0f 10 80 f4 1e 00 00        	movups	0x1ef4(%rax), %xmm0
181201e25: 0f 11 05 b4 35 09 00        	movups	%xmm0, 0x935b4(%rip)    # 0x1812953e0
181201e2c: ff 96 88 b1 56 00           	callq	*0x56b188(%rsi)
181201e32: 48 89 05 b7 35 09 00        	movq	%rax, 0x935b7(%rip)     # 0x1812953f0
181201e39: 89 d8                       	movl	%ebx, %eax
181201e3b: 48 83 c4 28                 	addq	$0x28, %rsp
181201e3f: 5b                          	popq	%rbx
181201e40: 5e                          	popq	%rsi
181201e41: c3                          	retq
181201e42: 41 57                       	pushq	%r15
181201e44: 41 56                       	pushq	%r14
181201e46: 56                          	pushq	%rsi
181201e47: 57                          	pushq	%rdi
181201e48: 55                          	pushq	%rbp
181201e49: 53                          	pushq	%rbx
181201e4a: 48 83 ec 38                 	subq	$0x38, %rsp
181201e4e: 66 0f 7f 74 24 20           	movdqa	%xmm6, 0x20(%rsp)
181201e54: 4c 89 c6                    	movq	%r8, %rsi
181201e57: 48 89 d3                    	movq	%rdx, %rbx
181201e5a: 48 89 cf                    	movq	%rcx, %rdi
181201e5d: 48 85 d2                    	testq	%rdx, %rdx
181201e60: 74 14                       	je	0x181201e76 <.luaTxt+0x2e76>
181201e62: 83 3d 73 35 09 00 01        	cmpl	$0x1, 0x93573(%rip)     # 0x1812953dc
181201e69: 75 0b                       	jne	0x181201e76 <.luaTxt+0x2e76>
181201e6b: 80 3b 00                    	cmpb	$0x0, (%rbx)
181201e6e: 74 06                       	je	0x181201e76 <.luaTxt+0x2e76>
181201e70: 80 7b 18 00                 	cmpb	$0x0, 0x18(%rbx)
181201e74: 74 2a                       	je	0x181201ea0 <.luaTxt+0x2ea0>
181201e76: 48 81 c7 60 d8 21 00        	addq	$0x21d860, %rdi         # imm = 0x21D860
181201e7d: 48 89 d9                    	movq	%rbx, %rcx
181201e80: 48 89 f2                    	movq	%rsi, %rdx
181201e83: ff d7                       	callq	*%rdi
181201e85: 66 c7 05 7e 35 09 00 00 00  	movw	$0x0, 0x9357e(%rip)     # 0x18129540c
181201e8e: 0f 28 74 24 20              	movaps	0x20(%rsp), %xmm6
181201e93: 48 83 c4 38                 	addq	$0x38, %rsp
181201e97: 5b                          	popq	%rbx
181201e98: 5d                          	popq	%rbp
181201e99: 5f                          	popq	%rdi
181201e9a: 5e                          	popq	%rsi
181201e9b: 41 5e                       	popq	%r14
181201e9d: 41 5f                       	popq	%r15
181201e9f: c3                          	retq
181201ea0: 83 7b 08 00                 	cmpl	$0x0, 0x8(%rbx)
181201ea4: 7e d0                       	jle	0x181201e76 <.luaTxt+0x2e76>
181201ea6: 83 7b 10 05                 	cmpl	$0x5, 0x10(%rbx)
181201eaa: 77 ca                       	ja	0x181201e76 <.luaTxt+0x2e76>
181201eac: 31 c0                       	xorl	%eax, %eax
181201eae: 48 8d 0d 03 35 09 00        	leaq	0x93503(%rip), %rcx     # 0x1812953b8
181201eb5: 8b 54 81 40                 	movl	0x40(%rcx,%rax,4), %edx
181201eb9: 44 8b 44 83 04              	movl	0x4(%rbx,%rax,4), %r8d
181201ebe: 44 39 c2                    	cmpl	%r8d, %edx
181201ec1: 75 0a                       	jne	0x181201ecd <.luaTxt+0x2ecd>
181201ec3: 48 83 f8 04                 	cmpq	$0x4, %rax
181201ec7: 48 8d 40 01                 	leaq	0x1(%rax), %rax
181201ecb: 75 e8                       	jne	0x181201eb5 <.luaTxt+0x2eb5>
181201ecd: 44 39 c2                    	cmpl	%r8d, %edx
181201ed0: 75 a4                       	jne	0x181201e76 <.luaTxt+0x2e76>
181201ed2: 80 3d 34 35 09 00 00        	cmpb	$0x0, 0x93534(%rip)     # 0x18129540d
181201ed9: 74 9b                       	je	0x181201e76 <.luaTxt+0x2e76>
181201edb: 80 bb 80 00 00 00 00        	cmpb	$0x0, 0x80(%rbx)
181201ee2: 74 92                       	je	0x181201e76 <.luaTxt+0x2e76>
181201ee4: 48 8b 8f 38 1c 96 00        	movq	0x961c38(%rdi), %rcx
181201eeb: 4c 8b b7 40 1c 96 00        	movq	0x961c40(%rdi), %r14
181201ef2: 48 85 c9                    	testq	%rcx, %rcx
181201ef5: 0f 95 c0                    	setne	%al
181201ef8: 4d 85 f6                    	testq	%r14, %r14
181201efb: 0f 95 c2                    	setne	%dl
181201efe: 20 c2                       	andb	%al, %dl
181201f00: 80 fa 01                    	cmpb	$0x1, %dl
181201f03: 0f 85 6d ff ff ff           	jne	0x181201e76 <.luaTxt+0x2e76>
181201f09: 4c 8d bf d0 f3 00 00        	leaq	0xf3d0(%rdi), %r15
181201f10: 41 ff d7                    	callq	*%r15
181201f13: 66 0f 6f f0                 	movdqa	%xmm0, %xmm6
181201f17: 66 0f 7e c5                 	movd	%xmm0, %ebp
181201f1b: 4c 89 f1                    	movq	%r14, %rcx
181201f1e: 41 ff d7                    	callq	*%r15
181201f21: 01 ed                       	addl	%ebp, %ebp
181201f23: 81 fd 00 00 00 ff           	cmpl	$0xff000000, %ebp       # imm = 0xFF000000
181201f29: 0f 93 c0                    	setae	%al
181201f2c: 66 0f 6f 15 ac 11 00 00     	movdqa	0x11ac(%rip), %xmm2     # 0x1812030e0
181201f34: 66 0f db d6                 	pand	%xmm6, %xmm2
181201f38: f3 0f 10 0d b0 11 00 00     	movss	0x11b0(%rip), %xmm1     # 0x1812030f0
181201f40: 0f 2e ca                    	ucomiss	%xmm2, %xmm1
181201f43: 0f 92 c1                    	setb	%cl
181201f46: 08 c1                       	orb	%al, %cl
181201f48: 0f 85 28 ff ff ff           	jne	0x181201e76 <.luaTxt+0x2e76>
181201f4e: 66 0f 7e c0                 	movd	%xmm0, %eax
181201f52: 01 c0                       	addl	%eax, %eax
181201f54: 3d 00 00 00 ff              	cmpl	$0xff000000, %eax       # imm = 0xFF000000
181201f59: 0f 93 c0                    	setae	%al
181201f5c: 66 0f 6f 15 7c 11 00 00     	movdqa	0x117c(%rip), %xmm2     # 0x1812030e0
181201f64: 66 0f db d0                 	pand	%xmm0, %xmm2
181201f68: 0f 2e ca                    	ucomiss	%xmm2, %xmm1
181201f6b: 0f 92 c1                    	setb	%cl
181201f6e: 08 c1                       	orb	%al, %cl
181201f70: 0f 85 00 ff ff ff           	jne	0x181201e76 <.luaTxt+0x2e76>
181201f76: f2 0f 10 4b 34              	movsd	0x34(%rbx), %xmm1
181201f7b: 66 0f 62 f0                 	punpckldq	%xmm0, %xmm6    # xmm6 = xmm6[0],xmm0[0],xmm6[1],xmm0[1]
181201f7f: 0f 5c f1                    	subps	%xmm1, %xmm6
181201f82: 0f 13 b3 84 00 00 00        	movlps	%xmm6, 0x84(%rbx)
181201f89: e9 e8 fe ff ff              	jmp	0x181201e76 <.luaTxt+0x2e76>
181201f8e: 53                          	pushq	%rbx
181201f8f: 48 83 ec 50                 	subq	$0x50, %rsp
181201f93: 4c 8b 05 66 30 00 00        	movq	0x3066(%rip), %r8       # 0x181205000
181201f9a: 41 8b 80 bc 54 9f 00        	movl	0x9f54bc(%r8), %eax
181201fa1: 45 8b 88 c8 0e 96 00        	movl	0x960ec8(%r8), %r9d
181201fa8: 44 89 0c 24                 	movl	%r9d, (%rsp)
181201fac: 0f 28 05 4d 11 00 00        	movaps	0x114d(%rip), %xmm0     # 0x181203100
181201fb3: 0f 11 44 24 04              	movups	%xmm0, 0x4(%rsp)
181201fb8: 0f 28 05 51 11 00 00        	movaps	0x1151(%rip), %xmm0     # 0x181203110
181201fbf: 0f 11 44 24 14              	movups	%xmm0, 0x14(%rsp)
181201fc4: 89 44 24 24                 	movl	%eax, 0x24(%rsp)
181201fc8: 89 44 24 28                 	movl	%eax, 0x28(%rsp)
181201fcc: 89 44 24 2c                 	movl	%eax, 0x2c(%rsp)
181201fd0: 41 b9 27 2d 34 ff           	movl	$0xff342d27, %r9d       # imm = 0xFF342D27
181201fd6: 44 89 4c 24 30              	movl	%r9d, 0x30(%rsp)
181201fdb: 89 44 24 34                 	movl	%eax, 0x34(%rsp)
181201fdf: 89 44 24 38                 	movl	%eax, 0x38(%rsp)
181201fe3: 44 89 4c 24 3c              	movl	%r9d, 0x3c(%rsp)
181201fe8: 89 44 24 40                 	movl	%eax, 0x40(%rsp)
181201fec: b8 e0 0d 00 00              	movl	$0xde0, %eax            # imm = 0xDE0
181201ff1: 49 03 80 50 0a ca 00        	addq	0xca0a50(%r8), %rax
181201ff8: 45 31 c0                    	xorl	%r8d, %r8d
181201ffb: 4c 8d 0d 0e 1a 00 00        	leaq	0x1a0e(%rip), %r9       # 0x181203a10
181202002: 0f 28 05 17 11 00 00        	movaps	0x1117(%rip), %xmm0     # 0x181203120
181202009: 0f 28 0d 20 11 00 00        	movaps	0x1120(%rip), %xmm1     # 0x181203130
181202010: 47 8b 14 81                 	movl	(%r9,%r8,4), %r10d
181202014: 41 c1 e2 04                 	shll	$0x4, %r10d
181202018: 4d 63 d2                    	movslq	%r10d, %r10
18120201b: 49 01 c2                    	addq	%rax, %r10
18120201e: 45 31 db                    	xorl	%r11d, %r11d
181202021: 84 d2                       	testb	%dl, %dl
181202023: 74 13                       	je	0x181202038 <.luaTxt+0x3038>
181202025: 42 8a 1c 19                 	movb	(%rcx,%r11), %bl
181202029: 43 88 1c 1a                 	movb	%bl, (%r10,%r11)
18120202d: 49 ff c3                    	incq	%r11
181202030: 49 83 fb 10                 	cmpq	$0x10, %r11
181202034: 75 ef                       	jne	0x181202025 <.luaTxt+0x3025>
181202036: eb 50                       	jmp	0x181202088 <.luaTxt+0x3088>
181202038: 43 8a 1c 1a                 	movb	(%r10,%r11), %bl
18120203c: 42 88 1c 19                 	movb	%bl, (%rcx,%r11)
181202040: 49 ff c3                    	incq	%r11
181202043: 49 83 fb 10                 	cmpq	$0x10, %r11
181202047: 75 ef                       	jne	0x181202038 <.luaTxt+0x3038>
181202049: 66 42 0f 6e 14 84           	movd	(%rsp,%r8,4), %xmm2
18120204f: 66 0f 70 d2 00              	pshufd	$0x0, %xmm2, %xmm2      # xmm2 = xmm2[0,0,0,0]
181202054: 66 0f 6f da                 	movdqa	%xmm2, %xmm3
181202058: 66 0f 72 d3 18              	psrld	$0x18, %xmm3
18120205d: 66 0f 6f e2                 	movdqa	%xmm2, %xmm4
181202061: 66 0f 72 d4 10              	psrld	$0x10, %xmm4
181202066: 66 0f 6d e3                 	punpckhqdq	%xmm3, %xmm4    # xmm4 = xmm4[1],xmm3[1]
18120206a: 66 0f 6f da                 	movdqa	%xmm2, %xmm3
18120206e: 66 0f 72 d3 08              	psrld	$0x8, %xmm3
181202073: 66 0f 6c d3                 	punpcklqdq	%xmm3, %xmm2    # xmm2 = xmm2[0],xmm3[0]
181202077: 0f c6 d4 cc                 	shufps	$0xcc, %xmm4, %xmm2     # xmm2 = xmm2[0,3],xmm4[0,3]
18120207b: 0f 54 d0                    	andps	%xmm0, %xmm2
18120207e: 0f 5b d2                    	cvtdq2ps	%xmm2, %xmm2
181202081: 0f 5e d1                    	divps	%xmm1, %xmm2
181202084: 41 0f 11 12                 	movups	%xmm2, (%r10)
181202088: 49 ff c0                    	incq	%r8
18120208b: 48 83 c1 10                 	addq	$0x10, %rcx
18120208f: 49 83 f8 11                 	cmpq	$0x11, %r8
181202093: 0f 85 77 ff ff ff           	jne	0x181202010 <.luaTxt+0x3010>
181202099: 48 83 c4 50                 	addq	$0x50, %rsp
18120209d: 5b                          	popq	%rbx
18120209e: c3                          	retq
18120209f: 48 81 ec a8 00 00 00        	subq	$0xa8, %rsp
1812020a6: 8b 05 64 2f 00 00           	movl	0x2f64(%rip), %eax      # 0x181205010
1812020ac: 31 c9                       	xorl	%ecx, %ecx
1812020ae: 48 8d 15 4b 2f 00 00        	leaq	0x2f4b(%rip), %rdx      # 0x181205000
1812020b5: 80 bc 11 94 00 00 00 00     	cmpb	$0x0, 0x94(%rcx,%rdx)
1812020bd: 74 10                       	je	0x1812020cf <.luaTxt+0x30cf>
1812020bf: 48 ff c1                    	incq	%rcx
1812020c2: 48 83 f9 7f                 	cmpq	$0x7f, %rcx
1812020c6: 75 ed                       	jne	0x1812020b5 <.luaTxt+0x30b5>
1812020c8: b9 7f 00 00 00              	movl	$0x7f, %ecx
1812020cd: eb 05                       	jmp	0x1812020d4 <.luaTxt+0x30d4>
1812020cf: 48 85 c9                    	testq	%rcx, %rcx
1812020d2: 74 55                       	je	0x181202129 <.luaTxt+0x3129>
1812020d4: 45 31 c0                    	xorl	%r8d, %r8d
1812020d7: 45 8a 8c 10 94 00 00 00     	movb	0x94(%r8,%rdx), %r9b
1812020df: 46 88 4c 04 20              	movb	%r9b, 0x20(%rsp,%r8)
1812020e4: 49 ff c0                    	incq	%r8
1812020e7: 4c 39 c1                    	cmpq	%r8, %rcx
1812020ea: 75 eb                       	jne	0x1812020d7 <.luaTxt+0x30d7>
1812020ec: 31 d2                       	xorl	%edx, %edx
1812020ee: 88 54 0c 20                 	movb	%dl, 0x20(%rsp,%rcx)
1812020f2: c7 05 14 2f 00 00 00 00 00 00       	movl	$0x0, 0x2f14(%rip) # 0x181205010
1812020fc: 88 15 0b 2f 00 00           	movb	%dl, 0x2f0b(%rip)       # 0x18120500d
181202102: 83 f8 03                    	cmpl	$0x3, %eax
181202105: 75 09                       	jne	0x181202110 <.luaTxt+0x3110>
181202107: c6 05 fa 2e 00 00 00        	movb	$0x0, 0x2efa(%rip)      # 0x181205008
18120210e: eb 11                       	jmp	0x181202121 <.luaTxt+0x3121>
181202110: 83 f8 02                    	cmpl	$0x2, %eax
181202113: 0f 94 c2                    	sete	%dl
181202116: 48 8d 4c 24 20              	leaq	0x20(%rsp), %rcx
18120211b: e8 08 d3 ff ff              	callq	0x1811ff428 <.luaTxt+0x428>
181202120: 90                          	nop
181202121: 48 81 c4 a8 00 00 00        	addq	$0xa8, %rsp
181202128: c3                          	retq
181202129: 31 c9                       	xorl	%ecx, %ecx
18120212b: eb bf                       	jmp	0x1812020ec <.luaTxt+0x30ec>
18120212d: 41 56                       	pushq	%r14
18120212f: 56                          	pushq	%rsi
181202130: 57                          	pushq	%rdi
181202131: 53                          	pushq	%rbx
181202132: 48 83 ec 78                 	subq	$0x78, %rsp
181202136: 44 0f 29 4c 24 60           	movaps	%xmm9, 0x60(%rsp)
18120213c: 44 0f 29 44 24 50           	movaps	%xmm8, 0x50(%rsp)
181202142: 0f 29 7c 24 40              	movaps	%xmm7, 0x40(%rsp)
181202147: 0f 29 74 24 30              	movaps	%xmm6, 0x30(%rsp)
18120214c: 4c 89 c6                    	movq	%r8, %rsi
18120214f: 48 89 d7                    	movq	%rdx, %rdi
181202152: 48 8b 9c 24 98 00 00 00     	movq	0x98(%rsp), %rbx
18120215a: ff 15 60 32 09 00           	callq	*0x93260(%rip)          # 0x1812953c0
181202160: 48 85 f6                    	testq	%rsi, %rsi
181202163: 0f 84 1d 02 00 00           	je	0x181202386 <.luaTxt+0x3386>
181202169: 48 85 ff                    	testq	%rdi, %rdi
18120216c: 0f 84 14 02 00 00           	je	0x181202386 <.luaTxt+0x3386>
181202172: 48 3b 1d 4f 32 09 00        	cmpq	0x9324f(%rip), %rbx     # 0x1812953c8
181202179: 0f 85 07 02 00 00           	jne	0x181202386 <.luaTxt+0x3386>
18120217f: 48 8b 05 32 32 09 00        	movq	0x93232(%rip), %rax     # 0x1812953b8
181202186: 48 85 c0                    	testq	%rax, %rax
181202189: 0f 84 f7 01 00 00           	je	0x181202386 <.luaTxt+0x3386>
18120218f: 80 b8 e0 27 9f 00 00        	cmpb	$0x0, 0x9f27e0(%rax)
181202196: 0f 84 ea 01 00 00           	je	0x181202386 <.luaTxt+0x3386>
18120219c: 80 b8 f8 27 9f 00 00        	cmpb	$0x0, 0x9f27f8(%rax)
1812021a3: 0f 85 dd 01 00 00           	jne	0x181202386 <.luaTxt+0x3386>
1812021a9: 83 b8 f0 27 9f 00 05        	cmpl	$0x5, 0x9f27f0(%rax)
1812021b0: 0f 87 d0 01 00 00           	ja	0x181202386 <.luaTxt+0x3386>
1812021b6: ff 90 88 b1 56 00           	callq	*0x56b188(%rax)
1812021bc: 48 2b 05 2d 32 09 00        	subq	0x9322d(%rip), %rax     # 0x1812953f0
1812021c3: 48 3d 96 00 00 00           	cmpq	$0x96, %rax
1812021c9: 0f 87 b7 01 00 00           	ja	0x181202386 <.luaTxt+0x3386>
1812021cf: 48 8b 05 e2 31 09 00        	movq	0x931e2(%rip), %rax     # 0x1812953b8
1812021d6: 48 8b 80 50 0a ca 00        	movq	0xca0a50(%rax), %rax
1812021dd: 48 85 c0                    	testq	%rax, %rax
1812021e0: 0f 84 a0 01 00 00           	je	0x181202386 <.luaTxt+0x3386>
1812021e6: f3 0f 10 0d fa 31 09 00     	movss	0x931fa(%rip), %xmm1    # 0x1812953e8
1812021ee: f3 0f 10 05 ea 31 09 00     	movss	0x931ea(%rip), %xmm0    # 0x1812953e0
1812021f6: 0f 28 f1                    	movaps	%xmm1, %xmm6
1812021f9: f3 0f 5c f0                 	subss	%xmm0, %xmm6
1812021fd: 66 0f 7e f1                 	movd	%xmm6, %ecx
181202201: 01 c9                       	addl	%ecx, %ecx
181202203: 81 f9 00 00 00 ff           	cmpl	$0xff000000, %ecx       # imm = 0xFF000000
181202209: 0f 92 c1                    	setb	%cl
18120220c: f3 0f 10 25 2c 0f 00 00     	movss	0xf2c(%rip), %xmm4      # 0x181203140
181202214: 0f 2e e6                    	ucomiss	%xmm6, %xmm4
181202217: 0f 82 69 01 00 00           	jb	0x181202386 <.luaTxt+0x3386>
18120221d: 0f 2e 35 20 0f 00 00        	ucomiss	0xf20(%rip), %xmm6      # 0x181203144
181202224: 0f 82 5c 01 00 00           	jb	0x181202386 <.luaTxt+0x3386>
18120222a: 84 c9                       	testb	%cl, %cl
18120222c: 0f 84 54 01 00 00           	je	0x181202386 <.luaTxt+0x3386>
181202232: f3 0f 10 1d b2 31 09 00     	movss	0x931b2(%rip), %xmm3    # 0x1812953ec
18120223a: f3 0f 10 15 a2 31 09 00     	movss	0x931a2(%rip), %xmm2    # 0x1812953e4
181202242: 0f 28 fb                    	movaps	%xmm3, %xmm7
181202245: f3 0f 5c fa                 	subss	%xmm2, %xmm7
181202249: 66 0f 7e f9                 	movd	%xmm7, %ecx
18120224d: 01 c9                       	addl	%ecx, %ecx
18120224f: 81 f9 00 00 00 ff           	cmpl	$0xff000000, %ecx       # imm = 0xFF000000
181202255: 0f 92 c1                    	setb	%cl
181202258: 0f 2e e7                    	ucomiss	%xmm7, %xmm4
18120225b: 0f 82 25 01 00 00           	jb	0x181202386 <.luaTxt+0x3386>
181202261: 0f 2e 3d dc 0e 00 00        	ucomiss	0xedc(%rip), %xmm7      # 0x181203144
181202268: 0f 82 18 01 00 00           	jb	0x181202386 <.luaTxt+0x3386>
18120226e: 84 c9                       	testb	%cl, %cl
181202270: 0f 84 10 01 00 00           	je	0x181202386 <.luaTxt+0x3386>
181202276: 66 44 0f 6e 80 10 01 00 00  	movd	0x110(%rax), %xmm8
18120227f: 66 44 0f 7e c1              	movd	%xmm8, %ecx
181202284: 01 c9                       	addl	%ecx, %ecx
181202286: 81 f9 00 00 00 ff           	cmpl	$0xff000000, %ecx       # imm = 0xFF000000
18120228c: 0f 92 c1                    	setb	%cl
18120228f: 41 0f 2e c8                 	ucomiss	%xmm8, %xmm1
181202293: 0f 82 ed 00 00 00           	jb	0x181202386 <.luaTxt+0x3386>
181202299: 44 0f 2e c0                 	ucomiss	%xmm0, %xmm8
18120229d: 0f 82 e3 00 00 00           	jb	0x181202386 <.luaTxt+0x3386>
1812022a3: 84 c9                       	testb	%cl, %cl
1812022a5: 0f 84 db 00 00 00           	je	0x181202386 <.luaTxt+0x3386>
1812022ab: 66 44 0f 6e 88 14 01 00 00  	movd	0x114(%rax), %xmm9
1812022b4: 66 44 0f 7e c8              	movd	%xmm9, %eax
1812022b9: 01 c0                       	addl	%eax, %eax
1812022bb: 3d 00 00 00 ff              	cmpl	$0xff000000, %eax       # imm = 0xFF000000
1812022c0: 0f 92 c0                    	setb	%al
1812022c3: 41 0f 2e d9                 	ucomiss	%xmm9, %xmm3
1812022c7: 0f 82 b9 00 00 00           	jb	0x181202386 <.luaTxt+0x3386>
1812022cd: 44 0f 2e ca                 	ucomiss	%xmm2, %xmm9
1812022d1: 0f 82 af 00 00 00           	jb	0x181202386 <.luaTxt+0x3386>
1812022d7: 84 c0                       	testb	%al, %al
1812022d9: 0f 84 a7 00 00 00           	je	0x181202386 <.luaTxt+0x3386>
1812022df: 31 c0                       	xorl	%eax, %eax
1812022e1: 89 44 24 2c                 	movl	%eax, 0x2c(%rsp)
1812022e5: 89 44 24 28                 	movl	%eax, 0x28(%rsp)
1812022e9: 48 8b 0d e0 30 09 00        	movq	0x930e0(%rip), %rcx     # 0x1812953d0
1812022f0: 48 85 c9                    	testq	%rcx, %rcx
1812022f3: 0f 84 8d 00 00 00           	je	0x181202386 <.luaTxt+0x3386>
1812022f9: 48 8b 01                    	movq	(%rcx), %rax
1812022fc: 48 8d 5c 24 2c              	leaq	0x2c(%rsp), %rbx
181202301: 4c 8d 74 24 28              	leaq	0x28(%rsp), %r14
181202306: 48 89 da                    	movq	%rbx, %rdx
181202309: 4d 89 f0                    	movq	%r14, %r8
18120230c: ff 90 e8 01 00 00           	callq	*0x1e8(%rax)
181202312: 8b 0b                       	movl	(%rbx), %ecx
181202314: 41 8b 06                    	movl	(%r14), %eax
181202317: ba ff bf ff ff              	movl	$0xffffbfff, %edx       # imm = 0xFFFFBFFF
18120231c: 44 8d 04 11                 	leal	(%rcx,%rdx), %r8d
181202320: 41 b9 0f c0 ff ff           	movl	$0xffffc00f, %r9d       # imm = 0xFFFFC00F
181202326: 45 39 c8                    	cmpl	%r9d, %r8d
181202329: 41 0f 92 c0                 	setb	%r8b
18120232d: 01 c2                       	addl	%eax, %edx
18120232f: 44 39 ca                    	cmpl	%r9d, %edx
181202332: 0f 92 c2                    	setb	%dl
181202335: 44 08 c2                    	orb	%r8b, %dl
181202338: 75 4c                       	jne	0x181202386 <.luaTxt+0x3386>
18120233a: f3 44 0f 5c 05 9d 30 09 00  	subss	0x9309d(%rip), %xmm8    # 0x1812953e0
181202343: f3 44 0f 5e c6              	divss	%xmm6, %xmm8
181202348: f3 0f 2a c1                 	cvtsi2ss	%ecx, %xmm0
18120234c: f3 41 0f 59 c0              	mulss	%xmm8, %xmm0
181202351: f3 0f 11 07                 	movss	%xmm0, (%rdi)
181202355: f3 44 0f 5c 0d 86 30 09 00  	subss	0x93086(%rip), %xmm9    # 0x1812953e4
18120235e: 0f 57 c0                    	xorps	%xmm0, %xmm0
181202361: f3 0f 2a c0                 	cvtsi2ss	%eax, %xmm0
181202365: f3 44 0f 5e cf              	divss	%xmm7, %xmm9
18120236a: f3 41 0f 59 c1              	mulss	%xmm9, %xmm0
18120236f: f3 0f 11 06                 	movss	%xmm0, (%rsi)
181202373: 89 0d b7 30 09 00           	movl	%ecx, 0x930b7(%rip)     # 0x181295430
181202379: 89 05 b5 30 09 00           	movl	%eax, 0x930b5(%rip)     # 0x181295434
18120237f: 48 ff 05 9a 30 09 00        	incq	0x9309a(%rip)           # 0x181295420
181202386: 0f 28 74 24 30              	movaps	0x30(%rsp), %xmm6
18120238b: 0f 28 7c 24 40              	movaps	0x40(%rsp), %xmm7
181202390: 44 0f 28 44 24 50           	movaps	0x50(%rsp), %xmm8
181202396: 44 0f 28 4c 24 60           	movaps	0x60(%rsp), %xmm9
18120239c: 48 83 c4 78                 	addq	$0x78, %rsp
1812023a0: 5b                          	popq	%rbx
1812023a1: 5f                          	popq	%rdi
1812023a2: 5e                          	popq	%rsi
1812023a3: 41 5e                       	popq	%r14
1812023a5: c3                          	retq
