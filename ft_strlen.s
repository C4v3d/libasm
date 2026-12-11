
section	.text
	global _ft_strlen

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
