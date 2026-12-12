
D:\Desktop\cs\test.dll:	file format coff-x86-64

Disassembly of section .relTxt:

00000001813a0000 <.relTxt>:
1813a0000: 48 83 ec 28                 	subq	$0x28, %rsp
1813a0004: 8a 05 f6 0f 00 00           	movb	0xff6(%rip), %al        # 0x1813a1000
1813a000a: 88 44 24 20                 	movb	%al, 0x20(%rsp)
1813a000e: c6 05 eb 0f 00 00 01        	movb	$0x1, 0xfeb(%rip)       # 0x1813a1000
1813a0015: e8 26 1d fa ff              	callq	0x181341d40
1813a001a: 8a 4c 24 20                 	movb	0x20(%rsp), %cl
1813a001e: 88 0d dc 0f 00 00           	movb	%cl, 0xfdc(%rip)        # 0x1813a1000
1813a0024: 48 83 c4 28                 	addq	$0x28, %rsp
1813a0028: c3                          	retq
		...
1813a007d: 00 00                       	addb	%al, (%rax)
1813a007f: 00 f3                       	addb	%dh, %bl
1813a0081: 44 0f 10 25 23 c7 50 ff     	movups	-0xaf38dd(%rip), %xmm12 # 0x1808ac7ac
1813a0089: 80 3d 70 0f 00 00 00        	cmpb	$0x0, 0xf70(%rip)       # 0x1813a1000
1813a0090: 74 09                       	je	0x1813a009b <.relTxt+0x9b>
1813a0092: f3 44 0f 10 25 75 0f 00 00  	movss	0xf75(%rip), %xmm12     # 0x1813a1010
1813a009b: c3                          	retq
		...
1813a00c0: 66 0f 6f 05 28 dc 50 ff     	movdqa	-0xaf23d8(%rip), %xmm0  # 0x1808adcf0
1813a00c8: 80 3d 31 0f 00 00 00        	cmpb	$0x0, 0xf31(%rip)       # 0x1813a1000
1813a00cf: 74 08                       	je	0x1813a00d9 <.relTxt+0xd9>
1813a00d1: 66 0f 6f 05 47 0f 00 00     	movdqa	0xf47(%rip), %xmm0      # 0x1813a1020
1813a00d9: c3                          	retq
		...
1813a00fe: 00 00                       	addb	%al, (%rax)
1813a0100: f3 44 0f 10 8c 24 f8 00 00 00       	movss	0xf8(%rsp), %xmm9
1813a010a: 80 3d ef 0e 00 00 00        	cmpb	$0x0, 0xeef(%rip)       # 0x1813a1000
1813a0111: 74 37                       	je	0x1813a014a <.relTxt+0x14a>
1813a0113: 48 8d 05 23 86 f1 fe        	leaq	-0x10e79dd(%rip), %rax  # 0x1802b873d <fprintf+0x65dd>
1813a011a: 48 39 84 24 f0 00 00 00     	cmpq	%rax, 0xf0(%rsp)
1813a0122: 75 26                       	jne	0x1813a014a <.relTxt+0x14a>
1813a0124: 0f 28 c8                    	movaps	%xmm0, %xmm1
1813a0127: f3 41 0f 5c 0c 24           	subss	(%r12), %xmm1
1813a012d: f3 41 0f 5c c9              	subss	%xmm9, %xmm1
1813a0132: f3 0f 5f ce                 	maxss	%xmm6, %xmm1
1813a0136: f3 0f 59 0d b6 c0 50 ff     	mulss	-0xaf3f4a(%rip), %xmm1  # 0x1808ac1f4
1813a013e: f3 41 0f 58 0c 24           	addss	(%r12), %xmm1
1813a0144: f3 41 0f 11 0c 24           	movss	%xmm1, (%r12)
1813a014a: c3                          	retq
		...
