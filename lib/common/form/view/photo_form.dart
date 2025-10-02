import 'dart:io';
import 'package:ecd/common/abstact_base/form_content.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart' hide FormData, MultipartFile;

class PhotoController extends GetxController {
  final selectedFiles = <File>[].obs;
  final initialImages = <Map<String, dynamic>>[].obs;
  RxBool isLoading = false.obs;

  final ImagePicker _picker = ImagePicker();
  PhotoController();

  Future<void> pickImage(ImageSource source) async {
    final XFile? image = await _picker.pickImage(source: source);
    if (image != null) {
      selectedFiles.add(File(image.path));
    }
  }

  void removeFile(int index) {
    selectedFiles.removeAt(index);
  }

  void removeInitial(int index) {
    initialImages.removeAt(index);
  }

  List<FormData> toMultipartFiles(String fieldName, List<File> selectedFiles) {
    return selectedFiles.map((file) {
      return FormData.fromMap({
        fieldName: MultipartFile.fromBytes(
          file.readAsBytesSync(),
          filename: file.path.split('/').last,
        ),
      });
    }).toList();
  }
}

class PhotoForm extends FormValueView {
  final List<Map<String, dynamic>> initialImages;
  final bool showPicker;
  late final PhotoController controller;
  final String fname;
  String path = "http://10.0.2.2:8000";
  PhotoForm({
    required this.fname,
    this.initialImages = const [],
    this.showPicker = true,
  }) {
    controller = Get.put(PhotoController(), tag: fieldName);
    controller.initialImages.assignAll(initialImages);
  }

  @override
  Widget buildView(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showPicker)
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: InkWell(
              onTap: () => _showPicker(context),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Add $fieldName"),
                    const Icon(Icons.add_a_photo),
                  ],
                ),
              ),
            ),
          ),
        const SizedBox(height: 12),
        Obx(() {
          final allItems = [
            ...controller.initialImages
                .map((url) => {"url": url['file_url'], "isLocal": false}),
            ...controller.selectedFiles
                .map((file) => {"file": file, "isLocal": true}),
          ];

          if (allItems.isEmpty) {
            return const Text("No photos selected");
          }

          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 4,
              mainAxisSpacing: 4,
            ),
            itemCount: allItems.length,
            itemBuilder: (context, index) {
              final item = allItems[index];
              return Stack(
                children: [
                  Positioned.fill(
                    child: item["isLocal"] == true
                        ? Image.file(item["file"] as File, fit: BoxFit.cover)
                        : Image.network("$path${item['url']}".toString(),
                            fit: BoxFit.cover),
                  ),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: GestureDetector(
                      onTap: () {
                        if (item["isLocal"] == true) {
                          controller.removeFile(
                              controller.selectedFiles.indexOf(item["file"]));
                        } else {
                          controller.removeInitial(
                              controller.initialImages.indexOf(item["url"]));
                        }
                      },
                      child: Container(
                        color: Colors.black54,
                        child: const Icon(Icons.close, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        }),
      ],
    );
  }

  void _showPicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (bc) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  controller.pickImage(ImageSource.gallery);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_camera),
                title: const Text('Camera'),
                onTap: () {
                  controller.pickImage(ImageSource.camera);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  List<Map<String, dynamic>> getValue() {
    final result = <Map<String, dynamic>>[];

    // Existing images → just send URLs (to keep them in DB)
    result.addAll(controller.initialImages.map((url) => {
          "fieldname": fieldName,
          "type": "url",
          "file": url,
          "is_private": 0,
        }));

    // Newly selected → prepare Multipart files
    final fileFutures = controller.selectedFiles.map((file) {
      final filename = file.path.split('/').last;

      return {
        "fieldname": fieldName,
        "type": "file",
        "file": file,
      };
    }).toList();

    result.addAll(fileFutures);

    return result;
  }

  @override
  void setValue(List<Map<String, dynamic>> val) {
    controller.selectedFiles.clear();
    controller.initialImages.clear();
    for (var item in val) {
      if (item["type"] == "url" && item["file"] is String) {
        controller.initialImages.add(item["file"]);
      } else if (item["type"] == "file" && item["file"] is File) {
        controller.selectedFiles.add(item["file"]);
      }
    }
  }

  @override
  int getLength() {
    return controller.initialImages.length + controller.selectedFiles.length;
  }

  @override
  // TODO: implement fieldName
  String get fieldName => fname;
}
