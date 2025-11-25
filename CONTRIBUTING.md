# Contributing to RaporKu

Terima kasih telah tertarik untuk berkontribusi pada RaporKu! Panduan ini akan membantu Anda memulai.

## 🚀 Getting Started

### Prerequisites
- Node.js 18+
- Python 3.11+
- Docker & Docker Compose
- Git

### Setup Development Environment
```bash
# Clone repository
git clone <repository-url>
cd rapor-ku

# Install dependencies
make install

# Start development environment
make setup
```

## 📝 Development Workflow

### 1. Create Feature Branch
```bash
git checkout -b feature/your-feature-name
# atau
git checkout -b fix/your-bug-fix
```

### 2. Make Changes
- Write clean, readable code
- Follow existing code style
- Add tests for new features
- Update documentation if needed

### 3. Test Your Changes
```bash
# Run all tests
make test

# Run linting
make lint

# Format code
make format
```

### 4. Commit Changes
```bash
git add .
git commit -m "feat: add new feature"
# atau
git commit -m "fix: resolve bug in authentication"
```

### 5. Push and Create PR
```bash
git push origin feature/your-feature-name
# Create Pull Request di GitHub
```

## 🎯 Code Style Guidelines

### Backend (Python)
- Follow PEP 8
- Use type hints
- Write docstrings for functions
- Use async/await for I/O operations
- Follow FastAPI best practices

### Frontend (TypeScript/React)
- Use TypeScript strict mode
- Follow React best practices
- Use functional components with hooks
- Use TailwindCSS for styling
- Follow component naming conventions

### Database
- Use snake_case for table/column names
- Add proper indexes
- Write migrations for schema changes
- Use foreign keys appropriately

## 🧪 Testing Guidelines

### Backend Tests
```bash
cd apps/api
pytest tests/ -v
```

### Frontend Tests
```bash
cd apps/web
npm test
```

### Test Coverage
- Aim for >80% test coverage
- Write unit tests for business logic
- Write integration tests for API endpoints
- Write component tests for UI components

## 📚 Documentation

### Code Documentation
- Write clear docstrings
- Add inline comments for complex logic
- Update README.md for new features
- Document API changes

### API Documentation
- Update OpenAPI schemas
- Add example requests/responses
- Document error codes and messages

## 🐛 Bug Reports

When reporting bugs, please include:
- Steps to reproduce
- Expected behavior
- Actual behavior
- Environment details
- Screenshots if applicable

## ✨ Feature Requests

When requesting features, please include:
- Use case description
- Expected behavior
- Mockups/wireframes if applicable
- Priority level

## 🔄 Pull Request Process

### Before Submitting
- [ ] Code follows style guidelines
- [ ] Tests pass
- [ ] Documentation updated
- [ ] No merge conflicts
- [ ] Branch is up to date

### PR Template
```markdown
## Description
Brief description of changes

## Type of Change
- [ ] Bug fix
- [ ] New feature
- [ ] Breaking change
- [ ] Documentation update

## Testing
- [ ] Unit tests added/updated
- [ ] Integration tests added/updated
- [ ] Manual testing completed

## Checklist
- [ ] Code follows style guidelines
- [ ] Self-review completed
- [ ] Documentation updated
- [ ] No breaking changes
```

## 🏷️ Commit Message Convention

We follow conventional commits:

```
type(scope): description

feat: add new feature
fix: resolve bug
docs: update documentation
style: formatting changes
refactor: code refactoring
test: add/update tests
chore: maintenance tasks
```

### Examples
```
feat(auth): add JWT token refresh
fix(api): resolve database connection issue
docs(readme): update installation instructions
```

## 🚫 What Not to Do

- Don't commit directly to main branch
- Don't submit PRs without tests
- Don't ignore linting errors
- Don't commit sensitive data
- Don't break existing functionality

## 📞 Getting Help

- Check existing issues first
- Ask questions in discussions
- Join our community chat
- Contact maintainers

## 🎉 Recognition

Contributors will be recognized in:
- README.md contributors section
- Release notes
- Project documentation

Thank you for contributing to RaporKu! 🎓
