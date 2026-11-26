# ================================================================
# OASIS - DISCIPLINA 08: Statistical Computing with Python
# Orbital Awareness & Safety Intelligence System
# Global Solution 2026.1 - FIAP - Tecnologo em IA (1TIAPY)
#
# Base de dados REAL: CelesTrak.org (US Space Force / 18 SDS)
# Arquivos: satcat_active_raw.csv + fengyun_deb_raw.csv
#
# INTEGRANTES:
#   - Adalberto Alves Cruz
#   - Bruno Henrique Ferreira Ambrosio
#   - Tiago Thomaz Cesaro
# ================================================================

import pandas as pd
import matplotlib.pyplot as plt


# Ex.01 Carregar a base real: satelites + detritos

print("Ex.01 - Carregar a base real: satelites + detritos")
print()

sat = pd.read_csv("satcat_active_raw.csv", sep=";", encoding="utf-8-sig")
deb = pd.read_csv("fengyun_deb_raw.csv", sep=";", encoding="utf-8-sig")

df = pd.concat([sat, deb], ignore_index=True)

print("Total de objetos reais na base:", len(df))
print()

# Conversao de colunas numericas para evitar erro
df["INCLINATION"] = pd.to_numeric(df["INCLINATION"], errors="coerce")
df["APOGEE"] = pd.to_numeric(df["APOGEE"], errors="coerce")

# Conversao da data de lancamento
df["LAUNCH_DATE"] = pd.to_datetime(df["LAUNCH_DATE"], errors="coerce", dayfirst=True)
df["ANO_LANCAMENTO"] = df["LAUNCH_DATE"].dt.year


# Ex.02 - TABELA DE DISTRIBUICAO DE FREQUENCIAS

# 02.a - VARIAVEL QUANTITATIVA DISCRETA: ano de lancamento
print("Ex.02-a - Tabela de frequencia por ano de lancamento")


fi_ano = df["ANO_LANCAMENTO"].value_counts().sort_index()
fr_ano = (fi_ano / fi_ano.sum() * 100).round(2)

tabela_ano = pd.DataFrame({
    "fi (qtd)": fi_ano,
    "fr (%)": fr_ano
})

print(tabela_ano)
print()

# 02.b - VARIAVEL QUANTITATIVA CONTINUA: inclinacao orbital
print("Ex.02-b - Tabela de frequencia da inclinacao orbital")


faixas = pd.cut(df["INCLINATION"], bins=6)

fi_incl = faixas.value_counts().sort_index()
fr_incl = (fi_incl / fi_incl.sum() * 100).round(2)

tabela_incl = pd.DataFrame({
    "fi (qtd)": fi_incl,
    "fr (%)": fr_incl
})

print(tabela_incl)
print()


# Ex.03 - DOIS GRAFICOS DISTINTOS

# Grafico 1: barras - top 10 paises
print("Ex.03-a - Grafico de barras: Top 10 paises")


fi_pais = df["OWNER"].value_counts()

plt.figure()
fi_pais.head(10).plot(kind="bar", color="royalblue")
plt.title("Top 10 paises com mais objetos em orbita")
plt.xlabel("Pais / codigo do proprietario")
plt.ylabel("Quantidade de objetos")
plt.tight_layout()
plt.savefig("grafico1_paises.png")
plt.show()

# Grafico 2: histograma - inclinacao orbital
print("Ex.03-b - Histograma da inclinacao orbital")


plt.figure()
plt.hist(df["INCLINATION"].dropna(), bins=20, color="crimson", edgecolor="black")
plt.title("Distribuicao da inclinacao orbital")
plt.xlabel("Inclinacao orbital (graus)")
plt.ylabel("Frequencia")
plt.tight_layout()
plt.savefig("grafico2_inclinacao.png")
plt.show()


# Ex.04 - DUAS ANALISES UNIVARIADAS

def analisar(coluna, nome):
    print("Ex.04 - Analise estatistica:", nome)

    dados = coluna.dropna()

    media = dados.mean()
    mediana = dados.median()

    moda_resultado = dados.mode()
    if len(moda_resultado) > 0:
        moda = moda_resultado.iloc[0]
    else:
        moda = 0

    maximo = dados.max()
    minimo = dados.min()
    amplitude = maximo - minimo
    variancia = dados.var()
    desvio = dados.std()

    if media != 0:
        cv = desvio / media * 100
    else:
        cv = 0

    q1 = dados.quantile(0.25)
    q2 = dados.quantile(0.50)
    q3 = dados.quantile(0.75)

    print("Media           :", round(media, 2))
    print("Mediana         :", round(mediana, 2))
    print("Moda            :", round(moda, 2))
    print("Maximo          :", round(maximo, 2))
    print("Minimo          :", round(minimo, 2))
    print("Amplitude       :", round(amplitude, 2))
    print("Variancia       :", round(variancia, 2))
    print("Desvio padrao   :", round(desvio, 2))
    print("Coef. variacao  :", round(cv, 2), "%")
    print("Q1 (25%)        :", round(q1, 2))
    print("Q2 (50%)        :", round(q2, 2))
    print("Q3 (75%)        :", round(q3, 2))
    print()


# Analise 1 - Inclinacao orbital
analisar(df["INCLINATION"], "Inclinacao orbital (graus)")

# Analise 2 - Apogeu
analisar(df["APOGEE"], "Altitude de apogeu (km)")

print("Analise estatistica concluida.")