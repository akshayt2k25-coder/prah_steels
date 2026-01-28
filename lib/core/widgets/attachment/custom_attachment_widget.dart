import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/core/resources/repository.dart';
import 'package:prabhusteels/core/utils/file_picker.dart';
import 'package:prabhusteels/core/utils/gallery_view.dart';
import 'package:prabhusteels/core/widgets/icon_widget.dart';
import 'package:prabhusteels/core/widgets/rectangular_centerIcon.dart';

class CustomAttachmentWidget extends StatelessWidget {
  final Function(List<String>)? onSelect;

  CustomAttachmentWidget({
    super.key,
    this.onSelect,
  });

  final FilePickerHelper filePickerHelper = FilePickerHelper();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.bottomSheet(
          _bottomSheet(Get.context!), // 🔥 use ROOT context
          backgroundColor: Colors.white,
          isScrollControlled: true,
        );
      },
      child: Row(
        children: [
          RectangularCentericon(
            width: 40.w,
            height: 40,
            isIcon: true,
            backgroundColor: AppColors.blue.withOpacity(.1),
            iconColor: AppColors.blue,
            icon: Icons.attach_file_rounded,
            iconSize: 22.sp,
          ),
          SizedBox(
            width: 10.w,
          ),
          AppTexts.fw4fz4("Add attachments", fontWeight: FontWeight.w500),
        ],
      ),
    );
  }

  Widget _bottomSheet(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height / 7.5,
        width: MediaQuery.of(context).size.width,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InkWell(
                  child: iconCreation(
                    icon: Icons.filter,
                    text: "Gallery",
                    color: AppColors.secondaryThem,
                  ),
                  onTap: () async {
                    Get.back();
                    await Future.delayed(const Duration(milliseconds: 300));

                    final response = await filePickerHelper.pickFiles(
                      "image",
                      context,
                      "gallery",
                    );
                    final imageResponse =
                        await Repository().fileUpload(file: response);
                    debugPrint("Response : ${imageResponse.data2.runtimeType}");
                    if (onSelect != null) {
                      if (imageResponse.data1) {
                        onSelect!(imageResponse.data2);
                      }
                    }
                    // Get.back();
                  },
                ),
                SizedBox(
                  width: 20.w,
                ),
                InkWell(
                  onTap: () async {
                    Get.back(); // 🔥 CLOSE UI FIRST
                    await Future.delayed(const Duration(milliseconds: 300));

                    final response = await filePickerHelper.pickFiles(
                      "camera",
                      context,
                      "gallery",
                    );
                    final imageResponse =
                        await Repository().fileUpload(file: response);

                    debugPrint("Response : ${imageResponse.data2.runtimeType}");

                    if (onSelect != null) {
                      if (imageResponse.data1) {
                        onSelect!(imageResponse.data2);
                      }
                    }
                  },
                  child: iconCreation(
                      icon: Icons.photo_camera,
                      text: "Camera",
                      color: AppColors.secondaryThem),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ImageWrap extends StatelessWidget {
  final List<String> images;
  final Function onDelete;

  const ImageWrap({super.key, required this.images, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8.0, // Horizontal space between items
      runSpacing: 8.0, // Vertical space between rows
      children: List.generate(images.length, (index) {
        return ImageItem(
          index: index,
          filePath: images[index],
          onDelete: onDelete,
        );
      }),
    );
  }
}

class ImageItem extends StatelessWidget {
  final int index;
  final String filePath;
  final Function onDelete;

  const ImageItem(
      {super.key,
      required this.index,
      required this.filePath,
      required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        Column(
          children: [
            // Text(
            //   "#${index + 1}", // Display the index (1-based)
            //   style: TextStyle(fontWeight: FontWeight.bold),
            // ),
            gap,
            InkWell(
              onTap: () {
                Get.to(() => GalleryPhotoViewWrapper(
                      galleryItems: [
                        GalleryItem(
                          id: "id:1",
                          resource: filePath,
                        )
                      ],
                      backgroundDecoration:
                          const BoxDecoration(color: Colors.black),
                      initialIndex: 0,
                      scrollDirection: Axis.horizontal,
                    ));
              },
              child: Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8.0), // container border
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6.0), // image corners
                  child: Image.network(
                    filePath,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              // child: Container(
              //   width: 50,
              //   height: 50,
              //   decoration: BoxDecoration(
              //     border: Border.all(color: Colors.grey),
              //     borderRadius: BorderRadius.circular(8.0),
              //   ),
              //   child: Image.network(
              //     filePath,
              //     fit: BoxFit.cover,
              //   ),
              // ),
            ),
          ],
        ),
        Positioned(
          top: -14,
          right: -15,
          child: IconButton(
            onPressed: () => onDelete(index),
            icon: Icon(
              Icons.cancel,
              color: Colors.red,
            ),
            tooltip: "Remove File",
          ),
        ),
      ],
    );
  }
}
