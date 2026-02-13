import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart';

class FilePickerHelper {
  final ImagePicker _picker = ImagePicker();

  /// MAIN ENTRY
  Future<List<String>> pickFiles(
    String filetype,
    BuildContext context,
    String? source,
  ) async {
    switch (filetype) {
      case 'camera':
        return await _pickFromCamera();
      case 'image':
        return await _pickFromGallery();
      default:
        return [];
    }
  }

  /// =======================
  /// CAMERA (SAFE & ALLOWED)
  /// =======================
  Future<List<String>> _pickFromCamera() async {
    List<String> paths = [];

    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 70, // MIUI / Poco safe
        preferredCameraDevice: CameraDevice.rear,
      );

      if (pickedFile == null) return paths;

      File original = File(pickedFile.path);
      File compressed = await _compressImage(original);

      paths.add(compressed.path);
    } catch (e) {
      debugPrint("Camera pick error: $e");
    }

    return paths;
  }

  /// ================================
  /// GALLERY (ANDROID PHOTO PICKER)
  /// ================================
  /// ✔ NO STORAGE PERMISSION
  /// ✔ GOOGLE PLAY APPROVED
  Future<List<String>> _pickFromGallery() async {
    List<String> filePaths = [];

    try {
      final List<XFile> images = await _picker.pickMultiImage(
        imageQuality: 70,
      );

      for (final XFile xfile in images) {
        File original = File(xfile.path);
        File compressed = await _compressImage(original);
        filePaths.add(compressed.path);
      }
    } catch (e) {
      debugPrint("Gallery pick error: $e");
    }

    return filePaths;
  }

  /// =======================
  /// IMAGE COMPRESSION
  /// =======================
  Future<File> _compressImage(File file) async {
    try {
      final tempDir = await getTemporaryDirectory();
      final targetPath =
          "${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}.jpg";

      final XFile? compressedXFile =
          await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        targetPath,
        quality: 70,
        format: CompressFormat.jpeg,
      );

      if (compressedXFile == null) return file;

      return File(compressedXFile.path);
    } catch (e) {
      debugPrint("Compression error: $e");
      return file;
    }
  }
}


// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:file_picker/file_picker.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:flutter_image_compress/flutter_image_compress.dart';

// class FilePickerHelper {
//   final picker = ImagePicker();
//   late File _imageFile;
//   FilePickerResult? result;

//   Future<List<String>> pickFiles(
//       String filetype, BuildContext context, String? source,
//       {Function(dynamic)? onDone, String? groupId}) async {
//     switch (filetype) {
//       case 'camera':
//          List<String> data = await _handleImageSelection(context
//             );
//         return data;
//       case 'image':
//         List<String> file = await _handleMultipleFileSelection(context);
//         return file;
//       default:
//         debugPrint('Unsupported file type');
//     }
//     return [];
//   }

//   bool _isVideo(File file) {
//     final String filePath = file.path;
//     return filePath.endsWith('.mp4') ||
//         filePath.endsWith('.avi') ||
//         filePath.endsWith('.mov');
//   }

//  Future<List<String>> _handleImageSelection(BuildContext context) async {
//   List<String> paths = [];

//   // Pick image from camera
//   final XFile? pickedFile =
//       await ImagePicker().pickImage(source: ImageSource.camera);

//   if (pickedFile == null) {
//     return paths; // return empty list
//   }

//   File imageFile = File(pickedFile.path);

//   // If it's a video, ignore
//   if (_isVideo(imageFile)) {
//     return paths;
//   }

//   // Compress the image
//   final compressedImage = await compressFile(imageFile);

//   // Add compressed image path to the list
//   paths.add(compressedImage.path);

//   return paths;
// }


//   Future<List<String>> _handleMultipleFileSelection(
//       BuildContext context) async {
//     final result = await FilePicker.platform.pickFiles(
//       allowMultiple: true,
//       allowCompression: true,
//       type: FileType.custom,
//       allowedExtensions: [
//         'jpg',
//         'jpeg',
//         'png',
//         'gif'
//       ], // Specify allowed image extensions
//     );

//     if (result == null) {
//       // User canceled the file picking
//       return [];
//     }

//     List<String> filePaths = [];

//     for (PlatformFile file in result.files) {
//       //  if (_isFileSizeWithinLimitFromSize(file.size, maxSizeInMB: 5)) {
//       debugPrint('File path: ${file.path}');
//       debugPrint('File size: ${file.size}');
//       filePaths.add(file.path ?? "");
//       //  } else {
//       //    _showSizeExceedDialog(context);
//       //  }
//     }

//     return filePaths;
//   }

