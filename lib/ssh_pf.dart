import 'dart:io';

import 'package:args/command_runner.dart';
import 'package:sshpf/commands/activate_command.dart';
import 'package:sshpf/commands/add_command.dart';
import 'package:sshpf/commands/deactivate_command.dart';
import 'package:sshpf/commands/list_command.dart';
import 'package:sshpf/commands/remove_command.dart';

void sshpf(List<String> args) async {
  final runner = CommandRunner('sshpf', 'Controls SSH port forwards');
  runner.addCommand(RemoveCommand());
  runner.addCommand(ListCommand());
  runner.addCommand(AddCommand());
  runner.addCommand(ActivateCommand());
  runner.addCommand(DeactivateCommand());

  try {
    await runner.run(args);
  } on ArgumentError catch (e) {
    print(e.message);
    print('');
    print(runner.usage);
    exit(64);
  }
}
