.extern printf
.extern scanf

.section .data
counter:
    .space 8, 0x0

dst_len:
    .space 8, 0x0

src_len:
    .space 8, 0x0

sum:
    .space 8,0x0

pstr:
    .quad 0

pstr2:
    .quad 0

.section .rodata
check:
    .string "check\n"

check2:
    .string "check2\n"

check3:
    .string "check3\n"

count:
    .string "%d\n"

.section .text

.globl pstrlen
.type pstrlen, @function
pstrlen:
    pushq %rbp
    movq %rsp, %rbp

    # initiliazing counter to 0
    mov (counter), %rcx
    xor %rcx, %rcx
    mov %rcx, counter

        .count_loop:
            movb (%rdi), %al

            cmpb $0x0, %al
            je .doneLen

            jne .continueLen
        
        .continueLen:
            mov (counter), %rcx
            inc %rcx
            mov %rcx, counter
            incq %rdi
            jmp .count_loop

    .doneLen:
        mov (counter), %rcx
        dec %rcx
        mov %rcx, counter
        movq (counter), %rax # add dec

# return
    xor %rdi, %rdi #may need to xor rcx
    xor %rdi, %rsi
    xor %rdx, %rdx
    movq %rbp, %rsp
    popq %rbp
    ret

.globl swapCase
.type swapCase, @function
swapCase:
    pushq %rbp
    movq %rsp, %rbp

    # save the argument
    mov %rdi, %r12 # changed pstr to %r12

    # initiliazing counter to 0
    mov (counter), %rcx
    xor %rcx, %rcx
    mov %rcx, counter

    .loop_check:
        movb (%rdi), %al

        mov (counter), %rcx
        inc %rcx
        mov %rcx, counter

        # checking if it is the end of the string
        cmpb $0x0, %al
        je .doneSwap

        # creating bounds for the characters possible value
        cmpb $0x61, %al
        jge .lower

        cmpb $0x41, %al
        jge .upper

    .continueSwap:
        incq %rdi
        jmp .loop_check

    # continuing to set bounds
    .lower:
        cmpb $0x7A, %al
        jle .lowerConvert
        jmp .continueSwap
    
    .upper:
        cmpb $0x5A, %al
        jle .upperConvert
        jmp .continueSwap

    .lowerConvert:
        subb $0x20, %al
        movb %al,(%rdi)
        jmp .continueSwap

    .upperConvert:
        addb $0x20, %al
        movb %al, (%rdi)
        jmp .continueSwap

    .doneSwap:
        # new string to rax
        inc %r12
        mov %r12, %rax

# return
    xor %rdi, %rdi #may need to xor rcx
    xor %rdi, %rsi
    xor %rdx, %rdx
    movq %rbp, %rsp
    popq %rbp
    ret

.check1:
    mov $check, %rdi
    call printf

    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret

.check22:
    mov $check2, %rdi
    call printf

    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret

.check33:
    mov $check3, %rdi
    call printf

    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret

.globl pstrijcpy
.type pstrijcpy, @function
pstrijcpy:
    pushq %rbp
    movq %rsp, %rbp

xor %r10, %r10
mov %r14, %r10 # changed pstr2 to %r10

#mov (counter), %rcx
#xor %rcx, %rcx
#mov $-1, %rcx
#mov %rcx, counter


.loopcpy:
    # i
    mov (counter), %rax
    cmp %r12, %rax
    jl .continuecpy
    jmp .check1

    # j 
    cmp %r15, %rax
    jg .donecpy

    # read and copy
    movb (%rsi), %al
    movb %al, (%rdi)
    # jne .continuecpy
    
.continuecpy:
    incq %rdi
    incq %rsi
    mov (counter), %rcx
    inc %rcx
    mov %rcx, (counter)
    jmp .loopcpy
    
.donecpy:
    xor %rax, %rax
    mov %r10, %rax

# return
    xor %rcx, %rcx
    xor %rdi, %rdi #may need to xor rcx
    xor %rdi, %rsi
    xor %rdx, %rdx
    xor %r10, %r10
    movq %rbp, %rsp
    popq %rbp
    ret

.globl pstrcat
.type pstrcat, @function
pstrcat:
    pushq %rbp
    movq %rsp, %rbp

    mov %rdi, pstr
    mov %rsi, pstr2
    call pstrlen
    mov %rax, dst_len
    mov (pstr2), %rdi
    call pstrlen
    movq dst_len, %rbx
    #mov %rax, src_len
    #addw (src_len), dst_len
    addq %rbx, %rax
    # mov (dst_len), %rax
    cmpq $0x100, %rax
    jg .doneCat

    mov (pstr), %rdi
    mov (pstr2), %rsi
    mov $0x0, %rdx
    mov (src_len), %rcx

    call pstrijcpy
    mov %rax, pstr

    .doneCat:
        mov (pstr), %rax

# return
    xor %rdi, %rdi #may need to xor rcx
    xor %rdi, %rsi
    xor %rdx, %rdx
    movq %rbp, %rsp
    popq %rbp
    ret
