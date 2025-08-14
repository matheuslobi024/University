int encontraNo(struct grafo* gr, int no_alvo) {
    // Verifica se o nó está dentro dos limites válidos
    if (no_alvo < 0 || no_alvo >= gr->nro_vertices) {
        printf("Nó fora dos limites do grafo.\n");
        return 0;
    }

    // Verifica se o nó está presente no grafo
    for (int i = 0; i < gr->nro_vertices; i++) {
        if (i == no_alvo) {
            printf("Nó %d encontrado no grafo.\n", no_alvo);
            return 1;
        }
    }

    // Se o loop terminar sem encontrar o nó, significa que não está presente
    printf("Nó %d não encontrado no grafo.\n", no_alvo);
    return 0;
}