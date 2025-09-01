import 'package:event/model/event.dart';
import 'package:event/providers/event_list_provider.dart';
import 'package:event/providers/user_provider.dart';
import 'package:event/utils/app_assets.dart';
import 'package:event/utils/app_colors.dart';
import 'package:event/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventItems extends StatelessWidget {
  Event event;

 EventItems({super.key,required this.event});

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    var eventListProvider=Provider.of<EventListProvider>(context);
    var userProvider=Provider.of<UserProvider>(context);
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: width*0.04,
        vertical: height*0.01
      ),
      height: height*0.31,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryLight,
          width: 2
        ),
        image: DecorationImage(image: AssetImage(event.image),
            fit: BoxFit.fill)
      ),
      child:
      Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
             margin: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.01),
      padding: EdgeInsets.symmetric(horizontal: width*0.02),
      decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(8),
          color: AppColors.whiteColor,),
            child:Column(
              children: [
                Text(event.dateTime.day.toString(),style: AppStyles.bold20Primary,),
                Text(DateFormat('MMM').format(event.dateTime),style: AppStyles.bold14Primary,),
              ],
            )
          ),
          Container(
              margin: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.01),
              padding: EdgeInsets.symmetric(horizontal: width*0.02,vertical: height*0.01),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColors.whiteColor,),
              child:Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text(event.title,style: AppStyles.bold14Black,)),
          InkWell(
            onTap: (){
              eventListProvider.updateIsFav(event,userProvider.currentUser!.id);
            },
            child:event.isFavorite==true?Image.asset(AppAssets.selectedIconFav,color: AppColors.primaryLight)
                :
            Image.asset(AppAssets.iconFav,color: AppColors.primaryLight,),
          )
                ],
              )
          ),
        ],
      ),
    );
  }
}
