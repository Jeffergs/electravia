-- ============================================================
-- ELECTRAVIA - CARGA DE DADOS E CONSULTAS SQL
-- Compatibilidade: Oracle Database 11g / Oracle SQL Developer
-- Base: cinco arquivos CSV fornecidos e modelagem script_electravia.sql
--
-- Execute este arquivo depois de criar as tabelas e constraints.
-- ============================================================

-- 1. INSERCAO DOS ENDERECOS
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (1, '75667000', 'Rua Piaui Qdp8 Lt', '14A', NULL, 'ESPLANADA', 'Rio Quente', 'GO', -17.771271, -48.755867);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (5, '69055736', 'Avenida. Efigênio Salles', '6222', NULL, 'Aleixo', 'Manaus', 'AM', -3.092706, -59.989927);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (8, '72460400', 'Sle Q 45, St. Leste Área Industrial', '1', NULL, 'Gama', 'Brasília', 'DF', -15.999137, -48.052119);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (10, '20780180', 'Rua Visconde de Itabaiana', '78', NULL, 'Meier', 'Rio de Janeiro', 'RJ', -22.898953, -43.267301);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (15, '44082225', 'Avenida. Noide Ferreira De Cerqueira', '4301', NULL, 'Lagoa Salgada', 'Feira De Santana', 'BA', -12.256896, -38.928865);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (18, '89809509', 'Avenida. Sen. Atilio Fontana', '2050', NULL, 'Efapi', 'Chapecó', 'SC', -27.095984, -52.667848);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (21, '98400000', 'Rodovia. Gov. Leonel de Moura Brizola', '4960', NULL, 'Bela Vista', 'Frederico Westphalen', 'RS', -27.409961, -53.415062);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (24, '13209000', 'Rua do Retiro', '925', NULL, 'Vila Virginia', 'Jundiaí', 'SP', -23.186808, -46.898581);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (29, '58036575', 'Rua Maria José Noronha Teixeira', 'S/N', NULL, 'Aeroclube', 'João Pessoa', 'PB', -7.086524, -34.840483);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (33, '74230100', 'Avenida. T-63', '1077', NULL, 'Nova Suiça', 'Goiânia', 'GO', -16.714314, -49.269014);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (35, '32689895', 'Rodovia. Fernão Dias', '482', NULL, 'Dom I. Jardim Piemonte', 'Betim', 'MG', -19.959982, -44.071813);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (36, '30390003', 'Rodovia. Stael Mary Bicalho Motta Magalhães', '421', NULL, 'Belvedere', 'Belo Horizonte', 'MG', -19.976583, -43.948901);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (37, '29055723', 'Avenida. Américo Buaiz', '1285', NULL, 'Enseada do Suá', 'Vitória', 'ES', -20.303706, -40.291904);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (41, '27910000', 'Avenida. Aluizio da Silva Gomes', '787', NULL, 'Glória', 'Macaé', 'RJ', -22.391107, -41.808895);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (45, '21040360', 'Avenida. Brasil', '6355', NULL, 'Bonsucesso', 'Rio de Janeiro', 'RJ', -22.857282, -43.247989);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (46, '20921440', 'Campo de São Cristóvão', '362', NULL, 'São Cristovão', 'Rio de Janeiro', 'RJ', -22.898783, -43.222967);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (48, '20231015', 'Avenida. República do Chile', '330', NULL, 'Centro', 'Rio de Janeiro', 'RJ', -22.909337, -43.184494);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (49, '20271230', 'Avenida. Osvaldo Aranha', '11', NULL, 'Maracanã', 'Rio de Janeiro', 'RJ', -22.910832, -43.216849);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (50, '13026121', 'Avenida. Princesa D''Oeste', '1440', NULL, 'Vila Lemos', 'Campinas', 'SP', -22.910939, -47.047213);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (52, '22210015', 'Rua. do Russel', '804', NULL, 'Glória', 'Rio de Janeiro', 'RJ', -22.924464, -43.173578);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (53, '23880000', 'Alameda Bons Ventos', 'S/N', NULL, 'Itacuruçá', 'Mangaratiba', 'RJ', -22.925421, -43.899652);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (54, '22290080', 'Avenida. Lauro Sodré', '445', 'Lj 401', 'Botafogo', 'Rio de Janeiro', 'RJ', -22.957244, -43.179451);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (55, '22460010', 'Rua. Jardim Botânico', '657', NULL, 'Jardim Botânico', 'Rio de Janeiro', 'RJ', -22.964902, -43.217787);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (56, '22775040', 'Avenida. Alm. Júlio de Sá Bierrenbach', '65', NULL, 'Jacarepaguá', 'Rio de Janeiro', 'RJ', -22.972091, -43.369819);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (57, '22793000', 'Avenida. João Cabral de Mello Neto', '610', NULL, 'Barra da Tijuca', 'Rio de Janeiro', 'RJ', -22.987621, -43.360986);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (58, '22775900', 'Avenida. Ayrton Senna', '2150', NULL, 'Barra da Tijuca', 'Rio de Janeiro', 'RJ', -22.992763, -43.363645);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (59, '22640971', 'Avenida. das Américas', '5150', NULL, 'Barra da Tijuca', 'Rio de Janeiro', 'RJ', -22.997769, -43.362851);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (60, '22790879', 'Avenida. das Américas', '10410', 'loja A', 'Barra da Tijuca', 'Rio de Janeiro', 'RJ', -22.999831, -43.492637);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (61, '22631004', 'Avenida das Américas', '4485', NULL, 'Barra da Tijuca', 'Rio de Janeiro', 'RJ', -23.000677, -43.359593);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (62, '22640040', 'Rua Helios Seelinger', '155', NULL, 'Barra da Tijuca', 'Rio de Janeiro', 'RJ', -23.005436, -43.313219);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (63, '22620350', 'Avenida. Rodolfo Amoedo', '300', NULL, 'Barra da Tijuca', 'Rio de Janeiro', 'RJ', -23.008788, -43.316512);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (64, '22620110', 'Avenida. Min. Ivan Lins', '516', NULL, 'Barra da Tijuca', 'Rio de Janeiro', 'RJ', -23.011311, -43.301481);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (70, '05093905', 'Rua. João Tibiriçá', '958', NULL, 'Vila Anastácio', 'São Paulo', 'SP', -23.517031, -46.724506);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (72, '05314000', 'Rua Major Paladino', '128', NULL, 'Vila Leopoldina', 'São Paulo', 'SP', -23.523348, -46.740629);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (73, '05005001', 'Rua. Turiassu', '1473', NULL, 'Perdizes', 'São Paulo', 'SP', -23.530254, -46.676761);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (74, '18048110', 'Avenida Professora Izoraida Marques Peres', '770', NULL, 'Parque Campolim', 'Sorocaba', 'SP', -23.536012, -47.466328);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (78, '01415005', 'Rua. Bela Cintra', '1425', NULL, 'Cerqueira César', 'São Paulo', 'SP', -23.558693, -46.664027);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (80, '01404200', 'Alameda Campinas', '1435', NULL, 'Jardim Paulista', 'São Paulo', 'SP', -23.572494, -46.659518);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (82, '04538080', 'Rua Horácio Lafer', '160', NULL, 'Itaim Bibi', 'São Paulo', 'SP', -23.586971, -46.680929);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (83, '04538133', 'Avenida. Brg. Faria Lima', '4540', NULL, 'Itaim Bibi', 'São Paulo', 'SP', -23.595457, -46.679966);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (84, '04120050', 'Rua Domingos de Morais', '2187', NULL, 'Moema', 'São Paulo', 'SP', -23.595483, -46.636218);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (85, '04122000', 'Rua Santa Cruz', '722', NULL, 'Vila Mariana', 'São Paulo', 'SP', -23.597703, -46.629607);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (87, '04523001', 'Avenida. Macuco', '579', NULL, 'Moema', 'São Paulo', 'SP', -23.604465, -46.665315);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (88, '04794000', 'Avenida. das Nações Unidas', '14401', NULL, 'Chácara Santo Antônio', 'São Paulo', 'SP', -23.623532, -46.704023);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (97, '84130000', 'BR-376', '548', NULL, 'Colônia Witmarsum', 'Palmeira', 'PR', -25.415088, -49.775521);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (110, '61608017', 'Rua. Dra. Jaqueline', '503', NULL, 'Lot Praia De Tabuba', 'Caucaia', 'CE', -3.720694, -38.631841);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (111, '99020090', 'Rua Bento Gonçalves', '168', NULL, 'Centro', 'Passo Fundo', 'RS', -28.249725, -52.413254);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (113, '91240470', 'Irmã Teresilda Steffen', '506', NULL, 'Rubem Berta', 'Porto Alegre', 'RS', -30.025945, -51.114791);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (117, '59015450', 'Avenida. Nevaldo Rocha', '3775', NULL, 'Riachuelo', 'Natal', 'RN', -5.811311, -35.206389);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (118, '65940000', 'BR-226', '145', NULL, 'Bairro Canoeiro', 'Grajaú', 'MA', -5.825507, -46.159012);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (124, '91330000', 'Avenida Dr. Nilo Peçanha', '2061', NULL, 'Três Figueiras', 'Porto Alegre', 'RS', -30.027944, -51.171755);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (125, '77600000', 'Avenida. Bernardo Sayão', '484', NULL, 'Centro', 'Paraíso do Tocantins', 'TO', -10.177774, -48.882704);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (128, '66095050', 'Posto Amazônia Nossa, Avenida Perimetral, Travessa. Barão do Triunfo, n°', '2222', NULL, 'Marco', 'Belém', 'PA', -1.442776, -48.447327);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (129, '68675000', 'Rancho Prime, Avenida. Bernardo Sayão', '54', NULL, 'Centro', 'Mãe do Rio', 'PA', -2.042898, -47.548823);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (130, '77600000', 'Posto Serra Dourada, Avenida. Bernardo Sayão', '484', NULL, 'Centro', 'Paraíso do Tocantins', 'TO', -10.177845, -48.882465);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (131, '77700000', 'Hotel Soledade, Avenida. Bernardo Sayão', '3207', NULL, 'St. Aeroporto', 'Guaraí', 'TO', -8.847258, -48.509932);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (134, '76550000', 'Posto Eldorado, Rua.', '7', NULL, 'Setor Planalto', 'Porangatu', 'GO', -13.441721, -49.133232);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (137, '98700000', 'Rua. Lulú Ilgenfritz', '507', NULL, 'São Geraldo, Ijuí', 'Ijui', 'RS', -28.388356, -53.929913);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (146, '59112000', 'Maranguape', '65', NULL, 'Potengi', 'Natal', 'RN', -5.762612, -35.253159);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (149, '04246002', 'Rodovia Ancheita', '1954', NULL, 'Sacoma', 'São Paulo', 'SP', -23.618949, -46.602131);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (153, '60810018', 'Rua Alberto Feitosa Lima', '328', NULL, 'Guararapes', 'Fortaleza', 'CE', -3.758038, -38.484998);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (154, '60150165', 'Avenida. Santos Dumont', '3131', NULL, 'Aldeota', 'Fortaleza', 'CE', -3.736286, -38.496911);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (160, '89201215', 'Max Colin', '1701', NULL, 'América', 'Joinville', 'SC', -26.294601, -48.859373);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (168, '25586140', 'Rodovia Presidente Dutra', '1997', NULL, 'Pavuna', 'São João de Meriti', 'RJ', -22.802171, -43.351093);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (170, '09830180', 'Rua. Heinrich Nordoff', '61', NULL, 'Rio Grande', 'São Bernardo do Campo', 'SP', -23.777806, -46.529099);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (183, '02701000', 'Avenida Otaviano Alves De Lima', '1824', NULL, 'Limao', 'São Paulo', 'SP', -23.512732, -46.675228);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (184, '05455001', 'Avenida. São Gualter', '918', NULL, 'Pinheiros', 'São Paulo', 'SP', -23.543405, -46.711494);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (185, '95560000', 'BR-101', '3701', NULL, 'Rua. Belvedere', 'Torres', 'RS', -29.331368, -49.785145);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (186, '97015450', 'Rua. José Bonifácio', '2577', NULL, 'Centro', 'Santa Maria', 'RS', -29.691468, -53.805612);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (187, '89239000', 'Rua. Quinze de Outubro', '365', NULL, 'Rio Bonito', 'Joinville', 'SC', -26.184866, -48.910072);
INSERT INTO T_ELV_ENDERECO (id_endereco, cep, logradouro, numero, complemento, bairro, cidade, estado, latitude, longitude) VALUES (191, '13215276', 'Avenida. Antônio Frederico Ozanan', '6000', NULL, 'Vila Rio Branco', 'Jundiaí', 'SP', -23.170261, -46.892392);

