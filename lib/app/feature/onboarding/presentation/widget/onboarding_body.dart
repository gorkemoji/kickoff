import 'package:kickoff/app/feature/onboarding/presentation/widget/onboarding_title.dart';
import 'package:kickoff/core/constant/app_ratios.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingBody extends StatelessWidget {
  const OnboardingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(begin: .topCenter, end: .bottomCenter,
                colors: [Colors.black87, Colors.black54, Colors.transparent],
                stops: [0.0, 0.5, 1.0],
              ),
            ),
          ),
        ),
        Align(alignment: .bottomCenter,
          child: IgnorePointer(
            child: LiquidGlassScrollEdge(edge: .bottom,
              height: MediaQueryUtil.getDeviceHeight(context) * AppRatios.mdSm.value,
            ),
          ),
        ),
        Positioned.fill(child: OnboardingTitle()),
      ],
    );
  }
}