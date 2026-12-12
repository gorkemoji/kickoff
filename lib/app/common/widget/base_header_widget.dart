import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class BaseHeaderWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const BaseHeaderWidget({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        title != '' ? Text(title, style: AppTypography.s24W800) : const SizedBox.shrink(),
        Text(subtitle.toUpperCase(), style: AppTypography.fS36W600.copyWith(color: Colors.white), overflow: TextOverflow.ellipsis,),
      ],
    );
  }
}