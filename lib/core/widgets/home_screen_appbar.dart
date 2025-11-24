import 'package:ecommerce_app/core/resources/app_assets.dart';
import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/core/routes_manager/routes.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreenAppbar extends StatelessWidget implements PreferredSizeWidget {
  const HomeScreenAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
        child: AppBar(
        backgroundColor: Colors.transparent,
        title: SvgPicture.asset(SvgAssets.appBarLogo,),
        elevation: 0,
        bottom: PreferredSize(
            preferredSize: const Size(100, 60),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      style: AppStyle.getRegularStyle,
                      decoration: InputDecoration(
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8),
                        hintStyle: AppStyle.formFieldStyle,
                        hintText: "what do you search for?",
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primary,width: 1),
                          borderRadius: BorderRadius.circular(25)
                        ),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: AppColors.primary,width: 1),
                            borderRadius: BorderRadius.circular(25),
                        ),
                        focusedErrorBorder:  OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primary,width: 1),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        enabledBorder:  OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primary,width: 1),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        disabledBorder:  OutlineInputBorder(
                          borderSide: BorderSide(color: AppColors.primary,width: 1),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        errorBorder:  OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.red,width: 1),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        prefixIcon: Padding(
                          padding: const EdgeInsets.only(left: 22),
                          child: ImageIcon(AssetImage(IconAssets.icSearch),color: AppColors.primary,),
                        )
                      )
                    ),
                    ),
                  Badge(
                    child: IconButton(onPressed: (){
                      Navigator.pushReplacementNamed(context, Routes.cart,);
                    }, icon: ImageIcon(AssetImage(IconAssets.icCart),color: AppColors.primary,)),
                  ),
                ],
              ),
            )),

      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size(0, 110);
}
