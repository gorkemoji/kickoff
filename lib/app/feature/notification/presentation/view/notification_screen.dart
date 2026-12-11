import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/match_detail/presentation/view/match_detail_screen.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_team.dart';
import 'package:kickoff/app/feature/notification/presentation/cubit/notification_cubit.dart';
import 'package:kickoff/app/feature/notification/presentation/widget/notification_permission_banner_widget.dart';
import 'package:kickoff/app/feature/notification/presentation/widget/notification_shimmer_widget.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/service/notification_service.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => NotificationCubit(sl<NotificationService>()),
      child: Builder(
        builder: (context) {
          return BaseScaffold(
            backgroundColor: AppColors.bgDark,
            withSafeArea: true,
            appBar: BaseAppBar(
              backgroundColor: Colors.transparent,
              leading: BaseCircleButton(
                bgColor: AppColors.darkGrey,
                onTap: () => Navigator.pop(context),
                icon: Icons.arrow_back_ios_new_outlined,
                iconColor: AppColors.textPrimary,
              ).paddingOnly(left: 16),
            ),
            body: BlocBuilder<NotificationCubit, NotificationState>(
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
                                  const Icon(PhosphorIcons.bellSlash, size: 48, color: AppColors.textPrimary),
                                  const SizedBox(height: 12),
                                  Text(context.locale.noNotifications, style: AppTypography.s14W400),
                                ],
                              ),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              itemCount: notifications.length,
                              itemBuilder: (context, index) {
                                final item = notifications[index];
                                final title = item['title']?.toString() ?? context.locale.notificationTitle;
                                final body = item['body']?.toString() ?? '';
                                final matchId = item['matchId']?.toString() ?? '';

                                return Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  child: InkWell(
                                    borderRadius: BorderRadius.circular(16),
                                    onTap: () {
                                      if (matchId.isNotEmpty) {
                                        final targetMatch = MatchItem(
                                          id: matchId,
                                          status: MatchStatus.upcoming,
                                          statusDescription: 'NS',
                                          homeTeam: const MatchTeam(id: '', name: 'Home'),
                                          awayTeam: const MatchTeam(id: '', name: 'Away'),
                                        );
                                        NavigatorUtil.push(context, MatchDetailScreen(match: targetMatch));
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(16),
                                      decoration: BoxDecoration(
                                        color: AppColors.darkGrey,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(color: AppColors.accent.withValues(alpha: 0.15), shape: BoxShape.circle),
                                            child: const Icon(PhosphorIcons.bellRingingBold, color: AppColors.accent, size: 20),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text(title, style: AppTypography.s14W400),
                                                if (body.isNotEmpty) ...[
                                                  const SizedBox(height: 4),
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
            ),
          );
        },
      ),
    );
  }
}
