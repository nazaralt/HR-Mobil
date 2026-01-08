class Department {
  final int id;
  String name;
  String description;

  Department({
    required this.id,
    required this.name,
    this.description = '',
  });
}
