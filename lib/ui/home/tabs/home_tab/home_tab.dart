import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event/firebase_utils.dart';
import 'package:event/providers/event_list_provider.dart';
import 'package:event/ui/home/tabs/home_tab/widget/event_items.dart';
import 'package:event/ui/home/tabs/home_tab/widget/event_tab_items.dart';
import 'package:event/utils/app_assets.dart';
import 'package:event/utils/app_colors.dart';
import 'package:event/utils/app_styles.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../../model/event.dart';
import '../../../../providers/user_provider.dart';
class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {

  @override
  Widget build(BuildContext context) {
    var eventListProvider=Provider.of<EventListProvider>(context);
    var userProvider=Provider.of<UserProvider>(context);
    eventListProvider.getEventNameList(context);
    if(eventListProvider.eventsList.isEmpty){
      eventListProvider.getAllAddEvent(userProvider.currentUser!.id);
    }
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,
        shape:RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
                bottomLeft:Radius.circular(30),
                bottomRight:Radius.circular(30)
            )
        ),
title:
Row(
  children: [
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(AppLocalizations.of(context)!.welcome_back,style: AppStyles.regular14White,),
        Text(userProvider.currentUser!.name,style: AppStyles.bold24White,),
      ],
    ),
Spacer(),
ImageIcon(AssetImage(AppAssets.iconTheme),color: AppColors.whiteColor,),
    Container(
      margin: EdgeInsets.only(
        left: width*0.02
      ),
      padding: EdgeInsets.symmetric(
        horizontal: width*0.02,
        vertical: height*0.01
      ),
      decoration:BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.whiteColor
      ),
      child: Text('En',style:AppStyles.bold14Primary,),
    ),
  ]
),
        bottom: AppBar(
          backgroundColor: Theme.of(context).primaryColor,
          toolbarHeight:height*0.10,
          shape:RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
                  bottomLeft:Radius.circular(30),
                  bottomRight:Radius.circular(30)
              )
          ),
          title: Column(
            children: [
             Row(
               children: [
                 ImageIcon(AssetImage(AppAssets.iconMap),size:20,color: AppColors.whiteColor,),
                 Text('Cairo , Egypt',style:AppStyles.medium14White,),
               ],
             ),
              SizedBox(height: height*0.01,),
              DefaultTabController(
                  length:eventListProvider.eventNameList.length,
                  child:TabBar(
                    isScrollable:true,
                    tabAlignment: TabAlignment.start,
                    labelPadding: EdgeInsets.zero,
                    indicatorColor: Colors.transparent,
                    dividerColor:Colors.transparent,
                    onTap: (index){
                      eventListProvider.changeSelectedIndex(index,userProvider.currentUser!.id);
                    },
                    tabs: eventListProvider.eventNameList.map((eventName) {
                      return EventTabItems(
                        selectedTextStyle:Theme.of(context).textTheme.headlineMedium!,
                          unSelectedTextStyle:Theme.of(context).textTheme.headlineSmall! ,
                          selectedBgColor: Theme.of(context).focusColor,
                          isSelected: eventListProvider.selectedIndex==eventListProvider.eventNameList.indexOf(eventName),
                          eventName:eventName);
                    },) .toList(),
                  )
              )
            ],

          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
              child:eventListProvider.filterEventList.isEmpty?Align(
                alignment: Alignment.center,
                child: Container(
                  child: Text(AppLocalizations.of(context)!.no_event_found,style: AppStyles.bold20Black,),),
              )
                  :
              ListView.separated(
                padding: EdgeInsets.symmetric(
                  vertical: height*0.01
                ),
                  itemBuilder: (context, index) {
                    return EventItems(event:eventListProvider.filterEventList[index],);
                  },
                  separatorBuilder: (context, index) {
return SizedBox(height: height*0.001,);
                  },
                  itemCount: eventListProvider.filterEventList.length)
          )
        ],
      ),
    );
  }

}
