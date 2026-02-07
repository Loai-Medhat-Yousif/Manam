import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class GlassedContainer extends StatelessWidget {
  final Widget body;
  const GlassedContainer({super.key, required this.body});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: REdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
      padding: REdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white.withAlpha(30),
        borderRadius: BorderRadius.circular(25.r),
        border: Border.all(color: Colors.white.withAlpha(100), width: 1),
      ),
      child: body,
    );
  }
}
