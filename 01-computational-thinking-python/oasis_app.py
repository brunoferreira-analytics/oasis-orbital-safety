# OASIS - DISCIPLINA 04: Computational Thinking with Python
# Orbital Awareness & Safety Intelligence System
# Global Solution 2026.1 - FIAP - Tecnologo em IA (1TIAPY)
#
# O QUE ESTE APP FAZ:
#   1) Le o catalogo REAL de objetos em orbita (CelesTrak)
#   2) Permite CADASTRAR novos objetos manualmente (menu interativo)
#   3) Calcula um indice de risco e classifica (verde/amarelo/vermelho)
#   4) Gera alertas, relatorio e salva em JSON
#   5) Le de volta dados previamente salvos (objetos cadastrados)
#
# Base REAL: satcat_active_raw.csv + fengyun_deb_raw.csv (CelesTrak)
#
# INTEGRANTES:
#   - Adalberto Alves Cruz
#   - Bruno Henrique Ferreira Ambrosio
#   - Tiago Thomaz Cesaro

import pandas as pd
import json
import os

objetos_cadastrados = []

# Arquivo onde os objetos cadastrados manualmente sao salvos/lidos
ARQUIVO_CADASTROS = "objetos_cadastrados.json"


def carregar_dados(arquivo_satelites, arquivo_detritos):
    try:
        sat = pd.read_csv(arquivo_satelites, sep=";", encoding="utf-8-sig")
        deb = pd.read_csv(arquivo_detritos, sep=";", encoding="utf-8-sig")
        df = pd.concat([sat, deb], ignore_index=True)
        print("Dados reais carregados:", len(df), "objetos em orbita.")
        return df
    except FileNotFoundError:
        print("ERRO: arquivo CSV nao encontrado.")
        print("Coloque os CSVs na mesma pasta deste programa.")
        return None


def calcular_risco(tipo, perigeu, status):
    risco = 0
    if tipo == "DEB":
        risco = risco + 5
    elif tipo == "R/B":
        risco = risco + 4
    else:
        risco = risco + 1
    if perigeu < 600:
        risco = risco + 3
    elif perigeu < 1000:
        risco = risco + 1
    if status != "+":
        risco = risco + 2
    if risco > 10:
        risco = 10
    return risco


def classificar(risco):
    if risco >= 7:
        return "VERMELHO"
    elif risco >= 4:
        return "AMARELO"
    else:
        return "VERDE"


def salvar_cadastros():
    # Salva a lista de objetos cadastrados manualmente em JSON (gravacao)
    try:
        arquivo = open(ARQUIVO_CADASTROS, "w", encoding="utf-8")
        json.dump(objetos_cadastrados, arquivo, indent=2, ensure_ascii=False)
        arquivo.close()
        print("Cadastros salvos em:", ARQUIVO_CADASTROS)
    except OSError:
        print("ERRO ao salvar o arquivo de cadastros.")


def carregar_cadastros():
    # Le dados previamente salvos do arquivo JSON (leitura)
    print()
    print("--- CARREGAR DADOS SALVOS ---")
    if not os.path.exists(ARQUIVO_CADASTROS):
        print("Nenhum arquivo de cadastros encontrado ainda.")
        return
    try:
        arquivo = open(ARQUIVO_CADASTROS, "r", encoding="utf-8")
        dados = json.load(arquivo)
        arquivo.close()
    except (OSError, json.JSONDecodeError):
        print("ERRO ao ler o arquivo de cadastros (arquivo invalido ou corrompido).")
        return
    # substitui a lista atual pelos dados lidos
    objetos_cadastrados.clear()
    for obj in dados:
        objetos_cadastrados.append(obj)
    print("Foram carregados", len(objetos_cadastrados), "objeto(s) do arquivo salvo.")


