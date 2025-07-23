import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_sun_c15/model/event.dart';
import 'package:evently_sun_c15/model/my_user.dart';

class FirebaseUtils {
  //todo: collection => with converter
  static CollectionReference<Event> getEventsCollection(String uId) {
    return getUsersCollection()
        .doc(uId)
        .collection(Event.collectionName)
        .withConverter<Event>(
          fromFirestore: (snapshot, options) =>
              Event.fromFireStore(snapshot.data()!),
          toFirestore: (event, options) => event.toFireStore(),
        );
  }

  static CollectionReference<MyUser> getUsersCollection() {
    return FirebaseFirestore.instance
        .collection(MyUser.collectionName)
        .withConverter<MyUser>(
          fromFirestore: (snapshot, options) =>
              MyUser.fromFireStore(snapshot.data()!),
          toFirestore: (myUser, options) => myUser.toFireStore(),
        );
  }

  static Future<void> addUserToFireStore(MyUser myUser) {
    return getUsersCollection().doc(myUser.id).set(myUser);
  }

  static Future<MyUser?> readUserFromFireStore(String id) async {
    var querySnapshot = await getUsersCollection().doc(id).get();
    return querySnapshot.data();
  }

  static Future<void> addEventToFireStore(Event event, String uId) {
    //todo: collection
    CollectionReference<Event> collectionRef = getEventsCollection(uId);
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
