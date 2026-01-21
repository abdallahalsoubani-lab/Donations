# Donations - iOS SwiftUI App

Enterprise-grade iOS charitable donations platform with SwiftUI, MVVM architecture, and multi-flavor support.

## Architecture

- **MVVM** with reactive state management
- **Plugin-based AppDelegate** for modular initialization
- **Coordinator/Router** pattern for navigation
- **Dependency Injection** container
- **Multi-flavor** support (DEMO/PROD)
- **RTL** localization (Arabic/English)

## Project Structure

```
Donations/
├── App/                          # App layer
│   ├── AppDelegate/              # Plugin-based app delegate
│   ├── AppEnvironment/           # Environment configuration
│   └── AppDI/                    # Dependency Injection
├── Core/                         # Core frameworks
│   ├── PluginSystem/             # Plugin system protocol
│   ├── Routing/                  # Router & navigation
│   ├── Networking/               # API client & errors
│   ├── Localization/             # L10n management
│   ├── Theme/                    # App theme configuration
│   ├── UIComponents/             # Reusable UI components
│   ├── Utilities/                # Helper functions
│   └── Security/                 # Security utilities
├── Plugins/                      # Plugin implementations
│   ├── Firebase/                 # Firebase initialization
│   ├── Notification/             # Push notifications
│   ├── Window/                   # Window management
│   ├── Localization/             # Localization plugin
│   ├── Theme/                    # Theme plugin
│   ├── Security/                 # Security plugin
│   ├── Keyboard/                 # Keyboard management
│   └── Router/                   # Router initialization
├── Factories/                    # View/ViewModel factories
├── Features/                     # Feature modules
│   ├── Home/                     # Home feature
│   │   ├── ViewModels/
│   │   ├── Views/
│   │   └── Models/
│   ├── AppGuide/                 # App guide/demo feature
│   ├── Auth/                     # Authentication (placeholder)
│   └── CustomAlert/              # Custom alerts (placeholder)
└── Resources/
    ├── Strings/                  # Localization files
    ├── Assets.xcassets/          # Images & colors
    └── Fonts/                    # Custom fonts
```

## Build Configuration

### Flavors

| Flavor | Bundle ID | API URL | Description |
|--------|-----------|---------|-------------|
| DEMO | com.alsoubani.donations.demo | https://demo.api.donations.com | Demo/Testing |
| PROD | com.alsoubani.donations | https://api.donations.com | Production |

### Schemes

```
DEMO-Debug
DEMO-Staging
DEMO-Release
PROD-Debug
PROD-Staging
PROD-Release
```

### Build Settings (xcconfig)

```
Targets/
├── Shared/Configurations/
│   ├── Base.xcconfig             # Base settings
│   ├── Debug.xcconfig            # Debug settings
│   ├── Release.xcconfig          # Release settings
│   └── Staging.xcconfig          # Staging settings
├── DEMO/Configurations/
│   ├── DEMO-Application.xcconfig # DEMO flavor variables
│   ├── DEMO-Debug.xcconfig
│   ├── DEMO-Release.xcconfig
│   └── DEMO-Staging.xcconfig
└── PROD/Configurations/
    ├── PROD-Application.xcconfig # PROD flavor variables
    ├── PROD-Debug.xcconfig
    ├── PROD-Release.xcconfig
    └── PROD-Staging.xcconfig
```

## Installation

### Prerequisites

- Xcode 15.0+
- iOS 17.0+
- Ruby (for CocoaPods)
- CocoaPods

### Setup Steps

1. **Clone Repository**
   ```bash
   git clone <repository-url>
   cd Donations
   ```

2. **Install Dependencies**
   ```bash
   pod install
   ```

3. **Open Workspace**
   ```bash
   open Donations.xcworkspace
   ```

4. **Select Scheme**
   - Development: Select `DEMO-Debug` or `PROD-Debug`
   - Staging: Select `DEMO-Staging` or `PROD-Staging`
   - Release: Select `DEMO-Release` or `PROD-Release`

5. **Build & Run**
   - Product → Run (⌘R)

## Adding a New Feature

1. **Create Feature Directory**
   ```
   mkdir -p Donations/Features/MyFeature/{ViewModels,Views,Models}
   ```

2. **Create Models**
   ```swift
   // Donations/Features/MyFeature/Models/MyModel.swift
   struct MyModel: Identifiable, Codable {
       let id: String
       let title: String
   }
   ```

