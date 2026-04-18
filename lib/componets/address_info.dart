import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:stor_project/componets/custom_text1.dart';

class AddressInfo extends StatelessWidget {
  const AddressInfo({
    super.key,
    this.savedAddress,
    this.onTapp
    
    });
  
  final dynamic savedAddress;
  final Function()? onTapp;
  
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapp,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText1(
                  text:
                      '${savedAddress['first']} ${savedAddress['last']}',
                  color: Colors.black,
                  size: 20,
                ),
                Gap(10),
                CustomText1(
                  text: '${savedAddress['address']}',
                  color: Colors.black54,
                  size: 14,
                ),
                Gap(10),
                CustomText1(
                  text:
                      '${savedAddress['city']} ${savedAddress['state']} ${savedAddress['zip']}',
                  color: Colors.black54,
                  size: 14,
                ),
                Gap(10),
                CustomText1(
                  text: '${savedAddress['phone']}',
                  color: Colors.black54,
                  size: 14,
                ),
              ],
            ),
            Icon(
              Icons.arrow_forward_ios_outlined,
            ),
          ],
        ),
      ),
    );
  }
}