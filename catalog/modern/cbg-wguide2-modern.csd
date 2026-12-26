<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cbg-wguide2-modern.csd: Two Waveguides: Metal and Bars
// Iain McCurdy. From The Csound Catalog: Cabbage Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr is set by the host

// Author: Iain McCurdy (2012)

instr 1
  porttime:k = linseg:k(0, 0.001, 0.05)
  gfreq1@global:k = 160              // Frequency 1, 20 to 8000
  gfreq1 = portk(gfreq1, porttime)
  freq1:a = interp(gfreq1)
  gfreq2@global:k = 160              // Frequency 2, 20 to 8000
  gfreq2 = portk(gfreq2, porttime)
  freq2:a = interp(gfreq2)
  gcutoff1@global:k init 8000        // Cutoff 1, 20 to 20000
  gcutoff2@global:k init 8000        // Cutoff 2, 20 to 20000
  gfeedback1@global:k = 0.2          // F back 1, -0.999 to 0.999
  gfeedback2@global:k = 0.2          // F back 2, -0.999 to 0.999
  gmix@global:k init 0.7             // Mix, 0 to 1
  glevel@global:k init 0.7           // Level, 0 to 1
  // asigL, asigR    diskin2    "Seashore.wav",1,0,1            ;USE SOUND FILE FOR TESTING
  sigL:a = diskin2:a("fox.wav", 1, 0, 1) // the live input
  sigR:a = sigL

  FBtot:k = gfeedback1 + gfeedback2  // protect against combined feedbacks greater than 0.5
  if FBtot > 0.5 then
  gfeedback1 = gfeedback1 / (FBtot * 2)
  gfeedback2 = gfeedback2 / (FBtot * 2)
  else
  gfeedback1 = gfeedback1
  gfeedback2 = gfeedback2
  endif

  plk:a init 0
  kpluck:k init 0                    // Pluck
  if changed(kpluck) == 1 then
  plk = 1
  sigL += plk
  sigR += plk
  endif

  resL:a = wguide2(sigL, freq1, freq2, gcutoff1, gcutoff2, gfeedback1, gfeedback2)
  resR:a = wguide2(sigR, freq1, freq2, gcutoff1, gcutoff2, gfeedback1, gfeedback2)
  resL = dcblock2(resL)              // block DC offset
  resR = dcblock2(resR)              // block DC offset
  mixL:a = ntrpol:a(sigL, resL, gmix)
  mixR:a = ntrpol:a(sigR, resR, gmix)
  outs (mixL * glevel) * 0.53, (mixR * glevel) * 0.53 // WGUIDE1 outputs are sent out
endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
