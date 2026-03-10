import 'package:podx_flutter/core/locator/service_locator.dart';
import 'package:podx_flutter/features/customizer/cubit/customizer_cubit.dart';

class CustomizerDI {
  static void init() {
    // Cubit
    sl.registerFactory(() => CustomizerCubit());
  }
}
