part of 'brand_input_bloc.dart';

class BrandInputState extends Equatable {
  const BrandInputState();

  @override
  List<Object> get props => [];
}

class BrandInputInitial extends BrandInputState {
  final BoatFormRequest request;

  BrandInputInitial({required this.request});
}

class Loading extends BrandInputState {}

class BrandInputSuccess extends BrandInputInitial {
  BrandInputSuccess({required super.request});
}
