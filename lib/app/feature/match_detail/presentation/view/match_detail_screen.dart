import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/mixin/match_detail_mixin.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/live_badge_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_header_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/past_matches_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/play_button.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/core/constant/app_colors.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/util/media_query_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_button.dart';
import 'package:kickoff/core/widget/base_circle_button.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:liquid_glass_easy/liquid_glass_easy.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class MatchDetailScreen extends StatefulWidget {
  final MatchItem match;

  const MatchDetailScreen({super.key, required this.match});

  @override
  State<MatchDetailScreen> createState() => _MatchDetailScreenState();
}

class _MatchDetailScreenState extends State<MatchDetailScreen> with MatchDetailMixin {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MatchDetailCubit>()..loadMatchDetail(widget.match.id),
      child: Builder(
        builder: (context) {
          return BaseScaffold(backgroundColor: Colors.black, withSafeArea: false, extendBodyBehindAppBar: true,
            extendBody: true,
            appBar: BaseAppBar(backgroundColor: Colors.transparent,
              leadingWidth: 72,
              leading: Center(
                child: BaseCircleButton(bgColor: AppColors.darkGrey, onTap: () => Navigator.pop(context),
                  icon: Icons.arrow_back_ios_new_outlined, iconColor: AppColors.textPrimary,
                  size: 48,
                ),
              ).paddingOnly(left: 16),
              titleWidget: widget.match.isLive ? const LiveBadgeWidget() : null,
              actions: [
                Center(
                  child: BaseCircleButton(bgColor: AppColors.darkGrey, onTap: () => openDetailsBottomSheet(context),
                    icon: PhosphorIcons.info, iconColor: AppColors.textPrimary, size: 48,
                  ),
                ),
              ],
              actionsRightPadding: 16,
            ),
            body: Stack(
              children: [
                Positioned.fill(child: Image.asset('assets/images/onboarding.jpeg', fit: BoxFit.cover)),
                Positioned.fill(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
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
                Align(alignment: .bottomCenter,
                  child: IgnorePointer(
                    child: LiquidGlassScrollEdge(edge: .bottom, height: MediaQueryUtil.getDeviceHeight(context) * 0.35),
                  ),
                ),
                Positioned.fill(
                  child: SafeArea(
                    child: Column(
                      children: [
                        MatchHeaderWidget(match: widget.match).paddingSymmetric(horizontal: 16),
                        Expanded(child: Center(child: PlayButton(onPlay: () {}))),
                        BlocBuilder<MatchDetailCubit, MatchDetailState>(
                          builder: (context, state) {
                            if (state is MatchDetailLoaded && state.pastMatches.isNotEmpty) {
                              return PastMatchesWidget(homeTeam: widget.match.homeTeam, awayTeam: widget.match.awayTeam, pastMatches: state.pastMatches);
                            }
                            return const SizedBox.shrink();
                          },
                        ),
                        SizedBox(width: double.infinity,
                          child: BaseButton(color: AppColors.bgDark, titleColor: Colors.white, title: 'Live Notification', borderRadius: 24,
                            onTap: () => startLiveActivity(context)
                          ).paddingAll(16),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}