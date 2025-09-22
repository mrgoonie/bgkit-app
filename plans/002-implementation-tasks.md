# BGKit Implementation Tasks

## Immediate Actions (Day 1)

### 1. Project Initialization
```bash
# Commands to execute
flutter create bgkit --org com.bgkit --platforms ios,android
cd bgkit
flutter pub add flutter_riverpod screenshot image_picker share_plus path_provider image_gallery_saver in_app_purchase shared_preferences
flutter pub add --dev flutter_lints build_runner riverpod_generator
```

### 2. Asset Setup
```bash
# Create asset directories
mkdir -p assets/images/backgrounds
mkdir -p assets/fonts
mkdir -p assets/icons
mkdir -p assets/animations

# Copy background images (Rectangle-1.png through Rectangle-40.png) to assets/images/backgrounds/

# Update pubspec.yaml
# Add under flutter:
#   assets:
#     - assets/images/backgrounds/
#     - assets/fonts/
#     - assets/icons/
#     - assets/animations/
```

## Development Tasks by Priority

### Priority 1: Core Functionality (Must Have)

#### Task 1.1: Create Project Structure
**Files to create:**
- `/lib/core/constants/app_colors.dart`
- `/lib/core/constants/app_dimensions.dart`
- `/lib/core/constants/aspect_ratios.dart`
- `/lib/data/models/editing_state.dart`
- `/lib/presentation/providers/editing_provider.dart`
- `/lib/presentation/screens/home/home_screen.dart`
- `/lib/presentation/screens/editor/editor_screen.dart`

#### Task 1.2: Implement Home Screen
**File:** `/lib/presentation/screens/home/home_screen.dart`
**Actions:**
- Create app logo widget
- Add "Select from Photos" button
- Integrate image_picker
- Navigate to editor on image selection

#### Task 1.3: Build Editor Canvas
**File:** `/lib/presentation/screens/editor/widgets/editor_canvas.dart`
**Components:**
- Screenshot widget wrapper
- Container with dynamic background
- Padding control
- ClipRRect for border radius
- Image display

#### Task 1.4: Create Control Sliders
**File:** `/lib/presentation/screens/editor/widgets/control_panel.dart`
**Sliders:**
- Shadow (0-30)
- Border Radius (0-50)
- Padding (0-100)
- Inset (0-50)

#### Task 1.5: Implement Color Palette
**File:** `/lib/presentation/screens/editor/widgets/color_palette.dart`
**Features:**
- Horizontal scrollable list
- Solid colors (minimum 10)
- Gradient presets (minimum 5)
- Selection indicator

#### Task 1.6: Add Aspect Ratio Selector
**File:** `/lib/presentation/screens/editor/widgets/aspect_ratio_selector.dart`
**Options:**
- Auto (original)
- 4:3
- 16:9
- 1:1
- More (opens modal with social media presets)

#### Task 1.7: Implement Save Functionality
**File:** `/lib/data/services/screenshot_service.dart`
**Methods:**
- `captureScreenshot()`
- `saveToGallery()`
- Permission handling

#### Task 1.8: Add Share Feature
**File:** `/lib/data/services/share_service.dart`
**Methods:**
- `shareImage()`
- Temp file creation
- Platform share sheet integration

### Priority 2: Monetization (Revenue Critical)

#### Task 2.1: Add Watermark
**File:** `/lib/presentation/widgets/watermark_overlay.dart`
**Features:**
- Conditional display based on purchase status
- Position: bottom-right
- Text: "Screenshot by BGKit.com"
- Semi-transparent background

#### Task 2.2: Setup In-App Purchase
**File:** `/lib/data/services/iap_service.dart`
**Implementation:**
- Initialize IAP on app start
- Query products
- Handle purchase flow
- Restore purchases
- Store purchase status

#### Task 2.3: Create Settings Modal
**File:** `/lib/presentation/screens/settings/settings_modal.dart`
**Options:**
- Watermark toggle (temporary for free users)
- Auto balance inset toggle
- Purchase button

#### Task 2.4: Build Purchase Popup
**File:** `/lib/presentation/widgets/purchase_popup.dart`
**Content:**
- Free version notice
- Benefits of purchasing
- Price display
- "Buy App" button
- "Skip" option

### Priority 3: Platform Integration (Enhanced UX)

#### Task 3.1: iOS Share Extension
**Platform:** iOS/Xcode
**Steps:**
1. Add Share Extension target
2. Configure App Groups
3. Create ShareViewController.swift
4. Handle image transfer
5. Test with Photos app

#### Task 3.2: Android Intent Filter
**Platform:** Android
**Files to modify:**
- `/android/app/src/main/AndroidManifest.xml`
- `/android/app/src/main/kotlin/.../MainActivity.kt`
**Actions:**
- Add intent filter for image sharing
- Handle incoming intents
- Process shared images

### Priority 4: Polish & Optimization

#### Task 4.1: Add Loading States
**Files to modify:**
- All screens with async operations
**Implementation:**
- Loading indicators
- Skeleton screens
- Progress bars for export

