import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Ai-Therapy-Cubit/ai_therapy_cubit.dart';
import 'package:manam/Core/Animations/typing_bubble.dart';
import 'package:manam/Core/Helpers/chat_bubble.dart';
import 'package:manam/Core/Helpers/custom_dialog.dart';
import 'package:manam/Presentation/Views/Ai-Therapy-Views/Widgets/ai_view_side_widgets.dart';

aiChatView() => Expanded(
  child: BlocBuilder<TherapistCubit, TherapistState>(
    builder: (context, state) {
      if (state.messages.isEmpty) {
        return aiViewEmptyState();
      }
      return ListView.builder(
        reverse: true,
        padding: EdgeInsets.all(16.r),
        itemCount: state.aiThinking
            ? state.messages.length + 1
            : state.messages.length,
        itemBuilder: (context, index) {
          if (state.aiThinking && index == 0) {
            return Align(
              alignment: Alignment.centerLeft,
              child: TypingBubble(),
            );
          }
          final messageIndex = state.aiThinking ? index - 1 : index;
          final message = state.messages[messageIndex];
          final isUser = message.role == 'user';

          return GestureDetector(
            onLongPress: () {
              CustomDialog.showCustomDialog(
                context,
                "Delete_Message_Confirmation".tr(),
                "Delete_Message_Button".tr(),
                () => context.read<TherapistCubit>().deleteMessage(message.id),
              );
            },
            child: Align(
              alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
              child: ChatBubble(text: message.message, isUser: isUser),
            ),
          );
        },
      );
    },
  ),
);
