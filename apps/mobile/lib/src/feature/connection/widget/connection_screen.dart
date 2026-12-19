import 'package:acc_dashboard/src/app/dependencies.dart';
import 'package:acc_dashboard/src/core/palette.dart';
import 'package:acc_dashboard/src/feature/connection/controller/connection_controller.dart';
import 'package:acc_dashboard/src/feature/connection/domain/server_address.dart';
import 'package:acc_dashboard/src/feature/connection/widget/qr_scan_screen.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/dashboard_screen.dart';
import 'package:control/control.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Enter the IP and port of the bridge; the last address is prefilled.
class ConnectionScreen extends StatefulWidget {
  const ConnectionScreen({this.scan = QrScanScreen.scan, super.key});

  /// Opens the QR scanner and returns the scanned text (injected in tests).
  final Future<String?> Function(BuildContext context) scan;

  @override
  State<ConnectionScreen> createState() => _ConnectionScreenState();
}

class _ConnectionScreenState extends State<ConnectionScreen> {
  late final ConnectionController _controller = ConnectionController(
    service: DependenciesScope.of(context).telemetryService,
  )..load();
  final _host = TextEditingController();
  final _port = TextEditingController(text: '$kDefaultBridgePort');
  bool _prefilled = false;

  @override
  void dispose() {
    _controller.dispose();
    _host.dispose();
    _port.dispose();
    super.dispose();
  }

  void _onState(
    BuildContext context,
    ConnectionController _,
    ConnectionFormState previous,
    ConnectionFormState current,
  ) {
    if (current case ConnectionFormReady(:final saved?) when !_prefilled) {
      _prefilled = true;
      _host.text = saved.host;
      _port.text = '${saved.port}';
    }
    if (current is ConnectionFormSubmitted && previous is! ConnectionFormSubmitted) {
      Navigator.of(
        context,
      ).push(MaterialPageRoute<void>(builder: (_) => const DashboardScreen())).whenComplete(_controller.reset);
    }
  }

  void _submit() => _controller.submit(_host.text, _port.text);

  Future<void> _scan() async {
    final text = await widget.scan(context);
    if (text != null && mounted) _controller.submitScanned(text);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: StateConsumer<ConnectionController, ConnectionFormState>(
              controller: _controller,
              listener: _onState,
              builder: (context, state, _) => Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'ACC Dashboard',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Palette.text),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Run acc-bridge or the desktop app on the PC, then scan its QR code or enter the address it shows.',
                    style: TextStyle(color: Palette.textDim),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    key: const ValueKey('host'),
                    controller: _host,
                    enabled: state is! ConnectionFormLoading,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(labelText: 'PC IP address', hintText: '192.168.1.20'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    key: const ValueKey('port'),
                    controller: _port,
                    enabled: state is! ConnectionFormLoading,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onSubmitted: (_) => _submit(),
                    decoration: const InputDecoration(labelText: 'Port'),
                  ),
                  if (state case ConnectionFormReady(:final error?)) ...[
                    const SizedBox(height: 12),
                    Text(error, style: const TextStyle(color: Palette.red)),
                  ],
                  const SizedBox(height: 20),
                  FilledButton(
                    key: const ValueKey('connect'),
                    onPressed: state is ConnectionFormLoading ? null : _submit,
                    child: const Padding(padding: EdgeInsets.all(12), child: Text('Connect')),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    key: const ValueKey('scan'),
                    onPressed: state is ConnectionFormLoading ? null : _scan,
                    icon: const Icon(Icons.qr_code_scanner),
                    label: const Padding(padding: EdgeInsets.all(12), child: Text('Scan QR code')),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
