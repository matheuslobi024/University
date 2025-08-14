    void prim(Grafo* gr) {
        int num_vertices = gr->nro_vertices;

        // Vetor para armazenar as Arestas da Árvore Geradora Mínima
        Aresta* agm = inicializaArestas(num_vertices - 1);

        // Vetor para armazenar os vértices incluídos na Árvore Geradora Mínima
        int* incluido = (int*)malloc(num_vertices * sizeof(int));

        // Vetor para armazenar as chaves usadas para escolher a aresta mínima
        int* chave = (int*)malloc(num_vertices * sizeof(int));

        // Inicializa as chaves com valores infinitos e os vértices como não incluídos
        for (int i = 0; i < num_vertices; i++) {
            chave[i] = INT_MAX;
            incluido[i] = 0;
        }

        // A chave do primeiro vértice é sempre 0
        chave[0] = 0;

        // Constrói a Árvore Geradora Mínima
        for (int cont = 0; cont < num_vertices - 1; cont++) {
            // Encontrar o vértice com a chave mínima
            int min_chave = INT_MAX, min_indice;

            for (int v = 0; v < num_vertices; v++) {
                if (incluido[v] == 0 && chave[v] < min_chave) {
                    min_chave = chave[v];
                    min_indice = v;
                }
            }

            // Adiciona o vértice escolhido à Árvore Geradora Mínima
            incluido[min_indice] = 1;

            // Encontra e armazena a aresta mínima que conecta o vértice incluído aos não incluídos
            for (int v = 0; v < num_vertices; v++) {
                if (gr->arestas[min_indice][v] != 0 && incluido[v] == 0 &&
                    gr->pesos[min_indice][v] < chave[v]) {
                    chave[v] = gr->pesos[min_indice][v];
                    agm[cont] = criaAresta(min_indice, v, chave[v]);
                }
            }
        }

        // Imprime a Árvore Geradora Mínima
        printf("Arestas da Árvore Geradora Mínima:\n");
        for (int i = 0; i < num_vertices - 1; i++) {
            printf("(%d, %d) peso: %d\n", agm[i].origem, agm[i].destino, agm[i].peso);
        }

        // Libera a memória alocada
        liberaArestas(agm);
        free(incluido);
        free(chave);
    }