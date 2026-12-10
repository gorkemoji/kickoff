import 'package:kickoff/app/common/widget/base_shimmer_widget.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:material_ui/material_ui.dart';

class MatchDetailShimmerWidget extends StatelessWidget {
  const MatchDetailShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(physics: const NeverScrollableScrollPhysics(),
      padding: const .all(16), itemCount: 5,
      itemBuilder: (context, index) {
        return const BaseShimmerWidget.rectangular(height: 48, borderRadius: 8).paddingSymmetric(vertical: 6);
      },
    );
  }
}