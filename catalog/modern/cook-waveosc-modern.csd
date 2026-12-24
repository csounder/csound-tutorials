<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-waveosc-modern.csd: A Window on a Wave
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4097, 10, 1)  // Sine
Tab2@global:i = ftgen(2, 0, 4097, 10, 10, 1, 0, 8, 0, 0, 12, 7, 5, 3, 1, 5, 0, 0, 6)
Tab3@global:i = ftgen(3, 0, 32769, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 11th Harmonic
Tab4@global:i = ftgen(4, 0, 32769, 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1)  // 12th Harmonic
Tab5@global:i = ftgen(5, 0, 4097, 10, 0, 7, 5, 0, 2, 2, 2, 1)
Tab6@global:i = ftgen(6, 0, 4097, 10, 1, 2, 3, 4, 5, 6, 7, 8)  // Rising Harmonics
Tab50@global:i = ftgen(50, 0, 4097, 10, 1)  // Sine
Tab51@global:i = ftgen(51, 0, 4097, 7, 0, 1024, 1, 2048, -1, 1024, 0)  // Tri
Tab52@global:i = ftgen(52, 0, 4097, 7, -1, 4096, 1)  // Ramp

instr 1                           // Wave Oscillator
  setksmps 1

  levl:i = p4 * 0.8               // Level
  ptch:i = cpspch(p5)             // Pitch
  pos1:i = p6                     // Start position
  pos2:i = p7                     // End position
  amp1:i = p8                     // Start width
  amp2:i = p9                     // End width
  itabi:i = p10                   // Index waveform
  tabr:i = p11                    // Indexed waveform

  pos:k = line:k(pos1, p3, pos1)  // Position
  amp:k = line:k(amp1, p3, amp2)  // Width
  osc:k = oscil:k(0.5, ptch, itabi, -1) // Indexing Osc
  wave:a = tablei:a(osc * amp + pos, tabr, 1, 0, 1) // Table Indexed
  outall wave * levl              // Level and output

endin
</CsInstruments>
<CsScore>
// Terrain Tables

// Index Tables

//  Strt Leng Levl Pitch Mod1 Mod2 Amp1  Amp2 TabI TabR
i 1 0.00 4.00 1.00 05.00 0.50 0.50 .0833 1.00 50   3
e
</CsScore>
</CsoundSynthesizer>
