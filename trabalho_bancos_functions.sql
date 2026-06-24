--FUNÇÃO DE NUMERO DE PESSOAS EM UMA FAMILIA--
CREATE OR REPLACE FUNCTION qtd_pessoas_familia (p_id_familia IN NUMBER) 
RETURN NUMBER IS
    v_total NUMBER := 0;
BEGIN
    SELECT COUNT(*) 
    INTO v_total 
    FROM pessoa 
    WHERE id_familia = p_id_familia;
    
    RETURN v_total;
END;
/

--FUNÇÃO DE NUMERO DE LOTES EM UMA FAMILIA--
CREATE OR REPLACE FUNCTION qtd_lotes_ativos_familia (p_id_familia IN NUMBER) 
RETURN NUMBER IS
    v_total NUMBER := 0;
BEGIN
    SELECT COUNT(*) 
    INTO v_total 
    FROM lote 
    WHERE id_familia = p_id_familia AND producao = 'Ativo';
    
    RETURN v_total;
END;
/

--FUNÇÃO DE NUMERO DE FAMILIAS EM UMA AGROVILA--
CREATE OR REPLACE FUNCTION qtd_pessoas_agrovila (p_id_agrovila IN NUMBER) 
RETURN NUMBER IS
    v_total NUMBER;
BEGIN
    SELECT COUNT(p.id_pessoa) 
    INTO v_total 
    FROM pessoa p
    JOIN familia f ON p.id_familia = f.id_familia
    WHERE f.id_agro = p_id_agrovila;

    RETURN v_total;
END;
/

--FUNÇÃO DE DIAS DE DURAÇÃO DE UM LOTE--
CREATE OR REPLACE FUNCTION dias_duracao_lote (p_id_lote IN NUMBER) 
RETURN NUMBER IS
    v_inicio DATE;
    v_fim DATE;
    v_dias NUMBER;
BEGIN
    -- Busca as datas do lote informado
    SELECT inicio_lote, fim_lote 
    INTO v_inicio, v_fim 
    FROM lote 
    WHERE id_lote = p_id_lote;

    IF v_fim IS NULL THEN
        v_dias := SYSDATE - v_inicio;
    ELSE
        v_dias := v_fim - v_inicio;
    END IF;

    RETURN TRUNC(v_dias);
END;
/