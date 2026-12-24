<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mdm-jimi-modern.csd: Jimi
// A graduate student at the MIT Media Lab. From The Csound Catalog: Dr.B's Models: MIDI. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 17, 7, 0, 17, 1)
Tab2@global:i = ftgen(2, 0, 1024, 9, 1, 1, 0, 2, .4, 0, .1, 0, 4, .1, 0)
Tab3@global:i = ftgen(3, 0, 1024, -9, 1, 5000, 0, 3, 0, 5, 1000, 0, 7, 500, 0)

// jimi            waveshaping electric guitar instrument
// coded by an anonymous mit graduate student
// music and cognition group, mit media lab

instr 1

  knote:k = cpsmidinn(p4)
  inote:i = cpsmidinn(p4)
  iveloc:i = 1 * p5 / 127
  gate:k = linenr:k(iveloc, 0, 0.2, 0.01)
  k1:k = envlpx:k(0.45, 0.01, 5, 0.03, 1, -0.2, 0.01)
  a1:a = oscil:a(k1, knote, 2)
  a2:a = tablei:a(a1, 3, 1, 0.5)
  outall a2 * gate

endin
</CsInstruments>
<CsScore>
//  jimi            score for waveshaping electric guitar instrument

s
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 .00305
i 1 0.6 0.66 55 .00244
i 1 1.2 0.66 60 .00275
i 1 1.8 0.66 63 .00259
i 1 2.4 0.66 67 .0029
i 1 3   0.66 72 .00336
i 1 3.6 0.66 70 .00275
i 1 4.2 1.32 67 .00244
i 1 5.4 3    48 .00259
i 1 5.4 3    60 .00259
i 1 5.4 3    63 .00259
i 1 5.4 3    67 .00259
e
</CsScore>
</CsoundSynthesizer>
