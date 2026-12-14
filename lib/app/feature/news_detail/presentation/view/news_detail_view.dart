import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/widget/base_back_button.dart';
import 'package:kickoff/app/common/widget/base_circle_button.dart';
import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/feature/news_detail/presentation/mixin/news_detail_mixin.dart';
import 'package:kickoff/app/feature/news_detail/presentation/widget/news_detail_body.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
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
        leading: const BaseBackButton(),
        actions: [
          if (hasWebUrl) ...[
            BaseCircleButton(
              icon: PhosphorIcons.globeBold,
              iconColor: AppColors.accent,
              onTap: () => openWebNews(news.newsUrl!),
            ),
            AppSpacing.sm.horizontal,
          ],
          BaseCircleButton(
            icon: PhosphorIcons.shareNetworkBold,
            onTap: () => shareNews(news),
          ),
        ],
      ),
      body: NewsDetailBody(news: news),
    );
  }
}