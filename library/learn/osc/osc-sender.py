# osc-sender.py : sends notes to osc-receiver.csd. It needs nothing but Python.
#   1. csound osc-receiver.csd      2. in another window: python3 osc-sender.py
import random, socket, struct, time

WHERE = ("127.0.0.1", 7770)     # this computer. Or the number of another one


def pad(b):
    return b + bytes(4 - len(b) % 4)


def send(address, *values):
    data = pad(address.encode()) + pad(b"," + b"f" * len(values))
    data += struct.pack(">%df" % len(values), *values)
    door.sendto(data, WHERE)


door = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
for step in range(64):
    send("/synth/filter", step / 63)
    send("/synth/note", 220 * 2 ** (random.choice([0, 3, 5, 7, 10, 12]) / 12), .3)
    time.sleep(.2)
