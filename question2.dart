import 'dart:math';

void main() {
  List<String> studentNames = ["Alice", "Bob", "Charlie", "Diana", "Eve"];
  Map<String, int> studentScores = {};

  final random = Random();
  for (String name in studentNames) {
    // Generates a random number from 0 to 40, then adds 60 to get a range of 60-100
    studentScores[name] = random.nextInt(41) + 60; 
  }

  String highestStudent = "";
  int highestScore = -1;
  String lowestStudent = "";
  int lowestScore = 101;
  int totalScore = 0;

  for (var entry in studentScores.entries) {
    String student = entry.key;
    int score = entry.value;

    totalScore += score;

    if (score > highestScore) {
      highestScore = score;
      highestStudent = student;
    }

    if (score < lowestScore) {
      lowestScore = score;
      lowestStudent = student;
    }
  }

  double averageScore = studentScores.isEmpty ? 0.0 : totalScore / studentScores.length;

  print("Student Scores: $studentScores");
  print("Highest Score: $highestStudent with $highestScore");
  print("Lowest Score: $lowestStudent with $lowestScore");
  print("Average Score: $averageScore");

  for (String student in studentNames) {
    int score = studentScores[student] ?? 0;
    String category = "";

    // Dividing by 10 is a clean way to use integer ranges in a standard switch statement
    switch (score ~/ 10) {
      case 10:
      case 9:
        category = "Excellent";
        break;
      case 8:
        category = "Good";
        break;
      case 7:
        category = "Average";
        break;
      default:
        category = "Needs Improvement";
    }

    print("$student: $score ($category)");
  }
}