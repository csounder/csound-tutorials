<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; orc-morphing-sampler.csd: Morphing Sampler
; Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gasig1    init      0
gasig2    init      0

          instr     1

ifunc1    =         100
ifunc2    =         101
ienv      =         2

a2        poscil    ampdb(p4), 1/p3, ienv
asn1      loscil3   a2, p5/127, ifunc1, 1
asn2      loscil3   a2, p5/127, ifunc2, 1

ifftsize  =         1024
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1                                           ; von-Hann window

fftin1    pvsanal   asn1, ifftsize, ioverlap, iwinsize, iwinshape ;
fftin2    pvsanal   asn2, ifftsize, ioverlap, iwinsize, iwinshape ;

kfreq     linseg    0, p3/2, 1, p3/2, 0
kamp      linseg    0, p3/2, 1, p3/2, 0

fmorph    pvsmorph  fftin1, fftin2, kamp, kfreq

aout      pvsynth   fmorph                                      ; resynthesis

aclip     clip      aout, 0, ampdb(90)

ipan      random    0, 1
aL, aR    pan2      aclip, ipan

          outs      aL/10240, aR/10240

          vincr     gasig1, aL
          vincr     gasig2, aR

          endin

          instr     2                                           ; reverb

aL, aR    reverbsc  gasig1, gasig2, .8, 12000, sr, 0.5, 1

          outs      aL/10240, aR/10240

          clear     gasig1
          clear     gasig2

          endin
</CsInstruments>
<CsScore>
; score written for this library
f 2 0 4096 -7 0 1024 1 2048 .6 1024 0
f 100 0 0 1 "sing.wav" 0 0 1
f 101 0 0 1 "celloop1.wav" 0 0 1
i 1 0  6  82 127
i 1 4  6  82 95.25
i 1 8  6  82 152.4
i 1 12 6  82 127
i 2 0  24
e
</CsScore>
</CsoundSynthesizer>
