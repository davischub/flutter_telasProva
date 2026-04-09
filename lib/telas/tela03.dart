import 'package:prova/main.dart';
import 'package:flutter/material.dart';
import 'package:prova/home.dart';
import 'package:prova/widgets/meutexto.dart';
import 'package:prova/widgets/input.dart';
import 'package:prova/widgets/botoes.dart';

class Tela03 extends StatefulWidget {
  const Tela03({super.key});

  @override
  State<Tela03> createState() => _Tela03State();
}

class _Tela03State extends State<Tela03> {
  final TextEditingController _valorCombustaoCtrl = TextEditingController();
  final TextEditingController _valorEletricoCtrl = TextEditingController();
  final TextEditingController _gastoCombCtrl = TextEditingController();
  final TextEditingController _gastoEletCtrl = TextEditingController();
  final TextEditingController _kmAnoCtrl = TextEditingController();

  List<Map<String, double>> _resultados = [];

  _calcular() {
    final valorComb = double.tryParse(_valorCombustaoCtrl.text) ?? 0;
    final valorElet = double.tryParse(_valorEletricoCtrl.text) ?? 0;
    final gastoComb = double.tryParse(_gastoCombCtrl.text) ?? 0;
    final gastoElet = double.tryParse(_gastoEletCtrl.text) ?? 0;
    final kmAno = double.tryParse(_kmAnoCtrl.text) ?? 0;

    List<Map<String, double>> lista = [];

    for (int ano = 1; ano <= 7; ano++) {
      final custoComb = valorComb + (gastoComb * kmAno * ano);
      final custoElet = valorElet + ((gastoElet / 5) * kmAno * ano);

      lista.add({
        'ano': ano.toDouble(),
        'combustao': custoComb,
        'eletrico': custoElet,
      });
    }
    setState(() {
      _resultados = lista;
    });
  }

  _body() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(16),
          child: Column(
            children: [
              MeuTexto('Comparador de Carros', Colors.black),
              Row(
                children: [
                  Expanded(child: InputTextos('Valor Combustão', 'RS: 0,00',
                      controller: _valorCombustaoCtrl)),
                  Expanded(child: InputTextos('Valor Elétrico', 'RS: 0,00',
                      controller: _valorEletricoCtrl)),
                ],
              ),
              Row(
                children: [
                  Expanded(child: InputTextos(
                      'Gasolina/km', 'RS: 0,00', controller: _gastoCombCtrl)),
                  Expanded(child: InputTextos(
                      'Energia/km', 'RS: 0,00', controller: _gastoEletCtrl)),
                ],
              ),

              Row(
                children: [
                  Expanded(child: InputTextos(
                      'KM por ano', '0 km', controller: _kmAnoCtrl)),
                ],
              ),
              SizedBox(height: 16),
              Botoes('Calcular', onPressed: _calcular),

            ],
          ),
        ),

        if (_resultados.isNotEmpty)
          Expanded(
            child: ListView.builder(
              itemCount: _resultados.length,
              itemBuilder: (context, index) {
                final item = _resultados[index];
                final ano = item['ano']!.toInt();
                final combust = item['combustao']!;
                final eletrico = item['eletrico']!;

                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      children: [

                        MeuTexto('Ano $ano', Colors.black),
                        SizedBox(height: 8),

                        Row(
                          children: [
                            Expanded(
                                child: MeuTexto('Combustão:', Colors.black)),
                            Expanded(child: MeuTexto(
                                'RS: ${combust.toStringAsFixed(2)}',
                                Colors.black)),
                          ],
                        ),

                        Row(
                          children: [
                            Expanded(
                                child: MeuTexto('Elétrico:', Colors.black)),
                            Expanded(child: MeuTexto(
                                'RS: ${eletrico.toStringAsFixed(2)}',
                                Colors.green)),
                          ],
                        ),

                      ],
                    ),
                  ),
                );
              },
            ),
          ),

      ],
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('Carro Eletrico x Combustão')
      ),
      body: _body(),
    );
  }
}



