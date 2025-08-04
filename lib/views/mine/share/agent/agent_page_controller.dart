/*
 * @Author: wangdazhuang
 * @Date: 2025-02-17 11:57:19
 * @LastEditTime: 2025-03-06 10:40:54
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /bzhan_app/lib/views/mine/share/agent/agent_page_controller.dart
 */
import 'package:get/get.dart';
import 'package:bzhan_app/http/api/api.dart';
import 'package:bzhan_app/services/user_service.dart';
import 'package:screenshot/screenshot.dart';

class AgentPageController extends GetxController {
  final userService = Get.find<UserService>();
  var inviteCode = ''.obs;
  var url = ''.obs;
  var screenController = ScreenshotController();
  @override
  void onInit() {
    super.onInit();
    inviteCode.value = userService.user.inviteCode ?? "";
    _getSharedLink();
  }

  Future _getSharedLink() async {
    try {
      final result = await Api.getShareLink();
      if (result == null) return;
      url.value = result.url ?? '';
      if (url.value.isEmpty) return '';
    } catch (e) {
      return null;
    }
  }
}
