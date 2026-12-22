# 🛣️ SafeRoute AI — Smart Road Hazard Detection System

> **Project Status:** `v1.0 (Proof of Concept / College Fest Prototype)` | **Next Phase:** `v2.0 Real-World Deployment (In Progress)`

**SafeRoute AI** is an AI + IoT-based road safety system designed to detect road hazards (potholes, waterlogging, and construction blockages) in real time and alert drivers before impact.

---

## 🚀 Current Prototype Architecture (v1.0)
* **Frontend & Scanner App:** Flutter Web App hosted on Firebase Hosting with live rear-camera feed, GPS tracking, and bilingual (Hindi/English) voice alerts.
* **AI Model:** Google Teachable Machine (MobileNet CNN) trained to classify *Potholes*, *Waterlogging*, *Construction Blockage*, and *Normal Road*.
* **Cloud Backend:** Firebase Realtime Database (`/live_alert.json` & `/hazard_logs.json`) for instant cloud sync.
* **Hardware Alert Module:** ESP32 Dev Module polling the cloud database every 450ms via REST API to trigger high-visibility visual LED alerts.

---

## ⚠️ Known Limitations of v1.0
* Trained on limited static images; sensitive to harsh sunlight glare and low-light conditions.
* Relies on a smartphone camera and Wi-Fi hotspot rather than standalone automotive hardware.
* Uses image classification instead of multi-object bounding-box detection.

---

## 🛠️ Upcoming Roadmap (v2.0 — Real-World Upgrade)
* [ ] **Custom Object Detection:** Upgrade from Teachable Machine to **YOLOv8 / YOLO11** trained on real Indian road datasets (day, night, and rain).
* [ ] **Standalone Edge Hardware:** Replace smartphone setup with **ESP32-CAM / Raspberry Pi** + **NEO-6M GPS** + **MPU6050 Accelerometer** (for bump verification) inside a weatherproof 3D-printed enclosure.
* [ ] **Crowdsourced Live Map:** Integrate **Google Maps / Mapbox API** to pin verified hazards live for nearby drivers.
* [ ] **Offline Edge Inference:** Run AI locally on the device and sync logs when connectivity resumes.
*
