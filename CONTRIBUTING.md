# Contributing to Breast Tumor Diagnosis System

First off, thank you for considering contributing to the Breast Tumor Diagnosis System! It's people like you that make this project better.

## Code of Conduct

This project adheres to a Code of Conduct that all contributors are expected to follow. Please read [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md) before contributing.

## How Can I Contribute?

### Reporting Bugs

Before creating bug reports, please check the issue list as you might find out that you don't need to create one. When you are creating a bug report, please include as many details as possible:

- Use a clear and descriptive title
- Describe the exact steps to reproduce the problem
- Provide specific examples to demonstrate the steps
- Describe the behavior you observed after following the steps
- Explain which behavior you expected to see instead and why
- Include screenshots if applicable
- List your environment details (OS, Python version, etc.)

Use the [Bug Report Template](.github/ISSUE_TEMPLATE/bug_report.md) when creating a bug report.

### Suggesting Enhancements

Enhancement suggestions are tracked as GitHub issues. When creating an enhancement suggestion, please include:

- Use a clear and descriptive title
- Provide a step-by-step description of the suggested enhancement
- Provide specific examples to demonstrate the steps
- Describe the current behavior and explain which behavior you expected to see instead
- Explain why this enhancement would be useful

Use the [Feature Request Template](.github/ISSUE_TEMPLATE/feature_request.md) when suggesting enhancements.

### Pull Requests

- Fill in the required template
- Do not include issue numbers in the PR title
- Include screenshots and animated GIFs in your pull request whenever possible
- Follow the Python style guide (PEP 8)
- Include thoughtfully-worded, well-structured tests
- Document new code based on the Documentation Styleguide
- End all files with a newline
- Place imports in the following order:
  1. Standard library imports
  2. Related third-party imports
  3. Local application/library specific imports
- Run tests before submitting
- Make sure all tests pass

## Development Process

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Make your changes
4. Add tests for new functionality
5. Ensure all tests pass
6. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
7. Push to the branch (`git push origin feature/AmazingFeature`)
8. Open a Pull Request

## Coding Standards

### Python Style Guide

- Follow PEP 8 style guide
- Use meaningful variable names
- Write docstrings for all functions and classes
- Keep functions small and focused
- Use type hints where appropriate

Example:
```python
def predict_tumor(features: List[float]) -> Dict[str, Any]:
    """
    Predicts whether a breast tumor is benign or malignant.
    
    Args:
        features: List of 30 feature values
        
    Returns:
        Dictionary containing prediction results
    """
    pass
```

### HTML/CSS/JavaScript

- Use semantic HTML5 elements
- Follow BEM naming convention for CSS classes
- Use modern JavaScript (ES6+)
- Keep JavaScript functions small and modular
- Add comments for complex logic

### Commit Messages

- Use the present tense ("Add feature" not "Added feature")
- Use the imperative mood ("Move cursor to..." not "Moves cursor to...")
- Limit the first line to 72 characters or less
- Reference issues and pull requests liberally after the first line

Examples:
```
Add random data generator feature

- Implement random data generation function
- Add button to UI
- Update documentation

Fixes #123
```

## Testing

Before submitting your pull request, please make sure:

- All existing tests pass
- New tests are added for new functionality
- Code coverage is maintained or improved
- No new warnings are introduced

Run tests with:
```bash
python -m pytest tests/
```

## Documentation

- Update README.md if needed
- Add docstrings to new functions
- Update CHANGELOG.md with your changes
- Include examples in your documentation

## Questions?

Feel free to open an issue for any questions you might have about contributing.

Thank you for contributing! 🎉

