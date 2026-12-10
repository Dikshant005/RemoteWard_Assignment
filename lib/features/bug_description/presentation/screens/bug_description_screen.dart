import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:remoteward_feedback_app/app/router/app_router.dart';

import '../bloc/bug_description_bloc.dart';
import '../bloc/bug_description_event.dart';
import '../bloc/bug_description_state.dart';

class BugDescriptionScreen extends StatelessWidget {
  const BugDescriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BugDescriptionBloc(),
      child: const BugDescriptionForm(),
    );
  }
}

class BugDescriptionForm extends StatefulWidget {
  const BugDescriptionForm({super.key});

  @override
  State<BugDescriptionForm> createState() => _BugDescriptionFormState();
}

class _BugDescriptionFormState extends State<BugDescriptionForm> {
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  void _continue() {
    context.read<BugDescriptionBloc>().add(const SubmitBugDescription());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<BugDescriptionBloc, BugDescriptionState>(
      listener: (context, state) {
        if (state.status == BugDescriptionStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? 'Something went wrong'),
            ),
          );
        }

        if (state.status == BugDescriptionStatus.submitted) {
          final description = state.description;

          _descriptionController.clear();

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Description saved successfully')),
          );

          Navigator.pushNamed(
            context,
            AppRouter.mediaCollection,
            arguments: description,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Bug Description')),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Icon(Icons.bug_report_outlined, size: 64),
                    const SizedBox(height: 20),
                    Text(
                      'What went wrong?',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Describe the issue you experienced. Include steps to reproduce it if possible.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 32),
                    BlocBuilder<BugDescriptionBloc, BugDescriptionState>(
                      builder: (context, state) {
                        return TextField(
                          controller: _descriptionController,
                          maxLines: 8,
                          maxLength: 2000,
                          textCapitalization: TextCapitalization.sentences,
                          onChanged: (value) {
                            context.read<BugDescriptionBloc>().add(
                              DescriptionChanged(value),
                            );
                          },
                          decoration: const InputDecoration(
                            labelText: 'Describe the bug',
                            hintText: 'Tell us what happened and what you expected...',
                            alignLabelWithHint: true,
                            border: OutlineInputBorder(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: _continue,
                      child: const Text('Continue'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
