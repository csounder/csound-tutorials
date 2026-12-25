<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-circularpan-modern.csd: Circular Pan
// Steven Cook, Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8193, 10, 1)  // Sine

// ;  Circular Pan
// ; From The Csound Catalog - The Cook Collection,
// ;  Instruments and Effects by Steven Cook
// ; Adapted for CsoundForLive by Colman O'Reilly
// ; www.csoundforlive.com

grate@global:k init 0.5                 // Rate, 0 to 3
glr1@global:k init 1                    // Width, 0 to 1
gfb1@global:k init 0.87                 // Depth, 0 to 1
gdir1@global:k init 0                   // Direction, 0 to 1
seed 0

turnon 10
instr 1999                              // the end
  event_i "e", 0, 30
endin

instr 10

  kevent:k init 1
  if (kevent == 1) then
  kevent = 7
  event "i", 1, 0, 31536000
  endif
endin

instr 1
  aL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  aR:a = aL

  ain:a = aL + aR

  levl:i = 1
  rate:k = tonek(grate, 20)
  lr1:k = tonek(glr1, 20)

  klr:k = lr1 / 2

  fb1:k = tonek(gfb1, 20)
  kfb:k = fb1 / 2
  pos:i = 0 / 360

  dir1:k = tonek(gdir1, 20)
  dir:k = dir1 / 2

  kSwitch:k = changed(dir1)
  if kSwitch=1 then
  reinit START
  endif

START:
  lfo1:k = oscili:k(klr, rate, 1, pos + i(dir))
  lfo1 = lfo1 + 0.5
  lfo2:k = oscili:k(kfb, rate, 1, pos + 0.75)
  lfo2 = 1 - (lfo2 + kfb)
  ain = ain * lfo2
  al:a = ain * sqrt(lfo1)
  ar:a = ain * sqrt(1 - lfo1)
  rireturn

  outs (al * levl) * 0.52, (ar * levl) * 0.52

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
