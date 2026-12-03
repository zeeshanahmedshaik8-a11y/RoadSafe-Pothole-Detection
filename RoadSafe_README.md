# 🚧 RoadSafe — AI-Powered Pothole Detection

**Deep Learning | Computer Vision | Real-Time Road Monitoring**

![Python](https://img.shields.io/badge/Python-Programming-blue) ![YOLOv8](https://img.shields.io/badge/YOLOv8-Object%20Detection-purple) ![OpenCV](https://img.shields.io/badge/OpenCV-Computer%20Vision-green)

[Live Web Application](https://adilbasha-roadsafe-pothole-app.hf.space/) · [Source Code](https://github.com/zeeshanahmedshaik8-a11y/RoadSafe-Pothole-Detection)

## Project Overview

RoadSafe is an end-to-end deep learning application designed to detect potholes from road images, recorded videos and live camera feeds. It combines object detection, pothole counting, image-based severity estimation, geolocation, automated reporting and dashboards to support road maintenance decisions.

Developed as a B.Tech Computer Science and Engineering (Data Science) capstone at GITAM University, Bengaluru (2026), the project evaluates five deep learning architectures and integrates YOLOv8 into a web application.

## Problem Statement

Manual road inspection is time-consuming, labor-intensive and difficult to scale. Detection alone also provides limited information for maintenance prioritization. RoadSafe addresses these challenges by combining visual detection with severity indicators, location information and a reporting workflow.

## Key Features

| Feature | Description |
|---|---|
| Image detection | Detect potholes in uploaded road images with bounding boxes. |
| Video detection | Process video frames and track detected potholes. |
| Live detection | Analyze live camera input, including IP webcam feeds. |
| Pothole counting | Display the number of detected potholes. |
| Severity estimation | Classify detections as small, medium or large using bounding-box area. |
| Repair priority | Provide an indicative maintenance priority based on detected severity. |
| Location capture | Retrieve address, latitude and longitude with user permission. |
| Email reporting | Submit detection evidence and location details to configured maintenance contacts. |
| Live road map | Visualize reported pothole locations geographically. |
| Admin dashboard | Review reports, activity, size distribution and update repair status. |
| User dashboard | View personal submissions and repair status. |

## System Architecture

```mermaid
flowchart TD
 A[Road images and video data] --> B[Preprocessing and annotation]
 B --> C[Training and evaluation of five models]
 C --> D[Selected YOLOv8 model]
 E[Image, video or live camera] --> F[YOLOv8 inference]
 D --> F
 F --> G[Bounding boxes and confidence scores]
 G --> H[Counting and severity estimation]
 H --> I[Detection visualization]
 I --> J[Location capture and report submission]
 J --> K[Email reporting]
 J --> L[Live road map]
 J --> M[User and admin dashboards]
```

## Dataset and Methodology

The dataset includes pothole and non-pothole road images under varying lighting and road conditions. Pothole regions are annotated with bounding boxes for object detection.

1. Collect and organize road images and video frames.
2. Resize and normalize images; apply rotation, flipping, scaling and brightness augmentation.
3. Prepare annotated data for training and evaluation.
4. Train Custom CNN, VGG-16, MobileNetV2, Faster R-CNN and YOLOv8 for 100 epochs; extend YOLOv8 training to 150 epochs.
5. Evaluate classification and detection metrics and select the model suitable for real-time localization.
6. Integrate the selected model with the reporting and visualization workflow.

## Model Comparison

Results reported in Table 7.6 of the academic project report:

| Model | Accuracy | Precision | Recall | mAP@0.50 | mAP@0.50:0.95 |
|---|---:|---:|---:|---:|---:|
| Custom CNN | 98.4% | 98.6% | 100% | — | — |
| VGG-16 | 99.2% | 99.5% | 99.7% | — | — |
| MobileNetV2 | 91.4% | 97.2% | 27.3% | — | — |
| Faster R-CNN | — | 66.8% | 64.8% | ~55% | ~35–40% |
| YOLOv8 (100 epochs) | — | 86.2% | 78.8% | 83.2% | 60.8% |
| YOLOv8 (150 epochs) | — | 87.6% | 76.2% | 84.6% | 57.1% |

**Why YOLOv8?** CNN and VGG-16 provide strong image-level classification but do not localize potholes in this implementation. MobileNetV2 is lightweight but has low reported recall. Faster R-CNN provides localization but requires more computation. YOLOv8 was selected for its balance of localization performance and real-time capability.

The 150-epoch model improved mAP@0.50, while recall and mAP@0.50:0.95 decreased according to Table 7.6. Classification accuracy and detection mAP are different metrics and should not be compared directly. The report's narrative and comparison table disagree on some 150-epoch metrics; the table values are reproduced here pending verification against training logs.

## Severity Classification

The methodology uses bounding-box area as a proxy for apparent pothole size:

`Area = (x_max - x_min) × (y_max - y_min)`

| Severity | Bounding-box area |
|---|---|
| Small | Below 5,000 px² |
| Medium | 5,000 to below 15,000 px² |
| Large | 15,000 px² or greater |

The report describes a confidence threshold above 0.5 for accepting detections. Actual runtime settings should be checked in the implementation. Pixel area depends on camera distance, perspective and resolution; it is not a calibrated measurement of physical size or depth.

## Application Screenshots

### Detection Dashboard
Choose image, video or live camera analysis.

![Detection dashboard](assets/dashboard.jpeg)

### Image Detection
View bounding boxes, pothole counts and severity indicators.

![Image detection](assets/image-detection.jpeg)

### Video Detection
Analyze road footage frame by frame.

![Video detection](assets/video-detection.jpeg)

### Live Detection
Monitor road conditions through a camera feed.

![Live detection](assets/live-detection.jpeg)

## Reporting and Dashboards

After detection, users can capture location information and submit a report. The application is designed to send an email with detection evidence and location details to configured recipients. The road map displays reported locations; administrators can review aggregate statistics and update repair status, while users can track their own reports.

## Technology Stack

- **Language:** Python
- **Deep learning:** YOLOv8, CNN, VGG-16, MobileNetV2, Faster R-CNN; TensorFlow/PyTorch
- **Computer vision:** OpenCV
- **Data processing and visualization:** NumPy, Pandas, Matplotlib
- **Deployment:** Hugging Face Spaces
- **Version control:** Git and GitHub

## Getting Started

Try the [live application](https://adilbasha-roadsafe-pothole-app.hf.space/) or clone the repository:

```bash
git clone https://github.com/zeeshanahmedshaik8-a11y/RoadSafe-Pothole-Detection.git
cd RoadSafe-Pothole-Detection
```

Consult the repository's dependency and application files for the local startup command. Model weights stored using Git LFS may require Git LFS to be installed. Configure any email credentials privately; never commit secrets.

## Limitations and Future Scope

- Detection performance depends on dataset coverage, lighting and road conditions.
- Bounding-box severity is an image-based estimate, not physical depth or dimensions.
- Real-time speed depends on available hardware and camera input.
- Future improvements include larger datasets, calibrated size estimation, enhanced GPS tracking and a dedicated mobile application.

## Project Team

- Shaik Adil Basha
- Shaik Zeeshan Ahmed
- L. Ranadeep
- Guggilla Vignesh

**Project Guide:** Mrs. Rashmi K, Assistant Professor  
**Institution:** GITAM School of CSE, GITAM (Deemed to be University), Bengaluru  
**Academic Year:** 2026

## Acknowledgements

Developed as an academic capstone project under the Department of Artificial Intelligence and Data Science. Model results and application screenshots are sourced from the team's project report.
