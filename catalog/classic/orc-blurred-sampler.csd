<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-blurred-sampler.csd: Blurred Sampler
; Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gasig1    init      0
gasig2    init      0

          instr     1

ifunc     =         100
ienv      =         2

a2        poscil    ampdb(p4), 1/p3, ienv
a1        loscil3   a2, p5/127, ifunc, 1

ifftsize  =         1024
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1                                           ; von-Hann window

fftin1    pvsanal   a1, ifftsize, ioverlap, iwinsize, iwinshape ;

kdepth    linseg    0.1, p3/2, 1, p3/2, 0.1
fftblur1  pvsblur   fftin1, kdepth, 1                           ; blur

aout      pvsynth   fftblur1                                    ; resynthesis

aclip     clip      aout, 0, ampdb(80)

ipan      random    0, 1
aL, aR    pan2      aclip, ipan

          outs      aL/9102, aR/9102

          vincr     gasig1, aL
          vincr     gasig2, aR

          endin

          instr     2                                           ; reverb

aL, aR    reverbsc  gasig1, gasig2, .8, 12000, sr, 0.5, 1

          outs      aL/9102, aR/9102

          clear     gasig1
          clear     gasig2

          endin
</CsInstruments>
<CsScore>
; score written for this library
f 2 0 4096 -7 0 1024 1 2048 .6 1024 0
f 100 0 0 1 "sing.wav" 0 0 1
i 1 0  4.5 80 127
i 1 3  4.5 80 95.25
i 1 6  4.5 80 190.5
i 1 9  4.5 80 127
i 1 12 4.5 80 152.4
i 1 15 4.5 80 101.6
i 2 0  24
e
</CsScore>
</CsoundSynthesizer>
