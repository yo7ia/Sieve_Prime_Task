import 'package:equatable/equatable.dart';

abstract class SieveEvent extends Equatable {
  const SieveEvent();
  @override
  List<Object?> get props => [];
}

class SieveRequested extends SieveEvent {
  final int limit;
  const SieveRequested({required this.limit});

  @override
  List<Object?> get props => [limit];
}
