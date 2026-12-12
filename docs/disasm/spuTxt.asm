
D:\Desktop\cs\test.dll:	file format coff-x86-64

Disassembly of section .spuTxt:

00000001812c9000 <.spuTxt>:
1812c9000: 48 83 ec 28                 	subq	$0x28, %rsp
1812c9004: 0f 29 7c 24 10              	movaps	%xmm7, 0x10(%rsp)
1812c9009: 0f 29 34 24                 	movaps	%xmm6, (%rsp)
1812c900d: f2 0f 10 02                 	movsd	(%rdx), %xmm0
1812c9011: f2 0f 10 49 08              	movsd	0x8(%rcx), %xmm1
1812c9016: 0f 28 d0                    	movaps	%xmm0, %xmm2
1812c9019: 0f 16 d1                    	movlhps	%xmm1, %xmm2            # xmm2 = xmm2[0],xmm1[0]
1812c901c: f2 0f 10 1d dc 0f 00 00     	movsd	0xfdc(%rip), %xmm3      # 0x1812ca000
1812c9024: 0f c2 da 01                 	cmpltps	%xmm2, %xmm3
1812c9028: 0f c2 15 e0 0f 00 00 01     	cmpltps	0xfe0(%rip), %xmm2      # 0x1812ca010
1812c9030: 66 0f 6b d3                 	packssdw	%xmm3, %xmm2
1812c9034: 66 0f 63 d2                 	packsswb	%xmm2, %xmm2
1812c9038: 66 0f d7 c2                 	pmovmskb	%xmm2, %eax
1812c903c: 3c ff                       	cmpb	$-0x1, %al
1812c903e: 0f 85 c4 00 00 00           	jne	0x1812c9108 <.spuTxt+0x108>
1812c9044: f3 0f 10 19                 	movss	(%rcx), %xmm3
1812c9048: 0f 28 25 d1 0f 00 00        	movaps	0xfd1(%rip), %xmm4      # 0x1812ca020
1812c904f: 0f 54 e3                    	andps	%xmm3, %xmm4
1812c9052: f3 0f 10 15 d6 0f 00 00     	movss	0xfd6(%rip), %xmm2      # 0x1812ca030
1812c905a: 0f 2e d4                    	ucomiss	%xmm4, %xmm2
1812c905d: 0f 86 a5 00 00 00           	jbe	0x1812c9108 <.spuTxt+0x108>
1812c9063: f3 0f 10 61 04              	movss	0x4(%rcx), %xmm4
1812c9068: 0f 28 2d b1 0f 00 00        	movaps	0xfb1(%rip), %xmm5      # 0x1812ca020
1812c906f: 0f 54 ec                    	andps	%xmm4, %xmm5
1812c9072: 0f 2e d5                    	ucomiss	%xmm5, %xmm2
1812c9075: 0f 86 8d 00 00 00           	jbe	0x1812c9108 <.spuTxt+0x108>
1812c907b: f3 0f 10 52 04              	movss	0x4(%rdx), %xmm2
1812c9080: f3 0f 10 2d ac 0f 00 00     	movss	0xfac(%rip), %xmm5      # 0x1812ca034
1812c9088: 0f 28 f1                    	movaps	%xmm1, %xmm6
1812c908b: f3 0f 5e f5                 	divss	%xmm5, %xmm6
1812c908f: f3 0f 10 2d a1 0f 00 00     	movss	0xfa1(%rip), %xmm5      # 0x1812ca038
1812c9097: f3 0f 5f ee                 	maxss	%xmm6, %xmm5
1812c909b: f3 0f 10 35 99 0f 00 00     	movss	0xf99(%rip), %xmm6      # 0x1812ca03c
1812c90a3: f3 0f 5d f5                 	minss	%xmm5, %xmm6
1812c90a7: f3 0f 58 61 0c              	addss	0xc(%rcx), %xmm4
1812c90ac: f3 0f 10 2d 8c 0f 00 00     	movss	0xf8c(%rip), %xmm5      # 0x1812ca040
1812c90b4: 0f 28 fe                    	movaps	%xmm6, %xmm7
1812c90b7: f3 0f 59 fd                 	mulss	%xmm5, %xmm7
1812c90bb: f3 0f 58 fc                 	addss	%xmm4, %xmm7
1812c90bf: 0f 28 e5                    	movaps	%xmm5, %xmm4
1812c90c2: f3 0f 5f e7                 	maxss	%xmm7, %xmm4
1812c90c6: f3 0f 5c d4                 	subss	%xmm4, %xmm2
1812c90ca: f3 0f 58 15 72 0f 00 00     	addss	0xf72(%rip), %xmm2      # 0x1812ca044
1812c90d2: 0f 2e 15 6f 0f 00 00        	ucomiss	0xf6f(%rip), %xmm2      # 0x1812ca048
1812c90d9: 72 2d                       	jb	0x1812c9108 <.spuTxt+0x108>
1812c90db: f3 0f 59 35 69 0f 00 00     	mulss	0xf69(%rip), %xmm6      # 0x1812ca04c
1812c90e3: f3 0f 10 3d 65 0f 00 00     	movss	0xf65(%rip), %xmm7      # 0x1812ca050
1812c90eb: f3 0f 58 f8                 	addss	%xmm0, %xmm7
1812c90ef: f3 0f 5d fe                 	minss	%xmm6, %xmm7
1812c90f3: f3 0f 59 15 59 0f 00 00     	mulss	0xf59(%rip), %xmm2      # 0x1812ca054
1812c90fb: f3 0f 5d d7                 	minss	%xmm7, %xmm2
1812c90ff: 0f 2e 15 52 0f 00 00        	ucomiss	0xf52(%rip), %xmm2      # 0x1812ca058
1812c9106: 73 10                       	jae	0x1812c9118 <.spuTxt+0x118>
1812c9108: 31 c0                       	xorl	%eax, %eax
1812c910a: 0f 28 34 24                 	movaps	(%rsp), %xmm6
1812c910e: 0f 28 7c 24 10              	movaps	0x10(%rsp), %xmm7
1812c9113: 48 83 c4 28                 	addq	$0x28, %rsp
1812c9117: c3                          	retq
1812c9118: f3 0f 5c ca                 	subss	%xmm2, %xmm1
1812c911c: f3 0f 59 0d 14 0f 00 00     	mulss	0xf14(%rip), %xmm1      # 0x1812ca038
1812c9124: f3 0f 58 cb                 	addss	%xmm3, %xmm1
1812c9128: f3 0f 5f e9                 	maxss	%xmm1, %xmm5
1812c912c: 0f 28 ca                    	movaps	%xmm2, %xmm1
1812c912f: f3 0f 58 cd                 	addss	%xmm5, %xmm1
1812c9133: f3 0f 58 05 09 0f 00 00     	addss	0xf09(%rip), %xmm0      # 0x1812ca044
1812c913b: 0f 28 d8                    	movaps	%xmm0, %xmm3
1812c913e: f3 0f 5c da                 	subss	%xmm2, %xmm3
1812c9142: f3 0f c2 c1 01              	cmpltss	%xmm1, %xmm0
1812c9147: 0f 54 d8                    	andps	%xmm0, %xmm3
1812c914a: 0f 55 c5                    	andnps	%xmm5, %xmm0
1812c914d: 0f 56 c3                    	orps	%xmm3, %xmm0
1812c9150: f3 41 0f 11 00              	movss	%xmm0, (%r8)
1812c9155: f3 41 0f 11 60 04           	movss	%xmm4, 0x4(%r8)
1812c915b: f3 41 0f 11 50 08           	movss	%xmm2, 0x8(%r8)
1812c9161: f3 0f 5e 15 eb 0e 00 00     	divss	0xeeb(%rip), %xmm2      # 0x1812ca054
1812c9169: f3 41 0f 11 50 0c           	movss	%xmm2, 0xc(%r8)
1812c916f: b0 01                       	movb	$0x1, %al
1812c9171: eb 97                       	jmp	0x1812c910a <.spuTxt+0x10a>
1812c9173: 41 57                       	pushq	%r15
1812c9175: 41 56                       	pushq	%r14
1812c9177: 41 55                       	pushq	%r13
1812c9179: 41 54                       	pushq	%r12
1812c917b: 56                          	pushq	%rsi
1812c917c: 57                          	pushq	%rdi
1812c917d: 55                          	pushq	%rbp
1812c917e: 53                          	pushq	%rbx
1812c917f: 48 81 ec 08 01 00 00        	subq	$0x108, %rsp            # imm = 0x108
1812c9186: 0f 29 b4 24 f0 00 00 00     	movaps	%xmm6, 0xf0(%rsp)
1812c918e: 48 8b b9 50 0a ca 00        	movq	0xca0a50(%rcx), %rdi
1812c9195: 48 85 ff                    	testq	%rdi, %rdi
1812c9198: 0f 84 78 02 00 00           	je	0x1812c9416 <.spuTxt+0x416>
1812c919e: 48 8b 87 f8 14 00 00        	movq	0x14f8(%rdi), %rax
1812c91a5: 48 85 c0                    	testq	%rax, %rax
1812c91a8: 0f 84 68 02 00 00           	je	0x1812c9416 <.spuTxt+0x416>
1812c91ae: 80 b9 90 a1 91 00 00        	cmpb	$0x0, 0x91a190(%rcx)
1812c91b5: e9 5c 02 00 00              	jmp	0x1812c9416 <.spuTxt+0x416>
1812c91ba: 90                          	nop
1812c91bb: 0f 10 40 28                 	movups	0x28(%rax), %xmm0
1812c91bf: 0f 29 44 24 60              	movaps	%xmm0, 0x60(%rsp)
1812c91c4: 4c 8d b9 b0 75 3e 00        	leaq	0x3e75b0(%rcx), %r15
1812c91cb: 49 89 cd                    	movq	%rcx, %r13
1812c91ce: 41 ff d7                    	callq	*%r15
1812c91d1: 49 83 bd 10 1a ca 00 00     	cmpq	$0x0, 0xca1a10(%r13)
1812c91d9: 0f 84 1b 02 00 00           	je	0x1812c93fa <.spuTxt+0x3fa>
1812c91df: f2 0f 10 47 10              	movsd	0x10(%rdi), %xmm0
1812c91e4: 48 8d 94 24 98 00 00 00     	leaq	0x98(%rsp), %rdx
1812c91ec: f2 0f 11 02                 	movsd	%xmm0, (%rdx)
1812c91f0: 48 8d 4c 24 60              	leaq	0x60(%rsp), %rcx
1812c91f5: 4c 8d 44 24 50              	leaq	0x50(%rsp), %r8
1812c91fa: e8 01 fe ff ff              	callq	0x1812c9000 <.spuTxt>
1812c91ff: 84 c0                       	testb	%al, %al
1812c9201: 0f 84 f3 01 00 00           	je	0x1812c93fa <.spuTxt+0x3fa>
1812c9207: 0f 10 05 6a 0e 00 00        	movups	0xe6a(%rip), %xmm0      # 0x1812ca078
1812c920e: 48 8d 94 24 d0 00 00 00     	leaq	0xd0(%rsp), %rdx
1812c9216: 0f 29 42 10                 	movaps	%xmm0, 0x10(%rdx)
1812c921a: 0f 10 05 47 0e 00 00        	movups	0xe47(%rip), %xmm0      # 0x1812ca068
1812c9221: 0f 29 02                    	movaps	%xmm0, (%rdx)
1812c9224: 0f 57 c0                    	xorps	%xmm0, %xmm0
1812c9227: 48 8d b4 24 a0 00 00 00     	leaq	0xa0(%rsp), %rsi
1812c922f: 0f 29 06                    	movaps	%xmm0, (%rsi)
1812c9232: 48 c7 46 10 00 00 00 00     	movq	$0x0, 0x10(%rsi)
1812c923a: 49 8d 85 70 ef 39 00        	leaq	0x39ef70(%r13), %rax
1812c9241: c7 44 24 28 f0 00 00 00     	movl	$0xf0, 0x28(%rsp)
1812c9249: c7 44 24 20 68 01 00 00     	movl	$0x168, 0x20(%rsp)      # imm = 0x168
1812c9251: 4c 8d 05 38 0e 00 00        	leaq	0xe38(%rip), %r8        # 0x1812ca090
1812c9258: 41 b9 b8 34 02 00           	movl	$0x234b8, %r9d          # imm = 0x234B8
1812c925e: 48 89 f1                    	movq	%rsi, %rcx
1812c9261: ff d0                       	callq	*%rax
1812c9263: 48 83 3e 00                 	cmpq	$0x0, (%rsi)
1812c9267: 0f 84 8d 01 00 00           	je	0x1812c93fa <.spuTxt+0x3fa>
1812c926d: 80 8f 38 1f 00 00 03        	orb	$0x3, 0x1f38(%rdi)
1812c9274: f2 0f 10 44 24 50           	movsd	0x50(%rsp), %xmm0
1812c927a: 0f 11 87 48 1f 00 00        	movups	%xmm0, 0x1f48(%rdi)
1812c9281: b8 01 00 00 00              	movl	$0x1, %eax
1812c9286: 89 87 3c 1f 00 00           	movl	%eax, 0x1f3c(%rdi)
1812c928c: f2 0f 10 74 24 58           	movsd	0x58(%rsp), %xmm6
1812c9292: f2 0f 11 b7 58 1f 00 00     	movsd	%xmm6, 0x1f58(%rdi)
1812c929a: 89 87 40 1f 00 00           	movl	%eax, 0x1f40(%rdi)
1812c92a0: 48 8d b4 24 90 00 00 00     	leaq	0x90(%rsp), %rsi
1812c92a8: 48 c7 06 00 00 00 00        	movq	$0x0, (%rsi)
1812c92af: 49 8d 85 a0 89 3d 00        	leaq	0x3d89a0(%r13), %rax
1812c92b6: b9 02 00 00 00              	movl	$0x2, %ecx
1812c92bb: 48 89 f2                    	movq	%rsi, %rdx
1812c92be: ff d0                       	callq	*%rax
1812c92c0: 49 8d 85 20 4f 3e 00        	leaq	0x3e4f20(%r13), %rax
1812c92c7: 48 8d 0d 7a 42 02 00        	leaq	0x2427a(%rip), %rcx     # 0x1812ed548
1812c92ce: 31 d2                       	xorl	%edx, %edx
1812c92d0: 41 b8 bf 31 03 00           	movl	$0x331bf, %r8d          # imm = 0x331BF
1812c92d6: ff d0                       	callq	*%rax
1812c92d8: 89 c3                       	movl	%eax, %ebx
1812c92da: 49 8d 85 40 8a 3d 00        	leaq	0x3d8a40(%r13), %rax
1812c92e1: b9 01 00 00 00              	movl	$0x1, %ecx
1812c92e6: ff d0                       	callq	*%rax
1812c92e8: 84 db                       	testb	%bl, %bl
1812c92ea: 0f 84 07 01 00 00           	je	0x1812c93f7 <.spuTxt+0x3f7>
1812c92f0: 4c 8b a7 f8 14 00 00        	movq	0x14f8(%rdi), %r12
1812c92f7: f2 41 0f 10 44 24 28        	movsd	0x28(%r12), %xmm0
1812c92fe: 48 8d 44 24 48              	leaq	0x48(%rsp), %rax
1812c9303: f2 0f 11 00                 	movsd	%xmm0, (%rax)
1812c9307: 4c 8d b4 24 88 00 00 00     	leaq	0x88(%rsp), %r14
1812c930f: 41 0f 13 36                 	movlps	%xmm6, (%r14)
1812c9313: 0f 58 f0                    	addps	%xmm0, %xmm6
1812c9316: 48 8d 9c 24 80 00 00 00     	leaq	0x80(%rsp), %rbx
1812c931e: 0f 13 33                    	movlps	%xmm6, (%rbx)
1812c9321: 48 b8 00 00 80 3f 00 00 80 3f       	movabsq	$0x3f8000003f800000, %rax # imm = 0x3F8000003F800000
1812c932b: 48 8d 7c 24 78              	leaq	0x78(%rsp), %rdi
1812c9330: 48 89 07                    	movq	%rax, (%rdi)
1812c9333: f2 41 0f 11 84 24 18 01 00 00       	movsd	%xmm0, 0x118(%r12)
1812c933d: 41 c6 84 24 59 01 00 00 01  	movb	$0x1, 0x159(%r12)
1812c9346: 49 8d 85 30 5e 41 00        	leaq	0x415e30(%r13), %rax
1812c934d: 48 8d 0d 07 42 02 00        	leaq	0x24207(%rip), %rcx     # 0x1812ed55b
1812c9354: 4c 89 f2                    	movq	%r14, %rdx
1812c9357: 45 31 c0                    	xorl	%r8d, %r8d
1812c935a: ff d0                       	callq	*%rax
1812c935c: 89 c5                       	movl	%eax, %ebp
1812c935e: 48 8d 94 24 c0 00 00 00     	leaq	0xc0(%rsp), %rdx
1812c9366: 48 c7 02 00 00 00 00        	movq	$0x0, (%rdx)
1812c936d: 48 8b 84 24 a0 00 00 00     	movq	0xa0(%rsp), %rax
1812c9375: 48 89 42 08                 	movq	%rax, 0x8(%rdx)
1812c9379: 49 8d 85 c0 eb 3f 00        	leaq	0x3febc0(%r13), %rax
1812c9380: 49 8b 8c 24 c8 02 00 00     	movq	0x2c8(%r12), %rcx
1812c9388: f3 41 0f 10 06              	movss	(%r14), %xmm0
1812c938d: f3 0f 59 05 c7 0c 00 00     	mulss	0xcc7(%rip), %xmm0      # 0x1812ca05c
1812c9395: f3 0f 5e 05 c3 0c 00 00     	divss	0xcc3(%rip), %xmm0      # 0x1812ca060
1812c939d: f3 0f 11 44 24 38           	movss	%xmm0, 0x38(%rsp)
1812c93a3: 48 89 7c 24 28              	movq	%rdi, 0x28(%rsp)
1812c93a8: 48 89 74 24 20              	movq	%rsi, 0x20(%rsp)
1812c93ad: c7 44 24 40 00 00 00 00     	movl	$0x0, 0x40(%rsp)
1812c93b5: c7 44 24 30 ff ff ff ff     	movl	$0xffffffff, 0x30(%rsp) # imm = 0xFFFFFFFF
1812c93bd: 4c 8d 44 24 48              	leaq	0x48(%rsp), %r8
1812c93c2: 49 89 d9                    	movq	%rbx, %r9
1812c93c5: ff d0                       	callq	*%rax
1812c93c7: 40 84 ed                    	testb	%bpl, %bpl
1812c93ca: 74 2b                       	je	0x1812c93f7 <.spuTxt+0x3f7>
1812c93cc: c7 44 24 28 01 00 00 00     	movl	$0x1, 0x28(%rsp)
1812c93d4: 48 c7 44 24 20 00 00 00 00  	movq	$0x0, 0x20(%rsp)
1812c93dd: 48 8d 15 85 41 02 00        	leaq	0x24185(%rip), %rdx     # 0x1812ed569
1812c93e4: 4c 8d 05 85 41 02 00        	leaq	0x24185(%rip), %r8      # 0x1812ed570
1812c93eb: 31 c9                       	xorl	%ecx, %ecx
1812c93ed: 45 31 c9                    	xorl	%r9d, %r9d
1812c93f0: 41 ff 95 20 b6 56 00        	callq	*0x56b620(%r13)
1812c93f7: 41 ff d7                    	callq	*%r15
1812c93fa: 0f 28 b4 24 f0 00 00 00     	movaps	0xf0(%rsp), %xmm6
1812c9402: 48 81 c4 08 01 00 00        	addq	$0x108, %rsp            # imm = 0x108
1812c9409: 5b                          	popq	%rbx
1812c940a: 5d                          	popq	%rbp
1812c940b: 5f                          	popq	%rdi
1812c940c: 5e                          	popq	%rsi
1812c940d: 41 5c                       	popq	%r12
1812c940f: 41 5d                       	popq	%r13
1812c9411: 41 5e                       	popq	%r14
1812c9413: 41 5f                       	popq	%r15
1812c9415: c3                          	retq
1812c9416: 48 81 c1 b0 75 3e 00        	addq	$0x3e75b0, %rcx         # imm = 0x3E75B0
1812c941d: 0f 28 b4 24 f0 00 00 00     	movaps	0xf0(%rsp), %xmm6
1812c9425: 48 81 c4 08 01 00 00        	addq	$0x108, %rsp            # imm = 0x108
1812c942c: 5b                          	popq	%rbx
1812c942d: 5d                          	popq	%rbp
1812c942e: 5f                          	popq	%rdi
1812c942f: 5e                          	popq	%rsi
1812c9430: 41 5c                       	popq	%r12
1812c9432: 41 5d                       	popq	%r13
1812c9434: 41 5e                       	popq	%r14
1812c9436: 41 5f                       	popq	%r15
1812c9438: 48 ff e1                    	jmpq	*%rcx
1812c943b: b8 01 00 00 00              	movl	$0x1, %eax
1812c9440: c3                          	retq
