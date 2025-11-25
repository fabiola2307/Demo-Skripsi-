# Architecture Decisions

This document records the key architectural decisions made during the development of RaporKu.

## 🏗️ Technology Stack Decisions

### Backend Framework: FastAPI
**Decision**: Use FastAPI over Django REST Framework or Flask
**Rationale**:
- Modern async/await support for better performance
- Automatic OpenAPI documentation generation
- Built-in data validation with Pydantic
- Type hints support for better developer experience
- Excellent performance benchmarks

### Database: PostgreSQL
**Decision**: Use PostgreSQL over MySQL or SQLite
**Rationale**:
- Robust ACID compliance for financial/educational data
- Excellent JSON support for flexible schemas
- Strong community and ecosystem
- Production-ready with advanced features
- Good performance for complex queries

### Frontend Framework: React with TypeScript
**Decision**: Use React over Vue.js or Angular
**Rationale**:
- Large ecosystem and community
- Excellent TypeScript support
- Component-based architecture fits well
- Strong testing ecosystem
- Good performance with modern patterns

### State Management: React Query
**Decision**: Use React Query over Redux or Zustand
**Rationale**:
- Perfect for server state management
- Built-in caching and synchronization
- Automatic background refetching
- Optimistic updates support
- Less boilerplate than Redux

## 🗄️ Database Design Decisions

### User Roles as Enum
**Decision**: Store user roles as database enums
**Rationale**:
- Type safety at database level
- Prevents invalid role assignments
- Better performance than string comparisons
- Clear documentation of available roles

### Snake Case Naming
**Decision**: Use snake_case for database columns
**Rationale**:
- PostgreSQL convention
- Consistent with SQL standards
- Better readability in queries
- Avoids keyword conflicts

### Soft Delete for Users
**Decision**: Use active flag instead of hard delete for users
**Rationale**:
- Preserves audit trail
- Maintains referential integrity
- Allows for data recovery
- Compliance with data retention policies

## 🔐 Security Decisions

### JWT with HTTP-Only Cookies
**Decision**: Use JWT tokens in HTTP-only cookies
**Rationale**:
- Prevents XSS attacks
- Automatic cookie handling
- Stateless authentication
- Better security than localStorage

### Role-Based Access Control (RBAC)
**Decision**: Implement RBAC with dependency injection
**Rationale**:
- Clear separation of concerns
- Easy to test and maintain
- Flexible permission system
- Follows security best practices

## 📊 Data Processing Decisions

### Assessment Weight System
**Decision**: Use configurable weights for different assessment types
**Rationale**:
- Flexible grading system
- Supports different pedagogical approaches
- Easy to adjust per school policy
- Maintains historical data integrity

### P5 Narrative System
**Decision**: Store P5 assessments as separate records per dimension
**Rationale**:
- Flexible assessment structure
- Supports different project types
- Easy to query and report
- Maintains assessment history

### PDF Generation: WeasyPrint
**Decision**: Use WeasyPrint over wkhtmltopdf
**Rationale**:
- Better CSS support
- More reliable rendering
- Python-native solution
- Better Unicode support for Indonesian text

## 🎨 UI/UX Decisions

### Design System: TailwindCSS
**Decision**: Use TailwindCSS over styled-components or CSS modules
**Rationale**:
- Rapid development
- Consistent design system
- Small bundle size
- Excellent documentation
- Good TypeScript support

### Component Architecture: Atomic Design
**Decision**: Organize components using atomic design principles
**Rationale**:
- Clear component hierarchy
- Reusable components
- Easy to maintain
- Scalable architecture

### Form Management: React Hook Form + Zod
**Decision**: Use RHF + Zod over Formik or uncontrolled forms
**Rationale**:
- Better performance with minimal re-renders
- Type-safe validation
- Less boilerplate
- Excellent developer experience

## 🚀 Performance Decisions

### Database Indexing Strategy
**Decision**: Add indexes on frequently queried columns
**Rationale**:
- Improves query performance
- Essential for large datasets
- Supports complex filtering
- Maintains good response times

### Frontend Caching: React Query
**Decision**: Use React Query for client-side caching
**Rationale**:
- Reduces server load
- Improves user experience
- Automatic cache invalidation
- Background updates

### Async/Await Pattern
**Decision**: Use async/await throughout the backend
**Rationale**:
- Better performance for I/O operations
- Cleaner code than callbacks
- Better error handling
- Modern Python best practice

## 🔄 API Design Decisions

### RESTful API Design
**Decision**: Follow REST principles for API endpoints
**Rationale**:
- Standard and predictable
- Easy to understand and use
- Good tooling support
- Clear separation of concerns

### Pagination Strategy
**Decision**: Use offset-based pagination
**Rationale**:
- Simple to implement
- Works well with SQL OFFSET/LIMIT
- Easy to understand
- Good for most use cases

### Error Handling: HTTP Status Codes
**Decision**: Use appropriate HTTP status codes
**Rationale**:
- Standard practice
- Clear error communication
- Good client-side handling
- Follows REST conventions

## 📱 Deployment Decisions

### Containerization: Docker
**Decision**: Use Docker for all services
**Rationale**:
- Consistent environments
- Easy deployment
- Scalable architecture
- Good development experience

### Database Migrations: Alembic
**Decision**: Use Alembic for database migrations
**Rationale**:
- SQLAlchemy integration
- Version control for schema
- Rollback capabilities
- Production-safe migrations

### CI/CD: GitHub Actions
**Decision**: Use GitHub Actions for CI/CD
**Rationale**:
- Integrated with GitHub
- Good free tier
- Flexible configuration
- Large community

## 🧪 Testing Decisions

### Backend Testing: Pytest
**Decision**: Use Pytest for backend testing
**Rationale**:
- Python standard
- Excellent fixtures
- Good async support
- Rich plugin ecosystem

### Frontend Testing: Vitest + Testing Library
**Decision**: Use Vitest over Jest
**Rationale**:
- Faster than Jest
- Better Vite integration
- Modern tooling
- Good TypeScript support

## 📈 Monitoring Decisions

### Logging Strategy
**Decision**: Use structured logging with Python logging
**Rationale**:
- Easy to implement
- Good for debugging
- Production ready
- Configurable levels

### Health Checks
**Decision**: Implement health check endpoints
**Rationale**:
- Essential for production
- Load balancer integration
- Monitoring support
- Quick failure detection

## 🔮 Future Considerations

### Scalability
- Consider Redis for caching
- Database read replicas
- CDN for static assets
- Microservices if needed

### Security Enhancements
- Rate limiting
- API versioning
- Audit logging
- Multi-factor authentication

### Performance Optimizations
- Database query optimization
- Frontend code splitting
- Image optimization
- CDN integration

---

These decisions were made based on the project requirements, team expertise, and industry best practices. They should be reviewed and updated as the project evolves.
