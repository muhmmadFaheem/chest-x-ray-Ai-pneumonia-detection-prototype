import 'dart:io';
import 'package:chest_xray_detection/model/pneumonia_model.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class PneumoniaController extends ChangeNotifier {
  Interpreter? _interpreter;
  final ImagePicker _picker = ImagePicker();

  File? selectedImage;
  PredictionResult? result;
  bool isLoading = false;
  String? errorMessage;

  PneumoniaController() {
    _initModel();
  }

  Future<void> _initModel() async {
    try {
      _interpreter = await Interpreter.fromAsset('assets/pneumonia_model.tflite');
    } catch (e) {
      errorMessage = "Something error: $e";
      notifyListeners();
    }
  }

  Future<void> pickAndAnalyzeImage(ImageSource source) async {
    try {
      final XFile? picked = await _picker.pickImage(source: source);
      if (picked == null) return;

      selectedImage = File(picked.path);
      result = null;
      errorMessage = null;
      isLoading = true;
      notifyListeners();

      await _runInference(selectedImage!);
    } catch (e) {
      errorMessage = "Retry: $e";
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _runInference(File imageFile) async {
    if (_interpreter == null) {
      errorMessage = "AI Model not loaded yet.";
      isLoading = false;
      notifyListeners();
      return;
    }

    final rawBytes = await imageFile.readAsBytes();
    final img.Image? decoded = img.decodeImage(rawBytes);

    if (decoded == null) {
      errorMessage = "Invalid image file.";
      isLoading = false;
      notifyListeners();
      return;
    }

    final img.Image resized = img.copyResize(decoded, width: 224, height: 224);
    final input = List.generate(
      1,
      (_) => List.generate(
        224,
        (y) => List.generate(224, (x) {
          final pixel = resized.getPixel(x, y);
          return [pixel.r / 255.0, pixel.g / 255.0, pixel.b / 255.0];
        }),
      ),
    );

    final output = List.filled(1 * 2, 0.0).reshape([1, 2]);
    _interpreter!.run(input, output);

    final double normalProb = output[0][0];
    final double pneumoniaProb = output[0][1];

    if (pneumoniaProb > normalProb) {
      result = PredictionResult(
        label: "Pneumonia Detected",
        confidence: pneumoniaProb * 100,
        isPneumonia: true,
      );
    } else {
      result = PredictionResult(
        label: "Normal Chest X-Ray",
        confidence: normalProb * 100,
        isPneumonia: false,
      );
    }

    isLoading = false;
    notifyListeners();
  }

  void clearData() {
    selectedImage = null;
    result = null;
    errorMessage = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _interpreter?.close();
    super.dispose();
  }
}
