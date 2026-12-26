<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mcc-gen16-shapes-modern.csd: GEN16: One Curve per Segment
// Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, -16, 1, 0, 0)

opcode butlpsr(sig:a, acf:a):a  // butterworth lowpass filter with audio-rate variable cutoff frequency
  setksmps 1
  kcf:k = downsamp(acf)
  sig = butlp(sig, kcf)
  xout sig
endop

instr 1
  // read in widgets
  gval1@global:k init 0         // Set 1: Value, 0 to 1
  gval2@global:k init 1         // Set 2: Value, 0 to 1
  gval3@global:k init 0.2       // Set 3: Value, 0 to 1
  gval4@global:k init 0         // Value 4, 0 to 1

  gdur1@global:k init 80        // Set 1: Duration, 1 to 4096
  gdur2@global:k init 1000      // Set 2: Duration, 1 to 4096
  gdur3@global:k init 3016      // Set 3: Duration, 1 to 4096

  gshp1@global:k init 3         // Set 1: Shape, -20 to 20
  gshp2@global:k init -3        // Set 2: Shape, -20 to 20
  gshp3@global:k init 1.5       // Set 3: Shape, -20 to 20

  // if any of the variables in the input list are changed, a momentary '1' trigger is generated at the output. This trigger is used to update function tables.
  trig:k = changed(gval1, gval2, gval3, gval4, gdur1, gdur2, gdur3, gshp1, gshp2, gshp3)
  schedkwhen trig, 0, 0, 2, 0, 0.01 // call instrument 2 to update tables and some widgets

  speed:k init 0.5              // Speed, 0.25 to 8
  aphs:a = phasor:a(speed)
  aamp:a = tablei:a(aphs, 1, 1)
  kphs:k = downsamp(aphs)
  // chnset kphs,"table"
  kamp:k init 0.5               // Level, 0 to 1
  freq:k init 300               // Frequency, 50 to 5000
  sig:a = vco2(kamp, freq)
  acf:a = cpsoct((aamp * 5) + 7)
  sig = butlpsr(sig, acf)
  sig = sig * aamp

  outs sig, sig
endin

instr 2
  // Update function table
  if (i(gdur1) + i(gdur2) + i(gdur3)) > 4096 then
  dur1:i = i(gdur1) * (4096 / (i(gdur1) + i(gdur2) + i(gdur3)))
  dur2:i = i(gdur2) * (4096 / (i(gdur1) + i(gdur2) + i(gdur3)))
  dur3:i = i(gdur3) * (4096 / (i(gdur1) + i(gdur2) + i(gdur3)))
  else
  dur1 = i(gdur1)
  dur2 = i(gdur2)
  dur3 = i(gdur3)
  endif
  gi1@global:i = ftgen(1, 0, 4096, -16, i(gval1), dur1, i(gshp1), i(gval2), dur2, i(gshp2), i(gval3), dur3, i(gshp3), i(gval4))
  chnset "tablenumber(1)", "table" // update table display
endin
</CsInstruments>
<CsScore>
// create the function table
// play instrument 1 for 1 hour
i 1 0 36
</CsScore>
</CsoundSynthesizer>
