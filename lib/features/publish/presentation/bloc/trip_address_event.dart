part of 'trip_address_bloc.dart';

class TripAddressEvent extends Equatable {
  const TripAddressEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends TripAddressEvent {
  final TripRequest request;

  PageLoaded({required this.request});
}

class SearchRequested extends TripAddressEvent {
  final String query;

  SearchRequested(this.query);
}

class AddressSelected extends TripAddressEvent {
  final AddressPrediction address;

  AddressSelected(this.address);
}
