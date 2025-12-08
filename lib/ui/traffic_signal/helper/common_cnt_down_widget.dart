import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:traffic_light/ui/utils/theme/app_text_styles.dart';

class CommonCntDownWidget extends StatelessWidget {
  final int cnt;

  const CommonCntDownWidget({super.key, required this.cnt});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 3.h, horizontal: 5.w),
      decoration: BoxDecoration(
        color: Colors.black,
        border: Border.all(
          color: Colors.grey,
          style: BorderStyle.solid,
          width: 1.3.w,
        ),
        borderRadius: BorderRadius.circular(10.r),
      ),
      alignment: Alignment.center,
      child: Text(
        cnt.toString(),
        style: AppTextStyles.headerMedium.copyWith(color: Colors.white),
      ),
    );
  }
}
