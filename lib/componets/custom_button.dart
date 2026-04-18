import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:stor_project/componets/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.name,
    required this.isSvg, 
    required this.onTap,
  });

  final String name;
  final bool isSvg;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.black,
        ),
        child:Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            isSvg? SvgPicture.asset('assest/svgs/shopping bag.svg')
            : SizedBox.shrink(), // يعني كأنه "فراغ شفاف" ما يأخذ أي مساحة في التصميم. صفر * صغر
            Gap(10),
            CustomText(text: name.toUpperCase(), isblack: true,size: 16,),
          ],
        )
      ),
    ); 
  }
}