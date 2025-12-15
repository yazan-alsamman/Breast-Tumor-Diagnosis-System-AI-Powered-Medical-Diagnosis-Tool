# Setup Guide

This guide provides detailed instructions for setting up the Breast Tumor Diagnosis System on your local machine.

## Table of Contents

- [System Requirements](#system-requirements)
- [Installation Methods](#installation-methods)
- [Configuration](#configuration)
- [Verification](#verification)
- [Troubleshooting](#troubleshooting)
- [Advanced Setup](#advanced-setup)

## System Requirements

### Minimum Requirements

- **Operating System**: Windows 10+, macOS 10.14+, or Linux (Ubuntu 18.04+)
- **Python**: 3.8 or higher
- **RAM**: 2 GB minimum (4 GB recommended)
- **Disk Space**: 500 MB free space
- **Internet Connection**: Required for initial package installation

### Recommended Requirements

- **Python**: 3.10 or higher
- **RAM**: 8 GB or more
- **Disk Space**: 1 GB free space
- **Processor**: Multi-core processor recommended

## Installation Methods

### Method 1: Standard Installation (Recommended)

#### Step 1: Verify Python Installation

Check if Python is installed:

```bash
python --version
```

or

```bash
python3 --version
```

You should see Python 3.8 or higher. If not, download Python from [python.org](https://www.python.org/downloads/).

#### Step 2: Clone or Download the Repository

**Option A: Using Git**

```bash
git clone https://github.com/yourusername/breast-tumor-diagnosis.git
cd breast-tumor-diagnosis
```

**Option B: Download ZIP**

1. Download the repository as ZIP
2. Extract to your desired location
3. Open terminal/command prompt in the extracted folder

#### Step 3: Create Virtual Environment (Recommended)

**Windows:**
```bash
python -m venv venv
venv\Scripts\activate
```

**macOS/Linux:**
```bash
python3 -m venv venv
source venv/bin/activate
```

#### Step 4: Install Dependencies

```bash
pip install -r requirements.txt
```

This will install:
- Flask 3.0+
- flask-cors 4.0+
- scikit-learn 1.3+
- joblib 1.3+
- numpy 1.24+
- pandas 2.0+
- matplotlib 3.7+
- seaborn 0.12+
- scipy 1.10+
- jupyter 1.0+ (optional)
- ipykernel 6.25+ (optional)

#### Step 5: Verify Installation

```bash
python -c "import flask, sklearn, numpy, pandas; print('✓ All packages installed successfully!')"
```

### Method 2: Using Batch Script (Windows Only)

1. Double-click `install_requirements.bat`
2. Follow the on-screen instructions
3. Wait for installation to complete

### Method 3: Using Conda

If you prefer using Conda:

```bash
conda create -n breast-tumor python=3.10
conda activate breast-tumor
conda install --file requirements.txt
```

## Configuration

### Environment Variables (Optional)

Create a `.env` file in the project root (optional):

```env
FLASK_ENV=development
FLASK_DEBUG=True
PORT=5000
HOST=0.0.0.0
```

### Model Files

Ensure the following files are present:
- `best_model_knn.pkl` - Trained KNN model
- `scaler.pkl` - Feature scaler

If these files are missing, you'll need to train the model using `Breast Tumor.ipynb`.

## Verification

### Step 1: Start the Server

```bash
python app.py
```

You should see:
```
Model and scaler loaded successfully!
 * Running on http://0.0.0.0:5000
 * Debug mode: on
```

### Step 2: Test the Health Endpoint

Open a new terminal and run:

```bash
curl http://localhost:5000/health
```

Expected response:
```json
{
  "status": "healthy",
  "model_loaded": true,
  "scaler_loaded": true
}
```

### Step 3: Access the Web Interface

Open your browser and navigate to:
```
http://localhost:5000
```

You should see the web interface.

### Step 4: Test Prediction

1. Click "📋 Fill Malignant Tumor Sample Data"
2. Click "🔍 Run Diagnosis"
3. Verify you see prediction results

## Troubleshooting

### Issue: Python not found

**Solution:**
- Ensure Python is installed and added to PATH
- Try using `python3` instead of `python`
- On Windows, reinstall Python with "Add to PATH" option checked

### Issue: pip not found

**Solution:**
```bash
python -m ensurepip --upgrade
python -m pip install --upgrade pip
```

### Issue: Permission denied (macOS/Linux)

**Solution:**
Use `sudo` (not recommended) or better, use a virtual environment:
```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### Issue: Model files not found

**Solution:**
1. Ensure `best_model_knn.pkl` and `scaler.pkl` are in the project root
2. If missing, run the training cells in `Breast Tumor.ipynb`
3. Check file permissions

### Issue: Port already in use

**Solution:**
Change the port in `app.py`:
```python
app.run(debug=True, host='0.0.0.0', port=5001)  # Use different port
```

### Issue: CORS errors

**Solution:**
Ensure `flask-cors` is installed:
```bash
pip install flask-cors
```

### Issue: Import errors

**Solution:**
1. Activate virtual environment
2. Reinstall requirements:
```bash
pip install --upgrade -r requirements.txt
```

## Advanced Setup

### Running as a Service (Linux)

Create a systemd service file `/etc/systemd/system/breast-tumor.service`:

```ini
[Unit]
Description=Breast Tumor Diagnosis API
After=network.target

[Service]
User=yourusername
WorkingDirectory=/path/to/breast-tumor-diagnosis
Environment="PATH=/path/to/venv/bin"
ExecStart=/path/to/venv/bin/python app.py
Restart=always

[Install]
WantedBy=multi-user.target
```

Enable and start:
```bash
sudo systemctl enable breast-tumor.service
sudo systemctl start breast-tumor.service
```

### Docker Setup (Optional)

Create `Dockerfile`:

```dockerfile
FROM python:3.10-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 5000

CMD ["python", "app.py"]
```

Build and run:
```bash
docker build -t breast-tumor-diagnosis .
docker run -p 5000:5000 breast-tumor-diagnosis
```

### Production Deployment

For production:

1. Set `debug=False` in `app.py`
2. Use a production WSGI server (e.g., Gunicorn)
3. Set up reverse proxy (Nginx)
4. Configure SSL/TLS certificates
5. Set up monitoring and logging

Example with Gunicorn:
```bash
pip install gunicorn
gunicorn -w 4 -b 0.0.0.0:5000 app:app
```

## Next Steps

After successful setup:

1. Read [README.md](README.md) for usage instructions
2. Check [API Documentation](README.md#api-documentation) for API details
3. Review [CONTRIBUTING.md](CONTRIBUTING.md) if you want to contribute
4. Explore `Breast Tumor.ipynb` to understand the model training process

## Support

If you encounter issues not covered here:

1. Check existing [GitHub Issues](https://github.com/yourusername/breast-tumor-diagnosis/issues)
2. Create a new issue with detailed information
3. Include system information and error messages

---

Happy coding! 🚀

