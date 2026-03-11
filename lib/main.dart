import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(title: 'IMC', home: APP()));
}

class APP extends StatefulWidget {
  const APP({super.key});

  @override
  State<APP> createState() => _APPState();
}

class _APPState extends State<APP> {
  String? nome;
  double peso = 0.0;
  double altura = 0.0;
  double imc = 0.0;
  String? resultado;

void calcularIMC(){
  imc = peso / (altura * altura);
  if(imc < 18.5){
    resultado = "$nome, seu IMC é $imc, você está abaixo do peso.";
  } else if(imc >= 18.5 && imc < 25){
    resultado = "$nome, seu IMC é $imc, você está com o peso normal.";
  } else if(imc >= 25 && imc < 30){
    resultado = "$nome, seu IMC é $imc, você está com sobrepeso.";
  } else if(imc >= 30 && imc < 35){
    resultado = "$nome, seu IMC é $imc, você está com obesidade grau I.";
  } }

  void alert(BuildContext context, String msg) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Mensagem"),
          content: Text(msg),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text("Ok"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 20.0,
            children: [
              Text("Índice de Massa Corpórea", style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.pink)),
              TextField(decoration: InputDecoration(labelText: "Nome"),onChanged: (value) {
                nome = value;
              },),
              TextField(decoration: InputDecoration(labelText: "Peso"),onChanged: (value) {
                peso = double.parse(value);
              },),
              TextField(decoration: InputDecoration(labelText: "Altura"),onChanged: (value) {
                altura = double.parse(value);
              },),
              ElevatedButton(
                onPressed: () {
                  calcularIMC();
                  alert(context, "$resultado.");
                },
                child: Text("Calcular IMC"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
