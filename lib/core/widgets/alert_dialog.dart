import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kallisto/core/utils/app_colors.dart';

void showAppDialog({
  required BuildContext context,
  required String title,
  required String content,
  String cancelText = "Cancel",
  String confirmText = "OK",
  VoidCallback? onConfirm,
}) {
  showCupertinoDialog(
    context: context,
    barrierDismissible: true, // 👈 tap outside to close (real feel)
    builder: (context) {
      return CupertinoTheme(
        data: const CupertinoThemeData(
          brightness: Brightness.dark, // 👈 matches your dark UI
        ),
        child: CupertinoAlertDialog(
          title: Text(
            title,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),

          content: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              content,
              style: const TextStyle(fontSize: 14, height: 1.4),
              textAlign: TextAlign.center,
            ),
          ),

          actions: [
            /// CANCEL
            CupertinoDialogAction(
              onPressed: () => Navigator.pop(context),
              child: Text(
                cancelText,
                style: const TextStyle(
                  fontSize: 16,
                  color: CupertinoColors.systemGrey,
                ),
              ),
            ),

            /// CONFIRM
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () {
                Navigator.pop(context);
                onConfirm?.call();
              },
              child: Text(
                confirmText,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
