-- OASIS - DISCIPLINA 03: Cognitive Data Science
-- Orbital Awareness & Safety Intelligence System
-- Banco de rastreamento orbital (dados REAIS do CelesTrak)
-- Global Solution 2026.1 - FIAP - Tecnologo em IA (1TIAP)
-- INTEGRANTES:
-- Adalberto Alves Cruz
-- Bruno Henrique Ferreira Ambrosio
-- Tiago Thomaz Cesaro

-- NOTA: o enunciado pede o nome "dbsmartfarm" para a base de dados.
-- Mantivemos esse nome. O tema foi adaptado do dominio de fazenda para o
-- dominio orbital do projeto OASIS, conforme autorizacao do professor
-- (registrada em 28/05) para adaptar o cenario mantendo os exercicios
-- compativeis (modelagem 3FN, consultas, funcao e procedure).


DROP DATABASE IF EXISTS dbsmartfarm;
CREATE DATABASE dbsmartfarm;
USE dbsmartfarm;

-- TABELA 1: operador
CREATE TABLE operador (
    id_operador   INT PRIMARY KEY,
    sigla         VARCHAR(10) NOT NULL,
    nome_completo VARCHAR(50) NOT NULL
);

-- TABELA 2: local_lancamento
CREATE TABLE local_lancamento (
    id_local   INT PRIMARY KEY,
    codigo     VARCHAR(10) NOT NULL,
    nome_local VARCHAR(50) NOT NULL
);

-- TABELA 3: objeto
CREATE TABLE objeto (
    norad_id        INT PRIMARY KEY,
    nome            VARCHAR(50) NOT NULL,
    tipo            VARCHAR(5)  NOT NULL,
    status          VARCHAR(2),
    data_lancamento DATE,
    id_operador     INT,
    id_local        INT,
    FOREIGN KEY (id_operador) REFERENCES operador(id_operador),
    FOREIGN KEY (id_local)    REFERENCES local_lancamento(id_local)
);

-- TABELA 4: leitura_orbital
CREATE TABLE leitura_orbital (
    id_leitura   INT PRIMARY KEY AUTO_INCREMENT,
    norad_id     INT,
    data_leitura DATE,
    periodo      DECIMAL(8,2),
    inclinacao   DECIMAL(6,2),
    apogeu       DECIMAL(10,2),
    perigeu      DECIMAL(10,2),
    FOREIGN KEY (norad_id) REFERENCES objeto(norad_id)
);

-- INSERTS - dados REAIS do CelesTrak

-- Operadores
INSERT INTO operador VALUES (1, 'US', 'Estados Unidos');
INSERT INTO operador VALUES (2, 'PRC', 'China');
INSERT INTO operador VALUES (3, 'CIS', 'Russia');
INSERT INTO operador VALUES (4, 'JPN', 'Japao');
INSERT INTO operador VALUES (5, 'ESA', 'Agencia Espacial Europeia');
INSERT INTO operador VALUES (6, 'IND', 'India');
INSERT INTO operador VALUES (7, 'UK', 'Reino Unido');

-- Locais de lancamento
INSERT INTO local_lancamento VALUES (1, 'AFWTR', 'Vandenberg (EUA)');
INSERT INTO local_lancamento VALUES (2, 'AFETR', 'Cabo Canaveral (EUA)');
INSERT INTO local_lancamento VALUES (3, 'TAISC', 'Taiyuan (China)');
INSERT INTO local_lancamento VALUES (4, 'XICLF', 'Xichang (China)');
INSERT INTO local_lancamento VALUES (5, 'TYMSC', 'Baikonur (Cazaquistao)');
INSERT INTO local_lancamento VALUES (6, 'TANSC', 'Tanegashima (Japao)');
INSERT INTO local_lancamento VALUES (7, 'FRGUI', 'Kourou (Guiana Francesa)');
INSERT INTO local_lancamento VALUES (8, 'SRILR', 'Sriharikota (India)');
INSERT INTO local_lancamento VALUES (9, 'PLMSC', 'Plesetsk (Russia)');
INSERT INTO local_lancamento VALUES (10, 'JSC', 'Jiuquan (China)');

