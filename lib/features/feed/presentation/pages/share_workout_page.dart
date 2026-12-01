import 'package:atlas_mobile_pi1/core/l10n/l10n_ext.dart';
import 'package:atlas_mobile_pi1/core/navigation/app_routes.dart';
import 'package:atlas_mobile_pi1/core/theme/app_colors.dart';
import 'package:atlas_mobile_pi1/core/theme/app_radii.dart';
import 'package:atlas_mobile_pi1/core/theme/app_spacing.dart';
import 'package:atlas_mobile_pi1/features/feed/data/post_image_codec.dart';
import 'package:atlas_mobile_pi1/features/feed/data/posts_repository.dart';
import 'package:atlas_mobile_pi1/features/profile/data/profile_banner_uploader.dart';
import 'package:atlas_mobile_pi1/features/workouts/domain/entities/workout.dart';
import 'package:atlas_mobile_pi1/services/auth_service.dart';
import 'package:atlas_mobile_pi1/ui/components/app_action_button.dart';
import 'package:atlas_mobile_pi1/ui/components/atlas_sheet.dart';
import 'package:atlas_mobile_pi1/ui/components/platinum_icon_button.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

enum _DiscardAction { postPrivate, discard }

class ShareWorkoutPage extends StatefulWidget {
  const ShareWorkoutPage({super.key, required this.workout});

  final Workout workout;

  @override
  State<ShareWorkoutPage> createState() => _ShareWorkoutPageState();
}

class _ShareWorkoutPageState extends State<ShareWorkoutPage> {
  static const _maxPhotos = 6;
  static const _postPhotoMaxSide = 1280.0;
  static const _postPhotoQuality = 70;

  final _caption = TextEditingController();
  late final _nameController = TextEditingController(
    text: widget.workout.name,
  );
  final _uploader = ProfileMediaUploader();
  final _imageCodec = PostImageCodec();
  final List<({XFile file, Uint8List bytes})> _photos = [];
  bool _publishing = false;
  late bool _isPublic = widget.workout.isPublic;

  @override
  void dispose() {
    _caption.dispose();
    _nameController.dispose();
    super.dispose();
  }

  int get _setsCount {
    final total = widget.workout.exercises.fold<int>(
      0,
      (sum, exercise) => sum + exercise.sets.length,
    );
    return total > 0 ? total : widget.workout.exerciseCount;
  }

  DateTime get _displayDate =>
      widget.workout.finishedAt ??
      widget.workout.startedAt ??
      DateTime.now();

