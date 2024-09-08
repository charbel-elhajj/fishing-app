import 'package:fish_mate/core/cubits/deep_link_cubit.dart';
import 'package:fish_mate/core/cubits/settings_cubit.dart';
import 'package:fish_mate/core/cubits/user_cubit.dart';
import 'package:fish_mate/core/services/authentication_service.dart';
import 'package:fish_mate/core/services/coutry_detection_service.dart';
import 'package:fish_mate/core/services/http_client_service.dart';
import 'package:fish_mate/core/services/local_storage_service.dart';
import 'package:fish_mate/features/chat/data/data_sources/chat_remote_data_source.dart';
import 'package:fish_mate/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:fish_mate/features/chat/domain/repositories/chat_repository.dart';
import 'package:fish_mate/features/chat/domain/usecases/fetch_chats.dart';
import 'package:fish_mate/features/chat/presentation/bloc/chat_main_bloc.dart';
import 'package:fish_mate/features/country_selection/domain/usecases/detect_country.dart';
import 'package:fish_mate/features/login/data/data_sources/login_local_data_source.dart';
import 'package:fish_mate/features/login/data/data_sources/login_remote_data_source.dart';
import 'package:fish_mate/features/login/data/repositories/login_repository_impl.dart';
import 'package:fish_mate/features/login/domain/repositories/login_repository.dart';
import 'package:fish_mate/features/login/domain/usecases/change_password.dart';
import 'package:fish_mate/features/login/domain/usecases/request_email_login.dart';
import 'package:fish_mate/features/login/domain/usecases/request_reset_password.dart';
import 'package:fish_mate/features/login/domain/usecases/send_reset_password_confirmation.dart';
import 'package:fish_mate/features/login/presentation/bloc/email_login_bloc.dart';
import 'package:fish_mate/features/login/presentation/bloc/reset_password_bloc.dart';
import 'package:fish_mate/features/login/presentation/bloc/reset_password_confirmation_bloc.dart';
import 'package:fish_mate/features/login/presentation/bloc/reset_password_validation_bloc.dart';
import 'package:fish_mate/features/profile/data/data_sources/profile_remote_data_source.dart';
import 'package:fish_mate/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:fish_mate/features/profile/domain/repositories/profile_repository.dart';
import 'package:fish_mate/features/profile/domain/usecases/fetch_profile.dart';
import 'package:fish_mate/features/profile/presentation/bloc/profile_menu_bloc.dart';
import 'package:fish_mate/features/publish/data/data_sources/publish_remote_data_source.dart';
import 'package:fish_mate/features/publish/data/repositories/publish_repository_impl.dart';
import 'package:fish_mate/features/publish/domain/repositories/publish_repository.dart';
import 'package:fish_mate/features/signup/data/data_sources/signup_local_data_source.dart';
import 'package:fish_mate/features/signup/data/data_sources/signup_remote_data_source.dart';
import 'package:fish_mate/features/signup/data/repositories/signup_repository_impl.dart';
import 'package:fish_mate/features/signup/domain/repositories/signup_repository.dart';
import 'package:fish_mate/features/signup/domain/usecases/check_email_exists.dart';
import 'package:fish_mate/features/signup/domain/usecases/check_phone_exists.dart';
import 'package:fish_mate/features/signup/domain/usecases/request_signup.dart';
import 'package:fish_mate/features/signup/domain/usecases/retrieve_token.dart';
import 'package:fish_mate/features/signup/domain/usecases/send_email_confirmation.dart';
import 'package:fish_mate/features/signup/domain/usecases/send_phone_confirmation.dart';
import 'package:fish_mate/features/signup/presentation/bloc/birth_date_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/email_confirmation_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/email_signup_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/gender_selection_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/level_selection_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/name_input_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/password_creation_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/phone_confirmation_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/phone_number_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/signup_method_selection_bloc.dart';
import 'package:fish_mate/features/signup/presentation/bloc/signup_submission_bloc.dart';
import 'package:fish_mate/features/trip_search/data/data_sources/trip_search_remote_data_source.dart';
import 'package:fish_mate/features/trip_search/data/repositories/trip_search_repository_impl.dart';
import 'package:fish_mate/features/trip_search/domain/repositories/trip_search_repository.dart';
import 'package:fish_mate/features/trip_search/domain/usecases/fetch_previous_search.dart';
import 'package:fish_mate/features/trip_search/domain/usecases/search_location.dart';
import 'package:fish_mate/features/trip_search/domain/usecases/search_trip.dart';
import 'package:fish_mate/features/trip_search/presentation/bloc/location_search_bloc.dart';
import 'package:fish_mate/features/trip_search/presentation/bloc/search_bloc.dart';
import 'package:fish_mate/features/trip_search/presentation/bloc/search_result_bloc.dart';
import 'package:fish_mate/features/trips/data/data_sources/trips_remote_data_source.dart';
import 'package:fish_mate/features/trips/data/repositories/trips_repository_impl.dart';
import 'package:fish_mate/features/trips/domain/repositories/trips_repository.dart';
import 'package:fish_mate/features/trips/domain/usecases/fetch_trips.dart';
import 'package:fish_mate/features/trips/presentation/bloc/user_trips_bloc.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:get_it/get_it.dart';
import 'package:fish_mate/features/country_selection/presentation/bloc/country_selection_bloc.dart';
import 'package:fish_mate/features/spalsh/presentation/bloc/splash_bloc.dart';

