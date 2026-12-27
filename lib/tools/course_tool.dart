import 'package:firebase_ai/firebase_ai.dart';

/// One course of the (demo) catalogue in assets/courses.json. Given.
class Course {
  const Course({required this.code, required this.title, required this.time, required this.room});
  final String code;
  final String title;
  final String time;
  final String room;

  factory Course.fromJson(Map<String, dynamic> json) => Course(
        code: json['code'] as String,
        title: json['title'] as String,
        time: json['time'] as String,
        room: json['room'] as String,
      );
}

/// How the model sees the tool: name, description and parameters. Given.
final courseToolDeclaration = FunctionDeclaration(
  'find_course',
  'Looks up the time and room of a course by its code, for example COMP205.',
  parameters: {'code': Schema.string(description: 'The course code, e.g. COMP205')},
);

/// Part 2: the tool itself - it runs in the app, on the phone, not in the model.
///
/// Reads args['code'] (a String), normalises it (remove spaces, upper case: 'comp 205' -> 'COMP205')
/// and looks it up in [catalog]. Returns:
///   {'found': true, 'code': ..., 'title': ..., 'time': ..., 'room': ...}   if found
///   {'found': false, 'error': 'unknown course'}                            if not found
///   {'found': false, 'error': 'missing code'}                              if code is missing, not a String or empty
Map<String, Object?> findCourse(Map<String, Object?> args, List<Course> catalog) {
  final raw = args['code'];
  if (raw is! String) {
    return {'found': false, 'error': 'missing code'};
  }

  final normalised = raw.replaceAll(' ', '').toUpperCase();
  if (normalised.isEmpty) {
    return {'found': false, 'error': 'missing code'};
  }

  for (final course in catalog) {
    if (course.code.replaceAll(' ', '').toUpperCase() == normalised) {
      return {
        'found': true,
        'code': course.code,
        'title': course.title,
        'time': course.time,
        'room': course.room,
      };
    }
  }

  return {'found': false, 'error': 'unknown course'};
}