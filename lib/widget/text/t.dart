import 'package:flutter/material.dart';

class TextWideget extends StatelessWidget {
  const TextWideget({
    super.key,
    required this.text,
    this.textColor = Colors.white,
    this.textSize  = 16
  });
  final String text;
  final Color? textColor;
  final double textSize; 
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
      style: TextStyle(
        fontSize: textSize,
        fontWeight: FontWeight.w500,
        color: textColor,
      ),
    );
  }
}
