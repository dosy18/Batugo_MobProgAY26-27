import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
<<<<<<< HEAD
  const CustomText({
    super.key,
    required this.text,
    required this.fontSize,
    required this.color,
    this.fontFamily = 'Frutiger',
    this.fontWeight = FontWeight.normal,
    this.textAlign = TextAlign.left,
    this.letterSpacing = 0,
    this.fontStyle = FontStyle.normal,
  });

  final String text;
  final double fontSize, letterSpacing;
  final Color color;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final String fontFamily;
  final FontStyle fontStyle;

=======
  final String text;
  final Color color;
  final double fontSize;
  final FontWeight fontWeight;
  final FontStyle? fontStyle;

  const CustomText({
    super.key,
    required this.text,
    this.color = Colors.black,
    this.fontSize = 14,
    this.fontWeight = FontWeight.normal,
    this.fontStyle,
  });

>>>>>>> 7b76812 (Initial Flutter commit)
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
<<<<<<< HEAD
      textAlign: textAlign,
      style: TextStyle(
        fontFamily: fontFamily,
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
        letterSpacing: letterSpacing,
      ),
    );
  }
}
=======
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        fontStyle: fontStyle,
      ),
    );
  }
}
>>>>>>> 7b76812 (Initial Flutter commit)
