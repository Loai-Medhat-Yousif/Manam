import 'dart:io' show File;

import 'package:easy_localization/easy_localization.dart';

class ImageValidator {
  static String? validate(File? image, {bool isRequired = false}) {
    if (image != null) {
      final fileSizeInBytes = image.lengthSync();
      final fileSizeInMB = fileSizeInBytes / (1024 * 1024);

      if (fileSizeInMB > 5) {
        return 'Auth_Image_Too_Large'.tr();
      }

      final fileName = image.path.toLowerCase();
      if (!fileName.endsWith('.jpg') &&
          !fileName.endsWith('.jpeg') &&
          !fileName.endsWith('.png')) {
        return 'Auth_Image_Invalid_Format'.tr();
      }
    }

    return null;
  }
}
