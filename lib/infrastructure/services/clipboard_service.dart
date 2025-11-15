import 'package:clipboard/clipboard.dart';

import 'services.dart';

class ClipboardService {
  static Future<void> copy(String text) async {
    if(text.isEmpty) return;

    FlutterClipboard.copy(text).then((value){
      MessageService.showMessage("Copiado com sucesso!");
    });

  }
}