# BGKit Implementation Plan

## Executive Summary

BGKit is a Flutter mobile application that transforms raw screenshots into professional, social media-ready images. This implementation plan outlines a phased approach to build the app using Flutter with Riverpod for state management, focusing on clean architecture, maintainability, and user experience.

## Technical Stack Decision

### State Management: Riverpod (Recommended)
**Rationale:**
- **Better testability**: Riverpod providers are easily testable without widget tests
- **Compile-time safety**: Catches errors at compile time rather than runtime
- **No context dependency**: Can access providers without BuildContext
- **Auto-dispose**: Automatic memory management for unused providers
- **DevTools support**: Excellent debugging capabilities

### Core Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^2.4.0
  screenshot: ^2.1.0
  image_picker: ^1.0.0
  share_plus: ^7.2.0
  path_provider: ^2.1.0
  image_gallery_saver: ^2.0.0
  in_app_purchase: ^3.1.0
  shared_preferences: ^2.2.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  build_runner: ^2.4.0
  riverpod_generator: ^2.3.0
```

## Architecture Overview

### Layer Structure
```
lib/
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_dimensions.dart
│   │   └── aspect_ratios.dart
│   ├── extensions/
│   │   └── context_extensions.dart
│   └── utils/
│       ├── image_utils.dart
│       └── file_utils.dart
├── data/
│   ├── models/
│   │   ├── editing_state.dart
│   │   ├── background_preset.dart
│   │   └── export_settings.dart
│   ├── repositories/
│   │   ├── image_repository.dart
│   │   ├── settings_repository.dart
│   │   └── purchase_repository.dart
│   └── services/
│       ├── screenshot_service.dart
│       ├── share_service.dart
│       └── iap_service.dart
├── presentation/
│   ├── providers/
│   │   ├── editing_provider.dart
│   │   ├── settings_provider.dart
│   │   └── purchase_provider.dart
│   ├── screens/
│   │   ├── home/
│   │   │   ├── home_screen.dart
│   │   │   └── widgets/
│   │   └── editor/
│   │       ├── editor_screen.dart
│   │       └── widgets/
│   └── widgets/
│       └── common/
└── main.dart
```

## Implementation Phases

### Phase 1: Project Setup & Core Infrastructure (Day 1-2)

#### Tasks:
1. **Initialize Flutter Project**
   ```bash
   flutter create bgkit --org com.bgkit --platforms ios,android
   cd bgkit
   ```

2. **Setup Dependencies**
   - Add all required packages to pubspec.yaml
   - Configure platform-specific settings
   - Setup asset directories

3. **Create Base Architecture**
   ```dart
   // lib/core/constants/app_colors.dart
   class AppColors {
     static const primary = Color(0xFF6B4EFF);
     static const List<Color> backgroundPresets = [
       Color(0xFFFF6B6B),
       Color(0xFF4ECDC4),
       // ... more colors
     ];
     static const List<Gradient> gradientPresets = [
       LinearGradient(colors: [Color(0xFFFF6B6B), Color(0xFFFFE66D)]),
       // ... more gradients
     ];
   }
   ```

4. **Setup Riverpod Providers Structure**
   ```dart
   // lib/presentation/providers/editing_provider.dart
   @riverpod
   class EditingState extends _$EditingState {
     @override
     EditingModel build() {
       return EditingModel(
         selectedImage: null,
         padding: 20.0,
         borderRadius: 12.0,
         shadowBlur: 10.0,
         shadowOffset: Offset(0, 4),
         backgroundColor: AppColors.backgroundPresets[0],
         aspectRatio: AspectRatios.auto,
         showWatermark: true,
       );
     }

     void updatePadding(double value) {
       state = state.copyWith(padding: value);
     }

     void updateBorderRadius(double value) {
       state = state.copyWith(borderRadius: value);
     }

     // ... more update methods
   }
   ```

### Phase 2: Main UI & Navigation (Day 3-4)

#### Tasks:
1. **Implement Home Screen**
   ```dart
   class HomeScreen extends ConsumerWidget {
     @override
     Widget build(BuildContext context, WidgetRef ref) {
       return Scaffold(
         body: Center(
           child: Column(
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               // App Logo
               Container(
                 width: 120,
                 height: 120,
                 decoration: BoxDecoration(
                   borderRadius: BorderRadius.circular(24),
                   gradient: LinearGradient(
                     colors: [Color(0xFF6B4EFF), Color(0xFF8B6BFF)],
                   ),
                 ),
                 child: Center(
                   child: Text('BGKit', style: TextStyle(
                     color: Colors.white,
                     fontSize: 24,
                     fontWeight: FontWeight.bold,
                   )),
                 ),
               ),
               SizedBox(height: 48),
               // Select Photo Button
               ElevatedButton(
                 onPressed: () => _selectPhoto(context, ref),
                 style: ElevatedButton.styleFrom(
                   backgroundColor: Color(0xFF6B4EFF),
                   padding: EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                 ),
                 child: Text('Select from Photos'),
               ),
             ],
           ),
         ),
       );
     }
   }
   ```

2. **Setup Image Picker Integration**
   ```dart
   Future<void> _selectPhoto(BuildContext context, WidgetRef ref) async {
     final ImagePicker picker = ImagePicker();
     final XFile? image = await picker.pickImage(source: ImageSource.gallery);

     if (image != null) {
       final bytes = await image.readAsBytes();
       ref.read(editingStateProvider.notifier).setImage(bytes);
       Navigator.push(context,
         MaterialPageRoute(builder: (_) => EditorScreen()));
     }
   }
   ```

### Phase 3: Editor Canvas Implementation (Day 5-7)

#### Tasks:
1. **Create Screenshot Canvas Widget**
   ```dart
   class EditorCanvas extends ConsumerWidget {
     final ScreenshotController screenshotController;

     @override
     Widget build(BuildContext context, WidgetRef ref) {
       final editingState = ref.watch(editingStateProvider);

       return Screenshot(
         controller: screenshotController,
         child: AspectRatio(
           aspectRatio: editingState.aspectRatio,
           child: Container(
             decoration: BoxDecoration(
               color: editingState.backgroundColor,
               gradient: editingState.backgroundGradient,
               borderRadius: BorderRadius.circular(editingState.backgroundRadius),
               boxShadow: [
                 BoxShadow(
                   color: Colors.black.withOpacity(0.2),
                   offset: editingState.shadowOffset,
                   blurRadius: editingState.shadowBlur,
                 ),
               ],
             ),
             child: Padding(
               padding: EdgeInsets.all(editingState.padding),
               child: ClipRRect(
                 borderRadius: BorderRadius.circular(editingState.borderRadius),
                 child: editingState.selectedImage != null
                   ? Image.memory(editingState.selectedImage!)
                   : Container(),
               ),
             ),
           ),
         ),
       );
     }
   }
   ```

2. **Implement Control Sliders**
   ```dart
   class ControlPanel extends ConsumerWidget {
     @override
     Widget build(BuildContext context, WidgetRef ref) {
       final editingState = ref.watch(editingStateProvider);

       return Column(
         children: [
           // Shadow Control
           _buildSlider(
             label: 'Shadow',
             value: editingState.shadowBlur,
             min: 0,
             max: 30,
             onChanged: (value) =>
               ref.read(editingStateProvider.notifier).updateShadow(value),
           ),
           // Border Radius Control
           _buildSlider(
             label: 'Border Radius',
             value: editingState.borderRadius,
             min: 0,
             max: 50,
             onChanged: (value) =>
               ref.read(editingStateProvider.notifier).updateBorderRadius(value),
           ),
           // Padding Control
           _buildSlider(
             label: 'Padding',
             value: editingState.padding,
             min: 0,
             max: 100,
             onChanged: (value) =>
               ref.read(editingStateProvider.notifier).updatePadding(value),
           ),
         ],
       );
     }
   }
   ```

3. **Color Palette Implementation**
   ```dart
   class ColorPalette extends ConsumerWidget {
     @override
     Widget build(BuildContext context, WidgetRef ref) {
       return Container(
         height: 60,
         child: ListView.builder(
           scrollDirection: Axis.horizontal,
           itemCount: AppColors.backgroundPresets.length,
           itemBuilder: (context, index) {
             final color = AppColors.backgroundPresets[index];
             return GestureDetector(
               onTap: () => ref.read(editingStateProvider.notifier)
                 .updateBackgroundColor(color),
               child: Container(
                 width: 48,
                 height: 48,
                 margin: EdgeInsets.symmetric(horizontal: 4),
                 decoration: BoxDecoration(
                   color: color,
                   shape: BoxShape.circle,
                   border: Border.all(
                     color: Colors.white,
                     width: 2,
                   ),
                 ),
               ),
             );
           },
         ),
       );
     }
   }
   ```

### Phase 4: Export & Sharing Features (Day 8-9)

#### Tasks:
1. **Implement Screenshot Capture**
   ```dart
   class ScreenshotService {
     Future<Uint8List?> captureScreenshot(
       ScreenshotController controller,
       {double pixelRatio = 3.0}
     ) async {
       try {
         final image = await controller.capture(
           delay: Duration(milliseconds: 10),
           pixelRatio: pixelRatio,
         );
         return image;
       } catch (e) {
         print('Error capturing screenshot: $e');
         return null;
       }
     }
   }
   ```

2. **Save to Gallery**
   ```dart
   Future<bool> saveToGallery(Uint8List imageBytes) async {
     try {
       final result = await ImageGallerySaver.saveImage(
         imageBytes,
         quality: 100,
         name: "bgkit_${DateTime.now().milliseconds}",
       );
       return result['isSuccess'] ?? false;
     } catch (e) {
       print('Error saving to gallery: $e');
       return false;
     }
   }
   ```

3. **Share Implementation**
   ```dart
   Future<void> shareImage(Uint8List imageBytes) async {
     final tempDir = await getTemporaryDirectory();
     final file = File('${tempDir.path}/bgkit_share.png');
     await file.writeAsBytes(imageBytes);

     await Share.shareXFiles(
       [XFile(file.path)],
       text: 'Created with BGKit',
     );
   }
   ```

### Phase 5: Watermark & Monetization (Day 10-11)

#### Tasks:
1. **Watermark Overlay**
   ```dart
   class WatermarkOverlay extends ConsumerWidget {
     @override
     Widget build(BuildContext context, WidgetRef ref) {
       final showWatermark = ref.watch(settingsProvider.select((s) => s.showWatermark));

       if (!showWatermark) return SizedBox.shrink();

       return Positioned(
         bottom: 8,
         right: 8,
         child: Container(
           padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
           decoration: BoxDecoration(
             color: Colors.white.withOpacity(0.7),
             borderRadius: BorderRadius.circular(4),
           ),
           child: Text(
             'Screenshot by BGKit.com',
             style: TextStyle(fontSize: 10, color: Colors.black54),
           ),
         ),
       );
     }
   }
   ```

2. **In-App Purchase Setup**
   ```dart
   class IAPService {
     static const String removeWatermarkId = 'com.bgkit.remove_watermark';

     Future<void> initializePurchases() async {
       final bool available = await InAppPurchase.instance.isAvailable();
       if (!available) return;

       // Listen to purchase updates
       InAppPurchase.instance.purchaseStream.listen((purchases) {
         _handlePurchaseUpdates(purchases);
       });
     }

     Future<void> purchaseRemoveWatermark() async {
       final ProductDetailsResponse response = await InAppPurchase.instance
         .queryProductDetails({removeWatermarkId});

       if (response.productDetails.isNotEmpty) {
         final purchaseParam = PurchaseParam(
           productDetails: response.productDetails.first,
         );
         InAppPurchase.instance.buyNonConsumable(purchaseParam: purchaseParam);
       }
     }
   }
   ```

### Phase 6: Share Extension (Day 12-13)

#### iOS Share Extension Setup:
1. Add Share Extension target in Xcode
2. Configure App Groups for data sharing
3. Implement extension handler:
```swift
// ShareViewController.swift
class ShareViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()

        guard let extensionItem = extensionContext?.inputItems.first as? NSExtensionItem,
              let itemProvider = extensionItem.attachments?.first else { return }

        if itemProvider.hasItemConformingToTypeIdentifier(UTType.image.identifier) {
            itemProvider.loadItem(forTypeIdentifier: UTType.image.identifier) { [weak self] item, error in
                if let url = item as? URL {
                    // Save to shared container
                    self?.saveImageToSharedContainer(url)
                    // Open main app
                    self?.openMainApp()
                }
            }
        }
    }
}
```

#### Android Share Extension:
1. Add intent filter in AndroidManifest.xml:
```xml
<intent-filter>
    <action android:name="android.intent.action.SEND" />
    <category android:name="android.intent.category.DEFAULT" />
    <data android:mimeType="image/*" />
