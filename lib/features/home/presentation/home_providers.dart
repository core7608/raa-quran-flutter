import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/database_providers.dart';

/// Most recent reading position, feeding the "Continue reading" card.
final StreamProvider<ReadingProgressEntry?> latestReadingProgressProvider =
    StreamProvider<ReadingProgressEntry?>(
      (Ref ref) => ref.watch(readingDaoProvider).watchLatestProgress(),
      name: 'latestReadingProgress',
    );

/// Recently opened content. Empty until a reader exists (Phase 2+).
final StreamProvider<List<ReadingHistoryEntry>> recentReadingHistoryProvider =
    StreamProvider<List<ReadingHistoryEntry>>(
      (Ref ref) => ref.watch(readingDaoProvider).watchRecentHistory(),
      name: 'recentReadingHistory',
    );
