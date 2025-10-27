/*
  날짜 : 2025/10/27
  이름 : 한탁원
  내용 : ListView 위젯 실습하기
*/

import 'package:flutter/material.dart';

void main() {
  // runApp(ListViewTest1());
  // runApp(ListViewTest2());
  runApp(ListViewTest3());
}

class ListViewTest1 extends StatelessWidget {
  const ListViewTest1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('01.ListView 위젯 실습')),
        body: ListView(
          children: [
            for (int i = 1; i <= 10; i++)
              Container(
                padding: EdgeInsets.all(10),
                margin: EdgeInsets.all(10),
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  border: Border.all(width: 1, color: Colors.black),
                ),
                child: Text('${i}번째 항목', style: TextStyle(fontSize: 24)),
              ),
          ],
        ),
      ),
    );
  }
}

class ListViewTest2 extends StatelessWidget {
  const ListViewTest2({super.key});

  @override
  Widget build(BuildContext context) {

    List<String> personList = ['김유신', '김춘추', '장보고', '강감찬', '이순신', '정약용', '안중근', '유관순', '안창호', '김철학'];

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('02.ListView.builder 위젯 실습')),
        body: ListView.builder(
          itemCount: personList.length,
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.all(10),
              margin: EdgeInsets.all(10),
              height: 100,
              decoration: BoxDecoration(
                color: Colors.blue[100],
                border: Border.all(width: 1, color: Colors.black),
              ),
              child: Text(personList[index], style: TextStyle(fontSize: 24),),
            );
          },
        ),
      ),
    );
  }
}

class ListViewTest3 extends StatelessWidget {
  const ListViewTest3({super.key});

  @override
  Widget build(BuildContext context) {

    List<User> userList = [
      User('a101', '김유신', '1990-09-01', 23, 'https://picsum.photos/id/237/200/300'),
      User('a102', '김춘추', '1990-09-02', 21, 'https://picsum.photos/id/238/200/300'),
      User('a103', '장보고', '1990-09-03', 33, 'https://picsum.photos/id/239/200/300'),
      User('a104', '강감찬', '1990-09-04', 43, 'https://picsum.photos/id/240/200/300'),
      User('a105', '이순신', '1990-09-05', 53, 'https://picsum.photos/id/241/200/300'),
    ];
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('03.ListView.seperated 위젯 실습')),
        body: ListView.separated(
          itemCount: userList.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage(userList[index].avatar),
              ),
              title: Text('${userList[index].name}(${userList[index].userid})'),
              subtitle: Text('${userList[index].age}세, ${userList[index].birth}'),
              trailing: Icon(Icons.more_vert),
              onTap: (){
                print('클릭!');
              },
            );
          },
          separatorBuilder: (BuildContext context, int index){
            return Divider(height: 1, color: Colors.black,);
          },
        ),
      ),
    );
  }
}

class User {
  String userid;
  String name;
  String birth;
  int age;
  String avatar;

  User(this.userid, this.name, this.birth, this.age, this.avatar);
}