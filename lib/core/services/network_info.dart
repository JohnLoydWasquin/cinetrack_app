// lib/core/services/network_info.dart
//
// PURPOSE
// -------
// Wraps connectivity_plus behind a tiny interface so the rest of the app
// (and tests) don't depend on the package directly. TmdbApiClient checks
// this before every request and throws NoInternetException early instead
// of letting an http call hang and time out.

import 'package:connectivity_plus/connectivity_plus.dart';

abstract class NetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  final Connectivity _connectivity;

  NetworkInfoImpl({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  @override
  Future<bool> get isConnected async {
    final results = await _connectivity.checkConnectivity();
    return !results.contains(ConnectivityResult.none);
  }
}
