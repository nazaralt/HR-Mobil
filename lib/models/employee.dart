class Employee {
  final int id;
  String firstName;
  String lastName;
  String departmentName;
  String position;
  bool isHr;

  Employee({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.departmentName,
    required this.position,
    this.isHr = false,
  });

  String get fullName => '$firstName $lastName';
}
