import 'package:ecd/common/layout/detail_layout.dart';
import 'package:ecd/features/ecd_management/child_profile/controller/child_profile_edit.dart';
import 'package:ecd/features/ecd_management/child_profile/model/child_profile.dart';
import 'package:ecd/features/ecd_management/child_profile/view/add_child.dart';
import 'package:ecd/utils/device/device_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class ChildProfileDetail extends StatelessWidget {
  final ChildProfileModel child;
  ChildProfileDetail({required this.child});

  @override
  Widget build(BuildContext context) {
    final details = [
      {
        "Gender": child.sex,
        "Age": child.age ?? "N/A",
        "Date Of Birth": child.dateOfBirth != null
            ? DeviceUtils.dateFormat(child.dateOfBirth!)
            : "N/A",
        "Enrolment Date": child.enrollmentDate != null
            ? DeviceUtils.dateFormat(child.enrollmentDate!)
            : "N/A",
      },
      {
        "Mother's Name": child.motherName ?? "N/A",
        "Mother's Phone Number": child.motherContact ?? "N/A",
        "Mother's Occupation": child.motherOccupation ?? "N/A",
        "Mother's Education": child.motherEducation ?? "N/A",
        "Father's Name": child.fatherName ?? "N/A",
        "Father's Phone Number": child.fatherContact ?? "N/A",
        "Father's Occupation": child.fatherOccupation ?? "N/A",
        "Father's Education": child.fatherEducation ?? "N/A",
        "Father's Age": ""
      },
      {
        "Vaccinated?": child.vaccinationAtBirth,
        "Vaccinated Document": child.attachVaccinationCard,
      },
      {
        "Has Birth Certificate?": child.birthCertificateAvailable,
        "Birth Certificate Document": child.attachBirthCertificate,
      },
      {"Has Special Need?": child.hasSpecialNeeds}
    ];
    final titles = [
      "Child Details",
      "Parents/Guardian Details",
      "Vaccination Status",
      "Birth Certificate",
      "Special Need"
    ];
    return DetailViewLayout(
        titleIcon: Iconsax.emoji_happy,
        title: child.childFullName,
        address: child.getAddress(),
        onDelete: () {},
        onEdit: () {
          Get.to(() => AddChild(
                childEdit: ChildProfileEdit.fromModel(child),
              ));
        },
        content: Column(
          children: [
            ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: details.length,
              separatorBuilder: (_, __) => const SizedBox(
                height: 4,
              ),
              itemBuilder: (_, index) {
                var detail = details[index];
                var lists = <Widget>[];
                lists.add(Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(
                    titles[index],
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ));
                for (var e in detail.entries) {
                  lists.add(DetailCard(label: e.key, data: e.value.toString()));
                  lists.add(const SizedBox(
                    height: 8,
                  ));
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: lists,
                );
              },
            ),
          ],
        ));
  }
}

class DetailCard extends StatelessWidget {
  const DetailCard({
    super.key,
    this.icon,
    required this.label,
    required this.data,
  });
  final IconData? icon;
  final String label;
  final String data;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Container(
          decoration: BoxDecoration(
              color: Colors.white, borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
          child: ListTile(
            // leading: Icon(
            //   icon,
            //   size: 32,
            //   color: CColors.primary,
            // ),
            title: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            subtitle: Text(
              data,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          )),
    );
  }
}
