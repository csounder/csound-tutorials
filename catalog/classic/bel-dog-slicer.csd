<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-dog-slicer.csd: Sliced Voice
; Unknown author. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          opcode    sampleSlicer, a, kkkkkki

kamp, kfreq, kminslice, kmaxslice, kmininc, kmaxinc, ifn xin

isize     =         ftlen(ifn)

kphase    init      0

kslice    random    kminslice, kmaxslice

kinc      random    kmininc, kmaxinc

redo:

          timout    0, i(kslice), resume

kphase    =         (kphase < (isize - i(kslice) * sr)?kphase + kinc * sr : 0)

          reinit    redo

resume:

aenv      linseg    0, .01, 1, i(kslice) - .02, 1, .01, 0

asig      lposcil3  kamp, kfreq, 0, 0, ifn, i(kphase)

          rireturn

asig      =         asig * aenv

          xout      asig

          endop

; .orc

          instr     1
al        sampleSlicer 32000, .5, .101, .23, .1, .4, 1
ar        sampleSlicer 32000, .5, .105, .21, .1, .4, 1
          outs      al/37664, ar/37664
          endin

          instr     2
asig      sampleSlicer 32000, 1, .1, .1, .005, .005, 1
          outs      asig/37664, asig/37664
          endin
</CsInstruments>
<CsScore>
; .sco
f 1 0 0 1 "hellorcb.aif" 0 0 0
i 1 0 5
i 2 6 5
</CsScore>
</CsoundSynthesizer>
