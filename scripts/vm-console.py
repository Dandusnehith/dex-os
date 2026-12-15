"""Send a QEMU monitor command over the test VM's private Unix socket."""
import argparse
import json
import socket
from pathlib import Path


def reply(stream):
    for line in stream:
        message = json.loads(line)
        if "error" in message:
            raise RuntimeError(message["error"])
        if "return" in message:
            return message["return"]
    raise EOFError("QEMU closed the monitor")


def request(stream, command, **arguments):
    message = {"execute": command, "arguments": arguments}
    stream.write(json.dumps(message).encode() + b"\n")
    return reply(stream)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("directory", type=Path)
    parser.add_argument("command", help="e.g. 'info status' or 'sendkey ret'")
    args = parser.parse_args()
    with socket.socket(socket.AF_UNIX) as client:
        client.settimeout(15)
        client.connect(str(args.directory / "qmp.sock"))
        with client.makefile("rwb", buffering=0) as stream:
            if "QMP" not in json.loads(stream.readline()):
                raise RuntimeError("Unexpected monitor greeting")
            request(stream, "qmp_capabilities")
            print(request(stream, "human-monitor-command", **{"command-line": args.command}))
