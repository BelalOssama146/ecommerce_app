import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/features/product_details/widgets/size_widget.dart';
import 'package:flutter/material.dart';

class ProductSize extends StatefulWidget {
  final List<int> size;
  final void Function() onSelected;
  const ProductSize({super.key, required this.size, required this.onSelected});

  @override
  State<ProductSize> createState() => _ProductSizeState();
}

class _ProductSizeState extends State<ProductSize> {
  int selectedIndex = -1;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Size", style: AppStyle.cartTitleStyle),
        SizedBox(height: 8),
        SizedBox(
          height: 45,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) => InkWell(
              onTap: () {
                setState(() {
                  selectedIndex = index;
                });
                widget.onSelected.call();
              },
              child: SizedWidget(
                sizeNumber: widget.size[index],
                index: index,
                selectedIndex: selectedIndex,
              ),
            ),
            separatorBuilder: (context, index) => SizedBox(width: 17),
            itemCount: widget.size.length,
          ),
        ),
      ],
    );
  }
}
