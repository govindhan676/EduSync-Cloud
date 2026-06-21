import 'dart:convert';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class Student {
  final String id;
  final String name;
  final String dept;
  final String phone;

  Student({
    required this.id,
    required this.name,
    required this.dept,
    required this.phone,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ESP32 IoT Dashboard',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: const StudentPage(),
    );
  }
}

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});

  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  final PageController _pageController = PageController();
  final TextEditingController searchController = TextEditingController();

  List<Student> students = [];
  List<Student> filteredStudents = [];

  bool loading = true;
  int currentPage = 0;

  Timer? autoRefreshTimer;

  final String username = "UPI_payments1";
  final String feedKey = "esp001-data";

  // ADD YOUR AIO KEY
  final String aioKey = "YOUR_AIO_KEY";

  @override
  void initState() {
    super.initState();

    fetchStudents();

    autoRefreshTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      fetchStudents();
    });
  }

  @override
  void dispose() {
    autoRefreshTimer?.cancel();
    _pageController.dispose();
    searchController.dispose();
    super.dispose();
  }

  Future<void> fetchStudents() async {
    // setState(() => loading = true);
    try {
      final response = await http.get(
        Uri.parse(
          "https://io.adafruit.com/api/v2/$username/feeds/$feedKey/data",
        ),
        headers: {"X-AIO-Key": aioKey},
      );

      if (response.statusCode == 200) {
        List data = jsonDecode(response.body);

        List<Student> loaded = [];

        for (var item in data) {
          List<String> parts = item["value"].toString().split("|");

          if (parts.length == 4) {
            loaded.add(
              Student(
                id: parts[0],
                name: parts[1],
                dept: parts[2],
                phone: parts[3],
              ),
            );
          }
        }

        setState(() {
          students = loaded.reversed.toList();
          filteredStudents = students;
          currentPage = 0;
          loading = false;
        });
      } else {
        setState(() => loading = false);
      }
    } catch (_) {
      setState(() => loading = false);
    }
  }

  void searchStudent() {
    String id = searchController.text.trim();

    setState(() {
      if (id.isEmpty) {
        filteredStudents = students;
      } else {
        filteredStudents = students.where((s) => s.id == id).toList();
      }
      currentPage = 0;
    });
  }

  void nextPage() {
    if (currentPage < filteredStudents.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void previousPage() {
    if (currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget buildStudentCard(Student s) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Card(
        color: const Color(0xFF1E293B),
        elevation: 12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 45,
                  backgroundColor: Colors.cyan,
                  child: Text(
                    s.name[0],
                    style: const TextStyle(
                      fontSize: 34,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  s.name,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 25),
                Text("ID : ${s.id}", style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 12),
                Text(
                  "Department : ${s.dept}",
                  style: const TextStyle(fontSize: 22),
                ),
                const SizedBox(height: 12),
                Text(
                  "Phone : ${s.phone}",
                  style: const TextStyle(fontSize: 22),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E293B),
        title: const Text("📡 ESP32 IoT Dashboard"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: fetchStudents, icon: const Icon(Icons.refresh)),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Container(
                  margin: const EdgeInsets.all(15),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Text("Students"),
                          Text("${students.length}"),
                        ],
                      ),
                      const Column(
                        children: [
                          Text("Cloud"),
                          Text("ONLINE", style: TextStyle(color: Colors.green)),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: searchController,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: const Color(0xFF1E293B),
                            hintText: "Search Student ID",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: searchStudent,
                        child: const Text("Search"),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Student ${filteredStudents.isEmpty ? 0 : currentPage + 1} / ${filteredStudents.length}",
                ),
                Expanded(
                  child: filteredStudents.isEmpty
                      ? const Center(child: Text("No Student Data Found"))
                      : PageView.builder(
                          controller: _pageController,
                          itemCount: filteredStudents.length,
                          onPageChanged: (i) {
                            setState(() => currentPage = i);
                          },
                          itemBuilder: (context, index) {
                            return buildStudentCard(filteredStudents[index]);
                          },
                        ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: previousPage,
                        child: const Text("◀ Previous"),
                      ),
                      ElevatedButton(
                        onPressed: nextPage,
                        child: const Text("Next ▶"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
