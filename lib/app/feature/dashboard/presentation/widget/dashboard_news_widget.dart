import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/feature/dashboard/presentation/util/news_time_formatter_util.dart';
import 'package:kickoff/app/feature/news_detail/presentation/view/news_detail_view.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/util/navigator_util.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class DashboardNewsWidget extends StatelessWidget {
  final List<NewsItem> newsList;

  const DashboardNewsWidget({super.key, required this.newsList});

  @override
  Widget build(BuildContext context) {
    if (newsList.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 185,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: newsList.length,
        clipBehavior: Clip.none,
        itemBuilder: (context, index) {
          final news = newsList[index];
          return Container(
            width: 270,
            margin: EdgeInsets.symmetric(horizontal: AppSpacing.xs.value),
            child: InkWell(
              borderRadius: AppBorderRadius.extraLarge.radius,
              onTap: () => NavigatorUtil.push(context, NewsDetailView(news: news)),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.darkGrey,
                  borderRadius: AppBorderRadius.extraLarge.radius,
                  border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(top: AppBorderRadius.extraLarge.circularRadius),
                      child: SizedBox(
                        height: 100,
                        width: double.infinity,
                        child: BaseNetworkImage(news.imageUrl, fit: BoxFit.cover),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(AppSpacing.sm.value),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            news.title,
                            style: AppTypography.s12W400.copyWith(color: Colors.white, height: 1.2),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          AppSpacing.xs.vertical,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: AppColors.accent.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  news.source,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.s10W400.copyWith(color: AppColors.accent, fontWeight: FontWeight.bold),
                                ),
                              ),
                              Text(
                                NewsTimeFormatterUtil.formatTime(context, news),
                                style: AppTypography.s10W400.copyWith(color: Colors.white38),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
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
    );
  }
}
