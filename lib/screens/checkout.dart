import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:stor_project/componets/cart_widget.dart';
import 'package:stor_project/componets/custom_appbar.dart';
import 'package:stor_project/componets/custom_button.dart';
import 'package:stor_project/componets/custom_text.dart';
import 'package:stor_project/componets/header.dart';
import 'package:stor_project/screens/place_order.dart';

class Checkout extends StatefulWidget {
  const Checkout({
    super.key, 
    required this.image, 
    required this.name, 
    required this.price, 
    required this.descrp,
  });

  final String image;
  final String name;
  final double price;
  final String descrp;

  @override
  State<Checkout> createState() => _CheckoutState();
}

class _CheckoutState extends State<Checkout> {
  double selctedQty = 1;
  final bool isblack = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(isblackk: isblack),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Gap(20),

            Header(isblackk: isblack, title: "checkout"),
            Gap(20),
            CartWidget(
              image: widget.image, 
              name: widget.name, 
              price: widget.price, 
              descrp: widget.descrp, 
              qty: selctedQty,
              onChanged: (double v ) {  
                setState(() {
                  selctedQty = v;
                });
              }, 
              
            ),
            
            promo(isblack),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(text: "Est. Total", isblack: isblack),
                CustomText(text: "\$ ${(widget.price * selctedQty).toStringAsFixed(2)}", isblack: isblack),
              ],
            ),
            Gap(30),  
          ],
        ),
      ),
      bottomNavigationBar: CustomButton(
        name: "checkout", 
        isSvg: true, 
        onTap: (){
          Navigator.push(context, MaterialPageRoute(builder: (c){
            return PlaceOrder(
              image: widget.image, 
              name: widget.name, 
              descreption: widget.descrp, 
              qty: selctedQty, 
              total: widget.price * selctedQty, 
              price: widget.price,
              );
          }));
        },
      ),
    );
  }
}


Widget promo(isblackk) {
  return Column(
    children: [
      Divider(),
      Row(
        children: [
          SvgPicture.asset('assest/svgs/promo.svg', width: 40),
          Gap(10),
          CustomText(text: "Add Promo Code", isblack: isblackk),
        ],
      ),
      Divider(),
      Row(
        children: [
          SvgPicture.asset('assest/svgs/delivery.svg', width: 30),
          Gap(18),
          CustomText(text: "Delivery", isblack: isblackk),
          Spacer(),
          CustomText(text: "FREE", isblack: isblackk),
        ],
      ),
      Divider(),
    ],
  );
}
