import 'package:flutter/material.dart';
import 'package:haru_new/views/auth/community/commuity_view_blog.dart';
import 'package:haru_new/views/auth/login_view.dart';
import 'package:haru_new/views/calendar/calendar_view_model.dart';
import 'package:haru_new/views/goal/goal_view_model.dart';
import 'package:haru_new/views/home/home_view.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:haru_new/views/auth/login_view.dart';

//앱 시작
void main() async {
  // Flutter 엔진이 초기화될 때까지 기다림
  WidgetsFlutterBinding.ensureInitialized();

  // 로케일 데이터 초기화
  await initializeDateFormatting('ko_KR', null);
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GoalViewModel()),
        ChangeNotifierProvider(create: (_) => CalendarViewModel()),
      ],
      child: const Haru(),
    ),
  );
}

class Haru extends StatelessWidget {
  const Haru({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        fontFamily: 'PretendardRegular',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.white,
        ),
        useMaterial3: true, //
      ),
      home: const HomeView(),
    );
  }
}
