import 'dart:io';

import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:podx_flutter/core/services/media/my_media.dart';
import 'package:podx_flutter/core/utils/extensions.dart';

import '../alerts.dart';
import 'item_of_contact.dart';

class AlertOfMedia extends StatelessWidget {
  const AlertOfMedia({
    super.key,
    required this.onCameraSelected,
    required this.onGallerySelected,
  });

  final ValueChanged<File?>? onCameraSelected;
  final ValueChanged<File?>? onGallerySelected;

  Future<void> _handleMediaSelection(
    BuildContext context,
    Future<File?> Function() pickMedia,
    ValueChanged<File?>? onMediaSelected,
  ) async {
    try {
      final File? selectedMedia = await pickMedia();
      if (!context.mounted) return;
      context.pop(); // Close the dialog
      if (selectedMedia != null) {
        onMediaSelected?.call(selectedMedia);
      } else {
        Alerts.snack(
          state: SnackState.failed,
          text: context.l10n.commonNoImagesSelected,
        );
      }
    } catch (e) {
      if (!context.mounted) return;
      context.pop();
      Alerts.snack(state: SnackState.failed, text: context.l10n.commonError);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () => _handleMediaSelection(
              context,
              MediaService().pickImageFromCamera,
              onCameraSelected,
            ),
            child: ItemOfContact(
              title: context.l10n.camera,
              choose: true,
              isImage: true,
            ),
          ),
          16.ph,
          GestureDetector(
            onTap: () => _handleMediaSelection(
              context,
              MediaService().pickImageFromGallery,
              onGallerySelected,
            ),
            child: ItemOfContact(
              title: context.l10n.gallery,
              choose: false,
              isImage: true,
            ),
          ),
        ],
      ),
    );
  }
}
