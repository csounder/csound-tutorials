<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-pangelis-modern.csd: Pangelis
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

alwayson 1
alwayson 999
gsine@global:i = ftgen(0, 0, 4096, 10, 1)

grvbL@global:a init 0
grvbR@global:a init 0

maxalloc 1, 12
instr 1999      // the end
  event_i "e", 0, 7
endin

instr 1         // Pangelis
  amp:i = 0.2
  cps:i = cpsmidinn(p4)

  bend:k = linseg:k(1, 6, 0.75)
  bend = port(bend, 0.001)

  // vibratro level CC 12
  lev:k init 0  // controller 12, 0 to 0.02
  // manual bend amount CC 11
  bend2:k init 1 // controller 11, 1 to 1.3
  // modulation index CC 14
  mod:k init 1  // controller 14, 1 to 5
  // attack time CC 13
  atk:i = 0.01  // controller 13, 0.01 to 1.1
  vib:k = oscil:k(lev, 5, gsine)
  jit:k = jitter(0.002, 6, 3)
  env:k = expsegr:k(0.1, atk, 1, 2, 0.0001, 2, 0.0001)
  a1:a = foscil(amp * env, cps * bend * (1 + jit) * (1 + vib) * bend2, 2, 3, env * mod, gsine)
  outs a1, a1
  grvbL = grvbL + (a1 * 0.5)
  grvbR = grvbR + (a1 * 0.5)
endin

instr 999       // reverb
  // reverb level 18
  rev:k init 1  // controller 18, 0 to 1
  aL:a, aR:a reverbsc grvbL, grvbR, 0.95, 15000
  outs aL * rev, aR * rev
  grvbL = 0
  grvbR = 0
endin
</CsInstruments>
<CsScore>
i 1999 0 7  // stops after 7 seconds
t 0 180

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
</CsScore>
</CsoundSynthesizer>
