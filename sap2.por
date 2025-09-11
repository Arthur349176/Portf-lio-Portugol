programa
{
	
inclua biblioteca Util --> u

	funcao inicio()
	{

		inteiro numero, usuario
		//

		numero = u.sorteia(1, 100) 

      escreva("O numero ja foi escolhido agora adivinhe qual é, ele esta entre 1 e 100.\n")

      leia(usuario)

    enquanto(usuario>numero ou usuario<numero){

			
			se(usuario > numero){
				escreva("Esse número é maior do que o escolhido\n")
				}senao{
					escreva("esse número é menor do que o escolhido\n")
					}
			
          leia(usuario)

			}

      escreva("Parabens você acertou o número!!!!")

		
	}
}
