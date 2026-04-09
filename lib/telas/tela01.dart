import 'package:prova/main.dart';
import 'package:flutter/material.dart';
import 'package:prova/home.dart';
import 'package:prova/widgets/meutexto.dart';
import 'package:prova/widgets/input.dart';
import 'package:prova/widgets/botoes.dart';


class Tela01 extends StatefulWidget {
  const Tela01({super.key});

  @override
  State<Tela01> createState() => _Tela01State();
}

class _Tela01State extends State<Tela01> {
  final TextEditingController _transporteCtrl = TextEditingController();
  final TextEditingController _moveisCtrl = TextEditingController();
  final TextEditingController _embalagemCtrl = TextEditingController();
  final TextEditingController _seguroCtrl = TextEditingController();
  final TextEditingController _depositoCtrl = TextEditingController();

  double? _total;

  _calcular(){
    final transporte = double.tryParse(_transporteCtrl.text) ?? 0;
    final moveis = double.tryParse(_moveisCtrl.text) ?? 0;
    final embalagem = double.tryParse(_embalagemCtrl.text) ?? 0;
    final seguro = double.tryParse(_seguroCtrl.text) ?? 0;
    final deposito = double.tryParse(_depositoCtrl.text) ?? 0;

    setState(() {
      _total = transporte +moveis+embalagem+seguro+deposito;
    });
  }
  _body(){
    return SingleChildScrollView(
      child: Container(
        child: Column(
          children: [

            Row(
              children: [
                Expanded(child: InputTextos('Transporte', 'RS: 0,00', controller: _transporteCtrl)),
                Expanded(child: InputTextos('Móveis', 'RS: 0,00', controller: _moveisCtrl))
              ]
            ),
            Row(
              children: [
                Expanded(child: InputTextos('Embalagem', 'RS: 0,00', controller: _embalagemCtrl)),
                Expanded(child: InputTextos('Seguro', 'RS: 0,00', controller: _seguroCtrl)),
              ],
            ),
            Row(
              children: [
                Expanded(child: InputTextos('Depósito de Garantia', 'RS: 0,00', controller: _depositoCtrl)),
              ],
            ),
            Botoes('Calcular Total', onPressed: _calcular),
            
            if(_total!=null)
              MeuTexto('Custo total: RS: ${_total!.toStringAsFixed(2)}', Colors.green),
          ],
        ),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculo de mudança residencial"), backgroundColor: Colors.green,),
      body: _body(),
    );
  }
}
