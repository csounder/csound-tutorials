<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-mpe-flute-modern.csd: A Flute for the Seaboard
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gWfn@global:i = ftgen(0, 0, 131072, 20, 2)
gS_Map@global:i = ftgen(0, 0, 4096, 19, 0.5, 0.5, 270, 0.5)
gDelayedConcaveCurve@global:i = ftgen(0, 0, 4096, 16, 0, 2000, 0, 0, 4096 - 2000, -2, 1)
gsine@global:i = ftgen(0, 0, 4096, 10, 1)

instr 1
  Note:i = p4
  Vel:i = 1 * p5 / 127
  chn:i = 1
  pres:k init 0
  bend:k init 0
  ky:k = 0.5  // controller 74, 0 to 1

  porttime:k = linseg:k(0, 0.0001, 0.02)

  bend = portk(bend, porttime)
  pres = portk(pres, porttime * 2)
  ky = portk(ky, porttime)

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
  JetJit:k = jspline:k(0.01, 1, 4)
  jet += JetJit
  ngain:k = (1 - (pres * 0.88))
  ngain *= 1 + jspline:k(0.1, 2, 5)
  vibf:k = 0
  viba:k = 0
  NoteJit:k = jspline:k(0.1, 2, 5)
  Sig:a = wgflute(Amp * 0.37, cpsmidinn(Note + bend + NoteJit), jet, 0, 0, ngain, vibf, viba, gsine, 20)

  Sig = buthp(Sig, cpsmidinn(Note + bend))
  Sig = tone(Sig, 7000)

  Sig = tone(Sig, kCF)

  // release envelope
  Env:a = linsegr:a(1, 0.05, 0)
  Sig *= Env

  outs Sig * 6.2, Sig * 6.2

  chnmix Sig * 0.1, "SendL"
  chnmix Sig * 0.1, "SendR"

endin

instr Reverb
  aL:a = chnget:a("SendL")
  aR:a = chnget:a("SendR")
  chnclear "SendL"
  chnclear "SendR"
  aL, aR reverbsc aL, aR, 0.72, 4000
  outs aL * 6.2, aR * 6.2
endin
</CsInstruments>
<CsScore>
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
