import 'dart:io';

import 'package:flutter/services.dart';

class DownloadsExportService {
  static const MethodChannel _channel = MethodChannel(
    'com.example.remoteward_feedback_app/downloads',
  );

  Future<String> saveCsv({
    required String fileName,
    required List<int> bytes,
  }) async {
    return _saveFile(method: 'saveCsv', fileName: fileName, bytes: bytes);
  }

  Future<String> saveMedia({
    required String fileName,
    required String mimeType,
    required String sourcePath,
  }) async {
    final file = File(sourcePath);

    if (!await file.exists()) {
      throw Exception('Media file not found: $fileName');
    }

    final bytes = await file.readAsBytes();

    return _saveFile(
      method: 'saveMedia',
      fileName: fileName,
      bytes: bytes,
      mimeType: mimeType,
    );
  }

  Future<String> _saveFile({
    required String method,
    required String fileName,
    required List<int> bytes,
    String? mimeType,
  }) async {
    final arguments = <String, dynamic>{'fileName': fileName, 'bytes': bytes};

    if (mimeType != null) {
      arguments['mimeType'] = mimeType;
    }

    final result = await _channel.invokeMethod<String>(method, arguments);

    if (result == null || result.isEmpty) {
      throw Exception('File could not be saved.');
    }

    return result;
  }
}
