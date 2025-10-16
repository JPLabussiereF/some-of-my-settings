# Some of My Settings

Repositório com minhas configurações e script de instalação automática para ambiente de desenvolvimento Windows.

## 📋 O que este script instala?

- **VS Code** - Editor de código
- **Lightshot** - Ferramenta de captura de tela
- **Postman** - Ferramenta para testar APIs
- **Git** - Controle de versão
- **Python 3.12** - Linguagem de programação (adicionado ao PATH)
- **Node.js LTS** - Runtime JavaScript (adicionado ao PATH)
- **Notepad++** - Editor de texto avançado
- **Power BI Desktop** - Ferramenta de visualização de dados

Além de instalar os programas, o script também:

- ✅ Importa automaticamente as configurações do VS Code (`settings.json`)
- ✅ Instala todas as extensões do VS Code listadas em `extensions.txt`
- ✅ Pula programas que já estão instalados

## 🚀 Como usar

### Pré-requisitos

- Windows 10/11
- PowerShell
- Winget (geralmente já vem instalado no Windows 10/11)

### Passo a passo

1. **Clone este repositório:**

   ```bash
   git clone https://github.com/JPLabussiereF/some-of-my-settings.git
   cd some-of-my-settings
   ```

2. **Abra o PowerShell como Administrador:**

   - Pressione `Win + X`
   - Clique em "Windows PowerShell (Admin)" ou "Terminal (Admin)"

3. **Permita a execução de scripts** (só precisa fazer uma vez):

   ```powershell
   Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
   ```

4. **Navegue até a pasta do projeto:**

   ```powershell
   cd C:\caminho\para\some-of-my-settings
   ```

5. **Execute o script:**

   ```powershell
   .\install.ps1
   ```

6. **Reinicie o computador** após a instalação para aplicar as variáveis de ambiente (PATH).

## 📁 Estrutura do projeto

```
some-of-my-settings/
├── install.ps1          # Script de instalação automática
├── vscode/
│   ├── extensions.txt   # Lista de extensões do VS Code
│   └── settings.json    # Configurações do VS Code
└── README.md
```

## 🔧 Personalizando

### Adicionar/remover programas

Edite o arquivo `install.ps1` e modifique a lista `$programs`:

```powershell
$programs = @(
    @{Name="Nome do Programa"; Id="ID.do.Winget"; Command="comando"},
    # Adicione mais programas aqui
)
```

Para encontrar o ID correto de um programa no winget:

```powershell
winget search "nome do programa"
```

### Exportar suas extensões do VS Code

Para atualizar a lista de extensões:

```bash
code --list-extensions > vscode/extensions.txt
```

### Exportar suas configurações do VS Code

As configurações ficam em:

- **Windows:** `%APPDATA%\Code\User\settings.json`
- Copie esse arquivo para `vscode/settings.json`

## ⚠️ Observações

- O script verifica se cada programa já está instalado antes de tentar instalar
- Algumas instalações podem solicitar confirmação adicional
- O Power BI Desktop pode ter problemas ocasionais com o winget - se falhar, baixe manualmente do [site da Microsoft](https://www.microsoft.com/pt-br/download/details.aspx?id=58494)
- Reiniciar o computador é importante para que Python e Node sejam reconhecidos no PATH

## 🐛 Problemas comuns

**Erro: "winget não encontrado"**

- Atualize o Windows ou instale o [App Installer](https://apps.microsoft.com/detail/9nblggh4nns1) da Microsoft Store

**Erro: "script não pode ser carregado"**

- Execute: `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser`

**Extensões do VS Code não foram instaladas**

- Certifique-se de que o VS Code foi instalado corretamente
- Tente executar manualmente: `code --install-extension nome-da-extensao`

## 📝 Licença

Este projeto é de uso pessoal. Sinta-se livre para usar e adaptar conforme necessário.

---

Feito com ☕ por [JPLabussiereF](https://www.linkedin.com/in/joaolabussiere/)
