<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05f02-modern.csd: The Voice in Three Steps
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gTrnsFnc@global:i = ftgen(0, 0, 4, -7, -1, 3, 1)

instr 1
  Amp:a = soundin("fox.wav")
  Indx:a = (Amp + 1) / 2
  WavShp:a = table:a(Indx, gTrnsFnc, 1)
  outs WavShp * 0.85, WavShp * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 2.767
</CsScore>
</CsoundSynthesizer>
