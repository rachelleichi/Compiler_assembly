			# This code was produced by the CERI Compiler
	.data
	.align 8
a:	.quad 0
i:	.quad 0
j:	.quad 0
	.text		# The following lines contain the program
	.globl main	# The main function must be visible from outside
main:			# The main function body :
	movq %rsp, %rbp	# Save the position of the stack's top
	push $0
	pop a
	push $2
	pop i
	push $0
	TestFor0:
	mov (%rsp) , %rax 	# Get the result of expression
	cmp %rax ,i
	jbe EndFor0	# if i<= resultat de l'expression , jump out of the loop0
	push a
	push $1
	pop %rbx
	pop %rax
	addq	%rbx, %rax	# ADD
	push %rax
	pop a
decq i
jmp TestFor0
	EndFor0:
	movq %rbp, %rsp		# Restore the position of the stack's top
	ret			# Return from main function
