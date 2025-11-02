// Student Record Management System in Dart

import 'dart:io';

void main() {
  List<Map<String, dynamic>> students = [];

  print("=== Student Record Management System ===");
  while (true) {
    stdout.write("\nEnter student name (or type 'exit' to finish): ");
    String? name = stdin.readLineSync();
    if (name == null || name.toLowerCase() == 'exit') break;

    stdout.write("Enter student ID: ");
    String? id = stdin.readLineSync();

    // Ensure unique ID
    if (students.any((student) => student['id'] == id)) {
      print("❌ Error: Student ID already exists. Try again!");
      continue;
    }

    stdout.write("Enter student score (0–100): ");
    double? score = double.tryParse(stdin.readLineSync() ?? '');
    if (score == null || score < 0 || score > 100) {
      print("❌ Invalid score. Please enter a number between 0 and 100.");
      continue;
    }

    // Determine grade
    String grade = getGrade(score);

    // Add to list
    students.add({'name': name, 'id': id, 'score': score, 'grade': grade});
    print("✅ Record added successfully!");
  }

  if (students.isEmpty) {
    print("\nNo student records entered.");
    return;
  }

  // Sort students by score in descending order
  students.sort((a, b) => b['score'].compareTo(a['score']));

  // Display all records
  print("\n=== Student Records (Sorted by Score) ===");
  for (var s in students) {
    print(
        "Name: ${s['name']}, ID: ${s['id']}, Score: ${s['score']}, Grade: ${s['grade']}");
  }

  // Display summary
  double highest = students.first['score'];
  double lowest = students.last['score'];
  print("\nTotal Students: ${students.length}");
  print("Highest Score: $highest");
  print("Lowest Score: $lowest");
}

String getGrade(double score) {
  if (score >= 80) return 'A+';
  else if (score >= 70) return 'A';
  else if (score >= 60) return 'A-';
  else if (score >= 50) return 'B';
  else if (score >= 40) return 'C';
  else if (score >= 33) return 'D';
  else return 'F';
}