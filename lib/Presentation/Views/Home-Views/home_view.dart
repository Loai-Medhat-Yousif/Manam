import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Home-Cubit/home_cubit.dart';
import 'package:manam/Core/Helpers/default_background.dart';
import 'package:manam/Presentation/Views/Home-Views/Widgets/main_dream_view_container.dart';
import 'package:manam/Presentation/Views/Home-Views/Widgets/side_home_view_containers.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:table_calendar/table_calendar.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController dreamController = TextEditingController();
    return BlocProvider(
      create: (context) => HomeCubit(Supabase.instance.client)
        ..loadHome()
        ..initializeSpeech()
        ..dailySelectedTimeReset(),
      child: DefaultBackground(
        fab: true,
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state.loading || state.isRequestingPermission) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }
            final selectedDreams = state.dreams
                .where((d) => isSameDay(d.date, state.selectedDate))
                .toList();
            return SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  10.verticalSpace,
                  topContainerWidget(
                    state.user!.username,
                    state.user!.email,
                    state.user!.imageUrl,
                    context,
                  ),
                  mainContainerView(
                    context,
                    state.selectedDate,
                    state.isListening,
                    dreamController,
                  ),
                  calendarWidget(context, state),
                  dreamsView(state.selectedDate, selectedDreams),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
