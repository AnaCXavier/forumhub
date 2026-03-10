# ForumHub Challenge (Alura)

Projeto simples para o challenge ForumHub.

## Como rodar

1. Criar banco PostgreSQL chamado:
forumhub

2. Configurar senha no arquivo:
src/main/resources/application.properties

3. Rodar a aplicação:
ForumhubApplication.java

## Testar API

Criar tópico:
POST http://localhost:8080/topicos

Body:
{
 "titulo": "Erro no Java",
 "mensagem": "Não consigo rodar"
}

Listar:
GET http://localhost:8080/topicos
