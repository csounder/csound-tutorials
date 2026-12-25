<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// drv-autotune-back-modern.csd: Tuned Back to the Note
// Eduardo Moguillansky. From The Csound Catalog: The External Drive: One Last Pass. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

g_pitch@global:k init 69
g_bend@global:k init 0
g_bus@global:a init 0

opcode f2m(freq:k):k
  xout 12 * log2(freq / 442) + 69
endop

instr 1
  bend:k = 0.14   // bend, -1 to 1
  bend = port(bend, 0.1)
  freq:k = cpsmidinn(g_pitch)
  untuned:k = freq * (1 + bend)
  a0:a = oscili(1, untuned) * 0.7
  g_bus += a0
endin

instr 2
  a0:a = g_bus
  freq:k init 442
  bend0:k init 0
  freq, amp:k ptrack a0, 2048
  deltafreq:k = cpsmidinn(g_pitch) - freq
  fftsize:i = 1024
  overlap:i = fftsize / 4
  winsize:i = fftsize
  winshape:i = 1  // von-Hann window
  deltapitch:k = g_pitch - f2m(freq)
  pitchscale:k = port(cpsmidinn(g_pitch) / freq, 0.1)
  fftin:f = pvsanal(a0, fftsize, overlap, winsize, winshape)
  fftscale:f = pvscale(fftin, pitchscale)
  aout:a = pvsynth(fftscale)
  corrected:k, amp ptrack aout, 2048

  outch 1, aout
  outch 2, a0
endin

instr 100
  clear g_bus
endin
</CsInstruments>
<CsScore>
i 1   0 20
i 2   1 19
i 100 0 20
e
</CsScore>
</CsoundSynthesizer>
