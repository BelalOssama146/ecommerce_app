import 'dart:async';
import 'package:ecommerce_app/core/resources/app_assets.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/widgets/custom_ads_widget.dart';
import 'package:flutter/material.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}
class _HomeTabState extends State<HomeTab> {
  final List<String>adsImages = [
    AppAssets.carouselSlider1,
    AppAssets.carouselSlider2,
    AppAssets.carouselSlider3];
  late Timer _timer;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _switchingImagesTimer();
  }
  void _switchingImagesTimer(){
    _timer = Timer.periodic(Duration(milliseconds: 2500),(Timer timer){
      setState(() {
        _currentIndex = (_currentIndex+1) % adsImages.length;
      });
    } );
  }
  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAdsWidget(
            adsImages: adsImages,
            currentIndex: _currentIndex,
            timer: _timer)
      ],
    );
  }


}
