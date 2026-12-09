import 'dart:async';

import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/config/res/color_manager.dart';
import 'package:m_kemet/src/config/res/font_manager.dart';
import 'package:m_kemet/src/config/res/text_style_extensions.dart';
import 'package:m_kemet/src/core/services/internet_connection_service.dart';
import 'package:m_kemet/src/core/services/service_locator/service_locator.dart';
import 'package:material_ui/material_ui.dart';

/// Root-level wrapper (mounted inside `MaterialApp.builder`) that shows an
/// animated network status banner above the Navigator.
///
/// The banner reports four situations: restored, unstable, captive portal and
/// no connectivity (interface-specific message). [MediaQuery.removePadding]
/// stays in the tree at all times and only toggles `removeTop` so the child
/// subtree keeps its state while the banner appears or disappears.
class InternetConnectionWrapper extends StatefulWidget {
  const InternetConnectionWrapper({
    required this.child,
    super.key,
    this.connectionService,
  });

  final Widget child;
  final IInternetConnectionService? connectionService;

  @override
  State<InternetConnectionWrapper> createState() =>
      _InternetConnectionWrapperState();
}

class _InternetConnectionWrapperState extends State<InternetConnectionWrapper> {
  static const Duration _restoredBannerDuration = Duration(milliseconds: 1800);

  late final IInternetConnectionService _service;
  late NetworkState _state;
  StreamSubscription<NetworkState>? _subscription;
  Timer? _hideTimer;
  bool _showRestored = false;

  @override
  void initState() {
    super.initState();
    _service = widget.connectionService ?? sl<IInternetConnectionService>();
    _state = _service.currentState;
    _subscription = _service.stateStream.listen(_onStateChanged);
  }

  void _onStateChanged(NetworkState newState) {
    final previousState = _state;
    final becameConnected =
        previousState == NetworkState.disconnected &&
        newState == NetworkState.connected;

    setState(() {
      _state = newState;
      _showRestored = becameConnected;
    });

    _hideTimer?.cancel();
    _hideTimer = null;
    if (becameConnected) {
      _hideTimer = Timer(_restoredBannerDuration, () {
        if (mounted) {
          setState(() => _showRestored = false);
        }
      });
    }
  }

  bool get _shouldShowBanner =>
      _showRestored ||
      _state == NetworkState.disconnected ||
      _state == NetworkState.unstable;

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    _hideTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final showBanner = _shouldShowBanner;
    return Column(
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: showBanner
              ? _NetworkBanner(
                  state: _state,
                  issue: _service.lastIssue,
                  isRestored: _showRestored,
                  onTap: () => unawaited(_service.checkNow()),
                )
              : const SizedBox.shrink(),
        ),
        Expanded(
          child: MediaQuery.removePadding(
            context: context,
            removeTop: showBanner,
            child: widget.child,
          ),
        ),
      ],
    );
  }
}

class _NetworkBanner extends StatelessWidget {
  const _NetworkBanner({
    required this.state,
    required this.issue,
    required this.isRestored,
    required this.onTap,
  });

  final NetworkState state;
  final NetworkIssue issue;
  final bool isRestored;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final visuals = _resolveVisuals(context);
    return Material(
      color: visuals.color,
      child: InkWell(
        onTap: onTap,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Icon(visuals.icon, color: Colors.white, size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    visuals.message,
                    style: getTextStyle().whiteColor.w600.s13,
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(
                  Icons.refresh_rounded,
                  color: Colors.white70,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _BannerVisuals _resolveVisuals(BuildContext context) {
    if (isRestored) {
      return _BannerVisuals(
        color: AppColors.successGreen,
        icon: Icons.check_circle_outline_rounded,
        message: S.of(context).internetRestoredBanner,
      );
    }

    if (state == NetworkState.unstable) {
      return _BannerVisuals(
        color: AppColors.warningAmber,
        icon: Icons.wifi_protected_setup_rounded,
        message: S.of(context).internetUnstableBanner,
      );
    }

    switch (issue) {
      case NetworkIssue.captivePortal:
        return _BannerVisuals(
          color: AppColors.warningAmber,
          icon: Icons.wifi_lock_rounded,
          message: S.of(context).internetCaptivePortalBanner,
        );
      case NetworkIssue.noInternet:
        return _BannerVisuals(
          color: AppColors.warningAmber,
          icon: Icons.wifi_find_rounded,
          message: S.of(context).internetNoAccessBanner,
        );
      case NetworkIssue.noInterface:
      case NetworkIssue.none:
        return _BannerVisuals(
          color: AppColors.errorRed,
          icon: Icons.wifi_off_rounded,
          message:
              '${S.of(context).noInternetTitle} — ${S.of(context).retryAction}',
        );
    }
  }
}

class _BannerVisuals {
  const _BannerVisuals({
    required this.color,
    required this.icon,
    required this.message,
  });

  final Color color;
  final IconData icon;
  final String message;
}
