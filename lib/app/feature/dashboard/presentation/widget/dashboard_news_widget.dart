import 'package:kickoff/app/feature/dashboard/domain/entity/news_item.dart';
import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/core/extension/padding_extension.dart';
import 'package:kickoff/core/widget/base_network_image.dart';
import 'package:material_ui/material_ui.dart';

class DashboardNewsWidget extends StatelessWidget {
  final List<NewsItem> newsList;

  const DashboardNewsWidget({super.key, required this.newsList});

  @override
  Widget build(BuildContext context) {
    if (newsList.isEmpty) return const SizedBox.shrink();

    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Latest News', style: AppTypography.s16W600.copyWith(color: AppColors.accent)).paddingSymmetric(horizontal: 16),
        const SizedBox(height: 10),
        SizedBox(height: 170,
          child: ListView.builder(scrollDirection: Axis.horizontal,
            padding: const .symmetric(horizontal: 12), itemCount: newsList.length,
            itemBuilder: (context, index) {
              final news = newsList[index];
              return Container(width: 260, margin: const .symmetric(horizontal: 4),
                decoration: BoxDecoration(color: AppColors.darkGrey, borderRadius: .circular(16)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(borderRadius: const .vertical(top: .circular(16)),
                      child: SizedBox(height: 95, width: double.infinity,
                        child: BaseNetworkImage(news.imageUrl, fit: BoxFit.cover),
                      ),
                    ),
                    Column(crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(news.title, style: AppTypography.s12W400,
                          maxLines: 2, overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(news.source,
                                style: AppTypography.s10W400.copyWith(color: AppColors.accent),
                                maxLines: 1, overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(news.timeAgo, style: AppTypography.s10W400, maxLines: 1, overflow: TextOverflow.ellipsis),
                            ),
                          ],
                        ),
                      ],
                    ).paddingAll(10),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}