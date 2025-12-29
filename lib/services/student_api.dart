




import 'dart:convert';

import '../model/student.dart';

import 'package:http/http.dart' as http;

class StudentApi{
  static const String baseUrl = "http://localhost:8080";


  static Future<List<Student>> fetchStudents() async {
    final res = await http.get(Uri.parse("$baseUrl/api/students"));
    if(res.statusCode != 200){
      throw Exception("failed to fetch students");

    }
    final List data = jsonDecode(res.body);
     return data.map((e) => Student.fromJson(e)).toList();

  }
}