class Event {
  // data class - model
  //todo: collectionName
  static const String collectionName = 'Events';

  //todo: Attributes
  String id;

  String eventImage;

  String eventName;

  String title;

  String description;

  DateTime eventDateTime;

  String eventTime;

  bool isFavorite;

  //todo: Constructor
  Event(
      {this.id = '',
      required this.title,
      required this.description,
      required this.eventImage,
      required this.eventName,
      required this.eventDateTime,
      required this.eventTime,
      this.isFavorite = false});

  //todo: json => object
  Event.fromFireStore(Map<String, dynamic> data)
      : this(
            id: data['id'] as String,
            title: data['title'] as String,
            description: data['description'] as String,
            eventImage: data['event_image'],
            eventName: data['event_name'] as String,
            eventTime: data['event_time'],
            eventDateTime:
                DateTime.fromMillisecondsSinceEpoch(data['event_date_time']),
            isFavorite: data['is_favorite'] as bool);

  //todo: object => json
  Map<String, dynamic> toFireStore() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'event_image': eventImage,
      'event_name': eventName,
      'event_time': eventTime,
      'event_date_time': eventDateTime.millisecondsSinceEpoch, //todo: int
      'is_favorite': isFavorite,
    };
  }
}
