# Sistema de Busca vulnerável a UNION-based SQLi (Fácil)
Residência em Segurança da Informação - desafio de UNION-based SQL Injection.

## Objetivo
Explorar a busca `/search?q=...` usando UNION SELECT para injetar uma linha que mostre a flag guardada em `users.notes` (usuário `admin`).

## Setup (local)
Pré-requisitos: Docker e docker-compose.

1. Descompactar o arquivo.
2. Rodar: docker-compose up --build
3. Aguarde o MySQL inicializar. O app ficará disponível em: http://localhost:8080

## Como o endpoint é vulnerável
A rota `/search?q=...` monta a query assim (literal): SELECT id, name, description FROM courses WHERE name LIKE '%{q}%'

Como `q` é inserido sem sanitização, podemos fechar a string e adicionar uma cláusula `UNION SELECT ...` que injete uma linha nos resultados.

---

## Estratégia de exploração

### 1) Entender número de colunas/ordem
A tabela `courses` retorna três colunas: `id`, `name`, `description` → **3 colunas**.
(Se não souber, a técnica é usar `UNION SELECT NULL,NULL,...` ou `ORDER BY`/erros para descobrir o número.)

### 2) Payload para exibir `users.notes` do admin
Queremos que uma das colunas (p.ex. `name` ou `description`) contenha o conteúdo do `SELECT notes FROM users WHERE username='admin'`.

## Recuperação / limpeza
Para remover volumes: docker-compose down -v

Boa sorte!
