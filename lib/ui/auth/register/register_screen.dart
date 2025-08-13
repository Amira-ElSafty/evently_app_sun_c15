import 'package:evently_sun_c15/ui/auth/register/register_navigator.dart';
import 'package:evently_sun_c15/ui/auth/register/register_screen_view_model.dart';
import 'package:evently_sun_c15/ui/home/widgets/custom_elevated_button.dart';
import 'package:evently_sun_c15/ui/home/widgets/custom_text_field.dart';
import 'package:evently_sun_c15/utils/app_assets.dart';
import 'package:evently_sun_c15/utils/app_colors.dart';
import 'package:evently_sun_c15/utils/app_styles.dart';
import 'package:evently_sun_c15/utils/dialog_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen>
    implements RegisterNavigator {
  TextEditingController nameController = TextEditingController(text: 'Amira');

  TextEditingController emailController =
      TextEditingController(text: 'amira@route.com');

  TextEditingController passwordController =
      TextEditingController(text: '123456');

  TextEditingController rePasswordController =
      TextEditingController(text: '123456');

  var formKey = GlobalKey<FormState>();

  RegisterScreenViewModel viewModel = RegisterScreenViewModel();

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
                              text:
                                  AppLocalizations.of(context)!.create_account),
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
                                        decorationColor:
                                            AppColors.primaryLight),
                                  )),
                            ],
                          ),
                        ],
                      ))
                ],
              ),
            ),
          )),
    );
  }

  void register() async {
    if (formKey.currentState?.validate() == true) {
      viewModel.register(emailController.text, passwordController.text);
    }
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
