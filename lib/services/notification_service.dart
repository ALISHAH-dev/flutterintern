import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../main.dart';

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint("Handling a background message: ${message.messageId}");
}

class NotificationService {
  final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  Future<void> initialize() async {
    NotificationSettings settings = await _fcm.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      String? token;
      try {
        if (kIsWeb) {
          token = await _fcm.getToken(
            vapidKey: "BPv7tmZkUysDOQjfH5x1h11CN53GidtyDPQ-bhGyDCSfiTHoBrz8lGitJ7x6-vtTNF5uYM9l8fGoFQk9__rGEsA",
          );
        } else {
          token = await _fcm.getToken();
        }
        debugPrint("FCM Token: $token");
      } catch (e) {
        debugPrint("Error getting token: $e");
      }

      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        _showInAppNotification(message);
      });

      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        debugPrint("Notification clicked: ${message.notification?.title}");
      });
    }
  }

  void _showInAppNotification(RemoteMessage message) {
    final context = navigatorKey.currentContext;
    if (context == null) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(message.notification?.title ?? "New Notification"),
        content: Text(message.notification?.body ?? "You have a new message"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Dismiss"),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("View"),
          ),
        ],
      ),
    );
  }
}
