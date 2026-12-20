import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/extensions/context_extension.dart';
import 'package:m_kemet/src/core/widgets/feedback/app_progress_indicator.dart';
import 'package:material_ui/material_ui.dart';

class OtpTimerResendSection extends StatelessWidget {
  final bool isLoading;
  final int secondsRemaining;
  final VoidCallback onResend;

  const OtpTimerResendSection({
    super.key,
    required this.isLoading,
    required this.secondsRemaining,
    required this.onResend,
  });

  String _formatTimer(int totalSeconds) {
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) => Center(
    child: isLoading
        ? Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: AppProgressIndicator.small(
              size: 22,
              strokeWidth: 2.5,
              color: context.colors.primary,
            ),
          )
        : secondsRemaining > 0
        ? Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 4,
            children: [
              Text(
                S.of(context).resendIn,
                style: context.textTheme.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant),
              ),
              Text(
                _formatTimer(secondsRemaining),
                style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          )
        : Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                S.of(context).didNotReceiveCode,
                style: context.textTheme.bodyMedium?.copyWith(color: context.colors.onSurfaceVariant),
              ),
              TextButton(
                onPressed: onResend,
                child: Text(
                  S.of(context).resendCode,
                  style: context.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
            ],
          ),
  );
}
