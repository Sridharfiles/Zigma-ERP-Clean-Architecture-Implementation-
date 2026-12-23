# Zigma ERP — Employee Management System

A responsive Flutter application for the **Zigma Employee Management System**, built using **Clean Architecture**. The application fetches live employee data from the API endpoint (`https://jsonplaceholder.typicode.com/users`) and showcases employee records in a modern, responsive directory with real-time search, filtering, and a dedicated full-details profile view.

## Features

- **Live API Integration**: Fetches employee records from `https://jsonplaceholder.typicode.com/users` with request timeouts and background isolate JSON parsing for large payloads.
- **Employee Directory Homepage**: Displays workforce KPI metrics and responsive employee cards across mobile, tablet, and desktop viewports.
- **Search & Multi-Filter Console**: Search employees by name, username, email, company, city, or phone, and filter by **Company** and **City** with dismissible active-filter chips.
- **Employee Profile Page**: Selecting any employee opens a dedicated detail page listing full **Contact & Digital Presence**, **Company & Strategy**, and **Address & Geo Location** details with tap-to-copy support.

## Clean Architecture Structure

All source code is organized under `lib/` using Clean Architecture layers:

```text
lib/
├── core/
│   ├── constants/        # Central API configuration (ApiConstants)
│   ├── error/            # Typed exceptions (ServerException, NetworkException, DataParsingException)
│   └── theme/            # ZigmaTheme design tokens, Poppins typography, and responsive breakpoints
├── domain/
│   ├── entities/         # Immutable Employee, EmployeeAddress, EmployeeGeo, EmployeeCompany
│   ├── repositories/     # EmployeeRepository contract
│   └── usecases/         # GetEmployees and FilterEmployees business logic
├── data/
│   ├── models/           # EmployeeModel DTOs and isolate JSON parser
│   ├── datasources/      # EmployeeRemoteDataSource HTTP implementation
│   └── repositories/     # EmployeeRepositoryImpl with in-memory caching
├── presentation/
│   ├── view_models/      # EmployeeListViewModel (ChangeNotifier)
│   ├── pages/            # EmployeeListPage & EmployeeDetailPage
│   └── widgets/          # ZigmaLogo, EmployeeStatsBar, EmployeeFilterBar, EmployeeCard
└── main.dart             # Dependency wiring and app entrypoint
```

## Application Screenshots

All application screenshots are available in the [`screenshots/`](screenshots) directory:

| Homepage | Homepage (Filtered / Scrolled) |
| :---: | :---: |
| ![HomePage 1](screenshots/HomePage-1.jpg) | ![HomePage 2](screenshots/HomePage-2.jpg) |

| Employee Details (Top) | Employee Details (Full Info) |
| :---: | :---: |
| ![Employee Details 1](screenshots/EmpDetailsPage-1.jpg) | ![Employee Details 2](screenshots/EmpDetailsPage-2.jpg) |

## Getting Started

```bash
flutter pub get
flutter run
```

To run static analysis and tests:

```bash
flutter analyze
flutter test
```