//   Future<XFile> compressFile(File file) async {
//     final filePath = file.absolute.path;
//     // Create output file path
//     // eg:- "Volume/VM/abcd_out.jpeg"
//     final lastIndex = filePath.lastIndexOf(RegExp(r'.jp'));
//     final splitted = filePath.substring(0, (lastIndex));
//     final outPath = "${splitted}_out${filePath.substring(lastIndex)}";
//     var result = await FlutterImageCompress.compressAndGetFile(
//       file.absolute.path,
//       outPath,
//       quality: 15,
//     );
//     debugPrint("${file.lengthSync()}");
//     debugPrint("${result!.length()}");
//     return result;
//   }

  // Future<bool> _isFileSizeWithinLimit(XFile results, {int sized = 1024}) async {
  //   final fileSizeInBytes = await results.length();
  //   final fileSizeInKB = fileSizeInBytes / sized;
  //   final fileSizeInMB = fileSizeInKB / sized;
  //   debugPrint('File size: $fileSizeInKB KB ($fileSizeInMB MB)');
  //   int maxSizeBytes = 10 * 1024 * 1024;
  //   debugPrint("File size: $maxSizeBytes");

  //   return fileSizeInMB <= maxSizeBytes;
  // }

  // bool _isFileSizeWithinLimitFromSize(int sizeInBytes,
  //     {required int maxSizeInMB}) {
  //   final fileSizeInMB = sizeInBytes / (1024 * 1024);
  //   return fileSizeInMB <= maxSizeInMB;
  // }

  // void _showImagePreviewDialog(BuildContext context, String? source,
  //     File imageFile, Function(dynamic)? onDone,
  //     {String? groupId}) {
  //   InputBorder? borderStyle() {
  //     return OutlineInputBorder(
  //         borderRadius: BorderRadius.circular(15),
  //         borderSide: BorderSide(color: AppColors.transparent.withOpacity(.5)));
  //   }

  //   showModalBottomSheet(
  //     barrierColor: Color.fromARGB(255, 238, 230, 230),
  //     isScrollControlled: true,
  //     context: context,
  //     builder: (BuildContext context) {
  //       return Builder(builder: (context) {
  //         return Material(
  //           // This ensures the material context is available
  //           color: Colors.transparent,
  //           child: Container(
  //             padding: EdgeInsets.only(
  //               bottom:
  //                   MediaQuery.of(context).viewInsets.bottom, // Add this line
  //             ),
  //             color: Colors.black,
  //             height: MediaQuery.of(context).size.height,
  //             width: MediaQuery.of(context).size.width,
  //             child: Column(
  //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //               children: [
  //                 Padding(
  //                   padding: const EdgeInsets.only(top: 30),
  //                   child: Row(
  //                     mainAxisAlignment: MainAxisAlignment.end,
  //                     children: [
  //                       IconButton(
  //                           onPressed: () {
  //                             Navigator.pop(context);
  //                           },
  //                           icon: Icon(
  //                             Icons.close,
  //                             color: Colors.white,
  //                             size: 25.sp,
  //                           )),
  //                     ],
  //                   ),
  //                 ),
  //                 Center(
  //                   child: _isVideo(imageFile) // Check if it's a video
  //                       ? VideoPlayerWidget(file: imageFile)
  //                       : SizedBox(
  //                           height: MediaQuery.of(context).size.height / 1.6,
  //                           child: Center(
  //                               child: Image.file(
  //                             imageFile,
  //                             width: MediaQuery.of(context).size.width,
  //                             height: 500.h,
  //                             fit: BoxFit.fitHeight,
  //                           ))),
  //                 ),
  //                 Column(
  //                   mainAxisAlignment: MainAxisAlignment.end,
  //                   children: [
  //                     // Padding(
  //                     //   padding:
  //                     //       EdgeInsets.symmetric(horizontal: marginWidth),
  //                     //   child: TextFormField(
  //                     //       decoration: InputDecoration(
  //                     //           fillColor: AppColors.white,
  //                     //           hintText: "Add a caption.....",
  //                     //           hintStyle: GoogleFonts.poppins(
  //                     //               color: AppColors.black,
  //                     //               fontWeight: FontWeight.w400),
  //                     //           filled: true,
  //                     //           contentPadding: const EdgeInsets.symmetric(
  //                     //               vertical: 10, horizontal: 4),
  //                     //           border: borderStyle(),
  //                     //           errorBorder: borderStyle(),
  //                     //           focusedBorder: borderStyle(),
  //                     //           enabledBorder: borderStyle(),
  //                     //           disabledBorder: borderStyle())),
  //                     // ),
  //                     SizedBox(
  //                       height: 20.h,
  //                     ),
  //                     Padding(
  //                       padding: const EdgeInsets.only(bottom: 20),
  //                       child: ListTile(
  //                         focusColor: Colors.red,
  //                         title: Text("Akshay",
  //                             style: GoogleFonts.poppins(
  //                               color: AppColors.white,
  //                             )),
  //                         trailing: CircleAvatar(
  //                           backgroundColor: Colors.white,
  //                           child: IconButton(
  //                             onPressed: () {
  //                               ChatScreenController().fileUpload(
  //                                   imageFile.path, "video",
  //                                   groupId: groupId);
  //                               Navigator.pop(context);
  //                             },
  //                             icon: Icon(Icons.send),
  //                             color: Colors.blue,
  //                           ),
  //                         ),
  //                       ),
  //                     )
  //                   ],
  //                 ),
  //               ],
  //             ),
  //           ),
  //         );
  //       });
  //     },
  //   );
  // }

  // void _showSizeExceedDialog(BuildContext context) {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         content: Text("Media size exceeds the limit"),
  //         actions: [
  //           Row(
  //             mainAxisAlignment: MainAxisAlignment.end,
  //             children: [
  //               TextButton(
  //                   onPressed: () {
  //                     Navigator.pop(context);
  //                   },
  //                   child: Text("Cancel")),
  //             ],
  //           )
  //         ],
  //       );
  //     },
  //   );
  // }
//}
