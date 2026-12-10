import 'package:kickoff/app/common/constant/app_urls.dart';
import 'package:kickoff/app/common/widget/base_header_widget.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class TeamDetailHeaderWidget extends StatelessWidget {
  final String teamName;
  final String country;
  final String? logoUrl;

  const TeamDetailHeaderWidget({super.key, required this.teamName, required this.country, this.logoUrl});

  @override
  Widget build(BuildContext context) {
    final String fullLogoUrl = AppUrls.teamLogoHigh(logoUrl);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: BaseHeaderWidget(
            subtitle: country.isNotEmpty ? country : 'Explore',
            title: teamName,
          ),
        ),
        if (fullLogoUrl.isNotEmpty) ...[
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(shape: BoxShape.circle),
            child: BaseNetworkImage(
              fullLogoUrl,
              width: 44,
              height: 44,
              fit: BoxFit.contain,
              errorWidget: const SizedBox.shrink(),
            ),
          ),
        ],
      ],
    );
  }
}
