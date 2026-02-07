import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Auth-Cubit/auth_cubit.dart';
import 'package:manam/Controllers/Cubit/Home-Cubit/home_cubit.dart';
import 'package:manam/Core/Helpers/custom_dialog.dart';
import 'package:manam/Core/Helpers/glassed_container.dart';
import 'package:manam/Presentation/Views/Home-Views/Widgets/edit_dream_view.dart';
import 'package:manam/Presentation/Views/Setting-Views/settings_view.dart';
import 'package:manam/Repository/Models/dreams_model.dart';
import 'package:manam/Repository/Services/Auth-Service/auth_service.dart';
import 'package:table_calendar/table_calendar.dart';

Widget topContainerWidget(
  String username,
  String email,
  String profileimage,
  BuildContext context,
) => GlassedContainer(
  body: Row(
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome_Back".tr(),
              style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
            ),
            5.verticalSpace,
            Text(
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              username,
              style: TextStyle(fontSize: 15.sp),
            ),
          ],
        ),
      ),
      5.horizontalSpace,
      CircleAvatar(
        radius: 25.r,
        backgroundImage: CachedNetworkImageProvider(profileimage),
      ),
      5.horizontalSpace,
      IconButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BlocProvider(
                create: (context) => AuthCubit(AuthRepository(AuthService())),
                child: SettingsView(
                  username: username,
                  email: email,
                  profileimage: profileimage,
                ),
              ),
            ),
          );
          if (result == true && context.mounted) {
            context.read<HomeCubit>().loadHome();
          }
        },
        icon: Icon(Icons.settings),
      ),
    ],
  ),
);

Widget calendarWidget(BuildContext context, HomeState state) =>
    GlassedContainer(
      body: TableCalendar(
        locale: context.locale.languageCode,
        calendarFormat: CalendarFormat.week,
        onDaySelected: (selectedDay, focusedDay) {
          context.read<HomeCubit>().setSelectedDate(selectedDay);
        },
        focusedDay: state.selectedDate,
        selectedDayPredicate: (day) {
          return isSameDay(day, state.selectedDate);
        },
        calendarStyle: CalendarStyle(
          dayTextFormatter: (context.locale.languageCode == 'ar')
              ? (date, _) => DateFormat.d('ar').format(date)
              : null,
          todayDecoration: BoxDecoration(
            color: Colors.transparent,
            shape: BoxShape.circle,
          ),
          selectedDecoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            shape: BoxShape.circle,
          ),
        ),
        headerStyle: HeaderStyle(
          formatButtonVisible: false,
          titleCentered: true,
        ),
        daysOfWeekStyle: DaysOfWeekStyle(
          weekdayStyle: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold),
        ),
        firstDay: DateTime.utc(2000, 1, 1),
        lastDay: DateTime.utc(2100, 12, 31),
      ),
    );

Widget dreamsView(
  DateTime selectedDate,
  List<Dream> selectedDreams,
) => GlassedContainer(
  body: Column(
    children: [
      Text(
        '${'Dreams_Days_Label'.tr()} ${selectedDate.toLocal().toString().split(' ')[0]}',
      ),
      10.verticalSpace,
      if (selectedDreams.isEmpty)
        Text('Dreams_List_Empty'.tr())
      else
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: selectedDreams.length,
          itemBuilder: (context, index) {
            final dream = selectedDreams[index];
            return Card(
              color: Colors.transparent,
              child: ListTile(
                minTileHeight: 50.h,
                title: Text(dream.content),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () => CustomDialog.showCustomDialog(
                        context,
                        'Delete_Dream_Confirmation'.tr(),
                        'Delete_Dream_Button'.tr(),
                        () async {
                          await context.read<HomeCubit>().deleteDream(dream);
                        },
                      ),
                      icon: const Icon(Icons.delete_forever),
                    ),
                    IconButton(
                      onPressed: () async {
                        final cubit = context.read<HomeCubit>();
                        await showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (context) => BlocProvider.value(
                            value: cubit,
                            child: EditDreamView(dream: dream),
                          ),
                        );
                      },
                      icon: const Icon(Icons.edit),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
    ],
  ),
);
