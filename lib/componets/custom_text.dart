import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  
  const CustomText({
    super.key,
    required this.text,
    required this.isblack,
    this.size = 16,
    this.color = Colors.white,
    this.weight = FontWeight.normal,
    this.max = 1,
    this.height = 1,
    this.textAlign = TextAlign.start,
    this.letterSpacing = 1,
  });
  final bool isblack;
  final String text;
  final double size;
  final FontWeight weight;
  final Color color;
  final int max;
  final double height;
  final TextAlign textAlign;
  final double letterSpacing;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: max,
      textAlign: textAlign,
      style: TextStyle(
        fontSize: size,
        fontFamily: 'TenorSans',
        fontWeight: weight,
        color: isblack?   Colors.white:Colors.black,
        height: height,
        letterSpacing: letterSpacing,
        overflow: TextOverflow.ellipsis, // لو كان النص طويل يعطي ثلاثه نقاط
      ),
    );
  }
}