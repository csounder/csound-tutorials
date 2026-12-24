<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-mit-fm-modern.csd: FM Project
// Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 256, 10, 1)
Tab2@global:i = ftgen(2, 0, 257, 7, 0, 256, 1)

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

// Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

instr 1

  note:k = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 0.2, 0.01)

  // ifc           =         p6*cpspch(p5)                           ; CARRIER FREQUENCY
  ifc:i = 2 * cpspch(7.07)
  // ifm           =         p7*cpspch(p5)                           ; MODULATION FREQUENCY
  ifm:i = 5 * cpspch(7.07)
  // kndx                    envlpx 11, p3/2, p3, p3/2, 2, 1, .01    ; F2 IS STRAIGHT LINE
  ndx:k = envlpx:k(11, 7 / 2, 7, 7 / 2, 2, 1, 0.01)
  // kamp          envlpx    6000, .1*p3, p3, .2*p3, 2, .8, .01
  amp:k = envlpx:k(6000, 0.1 * 7, 7, 0.2 * 7, 2, 0.8, 0.01)
  // amod          oscil     kndx*ifm, ifm, 1                        ; F1 IS SIMPLE SINE WAVE
  mod:a = oscil:a(ifm * iveloc, note * 5, 1)
  // asig          oscil     kamp, ifc+amod, 1
  sig:a = oscil:a(0.183, (note * 2) + mod, 1)
  sigo:a = tone(sig, 9000)  // i don't want foldover as an added factor.
  outs sigo * gate, sigo * gate
endin
</CsInstruments>
<CsScore>
// A SINGLE SET OF PITCHES, MANY TIMBRES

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
