import 'package:flutter/material.dart';
import 'package:haru_new/views/auth/sign_up_view.dart';
import 'package:haru_new/views/auth/search_user_info_view.dart';
import 'package:haru_new/views/Screen/writepost.dart';
import 'package:haru_new/views/Widget/checkbox.dart';
import 'package:haru_new/views/Widget/eyes.dart';
import 'package:haru_new/views/auth/search_user_info_view.dart';
import 'package:haru_new/views/auth/sign_up_view.dart';
import 'package:haru_new/views/goal/goal_view.dart';
import 'package:haru_new/views/home/home_view.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  Future<void> _handleLogin() async {
    Map<String, String> loginData = {
      'email': _emailController.text,
      'password': _passwordController.text,
    };

    try {
      final response = await http.post(
        Uri.parse(
          'http://default-user-api-service-43f3f-26896098-9700be64887c.kr.lb.naverncp.com:80/api/user/login',
        ),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(loginData),
      );

      if (response.statusCode == 200) {
        print(response.statusCode);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const HomeView()),
        );
      } else {
        print(response.statusCode);
        _showErrorDialog('로그인 실패', '아이디 또는 비밀번호가 일치하지 않습니다.');
      }
    } catch (e) {
      print("Error: $e");
      _showErrorDialog('네트워크 오류', '서버에 연결할 수 없습니다.');
    }
  }

  void _showErrorDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actions: [
            TextButton(
              child: const Text("확인"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: const Text(
          '로그인',
          style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const SizedBox(height: 60),
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height / 10,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.purple),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(hintText: '이메일을 입력하세요'),
                  style: const TextStyle(color: Colors.black, fontSize: 24),
                ),
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height / 10,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.purple),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: PasswordTextField(
                  controller: _passwordController,
                  hintText: '비밀번호를 입력하세요',
                ),
              ),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height / 8,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const CheckboxWidget(title: '전체 동의'),
                  TextButton(
                    style: TextButton.styleFrom(
                      textStyle: const TextStyle(fontSize: 20),
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Pwword()),
                      );
                    },
                    child: const Text('아이디 / 비밀번호 찾기'),
                  ),
                ],
              ),
            ),
            Center(
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height / 10,
                decoration: BoxDecoration(
                  color: Colors.purple,
                  borderRadius: BorderRadius.circular(0),
                ),
                child: InkWell(
                  onTap: _handleLogin, // _handleLogin 호출로 변경
                  child: const Center(
                    child: Text(
                      '로그인',
                      style: TextStyle(color: Colors.white, fontSize: 22),
                    ),
                  ),
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const SignUpView()),
                );
              },
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: Container(
                  width: MediaQuery.of(context).size.width,
                  height: MediaQuery.of(context).size.height / 10,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey),
                  ),
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '회원가입',
                          style: TextStyle(color: Colors.purple, fontSize: 24),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
