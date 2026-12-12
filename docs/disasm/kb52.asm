
D:\Desktop\cs\test.dll:	file format coff-x86-64

Disassembly of section .kb52:

000000018133b000 <.kb52>:
		...
18133b00c: 02 00                       	addb	(%rax), %al
18133b00e: 00 00                       	addb	%al, (%rax)
18133b010: 19 00                       	sbbl	%eax, (%rax)
18133b012: 00 00                       	addb	%al, (%rax)
18133b014: 1c 30                       	sbbb	$0x30, %al
18133b016: 00 00                       	addb	%al, (%rax)
18133b018: 1c 0a                       	sbbb	$0xa, %al
18133b01a: 00 00                       	addb	%al, (%rax)
18133b01c: 52                          	pushq	%rdx
18133b01d: 53                          	pushq	%rbx
18133b01e: 44 53                       	pushq	%rbx
18133b020: 9e                          	sahf
18133b021: 0b c6                       	orl	%esi, %eax
18133b023: 5f                          	popq	%rdi
18133b024: 70 db                       	jo	0x18133b001 <.kb52+0x1>
18133b026: 0b da                       	orl	%edx, %ebx
18133b028: 4c 4c 44 20 50 44           	andb	%r10b, 0x44(%rax)
18133b02e: 42 2e 01 00                 	addl	%eax, %cs:(%rax)
18133b032: 00 00                       	addb	%al, (%rax)
18133b034: 00                          	<unknown>
