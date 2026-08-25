import 'dart:io';

import 'package:sshpf/base/config.dart';

void activatePortForward(PortForward forward) {
  Process.start('ssh', ['-L', forward.address, forward.destination, '-N', '-f'], mode: ProcessStartMode.detached);
}

void deactivatePortForward(PortForward forward) {
  ProcessResult result = Process.runSync('ps', ['aux']);

  for (final line in result.stdout.toString().split('\n')) {
    if (line.contains('ssh') && line.contains(forward.address) && line.contains(forward.destination)) {
      final tokens = line.split(' ').where((element) => element.isNotEmpty);
      if (tokens.length > 1) {
        final pid = tokens.elementAt(1);
        Process.runSync('kill', [pid]);
      }
    }
  }
}

bool checkPortForward(PortForward forward) {
  ProcessResult result = Process.runSync('ps', ['aux']);

  for (final line in result.stdout.toString().split('\n')) {
    if (line.contains('ssh') && line.contains(forward.address) && line.contains(forward.destination)) {
      return true;
    }
  }

  return false;
}
