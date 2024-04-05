			# This code was produced by the CERI Compiler
	.text		# The following lines contain the program
	.globl main	# The main function must be visible from outside
main:			# The main function body :
	movq %rsp, %rbp	# Save the position of the stack's top
	push $1
	push $1
	pop %rax
	pop %rbx
	cmpq %rax , %rbx
	je Vrai
Faux:	push $0 	#Faux
	jmp FinExp
Vrai:	push $-1 	#Vrai
FinExp:	movq %rbp, %rsp		# Restore the position of the stack's top
	ret			# Return from main function
