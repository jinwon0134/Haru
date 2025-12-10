import 'package:flutter/material.dart';
import 'package:haru_new/views/Screen/profile.dart';
import 'package:haru_new/views/Screen/writepost.dart';
import 'package:haru_new/views/auth/community/commuity_view_blog.dart';
import 'package:haru_new/views/calendar/calendar_view.dart';
import 'package:provider/provider.dart';
import 'home_view_model.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:haru_new/views/goal/goal_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // HomeViewModel을 제공하는 ChangeNotifierProvider
      create: (_) => HomeViewModel(),
      child: Consumer<HomeViewModel>(
        // HomeViewModel의 상태를 감시하는 Consumer
        builder: (context, viewModel, child) {
          return Scaffold(
            // 현재 선택된 탭에 따라 화면을 보여주는 IndexedStack
            body: IndexedStack(
              index: viewModel.selectedIndex,
              children: const <Widget>[
                // BlogHomePage(),
                GoalView(),
                // Writepost(),
                CalendarView(),
                //ProfileScreen(),
              ],
            ),
            bottomNavigationBar: Container(
              // BottomNavigationBar를 감싸는 Container
              decoration: BoxDecoration(
                color: Colors.white, // 배경색 흰색으로 설정
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1), // 그림자 색상 및 투명도 설정
                    spreadRadius: 3, // 그림자의 퍼짐 정도
                    blurRadius: 10, // 그림자의 흐림 정도
                    offset: const Offset(0, 3), // 그림자의 위치 (x, y 축)
                  ),
                ],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20), // 좌측 상단 모서리 둥글게
                  topRight: Radius.circular(20), // 우측 상단 모서리 둥글게
                ),
              ),
              child: ClipRRect(
                // BottomNavigationBar의 모서리를 둥글게 클리핑
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20), // 좌측 상단 모서리 둥글게
                  topRight: Radius.circular(20), // 우측 상단 모서리 둥글게
                ),
                child: BottomNavigationBar(
                  backgroundColor: Colors.white, // 네비게이션 바의 배경색
                  type: BottomNavigationBarType.fixed, // 아이템이 고정된 형태
                  selectedItemColor: Colors.blueAccent, // 선택된 아이템의 색상
                  unselectedItemColor: Colors.grey, // 선택되지 않은 아이템의 색상
                  showSelectedLabels: true, // 선택된 아이템의 레이블 표시 여부
                  showUnselectedLabels: false, // 선택되지 않은 아이템의 레이블 표시 여부
                  selectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.bold, // 선택된 아이템의 레이블 폰트 굵게 설정
                    fontSize: 12, // 레이블 폰트 크기 설정
                  ),
                  items: const <BottomNavigationBarItem>[
                    // 각 탭에 사용할 아이콘과 레이블 설정
                    // BottomNavigationBarItem(
                    //   icon: FaIcon(FontAwesomeIcons.users), // 커뮤니티 아이콘
                    //   label: 'Community', // 커뮤니티 탭 레이블
                    // ),
                    BottomNavigationBarItem(
                      icon: FaIcon(FontAwesomeIcons.circleCheck), // 목표 설정 아이콘
                      label: 'Goal', // 목표 설정 탭 레이블
                    ),
                    // BottomNavigationBarItem(
                    //   icon: FaIcon(FontAwesomeIcons.circlePlus), // 알림 아이콘
                    //   label: 'Notifications', // 알림 탭 레이블
                    // ),
                    BottomNavigationBarItem(
                      icon: FaIcon(FontAwesomeIcons.calendar), // 캘린더 아이콘
                      label: 'Calendar', // 캘린더 탭 레이블
                    ),
                    // BottomNavigationBarItem(
                    //   icon: FaIcon(FontAwesomeIcons.user), // 프로필 아이콘
                    //   label: 'Profile', // 프로필 탭 레이블
                    // ),
                  ],
                  currentIndex: viewModel.selectedIndex, // 현재 선택된 탭의 인덱스
                  onTap: viewModel.onItemTapped, // 탭이 선택될 때 호출되는 메서드
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
