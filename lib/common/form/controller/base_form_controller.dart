import 'package:ecd/common/form/controller/any_form_controller.dart';
import 'package:ecd/utils/mixins/form_controller_mixin.dart';
import 'package:ecd/utils/mixins/document_loader_mixin.dart';
import 'package:ecd/utils/mixins/field_storage_mixin.dart';
import 'package:ecd/utils/mixins/serializer/field_serializer_mixin.dart';
import 'package:ecd/utils/mixins/tab_creation_mixin.dart';

abstract class BaseFormController extends AnyFormController
    with
        FieldStorageMixin,
        TabCreationMixin,
        FieldSerializerMixin,
        DocumentLoaderMixin,
        FormControllerMixin {}
