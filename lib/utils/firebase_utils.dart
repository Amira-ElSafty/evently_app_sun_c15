import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_sun_c15/model/event.dart';

class FirebaseUtils {
  //todo: collection => with converter
  static CollectionReference<Event> getEventsCollection() {
    return FirebaseFirestore.instance
        .collection(Event.collectionName)
        .withConverter<Event>(
          fromFirestore: (snapshot, options) =>
              Event.fromFireStore(snapshot.data()!),
          toFirestore: (event, options) => event.toFireStore(),
        );
  }

  static Future<void> addEventToFireStore(Event event) {
    //todo: collection
    CollectionReference<Event> collectionRef = getEventsCollection();
    //todo: document
    DocumentReference<Event> docRef = collectionRef.doc();
    //todo: assign auto doc id to event id
    event.id = docRef.id; //todo: auto id
    return docRef.set(event);
  }
}

/// firebase => json => java script object notation
/// [] , {}
/// firebase => json
/// developers => object
/// json => object
/// object => json
