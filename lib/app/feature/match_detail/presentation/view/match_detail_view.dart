import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/model/base_circle_button_model.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/di/service_locator.dart';
import 'package:kickoff/app/feature/match_detail/presentation/cubit/match_detail_cubit.dart';
import 'package:kickoff/app/feature/match_detail/presentation/mixin/match_detail_mixin.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/liquid_glass_capsule_actions_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/live_badge_widget.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/match_detail_body.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_item.dart';
import 'package:kickoff/app/feature/matches/domain/entity/match_status.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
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
                  model: BaseAppBarModel(
                    leading: BaseCircleButton(
                      model: BaseCircleButtonModel(
                        onTap: () => Navigator.pop(context),
                        icon: Icons.arrow_back_ios_new_outlined,
                      ),
                    ),
                    titleWidget: activeMatch.isLive ? const LiveBadgeWidget() : null,
                    actions: [
                      if (!isUpcoming)
                        LiquidGlassCapsuleActionsWidget(
                          onTap1: () => sendTestNotification(context, activeMatch),
                          icon1: PhosphorIcons.bellRingingBold,
                          iconColor1: AppColors.accent,
                          onTap2: () => openDetailsBottomSheet(context),
                          icon2: PhosphorIcons.info,
                          iconColor2: AppColors.textPrimary,
                        )
                      else
                        BaseCircleButton(
                          model: BaseCircleButtonModel(
                            onTap: () => sendTestNotification(context, activeMatch),
                            icon: PhosphorIcons.bellRingingBold,
                            iconColor: AppColors.accent,
                          ),
                        ),
                    ],
                  ),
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
