import 'dart:async';

import 'package:m_kemet/src/core/services/internet_connection_service.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:material_ui/material_ui.dart';

/// Re-runs a screen's data fetch whenever real internet access returns.
///
/// Usage: mix into a [State], then call [listenForInternetRestore] from
/// `initState`. The mixin cancels the subscription in [dispose].
mixin InternetRestoreListener<T extends StatefulWidget> on State<T> {
  StreamSubscription<void>? _internetRestoreSubscription;

  void listenForInternetRestore(void Function() onRestored) {
    _internetRestoreSubscription = sl<IInternetConnectionService>()
        .connectivityRestoredStream
        .listen((_) {
          if (mounted) onRestored();
        });
  }

  @override
  void dispose() {
    unawaited(_internetRestoreSubscription?.cancel());
    super.dispose();
  }
}
