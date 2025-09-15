# 📱 Calculadora Flutter

Este é um projeto de uma calculadora simples desenvolvida em Flutter como um exercício prático para aplicar os conceitos de gerenciamento de estado com `StatefulWidget`. A aplicação realiza as quatro operações matemáticas básicas com uma interface limpa e funcional.

## 📸 Screenshot

*Dica: Tire um print da sua calculadora funcionando no emulador ou celular e substitua o link abaixo pela imagem.*

![Screenshot da Calculadora](/imagens/calculadora.png)

## ✨ Funcionalidades

-   **Operações Básicas**: Adição, Subtração, Multiplicação e Divisão.
-   **Suporte Decimal**: Permite a entrada de números com ponto decimal.
-   **Botão Limpar (C)**: Reinicia o estado da calculadora, limpando o visor e as operações pendentes.
-   **Interface Intuitiva**: O visor se comporta como uma calculadora padrão, mantendo o primeiro número visível até que o segundo seja digitado.
-   **Tratamento de Erro**: Exibe uma mensagem de "Erro" ao tentar realizar uma divisão por zero.
-   **Layout Responsivo**: A interface se adapta a diferentes tamanhos de tela.

## 💻 Tecnologias Utilizadas

-   **[Flutter](https://flutter.dev/)**: Framework para desenvolvimento de aplicações multiplataforma.
-   **[Dart](https://dart.dev/)**: Linguagem de programação utilizada pelo Flutter.
-   **Gerenciamento de Estado**: `StatefulWidget` para controlar o estado da interface de forma reativa.

## 🛠️ Pré-requisitos

Antes de começar, você vai precisar ter instalado em sua máquina as seguintes ferramentas:
-   [Flutter SDK](https://docs.flutter.dev/get-started/install)
-   Um editor de código como [VS Code](https://code.visualstudio.com/) com a extensão do Flutter ou [Android Studio](https://developer.android.com/studio).
-   Um emulador Android/iOS ou um dispositivo físico para executar o app.

## 🚀 Como Executar o Projeto

Siga os passos abaixo para executar o projeto localmente:

1.  **Clone o repositório**
    *(Substitua `seu-usuario/nome-do-repositorio` pelo link do seu repositório Git)*
    ```bash
    git clone [https://github.com/seu-usuario/nome-do-repositorio.git](https://github.com/seu-usuario/nome-do-repositorio.git)
    ```

2.  **Acesse a pasta do projeto**
    ```bash
    cd nome-do-repositorio
    ```

3.  **Instale as dependências**
    ```bash
    flutter pub get
    ```

4.  **Execute o aplicativo**
    ```bash
    flutter run
    ```

O aplicativo será iniciado no seu emulador ou dispositivo conectado.

---
**Feito com ❤️ e Flutter!**