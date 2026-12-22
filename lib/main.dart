import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

import 'core/theme/zigma_theme.dart';
import 'data/datasources/employee_remote_data_source.dart';
import 'data/repositories/employee_repository_impl.dart';
import 'domain/usecases/get_employees.dart';
import 'presentation/pages/employee_list_page.dart';
import 'presentation/view_models/employee_list_view_model.dart';

void main() {
  final httpClient = http.Client();
  final remoteDataSource = EmployeeRemoteDataSourceImpl(client: httpClient);
  final repository = EmployeeRepositoryImpl(remoteDataSource: remoteDataSource);
  final getEmployees = GetEmployees(repository);

  runApp(ZigmaApp(getEmployees: getEmployees));
}

/// Root widget for the Zigma Employee Management System.
class ZigmaApp extends StatefulWidget {
  const ZigmaApp({
    super.key,
    required this.getEmployees,
  });

  final GetEmployees getEmployees;

  @override
  State<ZigmaApp> createState() => _ZigmaAppState();
}

class _ZigmaAppState extends State<ZigmaApp> {
  late final EmployeeListViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = EmployeeListViewModel(getEmployees: widget.getEmployees);
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zigma Employee Management System',
      debugShowCheckedModeBanner: false,
      theme: ZigmaTheme.lightTheme,
      home: EmployeeListPage(viewModel: _viewModel),
    );
  }
}
