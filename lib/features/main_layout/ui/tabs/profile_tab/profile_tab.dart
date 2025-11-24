import 'package:ecommerce_app/core/routes_manager/routes.dart';
import 'package:ecommerce_app/core/utils/shared_preferences_utils.dart';
import 'package:flutter/material.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(child: IconButton(onPressed: (){
          SharedPreferencesUtils.removeData(key: "token");
          Navigator.pushNamedAndRemoveUntil(context, Routes.signIn, (route) =>false);
        }, icon: Icon(Icons.logout_outlined,size: 30,))),
      ],
    );
  }
}
