import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../di/injection_container.dart';
import '../bloc/media_collection_bloc.dart';
import '../bloc/media_collection_event.dart';
import '../bloc/media_collection_state.dart';
import '../../domain/entities/media_attachment.dart';

class MediaCollectionScreen extends StatelessWidget {
  const MediaCollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bugDescription =
        ModalRoute.of(context)?.settings.arguments as String? ?? '';

    return BlocProvider(
      create: (_) => getIt<MediaCollectionBloc>(),
      child: MediaCollectionView(bugDescription: bugDescription),
    );
  }
}

class MediaCollectionView extends StatelessWidget {
  final String bugDescription;

  const MediaCollectionView({super.key, required this.bugDescription});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Media Collection')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: BlocConsumer<MediaCollectionBloc, MediaCollectionState>(
            listener: (context, state) {
              if (state.status == MediaCollectionStatus.failure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.errorMessage ?? 'Something went wrong'),
                  ),
                );
              }

              if (state.status == MediaCollectionStatus.submitted) {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/thank-you',
                  (route) =>
                      route.settings.name == '/home' ||
                      route.settings.name == '/login',
                );
              }
            },
            builder: (context, state) {
              final bloc = context.read<MediaCollectionBloc>();
              final isLoading = state.status == MediaCollectionStatus.loading;
              final isSubmitting =
                  state.status == MediaCollectionStatus.submitting;
              final isSubmitted =
                  state.status == MediaCollectionStatus.submitted;
              final isBusy = isLoading || isSubmitting || isSubmitted;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Attach Supporting Media',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Add screenshots, images or videos that help explain the reported issue.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: isBusy
                              ? null
                              : () => bloc.add(const PickImagesRequested()),
                          icon: const Icon(Icons.image_outlined),
                          label: const Text('Add Images'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: isBusy
                              ? null
                              : () => bloc.add(const PickVideoRequested()),
                          icon: const Icon(Icons.videocam_outlined),
                          label: const Text('Add Video'),
                        ),
                      ),
                    ],
                  ),

                  if (isLoading)
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(child: CircularProgressIndicator()),
                    ),

                  const SizedBox(height: 24),

                  Text(
                    'Selected Media (${state.attachments.length})',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 12),

                  Expanded(
                    child: state.attachments.isEmpty
                        ? const Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.perm_media_outlined, size: 56),
                                SizedBox(height: 12),
                                Text('No media added yet'),
                                SizedBox(height: 4),
                                Text('You can continue without attachments.'),
                              ],
                            ),
                          )
                        : ListView.builder(
                            itemCount: state.attachments.length,
                            itemBuilder: (context, index) {
                              final attachment = state.attachments[index];

                              return _MediaAttachmentTile(
                                attachment: attachment,
                                onRemove: isBusy
                                    ? null
                                    : () {
                                        bloc.add(
                                          RemoveMediaRequested(attachment),
                                        );
                                      },
                              );
                            },
                          ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: isBusy
                          ? null
                          : () {
                              final ownerId =
                                  FirebaseAuth.instance.currentUser?.uid;

                              if (ownerId == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                      'Please sign in again to submit feedback.',
                                    ),
                                  ),
                                );
                                return;
                              }

                              bloc.add(
                                SubmitFeedbackRequested(
                                  ownerId: ownerId,
                                  bugDescription: bugDescription,
                                ),
                              );
                            },
                      child: isSubmitting
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Submit Feedback'),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _MediaAttachmentTile extends StatelessWidget {
  final MediaAttachment attachment;
  final VoidCallback? onRemove;

  const _MediaAttachmentTile({
    required this.attachment,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final isImage = attachment.mediaType == MediaType.image;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: isImage
            ? ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(
                  File(attachment.localPath),
                  width: 52,
                  height: 52,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.broken_image_outlined),
                ),
              )
            : const SizedBox(
                width: 52,
                height: 52,
                child: Icon(Icons.video_file_outlined, size: 32),
              ),
        title: Text(
          attachment.fileName,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          '${isImage ? 'Image' : 'Video'} • '
          '${(attachment.fileSizeBytes / (1024 * 1024)).toStringAsFixed(2)} MB',
        ),
        trailing: IconButton(
          onPressed: onRemove,
          icon: const Icon(Icons.delete_outline),
          tooltip: 'Remove attachment',
        ),
      ),
    );
  }
}
