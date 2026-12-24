<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04e01-simple-waveshaping-modern.csd: A Sine Cut Flat
// Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gTrnsFnc@global:i = ftgen(0, 0, 4097, -7, -0.5, 1024, -0.5, 2048, 0.5, 1024, 0.5)
gSine@global:i = ftgen(0, 0, 1024, 10, 1)

instr 1
  Amp:a = poscil:a(1, 400, gSine)
  Indx:a = (Amp + 1) / 2
  WavShp:a = tablei:a(Indx, gTrnsFnc, 1)
  outs WavShp, WavShp
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
