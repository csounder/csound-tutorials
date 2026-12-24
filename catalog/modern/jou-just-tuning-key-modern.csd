<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-just-tuning-key-modern.csd: Tune the Keyboard and Choose the Key
// Joachim Heintz. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// changing the fixtone and its frequency

gScale@global:i = ftgen(1, 0, -12, -2, 0, -34, -7, 10, -14, 3, -21, -3, -27, -10, 7, -17)

instr 1
  key:i = p4
  vel:i = (p5 / 127 * 0dbfs)
  reftone:k init 0                  // reftone
  shift:i = 12 - (i(reftone) % 12)  // amount of shift the key values for
  ndx:i = (key + shift) % 12        // correct reading
  icent:i = tab_i(ndx, 1)
  freqeq:i = cpsmidinn(key)
  freq:i = freqeq * cent(icent)

  note:a = oscils(vel, freq, 0)
  env:k = linsegr:k(0, 0.1, 1, p3 - 0.1, 1, 0.1, 0)
  outall (note * env) * 0.34
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
