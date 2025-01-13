import 'package:click_and_fish/core/widgets/bottom_navigation_bar_container.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_creation_integration_view.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_length_input_view.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_photos_input_view.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_photos_preview_view.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_seats_input_view.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_type_selection_view.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_year_input_view.dart';
import 'package:click_and_fish/features/boats/presentation/views/brand_input_view.dart';
import 'package:click_and_fish/features/boats/presentation/views/motor_input_view.dart';
import 'package:click_and_fish/features/chat/presentation/views/chat_main_view.dart';
import 'package:click_and_fish/features/connection/presentation/views/connection_method_view.dart';
import 'package:click_and_fish/features/connection/presentation/views/connection_view.dart';
import 'package:click_and_fish/features/country_selection/presentation/views/country_selection_view.dart';
import 'package:click_and_fish/features/profile/presentation/views/identity_proof_upload_view.dart';
import 'package:click_and_fish/features/profile/presentation/views/identity_verification_view.dart';
import 'package:click_and_fish/features/profile/presentation/views/optional_information_integration_view.dart';
import 'package:click_and_fish/features/profile/presentation/views/profile_details_view.dart';
import 'package:click_and_fish/features/profile/presentation/views/profile_menu_view.dart';
import 'package:click_and_fish/features/profile/presentation/views/profile_picture_input_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/accept_children_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/boat_selection_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/children_seat_price_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/children_seat_pricing_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/equipment_price_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/equipment_pricing_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/feedback_success_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/fishing_type_selection_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/max_children_input_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/provide_equipment_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_feedback_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_information_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_integration_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_mandatory_information_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_optional_information_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_address_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_date_selection_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_description_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_end_time_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_level_selection_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_participants_number_input_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_price_input_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_publish_form_verification_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_start_time_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/birth_date_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/email_confirmation_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/gender_selection_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/level_selection_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/mandatory_information_integration_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/name_input_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/agreements_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/phone_confirmation_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/phone_number_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/signup_integration_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/signup_submission_view.dart';
import 'package:click_and_fish/features/splash/presentation/views/splash_view.dart';
import 'package:click_and_fish/features/trip_search/presentation/views/loaction_search_view.dart';
import 'package:click_and_fish/features/trip_search/presentation/views/search_result_view.dart';
import 'package:click_and_fish/features/trip_search/presentation/views/search_view.dart';
import 'package:click_and_fish/features/trips/presentation/views/user_trips_view.dart';

final routes = {
  SplashView.routeName: (context) => const SplashView(),
  CountrySelectionView.routeName: (context) => const CountrySelectionView(),
  ConnectionView.routeName: (context) => const ConnectionView(),
  BottomNavigationBarContainer.routeName: (context) => const BottomNavigationBarContainer(),
  PhoneNumberView.routeName: (context) => PhoneNumberView(),
  PhoneConfirmationView.routeName: (context) => PhoneConfirmationView(),
  NameInputView.routeName: (context) => NameInputView(),
  BirthDateView.routeName: (context) => BirthDateView(),
  GenderSelectionView.routeName: (context) => GenderSelectionView(),
  LevelSelectionView.routeName: (context) => LevelSelectionView(),
  SignupSubmissionView.routeName: (context) => SignupSubmissionView(),
  SearchView.routeName: (context) => SearchView(),
  LocationSearchView.routeName: (context) => LocationSearchView(),
  SearchResultView.routeName: (context) => SearchResultView(),
  UserTripsView.routeName: (context) => UserTripsView(),
  ProfileMenuView.routeName: (context) => ProfileMenuView(),
  ProfileDetailsView.routeName: (context) => ProfileDetailsView(),
  ChatMainView.routeName: (context) => ChatMainView(),
  PublishInformationView.routeName: (context) => PublishInformationView(),
  SignupIntegrationView.routeName: (context) => SignupIntegrationView(),
  AgreementsView.routeName: (context) => AgreementsView(),
  ConnectionMethodView.routeName: (context) => ConnectionMethodView(),
  PublishIntegrationView.routeName: (context) => PublishIntegrationView(),
  PublishMandatoryInformationView.routeName: (context) => PublishMandatoryInformationView(),
  MandatoryInformationIntegrationView.routeName: (context) => MandatoryInformationIntegrationView(),
  EmailConfirmationView.routeName: (context) => EmailConfirmationView(),
  BoatTypeSelectionView.routeName: (context) => BoatTypeSelectionView(),
  BrandInputView.routeName: (context) => BrandInputView(),
  BoatYearInputView.routeName: (context) => BoatYearInputView(),
  BoatLengthInputView.routeName: (context) => BoatLengthInputView(),
  MotorInputView.routeName: (context) => MotorInputView(),
  BoatSeatsInputView.routeName: (context) => BoatSeatsInputView(),
  BoatPhotosInputView.routeName: (context) => BoatPhotosInputView(),
  BoatCreationIntegrationView.routeName: (context) => BoatCreationIntegrationView(),
  BoatPhotosPreviewView.routeName: (context) => BoatPhotosPreviewView(),
  PublishOptionalInformationView.routeName: (context) => PublishOptionalInformationView(),
  OptionalInformationIntegrationView.routeName: (context) => OptionalInformationIntegrationView(),
  ProfilePictureInputView.routeName: (context) => ProfilePictureInputView(),
  IdentityVerificationView.routeName: (context) => IdentityVerificationView(),
  IdentityProofUploadView.routeName: (context) => IdentityProofUploadView(),
  BoatSelectionView.routeName: (context) => BoatSelectionView(),
  TripAddressView.routeName: (context) => TripAddressView(),
  TripDateSelectionView.routeName: (context) => TripDateSelectionView(),
  TripStartTimeView.routeName: (context) => TripStartTimeView(),
  TripEndTimeView.routeName: (context) => TripEndTimeView(),
  FishingTypeSelectionView.routeName: (context) => FishingTypeSelectionView(),
  TripDescriptionView.routeName: (context) => TripDescriptionView(),
  TripLevelSelectionView.routeName: (context) => TripLevelSelectionView(),
  TripParticipantsNumberInputView.routeName: (context) => TripParticipantsNumberInputView(),
  TripPriceInputView.routeName: (context) => TripPriceInputView(),
  AcceptChildrenView.routeName: (context) => AcceptChildrenView(),
  ProvideEquipmentView.routeName: (context) => ProvideEquipmentView(),
  MaxChildrenInputView.routeName: (context) => MaxChildrenInputView(),
  ChildrenSeatPricingView.routeName: (context) => ChildrenSeatPricingView(),
  ChildrenSeatPriceView.routeName: (context) => ChildrenSeatPriceView(),
  EquipmentPricingView.routeName: (context) => EquipmentPricingView(),
  EquipmentPriceView.routeName: (context) => EquipmentPriceView(),
  TripPublishFormVerificationView.routeName: (context) => TripPublishFormVerificationView(),
  PublishFeedbackView.routeName: (context) => PublishFeedbackView(),
  FeedbackSuccessView.routeName: (context) => FeedbackSuccessView(),
};
