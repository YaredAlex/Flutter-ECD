import 'package:ecd/common/app_bar/app_bar.dart';
import 'package:ecd/common/abstact_base/base_form_controller.dart';
import 'package:ecd/common/layout/controller/form_layout_controller.dart';
import 'package:ecd/common/form/view/dynamic_form.dart';
import 'package:ecd/common/form/view/form_step_tracker.dart';
import 'package:ecd/utils/device/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FormLayoutC extends StatelessWidget {
  FormLayoutC(
      {super.key,
      required this.formTitle,
      required this.formContentController});
  final String formTitle;
  final BaseFormController formContentController;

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
            .headlineSmall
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
              debugPrint("Form layout");
            },
          )
        ],
      ),
      body: Obx(() {
        if (formContentController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        ctrl.initForm();
        return Column(
          children: [
            // Tracker
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(color: Colors.white),
              child: Obx(() {
                return StepTracker(
                  titles: ctrl.stepTitles.value,
                  currentIndex: ctrl.current.value,
                  completed: ctrl.completed,
                  onTap: (i) => ctrl.goTo(i),
                );
              }),
            ),

            // PageView with controller
            Expanded(
              child: PageView.builder(
                controller: ctrl.pageController,
                itemCount: ctrl.stepTitles.length,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (i) => ctrl.current.value = i,
                itemBuilder: (context, index) {
                  debugPrint("page index is $index");
                  return RefreshIndicator(
                    onRefresh: () =>
                        formContentController.formRefresh(ctrl.current),
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: DynamicForm(
                        formKey: ctrl.getFormKey(ctrl.stepTitles[index]),
                        controller: ctrl,
                        fields: formContentController.getField(index),
                        onSubmit: (data) {},
                      ),
                    ),
                  );
                },
              ),
            ),

            // Bottom Action
            if (ctrl.stepTitles.isNotEmpty)
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                decoration: const BoxDecoration(color: Colors.white),
                child: SizedBox(
                  width: double.infinity,
                  child: Obx(() => Actions(
                        isSubmitting: ctrl.isSubmitting.value,
                        ctrl: ctrl,
                        index: ctrl.current.value,
                        isLoading: formContentController.isLoading.value,
                      )),
                ),
              )
          ],
        );
      }),
    );
  }
}

class Actions extends StatelessWidget {
  final int index;
  final FormLayoutController ctrl;
  final bool isSubmitting;
  final bool isLoading;
  const Actions({
    super.key,
    required this.index,
    required this.ctrl,
    required this.isSubmitting,
    required this.isLoading,
  });
  @override
  Widget build(BuildContext context) {
    if (index > 0) {
      return Row(
        children: [
          Expanded(
            child: Row(
              children: [
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton(
                    onPressed: isSubmitting ? null : () => ctrl.movePrev(),
                    style: ElevatedButton.styleFrom(
                        side: const BorderSide(color: CColors.primary)),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Prev",
                          style: TextStyle(color: CColors.primary),
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        Icon(
                          Iconsax.arrow_left,
                          color: CColors.primary,
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            width: 16,
          ),
          Expanded(
            child: ElevatedButton(
              onPressed: isSubmitting
                  ? null
                  : () {
                      index == ctrl.stepTitles.length - 1
                          ? ctrl.onSubmit()
                          : ctrl.moveNext();
                    },
              child: isSubmitting || isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation(Colors.white)),
                    )
                  : Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(index == ctrl.stepTitles.length - 1
                            ? "Submit"
                            : "Next"),
                        const SizedBox(
                          width: 8,
                        ),
                        const Icon(Iconsax.arrow_right_1)
                      ],
                    ),
            ),
          ),
        ],
      );
    }
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            onPressed: () {
              ctrl.moveNext();
            },
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Next"),
                SizedBox(
                  width: 8,
                ),
                Icon(Iconsax.arrow_right_1)
              ],
            ),
          ),
        ),
      ],
    );
  }
}
