import 'package:flutter/material.dart';
import 'package:haru_new/model/calendar_model.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarViewModel extends ChangeNotifier {
  //현재 선택된 날짜를 저장하는 변수
  DateTime _selectedDay = DateTime.now();

  //현재 포커스된 날짜를 저장
  DateTime _focusedDay = DateTime.now();

  //사용자가 추가한 이벤트(목표)를 저장, 날짜와 이벤트 이름으로 구성
  final List<CalendarEvent> _events = []; // 이벤트 리스트

  DateTime get selectedDay => _selectedDay;
  DateTime get focusedDay => _focusedDay;
  List<CalendarEvent> get events => _events;

  //날짜별로 목표의 계획상태를  추적하는 맵
  final Map<DateTime, Map<int, bool>> _goalCheckStatusByDate = {};
  // 날짜별로 목표의 완료 상태를 추적하는 맵
  final Map<DateTime, Map<int, bool>> _goalCompletionStatusByDate = {};
  //사용자가 캘린더에서 날짜를 선택하면 호출
  void updateSelectedDay(DateTime selectedDay) {
    _selectedDay = selectedDay;
    notifyListeners(); // 상태 변경 알림
  }

  Map<int, bool> getGoalStatusForDate(DateTime date) {
    return _goalCheckStatusByDate[date] ??
        {}; // 날짜에 해당하는 목표 상태가 있으면 반환, 없으면 빈 Map 반환
  }

  //주어진 날짜(date)에 특정 목표(goalIndex)의 상태를 토글(변경)
  void toggleGoalStatus(DateTime date, int goalIndex) {
    final statusMap =
        _goalCheckStatusByDate[date] ?? {}; // 해당 날짜의 목표 상태 Map을 가져오거나 빈 Map 생성
    statusMap[goalIndex] = !(statusMap[goalIndex] ?? false); // 목표 상태를 반대로 변경
    _goalCheckStatusByDate[date] = statusMap; // 변경된 상태를 저장
    notifyListeners(); // 상태 변경 알림
  }

  // 포커스된 날짜를 업데이트합니다.
  void updateFocusedDay(DateTime focusedDay) {
    _focusedDay = focusedDay;
    notifyListeners(); // 상태 변경 알림
  }

  // 날짜를 포맷팅해서 반환합니다.
  String getFormattedDate(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date); // 년-월-일 포맷으로 날짜 반환
  }

  // 특정 날짜에 목표가 있는지 확인하는 메서드
  bool hasGoalsForDate(DateTime date) {
    final goalStatusForDate = _goalCheckStatusByDate[date];
    if (goalStatusForDate == null || goalStatusForDate.isEmpty) {
      return false; // 목표가 없으면 false 반환
    }
    return goalStatusForDate.values.any((status) => status == true);
  }

  //특정 날짜에 계획한 목표를 완료 했는지 확인하는 메서드
  bool isGoalCompletedForDate(DateTime date, int goalIndex) {
    return _goalCompletionStatusByDate[date]?[goalIndex] ?? false;
  }

  //목표 완료 상태를 저장하는 메서드
  void markGoalAsCompleted(DateTime date, int goalIndex) {
    final completionMap = _goalCompletionStatusByDate[date] ?? {};
    completionMap[goalIndex] = true; //해당 목표를 완료로 표시
    _goalCompletionStatusByDate[date] = completionMap;
    notifyListeners();
  }

  // 확인 다이얼로그를 표시하는 메서드
  Future<void> dialogBuilder(
    BuildContext context,
    String goalText,
    int goalIndex,
  ) {
    return showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white, // 배경 색상 설정
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 24,
          ),
          content: SizedBox(
            height: 80, // 원하는 높이 설정
            child: Center(
              child: Text(
                '오늘 $goalText를 완료하셨습니까?',
                style: const TextStyle(color: Colors.black, fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ),
          ),
          actionsAlignment: MainAxisAlignment.spaceEvenly,
          actions: [
            OutlinedButton(
              onPressed: () {
                Navigator.pop(context); // 다이얼로그 닫기
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.grey.shade400), // 버튼 테두리 색상
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                '취소',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                // 확인 버튼 클릭 시 처리할 로직 추가
                markGoalAsCompleted(_selectedDay, goalIndex);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // 버튼 배경 색상
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                '확인',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        );
      },
    );
  }

  // 진행률을 확인할 수 있는 기능

  // 특정 달의 목표 계획에 따른 진행률을 계산하는 메서드
  // 특정 달의 목표 계획에 따른 진행률을 계산하는 메서드
  // 진행률 계산 함수
  // 진행률 계산 함수
  Map<int, double> calculateMonthlyProgress(int year, int month) {
    // 현재 날짜를 가져옴
    DateTime today = DateTime.now();

    // 각 목표의 진행률을 저장할 맵
    Map<int, double> progressMap = {};

    // 월별로 각 목표의 완료 상태를 추적
    for (
      int goalIndex = 0;
      goalIndex < _goalCheckStatusByDate.length;
      goalIndex++
    ) {
      int totalDaysPlanned = 0; // 해당 목표가 계획된 날짜 수
      int completedDays = 0; // 완료된 날짜 수

      // 계획된 날짜들을 확인
      _goalCheckStatusByDate.forEach((date, statusMap) {
        // 해당 날짜가 같은 연도, 같은 달이고, 오늘 이전의 날짜일 때만 계산에 포함
        if (date.year == year &&
            date.month == month &&
            date.isBefore(today) &&
            statusMap[goalIndex] == true) {
          totalDaysPlanned++;
          if (isGoalCompletedForDate(date, goalIndex)) {
            completedDays++;
          }
        }
      });

      // 진행률 계산
      if (totalDaysPlanned > 0) {
        double progress = (completedDays / totalDaysPlanned) * 100;
        progressMap[goalIndex] = progress;
      } else {
        progressMap[goalIndex] = 0.0; // 계획된 날짜가 없다면 진행률 0%
      }
    }

    return progressMap;
  }
}
