--PARA AS PROCEDURES--

SET SERVEROUTPUT ON

--Ativa a procedure CRIAR_PRODUTO--
EXECUTE criar_produto('Tomate Cereja');
SELECT * FROM produto;

--Ativa a procedure COMECAR_LOTE e a trigger REGISTRA_HISTORICO_LOTE--
EXECUTE comecar_lote(2,2,150);
SELECT * FROM lote WHERE id_familia = 2 AND id_produto = 2 AND producao = 'Ativo';

--Ativa a procedure FINALIZAR_LOTE--
EXECUTE finalizar_lote(1);
SELECT id_lote, producao, fim_lote FROM lote WHERE id_lote = 1;

--Ativa a procedure ADD_PESSOA, a trigger FORMATA_CPF e NOME_MAIUSCULO--
EXECUTE add_pessoa('22233344455','flavio messias grigorio',1,1);

--Ativa a procedure EXCLUIR_PRODUTO--
EXECUTE excluir_produto(3);