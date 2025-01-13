part of 'trip_address_bloc.dart';

class TripAddressState extends Equatable {
  const TripAddressState();

  @override
  List<Object> get props => [];
}

class Loading extends TripAddressState {}

class ShowingSearchResults extends TripAddressState {
  final List<AddressPrediction> addresses;
  final TripRequest request;

  ShowingSearchResults({
    required this.addresses,
    required this.request,
  });

  @override
  List<Object> get props => addresses;
}

class AddressSelectionSuccess extends TripAddressState {
  final TripRequest request;

  AddressSelectionSuccess({required this.request});
}
