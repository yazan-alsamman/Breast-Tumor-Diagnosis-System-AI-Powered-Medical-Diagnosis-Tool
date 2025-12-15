# 🔬 Breast Tumor Diagnosis System

A comprehensive machine learning web application for breast tumor diagnosis using K-Nearest Neighbors (KNN) algorithm. This system provides an intuitive web interface and RESTful API for predicting whether a breast tumor is benign or malignant based on 30 medical features.

![Python](https://img.shields.io/badge/Python-3.8+-blue.svg)
![Flask](https://img.shields.io/badge/Flask-3.0+-green.svg)
![scikit-learn](https://img.shields.io/badge/scikit--learn-1.3+-orange.svg)
![License](https://img.shields.io/badge/License-MIT-yellow.svg)

## 📋 Table of Contents

- [Features](#-features)
- [Project Structure](#-project-structure)
- [Installation](#-installation)
- [Usage](#-usage)
- [API Documentation](#-api-documentation)
- [Model Information](#-model-information)
- [Technologies Used](#-technologies-used)
- [Contributing](#-contributing)
- [License](#-license)
- [Contact](#-contact)

## ✨ Features

- **Web Interface**: Beautiful, responsive web UI for easy data input and result visualization
- **RESTful API**: Complete API endpoints for integration with other applications
- **Machine Learning Model**: Pre-trained KNN model with 96.49% test accuracy
- **Real-time Predictions**: Instant diagnosis results with confidence scores
- **Sample Data**: Pre-loaded sample data for testing (benign and malignant cases)
- **Random Data Generator**: Generate random test data within realistic ranges
- **Detailed Probabilities**: Shows probability percentages for both benign and malignant predictions
- **Error Handling**: Comprehensive error handling and validation

## 📁 Project Structure

```
Final ML Project/
│
├── app.py                      # Flask API server
├── index.html                  # Web interface
├── requirements.txt            # Python dependencies
├── Breast Tumor.ipynb          # Jupyter notebook with model training
├── data.csv                    # Dataset used for training
├── best_model_knn.pkl          # Trained KNN model
├── scaler.pkl                  # Feature scaler
├── sample_data.json            # Sample data for testing
│
├── .gitignore                  # Git ignore rules
├── LICENSE                     # MIT License
├── README.md                   # This file
├── CONTRIBUTING.md             # Contribution guidelines
├── CHANGELOG.md                # Version history
├── SETUP.md                    # Detailed setup instructions
├── SECURITY.md                 # Security policy
├── CODE_OF_CONDUCT.md          # Code of conduct
│
└── .github/
    └── ISSUE_TEMPLATE/
        ├── bug_report.md       # Bug report template
        └── feature_request.md  # Feature request template
```

## 🚀 Installation

### Prerequisites

- Python 3.8 or higher
- pip (Python package installer)
- Git (optional, for cloning the repository)

### Step 1: Clone the Repository

```bash
git clone https://github.com/yourusername/breast-tumor-diagnosis.git
cd breast-tumor-diagnosis
```

### Step 2: Install Dependencies

#### Option A: Using pip (Recommended)

```bash
pip install -r requirements.txt
```

#### Option B: Using pip with Python 3

```bash
python -m pip install -r requirements.txt
```

#### Option C: Using pip3

```bash
pip3 install -r requirements.txt
```

#### Option D: Using the Batch Script (Windows)

Double-click `install_requirements.bat` or run:

```bash
install_requirements.bat
```

### Step 3: Verify Installation

Check if all packages are installed correctly:

```bash
python -c "import flask, sklearn, numpy, pandas; print('All packages installed successfully!')"
```

For detailed installation instructions, see [SETUP.md](SETUP.md).

## 💻 Usage

### Starting the Server

1. **Start the Flask API server:**

```bash
python app.py
```

You should see:
```
Model and scaler loaded successfully!
 * Running on http://0.0.0.0:5000
```

2. **Open your web browser** and navigate to:

```
http://localhost:5000
```

or

```
http://127.0.0.1:5000
```

### Using the Web Interface

1. **Fill in the form** with 30 medical features:
   - Mean Values (10 features)
   - Standard Error Values (10 features)
   - Worst Values (10 features)

2. **Quick fill options:**
   - Click "📋 Fill Malignant Tumor Sample Data" for a malignant example
   - Click "📋 Fill Benign Tumor Sample Data" for a benign example
   - Click "🎲 Generate Random Data" for random test data

3. **Submit the form** by clicking "🔍 Run Diagnosis"

4. **View results:**
   - Diagnosis result (Benign/Malignant)
   - Confidence level
   - Probability percentages for both outcomes

### Using the API

#### Health Check

```bash
curl http://localhost:5000/health
```

Response:
```json
{
  "status": "healthy",
  "model_loaded": true,
  "scaler_loaded": true
}
```

#### Prediction Endpoint

```bash
curl -X POST http://localhost:5000/predict \
  -H "Content-Type: application/json" \
  -d @sample_data.json
```

Response:
```json
{
  "prediction": 1,
  "result": "Malignant",
  "result_ar": "خبيث",
  "confidence": 100.0,
  "probabilities": {
    "benign": 0.0,
    "malignant": 100.0
  },
  "status": "success"
}
```

For complete API documentation, see [API Documentation](#api-documentation).

## 📚 API Documentation

### Endpoints

#### `GET /`

Returns the web interface HTML page.

#### `GET /health`

Health check endpoint to verify server and model status.

**Response:**
```json
{
  "status": "healthy",
  "model_loaded": true,
  "scaler_loaded": true
}
```

#### `POST /predict`

Predicts whether a breast tumor is benign or malignant.

**Request Body:**
```json
{
  "radius_mean": 17.99,
  "texture_mean": 10.38,
  "perimeter_mean": 122.8,
  "area_mean": 1001,
  "smoothness_mean": 0.1184,
  "compactness_mean": 0.2776,
  "concavity_mean": 0.3001,
  "concave points_mean": 0.1471,
  "symmetry_mean": 0.2419,
  "fractal_dimension_mean": 0.07871,
  "radius_se": 1.095,
  "texture_se": 0.9053,
  "perimeter_se": 8.589,
  "area_se": 153.4,
  "smoothness_se": 0.006399,
  "compactness_se": 0.04904,
  "concavity_se": 0.05373,
  "concave points_se": 0.01587,
  "symmetry_se": 0.03003,
  "fractal_dimension_se": 0.006193,
  "radius_worst": 25.38,
  "texture_worst": 17.33,
  "perimeter_worst": 184.6,
  "area_worst": 2019,
  "smoothness_worst": 0.1622,
  "compactness_worst": 0.6656,
  "concavity_worst": 0.7119,
  "concave points_worst": 0.2654,
  "symmetry_worst": 0.4601,
  "fractal_dimension_worst": 0.1189
}
```

**Success Response (200):**
```json
{
  "prediction": 1,
  "result": "Malignant",
  "result_ar": "خبيث",
  "confidence": 100.0,
  "probabilities": {
    "benign": 0.0,
    "malignant": 100.0
  },
  "status": "success"
}
```

**Error Response (400):**
```json
{
  "error": "Missing feature: radius_mean"
}
```

**Error Response (500):**
```json
{
  "error": "Model not loaded. Please check if model files exist.",
  "status": "error"
}
```

## 🤖 Model Information

### Algorithm

- **Algorithm**: K-Nearest Neighbors (KNN)
- **Best Hyperparameters**:
  - `n_neighbors`: 3
  - `weights`: uniform
  - `metric`: manhattan

### Performance Metrics

- **Training Accuracy**: 98.02%
- **Test Accuracy**: 96.49%
- **Precision**: 91.67%
- **Recall**: 97.06%
- **F1-Score**: 94.29%
- **ROC-AUC**: 98.97%

### Features

The model uses 30 features extracted from breast tumor images:

**Mean Values (10 features):**
- Radius, Texture, Perimeter, Area
- Smoothness, Compactness, Concavity
- Concave Points, Symmetry, Fractal Dimension

**Standard Error Values (10 features):**
- Same as mean values but representing standard error

**Worst Values (10 features):**
- Same as mean values but representing worst measurements

### Dataset

- **Source**: Breast Cancer Wisconsin (Diagnostic) Data Set
- **Total Samples**: 569
- **Features**: 30
- **Classes**: 2 (Benign: 357, Malignant: 212)

## 🛠 Technologies Used

- **Backend**:
  - Flask 3.0+ - Web framework
  - Flask-CORS - Cross-origin resource sharing
  - scikit-learn 1.3+ - Machine learning library
  - joblib - Model serialization
  - NumPy - Numerical computing

- **Frontend**:
  - HTML5 - Structure
  - CSS3 - Styling with gradients and animations
  - JavaScript (ES6+) - Interactivity

- **Data Science**:
  - pandas - Data manipulation
  - matplotlib - Data visualization
  - seaborn - Statistical visualization
  - scipy - Scientific computing

- **Development**:
  - Jupyter Notebook - Interactive development
  - Git - Version control

## 🤝 Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on how to contribute to this project.

### Quick Contribution Guide

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🔒 Security

For security concerns, please see [SECURITY.md](SECURITY.md).

## 📧 Contact

- **Project Maintainer**: [Your Name]
- **Email**: [your.email@example.com]
- **GitHub**: [@yourusername](https://github.com/yourusername)

## 🙏 Acknowledgments

- University of Wisconsin for providing the Breast Cancer Wisconsin Dataset
- scikit-learn team for the excellent machine learning library
- Flask community for the robust web framework
- All contributors who have helped improve this project

## 📊 Citation

If you use this project in your research, please cite:

```bibtex
@software{breast_tumor_diagnosis,
  title={Breast Tumor Diagnosis System},
  author={Your Name},
  year={2024},
  url={https://github.com/yourusername/breast-tumor-diagnosis}
}
```

---

⭐ If you find this project helpful, please consider giving it a star!

