import 'package:flutter/material.dart';

class CustomTextFiled extends StatelessWidget {
  const CustomTextFiled({
    super.key, 
    required this.controller, 
    required this.label
  });

  final String label;
  final TextEditingController controller; //يتحكم بالقيمة داخل حقل النص

  @override
  Widget build(BuildContext context) {
    return TextFormField(
        // ربط TextFormField بالـ controller حتى نقرأ ونكتب النص بداخله
        controller: controller,
        validator: (v){
          if (v == null|| v.trim().isEmpty) {
            return 'Wrong';
          }
          return null;
        },
        decoration: InputDecoration(
          hintText: label, 
          hintStyle: TextStyle(
            fontFamily: 'TenorSans',
            color: Colors.grey.shade700, // text color
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey.shade700), 
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.blue,width: 2)
        ),
      ),
    );
  }
}