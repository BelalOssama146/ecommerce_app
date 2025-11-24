import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/features/product_details/widgets/color_widget.dart';
import 'package:flutter/material.dart';

class ProductColor extends StatefulWidget{
  final List<Color> colors;
  final void Function() onSelected;
  const ProductColor({super.key, required this.colors, required this.onSelected, });

  @override
  State<ProductColor> createState() => _ProductColorState();
}

class _ProductColorState extends State<ProductColor> {
  int selectedColor = -1;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Color", style: AppStyle.cartTitleStyle),
        SizedBox(height: 8,),
        SizedBox(
          height: 45,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
              itemBuilder: (context,index) =>
                  InkWell(
                    onTap: (){
                      setState(() {
                        selectedColor = index;
                      });
                      widget.onSelected.call();
                    },
                    child: ColorWidget(
                        color: widget.colors[index],
                        index: index,
                        selectedIndex: selectedColor),
                  ),
              separatorBuilder: (context,index) => SizedBox(width: 17,),
              itemCount: widget.colors.length),
        )
      ],
    );
  }
}
