<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cfl-butterworthfilts-modern.csd: Butterworth Filters
// Colman O'Reilly. From The Csound Catalog: Csound for Live. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

// ;  Butterworth Filts
// ; by Colman O'Reilly
// ; www.csoundforlive.com

gtype@global:k init 2                    // Type, 0 to 3
gfreq@global:k init 200                  // Frequency box 2, 20 to 18000
gband@global:k init 1026                 // Bandwidth, 5 to 2000
ggain@global:k init 1                    // Make up gain, 0.001 to 4
seed 0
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
  freq:k = tonek(gfreq, 10)
  band:k = tonek(gband, 10)
  kgain:k = tonek(ggain, 10)

  inL:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  inR:a = inL

  kChanged:k = changed(gtype)
  if kChanged == 1 then
  reinit TYPE
  endif
TYPE:

  if gtype == 0 then
  outL:a = butterlp(inL, freq)
  outR:a = butterlp(inR, freq)
  elseif gtype == 1 then
  outL = butterhp(inL, freq)
  outR = butterhp(inR, freq)
  elseif gtype == 2 then
  outL = butterbp(inL, freq, band)
  outR = butterbp(inR, freq, band)
  elseif gtype == 3 then
  outL = butterbr(inL, freq, band)
  outR = butterbr(inR, freq, band)
  endif
  rireturn

  outL = balance(outL, inL)
  outR = balance(outR, inR)

  outs (outL * kgain) * 0.89, (outR * kgain) * 0.89

endin
</CsInstruments>
<CsScore>
i 1999 0 30  // stops after 30 seconds
i 1 0 40
</CsScore>
</CsoundSynthesizer>
