import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_practise/models/album_model.dart';

part 'album_state.dart';

class AlbumCubit extends Cubit<AlbumState> {
  AlbumCubit() : super(AlbumInitial());

  final Dio dio = Dio();

  Future<void> getAlbum() async {
    try {
      emit(AlbumLoading());
      Response response = await dio.get(
        'https://69401670993d68afba6aee32.mockapi.io/test',
      );

      final data = (response.data as List)
          .map((e) => AlbumModel.fromJson(e))
          .toList();

      emit(AlbumSucces(album: data));
    } catch (e) {
      emit(AlbumError(error: '$e'));
    }
  }
}
