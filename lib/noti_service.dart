import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotiService {
  NotiService._();
  static final  NotiService instance = NotiService._();
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  bool get isInitialized  => _isInitialized;

  Future<void> requestPermission() async {
    final androidPlugin =
    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.requestNotificationsPermission();
  }

  Future<void> notiInit()async{
    if(_isInitialized) return;
    const initSettingAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettingIOS = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true
    );

    const initSetting = InitializationSettings(
      android: initSettingAndroid,
      iOS: initSettingIOS
    );
    await requestPermission();
    await flutterLocalNotificationsPlugin.initialize(settings: initSetting);
  }


  NotificationDetails notificationDetails (){
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'daily_channel_id',
        "Daily Notification",
        importance: Importance.max,
        priority: Priority.max,
        icon: '@mipmap/ic_launcher'
      ),
      iOS: DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true
      )
    );
  }

  Future<void> showNotification({
    int id = 0,
    String? title,
    String? body,
}){
    return flutterLocalNotificationsPlugin.show(id:id,title: title,body: body, notificationDetails: notificationDetails());
  }



}