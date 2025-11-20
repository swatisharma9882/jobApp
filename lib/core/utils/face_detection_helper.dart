import 'dart:io';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:image/image.dart' as img;
import 'package:nas_iii/generated/l10n.dart';
import 'package:nas_iii/presentation/widgets/common_snackbar.dart';

class FaceDetectionHelper {
  static final FaceDetector _faceDetector = FaceDetector(
    options: FaceDetectorOptions(enableContours: true, enableClassification: true),
  );

  static Future<File> _fixImageOrientation(File file) async {
    final bytes = await file.readAsBytes();
    final image = img.decodeImage(bytes);
    if (image == null) return file;

    final corrected = img.bakeOrientation(image);
    final correctedBytes = img.encodeJpg(corrected, quality: 95);

    return await file.writeAsBytes(correctedBytes, flush: true);
  }

  static Future<bool> detectHumanFace(File imageFile) async {
    final fixedImage = await _fixImageOrientation(imageFile);
    final inputImage = InputImage.fromFile(fixedImage);
    final List<Face> faces = await _faceDetector.processImage(inputImage);

    if (faces.isEmpty) {
      SnackbarUtil.showError(S.current.noHumanDetectedPleaseRetakeThePhoto);
      return false;
    }

    final face = faces.first;

    if (face.boundingBox.width < 220 || face.boundingBox.height < 220) {
      SnackbarUtil.showError(S.current.pleaseMoveCloserToTheCamera);
      return false;
    }

    final left = face.leftEyeOpenProbability;
    final right = face.rightEyeOpenProbability;

    // Eyes must be detected
    if (left == null || right == null) {
      SnackbarUtil.showError(S.current.makeSureYourFullFaceIsVisible);
      return false;
    }

    // Require open eyes → indicate a real human
    if (left < 0.4 && right < 0.4) {
      SnackbarUtil.showError(S.current.openYourEyesClearly);
      return false;
    }

    return true;
  }

  static void dispose() {
    _faceDetector.close();
  }
}
