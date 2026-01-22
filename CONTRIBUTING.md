# Contributing to CC Profile Manager

Thank you for considering contributing to CC Profile Manager! 

## How to Contribute

### Reporting Bugs

1. Check if the bug has already been reported in [Issues](https://github.com/kenchikuliu/cc-profile-manager/issues)
2. If not, create a new issue with:
   - Clear title
   - Detailed description
   - Steps to reproduce
   - Expected vs actual behavior
   - System information (OS, shell, versions)

### Suggesting Features

1. Check existing [Issues](https://github.com/kenchikuliu/cc-profile-manager/issues) for similar suggestions
2. Create a new issue with:
   - Clear use case
   - Proposed solution
   - Why it would be useful

### Pull Requests

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/my-feature`
3. Make your changes
4. Test thoroughly
5. Commit with clear messages
6. Push to your fork
7. Create a Pull Request

### Development Setup

```bash
git clone https://github.com/kenchikuliu/cc-profile-manager.git
cd cc-profile-manager
chmod +x bin/*
```

### Testing

Before submitting:
```bash
# Test installation
./install.sh

# Test commands
cc-add-api test sk-test https://test.com
cc-api
cc-api test
cc-remove-api test
```

### Code Style

- Use clear, descriptive variable names
- Add comments for complex logic
- Follow existing code structure
- Keep scripts POSIX-compliant where possible

### Commit Messages

Use clear, descriptive commit messages:
- `feat: add support for OpenCode CLI`
- `fix: handle missing jq dependency`
- `docs: update installation instructions`

## Questions?

Feel free to open an issue for questions or discussions!
