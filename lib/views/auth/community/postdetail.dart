import 'dart:io';
import 'package:flutter/material.dart';

class PostDetailPage extends StatelessWidget {
  final String title;
  final String content;
  final File? image;

  // 생성자에서 게시글 정보를 받음
  const PostDetailPage({
    Key? key,
    required this.title,
    required this.content,
    this.image,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title), // 제목을 상단에 표시
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (image != null) // 이미지가 있을 경우 표시
              Image.file(
                image!,
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              content, // 전체 내용 표시
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
