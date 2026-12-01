import 'dart:convert';
import 'dart:typed_data';

import 'package:atlas_mobile_pi1/features/profile/data/profile_banner_uploader.dart';

/// Encode/decode de fotos de post gravadas em `imageUrls` como base64.
class PostImageCodec {
  PostImageCodec({ProfileMediaUploader? uploader})
    : _uploader = uploader ?? ProfileMediaUploader();

  /// Teto por foto no Data Connect (~6 × 250 KB ≈ 1.5 MB + overhead base64).
  static const int maxPostImageBytes = 250 * 1024;

  final ProfileMediaUploader _uploader;

  /// `true` quando o valor é URL remota (posts antigos no Storage).
  static bool isRemoteUrl(String value) {
    final trimmed = value.trim();
    return trimmed.startsWith('http://') || trimmed.startsWith('https://');
  }

  /// Comprime até [maxPostImageBytes] e devolve base64 puro (sem `data:`).
  Future<String> encodePostImageBase64(Uint8List raw) async {
    final prepared = await _uploader.prepareForUpload(
      raw,
      fileName: 'post.jpg',
      mimeType: 'image/jpeg',
      maxBytes: maxPostImageBytes,
    );
    return base64Encode(prepared.bytes);
  }

  /// Decodifica base64 puro ou `data:image/...;base64,...`.
  /// Retorna `null` se for URL remota ou se o decode falhar.
  static Uint8List? decodePostImageBytes(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty || isRemoteUrl(trimmed)) return null;

    var payload = trimmed;
    final comma = payload.indexOf(',');
    if (payload.startsWith('data:') && comma != -1) {
      payload = payload.substring(comma + 1);
    }

    try {
      return base64Decode(payload);
    } on FormatException {
      return null;
    }
  }
}
