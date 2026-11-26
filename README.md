# 🛰️ OASIS — Orbital Awareness & Safety Intelligence System

> Sistema de IA preventiva para **consciência situacional orbital**: monitora objetos em órbita e classifica **satélites ativos (PAY)** versus **detritos espaciais (DEB)** para apoiar a prevenção de colisões e a segurança de missões.

🏆 **Projeto vencedor da Global Solution 2026.1 — FIAP** (competição entre as turmas do 1º ano do Tecnólogo em Inteligência Artificial).

---

## 📌 Sobre o projeto

O aumento de detritos espaciais em órbita terrestre é um risco crescente para satélites ativos e missões espaciais. O **OASIS** é uma solução integrada, do dado bruto ao modelo, que aplica técnicas de Ciência de Dados, Machine Learning e Redes Neurais sobre dados orbitais reais para identificar e classificar objetos, apoiando a tomada de decisão preventiva.

Os dados utilizados são de **fonte pública**, obtidos do [CelesTrak](https://celestrak.org/) (catálogo SATCAT da US Space Force).

---

## 🧠 Principais resultados

- **Classificador KNN** (scikit-learn, k=5) sobre objetos orbitais reais, com padronização (StandardScaler), split estratificado 80/20 e validação — **99,6% de acurácia** e **F1-score de 98,6%** na detecção de detritos.
- **Rede Neural (MLPClassifier)** do scikit-learn, com ativação ReLU e otimizador Adam, incluindo comparação de acurácia entre treino e teste para avaliar overfitting.
- **Análise estatística** (Python) das variáveis orbitais: estatística descritiva (média, mediana, variância, desvio padrão, coeficiente de variação) e visualizações com histogramas.
- **Ingestão e processamento de dados** em Python (Pandas), integrando múltiplas fontes CSV (concatenação) com tratamento de dados ausentes.
- **Modelagem de banco relacional** (MySQL, 3ª forma normal) com consultas (JOIN, GROUP BY), procedure e function.
- **Módulo de cibersegurança** com OSINT (coleta de fontes públicas) e verificação de integridade via hash SHA-256.
- **Sistema embarcado ESP32** com sensores (DHT22, LDR) para monitoramento ambiental em tempo real.

---

## 📂 Estrutura do repositório

| Pasta | Disciplina | Conteúdo |
|-------|-----------|----------|
| `01-computational-thinking-python` | Computational Thinking with Python | Aplicação Python de cadastro, cálculo de risco e análise de objetos orbitais |
| `02-machine-learning` | Machine Learning & Modelling | Notebook do classificador KNN — treino, validação e métricas |
| `03-deep-learning-redes-neurais` | Redes Neurais, Deep Learning & Alg. Genéticos | Notebook de Rede Neural (MLPClassifier / scikit-learn) |
| `04-statistical-computing` | Statistical Computing with R & Python | Análise estatística descritiva e visualizações |
| `05-data-science-sql` | Cognitive Data Science | Modelagem de banco relacional (MySQL) e scripts SQL |
| `06-cybersecurity` | Cognitive Cybersecurity | Módulo de OSINT e integridade de dados (SHA-256) |
| `07-cloud-computing` | Plataformas Cognitivas & Cloud Computing | Arquitetura na AWS (S3, Lambda e RDS MySQL), com evidências da implantação |
| `08-iot-sensors-esp32` | AI Computer Systems & Sensors | Firmware ESP32 (sensores DHT22 e LDR) |
| `09-ai-challenges` | AI Challenges | Integração e pitch do projeto |

---

## 🛠️ Stack técnica

`Python` · `Pandas` · `NumPy` · `Scikit-learn` · `Matplotlib` · `MySQL` · `AWS (S3, Lambda, RDS)` · `R` · `ESP32 (C/C++)`

---

## 🙋 Minha contribuição

Conduzi a maior parte do desenvolvimento técnico do projeto, com apoio de IA generativa:

- pipeline de dados em Python: ingestão das bases do CelesTrak, limpeza, EDA e padronização;
- classificador KNN (F1-score de 98,6%) e rede neural MLP, com avaliação por precision, recall e F1;
- análise estatística das variáveis orbitais;
- modelagem do banco MySQL (3FN, procedure e function) e implantação na AWS (S3, Lambda, RDS);
- integração das entregas das disciplinas em uma solução única.

---

## 👥 Equipe

- Adalberto Alves Cruz
- Bruno Henrique Ferreira Ambrósio
- Tiago Thomaz Cesaro

**Instituição:** FIAP — Faculdade de Informática e Administração Paulista
**Curso:** Tecnólogo em Inteligência Artificial — Global Solution 2026.1

---

## 📄 Licença

Projeto acadêmico desenvolvido para fins educacionais na FIAP. Dados de fonte pública (CelesTrak).
