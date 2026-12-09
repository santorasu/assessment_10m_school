import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/debug/debug_flags.dart';
import 'core/di/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  // Screenshot/demo helpers: ?failLoad=1 or ?empty=1 on web.
  final query = Uri.base.queryParameters;
  final debugFlags = DebugFlags(
    failNextLoad: query['failLoad'] == '1',
    emptyResponse: query['empty'] == '1',
  );

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          debugFlagsProvider.overrideWithValue(debugFlags),
        ],
        child: const Notice101App(),
      ),
    ),
  );
}
