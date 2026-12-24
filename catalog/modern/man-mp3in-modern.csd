<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-mp3in-modern.csd: Play an MP3
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  skptim:i = 0.3
  bufsize:i = 64
  ar1:a, ar2:a mp3in "beats.mp3", skptim, 0, 0, bufsize
  outs ar1 * 0.85, ar2 * 0.85

endin
</CsInstruments>
<CsScore>
i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
