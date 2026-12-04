-- Patas em Jogo - seed.sql
-- dados de exemplo pra testar (rodar depois do schema.sql)
SET NAMES utf8mb4;
USE patas_em_jogo;

INSERT INTO animal (nome, especie, sexo, porte, idade_meses, castrado, descricao, status, data_entrada) VALUES
('Paçoca', 'cachorro', 'M', 'medio', 24, TRUE, 'Muito brincalhao, gosta de crianca', 'disponivel', '2026-09-10'),
('Mel', 'cachorro', 'F', 'pequeno', 8, FALSE, 'Filhote calma', 'em_processo', '2026-10-02'),
('Tom', 'gato', 'M', 'pequeno', 36, TRUE, 'Gosta de ficar no colo', 'disponivel', '2026-08-21'),
('Luna', 'gato', 'F', 'pequeno', 12, TRUE, NULL, 'adotado', '2026-07-15'),
('Thor', 'cachorro', 'M', 'grande', 60, TRUE, 'Precisa de quintal', 'disponivel', '2026-11-03');

INSERT INTO adotante (nome, email, telefone, cidade) VALUES
('Ana Souza', 'ana.souza@exemplo.com', '(11) 98888-1111', 'Sao Paulo'),
('Carlos Lima', 'carlos.lima@exemplo.com', NULL, 'Guarulhos'),
('Fernanda Rocha', 'fernanda.rocha@exemplo.com', '(11) 97777-2222', 'Osasco');

INSERT INTO pedido_adocao (id_adotante, id_animal, status, observacao) VALUES
(1, 2, 'em_analise', 'Vai visitar no sabado'),
(2, 4, 'aprovado', NULL),
(3, 1, 'recusado', 'Mora em apartamento pequeno');

INSERT INTO campeonato (nome, jogo, plataforma, data_evento, cidade, vagas, valor_inscricao) VALUES
('Copa Patinhas FIFA', 'EA Sports FC', 'PlayStation', '2026-12-13', 'Sao Paulo', 32, 20.00),
('Torneio Mario Kart Solidario', 'Mario Kart', 'Nintendo Switch', '2027-01-17', 'Sao Paulo', 16, 0);

INSERT INTO jogador (nome, nickname, email) VALUES
('Lucas Pereira', 'lucasgamer', 'lucas@exemplo.com'),
('Bruna Alves', 'brunaplay', 'bruna@exemplo.com'),
('Rafael Costa', 'rafa_kart', 'rafael@exemplo.com'),
('Julia Martins', 'juju', 'julia@exemplo.com');

INSERT INTO inscricao (id_campeonato, id_jogador, forma_pagamento, colocacao) VALUES
(1, 1, 'dinheiro', NULL),
(1, 2, 'racao', NULL),
(1, 3, 'dinheiro', NULL),
(2, 3, 'racao', NULL),
(2, 4, 'racao', NULL);

INSERT INTO doacao (id_campeonato, nome_doador, tipo, valor, quantidade_kg, descricao, data_doacao) VALUES
(1, 'Lucas Pereira', 'dinheiro', 20.00, NULL, 'Inscricao da Copa', '2026-11-20'),
(1, 'Bruna Alves', 'racao', NULL, 5.00, 'Inscricao paga com racao', '2026-11-21'),
(NULL, NULL, 'medicamento', NULL, NULL, 'Vermifugo (doacao anonima)', '2026-11-25'),
(NULL, 'Pet Shop do Bairro', 'racao', NULL, 15.00, NULL, '2026-11-28');
