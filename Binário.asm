.data
	msg_entrada:.asciiz "Digite um numero maior que zero: "
	msg_binario:.asciiz "\nE binario"
	msg_nao_bin:.asciiz "\nNao e binario"
	msg_erro:.asciiz "Valor invalido! Digite um numero maior que zero."
	buffer:.space 20

.text
.globl main
main:
ler_numero:
        li   $v0, 4
        la   $a0, msg_entrada
        syscall

        li   $v0, 8
        la   $a0, buffer
        li   $a1, 21
        syscall

        la   $t0, buffer
        lb   $t1, 0($t0)

        beq  $t1, 10, invalido
        beq  $t1, 0,  invalido

        li   $t2, 48
        bne  $t1, $t2, validar_digitos
        lb   $t2, 1($t0)
        beq  $t2, 10, invalido
        beq  $t2, 0,  invalido

validar_digitos:
        la   $t0, buffer

scan:
        lb   $t1, 0($t0)
        beq  $t1, 10, passou_validacao
        beq  $t1, 0,  passou_validacao

        blt  $t1, 48, invalido
        bgt  $t1, 57, invalido

        addi $t0, $t0, 1
        j    scan

invalido:
        li   $v0, 4
        la   $a0, msg_erro
        syscall
        j    ler_numero
        
passou_validacao:
        la   $t0, buffer
        li   $t3, 1

checar_bin:
        lb   $t1, 0($t0)
        beq  $t1, 10, resultado
        beq  $t1, 0,  resultado

        beq  $t1, 48, proximo
        beq  $t1, 49, proximo

        li   $t3, 0
        j    resultado

proximo:
        addi $t0, $t0, 1
        j    checar_bin

resultado:
        beq  $t3, 0, nao_binario

        li   $v0, 4
        la   $a0, msg_binario
        syscall
        j    fim

nao_binario:
        li   $v0, 4
        la   $a0, msg_nao_bin
        syscall

fim:
        li   $v0, 10
        syscall
