import 'package:flutter_boring_avatars/flutter_boring_avatars.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

class ProfileHeaderWidget extends StatelessWidget {
  final String email;

  const ProfileHeaderWidget({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipOval(
          clipBehavior: Clip.antiAlias,
          child: SizedBox(
            width: AppSizes.displayExtraLarge.value,
            height: AppSizes.displayExtraLarge.value,
            child: BoringAvatar(name: email.isNotEmpty ? email : 'User', type: BoringAvatarType.pixel),
          ),
        ),
        AppSpacing.lg.horizontal,
        Expanded(
          child: Text(
            email.isNotEmpty ? email : 'user@example.com',
            style: AppTypography.s16W600,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
