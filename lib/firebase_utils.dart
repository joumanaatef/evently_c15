import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:event/model/my_user.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'model/event.dart';

class FirebaseUtils{
  static CollectionReference<Event> getEventsCollection(String uId){
   return getUsersCollection().doc(uId).collection(Event.collectionName)
        .withConverter<Event>(
        fromFirestore: (snapshot,options)=>Event.fromFirebase(snapshot.data()!),
        toFirestore: (event,options)=>event.toFirebase());
  }
  static Future<void> addEventToFireStore(Event event,String uId){
CollectionReference<Event>collectionRef=getEventsCollection(uId);
DocumentReference<Event> decRef=collectionRef.doc();
event.id=decRef.id;
return decRef.set(event);
  }
 static CollectionReference<MyUser> getUsersCollection(){
   return FirebaseFirestore.instance.collection(MyUser.CollectionName).withConverter<MyUser>(
        fromFirestore: (snapshot, options) =>MyUser.fromFireStore(snapshot.data()!),
        toFirestore: (myUser, options) => myUser.toFireStore(),
    );
 }
 static Future<void> addUserToFireStore(MyUser myUser){
  return getUsersCollection().doc(myUser.id).set(myUser);
 }
 static Future<MyUser?> readUserFromFireStore(String id)async{
  var querySnapshot=await getUsersCollection().doc(id).get();
return querySnapshot.data();
 }
}