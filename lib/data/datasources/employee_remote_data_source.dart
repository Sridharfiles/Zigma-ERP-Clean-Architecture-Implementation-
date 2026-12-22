import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../../core/constants/api_constants.dart';
import '../../core/error/exceptions.dart';
import '../models/employee_model.dart';

/// Contract for fetching raw employee data from the remote API.
abstract interface class EmployeeRemoteDataSource {
  Future<List<EmployeeModel>> fetchEmployees();
}

/// HTTP implementation of [EmployeeRemoteDataSource] using [ApiConstants].
class EmployeeRemoteDataSourceImpl implements EmployeeRemoteDataSource {
  EmployeeRemoteDataSourceImpl({required this._client});

  final http.Client _client;

  @override
  Future<List<EmployeeModel>> fetchEmployees() async {
    try {
      final response = await _client
          .get(
            Uri.parse(ApiConstants.usersEndpoint),
            headers: const {'Accept': 'application/json'},
          )
          .timeout(ApiConstants.requestTimeout);

      if (response.statusCode != 200) {
        throw ServerException(statusCode: response.statusCode);
      }

      if (response.bodyBytes.length >=
          ApiConstants.backgroundParseThresholdBytes) {
        return await compute(parseEmployeesResponse, response.body);
      }

      return parseEmployeesResponse(response.body);
    } on AppException {
      rethrow;
    } on TimeoutException {
      throw const NetworkException(
        'Request timed out while loading employees. Please try again.',
      );
    } on FormatException {
      throw const DataParsingException();
    } on http.ClientException {
      throw const NetworkException();
    } catch (_) {
      throw const NetworkException();
    }
  }
}
