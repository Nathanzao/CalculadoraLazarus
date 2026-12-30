# Calculadora Lazarus

Esta aplicação gráfica foi criada como exercício de programação com Lazarus. Ela oferece uma calculadora simples com operações aritméticas básicas em uma interface construída com componentes visuais.

## Como funciona

O formulário mantém:

- os dois números da operação;
- o caractere da operação selecionada;
- o estado que indica se o próximo dígito deve iniciar uma nova entrada.

Os botões numéricos acrescentam dígitos ao visor. Os botões de operação armazenam o primeiro número e aguardam o segundo. Ao pressionar `=`, o programa realiza a operação e mostra o resultado no visor.

As operações implementadas são soma, subtração, multiplicação e divisão.

## Estrutura

- `project1.lpr`: arquivo principal do projeto Lazarus;
- `unit1.pas`: lógica da calculadora e associação dos eventos dos botões;
- `unit1.lfm`: descrição visual do formulário;
- `project1.exe`: executável já compilado;
- `lib/`: artefatos de compilação;
- `backup/`: cópias das configurações e unidades usadas pelo Lazarus.

## Tecnologias

- Pascal/Object Pascal;
- Lazarus IDE;
- Free Pascal Compiler.

## Compilação e execução

Abra `project1.lpi` no Lazarus e execute `Executar > Executar`. No Linux, Lazarus pode ser instalado pelo gerenciador de pacotes da distribuição:

```bash
sudo apt install lazarus
```

No Windows, o arquivo `project1.exe` já pode ser utilizado diretamente.
