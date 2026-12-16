"""Send a QEMU monitor command over the test VM's private Unix socket."""
import argparse
import json
import socket
import time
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
    parser.add_argument("--capture", type=Path, help="Capture the framebuffer as PNG after the action")
    parser.add_argument("--settle", type=float, default=0.5, help="UI transition time before capture")
    commands = parser.add_mutually_exclusive_group(required=True)
    commands.add_argument("command", nargs="?", help="e.g. 'info status' or 'sendkey ret'")
    commands.add_argument("--click", nargs=4, type=int, metavar=("X", "Y", "WIDTH", "HEIGHT"))
    commands.add_argument("--type", help="Type a diagnostic command using the US keymap; Enter is separate")
    args = parser.parse_args()
    with socket.socket(socket.AF_UNIX) as client:
        client.settimeout(15)
        client.connect(str(args.directory / "qmp.sock"))
        with client.makefile("rwb", buffering=0) as stream:
            if "QMP" not in json.loads(stream.readline()):
                raise RuntimeError("Unexpected monitor greeting")
            request(stream, "qmp_capabilities")
            if args.type is not None:
                keys = {" ": "spc", "-": "minus", "/": "slash", ".": "dot",
                        ";": "semicolon", "_": "shift-minus", ":": "shift-semicolon",
                        "=": "equal", "|": "shift-backslash", "$": "shift-4",
                        "*": "shift-8", "?": "shift-slash", "&": "shift-7",
                        ">": "shift-dot", "<": "shift-comma"}
                for char in args.type:
                    if char.isascii() and char.isalnum():
                        key = ("shift-" if char.isupper() else "") + char.lower()
                    elif char in keys:
                        key = keys[char]
                    else:
                        parser.error(f"Unsupported key: {char!r}")
                    codes = [{"type": "qcode", "data": code} for code in key.split("-")]
                    events = [{"type": "key", "data": {"key": code, "down": True}} for code in codes]
                    events.extend({"type": "key", "data": {"key": code, "down": False}} for code in reversed(codes))
                    request(stream, "input-send-event", events=events)
                    # Avoid overflowing the emulated keyboard during long commands.
                    time.sleep(0.025)
            elif args.click:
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
            elif args.command:
                print(request(stream, "human-monitor-command", **{"command-line": args.command}))
            if args.capture:
                time.sleep(args.settle)
                request(stream, "screendump", filename=str(args.capture.resolve()), format="png")
