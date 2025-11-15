import '../repositories/translate_text_repository.dart';

class TranslateTextUseCase {
  final TranslateTextRepository _translateTextRepository;
  TranslateTextUseCase(this._translateTextRepository);
  Future<String> call(TranslateTextParams params) async {

    if(!await _translateTextRepository.isModelDownloaded(params.sourceLanguage)){
      await _translateTextRepository.downloadModel(params.sourceLanguage);
    }

    if(!await _translateTextRepository.isModelDownloaded(params.targetLanguage)){
      await _translateTextRepository.downloadModel(params.targetLanguage);
    }

    return await _translateTextRepository.translate(params);
  }
}
