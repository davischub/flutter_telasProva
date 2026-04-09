import 'package:flutter/material.dart';
import 'telas/tela01.dart';
import 'telas/tela02.dart';
import 'telas/tela03.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  _abrirTela(ctx, page) {
    Navigator.push(ctx, MaterialPageRoute(
        builder: (BuildContext context) {
          return page;
        }
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text('Menu Principal'),
        actions: [

          IconButton(
            icon: Icon(Icons.one_k_rounded),
            onPressed: () {
              _abrirTela(context, Tela01());
            },
          ),

          IconButton(
          icon: Icon(Icons.two_k_outlined),
            onPressed: () {
              _abrirTela(context, Tela02());
            },
          ),

          IconButton(
          icon: Icon(Icons.three_k_outlined),
            onPressed: () {
              _abrirTela(context, Tela03());
            },
          ),

        ],
      ),
    );
  }
}