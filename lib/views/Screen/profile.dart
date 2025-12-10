import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 앱바(AppBar)를 설정합니다. 앱바에는 화면의 제목이 표시됩니다.
      appBar: AppBar(
        title: const Center(child: Text('프로필')),
      ),
      body: Column(
        children: [
          // 프로필 헤더 영역을 설정합니다.
          Container(
            padding: const EdgeInsets.all(16.0), // 전체 패딩을 16.0으로 설정합니다.
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey.shade300, width: 1),
              ),
              color: Colors.white, // 배경색을 흰색으로 설정합니다.
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 프로필 사진을 표시합니다.
                CircleAvatar(
                  radius: 40, // 원형 프로필 사진의 반지름을 40으로 설정합니다.
                  /*backgroundImage: NetworkImage(
                      'https://example.com/profile.jpg'),*/ // 프로필 사진의 URL을 설정합니다.
                ),
                SizedBox(width: 16), // 프로필 사진과 사용자 정보 사이에 16의 간격을 추가합니다.
                // 사용자 정보를 표시합니다.
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 사용자 이름을 표시합니다.
                      Center(
                        child: Text('닉네임',
                            style: TextStyle(
                                fontSize: 24, fontWeight: FontWeight.bold)),
                      ),
                      // 전체 이름을 표시합니다.

                      SizedBox(height: 8), // 사용자 이름과 통계 사이에 8의 간격을 추가합니다.
                      Center(
                        child: Text('뱃지',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                      Center(
                        child: Text('한 줄 자기소개 ex)flutter 개발자',
                            style: TextStyle(color: Colors.grey)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // 바이오 섹션입니다. 사용자의 소개를 표시합니다.
          const Padding(
            padding: EdgeInsets.all(16.0), // 패딩을 16.0으로 설정합니다.
            child: Text(
              '김진원의 첫 플러터 여행 프로필',
              style: TextStyle(fontSize: 16), // 폰트 크기를 16으로 설정합니다.
            ),
          ),
          // 게시물 그리드입니다. 사용자가 업로드한 이미지를 그리드 형식으로 표시합니다.
          /*Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // 열 수를 3으로 설정합니다.
                crossAxisSpacing: 2.0, // 열 간격을 2.0으로 설정합니다.
                mainAxisSpacing: 2.0, // 행 간격을 2.0으로 설정합니다.
              ),
              itemCount: 30, // 표시할 게시물 수를 설정합니다.
              itemBuilder: (context, index) {
                return Container(
                  color: Colors.grey.shade200, // 게시물의 배경색을 설정합니다.
                  child: Image.network(
                      'https://example.com/post${index + 1}.jpg',
                      fit: BoxFit
                          .cover), // 게시물 이미지를 네트워크에서 가져오고, 이미지의 크기를 맞추도록 설정합니다.
                );
              },
            ),
          ),*/
        ],
      ),
    );
  }
}
