import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';

/// Falha tipada de upload de mídia (tamanho / compressão / Storage).
class ProfileMediaUploadException implements Exception {
  const ProfileMediaUploadException(this.message, {this.code});

  final String message;
  final String? code;

  @override
  String toString() => 'ProfileMediaUploadException($code): $message';
}

class ProfileMediaUploader {
  ProfileMediaUploader({FirebaseStorage? storage, ImagePicker? picker})
    : _storageOverride = storage,
      _picker = picker ?? ImagePicker();

  /// Margem sob o teto histórico de 5 MB nas rules (e sob o novo teto de 10 MB).
  static const int maxUploadBytes = 5 * 1024 * 1024 - 64 * 1024;
  static const int _maxEncodeSide = 1280;

  final FirebaseStorage? _storageOverride;
  final ImagePicker _picker;

  FirebaseStorage get _storage =>
      _storageOverride ?? FirebaseStorage.instance;

  Future<XFile?> pickImage({double maxWidth = 1600, double maxHeight = 1600}) {
    return _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: maxWidth,
      maxHeight: maxHeight,
      imageQuality: 85,
    );
  }

  Future<XFile?> pickFromCamera({
    double maxWidth = 1600,
    double maxHeight = 1600,
    int imageQuality = 85,
  }) {
    return _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: maxWidth,
      maxHeight: maxHeight,
      imageQuality: imageQuality,
    );
  }

  Future<List<XFile>> pickImages({
    int limit = 6,
    double maxWidth = 1600,
    double maxHeight = 1600,
    int imageQuality = 85,
  }) async {
    final files = await _picker.pickMultiImage(
      maxWidth: maxWidth,
      maxHeight: maxHeight,
      imageQuality: imageQuality,
      limit: limit,
    );
    if (files.length <= limit) return files;
    return files.take(limit).toList();
  }

  Future<String> upload({
    required String uid,
    required XFile file,
    required String fileName,
    Uint8List? bytes,
  }) async {
    final raw = bytes ?? await file.readAsBytes();
    final prepared = await prepareForUpload(
      raw,
      fileName: file.name,
      mimeType: file.mimeType,
    );
    final ref = _storage.ref().child('users/$uid/$fileName');
    await ref.putData(
      prepared.bytes,
      SettableMetadata(contentType: prepared.contentType),
    );
    return ref.getDownloadURL();
  }

  /// Comprime / redimensiona até caber em [maxBytes] (padrão [maxUploadBytes]).
  @visibleForTesting
  Future<({Uint8List bytes, String contentType})> prepareForUpload(
    Uint8List raw, {
    String fileName = 'photo.jpg',
    String? mimeType,
    int? maxBytes,
  }) async {
    final limit = maxBytes ?? maxUploadBytes;
    final contentType = _imageContentType(fileName: fileName, mime: mimeType);
    if (raw.lengthInBytes <= limit) {
      return (bytes: raw, contentType: contentType);
    }

    final result = await compute(_compressForUploadIsolate, {
      'bytes': raw,
      'maxBytes': limit,
    });
    final error = result['error'] as String?;
    if (error != null) {
      throw ProfileMediaUploadException(
        error,
        code: result['code'] as String? ?? 'compress_failed',
      );
    }
    return (
      bytes: result['bytes'] as Uint8List,
      contentType: result['contentType'] as String,
    );
  }

  static Map<String, Object> _compressForUploadIsolate(
    Map<String, Object> args,
  ) {
    final raw = args['bytes'] as Uint8List;
    final limit = args['maxBytes'] as int;
    final decoded = img.decodeImage(raw);
    if (decoded == null) {
      return {
        'error': 'Não foi possível ler a imagem.',
        'code': 'decode_failed',
      };
    }

    var working = decoded;
    if (working.width > _maxEncodeSide || working.height > _maxEncodeSide) {
      working = img.copyResize(
        working,
        width: working.width >= working.height ? _maxEncodeSide : null,
        height: working.height > working.width ? _maxEncodeSide : null,
        interpolation: img.Interpolation.average,
      );
    }

    for (final quality in const [85, 75, 65, 55, 45, 35, 25]) {
      final encoded = Uint8List.fromList(
        img.encodeJpg(working, quality: quality),
      );
      if (encoded.lengthInBytes <= limit) {
        return {'bytes': encoded, 'contentType': 'image/jpeg'};
      }
    }

    working = img.copyResize(
      working,
      width: working.width >= working.height ? 960 : null,
      height: working.height > working.width ? 960 : null,
      interpolation: img.Interpolation.average,
    );
    final last = Uint8List.fromList(img.encodeJpg(working, quality: 40));
    if (last.lengthInBytes <= limit) {
      return {'bytes': last, 'contentType': 'image/jpeg'};
    }

    working = img.copyResize(
      working,
      width: working.width >= working.height ? 720 : null,
      height: working.height > working.width ? 720 : null,
      interpolation: img.Interpolation.average,
    );
    final tight = Uint8List.fromList(img.encodeJpg(working, quality: 30));
    if (tight.lengthInBytes <= limit) {
      return {'bytes': tight, 'contentType': 'image/jpeg'};
    }

    return {
      'error': 'A imagem é grande demais após compressão.',
      'code': 'too_large',
    };
  }

  String _imageContentType({required String fileName, String? mime}) {
    if (mime != null && mime.startsWith('image/')) return mime;
    final name = fileName.toLowerCase();
    if (name.contains('.png')) return 'image/png';
    if (name.contains('.webp')) return 'image/webp';
    if (name.contains('.gif')) return 'image/gif';
    return 'image/jpeg';
  }

  Future<String> uploadBanner({required String uid, required XFile file}) =>
      upload(uid: uid, file: file, fileName: 'banner.jpg');

  Future<String> uploadAvatar({required String uid, required XFile file}) =>
      upload(uid: uid, file: file, fileName: 'avatar.jpg');
}

/// Alias legado usado pelo fluxo de banner.
typedef ProfileBannerUploader = ProfileMediaUploader;
