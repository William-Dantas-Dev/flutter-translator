import 'package:google_mlkit_translation/google_mlkit_translation.dart';
import '../domain/helpers/language.dart';
import '../domain/repositories/translate_text_repository.dart';
import 'mappers/language_mapper.dart';

class TranslateTextRepositoryImpl implements TranslateTextRepository {

  final _onModelManager = OnDeviceTranslatorModelManager();

  @override
  Future<String> translate(TranslateTextParams params) async {
    final onDeviceTranslator = OnDeviceTranslator(
      sourceLanguage: LanguageMapper.mapToMLKit(params.sourceLanguage),
      targetLanguage: LanguageMapper.mapToMLKit(params.targetLanguage),
    );

    return await onDeviceTranslator.translateText(params.text);
  }

  @override
  Future<void> downloadModel(Language language) async{
    await _onModelManager.downloadModel(LanguageMapper.mapToMLKit(language).bcpCode);
  }

  @override
  Future<bool> isModelDownloaded(Language language) async{
    return await _onModelManager.isModelDownloaded(LanguageMapper.mapToMLKit(language).bcpCode);
  }
}
