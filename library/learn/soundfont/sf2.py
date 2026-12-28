"""A SoundFont is a RIFF file: the sounds in one long row, and nine lists that say who plays what. By Dr.B & Dr.C"""
import struct, array

def make(path, name, samples, instruments, presets):
    """samples:     [(name, 16-bit numbers, rate, key, loop start, loop end)]     no loop: 0, 0
       instruments: [(name, [(lowest key, highest key, softest, hardest, sample, loop?)])]
       presets:     [(name, program, bank, instrument)]"""
    chunk = lambda tag, data: tag + struct.pack("<I", len(data)) + data + b"\0" * (len(data) & 1)
    text  = lambda s, n: s.encode("ascii")[:n - 1].ljust(n, b"\0")
    row, shdr = array.array("h"), b""
    for n, x, rate, key, a, b in samples:
        at = len(row)
        row.extend(x); row.extend([0] * 46)                  # 46 zeros between two sounds
        shdr += text(n, 20) + struct.pack("<IIIIIBbHH", at, at + len(x), at + a, at + b, rate, key, 0, 0, 1)
    shdr += text("EOS", 20) + bytes(26)
    inst = ibag = igen = phdr = pbag = pgen = b""
    gen = lambda op, v: struct.pack("<HH", op, v & 65535)
    for n, zones in instruments:
        inst += text(n, 20) + struct.pack("<H", len(ibag) // 4)
        for lo, hi, soft, hard, s, loop in zones:
            ibag += struct.pack("<HH", len(igen) // 4, 0)
            igen += gen(43, lo | hi << 8) + gen(44, soft | hard << 8) + gen(54, 1 if loop else 0) + gen(53, s)
    inst += text("EOI", 20) + struct.pack("<H", len(ibag) // 4)
    ibag += struct.pack("<HH", len(igen) // 4, 0); igen += bytes(4)
    for n, prog, bank, i in sorted(presets, key=lambda p: (p[2], p[1])):
        phdr += text(n, 20) + struct.pack("<HHHIII", prog, bank, len(pbag) // 4, 0, 0, 0)
        pbag += struct.pack("<HH", len(pgen) // 4, 0)
        pgen += gen(41, i)                                    # this preset is that instrument
    phdr += text("EOP", 20) + struct.pack("<HHHIII", 0, 0, len(pbag) // 4, 0, 0, 0)
    pbag += struct.pack("<HH", len(pgen) // 4, 0); pgen += bytes(4)
    info = chunk(b"ifil", struct.pack("<HH", 2, 1)) + chunk(b"isng", b"EMU8000\0") + chunk(b"INAM", text(name, 32)) + chunk(b"ICOP", text("Dr.B & Dr.C, CC BY", 32))
    pdta = b"".join(chunk(t, d) for t, d in [(b"phdr", phdr), (b"pbag", pbag), (b"pmod", bytes(10)), (b"pgen", pgen), (b"inst", inst), (b"ibag", ibag), (b"imod", bytes(10)), (b"igen", igen), (b"shdr", shdr)])
    lst  = lambda t, d: chunk(b"LIST", t + d)
    body = b"sfbk" + lst(b"INFO", info) + lst(b"sdta", chunk(b"smpl", row.tobytes())) + lst(b"pdta", pdta)
    open(path, "wb").write(chunk(b"RIFF", body))
