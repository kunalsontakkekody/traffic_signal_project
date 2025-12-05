import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/border_styles.dart';

class CommonDropDownFormFieldButton extends StatelessWidget {
  final String? hintText;
  final String? labelText;
  final List<String> itemList;
  final void Function(String?)? onChange;
  final String? selectedItem;

  const CommonDropDownFormFieldButton({
    super.key,
    this.hintText,
    this.labelText,
    required this.itemList,
    this.onChange,
    this.selectedItem,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      isExpanded: false,
      isDense: true,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      value: selectedItem,
      borderRadius: BorderRadius.circular(20.r),
      items: List.generate(itemList.length, (i) {
        return DropdownMenuItem(value: itemList[i], child: Text(itemList[i]));
      }),
      onChanged: onChange,
      style: TextStyle(fontSize: 12.sp, color: Colors.black),

      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        errorBorder: myErrorBorder,
        labelStyle: TextStyle(fontSize: 11.sp, color: Colors.black),
        hintStyle: TextStyle(fontSize: 12.sp, color: Colors.black),
        focusedErrorBorder: myErrorBorder,
        focusedBorder: myNormalBorder,
        enabledBorder: myNormalBorder,
        border: myNormalBorder,
      ),
    );
  }
}
