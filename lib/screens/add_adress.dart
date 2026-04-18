import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:stor_project/componets/custom_appbar.dart';
import 'package:stor_project/componets/custom_button.dart';
import 'package:stor_project/componets/custom_text_filed.dart';
import 'package:stor_project/componets/header.dart';

class AddAdress extends StatefulWidget {
  const AddAdress({super.key, this.editData});
  final dynamic editData;

  @override
  State<AddAdress> createState() => _AddAdressState();
}

class _AddAdressState extends State<AddAdress> {
  final firstNameConroller = TextEditingController();
  final lastNameConroller = TextEditingController();
  final adressConroller = TextEditingController();
  final cityConroller = TextEditingController();
  final stateConroller = TextEditingController();
  final zipConroller = TextEditingController();
  final phoneConroller = TextEditingController();

  /*
GlobalKey<FormState> = مفتاح (Key) خاص للتحكم في Form.

يستخدم حتى نقدر نربط بين الـ 
فورم والعمليات مثل التحقق 
(validate) أو الحفظ (save) أو إعادة التعيين (reset).

نمرره للـ Form عبر خاصية key:.
*/
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    super.dispose();
    firstNameConroller.dispose();
    lastNameConroller.dispose();
    adressConroller.dispose();
    cityConroller.dispose();
    stateConroller.dispose();
    zipConroller.dispose();
    phoneConroller.dispose();
  }

  @override
  void initState() {
    if (widget.editData != null) {
      firstNameConroller.text = widget.editData['first'];
      lastNameConroller.text = widget.editData['last'];
      adressConroller.text = widget.editData['address'];
      cityConroller.text = widget.editData['city'];
      stateConroller.text = widget.editData['state'];
      zipConroller.text = widget.editData['zip'];
      phoneConroller.text = widget.editData['phone'];
    }
    super.initState();
  }

  final bool isblack = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(isblackk: false),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              Gap(20),
              Center(
                child: Header(
                  isblackk: isblack,
                  title: 'Add shipping adress',
                  sizee: 18,
                ),
              ),
              Gap(40),
              // Add Forms
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFiled(
                            controller: firstNameConroller,
                            label: 'First name',
                          ),
                        ),
                        Gap(10),
                        Expanded(
                          child: CustomTextFiled(
                            controller: lastNameConroller,
                            label: 'Last name',
                          ),
                        ),
                      ],
                    ),
                    Gap(30),
                    CustomTextFiled(
                      controller: adressConroller,
                      label: 'Address',
                    ),
                    Gap(30),
                    CustomTextFiled(controller: cityConroller, label: 'City'),
                    Gap(30),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFiled(
                            label: 'State',
                            controller: stateConroller,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: CustomTextFiled(
                            label: 'ZIP Code',
                            controller: zipConroller,
                          ),
                        ),
                      ],
                    ),
                    Gap(30),
                    CustomTextFiled(
                      label: 'Phone Number',
                      controller: phoneConroller,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: CustomButton(
        isSvg: false,
        name: "ADD NOW",
        onTap: () {
          if (_formKey.currentState!.validate()) {
            // ✅ إذا التحقق ناجح
            final data = {
              'first': firstNameConroller.text,
              'last': lastNameConroller.text,
              'address': adressConroller.text,
              'city': cityConroller.text,
              'state': stateConroller.text,
              'zip': zipConroller.text,
              'phone': phoneConroller.text,
            };
            Navigator.pop(context, data);
          } else {
            return;
          }
        },
      ),
    );
  }
}