1813a03ff: 00 80 3d 89 9d 57           	addb	%al, 0x579d893d(%rax)
1813a0405: ff 00                       	incl	(%rax)
1813a0407: 0f 84 27 00 00 00           	je	0x1813a0434 <.relTxt+0x434>
1813a040d: 81 fb 01 01 00 00           	cmpl	$0x101, %ebx            # imm = 0x101
1813a0413: 0f 84 1b 00 00 00           	je	0x1813a0434 <.relTxt+0x434>
1813a0419: 81 fb 05 01 00 00           	cmpl	$0x105, %ebx            # imm = 0x105
1813a041f: 0f 84 0f 00 00 00           	je	0x1813a0434 <.relTxt+0x434>
1813a0425: 8d 83 00 ff ff ff           	leal	-0x100(%rbx), %eax
1813a042b: 83 f8 09                    	cmpl	$0x9, %eax
1813a042e: 0f 86 0a 00 00 00           	jbe	0x1813a043e <.relTxt+0x43e>
1813a0434: 48 89 7c 24 20              	movq	%rdi, 0x20(%rsp)
1813a0439: e9 83 d7 e2 fe              	jmp	0x1801cdbc1 <_scprintf+0x115f01>
1813a043e: e9 57 d7 e2 fe              	jmp	0x1801cdb9a <_scprintf+0x115eda>
		...
1813a05ff: 00 44 89 6c                 	addb	%al, 0x6c(%rcx,%rcx,4)
1813a0603: 24 5c                       	andb	$0x5c, %al
1813a0605: 48 85 d2                    	testq	%rdx, %rdx
1813a0608: 0f 84 54 00 00 00           	je	0x1813a0662 <.relTxt+0x662>
1813a060e: 80 3d 78 46 92 ff 00        	cmpb	$0x0, -0x6db988(%rip)   # 0x180cc4c8d
1813a0615: 0f 85 47 00 00 00           	jne	0x1813a0662 <.relTxt+0x662>
1813a061b: ff 15 67 ab 1c ff           	callq	*-0xe35499(%rip)        # 0x18056b188
1813a0621: 48 3b 05 e8 0b 00 00        	cmpq	0xbe8(%rip), %rax       # 0x1813a1210
1813a0628: 0f 82 34 00 00 00           	jb	0x1813a0662 <.relTxt+0x662>
1813a062e: 48 8d 88 e8 03 00 00        	leaq	0x3e8(%rax), %rcx
1813a0635: 48 89 0d d4 0b 00 00        	movq	%rcx, 0xbd4(%rip)       # 0x1813a1210
1813a063c: c6 05 4a 46 92 ff 01        	movb	$0x1, -0x6db9b6(%rip)   # 0x180cc4c8d
1813a0643: c7 05 c3 49 e4 ff 00 00 00 00       	movl	$0x0, -0x1bb63d(%rip) # 0x1811e5010
1813a064d: c7 05 9d c2 94 ff 00 00 00 00       	movl	$0x0, -0x6b3d63(%rip) # 0x180cec8f4
1813a0657: 48 c7 05 fe c1 94 ff 00 00 00 00    	movq	$0x0, -0x6b3e02(%rip) # 0x180cec860
1813a0662: 48 8b 4c 24 40              	movq	0x40(%rsp), %rcx
1813a0667: 48 8b 54 24 48              	movq	0x48(%rsp), %rdx
1813a066c: e9 d2 09 e2 ff              	jmp	0x1811c1043
		...
