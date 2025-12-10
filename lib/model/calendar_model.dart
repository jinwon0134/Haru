// calendar_model.dart
class CalendarEvent {
  final DateTime date;
  final String eventName;
  bool isSelected;

  CalendarEvent({
    required this.date,
    required this.eventName,
    this.isSelected = false, // 선택 여부를 추가
  });
}
