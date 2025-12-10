import 'package:flutter/material.dart';

class PasswordTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String hintText; // hintText 변수 추가

  const PasswordTextField({
    Key? key,
    this.controller,
    required this.hintText, // 생성자에서 hintText 받기
  }) : super(key: key);

  @override
  _PasswordTextFieldState createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  bool _isObscured = true; // 체크박스의 초기 상태

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller, // 전달된 controller를 사용
      obscureText: _isObscured,
      decoration: InputDecoration(
        hintText: widget.hintText, // hintText를 InputDecoration에 추가
        contentPadding: EdgeInsets.zero,
        suffixIcon: IconButton(
          icon: Icon(_isObscured ? Icons.visibility : Icons.visibility_off),
          onPressed: () {
            setState(() {
              _isObscured = !_isObscured;
            });
          },
        ),
      ),
      style: const TextStyle(color: Colors.black, fontSize: 24),
    );
  }
}