  Future<void> _confirmLeave() async {
    if (_publishing) return;
    final action = await showDialog<_DiscardAction>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => const _AppleDiscardDialog(),
    );
    if (!mounted || action == null) return;
    switch (action) {
      case _DiscardAction.postPrivate:
        setState(() => _isPublic = false);
        await _publish();
      case _DiscardAction.discard:
        Navigator.of(context).maybePop();
    }
  }

  Future<void> _choosePhotoSource() async {
    final remaining = _maxPhotos - _photos.length;
    if (remaining <= 0 || _publishing) return;
    final source = await showAtlasSheet<ImageSource>(
      context: context,
      builder: (context) {
        final l10n = context.l10n;
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: Text(l10n.feedPhotoGallery),
                onTap: () => Navigator.of(context).pop(ImageSource.gallery),
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera_outlined),
                title: Text(l10n.feedTakePhoto),
                onTap: () => Navigator.of(context).pop(ImageSource.camera),
              ),
            ],
          ),
        );
      },
    );
    if (!mounted || source == null) return;
    await _addPhotos(source);
  }

  Future<void> _addPhotos(ImageSource source) async {
    final remaining = _maxPhotos - _photos.length;
    if (remaining <= 0 || _publishing) return;
    final List<XFile> picked;
    if (source == ImageSource.camera) {
      final shot = await _uploader.pickFromCamera(
        maxWidth: _postPhotoMaxSide,
        maxHeight: _postPhotoMaxSide,
        imageQuality: _postPhotoQuality,
      );
      picked = shot == null ? const [] : [shot];
    } else {
      picked = await _uploader.pickImages(
        limit: remaining,
        maxWidth: _postPhotoMaxSide,
        maxHeight: _postPhotoMaxSide,
        imageQuality: _postPhotoQuality,
      );
    }
    if (!mounted || picked.isEmpty) return;
    final loaded = <({XFile file, Uint8List bytes})>[];
    for (final file in picked.take(remaining)) {
      loaded.add((file: file, bytes: await file.readAsBytes()));
    }
    if (!mounted) return;
    setState(() => _photos.addAll(loaded));
  }

  Future<void> _publish() async {
    if (_publishing) return;
    final uid = context.read<AuthService>().user?.uid;
    final l10n = context.l10n;
    final posts = context.read<PostsRepository>();
    if (uid == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.feedLoginRequired)));
      return;
    }

    setState(() => _publishing = true);
    try {
      final encoded = <String>[];
      for (final photo in _photos) {
        encoded.add(await _imageCodec.encodePostImageBase64(photo.bytes));
      }
      final name = _nameController.text.trim();
      await posts.createPost(
        userId: uid,
        caption: _caption.text.trim(),
        workoutName: name.isEmpty ? widget.workout.name : name,
        imageUrls: encoded,
        volume: widget.workout.volume,
        durationSeconds: widget.workout.duration?.inSeconds ?? 0,
        isPublic: _isPublic,
      );
      if (mounted) context.go(AppRoutes.workouts);
    } on ProfileMediaUploadException catch (e, st) {
      if (kDebugMode) debugPrint('ShareWorkout encode failed: $e\n$st');
      if (!mounted) return;
      final message = e.code == 'too_large' || e.code == 'decode_failed'
          ? l10n.feedPostPhotoTooLarge
          : l10n.feedPostUploadFailed;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } catch (e, st) {
      if (kDebugMode) debugPrint('ShareWorkout publish failed: $e\n$st');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.feedPostFailed)));
    } finally {
      if (mounted) setState(() => _publishing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final workout = widget.workout;
    final locale = Localizations.localeOf(context).toString();
    final dateLabel = DateFormat('d MMM yyyy, h:mm a', locale).format(
      _displayDate,
    );
    final onSurface = AppColors.textPrimary(context);
    final secondary = AppColors.textSecondary(context);
    final accent = AppColors.accentOf(context);
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.sm,
                AppSpacing.sm,
                AppSpacing.sm,
                AppSpacing.sm,
              ),
              child: Row(
                children: [
                  AppIconButton(
                    icon: Icons.arrow_back_rounded,
                    onPressed: _publishing ? null : _confirmLeave,
                    backgroundColor: AppColors.component(context),
                    iconSize: AppSpacing.iconMd,
                  ),
                  Expanded(
                    child: Text(
                      l10n.feedShareTitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: onSurface,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: AppSpacing.minTouch,
                    height: AppSpacing.minTouch,
                  ),
                ],
              ),
            ),
            if (_publishing) const LinearProgressIndicator(minHeight: 2),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.pageHorizontal,
                  AppSpacing.md,
                  AppSpacing.pageHorizontal,
                  AppSpacing.lg,
                ),
                children: [
                  TextField(
                    controller: _nameController,
                    enabled: !_publishing,
                    textCapitalization: TextCapitalization.characters,
                    style: TextStyle(
                      color: onSurface,
                      fontSize: 28,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.4,
                      height: 1.15,
                    ),
                    decoration: InputDecoration(
                      hintText: l10n.feedWorkoutNameHint,
                      hintStyle: TextStyle(
                        color: secondary,
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextField(
                    controller: _caption,
                    enabled: !_publishing,
                    minLines: 4,
                    maxLines: 8,
                    style: TextStyle(color: onSurface, fontSize: 16, height: 1.4),
                    decoration: InputDecoration(
                      hintText: l10n.feedCaptionHint,
                      hintStyle: TextStyle(color: secondary, fontSize: 16),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.sm,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _StatCell(
                        value: workout.formattedDuration,
                        label: l10n.feedStatTime,
                        valueColor: accent,
                      ),
                      _StatCell(
                        value: '${workout.volume} ${l10n.commonKg}',
                        label: l10n.feedStatVolume,
                        valueColor: onSurface,
                      ),
                      _StatCell(
                        value: '$_setsCount',
                        label: l10n.feedStatSets,
                        valueColor: onSurface,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  if (_photos.isEmpty)
                    _DashedAddPhoto(
                      label: l10n.feedAddPhotos,
                      enabled: !_publishing,
                      onTap: _choosePhotoSource,
                    )
                  else
                    SizedBox(
                      height: 112,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _photos.length +
                            (_photos.length < _maxPhotos ? 1 : 0),
                        separatorBuilder: (_, _) =>
                            const SizedBox(width: AppSpacing.sm),
                        itemBuilder: (context, index) {
                          if (index == _photos.length) {
                            return _AddPhotoThumb(
                              enabled: !_publishing,
                              onTap: _choosePhotoSource,
                            );
                          }
                          return _PhotoThumb(
                            bytes: _photos[index].bytes,
                            enabled: !_publishing,
                            onRemove: () => setState(
                              () => _photos.removeAt(index),
                            ),
                          );
                        },
                      ),
                    ),
                  const SizedBox(height: AppSpacing.xl),
                  _MetaRow(
                    icon: Icons.calendar_today_outlined,
                    label: l10n.feedShareDate,
                    value: dateLabel,
                    onTap: null,
                  ),
                  _MetaRow(
                    icon: Icons.visibility_outlined,
                    label: l10n.feedShareVisibility,
                    value: _isPublic
                        ? l10n.feedVisibilityEveryone
                        : l10n.feedVisibilityOnlyMe,
                    onTap: _publishing
                        ? null
                        : () => setState(() => _isPublic = !_isPublic),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.pageHorizontal,
                AppSpacing.sm,
                AppSpacing.pageHorizontal,
                AppSpacing.sm + keyboardInset,
              ),
              child: Row(
                children: [
                  AppActionButton(
                    label: l10n.feedDiscardWorkout,
                    bold: true,
                    shrinkWrap: true,
                    outlined: true,
                    size: AppActionButtonSize.lg,
                    borderRadius: AppRadii.pill,
                    foregroundColor: AppColors.error,
                    onTap: _publishing ? null : _confirmLeave,
                  ),
                  const Spacer(),
                  AppActionButton(
                    label: l10n.feedPublish,
                    bold: true,
                    shrinkWrap: true,
                    size: AppActionButtonSize.lg,
                    borderRadius: AppRadii.pill,
                    color: accent,
                    foregroundColor: AppColors.onAccentOf(context),
                    onTap: _publishing ? null : _publish,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCell extends StatelessWidget {
  const _StatCell({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  final String value;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: valueColor,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: AppColors.textSecondary(context),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

/// Alert compacto no espírito do UIAlertController (só título + ações).
class _AppleDiscardDialog extends StatelessWidget {
  const _AppleDiscardDialog();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final divider = AppColors.border(context).withValues(alpha: 0.45);
    final surface = AppColors.component(context);

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 48),
      child: Material(
        color: surface,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 18),
              child: Text(
                l10n.feedDiscardDialogTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textPrimary(context),
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  height: 1.25,
                ),
              ),
            ),
            Divider(height: 1, thickness: 0.5, color: divider),
            _AppleAlertAction(
              label: l10n.feedPostPrivate,
              color: AppColors.accentOf(context),
              onTap: () => Navigator.pop(context, _DiscardAction.postPrivate),
            ),
            Divider(height: 1, thickness: 0.5, color: divider),
            _AppleAlertAction(
              label: l10n.feedDiscardConfirm,
              color: AppColors.error,
              onTap: () => Navigator.pop(context, _DiscardAction.discard),
            ),
            Divider(height: 1, thickness: 0.5, color: divider),
            _AppleAlertAction(
              label: l10n.feedDiscardCancel,
              color: AppColors.accentOf(context),
              bold: true,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppleAlertAction extends StatelessWidget {
  const _AppleAlertAction({
    required this.label,
    required this.color,
    required this.onTap,
    this.bold = false,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        height: 48,
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: color,
              fontSize: 17,
              fontWeight: bold ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedAddPhoto extends StatelessWidget {
  const _DashedAddPhoto({
    required this.label,
    required this.enabled,
    required this.onTap,
  });

  final String label;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final border = AppColors.border(context);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: AppRadii.card,
        child: CustomPaint(
          painter: _DashedRRectPainter(
            color: border.withValues(alpha: 0.8),
            radius: 16,
          ),
          child: SizedBox(
            height: 140,
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_photo_alternate_outlined,
                  size: 36,
                  color: AppColors.textSecondary(context),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  label,
                  style: TextStyle(
                    color: AppColors.textSecondary(context),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AddPhotoThumb extends StatelessWidget {
  const _AddPhotoThumb({required this.enabled, required this.onTap});

  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.component(context),
      borderRadius: AppRadii.card,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: AppRadii.card,
        child: SizedBox(
          width: 112,
          height: 112,
          child: Icon(
            Icons.add_rounded,
            size: 32,
            color: AppColors.textSecondary(context),
          ),
        ),
      ),
    );
  }
}

class _PhotoThumb extends StatelessWidget {
  const _PhotoThumb({
    required this.bytes,
    required this.enabled,
    required this.onRemove,
  });

  final Uint8List bytes;
  final bool enabled;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 112,
      height: 112,
      child: Stack(
        children: [
          Positioned.fill(
            child: ClipRRect(
              borderRadius: AppRadii.card,
              child: Image.memory(bytes, fit: BoxFit.cover),
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: Material(
              color: Colors.black54,
              shape: const CircleBorder(),
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: enabled ? onRemove : null,
                child: const Padding(
                  padding: EdgeInsets.all(4),
                  child: Icon(Icons.close, size: 16, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final secondary = AppColors.textSecondary(context);
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Row(
          children: [
            Icon(icon, size: 22, color: secondary),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: AppColors.textPrimary(context),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Flexible(
              child: Text(
                value,
                textAlign: TextAlign.end,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: secondary, fontSize: 15),
              ),
            ),
            if (onTap != null) ...[
              const SizedBox(width: AppSpacing.xs),
              Icon(Icons.chevron_right_rounded, color: secondary),
            ],
          ],
        ),
      ),
    );
  }
}

class _DashedRRectPainter extends CustomPainter {
  const _DashedRRectPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      const dash = 7.0;
      const gap = 5.0;
      while (distance < metric.length) {
        final next = distance + dash;
        canvas.drawPath(
          metric.extractPath(distance, next.clamp(0, metric.length)),
          paint,
        );
        distance = next + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DashedRRectPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
