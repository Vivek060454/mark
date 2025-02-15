// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:workmanager/workmanager.dart';
// import 'package:path_provider/path_provider.dart';
//
// void callbackDispatcher() {
//   Workmanager().executeTask((task, inputData) async {
//     final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
//     const AndroidInitializationSettings initializationSettingsAndroid =
//     AndroidInitializationSettings('@mipmap/ic_launcher');
//     const InitializationSettings initializationSettings =
//     InitializationSettings(android: initializationSettingsAndroid);
//     await flutterLocalNotificationsPlugin.initialize(initializationSettings);
//
//     final caption = inputData?['caption'] ?? '';
//     final mediaPaths = jsonDecode(inputData?['mediaFiles'] ?? '[]') as List;
//
//     List<File> compressedFiles = [];
//
//     for (int i = 0; i < mediaPaths.length; i++) {
//       String filePath = mediaPaths[i];
//
//       File? compressedFile = await _compressMedia(filePath);
//       if (compressedFile != null) {
//         compressedFiles.add(compressedFile);
//       }
//
//       int progress = ((i + 1) / mediaPaths.length * 100).toInt();
//       _showProgressNotification(flutterLocalNotificationsPlugin, progress);
//     }
//
//     bool success = await _uploadPost(caption, compressedFiles);
//
//     if (success) {
//       _showCompletionNotification(flutterLocalNotificationsPlugin);
//     } else {
//       _showFailureNotification(flutterLocalNotificationsPlugin);
//     }
//
//     return Future.value(true);
//   });
// }
//
// // Dummy function for compression
// Future<File?> _compressMedia(String filePath) async {
//   await Future.delayed(Duration(seconds: 2)); // Simulate compression
//   return File(filePath);
// }
//
// // Dummy function for uploading
// Future<bool> _uploadPost(String caption, List<File> files) async {
//   await Future.delayed(Duration(seconds: 3)); // Simulate upload
//   return true; // Change to false for testing failure
// }
//
// void _showProgressNotification(FlutterLocalNotificationsPlugin notifications, int progress) {
//   notifications.show(
//     0,
//     "Uploading Post",
//     "Progress: $progress%",
//     NotificationDetails(
//       android: AndroidNotificationDetails(
//         'upload_channel',
//         'Uploads',
//         importance: Importance.high,
//         progress: progress,
//         maxProgress: 100,
//         showProgress: true,
//       ),
//     ),
//   );
// }
//
// void _showCompletionNotification(FlutterLocalNotificationsPlugin notifications) {
//   notifications.show(
//     0,
//     "Upload Completed",
//     "Your post was uploaded successfully!",
//     NotificationDetails(
//       android: AndroidNotificationDetails(
//         'upload_channel',
//         'Uploads',
//         importance: Importance.high,
//       ),
//     ),
//   );
// }
//
// void _showFailureNotification(FlutterLocalNotificationsPlugin notifications) {
//   notifications.show(
//     0,
//     "Upload Failed",
//     "Something went wrong, please try again.",
//     NotificationDetails(
//       android: AndroidNotificationDetails(
//         'upload_channel',
//         'Uploads',
//         importance: Importance.high,
//       ),
//     ),
//   );
// }
