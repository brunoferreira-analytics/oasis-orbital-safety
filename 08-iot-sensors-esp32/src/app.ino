// OASIS - DISCIPLINA 01: AI Computer Systems & Sensors (AICSS)
// Orbital Awareness & Safety Intelligence System
// Modulo de Monitoramento Ambiental Espacial (ESP32)
// Global Solution 2026.1 - FIAP - Tecnologo em IA (1TIAP)
//
// HARDWARE:
//   Sensores : DHT22 (temperatura/umidade) + LDR (luminosidade)
//   Atuadores: LED (alerta visual) + Buzzer (alerta sonoro)
//   Entrada  : Botao (modo de emergencia manual)
//   Placa    : ESP32 DevKit v1 (Wokwi + PlatformIO)
//
// INTEGRANTES:
//   - Adalberto Alves Cruz
//   - Bruno Henrique Ferreira Ambrosio
//   - Tiago Thomaz Cesaro

#include <Arduino.h>
#include <DHT.h>

// Sensores
#define DHT_PIN 15
#define DHT_MODEL DHT22
#define LDR_PIN 34

// Atuadores
#define LED_PIN 25
#define BUZZER_PIN 18

// Entrada
#define BTN_PIN 4

// Frequência do buzzer
#define FREQ_ALERTA 500
#define FREQ_EMERGENCIA 1000

DHT dht(DHT_PIN, DHT_MODEL);

// Controle temporal da coleta dos sensores
int INTERVALO_COLETA = 2000;
uint64_t tempoAnterior = 0;

// Controle do botão
bool emergenciaManual = false;
bool ultimoEstadoBotao = HIGH;
uint64_t tempoUltimoBotao = 0;
int intervaloBotao = 300;

void setup() {
    Serial.begin(115200);

    pinMode(LED_PIN, OUTPUT);
    pinMode(BUZZER_PIN, OUTPUT);
    pinMode(BTN_PIN, INPUT_PULLUP);
    pinMode(LDR_PIN, INPUT);

    dht.begin();

    Serial.println("OASIS - Modulo de Monitoramento Ambiental Espacial");
    Serial.println("Sistema iniciado");
}

void loop() {
    bool estadoBotao = digitalRead(BTN_PIN);

    if (estadoBotao == LOW && ultimoEstadoBotao == HIGH && millis() - tempoUltimoBotao > intervaloBotao) {
        emergenciaManual = !emergenciaManual;
        Serial.println("Botao pressionado: modo emergencia alterado");
        tempoUltimoBotao = millis();
    }

    ultimoEstadoBotao = estadoBotao;

    if (millis() - tempoAnterior >= INTERVALO_COLETA) {
        tempoAnterior = millis();

        float temperatura = dht.readTemperature();
        float umidade = dht.readHumidity();
        int luminosidade = analogRead(LDR_PIN);

        if (isnan(temperatura) || isnan(umidade)) {
            Serial.println("Falha na leitura do DHT22");
            return;
        }

        String nivelAlerta = "NORMAL";

        if (emergenciaManual == true) {
            nivelAlerta = "EMERGENCIA MANUAL";
        } 
        else if (temperatura >= 35 || umidade < 25 || luminosidade < 1000) {
            nivelAlerta = "CRITICO";
        } 
        else if (temperatura >= 30 || umidade < 35 || luminosidade < 2000) {
            nivelAlerta = "ATENCAO";
        } 
        else {
            nivelAlerta = "NORMAL";
        }

        Serial.println("------------------------------");
        Serial.println("Leitura dos sensores OASIS");

        Serial.print("Temperatura: ");
        Serial.print(temperatura);
        Serial.println(" C");

        Serial.print("Umidade: ");
        Serial.print(umidade);
        Serial.println(" %");

        Serial.print("Luminosidade: ");
        Serial.println(luminosidade);

        Serial.print("Nivel de alerta: ");
        Serial.println(nivelAlerta);

        if (nivelAlerta == "NORMAL") {
            digitalWrite(LED_PIN, LOW);
            noTone(BUZZER_PIN);
        } 
        
        else if (nivelAlerta == "ATENCAO") {
            digitalWrite(LED_PIN, HIGH);
            noTone(BUZZER_PIN);
        } 
        
        else if (nivelAlerta == "CRITICO") {
            digitalWrite(LED_PIN, HIGH);
            tone(BUZZER_PIN, FREQ_ALERTA);
        } 
        
        else if (nivelAlerta == "EMERGENCIA MANUAL") {
            digitalWrite(LED_PIN, HIGH);
            tone(BUZZER_PIN, FREQ_EMERGENCIA);
        }
    }
}