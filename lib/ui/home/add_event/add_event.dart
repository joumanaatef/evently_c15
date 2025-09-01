import 'package:event/firebase_utils.dart';
import 'package:event/model/event.dart';
import 'package:event/providers/location_provider.dart';
import 'package:event/providers/user_provider.dart';
import 'package:event/providers/app_theme_provider.dart';
import 'package:event/providers/event_list_provider.dart';
import 'package:event/ui/home/add_event/widget/date_or_time_widget.dart';
import 'package:event/ui/home/tabs/home_tab/widget/event_tab_items.dart';
import 'package:event/ui/home/tabs/widgets/custom_buttom.dart';
import 'package:event/ui/home/tabs/widgets/custom_txt_form.dart';
import 'package:event/utils/app_assets.dart';
import 'package:event/utils/app_colors.dart';
import 'package:event/utils/app_routes.dart';
import 'package:event/utils/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../providers/user_provider.dart';
import '../../../utils/app_styles.dart';
class AddEvent extends StatefulWidget {
  AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
int selectedIndex=0;
TextEditingController titleController=TextEditingController();
TextEditingController descriptionController=TextEditingController();
DateTime? selectedDate;
TimeOfDay? selectedTime;
String selectedImage='';
String selectedEventName='';
late LocationProvider locationProvider;
late EventListProvider eventListProvider;
var formKey=GlobalKey<FormState>();
@override
  void initState() {
    locationProvider=Provider.of<LocationProvider>(context,listen: false);
  }
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    var themProvider=Provider.of<AppThemeProvider>(context);
    var eventListProvider=Provider.of<EventListProvider>(context);
    List<String> eventNameList=[
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.sports,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.workshop,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
    ];
    List<String> eventImagesList=[
      AppAssets.bookClubImg,
      AppAssets.sportImg,
      AppAssets.birthdayImg,
      AppAssets.meetingImg,
      AppAssets.gamingImg,
      AppAssets.workShopImg,
      AppAssets.exhibitionImg,
      AppAssets.holidayImg,
      AppAssets.eatingImg,
    ];
    return Scaffold(
appBar: AppBar(
  backgroundColor: Colors.transparent,
  centerTitle: true,
  title: Text(AppLocalizations.of(context)!.create_event,style:AppStyles.bold20Primary),
  iconTheme: IconThemeData(
    color: AppColors.primaryLight
  ),
),
      body: Padding(
        padding:EdgeInsets.symmetric(horizontal: width*0.04),
        child:SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                 clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child:Image.asset(eventImagesList[selectedIndex]),
                ),
                SizedBox(height: height*0.02,),
                SizedBox(
                  height: height*0.04,
                    child:
                    ListView.separated(
                      scrollDirection: Axis.horizontal,
                        itemBuilder:(context, index) {
                         return InkWell(
                           onTap: (){
                             selectedIndex=index;
                             selectedImage = eventImagesList[index];
                             selectedEventName = eventNameList[index];
                             setState(() {

                             });
                           },
                           child: EventTabItems(
                             selectedTextStyle:Theme.of(context).textTheme.headlineSmall! ,
                               unSelectedTextStyle:Theme.of(context).textTheme.headlineMedium! ,
                               isSelected: selectedIndex==index,
                               eventName: eventNameList[index],
                           borderColor: AppColors.primaryLight,
                             selectedBgColor: AppColors.primaryLight,
                           ),
                         );
                        },
                        separatorBuilder:(context, index) {
                          return SizedBox(width: width*0.02,);
                        },
                        itemCount:eventNameList.length)
                ),
                SizedBox(height: height*0.01,),
                Text(AppLocalizations.of(context)!.title,style: AppStyles.medium16Black,),
                SizedBox(height: height*0.01,),
                CustomTxtForm(
                    controller:titleController,
                  prefixIcon:Image.asset(AppAssets.iconTitle) ,
                  hintText:AppLocalizations.of(context)!.event_title ,
                  validator: (text){
                    if(text==null || text.trim().isEmpty){
                      return AppLocalizations.of(context)!.please_enter_title;
                    }
                    return null;
                  },
                ),
                SizedBox(height: height*0.02,),
                Text(AppLocalizations.of(context)!.description,style: AppStyles.medium16Black,),
                SizedBox(height: height*0.01,),
                CustomTxtForm(
                  maxLines:4,
                  controller:descriptionController,
                  hintText:AppLocalizations.of(context)!.event_description ,
                  validator: (text){
                    if(text==null || text.trim().isEmpty){
                      return AppLocalizations.of(context)!.please_enter_description;
                    }
                    return null;
                  },
                ),
                SizedBox(height: height*0.02,),
                DateOrTimeWidget(
                    iconDateOrTime: AppAssets.iconDate,
                    eventDateOrTime:AppLocalizations.of(context)!.event_date,
                    chooseDateOrTime:selectedDate==null?
                    AppLocalizations.of(context)!.choose_date :'${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                    onChooseDateOrTimeClicked:chooseDate
                ),
                DateOrTimeWidget(
                    iconDateOrTime: AppAssets.iconTime,
                    eventDateOrTime:AppLocalizations.of(context)!.event_time,
                    chooseDateOrTime:selectedTime==null?
                    AppLocalizations.of(context)!.choose_time:'${selectedTime!.hour}/${selectedTime!.minute}${selectedTime!.period== DayPeriod.am ? 'AM' : 'PM'}' ,
                    onChooseDateOrTimeClicked: chooseTime),
                SizedBox(height: height*0.02,),
                Text(AppLocalizations.of(context)!.location,style: AppStyles.medium16Black,),
               Consumer<LocationProvider>(
                 builder: (context,provider,child)=>
                   InkWell(
                   onTap: (){
                     Navigator.pushNamed(context, AppRoutes.chooseLocationRouteName);
                   },
                   child: Container(
                     padding: EdgeInsets.symmetric(
                         vertical: height*0.01,
                         horizontal: width*0.01
                     ),
                     margin: EdgeInsets.only(
                         top: height*0.01
                     ),
                     decoration: BoxDecoration(
                         borderRadius: BorderRadius.circular(16),
                         border: Border.all(
                             color: AppColors.primaryLight,
                             width: 1
                         )
                     ),
                     child: Row(
                       children: [
                         Container(
                           margin: EdgeInsets.symmetric(
                               horizontal: width*0.02
                           ),
                           padding: EdgeInsets.symmetric(
                               vertical: height*0.02,
                               horizontal: width*0.04
                           ),
                           decoration: BoxDecoration(
                               borderRadius: BorderRadius.circular(16),
                               color: AppColors.primaryLight,
                               border: Border.all(
                                   color: AppColors.primaryLight,
                                   width: 1
                               )
                           ),
                           child: Image.asset(AppAssets.iconLocation,),
                         ),
                         Expanded(
                           child: Text(locationProvider.eventLocation==null?
                           AppLocalizations.of(context)!.choose_event_location:
                           '${locationProvider.eventLocation!.latitude.toString()},${locationProvider.eventLocation!.longitude.toString()}'
                               ,style:AppStyles.medium16Primary),
                         ),
                         Spacer(),
                         Icon(Icons.arrow_forward_ios,color: AppColors.primaryLight,
                         )
                       ],
                     ),
                   ),
                 ),
               ),
                SizedBox(height: height*0.02,),
                CustomButtom(
                    onPressed: (){
                   addEven();
                    },
                    text:AppLocalizations.of(context)!.add_event),
                SizedBox(height: height*0.04,),
              ],
            ),
          ),
        ),
      ),
    ) ;
  }
  void chooseDate()async{
var chooseDate=await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate:  DateTime.now(),
    lastDate: DateTime.now().add(Duration(days: 365))
);
selectedDate=chooseDate;
setState(() {

});
  }
  void chooseTime()async{
var chooseTime=await showTimePicker(
    context: context,
    initialTime: TimeOfDay.now()
);
selectedTime=chooseTime;
setState(() {

});
  }
  void addEven(){
   if(formKey.currentState?.validate()==true){
     Event event=Event(
         title: titleController.text,
         description: descriptionController.text,
         image: selectedImage,
         eventName: selectedEventName,
         dateTime: selectedDate!,
         time: selectedTime==null?
         AppLocalizations.of(context)!.choose_time:'${selectedTime!.hour}/${selectedTime!.minute}${selectedTime!.period== DayPeriod.am ? 'AM' : 'PM'}' ,
       lat:locationProvider.eventLocation?.latitude??0,
       long: locationProvider.eventLocation?.longitude??0
     );
     var userProvider=Provider.of<UserProvider>(context,listen: false);
FirebaseUtils.addEventToFireStore(event,userProvider.currentUser!.id)
.then((value) {
  ToastUtils.toastMsg(
      msg: 'Event Added Successfully',
      backgroundColor: AppColors.primaryLight,
      textColor:AppColors.whiteColor);
  eventListProvider.getAllAddEvent(userProvider.currentUser!.id);
  Navigator.pop(context);
},)
    .timeout(Duration(milliseconds: 500 ),
  onTimeout: (){
 ToastUtils.toastMsg(
     msg: 'Event Added Successfully',
     backgroundColor: AppColors.primaryLight,
     textColor:AppColors.whiteColor);
 eventListProvider.getAllAddEvent(userProvider.currentUser!.id);
  Navigator.pop(context);
  }
);

   }
  }
}

