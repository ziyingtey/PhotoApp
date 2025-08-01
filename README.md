# Unsplash Photos App

A beautiful iOS app built with UIKit that displays photos from Unsplash using MVVM architecture pattern.

## Features

- **MVVM Architecture**: Clean separation of concerns with Models, Views, and ViewModels
- **Reactive Programming**: Uses Combine framework for data binding and reactive updates
- **Image Loading**: SDWebImage for efficient image loading and caching
- **Search Functionality**: Real-time search with debounced input
- **Infinite Scrolling**: Automatic loading of more photos as you scroll
- **Pull to Refresh**: Refresh photos with pull-to-refresh gesture
- **Responsive Layout**: AutoLayout with adaptive collection view cells
- **Modern UI**: Clean, modern interface with gradient overlays and typography

## Architecture

### MVVM Pattern
- **Models**: `UnsplashPhoto`, `PhotoURLs`, `PhotoUser` - Data models for API responses
- **Views**: `PhotoCollectionViewController`, `PhotoCollectionViewCell` - UI components
- **ViewModels**: `PhotosViewModel` - Business logic and data binding
- **API Layer**: `NetworkManager`, `UnsplashAPIService` - Network abstraction

### Key Technologies
- **UIKit**: Native iOS UI framework
- **Combine**: Apple's reactive programming framework
- **SDWebImage**: Asynchronous image loading and caching
- **CocoaPods**: Dependency management
- **AutoLayout**: Responsive UI design

## Dependencies

The app uses CocoaPods for dependency management:

```ruby
pod 'SDWebImage', '~> 5.0'
```

## Installation

1. Clone the repository
2. Navigate to the project directory
3. Install dependencies:
   ```bash
   pod install
   ```
4. Open `FirstApp.xcworkspace` (not .xcodeproj)
5. Build and run the project

## API Configuration

The app uses the Unsplash API. The access key is configured in `Constants.swift`:

```swift
struct UnsplashAPI {
    static let baseURL = "https://api.unsplash.com"
    static let accessKey = "YOUR_ACCESS_KEY"
}
```

## Project Structure

```
FirstApp/
├── API/                    # Network layer
│   ├── NetworkManager.swift
│   └── UnsplashAPIService.swift
├── Models/                 # Data models
│   └── UnsplashPhoto.swift
├── ViewModels/            # Business logic
│   └── PhotosViewModel.swift
├── Views/                 # UI components
│   ├── PhotoCollectionViewController.swift
│   └── PhotoCollectionViewCell.swift
├── Controller/            # Legacy controller (not used)
└── Supporting/            # App configuration
    ├── AppDelegate.swift
    ├── SceneDelegate.swift
    └── Constants.swift
```

## Features in Detail

### Search Functionality
- Real-time search with 500ms debounce
- Automatic switching between browse and search modes
- Search results pagination

### Image Loading
- Progressive image loading with SDWebImage
- Automatic retry on failure
- Memory and disk caching
- Placeholder images while loading

### Responsive Design
- Dynamic cell sizing based on image aspect ratios
- Supports different screen sizes and orientations
- Minimum and maximum cell height constraints

### Error Handling
- Network error handling with user-friendly messages
- Retry mechanisms for failed requests
- Loading states and indicators

## Requirements

- iOS 13.0+
- Xcode 12.0+
- Swift 5.0+

## License

This project is for educational purposes. 