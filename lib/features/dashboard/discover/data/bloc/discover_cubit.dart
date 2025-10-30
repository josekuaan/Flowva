import 'package:bloc/bloc.dart';
import 'package:flowva/features/dashboard/discover/data/models/default_tools_response.dart';
import 'package:flowva/features/dashboard/discover/data/repositories/discover_repository.dart';
import 'package:meta/meta.dart';

part 'discover_state.dart';

class DiscoverCubit extends Cubit<DiscoverState> {
  final disCoveryRepository = DisCoveryRepository();

  DiscoverCubit() : super(DiscoverInitial());

  void fetchDefaultTools() async {
    try{
      emit(DiscoverLoading());

      final either = await disCoveryRepository.fetchDefaultTools();
      print(either);
      either.fold(
            (failure) => emit(DiscoverFailure(failure.toString())),
            (tools) => emit(DiscoverLoaded(tools)),
      );
    }catch(e){
      emit(DiscoverFailure(e.toString()));
    }
  }
}
