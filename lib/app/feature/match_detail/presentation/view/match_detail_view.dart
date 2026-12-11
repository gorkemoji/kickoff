import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/mixin/match_detail_mixin.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/live_badge_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_detail_body.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class MatchDetailView extends StatelessWidget with MatchDetailMixin {
  final MatchItem match;
  final String leagueName;

  const MatchDetailView({
    super.key,
    required this.match,
    this.leagueName = 'LEAGUE',
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MatchDetailCubit>()..loadMatchDetail(match.id, initialMatch: match),
      child: Builder(
        builder: (context) {
          return BlocBuilder<MatchDetailCubit, MatchDetailState>(
            builder: (context, state) {
              final activeMatch = (state is MatchDetailLoaded && state.match != null) ? state.match! : match;
              final isUpcoming = activeMatch.status == MatchStatus.upcoming;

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
                      size: AppSizes.displaySmall.value,
                    ),
                  ).paddingOnly(left: AppSpacing.lg.value),
                  titleWidget: activeMatch.isLive ? const LiveBadgeWidget() : null,
                  actions: [
                    Center(
                      child: BaseCircleButton(
                        bgColor: AppColors.darkGrey,
                        onTap: () => sendTestNotification(context, activeMatch),
                        icon: PhosphorIcons.bellRingingBold,
                        iconColor: AppColors.accent,
                        size: AppSizes.displaySmall.value,
                      ),
                    ),
                    if (!isUpcoming) ...[
                      AppSpacing.sm.horizontal,
                      Center(
                        child: BaseCircleButton(
                          bgColor: AppColors.darkGrey,
                          onTap: () => openDetailsBottomSheet(context),
                          icon: PhosphorIcons.info,
                          iconColor: AppColors.textPrimary,
                          size: AppSizes.displaySmall.value,
                        ),
                      ),
                    ],
                  ],
                  actionsRightPadding: AppSpacing.lg.value,
                ),
                body: MatchDetailBody(match: match, leagueName: leagueName),
              );
            },
          );
        },
      ),
    );
  }
}
