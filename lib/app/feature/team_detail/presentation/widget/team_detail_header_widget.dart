import 'package:kickoff/core/widget/base_header_widget.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class TeamDetailHeaderWidget extends StatelessWidget {
  final String teamName;
  final String country;
  final String? logoUrl;

  const TeamDetailHeaderWidget({super.key, required this.teamName, required this.country, this.logoUrl});

  @override
  Widget build(BuildContext context) {
    final String fullLogoUrl = logoUrl != null && logoUrl!.trim().isNotEmpty
        ? (logoUrl!.trim().startsWith('http')
            ? logoUrl!.trim()
            : 'https://storage.livescore.com/images/team/high/${logoUrl!.trim()}')
        : '';

    return Row(crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: BaseHeaderWidget(subtitle: country.isNotEmpty ? country : 'Explore',
            title: teamName,
          ),
        ),
        if (fullLogoUrl.isNotEmpty) ...[
          Container(width: 44, height: 44, decoration: const BoxDecoration(shape: .circle),
            child: BaseNetworkImage(fullLogoUrl, width: 44, height: 44, fit: BoxFit.contain,
              errorWidget: const SizedBox.shrink(),
            ),
          ),
        ],
      ],
    );
  }
}