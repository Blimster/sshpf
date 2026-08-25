import 'package:args/command_runner.dart';
import 'package:sshpf/base/config.dart';
import 'package:sshpf/base/forwards.dart';

class DeactivateCommand extends Command {
  @override
  String name = 'deactivate';
  @override
  String description = 'Deactivates a port forward.';

  new() {
    argParser.addOption(
      'name',
      abbr: 'n',
      help: 'Name of the port forward configuration to deactivate.',
      mandatory: false,
    );
  }

  @override
  void run() {
    final name = argResults?['name'];

    final forwards = readConfig();

    if (name != null) {
      if (!forwards.containsKey(name)) {
        print('Port forward configuration with name "$name" does not exist.');
        print('');
        return;
      }

      deactivatePortForward(forwards[name]!);

      print('Port forward for "$name" has been deactivated.');
      print('');
    } else {
      for (final forward in forwards.values) {
        deactivatePortForward(forward);
      }

      print('All port forwards have been deactivated.');
      print('');
    }
  }
}
