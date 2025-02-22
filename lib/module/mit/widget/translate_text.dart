import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/utils/strings_utils.dart';
import 'package:mark_app/widgets/app_text.dart';

Map<String, String> translationCache = {};
String? lastLanguageCode;

class TranslateAppText extends StatefulWidget {
  final String text;
  final FontWeight fontWeight;
  final double fontSize;
  final Color color;
  final bool showLoadingIfNotCached;

  const TranslateAppText({
    super.key,
    required this.text,
    required this.fontWeight,
    required this.fontSize,
    required this.color,
    this.showLoadingIfNotCached = false,
  });

  @override
  _TranslateAppTextState createState() => _TranslateAppTextState();
}

class _TranslateAppTextState extends State<TranslateAppText> {
  String? translatedText;
  bool isLoading = false;
  String? currentLanguageCode;

  @override
  void initState() {
    super.initState();
    _checkLanguageAndTranslate();
  }

  Future<void> _checkLanguageAndTranslate() async {
    currentLanguageCode = await AppSharedPreference.getLanguageCode ?? "en";

    if (lastLanguageCode != currentLanguageCode) {
      translationCache.clear();
      lastLanguageCode = currentLanguageCode;
    }

    _translateText();
  }

  Future<void> _translateText() async {
    if (widget.text.isEmpty) return;

    if (translationCache.containsKey(widget.text)) {
      setState(() {
        translatedText = translationCache[widget.text];
        isLoading = false;
      });
      return;
    }

    if (widget.showLoadingIfNotCached) {
      setState(() {
        isLoading = true;
      });
    }

    try {
      final translation = await translateText(widget.text, currentLanguageCode!);
      translationCache[widget.text] = translation;

      if (mounted) {
        setState(() {
          translatedText = translation;
          isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  static Future<String> translateText(String text, String languageCode) async {
    const String apiKey = 'AIzaSyC9XsuYoCx8Otqekagl-RHbmMCwyX2d6c0';
    final url = Uri.parse('https://translation.googleapis.com/language/translate/v2?key=$apiKey');

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        'q': text,
        'target': languageCode,
      }),
    );

    // log('Translation response ---- > ${response.body}');

    if (response.statusCode == 200) {
      final responseData = json.decode(response.body);
      return responseData['data']['translations'][0]['translatedText'];
    } else {
      throw Exception('Translation failed');
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppText(
      text: (isLoading && widget.showLoadingIfNotCached)
          ? AppString().translating
          : translatedText ?? widget.text,
      fontWeight: widget.fontWeight,
      fontSize: widget.fontSize,
      color: widget.color,
    );
  }
}
