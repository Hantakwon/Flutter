/*
  날짜 : 2025/10/23
  이름 : 한탁원
  내용 : Dart 클래스
*/

class Person {
  String? name;
  int? age;

  void introduce() {
    print('name : ${name}, age : ${age}');
  }
}

class User {
  // private
  String _name;
  String _birth;
  int? _age;

  // 클래스 속성
  static int total = 0;

  // 지연 초기화 속성, 속성을 생성자에서 초기화하지 않고, 객체를 생성 후 특정 메서드에서 초기화
  late String _email;

  // 생성자
  User(this._name, this._birth);

  // 명명된 생성자
  User.withAge(String name, String birth, int age)
      : this._name = name,
        this._birth = birth,
        this._age = age {
    total++;
    print('User.widthAge 호출...');
  }

  User.guest(this._name)
      : this._birth = 'Unknown',
        this._age = 0;

  // 팩토리 생성자 (객체를 캐싱하는 생성자)
  static final Map<String, User> _cache = {};

  factory User.createUser(String name, String birth) {
    if (_cache.containsKey(name)) {
      return _cache[name]!;
    }
    else {
      var newUser = User(name, birth);
      _cache[name] = newUser;
      return newUser;
    }

  }

  // Getter/Setter
  int? get age =>
      _age;

  set setAge(int value) {
    _age = value;
  }

  String get birth =>
      _birth;

  set birth(String value) {
    _birth = value;
  }

  String get name =>
      _name;

  set name(String value) {
    _name = value;
  }

  @override
  String toString() {
    return 'User{_name: $_name, _birth: $_birth, _age: $_age, _email: $_email}';
  }

  void hello(){
    print('name : $_name, birth : $_birth, age : $_age, email : $_email');
  }

  void initEmail(String value){
    if(value.contains("@")){
      _email = value;
    } else {
      print('이메일 형식이 아닙니다.');
    }
  }
}

void main() {
  Person person1 = Person();
  person1.name = '김유신';
  person1.age = 21;
  person1.introduce();

  Person person2 = Person()
    ..name = '김춘추'
    ..age = 21
    ..introduce();

  var user1 = User('홍길동', '1990-09-02');
  user1.initEmail('hong@gmail.com');
  user1.hello();

  // 속성 참조
  print('이름 : ${user1.name}');
  print('나이 : ${user1.age}');

  user1.setAge = 30;
  print(user1);

  var user2 = User.withAge('김유신', '1999-02-03', 23);
  user2.initEmail('kim@naver.com');
  user2.hello();

  var user3 = User.guest('김춘추');
  user3.initEmail('chun@naver.com');
  user3.hello();

  print('전체인원 : ${User.total}');
}