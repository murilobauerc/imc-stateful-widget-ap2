# imc-stateful-widget-ap2

Aplicação Flutter que calcula o Índice de Massa Corporal (IMC). Desenvolvida com **StatefulWidgets** para gerenciamento de estado, seguindo o protótipo em 3 telas: entrada de dados, resultado do IMC e categorias de IMC.

## Funcionalidades

- Entrada de peso (kg) e altura (cm) com teclado numérico customizado
- Seleção de gênero (Male/Female)
- Cálculo do IMC: `IMC = peso / (altura em m)²`
- Exibição do resultado com classificação (Underweight, Normal, Overweight, Obesity)
- Tela informativa com as faixas de IMC
- Validação de entradas (evita divisão por zero e valores inválidos)

## Como rodar

```bash
cd imc-stateful-widget-ap2
flutter pub get
flutter run
```

Para executar os testes unitários:

```bash
flutter test
```
---