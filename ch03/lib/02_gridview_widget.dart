/*
  날짜 : 2025/10/27
  이름 : 한탁원
  내용 : GridView 위젯 실습하기
*/

import 'package:flutter/material.dart';

void main(){
  runApp(GridViewTest());
}

class GridViewTest extends StatelessWidget {
  const GridViewTest({super.key});

  @override
  Widget build(BuildContext context) {

    List<String> cities = ['서울', '대전', '대구', '부산', '광주'];

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('02. GridView 위젯 실습'),
        ),
        body: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, // 한줄 표시 개수
              crossAxisSpacing: 10, // 가로 간격
              mainAxisSpacing: 10, // 세로 간격
              childAspectRatio: 1 / 1 // 가로 세로 비율
            ),
            itemCount: cities.length,
            itemBuilder: (context, index) {
              return Card(
                child: Center(
                  child: Text(cities[index], style: TextStyle(fontSize: 50),),
                ),
              );
            }
        )
      ),
    );
  }
}