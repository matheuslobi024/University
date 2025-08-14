#ifndef ARVOREGENERICA_H_INCLUDED
#define ARVOREGENERICA_H_INCLUDED

#include<stdio.h>
#include<stdlib.h>
#include<string.h>

typedef struct arvore Arvo;

Arvo* cria_arvore (char* c);
void insere_arvore (Arvo* a, Arvo* sa);
void imprime_arvore (Arvo* a);
int pertence (Arvo* a, char* c);
void libera_arvore (Arvo* a);
int busca (Arvo* a, char *c);
Arvo* buscaNo (Arvo* a, char *c);
void impri_camim(Arvo* a);
int remove_no(Arvo* a, char* c);
int inser_dire(Arvo* raiz, char* c);
void ler(Arvo* raiz, char* arquivo);
void menu();
void help();





#endif // ARVOREGENERICA_H_INCLUDED
