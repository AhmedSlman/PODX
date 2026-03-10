import 'package:bot_toast/bot_toast.dart';
import 'package:podx_flutter/core/extensions/l10n_extension.dart';
import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';

enum SnackState { success, failed }

class Alerts {
  static Future dialog(
    BuildContext context, {
    required Widget child,
    RouteSettings? routeSettings,
    EdgeInsets? insetPadding,
    AlignmentGeometry? alignment,
    Color? backgroundColor,
  }) {
    return showDialog(
      context: context,
      routeSettings: routeSettings,
      builder: (context) => Dialog(
        clipBehavior: Clip.hardEdge,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: backgroundColor ?? AppColors.white,
        insetPadding: insetPadding ?? const EdgeInsets.all(50),
        alignment: alignment,
        child: child,
      ),
    );
  }

  static Future infoDialog(
    BuildContext context, {
    required Widget child,
    RouteSettings? routeSettings,
    EdgeInsets? insetPadding,
    AlignmentGeometry? alignment,
    Color? backgroundColor,
    Widget? footer,
    String? info,
  }) {
    return showDialog(
      context: context,
      routeSettings: routeSettings,
      builder: (context) => Dialog(
        clipBehavior: Clip.hardEdge,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: backgroundColor ?? AppColors.white,
        insetPadding: insetPadding ?? const EdgeInsets.all(50),
        alignment: alignment,
        child: child,
      ),
    );
  }

  static Future bottomSheet(
    BuildContext context, {
    required Widget child,
    RouteSettings? routeSettings,
    EdgeInsets? insetPadding,
    double? height,
    AlignmentGeometry? alignment,
    Color? backgroundColor,
    Color? barrierColor,
    bool isShape = true,
  }) {
    return showModalBottomSheet(
      useRootNavigator: true,
      barrierColor: barrierColor ?? AppColors.overlay,
      enableDrag: true,
      isScrollControlled: true,
      clipBehavior: Clip.hardEdge,
      elevation: 0,
      backgroundColor: backgroundColor ?? AppColors.white,
      context: context,
      builder: (context) => SafeArea(
        minimum: const EdgeInsets.only(top: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isShape)
              Container(
                height: 5,
                width: 50,
                decoration: BoxDecoration(
                  color: AppColors.grey300,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            child,
          ],
        ),
      ),
    );
  }

  static Future<bool> confirmDialog(
    BuildContext context, {
    required String text,
  }) async {
    return await showDialog(
      barrierDismissible: false,
      context: context,
      builder: ((context) => AlertDialog(
        backgroundColor: AppColors.white,
        actionsAlignment: MainAxisAlignment.center,
        title: Text(text, style: AppText.s16Bold),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: Text(
              context.l10n.no,
              style: AppText.buttonSecondary.withColor(AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: Text(
              context.l10n.yes,
              style: AppText.buttonPrimary.withColor(AppColors.danger),
            ),
          ),
        ],
      )),
    );
  }

  static void snack({required String text, required SnackState state}) {
    final isSuccess = state == SnackState.success;
    BotToast.showCustomText(
      align: Alignment.topCenter,
      onlyOne: true,
      duration: const Duration(seconds: 3),
      toastBuilder: (cancelFunc) {
        return SafeArea(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSuccess ? AppColors.success : AppColors.danger,
                width: 1,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0A000000),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  isSuccess ? Icons.check_circle : Icons.error,
                  color: isSuccess ? AppColors.success : AppColors.danger,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    text,
                    style: AppText.s14Medium.withColor(AppColors.textPrimary),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