1813a07fd: 00 00                       	addb	%al, (%rax)
1813a07ff: 00 0f                       	addb	%cl, (%rdi)
1813a0801: 11 44 24 30                 	adcl	%eax, 0x30(%rsp)
1813a0805: 48 c7 44 24 40 00 00 00 00  	movq	$0x0, 0x40(%rsp)
1813a080e: 48 8b 05 43 13 5c ff        	movq	-0xa3ecbd(%rip), %rax   # 0x180961b58
1813a0815: 48 85 c0                    	testq	%rax, %rax
1813a0818: 0f 84 cc 00 00 00           	je	0x1813a08ea <.relTxt+0x8ea>
1813a081e: 48 8b 95 08 00 00 00        	movq	0x8(%rbp), %rdx
1813a0825: 48 85 d2                    	testq	%rdx, %rdx
1813a0828: 0f 84 4b 00 00 00           	je	0x1813a0879 <.relTxt+0x879>
1813a082e: f7 85 14 00 00 00 00 00 00 c0       	testl	$0xc0000000, 0x14(%rbp) # imm = 0xC0000000
1813a0838: 0f 85 3b 00 00 00           	jne	0x1813a0879 <.relTxt+0x879>
1813a083e: 48 8d 8d 18 00 00 00        	leaq	0x18(%rbp), %rcx
1813a0845: 48 39 ca                    	cmpq	%rcx, %rdx
1813a0848: 0f 84 2b 00 00 00           	je	0x1813a0879 <.relTxt+0x879>
1813a084e: 48 39 e2                    	cmpq	%rsp, %rdx
1813a0851: 0f 82 10 00 00 00           	jb	0x1813a0867 <.relTxt+0x867>
1813a0857: 48 8d 8d d8 1d 00 00        	leaq	0x1dd8(%rbp), %rcx
1813a085e: 48 39 ca                    	cmpq	%rcx, %rdx
1813a0861: 0f 82 12 00 00 00           	jb	0x1813a0879 <.relTxt+0x879>
1813a0867: 48 89 54 24 40              	movq	%rdx, 0x40(%rsp)
1813a086c: 48 89 d1                    	movq	%rdx, %rcx
1813a086f: ff d0                       	callq	*%rax
1813a0871: f0                          	lock
1813a0872: 48 ff 05 a7 09 00 00        	incq	0x9a7(%rip)             # 0x1813a1220
1813a0879: 48 8b 05 d8 12 5c ff        	movq	-0xa3ed28(%rip), %rax   # 0x180961b58
1813a0880: 48 85 c0                    	testq	%rax, %rax
1813a0883: 0f 84 61 00 00 00           	je	0x1813a08ea <.relTxt+0x8ea>
1813a0889: 48 8b 95 28 1c 00 00        	movq	0x1c28(%rbp), %rdx
1813a0890: 48 85 d2                    	testq	%rdx, %rdx
1813a0893: 0f 84 51 00 00 00           	je	0x1813a08ea <.relTxt+0x8ea>
1813a0899: f7 85 34 1c 00 00 00 00 00 c0       	testl	$0xc0000000, 0x1c34(%rbp) # imm = 0xC0000000
1813a08a3: 0f 85 41 00 00 00           	jne	0x1813a08ea <.relTxt+0x8ea>
1813a08a9: 48 8d 8d 38 1c 00 00        	leaq	0x1c38(%rbp), %rcx
1813a08b0: 48 39 ca                    	cmpq	%rcx, %rdx
1813a08b3: 0f 84 31 00 00 00           	je	0x1813a08ea <.relTxt+0x8ea>
1813a08b9: 48 39 e2                    	cmpq	%rsp, %rdx
1813a08bc: 0f 82 10 00 00 00           	jb	0x1813a08d2 <.relTxt+0x8d2>
1813a08c2: 48 8d 8d d8 1d 00 00        	leaq	0x1dd8(%rbp), %rcx
1813a08c9: 48 39 ca                    	cmpq	%rcx, %rdx
1813a08cc: 0f 82 18 00 00 00           	jb	0x1813a08ea <.relTxt+0x8ea>
1813a08d2: 48 3b 54 24 40              	cmpq	0x40(%rsp), %rdx
1813a08d7: 0f 84 0d 00 00 00           	je	0x1813a08ea <.relTxt+0x8ea>
1813a08dd: 48 89 d1                    	movq	%rdx, %rcx
1813a08e0: ff d0                       	callq	*%rax
1813a08e2: f0                          	lock
1813a08e3: 48 ff 05 3e 09 00 00        	incq	0x93e(%rip)             # 0x1813a1228
1813a08ea: 0f 10 44 24 30              	movups	0x30(%rsp), %xmm0
1813a08ef: 48 8b 8d 60 1d 00 00        	movq	0x1d60(%rbp), %rcx
1813a08f6: e9 18 d4 0c ff              	jmp	0x18046dd13 <_vsnprintf+0x97a43>
		...
1813a09ff: 00 48 83                    	addb	%cl, -0x7d(%rax)
1813a0a02: ec                          	inb	%dx, %al
1813a0a03: 48 48 89 4c 24 20           	movq	%rcx, 0x20(%rsp)
1813a0a09: e8 f2 01 00 00              	callq	0x1813a0c00 <.relTxt+0xc00>
1813a0a0e: 84 c0                       	testb	%al, %al
1813a0a10: 0f 84 1b 00 00 00           	je	0x1813a0a31 <.relTxt+0xa31>
1813a0a16: 48 89 44 24 28              	movq	%rax, 0x28(%rsp)
1813a0a1b: 48 8b 54 24 20              	movq	0x20(%rsp), %rdx
1813a0a20: 48 8d 0d d9 f5 c5 fe        	leaq	-0x13a0a27(%rip), %rcx  # 0x180000000
1813a0a27: e8 14 b8 4f 00              	callq	0x18189c240
1813a0a2c: 48 8b 44 24 28              	movq	0x28(%rsp), %rax
1813a0a31: 48 83 c4 48                 	addq	$0x48, %rsp
1813a0a35: c3                          	retq
		...
