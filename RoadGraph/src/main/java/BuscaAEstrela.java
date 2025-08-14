import java.util.*;

public class BuscaAEstrela {

    public static class Node implements Comparable<Node> {
        public GNodo gNodo;
        public double gCost; // Custo do início até este nó
        public double hCost; // Heurística: estimativa do custo até o final (usando a distância em linha reta)
        public Node parent;

        public Node(GNodo gNodo, double gCost, double hCost, Node parent) {
            this.gNodo = gNodo;
            this.gCost = gCost;
            this.hCost = hCost;
            this.parent = parent;
        }

        public double getFCost() {
            return gCost + hCost;
        }

        @Override
        public int compareTo(Node other) {
            return Double.compare(this.getFCost(), other.getFCost());
        }
    }

    public static List<GNodo> findPath(GNodo start, GNodo goal) {
        PriorityQueue<Node> openList = new PriorityQueue<>();
        Set<GNodo> closedList = new HashSet<>();

        // Inicia o nó inicial
        Node startNode = new Node(start, 0, heuristic(start, goal), null);
        openList.add(startNode);

        while (!openList.isEmpty()) {
            Node currentNode = openList.poll();

            // Verifica se o nó final foi alcançado
            if (currentNode.gNodo == goal) {
                return reconstructPath(currentNode);
            }

            closedList.add(currentNode.gNodo);

            // Verifica cada vizinho do nó atual
            for (Aresta aresta : currentNode.gNodo.listaArestas) {
                GNodo neighbor = (aresta.A == currentNode.gNodo) ? aresta.B : aresta.A;

                if (closedList.contains(neighbor)) {
                    continue; // Já foi processado
                }

                double tentativeGCost = currentNode.gCost + aresta.size; // Custo até o vizinho
                Node neighborNode = new Node(neighbor, tentativeGCost, heuristic(neighbor, goal), currentNode);

                // Adiciona à lista aberta se for uma nova descoberta ou uma melhor rota
                openList.add(neighborNode);
            }
        }

        return null; // Nenhum caminho encontrado
    }

    private static List<GNodo> reconstructPath(Node currentNode) {
        List<GNodo> path = new ArrayList<>();
        while (currentNode != null) {
            path.add(currentNode.gNodo);
            currentNode = currentNode.parent;
        }
        Collections.reverse(path);
        return path;
    }

    private static double heuristic(GNodo a, GNodo b) {
        return GamePanel.distNodo(a, b.lat, b.lon); // Distância em linha reta como heurística
    }
}