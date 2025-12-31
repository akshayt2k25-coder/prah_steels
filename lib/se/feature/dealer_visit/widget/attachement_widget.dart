import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:prabhusteels/core/constants/app_styles.dart';

class AttachmentViewWidget extends StatelessWidget {
  final List<String> imageList;
  final Function? onTap;

  AttachmentViewWidget({
    super.key,
    required this.imageList,
    this.onTap,
  });

  final PageController _pageController = PageController(viewportFraction: 1);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppTexts.fw4fz4("Attachments",
                fontSize: 11.sp,
                color: AppColors.secondary.withOpacity(.7),
                fontWeight: FontWeight.w400),
            if (imageList.isNotEmpty)
              TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.secondaryThem,
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.0.sp),
                  ),
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => FullImageViewPage(
                        images: imageList,
                        initialIndex: 0,
                      ),
                    ),
                  );
                },
                child: Text(
                  "View all",
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
        SizedBox(height: 10.h),
        // SizedBox(
        //   height: 110.h,
        //   child: ListView.builder(
        //     controller: _pageController,
        //     scrollDirection: Axis.horizontal,
        //     itemCount: imageList.length,
        //     itemBuilder: (context, index) => Padding(
        //       padding: EdgeInsets.only(right: 10.0.w),
        //       child: CustomImageCard(
        //         width: MediaQuery.of(context).size.width / 2,
        //         height: 100.h,
        //         onPicTap: () {
        //           if (onTap != null) {
        //             onTap!(index);
        //           }
        //         },
        //         imageUrl: imageList[index],
        //       ),
        //     ),
        //   ),
        // ),
      ],
    );
  }
}

class FullImageViewPage extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const FullImageViewPage({
    super.key,
    required this.images,
    this.initialIndex = 0,
  });

  @override
  State<FullImageViewPage> createState() => _FullImageViewPageState();
}

class _FullImageViewPageState extends State<FullImageViewPage> {
  late PageController _controller;

  @override
  void initState() {
    _controller = PageController(initialPage: widget.initialIndex);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: PageView.builder(
        controller: _controller,
        itemCount: widget.images.length,
        itemBuilder: (context, index) {
          return InteractiveViewer(
            child: Center(
              child: Image.network(
                widget.images[index],
                fit: BoxFit.contain,
              ),
            ),
          );
        },
      ),
    );
  }
}
