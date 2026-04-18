import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:stor_project/componets/custom_text1.dart';
import 'package:stor_project/screens/place_order.dart';

class ShopingMethod extends StatelessWidget {
  const ShopingMethod({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText1(
          text: 'Shipping Method'.toUpperCase(),
          color: Colors.grey.shade500,
        ),
        Gap(5),
        // Pickup at store
        addbutton('Pickup at store', Icons.keyboard_arrow_down, true),
        Gap(40),
        
      ],
    );
  }
}