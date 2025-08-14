import numpy as np
import math
import matplotlib.pyplot as plt

# Função de ativação Leaky ReLU
def leaky_relu(x, alpha=0.01):
    return np.where(x > 0, x, alpha * x)

# Derivada da função Leaky ReLU
def leaky_relu_derivative(x, alpha=0.01):
    return np.where(x > 0, 1, alpha)

# Função de ativação tanh (para saída)
def tanh(x):
    return np.tanh(x)

# Derivada da função tanh
def tanh_derivative(x):
    return 1 - np.tanh(x) ** 2

# Função de custo (Erro Quadrático Médio)
def mean_squared_error(y_true, y_pred):
    return np.mean((y_true - y_pred) ** 2)

# Geração dos dados de treinamento (20 pontos)
X = np.linspace(0, 2 * np.pi, 20).reshape(-1, 1)
y = np.sin(X)

# Normalizar X para estar na mesma faixa que o seno (-1 a 1)
X = (X - np.pi) / np.pi

# Parâmetros da rede neural
input_size = 1   # 1 entrada (valor de x)
hidden_size_1 = 40  # 40 neuronios na primeira camada
hidden_size_2 = 20  # 20 neuronios na segunda
output_size = 1  # 1 saída (valor de sin(x))
learning_rate = 0.009  # Taxa de aprendizado
epochs = 10000  # Aumentei o número de épocas
tolerance = 1e-7  # Critério de tolerância para early stopping
patience = 5000  # Número de épocas sem melhoria antes de parar

# Inicialização dos pesos (He initialization)
W1 = np.random.randn(input_size, hidden_size_1) * np.sqrt(2. / input_size)
b1 = np.zeros((1, hidden_size_1))
W2 = np.random.randn(hidden_size_1, hidden_size_2) * np.sqrt(2. / hidden_size_1)
b2 = np.zeros((1, hidden_size_2))
W3 = np.random.randn(hidden_size_2, output_size) * np.sqrt(2. / hidden_size_2)
b3 = np.zeros((1, output_size))

# Algoritmo de otimização Adam (com acumuladores de momento)
mW1, mW2, mW3 = 0, 0, 0
vW1, vW2, vW3 = 0, 0, 0
mb1, mb2, mb3 = 0, 0, 0
vb1, vb2, vb3 = 0, 0, 0
beta1, beta2 = 0.9, 0.999
epsilon = 1e-8

# Função para atualizar pesos com Adam
def adam_update(param, grad, m, v, t, learning_rate):
    m = beta1 * m + (1 - beta1) * grad
    v = beta2 * v + (1 - beta2) * (grad ** 2)
    m_hat = m / (1 - beta1 ** t)
    v_hat = v / (1 - beta2 ** t)
    param += learning_rate * m_hat / (np.sqrt(v_hat) + epsilon)
    return param, m, v

# Treinamento da rede neural com backpropagation e Adam
min_loss = float('inf')
no_improvement_count = 0

for epoch in range(epochs):
    # Forward pass
    hidden_layer_1_input = np.dot(X, W1) + b1
    hidden_layer_1_output = leaky_relu(hidden_layer_1_input)

    hidden_layer_2_input = np.dot(hidden_layer_1_output, W2) + b2
    hidden_layer_2_output = leaky_relu(hidden_layer_2_input)

    output_layer_input = np.dot(hidden_layer_2_output, W3) + b3
    predicted_output = tanh(output_layer_input)  # Aplicamos tanh na saída

    # Calcular o erro (loss)
    loss = mean_squared_error(y, predicted_output)

    # Early Stopping: verifica se o erro não está melhorando
    if loss < min_loss - tolerance:
        min_loss = loss
        no_improvement_count = 0
    else:
        no_improvement_count += 1
        if no_improvement_count >= patience:
            print(f"Parando antecipadamente na época {epoch + 1} devido à falta de melhoria")
            break

    # Backpropagation
    error = y - predicted_output

    # Gradiente para a camada de saída
    d_output = error * tanh_derivative(predicted_output)

    # Gradiente para a segunda camada escondida
    d_hidden_layer_2 = d_output.dot(W3.T) * leaky_relu_derivative(hidden_layer_2_input)

    # Gradiente para a primeira camada escondida
    d_hidden_layer_1 = d_hidden_layer_2.dot(W2.T) * leaky_relu_derivative(hidden_layer_1_input)

    # Atualização dos pesos e bias com Adam
    W3, mW3, vW3 = adam_update(W3, hidden_layer_2_output.T.dot(d_output), mW3, vW3, epoch + 1, learning_rate)
    b3, mb3, vb3 = adam_update(b3, np.sum(d_output, axis=0, keepdims=True), mb3, vb3, epoch + 1, learning_rate)
    W2, mW2, vW2 = adam_update(W2, hidden_layer_1_output.T.dot(d_hidden_layer_2), mW2, vW2, epoch + 1, learning_rate)
    b2, mb2, vb2 = adam_update(b2, np.sum(d_hidden_layer_2, axis=0, keepdims=True), mb2, vb2, epoch + 1, learning_rate)
    W1, mW1, vW1 = adam_update(W1, X.T.dot(d_hidden_layer_1), mW1, vW1, epoch + 1, learning_rate)
    b1, mb1, vb1 = adam_update(b1, np.sum(d_hidden_layer_1, axis=0, keepdims=True), mb1
        , vb1, epoch + 1, learning_rate)

# Após o treinamento, vamos gerar 360 pontos e fazer previsões
X_full = np.linspace(0, 2 * np.pi, 360).reshape(-1, 1)

# Normalizar os dados de entrada X_full
X_full_normalized = (X_full - np.pi) / np.pi
y_real = np.sin(X_full)

# Forward pass para os 360 pontos
hidden_layer_1_input_full = np.dot(X_full_normalized, W1) + b1
hidden_layer_1_output_full = leaky_relu(hidden_layer_1_input_full)

hidden_layer_2_input_full = np.dot(hidden_layer_1_output_full, W2) + b2
hidden_layer_2_output_full = leaky_relu(hidden_layer_2_input_full)

output_layer_input_full = np.dot(hidden_layer_2_output_full, W3) + b3
y_pred_full = tanh(output_layer_input_full)  # Usando tanh para a saída

# Plotando os resultados
plt.plot(X_full, y_real, label='Seno Real')
plt.plot(X_full, y_pred_full, label='Seno Predito')
plt.title('Seno Real vs Seno Predito pela Rede Neural (Melhorada)')
plt.xlabel('x')
plt.ylabel('sin(x)')
plt.legend()
plt.show()