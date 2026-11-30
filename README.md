# 🫁 Chest X-Ray AI — Pneumonia Detection App

An end-to-end Deep Learning and cross-platform mobile application built with **TensorFlow/Keras** and **Flutter** to assist in the rapid screening of **Pneumonia** from chest radiographs.

> **Disclaimer:** *This tool is developed strictly for educational and research purposes only and is not intended for clinical diagnosis.*

---

## 📱 App Screenshots

| Home / Upload Screen | Normal X-Ray Detection | Pneumonia Detection |
| :---: | :---: | :---: |
| <img src="home.jpg" width="250" alt="Upload X-ray screen"> | <img src="normal.jpg" width="250" alt="Normal Chest X-Ray result"> | <img src="pneumonia.jpg" width="250" alt="Pneumonia Detected result"> |

---

## ✨ Key Features

* **Transfer Learning Architecture:** Powered by a fine-tuned **MobileNetV2** convolutional neural network optimized for lightweight mobile inference.
* **Class Imbalance Handling:** Trained using custom `class_weight` balancing and data augmentation (rotation, zoom, horizontal flip, and rescaling) to handle skewed medical datasets effectively.
* **On-Device Real-Time Inference:** Converted to **TensorFlow Lite (TFLite)** for fast, offline classification directly on Android/iOS devices.
* **Flexible Image Input:** Supports selecting existing radiographs from the **Gallery** or capturing images directly via the **Camera**, displaying real-time **confidence scores**.

---

## 🧠 Model & Dataset Details

* **Dataset:** [Chest X-Ray Images (Pneumonia)](https://kaggle.com) (~5,840 radiographs across `NORMAL` and `PNEUMONIA` classes).
* **Input Resolution:** `224 × 224 × 3` RGB normalized (`1./255`).
* **Base Model:** `MobileNetV2` (ImageNet weights, frozen feature extractor) + `GlobalAveragePooling2D` + `Dropout(0.3)` + `Dense(2, softmax)`.
* **Performance:** Achieved **>93% accuracy** on training/validation splits with balanced sensitivity across classes.

---

## 🛠️ Tech Stack

* **Deep Learning & Training:** Python, TensorFlow, Keras, NumPy, Google Colab
* **Mobile Deployment:** TensorFlow Lite (`tflite_flutter`)
* **Frontend & UI:** Flutter, Dart, `image_picker`

---

## 🚀 Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com/muhmmadFaheem/chest-x-ray-Ai-pneumonia-detection-prototype.git
   cd chest-x-ray-AI-pneumonia-detection-prototype
   ```
2. **Install Flutter dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run the application:**
   ```bash
   flutter run
   ```

---

## 👨‍💻 Author

**Muhammad Faheem**  
*B.S. Biotechnology | AI & Flutter Developer*  
[GitHub](https://github.com)
