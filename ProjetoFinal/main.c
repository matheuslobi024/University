#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <locale.h>
#include "ArvoreGenerica.h"
#include "ArvoreGenerica.c"

int main()
{
    setlocale(LC_ALL, "Portuguese");

    // cria o n� inicial para a arvore.
    Arvo *a = cria_arvore("Meus Documentos");

    // le o arquivo onde estao os endere�os;
    ler(a, "endereco.txt");

    char resp[10];
    char str[100];

    // chama o menu de opcoes;
    menu();

    do
    {
        printf("\nDigite sua opção: ");
        scanf("%s", resp);

        if (strcmp(resp, "cd") == 0)
        {
            printf("\nInsira o caminho completo: ");
            fflush(stdin);
            scanf("%[^\n]", str);

            Arvo *no = buscaNo(a, str);

            if (no != NULL)
                printf("\n O nó foi acessado.. ");
            else
            {
                printf("\n Nó não encontrado.. \n");
                printf("\n tente acessar esses caminhos ");
                imprime_arvore(a);
            }
        }
        else if (strcmp(resp, "search") == 0)
        {
            printf("\nInsira o nome do arquivo/diretorio: ");
            fflush(stdin);
            scanf("%[^\n]", str);

            Arvo *no = buscaNo(a, str);

            if (no != NULL)
                printf("\nO arquivo/diretorio buscado foi encontrado..");
        }
        else if (strcmp(resp, "rm") == 0)
        {
            printf("\nInsira o nome do arquivo/diretorio: ");
            fflush(stdin);
            scanf("%[^\n]", str);

            Arvo *no = buscaNo(a, str);

            if (no != NULL)
                remove_no(a, str);
        }
        else if (strcmp(resp, "list") == 0)
        {
            printf("\nInsira o nome do arquivo/diretorio: ");
            fflush(stdin);
            scanf("%[^\n]", str);

            Arvo *no = buscaNo(a, str);

            if (no != NULL)
                imprime_arvore(no);
        }
        else if (strcmp(resp, "mkdir") == 0)
        {
            printf("\nInsira o nome do arquivo/diretorio: ");
            fflush(stdin);
            scanf("%[^\n]", str);
            printf("\n%s", str);

            inser_dire(a, str);
        }
        else if (strcmp(resp, "clear") == 0)
        {
            system("clear||cls");
            menu();
        }
        else if (strcmp(resp, "help") == 0)
            help();
    } while (strcmp(resp, "exit") != 0);
}
