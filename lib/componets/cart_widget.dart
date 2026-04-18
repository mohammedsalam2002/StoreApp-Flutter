import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:stor_project/componets/custom_text.dart';

class CartWidget extends StatefulWidget {
  const CartWidget({
    super.key, 
    required this.image, 
    required this.name, 
    required this.price, 
    required this.descrp, 
    required this.onChanged, 
    required this.qty
  });

  final String image;
  final String name;
  final double price;
  final String descrp;
  final double qty;
  final Function(double) onChanged;

  @override
  State<CartWidget> createState() => _CartWidgetState();
}

class _CartWidgetState extends State<CartWidget> {
  final bool isblack = false;
  late double number;

  @override
  void initState() {   // نستخدم هذه الداله لتمرير المتغيرات الى الكلاس الثاني 
    number = 1;
    number = widget.qty;    /// هنا حافظنا على القيمه للصفحه الثانيه
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;   // هذه الخطوه هي للتعامل مع احجام الشاشات المختلفه
    return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(widget.image,width: 120,),
          Gap(5),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(20),
              CustomText(text: widget.name.toUpperCase(), isblack: isblack,letterSpacing: 4,),
              Gap(5),
              SizedBox(
                width: size.width * 0.5,  // هذه من ال MediaQurey
                child: CustomText(
                  text: widget.descrp.toUpperCase() ,isblack: isblack,size: 11,),
              ),
              Gap(30),
              Row(
                children: [
                  qty((){
                    setState(() {
                      if (number > 1) {
                        number--;
                        widget.onChanged(number);
                      }
                    });
                  },'assest/svgs/min.svg'),
                  Gap(12),
                  CustomText(text: (number.toInt()).toString() ,isblack: isblack,size: 14,weight: FontWeight.bold,),
                  Gap(12),
                  qty((){
                    setState(() {
                      number++;
                      widget.onChanged(number);
                    });
                  },'assest/svgs/plus.svg'),
                ],
              ),
              Gap(10),
              Text('\$${widget.price}',style: TextStyle(color:Colors.red,fontSize: 20,fontFamily: 'TenorSans',),),
            ],
          ),
        ],
      );
  }
}


Widget qty(onTap,svg){
return GestureDetector(
    onTap:onTap,
    child:Container(
      padding: EdgeInsets.all(3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: BoxBorder.all(color: Colors.grey.shade400,width: 2)
      ),
      child: SvgPicture.asset(svg),
    ), 
  );
}