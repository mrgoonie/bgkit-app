import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bgkit/data/services/usage_analytics_service.dart';

void main() {
  group('UsageAnalyticsService Tests', () {
    late UsageAnalyticsService analyticsService;

    setUp(() async {
      // Clear SharedPreferences before each test
      SharedPreferences.setMockInitialValues({});
      analyticsService = await UsageAnalyticsService.getInstance();

      // Clear any existing usage data to ensure test isolation
      await analyticsService.clearUsageData();
    });

    group('Background Usage Tracking', () {
      test('should track single background usage correctly', () async {
        const backgroundId = 'gradient_1';

        // Record usage
        await analyticsService.recordBackgroundUsage(backgroundId);

        // Verify usage count
        final count = analyticsService.getBackgroundUsageCount(backgroundId);
        expect(count, equals(1));
      });

      test('should increment usage count for repeated usage', () async {
        const backgroundId = 'gradient_1';

        // Record usage multiple times
        for (int i = 1; i <= 5; i++) {
          await analyticsService.recordBackgroundUsage(backgroundId);

          final count = analyticsService.getBackgroundUsageCount(backgroundId);
          expect(count, equals(i));
        }
      });

      test('should track multiple different backgrounds', () async {
        const backgrounds = ['gradient_1', 'gradient_2', 'gradient_3'];

        // Record different usage counts for each background
        for (int i = 0; i < backgrounds.length; i++) {
          for (int j = 0; j <= i; j++) {
            await analyticsService.recordBackgroundUsage(backgrounds[i]);
          }
        }

        // Verify each background has correct count
        expect(analyticsService.getBackgroundUsageCount('gradient_1'), equals(1));
        expect(analyticsService.getBackgroundUsageCount('gradient_2'), equals(2));
        expect(analyticsService.getBackgroundUsageCount('gradient_3'), equals(3));
      });
    });

    group('Most Used Backgrounds Retrieval', () {
      test('should return empty list when no usage data exists', () {
        final mostUsed = analyticsService.getMostUsedBackgrounds();
        expect(mostUsed, isEmpty);
      });

      test('should return most used backgrounds in correct order', () async {
        // Record different usage counts
        await analyticsService.recordBackgroundUsage('gradient_1'); // 1 use
        await analyticsService.recordBackgroundUsage('gradient_2'); // 3 uses
        await analyticsService.recordBackgroundUsage('gradient_2');
        await analyticsService.recordBackgroundUsage('gradient_2');
        await analyticsService.recordBackgroundUsage('gradient_3'); // 2 uses
        await analyticsService.recordBackgroundUsage('gradient_3');

        final mostUsed = analyticsService.getMostUsedBackgrounds();

        // Should be ordered by usage count (highest first)
        expect(mostUsed.length, equals(3));
        expect(mostUsed[0], equals('gradient_2')); // 3 uses
        expect(mostUsed[1], equals('gradient_3')); // 2 uses
        expect(mostUsed[2], equals('gradient_1')); // 1 use
      });

      test('should respect limit parameter', () async {
        // Record usage for 5 different backgrounds
        for (int i = 1; i <= 5; i++) {
          await analyticsService.recordBackgroundUsage('gradient_$i');
        }

        final mostUsed = analyticsService.getMostUsedBackgrounds(limit: 3);
        expect(mostUsed.length, equals(3));
      });

      test('should handle limit larger than available data', () async {
        // Record usage for only 2 backgrounds
        await analyticsService.recordBackgroundUsage('gradient_1');
        await analyticsService.recordBackgroundUsage('gradient_2');

        final mostUsed = analyticsService.getMostUsedBackgrounds(limit: 10);
        expect(mostUsed.length, equals(2));
      });
    });

    group('Data Persistence', () {
      test('should persist usage data across service instances', () async {
        const backgroundId = 'gradient_persistent';

        // Record usage
        await analyticsService.recordBackgroundUsage(backgroundId);
        await analyticsService.recordBackgroundUsage(backgroundId);

        // Create new service instance
        final newService = await UsageAnalyticsService.getInstance();

        // Verify data persisted
        final count = newService.getBackgroundUsageCount(backgroundId);
        expect(count, equals(2));
      });
    });

    group('Data Clearing', () {
      test('should clear all usage data', () async {
        // Record some usage data
        await analyticsService.recordBackgroundUsage('gradient_1');
        await analyticsService.recordBackgroundUsage('gradient_2');

        // Verify data exists
        expect(analyticsService.getBackgroundUsageCount('gradient_1'), equals(1));
        expect(analyticsService.getBackgroundUsageCount('gradient_2'), equals(1));

        // Clear data
        await analyticsService.clearUsageData();

        // Verify data is cleared
        expect(analyticsService.getBackgroundUsageCount('gradient_1'), equals(0));
        expect(analyticsService.getBackgroundUsageCount('gradient_2'), equals(0));
        expect(analyticsService.getMostUsedBackgrounds(), isEmpty);
      });
    });

    group('Edge Cases', () {
      test('should handle null or empty background ID gracefully', () async {
        // This shouldn't throw an exception
        await analyticsService.recordBackgroundUsage('');

        final count = analyticsService.getBackgroundUsageCount('');
        expect(count, equals(1));
      });

      test('should return 0 for non-existent background usage', () {
        final count = analyticsService.getBackgroundUsageCount('non_existent');
        expect(count, equals(0));
      });

      test('should handle very large usage counts', () async {
        const backgroundId = 'heavy_usage';

        // Record 1000 uses
        for (int i = 0; i < 1000; i++) {
          await analyticsService.recordBackgroundUsage(backgroundId);
        }

        final count = analyticsService.getBackgroundUsageCount(backgroundId);
        expect(count, equals(1000));
      });
    });

    group('Concurrent Usage', () {
      test('should handle concurrent usage recording', () async {
        const backgroundId = 'concurrent_test';

        // Simulate concurrent usage recording
        final futures = <Future>[];
        for (int i = 0; i < 10; i++) {
          futures.add(analyticsService.recordBackgroundUsage(backgroundId));
        }

        await Future.wait(futures);

        final count = analyticsService.getBackgroundUsageCount(backgroundId);
        expect(count, equals(10));
      });
    });
  });
}