import '../../domain/helpers/language.dart';

class LanguageMapper {
  static String mapLanguageToCode( Language langauge){
    switch(langauge){
      case Language.english:
        return "en-US";
      case Language.portuguese:
        return "pt-BR";
      case Language.spanish:
        return "es-ES";
      case Language.french:
        return "fr-FR";
      case Language.japanese:
        return "ja-JP";
    }
  }
}