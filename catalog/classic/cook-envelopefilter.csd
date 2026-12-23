<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-envelopefilter.csd: Envelope Follower and Moog Filter
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1       ; Moog VCF With Envelope Follower.

ilevl     =         p4*.38  ; Output level
idepth    =         p5      ; Sweep depth
irez      =         p6      ; Resonance

ain       soundin   "dl_break1.aif"
a2        follow    ain, .025
a3        butterlp  a2, 25
avcf      moogvcf   ain, (a3*4096)*idepth, irez, 1

          outall    avcf*ilevl

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Levl Depth Rez
i 1 0.00 1.47 5.00 1.00  0.91
e
</CsScore>
</CsoundSynthesizer>
