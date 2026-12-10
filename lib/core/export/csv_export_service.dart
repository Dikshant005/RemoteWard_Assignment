import 'dart:convert';

import 'package:csv/csv.dart';

class CsvExportService {
  String generateCsv({required List<List<dynamic>> rows}) {
    return csv.encode(rows);
  }

  List<int> encodeCsv(String csvContent) {
    // UTF-8 BOM helps spreadsheet applications display UTF-8 correctly.
    return utf8.encode('\uFEFF$csvContent');
  }
}
