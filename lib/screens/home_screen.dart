import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:newsapi/api_request.dart';
import 'package:newsapi/modal/response.dart';
import 'package:newsapi/modal/result.dart';
import 'package:newsapi/screens/content_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isLoading = false;
  List<Result> allSectionData = [];
  Future<void> fetchaSections() async {
    setState(() {
      isLoading = true;
    });
    final response = await http.get(Uri.parse(ApiRequests.sections));
    if (response.statusCode == 200) {
      final decodedToken = jsonDecode(response.body);
      final resultMain = Response.fromJson(decodedToken["response"]);
      setState(() {
        allSectionData = resultMain.results;
        isLoading = false;
      });
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Something went wrong'),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    fetchaSections();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('All Sections'),
        ),
        body: isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : ListView.builder(
                itemCount: allSectionData.length,
                itemBuilder: (context, index) {
                  final categories = allSectionData[index];
                  return ListTile(
                    title: Text(categories.webTitle),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ContentScreen(sectionId: categories.id),
                        ),
                      );
                    },
                  );
                },
              ));
  }
}
