import 'package:evently_sun_c15/ui/auth/login/login_navigator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginScreenViewModel extends ChangeNotifier {
  //todo: hold data - handle logic
  var emailController = TextEditingController(text: 'amira22@route.com');
  var passwordController = TextEditingController(text: '123456');
  var formKey = GlobalKey<FormState>();

  late LoginNavigator navigator;

  void login() async {
    if (formKey.currentState?.validate() == true) {
      //todo: login
      //todo: show loading
      navigator.showMyLoading('Waiting...');
      try {
        //todo: sign in firebase auth
        final credential = await FirebaseAuth.instance
            .signInWithEmailAndPassword(
                email: emailController.text, password: passwordController.text);
        // //todo: read user from fireStore
        // var user = await FirebaseUtils.readUserFromFireStore(
        //     credential.user?.uid ?? '');
        // if (user == null) {
        //   return;
        // }
        // //todo: save user in provider
        // var userProvider = Provider.of<UserProvider>(context, listen: false);
        // userProvider.updateUser(user);
        //
        // var eventListProvider =
        // Provider.of<EventsListProvider>(context, listen: false);
        // eventListProvider.changeSelectedIndex(0, userProvider.currentUser!.id);
        // eventListProvider
        //     .getAllFavoriteEventsFromFireStore(userProvider.currentUser!.id);
        //todo: hide loading
        navigator.hideMyLoading();
        //todo: show Message
        navigator.showMyMessage('Login Successfully.');
      } on FirebaseAuthException catch (e) {
        if (e.code == 'invalid-credential') {
          //todo: hide loading
          navigator.hideMyLoading();
          //todo: show Message
          navigator.showMyMessage(
              'The supplied auth credential is incorrect, malformed or has expired.');
        } else if (e.code == 'network-request-failed') {
          //todo: hide loading
          navigator.hideMyLoading();
          //todo: show Message
          navigator.showMyMessage(
              'A network error (such as timeout, interrupted connection or unreachable host)'
              ' has occurred.');
        }
      } catch (e) {
        //todo: hide loading
        navigator.hideMyLoading();
        //todo: show Message
        navigator.showMyMessage(e.toString());
      }
    }
  }
}
