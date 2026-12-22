/// Immutable domain entity representing a Zigma employee.
class Employee {
  const Employee({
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
  final EmployeeAddress address;
  final String phone;
  final String website;
  final EmployeeCompany company;

  /// Returns up to two uppercase initials for avatar display.
  String get initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Employee &&
        other.id == id &&
        other.name == name &&
        other.username == username &&
        other.email == email &&
        other.address == address &&
        other.phone == phone &&
        other.website == website &&
        other.company == company;
  }

  @override
  int get hashCode => Object.hash(
        id,
        name,
        username,
        email,
        address,
        phone,
        website,
        company,
      );
}

/// Physical address details for an [Employee].
class EmployeeAddress {
  const EmployeeAddress({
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
  final EmployeeGeo geo;

  String get formatted => '$suite, $street, $city $zipcode';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EmployeeAddress &&
        other.street == street &&
        other.suite == suite &&
        other.city == city &&
        other.zipcode == zipcode &&
        other.geo == geo;
  }

  @override
  int get hashCode => Object.hash(street, suite, city, zipcode, geo);
}

/// Geographic coordinates for an [EmployeeAddress].
class EmployeeGeo {
  const EmployeeGeo({
    required this.lat,
    required this.lng,
  });

  final String lat;
  final String lng;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EmployeeGeo && other.lat == lat && other.lng == lng;
  }

  @override
  int get hashCode => Object.hash(lat, lng);
}

/// Company affiliation details for an [Employee].
class EmployeeCompany {
  const EmployeeCompany({
    required this.name,
    required this.catchPhrase,
    required this.bs,
  });

  final String name;
  final String catchPhrase;
  final String bs;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is EmployeeCompany &&
        other.name == name &&
        other.catchPhrase == catchPhrase &&
        other.bs == bs;
  }

  @override
  int get hashCode => Object.hash(name, catchPhrase, bs);
}

