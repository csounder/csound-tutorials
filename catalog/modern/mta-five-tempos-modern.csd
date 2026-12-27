<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mta-five-tempos-modern.csd: A Tape that Runs at Five Speeds
// Bill Alves, Richard Boulanger. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// the knobs
gInputLvl@global:k init -3     // Input level, -90 to 0
gkTempo@global:k init 120      // Tempo, 48 to 480
gBeatMultiply@global:k init 3  // Beat multiply, 0.1 to 24
gDryWetMix@global:k init 0.99  // Dry/wet, 0 to 1
gVerbLvl@global:k init 0.65    // Reverb, 0 to 1
gPVSlooperL@global:a init 0
gPVSlooperR@global:a init 0

gRvbL@global:a init 0
gRvbR@global:a init 0

giTempo@global:i = 420

instr Input

  aL:a = diskin2:a("drumloop.aif", 1, 0, 1) // the live input
  aR:a = aL
  vincr gPVSlooperL, aL * ampdbfs(gInputLvl)
  vincr gPVSlooperR, aR * ampdbfs(gInputLvl)
endin

instr PVSlooper                // after Bill Alves
  denorm gPVSlooperL, gPVSlooperR
  gMixIn@global:a = (gPVSlooperL + gPVSlooperR) * 0.5

  amp:k = 2

  ChangeTempo:k = changed(gkTempo)
  ChangeBeatMultiply:k = changed(gBeatMultiply)

  if ChangeTempo=1 then
  reinit UPDATE
  ChangeTempo = 0
  endif
  if ChangeBeatMultiply=1 then
  reinit UPDATE
  ChangeBeatMultiply = 0
  endif

UPDATE:
  iTempo:i = i(gkTempo)
  beat:i = 60 / iTempo
  i3beat:i = beat * i(gBeatMultiply)
  ip3:i = 60
  // printk2 iTempo
  // printk2 i3beat
  rireturn

  env1:k = linseg:k(0.0001, 3 * beat, 0.0001, 1, 1, 363 * beat, 1, 3 * beat, 0.0001)
  env2:k = linseg:k(0.0001, 3 * beat, 0.0001, 1, 1, 363 * beat, 1, 4 * beat, 0.0001)

  flive:f = pvsanal(gMixIn, 1024, 256, 1024, 1)

  handle:i, time:k pvsbuffer flive, ip3

  delay5:k = (time < i3beat ? 0 : i3beat + (time - i3beat) / 1.2)
  fdelay5:f = pvsbufread(delay5, handle)

  delay4:k = (time < i3beat ? 0 : i3beat + (time - i3beat) / 1.5)
  fdelay4:f = pvsbufread(delay4, handle)

  delay3:k = (time < i3beat ? 0 : i3beat + (time - i3beat) / 2)
  fdelay3:f = pvsbufread(delay3, handle)

  delay2:k = (time < i3beat ? 0 : i3beat + (time - i3beat) / 3)
  fdelay2:f = pvsbufread(delay2, handle)

  kdelay1:k = (time < i3beat ? 0 : i3beat + (time - i3beat) / 6)
  fdelay1:f = pvsbufread(kdelay1, handle)

  out5a:a = pvsynth(fdelay5)
  out4a:a = pvsynth(fdelay4)
  out3a:a = pvsynth(fdelay3)
  out2a:a = pvsynth(fdelay2)
  out1a:a = pvsynth(fdelay1)

  out5:a = tone(out5a, 500)
  out4:a = tone(out4a, 500)
  out3:a = tone(out3a, 500)
  out2:a = tone(out2a, 500)
  out1:a = tone(out1a, 500)

  PVmixL:a = butterhp(amp * env2 * (out1 * 0.58) + amp * env1 * (out2 * 0.28 + out3 * 0.72 + out4 * 0.14 + out5 * 0.86) + (0.31 * gMixIn), 65)
  PVmixR:a = butterhp(amp * env2 * (out1 * 0.42) + amp * env1 * (out2 * 0.72 + out3 * 0.28 + out4 * 0.86 + out5 * 0.14) + (0.31 * gMixIn), 65)

  DryWetMix:k = gDryWetMix

  DryWetMixL:a = ntrpol:a(gPVSlooperL, PVmixL, DryWetMix)
  DryWetMixR:a = ntrpol:a(gPVSlooperR, PVmixR, DryWetMix)

  outs (DryWetMixL * 3) * 0.27, (DryWetMixR * 3) * 0.27

  vincr gRvbL, DryWetMixL * gVerbLvl
  vincr gRvbR, DryWetMixR * gVerbLvl
  clear gPVSlooperL, gPVSlooperR

endin

instr Reverb
  denorm gRvbL, gRvbR
  aL:a, aR:a reverbsc gRvbL, gRvbR, 0.95, 5000
  outs aL * 0.27, aR * 0.27
  clear gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i "Input"     0 24
i "PVSlooper" 0 24
i "Reverb"    0 24
e
</CsScore>
</CsoundSynthesizer>
