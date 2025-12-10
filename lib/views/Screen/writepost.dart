import 'dart:io';
import 'package:flutter/material.dart';
import 'package:haru_new/views/Screen/profile.dart';
import 'package:haru_new/views/Widget/checkbox.dart';
import 'package:image_picker/image_picker.dart';

class Writepost extends StatefulWidget {
  // 콜백 함수 정의: 글 작성이 완료되었을 때 호출될 함수
  final Function(String title, String content, File? image)? onPostCompleted;

  const Writepost({Key? key, this.onPostCompleted}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _WritepostState();
}

class _WritepostState extends State<Writepost> {
  File? _image;
  final picker = ImagePicker();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();

  Future getImageGallery() async {
    final pickedFile = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    setState(() {
      if (pickedFile != null) {
        _image = File(pickedFile.path);
      } else {
        print("No Image Picked");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('제목', style: TextStyle(fontSize: 30)),
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.purple, width: 2),
                ),
              ),
            ),
            SizedBox(height: 30),
            Text('썸네일', style: TextStyle(fontSize: 30)),
            Container(
              height: MediaQuery.of(context).size.height / 5,
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.purple, width: 2),
                ),
              ),
              child: Center(
                child: Container(
                  height: MediaQuery.of(context).size.height / 6,
                  width: MediaQuery.of(context).size.width / 3,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                  ),
                  child: InkWell(
                    onTap: () {
                      getImageGallery();
                    },
                    child: _image != null
                        ? Image.file(_image!.absolute, fit: BoxFit.cover)
                        : Center(child: Icon(Icons.add)),
                  ),
                ),
              ),
            ),
            SizedBox(height: 50),
            Text('내용', style: TextStyle(fontSize: 30)),
            TextField(
              controller: _contentController,
              decoration: InputDecoration(border: OutlineInputBorder()),
              minLines: 10,
              maxLines: null,
              keyboardType: TextInputType.multiline,
            ),
            SizedBox(height: 20),
            Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(child: CheckboxWidget(title: '커뮤니티')),
                  SizedBox(width: 10),
                  Expanded(child: CheckboxWidget(title: '피드백')),
                ],
              ),
            ),
            SizedBox(height: 45),
            Center(
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height / 10,
                decoration: BoxDecoration(
                  color: Colors.purple, // Container의 배경색을 보라색으로 설정
                  borderRadius: BorderRadius.circular(0), // 둥근 모서리 제거
                ),
                child: InkWell(
                  onTap: () {
                    // 완료 버튼을 누르면 콜백 함수 호출
                    if (widget.onPostCompleted != null) {
                      widget.onPostCompleted!(
                        _titleController.text,
                        _contentController.text,
                        _image,
                      );
                    }

                    // 글 작성 후 페이지 닫기
                    Navigator.pop(context);
                  },
                  child: Center(
                    child: Text(
                      '완료',
                      style: TextStyle(color: Colors.white, fontSize: 22),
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
