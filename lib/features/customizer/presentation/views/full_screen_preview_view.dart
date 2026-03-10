import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:podx_flutter/features/customizer/cubit/customizer_cubit.dart';
import 'package:podx_flutter/features/customizer/presentation/sections/full_screen_preview_section.dart';

class FullScreenPreviewView extends StatelessWidget {
  final CustomizerCubit cubit;

  const FullScreenPreviewView({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: cubit,
      child: const FullScreenPreviewSection(),
    );
  }
}
