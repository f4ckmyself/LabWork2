	.file	"for_assembler.cpp"
	.intel_syntax noprefix
	.text
	.p2align 4
	.globl	_Z7findMaxPci
	.type	_Z7findMaxPci, @function
_Z7findMaxPci:
.LFB30:
	.cfi_startproc
	endbr64
	movzx	ecx, BYTE PTR [rdi]
	test	cl, cl
	je	.L8
	xor	r9d, r9d
	xor	edx, edx
	xor	eax, eax
	xor	r10d, r10d
	.p2align 4,,10
	.p2align 3
.L7:
	cmp	cl, 48
	mov	r8d, r9d
	sete	cl
	movzx	ecx, cl
	add	edx, ecx
	cmp	edx, esi
	jle	.L4
	add	eax, 1
	cdqe
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L9:
	mov	rax, rcx
.L6:
	cmp	BYTE PTR -1[rdi+rax], 48
	jne	.L5
	sub	edx, 1
.L5:
	lea	rcx, 1[rax]
	cmp	edx, esi
	jg	.L9
.L4:
	mov	ecx, r8d
	sub	ecx, eax
	add	ecx, 1
	cmp	r10d, ecx
	cmovl	r10d, ecx
	add	r9, 1
	movzx	ecx, BYTE PTR [rdi+r9]
	test	cl, cl
	jne	.L7
	mov	eax, r10d
	ret
.L8:
	xor	r10d, r10d
	mov	eax, r10d
	ret
	.cfi_endproc
.LFE30:
	.size	_Z7findMaxPci, .-_Z7findMaxPci
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%99s"
.LC1:
	.string	"%d"
.LC2:
	.string	"%d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB31:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	lea	rdi, .LC0[rip]
	add	rsp, -128
	.cfi_def_cfa_offset 144
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 120[rsp], rax
	xor	eax, eax
	lea	rbx, 16[rsp]
	mov	rsi, rbx
	call	__isoc23_scanf@PLT
	lea	rsi, 12[rsp]
	lea	rdi, .LC1[rip]
	xor	eax, eax
	call	__isoc23_scanf@PLT
	mov	esi, DWORD PTR 12[rsp]
	mov	rdi, rbx
	call	_Z7findMaxPci
	lea	rsi, .LC2[rip]
	mov	edi, 2
	mov	edx, eax
	xor	eax, eax
	call	__printf_chk@PLT
	mov	rax, QWORD PTR 120[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L15
	sub	rsp, -128
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
.L15:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE31:
	.size	main, .-main
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
