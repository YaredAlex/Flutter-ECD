import 'package:ecd/common/dialog/confirmation.dart';
import 'package:ecd/common/form/controller/any_form_controller.dart';
import 'package:ecd/utils/mixins/document_loader_mixin.dart';
import 'package:ecd/utils/mixins/field_storage_mixin.dart';
import 'package:ecd/utils/mixins/serializer/field_serializer_mixin.dart';
import 'package:ecd/utils/mixins/tab_creation_mixin.dart';
import 'package:ecd/utils/parser/field.dart';
import 'package:ecd/utils/snackbar/api_error.dart';

mixin FormControllerMixin
    on
        AnyFormController,
        FieldStorageMixin,
        TabCreationMixin,
        FieldSerializerMixin,
        DocumentLoaderMixin {
  List<List<Field>> tabs = [];
  List<String> stepTitles = [];

  Future<void> init(String docType) async {
    isLoading.value = true;
    try {
      if (await hasData()) {
        await initializeForm(docType);
      } else {
        await fetchForm();
        await initializeForm(docType);
      }
    } catch (e) {
      showApiError(e);
    } finally {
      isLoading.value = false;
      isReady.value = true;
    }
  }

  Future<void> fetchForm() async {
    List<Map<String, dynamic>> fields = await fetchDocMetaData();
    await saveForm(fields);
  }

  /// Load a stored form and create tabs + step titles.
  Future<void> initializeForm(String docType) async {
    List<Map<String, dynamic>> jsonData = await loadFormStorage();
    List<Field> fields = fromJsonToList(jsonData);
    TabsWithStepTitle tabsWithStepTitle = getTabsWithStepTitle(fields);
    tabs = tabsWithStepTitle.tabs;
    stepTitles = tabsWithStepTitle.stepTitles;
  }

  @override
  List<Field> getField(int index) => tabs[index];

  @override
  List<String> getStepTitles() => stepTitles;
  @override
  Future<void> formRefresh()async{
   final res = await showConfirmationDialog();
   if(!res) return;
   isLoading.value = true;
   try{
    //fetchForm also saves form
    await fetchForm();
    initializeForm(docType);
   }catch(e){
    isLoading.value = false;
    showApiError(e);
   }finally{
    isLoading.value = false;
   }
  }
}
