import 'package:flutter/material.dart';

class PasswordFinder extends StatelessWidget {
  const PasswordFinder({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '비밀번호 찾기',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            TextFormField(
              decoration: const InputDecoration(
                labelText: '이메일 입력',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // 비밀번호 찾기 로직 구현
              },
              child: const Text('비밀번호 찾기'),
            ),
          ],
        ),
      ),
    );
  }
}
