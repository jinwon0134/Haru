import 'package:flutter/material.dart';
import 'package:haru_new/views/calendar/calendar_view.dart';
import 'package:haru_new/views/home/home_view_model.dart';
import 'package:provider/provider.dart';
import 'goal_view_model.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class GoalView extends StatelessWidget {
  const GoalView({super.key});

  @override
  Widget build(BuildContext context) {
    final goalViewModel = Provider.of<GoalViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('목표 설정')),
      body: Padding(
        padding: EdgeInsets.only(
          left: MediaQuery.of(context).size.width * 0.02,
          right: MediaQuery.of(context).size.width * 0.01,
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: goalViewModel.goals.length,
                itemBuilder: (context, index) {
                  final goal = goalViewModel.goals[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      children: [
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.05,
                          child: Text(
                            '${index + 1}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Flexible(
                          flex: 4,
                          child: Stack(
                            children: [
                              TextField(
                                controller: TextEditingController(
                                  text: goal.text,
                                ),
                                decoration: const InputDecoration(
                                  labelText: '목표 입력',
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              Positioned(
                                right:
                                    MediaQuery.of(context).size.width * 0.0001,
                                bottom:
                                    MediaQuery.of(context).size.height * 0.02,
                                child: IconButton(
                                  onPressed: () {
                                    _showDeleteGoalDialog(
                                      context,
                                      goalViewModel,
                                      index,
                                    );
                                  },
                                  icon: const Icon(Icons.delete),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Flexible(
                          flex: 1,
                          child: ElevatedButton(
                            onPressed: () {
                              _showStatusDialog(context, goalViewModel, index);
                            },
                            style: ElevatedButton.styleFrom(
                              shape: const CircleBorder(),
                              padding: const EdgeInsets.all(10.0),
                              backgroundColor: Colors.white,
                            ),
                            child: Text(
                              goal.status,
                              style: const TextStyle(color: Colors.black),
                            ),
                          ),
                        ),
                        // IconButton(
                        //   onPressed: () {
                        //     Provider.of<HomeViewModel>(context, listen: false)
                        //         .onItemTapped(
                        //             3); // CalendarView의 인덱스에 해당하는 값을 입력
                        //   },
                        //   icon: const FaIcon(
                        //     FontAwesomeIcons.calendar,
                        //     color: Colors.black,
                        //   ),
                        // ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddGoalDialog(context, goalViewModel);
        },
        child: Icon(Icons.add, size: MediaQuery.of(context).size.width * 0.1),
      ),
    );
  }

  // 목표 추가하는 dialog
  void _showAddGoalDialog(BuildContext context, GoalViewModel viewModel) {
    final TextEditingController textController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white, // 배경색은 그대로 두고
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // 곡선을 좀 더 강조
          ),
          title: const Text(
            '목표 입력',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 20,
              color: Colors.black87, // 텍스트 색상을 부드럽게
            ),
          ),
          content: TextField(
            controller: textController,
            decoration: InputDecoration(
              hintText: '목표를 입력하세요',
              hintStyle: TextStyle(color: Colors.grey.shade400),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12), // 입력 필드에 곡선 적용
              ),
              filled: true,
              fillColor: Colors.grey.shade100, // 부드러운 배경색 적용
            ),
          ),
          actionsPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // 다이얼로그 닫기
              },
              style: TextButton.styleFrom(
                backgroundColor: Colors.transparent,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                '취소',
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                if (textController.text.isNotEmpty) {
                  viewModel.addGoal(textController.text); // 목표 추가
                  Navigator.pop(context); // 다이얼로그 닫기
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent, // 현대적인 블루 컬러
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 10,
                ),
                shadowColor: Colors.blueAccent.withOpacity(0.5), // 미세한 그림자 효과
                elevation: 3, // 그림자 깊이 조절
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                '확인',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white, // 버튼 텍스트는 깔끔한 화이트로
                  fontSize: 16,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  //목표 삭제하는 dialog
  void _showDeleteGoalDialog(
    BuildContext context,
    GoalViewModel viewModel,
    int index,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white, // 배경 색상
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // 곡선 강조
          ),
          title: const Text(
            '삭제 확인',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.black87, // 부드러운 텍스트 색상
            ),
          ),
          content: const Text(
            '정말 삭제하시겠습니까?',
            style: TextStyle(color: Colors.black54, fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // 다이얼로그 닫기
              },
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                '취소',
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                viewModel.removeGoal(index); // 목표 삭제
                Navigator.pop(context); // 다이얼로그 닫기
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent, // 삭제 버튼 색상
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 3, // 미세한 그림자 효과
              ),
              child: const Text(
                '삭제',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showStatusDialog(
    BuildContext context,
    GoalViewModel viewModel,
    int index,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white, // 배경 색상
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16), // 곡선 강조
          ),
          content: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  viewModel.updateStatus(index, '완료');
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green, // 완료 버튼 색상
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3, // 미세한 그림자 효과
                ),
                child: const Text(
                  '완료',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
              SizedBox(width: MediaQuery.of(context).size.width * 0.05),
              ElevatedButton(
                onPressed: () {
                  viewModel.updateStatus(index, '진행 중');
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange, // 진행 중 버튼 색상
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3, // 미세한 그림자 효과
                ),
                child: const Text(
                  '진행 중',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
