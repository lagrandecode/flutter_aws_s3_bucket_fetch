import 'package:fetch_springboot_aws_images/services/student_api.dart';
import 'package:flutter/material.dart';

import 'model/student.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Student>> future;

  @override
  void initState() {
    future = StudentApi.fetchStudents();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<List<Student>>(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text("error: ${snapshot.error}"));
          }
          final student = snapshot.data;
          if (student!.isEmpty) {
            return Center(child: Text("No student yet"));
          }
          return GridView.builder(
            itemCount: student.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemBuilder: (context, __) => Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              
              child: Center(child: Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(student[__].imageUrl!,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,),
                ),
              )),
            ),
          );
        },
      ),
    );
  }
}
