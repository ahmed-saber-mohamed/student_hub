import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/course.dart';
import '../providers/announcements_provider.dart';
import '../providers/auth_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    final theme = Theme.of(context);
    final announcements = ref.watch(announcementsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Hub'),
        actions: [
          IconButton(
            onPressed: () => auth.logout(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _header(theme, auth.email),
          const SizedBox(height: 16),
          Text('My courses', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 240,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.6,
            ),
            itemCount: courses.length,
            itemBuilder: (context, index) =>
                _courseCard(context, courses[index]),
          ),
          const SizedBox(height: 24),
          Text('Announcements', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          announcements.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, s) => Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(children: [
                  Text(e.toString().replaceFirst('Exception: ', '')),
                  const SizedBox(height: 8),
                  FilledButton.tonal(
                    onPressed: () => ref.invalidate(announcementsProvider),
                    child: const Text('Retry'),
                  ),
                ]),
              ),
            ),
            data: (items) => items.isEmpty
                ? const Padding(
              padding: EdgeInsets.all(16),
              child: Text('No announcements yet'),
            )
                : ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (c, i) => Card(
                child: ListTile(
                  leading: const Icon(Icons.campaign_outlined),
                  title: Text(items[i].title, maxLines: 2),
                  subtitle: Text(items[i].body, maxLines: 2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(ThemeData theme, String email) {
    return SizedBox(
      height: 56,
      child: Stack(children: [
        Positioned(
          right: 0,
          top: 0,
          child: Icon(Icons.school, size: 48, color: theme.colorScheme.primary),
        ),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Welcome back', style: theme.textTheme.titleMedium),
          Text(email, style: theme.textTheme.bodySmall),
        ]),
      ]),
    );
  }

  Widget _courseCard(BuildContext context, Course course) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: () => context.push('/course', extra: course),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(children: [
                Expanded(
                  child: Text(course.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall),
                ),
                const Icon(Icons.chevron_right, size: 18),
              ]),
              const SizedBox(height: 6),
              Text(course.instructor,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall),
            ],
          ),
        ),
      ),
    );
  }
}
