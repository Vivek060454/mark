import 'dart:developer';

import 'package:mark_app/helper/snackbar_helper.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> launchURL(String url) async {
  log('launchURL url $url');
  try {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.platformDefault,
      );
    } else {
      AppSnackBar.showSnackBar(
          message: 'Something Went Wrong', title: 'URL Error');
      throw 'Could not launch $url';
    }
  } catch (e) {
    AppSnackBar.showSnackBar(
        message: 'Something Went Wrong', title: 'URL Error');

    log('catch launchURL error $e');
  }
}