-- Objetos orbitais reais
INSERT INTO objeto VALUES (900, 'CALSPHERE 1', 'PAY', '+', '1964-10-06', 1, 1);
INSERT INTO objeto VALUES (902, 'CALSPHERE 2', 'PAY', '+', '1964-10-06', 1, 1);
INSERT INTO objeto VALUES (1361, 'LCS 1', 'PAY', '+', '1965-05-06', 1, 2);
INSERT INTO objeto VALUES (28058, 'CHUANGXIN 1 (CX-1)', 'PAY', '+', '2003-10-21', 2, 3);
INSERT INTO objeto VALUES (28220, 'SHIYAN-1 (SY-1)', 'PAY', '+', '2004-04-18', 2, 4);
INSERT INTO objeto VALUES (28413, 'SHIJIAN-6 01A (SJ-6 01A)', 'PAY', '+', '2004-09-08', 2, 3);
INSERT INTO objeto VALUES (19751, 'COSMOS 1989 (ETALON 1)', 'PAY', '+', '1989-01-10', 3, 5);
INSERT INTO objeto VALUES (20026, 'COSMOS 2024 (ETALON 2)', 'PAY', '+', '1989-05-31', 3, 5);
INSERT INTO objeto VALUES (23439, 'RADIO ROSTO (RS15)', 'PAY', 'P', '1994-12-26', 3, 5);
INSERT INTO objeto VALUES (16908, 'AJISAI (EGS)', 'PAY', '+', '1986-08-12', 4, 6);
INSERT INTO objeto VALUES (24278, 'JAS-2 (FO-29)', 'PAY', 'P', '1996-08-17', 4, 6);
INSERT INTO objeto VALUES (26720, 'BSAT-2A', 'PAY', 'P', '2001-03-08', 4, 7);
INSERT INTO objeto VALUES (25989, 'XMM-NEWTON', 'PAY', '+', '1999-12-10', 5, 7);
INSERT INTO objeto VALUES (26410, 'CLUSTER II-FM7 (SAMBA)', 'PAY', '+', '2000-07-16', 5, 5);
INSERT INTO objeto VALUES (26464, 'CLUSTER II-FM8 (TANGO)', 'PAY', '+', '2000-08-09', 5, 5);
INSERT INTO objeto VALUES (28649, 'IRS-P5 (CARTOSAT-1)', 'PAY', '+', '2005-05-05', 6, 8);
INSERT INTO objeto VALUES (32783, 'CARTOSAT-2A', 'PAY', '+', '2008-04-28', 6, 8);
INSERT INTO objeto VALUES (35931, 'OCEANSAT-2', 'PAY', '+', '2009-09-23', 6, 8);
INSERT INTO objeto VALUES (14781, 'UOSAT 2 (UO-11)', 'PAY', 'P', '1984-03-01', 7, 1);
INSERT INTO objeto VALUES (20776, 'SKYNET 4C', 'PAY', '+', '1990-08-30', 7, 7);
INSERT INTO objeto VALUES (30794, 'SKYNET 5A', 'PAY', '+', '2007-03-11', 7, 7);
INSERT INTO objeto VALUES (68753, 'SL-4 R/B', 'R/B', '+', '2026-04-16', 3, 9);
INSERT INTO objeto VALUES (69095, 'ZHUQUE-2E R/B', 'R/B', '+', '2026-05-14', 2, 10);
INSERT INTO objeto VALUES (29733, 'FENGYUN 1C DEB', 'DEB', NULL, '1999-05-10', 2, 3);
INSERT INTO objeto VALUES (29734, 'FENGYUN 1C DEB', 'DEB', NULL, '1999-05-10', 2, 3);
INSERT INTO objeto VALUES (29735, 'FENGYUN 1C DEB', 'DEB', NULL, '1999-05-10', 2, 3);
INSERT INTO objeto VALUES (29736, 'FENGYUN 1C DEB', 'DEB', NULL, '1999-05-10', 2, 3);
INSERT INTO objeto VALUES (29737, 'FENGYUN 1C DEB', 'DEB', NULL, '1999-05-10', 2, 3);
INSERT INTO objeto VALUES (29738, 'FENGYUN 1C DEB', 'DEB', NULL, '1999-05-10', 2, 3);

