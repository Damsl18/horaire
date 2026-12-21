import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/course.dart';

class CourseViewModel extends ChangeNotifier {
  static const _storageKey = 'courses_list';

  List<Course> _courses = [];
  List<Course> get courses => List.unmodifiable(_courses);

  /// Charge les cours sauvegardes sur le telephone.
  Future<void> loadCourses() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw != null && raw.isNotEmpty) {
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      _courses = decoded
          .map((item) => Course.fromJson(item as Map<String, dynamic>))
          .toList();
      notifyListeners();
    }
  }

  /// Sauvegarde la liste actuelle dans SharedPreferences.
  Future<void> _saveCourses() async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(_courses.map((c) => c.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }

  Future<void> addCourse(Course course) async {
    _courses.add(course);
    await _saveCourses();
    notifyListeners();
  }

  Future<void> deleteCourse(String id) async {
    _courses.removeWhere((c) => c.id == id);
    await _saveCourses();
    notifyListeners();
  }

  /// Permet d'injecter des cours en memoire pour les tests unitaires.
  @visibleForTesting
  void setCoursesForTest(List<Course> courses) {
    _courses = List.from(courses);
  }

  /// Retourne les cours d'un jour donne (1..7), tries par heure de debut.
  List<Course> coursesForDay(int dayOfWeek) {
    final list = _courses.where((c) => c.dayOfWeek == dayOfWeek).toList();
    list.sort((a, b) => a.startMinutes.compareTo(b.startMinutes));
    return list;
  }

  /// Regle metier principale : retourne le prochain cours selon [now].
  /// Renvoie null si aucun cours n'est enregistre.
  Course? getNextCourse(DateTime now) {
    if (_courses.isEmpty) return null;

    final int currentMinutes = now.hour * 60 + now.minute;
    Course? next;
    int minDiff = 100000;

    for (final course in _courses) {
      int daysAhead = (course.dayOfWeek - now.weekday + 7) % 7;

      // Si le cours est aujourd'hui mais deja commence ou passe, il aura lieu la semaine prochaine.
      if (daysAhead == 0 && course.startMinutes <= currentMinutes) {
        daysAhead = 7;
      }

      final int diffMinutes =
          daysAhead * 24 * 60 + (course.startMinutes - currentMinutes);

      if (diffMinutes < minDiff) {
        minDiff = diffMinutes;
        next = course;
      }
    }

    return next;
  }
}
