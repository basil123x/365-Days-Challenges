import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:memo/features/home/presentation/main_screen.dart';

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
        channelGroupKey: 'Voice Memos Capsule',
        channelKey: 'Voice Memos Capsule',
        channelName: 'Voice Memos Capsule',
        channelDescription: 'Notification channel for basic tests',
        defaultColor: Color(0xFF9D50DD),
        ledColor: Colors.white,
      ),
    ],
    // Channel groups are only visual and are not required
    channelGroups: [
      NotificationChannelGroup(
        channelGroupKey: 'Voice Memos Capsule',
        channelGroupName: 'Voice Memos Capsule',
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
    DateTime.now().month + 1,
    DateTime.now().day,
    DateTime.now().hour,
    DateTime.now().minute,
  );

  void scheduleNotification() async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: 20,
        channelKey: "Voice Memos Capsule",
        title: "Remember",
        body: "Remember Your Memories Here",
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
      title: 'MemoDaily',
      theme: ThemeData(
        textTheme: GoogleFonts.tajawalTextTheme(Theme.of(context).textTheme),
      ),
      home: MainScreen(),
    );
  }
}