Future<void> init() async {
  const apiUrl = 'http://localhost:8080';

  // Cubit
  GetIt.I.registerLazySingleton(UserCubit.new);
  GetIt.I.registerLazySingleton(SettingsCubit.new);
  GetIt.I.registerLazySingleton(DeepLinkCubit.new);

  // Bloc
  GetIt.I.registerFactory(() => EmailLoginBloc(requestEmailLogin: GetIt.I()));
  GetIt.I.registerFactory(() => ResetPasswordBloc(requestResetPassword: GetIt.I()));
  GetIt.I.registerFactory(SplashBloc.new);
  GetIt.I.registerFactory(() => CountrySelectionBloc(detectCountry: GetIt.I()));
  GetIt.I.registerFactory(
    () => ResetPasswordConfirmationBloc(
      sendResetPasswordConfirmation: GetIt.I(),
      requestResetPassword: GetIt.I(),
    ),
  );
  GetIt.I.registerFactory(() => ResetPasswordValidationBloc(changePassword: GetIt.I()));
  GetIt.I.registerFactory(
    () => SignupMethodSelectionBloc(
      authenticationService: GetIt.I(),
      deepLinkCubit: GetIt.I(),
      retrieveToken: GetIt.I(),
    ),
  );
  GetIt.I.registerFactory(() => EmailSignupBloc(checkEmailExists: GetIt.I(), userCubit: GetIt.I()));
  GetIt.I.registerFactory(() => PhoneNumberBloc(checkPhoneExists: GetIt.I(), userCubit: GetIt.I()));
  GetIt.I.registerFactory(() => EmailConfirmationBloc(sendEamilConfirmation: GetIt.I()));
  GetIt.I.registerFactory(() => PhoneConfirmationBloc(sendEamilConfirmation: GetIt.I()));
  GetIt.I.registerFactory(() => PasswordCreationBloc(userCubit: GetIt.I()));
  GetIt.I.registerFactory(() => NameInputBloc(userCubit: GetIt.I()));
  GetIt.I.registerFactory(() => BirthDateBloc(userCubit: GetIt.I()));
  GetIt.I.registerFactory(() => GenderSelectionBloc(userCubit: GetIt.I()));
  GetIt.I.registerFactory(() => LevelSelectionBloc(userCubit: GetIt.I()));
  GetIt.I.registerFactory(() => SignupSubmissionBloc(userCubit: GetIt.I(), requestSignup: GetIt.I()));
  GetIt.I.registerFactory(() => SearchBloc(settingsCubit: GetIt.I()));
  GetIt.I.registerFactory(() => SearchResultBloc(searchTrip: GetIt.I()));
  GetIt.I.registerFactory(() => LocationSearchBloc(fetchPreviousSearch: GetIt.I(), searchLocation: GetIt.I()));
  GetIt.I.registerFactory(() => UserTripsBloc(fetchTrips: GetIt.I()));
  GetIt.I.registerFactory(() => ProfileMenuBloc(fetchProfile: GetIt.I()));
  GetIt.I.registerFactory(() => ChatMainBloc(fetchChats: GetIt.I()));

  // Use cases
  GetIt.I.registerLazySingleton(() => RequestEmailLogin(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => RequestResetPassword(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => DetectCountry(coutryDetectionService: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SendResetPasswordConfirmation(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => ChangePassword(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => CheckEmailExists(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => CheckPhoneExists(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SendEmailConfirmation(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SendPhoneConfirmation(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => RequestSignup(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => FetchPreviousSearch(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SearchLocation(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => SearchTrip(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => FetchTrips(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => FetchProfile(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => FetchChats(repository: GetIt.I()));
  GetIt.I.registerLazySingleton(() => RetrieveToken(repository: GetIt.I(), authenticationService: GetIt.I()));

  // Repository
  GetIt.I.registerLazySingleton<LoginRepository>(
    () => LoginRepositoryImpl(
      remoteDataSource: GetIt.I(),
      localDataSource: GetIt.I(),
    ),
  );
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
    ),
  );

  // Data sources
  GetIt.I.registerLazySingleton<LoginRemoteDataSource>(
    () => LoginRemoteDataSourceImpl(client: GetIt.I()),
  );
  GetIt.I.registerLazySingleton<LoginLocalDataSource>(
    () => LoginLocalDataSourceImpl(service: GetIt.I()),
  );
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

  //! Core

  // Services
  GetIt.I.registerLazySingleton(() => HttpClientService(url: apiUrl));
  GetIt.I.registerLazySingleton(LocalStorageService.new);
  GetIt.I.registerLazySingleton(CoutryDetectionService.new);
  GetIt.I.registerLazySingleton(() => AuthenticationService(appAuth: GetIt.I()));

  //! External Dependencies
  GetIt.I.registerSingleton<FlutterAppAuth>(FlutterAppAuth());
}
