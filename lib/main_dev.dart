import 'package:podx_flutter/core/config/flavor_config.dart';
import 'package:podx_flutter/main_common.dart';

void main() async {
  FlavorConfig(
    flavor: Flavor.dev,
    name: "DEV",
    apiBaseUrl: "https://dev-api.two-driver.com",
    appTitle: "PODX Dev",
  );
  await mainCommon();
}
