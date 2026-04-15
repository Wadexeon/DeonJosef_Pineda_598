import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:io';
import '../model/student_model.dart';

class StudentController {
  final supabase = Supabase.instance.client;

  // Debug method to check connection and auth
  Future<void> debugConnection() async {
    try {
      final user = supabase.auth.currentUser;
      print('Current user: ${user?.email ?? "None"}');

      if (user == null) {
        print('⚠️ NOT AUTHENTICATED - Login required!');
      }

      // Test connection
      final data = await supabase.from('students').select().limit(1);
      print('✅ Supabase connected, found ${data.length} records');
    } catch (e) {
      print('❌ Connection test failed: $e');
    }
  }

  Future<List<Student>> getStudents() async {
    final data = await supabase.from('students').select();
    return data.map((item) => Student.fromMap(item)).toList();
  }

  Future<void> addStudent(Student student) async {
    try {
      print('🔵 Inserting student: ${student.toMap()}');

      final response = await supabase
          .from('students')
          .insert(student.toMap());

      print('✅ Insert successful: $response');
    } on PostgrestException catch (e) {
      // Supabase-specific error
      print('❌ Postgrest Error ${e.code}: ${e.message}');
      print('Details: ${e.details}');
      rethrow;
    } on SocketException catch (e) {
      // Network error
      print('❌ Network Error: ${e.message}');
      rethrow;
    } catch (e) {
      // Unknown error
      print('❌ Unexpected Error: $e');
      rethrow;
    }
  }

  Future<void> deleteStudent(int id) async {
    await supabase.from('students').delete().eq('id', id);
  }

  // TO DO: Filter students by name (case-insensitive search)
  // If query is empty, return all students
  // Hint: Use .where() and .contains()
  List<Student> searchStudents(List<Student> students, String query) {
    if (query.isEmpty) return students;
    return students.where((student) {
      return student.name.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }

  // TO DO: Calculate the class average
  // Sum all student averages and divide by total students
  // Return 0 if list is empty
  double getClassAverage(List<Student> students) {
    if (students.isEmpty) return 0;
    double total = 0;
    for (var student in students) {
      total += student.average;
    }
    return total / students.length;
  }

  // Count students who passed
  int countPassed(List<Student> students) {
    int count = 0;
    for (var student in students) {
      if (student.status == 'Passed') count++;
    }
    return count;
  }

  // TO DO: Count students who failed
  // Similar to countPassed but check for 'Failed' status
  int countFailed(List<Student> students) {
    int count = 0;
    for (var student in students) {
      if (student.status == 'Failed') count++;
    }
    return count;
  }
}
