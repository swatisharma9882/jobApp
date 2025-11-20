import 'dart:ui';
import 'package:flutter/material.dart';

class ExitConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final String cancelText;
  final String exitText;
  final Widget? icon;
  final bool dismissible;

  const ExitConfirmationDialog({
    super.key,
    this.title = "Exit App",
    this.message = "Are you sure you want to exit?",
    this.cancelText = "Cancel",
    this.exitText = "Exit",
    this.icon,
    this.dismissible = false,
  });

  /// Static helper method to show dialog and return user's choice
  static Future<bool> show(
      BuildContext context, {
        String title = "Exit App",
        String message = "Are you sure you want to exit?",
        String cancelText = "Cancel",
        String exitText = "Exit",
        Widget? icon,
        bool dismissible = false,
      }) async {
    bool shouldExit = false;

    await showGeneralDialog(
      context: context,
      barrierDismissible: dismissible,
      barrierLabel: "ExitConfirmationDialog",
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 200),
      pageBuilder: (context, anim1, anim2) {
        return ExitConfirmationDialog(
          title: title,
          message: message,
          cancelText: cancelText,
          exitText: exitText,
          icon: icon,
          dismissible: dismissible,
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return FadeTransition(opacity: anim1, child: child);
      },
    );

    return shouldExit;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GestureDetector(
        onTap: dismissible ? () => Navigator.of(context).pop() : null,
        child: Stack(
          children: [
            // Blurred background
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
              child: Container(
                color: Colors.black.withOpacity(0.3),
                width: double.infinity,
                height: double.infinity,
              ),
            ),

            // Centered card
            Center(
              child: GestureDetector(
                onTap: () {}, // prevent closing on card tap
                child: Container(
                  width: 300,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) icon!,
                      if (icon != null) const SizedBox(height: 16),
                      Text(
                        title,
                        style: theme.titleMedium?.copyWith(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: theme.titleMedium?.copyWith(
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            child: TextButton(
                              onPressed: () {
                                Navigator.of(context).pop(false);
                              },
                              child: Text(
                                cancelText,
                                style: theme.titleLarge,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                Navigator.of(context).pop(true);
                              },
                              child: Text(
                                exitText,
                                style: theme.titleLarge?.copyWith(
                                  color: Colors.white,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
