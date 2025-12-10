import 'package:flutter/material.dart';

class CheckboxWidget extends StatefulWidget {
  final String title; // 외부에서 전달받을 텍스트

  const CheckboxWidget({super.key, required this.title});

  @override
  _CheckboxWidgetState createState() => _CheckboxWidgetState();
}

class _CheckboxWidgetState extends State<CheckboxWidget> {
  bool _isChecked = false; // 체크박스의 초기 상태

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: CheckboxListTile(
        title: Text(widget.title), // 외부에서 전달받은 텍스트 사용
        value: _isChecked,
        onChanged: (bool? value) {
          setState(() {
            _isChecked = value ?? false;
          });
        },
        controlAffinity: ListTileControlAffinity.leading,
        activeColor: Colors.purple,
        checkColor: Colors.white,
      ),
    );
  }
}
