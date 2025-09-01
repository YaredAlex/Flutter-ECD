import 'package:ecd/common/form/field.dart';
import 'package:ecd/common/form/form_layout_controller.dart';

class CreateCenterController extends AnyFormController {
  final fields = [
    Field(
        fieldtype: 'Data',
        fieldname: 'first_name',
        label: 'First Name',
        reqd: true),
    Field(fieldtype: 'Email', fieldname: 'email', label: 'Email', reqd: true),
    Field(
        fieldtype: 'Select',
        fieldname: 'status',
        label: 'Status',
        options: ['Active', 'Inactive']),
    Field(
        fieldtype: 'Check',
        fieldname: 'subscribe',
        label: 'Subscribe to newsletter'),
  ];
  @override
  String onSubmit() {
    // TODO: implement onSubmit
    throw UnimplementedError();
  }

  @override
  List<List<Map<String, dynamic>>> extractAllFields() {
    // TODO: implement extractAllFields
    throw UnimplementedError();
  }

  @override
  List<String> getStepTitles() {
    return ["Fill the"];
  }

  @override
  List<Field> getField(int index) {
    return fields;
  }
}
