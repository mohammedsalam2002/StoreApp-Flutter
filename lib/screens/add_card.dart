import 'package:flutter/material.dart';
import 'package:flutter_credit_card/flutter_credit_card.dart';
import 'package:stor_project/componets/custom_appbar.dart';
import 'package:stor_project/componets/custom_button.dart';
import 'package:stor_project/componets/header.dart';

class AddCard extends StatefulWidget {
  const AddCard({super.key, this.editData});

  final dynamic editData;

  @override
  State<AddCard> createState() => _AddCardState();
}

class _AddCardState extends State<AddCard> {

  String cardNumber = '';
  String expiryDate = '';
  String cardHolderName= '';
  String cvvCode= '';
  
  bool showBackView = false;
  
  final _formKey = GlobalKey<FormState>();

  @override
  void initState(){
    if (widget.editData != null) {
      cardNumber = widget.editData['cardNumber'];
      cardHolderName = widget.editData['cardHolderName'];
      expiryDate = widget.editData['expiryDate'];
      cvvCode = widget.editData['cvvCode'];
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(isblackk: false),

      body: GestureDetector(
        onTap: ()=> FocusScope.of(context).unfocus(),  // خاصية لاخفاء الكيبورد اثناء الضغط على اي مكان خارج حقل الادخال
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                Center(child: Header(isblackk: false, title: 'Payment method',sizee: 20,)),
          
                // Card Widget
                CreditCardWidget(
                  cardNumber: cardNumber,
                  expiryDate: expiryDate,
                  cardHolderName: cardHolderName,
                  cvvCode: cvvCode,
                  showBackView: showBackView,
                  onCreditCardWidgetChange: (v){},
                  cardBgColor: Colors.black,
                  enableFloatingCard: true,
                  isHolderNameVisible: true,
                ),
          
                // Card form
                CreditCardForm(
                  cardNumber: cardNumber,
                  expiryDate: expiryDate,
                  cardHolderName: cardHolderName,
                  cvvCode: cvvCode,
                  onCreditCardModelChange: onCreditCardModelChange,
                  formKey: _formKey,
                )
          
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: CustomButton(
        name: 'Add Cadr', 
        isSvg: false, 
        onTap: (){
          if (_formKey.currentState!.validate()) {
            final dataCard = {
              'cardNumber' : cardNumber,
              'cardHolderName' : cardHolderName,
              'cvvCode' : cvvCode,
              'expiryDate': expiryDate,
            };
          Navigator.pop(context,dataCard);
          }else{
            return;
          }
        }
      ),
    );
  }


  void onCreditCardModelChange(CreditCardModel data){
    setState(() {
      cardNumber = data.cardNumber;
      expiryDate = data.expiryDate;
      cardHolderName = data.cardHolderName;
      cvvCode = data.cvvCode;
      showBackView = data.isCvvFocused;

    });
  }
}

