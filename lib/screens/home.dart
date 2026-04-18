import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

//internal
import 'package:stor_project/componets/custom_appbar.dart';
import 'package:stor_project/componets/custom_text.dart';
import 'package:stor_project/core/colors.dart';
import 'package:stor_project/models/cover_model.dart';
import 'package:stor_project/models/product_models.dart';
import 'package:stor_project/screens/checkout.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isblackk = true;
    return Scaffold(
      backgroundColor: isblackk
          ? AppColors.primaryColorblack
          // ignore: dead_code
          : AppColors.primaryColorwhite,

      appBar: CustomAppbar(isblackk: isblackk),

      body: Stack(
        children: [
          // ----------  texts ---------
          Positioned(
            top: 10,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              color: isblackk
                  ? Colors.white
                  // ignore: dead_code
                  : const Color.fromARGB(255, 236, 17, 17),
              'assest/texts/10.svg',
            ),
          ),
          Positioned(
            top: 40,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              // ignore: dead_code
              color: isblackk ? Colors.white : Colors.black,
              'assest/texts/October.svg',
            ),
          ),
          Positioned(
            top: 85,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              // ignore: dead_code
              color: isblackk ? Colors.white : Colors.black,
              'assest/texts/Collection.svg',
            ),
          ),

          SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(15),  
                  child: Column(
                    children: [
                      Gap(120),
                      Image.asset('assest/cover/cover1.png'),
                      Gap(20),
                      // ---- Products -----
                      GridView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,

                        /* مفيد جدًا إذا وضعتها داخل عمود (Column) أو داخل ScrollView آخر حتى ما تحصل مشاكل مثل:
                                          // Vertical viewport was given unbounded height تم منح منفذ العرض الرأسي ارتفاعًا غير محدود*/
                        physics:
                          NeverScrollableScrollPhysics(), // "عطّل التمرير تمامًا، ولا تسمح للمستخدم أن يحرك القائمة أو الشبكة يدويًا."
                        itemCount: ProductModels.products.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          // تقسيم الشبكه
                          crossAxisCount: 2,
                          mainAxisSpacing: 0,
                          crossAxisSpacing: 15,
                          childAspectRatio:
                              0.50, // إذا كان عرض العنصر = 100، ارتفاعه سيكون 200 (لأن 100 ÷ 200 = 0.5).
                        ),
                        itemBuilder: (context, index) {
                          final item = ProductModels.products[index];
                          return GestureDetector(
                            onTap: () => Navigator.push(context, MaterialPageRoute(
                              builder: (c)=> Checkout(
                                  image: item.image,
                                  name: item.name, 
                                  price: item.price, 
                                  descrp: item.description)
                              )
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(item.image),
                                Gap(10),
                                // from file custom_text
                                CustomText(isblack: isblackk, text: item.name),
                                CustomText(
                                  isblack: isblackk,
                                  text: item.description,
                                  size: 14,
                                  color: Colors.grey,
                                ),
                                Gap(10),
                                CustomText(
                                  isblack: isblackk,
                                  text: '${item.price.toString()}\$',
                                  color: const Color.fromARGB(255, 97, 255, 34),
                                  size: 18,
                                ),
                              ],
                            ),
                          );
                        },
                      ),

                      Gap(20),

                      CustomText(
                        isblack: isblackk,
                        text: 'You may also like'.toUpperCase(),
                        size: 26,
                      ),
                      Image.asset('assest/svgs/line.png', width: 200),

                      Gap(10),
                      //------ Covers ------
                      SizedBox(
                        height: 300,
                        child: ListView.builder(
                          physics: BouncingScrollPhysics(),
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemCount: CoverModel.covers.length,
                          itemBuilder: (context, index) {
                            final item = CoverModel.covers[index];
                            return Padding(
                              padding: const EdgeInsets.all(5.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(item.image, height: 250),
                                  Gap(5),
                                  CustomText(
                                    isblack: isblackk,
                                    text: item.name.toUpperCase(),
                                    size: 14,
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),

                      Gap(40),
                      about(isblackk),
                    ],
                  ),
                ),
                copyright(isblackk),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

Widget copyright(isblackk) {
  return Container(
    height: 50,
    color: isblackk ? Colors.black : Colors.white60,
    width: double.infinity,
    alignment: Alignment.center,
    child: CustomText(
      isblack: isblackk,
      text: 'Copyright© OpenUI All Rights Reserved',
      textAlign: TextAlign.center,
      size: 14,
    ),
  );
}

Widget about(isblackk) {
  return Container(
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.facebook, color: isblackk ? Colors.white : Colors.black),
            Gap(30),
            Icon(Icons.home, color: isblackk ? Colors.white : Colors.black),
            Gap(30),
            Icon(Icons.search, color: isblackk ? Colors.white : Colors.black),
          ],
        ),
        Gap(10),
        Image.asset(
          color: isblackk ? Colors.white : Colors.black,
          "assest/svgs/line.png",
          width: 200,
        ),
        Gap(30),
        CustomText(
          isblack: isblackk,
          text:
              'support@openui.design\n +60 825 876  \n08:00 - 22:00 - Everyday',
          max: 3,
          height: 3,
          textAlign: TextAlign.center,
        ),
        Gap(20),
        Image.asset(
          color: isblackk ? Colors.white : Colors.black,
          "assest/svgs/line.png",
          width: 200,
        ),
        Gap(50),
        CustomText(isblack: isblackk, text: 'About   Contact    Blog'),
        Gap(30),
      ],
    ),
  );
}


