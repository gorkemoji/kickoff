import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/model/base_circle_button_model.dart';
import 'package:kickoff/app/common/widget/base_back_button.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/feature/match_detail/presentation/widget/liquid_glass_capsule_actions_widget.dart';
import 'package:kickoff/app/feature/news_detail/presentation/mixin/news_detail_mixin.dart';
import 'package:kickoff/app/feature/news_detail/presentation/widget/news_detail_body.dart';
import 'package:kickoff/core/model/base_app_bar_model.dart';
import 'package:kickoff/core/widget/base_app_bar.dart';
import 'package:kickoff/core/widget/base_scaffold.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class NewsDetailView extends StatelessWidget with NewsDetailMixin {
  final NewsItem news;

  const NewsDetailView({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    final hasWebUrl = news.newsUrl != null && news.newsUrl!.trim().isNotEmpty;

    return BaseScaffold(
      extendBodyBehindAppBar: true,
      appBar: BaseAppBar(
        model: BaseAppBarModel(
          leading: const BaseBackButton(),
          actions: [
            if (hasWebUrl)
              LiquidGlassCapsuleActionsWidget(
                onTap1: () => openWebNews(news.newsUrl!),
                icon1: PhosphorIcons.globeBold,
                iconColor1: AppColors.accent,
                onTap2: () => shareNews(news),
                icon2: PhosphorIcons.shareNetworkBold,
                iconColor2: AppColors.textPrimary,
              )
            else
              BaseCircleButton(
                model: BaseCircleButtonModel(
                  icon: PhosphorIcons.shareNetworkBold,
                  onTap: () => shareNews(news),
                ),
              ),
          ],
        ),
      ),
      body: NewsDetailBody(news: news),
    );
  }
}