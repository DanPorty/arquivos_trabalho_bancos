--TRIGGER PARA REGISTRAR NOVO LOTE
CREATE OR REPLACE TRIGGER registra_historico_lote
AFTER INSERT ON lote
FOR EACH ROW
BEGIN
    INSERT INTO producao_lote (id_lote, id_produto, data_registro)
    VALUES (:NEW.id_lote, :NEW.id_produto, SYSDATE);
END;
/

--TRIGGER PARA ALTERAÇÃO DE PRODUTOR--
CREATE OR REPLACE TRIGGER status_produtor
AFTER UPDATE OF eh_produtor ON pessoa
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE('AVISO: O status de produtor da Pessoa ' || :NEW.nome_completo ||
    ' ID ' || :NEW.id_pessoa || ' foi alterado de ' || :OLD.eh_produtor ||
    ' para ' || :NEW.eh_produtor || ' pelo usuário: '
    || USER || ' em ' || TO_CHAR(SYSDATE, 'DD/MM/YYYY HH24:MI'));
END;
/

--TRIGGER PARA FORMATAR O CPF--
CREATE OR REPLACE TRIGGER formata_cpf
BEFORE INSERT ON pessoa
FOR EACH ROW
BEGIN
    IF LENGTH(:NEW.cpf_pessoa) = 11 THEN
        :NEW.cpf_pessoa := SUBSTR(:NEW.cpf_pessoa, 1, 3)  || '.' ||
                           SUBSTR(:NEW.cpf_pessoa, 4, 3)  || '.' ||
                           SUBSTR(:NEW.cpf_pessoa, 7, 3)  || '-' ||
                           SUBSTR(:NEW.cpf_pessoa, 10, 2);
    END IF;
END;
/

--TRIGGER PARA FORMATAR O NOME--
CREATE OR REPLACE TRIGGER nome_maiusculo
BEFORE INSERT OR UPDATE ON pessoa
FOR EACH ROW
BEGIN
    :NEW.nome_completo := UPPER(:NEW.nome_completo);
END;
/