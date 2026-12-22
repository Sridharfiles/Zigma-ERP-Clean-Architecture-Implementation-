import '../entities/employee.dart';
import '../repositories/employee_repository.dart';

/// Use case responsible for retrieving the list of Zigma employees.
class GetEmployees {
  const GetEmployees(this._repository);

  final EmployeeRepository _repository;

  Future<List<Employee>> call({bool forceRefresh = false}) {
    return _repository.getEmployees(forceRefresh: forceRefresh);
  }
}

