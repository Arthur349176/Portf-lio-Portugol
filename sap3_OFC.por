programa {
    // Variáveis globais
    cadeia usuarios[100]
    inteiro idades[100]
    inteiro totalUsuarios = 0
    
    // Função para listar todos os usuários
    funcao listarUsuarios() {
        se (totalUsuarios == 0) {
            escreva("Nenhum usuário cadastrado.\n")
            retorne
        }
        
        escreva("\n=== LISTA DE USUÁRIOS ===\n")
        para (inteiro i = 0; i < totalUsuarios; i++) {
            escreva(i+1, ". Nome: ", usuarios[i], ", Idade: ", idades[i], "\n")
        }
        escreva("==========================\n\n")
    }
    
    // Função para buscar usuário pelo nome (Etapa 1)
    funcao inteiro buscarUsuarioPorNome(cadeia nomeBusca) {
        para (inteiro i = 0; i < totalUsuarios; i++) {
            se (usuarios[i] == nomeBusca) {
                escreva("Usuário encontrado: ", usuarios[i], " - Idade: ", idades[i], "\n")
                retorne i
            }
        }
        escreva("Usuário não encontrado.\n")
        retorne -1
    }
    
    // Função para remover usuário pelo nome (Etapa 2)
    funcao removerUsuarioPorNome(cadeia nomeRemover) {
        inteiro posicao = buscarUsuarioPorNome(nomeRemover)
        
        se (posicao == -1) {
            escreva("Não foi possível remover. Usuário não encontrado.\n")
            retorne
        }
        
        // Desloca todos os elementos uma posição para trás
        para (inteiro i = posicao; i < totalUsuarios - 1; i++) {
            usuarios[i] = usuarios[i + 1]
            idades[i] = idades[i + 1]
        }
        
        // Limpa o último elemento
        usuarios[totalUsuarios - 1] = ""
        idades[totalUsuarios - 1] = 0
        
        totalUsuarios = totalUsuarios - 1
        escreva("Usuário removido com sucesso.\n")
    }
    
    funcao inicio() {
        inteiro opcao
        cadeia nome
        
        faca {
            escreva("\n=== SISTEMA DE CADASTRO ===\n")
            escreva("1. Cadastrar novo usuário\n")
            escreva("2. Listar usuários\n")
            escreva("3. Sair do sistema\n")
            escreva("4. Buscar usuário pelo nome\n")
            escreva("5. Remover usuário\n")
            escreva("Digite a opção: ")
            leia(opcao)
            limpa()
            
            escolha (opcao) {
                caso 1:
                    se (totalUsuarios >= 100) {
                        escreva("Limite máximo de usuários atingido (100).\n")
                        pare
                    }
                    
                    escreva("Digite o nome do usuário: ")
                    leia(usuarios[totalUsuarios])
                    
                    escreva("Digite a idade: ")
                    leia(idades[totalUsuarios])
                    
                    totalUsuarios = totalUsuarios + 1
                    escreva("Usuário cadastrado com sucesso!\n")
                    pare
                    
                caso 2:
                    listarUsuarios()
                    pare
                    
                caso 3:
                    escreva("Saindo do sistema...\n")
                    pare
                    
                caso 4:
                    se (totalUsuarios == 0) {
                        escreva("Nenhum usuário cadastrado.\n")
                        pare
                    }
                    
                    escreva("Digite o nome a ser buscado: ")
                    leia(nome)
                    inteiro resultado = buscarUsuarioPorNome(nome)
                    pare
                    
                caso 5:
                    se (totalUsuarios == 0) {
                        escreva("Nenhum usuário cadastrado.\n")
                        pare
                    }
                    
                    escreva("Digite o nome do usuário a ser removido: ")
                    leia(nome)
                    removerUsuarioPorNome(nome)
                    pare
                    
                caso contrario:
                    escreva("Opção inválida!\n")
            }
        } enquanto (opcao != 3)
    }
}