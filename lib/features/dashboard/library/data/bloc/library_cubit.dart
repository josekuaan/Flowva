import 'package:bloc/bloc.dart';
import 'package:flowva/features/dashboard/library/data/models/compare_tools_response.dart';
import 'package:flowva/features/dashboard/library/data/repositories/library_repository.dart';
import 'package:meta/meta.dart';

part 'library_state.dart';

class LibraryCubit extends Cubit<LibraryState> {
  LibraryCubit() : super(LibraryInitial());


  final  _signupRepository=LibraryRepository();

  void compareTools(List<String> tools)async {
    try {
      emit(ComparedLoading());

      final either = await _signupRepository.compareTools(tools);
      print(either);
      either.fold(
            (failure) => emit(ComparedFailure(failure.toString())),
            (result) => emit(ComparedResult(result)),
      );
    } catch (e) {
      emit(ComparedFailure(e.toString()));
    }
  }
    void fetchBrand()async {
      try{
        emit(ComparedLoading());

        final either  = await _signupRepository.fetchBrand();
        print(either);
        either.fold(
              (failure) => emit(ComparedFailure(failure.toString())),
              (result) => emit(ComparedFailure('')),
        );
      }catch(e){
        emit(ComparedFailure(e.toString()));
      }
  }
}
