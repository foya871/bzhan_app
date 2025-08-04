/*
 * @Author: wangdazhuang
 * @Date: 2025-02-28 21:31:32
 * @LastEditTime: 2025-03-05 20:46:14
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /bzhan_app/lib/views/community/ad/ad_view.dart
 */
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bzhan_app/components/app_bg_view.dart';
import 'package:bzhan_app/components/image_view.dart';
import 'package:bzhan_app/model/advertisements/ad_resp_model.dart';
import 'package:bzhan_app/utils/ad_jump.dart';
import 'package:bzhan_app/utils/color.dart';
import 'package:bzhan_app/utils/enum.dart';
import 'package:bzhan_app/utils/extension.dart';
import 'package:bzhan_app/utils/initAdvertisementInfo.dart';
import 'dart:math';

const _textAdColors = [
  Color(0xffF5114C),
  Color(0xff54AEFF),
  Color(0xff05CD09),
];

buildAdViewCommunity() {
  final ad = initWeightAdvertisementInfo(AdPlaceNameEnum.HORIZONTAL_INSERT);
  if (ad == null) return const SizedBox.shrink();
  return AppBgView(
    width: double.infinity,
    radius: 8.w,
    padding: EdgeInsets.symmetric(horizontal: 8.w),
    child: Stack(
      children: [
        ImageView(
          src: ad.adImage ?? '',
          width: double.infinity,
          fit: BoxFit.fill,
          borderRadius: BorderRadius.circular(8.w),
        ),
        Positioned(
          bottom: 5.w,
          right: 5.w,
          child: AppBgView(
            radius: 3.w,
            backgroundColor: COLOR.black.withOpacity(0.7),
            padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 1.w),
            text: '广告',
            textColor: COLOR.white,
            textSize: 10.w,
          ),
        ),
      ],
    ),
  ).onOpaqueTap(() => kAdjump(ad, ad.adId));
}

buildAdTextViewCommunity() {
  final ad =
      initSequenceAdvertisementInfo(AdPlaceNameEnum.COMMUNITY_WORD_INSERT);
  if (ad.isEmpty) return const SizedBox.shrink();
  return GridView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    padding: EdgeInsets.symmetric(horizontal: 8.w),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 3,
      crossAxisSpacing: 4.w,
      mainAxisSpacing: 4.w,
      childAspectRatio: 3.5,
    ),
    itemCount: ad.length,
    itemBuilder: (context, index) {
      return _buildAdTextItemView(ad[index], index);
    },
  );
}

_buildAdTextItemView(AdvertisementInfos ad, int index) {
  final color = _textAdColors[Random().nextInt(_textAdColors.length)];

  return AppBgView(
    border: Border.all(color: color, width: 1.w),
    height: 18.w,
    text: '${ad.adName}',
    textColor: color,
    onTap: () => kAdjump(ad, ad.adId),
  );
}
