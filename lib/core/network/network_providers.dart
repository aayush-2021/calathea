import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'api_client.dart';
import 'connectivity_check.dart';
import 'dio_client.dart';

part 'network_providers.g.dart';

@Riverpod(keepAlive: true)
ConnectivityCheck connectivityCheck(Ref ref) => ConnectivityCheck();

@Riverpod(keepAlive: true)
Dio dio(Ref ref) => buildDioClient();

@Riverpod(keepAlive: true)
ApiClient apiClient(Ref ref) => ApiClient(ref.watch(dioProvider));
