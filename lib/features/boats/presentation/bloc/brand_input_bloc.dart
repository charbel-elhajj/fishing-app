import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

part 'brand_input_event.dart';
part 'brand_input_state.dart';

class BrandInputBloc extends Bloc<BrandInputEvent, BrandInputState> {
  BrandInputBloc() : super(Loading()) {
    on<PageLoaded>(_onPageLoaded);
    on<BrandSubmitted>(_onBrandSubmitted);
  }

  FutureOr<void> _onBrandSubmitted(BrandSubmitted event, Emitter<BrandInputState> emit) {
    if (state is BrandInputInitial) {
      final currentState = state as BrandInputInitial;
      final isValid = event.formKey.currentState!.validate();

      if (isValid) {
        final request = currentState.request.copyWith(brandAndModel: event.brandAndModel);

        emit(BrandInputSuccess(request: request));
        emit(currentState);
      }
    }
  }

  FutureOr<void> _onPageLoaded(PageLoaded event, Emitter<BrandInputState> emit) {
    emit(BrandInputInitial(request: event.request));
  }
}
