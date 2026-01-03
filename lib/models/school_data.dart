import 'package:flutter/material.dart';

// Klasa reprezentująca Nauczyciela
class Teacher {
  final String id;
  final String name;          // np. "Jan Kowalski"
  final String subject;       // np. "Matematyka"

  Teacher({
    required this.id,
    required this.name,
    required this.subject,
  });
}

// Klasa reprezentująca Salę
class Room {
  final String id;
  final String number;        // np. "204"
  final String type;          // np. "Pracownia Komputerowa"
  final int capacity;         // np. 30 miejsc

  Room({
    required this.id,
    required this.number,
    required this.type,
    required this.capacity,
  });
}

// Klasa reprezentująca Lekcję (połączenie Nauczyciela, Sali i Klasy w czasie)
class Lesson {
  final String id;
  final String subjectName;   // np. "Matematyka"
  final String studentClass;  // np. "3A"
  final Teacher teacher;      // Kto uczy?
  final Room room;            // Gdzie?
  final DateTime startTime;   // Kiedy zaczyna?
  final DateTime endTime;     // Kiedy kończy?

  Lesson({
    required this.id,
    required this.subjectName,
    required this.studentClass,
    required this.teacher,
    required this.room,
    required this.startTime,
    required this.endTime,
  });

  // Metoda pomocnicza: Sprawdza, czy lekcja trwa "teraz"
  bool isHappeningNow() {
    final now = DateTime.now();
    return now.isAfter(startTime) && now.isBefore(endTime);
  }
}