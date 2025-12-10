import 'package:flutter/material.dart';

import 'package:haru_new/views/Widget/findemail.dart';
import 'package:haru_new/views/Widget/findpwd.dart';

class Pwword extends StatelessWidget {
  const Pwword({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2, // 탭의 개수
      child: Scaffold(
        appBar: AppBar(
          title: const Center(
            child: Text(
              '아이디 / 비밀번호 찾기',
              style: TextStyle(color: Colors.black, fontSize: 24),
            ),
          ),
          bottom: const TabBar(
            tabs: [
              Tab(text: '아이디 찾기'),
              Tab(text: '비밀번호 찾기'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            IdFinder(), // 아이디 찾기 페이지
            PasswordFinder(), // 비밀번호 찾기 페이지
          ],
        ),
      ),
    );
  }
}
