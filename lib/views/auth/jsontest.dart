// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// import 'package:haru/views/Widget/checkbox.dart';
// import '../Widget/eyes.dart';
// import 'package:haru/views/auth/login_view.dart';

// class Joinmembership extends StatefulWidget {
//   const Joinmembership({super.key});

//   @override
//   _JoinmembershipState createState() => _JoinmembershipState();
// }

// class _JoinmembershipState extends State<Joinmembership>
//     with SingleTickerProviderStateMixin {
//   final TextEditingController _usernameController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   final TextEditingController _confirmPasswordController =
//       TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _nicknameController = TextEditingController();

//   String? _usernameError;
//   String? _passwordError;
//   String? _emailError;

//   final List<String> _existingUsernames = ['user1', 'user2', 'example'];

//   late TabController _tabController;

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     _tabController.addListener(() {
//       setState(() {}); // 탭 변경 시 상태 업데이트
//     });
//   }

//   @override
//   void dispose() {
//     _usernameController.dispose();
//     _passwordController.dispose();
//     _confirmPasswordController.dispose();
//     _emailController.dispose();
//     _nicknameController.dispose();
//     _tabController.dispose();
//     super.dispose();
//   }

//   void _checkUsername() {
//     setState(() {
//       if (_existingUsernames.contains(_usernameController.text)) {
//         _usernameError = '아이디가 중복되었습니다. 다른 아이디를 입력해주세요.';
//       } else {
//         _usernameError = null;
//       }
//     });
//   }

//   void _checkPassword() {
//     setState(() {
//       if (_passwordController.text != _confirmPasswordController.text) {
//         _passwordError = '비밀번호가 일치하지 않습니다.';
//       } else {
//         _passwordError = null;
//       }
//     });
//   }

//   void _checkEmail() {
//     setState(() {
//       String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
//       RegExp regex = RegExp(pattern);
//       if (!regex.hasMatch(_emailController.text)) {
//         _emailError = '유효한 이메일 주소를 입력해주세요.';
//       } else {
//         _emailError = null;
//       }
//     });
//   }

//   Future<void> _registerUser() async {
//     // 유효성 검사
//     _checkUsername();
//     _checkPassword();
//     _checkEmail();

//     if (_usernameError != null ||
//         _passwordError != null ||
//         _emailError != null) {
//       return; // 오류가 있는 경우 회원가입 요청을 보내지 않음
//     }

//     // 서버로 데이터 전송
//     final url = Uri.parse(
//         'http://default-register-login-4b080-26164746-1a145793f986.kr.lb.naverncp.com:80/api/user/register');

//     final response = await http.post(
//       url,
//       headers: {'Content-Type': 'application/json'},
//       body: json.encode({
//         'userId': _usernameController.text,
//         'userPassword': _passwordController.text,
//         'userEmail': _emailController.text,
//         'userNickname': _nicknameController.text,
//       }),
//     );

//     if (response.statusCode == 200) {
//       // 회원가입 성공
//       _showDialog('회원가입 성공', '회원가입이 완료되었습니다.');
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (context) => const LogIn()),
//       );
//     } else {
//       // 회원가입 실패
//       _showDialog('회원가입 실패', '회원가입 중 문제가 발생했습니다.');
//     }
//   }

//   void _showDialog(String title, String content) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           title: Text(title),
//           content: Text(content),
//           actions: <Widget>[
//             TextButton(
//               child: const Text('확인'),
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _goToNextTab() {
//     if (_tabController.index < _tabController.length - 1) {
//       _tabController.animateTo(_tabController.index + 1);
//     } else {
//       _registerUser(); // 마지막 탭에서 완료 버튼 클릭 시 회원가입 처리
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('회원가입'),
//         bottom: TabBar(
//           controller: _tabController,
//           tabs: List.generate(4, (index) {
//             bool isSelected = _tabController.index == index;
//             return Tab(
//               child: Container(
//                 width: 30,
//                 height: 30,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: isSelected ? Colors.purple : Colors.white,
//                 ),
//                 child: Center(
//                   child: Text(
//                     (index + 1).toString(),
//                     style: const TextStyle(
//                       color: Colors.black,
//                     ),
//                   ),
//                 ),
//               ),
//             );
//           }),
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           // 첫 번째 탭
//           const Center(child: Text('개인정보 동의서')),
//           // 두 번째 탭
//           const Center(child: Text('본인인증')),
//           // 세 번째 탭
//           Center(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text('아이디', style: TextStyle(fontSize: 20)),
//                     TextField(
//                       controller: _usernameController,
//                       decoration: InputDecoration(
//                         hintText: '아이디를 입력하세요.',
//                         errorText: _usernameError,
//                       ),
//                       onChanged: (value) => _checkUsername(),
//                     ),
//                     const SizedBox(height: 16),
//                     const Text('비밀번호', style: TextStyle(fontSize: 20)),
//                     TextField(
//                       controller: _passwordController,
//                       obscureText: true,
//                       decoration: InputDecoration(
//                         hintText: '비밀번호를 입력하세요.',
//                         errorText: _passwordError,
//                       ),
//                       onChanged: (value) => _checkPassword(),
//                     ),
//                     const SizedBox(height: 16),
//                     const Text('비밀번호 재확인', style: TextStyle(fontSize: 20)),
//                     TextField(
//                       controller: _confirmPasswordController,
//                       obscureText: true,
//                       decoration: const InputDecoration(
//                         hintText: '비밀번호를 다시 입력하세요.',
//                       ),
//                       onChanged: (value) => _checkPassword(),
//                     ),
//                     const SizedBox(height: 16),
//                     const Text('닉네임', style: TextStyle(fontSize: 20)),
//                     TextField(
//                       controller: _nicknameController,
//                       decoration: const InputDecoration(
//                         hintText: '닉네임을 입력하세요.',
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     const Text('이메일', style: TextStyle(fontSize: 20)),
//                     TextField(
//                       controller: _emailController,
//                       decoration: InputDecoration(
//                         hintText: 'ex) xxxxx@naver.com',
//                         errorText: _emailError,
//                       ),
//                       onChanged: (value) => _checkEmail(),
//                     ),
//                     const SizedBox(height: 16),
//                     const CheckboxWidget(title: '전체동의'),
//                     const SizedBox(height: 30),
//                     Center(
//                       child: ElevatedButton(
//                         onPressed: _goToNextTab,
//                         child: const Text('완료'),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           // 네 번째 탭
//           Center(
//             child: ElevatedButton(
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (context) => const LogIn()),
//                 );
//               },
//               child: const Text('로그인 페이지로 돌아갑니다.'),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
