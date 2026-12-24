<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-futile-3-modern.csd: Futile Movement: Wandering
// Iain McCurdy. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 4097, 10, 1)
gOctFn@global:i = ftgen(0, 0, 1024, 16, 0, 512, -4, 1, 512, 4, 0)

alwayson 1
alwayson 2
instr 1999                                         // the end
  event_i "e", 0, 30
endin

instr 1
  kTone:k = phasor:k(rspline:k(-4, 4, 0.05, 0.2))  // random speed and direction phasor
  Div:k = int(rspline:k(7, 17, 0.2, 0.1))          // random divisor (integer between 7 and 17)
  gTone@global:k = int(kTone * Div) / Div
  if changed(gTone) == 1 then                      // generate a new note when gkTone changes
  event "i", 2, 0, 3600, gTone
  endif
  gBrite@global:k = rspline:k(0, 4, 0.1, 0.2)      // randomly shift spectrum zero to +4 octaves
endin

instr 2
  if active:k(p1, 0, 1) > 1 then                   // turn off old note if a newer note exists
  turnoff
  endif
  Amp:a = linsegr:a(0, 0.01, 1, 0.01, 0)
  OctCnt:i = 10
  BasFrq:i = 110
  Brite:k = 0
  iTone:i = p4
  a1:a = hsboscil(0.6, iTone, gBrite, BasFrq, gSine, gOctFn, OctCnt)
  outall (a1 * Amp) * 2.6
endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
