#  PetGalactic

Sistema de gerenciamento de banco de dados relacional para um petshop integrado.

##  Contexto
O **PetGalactic** é um sistema desenvolvido para centralizar e automatizar as operações diárias de um petshop local, abrangendo desde o atendimento clínico e estético até o controle de estoque e vendas no varejo.

##  Regras de Negócio e Entidades

### 1. Clientes e Pets
**Clientes (Tutores):** Cadastrados com CPF, nome, telefone e endereço.
**Pets:** Identificados por código único, nome, data de nascimento, peso e raça (cada raça possui um porte associado).
**Relacionamento:** Um cliente pode possuir vários pets, mas cada pet pertence a apenas um tutor (`1:N`).

### 2. Funcionários e Especialidades
**Funcionários:** Registrados com CPF, nome, cargo (ex.: Tosador, Veterinário, Atendente) e percentual de comissão.
**Especialidades:** Controle de qualificações técnicas para a execução de serviços específicos.
**Relacionamento:** Um funcionário pode ter várias especialidades e uma especialidade pode ser atribuída a vários funcionários (`N:N`).

### 3. Serviços e Agendamentos
**Catálogo de Serviços:** Contém nome, descrição e preço base (ex.: banho, tosa, consulta).
**Agendamentos (Atendimentos):** Conectam um **Pet**, um **Serviço** e o **Funcionário** responsável em uma data e horário específicos, controlando o status (`Agendado`, `Concluído` ou `Cancelado`).
**Regra:** Um mesmo pet pode realizar múltiplos serviços no mesmo dia.

### 4. Produtos e Vendas
**Produtos:** Controle de estoque com código de barras, nome, preço de venda e quantidade disponível (ex.: rações, brinquedos, coleiras).
**Vendas:** Registra a data, o valor total e o cliente comprador.
**Relacionamento:** Uma venda pode conter vários produtos e um produto pode estar presente em várias vendas (`N:N`), armazenando a quantidade vendida de cada item.

##  Tecnologias Utilizadas
**SGBD:** MySQL 

## Modelos / Diagramas

### Diagrama de Entidade e Relacionamento

<img width="538" height="364" alt="image" src="https://github.com/user-attachments/assets/33130355-4ae8-49ba-a479-ffcfcb1d3da3" />


### Diagrama Relacional

<img width="455" height="400" alt="image" src="https://github.com/user-attachments/assets/9f933928-bdb3-463c-bfc0-b6ef71831bbe" />

