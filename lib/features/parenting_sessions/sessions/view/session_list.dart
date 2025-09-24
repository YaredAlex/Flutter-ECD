import 'package:ecd/common/layout/list_view_layout.dart';
import 'package:ecd/features/parenting_sessions/sessions/controller/session_list_controller.dart';
import 'package:ecd/features/parenting_sessions/sessions/view/add_session.dart';
import 'package:ecd/features/parenting_sessions/sessions/view/session_list_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SessionList extends StatelessWidget {
  const SessionList({super.key});

  @override
  Widget build(BuildContext context) {
    SessionListController sessionListController =
        Get.put(SessionListController());
    return ListContentLayout(
      title: "Session List",
      tag: "Session Data",
      createBtnText: "Add New Session",
      onSearch: sessionListController.onSearch,
      showFilter: sessionListController.showFilter,
      showSort: sessionListController.showSort,
      onCreateNew: () => Get.to(() => AddSessionRecord()),
      content: Expanded(
        child: RefreshIndicator(
          onRefresh: sessionListController.refresh,
          child: Obx(() {
            if (sessionListController.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: sessionListController.data.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, idx) {
                final session = sessionListController.data[idx];
                // final active = session.status == "Active" ? true : false;
                return SessionListCard(
                  session: session,
                  onDelete: sessionListController.deleteData,
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
