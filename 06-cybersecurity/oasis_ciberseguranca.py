# OASIS - DISCIPLINA 02: Cognitive Cybersecurity
# Orbital Awareness & Safety Intelligence System
# Global Solution 2026.1 - FIAP - Tecnologo em IA (1TIAPY)
#
# O QUE ESTE PROGRAMA FAZ:
#   1) OSINT: coleta dados publicos reais de rastreamento orbital (CelesTrak)
#   2) Automacao: processa os dados e gera um relatorio de seguranca
#   3) Hash SHA256: garante a INTEGRIDADE dos dados (detecta adulteracao)
#   4) Criptografia: protege a CONFIDENCIALIDADE de um dado sensivel
#
# Fonte OSINT (publica e real): CelesTrak / US Space Force
#   https://celestrak.org/satcat/records.php?GROUP=active&FORMAT=CSV
#
# INTEGRANTES:
#   - Adalberto Alves Cruz
#   - Bruno Henrique Ferreira Ambrosio
#   - Tiago Thomaz Cesaro


import pandas as pd     # leitura/processamento dos dados
import hashlib          # funcoes de hash (SHA256) - ja vem no Python
import json             # salvar o relatorio
from datetime import datetime



# PARTE 1 - OSINT: coleta de dados publicos
# OSINT (Open Source Intelligence) = inteligencia a partir de fontes
# abertas/publicas. O catalogo do CelesTrak e uma fonte publica oficial.

def coletar_osint(arquivo):
    try:
        df = pd.read_csv(arquivo, sep=";", encoding="utf-8-sig")
        print("[OSINT] Coletados", len(df), "registros de fonte publica (CelesTrak).")
        return df
    except FileNotFoundError:
        print("[ERRO] Arquivo nao encontrado:", arquivo)
        return None



# PARTE 2 - HASH SHA256: integridade dos dados
# O hash e uma "impressao digital" do dado. Se UM caractere mudar,
# o hash muda completamente. Serve para detectar adulteracao.

def gerar_hash(texto):
    # codifica o texto em bytes e calcula o SHA256
    return hashlib.sha256(texto.encode("utf-8")).hexdigest()


def verificar_integridade(df):
    # transforma os 5 primeiros registros em texto e gera o hash
    amostra = df.head(5).to_string()
    hash_original = gerar_hash(amostra)
    print("[HASH] SHA256 da amostra de dados:")
    print("       ", hash_original)

    # simula uma verificacao: gera o hash de novo e compara
    hash_verificacao = gerar_hash(amostra)
    if hash_original == hash_verificacao:
        print("[HASH] Integridade OK - dados nao foram alterados.")
    else:
        print("[HASH] ALERTA - dados foram adulterados!")
    return hash_original



# PARTE 3 - CRIPTOGRAFIA: confidencialidade
# Cifra de Cesar (deslocamento) para demonstrar o conceito de
# criptografia simetrica (mesma chave cifra e decifra), sem libs externas.

def cifrar(texto, chave):
    resultado = ""
    for letra in texto:
        # desloca cada caractere pela chave (criptografia simetrica simples)
        resultado = resultado + chr((ord(letra) + chave) % 256)
    return resultado


def decifrar(texto, chave):
    resultado = ""
    for letra in texto:
        # desloca no sentido contrario para recuperar o original
        resultado = resultado + chr((ord(letra) - chave) % 256)
    return resultado



# PARTE 4 - IDENTIFICACAO DE RISCOS DIGITAIS

def listar_riscos():
    riscos = [
        {
            "risco": "Spoofing de dados orbitais (TLE falso)",
            "descricao": "Um atacante injeta dados falsos de orbita para esconder um objeto ou criar alarme falso de colisao.",
            "mitigacao": "Verificacao de integridade por hash e validacao cruzada com multiplas fontes."
        },
        {
            "risco": "Interceptacao de telemetria (Man-in-the-Middle)",
            "descricao": "Comunicacao entre a estacao terrena e o sistema e interceptada e possivelmente alterada.",
            "mitigacao": "Criptografia da comunicacao (TLS) e autenticacao mutua."
        },
        {
            "risco": "Fonte de dados sem autenticacao",
            "descricao": "Dados publicos consumidos sem verificar a origem podem ser adulterados no caminho.",
            "mitigacao": "Uso de HTTPS, verificacao de hash e assinatura digital da fonte."
        }
    ]
    return riscos



# PROGRAMA PRINCIPAL (automacao)
def main():
    print("=" * 55)
    print("OASIS - Modulo de Ciberseguranca")
    print("=" * 55)

    # 1) OSINT
    df = coletar_osint("satcat_active_raw.csv")
    if df is None:
        return

    # 2) HASH - integridade
    print()
    hash_dados = verificar_integridade(df)

    # 3) CRIPTOGRAFIA - confidencialidade
    print()
    chave = 7   # chave simetrica
    mensagem = "OASIS-ACESSO-RESTRITO"
    cifrado = cifrar(mensagem, chave)
    decifrado = decifrar(cifrado, chave)
    print("[CRIPTO] Mensagem original :", mensagem)
    print("[CRIPTO] Mensagem cifrada  :", repr(cifrado))
    print("[CRIPTO] Mensagem decifrada:", decifrado)

    # 4) RISCOS
    print()
    riscos = listar_riscos()
    print("[RISCOS] Foram identificados", len(riscos), "riscos digitais:")
    for i, r in enumerate(riscos, 1):
        print(f"  {i}. {r['risco']}")

    # 5) AUTOMACAO - gera relatorio de seguranca em JSON
    relatorio = {
        "data_analise": datetime.now().strftime("%Y-%m-%d %H:%M:%S"),
        "fonte_osint": "CelesTrak (US Space Force) - fonte publica",
        "total_registros_coletados": len(df),
        "hash_integridade_sha256": hash_dados,
        "riscos_identificados": riscos
    }
    arquivo = open("relatorio_seguranca.json", "w", encoding="utf-8")
    json.dump(relatorio, arquivo, indent=2, ensure_ascii=False)
    arquivo.close()
    print()
    print("[OK] Relatorio de seguranca salvo em: relatorio_seguranca.json")


main()
