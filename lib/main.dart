import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ApiPage(),
    );
  }
}

class ApiPage extends StatefulWidget {
  const ApiPage({super.key});

  @override
  State<ApiPage> createState() => _ApiPageState();
}

class _ApiPageState extends State<ApiPage> {
  List ApiData = [];

  Future fetchData() async {
    final ApiFinalData = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/posts/"),
    );

    if (ApiFinalData.statusCode == 200) {
      setState(() {
        ApiData = jsonDecode(ApiFinalData.body);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("API Example")),
      body: ListView.builder(
        itemCount: ApiData.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(ApiData[index]['id'].toString()),
            subtitle: Text(ApiData[index]['body']),
          );
        },
      ),
    );
  }
}
