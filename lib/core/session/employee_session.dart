class EmployeeSession {
  static final EmployeeSession _instance = EmployeeSession._internal();
  factory EmployeeSession() => _instance;
  EmployeeSession._internal();

  Map<String, dynamic>? _employee;

  void setEmployee(Map<String, dynamic> employee) {
    _employee = employee;
  }

  Map<String, dynamic>? get employee => _employee;

  String? get employeeId => _employee?['employee_id'];
  String? get name => _employee?['name'];
  String? get phone => _employee?['phone'];

  bool get isLoggedIn => _employee != null;

  void clear() {
    _employee = null;
  }
}
