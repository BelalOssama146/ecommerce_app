import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ProductSlider extends StatefulWidget{
  final List<Widget>items;
  final int initialIndex;
  const ProductSlider({super.key, required this.items, required this.initialIndex});

  @override
  State<ProductSlider> createState() => _ProductSliderState();
}

class _ProductSliderState extends State<ProductSlider> {
  @override
  void initState() {
    super.initState();
    currentIndex = widget.initialIndex;
  }
  final CarouselSliderController controller = CarouselSliderController();
  late int currentIndex;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        CarouselSlider(
          carouselController: controller,
          items: widget.items,
          options: CarouselOptions(
            scrollDirection: Axis.horizontal,
            initialPage: widget.initialIndex,
            aspectRatio: 0.8,
            autoPlay: true,
            autoPlayInterval: Duration(milliseconds: 2500),
            enlargeCenterPage: true,
            viewportFraction: 1,
            onPageChanged: (index, reason){
              setState(() {
                currentIndex = index;
              });
            }
          )),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: AnimatedSmoothIndicator(
              activeIndex: currentIndex,
              count: widget.items.length,
              duration: Duration(microseconds: 0),
              effect: ExpandingDotsEffect(
                dotHeight: 7,
                dotWidth: 7,
                dotColor: Colors.grey.shade400,
                activeDotColor: AppColors.primary,
                paintStyle: PaintingStyle.fill,
              ),
          ),
        )
      ],
    );
  }
}
