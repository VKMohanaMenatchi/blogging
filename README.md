# BlogHub - Blogging Platform with Comments and Reports

A comprehensive blogging platform built with Spring Boot backend and React frontend, featuring role-based access control, content management, and community engagement features.

## Features

### Core Functionality
- **Multi-role Authentication System**: Admin, Blogger, Premium Blogger, Moderator, Reader, Guest
- **Content Management**: Create, edit, publish, and manage blog posts
- **Comment System**: Threaded comments with moderation capabilities
- **Content Discovery**: Search, categories, and trending posts
- **Role-based Access Control**: Granular permissions for different user types
- **Analytics Dashboard**: Post performance and engagement metrics

### User Roles & Permissions

| Feature | Guest | Reader | Blogger | Premium Blogger | Moderator | Admin |
|---------|-------|--------|---------|----------------|-----------|-------|
| View Public Content | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Create Account | - | ✅ | ✅ | ✅ | ✅ | ✅ |
| Comment on Posts | - | ✅ | ✅ | ✅ | ✅ | ✅ |
| Create Blog Posts | - | - | ✅ | ✅ | - | ✅ |
| Advanced Editor | - | - | Basic | Full | - | ✅ |
| View Analytics | - | - | Basic | Advanced | Reports | ✅ |
| Moderate Comments | - | - | Own Posts | Own Posts | ✅ | ✅ |
| User Management | - | - | - | - | - | ✅ |

## Technology Stack

### Backend
- **Spring Boot 3.2.0** - Main framework
- **Spring Security** - Authentication and authorization
- **Spring Data JPA** - Database operations
- **JWT** - Token-based authentication
- **H2 Database** - In-memory database for development
- **Maven** - Dependency management

### Frontend
- **React 19** with TypeScript
- **React Router** - Client-side routing
- **React Bootstrap** - UI components
- **Axios** - HTTP client
- **Context API** - State management

## Getting Started

### Prerequisites
- Java 17 or higher
- Node.js 16 or higher
- Maven 3.6 or higher

### Backend Setup

1. Navigate to the backend directory:
   ```bash
   cd backend
   ```

2. Install dependencies and run:
   ```bash
   mvn clean install
   mvn spring-boot:run
   ```

3. The backend will start on `http://localhost:8080`

4. Access H2 Console at `http://localhost:8080/h2-console`
   - JDBC URL: `jdbc:h2:mem:testdb`
   - Username: `sa`
   - Password: `password`

### Frontend Setup

1. Navigate to the reactapp directory:
   ```bash
   cd reactapp
   ```

2. Install dependencies:
   ```bash
   npm install --legacy-peer-deps
   ```

3. Start the development server:
   ```bash
   npm start
   ```

4. The frontend will start on `http://localhost:3000`

## Default Accounts

The application comes with pre-configured demo accounts:

| Username | Password | Role | Description |
|----------|----------|------|-------------|
| admin | admin123 | ADMIN | System administrator |
| blogger1 | blogger123 | BLOGGER | Content creator |
| reader1 | reader123 | READER | Content consumer |

## API Endpoints

### Authentication
- `POST /api/auth/signin` - User login
- `POST /api/auth/signup` - User registration
- `GET /api/auth/profile` - Get user profile

### Blog Posts
- `GET /api/posts/public` - Get published posts (public)
- `POST /api/posts` - Create new post (authenticated)
- `GET /api/posts/{id}` - Get specific post
- `PUT /api/posts/{id}` - Update post (author/admin)
- `DELETE /api/posts/{id}` - Delete post (author/admin)
- `POST /api/posts/{id}/publish` - Publish post
- `GET /api/posts/my-posts` - Get user's posts
- `GET /api/posts/search` - Search posts
- `GET /api/posts/trending` - Get trending posts

### Comments
- `POST /api/comments/posts/{postId}` - Create comment
- `GET /api/comments/posts/{postId}` - Get post comments
- `PUT /api/comments/{id}` - Update comment
- `DELETE /api/comments/{id}` - Delete comment
- `POST /api/comments/{id}/like` - Like comment

### Categories
- `GET /api/categories` - Get all categories
- `POST /api/categories` - Create category (admin)
- `PUT /api/categories/{id}` - Update category (admin)
- `DELETE /api/categories/{id}` - Delete category (admin)

## Project Structure

### Backend Structure
```
backend/
├── src/main/java/com/examly/springapp/
│   ├── config/          # Security and JWT configuration
│   ├── controller/      # REST controllers
│   ├── dto/            # Data Transfer Objects
│   ├── exception/      # Custom exceptions
│   ├── model/          # JPA entities
│   ├── repository/     # Data repositories
│   └── service/        # Business logic
├── src/main/resources/
│   ├── application.properties
│   └── data.sql        # Initial data
└── pom.xml
```

### Frontend Structure
```
reactapp/
├── src/
│   ├── components/     # React components
│   ├── context/        # React context (AuthContext)
│   ├── services/       # API services
│   ├── types/          # TypeScript interfaces
│   ├── App.tsx         # Main app component
│   └── index.tsx       # Entry point
├── public/
└── package.json
```

## Key Features Implementation

### Authentication & Authorization
- JWT-based authentication with role-based access control
- Protected routes on both frontend and backend
- Automatic token refresh and session management

### Content Management
- Rich text editor for blog post creation
- Draft and publish workflow
- Category and tag management
- Featured image support

### Comment System
- Threaded comments with nested replies
- Comment moderation and approval workflow
- Like/unlike functionality
- Real-time comment updates

### Search & Discovery
- Full-text search across posts
- Category-based filtering
- Trending posts based on view count
- Pagination for large datasets

## Security Features

- **Input Validation**: Comprehensive validation on both client and server
- **SQL Injection Prevention**: JPA with parameterized queries
- **XSS Protection**: Input sanitization and output encoding
- **CSRF Protection**: Disabled for API-only backend with JWT
- **CORS Configuration**: Configured for frontend-backend communication
- **Password Security**: BCrypt hashing with salt

## Development Guidelines

### Code Style
- Follow Java naming conventions for backend
- Use TypeScript for type safety in frontend
- Implement proper error handling and logging
- Write meaningful commit messages

### Testing
- Unit tests for service layer (JUnit)
- Integration tests for API endpoints
- Component tests for React components (Jest)
- End-to-end testing with Cypress (recommended)

## Deployment

### Backend Deployment
1. Build the JAR file: `mvn clean package`
2. Run with: `java -jar target/blogging-platform-0.0.1-SNAPSHOT.jar`
3. Configure production database in `application.properties`

### Frontend Deployment
1. Build for production: `npm run build`
2. Serve the `build` directory with a web server
3. Update API base URL for production environment

## Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature-name`
3. Commit changes: `git commit -am 'Add feature'`
4. Push to branch: `git push origin feature-name`
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:
- Create an issue in the repository
- Check the documentation
- Review the SRS document for detailed requirements

## Future Enhancements

- Real-time notifications with WebSocket
- Advanced analytics with charts and graphs
- Content scheduling and automation
- Social media integration
- Mobile application
- Advanced SEO tools
- Multi-language support
- Email newsletter integration