import 'package:evently_sun_c15/ui/auth/register/register_navigator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class RegisterScreenViewModel extends ChangeNotifier {
  //todo: hold data - handle logic
  late RegisterNavigator navigator;

  void register(String email, String password) async {
    //todo: register
    //todo: show loading
    navigator.showMyLoading('Loading...');
    try {
      //todo: sign up in firebase auth
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      // //todo: save user to fireStore
      // MyUser myUser = MyUser(
      //     id: credential.user?.uid ?? '',
      //     name: nameController.text,
      //     email: emailController.text);
      // await FirebaseUtils.addUserToFireStore(myUser);
      //
      // //todo: save user in provider
      // var userProvider = Provider.of<UserProvider>(context, listen: false);
      // userProvider.updateUser(myUser);
      //
      // var eventListProvider =
      // Provider.of<EventsListProvider>(context, listen: false);
      // eventListProvider.changeSelectedIndex(0, userProvider.currentUser!.id);
      // eventListProvider
      //     .getAllFavoriteEventsFromFireStore(userProvider.currentUser!.id);

      //todo: hide loading
      navigator.hideMyLoading();
      //todo: show Message
      navigator.showMyMessage('Register Successfully.');
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        //todo: hide loading
        navigator.hideMyLoading();
        //todo: show Message
        navigator.showMyMessage('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        //todo: hide loading
        navigator.hideMyLoading();
        //todo: show Message
        navigator.showMyMessage('The account already exists for that email.');
      } else if (e.code == 'network-request-failed') {
        //todo: hide loading
        navigator.hideMyLoading();
        //todo: show Message
        navigator.showMyMessage(
            'network error (such as timeout, interrupted connection or unreachable host) has occurred.');
      }
    } catch (e) {
      //todo: hide loading
      navigator.hideMyLoading();
      //todo: show Message
      navigator.showMyMessage(e.toString());
    }
  }
}
