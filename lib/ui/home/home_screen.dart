import 'package:event/ui/home/tabs/fav/fav_tab.dart';
import 'package:event/ui/home/tabs/home_tab/home_tab.dart';
import 'package:event/ui/home/tabs/map/map_tab.dart';
import 'package:event/ui/home/tabs/profile/profile_tab.dart';
import 'package:event/utils/app_assets.dart';
import 'package:event/utils/app_colors.dart';
import 'package:event/utils/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
int selectedIndex=0;
List<Widget>tabs=[
  HomeTab(),MapTab(),FavTab(),ProfileTab()
];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
   bottomNavigationBar:BottomNavigationBar(
     currentIndex:selectedIndex ,
       onTap: (index){
       selectedIndex=index;
       setState(() {

       });
       },
       items:[
        builtBottomNavigationBarItem(
            index:0,
            selectedIconName:AppAssets.selectedIconHome,
            unSelectedIconName: AppAssets.iconHome,
            label:AppLocalizations.of(context)!.home
        ),
         builtBottomNavigationBarItem(
             index:1,
             selectedIconName:AppAssets.selectedIconMap,
             unSelectedIconName: AppAssets.iconMap,
             label:AppLocalizations.of(context)!.map
         ),
         builtBottomNavigationBarItem(
             index:2,
             selectedIconName:AppAssets.selectedIconFav,
             unSelectedIconName: AppAssets.iconFav,
             label:AppLocalizations.of(context)!.love
         ),
         builtBottomNavigationBarItem(
             index:3,
             selectedIconName:AppAssets.selectedIconProfile,
             unSelectedIconName: AppAssets.iconProfile,
             label:AppLocalizations.of(context)!.profile
         ),
       ]
   ),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            Navigator.pushNamed(context, AppRoutes.addEventRouteName);
          },
        child: Icon(Icons.add,color: AppColors.whiteColor,size: 35,),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: tabs[selectedIndex],
    );
  }

  BottomNavigationBarItem builtBottomNavigationBarItem({
    required String selectedIconName,
    required String unSelectedIconName,
    required String label,
    required int index}){
    return BottomNavigationBarItem(
      icon:Image.asset(selectedIndex==index?selectedIconName:unSelectedIconName),
      label: label,
    );
  }
}
