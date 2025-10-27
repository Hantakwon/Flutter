import 'dart:ffi';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: '09. 버튼 제스처 위젯 실습'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.question_answer),
        onPressed: (){
          print('플로팅 버튼 클릭');
        },
      ),
      body: Column(
        children: [
          TextButton(onPressed: (){
            print('텍스트 버튼 클릭');
          },
            child: const Text('텍스트 버튼'),
          ),
          
          OutlinedButton(
              onPressed: (){
                print('아웃라인 버튼 클릭');
              },
              child: const Text('아웃라인 버튼'),
          ),

          ElevatedButton(
            onPressed: (){
              print('엘레베이트 버튼 클릭');
            },
            child: const Text('엘레베이트 버튼'),
          ),

          IconButton(
            onPressed: (){
              print('아이콘 버튼 클릭');
            },
            icon: Icon(Icons.plus_one),
          ),

          GestureDetector(
            onTap: (){
              print('탭 제스처');
            },
            onDoubleTap: (){
              print('더블탭 제스처');
            },
            onLongPress: (){
              print('롱프레스 제스처');
            },
            child: Container(
              width: 400,
              height: 200,
              padding: const EdgeInsets.all(30),
              color: Colors.blue,
              child: Text('제스처 감지 박스')
            )
          )
        ],
      ),
    );
  }
}
