import 'package:ecommerce_app/core/resources/app_assets.dart';
import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/widgets/home_screen_appbar.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/categories_tab/categories_tab.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/favourite_tab/favourite_tab.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/home_tab/home_tab.dart';
import 'package:ecommerce_app/features/main_layout/ui/tabs/profile_tab/profile_tab.dart';
import 'package:flutter/material.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}
class _MainLayoutState extends State<MainLayout> {
  List<Widget> tabs = [ HomeTab(),CategoriesTab(),FavouriteTab(),ProfileTab() ];
  int currentIndex=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: HomeScreenAppbar(),
      body:tabs[currentIndex],
      bottomNavigationBar: Theme(
        data: ThemeData(
          canvasColor: AppColors.primary,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(topRight: Radius.circular(15),topLeft: Radius.circular(15)),
          child: SizedBox(
            height: MediaQuery.of(context).size.height*0.1,
            child: BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              currentIndex: currentIndex,
              onTap: (selectedTab){
                currentIndex = selectedTab;
                setState(() {});
                },
              items: [
                CustomButtonNavigationBarItem(iconPath: IconAssets.icHome,title: "Home"),
                CustomButtonNavigationBarItem(iconPath: IconAssets.icCategory,title: "Categories"),
                CustomButtonNavigationBarItem(iconPath: IconAssets.icFavourite,title: "Favourite",),
                CustomButtonNavigationBarItem(iconPath: IconAssets.icProfile,title: "Profile",),
                ],
              selectedItemColor: AppColors.appBarTitle,
              unselectedItemColor: AppColors.white,
              showUnselectedLabels: false,
              showSelectedLabels: false,
            ),
          ),
        ),
      ),
    );
  }
}
class CustomButtonNavigationBarItem extends BottomNavigationBarItem{
  String title;
  String iconPath;
  CustomButtonNavigationBarItem({required this.iconPath,required this.title})
      : super(
        label: title,
        icon: ImageIcon(AssetImage(iconPath),color: AppColors.white,size: 40,),
        activeIcon:  CircleAvatar(
            backgroundColor: AppColors.white,
            child: ImageIcon(AssetImage(iconPath),color: AppColors.primary,size: 40,))
      );
}