import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kickoff/app/common/model/base_button_model.dart';
import 'package:kickoff/app/common/widget/base_button.dart';
import 'package:kickoff/app/common/widget/base_email_textfield.dart';
import 'package:kickoff/app/feature/auth/presentation/widget/auth_header_widget.dart';
import 'package:kickoff/app/feature/auth/reset_password/presentation/cubit/reset_password_cubit.dart';
import 'package:kickoff/core/constant/app_border_radius.dart';
import 'package:kickoff/core/constant/app_spacing.dart';
import 'package:kickoff/core/exception/l10n_extension.dart';
import 'package:material_ui/material_ui.dart';

class ResetPasswordBody extends StatelessWidget {
  const ResetPasswordBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ResetPasswordCubit>();

    return Form(
      key: cubit.formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AuthHeaderWidget(
              title: context.locale.forgotPassword,
              description: context.locale.passwordResetSent,
            ),
            AppSpacing.xxl.vertical,
            BaseEmailTextField(
              controller: cubit.emailController,
              labelText: context.locale.email,
              hintText: context.locale.emailHint,
            ),
            AppSpacing.xxl.vertical,
            BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
              builder: (context, state) {
                return SizedBox(
                  width: double.infinity,
                  child: BaseButton(
                    model: BaseButtonModel(
                      borderRadius: AppBorderRadius.extraLarge.value,
                      title: context.locale.send,
                      isLoading: state is ResetPasswordLoading,
                      onTap: () {
                        if (cubit.formKey.currentState?.validate() ?? false) {
                          cubit.sendPasswordReset();
                        }
                      },
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
