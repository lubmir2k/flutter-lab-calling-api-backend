# Flutter Lab - API Calling

This project demonstrates comprehensive HTTP API integration in Flutter using REST API calls.

## About This Demo

This demo showcases all HTTP request methods with the JSONPlaceholder API:

**HTTP Methods:**
- **GET** - Fetch all posts from the API (retrieve data)
- **POST** - Create a new post (send data to server)
- **PUT** - Update an existing post (modify data)
- **DELETE** - Remove a post (delete data)

**Features:**
- Complete CRUD operations (Create, Read, Update, Delete)
- Error handling with user-friendly messages
- Loading states and progress indicators
- Form validation for user input
- Logging with detailed API call tracking
- Modern Material Design 3 UI

All examples demonstrate real-world API integration patterns with production-ready error handling.

## Getting Started

```bash
git clone https://github.com/lubmir2k/flutter-lab-calling-api-backend.git
cd flutter-lab-calling-api-backend
flutter pub get
flutter run
```

### Building for Windows

```bash
flutter build windows --release
```

**Note:** This app requires internet connection to communicate with the JSONPlaceholder API.

## HTTP Methods & REST APIs

### GET Requests
- **http.get()** - Retrieve data from server
- **Headers** - User-Agent, Accept headers for compatibility
- **Timeouts** - 10-second timeout to prevent hanging
- **JSON parsing** - Convert response to Dart objects
- **Error handling** - Handle network failures gracefully

### POST Requests
- **http.post()** - Send new data to server
- **JSON encoding** - Convert Dart objects to JSON
- **Content-Type** - Specify application/json header
- **Response handling** - Parse server response with created ID
- **Form validation** - Validate input before sending

### PUT Requests
- **http.put()** - Update existing resources
- **Idempotent operations** - Same request produces same result
- **Full resource replacement** - Send complete updated object
- **Fetch-then-update pattern** - Get current data, modify, send back

### DELETE Requests
- **http.delete()** - Remove resources from server
- **Confirmation dialogs** - Prevent accidental deletions
- **Status code handling** - Verify successful deletion (200)
- **User feedback** - Show success/error messages

### Common HTTP Patterns
- **Base URL configuration** - Centralized endpoint management
- **Header management** - Consistent headers across requests
- **Timeout handling** - Prevent infinite waiting
- **Error categorization** - Network vs server errors
- **Retry logic** - Allow users to retry failed requests
- **Loading states** - Show progress during API calls

### JSON Handling
- **json.encode()** - Dart object → JSON string
- **json.decode()** - JSON string → Dart Map
- **fromJson factory** - Map → Dart object
- **toJson method** - Dart object → Map

### API Testing & Development
- **JSONPlaceholder** - Free fake REST API for testing
- **RESTful endpoints** - /posts, /posts/:id patterns
- **HTTP status codes** - 200 (OK), 201 (Created), etc.
- **Mock responses** - Simulated server behavior

## Dependencies

- **http: ^1.2.0** - HTTP client for API calls
- **logger: ^2.4.0** - Logging with console output
- **Dart SDK: ^3.6.0** - Modern Dart features
- **flutter_lints: ^6.0.0** - Code quality enforcement

## Resources

- [Flutter HTTP Package](https://pub.dev/packages/http)
- [JSONPlaceholder API](https://jsonplaceholder.typicode.com/)
- [Flutter Networking](https://docs.flutter.dev/data-and-backend/networking)
- [REST API Best Practices](https://restfulapi.net/)
- [HTTP Status Codes](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status)
