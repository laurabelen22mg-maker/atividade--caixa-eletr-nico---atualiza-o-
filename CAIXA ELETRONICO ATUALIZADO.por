programa
{
    real saldo = 150.00
    cadeia nome = ""
    inteiro senhaCorreta = 3589

    funcao inicio()
    {
        escreva("Digite seu nome: ")
        leia(nome)
        escreva("Olá ", nome, " é um prazer ter você por aqui!\n")

        inteiro opcao = 0

        enquanto (opcao != 6)
        {
            escreva("\n=== MENU PRINCIPAL ===\n")
            escreva("1. Ver saldo\n")
            escreva("2. Ver extrato\n")
            escreva("3. Fazer saque\n")
            escreva("4. Fazer depósito\n")
            escreva("5. Fazer transferência\n")
            escreva("6. Sair\n")
            escreva("Escolha uma opção: ")
            leia(opcao)

            escolha (opcao)
            {
                caso 1: verSaldo() pare
                caso 2: verExtrato() pare
                caso 3: fazerSaque() pare
                caso 4: fazerDeposito() pare
                caso 5: fazerTransferencia() pare
                caso 6: escreva("\nSaindo...\n") pare
                caso contrario: escreva("Opção inválida. Escolha entre 1 e 6.\n")
            }
        }

        escreva("\nObrigado por utilizar os serviços do banco, ", nome, "!\n")
    }

    funcao logico validarSenha()
    {
        inteiro senha = 0

        enquanto (verdadeiro)
        {
            escreva("Digite sua senha (somente números): ")
            leia(senha)

            se (senha == senhaCorreta)
            {
                retorne verdadeiro
            }
            senao
            {
                escreva("Senha incorreta. Tente novamente.\n")
            }
        }

        // adiciona retorno explícito para agradar o compilador
        retorne falso
    }

    funcao verSaldo()
    {
        se (validarSenha())
        {
            escreva("Seu saldo atual é: R$ ", saldo, "\n")
        }
    }

    funcao verExtrato()
    {
        se (validarSenha())
        {
            escreva("\n=== EXTRATO ===\n")
            escreva("01/06 - Depósito - R$ 200,00\n")
            escreva("05/06 - Mercado - R$ 50,00\n")
            escreva("10/06 - Compra online - R$ 30,00\n")
            escreva("12/06 - Depósito - R$ 100,00\n")
            escreva("Saldo atual: R$ ", saldo, "\n")
        }
    }

    funcao fazerDeposito()
    {
        real deposito = 0.0

        escreva("Qual o valor para depósito? ")
        leia(deposito)

        se (deposito <= 0.0)
        {
            escreva("Operação não autorizada.\n")
        }
        senao
        {
            saldo = saldo + deposito
            escreva("Depósito realizado com sucesso!\n")
            escreva("Saldo atual: R$ ", saldo, "\n")
        }
    }

    funcao fazerSaque()
    {
        real saque = 0.0

        se (validarSenha())
        {
            escreva("Qual o valor para saque? ")
            leia(saque)

            se (saque <= 0.0)
            {
                escreva("Operação não autorizada.\n")
            }
            senao se (saque > saldo)
            {
                escreva("Operação não autorizada. Saldo insuficiente.\n")
            }
            senao
            {
                saldo = saldo - saque
                escreva("Saque realizado com sucesso!\n")
                escreva("Saldo atual: R$ ", saldo, "\n")
            }
        }
    }

    funcao fazerTransferencia()
    {
        inteiro conta = 0
        real valor = 0.0

        se (validarSenha())
        {
            escreva("Digite o número da conta (somente números): ")
            leia(conta)

            se (conta <= 0)
            {
                escreva("Conta inválida. Informe apenas números positivos.\n")
                retorne
            }

            escreva("Digite o valor da transferência: ")
            leia(valor)

            se (valor <= 0.0)
            {
                escreva("Operação não autorizada.\n")
            }
            senao se (valor > saldo)
            {
                escreva("Operação não autorizada. Saldo insuficiente.\n")
            }
            senao
            {
                saldo = saldo - valor
                escreva("Transferência realizada com sucesso para a conta ", conta, "!\n")
                escreva("Saldo atual: R$ ", saldo, "\n")
            }
        }
    }
}

/* $$$ Portugol Studio $$$ 
 * 
 * Esta seção do arquivo guarda informações do Portugol Studio.
 * Você pode apagá-la se estiver utilizando outro editor.
 * 
 * @POSICAO-CURSOR = 976; 
 * @PONTOS-DE-PARADA = ;
 * @SIMBOLOS-INSPECIONADOS = ;
 * @FILTRO-ARVORE-TIPOS-DE-DADO = inteiro, real, logico, cadeia, caracter, vazio;
 * @FILTRO-ARVORE-TIPOS-DE-SIMBOLO = variavel, vetor, matriz, funcao;
 */