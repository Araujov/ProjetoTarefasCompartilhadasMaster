# Sistema de Tarefas Compartilhadas

Aplicação desenvolvida para compartilhamento de tarefas entre usuários, funcionando como uma pequena rede social de tarefas.  
Os usuários podem criar contas, enviar tarefas para outros usuários e acompanhar o status das atividades.

---

# Tecnologias Utilizadas

## Backend
- Java
- Spring Boot
- Maven
- H2 Database
- Swagger/OpenAPI

## Frontend
- Flutter
- Dart

---

# Funcionalidades

- Cadastro de usuários
- Listagem de usuários
- Criação de tarefas
- Compartilhamento de tarefas entre usuários
- Atualização de status da tarefa
- API REST
- Testes via Swagger
- Interface Flutter para interação com a API

---

# Como Executar o Backend (Spring Boot)

    Entrar na pasta da API:
    Bash

    cd api-tarefas-compartilhadas

    Executar o projeto:

        Linux/Mac:
        Bash

        ./mvnw spring-boot:run

        Windows:
        Bash

        mvnw spring-boot:run
---
# Documentação API (Swagger)

Após iniciar a API, você pode acessar a documentação interativa em:

    http://localhost:8080/swagger-ui.html
    ou

    http://localhost:8080/swagger-ui/index.html
---
# Banco de Dados H2

A aplicação utiliza um banco de dados em memória para desenvolvimento.

    Console do H2: http://localhost:8080/h2-console

    Configurações:

        JDBC URL: jdbc:h2:mem:tarefasdb

        User Name: sa

        Password: (vazio)
---
# Como Executar o App (Flutter)

    Entrar na pasta do app:
    Bash

    cd app_tarefas_compartilhadas

    Instalar dependências:
    Bash

    flutter pub get

    Executar aplicação:
    Bash

    flutter run
---
# Endpoints Principais
Usuários

    Criar usuário: POST /usuarios

    Listar usuários: GET /usuarios

Tarefas

    Criar tarefa: POST /tarefas

    Listar tarefas: GET /tarefas

    Atualizar status: PUT /tarefas/{id}/status
---
# Exemplos de JSON
Usuário
JSON

    {
    "nome": "Higor",
    "email": "higor@email.com"
    }

Tarefa
JSON

    {
    "titulo": "Ir ao cinema",
    "descricao": "Assistir filme amanhã",
    "status": "PENDENTE",
    "usuarioOrigemId": 1,
    "usuarioDestinoId": 2
    }