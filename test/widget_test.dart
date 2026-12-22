import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zigma/domain/entities/employee.dart';
import 'package:zigma/domain/repositories/employee_repository.dart';
import 'package:zigma/domain/usecases/filter_employees.dart';
import 'package:zigma/domain/usecases/get_employees.dart';
import 'package:zigma/main.dart';

class _FakeEmployeeRepository implements EmployeeRepository {
  _FakeEmployeeRepository(this._employees);

  final List<Employee> _employees;

  @override
  Future<List<Employee>> getEmployees({bool forceRefresh = false}) async {
    return _employees;
  }
}

const _sampleEmployees = [
  Employee(
    id: 1,
    name: 'Leanne Graham',
    username: 'Bret',
    email: 'Sincere@april.biz',
    address: EmployeeAddress(
      street: 'Kulas Light',
      suite: 'Apt. 556',
      city: 'Gwenborough',
      zipcode: '92998-3874',
      geo: EmployeeGeo(lat: '-37.3159', lng: '81.1496'),
    ),
    phone: '1-770-736-8031 x56442',
    website: 'hildegard.org',
    company: EmployeeCompany(
      name: 'Romaguera-Crona',
      catchPhrase: 'Multi-layered client-server neural-net',
      bs: 'harness real-time e-markets',
    ),
  ),
  Employee(
    id: 2,
    name: 'Ervin Howell',
    username: 'Antonette',
    email: 'Shanna@melissa.tv',
    address: EmployeeAddress(
      street: 'Victor Plains',
      suite: 'Suite 879',
      city: 'Wisokyburgh',
      zipcode: '90566-7771',
      geo: EmployeeGeo(lat: '-43.9509', lng: '-34.4618'),
    ),
    phone: '010-692-6593 x09125',
    website: 'anastasia.net',
    company: EmployeeCompany(
      name: 'Deckow-Crist',
      catchPhrase: 'Proactive didactic contingency',
      bs: 'synergize scalable supply-chains',
    ),
  ),
];

void main() {
  setUpAll(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('FilterEmployees use case', () {
    const useCase = FilterEmployees();

    test('filters by text query across name, email, and city', () {
      final result = useCase(
        _sampleEmployees,
        const EmployeeFilterCriteria(query: 'ervin'),
      );
      expect(result, hasLength(1));
      expect(result.first.id, 2);
    });

    test('filters by company and city', () {
      final result = useCase(
        _sampleEmployees,
        const EmployeeFilterCriteria(
          companyName: 'Romaguera-Crona',
          city: 'Gwenborough',
        ),
      );
      expect(result, hasLength(1));
      expect(result.first.name, 'Leanne Graham');
    });
  });

  testWidgets(
    'ZigmaApp displays employees, filters by search, and opens detail page',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final repository = _FakeEmployeeRepository(_sampleEmployees);
      await tester.pumpWidget(
        ZigmaApp(getEmployees: GetEmployees(repository)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Zigma Employee Directory'), findsOneWidget);
      expect(find.text('Leanne Graham'), findsOneWidget);
      expect(find.text('Ervin Howell'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Ervin');
      await tester.pumpAndSettle();

      expect(find.text('Leanne Graham'), findsNothing);
      expect(find.text('Ervin Howell'), findsOneWidget);

      await tester.tap(find.text('Ervin Howell'));
      await tester.pumpAndSettle();

      expect(find.text('Employee Profile'), findsOneWidget);
      expect(find.text('Shanna@melissa.tv'), findsOneWidget);
      expect(
        find.textContaining('Proactive didactic contingency'),
        findsOneWidget,
      );
      expect(find.text('Victor Plains'), findsOneWidget);
    },
  );

  testWidgets(
    'ZigmaApp renders without overflow on narrow mobile viewport (320px)',
    (WidgetTester tester) async {
      tester.view.physicalSize = const Size(320, 720);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final repository = _FakeEmployeeRepository(_sampleEmployees);
      await tester.pumpWidget(
        ZigmaApp(getEmployees: GetEmployees(repository)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Leanne Graham'), findsOneWidget);
    },
  );
}
