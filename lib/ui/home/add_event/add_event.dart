import 'package:evently_sun_c15/model/event.dart';
import 'package:evently_sun_c15/providers/app_theme_provider.dart';
import 'package:evently_sun_c15/providers/events_list_provider.dart';
import 'package:evently_sun_c15/providers/user_provider.dart';
import 'package:evently_sun_c15/ui/home/add_event/widgets/date_or_time_widget.dart';
import 'package:evently_sun_c15/ui/home/tabs/home_tab/widget/event_tab_item.dart';
import 'package:evently_sun_c15/ui/home/widgets/custom_elevated_button.dart';
import 'package:evently_sun_c15/ui/home/widgets/custom_text_field.dart';
import 'package:evently_sun_c15/utils/app_assets.dart';
import 'package:evently_sun_c15/utils/app_colors.dart';
import 'package:evently_sun_c15/utils/app_styles.dart';
import 'package:evently_sun_c15/utils/firebase_utils.dart';
import 'package:evently_sun_c15/utils/toast_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class AddEvent extends StatefulWidget {
  AddEvent({super.key});

  @override
  State<AddEvent> createState() => _AddEventState();
}

class _AddEventState extends State<AddEvent> {
  int selectedIndex = 0;

  String selectedEventImage = '';
  String selectedEventName = '';
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  DateTime? selectedDate;
  String formatedDate = '';
  TimeOfDay? selectedTime;
  String formatedTime = '';
  late EventsListProvider eventsListProvider;

