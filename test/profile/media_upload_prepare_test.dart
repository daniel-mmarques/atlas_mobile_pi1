import 'dart:typed_data';

import 'package:atlas_mobile_pi1/features/profile/data/profile_banner_uploader.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

Uint8List _jpeg({
  required int width,
  required int height,
  int quality = 95,
  bool noisy = false,
}) {
  final image = img.Image(width: width, height: height);
  if (noisy) {
    for (var y = 0; y < height; y += 2) {
      for (var x = 0; x < width; x += 2) {
        final r = (x * y) % 255;
        final g = (x + y) % 255;
        final b = (x * 3 + y) % 255;
        image.setPixelRgb(x, y, r, g, b);
        if (x + 1 < width) image.setPixelRgb(x + 1, y, r, g, b);
        if (y + 1 < height) {
          image.setPixelRgb(x, y + 1, r, g, b);
          if (x + 1 < width) image.setPixelRgb(x + 1, y + 1, r, g, b);
        }
      }
    }
  } else {
    img.fill(image, color: img.ColorRgb8(40, 120, 200));
  }
  return Uint8List.fromList(img.encodeJpg(image, quality: quality));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ProfileMediaUploader.prepareForUpload', () {
    final uploader = ProfileMediaUploader();

    test('mantém bytes pequenos sob o limite', () async {
      final small = _jpeg(width: 200, height: 200, quality: 80);
      expect(small.lengthInBytes, lessThan(ProfileMediaUploader.maxUploadBytes));

      final prepared = await uploader.prepareForUpload(
        small,
        fileName: 'shot.jpg',
        mimeType: 'image/jpeg',
      );

      expect(prepared.contentType, 'image/jpeg');
      expect(
        prepared.bytes.lengthInBytes,
        lessThanOrEqualTo(ProfileMediaUploader.maxUploadBytes),
      );
    });

    test('comprime imagem grande até caber no limite', () async {
      final input = _jpeg(
        width: 4000,
        height: 4000,
        quality: 100,
        noisy: true,
      );
      expect(
        input.lengthInBytes,
        greaterThan(ProfileMediaUploader.maxUploadBytes),
        reason: 'pré-condição: input deve exceder o limite',
      );

      final prepared = await uploader.prepareForUpload(
        input,
        fileName: 'big.jpg',
      );
      expect(prepared.contentType, 'image/jpeg');
      expect(
        prepared.bytes.lengthInBytes,
        lessThanOrEqualTo(ProfileMediaUploader.maxUploadBytes),
      );
    });
  });
}
