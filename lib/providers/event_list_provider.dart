import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event/utils/app_colors.dart';
import 'package:event/utils/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../firebase_utils.dart';
import '../model/event.dart';

class EventListProvider extends ChangeNotifier {
  int selectedIndex=0;
  List<Event> eventsList=[];
  List<Event> filterEventList=[];
  List<String> eventNameList=[];
  List<Event> favEventList=[];
  List<String> getEventNameList(BuildContext context){
 return eventNameList= [
    AppLocalizations.of(context)!.all,
    AppLocalizations.of(context)!.sports,
    AppLocalizations.of(context)!.birthday,
    AppLocalizations.of(context)!.meeting,
    AppLocalizations.of(context)!.gaming,
    AppLocalizations.of(context)!.workshop,
    AppLocalizations.of(context)!.book_club,
    AppLocalizations.of(context)!.exhibition,
    AppLocalizations.of(context)!.holiday,
    AppLocalizations.of(context)!.eating,
  ];}
  void getAllAddEvent(String uId)async{
    QuerySnapshot<Event>querySnapshot=await FirebaseUtils.getEventsCollection(uId).get();
    eventsList=querySnapshot.docs.map((doc) {
      return doc.data();
    },).toList();
    filterEventList=eventsList;
    filterEventList.sort((event1, event2) {
      return event1.dateTime.compareTo(event2.dateTime);
    },);
    notifyListeners();
  }
  void getFilterEvent(String uId)async{
var querySnapshot=await FirebaseUtils.getEventsCollection(uId).get();
eventsList=querySnapshot.docs.map((doc) {
  return doc.data();
},).toList();
filterEventList=eventsList.where((event) {
  return event.eventName==eventNameList[selectedIndex];
},).toList();
filterEventList.sort((event1, event2) {
  return event1.dateTime.compareTo(event2.dateTime);
},);
notifyListeners();
  }
  void changeSelectedIndex(int newSelectedIndex,String uId){
    selectedIndex=newSelectedIndex;
    selectedIndex==0?getAllAddEvent(uId):getFilterEvent(uId);
  }
  void getAllFavEvent(String uId)async{
  var  querySnapshot=await FirebaseUtils.getEventsCollection(uId).get();
  eventsList=querySnapshot.docs.map((doc) {
    return doc.data();
  },).toList();
 favEventList= eventsList.where((event) {
    return event.isFavorite==true;
  },).toList();
 notifyListeners();
  }
  void updateIsFav(Event event,String uId){
    FirebaseUtils.getEventsCollection(uId)
        .doc(event.id).
    update({'isFavorite':!event.isFavorite})
    .then((value) {
      ToastUtils.toastMsg(
          msg: 'Event Update Successfully',
          backgroundColor:Colors.green,
          textColor:AppColors.whiteColor);
      selectedIndex==0?getAllAddEvent(uId):getFilterEvent(uId);
      getAllFavEvent(uId);
    },)
        .timeout(Duration(milliseconds: 500),onTimeout: (){
      ToastUtils.toastMsg(
          msg: 'Event Update Successfully',
          backgroundColor:Colors.green,
          textColor:AppColors.whiteColor);
    });
    selectedIndex==0?getAllAddEvent(uId):getFilterEvent(uId);
    getAllFavEvent(uId);
    notifyListeners();
  }

}