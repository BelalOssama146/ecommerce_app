import 'package:ecommerce_app/core/resources/app_assets.dart';
import 'package:flutter/material.dart';

class CustomBrandWidget extends StatelessWidget {
  const CustomBrandWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children:  [
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Container(
            height: 100,
            width: 100,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
            ),
            child: Image.asset(
              AppAssets.brandImage,
              fit: BoxFit.scaleDown,
            ),
          ),
        ),
      ],
    );
  }
}
