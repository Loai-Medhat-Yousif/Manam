import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Ai-Therapy-Cubit/ai_therapy_cubit.dart';
import 'package:manam/Core/Helpers/custom_dialog.dart';

aiViewAppBar(BuildContext context) => Row(
  children: [
    IconButton(
      icon: const Icon(Icons.arrow_back, color: Colors.white),
      onPressed: () => Navigator.pop(context),
    ),
    Spacer(),
    Text(
      textAlign: TextAlign.center,
      'Ai_Dream_Analysis_Title'.tr(),
      style: TextStyle(
        fontSize: 20.sp,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
    Spacer(),
    IconButton(
      onPressed: () {
        CustomDialog.showCustomDialog(
          context,
          'Delete_Chat_Confirmation'.tr(),
          'Delete_Chat_Button'.tr(),
          () {
            context.read<TherapistCubit>().clearConversation();
          },
        );
      },
      icon: const Icon(Icons.delete_forever),
    ),
  ],
);

aiViewInputArea(BuildContext context, TextEditingController controller) =>
    SafeArea(
      child: Container(
        padding: EdgeInsets.all(12.r),
        decoration: const BoxDecoration(color: Color(0xFF0F1026)),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                minLines: 1,
                maxLines: 4,
                enabled: !context.watch<TherapistCubit>().state.aiThinking,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Description_TextField_Hint'.tr(),
                  hintStyle: TextStyle(color: Colors.white70),
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14.r),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            8.horizontalSpace,
            BlocBuilder<TherapistCubit, TherapistState>(
              builder: (context, state) {
                return IconButton(
                  icon: const Icon(Icons.send, color: Colors.white),
                  onPressed: () {
                    final text = controller.text.trim();
                    if (text.isNotEmpty) {
                      context.read<TherapistCubit>().sendMessage(text);
                      controller.clear();
                    }
                  },
                );
              },
            ),
          ],
        ),
      ),
    );

aiViewEmptyState() => Center(
  child: Padding(
    padding: EdgeInsets.all(24.r),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.nights_stay, size: 64.sp, color: Colors.white38),
        16.verticalSpace,
        Text(
          'Empty_State_Title'.tr(),
          style: TextStyle(fontSize: 18.sp, color: Colors.white),
        ),
        8.verticalSpace,
        Text(
          'Empty_State_Description'.tr(),
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 14.sp, color: Colors.white60),
        ),
      ],
    ),
  ),
);
