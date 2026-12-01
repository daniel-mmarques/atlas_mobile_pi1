import 'dart:convert';
import 'dart:typed_data';

import 'package:atlas_mobile_pi1/features/feed/data/post_image_codec.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

Uint8List _jpeg({
  required int width,
  required int height,
  int quality = 90,
}) {
  final image = img.Image(width: width, height: height);
  img.fill(image, color: img.ColorRgb8(20, 140, 90));
  return Uint8List.fromList(img.encodeJpg(image, quality: quality));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PostImageCodec', () {
    final codec = PostImageCodec();

    test('isRemoteUrl detecta http(s)', () {
      expect(PostImageCodec.isRemoteUrl('https://cdn.example/a.jpg'), isTrue);
      expect(PostImageCodec.isRemoteUrl('http://cdn.example/a.jpg'), isTrue);
      expect(PostImageCodec.isRemoteUrl('  https://x '), isTrue);
      expect(PostImageCodec.isRemoteUrl('/local/path'), isFalse);
      expect(PostImageCodec.isRemoteUrl('abc123+/='), isFalse);
    });

    test('encode → decode round-trip', () async {
      final raw = _jpeg(width: 640, height: 480, quality: 85);
      final encoded = await codec.encodePostImageBase64(raw);

      expect(PostImageCodec.isRemoteUrl(encoded), isFalse);
      expect(encoded.startsWith('data:'), isFalse);

      final decoded = PostImageCodec.decodePostImageBytes(encoded);
      expect(decoded, isNotNull);
      expect(decoded!.lengthInBytes, lessThanOrEqualTo(PostImageCodec.maxPostImageBytes));
      expect(img.decodeImage(decoded), isNotNull);
    });

    test('decode aceita prefixo data URI', () {
      final raw = _jpeg(width: 80, height: 80);
      final dataUri = 'data:image/jpeg;base64,${base64Encode(raw)}';
      final decoded = PostImageCodec.decodePostImageBytes(dataUri);
      expect(decoded, isNotNull);
      expect(decoded, raw);
    });

    test('decode de URL remota retorna null', () {
      expect(
        PostImageCodec.decodePostImageBytes('https://example.com/p.jpg'),
        isNull,
      );
    });

    test('decode inválido retorna null', () {
      expect(PostImageCodec.decodePostImageBytes('!!!not-base64!!!'), isNull);
    });

    test('encode respeita teto de 250 KB', () async {
      final noisy = img.Image(width: 2000, height: 2000);
      for (var y = 0; y < noisy.height; y += 2) {
        for (var x = 0; x < noisy.width; x += 2) {
          noisy.setPixelRgb(x, y, (x * y) % 255, (x + y) % 255, x % 255);
        }
      }
      final raw = Uint8List.fromList(img.encodeJpg(noisy, quality: 100));
      expect(raw.lengthInBytes, greaterThan(PostImageCodec.maxPostImageBytes));

      final encoded = await codec.encodePostImageBase64(raw);
      final decoded = PostImageCodec.decodePostImageBytes(encoded)!;
      expect(
        decoded.lengthInBytes,
        lessThanOrEqualTo(PostImageCodec.maxPostImageBytes),
      );
    });
  });
}
