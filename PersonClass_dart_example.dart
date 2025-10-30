class Person {
  String name;
  int age;
  String? email;

  // Default constructor
  Person(this.name, this.age, {this.email});

  // Named constructor
  Person.adult(String name, {this.email}) : name = name, age = 18;

  // Another named constructor
  Person.child(String name, int age) : name = name, age = age < 18 ? age : 17, email = null;

  @override
  String toString() {
    return 'Person{name: $name, age: $age, email: $email}';
  }
}

void main() {
  // Using the default constructor
  var person1 = Person('John Doe', 25, email: 'john@example.com');
  
  // Using the named constructor
  var person2 = Person.adult('Jane Smith', email: 'jane@example.com');
  
  // Using another named constructor
  var person3 = Person.child('Bob', 12);

  print(person1);
  print(person2);
  print(person3);
}