<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// c4x-shaped-by-a-string-modern.csd: A Moving Curve for Waveshaping
// Christopher Saunders. From The Csound Catalog: Csound for Live: More Devices. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 128, -7, -1, 128, 1)
Tab2@global:i = ftgen(2, 0, 128, -7, 2, 128, 2)
Tab22@global:i = ftgen(22, 0, 128, -7, 1, 128, 1)
Tab3@global:i = ftgen(3, 0, 16384, -23, "circularstring-128")
Tab4@global:i = ftgen(4, 0, 128, -7, 0, 128, 2)
Tab5@global:i = ftgen(5, 0, 128, -7, 0, 128, 1)
Tab6@global:i = ftgen(6, 0, 128, -7, .1, 128, .1)
Tab7@global:i = ftgen(7, 0, 128, -5, .001, 128, 128)
Tab8@global:i = ftgen(8, 0, 8192, 10, 1)

instr 10

  // ;centering;;scaling
  gcentr@global:k init 0.1                    // Centering, 0 to 1

  // ;;damping;;scaling
  gdamp@global:k init -0.05                   // Damping, -0.5 to 0

  // ;Stereo;;Offset
  gstof@global:k init 0

  // ;;;filter
  gfco@global:k init 4000                     // Cutoff, 200 to 12000
  grez@global:k init 0.2                      // Resonance, 0 to 0.9

  gmass@global:k init 2                       // Mass, 1 to 10
  gstiff@global:k init 0.1                    // Stiffness, 0 to 1

endin

instr 1

  ain:a = a(0)

  rate:i = 0.007
  // a0 scantable 1, 440, ipos, imass, istiff, idamp, ivel
  scanu 1, rate, 6, 2, 3, 4, 5, gmass, gstiff + 0.10, gcentr, gdamp, 0.1, 0.5, 0, 0, ain, 0, -1
  in1:a = diskin2:a("celloop1.wav", 1, 0, 1)  // the sound that goes in
  in2:a = diskin2:a("celloop1.wav", 1, 0, 1)  // the sound that goes in

  Indx:a = in1
  WavShp:a = table3:a(Indx, 1, 1, 1)

  WavShp = dcblock2(WavShp)
  WavShp = dcblock2(WavShp)
  // aWavShp dcblock2 aWavShp
  // aWavShp dcblock2 aWavShp

  WavShp = balance(WavShp, in1)

  // aWavShp butlp aWavShp, 1530
  // aWavShp moogvcf2 aWavShp, gkfco, gkrez
  WavShp = moogladder(WavShp, gfco, grez)
  WavShp = clip(WavShp, 0, 1)

  outs WavShp, WavShp

endin
</CsInstruments>
<CsScore>
// F1 Initial condition

// F2 Masses

// F3;Spring matrices

// F4;Centering force

// F5 Damping

// F6;Initial velocity

// F7;Trajectories

// F8;Sine

// TURNON

i 10 0 12
i 1  0 12
e
</CsScore>
</CsoundSynthesizer>
