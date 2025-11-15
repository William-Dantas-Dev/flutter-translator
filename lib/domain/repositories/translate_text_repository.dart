import '../helpers/language.dart';

abstract class TranslateTextRepository {
  Future<String> translate(TranslateTextParams params);

  Future<void> downloadModel(Language language);
  Future<bool> isModelDownloaded(Language language);
}

class TranslateTextParams {
  final String text;
  final Language sourceLanguage;
  final Language targetLanguage;

  TranslateTextParams({required this.text, required this.sourceLanguage, required this.targetLanguage});
}
