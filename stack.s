.section .data
value:
	.byte 5
msg:
	.asciz "FACTORIALLLL!!!!\n\n"
	len = . - msg
.section .bss

.section .text
	.globl _start

print:
	movq $1, %rax
	movq $1, %rdi
	leaq msg(%rip), %rsi
	movq $len, %rdx
	syscall
	
	ret
factorial:
	pushq %rbp
	movq %rsp, %rbp
	subq $8, %rsp

	cmpq $1, %r8
	jle base_case

	movq %r8, -8(%rbp)
	decq %r8
	call factorial

	movq -8(%rbp), %rdi
	imulq %rdi, %rax
	
p	jmp finished

base_case:
	movq $1, %rax

finished: 
	movq %rbp, %rsp
	popq %rbp
	ret
end:
	movq $60, %rax
	
	syscall
_start:
	call print
	
	movzbq value(%rip), %r8
	call factorial

	movq %rax, %rdi
	call end
