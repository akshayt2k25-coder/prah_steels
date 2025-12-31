import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';
import 'package:prabhusteels/Se/feature/activity/widget/custom_image_card.dart';
import 'package:prabhusteels/core/utils/gallery_view.dart';

class AttachmentViewWidget extends StatelessWidget {
  final List<String> imageList;
  final Function? onTap;

  AttachmentViewWidget({
    super.key,
    required this.imageList,
    this.onTap,
  });
  final PageController _pageController = PageController(
      viewportFraction: 1,
      keepPage: false // Set this to less than 1.0 to show the next page
      );
  @override
  Widget build(BuildContext context) {
    if (imageList.isEmpty) {
      // No attachments → no space
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        gap,
        AppTexts.fw4fz4("Attachments",
            fontSize: 12.sp,
            color: AppColors.secondary.withOpacity(.7),
            fontWeight: FontWeight.w400),
        gap1,
        SizedBox(
          height: 110.h,
          child: ListView.builder(
            controller: _pageController,
            scrollDirection: Axis.horizontal,
            itemCount: imageList.length,
            itemBuilder: (context, index) => Padding(
              padding: EdgeInsets.only(right: 10.0.w),
              child: CustomImageCard(
                width: MediaQuery.of(context).size.width / 2,
                height: 100.h,
                onPicTap: () {
                  Get.to(() => GalleryPhotoViewWrapper(
                        galleryItems: [
                          GalleryItem(
                            id: "id:1",
                            resource: imageList[index],
                          )
                        ],
                        backgroundDecoration:
                            const BoxDecoration(color: Colors.black),
                        initialIndex: 0,
                        scrollDirection: Axis.horizontal,
                      ));

                  // if (onTap != null) {
                  //   onTap!(index);
                  // }
                },
                imageUrl: imageList[index],
              ),
            ),
          ),
        ),
        gap1,
      ],
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       AppTexts.fw4fz4("Attachments", fontSize: 12.sp),
  //       SizedBox(
  //         height: 15.h,
  //       ),
  //       SizedBox(
  //           height: 110.h,
  //           child: ListView.builder(
  //             controller: _pageController,
  //             scrollDirection: Axis.horizontal,
  //             itemCount: imageList.length,
  //             itemBuilder: (context, index) => Padding(
  //               padding: EdgeInsets.only(right: 10.0.w),
  //               child: Column(
  //                 crossAxisAlignment: CrossAxisAlignment.start,
  //                 children: [
  //                   CustomImageCard(
  //                     width: MediaQuery.of(context).size.width / 2,
  //                     height: 100.h,
  //                     onPicTap: () {
  //                       debugPrint("clicking here");
  //                       if (onTap != null) {
  //                         onTap!(index);
  //                       }
  //                     },
  //                     imageUrl: imageList[index],
  //                   ),
  //                 ],
  //               ),
  //             ),
  //           )),
  //     ],
  //   );
  // }
}
