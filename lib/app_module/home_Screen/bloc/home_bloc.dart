import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:movie_app/app_module/home_Screen/model/movielist_model.dart';
import 'package:movie_app/app_module/home_Screen/service/moviesList_service.dart';

part 'home_event.dart';
part 'home_state.dart';
part 'home_bloc.freezed.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeStateInitial()) {
    on<HomeEvent>((event, emit) async {
      try {
        emit(const HomeState.initial());
        if (event is _FetchMovieList) {
          emit(const HomeState.loading());

          final response = await viewProductnew(
            orderId: event.movieName,
          );

          emit(HomeState.loaded(movieList: response));
        }
      } catch (e) {
        emit(HomeState.error(message: e.toString()));
      }
    });
  }
}
