import '../entities/employee.dart';

/// Encapsulates search and filter criteria for the employee directory.
class EmployeeFilterCriteria {
  const EmployeeFilterCriteria({
    this.query = '',
    this.companyName,
    this.city,
  });

  final String query;
  final String? companyName;
  final String? city;

  bool get hasActiveFilters =>
      query.trim().isNotEmpty || companyName != null || city != null;
}

/// Pure domain use case that filters employees by text query, company, and city.
class FilterEmployees {
  const FilterEmployees();

  List<Employee> call(
    List<Employee> employees,
    EmployeeFilterCriteria criteria,
  ) {
    final normalizedQuery = criteria.query.trim().toLowerCase();

    return employees.where((employee) {
      if (criteria.companyName != null &&
          employee.company.name != criteria.companyName) {
        return false;
      }

      if (criteria.city != null && employee.address.city != criteria.city) {
        return false;
      }

      if (normalizedQuery.isEmpty) {
        return true;
      }

      return employee.name.toLowerCase().contains(normalizedQuery) ||
          employee.username.toLowerCase().contains(normalizedQuery) ||
          employee.email.toLowerCase().contains(normalizedQuery) ||
          employee.company.name.toLowerCase().contains(normalizedQuery) ||
          employee.address.city.toLowerCase().contains(normalizedQuery) ||
          employee.phone.toLowerCase().contains(normalizedQuery);
    }).toList(growable: false);
  }
}

