import '../../domain/entities/employee.dart';
import '../../domain/repositories/employee_repository.dart';
import '../datasources/employee_remote_data_source.dart';

/// Repository implementation that maps remote DTOs into domain entities
/// and caches the most recent employee directory in memory.
class EmployeeRepositoryImpl implements EmployeeRepository {
  EmployeeRepositoryImpl({required this._remoteDataSource});

  final EmployeeRemoteDataSource _remoteDataSource;
  List<Employee>? _cachedEmployees;

  @override
  Future<List<Employee>> getEmployees({bool forceRefresh = false}) async {
    if (!forceRefresh && _cachedEmployees != null) {
      return _cachedEmployees!;
    }

    final models = await _remoteDataSource.fetchEmployees();
    final entities = models
        .map((model) => model.toEntity())
        .toList(growable: false);
    _cachedEmployees = entities;
    return entities;
  }
}
