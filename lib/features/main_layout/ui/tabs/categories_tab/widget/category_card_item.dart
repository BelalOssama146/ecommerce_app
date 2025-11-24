import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:flutter/material.dart';

class CategoryCardItem extends StatelessWidget{
  final String image;
  final String title;
  final Function navigation;
  const CategoryCardItem(this.image,this.title,this.navigation,{super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16),
      height: 94,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          children: [
            Image.network(image,fit: BoxFit.cover,width: double.infinity,),
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16,horizontal: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title ,
                            style: AppStyle.cartTitleStyle,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,),
                          SizedBox(
                              height: 30,
                              width: 90,
                              child:  ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                      fixedSize: Size(120, 30),
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 0),
                                      backgroundColor: AppColors.primary,
                                      shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10))),
                                  child: Text(
                                    "Shop Now",
                                    style: TextStyle(color: Colors.white),
                                  )),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