  bool isSubmitted = false;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var themeProvider = Provider.of<AppThemeProvider>(context);
    eventsListProvider = Provider.of<EventsListProvider>(context);
    List<String> eventsNameList = [
      AppLocalizations.of(context)!.sport,
      AppLocalizations.of(context)!.birthday,
      AppLocalizations.of(context)!.meeting,
      AppLocalizations.of(context)!.gaming,
      AppLocalizations.of(context)!.workshop,
      AppLocalizations.of(context)!.book_club,
      AppLocalizations.of(context)!.exhibition,
      AppLocalizations.of(context)!.holiday,
      AppLocalizations.of(context)!.eating,
    ];
    List<String> eventImagesList = [
      AppAssets.sportImage,
      AppAssets.birthdayImage,
      AppAssets.meetingImage,
      AppAssets.gamingImage,
      AppAssets.workshopImage,
      AppAssets.bookClubImage,
      AppAssets.exhibitionImage,
      AppAssets.holidayImage,
      AppAssets.eatingImage,
    ];
    // Map<String,String> eventMap ={
    //   AppLocalizations.of(context)!.sport : AppAssets.sportImage,
    //   AppLocalizations.of(context)!.birthday : AppAssets.birthdayImage,
    //   AppLocalizations.of(context)!.meeting : AppAssets.meetingImage,
    //   AppLocalizations.of(context)!.gaming : AppAssets.gamingImage,
    //   AppLocalizations.of(context)!.workshop : AppAssets.workshopImage,
    //   AppLocalizations.of(context)!.book_club : AppAssets.bookClubImage,
    //   AppLocalizations.of(context)!.exhibition : AppAssets.exhibitionImage,
    //   AppLocalizations.of(context)!.holiday : AppAssets.holidayImage,
    //   AppLocalizations.of(context)!.eating : AppAssets.eatingImage,
    //
    // };
    selectedEventImage = eventImagesList[selectedIndex]; //todo: selectedImage
    selectedEventName = eventsNameList[selectedIndex]; //todo: selectedEventName

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.transparentColor,
        centerTitle: true,
        title: Text(
          AppLocalizations.of(context)!.create_event,
          style: AppStyles.medium20Primary,
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.04),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(selectedEventImage
                    // eventMap[eventsNameList[selectedIndex]]!
                    ),
              ),
              // Container(
              //   clipBehavior: Clip.antiAlias,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(16)
              //   ),
              //   child: Image.asset(AppAssets.birthdayImage),
              // ),
              SizedBox(
                height: height * 0.02,
              ),
              SizedBox(
                height: height * 0.04,
                child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          selectedIndex = index;
                          setState(() {});
                        },
                        child: EventTabItem(
                            borderColor: AppColors.primaryLight,
                            selectedBgColor: AppColors.primaryLight,
                            isSelected: selectedIndex == index,
                            selectedTextStyle:
                                Theme.of(context).textTheme.headlineSmall!,
                            unSelectedTextStyle:
                                Theme.of(context).textTheme.headlineMedium!,
                            eventName: eventsNameList[index]),
                      );
                    },
                    separatorBuilder: (context, index) {
                      return SizedBox(
                        width: width * 0.02,
                      );
                    },
                    itemCount: eventsNameList.length),
              ),
              SizedBox(
                height: height * 0.02,
              ),
              Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      AppLocalizations.of(context)!.title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    CustomTextFormField(
                      controller: titleController,
                      hintStyle: Theme.of(context).textTheme.titleMedium,
                      colorBorderSide: themeProvider.isDarkMode()
                          ? AppColors.primaryLight
                          : AppColors.greyColor,
                      validator: (text) {
                        if (text == null || text.trim().isEmpty) {
                          return ' Please enter Event Title';
                        }
                        return null;
                      },
                      prefixIcon: Image.asset(
                        AppAssets.iconEdit,
                        color: Theme.of(context).dividerColor,
                      ),
                      hintText: AppLocalizations.of(context)!.event_title,
                    ),
                    SizedBox(
                      height: height * 0.02,
                    ),
                    Text(
                      AppLocalizations.of(context)!.description,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    CustomTextFormField(
                      controller: descriptionController,
                      colorBorderSide: themeProvider.isDarkMode()
                          ? AppColors.primaryLight
                          : AppColors.greyColor,
                      hintStyle: Theme.of(context).textTheme.titleMedium,
                      validator: (text) {
                        if (text == null || text.trim().isEmpty) {
                          return ' Please enter Event Description';
                        }
                        return null;
                      },
                      maxLines: 4,
                      hintText: AppLocalizations.of(context)!.event_description,
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    DateOrTimeWidget(
                        iconDateOrTime: AppAssets.iconDate,
                        eventDateOrTime:
                            AppLocalizations.of(context)!.event_date,
                        chooseDateOrTime: selectedDate == null
                            ? AppLocalizations.of(context)!.choose_date
                            : formatedDate
                        // '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}'
                        ,
                        onChooseDateOrTimeClick: chooseDate),
                    Visibility(
                        visible: selectedDate == null && isSubmitted == true,
                        child: Text(
                          'Please Choose Date',
                          style: AppStyles.medium16Black
                              .copyWith(color: AppColors.redColor),
                        )),
                    DateOrTimeWidget(
                        iconDateOrTime: AppAssets.iconTime,
                        eventDateOrTime:
                            AppLocalizations.of(context)!.event_time,
                        chooseDateOrTime: selectedTime == null
                            ? AppLocalizations.of(context)!.choose_time
                            : formatedTime,
                        onChooseDateOrTimeClick: chooseTime),
                    Visibility(
                        visible: selectedTime == null && isSubmitted == true,
                        child: Text(
                          'Please Choose Time',
                          style: AppStyles.medium16Black
                              .copyWith(color: AppColors.redColor),
                        )),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    Text(
                      AppLocalizations.of(context)!.location,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    Container(
                      margin: EdgeInsets.symmetric(vertical: height * 0.01),
                      padding: EdgeInsets.symmetric(
                          horizontal: width * 0.02, vertical: height * 0.01),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border:
                            Border.all(color: AppColors.primaryLight, width: 1),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: width * 0.04,
                                vertical: height * 0.02),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: AppColors.primaryLight,
                            ),
                            child: Image.asset(AppAssets.iconLocation),
                          ),
                          SizedBox(
                            width: width * 0.02,
                          ),
                          Text(
                            AppLocalizations.of(context)!.choose_event_location,
                            style: AppStyles.medium16Primary,
                          ),
                          Spacer(),
                          Icon(
                            Icons.arrow_forward_ios_outlined,
                            color: AppColors.primaryLight,
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: height * 0.01,
                    ),
                    CustomElevatedButton(
                        onPressed: () {
                          addEvent();
                        },
                        text: AppLocalizations.of(context)!.add_event),
                    SizedBox(
                      height: height * 0.02,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void chooseDate() async {
    var chooseDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime.now().add(Duration(days: 365)));
    selectedDate = chooseDate;
    if (selectedDate != null) {
      formatedDate = DateFormat('dd/MM/yyyy').format(selectedDate!);
      setState(() {});
    }
  }

  void chooseTime() async {
    var chooseTime =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());
    selectedTime = chooseTime;
    if (selectedTime != null) {
      formatedTime = selectedTime!.format(context);
      setState(() {});
    }
  }

  void addEvent() {
    isSubmitted = true;
    setState(() {});
    if (formKey.currentState?.validate() == true &&
        selectedDate != null &&
        selectedTime != null) {
      //todo: add event to firebase fire store (data base)
      Event event = Event(
          title: titleController.text,
          description: descriptionController.text,
          eventImage: selectedEventImage,
          eventName: selectedEventName,
          eventDateTime: selectedDate!,
          eventTime: formatedTime);
      var userProvider = Provider.of<UserProvider>(context, listen: false);
      FirebaseUtils.addEventToFireStore(event, userProvider.currentUser!.id)
          .then(
        (value) {
          //todo: alert dialog , toast , snack bar
          ToastUtils.toastMsg(
              msg: 'Event added Successfully.',
              backgroundColor: AppColors.primaryLight,
              textColor: AppColors.whiteColor);
          //todo: get all events => refresh
          eventsListProvider.getAllEvents(userProvider.currentUser!.id);
        },
      ).timeout(
        Duration(milliseconds: 500),
        onTimeout: () {
          //todo: alert dialog , toast , snack bar
          ToastUtils.toastMsg(
              msg: 'Event added Successfully.',
              backgroundColor: AppColors.primaryLight,
              textColor: AppColors.whiteColor);
          //todo: get all events => refresh
          eventsListProvider.getAllEvents(userProvider.currentUser!.id);
          Navigator.pop(context);
        },
      );
      ;
    }
  }
}
