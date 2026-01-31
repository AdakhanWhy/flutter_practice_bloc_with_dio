part of 'album_cubit.dart';

@immutable
sealed class AlbumState {}

final class AlbumInitial extends AlbumState {}

final class AlbumLoading extends AlbumState {}

final class AlbumSucces extends AlbumState {
  final List<AlbumModel> album;
  AlbumSucces({required this.album});
}

final class AlbumError extends AlbumState {
  final String error;
  AlbumError({required this.error});
}
