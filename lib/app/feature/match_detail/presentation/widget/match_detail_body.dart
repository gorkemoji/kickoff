import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/model/base_button_model.dart';
import 'package:kickoff/app/common/widget/base_button.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/mixin/match_detail_mixin.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_header_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/past_matches_shimmer_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/past_matches_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_ratios.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class MatchDetailBody extends StatelessWidget with MatchDetailMixin {
  final MatchItem match;
  final String leagueName;

  const MatchDetailBody({super.key, required this.leagueName, required this.match});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MatchDetailCubit, MatchDetailState>(
      builder: (context, state) {
        final activeMatch = (state is MatchDetailLoaded && state.match != null) ? state.match! : match;
        final isUpcoming = activeMatch.status == MatchStatus.upcoming;
        final showNotificationButton = activeMatch.status != MatchStatus.finished;

        return Stack(
          children: [
            Positioned.fill(child: Image.asset(AppAssets.onboardingImage, fit: BoxFit.cover)),
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black,
                      Colors.black87,
                      Colors.black54,
                      Colors.transparent,
                    ],
                    stops: [0.0, 0.25, 0.75, 1.0],
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: IgnorePointer(
                child: LiquidGlassScrollEdge(
                  edge: LiquidGlassEdge.bottom,
                  height: MediaQueryUtil.getDeviceHeight(context) * AppRatios.mdSm.value,
                ),
              ),
            ),
            Positioned.fill(
              child: SafeArea(
                child: Column(
                  children: [
                    MatchHeaderWidget(match: activeMatch).paddingSymmetric(horizontal: AppSpacing.lg.value),
                    const Spacer(),
                    if (!isUpcoming) ...[
                      if (state is MatchDetailLoading)
                        const PastMatchesShimmerWidget()
                      else if (state is MatchDetailLoaded && state.pastMatches.isNotEmpty)
                        PastMatchesWidget(
                          homeTeam: activeMatch.homeTeam,
                          awayTeam: activeMatch.awayTeam,
                          pastMatches: state.pastMatches,
                        ),
                    ],
                    AppSpacing.md.vertical,
                    Padding(
                      padding: EdgeInsets.all(AppSpacing.lg.value),
                      child: Row(
                        children: [
                          Expanded(
                            child: BaseButton(
                              model: BaseButtonModel(
                                color: AppColors.darkGrey,
                                titleColor: Colors.white,
                                onTap: () => startLiveActivity(context, activeMatch, leagueName),
                                title: context.locale.trackLive,
                                borderRadius: AppBorderRadius.extraLarge.value,
                              ),
                            ),
                          ),
                          if (showNotificationButton) ...[
                            AppSpacing.md.horizontal,
                            Expanded(
                              child: BaseButton(
                                model: BaseButtonModel(
                                  color: AppColors.darkGrey,
                                  titleColor: AppColors.accent,
                                  icon: PhosphorIcons.bellBold,
                                  iconColor: AppColors.accent,
                                  onTap: () => enableNotification(context, activeMatch),
                                  title: context.locale.getNotifications,
                                  borderRadius: AppBorderRadius.extraLarge.value,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
