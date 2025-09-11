programa {
    // Variáveis globais
    inteiro pilha[20]
    inteiro topo = 0

    // Função para verificar se a pilha está vazia
    funcao logico pilhaVazia() {
        retorne topo == 0
    }

    // Função para verificar se a pilha está cheia
    funcao logico pilhaCheia() {
        retorne topo == 20
    }

    // Procedimento para empilhar um valor
    funcao empilhar(inteiro valor) {
        se (pilhaCheia()) {
            escreva("ERRO: Pilha cheia! Não é possível empilhar.\n")
            retorne
        }
        pilha[topo] = valor
        topo = topo + 1
        escreva("Valor ", valor, " empilhado com sucesso!\n")
    }

    // Procedimento para desempilhar
    funcao desempilhar() {
        se (pilhaVazia()) {
            escreva("ERRO: Pilha vazia! Não é possível desempilhar.\n")
            retorne
        }
        topo = topo - 1
        escreva("Valor ", pilha[topo], " desempilhado com sucesso!\n")
    }

    // Procedimento para listar os elementos da pilha
    funcao listarPilha() {
        se (pilhaVazia()) {
            escreva("Pilha vazia!\n")
            retorne
        }
        escreva("\n=== ELEMENTOS DA PILHA (TOPO → BASE) ===\n")
        para (inteiro i = topo - 1; i >= 0; i--) {
            escreva("[", i + 1, "] = ", pilha[i], "\n")
        }
        escreva("=========================================\n")
    }

    // Procedimento para limpar a pilha
    funcao limparPilha() {
        topo = 0
        escreva("Pilha limpa com sucesso!\n")
    }

    // Função principal
    funcao inicio() {
        inteiro opcao, valor

        faca {
            escreva("\n=== MENU PILHA ===\n")
            escreva("1. Empilhar\n")
            escreva("2. Desempilhar\n")
            escreva("3. Listar pilha\n")
            escreva("4. Limpar pilha\n")
            escreva("5. Verificar se está vazia\n")
            escreva("0. Sair\n")
            escreva("Digite a opção: ")
            leia(opcao)

            escolha (opcao) {
                caso 1:
                    escreva("Digite o valor para empilhar: ")
                    leia(valor)
                    empilhar(valor)
                    pare

                caso 2:
                    desempilhar()
                    pare

                caso 3:
                    listarPilha()
                    pare

                caso 4:
                    limparPilha()
                    pare

                caso 5:
                    se (pilhaVazia()) {
                        escreva("A pilha está vazia!\n")
                    } senao {
                        escreva("A pilha NÃO está vazia!\n")
                    }
                    pare

                caso 0:
                    escreva("Saindo do programa...\n")
                    pare

                caso contrario:
                    escreva("Opção inválida!\n")
            }
        } enquanto (opcao != 0)
    }
}
