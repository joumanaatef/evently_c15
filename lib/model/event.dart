class Event{
  static const String collectionName='Events';
  String id;
  String image;
  String title;
  String description;
  String eventName;
  DateTime dateTime;
  String time;
  bool isFavorite;
  double?lat;
  double? long;
  Event({
    this.id='',
    required this.title,
    required this.description,
  required this.image,
  required this.eventName,
  required this.dateTime,
  required this.time,
  this.isFavorite=false,
    this.lat=0,
    this.long=0
  });
  Event.fromFirebase(Map<String,dynamic> data):this(
    id:data['id'],
    title:data['title'] ,
    description: data['description'],
    image: data['image'],
    eventName: data['eventName'],
    dateTime:DateTime.fromMillisecondsSinceEpoch(data['dateTime']) ,
    time:data['time'] ,
    lat:data['late']??0,
    long:data['long']??0,
    isFavorite:data['isFavorite'],
  );
  Map<String,dynamic>toFirebase(){
    return{
     'id':id ,
      'title':title,
      'description':description,
       'image':image,
      'eventName':eventName,
      'dateTime':dateTime.millisecondsSinceEpoch,
      'time':time,
      'lat':lat ,
      'long':long,
      'isFavorite':isFavorite
    };
  }
}