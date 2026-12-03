class Employee {
  final int id;
  final String name;
  final String email;
  final String department;
  final String designation;
  final String joiningDate;
  final String status;
  final int yearsOfService;
  final bool isHighlighted; // computed by the backend

  const Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.department,
    required this.designation,
    required this.joiningDate,
    required this.status,
    required this.yearsOfService,
    required this.isHighlighted,
  });

  bool get isActive => status == 'active';

  factory Employee.fromJson(Map<String, dynamic> j) => Employee(
        id: j['id'] as int,
        name: j['name'] as String,
        email: j['email'] as String,
        department: j['department'] as String,
        designation: j['designation'] as String,
        joiningDate: j['joining_date'] as String,
        status: j['status'] as String,
        yearsOfService: j['years_of_service'] as int,
        isHighlighted: j['is_highlighted'] as bool,
      );
}
