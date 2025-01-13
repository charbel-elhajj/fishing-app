import 'dart:io';

import 'package:click_and_fish/core/widgets/photo_uplad_preview.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_photos_input_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BoatPhotosInputList extends StatelessWidget {
  const BoatPhotosInputList({required this.photos, super.key});

  final List<File> photos;

  @override
  Widget build(BuildContext context) {
    if (photos.isEmpty) {
      return Container();
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32.0),
      child: Material(
        child: ListView.separated(
          separatorBuilder: (_, __) => const SizedBox(height: 16),
          itemBuilder: (_, index) => PhotoUpladPreview(
            photo: photos[index],
            deleteCallback: () => BlocProvider.of<BoatPhotosInputBloc>(context).add(DeleteButtonPressed(index)),
          ),
          itemCount: photos.length,
        ),
      ),
    );
  }
}
