import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CalButton extends StatelessWidget {
  final Function callBack;
  final String text;
  final double textSize;
  final Color backButton;

  const CalButton({
    super.key,
    required this.callBack,
    required this.text,
    this.textSize = 28,
    this.backButton = Colors.blueGrey,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      child: SizedBox(
        width: 65,
        height: 65,
        child: TextButton(
          onPressed: () {
            callBack(text);
          },
          style: TextButton.styleFrom(
            backgroundColor: backButton,
            foregroundColor: Colors.white,
            padding: EdgeInsets.all(10),
            textStyle: TextStyle(fontSize: 20),
          ),
          child: Text(
            text,
            style: GoogleFonts.sail(
              textStyle: TextStyle(fontSize: textSize, color: Colors.black),
            ),
          ),
        ),
      ),
    );
  }
}
