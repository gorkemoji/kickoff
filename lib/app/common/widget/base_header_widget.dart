import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class BaseHeaderWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const BaseHeaderWidget({super.key, required this.title, this.subtitle = 'Explore'});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(subtitle, style: AppTypography.s24W800),
        Text(title.toUpperCase(), style: AppTypography.fS36W600.copyWith(color: Colors.white), overflow: TextOverflow.ellipsis,),
      ],
    );
  }
}