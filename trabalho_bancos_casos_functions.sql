--PARA AS FUNCTIONS--

SET SERVEROUTPUT ON

--Atova a função QTD_PESSOAS_FAMILIA--
SELECT qtd_pessoas_familia(1) AS moradores_familia_1 FROM dual;

--Ativa a função QTD_LOTES_ATIVOS_FAMILIA--
SELECT qtd_lotes_ativos_familia(2) AS lotes_ativos_familia_2 FROM dual;

--Ativa a função QTD_PESSOAS_AGROVILA__
SELECT qtd_pessoas_agrovila(1) AS total_pessoas_agrovila_1 FROM dual;

--Ativa a função DIAS_DURACAO_LOTE--
SELECT dias_duracao_lote(2) AS dias_ciclo_lote_2 FROM dual;