-- 2. INSERCAO DOS TIPOS DE CONECTORES
INSERT INTO T_ELV_CONECTOR (id_conector, tipo_corrente, padrao_conector) VALUES (1, 'DC', 'CCS_2');
INSERT INTO T_ELV_CONECTOR (id_conector, tipo_corrente, padrao_conector) VALUES (2, 'AC', 'TYPE_2');
INSERT INTO T_ELV_CONECTOR (id_conector, tipo_corrente, padrao_conector) VALUES (3, 'DC', 'CHADEMO');
INSERT INTO T_ELV_CONECTOR (id_conector, tipo_corrente, padrao_conector) VALUES (4, 'DC', 'GB_T');

-- 3. INSERCAO DOS ELETROPOSTOS
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (460534, 1, 'ZAP CHARGE SERRA PARK', 'RFID', 1.57, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (460419, 5, 'Porteira Picanharia', 'RFID', 6.45, 5);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (460357, 8, 'Super Adega Gama', 'APLICATIVO', 1.75, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (460225, 10, 'Campos Energia', 'APLICATIVO', 1.39, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (460044, 15, 'Posto Gasauto Noide', 'APLICATIVO', 6.47, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459998, 18, 'Posto Milão - COULOMB Energia', 'RFID', 5.28, 1);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459993, 21, 'Creluz Eletroposto Frederico Westphalen', 'APLICATIVO', 4.52, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459860, 24, 'Eletroposto 80kw Empório Dom Olivio Jundiaí', 'RFID', 5.52, 5);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459310, 29, 'Tcharge - Parque Parahyba 3', 'RFID', 2.78, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459259, 33, 'Posto Z+Z T-63 FastCharger', 'APLICATIVO', 3.21, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459134, 35, 'Hotel Ibis - Betim', 'APLICATIVO', 6.93, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459133, 36, 'Cond. Caesar Business', 'PLUG_AND_CHARGE', 8.06, 1);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459132, 37, 'Petrobras - Auto Posto Escola Vitória', 'APLICATIVO', 6.36, 5);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459124, 41, 'Supermarket - Macaé', 'PLUG_AND_CHARGE', 5.62, 5);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459115, 45, 'Eletroposto Brasil', 'APLICATIVO', 6.34, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459114, 46, 'Petrobras - Posto São Cristóvão', 'QR_CODE', 9.94, 5);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459112, 48, 'NetPark - Ventura Towers', 'RFID', 1.26, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459111, 49, 'Petrobras - Posto Bracarense', 'QR_CODE', 3.17, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459110, 50, 'Petrobras - Posto Guarani', 'RFID', 8.92, 5);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459108, 52, 'NetPark - Manchete', 'QR_CODE', 9.01, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459107, 53, 'Marina Itacuruçá', 'PLUG_AND_CHARGE', 4.91, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459105, 54, 'RIOSUL Shopping Center', 'QR_CODE', 7.44, 5);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459104, 55, 'Cond. Pulse Offices', 'RFID', 7.86, 5);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459103, 56, 'Universe Empresarial', 'APLICATIVO', 8.78, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459101, 57, 'Cond. Península Way Office', 'RFID', 8.71, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459099, 58, 'Casa Shopping', 'APLICATIVO', 2.45, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459098, 59, 'Carrefour Barra', 'QR_CODE', 1.57, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459095, 60, 'Royal 4x4 Concept', 'QR_CODE', 1.1, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459093, 61, 'Shopping Car', 'RFID', 3.2, 1);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459091, 62, 'WeWork - Helios Seelinger 155', 'RFID', 8.82, 5);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459089, 63, 'Dannemann Siemsen', 'RFID', 8.12, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459088, 64, 'Petrobras - Posto Quebramar', 'RFID', 8.79, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459081, 70, 'Cond. GoodStorage - Park Vila Anastácio', 'APLICATIVO', 6.41, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459078, 72, 'Cond. GoodStorage - Park VILA Leopoldina', 'QR_CODE', 2.35, 1);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459077, 73, 'HOUSI - Turiassu', 'PLUG_AND_CHARGE', 1.03, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459076, 74, 'Hotel Novotel Sorocaba', 'PLUG_AND_CHARGE', 7.6, 1);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459072, 78, 'HOUSI - Bela Cintra', 'QR_CODE', 6.52, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459070, 80, 'Hotel Novotel SP Jardins', 'QR_CODE', 7.72, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459068, 82, 'NetPark - HL Faria Lima', 'PLUG_AND_CHARGE', 2.87, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459067, 83, 'HOUSI - VN Faria Lima', 'RFID', 4.25, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459066, 84, 'Estacionamento EZ Mark', 'APLICATIVO', 4.3, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459065, 85, 'Estacionamento Gallery Offices', 'PLUG_AND_CHARGE', 1.55, 1);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459063, 87, 'Hotel Mercure SP Ibirapuera Privilege', 'RFID', 3.48, 1);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (459062, 88, 'NetPark - Parque da Cidade', 'APLICATIVO', 9.54, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (312771, 97, 'Letts Road - 9GCHARGE', 'RFID', 1.33, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (311952, 110, 'BR Super Carga - Maori Beach', 'RFID', 3.1, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (311792, 111, 'Carregador', 'RFID', 9.43, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (311701, 113, 'Centro Sul', 'PLUG_AND_CHARGE', 7.58, 1);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (311219, 117, 'BR Super Carga - Midway Mall (G6) - 160kW - Natal', 'APLICATIVO', 3.03, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (309141, 118, 'Amazônia Eletrovias - Grajaú Posto Canoeiro', 'QR_CODE', 1.3, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (308687, 124, 'Casco Motors - Eletroposto Zeta Uno', 'APLICATIVO', 7.54, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (308531, 125, 'Amazônia Eletrovias - Posto Serra Dourada', 'RFID', 8.72, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (308522, 128, 'Amazônia Eletrovias - Belém Posto Amazônia Nossa', 'PLUG_AND_CHARGE', 3.28, 5);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (308521, 129, 'Amazônia Eletrovias - Mãe do Rio Rancho Prime', 'PLUG_AND_CHARGE', 2.25, 5);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (308519, 130, 'Amazônia Eletrovias - Paraíso do Tocantins Posto Serra Dourada', 'APLICATIVO', 4.04, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (308518, 131, 'Amazônia Eletrovias - Guaraí Hotel Soledade', 'RFID', 3.51, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (308463, 134, 'Amazônia Eletrovias - Porangatu Posto Eldorado', 'QR_CODE', 2.18, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (307966, 137, 'Unijui', 'APLICATIVO', 3.32, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (306684, 146, 'VAPT Natal | Sacolão Maranguape', 'RFID', 7.86, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (306486, 149, 'Eletroposto Kinsol - Alicante', 'PLUG_AND_CHARGE', 1.85, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (306063, 153, 'DCC Energy - Dragon Force', 'PLUG_AND_CHARGE', 6.32, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (306062, 154, 'Eletroposto - DCC Energy', 'RFID', 5.53, 3);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (303432, 160, 'Metronorte', 'QR_CODE', 4.8, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (301069, 168, 'Posto Galapagos - RJ', 'QR_CODE', 8.47, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (300185, 170, 'Hub de Recarga Go Electric - Riacho Grande', 'QR_CODE', 1.21, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (280028, 183, 'Shell Recharge - Zarp Limão (Carrefour)', 'PLUG_AND_CHARGE', 1.8, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (280026, 184, 'Shell Recharge - Posto Shell São Gualter', 'QR_CODE', 3.53, 2);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (279840, 185, 'Posto BR - TERRA NOVA - Torres - RS', 'PLUG_AND_CHARGE', 4.44, 4);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (279790, 186, 'Praça Dr. Astrogildo de Azevedo- Projeto P&D Aneel-Copel', 'RFID', 1.09, 5);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (279634, 187, 'Posto Rudnick', 'RFID', 2.24, 1);
INSERT INTO T_ELV_ELETROPOSTO (id_eletroposto, id_endereco, nm_eletroposto, metodo_desbloqueio, taxa_ociosidade, tolerancia_ociosidade) VALUES (267260, 191, 'Maxi Shopping Jundiai', 'PLUG_AND_CHARGE', 9.97, 5);

-- 4. INSERCAO DOS CARREGADORES
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (1, 460534, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (5, 460419, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (15, 460357, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (22, 460225, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (33, 460044, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (34, 460044, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (35, 460044, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (40, 459998, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (44, 459993, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (47, 459860, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (50, 459310, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (51, 459310, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (66, 459259, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (67, 459259, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (72, 459134, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (73, 459133, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (74, 459132, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (85, 459124, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (95, 459115, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (96, 459114, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (99, 459112, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (100, 459111, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (101, 459110, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (102, 459110, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (104, 459108, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (105, 459107, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (107, 459105, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (108, 459104, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (109, 459103, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (112, 459101, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (114, 459099, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (115, 459098, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (118, 459095, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (120, 459093, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (122, 459091, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (125, 459089, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (126, 459088, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (133, 459081, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (137, 459078, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (138, 459077, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (139, 459076, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (144, 459072, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (146, 459070, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (148, 459068, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (149, 459067, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (150, 459066, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (151, 459065, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (153, 459063, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (154, 459062, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (193, 312771, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (220, 311792, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (223, 311701, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (231, 311219, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (233, 309141, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (247, 308687, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (249, 308531, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (255, 308522, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (256, 308521, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (258, 308519, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (259, 308518, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (266, 308463, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (271, 307966, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (294, 306684, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (306, 306486, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (312, 306063, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (313, 306062, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (344, 303432, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (373, 301069, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (381, 300185, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (382, 300185, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (383, 300185, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (478, 280028, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (481, 280026, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (482, 280026, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (483, 279840, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (484, 279840, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (485, 279840, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (486, 279790, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (487, 279790, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (488, 279634, 'DISPONIVEL');
INSERT INTO T_ELV_CARREGADOR (id_carregador, id_eletroposto, st_carregador) VALUES (550, 267260, 'DISPONIVEL');

-- 5. INSERCAO DA ASSOCIACAO CARREGADOR X CONECTOR
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (1, 1, 40, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (5, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (15, 2, 22, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (22, 1, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (33, 1, 40, 3);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (34, 1, 90, 2);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (35, 2, 22, 2);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (40, 1, 60, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (44, 1, 40, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (47, 1, 80, 2);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (50, 1, 120, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (51, 1, 30, 2);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (66, 1, 30, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (67, 2, 22, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (72, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (73, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (74, 1, 60, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (85, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (95, 1, 60, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (96, 1, 30, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (99, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (100, 1, 60, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (101, 3, 60, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (102, 1, 60, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (104, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (105, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (107, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (108, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (109, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (112, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (114, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (115, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (118, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (120, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (122, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (125, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (126, 1, 30, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (133, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (137, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (138, 2, 22, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (139, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (144, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (146, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (148, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (149, 2, 22, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (150, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (151, 2, 22, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (153, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (154, 2, 7, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (193, 1, 60, 2);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (220, 1, 38, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (223, 1, 40, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (231, 1, 160, 2);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (233, 1, 40, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (247, 1, 60, 2);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (249, 1, 40, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (255, 1, 40, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (256, 1, 40, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (258, 1, 40, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (259, 1, 40, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (266, 1, 40, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (271, 1, 60, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (294, 1, 40, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (306, 1, 60, 2);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (312, 2, 22, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (313, 2, 22, 2);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (344, 1, 60, 2);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (373, 1, 180, 2);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (381, 4, 360, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (382, 2, 22, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (383, 1, 40, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (478, 1, 24, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (481, 1, 50, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (482, 3, 48, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (483, 1, 60, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (484, 3, 60, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (485, 2, 43, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (486, 1, 22, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (487, 3, 22, 1);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (488, 2, 22, 2);
INSERT INTO T_ELV_CARREGADOR_CONECTOR (id_carregador, id_conector, potencia_kw, quantidade_conectores) VALUES (550, 2, 7, 2);

-- Confirma a persistencia dos registros inseridos.
COMMIT;

-- ============================================================
-- CONSULTAS SQL (execute individualmente ou em conjunto)
-- ============================================================

-- 1. Listar eletropostos com endereco completo, municipio e UF.
SELECT
    id_eletroposto,
    nm_eletroposto,
    logradouro,
    numero,
    bairro,
    cidade,
    estado,
    cep
FROM T_ELV_ELETROPOSTO
INNER JOIN T_ELV_ENDERECO
    ON T_ELV_ENDERECO.id_endereco = T_ELV_ELETROPOSTO.id_endereco
ORDER BY estado,
         cidade,
         nm_eletroposto;

-- 2. Quantidade de eletropostos cadastrados por estado.
SELECT
    estado,
    COUNT(id_eletroposto) AS quantidade_eletropostos
FROM T_ELV_ELETROPOSTO
INNER JOIN T_ELV_ENDERECO
    ON T_ELV_ENDERECO.id_endereco = T_ELV_ELETROPOSTO.id_endereco
GROUP BY estado
ORDER BY quantidade_eletropostos DESC,
         estado;

-- 3. Quantidade de carregadores por eletroposto.
SELECT
    T_ELV_ELETROPOSTO.id_eletroposto,
    nm_eletroposto,
    COUNT(id_carregador) AS quantidade_carregadores
FROM T_ELV_ELETROPOSTO
LEFT JOIN T_ELV_CARREGADOR
    ON T_ELV_CARREGADOR.id_eletroposto = T_ELV_ELETROPOSTO.id_eletroposto
GROUP BY T_ELV_ELETROPOSTO.id_eletroposto,
         nm_eletroposto
ORDER BY quantidade_carregadores DESC,
         nm_eletroposto;

-- 4. Quantidade de conectores por padrao e tipo de corrente.
SELECT
    tipo_corrente,
    padrao_conector,
    COUNT(id_carregador) AS associacoes_carregador_conector,
    SUM(quantidade_conectores) AS total_conectores
FROM T_ELV_CONECTOR
INNER JOIN T_ELV_CARREGADOR_CONECTOR
    ON T_ELV_CARREGADOR_CONECTOR.id_conector = T_ELV_CONECTOR.id_conector
GROUP BY tipo_corrente,
         padrao_conector
ORDER BY tipo_corrente,
         total_conectores DESC;

-- 5. Carregadores que oferecem potencia igual ou superior a 50 kW.
SELECT
    T_ELV_CARREGADOR.id_carregador,
    nm_eletroposto,
    padrao_conector,
    potencia_kw,
    quantidade_conectores
FROM T_ELV_CARREGADOR
INNER JOIN T_ELV_ELETROPOSTO
    ON T_ELV_ELETROPOSTO.id_eletroposto = T_ELV_CARREGADOR.id_eletroposto
INNER JOIN T_ELV_CARREGADOR_CONECTOR
    ON T_ELV_CARREGADOR_CONECTOR.id_carregador = T_ELV_CARREGADOR.id_carregador
INNER JOIN T_ELV_CONECTOR
    ON T_ELV_CONECTOR.id_conector = T_ELV_CARREGADOR_CONECTOR.id_conector
WHERE potencia_kw >= 50
ORDER BY potencia_kw DESC,
         nm_eletroposto;

-- 6. Taxa media de ociosidade por metodo de desbloqueio.
SELECT
    metodo_desbloqueio,
    COUNT(*) AS quantidade_eletropostos,
    ROUND(AVG(taxa_ociosidade), 2) AS taxa_media_ociosidade
FROM T_ELV_ELETROPOSTO
GROUP BY metodo_desbloqueio
ORDER BY taxa_media_ociosidade DESC;

-- 7. Eletropostos com tolerancia de ociosidade de ate dois minutos.
SELECT
    id_eletroposto,
    nm_eletroposto,
    taxa_ociosidade,
    tolerancia_ociosidade
FROM T_ELV_ELETROPOSTO
WHERE tolerancia_ociosidade <= 2
ORDER BY tolerancia_ociosidade,
         taxa_ociosidade DESC;

-- 8. Maior potencia disponivel em cada eletroposto.
SELECT
    T_ELV_ELETROPOSTO.id_eletroposto,
    nm_eletroposto,
    MAX(potencia_kw) AS maior_potencia_kw
FROM T_ELV_ELETROPOSTO
INNER JOIN T_ELV_CARREGADOR
    ON T_ELV_CARREGADOR.id_eletroposto = T_ELV_ELETROPOSTO.id_eletroposto
INNER JOIN T_ELV_CARREGADOR_CONECTOR
    ON T_ELV_CARREGADOR_CONECTOR.id_carregador = T_ELV_CARREGADOR.id_carregador
GROUP BY T_ELV_ELETROPOSTO.id_eletroposto,
         nm_eletroposto
ORDER BY maior_potencia_kw DESC;
