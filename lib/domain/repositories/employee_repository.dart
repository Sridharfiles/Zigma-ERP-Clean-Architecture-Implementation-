import '../entities/employee.dart';

/// Contract for fetching employee records in the Zigma domain layer.
abstract interface class EmployeeRepository {
  /// Fetches all employees from the configured source.
  Future<List<Employee>> getEmployees({bool forceRefresh = false});
}

