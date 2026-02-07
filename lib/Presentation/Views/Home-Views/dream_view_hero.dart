import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Home-Cubit/home_cubit.dart';
import 'package:manam/Core/Helpers/default_background.dart';
import 'package:manam/Presentation/Views/Home-Views/Widgets/dream_view_hero_main_container.dart';

class DreamViewHero extends StatelessWidget {
  final TextEditingController dreamController;
  final DateTime selectedDate;
  final HomeState state;
  const DreamViewHero({
    super.key,
    required this.dreamController,
    required this.selectedDate,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: DefaultBackground(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            10.verticalSpace,
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: IconButton(
                onPressed: () {
                  if (state.isListening) {
                    context.read<HomeCubit>().stopListening();
                  }
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back, size: 30.r),
              ),
            ),
            10.verticalSpace,
            dreamViewHeroMainWidget(
              context,
              dreamController,
              selectedDate,
              state.isListening,
            ),
            Expanded(
              child: Center(
                child: Image.asset('assets/images/DreamDetails_image.png'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
