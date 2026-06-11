import 'package:flutter/material.dart';
import 'package:grpc/grpc.dart';
import 'dart:io' show Platform;
import 'generated/protocol.pbgrpc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Whitelabel gRPC App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Whitelabel Core Models Demo'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String _tenantResponse = 'No data yet';
  String _userResponse = 'No data yet';

  Future<void> _fetchTenant() async {
    final channel = ClientChannel(
      Platform.isAndroid ? '10.0.2.2' : '127.0.0.1',
      port: 50051,
      options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
    final stub = TenantServiceClient(channel);
    try {
      final request = TenantRequest()..tenantId = '1001';
      final response = await stub.getTenant(request);
      setState(() {
        _tenantResponse = 'Tenant: ${response.tenant.name} (${response.tenant.domain})';
      });
    } catch (e) {
      setState(() {
        _tenantResponse = 'Error: $e';
      });
    } finally {
      await channel.shutdown();
    }
  }

  Future<void> _fetchUser() async {
    final channel = ClientChannel(
      Platform.isAndroid ? '10.0.2.2' : '127.0.0.1',
      port: 50052,
      options: const ChannelOptions(credentials: ChannelCredentials.insecure()),
    );
    final stub = UserServiceClient(channel);
    try {
      final request = UserRequest()..userId = 'user_99';
      final response = await stub.getUser(request);
      setState(() {
        _userResponse = 'User: ${response.user.name} <${response.user.email}>';
      });
    } catch (e) {
      setState(() {
        _userResponse = 'Error: $e';
      });
    } finally {
      await channel.shutdown();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Java Service (Port 50051):', style: Theme.of(context).textTheme.titleMedium),
            Text(_tenantResponse, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.blue)),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _fetchTenant,
              child: const Text('Fetch Tenant'),
            ),
            const SizedBox(height: 40),
            Text('Go Service (Port 50052):', style: Theme.of(context).textTheme.titleMedium),
            Text(_userResponse, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.green)),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _fetchUser,
              child: const Text('Fetch User'),
            ),
          ],
        ),
      ),
    );
  }
}
