import 'package:args/command_runner.dart';
import 'package:sshpf/base/config.dart';
import 'package:sshpf/base/forwards.dart';

class AddCommand extends Command {
  @override
  String name = 'add';

  @override
  String description = 'Adds a port forward configuration.';

  new() {
    argParser.addOption(
      'name',
      abbr: 'n',
      help: 'Name of the port forward configuration.',
      mandatory: true,
    );
    argParser.addOption(
      'address',
      abbr: 'a',
      help: 'Address of the port forward configuration.',
      mandatory: true,
    );
    argParser.addOption(
      'destination',
      abbr: 'd',
      help: 'Destination of the port forward configuration.',
      mandatory: true,
    );
    argParser.addFlag(
      'activate',
      help: 'Open the port forward after adding it.',
      defaultsTo: false,
    );
    argParser.addFlag(
      'force',
      abbr: 'f',
      help: 'Force adding the port forward configuration even if it already exists.',
      defaultsTo: false,
    );
  }

  @override
  void run() {
    final name = argResults?['name'] as String? ?? '';
    final address = argResults?['address'] as String? ?? '';
    final destination = argResults?['destination'] as String? ?? '';
    final open = argResults?['activate'] as bool? ?? false;
    final force = argResults?['force'] as bool? ?? false;

    final forwards = readConfig();
    if (forwards.containsKey(name) && !force) {
      print('Port forward configuration with name "$name" already exists. Use --force to overwrite.');
      print('');
      return;
    }

    final addressTokens = address.split(':');
    if (addressTokens.length < 2) {
      addressTokens.add('localhost');
    }

    if (addressTokens.length < 3) {
      addressTokens.add(addressTokens[0]);
    }

    final forward = PortForward(name, addressTokens.join(':'), destination);
    forwards[name] = forward;

    writeConfig(forwards.values.toList());

    if (open) {
      activatePortForward(forward);
    }
  }
}
