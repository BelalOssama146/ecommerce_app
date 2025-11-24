import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:flutter/material.dart';

class SizedWidget extends StatelessWidget {
  final int sizeNumber;
  final int index;
  final int selectedIndex;
  const SizedWidget({
    super.key,
    required this.sizeNumber,
    required this.index,
    required this.selectedIndex,
  });

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 22,
      backgroundColor: index == selectedIndex
          ? AppColors.primary
          : Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 9),
        child: Text(
          "$sizeNumber",
          style: AppStyle.getRegularStyle.copyWith(
            color: index == selectedIndex ? AppColors.white : AppColors.primary,
          ),
        ),
      ),
    );
  }
}
