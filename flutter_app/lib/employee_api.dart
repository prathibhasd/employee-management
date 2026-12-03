import 'dart:convert';
import 'package:http/http.dart' as http;
import 'employee.dart';

class EmployeeApi {
  // Override: flutter run --dart-define=API_BASE_URL=http://192.168.1.5:8000
  static const baseUrl =
      String.fromEnvironment('API_BASE_URL', defaultValue: 'http://10.0.2.2:8000');

  Future<List<Employee>> fetchEmployees() async {
    final res = await http
        .get(Uri.parse('$baseUrl/api/employees'), headers: {'Accept': 'application/json'})
        .timeout(const Duration(seconds: 10));
    if (res.statusCode != 200) {
      throw Exception('Server returned ${res.statusCode}');
    }
    final data = jsonDecode(res.body)['data'] as List;
    return data.map((e) => Employee.fromJson(e as Map<String, dynamic>)).toList();
  }
}
