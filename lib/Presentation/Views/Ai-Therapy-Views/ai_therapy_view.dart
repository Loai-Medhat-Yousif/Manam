import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Core/Helpers/default_background.dart';
import 'package:manam/Presentation/Views/Ai-Therapy-Views/Widgets/ai_view_main_widgets.dart';
import 'package:manam/Presentation/Views/Ai-Therapy-Views/Widgets/ai_view_side_widgets.dart';

class AiTherapyView extends StatelessWidget {
  const AiTherapyView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();
    return DefaultBackground(
      body: Column(
        children: [
          20.verticalSpace,
          aiViewAppBar(context),
          aiChatView(),
          aiViewInputArea(context, controller),
        ],
      ),
    );
  }
}
