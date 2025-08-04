import 'package:get/get.dart';
import 'package:bzhan_app/components/base_refresh/base_refresh_simple_controller.dart';
import 'package:bzhan_app/http/api/api.dart';
import 'package:bzhan_app/model/classify/classify_models.dart';
import 'package:bzhan_app/model/tag/tags_model.dart';
import 'package:bzhan_app/utils/utils.dart';

const _useObs = true;

class AllTagsPageController extends BaseRefreshSimpleController<TagsModel> {
  late final ClassifyModel classify;

  @override
  bool get useObs => _useObs;

  @override
  Future<List<TagsModel>?> dataFetcher(int page, {required bool isRefresh}) {
    return Api.fetchVideoTagsByClassify(classifyId: classify.classifyId);
  }

  @override
  bool noMoreChecker(List<TagsModel> resp) => false;

  @override
  void onInit() {
    classify = Utils.asType<ClassifyModel>(Get.arguments?['classify'])!;
    super.onInit();
  }
}
