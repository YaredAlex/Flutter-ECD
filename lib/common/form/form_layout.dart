import 'package:ecd/common/app_bar/app_bar.dart';
import 'package:ecd/common/form/dynamic_form.dart';
import 'package:ecd/common/form/form_layout_controller.dart';
import 'package:ecd/common/form/form_step_tracker.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FormLayout extends StatelessWidget {
  FormLayout(
      {super.key,
      required this.formTitle,
      required this.formContentController});
  final String formTitle;
  final AnyFormController formContentController;

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(
        FormLayoutController(formContentController: formContentController));
    return Scaffold(
      backgroundColor: CColors.backgroudPrimary,
      appBar: CAppBar(
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.light,
        ),
        showLeading: true,
        iconTheme: const IconThemeData(color: Colors.white),
        actionsIconTheme: const IconThemeData(color: Colors.white),
        height: 40,
        backgroundColor: CColors.primary,
        title: formTitle,
        titleTextStyle: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(color: Colors.white),
        actions: [
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.all(8),
            icon: const Icon(
              Iconsax.menu_1,
              size: 24,
            ),
            onPressed: () {
              debugPrint("Opened");
            },
          )
        ],
      ),
      body: Column(
        children: [
          // Tracker
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(color: Colors.white),
            child: Obx(() {
              return StepTracker(
                titles: ctrl.stepTitles,
                currentIndex: ctrl.current.value,
                completed: ctrl.completed,
                onTap: (i) => ctrl.goTo(i),
              );
            }),
          ),

          Obx(() {
            final cur = ctrl.current.value;
            return Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                  'Step ${cur + 1} of ${ctrl.stepTitles.length}: ${ctrl.stepTitles[cur]}'),
            );
          }),

          // PageView with controller
          Expanded(
            child: PageView.builder(
              controller: ctrl.pageController,
              // physics:const NeverScrollableScrollPhysics(),
              itemCount: ctrl.stepTitles.length,
              onPageChanged: (i) => ctrl.current.value = i,
              itemBuilder: (context, index) {
                return SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: DynamicForm(
                      controller: ctrl,
                      fields: formContentController.getField(index),
                      onSubmit: (data) {},
                    ));
              },
            ),
          ),
        ],
      ),
    );
  }
}
