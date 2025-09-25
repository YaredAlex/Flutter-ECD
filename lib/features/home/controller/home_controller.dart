import 'package:ecd/features/ecd_management/attendance_tracking/view/attendance_list.dart';
import 'package:ecd/features/ecd_management/center_administration/view/center_administration.dart';
import 'package:ecd/features/ecd_management/child_profile/view/child_profile_list.dart';
import 'package:ecd/features/ecd_management/monthly_visit/view/monthly_visit_list.dart';
import 'package:ecd/features/parenting_sessions/facilitators/view/parenting_facilitator_list.dart';
import 'package:ecd/features/parenting_sessions/group_members/view/parenting_member_list.dart';
import 'package:ecd/features/parenting_sessions/parenting_groups/view/parenting_group_list.dart';
import 'package:ecd/features/parenting_sessions/sessions/view/session_list.dart';
import 'package:ecd/features/shg_management/meeting_minute/view/shg_meeting_list.dart';
import 'package:ecd/features/shg_management/member/view/shg_member_list.dart';
import 'package:ecd/features/shg_management/monthly_financial/view/monthly_financial_list.dart';
import 'package:ecd/features/shg_management/shg_administration/view/shg_list.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class HomeController extends GetxController {
  final sections = [
    {
      "title": "ECD Management",
      "description":
          "View and manage ECD centers, children profile, monthly visits and attendances.",
      "items": [
        {
          "icon": Iconsax.shop,
          "title": "Center Administration",
          "onTap": () {
            Get.to(() => CenterAdministration());
          }
        },
        {
          "icon": Iconsax.happyemoji,
          "title": "Child Profile",
          "onTap": () {
            Get.to(() => const ChildProfileList());
          }
        },
        {
          "icon": Iconsax.task_square,
          "title": "Attendance Tracking",
          "onTap": () {
            Get.to(() => AttendancesList());
          }
        },
        {
          "icon": Iconsax.calendar_1,
          "title": "Monthly Visit",
          "onTap": () {
            Get.to(() => MonthlyVisit());
          }
        },
      ]
    },
    {
      "title": "Parenting Sessions",
      "description":
          "View and manage parenting groups, facilitators, group members, sessions and sessions quality.",
      "items": [
        {
          "icon": Iconsax.user,
          "title": "Facilitators",
          "onTap": () {
            Get.to(() => ParentingFacilitator());
          }
        },
        {
          "icon": Iconsax.profile_2user,
          "title": "Parenting Groups",
          "onTap": () {
            Get.to(() => ParentingGroups());
          }
        },
        {
          "icon": Iconsax.people,
          "title": "Group Members",
          "onTap": () {
            Get.to(() => ParentingGroupMember());
          }
        },
        {
          "icon": Iconsax.note_1,
          "title": "Sessions",
          "onTap": () {
            debugPrint("session");
            Get.to(() => SessionList());
          }
        },
      ]
    },
    {
      "title": "SHG Management",
      "description":
          "View and manage SHG groups, members, monthly financial status and meeting minutes.",
      "items": [
        {
          "icon": Iconsax.people,
          "title": "SHG Administration",
          "onTap": () {
            Get.to(() => SHGList());
          }
        },
        {
          "icon": Iconsax.user,
          "title": "Member",
          "onTap": () {
            Get.to(() => SHGMemberList());
          }
        },
        {
          "icon": Iconsax.empty_wallet,
          "title": "Monthly Financial Status",
          "onTap": () {
            Get.to(() => MonthlyFinancialList());
          }
        },
        {
          "icon": Iconsax.clock,
          "title": "Meeting minutes",
          "onTap": () {
            Get.to(() => SHGMeetingList());
          }
        },
      ]
    }
  ].obs;
}