1813a0afe: 00 00                       	addb	%al, (%rax)
1813a0b00: 48 83 ec 48                 	subq	$0x48, %rsp
1813a0b04: 48 89 4c 24 20              	movq	%rcx, 0x20(%rsp)
1813a0b09: e8 32 01 00 00              	callq	0x1813a0c40 <.relTxt+0xc40>
1813a0b0e: 84 c0                       	testb	%al, %al
1813a0b10: 0f 84 1b 00 00 00           	je	0x1813a0b31 <.relTxt+0xb31>
1813a0b16: 48 89 44 24 28              	movq	%rax, 0x28(%rsp)
1813a0b1b: 48 8b 54 24 20              	movq	0x20(%rsp), %rdx
1813a0b20: 48 8d 0d d9 f4 c5 fe        	leaq	-0x13a0b27(%rip), %rcx  # 0x180000000
1813a0b27: e8 c4 b6 4f 00              	callq	0x18189c1f0
1813a0b2c: 48 8b 44 24 28              	movq	0x28(%rsp), %rax
1813a0b31: 48 83 c4 48                 	addq	$0x48, %rsp
1813a0b35: c3                          	retq
		...
1813a0bfe: 00 00                       	addb	%al, (%rax)
1813a0c00: 48 89 5c 24 10              	movq	%rbx, 0x10(%rsp)
1813a0c05: 48 89 74 24 18              	movq	%rsi, 0x18(%rsp)
1813a0c0a: 4c 8d 1d 99 c0 d5 fe        	leaq	-0x12a3f67(%rip), %r11  # 0x1800fccaa <_scprintf+0x44fea>
1813a0c11: 41 ff e3                    	jmpq	*%r11
		...
1813a0c40: 40 55                       	pushq	%rbp
1813a0c42: 53                          	pushq	%rbx
1813a0c43: 56                          	pushq	%rsi
1813a0c44: 57                          	pushq	%rdi
1813a0c45: 41 54                       	pushq	%r12
1813a0c47: 41 55                       	pushq	%r13
1813a0c49: 4c 8d 1d a9 c3 d5 fe        	leaq	-0x12a3c57(%rip), %r11  # 0x1800fcff9 <_scprintf+0x45339>
1813a0c50: 41 ff e3                    	jmpq	*%r11
		...
