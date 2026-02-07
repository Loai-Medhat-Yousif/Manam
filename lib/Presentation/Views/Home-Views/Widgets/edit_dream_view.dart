import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:manam/Controllers/Cubit/Home-Cubit/home_cubit.dart';
import 'package:manam/Repository/Models/dreams_model.dart';

class EditDreamView extends StatelessWidget {
  final Dream dream;
  const EditDreamView({super.key, required this.dream});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: dream.content);
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 20.w,
        right: 20.w,
        top: 10.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          10.verticalSpace,
          Align(
            alignment: Alignment.center,
            child: Container(
              height: 6.h,
              width: 150.w,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25.r),
              ),
            ),
          ),
          10.verticalSpace,
          Text("Edit_Dream_Title".tr(), style: TextStyle(fontSize: 20.sp)),
          10.verticalSpace,
          TextField(
            controller: controller,
            maxLines: 5,
            decoration: InputDecoration(
              hintText: 'Update_Dream_TextField_Hint'.tr(),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
          ),
          10.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(
                  'Dialog_Cancel'.tr(),
                  style: TextStyle(color: Colors.white, fontSize: 20.sp),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.r),
                  ),
                ),
                onPressed: () {
                  final updatedDream = dream.copyWith(
                    content: controller.text.trim(),
                  );
                  context.read<HomeCubit>().editDream(updatedDream);
                  Navigator.pop(context);
                },
                child: Text(
                  'Update_Dream_Button'.tr(),
                  style: TextStyle(fontSize: 20.sp),
                ),
              ),
            ],
          ),
          20.verticalSpace,
        ],
      ),
    );
  }
}
