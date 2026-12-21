class Course {
  final String id;
  final String title;
  final String room;
  final int dayOfWeek; // 1 = Lundi ... 7 = Dimanche (DateTime.weekday)
  final int startHour;
  final int startMinute;
  final int endHour;
  final int endMinute;

  Course({
    required this.id,
    required this.title,
    required this.room,
    required this.dayOfWeek,
    required this.startHour,
    required this.startMinute,
    required this.endHour,
    required this.endMinute,
  });

  int get startMinutes => startHour * 60 + startMinute;
  int get endMinutes => endHour * 60 + endMinute;

  String get formattedTime {
    String fmt(int h, int m) =>
        '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
    return '${fmt(startHour, startMinute)} - ${fmt(endHour, endMinute)}';
  }

  static String dayName(int day) {
    const days = [
      '',
      'Lundi',
      'Mardi',
      'Mercredi',
      'Jeudi',
      'Vendredi',
      'Samedi',
      'Dimanche',
    ];
    return (day >= 1 && day <= 7) ? days[day] : '';
  }

  String get formattedDay => dayName(dayOfWeek);

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'room': room,
        'dayOfWeek': dayOfWeek,
        'startHour': startHour,
        'startMinute': startMinute,
        'endHour': endHour,
        'endMinute': endMinute,
      };

  factory Course.fromJson(Map<String, dynamic> json) => Course(
        id: json['id'] as String,
        title: json['title'] as String,
        room: json['room'] as String,
        dayOfWeek: json['dayOfWeek'] as int,
        startHour: json['startHour'] as int,
        startMinute: json['startMinute'] as int,
        endHour: json['endHour'] as int,
        endMinute: json['endMinute'] as int,
      );
}
