import 'dart:convert';
import 'dart:io';

class PortForward(final String name, final String address, final String destination);

void writeConfig(List<PortForward> forwards) {
  final configFile = File(_configFile);
  configFile.createSync(recursive: true);
  final configJson = forwards
      .map(
        (forward) => {
          'name': forward.name,
          'address': forward.address,
          'destination': forward.destination,
        },
      )
      .toList();
  configFile.writeAsStringSync(JsonEncoder.withIndent('  ').convert(configJson));
}

Map<String, PortForward> readConfig() {
  final configFile = File(_configFile);
  if (!configFile.existsSync()) {
    return {};
  }
  final configJson = jsonDecode(configFile.readAsStringSync()) as List<dynamic>;
  return Map.fromEntries(
    configJson
        .map(
          (forward) => PortForward(
            forward['name'] as String,
            forward['address'] as String,
            forward['destination'] as String,
          ),
        )
        .toList()
        .map((forward) => MapEntry(forward.name, forward)),
  );
}

String get _configFile => '${Platform.environment['HOME']}/.sshpf/config.json';
