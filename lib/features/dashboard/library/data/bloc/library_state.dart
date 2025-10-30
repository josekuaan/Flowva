part of 'library_cubit.dart';

@immutable
sealed class LibraryState {}

final class LibraryInitial extends LibraryState {}


class ComparedLoading extends LibraryState{
  @override
  // TODO: implement props
  List<Object?> get props => [];

}


class ComparedResult extends LibraryState {
  final CompareToolsResponse compareToolsResponse;

  ComparedResult(this.compareToolsResponse);

  @override
  // TODO: implement props
  List<Object?> get props =>[compareToolsResponse];
}

class ComparedFailure extends LibraryState {
  final String error;

  ComparedFailure(this.error);

  @override
  // TODO: implement props
  List<Object?> get props =>[error];
}
