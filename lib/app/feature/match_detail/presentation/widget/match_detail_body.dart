import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/model/base_button_model.dart';
import 'package:kickoff/app/common/widget/base_button.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/incidents_tab_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/lineups_tab_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_detail_shimmer_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_detail_tab_segment.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_header_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/past_matches_shimmer_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/past_matches_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/statistics_tab_widget.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_ratios.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/widget/base_error_widget.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class MatchDetailBody extends StatelessWidget {
  final MatchItem match;
  final String leagueName;
  final VoidCallback? onTrackLive;
  final VoidCallback? onEnableNotification;

  const MatchDetailBody({
    super.key,
    required this.leagueName,
    required this.match,
    this.onTrackLive,
    this.onEnableNotification,
  });

  @override
  Widget build(BuildContext context) {
    final double deviceHeight = MediaQueryUtil.getDeviceHeight(context);

    return BlocBuilder<MatchDetailCubit, MatchDetailState>(
      builder: (context, state) {
        final activeMatch = (state is MatchDetailLoaded && state.match != null) ? state.match! : match;
        final isUpcoming = activeMatch.status == MatchStatus.upcoming;
        final isPostponed = activeMatch.status == MatchStatus.postponed;
        final showTrackLiveButton = activeMatch.status == MatchStatus.live || activeMatch.status == MatchStatus.finished;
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
                  height: deviceHeight * AppRatios.mdSm.value,
                ),
              ),
            ),
            Positioned.fill(
              child: SafeArea(
                child: Column(
                  children: [
                    // 1. Üst Skor Kartı
                    MatchHeaderWidget(match: activeMatch).paddingSymmetric(horizontal: AppSpacing.lg.value),
                    AppSpacing.sm.vertical,

                    // 2. Orta Boş Alana Yayılmış Yüksek Şeffaflıklı Likit Cam Kart (Olaylar, Kadrolar, İstatistikler)
                    if (!isUpcoming && !isPostponed)
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: AppSpacing.lg.value),
                          decoration: BoxDecoration(
                            color: AppColors.darkGrey.withValues(alpha: 0.30),
                            borderRadius: AppBorderRadius.extraLarge.radius,
                            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                          ),
                          child: LiquidGlassLens(
                            style: LiquidGlassStyle(
                              blur: 10,
                              color: AppColors.darkGrey.withValues(alpha: 0.25),
                              shape: LiquidGlassShape.roundedRectangle(
                                cornerRadius: AppBorderRadius.extraLarge.value,
                              ),
                            ),
                            child: Column(
                              children: [
                                const MatchDetailTabSegment(),
                                AppSpacing.xs.vertical,
                                Expanded(
                                  child: switch (state) {
                                    MatchDetailLoading() => const MatchDetailShimmerWidget(),
                                    MatchDetailError(:final message) => BaseErrorWidget(error: message, color: AppColors.textPrimary),
                                    MatchDetailLoaded(:final incidents, :final lineups, :final statistics, :final selectedTabIndex) => switch (selectedTabIndex) {
                                        1 => LineupsTabWidget(lineups: lineups),
                                        2 => StatisticsTabWidget(statistics: statistics),
                                        _ => IncidentsTabWidget(incidents: incidents),
                                      },
                                    _ => const SizedBox.shrink(),
                                  },
                                ),
                              ],
                            ).paddingAll(AppSpacing.sm.value),
                          ),
                        ),
                      )
                    else
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: AppSpacing.lg.value),
                          decoration: BoxDecoration(
                            color: AppColors.darkGrey.withValues(alpha: 0.30),
                            borderRadius: AppBorderRadius.extraLarge.radius,
                            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                          ),
                          child: LiquidGlassLens(
                            style: LiquidGlassStyle(
                              blur: 10,
                              color: AppColors.darkGrey.withValues(alpha: 0.25),
                              shape: LiquidGlassShape.roundedRectangle(
                                cornerRadius: AppBorderRadius.extraLarge.value,
                              ),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    isPostponed ? PhosphorIcons.calendarXBold : PhosphorIcons.clockBold,
                                    size: 40,
                                    color: AppColors.accent,
                                  ),
                                  AppSpacing.sm.vertical,
                                  Text(
                                    isPostponed
                                        ? context.locale.matchPostponedOrCanceled
                                        : context.locale.matchNotStartedYet,
                                    style: AppTypography.s14W400.copyWith(color: Colors.white70),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ).paddingAll(24),
                            ),
                          ),
                        ),
                      ),

                    AppSpacing.sm.vertical,

                    // 3. Geçmiş Maçlar (H2H) Bölümü (Alt Butonun Tam Üstünde)
                    if (state is MatchDetailLoading)
                      const PastMatchesShimmerWidget()
                    else if (state is MatchDetailLoaded)
                      PastMatchesWidget(
                        homeTeam: activeMatch.homeTeam,
                        awayTeam: activeMatch.awayTeam,
                        pastMatches: state.pastMatches,
                      ),

                    // 4. Alt Butonlar (Live Activity / Bildirim)
                    if (showTrackLiveButton || showNotificationButton)
                      Row(
                        children: [
                          if (showTrackLiveButton)
                            Expanded(
                              child: BaseButton(
                                model: BaseButtonModel(
                                  color: AppColors.darkGrey,
                                  titleColor: Colors.white,
                                  onTap: onTrackLive ?? () {},
                                  title: context.locale.trackLive,
                                  borderRadius: AppBorderRadius.extraLarge.value,
                                ),
                              ),
                            ),
                          if (showTrackLiveButton && showNotificationButton) AppSpacing.md.horizontal,
                          if (showNotificationButton)
                            Expanded(
                              child: BaseButton(
                                model: BaseButtonModel(
                                  color: AppColors.darkGrey,
                                  titleColor: AppColors.accent,
                                  icon: PhosphorIcons.bellBold,
                                  iconColor: AppColors.accent,
                                  onTap: onEnableNotification ?? () {},
                                  title: context.locale.getNotifications,
                                  borderRadius: AppBorderRadius.extraLarge.value,
                                ),
                              ),
                            ),
                        ],
                      ).paddingAll(AppSpacing.lg.value),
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
