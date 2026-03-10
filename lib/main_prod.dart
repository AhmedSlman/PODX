import 'package:podx_flutter/core/config/flavor_config.dart';
import 'package:podx_flutter/main_common.dart';

void main() async {
  FlavorConfig(
    flavor: Flavor.prod,
    name: "PROD",
    apiBaseUrl: "https://api.two-driver.com",
    appTitle: "PODX",
  );
  await mainCommon();
}
