
import 'dart:async';
import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:flutter/material.dart';

class CustomAdsWidget extends StatelessWidget {
  final List<String> adsImages;
  final int currentIndex;
  final Timer timer;
  const CustomAdsWidget({
    super.key,
    required this.adsImages,
    required this.currentIndex,
    required this.timer});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Stack(
        children: [
          AnimatedSwitcher(
            duration: Duration(milliseconds: 1500),
            child: Image.asset(
              height: 200,
              width: double.infinity,
              adsImages[currentIndex],
              key: ValueKey<int>(currentIndex),
            ),
          ),
          SizedBox(
            height: 200,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: adsImages.map((image){
                int index = adsImages.indexOf(image);
                return Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 12,),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: currentIndex == index ? AppColors.primary : AppColors.lightGrey,
                  ),
                );
              }).toList()
            )
          ),
        ],
      ),
    );
  }
}
