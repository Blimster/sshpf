import 'package:args/command_runner.dart';
import 'package:sshpf/base/config.dart';
import 'package:sshpf/base/forwards.dart';
import 'package:sshpf/base/terminal.dart';

class ListCommand extends Command {
  @override
  String name = 'list';

  @override
  String description = 'Lists all port forward configurations.';

  new() {
    argParser.addFlag('verbose', abbr: 'v', negatable: false, help: 'Show detailed information.');
  }

  @override
  void run() {
    final verbose = argResults?['verbose'] ?? false;

    final forwards = readConfig();

    printTable([
      ['Name', 'Active', if (verbose) 'Address', if (verbose) 'Destination'],
      for (final forward in forwards.values)
        [
          forward.name,
          if (checkPortForward(forward)) 'true' else 'false',
          if (verbose) forward.address,
          if (verbose) forward.destination,
        ],
    ]);

    print('');
  }
}
