import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/core/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';

class TotalPriceAndCheckout extends StatelessWidget{
  final int totalPrice;
  final void Function() checkoutButtonOnTap;
  const TotalPriceAndCheckout({super.key, required this.totalPrice, required this.checkoutButtonOnTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Column(
          children: [
            Text("Total Price",style: AppStyle.formFieldStyle,),
            SizedBox(height: 12,),
            Text("$totalPrice",style: AppStyle.cartTitleStyle,),
          ],
        ),
        SizedBox(width: 32,),
        Expanded(
          child: CustomElevatedButton(
            textStyle: AppStyle.titleHeader,
              suffixIcon: Icon(Icons.arrow_forward_outlined,color: Colors.white,),
              label: "Check Out", onTap: (){
              checkoutButtonOnTap;
          }),
        )
      ],
    );
  }
}
