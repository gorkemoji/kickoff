import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/widget/base_shimmer_widget.dart';
import 'package:material_ui/material_ui.dart';

class MatchListShimmerWidget extends StatelessWidget {
  const MatchListShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(bottom: 100),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                BaseShimmerWidget.circular(width: 28, height: 28),
                SizedBox(width: 10),
                BaseShimmerWidget.rectangular(width: 140, height: 16, borderRadius: 4),
              ],
            ),
            const SizedBox(height: 12),
            const BaseShimmerWidget.rectangular(height: 64, borderRadius: 12),
            const SizedBox(height: 8),
            const BaseShimmerWidget.rectangular(height: 64, borderRadius: 12),
          ],
        ).paddingSymmetric(horizontal: 16, vertical: 12);
      },
    );
  }
}
