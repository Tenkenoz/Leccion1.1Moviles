import 'package:flutter/material.dart';
import '../controller/controller_compania.dart';


class LabelText extends StatelessWidget{
  final String text;
  const LabelText({super.key, required this.text});
  @override
  Widget build(BuildContext context) => Text(text, style: const TextStyle(fontSize: 20));
}

class NumberFiled extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  NumberFiled({super.key, required this.controller, required this.hint});
  // constructor
  @override
  Widget build(BuildContext context)=> TextField(
    controller: controller,
    keyboardType: TextInputType.number,
    decoration: InputDecoration(
      labelText: hint,
      border: OutlineInputBorder(),
    ),
  );

}

//boton
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  PrimaryButton({super.key, required this.text, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(text),
    );
  }
}

//2. Resultado
class ResultText extends StatelessWidget {
  final String text;
  const ResultText({super.key, required this.text});
  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold));
}

//Molecula
class SueldoInput extends StatelessWidget{
  final TextEditingController edad,antiguedad;
  SueldoInput({super.key, required this.edad, required this.antiguedad});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: NumberFiled(controller: edad, hint: 'Edad')),
        SizedBox(width: 10),
        Expanded(child: NumberFiled(controller: antiguedad, hint: 'Antiguedad')),
      ],
    );
  }
}

//organismo
class SueldoControlador extends StatefulWidget {

  @override
  State<SueldoControlador> createState() => _SueldoControladorState();
}

class _SueldoControladorState extends State<SueldoControlador> {
  final edad = TextEditingController();
  final antiguedad = TextEditingController();
  final controller = SueldoEmpleado_controller();
  String result = '';
  void _calcularSueldo() {
    setState(() {
      result = controller.calcular(edad.text, antiguedad.text);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(20),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            LabelText(text: 'Calculadora de Sueldo'),
            SizedBox(height: 20),
            SueldoInput(edad: edad, antiguedad: antiguedad),
            SizedBox(height: 20),
            PrimaryButton(text: 'Calcular Sueldo', onPressed: _calcularSueldo),
            SizedBox(height: 20),
            ResultText(text: result),
          ],
        ),
      ),
    );
  }
}

class SueldoApp extends StatelessWidget {
  SueldoApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Calculadora de sueldo'),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: SueldoControlador(),
        ),
      ),
    );
  }
}
