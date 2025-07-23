import 'package:evently_sun_c15/model/my_user.dart';
import 'package:evently_sun_c15/ui/home/widgets/custom_elevated_button.dart';
import 'package:evently_sun_c15/ui/home/widgets/custom_text_field.dart';
import 'package:evently_sun_c15/utils/app_assets.dart';
import 'package:evently_sun_c15/utils/app_colors.dart';
import 'package:evently_sun_c15/utils/app_routes.dart';
import 'package:evently_sun_c15/utils/app_styles.dart';
import 'package:evently_sun_c15/utils/dialog_utils.dart';
import 'package:evently_sun_c15/utils/firebase_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

import '../../../providers/events_list_provider.dart';
import '../../../providers/user_provider.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController nameController = TextEditingController(text: 'Amira');

  TextEditingController emailController =
      TextEditingController(text: 'amira@route.com');

  TextEditingController passwordController =
      TextEditingController(text: '123456');

  TextEditingController rePasswordController =
      TextEditingController(text: '123456');

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        appBar: AppBar(
          backgroundColor: AppColors.whiteBgColor,
          iconTheme: const IconThemeData(color: AppColors.blackColor),
          centerTitle: true,
          title: Text(
            AppLocalizations.of(context)!.register,
            style: AppStyles.bold16Black,
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Image.asset(
                  AppAssets.logo,
                  height: height * 0.20,
                ),
                SizedBox(
                  height: height * 0.02,
                ),
                Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        CustomTextFormField(
                          prefixIcon: Image.asset(AppAssets.iconName),
                          hintText: AppLocalizations.of(context)!.name,
                          controller: nameController,
                          validator: (text) {
                            if (text == null || text.isEmpty) {
                              return 'Please enter Name'; //todo: invalid
                            }
                            return null; //todo: valid
                          },
                        ),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        CustomTextFormField(
                          prefixIcon: Image.asset(AppAssets.iconEmail),
                          hintText: AppLocalizations.of(context)!.email,
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          validator: (text) {
                            if (text == null || text.isEmpty) {
                              return 'Please enter Email'; //todo: invalid
                            }

                            final bool emailValid = RegExp(
                                    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                                .hasMatch(text);
                            if (!emailValid) {
                              return 'Please enter valid email';
                            }
                            return null; //todo: valid
                          },
                        ),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        CustomTextFormField(
                          prefixIcon: Image.asset(AppAssets.iconPassword),
                          hintText: AppLocalizations.of(context)!.password,
                          suffixIcon: Image.asset(AppAssets.iconShowPassword),
                          controller: passwordController,
                          keyboardType: TextInputType.number,
                          obscuringCharacter: '*',
                          obscureText: true,
                          validator: (text) {
                            if (text == null || text.isEmpty) {
                              return 'Please enter Password';
                            }
                            if (text.length < 6) {
                              return 'Password should be at least 6 chars.';
                            }
                            return null;
                          },
                        ),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        CustomTextFormField(
                          prefixIcon: Image.asset(AppAssets.iconPassword),
                          hintText: AppLocalizations.of(context)!.re_password,
                          suffixIcon: Image.asset(AppAssets.iconShowPassword),
                          controller: rePasswordController,
                          keyboardType: TextInputType.number,
                          obscuringCharacter: '*',
                          obscureText: true,
                          validator: (text) {
                            if (text == null || text.isEmpty) {
                              return 'Please enter Re-Password';
                            }
                            if (text.length < 6) {
                              return 'Password should be at least 6 chars.';
                            }
                            if (passwordController.text != text) {
                              return "Re-Password doesn't match Password";
                            }
                            return null;
                          },
                        ),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        CustomElevatedButton(
                            onPressed: () {
                              register();
                            },
                            text: AppLocalizations.of(context)!.create_account),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '${AppLocalizations.of(context)!.already_have_account}?',
                              style: AppStyles.medium16Black,
                            ),
                            TextButton(
                                onPressed: () {
                                  //todo: navigate to login screen
                                  Navigator.pop(context);
                                },
                                child: Text(
                                  AppLocalizations.of(context)!.login,
                                  style: AppStyles.bold16Primary.copyWith(
                                      decoration: TextDecoration.underline,
                                      decorationColor: AppColors.primaryLight),
                                )),
                          ],
                        ),
                      ],
                    ))
              ],
            ),
          ),
        ));
  }

  void register() async {
    if (formKey.currentState?.validate() == true) {
      //todo: register
      //todo: show loading
      DialogUtils.showLoading(context: context, loadingText: 'Loading...');
      try {
        //todo: sign up in firebase auth
        final credential =
            await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        //todo: save user to fireStore
        MyUser myUser = MyUser(
            id: credential.user?.uid ?? '',
            name: nameController.text,
            email: emailController.text);
        await FirebaseUtils.addUserToFireStore(myUser);

        //todo: save user in provider
        var userProvider = Provider.of<UserProvider>(context, listen: false);
        userProvider.updateUser(myUser);

        var eventListProvider =
            Provider.of<EventsListProvider>(context, listen: false);
        eventListProvider.changeSelectedIndex(0, userProvider.currentUser!.id);
        eventListProvider
            .getAllFavoriteEventsFromFireStore(userProvider.currentUser!.id);

        //todo: hide loading
        DialogUtils.hideLoading(context: context);
        //todo: show Message
        DialogUtils.showMessage(
            context: context,
            message: 'Register Successfully.',
            title: 'Success',
            posActionName: 'OK',
            posAction: () {
              Navigator.of(context).pushNamedAndRemoveUntil(
                AppRoutes.homeRouteName,
                (route) => false,
              );
            });
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          //todo: hide loading
          DialogUtils.hideLoading(context: context);
          //todo: show Message
          DialogUtils.showMessage(
            context: context,
            message: 'The password provided is too weak.',
            title: 'Error',
            posActionName: 'OK',
          );
        } else if (e.code == 'email-already-in-use') {
          //todo: hide loading
          DialogUtils.hideLoading(context: context);
          //todo: show Message
          DialogUtils.showMessage(
            context: context,
            message: 'The account already exists for that email.',
            title: 'Error',
            posActionName: 'OK',
          );
        } else if (e.code == 'network-request-failed') {
          //todo: hide loading
          DialogUtils.hideLoading(context: context);
          //todo: show Message
          DialogUtils.showMessage(
            context: context,
            message:
                ' network error (such as timeout, interrupted connection or unreachable host) has occurred.',
            title: 'Error',
            posActionName: 'OK',
          );
        }
      } catch (e) {
        //todo: hide loading
        DialogUtils.hideLoading(context: context);
        //todo: show Message
        DialogUtils.showMessage(
          context: context,
          message: e.toString(),
          title: 'Error',
          posActionName: 'OK',
        );
      }
    }
  }
}
