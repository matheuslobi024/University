void obterVizinhos(int** matriz_adj, int num_vertices, int no_alvo) {
    if (no_alvo < 0 || no_alvo >= num_vertices) {
        printf("Nó fora dos limites do grafo.\n");
        return;
    }

    printf("Nós adjacentes ao nó %d: ", no_alvo);

    for (int i = 0; i < num_vertices; i++) {
        if (matriz_adj[no_alvo][i] != 0) {
            printf("%d ", i);
        }
    }

    printf("\n");
}