import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class CardInfo extends StatelessWidget {
  const CardInfo({super.key, this.onTap, this.dataCard});

  final dynamic dataCard;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: Row(
          children: [
            SvgPicture.asset('assest/svgs/Mastercard.svg'),
            Gap(10),
            //CustomText(text: '${dataCard['cvvCode']}', isblack: false,size: 9,),
          ],
        ), 
      ),
    );
  }
}