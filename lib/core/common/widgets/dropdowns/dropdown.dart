import 'package:flutter/material.dart';
import 'package:podx_flutter/core/theme/app_colors.dart';
import 'package:podx_flutter/core/theme/app_typography.dart';

class DropDownItem<T> extends StatefulWidget {
  const DropDownItem({
    super.key,
    required this.options,
    required this.onChanged,
    this.initialValue,
    this.title,
    this.validator,
    this.radius,
    this.hint,
    this.color,
    this.hintColor,
    this.hintStyle,
    this.itemAsString,
  });

  final List<T> options;
  final T? initialValue;
  final String Function(T)? itemAsString;
  final String? hint;
  final String? Function(T?)? validator;
  final String? title;
  final double? radius;
  final Color? hintColor;
  final Color? color;
  final TextStyle? hintStyle;
  final Function(T) onChanged;

  @override
  State<DropDownItem<T>> createState() => _DropDownItemState<T>();
}

class _DropDownItemState<T> extends State<DropDownItem<T>>
    with AutomaticKeepAliveClientMixin {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialValue?.toString());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return RepaintBoundary(
      child: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.title?.isNotEmpty ?? false)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  widget.title ?? '',
                  style: AppStyles.s14Medium.copyWith(
                    color: const Color(0xffA1A7AD),
                  ),
                ),
              ),
            DropdownButtonFormField<T>(
              itemHeight: 50,
              validator: widget.validator,
              icon: const Icon(Icons.expand_more, color: AppColors.textHint),
              padding: const EdgeInsets.symmetric(vertical: 2),
              hint: Text(
                widget.hint ?? '',
                style:
                    widget.hintStyle ??
                    AppStyles.s14Light.copyWith(
                      color: widget.hintColor ?? AppColors.textHint,
                    ),
              ),
              decoration: InputDecoration(
                fillColor: widget.color,
                filled: widget.color != null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(
                    color: AppColors.black.withValues(alpha: .15),
                    width: .5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.radius ?? 10),
                  borderSide: BorderSide(
                    color: AppColors.black.withValues(alpha: .15),
                    width: .5,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(widget.radius ?? 10),
                  borderSide: BorderSide(
                    color: AppColors.black.withValues(alpha: .15),
                    width: .5,
                  ),
                ),
              ),

              initialValue: widget.initialValue,
              items: widget.options
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(
                        widget.itemAsString?.call(e) ?? e.toString(),
                        style: AppStyles.s14Light,
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (s) {
                if (s != null) {
                  widget.onChanged.call(s);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
