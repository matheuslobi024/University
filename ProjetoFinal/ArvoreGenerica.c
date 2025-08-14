#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "ArvoreGenerica.h"

struct arvore
{
    char info[100];
    struct arvore *prim; /* ponteiro para eventual primeiro filho */
    struct arvore *prox; /* ponteiro para eventual irm�o */
    struct arvore *pai;  /* ponteiro para eventual elemento pai */
};

typedef struct arvore Arvo;

Arvo *cria_arvore(char *c)
{
    Arvo *a = (Arvo *)malloc(sizeof(Arvo));
    strcpy(a->info, c);
    a->prim = NULL;
    a->prox = NULL;
    a->pai = NULL;
    return a;
}

void insere_arvore(Arvo *a, Arvo *sa)
{

    sa->prox = a->prim;
    a->prim = sa;
    sa->pai = a;
}

void imprime_arvore(Arvo *a)
{
    Arvo *p;
    printf("\n <%s", a->info);
    for (p = a->prim; p != NULL; p = p->prox)
        imprime_arvore(p); /* imprime filhas */
    printf(">");
}

int pertence(Arvo *a, char *c)
{
    Arvo *p;

    char copia[100];
    char ultimo[100];
    char *auxiliar;

    strcpy(copia, c);

    auxiliar = strtok(copia, "/");
    while (auxiliar != NULL)
    {
        // printf("\n%s", auxiliar);
        strcpy(ultimo, auxiliar);
        auxiliar = strtok(NULL, "/");
    }
    printf("\nUltimo elemento da string: %s\n", ultimo);

    if (!strcmp(a->info, ultimo))
        return 1;
    else
    {
        for (p = a->prim; p != NULL; p = p->prox)
        {
            if (pertence(p, c))
                return 1;
        }
    }
    return 0;
}

void libera_arvore(Arvo *a)
{
    if (a->prim)
    {
        libera_arvore(a->prim);
    }
    if (a->prox)
    {
        libera_arvore(a->prox);
    }
    free(a);
}

int busca(Arvo *a, char *c)
{
    Arvo *p;

    if (!strcmp(a->info, c))
        return 1;
    else
    {
        for (p = a->prim; p != NULL; p = p->prox)
        {
            if (busca(p, c))
                return 1;
        }
    }
    return 0;
}

/* funcao que retorna corretamente o no que esta o elemento buscado */
Arvo *buscaNo(Arvo *a, char *c)
{
    Arvo *p;
    Arvo *aux;

    char copia[100];
    char ultimo[100];
    char *auxiliar;

    strcpy(copia, c);

    auxiliar = strtok(copia, "/");
    while (auxiliar != NULL)
    {
        // printf("\n%s", auxiliar);
        strcpy(ultimo, auxiliar);
        auxiliar = strtok(NULL, "/");
    }

    if (!strcmp(a->info, ultimo))
        return a;
    else
    {
        for (p = a->prim; p != NULL; p = p->prox)
        {
            aux = (buscaNo(p, c));
            if (aux)
                return aux;
        }
    }
    return NULL;
}

/* funcao que imprime corretamente o caminho para o no passado*/
void impri_camim(Arvo *a)
{
    if (a != NULL)
    {
        printf("/%s", a->info);
        impri_camim(a->pai);
    }
}

int remove_no(Arvo *a, char *c)
{
    Arvo *p;
    Arvo *aux;

    p = buscaNo(&((*a)), c);
    printf("\nRemove no: %s\n", p->info);

    if (p)
    {

        if (p->prim)
        {
            libera_arvore(p->prim);
        }
    }

    aux = p->pai->prim;

    if (aux == p)
        p->pai->prim = p->prox;
    else
    {
        while (aux->prox != p)
            aux = aux->prox;
        aux->prox = p->prox;
    }
    free(p);
}

int inser_dire(Arvo *raiz, char *c)
{
    char copia[100];
    char *auxiliar;
    Arvo *novo;

    /*definindo tamanho do vetor de string */
    strcpy(copia, c);
    auxiliar = strtok(copia, "/");
    int i = 0;
    while (auxiliar != NULL)
    {
        auxiliar = strtok(NULL, "/");
        i++;
    }

    /*quebrando o caminho em um vetor de string*/
    char **vetor;
    vetor = (char **)malloc(sizeof(char *) * i);
    for (int j = 0; j < 20; j++)
        vetor[i] = (char *)malloc(sizeof(char) * 20);

    /* adicionando cada string ao vetor de strings */
    strcpy(copia, c);
    auxiliar = strtok(copia, "/");
    i = 0;
    while (auxiliar != NULL)
    {
        vetor[i] = auxiliar;
        i++;
        auxiliar = strtok(NULL, "/");
    }

    /* inserindo cada vetor de string na arvore */
    for (int j = 0; j < i; j++)
    {
        if (busca(raiz, vetor[j]))
        {
            raiz = buscaNo(raiz, vetor[j]);
        }
        else
        {
            Arvo *no = cria_arvore(vetor[j]);
            insere_arvore(raiz, no);
        }
    }
}

void ler(Arvo *raiz, char *arquivo)
{
    FILE *arq;
    char linha[100];
    int i;

    arq = fopen(arquivo, "r+");
    if (arq == NULL)
    {
        printf("Problemas na abertura do arquivo\n");
        return;
    }
    i = 1;

    while (!feof(arq))
    {
        if (fscanf(arq, "%[^\n]\n", linha))
        {
            inser_dire(raiz, linha);
        }
        i++;
    }
    fclose(arq);
}

void menu()
{

    printf("\n                     Escolha uma opção                     \n ");
    printf("\n  cd");
    printf("\n  search");
    printf("\n  rm");
    printf("\n  list");
    printf("\n  mkdir");
    printf("\n  clear");
    printf("\n  help");
    printf("\n  exit");
}

void help()
{
    printf("\n                            HELP                         \n   ");
    printf("\n  cd     : abrir arquivo");
    printf("\n  search : busca arquivo");
    printf("\n  rm     : remover arquivo");
    printf("\n  list   : lista os componentes dentro da pasta");
    printf("\n  mkdir  : cria uma nova pasta");
    printf("\n  clear  : limpa a tela");
    printf("\n  help   : exibe uma ajuda sobre cada comando");
    printf("\n  exit   : fecha o programa");
}