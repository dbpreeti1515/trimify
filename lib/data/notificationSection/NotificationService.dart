import 'package:desa/data/datasources/local/user_prefrence.dart';
import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/features/authentication/repositories/auth_repo.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// Initialize Firebase Messaging and Local Notifications
  Future<void> initialize() async {
    await Firebase.initializeApp();
    await _requestPermission();
    await _initializeLocalNotifications();
    _setupForegroundNotificationHandler();
    _setupBackgroundNotificationHandler();
    _setupTokenRefreshHandler();
  }

  /// Request notification permissions (for iOS)
  Future<void> _requestPermission() async {
    NotificationSettings settings = await _firebaseMessaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      print('User granted permission');
    } else {
      print('User declined or has not accepted permission');
    }
  }

  /// Initialize local notifications
  Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidInitializationSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosInitializationSettings =
        DarwinInitializationSettings();

    const InitializationSettings initializationSettings =
        InitializationSettings(
      android: androidInitializationSettings,
      iOS: iosInitializationSettings,
    );
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        print("Notification tapped with payload: ${response.payload}");
        // Handle the notification tap action
      },
    );
    // await _flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  /// Handle foreground messages
  void _setupForegroundNotificationHandler() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      _showNotification(message);
    });
  }

  /// Handle background messages
  void _setupBackgroundNotificationHandler() {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  /// Background message handler
  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();
    print("Handling a background message: ${message.messageId}");
  }

  /// Show a local notification
  Future<void> _showNotification(RemoteMessage message) async {
    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      'default_channel', // Channel ID
      'Default', // Channel Name
      importance: Importance.max,
      priority: Priority.high,
    );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails();

    const NotificationDetails details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _flutterLocalNotificationsPlugin.show(
      message.hashCode,
      message.notification?.title ?? 'Notification',
      message.notification?.body ?? '',
      details,
    );
  }

  /// Get FCM token
  Future<String?> getToken() async {
    String? token = await _firebaseMessaging.getToken();
    print("FCM Token: $token");
    return token;
  }

  /// Handle FCM token refresh
  void _setupTokenRefreshHandler() {
    _firebaseMessaging.onTokenRefresh.listen((newToken) {
      print("Refreshed FCM Token: $newToken");
      refreshToken(newToken);
      // Save the new token to your server if needed
    });
  }

  final prefs = UserPreferences();
  /// Refresh Token Handler
  Future<void> refreshToken(String newToken) async {
    String oldToken = await prefs.getDeviceToken() ?? "";

    if (oldToken.isEmpty) {
      print('No device token found, cannot refresh.');
      return;
    }

    MapSS query = {"old_token": oldToken, "new_token": newToken};

    try {
      final ResponseType response = await AuthRepo().refreshToken(query);

      if (response.isNotEmpty) {
        // Handle success, like saving the new token to the server or local storage
        print('Token refreshed successfully');
        await prefs.setDeviceToken(newToken);  // Save the new token locally
      } else {
        print('Failed to refresh token');
      }
    } catch (e) {
      print('Error refreshing token: $e');
    }
  }

}
