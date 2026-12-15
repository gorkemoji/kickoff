import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:kickoff/app/common/widget/common_form_widget.dart';
import 'package:material_ui/material_ui.dart';

class FormGuideWidget extends StatelessWidget {
  final String teamAbbr;
  final List<String> formList;

  const FormGuideWidget({super.key, required this.teamAbbr, required this.formList});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(teamAbbr, style: AppTypography.fS12W600),
        const SizedBox(height: 3),
        CommonFormWidget(formList: formList)
      ],
    );
  }
}