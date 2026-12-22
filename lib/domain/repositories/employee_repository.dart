import '../entities/employee.dart';

abstract interface class EmployeeRepository {
  Future<List<Employee>> getEmployees({bool forceRefresh = false});
}

