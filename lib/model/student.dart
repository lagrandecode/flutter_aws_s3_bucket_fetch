


class Student{
  final String id;
  final String name;
  final String? imageUrl;

  Student({required this.id, required this.name, required this.imageUrl});

  factory Student.fromJson(Map<String, dynamic> json){
    return Student(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String?,
    );
  }
}