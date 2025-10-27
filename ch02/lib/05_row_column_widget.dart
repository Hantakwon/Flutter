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
      home: const MyHomePage(title: '05.Row/Colume Widget 실습'),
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
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row : 위젯을 가로로 배치하는 위젯
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                color: Colors.red,
              ),
              Container(
                width: 50,
                height: 50,
                color: Colors.green,
              ),
              Container(
                width: 50,
                height: 50,
                color: Colors.blue,
              )
            ],
          ),

          Column(
            children: [
              Container(
                width: 50,
                height: 50,
                color: Colors.red,
              ),
              Container(
                width: 50,
                height: 50,
                color: Colors.green,
              ),
              Container(
                width: 50,
                height: 50,
                color: Colors.blue,
              )
            ],
          ),

          Row(
            children: [
              Column(
                children: [
                  Text('벚꽃'),
                  Image.asset(
                    'images/flower1_360.jpg',
                    width: 100,
                    height: 100,
                    fit: BoxFit.fill,
                  ),
                ],
              ),
              Column(
                children: [
                  Text('코스모스'),
                  Image.asset(
                    'images/flower2_360.jpg',
                    width: 100,
                    height: 100,
                    fit: BoxFit.fill,
                  ),
                ],
              ),
              Column(
                children: [
                  Text('해바라기'),
                  Image.asset(
                    'images/flower3_720.jpg',
                    width: 100,
                    height: 100,
                    fit: BoxFit.fill,
                  ),
                ],
              )
            ],
          ),

          Container(
            width: 400,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.yellow,
              border: Border.all(width: 1)
            ),
            margin: EdgeInsets.symmetric(vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(width: 50, height: 100, color: Colors.red,),
                Container(width: 50, height: 50, color: Colors.green,),
                Container(width: 50, height: 150, color: Colors.blue,),
              ],
            ),
          )

        ],
      )
   );
  }
}
