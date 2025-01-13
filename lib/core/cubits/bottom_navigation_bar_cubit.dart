import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'bottom_navigation_bar_state.dart';

class BottomNavigationBarCubit extends Cubit<BottomNavigationBarState> {
  BottomNavigationBarCubit() : super(Search());

  void updateState(int index) {
    switch (index) {
      case 0:
        emit(Search());
        break;
      case 1:
        emit(Publish());
        break;
      case 2:
        emit(Trips());
        break;
      case 3:
        emit(Messages());
        break;
      default:
        emit(Profile());
    }
  }
}
