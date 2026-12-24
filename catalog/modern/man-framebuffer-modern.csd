<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-framebuffer-modern.csd: Frames, Windows, Overlap
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  size:i = 1024
  overlaps:i = 4

  sig:a = diskin2:a("fox.wav", 1, 0, 1)
  kframe:k[] = framebuffer(sig, size)
  kwindowedFrame:k[] = window(kframe, size)

  aout:a = olabuffer(kwindowedFrame, overlaps)
  aout = aout / 2

  outs aout * 0.85, aout * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
