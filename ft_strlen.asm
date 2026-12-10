section	.data
msg	dq	"hello world!", 0xa
len	equ $ - msg

section	.text
	global	_start

_ft_strlen:
	push	rbp
	mov		rbp,rsp

	mov		rdi, 1 ;fd
	mov		rsi, msg; msg
	mov		rdx, len
	mov		rax, 1
	syscall

	mov		rsp,rbp
	pop		rbp
	ret

_start:
	call	_ft_strlen
	mov		rax, 60
	xor		rdi, rdi
	syscall