3. **Create ViewModel**
   ```swift
   // Donations/Features/MyFeature/ViewModels/MyViewModel.swift
   @MainActor
   final class MyViewModel: ObservableObject {
       @Published var items: [MyModel] = []
       // ...
   }
   ```

4. **Create View**
   ```swift
   // Donations/Features/MyFeature/Views/MyView.swift
   struct MyView: View {
       @StateObject private var viewModel = MyViewModel()
       var body: some View {
           // ...
       }
   }
   ```

5. **Add to ViewFactory**
   ```swift
   // Donations/Factories/ViewFactory.swift
   static func makeMyView() -> UIViewController {
       let myView = MyView()
       return UIHostingController(rootViewController: myView)
   }
   ```

6. **Create Navigation**
   ```swift
   // Donations/Core/Routing/Navigations/MyNavigation.swift
   class MyNavigation: AppNavigation {
       func canHandle(route: String) -> Bool {
           route == "/my-feature"
       }

       func handle(route: String, parameters: [String: Any]? = nil) {
           let viewController = ViewFactory.makeMyView()
           // Navigate...
       }
   }
   ```

7. **Register Navigation in AppDelegate**
   ```swift
   RouterPlugin(navigations: [
       MyNavigation(),
       // ...
   ])
   ```

## Adding Localization Keys

1. **Open Localizable.xcstrings**
   ```
   Donations/Resources/Strings/Localizable.xcstrings
   ```

2. **Add New Key**
   - Click + button
   - Enter key (e.g., `my.feature.title`)
   - Add translations:
     - English: "My Title"
     - Arabic: "عنواني"

3. **Use in Code**
   ```swift
   Text(NSLocalizedString("my.feature.title", value: "My Title", comment: ""))
   ```

4. **Regenerate SwiftGen** (if using SwiftGen)
   ```bash
   swiftgen
   ```

## Adding UI Components

1. **Create Component File**
   ```
   Donations/Core/UIComponents/MyComponent.swift
   ```

2. **Implement Component**
   ```swift
   struct MyComponent: View {
       var body: some View {
           // ...
       }
   }
   ```

3. **Add Preview**
   ```swift
   #Preview {
       MyComponent()
           .padding()
   }
   ```

4. **Use in Views**
   ```swift
   MyComponent()
   ```

## Navigation Routes

| Route | Handler | Description |
|-------|---------|-------------|
| `/launch` | LaunchAppNavigation | App launch |
| `/home` | HomeNavigation | Home screen |
| `/auth/*` | AuthenticationAppNavigation | Authentication flows |
| `/app-guide` | AppGuideNavigation | App guide & components |
| `/alert/*` | CustomAlertNavigation | Custom alerts |

### Navigate Programmatically

```swift
Router.shared.navigate(to: "/app-guide", parameters: nil)
```

## Dependencies

- **Alamofire** - HTTP networking
- **PromiseKit** - Asynchronous programming
- **Firebase** - Cloud services
- **IQKeyboardManagerSwift** - Keyboard management
- **SwiftLint** - Code linting
- **SwiftGen** - Code generation

## Environment Variables

Access app environment variables:

```swift
import Foundation

let baseURL = AppEnvironment.shared.apiBaseURL
let appName = AppEnvironment.shared.appName
let isDebug = AppEnvironment.shared.isDebug
let isRelease = AppEnvironment.shared.isRelease
let isStaging = AppEnvironment.shared.isStaging
```

## Theme

Access theme configuration:

```swift
let theme = ThemeManager.shared.getTheme()
let primaryColor = theme.primary
let spacing = theme.spacing16
let cornerRadius = theme.cornerRadiusLarge
```

## Networking

Make API calls:

```swift
let apiClient = AppDependencies.shared.apiClient

// GET Request
let campaigns: [Campaign] = try await apiClient.get(endpoint: "/campaigns")

// POST Request
let result: Response = try await apiClient.post(endpoint: "/donate", body: ["amount": 100])
```

## Troubleshooting

### CocoaPods Issues
```bash
pod deintegrate
pod install
```

### SwiftGen Issues
```bash
brew install swiftgen
swiftgen
```

### Build Issues
- Clean: ⌘⇧K
- Clean Build Folder: ⌘⇧⌘K
- Reset Xcode Cache: `rm -rf ~/Library/Developer/Xcode/DerivedData/*`

## Contributing

1. Create feature branch: `git checkout -b feature/my-feature`
2. Commit changes: `git commit -am 'Add my feature'`
3. Push to branch: `git push origin feature/my-feature`
4. Create Pull Request

## License

Copyright © 2026 Donations. All rights reserved.
