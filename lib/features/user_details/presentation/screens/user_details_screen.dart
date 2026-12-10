import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:remoteward_feedback_app/di/injection_container.dart';
import 'package:remoteward_feedback_app/core/export/feedback_export_service.dart';
import 'package:remoteward_feedback_app/features/user_details/domain/entities/user_details.dart';
import 'package:remoteward_feedback_app/features/user_details/presentation/bloc/user_details_bloc.dart';
import 'package:remoteward_feedback_app/features/user_details/presentation/bloc/user_details_event.dart';
import 'package:remoteward_feedback_app/features/user_details/presentation/bloc/user_details_state.dart';
import 'package:remoteward_feedback_app/app/router/app_router.dart';

class UserDetailsScreen extends StatelessWidget {
  const UserDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final firebaseUser = FirebaseAuth.instance.currentUser;

    if (firebaseUser == null) {
      return const Scaffold(
        body: Center(child: Text('Please sign in to continue.')),
      );
    }

    return BlocProvider(
      create: (_) =>
          getIt<UserDetailsBloc>()..add(LoadUserDetails(firebaseUser.uid)),
      child: UserDetailsForm(
        ownerId: firebaseUser.uid,
        initialName: firebaseUser.displayName ?? '',
        initialEmail: firebaseUser.email ?? '',
      ),
    );
  }
}

class UserDetailsForm extends StatefulWidget {
  const UserDetailsForm({
    required this.ownerId,
    required this.initialName,
    required this.initialEmail,
    super.key,
  });

  final String ownerId;
  final String initialName;
  final String initialEmail;

  @override
  State<UserDetailsForm> createState() => _UserDetailsFormState();
}

class _UserDetailsFormState extends State<UserDetailsForm> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  final _contactController = TextEditingController();

  bool _isExporting = false;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.initialName);
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _contactController.dispose();
    super.dispose();
  }

  void _saveDetails() {
    if (!_formKey.currentState!.validate()) return;

    context.read<UserDetailsBloc>().add(
      SubmitUserDetails(
        UserDetails(
          ownerId: widget.ownerId,
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          contactNumber: _contactController.text.trim(),
        ),
      ),
    );
  }

  Future<void> _exportFeedback() async {
    setState(() => _isExporting = true);

    try {
      final savedPath = await getIt<FeedbackExportService>()
          .exportCurrentOwnerFeedback();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            savedPath == null
                ? 'Export cancelled.'
                : 'CSV exported successfully to $savedPath',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Export failed: $error')));
    } finally {
      if (mounted) {
        setState(() => _isExporting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserDetailsBloc, UserDetailsState>(
      listener: (context, state) {
        if (state.status == UserDetailsStatus.saved) {
          Navigator.pushNamed(context, AppRouter.bugDescription);
        }

        if (state.status == UserDetailsStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? 'Something went wrong.'),
            ),
          );
        }
      },
      builder: (context, state) {
        if (state.status == UserDetailsStatus.loading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (state.details != null && _contactController.text.isEmpty) {
          _nameController.text = state.details!.name;
          _emailController.text = state.details!.email;
          _contactController.text = state.details!.contactNumber;
        }

        final isSaving = state.status == UserDetailsStatus.saving;

        return Scaffold(
          appBar: AppBar(
            title: const Text('User Details'),
            automaticallyImplyLeading: false,
          ),
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Icon(Icons.person_outline, size: 64),
                        const SizedBox(height: 20),
                        Text(
                          'Tell us about yourself',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Your details will be included with your feedback.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 32),
                        TextFormField(
                          controller: _nameController,
                          textCapitalization: TextCapitalization.words,
                          decoration: const InputDecoration(
                            labelText: 'Full name',
                            prefixIcon: Icon(Icons.person_outline),
                          ),
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'Please enter your name.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 18),
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            labelText: 'Email address',
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                          validator: (value) {
                            if (value == null ||
                                !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                                    .hasMatch(value.trim())) {
                              return 'Enter a valid email address.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 18),
                        TextFormField(
                          controller: _contactController,
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                          decoration: const InputDecoration(
                            labelText: 'Contact number',
                            prefixIcon: Icon(Icons.phone_outlined),
                            counterText: '',
                          ),
                          validator: (value) {
                            if (value == null ||
                                !RegExp(r'^[0-9]{10}$')
                                    .hasMatch(value.trim())) {
                              return 'Enter a valid 10-digit number.';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 28),
                        FilledButton(
                          onPressed: isSaving ? null : _saveDetails,
                          child: isSaving
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text('Continue'),
                        ),
                        const SizedBox(height: 16),
                        OutlinedButton.icon(
                          onPressed: _isExporting ? null : _exportFeedback,
                          icon: _isExporting
                              ? const SizedBox(
                                  height: 18,
                                  width: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.download_outlined),
                          label: Text(
                            _isExporting
                                ? 'Exporting feedback...'
                                : 'Export Feedback CSV',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
