import 'package:args/command_runner.dart';
import 'package:sshpf/base/config.dart';
import 'package:sshpf/base/forwards.dart';

class ActivateCommand extends Command {
  @override
  String name = 'activate';
  @override
  String description = 'Activates a port forward.';

  new() {
    argParser.addOption(
      'name',
      abbr: 'n',
      help: 'Name of the port forward configuration to activate.',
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

    activatePortForward(forwards[name]!);

    print('Port forward for "$name" has been activated.');
    print('');
  }
}
