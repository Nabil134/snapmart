import 'dart:convert';
import 'package:flutter/foundation.dart';

/// A helper class that uses Isolates to perform heavy JSON parsing or computation
class IsolateHelper {
  /// Parse JSON string safely on a background isolate
  static Future<Map<String, dynamic>> parseJson(String responseBody) async {
    try {
      final result = await compute(_parseJsonInBackground, responseBody);
      return result;
    } catch (e) {
      if (kDebugMode) print("❌ Isolate JSON Parse Error: $e");
      return {'error': e.toString()};
    }
  }

  /// Parse List of dynamic objects safely
  static Future<List<dynamic>> parseList(String responseBody) async {
    try {
      final result = await compute(_parseListInBackground, responseBody);
      return result;
    } catch (e) {
      if (kDebugMode) print("❌ Isolate List Parse Error: $e");
      return [];
    }
  }

  /// Run custom background work — accepts any function
  static Future<T> runInBackground<T, P>(T Function(P) function, P param) async {
    try {
      final result = await compute(function, param);
      return result;
    } catch (e) {
      if (kDebugMode) print("❌ Isolate Custom Work Error: $e");
      rethrow;
    }
  }
}

/// Background JSON parsing function (runs in isolate)
Map<String, dynamic> _parseJsonInBackground(String responseBody) {
  return json.decode(responseBody) as Map<String, dynamic>;
}

/// Background List parsing function (runs in isolate)
List<dynamic> _parseListInBackground(String responseBody) {
  return json.decode(responseBody) as List<dynamic>;
}
