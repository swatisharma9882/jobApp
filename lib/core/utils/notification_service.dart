import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:nas_iii/app/routes/app_pages.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/data/datasources/shared_preferences.dart';
import 'package:nas_iii/domain/entities/enum/notification_type.dart';
import 'package:permission_handler/permission_handler.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();

  factory NotificationService() => _instance;
  final RxnInt activeChatUserId = RxnInt(null);

  NotificationService._internal();

  final FirebaseMessaging _fcm = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications = FlutterLocalNotificationsPlugin();

  /// Reactive notification count (auto-updates UI anywhere)
  final RxInt notificationCount = 0.obs;

  Future<void> init() async {
    // Request permissions
    await _fcm.requestPermission(alert: true, badge: true, sound: true);

    // Initialize local notifications
    const AndroidInitializationSettings androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const InitializationSettings initSettings = InitializationSettings(android: androidSettings);
    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onLocalNotificationClick,
    );

    // Foreground notifications
    FirebaseMessaging.onMessage.listen(_onMessageReceived);

    // Background message handler
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // When app opened from notification (terminated)
    FirebaseMessaging.instance.getInitialMessage().then((message) {
      if (message != null) handleMessage(message);
    });

    // When app opened from background (but not killed)
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      AppLogger.instance.w("🔹 App opened from background: ${message.data}");
      handleMessage(message);
    });
  }

  Future<String?> getToken() async {
    try {
      final token = await _fcm.getToken();
      if (token != null) {
        print('🔑 Current FCM Token: $token');
      } else {
        print('⚠️ FCM token is null');
      }
      return token;
    } catch (e) {
      print('❌ Error getting FCM token: $e');
      return null;
    }
  }

  /// Handle foreground messages
  Future<void> _onMessageReceived(RemoteMessage message) async {
    print('📩 Foreground Message: ${message.data}');
    final type = message.data['type']?.toString();
    if (type == 'ChatId') {
      final senderId = int.tryParse(message.data['sender_id']?.toString() ?? '0') ?? 0;
      final activeId = activeChatUserId.value ?? -1;

      if (senderId == activeId) {
        print("💬 Skipping notification for active chat user: $senderId");
        return;
      }
    }
    await _showLocalNotification(message);
    await increaseNotificationCount();
  }

  /// Show local notification when app in foreground
  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    final android = notification?.android;

    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'high_importance_channel',
      'High Importance Notifications',
      importance: Importance.high,
      priority: Priority.high,
    );

    final NotificationDetails platformDetails = NotificationDetails(android: androidDetails);

    await _localNotifications.show(
      notification.hashCode,
      notification?.title ?? 'Notification',
      notification?.body ?? '',
      platformDetails,
      payload: jsonEncode(message.data),
    );
  }

  /// Handle local notification click
  void _onLocalNotificationClick(NotificationResponse response) {
    if (response.payload != null) {
      final data = jsonDecode(response.payload!);
      _redirectUser(data);
    }
  }

  /// Handle notification redirection (from FCM message)
  void handleMessage(RemoteMessage message) {
    if (message.data.isNotEmpty) {
      _redirectUser(message.data);
    }
  }

  /// Navigate user based on payload data
  void _redirectUser(Map<String, dynamic> data) {
    final typeString = data['type']?.toString();
    AppLogger.instance.w("🔀 Redirecting based on type: $typeString");

    // Convert string to enum if needed
    switch (typeString) {
      case 'Offer':
        Get.toNamed(Routes.NEAR_BY_JOBS_SCREEN);
        break;

      case 'AdminChat':
        Get.toNamed(Routes.ADMIN_CHAT_SCREEN);
        break;

      case 'Notification':
        Get.toNamed(Routes.HIRER_USER_ACTIVITY_SCREEN);
        break;

      default:
        AppLogger.instance.w("⚠️ Unknown notification type: $typeString");
        break;
    }
  }

  Future<void> requestAndroidNotificationPermission() async {
    if (await Permission.notification.isDenied) {
      await Permission.notification.request();
    }
  }

  /// Show a custom local notification (e.g., from socket or manual trigger)
  Future<void> showCustomNotification({
    required String title,
    required String body,
    Map<String, dynamic>? data,
  }) async {
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'high_importance_channel',
      'High Importance Notifications',
      importance: Importance.high,
      priority: Priority.high,
    );

    final NotificationDetails platformDetails = NotificationDetails(android: androidDetails);

    await _localNotifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      platformDetails,
      payload: jsonEncode(data ?? {}),
    );
  }

  Future<void> loadNotificationCount() async {
    notificationCount.value = AppStorage().getNotificationCount();
  }

  Future<void> increaseNotificationCount() async {
    notificationCount.value++;
    await AppStorage().saveNotificationCount(notificationCount.value);
  }

  Future<void> resetNotificationCount() async {
    notificationCount.value = 0;
    await AppStorage().resetNotificationCount();
  }
}

/// Must be top-level function for background handling
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await NotificationService()._showLocalNotification(message);
  await NotificationService().increaseNotificationCount();
}
