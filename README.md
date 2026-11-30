# Veterinaria — Parte 3

Scripts SQL de criação de esquema, povoamento de dados, consultas analíticas, índices e vistas para uma base de dados relacional de uma clínica veterinária.

## Dialeto SQL

- **MySQL 8.0+** (compatível com **MariaDB 10.6+**, codificação `utf8mb4`).

## Estrutura e finalidade dos ficheiros

| Ordem | Ficheiro | Finalidade |
| --- | --- | --- |
| 1 | `Database_Creation.sql` | Remove tabelas anteriores e cria o esquema relacional da clínica (`person`, `client`, `veterinary`, `assistant`, `species`, `animal`, `consult`, `diagnosis_code`, `medication`, `prescription`, `indicators`, `procedures`, `radiography`, `test_procedure`, `produced_indicator`, etc.). |
| 2 | `Database_Population.sql` | Carrega os dados iniciais de pessoas, clientes, veterinários, assistentes, espécies, animais, consultas, diagnósticos, prescrições, indicadores e procedimentos. |
| 3 | `Query1.sql` | Lista os animais (nome, nome do dono, espécie e idade) que tiveram consultas com o veterinário `'John Smith'`. |
| 4 | `Query2.sql` | Lista os indicadores com unidade `'milligrams'` e valor de referência superior a `100`, ordenados de forma decrescente por valor de referência. |
| 5 | `Query3.sql` | Lista os animais (nome, nome do dono, espécie e idade) cuja consulta mais recente registou um peso (`peso`) superior a `30`. |
| 6 | `Query4.sql` | Lista os clientes (nome, NIF/`VAT` e morada) que não possuem nenhum animal registado. |
| 7 | `bonzas.sql` | Cria índices de suporte às consultas (`person_name`, `vet_consult`, `unit_value`), atualiza a morada de `'John Smith'` e define as vistas do esquema em estrela (`dim_date`, `dim_animal`, `facts_concults`). |

## Como executar

### Com Docker (Linux, macOS e Windows)

```bash
docker run -d --rm --name vet-mysql \
  -e MYSQL_ROOT_PASSWORD=root \
  -e MYSQL_DATABASE=vet \
  mysql:8.0
```

Depois de o servidor estar pronto, executar os scripts pela ordem indicada:

```bash
docker exec -i vet-mysql mysql -uroot -proot vet < Database_Creation.sql
docker exec -i vet-mysql mysql -uroot -proot vet < Database_Population.sql
docker exec -i vet-mysql mysql -uroot -proot vet < Query1.sql
docker exec -i vet-mysql mysql -uroot -proot vet < Query2.sql
docker exec -i vet-mysql mysql -uroot -proot vet < Query3.sql
docker exec -i vet-mysql mysql -uroot -proot vet < Query4.sql
docker exec -i vet-mysql mysql -uroot -proot vet < bonzas.sql
```

Para terminar o contentor:

```bash
docker stop vet-mysql
```

### Com cliente `mysql` local

```bash
mysql -u <utilizador> -p <base_de_dados> < Database_Creation.sql
mysql -u <utilizador> -p <base_de_dados> < Database_Population.sql
mysql -u <utilizador> -p <base_de_dados> < Query1.sql
mysql -u <utilizador> -p <base_de_dados> < Query2.sql
mysql -u <utilizador> -p <base_de_dados> < Query3.sql
mysql -u <utilizador> -p <base_de_dados> < Query4.sql
mysql -u <utilizador> -p <base_de_dados> < bonzas.sql
```

## Restrições de integridade (RI) documentadas no esquema

Os comentários em `Database_Creation.sql` documentam regras de negócio que não estão impostas automaticamente por restrições SQL/triggers:

- Cada registo em `person` deve pertencer a `client`, `veterinary` ou `assistant`.
- O peso em `consult.peso` deve ser sempre positivo.
- Um procedimento em `procedures` não pode ser simultaneamente radiografia, teste e/ou cirurgia.
- `test_procedure.tipo` deve ser `"blood"` ou `"urine"` (nos dados iniciais surge `"Blood"`).
- Cada teste em `test_procedure` deve produzir pelo menos um indicador em `produced_indicator`.
