# Calculadora Flutter

Uma calculadora simples desenvolvida com Flutter, com foco em componentização de widgets e boas práticas de desenvolvimento mobile.

---

## Sobre o Aplicativo

Este aplicativo implementa uma calculadora completa com interface escura. Desenvolvido como atividade prática de Flutter, o projeto demonstra como separar responsabilidades entre widgets reutilizáveis e gerenciar estado local.

---

## Funcionalidades

| Funcionalidade | Descricao |
|---|---|
| Adicao | Soma dois numeros |
| Subtracao | Subtrai dois numeros |
| Multiplicacao | Multiplica dois numeros |
| Divisao | Divide dois numeros (com tratamento de divisao por zero) |
| `AC` | Limpa toda a operacao |
| Backspace | Apaga o ultimo digito digitado |
| `+/-` | Inverte o sinal do numero atual |
| `%` | Converte o numero para porcentagem |
| `.` | Entrada de numeros decimais |
| `=` | Calcula e exibe o resultado |

---

## Estrutura de Componentes

```
lib/
├── main.dart                          # Ponto de entrada do app
├── controllers/
│   └── calculator_controller.dart     # Logica de negocio da calculadora
├── screens/
│   └── calculator_screen.dart         # Tela principal (orquestra os widgets)
└── widgets/
    ├── calculator_display.dart        # Widget do visor
    ├── numeric_button.dart            # Widget do botao numerico
    ├── operator_button.dart           # Widget do botao de operacao
    └── button_row.dart                # Widget da linha de botoes
```

---

## Explicacao dos Componentes

### CalculatorController
Localizacao: `lib/controllers/calculator_controller.dart`

Responsavel por toda a logica matematica, separada da interface. Gerencia o estado interno dos operandos e operadores, encadeamento de operacoes, formatacao dos numeros exibidos e tratamento de erros.

Principio aplicado: separacao entre logica de negocio e apresentacao (padrao MVC/MVP).

---

### CalculatorDisplay
Localizacao: `lib/widgets/calculator_display.dart`

Exibe duas linhas de informacao: a expressao atual (ex: `15 / 3 =`) e o numero em destaque. Usa `AnimatedSwitcher` para animar as transicoes e `FittedBox` para ajustar textos longos automaticamente.

Widgets utilizados: `Container`, `Column`, `Text`, `FittedBox`, `AnimatedSwitcher`, `SlideTransition`, `FadeTransition`.

---

### NumericButton
Localizacao: `lib/widgets/numeric_button.dart`

Widget reutilizavel para os digitos (0-9) e o ponto decimal. Possui animacao de escala ao toque e feedback tatil. Suporta variacao de largura para o botao 0.

```dart
NumericButton(
  label: '7',
  onPressed: () => _onDigit('7'),
  isWide: false,
)
```

---

### OperatorButton
Localizacao: `lib/widgets/operator_button.dart`

Widget reutilizavel para operadores e funcoes especiais. Suporta tres estilos via enum:

| Estilo | Cor | Uso |
|---|---|---|
| primary | Roxo #6C63FF | Operadores matematicos (+, -, x, /, =) |
| secondary | Cinza escuro | Funcoes auxiliares (+/-, %) |
| accent | Rosa #FF6584 | Limpar (AC) |

```dart
OperatorButton(
  label: '+',
  onPressed: () => _onOperator('+'),
  style: OperatorButtonStyle.primary,
)
```

---

### ButtonRow
Localizacao: `lib/widgets/button_row.dart`

Componente simples que encapsula uma Row contendo uma lista de botoes. Facilita a leitura do codigo na tela principal.

```dart
ButtonRow(
  buttons: [
    NumericButton(...),
    NumericButton(...),
    OperatorButton(...),
  ],
)
```

---

### CalculatorScreen
Localizacao: `lib/screens/calculator_screen.dart`

Orquestra todos os widgets. Mantem o estado usando setState e repassa callbacks para o CalculatorController. Layout:

```
SafeArea
└── Column
    ├── Titulo + Botao Backspace
    ├── Expanded → CalculatorDisplay
    ├── Divisor
    └── Expanded → Grade de botoes
        ├── ButtonRow [ AC | +/- | % | / ]
        ├── ButtonRow [  7 |  8  | 9 | x ]
        ├── ButtonRow [  4 |  5  | 6 | - ]
        ├── ButtonRow [  1 |  2  | 3 | + ]
        └── ButtonRow [  0 (largo) | . | = ]
```

---

## Como Executar

Pre-requisitos:
- Flutter SDK 3.0+ instalado: https://docs.flutter.dev/get-started/install
- Emulador Android/iOS ou dispositivo fisico conectado
- VS Code com extensao Flutter, ou Android Studio

```bash
# Clone o repositorio
git clone https://github.com/seu-usuario/calculator_app.git
cd calculator_app

# Instale as dependencias
flutter pub get

# Verifique os dispositivos disponiveis
flutter devices

# Execute o aplicativo
flutter run

# Execute os testes unitarios
flutter test
```

Build para producao:

```bash
# Android (APK)
flutter build apk --release

# iOS (requer macOS e Xcode)
flutter build ios --release
```

---

## Testes

O projeto inclui testes unitarios para o CalculatorController cobrindo entrada de digitos, as quatro operacoes matematicas, divisao por zero, limpeza de estado, toggle de sinal, porcentagem e backspace.

```bash
flutter test
```

---

## Interface

| Elemento | Cor |
|---|---|
| Fundo | #0F0F1A |
| Botoes numericos | #1E1E32 |
| Botoes operadores | #6C63FF |
| Botao AC | #FF6584 |
| Texto expressao | #6B6B8A |
| Texto principal | #FFFFFF |

---

## Grupo

| Nome | RA |
|---|---|
| (Adicione os membros aqui) | |

Disciplina: Desenvolvimento Mobile com Flutter
Curso: (Adicione o curso)
Instituicao: (Adicione a instituicao)

---

Projeto desenvolvido para fins educacionais.
