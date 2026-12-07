# SimpleAssessment – Vehicle Dashboard

A SwiftUI iOS application that displays electric vehicle information, including battery level, estimated range, speed, odometer, and connectivity status.

## 1. Project Requirements to Run

The project was configured and verified with the following development environment:

| Requirement | Version |
|---|---|
| Xcode | 26.6 (Build 17F113) |
| Swift compiler | 6.3.3 |
| Swift language mode | 5.0 |
| Minimum iOS deployment target | iOS 26.0 |

Additional requirements:

- macOS compatible with Xcode 26.6.
- An iPhone running iOS 26.0 or later, or an iOS 26.0+ Simulator.
- Git.
- Internet connection to load vehicle data from the mock API.

> **Note:** Swift compiler version and Swift language mode are different. This project uses the Swift 6.3.3 compiler with Swift language mode set to 5.0.

## 2. Mock API

This project uses the static JSON mock API repository:

[VehicleMockAPI – GitHub](https://github.com/jothimariyappan/VehicleMockAPI)

The mock API provides 50 vehicle records, paginated vehicle lists, and individual vehicle details.

Make sure the API base URL in the project points to the mock API endpoint before running the app.

## 3. Tech Stack

- **Language:** Swift
- **UI Framework:** SwiftUI
- **Architecture:** MVVM
- **Reactive Programming:** Combine
- **Networking:** Alamofire
- **Image Loading and Caching:** Kingfisher
- **Network Monitoring:** Network framework (`NWPathMonitor`)
- **Logging:** OSLog

## 4. Project Structure

```text
SimpleAssessment/
├── App/
│   └── Configuration/
│       ├── SimpleDebug.xcconfig
│       └── SimpleRelease.xcconfig
├── Core/
│   ├── Networking/
│   └── ReusableUI/
├── Features/
│   └── vehicles/
├── Resources/
│   └── Assets
├── Utilities/
│   ├── Constants/
│   ├── Extensions/
│   ├── Helper/
│   └── Logger/
├── SimpleAssessmentTests/
└── SimpleAssessmentUITests/
```

## 5. Getting Started

1. Clone this repository:

   ```bash
   git clone <YOUR_REPOSITORY_URL>
   ```

2. Open `SimpleAssessment.xcodeproj` in Xcode.

3. Resolve Swift Package Manager dependencies:
   - Select **File → Packages → Resolve Package Versions**.

4. Check the API base URL and make sure it points to the [VehicleMockAPI](https://github.com/jothimariyappan/VehicleMockAPI) repository's hosted JSON endpoint.

5. Select the `SimpleAssessment` scheme and choose an iOS Simulator or connected iPhone.

6. Build and run the app using **Product → Run** (`Cmd + R`).

### Build Configurations

The project includes:

- `SimpleDebug.xcconfig` for Debug builds.
- `SimpleRelease.xcconfig` for Release builds.

The shared scheme uses Debug for Run and Test, and Release for Profile and Archive.


## 6. App Screenshots

### Light Mode

| Vehicle List | Vehicle Details |
|---|---|
| ![Vehicle List](SimpleAssessment/Demo/Screenshots/VehiclesList.png) | ![Vehicle Details](SimpleAssessment/Demo/Screenshots/VehicleDetails.png) |

### Dark Mode

| Vehicle List | Vehicle Details |
|---|---|
| ![Vehicle List Dark](SimpleAssessment/Demo/Screenshots/VehicleListDark.PNG) | ![Vehicle Details Dark](SimpleAssessment/Demo/Screenshots/VehicleDetailsDark.PNG) |

## App Demo

Watch the application demo:

[![App Demo](SimpleAssessment/Demo/Screenshots/VehiclesList.png)](SimpleAssessment/Demo/Videos/Appvideo.mp4)

[Click here to watch the demo video](SimpleAssessment/Demo/Videos/Appvideo.mp4)

