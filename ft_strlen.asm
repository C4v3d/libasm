section	.data
msg	dq	"Hello World !", 0x0a, 0x00

section	.text
	global	_start

_ft_strlen:
	push	rbp
	mov		rbp,rsp

	mov		rax, 0 ; Setting the index
	loop:
		mov		bl,[rsi + rax]	; Moving character from "list" to bl
							; rsi point to the first address so
							; adding the counter to it select the
							; next char
		inc		rax				; Increment counter
		cmp		[rsi + rax], 0x00
		je		end
		jmp		loop
	end:
		mov		rsp,rbp
		pop		rbp
		ret

_start:
	mov		rsi, msg
	call	_ft_strlen

	mov		rdi, 1
	mov		rsi, msg
	mov		rdx, rax ; Retrieving ft_strlen ret to call write

	mov		rax, 1
	syscall

	mov		rax, 60
	xor		rdi, rdi
	syscall
