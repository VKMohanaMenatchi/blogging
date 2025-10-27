# BlogHub Setup Guide

## Quick Start

### Option 1: Using the Batch Script (Windows)
1. Double-click `start-servers.bat` in the root directory
2. Wait for both servers to start
3. Open your browser and go to `http://localhost:8081`

### Option 2: Manual Setup

#### Backend Setup
1. Open a terminal in the `springapp` directory
2. Run: `mvnw.cmd clean install`
3. Run: `mvnw.cmd spring-boot:run`
4. Backend will start on `http://localhost:8080`

#### Frontend Setup
1. Open another terminal in the `reactapp` directory
2. Run: `npm install --legacy-peer-deps`
3. Run: `npm start`
4. Frontend will start on `http://localhost:8081`

## Default Login Credentials

| Username | Password | Role | Description |
|----------|----------|------|-------------|
| admin | admin123 | ADMIN | System administrator |
| blogger1 | blogger123 | BLOGGER | Content creator |
| reader1 | reader123 | READER | Content consumer |

## Database Access

- **H2 Console**: `http://localhost:8080/h2-console`
- **JDBC URL**: `jdbc:h2:mem:testdb`
- **Username**: `sa`
- **Password**: `password`

## Application URLs

- **Frontend**: `http://localhost:8081`
- **Backend API**: `http://localhost:8080/api`
- **H2 Database Console**: `http://localhost:8080/h2-console`

## Features to Test

### As a Guest
- View home page with featured posts
- Browse published posts
- View individual post details

### As a Reader (reader1/reader123)
- All guest features
- Login/logout
- Comment on posts
- View dashboard

### As a Blogger (blogger1/blogger123)
- All reader features
- Create new blog posts
- Edit own posts
- Publish/unpublish posts
- View post analytics
- Manage comments on own posts

### As an Admin (admin/admin123)
- All features
- Manage all posts
- Manage all comments
- User management capabilities

## Troubleshooting

### Common Issues

1. **Port Already in Use**
   - Backend (8080): Stop any running Java applications
   - Frontend (8081): Stop any running React applications

2. **Database Connection Issues**
   - H2 is in-memory, restart backend server to reset

3. **CORS Issues**
   - Ensure backend is running on port 8080
   - Check that frontend is making requests to correct backend URL

4. **TypeScript Compilation Errors**
   - Run `npm install --legacy-peer-deps` in reactapp directory
   - Clear node_modules and reinstall if needed

### Logs
- Backend logs appear in the terminal running Maven
- Frontend logs appear in the browser console and terminal

## Development Notes

- Backend uses H2 in-memory database (data resets on restart)
- Frontend uses React with TypeScript
- Authentication uses JWT tokens
- CORS is configured for development (localhost:8081)

## Next Steps

1. Test all user roles and features
2. Create sample blog posts and comments
3. Explore the admin dashboard
4. Check the H2 database console to see data structure
5. Review the API endpoints using browser developer tools