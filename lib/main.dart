import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraApp());
}

class CalculadoraApp extends StatelessWidget {
  const CalculadoraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const Calculadora(),
    );
  }
}

class Calculadora extends StatefulWidget {
  const Calculadora({super.key});

  @override
  State<Calculadora> createState() => _CalculadoraState();
}

class _CalculadoraState extends State<Calculadora> {
  String output = "0";

  String _internalOutput = "0";
  double _num1 = 0.0;
  double _num2 = 0.0;
  String _operador = "";
  bool _novaEntrada = false;

  void _botaoPressionado(String textoBotao) {

    // Lógica para limpar
    if (textoBotao == "C") {
      _internalOutput = "0";
      _num1 = 0.0;
      _num2 = 0.0;
      _operador = "";
      _novaEntrada = false; // Reseta a flag

      // Lógica para operadores
    } else if (textoBotao == "+" || textoBotao == "-" || textoBotao == "x" || textoBotao == "÷") {
      _num1 = double.parse(_internalOutput);
      _operador = textoBotao;
      _novaEntrada = true;

      // Lógica para o sinal de igual
    } else if (textoBotao == "=") {
      if (_operador.isNotEmpty) {
        _num2 = double.parse(_internalOutput);

        if (_operador == "+") {
          _internalOutput = (_num1 + _num2).toString();
        }
        if (_operador == "-") {
          _internalOutput = (_num1 - _num2).toString();
        }
        if (_operador == "x") {
          _internalOutput = (_num1 * _num2).toString();
        }
        if (_operador == "÷") {
          if (_num2 == 0) {
            _internalOutput = "Erro"; // Trata divisão por zero
          } else {
            _internalOutput = (_num1 / _num2).toString();
          }
        }
        _num1 = 0.0;
        _num2 = 0.0;
        _operador = "";
        _novaEntrada = true; // Permite iniciar novo cálculo após o resultado
      }

      // Lógica para entrada de números e ponto decimal
    } else {
      if (_novaEntrada) {
        _internalOutput = textoBotao == "." ? "0." : textoBotao;
        _novaEntrada = false;
      } else {
        if (textoBotao == ".") {
          if (!_internalOutput.contains(".")) {
            _internalOutput += textoBotao;
          }
        } else {
          if (_internalOutput == "0") {
            _internalOutput = textoBotao;
          } else {
            _internalOutput += textoBotao;
          }
        }
      }
    }

    // Atualização da Interface
    setState(() {
      if (_internalOutput == "Erro") {
        output = "Erro";
      } else {
        // Remove ".0" de inteiros
        double valor = double.parse(_internalOutput);
        if (valor.truncateToDouble() == valor) {
          output = valor.truncate().toString();
        } else {
          // Evitar números muito longos no visor
          output = double.parse(valor.toStringAsPrecision(10)).toString();
        }
      }
    });
  }

  // Construir os botões (sem alterações)
  Widget _construirBotao(String textoBotao, {Color cor = Colors.pinkAccent, int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Container(
        margin: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: cor,
            padding: const EdgeInsets.all(24.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
          ),
          child: Text(
            textoBotao,
            style: const TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold, color: Colors.black),
          ),
          onPressed: () => _botaoPressionado(textoBotao),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculadora Flutter"),
        backgroundColor: Colors.white,
      ),
      body: Container(
        color: Colors.white,
        child: Column(
          children: <Widget>[
            // Visor
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(
                  vertical: 24.0,
                  horizontal: 12.0,
                ),
                child: Text(
                  output,
                  style: const TextStyle(
                    fontSize: 68.0,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            const Divider(height: 1, color: Colors.grey),

            // Teclado
            Column(
              children: [
                Row(
                  children: <Widget>[
                    _construirBotao("C", cor: Colors.deepPurpleAccent),
                    _construirBotao("÷", cor: Colors.blue),
                  ],
                ),
                Row(
                  children: <Widget>[
                    _construirBotao("7"),
                    _construirBotao("8"),
                    _construirBotao("9"),
                    _construirBotao("x", cor: Colors.blue),
                  ],
                ),
                Row(
                  children: <Widget>[
                    _construirBotao("4"),
                    _construirBotao("5"),
                    _construirBotao("6"),
                    _construirBotao("-", cor: Colors.blue),
                  ],
                ),
                Row(
                  children: <Widget>[
                    _construirBotao("1"),
                    _construirBotao("2"),
                    _construirBotao("3"),
                    _construirBotao("+", cor: Colors.blue),
                  ],
                ),
                Row(
                  children: <Widget>[
                    _construirBotao("0", flex: 2),
                    _construirBotao("."),
                    _construirBotao("=", cor: Colors.deepPurpleAccent),
                  ],
                ),
                const SizedBox(height: 10)
              ],
            )
          ],
        ),
      ),
    );
  }
}