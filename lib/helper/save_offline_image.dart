import 'dart:developer';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'package:http/http.dart' as http;

Future<String> saveImageLocally(String imageUrl) async {
  try {
    final response = await http.get(Uri.parse(imageUrl));
    if (response.statusCode == 200) {
      final bytes = response.bodyBytes;
      var dir;
      if (Platform.isAndroid) {
        dir = await getExternalStorageDirectory();
      } else if (Platform.isIOS) {
        dir = await getLibraryDirectory();
      }
      final fileName = basename(imageUrl);
      final file = File('${dir.path}/$fileName');
      await file.writeAsBytes(bytes);
      return file.path; // return local file path
    } else {
      return '';
      throw Exception('Failed to download image');
    }
  } catch (e, st) {
    log('Error _saveImageLocally : $e $st');
    return '';
    throw Exception('Error downloading image: $e');
  }
}
