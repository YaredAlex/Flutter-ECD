import 'package:ecd/utils/parser/field.dart';

mixin TabCreationMixin {
  TabsWithStepTitle getTabsWithStepTitle(List<Field> fields) {
    List<List<Field>> tabs = [];
    List<String> stepTitles = [];
    List<Field> tabSection = [];

    for (int i = 0; i < fields.length + 1; i++) {
      if (i == fields.length) {
        tabs.add(tabSection);
      } else if (fields[i].fieldtype == 'Tab Break') {
        tabs.add([...tabSection]);
        tabSection = [];
        stepTitles.add(fields[i].label);
      } else {
        if (tabSection.isEmpty && fields[i].fieldtype == "Section Break") {
          fields[i].showDivider = false;
        }
        tabSection.add(fields[i]);
      }
    }
    if (tabs.length > stepTitles.length) stepTitles.insert(0, "Detail");

    return TabsWithStepTitle(tabs: [...tabs], stepTitles: [...stepTitles]);
  }
}

class TabsWithStepTitle {
  final List<List<Field>> tabs;
  final List<String> stepTitles;

  TabsWithStepTitle({required this.tabs, required this.stepTitles});
}
