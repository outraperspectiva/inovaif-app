# inovaIF-app
Este é um projeto de aplicativo da web full-stack desenvolvido como trabalho de conclusão de curso de graduaçao no Instituto Federal de Brasília Curso de Tecnologia em Sistema para Internet pelas alunas Fernanda Borges (@fernanda-borg3s) e Aline Oliveira sob orientação dos professores Fábio Fernandez e Alice Watson.

## Estrutura do Projeto
O projeto está dividido em duas pastas principais:
-   `frontend/`: Contém o código-fonte do aplicativo de front-end.
-   `backend/`: Contém o código-fonte do aplicativo de back-end.

## Tecnologias Utilizadas
### Frontend
-   **React:** Uma biblioteca JavaScript para construir interfaces de usuário.
-   **Vite:** Uma ferramenta de build que visa fornecer uma experiência de desenvolvimento mais rápida e enxuta para projetos web modernos.
-   **Bootstrap:** Um framework de CSS para criar sites responsivos e mobile-first.
-   **FullCalendar:** Um calendário JavaScript de código aberto.
-   **Axios:** Um cliente HTTP baseado em Promises para o navegador e Node.js.
-   **React Router:** Para roteamento declarativo em aplicativos React.

### Backend
-   **Node.js:** Um ambiente de execução JavaScript do lado do servidor.
-   **Express:** Um framework de aplicativo da web para Node.js.
-   **PostgreSQL:** Um poderoso sistema de banco de dados relacional de código aberto.
-   **JSON Web Tokens (JWT):** Para autenticação e autorização seguras.
-   **CORS:** Para habilitar o Cross-Origin Resource Sharing.
-   **Bcrypt:** Uma biblioteca para hash de senhas.

## Instalação

### Pré-requisitos
-   [Node.js](https://nodejs.org/) instalado
-   [npm](https://www.npmjs.com/) (geralmente vem com o Node.js)
-   Um servidor de banco de dados PostgreSQL em execução.

### Frontend
1.  Navegue até a pasta `frontend`:
    ```bash
    cd frontend
    ```
2.  Instale as dependências:
    ```bash
    npm install
    ```

### Backend
1.  Navegue até a pasta `backend`:
    ```bash
    cd backend
    ```
2.  Instale as dependências:
    ```bash
    npm install
    ```
3.  Configure as variáveis de ambiente. Crie um arquivo `.env` na pasta `backend` com base no arquivo `env.example` e preencha as informações necessárias, como as credenciais do banco de dados e o segredo do JWT.

## Confiturações para uso
### Frontend
Para iniciar o servidor de desenvolvimento do frontend, execute o seguinte comando na pasta `frontend`:
```bash
npm run dev
```

O aplicativo estará disponível em `http://localhost:5173` (a porta pode variar).

### Backend
Para iniciar o servidor de backend, execute o seguinte comando na pasta `backend`:

```bash
npm run start
```
O servidor será iniciado na porta especificada no seu ambiente (geralmente `3000` ou `3001`).
