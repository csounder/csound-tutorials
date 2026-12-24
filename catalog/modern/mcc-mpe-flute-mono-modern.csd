<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-mpe-flute-mono-modern.csd: A Flute That Glides
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gWfn@global:i = ftgen(0, 0, 131072, 20, 2)
gDelayedConcaveCurve@global:i = ftgen(0, 0, 4097, 16, 0, 2000, 0, 0, 4096 - 2000, -2, 1)
gConcaveCurve@global:i = ftgen(0, 0, 4097, 16, 0, 4096, 1, 1)
gsine@global:i = ftgen(0, 0, 4096, 10, 1)
instr 1999       // the end
  event_i "e", 0, 17
endin

instr 1
  Note:i = p4
  gNote@global:k = Note
  gVel@global:i = ampmidi(1)
  chn:i = 1
  porttime:k = linseg:k(0, 0.0001, 0.02)

  gpres@global:k = aftouch(0, 1)

  gbend@global:k = pchbend:k(0, 48)

  ky:k init 0.5  // controller 74, 0 to 1
  gky@global:k = tablei:k(ky, gDelayedConcaveCurve, 1)

  // only start a new note if this is the first note played (monophonic)
  if active:i(p1) == 1 then
  turnon p1 + 1
  endif
endin

instr 2
  // if all notes have been released, turn off this note
  if active:k(p1 - 1) == 0 then
  turnoff
  endif

  PortTime:k = linseg:k(0, 0.001, 0.02)
  Note:k = portk(gNote, PortTime * 0.06)

  Vel:i = gVel

  bend:k = portk(gbend, PortTime)

  pres:k = portk(gpres, PortTime * 2)

  ky:k = portk(gky, PortTime)

  // cross from velocity to pressure
  Cross:k = linseg:k(0, 0.3, 0, 0.4, 1)
  AmpVel:i = ampdbfs((1 - Vel) * -9)
  PresAmp:k = ampdbfs((1 - pres) * -9)
  Amp:k = ntrpol:k(AmpVel, PresAmp, Cross)

  // filter
  iCFVel:i = cpsoct((Vel * 9) + 4)
  kCFVel:k = expon:k(iCFVel, 1, 100)
  CFPres:k = cpsoct((pres * 9) + 4)
  kCF:k = ntrpol:k(kCFVel, CFPres, Cross)

  jet:k = 0.4 - ky * 0.3
  pres = tablei:k(pres, gConcaveCurve, 1)
  ngain:k = (1 - (pres * 1))

  ngainE:k = expon:k(1 - (Vel * 0.5), 0.1, 0.01)
  ngain = ntrpol:k(ngainE, ngain, linseg:k(0, 0.07, 1))

  vibf:k = 0
  viba:k = 0
  Sig:a = wgflute(Amp * 0.4, cpsmidinn(Note + bend), jet, 0, 0, ngain, vibf, viba, gsine, 20)

  Sig = buthp(Sig, cpsmidinn(Note + bend))
  Sig = tone(Sig, 7000)

  Sig = tone(Sig, kCF)

  // release envelope
  Env:a = linsegr:a(1, 0.05, 0)
  Sig *= Env * 2

  outs Sig * 30, Sig * 30

  chnmix Sig * 0.1, "SendL"
  chnmix Sig * 0.1, "SendR"
endin

instr Reverb
  aL:a = chnget:a("SendL")
  aR:a = chnget:a("SendR")
  chnclear "SendL"
  chnclear "SendR"
  aL, aR reverbsc aL, aR, 0.72, 4000
  outs aL * 30, aR * 30
endin
</CsInstruments>
<CsScore>
i 1999     0 17  // stops after 17 seconds
i "Reverb" 0 14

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
