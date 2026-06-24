--PARA AS TRIGGERS--

SET SERVEROUTPUT ON

--Ativa a trigger REGISTRA_HISTORICO_LOTE--
SELECT * FROM producao_lote;

--Ativa a trigger FORMATA_CPF e NOME_MAISCULOS--
SELECT cpf_pessoa, nome_completo FROM pessoa WHERE id_familia = 1 AND cpf_pessoa LIKE '222%';

--Ativa a trigger STATUS_PRODUTOR--
UPDATE pessoa 
SET eh_produtor = 0 
WHERE id_pessoa = 1;