# Banco de dados — E-commerce

Este projeto utiliza PostgreSQL. O arquivo `ecommerce.backup` contém uma cópia do banco para restaurar em outro computador.

## Pré-requisitos

- PostgreSQL instalado e em execução.
- Ferramentas `psql`, `pg_dump`, `pg_restore` e `createdb` disponíveis.
- Os comandos abaixo são para Linux com acesso ao usuário `postgres` por `sudo`.

Execute os comandos no terminal, dentro da pasta do projeto, fora do prompt do PostgreSQL. Para sair do `psql`, use `\q`.

## Gerar um backup

Para exportar a estrutura, os dados, as chaves e as restrições do banco `e-commerce`:

```bash
sudo -u postgres pg_dump -d 'e-commerce' \
  -Fc --no-owner --no-privileges > ecommerce.backup
```

O comando cria ou substitui `ecommerce.backup` na pasta atual. Confira se terminou sem erros antes de compartilhar o arquivo. Ele representa o estado do banco no momento da exportação; alterações posteriores exigem um novo backup.

Para preservar o backup anterior, use outro nome no comando, por exemplo `ecommerce_v2.backup`.

## Restaurar o banco em outro computador

Depois de baixar o projeto, crie um banco vazio:

```bash
sudo -u postgres createdb 'e-commerce'
```

Se já existir um banco com esse nome, crie outro, como `e-commerce-teste`, e use esse mesmo nome no comando de restauração. Não restaure sobre tabelas existentes.

Importe o backup:

```bash
sudo -u postgres pg_restore -d 'e-commerce' \
  --no-owner --no-privileges --exit-on-error \
  --single-transaction < ecommerce.backup
```

A restauração recupera as tabelas, os dados e as restrições. Os objetos ficam pertencendo ao usuário que executa a restauração, neste caso `postgres`. Contas e permissões de usuários não são reproduzidas por estes comandos.

Use preferencialmente a mesma versão principal do PostgreSQL de quem gerou o backup. Restaurar em uma versão mais antiga não é garantido.

## Conferir o resultado

Conecte-se ao banco:

```bash
sudo -u postgres psql -d 'e-commerce'
```

Dentro do `psql`, use:

```sql
-- Listar tabelas
\dt

-- Ver colunas e restrições
\d telefone

-- Consultar alguns registros
SELECT * FROM cliente LIMIT 10;

-- Sair
\q
```

## Compartilhar alterações

Cada pessoa trabalha em uma cópia local independente. Depois de alterar o banco, gere um novo backup para compartilhar seu estado atualizado.

Para colaborar pelo GitHub, prefiram também arquivos `.sql` com os comandos das alterações, como `ALTER TABLE` e `CREATE TABLE`: eles permitem revisar as mudanças em texto. Combinem quais alterações cada pessoa fará antes de substituir o backup compartilhado, pois arquivos de backup não podem ser mesclados como código.

O GitHub armazena os arquivos do projeto; ele não executa o PostgreSQL nem sincroniza os bancos locais. Compartilhem apenas dados que possam ser publicados, preferencialmente fictícios.
