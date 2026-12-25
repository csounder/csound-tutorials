<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-thousandoscils-modern.csd: Thousand Oscils
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsin@global:i = ftgen(1, 0, 1024, 10, 1)
gtri@global:i = ftgen(2, 0, 1024, 7, 0, 1024 / 4, 1, 1024 / 2, -1, 1024 / 4, 0)
gsaw@global:i = ftgen(3, 0, 1024, 7, 1, 1024, -1)

// prealloc 2, 200

maxalloc 2, 1000
instr 1
  // number of voices
  raw:i = 60         // Raw, 1 to 1000
  num:i = limit:i(int(raw), 1, 1000)
  trig:k init 1
  cnt:k init 1
  knoteoff:k init 0  // knoteoff
  note:i = p4
  frq:i = cpsmidinn(note)
  ramp:k = metro(88.2)
  if trig == 1 && ramp == 1 then
  event "i", 2, 0, 1000, frq, num, cnt
  cnt = cnt + 1
  if cnt > num then
  trig = 0
  endif
  endif
  kRelease:k = release()
  xtratim 0.01
  if kRelease == 1 then
  turnoff2 2, 0, 0
  turnoff
  endif
endin

instr 2
  amp:i = 1 / (p5^0.7) * 0.8
  frq:i = p4
  det:i = frq * (p6 - 1) / 300
  frq = frq + det
  sig:a = oscil:a(amp, frq, 3)
  outs sig * 0.53, sig * 0.53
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
