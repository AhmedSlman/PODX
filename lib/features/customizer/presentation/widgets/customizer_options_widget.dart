import 'package:flutter/material.dart';

class CustomizerOptionsWidget extends StatelessWidget {
  final Widget colorPicker;
  final Widget sizePicker;

  const CustomizerOptionsWidget({
    super.key,
    required this.colorPicker,
    required this.sizePicker,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [colorPicker, const SizedBox(height: 20), sizePicker],
      ),
    );
  }
}
