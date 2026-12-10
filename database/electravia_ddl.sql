-- Gerado por Oracle SQL Developer Data Modeler 24.3.1.351.0831
--   em:        2026-12-08 06:49:33 BRT
--   site:      Oracle Database 11g
--   tipo:      Oracle Database 11g



DROP TABLE T_ELV_ASSINATURA CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_CARREGADOR CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_CARREGADOR_CONECTOR CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_CARTAO_CREDITO CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_CARTEIRA CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_CONECTOR CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_ELETROPOSTO CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_ELETROPOSTO_FAVORITO CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_ENDERECO CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_MEIO_PAGAMENTO CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_MOTORISTA CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_MOTORISTA_ENDERECO CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_OPERADOR CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_OPERADOR_ELETROPOSTO CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_PAGAMENTO CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_PAGAMENTO_ITEM CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_PLANO CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_RECARGA CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_RESERVA CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_TRANSACAO_CARTEIRA CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_USUARIO CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_VEICULO CASCADE CONSTRAINTS 
;

DROP TABLE T_ELV_VEICULO_CONECTOR CASCADE CONSTRAINTS 
;

-- predefined type, no DDL - MDSYS.SDO_GEOMETRY

-- predefined type, no DDL - XMLTYPE

CREATE TABLE T_ELV_ASSINATURA 
    ( 
     id_assinatura        NUMBER (7)  NOT NULL , 
     id_plano             NUMBER (7)  NOT NULL , 
     id_usuario           NUMBER (7)  NOT NULL , 
     dt_inicio            DATE  NOT NULL , 
     dt_proxima_renovacao DATE  NOT NULL , 
     dt_cancelamento      DATE , 
     st_assinatura        VARCHAR2 (21)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_ASSINATURA IS 'Representa a contratação de um plano de assinatura por um motorista e controla seu ciclo de vigência, renovação e cancelamento'
;

COMMENT ON COLUMN T_ELV_ASSINATURA.dt_inicio IS 'Data de início da vigência da assinatura' 
;

COMMENT ON COLUMN T_ELV_ASSINATURA.dt_proxima_renovacao IS 'Data prevista para a próxima renovação mensal da assinatura' 
;

COMMENT ON COLUMN T_ELV_ASSINATURA.dt_cancelamento IS 'Data em que o motorista solicitou o cancelamento da assinatura' 
;

COMMENT ON COLUMN T_ELV_ASSINATURA.st_assinatura IS 'Situação atual da assinatura:
ATIVA: a  assinatura está vigente e será renovada automaticamente.
CANCELAMENTO_AGENDADO: o  motorista solicitou o cancelamento, mas ainda está dentro do período já pago.
CANCELADA: chegou a data em que a assinatura deveria ser renovada e ela não foi renovada.' 
;

ALTER TABLE T_ELV_ASSINATURA 
    ADD CONSTRAINT CK_ASSINATURA_ST_ASSINATURA 
    CHECK (st_assinatura IN ('ATIVA','CANCELAMENTO_AGENDADO','CANCELADA'))
;
ALTER TABLE T_ELV_ASSINATURA 
    ADD CONSTRAINT T_ELV_ASSINATURA_PK PRIMARY KEY ( id_assinatura ) ;

CREATE TABLE T_ELV_CARREGADOR 
    ( 
     id_carregador  NUMBER (7)  NOT NULL , 
     id_eletroposto NUMBER (7)  NOT NULL , 
     st_carregador  VARCHAR2 (13)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_CARREGADOR IS 'Representa um equipamento de recarga pertencente a um eletroposto e seu estado operacional'
;

COMMENT ON COLUMN T_ELV_CARREGADOR.st_carregador IS 'Estado operacional do carregador: DISPONIVEL, OCUPADO, RESERVADO ou EM_MANUTENÇÃO' 
;

ALTER TABLE T_ELV_CARREGADOR 
    ADD CONSTRAINT CK_CARREG_ST_CARREGADOR 
    CHECK (st_carregador IN ('DISPONIVEL','OCUPADO','RESERVADO','EM_MANUTENCAO')
)
;
ALTER TABLE T_ELV_CARREGADOR 
    ADD CONSTRAINT T_ELV_CARREGADOR_PK PRIMARY KEY ( id_carregador ) ;

CREATE TABLE T_ELV_CARREGADOR_CONECTOR 
    ( 
     id_carregador         NUMBER (7)  NOT NULL , 
     id_conector           NUMBER (7)  NOT NULL , 
     potencia_kw           NUMBER (5,2)  NOT NULL , 
     quantidade_conectores NUMBER (2)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_CARREGADOR_CONECTOR IS 'Representa a associação entre um carregador e os tipos de conectores disponibilizados por ele'
;

COMMENT ON COLUMN T_ELV_CARREGADOR_CONECTOR.potencia_kw IS 'Potência nominal de carregamento do equipamento, em quilowatts (kW). Ela pode variar conforme a combinação entre o carregador e o conector.' 
;

COMMENT ON COLUMN T_ELV_CARREGADOR_CONECTOR.quantidade_conectores IS 'Representar quantos conectores de um determinado padrão estão associados a cada carregador' 
;

ALTER TABLE T_ELV_CARREGADOR_CONECTOR 
    ADD CONSTRAINT CK_CARREG_POTENCIA_KW 
    CHECK (potencia_kw > 0)
;


ALTER TABLE T_ELV_CARREGADOR_CONECTOR 
    ADD CONSTRAINT CK_CARREG_QTDE_CONECTORES 
    CHECK (quantidade_conectores > 0)
;
ALTER TABLE T_ELV_CARREGADOR_CONECTOR 
    ADD CONSTRAINT T_ELV_CARREGADOR_CONECTOR_PK PRIMARY KEY ( id_carregador, id_conector ) ;

CREATE TABLE T_ELV_CARTAO_CREDITO 
    ( 
     id_meio_pagamento      NUMBER (7)  NOT NULL , 
     nm_titular             VARCHAR2 (70)  NOT NULL , 
     ultimos_quatro_digitos CHAR (4)  NOT NULL , 
     mes_validade           NUMBER (2)  NOT NULL , 
     ano_validade           NUMBER (4)  NOT NULL , 
     bandeira               VARCHAR2 (10)  NOT NULL , 
     padrao                 CHAR (1)  NOT NULL , 
     ativo                  CHAR (1)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_CARTAO_CREDITO IS 'Representa um cartão de crédito cadastrado pelo motorista para utilização em operações financeiras da plataforma'
;

COMMENT ON COLUMN T_ELV_CARTAO_CREDITO.nm_titular IS 'Nome do titular do cartão' 
;

COMMENT ON COLUMN T_ELV_CARTAO_CREDITO.ultimos_quatro_digitos IS 'Últimos quatro dígitos do cartão utilizados para identificação visual' 
;

COMMENT ON COLUMN T_ELV_CARTAO_CREDITO.bandeira IS 'Bandeira do cartão de crédito, como Visa ou Mastercard' 
;

COMMENT ON COLUMN T_ELV_CARTAO_CREDITO.padrao IS 'Indica se um determinado cartão é o meio de pagamento padrão do motorista ao escolher um cartão de crédito. S = Sim. N = Não' 
;

COMMENT ON COLUMN T_ELV_CARTAO_CREDITO.ativo IS 'Indica se o cartão está ativo ou não está ativo para utilização. S = Sim. N = Não' 
;

ALTER TABLE T_ELV_CARTAO_CREDITO 
    ADD CONSTRAINT CK_CARD_CRED_ULT_4_DIGITOS 
    CHECK (REGEXP_LIKE(ultimos_quatro_digitos, '^[0-9]{4}$'))
;


ALTER TABLE T_ELV_CARTAO_CREDITO 
    ADD CONSTRAINT CK_CARD_CRED_PADRAO 
    CHECK (padrao IN ('S', 'N'))
;


ALTER TABLE T_ELV_CARTAO_CREDITO 
    ADD CONSTRAINT CK_CARD_CRED_ATIVO 
    CHECK (ativo IN ('S', 'N'))
;


ALTER TABLE T_ELV_CARTAO_CREDITO 
    ADD CONSTRAINT CK_CARD_CRED_MES_VALIDADE 
    CHECK (mes_validade BETWEEN 1 AND 12)
;
ALTER TABLE T_ELV_CARTAO_CREDITO 
    ADD CONSTRAINT T_ELV_CARTAO_CREDITO_PK PRIMARY KEY ( id_meio_pagamento ) ;

CREATE TABLE T_ELV_CARTEIRA 
    ( 
     id_meio_pagamento NUMBER (7)  NOT NULL , 
     saldo             NUMBER (7,2)  NOT NULL , 
     dt_atualizacao    DATE  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_CARTEIRA IS 'Representa a carteira digital do motorista e o saldo financeiro disponível para utilização na plataforma'
;

COMMENT ON COLUMN T_ELV_CARTEIRA.saldo IS 'Valor monetário disponível na carteira para utilização em pagamentos' 
;

COMMENT ON COLUMN T_ELV_CARTEIRA.dt_atualizacao IS 'Data e hora da última atualização do saldo da carteira' 
;

ALTER TABLE T_ELV_CARTEIRA 
    ADD CONSTRAINT CK_CARTEIRA_SALDO 
    CHECK (saldo >= 0)
;
ALTER TABLE T_ELV_CARTEIRA 
    ADD CONSTRAINT T_ELV_CARTEIRA_PK PRIMARY KEY ( id_meio_pagamento ) ;

CREATE TABLE T_ELV_CONECTOR 
    ( 
     id_conector     NUMBER (7)  NOT NULL , 
     tipo_corrente   CHAR (2)  NOT NULL , 
     padrao_conector VARCHAR2 (7)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_CONECTOR IS 'Representa um padrão de conector utilizado para o carregamento de veículos elétricos'
;

COMMENT ON COLUMN T_ELV_CONECTOR.tipo_corrente IS 'Tipo de alimentação do conector, classificando-o como AC (Alternating Current): corrente alternada ou DC (Direct Current): corrente contínua.' 
;

COMMENT ON COLUMN T_ELV_CONECTOR.padrao_conector IS 'Padrão específico do conector:
AC: TYPE_1, TYPE_2, TYPE_3, GB_T, 
DC: CCS_1, CCS_2, CHAdeMO, GB_T
TESLA
' 
;

ALTER TABLE T_ELV_CONECTOR 
    ADD CONSTRAINT CK_CONECTOR_PADRAO_CONECTOR 
    CHECK (tipo_corrente = 'AC' AND padrao_conector IN ('TYPE_1', 'TYPE_2', 'TYPE_3', 'GB_T', 'TESLA')
    OR
tipo_corrente = 'DC' AND padrao_conector IN ('CCS_1', 'CCS_2', 'CHADEMO', 'GB_T', 'TESLA'))
;


ALTER TABLE T_ELV_CONECTOR 
    ADD CONSTRAINT CK_CONECTOR_TIPO_CORRENTE 
    CHECK (tipo_corrente IN ('AC', 'DC'))
;
ALTER TABLE T_ELV_CONECTOR 
    ADD CONSTRAINT T_ELV_CONECTOR_PK PRIMARY KEY ( id_conector ) ;

CREATE TABLE T_ELV_ELETROPOSTO 
    ( 
     id_eletroposto        NUMBER (7)  NOT NULL , 
     id_endereco           NUMBER (7)  NOT NULL , 
     nm_eletroposto        VARCHAR2 (100)  NOT NULL , 
     metodo_desbloqueio    VARCHAR2 (15)  NOT NULL , 
     taxa_ociosidade       NUMBER (4,2)  NOT NULL , 
     tolerancia_ociosidade NUMBER (2)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_ELETROPOSTO IS 'Representa uma estação de recarga de veículos elétricos e suas características operacionais'
;

COMMENT ON COLUMN T_ELV_ELETROPOSTO.nm_eletroposto IS 'Nome ou identificação do eletroposto' 
;

COMMENT ON COLUMN T_ELV_ELETROPOSTO.metodo_desbloqueio IS 'Método utilizado para desbloquear o carregador do eletroposto. Opções:APLICATIVO, RFID, QR_CODE, PLUG_AND_CHARGE' 
;

COMMENT ON COLUMN T_ELV_ELETROPOSTO.taxa_ociosidade IS 'Valor cobrado por minuto após ultrapassar o período de tolerância de ociosidade' 
;

COMMENT ON COLUMN T_ELV_ELETROPOSTO.tolerancia_ociosidade IS 'Período de tolerância, em minutos, antes do início da cobrança de ociosidade' 
;
CREATE UNIQUE INDEX T_ELV_ELETROPOSTO_IDX ON T_ELV_ELETROPOSTO 
    ( 
     id_endereco ASC 
    ) 
;

ALTER TABLE T_ELV_ELETROPOSTO 
    ADD CONSTRAINT CK_ELETROPOSTO_MET_DESBLOQUEIO 
    CHECK (metodo_desbloqueio IN ('APLICATIVO','RFID','QR_CODE','PLUG_AND_CHARGE'))
;


ALTER TABLE T_ELV_ELETROPOSTO 
    ADD CONSTRAINT CK_CARREG_TAXA_OCIOSIDADE 
    CHECK (taxa_ociosidade BETWEEN 1 AND 10)
;


ALTER TABLE T_ELV_ELETROPOSTO 
    ADD CONSTRAINT CK_CARREG_TOLERA_OCIOSIDADE 
    CHECK (tolerancia_ociosidade BETWEEN 1 AND 5)
;
ALTER TABLE T_ELV_ELETROPOSTO 
    ADD CONSTRAINT T_ELV_ELETROPOSTO_PK PRIMARY KEY ( id_eletroposto ) ;

CREATE TABLE T_ELV_ELETROPOSTO_FAVORITO 
    ( 
     id_favorito    NUMBER (7)  NOT NULL , 
     id_usuario     NUMBER (7)  NOT NULL , 
     id_eletroposto NUMBER (7)  NOT NULL , 
     dt_cadastro    DATE  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_ELETROPOSTO_FAVORITO IS 'Representa o vínculo entre um motorista e um eletroposto marcado como favorito pelo motorista. Um motorista não pode cadastrar o mesmo eletroposto como favorito mais de uma vez.'
;

COMMENT ON COLUMN T_ELV_ELETROPOSTO_FAVORITO.dt_cadastro IS 'Data e hora em que o eletroposto foi adicionado aos favoritos' 
;

ALTER TABLE T_ELV_ELETROPOSTO_FAVORITO 
    ADD CONSTRAINT T_ELV_ELETROPOSTO_FAVORITO_PK PRIMARY KEY ( id_favorito ) ;

ALTER TABLE T_ELV_ELETROPOSTO_FAVORITO 
    ADD CONSTRAINT FAV_UN_USUARIO_ELETROP UNIQUE ( id_usuario , id_eletroposto ) ;

CREATE TABLE T_ELV_ENDERECO 
    ( 
     id_endereco NUMBER (7)  NOT NULL , 
     cep         VARCHAR2 (8)  NOT NULL , 
     logradouro  VARCHAR2 (100)  NOT NULL , 
     numero      VARCHAR2 (10)  NOT NULL , 
     complemento VARCHAR2 (100) , 
     bairro      VARCHAR2 (120)  NOT NULL , 
     cidade      VARCHAR2 (90)  NOT NULL , 
     estado      CHAR (2)  NOT NULL , 
     latitude    NUMBER (9,6)  NOT NULL , 
     longitude   NUMBER (10,6)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_ENDERECO IS 'Representa uma localização física utilizada para identificar endereços de motoristas e eletropostos'
;

COMMENT ON COLUMN T_ELV_ENDERECO.cep IS 'Código de Endereçamento Postal do endereço. Colocado como CHAR pra aceitar zeros à esquerda' 
;

COMMENT ON COLUMN T_ELV_ENDERECO.logradouro IS 'Nome da rua, avenida ou outro logradouro do endereço' 
;

COMMENT ON COLUMN T_ELV_ENDERECO.complemento IS 'Informação complementar para localização do endereço' 
;

COMMENT ON COLUMN T_ELV_ENDERECO.bairro IS 'Bairro ou região onde o endereço está localizado' 
;

COMMENT ON COLUMN T_ELV_ENDERECO.cidade IS 'Cidade onde o endereço está localizado' 
;

COMMENT ON COLUMN T_ELV_ENDERECO.estado IS 'Estado ou unidade federativa onde o endereço está localizado' 
;

COMMENT ON COLUMN T_ELV_ENDERECO.latitude IS 'Coordenada geográfica de latitude do endereço (útil paraAPI Google Maps)' 
;

COMMENT ON COLUMN T_ELV_ENDERECO.longitude IS 'Coordenada geográfica de longittude do endereço (útil para API Google Maps)' 
;

ALTER TABLE T_ELV_ENDERECO 
    ADD CONSTRAINT CK_ENDERECO_CEP 
    CHECK (REGEXP_LIKE(cep, '^[0-9]{8}$'))
;


ALTER TABLE T_ELV_ENDERECO 
    ADD CONSTRAINT CK_ENDERECO_ESTADO 
    CHECK (estado IN ('AC', 'AL', 'AP', 'AM', 'BA', 'CE', 'DF','ES', 'GO', 'MA', 'MT', 'MS', 'MG', 
		'PA','PB', 'PR', 'PE', 'PI', 'RJ', 'RN', 'RS','RO', 'RR', 'SC', 'SP', 'SE','TO'))
;


ALTER TABLE T_ELV_ENDERECO 
    ADD CONSTRAINT CK_ENDERECO_LATITUDE 
    CHECK (latitude BETWEEN -90 AND 90)
;


ALTER TABLE T_ELV_ENDERECO 
    ADD CONSTRAINT CK_ENDERECO_LONGITUDE 
    CHECK (longitude BETWEEN -180 AND 180)
;
ALTER TABLE T_ELV_ENDERECO 
    ADD CONSTRAINT T_ELV_ENDERECO_PK PRIMARY KEY ( id_endereco ) ;

CREATE TABLE T_ELV_MEIO_PAGAMENTO 
    ( 
     id_meio_pagamento   NUMBER (7)  NOT NULL , 
     id_usuario          NUMBER (7)  NOT NULL , 
     tipo_meio_pagamento VARCHAR2 (20)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_MEIO_PAGAMENTO IS 'Um meio de pagamento não pode compor o mesmo pagamento mais de uma vez'
;

ALTER TABLE T_ELV_MEIO_PAGAMENTO 
    ADD CONSTRAINT T_ELV_MEIO_PAGAMENTO_CK_1 
    CHECK (tipo_meio_pagamento IN ('CARTEIRA','CARTAO_CREDITO'))
;
ALTER TABLE T_ELV_MEIO_PAGAMENTO 
    ADD CONSTRAINT T_ELV_MEIO_PAGAMENTO_PK PRIMARY KEY ( id_meio_pagamento ) ;

CREATE TABLE T_ELV_MOTORISTA 
    ( 
     id_usuario NUMBER (7)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_MOTORISTA IS 'Representa o motorista cadastrado na plataforma. Ele é responsável por utilizar veículos, realizar reservas, efetuar recargas, gerenciar seus endereços e meios de pagamento.'
;

ALTER TABLE T_ELV_MOTORISTA 
    ADD CONSTRAINT T_ELV_MOTORISTA_PK PRIMARY KEY ( id_usuario ) ;

CREATE TABLE T_ELV_MOTORISTA_ENDERECO 
    ( 
     id_endereco NUMBER (7)  NOT NULL , 
     id_usuario  NUMBER (7)  NOT NULL , 
     tipo        VARCHAR2 (60)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_MOTORISTA_ENDERECO IS 'Representa a associação entre um motorista e seus endereços, permitindo identificar a finalidade de cada endereço'
;

COMMENT ON COLUMN T_ELV_MOTORISTA_ENDERECO.tipo IS 'Finalidade do endereço para o motorista, como casa, trabalho ou outro' 
;

ALTER TABLE T_ELV_MOTORISTA_ENDERECO 
    ADD CONSTRAINT T_ELV_MOTORISTA_ENDERECO_PK PRIMARY KEY ( id_endereco, id_usuario ) ;

CREATE TABLE T_ELV_OPERADOR 
    ( 
     id_usuario NUMBER (7)  NOT NULL 
    ) 
;

ALTER TABLE T_ELV_OPERADOR 
    ADD CONSTRAINT T_ELV_OPERADOR_PK PRIMARY KEY ( id_usuario ) ;

CREATE TABLE T_ELV_OPERADOR_ELETROPOSTO 
    ( 
     id_usuario     NUMBER (7)  NOT NULL , 
     id_eletroposto NUMBER (7)  NOT NULL 
    ) 
;

ALTER TABLE T_ELV_OPERADOR_ELETROPOSTO 
    ADD CONSTRAINT T_ELV_OPERADOR_ELETROPOSTO_PK PRIMARY KEY ( id_usuario, id_eletroposto ) ;

CREATE TABLE T_ELV_PAGAMENTO 
    ( 
     id_pagamento       NUMBER (7)  NOT NULL , 
     id_recarga         NUMBER (7)  NOT NULL , 
     vl_total_pagamento NUMBER (10,2)  NOT NULL , 
     dt_pagamento       DATE  NOT NULL , 
     st_pagamento       VARCHAR2 (9)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_PAGAMENTO IS 'Representa o pagamento associado a uma recarga e seu estado de processamento'
;

COMMENT ON COLUMN T_ELV_PAGAMENTO.vl_total_pagamento IS 'Valor total que deve ser pago pela recarga' 
;

COMMENT ON COLUMN T_ELV_PAGAMENTO.dt_pagamento IS 'Data e hora de realização do pagamento' 
;

COMMENT ON COLUMN T_ELV_PAGAMENTO.st_pagamento IS 'Estado do pagamento: PENDENTE, APROVADO, RECUSADO, CANCELADO OU ESTORNADO' 
;
CREATE UNIQUE INDEX T_ELV_PAGAMENTO__IDX ON T_ELV_PAGAMENTO 
    ( 
     id_recarga ASC 
    ) 
;

ALTER TABLE T_ELV_PAGAMENTO 
    ADD CONSTRAINT CK_PAG_VL_TOTAL_PAGAMENTO 
    CHECK (vl_total_pagamento > 0)
;


ALTER TABLE T_ELV_PAGAMENTO 
    ADD CONSTRAINT CK_PAG_ST_PAGAMENTO 
    CHECK (st_pagamento IN ('PENDENTE','APROVADO','RECUSADO','CANCELADO','ESTORNADO'))
;
ALTER TABLE T_ELV_PAGAMENTO 
    ADD CONSTRAINT T_ELV_PAGAMENTO_PK PRIMARY KEY ( id_pagamento ) ;

CREATE TABLE T_ELV_PAGAMENTO_ITEM 
    ( 
     id_pagamento_item NUMBER (7)  NOT NULL , 
     id_pagamento      NUMBER (7)  NOT NULL , 
     id_meio_pagamento NUMBER (7)  NOT NULL , 
     valor             NUMBER (10,2)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_PAGAMENTO_ITEM IS 'Representa cada parte de um pagamento e identifica o meio utilizado para compor o valor total, permitindo pagamentos com saldo, cartão ou combinação dos dois'
;

COMMENT ON COLUMN T_ELV_PAGAMENTO_ITEM.valor IS 'Valor financeiro correspondente ao item do pagamento' 
;

ALTER TABLE T_ELV_PAGAMENTO_ITEM 
    ADD CONSTRAINT CK_PAGAMENTO_ITEM_VALOR 
    CHECK (valor > 0)
;
ALTER TABLE T_ELV_PAGAMENTO_ITEM 
    ADD CONSTRAINT T_ELV_PAGAMENTO_ITEM_PK PRIMARY KEY ( id_pagamento_item ) ;

CREATE TABLE T_ELV_PLANO 
    ( 
     id_plano                 NUMBER (7)  NOT NULL , 
     nm_plano                 VARCHAR2 (25)  NOT NULL , 
     descricao                VARCHAR2 (150)  NOT NULL , 
     vl_mensal                NUMBER (4,2)  NOT NULL , 
     desconto_tarifa_energia  NUMBER (4,2)  NOT NULL , 
     desconto_baixa_demanda   NUMBER (4,2)  NOT NULL , 
     prioridade_reserva       CHAR (3)  NOT NULL , 
     tempo_reserva_estendida  NUMBER (2)  NOT NULL , 
     desconto_taxa_ociosidade NUMBER (4,2)  NOT NULL , 
     tolerancia_ociosidade    NUMBER (2)  NOT NULL , 
     st_plano                 VARCHAR2 (7)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_PLANO IS 'Define os planos de assinatura oferecidos pela ElectraViva e os benefícios concedidos aos motoristas assinantes'
;

COMMENT ON COLUMN T_ELV_PLANO.nm_plano IS 'Nome do plano de assinatura' 
;

COMMENT ON COLUMN T_ELV_PLANO.descricao IS 'Descrição das características e benefícios oferecidos pelo plano' 
;

COMMENT ON COLUMN T_ELV_PLANO.vl_mensal IS 'Valor cobrado mensalmente pela assinatura do plano' 
;

COMMENT ON COLUMN T_ELV_PLANO.desconto_tarifa_energia IS 'Percentual de desconto aplicado sobre o valor total da tarifa de energia para assinantes do plano' 
;

COMMENT ON COLUMN T_ELV_PLANO.desconto_baixa_demanda IS 'Percentual de desconto adicional aplicado às recargas realizadas em horários de menor demanda' 
;

COMMENT ON COLUMN T_ELV_PLANO.prioridade_reserva IS 'Nível de prioridade concedido ao assinante na disputa pela reserva de carregadores. Opções: SIM ou NÃO' 
;

COMMENT ON COLUMN T_ELV_PLANO.tempo_reserva_estendida IS 'Tempo adicional de reserva concedido ao assinante em relação ao período padrão. Medido em minutos' 
;

COMMENT ON COLUMN T_ELV_PLANO.desconto_taxa_ociosidade IS 'Percentual de redução aplicado à taxa de ociosidade para assinantes do plano' 
;

COMMENT ON COLUMN T_ELV_PLANO.tolerancia_ociosidade IS 'Tempo de tolerância de ociosidade concedido pelo plano antes da aplicação da cobrança. Medida em minutos' 
;

COMMENT ON COLUMN T_ELV_PLANO.st_plano IS 'Situação atual do plano, indicando se está disponível para contratação. Opções:
ATIVO: O plano pode ser contratado.
INATIVO: O plano não pode receber novas assinaturas, mas continua existindo para preservar o histórico das assinaturas que o utilizaram' 
;

ALTER TABLE T_ELV_PLANO 
    ADD CONSTRAINT CK_PLAN_VALOR_MENSAL 
    CHECK (vl_mensal >= 0)
;


ALTER TABLE T_ELV_PLANO 
    ADD CONSTRAINT CK_PLAN_PRIORIDADE_RESERVA 
    CHECK (prioridade_reserva IN ('SIM','NAO'))
;


ALTER TABLE T_ELV_PLANO 
    ADD CONSTRAINT CK_PLAN_ST_PLANO 
    CHECK (st_plano IN ('ATIVO','INATIVO'))
;


ALTER TABLE T_ELV_PLANO 
    ADD CONSTRAINT CK_PLAN_DESC_TARIFA_ENERGIA 
    CHECK (desconto_tarifa_energia BETWEEN 0 AND 50)
;


ALTER TABLE T_ELV_PLANO 
    ADD CONSTRAINT CK_PLAN_DESC_BAIXA_DEMANDA 
    CHECK (desconto_baixa_demanda BETWEEN 0 AND 35
)
;


ALTER TABLE T_ELV_PLANO 
    ADD CONSTRAINT CK_PLAN_TEMP_RESERVA_ESTENDIDA 
    CHECK (tempo_reserva_estendida BETWEEN 0 AND 15)
;


ALTER TABLE T_ELV_PLANO 
    ADD CONSTRAINT CK_PLAN_TAXA_OCIOSIDADE 
    CHECK (desconto_taxa_ociosidade BETWEEN 0 AND 100)
;


ALTER TABLE T_ELV_PLANO 
    ADD CONSTRAINT CK_PLAN_TOLERANCIA_OCIOSIDADE 
    CHECK (tolerancia_ociosidade >= 5)
;
ALTER TABLE T_ELV_PLANO 
    ADD CONSTRAINT T_ELV_PLANO_PK PRIMARY KEY ( id_plano ) ;

CREATE TABLE T_ELV_RECARGA 
    ( 
     id_recarga            NUMBER (7)  NOT NULL , 
     id_veiculo            NUMBER (7)  NOT NULL , 
     id_carregador         NUMBER (7)  NOT NULL , 
     id_conector           NUMBER (7)  NOT NULL , 
     inicio_recarga        DATE  NOT NULL , 
     fim_recarga           DATE , 
     energia_consumida_kwh NUMBER (10,2)  NOT NULL , 
     custo                 NUMBER (10,2)  NOT NULL , 
     st_recarga            VARCHAR2 (12)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_RECARGA IS 'Representa uma sessão de carregamento realizada por um veículo em um carregador e conector específicos'
;

COMMENT ON COLUMN T_ELV_RECARGA.inicio_recarga IS 'Data e hora de início da sessão de recarga' 
;

COMMENT ON COLUMN T_ELV_RECARGA.fim_recarga IS 'Data e hora de término da sessão de recarga' 
;

COMMENT ON COLUMN T_ELV_RECARGA.energia_consumida_kwh IS 'Quantidade de energia fornecida ao veículo durante a recarga, em quilowatt-hora (kWh)' 
;

COMMENT ON COLUMN T_ELV_RECARGA.custo IS 'Valor monetário total cobrado pela sessão de recarga' 
;

COMMENT ON COLUMN T_ELV_RECARGA.st_recarga IS 'Estado da sessão de recarga: AGENDADA, EM_ANDAMENTO, CONCLUIDA ou CANCELADA' 
;

ALTER TABLE T_ELV_RECARGA 
    ADD CONSTRAINT CK_RECARGA_FIM_RECARGA 
    CHECK (fim_recarga IS NULL OR fim_recarga > inicio_recarga)
;


ALTER TABLE T_ELV_RECARGA 
    ADD CONSTRAINT CK_RECARGA_ENERG_CONSUMIDA_KWH 
    CHECK (energia_consumida_kwh >= 0)
;


ALTER TABLE T_ELV_RECARGA 
    ADD CONSTRAINT CK_RECARGA_CUSTO 
    CHECK (custo >= 0)
;


ALTER TABLE T_ELV_RECARGA 
    ADD CONSTRAINT CK_RECARGA_ST_RECARGA 
    CHECK (st_recarga IN ('AGENDADA','EM_ANDAMENTO','CONCLUIDA','CANCELADA'))
;
ALTER TABLE T_ELV_RECARGA 
    ADD CONSTRAINT T_ELV_RECARGA_PK PRIMARY KEY ( id_recarga ) ;

CREATE TABLE T_ELV_RESERVA 
    ( 
     id_reserva                    NUMBER (7)  NOT NULL , 
     id_veiculo                    NUMBER (7) , 
     id_conector                   NUMBER (7)  NOT NULL , 
     id_carregador                 NUMBER (7)  NOT NULL , 
     inicio_reserva                DATE  NOT NULL , 
     fim_reserva                   DATE  NOT NULL , 
     st_reserva                    VARCHAR2 (9)  NOT NULL , 
     tolerancia_tempo_cancelamento NUMBER (2)  NOT NULL , 
     taxa_cancelamento             NUMBER (5,2)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_RESERVA IS 'Representa a reserva de um carregador específico para um veículo durante determinado intervalo de tempo'
;

COMMENT ON COLUMN T_ELV_RESERVA.inicio_reserva IS 'Data e hora de início da reserva' 
;

COMMENT ON COLUMN T_ELV_RESERVA.fim_reserva IS 'Data e hora de término da reserva' 
;

COMMENT ON COLUMN T_ELV_RESERVA.st_reserva IS 'Estado da reserva: ATIVA, CONCLUIDA, CANCELADA ou EXPIRADA' 
;

COMMENT ON COLUMN T_ELV_RESERVA.tolerancia_tempo_cancelamento IS 'Tempo, em minutos, de tolerância para cancelar a reserva sem pagar taxa monetária' 
;

COMMENT ON COLUMN T_ELV_RESERVA.taxa_cancelamento IS 'Taxa monetária aplicada ao cancelar a reserva após ultrapassar o tempo de  tolerancia para o cancelamento' 
;

ALTER TABLE T_ELV_RESERVA 
    ADD CONSTRAINT CK_RESERV_FIM_RESERVA 
    CHECK (fim_reserva > inicio_reserva)
;


ALTER TABLE T_ELV_RESERVA 
    ADD CONSTRAINT CK_RESERV_ST_RESERVA 
    CHECK (st_reserva IN ('ATIVA','CONCLUIDA','CANCELADA','EXPIRADA'))
;


ALTER TABLE T_ELV_RESERVA 
    ADD CONSTRAINT CK_RESERV_TOLERANCIA_TP_CANCEL 
    CHECK (tolerancia_tempo_cancelamento BETWEEN 0 AND 5)
;


ALTER TABLE T_ELV_RESERVA 
    ADD CONSTRAINT CK_RESERV_TAXA_CANCEL 
    CHECK (taxa_cancelamento > 0)
;
ALTER TABLE T_ELV_RESERVA 
    ADD CONSTRAINT T_ELV_RESERVA_PK PRIMARY KEY ( id_reserva ) ;

CREATE TABLE T_ELV_TRANSACAO_CARTEIRA 
    ( 
     id_transacao_carteira NUMBER (7)  NOT NULL , 
     id_meio_pagamento     NUMBER (7)  NOT NULL , 
     tipo_transacao        VARCHAR2 (9)  NOT NULL , 
     metodo_transacao      VARCHAR2 (17) , 
     vl_transacao          NUMBER (10,2)  NOT NULL , 
     dt_transacao          DATE  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_TRANSACAO_CARTEIRA IS 'Representa uma movimentação financeira realizada sobre o saldo da carteira do motorista.'
;

COMMENT ON COLUMN T_ELV_TRANSACAO_CARTEIRA.tipo_transacao IS 'Tipo da movimentação financeira realizada na carteira: deposito, pagamento ou estorno' 
;

COMMENT ON COLUMN T_ELV_TRANSACAO_CARTEIRA.metodo_transacao IS 'Meio utilizado para realizar o depósito de valores na carteira: PIX ou cartão de crédito. metodo_transacao deve ser informado somente quando tipo_transacao = DEPOSITO.
Para os demais tipos de transação, o atributo deve permanecer nulo. Logo é atributo opcional.' 
;

COMMENT ON COLUMN T_ELV_TRANSACAO_CARTEIRA.vl_transacao IS 'Valor monetário da movimentação financeira realizada na carteira' 
;

COMMENT ON COLUMN T_ELV_TRANSACAO_CARTEIRA.dt_transacao IS 'Data e hora em que a movimentação financeira foi realizada na carteira' 
;

ALTER TABLE T_ELV_TRANSACAO_CARTEIRA 
    ADD CONSTRAINT CK_T_CARTEIRA_TIPO_TRANSACAO 
    CHECK (tipo_transacao IN ('DEPOSITO','PAGAMENTO','ESTORNO'))
;


ALTER TABLE T_ELV_TRANSACAO_CARTEIRA 
    ADD CONSTRAINT CK_T_CARTEIRA_METODO_TRANSACAO 
    CHECK ((
    (tipo_transacao = 'DEPOSITO'
     AND metodo_transacao IN ('PIX', 'CARTAO_CREDITO'))
    OR
    (tipo_transacao IN ('PAGAMENTO', 'ESTORNO')
     AND metodo_transacao IS NULL)
))
;


ALTER TABLE T_ELV_TRANSACAO_CARTEIRA 
    ADD CONSTRAINT CK_T_CARTEIRA_VL_TRANSACAO 
    CHECK (vl_transacao > 0)
;
ALTER TABLE T_ELV_TRANSACAO_CARTEIRA 
    ADD CONSTRAINT T_ELV_TRANSACAO_CARTEIRA_PK PRIMARY KEY ( id_transacao_carteira ) ;

CREATE TABLE T_ELV_USUARIO 
    ( 
     id_usuario     NUMBER (7)  NOT NULL , 
     ativo          CHAR (3) , 
     nm_usuario     VARCHAR2 (33)  NOT NULL , 
     email          VARCHAR2 (254)  NOT NULL , 
     senha          VARCHAR2 (255)  NOT NULL , 
     telefone       VARCHAR2 (11)  NOT NULL , 
     dt_cadastro    DATE  NOT NULL , 
     dt_atualizacao DATE  NOT NULL , 
     foto           BLOB , 
     cpf            VARCHAR2 (11)  NOT NULL 
    ) 
;

COMMENT ON COLUMN T_ELV_USUARIO.senha IS '255 é o padrão da indústria para armazenar hash de senha' 
;

COMMENT ON COLUMN T_ELV_USUARIO.telefone IS 'telefone com DDD' 
;

ALTER TABLE T_ELV_USUARIO 
    ADD CONSTRAINT CK_USUARIO_EMAIL 
    CHECK (REGEXP_LIKE(email, '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'))
;


ALTER TABLE T_ELV_USUARIO 
    ADD CONSTRAINT CK_USUARIO_TELEFONE 
    CHECK (REGEXP_LIKE(telefone, '^[0-9]{10,11}$'))
;


ALTER TABLE T_ELV_USUARIO 
    ADD CONSTRAINT CK_USUARIO_CPF 
    CHECK (REGEXP_LIKE(cpf, '^[0-9]{11}$'))
;


ALTER TABLE T_ELV_USUARIO 
    ADD CONSTRAINT CK_USUARIO_ATIVO 
    CHECK (ativo IN ('SIM','NAO'))
;
ALTER TABLE T_ELV_USUARIO 
    ADD CONSTRAINT T_ELV_USUARIO_PK PRIMARY KEY ( id_usuario ) ;

ALTER TABLE T_ELV_USUARIO 
    ADD CONSTRAINT USUARIO_UN_EMAIL UNIQUE ( email ) ;

ALTER TABLE T_ELV_USUARIO 
    ADD CONSTRAINT USUARIO_UN_CPF UNIQUE ( cpf ) ;

CREATE TABLE T_ELV_VEICULO 
    ( 
     id_veiculo             NUMBER (7)  NOT NULL , 
     id_usuario             NUMBER (7)  NOT NULL , 
     marca                  VARCHAR2 (30)  NOT NULL , 
     modelo                 VARCHAR2 (30)  NOT NULL , 
     versao                 VARCHAR2 (30)  NOT NULL , 
     tipo_veiculo           VARCHAR2 (9)  NOT NULL , 
     capacidade_bateria_kwh NUMBER (4,1)  NOT NULL , 
     autonomia_km           NUMBER (5)  NOT NULL , 
     placa                  CHAR (7) , 
     cor                    VARCHAR2 (20) 
    ) 
;

COMMENT ON TABLE T_ELV_VEICULO IS 'Representa um veículo elétrico cadastrado pelo motorista e suas características relevantes para autonomia e carregamento'
;

COMMENT ON COLUMN T_ELV_VEICULO.marca IS 'Marca do veículo' 
;

COMMENT ON COLUMN T_ELV_VEICULO.modelo IS 'Modelo comercial do veículo' 
;

COMMENT ON COLUMN T_ELV_VEICULO.versao IS 'Versão ou configuração específica do modelo do veículo' 
;

COMMENT ON COLUMN T_ELV_VEICULO.tipo_veiculo IS 'Tipo de veículo elétrico: CARRO, MOTO, SCOOTER, ONIBUS, PATINETE, CAMINHAO ou BICICLETA' 
;

COMMENT ON COLUMN T_ELV_VEICULO.capacidade_bateria_kwh IS 'Capacidade nominal da bateria do veículo, em quilowatt-hora (kWh)' 
;

COMMENT ON COLUMN T_ELV_VEICULO.autonomia_km IS 'Distância estimada que o veículo pode percorrer com uma carga completa, em quilômetros' 
;

COMMENT ON COLUMN T_ELV_VEICULO.placa IS 'Placa de identificação do veículo' 
;

COMMENT ON COLUMN T_ELV_VEICULO.cor IS 'Cor predominante do veículo' 
;

ALTER TABLE T_ELV_VEICULO 
    ADD CONSTRAINT CK_VEICULO_TIPO_VEICULO 
    CHECK (tipo_veiculo IN ('CARRO','MOTO','SCOOTER','ONIBUS','PATINETE','CAMINHAO','BICICLETA'))
;


ALTER TABLE T_ELV_VEICULO 
    ADD CONSTRAINT CK_VEICULO_CAP_BATERIA_KWH 
    CHECK (capacidade_bateria_kwh > 0)
;


ALTER TABLE T_ELV_VEICULO 
    ADD CONSTRAINT CK_VEICULO_AUTONOMIA_KM 
    CHECK (autonomia_km > 0)
;


ALTER TABLE T_ELV_VEICULO 
    ADD CONSTRAINT CK_VEICULO_PLACA 
    CHECK (REGEXP_LIKE(placa,'^[A-Z]{3}[0-9][A-Z0-9][0-9]{2}$'))
;
ALTER TABLE T_ELV_VEICULO 
    ADD CONSTRAINT T_ELV_VEICULO_PK PRIMARY KEY ( id_veiculo ) ;

CREATE TABLE T_ELV_VEICULO_CONECTOR 
    ( 
     id_veiculo         NUMBER (7)  NOT NULL , 
     id_conector        NUMBER (7)  NOT NULL , 
     potencia_maxima_kw NUMBER (4,1)  NOT NULL 
    ) 
;

COMMENT ON TABLE T_ELV_VEICULO_CONECTOR IS 'Representa a compatibilidade entre um veículo e um tipo de conector, incluindo a potência máxima suportada pelo veículo nessa conexão'
;

ALTER TABLE T_ELV_VEICULO_CONECTOR 
    ADD CONSTRAINT CK_VEIC_CONEC_POT_MAX_KW 
    CHECK (potencia_maxima_kw > 0)
;
ALTER TABLE T_ELV_VEICULO_CONECTOR 
    ADD CONSTRAINT T_ELV_VEICULO_CONECTOR_PK PRIMARY KEY ( id_veiculo, id_conector ) ;

ALTER TABLE T_ELV_CARREGADOR_CONECTOR 
    ADD CONSTRAINT FK_CARREGADOR FOREIGN KEY 
    ( 
     id_carregador
    ) 
    REFERENCES T_ELV_CARREGADOR 
    ( 
     id_carregador
    ) 
;

ALTER TABLE T_ELV_RESERVA 
    ADD CONSTRAINT FK_CARREGADOR_CONECTOR FOREIGN KEY 
    ( 
     id_carregador,
     id_conector
    ) 
    REFERENCES T_ELV_CARREGADOR_CONECTOR 
    ( 
     id_carregador,
     id_conector
    ) 
;

ALTER TABLE T_ELV_RECARGA 
    ADD CONSTRAINT FK_CARREGADOR_CONECTOR_RECARGA FOREIGN KEY 
    ( 
     id_carregador,
     id_conector
    ) 
    REFERENCES T_ELV_CARREGADOR_CONECTOR 
    ( 
     id_carregador,
     id_conector
    ) 
;

ALTER TABLE T_ELV_TRANSACAO_CARTEIRA 
    ADD CONSTRAINT FK_CARTEIRA FOREIGN KEY 
    ( 
     id_meio_pagamento
    ) 
    REFERENCES T_ELV_CARTEIRA 
    ( 
     id_meio_pagamento
    ) 
;

ALTER TABLE T_ELV_CARREGADOR_CONECTOR 
    ADD CONSTRAINT FK_CONECTOR FOREIGN KEY 
    ( 
     id_conector
    ) 
    REFERENCES T_ELV_CONECTOR 
    ( 
     id_conector
    ) 
;

ALTER TABLE T_ELV_VEICULO_CONECTOR 
    ADD CONSTRAINT FK_CONECTOR_VEICULO FOREIGN KEY 
    ( 
     id_conector
    ) 
    REFERENCES T_ELV_CONECTOR 
    ( 
     id_conector
    ) 
;

ALTER TABLE T_ELV_OPERADOR_ELETROPOSTO 
    ADD CONSTRAINT FK_ELETROPOSTO FOREIGN KEY 
    ( 
     id_eletroposto
    ) 
    REFERENCES T_ELV_ELETROPOSTO 
    ( 
     id_eletroposto
    ) 
;

ALTER TABLE T_ELV_CARREGADOR 
    ADD CONSTRAINT FK_ELETROPOSTO_CARREGADOR FOREIGN KEY 
    ( 
     id_eletroposto
    ) 
    REFERENCES T_ELV_ELETROPOSTO 
    ( 
     id_eletroposto
    ) 
;

ALTER TABLE T_ELV_ELETROPOSTO_FAVORITO 
    ADD CONSTRAINT FK_ELETROPOSTO_FAVORITO FOREIGN KEY 
    ( 
     id_eletroposto
    ) 
    REFERENCES T_ELV_ELETROPOSTO 
    ( 
     id_eletroposto
    ) 
;

ALTER TABLE T_ELV_MOTORISTA_ENDERECO 
    ADD CONSTRAINT FK_ENDERECO FOREIGN KEY 
    ( 
     id_endereco
    ) 
    REFERENCES T_ELV_ENDERECO 
    ( 
     id_endereco
    ) 
;

ALTER TABLE T_ELV_ELETROPOSTO 
    ADD CONSTRAINT FK_ENDERECO_ELETROPOSTO FOREIGN KEY 
    ( 
     id_endereco
    ) 
    REFERENCES T_ELV_ENDERECO 
    ( 
     id_endereco
    ) 
;

ALTER TABLE T_ELV_PAGAMENTO_ITEM 
    ADD CONSTRAINT FK_MEIO_PAGAMENTO FOREIGN KEY 
    ( 
     id_meio_pagamento
    ) 
    REFERENCES T_ELV_MEIO_PAGAMENTO 
    ( 
     id_meio_pagamento
    ) 
;

ALTER TABLE T_ELV_CARTAO_CREDITO 
    ADD CONSTRAINT FK_MEIO_PAGAMENTO_CARD_CRED FOREIGN KEY 
    ( 
     id_meio_pagamento
    ) 
    REFERENCES T_ELV_MEIO_PAGAMENTO 
    ( 
     id_meio_pagamento
    ) 
;

ALTER TABLE T_ELV_CARTEIRA 
    ADD CONSTRAINT FK_MEIO_PAGAMENTO_CARTEIRA FOREIGN KEY 
    ( 
     id_meio_pagamento
    ) 
    REFERENCES T_ELV_MEIO_PAGAMENTO 
    ( 
     id_meio_pagamento
    ) 
;

ALTER TABLE T_ELV_MOTORISTA_ENDERECO 
    ADD CONSTRAINT FK_MOTORISTA FOREIGN KEY 
    ( 
     id_usuario
    ) 
    REFERENCES T_ELV_MOTORISTA 
    ( 
     id_usuario
    ) 
;

ALTER TABLE T_ELV_ASSINATURA 
    ADD CONSTRAINT FK_MOTORISTA_ASSINATURA FOREIGN KEY 
    ( 
     id_usuario
    ) 
    REFERENCES T_ELV_MOTORISTA 
    ( 
     id_usuario
    ) 
;

ALTER TABLE T_ELV_ELETROPOSTO_FAVORITO 
    ADD CONSTRAINT FK_MOTORISTA_FAVORITA FOREIGN KEY 
    ( 
     id_usuario
    ) 
    REFERENCES T_ELV_MOTORISTA 
    ( 
     id_usuario
    ) 
;

ALTER TABLE T_ELV_MEIO_PAGAMENTO 
    ADD CONSTRAINT FK_MOTORISTA_MEIO_PAGAMENTO FOREIGN KEY 
    ( 
     id_usuario
    ) 
    REFERENCES T_ELV_MOTORISTA 
    ( 
     id_usuario
    ) 
;

ALTER TABLE T_ELV_VEICULO 
    ADD CONSTRAINT FK_MOTORISTA_VEICULO FOREIGN KEY 
    ( 
     id_usuario
    ) 
    REFERENCES T_ELV_MOTORISTA 
    ( 
     id_usuario
    ) 
;

ALTER TABLE T_ELV_OPERADOR_ELETROPOSTO 
    ADD CONSTRAINT FK_OPERADOR FOREIGN KEY 
    ( 
     id_usuario
    ) 
    REFERENCES T_ELV_OPERADOR 
    ( 
     id_usuario
    ) 
;

ALTER TABLE T_ELV_PAGAMENTO_ITEM 
    ADD CONSTRAINT FK_PAGAMENTO FOREIGN KEY 
    ( 
     id_pagamento
    ) 
    REFERENCES T_ELV_PAGAMENTO 
    ( 
     id_pagamento
    ) 
;

ALTER TABLE T_ELV_ASSINATURA 
    ADD CONSTRAINT FK_PLANO FOREIGN KEY 
    ( 
     id_plano
    ) 
    REFERENCES T_ELV_PLANO 
    ( 
     id_plano
    ) 
;

ALTER TABLE T_ELV_PAGAMENTO 
    ADD CONSTRAINT FK_RECARGA FOREIGN KEY 
    ( 
     id_recarga
    ) 
    REFERENCES T_ELV_RECARGA 
    ( 
     id_recarga
    ) 
;

ALTER TABLE T_ELV_MOTORISTA 
    ADD CONSTRAINT FK_USUARIO_MOTORISTA FOREIGN KEY 
    ( 
     id_usuario
    ) 
    REFERENCES T_ELV_USUARIO 
    ( 
     id_usuario
    ) 
;

ALTER TABLE T_ELV_OPERADOR 
    ADD CONSTRAINT FK_USUARIO_OPERADOR FOREIGN KEY 
    ( 
     id_usuario
    ) 
    REFERENCES T_ELV_USUARIO 
    ( 
     id_usuario
    ) 
;

ALTER TABLE T_ELV_VEICULO_CONECTOR 
    ADD CONSTRAINT FK_VEICULO FOREIGN KEY 
    ( 
     id_veiculo
    ) 
    REFERENCES T_ELV_VEICULO 
    ( 
     id_veiculo
    ) 
;

ALTER TABLE T_ELV_RECARGA 
    ADD CONSTRAINT FK_VEICULO_RECARGA FOREIGN KEY 
    ( 
     id_veiculo
    ) 
    REFERENCES T_ELV_VEICULO 
    ( 
     id_veiculo
    ) 
;

ALTER TABLE T_ELV_RESERVA 
    ADD CONSTRAINT FK_VEICULO_RESERVA FOREIGN KEY 
    ( 
     id_veiculo
    ) 
    REFERENCES T_ELV_VEICULO 
    ( 
     id_veiculo
    ) 
;

CREATE OR REPLACE TRIGGER ARC_Arc_5_T_ELV_CARTEIRA 
BEFORE INSERT OR UPDATE OF id_meio_pagamento 
ON T_ELV_CARTEIRA 
FOR EACH ROW 
DECLARE 
    d VARCHAR2 (20); 
BEGIN 
    SELECT A.tipo_meio_pagamento INTO d 
    FROM T_ELV_MEIO_PAGAMENTO A 
    WHERE A.id_meio_pagamento = :new.id_meio_pagamento; 
    IF (d IS NULL OR d <> 'CARTEIRA') THEN 
        raise_application_error(-20223,'FK FK_MEIO_PAGAMENTO_CARTEIRA in Table T_ELV_CARTEIRA violates Arc constraint on Table T_ELV_MEIO_PAGAMENTO - discriminator column tipo_meio_pagamento doesn''t have value ''CARTEIRA'''); 
    END IF; 
    EXCEPTION 
    WHEN NO_DATA_FOUND THEN 
        NULL; 
    WHEN OTHERS THEN 
        RAISE; 
END; 
/

CREATE OR REPLACE TRIGGER ARC_Arc_5_T_ELV_CARTAO_CREDITO 
BEFORE INSERT OR UPDATE OF id_meio_pagamento 
ON T_ELV_CARTAO_CREDITO 
FOR EACH ROW 
DECLARE 
    d VARCHAR2 (20); 
BEGIN 
    SELECT A.tipo_meio_pagamento INTO d 
    FROM T_ELV_MEIO_PAGAMENTO A 
    WHERE A.id_meio_pagamento = :new.id_meio_pagamento; 
    IF (d IS NULL OR d <> 'CARTAO_CREDITO') THEN 
        raise_application_error(-20223,'FK FK_MEIO_PAGAMENTO_CARD_CRED in Table T_ELV_CARTAO_CREDITO violates Arc constraint on Table T_ELV_MEIO_PAGAMENTO - discriminator column tipo_meio_pagamento doesn''t have value ''CARTAO_CREDITO'''); 
    END IF; 
    EXCEPTION 
    WHEN NO_DATA_FOUND THEN 
        NULL; 
    WHEN OTHERS THEN 
        RAISE; 
END; 
/



-- Relatório do Resumo do Oracle SQL Developer Data Modeler: 
-- 
-- CREATE TABLE                            23
-- CREATE INDEX                             2
-- ALTER TABLE                            104
-- CREATE VIEW                              0
-- ALTER VIEW                               0
-- CREATE PACKAGE                           0
-- CREATE PACKAGE BODY                      0
-- CREATE PROCEDURE                         0
-- CREATE FUNCTION                          0
-- CREATE TRIGGER                           2
-- ALTER TRIGGER                            0
-- CREATE COLLECTION TYPE                   0
-- CREATE STRUCTURED TYPE                   0
-- CREATE STRUCTURED TYPE BODY              0
-- CREATE CLUSTER                           0
-- CREATE CONTEXT                           0
-- CREATE DATABASE                          0
-- CREATE DIMENSION                         0
-- CREATE DIRECTORY                         0
-- CREATE DISK GROUP                        0
-- CREATE ROLE                              0
-- CREATE ROLLBACK SEGMENT                  0
-- CREATE SEQUENCE                          0
-- CREATE MATERIALIZED VIEW                 0
-- CREATE MATERIALIZED VIEW LOG             0
-- CREATE SYNONYM                           0
-- CREATE TABLESPACE                        0
-- CREATE USER                              0
-- 
-- DROP TABLESPACE                          0
-- DROP DATABASE                            0
-- 
-- REDACTION POLICY                         0
-- 
-- ORDS DROP SCHEMA                         0
-- ORDS ENABLE SCHEMA                       0
-- ORDS ENABLE OBJECT                       0
-- 
-- ERRORS                                   0
-- WARNINGS                                 0
