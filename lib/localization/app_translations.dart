import 'package:get/get.dart';
import 'package:intro_proj/localization/arabic_map.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys {
    return {'en': {}, 'ar': arabicMap};
  }
}

//keys: 'en', 'en_US', 'ar_EG', etc
//
//example
//
//'ar_EG' : {اهلا}
