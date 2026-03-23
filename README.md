# Convert hour

Uma ferramenta de linha de comando escrita com a [linguagem de programação Swift](https://www.swift.org) para converter horas em dias, minutos ou segundos, com suporte a arredondamento de resultados.

---

## ✨ Funcionalidades

- Converte um valor em **horas** para:
  - **Minutos** (`minutes`) (padrão).
  - **Segundos** (`seconds`).
  - **Dias** (`days`).
- Flag `-r` / `--round` para **arredondar** o resultado para o inteiro mais próximo.
- Validação de entrada: rejeita valores negativos com mensagem de erro clara.
- Formatação inteligente: remove zeros decimais desnecessários em resultados exatos.

## 🛠️ Uso

```bash
USAGE: convert-hour [--unit <unit>] [--round] <hours>

ARGUMENTS:
  <hours>               Valor em horas a ser convertido.

OPTIONS:
  -u, --unit <unit>     Unidade de saída: minutes (padrão), seconds, days.
  -r, --round           Arredonda o resultado para o inteiro mais próximo.
  -h, --help            Exibe esta mensagem de ajuda.
```

### Exemplos

```bash
# Minutos (padrão).
convert-hour 2
# → 2 horas = 120 minutos

# Segundos
convert-hour 2 -u seconds
# → 2 horas = 7200 segundos

# Dias
convert-hour 2 -u days
# → 2 horas = 0.08333333333333333 dias

# Dias com arredondamento.
convert-hour 48 -u days -r
# → 48 horas = 2 dias

# Minutos com arredondamento (valor fracionado).
convert-hour 1.5 -r
# → 1.5 horas = 90 minutos

# Erro: valor negativo.
convert-hour -2
# → Error: O valor de horas não pode ser negativo.
```

## 🚀 Instalação

### Compilando

#### 📦 Requisitos

- Swift `6.0+` instalado no Linux, macOS ou Microsoft Windows.
- [Swift Argument Parser](https://swiftpackageindex.com/apple/swift-argument-parser/documentation).

Clone o repositório e compile com o Swift Package Manager:

```bash
git clone https://github.com/natorsc/convert-hour.git
cd convert-hour
swift build -c release
```

O binário estará disponível em:

```bash
.build/release/convert-hour
```

#### Opcional

Copie o binário para um diretório que esteja no `PATH` do seu sistema operacional.

Exemplo:

```bash
cp .build/release/convert-hour ~/.local/bin/convert-hour
```

Caso o diretório não esteja no `PATH` dos sistema operacional edite o arquivo `nano ~/.zshrc` ou `nano ~/.bashrc` e adicione:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Aplique as mudanças:

```bash
source ~/.zshrc
```

Ou:

```bash
source ~/.bashrc
```

> No Microsoft Windows salve o arquivo executário e alguma pasta e adicione no `PATH` do sistema com o aplicativo **Environment Variables** (Variáveis de Ambiente).

---

## 📝 Licença

Este projeto está licenciado sob a [MIT License](LICENSE).
