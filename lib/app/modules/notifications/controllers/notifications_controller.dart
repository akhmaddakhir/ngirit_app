import 'package:get/get.dart';

import '../../../models/app_notification.dart';

class NotificationsController extends GetxController {
  final notifications = <AppNotification>[
    const AppNotification(
      id: 'notif-1',
      title: 'QRIS GoPay dikunci',
      body: 'Jatah minggu ini sudah habis, pembayaran lewat GoPay diblokir sementara.',
      timeLabel: '14:20',
      category: NotificationCategory.blockEvent,
      isToday: true,
      isUnread: true,
    ),
    const AppNotification(
      id: 'notif-2',
      title: 'Jatah tinggal 20%',
      body: 'Sisa jatahmu tinggal Rp 100.000 sampai akhir minggu ini.',
      timeLabel: '11:05',
      category: NotificationCategory.quotaWarning,
      isToday: true,
      isUnread: true,
    ),
    const AppNotification(
      id: 'notif-3',
      title: 'Waktu izin habis',
      body: 'Izin 15 menit untuk tambal ban sudah selesai. Kunci otomatis aktif lagi.',
      timeLabel: '10 Des',
      category: NotificationCategory.negotiateStatus,
      isToday: false,
      isUnread: false,
    ),
    const AppNotification(
      id: 'notif-4',
      title: 'Periode 1 - 7 Des berakhir',
      body: 'Kamu berhasil hemat Rp 80.000 minggu lalu. Atur jatah baru sekarang.',
      timeLabel: '8 Des',
      category: NotificationCategory.periodSummary,
      isToday: false,
      isUnread: false,
    ),
  ].obs;

  List<AppNotification> get todayItems =>
      notifications.where((item) => item.isToday).toList();

  List<AppNotification> get earlierItems =>
      notifications.where((item) => !item.isToday).toList();

  bool get hasUnread => notifications.any((item) => item.isUnread);

  void markAsRead(String id) {
    final index = notifications.indexWhere((item) => item.id == id);
    if (index == -1 || !notifications[index].isUnread) return;
    notifications[index] = notifications[index].copyWith(isUnread: false);
  }

  void markAllAsRead() {
    for (var i = 0; i < notifications.length; i++) {
      if (notifications[i].isUnread) {
        notifications[i] = notifications[i].copyWith(isUnread: false);
      }
    }
  }
}
