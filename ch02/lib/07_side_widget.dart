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
      home: const MyHomePage(title: '07. 크기 관련 위젯 실습'),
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
          Container(
            color: Colors.yellow,
            child: IntrinsicWidth(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    color: Colors.red,
                    width: 100,
                    height: 150,
                    child: Text('A', style: TextStyle(fontSize: 50),),
                  ),
                  Container(
                    color: Colors.blue,
                    width: 200,
                    height: 200,
                    child: Text('B', style: TextStyle(fontSize: 50),),
                  ),
                ],
              ),
            ),
          ),

          Container(
            color: Colors.yellow,
            child: Row(
              children: [
                Container(
                  color: Colors.red,
                  width: 100,
                  height: 300,
                ),
                Container(
                  color: Colors.blue,
                  width: 200,
                  height: 300,
                )
              ],
            ),
          )
        ],
      )
   );
  }
}
