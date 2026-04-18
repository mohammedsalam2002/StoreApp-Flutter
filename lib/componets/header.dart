import 'package:flutter/material.dart';
import 'package:stor_project/componets/custom_text.dart';

class Header extends StatelessWidget {
  const Header({
    super.key,
    required this.isblackk,
    required this.title,
    this.sizee = 30
    });

  final bool isblackk;
  final String title;
  final double sizee;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomText(
          text: title.toUpperCase(), isblack: isblackk,
          textAlign: TextAlign.center,letterSpacing: 4,
          size: sizee,
        ),
        SizedBox(width: 200,child: Image.asset('assest/svgs/line.png',color: Colors.black,))
      ],
    );
  }
}