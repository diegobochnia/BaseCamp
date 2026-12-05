-- Atividades práticas de Banco de Dados — BaseCamp
-- Permissões, transações e concorrência.
--
-- Este roteiro pressupõe que o banco basecamp_v2 já foi instalado.
-- Não faz parte da instalação inicial. Execute as etapas em ambiente local
-- de demonstração e confira os IDs antes de usar.
--
-- O valor de senha abaixo é um marcador: substitua-o localmente antes de
-- criar a conta de consulta. Não salve senhas reais ou temporárias no Git.

-- 1. Consultar a estrutura e os registros do banco
USE basecamp_v2;

SELECT DATABASE() AS banco, VERSION() AS versao_servidor, CURRENT_USER() AS usuario;
SHOW TABLES;
DESCRIBE aviso;
SELECT COUNT(*) AS total_avisos FROM aviso;
SELECT * FROM aviso ORDER BY id_aviso;
SELECT * FROM aviso LIMIT 3;

SELECT * FROM usuario ORDER BY id_usuario;
SELECT * FROM grupo ORDER BY id_grupo;
SELECT * FROM secao ORDER BY id_secao;
SELECT * FROM integrante ORDER BY id_integrante;
SELECT * FROM atividade ORDER BY id_atividade;
SELECT * FROM participacao ORDER BY id_atividade, id_integrante;
SELECT * FROM conquista ORDER BY id_conquista;
SELECT * FROM integrante_conquista ORDER BY id_integrante, id_conquista;

-- 2. Permissões: conceder e retirar privilégio de consulta
-- Execute as instruções administrativas com uma conta autorizada.
-- Substitua SENHA_LOCAL antes de executar CREATE USER.
CREATE USER IF NOT EXISTS 'consulta_basecamp'@'localhost'
IDENTIFIED BY 'SENHA_LOCAL';

GRANT SELECT ON basecamp_v2.aviso
TO 'consulta_basecamp'@'localhost';

SHOW GRANTS FOR 'consulta_basecamp'@'localhost';

-- Abra uma segunda conexão com a conta consulta_basecamp e execute:
-- USE basecamp_v2;
-- SELECT USER(), CURRENT_USER();
-- SELECT * FROM aviso;
-- A consulta deve ser permitida.

-- Esta instrução é válida conforme o schema atual e tenta inserir um aviso.
-- Com apenas SELECT, a operação deve ser negada por falta de privilégio INSERT.
-- Confirme que grupo e autor de ID 1 existem antes do teste.
-- INSERT INTO aviso (id_grupo, autor, titulo, mensagem, visibilidade)
-- VALUES (1, 1, 'Teste de permissão',
--         'Este cadastro deve ser bloqueado.', 'grupo');

-- Na conexão administrativa, retire o privilégio de consulta:
REVOKE SELECT ON basecamp_v2.aviso
FROM 'consulta_basecamp'@'localhost';

SHOW GRANTS FOR 'consulta_basecamp'@'localhost';

-- Na conexão consulta_basecamp, uma nova consulta deve ser negada:
-- SELECT * FROM basecamp_v2.aviso;

-- 3. Transação confirmada: cadastrar atividade e participação
-- Confira que a seção 1 e o integrante 3 existem antes de executar.
SELECT id_secao, nome FROM secao WHERE id_secao = 1;
SELECT id_integrante FROM integrante WHERE id_integrante = 3;

START TRANSACTION;

INSERT INTO atividade
    (id_secao, titulo, descricao, inicio, termino, local, situacao)
VALUES
    (1, 'Atividade demonstrativa de transação',
     'Atividade criada para demonstrar transação no BaseCamp.',
     '2026-12-05 14:00:00',
     '2026-12-05 16:00:00',
     'Sede do grupo - demonstração',
     'programada');

SET @id_atividade_demonstracao = LAST_INSERT_ID();

INSERT INTO participacao
    (id_integrante, id_atividade, presenca, observacao)
VALUES
    (3, @id_atividade_demonstracao, 'pendente',
     'Participação criada durante a demonstração.');

-- Confira as duas alterações antes de confirmar.
SELECT * FROM atividade
WHERE id_atividade = @id_atividade_demonstracao;

SELECT * FROM participacao
WHERE id_atividade = @id_atividade_demonstracao;

COMMIT;

-- Depois do COMMIT, os registros permanecem no banco.
SELECT * FROM atividade
WHERE id_atividade = @id_atividade_demonstracao;

SELECT * FROM participacao
WHERE id_atividade = @id_atividade_demonstracao;

-- 4. Transação desfeita com ROLLBACK
-- Demonstra o cancelamento de uma inserção ainda não confirmada.
START TRANSACTION;

INSERT INTO atividade
    (id_secao, titulo, descricao, inicio, termino, local, situacao)
VALUES
    (1, 'atividade_teste_rollback', 'Registro temporário de demonstração.',
     '2026-12-06 14:00:00', '2026-12-06 16:00:00',
     'Local de teste', 'programada');

ROLLBACK;

-- A consulta deve retornar zero linhas.
SELECT *
FROM atividade
WHERE titulo = 'atividade_teste_rollback';

-- 5. Concorrência entre duas conexões
-- Confirme que a atividade de ID 5 existe. Use duas conexões independentes.

-- CONEXÃO A: mantenha a transação aberta após obter o bloqueio.
-- USE basecamp_v2;
-- SELECT CONNECTION_ID() AS sessao_a;
-- START TRANSACTION;
-- SELECT id_atividade, titulo, situacao
-- FROM atividade
-- WHERE id_atividade = 5
-- FOR UPDATE;

-- CONEXÃO B: execute enquanto a conexão A ainda mantém o bloqueio.
-- USE basecamp_v2;
-- SELECT CONNECTION_ID() AS sessao_b;
-- SET SESSION innodb_lock_wait_timeout = 120;
-- START TRANSACTION;
-- UPDATE atividade
-- SET situacao = situacao
-- WHERE id_atividade = 5;
-- A operação deve aguardar a liberação do bloqueio pela conexão A.

-- CONEXÃO A: libere o bloqueio.
-- COMMIT;

-- CONEXÃO B: depois que a operação pendente prosseguir, encerre a transação.
-- COMMIT;

-- 6. Limpeza opcional dos registros confirmados
-- Confira os registros e IDs antes de executar a limpeza.
-- A participação deve ser removida antes da atividade por causa da FK.
-- START TRANSACTION;
-- DELETE p
-- FROM participacao AS p
-- JOIN atividade AS a ON a.id_atividade = p.id_atividade
-- WHERE a.titulo = 'Atividade demonstrativa de transação'
--   AND p.observacao = 'Participação criada durante a demonstração.';
-- DELETE FROM atividade
-- WHERE titulo = 'Atividade demonstrativa de transação'
--   AND descricao = 'Atividade criada para demonstrar transação no BaseCamp.';
-- COMMIT;

-- Remoção opcional da conta de consulta, se não for mais necessária.
-- DROP USER 'consulta_basecamp'@'localhost';

-- 7. Conceitos relacionados
-- Atomicidade: atividade e participação são confirmadas juntas com COMMIT.
-- Consistência: chaves e restrições preservam as regras do banco.
-- Isolamento: SELECT ... FOR UPDATE coordena o acesso concorrente à linha.
-- Durabilidade: alterações confirmadas permanecem gravadas após COMMIT.
-- REVOKE retira privilégios; ROLLBACK desfaz alterações não confirmadas.
