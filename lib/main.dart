import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:water_tracker/features/home/presentation/main_screen.dart';

void requestNotificationPermission() async {
  bool isAllowed = await AwesomeNotifications().isNotificationAllowed();

  if (!isAllowed) {
    bool granted = await AwesomeNotifications()
        .requestPermissionToSendNotifications();
    if (granted) {
      print("تم منح إذن الإشعارات ✅");
    } else {
      print("لم يمنح المستخدم إذن الإشعارات ❌");
    }
  } else {
    print("الإذن موجود بالفعل ✅");
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AwesomeNotifications().initialize(
    null,
    [
      NotificationChannel(
        channelGroupKey: 'Water Tracker Notify',
        channelKey: 'Water Tracker Notify',
        channelName: 'Water Tracker Notify',
        channelDescription: 'Water Tracker Notify',
        defaultColor: Color(0xFF9D50DD),
        ledColor: Colors.white,
      ),
    ],
    channelGroups: [
      NotificationChannelGroup(
        channelGroupKey: 'Water Tracker Notify',
        channelGroupName: 'Water Tracker Notify',
      ),
    ],
    debug: true,
  );

  requestNotificationPermission();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    scheduleNotification();
  }

  DateTime oneMonthsLater = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    DateTime.now().hour + 2,
    DateTime.now().minute,
  );

  void scheduleNotification() async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: 20,
        channelKey: "Water Tracker Notify",
        title: "Remember",
        body: "Remember Drink Water Today",
      ),
      schedule: NotificationCalendar.fromDate(
        date: oneMonthsLater,
        allowWhileIdle: true,
        repeats: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Water Tracker',
      theme: ThemeData(
        textTheme: GoogleFonts.tajawalTextTheme(Theme.of(context).textTheme),
      ),
      home: MainScreen(),
    );
  }
}
