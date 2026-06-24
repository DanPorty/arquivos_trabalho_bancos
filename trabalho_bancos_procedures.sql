--PROCEDURE PARA CRIAR PRODUTO--
CREATE OR REPLACE PROCEDURE criar_produto (p_nome_produto IN VARCHAR2) IS
BEGIN
    INSERT INTO produto (nome_produto)
    VALUES (p_nome_produto);
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Produto "' || p_nome_produto || '" criado');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Erro ao criar produto: ' || SQLERRM);
END;
/

--PROCEDURE PARA DELETAR PRODUTO--
CREATE OR REPLACE PROCEDURE excluir_produto (p_id_produto IN NUMBER) IS
    p_nome_produto produto.nome_produto%TYPE;
BEGIN
    SELECT nome_produto INTO p_nome_produto FROM produto WHERE id_produto=p_id_produto;

    DELETE FROM produto WHERE id_produto = p_id_produto;

    IF SQL%ROWCOUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Nenhum produto encontrado com o ID ' || p_id_produto);
    ELSE
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Produto "'|| p_nome_produto ||'" excluído com sucesso!');
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        IF SQLCODE = -2292 THEN
            DBMS_OUTPUT.PUT_LINE('Não é possível excluir este produto pois ele está associado a um lote.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Erro inesperado: ' || SQLERRM);
        END IF;
END;
/

--PROCEDURE PARA COMEÇAR UM LOTE--
CREATE OR REPLACE PROCEDURE comecar_lote (
    p_id_familia IN NUMBER,
    p_id_produto IN NUMBER,
    p_tamanho IN NUMBER,
    p_inicio IN DATE DEFAULT SYSDATE
) IS
    p_nome_familia familia.nome_familia%TYPE;
    p_nome_produto produto.nome_produto%TYPE;
BEGIN
    INSERT INTO lote (id_familia, id_produto, producao, tamanho_lote, inicio_lote, fim_lote)
    VALUES (p_id_familia, p_id_produto, 'Ativo', p_tamanho, p_inicio, NULL);
    
    SELECT nome_familia INTO p_nome_familia FROM familia WHERE id_familia = p_id_familia;
    SELECT nome_produto INTO p_nome_produto FROM produto WHERE id_produto = p_id_produto;
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Novo lote de ' || p_nome_produto || ' iniciado com sucesso para a Família ' || p_nome_familia);
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Erro ao começar lote: ' || SQLERRM);
END;
/

--PROCEDURE PARA FINALIZAR UM LOTE--
CREATE OR REPLACE PROCEDURE finalizar_lote (p_id_lote IN NUMBER) IS
BEGIN
    UPDATE lote 
    SET producao = 'Finalizado',
        fim_lote = SYSDATE
    WHERE id_lote = p_id_lote;
    
    IF SQL%ROWCOUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Aviso: Lote ' || p_id_lote || ' não encontrado no sistema.');
    ELSE
        DELETE FROM tabela_relacional WHERE id_lote = p_id_lote;
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Lote ' || p_id_lote || ' finalizado com sucesso hoje!');
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Erro ao finalizar lote: ' || SQLERRM);
END;
/

--PROCEDURE PARA ADICIONAR UMA PESSOA--
CREATE OR REPLACE PROCEDURE add_pessoa (
    p_cpf IN VARCHAR2,
    p_nome_completo IN VARCHAR2,
    p_id_familia IN NUMBER,
    p_eh_produtor IN NUMBER
) IS
BEGIN
    INSERT INTO pessoa (cpf_pessoa, nome_completo, id_familia, eh_produtor)
    VALUES (p_cpf, p_nome_completo, p_id_familia, p_eh_produtor);
    
    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Pessoa inserida!');
    
    EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Erro ao inserir pessoa: ' || SQLERRM);
END;
/