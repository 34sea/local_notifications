// import '../model/notification_model.dart';
// import '../services/notification_service.dart';

// class NotificationViewModel {
//   final NotificationService _notificationService =
//       NotificationService();

//   Future<void> init() async {
//     await _notificationService.initialize();
//   }

//   Future<void> sendNotification() async {
//     NotificationModel notification = NotificationModel(
//       id: 1,
//       title: 'Olá',
//       body: 'Notificação usando MVVM',
//     );

//     await _notificationService.showNotification(
//       id: notification.id,
//       title: notification.title,
//       body: notification.body,
//     );
//   }
// }