def cadastrar_objeto():
    print()
    print("--- CADASTRO DE NOVO OBJETO ORBITAL ---")
    nome = input("Nome do objeto: ")
    tipo = input("Tipo (PAY=satelite, DEB=detrito, R/B=foguete): ")
    try:
        perigeu = float(input("Perigeu (altitude minima em km): "))
    except ValueError:
        print("Valor invalido! O perigeu deve ser um numero. Cadastro cancelado.")
        return
    status = input("Status (+ para ativo, outro para inativo): ")
    risco = calcular_risco(tipo, perigeu, status)
    nivel = classificar(risco)
    objeto = {"nome": nome, "tipo": tipo, "perigeu_km": perigeu,
              "status": status, "risco": risco, "nivel": nivel}
    objetos_cadastrados.append(objeto)
    salvar_cadastros()  # persiste o cadastro para poder ser lido depois
    print("Objeto cadastrado! Risco:", risco, "- Nivel:", nivel)


def ver_cadastrados():
    print()
    print("--- OBJETOS CADASTRADOS ---")
    if len(objetos_cadastrados) == 0:
        print("Nenhum objeto cadastrado ainda.")
        return
    for obj in objetos_cadastrados:
        print(obj["nome"], "|", obj["tipo"], "|",
              obj["perigeu_km"], "km |", "Nivel:", obj["nivel"])


def analisar_reais(df):
    contagem = {"VERDE": 0, "AMARELO": 0, "VERMELHO": 0}
    alertas = []
    for i in range(len(df)):
        perigeu = df.loc[i, "PERIGEE"]
        # ignora registros sem perigeu valido
        if pd.isna(perigeu):
            continue
        tipo = df.loc[i, "OBJECT_TYPE"]
        status = df.loc[i, "OPS_STATUS_CODE"]
        nome = df.loc[i, "OBJECT_NAME"]
        # trata valores ausentes nos demais campos (robustez)
        if pd.isna(tipo):
            tipo = "DESCONHECIDO"
        if pd.isna(status):
            status = "?"
        if pd.isna(nome):
            nome = "SEM NOME"
        risco = calcular_risco(tipo, float(perigeu), status)
        nivel = classificar(risco)
        contagem[nivel] = contagem[nivel] + 1
        if nivel == "VERMELHO":
            alertas.append({"nome": nome, "tipo": tipo,
                            "perigeu_km": float(perigeu), "risco": risco})
    relatorio = {
        "total_objetos_reais": contagem["VERDE"] + contagem["AMARELO"] + contagem["VERMELHO"],
        "por_nivel": contagem,
        "qtd_alertas_vermelhos": len(alertas),
        "objetos_cadastrados_manualmente": objetos_cadastrados
    }
    try:
        arquivo = open("relatorio_oasis.json", "w", encoding="utf-8")
        json.dump(relatorio, arquivo, indent=2, ensure_ascii=False)
        arquivo.close()
    except OSError:
        print("ERRO ao gravar o relatorio JSON.")
        return
    print()
    print("--- ANALISE DOS DADOS REAIS ---")
    print("Objetos VERDES   (risco baixo):", contagem["VERDE"])
    print("Objetos AMARELOS (risco medio):", contagem["AMARELO"])
    print("Objetos VERMELHOS(risco alto) :", contagem["VERMELHO"])
    print("Total de alertas vermelhos    :", len(alertas))
    print("Relatorio salvo em: relatorio_oasis.json")


def menu(df):
    while True:
        print()
        print("OASIS - MENU PRINCIPAL")
        print("1 - Cadastrar novo objeto")
        print("2 - Ver objetos cadastrados")
        print("3 - Analisar dados reais e gerar relatorio")
        print("4 - Carregar dados salvos (ler do arquivo)")
        print("5 - Sair")
        opcao = input("Escolha uma opcao: ")
        if opcao == "1":
            cadastrar_objeto()
        elif opcao == "2":
            ver_cadastrados()
        elif opcao == "3":
            analisar_reais(df)
        elif opcao == "4":
            carregar_cadastros()
        elif opcao == "5":
            print("Encerrando o OASIS. Ate logo!")
            break
        else:
            print("Opcao invalida! Digite 1, 2, 3, 4 ou 5.")


def main():
    print("OASIS - Orbital Awareness & Safety")
    df = carregar_dados("satcat_active_raw.csv", "fengyun_deb_raw.csv")
    if df is None:
        return
    menu(df)


main()