1813a0cff: 00 48 83                    	addb	%cl, -0x7d(%rax)
1813a0d02: ec                          	inb	%dx, %al
1813a0d03: 48 48 89 4c 24 20           	movq	%rcx, 0x20(%rsp)
1813a0d09: 48 89 54 24 28              	movq	%rdx, 0x28(%rsp)
1813a0d0e: 4c 89 44 24 30              	movq	%r8, 0x30(%rsp)
1813a0d13: 83 79 0c 00                 	cmpl	$0x0, 0xc(%rcx)
1813a0d17: 0f 85 ee 00 00 00           	jne	0x1813a0e0b <.relTxt+0xe0b>
1813a0d1d: 80 79 1e 00                 	cmpb	$0x0, 0x1e(%rcx)
1813a0d21: 0f 84 e4 00 00 00           	je	0x1813a0e0b <.relTxt+0xe0b>
1813a0d27: 80 b9 18 02 00 00 00        	cmpb	$0x0, 0x218(%rcx)
1813a0d2e: 0f 85 d7 00 00 00           	jne	0x1813a0e0b <.relTxt+0xe0b>
1813a0d34: 80 3d 71 06 58 ff 00        	cmpb	$0x0, -0xa7f98f(%rip)   # 0x1809213ac
1813a0d3b: 0f 84 0d 00 00 00           	je	0x1813a0d4e <.relTxt+0xd4e>
1813a0d41: 80 3d 78 06 58 ff 00        	cmpb	$0x0, -0xa7f988(%rip)   # 0x1809213c0
1813a0d48: 0f 84 bd 00 00 00           	je	0x1813a0e0b <.relTxt+0xe0b>
1813a0d4e: 8b 05 f0 8e 95 ff           	movl	-0x6a7110(%rip), %eax   # 0x180cf9c44
1813a0d54: 85 c0                       	testl	%eax, %eax
1813a0d56: 0f 84 af 00 00 00           	je	0x1813a0e0b <.relTxt+0xe0b>
1813a0d5c: 49 8d 0c 00                 	leaq	(%r8,%rax), %rcx
1813a0d60: e8 bb 04 c7 fe              	callq	0x180011220
1813a0d65: 84 c0                       	testb	%al, %al
1813a0d67: 0f 85 9e 00 00 00           	jne	0x1813a0e0b <.relTxt+0xe0b>
1813a0d6d: 8b 05 d5 8e 95 ff           	movl	-0x6a712b(%rip), %eax   # 0x180cf9c48
1813a0d73: 85 c0                       	testl	%eax, %eax
1813a0d75: 0f 84 90 00 00 00           	je	0x1813a0e0b <.relTxt+0xe0b>
1813a0d7b: 48 8b 4c 24 30              	movq	0x30(%rsp), %rcx
1813a0d80: 48 03 c8                    	addq	%rax, %rcx
1813a0d83: e8 48 e6 c6 fe              	callq	0x18000f3d0
1813a0d88: 0f 57 c9                    	xorps	%xmm1, %xmm1
1813a0d8b: 0f 2e c1                    	ucomiss	%xmm1, %xmm0
1813a0d8e: 0f 8a 77 00 00 00           	jp	0x1813a0e0b <.relTxt+0xe0b>
1813a0d94: 0f 85 71 00 00 00           	jne	0x1813a0e0b <.relTxt+0xe0b>
1813a0d9a: ff 15 e8 a3 1c ff           	callq	*-0xe35c18(%rip)        # 0x18056b188
1813a0da0: 48 89 44 24 38              	movq	%rax, 0x38(%rsp)
1813a0da5: 48 8b 4c 24 20              	movq	0x20(%rsp), %rcx
1813a0daa: 48 3b 0d cf 04 00 00        	cmpq	0x4cf(%rip), %rcx       # 0x1813a1280
1813a0db1: 0f 85 30 00 00 00           	jne	0x1813a0de7 <.relTxt+0xde7>
1813a0db7: 48 8b 4c 24 30              	movq	0x30(%rsp), %rcx
1813a0dbc: 48 3b 0d c5 04 00 00        	cmpq	0x4c5(%rip), %rcx       # 0x1813a1288
1813a0dc3: 0f 85 1e 00 00 00           	jne	0x1813a0de7 <.relTxt+0xde7>
1813a0dc9: 48 2b 05 c0 04 00 00        	subq	0x4c0(%rip), %rax       # 0x1813a1290
1813a0dd0: 48 83 f8 1e                 	cmpq	$0x1e, %rax
1813a0dd4: 0f 83 0d 00 00 00           	jae	0x1813a0de7 <.relTxt+0xde7>
1813a0dda: f0                          	lock
1813a0ddb: 48 ff 05 e6 04 00 00        	incq	0x4e6(%rip)             # 0x1813a12c8
1813a0de2: e9 40 00 00 00              	jmp	0x1813a0e27 <.relTxt+0xe27>
1813a0de7: 48 8b 44 24 20              	movq	0x20(%rsp), %rax
1813a0dec: 48 89 05 8d 04 00 00        	movq	%rax, 0x48d(%rip)       # 0x1813a1280
1813a0df3: 48 8b 44 24 30              	movq	0x30(%rsp), %rax
1813a0df8: 48 89 05 89 04 00 00        	movq	%rax, 0x489(%rip)       # 0x1813a1288
1813a0dff: 48 8b 44 24 38              	movq	0x38(%rsp), %rax
1813a0e04: 48 89 05 85 04 00 00        	movq	%rax, 0x485(%rip)       # 0x1813a1290
1813a0e0b: f0                          	lock
1813a0e0c: 48 ff 05 ad 04 00 00        	incq	0x4ad(%rip)             # 0x1813a12c0
1813a0e13: 48 8b 4c 24 20              	movq	0x20(%rsp), %rcx
1813a0e18: 48 8b 54 24 28              	movq	0x28(%rsp), %rdx
1813a0e1d: 4c 8b 44 24 30              	movq	0x30(%rsp), %r8
1813a0e22: e8 99 c8 ea fe              	callq	0x18024d6c0 <_scprintf+0x195a00>
1813a0e27: 48 83 c4 48                 	addq	$0x48, %rsp
1813a0e2b: c3                          	retq
		...
