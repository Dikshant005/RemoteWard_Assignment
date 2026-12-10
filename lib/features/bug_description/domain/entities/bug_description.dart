import 'package:equatable/equatable.dart';

class BugDescription extends Equatable {
  const BugDescription({required this.description});

  final String description;

  @override
  List<Object?> get props => [description];
}
