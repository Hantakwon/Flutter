/*
  날짜 : 2025/10/27
  이름 : 한탁원
  내용 : PageView 위젯 실습하기
*/

import 'package:flutter/material.dart';

void main() {
  runApp(PageViewTest2());
}

class PageViewTest extends StatelessWidget {
  const PageViewTest({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title : Text('03.PageView 위젯 실습'),),
        body: PageView(
          children: [
            Container(
              color: Colors.red,
              alignment: Alignment.center,
              child: Text('페이지 1', style: TextStyle(fontSize: 30),),
            ),
            Container(
              color: Colors.green,
              alignment: Alignment.center,
              child: Text('페이지 2', style: TextStyle(fontSize: 30),),
            ),
            Container(
              color: Colors.blue,
              alignment: Alignment.center,
              child: Text('페이지 3', style: TextStyle(fontSize: 30),),
            )
          ],
        ),
      ),
    );
  }
}

class PageViewTest2 extends StatefulWidget {
  const PageViewTest2({super.key});

  @override
  State<PageViewTest2> createState() {
    return _PageViewTest2State();
  }

}

class _PageViewTest2State extends State<PageViewTest2> {

  // PageView Controller 생성
  final PageController _pageController = PageController(
    initialPage: 0
  );

  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title : Text('03.PageView 위젯 실습'),),
        body: PageView(
          controller: _pageController,
          onPageChanged: (index){
            setState(() {
              _currentPage = index;
            });
            print('_currentPage : $_currentPage');
          },
          children: [
            Container(
              color: Colors.red,
              alignment: Alignment.center,
              child: Text('페이지 ${_currentPage + 1}', style: TextStyle(fontSize: 30),),
            ),
            Container(
              color: Colors.green,
              alignment: Alignment.center,
              child: Text('페이지 ${_currentPage + 1}', style: TextStyle(fontSize: 30),),
            ),
            Container(
              color: Colors.blue,
              alignment: Alignment.center,
              child: Text('페이지 ${_currentPage + 1}', style: TextStyle(fontSize: 30),),
            )
          ],
        ),
      ),
    );
  }
}