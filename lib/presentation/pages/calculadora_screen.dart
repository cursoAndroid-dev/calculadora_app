import 'package:calculadora_app/presentation/widgets/cal_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  String _history = "";
  String _expresion = "";

  void allClear(String text) {
    setState(() {
      _history = "";
      _expresion = "";
    });
  }

  void clear(String text) {
    setState(() {
      _expresion = "";
    });
  }

  void evaluar(String text) {
    Parser p = Parser();
    Expression exp = p.parse(_expresion);
    ContextModel cm = ContextModel();
    setState(() {
      _history = _expresion;
      _expresion = exp.evaluate(EvaluationType.REAL, cm).toString();
    });
  }

  void numClick(String text) {
    setState(() {
      _expresion += text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              alignment: Alignment(1, 0),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Text(
                  _history,
                  style: GoogleFonts.rubik(
                    textStyle: TextStyle(fontSize: 64, color: Colors.white),
                  ),
                ),
              ),
            ),
            Container(
              alignment: Alignment(1, 0),
              child: Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  _expresion,
                  style: GoogleFonts.rubik(
                    textStyle: TextStyle(fontSize: 48, color: Colors.white),
                  ),
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CalButton(
                  callBack: allClear,
                  text: "AC",
                  textSize: 20,
                  backButton: const Color.fromARGB(255, 161, 245, 150),
                ),
                CalButton(
                  callBack: clear,
                  text: "C",
                  textSize: 20,
                  backButton: const Color.fromARGB(255, 246, 114, 73),
                ),
                CalButton(callBack: numClick, text: "%", textSize: 40),
                CalButton(callBack: numClick, text: "*", textSize: 40),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CalButton(callBack: numClick, text: "9", textSize: 40),
                CalButton(callBack: numClick, text: "8", textSize: 40),
                CalButton(callBack: numClick, text: "7", textSize: 40),
                CalButton(callBack: numClick, text: "-", textSize: 40),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CalButton(callBack: numClick, text: "6", textSize: 40),
                CalButton(callBack: numClick, text: "5", textSize: 40),
                CalButton(callBack: numClick, text: "4", textSize: 40),
                CalButton(callBack: numClick, text: "+", textSize: 40),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CalButton(callBack: numClick, text: "3", textSize: 40),
                CalButton(callBack: numClick, text: "2", textSize: 40),
                CalButton(callBack: numClick, text: "1", textSize: 40),
                CalButton(callBack: numClick, text: "/", textSize: 40),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CalButton(callBack: numClick, text: ".", textSize: 40),
                CalButton(callBack: numClick, text: "0", textSize: 40),
                CalButton(callBack: numClick, text: "00", textSize: 40),
                CalButton(callBack: evaluar, text: "=", textSize: 40),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
