import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/widget/base_button.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/mixin/match_detail_mixin.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/live_badge_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_header_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/past_matches_shimmer_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/past_matches_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/play_button.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/core/constant/app_assets.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class MatchDetailScreen extends StatefulWidget {
  final MatchItem match;
  final String leagueName;

  const MatchDetailScreen({super.key, required this.match, this.leagueName = 'LEAGUE'});

  @override
  State<MatchDetailScreen> createState() => _MatchDetailScreenState();
}

class _MatchDetailScreenState extends State<MatchDetailScreen> with MatchDetailMixin {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MatchDetailCubit>()..loadMatchDetail(widget.match.id, initialMatch: widget.match),
      child: Builder(
        builder: (context) {
          return BlocBuilder<MatchDetailCubit, MatchDetailState>(
            builder: (context, state) {
              final activeMatch = (state is MatchDetailLoaded && state.match != null) ? state.match! : widget.match;
              final showNotificationButton = activeMatch.status != MatchStatus.finished;

              return BaseScaffold(
                backgroundColor: Colors.black,
                withSafeArea: false,
                extendBodyBehindAppBar: true,
                extendBody: true,
                appBar: BaseAppBar(
                  backgroundColor: Colors.transparent,
                  leading: Center(
                    child: BaseCircleButton(
                      bgColor: AppColors.darkGrey,
                      onTap: () => Navigator.pop(context),
                      icon: Icons.arrow_back_ios_new_outlined,
                      iconColor: AppColors.textPrimary,
                      size: 40,
                    ),
                  ).paddingOnly(left: 16),
                  titleWidget: activeMatch.isLive ? const LiveBadgeWidget() : null,
                  actions: [
                    Center(
                      child: BaseCircleButton(
                        bgColor: AppColors.darkGrey,
                        onTap: () => sendTestNotification(context),
                        icon: PhosphorIcons.bellRingingBold,
                        iconColor: AppColors.accent,
                        size: 40,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Center(
                      child: BaseCircleButton(
                        bgColor: AppColors.darkGrey,
                        onTap: () => openDetailsBottomSheet(context),
                        icon: PhosphorIcons.info,
                        iconColor: AppColors.textPrimary,
                        size: 40,
                      ),
                    ),
                  ],
                  actionsRightPadding: 16,
                ),
                body: Stack(
                  children: [
                    Positioned.fill(child: Image.asset(AppAssets.onboardingImage, fit: BoxFit.cover)),
                    Positioned.fill(
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: .topCenter,
                            end: .bottomCenter,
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
                      alignment: .bottomCenter,
                      child: IgnorePointer(
                        child: LiquidGlassScrollEdge(edge: .bottom, height: MediaQueryUtil.getDeviceHeight(context) * 0.35),
                      ),
                    ),
                    Positioned.fill(
                      child: SafeArea(
                        child: Column(
                          children: [
                            MatchHeaderWidget(match: activeMatch).paddingSymmetric(horizontal: 16),
                            Expanded(child: Center(child: PlayButton(onPlay: () {}))),
                            if (state is MatchDetailLoading)
                              const PastMatchesShimmerWidget()
                            else if (state is MatchDetailLoaded && state.pastMatches.isNotEmpty)
                              PastMatchesWidget(homeTeam: activeMatch.homeTeam, awayTeam: activeMatch.awayTeam, pastMatches: state.pastMatches),
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: BaseButton(
                                      color: AppColors.darkGrey,
                                      titleColor: Colors.white,
                                      onTap: () => startLiveActivity(context),
                                      title: context.locale.trackLive,
                                      borderRadius: 24,
                                    ),
                                  ),
                                  if (showNotificationButton) ...[
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: BaseButton(
                                        color: AppColors.darkGrey,
                                        titleColor: AppColors.accent,
                                        icon: PhosphorIcons.bellBold,
                                        iconColor: AppColors.accent,
                                        onTap: () => enableNotification(context),
                                        title: context.locale.getNotifications,
                                        borderRadius: 24,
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
                ),
              );
            },
          );
        },
      ),
    );
  }
}
