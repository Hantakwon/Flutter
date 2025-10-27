/*
  날짜 : 2025/10/23
  이름 : 한탁원
  내용 : Dart 상속
*/

// 부모클래스
class Animal {
  String _name;

  Animal(this._name);

  void speak(){
    print('speak $_name');
  }

  void move() {
    print('move $_name');
  }
}

class Dog extends Animal {
  String _breed;

  Dog(String name, this._breed) : super(name);

  @override
  void speak(){
    print('$_name($_breed) 멍멍');
  }

  void walk(){
    print('$_name($_breed) 산책 중...');
  }
}

class Cat extends Animal {
  String _breed;

  Cat(String name, this._breed) : super(name);

  @override
  void speak(){
    print('$_name($_breed) 야옹');
  }

  void walk(){
    print('$_name($_breed) 타워 오르는 중...');
  }
}

void main(){
  Animal animal = Animal('동물');
  animal.speak();
  animal.move();

  Animal dog = Dog('바둑이', '시고르자브');
  dog.speak();
  dog.move();

  Animal cat = Cat('나비', '스트릿출신');
  cat.speak();
  cat.move();

  if(dog is Dog){
    dog.walk();
  }
}