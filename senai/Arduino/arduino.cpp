// Código Arduino - Semáforo com Botão de Pedestre (ciclo normal + prioridade ao pedestre)

// LEDs do semáforo dos carros
const int carroVermelho = 8;
const int carroAmarelo  = 9;
const int carroVerde    = 10;

// LEDs do semáforo dos pedestres
const int pedestreVermelho = 11;
const int pedestreVerde    = 12;

// Botão de solicitação de travessia
const int botaoPedestre = 7;

// Variável para detectar pedido de pedestre
bool pedidoPedestre = false;

void setup() {
  pinMode(carroVermelho, OUTPUT);
  pinMode(carroAmarelo, OUTPUT);
  pinMode(carroVerde, OUTPUT);
  pinMode(pedestreVermelho, OUTPUT);
  pinMode(pedestreVerde, OUTPUT);

  pinMode(botaoPedestre, INPUT_PULLUP);

  // Estado inicial
  digitalWrite(carroVerde, HIGH);
  digitalWrite(carroAmarelo, LOW);
  digitalWrite(carroVermelho, LOW);
  digitalWrite(pedestreVermelho, HIGH);
  digitalWrite(pedestreVerde, LOW);
}

void loop() {
  // Verifica se o botão foi pressionado
  if (digitalRead(botaoPedestre) == LOW) {
    pedidoPedestre = true; // sinaliza que o pedestre quer atravessar
  }

  // Ciclo normal
  digitalWrite(carroVerde, HIGH);
  digitalWrite(carroAmarelo, LOW);
  digitalWrite(carroVermelho, LOW);
  digitalWrite(pedestreVermelho, HIGH);
  digitalWrite(pedestreVerde, LOW);

  esperarComVerificacao(4000); // Verde 4s

  digitalWrite(carroVerde, LOW);
  digitalWrite(carroAmarelo, HIGH);
  esperarComVerificacao(2000); // Amarelo 2s

  digitalWrite(carroAmarelo, LOW);
  digitalWrite(carroVermelho, HIGH);

  // Se houver pedido de pedestre, faz ciclo de travessia
  if (pedidoPedestre) {
    // Pedestre verde
    digitalWrite(pedestreVermelho, LOW);
    digitalWrite(pedestreVerde, HIGH);
    delay(7000);

    // Piscar pedestre verde antes de fechar
    for (int i = 0; i < 3; i++) {
      digitalWrite(pedestreVerde, LOW);
      delay(300);
      digitalWrite(pedestreVerde, HIGH);
      delay(300);
    }

    // Fecha pedestre
    digitalWrite(pedestreVerde, LOW);
    digitalWrite(pedestreVermelho, HIGH);

    pedidoPedestre = false; // Reseta o pedido
  }

  delay(2000); // Vermelho para carros antes de reabrir
}

// Função para esperar verificando se o botão foi apertado
void esperarComVerificacao(int tempo) {
  unsigned long inicio = millis();
  while (millis() - inicio < tempo) {
    if (digitalRead(botaoPedestre) == LOW) {
      pedidoPedestre = true;
    }
  }
}
