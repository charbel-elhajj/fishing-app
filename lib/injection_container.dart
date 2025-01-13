import 'package:click_and_fish/core/cubits/bottom_navigation_bar_cubit.dart';
import 'package:click_and_fish/core/cubits/deep_link_cubit.dart';
import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/cubits/settings_cubit.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/interceptors/http_interceptor.dart';
import 'package:click_and_fish/core/services/address_search_service.dart';
import 'package:click_and_fish/core/services/authentication_service.dart';
import 'package:click_and_fish/core/services/coutry_detection_service.dart';
import 'package:click_and_fish/core/services/http_client_service.dart';
import 'package:click_and_fish/core/services/local_storage_service.dart';
import 'package:click_and_fish/core/services/location_service.dart';
import 'package:click_and_fish/features/boats/data/data_sources/boats_remote_data_source.dart';
import 'package:click_and_fish/features/boats/data/repositories/boats_repository_impl.dart';
import 'package:click_and_fish/features/boats/domain/repositories/boats_repository.dart';
import 'package:click_and_fish/features/boats/domain/usecases/fetch_boat_types.dart';
import 'package:click_and_fish/features/boats/domain/usecases/submit_boat.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_creation_integration_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_length_input_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_photos_input_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_photos_preview_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_type_selection_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_year_input_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/brand_input_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/motor_input_bloc.dart';
import 'package:click_and_fish/features/chat/data/data_sources/chat_remote_data_source.dart';
import 'package:click_and_fish/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:click_and_fish/features/chat/domain/repositories/chat_repository.dart';
import 'package:click_and_fish/features/chat/domain/usecases/fetch_chats.dart';
import 'package:click_and_fish/features/chat/presentation/bloc/chat_main_bloc.dart';
import 'package:click_and_fish/features/connection/domain/usecases/retrieve_signup_token.dart';
import 'package:click_and_fish/features/connection/domain/usecases/retrieve_login_token.dart';
import 'package:click_and_fish/features/connection/domain/usecases/signin_with_facebook.dart';
import 'package:click_and_fish/features/connection/domain/usecases/signin_with_google.dart';
import 'package:click_and_fish/features/connection/presentation/bloc/connection_method_bloc.dart';
import 'package:click_and_fish/features/country_selection/domain/usecases/detect_country.dart';
import 'package:click_and_fish/features/profile/data/data_sources/profile_remote_data_source.dart';
import 'package:click_and_fish/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:click_and_fish/features/profile/domain/repositories/profile_repository.dart';
import 'package:click_and_fish/features/profile/domain/usecases/delete_account.dart';
import 'package:click_and_fish/features/profile/domain/usecases/fetch_profile.dart';
import 'package:click_and_fish/features/profile/domain/usecases/log_out.dart';
import 'package:click_and_fish/features/profile/domain/usecases/submit_identity_proof.dart';
import 'package:click_and_fish/features/profile/domain/usecases/submit_profile_picture.dart';
import 'package:click_and_fish/features/profile/presentation/bloc/identity_proof_upload_bloc.dart';
import 'package:click_and_fish/features/profile/presentation/bloc/identity_verification_bloc.dart';
import 'package:click_and_fish/features/profile/presentation/bloc/optional_information_integration_bloc.dart';
import 'package:click_and_fish/features/profile/presentation/bloc/profile_menu_bloc.dart';
import 'package:click_and_fish/features/profile/presentation/bloc/profile_picture_input_bloc.dart';
import 'package:click_and_fish/features/publish/data/data_sources/publish_local_data_source.dart';
import 'package:click_and_fish/features/publish/data/data_sources/publish_remote_data_source.dart';
import 'package:click_and_fish/features/publish/data/repositories/publish_repository_impl.dart';
import 'package:click_and_fish/features/publish/domain/repositories/publish_repository.dart';
import 'package:click_and_fish/features/publish/domain/usecases/check_optional_information.dart';
import 'package:click_and_fish/features/publish/domain/usecases/fetch_fishing_types.dart';
import 'package:click_and_fish/features/publish/domain/usecases/mark_optional_information.dart';
import 'package:click_and_fish/features/publish/domain/usecases/search_address.dart';
import 'package:click_and_fish/features/publish/domain/usecases/submit_feedback.dart';
import 'package:click_and_fish/features/publish/domain/usecases/submit_trip_form.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/boat_selection_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/fishing_type_selection_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_feedback_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_information_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_integration_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_mandatory_information_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_optional_information_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/trip_address_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/trip_end_time_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/trip_level_selection_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/trip_publish_form_verification_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/trip_start_time_bloc.dart';
import 'package:click_and_fish/features/signup/data/data_sources/signup_local_data_source.dart';
import 'package:click_and_fish/features/signup/data/data_sources/signup_remote_data_source.dart';
import 'package:click_and_fish/features/signup/data/repositories/signup_repository_impl.dart';
import 'package:click_and_fish/features/signup/domain/repositories/signup_repository.dart';
import 'package:click_and_fish/features/signup/domain/usecases/request_signup.dart';
import 'package:click_and_fish/features/signup/domain/usecases/retrieve_user.dart';
import 'package:click_and_fish/features/signup/domain/usecases/retrieve_user_details.dart';
import 'package:click_and_fish/features/signup/domain/usecases/send_confirmation_sms.dart';
import 'package:click_and_fish/features/signup/domain/usecases/send_email_confirmation.dart';
import 'package:click_and_fish/features/signup/domain/usecases/send_phone_confirmation.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/birth_date_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/email_confirmation_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/gender_selection_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/level_selection_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/mandatory_information_integration_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/name_input_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/agreements_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/phone_confirmation_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/phone_number_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/signup_integration_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/signup_submission_bloc.dart';
import 'package:click_and_fish/features/splash/domain/usecases/check_valid_token.dart';
import 'package:click_and_fish/features/trip_search/data/data_sources/trip_search_remote_data_source.dart';
import 'package:click_and_fish/features/trip_search/data/repositories/trip_search_repository_impl.dart';
import 'package:click_and_fish/features/trip_search/domain/repositories/trip_search_repository.dart';
import 'package:click_and_fish/features/trip_search/domain/usecases/fetch_previous_search.dart';
import 'package:click_and_fish/features/trip_search/domain/usecases/search_location.dart';
import 'package:click_and_fish/features/trip_search/domain/usecases/search_trip.dart';
import 'package:click_and_fish/features/trip_search/presentation/bloc/location_search_bloc.dart';
import 'package:click_and_fish/features/trip_search/presentation/bloc/search_bloc.dart';
import 'package:click_and_fish/features/trip_search/presentation/bloc/search_result_bloc.dart';
import 'package:click_and_fish/features/trips/data/data_sources/trips_remote_data_source.dart';
import 'package:click_and_fish/features/trips/data/repositories/trips_repository_impl.dart';
import 'package:click_and_fish/features/trips/domain/repositories/trips_repository.dart';
import 'package:click_and_fish/features/trips/domain/usecases/fetch_trips.dart';
import 'package:click_and_fish/features/trips/presentation/bloc/user_trips_bloc.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:click_and_fish/features/country_selection/presentation/bloc/country_selection_bloc.dart';
import 'package:click_and_fish/features/splash/presentation/bloc/splash_bloc.dart';

