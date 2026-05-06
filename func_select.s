.extern printf
.extern scanf
.extern pstrlen
.extern swapCase
.extern pstrijcpy
.extern pstrcat

.section .data

user_choice: 
    .long 0x0

pstr1:
    .space 100

pstr2:
    .space 100

pstr_spare:
    .space 100

save:
    .space 8, 0x0

.section .rodata
pstrlen_prompt:
    .string "first pstring length: %d, second pstring length: %d\n"

swapCase_prompt:
    .string "length: %d, string: %s\n"

pstrijcpy_prompt:
    .string "length: %d, string: %s\n"

cpy_fmt:
    .string "%d %d"

pstrcat_prompt:
    .string "length: %d, string: %s\n"

invalid_prompt:
    .string "invalid option!\n"

invalid_input_prompt:
    .string "invalid input!\n"

concatenante_invalid:
    .string "cannot concatenate strings!\n"

print_fmt:
    .string "%s\n"

check:
    .string "check\n"

check2:
    .string "check2\n"

.section .text
.globl run_func
.type run_func, @function
run_func:
    pushq %rbp
    movq %rsp, %rbp

    xor %r13, %r13
    xor %r14, %r14

    mov %rdi, user_choice
    mov %rsi, %r13 # changing pstr1 to r13
    mov %rdx, %r14 # changing pstr2 to r14

    cmp $0x1F, %rdi
    je .call_pstrlen
    cmp $0x21, %rdi
    je .call_swapCase
    cmp $0x22, %rdi
    je .call_pstrijcpy
    cmp $0x25, %rdi
    je .call_pstrcat

    jmp .invalid

.invalid:
    mov $invalid_prompt, %rdi
    call printf
    jmp end

.call_pstrlen:
    xor %rdi, %rdi
    mov %r13, %rdi
    call pstrlen
    mov %rax, %r10 # saving return value in r10

    xor %rdi, %rdi
    xor %rdi, %rsi
    xor %rdx, %rdx

    xor %rdi, %rdi
    mov %r14, %rdi
    call pstrlen
    mov %rax, %r15

    movq $pstrlen_prompt, %rdi
    movq %r10, %rsi
    movq %r15, %rdx
    call printf

    # return
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret

.call_swapCase:
    # first call
    xor %rdi, %rdi
    mov %r13, %rdi
    call pstrlen
    mov %rax, %r15
    mov %r13, %rdi
    call swapCase
    mov %rax, %r10

    xor %rdi, %rdi
    xor %rdi, %rsi
    xor %rdx, %rdx

    xor %rsi, %rsi
    movq $swapCase_prompt, %rdi
    mov %r15, %rsi
    xor %rdx, %rdx
    movq %r10, %rdx
    xorq %rax, %rax
    call printf

    # second call
    xor %rdi, %rdi
    mov %r14, %rdi
    call pstrlen
    mov %rax, %r15
    mov %r14, %rdi
    call swapCase
    mov %rax, %r10

    xor %rdi, %rdi
    xor %rdi, %rsi
    xor %rdx, %rdx

    xor %rsi, %rsi
    movq $swapCase_prompt, %rdi
    mov %r15, %rsi
    xor %rdx, %rdx
    movq %r10, %rdx
    xorq %rax, %rax
    call printf

    # return
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret

.invalidInput:
    mov $invalid_input_prompt, %rdi
    call printf

    mov %r13, %rdi
    call pstrlen
    mov $pstrijcpy_prompt, %rdi
    mov %rax, %rsi
    mov %r13, %rdx
    call printf

    mov %r14, %rdi
    call pstrlen
    mov $pstrijcpy_prompt, %rdi
    mov %rax, %rsi
    mov %r14, %rdx
    call printf

    # return
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret

.check1:
    mov $check, %rdi
    call printf

    #mov $cpy_fmt, %rdi
    #mov %r15, %rsi
    #mov %r12, %rdx
    #call printf

    # return
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret

.check22:
    mov $check2, %rdi
    call printf

    # return
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret

.call_pstrijcpy:

    # space for i and j
    sub $16, %rsp

    xor %rdi, %rdi
    xor %rdi, %rsi
    xor %rdx, %rdx
    xor %r12, %r12
    xor %r15, %r15

    # saving i and j
    mov $cpy_fmt, %rdi
    lea -8(%rbp), %rsi
    lea -16(%rbp), %rdx
    call scanf    

    mov -8(%rbp), %r12 # i
    mov %rsi, %r15 # j

    add $16, %rsp # release stack
    
    cmp %r12, %r15
    jg .invalidInput

    # checking if the input lengths are valid
    mov %r13, %rdi # first
    xor %rax, %rax
    call pstrlen
    sub $1, %rax
    cmp %r15, %rax
    jl .invalidInput

    mov %r14, %rdi # second
    xor %rax, %rax
    call pstrlen
    sub $1, %rax
    cmp %r15, %rax
    jl .invalidInput

    mov %r13, %rdi # first
    mov %r14, %rsi # second
    mov %r12, %rdx # i
    mov %r15, %rcx # j

    call pstrijcpy
    mov %rax, %r14

    #jmp .check1

    mov %r13, %rdi # first print
    call pstrlen
    mov $pstrijcpy_prompt, %rdi
    mov %rax, %rsi
    inc %r13
    mov %r13, %rdx
    call printf

    mov %r14, %rdi # second print
    call pstrlen
    mov $pstrijcpy_prompt, %rdi
    mov %rax, %rsi
    mov %r14, %rdx
    call printf

    # return
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret

.call_pstrcat:

    xor %rdi, %rdi
    xor %rsi, %rsi
    mov %r13, %rdi
    mov %r14, %rsi
    call pstrcat

    mov %rax, pstr_spare
    mov (pstr_spare), %rdi
    call pstrlen
    mov %rax, save
    mov %r13, %rdi
    call pstrlen
    cmp %rax, save
    je .invalidCat

    # first print
    mov $pstrcat_prompt, %rdi
    mov (save), %rsi   
    mov (pstr_spare), %rdx
    call printf 

    #second print
    mov %r14, %rdi
    call pstrlen
    mov $pstrcat_prompt, %rdi
    mov %rax, %rsi
    mov %r14, %rdx
    call printf

    # return
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret

.invalidCat:
    mov $concatenante_invalid, %rdi
    call printf
    xorq %rax, %rax
    movq %rbp, %rsp
    popq %rbp
    ret
