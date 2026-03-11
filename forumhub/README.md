# 💬 FórumHub — API REST para Fórum

**Desafio Back-End | Alura + Oracle ONE (ONE — Oracle Next Education)**

![Java](https://img.shields.io/badge/Java-17-orange?style=flat-square&logo=java)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.2.3-brightgreen?style=flat-square&logo=springboot)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-blue?style=flat-square&logo=postgresql)
![JWT](https://img.shields.io/badge/JWT-Auth-black?style=flat-square&logo=jsonwebtokens)

---

## 📖 Sobre o Projeto

O **FórumHub** é uma API REST desenvolvida para gerenciar tópicos de um fórum de discussão. O projeto implementa um CRUD completo (Create, Read, Update, Delete) de tópicos, seguindo as melhores práticas do modelo REST, com persistência em banco de dados relacional e segurança via autenticação JWT.

---

## ✨ Funcionalidades

- **Autenticação:** Login de usuários com geração de token JWT.
- **CRUD de Tópicos:**
  - `POST /topicos`: Cadastrar um novo tópico (requer autenticação).
  - `GET /topicos`: Listar todos os tópicos (paginado e ordenado).
  - `GET /topicos/{id}`: Detalhar um tópico específico.
  - `PUT /topicos/{id}`: Atualizar dados de um tópico.
  - `DELETE /topicos/{id}`: Remover um tópico.
- **Regras de Negócio:**
  - Validação de campos obrigatórios.
  - Bloqueio de tópicos duplicados (mesmo título e mensagem).
  - Restrição de acesso a rotas protegidas.
- **Documentação:** Interface interativa via Swagger UI.

---

## 🛠️ Tecnologias Utilizadas

- **Java 17**
- **Spring Boot 3.2.3**
- **Spring Security & JWT** (Autenticação e Autorização)
- **Spring Data JPA** (Persistência)
- **Flyway** (Migrações do Banco de Dados)
- **PostgreSQL** (Banco de Dados)
- **Lombok** (Produtividade)
- **SpringDoc OpenAPI** (Documentação Swagger)

---

## ⚙️ Pré-requisitos

- Java 17+
- Maven 3.9+
- PostgreSQL 14+

---

## 🚀 Como Executar

### 1. Configurar o Banco de Dados

Crie um banco de dados chamado `forumhub` no seu PostgreSQL:

```sql
CREATE DATABASE forumhub;
```

### 2. Configurar Credenciais

Edite o arquivo `src/main/resources/application.properties` ou defina as variáveis de ambiente:

```bash
export DB_HOST=localhost
export DB_USER=postgres
export DB_PASSWORD=sua_senha
export JWT_SECRET=sua_chave_secreta_aqui
```

### 3. Compilar e Rodar

```bash
mvn clean package
java -jar target/forumhub-0.0.1-SNAPSHOT.jar
```

---

## 📑 Documentação da API (Swagger)

Após iniciar a aplicação, acesse a documentação interativa em:
👉 [http://localhost:8080/swagger-ui.html](http://localhost:8080/swagger-ui.html)

---

## 🔐 Como Testar a Autenticação

1. **Login:** Faça uma requisição `POST` para `/login` com o corpo:
   ```json
   {
     "email": "admin@forumhub.com",
     "senha": "123456"
   }
   ```
2. **Token:** Copie o token retornado.
3. **Autorização:** Nas próximas requisições, adicione o cabeçalho:
   `Authorization: Bearer <SEU_TOKEN_AQUI>`

---

## 👨‍💻 Autor

Desenvolvido como parte da formação **Java e Spring Boot** da **Alura + Oracle ONE**.
