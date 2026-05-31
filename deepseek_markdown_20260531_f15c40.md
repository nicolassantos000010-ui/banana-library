# 📋 BANANA HUB UI v4 - TABELA DE COMANDOS

## ESTRUTURA PRINCIPAL

| Comando | Tipo | Parâmetros | Obrigatório | Exemplo |
|---------|------|------------|-------------|---------|
| `Library:Load()` | Função | `Config` (tabela) | ✅ Sim | `Library:Load({...})` |

## CONFIGURAÇÕES GERAIS (Settings)

| Parâmetro | Tipo | Padrão | Descrição | Exemplo |
|-----------|------|--------|-----------|---------|
| `Title` | string | "Banana Hub" | Título do menu | `Title = "Meu Hub"` |
| `Scale` | number | 1.0 | Escala do menu (0.5 a 1.5) | `Scale = 1.2` |
| `Theme` | table | Cores laranja | Cores personalizadas | `Theme = { Primary = Color3.new(1,0,0) }` |

## CORES DO TEMA (Theme)

| Cor | Tipo | Descrição | Exemplo |
|-----|------|-----------|---------|
| `Primary` | Color3 | Cor principal (botões, acentos) | `Color3.fromRGB(255,70,30)` |
| `Secondary` | Color3 | Fundo dos elementos | `Color3.fromRGB(40,40,48)` |
| `Background` | Color3 | Fundo da janela | `Color3.fromRGB(15,15,22)` |
| `Text` | Color3 | Cor do texto principal | `Color3.fromRGB(255,255,255)` |
| `TextSec` | Color3 | Cor do texto secundário | `Color3.fromRGB(200,200,200)` |
| `Success` | Color3 | Cor do status "ON" | `Color3.fromRGB(0,170,0)` |
| `Danger` | Color3 | Cor do status "OFF" | `Color3.fromRGB(170,0,0)` |

## KEY SYSTEM

| Parâmetro | Tipo | Padrão | Descrição | Exemplo |
|-----------|------|--------|-----------|---------|
| `Enabled` | boolean | false | Ativa/desativa sistema de chave | `Enabled = true` |
| `Title` | string | "SISTEMA DE CHAVE" | Título da janela de autenticação | `Title = "Acesso Restrito"` |
| `Message` | string | "Digite a chave de acesso:" | Mensagem exibida | `Message = "Insira sua key:"` |
| `ValidKeys` | table | {} | Lista de chaves válidas | `ValidKeys = {"KEY123", "ADMIN"}` |
| `GetKeyLink` | string | nil | Link para obter chave | `GetKeyLink = "https://discord.gg/..."` |

## COMANDOS DAS ABAS (Commands)

### Parâmetros da aba

| Parâmetro | Tipo | Descrição | Exemplo |
|-----------|------|-----------|---------|
| `tab` | string | Nome da aba que será criada | `tab = "PRINCIPAL"` |
| `elements` | table | Lista de elementos dentro da aba | `elements = {...}` |

## ELEMENTOS UI

### 1. SECTION (Seção/Divisor)

| Parâmetro | Tipo | Descrição | Exemplo |
|-----------|------|-----------|---------|
| `type` | string | Deve ser "section" | `type = "section"` |
| `text` | string | Título da seção | `text = "⚔️ COMBATE"` |

### 2. TOGGLE (Botão ON/OFF)

| Parâmetro | Tipo | Descrição | Exemplo |
|-----------|------|-----------|---------|
| `type` | string | Deve ser "toggle" | `type = "toggle"` |
| `text` | string | Texto do toggle | `text = "Godmode"` |
| `default` | boolean | Estado inicial (true/false) | `default = false` |
| `callback` | function | Executada ao mudar de estado | `callback = function(s) print(s) end` |

### 3. BUTTON (Botão de clique)

| Parâmetro | Tipo | Descrição | Exemplo |
|-----------|------|-----------|---------|
| `type` | string | Deve ser "button" | `type = "button"` |
| `text` | string | Texto do botão | `text = "🔘 Executar"` |
| `callback` | function | Executada ao clicar | `callback = function() end` |

### 4. DROPDOWN (Lista suspensa)

| Parâmetro | Tipo | Descrição | Exemplo |
|-----------|------|-----------|---------|
| `type` | string | Deve ser "dropdown" | `type = "dropdown"` |
| `text` | string | Texto do label | `text = "Selecione"` |
| `options` | table | Lista de opções | `options = {"Op1", "Op2"}` |
| `callback` | function | Executada ao selecionar | `callback = function(o) print(o) end` |

### 5. TEXTBOX (Campo de texto)

| Parâmetro | Tipo | Descrição | Exemplo |
|-----------|------|-----------|---------|
| `type` | string | Deve ser "textbox" | `type = "textbox"` |
| `text` | string | Texto do label | `text = "Digite algo"` |
| `placeholder` | string | Texto de exemplo | `placeholder = "digite..."` |
| `callback` | function | Executada ao confirmar | `callback = function(t) print(t) end` |

### 6. SLIDER (Controle deslizante)

| Parâmetro | Tipo | Descrição | Exemplo |
|-----------|------|-----------|---------|
| `type` | string | Deve ser "slider" | `type = "slider"` |
| `text` | string | Texto do label | `text = "Velocidade"` |
| `min` | number | Valor mínimo | `min = 0` |
| `max` | number | Valor máximo | `max = 100` |
| `default` | number | Valor inicial | `default = 50` |
| `callback` | function | Executada ao alterar | `callback = function(v) print(v) end` |

### 7. LABEL (Texto informativo)

| Parâmetro | Tipo | Descrição | Exemplo |
|-----------|------|-----------|---------|
| `type` | string | Deve ser "label" | `type = "label"` |
| `text` | string | Texto a ser exibido | `text = "Informação"` |
| `color` | Color3 (opcional) | Cor do texto | `color = Color3.new(1,0,0)` |

### 8. SEPARATOR (Linha divisória)

| Parâmetro | Tipo | Descrição | Exemplo |
|-----------|------|-----------|---------|
| `type` | string | Deve ser "separator" | `type = "separator"` |

---

## EXEMPLO COMPLETO

```lua
Library:Load({
    Settings = {
        Title = "MEU HUB",
        Scale = 1.0,
        Theme = {
            Primary = Color3.fromRGB(255,70,30),
            Secondary = Color3.fromRGB(40,40,48)
        }
    },
    KeySystem = {
        Enabled = false
    },
    Commands = {
        {
            tab = "PRINCIPAL",
            elements = {
                {type = "section", text = "CONTROLES"},
                {type = "toggle", text = "Ativar", default = false, callback = function(s) end},
                {type = "button", text = "Executar", callback = function() end}
            }
        }
    }
})