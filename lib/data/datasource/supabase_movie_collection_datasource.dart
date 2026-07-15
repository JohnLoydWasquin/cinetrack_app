// lib/data/datasource/supabase_movie_collection_datasource.dart
//
// PURPOSE
// -------
// Watchlist and Favorites are structurally identical (same columns, same
// RLS pattern, same CRUD) — the only difference is which table they hit.
// Rather than duplicate the same Supabase query code in two repository
// implementations, both delegate to one instance of this class,
// parameterized by table name.

import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import 'package:cinetrack/core/utils/app_exceptions.dart';
import 'package:cinetrack/domain/entities/movie_entity.dart';

class SupabaseMovieCollectionDataSource {
  final String tableName;

  SupabaseMovieCollectionDataSource({required this.tableName});

  supabase.SupabaseClient get _client => supabase.Supabase.instance.client;

  String get _userId {
    final id = _client.auth.currentUser?.id;
    if (id == null) {
      throw const AppException('You need to be logged in to do that.');
    }
    return id;
  }

  Future<List<MovieEntity>> getAll() async {
    try {
      final rows = await _client
          .from(tableName)
          .select()
          .eq('user_id', _userId)
          .order('added_at', ascending: false);

      return (rows as List)
          .map((row) => _rowToMovieEntity(row as Map<String, dynamic>))
          .toList();
    } on supabase.PostgrestException catch (e) {
      throw AppException(e.message);
    }
  }

  Future<void> add(MovieEntity movie) async {
    try {
      await _client.from(tableName).upsert({
        'user_id': _userId,
        'movie_id': movie.id,
        'title': movie.title,
        'poster_path': movie.posterPath,
        'vote_average': movie.voteAverage,
        'release_date': movie.releaseDate,
      }, onConflict: 'user_id,movie_id');
    } on supabase.PostgrestException catch (e) {
      throw AppException(e.message);
    }
  }

  Future<void> remove(int movieId) async {
    try {
      await _client
          .from(tableName)
          .delete()
          .eq('user_id', _userId)
          .eq('movie_id', movieId);
    } on supabase.PostgrestException catch (e) {
      throw AppException(e.message);
    }
  }

  Future<bool> contains(int movieId) async {
    try {
      final rows = await _client
          .from(tableName)
          .select('movie_id')
          .eq('user_id', _userId)
          .eq('movie_id', movieId)
          .limit(1);
      return (rows as List).isNotEmpty;
    } on supabase.PostgrestException catch (e) {
      throw AppException(e.message);
    }
  }

  MovieEntity _rowToMovieEntity(Map<String, dynamic> row) {
    return MovieEntity(
      id: row['movie_id'] as int,
      title: row['title'] as String? ?? 'Untitled',
      overview: '',
      releaseDate: row['release_date'] as String? ?? '',
      voteAverage: (row['vote_average'] as num?)?.toDouble() ?? 0.0,
      voteCount: 0,
      popularity: 0.0,
      posterPath: row['poster_path'] as String?,
    );
  }
}
