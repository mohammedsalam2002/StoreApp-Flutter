import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:stor_project/core/colors.dart';

//appBar من نوع 
//PreferredSizeWidget، لأنّه يحتاج إلى معرفة الحجم المفضل لهذا الشريط.

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget{
  const CustomAppbar({super.key,required this.isblackk});
  final bool isblackk;


  @override
  Size get preferredSize => const Size.fromHeight(80);   // اعطاء الححجم المتوقع لل appbar
  
  
  @override
  Widget build(BuildContext context) {
    bool isblack = isblackk;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: AppBar(
      
        backgroundColor: isblack ?AppColors.primaryColorblack: Colors.white,
        leading: SvgPicture.asset('assest/svgs/Menu.svg',color: isblack? Colors.white: AppColors.primaryColorblack),
        leadingWidth: 25,
        
        title: SvgPicture.asset('assest/logo/logo-bg.svg',color: isblack? Colors.white: AppColors.primaryColorblack,),
        centerTitle: true,
      
        actions: [
          IconButton(onPressed: (){
            if (isblack) {
              isblack = false;
            }else{
              isblack = true;
            }
            print(isblack);
          }, icon:isblack? Icon(Icons.radio_button_on):Icon(Icons.radio_button_off)),
          SvgPicture.asset('assest/svgs/Search.svg',color: isblack? Colors.white: AppColors.primaryColorblack),
          Gap(20),
          SvgPicture.asset('assest/svgs/shopping bag.svg',color: isblack? Colors.white: AppColors.primaryColorblack),
        ],
      ),
    );
  }
}