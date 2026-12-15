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
    commands = parser.add_mutually_exclusive_group(required=True)
    commands.add_argument("command", nargs="?", help="e.g. 'info status' or 'sendkey ret'")
    commands.add_argument("--click", nargs=4, type=int, metavar=("X", "Y", "WIDTH", "HEIGHT"))
    args = parser.parse_args()
    with socket.socket(socket.AF_UNIX) as client:
        client.settimeout(15)
        client.connect(str(args.directory / "qmp.sock"))
        with client.makefile("rwb", buffering=0) as stream:
            if "QMP" not in json.loads(stream.readline()):
                raise RuntimeError("Unexpected monitor greeting")
            request(stream, "qmp_capabilities")
            if args.click:
                x, y, width, height = args.click
                if not (0 <= x < width and 0 <= y < height and min(width, height) >= 2):
                    parser.error("Click coordinates must be inside the captured framebuffer")
                request(stream, "input-send-event", events=[
                    {"type": "abs", "data": {"axis": "x", "value": x * 32767 // (width - 1)}},
                    {"type": "abs", "data": {"axis": "y", "value": y * 32767 // (height - 1)}},
                ])
                for down in (True, False):
                    request(stream, "input-send-event", events=[
                        {"type": "btn", "data": {"button": "left", "down": down}}
                    ])
            else:
                print(request(stream, "human-monitor-command", **{"command-line": args.command}))
