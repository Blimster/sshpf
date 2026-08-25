import 'package:args/command_runner.dart';
import 'package:sshpf/base/config.dart';

class RemoveCommand extends Command {
  @override
  String name = 'remove';

  @override
  String description = 'Removes a port forward configuration.';

  new() {
    argParser.addOption(
      'name',
      abbr: 'n',
      help: 'Name of the port forward configuration to remove.',
      mandatory: true,
    );
  }

  @override
  void run() {
    final name = argResults?['name'] ?? '';

    final forwards = readConfig();
    if (!forwards.containsKey(name)) {
      print('Port forward configuration with name "$name" does not exist.');
      print('');
      return;
    }

    forwards.remove(name);
    writeConfig(forwards.values.toList());

    print('Port forward configuration with name "$name" has been removed.');
    print('');
  }
}
