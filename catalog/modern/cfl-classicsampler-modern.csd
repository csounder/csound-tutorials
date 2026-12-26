<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-classicsampler-modern.csd: Classic Sampler
// John Clements. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// john clements 2011 with help from dr. richard boulanger, takahiko tsuchiya, colman o'reilly, and the entire csound community

// grabs string pre-header init via --strset1 ="[my string]" command-line header used in csound~

gLoaded@global:i = 1
gTable@global:i = ftgen(1, 0, 0, 1, "flute.aiff", 0, 0, 1)
gChannels@global:i = 1

instr 1

  // receive number of channels from max

  if gLoaded == 0 then
  turnoff
  igoto EMPTY
  endif
  chnum:i = gChannels

  iamp:i = 1 * p5 / 127

  gain_:k init -12 // Amp gain, -96 to 6
  kgain:k = gain_
  kgain = ampdbfs(kgain)

  atk:i = 0.002  // Attack, 0.002 to 8
  dcy:i = 1      // Decay, 0.002 to 8
  sus:i = 1      // Sustain, 0 to 1
  rel:i = 1      // Release, 0.008 to 12

  ampenv:k = madsr:k(atk, dcy, sus, rel)

  kamp:k = kgain * iamp * ampenv

  pbrng:i = 2    // Pitch bend range, 0 to 12

  cps:k = cpsmidinn(p4)

  base:i = 0     // Base note, -60 to 68
  ifm:i = powoftwo(base / 12)

  kpitch:k = cps * ifm

  if chnum=1 then

  sig:a loscil3 iamp * kamp, kpitch, 1, 261.626
  sigL:a = sig
  sigR:a = sig

  else

  sigL, sigR loscil3 iamp * kamp, kpitch, 1, 261.626

  endif
  outs sigL * 2.8, sigR * 2.8
EMPTY:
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
