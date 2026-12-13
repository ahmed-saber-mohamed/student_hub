import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/announcement.dart';
import '../services/api_service.dart';

final announcementsProvider = FutureProvider<List<Announcement>>((ref) async {
  return ref.watch(apiServiceProvider).fetchAnnouncements();
});


