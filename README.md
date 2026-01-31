# 🏛️ Participa DF – Ouvidoria  
Projeto desenvolvido para o **Hackathon Participa DF**, na categoria **Ouvidoria**.

A aplicação permite o registro e a consulta de manifestações da população, utilizando:
- **Flutter** no frontend
- **Node.js + Express** no backend
- **PostgreSQL** como banco de dados

---

## 🧱 Arquitetura do Projeto

Frontend (Flutter)
↓ HTTP / JSON
Backend (Node.js + Express)
↓
Banco de Dados (PostgreSQL)


---

## 📋 Pré-requisitos

Antes de começar, instale e configure:

1. **PostgreSQL**
   - Instalar o PostgreSQL
   - Adicionar o PostgreSQL às variáveis de ambiente (`PATH`)

2. **Node.js**
   - Instalar o Node.js
   - Adicionar o Node.js às variáveis de ambiente (`PATH`)

3. **Flutter**
   - Instalar o Flutter SDK
   - Adicionar o Flutter às variáveis de ambiente (`PATH`)
   - Verificar com:
     ```bash
     flutter doctor
     ```

---

## 🗄️ Configuração do Banco de Dados (PostgreSQL)

### 1️⃣ Criar pasta para o banco de dados
Crie uma pasta onde ficarão os arquivos do banco, por exemplo:
C:\ouvidoria\data


---

### 2️⃣ Inicializar o banco
Abra o terminal e execute:

```bash
initdb -D <CAMINHO_DA_PASTA_DO_BANCO_DE_DADOS> -U ouvidoria -A trust -E UTF8
Exemplo:

initdb -D C:\ouvidoria\data -U ouvidoria -A trust -E UTF8
3️⃣ Iniciar o PostgreSQL
pg_ctl -D <CAMINHO_DA_PASTA_DO_BANCO_DE_DADOS> -l logfile start
4️⃣ Acessar o PostgreSQL
psql -U ouvidoria -d postgres
5️⃣ Criar banco de dados
CREATE DATABASE ouvidoria;
6️⃣ Conceder permissões
GRANT ALL PRIVILEGES ON DATABASE ouvidoria TO ouvidoria;
7️⃣ Definir senha do usuário
ALTER USER ouvidoria WITH PASSWORD 'ouvidoria123';
8️⃣ Criar tabela principal
Conecte-se ao banco:

\c ouvidoria
Crie a tabela:

CREATE TABLE register (
  id TEXT PRIMARY KEY,
  description TEXT,
  subject TEXT,
  place TEXT
);
🖥️ Configuração do Backend (Node.js)
1️⃣ Baixar o projeto
Clone ou baixe o projeto do GitHub e salve em uma pasta local.

2️⃣ Instalar dependências
Abra um terminal na pasta backend e execute:

npm install
3️⃣ Iniciar o servidor backend
node index.js
Se estiver tudo certo, aparecerá:

🚀 Backend rodando em http://localhost:3000
📱 Configuração do Frontend (Flutter)
1️⃣ Instalar dependências
Abra um novo terminal na pasta frontend e execute:

flutter pub get
2️⃣ Executar o aplicativo
flutter run
📌 Observações:

Em Android Emulator, o backend é acessado via:

http://10.0.2.2:3000
Em Flutter Web/Desktop, use:

http://localhost:3000
✅ Funcionalidades Implementadas
Cadastro de manifestações

Listagem de todas as manifestações

Consulta de manifestação por ID

Exclusão de manifestação

Campos opcionais (podem ser vazios)

🛠️ Tecnologias Utilizadas
Flutter

Node.js

Express

PostgreSQL

🚀 Hackathon Participa DF
Projeto desenvolvido para fins de demonstração e validação de ideia durante o Hackathon Participa DF, categoria Ouvidoria.