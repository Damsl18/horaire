import 'package:flutter_test/flutter_test.dart';
import 'package:horaire_cours/models/course.dart';
import 'package:horaire_cours/viewmodels/course_viewmodel.dart';

void main() {
  late CourseViewModel viewModel;

  final sampleCourses = [
    Course(
      id: '1',
      title: 'Programmation Mobile',
      room: 'Salle 12',
      dayOfWeek: DateTime.monday,
      startHour: 10,
      startMinute: 0,
      endHour: 12,
      endMinute: 0,
    ),
    Course(
      id: '2',
      title: 'Base de donnees',
      room: 'Labo Info',
      dayOfWeek: DateTime.monday,
      startHour: 14,
      startMinute: 30,
      endHour: 16,
      endMinute: 30,
    ),
    Course(
      id: '3',
      title: 'Reseaux',
      room: 'Auditoire B',
      dayOfWeek: DateTime.wednesday,
      startHour: 8,
      startMinute: 0,
      endHour: 10,
      endMinute: 0,
    ),
  ];

  setUp(() {
    viewModel = CourseViewModel();
  });

  test('Retourne null si aucun cours n est enregistre', () {
    final now = DateTime(2026, 12, 21, 9, 0);
    expect(viewModel.getNextCourse(now), isNull);
  });

  test('Retourne le prochain cours du meme jour', () {
    viewModel.setCoursesForTest(sampleCourses);
    final now = DateTime(2026, 12, 21, 8, 30);
    final next = viewModel.getNextCourse(now);
    expect(next?.id, '1');
  });

  test('Passe au cours suivant le meme jour si le premier est deja commence', () {
    viewModel.setCoursesForTest(sampleCourses);
    final now = DateTime(2026, 12, 21, 10, 0);
    final next = viewModel.getNextCourse(now);
    expect(next?.id, '2');
  });

  test('Passe au jour suivant quand les cours du jour sont termines', () {
    viewModel.setCoursesForTest(sampleCourses);
    final now = DateTime(2026, 12, 21, 17, 0);
    final next = viewModel.getNextCourse(now);
    expect(next?.id, '3');
  });

  test('Revient a la semaine suivante si tous les cours de la semaine sont passes', () {
    viewModel.setCoursesForTest(sampleCourses);
    final now = DateTime(2026, 12, 24, 12, 0);
    final next = viewModel.getNextCourse(now);
    expect(next?.id, '1');
  });
}
