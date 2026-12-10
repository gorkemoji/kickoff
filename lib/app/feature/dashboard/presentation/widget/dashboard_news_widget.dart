import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class DashboardNewsWidget extends StatelessWidget {
  final List<NewsItem> newsList;

  const DashboardNewsWidget({super.key, required this.newsList});

  @override
  Widget build(BuildContext context) {
    if (newsList.isEmpty) return const SizedBox.shrink();

    return SizedBox(height: 170,
      child: ListView.builder(scrollDirection: .horizontal, itemCount: newsList.length,
        padding: .symmetric(horizontal: AppSpacing.md.value),
        itemBuilder: (context, index) {
          final news = newsList[index];
          return Container(width: 260, margin: .symmetric(horizontal: AppSpacing.xs.value),
            decoration: BoxDecoration(color: AppColors.darkGrey, borderRadius: AppBorderRadius.medium.radius),
            child: Column(crossAxisAlignment: .start,
              children: [
                ClipRRect(borderRadius: .vertical(top: AppBorderRadius.medium.circularRadius),
                  child: SizedBox(height: 95, width: .infinity,
                    child: BaseNetworkImage(news.imageUrl, fit: BoxFit.cover),
                  ),
                ),
                Column(mainAxisAlignment: .end, crossAxisAlignment: .start,
                  children: [
                    Text(news.title, style: AppTypography.s12W400, maxLines: 2, overflow: .ellipsis),
                    AppSpacing.xs.vertical,
                    Row(mainAxisAlignment: .spaceBetween,
                      children: [
                        Expanded(
                          child: Text(news.source, maxLines: 1, overflow: .ellipsis,
                            style: AppTypography.s10W400.copyWith(color: AppColors.accent)
                          ),
                        ),
                        AppSpacing.xs.vertical,
                        Flexible(
                          child: Text(news.timeAgo, style: AppTypography.s10W400, maxLines: 1, overflow: .ellipsis),
                        ),
                      ],
                    ),
                  ],
                ).paddingAll(AppSpacing.sm.value),
              ],
            ),
          );
        },
      ),
    );
  }
}
