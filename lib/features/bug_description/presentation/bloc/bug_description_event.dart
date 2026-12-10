import 'package:equatable/equatable.dart';

sealed class BugDescriptionEvent extends Equatable {
  const BugDescriptionEvent();

  @override
  List<Object?> get props => [];
}

final class DescriptionChanged extends BugDescriptionEvent {
  const DescriptionChanged(this.description);

  final String description;

  @override
  List<Object?> get props => [description];
}

final class SubmitBugDescription extends BugDescriptionEvent {
  const SubmitBugDescription();
}
