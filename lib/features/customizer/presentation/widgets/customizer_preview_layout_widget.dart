import 'package:flutter/material.dart';

class CustomizerPreviewLayoutWidget extends StatelessWidget {
  final Widget mockupEngine;
  final Widget fullScreenButton;
  final Widget sideSwitcher;

  const CustomizerPreviewLayoutWidget({
    super.key,
    required this.mockupEngine,
    required this.fullScreenButton,
    required this.sideSwitcher,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                mockupEngine,
                Positioned(top: 0, right: 0, child: fullScreenButton),
              ],
            ),
          ),
          const SizedBox(height: 12),
          sideSwitcher,
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