</intent-filter>
```

2. Handle incoming intent in MainActivity:
```kotlin
override fun onCreate(savedInstanceState: Bundle?) {
    super.onCreate(savedInstanceState)
    handleIncomingShare(intent)
}

private fun handleIncomingShare(intent: Intent) {
    if (Intent.ACTION_SEND == intent.action) {
        intent.getParcelableExtra<Uri>(Intent.EXTRA_STREAM)?.let { uri ->
            // Process shared image
            processSharedImage(uri)
        }
    }
}
```

### Phase 7: Polish & Optimization (Day 14-15)

#### Tasks:
1. **Performance Optimization**
   - Implement image caching
   - Optimize widget rebuilds with selective watching
   - Add loading states for async operations

2. **Error Handling**
   ```dart
   class ErrorHandler {
     static void handleError(BuildContext context, String message) {
       ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(
           content: Text(message),
           backgroundColor: Colors.red,
           behavior: SnackBarBehavior.floating,
         ),
       );
     }
   }
   ```

3. **UI Polish**
   - Add animations for slider changes
   - Implement haptic feedback
   - Add tutorial overlays for first-time users

## Testing Strategy

### Unit Tests
```dart
// test/providers/editing_provider_test.dart
void main() {
  test('EditingState updates padding correctly', () {
    final container = ProviderContainer();
    final state = container.read(editingStateProvider.notifier);

    state.updatePadding(30.0);
    expect(container.read(editingStateProvider).padding, 30.0);
  });
}
```

### Widget Tests
```dart
// test/widgets/editor_canvas_test.dart
void main() {
  testWidgets('EditorCanvas displays image when provided', (tester) async {
    final testImage = Uint8List.fromList([1, 2, 3]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          editingStateProvider.overrideWith(() =>
            EditingState()..setImage(testImage)),
        ],
        child: MaterialApp(home: EditorCanvas()),
      ),
    );

    expect(find.byType(Image), findsOneWidget);
  });
}
```

### Integration Tests
- Test complete flow: select image → edit → save
- Test IAP flow with sandbox environment
- Test share extension functionality

## Risk Mitigation

### Technical Risks
1. **Memory Management**: Large images may cause memory issues
   - **Mitigation**: Implement image compression and resizing
   - **Solution**: Use `flutter_image_compress` package

2. **Platform-specific Issues**: Share extension complexity
   - **Mitigation**: Create platform-specific implementations
   - **Solution**: Use method channels for native communication

3. **State Management Complexity**: Complex state updates
   - **Mitigation**: Use Riverpod's built-in features
   - **Solution**: Implement proper state immutability

### Business Risks
1. **App Store Rejection**: IAP implementation issues
   - **Mitigation**: Follow Apple/Google guidelines strictly
   - **Solution**: Test thoroughly in sandbox environment

2. **Performance Issues**: Slow rendering on older devices
   - **Mitigation**: Optimize rendering pipeline
   - **Solution**: Implement quality settings

## Success Metrics

- **Technical Metrics**:
  - App launch time < 2 seconds
  - Image export time < 3 seconds
  - Memory usage < 150MB
  - Crash rate < 0.1%

- **User Experience Metrics**:
  - Time to first export < 30 seconds
  - UI responsiveness < 100ms
  - Successful IAP conversion rate > 5%

## Deployment Strategy

### Phase 1: Beta Testing
- Deploy to TestFlight (iOS) and Play Console Beta (Android)
- Gather feedback from 50-100 beta testers
- Iterate based on feedback

### Phase 2: Soft Launch
- Release in selected markets
- Monitor crash reports and user feedback
- A/B test pricing strategies

### Phase 3: Full Launch
- Global release on App Store and Google Play
- Marketing campaign launch
- Monitor metrics and iterate

## Maintenance & Updates

### Regular Updates
- Bug fixes and performance improvements (bi-weekly)
- New background presets (monthly)
- New features based on user feedback (quarterly)

### Long-term Roadmap
- Cloud sync for settings
- Advanced editing features (filters, stickers)
- Team collaboration features
- Web version

## Conclusion

This implementation plan provides a structured approach to building BGKit with clean architecture, optimal performance, and excellent user experience. The phased approach ensures steady progress while maintaining code quality and allowing for iterations based on testing and feedback.

## Implementation Checklist

### Phase 1: Setup
- [ ] Initialize Flutter project
- [ ] Setup dependencies in pubspec.yaml
- [ ] Create project structure
- [ ] Setup Riverpod providers
- [ ] Configure platform-specific settings

### Phase 2: Main UI
- [ ] Implement home screen
- [ ] Add image picker integration
- [ ] Create navigation flow
- [ ] Add app branding elements

### Phase 3: Editor
- [ ] Create screenshot canvas
- [ ] Implement control sliders
- [ ] Add color palette
- [ ] Create aspect ratio selector
- [ ] Add real-time preview

### Phase 4: Export
- [ ] Implement screenshot capture
- [ ] Add save to gallery
- [ ] Create share functionality
- [ ] Handle file permissions

### Phase 5: Monetization
- [ ] Add watermark overlay
- [ ] Setup IAP service
- [ ] Create purchase flow
- [ ] Implement settings storage

### Phase 6: Extensions
- [ ] Setup iOS share extension
- [ ] Configure Android intent filters
- [ ] Handle shared data
- [ ] Test cross-app communication

### Phase 7: Polish
- [ ] Add error handling
- [ ] Optimize performance
- [ ] Create loading states
- [ ] Add animations
- [ ] Implement tutorials

### Phase 8: Testing
- [ ] Write unit tests
- [ ] Create widget tests
- [ ] Implement integration tests
- [ ] Test on multiple devices
- [ ] Beta testing

### Phase 9: Release
- [ ] Prepare app store assets
- [ ] Write app descriptions
- [ ] Setup analytics
- [ ] Configure crash reporting
- [ ] Submit for review