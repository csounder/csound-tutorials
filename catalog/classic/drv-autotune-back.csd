<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-autotune-back.csd: Tuned Back to the Note
; Eduardo Moguillansky. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gk_pitch  init      69
gk_bend   init      0
ga_bus    init      0

          opcode    f2m, k, k
kfreq     xin
          xout      12 * log2(kfreq/442)+69
          endop

          instr     1
kbend     =         0.14  ; bend, -1 to 1
kbend     =         port(kbend, 0.1)
kfreq     =         cpsmidinn(gk_pitch)
kuntuned  =         kfreq * (1+kbend)
a0        =         oscili(1, kuntuned) * 0.7
ga_bus    +=        a0
          endin

          instr     2
a0        =         ga_bus
kfreq     init      442
kbend0    init      0
kfreq, kamp ptrack    a0, 2048
kdeltafreq =         cpsmidinn(gk_pitch) - kfreq
ifftsize  =         1024
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1     ; von-Hann window
kdeltapitch =         gk_pitch - f2m(kfreq)
kpitchscale =         port(cpsmidinn(gk_pitch) / kfreq, 0.1)
fftin     pvsanal   a0, ifftsize, ioverlap, iwinsize, iwinshape
fftscale  pvscale   fftin, kpitchscale
aout      pvsynth   fftscale
kcorrected, kamp ptrack    aout, 2048

          outch     1, aout
          outch     2, a0
          endin

          instr     100
          clear     ga_bus
          endin
</CsInstruments>
<CsScore>
i 1   0 20
i 2   1 19
i 100 0 20
e
</CsScore>
</CsoundSynthesizer>
