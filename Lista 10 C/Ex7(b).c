void encontraArestaMenorPeso(struct grafo* gr) {
    int num_vertices = gr->nro_vertices;

    // Inicializa variáveis para armazenar informações sobre a aresta de menor peso
    int origem_menor_peso = -1;
    int destino_menor_peso = -1;
    float menor_peso = FLT_MAX;

    // Percorre todas as arestas do grafo
    for (int i = 0; i < num_vertices; i++) {
        for (int j = 0; j < num_vertices; j++) {
            if (gr->arestas[i][j] != 0) {
                // Se encontrarmos uma aresta com peso menor, atualizamos as variáveis
                if (gr->pesos[i][j] < menor_peso) {
                    menor_peso = gr->pesos[i][j];
                    origem_menor_peso = i;
                    destino_menor_peso = j;
                }
            }
        }
    }

    // Verifica se encontrou uma aresta de menor peso
    if (origem_menor_peso != -1 && destino_menor_peso != -1) {
        printf("Aresta de menor peso: (%d, %d) com peso %.2f\n", origem_menor_peso, destino_menor_peso, menor_peso);
    } else {
        printf("Grafo sem arestas ponderadas.\n");
    }
}