import 'package:flutter/material.dart';

class HowItWorkController with ChangeNotifier {
  // hba1c graph
  final List<double> values = [10, 9, 9, 7, 1, 1, 1];
  final List<Color> colors = [
    Colors.green,
    Colors.green,
    Colors.green,
    Colors.green,
    Colors.grey,
    Colors.grey,
    Colors.grey,
  ];
  final List<String> days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  bool isExpanded = false; // expanding diabetes

  // stress
  bool showJournalBox = false;

  // Mood tracking
  int selectedMoodIndex = 0;

  final Map<int, double> moodToStress = {
    0: 2, // medium
    1: 4, // extreme
    2: 1, // low
    3: 3, // high
    4: 0, // none
    5: 4, // extreme
  };
  List<String> selectedmoods = [
    "assets/images/laugh_face.png",
    "assets/images/winking_face.png",
    "assets/images/sad2_face.png",
    "assets/images/sad1_face.png",
    "assets/images/crying_face.png",
    "assets/images/sleeping_face.png"
  ];
  List<String> unselectedmoods = [
    "assets/images/laugh_face_black.png",
    "assets/images/winking_face_black.png",
    "assets/images/sad2_face_black.png",
    "assets/images/sad1_face_black.png",
    "assets/images/crying_face_black.png",
    "assets/images/sleeping_face_black.png"
  ];

  // Stress level tracking
  double sliderValue = 0.0;
  List<String> stressLevels = ["None", "Low", "Medium", "High", "Extreme"];
}
