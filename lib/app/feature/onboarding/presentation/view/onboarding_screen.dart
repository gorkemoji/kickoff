import 'package:kickoff/app/feature/matches/presentation/view/match_list_screen.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/storage/app_storage.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_button.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  Future<void> _completeOnboarding(BuildContext context) async {
    await AppStorage.setOnboardingCompleted();
    if (!context.mounted) return;
    NavigatorUtil.pushReplacement(context, const MatchListScreen());
  }

  @override
  Widget build(BuildContext context) {
    return BaseScaffold(backgroundColor: AppColors.bgDark, extendBodyBehindAppBar: true,
      appBar: BaseAppBar(backgroundColor: Colors.transparent, leadingWidth: 72,
        leading: Image.asset('assets/images/app_icon.png', fit: BoxFit.contain).paddingOnly(left: 16),
        actions: const [], // dil değiştirme
      ),
      body: Stack(
        children: [
          Positioned.fill(child: Image.asset('assets/images/onboarding.jpeg', fit: BoxFit.cover)),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppColors.bgDark.withValues(alpha: 0.25),
                    AppColors.bgDark.withValues(alpha: 0.75),
                    AppColors.bgDark,
                  ],
                  stops: const [0.0, 0.4, 0.75, 1.0],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Spacer(),
                Text('Canlı Skorlar &\nDetaylı Maç Takibi',
                  style: AppTypography.s32WBold.copyWith(color: Colors.white, height: 1.2),
                ),
                const SizedBox(height: 12),
                Text('Favori takımlarınızın maçlarını ve canlı skorları anlık takip edin, kilit ekranı kartı ile hiçbir golü kaçırmayın ve güncel kalın.',
                  style: AppTypography.s14W400.copyWith(color: AppColors.textPrimary),
                ),
                const SizedBox(height: 32),
                SizedBox(width: double.infinity,
                  child: BaseButton(borderRadius: 24, title: 'Kayıt Olun', color: AppColors.accent, titleColor: AppColors.textSecondary,
                    onTap: () => _completeOnboarding(context),
                    shadowColor: AppColors.accent,
                  ),
                ),
              ],
            ).paddingAll(20),
          ),
        ],
      ),
    );
  }
}