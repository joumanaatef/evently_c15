import 'package:event/providers/event_list_provider.dart';
import 'package:event/ui/home/tabs/profile/language/language_bottom_sheet.dart';
import 'package:event/ui/home/tabs/profile/theme/theme_bottom_sheet.dart';
import 'package:event/ui/home/tabs/widgets/custom_buttom.dart';
import 'package:event/utils/app_assets.dart';
import 'package:event/utils/app_colors.dart';
import 'package:event/utils/app_routes.dart';
import 'package:event/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../providers/app_language_provider.dart';
import '../../../../providers/app_theme_provider.dart';
import '../../../../providers/user_provider.dart';
import '../widgets/custom_txt_form.dart';

class ProfileTab extends StatefulWidget {
  const ProfileTab({super.key});

  @override
  State<ProfileTab> createState() => _ProfileTabState();
}

class _ProfileTabState extends State<ProfileTab> {
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    var languageProvider=Provider.of<AppLanguageProvider>(context);
    var themeProvider=Provider.of<AppThemeProvider>(context);
    var userProvider=Provider.of<UserProvider>(context);
    var eventListProvider=Provider.of<EventListProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryLight,
        toolbarHeight: height*0.18,
        shape:RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(50)
          ),
        ),
        title:Padding(
          padding: EdgeInsets.only(bottom: height*0.02),
          child: Row(
            children: [
              Image.asset(AppAssets.profile),
              SizedBox(
                width: width*0.04,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(userProvider.currentUser!.name,style: AppStyles.bold24White,),
                  Text(userProvider.currentUser!.email,style: AppStyles.medium14White,),
                ],
              )
            ],
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal:width*0.04 ,
          vertical: height*0.03
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(AppLocalizations.of(context)!.language,style: Theme.of(context).textTheme.headlineLarge,),
            Container(
              margin: EdgeInsets.symmetric(
                vertical: height*0.02
              ),
              padding: EdgeInsets.symmetric(
                horizontal: width*0.02,
                vertical: height*0.01
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppColors.primaryLight,
                  width: 2
                )
              ),
              child: InkWell(
                onTap: (){
                  showLanguageBottomSheet();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(languageProvider.appLanguage=='en'?
                    AppLocalizations.of(context)!.english:
                    AppLocalizations.of(context)!.arabic,
                      style:AppStyles.bold20Primary,),
                    Icon(Icons.arrow_drop_down_outlined,size: 35,color: AppColors.primaryLight,),
                  ],
                ),
              ),
            ),
            SizedBox(height: height*0.01,),
            Text(AppLocalizations.of(context)!.theme,style: Theme.of(context).textTheme.headlineLarge,),
            Container(
              margin: EdgeInsets.symmetric(
                  vertical: height*0.02
              ),
              padding: EdgeInsets.symmetric(
                  horizontal: width*0.02,
                  vertical: height*0.01
              ),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: AppColors.primaryLight,
                      width: 2
                  )
              ),
              child: InkWell(
                onTap: (){
                  showThemeBottomSheet();
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(themeProvider.appTheme==ThemeMode.dark?
                      AppLocalizations.of(context)!.dark:
                  AppLocalizations.of(context)!.light
              ,
                      style:AppStyles.bold20Primary,),
                    Icon(Icons.arrow_drop_down_outlined,size: 35,color: AppColors.primaryLight,),
                  ],
                ),
              ),
            ),
            Spacer(),
           CustomButtom(
             backgroundColor: AppColors.redColor,
               borderColor: AppColors.redColor,
               icon: true,
               iconWidget: Padding(
                 padding:  EdgeInsets.symmetric(horizontal:width*0.04),
                 child: Icon(Icons.logout,color: AppColors.whiteColor,size:30 ,),
               ),
               onPressed: (){
               //eventListProvider.favEventList=[];
               Navigator.pushNamedAndRemoveUntil(context,AppRoutes.loginRouteName,
                     (route) =>false , );
               },
               text:
                 AppLocalizations.of(context)!.logout,
               ),

          ],
        ),
      ),
    );
  }
  void  showLanguageBottomSheet(){
    showModalBottomSheet(
        context: context,
        builder: (context)=>LanguageBottomSheet()
    );
  }
  void  showThemeBottomSheet(){
    showModalBottomSheet(
        context: context,
        builder: (context)=>ThemeBottomSheet()
    );
  }
}
