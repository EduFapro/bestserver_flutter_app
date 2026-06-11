// This is a generated file - do not edit.
//
// Generated from protocol.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'protocol.pb.dart' as $0;

export 'protocol.pb.dart';

/// Service Handled by Go
@$pb.GrpcServiceName('whitelabel.UserService')
class UserServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  UserServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.UserResponse> getUser(
    $0.UserRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getUser, request, options: options);
  }

  // method descriptors

  static final _$getUser = $grpc.ClientMethod<$0.UserRequest, $0.UserResponse>(
      '/whitelabel.UserService/GetUser',
      ($0.UserRequest value) => value.writeToBuffer(),
      $0.UserResponse.fromBuffer);
}

@$pb.GrpcServiceName('whitelabel.UserService')
abstract class UserServiceBase extends $grpc.Service {
  $core.String get $name => 'whitelabel.UserService';

  UserServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.UserRequest, $0.UserResponse>(
        'GetUser',
        getUser_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UserRequest.fromBuffer(value),
        ($0.UserResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.UserResponse> getUser_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.UserRequest> $request) async {
    return getUser($call, await $request);
  }

  $async.Future<$0.UserResponse> getUser(
      $grpc.ServiceCall call, $0.UserRequest request);
}

/// Services Handled by Java
@$pb.GrpcServiceName('whitelabel.TenantService')
class TenantServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  TenantServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.TenantResponse> getTenant(
    $0.TenantRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getTenant, request, options: options);
  }

  // method descriptors

  static final _$getTenant =
      $grpc.ClientMethod<$0.TenantRequest, $0.TenantResponse>(
          '/whitelabel.TenantService/GetTenant',
          ($0.TenantRequest value) => value.writeToBuffer(),
          $0.TenantResponse.fromBuffer);
}

@$pb.GrpcServiceName('whitelabel.TenantService')
abstract class TenantServiceBase extends $grpc.Service {
  $core.String get $name => 'whitelabel.TenantService';

  TenantServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.TenantRequest, $0.TenantResponse>(
        'GetTenant',
        getTenant_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.TenantRequest.fromBuffer(value),
        ($0.TenantResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.TenantResponse> getTenant_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.TenantRequest> $request) async {
    return getTenant($call, await $request);
  }

  $async.Future<$0.TenantResponse> getTenant(
      $grpc.ServiceCall call, $0.TenantRequest request);
}

@$pb.GrpcServiceName('whitelabel.ConfigService')
class ConfigServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  ConfigServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.ConfigResponse> getConfig(
    $0.ConfigRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getConfig, request, options: options);
  }

  // method descriptors

  static final _$getConfig =
      $grpc.ClientMethod<$0.ConfigRequest, $0.ConfigResponse>(
          '/whitelabel.ConfigService/GetConfig',
          ($0.ConfigRequest value) => value.writeToBuffer(),
          $0.ConfigResponse.fromBuffer);
}

@$pb.GrpcServiceName('whitelabel.ConfigService')
abstract class ConfigServiceBase extends $grpc.Service {
  $core.String get $name => 'whitelabel.ConfigService';

  ConfigServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.ConfigRequest, $0.ConfigResponse>(
        'GetConfig',
        getConfig_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.ConfigRequest.fromBuffer(value),
        ($0.ConfigResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.ConfigResponse> getConfig_Pre(
      $grpc.ServiceCall $call, $async.Future<$0.ConfigRequest> $request) async {
    return getConfig($call, await $request);
  }

  $async.Future<$0.ConfigResponse> getConfig(
      $grpc.ServiceCall call, $0.ConfigRequest request);
}
