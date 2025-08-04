import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bzhan_app/components/app_bg_view.dart';
import 'package:bzhan_app/utils/color.dart';

class SearchView extends StatelessWidget {
  TextEditingController editingController;
  Function() onSearch;

  SearchView(
      {super.key, required this.editingController, required this.onSearch});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: AppBgView(
            height: 30.w,
            backgroundColor: COLOR.color_E6E6E6,
            radius: 15.w,
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Flex(
              direction: Axis.horizontal,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.search, color: COLOR.color_676C73, size: 16.w),
                8.horizontalSpace,
                Expanded(
                    child: TextField(
                  style: TextStyle(color: COLOR.color_676C73, fontSize: 14.w),
                  controller: editingController,
                  decoration: InputDecoration(
                    isCollapsed: true,
                    hintText: "请输入搜索内容",
                    hintStyle:
                        TextStyle(color: COLOR.color_676C73, fontSize: 14.w),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                ))
              ],
            ),
          ),
        ),
        13.horizontalSpace,
        AppBgView(
          width: 60.w,
          height: 30.w,
          backgroundColor: COLOR.themeSelectedColor,
          radius: 15.w,
          text: '搜索',
          textSize: 15.w,
          textColor: COLOR.white,
          onTap: onSearch,
        ),
        14.horizontalSpace,
      ],
    );
  }
}
