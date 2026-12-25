<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-diskinsampler-modern.csd: Diskin Sampler
// Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

seed 0

instr 1

  chnum:i = 1    // ichnum
  offset:i = 0   // ioffset
  offset = offset / 1000

  gain_:k init -12 // kgain
  kgain:k = gain_
  kgain = ampdbfs(kgain)

  ampvel:i = 1 * p5 / 127

  atk:i = 0.002  // iatk
  dcy:i = 0.002  // idcy
  sus:i = 1      // isus
  rel:i = 0.008  // irel
  ampenv:k = madsr:k(atk, dcy, sus, rel)

  amp:k = kgain * ampvel * ampenv

  notenum:i = p4
  base:i = 60    // ibase
  ifm:i = powoftwo((notenum - base) / 12)

  kpb:k init 0

  pbrng:i = 2    // ipbrng
  kpb = powoftwo(kpb * pbrng / 12)

  kpitch:k = ifm * kpb

  Sfile:S = strcpy("flute.aiff")
  if chnum=1 then
  sig:a = diskin2:a(Sfile, kpitch, offset)
  sigL:a = sig
  sigR:a = sig
  else
  sigL, sigR diskin2 Sfile, kpitch, offset
  endif

  sigL = sigL * amp
  sigR = sigR * amp
  outs sigL * 9.3, sigR * 9.3

endin
</CsInstruments>
<CsScore>
t 0 120  // BPM
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