#### Task 4.2: Error Handling
**File:** `/lib/core/utils/error_handler.dart`
**Features:**
- User-friendly error messages
- Retry mechanisms
- Fallback UI

#### Task 4.3: Animations
**Implementation:**
- Slider value changes
- Screen transitions
- Button press feedback
- Color selection animation

#### Task 4.4: Tutorial Overlays
**File:** `/lib/presentation/widgets/tutorial_overlay.dart`
**Content:**
- First-time user guide
- Feature highlights
- Skip option

## Testing Tasks

### Unit Tests
**Files to create:**
- `/test/providers/editing_provider_test.dart`
- `/test/services/screenshot_service_test.dart`
- `/test/services/iap_service_test.dart`

### Widget Tests
**Files to create:**
- `/test/widgets/editor_canvas_test.dart`
- `/test/widgets/control_panel_test.dart`
- `/test/screens/home_screen_test.dart`

### Integration Tests
**File:** `/integration_test/app_test.dart`
**Scenarios:**
- Complete editing flow
- Purchase flow
- Share functionality

## Pre-Launch Checklist

### App Store Preparation
- [ ] Create app icons (all required sizes)
- [ ] Design app screenshots
- [ ] Write app description
- [ ] Prepare keywords
- [ ] Create privacy policy
- [ ] Setup App Store Connect

### Google Play Preparation
- [ ] Create feature graphic
- [ ] Prepare app screenshots
- [ ] Write short & long descriptions
- [ ] Setup Play Console
- [ ] Configure IAP products

### Testing
- [ ] Test on iPhone (multiple models)
- [ ] Test on iPad
- [ ] Test on Android phones (multiple brands)
- [ ] Test on Android tablets
- [ ] Test IAP in sandbox
- [ ] Test share extension

### Analytics & Monitoring
- [ ] Setup Firebase Analytics
- [ ] Configure Crashlytics
- [ ] Add performance monitoring
- [ ] Setup error tracking

## File Creation Order (Recommended)

1. **Day 1-2:** Core structure and models
   - All files in `/lib/core/`
   - All files in `/lib/data/models/`

2. **Day 3-4:** Providers and Home screen
   - `/lib/presentation/providers/editing_provider.dart`
   - `/lib/presentation/screens/home/home_screen.dart`

3. **Day 5-7:** Editor implementation
   - `/lib/presentation/screens/editor/editor_screen.dart`
   - All editor widgets

4. **Day 8-9:** Export features
   - `/lib/data/services/screenshot_service.dart`
   - `/lib/data/services/share_service.dart`

5. **Day 10-11:** Monetization
   - `/lib/data/services/iap_service.dart`
   - Watermark and purchase UI

6. **Day 12-13:** Platform extensions
   - iOS Share Extension
   - Android intent handling

7. **Day 14-15:** Polish and testing
   - Animations
   - Error handling
   - Test files

## Command Reference

### Useful Flutter Commands
```bash
# Run app
flutter run

# Run on specific device
flutter run -d iPhone_14_Pro
flutter run -d Pixel_6

# Build for release
flutter build ios --release
flutter build apk --release
flutter build appbundle --release

# Run tests
flutter test
flutter test integration_test

# Generate code (Riverpod)
flutter pub run build_runner build --delete-conflicting-outputs

# Clean project
flutter clean
flutter pub get

# Analyze code
flutter analyze
```

### Git Workflow
```bash
# Feature branches
git checkout -b feature/home-screen
git checkout -b feature/editor-canvas
git checkout -b feature/iap-integration

# Commit messages
git commit -m "feat: implement home screen with image picker"
git commit -m "feat: add editor canvas with real-time preview"
git commit -m "feat: integrate in-app purchases"
git commit -m "fix: resolve memory leak in image processing"
git commit -m "chore: update dependencies"
```

## Notes for Implementation

1. **State Management**: Use Riverpod's `ref.watch()` for UI updates and `ref.read()` for one-time reads
2. **Image Handling**: Always dispose of image controllers to prevent memory leaks
3. **Platform Differences**: Test UI on both iOS and Android due to different design guidelines
4. **Performance**: Use `const` constructors wherever possible
5. **Async Operations**: Always show loading states during async operations
6. **Error Handling**: Never let errors crash the app - always provide fallbacks
7. **Testing**: Write tests as you implement features, not after
8. **Documentation**: Document complex logic and public APIs

## Resource Links

- [Flutter Documentation](https://docs.flutter.dev)
- [Riverpod Documentation](https://riverpod.dev)
- [Screenshot Package](https://pub.dev/packages/screenshot)
- [In-App Purchase Guide](https://developer.apple.com/in-app-purchase/)
- [Google Play Billing](https://developer.android.com/google/play/billing)

## Support & Troubleshooting

Common issues and solutions:

1. **Screenshot quality issues**: Increase `pixelRatio` parameter
2. **Memory issues with large images**: Implement image compression
3. **IAP not working**: Check sandbox environment setup
4. **Share extension not appearing**: Verify Info.plist configuration
5. **Gradle build failures**: Update Gradle version and dependencies