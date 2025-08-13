import 'package:evently_sun_c15/providers/events_list_provider.dart';
import 'package:evently_sun_c15/providers/user_provider.dart';
import 'package:evently_sun_c15/ui/auth/login/login_navigator.dart';
import 'package:evently_sun_c15/ui/auth/login/login_screen_view_model.dart';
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

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> implements LoginNavigator {
  LoginScreenViewModel viewModel = LoginScreenViewModel();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    viewModel.navigator = this;
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return ChangeNotifierProvider(
      create: (context) => viewModel,
      child: Scaffold(
          body: SafeArea(
              child: Padding(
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
                  key: viewModel.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CustomTextFormField(
                        prefixIcon: Image.asset(AppAssets.iconEmail),
                        hintText: AppLocalizations.of(context)!.email,
                        controller: viewModel.emailController,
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
                                hintText: AppLocalizations.of(context)!
                                    .password,
                                suffixIcon: Image.asset(AppAssets
                                    .iconShowPassword),
                                controller: viewModel.passwordController,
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
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton(
                                      onPressed: () {
                                        //todo: navigate to forget password screen
                                      },
                                      child: Text(
                                        '${AppLocalizations.of(context)!
                                            .forget_password}?',
                                        style: AppStyles.bold16Primary.copyWith(
                                            decoration: TextDecoration
                                                .underline,
                                            decorationColor: AppColors
                                                .primaryLight),
                                      )),
                                ],
                              ),
                              SizedBox(
                                height: height * 0.02,
                              ),
                              CustomElevatedButton(
                                  onPressed: () {
                                    viewModel.login();
                                  },
                                  text: AppLocalizations.of(context)!.login),
                              SizedBox(
                                height: height * 0.02,
                              ),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    AppLocalizations.of(context)!
                                        .do_not_have_an_account,
                                    style: AppStyles.medium16Black,
                                  ),
                                  TextButton(
                                      onPressed: () {
                                        //todo: navigate to register screen
                                        Navigator.of(context)
                                            .pushNamed(
                                            AppRoutes.registerRouteName);
                                      },
                                      child: Text(
                                        AppLocalizations.of(context)!
                                            .create_account,
                                        style: AppStyles.bold16Primary.copyWith(
                                            decoration: TextDecoration
                                                .underline,
                                            decorationColor: AppColors
                                                .primaryLight),
                                      )),
                                ],
                              ),
                              SizedBox(
                                height: height * 0.02,
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    child: Divider(
                                      thickness: 2,
                                      color: AppColors.primaryLight,
                                      indent: width * 0.05,
                                      endIndent: width * 0.05,
                                    ),
                                  ),
                                  Text(
                                    AppLocalizations.of(context)!.or,
                                    style: AppStyles.medium16Primary,
                                  ),
                                  Expanded(
                                    child: Divider(
                                      thickness: 2,
                                      color: AppColors.primaryLight,
                                      indent: width * 0.05,
                                      endIndent: width * 0.05,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: height * 0.02,
                              ),
                              CustomElevatedButton(
                                  backgroundColor: AppColors.transparentColor,
                                  hasIcon: true,
                                  iconWidget: Image.asset(AppAssets.iconGoogle),
                                  textStyle: AppStyles.medium20Primary,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  borderColorSide: AppColors.primaryLight,
                                  onPressed: () {
                                    //todo: login with google
                                  },
                                  text: AppLocalizations.of(context)!
                                      .login_with_google),
                            ],
                          ))
                    ],
                  ),
                ),
              ))),
    );
  }

  @override
  void hideMyLoading() {
    DialogUtils.hideLoading(context: context);
  }

  @override
  void showMyLoading(String loadingText) {
    DialogUtils.showLoading(context: context, loadingText: loadingText);
  }

  @override
  void showMyMessage(String message) {
    DialogUtils.showMessage(
        context: context, message: message, posActionName: 'Ok');
  }
}
