import 'package:flutter/material.dart';
import 'package:haru_new/views/goal/goal_view_model.dart';
import 'package:provider/provider.dart';
import 'calendar_view_model.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarView extends StatefulWidget {
  const CalendarView({super.key});

  @override
  State<CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<CalendarView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 50),
        child: Column(
          children: [
            // CalendarViewModel에 대한 Consumer
            Consumer<CalendarViewModel>(
              builder: (context, calendarViewModel, child) {
                final selectedDate = calendarViewModel.selectedDay;
                final goalStatusForSelectedDate = calendarViewModel
                    .getGoalStatusForDate(selectedDate);

                return Column(
                  children: [
                    // 달력 위젯
                    TableCalendar(
                      locale: 'ko_KR', // 한국어 설정
                      focusedDay: calendarViewModel.focusedDay,
                      firstDay: DateTime(2020),
                      lastDay: DateTime(2030),
                      selectedDayPredicate: (day) {
                        return isSameDay(calendarViewModel.selectedDay, day);
                      },
                      calendarBuilders: CalendarBuilders(
                        defaultBuilder: (context, date, _) {
                          // 선택된 날짜의 목표 완료 여부를 확인
                          final goalStatusForDate = calendarViewModel
                              .getGoalStatusForDate(date);

                          // 목표가 완료된 날짜인지 확인
                          final isCompleted = goalStatusForDate.entries.any((
                            entry,
                          ) {
                            return calendarViewModel.isGoalCompletedForDate(
                              date,
                              entry.key,
                            );
                          });

                          // 완료된 목표가 있는 날짜는 배경을 초록색으로 변경
                          if (isCompleted) {
                            return Container(
                              width: 45,
                              height: 45,
                              decoration: const BoxDecoration(
                                color: Color.fromARGB(
                                  255,
                                  105,
                                  185,
                                  108,
                                ), // 완료된 날짜의 배경색을 초록색으로 변경
                                shape: BoxShape.rectangle,
                              ),
                              child: Center(
                                child: Text(
                                  '${date.day}',
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                            );
                          }

                          // 기본 배경 처리
                          return null;
                        },
                        markerBuilder: (context, date, events) {
                          if (calendarViewModel.hasGoalsForDate(date)) {
                            return Positioned(
                              top: 35,
                              child: Container(
                                width: 10,
                                height: 10,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            );
                          }
                          return null;
                        },
                      ),
                      onDaySelected:
                          (DateTime selectedDay, DateTime focusedDay) {
                            calendarViewModel.updateSelectedDay(selectedDay);
                            calendarViewModel.updateFocusedDay(focusedDay);
                          },
                      calendarStyle: CalendarStyle(
                        selectedDecoration: const BoxDecoration(
                          color: Colors.blueAccent, // 선택된 날짜 색상
                          shape: BoxShape.circle,
                        ),

                        outsideDaysVisible: false, // 달력 밖의 날짜 숨기기
                        weekendTextStyle: const TextStyle().copyWith(
                          color: Colors.red,
                        ), // 주말 텍스트 색상
                        defaultTextStyle: const TextStyle().copyWith(
                          color: Colors.black,
                        ), // 기본 텍스트 색상
                        selectedTextStyle: const TextStyle(color: Colors.white),
                      ),
                      daysOfWeekStyle: const DaysOfWeekStyle(
                        weekdayStyle: TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ), // 평일 스타일
                        weekendStyle: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ), // 주말 스타일
                      ),
                      headerStyle: const HeaderStyle(
                        titleCentered: true, // 월 타이틀 가운데 정렬
                        formatButtonVisible: false, // 포맷 버튼 숨기기
                        titleTextStyle: TextStyle(
                          fontSize: 18.0,
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.bold,
                        ),
                        leftChevronIcon: Icon(
                          Icons.chevron_left,
                          color: Colors.blueAccent,
                        ),
                        rightChevronIcon: Icon(
                          Icons.chevron_right,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 13.0),
                          child: Text(
                            calendarViewModel.getFormattedDate(selectedDate),
                            style: const TextStyle(fontSize: 18),
                          ),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                _showProgressBottomSheet(
                                  context,
                                  calendarViewModel,
                                  Provider.of<GoalViewModel>(
                                    context,
                                    listen: false,
                                  ), // GoalViewModel 전달
                                );
                              },
                              icon: const Icon(Icons.bar_chart_outlined),
                            ),
                            IconButton(
                              onPressed: () {
                                showModalBottomSheet<void>(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return _GoalSelectionBottomSheet(
                                      selectedDate: selectedDate,
                                    );
                                  },
                                );
                              },
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        ),
                      ],
                    ),

                    // GoalViewModel에 대한 Consumer를 추가해 목표 목록을 표시
                    Consumer<GoalViewModel>(
                      builder: (context, goalViewModel, child) {
                        return Column(
                          children: goalStatusForSelectedDate.entries
                              .where(
                                (entry) =>
                                    entry.value && // 목표가 해당 날짜에 계획되었는지 확인
                                    entry.key < goalViewModel.goals.length,
                              )
                              .map((entry) {
                                final goal = goalViewModel.goals[entry.key];
                                final isGoalCompleted = calendarViewModel
                                    .isGoalCompletedForDate(
                                      selectedDate,
                                      entry.key,
                                    ); // 목표 완료 상태 확인
                                return ListTile(
                                  title: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        goal.text,
                                        style: const TextStyle(fontSize: 25),
                                      ),
                                      ElevatedButton(
                                        onPressed: () {
                                          // 확인 버튼 클릭 시 처리할 로직 추가
                                          calendarViewModel.dialogBuilder(
                                            context,
                                            goal.text,
                                            entry.key,
                                          );
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: isGoalCompleted
                                              ? Colors.blue
                                              : Colors
                                                    .white, // 완료 시 파란색, 미완료 시 흰색
                                          shape: const CircleBorder(),
                                          padding: const EdgeInsets.all(12),
                                        ),
                                        child: const Text(
                                          '완료',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              })
                              .toList(),
                        );
                      },
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _GoalSelectionBottomSheet extends StatefulWidget {
  final DateTime selectedDate;

  const _GoalSelectionBottomSheet({super.key, required this.selectedDate});

  @override
  __GoalSelectionBottomSheetState createState() =>
      __GoalSelectionBottomSheetState();
}

class __GoalSelectionBottomSheetState extends State<_GoalSelectionBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Consumer2<GoalViewModel, CalendarViewModel>(
      builder: (context, goalViewModel, calendarViewModel, child) {
        final goalStatusForSelectedDate = calendarViewModel
            .getGoalStatusForDate(widget.selectedDate);

        return SizedBox(
          height: 500,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Text(
                  "오늘 날짜: ${calendarViewModel.getFormattedDate(widget.selectedDate)}",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: goalViewModel.goals.length,
                  itemBuilder: (context, index) {
                    final goal = goalViewModel.goals[index];
                    final isChecked = goalStatusForSelectedDate[index] ?? false;

                    return Row(
                      children: [
                        Checkbox(
                          value: isChecked,
                          onChanged: (bool? value) {
                            setState(() {
                              calendarViewModel.toggleGoalStatus(
                                widget.selectedDate,
                                index,
                              );

                              // 선택된 목표와 날짜 정보를 출력
                              print(
                                "Date: ${calendarViewModel.getFormattedDate(widget.selectedDate)}, Goal: ${goal.text}, Checked: $value",
                              );
                            });
                          },
                          activeColor: Colors.green,
                          checkColor: Colors.white,
                        ),
                        Expanded(child: ListTile(title: Text(goal.text))),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

void _showProgressBottomSheet(
  BuildContext context,
  CalendarViewModel calendarViewModel,
  GoalViewModel goalViewModel,
) {
  // 현재 월에 대한 진행률 계산
  int currentYear = calendarViewModel.selectedDay.year;
  int currentMonth = calendarViewModel.selectedDay.month;
  Map<int, double> progressMap = calendarViewModel.calculateMonthlyProgress(
    currentYear,
    currentMonth,
  );

  showModalBottomSheet<void>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (BuildContext context) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '목표 진행률',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.maxFinite,
              height: 300, // 높이를 원하는 대로 조정
              child: ListView.builder(
                itemCount: goalViewModel.goals.length, // 목표 개수만큼 표시
                itemBuilder: (context, index) {
                  double progress = progressMap[index] ?? 0;
                  final goal = goalViewModel.goals[index]; // 목표 가져오기

                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ListTile(
                      title: Text(goal.text), // 목표 텍스트 표시
                      subtitle: LinearProgressIndicator(
                        value: progress / 100,
                        backgroundColor: Colors.grey[200],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          progress >= 75 ? Colors.green : Colors.red,
                        ),
                      ),
                      trailing: Text('${progress.toStringAsFixed(1)}%'),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // ModalBottomSheet 닫기
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('확인', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      );
    },
  );
}
