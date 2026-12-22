import 'package:flutter/foundation.dart';

import '../../core/error/exceptions.dart';
import '../../domain/entities/employee.dart';
import '../../domain/usecases/filter_employees.dart';
import '../../domain/usecases/get_employees.dart';

/// ViewModel managing the Zigma employee directory, search, and filter state.
class EmployeeListViewModel extends ChangeNotifier {
  EmployeeListViewModel({
    required this._getEmployees,
    this._filterEmployees = const FilterEmployees(),
  });

  final GetEmployees _getEmployees;
  final FilterEmployees _filterEmployees;

  List<Employee> _allEmployees = const [];
  List<Employee> _filteredEmployees = const [];
  List<String> _availableCompanies = const [];
  List<String> _availableCities = const [];

  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String? _selectedCompany;
  String? _selectedCity;

  List<Employee> get allEmployees => _allEmployees;
  List<Employee> get filteredEmployees => _filteredEmployees;
  List<String> get availableCompanies => _availableCompanies;
  List<String> get availableCities => _availableCities;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String? get selectedCompany => _selectedCompany;
  String? get selectedCity => _selectedCity;

  bool get hasActiveFilters =>
      _searchQuery.trim().isNotEmpty ||
      _selectedCompany != null ||
      _selectedCity != null;

  Future<void> loadEmployees({bool forceRefresh = false}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final employees = await _getEmployees(forceRefresh: forceRefresh);
      _allEmployees = employees;
      _availableCompanies = employees
          .map((e) => e.company.name)
          .where((name) => name.isNotEmpty)
          .toSet()
          .toList()
        ..sort();
      _availableCities = employees
          .map((e) => e.address.city)
          .where((city) => city.isNotEmpty)
          .toSet()
          .toList()
        ..sort();
      _applyFilters();
    } on AppException catch (e) {
      _errorMessage = e.message;
    } catch (_) {
      _errorMessage = 'An unexpected error occurred while loading employees.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void updateSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    _applyFilters();
    notifyListeners();
  }

  void selectCompany(String? company) {
    if (_selectedCompany == company) return;
    _selectedCompany = company;
    _applyFilters();
    notifyListeners();
  }

  void selectCity(String? city) {
    if (_selectedCity == city) return;
    _selectedCity = city;
    _applyFilters();
    notifyListeners();
  }

  void clearFilters() {
    if (!hasActiveFilters) return;
    _searchQuery = '';
    _selectedCompany = null;
    _selectedCity = null;
    _applyFilters();
    notifyListeners();
  }

  void _applyFilters() {
    _filteredEmployees = _filterEmployees(
      _allEmployees,
      EmployeeFilterCriteria(
        query: _searchQuery,
        companyName: _selectedCompany,
        city: _selectedCity,
      ),
    );
  }
}