Future<void> init() async {
  final ssoIssuer = dotenv.get('SSO_ISSUER');
  final ssoSecret = dotenv.get('SSO_SECRET');
  final apiUrl = dotenv.get('API_URL');

  // Cubit
  GetIt.I.registerLazySingleton(() => UserCubit(authenticationService: GetIt.I()));
  GetIt.I.registerLazySingleton(SettingsCubit.new);
  GetIt.I.registerLazySingleton(DeepLinkCubit.new);
  GetIt.I.registerLazySingleton(BottomNavigationBarCubit.new);
  GetIt.I.registerLazySingleton(
    () => RedirectionCubit(
      authenticationService: GetIt.I(),
      userCubit: GetIt.I(),
    ),
  );

  // Bloc
  GetIt.I.registerFactory(() => SplashBloc(checkValidToken: GetIt.I()));
  GetIt.I.registerFactory(() => CountrySelectionBloc(detectCountry: GetIt.I(), settingsCubit: GetIt.I()));
  GetIt.I.registerFactory(() => PhoneNumberBloc(sendConfirmationSms: GetIt.I(), userCubit: GetIt.I()));
  GetIt.I.registerFactory(
    () => PhoneConfirmationBloc(
      sendPhoneConfirmation: GetIt.I(),
      sendConfirmationSms: GetIt.I(),
    ),
  );
  GetIt.I.registerFactory(
    () => NameInputBloc(
      userCubit: GetIt.I(),
      settingsCubit: GetIt.I(),
      authenticationService: GetIt.I(),
    ),
  );
  GetIt.I.registerFactory(() => BirthDateBloc(userCubit: GetIt.I()));
  GetIt.I.registerFactory(() => GenderSelectionBloc(userCubit: GetIt.I()));
  GetIt.I.registerFactory(() => LevelSelectionBloc(userCubit: GetIt.I()));
  GetIt.I.registerFactory(() => SignupSubmissionBloc(userCubit: GetIt.I(), requestSignup: GetIt.I()));
  GetIt.I.registerFactory(() => SearchBloc(settingsCubit: GetIt.I()));
  GetIt.I.registerFactory(() => SearchResultBloc(searchTrip: GetIt.I()));
  GetIt.I.registerFactory(() => LocationSearchBloc(fetchPreviousSearch: GetIt.I(), searchLocation: GetIt.I()));
  GetIt.I.registerFactory(() => UserTripsBloc(fetchTrips: GetIt.I()));
  GetIt.I.registerFactory(() => ProfileMenuBloc(fetchProfile: GetIt.I(), logOut: GetIt.I(), deleteAccount: GetIt.I()));
  GetIt.I.registerFactory(() => ChatMainBloc(fetchChats: GetIt.I()));
  GetIt.I.registerFactory(
    () => SignupIntegrationBloc(
      userCubit: GetIt.I(),
      settingsCubit: GetIt.I(),
      retrieveUserDetails: GetIt.I(),
    ),
  );
  GetIt.I.registerFactory(() => AgreementsBloc(userCubit: GetIt.I()));
  GetIt.I.registerFactory(
    () => ConnectionMethodBloc(
      retrieveLoginToken: GetIt.I(),
      retrieveSignupToken: GetIt.I(),
      signinWithGoogle: GetIt.I(),
      signinWithFacebook: GetIt.I(),
    ),
  );
  GetIt.I.registerFactory(
    () => PublishIntegrationBloc(
      authenticationService: GetIt.I(),
      userCubit: GetIt.I(),
      redirectionCubit: GetIt.I(),
      checkOptionalInformation: GetIt.I(),
      bottomNavigationBarCubit: GetIt.I(),
    ),
  );
  GetIt.I.registerFactory(
    () => PublishMandatoryInformationBloc(
      authenticationService: GetIt.I(),
      userCubit: GetIt.I(),
      redirectionCubit: GetIt.I(),
    ),
  );
  GetIt.I.registerFactory(
    () => PublishOptionalInformationBloc(
      userCubit: GetIt.I(),
      redirectionCubit: GetIt.I(),
      markOptionalInformation: GetIt.I(),
      checkOptionalInformation: GetIt.I(),
    ),
  );
  GetIt.I.registerFactory(
    () => MandatoryInformationIntegrationBloc(
      authenticationService: GetIt.I(),
      userCubit: GetIt.I(),
      retrieveUserDetails: GetIt.I(),
    ),
  );
  GetIt.I.registerFactory(
    () => EmailConfirmationBloc(
      authenticationService: GetIt.I(),
      sendEmailConfirmation: GetIt.I(),
    ),
  );
  GetIt.I.registerFactory(() => BoatTypeSelectionBloc(fetchBoatTypes: GetIt.I()));
  GetIt.I.registerFactory(BrandInputBloc.new);
  GetIt.I.registerFactory(BoatYearInputBloc.new);
  GetIt.I.registerFactory(BoatLengthInputBloc.new);
  GetIt.I.registerFactory(MotorInputBloc.new);
  GetIt.I.registerFactory(BoatPhotosInputBloc.new);
  GetIt.I.registerFactory(BoatPhotosPreviewBloc.new);
  GetIt.I.registerFactory(() => BoatCreationIntegrationBloc(submitBoat: GetIt.I()));
  GetIt.I.registerFactory(
    () => OptionalInformationIntegrationBloc(
      userCubit: GetIt.I(),
      retrieveUserDetails: GetIt.I(),
    ),
  );
  GetIt.I.registerFactory(() => ProfilePictureInputBloc(submitProfilePicture: GetIt.I()));
  GetIt.I.registerFactory(() => IdentityVerificationBloc(userCubit: GetIt.I()));
  GetIt.I.registerFactory(() => IdentityProofUploadBloc(submitIdentityProof: GetIt.I()));
  GetIt.I.registerFactory(() => BoatSelectionBloc(userCubit: GetIt.I(), retrieveUserDetails: GetIt.I()));
  GetIt.I.registerFactory(() => TripAddressBloc(searchAddress: GetIt.I()));
  GetIt.I.registerFactory(TripStartTimeBloc.new);
  GetIt.I.registerFactory(TripEndTimeBloc.new);
  GetIt.I.registerFactory(() => FishingTypeSelectionBloc(fetchFishingTypes: GetIt.I()));
  GetIt.I.registerFactory(TripLevelSelectionBloc.new);
  GetIt.I.registerFactory(TripPublishFormVerificationBloc.new);
  GetIt.I.registerFactory(() => PublishInformationBloc(submitTripForm: GetIt.I()));
  GetIt.I.registerFactory(() => PublishFeedbackBloc(submitFeedback: GetIt.I()));

  // Use cases
  GetIt.I.registerLazySingleton(() => DetectCountry(locationService: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SendPhoneConfirmation(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => RequestSignup(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => FetchPreviousSearch(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SearchLocation(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SearchTrip(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => FetchTrips(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => FetchProfile(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => FetchChats(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => RetrieveUser(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => RetrieveUserDetails(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => CheckValidToken(authenticationService: GetIt.I()));
  GetIt.I.registerLazySingleton(() => LogOut(authenticationService: GetIt.I()));
  GetIt.I.registerLazySingleton(() => RetrieveSignupToken(authenticationService: GetIt.I()));
  GetIt.I.registerLazySingleton(() => RetrieveLoginToken(authenticationService: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SigninWithGoogle(authenticationService: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SigninWithFacebook(authenticationService: GetIt.I()));
  GetIt.I.registerLazySingleton(() => DeleteAccount(authenticationService: GetIt.I(), profileRepository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SendEmailConfirmation(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SendConfirmationSms(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => FetchBoatTypes(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SubmitBoat(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => MarkOptionalInformation(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => CheckOptionalInformation(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SubmitProfilePicture(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SubmitIdentityProof(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SearchAddress(addressSearchService: GetIt.I()));
  GetIt.I.registerLazySingleton(() => FetchFishingTypes(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SubmitTripForm(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SubmitFeedback(repository: GetIt.I()));

  // Repositories
  GetIt.I.registerLazySingleton<SignupRepository>(
    () => SignupRepositoryImpl(
      remoteDataSource: GetIt.I(),
      localDataSource: GetIt.I(),
    ),
  );
  GetIt.I.registerLazySingleton<TripSearchRepository>(
    () => TripSearchRepositoryImpl(
      remoteDataSource: GetIt.I(),
    ),
  );
  GetIt.I.registerLazySingleton<TripsRepository>(
    () => TripsRepositoryImpl(
      remoteDataSource: GetIt.I(),
    ),
  );
  GetIt.I.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      remoteDataSource: GetIt.I(),
    ),
  );
  GetIt.I.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(
      remoteDataSource: GetIt.I(),
    ),
  );
  GetIt.I.registerLazySingleton<PublishRepository>(
    () => PublishRepositoryImpl(
      remoteDataSource: GetIt.I(),
      localDataSource: GetIt.I(),
    ),
  );
  GetIt.I.registerLazySingleton<BoatsRepository>(
    () => BoatsRepositoryImpl(
      remoteDataSource: GetIt.I(),
    ),
  );

  // Data sources
  GetIt.I.registerLazySingleton<SignupRemoteDataSource>(
    () => SignupRemoteDataSourceImpl(client: GetIt.I()),
  );
  GetIt.I.registerLazySingleton<SignupLocalDataSource>(
    () => SignupLocalDataSourceImpl(service: GetIt.I()),
  );
  GetIt.I.registerLazySingleton<TripSearchRemoteDataSource>(
    () => TripSearchRemoteDataSourceImpl(client: GetIt.I()),
  );
  GetIt.I.registerLazySingleton<TripsRemoteDataSource>(
    () => TripsRemoteDataSourceImpl(client: GetIt.I()),
  );
  GetIt.I.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(client: GetIt.I()),
  );
  GetIt.I.registerLazySingleton<ChatRemoteDataSource>(
    () => ChatRemoteDataSourceImpl(client: GetIt.I()),
  );
  GetIt.I.registerLazySingleton<PublishRemoteDataSource>(
    () => PublishRemoteDataSourceImpl(client: GetIt.I()),
  );
  GetIt.I.registerLazySingleton<PublishLocalDataSource>(
    () => PublishLocalDataSourceImpl(service: GetIt.I()),
  );
  GetIt.I.registerLazySingleton<BoatsRemoteDataSource>(
    () => BoatsRemoteDataSourceImpl(client: GetIt.I()),
  );

  //! Core

  // Interceptors
  GetIt.I.registerLazySingleton<HttpInterceptor>(() => HttpInterceptor(redirectionCubit: GetIt.I()));

  // Services
  GetIt.I.registerLazySingleton(
    () => HttpClientService(
      url: apiUrl,
      authenticationService: GetIt.I(),
      interceptors: [GetIt.I<HttpInterceptor>()],
    ),
  );
  GetIt.I.registerLazySingleton(LocalStorageService.new);
  GetIt.I.registerLazySingleton(CoutryDetectionService.new);
  GetIt.I.registerLazySingleton(
    () => AuthenticationService(
      appAuth: GetIt.I(),
      localStorageService: GetIt.I(),
      ssoIssuer: ssoIssuer,
      clientSecret: ssoSecret,
    ),
  );
  GetIt.I.registerLazySingleton(LocationService.new);
  GetIt.I.registerLazySingleton(() => AddressSearchService(client: GetIt.I()));

  //! External Dependencies
  GetIt.I.registerSingleton<FlutterAppAuth>(FlutterAppAuth());
}
