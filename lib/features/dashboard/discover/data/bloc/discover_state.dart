part of 'discover_cubit.dart';

@immutable
sealed class DiscoverState {}

final class DiscoverInitial extends DiscoverState {}

class DiscoverLoading extends DiscoverState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class DiscoverLoaded extends DiscoverState {
  final DefaultToolsResponse tools;

  DiscoverLoaded(this.tools);

  @override
  List<Object?> get props => [tools];
}

class DiscoverFailure extends DiscoverState {
  final String error;

  DiscoverFailure(this.error);

  @override
  // TODO: implement props
  List<Object?> get props => [error];
}
