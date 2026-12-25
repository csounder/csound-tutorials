<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-risset-drum-keys-modern.csd: Risset's Drum on the Keys
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 5, 1, 512, .004)
Tab2@global:i = ftgen(2, 0, 512, 5, 1, 512, .00012)
Tab3@global:i = ftgen(3, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
Tab4@global:i = ftgen(4, 0, 512, 9, 1, 1, 0)

// drum.o
// this is the csound code for the drum instrument based on
// risset's introductory catalog of computer synthesized sounds
// see pp.93-94 and figure 3.26 in "computer music" - dodge

instr 1
  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc / 2, 0, 0.2, 0.01)
  p3 = 1                      // initialization
  i1:i = 1 / p3               // once per duration - for envelopes
  i3:i = 0.702 / 2            // these three assignments balance the three
  i4:i = 0.702 / 6            // branches of the drum instrument
  i5:i = 0.0916 / 2.5

  // branch 1 - noise
  a1:a = oscili:a(i3, i1, 2)  // generate steep exponential envelope
  a1 = randi:a(a1, 400)       // generate band of noise with freq. given by p6
  a1 = oscili:a(a1, 500, 4)   // use noise band for amp input - ring mod.

  // branch 2 - inharm
  a2:a = oscili:a(i4, i1, 2)  // steep envelope with lower amplitude than A1
  a2 = oscili:a(a2, note * 0.1, 3) // generate inharmonic partials - 1,1.6,2.2,2.3

  // branch 3 - fund
  a3:a = oscili:a(i5, i1, 1)  // decay of F1 is less steep than F2
  a3 = oscili:a(a3, note, 4)  // generates fundamental tone

  // global envelope to prevent clicking
  a4:a = linseg:a(1, p3 - 0.05, 1, 0.05, 0, 0.01, 0)
  outall (a4 * (a1 + a2 + a3)) * gate
endin
</CsInstruments>
<CsScore>
// RISSET'S SCORE FOR DRUM SOUND

// AMP ENVELOPES

// WAVEFORMS

//        start   dur     freq    amp     cps(noise)

// I1      1.00    1       6.0     24000   400

// I1      2.00    1       .       27000   .

// I1      2.01    .3      .       25000   .

// I1      2.33    .       .       26000   .

// I1      2.66    .       .       22000   .

// I1      3.00    .5      .       24000   .

// I1      3.50    .       .       .       .

// I1      4.06    .       .       5000    .

// I1      4.12    .       .       <       .

// I1      4.18    .       .       <       .

// I1      4.25    .       .       <       .

// I1      4.31    .       .       <       .

// I1      4.37    .       .       <       .

// I1      4.45    .       .       <       .

// I1      4.50    .       .       <       .

// I1      4.56    .       .       <       .

// I1      4.62    .       .       <       .

// I1      4.69    .       .       <       .

// I1      4.75    .       .       <       .

// I1      4.81    .       .       <       .

// I1      4.87    .       .       <       .

// I1      4.93    .       .       <       .

// I1      5.00    2       .       30000   .

// I1      5.01    3       .       22000   .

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
