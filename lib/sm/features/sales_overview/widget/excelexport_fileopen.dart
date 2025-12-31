import 'dart:io';
import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:get/get_utils/src/platform/platform.dart';

Future<void> exportDataGridToExcel_direct(
    {required String filename, required List<int> bytes}) async {
  String filename1 =
      "$filename${DateTime.now().toString().replaceAll(":", " ")}";
  filename1 =
      filename1.replaceRange(filename1.length - 10, filename1.length, "");
  filename1 += ".xlsx";

  try {
    late Directory? directory;
    if (GetPlatform.isMobile) {
      directory = await getExternalStorageDirectory();
    }

    if (!GetPlatform.isWeb) {
      final path = directory!.path;
      File file = File('$path/$filename1');
      await file.writeAsBytes(bytes, flush: true);
      OpenFile.open('$path/$filename1');
    }
  } catch (e) {
    debugPrint("$e");
  }
}
