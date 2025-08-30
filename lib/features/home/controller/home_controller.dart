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
          "onClick": () {}
        },
        {
          "icon": Iconsax.happyemoji,
          "title": "Center Administration",
          "onClick": () {}
        },
        {
          "icon": Iconsax.task_square,
          "title": "Attendance Tracking",
          "onClick": () {}
        },
        {
          "icon": Iconsax.calendar_1,
          "title": "Monthly Visit",
          "onClick": () {}
        },
      ]
    },
    {
      "title": "Parenting Sessions",
      "description":
          "View and manage parenting groups, facilitators, group members, sessions and sessions quality.",
      "items": [
        {"icon": Iconsax.user, "title": "Facilitators", "onClick": () {}},
        {
          "icon": Iconsax.profile_2user,
          "title": "Parenting Groups",
          "onClick": () {}
        },
        {"icon": Iconsax.people, "title": "Group Members", "onClick": () {}},
        {"icon": Iconsax.note_1, "title": "Sessions", "onClick": () {}},
      ]
    },
    {
      "title": "Parenting Sessions",
      "description":
          "View and manage parenting groups, facilitators, group members, sessions and sessions quality.",
      "items": [
        {
          "icon": Iconsax.people,
          "title": "SHG Administration",
          "onClick": () {}
        },
        {"icon": Iconsax.user, "title": "Member", "onClick": () {}},
        {
          "icon": Iconsax.empty_wallet,
          "title": "Monthly Financial Status",
          "onClick": () {}
        },
        {"icon": Iconsax.clock, "title": "Meeting minutes", "onClick": () {}},
      ]
    }
  ].obs;
}
