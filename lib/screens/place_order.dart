import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:stor_project/componets/address_info.dart';
import 'package:stor_project/componets/cart_widget.dart';
import 'package:stor_project/componets/custom_appbar.dart';
import 'package:stor_project/componets/custom_button.dart';
import 'package:stor_project/componets/custom_text.dart';
import 'package:stor_project/componets/custom_text1.dart';
import 'package:stor_project/componets/dailog.dart';
import 'package:stor_project/componets/header.dart';
import 'package:stor_project/componets/shoping_method.dart';
import 'package:stor_project/screens/add_adress.dart';
import 'package:stor_project/screens/add_card.dart';

class PlaceOrder extends StatefulWidget {
  const PlaceOrder({
    super.key,
    required this.image,
    required this.name,
    required this.descreption,
    required this.qty,
    required this.total,
    required this.price,
  });

  final String image;
  final String name;
  final String descreption;
  final double qty;
  final double total;
  final double price;

  @override
  State<PlaceOrder> createState() => _PlaceOrderState();
}

class _PlaceOrderState extends State<PlaceOrder> {
  dynamic _savedAddress;
  dynamic _savedCard;
  late double selectedQty = 1;

  // جلب قيمة ال qty عدد المنتج الى هذه الكلاس
  @override
  void initState() {
    selectedQty = widget.qty;
    super.initState();
  }

  // this function for route to addAddress page and return the Data
  void _openAddress(context) async {
    final addressData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => AddAdress()),
    );

    if (addressData != null) {
      setState(() {
        _savedAddress = addressData;
      });
    }
  }

  // this fucntion for edit data from addAddress page and return newData
  void _editAdress(context) async {
    final newData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => AddAdress(editData: _savedAddress)),
    );

    setState(() {
      _savedAddress = newData;
    });
  }

  // function for add the card
  void _openCard(context) async {
    final cardData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => AddCard()),
    );
    if (cardData != null) {
      setState(() {
        _savedCard = cardData;
      });
    }
  }
  
  // function for edit the card
  void _editCard(context) async {
    final newData = await Navigator.push(
      context,
      MaterialPageRoute(builder: (c) => AddCard(editData: _savedCard)),
    );

    setState(() {
      _savedCard = newData;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isblack = false;
    
    return Scaffold(
      appBar: CustomAppbar(isblackk: isblack),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(20),
            Center(child: Header(isblackk: false, title: "checkout")),
            Gap(20),
            
            // Shipping adres
            _savedAddress != null ? SizedBox.shrink() 
            : CustomText1(
              text: "Shipping adress".toUpperCase(),
              color: Colors.grey.shade500,
            ),

            // Edit Address
            _savedAddress != null
                ? AddressInfo(
                    savedAddress: _savedAddress,
                    onTapp: () => _editAdress(context),
                  )
                : SizedBox.shrink(),

            // ADD Adress
            _savedAddress == null
                ? GestureDetector(
                    onTap: () {
                      _openAddress(context);
                    },
                    child: addbutton('Add shipping adress', Icons.add, false),
                  )
                : SizedBox.shrink(),
            Gap(10),

            // Shipping Method
            _savedAddress != null && _savedCard != null ? SizedBox.shrink() : ShopingMethod(),

            // Payment method
            _savedCard != null ? SizedBox.shrink()
             : CustomText1(
              text: "Payment method".toUpperCase().toUpperCase(),
              color: Colors.grey.shade500,
            ),
            
            // Add card
            Gap(5),
            _savedCard == null
                ? GestureDetector(
                    onTap: () => _openCard(context),
                    child: addbutton(
                      'Select payment method',
                      Icons.keyboard_arrow_down,
                      false,
                    ),
                  )
                : GestureDetector(
                    onTap: () => _editCard(context), // Her for function editing
                    child: Column(
                      children: [
                        Gap(5),
                        Divider(),
                        Row(
                          children: [
                            SvgPicture.asset('assest/svgs/Mastercard.svg'),
                            Gap(5),
                            CustomText(
                              text:
                                  'Master Card ending •••${_savedCard['cardNumber'].toString().substring(_savedCard['cardNumber'].length - 2)}',
                              isblack: isblack,
                            ),
                            Spacer(),
                            Icon(Icons.arrow_forward_ios_outlined),
                          ],
                        ),
                        Gap(5),
                        Divider(),
                      ],
                    ),
                  ),
            Gap(5),


            (_savedAddress != null && _savedCard != null) ? CartWidget(
              image: widget.image,
              name: widget.name,
              price: widget.price,
              descrp: widget.descreption,
              qty: widget.qty,
              onChanged: (qty) => setState(() { selectedQty = qty;})
            ): SizedBox.shrink(),
            


            Spacer(),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomText(text: "Est. Total", isblack: isblack),
                CustomText(
                  text: "\$ ${(widget.price * selectedQty).toStringAsFixed(2)}",
                  isblack: isblack,
                ),
              ],
            ),
            Gap(30),
          ],
        ),
      ),

    bottomNavigationBar: _savedAddress != null && _savedCard != null
        ? CustomButton(
            name: "checkout".toUpperCase(),
            isSvg: false,
            onTap: () {
              showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) {
                  return Dialog(child: CustomDailog());
                },
              );
            },
          )
        : CustomButton(
            name: "Place order".toUpperCase(),
            isSvg: true,
            onTap: () {},
          ),
    );
  }
}


Widget addbutton(text, icon, isfree) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
    height: 40,
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      //border: BoxBorder.all(),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      children: [
        CustomText1(text: text, color: Colors.black54),
        Spacer(),
        isfree
            ? CustomText1(text: "free".toUpperCase(), color: Colors.black54)
            : SizedBox.shrink(),
        Gap(10),
        Icon(icon, color: Colors.black54, size: 26),
      ],
    ),
  );
}
