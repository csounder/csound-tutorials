<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-eightbitmidi-modern.csd: Eight Bit MIDI
// Unknown author. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// kr = 1

gparam1@global:k init 12    // Param 1, 0 to 255
gparam2@global:k init 8     // Param 2, 0 to 255
gparam3@global:k init 63    // Param 3, 0 to 255
gparam4@global:k init 4     // Param 4, 0 to 255
gSelector@global:k init 0   // Selector, 0 to 1
seed 0

// ; pattern discovered by viznut

// massign 1, 2

// turnon 1
// instr 1 ; control instrument
// endin

instr 1
  setksmps 1
  val:i = p4
  val = (val - 48) / 12
  val = val * 27000 + 3000

  kt:k init 0
  av:a init 0

  if (gSelector == 0) then  // viznut
  av = (kt * ((kt >> gparam1|kt >> gparam2)&gparam3&kt >> gparam4))&255
  elseif (gSelector == 1) then // tejeez
  av = (kt * (kt >> gparam1|kt >> gparam2)) >> (kt >> gparam3)&255
  endif

  clock:k = metro(limit:i(val, 1, sr))

  src:a = (av << 7) / 32768
  flt:a = butlp(src, 3500)
  aout:a = dcblock(flt)

  if (clock == 1) then
  kt = kt + 1
  endif

  outs (aout * 0.7) * 0.61, (aout * 0.7) * 0.61

endin
</CsInstruments>
<CsScore>
// i1 0 36000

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
