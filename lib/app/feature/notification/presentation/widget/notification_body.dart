import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_view.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/app/feature/notification/presentation/cubit/notification_cubit.dart';
import 'package:kickoff/app/feature/notification/presentation/widget/notification_permission_banner_widget.dart';
import 'package:kickoff/app/feature/notification/presentation/widget/notification_shimmer_widget.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_sizes.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class NotificationBody extends StatelessWidget {
  const NotificationBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationCubit, NotificationState>(
      builder: (context, state) {
        if (state is NotificationInitial) return const NotificationShimmerWidget();

        final loadedState = state as NotificationLoaded;
        final isGranted = loadedState.isPermissionGranted;
        final notifications = loadedState.notifications;

        return Column(
          children: [
            if (!isGranted) const NotificationPermissionBannerWidget(),
            Expanded(
              child: notifications.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(PhosphorIcons.bellSlash, size: AppSizes.displayLarge.value, color: AppColors.textPrimary),
                          AppSpacing.md.vertical,
                          Text(context.locale.noNotifications, style: AppTypography.s14W400),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: EdgeInsets.symmetric(vertical: AppSpacing.sm.value),
                      itemCount: notifications.length,
                      itemBuilder: (context, index) {
                        final item = notifications[index];
                        final title = item['title']?.toString() ?? context.locale.notificationTitle;
                        final body = item['body']?.toString() ?? '';
                        final matchId = item['matchId']?.toString() ?? '';

                        return Container(
                          margin: EdgeInsets.only(bottom: AppSpacing.md.value),
                          child: InkWell(
                            borderRadius: AppBorderRadius.extraLarge.radius,
                            onTap: () {
                              if (matchId.isNotEmpty) {
                                final targetMatch = MatchItem(
                                  id: matchId,
                                  status: MatchStatus.upcoming,
                                  statusDescription: 'NS',
                                  homeTeam: const MatchTeam(id: '', name: 'Home'),
                                  awayTeam: const MatchTeam(id: '', name: 'Away'),
                                );
                                NavigatorUtil.push(context, MatchDetailView(match: targetMatch));
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.all(AppSpacing.lg.value),
                              decoration: BoxDecoration(
                                color: AppColors.darkGrey,
                                borderRadius: AppBorderRadius.extraLarge.radius,
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(AppSpacing.xs.value),
                                    decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.15), shape: BoxShape.circle),
                                    child: const Icon(PhosphorIcons.bellRingingBold, color: AppColors.accent, size: 20),
                                  ),
                                  AppSpacing.md.horizontal,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(title, style: AppTypography.s14W400),
                                        if (body.isNotEmpty) ...[
                                          AppSpacing.xs.vertical,
                                          Text(body, style: AppTypography.s12W400),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}
