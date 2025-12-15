# Installation Guide

## Installing Required Packages

To install all required packages for running both `Breast Tumor.ipynb` and `app.py`, use the following command:

### Using pip:
```bash
pip install -r requirements.txt
```

### Using pip with Python 3:
```bash
python -m pip install -r requirements.txt
```

### Using pip3:
```bash
pip3 install -r requirements.txt
```

## What's Included:

- **Flask** - Web framework for the API server
- **flask-cors** - CORS support for Flask
- **scikit-learn** - Machine learning library
- **joblib** - Model serialization
- **numpy** - Numerical computing
- **pandas** - Data analysis
- **matplotlib** - Plotting library
- **seaborn** - Statistical visualization
- **scipy** - Scientific computing
- **jupyter** - Jupyter Notebook support (optional)
- **ipykernel** - Jupyter kernel (optional)

## After Installation:

1. Run the Flask server:
   ```bash
   python app.py
   ```

2. Open the Jupyter Notebook:
   ```bash
   jupyter notebook "Breast Tumor.ipynb"
   ```

