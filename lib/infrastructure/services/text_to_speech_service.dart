import 'package:flutter_tts/flutter_tts.dart';

class TextToSpeechService {
  static Future<void> speak(String text, {String? language = "pt-BR"}) async {
    if(text.isEmpty) return;

    FlutterTts _tts = FlutterTts();
    _tts.setLanguage(language!);
    _tts.setSpeechRate(0.4);
    await _tts.speak(text);

  }
}