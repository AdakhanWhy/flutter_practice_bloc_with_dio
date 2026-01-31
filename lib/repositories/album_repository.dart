// import 'package:dio/dio.dart';
// import 'package:riverpod_practise/models/album_model.dart';

// final Dio dio = Dio();

// Future<List<AlbumModel>> getAlbum() async {
//   Response response = await dio.get(
//     'https://jsonplaceholder.typicode.com/photos',
//   );

//   return (response.data as List).map((e) => AlbumModel.fromJson(e)).toList();
// }
