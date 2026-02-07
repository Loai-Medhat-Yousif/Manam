import 'package:avatar_glow/avatar_glow.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Home-Cubit/home_cubit.dart';
import 'package:manam/Core/Helpers/glassed_container.dart';
import 'package:manam/Presentation/Views/Home-Views/dream_view_hero.dart';

Widget dreamViewHeroMainWidget(
  BuildContext context,
  TextEditingController dreamController,
  DateTime selectedDate,
  bool isListening,
) => GlassedContainer(
  body: Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Hero(
        tag: 'dream-hero',
        child: GestureDetector(
          onTap: () async {
            final cubit = context.read<HomeCubit>();
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BlocProvider.value(
                  value: cubit,
                  child: DreamViewHero(
                    dreamController: dreamController,
                    selectedDate: selectedDate,
                    state: cubit.state,
                  ),
                ),
              ),
            );
          },
          child: Material(
            color: Colors.transparent,
            child: TextField(
              controller: dreamController,
              decoration: InputDecoration(
                hintText: 'Dream_TextField_Hint'.tr(),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                suffixIcon: isListening
                    ? Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : null,
              ),
              maxLines: 5,
            ),
          ),
        ),
      ),
      15.verticalSpace,
      Text(
        '${'Selected_Date_Label'.tr()} ${selectedDate.toLocal().toString().split(' ')[0]}',
        style: TextStyle(fontSize: 13.sp),
      ),
      10.verticalSpace,
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AvatarGlow(
            animate: isListening,
            glowColor: Theme.of(context).colorScheme.primary,
            glowRadiusFactor: 0.1.r,
            child: IconButton(
              onPressed: () async {
                if (isListening) {
                  await context.read<HomeCubit>().stopListening();
                } else {
                  context.read<HomeCubit>().startListening((text) {
                    dreamController.text = text;
                  }, dreamController);
                }
              },
              icon: Icon(
                isListening ? Icons.mic : Icons.mic_none,
                color: isListening
                    ? Theme.of(context).colorScheme.primary
                    : null,
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.calendar_month),
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
              );
              if (picked != null) {
                if (!context.mounted) return;
                context.read<HomeCubit>().setSelectedDate(picked);
              }
            },
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              padding: REdgeInsets.symmetric(horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(5.r),
              ),
            ),
            onPressed: () {
              context.read<HomeCubit>().addDream(
                date: selectedDate,
                content: dreamController.text.trim(),
              );
              dreamController.clear();
              Navigator.of(context).pop();
            },
            child: Text('Add_Dream_Button'.tr()),
          ),
        ],
      ),
    ],
  ),
);
