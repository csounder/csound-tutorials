<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-hydrogen-modern.csd: The Sound of Hydrogen
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsine@global:i = ftgen(1, 0, 4096, 10, 1)

// Lyman series
instr 1
  amp:k = ampdbfs(-25)
  freq:k = 440 * (1 - 1 / p4^2)
  sig:a = oscil:a(amp, freq, 1)
  outs sig, sig
endin

// Balmer series
instr 2
  amp:k = ampdbfs(-25)
  freq:k = 440 * (1 / 4 - 1 / (p4 + 1)^2)
  sig:a = oscil:a(amp, freq, 1)
  outs sig, sig
endin
</CsInstruments>
<CsScore>
// repeat & increment INC from 0 to 9
{9 INC
i 1 0 3 [2 + $INC]
}

{9 INC
i 2 0 3 [2 + $INC]
}
</CsScore>
</CsoundSynthesizer>
