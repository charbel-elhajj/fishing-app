part of 'brand_input_bloc.dart';

class BrandInputEvent extends Equatable {
  const BrandInputEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends BrandInputEvent {
  final BoatFormRequest request;

  PageLoaded(this.request);
}

class BrandSubmitted extends BrandInputEvent {
  final GlobalKey<FormState> formKey;
  final String brandAndModel;

  BrandSubmitted({required this.formKey, required this.brandAndModel});
}
