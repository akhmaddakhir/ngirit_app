enum NotificationCategory {
  quotaWarning,
  blockEvent,
  negotiateStatus,
  periodSummary,
}

class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.timeLabel,
    required this.category,
    required this.isToday,
    this.isUnread = false,
  });

  final String id;
  final String title;
  final String body;
  final String timeLabel;
  final NotificationCategory category;
  final bool isToday;
  final bool isUnread;

  AppNotification copyWith({bool? isUnread}) {
    return AppNotification(
      id: id,
      title: title,
      body: body,
      timeLabel: timeLabel,
      category: category,
      isToday: isToday,
      isUnread: isUnread ?? this.isUnread,
    );
  }
}
