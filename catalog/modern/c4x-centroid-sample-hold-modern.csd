<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-centroid-sample-hold-modern.csd: The Brightness Becomes a Melody
// Colman O'Reilly. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  trig:k = metro(1000)
  if (trig == 1) then
  gwaveL@global:k init 1     // Wave left, 0 to 3
  gwaveR@global:k init 2     // Wave right, 0 to 3
  gmix@global:k init 0.7     // Mix, 0 to 1
  greftm@global:k init 0.12  // Seconds between two looks, 0.02 to 1
  gspread@global:k init 1    // Width, 0 to 1
  gbalance@global:k init 1   // Follow the loudness, 0 to 1

  endif

endin

instr 2
  inL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  inR:a = inL

  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize

  fsig1:f = pvsanal(inL, fftsize, overlap, winsize, 0)
  fsig2:f = pvsanal(inR, fftsize, overlap, winsize, 0)
  trig:k = metro(1 / greftm)
  if trig == 1 then

  center1:k = pvscent:k(fsig1)
  center2:k = pvscent:k(fsig2)
  endif

  if gwaveL == 0 then
  outL:a = oscili:a(1, center1, 1)
  elseif gwaveL == 1 then
  outL = vco2(1, center1, 0, 0.5)
  elseif gwaveL == 2 then
  outL = vco2(1, center1, 2, 0.5)
  elseif gwaveL == 3 then
  outL = vco2(1, center1, 4, 0.5)
  endif

  if gwaveR == 0 then
  outR:a = oscili:a(1, center2, 1)
  elseif gwaveR == 1 then
  outR = vco2(1, center2, 0, 0.5)
  elseif gwaveR == 2 then
  outR = vco2(1, center2, 2, 0.5)
  elseif gwaveR == 3 then
  outR = vco2(1, center2, 4, 0.5)
  endif

  out1:a = ntrpol:a(inL, outL, gmix)
  out2:a = ntrpol:a(inR, outR, gmix)

  outL = ((out1 * gspread) + (out2 * (1 - gspread))) * 0.5
  outR = ((out1 * (1 - gspread)) + (out2 * gspread)) * 0.5

  if gbalance == 1 then
  outL = balance(outL, inL)
  outR = balance(outR, inR)
  endif

  outL = dcblock2(outL)
  outR = dcblock2(outR)

  outs outL * 0.32, outR * 0.32
endin
</CsInstruments>
<CsScore>
i 1 0 12
i 2 0 12
e
</CsScore>
</CsoundSynthesizer>
