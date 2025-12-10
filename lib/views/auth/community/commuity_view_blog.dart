import 'dart:io';
import 'package:flutter/material.dart';
import 'package:haru_new/views/Screen/writepost.dart'; // 글 작성 페이지 임포트
import 'package:haru_new/views/auth/community/postdetail.dart';
import 'package:http/http.dart' as http; // HTTP 요청을 위해 http 패키지 임포트
import 'dart:convert'; // JSON 데이터를 디코딩하기 위해 사용
// 상세 페이지 임포트

class BlogHomePage extends StatefulWidget {
  const BlogHomePage({super.key});

  @override
  _BlogHomePageState createState() => _BlogHomePageState();
}

class _BlogHomePageState extends State<BlogHomePage> {
  List posts = []; // 게시글을 저장하는 리스트

  @override
  void initState() {
    super.initState();
    // fetchPosts(); // 페이지가 초기화될 때 게시글을 불러옴
  }

  // REST API에서 게시글 목록을 가져오는 함수
  Future<void> fetchPosts() async {
    final response = await http.get(Uri.parse('https://api.example.com/posts'));

    if (response.statusCode == 200) {
      setState(() {
        posts = json.decode(response.body); // JSON 데이터를 디코딩하여 리스트에 저장
      });
    } else {
      throw Exception('Failed to load posts');
    }
  }

  // 게시글 추가 함수: 새로운 게시글을 리스트에 추가하는 역할
  void addPost(String title, String content, File? image) {
    setState(() {
      posts.add({
        'title': title,
        'content': content,
        'image': image, // 이미지가 있는 경우 추가
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Community Blog')),
      // 게시글 목록을 리스트 형태로 생성
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: posts[index]['image'] != null
                  ? Image.file(
                      posts[index]['image'], // 썸네일 이미지 표시
                      width: 50, // 썸네일 너비
                      height: 50, // 썸네일 높이
                      fit: BoxFit.cover, // 썸네일 크기에 맞게 표시
                    )
                  : const Icon(Icons.image_not_supported), // 이미지가 없을 때 대체 아이콘
              title: Text(posts[index]['title']), // 게시글 제목
              subtitle: Text(
                posts[index]['content'], // 게시글 내용 중 2줄만 표시
                maxLines: 2, // 최대 2줄까지만 표시
                overflow: TextOverflow.ellipsis, // 나머지는 '...'으로 표시
              ),
              onTap: () {
                // 게시글 클릭 시 PostDetailPage로 이동, 모든 데이터 전달
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PostDetailPage(
                      title: posts[index]['title'],
                      content: posts[index]['content'],
                      image: posts[index]['image'],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Writepost 페이지로 이동하고 새 게시글을 추가하는 콜백 전달
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Writepost(
                onPostCompleted: addPost, // 글 작성 후 리스트에 추가
              ),
            ),
          );
        },
        child: const Icon(Icons.add), // 플로팅 버튼에 추가 아이콘
      ),
    );
  }
}
