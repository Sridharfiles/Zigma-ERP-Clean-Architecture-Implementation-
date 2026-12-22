import 'dart:convert';

import '../../core/error/exceptions.dart';
import '../../domain/entities/employee.dart';

/// Top-level JSON parser compatible with Flutter's `compute()` isolate API.
List<EmployeeModel> parseEmployeesResponse(String responseBody) {
  final decoded = jsonDecode(responseBody);
  if (decoded is! List) {
    throw const DataParsingException('Expected a JSON array of employees.');
  }

  return decoded
      .map((item) => EmployeeModel.fromJson(item as Map<String, dynamic>))
      .toList(growable: false);
}

/// Data-layer DTO representing the JSON payload from `/users`.
class EmployeeModel {
  const EmployeeModel({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.address,
    required this.phone,
    required this.website,
    required this.company,
  });

  final int id;
  final String name;
  final String username;
  final String email;
  final EmployeeAddressModel address;
  final String phone;
  final String website;
  final EmployeeCompanyModel company;

  factory EmployeeModel.fromJson(Map<String, dynamic> json) {
    return EmployeeModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      username: json['username'] as String? ?? '',
      email: json['email'] as String? ?? '',
      address: EmployeeAddressModel.fromJson(
        json['address'] as Map<String, dynamic>? ?? const {},
      ),
      phone: json['phone'] as String? ?? '',
      website: json['website'] as String? ?? '',
      company: EmployeeCompanyModel.fromJson(
        json['company'] as Map<String, dynamic>? ?? const {},
      ),
    );
  }

  Employee toEntity() {
    return Employee(
      id: id,
      name: name,
      username: username,
      email: email,
      address: address.toEntity(),
      phone: phone,
      website: website,
      company: company.toEntity(),
    );
  }
}

class EmployeeAddressModel {
  const EmployeeAddressModel({
    required this.street,
    required this.suite,
    required this.city,
    required this.zipcode,
    required this.geo,
  });

  final String street;
  final String suite;
  final String city;
  final String zipcode;
  final EmployeeGeoModel geo;

  factory EmployeeAddressModel.fromJson(Map<String, dynamic> json) {
    return EmployeeAddressModel(
      street: json['street'] as String? ?? '',
      suite: json['suite'] as String? ?? '',
      city: json['city'] as String? ?? '',
      zipcode: json['zipcode'] as String? ?? '',
      geo: EmployeeGeoModel.fromJson(
        json['geo'] as Map<String, dynamic>? ?? const {},
      ),
    );
  }

  EmployeeAddress toEntity() {
    return EmployeeAddress(
      street: street,
      suite: suite,
      city: city,
      zipcode: zipcode,
      geo: geo.toEntity(),
    );
  }
}

class EmployeeGeoModel {
  const EmployeeGeoModel({
    required this.lat,
    required this.lng,
  });

  final String lat;
  final String lng;

  factory EmployeeGeoModel.fromJson(Map<String, dynamic> json) {
    return EmployeeGeoModel(
      lat: json['lat'] as String? ?? '',
      lng: json['lng'] as String? ?? '',
    );
  }

  EmployeeGeo toEntity() => EmployeeGeo(lat: lat, lng: lng);
}

class EmployeeCompanyModel {
  const EmployeeCompanyModel({
    required this.name,
    required this.catchPhrase,
    required this.bs,
  });

  final String name;
  final String catchPhrase;
  final String bs;

  factory EmployeeCompanyModel.fromJson(Map<String, dynamic> json) {
    return EmployeeCompanyModel(
      name: json['name'] as String? ?? '',
      catchPhrase: json['catchPhrase'] as String? ?? '',
      bs: json['bs'] as String? ?? '',
    );
  }

  EmployeeCompany toEntity() {
    return EmployeeCompany(
      name: name,
      catchPhrase: catchPhrase,
      bs: bs,
    );
  }
}