-- Leituras orbitais reais (leitura mais recente: 2026-05-28)
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (900, '2026-05-28', 104.61, 90.22, 996.0, 956.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (902, '2026-05-28', 106.44, 90.24, 1074.0, 1049.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (1361, '2026-05-28', 145.56, 32.14, 2799.0, 2776.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (28058, '2026-05-28', 99.41, 98.51, 738.0, 722.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (28220, '2026-05-28', 93.93, 97.87, 471.0, 462.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (28413, '2026-05-28', 94.88, 97.59, 517.0, 509.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (19751, '2026-05-28', 675.56, 64.93, 19185.0, 19066.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (20026, '2026-05-28', 675.41, 64.95, 19174.0, 19069.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (23439, '2026-05-28', 127.71, 64.82, 2153.0, 1892.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (16908, '2026-05-28', 115.71, 50.01, 1496.0, 1479.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (24278, '2026-05-28', 106.41, 98.53, 1321.0, 800.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (26720, '2026-05-28', 1451.89, 10.69, 36105.0, 36085.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (25989, '2026-05-28', 2872.61, 64.58, 91880.0, 29242.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (26410, '2026-05-28', 3210.66, 149.87, 130799.0, 630.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (26464, '2026-05-28', 3243.28, 150.12, 131745.0, 658.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (28649, '2026-05-28', 96.58, 97.53, 597.0, 593.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (32783, '2026-05-28', 97.35, 97.76, 640.0, 624.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (35931, '2026-05-28', 102.88, 98.23, 906.0, 884.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (14781, '2026-05-28', 96.6, 97.8, 600.0, 591.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (20776, '2026-05-28', 1436.01, 13.35, 35797.0, 35773.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (30794, '2026-05-28', 1436.09, 5.25, 35803.0, 35770.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (68753, '2026-05-28', 94.59, 98.27, 542.0, 456.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (69095, '2026-05-28', 95.37, 88.98, 868.0, 205.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29733, '2026-05-28', 111.04, 99.21, 1710.0, 840.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29734, '2026-05-28', 111.47, 99.17, 1766.0, 822.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29735, '2026-05-28', 112.89, 99.39, 1899.0, 820.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29736, '2026-05-28', 114.49, 99.42, 1999.0, 865.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29737, '2026-05-28', 113.73, 99.58, 1939.0, 856.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29738, '2026-05-28', 114.1, 99.41, 2077.0, 752.0);

-- LEITURAS ADICIONAIS (historico): 2 leituras anteriores por objeto
-- Atende ao enunciado: minimo de 3 leituras por objeto/sensor.
-- Datas 2026-05-14 e 2026-05-21 (anteriores a leitura de 2026-05-28).
-- Pequenas variacoes plausiveis (decaimento orbital ao longo das semanas).

INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (900, '2026-05-14', 107.75, 90.16, 1010.9, 967.5);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (900, '2026-05-21', 106.18, 90.19, 1004.0, 961.7);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (902, '2026-05-14', 109.63, 90.18, 1090.1, 1061.6);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (902, '2026-05-21', 108.04, 90.21, 1082.6, 1055.3);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (1361, '2026-05-14', 149.93, 32.08, 2841.0, 2809.3);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (1361, '2026-05-21', 147.74, 32.11, 2821.4, 2792.7);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (28058, '2026-05-14', 102.39, 98.45, 749.1, 730.7);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (28058, '2026-05-21', 100.9, 98.48, 743.9, 726.3);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (28220, '2026-05-14', 96.75, 97.81, 478.1, 467.5);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (28220, '2026-05-21', 95.34, 97.84, 474.8, 464.8);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (28413, '2026-05-14', 97.73, 97.53, 524.8, 515.1);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (28413, '2026-05-21', 96.3, 97.56, 521.1, 512.1);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (19751, '2026-05-14', 695.83, 64.87, 19472.8, 19294.8);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (19751, '2026-05-21', 685.69, 64.9, 19338.5, 19180.4);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (20026, '2026-05-14', 695.67, 64.89, 19461.6, 19297.8);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (20026, '2026-05-21', 685.54, 64.92, 19327.4, 19183.4);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (23439, '2026-05-14', 131.54, 64.76, 2185.3, 1914.7);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (23439, '2026-05-21', 129.63, 64.79, 2170.2, 1903.4);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (16908, '2026-05-14', 119.18, 49.95, 1518.4, 1496.7);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (16908, '2026-05-21', 117.45, 49.98, 1508.0, 1487.9);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (24278, '2026-05-14', 109.6, 98.47, 1340.8, 809.6);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (24278, '2026-05-21', 108.01, 98.5, 1331.6, 804.8);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (26720, '2026-05-14', 1495.45, 10.63, 36646.6, 36518.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (26720, '2026-05-21', 1473.67, 10.66, 36393.8, 36301.5);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (25989, '2026-05-14', 2958.79, 64.52, 93258.2, 29592.9);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (25989, '2026-05-21', 2915.7, 64.55, 92615.0, 29417.5);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (26410, '2026-05-14', 3306.98, 149.81, 132761.0, 637.6);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (26410, '2026-05-21', 3258.82, 149.84, 131845.4, 633.8);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (26464, '2026-05-14', 3340.58, 150.06, 133721.2, 665.9);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (26464, '2026-05-21', 3291.93, 150.09, 132799.0, 661.9);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (28649, '2026-05-14', 99.48, 97.47, 606.0, 600.1);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (28649, '2026-05-21', 98.03, 97.5, 601.8, 596.6);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (32783, '2026-05-14', 100.27, 97.7, 649.6, 631.5);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (32783, '2026-05-21', 98.81, 97.73, 645.1, 627.7);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (35931, '2026-05-14', 105.97, 98.17, 919.6, 894.6);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (35931, '2026-05-21', 104.42, 98.2, 913.2, 889.3);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (14781, '2026-05-14', 99.5, 97.74, 609.0, 598.1);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (14781, '2026-05-21', 98.05, 97.77, 604.8, 594.5);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (20776, '2026-05-14', 1479.09, 13.29, 36334.0, 36202.3);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (20776, '2026-05-21', 1457.55, 13.32, 36083.4, 35987.6);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (30794, '2026-05-14', 1479.17, 5.19, 36340.0, 36199.2);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (30794, '2026-05-21', 1457.63, 5.22, 36089.4, 35984.6);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (68753, '2026-05-14', 97.43, 98.21, 550.1, 461.5);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (68753, '2026-05-21', 96.01, 98.24, 546.3, 458.7);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (69095, '2026-05-14', 98.23, 88.92, 881.0, 207.5);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (69095, '2026-05-21', 96.8, 88.95, 874.9, 206.2);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29733, '2026-05-14', 114.37, 99.15, 1735.6, 850.1);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29733, '2026-05-21', 112.71, 99.18, 1723.7, 845.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29734, '2026-05-14', 114.81, 99.11, 1792.5, 831.9);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29734, '2026-05-21', 113.14, 99.14, 1780.1, 826.9);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29735, '2026-05-14', 116.28, 99.33, 1927.5, 829.8);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29735, '2026-05-21', 114.58, 99.36, 1914.2, 824.9);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29736, '2026-05-14', 117.92, 99.36, 2029.0, 875.4);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29736, '2026-05-21', 116.21, 99.39, 2015.0, 870.2);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29737, '2026-05-14', 117.14, 99.52, 1968.1, 866.3);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29737, '2026-05-21', 115.44, 99.55, 1954.5, 861.1);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29738, '2026-05-14', 117.52, 99.35, 2108.2, 761.0);
INSERT INTO leitura_orbital (norad_id, data_leitura, periodo, inclinacao, apogeu, perigeu) VALUES (29738, '2026-05-21', 115.81, 99.38, 2093.6, 756.5);

-- CONSULTAS (exigidas pelo enunciado, adaptadas ao tema orbital)


-- Consulta 1: quantidade total de objetos cadastrados
SELECT COUNT(*) AS total_objetos FROM objeto;

-- Consulta 2: total de objetos por operador (pais)
SELECT op.nome_completo AS pais, COUNT(o.norad_id) AS qtd_objetos
FROM objeto o
JOIN operador op ON o.id_operador = op.id_operador
GROUP BY op.nome_completo
ORDER BY qtd_objetos DESC;

-- Consulta 3: inclinacao media das orbitas por operador (pais)
SELECT op.nome_completo AS pais, AVG(l.inclinacao) AS inclinacao_media
FROM leitura_orbital l
JOIN objeto o    ON l.norad_id = o.norad_id
JOIN operador op ON o.id_operador = op.id_operador
GROUP BY op.nome_completo
ORDER BY inclinacao_media DESC;



-- FUNCAO: retorna o maior apogeu (altitude maxima) de um objeto
-- (equivale a "valor maximo de temperatura por sensor" do enunciado)

DELIMITER $$

CREATE FUNCTION fn_maior_apogeu (p_norad_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE v_apogeu DECIMAL(10,2);

    SELECT MAX(apogeu) INTO v_apogeu
    FROM leitura_orbital
    WHERE norad_id = p_norad_id;

    RETURN v_apogeu;
END $$

DELIMITER ;


-- PROCEDURE: relatorio com nome do operador e seus objetos
-- (equivale a "relatorio da fazenda e seus sensores" do enunciado)
-- Recebe o id do operador como parametro.

DELIMITER $$

CREATE PROCEDURE sp_relatorio_operador (IN p_id_operador INT)
BEGIN
    SELECT op.nome_completo AS operador,
           o.nome           AS objeto,
           o.tipo           AS tipo,
           o.data_lancamento
    FROM objeto o
    JOIN operador op ON o.id_operador = op.id_operador
    WHERE op.id_operador = p_id_operador;
END $$

DELIMITER ;
