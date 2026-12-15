import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/feature/dashboard/presentation/util/news_time_formatter_util.dart';
import 'package:kickoff/app/feature/news_detail/presentation/mixin/news_detail_mixin.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

class NewsDetailBody extends StatelessWidget with NewsDetailMixin {
  final NewsItem news;

  const NewsDetailBody({super.key, required this.news});

  @override
  Widget build(BuildContext context) {

    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 320,
          child: Stack(
            fit: StackFit.expand,
            children: [
              BaseNetworkImage(news.imageUrl, fit: BoxFit.cover),
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black87,
                      Colors.black38,
                      Colors.transparent,
                      Colors.black,
                    ],
                    stops: [0.0, 0.25, 0.6, 1.0],
                  ),
                ),
              ),
            ],
          ),
        ),

        SingleChildScrollView(
          padding: EdgeInsets.only(
            top: 240,
            left: AppSpacing.lg.value,
            right: AppSpacing.lg.value,
            bottom: AppSpacing.xxl.value,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(news.title, style: AppTypography.s24W800),
              AppSpacing.md.vertical,

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.md.value, vertical: AppSpacing.xs.value),
                      decoration: BoxDecoration(
                        color: AppColors.accent.withValues(alpha: 0.15),
                        borderRadius: AppBorderRadius.large.radius,
                        border: Border.all(color: AppColors.accent.withValues(alpha: 0.3), width: 1),
                      ),
                      child: Text(
                        news.source.toUpperCase(),
                        style: AppTypography.s12W400.copyWith(color: AppColors.accent, fontWeight: FontWeight.bold),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  AppSpacing.md.horizontal,
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(PhosphorIcons.clockBold, size: 14, color: AppColors.textPrimary),
                      AppSpacing.xs.horizontal,
                      Text(
                        NewsTimeFormatterUtil.formatTime(context, news),
                        style: AppTypography.s12W400,
                      ),
                    ],
                  ),
                ],
              ),
              AppSpacing.lg.vertical,
              const Divider(color: Colors.white12),
              AppSpacing.lg.vertical,

              Text(
                '${news.title}\n\n${context.locale.newsDetailBodyContent}',
                style: AppTypography.s14W400.copyWith(color: Colors.white70, height: 1.6),
              ),
            ],
          ),
        ),
      ],
    );
  }
}