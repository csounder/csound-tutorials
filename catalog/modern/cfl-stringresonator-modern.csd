<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-stringresonator-modern.csd: String Resonator
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; String Resonator
// ; by Colman O'Reilly
// ; www.csoundforlive.com

gfrq1@global:k init 550                  // Resonance frequency 1, 0 to 1000
gfrq2@global:k init 53                   // Resonance frequency 2, 0 to 250
gfeed@global:k init 0.75                 // Feedback gain, 0 to 0.9
seed 0

turnon 1
instr 1999                               // the end
  event_i "e", 0, 30
endin

instr 1
  kevent:k init 1
  if (kevent == 1) then
  kevent = 7
  event "i", 2, 0, 31536000
  endif
endin

instr 2
  gainfix:i = 0.4
  inL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  inR:a = inL

  inL = butterlp(inL, 10000)
  inR = butterlp(inR, 10000)

  frq1:k = tonek(gfrq1, 5)
  frq2:k = tonek(gfrq2, 5)

  kchanged:k = changed(gfeed)
  if kchanged == 1 then
  reinit START
  endif
START:
  aL:a = streson(inL, max(frq1, 20), limit:i(i(gfeed), -0.9999, 0.9999))
  aR:a = streson(inR, max(frq1, 20), limit:i(i(gfeed), -0.9999, 0.9999))
  outL:a = streson(aL * 0.5, max(frq2, 20), limit:i(i(gfeed), -0.9999, 0.9999))
  outR:a = streson(aR * 0.5, max(frq2, 20), limit:i(i(gfeed), -0.9999, 0.9999))
  rireturn
  // aL  clip aL, 1, .95
  // aR  clip aR, 1, .95

  // aoutL balance aL, ainL
  // aoutR balance aR, ainR
  outL = dcblock2(outL)
  outR = dcblock2(outR)

  outs (outL * gainfix) * 3.2, (outR * gainfix) * 3.2

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
