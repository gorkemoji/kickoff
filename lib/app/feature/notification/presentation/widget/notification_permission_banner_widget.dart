import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class NotificationPermissionBannerWidget extends StatelessWidget {
  const NotificationPermissionBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const .symmetric(horizontal: 16, vertical: 8),
      padding: const .all(14),
      decoration: BoxDecoration(color: Colors.amber.shade900.withValues(alpha: 0.25),
        borderRadius: .circular(16), border: .all(color: Colors.amber.shade600, width: 1),
      ),
      child: Row(
        children: [
          Icon(PhosphorIcons.warningCircleBold, color: Colors.amber.shade400, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Notification permission required',
                  style: AppTypography.s14W400.copyWith(color: Colors.amber.shade400, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text("Allow notifications permission to get your favorite match's notifications.",
                  style: AppTypography.s12W400,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}