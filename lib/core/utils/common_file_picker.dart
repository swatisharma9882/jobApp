import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nas_iii/core/themes/colors.dart';
import 'package:nas_iii/core/utils/app_logger.dart';
import 'package:nas_iii/core/utils/face_detection_helper.dart';
import 'package:nas_iii/core/utils/size_config.dart';
import 'package:nas_iii/generated/l10n.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:mime/mime.dart';
import 'package:path/path.dart' as path;

class FilePickerUtil {
  static final ImagePicker _picker = ImagePicker();

  static Future<bool> _requestPermission(Permission permission) async {
    final status = await permission.status;

    if (status.isGranted || status.isLimited) {
      return true;
    } else if (status.isDenied) {
      final result = await permission.request();
      return result.isGranted;
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
      return false;
    }
    return false;
  }

  static Future<PickedFileResult?> pickImageFromGallery() async {
    try {
      AppLogger.instance.i('Opening gallery...');
      if (Platform.isIOS) {
        final status = await Permission.photos.request();
        AppLogger.instance.i('iOS Photo permission: $status');
        if (status.isPermanentlyDenied) {
          AppLogger.instance.w('Gallery permission permanently denied, opening settings...');
          await openAppSettings();
          return null;
        }
        if (!status.isGranted && !status.isLimited) {
          AppLogger.instance.w('Gallery permission not granted');
          return null;
        }
      }

      final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile == null) {
        AppLogger.instance.w('No image selected from gallery');
        return null;
      }

      AppLogger.instance.i('Gallery image selected: ${pickedFile.path}');
      return _convertToResult(pickedFile);
    } catch (e, st) {
      AppLogger.instance.e('Error picking image from gallery: $e', stackTrace: st);
      return null;
    }
  }

  static Future<PickedFileResult?> pickImageFromCamera({bool verify = false}) async {
    bool hasPermission = await _requestPermission(Permission.camera);
    if (!hasPermission) return null;

    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.camera,
      preferredCameraDevice: CameraDevice.front,
    );
    if (pickedFile == null) return null;

    final File imageFile = File(pickedFile.path);

    bool isHuman = false;

    if (verify) {
      isHuman = await FaceDetectionHelper.detectHumanFace(imageFile);
      if (!isHuman) {
        return null;
      }
    }

    return _convertToResult(pickedFile, verified: isHuman);
  }

  static Future<PickedFileResult?> pickVideoFromGallery() async {
    bool hasPermission = await _requestPermission(
      Platform.isAndroid ? Permission.storage : Permission.photos,
    );
    if (!hasPermission) return null;

    final XFile? pickedFile = await _picker.pickVideo(source: ImageSource.gallery);
    if (pickedFile == null) return null;
    return _convertToResult(pickedFile);
  }

  static Future<PickedFileResult?> pickVideoFromCamera() async {
    bool hasPermission = await _requestPermission(Permission.camera);
    if (!hasPermission) return null;

    final XFile? pickedFile = await _picker.pickVideo(source: ImageSource.camera);
    if (pickedFile == null) return null;
    return _convertToResult(pickedFile);
  }

  static Future<PickedFileResult?> pickFile() async {
    bool hasPermission = await _requestPermission(
      Platform.isAndroid ? Permission.storage : Permission.photos,
    );
    if (!hasPermission) return null;

    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile == null) return null;
    return _convertToResult(pickedFile);
  }

  static PickedFileResult _convertToResult(XFile pickedFile, {bool verified = false}) {
    final String filePath = pickedFile.path;
    final String fileName = path.basename(filePath);
    final String? mimeType = lookupMimeType(filePath);
    final file = File(filePath);

    return PickedFileResult(
      path: filePath,
      fileName: fileName,
      file: file,
      mimeType: mimeType,
      verified: verified,
    );
  }

  static Future<PickedFileResult?> pickImageFromCameraOrGallery(
    BuildContext context, {
    String? name,
  }) async {
    final choice = await showDialog<_ImageSourceChoice>(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          insetPadding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(40)),
          child: Padding(
            padding: EdgeInsets.symmetric(
              vertical: SizeConfig.getHeight(24),
              horizontal: SizeConfig.getWidth(24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(8)),
                  title: Text(
                    name ?? S.of(context).chooseImage,
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(fontSize: SizeConfig.responsiveTextSize(18)),
                  ),
                  trailing: GestureDetector(
                    onTap: () => Navigator.pop(context, null),
                    child: Icon(Icons.close_rounded),
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => Navigator.pop(context, _ImageSourceChoice.camera),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(14)),
                    child: Row(
                      children: [
                        Icon(Icons.camera_alt_outlined, size: 28, color: AppColors.primary),
                        SizedBox(width: SizeConfig.getWidth(16)),
                        Flexible(
                          child: Text(
                            S.of(context).takePhotoFromCamera,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontSize: SizeConfig.responsiveTextSize(16),
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // Container(
                //
                //   color: Colors.red,
                //     child: Divider(height: SizeConfig.getHeight(1), color: AppColors.lightGrey)),
                InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => Navigator.pop(context, _ImageSourceChoice.gallery),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(8)),
                    child: Row(
                      children: [
                        Icon(Icons.photo_library_outlined, size: 28, color: AppColors.primary),
                        SizedBox(width: SizeConfig.getWidth(16)),
                        Flexible(
                          child: Text(
                            S.of(context).selectImageFromGallery,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontSize: SizeConfig.responsiveTextSize(16),
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (choice == null) return null;

    switch (choice) {
      case _ImageSourceChoice.camera:
        return pickImageFromCamera();
      case _ImageSourceChoice.gallery:
        return pickImageFromGallery();
    }
  }
}

enum _ImageSourceChoice { camera, gallery }

class PickedFileResult {
  final String path;
  final String fileName;
  final File file;
  final String? mimeType;
  final bool verified;

  PickedFileResult({
    required this.path,
    required this.fileName,
    required this.file,
    required this.mimeType,
    this.verified = false,
  });
}
