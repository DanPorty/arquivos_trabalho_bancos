INSERT INTO ASSENTAMENTO (nome_assent, cidade_assent, localizacao_assent)
VALUES ('Reunidas','Promissão','16370-000');

INSERT INTO AGROVILA (id_assent, nome_agro, localizacao_agro)
VALUES (1,'São Pedro','Norte da Cidade');

INSERT INTO FAMILIA (id_agro, nome_familia)
VALUES (1,'Messias');
INSERT INTO FAMILIA (id_agro, nome_familia)
VALUES (1,'Monguini');

INSERT INTO PESSOA (id_familia, cpf_pessoa, nome_completo, eh_produtor)
VALUES (1, '12345678900', 'Bruno Messias de Souza Lara', 1);
INSERT INTO PESSOA (id_familia, cpf_pessoa, nome_completo, eh_produtor)
VALUES (1, '78945612355', 'Thayna Francisco Messias', 0);
INSERT INTO PESSOA (id_familia, cpf_pessoa, nome_completo, eh_produtor)
VALUES (2, '45612389715', 'Julia Monguini Ribeiro', 1);
INSERT INTO PESSOA (id_familia, cpf_pessoa, nome_completo, eh_produtor)
VALUES (2, '98756236888', 'Pedro Monguini Lehahead', 0);

INSERT INTO PRODUTO (nome_produto)
VALUES ('Alface Crespa');
INSERT INTO PRODUTO (nome_produto)
VALUES ('Cenoura');
INSERT INTO PRODUTO (nome_produto)
VALUES ('Milho Verde');

INSERT INTO LOTE (id_familia, id_produto, producao, tamanho_lote, inicio_lote)
VALUES (1, 1, 'Ativo', 280, TO_DATE('2026-06-17','YYYY-MM-DD'));
INSERT INTO LOTE (id_familia, id_produto, producao, tamanho_lote, inicio_lote, fim_lote)
VALUES (2, 3, 'Finalizado', 100, TO_DATE('2025-07-14','YYYY-MM-DD'), TO_DATE('2026-04-18','YYYY-MM-DD'));

